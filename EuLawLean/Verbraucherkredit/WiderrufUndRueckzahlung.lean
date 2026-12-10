import EuLawLean.Verbraucherkredit.KreditwuerdigkeitUndWerbung

/-!
# Verbraucherkreditrichtlinie (CCD2): Widerruf, verbundene Verträge, vorzeitige Rückzahlung, Zinsbegrenzung und Sanktionen (Art. 26–27, 29, 31, 44 RL (EU) 2023/2225)

Rechtsakt: Richtlinie (EU) 2023/2225 des Europäischen Parlaments und des Rates vom 18. Oktober 2023
über Verbraucherkreditverträge und zur Aufhebung der Richtlinie 2008/48/EG, konsolidierte Fassung
vom 30. 10. 2023 einschließlich Berichtigung ABl. L 90798 vom 22. 9. 2026 (`02023L2225-20231030`;
Erwägungsgründe aus Erstfassung `32023L2225`).

System- und Quellenhinweise (`02023L2225-20231030` und `02011L0083-20260927`):
* **Art. 26 Abs. 2 vs. RL 2008/48/EG (*Volkswagen Bank*, *BMW Bank*) vs. VRRL Art. 16b Abs. 1
  UAbs. 3 & Abs. 2 Buchst. c**:
  - Art. 26 Abs. 2 Satz 1 begrenzt das Widerrufsrecht bei Neuverträgen ab 20. 11. 2026 im Falle
    fehlender Vertragsbedingungen oder Art.-20/21-Informationen hart auf **12 Monate und 14 Tage**
    nach Vertragsschluss (anders als Art. 14 RL 2008/48/EG für Altverträge, wo nach EuGH
    *Volkswagen Bank* C-33/20 u. a. keine Höchstfrist bestand). Satz 2 nimmt jedoch den Fall aus,
    dass der Verbraucher nicht gemäß Art. 21 Abs. 1 UAbs. 1 Buchst. p über sein Widerrufsrecht
    belehrt wurde (spiegelbildlich zu VRRL Art. 16b Abs. 1 UAbs. 3 Satz 2; im Gegensatz zu VRRL
    Art. 10 Abs. 1 bei allgemeinen Fernabsatz- und AGV-Verträgen).
  - **Vollständige beiderseitige Erfüllung (*BMW Bank* C-38/21 vs. VRRL Art. 16b Abs. 2 Buchst. c)**:
    In EuGH *BMW Bank* (C-38/21 u. a., Urteil vom 21. 12. 2023 zu Art. 14 RL 2008/48/EG) hat der
    Gerichtshof klargestellt, dass (1) **vor vollständiger Erfüllung** der Einwand des
    **Rechtsmissbrauchs** bzw. der Verwirkung gegen die späte Ausübung des Widerrufsrechts
    **ausgeschlossen** ist, (2) das Widerrufsrecht jedoch nach **vollständiger Erfüllung des
    Kreditvertrags durch beide Parteien** nicht mehr ausgeübt werden kann. Anders als **VRRL
    Art. 16b Abs. 2 Buchst. c** (ausdrückliche gesetzliche Ausnahme bei auf ausdrückliches
    Verlangen des Verbrauchers beiderseits voll erfülltem Vertrag) enthält **CCD2 Art. 26** keine
    geschriebene Erfüllungsausnahme; die Übertragbarkeit von *BMW Bank* auf CCD2 Art. 26 wird
    daher explizit über `LesartVollstaendigeErfuellungArt26` und `vertragVollstaendigErfuellt :
    Option Bool` abgebildet (kein unbedingtes `.ja` an Tag 2000 bei ungeklärter Erfüllung!).
* **Veraltete Verweise auf die aufgehobene RL 2002/65/EG (Art. 10 Abs. 7, Art. 11 Abs. 6 und
  Art. 26 Abs. 7 sowie Art. 10 Abs. 1–2, Art. 11 Abs. 1)**: Alle diese Normen der CCD2 verweisen
  weiterhin auf die RL 2002/65/EG (Fernabsatz von Finanzdienstleistungen), obwohl diese durch
  **Art. 3 RL (EU) 2023/2673** bereits mit Wirkung vom **19. Juni 2026** (fünf Monate vor dem
  Geltungsbeginn der CCD2 am 20. 11. 2026) aufgehoben und in Kapitel IIIa der VRRL 2011/83/EU
  (Art. 16a–16e) überführt wurde; Verweise gelten nach Art. 3 RL (EU) 2023/2673 als Verweise auf
  VRRL 2011/83/EU, und für das Widerrufsrecht greift materiell der Sektorvorrang des **VRRL
  Art. 16b Abs. 6**.
* **Art. 44 Abs. 2 vs. VRRL Art. 24 Abs. 3–4 (Sanktionen bei CPC-Verstößen nach Art. 21 VO (EU)
  2017/2394)**: Anders als im ursprünglichen Kommissionsvorschlag (COM(2021) 347 final) und anders
  als in der Omnibus-Richtlinie (EU) 2019/2161 (**VRRL Art. 24 Abs. 3–4** mit 4 % Jahresumsatz bzw.
  2 Mio. EUR Mindesthöchstbetrag) verlangt der verabschiedete **Art. 44 Abs. 2 RL (EU) 2023/2225**
  lediglich die Möglichkeit wirksamer, verhältnismäßiger und abschreckender Geldbußen im
  Verwaltungs- oder Gerichtsverfahren ohne unionsweite 4-%- oder 2-Mio.-EUR-Mindesthöchstgrenze.

Modelliert:
* **Art. 26 Abs. 1–3, 5–8**: 14-Kalendertage-Widerrufsrecht ohne Angabe von Gründen, Fristbeginn
  ab Vertragsschluss oder späterem Erhalt der Vertragsbedingungen und Art.-20/21-Informationen,
  Absendung wahrt Frist; harte Höchstfrist **12 Monate und 14 Tage** bei fehlenden Informationen
  mit Gegenausnahme für fehlende Widerrufsbelehrung nach Art. 21 Abs. 1 UAbs. 1 Buchst. p;
  ausdrückliche Prüfung der vollständigen beiderseitigen Erfüllung (`vertragVollstaendigErfuellt`,
  `LesartVollstaendigeErfuellungArt26`); Verlängerung bei verbundenem Warenkauf mit längerem
  Rückgaberecht (> 14 Tage, Abs. 3); 30-Kalendertage-Rückzahlungsfrist für Kapital und vereinbarte
  Sollzinsen (Abs. 5); automatische Lösung von Nebenleistungen (Abs. 6); Verdrängung allgemeiner
  Fernabsatz-Finanzdienstleistungsregeln (Abs. 7 i. V. m. VRRL Art. 16b Abs. 6) und
  mitgliedstaatliche Notar-Ausnahme (Abs. 8).
* **Art. 27 Abs. 1–2**: Verbundene Kreditverträge — automatischer Durchgriff bei Ausübung eines
  unionsrechtlichen Widerrufsrechts für den Waren- oder Dienstleistungsvertrag (Abs. 1) sowie
  subsidiärer Einwendungsdurchgriff gegen den Kreditgeber bei Nicht-, Teil- oder Schlechterfüllung
  nach erfolgloser Geltendmachung gegenüber dem Lieferanten (Abs. 2).
* **Art. 29 Abs. 1–5**: Jederzeitiges Recht auf vorzeitige Rückzahlung; anteilige Gesamtkosten-
  ermäßigung einschließlich laufzeitunabhängiger Kreditgeberkosten (*Lexitor*-Kodifizierung,
  C-383/18, i. V. m. ErwG 70 zur Abgrenzung direkt an Dritte gezahlter laufzeitunabhängiger
  Steuern/Entgelte); Entschädigungs-Obergrenzen **1 %** bei Restlaufzeit > 1 Jahr vs. **0,5 %**
  bei Restlaufzeit ≤ 1 Jahr (exakt über Kreuzmultiplikation ohne Rundungsfehler geprüft, mit
  parametrisierter Schaltjahr-Abhängigkeit `tageProJahr` `365` vs. `366`); Entschädigungsausschluss
  (Abs. 3: Restschuldversicherung, Überziehungsmöglichkeit, kein fester Sollzinssatz);
  **centgenaue** mitgliedstaatliche Befreiungsschwelle **≤ 1 000 000 Cent (10 000,00 EUR) binnen
  12 Monaten** (Abs. 4 Buchst. a — kein Abrunden von `10 000,01 EUR` unter die Schwelle, und bei
  unionsrechtswidrig hoher MS-Schwelle `> 10 000 EUR` bleiben Beträge `≤ 1 000 000` Cent eindeutig
  entschädigungsfrei statt `.offen`!); Verlustnachweis-Ausnahme (Abs. 4 Buchst. b) sowie absolute
  Deckelung auf den ersparten Zinsbetrag (Abs. 5).
* **Art. 31 Abs. 1–4**: Pflicht der Mitgliedstaaten zur Einführung wirksamer Maßnahmen gegen
  übermäßig hohe Sollzinssätze, effektive Jahreszinssätze oder Gesamtkosten („wie etwa
  Obergrenzen“) ohne EU-weit einheitliche numerische Obergrenze, fakultative Gebührenverbote
  (Abs. 2) sowie Berichtsstichtage (2026, 2027, 2029).
* **Art. 44 Abs. 1–3**: Wirksame, verhältnismäßige und abschreckende Sanktionen; zwingende
  Geldbußenmöglichkeit im Verwaltungs- oder Gerichtsverfahren bei CPC-Verstößen nach Art. 21
  VO (EU) 2017/2394 im direkten Strukturvergleich zu VRRL Art. 24 Abs. 3–4 (4 % / 2 Mio. EUR)
  sowie Veröffentlichungsvorbehalt für Verwaltungssanktionen (Finanzmarktstabilität und
  Verhältnismäßigkeit).

Lesarten:
* `LesartVollstaendigeErfuellungArt26`: Zur Auswirkung einer vollständigen beiderseitigen
  Vertragserfüllung vor Ausübung des Widerrufsrechts nach CCD2 Art. 26 (insbesondere bei
  fehlender Widerrufsbelehrung nach Art. 26 Abs. 2 Satz 2):
  - `bmwBankUebertragung`: Überträgt EuGH *BMW Bank* (C-38/21 u. a. zu RL 2008/48/EG) auf CCD2
    Art. 26 — nach vollständiger beiderseitiger Erfüllung erlischt das Widerrufsrecht (`.nein`).
  - `wortlautOhneAusnahmeWieVrrl16b2c`: Folgt dem Wortlaut von CCD2 Art. 26, der (im Gegensatz zu
    VRRL Art. 16b Abs. 2 Buchst. c) keine gesetzliche Erfüllungsausnahme nennt — nach
    vollständiger Erfüllung bleibt das Ergebnis bis zu einer EuGH-Klärung für CCD2 `.offen`.

Abgrenzungs- und Modellhinweise zu Art. 29:
* **Freigrenze (Cliff) vs. Freibetrag (marginal) oberhalb von 10 000 EUR (Art. 29 Abs. 4 Buchst. a)**:
  Der Wortlaut („wenn der Betrag der vorzeitigen Rückzahlung den im nationalen Recht vorgesehenen
  Schwellenwert überschreitet“) erlaubt nationalen Umsetzungen, bei Überschreiten der Schwelle
  entweder den gesamten Rückzahlungsbetrag (Freigrenze / Cliff) oder nur den die Schwelle
  übersteigenden Teil (Freibetrag / Excess-only) als Bemessungsgrundlage heranzuziehen; das
  Modell prüft die 1-%- bzw. 0,5-%-Grenze auf dem übergebenen `vorzeitigZurueckgezahltCent`
  (Freigrenzen-Lesart; bei einer nationalen Freibetrags-Lesart ist der übersteigende Betrag als
  Bemessungsgrundlage zu übergeben).
* **Schaltjahr-Abhängigkeit (`tageProJahr`)**: Die Grenze „ein Jahr überschreitet“ in Art. 29
  Abs. 2 UAbs. 2 (1 % vs. 0,5 %) hängt kalendarisch von Schaltjahren ab (`365` Tage im Normaljahr
  vs. `366` Tage im Schaltjahr) und wird deshalb explizit über `tageProJahr` parametrisiert.

Nicht modelliert:
* Exakte kalendarische Fristberechnung für Monatslängen und Feiertage nach VO (EWG, Euratom)
  Nr. 1182/71 (`tageProZwoelfMonate` und `tageProJahr` werden parametrisiert übergeben).
* Historische Verkürzungsoption nach Art. 26 Abs. 4 (bestehendes nationales Recht vom 19. 11. 2023),
  nationale Ausführungsfristen (Art. 26 Abs. 9), nationale Gesamtschuldnerhaftung (Art. 27 Abs. 3)
  sowie die mathematische Effektivzinsformel (Art. 30 und Anhang III).
-/

namespace EuLawLean.Verbraucherkredit

open EuLawLean

/-! ## Gesetzliche Frist-, Prozent- und Schwellenkonstanten -/

/-- Reguläre Widerrufsfrist nach Art. 26 Abs. 1 UAbs. 1: 14 Kalendertage. -/
def widerrufsfristKalendertage : Nat := 14

/-- Rückzahlungsfrist des Verbrauchers nach Absendung der Widerrufserklärung (Art. 26 Abs. 5
    UAbs. 1 Buchst. b): 30 Kalendertage. -/
def widerrufRueckzahlungsfristTage : Nat := 30

/-- Höchstzulässige mitgliedstaatliche Befreiungsschwelle für vorzeitige Rückzahlungen innerhalb
    eines Zwölfmonatszeitraums nach Art. 29 Abs. 4 Buchst. a in Eurocent:
    10 000,00 EUR = 1 000 000 Cent (centgenau, damit z. B. 10 000,01 EUR = 1 000 001 Cent
    nicht durch Ganzzahldivision unter die Schwelle abgerundet wird!). -/
def vorzeitigeRueckzahlungSchwelleMaxCent : Nat := 1000000

/-- Berichtspflicht der Mitgliedstaaten zu Art.-31-Maßnahmen und Mitteilungsfrist zu Art. 44:
    20. November 2026. -/
def berichtspflichtMsArt31 : DatumZahl := 20261120

/-- Veröffentlichungspflicht der Kommission nach Art. 31 Abs. 3: 20. November 2027. -/
def veroeffentlichungKommissionArt31 : DatumZahl := 20271120

/-- EBA-Evaluierungsbericht nach Art. 31 Abs. 4: 20. November 2029. -/
def berichtEbaArt31 : DatumZahl := 20291120

/-! ## Wörtliche Zitate (`02023L2225-20231030`, `32023L2225` und `02011L0083-20260927`) -/

def art10_7 : Zitat := zitat "02023L2225-20231030" "Art. 10 Abs. 7"
  "Bei fernmündlicher Kommunikation im Sinne von Artikel 3 Absatz 3 der Richtlinie 2002/65/EG \
  muss abweichend von Absatz 5 des vorliegenden Artikels die nach Artikel 3 Absatz 3 Buchstabe b \
  zweiter Gedankenstrich der genannten Richtlinie zur Verfügung zu stellende Beschreibung der \
  Hauptmerkmale der Finanzdienstleistung zumindest die in Absatz 3 des vorliegenden Artikels \
  vorgesehenen Angaben enthalten. In diesem Fall stellt der Kreditgeber und gegebenenfalls der \
  Kreditvermittler dem Verbraucher das Formular „Europäische Standardinformationen für \
  Verbraucherkredite“ auf einem dauerhaften Datenträger unverzüglich nach Abschluss des \
  Kreditvertrags zur Verfügung."

def art11_6 : Zitat := zitat "02023L2225-20231030" "Art. 11 Abs. 6"
  "Bei fernmündlicher Kommunikation im Sinne von Artikel 3 Absatz 3 der Richtlinie 2002/65/EG \
  muss abweichend von Absatz 4 des vorliegenden Artikels die nach Artikel 3 Absatz 3 Buchstabe b \
  zweiter Gedankenstrich der genannten Richtlinie zur Verfügung zu stellende Beschreibung der \
  Hauptmerkmale der Finanzdienstleistung zumindest die in Absatz 2 des vorliegenden Artikels \
  vorgesehenen Angaben enthalten. In diesem Fall stellt der Kreditgeber und gegebenenfalls der \
  Kreditvermittler dem Verbraucher das Formular „Europäische Informationen für Verbraucherkredite“ \
  auf einem dauerhaften Datenträger unverzüglich nach Abschluss des Kreditvertrags zur Verfügung."

def art26_1 : Zitat := zitat "02023L2225-20231030" "Art. 26 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass der Verbraucher den Kreditvertrag innerhalb einer Frist \
  von 14 Kalendertagen ohne Angabe von Gründen widerrufen kann. Die in Unterabsatz 1 genannte \
  Widerrufsfrist beginnt entweder a) am Tag des Abschlusses des Kreditvertrags oder b) an dem Tag, \
  an dem der Verbraucher die Vertragsbedingungen und die Informationen gemäß den Artikeln 20 und 21 \
  erhält, sofern dieser Tag nach dem in Buchstabe a des vorliegenden Unterabsatzes genannten Tag \
  liegt. Die in Unterabsatz 1 genannte Frist gilt als gewahrt, wenn die in Absatz 5 Unterabsatz 1 \
  Buchstabe a genannte Mitteilung vom Verbraucher vor Fristablauf an den Kreditgeber abgesandt \
  wird."

def art26_2 : Zitat := zitat "02023L2225-20231030" "Art. 26 Abs. 2"
  "Hat der Verbraucher die Vertragsbedingungen und Informationen gemäß den Artikeln 20 und 21 nicht \
  erhalten, so endet die Widerrufsfrist in jedem Fall 12 Monate und 14 Tage nach Abschluss des \
  Kreditvertrags. Dies gilt nicht, wenn der Verbraucher nicht gemäß Artikel 21 Absatz 1 Unterabsatz \
  1 Buchstabe p über sein Widerrufsrecht belehrt wurde."

def art26_3 : Zitat := zitat "02023L2225-20231030" "Art. 26 Abs. 3"
  "Im Falle eines verbundenen Kreditvertrags über den Erwerb einer Ware mit Rückgaberecht, das für \
  einen bestimmten Zeitraum von mehr als 14 Kalendertagen die vollständige Rückerstattung einräumt, \
  verlängert sich das Widerrufsrecht auf die Dauer des Rückgaberechts."

def art26_5 : Zitat := zitat "02023L2225-20231030" "Art. 26 Abs. 5"
  "er zahlt dem Kreditgeber unverzüglich, in jedem Fall aber spätestens binnen 30 Kalendertagen \
  nach Absendung der in Buchstabe a genannten Mitteilung das Kapital einschließlich der ab dem Tag \
  der Inanspruchnahme des Kredits bis zum Tag der Rückzahlung des Kapitals aufgelaufenen Zinsen \
  zurück. Die in Unterabsatz 1 Buchstabe b genannten Zinsen sind auf der Grundlage des vereinbarten \
  Sollzinssatzes zu berechnen. Der Kreditgeber hat im Falle des Widerrufs keinen Anspruch auf \
  weitere vom Verbraucher zu leistende Entschädigungen, mit Ausnahme von Entschädigungen für \
  Entgelte, die der Kreditgeber an Behörden entrichtet hat und nicht zurückverlangen kann."

def art26_6 : Zitat := zitat "02023L2225-20231030" "Art. 26 Abs. 6"
  "Wird eine Nebenleistung im Zusammenhang mit dem Kreditvertrag vom Kreditgeber oder von einem \
  Dritten aufgrund einer Vereinbarung zwischen dem Dritten und dem Kreditgeber erbracht, so ist der \
  Verbraucher nicht mehr an den Vertrag über die Nebenleistung gebunden, wenn er das Recht auf \
  Widerruf des Kreditvertrags gemäß dem vorliegenden Artikel ausübt."

def art26_7 : Zitat := zitat "02023L2225-20231030" "Art. 26 Abs. 7"
  "Verfügt der Verbraucher über ein Widerrufsrecht nach den Absätzen 1, 5 und 6 des vorliegenden \
  Artikels, so finden die Artikel 6 und 7 der Richtlinie 2002/65/EG keine Anwendung."

def art26_8 : Zitat := zitat "02023L2225-20231030" "Art. 26 Abs. 8"
  "Die Mitgliedstaaten können vorsehen, dass die Absätze 1 bis 6 nicht für Kreditverträge gelten, \
  die nach nationalem Recht unter Mitwirkung eines Notars geschlossen werden müssen, sofern der \
  Notar bestätigt, dass die Rechte des Verbrauchers gemäß den Artikeln 10, 11, 20 und 21 gewahrt \
  sind."

def art27_1 : Zitat := zitat "02023L2225-20231030" "Art. 27 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass ein Verbraucher, der in Bezug auf einen Vertrag über \
  die Lieferung von Waren oder die Erbringung von Dienstleistungen das auf Unionsrecht beruhende \
  Widerrufsrecht ausgeübt hat, nicht mehr an einen damit verbundenen Kreditvertrag gebunden ist."

def art27_2 : Zitat := zitat "02023L2225-20231030" "Art. 27 Abs. 2"
  "Werden die unter einen verbundenen Kreditvertrag fallenden Waren oder Dienstleistungen nicht \
  oder nur teilweise geliefert bzw. erbracht oder entsprechen sie nicht dem Vertrag über die \
  Lieferung oder Erbringung, so kann der Verbraucher Rechte gegen den Kreditgeber geltend machen, \
  wenn er nach den geltenden Rechtsvorschriften oder den Bestimmungen des Vertrags über die \
  Lieferung dieser Waren oder die Erbringung dieser Dienstleistungen seine Rechte gegenüber dem \
  Lieferanten oder dem Erbringer geltend gemacht hat, diese aber nicht durchsetzen konnte. Die \
  Mitgliedstaaten bestimmen, in welchem Maße und unter welchen Bedingungen diese Rechte ausgeübt \
  werden können."

def art29_1 : Zitat := zitat "02023L2225-20231030" "Art. 29 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass der Verbraucher jederzeit das Recht auf vorzeitige \
  Rückzahlung hat. In solchen Fällen hat der Verbraucher das Recht auf eine Ermäßigung der \
  Gesamtkosten des Kredits für den Verbraucher für die verbleibende Laufzeit des Vertrags. Bei der \
  Berechnung dieser Ermäßigung werden alle Kosten berücksichtigt, die dem Verbraucher vom \
  Kreditgeber auferlegt werden."

def art29_2 : Zitat := zitat "02023L2225-20231030" "Art. 29 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass der Kreditgeber im Falle der vorzeitigen Rückzahlung \
  eine angemessene und objektiv gerechtfertigte Entschädigung für die möglicherweise entstandenen, \
  unmittelbar mit der vorzeitigen Rückzahlung zusammenhängenden Kosten verlangen kann, wenn die \
  vorzeitige Rückzahlung in einen Zeitraum fällt, für den ein fester Sollzinssatz vereinbart wurde. \
  Die in Unterabsatz 1 genannte Entschädigung darf 1 % des vorzeitig zurückgezahlten Kreditbetrags \
  nicht überschreiten, wenn der Zeitraum zwischen der vorzeitigen Rückzahlung und dem vereinbarten \
  Ende der Laufzeit des Kreditvertrags ein Jahr überschreitet. Überschreitet dieser Zeitraum nicht \
  ein Jahr, so darf die Entschädigung 0,5 % des vorzeitig zurückgezahlten Kreditbetrags nicht \
  überschreiten."

def art29_3 : Zitat := zitat "02023L2225-20231030" "Art. 29 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass der Kreditgeber keine Entschädigung nach Absatz 2 \
  verlangen kann, wenn eine der folgenden Bedingungen erfüllt ist: a) Die Rückzahlung erfolgt \
  aufgrund eines Versicherungsvertrags, der vereinbarungsgemäß die Rückzahlung des Kredits \
  gewährleisten soll; b) der Kredit wird in Form einer Überziehungsmöglichkeit eingeräumt; c) die \
  Rückzahlung fällt in einen Zeitraum, für den kein fester Sollzinssatz vereinbart wurde."

def art29_4 : Zitat := zitat "02023L2225-20231030" "Art. 29 Abs. 4"
  "Abweichend von Absatz 2 können die Mitgliedstaaten vorsehen, dass a) der Kreditgeber die in \
  Absatz 2 genannte Entschädigung nur dann verlangen kann, wenn der Betrag der vorzeitigen \
  Rückzahlung den im nationalen Recht vorgesehenen Schwellenwert überschreitet, der innerhalb eines \
  Zwölfmonatszeitraums nicht höher als 10 000 EUR sein darf; b) der Kreditgeber ausnahmsweise eine \
  höhere Entschädigung verlangen kann, wenn der Kreditgeber nachweist, dass der aus der vorzeitigen \
  Rückzahlung entstandene Verlust den nach Absatz 2 bestimmten Betrag übersteigt. Übersteigt die \
  vom Kreditgeber beanspruchte Entschädigung den aufgrund der vorzeitigen Rückzahlung tatsächlich \
  erlittenen Verlust, so hat der Verbraucher Anspruch auf eine entsprechende Verminderung."

def art29_5 : Zitat := zitat "02023L2225-20231030" "Art. 29 Abs. 5"
  "Keinesfalls darf die in Absatz 2 und Absatz 4 Buchstabe b genannte Entschädigung den Zinsbetrag \
  übersteigen, den der Verbraucher im Zeitraum zwischen der vorzeitigen Rückzahlung und dem \
  vereinbarten Ende der Laufzeit des Kreditvertrags bezahlt hätte."

def art31_1 : Zitat := zitat "02023L2225-20231030" "Art. 31 Abs. 1"
  "Die Mitgliedstaaten führen Maßnahmen ein, um Missbrauch wirksam zu verhindern und \
  sicherzustellen, dass Verbrauchern keine übermäßig hohen Sollzinssätze, effektiven \
  Jahreszinssätze oder Gesamtkosten des Kredits für den Verbraucher in Rechnung gestellt werden \
  können, wie etwa Obergrenzen."

def art31_2 : Zitat := zitat "02023L2225-20231030" "Art. 31 Abs. 2"
  "Die Mitgliedstaaten können Verbote oder Beschränkungen in Bezug auf bestimmte auf ihrem \
  Hoheitsgebiet von Kreditgebern erhobene Gebühren oder Entgelte erlassen."

def art31_3 : Zitat := zitat "02023L2225-20231030" "Art. 31 Abs. 3"
  "Bis zum 20. November 2027 macht die Kommission die von den Mitgliedstaaten gemäß Absatz 1 \
  eingeführten Maßnahmen öffentlich zugänglich. Die Mitgliedstaaten erstatten der Kommission bis \
  zum 20. November 2026 über diese Maßnahmen Bericht."

def art44_1 : Zitat := zitat "02023L2225-20231030" "Art. 44 Abs. 1"
  "Die Mitgliedstaaten erlassen Vorschriften über die Sanktionen, die bei Verstößen gegen die gemäß \
  dieser Richtlinie erlassenen nationalen Vorschriften zu verhängen sind, und treffen alle für die \
  Anwendung der Sanktionen erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein."

def art44_2 : Zitat := zitat "02023L2225-20231030" "Art. 44 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass im Rahmen der Verhängung von Sanktionen nach Artikel 21 \
  der Verordnung (EU) 2017/2394 entweder Geldbußen im Verwaltungsverfahren verhängt werden können \
  oder gerichtliche Verfahren zur Verhängung von Geldbußen eingeleitet werden können oder beides \
  erfolgen kann."

def art44_3 : Zitat := zitat "02023L2225-20231030" "Art. 44 Abs. 3"
  "Die Mitgliedstaaten sehen vor, dass die zuständigen Behörden jede Verwaltungssanktion, die bei \
  einem Verstoß gegen die nach dieser Richtlinie erlassenen Vorschriften im Verwaltungsverfahren \
  verhängt wird, öffentlich bekannt machen können, sofern eine solche Bekanntmachung die Stabilität \
  der Finanzmärkte nicht ernstlich gefährdet und den Beteiligten keinen unverhältnismäßigen Schaden \
  zufügt."

def erwg64_widerruf_12m : Zitat := zitat "32023L2225" "ErwG 64"
  "Um die Rechtssicherheit zu erhöhen, sollte die Widerrufsfrist jedoch in jedem Fall zwölf Monate \
  und 14 Tage nach Abschluss des Kreditvertrags ablaufen, wenn der Verbraucher die \
  Vertragsbedingungen und Informationen nicht gemäß dieser Richtlinie erhalten hat. Die \
  Widerrufsfrist sollte nicht ablaufen, wenn der Verbraucher über sein Widerrufsrecht nicht belehrt \
  wurde."

def erwg70_lexitor : Zitat := zitat "32023L2225" "ErwG 70"
  "Die Herabsetzung der Gesamtkosten des Kredits für den Verbraucher sollte proportional zur \
  verbleibenden Laufzeit des Kreditvertrags sein und sollte auch Kosten umfassen, die nicht von der \
  Laufzeit des Kreditvertrags abhängen, einschließlich derjenigen, die zum Zeitpunkt der Gewährung \
  des Kredits vollständig abgegolten sind. Steuern und Entgelte, die von einem Dritten erhoben und \
  direkt an diesen gezahlt werden und die nicht von der Laufzeit des Kreditvertrags abhängig sind, \
  sollten bei der Berechnung der Herabsetzung jedoch nicht berücksichtigt werden, da diese Kosten \
  nicht vom Kreditgeber auferlegt werden und daher vom Kreditgeber nicht einseitig geändert werden \
  können. Entgelte, die ein Kreditgeber zugunsten eines Dritten erhebt, sollten jedoch bei der \
  Berechnung der Herabsetzung berücksichtigt werden."

def erwg73_obergrenzen : Zitat := zitat "32023L2225" "ErwG 73"
  "Um den Verbraucherschutz zu verbessern, ohne den Mitgliedstaaten unnötige Beschränkungen \
  aufzuerlegen, sollten angemessene Maßnahmen, wie etwa Obergrenzen oder Wucherzinssätze, vorhanden \
  sein, um Missbrauch wirksam zu verhindern und um sicherzustellen, dass Verbrauchern keine \
  übermäßig hohen Sollzinssätze, effektiven Jahreszinsen oder Gesamtkosten von Krediten für den \
  Verbraucher in Rechnung gestellt werden."

def erwg91_cpc_geldbusse : Zitat := zitat "32023L2225" "ErwG 91"
  "Um sicherzustellen, dass die Behörden der Mitgliedstaaten wirksame, verhältnismäßige und \
  abschreckende Sanktionen für weitverbreitete Verstöße und für weitverbreitete Verstöße mit \
  unionsweiter Dimension verhängen können, die Gegenstand koordinierter Ermittlungs- und \
  Durchsetzungsmaßnahmen gemäß der Verordnung (EU) 2017/2394 des Europäischen Parlaments und des \
  Rates (19) sind, sollten Geldbußen als Sanktionselement für solche Verstöße eingeführt werden."

def vrrl_art16b_2_c : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 2 Buchst. c"
  "Verträge, die auf ausdrückliches Verlangen des Verbrauchers von beiden Seiten bereits voll \
  erfüllt sind, bevor der Verbraucher sein Widerrufsrecht ausübt."

def vrrl_art16b_6 : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 6"
  "Enthält ein anderer Unionsrechtsakt, der spezifische Finanzdienstleistungen regelt, \
  Vorschriften über das Widerrufsrecht, so gelten für diese spezifischen Finanzdienstleistungen \
  nur die Vorschriften über das Widerrufsrecht in dem genannten Unionsrechtsakt, sofern in dem \
  anderen Unionsrechtsakt nichts anderes bestimmt ist."

def vrrl_art24_3 : Zitat := zitat "02011L0083-20260927" "Art. 24 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass im Rahmen der Verhängung von Sanktionen nach Artikel \
  21 der Verordnung (EU) 2017/2394 entweder Geldbußen im Verwaltungsverfahren verhängt werden \
  können oder gerichtliche Verfahren zur Verhängung einer Geldbuße eingeleitet werden können oder \
  beides erfolgen kann, wobei sich der Höchstbetrag solcher Geldbußen auf mindestens 4 % des \
  Jahresumsatzes des Unternehmers in dem (den) betreffenden Mitgliedstaat(en) beläuft."

def vrrl_art24_4 : Zitat := zitat "02011L0083-20260927" "Art. 24 Abs. 4"
  "Für den Fall, dass eine Geldbuße gemäß Absatz 3 zu verhängen ist, jedoch keine Informationen \
  über den Jahresumsatz des Unternehmers verfügbar sind, sehen die Mitgliedstaaten die Möglichkeit \
  der Verhängung von Geldbußen mit einem Höchstbetrag von mindestens 2 Mio. EUR vor."

/-! ## Widerrufsrecht (Art. 26) -/

/-- Auslegungslesarten zur Auswirkung einer **vollständigen beiderseitigen Vertragserfüllung**
    vor Ausübung des Widerrufsrechts nach Art. 26 RL (EU) 2023/2225:
    * Hintergrund: In EuGH *BMW Bank* (verb. Rs. C-38/21, C-47/21, C-232/21, Urteil vom
      21. 12. 2023 zu Art. 14 RL 2008/48/EG) hat der Gerichtshof (1) **vor** vollständiger
      Erfüllung den Einwand des **Rechtsmissbrauchs** bzw. der Verwirkung ausdrücklich
      **ausgeschlossen**, (2) jedoch entschieden, dass das Widerrufsrecht nach **vollständiger
      Erfüllung des Kreditvertrags durch beide Parteien** nicht mehr ausgeübt werden kann.
    * Kontrast zu VRRL Art. 16b Abs. 2 Buchst. c: Dort ist der Ausschluss nach beiderseitiger
      Vollerfüllung auf ausdrückliches Verlangen des Verbrauchers gesetzlich verankert — in CCD2
      Art. 26 fehlt eine entsprechende geschriebene Ausnahme. -/
inductive LesartVollstaendigeErfuellungArt26 where
  /-- Überträgt die *BMW-Bank*-Rechtsprechung (C-38/21) auf CCD2 Art. 26: Nach vollständiger
      beiderseitiger Vertragserfüllung erlischt das Widerrufsrecht (`.nein`). -/
  | bmwBankUebertragung
  /-- Strenger Wortlaut von CCD2 Art. 26 (keine ausdrückliche Ausnahme wie VRRL Art. 16b Abs. 2
      Buchst. c): Bei beiderseitiger Vollerfüllung bleibt das Ergebnis bis zur Klärung durch den
      EuGH für CCD2 `.offen`. -/
  | wortlautOhneAusnahmeWieVrrl16b2c
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Widerrufsrechts nach Art. 26 Abs. 1–3 und 8.
    Tag 0 = Tag des Vertragsschlusses. Keine versteckten Standardwerte. -/
structure WiderrufFall where
  /-- Hat der Verbraucher die Vertragsbedingungen und sämtliche Art.-20/21-Informationen erhalten? -/
  alleArt20_21InfosErhalten : Bool
  /-- Tag ab Vertragsschluss, an dem der Verbraucher die Informationen nach Art. 20/21 erhielt
      (nur relevant bei `alleArt20_21InfosErhalten = true`). -/
  infoErhaltTag : Nat
  /-- Wurde der Verbraucher gemäß Art. 21 Abs. 1 UAbs. 1 Buchst. p über sein Widerrufsrecht belehrt? -/
  belehrtUeberWiderrufsrecht : Bool
  /-- Absendetag der Widerrufsmitteilung ab Vertragsschluss (Art. 26 Abs. 1 UAbs. 3). -/
  absendeTagAbVertragsschluss : Nat
  /-- Länge von 12 Monaten in Tagen (parametrisiert, z. B. `365` im Normaljahr, `366` im Schaltjahr). -/
  tageProZwoelfMonate : Nat
  /-- Handelt es sich um einen verbundenen Warenkauf-Kreditvertrag mit einem vertraglichen
      Rückgaberecht > 14 Tage mit vollständiger Rückerstattung (Art. 26 Abs. 3)?
      `0` = kein verlängertes Rückgaberecht. -/
  verbundenerWarenkaufRueckgaberechtTage : Nat
  /-- Greift eine mitgliedstaatliche Notar-Ausnahme nach Art. 26 Abs. 8 (Notarpflicht +
      notarielle Bestätigung der Wahrung der Art. 10, 11, 20 und 21)? -/
  notarAusnahmeAbs8AktivUndBestaetigt : Bool
  /-- Wurde der Kreditvertrag bereits vor Ausübung des Widerrufsrechts von beiden Parteien
      vollständig erfüllt (EuGH *BMW Bank* C-38/21 vs. VRRL Art. 16b Abs. 2 Buchst. c)?
      Kein versteckter positiver Standardwert: `none` liefert `.offen`, sofern das Widerrufsrecht
      nicht ohnehin bereits aus Frist- oder Notargründen `.nein` ist! -/
  vertragVollstaendigErfuellt : Option Bool := none
deriving DecidableEq, Repr

/-- Berechnet die maßgebliche Basis-Widerrufsfrist nach Art. 26 Abs. 1 und Abs. 3. -/
def basisWiderrufsdauerArt26 (f : WiderrufFall) : Nat :=
  max widerrufsfristKalendertage f.verbundenerWarenkaufRueckgaberechtTage

/-- Besteht am `absendeTagAbVertragsschluss` ein fristgerechtes und nicht durch vollständige
    Erfüllung ausgeschlossenes Widerrufsrecht nach Art. 26 Abs. 1–3 und 8?
    * Notar-Ausnahme (Abs. 8) schließt Abs. 1–6 aus (`.nein`).
    * Fehlende Widerrufsbelehrung nach Art. 21 Abs. 1 UAbs. 1 Buchst. p (Abs. 2 Satz 2): die
      Ausschlussfrist „12 Monate und 14 Tage“ gilt **nicht** (im Gegensatz zu Satz 1 für sonstige
      fehlende Art.-20/21-Informationen, und anders als unter RL 2008/48/EG / *Volkswagen Bank*
      C-33/20, wo auch für sonstige Pflichtangaben keine Höchstfrist galt).
    * **Vor vollständiger Erfüllung** (`vertragVollstaendigErfuellt = some false`): fristwahrende
      Ausübung ergibt `.ja` (EuGH *BMW Bank* C-38/21 schließt den Rechtsmissbrauchseinwand vor
      Vollerfüllung ausdrücklich aus!).
    * **Nach vollständiger beiderseitiger Erfüllung** (`vertragVollstaendigErfuellt = some true`):
      `.nein` unter `.bmwBankUebertragung`, `.offen` unter `.wortlautOhneAusnahmeWieVrrl16b2c`.
    * **Bei ungeklärter Erfüllung** (`vertragVollstaendigErfuellt = none`): ehrlich `.offen`
      (statt unbedingtem `.ja` an Tag 2000!), sofern nicht bereits Fristablauf oder Notar-Ausnahme
      zwingend `.nein` ergeben. -/
def widerrufFristgerechtArt26
    (lesartErfuellung : LesartVollstaendigeErfuellungArt26)
    (f : WiderrufFall) : Ergebnis :=
  if f.notarAusnahmeAbs8AktivUndBestaetigt then
    .nein
  else
    let fristGewahrt : Bool :=
      if !f.belehrtUeberWiderrufsrecht then
        -- Art. 26 Abs. 2 Satz 2: Ausschlussfrist greift nicht (parallel zu VRRL Art. 16b Abs. 1 UAbs. 3 S. 2)
        true
      else
        let dauer := basisWiderrufsdauerArt26 f
        let absolutEnde := f.tageProZwoelfMonate + widerrufsfristKalendertage
        if !f.alleArt20_21InfosErhalten then
          f.absendeTagAbVertragsschluss ≤ max absolutEnde dauer
        else
          let normalEnde := f.infoErhaltTag + dauer
          let fristEnde :=
            if f.verbundenerWarenkaufRueckgaberechtTage > widerrufsfristKalendertage then
              normalEnde
            else
              min normalEnde absolutEnde
          f.absendeTagAbVertragsschluss ≤ fristEnde
    if !fristGewahrt then
      .nein
    else
      match f.vertragVollstaendigErfuellt with
      | some false => .ja
      | some true =>
        match lesartErfuellung with
        | .bmwBankUebertragung => .nein
        | .wortlautOhneAusnahmeWieVrrl16b2c => .offen
      | none => .offen

/-- Ist die Rückzahlung des Kapitals nebst vereinbarten Sollzinsen nach Widerruf fristgerecht
    gemäß Art. 26 Abs. 5 UAbs. 1 Buchst. b (spätestens binnen 30 Kalendertagen nach Absendung)? -/
def widerrufRueckzahlungFristgerechtArt26Abs5 (tageNachAbsendung : Nat) : Bool :=
  tageNachAbsendung ≤ widerrufRueckzahlungsfristTage

/-! ## Verbundene Kreditverträge (Art. 27) -/

/-- Sachverhalt zur Prüfung des Durchgriffs bei verbundenen Kreditverträgen nach Art. 27 Abs. 1–2. -/
structure VerbundenerKreditFall where
  /-- Liegt ein verbundener Kreditvertrag i. S. d. Art. 3 Nr. 20 vor (ausschließliche Finanzierung
      + wirtschaftliche Einheit)? -/
  istVerbundenerKredit : Bool
  /-- Hat der Verbraucher ein auf Unionsrecht beruhendes Widerrufsrecht für den Waren- oder
      Dienstleistungsvertrag wirksam ausgeübt (Art. 27 Abs. 1)? -/
  euWiderrufGrundvertragAusgeuebt : Bool
  /-- Liegt eine Nicht-, Teil- oder Schlechterfüllung des Grundvertrags vor (Art. 27 Abs. 2)? -/
  leistungsstoerungGrundvertrag : Bool
  /-- Hat der Verbraucher seine Rechte gegenüber dem Lieferanten/Erbringer geltend gemacht,
      diese aber nicht durchsetzen können (Subsidiarität nach Art. 27 Abs. 2)? -/
  rechteGegenLieferantErfolglos : Bool
deriving DecidableEq, Repr

/-- Bindungswegfall am verbundenen Kreditvertrag infolge EU-Widerrufs des Grundvertrags (Art. 27 Abs. 1). -/
def bindungAnKreditEntfaelltArt27Abs1 (v : VerbundenerKreditFall) : Bool :=
  v.istVerbundenerKredit && v.euWiderrufGrundvertragAusgeuebt

/-- Besteht dem Grunde nach ein Durchgriffsrecht gegen den Kreditgeber wegen Leistungsstörung
    nach Art. 27 Abs. 2? (Maß und Bedingungen richten sich nach nationalem Recht.) -/
def durchgriffLeistungsstoerungDemGrundeNachArt27Abs2 (v : VerbundenerKreditFall) : Bool :=
  v.istVerbundenerKredit && v.leistungsstoerungGrundvertrag && v.rechteGegenLieferantErfolglos

/-! ## Vorzeitige Rückzahlung und *Lexitor*-Kostenermäßigung (Art. 29) -/

/-- Kostenkategorie für die anteilige Gesamtkostenermäßigung bei vorzeitiger Rückzahlung
    nach Art. 29 Abs. 1 Satz 3 i. V. m. ErwG 70 (Kodifizierung von EuGH *Lexitor* C-383/18). -/
inductive KostenkategorieLexitor where
  /-- Laufzeitabhängige Kosten (z. B. Sollzinsen) → in Ermäßigung einbezogen. -/
  | laufzeitabhaengigKreditgeber
  /-- Laufzeitunabhängige vom Kreditgeber auferlegte Kosten (z. B. Bearbeitungs- oder Abschlussgebühr)
      → nach Art. 29 Abs. 1 Satz 3 i. V. m. ErwG 70 ebenfalls anteilig zu ermäßigen! -/
  | laufzeitunabhaengigKreditgeber
  /-- Vom Kreditgeber zugunsten eines Dritten erhobene Entgelte → nach ErwG 70 Satz 4 einbezogen. -/
  | kreditgeberZugunstenDritten
  /-- Laufzeitunabhängige Steuern oder Entgelte, die von einem Dritten erhoben und direkt an diesen
      gezahlt werden → nach ErwG 70 Satz 3 nicht in der Ermäßigung berücksichtigt. -/
  | direktAnDrittenGezahltLaufzeitunabhaengig
deriving DecidableEq, Repr

/-- Wird die Kostenposition in die anteilige Ermäßigung nach Art. 29 Abs. 1 Satz 3 einbezogen? -/
def inErmaessigungEinbezogenArt29Abs1 : KostenkategorieLexitor → Bool
  | .laufzeitabhaengigKreditgeber => true
  | .laufzeitunabhaengigKreditgeber => true
  | .kreditgeberZugunstenDritten => true
  | .direktAnDrittenGezahltLaufzeitunabhaengig => false

/-- Sachverhalt einer vorzeitigen Rückzahlung zur Prüfung der Entschädigung des Kreditgebers
    nach Art. 29 Abs. 2–5. Sämtliche Beträge (einschließlich der 10 000-EUR-Schwelle aus Abs. 4
    Buchst. a) werden exakt in **Eurocent** abgebildet, sodass keine Abrundung von Centbeträgen
    oberhalb von `10 000,00 EUR` (`1 000 000` Cent) unter die Schwelle auftreten kann.
    * **Freigrenze (Cliff) vs. Freibetrag (marginal)**: Art. 29 Abs. 4 Buchst. a erlaubt
      Entschädigungen, „wenn der Betrag der vorzeitigen Rückzahlung den im nationalen Recht
      vorgesehenen Schwellenwert überschreitet“. Das Modell prüft die 1-%- bzw. 0,5-%-Grenze auf
      `vorzeitigZurueckgezahltCent` (Freigrenzen-Lesart); bei einer nationalen Freibetrags-Lesart
      (nur der `10 000 EUR` übersteigende Teil) ist der überschießende Teilbetrag als
      `vorzeitigZurueckgezahltCent` zu übergeben.
    * **Schaltjahr-Abhängigkeit (`tageProJahr`)**: Die Einjahresgrenze in Art. 29 Abs. 2 UAbs. 2
      (`restlaufzeitTage > tageProJahr`: 1 % vs. 0,5 %) hängt von Schaltjahren (`365` vs. `366`
      Tage) ab und wird ausdrücklich über `tageProJahr` parametrisiert. -/
structure VorzeitigeRueckzahlungFall where
  /-- Vorzeitig zurückgezahlter Kreditbetrag (Bemessungsgrundlage) in Eurocent. -/
  vorzeitigZurueckgezahltCent : Nat
  /-- Kumulierter vorzeitig zurückgezahlter Betrag innerhalb eines Zwölfmonatszeitraums in
      **Eurocent** (für die mitgliedstaatliche Befreiungsschwelle nach Art. 29 Abs. 4 Buchst. a;
      Höchstschwelle `1 000 000` Cent = `10 000,00 EUR`). -/
  kumuliert12MonateCent : Nat
  /-- Restlaufzeit zwischen vorzeitiger Rückzahlung und vereinbartem Vertragsende in Tagen. -/
  restlaufzeitTage : Nat
  /-- Tage pro Jahr (parametrisiert: `365` im Normaljahr, `366` im Schaltjahr). -/
  tageProJahr : Nat
  /-- Zinsbetrag in Cent, den der Verbraucher bis zum vereinbarten Vertragsende noch bezahlt hätte
      (absolute Deckelung nach Art. 29 Abs. 5). -/
  ersparteZinsenCent : Nat
  /-- Fällt die Rückzahlung in einen Zeitraum mit festem Sollzinssatz (Art. 29 Abs. 2 & Abs. 3 c)? -/
  festerSollzinssatz : Bool
  /-- Erfolgt die Rückzahlung aufgrund einer Restschuldversicherung (Art. 29 Abs. 3 Buchst. a)? -/
  rueckzahlungAusVersicherung : Bool
  /-- Handelt es sich um eine Überziehungsmöglichkeit (Art. 29 Abs. 3 Buchst. b)? -/
  istUeberziehungsmoeglichkeit : Bool
  /-- Mitgliedstaatlicher Befreiungsschwellenwert nach Art. 29 Abs. 4 Buchst. a in **Eurocent**
      (`none` = MS hat keine Befreiungsschwelle vorgesehen; unionsrechtskonform nur
      `≤ 1 000 000` Cent = `10 000,00 EUR`). -/
  msSchwellenwertCent : Option Nat
  /-- Hat der Mitgliedstaat die Verlustnachweis-Ausnahme nach Art. 29 Abs. 4 Buchst. b eingeführt? -/
  msHoehererVerlustErlaubt : Bool
  /-- Tatsächlich entstandener und nachgewiesener Verlust des Kreditgebers in Cent (relevant für
      Art. 29 Abs. 4 Buchst. b und den Minderungsanspruch des Verbrauchers nach UAbs. 2). -/
  nachgewiesenerVerlustCent : Option Nat
  /-- Ist die verlangte Entschädigung angemessen und objektiv gerechtfertigt (Art. 29 Abs. 2)? -/
  angemessenUndObjektivGerechtfertigt : Option Bool
deriving DecidableEq, Repr

/-- Ist eine mitgliedstaatliche Befreiungsschwelle nach Art. 29 Abs. 4 Buchst. a (in Eurocent)
    unionsrechtskonform (`≤ 1 000 000` Cent = `10 000,00 EUR`)? -/
def msSchwelleZulaessigArt29Abs4a (schwelleCent : Nat) : Bool :=
  schwelleCent ≤ vorzeitigeRueckzahlungSchwelleMaxCent

/-- Prüft exakt ohne Rundungsfehler (in Eurocent über Kreuzmultiplikation), ob eine vom Kreditgeber
    geforderte Entschädigung `geforderteCent` nach Art. 29 Abs. 2–5 zulässig ist.
    Besonderheit bei unionsrechtswidrig hoher nationaler Schwelle (`s > 1 000 000` Cent):
    * Beträge `≤ 1 000 000` Cent (`10 000,00 EUR`) liegen sowohl unter der unionsrechtlichen
      Höchstgrenze als auch unter der nationalen Schwelle und bleiben daher **eindeutig
      entschädigungsfrei** (`.nein` bei `geforderteCent > 0`, `.ja` bei `0`), **nicht** `.offen`!
    * Beträge `> s` überschreiten auch die überhöhte nationale Schwelle → reguläre Prüfung.
    * Nur das Konfliktband `1 000 000 < kumuliert12MonateCent ≤ s` liefert ehrlich `.offen`
      (Umsetzungsverstoß ohne umgekehrte horizontale Richtlinienwirkung zulasten des Verbrauchers). -/
def entschaedigungZulaessigArt29
    (f : VorzeitigeRueckzahlungFall)
    (geforderteCent : Nat) : Ergebnis :=
  -- 0 Cent sind stets zulässig
  if geforderteCent == 0 then
    .ja
  -- Art. 29 Abs. 3: Ausschlussgründe (Versicherung, Überziehungsmöglichkeit, kein Festzins)
  else if f.rueckzahlungAusVersicherung || f.istUeberziehungsmoeglichkeit || !f.festerSollzinssatz then
    .nein
  -- Art. 29 Abs. 5: absolute Zinsdeckelung (gilt auch bei Art. 29 Abs. 4 Buchst. b!)
  else if geforderteCent > f.ersparteZinsenCent then
    .nein
  else
    -- Art. 29 Abs. 4 Buchst. a: MS-Befreiungsschwelle (≤ 1 000 000 Cent = 10 000,00 EUR binnen 12 Monaten)
    let unterSchwelle : Ergebnis :=
      match f.msSchwellenwertCent with
      | none => .nein
      | some s =>
        if s ≤ vorzeitigeRueckzahlungSchwelleMaxCent then
          if f.kumuliert12MonateCent ≤ s then .ja else .nein
        else if f.kumuliert12MonateCent ≤ vorzeitigeRueckzahlungSchwelleMaxCent then
          -- Bis einschließlich 10 000,00 EUR auch bei überhöhter MS-Schwelle eindeutig befreit!
          .ja
        else if f.kumuliert12MonateCent > s then
          -- Auch überhöhte MS-Schwelle überschritten → reguläre Entschädigungsprüfung.
          .nein
        else
          -- Konfliktband 10 000,01 EUR .. s: Umsetzungsverstoß ohne umgekehrte Direktwirkung → .offen.
          .offen
    match unterSchwelle with
    | .ja => .nein
    | .offen => .offen
    | .nein =>
      -- Standard-Obergrenze nach Art. 29 Abs. 2 UAbs. 2: 1 % (> 1 Jahr) vs. 0,5 % (≤ 1 Jahr)
      let innerhalbRegelCap : Bool :=
        if f.restlaufzeitTage > f.tageProJahr then
          geforderteCent * 100 ≤ f.vorzeitigZurueckgezahltCent
        else
          geforderteCent * 200 ≤ f.vorzeitigZurueckgezahltCent
      if innerhalbRegelCap then
        -- Verbraucher-Minderungsanspruch nach Art. 29 Abs. 4 UAbs. 2 bei geringerem tatsächlichem Verlust
        match f.nachgewiesenerVerlustCent with
        | some v =>
          if geforderteCent > v then .nein
          else optionBoolZuErgebnis f.angemessenUndObjektivGerechtfertigt
        | none => optionBoolZuErgebnis f.angemessenUndObjektivGerechtfertigt
      else if f.msHoehererVerlustErlaubt then
        -- Art. 29 Abs. 4 Buchst. b: höhere Entschädigung nur bei nachgewiesenem Verlust
        match f.nachgewiesenerVerlustCent with
        | some v =>
          if geforderteCent ≤ v then
            optionBoolZuErgebnis f.angemessenUndObjektivGerechtfertigt
          else
            .nein
        | none => .nein
      else
        .nein

/-! ## Maßnahmen zur Begrenzung von Zinssätzen und Kosten (Art. 31) -/

/-- Nationales Begrenzungsregime nach Art. 31 Abs. 1–2 (die CCD2 verpflichtet die Mitgliedstaaten
    zur Einführung wirksamer Maßnahmen „wie etwa Obergrenzen“, legt aber **keinen** EU-weit
    einheitlichen numerischen Prozentsatz fest). -/
structure ZinsbegrenzungFall where
  /-- Vereinbarter effektiver Jahreszins in Basispunkten (z. B. `1800` = 18,00 %). -/
  effektiverJahreszinsBp : Nat
  /-- Nationale numerische Obergrenze für den effektiven Jahreszins in Basispunkten (`none`, wenn
      der Mitgliedstaat statt einer starren Obergrenze eine andere Missbrauchsmaßnahme wählt oder
      die nationale Grenze nicht übergeben wurde). -/
  nationaleObergrenzeBp : Option Nat
  /-- Enthält der Vertrag eine national nach Art. 31 Abs. 2 verbotene Gebühr? -/
  enthaeltNationalVerboteneGebuehr : Bool
deriving DecidableEq, Repr

/-- Prüft die Einhaltung nationaler Zins- und Gebührengrenzen nach Art. 31 Abs. 1–2.
    Ohne nationale Obergrenze liefert das Modell ehrlich `.offen` (da Art. 31 Abs. 1 keinen
    EU-weit einheitlichen numerischen Höchstsatz normiert). -/
def zinsbegrenzungEingehaltenArt31 (z : ZinsbegrenzungFall) : Ergebnis :=
  if z.enthaeltNationalVerboteneGebuehr then
    .nein
  else
    match z.nationaleObergrenzeBp with
    | none => .offen
    | some cap => if z.effektiverJahreszinsBp ≤ cap then .ja else .nein

/-! ## Sanktionen (Art. 44) im Strukturvergleich zu VRRL Art. 24 Abs. 3–4 -/

/-- Sachverhalt zur Prüfung der Richtlinienkonformität nationaler Sanktionsvorschriften nach
    CCD2 Art. 44 Abs. 1–2 im direkten Strukturvergleich zu VRRL Art. 24 Abs. 3–4. -/
structure SanktionenFallArt44 where
  /-- Sind die nationalen Sanktionen wirksam, verhältnismäßig und abschreckend (Art. 44 Abs. 1)? -/
  wirksamVerhaeltnismaessigAbschreckend : Option Bool
  /-- Können bei weitverbreiteten Verstößen nach Art. 21 VO (EU) 2017/2394 Geldbußen im
      Verwaltungsverfahren verhängt werden (Art. 44 Abs. 2)? -/
  cpcGeldbusseVerwaltungsverfahren : Bool
  /-- Oder können hierfür gerichtliche Verfahren zur Verhängung von Geldbußen eingeleitet werden? -/
  cpcGeldbusseGerichtsverfahren : Bool
  /-- Sieht das nationale Recht für CPC-Geldbußen eine Mindesthöchstgrenze von mindestens 4 %
      des Jahresumsatzes (bzw. 2 Mio. EUR bei fehlenden Umsatzangaben) vor?
      Für **VRRL Art. 24 Abs. 3–4** zwingend erforderlich, für **CCD2 Art. 44 Abs. 2** hingegen
      **nicht** vorgeschrieben (Streichung gegenüber dem Kommissionsvorschlag COM(2021) 347)! -/
  mindesthoechstbetragVierProzentOderZweiMioEur : Bool
deriving DecidableEq, Repr

/-- Prüft die Konformität eines nationalen Sanktionsrahmens mit **CCD2 Art. 44 Abs. 1–2**
    (verlangt CPC-Geldbußenmöglichkeit, aber keine 4-%- oder 2-Mio.-EUR-Mindesthöchstgrenze). -/
def sanktionsrahmenKonformArt44 (s : SanktionenFallArt44) : Ergebnis :=
  if !s.cpcGeldbusseVerwaltungsverfahren && !s.cpcGeldbusseGerichtsverfahren then
    .nein
  else
    optionBoolZuErgebnis s.wirksamVerhaeltnismaessigAbschreckend

/-- Kontrastprüfung nach **VRRL Art. 24 Abs. 1, 3 und 4** (Omnibus-Standard): verlangt für
    denselben nationalen CPC-Sanktionsrahmen zusätzlich die unionsweite Mindesthöchstgrenze von
    4 % Jahresumsatz bzw. 2 Mio. EUR. -/
def sanktionsrahmenKonformVrrlArt24Abs3_4 (s : SanktionenFallArt44) : Ergebnis :=
  if (!s.cpcGeldbusseVerwaltungsverfahren && !s.cpcGeldbusseGerichtsverfahren) ||
     !s.mindesthoechstbetragVierProzentOderZweiMioEur then
    .nein
  else
    optionBoolZuErgebnis s.wirksamVerhaeltnismaessigAbschreckend

/-- Darf eine im Verwaltungsverfahren verhängte Sanktion nach Art. 44 Abs. 3 öffentlich bekannt
    gemacht werden? Nur wenn dies weder die Finanzmarktstabilität ernstlich gefährdet noch den
    Beteiligten unverhältnismäßigen Schaden zufügt. -/
def sanktionVeroeffentlichungZulaessigArt44Abs3
    (gefaehrdetFinanzmarktstabilitaet : Option Bool)
    (unverhaeltnismaessigerSchaden : Option Bool) : Ergebnis :=
  ergebnisUnd
    (ergebnisNicht (optionBoolZuErgebnis gefaehrdetFinanzmarktstabilitaet))
    (ergebnisNicht (optionBoolZuErgebnis unverhaeltnismaessigerSchaden))

/-! ## Beispiele und Grenzfall-Theoreme -/

/-- Basis-Widerrufsfall (Verbraucher belehrt, Infos am Vertragsschlusstag erhalten, Vertrag
    noch nicht vollständig erfüllt). -/
private def basisWiderruf (absendeTag : Nat) : WiderrufFall where
  alleArt20_21InfosErhalten := true
  infoErhaltTag := 0
  belehrtUeberWiderrufsrecht := true
  absendeTagAbVertragsschluss := absendeTag
  tageProZwoelfMonate := 365
  verbundenerWarenkaufRueckgaberechtTage := 0
  notarAusnahmeAbs8AktivUndBestaetigt := false
  vertragVollstaendigErfuellt := some false

/-- Exakte 14- vs. 15-Tage-Widerrufsfrist (Art. 26 Abs. 1), spätere Informationserteilung,
    Verlängerung bei verbundenem Warenkauf mit 30-Tage-Rückgaberecht (Art. 26 Abs. 3) sowie
    30- vs. 31-Tage-Rückzahlungsfrist (Art. 26 Abs. 5). -/
theorem widerruf_14_vs_15_tage_und_rueckgabe_art26
    (lesartErfuellung : LesartVollstaendigeErfuellungArt26) :
    widerrufFristgerechtArt26 lesartErfuellung (basisWiderruf 14) = .ja ∧
    widerrufFristgerechtArt26 lesartErfuellung (basisWiderruf 15) = .nein ∧
    widerrufFristgerechtArt26 lesartErfuellung { basisWiderruf 24 with infoErhaltTag := 10 } = .ja ∧
    widerrufFristgerechtArt26 lesartErfuellung { basisWiderruf 25 with infoErhaltTag := 10 } = .nein ∧
    widerrufFristgerechtArt26 lesartErfuellung
      { basisWiderruf 30 with verbundenerWarenkaufRueckgaberechtTage := 30 } = .ja ∧
    widerrufFristgerechtArt26 lesartErfuellung
      { basisWiderruf 31 with verbundenerWarenkaufRueckgaberechtTage := 30 } = .nein ∧
    widerrufRueckzahlungFristgerechtArt26Abs5 30 = true ∧
    widerrufRueckzahlungFristgerechtArt26Abs5 31 = false := by
  cases lesartErfuellung <;> decide

/-- Exakte **12-Monate-plus-14-Tage-Ausschlussfrist** vs. fehlende Widerrufsbelehrung (Art. 26
    Abs. 2 Satz 1 vs. Satz 2) samt **vollständiger Erfüllung (*BMW Bank* C-38/21 vs. VRRL Art. 16b
    Abs. 2 Buchst. c)**:
    * Mit Widerrufsbelehrung, aber fehlenden sonstigen Art.-20/21-Informationen (harte CCD2-Grenze
      im Kontrast zu Altverträgen unter RL 2008/48/EG / *Volkswagen Bank* C-33/20): Tag `379`
      (= 365+14, nicht voll erfüllt) `.ja`, Tag `380` endgültig `.nein` (selbst bei ungeklärter
      Erfüllung `none`).
    * Ohne Widerrufsbelehrung nach Art. 21 Abs. 1 UAbs. 1 Buchst. p an Tag `2000`:
      - Noch nicht vollständig erfüllt (`some false`): `.ja` (EuGH *BMW Bank* schließt den
        Rechtsmissbrauchseinwand vor Vollerfüllung aus!).
      - Vollständig erfüllt (`some true`): `.nein` unter `.bmwBankUebertragung` vs. `.offen` unter
        `.wortlautOhneAusnahmeWieVrrl16b2c` (fehlende geschriebene Ausnahme in CCD2 Art. 26).
      - Erfüllungsstatus ungeklärt (`none`): ehrlich `.offen` statt unbedingtem `.ja`! -/
theorem widerruf_12m_plus_14d_hart_vs_unbelehrt_ewig :
    widerrufFristgerechtArt26 .bmwBankUebertragung
      { basisWiderruf 379 with alleArt20_21InfosErhalten := false } = .ja ∧
    widerrufFristgerechtArt26 .bmwBankUebertragung
      { basisWiderruf 380 with
        alleArt20_21InfosErhalten := false, vertragVollstaendigErfuellt := none } = .nein ∧
    -- Unbelehrt an Tag 2000, Vertrag läuft noch (some false): .ja in beiden Lesarten
    widerrufFristgerechtArt26 .bmwBankUebertragung
      { basisWiderruf 2000 with
        alleArt20_21InfosErhalten := false, belehrtUeberWiderrufsrecht := false,
        vertragVollstaendigErfuellt := some false } = .ja ∧
    -- Unbelehrt an Tag 2000, Vertrag bereits beiderseits voll erfüllt (some true): Lesartendivergenz!
    widerrufFristgerechtArt26 .bmwBankUebertragung
      { basisWiderruf 2000 with
        alleArt20_21InfosErhalten := false, belehrtUeberWiderrufsrecht := false,
        vertragVollstaendigErfuellt := some true } = .nein ∧
    widerrufFristgerechtArt26 .wortlautOhneAusnahmeWieVrrl16b2c
      { basisWiderruf 2000 with
        alleArt20_21InfosErhalten := false, belehrtUeberWiderrufsrecht := false,
        vertragVollstaendigErfuellt := some true } = .offen ∧
    -- Unbelehrt an Tag 2000, Erfüllungsstatus unbekannt (none): ehrlich .offen!
    widerrufFristgerechtArt26 .bmwBankUebertragung
      { basisWiderruf 2000 with
        alleArt20_21InfosErhalten := false, belehrtUeberWiderrufsrecht := false,
        vertragVollstaendigErfuellt := none } = .offen ∧
    widerrufFristgerechtArt26 .bmwBankUebertragung
      { basisWiderruf 5 with notarAusnahmeAbs8AktivUndBestaetigt := true } = .nein := by
  decide

/-- Durchgriff bei verbundenen Kreditverträgen (Art. 27 Abs. 1–2): automatischer Bindungswegfall
    bei EU-Widerruf des Grundvertrags und subsidiärer Leistungsstörungsdurchgriff. -/
theorem art27_verbundener_kredit_durchgriff :
    bindungAnKreditEntfaelltArt27Abs1
      { istVerbundenerKredit := true
        euWiderrufGrundvertragAusgeuebt := true
        leistungsstoerungGrundvertrag := false
        rechteGegenLieferantErfolglos := false } = true ∧
    durchgriffLeistungsstoerungDemGrundeNachArt27Abs2
      { istVerbundenerKredit := true
        euWiderrufGrundvertragAusgeuebt := false
        leistungsstoerungGrundvertrag := true
        rechteGegenLieferantErfolglos := true } = true ∧
    durchgriffLeistungsstoerungDemGrundeNachArt27Abs2
      { istVerbundenerKredit := true
        euWiderrufGrundvertragAusgeuebt := false
        leistungsstoerungGrundvertrag := true
        rechteGegenLieferantErfolglos := false } = false := by
  decide

/-- *Lexitor*-Kodifizierung in Art. 29 Abs. 1 Satz 3 i. V. m. ErwG 70: auch laufzeitunabhängige
    Kreditgeberkosten und vom Kreditgeber für Dritte erhobene Entgelte werden anteilig ermäßigt,
    nicht aber direkt an Dritte gezahlte laufzeitunabhängige Steuern oder Gebühren. -/
theorem art29_lexitor_kostenkategorien :
    inErmaessigungEinbezogenArt29Abs1 .laufzeitabhaengigKreditgeber = true ∧
    inErmaessigungEinbezogenArt29Abs1 .laufzeitunabhaengigKreditgeber = true ∧
    inErmaessigungEinbezogenArt29Abs1 .kreditgeberZugunstenDritten = true ∧
    inErmaessigungEinbezogenArt29Abs1 .direktAnDrittenGezahltLaufzeitunabhaengig = false := by
  decide

/-- Basis-Fall für vorzeitige Rückzahlung (20 000,00 EUR = 2 000 000 Cent, fester Sollzinssatz). -/
private def basisVorzeitig (restlaufzeitTage : Nat) : VorzeitigeRueckzahlungFall where
  vorzeitigZurueckgezahltCent := 2000000
  kumuliert12MonateCent := 2000000
  restlaufzeitTage := restlaufzeitTage
  tageProJahr := 365
  ersparteZinsenCent := 100000
  festerSollzinssatz := true
  rueckzahlungAusVersicherung := false
  istUeberziehungsmoeglichkeit := false
  msSchwellenwertCent := none
  msHoehererVerlustErlaubt := false
  nachgewiesenerVerlustCent := none
  angemessenUndObjektivGerechtfertigt := some true

/-- Exakte Entschädigungs-Obergrenzen nach Art. 29 Abs. 2, 3, 4 Buchst. b und Abs. 5 einschließlich
    **Schaltjahr-Abhängigkeit (`tageProJahr = 365` vs. `366`)**:
    * Normaljahr (`tageProJahr = 365`): Restlaufzeit `366` Tage (> 1 Jahr) → 1 % (`20 000` Cent)
      zulässig, `20 001` Cent unzulässig; `365` Tage (≤ 1 Jahr) → 0,5 % (`10 000` Cent) zulässig,
      `10 001` Cent unzulässig.
    * Schaltjahr (`tageProJahr = 366`): Restlaufzeit `366` Tage (≤ 1 Jahr!) → noch 0,5 % (`10 001`
      Cent unzulässig); erst `367` Tage (> 1 Jahr) → 1 % (`20 000` Cent zulässig).
    * Art. 29 Abs. 5 Zinsdeckel: begrenzt die Entschädigung sogar bei nachgewiesenem höherem
      Verlust nach Art. 29 Abs. 4 Buchst. b auf `ersparteZinsenCent`.
    * Art. 29 Abs. 3: bei variablem Sollzinssatz 0 Cent zulässig, 1 Cent unzulässig. -/
theorem art29_entschaedigung_1_vs_05_prozent_und_zinsdeckel :
    entschaedigungZulaessigArt29 (basisVorzeitig 366) 20000 = .ja ∧
    entschaedigungZulaessigArt29 (basisVorzeitig 366) 20001 = .nein ∧
    entschaedigungZulaessigArt29 (basisVorzeitig 365) 10000 = .ja ∧
    entschaedigungZulaessigArt29 (basisVorzeitig 365) 10001 = .nein ∧
    -- Schaltjahr-Abhängigkeit (tageProJahr = 366): 366 Tage noch 0,5 %, erst 367 Tage 1 %!
    entschaedigungZulaessigArt29 { basisVorzeitig 366 with tageProJahr := 366 } 10000 = .ja ∧
    entschaedigungZulaessigArt29 { basisVorzeitig 366 with tageProJahr := 366 } 10001 = .nein ∧
    entschaedigungZulaessigArt29 { basisVorzeitig 367 with tageProJahr := 366 } 20000 = .ja ∧
    -- Art. 29 Abs. 5 Zinsdeckel übertrumpft Abs. 4 Buchst. b
    entschaedigungZulaessigArt29
      { basisVorzeitig 366 with
        ersparteZinsenCent := 15000
        msHoehererVerlustErlaubt := true
        nachgewiesenerVerlustCent := some 25000 } 15000 = .ja ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 366 with
        ersparteZinsenCent := 15000
        msHoehererVerlustErlaubt := true
        nachgewiesenerVerlustCent := some 25000 } 15001 = .nein ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 366 with festerSollzinssatz := false } 0 = .ja ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 366 with festerSollzinssatz := false } 1 = .nein := by
  decide

/-- Centgenaue Schwellenbefreiung **1 000 000 Cent (10 000,00 EUR) vs. 1 000 001 Cent (10 000,01 EUR)**
    binnen 12 Monaten nach Art. 29 Abs. 4 Buchst. a sowie korrekte Behandlung unionsrechtswidrig
    hoher nationaler Schwellen (`> 10 000 EUR`):
    * MS-Schwelle `1 000 000` Cent zulässig, `1 000 001` Cent unzulässig.
    * Bei MS-Schwelle `1 000 000` Cent:
      - `1 000 000` Cent (`10 000,00 EUR`): entschädigungsfrei (`0` Cent `.ja`, `1` Cent `.nein`).
      - `1 000 001` Cent (`10 000,01 EUR`): entschädigungsfähig (1 % = `10 000` Cent `.ja`,
        `10 001` Cent `.nein` — kein Abrunden unter die Schwelle!).
    * Bei unionsrechtswidrig hoher MS-Schwelle `1 500 000` Cent (`15 000,00 EUR`):
      - `≤ 1 000 000` Cent bleibt **eindeutig entschädigungsfrei** (`1` Cent `.nein`, NICHT `.offen`!).
      - `1 000 001` Cent im Konfliktband `10 000,01 .. 15 000,00 EUR`: ehrlich `.offen`.
      - `1 500 001` Cent oberhalb auch der nationalen Schwelle: regulär entschädigungsfähig (`.ja`). -/
theorem art29_schwelle_1000000_vs_1000001_cent :
    msSchwelleZulaessigArt29Abs4a 1000000 = true ∧
    msSchwelleZulaessigArt29Abs4a 1000001 = false ∧
    -- Exakte Cent-Grenze 1 000 000 vs. 1 000 001 bei zulässiger 10 000-EUR-Schwelle
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000000
        kumuliert12MonateCent := 1000000
        msSchwellenwertCent := some 1000000 } 0 = .ja ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000000
        kumuliert12MonateCent := 1000000
        msSchwellenwertCent := some 1000000 } 1 = .nein ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000001
        kumuliert12MonateCent := 1000001
        msSchwellenwertCent := some 1000000 } 10000 = .ja ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000001
        kumuliert12MonateCent := 1000001
        msSchwellenwertCent := some 1000000 } 10001 = .nein ∧
    -- Unionsrechtswidrige MS-Schwelle 15 000 EUR (1 500 000 Cent): ≤ 10 000 EUR bleibt befreit (.nein)!
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000000
        kumuliert12MonateCent := 1000000
        msSchwellenwertCent := some 1500000 } 1 = .nein ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000001
        kumuliert12MonateCent := 1000001
        msSchwellenwertCent := some 1500000 } 1 = .offen ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1500001
        kumuliert12MonateCent := 1500001
        msSchwellenwertCent := some 1500000 } 15000 = .ja := by
  decide

/-- Zinsbegrenzung (Art. 31) und Strukturvergleich **CCD2 Art. 44 Abs. 2 vs. VRRL Art. 24 Abs. 3–4**:
    * Art. 31 verpflichtet Mitgliedstaaten zu Begrenzungsmaßnahmen, legt aber keine EU-einheitliche
      Zahl fest (ohne nationale Obergrenze `.offen`; mit nationaler Obergrenze scharfe Kante).
    * Ein nationaler CPC-Sanktionsrahmen mit wirksamen Verwaltungsbußgeldern **ohne**
      4-%- oder 2-Mio.-EUR-Mindesthöchstbetrag genügt **CCD2 Art. 44 Abs. 1–2** (`.ja`), verletzt aber
      **VRRL Art. 24 Abs. 3–4** (`.nein`)! -/
theorem art31_obergrenze_und_art44_sanktionen :
    let rahmenOhneVierProzent : SanktionenFallArt44 :=
      { wirksamVerhaeltnismaessigAbschreckend := some true
        cpcGeldbusseVerwaltungsverfahren := true
        cpcGeldbusseGerichtsverfahren := false
        mindesthoechstbetragVierProzentOderZweiMioEur := false }
    zinsbegrenzungEingehaltenArt31
      { effektiverJahreszinsBp := 2500
        nationaleObergrenzeBp := none
        enthaeltNationalVerboteneGebuehr := false } = .offen ∧
    zinsbegrenzungEingehaltenArt31
      { effektiverJahreszinsBp := 1800
        nationaleObergrenzeBp := some 1800
        enthaeltNationalVerboteneGebuehr := false } = .ja ∧
    zinsbegrenzungEingehaltenArt31
      { effektiverJahreszinsBp := 1801
        nationaleObergrenzeBp := some 1800
        enthaeltNationalVerboteneGebuehr := false } = .nein ∧
    sanktionsrahmenKonformArt44
      { rahmenOhneVierProzent with cpcGeldbusseVerwaltungsverfahren := false } = .nein ∧
    -- Echter Strukturkontrast: ohne 4-%-/2-Mio.-EUR-Untergrenze CCD2-konform (.ja), VRRL-widrig (.nein)!
    sanktionsrahmenKonformArt44 rahmenOhneVierProzent = .ja ∧
    sanktionsrahmenKonformVrrlArt24Abs3_4 rahmenOhneVierProzent = .nein ∧
    sanktionsrahmenKonformVrrlArt24Abs3_4
      { rahmenOhneVierProzent with mindesthoechstbetragVierProzentOderZweiMioEur := true } = .ja ∧
    sanktionVeroeffentlichungZulaessigArt44Abs3 (some false) (some false) = .ja ∧
    sanktionVeroeffentlichungZulaessigArt44Abs3 (some true) (some false) = .nein := by
  decide

end EuLawLean.Verbraucherkredit
