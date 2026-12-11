import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Wohnimmobilienkredit-Richtlinie (MCD): Geltungsbereich, Kopplungsverbot, ESIS-Merkblatt und effektiver Jahreszins (Art. 1–4, 10–17, Anhänge I–II RL 2014/17/EU)

Rechtsakt: Richtlinie 2014/17/EU des Europäischen Parlaments und des Rates vom 4. Februar 2014 über
Wohnimmobilienkreditverträge für Verbraucher und zur Änderung der Richtlinien 2008/48/EG und
2013/36/EU und der Verordnung (EU) Nr. 1093/2010 (ABl. L 60 vom 28. 2. 2014, S. 34), konsolidierte
Fassung vom 30. 12. 2023 (`02014L0017-20231230`, einschließlich der Änderungen durch die
Referenzwerte-VO (EU) 2016/1011 und die Kreditdienstleister-RL (EU) 2021/2167 sowie der
deutschsprachigen Berichtigungen ABl. L 47 vom 20. 2. 2015, S. 34 [`32014L0017R(01)`] und
ABl. L 246 vom 23. 9. 2015, S. 11 [`32014L0017R(03)`]); ergänzend Amtsblatt-Erstfassung
(`32014L0017`) ausschließlich für Erwägungsgründe.

Sprach-, Berichtigungs- und Rechtsprechungsbefunde in Kapitel 1–5 (`02014L0017-20231230`,
abgeglichen gegen EN und FR):
* **Übersetzungsfehler in Art. 3 Abs. 2 Buchst. a Ziff. i DE (Immobilienverzehrkreditverträge):**
  Die deutsche Fassung beschreibt die Leistung des Kreditgebers als „pauschale oder regelmäßige
  Zahlungen leistet oder andere Formen der **Kredittilgung** vornimmt“, während EN („other forms of
  **credit disbursement**“) und FR („d’autres formes de **versements de crédit**“, Plural)
  zutreffend die **Kreditauszahlung** durch den Kreditgeber meinen.
* **Auslassung in Art. 12 Abs. 2 Buchst. a DE („eröffnen“ vs. „open or maintain“ / „d’ouvrir ou de
  tenir“):** Während EN („open or maintain a payment or a savings account“) und FR („d’ouvrir ou de
  tenir un compte de paiement ou d’épargne“) neben der Kontoeröffnung ausdrücklich auch die laufende
  **Kontoführung** als zulässige nationale Kopplungsausnahme benennen (entsprechend Art. 12 Abs. 2
  Buchst. b DE „erwerben oder zu behalten“), nennt Art. 12 Abs. 2 Buchst. a DE nur „zu eröffnen“.
  Dies wird explizit über `LesartArt12Abs2aKontofuehrung` modelliert. Zudem enthält Art. 12 Abs. 2
  DE das Grammatikversehen „dass Kreditgeber … verlangen kann“.
* **EuGH, Urt. v. 15. 10. 2020, C-778/18, *AFUB* (Association française des usagers de banques),
  ECLI:EU:C:2020:831, Tenor Nr. 1 & Rn. 60–62:** Art. 12 Abs. 2 Buchst. a steht einer nationalen
  Regelung entgegen, die es erlaubt, den Verbraucher im Gegenzug für einen individuellen Vorteil zu
  verpflichten, **sämtliche** Arbeitseinkünfte unabhängig von Höhe, Fälligkeiten und Laufzeit des
  Kredits auf ein Konto beim Kreditgeber fließen zu lassen. Unionsrechtlich setzt *AFUB* jedoch
  **keine** pauschale 10-Jahres-Höchstgrenze (die 10 Jahre stammten aus dem französischen Dekret);
  entscheidend ist die **Erforderlichkeit** für den Sicherungs- bzw. Rückzahlungszweck (Rn. 60–62),
  unter deren Voraussetzung eine Bindung bis zur Kreditlaufzeit (vorbehaltlich einer engeren
  nationalen Höchstdauer) zulässig ist. Umgekehrt genügt die bloße Beschränkung auf einen Teil des
  Einkommens ohne Erforderlichkeit noch nicht für die Zulässigkeit.
* **EuGH, Urt. v. 27. 2. 2025, C-85/24, *VKI / BAWAG*, ECLI:EU:C:2025:112:** Nach Art. 13 Abs. 1
  Buchst. g genügt in den allgemeinen Informationen ein einziges repräsentatives Beispiel auch dann,
  wenn der Kreditgeber mehrere Produktvarianten (besichert/unbesichert, fest/variabel/gemischt)
  anbietet.
* **Berichtigungen `R(01)` und `R(03)`:** Die Dezimalstellenregel in Anhang I Abschnitt I Anmerkung d
  („auf eine Dezimalstelle genau“ → berichtigt auf „auf **mindestens** eine Dezimalstelle genau“)
  stammt aus **`32014L0017R(01)`** (ABl. L 47 vom 20. 2. 2015, S. 34). **`32014L0017R(03)`**
  (ABl. L 246 vom 23. 9. 2015, S. 11) berichtigt demgegenüber **Erwägungsgrund 26** sowie den
  ESIS-Verweis in Anhang II Teil B von **Art. 17 Abs. 4 auf Art. 17 Abs. 5**.
* **Veraltete Rechtsaktsverweise in Art. 3, 4 und 14 sowie Fehlverweis in Anhang II Teil B:**
  Art. 3 Abs. 3 Buchst. a & e sowie Art. 4 Nr. 1, 12, 13, 14, 16 und 18 verweisen auf die zum
  20. 11. 2026 aufgehobene RL 2008/48/EG (gesetzlich umgeleitet über Art. 47 UAbs. 4 & Anhang IV
  RL (EU) 2023/2225, für Art. 3 Abs. 3 Buchst. a auf Art. 8, Art. 10 Abs. 1, 3 und 5–9, Art. 12
  Abs. 1 Buchst. a–c und Abs. 2 sowie Anhänge I–II CCD2 — ohne Art. 11); Art. 14 Abs. 6 UAbs. 6,
  Abs. 7 und Abs. 10 sowie Anhang II Teil B verweisen
  auf die zum 19. 6. 2026 aufgehobene RL 2002/65/EG (umgeleitet auf Kap. IIIa VRRL RL 2011/83/EU über
  Art. 3 RL (EU) 2023/2673; zu dem redaktionellen Fehlverweis auf „Art. 3 Abs. 3 Buchst. g“
  RL 2002/65/EG in Anhang II Teil B Abschnitt 14 Nr. 2 vgl. `DurchsetzungUndVerbraucherkreditBruecken`).

Modelliert:
* **Art. 2 Abs. 1–2:** Mindestharmonisierung als Grundsatz bei strikter Vollharmonisierung für das
  ESIS-Merkblatt (Art. 14 Abs. 2, Anhang II Teil A) und die Effektivzinsberechnung (Art. 17 Abs. 1–5,
  7–8, Anhang I).
* **Art. 3 Abs. 1–5 & Art. 4 Nr. 1–3, 13, 15, 23, 25–28:** Verbraucherbegriff inkl. Dual-Use nach
  ErwG 12; positiver Anwendungsbereich (Grundpfandsicherheit an Wohnimmobilien unabhängig vom Zweck
  sowie Eigentumserwerb oder -erhalt an Grundstücken/Gebäuden); sämtliche zwingenden Bereichsausnahmen
  Art. 3 Abs. 2 Buchst. a–f (mit exakter `1`-Monats-Grenze für Überziehungskredite in Buchst. d und
  Rückausnahme für grundpfandrechtlich besicherte Stundungen in Buchst. f) sowie fakultative
  mitgliedstaatliche Ausnahmen Art. 3 Abs. 3 Buchst. a–e (einschließlich `12`-Monats-Grenze für
  befristete Überbrückungsdarlehen nach Art. 4 Nr. 23).
* **Art. 10–11 & 13:** Redlichkeits- und Irreführungsverbot in der Werbung, Standardinformationen
  bei Zins- oder Kostennennung, allgemeine Informationen einschl. Referenzwertangabe nach Art. 13 Abs. 1
  Buchst. ea (VO (EU) 2016/1011) und repräsentatives Einzelbeispiel nach EuGH C-85/24 (*VKI/BAWAG*).
* **Art. 12 Abs. 1–4:** Grundsatzverbot von Kopplungsgeschäften bei Zulassung von
  Bündelungsgeschäften (Abs. 1), Ausnahmen nach Abs. 2 Buchst. a–c (einschl. *AFUB* C-778/18 und
  Sprachlesart `LesartArt12Abs2aKontofuehrung`), Nutzen-Ausnahme für Produkte nach dem `20. 3. 2014`
  (Abs. 3) sowie zwingende Akzeptanz gleichwertiger Versicherungen anderer Anbieter (Abs. 4).
* **Art. 14–16 & Anhang II:** ESIS-Merkblatt bei verbindlichem Angebot (Abs. 2–4), Alt-Merkblatt-
  Übergang bis `21. 3. 2019` (Abs. 5), mindestens **`7`-tägige** Bedenkzeit/Widerrufsfrist mit
  nationalem Optionsmodell (Abs. 6 UAbs. 1–2), Verbindlichkeit des Angebots und Annahmerecht bei
  Bedenkzeit (UAbs. 3), **`10`-Tage-Obergrenze** für nationale Annahmesperren (UAbs. 4),
  Aushändigung/Angebot des Vertragsentwurfs (Abs. 11) sowie angemessene Erläuterungen (Art. 16).
* **Art. 17 & Anhang I:** Kontokosteneinbeziehung (Abs. 2), **`5`-Jahres-Schwelle** für mehrjährige
  Anfangs-Festzinsperioden mit Neuverhandlung (Abs. 5 & Abs. 6 Satz 4), Warnhinweis bei ungedeckeltem
  variablem Zinssatz (Abs. 6 Satz 3), Rundungsregel auf mindestens eine Dezimalstelle (Anhang I
  Abschnitt I Anm. d) sowie fiktive Kreditobergrenzen **`170 000 EUR`** vs. **`1 500 EUR`**
  (Anhang I Abschnitt II Buchst. f).

Lesarten:
* `LesartArt12Abs2aKontofuehrung`: Zur Sprachabweichung zwischen DE („ein Zahlungs- oder ein
  Sparkonto zu eröffnen“) und EN/FR („open or maintain“ / „d’ouvrir ou de tenir“) in Art. 12 Abs. 2
  Buchst. a bei einer laufenden Pflicht zur Kontoführung:
  - `.euEinheitlichEnFrInklFuehrung`: Einheitliche Auslegung im Einklang mit EN/FR und EuGH *AFUB*
    C-778/18 — Art. 12 Abs. 2 Buchst. a umfasst Eröffnung **und** laufende Führung.
  - `.deWortlautNurEroeffnung`: Strenger deutscher Wortlaut — erfasst nur die Eröffnung, nicht die
    laufende Kontoführungspflicht.

Nicht modelliert:
* Numerische Lösung der impliziten Barwertgleichung des effektiven Jahreszinses (Anhang I Abschnitt I)
  — nur die gesetzlichen Einbeziehungs-, Schwellen-, Annahme- und Rundungsregeln werden exakt in
  Ganzzahl-Arithmetik abgebildet.
* Vollständige Einzelprüfung sämtlicher 15 Abschnitte des ESIS-Musters (Anhang II Teil A/B) sowie
  der Detailangaben für Kreditvermittler (Art. 15) und Beratungsdienstleistungen (Art. 22).
* Unbestimmte Rechtsbegriffe („klarer Nutzen für die Verbraucher“, „gleichwertige Garantieleistung“,
  „angemessene Erläuterungen“, „erhebliche Erhöhung“) werden ehrlich über `Option Bool` modelliert
  und liefern bei `none` stets `Ergebnis.offen`.
-/

namespace EuLawLean.Wohnimmobilienkredit

open EuLawLean

/-- Richtlinie 2014/17/EU über Wohnimmobilienkreditverträge für Verbraucher (MCD) in der
    konsolidierten Fassung vom 30. 12. 2023. -/
def wohnimmobilienkreditRL : Rechtsakt where
  celex := "02014L0017-20231230"
  kurz := "Wohnimmobilienkredit-RL (MCD)"
  titel := "Richtlinie 2014/17/EU über Wohnimmobilienkreditverträge für Verbraucher"
  fassung := "Konsolidierte Fassung vom 30. 12. 2023 inkl. VO (EU) 2016/1011, RL (EU) 2021/2167 sowie Berichtigungen R(01) und R(03); Erwägungsgründe aus Erstfassung 32014L0017"

/-- Kalenderdatum als Ganzzahl `JJJJMMTT` (z. B. `20160321` für den 21. März 2016). -/
abbrev DatumZahl := Nat

/-- Geldbetrag exakt in Eurocent (keine Gleitkommazahlen). -/
abbrev Cent := Nat

/-- Prozentsatz exakt in Basispunkten (`100` Bp = `1,00 %`, `2000` Bp = `20,00 %`). -/
abbrev Basispunkte := Nat

/-- Verlustfreie Konvertierung von `Bool` nach `Ergebnis`. -/
def vonBool : Bool → Ergebnis
  | true => .ja
  | false => .nein

/-- Ehrliche Konvertierung eines optionalen Wahrheitswerts ohne versteckten Standardwert. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Dreiwertige Konjunktion. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-! ## Gesetzliche Frist-, Schwellen- und Stichtagskonstanten (Kapitel 1–5 & Anhang I) -/

/-- Art. 3 Abs. 2 Buchst. d: Höchstlaufzeit ausgenommener Überziehungsmöglichkeiten — **1 Monat**. -/
def maxUeberziehungMonateArt3Abs2d : Nat := 1

/-- Art. 4 Nr. 23: Höchstlaufzeit befristeter Überbrückungsdarlehen (fakultative Ausnahme nach
    Art. 3 Abs. 3 Buchst. d) — **12 Monate**. -/
def maxUeberbrueckungMonateArt4Nr23 : Nat := 12

/-- Art. 12 Abs. 3 Satz 2: Stichtag für die Nutzen-Ausnahme bei Kopplungsgeschäften —
    **20. März 2014** (`> 20140320`, d. h. erst Produkte, die *nach* dem 20. 3. 2014 vertrieben
    werden). -/
def stichtagKopplungNutzenAusnahmeArt12Abs3 : DatumZahl := 20140320

/-- Art. 14 Abs. 5: Stichtag für bereits eingeführte vergleichbare nationale Informationsblätter
    (vor dem **20. März 2014**) und deren Übergangsenddatum (**21. März 2019**). -/
def stichtagAltMerkblattEinfuehrungArt14Abs5 : DatumZahl := 20140320
def stichtagAltMerkblattEndeArt14Abs5 : DatumZahl := 20190321

/-- Art. 14 Abs. 6 UAbs. 1: Unionsrechtliche Mindestfrist für Bedenkzeit vor Vertragsschluss,
    Widerrufsrecht nach Vertragsschluss oder eine Kombination aus beidem — **7 Tage**. -/
def mindestBedenkOderWiderrufsTageArt14Abs6 : Nat := 7

/-- Art. 14 Abs. 6 UAbs. 4: Unionsrechtliche Höchstdauer einer mitgliedstaatlichen Annahmesperre
    zu Beginn der Bedenkzeit — **10 Tage**. -/
def maxAnnahmesperreTageArt14Abs6 : Nat := 10

/-- Art. 17 Abs. 5 & Abs. 6 Satz 4: Mindestdauer der anfänglichen Festzinsperiode bei anschließender
    Neuverhandlung für die Sonderberechnung des Beispiel-Effektivzinses — **5 Jahre**. -/
def anfangsFestzinsSchwelleJahreArt17 : Nat := 5

/-- Anhang I Abschnitt II Buchst. f: Fiktive Kreditobergrenze mangels Vereinbarung für
    Wohnimmobilienkredite — **170 000,00 EUR** (`17 000 000` Cent). -/
def fiktiveObergrenzeImmobilienCentAnhangI : Cent := 17000000

/-- Anhang I Abschnitt II Buchst. f Satz 2: Fiktive Kreditobergrenze für sonstige erfasste Kredite
    ohne Immobilienerwerbszweck, Überziehungsmöglichkeiten, Debit- oder Kreditkarten —
    **1 500,00 EUR** (`150 000` Cent). -/
def fiktiveObergrenzeSonstigeCentAnhangI : Cent := 150000

/-! ## Wörtliche Zitate (`02014L0017-20231230` und Erwägungsgründe aus `32014L0017`) -/

def erwg12_dualUse : Zitat := zitat "32014L0017" "ErwG 12"
  "Wird der Vertrag im Falle von Verträgen mit doppeltem Zweck jedoch teilweise für gewerbliche \
  oder berufliche Tätigkeit und teilweise für nichtgewerbliche oder nichtberufliche Zwecke \
  geschlossen und ist der gewerbliche oder berufliche Zweck im Gesamtzusammenhang des Vertrags \
  nicht von überwiegender Bedeutung, so sollte diese Person auch als Verbraucher betrachtet werden."

def erwg15_zweckunabhaengig : Zitat := zitat "32014L0017" "ErwG 15"
  "Sie sollte daher für grundpfandrechtlich besicherte Kredite, ungeachtet des Zwecks des Kredits, \
  für Refinanzierungsverträge oder andere Kreditverträge, die es einem Eigentümer oder \
  Miteigentümer ermöglichen, Rechte an einer Immobilie oder einem Grundstück zu behalten, und für \
  Kredite zum Erwerb einer Immobilie in einigen Mitgliedstaaten, einschließlich tilgungsloser \
  Kredite und — sofern die Mitgliedstaaten keine angemessene alternative Regelung eingeführt haben \
  — für Kredite zur Überbrückung des Zeitraums zwischen dem Kauf einer Immobilie und dem Verkauf \
  einer anderen, sowie für besicherte Kredite zur Renovierung von Wohnimmobilien gelten."

def erwg23_siebenTage : Zitat := zitat "32014L0017" "ErwG 23"
  "Angesichts der Bedeutung dieses Geschäfts ist es erforderlich, den Verbrauchern ausreichend \
  Zeit von mindestens sieben Tagen einzuräumen, damit sie die Auswirkungen prüfen können. Die \
  Mitgliedstaaten sollten die Flexibilität haben, diesen ausreichenden Zeitraum entweder in Form \
  einer Bedenkzeit vor Abschluss des Kreditvertrags oder einer Widerrufsfrist nach Abschluss des \
  Kreditvertrags bzw. einer Kombination dieser beiden Formen festzulegen."

def erwg25_kopplung : Zitat := zitat "32014L0017" "ErwG 25"
  "In der Regel sollten Kopplungsgeschäfte nicht zulässig sein, es sei denn, die gemeinsam mit dem \
  Kreditvertrag angebotene Finanzdienstleistung oder das gemeinsam mit dem Kreditvertrag \
  angebotene Finanzprodukt könnte nicht einzeln angeboten werden, da sie bzw. es fester Bestandteil \
  des Kredits ist, z. B. im Fall eines besicherten Überziehungskredits."

def art1 : Zitat := zitat "02014L0017-20231230" "Art. 1 (Hs. 1)"
  "Mit dieser Richtlinie wird ein gemeinsamer Rahmen zur Regelung bestimmter Aspekte der Rechts- \
  und Verwaltungsvorschriften der Mitgliedstaaten für mit Verbrauchern geschlossene \
  grundpfandrechtlich besicherte Kreditverträge oder andere Wohnimmobilienkreditverträge \
  festgelegt, wozu auch eine Verpflichtung gehört, vor der Gewährung eines Kredits eine \
  Kreditwürdigkeitsprüfung durchzuführen;"

def art2_1_2 : Zitat := zitat "02014L0017-20231230" "Art. 2 Abs. 1–2"
  "(1) Diese Richtlinie hindert die Mitgliedstaaten nicht daran, strengere Bestimmungen zum Zweck \
  des Verbraucherschutzes beizubehalten oder einzuführen, sofern diese Bestimmungen mit ihren \
  Pflichten nach dem Unionsrecht übereinstimmen. (2) Ungeachtet des Absatzes 1 dürfen die \
  Mitgliedstaaten keine Bestimmungen in ihrem nationalen Recht beibehalten oder einführen, die von \
  den Bestimmungen des Artikels 14 Absatz 2, des Anhangs II Teil A in Bezug auf einheitliche \
  vorvertragliche Informationen durch ein „Europäisches standardisiertes Merkblatt“ (European \
  Standardised Information Sheet, ESIS-Merkblatt) sowie des Artikels 17 Absätze 1 bis 5, Absatz 7 \
  und Absatz 8 sowie des Anhangs I in Bezug auf einen gemeinsamen, konsistenten unionsweiten \
  Standard für die Berechnung des effektiven Jahreszinses abweichen."

def art3_1 : Zitat := zitat "02014L0017-20231230" "Art. 3 Abs. 1"
  "(1) Diese Richtlinie gilt für a) Kreditverträge, die entweder durch eine Hypothek oder eine \
  vergleichbare Sicherheit, die in einem Mitgliedstaat gewöhnlich für Wohnimmobilien genutzt wird, \
  oder durch ein Recht an Wohnimmobilien besichert sind und b) Kreditverträge, die für den Erwerb \
  oder die Erhaltung von Eigentumsrechten an einem Grundstück oder einem bestehenden oder geplanten \
  Gebäude bestimmt sind."

def art3_2 : Zitat := zitat "02014L0017-20231230" "Art. 3 Abs. 2"
  "(2) Diese Richtlinie gilt nicht für a) Immobilienverzehrkreditverträge, bei denen der \
  Kreditgeber i) pauschale oder regelmäßige Zahlungen leistet oder andere Formen der Kredittilgung \
  vornimmt und damit im Gegenzug einen Betrag aus dem künftigen Erlös des Verkaufs einer \
  Wohnimmobilie erhält oder ein Recht an einer Wohnimmobilie erwirbt, und ii) erst dann eine \
  Rückzahlung fordert, wenn im Leben des Verbrauchers ein oder mehrere von den Mitgliedstaaten \
  festgelegte Ereignisse eintreten, außer der Verbraucher verstößt gegen die Vertragsbestimmungen, \
  was dem Kreditgeber erlaubt, den Kreditvertrag zu kündigen; b) Kreditverträge, die Arbeitnehmern \
  vom Arbeitgeber als Nebenleistung zinsfrei oder zu einem niedrigeren effektiven Jahreszins als \
  dem marktüblichen gewährt werden und die nicht der breiten Öffentlichkeit angeboten werden; c) \
  Kreditverträge ohne Zinsen und sonstige Gebühren außer denen, die unmittelbar auf den mit der \
  Besicherung des Kredits verbundenen Kosten beruhen; d) Kreditverträge in Form von \
  Überziehungsmöglichkeiten, bei denen der Kredit binnen eines Monats zurückzuzahlen ist; e) \
  Kreditverträge, die Ergebnis eines Vergleichs vor einem Richter oder einer anderen gesetzlich \
  befugten Stelle sind; f) Kreditverträge, die die unentgeltliche Stundung einer bestehenden \
  Forderung zum Gegenstand haben und nicht unter den Geltungsbereich von Absatz 1 Buchstabe a \
  fallen."

def art3_3 : Zitat := zitat "02014L0017-20231230" "Art. 3 Abs. 3"
  "(3) Die Mitgliedstaaten können beschließen, die folgenden Bestimmungen nicht anzuwenden: a) bei \
  Verbraucherkreditverträgen, die durch eine Hypothek oder eine vergleichbare Sicherheit, die in \
  einem Mitgliedstaat gewöhnlich für Wohnimmobilien genutzt wird, oder durch ein Recht an \
  Wohnimmobilien besichert sind und die nicht für den Erwerb oder die Erhaltung des Rechts an \
  Wohnimmobilien bestimmt sind, die Artikel 11 und 14 und Anhang II, sofern die Mitgliedstaaten \
  für diese Kreditverträge die Artikel 4 und 5 und die Anhänge II und III der Richtlinie \
  2008/48/EG anwenden; b) bei Kreditverträgen für den Erwerb einer Immobilie, in denen \
  festgehalten ist, dass die Immobilie zu keinem Zeitpunkt als Haus, Wohnung oder sonstige \
  Wohnstätte durch den Verbraucher oder ein Familienmitglied des Verbrauchers genutzt werden kann \
  und dass sie auf der Grundlage eines Mietvertrags als Haus, Wohnung oder sonstige Wohnstätte \
  genutzt werden soll, die vorliegende Richtlinie; c) bei Kreditverträgen, die Kredite zum \
  Gegenstand haben, die einem begrenzten Kundenkreis im Rahmen gesetzlicher Bestimmungen im \
  Gemeinwohlinteresse gewährt werden, sei es zinslos oder zu einem niedrigeren als dem \
  marktüblichen Sollzinssatz oder zu anderen, für den Verbraucher günstigeren als den \
  marktüblichen Bedingungen und zu Zinssätzen, die nicht über den marktüblichen Sollzinssätzen \
  liegen, die vorliegende Richtlinie; d) bei Überbrückungsdarlehen die vorliegende Richtlinie; e) \
  bei Kreditverträgen, bei denen es sich beim Kreditgeber um eine Organisation innerhalb des \
  Geltungsbereichs von Artikel 2 Absatz 5 der Richtlinie 2008/48/EG handelt, die vorliegende \
  Richtlinie."

def art4_1_3 : Zitat := zitat "02014L0017-20231230" "Art. 4 Nr. 1–3"
  "1. „Verbraucher“ einen Verbraucher im Sinne von Artikel 3 Buchstabe a der Richtlinie \
  2008/48/EG; 2. „Kreditgeber“ eine natürliche oder juristische Person, die in Ausübung ihrer \
  gewerblichen oder beruflichen Tätigkeit einen in den Geltungsbereich gemäß Artikel 3 fallenden \
  Kredit gewährt oder zu gewähren verspricht; 3. „Kreditvertrag“ einen Vertrag, bei dem ein \
  Kreditgeber einem Verbraucher einen in den Geltungsbereich gemäß Artikel 3 fallenden Kredit in \
  Form eines Zahlungsaufschubs, eines Darlehens oder einer sonstigen ähnlichen Finanzierungshilfe \
  gewährt oder zu gewähren verspricht;"

def art4_23_26_27 : Zitat := zitat "02014L0017-20231230" "Art. 4 Nr. 23–27"
  "23. „Überbrückungsdarlehen“ einen Kreditvertrag, der entweder keine feste Laufzeit hat oder \
  innerhalb von zwölf Monaten zurückzuzahlen ist und der vom Verbraucher zur Überbrückung des \
  Zeitraums während des Übergangs zu einer anderen finanziellen Vereinbarung für die Immobilie \
  genutzt wird; 24. „Eventualverpflichtung oder Garantie“ einen Kreditvertrag, der als Garantie \
  für ein anderes getrenntes, aber im Zusammenhang stehendes Geschäft dient und bei dem das mit \
  einer Immobilie besicherte Kapital nur in Anspruch genommen wird, wenn ein oder mehrere im \
  Vertrag angegebene Fälle eintreten; 25. „Kreditvertrag mit Wertbeteiligung“ einen Kreditvertrag, \
  bei dem das zurückzuzahlende Kapital auf einem vertraglich festgelegten Prozentsatz des Werts \
  der Immobilie zum Zeitpunkt der Rückzahlung oder Rückzahlungen des Kapitals beruht; 26. \
  „Kopplungsgeschäft“ das Angebot oder den Abschluss eines Kreditvertrags in einem Paket gemeinsam \
  mit anderen gesonderten Finanzprodukten oder -dienstleistungen, bei dem der Kreditvertrag nicht \
  separat von dem Verbraucher abgeschlossen werden kann; 27. „Bündelungsgeschäft“ das Angebot \
  oder den Abschluss eines Kreditvertrags in einem Paket gemeinsam mit anderen gesonderten \
  Finanzprodukten oder -dienstleistungen, bei dem der Kreditvertrag separat von dem Verbraucher \
  abgeschlossen werden kann, jedoch nicht zwangsläufig zu den gleichen Bedingungen, zu denen er \
  mit den Nebenleistungen gebündelt angeboten wird;"

def art10 : Zitat := zitat "02014L0017-20231230" "Art. 10"
  "Unbeschadet der Richtlinie 2005/29/EG schreiben die Mitgliedstaaten vor, dass jegliche \
  Kreditverträge betreffende Kommunikation für Werbe- und Marketingzwecke den Kriterien der \
  Redlichkeit und Eindeutigkeit genügt und nicht irreführend ist. Insbesondere werden \
  Formulierungen untersagt, die beim Verbraucher falsche Erwartungen in Bezug auf die \
  Zugänglichkeit oder die Kosten eines Kredits wecken."

def art11_1 : Zitat := zitat "02014L0017-20231230" "Art. 11 Abs. 1"
  "(1) Die Mitgliedstaaten stellen sicher, dass Werbung für Kreditverträge, in der Zinssätze oder \
  sonstige auf die Kosten eines Kredits für den Verbraucher bezogene Zahlen genannt werden, die in \
  diesem Artikel angegebenen Standardinformationen enthält."

def art12_1_4 : Zitat := zitat "02014L0017-20231230" "Art. 12 Abs. 1–4"
  "(1) Die Mitgliedstaaten erlauben Bündelungsgeschäfte, untersagen jedoch Kopplungsgeschäfte. (2) \
  Ungeachtet des Absatzes 1 können Mitgliedstaaten vorsehen, dass Kreditgeber vom Verbraucher oder \
  einem Familienangehörigen oder einem nahen Verwandten des Verbrauchers verlangen kann, a) ein \
  Zahlungs- oder ein Sparkonto zu eröffnen, dessen einziger Zweck die Ansammlung von Kapital ist, \
  um den Kredit zurückzuzahlen oder zu bedienen, Mittel zusammenzulegen, um den Kredit zu erhalten, \
  oder eine zusätzliche Sicherheit für den Kreditgeber für den Fall eines Zahlungsausfalls zu \
  leisten; b) ein Anlageprodukt oder ein privates Rentenprodukt zu erwerben oder zu behalten, wenn \
  dieses Produkt, das dem Investor in erster Linie ein Ruhestandseinkommen bietet, auch als \
  zusätzliche Sicherheit für den Kreditgeber im Falle eines Zahlungsausfalls oder zur Ansammlung \
  von Kapital dient, um den Kredit zurückzuzahlen oder zu bedienen oder Mittel zusammenzulegen, um \
  den Kredit zu erhalten; c) einen gesonderten Kreditvertrag in Verbindung mit einem Kreditvertrag \
  mit Wertbeteiligung abzuschließen, um den Kredit zu erhalten. (3) Ungeachtet des Absatzes 1 \
  können die Mitgliedstaaten Kopplungsgeschäfte erlauben, wenn der Kreditgeber gegenüber den für \
  ihn zuständigen Behörden nachweisen kann, dass die zu ähnlichen Vertragsbedingungen angebotenen \
  gekoppelten Produkte oder Produktkategorien, die nicht separat erhältlich sind, unter gebührender \
  Berücksichtigung der Verfügbarkeit und der Preise der einschlägigen auf dem Markt angebotenen \
  Produkte einen klaren Nutzen für die Verbraucher bieten. Dieser Absatz gilt nur für Produkte, \
  die nach dem 20. März 2014 vertrieben werden. (4) Die Mitgliedstaaten können es den Kreditgebern \
  erlauben, vom Verbraucher zu verlangen, eine einschlägige Versicherung im Zusammenhang mit dem \
  Kreditvertrag abzuschließen. In diesen Fällen stellen die Mitgliedstaaten sicher, dass der \
  Kreditgeber die Versicherungspolice eines anderen als seines bevorzugten Anbieters akzeptiert, \
  wenn diese eine gleichwertige Garantieleistung wie die vom Kreditgeber angebotene \
  Versicherungspolice bietet."

def art13_1_ea_g : Zitat := zitat "02014L0017-20231230" "Art. 13 Abs. 1 Buchst. ea–g"
  "ea) falls Verträge verfügbar sind, in denen auf einen Referenzwert im Sinne des Artikels 3 \
  Absatz 1 Nummer 3 der Verordnung (EU) 2016/1011 des Europäischen Parlaments und des Rates ( 2 ) \
  Bezug genommen wird, die Namen der Referenzwerte und ihrer Administratoren sowie die möglichen \
  Auswirkungen auf den Verbraucher; f) falls Fremdwährungskredite verfügbar sind, eine Angabe der \
  ausländischen Währungen, einschließlich einer Erläuterung der Konsequenzen für den Verbraucher \
  in Fällen, in denen der Kredit auf eine ausländische Währung lautet; g) ein repräsentatives \
  Beispiel des Gesamtkreditbetrags, der Gesamtkosten des Kredits für den Verbraucher, des vom \
  Verbraucher zu zahlenden Gesamtbetrags und des effektiven Jahreszinses;"

def art14_2_6 : Zitat := zitat "02014L0017-20231230" "Art. 14 Abs. 2–6 UAbs. 4"
  "(2) Die auf die Person zugeschnittenen Informationen gemäß Absatz 1 werden auf Papier oder einem \
  anderen dauerhaften Datenträger mittels des ESIS-Merkblatts in Anhang II erteilt. (3) Die \
  Mitgliedstaaten sorgen dafür, dass verbindliche Angebote, die der Kreditgeber dem Verbraucher \
  vorlegt, auf Papier oder auf einem anderen dauerhaften Datenträger übermittelt werden und dass \
  ihnen ein ESIS-Merkblatt beigefügt wird, wenn a) dem Verbraucher zuvor noch kein ESIS-Merkblatt \
  vorgelegt wurde oder b) die Merkmale des Angebots von den Informationen abweichen, die im zuvor \
  vorgelegten ESIS-Merkblatt enthalten sind. 4. Die Mitgliedstaaten können vorsehen, dass das \
  ESIS-Merkblatt vor der Vorlage eines für den Kreditgeber verbindlichen Angebots bereitgestellt \
  werden muss. Wenn ein Mitgliedstaat dies vorsieht, so ist vorzuschreiben, dass das \
  ESIS-Merkblatt nur unter der in Absatz 3 Buchstabe b genannten Voraussetzung erneut vorgelegt \
  werden muss. (5) Die Mitgliedstaaten, die vor 20. März 2014 ein Informationsblatt eingeführt \
  haben, das vergleichbaren Informationsanforderungen genügt wie den in Anhang II aufgeführten, \
  können dieses für die Zwecke dieses Artikels weiterhin bis 21. März 2019 benutzen. (6) Die \
  Mitgliedstaaten legen eine Frist von mindestens sieben Tagen fest, die dem Verbraucher \
  ausreichend Zeit gibt, um die Angebote zu vergleichen, ihre Auswirkungen zu bewerten und eine \
  fundierte Entscheidung zu treffen. Die Mitgliedstaaten legen fest, dass es sich bei der Frist \
  nach Unterabsatz 1 entweder um eine Bedenkzeit vor Abschluss des Kreditvertrags oder um einen \
  Zeitraum handelt, in dem nach Abschluss des Kreditvertrags ein Widerrufsrecht besteht, oder \
  beides. Legt ein Mitgliedstaat eine Bedenkzeit vor dem Abschluss eines Kreditvertrags fest, a) \
  so bleibt das Angebot während dieses Zeitraums für den Kreditgeber verbindlich und b) kann der \
  Verbraucher das Angebot während dieses Zeitraums jederzeit annehmen. Die Mitgliedstaaten können \
  vorsehen, dass Verbraucher das Angebot während eines Zeitraums nicht annehmen können, der die \
  ersten zehn Tage der Bedenkzeit nicht überschreiten darf."

def art14_6_uabs6_11 : Zitat := zitat "02014L0017-20231230" "Art. 14 Abs. 6 UAbs. 6"
  "Hat der Verbraucher ein Recht auf Widerruf gemäß Unterabsatz 2 des vorliegenden Absatzes, so \
  kommt Artikel 6 der Richtlinie 2002/65/EG nicht zur Anwendung."

def art14_11 : Zitat := zitat "02014L0017-20231230" "Art. 14 Abs. 11"
  "(11) Die Mitgliedstaaten stellen sicher, dass zumindest in Fällen, in denen kein Widerrufsrecht \
  besteht, der Kreditgeber oder gegebenenfalls der Kreditvermittler oder der benannte Vertreter \
  dem Verbraucher zum Zeitpunkt der Vorlage eines für den Kreditgeber verbindlichen Angebots eine \
  Ausfertigung des Kreditvertragsentwurfs aushändigt. Besteht ein Widerrufsrecht, so stellen die \
  Mitgliedstaaten sicher, dass der Kreditgeber oder gegebenenfalls der Kreditvermittler oder der \
  benannte Vertreter anbietet, dem Verbraucher zum Zeitpunkt der Vorlage eines für den Kreditgeber \
  verbindlichen Angebots eine Ausfertigung des Kreditvertragsentwurfs auszuhändigen."

def art16_1 : Zitat := zitat "02014L0017-20231230" "Art. 16 Abs. 1"
  "(1) Die Mitgliedstaaten stellen sicher, dass Kreditgeber und gegebenenfalls Kreditvermittler \
  oder benannte Vertreter dem Verbraucher angemessene Erläuterungen zu den angebotenen \
  Kreditverträgen und etwaigen Nebenleistungen geben, damit der Verbraucher in die Lage versetzt \
  wird, zu beurteilen, ob die vorgeschlagenen Kreditverträge und die Nebenleistungen seinen \
  Bedürfnissen und seiner finanziellen Situation gerecht werden."

def art17_1_6 : Zitat := zitat "02014L0017-20231230" "Art. 17 Abs. 1–6"
  "(1) Der effektive Jahreszins wird anhand der mathematischen Formel in Anhang I berechnet. (2) \
  Die Kosten für die Eröffnung und Führung eines spezifischen Kontos, die Kosten für die \
  Verwendung eines Zahlungsmittels, mit dem sowohl Geschäfte auf diesem Konto getätigt als auch \
  Kreditbeträge in Anspruch genommen werden können, sowie sonstige Kosten für Zahlungsgeschäfte \
  werden im Rahmen der Gesamtkosten des Kredits für den Verbraucher berücksichtigt, wenn die \
  Eröffnung oder Führung eines Kontos Voraussetzung dafür ist, dass der Kredit überhaupt oder nach \
  den vorgesehenen Vertragsbedingungen gewährt wird. (3) Bei der Berechnung des effektiven \
  Jahreszinses wird von der Annahme ausgegangen, dass der Kreditvertrag für den vereinbarten \
  Zeitraum gilt und dass Kreditgeber und Verbraucher ihren Verpflichtungen zu den im Kreditvertrag \
  niedergelegten Bedingungen und Terminen nachkommen. (4) In Kreditverträgen mit Klauseln, nach \
  denen der Sollzinssatz und gegebenenfalls die Entgelte, die im effektiven Jahreszins enthalten \
  sind, deren Quantifizierung zum Zeitpunkt seiner Berechnung aber nicht möglich ist, geändert \
  werden können, wird bei der Berechnung des effektiven Jahreszinses von der Annahme ausgegangen, \
  dass der Sollzinssatz und die sonstigen Kosten gemessen an der bei Abschluss des Vertrags \
  festgesetzten Höhe unverändert bleiben werden. (5) Bei Kreditverträgen, bei denen ein fester \
  Sollzinssatz für einen Anfangszeitraum von mindestens fünf Jahren vereinbart wurde, nach dessen \
  Ablauf ein neuer fester Sollzinssatz für einen weiteren Zeitraum von mehreren Jahren \
  ausgehandelt wird, bezieht sich die Berechnung des zusätzlichen, als Beispiel dienenden \
  effektiven Jahreszinses, der im ESIS-Merkblatt angegeben wird, nur auf die anfänglichen \
  Festzinsperiode, wobei von der Annahme ausgegangen wird, dass das Restkapital am Ende des \
  Zinsfestschreibungszeitraums zurückgezahlt wird. (6) Sieht der Kreditvertrag die Möglichkeit von \
  Änderungen des Zinssatzes vor, so stellen die Mitgliedstaaten sicher, dass der Verbraucher \
  zumindest mittels des ESIS-Merkblatts über die möglichen Auswirkungen der Änderungen auf die zu \
  zahlenden Beträge und den effektiven Jahreszins informiert wird. Dem Verbraucher werden zu diesem \
  Zweck mittels eines zusätzlichen effektiven Jahreszinses die möglichen Risiken veranschaulicht, \
  die mit einer signifikanten Erhöhung des Zinssatzes verbunden sind. Ist der Zinssatz nicht \
  gedeckelt, so wird dieser Information ein Warnhinweis beigefügt, mit dem darauf hingewiesen \
  wird, dass sich die Gesamtkosten des Kredits für den Verbraucher, die aus dem effektiven \
  Jahreszins deutlich werden, ändern können. Diese Bestimmung gilt nicht für Kreditverträge, bei \
  denen der Zinssatz für einen Anfangszeitraum von mindestens fünf Jahren festgeschrieben wird, \
  nach dessen Ablauf ein neuer fester Sollzinssatz für einen weiteren Zeitraum von mehreren Jahren \
  ausgehandelt wird, für den ein zusätzlicher, als Beispiel dienender effektiver Jahreszins im \
  ESIS-Merkblatt angegeben wird."

def anhangI_I_d_und_II_f : Zitat := zitat "02014L0017-20231230" "Anhang I Abschnitt I Anm. d"
  "Das Rechenergebnis wird auf mindestens eine Dezimalstelle genau angegeben. Ist die Ziffer der \
  darauf folgenden Dezimalstelle größer als oder gleich 5, so erhöht sich die Ziffer der \
  vorangehenden Dezimalstelle um den Wert 1."

def anhangI_II_f : Zitat := zitat "02014L0017-20231230" "Anhang I Abschnitt II Buchst. f"
  "Wurde noch keine Kreditobergrenze vereinbart, so wird eine Obergrenze in Höhe von 170 000 EUR \
  angenommen. Bei Kreditverträgen, die weder Eventualverpflichtungen noch Garantien sind und die \
  nicht für den Erwerb oder die Erhaltung eines Rechts an Wohnimmobilien oder Grundstücken \
  bestimmt sind, bei Überziehungsmöglichkeiten, Debit-Karten mit Zahlungsaufschub oder \
  Kreditkarten wird eine Obergrenze von 1 500 EUR angenommen."

/-! ## 1. Maß der Harmonisierung (Art. 2) -/

/-- Regelungsbereich zur Abgrenzung zwischen Mindestharmonisierung (Art. 2 Abs. 1) und
    Vollharmonisierung (Art. 2 Abs. 2). -/
inductive HarmonisierungBereichArt2 where
  /-- Art. 14 Abs. 2 & Anhang II Teil A: einheitliches ESIS-Merkblatt (vollharmonisiert). -/
  | esisMerkblattArt14Abs2AnhangIITeilA
  /-- Art. 17 Abs. 1–5, 7–8 & Anhang I: einheitliche Berechnung des effektiven Jahreszinses
      (vollharmonisiert). -/
  | effektiverJahreszinsArt17Abs1Bis5_7_8AnhangI
  /-- Alle übrigen Vorschriften der RL 2014/17/EU (Mindestharmonisierung nach Art. 2 Abs. 1,
      z. B. Art. 14 Abs. 6 längere Bedenk- oder Widerrufsfrist, Art. 25 Abs. 1 weitergehende
      Kostenermäßigung, Art. 12 Abs. 1 strengeres Bündelungs- und Kopplungsrecht). -/
  | sonstigeMcdBestimmung
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1–2: Darf ein Mitgliedstaat strengere Verbraucherschutzbestimmungen beibehalten
    oder einführen (vorbehaltlich der Vereinbarkeit mit dem übrigen Unionsrecht)? -/
def strengereNationaleVorschriftZulaessigArt2 (bereich : HarmonisierungBereichArt2)
    (mitUebrigemUnionsrechtVereinbar : Option Bool) : Ergebnis :=
  match bereich with
  | .esisMerkblattArt14Abs2AnhangIITeilA
  | .effektiverJahreszinsArt17Abs1Bis5_7_8AnhangI => .nein
  | .sonstigeMcdBestimmung => vonOption mitUebrigemUnionsrechtVereinbar

/-! ## 2. Persönlicher und sachlicher Anwendungsbereich (Art. 3–4 & ErwG 12) -/

/-- Rechtsform des Kreditnehmers (Art. 4 Nr. 1). -/
inductive Rechtsform where
  | natuerlichePerson
  | juristischePerson
deriving DecidableEq, Repr

/-- Handlungszweck einer natürlichen Person einschließlich Dual-Use-Abstufung (ErwG 12). -/
inductive Handlungszweck where
  | reinPrivat
  | gemischtGewerblichNichtUeberwiegend
  | gemischtGewerblichUeberwiegend
  | gemischtSchwerpunktUnklar
  | reinGewerblich
deriving DecidableEq, Repr

/-- Art. 4 Nr. 1 i. V. m. ErwG 12: Ist der Kreditnehmer Verbraucher im Sinne der RL 2014/17/EU? -/
def istVerbraucherArt4Nr1 (rf : Rechtsform) (zweck : Handlungszweck) : Ergebnis :=
  match rf with
  | .juristischePerson => .nein
  | .natuerlichePerson =>
    match zweck with
    | .reinPrivat | .gemischtGewerblichNichtUeberwiegend => .ja
    | .gemischtGewerblichUeberwiegend | .reinGewerblich => .nein
    | .gemischtSchwerpunktUnklar => .offen

/-- Besondere Vertragskategorie zur Prüfung der zwingenden Bereichsausnahmen (Art. 3 Abs. 2) und
    der mitgliedstaatlichen Öffnungsklauseln (Art. 3 Abs. 3). -/
inductive SonderKategorieArt3 where
  /-- Regulärer Wohnimmobilien- oder grundpfandrechtlich besicherter Kreditvertrag. -/
  | regulaer
  /-- Art. 3 Abs. 2 Buchst. a: Immobilienverzehrkreditvertrag (*equity release* / Umkehrhypothek):
      Auszahlungen (DE fälschlich „Kredittilgung“ statt EN „credit disbursement“) gegen künftigen
      Verkaufserlös/Immobilienrecht und Rückzahlung erst bei festgelegtem Lebensereignis. -/
  | immobilienverzehrkredit (erfuelltAlleMerkmaleAbs2a : Bool)
  /-- Art. 3 Abs. 2 Buchst. b: Arbeitgeberkredit als Nebenleistung (zinsfrei oder unter Markt-APR,
      nicht der breiten Öffentlichkeit angeboten). -/
  | arbeitgeberkredit (zinsfreiOderUnterMarktApr : Bool) (nichtOeffentlich : Bool)
  /-- Art. 3 Abs. 2 Buchst. c: Zins- und gebührenfreier Kredit (außer unmittelbar mit der
      Besicherung verbundenen Kosten). -/
  | zinsUndGebuehrenfreiAusserSicherungskosten
  /-- Art. 3 Abs. 2 Buchst. d: Überziehungsmöglichkeit mit Rückzahlung binnen `rueckzahlungMonate`
      Monaten (`≤ 1` Monat zwingend ausgenommen). -/
  | ueberziehungsmoeglichkeit (rueckzahlungMonate : Nat)
  /-- Art. 3 Abs. 2 Buchst. e: Gerichtlicher oder behördlicher Vergleich. -/
  | vergleichVorRichterOderBefugterStelle
  /-- Art. 3 Abs. 2 Buchst. f: Unentgeltliche Stundung einer bestehenden Forderung (nur ausgenommen,
      sofern sie **nicht** unter Art. 3 Abs. 1 Buchst. a fällt!). -/
  | unentgeltlicheStundungBestandsforderung
  /-- Art. 3 Abs. 3 Buchst. b: Vermietungsimmobilienkredit (*buy-to-let*) mit vertraglichem
      Eigennutzungsverbot für Verbraucher und Familienangehörige (fakultative MS-Ausnahme). -/
  | buyToLetVermietung (eigennutzungAusgeschlossenUndVermietungVereinbart : Bool)
      (msAusnahmeAbs3bAktiv : Bool)
  /-- Art. 3 Abs. 3 Buchst. c: Gesetzliches Gemeinwohldarlehen für begrenzten Kundenkreis zu
      günstigeren Bedingungen (fakultative MS-Ausnahme). -/
  | gemeinwohldarlehen (voraussetzungenAbs3cErfuellt : Bool) (msAusnahmeAbs3cAktiv : Bool)
  /-- Art. 3 Abs. 3 Buchst. d i. V. m. Art. 4 Nr. 23: Überbrückungsdarlehen (keine feste Laufzeit
      oder Rückzahlung innerhalb von `≤ 12` Monaten, fakultative MS-Ausnahme). -/
  | ueberbrueckungsdarlehen (keineFesteLaufzeit : Bool) (laufzeitMonate : Nat)
      (uebergangZuAndererImmobilienfinanzierung : Bool) (msAusnahmeAbs3dAktiv : Bool)
  /-- Art. 3 Abs. 3 Buchst. e: Kredit einer Mitglieder-Organisation nach Art. 2 Abs. 5 RL 2008/48/EG
      (ab 20. 11. 2026 umgeleitet auf Art. 2 Abs. 6 RL (EU) 2023/2225; fakultative MS-Ausnahme). -/
  | mitgliederOrganisation (msAusnahmeAbs3eAktiv : Bool)
deriving DecidableEq, Repr

/-- Art einer grundpfandrechtlichen oder sonstigen Immobilienbesicherung zur präzisen Abgrenzung
    zwischen **MCD Art. 3 Abs. 1 Buchst. a** (nur Wohnimmobilien) und **CCD2 Art. 2 Abs. 2
    Buchst. a** (jegliches unbewegliches Vermögen einschließlich Nichtwohnimmobilien). -/
inductive ImmobilienBesicherungArt where
  /-- Nicht durch unbewegliches Vermögen besichert. -/
  | unbesichert
  /-- Durch Hypothek, vergleichbare Sicherheit oder Recht an einer **Wohnimmobilie** besichert
      (löst sowohl MCD Art. 3 Abs. 1 Buchst. a als auch CCD2 Art. 2 Abs. 2 Buchst. a aus). -/
  | besichertDurchWohnimmobilie
  /-- Durch Hypothek, vergleichbare Sicherheit oder Recht an einer **sonstigen (Nichtwohn-)Immobilie**
      besichert (löst **nicht** MCD Art. 3 Abs. 1 Buchst. a aus, wohl aber den Sicherheitsausschluss
      des **CCD2 Art. 2 Abs. 2 Buchst. a**). -/
  | besichertDurchSonstigeImmobilie
deriving DecidableEq, Repr

/-- Zweck eines Kreditvertrags im Hinblick auf Erwerb oder Erhaltung von Eigentumsrechten an
    Immobilien (trennt **Art. 3 Abs. 1 Buchst. b** — Grundstücke und alle Gebäude — sauber von
    **Art. 3 Abs. 3 Buchst. a MCD** — nur Rechte an *Wohnimmobilien*). -/
inductive ImmobilienErwerbsZweckArt3 where
  /-- Kein Zweck zum Erwerb oder zur Erhaltung von Eigentumsrechten an Grundstücken oder Gebäuden. -/
  | keinImmobilienerwerbOderErhalt
  /-- Erwerb oder Erhaltung von Eigentumsrechten an einer **Wohnimmobilie** (fällt unter Art. 3
      Abs. 1 Buchst. b **und** sperrt die Teilausnahme nach Art. 3 Abs. 3 Buchst. a). -/
  | wohnimmobilieFuerErwerbOderErhalt
  /-- Erwerb oder Erhaltung von Eigentumsrechten an einem **sonstigen Gebäude oder Grundstück**
      (z. B. privat genutzte Lagerhalle oder unbebautes Nichtwohngrundstück): fällt unter Art. 3
      Abs. 1 Buchst. b, sperrt bei Wohnimmobilienbesicherung aber **nicht** die Teilausnahme nach
      Art. 3 Abs. 3 Buchst. a (da diese allein auf Rechte an *Wohnimmobilien* abstellt). -/
  | sonstigesGebaeudeOderGrundstueck
deriving DecidableEq, Repr

/-- Sachverhalt zur vollständigen Anwendungsbereichsprüfung nach Art. 3 und Art. 4 Nr. 1–3. -/
structure GeltungsAnfrageArt3 where
  rechtsformKunde : Rechtsform
  zweckKunde : Handlungszweck
  /-- Handelt der Kreditgeber im Rahmen seiner gewerblichen oder beruflichen Tätigkeit (Art. 4 Nr. 2)? -/
  kreditgeberGewerblich : Bool
  /-- Art der Immobilienbesicherung (Art. 3 Abs. 1 Buchst. a MCD greift nur bei
      `.besichertDurchWohnimmobilie`, nicht bei bloßer Nichtwohnimmobilienbesicherung). -/
  besicherung : ImmobilienBesicherungArt
  /-- Zweck des Erwerbs oder der Erhaltung von Eigentumsrechten an Grundstücken oder Gebäuden
      (trennt Wohnimmobilien von sonstigen Gebäuden/Grundstücken für Art. 3 Abs. 1 Buchst. b vs.
      Art. 3 Abs. 3 Buchst. a). -/
  erwerbsZweck : ImmobilienErwerbsZweckArt3
  /-- Fakultative Teilausnahme Art. 3 Abs. 3 Buchst. a (nur bei `.besichertDurchWohnimmobilie`
      OHNE Zweck zum Erwerb oder zur Erhaltung von Rechten an *Wohnimmobilien*, sofern der MS
      Art. 4–5 & Anhänge II–III RL 2008/48/EG bzw. ab 20. 11. 2026 die entsprechenden Normen der
      CCD2 — Art. 8, Art. 10 Abs. 1, 3 und 5–9, Art. 12 Abs. 1 Buchst. a–c und Abs. 2 sowie
      Anhänge I–II — anwendet). -/
  msTeilAusnahmeAbs3aMitCcdInfoAktiv : Bool
  sonderKategorie : SonderKategorieArt3
deriving DecidableEq, Repr

/-- Ergebnis der sachlichen und persönlichen Anwendungsbereichsprüfung (Art. 3). -/
inductive AnwendungsbereichErgebnisArt3 where
  /-- Volle Anwendung der RL 2014/17/EU. -/
  | vollAnwendbar
  /-- Teilweise Anwendung ohne Art. 11, Art. 14 und Anhang II gemäß Art. 3 Abs. 3 Buchst. a. -/
  | teilAnwendbarOhneArt11Und14
  /-- Zwingend ausgenommen nach Art. 3 Abs. 2 Buchst. a–f. -/
  | ausgenommenZwingendAbs2
  /-- Fakultativ durch Mitgliedstaat ausgenommen nach Art. 3 Abs. 3 Buchst. b–e. -/
  | ausgenommenFakultativAbs3
  /-- Nicht im persönlichen oder positiven sachlichen Anwendungsbereich (Art. 3 Abs. 1, Art. 4). -/
  | ausgenommenPersoenlichOderSachlich
  /-- Hängt an ungeklärtem Dual-Use-Schwerpunkt (ErwG 12). -/
  | offen
deriving DecidableEq, Repr

/-- Art. 4 Nr. 23: Liegt ein Überbrückungsdarlehen vor (keine feste Laufzeit oder Rückzahlung
    innerhalb von `≤ 12` Monaten zum Übergang zu einer anderen finanziellen Vereinbarung für die
    Immobilie)? -/
def istUeberbrueckungsdarlehenArt4Nr23 (keineFesteLaufzeit : Bool) (laufzeitMonate : Nat)
    (uebergangZuAndererImmobilienfinanzierung : Bool) : Bool :=
  uebergangZuAndererImmobilienfinanzierung &&
    (keineFesteLaufzeit || laufzeitMonate ≤ maxUeberbrueckungMonateArt4Nr23)

/-- Vollständige Prüfung des sachlichen und persönlichen Anwendungsbereichs nach Art. 3 Abs. 1–3
    und Art. 4 Nr. 1–3 (zeitliche Altvertragsgrenze `21. 3. 2016` siehe Art. 43 in
    `DurchsetzungUndVerbraucherkreditBruecken`). -/
def anwendungsbereichArt3 (a : GeltungsAnfrageArt3) : AnwendungsbereichErgebnisArt3 :=
  let besichertDurchWohnimmobilieAbs1a : Bool :=
    a.besicherung == .besichertDurchWohnimmobilie
  let fuerEigentumserwerbOderErhaltAbs1b : Bool :=
    a.erwerbsZweck != .keinImmobilienerwerbOderErhalt
  let fuerWohnimmobilienErwerbOderErhalt : Bool :=
    a.erwerbsZweck == .wohnimmobilieFuerErwerbOderErhalt
  if !a.kreditgeberGewerblich then
    .ausgenommenPersoenlichOderSachlich
  else if !besichertDurchWohnimmobilieAbs1a && !fuerEigentumserwerbOderErhaltAbs1b then
    .ausgenommenPersoenlichOderSachlich
  else
    match istVerbraucherArt4Nr1 a.rechtsformKunde a.zweckKunde with
    | .nein => .ausgenommenPersoenlichOderSachlich
    | .offen => .offen
    | .ja =>
      let zwingendAusgenommen : Bool :=
        match a.sonderKategorie with
        | .immobilienverzehrkredit ok => ok
        | .arbeitgeberkredit guenstig nichtOeff => guenstig && nichtOeff
        | .zinsUndGebuehrenfreiAusserSicherungskosten => true
        | .ueberziehungsmoeglichkeit monate => monate ≤ maxUeberziehungMonateArt3Abs2d
        | .vergleichVorRichterOderBefugterStelle => true
        -- Rückausnahme Art. 3 Abs. 2 Buchst. f: nur wenn NICHT unter Abs. 1 Buchst. a!
        | .unentgeltlicheStundungBestandsforderung => !besichertDurchWohnimmobilieAbs1a
        | _ => false
      if zwingendAusgenommen then
        .ausgenommenZwingendAbs2
      else
        let fakultativTotalAusgenommen : Bool :=
          match a.sonderKategorie with
          | .buyToLetVermietung ok msAktiv => ok && msAktiv
          | .gemeinwohldarlehen ok msAktiv => ok && msAktiv
          | .ueberbrueckungsdarlehen unbefr monate uebergang msAktiv =>
            msAktiv && istUeberbrueckungsdarlehenArt4Nr23 unbefr monate uebergang
          | .mitgliederOrganisation msAktiv => msAktiv
          | _ => false
        if fakultativTotalAusgenommen then
          .ausgenommenFakultativAbs3
        else if besichertDurchWohnimmobilieAbs1a &&
                !fuerWohnimmobilienErwerbOderErhalt &&
                a.msTeilAusnahmeAbs3aMitCcdInfoAktiv then
          .teilAnwendbarOhneArt11Und14
        else
          .vollAnwendbar

/-! ## 3. Werbung, allgemeine Informationen, Kopplungs- und Bündelungsgeschäfte (Art. 10–13) -/

/-- Art. 11 Abs. 1: Löst eine Kreditwerbung die Pflicht zur Angabe der Standardinformationen aus? -/
def standardInfoWerbungPflichtArt11 (nenntZinssatzOderKostenzahlen : Bool)
    (msAusnahmeBeiPflichtEffektivzinsAktiv : Bool) : Bool :=
  nenntZinssatzOderKostenzahlen && !msAusnahmeBeiPflichtEffektivzinsAktiv

/-- Art. 13 Abs. 1 Buchst. g i. V. m. **EuGH, Urt. v. 27. 2. 2025, C-85/24 (*VKI / BAWAG*)**:
    Genügt die Zahl der angegebenen repräsentativen Beispiele in den allgemeinen Informationen,
    unabhängig davon, wie viele Produktvarianten (`anzahlAngebotenerKreditvarianten`) der
    Kreditgeber anbietet? -/
def repraesentativesBeispielAusreichendArt13Abs1g (anzahlAngegebenerBeispiele : Nat)
    (beispielIstRepraesentativ : Option Bool) : Ergebnis :=
  if anzahlAngegebenerBeispiele == 0 then
    .nein
  else
    vonOption beispielIstRepraesentativ

/-- Art. 12 Abs. 2 Buchst. a: Explizite Auslegungslesart zur **Sprachfassungsabweichung DE vs. EN/FR**
    (DE nennt nur „ein Zahlungs- oder ein Sparkonto zu eröffnen“, während EN „open or maintain“ und
    FR „d’ouvrir ou de tenir“ auch die laufende Kontoführung einschließen). -/
inductive LesartArt12Abs2aKontofuehrung where
  /-- Einheitliche Auslegung im Einklang mit EN/FR und EuGH *AFUB* C-778/18: umfasst Eröffnung
      und laufende Führung des Kontos. -/
  | euEinheitlichEnFrInklFuehrung
  /-- Enge Wortlautlesart der deutschen Fassung: umfasst nur die Kontoeröffnung, nicht die
      Verpflichtung zur laufenden Kontoführung. -/
  | deWortlautNurEroeffnung
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1–3: Rechtsgrundlage für eine Kopplungspraxis (Kredit nicht separat erhältlich). -/
inductive KopplungsAusnahmeArt12 where
  /-- Keine gesetzliche Ausnahme geltend gemacht. -/
  | keineAusnahme
  /-- Art. 12 Abs. 2 Buchst. a i. V. m. **EuGH *AFUB* (C-778/18, 15. 10. 2020, Tenor 1 & Rn. 60–62)**:
      Zahlungs- oder Sparkonto mit einzigem Zweck Kapitalansammlung/Kreditrückzahlung/Bedienung/
      Mittelzusammenlegung/Zusatzsicherheit.
      * `gesamteEinkuenfteUnabhaengigVonKredit`: Verpflichtung zum Eingang sämtlicher Arbeitseinkünfte
        unabhängig von Höhe, Fälligkeiten und Laufzeit (nach *AFUB* Tenor 1 stets unzulässig).
      * `erforderlichFuerSicherungszweck`: eigenständige Prüfung, ob Umfang und Dauer der
        Kontobindung für den Sicherungs- bzw. Rückzahlungszweck erforderlich sind (*AFUB* Rn. 60–62;
        die bloße Beschränkung auf einen Einkommensteil genügt allein nicht für `.ja`!).
      * `bindungsdauerJahre` / `kreditlaufzeitJahre` / `nationaleHoechstdauerJahre`: Unionsrechtlich
        gilt **keine** pauschale 10-Jahres-Grenze; bei gegebener Erforderlichkeit ist eine Bindung
        bis zur `kreditlaufzeitJahre` zulässig, sofern das nationale Recht keine engere Höchstdauer
        (wie z. B. das französische Dekret `some 10`) festlegt. -/
  | zahlungsOderSparkontoAbs2a
      (msErlaubnisAktiv : Bool)
      (einzigerZweckTilgungSicherheitOderMittel : Bool)
      (umfasstLaufendeKontofuehrung : Bool)
      (gesamteEinkuenfteUnabhaengigVonKredit : Bool)
      (erforderlichFuerSicherungszweck : Option Bool)
      (bindungsdauerJahre : Nat)
      (kreditlaufzeitJahre : Nat)
      (nationaleHoechstdauerJahre : Option Nat)
  /-- Art. 12 Abs. 2 Buchst. b: Anlage- oder privates Rentenprodukt (primär Ruhestandseinkommen
      + Zusatzsicherheit/Tilgung/Mittelzusammenlegung). -/
  | anlageOderRentenproduktAbs2b
      (msErlaubnisAktiv : Bool)
      (primaerRuhestandseinkommenUndKreditfunktion : Bool)
  /-- Art. 12 Abs. 2 Buchst. c: Gesonderter Kreditvertrag in Verbindung mit Wertbeteiligungskredit. -/
  | wertbeteiligungskreditAbs2c (msErlaubnisAktiv : Bool)
  /-- Art. 12 Abs. 3: Nachweis klaren Nutzens für Verbraucher gegenüber zuständiger Behörde —
      nur für Produkte, die **nach dem 20. März 2014** (`> 20140320`) vertrieben werden. -/
  | nutzenNachweisBehoerdeAbs3
      (msErlaubnisAktiv : Bool)
      (vertriebsDatum : DatumZahl)
      (klarerVerbrauchernutzenNachgewiesen : Option Bool)
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1–3: Ist das Angebot/der Abschluss des Kreditpakets nach Unionsrecht zulässig?
    * Bündelungsgeschäft (`kreditSeparatErhaeltlich = true`, Art. 4 Nr. 27): grundsätzlich zulässig
      (`.ja`, Art. 12 Abs. 1).
    * Kopplungsgeschäft (`kreditSeparatErhaeltlich = false`, Art. 4 Nr. 26): grundsätzlich verboten
      (`.nein`), außer eine Ausnahme nach Art. 12 Abs. 2 oder Abs. 3 greift. -/
def paketGeschaeftZulaessigArt12 (lesart2a : LesartArt12Abs2aKontofuehrung)
    (kreditSeparatErhaeltlich : Bool) (ausnahme : KopplungsAusnahmeArt12) : Ergebnis :=
  if kreditSeparatErhaeltlich then
    .ja
  else
    match ausnahme with
    | .keineAusnahme => .nein
    | .zahlungsOderSparkontoAbs2a msAktiv einzigerZweck laufend gesamteEink
        erforderlich bindung laufzeit natHoechstdauer =>
      let maxDauer : Nat :=
        match natHoechstdauer with
        | none => laufzeit
        | some cap => min cap laufzeit
      if !msAktiv || !einzigerZweck || gesamteEink then
        .nein
      else if bindung > maxDauer then
        .nein
      else if laufend then
        match lesart2a with
        | .euEinheitlichEnFrInklFuehrung => vonOption erforderlich
        | .deWortlautNurEroeffnung => .nein
      else
        vonOption erforderlich
    | .anlageOderRentenproduktAbs2b msAktiv ok =>
      vonBool (msAktiv && ok)
    | .wertbeteiligungskreditAbs2c msAktiv =>
      vonBool msAktiv
    | .nutzenNachweisBehoerdeAbs3 msAktiv vertriebsDatum nutzen =>
      if !msAktiv || vertriebsDatum ≤ stichtagKopplungNutzenAusnahmeArt12Abs3 then
        .nein
      else
        vonOption nutzen

/-- Art. 12 Abs. 4: Sachverhalt zur Prüfung einer vom Kreditgeber verlangten Versicherungspolice. -/
structure VersicherungsAnforderungArt12Abs4 where
  /-- Erlaubt der Mitgliedstaat, eine einschlägige Versicherung zu verlangen? -/
  msErlaubtVersicherungspflicht : Bool
  /-- Ist die Versicherung im Zusammenhang mit dem Kreditvertrag einschlägig? -/
  einschlaegigeVersicherung : Bool
  /-- Stellt der Verbraucher eine Police eines anderen als des bevorzugten Anbieters vor? -/
  andererAnbieterVorgestellt : Bool
  /-- Bietet die Fremdpolice eine gleichwertige Garantieleistung (unbestimmter Rechtsbegriff)? -/
  gleichwertigeGarantieleistung : Option Bool
  /-- Akzeptiert der Kreditgeber die vorgestellte Fremdpolice? -/
  kreditgeberAkzeptiertFremdpolice : Bool
deriving DecidableEq, Repr

/-- Art. 12 Abs. 4: Ist das Verhalten des Kreditgebers bei der Versicherungsanforderung konform?
    Lehnt der Kreditgeber eine gleichwertige Police eines Drittanbieters ab, liegt zwingend ein
    Verstoß vor (`.nein`); ist die Gleichwertigkeit ungeklärt (`none`), ehrlich `.offen`. -/
def versicherungsPraxisKonformArt12Abs4 (v : VersicherungsAnforderungArt12Abs4) : Ergebnis :=
  if !v.msErlaubtVersicherungspflicht || !v.einschlaegigeVersicherung then
    .nein
  else if !v.andererAnbieterVorgestellt then
    .ja
  else if v.kreditgeberAkzeptiertFremdpolice then
    .ja
  else
    -- Kreditgeber lehnt Fremdpolice ab: zulässig nur, wenn sie nachweislich NICHT gleichwertig ist!
    ergebnisNicht (vonOption v.gleichwertigeGarantieleistung)

/-! ## 4. Vorvertragliche Information, ESIS-Merkblatt und 7-Tage-Bedenkzeit/Widerrufsrecht (Art. 14) -/

/-- Art. 14 Abs. 3–4: Muss dem verbindlichen Angebot ein (neues) ESIS-Merkblatt auf Papier oder
    einem anderen dauerhaften Datenträger beigefügt werden? -/
def esisBeifuegungPflichtArt14Abs3 (zuvorEsisVorgelegt : Bool)
    (angebotsMerkmaleWeichenAb : Bool) : Bool :=
  !zuvorEsisVorgelegt || angebotsMerkmaleWeichenAb

/-- Art. 14 Abs. 5: Durfte ein vor dem 20. 3. 2014 eingeführtes vergleichbares nationales
    Informationsblatt am Datum `datum` noch anstelle des ESIS-Merkblatts genutzt werden? -/
def altMerkblattUebergangZulaessigArt14Abs5 (eingefuehrtAm : DatumZahl)
    (vergleichbareAnforderungen : Bool) (datum : DatumZahl) : Bool :=
  eingefuehrtAm < stichtagAltMerkblattEinfuehrungArt14Abs5 &&
  vergleichbareAnforderungen &&
  datum ≤ stichtagAltMerkblattEndeArt14Abs5

/-- Mitgliedstaatliche Ausgestaltung der mindestens 7-tägigen Prüfungsfrist nach Art. 14 Abs. 6. -/
inductive FristModellArt14Abs6 where
  /-- Reine Bedenkzeit vor Abschluss des Kreditvertrags. -/
  | bedenkzeitVorVertragsschluss
  /-- Reines Widerrufsrecht nach Abschluss des Kreditvertrags. -/
  | widerrufsrechtNachVertragsschluss
  /-- Kombination aus Bedenkzeit vor und Widerrufsrecht nach Vertragsschluss. -/
  | kombinationBeides
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der nationalen Ausgestaltung der Prüfungsfrist (Art. 14 Abs. 6).
    Trennt bei kombinierten Modellen `bedenkzeitTage` und `widerrufsfristTage` sauber, sodass
    eine nationale Annahmesperre (UAbs. 4) ausschließlich gegen `bedenkzeitTage` geprüft wird. -/
structure PruefungsFristModellArt14Abs6 where
  modell : FristModellArt14Abs6
  /-- Dauer der Bedenkzeit vor Vertragsschluss in Tagen (`0` bei reinem Widerrufsrecht;
      bei `.kombinationBeides` zwingend `> 0`). -/
  bedenkzeitTage : Nat
  /-- Dauer der Widerrufsfrist nach Vertragsschluss in Tagen (`0` bei reiner Bedenkzeit;
      bei `.kombinationBeides` zwingend `> 0`). -/
  widerrufsfristTage : Nat
  /-- Bei Bedenkzeit oder Kombination: bleibt das Angebot während der Bedenkzeit für den
      Kreditgeber verbindlich (Art. 14 Abs. 6 UAbs. 3 Buchst. a)? -/
  angebotVerbindlichWaehrendBedenkzeit : Bool
  /-- Bei Bedenkzeit oder Kombination: Dauer einer etwaigen nationalen Annahmesperre zu Beginn
      der Bedenkzeit in Tagen (`0` = jederzeitige Annahme nach UAbs. 3 Buchst. b; zulässig
      höchstens `≤ 10` Tage und **ausschließlich** `≤ bedenkzeitTage`, niemals gegen die
      Gesamtfrist aus Bedenkzeit + Widerrufsfrist, UAbs. 4). -/
  annahmesperreTage : Nat
deriving DecidableEq, Repr

/-- Art. 14 Abs. 6 UAbs. 1–4: Entspricht die mitgliedstaatliche Ausgestaltung von Bedenkzeit
    und/oder Widerrufsrecht den unionsrechtlichen Vorgaben? -/
def fristRegelungKonformArt14Abs6 (p : PruefungsFristModellArt14Abs6) : Bool :=
  let gesamtTage := p.bedenkzeitTage + p.widerrufsfristTage
  if gesamtTage < mindestBedenkOderWiderrufsTageArt14Abs6 then
    false
  else
    match p.modell with
    | .widerrufsrechtNachVertragsschluss =>
      p.bedenkzeitTage == 0 && p.annahmesperreTage == 0
    | .bedenkzeitVorVertragsschluss =>
      p.widerrufsfristTage == 0 &&
      p.angebotVerbindlichWaehrendBedenkzeit &&
      p.annahmesperreTage ≤ maxAnnahmesperreTageArt14Abs6 &&
      p.annahmesperreTage ≤ p.bedenkzeitTage
    | .kombinationBeides =>
      p.bedenkzeitTage > 0 &&
      p.widerrufsfristTage > 0 &&
      p.angebotVerbindlichWaehrendBedenkzeit &&
      p.annahmesperreTage ≤ maxAnnahmesperreTageArt14Abs6 &&
      p.annahmesperreTage ≤ p.bedenkzeitTage

/-- Art. 14 Abs. 6 UAbs. 3–4: Darf der Verbraucher ein verbindliches Angebot am Tag `tagDerBedenkzeit`
    (1-basiert, d. h. Tag `1` = erster Tag) während einer Bedenkzeit bereits annehmen? -/
def verbraucherDarfAngebotAnnehmenArt14Abs6 (annahmesperreTage : Nat)
    (tagDerBedenkzeit : Nat) : Bool :=
  tagDerBedenkzeit > annahmesperreTage

/-- Art. 14 Abs. 11: Art der Pflicht hinsichtlich der Ausfertigung des Kreditvertragsentwurfs bei
    Vorlage eines verbindlichen Angebots. -/
inductive VertragsentwurfPflichtArt14Abs11 where
  /-- Zwingende Aushändigung (wenn kein Widerrufsrecht besteht). -/
  | zwingendeAushaendigung
  /-- Zumindest Angebot der Aushändigung (wenn ein Widerrufsrecht besteht). -/
  | angebotDerAushaendigung
deriving DecidableEq, Repr

/-- Art. 14 Abs. 11: Bestimmt die Pflicht zur Vorlage des Kreditvertragsentwurfs in Abhängigkeit
    vom gewählten Fristmodell nach Art. 14 Abs. 6. -/
def vertragsentwurfPflichtArt14Abs11 : FristModellArt14Abs6 → VertragsentwurfPflichtArt14Abs11
  | .bedenkzeitVorVertragsschluss => .zwingendeAushaendigung
  | .widerrufsrechtNachVertragsschluss | .kombinationBeides => .angebotDerAushaendigung

/-! ## 5. Effektiver Jahreszins (Art. 17 & Anhang I) -/

/-- Art. 17 Abs. 2: Müssen Kontoeröffnungs-, Kontoführungs- und Zahlungsmittelkosten in die
    Gesamtkosten des Kredits (und damit den effektiven Jahreszins) einbezogen werden? -/
def kontokostenInEffektivzinsEinzubeziehenArt17Abs2
    (kontoVoraussetzungFuerKreditOderKonditionen : Bool) : Bool :=
  kontoVoraussetzungFuerKreditOderKonditionen

/-- Art. 17 Abs. 5–6: Welcher zusätzliche Beispiel-Effektivzins und Warnhinweis ist im
    ESIS-Merkblatt bei Zinsänderungsmöglichkeit bzw. Festzins-Anfangsperiode erforderlich? -/
inductive ZusatzEffektivzinsPflichtArt17 where
  /-- Kein zusätzlicher Risiko-Effektivzins (durchgehender Festzins für die gesamte Laufzeit). -/
  | keinZusatzErforderlich
  /-- Art. 17 Abs. 5 i. V. m. Abs. 6 Satz 4: Festzins-Anfangsperiode von `≥ 5` Jahren mit
      anschließender Neuverhandlung eines neuen Festzinses → Beispiel-APR nur für die anfängliche
      Festzinsperiode (Abs. 6 gilt nicht!). -/
  | beispielNurFuerAnfangsFestzinsperiodeAbs5
  /-- Art. 17 Abs. 6 Satz 1–2: Variabler (gedeckelter) Zinssatz oder Festzins-Anfangsperiode `< 5`
      Jahre → zusätzlicher Risiko-APR ohne Ungedeckelt-Warnhinweis. -/
  | risikoBeispielOhneUngedeckeltWarnungAbs6
  /-- Art. 17 Abs. 6 Satz 1–3: Ungedeckelter variabler Zinssatz → zusätzlicher Risiko-APR **und**
      zwingender Warnhinweis auf veränderliche Gesamtkosten. -/
  | risikoBeispielMitUngedeckeltWarnungAbs6
deriving DecidableEq, Repr

/-- Art. 17 Abs. 5–6: Bestimmt die Pflicht zur Angabe eines zusätzlichen Beispiel-Effektivzinses
    und Warnhinweises im ESIS-Merkblatt (beidseitige Schwelle `4` vs. `5` Jahre!). -/
def bestimmeZusatzEffektivzinsPflichtArt17
    (zinsaenderungMoeglich : Bool)
    (mehrjaehrigeFestzinsNeuverhandlung : Bool)
    (anfangsFestzinsJahre : Nat)
    (zinssatzGedeckelt : Bool) : ZusatzEffektivzinsPflichtArt17 :=
  if !zinsaenderungMoeglich then
    .keinZusatzErforderlich
  else if mehrjaehrigeFestzinsNeuverhandlung &&
          anfangsFestzinsJahre ≥ anfangsFestzinsSchwelleJahreArt17 then
    .beispielNurFuerAnfangsFestzinsperiodeAbs5
  else if zinssatzGedeckelt then
    .risikoBeispielOhneUngedeckeltWarnungAbs6
  else
    .risikoBeispielMitUngedeckeltWarnungAbs6

/-- Anhang I Abschnitt I Anmerkung d (i. d. F. der Berichtigung `R(01)`, `32014L0017R(01)`):
    Kaufmännische Rundung eines in Hundertstelprozentpunkten (`Basispunkte`, d. h. zwei
    Dezimalstellen, z. B. `345` = `3,45 %`) gegebenen Effektivzinses auf eine Dezimalstelle
    (Zehntelprozentpunkte, z. B. `35` = `3,5 %`). Ziffer `≥ 5` rundet auf, `< 5` ab. -/
def rundeEffektivzinsAufZehntelAnhangI (bp : Basispunkte) : Nat :=
  (bp + 5) / 10

/-- Anhang I Abschnitt II Buchst. f: Fiktive Kreditobergrenze mangels vertraglicher Vereinbarung
    (`170 000 EUR` für Wohnimmobilienkredite vs. `1 500 EUR` für sonstige nicht auf Immobilienerwerb
    gerichtete Kredite/Überziehungen/Karten). -/
def fiktiveKreditobergrenzeAnhangI (fuerImmobilienOderEventualGarantie : Bool)
    (istUeberziehungOderKarte : Bool) : Cent :=
  if fuerImmobilienOderEventualGarantie && !istUeberziehungOderKarte then
    fiktiveObergrenzeImmobilienCentAnhangI
  else
    fiktiveObergrenzeSonstigeCentAnhangI

/-! ## Beweise, beidseitige Grenzen und strukturelle Invarianten (Kapitel 1–5) -/

/-- Art. 2 Abs. 1–2: Strengere nationale Vorschriften sind im vollharmonisierten Bereich
    (ESIS-Merkblatt und Effektivzinsberechnung) **unabhängig** von ihrer sonstigen
    Unionsrechtskonformität ausgeschlossen, im übrigen Bereich zulässig. -/
theorem art2_vollharmonisierung_gegen_strengeres_recht (vereinbar : Option Bool) :
    strengereNationaleVorschriftZulaessigArt2 .esisMerkblattArt14Abs2AnhangIITeilA vereinbar = .nein ∧
    strengereNationaleVorschriftZulaessigArt2 .effektiverJahreszinsArt17Abs1Bis5_7_8AnhangI vereinbar = .nein ∧
    strengereNationaleVorschriftZulaessigArt2 .sonstigeMcdBestimmung (some true) = .ja ∧
    strengereNationaleVorschriftZulaessigArt2 .sonstigeMcdBestimmung none = .offen :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 3 Abs. 1–3: Beidseitige Fristgrenzen bei Überziehungsmöglichkeiten (`1` vs. `2` Monate)
    und Überbrückungsdarlehen (`12` vs. `13` Monate), Rückausnahme für grundpfandrechtlich
    besicherte unentgeltliche Stundungen (Abs. 2 Buchst. f), Dual-Use-Verbraucherbegriff (ErwG 12)
    sowie präzise Trennung der Immobilienmerkmale in Art. 3 Abs. 1 Buchst. a/b und Abs. 3 Buchst. a
    (inkl. durch Eigenheim besicherter Verbraucherkredit zum Erwerb einer privat genutzten
    Lagerhalle vs. Wohnimmobilienkauf sowie Nichtwohnimmobilienbesicherung). -/
theorem art3_geltungsbereich_und_grenzfaelle :
    let basis : GeltungsAnfrageArt3 :=
      { rechtsformKunde := .natuerlichePerson
      , zweckKunde := .reinPrivat
      , kreditgeberGewerblich := true
      , besicherung := .besichertDurchWohnimmobilie
      , erwerbsZweck := .wohnimmobilieFuerErwerbOderErhalt
      , msTeilAusnahmeAbs3aMitCcdInfoAktiv := false
      , sonderKategorie := .regulaer }
    -- Regulärer Immobilienkredit voll erfasst; juristische Person ausgenommen; unklarer Dual-Use offen:
    anwendungsbereichArt3 basis = .vollAnwendbar ∧
    anwendungsbereichArt3 { basis with rechtsformKunde := .juristischePerson } =
      .ausgenommenPersoenlichOderSachlich ∧
    anwendungsbereichArt3 { basis with zweckKunde := .gemischtGewerblichNichtUeberwiegend } =
      .vollAnwendbar ∧
    anwendungsbereichArt3 { basis with zweckKunde := .gemischtSchwerpunktUnklar } = .offen ∧
    -- Art. 3 Abs. 2 Buchst. d: Überziehung ≤ 1 Monat ausgenommen, 2 Monate voll erfasst:
    anwendungsbereichArt3 { basis with sonderKategorie := .ueberziehungsmoeglichkeit 1 } =
      .ausgenommenZwingendAbs2 ∧
    anwendungsbereichArt3 { basis with sonderKategorie := .ueberziehungsmoeglichkeit 2 } =
      .vollAnwendbar ∧
    -- Art. 3 Abs. 2 Buchst. f: Unentgeltliche Stundung nur ausgenommen, wenn NICHT unter Abs. 1a!
    anwendungsbereichArt3
      { basis with sonderKategorie := .unentgeltlicheStundungBestandsforderung } = .vollAnwendbar ∧
    anwendungsbereichArt3
      { basis with besicherung := .unbesichert
                 , sonderKategorie := .unentgeltlicheStundungBestandsforderung } =
      .ausgenommenZwingendAbs2 ∧
    -- Art. 3 Abs. 3 Buchst. d i. V. m. Art. 4 Nr. 23: Überbrückung 12 vs. 13 Monate:
    anwendungsbereichArt3
      { basis with sonderKategorie := .ueberbrueckungsdarlehen false 12 true true } =
      .ausgenommenFakultativAbs3 ∧
    anwendungsbereichArt3
      { basis with sonderKategorie := .ueberbrueckungsdarlehen false 13 true true } =
      .vollAnwendbar ∧
    -- Art. 3 Abs. 3 Buchst. a: Grundpfandkredit ohne Immobilienerwerb bei MS-Option → Teilausnahme:
    anwendungsbereichArt3
      { basis with erwerbsZweck := .keinImmobilienerwerbOderErhalt
                 , msTeilAusnahmeAbs3aMitCcdInfoAktiv := true } =
      .teilAnwendbarOhneArt11Und14 ∧
    -- Durch Eigenheim besicherter Verbraucherkredit zum Erwerb einer privat genutzten Lagerhalle
    -- (sonstiges Gebäude, keine Wohnimmobilie) bei aktivierter Art.-3-Abs.-3a-Option → Teilausnahme!
    anwendungsbereichArt3
      { basis with erwerbsZweck := .sonstigesGebaeudeOderGrundstueck
                 , msTeilAusnahmeAbs3aMitCcdInfoAktiv := true } =
      .teilAnwendbarOhneArt11Und14 ∧
    -- Dagegen bei Erwerb einer Wohnimmobilie greift die Teilausnahme Art. 3 Abs. 3 Buchst. a nicht:
    anwendungsbereichArt3
      { basis with erwerbsZweck := .wohnimmobilieFuerErwerbOderErhalt
                 , msTeilAusnahmeAbs3aMitCcdInfoAktiv := true } =
      .vollAnwendbar ∧
    -- Durch Nichtwohnimmobilie besicherter Konsumkredit (ohne Erwerbszweck): nicht in MCD Art. 3 Abs. 1!
    anwendungsbereichArt3
      { basis with besicherung := .besichertDurchSonstigeImmobilie
                 , erwerbsZweck := .keinImmobilienerwerbOderErhalt } =
      .ausgenommenPersoenlichOderSachlich := by
  decide

/-- Art. 12 Abs. 1–4:
    * Bündelungsgeschäfte sind stets zulässig (unabhängig von `lesart2a` und `ausnahme`).
    * Kopplungsgeschäfte sind ohne Ausnahme unzulässig; die Nutzen-Ausnahme (Abs. 3) zeigt die
      beidseitige Stichtagskante am **20. März 2014** (`20140320` vs. `20140321`).
    * **EuGH *AFUB* (C-778/18, Tenor 1 & Rn. 60–62):** Verpflichtung zum Eingang *sämtlicher*
      Einkünfte ist unzulässig; unionsrechtlich besteht **keine** pauschale 10-Jahres-Grenze (11
      Jahre bei 20 Jahren Laufzeit ohne engere nationale Grenze und bei gegebener Erforderlichkeit
      → `.ja`; 21 Jahre bei 20 Jahren Laufzeit → `.nein`; engere nationale 10-Jahres-Grenze greift
      nur bei `some 10`); die Beschränkung auf einen Teil des Einkommens allein genügt ohne
      Erforderlichkeit (`some false` → `.nein`, `none` → `.offen`) nicht.
    * **Sprachabweichung DE vs. EN/FR in Art. 12 Abs. 2 Buchst. a:** Laufende Kontoführungspflicht
      spaltet `.euEinheitlichEnFrInklFuehrung` (`.ja`) von `.deWortlautNurEroeffnung` (`.nein`).
    * **Art. 12 Abs. 4:** Ablehnung einer gleichwertigen Fremdversicherung ist unzulässig (`.nein`),
      bei ungeklärter Gleichwertigkeit ehrlich `.offen`. -/
theorem art12_kopplung_buendelung_afub_und_versicherung :
    -- Bündelungsgeschäft stets zulässig, reines Kopplungsgeschäft verboten:
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung true .keineAusnahme = .ja ∧
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false .keineAusnahme = .nein ∧
    -- EuGH AFUB C-778/18: gesamte Einkünfte stets unzulässig:
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true true (some true) 10 20 none) = .nein ∧
    -- Keine unionsweite 10-Jahres-Grenze: 11 Jahre bei 20 Jahren Laufzeit mit Erforderlichkeit → `.ja`!
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true false (some true) 11 20 none) = .ja ∧
    -- Kreditlaufzeit bleibt Obergrenze (`20` vs. `21` Jahre ohne engere nationale Grenze):
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true false (some true) 20 20 none) = .ja ∧
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true false (some true) 21 20 none) = .nein ∧
    -- Nationale Höchstdauer (z. B. französisches Dekret `some 10`) wirkt getrennt (`10` vs. `11`):
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true false (some true) 10 20 (some 10)) = .ja ∧
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true false (some true) 11 20 (some 10)) = .nein ∧
    -- Teil-Einkommen allein genügt ohne Erforderlichkeit (Rn. 60–62) nicht (`.nein` bzw. `.offen`):
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true false (some false) 10 20 none) = .nein ∧
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.zahlungsOderSparkontoAbs2a true true true false none 10 20 none) = .offen ∧
    -- Sprachabweichung Art. 12 Abs. 2 Buchst. a DE („eröffnen“) vs. EN/FR („open or maintain“):
    paketGeschaeftZulaessigArt12 .deWortlautNurEroeffnung false
      (.zahlungsOderSparkontoAbs2a true true true false (some true) 10 20 none) = .nein ∧
    paketGeschaeftZulaessigArt12 .deWortlautNurEroeffnung false
      (.zahlungsOderSparkontoAbs2a true true false false (some true) 10 20 none) = .ja ∧
    -- Art. 12 Abs. 3 Stichtag 20. 3. 2014 (beidseitige Kante `20140320` vs. `20140321`):
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.nutzenNachweisBehoerdeAbs3 true 20140320 (some true)) = .nein ∧
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.nutzenNachweisBehoerdeAbs3 true 20140321 (some true)) = .ja ∧
    paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
      (.nutzenNachweisBehoerdeAbs3 true 20140321 none) = .offen ∧
    -- Art. 12 Abs. 4 Versicherungspolice eines anderen Anbieters:
    versicherungsPraxisKonformArt12Abs4 ⟨true, true, true, some true, false⟩ = .nein ∧
    versicherungsPraxisKonformArt12Abs4 ⟨true, true, true, some true, true⟩ = .ja ∧
    versicherungsPraxisKonformArt12Abs4 ⟨true, true, true, none, false⟩ = .offen := by
  decide

/-- Universeller Satz (Art. 12 Abs. 1): Jedes echte Bündelungsgeschäft (`kreditSeparatErhaeltlich =
    true`) ist unter beiden Lesarten und unabhängig von Kopplungsausnahmen unionsrechtlich zulässig. -/
theorem art12_buendelung_stets_erlaubt (l : LesartArt12Abs2aKontofuehrung)
    (a : KopplungsAusnahmeArt12) :
    paketGeschaeftZulaessigArt12 l true a = .ja := rfl

/-- Art. 14 & Art. 17: Beidseitige Frist-, Stichtags-, Schwellen- und Rundungsgrenzen:
    * Art. 14 Abs. 6: Mindestfrist `6` vs. `7` Tage; Annahmesperre `10` vs. `11` Tage; bei
      kombinierten Fristen (`2` Tage Bedenkzeit + `10` Tage Widerrufsfrist = `12` Tage gesamt)
      ist eine Annahmesperre nur bis `2` Tage zulässig (`3` oder `10` Tage → `false`!); Annahme
      am Tag `10` vs. Tag `11`; Alt-Merkblatt-Übergang `20190321` vs. `20190322`.
    * Art. 17 Abs. 5–6: Festzins-Anfangsperiode `4` vs. `5` Jahre; Warnhinweis bei ungedeckeltem
      Zins.
    * Anhang I Abschnitt I Anm. d: Rundung `344` Bp (`3,44 %` → `3,4 %`) vs. `345` Bp
      (`3,45 %` → `3,5 %`). -/
theorem art14_und_art17_fristen_schwellen_und_rundung :
    -- Art. 14 Abs. 6: 6 vs. 7 Tage Mindestfrist
    fristRegelungKonformArt14Abs6 ⟨.bedenkzeitVorVertragsschluss, 6, 0, true, 0⟩ = false ∧
    fristRegelungKonformArt14Abs6 ⟨.bedenkzeitVorVertragsschluss, 7, 0, true, 0⟩ = true ∧
    -- Unverbindliches Angebot in der Bedenkzeit verstößt gegen Art. 14 Abs. 6 UAbs. 3 Buchst. a:
    fristRegelungKonformArt14Abs6 ⟨.bedenkzeitVorVertragsschluss, 7, 0, false, 0⟩ = false ∧
    -- Art. 14 Abs. 6 UAbs. 4: Annahmesperre 10 vs. 11 Tage (bei 14-tägiger Bedenkzeit)
    fristRegelungKonformArt14Abs6 ⟨.bedenkzeitVorVertragsschluss, 14, 0, true, 10⟩ = true ∧
    fristRegelungKonformArt14Abs6 ⟨.bedenkzeitVorVertragsschluss, 14, 0, true, 11⟩ = false ∧
    -- Kombination (2 Tage Bedenkzeit + 10 Tage Widerrufsfrist = 12 Tage gesamt):
    -- Annahmesperre darf NUR ≤ bedenkzeitTage (2) sein, niemals 10 Tage!
    fristRegelungKonformArt14Abs6 ⟨.kombinationBeides, 2, 10, true, 2⟩ = true ∧
    fristRegelungKonformArt14Abs6 ⟨.kombinationBeides, 2, 10, true, 3⟩ = false ∧
    fristRegelungKonformArt14Abs6 ⟨.kombinationBeides, 2, 10, true, 10⟩ = false ∧
    -- Reines Widerrufsrecht: 7 Tage zulässig, jede Annahmesperre unzulässig:
    fristRegelungKonformArt14Abs6 ⟨.widerrufsrechtNachVertragsschluss, 0, 7, false, 0⟩ = true ∧
    fristRegelungKonformArt14Abs6 ⟨.widerrufsrechtNachVertragsschluss, 0, 7, false, 1⟩ = false ∧
    verbraucherDarfAngebotAnnehmenArt14Abs6 10 10 = false ∧
    verbraucherDarfAngebotAnnehmenArt14Abs6 10 11 = true ∧
    -- Art. 14 Abs. 11: Zwingende Aushändigung nur bei reiner Bedenkzeit ohne Widerrufsrecht
    vertragsentwurfPflichtArt14Abs11 .bedenkzeitVorVertragsschluss = .zwingendeAushaendigung ∧
    vertragsentwurfPflichtArt14Abs11 .widerrufsrechtNachVertragsschluss = .angebotDerAushaendigung ∧
    -- Art. 14 Abs. 5: Alt-Merkblatt-Übergang beidseitige Kante `20190321` vs. `20190322`
    altMerkblattUebergangZulaessigArt14Abs5 20140319 true 20190321 = true ∧
    altMerkblattUebergangZulaessigArt14Abs5 20140319 true 20190322 = false ∧
    -- Art. 13 Abs. 1 Buchst. g (EuGH C-85/24 VKI/BAWAG): 1 repräsentatives Beispiel genügt
    repraesentativesBeispielAusreichendArt13Abs1g 1 (some true) = .ja ∧
    repraesentativesBeispielAusreichendArt13Abs1g 0 (some true) = .nein ∧
    -- Art. 17 Abs. 5–6: 4 vs. 5 Jahre Anfangs-Festzinsperiode & ungedeckelter variabler Zins
    bestimmeZusatzEffektivzinsPflichtArt17 true true 4 false = .risikoBeispielMitUngedeckeltWarnungAbs6 ∧
    bestimmeZusatzEffektivzinsPflichtArt17 true true 5 false = .beispielNurFuerAnfangsFestzinsperiodeAbs5 ∧
    bestimmeZusatzEffektivzinsPflichtArt17 true false 0 true = .risikoBeispielOhneUngedeckeltWarnungAbs6 ∧
    -- Anhang I: Rundungskante `344` vs. `345` Bp & fiktive Obergrenzen 170 000 EUR vs. 1 500 EUR
    rundeEffektivzinsAufZehntelAnhangI 344 = 34 ∧
    rundeEffektivzinsAufZehntelAnhangI 345 = 35 ∧
    fiktiveKreditobergrenzeAnhangI true false = 17000000 ∧
    fiktiveKreditobergrenzeAnhangI false false = 150000 := by
  decide

end EuLawLean.Wohnimmobilienkredit
