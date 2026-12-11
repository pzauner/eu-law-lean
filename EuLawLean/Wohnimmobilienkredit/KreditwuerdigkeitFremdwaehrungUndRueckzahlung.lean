import EuLawLean.Wohnimmobilienkredit.GeltungKopplungUndVorvertrag

/-!
# Wohnimmobilienkredit-Richtlinie (MCD): Kreditwürdigkeitsprüfung, Fremdwährungskredite, vorzeitige Rückzahlung und Zahlungsrückstände (Art. 18–28a RL 2014/17/EU)

Rechtsakt: Richtlinie 2014/17/EU über Wohnimmobilienkreditverträge für Verbraucher (MCD),
konsolidierte Fassung vom 30. 12. 2023 (`02014L0017-20231230`, einschließlich der Änderungen durch
die Referenzwerte-VO (EU) 2016/1011 und die Kreditdienstleister-RL (EU) 2021/2167 zu Art. 27a,
Art. 28 Abs. 1 und 1a sowie Art. 28a); ergänzend Erstfassung (`32014L0017`) für Erwägungsgründe.

Sprach-, System- und Rechtsprechungsbefunde in Kapitel 6–10 (`02014L0017-20231230`, abgeglichen
gegen EN und FR):
* **Verbot der Kündigung oder Vertragsänderung zum Nachteil des Verbrauchers (Art. 18 Abs. 4 &
  Art. 20 Abs. 3 UAbs. 2–3):** Einmal geschlossen, darf der Kreditgeber den Kreditvertrag weder
  wegen unrichtiger Kreditwürdigkeitsprüfung widerrufen oder zum Nachteil des Verbrauchers ändern
  (Art. 18 Abs. 4 Satz 1: DE „widerrufen“, EN „cancel“, FR „annule“) noch wegen bloß
  unvollständiger Verbraucherangaben beenden (Art. 20 Abs. 3 UAbs. 2: DE „beenden“). Ist
  **nachgewiesen**, dass der Verbraucher Informationen nach Art. 20 **wissentlich vorenthalten oder
  gefälscht** hat, greift die unionsrechtliche Sperre zwar nicht (Art. 18 Abs. 4 Satz 2 bzw. Art. 20
  Abs. 3 UAbs. 3); ein tatsächliches Kündigungs- oder Änderungsrecht entsteht daraus aber erst,
  wenn das **nationale Recht** für den konkreten Grund und die jeweilige Rechtsfolge eine solche
  Möglichkeit vorsieht.
* **20-Prozent-Schwelle bei Fremdwährungskrediten (Art. 23 Abs. 4 vs. Abs. 6):**
  - Nach **Art. 23 Abs. 4** greift die regelmäßige Warnpflicht erst bei einer Abweichung um **mehr
    als 20 %** (DE „um mehr als 20 %“, EN „by more than 20 %“, FR „de plus de 20 %“ — streng `> 20 %`
    bzw. `> 2000` Bp).
  - Nach **Art. 23 Abs. 6 Satz 2** entfällt das 20-Prozent-Beispiel im ESIS-Merkblatt dagegen nur,
    wenn das Wechselkursrisiko auf **weniger als 20 %** (`< 20 %` bzw. `< 2000` Bp) begrenzt wird.
    Bei einer vertraglichen Begrenzung auf exakt `20,00 %` bleibt das ESIS-Beispiel daher Pflicht
    (Abs. 6), während die laufende Warnpflicht (Abs. 4) bei exakt `20,00 %` noch nicht ausgelöst
    wird!
* **EuGH-Rechtsprechung zu Art. 25 (vorzeitige Rückzahlung):**
  - **EuGH, Urt. v. 9. 2. 2023, C-555/21, *UniCredit Bank Austria*, ECLI:EU:C:2023:78, Rn. 30, 34–35:**
    Anders als unter Art. 16 Abs. 1 RL 2008/48/EG (*Lexitor* C-383/18) und Art. 29 Abs. 1
    RL (EU) 2023/2225 (CCD2) steht Art. 25 Abs. 1 MCD einer nationalen Regelung nicht entgegen, die
    das Recht auf Kostenermäßigung auf **Zinsen und laufzeitabhängige Kosten** beschränkt und
    nachweislich laufzeitunabhängige Kosten nur insoweit ausnimmt, als die damit vergütete Leistung
    zum Zeitpunkt der vorzeitigen Rückzahlung **bereits vollständig erbracht** war. Einmalig
    erhobene Gebühren für noch ausstehende Leistungen fallen daher weiterhin unter Art. 25 Abs. 1.
    Strengeres nationales Recht zugunsten des Verbrauchers bleibt nach Art. 2 Abs. 1 MCD zulässig.
  - **EuGH, Urt. v. 17. 10. 2024, C-76/22, *QI / Santander Bank Polska*, ECLI:EU:C:2024:890,
    Tenor Nr. 1–2 & Rn. 37–40:** Legt der Kreditgeber **keine Informationen** vor, anhand deren das
    nationale Gericht prüfen kann, ob eine beim Vertragsschluss erhobene Provision
    laufzeitunabhängig ist und eine bereits vollständig erbrachte Leistung vergütet, **muss** das
    Gericht davon ausgehen, dass sie unter das Ermäßigungsrecht des Art. 25 Abs. 1 fällt; eine
    spezifische Berechnungsmethode schreibt Art. 25 Abs. 1 nicht vor.
  - **EuGH, Urt. v. 14. 3. 2024, C-536/22, *MW und CY / VR Bank Ravensburg-Weingarten*,
    ECLI:EU:C:2024:234, Tenor Nr. 1–3:** Art. 25 gilt auch bei vorzeitiger Erfüllung **nach
    Kündigung** durch den Verbraucher; Art. 25 Abs. 3 erlaubt bei der Entschädigung die
    Berücksichtigung des unmittelbar entstandenen **entgangenen Gewinns** (insb. Zinsmargenschaden
    unter Berücksichtigung einer pauschalen Wiederanlagerendite), sofern die Entschädigung
    angemessen und objektiv ist, keine Vertragsstrafe darstellt und den finanziellen Verlust des
    Kreditgebers nicht überschreitet.
* **Kreditdienstleister-RL (EU) 2021/2167 (Änderungen ab 30. 12. 2023):** Neu eingefügt wurden
  **Art. 27a** (Vorabinformationen vor Vertragsänderungen), **Art. 28 Abs. 1** (verbindliche Pflicht
  zu Nachsichtstrategien und Stundungsmaßnahmen statt bloßer „Bestärkung“ in der Erstfassung) nebst
  **Art. 28 Abs. 1a** sowie **Art. 28a** (Einwendungserhalt und Unterrichtung bei Forderungs- oder
  Vertragsabtretung).
* **Veraltete Verweise auf RL 95/46/EG:** Art. 18 Abs. 5 Buchst. b, Abs. 7, Art. 20 Abs. 5 und
  Art. 21 Abs. 3 verweisen auf die zum 25. 5. 2018 aufgehobene Datenschutzrichtlinie 95/46/EG
  (gesetzlich umgeleitet über Art. 94 Abs. 2 DSGVO VO (EU) 2016/679).

Modelliert:
* **Art. 18 & Art. 20:** Gewährungsverbot bei negativem KWP-Ergebnis (Art. 18 Abs. 5 Buchst. a),
  Verbot der primären Abstützung auf Immobilienwert oder Wertsteigerung außer bei Bau oder
  Renovierung (Art. 18 Abs. 3), Verbot nachträglicher Kündigung oder nachteiliger Änderung wegen
  unrichtiger KWP oder unvollständiger Verbraucherangaben außer bei nachgewiesener wissentlicher
  Vorenthaltung oder Fälschung (Art. 18 Abs. 4, Art. 20 Abs. 3 UAbs. 2–3), erneute KWP vor
  deutlicher Krediterhöhung (Art. 18 Abs. 6) sowie Ablehnungsmitteilung (Art. 18 Abs. 5 Buchst. c).
* **Art. 23 & Art. 24:** Fremdwährungskredit-Begriff (Art. 4 Nr. 28), Schutzrahmen (Umwandlungsrecht
  in alternative Währung zum Marktwechselkurs am Antragstag oder andere Risikobegrenzung, Abs. 1–3),
  exakte ganzzahlige `> 20 %`-Warnpflicht (Abs. 4 — sowohl centgenau per Kreuzmultiplikation als
  auch in Basispunkten `2000` vs. `2001`), `< 20 %`-Grenze für das ESIS-Beispiel (Abs. 6) sowie
  Anforderungen an variable Referenzzinssätze (Art. 24).
* **Art. 25:** Recht auf vollständige oder teilweise vorzeitige Erfüllung inkl. nach Kündigung
  (*VR Bank Ravensburg-Weingarten* C-536/22) und Festzins-Vorbehalt berechtigten Interesses
  (Abs. 5); Kostenermäßigung differenziert nach *UniCredit Bank Austria* (C-555/21), *Santander
  Bank Polska* (C-76/22) und strengerem nationalem Recht (Art. 2 Abs. 1); Entschädigungsprüfung
  nach Art. 25 Abs. 3 (Vertragsstrafenverbot, harte Verlustdeckelung inkl. entgangenen Gewinns
  nach C-536/22, nationale Höchstgrenze und Zeitspanne).
* **Art. 27a, Art. 28 & Art. 28a:** 5-Punkte-Vorabinformation bei Vertragsänderungen (Art. 27a),
  Nachsicht- und Stundungspflicht vor Einleitung der Zwangsvollstreckung (Art. 28 Abs. 1 & 1a),
  Verzugsgebühren-Kostenbegrenzung und zwingende Deckelung von Zusatzgebühren (Art. 28 Abs. 2–3),
  Rückgabe- und Bestpreisregeln samt Restschulderleichterung (Art. 28 Abs. 4–5) sowie
  Einwendungserhalt und Abtretungsmitteilung (Art. 28a Abs. 1–2).

Nicht modelliert:
* Immobilienbewertungsstandards und Gutachterunabhängigkeit im Einzelnen (Art. 19),
  Datenbankzugangsregeln (Art. 21) und Beratungsdienstleistungen (Art. 22).
* Konkrete finanzmathematische Formel zur Berechnung des Zinsmargenschadens (vgl. EuGH C-536/22
  *VR Bank Ravensburg-Weingarten* und C-76/22 *Santander Bank Polska*, Tenor Nr. 2: keine
  unionsrechtlich vorgegebene Einzelmethode) — der nachgewiesene finanzielle Verlust des
  Kreditgebers wird exakt in Eurocent als Parameter geführt.
-/

namespace EuLawLean.Wohnimmobilienkredit

open EuLawLean

/-! ## Gesetzliche Schwellenkonstanten (Kapitel 9–10) -/

/-- Art. 23 Abs. 4 & Abs. 6: Wechselkurs- bzw. Betragsschwankungsschwelle in Basispunkten —
    **20,00 %** (`2000` Bp). Abs. 4 verlangt streng **mehr als 20 %** (`> 2000` Bp); Abs. 6
    verlangt für den Wegfall des ESIS-Beispiels streng **weniger als 20 %** (`< 2000` Bp). -/
def fremdwaehrungSchwelleBpArt23 : Basispunkte := 2000

/-! ## Wörtliche Zitate (`02014L0017-20231230` Art. 4 Nr. 28, Art. 18–28a; ErwG aus `32014L0017`) -/

def erwg27_nachsicht : Zitat := zitat "32014L0017" "ErwG 27"
  "Bestehen nach Abschluss des Zwangsvollstreckungsverfahrens immer noch Schulden, so sollten die \
  Mitgliedstaaten den Schutz von Mindestlebensstandards gewährleisten und Maßnahmen ergreifen, \
  durch die eine Rückzahlung erleichtert und gleichzeitig eine langfristige Überschuldung \
  vermieden wird."

def erwg57_kwp_ergebnis : Zitat := zitat "32014L0017" "ErwG 57"
  "Der Beschluss des Kreditgebers über die Kreditgewährung sollte im Einklang mit dem Ergebnis \
  der Kreditwürdigkeitsprüfung stehen."

def erwg66_vorzeitige_rueckzahlung : Zitat := zitat "32014L0017" "ErwG 66"
  "Fällt die vorzeitige Rückzahlung in einen Zeitraum, für den ein fester Sollzinssatz vereinbart \
  wurde, kann die Möglichkeit der Ausübung des Rechts auf vorzeitige Rückzahlung in jedem Fall an \
  die Voraussetzung geknüpft werden, dass aufseiten des Verbrauchers ein berechtigtes Interesse \
  vorliegt, das von dem jeweiligen Mitgliedstaat zu spezifizieren ist."

def art4_28_fremdwaehrung : Zitat := zitat "02014L0017-20231230" "Art. 4 Nr. 28"
  "28. „Fremdwährungskredit“ einen Kreditvertrag, bei dem der Kredit a) auf eine andere Währung \
  lautet als die, in der der Verbraucher sein Einkommen bezieht oder die Vermögenswerte hält, aus \
  denen der Kredit zurückgezahlt werden soll, oder b) auf eine andere Währung als die Währung des \
  Mitgliedstaats lautet, in welchem der Verbraucher seinen Wohnsitz hat."

def art18_1_6 : Zitat := zitat "02014L0017-20231230" "Art. 18 Abs. 1–6"
  "(1) Die Mitgliedstaaten stellen sicher, dass der Kreditgeber vor Abschluss eines Kreditvertrags \
  eine eingehende Prüfung der Kreditwürdigkeit des Verbrauchers vornimmt. Bei der \
  Kreditwürdigkeitsprüfung werden die Faktoren, die für die Prüfung der Aussichten relevant sind, \
  dass der Verbraucher seinen Verpflichtungen aus dem Kreditvertrag nachkommt, in angemessener \
  Form berücksichtigt. (2) Die Mitgliedstaaten stellen sicher, dass die Verfahren und Angaben, auf \
  die sich die Bewertung stützt, festgelegt, dokumentiert und aufbewahrt werden. (3) Die \
  Kreditwürdigkeitsprüfung darf sich nicht hauptsächlich darauf stützen, dass der Wert der \
  Wohnimmobilie den Kreditbetrag übersteigt, oder auf die Annahme, dass der Wert der Wohnimmobilie \
  zunimmt, es sei denn, der Kreditvertrag dient zum Bau oder zur Renovierung der Wohnimmobilie. \
  (4) Die Mitgliedstaaten stellen sicher, dass ein von einem Kreditgeber mit einem Verbraucher \
  abgeschlossener Kreditvertrag vom Kreditgeber nicht nachträglich mit der Begründung widerrufen \
  oder zum Nachteil des Verbrauchers geändert werden kann, dass die Prüfung der Kreditwürdigkeit \
  nicht ordnungsgemäß durchgeführt wurde. Dieser Absatz findet keine Anwendung, wenn nachgewiesen \
  ist, dass der Verbraucher Informationen im Sinne des Artikels 20 wissentlich vorenthalten oder \
  gefälscht hat. (5) Die Mitgliedstaaten stellen sicher, dass a) der Kreditgeber dem Verbraucher \
  den Kredit nur bereitstellt, wenn aus der Kreditwürdigkeitsprüfung hervorgeht, dass es \
  wahrscheinlich ist, dass die Verpflichtungen im Zusammenhang mit dem Kreditvertrag in der gemäß \
  diesem Vertrag vorgeschriebenen Weise erfüllt werden; b) der Kreditgeber den Verbraucher im \
  Einklang mit Artikel 10 der Richtlinie 95/46/EG vorab darüber informiert, dass eine \
  Datenbankabfrage vorgenommen wird; c) der Kreditgeber, wenn der Kreditantrag abgelehnt wird, den \
  Verbraucher unverzüglich über die Ablehnung unterrichtet und gegebenenfalls darüber, dass die \
  Entscheidung auf einer automatisierten Verarbeitung von Daten beruht. Beruht die Ablehnung auf \
  dem Ergebnis einer Datenbankabfrage, so unterrichtet der Kreditgeber den Verbraucher über das \
  Ergebnis dieser Abfrage und über die Einzelheiten der betreffenden Datenbank. (6) Die \
  Mitgliedstaaten stellen sicher, dass vor einer deutlichen Erhöhung des Gesamtkreditbetrags nach \
  dem Abschluss des Kreditvertrags die Kreditwürdigkeit des Verbrauchers auf der Grundlage von \
  aktualisierten Angaben erneut geprüft wird, es sei denn ein derartiger zusätzlicher Kredit war \
  bereits im Rahmen der ursprünglichen Kreditwürdigkeitsprüfung vorgesehen und enthalten."

def art20_3_uabs2_3 : Zitat := zitat "02014L0017-20231230" "Art. 20 Abs. 3 UAbs. 2–3"
  "Die Mitgliedstaaten erlauben es einem Kreditgeber nicht, einen Kreditvertrag mit der Begründung \
  zu beenden, dass die vor Abschluss des Kreditvertrags vom Verbraucher erhaltenen Angaben \
  unvollständig waren. Unterabsatz 2 hindert die Mitgliedstaaten nicht daran, es dem Kreditgeber \
  zu erlauben, einen Kreditvertrag zu kündigen, wenn nachgewiesen ist, dass der Verbraucher \
  Informationen wissentlich vorenthalten oder gefälscht hat."

def art23_1_6 : Zitat := zitat "02014L0017-20231230" "Art. 23 Abs. 1–6"
  "(1) Die Mitgliedstaaten stellen sicher, dass für den Fall, dass sich ein Kreditvertrag auf \
  einen Fremdwährungskredit bezieht, zum Zeitpunkt des Abschlusses des Kreditvertrags ein \
  geeigneter Regelungsrahmen existiert, mit dem zumindest gewährleistet wird, a) dass der \
  Verbraucher unter festgelegten Bedingungen das Recht hat, den Kreditvertrag auf eine alternative \
  Währung umzustellen, oder b) dass andere Vorkehrungen getroffen wurden, um das für den \
  Verbraucher im Rahmen des Kreditvertrags bestehende Wechselkursrisiko zu begrenzen. (2) Die in \
  Absatz 1 Buchstabe a genannte alternative Währung ist entweder a) die Währung, in der der \
  Verbraucher überwiegend sein Einkommen bezieht oder Vermögenswerte hält, aus denen der Kredit \
  zurückgezahlt werden soll, wie zum Zeitpunkt der jüngsten Kreditwürdigkeitsprüfung, die im \
  Zusammenhang mit dem Kreditvertrag durchgeführt wurde, angegeben, oder b) die Währung des \
  Mitgliedstaats, in welchem der Verbraucher seinen Wohnsitz hat oder in welchem er bei Abschluss \
  des Kreditvertrags seinen Wohnsitz hatte. Die Mitgliedstaaten können festlegen, ob dem \
  Verbraucher die beiden in Unterabsatz 1 Buchstaben a und b genannten Wahlmöglichkeiten oder nur \
  eine zur Verfügung stehen, oder sie können den Kreditgebern die Festlegung überlassen, ob dem \
  Verbraucher beide der in Unterabsatz 1 Buchstaben a und b genannten Wahlmöglichkeiten oder nur \
  eine von diesen zur Verfügung steht. (3) Hat der Verbraucher das Recht, den Kreditvertrag gemäß \
  Absatz 1 Buchstabe a auf eine alternative Währung umzustellen, so stellt der Mitgliedstaat \
  sicher, dass der für die Umstellung verwendete Wechselkurs dem am Tag des Antrags auf Umstellung \
  geltenden Marktwechselkurs entspricht, sofern im Kreditvertrag nichts anderes festgelegt ist. \
  (4) Die Mitgliedstaaten stellen sicher, dass der Kreditgeber einen Verbraucher, der einen \
  Fremdwährungskredit aufgenommen hat, auf Papier oder auf einem anderen dauerhaften Datenträger \
  regelmäßig zumindest dann warnt, wenn der Wert des vom Verbraucher noch zu zahlenden \
  Gesamtbetrags oder der regelmäßigen Raten um mehr als 20 % von dem Wert abweicht, der gegeben \
  wäre, wenn der Wechselkurs zwischen der Währung des Kreditvertrags und der Währung des \
  Mitgliedstaats zum Zeitpunkt des Abschlusses des Kreditvertrags angewandt würde. Mit dieser \
  Warnung wird der Verbraucher über einen Anstieg des vom Verbraucher zu zahlenden Gesamtbetrags \
  sowie gegebenenfalls über sein Recht auf Umstellung in eine andere Währung und die hierfür \
  geltenden Bedingungen informiert, und es werden andere anwendbare Mechanismen erläutert, um das \
  Wechselkursrisiko für den Verbraucher zu begrenzen. (5) Die Mitgliedstaaten können weitere \
  Regelungen für Fremdwährungskredite festlegen, sofern diese keine rückwirkende Geltung haben. \
  (6) Der Verbraucher wird im ESIS-Merkblatt und im Kreditvertrag über die nach diesem Artikel \
  geltenden Regelungen unterrichtet. Ist im Kreditvertrag keine Bestimmung vorgesehen, wonach das \
  Wechselkursrisiko für den Verbraucher auf eine Wechselkursschwankung von weniger als 20 % \
  begrenzt wird, so ist im ESIS-Merkblatt ein Beispiel anzugeben, das die Auswirkungen einer \
  Wechselkursschwankung von 20 % deutlich macht."

def art24_variabel : Zitat := zitat "02014L0017-20231230" "Art. 24"
  "Handelt es sich bei dem Kreditvertrag um einen Kreditvertrag mit variablem Zinssatz, so stellen \
  die Mitgliedstaaten sicher, dass: a) etwaige Indizes oder Referenzzinssätze, die zur Berechnung \
  des Sollzinssatzes herangezogen werden, klar, verfügbar, objektiv und von den Vertragsparteien \
  des Kreditvertrages und den zuständigen Behörden überprüfbar sind, und b) frühere Aufzeichnungen \
  der Indizes zur Berechnung des Sollzinssatzes entweder von den Stellen, die diese Indizes zur \
  Verfügung stellen, oder von den Kreditgebern aufbewahrt werden."

def art25_1_2 : Zitat := zitat "02014L0017-20231230" "Art. 25 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass die Verbraucher das Recht haben, ihre \
  Verbindlichkeiten aus einem Kreditvertrag vollständig oder teilweise vor Ablauf des Vertrags zu \
  erfüllen. In solchen Fällen hat der Verbraucher das Recht auf Ermäßigung der Gesamtkosten des \
  Kredits für den Verbraucher, die sich nach den Zinsen und den Kosten für die verbleibende \
  Laufzeit des Vertrags richtet. (2) Die Mitgliedstaaten können die Ausübung des in Absatz 1 \
  genannten Rechts an bestimmte Bedingungen knüpfen. Solche Bedingungen können die zeitliche \
  Begrenzung der Ausübung dieses Rechts, eine je nach Art des Sollzinssatzes oder je nach \
  Zeitpunkt, zu dem der Verbraucher das Recht ausübt, unterschiedliche Behandlung oder \
  Beschränkungen hinsichtlich der Umstände, unter denen dieses Recht ausgeübt werden kann, \
  beinhalten."

def art25_3_5 : Zitat := zitat "02014L0017-20231230" "Art. 25 Abs. 3–5"
  "(3) Die Mitgliedstaaten können vorsehen, dass der Kreditgeber, sofern gerechtfertigt, eine \
  angemessene und objektive Entschädigung für die möglicherweise entstandenen, unmittelbar mit der \
  vorzeitigen Rückzahlung des Kredits zusammenhängenden Kosten verlangen kann; sie verhängen \
  jedoch keine Vertragsstrafen gegen den Verbraucher. Hierbei darf die Entschädigung den \
  finanziellen Verlust des Kreditgebers nicht überschreiten. Vorbehaltlich dieser Voraussetzungen \
  können die Mitgliedstaaten vorsehen, dass die Entschädigung einen bestimmten Umfang nicht \
  überschreiten darf oder nur für eine bestimmte Zeitspanne zulässig ist. (4) Beabsichtigt ein \
  Verbraucher, seine Verbindlichkeiten aus einem Kreditvertrag vor Ablauf des Vertrags zu \
  erfüllen, so erteilt der Kreditgeber dem Verbraucher unverzüglich nach Eingang des Antrags die \
  für die Prüfung dieser Möglichkeit erforderlichen Informationen auf Papier oder einem anderen \
  dauerhaften Datenträger. Diese Informationen müssen mindestens eine Quantifizierung der \
  Auswirkungen der Erfüllung der Verbindlichkeiten vor Ablauf des Kreditvertrags für den \
  Verbraucher enthalten sowie etwaige herangezogene Annahmen klar angeben. Alle herangezogenen \
  Annahmen müssen vernünftig und zu rechtfertigen sein. (5) Fällt die vorzeitige Rückzahlung in \
  einen Zeitraum, für den ein fester Sollzinssatz vereinbart wurde, können die Mitgliedstaaten die \
  Möglichkeit der Ausübung des Rechts nach Absatz 1 an die Voraussetzung knüpfen, dass aufseiten \
  des Verbrauchers ein berechtigtes Interesse vorliegt."

def art27a_aenderung : Zitat := zitat "02014L0017-20231230" "Art. 27a"
  "Unbeschadet anderer aus dieser Richtlinie erwachsender Pflichten stellen die Mitgliedstaaten \
  sicher, dass der Kreditgeber dem Verbraucher vor der Änderung der Bedingungen eines \
  Kreditvertrags folgende Informationen mitteilt: a) eine klare Beschreibung der vorgeschlagenen \
  Änderungen und, gegebenenfalls, des Erfordernisses des Einverständnisses des Verbrauchers oder \
  der gesetzlich eingeführten Änderungen; b) den zeitlichen Rahmen für die Umsetzung der in \
  Buchstabe a genannten Änderungen; c) die Beschwerdemöglichkeiten, die dem Verbraucher gegen die \
  in Buchstabe a genannten Änderungen zur Verfügung stehen; d) die Frist, innerhalb deren eine \
  solche Beschwerde eingelegt werden kann; e) die Bezeichnung und die Anschrift der zuständigen \
  Behörde, bei der der Verbraucher diese Beschwerde einreichen kann."

def art28_1_5 : Zitat := zitat "02014L0017-20231230" "Art. 28 Abs. 1–5"
  "(1) Die Mitgliedstaaten schreiben den Kreditgebern vor, über angemessene Strategien und \
  Verfahren zu verfügen, damit diese sich bemühen, je nach Sachlage angemessene Nachsicht walten \
  zu lassen, bevor Zwangsvollstreckungsverfahren eingeleitet werden. Derartige Stundungsmaßnahmen \
  müssen unter anderem den Umständen des Verbrauchers Rechnung tragen und können unter anderem \
  Folgendes umfassen: a) eine vollständige oder anteilige Umschuldung eines Kreditvertrags; b) \
  eine Änderung der geltenden Bedingungen eines Kreditvertrags, die unter anderem Folgendes \
  umfassen kann: i) eine Verlängerung der Laufzeit des Kreditvertrags, ii) eine Änderung der Art \
  des Kreditvertrags, iii) einen Zahlungsaufschub für alle oder einen Teil der Rückzahlungsraten \
  in einem bestimmten Zeitraum, iv) eine Änderung des Zinssatzes, v) ein Angebot einer \
  Zahlungsunterbrechung, vi) anteilige Rückzahlungen, vii) Währungsumrechnungen, viii) einen \
  Teilerlass und eine Schuldenkonsolidierung. (1a) Die Liste der möglichen Stundungsmaßnahmen \
  gemäß Absatz 1 Buchstabe b lässt die Bestimmungen des nationalen Rechts unberührt und \
  verpflichtet die Mitgliedstaaten nicht dazu, all diese Maßnahmen in ihrem nationalen Recht \
  vorzusehen. (2) Die Mitgliedstaaten können festlegen, dass Gebühren, die der Kreditgeber im \
  Zusammenhang mit dem Zahlungsausfall gegebenenfalls festlegen und dem Verbraucher in Rechnung \
  stellen darf, nicht höher sein dürfen als erforderlich, um den Kreditgeber für die Kosten zu \
  entschädigen, die ihm aufgrund des Zahlungsausfalls entstanden sind. (3) Die Mitgliedstaaten \
  können den Kreditgebern gestatten, dem Verbraucher bei Zahlungsausfall zusätzliche Gebühren in \
  Rechnung zu stellen. In diesem Fall sehen die Mitgliedstaaten eine Deckelung dieser Gebühren \
  vor. (4) Die Mitgliedstaaten hindern die Parteien eines Kreditvertrags nicht daran, sich \
  ausdrücklich darauf zu einigen, dass die Rückgabe oder Übertragung der Sicherheit oder des \
  Erlöses aus der Verwertung der Sicherheit als für die Tilgung des Kredits ausreichend angesehen \
  wird. (5) Beeinflusst der für die Immobilie erhaltene Preis den vom Verbraucher geschuldeten \
  Betrag, so verfügen die Mitgliedstaaten über Verfahren und Maßnahmen, um zu ermöglichen, dass \
  für die Immobilie, die Gegenstand der Zwangsvollstreckung ist, der bestmögliche Preis erzielt \
  wird. Verbleiben nach Abschluss des Zwangsvollstreckungsverfahrens offene Verbindlichkeiten, so \
  stellen die Mitgliedstaaten sicher, dass Maßnahmen ergriffen werden, um zum Schutz der \
  Verbraucher die Rückzahlung zu erleichtern."

def art28a_1_2 : Zitat := zitat "02014L0017-20231230" "Art. 28a Abs. 1–2"
  "(1) Werden die Ansprüche des Kreditgebers aus einem Kreditvertrag oder der Kreditvertrag selbst \
  auf einen Dritten übertragen, so kann der Verbraucher dem Zessionar gegenüber die Einwendungen \
  geltend machen, die dem Verbraucher gegen den ursprünglichen Kreditgeber zustanden, und zwar \
  einschließlich der Aufrechnung von Gegenforderungen, soweit das in dem betreffenden \
  Mitgliedstaat zulässig ist. (2) Der Verbraucher ist über die in Absatz 1 genannte Übertragung zu \
  unterrichten, es sei denn, der ursprüngliche Kreditgeber tritt mit dem Einverständnis des \
  Zessionars dem Verbraucher gegenüber nach wie vor als Kreditgeber auf."

/-! ## 1. Kreditwürdigkeitsprüfung und Kündigungsverbot (Art. 18 & Art. 20) -/

/-- Sachverhalt zur Prüfung der Zulässigkeit der Kreditgewährung nach Art. 18 Abs. 1, 3 und 5. -/
structure KwpGewaehrungsAnfrageArt18 where
  /-- Wurde vor Vertragsschluss eine eingehende Kreditwürdigkeitsprüfung durchgeführt (Abs. 1)? -/
  eingehendeKwpDurchgefuehrt : Bool
  /-- Stützt sich die KWP hauptsächlich auf den Immobilienwert oder eine Wertsteigerungsannahme
      (grundsätzlich unzulässig nach Abs. 3)? -/
  hauptsaechlichAufImmobilienwertGestuetzt : Bool
  /-- Dient der Kreditvertrag zum Bau oder zur Renovierung der Wohnimmobilie (Rückausnahme
      in Art. 18 Abs. 3 Hs. 2)? -/
  zweckBauOderRenovierung : Bool
  /-- Geht aus der KWP hervor, dass die vertragsgemäße Erfüllung der Verpflichtungen
      wahrscheinlich ist (Art. 18 Abs. 5 Buchst. a; `none` → `.offen`)? -/
  erfuellungWahrscheinlich : Option Bool
deriving DecidableEq, Repr

/-- Art. 18 Abs. 1, 3 und 5 Buchst. a: Darf der Kreditgeber dem Verbraucher den Kredit gewähren?
    * Ohne eingehende KWP: `.nein`.
    * Bei primärer Abstützung auf den Immobilienwert ohne Bau- oder Renovierungszweck (Abs. 3):
      `.nein`.
    * Bei negativem KWP-Ergebnis (`some false`): zwingendes Gewährungsverbot (`.nein`, Abs. 5
      Buchst. a); bei ungeklärter Erfüllungswahrscheinlichkeit (`none`): `.offen`. -/
def kreditGewaehrungZulaessigArt18 (a : KwpGewaehrungsAnfrageArt18) : Ergebnis :=
  if !a.eingehendeKwpDurchgefuehrt then
    .nein
  else if a.hauptsaechlichAufImmobilienwertGestuetzt && !a.zweckBauOderRenovierung then
    .nein
  else
    vonOption a.erfuellungWahrscheinlich

/-- Begründung des Kreditgebers für eine nachträgliche Kündigung, einen Widerruf oder eine
    Änderung des abgeschlossenen Kreditvertrags zum Nachteil des Verbrauchers (Art. 18 Abs. 4
    und Art. 20 Abs. 3 UAbs. 2–3). -/
inductive NachtraeglicheKwpBegruendung where
  /-- Art. 18 Abs. 4 Satz 1: Die Kreditwürdigkeitsprüfung wurde nicht ordnungsgemäß durchgeführt. -/
  | kwpNichtOrdnungsgemaessDurchgefuehrt
  /-- Art. 20 Abs. 3 UAbs. 2: Die vor Vertragsschluss vom Verbraucher erhaltenen Angaben waren
      unvollständig. -/
  | verbraucherAngabenUnvollstaendig
deriving DecidableEq, Repr

/-- Art der vom Kreditgeber beabsichtigten nachträglichen Maßnahme nach Vertragsschluss
    (trennt die unterschiedlichen Rechtsfolgen von Art. 18 Abs. 4 und Art. 20 Abs. 3 UAbs. 2–3). -/
inductive NachtraeglicheMassnahmeArt18Art20 where
  /-- Widerruf bzw. Kündigung / Beendigung des abgeschlossenen Kreditvertrags
      (sowohl von Art. 18 Abs. 4 als auch von Art. 20 Abs. 3 UAbs. 2–3 erfasst). -/
  | kuendigungOderWiderruf
  /-- Einseitige Änderung des Kreditvertrags zum Nachteil des Verbrauchers
      (ausdrücklich von Art. 18 Abs. 4 Satz 1 erfasst, nicht Gegenstand des reinen
      Beendigungs- und Kündigungstatbestands in Art. 20 Abs. 3 UAbs. 2–3). -/
  | nachteiligeVertragsaenderung
deriving DecidableEq, Repr

/-- Art. 18 Abs. 4 & Art. 20 Abs. 3 UAbs. 2–3 (Ebene 1 — unionsrechtliche Sperre):
    Greift das **unionsrechtliche Verbot** des Art. 18 Abs. 4 Satz 1 bzw. des Art. 20 Abs. 3
    UAbs. 2 für die konkret angegebene Begründung und Maßnahme?
    * Bei unrichtiger KWP (Art. 18 Abs. 4): Verbot umfasst sowohl Widerruf/Kündigung als auch
      nachteilige Vertragsänderung; nur bei nachgewiesenem wissentlichem Vorenthalten oder
      Fälschen (`some true`) findet Art. 18 Abs. 4 keine Anwendung (`.nein`).
    * Bei unvollständigen Verbraucherangaben (Art. 20 Abs. 3 UAbs. 2–3): Verbot erfasst die
      Beendigung/Kündigung (`.kuendigungOderWiderruf`) und entfällt nur bei Nachweis wissentlichen
      Vorenthaltens/Fälschens (`some true` → `.nein`); für eine bloße Vertragsänderung enthält
      Art. 20 Abs. 3 UAbs. 2 kein eigenes Kündigungsverbot (`.nein`; maßgeblich sind dann Art. 18
      Abs. 4, Art. 41 Buchst. b und nationales Recht). -/
def unionsrechtlichesVerbotArt18Abs4Art20Abs3
    (grund : NachtraeglicheKwpBegruendung)
    (massnahme : NachtraeglicheMassnahmeArt18Art20)
    (nachweisWissentlichVorenthaltenOderGefaelscht : Option Bool) : Ergebnis :=
  match grund, massnahme with
  | .kwpNichtOrdnungsgemaessDurchgefuehrt, _ =>
    ergebnisNicht (vonOption nachweisWissentlichVorenthaltenOderGefaelscht)
  | .verbraucherAngabenUnvollstaendig, .kuendigungOderWiderruf =>
    ergebnisNicht (vonOption nachweisWissentlichVorenthaltenOderGefaelscht)
  | .verbraucherAngabenUnvollstaendig, .nachteiligeVertragsaenderung =>
    .nein

/-- Art. 18 Abs. 4 & Art. 20 Abs. 3 UAbs. 2–3 (Ebene 2 — Gesamtprüfung mit nationaler Ermächtigung):
    Darf der Kreditgeber die konkret gewählte Maßnahme (`massnahme`) auf den angegebenen Grund
    (`grund`) stützen?
    * Greift die unionsrechtliche Sperre (`.ja`, insbesondere mangels Nachweises wissentlichen
      Vorenthaltens oder Fälschens): **strikt verboten** (`.nein`), selbst wenn nationales Recht
      sie vorsehen wollte.
    * Entfällt die unionsrechtliche Sperre (Art. 18 Abs. 4 Satz 2 bzw. Art. 20 Abs. 3 UAbs. 3),
      begründet der Täuschungsnachweis allein noch **kein** Kündigungs- oder Änderungsrecht:
      erforderlich ist zusätzlich, dass das **nationale Recht** für diese Maßnahme tatsächlich eine
      Ermächtigung vorsieht (`nationaleErmaechtigungFuerMassnahme = some true` → `.ja`,
      `some false` → `.nein`, `none` → `.offen`). -/
def nachtraeglicheKuendigungOderNachteiligeAenderungZulaessigArt18Abs4
    (grund : NachtraeglicheKwpBegruendung)
    (massnahme : NachtraeglicheMassnahmeArt18Art20)
    (nachweisWissentlichVorenthaltenOderGefaelscht : Option Bool)
    (nationaleErmaechtigungFuerMassnahme : Option Bool) : Ergebnis :=
  let verbot :=
    unionsrechtlichesVerbotArt18Abs4Art20Abs3 grund massnahme
      nachweisWissentlichVorenthaltenOderGefaelscht
  ergebnisUnd (ergebnisNicht verbot) (vonOption nationaleErmaechtigungFuerMassnahme)

/-- Art. 18 Abs. 6: Ist vor einer Krediterhöhung nach Vertragsschluss eine erneute KWP auf Basis
    aktualisierter Angaben zwingend erforderlich? -/
def erneuteKwpErforderlichArt18Abs6 (deutlicheErhoehungGesamtkreditbetrag : Option Bool)
    (bereitsInUrspruenglicherKwpEnthalten : Bool) : Ergebnis :=
  if bereitsInUrspruenglicherKwpEnthalten then
    .nein
  else
    vonOption deutlicheErhoehungGesamtkreditbetrag

/-- Art. 18 Abs. 5 Buchst. c: Umfang der unverzüglichen Unterrichtungspflicht bei Ablehnung des
    Kreditantrags. -/
structure AblehnungsMitteilungPflichtArt18Abs5c where
  unverueglicheAblehnungsinfo : Bool
  hinweisAufAutomatisierteVerarbeitung : Bool
  ergebnisUndEinzelheitenDatenbank : Bool
deriving DecidableEq, Repr

def ablehnungsMitteilungPflichtArt18Abs5c (antragAbgelehnt : Bool)
    (beruhtAufAutomatisierterVerarbeitung : Bool)
    (beruhtAufDatenbankabfrage : Bool) : AblehnungsMitteilungPflichtArt18Abs5c :=
  if !antragAbgelehnt then
    ⟨false, false, false⟩
  else
    ⟨true, beruhtAufAutomatisierterVerarbeitung, beruhtAufDatenbankabfrage⟩

/-! ## 2. Fremdwährungskredite und variable Zinssätze (Art. 4 Nr. 28, Art. 23 & Art. 24) -/

/-- Art. 4 Nr. 28: Liegt ein Fremdwährungskredit vor? -/
def istFremdwaehrungskreditArt4Nr28
    (kreditWaehrungAbweichendVonEinkommenOderVermoegen : Bool)
    (kreditWaehrungAbweichendVonWohnsitzMitgliedstaat : Bool) : Bool :=
  kreditWaehrungAbweichendVonEinkommenOderVermoegen ||
  kreditWaehrungAbweichendVonWohnsitzMitgliedstaat

/-- Art. 23 Abs. 1–2: Art des gesetzlichen Schutzrahmens bei Abschluss eines Fremdwährungskredits. -/
inductive FremdwaehrungsSchutzrahmenArt23 where
  /-- Buchst. a: Recht auf Umwandlung in Einkommens- oder Vermögenswährung (Abs. 2a) oder
      Wohnsitzmitgliedstaatswährung (Abs. 2b). -/
  | umwandlungsrecht (alternativeWaehrungNachAbs2aOder2b : Bool)
      (marktwechselkursAmAntragstagOderVereinbart : Bool)
  /-- Buchst. b: Andere geeignete Vorkehrungen zur Begrenzung des Wechselkursrisikos. -/
  | andereRisikobegrenzung (vorkehrungenWirksamZurBegrenzung : Option Bool)
  /-- Kein Schutzrahmen vorhanden (verstößt gegen Art. 23 Abs. 1!). -/
  | keinSchutzrahmen
deriving DecidableEq, Repr

/-- Art. 23 Abs. 1–3: Genügt der Schutzrahmen für einen Fremdwährungskredit den unionsrechtlichen
    Anforderungen? -/
def fremdwaehrungSchutzrahmenKonformArt23 : FremdwaehrungsSchutzrahmenArt23 → Ergebnis
  | .umwandlungsrecht altOk kursOk => vonBool (altOk && kursOk)
  | .andereRisikobegrenzung wirksam => vonOption wirksam
  | .keinSchutzrahmen => .nein

/-- Art. 23 Abs. 4: Exakte ganzzahlige Prüfung (ohne Rundungs- oder Gleitkommafehler über
    Kreuzmultiplikation!), ob ein aktueller Betrag (`aktuellerWertCent`, Restbetrag oder Rate)
    um **mehr als 20 %** vom Referenzwert zum Vertragsabschluss-Wechselkurs (`ursprungWertCent`)
    abweicht (`|aktuell - ursprung| * 100 > ursprung * 20`).
    Bei `ursprungWertCent = 0` greift die Verhältnisprüfung nicht (`false`). -/
def weichtUmMehrAls20ProzentAbCent (ursprungWertCent aktuellerWertCent : Cent) : Bool :=
  if ursprungWertCent == 0 then
    false
  else
    let diff :=
      if aktuellerWertCent ≥ ursprungWertCent then
        aktuellerWertCent - ursprungWertCent
      else
        ursprungWertCent - aktuellerWertCent
    diff * 100 > ursprungWertCent * 20

/-- Art. 23 Abs. 4: Besteht eine Pflicht zur regelmäßigen Warnung auf Papier oder einem anderen
    dauerhaften Datenträger? Ausgelöst, sobald **entweder** der noch zu zahlende Gesamtbetrag
    **oder** die regelmäßige Rate um **mehr als 20 %** abweicht. -/
def fremdwaehrungWarnpflichtArt23Abs4 (istFremdwaehrungskredit : Bool)
    (ursprungGesamtCent aktuellGesamtCent : Cent)
    (ursprungRateCent aktuellRateCent : Cent) : Bool :=
  istFremdwaehrungskredit &&
    (weichtUmMehrAls20ProzentAbCent ursprungGesamtCent aktuellGesamtCent ||
     weichtUmMehrAls20ProzentAbCent ursprungRateCent aktuellRateCent)

/-- Art. 23 Abs. 4 (Basispunkt-Variante): Warnpflicht bei Abweichung `> 2000` Basispunkte
    (`> 20,00 %`). Beidseitige Kante `2000` Bp (`false`) vs. `2001` Bp (`true`). -/
def fremdwaehrungWarnpflichtBpArt23Abs4 (istFremdwaehrungskredit : Bool)
    (abweichungBp : Basispunkte) : Bool :=
  istFremdwaehrungskredit && abweichungBp > fremdwaehrungSchwelleBpArt23

/-- Art. 23 Abs. 6 Satz 2: Muss im ESIS-Merkblatt ein anschauliches Beispiel für eine
    Wechselkursschwankung von 20 % angegeben werden?
    Entfällt nur, wenn der Kreditvertrag das Wechselkursrisiko ausdrücklich auf **weniger als
    20 %** (`maxSchwankungBp < 2000`) begrenzt! Bei einer Begrenzung auf genau `20,00 %`
    (`some 2000`) bleibt das ESIS-Beispiel daher zwingend (`true`)! -/
def esis20ProzentBeispielPflichtArt23Abs6 (istFremdwaehrungskredit : Bool)
    (vertraglicheRisikoObergrenzeBp : Option Basispunkte) : Bool :=
  if !istFremdwaehrungskredit then
    false
  else
    match vertraglicheRisikoObergrenzeBp with
    | none => true
    | some capBp => !(capBp < fremdwaehrungSchwelleBpArt23)

/-- Art. 24: Entspricht ein Kreditvertrag mit variablem Zinssatz den Anforderungen an Indizes
    und Aufbewahrung? -/
def variablerZinssatzKonformArt24 (indexKlarVerfuegbarObjektivUeberpruefbar : Option Bool)
    (historischeIndexdatenAufbewahrt : Bool) : Ergebnis :=
  if !historischeIndexdatenAufbewahrt then
    .nein
  else
    vonOption indexKlarVerfuegbarObjektivUeberpruefbar

/-! ## 3. Vorzeitige Rückzahlung und Entschädigung (Art. 25 & EuGH C-555/21, C-76/22, C-536/22) -/

/-- Art der Kostenposition bei vorzeitiger Rückzahlung nach Art. 25 Abs. 1 MCD im Lichte von
    **EuGH C-555/21 (*UniCredit Bank Austria*, Rn. 30, 34–35)** und **EuGH C-76/22 (*Santander
    Bank Polska*, Rn. 37–40)**. -/
inductive KostenartArt25 where
  /-- Zinsen und sonstige von der Restlaufzeit abhängige Kosten → unionsrechtlich zwingend
      ermäßigungspflichtig (`.ja`). -/
  | zinsenUndLaufzeitabhaengig
  /-- Nachweislich laufzeitunabhängige Kosten (z. B. einmalig erhobene Abschluss- oder
      Bearbeitungsgebühr): nach **EuGH C-555/21 (*UniCredit Bank Austria*, Rn. 30, 34–35)** und
      **EuGH C-76/22 (*Santander Bank Polska*, Rn. 37–40)** im MCD-Mindeststandard nur dann von
      der Ermäßigung ausgenommen (`.nein`), wenn die vergütete Leistung zum Zeitpunkt der
      vorzeitigen Rückzahlung **bereits vollständig erbracht** war (`some true`). Steht die
      vergütete Leistung ganz oder teilweise noch aus (`some false`), ist auch eine einmalig
      erhobene Gebühr in die Ermäßigung einzubeziehen (`.ja`); bei ungeklärtem Leistungsstand
      (`none`) ehrlich `.offen`. Strengeres nationales Recht (Art. 2 Abs. 1) bezieht alle Kosten
      ein (`.ja`). -/
  | laufzeitunabhaengigNachgewiesen (leistungBeiRueckzahlungVollstaendigErbracht : Option Bool)
  /-- Kostenposition, bei der der Kreditgeber **keine Informationen** vorgelegt hat, anhand deren
      das nationale Gericht Laufzeitunabhängigkeit und Leistungsstand prüfen kann: nach **EuGH
      C-76/22 (*Santander Bank Polska*, 17. 10. 2024, Tenor Nr. 1)** zwingend zugunsten des
      Verbrauchers in die Ermäßigung einzubeziehen (`.ja`)! -/
  | unklarOhneAufschluesselungDurchKreditgeber
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1 i. V. m. EuGH C-555/21 (*UniCredit Bank Austria*), C-76/22 (*Santander Bank
    Polska*) und Art. 2 Abs. 1 (Mindestharmonisierung): Ist die Kostenposition bei vorzeitiger
    Rückzahlung anteilig zu ermäßigen? -/
def kostenInErmaessigungArt25Abs1 (art : KostenartArt25)
    (strengeresNationalesRechtAlleKosten : Bool := false) : Ergebnis :=
  match art with
  | .zinsenUndLaufzeitabhaengig => .ja
  | .unklarOhneAufschluesselungDurchKreditgeber => .ja
  | .laufzeitunabhaengigNachgewiesen leistungVollstaendigErbracht =>
    if strengeresNationalesRechtAlleKosten then
      .ja
    else
      match leistungVollstaendigErbracht with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-- Art. 25 Abs. 1, Abs. 2 und Abs. 5 i. V. m. **EuGH C-536/22 (*VR Bank Ravensburg-Weingarten*,
    14. 3. 2024, Tenor Nr. 1)**: Besteht ein Recht des Verbrauchers auf vollständige oder teilweise
    vorzeitige Erfüllung?
    * Gilt ausdrücklich auch nach vorheriger Kündigung des Vertrags durch den Verbraucher
      (*VR Bank Ravensburg-Weingarten*, Tenor Nr. 1: `nachKuendigungDurchVerbraucher` schließt
      Art. 25 niemals aus!).
    * Bei Festzinsperiode kann der Mitgliedstaat ein berechtigtes Interesse verlangen (Abs. 5). -/
def rechtAufVorzeitigeRueckzahlungArt25
    (festerSollzinssatz : Bool)
    (msVerlangtBerechtigtesInteresseBeiFestzins : Bool)
    (berechtigtesInteresseVorhanden : Option Bool)
    (sonstigeZulaessigeMsBedingungArt25Abs2Erfuellt : Option Bool) : Ergebnis :=
  let interesseOk : Ergebnis :=
    if festerSollzinssatz && msVerlangtBerechtigtesInteresseBeiFestzins then
      vonOption berechtigtesInteresseVorhanden
    else
      .ja
  ergebnisUnd interesseOk (vonOption sonstigeZulaessigeMsBedingungArt25Abs2Erfuellt)

/-- Sachverhalt zur Prüfung einer vom Kreditgeber verlangten Vorfälligkeitsentschädigung nach
    Art. 25 Abs. 3 i. V. m. **EuGH C-536/22 (*VR Bank Ravensburg-Weingarten*, Tenor Nr. 2–3)**. -/
structure VorfaelligkeitsEntschaedigungArt25Abs3 where
  /-- Hat der Mitgliedstaat überhaupt eine Entschädigung nach Art. 25 Abs. 3 vorgesehen? -/
  msEntschaedigungVorgesehen : Bool
  /-- Stellt die Forderung eine Vertragsstrafe gegen den Verbraucher dar (strikt verboten!)? -/
  istVertragsstrafe : Bool
  /-- Geforderte Entschädigung in Eurocent. -/
  geforderteCent : Cent
  /-- Tatsächlicher finanzieller Verlust des Kreditgebers in Eurocent (nach EuGH C-536/22
      einschließlich des unmittelbar entstandenen entgangenen Gewinns / Zinsmargenschadens). -/
  finanziellerVerlustCent : Cent
  /-- Optionale nationale Höchstbetragsgrenze nach Art. 25 Abs. 3 Satz 3 in Eurocent. -/
  msHoechstbetragCent : Option Cent
  /-- Optionaler nationaler zulässiger Zeitrahmen nach Art. 25 Abs. 3 Satz 3 eingehalten? -/
  innerhalbZulaessigerMsZeitspanne : Bool
  /-- Ist die Entschädigung (bzw. Berechnungsmethode) gerechtfertigt, angemessen und objektiv? -/
  gerechtfertigtAngemessenUndObjektiv : Option Bool
deriving DecidableEq, Repr

/-- Art. 25 Abs. 3 i. V. m. EuGH C-536/22: Ist die vom Kreditgeber geforderte Entschädigung bei
    vorzeitiger Rückzahlung unionsrechtlich zulässig?
    * `0` Cent sind stets zulässig (`.ja`).
    * Ohne mitgliedstaatliche Gestattung, bei Vertragsstrafe, außerhalb nationaler Zeitspanne,
      über nationalem Höchstbetrag oder bei Überschreitung des tatsächlichen finanziellen Verlusts
      (`geforderteCent > finanziellerVerlustCent`): zwingend `.nein`! -/
def entschaedigungZulaessigArt25Abs3 (e : VorfaelligkeitsEntschaedigungArt25Abs3) : Ergebnis :=
  if e.geforderteCent == 0 then
    .ja
  else if !e.msEntschaedigungVorgesehen || e.istVertragsstrafe ||
          !e.innerhalbZulaessigerMsZeitspanne then
    .nein
  else if e.geforderteCent > e.finanziellerVerlustCent then
    .nein
  else
    let unterMsCap : Bool :=
      match e.msHoechstbetragCent with
      | none => true
      | some cap => e.geforderteCent ≤ cap
    if !unterMsCap then
      .nein
    else
      vonOption e.gerechtfertigtAngemessenUndObjektiv

/-! ## 4. Vertragsänderungen, Zahlungsrückstände, Stundung, Zwangsvollstreckung und Abtretung (Art. 27a, 28, 28a) -/

/-- Art. 27a (eingefügt durch RL (EU) 2021/2167, anwendbar ab 30. 12. 2023): Pflichtinformationen
    vor einer Änderung der Kreditvertragsbedingungen. -/
structure VertragsaenderungInfoArt27a where
  klareBeschreibungUndEinverstaendnisHinweis : Bool
  zeitlicherRahmenUmsetzung : Bool
  beschwerdemoeglichkeiten : Bool
  beschwerdefrist : Bool
  bezeichnungUndAnschriftZustaendigeBehoerde : Bool
deriving DecidableEq, Repr

def vertragsaenderungInfoVollstaendigArt27a (i : VertragsaenderungInfoArt27a) : Bool :=
  i.klareBeschreibungUndEinverstaendnisHinweis &&
  i.zeitlicherRahmenUmsetzung &&
  i.beschwerdemoeglichkeiten &&
  i.beschwerdefrist &&
  i.bezeichnungUndAnschriftZustaendigeBehoerde

/-- Art. 28 Abs. 1 & 1a (i. d. F. RL (EU) 2021/2167): Prüft die Einhaltung der Pflicht zu
    Nachsicht- und Stundungsstrategien vor Einleitung eines Zwangsvollstreckungsverfahrens. -/
def nachsichtVorZwangsvollstreckungKonformArt28Abs1
    (hatAngemesseneStrategienUndVerfahren : Option Bool)
    (bemuehenUmNachsichtVorVollstreckung : Option Bool)
    (umstaendeDesVerbrauchersBeruecksichtigt : Option Bool) : Ergebnis :=
  ergebnisUnd (vonOption hatAngemesseneStrategienUndVerfahren)
    (ergebnisUnd (vonOption bemuehenUmNachsichtVorVollstreckung)
      (vonOption umstaendeDesVerbrauchersBeruecksichtigt))

/-- Art. 28 Abs. 2–3: Sachverhalt zur getrennten Prüfung von Grund- und Zusatzgebühren bei
    Zahlungsausfall.
    * **Art. 28 Abs. 2 (fakultative Option):** Mitgliedstaaten *können* festlegen, dass
      Grundgebühren im Zusammenhang mit dem Zahlungsausfall (`grundgebuehrCent`) die tatsächlich
      entstandenen Ausfallkosten (`entstandeneAusfallkostenCent`) nicht überschreiten dürfen.
      Bei inaktiver Option erzwingt das Unionsrecht diese Kostenobergrenze nicht!
    * **Art. 28 Abs. 3 (getrennte Option mit zwingender Deckelung):** Mitgliedstaaten *können*
      zusätzliche Gebühren bei Zahlungsausfall (`zusatzgebuehrCent`) gestatten, **müssen** dann
      aber eine gesetzliche Deckelung (`nationaleDeckelungZusatzCent`) vorsehen. -/
structure AusfallgebuehrenAnfrageArt28 where
  /-- Geforderte Grundgebühr im Zusammenhang mit dem Zahlungsausfall (Art. 28 Abs. 2) in Cent. -/
  grundgebuehrCent : Cent
  /-- Geforderte zusätzliche Gebühr bei Zahlungsausfall (Art. 28 Abs. 3) in Cent. -/
  zusatzgebuehrCent : Cent
  /-- Tatsächlich aufgrund des Zahlungsausfalls entstandene Kosten des Kreditgebers in Cent. -/
  entstandeneAusfallkostenCent : Cent
  /-- Hat der Mitgliedstaat von der Option des Art. 28 Abs. 2 Gebrauch gemacht (Begrenzung der
      Grundgebühren auf die tatsächlichen Ausfallkosten)? -/
  msBegrenztGrundgebuehrAufAusfallkostenAbs2 : Bool
  /-- Gestattet der Mitgliedstaat zusätzliche Ausfallgebühren nach Art. 28 Abs. 3? -/
  msGestattetZusatzgebuehrenAbs3 : Bool
  /-- Gesetzliche Deckelung der zusätzlichen Gebühren nach Art. 28 Abs. 3 Satz 2 in Cent
      (`none` bedeutet fehlende gesetzliche Deckelung trotz Gestattung!). -/
  nationaleDeckelungZusatzCent : Option Cent
deriving DecidableEq, Repr

/-- Art. 28 Abs. 2 (Grundgebühr isoliert): Prüft ausschließlich die optionale Begrenzung der
    Grundgebühr auf die tatsächlich entstandenen Ausfallkosten. Bei inaktiver Option nach Abs. 2
    wird keine Obergrenze auf die tatsächlichen Kosten erzwungen (`.offen` nach nationalem Recht,
    niemals `.nein`!). -/
def ausfallGrundgebuehrZulaessigArt28Abs2 (a : AusfallgebuehrenAnfrageArt28) : Ergebnis :=
  if a.grundgebuehrCent == 0 then
    .ja
  else if a.msBegrenztGrundgebuehrAufAusfallkostenAbs2 then
    vonBool (a.grundgebuehrCent ≤ a.entstandeneAusfallkostenCent)
  else
    -- Option nach Art. 28 Abs. 2 nicht ausgeübt → keine unionsrechtliche Kostendeckelung nach Abs. 2
    .offen

/-- Art. 28 Abs. 3 (Zusatzgebühr isoliert): Prüft ausschließlich die Gestattung und zwingende
    Deckelung zusätzlicher Ausfallgebühren, unabhängig von der Option nach Abs. 2. -/
def ausfallZusatzgebuehrZulaessigArt28Abs3 (a : AusfallgebuehrenAnfrageArt28) : Ergebnis :=
  if a.zusatzgebuehrCent == 0 then
    .ja
  else if !a.msGestattetZusatzgebuehrenAbs3 then
    .nein
  else
    match a.nationaleDeckelungZusatzCent with
    | none =>
      -- Verstoß gegen Art. 28 Abs. 3 Satz 2 (zwingende Deckelung bei Gestattung von Zusatzgebühren)
      .nein
    | some cap =>
      vonBool (a.zusatzgebuehrCent ≤ cap)

/-- Art. 28 Abs. 2–3 (Gesamtprüfung): Entkoppelt die Grundgebührenprüfung (Abs. 2) sauber von
    der Zusatzgebührenprüfung (Abs. 3) über dreiwertige Konjunktion (`ergebnisUnd`). -/
def ausfallgebuehrZulaessigArt28Abs2_3 (a : AusfallgebuehrenAnfrageArt28) : Ergebnis :=
  ergebnisUnd (ausfallGrundgebuehrZulaessigArt28Abs2 a)
    (ausfallZusatzgebuehrZulaessigArt28Abs3 a)

/-- Art. 28 Abs. 5: Pflichten im Zwangsvollstreckungsverfahren zur Vermeidung unverhältnismäßiger
    Restschulden (Bestpreisgebot bei Preisabhängigkeit + Erleichterung der Restschuldrückzahlung). -/
def zwangsvollstreckungSchutzKonformArt28Abs5
    (preisBeeinflusstGeschuldetenBetrag : Bool)
    (verfahrenFuerBestmoeglichenPreisVorhanden : Bool)
    (offeneRestschuldNachVollstreckung : Bool)
    (massnahmenZurRueckzahlungserleichterungVorhanden : Bool) : Bool :=
  (!preisBeeinflusstGeschuldetenBetrag || verfahrenFuerBestmoeglichenPreisVorhanden) &&
  (!offeneRestschuldNachVollstreckung || massnahmenZurRueckzahlungserleichterungVorhanden)

/-- Art. 28a Abs. 1–2 (eingefügt durch RL (EU) 2021/2167): Rechtsfolgen der Übertragung von
    Gläubigeransprüchen oder des Kreditvertrags auf einen Dritten (Zessionar). -/
def einwendungGegenZessionarZulaessigArt28aAbs1
    (einwendungStandGegenUrspruenglichenKreditgeberZu : Bool)
    (handeltSichUmAufrechnung : Bool)
    (aufrechnungImMitgliedstaatZulaessig : Bool) : Bool :=
  einwendungStandGegenUrspruenglichenKreditgeberZu &&
    (!handeltSichUmAufrechnung || aufrechnungImMitgliedstaatZulaessig)

/-- Art. 28a Abs. 2: Besteht eine Pflicht zur Unterrichtung des Verbrauchers über die Übertragung?
    Entfällt nur, wenn der ursprüngliche Kreditgeber mit Einverständnis des Zessionars weiterhin
    als Kreditgeber/Servicer gegenüber dem Verbraucher auftritt. -/
def abtretungUnterrichtungPflichtArt28aAbs2
    (urspruenglicherKreditgeberTrittWeiterMitEinverstaendnisAuf : Bool) : Bool :=
  !urspruenglicherKreditgeberTrittWeiterMitEinverstaendnisAuf

/-! ## Beweise, beidseitige Schwellen- und Grenzsätze (Kapitel 6–10) -/

/-- Art. 18 & Art. 20:
    * Negatives KWP-Ergebnis begründet striktes Gewährungsverbot (`.nein`); primäre Abstützung
      auf Immobilienwert ist unzulässig außer bei Bau/Renovierung (Art. 18 Abs. 3).
    * Trennung von unionsrechtlicher Sperre und nationaler Ermächtigung (Art. 18 Abs. 4 vs.
      Art. 20 Abs. 3 UAbs. 2–3):
      - Ohne Nachweis wissentlicher Vorenthaltung/Fälschung greift das unionsrechtliche Verbot
        selbst bei nationaler Ermächtigung (`.nein`).
      - Bei nachgewiesener wissentlicher Vorenthaltung/Fälschung entfällt zwar die unionsrechtliche
        Sperre, doch ohne nationale Ermächtigung (`some false` → `.nein`, `none` → `.offen`)
        entsteht kein automatisches Kündigungsrecht; erst bei `some true` ergibt sich `.ja`.
      - Unterschiedliche Rechtsfolgen: Art. 18 Abs. 4 verbietet auch nachteilige Vertragsänderungen,
        während Art. 20 Abs. 3 UAbs. 2 gezielt die Beendigung/Kündigung erfasst. -/
theorem art18_und_art20_kwp_und_kuendigungsverbot (grund : NachtraeglicheKwpBegruendung) :
    -- Gewährungsverbot bei negativem KWP-Ergebnis:
    kreditGewaehrungZulaessigArt18 ⟨true, false, false, some false⟩ = .nein ∧
    kreditGewaehrungZulaessigArt18 ⟨true, false, false, some true⟩ = .ja ∧
    kreditGewaehrungZulaessigArt18 ⟨true, false, false, none⟩ = .offen ∧
    -- Art. 18 Abs. 3: Immobilienwert-Abstützung verboten außer Bau/Renovierung:
    kreditGewaehrungZulaessigArt18 ⟨true, true, false, some true⟩ = .nein ∧
    kreditGewaehrungZulaessigArt18 ⟨true, true, true, some true⟩ = .ja ∧
    -- Art. 18 Abs. 4 & Art. 20 Abs. 3: Kündigung ohne Fälschungsnachweis selbst bei MS-Regel verboten:
    nachtraeglicheKuendigungOderNachteiligeAenderungZulaessigArt18Abs4
      grund .kuendigungOderWiderruf (some false) (some true) = .nein ∧
    -- Täuschungsnachweis allein begründet OHNE mitgliedstaatliche Ermächtigung kein Kündigungsrecht!
    unionsrechtlichesVerbotArt18Abs4Art20Abs3 grund .kuendigungOderWiderruf (some true) = .nein ∧
    nachtraeglicheKuendigungOderNachteiligeAenderungZulaessigArt18Abs4
      grund .kuendigungOderWiderruf (some true) (some false) = .nein ∧
    nachtraeglicheKuendigungOderNachteiligeAenderungZulaessigArt18Abs4
      grund .kuendigungOderWiderruf (some true) none = .offen ∧
    nachtraeglicheKuendigungOderNachteiligeAenderungZulaessigArt18Abs4
      grund .kuendigungOderWiderruf (some true) (some true) = .ja ∧
    nachtraeglicheKuendigungOderNachteiligeAenderungZulaessigArt18Abs4
      grund .kuendigungOderWiderruf none (some true) = .offen ∧
    -- Unterschiedliche Rechtsfolgen Art. 18 Abs. 4 vs. Art. 20 Abs. 3 bei nachteiliger Änderung:
    unionsrechtlichesVerbotArt18Abs4Art20Abs3
      .kwpNichtOrdnungsgemaessDurchgefuehrt .nachteiligeVertragsaenderung (some false) = .ja ∧
    unionsrechtlichesVerbotArt18Abs4Art20Abs3
      .verbraucherAngabenUnvollstaendig .nachteiligeVertragsaenderung (some false) = .nein ∧
    -- Art. 18 Abs. 6: Erneute KWP nur wenn nicht bereits ursprünglich enthalten:
    erneuteKwpErforderlichArt18Abs6 (some true) false = .ja ∧
    erneuteKwpErforderlichArt18Abs6 (some true) true = .nein := by
  cases grund <;> decide

/-- Art. 23 Abs. 4 & Abs. 6: Beidseitige Kante der **20-Prozent-Schwelle** bei
    Fremdwährungskrediten (exakt centgenau ohne Gleitkommazahlen und in Basispunkten):
    * Bei exakt `20,00 %` Abweichung (`100 000,00 EUR` → `120 000,00 EUR` bzw. `2000` Bp) greift
      die laufende Warnpflicht des Art. 23 Abs. 4 **nicht** (`false`).
    * Bereits bei `1 Cent` darüber (`120 000,01 EUR` = `12 000 001` Cent auf `10 000 000` Cent)
      bzw. `2001` Bp (`20,01 %`) greift die Warnpflicht zwingend (`true`)!
    * Umgekehrt entfällt das 20-Prozent-Beispiel im ESIS-Merkblatt (Art. 23 Abs. 6 Satz 2) erst
      bei einer vertraglichen Begrenzung auf streng **weniger als 20 %** (`1999` Bp → `false`,
      exakt `2000` Bp → `true`!). -/
theorem art23_fremdwaehrung_20_prozent_beidseitige_kanten :
    -- Exakt 20,00 % (100 000,00 EUR → 120 000,00 EUR): keine Warnpflicht nach Abs. 4:
    fremdwaehrungWarnpflichtArt23Abs4 true 10000000 12000000 100000 120000 = false ∧
    -- 1 Cent über 20 % (120 000,01 EUR beim Gesamtbetrag): Warnpflicht ausgelöst!
    fremdwaehrungWarnpflichtArt23Abs4 true 10000000 12000001 100000 120000 = true ∧
    -- 1 Cent über 20 % allein bei der Rate (1 200,01 EUR auf 1 000,00 EUR): Warnpflicht ausgelöst!
    fremdwaehrungWarnpflichtArt23Abs4 true 10000000 11000000 100000 120001 = true ∧
    -- Basispunkte-Kante 2000 Bp vs. 2001 Bp (Abs. 4):
    fremdwaehrungWarnpflichtBpArt23Abs4 true 2000 = false ∧
    fremdwaehrungWarnpflichtBpArt23Abs4 true 2001 = true ∧
    -- ESIS-Beispiel-Kante 1999 Bp vs. 2000 Bp (Abs. 6 Satz 2):
    esis20ProzentBeispielPflichtArt23Abs6 true (some 1999) = false ∧
    esis20ProzentBeispielPflichtArt23Abs6 true (some 2000) = true ∧
    esis20ProzentBeispielPflichtArt23Abs6 true none = true ∧
    -- Kein Fremdwährungskredit → keine Warnpflicht:
    fremdwaehrungWarnpflichtBpArt23Abs4 false 5000 = false := by
  decide

/-- Art. 25 Abs. 1–5 i. V. m. EuGH C-555/21 (*UniCredit Bank Austria*, Rn. 30, 34–35), C-76/22
    (*Santander Bank Polska*, Rn. 37–40) und C-536/22 (*VR Bank Ravensburg-Weingarten*):
    * Laufzeitabhängige Kosten und nicht aufgeschlüsselte Provisionen (*Santander* C-76/22) sind
      stets zu ermäßigen (`.ja`).
    * Nachweislich laufzeitunabhängige Kosten sind unter dem MCD-Mindeststandard (*UniCredit Bank
      Austria* C-555/21) nur dann ausgenommen (`.nein`), wenn die vergütete Leistung bei
      vorzeitiger Rückzahlung bereits vollständig erbracht war (`some true`); für eine noch
      ausstehende Leistung (`some false`) sind sie einzubeziehen (`.ja`), bei unklarem
      Leistungsstand (`none`) ehrlich `.offen`; bei strengerem nationalem Recht (Art. 2 Abs. 1)
      stets `.ja`.
    * Entschädigung (Art. 25 Abs. 3): beidseitige Cent-Kante am tatsächlichen finanziellen Verlust
      (`500 000` Cent = `5 000,00 EUR` zulässig vs. `500 001` Cent unzulässig!), Vertragsstrafe
      stets unzulässig. -/
theorem art25_vorzeitige_rueckzahlung_eugh_und_verlustkante :
    -- Kostenermäßigung (C-555/21 UniCredit Bank Austria & C-76/22 Santander Bank Polska):
    kostenInErmaessigungArt25Abs1 .zinsenUndLaufzeitabhaengig false = .ja ∧
    kostenInErmaessigungArt25Abs1 (.laufzeitunabhaengigNachgewiesen (some true)) false = .nein ∧
    kostenInErmaessigungArt25Abs1 (.laufzeitunabhaengigNachgewiesen (some false)) false = .ja ∧
    kostenInErmaessigungArt25Abs1 (.laufzeitunabhaengigNachgewiesen none) false = .offen ∧
    kostenInErmaessigungArt25Abs1 (.laufzeitunabhaengigNachgewiesen (some true)) true = .ja ∧
    kostenInErmaessigungArt25Abs1 .unklarOhneAufschluesselungDurchKreditgeber false = .ja ∧
    -- Entschädigung Art. 25 Abs. 3 (C-536/22 VR Bank Ravensburg-Weingarten):
    -- Beidseitige Verlustkante `500000` vs. `500001` Cent:
    entschaedigungZulaessigArt25Abs3 ⟨true, false, 500000, 500000, none, true, some true⟩ = .ja ∧
    entschaedigungZulaessigArt25Abs3 ⟨true, false, 500001, 500000, none, true, some true⟩ = .nein ∧
    -- Vertragsstrafe trotz geringen Betrags stets verboten:
    entschaedigungZulaessigArt25Abs3 ⟨true, true, 1000, 500000, none, true, some true⟩ = .nein ∧
    -- Ohne nationale Gestattung keine Entschädigung:
    entschaedigungZulaessigArt25Abs3 ⟨false, false, 1000, 500000, none, true, some true⟩ = .nein ∧
    -- Ungeklärte Angemessenheit ehrlich `.offen`:
    entschaedigungZulaessigArt25Abs3 ⟨true, false, 200000, 500000, none, true, none⟩ = .offen ∧
    -- Art. 25 Abs. 5: Berechtigtes Interesse bei Festzins:
    rechtAufVorzeitigeRueckzahlungArt25 true true (some false) (some true) = .nein ∧
    rechtAufVorzeitigeRueckzahlungArt25 true true (some true) (some true) = .ja ∧
    rechtAufVorzeitigeRueckzahlungArt25 false true (some false) (some true) = .ja := by
  decide

/-- Universeller Satz (Art. 25 Abs. 3): Jede als Vertragsstrafe ausgestaltete Forderung `> 0`
    Cent ist unabhängig von Verlusthöhe und nationalem Recht unionsrechtlich unzulässig. -/
theorem art25Abs3_vertragsstrafe_stets_verboten (e : VorfaelligkeitsEntschaedigungArt25Abs3)
    (hPos : e.geforderteCent ≠ 0) (hStrafe : e.istVertragsstrafe = true) :
    entschaedigungZulaessigArt25Abs3 e = .nein := by
  unfold entschaedigungZulaessigArt25Abs3
  have hZero : (e.geforderteCent == 0) = false := beq_false_of_ne hPos
  simp [hZero, hStrafe]

/-- Art. 27a, Art. 28 & Art. 28a (RL (EU) 2021/2167):
    * Getrennte Prüfung von Grundgebühr (Art. 28 Abs. 2: Kante `5 000` vs. `5 001` Cent bei
      aktiver Option) und Zusatzgebühr (Art. 28 Abs. 3: fehlende Deckelung `none` → `.nein`;
      Deckelung `2 000` Cent: Kante `2 000` vs. `2 001` Cent).
    * Bei **inaktiver** Option nach Art. 28 Abs. 2 erzwingt eine `80 EUR`-Grundgebühr bei
      `50 EUR` tatsächlichen Kosten und `20 EUR`-Zusatzgebühren-Deckelung **kein** `.nein`,
      sondern bleibt für die Grundgebühr `.offen` und für eine Zusatzgebühr `≤ 20 EUR` `.ja`!
    * Einwendungserhalt und Abtretungsmitteilung nach Art. 28a. -/
theorem art27a_art28_art28a_stundung_ausfallkosten_und_zession :
    -- Art. 27a: Nur vollständige 5-Punkte-Vorabinformation konform:
    vertragsaenderungInfoVollstaendigArt27a ⟨true, true, true, true, true⟩ = true ∧
    vertragsaenderungInfoVollstaendigArt27a ⟨true, true, true, true, false⟩ = false ∧
    -- Art. 28 Abs. 1: Nachsicht vor Vollstreckung:
    nachsichtVorZwangsvollstreckungKonformArt28Abs1 (some true) (some true) (some true) = .ja ∧
    nachsichtVorZwangsvollstreckungKonformArt28Abs1 (some true) (some false) (some true) = .nein ∧
    nachsichtVorZwangsvollstreckungKonformArt28Abs1 (some true) none (some true) = .offen ∧
    -- Art. 28 Abs. 2 (aktive Option): Grundgebühr-Kante `5000` vs. `5001` Cent:
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨5000, 0, 5000, true, false, none⟩ = .ja ∧
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨5001, 0, 5000, true, false, none⟩ = .nein ∧
    -- Art. 28 Abs. 2 + Abs. 3 (beide aktiv): Deckelung `2000` Cent → Zusatzgebühr `2000` vs. `2001`:
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨5000, 1000, 5000, true, true, none⟩ = .nein ∧
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨5000, 2000, 5000, true, true, some 2000⟩ = .ja ∧
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨5000, 2001, 5000, true, true, some 2000⟩ = .nein ∧
    -- Art. 28 Abs. 2 INAKTIV + Abs. 3 aktiv (`80 EUR` Grundgebühr, `50 EUR` Kosten, `20 EUR` Cap):
    -- Abs. 2 erzwingt keine Kostenobergrenze (`.offen` statt `.nein`!), Abs. 3 prüft nur Zusatzgebühr!
    ausfallGrundgebuehrZulaessigArt28Abs2 ⟨8000, 0, 5000, false, true, some 2000⟩ = .offen ∧
    ausfallZusatzgebuehrZulaessigArt28Abs3 ⟨8000, 2000, 5000, false, true, some 2000⟩ = .ja ∧
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨8000, 0, 5000, false, true, some 2000⟩ = .offen ∧
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨8000, 2000, 5000, false, true, some 2000⟩ = .offen ∧
    ausfallgebuehrZulaessigArt28Abs2_3 ⟨8000, 2001, 5000, false, true, some 2000⟩ = .nein ∧
    -- Art. 28 Abs. 5: Bestpreis- und Restschulderleichterung:
    zwangsvollstreckungSchutzKonformArt28Abs5 true true true true = true ∧
    zwangsvollstreckungSchutzKonformArt28Abs5 true false true true = false ∧
    zwangsvollstreckungSchutzKonformArt28Abs5 true true true false = false ∧
    -- Art. 28a Abs. 1–2: Einwendungserhalt und Abtretungsmitteilung:
    einwendungGegenZessionarZulaessigArt28aAbs1 true false false = true ∧
    einwendungGegenZessionarZulaessigArt28aAbs1 true true false = false ∧
    einwendungGegenZessionarZulaessigArt28aAbs1 true true true = true ∧
    abtretungUnterrichtungPflichtArt28aAbs2 false = true ∧
    abtretungUnterrichtungPflichtArt28aAbs2 true = false := by
  decide

end EuLawLean.Wohnimmobilienkredit
