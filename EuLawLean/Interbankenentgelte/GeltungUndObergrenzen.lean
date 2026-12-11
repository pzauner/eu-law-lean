import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Interbankenentgelte-Verordnung (IFReg): Anwendungsbereich, Begriffe, Obergrenzen, Umgehungsverbot und Universalkarten (Art. 1–5 und Art. 16 VO (EU) 2015/751)

Rechtsakt: Verordnung (EU) 2015/751 des Europäischen Parlaments und des Rates vom 29. April 2015
über Interbankenentgelte für kartengebundene Zahlungsvorgänge (ABl. L 123 vom 19. 5. 2015, S. 1;
CELEX `32015R0751`). Die Amtsblatt-Erstfassung `32015R0751` ist die einzige und bis 2026
unverändert geltende deutsche Fassung: die Konsolidierung `02015R0751-20150519` existiert bei
CELLAR ausschließlich auf Französisch und Italienisch (Berichtigungen `32015R0751R(01)` FR,
`32015R0751R(02)` IT, `32015R0751R(03)` CS; keine deutschsprachige Berichtigung und keine
Änderungsverordnung).

Sprachfassungs-, Rechtsprechungs- und Textbefunde (DE vs. EN `32015R0751` und FR `02015R0751-20150519`):
* **Art. 3 Abs. 2 Buchst. a (DE-Sprachabweichung — Auslassung des zweiten „können“):** Die deutsche
  Fassung formuliert „eine Obergrenze ... festlegen, die unter dem in Absatz 1 festgelegten Wert
  liegt, und einen festen Höchstbetrag ... vorschreiben“, was syntaktisch kumulativ klingt,
  während der Artikeltext in EN („and **may** impose a fixed maximum fee amount“) und FR
  („et **peuvent** imposer un montant maximal fixe“) die zusätzliche Festbetragsgrenze als
  optionales Instrument ausweist (modelliert über `LesartArt3Abs2a`). ErwG 22 Satz 4 ist hingegen
  in DE, EN und FR gleichermaßen parallel gebaut („… festzulegen, und … festzulegen“) und trägt
  die Optionalität nicht eigenständig — diese folgt erst aus dem Artikeltext in EN und FR.
* **Art. 3 Abs. 2 Buchst. b Satz 2 („kombiniert“):** Ob die Kombination eines festen Betrags
  (`≤ 0,05 EUR`) mit einem Höchstprozentsatz (`≤ 0,2 %`, bei jährlicher Gesamtsumme `≤ 0,2 %`)
  **alternativ** (`≤ 0,05 EUR` oder `≤ bp`) oder — entsprechend ErwG 22 Satz 3 („Pauschalbetrag in
  Kombination mit einem Prozentsatz anzuwenden“) — **additiv** (`≤ 0,05 EUR + bp`) wirkt, ist
  vom EuGH ungeklärt (modelliert über `LesartArt3Abs2bKombination`).
* **Art. 1 Abs. 5 & Art. 2 Nr. 18 — EuGH, Urteil vom 7. 2. 2018, Rs. C-304/16 (*American Express*,
  CELEX `62016CJ0304`, Tenor 1–2):** Ein Drei-Parteien-Kartenzahlverfahren, das mit einem
  Co-Branding-Partner oder mittels eines Vertreters kartengebundene Zahlungsinstrumente ausgibt,
  gilt auch dann als Vier-Parteien-Kartenzahlverfahren, wenn der Co-Branding-Partner oder Vertreter
  selbst **kein Emittent** im Sinne des Art. 2 Nr. 2 ist (Gültigkeit bestätigt).
* **Art. 4 und 5 i. V. m. Art. 2 Nr. 10 und 11 — EuGH, Urteil vom 16. 4. 2026, Rs. C-549/23
  (*American Express Europe u. a. / ACM*, CELEX `62023CJ0549`, Tenor 1–5):**
  1. Eine Vergütung eines Drei-Parteien-Kartenzahlverfahrens an einen **Co-Branding-Partner, der
     kein Emittent nach Art. 2 Nr. 2 ist**, **kann** als Interbankenentgelt / Nettovergütung im
     Sinne der Art. 4 und 5 i. V. m. Art. 2 Nr. 10 und 11 betrachtet werden (Tenor 1–2), sofern
     sie den gleichen Zweck oder die gleiche Wirkung wie ein Interbankenentgelt hat, insbesondere
     als **Anreiz für den Verbraucher**, die Karte des Systems zu nutzen (Tenor 3).
  2. Ein vom Co-Branding-Partner gezahltes **Händlerentgelt** darf bei der Berechnung der
     Nettovergütung **nicht** abgezogen werden (Tenor 4; kontrastiert über
     `LesartArt2Nr11Haendlerentgelt`).
  3. Hingegen dürfen neben monetären Vergütungen auch **nicht-monetäre Leistungen** des
     Co-Branding-Partners nach ihrem **tatsächlichen wirtschaftlichen Wert** abgezogen werden
     (Tenor 5).
* **Veraltete Verweise (`V | W1`):** Art. 2 Nr. 24 verweist noch auf die aufgehobene PSD1
  (`RL 2007/64/EG`, umgeleitet über **Art. 114 UAbs. 2** RL (EU) 2015/2366); ErwG 3 verweist auf
  VO (EG) Nr. 924/2009 (kodifiziert in VO (EU) 2021/1230, Art. 14 UAbs. 2 — externer Beleg, da
  VO (EU) 2021/1230 derzeit nicht in `sources/manifest.json` eingebunden ist).

Lesarten:
* `LesartDreiParteienGleichstellung`: Kontrastiert die verbindliche Auslegung des EuGH in Rs.
  C-304/16 (`eughC304_16Verbindlich`: Co-Branding-Partner/Vertreter muss kein Emittent sein) mit
  der von American Express vertretenen historischen Gegenlesart (`historischNurBeiEmittent`).
* `LesartArt3Abs2a`: Kontrastiert die EN/FR-Lesart des Artikeltexts Art. 3 Abs. 2 Buchst. a
  (`enFrFestbetragOptional`: niedrigerer Prozentsatz auch ohne festen Höchstbetrag zulässig) mit
  einer streng kumulativen Lesart des deutschen Wortlauts (`deWortlautFestbetragErforderlich`).
* `LesartArt3Abs2bKombination`: Kontrastiert die alternative Lesart (`alternativOder`) mit der
  additiven Lesart nach ErwG 22 Satz 3 (`additivPlus`: Festbetrag zuzüglich Prozentsatz) für die
  Kombinationsoption des Art. 3 Abs. 2 Buchst. b Satz 2.
* `LesartArt5CoBrandingPartner`: Kontrastiert den engen Wortlaut von Art. 2 Nr. 11 und Art. 5
  (`wortlautArt5NurEmittent`: „die ein Emittent ... erhält“) mit der verbindlichen Auslegung des
  EuGH in Rs. C-549/23 vom 16. 4. 2026 (`eughC549_23Verbindlich`: Einbeziehung von Vergütungen an
  nicht-emittierende Co-Branding-Partner eines Drei-Parteien-Systems).
* `LesartArt2Nr11Haendlerentgelt`: Kontrastiert das verbindliche Abzugsverbot für gezahlte
  Händlerentgelte nach EuGH C-549/23 Tenor 4 (`eughC549_23KeinAbzug`) mit der verworfenen
  Gegenlesart (`gegenlesartAbzugHaendlerentgelt`).

Modelliert:
* **Art. 1 Abs. 1–5 und Art. 2:** Räumlicher Two-Leg-Anwendungsbereich (sowohl ZDL des Zahlers als
  auch ZDL des Zahlungsempfängers in der Union niedergelassen — Drittlands-Einbein-Transaktionen
  ausgeschlossen), Abgrenzung inländischer vs. grenzüberschreitender Zahlungsvorgänge (Art. 2
  Nr. 8–9 einschl. Verkaufsstellen-Anknüpfung), Ausschluss begrenzter Instrumente (Art. 1 Abs. 2
  Buchst. a–c), Ausschluss von SEPA-Überweisungen und -Lastschriften (Art. 2 Nr. 20), Kapitel-II-Ausnahmen
  für Firmenkarten (Art. 1 Abs. 3 Buchst. a, Art. 2 Nr. 6), Bargeldabhebungen (Buchst. b) und echte
  Drei-Parteien-Systeme (Buchst. c), Gleichstellung erweiterter Drei-Parteien-Systeme mit der bis
  zum **9. Dezember 2018** (`20181209`) befristeten **3-%-Inlands-Marktanteilsausnahme** (Art. 1
  Abs. 5, Art. 2 Nr. 18) sowie Universalkarten einschl. der bis zum **9. Dezember 2016**
  (`20161209`) befristeten **30-%-Gleichstellungsoption** (Art. 16 Abs. 1–2).
* **Art. 3 und Art. 4 (Obergrenzen in exakter ganzzahliger Arithmetik):** Debitkarten `0,2 %`
  (`20 bp`, Art. 3 Abs. 1), dauerhafte nationale Inlandsoptionen nach Art. 3 Abs. 2 Buchst. a
  (niedrigerer Prozentsatz + optionaler Festbetrag) und Buchst. b (fester Betrag `≤ 0,05 EUR` =
  `50 ZehntelCent`, optional kombiniert mit `≤ 0,2 %` bei jährlicher Gesamtsumme `≤ 0,2 %`),
  befristete gewichtete Jahresdurchschnittsoption **bis zum 9. Dezember 2020** (`20201209`, Art. 3
  Abs. 3), jährlicher Berechnungs- und Melderhythmus (Art. 3 Abs. 4–5: Rechnungsjahr 1. 1.–31. 12.,
  Meldung vor 1. 3., Geltung ab 1. 4.) sowie Kreditkarten `0,3 %` (`30 bp`, Art. 4) mit nationaler
  Inlands-Absenkungsoption.
* **Art. 5 (Umgehungsverbot & Nettovergütung):** Vollständige Nettovergütungsrechnung unter
  Berücksichtigung von EuGH Rs. C-549/23 (Abzug monetärer und nicht-monetärer Gegenleistungen,
  Nichtabzugsfähigkeit gezahlter Händlerentgelte, Einbeziehung von Co-Branding-Partnern).

Nicht modelliert:
* Wechselkursanpassung des Gegenwerts von `0,05 EUR` alle fünf Jahre oder bei erheblichen
  Wechselkursänderungen in Nicht-Euro-Mitgliedstaaten (Art. 3 Abs. 2 Buchst. b Satz 1): der
  nationale Schwellenwert wird in Euro-Zehntelcent oder über explizite `Option Bool` abgebildet.
* Wettbewerbsrechtliche Parallelprüfung nach Art. 101/102 AEUV (ErwG 14).
-/

namespace EuLawLean.Interbankenentgelte

open EuLawLean

/-- Verordnung (EU) 2015/751 (Interbankenentgelte-Verordnung / IFReg) in der unverändert geltenden
    Amtsblatt-Erstfassung vom 19. 5. 2015 (`32015R0751`). -/
def ifregVO : Rechtsakt where
  celex := "32015R0751"
  kurz := "IFReg"
  titel := "Verordnung (EU) 2015/751 über Interbankenentgelte für kartengebundene Zahlungsvorgänge"
  fassung := "Amtsblatt-Erstfassung ABl. L 123 vom 19. 5. 2015, S. 1 (einzige deutsche Fassung; keine Änderungen bis 2026)"

/-- Kalenderstichtag als `YYYYMMDD`-Zahl. -/
abbrev DatumZahl := Nat

/-- Zinssatz oder Entgeltquote in Basispunkten (`1 bp = 0,01 %`, `20 bp = 0,2 %`, `30 bp = 0,3 %`,
    `10_000 bp = 100 %`). -/
abbrev Basispunkte := Nat

/-- Geldbetrag in **Zehntel-Eurocent** (`10 ZehntelCent = 1 Eurocent = 0,01 EUR`,
    `50 ZehntelCent = 0,05 EUR`, `1_000 ZehntelCent = 1,00 EUR`).
    In Kombination mit exakter Kreuzmultiplikation (`entgelt * 10_000 ≤ bp * wert`) erlaubt dies
    vollständig exakte, rundungsfreie Ganzzahlarithmetik ohne Fließkommazahlen. -/
abbrev ZehntelCent := Nat

/-- Geldbetrag in ganzen Eurocent (`100 Eurocent = 1,00 EUR`). -/
abbrev Eurocent := Nat

/-- Ein Staat im Rahmen der IFReg: einer der 27 EU-Mitgliedstaaten oder ein Drittstaat. -/
inductive Staat where
  | mitgliedstaat (m : Mitgliedstaat)
  | drittstaat (code : String)
deriving DecidableEq, Repr

/-- Prüft, ob der Staat ein EU-Mitgliedstaat ist. -/
def Staat.istEU : Staat → Bool
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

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

/-- Umwandlung eines eindeutigen Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Ehrliche Umwandlung eines optional geklärten Sachverhaltsmerkmals (`none → .offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

/-! ## Wörtliche Zitate (`32015R0751`, Art. 1–5, Art. 16 und Erwägungsgründe) -/

def erwg22_kombi : Zitat := zitat "32015R0751" "ErwG 22"
  "Es sollte auch möglich sein, einen solchen Pauschalbetrag in Kombination mit einem Prozentsatz \
  anzuwenden, vorausgesetzt, die Summe dieser Interbankenentgelte übersteigt nicht den festgelegten \
  Prozentsatz des gesamten jährlichen Transaktionswerts auf Inlandsebene innerhalb eines jeden \
  Kartenzahlverfahrens."

def erwg22 : Zitat := zitat "32015R0751" "ErwG 22"
  "Darüber hinaus sollte es möglich sein, eine niedrigere Obergrenze für das prozentuale \
  Interbankenentgelt pro Transaktion festzulegen, und zur Beschränkung des Entgelts, das sich \
  aufgrund des anwendbaren Prozentsatzes pro Transaktion ergibt, einen festen Höchstbetrag für das \
  Entgelt festzulegen."

def erwg25 : Zitat := zitat "32015R0751" "ErwG 25"
  "Daher sollten die Mitgliedstaaten abweichend von dieser Regelung und während einer \
  Übergangsfrist von 18 Monaten nach Inkrafttreten dieser Verordnung einen Höchstanteil von \
  inländischen Zahlungstransaktionen mit „Universalkarten“ festlegen können, die als \
  Kreditkartentransaktionen gleichgestellt angesehen werden."

def erwg28 : Zitat := zitat "32015R0751" "ErwG 28"
  "Angesichts der Existenz impliziter Interbankenentgelte und im Interesse gleicher \
  Wettbewerbsbedingungen sollten Drei-Parteien-Kartenzahlverfahren, bei denen Zahlungsdienstleister \
  als Acquirer oder Emittenten auftreten, als Vier-Parteien-Kartenzahlverfahren gelten und \
  denselben Vorschriften unterliegen, während Transparenzmaßnahmen und sonstige Maßnahmen in Bezug \
  auf Geschäftsregeln für alle Anbieter gelten sollten."

def erwg31 : Zitat := zitat "32015R0751" "ErwG 31"
  "Um dies zu vermeiden, sollte die aus gezahlten oder erhaltenen Entgelten bestehende \
  „Nettovergütung“ einschließlich möglicher Zulassungsentgelte, die der Emittent von einem \
  Kartenzahlverfahren, Acquirer oder einer anderen zwischengeschalteten Stelle erhält oder an diese \
  zahlt, als Interbankenentgelt betrachtet werden."

def erwg31_drittstaaten : Zitat := zitat "32015R0751" "ErwG 31"
  "Gegebenenfalls und sofern dies durch weitere objektive Elemente bekräftigt wird, kann auch die \
  Ausgabe von Zahlungskarten in Drittstaaten bei der Bewertung einer etwaigen Umgehung dieser \
  Verordnung berücksichtigt werden."

def erwg38 : Zitat := zitat "32015R0751" "ErwG 38"
  "Daher ist es wichtig, eine Firmenkarte als ein Zahlungsinstrument zu definieren, das lediglich \
  für Geschäfts- oder Dienstausgaben genutzt wird, die direkt von dem Konto des Unternehmens oder \
  der öffentlichen Stelle abgebucht werden."

def art1_1 : Zitat := zitat "32015R0751" "Art. 1 Abs. 1"
  "In dieser Verordnung werden einheitliche technische und geschäftliche Anforderungen an innerhalb \
  der Union abgewickelte kartengebundene Zahlungsvorgänge festgelegt, bei denen sowohl der \
  Zahlungsdienstleister des Zahlers als auch der Zahlungsdienstleister des Zahlungsempfängers in \
  der Union niedergelassen sind."

def art1_2 : Zitat := zitat "32015R0751" "Art. 1 Abs. 2"
  "Diese Verordnung gilt nicht für Dienstleistungen, die auf bestimmten nur begrenzt verwendbaren \
  Zahlungsinstrumenten basieren, die eine der folgenden Bedingungen erfüllen: a) die Instrumente \
  gestatten ihrem Inhaber lediglich, im Rahmen einer direkten Geschäftsvereinbarung mit einem \
  professionellen Emittenten in den Geschäftsräumen des Emittenten oder innerhalb eines \
  beschränkten Netzes von Dienstleistern Waren und Dienstleistungen zu erwerben, b) die Instrumente \
  können nur zum Erwerb eines sehr begrenzten Waren- oder Dienstleistungsspektrums verwendet \
  werden, c) die Instrumente sind nur in einem Mitgliedstaat gültig, werden auf Ersuchen eines \
  Unternehmens oder einer öffentlichen Stelle bereitgestellt, unterliegen zu bestimmten sozialen \
  oder steuerlichen Zwecken den Vorschriften einer nationalen oder regionalen öffentlichen Stelle \
  und dienen dem Erwerb bestimmter Waren oder Dienstleistungen von Anbietern, die eine gewerbliche \
  Vereinbarung mit dem Emittenten geschlossen haben."

def art1_3 : Zitat := zitat "32015R0751" "Art. 1 Abs. 3"
  "Kapitel II gilt nicht für a) Firmenkartentransaktionen, b) Bargeldabhebungen an Geldautomaten \
  oder am Schalter eines Zahlungsdienstleisters und c) Transaktionen mit Zahlungskarten, die von \
  Drei-Parteien-Kartenzahlverfahren ausgegeben werden."

def art1_4 : Zitat := zitat "32015R0751" "Art. 1 Abs. 4"
  "Artikel 7 gilt nicht für Drei-Parteien-Kartenzahlverfahren."

def art1_5 : Zitat := zitat "32015R0751" "Art. 1 Abs. 5"
  "Vergibt ein Drei-Parteien-Kartenzahlverfahren Lizenzen zur Ausgabe von kartengebundenen \
  Zahlungsinstrumenten oder zur Annahme und Abrechnung von kartengebundenen Zahlungsvorgängen an \
  andere Zahlungsdienstleister oder gibt es gemeinsam mit einem Co-Branding-Partner oder mittels \
  eines Vertreters kartengebundene Zahlungsinstrumente heraus, so wird es als \
  Vier-Parteien-Kartenzahlverfahren betrachtet. In Bezug auf inländische Zahlungsvorgänge kann \
  solch ein Drei-Parteien-Kartenzahlverfahren jedoch bis zum 9. Dezember 2018 von den Pflichten \
  nach Kapitel II befreit werden, sofern die kartengebundenen Zahlungsvorgänge, die in einem \
  Mitgliedstaat im Rahmen eines solchen Drei-Parteien-Kartenzahlverfahrens vorgenommen werden, in \
  einem Jahr höchstens 3 % des Werts sämtlicher in diesem Mitgliedstaat durchgeführten \
  kartengebundenen Zahlungsvorgänge ausmachen."

def art2_nr4_5 : Zitat := zitat "32015R0751" "Art. 2 Nr. 4–5"
  "„Debitkartentransaktion“ einen kartengebundenen Zahlungsvorgang, einschließlich kartengebundener \
  Zahlungsvorgänge mit Guthabenkarten, der keine Kreditkartentransaktion ist; 5. \
  „Kreditkartentransaktion“ einen kartengebundenen Zahlungsvorgang, bei dem der Betrag der \
  Transaktion gemäß einer vorab vereinbarten zu verzinsenden oder zinsfreien Kreditfazilität an \
  einem vorab vereinbarten bestimmten Kalendertag vollständig oder teilweise beim Zahler abgebucht \
  wird;"

def art2_nr6 : Zitat := zitat "32015R0751" "Art. 2 Nr. 6"
  "„Firmenkarte“ jedes kartengebundene Zahlungsinstrument, das an Unternehmen oder öffentliche \
  Stellen oder selbständige natürliche Personen ausgegeben wird und dessen Nutzung auf geschäftliche \
  bzw. dienstliche Ausgaben beschränkt ist, wobei die mit einer solchen Karte vorgenommenen \
  Zahlungen direkt von dem Konto des Unternehmens oder der öffentlichen Stelle oder der \
  selbständigen natürlichen Person abgebucht werden;"

def art2_nr7 : Zitat := zitat "32015R0751" "Art. 2 Nr. 7"
  "„kartengebundener Zahlungsvorgang“ eine Dienstleistung, die auf der Infrastruktur und den \
  Geschäftsregeln eines Kartenzahlverfahrens beruht, um mit Hilfe einer Karte oder eines \
  Telekommunikations-, Digital- oder IT-Geräts oder einer entsprechenden Software eine Zahlung \
  auszuführen, wenn sich daraus eine Debit- oder eine Kreditkartentransaktion ergibt. Nicht als \
  kartengebundene Zahlungsvorgänge zu betrachten sind Vorgänge, die an andere Arten von \
  Zahlungsdiensten geknüpft sind;"

def art2_nr8_9 : Zitat := zitat "32015R0751" "Art. 2 Nr. 8–9"
  "„grenzüberschreitender Zahlungsvorgang“ einen kartengebundenen Zahlungsvorgang, bei dem der \
  Emittent und der Acquirer in unterschiedlichen Mitgliedstaaten niedergelassen sind oder das \
  kartengebundene Zahlungsinstrument von einem Emittenten ausgegeben wird, der in einem anderen \
  Mitgliedstaat als die Verkaufsstelle niedergelassen ist; 9. „inländischer Zahlungsvorgang“ jeden \
  kartengebundenen Zahlungsvorgang, der kein grenzüberschreitender Zahlungsvorgang ist;"

def art2_nr10_11 : Zitat := zitat "32015R0751" "Art. 2 Nr. 10–11"
  "„Interbankenentgelt“ das Entgelt, das bei einem kartengebundenen Zahlungsvorgang für jede \
  direkte oder indirekte (d. h. über einen Dritten vorgenommene) Transaktion zwischen dem \
  Emittenten und dem Acquirer gezahlt wird. Die Nettovergütung oder andere vereinbarte Vergütungen \
  sind Bestandteil des Interbankenentgelts; 11. „Nettovergütung“ die Gesamtnettosumme der \
  Zahlungen, Rabatte und Anreize, die ein Emittent vom Kartenzahlverfahren, dem Acquirer oder einer \
  zwischengeschalteten Stelle in Bezug auf einen kartengebundenen Zahlungsvorgang oder damit \
  verbundene Tätigkeiten erhält;"

def art2_nr17_18 : Zitat := zitat "32015R0751" "Art. 2 Nr. 17–18"
  "„Vier-Parteien-Kartenzahlverfahren“ ein Kartenzahlverfahren, bei dem vom Zahlungskonto eines \
  Zahlers kartengebundene Zahlungsvorgänge auf das Zahlungskonto eines Zahlungsempfängers geleistet \
  werden, unter Zwischenschaltung des Kartenzahlverfahrens, eines Emittenten (auf der Seite des \
  Zahlers) und eines Acquirers (auf der Seite des Zahlungsempfängers); 18. \
  „Drei-Parteien-Kartenzahlverfahren“ ein Kartenzahlverfahren, bei dem das Kartenzahlverfahren \
  selbst Annahme- und Abrechnungs- sowie Kartenausgabedienste erbringt und kartengebundene \
  Zahlungsvorgänge von dem Zahlungskonto eines Zahlers auf das Zahlungskonto eines \
  Zahlungsempfängers vornimmt. Vergibt ein Drei-Parteien-Kartenzahlverfahren Lizenzen zur Ausgabe \
  von kartengebundenen Zahlungsinstrumenten oder zur Annahme und Abrechnung von kartengebundenen \
  Zahlungsvorgängen an andere Zahlungsdienstleister oder gibt es gemeinsam mit einem \
  Co-Branding-Partner oder mittels eines Vertreters kartengebundene Zahlungsinstrumente heraus, so \
  wird es als Vier-Parteien-Kartenzahlverfahren betrachtet;"

def art2_nr20 : Zitat := zitat "32015R0751" "Art. 2 Nr. 20"
  "„kartengebundenes Zahlungsinstrument“ jedes Zahlungsinstrument, einschließlich einer Karte, \
  eines Mobiltelefons, eines Computers oder eines anderen technischen Geräts mit der erforderlichen \
  Zahlungsanwendung, das dem Zahler die Veranlassung eines kartengebundenen Zahlungsvorgangs \
  ermöglicht, bei dem es sich nicht um eine Überweisung oder Lastschrift im Sinne des Artikels 2 \
  der Verordnung (EU) Nr. 260/2012 handelt;"

def art2_nr24_psd1_verweis : Zitat := zitat "32015R0751" "Art. 2 Nr. 24"
  "„Zahlungsdienstleister“ natürliche oder juristische Personen, die befugt sind, die im Anhang zur \
  Richtlinie 2007/64/EG aufgeführten Zahlungsdienste zu erbringen oder als E-Geld-Emittenten gemäß \
  Artikel 1 Absatz 1 der Richtlinie 2009/110/EG anerkannt sind. Ein Zahlungsdienstleister kann ein \
  Emittent, ein Acquirer oder beides sein;"

def art3_1 : Zitat := zitat "32015R0751" "Art. 3 Abs. 1"
  "Das Interbankenentgelt, das Zahlungsdienstleister bei Debitkartentransaktionen pro \
  Zahlungsvorgang bieten oder verlangen dürfen, beträgt höchstens 0,2 % des Transaktionswerts."

/-- Art. 3 Abs. 2 — **DE-Sprachabweichung in Buchst. a:** DE lässt das zweite „können“ vor
    „vorschreiben“ aus (EN: „and **may** impose“; FR: „et **peuvent** imposer“). -/
def art3_2 : Zitat := zitat "32015R0751" "Art. 3 Abs. 2"
  "Bei inländischen Debitkartentransaktionen können die Mitgliedstaaten entweder a) eine Obergrenze \
  für das prozentuale Interbankenentgelt pro Transaktion festlegen, die unter dem in Absatz 1 \
  festgelegten Wert liegt, und einen festen Höchstbetrag zur Beschränkung des Entgelts \
  vorschreiben, das sich aufgrund des anwendbaren Prozentsatzes ergibt, oder b) den \
  Zahlungsdienstleistern gestatten, ein Interbankenentgelt pro Transaktion von höchstens 0,05 EUR \
  oder, in den Mitgliedstaaten, deren Währung nicht der Euro ist, den entsprechenden Wert in der \
  nationalen Währung am 8. Juni 2015 zu erheben, wobei dieser Wert alle fünf Jahre oder bei \
  erheblichen Änderungen der Wechselkurse angepasst wird. Dieses Interbankenentgelt pro Transaktion \
  kann auch mit einem Höchstprozentsatz von maximal 0,2 % kombiniert werden, immer unter der \
  Voraussetzung, dass die Summe der Interbankenentgelte des Kartenzahlverfahrens sich auf höchstens \
  0,2 % des gesamten jährlichen Transaktionswerts der inländischen Debitkartentransaktionen \
  innerhalb eines jeden Kartenzahlverfahrens beläuft."

def art3_3 : Zitat := zitat "32015R0751" "Art. 3 Abs. 3"
  "Die Mitgliedstaaten können den Zahlungsdienstleistern bis zum 9. Dezember 2020 gestatten, in \
  Bezug auf inländische Debitkartentransaktionen ein gewichtetes durchschnittliches \
  Interbankenentgelt von höchstens 0,2 % des durchschnittlichen jährlichen Transaktionswerts \
  sämtlicher inländischen Debitkartentransaktionen innerhalb eines jeden Kartenzahlverfahrens zu \
  erheben. Die Mitgliedstaaten können für die Gesamtheit der inländischen Debitkartentransaktionen \
  eine niedrigere Obergrenze für das gewichtete durchschnittliche Interbankenentgelt festlegen."

def art3_4 : Zitat := zitat "32015R0751" "Art. 3 Abs. 4"
  "Die in den Absätzen 2 und 3 genannten Werte werden jährlich berechnet, wobei das Rechnungsjahr am \
  1. Januar beginnt und am 31. Dezember endet; die errechneten Werte sind ab dem 1. April des \
  Folgejahres anzuwenden. Der Bezugszeitraum für die erste Berechnung dieses Werts beginnt 15 \
  Kalendermonate vor dem Datum der Anwendung der Absätze 2 und 3 und endet drei Kalendermonate vor \
  diesem Datum."

def art3_5 : Zitat := zitat "32015R0751" "Art. 3 Abs. 5"
  "Die in Artikel 13 genannten zuständigen Behörden fordern die Kartenzahlverfahren und/oder \
  Zahlungsdienstleister schriftlich dazu auf, ihnen alle Informationen zu übermitteln, die \
  erforderlich sind, um die ordnungsgemäße Anwendung der Absätze 3 und 4 dieses Artikels zu \
  kontrollieren. Diese Informationen sind der zuständigen Behörde vor dem 1. März des auf den \
  Bezugszeitraum gemäß Absatz 4 Satz 1 folgenden Jahres zu übermitteln."

def art4_zitat : Zitat := zitat "32015R0751" "Art. 4"
  "Das Interbankenentgelt, das Zahlungsdienstleister bei Kreditkartentransaktionen pro \
  Zahlungsvorgang bieten oder verlangen dürfen, beträgt höchstens 0,3 % des Transaktionswerts. Für \
  inländische Kreditkartentransaktionen können die Mitgliedstaaten eine unter diesem Wert liegende \
  Obergrenze für das Interbankenentgelt pro Zahlungsvorgang festlegen."

def art5_zitat : Zitat := zitat "32015R0751" "Art. 5"
  "Für die Zwecke der Anwendung der Obergrenzen nach den Artikeln 3 und 4 wird jede vereinbarte \
  Vergütung, einschließlich Nettovergütungen, mit gleichem Zweck oder gleicher Wirkung wie ein \
  Interbankenentgelt, die ein Emittent von dem Kartenzahlverfahren, dem Acquirer oder einer \
  zwischengeschalteten Stelle in Bezug auf Zahlungsvorgänge oder damit verbundene Tätigkeiten \
  erhält, als Teil des Interbankenentgelts behandelt."

def art16_1_2 : Zitat := zitat "32015R0751" "Art. 16 Abs. 1–2"
  "Für die Zwecke dieser Verordnung gelten für inländische Zahlungsvorgänge, die durch das \
  Kartenzahlverfahren nicht eindeutig der Kategorie Debitkarten- oder Kreditkartentransaktion \
  zugeordnet werden können, die Bestimmungen für Debitkarten oder Debitkartentransaktionen. (2) \
  Abweichend von Absatz 1 können die Mitgliedstaaten bis zum 9. Dezember 2016 festlegen, dass ein \
  Anteil von höchstens 30 % der inländischen Zahlungsvorgänge nach Absatz 1 als \
  Kreditkartentransaktionen gleichgestellt gilt, auf die die Obergrenze für das Interbankenentgelt \
  nach Artikel 4 anwendbar ist."

/-! ## Gesetzliche Stichtage und numerische Schwellenwerte (Art. 1, 3, 4, 16, 18) -/

/-- Inkrafttreten und allgemeiner Geltungsbeginn nach Art. 18 Abs. 1–2: **8. Juni 2015**. -/
def stichtagInkrafttreten : DatumZahl := 20150608

/-- Geltungsbeginn der Art. 3, 4, 6 und 12 nach Art. 18 Abs. 2: **9. Dezember 2015**. -/
def stichtagKapitelIIUndArt6_12 : DatumZahl := 20151209

/-- Geltungsbeginn der Art. 7, 8, 9 und 10 nach Art. 18 Abs. 2: **9. Juni 2016**. -/
def stichtagArt7Bis10 : DatumZahl := 20160609

/-- Letzter Geltungstag der 30-%-Universalkarten-Übergangsoption nach Art. 16 Abs. 2:
    „bis zum 9. Dezember 2016“ (`≤ 20161209`, ab `20161210` erloschen). -/
def stichtagEndeUniversalkartenOption : DatumZahl := 20161209

/-- Letzter Geltungstag der 3-%-Marktanteils-Ausnahme für gleichgestellte Drei-Parteien-Systeme
    nach Art. 1 Abs. 5 Satz 2: „bis zum 9. Dezember 2018“ (`≤ 20181209`, ab `20181210` erloschen). -/
def stichtagEndeDreiParteien3Prozent : DatumZahl := 20181209

/-- Letzter Geltungstag der nationalen Option für gewichtete durchschnittliche Interbankenentgelte
    bei inländischen Debitkartentransaktionen nach Art. 3 Abs. 3: „bis zum 9. Dezember 2020“
    (`≤ 20201209`, ab `20201210` erloschen). -/
def stichtagEndeGewichteterDurchschnitt : DatumZahl := 20201209

/-- Basispunkte-Nenner (`100 % = 10_000 bp`). -/
def basispunkteNenner : Nat := 10_000

/-- Obergrenze für Verbraucher-Debitkartentransaktionen nach Art. 3 Abs. 1: **0,2 % = 20 bp**. -/
def obergrenzeDebitBp : Basispunkte := 20

/-- Obergrenze für Verbraucher-Kreditkartentransaktionen nach Art. 4: **0,3 % = 30 bp**. -/
def obergrenzeKreditBp : Basispunkte := 30

/-- Fester Höchstbetrag pro inländischer Debitkartentransaktion nach Art. 3 Abs. 2 Buchst. b:
    **0,05 EUR = 5 Eurocent = 50 Zehntel-Eurocent**. -/
def festbetragDebitMaxZehntelCent : ZehntelCent := 50

/-- Jährliche Marktanteilsschwelle der befristeten Ausnahme nach Art. 1 Abs. 5 Satz 2:
    **höchstens 3 % = 300 bp**. -/
def schwelleDreiParteienMarktanteilBp : Basispunkte := 300

/-- Höchstanteil für Universalkarten nach Art. 16 Abs. 2: **höchstens 30 % = 3_000 bp**. -/
def schwelleUniversalkartenAnteilBp : Basispunkte := 3_000

/-! ## Anwendungsbereich, Begriffe und Ausnahmen (Art. 1 und Art. 2) -/

/-- Begrenzt verwendbare Zahlungsinstrumente nach Art. 1 Abs. 2 Buchst. a–c (vollständiger
    Ausschluss der gesamten Verordnung). -/
inductive BegrenztesInstrumentArt1Abs2 where
  /-- Kein begrenztes Zahlungsinstrument nach Art. 1 Abs. 2. -/
  | keines
  /-- Buchst. a: Geschäftsräume des Emittenten oder beschränktes Netz von Dienstleistern. -/
  | geschaeftsraeumeOderBeschraenktesNetz
  /-- Buchst. b: Sehr begrenztes Waren- oder Dienstleistungsspektrum. -/
  | sehrBegrenztesSpektrum
  /-- Buchst. c: Soziales oder steuerliches Instrument in genau einem Mitgliedstaat. -/
  | sozialOderSteuerzweckEinMs
  /-- Tatsächlich ungeklärt, ob eine Ausnahme nach Art. 1 Abs. 2 greift (`→ .offen`). -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Art des Kartenzahlverfahrens nach Art. 1 Abs. 3 Buchst. c, Abs. 4–5 und Art. 2 Nr. 17–18. -/
inductive KartenzahlverfahrenTyp where
  /-- Reguläres Vier-Parteien-Kartenzahlverfahren (Art. 2 Nr. 17). -/
  | vierParteien
  /-- Echtes Drei-Parteien-Kartenzahlverfahren ohne Lizenznehmer, ohne Co-Branding-Partner und
      ohne Vertreter (Art. 1 Abs. 3 Buchst. c, Abs. 4, Art. 2 Nr. 18 Satz 1). -/
  | dreiParteienRein
  /-- Drei-Parteien-System, das Lizenzen zur Ausgabe oder Annahme/Abrechnung an andere ZDL
      vergibt (Art. 1 Abs. 5 Satz 1, Art. 2 Nr. 18 Satz 2). -/
  | dreiParteienMitLizenznehmer
  /-- Drei-Parteien-System, das gemeinsam mit einem Co-Branding-Partner Karten ausgibt
      (EuGH Rs. C-304/16 *American Express*: Gleichstellung unabhängig davon, ob der Partner
      selbst Emittent nach Art. 2 Nr. 2 ist). -/
  | dreiParteienMitCoBrandingPartner (partnerIstEmittent : Bool)
  /-- Drei-Parteien-System, das mittels eines Vertreters Karten ausgibt (EuGH Rs. C-304/16). -/
  | dreiParteienMitVertreter (vertreterIstEmittent : Bool)
deriving DecidableEq, Repr

/-- Explizite Lesarten zu Art. 1 Abs. 5 / Art. 2 Nr. 18 (EuGH Rs. C-304/16 *American Express*,
    Urteil vom 7. 2. 2018, `62016CJ0304`):
    * `eughC304_16Verbindlich`: Geltende Unionsrechtslage — Co-Branding-Partner oder Vertreter
      müssen selbst **kein** Emittent nach Art. 2 Nr. 2 sein.
    * `historischNurBeiEmittent`: Von American Express in C-304/16 vertretene, vom EuGH verworfene
      enge Auslegung (nur bei Emittenten-Eigenschaft des Partners/Vertreters). -/
inductive LesartDreiParteienGleichstellung where
  | eughC304_16Verbindlich
  | historischNurBeiEmittent
deriving DecidableEq, Repr

/-- Prüft nach Art. 1 Abs. 5 Satz 1 und Art. 2 Nr. 18 Satz 2, ob ein Kartenzahlverfahren als
    Vier-Parteien-Kartenzahlverfahren zu behandeln ist. -/
def giltAlsVierParteienVerfahren (l : LesartDreiParteienGleichstellung) :
    KartenzahlverfahrenTyp → Bool
  | .vierParteien => true
  | .dreiParteienRein => false
  | .dreiParteienMitLizenznehmer => true
  | .dreiParteienMitCoBrandingPartner partnerIstEmittent =>
    match l with
    | .eughC304_16Verbindlich => true
    | .historischNurBeiEmittent => partnerIstEmittent
  | .dreiParteienMitVertreter vertreterIstEmittent =>
    match l with
    | .eughC304_16Verbindlich => true
    | .historischNurBeiEmittent => vertreterIstEmittent

/-- Handelt es sich um ein nach Art. 1 Abs. 5 Satz 1 gleichgestelltes (erweitertes)
    Drei-Parteien-Kartenzahlverfahren (für das befristet bis `20181209` die 3-%-Ausnahme nach
    Art. 1 Abs. 5 Satz 2 in Betracht kam)? -/
def istGleichgestelltesDreiParteienVerfahren (l : LesartDreiParteienGleichstellung) :
    KartenzahlverfahrenTyp → Bool
  | .vierParteien => false
  | .dreiParteienRein => false
  | k => giltAlsVierParteienVerfahren l k

/-- Kumulative Voraussetzungen einer **Firmenkarte** nach Art. 2 Nr. 6 (und ErwG 38):
    1. Ausgegeben an Unternehmen, öffentliche Stelle oder selbständige natürliche Person,
    2. Nutzung beschränkt auf geschäftliche bzw. dienstliche Ausgaben,
    3. Zahlungen werden direkt vom Konto des Unternehmens, der öffentlichen Stelle oder der
       selbständigen natürlichen Person abgebucht. -/
structure FirmenkarteMerkmale where
  ausgegebenAnUnternehmenOeffentlicheStelleOderSelbstaendigen : Bool
  nutzungBeschraenktAufGeschaeftlicheAusgaben : Option Bool
  direktAbbuchungVomGeschaeftsOderDienstkonto : Option Bool
deriving DecidableEq, Repr

/-- Prüft nach Art. 2 Nr. 6, ob eine Karte eine Firmenkarte im Sinne der Verordnung ist. -/
def istFirmenkarteArt2Nr6 (f : FirmenkarteMerkmale) : Ergebnis :=
  if !f.ausgegebenAnUnternehmenOeffentlicheStelleOderSelbstaendigen then
    .nein
  else
    ergebnisUnd (vonOption f.nutzungBeschraenktAufGeschaeftlicheAusgaben)
      (vonOption f.direktAbbuchungVomGeschaeftsOderDienstkonto)

/-- Art des Zahlungsvorgangs im Rahmen von Kapitel II (Art. 1 Abs. 3, Art. 2 Nr. 4–6, 33–35, Art. 16). -/
inductive TransaktionsKategorie where
  /-- Verbraucher-Debitkartentransaktion (Art. 2 Nr. 4, 33) — Obergrenze Art. 3 (`0,2 %`). -/
  | verbraucherDebitkarte
  /-- Verbraucher-Guthabenkartentransaktion / Prepaid (Art. 2 Nr. 4, 35) — zählt für Kapitel II
      als Debitkartentransaktion (`0,2 %`), bildet aber für Art. 10 Abs. 2 eine eigene Kartenart! -/
  | verbraucherGuthabenkarte
  /-- Verbraucher-Kreditkartentransaktion einschl. Debitkarte mit Zahlungsaufschub (Art. 2 Nr. 5,
      34, ErwG 17) — Obergrenze Art. 4 (`0,3 %`). -/
  | verbraucherKreditkarte
  /-- Inländische Universalkarte (nicht eindeutig als Debit oder Kredit identifizierbar, Art. 16):
      grundsätzlich wie Debitkarte (Abs. 1); bis `20161209` nationale Gleichstellung bis 30 %
      als Kreditkarte (Abs. 2). -/
  | universalkarteInland (vonMsAlsKreditAnteilEingestuft : Option Bool)
      (msAnteilBp : Basispunkte)
  /-- Firmenkartentransaktion (Art. 1 Abs. 3 Buchst. a, Art. 2 Nr. 6) — geprüft über
      `FirmenkarteMerkmale` (fehlen Merkmale des Art. 2 Nr. 6, greift die Ausnahme NICHT!). -/
  | firmenkarteKandidat (merkmale : FirmenkarteMerkmale)
  /-- Bargeldabhebung am Geldautomaten oder am Schalter eines ZDL (Art. 1 Abs. 3 Buchst. b). -/
  | bargeldabhebungAtmOderSchalter
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des sachlichen, räumlichen und zeitlichen Anwendungsbereichs der IFReg
    (Art. 1 Abs. 1–5, Art. 2 Nr. 7–9, 17–18, 20, Art. 18 Abs. 2). -/
structure GeltungsAnfrageIFReg where
  /-- Niederlassungsstaat des Zahlungsdienstleisters des Zahlers (Emittent, Art. 1 Abs. 1). -/
  emittentStaat : Staat
  /-- Niederlassungsstaat des Zahlungsdienstleisters des Zahlungsempfängers (Acquirer, Art. 1 Abs. 1). -/
  acquirerStaat : Staat
  /-- Staat der Verkaufsstelle (*Point of Sale*, Art. 2 Nr. 8 und 29) — maßgeblich für die
      Abgrenzung grenzüberschreitend vs. inländisch! -/
  verkaufsstelleStaat : Staat
  /-- Handelt es sich um einen innerhalb der Union abgewickelten kartengebundenen Zahlungsvorgang
      (Art. 1 Abs. 1, Art. 2 Nr. 7) und **nicht** um eine SEPA-Überweisung oder SEPA-Lastschrift
      im Sinne des Art. 2 VO (EU) Nr. 260/2012 (Art. 2 Nr. 20)? -/
  istKartengebundenerVorgangKeinSepa : Bool
  /-- Ausnahme für begrenzt verwendbare Zahlungsinstrumente nach Art. 1 Abs. 2 Buchst. a–c. -/
  begrenztesInstrument : BegrenztesInstrumentArt1Abs2
  /-- Art des Kartenzahlverfahrens (Vier-Parteien, echtes oder erweitertes Drei-Parteien-System). -/
  verfahren : KartenzahlverfahrenTyp
  /-- Kategorie der Transaktion (Verbraucher-Debit-, Guthaben- oder Kreditkarte, Universalkarte, Firmenkarte,
      Bargeldabhebung). -/
  transaktion : TransaktionsKategorie
  /-- Daten für die befristete 3-%-Marktanteilsausnahme nach Art. 1 Abs. 5 Satz 2 (nur relevant
      für gleichgestellte Drei-Parteien-Systeme bei inländischen Vorgängen bis `20181209`):
      * `msBefreiungArt1Abs5Gewaehrt`: Hat der Mitgliedstaat die Befreiung erteilt? Standardwert
        ist ehrlich `none` (`→ .offen` bei einschlägigen Stichtagen `≤ 20181209`, ohne versteckte
        Vorannahme `some false`).
      * `jahreswertSystemInMs` und `jahreswertGesamtInMs`: jährliche Transaktionswerte im
        Mitgliedstaat zur exakten Prüfung `jahreswertSystemInMs * 100 ≤ 3 * jahreswertGesamtInMs`
        (bei `jahreswertGesamtInMs = 0` → ungeklärt). -/
  msBefreiungArt1Abs5Gewaehrt : Option Bool := none
  jahreswertSystemInMs : Nat := 0
  jahreswertGesamtInMs : Nat := 0
  /-- Prüf-Stichtag als `YYYYMMDD`-Zahl. -/
  stichtag : DatumZahl
deriving DecidableEq, Repr

/-- Art. 2 Nr. 8–9: Ist der kartengebundene Zahlungsvorgang (im Two-Leg-Anwendungsbereich des
    Art. 1 Abs. 1) ein **grenzüberschreitender** Zahlungsvorgang?
    Zutreffend, wenn (a) Emittent und Acquirer in unterschiedlichen Mitgliedstaaten niedergelassen
    sind ODER (b) Emittent und Acquirer in demselben Mitgliedstaat niedergelassen sind, die
    Verkaufsstelle aber in einem anderen **Mitgliedstaat** liegt. Liegt die Verkaufsstelle in einem
    Drittstaat und sitzen Emittent und Acquirer in demselben Mitgliedstaat, liegt kein
    grenzüberschreitender Vorgang nach Art. 2 Nr. 8 vor (sondern ein inländischer nach Art. 2
    Nr. 9). -/
def istGrenzueberschreitendArt2Nr8 (emittent acquirer pos : Staat) : Bool :=
  match emittent, acquirer with
  | .mitgliedstaat e, .mitgliedstaat a =>
    if e != a then
      true
    else
      match pos with
      | .mitgliedstaat p => e != p
      | .drittstaat _ => false
  | _, _ => false

/-- Art. 2 Nr. 9: Ist der kartengebundene Zahlungsvorgang (im Two-Leg-Anwendungsbereich des
    Art. 1 Abs. 1) ein **inländischer** Zahlungsvorgang?
    Nach dem negativen Wortlaut des Art. 2 Nr. 9 ist dies jeder kartengebundene Zahlungsvorgang im
    Anwendungsbereich der Verordnung (beide ZDL in der Union), der **kein** grenzüberschreitender
    Zahlungsvorgang im Sinne des Art. 2 Nr. 8 ist — einschließlich des Falls, dass Emittent und
    Acquirer in demselben Mitgliedstaat niedergelassen sind und die Verkaufsstelle in einem
    Drittstaat liegt. -/
def istInlaendischArt2Nr9 (emittent acquirer pos : Staat) : Bool :=
  emittent.istEU && acquirer.istEU && !istGrenzueberschreitendArt2Nr8 emittent acquirer pos

/-- Art. 1 Abs. 1–2 i. V. m. Art. 2 Nr. 7, 20 und Art. 18 Abs. 2: Fällt der Zahlungsvorgang
    grundsätzlich in den **allgemeinen Anwendungsbereich** der Verordnung (ohne die speziellen
    Ausnahmen für Kapitel II nach Art. 1 Abs. 3 oder Art. 7 nach Art. 1 Abs. 4)? -/
def verordnungAllgemeinAnwendbar (a : GeltungsAnfrageIFReg) : Ergebnis :=
  if a.stichtag < stichtagInkrafttreten then
    .nein
  else if !a.istKartengebundenerVorgangKeinSepa then
    .nein
  else if !(a.emittentStaat.istEU && a.acquirerStaat.istEU) then
    .nein
  else
    match a.begrenztesInstrument with
    | .keines => .ja
    | .geschaeftsraeumeOderBeschraenktesNetz
    | .sehrBegrenztesSpektrum
    | .sozialOderSteuerzweckEinMs => .nein
    | .ungeklaert => .offen

/-- Art. 1 Abs. 5 Satz 2: Greift für ein gleichgestelltes Drei-Parteien-Kartenzahlverfahren die
    befristete **3-%-Inlands-Marktanteilsausnahme** von Kapitel II?
    Voraussetzungen (alle kumulativ):
    1. Gleichgestelltes Drei-Parteien-System (Art. 1 Abs. 5 Satz 1),
    2. **Inländischer** Zahlungsvorgang (Art. 2 Nr. 9),
    3. Stichtag **bis zum 9. Dezember 2018** (`stichtag ≤ 20181209`; ab `20181210` erloschen!),
    4. Jährlicher Transaktionswert des Systems im Mitgliedstaat beträgt **höchstens 3 %**
       des gesamten jährlichen Transaktionswerts im Mitgliedstaat
       (`jahreswertSystemInMs * 100 ≤ 3 * jahreswertGesamtInMs` bei `jahreswertGesamtInMs > 0`),
    5. Der Mitgliedstaat hat von der Befreiungsmöglichkeit Gebrauch gemacht (`Option Bool`). -/
def befristeteDreiProzentAusnahmeArt1Abs5 (l : LesartDreiParteienGleichstellung)
    (a : GeltungsAnfrageIFReg) : Ergebnis :=
  if !istGleichgestelltesDreiParteienVerfahren l a.verfahren then
    .nein
  else if !istInlaendischArt2Nr9 a.emittentStaat a.acquirerStaat a.verkaufsstelleStaat then
    .nein
  else if a.stichtag > stichtagEndeDreiParteien3Prozent then
    .nein
  else if a.jahreswertGesamtInMs == 0 then
    match a.msBefreiungArt1Abs5Gewaehrt with
    | some false => .nein
    | _ => .offen
  else if a.jahreswertSystemInMs * 100 > 3 * a.jahreswertGesamtInMs then
    .nein
  else
    vonOption a.msBefreiungArt1Abs5Gewaehrt

/-- Art. 1 Abs. 1–3, Abs. 5 und Art. 18 Abs. 2: Unterliegt der Zahlungsvorgang den
    **Interbankenentgelt-Obergrenzen des Kapitels II** (Art. 3–5)?
    * Zeitlich ab dem **9. Dezember 2015** (`stichtag ≥ 20151209`, Art. 18 Abs. 2).
    * Ausgeschlossen bei Firmenkarten (Art. 1 Abs. 3 Buchst. a i. V. m. Art. 2 Nr. 6),
      Bargeldabhebungen (Buchst. b), echten Drei-Parteien-Systemen (Buchst. c) sowie befristet
      bis `20181209` bei nach Art. 1 Abs. 5 Satz 2 befreiten gleichgestellten Drei-Parteien-Systemen. -/
def kapitelIIAnwendbar (l : LesartDreiParteienGleichstellung) (a : GeltungsAnfrageIFReg) :
    Ergebnis :=
  if a.stichtag < stichtagKapitelIIUndArt6_12 then
    .nein
  else
    let allgemein := verordnungAllgemeinAnwendbar a
    let verfahrenErfasst : Ergebnis :=
      if !giltAlsVierParteienVerfahren l a.verfahren then
        .nein
      else
        ergebnisNicht (befristeteDreiProzentAusnahmeArt1Abs5 l a)
    let transaktionErfasst : Ergebnis :=
      match a.transaktion with
      | .verbraucherDebitkarte | .verbraucherGuthabenkarte | .verbraucherKreditkarte
      | .universalkarteInland _ _ => .ja
      | .bargeldabhebungAtmOderSchalter => .nein
      | .firmenkarteKandidat m => ergebnisNicht (istFirmenkarteArt2Nr6 m)
    ergebnisUnd allgemein (ergebnisUnd verfahrenErfasst transaktionErfasst)

/-! ## Interbankenentgelt-Obergrenzen: Debitkarten (Art. 3), Kreditkarten (Art. 4) und Universalkarten (Art. 16) -/

/-- Explizite Lesarten zur **DE-Sprachabweichung in Art. 3 Abs. 2 Buchst. a**:
    * `enFrFestbetragOptional`: Nach dem Artikeltext in EN („and **may** impose“) und FR
      („et **peuvent** imposer“) darf ein Mitgliedstaat eine niedrigere prozentuale Obergrenze
      (`< 0,2 %`) **auch ohne** zusätzlichen festen Höchstbetrag festlegen. (ErwG 22 Satz 4 ist in
      DE, EN und FR gleichermaßen parallel ohne zweites Modalverb formuliert und trägt die
      Optionalität daher nicht eigenständig.)
    * `deWortlautFestbetragErforderlich`: Streng kumulative Lesart des deutschen Artikelwortlauts
      („festlegen ... und einen festen Höchstbetrag ... vorschreiben“ ohne zweites „können“). -/
inductive LesartArt3Abs2a where
  | enFrFestbetragOptional
  | deWortlautFestbetragErforderlich
deriving DecidableEq, Repr

/-- Explizite Lesarten zu **Art. 3 Abs. 2 Buchst. b Satz 2** („Dieses Interbankenentgelt pro
    Transaktion kann auch mit einem Höchstprozentsatz von maximal 0,2 % kombiniert werden“; vom
    EuGH bislang nicht geklärt):
    * `alternativOder`: Das Entgelt pro Transaktion muss entweder den festen Höchstbetrag
      (`≤ 0,05 EUR`) **oder** den kombinierten Höchstprozentsatz (`≤ bp`) einhalten
      (`entgelt ≤ festMax ∨ entgelt ≤ bp * wert`).
    * `additivPlus`: Entsprechend ErwG 22 Satz 3 („einen solchen Pauschalbetrag in Kombination mit
      einem Prozentsatz anzuwenden“) darf pro Transaktion die **Summe** aus Festbetrag und
      Prozentsatz erhoben werden (`entgelt ≤ festMax + bp * wert`, exakt geprüft als
      `entgelt * 10_000 ≤ festMax * 10_000 + bp * wert`), stets unter der Voraussetzung, dass die
      jährliche Gesamtsumme des Systems `≤ 0,2 %` bleibt. -/
inductive LesartArt3Abs2bKombination where
  | alternativOder
  | additivPlus
deriving DecidableEq, Repr

/-- Nationale mitgliedstaatliche Regelungsoption für **inländische Debitkartentransaktionen** nach
    Art. 3 Abs. 2–3. -/
inductive NationaleDebitOption where
  /-- Keine nationale Sonderregelung — es gilt die unmittelbare Unionsobergrenze von `0,2 %`
      (`20 bp`) pro Transaktion (Art. 3 Abs. 1). -/
  | standardUnionArt3Abs1
  /-- Art. 3 Abs. 2 Buchst. a: Niedrigere prozentuale Obergrenze (`< 20 bp`) mit optionalem
      festen Höchstbetrag (`festbetragMax : Option ZehntelCent`) zur Beschränkung des
      prozentualen Entgelts. -/
  | niedrigereQuoteArt3Abs2a (quoteBp : Basispunkte) (festbetragMax : Option ZehntelCent)
  /-- Art. 3 Abs. 2 Buchst. b: Fester Höchstbetrag `≤ 50 ZehntelCent` (`0,05 EUR`) pro
      Transaktion (dauerhaft!), optional kombiniert mit Höchstprozentsatz `≤ 20 bp` bei
      Einhaltung der jährlichen Gesamtsumme `≤ 0,2 %` innerhalb des Kartenzahlverfahrens. -/
  | festbetragOderKombiArt3Abs2b (festbetragMax : ZehntelCent)
      (kombiQuoteBp : Option Basispunkte)
      (jahresEntgeltSumme : ZehntelCent) (jahresTransaktionsWert : ZehntelCent)
  /-- Art. 3 Abs. 3 (**befristet bis zum 9. Dezember 2020**!): Gewichtetes durchschnittliches
      Interbankenentgelt `≤ 20 bp` (oder national niedrigerer Wert `maxGewichtetBp ≤ 20`). -/
  | gewichteterDurchschnittArt3Abs3 (maxGewichtetBp : Basispunkte)
      (jahresEntgeltSumme : ZehntelCent) (jahresTransaktionsWert : ZehntelCent)
deriving DecidableEq, Repr

/-- Exakte ganzzahlige Prüfung (ohne Fließkommazahlen), ob `entgelt` die prozentuale Obergrenze
    `quoteBp` (in Basispunkten, `10_000 bp = 100 %`) bezogen auf `transaktionswert` einhält:
    `entgelt * 10_000 ≤ quoteBp * transaktionswert`. -/
def haeltQuoteEin (entgelt transaktionswert : ZehntelCent) (quoteBp : Basispunkte) : Bool :=
  entgelt * basispunkteNenner ≤ quoteBp * transaktionswert

/-- Prüft nach Art. 3 Abs. 2–3 (einschließlich der zeitlichen Begrenzung des Abs. 3 bis
    `20201209` und der Sprachlesart zu Abs. 2 Buchst. a), ob eine nationale Debitkarten-Option
    am `stichtag` **unionsrechtlich zulässig** ausgestaltet ist. -/
def nationaleDebitOptionZulaessig (l : LesartArt3Abs2a) (stichtag : DatumZahl) :
    NationaleDebitOption → Bool
  | .standardUnionArt3Abs1 => true
  | .niedrigereQuoteArt3Abs2a quoteBp festbetragMax =>
    quoteBp < obergrenzeDebitBp &&
      match l with
      | .enFrFestbetragOptional => true
      | .deWortlautFestbetragErforderlich => festbetragMax.isSome
  | .festbetragOderKombiArt3Abs2b festMax kombiBp jahresSum jahresWert =>
    festMax ≤ festbetragDebitMaxZehntelCent &&
      match kombiBp with
      | none => true
      | some bp => bp ≤ obergrenzeDebitBp && haeltQuoteEin jahresSum jahresWert obergrenzeDebitBp
  | .gewichteterDurchschnittArt3Abs3 maxBp jahresSum jahresWert =>
    stichtag ≤ stichtagEndeGewichteterDurchschnitt &&
      maxBp ≤ obergrenzeDebitBp &&
      haeltQuoteEin jahresSum jahresWert maxBp

/-- Prüft nach Art. 3 Abs. 1–3, ob ein konkretes Interbankenentgelt (`entgelt`) für eine
    Verbraucher-Debitkartentransaktion (`transaktionswert`) zulässig ist.
    * Bei grenzüberschreitenden Transaktionen (`istInlaendisch = false`) gilt stets ausnahmslos
      die Unionsobergrenze von `0,2 %` (`20 bp`) nach Art. 3 Abs. 1!
    * Bei inländischen Transaktionen greift eine zulässige nationale Option nach Abs. 2–3;
      eine unzulässige oder abgelaufene Option (insb. Art. 3 Abs. 3 ab `20201210`!) fällt auf die
      unmittelbare Unionsobergrenze `0,2 %` des Art. 3 Abs. 1 zurück!
    * Bei einer Kombination nach Art. 3 Abs. 2 Buchst. b Satz 2 entscheidet `lKombi`
      (`LesartArt3Abs2bKombination`) zwischen alternativer (`.alternativOder`) und additiver
      (`.additivPlus`) Auslegung. -/
def debitInterbankenentgeltZulaessigArt3 (l : LesartArt3Abs2a)
    (lKombi : LesartArt3Abs2bKombination) (istInlaendisch : Bool)
    (stichtag : DatumZahl) (option : NationaleDebitOption)
    (entgelt transaktionswert : ZehntelCent) : Bool :=
  if !istInlaendisch then
    haeltQuoteEin entgelt transaktionswert obergrenzeDebitBp
  else if !nationaleDebitOptionZulaessig l stichtag option then
    haeltQuoteEin entgelt transaktionswert obergrenzeDebitBp
  else
    match option with
    | .standardUnionArt3Abs1 =>
      haeltQuoteEin entgelt transaktionswert obergrenzeDebitBp
    | .niedrigereQuoteArt3Abs2a quoteBp festbetragMax =>
      haeltQuoteEin entgelt transaktionswert quoteBp &&
        match festbetragMax with
        | none => true
        | some cap => entgelt ≤ cap
    | .festbetragOderKombiArt3Abs2b festMax kombiBp _ _ =>
      match kombiBp with
      | none => entgelt ≤ festMax
      | some bp =>
        match lKombi with
        | .alternativOder =>
          entgelt ≤ festMax || haeltQuoteEin entgelt transaktionswert bp
        | .additivPlus =>
          entgelt * basispunkteNenner ≤ festMax * basispunkteNenner + bp * transaktionswert
    | .gewichteterDurchschnittArt3Abs3 _ _ _ =>
      -- Bei aktivem und eingehaltenem gewichteten Jahresdurchschnitt (bis 9. 12. 2020)
      -- ist die Einzeltransaktion über die geprüfte Jahresdurchschnittsbedingung gedeckt.
      true

/-- Prüft nach Art. 4, ob ein konkretes Interbankenentgelt (`entgelt`) für eine
    Verbraucher-Kreditkartentransaktion (`transaktionswert`) zulässig ist.
    * Bei grenzüberschreitenden Transaktionen: stets höchstens `0,3 %` (`30 bp`).
    * Bei inländischen Transaktionen: nationale niedrigere Obergrenze (`nationaleKreditBp < 30`),
      falls vom Mitgliedstaat festgelegt (`Option Basispunkte`), sonst `30 bp`. -/
def kreditInterbankenentgeltZulaessigArt4 (istInlaendisch : Bool)
    (nationaleKreditBp : Option Basispunkte)
    (entgelt transaktionswert : ZehntelCent) : Bool :=
  let wirksameBp : Basispunkte :=
    if !istInlaendisch then
      obergrenzeKreditBp
    else
      match nationaleKreditBp with
      | some natBp => Nat.min natBp obergrenzeKreditBp
      | none => obergrenzeKreditBp
  haeltQuoteEin entgelt transaktionswert wirksameBp

/-- Art. 16 Abs. 1–2 (Universalkarten): Bestimmt für eine inländische Universalkarten-Transaktion,
    ob sie der **Kreditkartenobergrenze** (`0,3 %`, `.ja`) oder der **Debitkartenobergrenze**
    (`0,2 %`, `.nein`) unterliegt.
    * Ab dem **10. Dezember 2016** (`stichtag > 20161209`) gilt ausnahmslos Art. 16 Abs. 1:
      stets Debitkarten-Regime (`.nein`).
    * Bis zum **9. Dezember 2016** (`stichtag ≤ 20161209`): Kreditkarten-Regime nur, wenn der
      nationale Anteil `≤ 30 %` (`≤ 3_000 bp`) beträgt und die Transaktion in diesen Anteil fällt. -/
def universalkarteWieKreditkarteArt16 (stichtag : DatumZahl)
    (vonMsAlsKreditAnteilEingestuft : Option Bool) (msAnteilBp : Basispunkte) : Ergebnis :=
  if stichtag > stichtagEndeUniversalkartenOption then
    .nein
  else if msAnteilBp > schwelleUniversalkartenAnteilBp then
    .nein
  else
    vonOption vonMsAlsKreditAnteilEingestuft

/-- Art. 3 Abs. 5 Satz 2: Erfolgte die Übermittlung der Jahreskontrollinformationen fristgerecht
    **vor dem 1. März** des Folgejahres (`monatTag < 301`, z. B. `228` oder `229` vs. `301`)? -/
def meldungVor1MaerzFristgerechtArt3Abs5 (monatTagMMDD : Nat) : Bool :=
  monatTagMMDD < 301

/-! ## Umgehungsverbot und Nettovergütung (Art. 5, Art. 2 Nr. 10–11, EuGH Rs. C-549/23 vom 16. 4. 2026) -/

/-- Explizite Lesarten zu Art. 4 und 5 i. V. m. Art. 2 Nr. 10 und 11 bei Vergütungen eines
    Drei-Parteien-Systems an einen **nicht-emittierenden Co-Branding-Partner**:
    * `eughC549_23Verbindlich`: Verbindliche Auslegung des EuGH (Urteil vom 16. 4. 2026, Rs.
      C-549/23, *American Express Europe u. a. / ACM*, `62023CJ0549`, Tenor 1–3) — eine Vergütung
      an einen nicht-emittierenden Co-Branding-Partner **kann** als Interbankenentgelt /
      Nettovergütung betrachtet werden (Tenor 1), wenn sie unter Art. 4 und 5 i. V. m. Art. 2
      Nr. 10 und 11 fällt (Tenor 2) und den gleichen Zweck oder die gleiche Wirkung hat,
      insbesondere als **Anreiz für den Verbraucher**, die Karte zu nutzen (Tenor 3).
    * `wortlautArt5NurEmittent`: Streng wortlautnahe Lesart von Art. 2 Nr. 11 und Art. 5 („die ein
      Emittent ... erhält“). -/
inductive LesartArt5CoBrandingPartner where
  | eughC549_23Verbindlich
  | wortlautArt5NurEmittent
deriving DecidableEq, Repr

/-- Explizite Lesarten zur Abzugsfähigkeit vom Co-Branding-Partner gezahlter **Händlerentgelte**
    (*merchant service charges*) bei der Nettovergütungsberechnung nach Art. 2 Nr. 11
    (EuGH Rs. C-549/23 vom 16. 4. 2026, Tenor 4):
    * `eughC549_23KeinAbzug`: Verbindliche EuGH-Auslegung (Tenor 4) — gezahlte Händlerentgelte
      dürfen bei der Berechnung der Nettovergütung **nicht** abgezogen werden.
    * `gegenlesartAbzugHaendlerentgelt`: Vom EuGH in Tenor 4 ausdrücklich verworfene Gegenrechnung,
      die auch gezahlte Händlerentgelte abziehen würde. -/
inductive LesartArt2Nr11Haendlerentgelt where
  | eughC549_23KeinAbzug
  | gegenlesartAbzugHaendlerentgelt
deriving DecidableEq, Repr

/-- Daten zur Berechnung der anrechenbaren **Nettovergütung** nach Art. 4 und 5 i. V. m. Art. 2
    Nr. 10 und 11 sowie EuGH Rs. C-549/23 (Tenor 1–5).
    **Modellierungsannahme (Granularität):** Das Modell rechnet **pro Transaktion** (auf
    Einzeltransaktionsbasis); in der Aufsichtspraxis nach Art. 2 Nr. 11 / Art. 5 kann die
    Nettovergütung auch periodenbezogen über die Gesamtheit der Transaktionen aggregiert werden. -/
structure NettoverguetungDaten where
  /-- Ist der Empfänger der Zahlungen/Rabatte/Anreize selbst ein Emittent nach Art. 2 Nr. 2
      (`true`) oder ein nicht-emittierender Co-Branding-Partner eines Drei-Parteien-Systems
      (`false`)? -/
  empfaengerIstEmittent : Bool
  /-- Art. 5 / EuGH C-549/23 Tenor 3: Haben die vereinbarten Vergütungen den gleichen Zweck oder
      die gleiche Wirkung wie ein Interbankenentgelt, insbesondere als **Anreiz für den
      Verbraucher**, die Karte des Drei-Parteien-Systems zu nutzen? `none → .offen`. -/
  gleicherZweckOderAnreizwirkung : Option Bool
  /-- Gesamtbetrag der erhaltenen Zahlungen, Rabatte und Anreize vom Kartenzahlverfahren,
      Acquirer oder zwischengeschalteter Stelle (pro Transaktion, in Zehntel-Eurocent). -/
  erhalteneZahlungenRabatteAnreize : ZehntelCent
  /-- Vom Empfänger an das Kartenzahlverfahren gezahlte monetäre Vergütungen / Zulassungsentgelte
      (ErwG 31, C-549/23 Tenor 5 — abzugsfähig). -/
  gezahlteMonetaereVerguetungen : ZehntelCent
  /-- Vom Co-Branding-Partner / Empfänger erbrachte **nicht-monetäre Leistungen** bewertet zu
      ihrem tatsächlichen wirtschaftlichen Wert (EuGH C-549/23 Tenor 5 — abzugsfähig!). -/
  nichtMonetaereLeistungenWert : ZehntelCent
  /-- Vom Co-Branding-Partner gezahlte **Händlerentgelte** (*merchant service charges*): nach
      EuGH C-549/23 Tenor 4 ausdrücklich **NICHT** abzugsfähig (nur unter
      `LesartArt2Nr11Haendlerentgelt.gegenlesartAbzugHaendlerentgelt` zum Vergleich abgezogen). -/
  gezahlteHaendlerentgelte : ZehntelCent
deriving DecidableEq, Repr

/-- Berechnet den rechnerischen Nettobetrag der anrechenbaren Nettovergütung pro Transaktion nach
    Art. 4 und 5 i. V. m. Art. 2 Nr. 10 und 11 sowie EuGH Rs. C-549/23 Tenor 4–5:
    * Abzugsfähig sind `gezahlteMonetaereVerguetungen + nichtMonetaereLeistungenWert` (Tenor 5).
    * Unter `eughC549_23KeinAbzug` (Tenor 4, verbindlich) werden `gezahlteHaendlerentgelte`
      **nicht** abgezogen; unter `gegenlesartAbzugHaendlerentgelt` werden sie zum Nachweis der
      Entscheidungsrelevanz von Tenor 4 fehlerhaft mit abgezogen.
    * **Sättigung bei `0` (`Nat`-Subtraktion):** Übersteigen die abzugsfähigen Gegenleistungen die
      erhaltenen Zahlungen, kappt die abgeschnittene `Nat`-Subtraktion das Ergebnis auf `0` — eine
      rechnerisch negative Nettovergütung wird nicht als Gutschrift mit dem expliziten
      Interbankenentgelt oder anderen Transaktionen verrechnet. -/
def berechneNettoverguetungBetrag (lHaendler : LesartArt2Nr11Haendlerentgelt)
    (n : NettoverguetungDaten) : ZehntelCent :=
  let regulaererAbzug := n.gezahlteMonetaereVerguetungen + n.nichtMonetaereLeistungenWert
  match lHaendler with
  | .eughC549_23KeinAbzug =>
    n.erhalteneZahlungenRabatteAnreize - regulaererAbzug
  | .gegenlesartAbzugHaendlerentgelt =>
    n.erhalteneZahlungenRabatteAnreize - (regulaererAbzug + n.gezahlteHaendlerentgelte)

/-- Art. 4 und 5 i. V. m. Art. 2 Nr. 10 und 11 sowie EuGH Rs. C-549/23 (Tenor 1–3): Fällt die
    vereinbarte Vergütung in den Anwendungsbereich des Umgehungsverbots (d. h. kann und muss sie
    auf die Obergrenzen der Art. 3–4 angerechnet werden)? -/
def faelltUnterUmgehungsverbotArt5 (l : LesartArt5CoBrandingPartner)
    (n : NettoverguetungDaten) : Ergebnis :=
  let personellErfasst : Bool :=
    match l with
    | .eughC549_23Verbindlich => true
    | .wortlautArt5NurEmittent => n.empfaengerIstEmittent
  if !personellErfasst then
    .nein
  else
    vonOption n.gleicherZweckOderAnreizwirkung

/-- Art. 3, Art. 4 und Art. 5: Gesamtprüfung der Obergrenze **pro Transaktion** unter Einbeziehung
    des expliziten Interbankenentgelts und der nach Art. 5 anrechenbaren Nettovergütung.
    * Greift Art. 5 nicht (`.nein`), zählt nur `explizitesEntgelt`.
    * Greift Art. 5 (`.ja`), zählt `explizitesEntgelt + berechneNettoverguetungBetrag lHaendler n`.
    * Bleibt Art. 5 `.offen` (`gleicherZweckOderAnreizwirkung = none`), so ist das Entgelt dennoch
      definitiv unzulässig (`.nein`), wenn schon das explizite Entgelt allein die Grenze verletzt,
      und definitiv zulässig (`.ja`), wenn selbst inklusive Nettovergütung die Grenze gewahrt
      bleibt; sonst ehrlich `.offen`! -/
def gesamtentgeltKonformArt5 (l : LesartArt5CoBrandingPartner)
    (lHaendler : LesartArt2Nr11Haendlerentgelt)
    (explizitesEntgelt transaktionswert : ZehntelCent)
    (obergrenzeBp : Basispunkte) (n : NettoverguetungDaten) : Ergebnis :=
  let netto := berechneNettoverguetungBetrag lHaendler n
  let nurExplizitOk := haeltQuoteEin explizitesEntgelt transaktionswert obergrenzeBp
  let mitNettoOk := haeltQuoteEin (explizitesEntgelt + netto) transaktionswert obergrenzeBp
  match faelltUnterUmgehungsverbotArt5 l n with
  | .nein => vonBool nurExplizitOk
  | .ja => vonBool mitNettoOk
  | .offen =>
    if !nurExplizitOk then .nein
    else if mitNettoOk then .ja
    else .offen

/-! ## Beweise, zweiseitige Schwellenkanten, Divergenz- und Invarianzsätze -/

/-- Art. 1 Abs. 1 (Two-Leg-Territorialgrenze): Sind beide ZDL (Emittent und Acquirer) in der Union
    niedergelassen, greift die Verordnung (`.ja`). Ist auch nur einer der beiden in einem
    Drittstaat niedergelassen (*One-Leg*), ist die Verordnung unanwendbar (`.nein`) — für beide
    Richtungen (Drittlands-Emittent oder Drittlands-Acquirer). -/
theorem art1_abs1_two_leg_territorialgrenze (m : Mitgliedstaat) (dritt : String) :
    let basis : Staat → Staat → GeltungsAnfrageIFReg := fun em acq =>
      { emittentStaat := em
        acquirerStaat := acq
        verkaufsstelleStaat := .mitgliedstaat m
        istKartengebundenerVorgangKeinSepa := true
        begrenztesInstrument := .keines
        verfahren := .vierParteien
        transaktion := .verbraucherDebitkarte
        stichtag := 20260501 }
    verordnungAllgemeinAnwendbar (basis (.mitgliedstaat m) (.mitgliedstaat m)) = .ja ∧
    verordnungAllgemeinAnwendbar (basis (.drittstaat dritt) (.mitgliedstaat m)) = .nein ∧
    verordnungAllgemeinAnwendbar (basis (.mitgliedstaat m) (.drittstaat dritt)) = .nein ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich (basis (.drittstaat dritt) (.mitgliedstaat m)) = .nein := by
  simp [verordnungAllgemeinAnwendbar, kapitelIIAnwendbar, Staat.istEU,
    stichtagInkrafttreten, stichtagKapitelIIUndArt6_12, ergebnisUnd]

/-- Art. 2 Nr. 8–9 (Grenzüberschreitung über Verkaufsstelle & Inlandsbegriff bei Drittlands-POS):
    1. Liegen Emittent und Acquirer beide in `DE`, die Verkaufsstelle aber in einem anderen
       Mitgliedstaat (`FR`), liegt ein **grenzüberschreitender** Zahlungsvorgang vor (`true`), kein
       inländischer (`false`).
    2. Liegen Emittent und Acquirer beide in `DE` und die Verkaufsstelle in einem **Drittstaat**
       (z. B. `"CH"`), greift Art. 2 Nr. 8 nicht (`false`), sodass nach dem negativen Wortlaut des
       Art. 2 Nr. 9 ein **inländischer** Zahlungsvorgang (`true`) vorliegt.
    3. Liegen Emittent (`DE`) und Acquirer (`FR`) in unterschiedlichen Mitgliedstaaten, ist der
       Vorgang auch bei einer Drittlands-Verkaufsstelle grenzüberschreitend (`true`).
    4. Für jeden Two-Leg-EU-Vorgang bilden Art. 2 Nr. 8 und Nr. 9 eine exakte Partition. -/
theorem art2_nr8_pos_begruendet_grenzueberschreitung :
    istGrenzueberschreitendArt2Nr8 (.mitgliedstaat .DE) (.mitgliedstaat .DE) (.mitgliedstaat .FR) = true ∧
    istInlaendischArt2Nr9 (.mitgliedstaat .DE) (.mitgliedstaat .DE) (.mitgliedstaat .FR) = false ∧
    istGrenzueberschreitendArt2Nr8 (.mitgliedstaat .DE) (.mitgliedstaat .DE) (.mitgliedstaat .DE) = false ∧
    istInlaendischArt2Nr9 (.mitgliedstaat .DE) (.mitgliedstaat .DE) (.mitgliedstaat .DE) = true ∧
    -- Drittlands-Verkaufsstelle bei Emittent + Acquirer im selben MS → inländisch (Art. 2 Nr. 9):
    istGrenzueberschreitendArt2Nr8 (.mitgliedstaat .DE) (.mitgliedstaat .DE) (.drittstaat "CH") = false ∧
    istInlaendischArt2Nr9 (.mitgliedstaat .DE) (.mitgliedstaat .DE) (.drittstaat "CH") = true ∧
    -- Drittlands-Verkaufsstelle bei Emittent und Acquirer in verschiedenen MS → grenzüberschreitend:
    istGrenzueberschreitendArt2Nr8 (.mitgliedstaat .DE) (.mitgliedstaat .FR) (.drittstaat "CH") = true ∧
    istInlaendischArt2Nr9 (.mitgliedstaat .DE) (.mitgliedstaat .FR) (.drittstaat "CH") = false := by
  decide

/-- **EuGH *American Express* (Rs. C-304/16, `62016CJ0304`) & Art. 1 Abs. 5 Satz 2 (3-%-Grenze und
    Stichtag `9. Dezember 2018`):**
    1. Ein Drei-Parteien-System mit nicht-emittierendem Co-Branding-Partner gilt nach EuGH C-304/16
       als Vier-Parteien-System (Divergenz zur historischen Gegenlesart).
    2. **Zweiseitige Marktanteilskante (`300` vs. `301` von `10_000`, d. h. exakt `3,00 %` vs.
       `3,01 %`)** am `20181209`: bei `300` greift die Befreiung (Kapitel II = `.nein`), bereits
       bei `301` greift Kapitel II (`.ja`).
    3. **Zweiseitige Stichtagskante (`20181209` vs. `20181210`)**: ab dem 10. Dezember 2018 ist
       die 3-%-Ausnahme endgültig erloschen — Kapitel II gilt auch bei nur `1 %` Marktanteil!
    4. **Grenzüberschreitende Vorgänge** waren auch vor dem `20181209` nie von der 3-%-Ausnahme
       befreit (`.ja`).
    5. Ist `msBefreiungArt1Abs5Gewaehrt` ungeklärt (`none`, Standardwert ohne versteckten
       `some false`-Default), liefert das Modell am `20181209` bei `≤ 3 %` ehrlich `.offen`. -/
theorem art1_abs5_amex_3prozent_und_stichtagskante :
    let fall : DatumZahl → Nat → Staat → Option Bool → GeltungsAnfrageIFReg :=
      fun d anteil pos msBefr =>
      { emittentStaat := .mitgliedstaat .DE
        acquirerStaat := .mitgliedstaat .DE
        verkaufsstelleStaat := pos
        istKartengebundenerVorgangKeinSepa := true
        begrenztesInstrument := .keines
        verfahren := .dreiParteienMitCoBrandingPartner false
        transaktion := .verbraucherKreditkarte
        msBefreiungArt1Abs5Gewaehrt := msBefr
        jahreswertSystemInMs := anteil
        jahreswertGesamtInMs := 10_000
        stichtag := d }
    -- Divergenz EuGH C-304/16 vs. historische Gegenlesart nach Auslaufen der Übergangsfrist:
    kapitelIIAnwendbar .eughC304_16Verbindlich (fall 20260501 100 (.mitgliedstaat .DE) (some true)) = .ja ∧
    kapitelIIAnwendbar .historischNurBeiEmittent (fall 20260501 100 (.mitgliedstaat .DE) (some true)) = .nein ∧
    -- Exakte 3-%-Marktanteilskante am 9. 12. 2018 (300/10_000 = 3,00 % vs. 301/10_000 = 3,01 %):
    kapitelIIAnwendbar .eughC304_16Verbindlich (fall 20181209 300 (.mitgliedstaat .DE) (some true)) = .nein ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich (fall 20181209 301 (.mitgliedstaat .DE) (some true)) = .ja ∧
    -- Exakte Stichtagskante 9. 12. 2018 vs. 10. 12. 2018:
    kapitelIIAnwendbar .eughC304_16Verbindlich (fall 20181210 100 (.mitgliedstaat .DE) (some true)) = .ja ∧
    -- Grenzüberschreitend: auch am 9. 12. 2018 bei 1 % Marktanteil NICHT befreit:
    kapitelIIAnwendbar .eughC304_16Verbindlich (fall 20181209 100 (.mitgliedstaat .FR) (some true)) = .ja ∧
    -- Ehrliches .offen bei unbekannter MS-Befreiung (msBefreiungArt1Abs5Gewaehrt = none):
    kapitelIIAnwendbar .eughC304_16Verbindlich (fall 20181209 300 (.mitgliedstaat .DE) none) = .offen := by
  decide

/-- Art. 1 Abs. 3 Buchst. a–c & Art. 2 Nr. 6 (Kapitel-II-Ausnahmen und strenge Firmenkarten-Kriterien):
    * Echte Firmenkarte (alle drei Kriterien des Art. 2 Nr. 6 erfüllt), Bargeldabhebung und echtes
      Drei-Parteien-System sind von Kapitel II ausgenommen (`.nein`).
    * Wird eine an ein Unternehmen ausgegebene Karte **nicht** direkt vom Unternehmenskonto
      abgebucht (`direktAbbuchungVomGeschaeftsOderDienstkonto = some false`), fehlt ein
      Tatbestandsmerkmal des Art. 2 Nr. 6 — sie unterliegt **Kapitel II** (`.ja`)!
    * Ist die Nutzungsbeschränkung auf geschäftliche Ausgaben ungeklärt (`none`), bleibt das
      Ergebnis ehrlich `.offen`! -/
theorem art1_abs3_ausnahmen_und_firmenkarte_kriterien :
    let basis : KartenzahlverfahrenTyp → TransaktionsKategorie → GeltungsAnfrageIFReg :=
      fun verf tx =>
      { emittentStaat := .mitgliedstaat .DE
        acquirerStaat := .mitgliedstaat .FR
        verkaufsstelleStaat := .mitgliedstaat .FR
        istKartengebundenerVorgangKeinSepa := true
        begrenztesInstrument := .keines
        verfahren := verf
        transaktion := tx
        stichtag := 20260501 }
    let echteFirma : FirmenkarteMerkmale := ⟨true, some true, some true⟩
    let ohneDirektabbuchung : FirmenkarteMerkmale := ⟨true, some true, some false⟩
    let ungeklaerteFirma : FirmenkarteMerkmale := ⟨true, none, some true⟩
    kapitelIIAnwendbar .eughC304_16Verbindlich (basis .vierParteien (.firmenkarteKandidat echteFirma)) = .nein ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich (basis .vierParteien (.firmenkarteKandidat ohneDirektabbuchung)) = .ja ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich (basis .vierParteien (.firmenkarteKandidat ungeklaerteFirma)) = .offen ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich (basis .vierParteien .bargeldabhebungAtmOderSchalter) = .nein ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich (basis .dreiParteienRein .verbraucherKreditkarte) = .nein := by
  decide

/-- **Exakte zweiseitige Obergrenzen-Kanten (Art. 3 Abs. 1 Debit `0,2 %` & Art. 4 Kredit `0,3 %`):**
    Bei einem Transaktionswert von `100,00 EUR` (`100_000 ZehntelCent`):
    * Debitkarte (Art. 3 Abs. 1): `200 ZehntelCent` (`0,20 EUR`) zulässig, `201 ZehntelCent`
      (`0,201 EUR`) unzulässig!
    * Kreditkarte (Art. 4): `300 ZehntelCent` (`0,30 EUR`) zulässig, `301 ZehntelCent`
      (`0,301 EUR`) unzulässig!
    * Bei `1,00 EUR` (`1_000 ZehntelCent`): Debit `2` vs. `3 ZehntelCent`, Kredit `3` vs. `4`. -/
theorem art3_art4_exakte_obergrenzen_kanten :
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus false 20260501 .standardUnionArt3Abs1 200 100_000 = true ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus false 20260501 .standardUnionArt3Abs1 201 100_000 = false ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus false 20260501 .standardUnionArt3Abs1 2 1_000 = true ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus false 20260501 .standardUnionArt3Abs1 3 1_000 = false ∧
    kreditInterbankenentgeltZulaessigArt4 false none 300 100_000 = true ∧
    kreditInterbankenentgeltZulaessigArt4 false none 301 100_000 = false ∧
    kreditInterbankenentgeltZulaessigArt4 false none 3 1_000 = true ∧
    kreditInterbankenentgeltZulaessigArt4 false none 4 1_000 = false := by
  decide

/-- **Sprachdivergenz Art. 3 Abs. 2 Buchst. a (EN/FR „may impose / peuvent imposer“ vs. DE ohne
    zweites „können“):**
    Legt ein Mitgliedstaat für inländische Debitkartentransaktionen eine niedrigere Quote von
    `0,1 %` (`10 bp`) **ohne** zusätzlichen festen Höchstbetrag (`festbetragMax = none`) fest, so
    ist diese Option unter der EN/FR-Artikeltextlesart zulässig (`true` — ein Entgelt von
    `150 ZehntelCent` auf `100 EUR` verstößt dagegen: `false`), während sie unter einer streng
    kumulativen deutschen Wortlautlesart nicht als gültige Abs.-2(a)-Option anerkannt würde! -/
theorem divergenz_art3_abs2a_de_vs_en_fr :
    let opt := NationaleDebitOption.niedrigereQuoteArt3Abs2a 10 none
    nationaleDebitOptionZulaessig .enFrFestbetragOptional 20260501 opt = true ∧
    nationaleDebitOptionZulaessig .deWortlautFestbetragErforderlich 20260501 opt = false ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus true 20260501 opt 150 100_000 = false ∧
    debitInterbankenentgeltZulaessigArt3 .deWortlautFestbetragErforderlich .additivPlus true 20260501 opt 150 100_000 = true := by
  decide

/-- **Art. 3 Abs. 2 Buchst. b (dauerhafte `0,05 EUR`-Option, 25-EUR-Kreuzungspunkt &
    Lesarten-Divergenz zu „kombiniert“ bei `50 + 200 = 250 ZehntelCent` auf `100 EUR`):**
    1. Exakte Festbetragskante: `50 ZehntelCent` (`0,05 EUR`) zulässig, `51 ZehntelCent`
       (`0,051 EUR`) unzulässig.
    2. **25-EUR-Kreuzungspunkt (`25_000 ZehntelCent`):** Exakt bei `25,00 EUR` entspricht der
       Festbetrag `0,05 EUR` der Quote `0,2 %` (`50 * 10_000 = 20 * 25_000`). Bei einem
       Kleinbetrag von `10,00 EUR` (`10_000 ZehntelCent`) erlaubt die nationale Pauschale von
       `0,05 EUR` (`50 ZehntelCent`, effektiv `0,5 %`) das 2,5-Fache der Unionsobergrenze von
       `0,2 %` (`20 ZehntelCent`).
    3. Bei Kombination mit `0,2 %` (Satz 2) muss die jährliche Gesamtsumme des Systems `≤ 0,2 %`
       des jährlichen Gesamttransaktionswerts einhalten (`2_000` vs. `2_001` bei `1_000_000`).
    4. **Lesarten-Divergenz zu „kombiniert“ (`LesartArt3Abs2bKombination`) bei `100,00 EUR`
       (`100_000 ZehntelCent`), beidseitig:**
       * Unter `.alternativOder`: Kante bei `200` (`true`) vs. `201` (`false`); `250 ZehntelCent`
         (`50 + 200`) ist unzulässig (`false`).
       * Unter `.additivPlus` (ErwG 22 Satz 3): Kante bei `250` (`50 + 200`, `true`) vs. `251`
         (`false`)! -/
theorem art3_abs2b_festbetrag_5cent_und_25eur_kreuzung :
    let rein5Cent := NationaleDebitOption.festbetragOderKombiArt3Abs2b 50 none 0 0
    let rein51Unzulaessig := NationaleDebitOption.festbetragOderKombiArt3Abs2b 51 none 0 0
    let kombiOk := NationaleDebitOption.festbetragOderKombiArt3Abs2b 50 (some 20) 2_000 1_000_000
    let kombiUeber := NationaleDebitOption.festbetragOderKombiArt3Abs2b 50 (some 20) 2_001 1_000_000
    -- Exakte 0,05-EUR-Grenze:
    nationaleDebitOptionZulaessig .enFrFestbetragOptional 20260501 rein5Cent = true ∧
    nationaleDebitOptionZulaessig .enFrFestbetragOptional 20260501 rein51Unzulaessig = false ∧
    -- Kreuzungspunkt 25,00 EUR (50 ZehntelCent = 0,2 % von 25,00 EUR):
    haeltQuoteEin 50 25_000 20 = true ∧
    haeltQuoteEin 50 24_999 20 = false ∧
    -- Bei 10,00 EUR (10_000 ZehntelCent): 5 Cent erlaubt unter Abs. 2(b), verboten unter Abs. 1!
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus true 20260501 rein5Cent 50 10_000 = true ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus true 20260501 .standardUnionArt3Abs1 50 10_000 = false ∧
    -- Kombination Satz 2: exakte Jahresgesamtsummenkante (2_000 vs. 2_001 auf 1_000_000):
    nationaleDebitOptionZulaessig .enFrFestbetragOptional 20260501 kombiOk = true ∧
    nationaleDebitOptionZulaessig .enFrFestbetragOptional 20260501 kombiUeber = false ∧
    -- Lesarten-Divergenz „kombiniert“ bei 100 EUR (50 + 200 = 250 ZehntelCent), beidseitig:
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .alternativOder true 20260501 kombiOk 200 100_000 = true ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .alternativOder true 20260501 kombiOk 201 100_000 = false ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .alternativOder true 20260501 kombiOk 250 100_000 = false ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus true 20260501 kombiOk 250 100_000 = true ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus true 20260501 kombiOk 251 100_000 = false := by
  decide

/-- **Art. 3 Abs. 3 (Befristung des gewichteten Jahresdurchschnitts bis zum `9. Dezember 2020`):**
    Am `20201209` ist ein gewichteter Jahresdurchschnitt von `0,2 %` für inländische Debitkarten
    noch zulässig (`true`, sodass eine Einzeltransaktion mit `0,5 %` gedeckt sein kann); ab dem
    `20201210` ist die Option erloschen (`false`) und es greift zwingend die Transaktionsobergrenze
    von `0,2 %` nach Art. 3 Abs. 1! -/
theorem art3_abs3_gewichteter_durchschnitt_stichtagskante :
    let opt := NationaleDebitOption.gewichteterDurchschnittArt3Abs3 20 2_000 1_000_000
    nationaleDebitOptionZulaessig .enFrFestbetragOptional 20201209 opt = true ∧
    nationaleDebitOptionZulaessig .enFrFestbetragOptional 20201210 opt = false ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus true 20201209 opt 50 10_000 = true ∧
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus true 20201210 opt 50 10_000 = false ∧
    -- Grenzüberschreitend war Art. 3 Abs. 3 auch vor dem 9. 12. 2020 niemals anwendbar:
    debitInterbankenentgeltZulaessigArt3 .enFrFestbetragOptional .additivPlus false 20201209 opt 50 10_000 = false := by
  decide

/-- **Art. 16 Abs. 1–2 (Universalkarten: `30-%`-Option und Stichtag `9. Dezember 2016`):**
    Am `20161209` dürfen bis zu `3_000 bp` (`30 %`) als Kreditkarte behandelt werden (`.ja`),
    `3_001 bp` nicht mehr (`.nein`); ab dem `20161210` gilt ausnahmslos das Debitkartenregime
    (`.nein`). -/
theorem art16_universalkarten_stichtag_und_30prozent_kante :
    universalkarteWieKreditkarteArt16 20161209 (some true) 3_000 = .ja ∧
    universalkarteWieKreditkarteArt16 20161209 (some true) 3_001 = .nein ∧
    universalkarteWieKreditkarteArt16 20161210 (some true) 3_000 = .nein ∧
    universalkarteWieKreditkarteArt16 20161209 none 3_000 = .offen := by
  decide

/-- **Art. 3 Abs. 5 Satz 2 (Meldefrist vor dem `1. März`):** `228`/`229` fristgerecht (`true`),
    `301` (1. März) bereits verspätet (`false`). -/
theorem art3_abs5_meldefrist_vor_1maerz :
    meldungVor1MaerzFristgerechtArt3Abs5 228 = true ∧
    meldungVor1MaerzFristgerechtArt3Abs5 229 = true ∧
    meldungVor1MaerzFristgerechtArt3Abs5 301 = false := by
  decide

/-- **Struktureller Vergleichssatz zu EuGH Rs. C-549/23 vom 16. 4. 2026 (`62023CJ0549`, Tenor 4 —
    Abzugsverbot für gezahlte Händlerentgelte vs. verworfene Abzugsrechnung):**
    1. Für beliebige `NettoverguetungDaten` führt die in Tenor 4 verworfene Abzugsrechnung
       (`gegenlesartAbzugHaendlerentgelt`) stets zu einer höchstens gleich hohen Nettovergütung wie
       die verbindliche Berechnung nach Tenor 4 (`eughC549_23KeinAbzug`).
    2. Sobald die verbleibende positive Nettovergütung (`erhaltene > monetaere + nichtMonetaere`)
       mit einem positiven gezahlten Händlerentgelt (`gezahlteHaendlerentgelte > 0`) zusammentrifft,
       senkt die fehlerhafte Abzugsrechnung die Nettovergütung **strikt** ab (`<`), während das
       Abzugsverbot nach Tenor 4 den ungekürzten Betrag erhält. -/
theorem art5_c549_23_haendlerentgelt_abzugsverbot_vergleich (n : NettoverguetungDaten) :
    berechneNettoverguetungBetrag .gegenlesartAbzugHaendlerentgelt n ≤
      berechneNettoverguetungBetrag .eughC549_23KeinAbzug n ∧
    (n.gezahlteHaendlerentgelte > 0 →
      n.gezahlteMonetaereVerguetungen + n.nichtMonetaereLeistungenWert <
        n.erhalteneZahlungenRabatteAnreize →
      berechneNettoverguetungBetrag .gegenlesartAbzugHaendlerentgelt n <
        berechneNettoverguetungBetrag .eughC549_23KeinAbzug n) := by
  constructor
  · simp [berechneNettoverguetungBetrag]
    omega
  · intro hPos hNetto
    simp [berechneNettoverguetungBetrag]
    dsimp [ZehntelCent] at hPos hNetto ⊢
    omega

/-- **Befund- und Rechtsprechungssatz zu Art. 4 und 5 i. V. m. Art. 2 Nr. 10 und 11 (EuGH Rs.
    C-549/23 vom 16. 4. 2026, *American Express Europe u. a. / ACM*, `62023CJ0549`, Tenor 1–5):**
    Für eine Verbraucher-Kreditkartentransaktion über `100,00 EUR` (`100_000 ZehntelCent`, Grenze
    `30 bp = 300 ZehntelCent`, Einzeltransaktionsmodell) ohne explizites Interbankenentgelt (`0`),
    bei der ein nicht-emittierender Co-Branding-Partner `450 ZehntelCent` an Zahlungen/Anreizen
    erhält, `50 ZehntelCent` monetäre Vergütung zahlt und ein Händlerentgelt entrichtet:
    1. **Tenor 4 (echter Vergleich ohne vs. mit fehlerhaftem Händlerentgelt-Abzug):** Bei `500`
       ZehntelCent gezahltem Händlerentgelt ergibt die verbindliche Rechnung nach Tenor 4 eine
       Nettovergütung von `400 ZehntelCent` (`> 300` → `.nein`), während die verworfene
       Abzugsrechnung `0 ZehntelCent` (`.ja`) ergäbe; selbst bei exakt `100` vs. `99` ZehntelCent
       Händlerentgelt kippt nur die verworfene Abzugsrechnung über die `300`-Kante!
    2. **Divergenz Wortlaut vs. EuGH C-549/23 (Tenor 1–3):** Unter der verbindlichen
       EuGH-Auslegung (Tenor 1: „kann … betrachtet werden“; Tenor 2: Art. 4 und 5 i. V. m. Art. 2
       Nr. 10 und 11; Tenor 3: Anreiz für den Verbraucher) verstößt die Vergütung gegen die
       `0,3-%`-Obergrenze (`.nein`), während sie unter dem engen Wortlaut („Emittent“) herausfiele
       (`.ja`)!
    3. **Abzug nicht-monetärer Leistungen (Tenor 5):** Erbringt der Co-Branding-Partner
       nicht-monetäre Leistungen im tatsächlichen wirtschaftlichen Wert von `100 ZehntelCent`, sinkt
       die Nettovergütung exakt auf `300 ZehntelCent` (`≤ 300` → `.ja`); bei `99 ZehntelCent`
       bleibt sie `301` (`> 300` → `.nein`)!
    4. Ist die Anreizwirkung für den Verbraucher (Tenor 3) ungeklärt (`none`), entscheidet das
       Modell ehrlich `.offen`! -/
theorem art5_c549_23_divergenz_und_abzugskante :
    let fall : ZehntelCent → ZehntelCent → Option Bool → NettoverguetungDaten :=
      fun nichtMon haendler zweck =>
      { empfaengerIstEmittent := false
        gleicherZweckOderAnreizwirkung := zweck
        erhalteneZahlungenRabatteAnreize := 450
        gezahlteMonetaereVerguetungen := 50
        nichtMonetaereLeistungenWert := nichtMon
        gezahlteHaendlerentgelte := haendler }
    -- 1. Tenor 4 (verbindliches Abzugsverbot vs. verworfene Abzugsrechnung für Händlerentgelt):
    berechneNettoverguetungBetrag .eughC549_23KeinAbzug (fall 0 500 (some true)) = 400 ∧
    berechneNettoverguetungBetrag .gegenlesartAbzugHaendlerentgelt (fall 0 500 (some true)) = 0 ∧
    gesamtentgeltKonformArt5 .eughC549_23Verbindlich .eughC549_23KeinAbzug 0 100_000 30 (fall 0 500 (some true)) = .nein ∧
    gesamtentgeltKonformArt5 .eughC549_23Verbindlich .gegenlesartAbzugHaendlerentgelt 0 100_000 30 (fall 0 500 (some true)) = .ja ∧
    gesamtentgeltKonformArt5 .eughC549_23Verbindlich .gegenlesartAbzugHaendlerentgelt 0 100_000 30 (fall 0 99 (some true)) = .nein ∧
    gesamtentgeltKonformArt5 .eughC549_23Verbindlich .gegenlesartAbzugHaendlerentgelt 0 100_000 30 (fall 0 100 (some true)) = .ja ∧
    -- 2. Divergenz EuGH C-549/23 (Tenor 1–3) vs. enger Wortlaut „Emittent“:
    gesamtentgeltKonformArt5 .wortlautArt5NurEmittent .eughC549_23KeinAbzug 0 100_000 30 (fall 0 500 (some true)) = .ja ∧
    -- 3. Exakte Abzugskante nicht-monetärer Leistungen nach Tenor 5 (99 vs. 100 ZehntelCent):
    gesamtentgeltKonformArt5 .eughC549_23Verbindlich .eughC549_23KeinAbzug 0 100_000 30 (fall 99 500 (some true)) = .nein ∧
    gesamtentgeltKonformArt5 .eughC549_23Verbindlich .eughC549_23KeinAbzug 0 100_000 30 (fall 100 500 (some true)) = .ja ∧
    -- 4. Ehrliches .offen bei ungeklärter Anreizwirkung für den Verbraucher (Tenor 3):
    gesamtentgeltKonformArt5 .eughC549_23Verbindlich .eughC549_23KeinAbzug 0 100_000 30 (fall 0 500 none) = .offen := by
  decide

end EuLawLean.Interbankenentgelte
