import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# CBPR2 (VO (EU) 2021/1230): Geltungsbereich, Begriffsbestimmungen, Entgeltgleichheit, Opt-in und Aufhebung (Art. 1–3, Art. 13, Art. 15–16, Anhang I–II)

Rechtsakt: Verordnung (EU) 2021/1230 des Europäischen Parlaments und des Rates vom 14. Juli 2021
über grenzüberschreitende Zahlungen in der Union (kodifizierter Text — CBPR2), konsolidierte
Fassung vom 8. 4. 2024 (`02021R1230-20240408`, einschließlich der Änderungen durch Art. 2 der
Sofortzahlungs-Verordnung (EU) 2024/886 vom 13. 3. 2024 in Art. 3 Abs. 5 und Art. 6 Abs. 2);
ergänzend Erstfassung ABl. L 274 vom 30. 7. 2021, S. 20 (`32021R1230`) für Erwägungsgründe
(ErwG 1–7, 21) und das amtliche Veröffentlichungsdatum (Inkrafttreten am 20. Tag danach =
**19. August 2021**, `20210819`).

Quellen-, Sprach- und Verweisbefunde (`02021R1230-20240408` / `32021R1230` im Abgleich DE/EN/FR):
* **Keine Berichtigungen zu `32021R1230`:** Laut CELLAR-SPARQL-Prüfung (Stand Dezember 2026) gibt
  es keine Berichtigungen (`R(01)` ff.) in irgendeiner Amtssprache; einziger Änderungsrechtsakt ist
  **VO (EU) 2024/886** (Art. 2, wirksam ab 8. 4. 2024 → konsolidierte Fassung `02021R1230-20240408`).
* **Veralteter Verweis auf die aufgehobene PSD1 (`RL 2007/64/EG`) in Art. 3 Abs. 3 Satz 3 und
  ErwG 6 (ohne Anhang-II-Nachfolgenorm in der PSD2):** Trotz Kodifizierung im Juli 2021 verweist
  Art. 3 Abs. 3 Satz 3 (DE/EN/FR übereinstimmend) weiterhin auf den gemäß „Artikel 85 Absatz 1 der
  Richtlinie 2007/64/EG“ eingesetzten Zahlungsverkehrsausschuss, obwohl die RL 2007/64/EG bereits
  zum 13. 1. 2018 durch **Art. 114 RL (EU) 2015/2366 (PSD2)** aufgehoben wurde. **Anhang II PSD2
  enthält für Art. 85 Abs. 1 PSD1 keinen Eintrag** (Art. 109 PSD2 regelt Übergangsbestimmungen für
  Zahlungsinstitute entsprechend Art. 88 PSD1); die Kommission führt den Zahlungsverkehrsausschuss
  auf seiner historischen Errichtungsgrundlage fort.
* **Normkollision Art. 3 Abs. 1 CBPR2 vs. Art. 5b Abs. 1 SEPA-VO — aufgelöst durch Art. 3 Abs. 5
  (VO (EU) 2024/886):** Da Art. 3 Abs. 1 dem Wortlaut nach **gleiche** Entgelte („die gleichen
  Entgelte“ / EN „the same as“ / FR „identiques“) vorschreibt, hätte eine teurere inländische
  Landeswährungs-Echtzeitüberweisung in einem Nicht-Euro-Mitgliedstaat mit der Obergrenze des
  Art. 5b Abs. 1 SEPA-VO (Euro-Echtzeitüberweisung ≤ Standard-Euro-Überweisung) kollidiert.
  Art. 3 Abs. 5 suspendiert daher seit dem 8. 4. 2024 Art. 3 Abs. 1, sobald Art. 5b Abs. 1 SEPA-VO
  einen Nicht-Euro-MS-ZDL zu einem *niedrigeren* Entgelt für eine grenzüberschreitende
  Euro-Echtzeitüberweisung verpflichtet (vgl. `32024R0886` ErwG 30).
* **Deutschsprachiger Redaktionsfehler in Art. 3 Abs. 5 UAbs. 2 (`02021R1230-20240408`):** DE
  schreibt „Für die Zwecke des Unterabsatzes 1 dieses **Artikels**“ (mit überzähligem Leerzeichen
  `„Echtzeitüberweisung “`), während EN („the first subparagraph of this **paragraph**“) und FR
  („du premier alinéa du présent **paragraphe**“) zutreffend auf Absatz 5 verweisen (wirkungslos,
  da Art. 3 selbst keine Unterabsätze auf Artikelebene hat).
* **Französischsprachiger Redaktionsfehler in Art. 15 UAbs. 2:** FR schreibt bei der
  Verweisumleitung der Verordnung (EG) Nr. 924/2009 „Les références faites à la **directive**
  abrogée s’entendent comme faites à la présente **directive**“ statt „règlement“ (DE und EN
  zutreffend „Verordnung“ / „Regulation“; wirkungslos).
* **Wirkungslose deutschsprachige Tippfehler:** `Anhang I` („Artikel 2,3,4, 5 7 und 8“).

Lesarten:
* `LesartEntgeltgleichheitArt3`:
  - `wortlautStrikteGleichheit`: Wortlautnahe Lesart („die gleichen Entgelte“ / EN „shall be the
    same as“ / FR „sont identiques“) — verlangt exakte Gleichheit (`entgeltGrenz = entgeltInland`);
    erklärt die Notwendigkeit des Art. 3 Abs. 5 bei niedrigerem SEPA-Art.-5b-Entgelt.
  - `teleologischHoechstgrenze`: Teleologische Obergrenzen-Lesart (`entgeltGrenz ≤ entgeltInland`)
    — nur *höhere* grenzüberschreitende Entgelte verstoßen gegen den Binnenmarktzweck (ErwG 2),
    während niedrigere grenzüberschreitende Entgelte zugunsten des Nutzers nicht beanstandet werden.

Modelliert:
* **Art. 1 Abs. 1–3:** Sachlicher und währungsbezogener Anwendungsbereich in sauberer Trennung
  zwischen dem allgemeinen Anwendungsbereich (Abs. 2 UAbs. 1: grenzüberschreitende Zahlungen in
  Euro oder in wirksam notifizierten Art.-13-Opt-in-Währungen) und dem erweiterten
  Transparenz-Anwendungsbereich der Art. 4 und 5 (Abs. 2 UAbs. 2: inländische *und*
  grenzüberschreitende Zahlungen in Euro oder jeder sonstigen EU-Landeswährung mit
  Währungsumrechnung — unter Ausschluss von Drittstaatswährungen!), sowie die
  Interbanken- und Korrespondenzbanken-Ausnahme des Abs. 3 (Zahlungen auf eigene Rechnung oder für
  Rechnung anderer ZDL).
* **Art. 2 Nr. 1–15:** Elektronische Verarbeitung als Kernmerkmal von grenzüberschreitender und
  Inlandszahlung (Nr. 1–2, Scheck-Ausnahme nach ErwG 3–4), Zahlungsdienstleister-Begriff einschl.
  Art.-32-PSD2-Personen und CRD-Art.-2-Abs.-5-Ausnahme (Nr. 5), Entgeltbegriff inkl. direkter,
  indirekter und Währungsumrechnungsentgelte (Nr. 9), Verbraucher (Nr. 11) und Kleinstunternehmen
  nach Empfehlung 2003/361/EG (`< 10` Beschäftigte und Umsatz oder Bilanzsumme `≤ 2 000 000 EUR`,
  Nr. 12).
* **Art. 3 Abs. 1–5:** Entgeltgleichheitsgebot für Euro-Zahlungen (Abs. 1) und Art.-13-Opt-in-
  Währungen (Abs. 2), unbestimmter Vergleichsmaßstab „entsprechende Inlandszahlung“ (Abs. 3, ErwG 5
  — ehrlich über `Option Bool → .offen`), Währungsumrechnungsausnahme (Abs. 4) sowie die durch
  VO (EU) 2024/886 ab `20240408` eingefügte Nicht-Euro-MS-Echtzeitüberweisungs-Ausnahme (Abs. 5).
* **Art. 13:** Opt-in-Notifizierung eines Nicht-Euro-Mitgliedstaats mit exakter **14-Tage-Frist**
  nach Veröffentlichung im Amtsblatt (zweiseitige Kante `13` vs. `14` Tage; praktische Hauptfälle:
  **Schweden / SEK** — schwedisches Gesetz SFS 2002:598 § 1 aus der Vorgänger-Notifizierung unter
  VO (EG) Nr. 2560/2001 bzw. 924/2009 — sowie **Rumänien / RON** — Amtsblattmitteilung
  `52011XC0715(01)`, bestätigt durch Art. 3 Abs. 1 der rumänischen Regierungsentscheidung
  Nr. 936/2022).
* **Art. 15–16 & Anhang I–II:** Aufhebung der VO (EG) Nr. 924/2009 zum **19. 8. 2021** (`20210818`
  vs. `20210819`) und gesetzliche Verweisumleitung nach der Entsprechungstabelle in Anhang II.

Nicht modelliert:
* Einzelne nationale Leitlinien der zuständigen Behörden zur Bestimmung „entsprechender
  Inlandszahlungen“ nach Art. 3 Abs. 3 Satz 2 (als `Option Bool` offen gehalten).
* **EWR-Geltung (Modellgrenze EU-27):** Das Modul bildet ausdrücklich nur den unionsrechtlichen
  **EU-27-Geltungsbereich** ab; Island, Liechtenstein und Norwegen werden als `Staat.drittstaat`
  außerhalb der 27 EU-Mitgliedstaaten geführt, sodass ein `false` für einen EWR-EFTA-Staat (z. B.
  Norwegen) ausschließlich diese Modellgrenze ausdrückt und keine materielle Verneinung der
  EWR-Geltung darstellt. Im EWR wurde die Grundverordnung VO (EU) 2021/1230 durch den
  **EWR-Beschluss Nr. 170/2024** (ABl. L, 2024/2537) mit gestaffelter Geltung übernommen:
  Grundverordnung seit **1. August 2025** (`20250801`), **Art. 4 Abs. 1–4 und Art. 5** für die
  EFTA-Staaten seit **1. August 2026** (`20260801`), **Art. 4 Abs. 5–6** ab **1. August 2027**
  (`20270801`), jeweils mit angepasstem Währungsbegriff; die Änderungsverordnung **VO (EU) 2024/886**
  wird von der EFTA gesondert geprüft („under scrutiny“).
-/

namespace EuLawLean.CBPR2

open EuLawLean

/-- Die Verordnung über grenzüberschreitende Zahlungen (CBPR2) in der konsolidierten Fassung vom
    8. 4. 2024 (einschließlich der Änderungen durch VO (EU) 2024/886). -/
def cbpr2VO : Rechtsakt where
  celex := "02021R1230-20240408"
  kurz := "CBPR2-VO"
  titel := "Verordnung (EU) 2021/1230 über grenzüberschreitende Zahlungen in der Union (kodifizierter Text, i. d. F. VO (EU) 2024/886)"
  fassung := "konsolidierte Fassung vom 8. 4. 2024 (02021R1230-20240408)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für exakte Stichtagsvergleiche. -/
abbrev DatumZahl := Nat

/-- Exakter ganzzahliger Betrag in Eurocent bzw. der kleinsten Währungseinheit (keine Floats!). -/
abbrev Cent := Nat

/-- Art. 16 i. V. m. ABl. L 274 vom 30. 7. 2021, S. 20: Inkrafttreten der VO (EU) 2021/1230 am
    zwanzigsten Tag nach Veröffentlichung = **19. August 2021**. -/
def stichtagInkrafttretenCbpr2Art16 : DatumZahl := 20210819

/-- Inkrafttreten der Änderungsverordnung (EU) 2024/886 (ABl. L, 2024/886 vom 19. 3. 2024 + 20 Tage
    = **8. April 2024**; Einfügung Art. 3 Abs. 5 und Neufassung Art. 6 Abs. 2). -/
def stichtagAenderungVo2024_886 : DatumZahl := 20240408

/-- Art. 13 UAbs. 2 Satz 2: Wartefrist bis zum Wirksamwerden der Ausweitung auf eine
    Nicht-Euro-Landeswährung — **14 Tage** nach Veröffentlichung im Amtsblatt. -/
def optInWartefristTageArt13 : Nat := 14

/-- Art. 2 Nr. 12 i. V. m. Art. 2 Abs. 3 des Anhangs der Empfehlung 2003/361/EG:
    Beschäftigten-Obergrenze für Kleinstunternehmen — **weniger als 10** Personen (`< 10`). -/
def schwelleKleinstBeschaeftigteArt2Nr12 : Nat := 10

/-- Art. 2 Nr. 12 i. V. m. Art. 2 Abs. 3 des Anhangs der Empfehlung 2003/361/EG:
    Jahresumsatz- bzw. Jahresbilanzsummen-Obergrenze für Kleinstunternehmen — **2 000 000 EUR**
    (`≤ 2_000_000`). -/
def schwelleKleinstFinanzEuroArt2Nr12 : Nat := 2_000_000

/-! ## Dreiwertige Hilfsfunktionen (`Ergebnis`) -/

/-- Wandelt einen `Bool`-Wert in ein bestimmtes `Ergebnis` um. -/
def vonBool : Bool → Ergebnis
  | true => .ja
  | false => .nein

/-- Wandelt ein `Option Bool` ehrlich in ein dreiwertiges `Ergebnis` um (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Dreiwertiges logisches UND (Kleene-Logik): `.nein` dominiert `.offen`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertiges logisches ODER (Kleene-Logik): `.ja` dominiert `.offen`. -/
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

/-! ## Wörtliche Zitate (`02021R1230-20240408` Art. 1–3, 13, 15–16, Anhang I–II; `32021R1230` ErwG) -/

def erwg3_schecks : Zitat := zitat "32021R1230" "ErwG 3"
  "Für Zahlungsinstrumente wie Schecks, die hauptsächlich oder ausschließlich in Papierform \
  bestehen, empfiehlt es sich nicht, den Grundsatz der Gleichheit der Entgelte anzuwenden, da sie \
  sich naturgemäß nicht so effizient bearbeiten lassen wie elektronische Zahlungen."

def erwg4_indirekte_entgelte : Zitat := zitat "32021R1230" "ErwG 4"
  "Der Grundsatz der Gleichheit der Entgelte sollte für Zahlungen gelten, die in Papierform oder \
  in bar ausgelöst oder abgeschlossen und im Zuge der Zahlungsausführungskette elektronisch \
  verarbeitet werden, außer für Schecks; er sollte auch für alle Entgelte gelten, die direkt oder \
  indirekt mit einem Zahlungsvorgang verbunden sind, einschließlich von Entgelten, die mit einem \
  Vertrag in Zusammenhang stehen."

def erwg5_entsprechende_inlandszahlung : Zitat := zitat "32021R1230" "ErwG 5"
  "Für die Bestimmung der Inlandszahlung, die einer grenzüberschreitenden Zahlung entspricht, \
  sollten unter anderem folgende Kriterien herangezogen werden können: die Art und Weise der \
  Auftragserteilung, der Ausführung und des Abschlusses der Zahlung, der Automatisierungsgrad, \
  eine etwaige Zahlungsgarantie, der Status des Kunden und die Beziehung zum Zahlungsdienstleister \
  oder das benutzte Zahlungsinstrument gemäß der Definition in Artikel 4 Nummer 14 der Richtlinie \
  (EU) 2015/2366 des Europäischen Parlaments und des Rates (6). Diese Kriterien sollten nicht als \
  erschöpfend betrachtet werden."

def erwg7_ansaessigkeit : Zitat := zitat "32021R1230" "ErwG 7"
  "Ein Zahlungsdienstleister gilt als in dem Mitgliedstaat ansässig, in dem er dem \
  Zahlungsdienstnutzer seine Dienste erbringt."

def art1_1_2_3 : Zitat := zitat "02021R1230-20240408" "Art. 1 Abs. 1–3"
  "In dieser Verordnung werden Bestimmungen über grenzüberschreitende Zahlungen und über die \
  Transparenz von Währungsumrechnungsentgelten innerhalb der Union festgelegt. (2) Diese \
  Verordnung gilt im Einklang mit der Richtlinie (EU) 2015/2366 für grenzüberschreitende \
  Zahlungen, die in Euro oder einer Landeswährung der Mitgliedstaaten getätigt werden, die gemäß \
  Artikel 13 der vorliegenden Verordnung ihren Beschluss, die Anwendung dieser Verordnung auf ihre \
  Landeswährung auszudehnen, mitgeteilt haben. Ungeachtet des ersten Unterabsatzes dieses Absatzes \
  gelten die Artikel 4 und 5 für inländische und grenzüberschreitende Zahlungen, die auf Euro oder \
  auf eine Landeswährung eines Mitgliedstaats lauten, die nicht der Euro ist, und eine \
  Währungsumrechnung beinhalten. (3) Diese Verordnung gilt nicht für Zahlungen, die \
  Zahlungsdienstleister auf eigene Rechnung oder für Rechnung anderer Zahlungsdienstleister \
  vornehmen."

def art2_nr1_2 : Zitat := zitat "02021R1230-20240408" "Art. 2 Nr. 1–2"
  "„grenzüberschreitende Zahlung“ einen elektronisch verarbeiteten Zahlungsvorgang, der von einem \
  Zahler oder von einem oder über einen Zahlungsempfänger ausgelöst wird und bei dem der \
  Zahlungsdienstleister des Zahlers und der Zahlungsdienstleister des Zahlungsempfängers in \
  unterschiedlichen Mitgliedstaaten ansässig sind; 2. „Inlandszahlung“ einen elektronisch \
  verarbeiteten Zahlungsvorgang, der von einem Zahler oder von einem oder über einen \
  Zahlungsempfänger ausgelöst wird und bei dem der Zahlungsdienstleister des Zahlers und der \
  Zahlungsdienstleister des Zahlungsempfängers in ein und demselben Mitgliedstaat ansässig sind;"

def art2_nr5 : Zitat := zitat "02021R1230-20240408" "Art. 2 Nr. 5"
  "„Zahlungsdienstleister“ eine der in Artikel 1 Absatz 1 der Richtlinie (EU) 2015/2366 genannten \
  Kategorien juristischer Personen oder eine in Artikel 32 dieser Richtlinie genannte natürliche \
  oder juristische Person, jedoch mit Ausnahme der Institute, die in Artikel 2 Absatz 5 Nummern 2 \
  bis 23 der Richtlinie 2013/36/EU des Europäischen Parlaments und des Rates ( 1 ) genannt sind \
  und für die ein Mitgliedstaat die in Artikel 2 Absatz 5 der Richtlinie (EU) 2015/2366 \
  vorgesehene Ausnahme gewährt hat;"

def art2_nr9 : Zitat := zitat "02021R1230-20240408" "Art. 2 Nr. 9"
  "„Entgelt“ jeden Betrag, den ein Zahlungsdienstleister von einem Zahlungsdienstnutzer erhebt \
  und der direkt oder indirekt mit einem Zahlungsvorgang verbunden ist, jeden Betrag, den ein \
  Zahlungsdienstleister oder eine Partei, die Währungsumrechnungen gemäß Artikel 59 Absatz 2 der \
  Richtlinie (EU) 2015/2366 erbringt, von einem Zahlungsdienstnutzer für eine Währungsumrechnung \
  erhebt, oder eine Kombination aus beidem;"

def art2_nr11_12 : Zitat := zitat "02021R1230-20240408" "Art. 2 Nr. 11–12"
  "„Verbraucher“ eine natürliche Person, die zu Zwecken handelt, die nicht ihrer gewerblichen oder \
  beruflichen Tätigkeit zugerechnet werden können; 12. „Kleinstunternehmen“ ein Unternehmen, das \
  zum Zeitpunkt des Abschlusses des Zahlungsdienstvertrags ein Unternehmen im Sinne von Artikel 1 \
  und Artikel 2 Absätze 1 und 3 des Anhangs der Empfehlung 2003/361/EG der Kommission ( 3 ) ist;"

def art3_1_2 : Zitat := zitat "02021R1230-20240408" "Art. 3 Abs. 1–2"
  "Zahlungsdienstleister erheben von einem Zahlungsdienstnutzer für grenzüberschreitende Zahlungen \
  in Euro die gleichen Entgelte, die sie für entsprechende Inlandszahlungen in gleicher Höhe in \
  der Landeswährung des Mitgliedstaats, in dem der Zahlungsdienstleister des Zahlungsdienstnutzers \
  ansässig ist, erheben. (2) Für grenzüberschreitende Zahlungen in der Landeswährung eines \
  Mitgliedstaats, der gemäß Artikel 13 seinen Beschluss mitgeteilt hat, die Anwendung dieser \
  Verordnung auf seine Landeswährung zu erweitern, erheben Zahlungsdienstleister von einem \
  Zahlungsdienstnutzer die gleichen Entgelte, die sie von Zahlungsdienstnutzern für entsprechende \
  Inlandszahlungen in gleicher Höhe und in derselben Währung erheben."

def art3_3_4 : Zitat := zitat "02021R1230-20240408" "Art. 3 Abs. 3–4"
  "Bei der Berechnung der Entgelte für grenzüberschreitende Zahlungen für die Zwecke von Absatz 1 \
  muss der Zahlungsdienstleister die entsprechende Inlandszahlung bestimmen. Die zuständigen \
  Behörden erstellen Leitlinien zur Bestimmung der entsprechenden Inlandszahlungen, wenn sie dies \
  für erforderlich halten. Die zuständigen Behörden arbeiten im Rahmen des gemäß Artikel 85 Absatz \
  1 der Richtlinie 2007/64/EG eingesetzten Zahlungsverkehrsausschusses aktiv zusammen, um die \
  Kohärenz der Leitlinien für entsprechende Inlandszahlungen sicherzustellen. (4) Die Absätze 1 \
  und 2 gelten nicht für Entgelte für die Währungsumrechnung."

def art3_5_vo2024_886 : Zitat := zitat "02021R1230-20240408" "Art. 3 Abs. 5"
  "Absatz 1 findet keine Anwendung, wenn ein Zahlungsdienstleister aus einem Mitgliedstaat, dessen \
  Währung nicht der Euro ist, nach Artikel 5b Absatz 1 der Verordnung (EU) Nr. 260/2012 des \
  Europäischen Parlaments und des Rates ( 4 ) für Echtzeitüberweisungen ein Entgelt erheben \
  müsste, das niedriger wäre als dasjenige, welches bei Anwendung von Absatz 1 des vorliegenden \
  Artikels für die gleiche Echtzeitüberweisung erhoben würde. Für die Zwecke des Unterabsatzes 1 \
  dieses Artikels bezeichnet der Ausdruck „Echtzeitüberweisung “ eine Echtzeitüberweisung im Sinne \
  von Artikel 2 Nummer 1a der Verordnung (EU) Nr. 260/2012, die auf Euro lautet und \
  grenzüberschreitend ist."

def art13_opt_in : Zitat := zitat "02021R1230-20240408" "Art. 13"
  "Ein Mitgliedstaat, der den Euro nicht als seine Währung eingeführt hat und beschließt, die \
  Anwendung dieser Verordnung auf seine Landeswährung auszudehnen, teilt dies der Kommission mit. \
  Diese Mitteilung wird im Amtsblatt der Europäischen Union veröffentlicht. Die Ausweitung des \
  Geltungsbereichs dieser Verordnung auf die Landeswährung des betreffenden Mitgliedstaats wird 14 \
  Tage nach dieser Veröffentlichung wirksam."

def art15_aufhebung : Zitat := zitat "02021R1230-20240408" "Art. 15"
  "Die Verordnung (EG) Nr. 924/2009 wird aufgehoben. Bezugnahmen auf die aufgehobene Verordnung \
  gelten als Bezugnahmen auf die vorliegende Verordnung und sind nach Maßgabe der \
  Entsprechungstabelle in Anhang II zu lesen."

def art16_inkrafttreten : Zitat := zitat "02021R1230-20240408" "Art. 16"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Diese Verordnung ist in allen ihren Teilen verbindlich und gilt \
  unmittelbar in jedem Mitgliedstaat."

def anhangI_liste : Zitat := zitat "02021R1230-20240408" "Anhang I"
  "Verordnung (EG) Nr. 924/2009 des Europäischen Parlaments und des Rates (ABl. L 266 vom \
  9.10.2009, S. 11)."

def anhangII_auszug : Zitat := zitat "02021R1230-20240408" "Anhang II"
  "Artikel 3a Artikel 4 Artikel 3b Artikel 5"

/-! ## Staaten, Währungen und Opt-in nach Art. 13 -/

/-- Ein Staat im Rahmen des EU-27-Zuschnitts dieses CBPR2-Modells: einer der 27 EU-Mitgliedstaaten
    oder ein Drittstaat (einschl. EWR-EFTA-Staaten IS/LI/NO — Modellgrenze EU-27; zur EWR-Geltung
    nach EWR-Beschluss Nr. 170/2024 ab 1. 8. 2025 / 1. 8. 2026 / 1. 8. 2027 siehe Modulübersicht). -/
inductive Staat where
  | mitgliedstaat (m : Mitgliedstaat)
  | drittstaat (code : String)
deriving DecidableEq, Repr

/-- Liegt der Staat innerhalb der 27 EU-Mitgliedstaaten (EU-27-Modellbereich; `false` für einen
    EWR-EFTA-Staat wie Norwegen bezeichnet diese Modellgrenze, nicht die EWR-Rechtslage nach
    EWR-Beschluss Nr. 170/2024)? -/
def Staat.istEU : Staat → Bool
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

/-- Art. 13 UAbs. 2 Satz 2: Ist die Ausweitung der Verordnung auf die Landeswährung eines
    Nicht-Euro-Mitgliedstaats bereits wirksam (14 Tage nach Veröffentlichung im Amtsblatt)? -/
def optInWirksamArt13 (notifiziertUndVeroeffentlicht : Bool)
    (tageNachVeroeffentlichung : Nat) : Bool :=
  notifiziertUndVeroeffentlicht && tageNachVeroeffentlichung ≥ optInWartefristTageArt13

/-- Währung eines Zahlungsvorgangs im Sinne von Art. 1 Abs. 2 und Art. 13. -/
inductive Waehrung where
  /-- Euro (Währung des Euro-Währungsgebiets). -/
  | euro
  /-- Landeswährung eines Nicht-Euro-Mitgliedstaats mit Notifizierung nach Art. 13:
      insbesondere **Schweden / SEK** (schwedisches Gesetz SFS 2002:598 § 1) und **Rumänien / RON**
      (Amtsblattmitteilung `52011XC0715(01)`, rumänische Regierungsentscheidung Nr. 936/2022 Art. 3
      Abs. 1), wirksam ab Tag 14 nach Veröffentlichung im Amtsblatt. -/
  | optInEuLandeswaehrung (ms : Mitgliedstaat) (code : String)
      (notifiziertUndVeroeffentlicht : Bool) (tageNachVeroeffentlichung : Nat)
  /-- Landeswährung eines Nicht-Euro-Mitgliedstaats *ohne* Art.-13-Opt-in (z. B. PLN, CZK, HUF,
      DKK — nicht SEK oder RON!). -/
  | sonstigeEuLandeswaehrung (ms : Mitgliedstaat) (code : String)
  /-- Währung eines Drittstaats (z. B. USD, GBP, CHF — weder von Art. 1 Abs. 2 UAbs. 1 noch von
      Art. 4–5 nach Art. 1 Abs. 2 UAbs. 2 im EU-27-Modellbereich erfasst). -/
  | drittstaatsWaehrung (code : String)
deriving DecidableEq, Repr

/-- Handelt es sich um den Euro oder eine sonstige Landeswährung eines EU-Mitgliedstaats
    (maßgeblich für Art. 1 Abs. 2 UAbs. 2 und Art. 4 Abs. 5 UAbs. 1)? -/
def Waehrung.istEuWaehrung : Waehrung → Bool
  | .euro => true
  | .optInEuLandeswaehrung _ _ _ _ => true
  | .sonstigeEuLandeswaehrung _ _ => true
  | .drittstaatsWaehrung _ => false

/-- Ist die Währung vom allgemeinen Geltungsbereich des Art. 1 Abs. 2 UAbs. 1 (insb. Art. 3
    Entgeltgleichheit) erfasst? -/
def Waehrung.imAllgemeinenGeltungsbereichArt1Abs2 : Waehrung → Bool
  | .euro => true
  | .optInEuLandeswaehrung _ _ notifiziert tage => optInWirksamArt13 notifiziert tage
  | .sonstigeEuLandeswaehrung _ _ => false
  | .drittstaatsWaehrung _ => false

/-! ## Begriffsbestimmungen (Art. 2 Nr. 1–12) und Geltungsbereich (Art. 1 Abs. 2–3) -/

/-- Art der Verarbeitung eines Zahlungsvorgangs (Art. 2 Nr. 1–2 i. V. m. ErwG 3–4). -/
inductive VerarbeitungsArt where
  /-- Im Zuge der Zahlungsausführungskette elektronisch verarbeitet (einschließlich bar oder in
      Papierform ausgelöster/abgeschlossener Zahlungen außer Schecks, ErwG 4). -/
  | elektronischVerarbeitet
  /-- Schecks oder sonstige ausschließlich/hauptsächlich in Papierform abgewickelte
      Zahlungsinstrumente (nicht elektronisch verarbeitet, ErwG 3). -/
  | scheckOderReinPapiergestuetzt
deriving DecidableEq, Repr

/-- Einordnung eines Zahlungsvorgangs nach Art. 2 Nr. 1 und Nr. 2. -/
inductive ZahlungsBezugArt2 where
  /-- Art. 2 Nr. 1: elektronisch verarbeitet, beide ZDL in *unterschiedlichen* EU-Mitgliedstaaten. -/
  | grenzueberschreitend
  /-- Art. 2 Nr. 2: elektronisch verarbeitet, beide ZDL in *ein und demselben* EU-Mitgliedstaat. -/
  | inlaendisch
  /-- Nicht elektronisch verarbeitet (z. B. Scheck nach ErwG 3). -/
  | nichtElektronisch
  /-- Mindestens ein ZDL außerhalb der Union ansässig (One-Leg oder Drittstaatszahlung). -/
  | drittstaatsBezug
deriving DecidableEq, Repr

/-- Bestimmt nach Art. 2 Nr. 1 und Nr. 2 die räumliche und technische Einordnung eines
    Zahlungsvorgangs (Ansässigkeit des ZDL nach ErwG 7: Mitgliedstaat der Diensterbringung). -/
def bestimmeZahlungsBezugArt2 (verarbeitungsArt : VerarbeitungsArt)
    (zdlZahlerStaat zdlEmpfaengerStaat : Staat) : ZahlungsBezugArt2 :=
  match verarbeitungsArt with
  | .scheckOderReinPapiergestuetzt => .nichtElektronisch
  | .elektronischVerarbeitet =>
    match zdlZahlerStaat, zdlEmpfaengerStaat with
    | .mitgliedstaat m1, .mitgliedstaat m2 =>
      if m1 == m2 then .inlaendisch else .grenzueberschreitend
    | _, _ => .drittstaatsBezug

/-- Kategorie des Anbieters nach Art. 2 Nr. 5 CBPR2. -/
inductive ZdlKategorieArt2Nr5 where
  /-- Eine der in Art. 1 Abs. 1 PSD2 genannten Kategorien juristischer Personen. -/
  | psd2Art1Abs1Kategorie
  /-- Natürliche oder juristische Person nach Art. 32 PSD2 (ausgenommene Klein-Zahlungsinstitute). -/
  | psd2Art32AusnahmePerson
  /-- In Art. 2 Abs. 5 Nr. 2–23 RL 2013/36/EU (CRD) genanntes Institut mit nationaler Ausnahme
      nach Art. 2 Abs. 5 PSD2 (nach Art. 2 Nr. 5 CBPR2 ausdrücklich *ausgenommen*!). -/
  | crdArt2Abs5MitPsd2Ausnahme
  /-- Kein Zahlungsdienstleister (z. B. reiner Händler oder unabhängiger DCC-Drittanbieter ohne
      ZDL-Eigenschaft — letzterer unterliegt jedoch als „Partei“ nach Art. 59 Abs. 2 PSD2 den
      Pflichten des Art. 4 Abs. 1, 3, 4, 7!). -/
  | keinZdl
deriving DecidableEq, Repr

/-- Art. 2 Nr. 5: Ist die Stelle ein „Zahlungsdienstleister“ im Sinne der CBPR2-VO? -/
def istZahlungsdienstleisterArt2Nr5 : ZdlKategorieArt2Nr5 → Bool
  | .psd2Art1Abs1Kategorie => true
  | .psd2Art32AusnahmePerson => true
  | .crdArt2Abs5MitPsd2Ausnahme => false
  | .keinZdl => false

/-- Rechtsstellung des Zahlungsdienstnutzers nach Art. 2 Nr. 6, Nr. 11 und Nr. 12. -/
inductive NutzerStatusArt2 where
  /-- Verbraucher (Art. 2 Nr. 11). -/
  | verbraucher
  /-- Kleinstunternehmen (Art. 2 Nr. 12 i. V. m. Empfehlung 2003/361/EG). -/
  | kleinstunternehmen
  /-- Sonstiger Unternehmer oberhalb der Kleinstunternehmensschwelle. -/
  | sonstigerUnternehmer
  /-- Tatsächlich ungeklärter Status (`→ .offen`). -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Unternehmenskennzahlen zur Prüfung der Kleinstunternehmenseigenschaft nach Art. 2 Nr. 12
    (zum Zeitpunkt des Abschlusses des Zahlungsdienstvertrags). -/
structure KleinstunternehmenDatenArt2Nr12 where
  beschaeftigte : Nat
  jahresumsatzEuro : Nat
  jahresbilanzsummeEuro : Nat
deriving DecidableEq, Repr

/-- Art. 2 Nr. 12 i. V. m. Art. 2 Abs. 3 des Anhangs der Empfehlung 2003/361/EG:
    Weniger als 10 Beschäftigte (`< 10`) UND Jahresumsatz oder Jahresbilanzsumme höchstens
    2 000 000 EUR (`≤ 2_000_000`). -/
def istKleinstunternehmenArt2Nr12 (d : KleinstunternehmenDatenArt2Nr12) : Bool :=
  d.beschaeftigte < schwelleKleinstBeschaeftigteArt2Nr12 &&
  (d.jahresumsatzEuro ≤ schwelleKleinstFinanzEuroArt2Nr12 ||
   d.jahresbilanzsummeEuro ≤ schwelleKleinstFinanzEuroArt2Nr12)

/-- Art. 1 Abs. 3: Erfolgt die Zahlung im Kundenverhältnis oder zwischen Zahlungsdienstleistern
    auf eigene Rechnung / für Rechnung anderer Zahlungsdienstleister (Korrespondenzbanken)? -/
inductive RechnungsVerhaeltnisArt1Abs3 where
  /-- Zahlung für einen Zahlungsdienstnutzer (erfasst). -/
  | fuerZahlungsdienstnutzer
  /-- Zahlung eines ZDL auf eigene Rechnung oder für Rechnung eines anderen ZDL (ausgenommen!). -/
  | zdlEigenOderFremdZdlRechnung
deriving DecidableEq, Repr

/-- Vollständige Eingaben zur Prüfung des Anwendungsbereichs nach Art. 1 Abs. 2–3 und Art. 16. -/
structure GeltungsAnfrageArt1 where
  /-- Prüfdatum (`YYYYMMDD`, maßgeblich für Inkrafttreten am `20210819`). -/
  datum : DatumZahl
  /-- Kategorie des verpflichteten ZDL (Art. 2 Nr. 5). -/
  zdlKategorie : ZdlKategorieArt2Nr5
  /-- Ansässigkeitsstaat des ZDL des Zahlers (ErwG 7). -/
  zdlZahlerStaat : Staat
  /-- Ansässigkeitsstaat des ZDL des Zahlungsempfängers (ErwG 7). -/
  zdlEmpfaengerStaat : Staat
  /-- Elektronische Verarbeitung oder Scheck/Papier (Art. 2 Nr. 1–2, ErwG 3–4). -/
  verarbeitungsArt : VerarbeitungsArt
  /-- Währung des Zahlungsvorgangs (Euro, Opt-in-EU-Währung, sonstige EU-Währung, Drittwährung). -/
  waehrung : Waehrung
  /-- Kundenverhältnis vs. ZDL-Eigen- oder Korrespondenzbankrechnung (Art. 1 Abs. 3). -/
  rechnungsVerhaeltnis : RechnungsVerhaeltnisArt1Abs3
  /-- Beinhaltet der Zahlungsvorgang eine Währungsumrechnung (Art. 1 Abs. 2 UAbs. 2)? -/
  beinhaltetWaehrungsumrechnung : Bool
deriving DecidableEq, Repr

/-- Art. 16: Ist die Verordnung (EU) 2021/1230 am Prüfdatum bereits in Kraft? -/
def cbpr2ZeitlichInKraftArt16 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagInkrafttretenCbpr2Art16

/-- Art. 1 Abs. 2 UAbs. 1 und Abs. 3: Ist der **allgemeine Anwendungsbereich** der CBPR2-VO
    (insbesondere für Art. 3 Entgeltgleichheit und Art. 6–7) eröffnet?
    Voraussetzungen: in Kraft (`≥ 20210819`), ZDL i. S. d. Art. 2 Nr. 5, keine Art.-1-Abs.-3-
    Eigen- oder Interbankenzahlung, grenzüberschreitende elektronisch verarbeitete EU-Zahlung sowie
    Euro oder wirksam notifizierte Art.-13-Opt-in-Währung. -/
def allgemeinerGeltungsbereichArt1Abs2UAbs1 (a : GeltungsAnfrageArt1) : Bool :=
  cbpr2ZeitlichInKraftArt16 a.datum &&
  istZahlungsdienstleisterArt2Nr5 a.zdlKategorie &&
  a.rechnungsVerhaeltnis == .fuerZahlungsdienstnutzer &&
  bestimmeZahlungsBezugArt2 a.verarbeitungsArt a.zdlZahlerStaat a.zdlEmpfaengerStaat ==
    .grenzueberschreitend &&
  a.waehrung.imAllgemeinenGeltungsbereichArt1Abs2

/-- Art. 1 Abs. 2 UAbs. 2 und Abs. 3: Ist der **erweiterte Anwendungsbereich der Art. 4 und 5**
    (Währungsumrechnungstransparenz) eröffnet?
    Gilt **ungeachtet** des UAbs. 1 sowohl für **inländische als auch grenzüberschreitende**
    elektronisch verarbeitete Zahlungen in Euro oder **jeder** Nicht-Euro-Landeswährung eines
    Mitgliedstaats (auch ohne Art.-13-Opt-in!), sofern eine Währungsumrechnung enthalten ist —
    jedoch **nicht** für Drittstaatswährungen (USD, GBP, CHF) und nicht bei Art.-1-Abs.-3-
    Eigen- oder Interbankenzahlungen!
    Hinweis: Für unabhängige DCC-Drittparteien (Art. 59 Abs. 2 PSD2) greift Art. 4 auch ohne
    ZDL-Status nach Art. 2 Nr. 5 (`istDccDrittparteiArt59Abs2 = true`). -/
def transparenzGeltungsbereichArt4Und5 (a : GeltungsAnfrageArt1)
    (istDccDrittparteiArt59Abs2 : Bool := false) : Bool :=
  let bezug := bestimmeZahlungsBezugArt2 a.verarbeitungsArt a.zdlZahlerStaat a.zdlEmpfaengerStaat
  let akteurOk := istZahlungsdienstleisterArt2Nr5 a.zdlKategorie || istDccDrittparteiArt59Abs2
  cbpr2ZeitlichInKraftArt16 a.datum &&
  akteurOk &&
  a.rechnungsVerhaeltnis == .fuerZahlungsdienstnutzer &&
  (bezug == .grenzueberschreitend || bezug == .inlaendisch) &&
  a.waehrung.istEuWaehrung &&
  a.beinhaltetWaehrungsumrechnung

/-! ## Entgeltgleichheitsgrundsatz (Art. 3 Abs. 1–5) -/

/-- Art des Entgelts nach Art. 2 Nr. 9, ErwG 4 und Art. 3 Abs. 4. -/
inductive EntgeltArtArt2Nr9 where
  /-- Direkt mit dem Zahlungsvorgang verbundenes Entgelt. -/
  | direktesTransaktionsentgelt
  /-- Indirekt mit dem Zahlungsvorgang verbundenes Entgelt (z. B. Dauerauftragseinrichtung oder
      Kartennutzung nach ErwG 4 — voll von Art. 3 erfasst!). -/
  | indirektesEntgeltErwG4
  /-- Entgelt für die Währungsumrechnung (nach Art. 3 Abs. 4 ausdrücklich von Art. 3 Abs. 1–2
      *ausgenommen*!). -/
  | waehrungsumrechnungsentgelt
deriving DecidableEq, Repr

/-- Auslegungslesart zur Reichweite des Gleichheitsgebots in Art. 3 Abs. 1–2 („die gleichen
    Entgelte“ / EN „shall be the same as“ / FR „sont identiques“). -/
inductive LesartEntgeltgleichheitArt3 where
  /-- Strenge Wortlautlesart: grenzüberschreitendes Entgelt und entsprechendes Inlandsentgelt
      müssen exakt übereinstimmen (`entgeltGrenz = entgeltInland`); begründet systematisch die
      Notwendigkeit der Ausnahme des Art. 3 Abs. 5 bei niedrigerem SEPA-Art.-5b-Entgelt. -/
  | wortlautStrikteGleichheit
  /-- Teleologische Obergrenzen-Lesart (ErwG 2): verboten sind nur *höhere* Entgelte für die
      grenzüberschreitende Zahlung (`entgeltGrenz > entgeltInland`), nicht günstigere Konditionen. -/
  | teleologischHoechstgrenze
deriving DecidableEq, Repr

/-- Vollständige Eingaben zur Prüfung des Entgeltgleichheitsgebots nach Art. 3 Abs. 1–5. -/
structure EntgeltGleichheitsAnfrageArt3 where
  /-- Anwendungsbereich nach Art. 1 Abs. 2–3. -/
  geltung : GeltungsAnfrageArt1
  /-- Art des erhobenen Entgelts (Art. 2 Nr. 9, Art. 3 Abs. 4). -/
  entgeltArt : EntgeltArtArt2Nr9
  /-- Erhobenes Entgelt für die grenzüberschreitende Zahlung (in Cent). -/
  entgeltGrenzueberschreitendCent : Cent
  /-- Erhobenes Entgelt für die entsprechende Inlandszahlung in gleicher Höhe in der
      Landeswährung des ZDL-Mitgliedstaats (Abs. 1) bzw. in derselben Opt-in-Währung (Abs. 2). -/
  entgeltEntsprechendeInlandszahlungCent : Cent
  /-- Art. 3 Abs. 3 & ErwG 5: Steht fest, dass die herangezogene Inlandszahlung tatsächlich die
      „entsprechende Inlandszahlung“ (gleiche/sehr ähnliche Merkmale) ist? `none` → `.offen`. -/
  entsprechendeInlandszahlungBestimmt : Option Bool
  /-- Art. 3 Abs. 5 UAbs. 1: Ist der Zahlungsdienstleister in einem Mitgliedstaat ansässig, dessen
      Währung *nicht* der Euro ist? -/
  zdlInNichtEuroMitgliedstaat : Bool
  /-- Art. 3 Abs. 5 UAbs. 2: Handelt es sich um eine grenzüberschreitende Echtzeitüberweisung in
      Euro i. S. d. Art. 2 Nr. 1a VO (EU) Nr. 260/2012? -/
  istGrenzueberschreitendeEuroEchtzeitueberweisung : Bool
  /-- Art. 3 Abs. 5 UAbs. 1: Müsste der ZDL nach Art. 5b Abs. 1 VO (EU) Nr. 260/2012 für diese
      Echtzeitüberweisung ein *niedrigeres* Entgelt erheben als bei Anwendung von Art. 3 Abs. 1
      CBPR2? (`none` → `.offen`, z. B. bei ungeklärter Vergleichbarkeit der Standardüberweisung). -/
  art5bSepaZwingtZuNiedrigeremEntgelt : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 5 (eingefügt durch Art. 2 Nr. 1 VO (EU) 2024/886 ab `20240408`): Suspendiert Abs. 5
    die Anwendung des Art. 3 Abs. 1 zugunsten des niedrigeren SEPA-Art.-5b-Entgelts?
    Gilt ausschließlich für Euro-Zahlungen (Abs. 1, nicht Abs. 2 Opt-in-Währungen!), für ZDL in
    Nicht-Euro-Mitgliedstaaten, ab Inkrafttreten der VO (EU) 2024/886 (`20240408`). -/
def art3Abs5AusnahmeGreift (a : EntgeltGleichheitsAnfrageArt3) : Ergebnis :=
  if a.geltung.datum < stichtagAenderungVo2024_886 then
    .nein
  else if a.geltung.waehrung != .euro || !a.zdlInNichtEuroMitgliedstaat ||
      !a.istGrenzueberschreitendeEuroEchtzeitueberweisung then
    .nein
  else
    vonOption a.art5bSepaZwingtZuNiedrigeremEntgelt

/-- Art. 3 Abs. 1–5: Verstößt das erhobene Entgelt gegen den Entgeltgleichheitsgrundsatz?
    * Außerhalb Art. 1 Abs. 2 UAbs. 1 → `.nein`.
    * Währungsumrechnungsentgelt (Art. 3 Abs. 4) → `.nein`.
    * Suspendierung durch Art. 3 Abs. 5 (`art3Abs5AusnahmeGreift = .ja`) → `.nein` (Abs. 1 findet
      keine Anwendung!).
    * **Vorrangige Klärung des Vergleichsmaßstabs (Art. 3 Abs. 3, ErwG 5):** Bevor aus den
      Entgeltbeträgen auf Konformität (`.nein`) oder Verstoß (`.ja`) geschlossen wird, muss
      feststehen, dass die herangezogene Inlandszahlung tatsächlich die *entsprechende
      Inlandszahlung* ist (`entsprechendeInlandszahlungBestimmt = some true`). Scheidet der
      vorgelegte Inlandsfall als ungeeigneter Vergleich aus (`some false`) oder ist die Zuordnung
      ungeklärt (`none`), bleibt das Entgelt der tatsächlich *entsprechenden* Inlandszahlung offen
      → ehrlich `.offen` (sowohl bei abweichenden als auch bei numerisch gleichen Entgelten!).
    * Bei geklärter entsprechender Inlandszahlung (`some true`):
      - Identische Entgelte (`entgeltGrenz = entgeltInland`) bzw. unter `.teleologischHoechstgrenze`
        `entgeltGrenz ≤ entgeltInland` → `.nein`.
      - Abweichendes Entgelt → `ergebnisNicht (art3Abs5AusnahmeGreift a)` (`.ja` wenn Abs. 5 nicht
        greift, `.offen` wenn Abs. 5 ungeklärt ist). -/
def entgeltGleichheitVerstossArt3 (l : LesartEntgeltgleichheitArt3)
    (a : EntgeltGleichheitsAnfrageArt3) : Ergebnis :=
  if !allgemeinerGeltungsbereichArt1Abs2UAbs1 a.geltung then
    .nein
  else if a.entgeltArt == .waehrungsumrechnungsentgelt then
    .nein
  else
    let abs5 := art3Abs5AusnahmeGreift a
    if abs5 == .ja then
      .nein
    else
      match a.entsprechendeInlandszahlungBestimmt with
      | some true =>
        let entgeltAbweichend : Bool :=
          match l with
          | .wortlautStrikteGleichheit =>
            a.entgeltGrenzueberschreitendCent != a.entgeltEntsprechendeInlandszahlungCent
          | .teleologischHoechstgrenze =>
            a.entgeltGrenzueberschreitendCent > a.entgeltEntsprechendeInlandszahlungCent
        if !entgeltAbweichend then
          .nein
        else
          ergebnisNicht abs5
      | some false | none =>
        .offen

/-! ## Aufhebung der VO (EG) Nr. 924/2009 & Entsprechungstabelle (Art. 15, Anhang I–II) -/

/-- Zentrale Artikel der aufgehobenen VO (EG) Nr. 924/2009 gemäß Entsprechungstabelle in
    Anhang II der VO (EU) 2021/1230. -/
inductive Cbpr924Artikel where
  | art1_1bis3
  | art1_4_weggefallen
  | art2
  | art3_1
  | art3_1a
  | art3_2
  | art3_4
  | art3a
  | art3b
  | art4_1
  | art4_3
  | art4_4
  | art5
  | art6_weggefallen
  | art7_weggefallen
  | art9_1
  | art9_2
  | art9_4
  | art10_1_uabs1
  | art10_2
  | art11
  | art12
  | art13
  | art14_1
  | art15
  | art16
  | art17
deriving DecidableEq, Repr

/-- Entsprechungstabelle nach **Anhang II** der VO (EU) 2021/1230 (`none` für ersatzlos
    weggefallene Übergangs- und Altbestimmungen wie Art. 1 Abs. 4, Art. 6, Art. 7 VO 924/2009). -/
def entsprechungAnhangII : Cbpr924Artikel → Option String
  | .art1_1bis3 => some "Art. 1 Abs. 1–3 VO (EU) 2021/1230"
  | .art1_4_weggefallen => none
  | .art2 => some "Art. 2 VO (EU) 2021/1230"
  | .art3_1 => some "Art. 3 Abs. 1 VO (EU) 2021/1230"
  | .art3_1a => some "Art. 3 Abs. 2 VO (EU) 2021/1230"
  | .art3_2 => some "Art. 3 Abs. 3 VO (EU) 2021/1230"
  | .art3_4 => some "Art. 3 Abs. 4 VO (EU) 2021/1230"
  | .art3a => some "Art. 4 VO (EU) 2021/1230"
  | .art3b => some "Art. 5 VO (EU) 2021/1230"
  | .art4_1 => some "Art. 6 Abs. 1 VO (EU) 2021/1230"
  | .art4_3 => some "Art. 6 Abs. 2 VO (EU) 2021/1230"
  | .art4_4 => some "Art. 6 Abs. 3 VO (EU) 2021/1230"
  | .art5 => some "Art. 7 VO (EU) 2021/1230"
  | .art6_weggefallen => none
  | .art7_weggefallen => none
  | .art9_1 => some "Art. 8 Abs. 1 VO (EU) 2021/1230"
  | .art9_2 => some "Art. 8 Abs. 2 VO (EU) 2021/1230"
  | .art9_4 => some "Art. 8 Abs. 3 VO (EU) 2021/1230"
  | .art10_1_uabs1 => some "Art. 9 Abs. 1 VO (EU) 2021/1230"
  | .art10_2 => some "Art. 9 Abs. 2 VO (EU) 2021/1230"
  | .art11 => some "Art. 10 VO (EU) 2021/1230"
  | .art12 => some "Art. 11 VO (EU) 2021/1230"
  | .art13 => some "Art. 12 VO (EU) 2021/1230"
  | .art14_1 => some "Art. 13 VO (EU) 2021/1230"
  | .art15 => some "Art. 14 VO (EU) 2021/1230"
  | .art16 => some "Art. 15 VO (EU) 2021/1230"
  | .art17 => some "Art. 16 VO (EU) 2021/1230"

/-- Art. 15 UAbs. 2 i. V. m. Art. 16 und Anhang II: Stichtagsabhängige Zielnorm einer statischen
    Bezugnahme auf die VO (EG) Nr. 924/2009 (z. B. in Anhang I Nr. (30) RL (EU) 2020/1828!).
    Ab dem **19. August 2021** (`20210819`) greift die gesetzliche Verweisumleitung auf die
    VO (EU) 2021/1230. -/
def zielnormVerweisAufVo924Art15 (a : Cbpr924Artikel) (datum : DatumZahl) : Option String :=
  if datum < stichtagInkrafttretenCbpr2Art16 then
    some "VO (EG) Nr. 924/2009 (vor Aufhebung)"
  else
    entsprechungAnhangII a

/-! ## Beweise, beidseitige Grenz- und Stichtagssätze -/

/-- Beidseitige Stichtags- und Fristgrenzen:
    * Art. 16 Inkrafttreten (`20210818` vs. `20210819`),
    * Art. 13 Opt-in-Wartefrist (`13` vs. `14` Tage nach Amtsblatt-Veröffentlichung),
    * Art. 2 Nr. 12 Kleinstunternehmensschwellen (`9` vs. `10` Beschäftigte; `2_000_000` vs.
      `2_000_001` EUR Umsatz/Bilanzsumme). -/
theorem art13_art16_art2_beidseitige_grenzen :
    cbpr2ZeitlichInKraftArt16 20210818 = false ∧
    cbpr2ZeitlichInKraftArt16 20210819 = true ∧
    optInWirksamArt13 true 13 = false ∧
    optInWirksamArt13 true 14 = true ∧
    optInWirksamArt13 false 14 = false ∧
    istKleinstunternehmenArt2Nr12 ⟨9, 2_000_000, 5_000_000⟩ = true ∧
    istKleinstunternehmenArt2Nr12 ⟨10, 2_000_000, 2_000_000⟩ = false ∧
    istKleinstunternehmenArt2Nr12 ⟨9, 2_000_001, 2_000_000⟩ = true ∧
    istKleinstunternehmenArt2Nr12 ⟨9, 2_000_001, 2_000_001⟩ = false := by
  decide

/-- Allgemeine beidseitige Kante der 14-Tage-Wartefrist nach Art. 13 UAbs. 2. -/
theorem art13_wartefrist_allgemein (tage : Nat) :
    (tage < 14 → optInWirksamArt13 true tage = false) ∧
    (tage ≥ 14 → optInWirksamArt13 true tage = true) := by
  constructor <;> intro h <;> simp [optInWirksamArt13, optInWartefristTageArt13] <;> omega

/-- Beweist die genaue Trennung zwischen **Art. 1 Abs. 2 UAbs. 1** (allgemeiner Geltungsbereich /
    Art. 3), **Art. 1 Abs. 2 UAbs. 2** (Transparenz Art. 4–5) und **Art. 1 Abs. 3**
    (Korrespondenzbanken- und Eigenrechnungsausnahme) sowie der Scheck- und Drittwährungsausnahme. -/
theorem art1_geltungsbereich_trennrichtungen :
    let basis : GeltungsAnfrageArt1 :=
      { datum := 20260101
      , zdlKategorie := .psd2Art1Abs1Kategorie
      , zdlZahlerStaat := .mitgliedstaat .DE
      , zdlEmpfaengerStaat := .mitgliedstaat .FR
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .euro
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := false }
    -- 1. Grenzüberschreitende Euro-Zahlung: UAbs. 1 true, UAbs. 2 false (mangels Umrechnung):
    allgemeinerGeltungsbereichArt1Abs2UAbs1 basis = true ∧
    transparenzGeltungsbereichArt4Und5 basis = false ∧
    -- 2. Inländische PLN-Zahlung mit Umrechnung (ohne Opt-in): UAbs. 1 false, UAbs. 2 true!
    let inlandPlnUmrechnung : GeltungsAnfrageArt1 :=
      { basis with
        zdlEmpfaengerStaat := .mitgliedstaat .DE
        waehrung := .sonstigeEuLandeswaehrung .PL "PLN"
        beinhaltetWaehrungsumrechnung := true }
    allgemeinerGeltungsbereichArt1Abs2UAbs1 inlandPlnUmrechnung = false ∧
    transparenzGeltungsbereichArt4Und5 inlandPlnUmrechnung = true ∧
    -- 3. Opt-in-Währungen Schweden (SEK) und Rumänien (RON): Tag 13 noch nicht in UAbs. 1, Tag 14 erfasst!
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with waehrung := .optInEuLandeswaehrung .SE "SEK" true 13 } = false ∧
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with waehrung := .optInEuLandeswaehrung .SE "SEK" true 14 } = true ∧
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with waehrung := .optInEuLandeswaehrung .RO "RON" true 13 } = false ∧
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with waehrung := .optInEuLandeswaehrung .RO "RON" true 14 } = true ∧
    -- 3b. Tatsächliche Nicht-Opt-in-EU-Währung CZK (grenzüberschreitend): UAbs. 1 false, UAbs. 2 mit Umrechnung true:
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with waehrung := .sonstigeEuLandeswaehrung .CZ "CZK" } = false ∧
    transparenzGeltungsbereichArt4Und5
      { basis with waehrung := .sonstigeEuLandeswaehrung .CZ "CZK", beinhaltetWaehrungsumrechnung := true } = true ∧
    -- 4. Drittstaatswährung USD mit Umrechnung: WEDER UAbs. 1 NOCH Art. 4–5 (UAbs. 2)!
    let usdMitUmrechnung : GeltungsAnfrageArt1 :=
      { basis with waehrung := .drittstaatsWaehrung "USD", beinhaltetWaehrungsumrechnung := true }
    allgemeinerGeltungsbereichArt1Abs2UAbs1 usdMitUmrechnung = false ∧
    transparenzGeltungsbereichArt4Und5 usdMitUmrechnung = false ∧
    -- 5. Korrespondenzbank- oder Eigenrechnungszahlung (Art. 1 Abs. 3): vollständig ausgenommen!
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with rechnungsVerhaeltnis := .zdlEigenOderFremdZdlRechnung } = false ∧
    transparenzGeltungsbereichArt4Und5
      { inlandPlnUmrechnung with rechnungsVerhaeltnis := .zdlEigenOderFremdZdlRechnung } = false ∧
    -- 6. Scheck / Papier (Art. 2 Nr. 1–2, ErwG 3) & CRD-Art.-2-Abs.-5-Ausnahme (Art. 2 Nr. 5):
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with verarbeitungsArt := .scheckOderReinPapiergestuetzt } = false ∧
    allgemeinerGeltungsbereichArt1Abs2UAbs1
      { basis with zdlKategorie := .crdArt2Abs5MitPsd2Ausnahme } = false ∧
    -- 7. Unabhängige DCC-Drittpartei (Art. 59 Abs. 2 PSD2): Art. 4–5 auch ohne ZDL-Status!
    transparenzGeltungsbereichArt4Und5
      { inlandPlnUmrechnung with zdlKategorie := .keinZdl } false = false ∧
    transparenzGeltungsbereichArt4Und5
      { inlandPlnUmrechnung with zdlKategorie := .keinZdl } true = true := by
  decide

/-- Allgemeine beidseitige Cent-Grenze des Entgeltgleichheitsgebots nach Art. 3 Abs. 1 (für alle
    `n : Nat` unter beiden Lesarten): `n` Cent (gleich) verstößt nicht, `n + 1` Cent (höher)
    verstößt unter beiden Lesarten. -/
theorem art3_abs1_beidseitige_cent_grenze (l : LesartEntgeltgleichheitArt3) (n : Nat) :
    let basisGeltung : GeltungsAnfrageArt1 :=
      { datum := 20260101
      , zdlKategorie := .psd2Art1Abs1Kategorie
      , zdlZahlerStaat := .mitgliedstaat .PL
      , zdlEmpfaengerStaat := .mitgliedstaat .DE
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .euro
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := false }
    entgeltGleichheitVerstossArt3 l
      { geltung := basisGeltung
      , entgeltArt := .direktesTransaktionsentgelt
      , entgeltGrenzueberschreitendCent := n
      , entgeltEntsprechendeInlandszahlungCent := n
      , entsprechendeInlandszahlungBestimmt := some true
      , zdlInNichtEuroMitgliedstaat := true
      , istGrenzueberschreitendeEuroEchtzeitueberweisung := false
      , art5bSepaZwingtZuNiedrigeremEntgelt := some false } = .nein ∧
    entgeltGleichheitVerstossArt3 l
      { geltung := basisGeltung
      , entgeltArt := .direktesTransaktionsentgelt
      , entgeltGrenzueberschreitendCent := n + 1
      , entgeltEntsprechendeInlandszahlungCent := n
      , entsprechendeInlandszahlungBestimmt := some true
      , zdlInNichtEuroMitgliedstaat := true
      , istGrenzueberschreitendeEuroEchtzeitueberweisung := false
      , art5bSepaZwingtZuNiedrigeremEntgelt := some false } = .ja := by
  cases l <;>
    simp [entgeltGleichheitVerstossArt3, allgemeinerGeltungsbereichArt1Abs2UAbs1,
      cbpr2ZeitlichInKraftArt16, stichtagInkrafttretenCbpr2Art16, istZahlungsdienstleisterArt2Nr5,
      bestimmeZahlungsBezugArt2, Waehrung.imAllgemeinenGeltungsbereichArt1Abs2,
      art3Abs5AusnahmeGreift, stichtagAenderungVo2024_886, ergebnisNicht]

/-- Beweist:
    1. **Lesartendivergenz bei günstigerer grenzüberschreitender Euro-Zahlung** (`50` Cent vs.
       `200` Cent Inland) vor dem `20240408` (oder außerhalb von Art. 3 Abs. 5):
       `.wortlautStrikteGleichheit` meldet `.ja`, `.teleologischHoechstgrenze` meldet `.nein`.
    2. **Stichtagskante des Art. 3 Abs. 5 (`20240407` vs. `20240408`):** Ab dem 8. 4. 2024
       suspendiert Art. 3 Abs. 5 die strenge Gleichheitsregel des Art. 3 Abs. 1, wenn Art. 5b
       Abs. 1 SEPA-VO den Nicht-Euro-MS-ZDL zu dem niedrigeren Entgelt (`50` Cent) zwingt.
    3. **Art. 3 Abs. 4 (Währungsumrechnungsentgelt):** Auch bei `500` vs. `0` Cent kein Art.-3-Verstoß!
    4. **Art. 3 Abs. 3 (unbestimmter Vergleichsmaßstab):** Bei `entsprechendeInlandszahlungBestimmt
       = none` bleibt das Ergebnis ehrlich `.offen`. -/
theorem art3_lesarten_abs4_abs5_und_offen :
    let geltungVor2024 : GeltungsAnfrageArt1 :=
      { datum := 20240407
      , zdlKategorie := .psd2Art1Abs1Kategorie
      , zdlZahlerStaat := .mitgliedstaat .PL
      , zdlEmpfaengerStaat := .mitgliedstaat .DE
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .euro
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := false }
    let anfrageVor2024 : EntgeltGleichheitsAnfrageArt3 :=
      { geltung := geltungVor2024
      , entgeltArt := .direktesTransaktionsentgelt
      , entgeltGrenzueberschreitendCent := 50
      , entgeltEntsprechendeInlandszahlungCent := 200
      , entsprechendeInlandszahlungBestimmt := some true
      , zdlInNichtEuroMitgliedstaat := true
      , istGrenzueberschreitendeEuroEchtzeitueberweisung := true
      , art5bSepaZwingtZuNiedrigeremEntgelt := some true }
    let anfrageAb2024 : EntgeltGleichheitsAnfrageArt3 :=
      { anfrageVor2024 with geltung := { geltungVor2024 with datum := 20240408 } }
    -- 1. Vor 20240408: Art. 3 Abs. 5 noch nicht in Kraft -> Lesarten divergieren bei 50 vs. 200 Cent!
    art3Abs5AusnahmeGreift anfrageVor2024 = .nein ∧
    entgeltGleichheitVerstossArt3 .wortlautStrikteGleichheit anfrageVor2024 = .ja ∧
    entgeltGleichheitVerstossArt3 .teleologischHoechstgrenze anfrageVor2024 = .nein ∧
    -- 2. Ab 20240408: Art. 3 Abs. 5 suspendiert Art. 3 Abs. 1 auch unter strenger Wortlautlesart!
    art3Abs5AusnahmeGreift anfrageAb2024 = .ja ∧
    entgeltGleichheitVerstossArt3 .wortlautStrikteGleichheit anfrageAb2024 = .nein ∧
    -- 3. Art. 3 Abs. 4: Währungsumrechnungsentgelte sind von Art. 3 Abs. 1–2 ausgenommen:
    entgeltGleichheitVerstossArt3 .wortlautStrikteGleichheit
      { anfrageAb2024 with
        entgeltArt := .waehrungsumrechnungsentgelt
        entgeltGrenzueberschreitendCent := 500
        entgeltEntsprechendeInlandszahlungCent := 0 } = .nein ∧
    -- 4. Art. 3 Abs. 3: ungeklärte (`none`) ODER widerlegte (`some false`) „entsprechende
    --    Inlandszahlung“ -> ehrlich `.offen` sowohl bei abweichenden (`300` vs. `100`) als auch
    --    bei numerisch gleichen Entgelten (`100` vs. `100`) unter beiden Lesarten!
    entgeltGleichheitVerstossArt3 .teleologischHoechstgrenze
      { anfrageAb2024 with
        entgeltGrenzueberschreitendCent := 300
        entgeltEntsprechendeInlandszahlungCent := 100
        entsprechendeInlandszahlungBestimmt := none
        art5bSepaZwingtZuNiedrigeremEntgelt := some false } = .offen ∧
    entgeltGleichheitVerstossArt3 .teleologischHoechstgrenze
      { anfrageAb2024 with
        entgeltGrenzueberschreitendCent := 300
        entgeltEntsprechendeInlandszahlungCent := 100
        entsprechendeInlandszahlungBestimmt := some false
        art5bSepaZwingtZuNiedrigeremEntgelt := some false } = .offen ∧
    entgeltGleichheitVerstossArt3 .wortlautStrikteGleichheit
      { anfrageAb2024 with
        entgeltGrenzueberschreitendCent := 100
        entgeltEntsprechendeInlandszahlungCent := 100
        entsprechendeInlandszahlungBestimmt := some false
        art5bSepaZwingtZuNiedrigeremEntgelt := some false } = .offen ∧
    entgeltGleichheitVerstossArt3 .teleologischHoechstgrenze
      { anfrageAb2024 with
        entgeltGrenzueberschreitendCent := 100
        entgeltEntsprechendeInlandszahlungCent := 100
        entsprechendeInlandszahlungBestimmt := none
        art5bSepaZwingtZuNiedrigeremEntgelt := some false } = .offen := by
  decide

/-- Art. 15 UAbs. 2 & Anhang II: Beidseitige Stichtagskante (`20210818` vs. `20210819`) der
    gesetzlichen Verweisumleitung für sämtliche fortgeltenden Artikel der aufgehobenen
    VO (EG) Nr. 924/2009 (insb. Art. 3a → Art. 4, Art. 3b → Art. 5, Art. 14 Abs. 1 → Art. 13). -/
theorem art15_verweisumleitung_stichtagskante (a : Cbpr924Artikel) :
    zielnormVerweisAufVo924Art15 a 20210818 = some "VO (EG) Nr. 924/2009 (vor Aufhebung)" ∧
    zielnormVerweisAufVo924Art15 a 20210819 = entsprechungAnhangII a := by
  cases a <;> decide

end EuLawLean.CBPR2
