import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.ECommerce.GeltungUndHerkunftsland
import EuLawLean.DSA.Begriffe
import EuLawLean.AIAct.HochrisikoUndGPAI

/-!
# DSM-Urheberrechtsrichtlinie: Geltungsbereich, Legaldefinitionen, TDM- & Bildungsausnahmen und zeitliche Geltung (Art. 1–7, 24–31 RL (EU) 2019/790)

Rechtsakt: Richtlinie (EU) 2019/790 des Europäischen Parlaments und des Rates vom 17. April 2019
über das Urheberrecht und die verwandten Schutzrechte im digitalen Binnenmarkt und zur Änderung der
Richtlinien 96/9/EG und 2001/29/EG (DSM-RL).

Fassungen und Zitierkonvention:
* **Alle operativen Artikel der RL (EU) 2019/790** werden streng nach der konsolidierten Fassung
  vom **17. 5. 2019** (`02019L0790-20190517`) zitiert, die die einzige deutschsprachige
  Berichtigung im Amtsblatt (**Berichtigung `32019L0790R(02)`, ABl. L 259 vom 10. 10. 2019, S. 86**
  zu Art. 3 Abs. 1) bereits einarbeitet. (Die übrigen Berichtigungen `32019L0790R(01)` [HR] und
  `32019L0790R(03)` [IT] betreffen nicht die deutsche Sprachfassung; spätere Änderungen der
  RL (EU) 2019/790 existieren nicht.)
* **Erwägungsgründe (`ErwG`)** werden ausschließlich nach der Amtsblatt-Erstfassung ABl. L 130 vom
  17. 5. 2019, S. 92 (`32019L0790`) zitiert.
* **Cross-Act-Brücken:**
  - `EuLawLean.ECommerce.GeltungUndHerkunftsland` für den Begriff „Dienst der
    Informationsgesellschaft“ (Art. 2 Nr. 5 DSM-RL i. V. m. Art. 1 Abs. 1 Buchst. b RL (EU) 2015/1535).
  - `EuLawLean.DSA.Begriffe` für die formale Abgrenzung zwischen OCSSP (Art. 2 Nr. 6 DSM-RL) und
    Online-Plattformen (Art. 3 Buchst. i VO (EU) 2022/2065, `32022R2065`).
  - `EuLawLean.AIAct.HochrisikoUndGPAI` für die Verknüpfung von Art. 4 Abs. 3 DSM-RL (TDM-Vorbehalt)
    mit der Urheberrechtsstrategie für GPAI-Modelle nach Art. 53 Abs. 1 Buchst. c VO (EU) 2024/1689
    (`02024R1689-20260727`; ErwG 106 KI-VO als externer Primärbeleg zur extraterritorialen Wirkung).

Zentrale Text- und Systembefunde in diesem Modul:
* **Art. 1 Abs. 2 vs. Art. 17 Abs. 3 i. V. m. ErwG 65 (Unberührtheitsklausel vs. Ausschluss des
  Art. 14 RL 2000/31/EG):**
  Art. 1 Abs. 2 erklärt, dass die Richtlinie „[m]it Ausnahme der in Artikel 24 genannten Fälle“ die
  bestehenden Richtlinien — ausdrücklich einschließlich der **Richtlinie 2000/31/EG** — „unberührt“
  lässt und „in keiner Weise“ beeinträchtigt. Art. 24 ändert jedoch allein RL 96/9/EG und
  RL 2001/29/EG, während **Art. 17 Abs. 3 UAbs. 1** (bestätigt durch **ErwG 65**) das
  Hosting-Privileg des Art. 14 Abs. 1 RL 2000/31/EG (ab 17. 2. 2024 umgeleitet auf Art. 6 Abs. 1
  DSA nach Art. 89 Abs. 2 VO (EU) 2022/2065) für OCSSP-Wiedergabehandlungen ausdrücklich
  ausschließt. Materielle Auslegung ist durch Art. 17 Abs. 3 und ErwG 65 geklärt (*lex specialis*);
  `LesartArt1Abs2VsArt17Abs3.wortlautArt1Abs2NurArt24` dient allein als verworfener
  Wortlaut-Gegenstand zur formalen Textbefund-Dokumentation.
* **Art. 3 Abs. 1 vs. Art. 4 Abs. 1 (Computerprogramm-Asymmetrie im TDM-Recht):**
  Art. 4 Abs. 1 (allgemeines TDM mit Opt-out-Vorbehalt) erfasst ausdrücklich auch
  **Art. 4 Abs. 1 Buchst. a und b RL 2009/24/EG** (Computerprogramme). In **Art. 3 Abs. 1**
  (zwingendes, nicht abdingbares Forschungs-TDM ohne Opt-out) fehlt RL 2009/24/EG dagegen völlig!
  Forschungsorganisationen können sich beim TDM an Computerprogrammen daher nicht auf das
  opt-out-feste Art.-3-Privileg stützen, sondern fallen auf Art. 4 (mit Opt-out und ohne
  Art.-7-Abs.-1-Schutz) zurück.
* **Art. 4 Abs. 3 i. V. m. ErwG 18 (Sprachfassungsabweichung zur Maschinenlesbarkeit online):**
  22 von 24 amtlichen Sprachfassungen von **ErwG 18** machen maschinenlesbare Mittel bei online
  öffentlich zugänglichen Inhalten zur *einzig* angemessenen Form eines TDM-Vorbehalts (etwa **EN**
  „should **only** be considered appropriate“, **FR** „ne … que“, **IT** „solo“, **NL** „enkel“,
  **PL** „wyłącznie“); allein **DE** und **LT** lassen das einschränkende „nur“ weg. Zudem nennt
  ErwG 18 ausdrücklich „Geschäftsbedingungen einer Website oder eines Dienstes“, sodass die
  Einordnung eines bloßen Fließtext-Vorbehalts in Website-AGB umstritten ist (LG Hamburg vs. OLG
  Hamburg, Urt. v. 10. 12. 2025, 5 U 104/24 [*LAION*]; Revision BGH I ZR 281/25 anhängig).
* **Art. 4 Abs. 3 DSM-RL ↔ Art. 53 Abs. 1 Buchst. c KI-VO (AI Act) & ErwG 106 KI-VO:**
  Während das Urheberrecht (Art. 4 Abs. 3 DSM-RL) dem Territorialitätsprinzip unterliegt, verlangt
  Art. 53 Abs. 1 Buchst. c KI-VO von allen Anbietern von GPAI-Modellen (auch Open-Source-Modellen
  ohne systemisches Risiko, vgl. Art. 53 Abs. 2 KI-VO) ab 2. 8. 2025 (bzw. 2. 8. 2027 für Altmodelle
  nach Art. 111 Abs. 3 KI-VO) eine Strategie zur Einhaltung von Art.-4-Abs.-3-Vorbehalten — nach
  ErwG 106 KI-VO unabhängig vom Trainingsort (`LesartAiActTrainingAusserhalbEu`).
* **Art. 7 Abs. 1 Unabdingbarkeitsgrenze und Art. 5 Abs. 2:** Vertragsbestimmungen, die den
  Ausnahmen der Art. 3, 5 und 6 zuwiderlaufen, sind zwingend nicht durchsetzbar (`.nein`).
  **Art. 4** fehlt in Art. 7 Abs. 1 (folgerichtig wegen Art. 4 Abs. 3; ErwG 18 nennt Verträge als
  Form des Vorbehalts), weshalb das Unionsrecht zur vertraglichen Durchsetzbarkeit schweigt
  (`.offen`). In **Art. 5 Abs. 2** bewahrt die Formel „Unbeschadet des Artikels 7 Absatz 1“ gerade
  die Unabdingbarkeit im verbleibenden Anwendungsbereich des Art. 5 Abs. 1 (`.nein`); soweit ein
  Mitgliedstaat den Lizenzvorrang nach Art. 5 Abs. 2 aktiviert und geeignete Lizenzen leicht
  verfügbar sind, greift Art. 5 Abs. 1 nicht ein, und die vertragliche Durchsetzbarkeit richtet sich
  nach nationalem Recht (`.offen`).

Rechtsprechungsstand & Prüftermine:
* **OLG Hamburg, Urt. v. 10. 12. 2025, 5 U 104/24 (*LAION*):** Ein TDM-Nutzungsvorbehalt in bloßer
  natürlicher Sprache genügte bei online veröffentlichten Inhalten nicht den Anforderungen an
  Maschinenlesbarkeit nach Art. 4 Abs. 3 / § 44b Abs. 3 UrhG.
* **`Prüftermin` zu Art. 4 Abs. 3 (BGH I ZR 281/25 & EuGH Rs. C-250/25 *Like Company*):**
  Die Revision gegen OLG Hamburg 5 U 104/24 ist beim BGH unter **I ZR 281/25** anhängig (mündliche
  Verhandlung am 3. 9. 2026; EuGH-Vorlage möglich). Beim EuGH ist zudem **Rs. C-250/25 (*Like
  Company*)** anhängig (die Schlussanträge vom 3. 11. 2026 empfehlen, die Vorlagefragen zum
  LLM-Training als unzulässig zu behandeln, und ordnen das Training nur hilfsweise grundsätzlich
  Art. 4 zu). Nach Entscheidung von BGH/EuGH sind `LesartOnlineOptOutArt4Abs3` und die Bewertung
  von Website-AGB erneut zu prüfen.

Lesarten (und Textbefund-Kontrast):
* `LesartArt1Abs2VsArt17Abs3` *(Textbefund-Kontrast, keine offene Auslegungslesart)*:
  - `lexSpecialisArt17Abs3VerdrangtArt14`: **Verbindliche systematische Auslegung** (Art. 17 Abs. 3
    UAbs. 1 i. V. m. ErwG 65) — Art. 17 Abs. 3 verdrängt als *lex specialis* Art. 14 Abs. 1
    RL 2000/31/EG (heute Art. 6 Abs. 1 DSA), obwohl Art. 1 Abs. 2 nur Art. 24 als Ausnahme nennt.
  - `wortlautArt1Abs2NurArt24`: **Durch Art. 17 Abs. 3 UAbs. 1 und ErwG 65 verworfener isolierter
    Wortlaut-Gegenstand** des Art. 1 Abs. 2 — dient allein der formalen Textbefund-Dokumentation
    (analog `KlauselRL.LesartBindendeVorschriften.nurZwingendWortlaut`), nicht als offene
    gleichrangige Auslegungslesart.
* `LesartOnlineOptOutArt4Abs3`:
  - `erwg18MaschinenlesbarErforderlich`: Gestützt auf die **22 übrigen amtlichen Sprachfassungen**
    des ErwG 18 (EN „should **only** be considered appropriate“, FR „ne … que“, IT „solo“,
    NL „enkel“, PL „wyłącznie“ — gegenüber dem Fehlen von „nur“ in DE und LT) sowie OLG Hamburg
    5 U 104/24 (*LAION*) ist bei online öffentlich zugänglichen Inhalten ein nicht-maschinenlesbarer
    Vorbehalt nicht angemessen.
  - `wortlautEtwaMaschinenlesbarOffen`: Am offenen Wortlaut des Art. 4 Abs. 3 („etwa mit
    maschinenlesbaren Mitteln“) sowie an der ausdrücklichen Nennung von „Geschäftsbedingungen einer
    Website“ in ErwG 18 orientierte Gegenposition — ob ein ausdrücklicher Fließtext-Vorbehalt
    (insbesondere in Website-AGB) angemessen ist, bleibt streitig und einzelfallabhängig (`.offen`;
    vgl. LG/OLG Hamburg, BGH I ZR 281/25 anhängig).
* `LesartAiActTrainingAusserhalbEu`:
  - `erwg106ExtraterritorialeCompliancePflicht`: Bei Inverkehrbringen des GPAI-Modells in der Union
    bindet Art. 53 Abs. 1 Buchst. c KI-VO i. V. m. ErwG 106 KI-VO auch Trainingshandlungen außerhalb
    der Union an den Art.-4-Abs.-3-Vorbehalt.
  - `territorialNurEuTdm`: Streng urheberrechtlich-territoriale Betrachtung allein nach Art. 4
    DSM-RL ohne KI-VO-Marktzugangsbindung.

Modelliert:
* **Art. 1 Abs. 1–2:** Gegenstand, Unberührtheitsklausel für sieben bestehende Richtlinien und
  Spannungsverhältnis zu Art. 17 Abs. 3.
* **Art. 2 Nr. 1–6:** Sämtliche sechs Legaldefinitionen (Forschungsorganisation mit
  Gewinnausschluss/Reinvestition/öffentlichem Auftrag und Ausschluss bevorzugten Zugangs bei
  bestimmendem Einfluss, TDM, Einrichtung des Kulturerbes, Presseveröffentlichung inkl.
  Wissenschaftsjournal-Ausschluss, Dienst der Informationsgesellschaft mit E-Commerce-Brücke,
  OCSSP mit Positiv- und vollständiger 7-Punkte-Negativliste sowie DSA-Abgrenzung).
* **Art. 3 Abs. 1–4:** Wissenschaftliches TDM (Begünstigte, rechtmäßiger Zugang,
  Schutzrechtskatalog ohne RL 2009/24/EG, sichere Aufbewahrung, verhältnismäßige
  Sicherheitsmaßnahmen der Rechteinhaber).
* **Art. 4 Abs. 1–4:** Allgemeines TDM (einschl. RL 2009/24/EG Art. 4 Abs. 1 Buchst. a–b,
  Aufbewahrungsdauer, ausdrücklicher Rechtevorbehalt / Opt-out mit Online-Lesart, Unberührtheit
  des Art. 3) samt Cross-Act-Brücke zu `EuLawLean.AIAct.gpaiPflichtGilt`.
* **Art. 5 Abs. 1–4:** Digitaler und grenzüberschreitender Unterricht (Zweckbindung, gesicherte
  elektronische Umgebung, Quellenangabe, mitgliedstaatliche Lizenzvorrang-Option Abs. 2,
  Ursprungslandfiktion Abs. 3, fakultativer gerechter Ausgleich Abs. 4).
* **Art. 6:** Erhaltung des Kulturerbes (dauerhafte Sammlung, Format- und Medienunabhängigkeit,
  Notwendigkeitsgrenze).
* **Art. 7 Abs. 1–2:** Unabdingbarkeit der Art. 3, 5 und 6 (ohne Art. 4), Dreistufentest nach
  Art. 5 Abs. 5 RL 2001/29/EG und Vorrang gegenüber technischen Schutzmaßnahmen nach Art. 6 Abs. 4
  UAbs. 1, 3 und 5 RL 2001/29/EG.
* **Art. 25, Art. 26 Abs. 1–2, Art. 27, Art. 29 Abs. 1, Art. 30 Abs. 1, Art. 31:** Zeitliche
  Geltung, Bestandsschutz vor dem 7. 6. 2021, Übergangsstichtag 7. 6. 2022 und Prüfungsfristen.

Nicht modelliert:
* Einzelne nationale Umsetzungsgesetze (z. B. deutsches UrhG §§ 44b, 60a–60h, UrhDaG), nationale
  Regelungen zu gerechtem Ausgleich nach Art. 5 Abs. 4 sowie bewährte Vorgehensweisen nach
  Art. 3 Abs. 4.
* Technische Durchsetzung des Art. 6 Abs. 4 RL 2001/29/EG (Verfahren gegenüber Rechteinhabern bei
  DRM-Sperren) und die konkreten Wertungen unbestimmter Begriffe („rechtmäßiger Zugang“,
  „bestimmender Einfluss“, „große Menge“, „angemessene Sicherheitsvorkehrungen“, Dreistufentest):
  diese gehen konsequent als `Ergebnis` (`.ja` / `.nein` / `.offen`) ein.
-/

namespace EuLawLean.DSM

open EuLawLean

/-- Richtlinie (EU) 2019/790 (DSM-Urheberrechtsrichtlinie) in der konsolidierten Fassung vom
    17. 5. 2019 (inkl. deutschsprachiger Berichtigung ABl. L 259 vom 10. 10. 2019, S. 86). -/
def dsmRL : Rechtsakt where
  celex := "02019L0790-20190517"
  kurz := "DSM-RL"
  titel := "Richtlinie (EU) 2019/790 über das Urheberrecht und die verwandten Schutzrechte im digitalen Binnenmarkt"
  fassung := "Konsolidierte Fassung vom 17. 5. 2019 (inkl. Berichtigung ABl. L 259 vom 10. 10. 2019, S. 86 zu Art. 3 Abs. 1); Erwägungsgründe aus Erstfassung 32019L0790"

/-- Amtsblatt-Erstfassung der RL (EU) 2019/790 (ABl. L 130 vom 17. 5. 2019, S. 92), herangezogen
    ausschließlich für Erwägungsgründe. -/
def dsmRLErstfassung : Rechtsakt where
  celex := "32019L0790"
  kurz := "DSM-RL (Erstfassung)"
  titel := "Richtlinie (EU) 2019/790 über das Urheberrecht und die verwandten Schutzrechte im digitalen Binnenmarkt"
  fassung := "Amtsblattfassung ABl. L 130 vom 17. 5. 2019, S. 92 (für Erwägungsgründe)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche im DSM-Paket. -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Kleene-Logik auf `EuLawLean.Ergebnis` -/

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale: ein `.nein` entscheidet,
    ansonsten bewahrt `.offen` die Offenheit. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale: ein `.ja` entscheidet,
    ansonsten bewahrt `.offen` die Offenheit. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation: `.offen` bleibt `.offen`. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konjunktion über eine Liste von Ergebnissen. -/
def ergebnisAlle : List Ergebnis → Ergebnis
  | [] => .ja
  | x :: xs => ergebnisUnd x (ergebnisAlle xs)

/-- Umwandlung eines eindeutigen Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

theorem ergebnisNicht_invol (a : Ergebnis) :
    ergebnisNicht (ergebnisNicht a) = a := by
  cases a <;> rfl

/-! ## Wörtliche Zitate — Operative Artikel (`02019L0790-20190517`) -/

def art1_1 : Zitat := zitat "02019L0790-20190517" "Art. 1 Abs. 1"
  "Mit dieser Richtlinie werden Vorschriften mit dem Ziel der weiteren Harmonisierung des \
  Unionsrechts auf dem Gebiet des Urheberrechts und der verwandten Schutzrechte im Rahmen des \
  Binnenmarkts unter besonderer Berücksichtigung der digitalen und grenzüberschreitenden Nutzung \
  geschützter Inhalte festgelegt. Außerdem enthält sie Vorschriften zu Ausnahmen und Beschränkungen \
  des Urheberrechts und verwandter Schutzrechte und zur Erleichterung der Lizenzvergabe sowie \
  Vorschriften, mit denen das Ziel verfolgt wird, das ordnungsgemäße Funktionieren des Marktes für \
  die Verwertung von Werken und sonstigen Schutzgegenständen sicherzustellen."

def art1_2 : Zitat := zitat "02019L0790-20190517" "Art. 1 Abs. 2"
  "Mit Ausnahme der in Artikel 24 genannten Fälle lässt diese Richtlinie die bereits bestehenden \
  Vorschriften, die in den einschlägigen geltenden Richtlinien, insbesondere in den Richtlinien \
  96/9/EG, 2000/31/EG, 2001/29/EG, 2006/115/EG, 2009/24/EG, 2012/28/EU und 2014/26/EU, festgelegt \
  sind, unberührt und beeinträchtigt sie in keiner Weise."

def art2_1 : Zitat := zitat "02019L0790-20190517" "Art. 2 Nr. 1"
  "„Forschungsorganisation“ bezeichnet eine Hochschule einschließlich ihrer Bibliotheken, ein \
  Forschungsinstitut oder eine sonstige Einrichtung, deren vorrangiges Ziel die wissenschaftliche \
  Forschung oder die Lehrtätigkeit — auch in Verbindung mit wissenschaftlicher Forschung — ist, die \
  a) in ihrer Tätigkeit nicht gewinnorientiert ist oder alle Gewinne in ihre wissenschaftliche \
  Forschung reinvestiert, oder b) im Rahmen eines von einem Mitgliedstaat anerkannten Auftrags im \
  öffentlichen Interesse tätig ist, wobei kein Unternehmen, das einen bestimmenden Einfluss auf \
  diese Organisation hat, bevorzugten Zugang zu den Ergebnissen der wissenschaftlichen Forschung \
  erhält."

def art2_2 : Zitat := zitat "02019L0790-20190517" "Art. 2 Nr. 2"
  "„Text und Data Mining“ bezeichnet eine Technik für die automatisierte Analyse von Texten und \
  Daten in digitaler Form, mit deren Hilfe Informationen unter anderem — aber nicht ausschließlich \
  — über Muster, Trends und Korrelationen gewonnen werden können."

def art2_3 : Zitat := zitat "02019L0790-20190517" "Art. 2 Nr. 3"
  "„Einrichtung des Kulturerbes“ bezeichnet eine öffentlich zugängliche Bibliothek oder Museum, \
  Archiv oder eine im Bereich des Film- oder Tonerbes tätige Einrichtung."

def art2_4 : Zitat := zitat "02019L0790-20190517" "Art. 2 Nr. 4"
  "„Presseveröffentlichung“ bezeichnet eine Sammlung, die hauptsächlich aus literarischen Werken \
  journalistischer Art besteht, aber auch sonstige Werke oder sonstige Schutzgegenstände enthalten \
  kann, und die a) in einer unter einem einheitlichen Titel periodisch erscheinenden oder \
  regelmäßig aktualisierten Veröffentlichung, etwa Zeitungen oder Magazinen von allgemeinem oder \
  besonderem Interesse, eine Einzelausgabe darstellt; b) dem Zweck dient, die Öffentlichkeit über \
  Nachrichten oder andere Themen zu informieren und c) unabhängig vom Medium auf Initiative eines \
  Diensteanbieters unter seiner redaktionellen Verantwortung und Aufsicht veröffentlicht wird. \
  Periodika, die für wissenschaftliche oder akademische Zwecke verlegt werden, etwa \
  Wissenschaftsjournale, sind keine Presseveröffentlichungen im Sinne dieser Richtlinie."

def art2_5 : Zitat := zitat "02019L0790-20190517" "Art. 2 Nr. 5"
  "„Dienst der Informationsgesellschaft“ bezeichnet eine Dienstleistung im Sinne des Artikels 1 \
  Absatz 1 Buchstabe b der Richtlinie (EU) 2015/1535."

def art2_6_uabs1 : Zitat := zitat "02019L0790-20190517" "Art. 2 Nr. 6 UAbs. 1"
  "„Diensteanbieter für das Teilen von Online-Inhalten“ bezeichnet den Anbieter eines Dienstes der \
  Informationsgesellschaft, bei dem der Hauptzweck bzw. einer der Hauptzwecke darin besteht, eine \
  große Menge an von seinen Nutzern hochgeladenen, urheberrechtlich geschützten Werken oder \
  sonstigen Schutzgegenständen zu speichern und der Öffentlichkeit Zugang hierzu zu verschaffen, \
  wobei dieser Anbieter diese Inhalte organisiert und zum Zwecke der Gewinnerzielung bewirbt."

def art2_6_uabs2 : Zitat := zitat "02019L0790-20190517" "Art. 2 Nr. 6 UAbs. 2"
  "Anbieter von Diensten, etwa nicht gewinnorientierte Online-Enzyklopädien, nicht \
  gewinnorientierte bildungsbezogene und wissenschaftliche Repositorien, Entwicklungs- und \
  Weitergabeplattformen für quelloffene Software, Anbieter elektronischer Kommunikationsdienste im \
  Sinne der Richtlinie (EU) 2018/1972, Online-Marktplätze, zwischen Unternehmen erbrachte \
  Cloud-Dienste sowie Cloud-Dienste, die ihren Nutzern das Hochladen von Inhalten für den \
  Eigengebrauch ermöglichen, sind keine Diensteanbieter für das Teilen von Online-Inhalten im Sinne \
  dieser Richtlinie."

def art3_1 : Zitat := zitat "02019L0790-20190517" "Art. 3 Abs. 1"
  "Die Mitgliedstaaten sehen eine Ausnahme von den in Artikel 5 Buchstabe a und Artikel 7 Absatz 1 \
  der Richtlinie 96/9/EG, Artikel 2 der Richtlinie 2001/29/EG, und Artikel 15 Absatz 1 der \
  vorliegenden Richtlinie festgelegten Rechten für Vervielfältigungen und Entnahmen vor, die durch \
  Forschungsorganisationen und Einrichtungen des Kulturerbes vorgenommen werden, um für Zwecke der \
  wissenschaftlichen Forschung Text und Data Mining von Werken oder sonstigen Schutzgegenständen, \
  zu denen sie rechtmäßig Zugang haben, durchzuführen."

def art3_2 : Zitat := zitat "02019L0790-20190517" "Art. 3 Abs. 2"
  "Vervielfältigungen und Entnahmen von Werken oder sonstigen Schutzgegenständen, die gemäß \
  Absatz 1 angefertigt wurden, sind mit angemessenen Sicherheitsvorkehrungen zu speichern und dürfen \
  zum Zwecke der wissenschaftlichen Forschung, auch zur Überprüfung wissenschaftlicher \
  Erkenntnisse, aufbewahrt werden."

def art3_3 : Zitat := zitat "02019L0790-20190517" "Art. 3 Abs. 3"
  "Die Rechteinhaber müssen Maßnahmen durchführen können, um die Sicherheit und Integrität der \
  Netze und Datenbanken zu wahren, in denen die Werke oder sonstigen Schutzgegenstände gespeichert \
  sind. Diese Maßnahmen dürfen über das für die Verwirklichung dieses Ziels Notwendige nicht \
  hinausgehen."

def art4_1 : Zitat := zitat "02019L0790-20190517" "Art. 4 Abs. 1"
  "Für zum Zwecke des Text und Data Mining vorgenommene Vervielfältigungen und Entnahmen von \
  rechtmäßig zugänglichen Werken und sonstigen Schutzgegenständen sehen die Mitgliedstaaten eine \
  Ausnahme oder Beschränkung von den Rechten vor, die in Artikel 5 Buchstabe a und Artikel 7 \
  Absatz 1 der Richtlinie 96/9/EG, Artikel 2 der Richtlinie 2001/29/EG, Artikel 4 Absatz 1 \
  Buchstaben a und b der Richtlinie 2009/24/EG und Artikel 15 Absatz 1 der vorliegenden Richtlinie \
  niedergelegt sind."

def art4_2 : Zitat := zitat "02019L0790-20190517" "Art. 4 Abs. 2"
  "Vervielfältigungen und Entnahmen nach Absatz 1 dürfen so lange aufbewahrt werden, wie es für die \
  Zwecke des Text und Data Mining notwendig ist."

def art4_3 : Zitat := zitat "02019L0790-20190517" "Art. 4 Abs. 3"
  "Die Ausnahmen und Beschränkungen nach Absatz 1 finden Anwendung, sofern die jeweiligen \
  Rechteinhaber die in Absatz 1 genannten Werke und sonstigen Schutzgegenstände nicht ausdrücklich \
  in angemessener Weise, etwa mit maschinenlesbaren Mitteln im Fall von online veröffentlichten \
  Inhalten, mit einem Nutzungsvorbehalt versehen haben."

def art4_4 : Zitat := zitat "02019L0790-20190517" "Art. 4 Abs. 4"
  "Dieser Artikel lässt die Anwendung von Artikel 3 unberührt."

def art5_1 : Zitat := zitat "02019L0790-20190517" "Art. 5 Abs. 1"
  "Die Mitgliedstaaten sehen eine Ausnahme oder Beschränkung für die in Artikel 5 Buchstabe a, b, d \
  und e und Artikel 7 Absatz 1 der Richtlinie 96/9/EG, Artikel 2 und 3 der Richtlinie 2001/29/EG, \
  Artikel 4 Absatz 1 der Richtlinie 2009/24/EG und Artikel 15 Absatz 1 der vorliegenden Richtlinie \
  festgelegten Rechte vor, damit Werke und sonstige Schutzgegenstände für den alleinigen Zweck der \
  Veranschaulichung des Unterrichts digital und in dem Maße genutzt werden dürfen, soweit das zur \
  Verfolgung nicht-kommerzieller Zwecke gerechtfertigt ist, sofern diese Nutzung a) unter der \
  Verantwortung einer Bildungseinrichtung in ihren Räumlichkeiten oder an anderen Orten oder in \
  einer gesicherten elektronischen Umgebung stattfindet, zu denen bzw. zu der nur die Schüler, die \
  Studierenden und das Lehrpersonal der Bildungseinrichtung Zugang haben, und b) mit Quellenangaben \
  erfolgt, indem unter anderem der Name des Urhebers angegeben wird, außer in Fällen, in denen sich \
  das als unmöglich erweist."

def art5_2 : Zitat := zitat "02019L0790-20190517" "Art. 5 Abs. 2"
  "Unbeschadet des Artikels 7 Absatz 1 können die Mitgliedstaaten festlegen, dass die Ausnahme oder \
  Beschränkung nach Absatz 1 insoweit nicht oder nicht für bestimmte Nutzungen oder nicht für \
  bestimmte Arten von Werken oder sonstigen Schutzgegenständen — etwa vor allem für den \
  Bildungsmarkt vorgesehenes Material oder Notenblätter — gilt, als auf dem Markt geeignete und den \
  Bedürfnissen und Besonderheiten von Bildungseinrichtungen entsprechende Lizenzen, die die in \
  Absatz 1 des vorliegenden Artikels genannten Handlungen erlauben, leicht verfügbar sind."

def art5_3 : Zitat := zitat "02019L0790-20190517" "Art. 5 Abs. 3"
  "Die Nutzung von Werken und sonstigen Schutzgegenständen über gesicherte elektronische Umgebungen \
  für den alleinigen Zweck der Veranschaulichung des Unterrichts gemäß nationalem Recht, das auf der \
  Grundlage dieses Artikels erlassen wurde, gilt allein als in dem Mitgliedstaat erfolgt, in dem die \
  Bildungseinrichtung ihren Sitz hat."

def art5_4 : Zitat := zitat "02019L0790-20190517" "Art. 5 Abs. 4"
  "Werden Werke oder sonstige Schutzgegenstände nach Absatz 1 genutzt, so können die Mitgliedstaaten \
  hierfür einen gerechten Ausgleich für die jeweiligen Rechteinhaber vorsehen."

def art6 : Zitat := zitat "02019L0790-20190517" "Art. 6"
  "Die Mitgliedstaaten sehen eine Ausnahme für die in Artikel 5 Buchstabe a und Artikel 7 Absatz 1 \
  der Richtlinie 96/9/EG, Artikel 2 der Richtlinie 2001/29/EG, Artikel 4 Absatz 1 Buchstabe a der \
  Richtlinie 2009/24/EG und Artikel 15 Absatz 1 der vorliegenden Richtlinie festgelegten Rechte vor, \
  um es Einrichtungen des Kulturerbes zu gestatten, Werke und sonstige Schutzgegenstände, die sich \
  dauerhaft in ihren Sammlungen befinden, unabhängig vom Format oder Medium für die Zwecke der \
  Erhaltung dieser Werke oder sonstigen Schutzgegenstände in dem für diese Erhaltung notwendigen \
  Umfang zu vervielfältigen."

def art7_1 : Zitat := zitat "02019L0790-20190517" "Art. 7 Abs. 1"
  "Vertragsbestimmungen, die den in den Artikeln 3, 5 und 6 festgelegten Ausnahmen zuwiderlaufen, \
  sind nicht durchsetzbar."

def art7_2 : Zitat := zitat "02019L0790-20190517" "Art. 7 Abs. 2"
  "Artikel 5 Absatz 5 der Richtlinie 2001/29/EG findet auf die unter diesem Titel genannten \
  Ausnahmen und Beschränkungen Anwendung. Artikel 6 Absatz 4 Unterabsatz 1, 3 und 5 der Richtlinie \
  2001/29/EG finden auf die Artikel 3 bis 6 der vorliegenden Richtlinie Anwendung."

def art25 : Zitat := zitat "02019L0790-20190517" "Art. 25"
  "Die Mitgliedstaaten können für Arten oder Bereiche der Nutzung, für die die Ausnahmen oder \
  Beschränkungen der vorliegenden Richtlinie gelten, umfassendere Bestimmungen erlassen oder \
  aufrechterhalten, die mit den in den Richtlinien 96/9/EG und 2001/29/EG vorgesehenen Ausnahmen \
  und Beschränkungen vereinbar sind."

def art26_1 : Zitat := zitat "02019L0790-20190517" "Art. 26 Abs. 1"
  "Diese Richtlinie findet auf alle Werke und sonstigen Schutzgegenstände Anwendung, die ab dem \
  7. Juni 2021 oder danach durch das Recht der Mitgliedstaaten auf dem Gebiet des Urheberrechts \
  geschützt sind."

def art26_2 : Zitat := zitat "02019L0790-20190517" "Art. 26 Abs. 2"
  "Diese Richtlinie berührt nicht Handlungen und Rechte, die vor dem 7. Juni 2021 abgeschlossen \
  bzw. erworben wurden."

def art27 : Zitat := zitat "02019L0790-20190517" "Art. 27"
  "Vereinbarungen über die Lizenzvergabe oder die Übertragung von Rechten von Urhebern und \
  ausübenden Künstlern unterliegen ab dem 7. Juni 2022 der Transparenzpflicht nach Artikel 19."

def art29_1 : Zitat := zitat "02019L0790-20190517" "Art. 29 Abs. 1"
  "Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich \
  sind, um dieser Richtlinie bis zum 7. Juni 2021 nachzukommen. Sie setzen die Kommission \
  unverzüglich davon in Kenntnis."

def art30_1 : Zitat := zitat "02019L0790-20190517" "Art. 30 Abs. 1"
  "Frühestens am 7. Juni 2026 führt die Kommission eine Bewertung dieser Richtlinie durch und legt \
  dem Europäischen Parlament, dem Rat und dem Europäischen Wirtschafts- und Sozialausschuss die \
  wichtigsten Ergebnisse der Bewertung dieser Richtlinie vor."

def art31 : Zitat := zitat "02019L0790-20190517" "Art. 31"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

/-! ## Wörtliche Zitate — Erwägungsgründe (`32019L0790`) & Cross-Act (`02024R1689-20260727`) -/

def erwg12_forschungsorganisation : Zitat := zitat "32019L0790" "ErwG 12"
  "Hingegen sollten für die Zwecke dieser Richtlinie Organisationen nicht als Forschungsorganisationen \
  gelten, wenn solche Organisationen dem bestimmenden Einfluss gewerblicher Unternehmen unterliegen, \
  die aufgrund der strukturellen Gegebenheiten beispielsweise in ihrer Eigenschaft als Anteilseigner \
  oder Mitglieder Kontrolle ausüben können und dadurch einen bevorzugten Zugang zu den \
  Forschungsergebnissen erhalten könnten."

def erwg14_rechtmaessiger_zugang : Zitat := zitat "32019L0790" "ErwG 14"
  "Als rechtmäßiger Zugang sollte der Zugang zu Inhalten auf der Grundlage einer Open Access \
  Strategie oder durch vertragliche Vereinbarungen zwischen Rechteinhabern und \
  Forschungsorganisationen bzw. Einrichtungen des Kulturerbes, etwa durch Abonnements, oder durch \
  andere rechtmäßige Mittel gelten."

def erwg17_kein_ausgleich_tdm : Zitat := zitat "32019L0790" "ErwG 17"
  "Daher sollten die Mitgliedstaaten keinen Ausgleich für Rechteinhaber bei Nutzungen im Rahmen der \
  mit dieser Richtlinie eingeführten Ausnahmen für das Text und Data Mining vorsehen."

def erwg18_optout_maschinenlesbar : Zitat := zitat "32019L0790" "ErwG 18"
  "Wurden Inhalte im Internet öffentlich zugänglich gemacht, so sollte es als angemessen erachtet \
  werden, einen Rechtsvorbehalt mit maschinenlesbaren Mitteln auszusprechen; Das gilt auch für \
  Metadaten und Geschäftsbedingungen einer Website oder eines Dienstes."

def erwg56_blogs_ausnahme : Zitat := zitat "32019L0790" "ErwG 56"
  "Auch sollte dieser Schutz nicht für Internetseiten wie etwa Blogs gelten, die im Rahmen einer \
  Tätigkeit, die nicht auf Initiative sowie unter der redaktionellen Verantwortung und der Aufsicht \
  eines Dienstleisters wie etwa eines Presseverlags stattfindet, Informationen zur Verfügung stellen."

def erwg62_ocssp_zweck : Zitat := zitat "32019L0790" "ErwG 62"
  "Um schließlich ein hohes Maß an urheberrechtlichem Schutz sicherzustellen, sollte das Verfahren \
  zur Freistellung von der Verantwortlichkeit gemäß dieser Richtlinie nicht für Diensteanbieter \
  gelten, deren Hauptzweck es ist, sich an Urheberrechtsverletzungen zu beteiligen oder sie zu \
  erleichtern."

def erwg65_art14_keine_anwendung : Zitat := zitat "32019L0790" "ErwG 65"
  "Ist ein Diensteanbieter für das Teilen von Online-Inhalten für Handlungen der öffentlichen \
  Wiedergabe oder der öffentlichen Zugänglichmachung unter den in der vorliegenden Richtlinie \
  festgelegten Bedingungen verantwortlich, so sollte Artikel 14 Absatz 1 der Richtlinie 2000/31/EG \
  auf die Verantwortlichkeit gemäß der Bestimmung der vorliegenden Richtlinie über die Nutzung \
  geschützter Inhalte durch Diensteanbieter für das Teilen von Online-Inhalten keine Anwendung finden."

def aiAct_art53_1_c : Zitat := zitat "02024R1689-20260727" "Art. 53 Abs. 1 Buchst. c"
  "bringen eine Strategie zur Einhaltung des Urheberrechts der Union und damit zusammenhängender \
  Rechte und insbesondere zur Ermittlung und Einhaltung eines gemäß Artikel 4 Absatz 3 der \
  Richtlinie (EU) 2019/790 geltend gemachten Rechtsvorbehalts, auch durch modernste Technologien, \
  auf den Weg;"

/-! ## Art. 1 Abs. 2: Verhältnis zu bestehenden Richtlinien und Spannung zu Art. 17 Abs. 3 -/

/-- Die sieben in Art. 1 Abs. 2 ausdrücklich genannten bestehenden Richtlinien. -/
inductive BestehendeRichtlinieArt1Abs2 where
  /-- Datenbank-RL 96/9/EG (geändert durch Art. 24 Abs. 1). -/
  | datenbankRL_96_9
  /-- E-Commerce-RL 2000/31/EG (nicht in Art. 24 geändert, aber Art. 14 Abs. 1 durch Art. 17 Abs. 3 verdrängt!). -/
  | ecommerceRL_2000_31
  /-- InfoSoc-RL 2001/29/EG (geändert durch Art. 24 Abs. 2). -/
  | infosocRL_2001_29
  /-- Vermiet- und Verleihrechts-RL 2006/115/EG. -/
  | vermietVerleihRL_2006_115
  /-- Computerprogramm-RL 2009/24/EG. -/
  | computerprogrammRL_2009_24
  /-- Verwaiste-Werke-RL 2012/28/EU. -/
  | verwaisteWerkeRL_2012_28
  /-- Verwertungsgesellschaften-RL 2014/26/EU. -/
  | verwertungsgesellschaftenRL_2014_26
deriving DecidableEq, Repr

/-- Textbefund-Kontrast (keine offene Auslegungslesart) zum redaktionellen Widerspruch zwischen
    Art. 1 Abs. 2 (Unberührtheit der RL 2000/31/EG „[m]it Ausnahme der in Artikel 24 genannten
    Fälle“) und Art. 17 Abs. 3 UAbs. 1 i. V. m. ErwG 65 (Ausschluss des Art. 14 Abs. 1
    RL 2000/31/EG für OCSSP). -/
inductive LesartArt1Abs2VsArt17Abs3 where
  /-- Verbindliche systematische *lex-specialis*-Auslegung (Art. 17 Abs. 3 UAbs. 1 i. V. m.
      ErwG 65): Art. 17 Abs. 3 verdrängt Art. 14 Abs. 1 RL 2000/31/EG (ab 17. 2. 2024 Art. 6 Abs. 1
      DSA) im Anwendungsbereich des Art. 17. -/
  | lexSpecialisArt17Abs3VerdrangtArt14
  /-- Durch Art. 17 Abs. 3 UAbs. 1 und ErwG 65 verworfener isolierter Wortlaut-Gegenstand des
      Art. 1 Abs. 2 (nur Art. 24 — also RL 96/9/EG und RL 2001/29/EG — wird als Ausnahme von der
      Unberührtheit genannt): keine gleichrangige Auslegungslesart, sondern rein dokumentarischer
      Kontrast für den redaktionellen Textbefund (analog `KlauselRL.LesartBindendeVorschriften`). -/
  | wortlautArt1Abs2NurArt24
deriving DecidableEq, Repr

/-- Wird die bestehende Richtlinie durch Art. 24 ausdrücklich geändert? -/
def geaendertDurchArt24 : BestehendeRichtlinieArt1Abs2 → Bool
  | .datenbankRL_96_9 => true
  | .infosocRL_2001_29 => true
  | _ => false

/-- Bleibt die jeweilige bestehende Richtlinie im Kontext einer OCSSP-Wiedergabehandlung nach
    Art. 17 (`kontextArt17Ocssp = true`) bzw. im Übrigen (`false`) unberührt? -/
def bleibtUnberuehrtArt1Abs2 (lesart : LesartArt1Abs2VsArt17Abs3)
    (rl : BestehendeRichtlinieArt1Abs2) (kontextArt17Ocssp : Bool) : Ergebnis :=
  if geaendertDurchArt24 rl then .nein
  else match rl, kontextArt17Ocssp, lesart with
  | .ecommerceRL_2000_31, true, .lexSpecialisArt17Abs3VerdrangtArt14 => .nein
  | .ecommerceRL_2000_31, true, .wortlautArt1Abs2NurArt24 => .ja
  | _, _, _ => .ja

/-! ## Art. 2 Nr. 1–6: Legaldefinitionen -/

/-- Sachverhalt zur Qualifikation als Forschungsorganisation (Art. 2 Nr. 1, ErwG 12). -/
structure ForschungsorganisationLage where
  /-- Vorrangiges Ziel ist wissenschaftliche Forschung oder Lehrtätigkeit (auch i. V. m. Forschung). -/
  vorrangigesZielForschungOderLehre : Ergebnis
  /-- Buchst. a Alt. 1: in ihrer Tätigkeit nicht gewinnorientiert. -/
  nichtGewinnorientiert : Ergebnis
  /-- Buchst. a Alt. 2: reinvestiert alle Gewinne in ihre wissenschaftliche Forschung. -/
  reinvestiertAlleGewinneInForschung : Ergebnis
  /-- Buchst. b: tätig im Rahmen eines von einem Mitgliedstaat anerkannten Auftrags im öffentlichen Interesse. -/
  auftragImOeffentlichenInteresse : Ergebnis
  /-- Halbsatz am Ende (Privatunternehmen-Zugangsschwelle): Erhält ein Unternehmen mit
      bestimmendem Einfluss auf die Organisation bevorzugten Zugang zu den Forschungsergebnissen? -/
  unternehmenMitBestimmendemEinflussBevorzugterZugang : Ergebnis
deriving Repr

/-- Art. 2 Nr. 1: Ist die Einrichtung eine Forschungsorganisation im Sinne der DSM-RL? -/
def istForschungsorganisationArt2Nr1 (l : ForschungsorganisationLage) : Ergebnis :=
  let finanzierungsOderAuftragsMerkmal :=
    ergebnisOder
      (ergebnisOder l.nichtGewinnorientiert l.reinvestiertAlleGewinneInForschung)
      l.auftragImOeffentlichenInteresse
  let keinBevorzugterZugang :=
    ergebnisNicht l.unternehmenMitBestimmendemEinflussBevorzugterZugang
  ergebnisAlle [l.vorrangigesZielForschungOderLehre, finanzierungsOderAuftragsMerkmal, keinBevorzugterZugang]

/-- Sachverhalt für Text und Data Mining (Art. 2 Nr. 2). -/
structure TdmTechnikLage where
  /-- Automatisierte Analyse von Texten oder Daten in digitaler Form. -/
  automatisierteAnalyseDigitalerDaten : Ergebnis
  /-- Dient der Gewinnung von Informationen (z. B. Muster, Trends, Korrelationen). -/
  gewinnungVonInformationen : Ergebnis
deriving Repr

/-- Art. 2 Nr. 2: Liegt eine Technik des Text und Data Mining vor? -/
def istTdmArt2Nr2 (l : TdmTechnikLage) : Ergebnis :=
  ergebnisUnd l.automatisierteAnalyseDigitalerDaten l.gewinnungVonInformationen

/-- Einrichtungstypen für Art. 2 Nr. 3 (Einrichtung des Kulturerbes). -/
inductive KulturerbeEinrichtungTyp where
  /-- Öffentlich zugängliche Bibliothek. -/
  | oeffentlichZugaenglicheBibliothek
  /-- Öffentlich zugängliches Museum. -/
  | oeffentlichZugaenglichesMuseum
  /-- Archiv (einschl. Archive von Bildungseinrichtungen / öffentlich-rechtlichen Rundfunkanstalten, ErwG 13). -/
  | archiv
  /-- Im Bereich des Film- oder Tonerbes tätige Einrichtung. -/
  | filmOderTonerbeEinrichtung
  /-- Nicht öffentlich zugängliche Privatsammlung / sonstige Einrichtung. -/
  | sonstigeEinrichtung
deriving DecidableEq, Repr

/-- Art. 2 Nr. 3: Ist die Stelle eine Einrichtung des Kulturerbes? -/
def istEinrichtungDesKulturerbesArt2Nr3 : KulturerbeEinrichtungTyp → Bool
  | .sonstigeEinrichtung => false
  | _ => true

/-- Sachverhalt zur Qualifikation als Presseveröffentlichung (Art. 2 Nr. 4, ErwG 56). -/
structure PresseveroeffentlichungLage where
  /-- Sammlung hauptsächlich aus literarischen Werken journalistischer Art (darf auch Fotos/Videos enthalten). -/
  hauptsaechlichJournalistisch : Ergebnis
  /-- Buchst. a: Einzelausgabe in einer unter einheitlichem Titel periodisch erscheinenden oder
      regelmäßig aktualisierten Veröffentlichung. -/
  einzelausgabePeriodischUnterEinheitlichemTitel : Ergebnis
  /-- Buchst. b: Zweck ist die Information der Öffentlichkeit über Nachrichten oder andere Themen. -/
  zweckOeffentlicheInformation : Ergebnis
  /-- Buchst. c: Veröffentlicht auf Initiative eines Diensteanbieters unter dessen redaktioneller
      Verantwortung und Aufsicht (schließt rein private Blogs nach ErwG 56 aus). -/
  redaktionelleVerantwortungUndAufsicht : Ergebnis
  /-- UAbs. 2: Periodikum für wissenschaftliche oder akademische Zwecke (z. B. Wissenschaftsjournal). -/
  wissenschaftlichesOderAkademischesPeriodikum : Bool
deriving Repr

/-- Art. 2 Nr. 4: Ist die Veröffentlichung eine Presseveröffentlichung im Sinne der DSM-RL? -/
def istPresseveroeffentlichungArt2Nr4 (l : PresseveroeffentlichungLage) : Ergebnis :=
  if l.wissenschaftlichesOderAkademischesPeriodikum then .nein
  else ergebnisAlle [
    l.hauptsaechlichJournalistisch,
    l.einzelausgabePeriodischUnterEinheitlichemTitel,
    l.zweckOeffentlicheInformation,
    l.redaktionelleVerantwortungUndAufsicht
  ]

/-- Art. 2 Nr. 5 (Cross-Act-Brücke zu `EuLawLean.ECommerce.GeltungUndHerkunftsland`):
    Verweist auf den Begriff des Dienstes der Informationsgesellschaft (Art. 1 Abs. 1 Buchst. b
    RL (EU) 2015/1535, inhaltlich deckungsgleich mit dem in `ECommerce` modellierten
    RL-98/34/EG-Begriff). -/
def istDienstDerInformationsgesellschaftArt2Nr5
    (l : ECommerce.InformationsgesellschaftsDienstLage) : Ergebnis :=
  ECommerce.istDienstDerInformationsgesellschaft l

/-- Ausdrückliche Negativliste nach Art. 2 Nr. 6 UAbs. 2 (keine OCSSP). -/
inductive OcsspAusnahmeKategorieArt2Nr6 where
  /-- Kein Ausschlusstatbestand der Negativliste. -/
  | keineAusnahme
  /-- Nicht gewinnorientierte Online-Enzyklopädie (z. B. Wikipedia). -/
  | nichtGewinnorientierteEnzyklopaedie
  /-- Nicht gewinnorientiertes bildungsbezogenes oder wissenschaftliches Repositorium. -/
  | nichtGewinnorientiertesRepositorium
  /-- Entwicklungs- und Weitergabeplattform für quelloffene Software (FOSS-Plattform). -/
  | openSourceSoftwarePlattform
  /-- Elektronischer Kommunikationsdienst i. S. d. RL (EU) 2018/1972 (EECC). -/
  | elektronischerKommunikationsdienst
  /-- Online-Marktplatz (Haupttätigkeit Online-Einzelhandel, ErwG 62). -/
  | onlineMarktplatz
  /-- Zwischen Unternehmen erbrachter Cloud-Dienst (B2B-Cloud). -/
  | b2bCloudDienst
  /-- Cloud-Dienst für das Hochladen von Inhalten für den Eigengebrauch (z. B. Cyberlocker). -/
  | cloudDienstFuerEigengebrauch
deriving DecidableEq, Repr

/-- Sachverhalt zur Qualifikation als Diensteanbieter für das Teilen von Online-Inhalten (OCSSP)
    nach Art. 2 Nr. 6. -/
structure OcsspLage where
  /-- Dienst der Informationsgesellschaft (Art. 2 Nr. 5). -/
  istDienstDerInformationsgesellschaft : Ergebnis
  /-- Negativliste nach Art. 2 Nr. 6 UAbs. 2. -/
  ausnahmeKategorie : OcsspAusnahmeKategorieArt2Nr6
  /-- Hauptzweck bzw. einer der Hauptzwecke: Speichern und öffentliches Zugänglichmachen von
      durch Nutzer hochgeladenen urheberrechtlich geschützten Werken/Schutzgegenständen. -/
  hauptzweckSpeichernUndZugang : Ergebnis
  /-- Große Menge an hochgeladenen geschützten Werken/Schutzgegenständen (Einzelfallwertung, ErwG 63). -/
  grosseMengeGeschuetzterInhalte : Ergebnis
  /-- Der Anbieter organisiert diese Inhalte und bewirbt sie zum Zwecke der Gewinnerzielung. -/
  organisiertUndBewirbtZurGewinnerzielung : Ergebnis
deriving Repr

/-- Art. 2 Nr. 6: Ist der Diensteanbieter ein OCSSP im Sinne der DSM-RL? -/
def istOcsspArt2Nr6 (l : OcsspLage) : Ergebnis :=
  if l.ausnahmeKategorie != .keineAusnahme then .nein
  else ergebnisAlle [
    l.istDienstDerInformationsgesellschaft,
    l.hauptzweckSpeichernUndZugang,
    l.grosseMengeGeschuetzterInhalte,
    l.organisiertUndBewirbtZurGewinnerzielung
  ]

/-! ## Art. 3–7: TDM-Ausnahmen, Unterricht, Kulturerbe, Unabdingbarkeit und Dreistufentest -/

/-- Die von den Ausnahmen in Titel II (Art. 3–6) adressierten unionsrechtlichen Ausschließlichkeitsrechte. -/
inductive BetroffenesSchutzrechtTitelII where
  /-- Art. 5 Buchst. a RL 96/9/EG (Datenbank-Vervielfältigung). -/
  | datenbankVervielfaeltigung_96_9_5a
  /-- Art. 5 Buchst. b, d, e RL 96/9/EG (weitere Datenbank-Verwertungsrechte, nur Art. 5 DSM). -/
  | datenbankWeitereRechte_96_9_5bde
  /-- Art. 7 Abs. 1 RL 96/9/EG (Sui-generis-Entnahmerecht an Datenbanken). -/
  | datenbankEntnahme_96_9_7_1
  /-- Art. 2 RL 2001/29/EG (Vervielfältigungsrecht InfoSoc). -/
  | infosocVervielfaeltigung_2001_29_2
  /-- Art. 3 RL 2001/29/EG (öffentliche Wiedergabe/Zugänglichmachung InfoSoc, nur Art. 5 DSM). -/
  | infosocOeffentlicheWiedergabe_2001_29_3
  /-- Art. 4 Abs. 1 Buchst. a RL 2009/24/EG (Computerprogramm-Vervielfältigung). -/
  | softwareVervielfaeltigung_2009_24_4_1a
  /-- Art. 4 Abs. 1 Buchst. b RL 2009/24/EG (Computerprogramm-Umarbeitung/Übersetzung). -/
  | softwareUmarbeitung_2009_24_4_1b
  /-- Art. 4 Abs. 1 Buchst. c RL 2009/24/EG (Computerprogramm-Verbreitung, nur Art. 5 DSM). -/
  | softwareVerbreitung_2009_24_4_1c
  /-- Art. 15 Abs. 1 DSM-RL (Presseverleger-Leistungsschutzrecht). -/
  | presseverlegerRecht_Art15_1
deriving DecidableEq, Repr

/-- Erfasst **Art. 3 Abs. 1** (wissenschaftliches TDM) das jeweilige Schutzrecht?
    **Wesentlicher Normbefund:** Art. 3 Abs. 1 nennt RL 2009/24/EG (Computerprogramme) NICHT! -/
def rechtErfasstVonArt3 : BetroffenesSchutzrechtTitelII → Bool
  | .datenbankVervielfaeltigung_96_9_5a
  | .datenbankEntnahme_96_9_7_1
  | .infosocVervielfaeltigung_2001_29_2
  | .presseverlegerRecht_Art15_1 => true
  | _ => false

/-- Erfasst **Art. 4 Abs. 1** (allgemeines TDM) das jeweilige Schutzrecht?
    Anders als Art. 3 Abs. 1 schließt Art. 4 Abs. 1 ausdrücklich **Art. 4 Abs. 1 Buchst. a und b
    RL 2009/24/EG** (Computerprogramme) ein! -/
def rechtErfasstVonArt4 : BetroffenesSchutzrechtTitelII → Bool
  | .datenbankVervielfaeltigung_96_9_5a
  | .datenbankEntnahme_96_9_7_1
  | .infosocVervielfaeltigung_2001_29_2
  | .softwareVervielfaeltigung_2009_24_4_1a
  | .softwareUmarbeitung_2009_24_4_1b
  | .presseverlegerRecht_Art15_1 => true
  | _ => false

/-- Erfasst **Art. 5 Abs. 1** (digitaler Unterricht) das jeweilige Schutzrecht? -/
def rechtErfasstVonArt5 : BetroffenesSchutzrechtTitelII → Bool
  | _ => true

/-- Erfasst **Art. 6** (Erhaltung des Kulturerbes) das jeweilige Schutzrecht?
    Art. 6 erfasst aus RL 2009/24/EG nur Art. 4 Abs. 1 Buchst. a (Vervielfältigung). -/
def rechtErfasstVonArt6 : BetroffenesSchutzrechtTitelII → Bool
  | .datenbankVervielfaeltigung_96_9_5a
  | .datenbankEntnahme_96_9_7_1
  | .infosocVervielfaeltigung_2001_29_2
  | .softwareVervielfaeltigung_2009_24_4_1a
  | .presseverlegerRecht_Art15_1 => true
  | _ => false

/-- Begünstigtenstatus für Art. 3 Abs. 1. -/
inductive Art3Beguenstigter where
  | forschungsorganisation (lage : ForschungsorganisationLage)
  | einrichtungDesKulturerbes (typ : KulturerbeEinrichtungTyp)
  | sonstigerNutzer
deriving Repr

/-- Ist der Handelnde begünstigte Einrichtung nach Art. 3 Abs. 1? -/
def istArt3Beguenstigter : Art3Beguenstigter → Ergebnis
  | .forschungsorganisation l => istForschungsorganisationArt2Nr1 l
  | .einrichtungDesKulturerbes t => vonBool (istEinrichtungDesKulturerbesArt2Nr3 t)
  | .sonstigerNutzer => .nein

/-- Sachverhalt für TDM zum Zwecke der wissenschaftlichen Forschung (Art. 3, Art. 7 Abs. 2). -/
structure TdmArt3Lage where
  beguenstigter : Art3Beguenstigter
  betroffenesRecht : BetroffenesSchutzrechtTitelII
  tdmTechnik : TdmTechnikLage
  /-- Zweck der wissenschaftlichen Forschung (Natur- oder Geisteswissenschaften, ErwG 12). -/
  zweckWissenschaftlicheForschung : Ergebnis
  /-- Rechtmäßiger Zugang zum Werk/Schutzgegenstand (Open Access, Abo, frei im Netz, ErwG 14). -/
  rechtmaessigerZugang : Ergebnis
  /-- Dreistufentest nach Art. 7 Abs. 2 i. V. m. Art. 5 Abs. 5 RL 2001/29/EG eingehalten? -/
  dreistufentestEingehalten : Ergebnis
deriving Repr

/-- Art. 3 Abs. 1 i. V. m. Art. 7 Abs. 2: Greift die zwingende Forschungs-TDM-Ausnahme?
    Ein Rechtevorbehalt (Opt-out) oder eine entgegenstehende Vertragsklausel (Art. 7 Abs. 1)
    spielt in Art. 3 keine Rolle. -/
def tdmForschungZulaessigArt3 (l : TdmArt3Lage) : Ergebnis :=
  ergebnisAlle [
    istArt3Beguenstigter l.beguenstigter,
    vonBool (rechtErfasstVonArt3 l.betroffenesRecht),
    istTdmArt2Nr2 l.tdmTechnik,
    l.zweckWissenschaftlicheForschung,
    l.rechtmaessigerZugang,
    l.dreistufentestEingehalten
  ]

/-- Art. 3 Abs. 2: Ist die Aufbewahrung der nach Art. 3 Abs. 1 erstellten Kopien zulässig? -/
def aufbewahrungZulaessigArt3Abs2 (grundZulaessig : Ergebnis)
    (angemesseneSicherheitsvorkehrungen : Ergebnis)
    (zweckForschungOderUeberpruefung : Ergebnis) : Ergebnis :=
  ergebnisAlle [grundZulaessig, angemesseneSicherheitsvorkehrungen, zweckForschungOderUeberpruefung]

/-- Art. 3 Abs. 3: Ist eine technische Sicherheitsmaßnahme des Rechteinhabers zulässig? -/
def sicherheitsmassnahmeZulaessigArt3Abs3 (dientSicherheitIntegritaetNetzDatenbank : Ergebnis)
    (nichtUeberNotwendigesHinausgehend : Ergebnis) : Ergebnis :=
  ergebnisUnd dientSicherheitIntegritaetNetzDatenbank nichtUeberNotwendigesHinausgehend

/-- Ausprägung eines Nutzungsvorbehalts (Opt-out) nach Art. 4 Abs. 3. -/
inductive OptOutLageArt4Abs3 where
  /-- Kein Nutzungsvorbehalt durch Rechteinhaber erklärt. -/
  | keinVorbehalt
  /-- Online veröffentlichter Inhalt mit maschinenlesbarem Vorbehalt (z. B. robots.txt / TDMRep / Metadaten). -/
  | onlineMaschinenlesbar
  /-- Online veröffentlichter Inhalt mit ausdrücklichem, aber nicht maschinenlesbarem Vorbehalt
      in natürlicher Sprache (streitiger Grenzfall, insbesondere bei bloßem Fließtext in
      Website-AGB: ErwG 18 nennt „Geschäftsbedingungen einer Website“ ausdrücklich, vgl.
      LG Hamburg vs. OLG Hamburg 5 U 104/24 [*LAION*]; BGH I ZR 281/25 anhängig). -/
  | onlineNurFliesstextNichtMaschinenlesbar
  /-- Nicht online veröffentlichter Inhalt mit angemessenem ausdrücklichem Vorbehalt
      (z. B. Vertrag oder einseitige Erklärung, ErwG 18). -/
  | offlineAngemessenAusdruecklich
  /-- Angemessenheit/Vorliegen des Vorbehalts sachverhaltlich ungeklärt. -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Auslegungslesart zur Maschinenlesbarkeit bei online veröffentlichten Inhalten (Art. 4 Abs. 3
    vs. ErwG 18 in den 22 übrigen Amtssprachen gegenüber DE/LT). -/
inductive LesartOnlineOptOutArt4Abs3 where
  /-- Gestützt auf die 22 übrigen Sprachfassungen des ErwG 18 (EN „should **only** be considered
      appropriate“, FR „ne … que“, IT „solo“, NL „enkel“, PL „wyłącznie“ — gegenüber dem Fehlen
      von „nur“ in DE und LT) sowie OLG Hamburg, Urt. v. 10. 12. 2025, 5 U 104/24 (*LAION*):
      ein nicht maschinenlesbarer Vorbehalt in natürlicher Sprache reicht online nicht aus. -/
  | erwg18MaschinenlesbarErforderlich
  /-- Am offenen Wortlaut des Art. 4 Abs. 3 („etwa mit maschinenlesbaren Mitteln“) sowie an der
      ausdrücklichen Nennung von „Geschäftsbedingungen einer Website“ in ErwG 18 orientierte
      Lesart: ein nicht maschinenlesbarer Online-Fließtextvorbehalt bleibt streitig und
      einzelfallabhängig (`.offen`; vgl. LG/OLG Hamburg, BGH I ZR 281/25 anhängig). -/
  | wortlautEtwaMaschinenlesbarOffen
deriving DecidableEq, Repr

/-- Ist der Nutzungsvorbehalt nach Art. 4 Abs. 3 wirksam (`.ja` = TDM nach Art. 4 gesperrt,
    `.nein` = kein wirksamer Vorbehalt, `.offen` = ungeklärt)? -/
def optOutWirksamArt4Abs3 (lesart : LesartOnlineOptOutArt4Abs3) : OptOutLageArt4Abs3 → Ergebnis
  | .keinVorbehalt => .nein
  | .onlineMaschinenlesbar => .ja
  | .onlineNurFliesstextNichtMaschinenlesbar =>
    match lesart with
    | .erwg18MaschinenlesbarErforderlich => .nein
    | .wortlautEtwaMaschinenlesbarOffen => .offen
  | .offlineAngemessenAusdruecklich => .ja
  | .ungeklaert => .offen

/-- Sachverhalt für allgemeines Text und Data Mining (Art. 4, Art. 7 Abs. 2). -/
structure TdmArt4Lage where
  betroffenesRecht : BetroffenesSchutzrechtTitelII
  tdmTechnik : TdmTechnikLage
  /-- Rechtmäßig zugängliches Werk oder Schutzgegenstand. -/
  rechtmaessigZugaenglich : Ergebnis
  /-- Opt-out-Lage nach Art. 4 Abs. 3. -/
  optOut : OptOutLageArt4Abs3
  /-- Aufbewahrung überschreitet das für TDM Notwendige nicht (Art. 4 Abs. 2). -/
  aufbewahrungNurSolangeNotwendig : Ergebnis
  /-- Dreistufentest nach Art. 7 Abs. 2 i. V. m. Art. 5 Abs. 5 RL 2001/29/EG eingehalten? -/
  dreistufentestEingehalten : Ergebnis
deriving Repr

/-- Art. 4 Abs. 1–3 i. V. m. Art. 7 Abs. 2: Greift die allgemeine TDM-Ausnahme? -/
def tdmAllgemeinZulaessigArt4 (lesart : LesartOnlineOptOutArt4Abs3) (l : TdmArt4Lage) : Ergebnis :=
  ergebnisAlle [
    vonBool (rechtErfasstVonArt4 l.betroffenesRecht),
    istTdmArt2Nr2 l.tdmTechnik,
    l.rechtmaessigZugaenglich,
    ergebnisNicht (optOutWirksamArt4Abs3 lesart l.optOut),
    l.aufbewahrungNurSolangeNotwendig,
    l.dreistufentestEingehalten
  ]

/-- Art. 4 Abs. 4: Gesamte TDM-Zulässigkeit über Art. 3 oder Art. 4 — ein Opt-out nach Art. 4
    Abs. 3 berührt eine nach Art. 3 zulässige Forschungs-TDM-Handlung nicht. -/
def tdmGesamtZulaessigArt3OderArt4 (lesart : LesartOnlineOptOutArt4Abs3)
    (l3 : TdmArt3Lage) (l4 : TdmArt4Lage) : Ergebnis :=
  ergebnisOder (tdmForschungZulaessigArt3 l3) (tdmAllgemeinZulaessigArt4 lesart l4)

/-! ### Cross-Act-Brücke: Art. 4 Abs. 3 DSM-RL ↔ Art. 53 Abs. 1 Buchst. c KI-VO (AI Act) -/

/-- Lesart zur Bindung von GPAI-Trainingshandlungen außerhalb der Union an den TDM-Vorbehalt nach
    Art. 4 Abs. 3 DSM-RL über Art. 53 Abs. 1 Buchst. c KI-VO i. V. m. ErwG 106 KI-VO. -/
inductive LesartAiActTrainingAusserhalbEu where
  /-- Marktzugangspflicht nach Art. 53 Abs. 1 Buchst. c i. V. m. ErwG 106 KI-VO: Beim
      Inverkehrbringen eines GPAI-Modells in der Union ist der Art.-4-Abs.-3-Vorbehalt unabhängig
      vom Ort der Trainingshandlung einzuhalten. -/
  | erwg106ExtraterritorialeCompliancePflicht
  /-- Rein territorial-urheberrechtliche Betrachtung (Art. 4 DSM-RL ohne extraterritoriale
      Wirkung der KI-VO-Compliance-Strategie). -/
  | territorialNurEuTdm
deriving DecidableEq, Repr

/-- Cross-Act-Brücke (`EuLawLean.AIAct.HochrisikoUndGPAI` ↔ Art. 4 Abs. 3 DSM-RL):
    Muss ein GPAI-Modellanbieter beim Inverkehrbringen in der Union einen nach Art. 4 Abs. 3
    DSM-RL erklärten Rechtevorbehalt beachten?
    * Verbindet `AIAct.gpaiPflichtGilt ... .urheberrechtsStrategie` (inkl. Stichtag `20250802` bzw.
      Altmodell-Übergangsfrist `20270802` nach Art. 111 Abs. 3 KI-VO und Open-Source-Unbeachtlichkeit
      nach Art. 53 Abs. 2 KI-VO) mit `optOutWirksamArt4Abs3`.
    * Bei Training außerhalb der EU trennt `LesartAiActTrainingAusserhalbEu` sauber zwischen der
      Marktzugangsbindung nach ErwG 106 KI-VO und dem strengen urheberrechtlichen Territorialitätsprinzip. -/
def gpaiMussArt4Abs3OptOutBeachten (lesartOptOut : LesartOnlineOptOutArt4Abs3)
    (lesartAiAct : LesartAiActTrainingAusserhalbEu)
    (stichtag : DatumZahl) (inVerkehrVor20250802 : Bool)
    (systemischesRisiko : Ergebnis) (openSourceMitOffenenParametern : Bool)
    (drittlandAnbieter : Bool) (trainingInDerEu : Bool)
    (optOut : OptOutLageArt4Abs3) : Ergebnis :=
  let optOutGilt := optOutWirksamArt4Abs3 lesartOptOut optOut
  if trainingInDerEu then
    optOutGilt
  else
    match lesartAiAct with
    | .territorialNurEuTdm => .nein
    | .erwg106ExtraterritorialeCompliancePflicht =>
      let kiVoPflicht :=
        AIAct.gpaiPflichtGilt stichtag inVerkehrVor20250802 systemischesRisiko
          openSourceMitOffenenParametern drittlandAnbieter .urheberrechtsStrategie
      ergebnisUnd kiVoPflicht optOutGilt

/-! ### Art. 5 (Digitaler Unterricht), Art. 6 (Kulturerbe-Erhaltung) und Art. 7 (Zwingendes Recht) -/

/-- Ort/Umgebung der digitalen Unterrichtsnutzung nach Art. 5 Abs. 1 Buchst. a. -/
inductive UnterrichtsUmgebungArt5 where
  /-- In den Räumlichkeiten der Bildungseinrichtung oder an anderen Orten unter ihrer Verantwortung. -/
  | raeumlichkeitenOderAndereOrte
  /-- In einer gesicherten elektronischen Umgebung, zugänglich nur für Schüler, Studierende und Lehrpersonal. -/
  | gesicherteElektronischeUmgebung
  /-- Öffentlich zugängliches Internet ohne Zugangsbeschränkung. -/
  | oeffentlichZugaenglichesNetz
deriving DecidableEq, Repr

/-- Sachverhalt für die digitale Unterrichtsausnahme nach Art. 5. -/
structure UnterrichtsNutzungArt5Lage where
  betroffenesRecht : BetroffenesSchutzrechtTitelII
  /-- Sitzmitgliedstaat der Bildungseinrichtung (maßgeblich nach Art. 5 Abs. 3). -/
  sitzMitgliedstaat : Mitgliedstaat
  /-- Nutzung erfolgt digital für den alleinigen Zweck der Veranschaulichung des Unterrichts. -/
  digitalFuerAlleinigenUnterrichtszweck : Ergebnis
  /-- Soweit zur Verfolgung nicht-kommerzieller Zwecke gerechtfertigt. -/
  durchNichtKommerziellenZweckGerechtfertigt : Ergebnis
  /-- Unter der Verantwortung einer anerkannten Bildungseinrichtung (Art. 5 Abs. 1 Buchst. a). -/
  unterVerantwortungBildungseinrichtung : Ergebnis
  umgebung : UnterrichtsUmgebungArt5
  /-- Buchst. b: Quellenangabe inkl. Name des Urhebers erfolgt oder erweist sich als unmöglich. -/
  quellenangabeOderUnmoeglich : Ergebnis
  /-- Art. 5 Abs. 2: Hat der Sitzmitgliedstaat den Lizenzvorrang für diese Nutzungs- oder Werkart aktiviert? -/
  mitgliedstaatLizenzvorrangAktiviert : Ergebnis
  /-- Art. 5 Abs. 2: Sind geeignete, den Bedürfnissen entsprechende Lizenzen leicht verfügbar & auffindbar? -/
  geeigneteLizenzenLeichtVerfuegbar : Ergebnis
  /-- Dreistufentest nach Art. 7 Abs. 2 i. V. m. Art. 5 Abs. 5 RL 2001/29/EG. -/
  dreistufentestEingehalten : Ergebnis
deriving Repr

/-- Art. 5 Abs. 1–2 i. V. m. Art. 7 Abs. 2: Greift die digitale Unterrichtsausnahme?
    Der mitgliedstaatliche Lizenzvorrang nach Art. 5 Abs. 2 schließt die Ausnahme nur aus, wenn
    sowohl der Mitgliedstaat von Abs. 2 Gebrauch gemacht hat ALS AUCH geeignete Lizenzen leicht
    verfügbar und auffindbar sind. -/
def unterrichtsAusnahmeZulaessigArt5 (l : UnterrichtsNutzungArt5Lage) : Ergebnis :=
  let umgebungOk : Bool := l.umgebung != .oeffentlichZugaenglichesNetz
  let lizenzvorrangSperrt : Ergebnis :=
    ergebnisUnd l.mitgliedstaatLizenzvorrangAktiviert l.geeigneteLizenzenLeichtVerfuegbar
  ergebnisAlle [
    vonBool (rechtErfasstVonArt5 l.betroffenesRecht),
    vonBool umgebungOk,
    l.digitalFuerAlleinigenUnterrichtszweck,
    l.durchNichtKommerziellenZweckGerechtfertigt,
    l.unterVerantwortungBildungseinrichtung,
    l.quellenangabeOderUnmoeglich,
    ergebnisNicht lizenzvorrangSperrt,
    l.dreistufentestEingehalten
  ]

/-- Art. 5 Abs. 3 (Ursprungslandfiktion): Bei Nutzung über eine gesicherte elektronische Umgebung
    gilt die Nutzung allein als im Sitzmitgliedstaat der Bildungseinrichtung erfolgt (unabhängig
    vom Aufenthaltsort der zugreifenden Studierenden in anderen Mitgliedstaaten). -/
def anwendbarerMitgliedstaatArt5Abs3 (l : UnterrichtsNutzungArt5Lage) : Option Mitgliedstaat :=
  match l.umgebung with
  | .gesicherteElektronischeUmgebung => some l.sitzMitgliedstaat
  | _ => none

/-- Sachverhalt für Vervielfältigungen zur Erhaltung des Kulturerbes (Art. 6, Art. 7 Abs. 2). -/
structure ErhaltungKulturerbeArt6Lage where
  einrichtung : KulturerbeEinrichtungTyp
  betroffenesRecht : BetroffenesSchutzrechtTitelII
  /-- Werk oder Schutzgegenstand befindet sich dauerhaft in der Sammlung (ErwG 29). -/
  dauerhaftInSammlung : Ergebnis
  /-- Vervielfältigung dient der Erhaltung in dem dafür notwendigen Umfang (format- und medienunabhängig). -/
  fuerErhaltungNotwendigerUmfang : Ergebnis
  /-- Dreistufentest nach Art. 7 Abs. 2 i. V. m. Art. 5 Abs. 5 RL 2001/29/EG. -/
  dreistufentestEingehalten : Ergebnis
deriving Repr

/-- Art. 6 i. V. m. Art. 7 Abs. 2: Ist die Vervielfältigung zur Erhaltung des Kulturerbes zulässig? -/
def erhaltungsAusnahmeZulaessigArt6 (l : ErhaltungKulturerbeArt6Lage) : Ergebnis :=
  ergebnisAlle [
    vonBool (istEinrichtungDesKulturerbesArt2Nr3 l.einrichtung),
    vonBool (rechtErfasstVonArt6 l.betroffenesRecht),
    l.dauerhaftInSammlung,
    l.fuerErhaltungNotwendigerUmfang,
    l.dreistufentestEingehalten
  ]

/-- Die vier Ausnahmen des Titels II für die Unabdingbarkeitsprüfung nach Art. 7 Abs. 1. -/
inductive AusnahmeTitelII where
  | art3ForschungsTdm
  | art4AllgemeinesTdm
  | art5Unterricht
  | art6KulturerbeErhaltung
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1 (i. V. m. Art. 5 Abs. 2): Ist eine der Ausnahme zuwiderlaufende
    Vertragsbestimmung unionsrechtlich durchsetzbar?
    * Für **Art. 3** und **Art. 6**: zwingend `.nein` (nicht durchsetzbar nach Art. 7 Abs. 1).
    * Für **Art. 5**: Art. 5 Abs. 2 („Unbeschadet des Artikels 7 Absatz 1“) bewahrt Art. 7 Abs. 1
      gerade im Anwendungsbereich der Ausnahme — greift kein nationaler Lizenzvorrang (`.nein`),
      bleibt jede zuwiderlaufende Vertragsklausel zwingend nicht durchsetzbar (`.nein`). Soweit
      dagegen ein nationaler Lizenzvorrang nach Art. 5 Abs. 2 eingreift (`.ja`) oder ungeklärt ist
      (`.offen`), tritt die Ausnahme des Art. 5 Abs. 1 zurück und die vertragliche Durchsetzbarkeit
      richtet sich nach nationalem Recht (`.offen`).
    * Für **Art. 4**: `.offen` — Art. 7 Abs. 1 erfasst Art. 4 nicht (folgerichtig wegen Art. 4
      Abs. 3; ErwG 18 nennt Verträge als Form des Vorbehalts); das Unionsrecht ordnet weder
      Unwirksamkeit noch zwingende Durchsetzbarkeit an, sodass nationales Vertragsrecht maßgeblich
      bleibt. -/
def entgegenstehendeVertragsklauselDurchsetzbarArt7Abs1 (a : AusnahmeTitelII)
    (lizenzvorrangGreiftArt5Abs2 : Ergebnis) : Ergebnis :=
  match a with
  | .art3ForschungsTdm => .nein
  | .art6KulturerbeErhaltung => .nein
  | .art5Unterricht =>
    match lizenzvorrangGreiftArt5Abs2 with
    | .nein => .nein
    | .ja | .offen => .offen
  | .art4AllgemeinesTdm => .offen

/-! ## Art. 26, Art. 27, Art. 29, Art. 30, Art. 31: Zeitliche Geltung und Stichtage -/

/-- Art. 31: Inkrafttreten am 20. Tag nach Veröffentlichung im ABl. L 130 (17. 5. 2019) = **6. 6. 2019**. -/
def stichtagInkrafttretenArt31 : DatumZahl := 20190606

/-- Art. 29 Abs. 1 und Art. 26 Abs. 1–2: Umsetzungsfrist und allgemeiner zeitlicher Stichtag = **7. 6. 2021**. -/
def stichtagUmsetzungArt29 : DatumZahl := 20210607

/-- Art. 27: Geltungsbeginn der Transparenzpflicht (Art. 19) für Lizenz- und Übertragungsvereinbarungen = **7. 6. 2022**. -/
def stichtagTransparenzArt27 : DatumZahl := 20220607

/-- Art. 30 Abs. 1 UAbs. 2: Bewertungsfrist der Kommission für das Art.-17-Abs.-6-Sonderregime = **7. 6. 2024**. -/
def stichtagBewertungArt17Abs6 : DatumZahl := 20240607

/-- Art. 30 Abs. 1 UAbs. 1: Frühester Zeitpunkt der Gesamtbewertung durch die Kommission = **7. 6. 2026**. -/
def stichtagGesamtbewertungArt30 : DatumZahl := 20260607

/-- Art. 29 Abs. 1: Wurde eine mitgliedstaatliche Umsetzungsmaßnahme am `datum` fristgerecht in Kraft gesetzt? -/
def umsetzungFristgerechtArt29 (datum : DatumZahl) : Bool :=
  datum ≤ stichtagUmsetzungArt29

/-- Art. 26 Abs. 1–2: Findet die Richtlinie auf eine Nutzungshandlung / ein Werk Anwendung?
    * Voraussetzung nach Abs. 1: Das Werk ist am 7. 6. 2021 oder danach urheberrechtlich geschützt.
    * Vorbehalt nach Abs. 2: Handlungen und Rechte, die vor dem 7. 6. 2021 abgeschlossen bzw.
      erworben wurden, bleiben unberührt. -/
def zeitlichAnwendbarArt26 (geschuetztAmOderNach20210607 : Ergebnis)
    (handlungOderRechtserwerbDatum : DatumZahl) : Ergebnis :=
  if handlungOderRechtserwerbDatum < stichtagUmsetzungArt29 then .nein
  else geschuetztAmOderNach20210607

/-- Art. 27: Unterliegt eine Lizenz- oder Übertragungsvereinbarung am `stichtag` bereits der
    Transparenzpflicht des Art. 19? -/
def art19TransparenzZeitlichAnwendbarArt27 (stichtag : DatumZahl) : Bool :=
  stichtag ≥ stichtagTransparenzArt27

/-- Art. 30 Abs. 1 UAbs. 1: Darf die Kommission die Gesamtbewertung am `stichtag` bereits durchführen?
    („Frühestens am 7. Juni 2026“). -/
def gesamtbewertungZulaessigArt30 (stichtag : DatumZahl) : Bool :=
  stichtag ≥ stichtagGesamtbewertungArt30

/-! ## Beweise, konstruktive Zeugen, Grenzfälle und Cross-Act-Theoreme -/

/-- **Art. 1 Abs. 2 vs. Art. 17 Abs. 3 i. V. m. ErwG 65 (Textbefund zur E-Commerce-RL 2000/31/EG):**
    Die verbindliche systematische Auslegung (`.lexSpecialisArt17Abs3VerdrangtArt14`, bestätigt durch
    ErwG 65) und der verworfene isolierte Wortlaut-Gegenstand des Art. 1 Abs. 2
    (`.wortlautArt1Abs2NurArt24`) divergieren exakt bei der RL 2000/31/EG im OCSSP-Kontext des
    Art. 17, während für RL 96/9/EG und RL 2001/29/EG (geändert durch Art. 24) sowie für die
    übrigen Richtlinien (etwa RL 2009/24/EG) beide Seiten übereinstimmen. -/
theorem art1_2_vs_art17_3_lesart_divergenz :
    bleibtUnberuehrtArt1Abs2 .wortlautArt1Abs2NurArt24 .ecommerceRL_2000_31 true = .ja ∧
    bleibtUnberuehrtArt1Abs2 .lexSpecialisArt17Abs3VerdrangtArt14 .ecommerceRL_2000_31 true = .nein ∧
    -- Außerhalb von Art. 17 bleibt RL 2000/31/EG nach beiden Lesarten unberührt (Art. 17 Abs. 3 UAbs. 2):
    bleibtUnberuehrtArt1Abs2 .lexSpecialisArt17Abs3VerdrangtArt14 .ecommerceRL_2000_31 false = .ja ∧
    -- Art. 24 ändert nur RL 96/9/EG und RL 2001/29/EG:
    geaendertDurchArt24 .datenbankRL_96_9 = true ∧
    geaendertDurchArt24 .infosocRL_2001_29 = true ∧
    geaendertDurchArt24 .ecommerceRL_2000_31 = false ∧
    bleibtUnberuehrtArt1Abs2 .lexSpecialisArt17Abs3VerdrangtArt14 .computerprogrammRL_2009_24 true = .ja := by
  decide

/-- **Art. 2 Nr. 1 (Forschungsorganisation):** Konstruktive Zeugen für Hochschule (`.ja`),
    reinvestierendes Institut (`.ja`), Privatunternehmen mit bestimmendem Einfluss und bevorzugtem
    Zugang (`.nein`) sowie offene Wertung (`.offen`). -/
theorem art2_1_forschungsorganisation_zeugen :
    let universitaet : ForschungsorganisationLage :=
      ⟨.ja, .ja, .nein, .ja, .nein⟩
    let privatfinanziertesInstitutMitBevorzugung : ForschungsorganisationLage :=
      ⟨.ja, .nein, .ja, .nein, .ja⟩
    let ungeklaerterEinfluss : ForschungsorganisationLage :=
      ⟨.ja, .ja, .nein, .nein, .offen⟩
    istForschungsorganisationArt2Nr1 universitaet = .ja ∧
    istForschungsorganisationArt2Nr1 privatfinanziertesInstitutMitBevorzugung = .nein ∧
    istForschungsorganisationArt2Nr1 ungeklaerterEinfluss = .offen := by
  decide

/-- **Art. 2 Nr. 4 (Presseveröffentlichung):** Zeitung (`.ja`), Wissenschaftsjournal zwingend
    ausgeschlossen (`.nein`), Blog ohne redaktionelle Verantwortung (`.nein`), offene
    Journalismus-Wertung (`.offen`). -/
theorem art2_4_presseveroeffentlichung_zeugen :
    let tageszeitung : PresseveroeffentlichungLage := ⟨.ja, .ja, .ja, .ja, false⟩
    let fachjournal : PresseveroeffentlichungLage := ⟨.ja, .ja, .ja, .ja, true⟩
    let privatBlog : PresseveroeffentlichungLage := ⟨.ja, .ja, .ja, .nein, false⟩
    let grenzfallMagazin : PresseveroeffentlichungLage := ⟨.offen, .ja, .ja, .ja, false⟩
    istPresseveroeffentlichungArt2Nr4 tageszeitung = .ja ∧
    istPresseveroeffentlichungArt2Nr4 fachjournal = .nein ∧
    istPresseveroeffentlichungArt2Nr4 privatBlog = .nein ∧
    istPresseveroeffentlichungArt2Nr4 grenzfallMagazin = .offen := by
  decide

/-- **Art. 2 Nr. 5–6 (Cross-Act-Brücke zu `EuLawLean.ECommerce` und `EuLawLean.DSA`):**
    1. Ein kommerzielles Videoportal ist Dienst der Informationsgesellschaft (E-Commerce) und OCSSP
       (DSM Art. 2 Nr. 6); als DSA-Referenzbeleg wird für `DSA.sozialesNetzwerk`
       `DSA.istOnlinePlattform = .ja` nachgewiesen.
    2. Die ausdrückliche Negativliste des Art. 2 Nr. 6 UAbs. 2 DSM-RL (Online-Marktplatz,
       Open-Source-Software-Plattform, nicht gewinnorientierte Online-Enzyklopädie) schließt die
       OCSSP-Eigenschaft zwingend aus (`.nein`), selbst wenn alle positiven OCSSP-Merkmale des
       Art. 2 Nr. 6 UAbs. 1 erfüllt sind (bewusste bereichsspezifische Abgrenzung gegenüber dem
       allgemeinen Hosting- und Plattformbegriff des DSA).
    3. Bei ungeklärter „großer Menge“ liefert Art. 2 Nr. 6 ehrlich `.offen`. -/
theorem art2_5_6_cross_act_ecommerce_und_dsa_divergenz :
    let onlineDienst : ECommerce.InformationsgesellschaftsDienstLage :=
      ⟨.regulaererOnlineDienst, some true, some true, some true, some true⟩
    let videoPlattformOcssp : OcsspLage :=
      ⟨istDienstDerInformationsgesellschaftArt2Nr5 onlineDienst, .keineAusnahme, .ja, .ja, .ja⟩
    let marktplatzOcssp : OcsspLage :=
      { videoPlattformOcssp with ausnahmeKategorie := .onlineMarktplatz }
    let fossPlattformOcssp : OcsspLage :=
      { videoPlattformOcssp with ausnahmeKategorie := .openSourceSoftwarePlattform }
    let enzyklopaedieOcssp : OcsspLage :=
      { videoPlattformOcssp with ausnahmeKategorie := .nichtGewinnorientierteEnzyklopaedie }
    let unklareMengeOcssp : OcsspLage :=
      { videoPlattformOcssp with grosseMengeGeschuetzterInhalte := .offen }
    -- E-Commerce-Brücke + regulärer OCSSP:
    istDienstDerInformationsgesellschaftArt2Nr5 onlineDienst = .ja ∧
    DSA.istOnlinePlattform DSA.sozialesNetzwerk = .ja ∧
    istOcsspArt2Nr6 videoPlattformOcssp = .ja ∧
    -- Kein OCSSP nach DSM Art. 2 Nr. 6 UAbs. 2 (Negativliste: Marktplatz, FOSS, Enzyklopädie):
    istOcsspArt2Nr6 marktplatzOcssp = .nein ∧
    istOcsspArt2Nr6 fossPlattformOcssp = .nein ∧
    istOcsspArt2Nr6 enzyklopaedieOcssp = .nein ∧
    -- Offene Einzelfallwertung „große Menge“ (ErwG 63) → ehrlich .offen:
    istOcsspArt2Nr6 unklareMengeOcssp = .offen := by
  decide

/-- **Konstruktiver Existenzzeuge gegen Vakuum-Sätze (Art. 3 vs. Art. 4 Computerprogramm-Asymmetrie):**
    Es existiert ein unionsrechtliches Schutzrecht (`softwareVervielfaeltigung_2009_24_4_1a`,
    Art. 4 Abs. 1 Buchst. a RL 2009/24/EG), das von der allgemeinen, opt-out-anfälligen
    TDM-Ausnahme des **Art. 4 Abs. 1** erfasst wird, in der zwingenden, opt-out-festen
    Forschungs-TDM-Ausnahme des **Art. 3 Abs. 1** jedoch fehlt! -/
theorem art3_vs_art4_computerprogramm_asymmetrie_zeuge :
    ∃ r : BetroffenesSchutzrechtTitelII,
      rechtErfasstVonArt4 r = true ∧ rechtErfasstVonArt3 r = false :=
  ⟨.softwareVervielfaeltigung_2009_24_4_1a, rfl, rfl⟩

/-- **Art. 3 vs. Art. 4 (Konkreter Auslösefall für die Computerprogramm-Lücke im Forschungs-TDM):**
    Eine Universität mit rechtmäßigem Zugang, die wissenschaftliches TDM an einem
    Computerprogramm (Quellcode/Software unter Art. 4 Abs. 1 Buchst. a RL 2009/24/EG) durchführt,
    scheitert an **Art. 3 Abs. 1** (`.nein`, da RL 2009/24/EG fehlt). Weicht sie auf **Art. 4**
    aus, genügt ein maschinenlesbarer Opt-out nach Art. 4 Abs. 3, um selbst wissenschaftliche
    Forschung vollständig zu sperren (`.nein`) — anders als bei einem literarischen Werk unter
    Art. 2 InfoSoc-RL, wo Art. 3 trotz Opt-out `.ja` bleibt (Art. 4 Abs. 4)! -/
theorem art3_vs_art4_software_vs_infosoc_forschungs_tdm :
    let uni : Art3Beguenstigter := .forschungsorganisation ⟨.ja, .ja, .nein, .ja, .nein⟩
    let tdm : TdmTechnikLage := ⟨.ja, .ja⟩
    let forschungSoftware : TdmArt3Lage :=
      ⟨uni, .softwareVervielfaeltigung_2009_24_4_1a, tdm, .ja, .ja, .ja⟩
    let forschungText : TdmArt3Lage :=
      ⟨uni, .infosocVervielfaeltigung_2001_29_2, tdm, .ja, .ja, .ja⟩
    let allgemeinSoftwareOhneOptOut : TdmArt4Lage :=
      ⟨.softwareVervielfaeltigung_2009_24_4_1a, tdm, .ja, .keinVorbehalt, .ja, .ja⟩
    let allgemeinSoftwareMitOptOut : TdmArt4Lage :=
      { allgemeinSoftwareOhneOptOut with optOut := .onlineMaschinenlesbar }
    let allgemeinTextMitOptOut : TdmArt4Lage :=
      ⟨.infosocVervielfaeltigung_2001_29_2, tdm, .ja, .onlineMaschinenlesbar, .ja, .ja⟩
    -- Bei Texten (Art. 2 RL 2001/29/EG): Art. 3 greift trotz Art.-4-Opt-out (Art. 4 Abs. 4)!
    tdmForschungZulaessigArt3 forschungText = .ja ∧
    tdmAllgemeinZulaessigArt4 .erwg18MaschinenlesbarErforderlich allgemeinTextMitOptOut = .nein ∧
    tdmGesamtZulaessigArt3OderArt4 .erwg18MaschinenlesbarErforderlich
      forschungText allgemeinTextMitOptOut = .ja ∧
    -- Bei Computerprogrammen (Art. 4 Abs. 1 Buchst. a RL 2009/24/EG): Art. 3 greift NICHT;
    -- ohne Opt-out rettet Art. 4, mit Opt-out ist selbst wissenschaftliche Forschung gesperrt!
    tdmForschungZulaessigArt3 forschungSoftware = .nein ∧
    tdmAllgemeinZulaessigArt4 .erwg18MaschinenlesbarErforderlich allgemeinSoftwareOhneOptOut = .ja ∧
    tdmGesamtZulaessigArt3OderArt4 .erwg18MaschinenlesbarErforderlich
      forschungSoftware allgemeinSoftwareMitOptOut = .nein := by
  decide

/-- **Art. 4 Abs. 3 Lesart-Divergenz zur Maschinenlesbarkeit bei Online-Inhalten (streitiger
    Fließtext-Fall, vgl. ErwG 18 in 22 Amtssprachen vs. DE/LT & OLG Hamburg 5 U 104/24):**
    Bei einem online veröffentlichten Werk mit bloßem nicht-maschinenlesbarem Vorbehalt in
    natürlicher Sprache (streitiger Grenzfall bei Website-AGB; BGH I ZR 281/25 anhängig) lässt die
    an den 22 Mehrheitsfassungen von ErwG 18 („only“ / „ne … que“ / „solo“ / „enkel“ / „wyłącznie“)
    und OLG Hamburg 5 U 104/24 ausgerichtete Lesart das TDM nach Art. 4 zu (`.ja`), während die am
    offenen Art.-4-Abs.-3-Wortlaut („etwa mit maschinenlesbaren Mitteln“) und der Nennung von
    Website-AGB in ErwG 18 orientierte Lesart die Angemessenheit offen hält (`.offen`). -/
theorem art4_3_online_optout_lesart_divergenz :
    let fallFliesstext : TdmArt4Lage :=
      ⟨.infosocVervielfaeltigung_2001_29_2, ⟨.ja, .ja⟩, .ja,
        .onlineNurFliesstextNichtMaschinenlesbar, .ja, .ja⟩
    tdmAllgemeinZulaessigArt4 .erwg18MaschinenlesbarErforderlich fallFliesstext = .ja ∧
    tdmAllgemeinZulaessigArt4 .wortlautEtwaMaschinenlesbarOffen fallFliesstext = .offen ∧
    -- Bei maschinenlesbarem Online-Vorbehalt sperren BEIDE Lesarten einheitlich:
    tdmAllgemeinZulaessigArt4 .erwg18MaschinenlesbarErforderlich
      { fallFliesstext with optOut := .onlineMaschinenlesbar } = .nein ∧
    tdmAllgemeinZulaessigArt4 .wortlautEtwaMaschinenlesbarOffen
      { fallFliesstext with optOut := .onlineMaschinenlesbar } = .nein := by
  decide

/-- **Cross-Act-Brücke Art. 4 Abs. 3 DSM-RL ↔ Art. 53 Abs. 1 Buchst. c KI-VO (AI Act) & ErwG 106:**
    1. Training außerhalb der EU mit maschinenlesbarem Art.-4-Abs.-3-Opt-out:
       - Rein territorial (`.territorialNurEuTdm`): `.nein`.
       - Über Art. 53 Abs. 1 Buchst. c KI-VO + ErwG 106 ab **2. 8. 2025** (`20250802`): `.ja` —
         **selbst für Open-Source-GPAI-Modelle ohne systemisches Risiko** (Art. 53 Abs. 2 KI-VO)!
       - Beidseitige Stichtagsgrenze: `20250801` → `.nein` vs. `20250802` → `.ja` (Neumodelle);
         `20270801` → `.nein` vs. `20270802` → `.ja` (Altmodelle vor 2. 8. 2025 nach Art. 111 Abs. 3 KI-VO). -/
theorem cross_act_art4_3_dsm_vs_ai_act_art53_1_c :
    -- Neumodell (Open Source, kein systemisches Risiko, Drittlandsanbieter, Training außerhalb EU):
    gpaiMussArt4Abs3OptOutBeachten .erwg18MaschinenlesbarErforderlich
      .erwg106ExtraterritorialeCompliancePflicht 20250801 false .nein true true false
      .onlineMaschinenlesbar = .nein ∧
    gpaiMussArt4Abs3OptOutBeachten .erwg18MaschinenlesbarErforderlich
      .erwg106ExtraterritorialeCompliancePflicht 20250802 false .nein true true false
      .onlineMaschinenlesbar = .ja ∧
    -- Rein territoriale Lesart ohne ErwG-106-Bindung weicht am 2. 8. 2025 ab:
    gpaiMussArt4Abs3OptOutBeachten .erwg18MaschinenlesbarErforderlich
      .territorialNurEuTdm 20250802 false .nein true true false
      .onlineMaschinenlesbar = .nein ∧
    -- Altmodell (in Verkehr vor 2. 8. 2025): Übergangsfrist bis 2. 8. 2027 (Art. 111 Abs. 3 KI-VO):
    gpaiMussArt4Abs3OptOutBeachten .erwg18MaschinenlesbarErforderlich
      .erwg106ExtraterritorialeCompliancePflicht 20270801 true .nein true true false
      .onlineMaschinenlesbar = .nein ∧
    gpaiMussArt4Abs3OptOutBeachten .erwg18MaschinenlesbarErforderlich
      .erwg106ExtraterritorialeCompliancePflicht 20270802 true .nein true true false
      .onlineMaschinenlesbar = .ja ∧
    -- Direkte Übereinstimmung mit EuLawLean.AIAct.gpaiPflichtGilt:
    AIAct.gpaiPflichtGilt 20250802 false .nein true true .urheberrechtsStrategie = .ja := by
  decide

/-- **Art. 5 (Digitaler Unterricht), Art. 6 (Kulturerbe) und Art. 7 Abs. 1 (Unabdingbarkeits-Asymmetrie):**
    * Art. 5 Abs. 1–3: Gesicherte Lernplattform greift (`.ja`), Ursprungslandfiktion ordnet
      allein den Sitzmitgliedstaat zu, öffentliches Netz scheitert (`.nein`), mitgliedstaatlicher
      Lizenzvorrang sperrt nur bei tatsächlich leicht verfügbaren Lizenzen.
    * Art. 6: Erhaltungskopie für dauerhafte Sammlung eines Museums greift (`.ja`), private
      nicht-öffentliche Sammlung scheitert (`.nein`).
    * Art. 7 Abs. 1: Vertragsbestimmungen gegen Art. 3, Art. 5 (soweit kein nationaler
      Lizenzvorrang nach Art. 5 Abs. 2 greift) und Art. 6 sind zwingend nicht durchsetzbar
      (`.nein`); im Bereich eines nationalen Lizenzvorrangs nach Art. 5 Abs. 2 sowie für Art. 4
      schweigt das Unionsrecht zur vertraglichen Durchsetzbarkeit (`.offen`). -/
theorem art5_art6_art7_beispiele_und_unabdingbarkeit :
    let kursInLernplattform : UnterrichtsNutzungArt5Lage := {
      betroffenesRecht := .infosocOeffentlicheWiedergabe_2001_29_3
      sitzMitgliedstaat := .DE
      digitalFuerAlleinigenUnterrichtszweck := .ja
      durchNichtKommerziellenZweckGerechtfertigt := .ja
      unterVerantwortungBildungseinrichtung := .ja
      umgebung := .gesicherteElektronischeUmgebung
      quellenangabeOderUnmoeglich := .ja
      mitgliedstaatLizenzvorrangAktiviert := .ja
      geeigneteLizenzenLeichtVerfuegbar := .nein
      dreistufentestEingehalten := .ja
    }
    let museumErhaltung : ErhaltungKulturerbeArt6Lage :=
      ⟨.oeffentlichZugaenglichesMuseum, .infosocVervielfaeltigung_2001_29_2, .ja, .ja, .ja⟩
    -- Art. 5 Abs. 1–3:
    unterrichtsAusnahmeZulaessigArt5 kursInLernplattform = .ja ∧
    anwendbarerMitgliedstaatArt5Abs3 kursInLernplattform = some .DE ∧
    unterrichtsAusnahmeZulaessigArt5
      { kursInLernplattform with geeigneteLizenzenLeichtVerfuegbar := .ja } = .nein ∧
    unterrichtsAusnahmeZulaessigArt5
      { kursInLernplattform with geeigneteLizenzenLeichtVerfuegbar := .offen } = .offen ∧
    unterrichtsAusnahmeZulaessigArt5
      { kursInLernplattform with umgebung := .oeffentlichZugaenglichesNetz } = .nein ∧
    -- Art. 6:
    erhaltungsAusnahmeZulaessigArt6 museumErhaltung = .ja ∧
    erhaltungsAusnahmeZulaessigArt6 { museumErhaltung with einrichtung := .sonstigeEinrichtung } = .nein ∧
    -- Art. 7 Abs. 1 Unabdingbarkeits-Asymmetrie:
    entgegenstehendeVertragsklauselDurchsetzbarArt7Abs1 .art3ForschungsTdm .nein = .nein ∧
    entgegenstehendeVertragsklauselDurchsetzbarArt7Abs1 .art6KulturerbeErhaltung .nein = .nein ∧
    entgegenstehendeVertragsklauselDurchsetzbarArt7Abs1 .art5Unterricht .nein = .nein ∧
    entgegenstehendeVertragsklauselDurchsetzbarArt7Abs1 .art5Unterricht .ja = .offen ∧
    entgegenstehendeVertragsklauselDurchsetzbarArt7Abs1 .art4AllgemeinesTdm .nein = .offen := by
  decide

/-- **Art. 26, Art. 27, Art. 29 und Art. 30: Beidseitige Stichtagsgrenzen.**
    * Art. 29 Abs. 1 (Umsetzung bis 7. 6. 2021): `20210607` fristgerecht, `20210608` verspätet.
    * Art. 26 Abs. 1–2 (zeitliche Anwendung ab 7. 6. 2021): `20210606` unberührt (`.nein`),
      `20210607` anwendbar (`.ja` bei geschütztem Werk, `.offen` bei ungeklärtem Schutz).
    * Art. 27 (Transparenzpflicht ab 7. 6. 2022): `20220606` → `false`, `20220607` → `true`.
    * Art. 30 Abs. 1 (Gesamtbewertung frühestens 7. 6. 2026): `20260606` → `false`, `20260607` → `true`. -/
theorem art26_bis_30_beidseitige_stichtagsgrenzen :
    umsetzungFristgerechtArt29 20210607 = true ∧
    umsetzungFristgerechtArt29 20210608 = false ∧
    zeitlichAnwendbarArt26 .ja 20210606 = .nein ∧
    zeitlichAnwendbarArt26 .ja 20210607 = .ja ∧
    zeitlichAnwendbarArt26 .offen 20210607 = .offen ∧
    art19TransparenzZeitlichAnwendbarArt27 20220606 = false ∧
    art19TransparenzZeitlichAnwendbarArt27 20220607 = true ∧
    gesamtbewertungZulaessigArt30 20260606 = false ∧
    gesamtbewertungZulaessigArt30 20260607 = true := by
  decide

/-- **Allgemeinsatz zu Art. 4 Abs. 4:** Greift die zwingende Forschungs-TDM-Ausnahme des Art. 3,
    bleibt die Gesamt-TDM-Zulässigkeit unabhängig von jeder Art.-4-Lage (insbesondere unabhängig von
    einem nach Art. 4 Abs. 3 erklärten Opt-out und jeder Online-Lesart) zwingend `.ja`. -/
theorem art4_4_optout_beruehrt_art3_nicht (lesart : LesartOnlineOptOutArt4Abs3)
    (l3 : TdmArt3Lage) (l4 : TdmArt4Lage) (h3 : tdmForschungZulaessigArt3 l3 = .ja) :
    tdmGesamtZulaessigArt3OderArt4 lesart l3 l4 = .ja := by
  simp [tdmGesamtZulaessigArt3OderArt4, h3, ergebnisOder]

end EuLawLean.DSM
