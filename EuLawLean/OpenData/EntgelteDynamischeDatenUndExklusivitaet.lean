import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.OpenData.GeltungVerfahrenUndAusnahmen

/-!
# Open-Data-Richtlinie & HVD-Durchführungsverordnung: Formate, Entgelte, Forschungsdaten, Exklusivität und Hochwertige Datensätze (Art. 5–16, Anhang I RL (EU) 2019/1024; Art. 1–6, Anhang DVO (EU) 2023/138)

Rechtsakte und Fassungen:
* Richtlinie (EU) 2019/1024 vom 20. Juni 2019 (Open-Data- und PSI-Richtlinie), Amtsblatt-Erstfassung
  ABl. L 172 vom 26. 6. 2019, S. 56 (CELEX `32019L1024`; einzige deutsche Fassung, keine
  konsolidierte Fassung, keine Berichtigungen).
* Durchführungsverordnung (EU) 2023/138 der Kommission vom 21. Dezember 2022 zur Festlegung
  bestimmter hochwertiger Datensätze und der Modalitäten ihrer Veröffentlichung und Weiterverwendung
  (HVD-DVO), Amtsblatt-Erstfassung ABl. L 19 vom 20. 1. 2023, S. 43 (CELEX `32023R0138`).

CELLAR- und Sprachfassungsprüfung (Stand Dezember 2026):
* **`32023R0138` (HVD-DVO):** Die konsolidierte Fassung `02023R0138-20230120` existiert im CELLAR
  ausschließlich in den drei Amtssprachen `ELL`, `SLV` und `SPA` (aufgrund der drei einsprachigen
  Berichtigungen `32023R0138R(01)` vom 12. 7. 2024 `ELL`, `32023R0138R(02)` vom 26. 7. 2024 `SPA`
  und `32023R0138R(03)` vom 22. 10. 2024 `SLV`). Für Deutsch (`DEU`), Englisch (`ENG`) und
  Französisch (`FRA`) ist die Erstfassung `32023R0138` die einzige und verbindliche Fassung.
* **Redaktioneller Platzhalter in Art. 6 Satz 2 DVO (EU) 2023/138 (DE):** Die deutsche
  Amtsblattfassung druckt unberichtigt den eckig geklammerten Platzhalter „Sie gilt ab dem
  `[16 Monate nach dem Inkrafttreten dieser Verordnung]`“, während EN („It shall apply from 16
  months after entry into force of this Regulation“) und FR („Il est applicable 16 mois après
  l’entrée en vigueur du présent règlement“) ohne Klammern formulieren. Maßgebliche Stichtage:
  Inkrafttreten `9. 2. 2023` (`20230209`, 20. Tag nach Veröffentlichung am `20. 1. 2023`),
  Geltungsbeginn `9. 6. 2024` (`20240609`, 16 Monate später).
* **Sprachdivergenz Art. 2 Nr. 16 RL (EU) 2019/1024 („angemessene Gewinnspanne“):**
  - DE: „einen Prozentsatz der **Gesamtkosten**“ (`G ≤ C · (1 + r)`), ohne das Adjektiv „fest“
    vor „von der EZB festgesetzten Zinssatz“ (klargestellt in ErwG 37 DE).
  - EN/FR: „a percentage of the **overall charge**“ / „un pourcentage de la **redevance globale**“
    (`G - C ≤ r · G`, d. h. `G ≤ C / (1 - r)`), was bei positivem Zinssatz eine mathematisch
    höhere Entgeltobergrenze zulässt (`LesartGewinnspanneBasisArt2Nr16`).
* **Sprachdivergenz Art. 12 Abs. 5 UAbs. 2 RL (EU) 2019/1024 (Altverträge bis 17. 7. 2049):**
  - DE & EN: „von **öffentlichen Unternehmen** getroffen wurden“ / „entered into by **public
    undertakings**“.
  - FR (unberichtigt!): „passés par des **organismes du secteur public**“ (= öffentliche Stellen!),
    wodurch öffentliche Unternehmen in der französischen Fassung aus dem 30-jährigen Altvertrags-
    Übergangsregime herausfallen und UAbs. 2 mit UAbs. 1 kollidiert (`LesartAltvertragArt12Abs5Sprache`).
* **8-Monats-Kompression der „2-Jahres“-Ausnahme (Art. 14 Abs. 5 RL 2019/1024 i. V. m. Art. 6
  DVO 2023/138):** Die Befreiung einnahmenabhängiger öffentlicher Stellen läuft für höchstens
  2 Jahre ab **Inkrafttreten** (`20230209` → `20250209`), obwohl die HVD-DVO erst 16 Monate nach
  Inkrafttreten (`20240609`) anwendbar wird — effektiv also höchstens **8 Monate** (`24 - 16 = 8`).
* **Ausschluss öffentlicher Unternehmen in DVO (EU) 2023/138 (Art. 1 Abs. 1, ErwG 7):** Obwohl
  Art. 14 Abs. 1 und 3 RL (EU) 2019/1024 HVD im Besitz öffentlicher Unternehmen ausdrücklich
  vorsehen, beschränkt DVO (EU) 2023/138 ihren Anwendungsbereich vollständig auf öffentliche Stellen.

Formalisiert:
* **Art. 5 Abs. 5–6, 8 RL (EU) 2019/1024:** Dynamische Daten über APIs und ggf. Massen-Download
  unmittelbar nach Erfassung nebst Verhältnismäßigkeitsausnahme und schonender Ersatzbereitstellung
  (Abs. 5–6; Erstreckung auf öffentliche Unternehmen nach Abs. 7) sowie HVD-API- und
  Massen-Download-Pflicht (Abs. 8 i. V. m. DVO (EU) 2023/138).
* **Art. 6 Abs. 1–6 & Art. 2 Nr. 16 RL (EU) 2019/1024:** Grundsatz der Kostenfreiheit (`0` Cent in
  allen Regimen zulässig) mit Grenzkosten-Option (Abs. 1), die drei Ausnahmen (Abs. 2 Buchst. a–c),
  eigenständige Mitgliedstaatspflicht zur Online-Liste (Abs. 3), Kostenobergrenzen mit exakter
  ganzzahliger Cent- und Basispunkt-Arithmetik für Abs. 4 und Abs. 5 (inkl.
  `LesartGewinnspanneBasisArt2Nr16`) sowie zwingende Kostenfreiheit für HVD und Forschungsdaten
  (Abs. 6).
* **Art. 7 Abs. 1–2 (als Transparenzmerkmal), Art. 8 Abs. 1, Art. 10 Abs. 2, Art. 11 Abs. 1–2:**
  Vorab-Entgelttransparenz in der Entgeltprüfung (Art. 7), Bedingungsfreiheit und
  Bedingungsschranken (Art. 8 Abs. 1), Weiterverwendbarkeit öffentlich finanzierter und bereits
  archivveröffentlichter Forschungsdaten (Art. 10 Abs. 2), Nichtdiskriminierung und
  Quersubventionierungsverbot (Art. 11 Abs. 1–2).
* **Art. 12 Abs. 1–5 RL (EU) 2019/1024:** Verbot von Ausschließlichkeitsvereinbarungen (Abs. 1),
  Ausnahme öffentliches Interesse mit 3-Jahres-Überprüfung und 2-Monats-Vorabveröffentlichung
  (Abs. 2), Digitalisierung von Kulturbeständen (im Allgemeinen ≤ 10 Jahre, Überprüfung im 11. Jahr
  und alle 7 Jahre, getrennte Pflichten zur gebührenfreien Kopieüberlassung im Rahmen der
  Vereinbarung und zur Bereitstellung dieser Kopie zur Weiterverwendung nach Ablauf — Abs. 3),
  faktische Beschränkungen (Abs. 4) sowie Altverträge (`20130717` → `20430718` bzw. `20190716` →
  `20490717` innerhalb des tatsächlichen Vertragsbestands — Abs. 5, inkl. 2-Jahres-Übergangslücke
  für öffentliche Unternehmen und `LesartAltvertragArt12Abs5Sprache`).
* **Art. 13–14 & Anhang I RL (EU) 2019/1024 sowie Art. 1, 3, 4, 6 & Anhang-Kategorien
  DVO (EU) 2023/138:** Alle sechs thematischen HVD-Kategorien, Bindung an den Anwendungsbereich der
  RL (EU) 2019/1024 (Art. 1 Abs. 1 DVO), Stichtage (`20230209`, `20240609`, `20250209`),
  Veröffentlichungs- und Lizenzmodalitäten (CC0 / CC BY 4.0 / gleichwertig, API-Dokumentation,
  Dienstqualität, Kontaktstelle, Metadatenkennzeichnung, Massen-Download inkl. Sonderregel für
  NWP-Modelldaten), Durchleitung der Kostengrenzen nach Art. 6 Abs. 4/5 bei Ausnahmen nach
  Art. 14 Abs. 4–5 (einschl. konkreter nationaler Befreiungsfrist) und Ausschluss öffentlicher
  Unternehmen in DVO (EU) 2023/138.

Wörtlich zitiert (ohne eigenständige Formalisierung):
* **Art. 5 Abs. 1–4 RL (EU) 2019/1024:** Allgemeine Format-, Sprach-, Metadaten- und
  Open-by-Design-Grundsätze sowie Unverhältnismäßigkeitsgrenze für Neuerstellung/Anpassung/Auszüge
  (Abs. 3) und fehlende Fortsetzungspflicht (Abs. 4).
* **Art. 7 Abs. 3 RL (EU) 2019/1024:** Rechtsbehelfshinweis bei Entgeltentscheidungen (materiell
  mit Art. 4 Abs. 4 in `GeltungVerfahrenUndAusnahmen.lean` verwandt).
* **Art. 10 Abs. 1 RL (EU) 2019/1024:** Mitgliedstaatliche Politik des offenen Zugangs für
  Forschungsdaten und FAIR-Grundsätze (programmatische Umsetzungspflicht der Mitgliedstaaten).

Nicht modelliert:
* Einzelheiten der allgemeinen Format- und Metadatenpflichten (Art. 5 Abs. 1–4) sowie die
  praktischen Vorkehrungen, Bestandslisten und Suchportale nach **Art. 9 RL (EU) 2019/1024**.
* Nationale Open-Access-Strategien nach Art. 10 Abs. 1 RL (EU) 2019/1024.
* Detailtabellen einzelner statistischer Variablen und Schlüsselattribute im Anhang der DVO (EU)
  2023/138 (Tabellen 1–18 in Kategorie 4, Einzelattribute in Kategorien 1–3, 5–6).
* Delegierte Rechtsakte nach Art. 13 Abs. 2 i. V. m. Art. 15 sowie das Ausschussverfahren nach
  Art. 16 und mitgliedstaatliche Berichterstattung nach Art. 5 DVO (EU) 2023/138.
* Konkrete Bewertung unbestimmter Rechtsbegriffe („unverhältnismäßiger Aufwand“, „wesentlicher
  Teil der Kosten“, „wesentliche Auswirkung auf den Haushalt“, „Verfälschung des Wettbewerbs“):
  diese werden explizit als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.OpenData

open EuLawLean

/-- Durchführungsverordnung (EU) 2023/138 der Kommission (HVD-Durchführungsverordnung). -/
def hvdDVO : Rechtsakt where
  celex := "32023R0138"
  kurz := "HVD-DVO"
  titel := "Durchführungsverordnung (EU) 2023/138 der Kommission vom 21. Dezember 2022 zur \
    Festlegung bestimmter hochwertiger Datensätze und der Modalitäten ihrer Veröffentlichung und \
    Weiterverwendung"
  fassung := "Amtsblatt-Erstfassung ABl. L 19 vom 20. 1. 2023, S. 43 (einzige deutsche Fassung; \
    02023R0138-20230120 sowie Berichtigungen R(01)–R(03) existieren nur in ELL/SPA/SLV)"

/-! ## Wörtliche Zitate (`32019L1024` und `32023R0138`) -/

def art2_16 : Zitat := zitat "32019L1024" "Art. 2 Nr. 16"
  "„angemessene Gewinnspanne“ einen Prozentsatz der Gesamtkosten, der über den zur Deckung der \
  einschlägigen Kosten erforderlichen Betrag hinausgeht, aber höchstens fünf Prozentpunkte über \
  dem von der EZB festgesetzten Zinssatz liegt;"

def art5_1_3_4 : Zitat := zitat "32019L1024" "Art. 5 Abs. 1–4"
  "(1) Unbeschadet des Kapitels V stellen öffentliche Stellen und öffentliche Unternehmen ihre \
  Dokumente in allen vorhandenen Formaten oder Sprachen und, soweit möglich und sinnvoll, auf \
  elektronischem Wege in offenen, maschinenlesbaren, zugänglichen, auffindbaren und \
  weiterverwendbaren Formaten zusammen mit den zugehörigen Metadaten zur Verfügung. Sowohl die \
  Formate als auch die Metadaten müssen soweit möglich förmlichen offenen Standards entsprechen. \
  (2) Die Mitgliedstaaten bestärken öffentliche Stellen und öffentliche Unternehmen darin, in den \
  Anwendungsbereich dieser Richtlinie fallende Dokumente nach dem Grundsatz „konzeptionell und \
  standardmäßig offen“ (open by design and by default) zu erstellen und zur Verfügung zu stellen. \
  (3) Absatz 1 verpflichtet die öffentlichen Stellen nicht, Dokumente neu zu erstellen oder \
  anzupassen oder Auszüge aus Dokumenten zur Verfügung zu stellen, um diesem Absatz nachzukommen, \
  wenn dies mit einem unverhältnismäßigen Aufwand verbunden ist, der über eine einfache Bearbeitung \
  hinausgeht. (4) Öffentliche Stellen sind nicht verpflichtet, die Erstellung und Speicherung \
  bestimmter Arten von Dokumenten im Hinblick auf deren Weiterverwendung durch eine Organisation \
  des privaten oder öffentlichen Sektors fortzusetzen."

def art5_5_8 : Zitat := zitat "32019L1024" "Art. 5 Abs. 5–8"
  "(5) Öffentliche Stellen machen dynamische Daten unmittelbar nach der Erfassung mithilfe \
  geeigneter API und gegebenenfalls als Massen-Download zur Weiterverwendung zugänglich. \
  (6) Würde die Bereitstellung von dynamischen Daten zur Weiterverwendung unmittelbar nach der \
  Erfassung gemäß Absatz 5 die finanzielle und technische Leistungsfähigkeit der öffentlichen \
  Stelle übersteigen und somit zu einem unverhältnismäßigen Aufwand führen, werden jene dynamischen \
  Daten innerhalb einer Frist oder mit vorübergehenden technischen Beschränkungen zur \
  Weiterverwendung zugänglich gemacht, die die Nutzung ihres wirtschaftlichen und sozialen \
  Potenzials nicht übermäßig beeinträchtigen. (7) Die Absätze 1 bis 6 gelten für vorhandene \
  Dokumente im Besitz öffentlicher Unternehmen, die zur Weiterverwendung verfügbar sind. (8) Die \
  hochwertigen Datensätze, die gemäß Artikel 14 Absatz 1 in einer Liste aufgeführt werden, werden \
  in maschinenlesbarem Format über geeignete APIs und gegebenenfalls als Massen-Download zur \
  Weiterverwendung zugänglich gemacht."

def art6_1_3 : Zitat := zitat "32019L1024" "Art. 6 Abs. 1–3"
  "(1) Die Weiterverwendung von Dokumenten ist kostenfrei. Allerdings kann die Erstattung der durch \
  die Reproduktion, Bereitstellung und Verbreitung von Dokumenten sowie durch die Anonymisierung \
  personenbezogener Daten und Maßnahmen zum Schutz vertraulicher Geschäftsinformationen \
  verursachten Grenzkosten gestattet werden. (2) Ausnahmsweise findet Absatz 1 keine Anwendung auf \
  a) öffentliche Stellen, deren Auftrag das Erzielen von Einnahmen erfordert, um einen wesentlichen \
  Teil ihrer Kosten im Zusammenhang mit der Erfüllung ihrer öffentlichen Aufträge zu decken; \
  b) Bibliotheken (einschließlich Hochschulbibliotheken), Museen und Archive; c) öffentliche \
  Unternehmen. (3) Die Mitgliedstaaten veröffentlichen online eine Liste der in Absatz 2 Buchstabe \
  a genannten öffentlichen Stellen."

def art6_4_6 : Zitat := zitat "32019L1024" "Art. 6 Abs. 4–6"
  "(4) In den in Absatz 2 Buchstaben a und c genannten Fällen werden die Gesamtkosten nach \
  objektiven, transparenten und nachprüfbaren Kriterien berechnet. Diese Kriterien werden durch die \
  Mitgliedstaaten festgelegt. Die Gesamteinnahmen aus der Bereitstellung von Dokumenten und der \
  Gestattung ihrer Weiterverwendung in dem entsprechenden Abrechnungszeitraum dürfen die Kosten \
  ihrer Erfassung, Erstellung, Reproduktion, Verbreitung und Datenspeicherung, zuzüglich einer \
  angemessenen Gewinnspanne, sowie — gegebenenfalls — der Anonymisierung personenbezogener Daten \
  und Maßnahmen zum Schutz vertraulicher Geschäftsinformationen nicht übersteigen. Die Gebühren und \
  Entgelte werden nach Maßgabe der geltenden Buchführungsgrundsätze berechnet. (5) Soweit die in \
  Absatz 2 Buchstabe b genannten öffentlichen Stellen Gebühren erheben, dürfen die Gesamteinnahmen \
  aus der Bereitstellung von Dokumenten und der Gestattung ihrer Weiterverwendung in dem \
  entsprechenden Abrechnungszeitraum die Kosten ihrer Erfassung, Erstellung, Reproduktion, \
  Verbreitung, Datenspeicherung, Bewahrung und der Rechteklärung sowie, gegebenenfalls, der \
  Anonymisierung personenbezogener Daten und Maßnahmen zum Schutz vertraulicher \
  Geschäftsinformationen zuzüglich einer angemessenen Gewinnspanne nicht übersteigen. Die Gebühren \
  und Entgelte werden nach Maßgabe der für die betreffenden öffentlichen Stellen geltenden \
  Buchführungsgrundsätze berechnet. (6) Die Weiterverwendung folgender Daten ist für den Nutzer \
  kostenfrei: a) vorbehaltlich Artikel 14 Absätze 3, 4 und 5, der hochwertigen Datensätze, die \
  gemäß Absatz 1 jenes Artikels in einer Liste festgelegt werden; b) der Forschungsdaten gemäß \
  Artikel 1 Absatz 1 Buchstabe c."

def art7_1_3 : Zitat := zitat "32019L1024" "Art. 7 Abs. 1–3"
  "(1) Im Falle von Standardgebühren oder Standardentgelten für die Weiterverwendung von Dokumenten \
  werden die entsprechenden Bedingungen und die tatsächliche Höhe dieser Gebühren oder Entgelte \
  einschließlich der Berechnungsgrundlage dieser Gebühren oder Entgelte, im Voraus festgelegt und, \
  soweit möglich und sinnvoll, in elektronischer Form veröffentlicht. (2) Im Falle von Gebühren oder \
  Entgelten für die Weiterverwendung, die in Absatz 1 nicht genannt sind, müssen im Voraus die \
  Faktoren angegeben werden, die bei der Berechnung dieser Gebühren oder Entgelte berücksichtigt \
  werden. Auf Anfrage gibt der Inhaber der Dokumente auch die Berechnungsweise dieser Gebühren oder \
  Entgelte in Bezug auf einen spezifischen Antrag auf Weiterverwendung an. (3) Die öffentlichen \
  Stellen gewährleisten, dass Antragsteller, die die Weiterverwendung von Dokumenten beantragt \
  haben, über die verfügbaren Rechtsbehelfe hinsichtlich der sie betreffenden Entscheidungen oder \
  Verfahren unterrichtet werden."

def art8_1 : Zitat := zitat "32019L1024" "Art. 8 Abs. 1"
  "(1) Die Weiterverwendung von Dokumenten unterliegt keinen Bedingungen, es sei denn, diese \
  Bedingungen sind objektiv, verhältnismäßig, nichtdiskriminierend und durch ein im \
  Allgemeininteresse liegendes Ziel gerechtfertigt. Wenn die Weiterverwendung an Bedingungen \
  gebunden ist, dürfen diese Bedingungen die Möglichkeiten der Weiterverwendung nicht unnötig \
  einschränken und nicht der Behinderung des Wettbewerbs dienen."

def art10_1_2 : Zitat := zitat "32019L1024" "Art. 10 Abs. 1–2"
  "(1) Die Mitgliedstaaten unterstützen die Verfügbarkeit von Forschungsdaten durch die Annahme \
  nationaler Strategien und einschlägiger Maßnahmen mit dem Ziel, öffentlich finanzierte \
  Forschungsdaten nach dem Grundsatz der „standardmäßig offenen Daten“ und im Einklang mit den \
  FAIR-Grundsätzen offen zugänglich zu machen (im Folgenden „Politik des offenen Zugangs“). In \
  diesem Zusammenhang sind Anliegen in Bezug auf Rechte des geistigen Eigentums, den Schutz \
  personenbezogener Daten sowie Vertraulichkeit, Sicherheit und legitime Geschäftsinteressen nach \
  dem Grundsatz „so offen wie möglich, so geschlossen wie nötig“ (as open as possible, as closed as \
  necessary) zu berücksichtigen. Diese Politik des offenen Zugangs richtet sich an \
  Forschungseinrichtungen und Forschungsförderungseinrichtungen. (2) Unbeschadet Artikel 1 Absatz 2 \
  Buchstabe c können die Forschungsdaten gemäß Kapitel III und IV für kommerzielle und \
  nichtkommerzielle Zwecke weiterverwendet werden, soweit sie öffentlich finanziert wurden und wenn \
  sie von Forschern, Forschungseinrichtungen oder Forschungsförderungseinrichtungen bereits über \
  ein institutionelles oder thematisches Archiv öffentlich zugänglich gemacht wurden. In diesem \
  Zusammenhang sind berechtigte Geschäftsinteressen, Wissenstransfertätigkeiten und bestehende \
  Rechte Dritter an geistigem Eigentum zu berücksichtigen."

def art11_1_2 : Zitat := zitat "32019L1024" "Art. 11 Abs. 1–2"
  "(1) Die Bedingungen für die Weiterverwendung von Dokumenten müssen für vergleichbare Kategorien \
  der Weiterverwendung, einschließlich der grenzübergreifenden Weiterverwendung, \
  nichtdiskriminierend sein. (2) Werden Dokumente von öffentlichen Stellen als Ausgangsmaterial für \
  eigene Geschäftstätigkeiten weiterverwendet, die nicht unter ihren öffentlichen Auftrag fallen, \
  so gelten für die Bereitstellung der Dokumente für diese Tätigkeiten dieselben Gebühren und \
  Entgelte und sonstigen Bedingungen wie für andere Nutzer."

def art12_1_3 : Zitat := zitat "32019L1024" "Art. 12 Abs. 1–3"
  "(1) Die Weiterverwendung von Dokumenten steht allen potenziellen Marktteilnehmern offen, selbst \
  wenn auf diesen Dokumenten beruhende Mehrwertprodukte bereits von einem oder mehreren \
  Marktteilnehmern genutzt werden. Verträge oder sonstige Vereinbarungen zwischen den öffentlichen \
  Stellen oder öffentlichen Unternehmen, die im Besitz der Dokumente sind, und Dritten dürfen keine \
  ausschließlichen Rechte gewähren. (2) Ist allerdings für die Bereitstellung eines Dienstes im \
  öffentlichen Interesse ein ausschließliches Recht erforderlich, so ist der Grund für dessen \
  Erteilung regelmäßig, mindestens jedoch alle drei Jahre, zu überprüfen. Die am oder nach dem \
  16. Juli 2019 getroffenen Ausschließlichkeitsvereinbarungen werden spätestens zwei Monate vor \
  ihrem Inkrafttreten online öffentlich zugänglich gemacht. Die endgültigen Bedingungen solcher \
  Vereinbarungen müssen transparent sein und online öffentlich zugänglich gemacht werden. Dieser \
  Absatz gilt nicht für die Digitalisierung von Kulturbeständen. (3) Bezieht sich ein \
  ausschließliches Recht auf die Digitalisierung von Kulturbeständen, darf es ungeachtet des \
  Absatzes 1 im Allgemeinen für höchstens zehn Jahre gewährt werden. Wird es für mehr als zehn \
  Jahre gewährt, wird die Gewährungsdauer im elften Jahr und danach gegebenenfalls alle sieben \
  Jahre überprüft. Die in Unterabsatz 1 genannten Vereinbarungen zur Gewährung ausschließlicher \
  Rechte müssen transparent sein und öffentlich bekannt gemacht werden. Im Falle eines in \
  Unterabsatz 1 genannten ausschließlichen Rechts ist der betreffenden öffentlichen Stelle im \
  Rahmen der Vereinbarung eine Kopie der digitalisierten Kulturbestände gebührenfrei zur Verfügung \
  zu stellen. Diese Kopie wird am Ende des Ausschließlichkeitszeitraums zur Weiterverwendung zur \
  Verfügung gestellt."

def art12_4_5 : Zitat := zitat "32019L1024" "Art. 12 Abs. 4–5"
  "(4) Rechtliche oder praktische Vorkehrungen, die nicht ausdrücklich ausschließliche Rechte \
  gewähren, die aber darauf abzielen oder bei denen davon ausgegangen werden kann, dass sie die \
  Weiterverwendung von Dokumenten durch andere Einrichtungen als die an der Vereinbarung \
  beteiligten Dritten beschränken, werden spätestens zwei Monate vor ihrem Inkrafttreten online \
  öffentlich zugänglich gemacht. Die Auswirkungen solcher rechtlichen oder praktischen Vorkehrungen \
  auf die Verfügbarkeit von Daten zur Weiterverwendung sind Gegenstand regelmäßiger Überprüfungen \
  und werden mindestens alle drei Jahre überprüft. Die endgültigen Bedingungen solcher \
  Vereinbarungen müssen transparent sein und online öffentlich zugänglich gemacht werden. (5) Am \
  17. Juli 2013 bestehende Ausschließlichkeitsvereinbarungen, die nicht unter die Ausnahmen gemäß \
  Absätze 2 und 3 fallen und die von öffentlichen Stellen getroffen wurden, werden bei \
  Vertragsablauf, spätestens jedoch am 18. Juli 2043 beendet. Am 16. Juli 2019 bestehende \
  Ausschließlichkeitsvereinbarungen, die nicht unter die Ausnahmen der Absätze 2 und 3 fallen und \
  die von öffentlichen Unternehmen getroffen wurden, werden bei Vertragsablauf, spätestens jedoch \
  am 17. Juli 2049 beendet."

def art13_1 : Zitat := zitat "32019L1024" "Art. 13 Abs. 1"
  "(1) Um die Bedingungen für die Förderung der Weiterverwendung hochwertiger Datensätze zu \
  schaffen, enthält der Anhang I eine Liste thematischer Kategorien solcher Datensätze."

def art14_1_3_5 : Zitat := zitat "32019L1024" "Art. 14 Abs. 1, 3–5"
  "(3) Abweichend von Absatz 1 Unterabsatz 2 Buchstabe a wird in den Durchführungsrechtakten gemäß \
  Absatz 1 festgelegt, dass die kostenlose Verfügbarkeit hochwertiger Datensätze nicht für \
  bestimmte hochwertige Datensätze im Besitz öffentlicher Unternehmen gilt, wenn dies zu einer \
  Verfälschung des Wettbewerbs auf den betreffenden Märkten führen würde. (4) Die Anforderung, \
  hochwertige Datensätze gemäß Absatz 1 Unterabsatz 2 Buchstabe a kostenlos verfügbar zu machen, \
  gilt nicht für Bibliotheken (einschließlich Hochschulbibliotheken), Museen und Archive. (5) In \
  Fällen, in denen sich die kostenlose Bereitstellung hochwertiger Datensätze durch öffentliche \
  Stellen, die Einnahmen erzielen müssen, um einen wesentlichen Teil ihrer Kosten bei der \
  Wahrnehmung ihres öffentlichen Auftrags zu decken, wesentlich auf den Haushalt der betreffenden \
  Stellen auswirken würde, können die Mitgliedstaaten diese Stellen für einen Zeitraum von \
  höchstens zwei Jahren nach Inkrafttreten des entsprechenden Durchführungsrechtsakts, der gemäß \
  Absatz 1 erlassen wurde, von der Anforderung der kostenlosen Bereitstellung dieser hochwertigen \
  Datensätze befreien."

def anhangI_kategorien : Zitat := zitat "32019L1024" "Anhang I"
  "Liste der in Artikel 13 Absatz 1 genannten thematischen Kategorien hochwertiger Datensätze: \
  1. Georaum 2. Erdbeobachtung und Umwelt 3. Meteorologie 4. Statistik 5. Unternehmen und \
  Eigentümerschaft von Unternehmen 6. Mobilität"

def hvd_art1_1 : Zitat := zitat "32023R0138" "Art. 1 Abs. 1"
  "(1) Mit dieser Durchführungsverordnung wird die Liste der hochwertigen Datensätze festgelegt, \
  die zu den thematischen Kategorien in Anhang I der Richtlinie (EU) 2019/1024 gehören, sich im \
  Besitz öffentlicher Stellen befinden und aus den vorhandenen, von der genannten Richtlinie \
  erfassten Dokumenten stammen."

def hvd_erwg7 : Zitat := zitat "32023R0138" "ErwG 7"
  "Laut Artikel 14 Absatz 3 der Richtlinie (EU) 2019/1024 ist in dieser Durchführungsverordnung \
  vorzusehen, dass die kostenlose Verfügbarkeit hochwertiger Datensätze nicht für bestimmte \
  hochwertige Datensätze im Besitz öffentlicher Unternehmen gilt, wenn dies zu einer Verfälschung \
  des Wettbewerbs auf den betreffenden Märkten führen würde. Daten, die sich im Besitz \
  öffentlicher Unternehmen befinden, fallen jedoch nicht in den Anwendungsbereich dieser \
  Durchführungsverordnung."

def hvd_art3_1_5 : Zitat := zitat "32023R0138" "Art. 3 Abs. 1–5"
  "(1) Öffentliche Stellen, die im Besitz der im Anhang aufgeführten hochwertigen Datensätze sind, \
  gewährleisten, dass die im Anhang beschriebenen oder referenzierten Datensätze entsprechend den \
  angemessenen Bedürfnissen der Weiterverwender in maschinenlesbaren Formaten über \
  Anwendungsprogrammierschnittstellen (APIs) zur Verfügung gestellt werden. Sofern im Anhang \
  angegeben, werden die Datensätze auch als Massen-Download zur Verfügung gestellt."

def hvd_art4_1_3 : Zitat := zitat "32023R0138" "Art. 4 Abs. 1–3"
  "(1) Eine von einem Mitgliedstaat gemäß Artikel 14 Absatz 5 der Richtlinie (EU) 2019/1024 \
  gewährte Ausnahme wird ebenso wie die Liste der in Artikel 6 Absatz 3 der Richtlinie (EU) \
  2019/1024 genannten öffentlichen Stellen im Internet veröffentlicht. (2) Um die Verfügbarkeit von \
  Datensätzen zur Weiterverwendung für längere Zeiträume zu erleichtern, gelten die Verpflichtungen \
  aus dieser Verordnung auch für bestehende maschinenlesbare hochwertige Datensätze, die vor dem \
  Beginn der Anwendung dieser Verordnung erstellt wurden. (3) Hochwertige Datensätze werden unter \
  den Bedingungen der „Creative Commons Public Domain Dedication“ (CC-Gemeinfreigabe, CC0) oder \
  alternativ der Lizenz „Creative Commons BY 4.0“ (CC-Namensnennung, CC-BY) oder einer \
  gleichwertigen oder weniger einschränkenden offenen Lizenz gemäß dem Anhang zur Verfügung \
  gestellt, die jeweils eine uneingeschränkte Weiterverwendung ermöglicht."

def hvd_art6 : Zitat := zitat "32023R0138" "Art. 6"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem [16 Monate nach dem Inkrafttreten dieser \
  Verordnung]."

/-! ## Formate, offene Standards und dynamische Daten (Art. 5) -/

/-- Sachverhalt zur Bereitstellung dynamischer Daten über APIs und Massen-Download nach
    Art. 5 Abs. 5–7 RL (EU) 2019/1024. -/
structure DynamischeDatenFallArt5 where
  /-- Werden die dynamischen Daten unmittelbar nach der Erfassung über geeignete APIs bereitgestellt? -/
  unmittelbarUeberApiBereitgestellt : Bool
  /-- Ist ein Massen-Download im konkreten Fall einschlägig („gegebenenfalls“, Art. 5 Abs. 5)? -/
  massenDownloadEinschlaegig : Bool
  /-- Wird ein Massen-Download bereitgestellt? -/
  massenDownloadBereitgestellt : Bool
  /-- Art. 5 Abs. 6: Würde eine unmittelbare Bereitstellung die finanzielle und technische
      Leistungsfähigkeit übersteigen und zu einem unverhältnismäßigen Aufwand führen? -/
  uebersteigtLeistungsfaehigkeitUnverhaeltnismaessig : Option Bool
  /-- Art. 5 Abs. 6 (bei Ausnahme): Bereitstellung innerhalb einer Frist oder mit vorübergehenden
      technischen Beschränkungen, die wirtschaftliches und soziales Potenzial nicht übermäßig
      beeinträchtigen? -/
  ersatzBereitstellungOhneUebermaessigeBeeintraechtigung : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 5–6: Entspricht die Bereitstellung dynamischer Daten den Anforderungen?
    * Erfolgt sie unmittelbar über APIs (und, sofern einschlägig, als Massen-Download), ist Abs. 5
      erfüllt (`.ja`).
    * Andernfalls greift allein die Verhältnismäßigkeitsausnahme des Abs. 6: nur zulässig, wenn
      sowohl die Überforderung der finanziellen/technischen Leistungsfähigkeit als auch die
      schonende Ersatzbereitstellung bejaht werden. -/
def dynamischeDatenKonformArt5 (f : DynamischeDatenFallArt5) : Ergebnis :=
  let regelfallOk : Bool :=
    f.unmittelbarUeberApiBereitgestellt &&
      (!f.massenDownloadEinschlaegig || f.massenDownloadBereitgestellt)
  if regelfallOk then
    .ja
  else
    undErgebnis (optionZuErgebnis f.uebersteigtLeistungsfaehigkeitUnverhaeltnismaessig)
      (optionZuErgebnis f.ersatzBereitstellungOhneUebermaessigeBeeintraechtigung)

/-! ## Entgeltgrundsätze, Grenzkosten und Kostenobergrenzen (Art. 6, Art. 2 Nr. 16) -/

/-- Basispunkte für Prozentsätze (`1 Prozentpunkt = 100 Basispunkte`, `100 % = 10000 Basispunkte`). -/
abbrev Basispunkte := Nat

/-- Höchstzuschlag über dem EZB-Festzinssatz gemäß Art. 2 Nr. 16: 5 Prozentpunkte (= 500 Basispunkte). -/
def maxZuschlagUeberEzbBasispunkte : Basispunkte := 500

/-- Sprachfassungslesart zu Art. 2 Nr. 16 RL (EU) 2019/1024 („angemessene Gewinnspanne“):
    * `bezugGesamtkosten` (DE: „Prozentsatz der Gesamtkosten“): Der Gewinnzuschlag über den
      einschlägigen Kosten `C` darf höchstens `r · C` betragen, also
      `(G - C) · 10000 ≤ r · C`.
    * `bezugGesamtentgelt` (EN: „percentage of the overall charge“; FR: „pourcentage de la
      redevance globale“): Der Gewinnanteil am Gesamtentgelt `G` darf höchstens `r · G` betragen,
      also `(G - C) · 10000 ≤ r · G` (mathematisch `G ≤ C / (1 - r)`). -/
inductive LesartGewinnspanneBasisArt2Nr16 where
  | bezugGesamtkosten
  | bezugGesamtentgelt
deriving DecidableEq, Repr

/-- Kategorie der Entgeltberechnung nach Art. 6 Abs. 1, 2 und 6. -/
inductive EntgeltRegimeArt6 where
  /-- Art. 6 Abs. 6 Buchst. a (ohne Ausnahme nach Art. 14 Abs. 3–5) oder Buchst. b (Forschungsdaten):
      strikt kostenfrei (`0` Cent). -/
  | zwingendKostenfreiArt6Abs6
  /-- Art. 6 Abs. 1: Grundsatz kostenfrei, optional Erstattung der Grenzkosten (Reproduktion,
      Bereitstellung, Verbreitung, Anonymisierung, Vertraulichkeitsschutz). -/
  | grundsatzOderGrenzkostenArt6Abs1
  /-- Art. 6 Abs. 2 Buchst. a: Einnahmenabhängige öffentliche Stelle (Online-Liste nach Abs. 3)
      → Kostenobergrenze nach Art. 6 Abs. 4. -/
  | einnahmenabhaengigeStelleArt6Abs2a
  /-- Art. 6 Abs. 2 Buchst. b: Bibliothek (einschl. Hochschulbibliothek), Museum oder Archiv
      → erweiterte Kostenobergrenze einschl. Bewahrung & Rechteklärung nach Art. 6 Abs. 5. -/
  | bibliothekMuseumArchivArt6Abs2b
  /-- Art. 6 Abs. 2 Buchst. c: Öffentliches Unternehmen → Kostenobergrenze nach Art. 6 Abs. 4. -/
  | oeffentlichesUnternehmenArt6Abs2c
deriving DecidableEq, Repr

/-- Aufschlüsselung der berücksichtigungsfähigen Kostenpositionen im Abrechnungszeitraum in Cent
    nach Art. 6 Abs. 1, 4 und 5. -/
structure KostenAufschluesselungArt6 where
  /-- Grenzkosten nach Art. 6 Abs. 1 Satz 2 (Reproduktion, Bereitstellung, Verbreitung,
      Anonymisierung personenbezogener Daten, Schutz vertraulicher Geschäftsinformationen). -/
  grenzkostenCent : Nat
  /-- Vollkosten nach Art. 6 Abs. 4 UAbs. 2 (Erfassung, Erstellung, Reproduktion, Verbreitung,
      Datenspeicherung sowie ggf. Anonymisierung und Vertraulichkeitsschutz). -/
  vollkostenAbs4Cent : Nat
  /-- Zusätzliche Kostenpositionen nach Art. 6 Abs. 5 (nur für Bibliotheken, Museen, Archive):
      Bewahrung und Rechteklärung. -/
  bewahrungUndRechteklaerungCent : Nat
deriving DecidableEq, Repr

/-- Sachverhalt zur Entgeltprüfung nach Art. 6 Abs. 1–6 i. V. m. Art. 2 Nr. 16 und Art. 7. -/
structure EntgeltFallArt6 where
  regime : EntgeltRegimeArt6
  /-- Verlangtes Gesamtentgelt bzw. Gesamteinnahmen im Abrechnungszeitraum in Cent. -/
  gesamteinnahmenCent : Nat
  kosten : KostenAufschluesselungArt6
  /-- Festzinssatz der EZB für Hauptrefinanzierungsgeschäfte in Basispunkten (z. B. `400` = 4,00 %). -/
  ezbZinssatzBasispunkte : Basispunkte
  /-- Bei `einnahmenabhaengigeStelleArt6Abs2a`: Ist die Stelle auf der Online-Liste des
      Mitgliedstaats nach Art. 6 Abs. 3 geführt? -/
  aufOnlineListeArt6Abs3 : Option Bool
  /-- Art. 6 Abs. 4 UAbs. 1: Berechnung nach vom Mitgliedstaat festgelegten objektiven,
      transparenten und nachprüfbaren Kriterien? -/
  kriterienObjektivTransparentArt6Abs4 : Option Bool
  /-- Art. 7 Abs. 1–2: Gebührenbedingungen/Höhe bzw. Berechnungsfaktoren im Voraus transparent
      veröffentlicht/angegeben? -/
  transparenzArt7Erfuellt : Option Bool
deriving DecidableEq, Repr

/-- Prüft exakt in ganzzahliger Arithmetik, ob `gesamteinnahmenCent` die einschlägigen `kostenCent`
    zuzüglich der maximal zulässigen angemessenen Gewinnspanne (`ezbZinssatzBasispunkte + 500`
    Basispunkte nach Art. 2 Nr. 16) nicht übersteigt. -/
def innerhalbKostenMitGewinnspanneArt2Nr16 (lesart : LesartGewinnspanneBasisArt2Nr16)
    (gesamteinnahmenCent kostenCent : Nat) (ezbZinssatzBasispunkte : Basispunkte) : Bool :=
  if gesamteinnahmenCent ≤ kostenCent then
    true
  else
    let ueberschuss := gesamteinnahmenCent - kostenCent
    let maxRenditeBp := ezbZinssatzBasispunkte + maxZuschlagUeberEzbBasispunkte
    match lesart with
    | .bezugGesamtkosten =>
      decide (ueberschuss * 10000 ≤ maxRenditeBp * kostenCent)
    | .bezugGesamtentgelt =>
      decide (ueberschuss * 10000 ≤ maxRenditeBp * gesamteinnahmenCent)

/-- Art. 6 Abs. 3: Erfüllt der **Mitgliedstaat** seine eigenständige Veröffentlichungspflicht,
    eine Online-Liste der einnahmenabhängigen öffentlichen Stellen nach Art. 6 Abs. 2 Buchst. a zu
    führen? (Für andere Regime besteht keine Listenpflicht nach Abs. 3 → `.ja`.) -/
def mitgliedstaatOnlineListeArt6Abs3Erfuellt (f : EntgeltFallArt6) : Ergebnis :=
  match f.regime with
  | .einnahmenabhaengigeStelleArt6Abs2a => optionZuErgebnis f.aufOnlineListeArt6Abs3
  | _ => .ja

/-- Art. 6 Abs. 1–2, 4–6 i. V. m. Art. 2 Nr. 16 und Art. 7: Ist das von der Stelle erhobene Entgelt
    zulässig?
    * Ein Nullentgelt (`gesamteinnahmenCent = 0`) entspricht in **allen** Regimen dem Grundsatz
      der Kostenfreiheit aus Art. 6 Abs. 1 Satz 1 und ist stets zulässig (`.ja`).
    * Die Online-Listenpflicht des Art. 6 Abs. 3 trifft den **Mitgliedstaat** (separat geprüft in
      `mitgliedstaatOnlineListeArt6Abs3Erfuellt`); ihr Fehlen macht weder ein Nullentgelt noch ein
      materiell innerhalb von Art. 6 Abs. 4 liegendes Entgelt der Stelle isoliert unzulässig. -/
def entgeltZulaessigArt6 (lesart : LesartGewinnspanneBasisArt2Nr16) (f : EntgeltFallArt6) :
    Ergebnis :=
  if f.gesamteinnahmenCent == 0 then
    .ja
  else
    match f.regime with
    | .zwingendKostenfreiArt6Abs6 => .nein
    | .grundsatzOderGrenzkostenArt6Abs1 =>
      if f.gesamteinnahmenCent ≤ f.kosten.grenzkostenCent then
        optionZuErgebnis f.transparenzArt7Erfuellt
      else
        .nein
    | .einnahmenabhaengigeStelleArt6Abs2a =>
      let betragOk : Bool :=
        innerhalbKostenMitGewinnspanneArt2Nr16 lesart f.gesamteinnahmenCent
          f.kosten.vollkostenAbs4Cent f.ezbZinssatzBasispunkte
      if !betragOk then
        .nein
      else
        undErgebnis (optionZuErgebnis f.kriterienObjektivTransparentArt6Abs4)
          (optionZuErgebnis f.transparenzArt7Erfuellt)
    | .oeffentlichesUnternehmenArt6Abs2c =>
      let betragOk : Bool :=
        innerhalbKostenMitGewinnspanneArt2Nr16 lesart f.gesamteinnahmenCent
          f.kosten.vollkostenAbs4Cent f.ezbZinssatzBasispunkte
      if !betragOk then
        .nein
      else
        undErgebnis (optionZuErgebnis f.kriterienObjektivTransparentArt6Abs4)
          (optionZuErgebnis f.transparenzArt7Erfuellt)
    | .bibliothekMuseumArchivArt6Abs2b =>
      let gesamtKostenAbs5 := f.kosten.vollkostenAbs4Cent + f.kosten.bewahrungUndRechteklaerungCent
      let betragOk : Bool :=
        innerhalbKostenMitGewinnspanneArt2Nr16 lesart f.gesamteinnahmenCent
          gesamtKostenAbs5 f.ezbZinssatzBasispunkte
      if !betragOk then
        .nein
      else
        optionZuErgebnis f.transparenzArt7Erfuellt

/-! ## Lizenzen, Forschungsdaten, Nichtdiskriminierung & Quersubventionierungsverbot (Art. 8–11) -/

/-- Art. 8 Abs. 1: Prüfung der Zulässigkeit von Weiterverwendungsbedingungen/Lizenzen. -/
structure LizenzBedingungenArt8 where
  /-- Unterliegt die Weiterverwendung überhaupt Bedingungen (`false` = bedingungsfreier Regelfall)? -/
  hatBedingungen : Bool
  /-- Objektiv, verhältnismäßig, nichtdiskriminierend und durch Allgemeininteresse gerechtfertigt? -/
  objektivVerhaeltnismaessigNichtdiskriminierendAllgemeininteresse : Option Bool
  /-- Schranke Art. 8 Abs. 1 UAbs. 2: Schränken die Bedingungen die Weiterverwendung unnötig ein
      oder dienen sie der Behinderung des Wettbewerbs? (`some true` = unzulässig!). -/
  schraenktUnnoetigEinOderBehindertWettbewerb : Option Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1: Sind die Weiterverwendungsbedingungen zulässig? -/
def lizenzBedingungenKonformArt8 (l : LizenzBedingungenArt8) : Ergebnis :=
  if !l.hatBedingungen then
    .ja
  else
    undErgebnis (optionZuErgebnis l.objektivVerhaeltnismaessigNichtdiskriminierendAllgemeininteresse)
      (optionNichtZuErgebnis l.schraenktUnnoetigEinOderBehindertWettbewerb)

/-- Art. 10 Abs. 2 i. V. m. Art. 6 Abs. 6 Buchst. b: Weiterverwendbarkeit von Forschungsdaten nach
    Kapitel III und IV.
    * Abgrenzung zu Art. 10 Abs. 1: Absatz 1 richtet sich an die Mitgliedstaaten (nationale
      Politik des offenen Zugangs nach den FAIR-Grundsätzen und „so offen wie möglich, so
      geschlossen wie nötig“); die unmittelbar operative Weiterverwendungsregel für konkrete
      Datensätze folgt aus **Art. 10 Abs. 2**.
    * Einordnung hybrider Einrichtungen (z. B. Hochschulen mit Forschungs- und Verwaltungsaufgaben
      oder Hochschulbibliotheken, ErwG 28, Art. 1 Abs. 2 Buchst. k–l): Maßgeblich ist die
      funktionale Zuordnung des konkreten Datenbestands zur Forschungsfunktion (Art. 1 Abs. 1
      Buchst. c i. V. m. Art. 10 Abs. 2), nicht allein die institutionelle Rechtsform. -/
structure ForschungsdatenFallArt10 where
  /-- Öffentlich finanziert (ganz oder durch öffentliche und private Einrichtungen kofinanziert,
      ErwG 28)? -/
  oeffentlichFinanziert : Bool
  /-- Bereits von Forschern, Forschungseinrichtungen oder Forschungsförderungseinrichtungen über
      ein institutionelles oder thematisches Archiv öffentlich zugänglich gemacht? -/
  ueberArchivOeffentlichZugaenglich : Bool
  /-- Art. 1 Abs. 2 Buchst. c & Art. 10 Abs. 2 Satz 1: Bestehende Rechte Dritter am geistigen
      Eigentum stehen entgegen? (`some true` = ausgeschlossen). -/
  drittIpRechteStehenEntgegen : Option Bool
  /-- Art. 10 Abs. 2 Satz 2 (i. V. m. ErwG 28): **Ergebnis der bereits vorgenommenen rechtlichen
      Abwägung**, ob berechtigte Geschäftsinteressen, Wissenstransfertätigkeiten, Datenschutz,
      Vertraulichkeit oder Sicherheit der Weiterverwendung entgegenstehen (`some true` =
      Schutzinteressen überwiegen; `some false` = abgewogen zulässig; `none` = Abwägung offen). -/
  schutzinteressenStehenEntgegen : Option Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 2: Sind die Forschungsdaten gemäß Kapitel III und IV (und damit nach Art. 6 Abs. 6
    Buchst. b zwingend kostenfrei) für kommerzielle und nichtkommerzielle Zwecke weiterverwendbar?
    Voraussetzung sind kumulativ öffentliche Finanzierung und bereits erfolgte öffentliche
    Zugänglichmachung über ein institutionelles oder thematisches Archiv sowie das Fehlen
    entgegenstehender Dritt-IP-Rechte und überwiegender Schutzinteressen nach der vorangegangenen
    rechtlichen Abwägung (`schutzinteressenStehenEntgegen`). -/
def forschungsdatenWeiterverwendbarArt10 (f : ForschungsdatenFallArt10) : Ergebnis :=
  if !f.oeffentlichFinanziert || !f.ueberArchivOeffentlichZugaenglich then
    .nein
  else
    undErgebnis (optionNichtZuErgebnis f.drittIpRechteStehenEntgegen)
      (optionNichtZuErgebnis f.schutzinteressenStehenEntgegen)

/-- Art. 11 Abs. 1–2: Nichtdiskriminierung und Verbot der Quersubventionierung bei eigener
    gewerblicher Weiterverwendung durch eine öffentliche Stelle außerhalb ihres öffentlichen Auftrags. -/
structure NichtdiskriminierungFallArt11 where
  /-- Art. 11 Abs. 1: Gelten für vergleichbare Kategorien (einschl. grenzübergreifender
      Weiterverwendung) diskriminierungsfreie Bedingungen? -/
  bedingungenNichtdiskriminierendAbs1 : Option Bool
  /-- Art. 11 Abs. 2: Verwendet die öffentliche Stelle Dokumente als Ausgangsmaterial für eigene
      Geschäftstätigkeiten außerhalb ihres öffentlichen Auftrags? -/
  eigeneGeschaeftstaetigkeitAusserhalbAuftrag : Bool
  /-- Intern verrechnetes Entgelt für die eigene Geschäftstätigkeit in Cent. -/
  internesEntgeltCent : Nat
  /-- Entgelt für externe Weiterverwender derselben Dokumente in Cent. -/
  externesEntgeltCent : Nat
  /-- Gelten auch im Übrigen dieselben Bedingungen wie für andere Nutzer (Art. 11 Abs. 2)? -/
  sonstigeBedingungenIdentisch : Option Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 1–2: Werden Nichtdiskriminierung und Quersubventionierungsverbot eingehalten? -/
def nichtdiskriminierungKonformArt11 (f : NichtdiskriminierungFallArt11) : Ergebnis :=
  let abs2 : Ergebnis :=
    if !f.eigeneGeschaeftstaetigkeitAusserhalbAuftrag then
      .ja
    else if f.internesEntgeltCent ≠ f.externesEntgeltCent then
      .nein
    else
      optionZuErgebnis f.sonstigeBedingungenIdentisch
  undErgebnis (optionZuErgebnis f.bedingungenNichtdiskriminierendAbs1) abs2

/-! ## Ausschließliche Vereinbarungen, Kulturdigitalisierung und Altverträge (Art. 12) -/

/-- Höchstintervall der regelmäßigen Überprüfung für Ausnahmen nach Art. 12 Abs. 2 und Abs. 4:
    mindestens alle 3 Jahre. -/
def maxUeberpruefungJahreArt12Abs2 : Nat := 3

/-- Mindestfrist für die Online-Vorabveröffentlichung vor Inkrafttreten (Art. 12 Abs. 2 Satz 2,
    Abs. 4 Satz 1): spätestens 2 Monate vorher. -/
def vorabVeroeffentlichungMonateArt12 : Nat := 2

/-- Regeldauer für ausschließliche Rechte zur Digitalisierung von Kulturbeständen (Art. 12 Abs. 3):
    im Allgemeinen höchstens 10 Jahre. -/
def regelDauerKulturJahreArt12Abs3 : Nat := 10

/-- Erstüberprüfungsjahr bei Überschreitung der 10-Jahres-Regel (Art. 12 Abs. 3 Satz 2): 11. Jahr. -/
def erstUeberpruefungKulturJahrArt12Abs3 : Nat := 11

/-- Folgeüberprüfungsintervall bei Kulturdigitalisierung > 10 Jahre (Art. 12 Abs. 3 Satz 2): 7 Jahre. -/
def folgeUeberpruefungKulturJahreArt12Abs3 : Nat := 7

/-- Stichtag für Altverträge öffentlicher Stellen (Art. 12 Abs. 5 UAbs. 1): 17. Juli 2013. -/
def stichtagAltvertragOeffStelleArt12Abs5 : DatumZahl := 20130717

/-- Absolutes Enddatum für Altverträge öffentlicher Stellen (Art. 12 Abs. 5 UAbs. 1): 18. Juli 2043. -/
def endeAltvertragOeffStelleArt12Abs5 : DatumZahl := 20430718

/-- Stichtag für Altverträge öffentlicher Unternehmen (Art. 12 Abs. 5 UAbs. 2 DE/EN): 16. Juli 2019. -/
def stichtagAltvertragOeffUnternehmenArt12Abs5 : DatumZahl := 20190716

/-- Absolutes Enddatum für Altverträge öffentlicher Unternehmen (Art. 12 Abs. 5 UAbs. 2):
    17. Juli 2049. -/
def endeAltvertragOeffUnternehmenArt12Abs5 : DatumZahl := 20490717

/-- Sprachfassungslesart zu Art. 12 Abs. 5 UAbs. 2 RL (EU) 2019/1024 (DE/EN vs. FR):
    * `deEnOeffentlicheUnternehmen`: UAbs. 2 gilt (wie im deutschen und englischen Amtsblatttext
      sowie nach der Systematik der Richtlinie) für Altverträge **öffentlicher Unternehmen**, die
      am 16. Juli 2019 bestanden (Beendigung spätestens am 17. Juli 2049).
    * `frWortlautOeffentlicheStellen`: Die unberichtigte französische Amtsblattfassung nennt auch in
      UAbs. 2 „organismes du secteur public“ (= öffentliche Stellen) statt „entreprises publiques“,
      sodass öffentliche Unternehmen dort gar keinen Altvertragsschutz nach UAbs. 2 erhalten. -/
inductive LesartAltvertragArt12Abs5Sprache where
  | deEnOeffentlicheUnternehmen
  | frWortlautOeffentlicheStellen
deriving DecidableEq, Repr

/-- Art der Vereinbarung oder Vorkehrung im Sinne von Art. 12 Abs. 1–4. -/
inductive VereinbarungsTypArt12 where
  /-- Keine Ausschließlichkeit und keine faktische Zugangsbeschränkung. -/
  | keineAusschliesslichkeit
  /-- Ausdrückliches ausschließliches Recht für einen Dienst im öffentlichen Interesse (Abs. 2). -/
  | oeffentlichesInteresseAbs2
  /-- Ausschließliches Recht zur Digitalisierung von Kulturbeständen (Abs. 3). -/
  | digitalisierungKulturAbs3
  /-- Rechtliche oder praktische Vorkehrung ohne ausdrückliches Ausschließlichkeitsrecht, die
      aber auf eine Beschränkung der Weiterverwendung Dritter abzielt oder erwarten lässt (Abs. 4). -/
  | faktischeBeschraenkungAbs4
  /-- Sonstiges ausschließliches Recht ohne Ausnahme nach Abs. 2 oder Abs. 3 (Abs. 1 / Abs. 5). -/
  | sonstigesAusschliesslichesRecht
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Ausschließlichkeitsvereinbarung nach Art. 12 Abs. 1–5. -/
structure AusschliesslichkeitsFallArt12 where
  stichtag : DatumZahl
  abschlussdatum : DatumZahl
  vertragsende : DatumZahl
  /-- Handelt es sich beim Dateninhaber um ein öffentliches Unternehmen (`true`) oder eine
      öffentliche Stelle (`false`)? -/
  istOeffentlichesUnternehmen : Bool
  typ : VereinbarungsTypArt12
  /-- Art. 12 Abs. 2: Erforderlichkeit für die Bereitstellung eines Dienstes im öffentlichen Interesse? -/
  erforderlichOeffentlichesInteresse : Option Bool
  /-- Überprüfungsintervall in Jahren (Art. 12 Abs. 2 & 4: `≤ 3`; Art. 12 Abs. 3 bei `> 10` Jahren:
      Folgeüberprüfung `≤ 7`). -/
  ueberpruefungsIntervallJahre : Nat
  /-- Monate der Online-Vorabveröffentlichung vor Inkrafttreten (Art. 12 Abs. 2 ab `20190716` &
      Abs. 4: `≥ 2`). -/
  vorabVeroeffentlichtMonate : Nat
  /-- Sind die endgültigen Bedingungen transparent und öffentlich (bei Abs. 2/4 online) zugänglich? -/
  endgueltigeBedingungenTransparentOeffentlich : Bool
  /-- Bei `digitalisierungKulturAbs3`: Vereinbarte Dauer in Jahren (Regel `≤ 10`). -/
  dauerKulturJahre : Nat
  /-- Bei `digitalisierungKulturAbs3` mit `> 10` Jahren: Überprüfung im 11. Jahr vorgesehen? -/
  ueberpruefungIm11JahrVorgesehen : Bool
  /-- Art. 12 Abs. 3 UAbs. 3 Satz 1: Wird der betreffenden öffentlichen Stelle **im Rahmen der
      Vereinbarung** eine Kopie der digitalisierten Kulturbestände gebührenfrei zur Verfügung
      gestellt? Diese Vertragspflicht gilt bereits für laufende wie für beendete Vereinbarungen
      (`false` → stets `.nein`). -/
  gebuehrenfreieKopieImRahmenDerVereinbarung : Bool
  /-- Art. 12 Abs. 3 UAbs. 3 Satz 2: Wurde diese Kopie **am Ende** des Ausschließlichkeitszeitraums
      zur Weiterverwendung zur Verfügung gestellt?
      * Während eines laufenden Vertrags (`stichtag < vertragsende`) ist diese Pflicht noch nicht
        fällig (`false` löst vor `vertragsende` noch kein `.nein` aus).
      * Am oder nach Ablauf des Ausschließlichkeitszeitraums (`stichtag ≥ vertragsende`) wird die
        Bereitstellung zur Weiterverwendung zwingend fällig (`false` → `.nein`). -/
  kopieNachEndeZurWeiterverwendungBereitgestellt : Bool
deriving DecidableEq, Repr

/-- Art. 12 Abs. 5: Genießt eine nicht unter Abs. 2 oder Abs. 3 fallende Altvereinbarung am
    `stichtag` Bestandsschutz bis zum früheren Zeitpunkt aus Vertragsablauf und gesetzlichem
    Enddatum (`20430718` für öffentliche Stellen, `20490717` für öffentliche Unternehmen)?
    Vorausgesetzt ist jeweils, dass der Vertrag am maßgeblichen Altvertragsstichtag tatsächlich
    bestand (`abschlussdatum ≤ stichtagAltvertrag ≤ vertragsende`) **und** der Prüftag `stichtag`
    innerhalb des tatsächlichen Vertragsbestands liegt (`abschlussdatum ≤ stichtag ≤ vertragsende`)
    sowie das gesetzliche Enddatum nicht überschreitet. -/
def altvertragBestandsschutzArt12Abs5 (lesart : LesartAltvertragArt12Abs5Sprache)
    (stichtag abschlussdatum vertragsende : DatumZahl)
    (istOeffentlichesUnternehmen : Bool) : Bool :=
  if !istOeffentlichesUnternehmen then
    let uabs1 :=
      decide (abschlussdatum ≤ stichtagAltvertragOeffStelleArt12Abs5 ∧
              stichtagAltvertragOeffStelleArt12Abs5 ≤ vertragsende ∧
              abschlussdatum ≤ stichtag ∧
              stichtag ≤ vertragsende ∧
              stichtag ≤ endeAltvertragOeffStelleArt12Abs5)
    match lesart with
    | .deEnOeffentlicheUnternehmen => uabs1
    | .frWortlautOeffentlicheStellen =>
      uabs1 ||
      decide (abschlussdatum ≤ stichtagAltvertragOeffUnternehmenArt12Abs5 ∧
              stichtagAltvertragOeffUnternehmenArt12Abs5 ≤ vertragsende ∧
              abschlussdatum ≤ stichtag ∧
              stichtag ≤ vertragsende ∧
              stichtag ≤ endeAltvertragOeffUnternehmenArt12Abs5)
  else
    match lesart with
    | .deEnOeffentlicheUnternehmen =>
      decide (abschlussdatum ≤ stichtagAltvertragOeffUnternehmenArt12Abs5 ∧
              stichtagAltvertragOeffUnternehmenArt12Abs5 ≤ vertragsende ∧
              abschlussdatum ≤ stichtag ∧
              stichtag ≤ vertragsende ∧
              stichtag ≤ endeAltvertragOeffUnternehmenArt12Abs5)
    | .frWortlautOeffentlicheStellen => false

/-- Art. 12 Abs. 1–5: Ist die Ausschließlichkeitsvereinbarung oder faktische Beschränkung am
    `stichtag` nach Art. 12 zulässig?
    * Zu `digitalisierungKulturAbs3` (Art. 12 Abs. 3 UAbs. 3): Die Pflicht zur gebührenfreien
      Überlassung einer Kopie im Rahmen der Vereinbarung (`gebuehrenfreieKopieImRahmenDerVereinbarung`)
      gilt bereits im laufenden Vertrag; die Pflicht zur Bereitstellung dieser Kopie zur
      Weiterverwendung (`kopieNachEndeZurWeiterverwendungBereitgestellt`) wird erst am Ende des
      Ausschließlichkeitszeitraums (`stichtag ≥ vertragsende`) fällig. -/
def ausschliesslichkeitZulaessigArt12 (lesart : LesartAltvertragArt12Abs5Sprache)
    (f : AusschliesslichkeitsFallArt12) : Ergebnis :=
  match f.typ with
  | .keineAusschliesslichkeit => .ja
  | .oeffentlichesInteresseAbs2 =>
    let vorabOk : Bool :=
      if f.abschlussdatum ≥ inkrafttretenOpenDataRL then
        decide (f.vorabVeroeffentlichtMonate ≥ vorabVeroeffentlichungMonateArt12)
      else
        true
    if !vorabOk ||
       !f.endgueltigeBedingungenTransparentOeffentlich ||
       f.ueberpruefungsIntervallJahre == 0 ||
       f.ueberpruefungsIntervallJahre > maxUeberpruefungJahreArt12Abs2 then
      .nein
    else
      optionZuErgebnis f.erforderlichOeffentlichesInteresse
  | .digitalisierungKulturAbs3 =>
    let dauerUndPruefungOk : Bool :=
      if f.dauerKulturJahre ≤ regelDauerKulturJahreArt12Abs3 then
        true
      else
        f.ueberpruefungIm11JahrVorgesehen &&
          f.ueberpruefungsIntervallJahre > 0 &&
          f.ueberpruefungsIntervallJahre ≤ folgeUeberpruefungKulturJahreArt12Abs3
    let kopieNachEndeOk : Bool :=
      if f.stichtag ≥ f.vertragsende then
        f.kopieNachEndeZurWeiterverwendungBereitgestellt
      else
        true
    if dauerUndPruefungOk &&
       f.endgueltigeBedingungenTransparentOeffentlich &&
       f.gebuehrenfreieKopieImRahmenDerVereinbarung &&
       kopieNachEndeOk then
      .ja
    else
      .nein
  | .faktischeBeschraenkungAbs4 =>
    if f.vorabVeroeffentlichtMonate ≥ vorabVeroeffentlichungMonateArt12 &&
       f.endgueltigeBedingungenTransparentOeffentlich &&
       f.ueberpruefungsIntervallJahre > 0 &&
       f.ueberpruefungsIntervallJahre ≤ maxUeberpruefungJahreArt12Abs2 then
      .ja
    else
      .nein
  | .sonstigesAusschliesslichesRecht =>
    if altvertragBestandsschutzArt12Abs5 lesart f.stichtag f.abschlussdatum f.vertragsende
         f.istOeffentlichesUnternehmen then
      .ja
    else
      .nein

/-! ## Hochwertige Datensätze / HVD (Art. 13–14, Anhang I RL 2019/1024; DVO (EU) 2023/138) -/

/-- Die sechs thematischen Kategorien hochwertiger Datensätze gemäß Art. 13 Abs. 1 und Anhang I
    RL (EU) 2019/1024 (konkretisiert im Anhang der DVO (EU) 2023/138). -/
inductive HvdKategorie where
  | georaum
  | erdbeobachtungUndUmwelt
  | meteorologie
  | statistik
  | unternehmenUndEigentuemerschaft
  | mobilitaet
deriving DecidableEq, Repr

/-- Vollständige Liste aller sechs thematischen HVD-Kategorien aus Anhang I RL (EU) 2019/1024. -/
def alleHvdKategorien : List HvdKategorie :=
  [.georaum, .erdbeobachtungUndUmwelt, .meteorologie, .statistik,
   .unternehmenUndEigentuemerschaft, .mobilitaet]

/-- Inkrafttreten der DVO (EU) 2023/138 (20. Tag nach Veröffentlichung am 20. 1. 2023, Art. 6 Satz 1):
    9. Februar 2023. -/
def inkrafttretenHvdDVO : DatumZahl := 20230209

/-- Geltungsbeginn der DVO (EU) 2023/138 (16 Monate nach Inkrafttreten am 9. 2. 2023, Art. 6 Satz 2):
    9. Juni 2024. -/
def geltungsbeginnHvdDVO : DatumZahl := 20240609

/-- Absolutes Höchstende der 2-Jahres-Ausnahme für einnahmenabhängige öffentliche Stellen nach
    Art. 14 Abs. 5 RL (EU) 2019/1024 i. V. m. ErwG 6 DVO (EU) 2023/138 (2 Jahre nach Inkrafttreten
    am 9. 2. 2023): 9. Februar 2025. -/
def endeAusnahmeArt14Abs5HvdDVO : DatumZahl := 20250209

/-- Monatliche Vorlaufzeit zwischen Inkrafttreten (`20230209`) und Geltungsbeginn (`20240609`) der
    DVO (EU) 2023/138: 16 Monate (Art. 6 Satz 2). -/
def hvdVorlaufMonate : Nat := 16

/-- Maximale Dauer der Befreiung nach Art. 14 Abs. 5 ab Inkrafttreten: 24 Monate (2 Jahre). -/
def art14Abs5MaxMonateAbInkrafttreten : Nat := 24

/-- Effektive Höchstdauer der Befreiung nach Art. 14 Abs. 5 ab tatsächlichem Geltungsbeginn
    (`20240609` bis `20250209`): lediglich `24 - 16 = 8` Monate! -/
def art14Abs5EffektiveMonateAbGeltung : Nat :=
  art14Abs5MaxMonateAbInkrafttreten - hvdVorlaufMonate

/-- Art. 6 Satz 2 DVO (EU) 2023/138: Gilt die HVD-DVO am angegebenen `stichtag`? -/
def hvdDvoZeitlichAnwendbar (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ geltungsbeginnHvdDVO)

/-- Lizenztyp gemäß Art. 4 Abs. 3 DVO (EU) 2023/138. -/
inductive HvdLizenzTyp where
  /-- Creative Commons Public Domain Dedication (CC0). -/
  | cc0
  /-- Creative Commons Namensnennung 4.0 (CC BY 4.0). -/
  | ccBy4_0
  /-- Gleichwertige oder weniger einschränkende offene Lizenz gemäß Anhang DVO (EU) 2023/138. -/
  | gleichwertigeOderWenigerEinschraenkendeOffeneLizenz
  /-- Restriktivere Lizenz (z. B. Non-Commercial / Share-Alike-Einschränkung, die uneingeschränkte
      Weiterverwendung hemmt). -/
  | restriktivereLizenz
deriving DecidableEq, Repr

/-- Art. 4 Abs. 3 DVO (EU) 2023/138: Ist der Lizenztyp für hochwertige Datensätze zulässig? -/
def hvdLizenzZulaessig : HvdLizenzTyp → Bool
  | .cc0 | .ccBy4_0 | .gleichwertigeOderWenigerEinschraenkendeOffeneLizenz => true
  | .restriktivereLizenz => false

/-- Konkrete mitgliedstaatliche Befreiung nach Art. 14 Abs. 5 RL (EU) 2019/1024 i. V. m.
    Art. 4 Abs. 1 DVO (EU) 2023/138 für einnahmenabhängige öffentliche Stellen. -/
structure AusnahmeArt14Abs5 where
  /-- Befreiung vom Mitgliedstaat gewährt und gemäß Art. 4 Abs. 1 DVO (EU) 2023/138 im Internet
      veröffentlicht? -/
  gewaehrtUndVeroeffentlicht : Bool
  /-- Beginn der konkreten nationalen Befreiung (Stichtag `YYYYMMDD`). -/
  gueltigAb : DatumZahl
  /-- Konkretes nationales Enddatum der Befreiung (Stichtag `YYYYMMDD`; die unionsrechtliche
      Zweijahres-Höchstgrenze ab Inkrafttreten bleibt stets `endeAusnahmeArt14Abs5HvdDVO = 20250209`). -/
  gueltigBis : DatumZahl
deriving DecidableEq, Repr

/-- Art. 14 Abs. 5 RL (EU) 2019/1024 i. V. m. Art. 4 Abs. 1 DVO (EU) 2023/138:
    Ist eine konkrete mitgliedstaatliche Befreiung am `stichtag` wirksam in Kraft?
    Sie muss gewährt und online veröffentlicht sein, am `stichtag` innerhalb des konkreten
    nationalen Geltungszeitraums (`gueltigAb ≤ stichtag ≤ gueltigBis`) liegen UND darf die
    unionsrechtliche Zweijahres-Höchstgrenze (`stichtag ≤ 20250209`) nicht überschreiten. -/
def ausnahmeArt14Abs5AmStichtagWirksam (stichtag : DatumZahl)
    (ausnahme : Option AusnahmeArt14Abs5) : Bool :=
  match ausnahme with
  | none => false
  | some a =>
    a.gewaehrtUndVeroeffentlicht &&
      decide (a.gueltigAb ≤ stichtag ∧
              stichtag ≤ a.gueltigBis ∧
              stichtag ≤ endeAusnahmeArt14Abs5HvdDVO)

/-- Sachverhalt zur Konformität der Bereitstellung eines hochwertigen Datensatzes nach
    Art. 14 RL (EU) 2019/1024 und Art. 1, 3, 4, 6 DVO (EU) 2023/138.
    Bettet `anwendungsbereich : AnwendungsbereichFall` direkt ein, damit Stichtag, Inhaberstatus
    und sämtliche Bereichsausnahmen der RL (EU) 2019/1024 (Art. 1 Abs. 1 DVO (EU) 2023/138)
    konsistent übernommen werden. -/
structure HvdBereitstellungsFall where
  /-- Zugrundeliegender Sachverhalt für die Anwendungsbereichsprüfung der RL (EU) 2019/1024
      (liefert u. a. `stichtag`, `inhaber` und sämtliche Zugangs- und Bereichsausnahmen nach Art. 1). -/
  anwendungsbereich : AnwendungsbereichFall
  kategorie : HvdKategorie
  /-- Handelt es sich um einen im Anhang der DVO (EU) 2023/138 aufgeführten Datensatz (einschl.
      bereits vor dem `9. 6. 2024` erstellter maschinenlesbarer Bestandsdaten nach Art. 4 Abs. 2)? -/
  imAnhangHvdDvoAufgefuehrt : Bool
  /-- Verlangtes Entgelt bzw. Gesamteinnahmen im Abrechnungszeitraum in Cent (`0` = kostenlos). -/
  entgeltCent : Nat
  /-- Kostenaufschlüsselung für Entgeltgrenzen nach Art. 6 Abs. 4 (bei Art.-14-Abs.-5-Ausnahme)
      bzw. Art. 6 Abs. 5 (bei Bibliotheken, Museen, Archiven nach Art. 14 Abs. 4). -/
  kosten : KostenAufschluesselungArt6
  /-- Festzinssatz der EZB in Basispunkten (relevant für die Kostengrenze nach Art. 6 Abs. 4/5
      i. V. m. Art. 2 Nr. 16 bei zulässiger Abweichung von der Kostenlosigkeit). -/
  ezbZinssatzBasispunkte : Basispunkte
  /-- Art. 6 Abs. 4 UAbs. 1: Objektive, transparente, nachprüfbare Kriterien (für einnahmenabhängige
      öffentliche Stellen unter Art.-14-Abs.-5-Ausnahme). -/
  kriterienObjektivTransparentArt6Abs4 : Option Bool
  /-- Art. 7 Abs. 1–2: Gebührentransparenz erfüllt (bei entgeltlicher Bereitstellung unter
      Art. 14 Abs. 4 oder Abs. 5). -/
  transparenzArt7Erfuellt : Option Bool
  /-- Art. 14 Abs. 5 RL 2019/1024 & Art. 4 Abs. 1 DVO 2023/138: Konkrete befristete und online
      veröffentlichte Ausnahme des Mitgliedstaats für eine einnahmenabhängige öffentliche Stelle. -/
  ausnahmeArt14Abs5 : Option AusnahmeArt14Abs5
  /-- Art. 14 Abs. 3 RL 2019/1024 (für hypothetische künftige DVO mit öffentlichen Unternehmen):
      Würde Kostenlosigkeit zu einer Wettbewerbsverzerrung auf den betreffenden Märkten führen? -/
  wettbewerbsverzerrungOeffUnternehmen : Option Bool
  /-- Art. 14 Abs. 1 Buchst. b–d & Art. 3 DVO 2023/138: Maschinenlesbares offenes Format + API? -/
  maschinenlesbarUndUeberApi : Bool
  /-- Verlangt der Anhang der DVO (EU) 2023/138 für diesen konkreten Datensatz einen Massen-Download?
      (Beispiel für `false`: NWP-Modelldaten in Kategorie Meteorologie nach Anhang Nr. 3.2 a —
      dort ausdrücklich „nur über APIs“!). -/
  massenDownloadImAnhangVorgesehen : Bool
  massenDownloadBereitgestellt : Bool
  /-- Art. 3 Abs. 2–5 DVO 2023/138: API-Nutzungsbedingungen, Dienstqualität, offene Dokumentation,
      Kontaktstelle sowie HVD-Metadatenkennzeichnung vollständig vorhanden? -/
  apiModalitaetenUndMetadatenVollstaendig : Bool
  /-- Lizenz gemäß Art. 4 Abs. 3 DVO (EU) 2023/138. -/
  lizenz : HvdLizenzTyp
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1, Art. 3 Abs. 1 & ErwG 7 DVO (EU) 2023/138 i. V. m. Art. 6 Satz 2: Unterliegt der
    vorhandene Datensatz unmittelbar der DVO (EU) 2023/138?
    * Voraussetzung sind kumulativ der zeitliche Geltungsbeginn (`stichtag ≥ 20240609`), die
      Aufnahme im Anhang der DVO (EU) 2023/138, die Eigenschaft als öffentliche Stelle (öffentliche
      Unternehmen fallen ausdrücklich **nicht** in den Anwendungsbereich der DVO, ErwG 7!) **und**
      die objektive Dokumenten- und Datensatz-Anwendbarkeit der RL (EU) 2019/1024 nach
      `dokumentImAnwendungsbereichArt1` (z. B. kein gesetzlicher Zugangsausschluss nach Art. 1 Abs. 2
      Buchst. d/f/h).
    * Da die DVO (EU) 2023/138 als Durchführungsverordnung unmittelbar gilt und an den vorhandenen
      Datensatz anknüpft, besteht die Publikationspflicht unabhängig von der konkreten Antragsart
      (bloßer Zugangsantrag vs. Weiterverwendungsantrag) und unabhängig vom erfassten nationalen
      Umsetzungsstatus der Richtlinie (`umgesetzt := none`). -/
def vonHvdDvoErfasst (lesartRundfunk : LesartRundfunkSendeauftrag)
    (f : HvdBereitstellungsFall) : Ergebnis :=
  if !hvdDvoZeitlichAnwendbar f.anwendungsbereich.stichtag || !f.imAnhangHvdDvoAufgefuehrt then
    .nein
  else
    match f.anwendungsbereich.inhaber with
    | .oeffentlicheStelle | .bibliothekMuseumArchiv =>
      dokumentImAnwendungsbereichArt1 lesartRundfunk f.anwendungsbereich
    | _ => .nein

/-- Art. 14 Abs. 1, 4 und 5 i. V. m. Art. 6 Abs. 4–6 RL (EU) 2019/1024 und Art. 4 Abs. 1
    DVO (EU) 2023/138: Ist die Entgeltregelung für einen von der DVO (EU) 2023/138 erfassten
    Datensatz zulässig?
    * Kostenlose Bereitstellung (`entgeltCent = 0`) ist stets zulässig (`.ja`).
    * Bibliotheken, Museen und Archive sind nach Art. 14 Abs. 4 von der **Kostenlosigkeitspflicht**
      ausgenommen, bleiben jedoch zwingend an die **Kostenobergrenze des Art. 6 Abs. 5** (anrechenbare
      Kosten einschl. Bewahrung/Rechteklärung + höchstens EZB-Zins + 5 Prozentpunkte sowie Art. 7)
      gebunden!
    * Reguläre öffentliche Stellen dürfen ein Entgelt `> 0` nur erheben, solange am `stichtag` eine
      konkrete nationale Ausnahme nach Art. 14 Abs. 5 wirksam in Kraft ist (und höchstens bis
      `20250209`), UND bleiben dabei an die **Kostenobergrenze des Art. 6 Abs. 4** gebunden. -/
def hvdEntgeltKonform (lesartGewinnspanne : LesartGewinnspanneBasisArt2Nr16)
    (f : HvdBereitstellungsFall) : Ergebnis :=
  if f.entgeltCent == 0 then
    .ja
  else
    match f.anwendungsbereich.inhaber with
    | .bibliothekMuseumArchiv =>
      entgeltZulaessigArt6 lesartGewinnspanne
        { regime := .bibliothekMuseumArchivArt6Abs2b
          gesamteinnahmenCent := f.entgeltCent
          kosten := f.kosten
          ezbZinssatzBasispunkte := f.ezbZinssatzBasispunkte
          aufOnlineListeArt6Abs3 := none
          kriterienObjektivTransparentArt6Abs4 := none
          transparenzArt7Erfuellt := f.transparenzArt7Erfuellt }
    | .oeffentlicheStelle =>
      if ausnahmeArt14Abs5AmStichtagWirksam f.anwendungsbereich.stichtag f.ausnahmeArt14Abs5 then
        entgeltZulaessigArt6 lesartGewinnspanne
          { regime := .einnahmenabhaengigeStelleArt6Abs2a
            gesamteinnahmenCent := f.entgeltCent
            kosten := f.kosten
            ezbZinssatzBasispunkte := f.ezbZinssatzBasispunkte
            aufOnlineListeArt6Abs3 := none
            kriterienObjektivTransparentArt6Abs4 := f.kriterienObjektivTransparentArt6Abs4
            transparenzArt7Erfuellt := f.transparenzArt7Erfuellt }
      else
        .nein
    | _ => .nein

/-- Gesamtprüfung der Bereitstellung eines hochwertigen Datensatzes nach Art. 14 RL (EU) 2019/1024
    und Art. 1, 3, 4, 6 DVO (EU) 2023/138:
    * Liefert `.ja`, wenn der Datensatz in den objektiven Anwendungsbereich der DVO (EU) 2023/138
      fällt (einschließlich `dokumentImAnwendungsbereichArt1` nach Art. 1 Abs. 1 DVO, unabhängig von
      konkreter Antragsart und Richtlinienumsetzung) **und** sämtliche Bereitstellungs-, Lizenz- und
      Entgeltanforderungen erfüllt.
    * Liefert `.nein`, wenn die DVO nicht anwendbar ist (z. B. gesetzlicher Zugangsausschluss,
      öffentliches Unternehmen oder Datum vor `20240609`) oder eine Anforderung verletzt wird.
    * Liefert `.offen`, wenn die objektive Datensatz-Anwendbarkeit oder eine Entgelt- oder
      Transparenzvoraussetzung offen ist. -/
def hvdBereitstellungKonform (lesartRundfunk : LesartRundfunkSendeauftrag)
    (lesartGewinnspanne : LesartGewinnspanneBasisArt2Nr16)
    (f : HvdBereitstellungsFall) : Ergebnis :=
  match vonHvdDvoErfasst lesartRundfunk f with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    if f.maschinenlesbarUndUeberApi &&
       (!f.massenDownloadImAnhangVorgesehen || f.massenDownloadBereitgestellt) &&
       f.apiModalitaetenUndMetadatenVollstaendig &&
       hvdLizenzZulaessig f.lizenz then
      hvdEntgeltKonform lesartGewinnspanne f
    else
      .nein

/-! ## Beweise, Grenzsätze und Sprachdivergenz-Theoreme -/

/-- Anhang I RL (EU) 2019/1024: Vollständigkeit und paarweise Verschiedenheit aller sechs
    thematischen HVD-Kategorien. -/
theorem hvd_sechs_kategorien_vollstaendig (k : HvdKategorie) :
    alleHvdKategorien.length = 6 ∧ alleHvdKategorien.Nodup ∧ k ∈ alleHvdKategorien := by
  cases k <;> decide

/-- Art. 5 Abs. 5–6: Dynamische Daten müssen grundsätzlich unmittelbar über APIs (und ggf.
    Massen-Download) bereitgestellt werden; ohne unmittelbare Bereitstellung ist die Ausnahme nur
    bei nachgewiesener Überforderung UND schonender Ersatzbereitstellung zulässig, sonst `.nein`
    bzw. `.offen`. -/
theorem art5_dynamische_daten_api_und_ausnahme :
    dynamischeDatenKonformArt5 ⟨true, true, true, some false, some false⟩ = .ja ∧
    dynamischeDatenKonformArt5 ⟨true, true, false, some false, some false⟩ = .nein ∧
    dynamischeDatenKonformArt5 ⟨false, false, false, some true, some true⟩ = .ja ∧
    dynamischeDatenKonformArt5 ⟨false, false, false, some true, some false⟩ = .nein ∧
    dynamischeDatenKonformArt5 ⟨false, false, false, none, some true⟩ = .offen := by
  decide

/-- Sprachdivergenz Art. 2 Nr. 16 RL (EU) 2019/1024 (DE „Prozentsatz der Gesamtkosten“ vs.
    EN „percentage of the overall charge“ / FR „pourcentage de la redevance globale“) sowie
    beidseitige Kostenobergrenzen nach Art. 6 Abs. 1, 3, 4, 5 und 6:
    * Bei Vollkosten `C = 100.000 Cent` (1.000 EUR) und EZB-Zinssatz `4,00 %` (`400 bp` → Höchstspanne
      `900 bp = 9 %`) liegt ein Entgelt von `109.000 Cent` exakt auf der DE-Obergrenze (beide `.ja`),
      `109.500 Cent` überschreitet die DE-Obergrenze (`.nein`), liegt aber noch innerhalb der EN/FR-
      Obergrenze (`(109500 - 100000) · 10000 = 95.000.000 ≤ 900 · 109.500 = 98.550.000` → `.ja`),
      und `109.891 Cent` überschreitet beide Obergrenzen (`.nein`).
    * Ein Nullentgelt (`0 Cent`) einer einnahmenabhängigen Stelle ohne Online-Listeneintrag ist
      stets zulässig (`.ja`); die fehlende Online-Liste begründet allein einen Verstoß des
      Mitgliedstaats gegen Art. 6 Abs. 3 (`mitgliedstaatOnlineListeArt6Abs3Erfuellt = .nein`).
    * Bibliotheken/Museen/Archive dürfen zusätzlich Bewahrungs- und Rechteklärungskosten nach
      Art. 6 Abs. 5 ansetzen; Forschungsdaten/HVD nach Art. 6 Abs. 6 müssen strikt `0 Cent` kosten. -/
theorem art6_und_art2Nr16_entgelt_grenzen_und_sprachdivergenz :
    let kosten : KostenAufschluesselungArt6 := ⟨500, 100000, 20000⟩
    let fall (r : EntgeltRegimeArt6) (cent : Nat) : EntgeltFallArt6 :=
      ⟨r, cent, kosten, 400, some true, some true, some true⟩
    let einnahmenOhneListeNull : EntgeltFallArt6 :=
      ⟨.einnahmenabhaengigeStelleArt6Abs2a, 0, kosten, 400, some false, some false, some false⟩
    -- Art. 6 Abs. 6: strikt kostenfrei (`0` vs. `1` Cent)
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .zwingendKostenfreiArt6Abs6 0) = .ja ∧
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .zwingendKostenfreiArt6Abs6 1) = .nein ∧
    -- Art. 6 Abs. 1 & Abs. 3: Nullentgelt einer einnahmenabhängigen Stelle ohne MS-Online-Liste ist `.ja`,
    -- während die separate Mitgliedstaatspflicht aus Art. 6 Abs. 3 `.nein` meldet
    entgeltZulaessigArt6 .bezugGesamtkosten einnahmenOhneListeNull = .ja ∧
    mitgliedstaatOnlineListeArt6Abs3Erfuellt einnahmenOhneListeNull = .nein ∧
    -- Art. 6 Abs. 1: Grenzkosten-Grenze `500` vs. `501` Cent
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .grundsatzOderGrenzkostenArt6Abs1 500) = .ja ∧
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .grundsatzOderGrenzkostenArt6Abs1 501) = .nein ∧
    -- Art. 2 Nr. 16 DE vs. EN/FR bei `C = 100.000`, `r = 9 %`:
    -- 109.000 (exakt DE-Grenze), 109.500 (DE nein / EN-FR ja!), 109.890 (exakt EN/FR-Grenze), 109.891 (beide nein)
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .einnahmenabhaengigeStelleArt6Abs2a 109000) = .ja ∧
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .einnahmenabhaengigeStelleArt6Abs2a 109500) = .nein ∧
    entgeltZulaessigArt6 .bezugGesamtentgelt (fall .einnahmenabhaengigeStelleArt6Abs2a 109500) = .ja ∧
    entgeltZulaessigArt6 .bezugGesamtentgelt (fall .einnahmenabhaengigeStelleArt6Abs2a 109890) = .ja ∧
    entgeltZulaessigArt6 .bezugGesamtentgelt (fall .einnahmenabhaengigeStelleArt6Abs2a 109891) = .nein ∧
    -- Art. 6 Abs. 5 (Bibliotheken/Museen/Archive): Basis 120.000 Cent → +9 % = 130.800 zulässig, 130.801 unzulässig
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .bibliothekMuseumArchivArt6Abs2b 130800) = .ja ∧
    entgeltZulaessigArt6 .bezugGesamtkosten (fall .bibliothekMuseumArchivArt6Abs2b 130801) = .nein := by
  decide

/-- Allgemeines mathematisches Strukturergebnis zu Art. 2 Nr. 16: Wann immer ein Entgelt nach dem
    deutschen Wortlaut (`bezugGesamtkosten`) zulässig ist, ist es erst recht nach dem englisch-
    französischen Wortlaut (`bezugGesamtentgelt`) zulässig — die EN- und FR-Fassung ist also
    monoton großzügiger als die deutsche Fassung. -/
theorem art2Nr16_de_impliziert_en_fr (einnahmen kosten : Nat) (ezbBp : Basispunkte)
    (hDE : innerhalbKostenMitGewinnspanneArt2Nr16 .bezugGesamtkosten einnahmen kosten ezbBp = true) :
    innerhalbKostenMitGewinnspanneArt2Nr16 .bezugGesamtentgelt einnahmen kosten ezbBp = true := by
  unfold innerhalbKostenMitGewinnspanneArt2Nr16 at hDE ⊢
  split at hDE
  · rename_i hle
    simp [hle]
  · rename_i hgt
    simp only [hgt, ↓reduceIte, decide_eq_true_eq] at hDE ⊢
    have hkc : kosten ≤ einnahmen := by omega
    have hmul : (ezbBp + maxZuschlagUeberEzbBasispunkte) * kosten ≤
                (ezbBp + maxZuschlagUeberEzbBasispunkte) * einnahmen :=
      Nat.mul_le_mul_left _ hkc
    exact Nat.le_trans hDE hmul

/-- Art. 8, Art. 10 und Art. 11:
    * Forschungsdaten sind nach Art. 10 Abs. 2 nur bei öffentlicher Finanzierung UND bereits
      erfolgter Veröffentlichung über ein institutionelles/thematisches Archiv weiterverwendbar.
    * Quersubventionierungsverbot (Art. 11 Abs. 2): Verwendet eine öffentliche Stelle Dokumente
      für eigene Geschäftstätigkeiten außerhalb des öffentlichen Auftrags zu günstigeren Konditionen
      als für externe Nutzer (`0` vs. `500` Cent), liegt ein Verstoß vor (`.nein`). -/
theorem art8_art10_art11_lizenzen_forschung_und_quersubventionierung :
    lizenzBedingungenKonformArt8 ⟨false, none, none⟩ = .ja ∧
    lizenzBedingungenKonformArt8 ⟨true, some true, some true⟩ = .nein ∧
    lizenzBedingungenKonformArt8 ⟨true, some true, some false⟩ = .ja ∧
    forschungsdatenWeiterverwendbarArt10 ⟨true, true, some false, some false⟩ = .ja ∧
    forschungsdatenWeiterverwendbarArt10 ⟨true, false, some false, some false⟩ = .nein ∧
    forschungsdatenWeiterverwendbarArt10 ⟨false, true, some false, some false⟩ = .nein ∧
    forschungsdatenWeiterverwendbarArt10 ⟨true, true, some false, none⟩ = .offen ∧
    nichtdiskriminierungKonformArt11 ⟨some true, true, 0, 500, some true⟩ = .nein ∧
    nichtdiskriminierungKonformArt11 ⟨some true, true, 500, 500, some true⟩ = .ja ∧
    nichtdiskriminierungKonformArt11 ⟨some true, false, 0, 500, some false⟩ = .ja := by
  decide

/-- Art. 12 Abs. 1–5: Beidseitige Grenzsätze für Ausschließlichkeitsvereinbarungen,
    Kulturdigitalisierung (Fälligkeit der Nach-Ende-Kopie erst ab `stichtag ≥ vertragsende`!),
    Vertragsbestand vor Prüftag, 2-Jahres-Übergangslücke öffentlicher Unternehmen und
    FR-Sprachdivergenz in Art. 12 Abs. 5 UAbs. 2:
    * Abs. 2 (öffentliches Interesse): Überprüfung `3` vs. `4` Jahre; Vorabveröffentlichung `2` vs. `1` Monat.
    * Abs. 3 (Kulturdigitalisierung): `10` Jahre ohne 11.-Jahr-Prüfung zulässig; `11` Jahre nur mit
      Prüfung im 11. Jahr, Folgeintervall `≤ 7` Jahre (`7` vs. `8`); im **laufenden** Vertrag
      (`stichtag = 20250120 < vertragsende = 20300101`) löst `kopieNachEndeZurWeiterverwendungBereitgestellt = false`
      noch KEIN `.nein` aus (Pflicht noch nicht fällig!), während
      `gebuehrenfreieKopieImRahmenDerVereinbarung = false` sofort `.nein` auslöst; ab
      `stichtag ≥ vertragsende` (`20300101`) lösen beide fehlenden Kopienpflichten jeweils `.nein` aus.
    * Abs. 5 (Altverträge): Der Prüftag muss innerhalb des tatsächlichen Vertragsbestands liegen
      (ein am `16. 7. 2019` geschlossener Vertrag genießt am `1. 7. 2018` KEINEN Bestandsschutz!).
      Öffentliche Stelle `20130717` bis `20430718` ok, `20430719` beendet; öffentliches Unternehmen
      `20190716` bis `20490717` ok (DE/EN), `20490718` beendet — aber ein Vertrag vom `20190717`
      (in der 2-jährigen Umsetzungsfrist!) genießt KEINEN Bestandsschutz!
    * Sprachdivergenz FR Art. 12 Abs. 5 UAbs. 2: Für ein öffentliches Unternehmen mit Altvertrag
      vom `20190716` liefert `.deEnOeffentlicheUnternehmen` `.ja`, `.frWortlautOeffentlicheStellen` `.nein`! -/
theorem art12_ausschliesslichkeit_grenzen_luecke_und_fr_divergenz :
    let oeffInt : AusschliesslichkeitsFallArt12 :=
      ⟨20250101, 20240101, 20270101, false, .oeffentlichesInteresseAbs2, some true, 3, 2, true, 0, false, false, false⟩
    let kulturLaufend : AusschliesslichkeitsFallArt12 :=
      ⟨20250120, 20200101, 20300101, false, .digitalisierungKulturAbs3, none, 0, 0, true, 10, false, true, false⟩
    let kulturBeendet : AusschliesslichkeitsFallArt12 :=
      { kulturLaufend with stichtag := 20300101, kopieNachEndeZurWeiterverwendungBereitgestellt := true }
    let kultur15 : AusschliesslichkeitsFallArt12 :=
      { kulturLaufend with dauerKulturJahre := 15, ueberpruefungIm11JahrVorgesehen := true,
                           ueberpruefungsIntervallJahre := 7 }
    let altOeffStelle : AusschliesslichkeitsFallArt12 :=
      ⟨20430718, 20130717, 20500101, false, .sonstigesAusschliesslichesRecht, none, 0, 0, false, 0, false, false, false⟩
    let altOeffUnt : AusschliesslichkeitsFallArt12 :=
      ⟨20490717, 20190716, 20600101, true, .sonstigesAusschliesslichesRecht, none, 0, 0, false, 0, false, false, false⟩
    let lueckeOeffUnt : AusschliesslichkeitsFallArt12 :=
      { altOeffUnt with stichtag := 20240101, abschlussdatum := 20190717 }
    -- Abs. 2: 3 vs. 4 Jahre und 2 vs. 1 Monat Vorabveröffentlichung
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen oeffInt = .ja ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { oeffInt with ueberpruefungsIntervallJahre := 4 } = .nein ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { oeffInt with vorabVeroeffentlichtMonate := 1 } = .nein ∧
    -- Abs. 3 laufender Vertrag (`20250120 < 20300101`): Nach-Ende-Kopie noch nicht fällig (`.ja`),
    -- gebührenfreie Kopie im Rahmen der Vereinbarung aber bereits zwingend (`.nein` bei `false`)!
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen kulturLaufend = .ja ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { kulturLaufend with gebuehrenfreieKopieImRahmenDerVereinbarung := false } = .nein ∧
    -- Exakte Fälligkeitsgrenze: 1 Tag vor Ablauf (`20300100`) noch `.ja`, am Vertragsende (`20300101`) `.nein`!
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { kulturLaufend with stichtag := 20300100 } = .ja ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { kulturLaufend with stichtag := 20300101 } = .nein ∧
    -- Abs. 3 beendeter Vertrag (`stichtag = 20300101`): beide Kopiepflichten getrennt zwingend!
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen kulturBeendet = .ja ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { kulturBeendet with gebuehrenfreieKopieImRahmenDerVereinbarung := false } = .nein ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { kulturBeendet with kopieNachEndeZurWeiterverwendungBereitgestellt := false } = .nein ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen kultur15 = .ja ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { kultur15 with ueberpruefungsIntervallJahre := 8 } = .nein ∧
    -- Abs. 5: Kein Bestandsschutz vor Vertragsschluss (`16. 7. 2019` geprüft am `1. 7. 2018`!)
    altvertragBestandsschutzArt12Abs5 .deEnOeffentlicheUnternehmen 20180701 20190716 20600101 true = false ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { altOeffUnt with stichtag := 20180701 } = .nein ∧
    -- Abs. 5: Beidseitige Endstichtage `20430718`/`20430719` und `20490717`/`20490718`
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen altOeffStelle = .ja ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { altOeffStelle with stichtag := 20430719 } = .nein ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen altOeffUnt = .ja ∧
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen
      { altOeffUnt with stichtag := 20490718 } = .nein ∧
    -- 2-Jahres-Übergangslücke öffentlicher Unternehmen (Abschluss am 17. 7. 2019, zwei Jahre vor Umsetzung!)
    ausschliesslichkeitZulaessigArt12 .deEnOeffentlicheUnternehmen lueckeOeffUnt = .nein ∧
    -- FR-Sprachdivergenz Art. 12 Abs. 5 UAbs. 2 (öffentliches Unternehmen am 16. 7. 2019: DE/EN ja vs. FR nein)
    ausschliesslichkeitZulaessigArt12 .frWortlautOeffentlicheStellen altOeffUnt = .nein := by
  decide

/-- Standard-Anwendungsbereichsfall für HVD-Beweise ab dem `9. 6. 2024`. -/
private def hvdBasisAnwendungsbereich : AnwendungsbereichFall where
  stichtag := 20240609
  umgesetzt := some true
  inhaber := .oeffentlicheStelle
  vorhandenesDokument := true
  istWeiterverwendungNichtBlossZugang := true
  behoerdenAustauschImAuftrag := false
  forschungsdatenNachArt10Abs2 := none
  imOeffentlichenAuftrag := some true
  imRahmenDienstleistungAllgemeinesInteresse := none
  unmittelbarWettbewerbArt34 := none
  geistigesEigentumDritter := some false
  zugangAusgeschlossenOderEingeschraenkt := some false
  kritischeInfrastrukturVertraulich := some false
  istLogoWappenInsignie := false
  datenschutzSperreArt1Abs2h := some false
  dientOeffentlichemSendeauftrag := some false

/-- HVD-DVO (EU) 2023/138 & Art. 14 RL (EU) 2019/1024:
    * Bindung an den objektiven Dokumenten- und Datensatz-Anwendungsbereich der RL (EU) 2019/1024
      (`dokumentImAnwendungsbereichArt1`, Art. 1 Abs. 1, Art. 3 Abs. 1 DVO):
      - Ein erfasster Umwelt-HVD einer öffentlichen Stelle bleibt in `vonHvdDvoErfasst` und
        `hvdBereitstellungKonform` `.ja`, selbst wenn der konkrete Einzelantrag nur auf Zugang
        gerichtet ist (`istWeiterverwendungNichtBlossZugang := false`) oder `umgesetzt := none`
        gesetzt ist (unmittelbare Geltung der DVO!).
      - Ein im Anhang Nr. 2.1 gelisteter Datensatz mit gesetzlichem Zugangsausschluss liefert
        sowohl bei `dokumentImAnwendungsbereichArt1` / `imAnwendungsbereichArt1` als auch bei
        `vonHvdDvoErfasst` und `hvdBereitstellungKonform` `.nein`!
    * Bibliotheksausnahme (Art. 14 Abs. 4) wahrt die Kostengrenze des Art. 6 Abs. 5: bei `1.000 EUR`
      (`100.000 Cent`) anrechenbaren Kosten und `10 Mio. EUR` (`1.000.000.000 Cent`) Entgelt liefern
      sowohl `entgeltZulaessigArt6` als auch `hvdBereitstellungKonform` konsistent `.nein`!
    * Art. 14 Abs. 5 nationale Übergangsfrist vs. EU-Zweijahres-Höchstgrenze (`20250209`) und
      8-Monats-Kompression für eine tatsächlich bis zur Höchstgrenze (`20250209`) gewährte Ausnahme:
      eine kürzere nationale Befreiung bis `20241231` greift am `20250115` nicht mehr (`.nein`).
    * Beidseitige Stichtagsgrenzen (`20240608`/`20240609`, `20250209`/`20250210`), Ausschluss
      öffentlicher Unternehmen, NWP-Massen-Download-Ausnahme und Lizenzanforderung (CC BY 4.0 vs.
      restriktive Lizenz). -/
theorem hvd_dvo_stichtage_ausnahmen_und_kompression :
    let kosten1000Eur : KostenAufschluesselungArt6 := ⟨500, 80000, 20000⟩
    let basis : HvdBereitstellungsFall :=
      ⟨hvdBasisAnwendungsbereich, .georaum, true, 0, kosten1000Eur, 400, some true, some true,
       none, none, true, true, true, true, .ccBy4_0⟩
    let umweltHvdBlossZugang : HvdBereitstellungsFall :=
      { basis with
        kategorie := .erdbeobachtungUndUmwelt
        anwendungsbereich :=
          { hvdBasisAnwendungsbereich with istWeiterverwendungNichtBlossZugang := false } }
    let umweltHvdUmgesetztNone : HvdBereitstellungsFall :=
      { basis with
        kategorie := .erdbeobachtungUndUmwelt
        anwendungsbereich :=
          { hvdBasisAnwendungsbereich with umgesetzt := none } }
    let anhang2Zugangsgesperrt : HvdBereitstellungsFall :=
      { basis with
        kategorie := .erdbeobachtungUndUmwelt
        anwendungsbereich :=
          { hvdBasisAnwendungsbereich with zugangAusgeschlossenOderEingeschraenkt := some true } }
    let mitAusnahmeBisHoechstgrenze : HvdBereitstellungsFall :=
      { basis with
        anwendungsbereich := { hvdBasisAnwendungsbereich with stichtag := 20250209 }
        entgeltCent := 500
        ausnahmeArt14Abs5 := some ⟨true, 20240609, 20250209⟩ }
    let mitKuerzererNationalerAusnahme : HvdBereitstellungsFall :=
      { basis with
        anwendungsbereich := { hvdBasisAnwendungsbereich with stichtag := 20250115 }
        entgeltCent := 500
        ausnahmeArt14Abs5 := some ⟨true, 20240609, 20241231⟩ }
    let bibZulaessig : HvdBereitstellungsFall :=
      { basis with
        anwendungsbereich :=
          { hvdBasisAnwendungsbereich with
            stichtag := 20260101
            inhaber := .bibliothekMuseumArchiv }
        entgeltCent := 109000 }
    let bib10MioUeberhoeht : HvdBereitstellungsFall :=
      { bibZulaessig with entgeltCent := 1000000000 }
    let bib10MioArt6Fall : EntgeltFallArt6 :=
      ⟨.bibliothekMuseumArchivArt6Abs2b, 1000000000, kosten1000Eur, 400, none, none, some true⟩
    let nwpNurApi : HvdBereitstellungsFall :=
      { basis with kategorie := .meteorologie, massenDownloadImAnhangVorgesehen := false,
                   massenDownloadBereitgestellt := false }
    let oeffUnt : HvdBereitstellungsFall :=
      { basis with
        anwendungsbereich :=
          { hvdBasisAnwendungsbereich with
            inhaber := .oeffentlichesUnternehmen (some .sektorenRL2014_25)
            imRahmenDienstleistungAllgemeinesInteresse := some true
            unmittelbarWettbewerbArt34 := some false } }
    -- 8-Monats-Kompression (24 Monate ab Inkrafttreten minus 16 Monate Vorlauf)
    art14Abs5EffektiveMonateAbGeltung = 8 ∧
    -- Beidseitiger Geltungsbeginn `20240608` / `20240609`
    hvdDvoZeitlichAnwendbar 20240608 = false ∧
    hvdDvoZeitlichAnwendbar 20240609 = true ∧
    vonHvdDvoErfasst .funktionsgebundenFuerAlle
      { basis with anwendungsbereich := { hvdBasisAnwendungsbereich with stichtag := 20240608 } } = .nein ∧
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten basis = .ja ∧
    -- Unmittelbare HVD-Publikationspflicht (OD-1): unabhängig von bloßem Zugangsantrag und `umgesetzt := none`!
    vonHvdDvoErfasst .funktionsgebundenFuerAlle umweltHvdBlossZugang = .ja ∧
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten umweltHvdBlossZugang = .ja ∧
    vonHvdDvoErfasst .funktionsgebundenFuerAlle umweltHvdUmgesetztNone = .ja ∧
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten umweltHvdUmgesetztNone = .ja ∧
    -- Gegenbeispiel: Gelisteter Anhang-Nr.-2.1-Datensatz mit gesetzlichem Zugangsausschluss → RL = .nein & HVD = .nein
    dokumentImAnwendungsbereichArt1 .funktionsgebundenFuerAlle anhang2Zugangsgesperrt.anwendungsbereich = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle anhang2Zugangsgesperrt.anwendungsbereich = .nein ∧
    vonHvdDvoErfasst .funktionsgebundenFuerAlle anhang2Zugangsgesperrt = .nein ∧
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten anhang2Zugangsgesperrt = .nein ∧
    -- Beidseitiges Ende einer konkret bis zur EU-Höchstgrenze (`20250209`) gewährten Ausnahme nach Art. 14 Abs. 5
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten mitAusnahmeBisHoechstgrenze = .ja ∧
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten
      { mitAusnahmeBisHoechstgrenze with
        anwendungsbereich := { hvdBasisAnwendungsbereich with stichtag := 20250210 } } = .nein ∧
    -- Konkrete kürzere nationale Befreiung bis `20241231`: am `20250115` bereits abgelaufen (`.nein`),
    -- obwohl die unionsrechtliche Höchstgrenze (`20250209`) noch nicht erreicht wäre!
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten mitKuerzererNationalerAusnahme = .nein ∧
    -- Art. 14 Abs. 4 + Art. 6 Abs. 5: Bibliothek innerhalb der Kostengrenze (109.000 Cent bei 100.000 Cent Kosten) = .ja,
    -- aber bei 10 Mio. EUR Entgelt (1.000.000.000 Cent) liefern Art. 6 Abs. 5 UND HVD-Gesamtprüfung konsistent .nein!
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten bibZulaessig = .ja ∧
    entgeltZulaessigArt6 .bezugGesamtkosten bib10MioArt6Fall = .nein ∧
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten bib10MioUeberhoeht = .nein ∧
    -- NWP-Modelldaten (Anhang Nr. 3.2 a): nur API erforderlich, kein Massen-Download nötig
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten nwpNurApi = .ja ∧
    -- Restriktive Lizenz unzulässig (Art. 4 Abs. 3 DVO 2023/138)
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten
      { basis with lizenz := .restriktivereLizenz } = .nein ∧
    -- Art. 1 Abs. 1 & ErwG 7 DVO 2023/138: Öffentliche Unternehmen nicht von der DVO erfasst
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle oeffUnt.anwendungsbereich = .ja ∧
    vonHvdDvoErfasst .funktionsgebundenFuerAlle oeffUnt = .nein ∧
    hvdBereitstellungKonform .funktionsgebundenFuerAlle .bezugGesamtkosten oeffUnt = .nein := by
  decide

end EuLawLean.OpenData
