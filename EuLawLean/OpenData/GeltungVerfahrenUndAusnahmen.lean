import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Open-Data- und PSI-Richtlinie: Anwendungsbereich, Ausnahmen, Grundsatz und Antragsverfahren (Art. 1–4, 17–21 RL (EU) 2019/1024)

Rechtsakt: Richtlinie (EU) 2019/1024 des Europäischen Parlaments und des Rates vom 20. Juni 2019
über offene Daten und die Weiterverwendung von Informationen des öffentlichen Sektors (Neufassung),
Amtsblatt der Europäischen Union Nr. L 172 vom 26. 6. 2019, S. 56–83 (CELEX `32019L1024`).

CELLAR-, Fassungs- und Rechtsprechungsprüfung (Stand Dezember 2026):
* **Fassung:** `32019L1024` ist die einzige und maßgebliche deutsche Fassung (24 Amtssprachen
  einschließlich `DEU`, `ENG`, `FRA`; keine konsolidierte Fassung, keine Berichtigungen, keine
  in Kraft getretenen Änderungsrechtsakte).
* **Prüftermin (anhängige Kommissionsvorschläge):**
  - `COM(2025) 837` (`52025PC0837`) vom 19. 11. 2025 (Digital-Omnibus-Verordnung): schlägt u. a.
    die Aufhebung der RL (EU) 2019/1024 und der VO (EU) 2022/868 (DGA) unter Integration in die
    geänderte VO (EU) 2023/2854 (Data Act) vor.
  - `COM(2026) 1166` (`52026PC1166`) vom 2. 12. 2026 (Verordnung zur Stärkung des Europäischen
    Forschungsraums): schlägt Änderungen an der RL (EU) 2019/1024 vor.
* **Verweisungsstatus Art. 1 Abs. 2 Buchst. e:** Die dort in Bezug genommene Richtlinie 2008/114/EG
  wurde mit Wirkung vom 18. 10. 2024 durch Art. 27 der Richtlinie (EU) 2022/2557 (CER-Richtlinie)
  aufgehoben; deren allgemeine Umleitung („Bezugnahmen auf die aufgehobene Richtlinie gelten als
  Bezugnahmen auf die vorliegende Richtlinie“) findet in Art. 2 RL (EU) 2022/2557 jedoch keinen
  Buchstaben d und keine Begriffsbestimmung für „vertrauliche Informationen über den Schutz
  kritischer Infrastrukturen“.
* **Sprachvergleich DE vs. EN/FR zu Art. 1 Abs. 2 Buchst. i:** Die deutsche Fassung bindet die
  Funktionsbeschränkung („und der Wahrnehmung eines öffentlichen Sendeauftrags dienen“) grammatisch
  an beide genannten Gruppen (öffentlich-rechtliche Rundfunkanstalten sowie andere Stellen),
  während die englische Fassung (Komma vor „and by other bodies or their subsidiaries for the
  fulfilment of a public service broadcasting remit“) und die französische Fassung eine
  zweifache Auslegung zulassen (`LesartRundfunkSendeauftrag`).
* **EuGH-Rechtsprechung:**
  - EuGH, Urt. v. 21. 11. 2024, Rs. C-336/23, *HP – Hrvatska pošta*, ECLI:EU:C:2024:979: Ein bloßer
    Antrag auf Zugang zu Dokumenten im Besitz einer öffentlichen Stelle fällt nicht in den
    Anwendungsbereich der RL (EU) 2019/1024 (Art. 1 Abs. 3, Art. 2 Nr. 11).
  - EuGH, Urt. v. 18. 6. 2026, Rs. C-575/24, *Vodovody a kanalizace Přerov*, ECLI:EU:C:2026:499:
    Art. 2 Nr. 3 erfasst auch Unternehmen, auf die mehrere öffentliche Stellen gemeinsam einen
    beherrschenden Einfluss ausüben können, ohne Prüfung eines einvernehmlichen Handelns oder
    gemeinsamer Interessen.
  - EuGH, Urt. v. 22. 5. 2025, Rs. C-213/23 (NL), C-215/23 (BE), C-237/23 (BG), C-238/23 (LV),
    ECLI:EU:C:2025:370/371/373/374: Vertragsverletzungen wegen verspäteter Umsetzung nach dem
    17. 7. 2021.
  - EuGH (Große Kammer), Urt. v. 22. 6. 2021, Rs. C-439/19, *Latvijas Republikas Saeima*,
    ECLI:EU:C:2021:504 (Vorrang der DSGVO vor Weiterverwendung von Verkehrsstrafpunkten);
    EuGH, Urt. v. 12. 7. 2012, Rs. C-138/11, *Compass-Datenbank*, ECLI:EU:C:2012:449 (Hintergrund
    für Art. 1 Abs. 6); anhängig Rs. C-188/26, *Vereniging voor Zakelijke B2B Informatie*
    (Vorlage vom 9. 3. 2026 zu Art. 1 Abs. 6 und Art. 2 Nr. 11 Buchst. a).

Richtliniencharakter (Art. 17, 19, 20, 21):
Die RL (EU) 2019/1024 ist am 16. Juli 2019 in Kraft getreten (`20190716`, 20. Tag nach
Veröffentlichung am 26. Juni 2019, Art. 20) und bis zum 17. Juli 2021 umzusetzen (`20210717`,
Art. 17 Abs. 1); zum 17. Juli 2021 wurde die Vorgängerrichtlinie 2003/98/EG aufgehoben (Art. 19).
Sie enthält Mindestvorschriften (Art. 1 Abs. 1, ErwG 18–20). Der nationale Umsetzungsstand wird
explizit über `umgesetzt : Option Bool` geführt; ab dem 17. Juli 2021 liefert `umgesetzt = some false`
wegen möglicher vertikaler Direktwirkung hinreichend genauer, unbedingter Bestimmungen gegenüber
staatlichen Stellen (EuGH Rs. 148/78 *Ratti*; Rs. 8/81 *Becker*) ehrlich `Ergebnis.offen`.

Modelliert:
* **Art. 17, 19, 20:** Stichtage (`20190716`, `20210717`), zeitlicher Richtlinienrahmen und
  Aufhebung der RL 2003/98/EG zum 17. 7. 2021.
* **Art. 1 Abs. 1–4, 6 & Art. 2 Nr. 1–3, 6, 9, 11:** Sachlicher und persönlicher Anwendungsbereich
  für öffentliche Stellen (Abs. 1 Buchst. a), öffentliche Unternehmen in den vier regulierten
  Sektoren (Abs. 1 Buchst. b Ziff. i–iv; Vermutung beherrschenden Einflusses nach Art. 2 Nr. 3
  einschl. gemeinsamen Haltens nach EuGH Rs. C-575/24) sowie Forschungsdaten nach Art. 10 (Abs. 1
  Buchst. c); sämtliche Bereichsausnahmen Art. 1 Abs. 2 Buchst. a–l; Abgrenzung zum bloßen
  Zugangsrecht (Art. 1 Abs. 3, EuGH Rs. C-336/23) und Behördenaustausch (Art. 2 Nr. 11);
  Datenschutzvorbehalt (Art. 1 Abs. 2 Buchst. h, Abs. 4); Verbot der Berufung öffentlicher Stellen
  auf das Datenbankherstellerrecht nach Art. 7 Abs. 1 RL 96/9/EG (Art. 1 Abs. 6).
* **Art. 3 Abs. 1–2:** Allgemeiner Weiterverwendungsgrundsatz — zwingende Weiterverwendbarkeit
  (Abs. 1) vs. bedingte Geltung der Kapitel III und IV erst *falls erlaubt* bei Bibliotheken
  (einschl. Hochschulbibliotheken), Museen und Archiven mit eigenen Rechten des geistigen
  Eigentums sowie bei öffentlichen Unternehmen (Abs. 2).
* **Art. 4 Abs. 1–6:** Bearbeitungsfristen (Vorrang nationaler/sektoraler Zugangsfristen nach
  Abs. 1; subsidiäre Auffangfrist von **20 Arbeitstagen**, Verlängerung um **weitere 20
  Arbeitstage** bei umfangreichen *oder* komplexen Anträgen sowie Benachrichtigung mit Gründen
  **so bald wie möglich** *und* binnen der Höchstfrist von **3 Wochen** nach Abs. 2),
  Ablehnungsbegründung und Rechteinhaber- oder Lizenzgeberverweis bei Art. 1 Abs. 2 Buchst. c
  nebst Ausnahme für Bibliotheken/Museen/Archive (Abs. 3 Satz 3), Rechtsbehelfshinweis und bindende
  unabhängige Überprüfungsinstanz (Abs. 4) sowie vollständige Bereichsausnahme des Art. 4 für
  öffentliche Unternehmen, Bildungs-, Forschungs- und Forschungsförderungseinrichtungen
  (Abs. 6 Buchst. a–b).

Lesarten:
* `LesartRundfunkSendeauftrag` zu Art. 1 Abs. 2 Buchst. i (DE vs. EN/FR):
  - `.funktionsgebundenFuerAlle`: Auch Dokumente öffentlich-rechtlicher Rundfunkanstalten sind nur
    ausgenommen, soweit sie der Wahrnehmung eines öffentlichen Sendeauftrags dienen (DE-Wortlaut).
  - `.institutionellFuerRundfunkanstalten`: Dokumente öffentlich-rechtlicher Rundfunkanstalten und
    ihrer Zweigstellen sind pauschal ausgenommen; die Funktionsbindung gilt nur für „andere Stellen“
    (mögliche EN- oder FR-Lesart).
* `LesartFristverlaengerungMitteilung` zu Art. 4 Abs. 2 Satz 2–3:
  - `.strengeFristbindung`: Ohne rechtzeitige begründete Mitteilung (so bald wie möglich und binnen
    der Höchstfrist von 3 Wochen = 21 Kalendertage) greift die Verlängerung auf 40 Arbeitstage
    nicht; maßgeblich bleibt die 20-Arbeitstage-Frist.
  - `.blosserVerfahrensfehler`: Bei materiell umfangreichem oder komplexem Antrag bleibt die
    40-Arbeitstage-Frist eröffnet; die verspätete/fehlende Mitteilung nach Satz 3 begründet
    lediglich einen eigenständigen Verfahrensfehler.

Nicht modelliert:
* Tagesgenaue Kalender- und Feiertagsberechnung nach VO (EWG, Euratom) Nr. 1182/71 (Fristen werden
  exakt in ganzen Arbeitstagen bzw. Kalendertagen ab Antragseingang modelliert; „so bald wie
  möglich“ wird sowohl für die Bearbeitung nach Art. 4 Abs. 2 Satz 1 als auch für die
  Verlängerungsmitteilung nach Art. 4 Abs. 2 Satz 3 als expliziter `Option Bool`-Parameter geführt).
* Über die Mindestanforderungen hinausgehendes nationales Recht (ErwG 18–20, z. B. Einbeziehung
  von Computerprogrammen nach ErwG 30 oder wettbewerbsausgesetzten öffentlichen Unternehmen nach
  ErwG 19) sowie die Vorgängerrichtlinie 2003/98/EG vor dem 17. 7. 2021.
* Einzelheiten der völkerrechtlichen Urheberrechtsübereinkommen (Berner Übereinkunft, TRIPS, WCT
  nach Art. 1 Abs. 5) sowie der Kommissionsbewertung ab dem 17. 7. 2025 (Art. 18).
* Unbestimmte Rechtsbegriffe (z. B. „öffentlicher Auftrag“, „Dienstleistung von allgemeinem
  Interesse“, „umfangreich oder komplex“, „unmittelbar dem Wettbewerb ausgesetzt“) werden ohne
  versteckte Defaults als `Option Bool` geführt und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.OpenData

open EuLawLean

/-- Richtlinie (EU) 2019/1024 (Open-Data- und PSI-Richtlinie). -/
def openDataRL : Rechtsakt where
  celex := "32019L1024"
  kurz := "Open-Data-RL"
  titel := "Richtlinie (EU) 2019/1024 über offene Daten und die Weiterverwendung von Informationen \
    des öffentlichen Sektors (Neufassung)"
  fassung := "Amtsblatt-Erstfassung ABl. L 172 vom 26. 6. 2019, S. 56 (einzige deutsche Fassung; \
    keine konsolidierte Fassung, keine Berichtigungen; Prüftermin: COM(2025) 837 / 52025PC0837 \
    und COM(2026) 1166 / 52026PC1166)"

/-- Kalenderstichtag als Ganzzahl im Format `YYYYMMDD` (z. B. `20210717` für den 17. Juli 2021). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Kleene-Logik für `Ergebnis` -/

/-- Dreiwertige Konjunktion: `.nein` dominiert, `.ja` nur wenn beide `.ja`, sonst `.offen`. -/
def undErgebnis (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion: `.ja` dominiert, `.nein` nur wenn beide `.nein`, sonst `.offen`. -/
def oderErgebnis (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation: vertauscht `.ja` und `.nein`, bewahrt `.offen`. -/
def nichtErgebnis : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert `Option Bool` ohne versteckte Standardannahme in `Ergebnis`. -/
def optionZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte Konvertierung `Option Bool → Ergebnis`. -/
def optionNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-! ## Wörtliche Zitate (`32019L1024`) -/

def art1_1 : Zitat := zitat "32019L1024" "Art. 1 Abs. 1"
  "(1) Um die Verwendung offener Daten zu fördern und Anreize für die Innovation bei Produkten und \
  Dienstleistungen zu vermitteln, enthält diese Richtlinie Mindestvorschriften für die \
  Weiterverwendung und die praktischen Modalitäten zur Erleichterung der Weiterverwendung von a) \
  vorhandenen Dokumenten im Besitz öffentlicher Stellen der Mitgliedstaaten; b) vorhandenen \
  Dokumenten im Besitz öffentlicher Unternehmen, die i) in den in der Richtlinie 2014/25/EU \
  festgelegten Bereichen tätig sind; ii) als Betreiber eines öffentlichen Dienstes gemäß Artikel 2 \
  der Verordnung (EG) Nr. 1370/2007 tätig sind; iii) als Luftfahrtunternehmen gemeinwirtschaftliche \
  Verpflichtungen gemäß Artikel 16 der Verordnung (EG) Nr. 1008/2008 erfüllen; oder iv) als \
  Gemeinschaftsreeder Verpflichtungen des öffentlichen Dienstes gemäß Artikel 4 der Verordnung \
  (EWG) Nr. 3577/92 erfüllen; c) Forschungsdaten gemäß den in Artikel 10 festgelegten Bedingungen."

def art1_2_a_b : Zitat := zitat "32019L1024" "Art. 1 Abs. 2 Buchst. a–b"
  "(2) Diese Richtlinie gilt nicht für a) Dokumente, deren Bereitstellung nicht unter den gesetzlich \
  oder durch andere verbindliche Rechtsvorschriften des Mitgliedstaats festgelegten öffentlichen \
  Auftrag der betreffenden öffentlichen Stellen fällt oder, in Ermangelung solcher \
  Rechtsvorschriften, nicht unter den durch allgemeine Verwaltungspraxis in dem betreffenden \
  Mitgliedstaat festgelegten öffentlichen Auftrag fällt, vorausgesetzt, dass der Umfang der \
  öffentlichen Aufträge transparent ist und regelmäßig überprüft wird; b) Dokumente im Besitz \
  öffentlicher Unternehmen, i) die nicht im Rahmen der Erbringung von Dienstleistungen von \
  allgemeinem Interesse im Sinne der gesetzlichen oder sonstigen verbindlichen Vorschriften der \
  Mitgliedstaaten erstellt wurden; ii) die mit unmittelbar dem Wettbewerb ausgesetzten Tätigkeiten \
  zusammenhängen und daher gemäß Artikel 34 der Richtlinie 2014/25/EU nicht den Vorschriften für \
  die Auftragsvergabe unterliegen;"

def art1_2_c_d : Zitat := zitat "32019L1024" "Art. 1 Abs. 2 Buchst. c–d"
  "c) Dokumente, die geistiges Eigentum Dritter betreffen; d) Dokumente, wie zum Beispiel sensible \
  Daten, die nach den Zugangsregelungen der Mitgliedstaaten nicht zugänglich sind, einschließlich \
  aus Gründen i) des Schutzes der nationalen Sicherheit (d. h. Staatssicherheit), der Verteidigung \
  oder der öffentlichen Sicherheit; ii) der statistischen Geheimhaltung; iii) des \
  Geschäftsgeheimnisses (einschließlich Betriebsgeheimnissen, Berufsgeheimnissen, \
  Unternehmensgeheimnissen);"

def art1_2_e_g : Zitat := zitat "32019L1024" "Art. 1 Abs. 2 Buchst. e–g"
  "e) Dokumente, die aufgrund ihrer Eigenschaft als vertrauliche Informationen über den Schutz \
  kritischer Infrastrukturen im Sinne des Artikels 2 Buchstabe d der Richtlinie 2008/114/EG nicht \
  oder nur eingeschränkt zugänglich sind; f) Dokumente, zu denen der Zugang durch die \
  Zugangsregelungen der Mitgliedstaaten eingeschränkt ist, einschließlich der Fälle, in denen Bürger \
  oder juristische Personen ein besonderes Interesse nachzuweisen haben, um Zugang zu den \
  Dokumenten zu erhalten; g) Logos, Wappen und Insignien;"

def art1_2_h_l : Zitat := zitat "32019L1024" "Art. 1 Abs. 2 Buchst. h–l"
  "h) Dokumente, die nach den Zugangsregelungen der Mitgliedstaaten aus Gründen des Schutzes \
  personenbezogener Daten nicht oder nur eingeschränkt zugänglich sind, und Teile von Dokumenten, \
  die nach diesen Regelungen zugänglich sind, wenn sie personenbezogene Daten enthalten, deren \
  Weiterverwendung gesetzlich nicht mit dem Recht über den Schutz natürlicher Personen in Bezug auf \
  die Verarbeitung personenbezogener Daten vereinbar ist oder gesetzlich als Beeinträchtigung des \
  Schutzes der Privatsphäre und der Integrität der betroffenen Personen definiert ist, insbesondere \
  im Einklang mit dem Unionsrecht oder dem nationalen Recht im Hinblick auf den Schutz \
  personenbezogener Daten; i) Dokumente, die im Besitz öffentlich-rechtlicher Rundfunkanstalten und \
  ihrer Zweigstellen oder anderer Stellen und deren Zweigstellen sind und der Wahrnehmung eines \
  öffentlichen Sendeauftrags dienen; j) Dokumente im Besitz anderer kultureller Einrichtungen als \
  Bibliotheken (einschließlich Hochschulbibliotheken), Museen und Archiven; k) Dokumente im Besitz \
  von Bildungseinrichtungen der Sekundarstufe und darunter und — bei allen sonstigen \
  Bildungseinrichtungen — andere als die in Absatz 1 Buchstabe c genannten Dokumente; l) andere als \
  die in Absatz 1 Buchstabe c genannten Dokumente im Besitz von Forschungseinrichtungen und \
  Forschungsförderungseinrichtungen, einschließlich Einrichtungen, die zum Zweck des Transfers von \
  Forschungsergebnissen gegründet wurden."

def art1_3_4 : Zitat := zitat "32019L1024" "Art. 1 Abs. 3–4"
  "(3) Diese Richtlinie stützt sich auf die Zugangsregelungen der Union und der Mitgliedstaaten und \
  lässt diese Regelungen unberührt. (4) Diese Richtlinie gilt unbeschadet des Unionsrechts und des \
  nationalen Rechts über den Schutz personenbezogener Daten, insbesondere der Verordnung (EU) \
  2016/679 und der Richtlinie 2002/58/EG sowie dem entsprechenden nationalen Recht."

def art1_6 : Zitat := zitat "32019L1024" "Art. 1 Abs. 6"
  "(6) Das Recht der Hersteller von Datenbanken gemäß Artikel 7 Absatz 1 der Richtlinie 96/9/EG \
  nehmen öffentliche Stellen nicht in Anspruch, um dadurch die Weiterverwendung von Dokumenten zu \
  verhindern oder diese Weiterverwendung über die in dieser Richtlinie festgelegten Beschränkungen \
  hinaus einzuschränken."

def art2_3 : Zitat := zitat "32019L1024" "Art. 2 Nr. 3"
  "„öffentliches Unternehmen“ ein in den in Artikel 1 Absatz 1 Buchstabe b genannten Bereichen \
  tätiges Unternehmen, auf das öffentliche Stellen aufgrund der Eigentumsverhältnisse, der \
  finanziellen Beteiligung oder der für das Unternehmen geltenden Bestimmungen unmittelbar oder \
  mittelbar einen beherrschenden Einfluss ausüben können. Von einem beherrschenden Einfluss der \
  öffentlichen Stellen ist in jedem der folgenden Fälle auszugehen, in denen diese Stellen \
  unmittelbar oder mittelbar a) die Mehrheit des gezeichneten Kapitals des Unternehmens halten; \
  b) über die Mehrheit der mit den Anteilen am Unternehmen verbundenen Stimmrechte verfügen; \
  c) mehr als die Hälfte der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans des \
  Unternehmens ernennen können;"

def art2_11 : Zitat := zitat "32019L1024" "Art. 2 Nr. 11"
  "„Weiterverwendung“ die Nutzung — durch natürliche oder juristische Personen — von Dokumenten, \
  die im Besitz a) öffentlicher Stellen sind, für kommerzielle oder nichtkommerzielle Zwecke, die \
  sich von dem ursprünglichen Zweck im Rahmen des öffentlichen Auftrags, für den die Dokumente \
  erstellt wurden, unterscheiden, abgesehen vom Austausch von Dokumenten zwischen öffentlichen \
  Stellen ausschließlich im Rahmen der Erfüllung ihres öffentlichen Auftrags; oder b) öffentlicher \
  Unternehmen sind, für kommerzielle oder nichtkommerzielle Zwecke, die sich von dem ursprünglichen \
  Zweck der Erbringung von Dienstleistungen von allgemeinem Interesse, für den die Dokumente \
  erstellt wurden, unterscheiden, abgesehen vom Austausch von Dokumenten zwischen öffentlichen \
  Unternehmen und öffentlichen Stellen ausschließlich im Rahmen der Erfüllung des öffentlichen \
  Auftrags öffentlicher Stellen;"

def art3_1_2 : Zitat := zitat "32019L1024" "Art. 3 Abs. 1–2"
  "(1) Vorbehaltlich Absatz 2 dieses Artikels stellen die Mitgliedstaaten sicher, dass die \
  Dokumente, auf die diese Richtlinie gemäß Artikel 1 anwendbar ist, gemäß Kapitel III und IV für \
  kommerzielle und nichtkommerzielle Zwecke weiterverwendet werden können. (2) Für Dokumente, an \
  denen Bibliotheken (einschließlich Hochschulbibliotheken), Museen und Archiven Rechte des \
  geistigen Eigentums innehaben, und für Dokumente im Besitz öffentlicher Unternehmen stellen die \
  Mitgliedstaaten sicher, dass diese Dokumente, falls deren Weiterverwendung erlaubt wird, gemäß \
  Kapitel III und IV für kommerzielle und nichtkommerzielle Zwecke weiterverwendet werden können."

def art4_1_2 : Zitat := zitat "32019L1024" "Art. 4 Abs. 1–2"
  "(1) Für die Bearbeitung von Anträgen auf Weiterverwendung und die Bereitstellung der Dokumente \
  zur Weiterverwendung an den Antragsteller oder — falls eine Lizenz erforderlich ist — für die \
  Unterbreitung eines endgültigen Lizenzangebots an den Antragsteller halten die öffentlichen \
  Stellen eine angemessene Frist ein, die der Frist für die Bearbeitung von Anträgen auf Zugang zu \
  Dokumenten entspricht, und bedienen sich dabei, soweit möglich und sinnvoll, elektronischer \
  Mittel. (2) Wurden keine Fristen oder sonstige Regelungen für die rechtzeitige Bereitstellung der \
  Dokumente festgelegt, so müssen die öffentlichen Stellen so bald wie möglich, in jedem Fall \
  innerhalb von 20 Arbeitstagen nach Eingang des Antrags den Antrag bearbeiten und dem \
  Antragsteller die Dokumente zur Weiterverwendung bereitstellen oder — falls eine Lizenz \
  erforderlich ist — ihm ein endgültiges Lizenzangebot unterbreiten. Diese Frist kann bei \
  umfangreichen oder komplexen Anträgen um weitere 20 Arbeitstage verlängert werden. In diesen \
  Fällen wird der Antragsteller so bald wie möglich, in jedem Fall jedoch innerhalb von drei Wochen \
  nach dem ursprünglichen Antrag unter Angabe der Gründe davon unterrichtet, dass für die \
  Bearbeitung des Antrags mehr Zeit benötigt wird."

def art4_3_4 : Zitat := zitat "32019L1024" "Art. 4 Abs. 3–4"
  "(3) Im Fall eines ablehnenden Bescheids teilt die öffentliche Stelle dem Antragsteller die Gründe \
  für die Ablehnung mit und stützt sich dabei auf die einschlägigen Bestimmungen der \
  Zugangsregelung des betreffenden Mitgliedstaats oder auf die Bestimmungen, die zur Umsetzung \
  dieser Richtlinie, insbesondere gemäß Artikel 1 Absatz 2 Buchstaben a bis h oder Artikel 3, \
  erlassen wurden. Wird ein ablehnender Bescheid auf Artikel 1 Absatz 2 Buchstabe c gestützt, so \
  verweist die öffentliche Stelle auf die natürliche oder juristische Person, die Inhaber der Rechte \
  ist, soweit diese bekannt ist, oder ersatzweise auf den Lizenzgeber, von dem die öffentliche \
  Stelle das betreffende Material erhalten hat. Bibliotheken (einschließlich Hochschulbibliotheken), \
  Museen und Archive sind nicht zu diesem Verweis verpflichtet. (4) Eine Entscheidung über die \
  Weiterverwendung enthält einen Hinweis auf die Rechtsbehelfe, die dem Antragsteller zur Verfügung \
  stehen, um gegen die Entscheidung vorzugehen. Zu den Rechtsbehelfen gehört die Möglichkeit der \
  Überprüfung durch eine unabhängige Überprüfungsinstanz mit den entsprechenden Fachkenntnissen, \
  wie zum Beispiel die nationale Wettbewerbsbehörde, die für den Zugang zu Dokumenten zuständige \
  Behörde, die gemäß der Verordnung (EU) 2016/679 errichtete Aufsichtsbehörde oder ein nationales \
  Gericht, deren Entscheidungen für die betreffende öffentliche Stelle bindend sind."

def art4_6 : Zitat := zitat "32019L1024" "Art. 4 Abs. 6"
  "(6) Die folgenden Einrichtungen müssen dem vorliegenden Artikel nicht entsprechen: a) öffentliche \
  Unternehmen; b) Bildungseinrichtungen, Forschungseinrichtungen und \
  Forschungsförderungseinrichtungen."

def art17_1 : Zitat := zitat "32019L1024" "Art. 17 Abs. 1"
  "(1) Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich \
  sind, um dieser Richtlinie bis zum 17. Juli 2021 nachzukommen."

def art19_aufhebung : Zitat := zitat "32019L1024" "Art. 19"
  "Die Richtlinie 2003/98/EG in der Fassung der in Anhang II Teil A aufgeführten Richtlinie wird \
  unbeschadet der Verpflichtungen der Mitgliedstaaten hinsichtlich der in Anhang II Teil B \
  genannten Fristen für die Umsetzung der dort genannten Richtlinien in nationales Recht und der \
  Zeitpunkte der Anwendung der Richtlinien in Anhang II Teil B mit Wirkung vom 17. Juli 2021 \
  aufgehoben."

def art20_inkrafttreten : Zitat := zitat "32019L1024" "Art. 20"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

/-! ## Stichtage und zeitlicher Richtlinienrahmen (Art. 17, 19, 20) -/

/-- Inkrafttreten der RL (EU) 2019/1024 (20. Tag nach Veröffentlichung am 26. 6. 2019, Art. 20):
    16. Juli 2019 (zugleich Stichtag in Art. 12 Abs. 2 und Abs. 5 UAbs. 2 sowie Art. 15 Abs. 2). -/
def inkrafttretenOpenDataRL : DatumZahl := 20190716

/-- Ablauf der Umsetzungsfrist (Art. 17 Abs. 1) und Aufhebung der Vorgänger-RL 2003/98/EG
    (Art. 19): 17. Juli 2021. -/
def umsetzungsfristOpenDataRL : DatumZahl := 20210717

/-- Frühester Bewertungszeitpunkt der Kommission gemäß Art. 18 Abs. 1: 17. Juli 2025. -/
def bewertungKommissionAb : DatumZahl := 20250717

/-- Art. 19: Ist die Vorgängerrichtlinie 2003/98/EG am angegebenen `stichtag` aufgehoben? -/
def rl2003_98Aufgehoben (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ umsetzungsfristOpenDataRL)

/-- Zeitlicher Richtlinienrahmen der RL (EU) 2019/1024 (Art. 17, 20):
    * Vor dem Inkrafttreten (`< 20190716`): noch nicht anwendbar (`.nein`).
    * Zwischen Inkrafttreten und Ablauf der Umsetzungsfrist (`20190716 ≤ stichtag < 20210717`):
      nur bei vorzeitiger nationaler Umsetzung (`.ja`), ohne Umsetzung `.nein`, bei `none` `.offen`.
    * Ab dem 17. Juli 2021 (`≥ 20210717`): bei Umsetzung `.ja`; bei fehlender oder unbekannter
      Umsetzung wegen möglicher vertikaler Direktwirkung gegenüber staatlichen Stellen (EuGH
      Rs. 148/78 *Ratti*; Rs. 8/81 *Becker*) ehrlich `.offen`. -/
def richtlinienRahmenAnwendbar (stichtag : DatumZahl) (umgesetzt : Option Bool) : Ergebnis :=
  if stichtag < inkrafttretenOpenDataRL then
    .nein
  else if stichtag < umsetzungsfristOpenDataRL then
    optionZuErgebnis umgesetzt
  else
    match umgesetzt with
    | some true => .ja
    | _ => .offen

/-! ## Akteure, Sektoren und beherrschender Einfluss (Art. 1 Abs. 1, Art. 2 Nr. 1–3) -/

/-- Die vier regulierten Tätigkeitsbereiche für öffentliche Unternehmen nach Art. 1 Abs. 1
    Buchst. b Ziff. i–iv. -/
inductive SektorOeffentlichesUnternehmen where
  /-- Art. 1 Abs. 1 Buchst. b Ziff. i: Sektoren der RL 2014/25/EU (Wasser, Energie, Verkehr,
      Postdienste). -/
  | sektorenRL2014_25
  /-- Art. 1 Abs. 1 Buchst. b Ziff. ii: Betreiber eines öffentlichen Dienstes nach Art. 2
      VO (EG) Nr. 1370/2007 (Schiene/Straße). -/
  | oeffentlicherVerkehrVO1370_2007
  /-- Art. 1 Abs. 1 Buchst. b Ziff. iii: Luftfahrtunternehmen mit gemeinwirtschaftlichen
      Verpflichtungen nach Art. 16 VO (EG) Nr. 1008/2008. -/
  | luftfahrtVO1008_2008
  /-- Art. 1 Abs. 1 Buchst. b Ziff. iv: Gemeinschaftsreeder mit Verpflichtungen des öffentlichen
      Dienstes nach Art. 4 VO (EWG) Nr. 3577/92 (Seekabotage). -/
  | seekabotageVO3577_92
deriving DecidableEq, Repr

/-- Kriterien für den beherrschenden Einfluss öffentlicher Stellen auf ein Unternehmen gemäß
    Art. 2 Nr. 3 Buchst. a–c i. V. m. EuGH, Urt. v. 18. 6. 2026, Rs. C-575/24,
    *Vodovody a kanalizace Přerov*, ECLI:EU:C:2026:499.
    Nach Rs. C-575/24 genügt es, dass mehrere öffentliche Stellen gemeinsam eine der
    Vermutungsschwellen (a–c) erreichen — ohne dass geprüft werden muss, ob sie einvernehmlich
    handeln oder gemeinsame Interessen verfolgen. -/
structure EinflussProfilArt2Nr3 where
  /-- Tätigkeit in einem der vier Sektoren des Art. 1 Abs. 1 Buchst. b. -/
  sektor : Option SektorOeffentlichesUnternehmen
  /-- Art. 2 Nr. 3 Buchst. a: Eine oder mehrere öffentliche Stellen halten unmittelbar oder
      mittelbar (auch gemeinsam) die Mehrheit des gezeichneten Kapitals (`> 50 %`). -/
  kapitalMehrheitOeffentlich : Bool
  /-- Art. 2 Nr. 3 Buchst. b: Mehrheit der mit den Anteilen verbundenen Stimmrechte (`> 50 %`). -/
  stimmrechtsMehrheitOeffentlich : Bool
  /-- Art. 2 Nr. 3 Buchst. c: Ernennungsbefugnis für mehr als die Hälfte der Mitglieder des
      Verwaltungs-, Leitungs- oder Aufsichtsorgans. -/
  organErnennungsMehrheitOeffentlich : Bool
  /-- Sonstiger unmittelbar oder mittelbar möglicher beherrschender Einfluss (Generalklausel
      Art. 2 Nr. 3 Satz 1), wenn keine der Vermutungen a–c greift. -/
  sonstigerBeherrschenderEinfluss : Option Bool
  /-- EuGH Rs. C-575/24: Ob die gemeinsam beteiligten öffentlichen Stellen einvernehmlich handeln,
      ist für die Vermutung nach Art. 2 Nr. 3 rechtlich irrelevant (explizit für Invarianzsatz). -/
  einvernehmlichesHandeln : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 3: Ist das Unternehmen ein „öffentliches Unternehmen“ im Sinne der RL (EU) 2019/1024?
    Die Vermutung bei Vorliegen von Buchst. a, b oder c gilt unabhängig von `einvernehmlichesHandeln`
    (EuGH Rs. C-575/24, *Vodovody a kanalizace Přerov*). -/
def istOeffentlichesUnternehmenArt2Nr3 (p : EinflussProfilArt2Nr3) : Ergebnis :=
  match p.sektor with
  | none => .nein
  | some _ =>
    if p.kapitalMehrheitOeffentlich ||
       p.stimmrechtsMehrheitOeffentlich ||
       p.organErnennungsMehrheitOeffentlich then
      .ja
    else
      optionZuErgebnis p.sonstigerBeherrschenderEinfluss

/-- Einordnung des Dokumenteninhabers für Anwendungsbereich (Art. 1), Grundsatz (Art. 3) und
    Verfahren (Art. 4).
    Hinweis zu hybriden Einrichtungen (z. B. Hochschulen mit Hochschulbibliothek oder
    Forschungseinrichtungen mit gesonderten Verwaltungsaufgaben, ErwG 28, Art. 1 Abs. 2 Buchst. j–l):
    Die Einordnung erfolgt funktional nach der jeweiligen Einrichtungseinheit bzw. Aufgabe, in der
    die konkreten Dokumente gehalten werden (z. B. Hochschulbibliotheksbestände als
    `bibliothekMuseumArchiv`, Forschungsdaten einer Hochschule oder Forschungseinheit als
    `sonstigeBildungseinrichtung` bzw. `forschungseinrichtungOderFoerderer`). -/
inductive DokumentenInhaberTyp where
  /-- Reguläre öffentliche Stelle (Art. 2 Nr. 1–2), die keiner Sonderkategorie unterfällt. -/
  | oeffentlicheStelle
  /-- Bibliotheken (einschließlich Hochschulbibliotheken), Museen und Archive (Art. 1 Abs. 2
      Buchst. j, Art. 3 Abs. 2, Art. 4 Abs. 3 Satz 3, Art. 6 Abs. 2 Buchst. b, Art. 14 Abs. 4). -/
  | bibliothekMuseumArchiv
  /-- Andere kulturelle Einrichtungen als Bibliotheken, Museen und Archive (z. B. Orchester, Opern,
      Ballette, Theater; Art. 1 Abs. 2 Buchst. j, ErwG 65 — ausgeschlossen). -/
  | sonstigeKultureinrichtung
  /-- Öffentlich-rechtliche Rundfunkanstalt oder deren Zweigstelle (Art. 1 Abs. 2 Buchst. i). -/
  | oeffentlichRechtlicherRundfunk
  /-- Andere Stelle oder deren Zweigstelle, soweit sie einen öffentlichen Sendeauftrag wahrnimmt
      (Art. 1 Abs. 2 Buchst. i). -/
  | sonstigeStelleSendeauftrag
  /-- Bildungseinrichtung der Sekundarstufe und darunter (Art. 1 Abs. 2 Buchst. k Halbs. 1 —
      vollständig ausgeschlossen). -/
  | bildungSekundarUndDarunter
  /-- Sonstige Bildungseinrichtung oberhalb der Sekundarstufe, z. B. Hochschule (Art. 1 Abs. 2
      Buchst. k Halbs. 2 — nur für Forschungsdaten nach Art. 1 Abs. 1 Buchst. c / Art. 10 erfasst). -/
  | sonstigeBildungseinrichtung
  /-- Forschungseinrichtung oder Forschungsförderungseinrichtung einschl. Technologietransferstellen
      (Art. 1 Abs. 2 Buchst. l — nur für Forschungsdaten nach Art. 1 Abs. 1 Buchst. c / Art. 10). -/
  | forschungseinrichtungOderFoerderer
  /-- Öffentliches Unternehmen in einem der vier regulierten Sektoren des Art. 1 Abs. 1 Buchst. b
      (oder `none`, falls außerhalb dieser Sektoren). -/
  | oeffentlichesUnternehmen (sektor : Option SektorOeffentlichesUnternehmen)
  /-- Privates Unternehmen ohne Eigenschaft als öffentliche Stelle oder öffentliches Unternehmen. -/
  | privatesUnternehmen
deriving DecidableEq, Repr

/-- Auslegungslesart zur Reichweite des Relativsatzes „und der Wahrnehmung eines öffentlichen
    Sendeauftrags dienen“ in Art. 1 Abs. 2 Buchst. i (DE vs. EN/FR):
    * `funktionsgebundenFuerAlle` (DE-Wortlaut): Auch bei öffentlich-rechtlichen Rundfunkanstalten
      greift Buchst. i nur für Dokumente, die der Wahrnehmung eines öffentlichen Sendeauftrags dienen.
    * `institutionellFuerRundfunkanstalten` (mögliche EN- oder FR-Lesart): Dokumente öffentlich-rechtlicher
      Rundfunkanstalten und ihrer Zweigstellen sind pauschal ausgeschlossen; die Funktionsbindung
      bezieht sich nur auf „andere Stellen oder deren Zweigstellen“. -/
inductive LesartRundfunkSendeauftrag where
  | funktionsgebundenFuerAlle
  | institutionellFuerRundfunkanstalten
deriving DecidableEq, Repr

/-! ## Sachlicher Anwendungsbereich und Bereichsausnahmen (Art. 1 Abs. 1–4, 6) -/

/-- Sachverhalt zur Prüfung des Anwendungsbereichs der RL (EU) 2019/1024 nach Art. 1 Abs. 1–4
    und Art. 2 Nr. 6, 9, 11. Alle wertungs- oder tatsachenabhängigen Felder sind explizit ohne
    versteckte Standardwerte geführt. -/
structure AnwendungsbereichFall where
  stichtag : DatumZahl
  umgesetzt : Option Bool
  inhaber : DokumentenInhaberTyp
  /-- Handelt es sich um ein „vorhandenes Dokument“ i. S. d. Art. 2 Nr. 6 (keine bloßen
      Computerprogramme nach ErwG 30)? -/
  vorhandenesDokument : Bool
  /-- Handelt es sich um eine **Weiterverwendung** i. S. d. Art. 2 Nr. 11 (Nutzung zu einem vom
      ursprünglichen Zweck im öffentlichen Auftrag bzw. der Dienstleistung von allgemeinem Interesse
      verschiedenen Zweck) und NICHT lediglich um einen bloßen Zugangsantrag (Art. 1 Abs. 3; EuGH
      Rs. C-336/23, *HP – Hrvatska pošta*)? -/
  istWeiterverwendungNichtBlossZugang : Bool
  /-- Art. 2 Nr. 11 Buchst. a–b: Handelt es sich lediglich um den Austausch zwischen öffentlichen
      Stellen (bzw. zwischen öffentlichem Unternehmen und öffentlicher Stelle) ausschließlich im
      Rahmen der Erfüllung des öffentlichen Auftrags? (`true` = keine Weiterverwendung!). -/
  behoerdenAustauschImAuftrag : Bool
  /-- Art. 1 Abs. 1 Buchst. c i. V. m. Art. 10 Abs. 2: Handelt es sich um öffentlich finanzierte
      Forschungsdaten, die bereits über ein institutionelles oder thematisches Archiv öffentlich
      zugänglich gemacht wurden? -/
  forschungsdatenNachArt10Abs2 : Option Bool
  /-- Art. 1 Abs. 2 Buchst. a (für öffentliche Stellen): Fällt die Bereitstellung unter den
      festgelegten öffentlichen Auftrag? -/
  imOeffentlichenAuftrag : Option Bool
  /-- Art. 1 Abs. 2 Buchst. b Ziff. i (für öffentliche Unternehmen): Im Rahmen der Erbringung von
      Dienstleistungen von allgemeinem Interesse erstellt? -/
  imRahmenDienstleistungAllgemeinesInteresse : Option Bool
  /-- Art. 1 Abs. 2 Buchst. b Ziff. ii (für öffentliche Unternehmen): Zusammenhang mit unmittelbar
      dem Wettbewerb ausgesetzten Tätigkeiten nach Art. 34 RL 2014/25/EU? (`some true` = ausgeschlossen). -/
  unmittelbarWettbewerbArt34 : Option Bool
  /-- Art. 1 Abs. 2 Buchst. c: Halten Dritte Rechte des geistigen Eigentums an dem Dokument? -/
  geistigesEigentumDritter : Option Bool
  /-- Art. 1 Abs. 2 Buchst. d (Ziff. i–iii: nationale/öffentliche Sicherheit, Verteidigung,
      statistische Geheimhaltung, Geschäftsgeheimnisse) oder Buchst. f (eingeschränkter Zugang /
      Nachweis eines besonderen Interesses): Ist der Zugang nach nationalen Zugangsregelungen
      ausgeschlossen oder eingeschränkt? -/
  zugangAusgeschlossenOderEingeschraenkt : Option Bool
  /-- Art. 1 Abs. 2 Buchst. e: Vertrauliche Information über den Schutz kritischer Infrastrukturen
      i. S. d. Art. 2 Buchst. d RL 2008/114/EG (aufgehoben durch RL (EU) 2022/2557)? -/
  kritischeInfrastrukturVertraulich : Option Bool
  /-- Art. 1 Abs. 2 Buchst. g: Logos, Wappen oder Insignien? -/
  istLogoWappenInsignie : Bool
  /-- Art. 1 Abs. 2 Buchst. h & Abs. 4: Aus Gründen des Schutzes personenbezogener Daten nicht/nur
      eingeschränkt zugänglich oder Weiterverwendung mit dem Datenschutzrecht (insb. DSGVO /
      RL 2002/58/EG) unvereinbar? -/
  datenschutzSperreArt1Abs2h : Option Bool
  /-- Art. 1 Abs. 2 Buchst. i: Dient das Dokument der Wahrnehmung eines öffentlichen Sendeauftrags? -/
  dientOeffentlichemSendeauftrag : Option Bool
deriving DecidableEq, Repr

/-- Gemeinsame sachliche Ausschlussgründe nach Art. 1 Abs. 2 Buchst. c–h (unabhängig vom
    Stellentyp). Liefert `.ja`, wenn keiner dieser Ausschlussgründe eingreift, `.nein`, wenn
    mindestens einer eingreift, sonst `.offen`. -/
def keineSachlicheAusnahmeArt1Abs2cBisH (f : AnwendungsbereichFall) : Ergebnis :=
  if f.istLogoWappenInsignie then
    .nein
  else
    undErgebnis (optionNichtZuErgebnis f.geistigesEigentumDritter)
      (undErgebnis (optionNichtZuErgebnis f.zugangAusgeschlossenOderEingeschraenkt)
        (undErgebnis (optionNichtZuErgebnis f.kritischeInfrastrukturVertraulich)
          (optionNichtZuErgebnis f.datenschutzSperreArt1Abs2h)))

/-- Objektiver Dokumenten- und Datensatz-Anwendungsbereich nach Art. 1 Abs. 1–2 RL (EU) 2019/1024:
    Prüft allein anhand von Dokumenteneigenschaft (`vorhandenesDokument`), Akteur/Auftrag
    (Art. 1 Abs. 1, Abs. 2 Buchst. a–b, i–l) und sachlichen Bereichsausnahmen (Art. 1 Abs. 2
    Buchst. c–h), ob ein vorhandenes Dokument bzw. ein Datensatz objektiv in den Anwendungsbereich
    der RL (EU) 2019/1024 fällt — **unabhängig** von der konkreten Antragsart (bloßer Zugang vs.
    Weiterverwendung nach Art. 1 Abs. 3, Art. 2 Nr. 11), vom reinen Behördenaustausch und vom
    nationalen Umsetzungsstatus der Richtlinie (`umgesetzt`).
    Maßgeblich für unmittelbar geltende EU-Verordnungen, die an die objektive Erfassung der
    **Dokumente bzw. Daten** durch die RL (EU) 2019/1024 anknüpfen (Art. 1 Abs. 1, Art. 3 Abs. 1
    DVO (EU) 2023/138; Art. 3 Abs. 1 Buchst. d DGA). -/
def dokumentImAnwendungsbereichArt1 (lesartRundfunk : LesartRundfunkSendeauftrag)
    (f : AnwendungsbereichFall) : Ergebnis :=
  if !f.vorhandenesDokument then
    .nein
  else
    let sachlich := keineSachlicheAusnahmeArt1Abs2cBisH f
    let akteurUndAuftrag : Ergebnis :=
      match f.inhaber with
      | .privatesUnternehmen
      | .sonstigeKultureinrichtung
      | .bildungSekundarUndDarunter => .nein
      | .oeffentlicheStelle | .bibliothekMuseumArchiv =>
        optionZuErgebnis f.imOeffentlichenAuftrag
      | .oeffentlichRechtlicherRundfunk =>
        match lesartRundfunk with
        | .institutionellFuerRundfunkanstalten => .nein
        | .funktionsgebundenFuerAlle =>
          undErgebnis (optionNichtZuErgebnis f.dientOeffentlichemSendeauftrag)
            (optionZuErgebnis f.imOeffentlichenAuftrag)
      | .sonstigeStelleSendeauftrag =>
        undErgebnis (optionNichtZuErgebnis f.dientOeffentlichemSendeauftrag)
          (optionZuErgebnis f.imOeffentlichenAuftrag)
      | .sonstigeBildungseinrichtung | .forschungseinrichtungOderFoerderer =>
        optionZuErgebnis f.forschungsdatenNachArt10Abs2
      | .oeffentlichesUnternehmen none => .nein
      | .oeffentlichesUnternehmen (some _) =>
        undErgebnis (optionZuErgebnis f.imRahmenDienstleistungAllgemeinesInteresse)
          (optionNichtZuErgebnis f.unmittelbarWettbewerbArt34)
    undErgebnis akteurUndAuftrag sachlich

/-- Art. 1 Abs. 1–4 i. V. m. Art. 2 Nr. 11 und Art. 17/20: Fällt der konkrete Sachverhalt
    (einschließlich Antragsart und zeitlichem Richtlinien- und Umsetzungsrahmen) in den
    Anwendungsbereich der RL (EU) 2019/1024?
    * Bloße Zugangsanträge (EuGH Rs. C-336/23, *HP – Hrvatska pošta*) und der reine
      Behördenaustausch im öffentlichen Auftrag liefern `.nein` (während der objektive
      Dokumentenstatus nach `dokumentImAnwendungsbereichArt1` unberührt bleibt).
    * Sonstige Bildungseinrichtungen (Buchst. k Halbs. 2) und Forschungseinrichtungen/Förderer
      (Buchst. l) fallen ausschließlich für Forschungsdaten nach Art. 1 Abs. 1 Buchst. c i. V. m.
      Art. 10 Abs. 2 in den Anwendungsbereich (vorbehaltlich Buchst. c–h).
    * Für öffentlich-rechtliche Rundfunkanstalten entscheidet `lesartRundfunk` über die Reichweite
      von Buchst. i. -/
def imAnwendungsbereichArt1 (lesartRundfunk : LesartRundfunkSendeauftrag)
    (f : AnwendungsbereichFall) : Ergebnis :=
  let rahmen := richtlinienRahmenAnwendbar f.stichtag f.umgesetzt
  if !f.istWeiterverwendungNichtBlossZugang || f.behoerdenAustauschImAuftrag then
    .nein
  else
    undErgebnis rahmen (dokumentImAnwendungsbereichArt1 lesartRundfunk f)

/-- Art. 1 Abs. 6: Dürfen öffentliche Stellen das Schutzrecht sui generis der Hersteller von
    Datenbanken nach Art. 7 Abs. 1 RL 96/9/EG in Anspruch nehmen, um die Weiterverwendung zu
    verhindern oder über die Beschränkungen dieser Richtlinie hinaus einzuschränken?
    * Für öffentliche Stellen (einschließlich Bibliotheken, Museen und Archive): strikt untersagt
      (`.nein` für die Zulässigkeit der Berufung; gesetzgeberische Antwort auf EuGH Rs. C-138/11,
      *Compass-Datenbank*).
    * Für öffentliche Unternehmen und Private richtet sich Art. 1 Abs. 6 dem Wortlaut nach nur an
      „öffentliche Stellen“ (für öffentliche Unternehmen daher `.offen`, für Private nicht erfasst). -/
def datenbankRechtBerufungZulaessigArt1Abs6 (inhaber : DokumentenInhaberTyp)
    (verhindertOderSchraenktWeiterverwendungEin : Bool) : Ergebnis :=
  if !verhindertOderSchraenktWeiterverwendungEin then
    .ja
  else
    match inhaber with
    | .oeffentlicheStelle | .bibliothekMuseumArchiv => .nein
    | .oeffentlichesUnternehmen _ => .offen
    | _ => .ja

/-! ## Allgemeiner Weiterverwendungsgrundsatz (Art. 3 Abs. 1–2) -/

/-- Rechtsfolge nach Art. 3 Abs. 1–2 für die Weiterverwendbarkeit eines vom Anwendungsbereich
    erfassten Dokuments. -/
inductive WeiterverwendungsStatusArt3 where
  /-- Art. 3 Abs. 1: Zwingende Weiterverwendbarkeit für kommerzielle und nichtkommerzielle Zwecke
      gemäß Kapitel III und IV. -/
  | zwingendWeiterverwendbar
  /-- Art. 3 Abs. 2: Keine allgemeine Gestattungspflicht, aber *falls* die Weiterverwendung
      erlaubt wird, gelten Kapitel III und IV zwingend für kommerzielle und nichtkommerzielle
      Zwecke (Bibliotheken/Museen/Archive mit eigenen IP-Rechten sowie öffentliche Unternehmen). -/
  | bedingtBeiErlaubnisNachKapitelIIIUndIV
  /-- Weiterverwendung nach Art. 3 nicht eröffnet (außerhalb des Anwendungsbereichs oder bei
      Art. 3 Abs. 2 nicht erlaubt). -/
  | keinePflichtNachArt3
  /-- Im Modell offen (z. B. Anwendungsbereich, IP-Inhaberschaft oder Gestattung ungeklärt). -/
  | offen
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1–2: Bestimmt den Weiterverwendungsstatus eines Dokuments.
    * `bibliothekHaeltEigeneIpRechte`: nur bei `.bibliothekMuseumArchiv` relevant — hält die
      Einrichtung eigene Urheber- oder verwandte Rechte am Dokument, greift Art. 3 Abs. 2 statt Abs. 1.
    * `weiterverwendungErlaubt`: bei Art. 3 Abs. 2 (öffentliche Unternehmen sowie Bibliotheken/
      Museen/Archive mit eigenen IP-Rechten) Voraussetzung für das Eingreifen von Kapitel III–IV. -/
def weiterverwendungsStatusArt3 (lesartRundfunk : LesartRundfunkSendeauftrag)
    (f : AnwendungsbereichFall) (bibliothekHaeltEigeneIpRechte : Option Bool)
    (weiterverwendungErlaubt : Option Bool) : WeiterverwendungsStatusArt3 :=
  match imAnwendungsbereichArt1 lesartRundfunk f with
  | .nein => .keinePflichtNachArt3
  | .offen => .offen
  | .ja =>
    match f.inhaber with
    | .oeffentlichesUnternehmen _ =>
      match weiterverwendungErlaubt with
      | some true => .bedingtBeiErlaubnisNachKapitelIIIUndIV
      | some false => .keinePflichtNachArt3
      | none => .offen
    | .bibliothekMuseumArchiv =>
      match bibliothekHaeltEigeneIpRechte with
      | some false => .zwingendWeiterverwendbar
      | some true =>
        match weiterverwendungErlaubt with
        | some true => .bedingtBeiErlaubnisNachKapitelIIIUndIV
        | some false => .keinePflichtNachArt3
        | none => .offen
      | none => .offen
    | _ => .zwingendWeiterverwendbar

/-! ## Antragsbearbeitung, Fristen, Begründung, Rechtsbehelf und Ausnahmen (Art. 4) -/

/-- Subsidiäre Grundbearbeitungsfrist nach Art. 4 Abs. 2 Satz 1: 20 Arbeitstage. -/
def regelFristArbeitstageArt4 : Nat := 20

/-- Verlängerung bei umfangreichen oder komplexen Anträgen nach Art. 4 Abs. 2 Satz 2:
    weitere 20 Arbeitstage (Gesamthöchstfrist 40 Arbeitstage). -/
def verlaengerungArbeitstageArt4 : Nat := 20

/-- Gesamthöchstfrist bei wirksamer Verlängerung nach Art. 4 Abs. 2: 40 Arbeitstage. -/
def maxFristArbeitstageArt4 : Nat := regelFristArbeitstageArt4 + verlaengerungArbeitstageArt4

/-- Frist für die begründete Benachrichtigung über eine Fristverlängerung nach Art. 4 Abs. 2
    Satz 3: 3 Wochen (= 21 Kalendertage ab ursprünglichem Antrag). -/
def mitteilungsFristKalendertageArt4 : Nat := 21

/-- Art. 4 Abs. 6 Buchst. a–b: Ist die Einrichtung vollständig von Artikel 4 ausgenommen?
    Wichtig: Bibliotheken (einschl. Hochschulbibliotheken), Museen und Archive sind **nicht** in
    Art. 4 Abs. 6 genannt — sie unterliegen Art. 4 und sind allein von der Verweispflicht auf
    Drittrechteinhaber nach Art. 4 Abs. 3 Satz 3 ausgenommen! -/
def vonArt4Ausgenommen : DokumentenInhaberTyp → Bool
  | .oeffentlichesUnternehmen _ => true
  | .bildungSekundarUndDarunter => true
  | .sonstigeBildungseinrichtung => true
  | .forschungseinrichtungOderFoerderer => true
  | _ => false

/-- Auslegungslesart zur Rechtsfolge einer unterbliebenen, unbegründeten oder erst nach Ablauf
    der 3-Wochen-Frist (21 Kalendertage) erfolgten Verlängerungsmitteilung nach Art. 4 Abs. 2
    Satz 3 bei einem materiell umfangreichen oder komplexen Antrag. -/
inductive LesartFristverlaengerungMitteilung where
  /-- Strenge Fristbindung: Ohne rechtzeitige begründete Mitteilung binnen 3 Wochen tritt die
      Verlängerung auf 40 Arbeitstage nicht ein; die 20-Arbeitstage-Frist bleibt maßgeblich. -/
  | strengeFristbindung
  /-- Verfahrensfehler-Lesart: Die materielle 40-Arbeitstage-Frist greift fort; die fehlende oder
      verspätete Mitteilung begründet lediglich einen eigenständigen Verfahrensfehler. -/
  | blosserVerfahrensfehler
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Bearbeitungsfrist nach Art. 4 Abs. 1, 2 und 6. -/
structure BearbeitungsFristFallArt4 where
  inhaber : DokumentenInhaberTyp
  /-- Art. 4 Abs. 1: Besteht bereits eine nationale/sektorale Frist für die Bearbeitung von
      Zugangsanträgen (z. B. 1 Monat nach RL 2003/4/EG)? Wenn `some n`, gilt diese Frist vorrangig
      gegenüber der subsidiären 20-Arbeitstage-Regelung des Art. 4 Abs. 2! -/
  nationaleZugangsfristArbeitstage : Option Nat
  /-- Tatsächlich benötigte Bearbeitungsdauer in Arbeitstagen ab Antragseingang. -/
  bearbeitungsdauerArbeitstage : Nat
  /-- Art. 4 Abs. 2 Satz 1 („so bald wie möglich“): Wurde ohne vermeidbare Verzögerung gehandelt? -/
  soBaldWieMoeglich : Option Bool
  /-- Art. 4 Abs. 2 Satz 2 (disjunktiv „umfangreich **oder** komplex“): Umfangreicher Antrag? -/
  umfangreich : Option Bool
  /-- Art. 4 Abs. 2 Satz 2 (disjunktiv „umfangreich **oder** komplex“): Komplexer Antrag? -/
  komplex : Option Bool
  /-- Zeitpunkt der Verlängerungsmitteilung in Kalendertagen ab dem ursprünglichen Antrag
      (`none`, wenn keine Mitteilung erfolgte). Höchstfrist nach Art. 4 Abs. 2 Satz 3: `≤ 21` Tage. -/
  mitteilungNachKalendertagen : Option Nat
  /-- Art. 4 Abs. 2 Satz 3 („so bald wie möglich, in jedem Fall jedoch innerhalb von drei Wochen“):
      Erfolgte die Verlängerungsmitteilung so bald wie möglich (kumulativ zur 3-Wochen-Höchstfrist)? -/
  mitteilungSoBaldWieMoeglich : Option Bool
  /-- Enthielt die Verlängerungsmitteilung die Angabe der Gründe (Art. 4 Abs. 2 Satz 3)? -/
  mitteilungMitGruenden : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2 Satz 2: Liegt ein materieller Verlängerungsgrund vor (umfangreich **oder**
    komplex — disjunktiv, im Gegensatz zur kumulativen Formel der Umweltinfo-RL Art. 3 Abs. 2 b)? -/
def verlaengerungsGrundArt4Abs2 (f : BearbeitungsFristFallArt4) : Ergebnis :=
  oderErgebnis (optionZuErgebnis f.umfangreich) (optionZuErgebnis f.komplex)

/-- Art. 4 Abs. 2 Satz 3: Wurde der Antragsteller **so bald wie möglich** UND innerhalb der
    Höchstfrist von 3 Wochen (`≤ 21` Kalendertage) unter Angabe der Gründe über die Verlängerung
    unterrichtet?
    * Fehlt die Mitteilung, fehlen die Gründe oder wird Tag `21` überschritten → `.nein`.
    * Wurde trotz möglicher früherer Unterrichtung erst verzögert mitgeteilt
      (`mitteilungSoBaldWieMoeglich = some false`) → `.nein` (auch an Tag `≤ 21`!).
    * Bleibt „so bald wie möglich“ ungeklärt (`none`) bei sonst gewahrter 3-Wochen-Frist → `.offen`. -/
def verlaengerungsMitteilungFristgerechtArt4 (f : BearbeitungsFristFallArt4) : Ergebnis :=
  if !f.mitteilungMitGruenden then
    .nein
  else
    match f.mitteilungNachKalendertagen with
    | none => .nein
    | some tage =>
      if tage ≤ mitteilungsFristKalendertageArt4 then
        optionZuErgebnis f.mitteilungSoBaldWieMoeglich
      else
        .nein

/-- Art. 4 Abs. 1, 2 und 6: Wurde die Bearbeitungsfrist für einen Antrag auf Weiterverwendung
    eingehalten?
    * Bei Einrichtungen nach Art. 4 Abs. 6 (öffentliche Unternehmen, Bildungs-, Forschungs- und
      Forschungsförderungseinrichtungen) besteht keine Pflicht aus Art. 4 (`.ja`).
    * Besteht eine vorrangige nationale/sektorale Zugangsfrist (`some n`, Art. 4 Abs. 1), entscheidet
      deren Einhaltung (`bearbeitungsdauerArbeitstage ≤ n`).
    * Andernfalls greift die subsidiäre Frist des Art. 4 Abs. 2: `≤ 20` Arbeitstage (vorbehaltlich
      „so bald wie möglich“); bei `21..40` Arbeitstagen erforderlich: Verlängerungsgrund (umfangreich
      oder komplex) sowie — unter `.strengeFristbindung` — rechtzeitige begründete Mitteilung
      (so bald wie möglich UND binnen 3 Wochen = `≤ 21` Kalendertage); über `40` Arbeitstage stets
      `.nein`. -/
def bearbeitungsfristEingehaltenArt4 (lesart : LesartFristverlaengerungMitteilung)
    (f : BearbeitungsFristFallArt4) : Ergebnis :=
  if vonArt4Ausgenommen f.inhaber then
    .ja
  else
    match f.nationaleZugangsfristArbeitstage with
    | some natFrist =>
      if f.bearbeitungsdauerArbeitstage ≤ natFrist then .ja else .nein
    | none =>
      if f.bearbeitungsdauerArbeitstage ≤ regelFristArbeitstageArt4 then
        optionZuErgebnis f.soBaldWieMoeglich
      else if f.bearbeitungsdauerArbeitstage > maxFristArbeitstageArt4 then
        .nein
      else
        let grund := verlaengerungsGrundArt4Abs2 f
        let fristOk : Ergebnis :=
          match lesart with
          | .strengeFristbindung =>
            undErgebnis (verlaengerungsMitteilungFristgerechtArt4 f) grund
          | .blosserVerfahrensfehler => grund
        undErgebnis fristOk (optionZuErgebnis f.soBaldWieMoeglich)

/-- Sachverhalt zur Form- und Rechtsbehelfsmäßigkeit eines ablehnenden Bescheids nach
    Art. 4 Abs. 3, 4 und 6. -/
structure AblehnungsBescheidArt4 where
  inhaber : DokumentenInhaberTyp
  /-- Art. 4 Abs. 3 Satz 1: Gründe für die Ablehnung (unter Angabe der einschlägigen Bestimmungen)
      mitgeteilt? -/
  gruendeMitgeteilt : Bool
  /-- Wird die Ablehnung auf Rechte des geistigen Eigentums Dritter (Art. 1 Abs. 2 Buchst. c)
      gestützt? -/
  gestuetztAufDrittIP : Bool
  /-- Art. 4 Abs. 3 Satz 2: Bei Dritt-IP — wurde auf den bekannten Rechteinhaber oder ersatzweise
      den Lizenzgeber verwiesen (`some true`), unterlassen (`some false`), oder ist weder
      Rechteinhaber noch Lizenzgeber bekannt (`none` → kein Verstoß mangels Kenntnis)? -/
  rechteinhaberOderLizenzgeberBekannt : Bool
  verweisAufRechteinhaberErfolgt : Bool
  /-- Art. 4 Abs. 4 Satz 1: Hinweis auf verfügbare Rechtsbehelfe in der Entscheidung enthalten? -/
  rechtsbehelfshinweisEnthalten : Bool
  /-- Art. 4 Abs. 4 Satz 2: Besteht die Möglichkeit einer für die öffentliche Stelle bindenden
      Überprüfung durch eine unabhängige sachkundige Überprüfungsinstanz? -/
  bindendeUnabhaengigeUeberpruefungVerfuegbar : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 3, 4 und 6: Erfüllt ein ablehnender Bescheid die Anforderungen an Begründung,
    Rechteinhaberverweis und Rechtsbehelfe?
    * Für Einrichtungen nach Art. 4 Abs. 6 greift Art. 4 nicht (`.ja`).
    * Bibliotheken (einschl. Hochschulbibliotheken), Museen und Archive unterliegen Begründungs-
      und Rechtsbehelfspflicht (Abs. 3 Satz 1, Abs. 4), sind jedoch nach **Art. 4 Abs. 3 Satz 3**
      ausdrücklich von der Verweispflicht auf Rechteinhaber/Lizenzgeber bei Art. 1 Abs. 2 Buchst. c
      befreit! -/
def ablehnungsBescheidKonformArt4 (b : AblehnungsBescheidArt4) : Ergebnis :=
  if vonArt4Ausgenommen b.inhaber then
    .ja
  else if !b.gruendeMitgeteilt || !b.rechtsbehelfshinweisEnthalten then
    .nein
  else
    let verweisPflichtOk : Bool :=
      if b.gestuetztAufDrittIP && b.rechteinhaberOderLizenzgeberBekannt then
        match b.inhaber with
        | .bibliothekMuseumArchiv => true
        | _ => b.verweisAufRechteinhaberErfolgt
      else
        true
    if !verweisPflichtOk then
      .nein
    else
      optionZuErgebnis b.bindendeUnabhaengigeUeberpruefungVerfuegbar

/-! ## Beweise, Grenzsätze und Strukturtheoreme -/

/-- Beidseitige Stichtagsgrenzen für Inkrafttreten (`20190716`), Umsetzungsfrist und Aufhebung der
    RL 2003/98/EG (`20210717`):
    * Vor dem `16. 7. 2019` gilt die Richtlinie auch bei hypothetischer Umsetzung nicht (`.nein`).
    * Am `16. 7. 2019` und bis `16. 7. 2021` gilt sie nur bei nationaler Umsetzung; die RL 2003/98/EG
      ist noch nicht aufgehoben.
    * Ab dem `17. 7. 2021` ist RL 2003/98/EG aufgehoben (`true`), und fehlende nationale Umsetzung
      ergibt wegen möglicher vertikaler Direktwirkung ehrlich `.offen` (nicht `.nein`). -/
theorem stichtage_inkrafttreten_umsetzung_aufhebung :
    richtlinienRahmenAnwendbar 20190715 (some true) = .nein ∧
    richtlinienRahmenAnwendbar 20190716 (some true) = .ja ∧
    richtlinienRahmenAnwendbar 20190716 (some false) = .nein ∧
    richtlinienRahmenAnwendbar 20210716 (some false) = .nein ∧
    rl2003_98Aufgehoben 20210716 = false ∧
    rl2003_98Aufgehoben 20210717 = true ∧
    richtlinienRahmenAnwendbar 20210717 (some true) = .ja ∧
    richtlinienRahmenAnwendbar 20210717 (some false) = .offen ∧
    richtlinienRahmenAnwendbar 20210717 none = .offen := by
  decide

/-- Monotonie des Aufhebungsstichtags der RL 2003/98/EG (Art. 19): Für jeden Tag ab dem
    `17. 7. 2021` gilt `rl2003_98Aufgehoben d = true`, für jeden Tag davor `false`. -/
theorem rl2003_98_aufgehoben_genau_ab_stichtag (d : DatumZahl) :
    rl2003_98Aufgehoben d = true ↔ d ≥ 20210717 := by
  simp [rl2003_98Aufgehoben, umsetzungsfristOpenDataRL]

/-- EuGH, Urt. v. 18. 6. 2026, Rs. C-575/24 (*Vodovody a kanalizace Přerov*, ECLI:EU:C:2026:499):
    Liegt eine der Vermutungsschwellen des Art. 2 Nr. 3 Buchst. a–c (auch durch mehrere öffentliche
    Stellen gemeinsam) in einem Sektor nach Art. 1 Abs. 1 Buchst. b vor, ist die Eigenschaft als
    öffentliches Unternehmen unabhängig davon zu bejahen, ob die öffentlichen Stellen einvernehmlich
    handeln. -/
theorem art2Nr3_vermutung_unabhaengig_von_einvernehmen (s : SektorOeffentlichesUnternehmen)
    (e1 e2 : Option Bool) (sonst : Option Bool) :
    istOeffentlichesUnternehmenArt2Nr3 ⟨some s, true, false, false, sonst, e1⟩ = .ja ∧
    istOeffentlichesUnternehmenArt2Nr3 ⟨some s, true, false, false, sonst, e2⟩ = .ja ∧
    istOeffentlichesUnternehmenArt2Nr3 ⟨none, true, true, true, some true, some true⟩ = .nein ∧
    istOeffentlichesUnternehmenArt2Nr3 ⟨some s, false, false, false, none, some false⟩ = .offen := by
  simp [istOeffentlichesUnternehmenArt2Nr3, optionZuErgebnis]

/-- Standard-Beispielfall für eine öffentliche Stelle im Anwendungsbereich (nach `17. 7. 2021`). -/
private def beispielOeffStelle : AnwendungsbereichFall where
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

/-- Anwendungsbereich Art. 1 Abs. 1–3 & EuGH Rs. C-336/23 (*HP – Hrvatska pošta*,
    ECLI:EU:C:2024:979):
    * Reguläre Weiterverwendung bei einer öffentlichen Stelle ist erfasst (`.ja`).
    * Ein bloßer Antrag auf Zugang (`istWeiterverwendungNichtBlossZugang = false`) sowie der reine
      Behördenaustausch im öffentlichen Auftrag sind ausgeschlossen (`.nein`).
    * Geistiges Eigentum Dritter (Buchst. c), Geschäftsgeheimnisse/Zugangsausschluss (Buchst. d/f),
      Logos/Wappen (Buchst. g) und die Datenschutzsperre (Buchst. h) schließen die Anwendung aus;
      ungeklärte Wertungsmerkmale liefern ehrlich `.offen`. -/
theorem art1_anwendungsbereich_und_ausnahmen :
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle beispielOeffStelle = .ja ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with istWeiterverwendungNichtBlossZugang := false } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with behoerdenAustauschImAuftrag := true } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with geistigesEigentumDritter := some true } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with zugangAusgeschlossenOderEingeschraenkt := some true } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with istLogoWappenInsignie := true } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with datenschutzSperreArt1Abs2h := some true } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with datenschutzSperreArt1Abs2h := none } = .offen := by
  decide

/-- Trennung von objektivem Dokumenten- und Datensatzstatus (`dokumentImAnwendungsbereichArt1`) einerseits
    und konkreter Antragsart bzw. Richtlinienumsetzung andererseits (OD-1 / OD-5):
    * `dokumentImAnwendungsbereichArt1` bleibt vollständig invariant gegenüber einem bloßen
      Zugangsantrag (`istWeiterverwendungNichtBlossZugang := false`), einem Behördenaustausch und
      einem unbekannten nationalen Umsetzungsstatus (`umgesetzt := none`).
    * Gesetzliche Zugangsausschlüsse (Art. 1 Abs. 2 Buchst. d) sowie öffentliche Unternehmen in
      unmittelbar dem Wettbewerb ausgesetzten Tätigkeiten (Art. 1 Abs. 2 Buchst. b Ziff. ii)
      führen hingegen auch objektiv zu `.nein`. -/
theorem art1_dokument_status_unabhaengig_von_antragsart_und_umsetzung
    (lesart : LesartRundfunkSendeauftrag) (f : AnwendungsbereichFall)
    (weiterv1 weiterv2 austausch1 austausch2 : Bool) (umg1 umg2 : Option Bool) :
    dokumentImAnwendungsbereichArt1 lesart
      { f with istWeiterverwendungNichtBlossZugang := weiterv1,
               behoerdenAustauschImAuftrag := austausch1,
               umgesetzt := umg1 } =
    dokumentImAnwendungsbereichArt1 lesart
      { f with istWeiterverwendungNichtBlossZugang := weiterv2,
               behoerdenAustauschImAuftrag := austausch2,
               umgesetzt := umg2 } := by
  rfl

/-- Konkrete Gegenproben zum objektiven Dokumentenstatus (`dokumentImAnwendungsbereichArt1`):
    * Bei bloßem Zugangsantrag oder `umgesetzt := none` bleibt der Datensatz objektiv erfasst (`.ja`),
      obwohl `imAnwendungsbereichArt1` für den bloßen Zugangsantrag `.nein` bzw. bei `umgesetzt := none`
      `.offen` liefert.
    * Gesetzliche Zugangssperren (Art. 1 Abs. 2 Buchst. d) und öffentliche Unternehmen im
      Wettbewerbssektor (Art. 1 Abs. 2 Buchst. b Ziff. ii) ergeben objektiv `.nein`. -/
theorem art1_dokument_status_gegenproben :
    let oeffUntWettbewerb : AnwendungsbereichFall :=
      { beispielOeffStelle with
        inhaber := .oeffentlichesUnternehmen (some .sektorenRL2014_25)
        imRahmenDienstleistungAllgemeinesInteresse := some true
        unmittelbarWettbewerbArt34 := some true }
    dokumentImAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with istWeiterverwendungNichtBlossZugang := false } = .ja ∧
    dokumentImAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with umgesetzt := none } = .ja ∧
    dokumentImAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with istWeiterverwendungNichtBlossZugang := false, umgesetzt := none } = .ja ∧
    dokumentImAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with zugangAusgeschlossenOderEingeschraenkt := some true } = .nein ∧
    dokumentImAnwendungsbereichArt1 .funktionsgebundenFuerAlle oeffUntWettbewerb = .nein := by
  decide

/-- Sprachdivergenz Art. 1 Abs. 2 Buchst. i (DE vs. EN/FR) bei einer öffentlich-rechtlichen
    Rundfunkanstalt außerhalb ihres öffentlichen Sendeauftrags (`dientOeffentlichemSendeauftrag =
    some false`):
    * Unter `.funktionsgebundenFuerAlle` (DE-Wortlaut) greift der Anwendungsbereich (`.ja`).
    * Unter `.institutionellFuerRundfunkanstalten` (mögliche EN- oder FR-Lesart) bleibt die
      Rundfunkanstalt pauschal ausgenommen (`.nein`).
    * Im Sendeauftrag (`some true`) stimmen beide Lesarten überein (`.nein`). -/
theorem art1Abs2i_rundfunk_lesarten_divergenz :
    let rundfunkAusserhalbSendeauftrag : AnwendungsbereichFall :=
      { beispielOeffStelle with
        inhaber := .oeffentlichRechtlicherRundfunk
        dientOeffentlichemSendeauftrag := some false }
    let rundfunkImSendeauftrag : AnwendungsbereichFall :=
      { rundfunkAusserhalbSendeauftrag with dientOeffentlichemSendeauftrag := some true }
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle rundfunkAusserhalbSendeauftrag = .ja ∧
    imAnwendungsbereichArt1 .institutionellFuerRundfunkanstalten rundfunkAusserhalbSendeauftrag = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle rundfunkImSendeauftrag = .nein ∧
    imAnwendungsbereichArt1 .institutionellFuerRundfunkanstalten rundfunkImSendeauftrag = .nein := by
  decide

/-- Art. 1 Abs. 1 Buchst. b, c & Abs. 2 Buchst. b, j, k, l sowie Art. 3 Abs. 1–2:
    * Öffentliche Unternehmen in regulierten Sektoren ohne Wettbewerbsausnahme nach Art. 34
      RL 2014/25/EU fallen in Art. 1, aber unter Art. 3 Abs. 2 nur *falls* die Weiterverwendung
      erlaubt wird; bei unmittelbarem Wettbewerb (Buchst. b Ziff. ii) sind sie ausgeschlossen.
    * Bibliotheken/Museen/Archive unterliegen bei eigenen IP-Rechten Art. 3 Abs. 2, ohne eigene
      IP-Rechte zwingend Art. 3 Abs. 1; andere Kultureinrichtungen sind nach Buchst. j ausgeschlossen.
    * Forschungseinrichtungen und Hochschulen sind nur für Forschungsdaten nach Art. 10 Abs. 2
      erfasst; Schulen der Sekundarstufe und darunter sind vollständig ausgeschlossen (Buchst. k). -/
theorem art1_und_art3_akteursdifferenzierung :
    let oeffUnt : AnwendungsbereichFall :=
      { beispielOeffStelle with
        inhaber := .oeffentlichesUnternehmen (some .sektorenRL2014_25)
        imRahmenDienstleistungAllgemeinesInteresse := some true
        unmittelbarWettbewerbArt34 := some false }
    let bib : AnwendungsbereichFall :=
      { beispielOeffStelle with inhaber := .bibliothekMuseumArchiv }
    let forschung : AnwendungsbereichFall :=
      { beispielOeffStelle with
        inhaber := .forschungseinrichtungOderFoerderer
        forschungsdatenNachArt10Abs2 := some true }
    -- Öffentliches Unternehmen: Art. 3 Abs. 2 (bedingt bei Erlaubnis), Ausschluss bei Art. 34
    weiterverwendungsStatusArt3 .funktionsgebundenFuerAlle oeffUnt none (some true) =
      .bedingtBeiErlaubnisNachKapitelIIIUndIV ∧
    weiterverwendungsStatusArt3 .funktionsgebundenFuerAlle oeffUnt none (some false) =
      .keinePflichtNachArt3 ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { oeffUnt with unmittelbarWettbewerbArt34 := some true } = .nein ∧
    -- Bibliothek: ohne eigene IP zwingend (Art. 3 Abs. 1), mit eigenen IP nur falls erlaubt (Art. 3 Abs. 2)
    weiterverwendungsStatusArt3 .funktionsgebundenFuerAlle bib (some false) (some false) =
      .zwingendWeiterverwendbar ∧
    weiterverwendungsStatusArt3 .funktionsgebundenFuerAlle bib (some true) (some false) =
      .keinePflichtNachArt3 ∧
    weiterverwendungsStatusArt3 .funktionsgebundenFuerAlle bib (some true) (some true) =
      .bedingtBeiErlaubnisNachKapitelIIIUndIV ∧
    -- Andere Kultureinrichtung & Sekundarschule: ausgeschlossen; Forschung: nur Art.-10-Daten
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with inhaber := .sonstigeKultureinrichtung } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { beispielOeffStelle with
        inhaber := .bildungSekundarUndDarunter
        forschungsdatenNachArt10Abs2 := some true } = .nein ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle forschung = .ja ∧
    imAnwendungsbereichArt1 .funktionsgebundenFuerAlle
      { forschung with forschungsdatenNachArt10Abs2 := some false } = .nein := by
  decide

/-- Art. 1 Abs. 6: Keine Berufung öffentlicher Stellen (einschl. Bibliotheken/Museen/Archiven)
    auf das Datenbankherstellerrecht nach Art. 7 Abs. 1 RL 96/9/EG zur Verhinderung oder
    Einschränkung der Weiterverwendung. -/
theorem art1Abs6_datenbankherstellerrecht_gesperrt :
    datenbankRechtBerufungZulaessigArt1Abs6 .oeffentlicheStelle true = .nein ∧
    datenbankRechtBerufungZulaessigArt1Abs6 .bibliothekMuseumArchiv true = .nein ∧
    datenbankRechtBerufungZulaessigArt1Abs6 (.oeffentlichesUnternehmen (some .sektorenRL2014_25)) true = .offen ∧
    datenbankRechtBerufungZulaessigArt1Abs6 .oeffentlicheStelle false = .ja := by
  decide

/-- Beidseitige Grenzsätze für Art. 4 Abs. 1, 2 und 6 (20 Arbeitstage / 40 Arbeitstage /
    3 Wochen = 21 Kalendertage kumulativ mit „so bald wie möglich“ / disjunktives „umfangreich oder
    komplex“ / Lesartendivergenz / Bereichsausnahme Art. 4 Abs. 6):
    * Exakte Grenze `20` vs. `21` Arbeitstage ohne Verlängerungsgrund.
    * Disjunktive Verlängerung: `umfangreich = some true, komplex = some false` genügt!
    * Exakte Grenze `40` vs. `41` Arbeitstage bei ordnungsgemäßer Verlängerung.
    * Kumulative Mitteilungspflicht nach Art. 4 Abs. 2 Satz 3: Eine verzögerte begründete Mitteilung
      erst an Tag `21`, obwohl frühere Unterrichtung ohne Weiteres möglich war
      (`mitteilungSoBaldWieMoeglich = some false`), ist NICHT ordnungsgemäß (`.nein`)!
    * Exakte 3-Wochen-Mitteilungsgrenze `21` vs. `22` Kalendertage: an Tag `22` divergieren
      `.strengeFristbindung` (`.nein`) und `.blosserVerfahrensfehler` (`.ja`).
    * Vorrang nationaler Zugangsfristen (Art. 4 Abs. 1, z. B. `15` Arbeitstage).
    * Öffentliche Unternehmen und Forschungseinrichtungen sind nach Art. 4 Abs. 6 befreit,
      Bibliotheken/Museen/Archive hingegen nicht! -/
theorem art4_fristen_grenzen_und_lesarten :
    let basis : BearbeitungsFristFallArt4 :=
      ⟨.oeffentlicheStelle, none, 20, some true, some false, some false, none, none, false⟩
    let komplexTag40MitMitteilung21 : BearbeitungsFristFallArt4 :=
      ⟨.oeffentlicheStelle, none, 40, some true, some true, some false, some 21, some true, true⟩
    let komplexTag40VerzoegerteMitteilung21 : BearbeitungsFristFallArt4 :=
      { komplexTag40MitMitteilung21 with mitteilungSoBaldWieMoeglich := some false }
    let komplexTag40MitMitteilung22 : BearbeitungsFristFallArt4 :=
      { komplexTag40MitMitteilung21 with mitteilungNachKalendertagen := some 22 }
    -- 20 vs. 21 Arbeitstage ohne Verlängerungsgrund
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung basis = .ja ∧
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung
      { basis with bearbeitungsdauerArbeitstage := 21 } = .nein ∧
    -- Ungeklärtes „so bald wie möglich“ führt ehrlich zu `.offen`
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung
      { basis with soBaldWieMoeglich := none } = .offen ∧
    -- 40 vs. 41 Arbeitstage mit disjunktivem Grund (nur umfangreich!) und rechtzeitiger Mitteilung am Tag 21
    verlaengerungsMitteilungFristgerechtArt4 komplexTag40MitMitteilung21 = .ja ∧
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung komplexTag40MitMitteilung21 = .ja ∧
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung
      { komplexTag40MitMitteilung21 with bearbeitungsdauerArbeitstage := 41 } = .nein ∧
    -- Kumulative Pflicht „so bald wie möglich“: verzögerte Mitteilung an Tag 21 ist NICHT ordnungsgemäß!
    verlaengerungsMitteilungFristgerechtArt4 komplexTag40VerzoegerteMitteilung21 = .nein ∧
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung komplexTag40VerzoegerteMitteilung21 = .nein ∧
    bearbeitungsfristEingehaltenArt4 .blosserVerfahrensfehler komplexTag40VerzoegerteMitteilung21 = .ja ∧
    verlaengerungsMitteilungFristgerechtArt4
      { komplexTag40MitMitteilung21 with mitteilungSoBaldWieMoeglich := none } = .offen ∧
    -- 3-Wochen-Mitteilungsgrenze (21 vs. 22 Kalendertage): Lesartendivergenz!
    verlaengerungsMitteilungFristgerechtArt4 komplexTag40MitMitteilung22 = .nein ∧
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung komplexTag40MitMitteilung22 = .nein ∧
    bearbeitungsfristEingehaltenArt4 .blosserVerfahrensfehler komplexTag40MitMitteilung22 = .ja ∧
    -- Vorrang nationaler Zugangsfrist (Art. 4 Abs. 1): 15 ok, 16 verfristet
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung
      { basis with nationaleZugangsfristArbeitstage := some 15, bearbeitungsdauerArbeitstage := 15 } = .ja ∧
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung
      { basis with nationaleZugangsfristArbeitstage := some 15, bearbeitungsdauerArbeitstage := 16 } = .nein ∧
    -- Art. 4 Abs. 6: Öffentliches Unternehmen befreit, Bibliothek NICHT befreit
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung
      { basis with inhaber := .oeffentlichesUnternehmen (some .sektorenRL2014_25),
                   bearbeitungsdauerArbeitstage := 60 } = .ja ∧
    bearbeitungsfristEingehaltenArt4 .strengeFristbindung
      { basis with inhaber := .bibliothekMuseumArchiv, bearbeitungsdauerArbeitstage := 21 } = .nein := by
  decide

/-- Art. 4 Abs. 3 Satz 2–3, Abs. 4 und Abs. 6:
    * Eine reguläre öffentliche Stelle verstößt bei einer auf Dritt-IP (Art. 1 Abs. 2 Buchst. c)
      gestützten Ablehnung gegen Art. 4 Abs. 3 Satz 2, wenn der bekannte Rechteinhaber/Lizenzgeber
      nicht benannt wird (`.nein`).
    * Bibliotheken, Museen und Archive sind nach Art. 4 Abs. 3 Satz 3 von dieser Verweispflicht
      befreit (`.ja`), bleiben aber an Begründungs- und Rechtsbehelfspflicht gebunden (ohne
      Rechtsbehelfshinweis `.nein`).
    * Öffentliche Unternehmen und Forschungseinrichtungen unterliegen Art. 4 insgesamt nicht. -/
theorem art4_ablehnung_verweispflicht_und_ausnahmen :
    let ablehnungDrittIpOhneVerweis : AblehnungsBescheidArt4 :=
      ⟨.oeffentlicheStelle, true, true, true, false, true, some true⟩
    let bibDrittIpOhneVerweis : AblehnungsBescheidArt4 :=
      { ablehnungDrittIpOhneVerweis with inhaber := .bibliothekMuseumArchiv }
    let bibOhneRechtsbehelf : AblehnungsBescheidArt4 :=
      { bibDrittIpOhneVerweis with rechtsbehelfshinweisEnthalten := false }
    let oeffUntOhneAlles : AblehnungsBescheidArt4 :=
      ⟨.oeffentlichesUnternehmen (some .sektorenRL2014_25), false, true, true, false, false, some false⟩
    ablehnungsBescheidKonformArt4 ablehnungDrittIpOhneVerweis = .nein ∧
    ablehnungsBescheidKonformArt4 { ablehnungDrittIpOhneVerweis with verweisAufRechteinhaberErfolgt := true } = .ja ∧
    ablehnungsBescheidKonformArt4 bibDrittIpOhneVerweis = .ja ∧
    ablehnungsBescheidKonformArt4 bibOhneRechtsbehelf = .nein ∧
    ablehnungsBescheidKonformArt4 oeffUntOhneAlles = .ja ∧
    ablehnungsBescheidKonformArt4
      { bibDrittIpOhneVerweis with bindendeUnabhaengigeUeberpruefungVerfuegbar := none } = .offen := by
  decide

end EuLawLean.OpenData
