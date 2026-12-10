import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit
import EuLawLean.eIDAS.Sicherheit

/-!
# NIS-2-Richtlinie: Anwendungsbereich, Einrichtungsarten, Lex-specialis-Abgrenzung und Zuständigkeit (Art. 1–6, 26–27, 41–45, Anhänge I–II RL (EU) 2022/2555)

Rechtsakt: Richtlinie (EU) 2022/2555 des Europäischen Parlaments und des Rates vom
14. Dezember 2022 über Maßnahmen für ein hohes gemeinsames Cybersicherheitsniveau in der Union,
zur Änderung der Verordnung (EU) Nr. 910/2014 und der Richtlinie (EU) 2018/1972 sowie zur
Aufhebung der Richtlinie (EU) 2016/1148 (NIS-2-Richtlinie), konsolidierte Fassung vom
27. 12. 2022 inkl. Berichtigung ABl. L vom 22. 12. 2023, S. 1 (`32022L2555R(04)`)
(CELEX `02022L2555-20221227`; Erwägungsgründe `ErwG` aus der Amtsblatt-Erstfassung `32022L2555`).

Berichtigungsgeschichte (Erstfassung `32022L2555` vs. konsolidierte Fassung `02022L2555-20221227`):
* Von den neun Berichtigungen `32022L2555R(01)` bis `R(09)` betrifft ausschließlich `32022L2555R(04)`
  (ABl. L vom 22. 12. 2023, S. 1, ELI
  `http://data.europa.eu/eli/dir/2022/2555/corrigendum/2023-12-22/oj`) die deutsche Sprachfassung;
  sie ist in `02022L2555-20221227` vollständig eingearbeitet (materielle Änderung in **Art. 33
  Abs. 4 Einleitungssatz**: „Durchsetzungsbefugnisse in Bezug auf wesentliche Einrichtungen
  mindestens dazu befugt sind,“ → „wichtige Einrichtungen“, dokumentiert in
  `EuLawLean.NIS2.AufsichtUndSanktionen`).
* Redaktioneller Fehlverweis im geltenden deutschen konsolidierten Text `02022L2555-20221227`:
  - **Art. 27 Abs. 1** verweist in der deutschen Fassung auf „im Einklang mit Artikel 4“ (statt
    „Absatz 4“; EN: „*in accordance with paragraph 4*“, FR: „*conformément au paragraphe 4*“).

Modelliert:
* **Art. 41, 42–45, Art. 3 Abs. 3 und Art. 27 Abs. 2**: Zeitliche Stichtage — Inkrafttreten
  (`16. 01. 2023`), Umsetzungsfrist (`17. 10. 2024`), Anwendungsbeginn sowie Aufhebung der NIS-1-RL
  (EU) 2016/1148 und Streichung von Art. 19 eIDAS und Art. 40–41 EECC (`18. 10. 2024`),
  Meldefrist für das ENISA-Register und nationale Sanktionsvorschriften (`17. 01. 2025`) sowie
  Frist zur Erstellung der nationalen Einrichtungsliste (`17. 04. 2025`).
* **Anhänge I und II**: Sämtliche **11 Sektoren hoher Kritikalität** (Anhang I) und **7 sonstige
  kritische Sektoren** (Anhang II).
* **Art. 2 Abs. 1 und Empfehlung 2003/361/EG Art. 2 Abs. 1–2**: Exakte KMU-Schwellenwerte für
  kleine Unternehmen (`< 50` Beschäftigte und Umsatz `≤ 10 Mio. EUR` oder Bilanzsumme
  `≤ 10 Mio. EUR`) und mittlere Unternehmen (`< 250` Beschäftigte und Umsatz `≤ 50 Mio. EUR` oder
  Bilanzsumme `≤ 43 Mio. EUR`), ausdrückliche **Nichtanwendung von Art. 3 Abs. 4** des Anhangs der
  Empfehlung 2003/361/EG (öffentliche Beteiligung `≥ 25 %` schließt KMU-Status unter NIS-2 nicht
  aus) sowie ehrliche Modellierung von Partner- und verbundenen Unternehmen inkl. der
  Unabhängigkeits-Berücksichtigung nach **ErwG 16**.
* **Art. 2 Abs. 2–11, Art. 3 Abs. 1–2 und Art. 6 Nr. 35**: Größenunabhängige Pflichteinrichtungen
  (elektronische Kommunikation, Vertrauensdiensteanbieter, TLD-Namenregister und DNS-Diensteanbieter,
  öffentliche Verwaltung auf Zentral- und risikobasierter Regionalebene, mitgliedstaatliche
  Sondereinstufungen nach Buchst. b–e, CER-kritische Einrichtungen nach Art. 2 Abs. 3),
  eigenständige Drittkategorie der **Domänennamen-Registrierungsdienste** (Art. 2 Abs. 4 — weder
  wesentliche noch wichtige Einrichtung nach Art. 3 Abs. 1–2!), fakultative Ausweitung nach Art. 2
  Abs. 5, Vollausschlüsse (Justiz, Parlamente, Zentralbanken nach Art. 6 Nr. 35; öffentliche
  Verwaltung im Bereich nationale Sicherheit, Verteidigung, Strafverfolgung nach Art. 2 Abs. 7;
  sowie die **Doppelbefreiung nach Art. 2 Abs. 10** für national nach Art. 2 Abs. 4 DORA
  ausgenommene Stellen), **Teilbefreiung nach Art. 2 Abs. 8** (ausdrücklich nur von Art. 21 oder
  Art. 23 für die betreffenden Tätigkeiten/Dienste unter Erhalt des Einrichtungsstatus sowie von
  Art. 20, Art. 27 und Kapitel VII) samt **Rückausnahme für Vertrauensdiensteanbieter nach Art. 2
  Abs. 9** und exakte Klassifikation in `EinrichtungsArt` (`.wesentlich`, `.wichtig`,
  `.domaenennamenRegistrierungsdienstSonderregime`, `.nichtErfasst`, `.offen`).
* **Art. 4 Abs. 1–2 i. V. m. DORA (VO (EU) 2022/2554)**: Sektorspezifischer *Lex-specialis*-Vorrang
  einschließlich präziser Trennung zwischen DORA-Art.-2-Abs.-3-Ausnahmen (NIS-2 gilt nach Art. 4
  Abs. 1 Satz 2 weiter, sofern NIS-2-Sektor einschlägig), DORA-Art.-2-Abs.-4-Ausnahmen (auch von
  NIS-2 ausgeschlossen nach Art. 2 Abs. 10 NIS-2!) und CTPP-Parallelaufsicht (Art. 32 Abs. 8 DORA).
* **Art. 26 Abs. 1–4**: Territoriale Zuständigkeit (Niederlassungsprinzip, Dienstleistungsort bei
  elektronischer Kommunikation, Gründungsstaat bei öffentlicher Verwaltung sowie
  One-Stop-Shop-Hauptniederlassungskaskade in drei Stufen bzw. EU-Vertreter für die 11 benannten
  digitalen Einrichtungsarten unter Ausschluss der Vertrauensdiensteanbieter).

Lesarten:
* `LesartArt27Abs1Verweis` zum deutschen Redaktionsfehler in Art. 27 Abs. 1 („Artikel 4“ statt
  „Absatz 4“; in EN und FR korrekt „*paragraph 4*“ / „*paragraphe 4*“).

Nicht modelliert:
* Zweijahres-Übergangsregel des Art. 4 Abs. 2 des Anhangs der Empfehlung 2003/361/EG (wird als
  maßgebliche Eingangsdaten in `UnternehmensDaten` vorausgesetzt).
* Nationale Umsetzungsgesetze der 27 Mitgliedstaaten (z. B. BSIG-E in Deutschland), konkrete
  Einzeldefinitionen der in Anhängen I und II verwiesenen Fachrichtlinien und nationale
  Opt-in- und Opt-out-Entscheidungen nach Art. 2 Abs. 5, Art. 2 Abs. 8 und Art. 3 Abs. 1 Buchst. g
  (sie werden ehrlich als `Option Bool`-Parameter übergeben).
* Hinweis zur Verbandsklagen-RL (EU) 2020/1828 (`EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`):
  Die NIS-2-Richtlinie ist nicht in Anhang I der Verbandsklagen-Richtlinie aufgeführt.
* Nicht modellierter redaktioneller Hinweis zur deutschen Sprachfassung: Art. 10 Abs. 9
  (CSIRT-Notifizierung, nicht Gegenstand dieses Moduls) enthält im konsolidierten deutschen Text
  `02022L2555-20221227` den offensichtlichen Druckfehler „gemäß Absatz 12 Absatz 1“ statt
  „Artikel 12 Absatz 1“ (EN: „*Article 12(1)*“, FR: „*l'article 12, paragraphe 1*“).
-/

namespace EuLawLean.NIS2

open EuLawLean

/-- Die NIS-2-Richtlinie (EU) 2022/2555 in der konsolidierten Fassung vom 27. 12. 2022. -/
def nis2RL : Rechtsakt where
  celex := "02022L2555-20221227"
  kurz := "NIS-2-RL"
  titel := "Richtlinie (EU) 2022/2555 über Maßnahmen für ein hohes gemeinsames Cybersicherheitsniveau in der Union"
  fassung := "konsolidierte Fassung vom 27. 12. 2022 inkl. Berichtigung ABl. L vom 22. 12. 2023, S. 1 (Erwägungsgründe aus Erstfassung 32022L2555)"

/-- Kalenderdatum als Ganzzahl `YYYYMMDD` (z. B. `20241018` für den 18. Oktober 2024). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Hilfsfunktionen -/

/-- Dreiwertige Konjunktion (`ja` nur bei beidseitigem `ja`, `nein` bei mindestens einem `nein`). -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (`ja` bei mindestens einem `ja`, `nein` nur bei beidseitigem `nein`). -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines `Bool` in ein bestimmtes `Ergebnis`. -/
def vonBool : Bool → Ergebnis
  | true => .ja
  | false => .nein

/-- Umwandlung eines `Option Bool` in ein ehrliches `Ergebnis` (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Umwandlung eines `Ergebnis` in ein `Option Bool` (`.offen` → `none`). -/
def zuOption : Ergebnis → Option Bool
  | .ja => some true
  | .nein => some false
  | .offen => none

/-! ## Wörtliche Zitate (`02022L2555-20221227`, Erwägungsgründe aus `32022L2555`) -/

def art1_1 : Zitat := zitat "02022L2555-20221227" "Art. 1 Abs. 1"
  "In dieser Richtlinie werden Maßnahmen festgelegt, mit denen in der gesamten Union ein hohes \
  gemeinsames Cybersicherheitsniveau sichergestellt werden soll, um so das Funktionieren des \
  Binnenmarkts zu verbessern."

def art1_2_b : Zitat := zitat "02022L2555-20221227" "Art. 1 Abs. 2 Buchst. b"
  "Pflichten in Bezug auf das Cybersicherheitsrisikomanagement sowie Berichtspflichten für \
  Einrichtungen der in den Anhang I oder II aufgeführten Arten sowie für Einrichtungen, die nach \
  Richtlinie (EU) 2022/2557 als kritische Einrichtungen eingestuft wurden;"

def art2_1 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für öffentliche oder private Einrichtungen der in den Anhang I oder II \
  genannten Art, die nach Artikel 2 des Anhangs der Empfehlung 2003/361/EG als mittlere \
  Unternehmen gelten oder die Schwellenwerte für mittlere Unternehmen nach Absatz 1 jenes Artikels \
  überschreiten und ihre Dienste in der Union erbringen oder ihre Tätigkeiten dort ausüben. \
  Artikel 3 Absatz 4 des Anhangs dieser Empfehlung gilt nicht für die Zwecke dieser Richtlinie."

def art2_2_a : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 2 Buchst. a"
  "Unabhängig von der Größe der Einrichtungen gilt diese Richtlinie auch für Einrichtungen der in \
  den Anhang I oder II genannten Art, wenn a) die Dienste erbracht werden von: i) Anbietern von \
  öffentlichen elektronischen Kommunikationsnetzen oder von öffentlich zugänglichen elektronischen \
  Kommunikationsdiensten; ii) Vertrauensdiensteanbietern; iii) Namenregistern der Domäne oberster \
  Stufe und Domänennamensystem-Diensteanbietern;"

def art2_2_b_e : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 2 Buchst. b–e"
  "es sich bei der Einrichtung in einem Mitgliedstaat um den einzigen Anbieter eines Dienstes \
  handelt, der für die Aufrechterhaltung kritischer gesellschaftlicher oder wirtschaftlicher \
  Tätigkeiten unerlässlich ist;"

def art2_2_f : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 2 Buchst. f"
  "die Einrichtung eine Einrichtung der öffentlichen Verwaltung: i) von einem Mitgliedstaat gemäß \
  nationalem Recht definierte Einrichtung der öffentlichen Verwaltung der Zentralregierung ist \
  oder ii) von einem Mitgliedstaat gemäß nationalem Recht definierte Einrichtung der öffentlichen \
  Verwaltung auf regionaler Ebene ist, die nach einer risikobasierten Bewertung Dienste erbringt, \
  deren Störung erhebliche Auswirkungen auf kritische gesellschaftliche oder wirtschaftliche \
  Tätigkeiten haben könnte."

def art2_3 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 3"
  "Unabhängig von der Größe der Einrichtungen gilt diese Richtlinie auch für Einrichtungen, die \
  nach Richtlinie (EU) 2022/2557 als kritische Einrichtungen eingestuft wurden."

def art2_4 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 4"
  "Unabhängig von der Größe der Einrichtungen gilt diese Richtlinie auch für Einrichtungen, die \
  Domänennamenregistrierungsdienste erbringen."

def art2_5 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 5"
  "Die Mitgliedstaaten können vorsehen, dass diese Richtlinie Anwendung findet auf: a) \
  Einrichtungen der öffentlichen Verwaltung auf lokaler Ebene; b) Bildungseinrichtungen, \
  insbesondere wenn sie kritische Forschungstätigkeiten durchführen."

def art2_6 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 6"
  "Diese Richtlinie lässt die Zuständigkeit der Mitgliedstaaten in Bezug auf die Aufrechterhaltung \
  der nationalen Sicherheit und ihre Befugnis, andere wesentliche staatliche Funktionen zu \
  schützen, einschließlich der Wahrung der territorialen Unversehrtheit des Staates und der \
  Aufrechterhaltung der öffentlichen Ordnung, unberührt."

def art2_7 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 7"
  "Diese Richtlinie gilt nicht für Einrichtungen der öffentlichen Verwaltung, die ihre Tätigkeiten \
  in den Bereichen nationale Sicherheit, öffentliche Sicherheit, Verteidigung oder Strafverfolgung \
  ausüben, einschließlich der Verhütung, Ermittlung, Aufdeckung und Verfolgung von Straftaten."

def art2_8 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 8"
  "Zu diesem Zweck können die Mitgliedstaaten bestimmte Einrichtungen, die in den Bereichen \
  nationale Sicherheit, öffentliche Sicherheit, Verteidigung oder Strafverfolgung tätig sind, \
  einschließlich der Verhütung, Ermittlung, Aufdeckung und Verfolgung von Straftaten, oder die \
  Dienste ausschließlich für die in Absatz 7 dieses Artikels genannten Einrichtungen der \
  öffentlichen Verwaltung erbringen, von den in Artikel 21 oder 23 festgelegten Verpflichtungen in \
  Bezug auf diese Tätigkeiten oder Dienste ausnehmen."

def art2_9 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 9"
  "Die Absätze 7 und 8 finden keine Anwendung, wenn eine Einrichtung als Vertrauensdiensteanbieter \
  auftritt."

def art2_10 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 10"
  "Diese Richtlinie gilt nicht für Einrichtungen, die die Mitgliedstaaten gemäß Artikel 2 Absatz 4 \
  der Verordnung (EU) 2022/2554 vom Anwendungsbereich der genannten Verordnung ausgenommen haben."

def art2_11 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 11"
  "Die in dieser Richtlinie festgelegten Verpflichtungen umfassen nicht die Bereitstellung von \
  Informationen, deren Offenlegung wesentlichen Interessen der Mitgliedstaaten im Bereich der \
  nationalen Sicherheit, der öffentlichen Sicherheit oder der Verteidigung zuwiderlaufen würde."

def art3_1_a : Zitat := zitat "02022L2555-20221227" "Art. 3 Abs. 1 Buchst. a"
  "Einrichtungen der in Anhang I aufgeführten Art, die die in Artikel 2 Absatz 1 des Anhangs der \
  Empfehlung 2003/361/EG genannten Schwellenwerte für mittlere Unternehmen überschreiten;"

def art3_1_b : Zitat := zitat "02022L2555-20221227" "Art. 3 Abs. 1 Buchst. b"
  "qualifizierte Vertrauensdiensteanbieter und Domänennamenregister der Domäne oberster Stufe \
  sowie DNS-Diensteanbieter, unabhängig von ihrer Größe;"

def art3_1_c : Zitat := zitat "02022L2555-20221227" "Art. 3 Abs. 1 Buchst. c"
  "Anbieter öffentlicher elektronischer Kommunikationsnetze oder öffentlich zugänglicher \
  elektronischer Kommunikationsdienste, die nach Artikel 2 des Anhangs der Empfehlung 2003/361/EG \
  genannten als mittlere Unternehmen gelten;"

def art3_1_d_g : Zitat := zitat "02022L2555-20221227" "Art. 3 Abs. 1 Buchst. d–g"
  "d) Einrichtungen der öffentlichen Verwaltung nach Artikel 2 Absatz 2 Buchstabe f Ziffer i; e) \
  sonstige Einrichtungen der in Anhang I oder II aufgeführten Art, die von einem Mitgliedstaat \
  gemäß Artikel 2 Absatz 2 Buchstaben b bis e als wesentliche Einrichtungen eingestuft werden; f) \
  Einrichtungen, die gemäß der Richtlinie (EU) 2022/2557 als kritische Einrichtungen eingestuft \
  wurden und die in Artikel 2 Absatz 3 der vorliegenden Richtlinie genannt werden; g) sofern der \
  Mitgliedstaat dies vorsieht, Einrichtungen, die von den Mitgliedstaaten vor dem 16. Januar 2023 \
  gemäß der Richtlinie (EU) 2016/1148 oder nach nationalem Recht als Betreiber wesentlicher \
  Dienste eingestuft wurden."

def art3_2 : Zitat := zitat "02022L2555-20221227" "Art. 3 Abs. 2"
  "Für die Zwecke dieser Richtlinie gelten Einrichtungen der in Anhang I oder II aufgeführten Art, \
  die nicht als wesentliche Einrichtungen im Sinne von Absatz 1 des vorliegenden Artikels gelten, \
  als wichtige Einrichtungen. Dies schließt Einrichtungen ein, die von den Mitgliedstaaten gemäß \
  Artikel 2 Absatz 2 Buchstaben b bis e als wichtige Einrichtungen eingestuft wurden."

def art3_3 : Zitat := zitat "02022L2555-20221227" "Art. 3 Abs. 3"
  "Bis zum 17. April 2025 erstellen die Mitgliedstaaten eine Liste von wesentlichen und wichtigen \
  Einrichtungen und von Einrichtungen, die Domänennamen-Registrierungsdienste erbringen. Die \
  Mitgliedstaaten überprüfen diese Liste danach regelmäßig, mindestens jedoch alle zwei Jahre, und \
  aktualisieren sie gegebenenfalls."

def art4_1 : Zitat := zitat "02022L2555-20221227" "Art. 4 Abs. 1"
  "Wenn wesentliche oder wichtige Einrichtungen gemäß sektorspezifischen Rechtsakten der Union \
  entweder Maßnahmen zum Cybersicherheitsrisikomanagement ergreifen oder erhebliche \
  Sicherheitsvorfälle melden müssen und wenn die entsprechenden Anforderungen in ihrer Wirkung den \
  in dieser Richtlinie festgelegten Verpflichtungen zumindest gleichwertig sind, finden die \
  einschlägigen Bestimmungen dieser Richtlinie, einschließlich der Bestimmungen über Aufsicht und \
  Durchsetzung in Kapitel VII, keine Anwendung auf solche Einrichtungen. Wenn die \
  sektorspezifischen Rechtsakte der Union nicht für alle in den Anwendungsbereich dieser \
  Richtlinie fallenden Einrichtungen eines bestimmten Sektors gelten, kommen die einschlägigen \
  Bestimmungen dieser Richtlinie weiterhin für Einrichtungen zur Anwendung, die nicht unter diese \
  sektorspezifischen Rechtsakte der Union fallen."

def art4_2 : Zitat := zitat "02022L2555-20221227" "Art. 4 Abs. 2"
  "Die in Absatz 1 dieses Artikels genannten Anforderungen gelten den in dieser Richtlinie \
  festgelegten Verpflichtungen in ihrer Wirkung als gleichwertig, wenn a) die Maßnahmen zum \
  Cybersicherheitsrisikomanagement den in Artikel 21 Absätze 1 und 2 festgelegten Maßnahmen in \
  ihrer Wirkung mindestens gleichwertig sind, oder b) der sektorspezifische Rechtsakt der Union \
  einen unmittelbaren — gegebenenfalls automatischen und direkten — Zugang zu den Meldungen von \
  Sicherheitsvorfällen durch die CSIRTs, die zuständigen Behörden oder die zentralen Anlaufstellen \
  gemäß dieser Richtlinie vorsieht und wenn die Anforderungen an die Meldung erheblicher \
  Sicherheitsvorfälle in ihrer Wirkung mindestens den in Artikel 23 Absätze 1 bis 6 festgelegten \
  gleichwertig sind."

def art5 : Zitat := zitat "02022L2555-20221227" "Art. 5"
  "Diese Richtlinie hindert die Mitgliedstaaten nicht daran, Bestimmungen zu erlassen oder \
  beizubehalten, die ein höheres Cybersicherheitsniveau gewährleisten, sofern diese Bestimmungen \
  mit den Pflichten der Mitgliedstaaten nach dem Unionsrecht im Einklang stehen."

def art6_35 : Zitat := zitat "02022L2555-20221227" "Art. 6 Nr. 35"
  "„Einrichtung der öffentlichen Verwaltung“ eine als solche in einem Mitgliedstaat nach \
  nationalem Recht anerkannte Einrichtung, ausgenommen Justiz, Parlamente und Zentralbanken, die \
  die folgenden Kriterien erfüllt:"

def art26_1 : Zitat := zitat "02022L2555-20221227" "Art. 26 Abs. 1"
  "Einrichtungen, die in den Anwendungsbereich dieser Richtlinie fallen, gelten als der \
  Zuständigkeit des Mitgliedstaats unterliegend, in dem sie niedergelassen sind, außer in \
  folgenden Fällen: a) Anbieter öffentlicher elektronischer Kommunikationsnetze oder Anbieter \
  öffentlich zugänglicher elektronischer Kommunikationsdienste, die als der Zuständigkeit des \
  Mitgliedstaats unterliegend betrachtet werden, in dem sie ihre Dienste erbringen; b) \
  DNS-Diensteanbieter, TLD-Namenregister, Einrichtungen, die Domänennamen-Registrierungsdienste \
  erbringen, Anbieter von Cloud-Computing-Diensten, Anbieter von Rechenzentrumsdiensten, Betreiber \
  von Inhaltszustellnetzen, Anbieter von verwalteten Diensten, Anbieter von verwalteten \
  Sicherheitsdiensten sowie Anbieter von Online-Marktplätzen, Online-Suchmaschinen oder \
  Plattformen für Dienste sozialer Netzwerke, die als der Zuständigkeit des Mitgliedstaats \
  unterliegend betrachtet werden, in dem sie gemäß Absatz 2 ihre Hauptniederlassung in der Union \
  haben; c) Einrichtungen der öffentlichen Verwaltung, die als der Zuständigkeit des \
  Mitgliedstaats unterliegend betrachtet werden, der sie gegründet hat."

def art26_2 : Zitat := zitat "02022L2555-20221227" "Art. 26 Abs. 2"
  "Für die Zwecke dieser Richtlinie wird davon ausgegangen, dass als Hauptniederlassung in der \
  Union einer in Absatz 1 Buchstabe b genannten Einrichtung jeweils die Niederlassung in \
  demjenigen Mitgliedstaat betrachtet wird, in dem die Entscheidungen im Zusammenhang mit den \
  Maßnahmen zum Cybersicherheitsrisikomanagement vorwiegend getroffen werden. Kann ein solcher \
  Mitgliedstaat nicht bestimmt werden oder werden solche Entscheidungen nicht in der Union \
  getroffen, so gilt als Hauptniederlassung der Mitgliedstaat, in dem die \
  Cybersicherheitsmaßnahmen durchgeführt werden. Kann ein solcher Mitgliedstaat nicht bestimmt \
  werden, so gilt als Hauptniederlassung der Mitgliedstaat, in dem die betreffende Einrichtung die \
  Niederlassung mit der höchsten Beschäftigtenzahl in der Union hat."

def art26_3 : Zitat := zitat "02022L2555-20221227" "Art. 26 Abs. 3"
  "Hat eine in Absatz 1 Buchstabe b genannte Einrichtung keine Niederlassung in der Union, bietet \
  aber Dienste innerhalb der Union an, muss sie einen Vertreter in der Union benennen. Der \
  Vertreter muss in einem der Mitgliedstaaten niedergelassen sein, in denen die Dienste angeboten \
  werden. Es wird davon ausgegangen, dass eine solche Einrichtung der Zuständigkeit des \
  Mitgliedstaats unterliegt, in dem der Vertreter niedergelassen ist. Wurde in der Union kein \
  Vertreter im Sinne dieses Absatzes benannt, kann jeder Mitgliedstaat, in dem die Einrichtung \
  Dienste erbringt, gegen die Einrichtung rechtliche Schritte wegen des Verstoßes gegen diese \
  Richtlinie einleiten."

def art27_1_fehler_art4 : Zitat := zitat "02022L2555-20221227" "Art. 27 Abs. 1"
  "Die ENISA erstellt und pflegt ein Register der DNS-Diensteanbieter, TLD-Namenregister, \
  Einrichtungen, die Domänennamen-Registrierungsdienste erbringen, Anbieter von \
  Cloud-Computing-Diensten, Anbieter von Rechenzentrumsdiensten, Betreiber von \
  Inhaltszustellnetzen, Anbieter von verwalteten Diensten, Anbieter von verwalteten \
  Sicherheitsdiensten sowie Anbieter von Online-Marktplätzen, Online-Suchmaschinen oder \
  Plattformen für Dienste sozialer Netzwerke auf der Grundlage der Informationen, die sie von den \
  zentralen Anlaufstellen im Einklang mit Artikel 4 erhalten hat."

def art27_2 : Zitat := zitat "02022L2555-20221227" "Art. 27 Abs. 2"
  "Die Mitgliedstaaten verlangen von den in Absatz 1 genannten Einrichtungen, dass sie bis zum \
  17. Januar 2025 den zuständigen Behörden folgende Angaben übermitteln:"

def art41_1 : Zitat := zitat "02022L2555-20221227" "Art. 41 Abs. 1"
  "Bis zum 17. Oktober 2024 erlassen und veröffentlichen die Mitgliedstaaten die erforderlichen \
  Vorschriften, um dieser Richtlinie nachzukommen. Sie setzen die Kommission unverzüglich davon \
  in Kenntnis. Sie wenden diese Vorschriften ab dem 18. Oktober 2024 an."

def art42 : Zitat := zitat "02022L2555-20221227" "Art. 42"
  "In der Verordnung (EU) Nr. 910/2014 wird Artikel 19 mit Wirkung vom 18. Oktober 2024 gestrichen."

def art43 : Zitat := zitat "02022L2555-20221227" "Art. 43"
  "In der Richtlinie (EU) 2018/1972 werden die Artikel 40 und 41 mit Wirkung vom 18. Oktober 2024 gestrichen."

def art44 : Zitat := zitat "02022L2555-20221227" "Art. 44"
  "Die Richtlinie (EU) 2016/1148 wird mit Wirkung vom 18. Oktober 2024 aufgehoben."

def art45 : Zitat := zitat "02022L2555-20221227" "Art. 45"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

def anhangI_kopf : Zitat := zitat "02022L2555-20221227" "Anhang I"
  "SEKTOREN MIT HOHER KRITIKALITÄT"

def anhangI_digitaleInfrastruktur : Zitat := zitat "02022L2555-20221227" "Anhang I"
  "8. Digitale Infrastruktur — Betreiber von Internet-Knoten — DNS-Diensteanbieter, ausgenommen \
  Betreiber von Root-Namenservern — TLD-Namenregister — Anbieter von Cloud-Computing-Diensten — \
  Anbieter von Rechenzentrumsdiensten — Betreiber von Inhaltszustellnetzen — \
  Vertrauensdiensteanbieter — Anbieter öffentlicher elektronischer Kommunikationsnetze oder — \
  Anbieter öffentlich zugänglicher elektronischer Kommunikationsdienste"

def anhangII_kopf : Zitat := zitat "02022L2555-20221227" "Anhang II"
  "SONSTIGE KRITISCHE SEKTOREN"

def anhangII_digitaleDienste : Zitat := zitat "02022L2555-20221227" "Anhang II"
  "6. Anbieter digitaler Dienste — Anbieter von Online-Marktplätzen — Anbieter von \
  Online-Suchmaschinen — Anbieter von Plattformen für Dienste sozialer Netzwerke"

def erwg16 : Zitat := zitat "32022L2555" "ErwG 16"
  "Um zu vermeiden, dass Einrichtungen, die Partnerunternehmen haben oder verbundene Unternehmen \
  sind, als wesentliche oder wichtige Einrichtungen betrachtet werden, wenn dies unverhältnismäßig \
  wäre, können die Mitgliedstaaten bei der Anwendung von Artikel 6 Absatz 2 des Anhangs der \
  Empfehlung 2003/361/EG den Grad der Unabhängigkeit einer Einrichtung gegenüber ihren \
  Partnerunternehmen und verbundenen Unternehmen berücksichtigen."

def erwg28 : Zitat := zitat "32022L2555" "ErwG 28"
  "Die Verordnung (EU) 2022/2554 des Europäischen Parlaments und des Rates (10) sollte im \
  Zusammenhang mit der vorliegenden Richtlinie als sektorspezifischer Rechtsakt der Union in \
  Bezug auf Finanzunternehmen betrachtet werden."

def erwg109 : Zitat := zitat "32022L2555" "ErwG 109"
  "Die Pflege genauer und vollständiger Datenbanken mit Domänennamen-Registrierungsdaten \
  („WHOIS-Daten“) und ein rechtmäßiger Zugang zu diesen Daten sind entscheidend, um die \
  Sicherheit, Stabilität und Resilienz des DNS zu gewährleisten"

/-! ## Zeitlicher Anwendungsbereich und Stichtage (Art. 41, 42–45, Art. 3 Abs. 3, Art. 27 Abs. 2) -/

/-- Inkrafttreten: 20. Tag nach Veröffentlichung im ABl. L 333 vom 27. 12. 2022 (Art. 45). -/
def datumInkrafttreten : DatumZahl := 20230116

/-- Umsetzungsfrist für die Mitgliedstaaten: 17. Oktober 2024 (Art. 41 Abs. 1 UAbs. 1). -/
def datumUmsetzungsfrist : DatumZahl := 20241017

/-- Anwendungsbeginn der nationalen Umsetzungsvorschriften sowie Aufhebung der NIS-1-RL
    und Streichung von Art. 19 eIDAS und Art. 40–41 EECC: 18. Oktober 2024
    (Art. 41 Abs. 1 UAbs. 2, Art. 42, 43, 44). -/
def datumAnwendungsbeginn : DatumZahl := 20241018

/-- Frist für die Meldung der Registerangaben an die zuständigen Behörden (Art. 27 Abs. 2)
    sowie Mitteilung der Sanktionsvorschriften (Art. 36): 17. Januar 2025. -/
def datumEnisaRegisterFrist : DatumZahl := 20250117

/-- Frist für die Erstellung der nationalen Liste wesentlicher und wichtiger Einrichtungen
    sowie von Domänennamen-Registrierungsdiensten (Art. 3 Abs. 3): 17. April 2025. -/
def datumEinrichtungslisteFrist : DatumZahl := 20250417

/-- Prüft, ob die Umsetzungsfrist nach Art. 41 Abs. 1 UAbs. 1 (`≤ 17. 10. 2024`) eingehalten ist. -/
def umsetzungsfristEingehalten (datum : DatumZahl) : Bool :=
  datum ≤ datumUmsetzungsfrist

/-- Prüft, ob die NIS-2-Umsetzungsvorschriften ab dem `18. 10. 2024` (Art. 41 Abs. 1 UAbs. 2)
    zeitlich anzuwenden sind. -/
def nis2AnzuwendenAm (datum : DatumZahl) : Bool :=
  datum ≥ datumAnwendungsbeginn

/-- Prüft, ob die Registermeldefrist nach Art. 27 Abs. 2 (`≤ 17. 01. 2025`) eingehalten ist. -/
def registerfristArt27Eingehalten (datum : DatumZahl) : Bool :=
  datum ≤ datumEnisaRegisterFrist

/-- Prüft, ob die Listenfrist nach Art. 3 Abs. 3 (`≤ 17. 04. 2025`) eingehalten ist. -/
def listenfristArt3Eingehalten (datum : DatumZahl) : Bool :=
  datum ≤ datumEinrichtungslisteFrist

/-- Beidseitige Stichtagsgrenzen für Art. 41 Abs. 1 (Umsetzung `17. 10. 2024` und Anwendung ab
    `18. 10. 2024`), Art. 27 Abs. 2 (`17. 01. 2025`) und Art. 3 Abs. 3 (`17. 04. 2025`). -/
theorem stichtage_beidseitige_grenzen :
    umsetzungsfristEingehalten 20241017 = true ∧
    umsetzungsfristEingehalten 20241018 = false ∧
    nis2AnzuwendenAm 20241017 = false ∧
    nis2AnzuwendenAm 20241018 = true ∧
    registerfristArt27Eingehalten 20250117 = true ∧
    registerfristArt27Eingehalten 20250118 = false ∧
    listenfristArt3Eingehalten 20250417 = true ∧
    listenfristArt3Eingehalten 20250418 = false := by
  decide

/-! ## Sektoren der Anhänge I und II -/

/-- Die 11 Sektoren hoher Kritikalität nach Anhang I der NIS-2-Richtlinie. -/
inductive SektorAnhangI where
  | energie
  | verkehr
  | bankwesen
  | finanzmarktinfrastrukturen
  | gesundheitswesen
  | trinkwasser
  | abwasser
  | digitaleInfrastruktur
  | verwaltungVonIktDiensten
  | oeffentlicheVerwaltung
  | weltraum
deriving DecidableEq, Repr

namespace SektorAnhangI

def alle : List SektorAnhangI :=
  [.energie, .verkehr, .bankwesen, .finanzmarktinfrastrukturen, .gesundheitswesen,
   .trinkwasser, .abwasser, .digitaleInfrastruktur, .verwaltungVonIktDiensten,
   .oeffentlicheVerwaltung, .weltraum]

theorem alle_laenge : alle.length = 11 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (s : SektorAnhangI) : s ∈ alle := by cases s <;> decide

end SektorAnhangI

/-- Die 7 sonstigen kritischen Sektoren nach Anhang II der NIS-2-Richtlinie. -/
inductive SektorAnhangII where
  | postUndKurierdienste
  | abfallbewirtschaftung
  | chemischeStoffe
  | lebensmittel
  | verarbeitendesGewerbe
  | anbieterDigitalerDienste
  | forschung
deriving DecidableEq, Repr

namespace SektorAnhangII

def alle : List SektorAnhangII :=
  [.postUndKurierdienste, .abfallbewirtschaftung, .chemischeStoffe, .lebensmittel,
   .verarbeitendesGewerbe, .anbieterDigitalerDienste, .forschung]

theorem alle_laenge : alle.length = 7 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (s : SektorAnhangII) : s ∈ alle := by cases s <;> decide

end SektorAnhangII

/-- Sektorale und funktionale Rolle einer Einrichtung für die Prüfung nach Art. 2, Art. 3 und
    Art. 26 NIS-2. -/
inductive EinrichtungsRolle where
  /-- Art. 2 Abs. 2 Buchst. a Ziff. i, Art. 3 Abs. 1 Buchst. c, Anhang I Nr. 8. -/
  | elektronischeKommunikation
  /-- Art. 2 Abs. 2 Buchst. a Ziff. ii, Art. 3 Abs. 1 Buchst. b, Anhang I Nr. 8. -/
  | qualifizierterVertrauensdiensteanbieter
  /-- Art. 2 Abs. 2 Buchst. a Ziff. ii, Anhang I Nr. 8 (NICHT in Art. 3 Abs. 1 Buchst. b!). -/
  | nichtQualifizierterVertrauensdiensteanbieter
  /-- Art. 2 Abs. 2 Buchst. a Ziff. iii, Art. 3 Abs. 1 Buchst. b, Anhang I Nr. 8. -/
  | tldNamenregisterOderDnsAnbieter
  /-- Art. 2 Abs. 2 Buchst. f Ziff. i, Art. 3 Abs. 1 Buchst. d, Anhang I Nr. 10. -/
  | oeffentlicheVerwaltungZentralregierung
  /-- Art. 2 Abs. 2 Buchst. f Ziff. ii, Anhang I Nr. 10 (risikobasierte Bewertung). -/
  | oeffentlicheVerwaltungRegionalRisikobasiert
  /-- Art. 2 Abs. 5 Buchst. a (fakultative mitgliedstaatliche Einbeziehung). -/
  | oeffentlicheVerwaltungLokal
  /-- Art. 2 Abs. 5 Buchst. b (fakultative mitgliedstaatliche Einbeziehung). -/
  | bildungseinrichtung
  /-- Art. 2 Abs. 4 i. V. m. Art. 3 Abs. 3, Art. 27–28 (weder in Anhang I noch Anhang II!). -/
  | domaenennamenRegistrierungsdienst
  /-- Sonstige Einrichtung aus einem Sektor des Anhangs I. -/
  | sonstigeAnhangI (sektor : SektorAnhangI)
  /-- Sonstige Einrichtung aus einem Sektor des Anhangs II. -/
  | sonstigeAnhangII (sektor : SektorAnhangII)
  /-- Einrichtung außerhalb von Anhang I, Anhang II, Art. 2 Abs. 3–5. -/
  | keinNis2Sektor
deriving DecidableEq, Repr

/-- Gehört die Rolle zu einem der 11 Sektoren hoher Kritikalität nach Anhang I? -/
def EinrichtungsRolle.istAnhangI : EinrichtungsRolle → Bool
  | .elektronischeKommunikation
  | .qualifizierterVertrauensdiensteanbieter
  | .nichtQualifizierterVertrauensdiensteanbieter
  | .tldNamenregisterOderDnsAnbieter
  | .oeffentlicheVerwaltungZentralregierung
  | .oeffentlicheVerwaltungRegionalRisikobasiert
  | .sonstigeAnhangI _ => true
  | _ => false

/-- Gehört die Rolle zu einem der 7 sonstigen kritischen Sektoren nach Anhang II? -/
def EinrichtungsRolle.istAnhangII : EinrichtungsRolle → Bool
  | .sonstigeAnhangII _ => true
  | _ => false

/-- Tritt die Einrichtung als Vertrauensdiensteanbieter i. S. d. Art. 2 Abs. 9 auf? -/
def EinrichtungsRolle.istVertrauensdiensteanbieter : EinrichtungsRolle → Bool
  | .qualifizierterVertrauensdiensteanbieter
  | .nichtQualifizierterVertrauensdiensteanbieter => true
  | _ => false

/-- Handelt es sich um eine Einrichtung der öffentlichen Verwaltung (Zentral, Regional, Lokal)? -/
def EinrichtungsRolle.istOeffentlicheVerwaltung : EinrichtungsRolle → Bool
  | .oeffentlicheVerwaltungZentralregierung
  | .oeffentlicheVerwaltungRegionalRisikobasiert
  | .oeffentlicheVerwaltungLokal
  | .sonstigeAnhangI .oeffentlicheVerwaltung => true
  | _ => false

/-! ## KMU-Größenklassen (Empfehlung 2003/361/EG Art. 2 Abs. 1–2 und Nichtanwendung von Art. 3 Abs. 4) -/

/-- Größenklasse einer Einrichtung nach Art. 2 Abs. 1–2 des Anhangs der Empfehlung 2003/361/EG
    für Zwecke der NIS-2-Richtlinie. -/
inductive Groessenklasse where
  /-- Kleinst- oder Kleinunternehmen: `< 50` Beschäftigte und (`Umsatz ≤ 10 Mio. EUR` oder
      `Bilanzsumme ≤ 10 Mio. EUR`). -/
  | kleinOderKleinst
  /-- Mittleres Unternehmen: kein Kleinunternehmen, `< 250` Beschäftigte und
      (`Umsatz ≤ 50 Mio. EUR` oder `Bilanzsumme ≤ 43 Mio. EUR`). -/
  | mittel
  /-- Großes Unternehmen: überschreitet die Schwellenwerte für mittlere Unternehmen
      (`≥ 250` Beschäftigte oder sowohl `Umsatz > 50 Mio. EUR` als auch `Bilanzsumme > 43 Mio. EUR`). -/
  | gross
deriving DecidableEq, Repr

/-- Unternehmenskennzahlen zur Bestimmung der Größenklasse nach Art. 2 Abs. 1 NIS-2 i. V. m.
    Art. 2 Abs. 1–2 des Anhangs der Empfehlung 2003/361/EG (ohne versteckte Standardwerte). -/
structure UnternehmensDaten where
  /-- Mitarbeiterzahl (Jahresarbeitseinheiten, JAE). -/
  beschaeftigte : Nat
  /-- Jahresumsatz in vollen Euro. -/
  jahresumsatzEuro : Nat
  /-- Jahresbilanzsumme in vollen Euro. -/
  jahresbilanzsummeEuro : Nat
  /-- Kontrollieren öffentliche Stellen direkt oder indirekt `≥ 25 %` des Kapitals oder der
      Stimmrechte? Nach Art. 2 Abs. 1 UAbs. 2 NIS-2 gilt Art. 3 Abs. 4 des Anhangs der Empfehlung
      2003/361/EG **nicht** für die Zwecke dieser Richtlinie! -/
  oeffentlicheBeteiligungMind25Prozent : Bool
  /-- Führt die Zusammenrechnung mit Partnerunternehmen oder verbundenen Unternehmen nach
      Art. 3 Abs. 2–3 und Art. 6 Abs. 2 des Anhangs der Empfehlung 2003/361/EG zu einer höheren
      Größenklasse? `none` = nicht geklärt; `some none` = keine Höherstufung;
      `some (some g)` = aggregierte Größenklasse `g`. -/
  aggregierteKlasseMitPartnern : Option (Option Groessenklasse)
  /-- Macht der Mitgliedstaat bei bestehenden Partner- oder verbundenen Unternehmen von der in
      **ErwG 16** beschriebenen Unabhängigkeitsberücksichtigung (eigenständige Netz- und
      Informationssysteme und Dienste) zugunsten der Eigendaten Gebrauch? -/
  mitgliedstaatWendetUnabhaengigkeitErwG16An : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Kleinunternehmens-Schwelle nach Art. 2 Abs. 2 des Anhangs der Empfehlung 2003/361/EG:
    `< 50` Beschäftigte UND (`Jahresumsatz ≤ 10 000 000 EUR` ODER `Bilanzsumme ≤ 10 000 000 EUR`). -/
def erfuelltKleinSchwelle (d : UnternehmensDaten) : Bool :=
  d.beschaeftigte < 50 &&
  (d.jahresumsatzEuro ≤ 10_000_000 || d.jahresbilanzsummeEuro ≤ 10_000_000)

/-- Prüft die Obergrenze für mittlere Unternehmen nach Art. 2 Abs. 1 des Anhangs der Empfehlung
    2003/361/EG: `< 250` Beschäftigte UND (`Jahresumsatz ≤ 50 000 000 EUR` ODER
    `Bilanzsumme ≤ 43 000 000 EUR`). -/
def erfuelltMittlereObergrenze (d : UnternehmensDaten) : Bool :=
  d.beschaeftigte < 250 &&
  (d.jahresumsatzEuro ≤ 50_000_000 || d.jahresbilanzsummeEuro ≤ 43_000_000)

/-- Größenklasse allein auf Basis der Eigendaten (unter Nichtanwendung von Art. 3 Abs. 4 des
    Anhangs der Empfehlung 2003/361/EG gemäß Art. 2 Abs. 1 UAbs. 2 NIS-2). -/
def groessenklasseEigenDaten (d : UnternehmensDaten) : Groessenklasse :=
  if erfuelltKleinSchwelle d then .kleinOderKleinst
  else if erfuelltMittlereObergrenze d then .mittel
  else .gross

/-- Gesamtbestimmung der maßgeblichen Größenklasse einschließlich Partner- und verbundener Unternehmen
    (Art. 3 Abs. 2–3, Art. 6 Abs. 2 Empfehlung 2003/361/EG) und der Unabhängigkeits-Flexibilität
    nach ErwG 16. Bleibt die Konzernzurechnung ungeklärt, liefert die Funktion ehrlich `none`. -/
def bestimmeGroessenklasse (d : UnternehmensDaten) : Option Groessenklasse :=
  let eigen := groessenklasseEigenDaten d
  match d.aggregierteKlasseMitPartnern with
  | none => none
  | some none => some eigen
  | some (some agg) =>
    if agg == eigen then
      some eigen
    else
      match d.mitgliedstaatWendetUnabhaengigkeitErwG16An with
      | some true => some eigen
      | some false => some agg
      | none => none

/-- Struktureigenschaft des Modells zu **Art. 2 Abs. 1 UAbs. 2 NIS-2**: Dokumentiert, dass
    `groessenklasseEigenDaten` das Feld `oeffentlicheBeteiligungMind25Prozent` bewusst nicht
    auswertet, um die Nichtanwendung von Art. 3 Abs. 4 des Anhangs der Empfehlung 2003/361/EG
    (z. B. bei kommunalen Stadtwerken) abzubilden (strukturelle Modelleigenschaft, kein
    eigenständiger Normkonflikt-Befund). -/
theorem art3_abs4_empfehlung_ohne_wirkung (d : UnternehmensDaten) :
    groessenklasseEigenDaten { d with oeffentlicheBeteiligungMind25Prozent := true } =
    groessenklasseEigenDaten { d with oeffentlicheBeteiligungMind25Prozent := false } := by
  rfl

/-- Hilfskonstruktor für eigenständige Unternehmensdaten (ohne Partner- oder Verbundzurechnung). -/
private def eigenstaendigeDaten (besch umsatz bilanz : Nat) : UnternehmensDaten :=
  { beschaeftigte := besch
    jahresumsatzEuro := umsatz
    jahresbilanzsummeEuro := bilanz
    oeffentlicheBeteiligungMind25Prozent := false
    aggregierteKlasseMitPartnern := some none
    mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }

/-- Beidseitige Schwellenwertgrenzen für **kleine Unternehmen** (`49`/`50` Beschäftigte,
    `10 000 000`/`10 000 001` EUR Umsatz und Bilanzsumme) nach Empfehlung 2003/361/EG Art. 2 Abs. 2. -/
theorem kmu_klein_beidseitige_grenzen :
    groessenklasseEigenDaten (eigenstaendigeDaten 49 10_000_000 10_000_000) = .kleinOderKleinst ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 50 10_000_000 10_000_000) = .mittel ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 49 10_000_001 10_000_000) = .kleinOderKleinst ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 49 10_000_000 10_000_001) = .kleinOderKleinst ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 49 10_000_001 10_000_001) = .mittel := by
  decide

/-- Beidseitige Schwellenwertgrenzen für **mittlere vs. große Unternehmen** (`249`/`250` Beschäftigte,
    `50 000 000`/`50 000 001` EUR Umsatz und `43 000 000`/`43 000 001` EUR Bilanzsumme) nach
    Empfehlung 2003/361/EG Art. 2 Abs. 1. -/
theorem kmu_mittel_gross_beidseitige_grenzen :
    groessenklasseEigenDaten (eigenstaendigeDaten 249 50_000_000 43_000_000) = .mittel ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 250 50_000_000 43_000_000) = .gross ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 249 50_000_000 43_000_001) = .mittel ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 249 50_000_001 43_000_000) = .mittel ∧
    groessenklasseEigenDaten (eigenstaendigeDaten 249 50_000_001 43_000_001) = .gross := by
  decide

/-! ## Einrichtungsarten, Ausnahmen und Klassifikation (Art. 2, Art. 3, Art. 6 Nr. 35) -/

/-- Ergebnis der Einordnung einer Einrichtung unter die NIS-2-Richtlinie (Art. 2 und Art. 3). -/
inductive EinrichtungsArt where
  /-- Wesentliche Einrichtung nach Art. 3 Abs. 1 (umfassende Ex-ante- und Ex-post-Aufsicht Art. 32,
      höherer Bußgeldrahmen Art. 34 Abs. 4). -/
  | wesentlich
  /-- Wichtige Einrichtung nach Art. 3 Abs. 2 (ausschließlich nachträgliche Aufsicht Art. 33,
      Bußgeldrahmen Art. 34 Abs. 5). -/
  | wichtig
  /-- Eigenständige Drittkategorie nach Art. 2 Abs. 4 i. V. m. Art. 3 Abs. 3 und Art. 27–28:
      Einrichtungen, die Domänennamen-Registrierungsdienste erbringen, stehen weder in Anhang I
      noch in Anhang II und sind daher weder wesentliche noch wichtige Einrichtungen i. S. d.
      Art. 3 Abs. 1–2 (unterliegen jedoch Art. 3 Abs. 3–4, Art. 26–28). -/
  | domaenennamenRegistrierungsdienstSonderregime
  /-- Nicht vom Anwendungsbereich der NIS-2-Richtlinie erfasst (einschließlich gesetzlicher
      Ausschlüsse nach Art. 2 Abs. 7, Abs. 10, Art. 6 Nr. 35). -/
  | nichtErfasst
  /-- Einordnung mangels geklärter Tatsachen, nationaler Umsetzungsentscheidungen oder
      Konzernzurechnung offen. -/
  | offen
deriving DecidableEq, Repr

/-- Mitgliedstaatliche Einzelfalleinstufung nach Art. 2 Abs. 2 Buchst. b–e i. V. m.
    Art. 3 Abs. 1 Buchst. e und Art. 3 Abs. 2 Satz 2. -/
inductive EinstufungArt2Abs2BbisE where
  | nichtEingestuft
  | alsWesentlichEingestuft
  | alsWichtigEingestuft
deriving DecidableEq, Repr

/-- Umfang einer mitgliedstaatlichen **Teilbefreiung nach Art. 2 Abs. 8** für sicherheits-,
    verteidigungs- oder strafverfolgungsbezogene Tätigkeiten oder Dienste („von den in Artikel 21
    oder 23 festgelegten Verpflichtungen in Bezug auf diese Tätigkeiten oder Dienste“).
    Anders als Art. 2 Abs. 7 und Art. 2 Abs. 10 handelt es sich ausdrücklich um keinen
    Vollausschluss aus der Richtlinie! -/
inductive TeilbefreiungArt2Abs8Umfang where
  | keine
  | nurArt21
  | nurArt23
  | art21UndArt23
deriving DecidableEq, Repr

/-- Vollständiger Sachverhalt zur Bestimmung des Anwendungsbereichs und der `EinrichtungsArt`
    nach Art. 2, Art. 3 und Art. 6 Nr. 35 NIS-2 (ohne versteckte Standardwerte). -/
structure GeltungsSachverhalt where
  datum : DatumZahl
  rolle : EinrichtungsRolle
  groessenDaten : Option UnternehmensDaten
  /-- Art. 2 Abs. 1: Erbringt die Einrichtung ihre Dienste in der Union oder übt sie ihre
      Tätigkeiten dort aus? -/
  erbringtDiensteOderTaetigkeitInUnion : Option Bool
  /-- Art. 6 Nr. 35: Gehört die öffentliche Stelle zu Justiz, Parlamenten oder Zentralbanken
      (gesetzlich aus dem Begriff „Einrichtung der öffentlichen Verwaltung“ ausgenommen)? -/
  istJustizParlamentOderZentralbank : Option Bool
  /-- Art. 2 Abs. 7: Einrichtung der öffentlichen Verwaltung in den Bereichen nationale Sicherheit,
      öffentliche Sicherheit, Verteidigung oder Strafverfolgung (Vollausschluss, vorbehaltlich
      Art. 2 Abs. 9 für Vertrauensdiensteanbieter). -/
  oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung : Option Bool
  /-- Art. 2 Abs. 8: Hat der Mitgliedstaat die Einrichtung in Bezug auf bestimmte Tätigkeiten oder
      Dienste im Bereich Sicherheit/Verteidigung/Strafverfolgung (oder ausschließliche Dienste für
      Art.-2-Abs.-7-Stellen) von den Verpflichtungen der **Art. 21 oder Art. 23** ausgenommen?
      (Teilbefreiung: lässt Einrichtungsstatus, Art. 3 Abs. 4, Art. 20, Art. 27 und Kapitel VII
      unberührt; greift nach Art. 2 Abs. 9 nicht für Vertrauensdiensteanbieter!) -/
  nationaleAusnahmeSicherheitArt2Abs8 : Option TeilbefreiungArt2Abs8Umfang
  /-- Art. 2 Abs. 10: Hat der Mitgliedstaat die Einrichtung gemäß **Art. 2 Abs. 4 DORA**
      (VO (EU) 2022/2554) vom Anwendungsbereich der DORA ausgenommen? -/
  doraArt2Abs4NationalAusgenommen : Option Bool
  /-- Art. 2 Abs. 3 i. V. m. Art. 3 Abs. 1 Buchst. f: Als kritische Einrichtung nach der
      CER-Richtlinie (EU) 2022/2557 eingestuft? -/
  istKritischeEinrichtungCER : Option Bool
  /-- Art. 2 Abs. 2 Buchst. b–e: Mitgliedstaatliche Einzelfalleinstufung (einziger Anbieter,
      wesentliche Störungsauswirkung, Systemrisiko oder nationale/regionale Kritikalität). -/
  einstufungArt2Abs2BbisE : Option EinstufungArt2Abs2BbisE
  /-- Art. 3 Abs. 1 Buchst. g: Vom Mitgliedstaat vor dem 16. 1. 2023 als Betreiber wesentlicher
      Dienste (NIS-1 / nationales Recht) eingestuft UND Mitgliedstaat sieht Übernahme als
      wesentliche Einrichtung vor? -/
  altBetreiberWesentlicherDiensteArt3Abs1g : Option Bool
  /-- Art. 2 Abs. 5: Hat der Mitgliedstaat die Richtlinie auf lokale öffentliche Verwaltung
      bzw. Bildungseinrichtungen erstreckt? -/
  mitgliedstaatNutztOptInArt2Abs5 : Option Bool
deriving DecidableEq, Repr

/-- Prüft die **Vollausschluss**-Tatbestände aus dem Anwendungsbereich der Richtlinie
    (**Art. 2 Abs. 7**, **Art. 2 Abs. 10**, **Art. 6 Nr. 35**).
    * **Art. 2 Abs. 8** gehört ausdrücklich **nicht** hierher: Er gewährt lediglich eine
      tätigkeitsbezogene Teilbefreiung von Art. 21 oder Art. 23 (`istBefreitVonArt21NachArt2Abs8`,
      `istBefreitVonArt23NachArt2Abs8`, `istTeilbefreitArt2Abs8`) und belässt die Einrichtung im
      Anwendungsbereich der Richtlinie!
    * **Art. 2 Abs. 9**: Der Vollausschluss des Art. 2 Abs. 7 greift **nicht**, wenn die
      Einrichtung als Vertrauensdiensteanbieter auftritt. -/
def istAusgeschlossenArt2 (s : GeltungsSachverhalt) : Ergebnis :=
  let ausDoraArt2Abs10 : Ergebnis := vonOption s.doraArt2Abs4NationalAusgenommen
  let ausJustizParlamentZentralbank : Ergebnis :=
    if s.rolle.istOeffentlicheVerwaltung then vonOption s.istJustizParlamentOderZentralbank
    else .nein
  let ausSicherheitAbs7 : Ergebnis :=
    if s.rolle.istVertrauensdiensteanbieter then
      -- Art. 2 Abs. 9: Abs. 7 findet keine Anwendung!
      .nein
    else if s.rolle.istOeffentlicheVerwaltung then
      vonOption s.oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung
    else
      .nein
  ergebnisOder ausDoraArt2Abs10 (ergebnisOder ausJustizParlamentZentralbank ausSicherheitAbs7)

/-- Prüft, ob die Einrichtung nach **Art. 2 Abs. 8** in Bezug auf die betrachteten Tätigkeiten oder
    Dienste von den **Risikomanagementpflichten nach Art. 21** teilbefreit ist (unter Beachtung
    der Rückausnahme für Vertrauensdiensteanbieter nach **Art. 2 Abs. 9**). -/
def istBefreitVonArt21NachArt2Abs8 (s : GeltungsSachverhalt) : Ergebnis :=
  if s.rolle.istVertrauensdiensteanbieter then
    -- Art. 2 Abs. 9: Abs. 8 findet keine Anwendung!
    .nein
  else
    match s.nationaleAusnahmeSicherheitArt2Abs8 with
    | some .nurArt21 | some .art21UndArt23 => .ja
    | some .keine | some .nurArt23 => .nein
    | none => .offen

/-- Prüft, ob die Einrichtung nach **Art. 2 Abs. 8** in Bezug auf die betrachteten Tätigkeiten oder
    Dienste von den **Meldepflichten nach Art. 23** teilbefreit ist (unter Beachtung der
    Rückausnahme für Vertrauensdiensteanbieter nach **Art. 2 Abs. 9**). -/
def istBefreitVonArt23NachArt2Abs8 (s : GeltungsSachverhalt) : Ergebnis :=
  if s.rolle.istVertrauensdiensteanbieter then
    -- Art. 2 Abs. 9: Abs. 8 findet keine Anwendung!
    .nein
  else
    match s.nationaleAusnahmeSicherheitArt2Abs8 with
    | some .nurArt23 | some .art21UndArt23 => .ja
    | some .keine | some .nurArt21 => .nein
    | none => .offen

/-- Prüft, ob überhaupt eine **Teilbefreiung nach Art. 2 Abs. 8** (von Art. 21 und/oder Art. 23)
    greift; bei Vertrauensdiensteanbietern kraft **Art. 2 Abs. 9** stets `.nein`. -/
def istTeilbefreitArt2Abs8 (s : GeltungsSachverhalt) : Ergebnis :=
  ergebnisOder (istBefreitVonArt21NachArt2Abs8 s) (istBefreitVonArt23NachArt2Abs8 s)

/-- Bestimmt die `EinrichtungsArt` nach Art. 2, Art. 3, Art. 6 Nr. 35 und Art. 41 Abs. 1 NIS-2.
    * Vor dem `18. 10. 2024` (Art. 41 Abs. 1 UAbs. 2) stets `.nichtErfasst`.
    * Ohne Diensteerbringung/Tätigkeit in der Union stets `.nichtErfasst` (bei `none` → `.offen`).
    * Bei einschlägigem Ausschluss (`istAusgeschlossenArt2 = .ja`) stets `.nichtErfasst`.
    * Bei unklarem Ausschluss (`istAusgeschlossenArt2 = .offen`) ehrlich `.offen`.
    * Domänennamen-Registrierungsdienste (Art. 2 Abs. 4) fallen, sofern nicht zugleich CER-kritisch,
      in die eigenständige Drittkategorie `.domaenennamenRegistrierungsdienstSonderregime`.
    * Qualifizierte Vertrauensdiensteanbieter, TLD-Namenregister, DNS-Anbieter, zentrale öffentliche
      Verwaltung und CER-kritische Einrichtungen sind unabhängig von ihrer Größe `.wesentlich`.
    * Nichtqualifizierte Vertrauensdiensteanbieter sind bei Größe `.gross` `.wesentlich`
      (Art. 3 Abs. 1 Buchst. a), bei `.mittel` oder `.kleinOderKleinst` hingegen `.wichtig`
      (Art. 2 Abs. 2 Buchst. a Ziff. ii i. V. m. Art. 3 Abs. 2)!
    * Elektronische Kommunikationsanbieter sind bei `.gross` und `.mittel` `.wesentlich`
      (Art. 3 Abs. 1 Buchst. a und c), bei `.kleinOderKleinst` hingegen `.wichtig`
      (Art. 2 Abs. 2 Buchst. a Ziff. i i. V. m. Art. 3 Abs. 2)! -/
def klassifiziereEinrichtung (s : GeltungsSachverhalt) : EinrichtungsArt :=
  if !nis2AnzuwendenAm s.datum then
    .nichtErfasst
  else
    match s.erbringtDiensteOderTaetigkeitInUnion with
    | some false => .nichtErfasst
    | none => .offen
    | some true =>
      match istAusgeschlossenArt2 s with
      | .ja => .nichtErfasst
      | .offen => .offen
      | .nein =>
        -- 1. Art. 2 Abs. 3 i. V. m. Art. 3 Abs. 1 Buchst. f: CER-kritische Einrichtungen sind
        --    unabhängig von Sektor und Größe stets wesentliche Einrichtungen.
        match s.istKritischeEinrichtungCER with
        | some true => .wesentlich
        | none => .offen
        | some false =>
          -- 2. Art. 3 Abs. 1 Buchst. g: Übernahme früherer NIS-1-Betreiber wesentlicher Dienste.
          match s.altBetreiberWesentlicherDiensteArt3Abs1g with
          | some true => .wesentlich
          | none => .offen
          | some false =>
            -- 3. Art. 2 Abs. 4: Domänennamen-Registrierungsdienste (eigenständige Drittkategorie).
            match s.rolle with
            | .domaenennamenRegistrierungsdienst =>
              .domaenennamenRegistrierungsdienstSonderregime
            | .qualifizierterVertrauensdiensteanbieter
            | .tldNamenregisterOderDnsAnbieter
            | .oeffentlicheVerwaltungZentralregierung =>
              -- Art. 3 Abs. 1 Buchst. b und d: unabhängig von der Größe stets wesentlich.
              .wesentlich
            | .oeffentlicheVerwaltungLokal
            | .bildungseinrichtung =>
              -- Art. 2 Abs. 5: nur bei nationalem Opt-in erfasst; ob wesentlich oder wichtig,
              -- regelt das nationale Umsetzungsrecht (daher bei Opt-in ehrlich .offen).
              match s.mitgliedstaatNutztOptInArt2Abs5 with
              | some false => .nichtErfasst
              | some true | none => .offen
            | .keinNis2Sektor => .nichtErfasst
            | .elektronischeKommunikation =>
              -- Art. 2 Abs. 2 Buchst. a Ziff. i (größenunabhängig erfasst),
              -- Art. 3 Abs. 1 Buchst. a (groß) & c (mittel) → wesentlich; klein → wichtig
              -- (vorbehaltlich Hochstufung nach Art. 2 Abs. 2 Buchst. b–e).
              match s.einstufungArt2Abs2BbisE with
              | some .alsWesentlichEingestuft => .wesentlich
              | none => .offen
              | some .nichtEingestuft | some .alsWichtigEingestuft =>
                match s.groessenDaten.bind bestimmeGroessenklasse with
                | some .gross | some .mittel => .wesentlich
                | some .kleinOderKleinst => .wichtig
                | none => .offen
            | .nichtQualifizierterVertrauensdiensteanbieter =>
              -- Art. 2 Abs. 2 Buchst. a Ziff. ii (größenunabhängig erfasst), aber NICHT in
              -- Art. 3 Abs. 1 Buchst. b! Daher nur bei Größe .gross (Art. 3 Abs. 1 Buchst. a)
              -- oder Art. 3 Abs. 1 Buchst. e wesentlich, sonst wichtig (Art. 3 Abs. 2).
              match s.einstufungArt2Abs2BbisE with
              | some .alsWesentlichEingestuft => .wesentlich
              | none => .offen
              | some .nichtEingestuft | some .alsWichtigEingestuft =>
                match s.groessenDaten.bind bestimmeGroessenklasse with
                | some .gross => .wesentlich
                | some .mittel | some .kleinOderKleinst => .wichtig
                | none => .offen
            | .oeffentlicheVerwaltungRegionalRisikobasiert
            | .sonstigeAnhangI .oeffentlicheVerwaltung =>
              -- Art. 2 Abs. 2 Buchst. f Ziff. ii: größenunabhängig erfasst. Art. 3 Abs. 1 Buchst. d
              -- nennt jedoch ausschließlich Ziff. i (Zentralregierung); Einrichtungen der
              -- öffentlichen Verwaltung sind keine „Unternehmen“ i. S. d. Empfehlung 2003/361/EG,
              -- sodass KMU-Schwellenwerte (Art. 3 Abs. 1 Buchst. a) hier nicht stillschweigend
              -- angewendet werden dürfen. Ohne ausdrückliche mitgliedstaatliche Einstufung nach
              -- Art. 3 Abs. 1 Buchst. e (Art. 2 Abs. 2 Buchst. b–e) bleibt die Einordnung
              -- (wesentlich vs. wichtig nach Art. 3 Abs. 2) ehrlich `.offen`.
              match s.einstufungArt2Abs2BbisE with
              | some .alsWesentlichEingestuft => .wesentlich
              | some .alsWichtigEingestuft | some .nichtEingestuft | none => .offen
            | .sonstigeAnhangI _ =>
              match s.einstufungArt2Abs2BbisE with
              | some .alsWesentlichEingestuft => .wesentlich
              | some .alsWichtigEingestuft =>
                -- Auch bei Einstufung als wichtig nach Buchst. b–e bleibt eine große
                -- Anhang-I-Einrichtung nach Art. 3 Abs. 1 Buchst. a wesentlich.
                match s.groessenDaten.bind bestimmeGroessenklasse with
                | some .gross => .wesentlich
                | some .mittel | some .kleinOderKleinst => .wichtig
                | none => .offen
              | some .nichtEingestuft =>
                match s.groessenDaten.bind bestimmeGroessenklasse with
                | some .gross => .wesentlich
                | some .mittel => .wichtig
                | some .kleinOderKleinst => .nichtErfasst
                | none => .offen
              | none => .offen
            | .sonstigeAnhangII _ =>
              -- Anhang II: Art. 3 Abs. 1 Buchst. a gilt NUR für Anhang I! Eine große
              -- Anhang-II-Einrichtung bleibt daher ohne Art.-3-Abs.-1-Sondertatbestand .wichtig.
              match s.einstufungArt2Abs2BbisE with
              | some .alsWesentlichEingestuft => .wesentlich
              | some .alsWichtigEingestuft => .wichtig
              | some .nichtEingestuft =>
                match s.groessenDaten.bind bestimmeGroessenklasse with
                | some .gross | some .mittel => .wichtig
                | some .kleinOderKleinst => .nichtErfasst
                | none => .offen
              | none => .offen

/-! ## Sektorspezifische Rechtsakte und Lex-specialis-Brücke zu DORA (Art. 4 NIS-2) -/

/-- Prüft die Gleichwertigkeitsvoraussetzungen eines sektorspezifischen Rechtsakts der Union nach
    Art. 4 Abs. 2 NIS-2 (Buchst. a Risikomanagement ODER Buchst. b Vorfallmeldung inkl.
    unmittelbarem Zugang für CSIRT/Behörden/zentrale Anlaufstellen). -/
def sektoraleGleichwertigkeitArt4Abs2
    (risikoGleichwertigArt21 : Option Bool)
    (direkterCsirtZugang : Option Bool)
    (meldungGleichwertigArt23 : Option Bool) : Ergebnis :=
  let buchstA := vonOption risikoGleichwertigArt21
  let buchstB := ergebnisUnd (vonOption direkterCsirtZugang) (vonOption meldungGleichwertigArt23)
  ergebnisOder buchstA buchstB

/-- Ergebnis der Konkurrenzprüfung zwischen NIS-2 (Art. 2 Abs. 10, Art. 4 Abs. 1–2) und DORA
    (VO (EU) 2022/2554, Art. 1 Abs. 2, Art. 2 Abs. 3–4, Art. 32 Abs. 8). -/
inductive VerhaeltnisNis2Dora where
  /-- Art. 4 Abs. 1 Satz 1 NIS-2 i. V. m. Art. 1 Abs. 2 DORA und ErwG 28: DORA verdrängt als
      *lex specialis* die einschlägigen NIS-2-Pflichten (Art. 21, 23, Kapitel VII). -/
  | doraVerdraengtNis2AlsLexSpecialis
  /-- **Art. 2 Abs. 10 NIS-2**: Durch nationale Ausübung des Art. 2 Abs. 4 DORA ausgenommene
      Stellen (CRD Art. 2 Abs. 5 Nr. 4–23) sind **doppelt befreit** — weder DORA noch NIS-2
      gelten! -/
  | doppelbefreiungWederDoraNochNis2Art2Abs10
  /-- Art. 4 Abs. 1 Satz 2 NIS-2: Das Unternehmen fällt nicht unter DORA (z. B. gesetzliche
      Ausnahme nach Art. 2 Abs. 3 DORA, nicht aber Art. 2 Abs. 4 DORA), sodass NIS-2 weiter gilt. -/
  | nis2GiltWeiterTrotzDoraAusnahmeArt2Abs3
  /-- Art. 32 Abs. 8 DORA i. V. m. Art. 32 Abs. 10 / Art. 33 Abs. 6 NIS-2: Als kritisch
      eingestufte IKT-Drittdienstleister (CTPP) unterliegen kumulativ beiden Regimen. -/
  | kumulativeAufsichtCtppUndNis2
  /-- Allein DORA anwendbar (Einrichtung fällt nicht unter NIS-2). -/
  | nurDora
  /-- Allein NIS-2 anwendbar (kein DORA-Anwendungsbereich). -/
  | nurNis2
  /-- Weder DORA noch NIS-2 anwendbar. -/
  | keinesVonBeiden
  /-- Mindestens eine Vorfrage bleibt offen. -/
  | offen
deriving DecidableEq, Repr

/-- Präzise Konkurrenzprüfung zwischen NIS-2 und DORA unter direkter Einbindung von
    `EuLawLean.DORA.ausnahmeArt2Abs4` und `EuLawLean.DORA.verhaeltnisZuNis2`:
    * Der Status einer mitgliedstaatlichen DORA-Ausnahme nach **Art. 2 Abs. 4 DORA** (und damit
      die Doppelbefreiung nach **Art. 2 Abs. 10 NIS-2**) wird **ausschließlich** aus
      `EuLawLean.DORA.ausnahmeArt2Abs4 doraSachv` abgeleitet und in `nis2Sachv` synchronisiert;
      eine widersprüchliche Doppel-Eingabe über `nis2Sachv.doraArt2Abs4NationalAusgenommen` ist
      damit strukturell ausgeschlossen.
    * Beide Module (`EuLawLean.DORA.verhaeltnisZuNis2` und `verhaeltnisNis2UndDora`) liefern in
      allen Fallgruppen (einschließlich Art. 2 Abs. 10 NIS-2) konsistente Ergebnisse. -/
def verhaeltnisNis2UndDora
    (lesart15 : EuLawLean.DORA.LesartEbavSchwelle15)
    (doraSachv : EuLawLean.DORA.GeltungsSachverhalt)
    (istEingestufterCtpp : Option Bool)
    (nis2Sachv : GeltungsSachverhalt) : VerhaeltnisNis2Dora :=
  let doraAus4 := EuLawLean.DORA.ausnahmeArt2Abs4 doraSachv
  let nis2Synchronisiert : GeltungsSachverhalt :=
    { nis2Sachv with doraArt2Abs4NationalAusgenommen := zuOption doraAus4 }
  let nis2Art := klassifiziereEinrichtung nis2Synchronisiert
  let nis2Relevant : Option Bool :=
    match nis2Art with
    | .wesentlich | .wichtig => some true
    | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => some false
    | .offen => none
  match EuLawLean.DORA.verhaeltnisZuNis2 lesart15 doraSachv istEingestufterCtpp nis2Relevant with
  | .doraLexSpecialisVerdraengtNis2 => .doraVerdraengtNis2AlsLexSpecialis
  | .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10 => .doppelbefreiungWederDoraNochNis2Art2Abs10
  | .nis2GiltWeiterWegenDoraAusnahme =>
    if !EuLawLean.DORA.doraZeitlichAnwendbar doraSachv.datum then
      .nurNis2
    else
      match doraSachv.kategorie with
      | .finanzunternehmen _ => .nis2GiltWeiterTrotzDoraAusnahmeArt2Abs3
      | _ => .nurNis2
  | .kumulativDoraCtppUndNis2 => .kumulativeAufsichtCtppUndNis2
  | .nurNis2KeineDirekteDoraCtppAufsicht => .nurNis2
  | .nurDoraKeinNis2 => .nurDora
  | .keinesVonBeiden => .keinesVonBeiden
  | .offen => .offen

/-! ## Territoriale Zuständigkeit, Hauptniederlassungs-Kaskade (Art. 26) und Art. 27 Abs. 1 -/

/-- Ist die Einrichtung eine der 11 in Art. 26 Abs. 1 Buchst. b genannten digitalen
    Einrichtungsarten mit One-Stop-Shop-Hauptniederlassungsprinzip?
    Beachte: **Vertrauensdiensteanbieter** gehören trotz ihrer Stellung in Anhang I Nr. 8
    ausdrücklich **nicht** zu dieser Liste! -/
inductive DigitaleEinrichtungArt26Abs1b where
  | dnsDiensteanbieter
  | tldNamenregister
  | domaenennamenRegistrierungsdienst
  | cloudComputingAnbieter
  | rechenzentrumsAnbieter
  | inhaltszustellnetzBetreiber
  | anbieterVerwalteterDienste
  | anbieterVerwalteterSicherheitsdienste
  | onlineMarktplatz
  | onlineSuchmaschine
  | sozialesNetzwerkPlattform
deriving DecidableEq, Repr

namespace DigitaleEinrichtungArt26Abs1b

def alle : List DigitaleEinrichtungArt26Abs1b :=
  [.dnsDiensteanbieter, .tldNamenregister, .domaenennamenRegistrierungsdienst,
   .cloudComputingAnbieter, .rechenzentrumsAnbieter, .inhaltszustellnetzBetreiber,
   .anbieterVerwalteterDienste, .anbieterVerwalteterSicherheitsdienste,
   .onlineMarktplatz, .onlineSuchmaschine, .sozialesNetzwerkPlattform]

theorem alle_laenge : alle.length = 11 := rfl
theorem alle_nodup : alle.Nodup := by decide

end DigitaleEinrichtungArt26Abs1b

/-- Angaben zur Bestimmung der Hauptniederlassung in der Union nach der dreistufigen Kaskade des
    Art. 26 Abs. 2 bzw. des EU-Vertreters nach Art. 26 Abs. 3. -/
structure HauptniederlassungDatenArt26 where
  /-- Stufe 1 (Art. 26 Abs. 2 Satz 1): Mitgliedstaat, in dem die Entscheidungen über
      Cybersicherheits-Risikomanagementmaßnahmen vorwiegend getroffen werden. -/
  msEntscheidungenRisikomanagement : Option Mitgliedstaat
  /-- Stufe 2 (Art. 26 Abs. 2 Satz 2): Mitgliedstaat, in dem die Cybersicherheitsmaßnahmen
      durchgeführt werden. -/
  msDurchfuehrungCybersicherheit : Option Mitgliedstaat
  /-- Stufe 3 (Art. 26 Abs. 2 Satz 3): Mitgliedstaat der EU-Niederlassung mit der höchsten
      Beschäftigtenzahl. -/
  msHoechsteBeschaeftigtenzahlEU : Option Mitgliedstaat
  /-- Besteht überhaupt eine Niederlassung in der Union? -/
  hatNiederlassungInUnion : Bool
  /-- Art. 26 Abs. 3: Mitgliedstaat eines benannten Vertreters in der Union (falls keine
      EU-Niederlassung besteht). -/
  msBenannterEuVertreter : Option Mitgliedstaat
  /-- Bietet die Einrichtung Dienste innerhalb der Union an? -/
  bietetDiensteInUnionAn : Bool
deriving DecidableEq, Repr

/-- Dreistufige Hauptniederlassungs-Kaskade nach Art. 26 Abs. 2. -/
def bestimmeHauptniederlassungArt26Abs2 (d : HauptniederlassungDatenArt26) : Option Mitgliedstaat :=
  if !d.hatNiederlassungInUnion then none
  else
    d.msEntscheidungenRisikomanagement
      <|> d.msDurchfuehrungCybersicherheit
      <|> d.msHoechsteBeschaeftigtenzahlEU

/-- Zuständigkeitsregime nach Art. 26 Abs. 1–3. -/
inductive ZustaendigkeitArt26 where
  /-- Art. 26 Abs. 1 Regelfall: jeder Mitgliedstaat einer Niederlassung (auch für
      Vertrauensdiensteanbieter). -/
  | niederlassungMs (ms : Mitgliedstaat)
  /-- Art. 26 Abs. 1 Buchst. a: jeder Mitgliedstaat, in dem elektronische Kommunikationsdienste
      erbracht werden. -/
  | ekommDienstleistungsort (msListe : List Mitgliedstaat)
  /-- Art. 26 Abs. 1 Buchst. b i. V. m. Abs. 2: One-Stop-Shop-Zuständigkeit der Hauptniederlassung. -/
  | oneStopShopHauptniederlassung (ms : Mitgliedstaat)
  /-- Art. 26 Abs. 3 Satz 3: Zuständigkeit des Mitgliedstaats des benannten EU-Vertreters. -/
  | oneStopShopEuVertreter (ms : Mitgliedstaat)
  /-- Art. 26 Abs. 3 Satz 4: Kein EU-Vertreter benannt → jeder Mitgliedstaat, in dem Dienste
      erbracht werden, kann rechtliche Schritte einleiten. -/
  | jederDienstleistungsMsOhneVertreter
  /-- Art. 26 Abs. 1 Buchst. c: Gründungsmitgliedstaat der Einrichtung der öffentlichen Verwaltung. -/
  | gruendungsstaatOeffentlicheVerwaltung (ms : Mitgliedstaat)
  /-- Nicht zuzuordnen oder fehlende Tatsachen. -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt die Zuständigkeit nach Art. 26 Abs. 1 Buchst. b, Abs. 2 und Abs. 3 für die 11
    One-Stop-Shop-Einrichtungsarten. -/
def zustaendigkeitOneStopShopArt26 (d : HauptniederlassungDatenArt26) : ZustaendigkeitArt26 :=
  if d.hatNiederlassungInUnion then
    match bestimmeHauptniederlassungArt26Abs2 d with
    | some ms => .oneStopShopHauptniederlassung ms
    | none => .offen
  else if d.bietetDiensteInUnionAn then
    match d.msBenannterEuVertreter with
    | some ms => .oneStopShopEuVertreter ms
    | none => .jederDienstleistungsMsOhneVertreter
  else
    .offen

/-- Lesarten zum deutschen Redaktionsfehler in **Art. 27 Abs. 1**:
    * Der deutsche konsolidierte Text `02022L2555-20221227` verweist auf Informationen „im Einklang
      mit **Artikel 4**“ (Art. 4 betrifft jedoch sektorspezifische Rechtsakte der Union!).
    * Die englische („*in accordance with paragraph 4*“) und französische („*conformément au
      paragraphe 4*“) Fassung verweisen korrekt auf **Art. 27 Abs. 4** (Weiterleitung durch die
      zentrale Anlaufstelle an die ENISA). -/
inductive LesartArt27Abs1Verweis where
  | wortlautDeArtikel4
  | korrigiertEnFrAbsatz4
deriving DecidableEq, Repr

/-- Prüft, ob für eine der 11 in **Art. 27 Abs. 1** genannten digitalen Einrichtungsarten die
    Übermittlungspflicht für das ENISA-Register nach **Art. 27 Abs. 2** dem Grunde nach besteht:
    * Greift für alle erfassten Einrichtungen (`.wesentlich`, `.wichtig` sowie die Drittkategorie
      `.domaenennamenRegistrierungsdienstSonderregime`).
    * Wird durch eine **Teilbefreiung nach Art. 2 Abs. 8** (die ausschließlich Art. 21 oder Art. 23
      betrifft) **nicht** aufgehoben! -/
def art27RegisterpflichtAnwendbar
    (s : GeltungsSachverhalt) (istArt27Einrichtung : Bool) : Ergebnis :=
  if !istArt27Einrichtung then
    .nein
  else
    match klassifiziereEinrichtung s with
    | .wesentlich | .wichtig | .domaenennamenRegistrierungsdienstSonderregime => .ja
    | .nichtErfasst => .nein
    | .offen => .offen

/-- Trifft der Verweis in Art. 27 Abs. 1 tatsächlich die Weiterleitungsnorm (Art. 27 Abs. 4)? -/
def art27Abs1VerweisTrifftWeiterleitung : LesartArt27Abs1Verweis → Bool
  | .wortlautDeArtikel4 => false
  | .korrigiertEnFrAbsatz4 => true

/-! ## Beweise, Gegenbeispiele und Strukturtheoreme -/

/-- Hilfssachverhalt nach Anwendungsbeginn (`18. 10. 2024`) ohne Ausschlüsse und ohne
    Sondereinstufung. -/
private def basisSachverhalt (r : EinrichtungsRolle) (d : Option UnternehmensDaten) :
    GeltungsSachverhalt :=
  { datum := datumAnwendungsbeginn
    rolle := r
    groessenDaten := d
    erbringtDiensteOderTaetigkeitInUnion := some true
    istJustizParlamentOderZentralbank := some false
    oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some false
    nationaleAusnahmeSicherheitArt2Abs8 := some .keine
    doraArt2Abs4NationalAusgenommen := some false
    istKritischeEinrichtungCER := some false
    einstufungArt2Abs2BbisE := some .nichtEingestuft
    altBetreiberWesentlicherDiensteArt3Abs1g := some false
    mitgliedstaatNutztOptInArt2Abs5 := some false }

/-- **Art. 2 Abs. 9**: Weder der Vollausschluss des Art. 2 Abs. 7 noch die Teilbefreiung des
    Art. 2 Abs. 8 (nationale Sicherheit, Verteidigung, Strafverfolgung) greifen jemals, wenn die
    Einrichtung als Vertrauensdiensteanbieter auftritt. -/
theorem art2_abs9_vertrauensdiensteanbieter_nicht_ausgenommen_durch_abs7_8
    (s : GeltungsSachverhalt)
    (hvda : s.rolle.istVertrauensdiensteanbieter = true)
    (hdora : s.doraArt2Abs4NationalAusgenommen = some false) :
    istAusgeschlossenArt2 s = .nein ∧ istTeilbefreitArt2Abs8 s = .nein := by
  have hoeff : s.rolle.istOeffentlicheVerwaltung = false := by
    cases h : s.rolle <;> simp [EinrichtungsRolle.istVertrauensdiensteanbieter,
      EinrichtungsRolle.istOeffentlicheVerwaltung, h] at hvda ⊢
  constructor
  · unfold istAusgeschlossenArt2
    simp [hvda, hoeff, hdora, vonOption, ergebnisOder]
  · simp [istTeilbefreitArt2Abs8, istBefreitVonArt21NachArt2Abs8,
      istBefreitVonArt23NachArt2Abs8, hvda, ergebnisOder]

/-- **Art. 2 Abs. 8 (Teilbefreiung) vs. Art. 2 Abs. 7 (Vollausschluss) und Art. 2 Abs. 9**:
    * Eine nach Art. 2 Abs. 8 teilbefreite Einrichtung (z. B. großer Cloud- oder Rechenzentrumsbetreiber
      mit verteidigungsbezogenen Diensten) ist **nicht** von der Richtlinie ausgeschlossen
      (`istAusgeschlossenArt2 = .nein`), behält ihren Status (`.wesentlich`) und bleibt der
      ENISA-Registerpflicht nach Art. 27 unterworfen — befreit sind ausschließlich die jeweiligen
      Pflichten nach Art. 21 und/oder Art. 23.
    * Eine Einrichtung der öffentlichen Verwaltung im Bereich nationale Sicherheit/Verteidigung
      (Art. 2 Abs. 7) ist hingegen vollständig ausgeschlossen (`.nichtErfasst`).
    * Ein qualifizierter Vertrauensdiensteanbieter bleibt nach Art. 2 Abs. 9 selbst bei erklärter
      Art.-2-Abs.-8-Befreiung nicht teilbefreit (`.nein`). -/
theorem art2_abs8_teilbefreiung_vs_abs7_vollausschluss :
    let gross := some (eigenstaendigeDaten 300 80_000_000 60_000_000)
    let cloudMitAbs8 :=
      { basisSachverhalt (.sonstigeAnhangI .digitaleInfrastruktur) gross with
        nationaleAusnahmeSicherheitArt2Abs8 := some .art21UndArt23 }
    let cloudNurArt23 :=
      { cloudMitAbs8 with nationaleAusnahmeSicherheitArt2Abs8 := some .nurArt23 }
    let oeffSicherheitAbs7 :=
      { basisSachverhalt .oeffentlicheVerwaltungZentralregierung none with
        oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some true }
    let qvdaMitAbs8 :=
      { basisSachverhalt .qualifizierterVertrauensdiensteanbieter gross with
        nationaleAusnahmeSicherheitArt2Abs8 := some .art21UndArt23 }
    istAusgeschlossenArt2 cloudMitAbs8 = .nein ∧
    klassifiziereEinrichtung cloudMitAbs8 = .wesentlich ∧
    art27RegisterpflichtAnwendbar cloudMitAbs8 true = .ja ∧
    istBefreitVonArt21NachArt2Abs8 cloudMitAbs8 = .ja ∧
    istBefreitVonArt23NachArt2Abs8 cloudMitAbs8 = .ja ∧
    istBefreitVonArt21NachArt2Abs8 cloudNurArt23 = .nein ∧
    istBefreitVonArt23NachArt2Abs8 cloudNurArt23 = .ja ∧
    istAusgeschlossenArt2 oeffSicherheitAbs7 = .ja ∧
    klassifiziereEinrichtung oeffSicherheitAbs7 = .nichtErfasst ∧
    istTeilbefreitArt2Abs8 qvdaMitAbs8 = .nein := by
  decide

/-- **Art. 2 Abs. 10**: Fällt eine Einrichtung in den räumlichen und
    zeitlichen Rahmen der NIS-2, ist sie bei mitgliedstaatlicher Ausnahme nach Art. 2 Abs. 4 DORA
    stets von NIS-2 ausgeschlossen (`.nichtErfasst`), selbst wenn sie sonst eine große Bank oder
    CER-Einrichtung wäre. -/
theorem art2_abs10_schliesst_nis2_bei_eu_taetigkeit_aus
    (s : GeltungsSachverhalt)
    (hzeit : nis2AnzuwendenAm s.datum = true)
    (heu : s.erbringtDiensteOderTaetigkeitInUnion = some true)
    (hdora4 : s.doraArt2Abs4NationalAusgenommen = some true) :
    klassifiziereEinrichtung s = .nichtErfasst := by
  have haus : istAusgeschlossenArt2 s = .ja := by
    simp [istAusgeschlossenArt2, hdora4, vonOption, ergebnisOder]
  simp [klassifiziereEinrichtung, hzeit, heu, haus]

/-- **Doppelbefreiung nach Art. 2 Abs. 10 NIS-2 i. V. m. Art. 2 Abs. 4 DORA (beidseitige
    Konsistenz zwischen `EuLawLean.DORA` und `EuLawLean.NIS2`)**:
    Ein Kreditinstitut aus Art. 2 Abs. 5 Nr. 4–23 CRD, das der Mitgliedstaat nach Art. 2 Abs. 4
    DORA ausnimmt, unterliegt weder DORA noch NIS-2 — sowohl `EuLawLean.DORA.verhaeltnisZuNis2`
    als auch `verhaeltnisNis2UndDora` liefern konsistent die Doppelbefreiung (auch wenn im
    `nis2Sachv` abweichend `doraArt2Abs4NationalAusgenommen := some false` stünde, weil der
    Art.-2-Abs.-4-Status einheitlich aus `DORA.ausnahmeArt2Abs4` abgeleitet wird). -/
theorem dora_art2_abs4_doppelbefreiung_gegenbeispiel :
    let doraSachv : EuLawLean.DORA.GeltungsSachverhalt :=
      { datum := 20250117
        kategorie := .finanzunternehmen .kreditinstitut
        groesse := some ⟨500, 100_000_000, 100_000_000⟩
        kleinerAifVerwalterArt3Abs2Aifmd := some false
        kleinesVersicherungsunternehmenArt4SolvII := some false
        ebavVersorgungsanwaerter := none
        mifidAusnahmeArt2Oder3 := some false
        postgiroamtArt2Abs5Nr3Crd := some false
        crdArt2Abs5Nr4Bis23Stelle := some true
        mitgliedstaatNutztArt2Abs4Ausnahme := some true
        betrifftGrundlegendeStaatsfunktionArt1Abs3 := some false }
    let nis2Sachv : GeltungsSachverhalt :=
      { basisSachverhalt (.sonstigeAnhangI .bankwesen) (some (eigenstaendigeDaten 500 100_000_000 100_000_000)) with
        datum := 20250117
        doraArt2Abs4NationalAusgenommen := some true }
    let nis2SachvWiderspruechlich : GeltungsSachverhalt :=
      { nis2Sachv with doraArt2Abs4NationalAusgenommen := some false }
    EuLawLean.DORA.doraAnwendbar .wortlautDeWenigerAls15 doraSachv = .nein ∧
    EuLawLean.DORA.verhaeltnisZuNis2 .wortlautDeWenigerAls15 doraSachv (some false) (some true) =
      .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10 ∧
    klassifiziereEinrichtung nis2Sachv = .nichtErfasst ∧
    verhaeltnisNis2UndDora .wortlautDeWenigerAls15 doraSachv (some false) nis2Sachv =
      .doppelbefreiungWederDoraNochNis2Art2Abs10 ∧
    verhaeltnisNis2UndDora .wortlautDeWenigerAls15 doraSachv (some false) nis2SachvWiderspruechlich =
      .doppelbefreiungWederDoraNochNis2Art2Abs10 := by
  decide

/-- Struktureigenschaft der Schnittstelle `verhaeltnisNis2UndDora`: Da der Art.-2-Abs.-4-DORA-Status
    stets einheitlich aus `EuLawLean.DORA.ausnahmeArt2Abs4` abgeleitet wird, können widersprüchliche
    Werte in `nis2Sachv.doraArt2Abs4NationalAusgenommen` das Ergebnis niemals verfälschen. -/
theorem verhaeltnis_nis2_dora_einheitliche_art2_abs4_quelle
    (lesart15 : EuLawLean.DORA.LesartEbavSchwelle15)
    (doraSachv : EuLawLean.DORA.GeltungsSachverhalt)
    (istCtpp : Option Bool)
    (nis2Sachv : GeltungsSachverhalt)
    (v1 v2 : Option Bool) :
    verhaeltnisNis2UndDora lesart15 doraSachv istCtpp
      { nis2Sachv with doraArt2Abs4NationalAusgenommen := v1 } =
    verhaeltnisNis2UndDora lesart15 doraSachv istCtpp
      { nis2Sachv with doraArt2Abs4NationalAusgenommen := v2 } := by
  rfl

/-- **Kontrast zu Art. 2 Abs. 10 — DORA-Art.-2-Abs.-3-Ausnahme vs. DORA-Lex-specialis**:
    * Ein reguläres großes CRR-Kreditinstitut ab `17. 01. 2025` fällt unter DORA und wird für
      Risikomanagement/Meldung/Aufsicht nach Art. 4 Abs. 1 Satz 1 NIS-2 durch DORA verdrängt.
    * Ein Postgiroamt nach Art. 2 Abs. 3 Buchst. f DORA (gesetzliche DORA-Ausnahme, KEIN Art. 2
      Abs. 4 DORA!) fällt hingegen nicht unter Art. 2 Abs. 10 NIS-2, sodass NIS-2 bei Einschlägigkeit
      nach Art. 4 Abs. 1 Satz 2 NIS-2 weitergilt. -/
theorem dora_lex_specialis_vs_art2_abs3_fortgeltung :
    let bankDora : EuLawLean.DORA.GeltungsSachverhalt :=
      { datum := 20250117
        kategorie := .finanzunternehmen .kreditinstitut
        groesse := some ⟨500, 100_000_000, 100_000_000⟩
        kleinerAifVerwalterArt3Abs2Aifmd := some false
        kleinesVersicherungsunternehmenArt4SolvII := some false
        ebavVersorgungsanwaerter := none
        mifidAusnahmeArt2Oder3 := some false
        postgiroamtArt2Abs5Nr3Crd := some false
        crdArt2Abs5Nr4Bis23Stelle := some false
        mitgliedstaatNutztArt2Abs4Ausnahme := some false
        betrifftGrundlegendeStaatsfunktionArt1Abs3 := some false }
    let postgiroDora : EuLawLean.DORA.GeltungsSachverhalt :=
      { bankDora with postgiroamtArt2Abs5Nr3Crd := some true }
    let nis2Bank : GeltungsSachverhalt :=
      { basisSachverhalt (.sonstigeAnhangI .bankwesen) (some (eigenstaendigeDaten 500 100_000_000 100_000_000)) with
        datum := 20250117 }
    verhaeltnisNis2UndDora .wortlautDeWenigerAls15 bankDora (some false) nis2Bank =
      .doraVerdraengtNis2AlsLexSpecialis ∧
    verhaeltnisNis2UndDora .wortlautDeWenigerAls15 postgiroDora (some false) nis2Bank =
      .nis2GiltWeiterTrotzDoraAusnahmeArt2Abs3 := by
  decide

/-- **Vertrauensdiensteanbieter-Spaltung (Art. 2 Abs. 2 Buchst. a Ziff. ii vs. Art. 3 Abs. 1 Buchst. b)**:
    * Qualifizierte Vertrauensdiensteanbieter sind unabhängig von ihrer Größe (auch als
      Kleinstunternehmen) stets `.wesentlich` — konsistent mit `EuLawLean.eIDAS.wesentlicheEinrichtung`.
    * Nichtqualifizierte Vertrauensdiensteanbieter sind zwar größenunabhängig erfasst, aber bei
      kleiner und mittlerer Größe nur `.wichtig`, und erst ab Großunternehmen (Art. 3 Abs. 1
      Buchst. a) `.wesentlich`. -/
theorem vertrauensdiensteanbieter_qualifiziert_vs_nichtqualifiziert :
    let klein := some (eigenstaendigeDaten 5 500_000 500_000)
    let mittel := some (eigenstaendigeDaten 100 20_000_000 20_000_000)
    let gross := some (eigenstaendigeDaten 300 60_000_000 50_000_000)
    klassifiziereEinrichtung (basisSachverhalt .qualifizierterVertrauensdiensteanbieter klein) = .wesentlich ∧
    EuLawLean.eIDAS.wesentlicheEinrichtung true .kleinst = .ja ∧
    klassifiziereEinrichtung (basisSachverhalt .nichtQualifizierterVertrauensdiensteanbieter klein) = .wichtig ∧
    klassifiziereEinrichtung (basisSachverhalt .nichtQualifizierterVertrauensdiensteanbieter mittel) = .wichtig ∧
    klassifiziereEinrichtung (basisSachverhalt .nichtQualifizierterVertrauensdiensteanbieter gross) = .wesentlich := by
  decide

/-- **Dreiteilung elektronischer Kommunikationsanbieter (Art. 2 Abs. 2 Buchst. a Ziff. i,
    Art. 3 Abs. 1 Buchst. a und c, Art. 3 Abs. 2)**:
    Kleinunternehmen → `.wichtig`; mittlere Unternehmen → `.wesentlich` (Art. 3 Abs. 1 Buchst. c);
    große Unternehmen → `.wesentlich` (Art. 3 Abs. 1 Buchst. a). -/
theorem ekomm_dreiteilung_klein_mittel_gross :
    let klein := some (eigenstaendigeDaten 49 10_000_000 10_000_000)
    let mittel := some (eigenstaendigeDaten 50 10_000_000 10_000_000)
    let gross := some (eigenstaendigeDaten 250 50_000_000 43_000_000)
    klassifiziereEinrichtung (basisSachverhalt .elektronischeKommunikation klein) = .wichtig ∧
    klassifiziereEinrichtung (basisSachverhalt .elektronischeKommunikation mittel) = .wesentlich ∧
    klassifiziereEinrichtung (basisSachverhalt .elektronischeKommunikation gross) = .wesentlich := by
  decide

/-- **Anhang I vs. Anhang II bei Großunternehmen und Schwellengrenze klein/mittel**:
    * Ein Großunternehmen aus Anhang I (z. B. Energie, 250 Beschäftigte) ist `.wesentlich`.
    * Ein mittleres Unternehmen aus Anhang I (249 Beschäftigte, 50 Mio. EUR) ist `.wichtig`.
    * Ein Kleinunternehmen aus Anhang I ohne Sondertatbestand (49 Beschäftigte, 10 Mio. EUR) ist `.nichtErfasst`.
    * Ein Großunternehmen aus Anhang II (z. B. Maschinenbau, 5 000 Beschäftigte) bleibt ohne
      Sondertatbestand nach Art. 3 Abs. 1 Buchst. e–g stets `.wichtig` (nie `.wesentlich`). -/
theorem anhangI_vs_anhangII_klassifikation :
    let klein := some (eigenstaendigeDaten 49 10_000_000 10_000_000)
    let mittel := some (eigenstaendigeDaten 249 50_000_000 43_000_000)
    let gross := some (eigenstaendigeDaten 250 50_000_000 43_000_000)
    let riese := some (eigenstaendigeDaten 5_000 1_000_000_000 800_000_000)
    klassifiziereEinrichtung (basisSachverhalt (.sonstigeAnhangI .energie) klein) = .nichtErfasst ∧
    klassifiziereEinrichtung (basisSachverhalt (.sonstigeAnhangI .energie) mittel) = .wichtig ∧
    klassifiziereEinrichtung (basisSachverhalt (.sonstigeAnhangI .energie) gross) = .wesentlich ∧
    klassifiziereEinrichtung (basisSachverhalt (.sonstigeAnhangII .verarbeitendesGewerbe) klein) = .nichtErfasst ∧
    klassifiziereEinrichtung (basisSachverhalt (.sonstigeAnhangII .verarbeitendesGewerbe) riese) = .wichtig := by
  decide

/-- **Domänennamen-Registrierungsdienste (Art. 2 Abs. 4 vs. Art. 3 Abs. 1–3)**:
    Registrare fallen unabhängig von ihrer Größe in die eigenständige Drittkategorie und sind
    mangels Nennung in Anhang I oder II weder wesentliche noch wichtige Einrichtungen. -/
theorem domaenenregistrar_drittkategorie_weder_wesentlich_noch_wichtig :
    let klein := some (eigenstaendigeDaten 3 200_000 100_000)
    let gross := some (eigenstaendigeDaten 500 80_000_000 60_000_000)
    klassifiziereEinrichtung (basisSachverhalt .domaenennamenRegistrierungsdienst klein) =
      .domaenennamenRegistrierungsdienstSonderregime ∧
    klassifiziereEinrichtung (basisSachverhalt .domaenennamenRegistrierungsdienst gross) =
      .domaenennamenRegistrierungsdienstSonderregime := by
  decide

/-- **Regionale öffentliche Verwaltung (Art. 2 Abs. 2 Buchst. f Ziff. ii vs. Art. 3 Abs. 1 Buchst. d)**:
    * Zentrale öffentliche Verwaltung (Ziff. i) ist nach Art. 3 Abs. 1 Buchst. d größenunabhängig
      stets `.wesentlich`.
    * Regionale öffentliche Verwaltung (Ziff. ii) ist kein „Unternehmen“ i. S. d. Empfehlung
      2003/361/EG; auch bei hohen Beschäftigten- oder Haushaltszahlen werden KMU-Schwellenwerte
      nicht stillschweigend angewendet, sondern die Einordnung bleibt ohne ausdrückliche
      mitgliedstaatliche Einstufung nach Art. 3 Abs. 1 Buchst. e–g ehrlich `.offen`. -/
theorem oeffentliche_verwaltung_zentral_vs_regional_keine_kmu_schwelle :
    let gross := some (eigenstaendigeDaten 1_000 500_000_000 500_000_000)
    klassifiziereEinrichtung (basisSachverhalt .oeffentlicheVerwaltungZentralregierung none) = .wesentlich ∧
    klassifiziereEinrichtung (basisSachverhalt .oeffentlicheVerwaltungRegionalRisikobasiert gross) = .offen ∧
    klassifiziereEinrichtung (basisSachverhalt .oeffentlicheVerwaltungRegionalRisikobasiert none) = .offen ∧
    klassifiziereEinrichtung { basisSachverhalt .oeffentlicheVerwaltungRegionalRisikobasiert none with
      einstufungArt2Abs2BbisE := some .alsWesentlichEingestuft } = .wesentlich := by
  decide

/-- **CER-kritische Einrichtungen (Art. 2 Abs. 3 i. V. m. Art. 3 Abs. 1 Buchst. f)** sind
    unabhängig von Sektor und Größe stets `.wesentlich`; **Justiz, Parlamente und Zentralbanken**
    (Art. 6 Nr. 35) sind als Einrichtungen der öffentlichen Verwaltung stets `.nichtErfasst`. -/
theorem cer_immer_wesentlich_und_justiz_ausgenommen :
    let klein := some (eigenstaendigeDaten 10 1_000_000 1_000_000)
    let cerFall :=
      { basisSachverhalt (.sonstigeAnhangII .lebensmittel) klein with
        istKritischeEinrichtungCER := some true }
    let justizFall :=
      { basisSachverhalt .oeffentlicheVerwaltungZentralregierung none with
        istJustizParlamentOderZentralbank := some true }
    klassifiziereEinrichtung cerFall = .wesentlich ∧
    klassifiziereEinrichtung justizFall = .nichtErfasst := by
  decide

/-- **Art. 26 Abs. 2–3 Hauptniederlassungs-Kaskade und Vertreterlosigkeit**:
    Stufe 1 (Entscheidungsort) schlägt Stufe 2 (Durchführungsort) und Stufe 3 (Beschäftigtenzahl);
    ohne EU-Niederlassung und ohne benannten Vertreter kann jeder Dienstleistungs-Mitgliedstaat
    vorgehen (Art. 26 Abs. 3 Satz 4). -/
theorem art26_kaskade_und_vertreter :
    let stufe1 : HauptniederlassungDatenArt26 :=
      { msEntscheidungenRisikomanagement := some .DE
        msDurchfuehrungCybersicherheit := some .IE
        msHoechsteBeschaeftigtenzahlEU := some .FR
        hatNiederlassungInUnion := true
        msBenannterEuVertreter := none
        bietetDiensteInUnionAn := true }
    let stufe2 : HauptniederlassungDatenArt26 :=
      { stufe1 with msEntscheidungenRisikomanagement := none }
    let stufe3 : HauptniederlassungDatenArt26 :=
      { stufe2 with msDurchfuehrungCybersicherheit := none }
    let drittlandMitVertreter : HauptniederlassungDatenArt26 :=
      { stufe3 with
        hatNiederlassungInUnion := false
        msBenannterEuVertreter := some .NL }
    let drittlandOhneVertreter : HauptniederlassungDatenArt26 :=
      { drittlandMitVertreter with msBenannterEuVertreter := none }
    zustaendigkeitOneStopShopArt26 stufe1 = .oneStopShopHauptniederlassung .DE ∧
    zustaendigkeitOneStopShopArt26 stufe2 = .oneStopShopHauptniederlassung .IE ∧
    zustaendigkeitOneStopShopArt26 stufe3 = .oneStopShopHauptniederlassung .FR ∧
    zustaendigkeitOneStopShopArt26 drittlandMitVertreter = .oneStopShopEuVertreter .NL ∧
    zustaendigkeitOneStopShopArt26 drittlandOhneVertreter = .jederDienstleistungsMsOhneVertreter := by
  decide

/-- Strukturelle Lesarten-Codierung zum deutschen Redaktionsfehler in **Art. 27 Abs. 1**:
    Dokumentiert die beiden in `LesartArt27Abs1Verweis` angelegten Textfassungs-Lesarten
    (deutscher Wortlaut „Artikel 4“ vs. EN/FR „*paragraph 4*“ / „*paragraphe 4*“ = Art. 27 Abs. 4;
    textbelegter Redaktionsfehler, kein eigenständiger Rechenbeweis). -/
theorem art27_abs1_redaktionsfehler_de_vs_en_fr :
    art27Abs1VerweisTrifftWeiterleitung .wortlautDeArtikel4 = false ∧
    art27Abs1VerweisTrifftWeiterleitung .korrigiertEnFrAbsatz4 = true := by
  decide

/-- Fehlende Tatsachen (z. B. ungeklärte Konzernzurechnung oder ungeklärte EU-Tätigkeit) liefern
    ehrlich `.offen`, niemals stillschweigend `.nichtErfasst` oder `.wesentlich`. -/
theorem fehlende_tatsachen_liefern_offen :
    let unklareKonzernDaten : UnternehmensDaten :=
      { beschaeftigte := 20
        jahresumsatzEuro := 2_000_000
        jahresbilanzsummeEuro := 2_000_000
        oeffentlicheBeteiligungMind25Prozent := false
        aggregierteKlasseMitPartnern := none
        mitgliedstaatWendetUnabhaengigkeitErwG16An := none }
    klassifiziereEinrichtung (basisSachverhalt (.sonstigeAnhangI .energie) (some unklareKonzernDaten)) = .offen ∧
    klassifiziereEinrichtung { basisSachverhalt (.sonstigeAnhangI .energie) none with
      erbringtDiensteOderTaetigkeitInUnion := none } = .offen := by
  decide

end EuLawLean.NIS2
