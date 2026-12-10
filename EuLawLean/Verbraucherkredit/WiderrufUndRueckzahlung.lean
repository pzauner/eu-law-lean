import EuLawLean.Verbraucherkredit.KreditwuerdigkeitUndWerbung

/-!
# Verbraucherkreditrichtlinie (CCD2): Widerruf, verbundene Verträge, vorzeitige Rückzahlung, Zinsbegrenzung und Sanktionen (Art. 26–27, 29, 31, 44 RL (EU) 2023/2225)

Rechtsakt: Richtlinie (EU) 2023/2225 des Europäischen Parlaments und des Rates vom 18. Oktober 2023
über Verbraucherkreditverträge und zur Aufhebung der Richtlinie 2008/48/EG, konsolidierte Fassung
vom 30. 10. 2023 einschließlich Berichtigung ABl. L 90798 vom 22. 9. 2026 (`02023L2225-20231030`;
Erwägungsgründe aus Erstfassung `32023L2225`).

System- und Quellenhinweise (`02023L2225-20231030`):
* **Art. 26 Abs. 2 vs. VRRL Art. 16b Abs. 1 UAbs. 3 vs. VRRL Art. 10 Abs. 1**: Art. 26 Abs. 2
  Satz 1 begrenzt das Widerrufsrecht bei fehlenden Vertragsbedingungen oder Art.-20/21-Informationen
  auf **12 Monate und 14 Tage** nach Vertragsschluss, nimmt aber in Satz 2 den Fall aus, dass der
  Verbraucher nicht gemäß Art. 21 Abs. 1 UAbs. 1 Buchst. p über sein Widerrufsrecht belehrt wurde
  („ewiges Widerrufsrecht“ — spiegelbildlich zu VRRL Art. 16b Abs. 1 UAbs. 3 Satz 2 bei
  Fernabsatz-Finanzdienstleistungen, im scharfen Kontrast zu VRRL Art. 10 Abs. 1 bei allgemeinen
  Fernabsatz- und Außergeschäftsraumverträgen).
* **Art. 26 Abs. 7**: Verweist noch auf Art. 6 und 7 der RL 2002/65/EG, obwohl diese Richtlinie
  durch RL (EU) 2023/2673 bereits mit Wirkung vom **19. Juni 2026** (fünf Monate vor dem
  Geltungsbeginn der CCD2 am 20. 11. 2026) aufgehoben und in Kapitel IIIa der VRRL 2011/83/EU
  (Art. 16a–16e) überführt wurde; materiell greift der Sektorvorrang des VRRL Art. 16b Abs. 6.
* **Art. 44 Abs. 2 (Sanktionen bei CPC-Verstößen nach Art. 21 VO (EU) 2017/2394)**: Anders als im
  ursprünglichen Kommissionsvorschlag (COM(2021) 347 final) und anders als in der Omnibus-Richtlinie
  (EU) 2019/2161 (z. B. VRRL Art. 24 Abs. 3–4 mit 4 % Jahresumsatz bzw. 2 Mio. EUR Mindesthöchst-
  betrag) enthält der verabschiedete **Art. 44 Abs. 2 RL (EU) 2023/2225 keine unionsweite
  4-%-Umsatz- oder 2-Mio.-EUR-Mindesthöchstgrenze**, sondern verlangt lediglich die Möglichkeit
  wirksamer, verhältnismäßiger und abschreckender Geldbußen im Verwaltungs- oder Gerichtsverfahren.

Modelliert:
* **Art. 26 Abs. 1–3, 5–8**: 14-Kalendertage-Widerrufsrecht ohne Angabe von Gründen, Fristbeginn
  ab Vertragsschluss oder späterem Erhalt der Vertragsbedingungen und Art.-20/21-Informationen,
  Absendung wahrt Frist; harte Höchstfrist **12 Monate und 14 Tage** bei fehlenden Informationen
  mit Gegenausnahme für fehlende Widerrufsbelehrung nach Art. 21 Abs. 1 UAbs. 1 Buchst. p;
  Verlängerung bei verbundenem Warenkauf mit längerem Rückgaberecht (> 14 Tage, Abs. 3);
  30-Kalendertage-Rückzahlungsfrist für Kapital und vereinbarte Sollzinsen (Abs. 5);
  automatische Lösung von Nebenleistungen (Abs. 6); Verdrängung allgemeiner Fernabsatz-
  Finanzdienstleistungsregeln (Abs. 7) und mitgliedstaatliche Notar-Ausnahme (Abs. 8).
* **Art. 27 Abs. 1–2**: Verbundene Kreditverträge — automatischer Durchgriff bei Ausübung eines
  unionsrechtlichen Widerrufsrechts für den Waren- oder Dienstleistungsvertrag (Abs. 1) sowie
  subsidiärer Einwendungsdurchgriff gegen den Kreditgeber bei Nicht-, Teil- oder Schlechterfüllung
  nach erfolgloser Geltendmachung gegenüber dem Lieferanten (Abs. 2).
* **Art. 29 Abs. 1–5**: Jederzeitiges Recht auf vorzeitige Rückzahlung; anteilige Gesamtkosten-
  ermäßigung einschließlich laufzeitunabhängiger Kreditgeberkosten (*Lexitor*-Kodifizierung,
  C-383/18, i. V. m. ErwG 70 zur Abgrenzung direkt an Dritte gezahlter laufzeitunabhängiger
  Steuern/Entgelte); Entschädigungs-Obergrenzen **1 %** bei Restlaufzeit > 1 Jahr vs. **0,5 %**
  bei Restlaufzeit ≤ 1 Jahr (exakt über Kreuzmultiplikation ohne Rundungsfehler geprüft);
  Entschädigungsausschluss (Abs. 3: Restschuldversicherung, Überziehungsmöglichkeit, kein fester
  Sollzinssatz); mitgliedstaatliche Befreiungsschwelle **≤ 10 000 EUR binnen 12 Monaten** (Abs. 4
  Buchst. a); Verlustnachweis-Ausnahme (Abs. 4 Buchst. b) sowie absolute Deckelung auf den
  ersparten Zinsbetrag (Abs. 5).
* **Art. 31 Abs. 1–4**: Pflicht der Mitgliedstaaten zur Einführung wirksamer Maßnahmen gegen
  übermäßig hohe Sollzinssätze, effektive Jahreszinssätze oder Gesamtkosten („wie etwa
  Obergrenzen“) ohne EU-weit einheitliche numerische Obergrenze, fakultative Gebührenverbote
  (Abs. 2) sowie Berichtsstichtage (2026, 2027, 2029).
* **Art. 44 Abs. 1–3**: Wirksame, verhältnismäßige und abschreckende Sanktionen; zwingende
  Geldbußenmöglichkeit im Verwaltungs- oder Gerichtsverfahren bei CPC-Verstößen nach Art. 21
  VO (EU) 2017/2394 (ohne 4-%- oder 2-Mio.-EUR-Mindesthöchstbetrag) sowie Veröffentlichungsvorbehalt
  für Verwaltungssanktionen (Finanzmarktstabilität und Verhältnismäßigkeit).

Nicht modelliert:
* Exakte kalendarische Fristberechnung für Schaltjahre, Monatslängen und Feiertage nach
  VO (EWG, Euratom) Nr. 1182/71: 12 Monate und 1 Jahr werden parametrisiert (`tageProZwoelfMonate`
  bzw. `tageProJahr`, Standardbeispiel `365` Tage).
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
    eines Zwölfmonatszeitraums nach Art. 29 Abs. 4 Buchst. a: 10 000 EUR. -/
def vorzeitigeRueckzahlungSchwelleMaxEur : Nat := 10000

/-- Berichtspflicht der Mitgliedstaaten zu Art.-31-Maßnahmen und Mitteilungsfrist zu Art. 44:
    20. November 2026. -/
def berichtspflichtMsArt31 : DatumZahl := 20261120

/-- Veröffentlichungspflicht der Kommission nach Art. 31 Abs. 3: 20. November 2027. -/
def veroeffentlichungKommissionArt31 : DatumZahl := 20271120

/-- EBA-Evaluierungsbericht nach Art. 31 Abs. 4: 20. November 2029. -/
def berichtEbaArt31 : DatumZahl := 20291120

/-! ## Wörtliche Zitate (`02023L2225-20231030` und `32023L2225` für Erwägungsgründe) -/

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

/-! ## Widerrufsrecht (Art. 26) -/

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
  /-- Länge von 12 Monaten in Tagen (parametrisiert, z. B. `365`). -/
  tageProZwoelfMonate : Nat
  /-- Handelt es sich um einen verbundenen Warenkauf-Kreditvertrag mit einem vertraglichen
      Rückgaberecht > 14 Tage mit vollständiger Rückerstattung (Art. 26 Abs. 3)?
      `0` = kein verlängertes Rückgaberecht. -/
  verbundenerWarenkaufRueckgaberechtTage : Nat
  /-- Greift eine mitgliedstaatliche Notar-Ausnahme nach Art. 26 Abs. 8 (Notarpflicht +
      notarielle Bestätigung der Wahrung der Art. 10, 11, 20 und 21)? -/
  notarAusnahmeAbs8AktivUndBestaetigt : Bool
deriving DecidableEq, Repr

/-- Berechnet die maßgebliche Basis-Widerrufsfrist nach Art. 26 Abs. 1 und Abs. 3. -/
def basisWiderrufsdauerArt26 (f : WiderrufFall) : Nat :=
  max widerrufsfristKalendertage f.verbundenerWarenkaufRueckgaberechtTage

/-- Besteht am `absendeTagAbVertragsschluss` ein fristgerechtes Widerrufsrecht nach Art. 26 Abs. 1–3
    und 8?
    * Notar-Ausnahme (Abs. 8) schließt Abs. 1–6 aus (`.nein`).
    * Fehlende Widerrufsbelehrung nach Art. 21 Abs. 1 UAbs. 1 Buchst. p (Abs. 2 Satz 2): die
      Ausschlussfrist „12 Monate und 14 Tage“ gilt **nicht** → unbefristetes Widerrufsrecht (`.ja`).
    * Belehrt, aber übrige Art.-20/21-Informationen fehlen (Abs. 2 Satz 1): harte Ausschlussfrist
      `tageProZwoelfMonate + 14` Tage nach Vertragsschluss.
    * Belehrt und alle Art.-20/21-Informationen am `infoErhaltTag` erhalten: Frist läuft
      `basisWiderrufsdauerArt26` Tage ab `infoErhaltTag` (aber gedeckelt durch Abs. 2 Satz 1,
      falls die Nachlieferung erst nach Ablauf der 12-Monats-und-14-Tage-Frist lag, sofern kein
      längeres Art.-26-Abs.-3-Rückgaberecht besteht). -/
def widerrufFristgerechtArt26 (f : WiderrufFall) : Ergebnis :=
  if f.notarAusnahmeAbs8AktivUndBestaetigt then
    .nein
  else if !f.belehrtUeberWiderrufsrecht then
    -- Art. 26 Abs. 2 Satz 2: Ausschlussfrist greift nicht (parallel zu VRRL Art. 16b Abs. 1 UAbs. 3 S. 2)
    .ja
  else
    let dauer := basisWiderrufsdauerArt26 f
    let absolutEnde := f.tageProZwoelfMonate + widerrufsfristKalendertage
    if !f.alleArt20_21InfosErhalten then
      if f.absendeTagAbVertragsschluss ≤ max absolutEnde dauer then .ja else .nein
    else
      let normalEnde := f.infoErhaltTag + dauer
      let fristEnde :=
        if f.verbundenerWarenkaufRueckgaberechtTage > widerrufsfristKalendertage then
          normalEnde
        else
          min normalEnde absolutEnde
      if f.absendeTagAbVertragsschluss ≤ fristEnde then .ja else .nein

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
    nach Art. 29 Abs. 2–5. Beträge für die Prozentprüfung in Cent, Schwellenwert in vollen EUR. -/
structure VorzeitigeRueckzahlungFall where
  /-- Vorzeitig zurückgezahlter Kreditbetrag in Cent. -/
  vorzeitigZurueckgezahltCent : Nat
  /-- Kumulierter vorzeitig zurückgezahlter Betrag innerhalb eines Zwölfmonatszeitraums in EUR
      (für die mitgliedstaatliche Befreiungsschwelle nach Art. 29 Abs. 4 Buchst. a). -/
  kumuliert12MonateEur : Nat
  /-- Restlaufzeit zwischen vorzeitiger Rückzahlung und vereinbartem Vertragsende in Tagen. -/
  restlaufzeitTage : Nat
  /-- Tage pro Jahr (parametrisiert, z. B. `365`). -/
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
  /-- Mitgliedstaatlicher Befreiungsschwellenwert nach Art. 29 Abs. 4 Buchst. a in EUR
      (`none` = MS hat keine Befreiungsschwelle vorgesehen; zulässig nur `≤ 10 000`). -/
  msSchwellenwertEur : Option Nat
  /-- Hat der Mitgliedstaat die Verlustnachweis-Ausnahme nach Art. 29 Abs. 4 Buchst. b eingeführt? -/
  msHoehererVerlustErlaubt : Bool
  /-- Tatsächlich entstandener und nachgewiesener Verlust des Kreditgebers in Cent (relevant für
      Art. 29 Abs. 4 Buchst. b und den Minderungsanspruch des Verbrauchers nach UAbs. 2). -/
  nachgewiesenerVerlustCent : Option Nat
  /-- Ist die verlangte Entschädigung angemessen und objektiv gerechtfertigt (Art. 29 Abs. 2)? -/
  angemessenUndObjektivGerechtfertigt : Option Bool
deriving DecidableEq, Repr

/-- Ist eine mitgliedstaatliche Befreiungsschwelle nach Art. 29 Abs. 4 Buchst. a zulässig (≤ 10 000 EUR)? -/
def msSchwelleZulaessigArt29Abs4a (schwelleEur : Nat) : Bool :=
  schwelleEur ≤ vorzeitigeRueckzahlungSchwelleMaxEur

/-- Prüft exakt ohne Rundungsfehler (über Kreuzmultiplikation), ob eine vom Kreditgeber geforderte
    Entschädigung `geforderteCent` nach Art. 29 Abs. 2–5 zulässig ist. -/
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
    -- Art. 29 Abs. 4 Buchst. a: MS-Befreiungsschwelle (≤ 10 000 EUR binnen 12 Monaten)
    let unterSchwelle : Ergebnis :=
      match f.msSchwellenwertEur with
      | none => .nein
      | some s =>
        if s > vorzeitigeRueckzahlungSchwelleMaxEur then
          .offen
        else if f.kumuliert12MonateEur ≤ s then
          .ja
        else
          .nein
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

/-! ## Sanktionen (Art. 44) und Kontrast zu Omnibus-CPC-Mindesthöchstgrenzen -/

/-- Enthält Art. 44 Abs. 2 RL (EU) 2023/2225 eine unionsweite 4-%-Jahresumsatz- bzw.
    2-Mio.-EUR-Mindesthöchstgrenze für CPC-Verstöße (anders als VRRL Art. 24 Abs. 3–4)?
    Nein — diese Vorgabe aus dem Kommissionsvorschlag wurde in der verabschiedeten CCD2 gestrichen. -/
def art44EnthaeltVierProzentUntergrenze : Bool := false

/-- Sachverhalt zur Prüfung der Richtlinienkonformität nationaler Sanktionsvorschriften und einer
    Sanktionsveröffentlichung nach Art. 44 Abs. 1–3. -/
structure SanktionenFallArt44 where
  /-- Sind die nationalen Sanktionen wirksam, verhältnismäßig und abschreckend (Art. 44 Abs. 1)? -/
  wirksamVerhaeltnismaessigAbschreckend : Option Bool
  /-- Können bei weitverbreiteten Verstößen nach Art. 21 VO (EU) 2017/2394 Geldbußen im
      Verwaltungsverfahren verhängt werden (Art. 44 Abs. 2)? -/
  cpcGeldbusseVerwaltungsverfahren : Bool
  /-- Oder können hierfür gerichtliche Verfahren zur Verhängung von Geldbußen eingeleitet werden? -/
  cpcGeldbusseGerichtsverfahren : Bool
deriving DecidableEq, Repr

/-- Prüft die Konformität eines nationalen Sanktionsrahmens mit Art. 44 Abs. 1–2. -/
def sanktionsrahmenKonformArt44 (s : SanktionenFallArt44) : Ergebnis :=
  if !s.cpcGeldbusseVerwaltungsverfahren && !s.cpcGeldbusseGerichtsverfahren then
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

/-- Basis-Widerrufsfall (Verbraucher belehrt, Infos am Vertragsschlusstag erhalten). -/
private def basisWiderruf (absendeTag : Nat) : WiderrufFall where
  alleArt20_21InfosErhalten := true
  infoErhaltTag := 0
  belehrtUeberWiderrufsrecht := true
  absendeTagAbVertragsschluss := absendeTag
  tageProZwoelfMonate := 365
  verbundenerWarenkaufRueckgaberechtTage := 0
  notarAusnahmeAbs8AktivUndBestaetigt := false

/-- Exakte 14- vs. 15-Tage-Widerrufsfrist (Art. 26 Abs. 1), spätere Informationserteilung,
    Verlängerung bei verbundenem Warenkauf mit 30-Tage-Rückgaberecht (Art. 26 Abs. 3) sowie
    30- vs. 31-Tage-Rückzahlungsfrist (Art. 26 Abs. 5). -/
theorem widerruf_14_vs_15_tage_und_rueckgabe_art26 :
    widerrufFristgerechtArt26 (basisWiderruf 14) = .ja ∧
    widerrufFristgerechtArt26 (basisWiderruf 15) = .nein ∧
    widerrufFristgerechtArt26 { basisWiderruf 24 with infoErhaltTag := 10 } = .ja ∧
    widerrufFristgerechtArt26 { basisWiderruf 25 with infoErhaltTag := 10 } = .nein ∧
    widerrufFristgerechtArt26
      { basisWiderruf 30 with verbundenerWarenkaufRueckgaberechtTage := 30 } = .ja ∧
    widerrufFristgerechtArt26
      { basisWiderruf 31 with verbundenerWarenkaufRueckgaberechtTage := 30 } = .nein ∧
    widerrufRueckzahlungFristgerechtArt26Abs5 30 = true ∧
    widerrufRueckzahlungFristgerechtArt26Abs5 31 = false := by
  decide

/-- Exakte **12-Monate-plus-14-Tage-Ausschlussfrist** vs. **„ewiges Widerrufsrecht“** bei
    unterlassener Widerrufsbelehrung (Art. 26 Abs. 2 Satz 1 vs. Satz 2; parallel zu VRRL
    Art. 16b Abs. 1 UAbs. 3):
    * Mit Widerrufsbelehrung, aber fehlenden sonstigen Art.-20/21-Informationen: Tag `379` (= 365+14)
      noch fristgerecht (`.ja`), Tag `380` endgültig erloschen (`.nein`).
    * Ohne Widerrufsbelehrung nach Art. 21 Abs. 1 UAbs. 1 Buchst. p: selbst an Tag `380` und
      Tag `2000` bleibt das Widerrufsrecht offen (`.ja`). -/
theorem widerruf_12m_plus_14d_hart_vs_unbelehrt_ewig :
    widerrufFristgerechtArt26
      { basisWiderruf 379 with alleArt20_21InfosErhalten := false } = .ja ∧
    widerrufFristgerechtArt26
      { basisWiderruf 380 with alleArt20_21InfosErhalten := false } = .nein ∧
    widerrufFristgerechtArt26
      { basisWiderruf 380 with
        alleArt20_21InfosErhalten := false, belehrtUeberWiderrufsrecht := false } = .ja ∧
    widerrufFristgerechtArt26
      { basisWiderruf 2000 with
        alleArt20_21InfosErhalten := false, belehrtUeberWiderrufsrecht := false } = .ja ∧
    widerrufFristgerechtArt26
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

/-- Basis-Fall für vorzeitige Rückzahlung (20 000 EUR = 2 000 000 Cent, fester Sollzinssatz). -/
private def basisVorzeitig (restlaufzeitTage : Nat) : VorzeitigeRueckzahlungFall where
  vorzeitigZurueckgezahltCent := 2000000
  kumuliert12MonateEur := 20000
  restlaufzeitTage := restlaufzeitTage
  tageProJahr := 365
  ersparteZinsenCent := 100000
  festerSollzinssatz := true
  rueckzahlungAusVersicherung := false
  istUeberziehungsmoeglichkeit := false
  msSchwellenwertEur := none
  msHoehererVerlustErlaubt := false
  nachgewiesenerVerlustCent := none
  angemessenUndObjektivGerechtfertigt := some true

/-- Exakte Entschädigungs-Obergrenzen nach Art. 29 Abs. 2, 3, 4 Buchst. b und Abs. 5:
    * Restlaufzeit `366` Tage (> 1 Jahr): 1 % = `20 000` Cent zulässig, `20 001` Cent unzulässig.
    * Restlaufzeit `365` Tage (≤ 1 Jahr): 0,5 % = `10 000` Cent zulässig, `10 001` Cent unzulässig.
    * Art. 29 Abs. 5 Zinsdeckel: begrenzt die Entschädigung sogar bei nachgewiesenem höherem
      Verlust nach Art. 29 Abs. 4 Buchst. b auf `ersparteZinsenCent`.
    * Art. 29 Abs. 3: bei variablem Sollzinssatz oder Überziehungsmöglichkeit 0 Cent zulässig,
      1 Cent unzulässig. -/
theorem art29_entschaedigung_1_vs_05_prozent_und_zinsdeckel :
    entschaedigungZulaessigArt29 (basisVorzeitig 366) 20000 = .ja ∧
    entschaedigungZulaessigArt29 (basisVorzeitig 366) 20001 = .nein ∧
    entschaedigungZulaessigArt29 (basisVorzeitig 365) 10000 = .ja ∧
    entschaedigungZulaessigArt29 (basisVorzeitig 365) 10001 = .nein ∧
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

/-- Exakte Schwellenbefreiung **10 000 EUR vs. 10 001 EUR** innerhalb eines Zwölfmonatszeitraums
    nach Art. 29 Abs. 4 Buchst. a:
    * MS-Schwelle `10 000` EUR zulässig, `10 001` EUR unzulässig.
    * Bei voll ausgeschöpfter 10 000-EUR-Schwelle ist eine Rückzahlung von `10 000` EUR
      entschädigungsfrei (1 Cent unzulässig), während bei `10 001` EUR die 1-%-Obergrenze greift. -/
theorem art29_schwelle_10000_vs_10001_eur :
    msSchwelleZulaessigArt29Abs4a 10000 = true ∧
    msSchwelleZulaessigArt29Abs4a 10001 = false ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000000
        kumuliert12MonateEur := 10000
        msSchwellenwertEur := some 10000 } 1 = .nein ∧
    entschaedigungZulaessigArt29
      { basisVorzeitig 500 with
        vorzeitigZurueckgezahltCent := 1000100
        kumuliert12MonateEur := 10001
        msSchwellenwertEur := some 10000 } 10001 = .ja := by
  decide

/-- Zinsbegrenzung (Art. 31) und Sanktionen (Art. 44):
    * Art. 31 verpflichtet Mitgliedstaaten zu Begrenzungsmaßnahmen, legt aber keine EU-einheitliche
      Zahl fest (ohne nationale Obergrenze `.offen`; mit nationaler Obergrenze scharfe Kante).
    * Art. 44 Abs. 2 schreibt Geldbußen bei CPC-Verstößen nach Art. 21 VO (EU) 2017/2394 vor,
      enthält aber (anders als VRRL Art. 24 Abs. 3–4) keine 4-%-Umsatz-Untergrenze. -/
theorem art31_obergrenze_und_art44_sanktionen :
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
    art44EnthaeltVierProzentUntergrenze = false ∧
    sanktionsrahmenKonformArt44
      { wirksamVerhaeltnismaessigAbschreckend := some true
        cpcGeldbusseVerwaltungsverfahren := false
        cpcGeldbusseGerichtsverfahren := false } = .nein ∧
    sanktionsrahmenKonformArt44
      { wirksamVerhaeltnismaessigAbschreckend := some true
        cpcGeldbusseVerwaltungsverfahren := true
        cpcGeldbusseGerichtsverfahren := false } = .ja ∧
    sanktionVeroeffentlichungZulaessigArt44Abs3 (some false) (some false) = .ja ∧
    sanktionVeroeffentlichungZulaessigArt44Abs3 (some true) (some false) = .nein := by
  decide

end EuLawLean.Verbraucherkredit
