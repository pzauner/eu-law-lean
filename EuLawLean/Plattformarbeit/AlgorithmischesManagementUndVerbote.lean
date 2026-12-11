import EuLawLean.Plattformarbeit.GeltungUndBeschaeftigungsvermutung

/-!
# Plattformarbeit-Richtlinie: Algorithmisches Management, Datenverarbeitungsverbote und menschliche Überprüfung (Art. 7–15 RL (EU) 2024/2831)

Rechtsakt: Richtlinie (EU) 2024/2831 des Europäischen Parlaments und des Rates vom 23. Oktober 2024
zur Verbesserung der Arbeitsbedingungen in der Plattformarbeit (ABl. L, 2024/2831 vom
11. 11. 2024; amtliche deutsche Amtsblatt-Erstfassung `32024L2831`).

Modelliert:
* **Art. 7 Abs. 1–3 (Absolute Datenverarbeitungsverbote — Buchst. a bis f):**
  - Alle sechs Verbotstatbestände des Art. 7 Abs. 1 Buchst. a–f:
    (a) emotionaler oder psychischer Zustand;
    (b) private Gespräche einschl. Austausch mit anderen Plattformarbeit leistenden Personen und
        Vertretern;
    (c) Datenerhebung außerhalb der Zeiten, in denen Plattformarbeit ausgeführt oder angeboten wird;
    (d) Vorhersage der Ausübung von Grundrechten gemäß der Charta (Vereinigungsfreiheit,
        Kollektivverhandlungen und Kollektivmaßnahmen, Unterrichtung und Anhörung);
    (e) Schlüsse ziehen auf sensible Merkmale (Rasse/ethnische Herkunft, **Migrationsstatus**,
        politische Ansichten, religiöse/weltanschauliche Überzeugungen, **Behinderung**,
        Gesundheitszustand einschl. chronischer Krankheiten oder HIV, **emotionaler oder
        psychischer Zustand**, Gewerkschaftsmitgliedschaft, Sexualleben oder sexuelle Orientierung
        — sachlich weiter als Art. 9 Abs. 1 DSGVO);
    (f) biometrische Daten i. S. d. Art. 4 Nr. 14 DSGVO zur Identitätsfeststellung per
        **1:n-Datenbankabgleich** (mit ausdrücklicher Abgrenzung nach **ErwG 41**: biometrische
        **1:1-Verifizierung/Authentifizierung** bleibt unberührt, sofern nach DSGVO sonst
        rechtmäßig);
  - Geltung für **alle Plattformarbeit leistenden Personen** (einschließlich Selbstständiger ohne
    Arbeitsverhältnis) bereits **ab Beginn des Einstellungs- oder Auswahlverfahrens** (Art. 7 Abs. 2)
    sowie für sonstige automatisierte Systeme, die Entscheidungen treffen oder unterstützen, die sich
    in irgendeiner Weise auf Plattformarbeit leistende Personen auswirken (Art. 7 Abs. 3);
  - Unbeachtlichkeit einer behaupteten Einwilligung aufgrund des Machtungleichgewichts (ErwG 39)
    und Fehlen einer medizinischen oder Sicherheitsausnahme in Art. 7 Abs. 1 Buchst. a (Kontrast
    zu Art. 5 Abs. 1 Buchst. f KI-VO in `DurchsetzungUndCrossActBruecken.lean`).
* **Art. 8 (Datenschutz-Folgenabschätzung — DSFA):**
  - Gesetzliche Festlegung eines voraussichtlich hohen Risikos i. S. d. Art. 35 Abs. 1 DSGVO für
    automatisierte Beobachtungs- und Entscheidungssysteme (Abs. 1 Satz 1);
  - Pflicht zur Einholung des Standpunkts der Plattformarbeit leistenden Personen und ihrer
    Vertreter (Abs. 1 Satz 2) sowie zur Bereitstellung der DSFA an Arbeitnehmervertreter (Abs. 2;
    via Art. 15 auch an Vertreter von Selbstständigen bzgl. Datenschutz).
* **Art. 9 (Transparenz und erweitertes Recht auf Datenübertragbarkeit):**
  - Wörtliche Zitate und Adressatenkatalog zu Art. 9 Abs. 1–5 (Informationspflichten zu
    automatisierten Beobachtungs- und Entscheidungssystemen);
  - **Art. 9 Abs. 6 (Erweiterte Datenübertragbarkeit):** formalisiert mit getrennten Prüfungen für
    den allgemeinen Portabilitätsanspruch (`portabilitaetAnspruchArt9Abs6`, einschl. durch die
    Arbeitsleistung generierter Bewertungen und Beurteilungen, mit offenem Default `none` für
    Empfängerrechte nach der DSGVO) und die Pflicht zur Direktübermittlung an Dritte auf Verlangen
    (`direktuebermittlungPflichtArt9Abs6`).
* **Art. 10 (Menschliche Aufsicht, Zweijahresbewertung und Verbot vollautomatisierter
  Kontobeendigung):**
  - Regelmäßige, **jedenfalls alle zwei Jahre** (`≤ 24` Monate) erfolgende Bewertung unter
    Einbeziehung von Arbeitnehmervertretern (Abs. 1);
  - Personelle Ressourcen, Aufhebungsbefugnis und Schutz der Aufsichtspersonen vor Entlassung oder
    Benachteiligung (Abs. 2) — einschließlich der **Sprachfassungs-Lesart
    `LesartArt10Abs2SchutzAufsichtspersonen`** (DE „sollten … geschützt sein“ vs. EN *„shall enjoy
    protection“* und FR *„bénéficient d’une protection“*);
  - Abhilfepflicht bis zur Systemänderung oder Einstellung bei Diskriminierungsrisiko oder
    Rechtsverletzung (Abs. 3) und Informationsübermittlung (Abs. 4);
  - **Art. 10 Abs. 5 (Absoluter Mensch-Vorbehalt):** Jedwede Entscheidung über Beschränkung,
    Aussetzung oder Beendigung des Vertragsverhältnisses oder des Kontos (oder mit gleichwertigen
    nachteiligen Auswirkungen) **muss von einem Menschen getroffen werden** — ohne P2B-Ausnahme!
* **Art. 11 (Menschliche Überprüfung, getrennte Frist- und Gesamtprüfung, P2B-Ausschluss):**
  - Äußerste Fristprüfungen (`antwortFristEingehaltenArt11Abs2`,
    `berichtigungsAeussersteFristArt11Abs3`) strikt getrennt von der materiellen Gesamtprüfung
    (`ueberpruefungKonformArt11`), die zusätzlich unverzügliche verständliche Erklärung und
    qualifizierte Kontaktperson (Abs. 1), unverzügliche schriftliche Begründung (Abs. 1 UAbs. 2),
    unverzügliche hinreichend begründete schriftliche/elektronische Antwort bei gestelltem Ersuchen
    (Abs. 2) sowie rechtswidrige Ausgangsentscheidung, unverzügliche Berichtigung (bzw. angemessene
    Entschädigung bei Unmöglichkeit) und Vermeidungsmaßnahmen (Abs. 3) prüft;
  - Bewertungsstichtag (`pruefTag`) für noch ausstehende Antworten und Berichtigungen (liefert
    `.nein` bei überschrittener äußerer Frist oder bereits verletzter Unverzüglichkeit, sonst
    ehrlich `.offen`);
  - Zeitachse relativ zur Ausgangsentscheidung (bildet auch Fälle ohne Überprüfungsersuchen oder
    mit Berichtigung vor Antwort korrekt ab);
  - Explizite **Auslegungslesart `LesartArt11Abs3Fristbeginn`** zum Fristbeginn („nach Annahme der
    Entscheidung“ — Ausgangsentscheidung Abs. 1 vs. Überprüfungs- oder Feststellungsentscheidung);
  - **Art. 11 Abs. 5 (P2B-Ausschluss):** Vollständige Nichtanwendbarkeit des gesamten Art. 11 für
    Plattformarbeit leistende Personen, die zugleich „gewerbliche Nutzer“ i. S. d. Art. 2 Nr. 1
    VO (EU) 2019/1150 sind.
* **Art. 12–15 (Sicherheit und Gesundheitsschutz, Unterrichtung/Anhörung mit 250er-Schwelle und
  Selbstständigen-Vertreter):**
  - Arbeitsschutzpflichten nach Art. 12 Abs. 1, 3 und 5 ausschließlich für Plattformbeschäftigte
    (Art. 12 Abs. 2 als Zitat/Verweis auf RL 89/391/EWG);
  - Sachverständigenunterstützung mit **250-Arbeitnehmer-Schwelle** für die verpflichtende
    Kostentragung durch die Plattform (`> 250` Arbeitnehmer im betreffenden Mitgliedstaat, Art. 13
    Abs. 3 Satz 2; Art. 13 Abs. 1–2 als Zitat/Verweis auf RL 2002/14/EG);
  - Direkte Unterrichtung der Plattformbeschäftigten mangels Vertretern (Art. 14);
  - Begrenzte Rechte der Vertreter von Nicht-Plattformbeschäftigten abschließend auf Art. 8 Abs. 2,
    Art. 9 Abs. 1 und 4, Art. 10 Abs. 4 sowie Art. 11 Abs. 2 (unter Respektierung des
    P2B-Ausschlusses nach Art. 11 Abs. 5!) — beschränkt auf den Schutz personenbezogener Daten
    (Art. 15).

Modellabdeckung:
* **Mit Entscheidungsfunktionen und Beweisen formalisiert:** Art. 7 Abs. 1–3, Art. 8 Abs. 1–2,
  Art. 9 Abs. 6 (Portabilität & Direktübermittlung), Art. 10 Abs. 1–2 und 5, Art. 11 Abs. 1–3 und 5,
  Art. 12 Abs. 1, 3 und 5, Art. 13 Abs. 3 Satz 2, Art. 14, Art. 15.
* **Überwiegend als wörtliches Zitat, Typ oder Teilregel abgebildet:** Art. 9 Abs. 1–5,
  Art. 10 Abs. 3–4, Art. 11 Abs. 4, Art. 12 Abs. 2 und 4, Art. 13 Abs. 1–2.

Lesarten:
* `LesartArt10Abs2SchutzAufsichtspersonen`: `.deWortlautSollten` (DE: „Sie sollten vor Entlassung
  … geschützt sein“ — unverbindliche Soll-Formulierung) vs. `.enFrWortlautVerbindlich` (EN: *„Those
  persons shall enjoy protection“*, FR: *„Ces personnes bénéficient d’une protection“* — zwingender
  Entlassungs- und Benachteiligungsschutz).
* `LesartArt11Abs3Fristbeginn`: `.abAusgangsentscheidungAbs1` (wörtlicher Rückbezug von „nach
  Annahme der Entscheidung“ auf „die in Absatz 1 genannte Entscheidung“ → Fristparadoxon bei
  Überprüfungsersuchen nach Tag 14 oder Ausschöpfung der 14-Tage-Antwortfrist aus Abs. 2) vs.
  `.abUeberpruefungsOderFeststellungsentscheidung` (teleologische Anknüpfung an die
  Überprüfungsentscheidung nach Abs. 2).

Nicht modelliert:
* Einzelfallbewertung unbestimmter Begriffe („unverzüglich“, „hinreichend genau und angemessen
  begründet“, „übermäßiger Druck“, „verhältnismäßige Kosten“ des Sachverständigen, „wesentliche
  Änderungen“): diese werden ehrlich als `Option Bool` übergeben und liefern bei `none` stets
  `Ergebnis.offen`.
* Einzelheiten nationaler Disziplinar- und Kündigungsverfahren (Art. 11 Abs. 4), der
  Arbeitsschutz-Rahmenrichtlinie 89/391/EWG (Art. 12 Abs. 1–2) sowie der Richtlinien 2002/14/EG
  und 2009/38/EG (Art. 13 Abs. 1–2).
-/

namespace EuLawLean.Plattformarbeit

open EuLawLean

/-! ## Wörtliche Zitate (`32024L2831`, Art. 7–15 & ErwG 39, 41, 54) -/

def art7_1_bis_3 : Zitat := zitat "32024L2831" "Art. 7 Abs. 1–3"
  "(1) Digitale Arbeitsplattformen dürfen mittels automatisierter Beobachtungssysteme oder \
  automatisierter Entscheidungssysteme nicht a) personenbezogene Daten über den emotionalen oder \
  psychischen Zustand einer Person, die Plattformarbeit leistet, verarbeiten; b) personenbezogene \
  Daten über private Gespräche verarbeiten, einschließlich des Austauschs mit anderen Personen, \
  die Plattformarbeit leisten, und den Vertretern der Personen, die Plattformarbeit leisten; c) \
  personenbezogene Daten einer Person erheben, die Plattformarbeit leistet, während diese Person \
  die Plattformarbeit nicht ausführt oder anbietet; d) personenbezogene Daten verarbeiten, um die \
  Ausübung von Grundrechten gemäß der Charta, einschließlich der Vereinigungsfreiheit, dem Recht \
  auf Kollektivverhandlungen und Kollektivmaßnahmen oder dem Recht auf Unterrichtung und Anhörung, \
  vorherzusagen; e) personenbezogene Daten verarbeiten, um Schlüsse zu ziehen in Bezug auf Rasse \
  oder ethnische Herkunft, Migrationsstatus, politische Ansichten, religiöse oder weltanschauliche \
  Überzeugungen, eine Behinderung, den Gesundheitszustand, einschließlich chronischer Krankheiten \
  oder einer Infektion mit HIV, den emotionalen oder psychischen Zustand, die Mitgliedschaft in \
  einer Gewerkschaft, das Sexualleben oder die sexuelle Orientierung; f) biometrische Daten im \
  Sinne von Artikel 4 Nummer 14 der Verordnung (EU) 2016/679 einer Person, die Plattformarbeit \
  leistet, verarbeiten, um die Identität dieser Person festzustellen, indem diese Daten mit den in \
  einer Datenbank gespeicherten biometrischen Daten von natürlichen Personen abgeglichen werden. \
  (2) Dieser Artikel gilt für alle Personen, die Plattformarbeit leisten, ab Beginn des \
  Einstellungs- oder Auswahlverfahrens. (3) Dieser Artikel gilt neben automatisierten \
  Beobachtungssystemen und automatisierten Entscheidungssystemen auch, wenn digitale \
  Arbeitsplattformen automatisierte Systeme nutzen, um Entscheidungen zu treffen oder zu \
  unterstützen, die sich in irgendeiner Weise auf Personen, die Plattformarbeit leisten, auswirken."

def erwg39_einwilligung : Zitat := zitat "32024L2831" "ErwG 39"
  "Im besonderen Fall der Plattformarbeit kann jedoch nicht davon ausgegangen werden, dass \
  Personen, die Plattformarbeit leisten, der Verarbeitung ihrer personenbezogenen Daten freiwillig \
  zugestimmt haben. Aufgrund des Machtungleichgewichts zwischen einer Plattformarbeit leistenden \
  Person und der digitalen Arbeitsplattform können Personen, die Plattformarbeit leisten, häufig \
  nicht frei entscheiden oder sind nicht in der Lage, ihre Einwilligung ohne Beeinträchtigung ihres \
  Vertragsverhältnisses zu verweigern oder zu widerrufen. Daher sollten digitale Arbeitsplattformen \
  die personenbezogenen Daten von Personen, die Plattformarbeit leisten, nicht aufgrund der Annahme \
  verarbeiten, dass eine Plattformarbeit leistende Person der Verarbeitung ihrer personenbezogenen \
  Daten zugestimmt hat."

def erwg41_biometrie_1zu1 : Zitat := zitat "32024L2831" "ErwG 41"
  "Digitale Arbeitsplattformen sollten keine biometrischen Daten von Plattformarbeit leistenden \
  Personen zum Zweck der Identifizierung verarbeiten, d. h. zur Feststellung der Identität einer \
  Person durch Abgleich ihrer biometrischen Daten mit den in einer Datenbank gespeicherten \
  biometrischen Daten mehrerer Personen (1:n-Abgleich). Dies berührt nicht die Möglichkeit der \
  digitalen Arbeitsplattformen, eine biometrische Verifizierung vorzunehmen, d. h. die Identität \
  einer Person durch Abgleich ihrer biometrischen Daten mit zuvor bereitgestellten Daten derselben \
  Person (1:1-Abgleich oder Authentifizierung) festzustellen, wenn eine solche Verarbeitung \
  personenbezogener Daten nach der Verordnung (EU) 2016/679 oder anderen einschlägigen \
  Rechtsvorschriften der Union und der Mitgliedstaaten ansonsten rechtmäßig ist."

def art8_1_bis_2 : Zitat := zitat "32024L2831" "Art. 8 Abs. 1–2"
  "(1) Die Verarbeitung personenbezogener Daten durch eine digitale Arbeitsplattform mittels \
  automatisierter Beobachtungssysteme oder automatisierter Entscheidungssysteme ist ein \
  Verarbeitungsverfahren, das voraussichtlich ein hohes Risiko für die Rechte und Freiheiten \
  natürlicher Personen im Sinne des Artikels 35 Absatz 1 der Verordnung (EU) 2016/679 zur Folge \
  hat. Digitale Arbeitsplattformen, die als Verantwortliche im Sinne von Artikel 4 Nummer 7 der \
  Verordnung (EU) 2016/679 agieren, holen den Standpunkt der Personen, die Plattformarbeit leisten, \
  und ihrer Vertreter ein, wenn sie gemäß der genannten Bestimmung eine Abschätzung der Folgen der \
  Verarbeitung personenbezogener Daten mittels automatisierter Beobachtungssysteme oder \
  automatisierter Entscheidungssysteme auf den Schutz personenbezogener Daten von Personen, die \
  Plattformarbeit leisten, einschließlich auf die in Artikel 7 der vorliegenden Richtlinie \
  festgelegten Einschränkungen bei der Verarbeitung, durchführen. (2) Digitale Arbeitsplattformen \
  stellen den Arbeitnehmervertretern die in Absatz 1 genannte Abschätzung zur Verfügung."

def art9_1 : Zitat := zitat "32024L2831" "Art. 9 Abs. 1"
  "(1) Die Mitgliedstaaten verpflichten digitale Arbeitsplattformen, Personen, die Plattformarbeit \
  leisten, Vertreter der Plattformbeschäftigen und auf Ersuchen die nationalen zuständigen Behörden \
  über die Nutzung automatisierter Beobachtungssysteme oder automatisierter Entscheidungssysteme zu \
  informieren."

def art9_3 : Zitat := zitat "32024L2831" "Art. 9 Abs. 3"
  "(3) Digitale Arbeitsplattformen stellen Personen, die Plattformarbeit leisten in prägnanter Form \
  die in Absatz 1 genannten Informationen über die Systeme und ihre Merkmale, die sich direkt auf \
  sie und, soweit anwendbar auch auf ihre Arbeitsbedingungen, auswirken, zu Verfügung, a) spätestens \
  am ersten Arbeitstag; b) vor der Einführung von Änderungen, die sich auf die Arbeitsbedingungen, \
  die Arbeitsorganisation oder die Beobachtung der Arbeitsleistung auswirken; und c) jederzeit auf \
  Anfrage."

def art9_5_bis_6 : Zitat := zitat "32024L2831" "Art. 9 Abs. 5–6"
  "(5) Digitale Arbeitsplattformen stellen Personen, die sich in einem Einstellungs- oder \
  Auswahlverfahren befinden, die in Absatz 1 genannten Informationen zur Verfügung. Die \
  Informationen werden im Einklang mit Absatz 2 zur Verfügung gestellt, sind prägnant formuliert, \
  betreffen nur die automatisierten Beobachtungssysteme oder automatisierten Entscheidungssysteme, \
  die in diesem Verfahren zur Anwendung kommen, und werden vor Beginn des Einstellungs- oder \
  Auswahlverfahrens bereitgestellt. (6) Personen, die Plattformarbeit leisten, haben das Recht auf \
  die Übertragbarkeit der personenbezogenen Daten, die durch ihre Arbeit im Rahmen der \
  automatisierten Beobachtungssysteme oder automatisierten Entscheidungssysteme einer digitalen \
  Arbeitsplattform generiert werden, einschließlich Bewertungen und Beurteilungen, ohne dass \
  dadurch die Rechte des Empfängers der Dienstleistung gemäß der Verordnung (EU) 2016/679 berührt \
  werden. Die digitale Arbeitsplattform stellt Personen, die Plattformarbeit leisten, unentgeltlich \
  Instrumente zur Verfügung, die die wirksame Ausübung ihrer in Artikel 20 der Verordnung (EU) \
  2016/679 und in Unterabsatz 1 des vorliegenden Absatzes genannten Rechte auf Datenübertragung \
  erleichtern. Wenn die Person, die Plattformarbeit leistet, dies verlangt, übermittelt die \
  digitale Arbeitsplattform diese personenbezogenen Daten direkt an einen Dritten."

def art10_1_bis_5 : Zitat := zitat "32024L2831" "Art. 10 Abs. 1–5"
  "(1) Die Mitgliedstaaten stellen sicher, dass digitale Arbeitsplattformen beaufsichtigen und unter \
  Einbeziehung von Arbeitnehmervertretern regelmäßig, und jedenfalls alle zwei Jahre, bewerten, wie \
  sich einzelne Entscheidungen, die von automatisierten Beobachtungssystemen und automatisierten \
  Entscheidungssystemen getroffen oder unterstützt werden, auf Personen, die Plattformarbeit \
  leisten, einschließlich gegebenenfalls auf ihre Arbeitsbedingungen und ihre Gleichbehandlung am \
  Arbeitsplatz, auswirken. (2) Die Mitgliedstaaten verpflichten digitale Arbeitsplattformen, für \
  ausreichend personelle Ressourcen zu sorgen, um die Auswirkungen einzelner Entscheidungen wirksam \
  zu beaufsichtigen und zu beurteilen, die durch automatisierte Beobachtungssysteme oder \
  automatisierte Entscheidungssysteme getroffen oder unterstützt werden. Die Personen, die von der \
  digitalen Arbeitsplattform mit Aufsichts- und Beurteilungsfunktionen betraut werden, verfügen \
  über die für die Wahrnehmung dieser Funktion erforderlichen Kompetenzen, Schulungen und \
  Befugnisse, einschließlich für die Aufhebung automatisierter Entscheidungen. Sie sollten vor \
  Entlassung oder Maßnahmen gleicher Wirkung, Disziplinarmaßnahmen oder anderen Benachteiligungen \
  bei der Ausübung ihrer Funktionen geschützt sein. (3) Wird bei der Beaufsichtigung und Bewertung \
  gemäß Absatz 1 ein hohes Risiko der Diskriminierung am Arbeitsplatz durch den Einsatz \
  automatisierter Beobachtungssysteme oder automatisierter Entscheidungssysteme ermittelt oder \
  festgestellt, dass einzelne Entscheidungen, die von automatisierten Beobachtungssystemen und \
  automatisierten Entscheidungssystemen getroffen oder unterstützt werden, die Rechte einer Person, \
  die Plattformarbeit leistet, verletzt haben, so leitet die digitale Arbeitsplattform die \
  erforderlichen Schritte ein, gegebenenfalls einschließlich der Änderung des automatisierten \
  Beobachtungssystems und automatisierten Entscheidungssystems oder der Einstellung seiner Nutzung, \
  um solche Entscheidungen in Zukunft zu vermeiden. (4) Informationen über die Bewertung gemäß \
  Absatz 1 werden Vertretern von Plattformbeschäftigten übermittelt. Digitale Arbeitsplattformen \
  stellen diese Informationen auch Personen, die Plattformarbeit leisten, und den nationalen \
  zuständigen Behörden auf Anfrage zur Verfügung. (5) Jedwede Entscheidung in Bezug auf die \
  Beschränkung, Aussetzung oder Beendigung des Vertragsverhältnisses oder des Kontos einer Person, \
  die Plattformarbeit leistet, oder jede andere Entscheidung mit gleichwertigen nachteiligen \
  Auswirkungen ist von einem Menschen zu treffen."

def art11_1_bis_5 : Zitat := zitat "32024L2831" "Art. 11 Abs. 1–5"
  "(1) Die Mitgliedstaaten stellen sicher, dass Personen, die Plattformarbeit leisten, das Recht \
  haben, von der digitalen Arbeitsplattform unverzüglich eine mündliche oder schriftliche Erklärung \
  für jede von einem automatisierten Entscheidungssystem getroffene oder unterstützte Entscheidung \
  zu erhalten. Die Erklärung ist in transparenter und verständlicher Form in klarer und einfacher \
  Sprache bereitzustellen. Die Mitgliedstaaten stellen sicher, dass digitale Arbeitsplattformen \
  Personen, die Plattformarbeit leisten, Zugang zu einer von der digitalen Arbeitsplattform \
  benannten Kontaktperson gewähren, mit der sie die Fakten, Umstände und Gründe, die zu der \
  Entscheidung geführt haben, erörtern und klären können. Digitale Arbeitsplattformen stellen \
  sicher, dass diese Kontaktpersonen über die für die Ausübung dieser Funktion erforderliche \
  Kompetenz, Schulung und Befugnis verfügen. Digitale Arbeitsplattformen übermitteln den Personen, \
  die Plattformarbeit leisten, unverzüglich und spätestens an dem Tag, an dem die Entscheidung \
  wirksam wird, eine schriftliche Begründung für jede von einem automatisierten Entscheidungssystem \
  getroffene oder unterstützte Entscheidung in Bezug auf die Beschränkung, Aussetzung oder \
  Beendigung des Kontos der Person, die Plattformarbeit leistet, die Verweigerung der Bezahlung für \
  von der Person, die Plattformarbeit leistet, geleistete Arbeit, den vertraglichen Status der \
  Person, die Plattformarbeit leistet, für jede Entscheidung mit ähnlicher Wirkung oder für jede \
  andere Entscheidung, die sich auf die zentralen Aspekte des Arbeits- oder sonstigen \
  Vertragsverhältnisses auswirkt. (2) Personen, die Plattformarbeit leisten, und — im Einklang mit \
  dem nationalen Recht oder den nationalen Gepflogenheiten — Vertreter, die im Namen von Personen, \
  die Plattformarbeit leisten, handeln, haben das Recht, die digitale Arbeitsplattform um \
  Überprüfung der in Absatz 1 genannten Entscheidungen zu ersuchen. Die digitale Arbeitsplattform \
  beantwortet ein solches Ersuchen, indem sie der Person, die Plattformarbeit leistet, \
  unverzüglich, in jedem Fall aber innerhalb von zwei Wochen nach Eingang des Ersuchens, eine \
  hinreichend genaue und angemessen begründete Antwort in einem schriftlichen Dokument übermittelt, \
  bei dem es sich auch um ein elektronisches Dokument handeln kann. (3) Verstößt die in Absatz 1 \
  genannte Entscheidung gegen die Rechte einer Person, die Plattformarbeit leistet, so berichtigt \
  die digitale Arbeitsplattform diese Entscheidung unverzüglich, in jedem Fall aber innerhalb von \
  zwei Wochen nach Annahme der Entscheidung. Ist eine solche Berichtigung nicht möglich, so bietet \
  die digitale Arbeitsplattform eine angemessene Entschädigung für den entstandenen Schaden an. Die \
  digitale Arbeitsplattform leitet in jedem Fall die erforderlichen Schritte ein, gegebenenfalls \
  einschließlich der Änderung des automatisierten Entscheidungssystems oder der Einstellung seiner \
  Nutzung, um solche Entscheidungen in Zukunft zu vermeiden. (4) Dieser Artikel lässt die im \
  nationalen Recht festgelegten bzw. gemäß nationalen Kollektiv- bzw. Tarifverträgen und \
  Gepflogenheiten geregelten Disziplinar- und Kündigungsverfahren unberührt. (5) Dieser Artikel \
  gilt nicht für Personen, die Plattformarbeit leisten und auch „gewerbliche Nutzer“ im Sinne von \
  Artikel 2 Nummer 1 der Verordnung (EU) 2019/1150 sind."

def art12_1_bis_5 : Zitat := zitat "32024L2831" "Art. 12 Abs. 1–5"
  "(1) Unbeschadet der Richtlinie 89/391/EWG und der damit zusammenhängenden Richtlinien im Bereich \
  Sicherheit und Gesundheitsschutz bei der Arbeit müssen digitale Arbeitsplattformen in Bezug auf \
  Plattformbeschäftigte a) die Risiken automatisierter Beobachtungssysteme und automatisierter \
  Entscheidungssysteme für deren Sicherheit und Gesundheit beurteilen — insbesondere die Risiken \
  für mögliche Arbeitsunfälle sowie psychosoziale und ergonomische Risiken; b) bewerten, ob die \
  Schutzvorkehrungen dieser Systeme angesichts der besonderen Merkmale der Arbeitsumgebung den \
  ermittelten Risiken angemessen sind; c) geeignete Präventions- und Schutzmaßnahmen einführen. \
  (2) In Bezug auf die Anforderungen gemäß Absatz 1 stellen digitale Arbeitsplattformen eine \
  wirksame Unterrichtung und Anhörung und die Beteiligung von Plattformbeschäftigten und/oder ihren \
  Vertretern gemäß den Artikeln 10 und 11 der Richtlinie 89/391/EWG sicher. (3) Digitale \
  Arbeitsplattformen dürfen automatisierte Beobachtungssysteme oder automatisierte \
  Entscheidungssysteme nicht in einer Weise einsetzen, durch die übermäßiger Druck auf \
  Plattformbeschäftigte ausgeübt oder die Sicherheit und körperliche und psychische Gesundheit von \
  Plattformbeschäftigten auf andere Weise gefährdet wird. (4) Dieser Artikel gilt neben \
  automatisierten Entscheidungssystemen auch für Fälle, in denen digitale Arbeitsplattformen \
  automatisierte Systeme nutzen, um Entscheidungen zu treffen oder zu unterstützen, die sich in \
  irgendeiner Weise auf Plattformbeschäftigte auswirken. (5) Um die Sicherheit und Gesundheit von \
  Plattformbeschäftigten, einschließlich vor Gewalt und Belästigung, zu gewährleisten, stellen die \
  Mitgliedstaaten sicher, dass digitale Arbeitsplattformen Präventionsmaßnahmen, einschließlich der \
  Einrichtung wirksamer Meldekanäle, ergreifen."

def art13_1_bis_3 : Zitat := zitat "32024L2831" "Art. 13 Abs. 1–3"
  "(1) Diese Richtlinie lässt die Richtlinie 89/391/EWG in Bezug auf die Unterrichtung und Anhörung \
  sowie die Richtlinien 2002/14/EG und 2009/38/EG des Europäischen Parlaments und des Rates (18) \
  unberührt. (2) Die Mitgliedstaaten stellen sicher, dass sich die Unterrichtung und Anhörung von \
  Arbeitnehmervertretern durch digitale Arbeitsplattformen im Sinne des Artikels 2 Buchstaben f und \
  g der Richtlinie 2002/14/EG auch auf Entscheidungen erstrecken, die voraussichtlich zur \
  Einführung automatisierter Beobachtungssystem oder automatisierter Entscheidungssysteme oder zu \
  wesentlichen Änderungen bei deren Nutzung führen. Für die Zwecke dieses Absatzes erfolgt die \
  Unterrichtung und Anhörung der Arbeitnehmervertreter nach den gleichen Regelungen für die \
  Ausübung der Rechte auf Unterrichtung und Anhörung, wie sie in der Richtlinie 2002/14/EG \
  festgelegt sind. (3) Die Vertreter der Plattformbeschäftigten können von einem Sachverständigen \
  ihrer Wahl unterstützt werden, sofern dies erforderlich ist, um die Angelegenheit, die Gegenstand \
  der Unterrichtung und Anhörung ist, zu prüfen und eine Stellungnahme abzugeben. Beschäftigt eine \
  digitale Arbeitsplattform in dem betreffenden Mitgliedstaat mehr als 250 Arbeitnehmer, so werden \
  die Kosten für den Sachverständigen von der digitalen Arbeitsplattform getragen, sofern sie \
  verhältnismäßig sind. Die Mitgliedstaaten können bestimmen, wie oft um einen Sachverständigen \
  ersucht werden darf, wobei die Wirksamkeit der Unterstützung durch Sachverständige gewährleistet \
  sein muss."

def art14_zitat : Zitat := zitat "32024L2831" "Art. 14"
  "Gibt es keine Vertreter von Plattformbeschäftigten, stellen die Mitgliedstaaten sicher, dass die \
  digitale Arbeitsplattform die betreffenden Plattformbeschäftigten direkt über Entscheidungen \
  informiert, die wahrscheinlich zur Einführung automatisierter Beobachtungssysteme oder \
  automatisierter Entscheidungssysteme oder zu wesentlichen Änderungen bei deren Nutzung führen. \
  Die Informationen werden in einem schriftlichen Dokument, wobei es sich auch um ein \
  elektronisches Dokument handeln kann, zur Verfügung gestellt. Sie sind in transparenter \
  verständlicher und leicht zugänglicher Form in klarer und einfacher Sprache bereitzustellen."

def art15_zitat : Zitat := zitat "32024L2831" "Art. 15"
  "Vertreter von Personen, die Plattformarbeit leisten, bei denen es sich nicht um \
  Arbeitnehmervertreter handelt, müssen nur insoweit in der Lage sein, die Arbeitnehmervertretern in \
  Artikel 8 Absatz 2, Artikel 9 Absätze 1 und 4, Artikel 10 Absatz 4 und Artikel 11 Absatz 2 \
  gewährten Rechte auszuüben, als sie im Namen von Personen, die Plattformarbeit leisten und keine \
  Plattformbeschäftigten sind, in Bezug auf den Schutz ihrer personenbezogenen Daten handeln."

/-! ## Verbotene Datenverarbeitungen (Art. 7 Abs. 1–3) -/

/-- Alle 10 sensiblen Merkmale, auf die nach **Art. 7 Abs. 1 Buchst. e** keine Schlüsse gezogen
    werden dürfen (darunter Merkmale, die über Art. 9 Abs. 1 DSGVO hinausgehen, insbesondere
    `migrationsstatus` und `emotionalerOderPsychischerZustand`). -/
inductive SensiblesMerkmalArt7Abs1e where
  | rasseOderEthnischeHerkunft
  | migrationsstatus
  | politischeAnsichten
  | religioeseOderWeltanschaulicheUeberzeugungen
  | behinderung
  | gesundheitszustandEinschlChronischOderHiv
  | emotionalerOderPsychischerZustand
  | gewerkschaftsmitgliedschaft
  | sexualleben
  | sexuelleOrientierung
deriving DecidableEq, Repr

namespace SensiblesMerkmalArt7Abs1e

def alle : List SensiblesMerkmalArt7Abs1e :=
  [ rasseOderEthnischeHerkunft, migrationsstatus, politischeAnsichten,
    religioeseOderWeltanschaulicheUeberzeugungen, behinderung,
    gesundheitszustandEinschlChronischOderHiv, emotionalerOderPsychischerZustand,
    gewerkschaftsmitgliedschaft, sexualleben, sexuelleOrientierung ]

theorem alle_laenge : alle.length = 10 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (m : SensiblesMerkmalArt7Abs1e) : m ∈ alle := by
  cases m <;> decide

/-- Kennzeichnet Merkmale in Art. 7 Abs. 1 Buchst. e, die nicht als eigenständige Kategorie in
    Art. 9 Abs. 1 DSGVO aufgeführt sind (insb. Migrationsstatus sowie der emotionale oder
    psychische Zustand ohne Krankheitswert). -/
def gehtUeberArt9Abs1DSGVOHinaus : SensiblesMerkmalArt7Abs1e → Bool
  | .migrationsstatus => true
  | .emotionalerOderPsychischerZustand => true
  | _ => false

end SensiblesMerkmalArt7Abs1e

/-- Verarbeitungsgegenstand im Rahmen des Art. 7 Abs. 1 Buchst. a–f (einschließlich der
    Negativabgrenzung für 1:1-Biometrie-Verifizierung nach ErwG 41 und zulässiger
    Standard-Arbeitsdaten). -/
inductive VerarbeitungsartArt7 where
  /-- Buchst. a: Personenbezogene Daten über den emotionalen oder psychischen Zustand. -/
  | emotionalerOderPsychischerZustand
  /-- Buchst. b: Personenbezogene Daten über private Gespräche (inkl. Austausch mit Kollegen und
      Vertretern). -/
  | privateGespraecheUndVertreterAustausch
  /-- Buchst. c: Datenerhebung, während die Person Plattformarbeit weder ausführt noch anbietet. -/
  | datenerhebungAusserhalbArbeitszeitOderAngebot
  /-- Buchst. d: Vorhersage der Ausübung von Grundrechten gemäß der Charta (Vereinigungsfreiheit,
      Kollektivverhandlungen und Kollektivmaßnahmen, Unterrichtung und Anhörung). -/
  | vorhersageGrundrechtsausuebung
  /-- Buchst. e: Schlüsse ziehen auf eines der geschützten Merkmale des Art. 7 Abs. 1 Buchst. e. -/
  | ableitungSensiblerKategorien (merkmal : SensiblesMerkmalArt7Abs1e)
  /-- Buchst. f: Biometrische Daten (Art. 4 Nr. 14 DSGVO) zum 1:n-Datenbankabgleich zwecks
      Identitätsfeststellung. -/
  | biometrischeIdentifizierung1ZuN
  /-- ErwG 41 (Gegenbeispiel): Biometrische 1:1-Verifizierung/Authentifizierung gegen zuvor
      bereitgestellte Daten derselben Person (nicht durch Art. 7 Abs. 1 Buchst. f verboten;
      Rechtmäßigkeit nach DSGVO bleibt gesondert zu prüfen). -/
  | biometrischeVerifizierung1Zu1ErwG41
  /-- Sonstige auftragsbezogene Datenverarbeitung ohne Berührung der Verbote a–f. -/
  | sonstigeAuftragsdatenOhneVerbot
deriving DecidableEq, Repr

/-- Art des eingesetzten Systems nach Art. 7 Abs. 1 und Abs. 3. -/
inductive SystemtypArt7 where
  /-- Art. 2 Abs. 1 Buchst. h: Automatisiertes Beobachtungssystem. -/
  | automatisiertesBeobachtungssystem
  /-- Art. 2 Abs. 1 Buchst. i: Automatisiertes Entscheidungssystem. -/
  | automatisiertesEntscheidungssystem
  /-- Art. 7 Abs. 3: Sonstiges automatisiertes System, das Entscheidungen trifft oder unterstützt,
      die sich in irgendeiner Weise auf Plattformarbeit leistende Personen auswirken. -/
  | sonstigesAutomatisiertesSystemArt7Abs3
  /-- Rein manuelle Verarbeitung ohne Einsatz automatisierter Systeme. -/
  | reinManuellOhneAutomatisiertesSystem
deriving DecidableEq, Repr

/-- Verfahrensphase nach Art. 7 Abs. 2. -/
inductive VerfahrensPhaseArt7Abs2 where
  /-- Bereits ab Beginn des Einstellungs- oder Auswahlverfahrens (Art. 7 Abs. 2). -/
  | einstellungsOderAuswahlverfahren
  /-- Laufende Plattformarbeit. -/
  | laufendePlattformarbeit
deriving DecidableEq, Repr

/-- Sachverhalt einer Datenverarbeitung durch eine digitale Arbeitsplattform zur Prüfung der
    absoluten Verbote nach Art. 7 Abs. 1–3. -/
structure VerarbeitungsLageArt7 where
  verarbeitungsart : VerarbeitungsartArt7
  systemtyp : SystemtypArt7
  /-- Beschäftigungsstatus der betroffenen Person (für Art. 7 unerheblich — gilt auch für
      Selbstständige ohne Arbeitsverhältnis, Art. 1 Abs. 2 UAbs. 2 & Art. 7 Abs. 2!). -/
  status : BeschaeftigungsstatusArt1Und2 := .selbststaendigerOhneArbeitsverhaeltnis
  /-- Verfahrensphase (Art. 7 Abs. 2: gilt bereits ab Beginn des Einstellungs- oder
      Auswahlverfahrens). -/
  phase : VerfahrensPhaseArt7Abs2 := .laufendePlattformarbeit
  /-- Behauptete Einwilligung der Person (nach ErwG 39 und dem absoluten Verbot in Art. 7 Abs. 1
      rechtlich unbeachtlich!). -/
  behaupteteEinwilligung : Bool := false
  /-- Medizinische oder Sicherheitsgründe (in Art. 5 Abs. 1 Buchst. f KI-VO eine Ausnahme, in
      Art. 7 Abs. 1 Buchst. a Plattformarbeit-RL hingegen KEINE Ausnahme!). -/
  medizinischeOderSicherheitsgruende : Bool := false
deriving DecidableEq, Repr

/-- Prüft, ob der Verarbeitungsgegenstand einem der sechs absoluten Verbote des Art. 7 Abs. 1
    Buchst. a–f unterfällt. -/
def istVerboteneKategorieArt7Abs1 : VerarbeitungsartArt7 → Bool
  | .emotionalerOderPsychischerZustand => true
  | .privateGespraecheUndVertreterAustausch => true
  | .datenerhebungAusserhalbArbeitszeitOderAngebot => true
  | .vorhersageGrundrechtsausuebung => true
  | .ableitungSensiblerKategorien _ => true
  | .biometrischeIdentifizierung1ZuN => true
  | .biometrischeVerifizierung1Zu1ErwG41 => false
  | .sonstigeAuftragsdatenOhneVerbot => false

/-- Ist das System nach Art. 7 Abs. 1 oder Abs. 3 erfasst? -/
def istAutomatisiertesSystemArt7 : SystemtypArt7 → Bool
  | .automatisiertesBeobachtungssystem => true
  | .automatisiertesEntscheidungssystem => true
  | .sonstigesAutomatisiertesSystemArt7Abs3 => true
  | .reinManuellOhneAutomatisiertesSystem => false

/-- Prüft nach **Art. 7 Abs. 1–3**, ob die Verarbeitung durch die digitale Arbeitsplattform
    **verboten** ist (`.ja` = absolut verboten nach Art. 7; `.nein` = nicht nach Art. 7 verboten,
    unbeschadet der DSGVO!).
    Das Verbot ist **absolut**: Es gilt für Plattformbeschäftigte wie für Selbstständige, bereits
    ab dem Einstellungs- oder Auswahlverfahren, unabhängig von einer behaupteten Einwilligung und ohne
    Ausnahme für medizinische oder Sicherheitsgründe. -/
def verarbeitungVerbotenArt7 (l : VerarbeitungsLageArt7) : Ergebnis :=
  vonBool (istAutomatisiertesSystemArt7 l.systemtyp && istVerboteneKategorieArt7Abs1 l.verarbeitungsart)

/-! ## Datenschutz-Folgenabschätzung (Art. 8) und Transparenz / Datenübertragbarkeit (Art. 9) -/

/-- Sachverhaltslage zur Datenschutz-Folgenabschätzung (DSFA) nach Art. 8 Abs. 1–2. -/
structure DsfaLageArt8 where
  /-- Werden personenbezogene Daten mittels automatisierter Beobachtungs- oder Entscheidungssysteme
      verarbeitet (löst die gesetzliche Hochrisiko-Fiktion nach Art. 35 Abs. 1 DSGVO aus)? -/
  nutztAutomatisierteSysteme : Bool
  /-- Wurde eine DSFA gemäß Art. 35 DSGVO einschl. Prüfung der Verbote des Art. 7 durchgeführt? -/
  dsfaDurchgefuehrt : Bool
  /-- Wurde der Standpunkt der Plattformarbeit leistenden Personen und ihrer Vertreter eingeholt
      (Art. 8 Abs. 1 Satz 2)? -/
  standpunktPersonenUndVertreterEingeholt : Bool
  /-- Wurde die DSFA den Arbeitnehmervertretern (bzw. Selbstständigen-Vertretern bzgl. Datenschutz
      nach Art. 15) zur Verfügung gestellt (Art. 8 Abs. 2)? -/
  dsfaVertreternBereitgestellt : Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1 Satz 1: Gesetzliche Pflicht zur DSFA nach Art. 35 Abs. 1 DSGVO bei Einsatz
    automatisierter Beobachtungs- oder Entscheidungssysteme. -/
def dsfaPflichtBestehtArt8 (nutztAutomatisierteSysteme : Bool) : Bool :=
  nutztAutomatisierteSysteme

/-- Art. 8 Abs. 1–2: Erfüllt die digitale Arbeitsplattform sämtliche DSFA-Anforderungen? -/
def dsfaKonformArt8 (d : DsfaLageArt8) : Bool :=
  if !d.nutztAutomatisierteSysteme then true
  else d.dsfaDurchgefuehrt && d.standpunktPersonenUndVertreterEingeholt && d.dsfaVertreternBereitgestellt

/-- Adressatenkreis und Zeitpunkt für die Transparenzpflichten nach Art. 9 Abs. 1–5. -/
inductive TransparenzAdressatArt9 where
  /-- Art. 9 Abs. 3: Plattformarbeit leistende Person (spätestens am ersten Arbeitstag, vor
      Änderungen, jederzeit auf Anfrage). -/
  | plattformarbeitLeistendePerson
  /-- Art. 9 Abs. 4: Arbeitnehmervertreter (bzw. Selbstständigen-Vertreter bzgl. Datenschutz via
      Art. 15) — umfassend und detailliert vor Anwendung, vor Änderungen, jederzeit auf Anfrage. -/
  | vertreter
  /-- Art. 9 Abs. 4 UAbs. 2: Nationale zuständige Behörden (umfassend und detailliert jederzeit
      auf Anfrage). -/
  | zustaendigeBehoerde
  /-- Art. 9 Abs. 5: Bewerber im Einstellungs- oder Auswahlverfahren (prägnant vor Beginn des
      Verfahrens). -/
  | bewerberImAuswahlverfahren
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des erweiterten Datenübertragbarkeitsrechts nach **Art. 9 Abs. 6**. -/
structure PortabilitaetLageArt9Abs6 where
  /-- Wurden die personenbezogenen Daten durch die Arbeit im Rahmen automatisierter Beobachtungs-
      oder Entscheidungssysteme generiert (einschließlich Bewertungen und Beurteilungen)? -/
  durchPlattformarbeitGeneriert : Bool
  /-- Werden Rechte des Dienstleistungsempfängers nach der DSGVO beeinträchtigt (Art. 9 Abs. 6
      UAbs. 1 a. E.)? Default `none` (ungeklärt → `.offen`; niemals stillschweigend positiv
      vorausgesetzt!). -/
  beeintraechtigtRechteDienstleistungsempfaenger : Option Bool := none
  /-- Verlangt die Person direkte Übermittlung an einen Dritten (Art. 9 Abs. 6 UAbs. 2 Satz 2)? -/
  direktuebermittlungAnDrittenVerlangt : Bool := false
deriving DecidableEq, Repr

/-- Art. 9 Abs. 6 UAbs. 1 & UAbs. 2 Satz 1: Besteht der allgemeine Anspruch auf (unentgeltliche)
    Übertragbarkeit — einschließlich durch die Plattformarbeit generierter Bewertungen und
    Beurteilungen?
    Anders als Art. 20 Abs. 1 DSGVO ist weder erforderlich, dass die Daten von der betroffenen
    Person selbst bereitgestellt wurden, noch dass die Verarbeitung auf Einwilligung/Vertrag
    beruht. Die gesonderte Pflicht zur Direktübermittlung an einen Dritten auf Verlangen prüft
    `direktuebermittlungPflichtArt9Abs6`. -/
def portabilitaetAnspruchArt9Abs6 (p : PortabilitaetLageArt9Abs6) : Ergebnis :=
  if !p.durchPlattformarbeitGeneriert then .nein
  else ergebnisNicht (vonOption p.beeintraechtigtRechteDienstleistungsempfaenger)

/-- Art. 9 Abs. 6 UAbs. 2 Satz 2: Besteht die Pflicht der digitalen Arbeitsplattform zur
    **Direktübermittlung** der übertragbaren personenbezogenen Daten an einen Dritten?
    Greift nur, wenn (1) die Person die Direktübermittlung verlangt (`direktuebermittlungAnDrittenVerlangt = true`)
    und (2) das zugrunde liegende Portabilitätsrecht nach Art. 9 Abs. 6 UAbs. 1 besteht (bleibt
    insbesondere `.offen`, wenn die Auswirkungen auf Rechte des Dienstleistungsempfängers nach der
    DSGVO ungeklärt sind). -/
def direktuebermittlungPflichtArt9Abs6 (p : PortabilitaetLageArt9Abs6) : Ergebnis :=
  if !p.direktuebermittlungAnDrittenVerlangt then .nein
  else portabilitaetAnspruchArt9Abs6 p

/-! ## Menschliche Aufsicht (Art. 10) und menschliche Überprüfung (Art. 11) -/

/-- Höchstintervall in Monaten für die regelmäßige Bewertung nach **Art. 10 Abs. 1** („regelmäßig,
    und jedenfalls alle zwei Jahre“ = `24` Monate). -/
def bewertungsIntervallMonateArt10Abs1 : Nat := 24

/-- Hält das verstrichene Intervall seit der letzten Bewertung (in Monaten) die Zweijahresgrenze
    des Art. 10 Abs. 1 ein (`≤ 24` Monate)? -/
def bewertungsIntervallKonformArt10Abs1 (monateSeitLetzterBewertung : Nat) : Bool :=
  decide (monateSeitLetzterBewertung ≤ bewertungsIntervallMonateArt10Abs1)

/-- **Sprachfassungs-Lesart zu Art. 10 Abs. 2 Satz 3** (Schutz der mit Aufsichts- und
    Beurteilungsfunktionen betrauten Personen vor Entlassung, Disziplinarmaßnahmen und
    Benachteiligungen):
    * `.deWortlautSollten`: Die deutsche Fassung verwendet den unverbindlichen Konjunktiv
      („Sie **sollten** vor Entlassung oder Maßnahmen gleicher Wirkung, Disziplinarmaßnahmen oder
      anderen Benachteiligungen bei der Ausübung ihrer Funktionen geschützt sein“) — lässt ohne
      verbindliche Umsetzung eine Rechtspflicht offen (`.offen`).
    * `.enFrWortlautVerbindlich`: Die englische (*„Those persons **shall enjoy** protection from
      dismissal or its equivalent, disciplinary measures and other adverse treatment“*) und
      französische Fassung (*„Ces personnes **bénéficient** d’une protection contre le licenciement
      …“*) normieren eine zwingende unionsrechtliche Schutzpflicht (`.ja`). -/
inductive LesartArt10Abs2SchutzAufsichtspersonen where
  | deWortlautSollten
  | enFrWortlautVerbindlich
deriving DecidableEq, Repr

/-- Besteht nach Art. 10 Abs. 2 Satz 3 eine zwingende unionsrechtliche Schutzpflicht zugunsten der
    mit Aufsichts- und Beurteilungsfunktionen betrauten Personen? -/
def zwingenderSchutzAufsichtspersonenArt10Abs2
    (l : LesartArt10Abs2SchutzAufsichtspersonen) : Ergebnis :=
  match l with
  | .deWortlautSollten => .offen
  | .enFrWortlautVerbindlich => .ja

/-- Entscheidungskategorie für das **absolute Verbot vollautomatisierter Entscheidungen** nach
    **Art. 10 Abs. 5**. -/
inductive EntscheidungsArtArt10Abs5 where
  /-- Beschränkung des Vertragsverhältnisses oder Kontos (vgl. ErwG 46). -/
  | beschraenkungVertragOderKonto
  /-- Aussetzung des Vertragsverhältnisses oder Kontos. -/
  | aussetzungVertragOderKonto
  /-- Beendigung / Kündigung des Vertragsverhältnisses oder Kontos. -/
  | beendigungVertragOderKonto
  /-- Jede andere Entscheidung mit gleichwertigen nachteiligen Auswirkungen. -/
  | gleichwertigNachteiligeEntscheidung
  /-- Sonstige Entscheidung ohne entsprechende nachteilige Auswirkung (z. B. reine Routine-
      Tourenzuweisung ohne Sperr- oder Beendigungscharakter). -/
  | sonstigeEntscheidungOhneGleichwertigenNachteil
deriving DecidableEq, Repr

/-- Unterliegt die Entscheidung dem zwingenden Mensch-Vorbehalt des **Art. 10 Abs. 5**? -/
def erfordertMenschlicheEntscheidungArt10Abs5 : EntscheidungsArtArt10Abs5 → Bool
  | .beschraenkungVertragOderKonto => true
  | .aussetzungVertragOderKonto => true
  | .beendigungVertragOderKonto => true
  | .gleichwertigNachteiligeEntscheidung => true
  | .sonstigeEntscheidungOhneGleichwertigenNachteil => false

/-- Prüft nach **Art. 10 Abs. 5**, ob die Entscheidung hinsichtlich des Mensch-Vorbehalts zulässig
    ist:
    * Eine vollautomatisierte Entscheidung (`durchMenschGetroffen = false`) über Beschränkung,
      Aussetzung, Beendigung oder gleichwertig nachteilige Auswirkungen ist **ausnahmslos
      unzulässig** (`.nein`) — auch gegenüber Selbstständigen und **auch gegenüber gewerblichen
      Nutzern i. S. d. P2B-VO** (Art. 10 enthält anders als Art. 11 Abs. 5 keine P2B-Ausnahme!). -/
def entscheidungZulaessigArt10Abs5
    (art : EntscheidungsArtArt10Abs5)
    (durchMenschGetroffen : Bool)
    (_status : BeschaeftigungsstatusArt1Und2 := .selbststaendigerOhneArbeitsverhaeltnis)
    (_istGewerblicherNutzerP2B : Bool := false) : Ergebnis :=
  if erfordertMenschlicheEntscheidungArt10Abs5 art && !durchMenschGetroffen then .nein
  else .ja

/-- Höchstfrist in Kalendertagen für die begründete Antwort auf ein Überprüfungsersuchen nach
    **Art. 11 Abs. 2** („innerhalb von zwei Wochen nach Eingang des Ersuchens“ = `14` Tage). -/
def ueberpruefungsFristTageArt11Abs2 : Nat := 14

/-- Höchstfrist in Kalendertagen für die Berichtigung einer rechtswidrigen Entscheidung nach
    **Art. 11 Abs. 3 Satz 1** („innerhalb von zwei Wochen nach Annahme der Entscheidung“ = `14`
    Tage). -/
def berichtigungsFristTageArt11Abs3 : Nat := 14

/-- **Auslegungslesart zum Fristbeginn in Art. 11 Abs. 3 Satz 1** („innerhalb von zwei Wochen nach
    Annahme der Entscheidung“; EN *„within two weeks of the adoption of the decision“*; FR *„dans
    un délai de deux semaines à compter de l’adoption de la décision“*):
    * `.abAusgangsentscheidungAbs1`: Wörtlicher Bezug auf „die in Absatz 1 genannte Entscheidung“ /
      „diese Entscheidung“ im selben Satz — führt zum Fristparadoxon, sobald ein Überprüfungsersuchen
      erst nach Tag 14 gestellt wird oder die 14-Tage-Antwortfrist des Abs. 2 ausgeschöpft wird.
    * `.abUeberpruefungsOderFeststellungsentscheidung`: Teleologische Lesart — die 14-Tage-Frist
      läuft erst ab der Überprüfungsentscheidung bzw. Feststellung des Rechtsverstoßes nach Abs. 2. -/
inductive LesartArt11Abs3Fristbeginn where
  | abAusgangsentscheidungAbs1
  | abUeberpruefungsOderFeststellungsentscheidung
deriving DecidableEq, Repr

/-- Sachverhalt einer menschlichen Überprüfung nach **Art. 11 Abs. 1–5**.
    Alle Tagesangaben für Ersuchen, Feststellung, Berichtigung und Bewertungsstichtag (`pruefTag`)
    beziehen sich einheitlich auf den Tag der Annahme der Ausgangsentscheidung (Tag `0`). Dadurch
    lassen sich sowohl Fälle ohne Überprüfungsersuchen als auch Berichtigungen vor Erteilung einer
    Antwort nach Abs. 2 sowie noch laufende, noch nicht abgeschlossene Verfahren exakt abbilden,
    ohne Dauern blind aufzuaddieren. Sämtliche materiellen und Wertungsvoraussetzungen —
    einschließlich der **Unverzüglichkeit** nach Abs. 1 UAbs. 2, Abs. 2 und Abs. 3 — tragen den
    ehrlichen Default `none` (→ `.offen`). -/
structure UeberpruefungsLageArt11 where
  /-- Art. 11 Abs. 5: Ist die Plattformarbeit leistende Person zugleich „gewerblicher Nutzer“
      i. S. d. Art. 2 Nr. 1 der P2B-VO (EU) 2019/1150? (Falls `true`, gilt der gesamte Art. 11
      NICHT!) -/
  istGewerblicherNutzerP2B : Bool := false
  /-- Art. 11 Abs. 1 Sätze 1–2: Wurde unverzüglich eine transparente und verständliche Erklärung
      in klarer und einfacher Sprache bereitgestellt? -/
  erklaerungUnverzueglichVerstaendlich : Option Bool := none
  /-- Art. 11 Abs. 1 Sätze 3–4: Wurde Zugang zu einer benannten Kontaktperson mit der
      erforderlichen Kompetenz, Schulung und Befugnis gewährt? -/
  qualifizierteKontaktpersonZugaenglich : Option Bool := none
  /-- Handelt es sich um eine schwerwiegende Entscheidung nach Art. 11 Abs. 1 UAbs. 2
      (Kontobeschränkung, -aussetzung oder -beendigung, Zahlungsverweigerung, vertraglicher Status,
      zentrale Vertragsaspekte)? -/
  schwerwiegendeEntscheidungAbs1UAbs2 : Bool := true
  /-- Tage nach Wirksamwerden bis zur schriftlichen Begründung (Art. 11 Abs. 1 UAbs. 2 verlangt
      spätestens am Tag des Wirksamwerdens, also `0` Tage Verzug). -/
  begruendungVerzugTage : Nat := 0
  /-- Art. 11 Abs. 1 UAbs. 2: Wurde tatsächlich eine schriftliche Begründung übermittelt? -/
  schriftlicheBegruendungErteilt : Option Bool := none
  /-- Art. 11 Abs. 1 UAbs. 2: Wurde die schriftliche Begründung **unverzüglich** übermittelt
      (eigenständige Pflicht neben der äußersten Grenze „spätestens am Tag des Wirksamwerdens“)? -/
  schriftlicheBegruendungUnverzueglich : Option Bool := none
  /-- Art. 11 Abs. 2: Tag nach Annahme der Ausgangsentscheidung, an dem ein Überprüfungsersuchen
      eingegangen ist (`none` = es wurde kein Überprüfungsersuchen gestellt). -/
  ersuchenEingangTag : Option Nat := none
  /-- Art. 11 Abs. 2: Kalendertage vom Eingang des Ersuchens bis zur Antwort (`none` = noch keine
      Antwort übermittelt; äußerste Frist höchstens `14` Tage). -/
  antwortTageNachErsuchen : Option Nat := none
  /-- Art. 11 Abs. 2 Satz 2: Handelt es sich um eine hinreichend genaue und angemessen begründete
      Antwort in einem schriftlichen/elektronischen Dokument? -/
  antwortHinreichendBegruendetSchriftlich : Option Bool := none
  /-- Art. 11 Abs. 2 Satz 2: Wurde die Antwort **unverzüglich** übermittelt bzw. wahrt der
      bisherige Zeitablauf bei noch ausstehender Antwort die Unverzüglichkeit (eigenständige
      Pflicht neben der 14-Tage-Höchstfrist)? -/
  antwortUnverzueglich : Option Bool := none
  /-- Art. 11 Abs. 3 Satz 1: Verstößt die in Absatz 1 genannte Ausgangsentscheidung gegen die
      Rechte der Plattformarbeit leistenden Person? -/
  ausgangsentscheidungVerstoesstGegenRechte : Option Bool := none
  /-- Optionaler Tag nach Annahme der Ausgangsentscheidung, an dem der Rechtsverstoß (z. B. ohne
      oder vor einer Antwort nach Abs. 2) festgestellt wurde; bei `none` wird für die teleologische
      Lesart der Tag der Überprüfungsantwort (`ersuchenEingangTag + antwortTageNachErsuchen`)
      herangezogen. -/
  feststellungAmTagNachAusgangsentscheidung : Option Nat := none
  /-- Art. 11 Abs. 3 Satz 2: Ist eine Berichtigung der rechtswidrigen Ausgangsentscheidung möglich? -/
  berichtigungMoeglich : Option Bool := none
  /-- Art. 11 Abs. 3 Satz 1: Tatsächlicher Tag nach Annahme der Ausgangsentscheidung, an dem die
      Berichtigung vorgenommen wurde (`none` = noch keine Berichtigung erfolgt). -/
  berichtigungAmTagNachAusgangsentscheidung : Option Nat := none
  /-- Art. 11 Abs. 3 Satz 1: Erfolgte die Berichtigung **unverzüglich** bzw. wahrt der bisherige
      Zeitablauf bei noch ausstehender Berichtigung die Unverzüglichkeit (eigenständige Pflicht
      neben der 14-Tage-Höchstfrist; z. B. grundloses Warten bis Tag `13` bei möglicher sofortiger
      Berichtigung → `some false` → `.nein` unter beiden Lesarten)? -/
  berichtigungUnverzueglich : Option Bool := none
  /-- Art. 11 Abs. 3 Satz 2: Wurde bei Unmöglichkeit der Berichtigung angemessene Entschädigung
      für den entstandenen Schaden angeboten? -/
  angemesseneEntschaedigungAngeboten : Option Bool := none
  /-- Art. 11 Abs. 3 Satz 3: Wurden die erforderlichen Schritte zur künftigen Vermeidung
      (gegebenenfalls Systemänderung oder -einstellung) eingeleitet? -/
  vermeidungsmassnahmenEingeleitet : Option Bool := none
  /-- Optionaler Bewertungsstichtag (Kalendertage nach Annahme der Ausgangsentscheidung = Tag `0`)
      für die Beurteilung noch ausstehender Antworten (`antwortTageNachErsuchen = none`) oder
      Berichtigungen (`berichtigungAmTagNachAusgangsentscheidung = none`). Ohne `pruefTag` führt
      eine noch ausstehende Handlung nicht blind zu `.nein`, sondern zu `.offen`, solange keine
      Verletzung der Unverzüglichkeit (`some false`) feststeht. -/
  pruefTag : Option Nat := none
deriving DecidableEq, Repr

/-- Gilt Art. 11 überhaupt für die betroffene Person (Ausschluss nach **Art. 11 Abs. 5** für
    gewerbliche Nutzer i. S. d. P2B-VO)? -/
def art11Anwendbar (istGewerblicherNutzerP2B : Bool) : Ergebnis :=
  vonBool (!istGewerblicherNutzerP2B)

/-- **Reine äußerste Fristprüfung zu Art. 11 Abs. 2:** Hält die Antwortdauer (`tageBisAntwort`)
    die zweiwöchige Höchstfrist (`≤ 14` Kalendertage ab Eingang des Ersuchens) ein?
    Prüft **nur** die äußerste 14-Tage-Grenze — nicht Unverzüglichkeit, Schriftform oder
    inhaltliche Begründung (dafür siehe `ueberpruefungKonformArt11`). -/
def antwortFristEingehaltenArt11Abs2 (tageBisAntwort : Nat) : Bool :=
  decide (tageBisAntwort ≤ ueberpruefungsFristTageArt11Abs2)

/-- Ermittelt den maßgeblichen Referenztag (relativ zur Ausgangsentscheidung = Tag `0`) für die
    teleologische Fristlesart nach Art. 11 Abs. 3 Satz 1: vorrangig ein ausdrücklicher
    Feststellungstag, sonst der Tag der Überprüfungsantwort nach Abs. 2
    (`ersuchenEingangTag + antwortTageNachErsuchen`). -/
def feststellungsTagArt11 (u : UeberpruefungsLageArt11) : Option Nat :=
  match u.feststellungAmTagNachAusgangsentscheidung with
  | some tF => some tF
  | none =>
    match u.ersuchenEingangTag, u.antwortTageNachErsuchen with
    | some tE, some dA => some (tE + dA)
    | _, _ => none

/-- **Reine äußerste Fristprüfung zu Art. 11 Abs. 3 Satz 1:** Hält der tatsächliche
    Berichtigungstag (`berichtigungAmTagNachAusgangsentscheidung`) die 2-Wochen-Höchstfrist unter
    der gewählten `LesartArt11Abs3Fristbeginn` ein (vorausgesetzt, eine Berichtigungspflicht
    besteht)?
    * Unter `.abAusgangsentscheidungAbs1` zählt allein der Abstand zur Ausgangsentscheidung
      (`tB ≤ 14`) — auch wenn kein Überprüfungsersuchen vorlag oder die Berichtigung vor der
      Antwort nach Abs. 2 erfolgte.
    * Unter `.abUeberpruefungsOderFeststellungsentscheidung` gilt `tB ≤ tRef + 14` relativ zum
      Referenztag `feststellungsTagArt11 u` (ist kein Referenztag bekannt, genügt `tB ≤ 14` für
      `.ja`, da `tB ≤ 14 ≤ tRef + 14` für jedes `tRef`, ansonsten `.offen`).
    * Steht eine Berichtigung noch aus (`berichtigungAmTagNachAusgangsentscheidung = none`),
      liefert die äußerste Fristprüfung nur dann `.nein`, wenn der Bewertungsstichtag `pruefTag`
      die 14-Tage-Höchstfrist unter der gewählten Lesart bereits überschritten hat (`tP > 14` bzw.
      `tP > tRef + 14`); ohne `pruefTag`, vor Ablauf der Höchstfrist oder bei unbekanntem
      Referenztag unter der teleologischen Lesart liefert sie ehrlich `.offen`.
    Prüft **nur** die äußerste 14-Tage-Grenze (nicht Rechtswidrigkeit, Unverzüglichkeit oder
    Vermeidungsmaßnahmen; dafür siehe `ueberpruefungKonformArt11`). -/
def berichtigungsAeussersteFristArt11Abs3
    (l : LesartArt11Abs3Fristbeginn)
    (u : UeberpruefungsLageArt11) : Ergebnis :=
  match u.berichtigungAmTagNachAusgangsentscheidung with
  | none =>
    match u.pruefTag with
    | none => .offen
    | some tP =>
      match l with
      | .abAusgangsentscheidungAbs1 =>
        if berichtigungsFristTageArt11Abs3 < tP then .nein else .offen
      | .abUeberpruefungsOderFeststellungsentscheidung =>
        match feststellungsTagArt11 u with
        | some tRef =>
          if tRef + berichtigungsFristTageArt11Abs3 < tP then .nein else .offen
        | none => .offen
  | some tB =>
    match l with
    | .abAusgangsentscheidungAbs1 =>
      vonBool (decide (tB ≤ berichtigungsFristTageArt11Abs3))
    | .abUeberpruefungsOderFeststellungsentscheidung =>
      match feststellungsTagArt11 u with
      | some tRef => vonBool (decide (tB ≤ tRef + berichtigungsFristTageArt11Abs3))
      | none => if tB ≤ berichtigungsFristTageArt11Abs3 then .ja else .offen

/-- **Materielle Gesamtprüfung der Einhaltung von Art. 11 Abs. 1–3 und 5:**
    Getrennt von den reinen äußersten Fristprüfungen prüft diese Funktion kumulativ (unbeschadet
    nationaler Disziplinar- und Kündigungsverfahren nach Art. 11 Abs. 4):
    1. **Abs. 5:** Anwendbarkeit (bei `istGewerblicherNutzerP2B = true` ist Art. 11 unanwendbar →
       `.nein`).
    2. **Abs. 1:** Unverzügliche verständliche Erklärung (Sätze 1–2), Zugang zu einer
       **qualifizierten Kontaktperson** (Kompetenz, Schulung, Befugnis; Sätze 3–4) sowie bei
       schwerwiegenden Entscheidungen (UAbs. 2) fristgerechte (`begruendungVerzugTage == 0`),
       tatsächlich erteilte **und unverzügliche** schriftliche Begründung.
    3. **Abs. 2 (nur sofern ein Überprüfungsersuchen eingegangen ist):** Bei erteilter Antwort
       Einhaltung der äußersten 14-Tage-Antwortfrist, hinreichend genaue und angemessen begründete
       schriftliche/elektronische Antwort **und** Unverzüglichkeit (`antwortUnverzueglich`). Bei
       noch ausstehender Antwort (`antwortTageNachErsuchen = none`) `.nein`, sofern am `pruefTag`
       die 14-Tage-Frist überschritten ist (`tE + 14 < tP`) oder die Unverzüglichkeit bereits
       verletzt ist (`antwortUnverzueglich = some false`), andernfalls `.offen`. Liegt kein
       Ersuchen vor (`ersuchenEingangTag = none`), löst Abs. 2 keine Antwortpflicht aus.
    4. **Abs. 3 (geknüpft an die Rechtswidrigkeit der Ausgangsentscheidung):** Verstößt die
       Ausgangsentscheidung gegen Rechte (`some true`), sind bei möglicher Berichtigung die
       äußerste Berichtigungsfrist nach gewählter Lesart **und** die **Unverzüglichkeit**
       (`berichtigungUnverzueglich`) — bzw. bei noch ausstehender Berichtigung `.nein` bei
       überschrittener Frist am `pruefTag` oder bereits verletzter Unverzüglichkeit, sonst `.offen`
       — oder bei Unmöglichkeit eine angemessene Entschädigung (Satz 2) **sowie** stets
       Vermeidungsmaßnahmen (Satz 3) erforderlich; bei `some false` greift Abs. 3 nicht; bei `none`
       bleibt die Gesamtprüfung `.offen`. -/
def ueberpruefungKonformArt11
    (l : LesartArt11Abs3Fristbeginn)
    (u : UeberpruefungsLageArt11) : Ergebnis :=
  if u.istGewerblicherNutzerP2B then .nein
  else
    let begruendungOk : Ergebnis :=
      if !u.schwerwiegendeEntscheidungAbs1UAbs2 then .ja
      else if u.begruendungVerzugTage > 0 then .nein
      else
        ergebnisUnd (vonOption u.schriftlicheBegruendungErteilt)
          (vonOption u.schriftlicheBegruendungUnverzueglich)
    let abs1Ok : Ergebnis :=
      ergebnisUnd (vonOption u.erklaerungUnverzueglichVerstaendlich)
        (ergebnisUnd (vonOption u.qualifizierteKontaktpersonZugaenglich) begruendungOk)
    let abs2Ok : Ergebnis :=
      match u.ersuchenEingangTag with
      | none => .ja
      | some tE =>
        match u.antwortTageNachErsuchen with
        | some dA =>
          if !antwortFristEingehaltenArt11Abs2 dA then .nein
          else
            ergebnisUnd (vonOption u.antwortHinreichendBegruendetSchriftlich)
              (vonOption u.antwortUnverzueglich)
        | none =>
          let fristUeberschritten : Bool :=
            match u.pruefTag with
            | some tP => decide (tE + ueberpruefungsFristTageArt11Abs2 < tP)
            | none => false
          if fristUeberschritten || u.antwortUnverzueglich == some false then .nein
          else .offen
    let abs3Ok : Ergebnis :=
      match u.ausgangsentscheidungVerstoesstGegenRechte with
      | some false => .ja
      | none => .offen
      | some true =>
        let vermOk := vonOption u.vermeidungsmassnahmenEingeleitet
        let abhilfeOk : Ergebnis :=
          match u.berichtigungMoeglich with
          | some true =>
            ergebnisUnd (berichtigungsAeussersteFristArt11Abs3 l u)
              (vonOption u.berichtigungUnverzueglich)
          | some false => vonOption u.angemesseneEntschaedigungAngeboten
          | none => .offen
        ergebnisUnd vermOk abhilfeOk
    ergebnisUnd abs1Ok (ergebnisUnd abs2Ok abs3Ok)

/-! ## Arbeitsschutz (Art. 12), Unterrichtung & Anhörung (Art. 13–14) und Selbstständigen-Vertreter (Art. 15) -/

/-- Sachverhaltslage zur Arbeitsschutzprüfung nach **Art. 12 Abs. 1–5** (gilt ausschließlich für
    Plattformbeschäftigte!). -/
structure ArbeitsschutzLageArt12 where
  status : BeschaeftigungsstatusArt1Und2
  /-- Abs. 1 Buchst. a: Risikobewertung einschl. Arbeitsunfälle, psychosozialer und ergonomischer
      Risiken. -/
  risikobewertungDurchgefuehrt : Bool
  /-- Abs. 1 Buchst. b: Bewertung der Angemessenheit der Schutzvorkehrungen. -/
  schutzvorkehrungenBewertet : Bool
  /-- Abs. 1 Buchst. c: Geeignete Präventions- und Schutzmaßnahmen eingeführt. -/
  praeventionsMassnahmenEingefuehrt : Bool
  /-- Abs. 3: Wird übermäßiger Druck ausgeübt oder Sicherheit/Gesundheit gefährdet? Default `none`
      (ungeklärt → `.offen`). -/
  uebermaessigerDruckOderGesundheitsgefahr : Option Bool := none
  /-- Abs. 5: Präventionsmaßnahmen gegen Gewalt und Belästigung einschl. wirksamer Meldekanäle. -/
  gewaltUndBelaestigungMeldekanal : Bool
deriving DecidableEq, Repr

/-- Gilt Art. 12 und werden die Pflichten des Art. 12 Abs. 1, 3 und 5 erfüllt?
    * Bei Selbstständigen ohne Arbeitsverhältnis: Art. 12 ist unionsrechtlich nicht anwendbar
      (`.nein`, vgl. ErwG 54 Satz 4).
    * Bei ungeklärtem Status: `.offen`.
    * Bei Plattformbeschäftigten: `.ja` nur bei Erfüllung aller Pflichtbausteine und Fehlen
      übermäßigen Drucks / Gesundheitsgefährdung. -/
def arbeitsschutzKonformArt12 (a : ArbeitsschutzLageArt12) : Ergebnis :=
  match a.status with
  | .selbststaendigerOhneArbeitsverhaeltnis => .nein
  | .statusUngeklaert => .offen
  | .plattformbeschaeftigter =>
    if !a.risikobewertungDurchgefuehrt || !a.schutzvorkehrungenBewertet ||
       !a.praeventionsMassnahmenEingefuehrt || !a.gewaltUndBelaestigungMeldekanal then
      .nein
    else
      ergebnisNicht (vonOption a.uebermaessigerDruckOderGesundheitsgefahr)

/-- Schwellenwert nach **Art. 13 Abs. 3 Satz 2**: Beschäftigt eine digitale Arbeitsplattform in dem
    betreffenden Mitgliedstaat **mehr als 250 Arbeitnehmer** (`> 250`), trägt sie die
    verhältnismäßigen Kosten des von den Arbeitnehmervertretern gewählten Sachverständigen. -/
def schwelleSachverstaendigenkostenArt13Abs3 : Nat := 250

/-- Trägt die digitale Arbeitsplattform nach **Art. 13 Abs. 3 Satz 2** zwingend die Kosten des
    Sachverständigen der Arbeitnehmervertreter?
    * Bei `≤ 250` Arbeitnehmern im betreffenden Mitgliedstaat: keine unionsrechtliche
      Kostentragungspflicht (`.nein`).
    * Bei `> 250` Arbeitnehmern: Kostentragungspflicht hängt an Erforderlichkeit und
      Verhältnismäßigkeit (`Option Bool`). -/
def plattformTraegtSachverstaendigenkostenArt13Abs3
    (arbeitnehmerImMitgliedstaat : Nat)
    (erforderlich : Option Bool)
    (kostenVerhaeltnismaessig : Option Bool) : Ergebnis :=
  if arbeitnehmerImMitgliedstaat ≤ schwelleSachverstaendigenkostenArt13Abs3 then .nein
  else ergebnisUnd (vonOption erforderlich) (vonOption kostenVerhaeltnismaessig)

/-- Art. 14: Besteht eine direkte schriftliche/elektronische Unterrichtungspflicht gegenüber den
    Plattformbeschäftigten bei Einführung oder wesentlicher Änderung automatisierter Systeme?
    Greift, wenn keine Arbeitnehmervertreter vorhanden sind. -/
def direkteUnterrichtungPflichtArt14
    (status : BeschaeftigungsstatusArt1Und2)
    (arbeitnehmervertreterVorhanden : Bool)
    (einfuehrungOderWesentlicheAenderung : Option Bool) : Ergebnis :=
  match status with
  | .selbststaendigerOhneArbeitsverhaeltnis => .nein
  | .statusUngeklaert => .offen
  | .plattformbeschaeftigter =>
    if arbeitnehmervertreterVorhanden then .nein
    else vonOption einfuehrungOderWesentlicheAenderung

/-- Katalog der Vertreterrechte aus Kapitel III zur Abgrenzung des **Art. 15** für Vertreter von
    Personen, die Plattformarbeit leisten, aber keine Plattformbeschäftigten sind. -/
inductive VertreterRechtKapitelIII where
  /-- Art. 8 Abs. 2: Erhalt der Datenschutz-Folgenabschätzung. -/
  | art8Abs2DsfaErhalt
  /-- Art. 9 Abs. 1 und 4: Umfassende Transparenzinformationen zu automatisierten Systemen. -/
  | art9Abs1Und4Transparenz
  /-- Art. 10 Abs. 4: Informationen über die menschliche Bewertung nach Art. 10 Abs. 1. -/
  | art10Abs4BewertungInfo
  /-- Art. 11 Abs. 2: Überprüfungsersuchen im Namen der betroffenen Person. -/
  | art11Abs2Ueberpruefungsersuchen
  /-- Art. 12 Abs. 2: Beteiligung bei Sicherheit und Gesundheitsschutz (nur Arbeitnehmervertreter). -/
  | art12Abs2ArbeitsschutzBeteiligung
  /-- Art. 13 Abs. 2–3: Unterrichtung, Anhörung und Sachverständigen-Kostentragung (nur Arbeitnehmervertreter). -/
  | art13UnterrichtungAnhoerungSachverstaendiger
deriving DecidableEq, Repr

/-- Art. 15: Dürfen Vertreter von Nicht-Plattformbeschäftigten (Selbstständigen) das jeweilige
    Recht aus Kapitel III ausüben?
    * Nur die vier abschließend genannten Rechte (`Art. 8 Abs. 2`, `Art. 9 Abs. 1 und 4`,
      `Art. 10 Abs. 4`, `Art. 11 Abs. 2`) — und auch diese nur, soweit sie im Namen von
      Nicht-Plattformbeschäftigten **in Bezug auf den Schutz ihrer personenbezogenen Daten** handeln.
    * **P2B-Ausschluss bei Art. 11 Abs. 2:** Art. 15 vermittelt das Überprüfungsersuchen nach
      Art. 11 Abs. 2 nur im Rahmen der Anwendbarkeit des Art. 11 (`art11Anwendbar`); für einen
      gewerblichen Nutzer i. S. d. Art. 2 Nr. 1 P2B-VO (`istGewerblicherNutzerP2B = some true`) ist
      Art. 11 Abs. 2 nach Art. 11 Abs. 5 ausgeschlossen (`.nein`), bei ungeklärter P2B-Eigenschaft
      (`none`) bleibt das Ergebnis ehrlich `.offen`. -/
def rechtFuerSelbststaendigenVertreterArt15
    (recht : VertreterRechtKapitelIII)
    (bezugDatenschutzNichtBeschaeftigter : Bool)
    (istGewerblicherNutzerP2B : Option Bool := none) : Ergebnis :=
  if !bezugDatenschutzNichtBeschaeftigter then .nein
  else
    match recht with
    | .art8Abs2DsfaErhalt
    | .art9Abs1Und4Transparenz
    | .art10Abs4BewertungInfo => .ja
    | .art11Abs2Ueberpruefungsersuchen =>
      match istGewerblicherNutzerP2B with
      | some b => art11Anwendbar b
      | none => .offen
    | .art12Abs2ArbeitsschutzBeteiligung
    | .art13UnterrichtungAnhoerungSachverstaendiger => .nein

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Art. 7 Abs. 1–3: Jedes der sechs Verbote (Buchst. a–f) greift bei jedem automatisierten
    Systemtyp **unabhängig** von Beschäftigungsstatus (also auch für Selbstständige!),
    Verfahrensphase (ab Einstellungsverfahren!), Einwilligung und medizinischen oder
    Sicherheitsgründen. -/
theorem art7_verbot_status_phase_einwilligung_sicherheit_invariant
    (k : VerarbeitungsartArt7) (s : SystemtypArt7)
    (st : BeschaeftigungsstatusArt1Und2) (ph : VerfahrensPhaseArt7Abs2)
    (einw medSich : Bool)
    (hk : istVerboteneKategorieArt7Abs1 k = true)
    (hs : istAutomatisiertesSystemArt7 s = true) :
    verarbeitungVerbotenArt7
      { verarbeitungsart := k
        systemtyp := s
        status := st
        phase := ph
        behaupteteEinwilligung := einw
        medizinischeOderSicherheitsgruende := medSich } = .ja := by
  simp [verarbeitungVerbotenArt7, hk, hs, vonBool]

/-- Art. 7 Abs. 1 Buchst. f vs. ErwG 41: Biometrische 1:n-Identifizierung ist verboten (`.ja`),
    während die biometrische 1:1-Verifizierung (Authentifizierung) nicht von Art. 7 Abs. 1
    Buchst. f erfasst wird (`.nein`, unbeschadet DSGVO); ebenso wenig rein manuelle Verarbeitung. -/
theorem art7_1f_identifizierung_vs_erwg41_verifizierung :
    verarbeitungVerbotenArt7
      { verarbeitungsart := .biometrischeIdentifizierung1ZuN
        systemtyp := .automatisiertesBeobachtungssystem } = .ja ∧
    verarbeitungVerbotenArt7
      { verarbeitungsart := .biometrischeVerifizierung1Zu1ErwG41
        systemtyp := .automatisiertesBeobachtungssystem } = .nein ∧
    verarbeitungVerbotenArt7
      { verarbeitungsart := .emotionalerOderPsychischerZustand
        systemtyp := .sonstigesAutomatisiertesSystemArt7Abs3
        status := .selbststaendigerOhneArbeitsverhaeltnis
        phase := .einstellungsOderAuswahlverfahren
        behaupteteEinwilligung := true
        medizinischeOderSicherheitsgruende := true } = .ja ∧
    verarbeitungVerbotenArt7
      { verarbeitungsart := .emotionalerOderPsychischerZustand
        systemtyp := .reinManuellOhneAutomatisiertesSystem } = .nein := by
  decide

/-- Art. 7 Abs. 1 Buchst. e erweitert den Katalog gegenüber Art. 9 Abs. 1 DSGVO ausdrücklich u. a.
    um `migrationsstatus` und `emotionalerOderPsychischerZustand`. -/
theorem art7_1e_ueber_art9_dsgvo_hinaus :
    SensiblesMerkmalArt7Abs1e.gehtUeberArt9Abs1DSGVOHinaus .migrationsstatus = true ∧
    SensiblesMerkmalArt7Abs1e.gehtUeberArt9Abs1DSGVOHinaus .emotionalerOderPsychischerZustand = true ∧
    SensiblesMerkmalArt7Abs1e.gehtUeberArt9Abs1DSGVOHinaus .rasseOderEthnischeHerkunft = false := by
  decide

/-- Art. 10 Abs. 1: Beidseitige Zweijahresgrenze (`24` vs. `25` Monate). -/
theorem art10_abs1_zweijahresfrist_beidseitig :
    bewertungsIntervallKonformArt10Abs1 24 = true ∧
    bewertungsIntervallKonformArt10Abs1 25 = false := by
  decide

/-- Art. 10 Abs. 2 Satz 3 — **Sprachfassungsabweichung DE vs. EN/FR:** DE („sollten“) lässt eine
    zwingende Schutzpflicht für Aufsichtspersonen offen (`.offen`), während EN (*„shall enjoy“*)
    und FR (*„bénéficient“*) sie zwingend anordnen (`.ja`). -/
theorem art10_abs2_sprachabweichung_de_vs_en_fr :
    zwingenderSchutzAufsichtspersonenArt10Abs2 .deWortlautSollten = .offen ∧
    zwingenderSchutzAufsichtspersonenArt10Abs2 .enFrWortlautVerbindlich = .ja := by
  decide

/-- Art. 10 Abs. 5: Jede vollautomatisierte Beschränkung, Aussetzung, Beendigung oder gleichwertig
    nachteilige Entscheidung ist ausnahmslos unzulässig (`.nein`) — auch für Selbstständige und
    selbst dann, wenn die Person „gewerblicher Nutzer“ i. S. d. P2B-VO ist! -/
theorem art10_abs5_vollautomatische_beendigung_immer_unzulassig
    (st : BeschaeftigungsstatusArt1Und2) (p2b : Bool) :
    entscheidungZulaessigArt10Abs5 .beschraenkungVertragOderKonto false st p2b = .nein ∧
    entscheidungZulaessigArt10Abs5 .aussetzungVertragOderKonto false st p2b = .nein ∧
    entscheidungZulaessigArt10Abs5 .beendigungVertragOderKonto false st p2b = .nein ∧
    entscheidungZulaessigArt10Abs5 .gleichwertigNachteiligeEntscheidung false st p2b = .nein ∧
    entscheidungZulaessigArt10Abs5 .beendigungVertragOderKonto true st p2b = .ja := by
  simp [entscheidungZulaessigArt10Abs5, erfordertMenschlicheEntscheidungArt10Abs5]

/-- Art. 9 Abs. 6: Offener Datenschutz-Default (`none` → `.offen`) sowie Trennung zwischen
    allgemeinem Portabilitätsrecht und der Pflicht zur Direktübermittlung an Dritte auf Verlangen. -/
theorem art9_abs6_portabilitaet_und_direktuebermittlung :
    let defaultOffen : PortabilitaetLageArt9Abs6 :=
      { durchPlattformarbeitGeneriert := true }
    let geklaertOhneDirekt : PortabilitaetLageArt9Abs6 :=
      { durchPlattformarbeitGeneriert := true
        beeintraechtigtRechteDienstleistungsempfaenger := some false
        direktuebermittlungAnDrittenVerlangt := false }
    let geklaertMitDirekt : PortabilitaetLageArt9Abs6 :=
      { geklaertOhneDirekt with direktuebermittlungAnDrittenVerlangt := true }
    let beeintraechtigt : PortabilitaetLageArt9Abs6 :=
      { geklaertMitDirekt with beeintraechtigtRechteDienstleistungsempfaenger := some true }
    portabilitaetAnspruchArt9Abs6 defaultOffen = .offen ∧
    direktuebermittlungPflichtArt9Abs6 { defaultOffen with direktuebermittlungAnDrittenVerlangt := true } = .offen ∧
    portabilitaetAnspruchArt9Abs6 geklaertOhneDirekt = .ja ∧
    direktuebermittlungPflichtArt9Abs6 geklaertOhneDirekt = .nein ∧
    portabilitaetAnspruchArt9Abs6 geklaertMitDirekt = .ja ∧
    direktuebermittlungPflichtArt9Abs6 geklaertMitDirekt = .ja ∧
    portabilitaetAnspruchArt9Abs6 beeintraechtigt = .nein ∧
    direktuebermittlungPflichtArt9Abs6 beeintraechtigt = .nein := by
  decide

/-- Art. 11 Abs. 2: Beidseitige äußerste 2-Wochen-Antwortfrist (`14` vs. `15` Kalendertage). -/
theorem art11_abs2_zweiwochenfrist_beidseitig :
    antwortFristEingehaltenArt11Abs2 14 = true ∧
    antwortFristEingehaltenArt11Abs2 15 = false := by
  decide

/-- Art. 11 Abs. 3 Satz 1 — **Fristbeginn-Paradoxon („nach Annahme der Entscheidung“):**
    Stellt die Person am Tag `10` nach der Ausgangsentscheidung ein Überprüfungsersuchen und
    antwortet die Plattform fristgerecht innerhalb der 14-Tage-Frist des Art. 11 Abs. 2 am Tag `10`
    nach Ersuchen (also Tag `20` nach der Ausgangsentscheidung) mit sofortiger Berichtigung am
    selben Tag (`berichtigungAmTagNachAusgangsentscheidung = some 20`), so ist die äußerste Frist
    des Art. 11 Abs. 3 unter wörtlicher Anknüpfung an die Ausgangsentscheidung (`20 > 14`) bereits
    abgelaufen (`.nein`), während sie unter teleologischer Anknüpfung an die
    Überprüfungsentscheidung (`20 ≤ 20 + 14`) gewahrt ist (`.ja`)! -/
theorem art11_abs3_fristparadoxon_beide_lesarten :
    let fall : UeberpruefungsLageArt11 :=
      { istGewerblicherNutzerP2B := false
        erklaerungUnverzueglichVerstaendlich := some true
        qualifizierteKontaktpersonZugaenglich := some true
        schwerwiegendeEntscheidungAbs1UAbs2 := true
        begruendungVerzugTage := 0
        schriftlicheBegruendungErteilt := some true
        schriftlicheBegruendungUnverzueglich := some true
        ersuchenEingangTag := some 10
        antwortTageNachErsuchen := some 10
        antwortHinreichendBegruendetSchriftlich := some true
        antwortUnverzueglich := some true
        ausgangsentscheidungVerstoesstGegenRechte := some true
        berichtigungMoeglich := some true
        berichtigungAmTagNachAusgangsentscheidung := some 20
        berichtigungUnverzueglich := some true
        vermeidungsmassnahmenEingeleitet := some true }
    antwortFristEingehaltenArt11Abs2 10 = true ∧
    berichtigungsAeussersteFristArt11Abs3 .abAusgangsentscheidungAbs1 fall = .nein ∧
    berichtigungsAeussersteFristArt11Abs3 .abUeberpruefungsOderFeststellungsentscheidung fall = .ja ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 fall = .nein ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung fall = .ja := by
  decide

/-- Art. 11 Abs. 1–3 — **Trennung von äußerster Frist und materieller Gesamtprüfung,
    Unverzüglichkeitspflichten, ausstehende Handlungen und Sonderfälle:**
    1. Bloße Fristwerte ohne geklärte Kontaktperson/Begründung/Unverzüglichkeit liefern ehrlich
       `.offen` (nicht `.ja`).
    2. Fehlende qualifizierte Kontaktperson (Abs. 1), unbegründete Antwort (Abs. 2) sowie
       **vermeidbar verspätete (nicht unverzügliche)** schriftliche Begründung (Abs. 1 UAbs. 2),
       Antwort (Abs. 2) oder Berichtigung (Abs. 3 — z. B. feststehender Verstoß an Tag `0` mit
       möglicher sofortiger Berichtigung und grundlosem Warten bis Tag `13`) führen unter **beiden
       Lesarten** zu `.nein` (bei ungeklärter Unverzüglichkeit `none` zu `.offen`).
    3. **Ausstehende Handlungen** (`antwortTageNachErsuchen = none` bzw.
       `berichtigungAmTagNachAusgangsentscheidung = none`) ergeben ohne `pruefTag` (oder vor
       Ablauf der 14-Tage-Höchstfrist am `pruefTag`) ehrlich `.offen` und erst bei Überschreitung
       der äußeren Frist am `pruefTag` oder bereits feststehender Verletzung der Unverzüglichkeit
       (`some false`) `.nein`.
    4. Eine unverzügliche Berichtigung **ohne Überprüfungsersuchen** am Tag `10` sowie eine
       unverzügliche Berichtigung **vor der Antwort** (Ersuchen Tag `2`, Antwort nach `10` Tagen =
       Tag `12`, Berichtigung bereits am Tag `5`) sind unter beiden Lesarten fristwahrend und
       konform (`.ja`). -/
theorem art11_materielle_gesamtpruefung_und_sonderfaelle :
    let nurFristwerte : UeberpruefungsLageArt11 :=
      { begruendungVerzugTage := 0
        ersuchenEingangTag := some 0
        antwortTageNachErsuchen := some 14 }
    let basisKonform : UeberpruefungsLageArt11 :=
      { istGewerblicherNutzerP2B := false
        erklaerungUnverzueglichVerstaendlich := some true
        qualifizierteKontaktpersonZugaenglich := some true
        schwerwiegendeEntscheidungAbs1UAbs2 := true
        begruendungVerzugTage := 0
        schriftlicheBegruendungErteilt := some true
        schriftlicheBegruendungUnverzueglich := some true
        ersuchenEingangTag := some 0
        antwortTageNachErsuchen := some 14
        antwortHinreichendBegruendetSchriftlich := some true
        antwortUnverzueglich := some true
        ausgangsentscheidungVerstoesstGegenRechte := some false }
    let ohneKontaktperson : UeberpruefungsLageArt11 :=
      { basisKonform with qualifizierteKontaktpersonZugaenglich := some false }
    let unbegruendeteAntwort : UeberpruefungsLageArt11 :=
      { basisKonform with antwortHinreichendBegruendetSchriftlich := some false }
    let begruendungNichtUnverzueglich : UeberpruefungsLageArt11 :=
      { basisKonform with schriftlicheBegruendungUnverzueglich := some false }
    let begruendungUnverzueglichOffen : UeberpruefungsLageArt11 :=
      { basisKonform with schriftlicheBegruendungUnverzueglich := none }
    let antwortNichtUnverzueglich : UeberpruefungsLageArt11 :=
      { basisKonform with
        antwortTageNachErsuchen := some 13
        antwortUnverzueglich := some false }
    let antwortUnverzueglichOffen : UeberpruefungsLageArt11 :=
      { basisKonform with
        antwortTageNachErsuchen := some 13
        antwortUnverzueglich := none }
    let berichtigungGrundlosTag13 : UeberpruefungsLageArt11 :=
      { basisKonform with
        ersuchenEingangTag := none
        antwortTageNachErsuchen := none
        antwortHinreichendBegruendetSchriftlich := none
        antwortUnverzueglich := none
        ausgangsentscheidungVerstoesstGegenRechte := some true
        feststellungAmTagNachAusgangsentscheidung := some 0
        berichtigungMoeglich := some true
        berichtigungAmTagNachAusgangsentscheidung := some 13
        berichtigungUnverzueglich := some false
        vermeidungsmassnahmenEingeleitet := some true }
    let berichtigungUnverzueglichOffen : UeberpruefungsLageArt11 :=
      { berichtigungGrundlosTag13 with berichtigungUnverzueglich := none }
    let ausstehendeAntwort : UeberpruefungsLageArt11 :=
      { basisKonform with
        ersuchenEingangTag := some 0
        antwortTageNachErsuchen := none
        antwortHinreichendBegruendetSchriftlich := none
        antwortUnverzueglich := none }
    let ausstehendeBerichtigung : UeberpruefungsLageArt11 :=
      { berichtigungGrundlosTag13 with
        berichtigungAmTagNachAusgangsentscheidung := none
        berichtigungUnverzueglich := none }
    let berichtigungOhneErsuchen : UeberpruefungsLageArt11 :=
      { basisKonform with
        ersuchenEingangTag := none
        antwortTageNachErsuchen := none
        antwortHinreichendBegruendetSchriftlich := none
        antwortUnverzueglich := none
        ausgangsentscheidungVerstoesstGegenRechte := some true
        berichtigungMoeglich := some true
        berichtigungAmTagNachAusgangsentscheidung := some 10
        berichtigungUnverzueglich := some true
        vermeidungsmassnahmenEingeleitet := some true }
    let berichtigungVorAntwort : UeberpruefungsLageArt11 :=
      { basisKonform with
        ersuchenEingangTag := some 2
        antwortTageNachErsuchen := some 10
        ausgangsentscheidungVerstoesstGegenRechte := some true
        berichtigungMoeglich := some true
        berichtigungAmTagNachAusgangsentscheidung := some 5
        berichtigungUnverzueglich := some true
        vermeidungsmassnahmenEingeleitet := some true }
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 nurFristwerte = .offen ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 ohneKontaktperson = .nein ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 unbegruendeteAntwort = .nein ∧
    -- Unverzüglichkeit Abs. 1 UAbs. 2, Abs. 2 und Abs. 3 (insbes. grundloses Warten bis Tag 13)
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 begruendungNichtUnverzueglich = .nein ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 begruendungUnverzueglichOffen = .offen ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 antwortNichtUnverzueglich = .nein ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 antwortUnverzueglichOffen = .offen ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 berichtigungGrundlosTag13 = .nein ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung berichtigungGrundlosTag13 = .nein ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 berichtigungUnverzueglichOffen = .offen ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung berichtigungUnverzueglichOffen = .offen ∧
    -- Ausstehende Antwort mit/ohne pruefTag und bei verletzter Unverzüglichkeit
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 ausstehendeAntwort = .offen ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 { ausstehendeAntwort with pruefTag := some 14 } = .offen ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 { ausstehendeAntwort with pruefTag := some 15 } = .nein ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 { ausstehendeAntwort with antwortUnverzueglich := some false } = .nein ∧
    -- Ausstehende Berichtigung mit/ohne pruefTag und bei verletzter Unverzüglichkeit
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 ausstehendeBerichtigung = .offen ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung ausstehendeBerichtigung = .offen ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 { ausstehendeBerichtigung with pruefTag := some 14 } = .offen ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 { ausstehendeBerichtigung with pruefTag := some 15 } = .nein ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung { ausstehendeBerichtigung with pruefTag := some 15 } = .nein ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 { ausstehendeBerichtigung with berichtigungUnverzueglich := some false } = .nein ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung { ausstehendeBerichtigung with berichtigungUnverzueglich := some false } = .nein ∧
    -- Positive Sonderfälle: unverzügliche Berichtigung ohne Ersuchen / vor Antwort
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 berichtigungOhneErsuchen = .ja ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung berichtigungOhneErsuchen = .ja ∧
    ueberpruefungKonformArt11 .abAusgangsentscheidungAbs1 berichtigungVorAntwort = .ja ∧
    ueberpruefungKonformArt11 .abUeberpruefungsOderFeststellungsentscheidung berichtigungVorAntwort = .ja := by
  decide

/-- Art. 10 Abs. 5 vs. Art. 11 Abs. 5 (Asymmetrie bei P2B-gewerblichen Nutzern):
    Für eine Plattformarbeit leistende Person, die zugleich gewerblicher Nutzer nach Art. 2 Nr. 1
    P2B-VO ist, entfällt der gesamte Art. 11 (`art11Anwendbar true = .nein`), während der
    Mensch-Vorbehalt des Art. 10 Abs. 5 uneingeschränkt fortbesteht! -/
theorem art10_abs5_vs_art11_abs5_p2b_asymmetrie :
    art11Anwendbar true = .nein ∧
    art11Anwendbar false = .ja ∧
    entscheidungZulaessigArt10Abs5 .beendigungVertragOderKonto false
      .selbststaendigerOhneArbeitsverhaeltnis true = .nein := by
  decide

/-- Art. 13 Abs. 3 Satz 2: Beidseitige 250-Arbeitnehmer-Schwelle (`250` vs. `251`) für die
    zwingende Sachverständigen-Kostentragung durch die digitale Arbeitsplattform. -/
theorem art13_abs3_schwelle_250_beidseitig :
    plattformTraegtSachverstaendigenkostenArt13Abs3 250 (some true) (some true) = .nein ∧
    plattformTraegtSachverstaendigenkostenArt13Abs3 251 (some true) (some true) = .ja ∧
    plattformTraegtSachverstaendigenkostenArt13Abs3 251 (some true) none = .offen := by
  decide

/-- Art. 15 i. V. m. Art. 11 Abs. 5: Das Vertreterrecht auf Überprüfungsersuchen nach Art. 11 Abs. 2
    folgt exakt der Anwendbarkeit des Art. 11 (`art11Anwendbar`) und schließt gewerbliche
    P2B-Nutzer daher konsistent aus (`.nein`). -/
theorem art15_art11Abs2_respektiert_p2b_ausschluss (istP2B : Bool) :
    rechtFuerSelbststaendigenVertreterArt15 .art11Abs2Ueberpruefungsersuchen true (some istP2B) =
    art11Anwendbar istP2B := by
  rfl

/-- Art. 15: Vertreter von Nicht-Plattformbeschäftigten haben nur die vier Datenschutz-Rechte
    (Art. 8 Abs. 2, Art. 9 Abs. 1 & 4, Art. 10 Abs. 4 sowie Art. 11 Abs. 2 — letzteres nur bei
    Nicht-P2B-Nutzern), niemals Art. 12 oder 13. -/
theorem art15_selbststaendigen_vertreter_abgrenzung :
    rechtFuerSelbststaendigenVertreterArt15 .art8Abs2DsfaErhalt true = .ja ∧
    rechtFuerSelbststaendigenVertreterArt15 .art9Abs1Und4Transparenz true = .ja ∧
    rechtFuerSelbststaendigenVertreterArt15 .art10Abs4BewertungInfo true = .ja ∧
    rechtFuerSelbststaendigenVertreterArt15 .art11Abs2Ueberpruefungsersuchen true (some false) = .ja ∧
    rechtFuerSelbststaendigenVertreterArt15 .art11Abs2Ueberpruefungsersuchen true (some true) = .nein ∧
    rechtFuerSelbststaendigenVertreterArt15 .art11Abs2Ueberpruefungsersuchen true none = .offen ∧
    rechtFuerSelbststaendigenVertreterArt15 .art8Abs2DsfaErhalt false = .nein ∧
    rechtFuerSelbststaendigenVertreterArt15 .art12Abs2ArbeitsschutzBeteiligung true = .nein ∧
    rechtFuerSelbststaendigenVertreterArt15 .art13UnterrichtungAnhoerungSachverstaendiger true = .nein := by
  decide

end EuLawLean.Plattformarbeit
