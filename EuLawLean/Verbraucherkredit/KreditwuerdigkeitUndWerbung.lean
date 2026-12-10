import EuLawLean.Verbraucherkredit.GeltungUndAusnahmen

/-!
# Verbraucherkreditrichtlinie (CCD2): Werbung, Kopplung, Zustimmung, Kreditwürdigkeitsprüfung und Datenbanken (Art. 7–8, 13–15, 17–19 RL (EU) 2023/2225)

Rechtsakt: Richtlinie (EU) 2023/2225 des Europäischen Parlaments und des Rates vom 18. Oktober 2023
über Verbraucherkreditverträge und zur Aufhebung der Richtlinie 2008/48/EG, konsolidierte Fassung
vom 30. 10. 2023 einschließlich Berichtigung ABl. L 90798 vom 22. 9. 2026 (`02023L2225-20231030`;
Erwägungsgründe aus Erstfassung `32023L2225`).

Systematische Einordnung wichtiger Normanker in `02023L2225-20231030`:
* Der zwingende Standardwarnhinweis „Achtung! Kreditaufnahme kostet Geld“ steht in **Art. 8 Abs. 1**
  (während Art. 8 Abs. 2 die Pflicht zu Standardinformationen bei Angabe von Zinssätzen oder
  Kostenkennzahlen regelt).
* Das 15-Jahres-Verbot der Verwendung von Daten über die Diagnose onkologischer Erkrankungen
  („Recht auf Vergessenwerden“) für kreditbezogene Versicherungen steht in **Art. 14 Abs. 4**
  (Kapitel III, Kopplungs- und Bündelungsgeschäfte), nicht in Art. 19 Abs. 4 (der den
  Mindestinhalt von Kreditdatenbanken regelt). Für die Kreditwürdigkeitsprüfung selbst und für
  Datenbanken verbieten **Art. 18 Abs. 3 Satz 3** und **Art. 19 Abs. 5** hingegen jegliche
  besonderen Datenkategorien nach Art. 9 Abs. 1 DSGVO (also sämtliche Gesundheitsdaten ohne
  Wartefrist bereits ab Jahr 0) sowie Daten aus sozialen Netzwerken.

Modelliert:
* **Art. 7 und Art. 8 Abs. 1–2, 7–8**: Gebot redlicher, eindeutiger, nicht irreführender
  Kreditwerbung; zwingender Standardwarnhinweis „Achtung! Kreditaufnahme kostet Geld“ (oder
  gleichwertig, Art. 8 Abs. 1); Standardinformationspflicht bei Zins- oder Kostenangaben (Art. 8
  Abs. 2); zwingend verbotene Werbeaussagen (Art. 8 Abs. 7 Buchst. a–c: Verbesserung der
  finanziellen Situation, Irrelevanz laufender Kredite, Erhöhung von Finanzmitteln / Sparersatz /
  Lebensstandard) sowie fakultative mitgliedstaatliche Verbote (Art. 8 Abs. 8 Buchst. a–c: leicht
  oder schnell erhältlich, Preisnachlass abhängig von Kreditaufnahme, Schonfristen von mehr als
  3 Monaten).
* **Art. 13**: Informationspflicht bei personalisierten Angeboten auf Grundlage automatisierter
  Datenverarbeitung.
* **Art. 14 Abs. 1–5**: Grundsätzliches Verbot von Kopplungsgeschäften bei Zulässigkeit von
  Bündelungsgeschäften (Abs. 1); mitgliedstaatliche Ausnahmen für zweckgebundene Zahlungs- oder
  Sparkonten (Abs. 2 Buchst. a–d) und verhältnismäßige kreditbezogene Versicherungspolicen unter
  Pflicht zur bedingungsneutralen Akzeptanz gleichwertiger Drittanbieter (Abs. 3) samt
  3-Tage-Vergleichsfrist ohne Angebotsänderung (Abs. 5, abdingbar auf ausdrücklichen Wunsch des
  Verbrauchers); **„Recht auf Vergessenwerden“ bei onkologischen Erkrankungen** (Abs. 4: Verbot
  der Datenverwendung für kreditbezogene Versicherungen nach höchstens **15 Jahren** ab Beendigung
  der medizinischen Behandlung, mit mitgliedstaatlicher Festlegungsspanne `≤ 15` Jahre).
* **Art. 15 Abs. 1–2 und Art. 17**: Verbot angenommener Zustimmung durch voreingestellte Optionen
  einschließlich bereits angekreuzter Kästchen (Art. 15 Abs. 1), Erfordernis einer freiwilligen,
  für den konkreten Fall, in informierter Weise und unmissverständlich abgegebenen bestätigenden
  Handlung (Art. 15 Abs. 2) sowie Verbot nicht angeforderter Kredite (Art. 17).
* **Art. 18 Abs. 1, 3, 5–11 und Art. 19 Abs. 1–2, 4–7**:
  - Eingehende Kreditwürdigkeitsprüfung vor Vertragsschluss (Abs. 1) und vor deutlicher Erhöhung
    des Gesamtkreditbetrags (Abs. 10), gemeinsame Rückzahlungsfähigkeit bei Mitantragstellern
    (Abs. 5), absolutes Verbot von Daten nach Art. 9 Abs. 1 DSGVO und aus sozialen Netzwerken
    (Art. 18 Abs. 3 Satz 3 und 5, Art. 19 Abs. 5) sowie Verbot der ausschließlichen Stützung auf
    die Kredithistorie (Art. 18 Abs. 11 Satz 2).
  - **Kreditverweigerungsgrundsatz (Art. 18 Abs. 6)**: Kreditgewährung nur bei positiver Prognose
    wahrscheinlicher Erfüllung; bei negativer Prüfung zwingendes Gewährungsverbot.
  - **Bestandsschutz trotz mangelhafter Prüfung (Art. 18 Abs. 7)**: Kein nachträglicher Widerruf
    und keine nachteilige Änderung durch den Kreditgeber wegen eigener Prüfungsfehler, außer bei
    nachgewiesenem wissentlichem Vorenthalten oder Fälschen von Angaben durch den Verbraucher.
  - **Automatisierte Kreditwürdigkeitsprüfung (Art. 18 Abs. 8–9)** mit **Brücke zu DSGVO Art. 22
    und AI Act Anhang III Nr. 5 Buchst. b**: Greift bereits dann, wenn die Prüfung eine
    automatisierte Verarbeitung „beinhaltet“ (also auch bei **Teilautomatisierung**, anders als
    DSGVO Art. 22 Abs. 1 „ausschließlich automatisiert“!), und gewährt Recht auf menschliches
    Eingreifen, klare und verständliche Erläuterung (einschließlich Logik, Risiken, Bedeutung und
    Auswirkungen), Darlegung des eigenen Standpunkts sowie Überprüfung durch den Kreditgeber
    (sowie nach ErwG 56 Hochrisiko-KI-Einordnung nach AI Act Anhang III Nr. 5 Buchst. b).
  - **Datenbanken (Art. 19 Abs. 1–2, 4–7)**: Diskriminierungsfreier grenzüberschreitender Zugang
    für beaufsichtigte DSGVO-konforme Kreditgeber, Mindestinhalt, Ablehnungsunterrichtung
    (Abs. 6) sowie 30-Tage-Informationspflicht nach Eintragung von Zahlungsrückständen (Abs. 7
    Buchst. a).

Nicht modelliert:
* Einzelheiten der Standardinformationen und des repräsentativen Beispiels in Art. 8 Abs. 3–6,
  allgemeine und vorvertragliche Standardformulare (Art. 9–12, Anhänge I–II) sowie
  Beratungsdienstleistungen (Art. 16).
* Unbestimmte Rechtsbegriffe („redlich“, „nicht irreführend“, „gleichwertige Garantieleistung“,
  „wahrscheinlich“, „deutliche Erhöhung“) werden über `Option Bool` ohne versteckte Standardwerte
  abgebildet und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.Verbraucherkredit

open EuLawLean

/-! ## Gesetzliche Schwellen- und Fristkonstanten -/

/-- Höchstfrist für den mitgliedstaatlich festzulegenden Zeitraum des „Rechts auf Vergessenwerden“
    bei onkologischen Erkrankungen für kreditbezogene Versicherungen nach Art. 14 Abs. 4: 15 Jahre. -/
def krebsVergessenMaxJahre : Nat := 15

/-- Mindestvergleichsfrist für Versicherungsangebote im Zusammenhang mit Kreditverträgen ohne
    Angebotsänderung nach Art. 14 Abs. 5: 3 Tage. -/
def versicherungVergleichMinTage : Nat := 3

/-- Fakultative Schonfristgrenze in der Kreditwerbung nach Art. 8 Abs. 8 Buchst. c: 3 Monate. -/
def schonfristWerbungGrenzeMonate : Nat := 3

/-- Höchstfrist für die Unterrichtung des Verbrauchers nach Eintragung von Zahlungsrückständen in
    einer Kreditdatenbank nach Art. 19 Abs. 7 Buchst. a: 30 Tage. -/
def datenbankRueckstandInfoMaxTage : Nat := 30

/-! ## Wörtliche Zitate (`02023L2225-20231030` und `32023L2225` für Erwägungsgründe) -/

def art7 : Zitat := zitat "02023L2225-20231030" "Art. 7"
  "Unbeschadet der Richtlinie 2005/29/EG schreiben die Mitgliedstaaten vor, dass jegliche \
  Kreditverträge betreffende Kommunikation für Werbe- und Marketingzwecke den Kriterien der \
  Redlichkeit und Eindeutigkeit genügt und nicht irreführend ist. Formulierungen in der \
  Kommunikation für Werbe- und Marketingzwecke, die beim Verbraucher falsche Erwartungen in Bezug \
  auf die Zugänglichkeit oder die Kosten eines Kredits oder den vom Verbraucher zu zahlenden \
  Gesamtbetrag wecken können, sind verboten."

def art8_1 : Zitat := zitat "02023L2225-20231030" "Art. 8 Abs. 1"
  "Die Mitgliedstaaten schreiben vor, dass Werbung für Kreditverträge einen klaren und \
  auffallenden Warnhinweis enthalten, um Verbraucher darauf aufmerksam zu machen, dass \
  Kreditaufnahme Geld kostet, wobei die Formulierung „Achtung! Kreditaufnahme kostet Geld“ oder \
  eine gleichwertige Formulierung verwendet wird."

def art8_2 : Zitat := zitat "02023L2225-20231030" "Art. 8 Abs. 2"
  "Die Mitgliedstaaten schreiben vor, dass Werbung für Kreditverträge, in der ein Zinssatz oder \
  sonstige auf die Kosten eines Kredits für den Verbraucher bezogene Zahlen genannt werden, die in \
  diesem Artikel angegebenen Standardinformationen enthalten muss."

def art8_7 : Zitat := zitat "02023L2225-20231030" "Art. 8 Abs. 7"
  "Die Mitgliedstaaten verbieten Werbung für Kreditprodukte, in der a) Verbraucher zur \
  Kreditaufnahme ermutigt werden, indem suggeriert wird, ein Kredit würde ihre finanzielle \
  Situation verbessern; b) angegeben wird, dass laufende Kreditverträge oder in Datenbanken \
  eingetragene Kredite geringen oder keinen Einfluss auf die Bewertung eines Kreditantrags hätten; \
  c) fälschlicherweise suggeriert wird, dass ein Kredit die Finanzmittel erhöhen, einen Ersatz für \
  Ersparnisse darstellen oder den Lebensstandard eines Verbrauchers anheben würde."

def art8_8 : Zitat := zitat "02023L2225-20231030" "Art. 8 Abs. 8"
  "Die Mitgliedstaaten können unter anderem Werbung für Kreditprodukte verbieten, in der a) \
  hervorgehoben wird, dass Kredite leicht oder schnell erhältlich sind; b) angegeben wird, dass ein \
  Preisnachlass von einer Kreditaufnahme abhängig ist; c) „Schonfristen“ für die Rückzahlung von \
  Kreditraten von mehr als drei Monaten angeboten werden."

def art13 : Zitat := zitat "02023L2225-20231030" "Art. 13"
  "Unbeschadet der Verordnung (EU) 2016/679 schreiben die Mitgliedstaaten vor, dass Kreditgeber \
  und Kreditvermittler die Verbraucher klar und verständlich informieren, wenn sie ihnen ein \
  Angebot unterbreiten, das auf der Grundlage einer automatisierten Verarbeitung personenbezogener \
  Daten personalisiert wurde."

def art14_1 : Zitat := zitat "02023L2225-20231030" "Art. 14 Abs. 1"
  "Die Mitgliedstaaten erlauben Bündelungsgeschäfte, untersagen jedoch Kopplungsgeschäfte."

def art14_2 : Zitat := zitat "02023L2225-20231030" "Art. 14 Abs. 2"
  "Abweichend von Absatz 1 und unbeschadet der Anwendung des Wettbewerbsrechts können die \
  Mitgliedstaaten Kreditgebern erlauben, vom Verbraucher die Eröffnung oder Führung eines \
  Zahlungs- oder Sparkontos zu verlangen, wenn der einzige Zweck eines solchen Kontos einer der \
  folgenden Zwecke ist: a) Ansammlung von Kapital für die Rückzahlung des Kredits; b) Bedienung \
  des Kredits; c) Zusammenlegung von Mitteln, um den Kredit zu erhalten; d) Leistung einer \
  zusätzlichen Sicherheit für den Kreditgeber für den Fall eines Zahlungsausfalls."

def art14_3 : Zitat := zitat "02023L2225-20231030" "Art. 14 Abs. 3"
  "Die Mitgliedstaaten können es den Kreditgebern erlauben, vom Verbraucher unter Berücksichtigung \
  von Verhältnismäßigkeitserwägungen eine einschlägige Versicherungspolice im Zusammenhang mit dem \
  Kreditvertrag zu verlangen. In diesen Fällen stellen die Mitgliedstaaten sicher, dass der \
  Kreditgeber verpflichtet ist, ohne Änderung der Bedingungen des dem Verbraucher angebotenen \
  Kredits die Versicherungspolice eines anderen als seines bevorzugten Anbieters zu akzeptieren, \
  wenn diese eine gleichwertige Garantieleistung wie die vom Kreditgeber angebotene \
  Versicherungspolice bietet."

def art14_4 : Zitat := zitat "02023L2225-20231030" "Art. 14 Abs. 4"
  "Die Mitgliedstaaten schreiben vor, dass personenbezogene Daten über die Diagnose onkologischer \
  Erkrankungen der Verbraucher nach einem von den Mitgliedstaaten festzulegenden Zeitraum, der \
  15 Jahre nach Beendigung der medizinischen Behandlung der Verbraucher nicht überschreitet, nicht \
  für die Zwecke einer Versicherungspolice im Zusammenhang mit einem Kreditvertrag verwendet \
  werden."

def art14_5 : Zitat := zitat "02023L2225-20231030" "Art. 14 Abs. 5"
  "Damit Verbraucher mehr Zeit haben, um vor dem Abschluss einer Versicherungspolice nach Absatz 3 \
  Versicherungsangebote im Zusammenhang mit Kreditverträgen zu vergleichen, schreiben die \
  Mitgliedstaaten vor, dass den Verbrauchern für den Vergleich von Versicherungsangeboten im \
  Zusammenhang mit Kreditverträgen mindestens drei Tage eingeräumt werden, ohne dass diese Angebote \
  geändert werden, und dass die Verbraucher darüber informiert werden. Verbraucher können vor \
  Ablauf dieser Frist von drei Tagen eine Versicherungspolice abschließen, wenn sie dies \
  ausdrücklich wünschen."

def art15_1 : Zitat := zitat "02023L2225-20231030" "Art. 15 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass Kreditgeber und Kreditvermittler die Zustimmung des \
  Verbrauchers zum Abschluss etwaiger Kreditverträge oder zum Erwerb von Nebenleistungen, die \
  durch voreingestellte Optionen angeboten werden, nicht als gegeben ansehen. Zu voreingestellten \
  Optionen gehören auch bereits angekreuzte Kästchen."

def art15_2 : Zitat := zitat "02023L2225-20231030" "Art. 15 Abs. 2"
  "Die Zustimmung der Verbraucher zum Abschluss etwaiger Kreditverträge oder zum Erwerb von \
  Nebenleistungen, die durch Kästchen angeboten werden, muss durch eine unmissverständliche und \
  eindeutige bestätigende Handlung erteilt werden, mit der freiwillig, für den konkreten Fall, in \
  informierter Weise und unmissverständlich bekundet wird, dass der Verbraucher mit dem Inhalt und \
  dem Wesensgehalt des durch das Kästchen vermittelten Angebots einverstanden ist."

def art17 : Zitat := zitat "02023L2225-20231030" "Art. 17"
  "Die Mitgliedstaaten verbieten die Gewährung von Krediten an Verbraucher ohne vorherige \
  Anforderung und ausdrückliche Zustimmung seitens der Verbraucher."

def art18_1 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 1"
  "Die Mitgliedstaaten schreiben vor, dass der Kreditgeber vor Abschluss eines Kreditvertrags eine \
  eingehende Prüfung der Kreditwürdigkeit des Verbrauchers vornehmen muss. Diese Prüfung erfolgt \
  im Interesse des Verbrauchers, um unverantwortliche Kreditvergabepraktiken und Überschuldung zu \
  verhindern, und berücksichtigt Faktoren, die für die Prüfung der Aussichten, dass der \
  Verbraucher seinen Verpflichtungen aus dem Kreditvertrag nachkommt, relevant sind, in \
  angemessener Form."

def art18_3 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 3"
  "Diese Informationen dürfen keine besonderen Kategorien von Daten gemäß Artikel 9 Absatz 1 der \
  Verordnung (EU) 2016/679 umfassen. Die Informationen werden aus einschlägigen internen oder \
  externen Quellen, einschließlich des Verbrauchers, und erforderlichenfalls durch Abfrage einer \
  Datenbank nach Artikel 19 dieser Richtlinie eingeholt. Soziale Netzwerke gelten für die Zwecke \
  dieser Richtlinie nicht als externe Quellen."

def art18_5 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 5"
  "Wenn der Kreditantrag von mehr als einem Verbraucher gemeinsam gestellt wird, führt der \
  Kreditgeber die Kreditwürdigkeitsprüfung auf der Grundlage der gemeinsamen Rückzahlungsfähigkeit \
  der Verbraucher durch."

def art18_6 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 6"
  "Die Mitgliedstaaten stellen sicher, dass der Kreditgeber dem Verbraucher den Kredit nur \
  bereitstellt, wenn aus der Kreditwürdigkeitsprüfung hervorgeht, dass es wahrscheinlich ist, dass \
  die Verpflichtungen aus dem Kreditvertrag in der nach diesem Vertrag vorgeschriebenen Weise \
  erfüllt werden, wobei relevante Faktoren im Sinne von Absatz 1 berücksichtigt werden."

def art18_7 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 7"
  "Die Mitgliedstaaten stellen sicher, dass ein Kreditgeber, wenn er einen Kreditvertrag mit einem \
  Verbraucher schließt, den Kreditvertrag nicht nachträglich mit der Begründung widerrufen oder zum \
  Nachteil des Verbrauchers ändern kann, dass die Prüfung der Kreditwürdigkeit nicht ordnungsgemäß \
  durchgeführt wurde. Dieser Absatz findet keine Anwendung, wenn nachgewiesen ist, dass der \
  Verbraucher die dem Kreditgeber bereitzustellenden in Absatz 3 genannten Informationen wissentlich \
  vorenthalten oder gefälscht hat."

def art18_8 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 8"
  "Für den Fall, dass die Kreditwürdigkeitsprüfung eine automatisierte Verarbeitung \
  personenbezogener Daten beinhaltet, stellen die Mitgliedstaaten sicher, dass der Verbraucher das \
  Recht hat, das Eingreifen einer Person aufseiten des Kreditgebers zu verlangen und zu erwirken, \
  wozu das Recht gehört, a) von dem Kreditgeber klare und verständliche Erläuterungen zu der \
  Kreditwürdigkeitsprüfung zu verlangen und zu erhalten, einschließlich der Logik und der Risiken \
  der automatisierten Verarbeitung personenbezogener Daten sowie ihrer Bedeutung für die \
  Entscheidung und ihrer Auswirkungen auf sie; b) gegenüber dem Kreditgeber den eigenen Standpunkt \
  des Verbrauchers darzulegen und c) eine Überprüfung der Kreditwürdigkeitsprüfung und der \
  Entscheidung über die Kreditgewährung durch den Kreditgeber zu verlangen. Die Mitgliedstaaten \
  stellen sicher, dass der Verbraucher über sein Recht gemäß Unterabsatz 1 unterrichtet wird."

def art18_9 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 9"
  "Die Mitgliedstaaten stellen sicher, dass der Kreditgeber im Falle der Ablehnung des \
  Kreditantrags verpflichtet ist, den Verbraucher unverzüglich über die Ablehnung zu unterrichten \
  und ihn gegebenenfalls an leicht zugängliche Schuldnerberatungsdienste zu verweisen. Der \
  Kreditgeber ist gegebenenfalls verpflichtet, den Verbraucher über die Tatsache, dass sich die \
  Kreditwürdigkeitsprüfung auf eine automatisierte Verarbeitung von Daten stützt, über das Recht \
  des Verbrauchers auf eine Prüfung durch eine Person und über das Verfahren zur Anfechtung der \
  Entscheidung zu unterrichten."

def art18_10 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 10"
  "Für den Fall, dass die Parteien übereinkommen, den Gesamtkreditbetrag nach Abschluss des \
  Kreditvertrags zu ändern, stellen die Mitgliedstaaten sicher, dass der Kreditgeber verpflichtet \
  ist, vor einer deutlichen Erhöhung des Gesamtkreditbetrags die Kreditwürdigkeit des Verbrauchers \
  auf der Grundlage aktualisierter Informationen erneut zu prüfen."

def art18_11 : Zitat := zitat "02023L2225-20231030" "Art. 18 Abs. 11"
  "Die Mitgliedstaaten können die Kreditgeber dazu verpflichten, die Kreditwürdigkeit von \
  Verbrauchern auf der Grundlage der Abfrage einer entsprechenden Datenbank zu prüfen. Die Prüfung \
  der Kreditwürdigkeit darf sich allerdings nicht ausschließlich auf die Kredithistorie des \
  Verbrauchers stützen."

def art19_4 : Zitat := zitat "02023L2225-20231030" "Art. 19 Abs. 4"
  "Die in Absatz 1 genannten Datenbanken, die Informationen über Verbraucherkreditverträge \
  enthalten, müssen zumindest Informationen über Zahlungsrückstände von Verbrauchern bei der \
  Rückzahlung von Krediten, die Art des Kredits und die Identität des Kreditgebers enthalten."

def art19_5 : Zitat := zitat "02023L2225-20231030" "Art. 19 Abs. 5"
  "Kreditgeber und Kreditvermittler dürfen weder besondere Kategorien von Daten gemäß Artikel 9 \
  Absatz 1 der Verordnung (EU) 2016/679 noch verarbeitete personenbezogene Daten aus sozialen \
  Netzwerken, die möglicherweise in den in Absatz 1 genannten Datenbanken enthalten sind, \
  verarbeiten."

def art19_6 : Zitat := zitat "02023L2225-20231030" "Art. 19 Abs. 6"
  "Für den Fall, dass ein Kreditantrag aufgrund der Abfrage einer in Absatz 1 genannten Datenbank \
  abgelehnt wird, schreiben die Mitgliedstaaten vor, dass der Kreditgeber den Verbraucher \
  unverzüglich und unentgeltlich über das Ergebnis dieser Abfrage und über die Einzelheiten der \
  konsultierten Datenbank sowie über die berücksichtigten Datenkategorien unterrichten muss."

def art19_7 : Zitat := zitat "02023L2225-20231030" "Art. 19 Abs. 7"
  "Die Mitgliedstaaten stellen sicher, dass die Verbraucher unterrichtet werden a) innerhalb von \
  30 Tagen nach der Eintragung von etwaigen Rückständen bei der Kreditrückzahlung in einer \
  Datenbank und b) über ihre Rechte gemäß der Verordnung (EU) 2016/679."

def erwg48_krebs : Zitat := zitat "32023L2225" "ErwG 48"
  "Um Verbrauchern, die eine Krebserkrankung überlebt haben, gleichberechtigten Zugang zu \
  Versicherungen im Zusammenhang mit Kreditverträgen zu verschaffen, sollten die Mitgliedstaaten \
  verlangen, dass die Versicherungspolicen sich nicht auf personenbezogene Daten über die Diagnose \
  onkologischer Erkrankungen der Verbraucher stützen, wenn ein angemessener Zeitraum nach \
  Beendigung der medizinischen Behandlung dieser Verbraucher verstrichen ist. Dieser von den \
  Mitgliedstaaten festgelegte Zeitraum sollte 15 Jahre nach Beendigung der medizinischen \
  Behandlung des Verbrauchers nicht überschreiten."

def erwg56_ki_hochrisiko : Zitat := zitat "32023L2225" "ErwG 56"
  "Im Vorschlag der Kommission für eine Verordnung zur Festlegung harmonisierter Vorschriften für \
  künstliche Intelligenz (Gesetz über künstliche Intelligenz) ist vorgesehen, dass KI-Systeme, die \
  zur Kreditpunktebewertung oder zur Bewertung der Kreditwürdigkeit natürlicher Personen verwendet \
  werden, als Hochrisiko-KI-Systeme eingestuft werden sollten, da sie den Zugang dieser Personen \
  zu Finanzmitteln oder wesentlichen Dienstleistungen wie Wohnraum, Elektrizität und \
  Telekommunikationsdienstleistungen bestimmen. Angesichts dieser hohen Risiken sollten \
  Verbraucher das Recht haben, menschliches Eingreifen seitens des Kreditgebers zu erwirken, wenn \
  die Prüfung der Kreditwürdigkeit eine automatisierte Verarbeitung beinhaltet."

/-! ## Werbung und Marketing (Art. 7 und Art. 8) -/

/-- Sachverhalt einer Kreditwerbung zur Prüfung nach Art. 7 und Art. 8 Abs. 1, 2, 7 und 8. -/
structure WerbungFall where
  /-- Genügt die Werbung den Geboten der Redlichkeit, Eindeutigkeit und Nicht-Irreführung (Art. 7)? -/
  redlichEindeutigNichtIrrefuehrend : Option Bool
  /-- Enthält die Werbung den klaren, auffallenden Warnhinweis „Achtung! Kreditaufnahme kostet Geld“
      oder eine gleichwertige Formulierung (Art. 8 Abs. 1)? -/
  enthaeltStandardWarnhinweis : Bool
  /-- Nennt die Werbung einen Zinssatz oder sonstige kostenbezogene Zahlen (Art. 8 Abs. 2)? -/
  nenntZinsOderKostenZahl : Bool
  /-- Enthält die Werbung die erforderlichen Standardinformationen samt repräsentativem Beispiel? -/
  enthaeltStandardinformationen : Bool
  /-- Suggeriert die Werbung Verbesserung der finanziellen Situation (Art. 8 Abs. 7 Buchst. a)? -/
  suggeriertFinanzverbesserung : Bool
  /-- Gibt sie an, laufende Kredite oder Datenbankeinträge hätten geringen/keinen Einfluss (Buchst. b)? -/
  behauptetDatenbankIrrelevant : Bool
  /-- Suggeriert sie fälschlich Finanzmittelerhöhung, Sparersatz oder höheren Lebensstandard (Buchst. c)? -/
  suggeriertErsatzFuerErsparnisse : Bool
  /-- Hebt sie leichte oder schnelle Erhältlichkeit hervor (Art. 8 Abs. 8 Buchst. a)? -/
  hebtLeichtSchnellHervor : Bool
  /-- Macht sie einen Preisnachlass von einer Kreditaufnahme abhängig (Art. 8 Abs. 8 Buchst. b)? -/
  preisnachlassAbhaengigVonKredit : Bool
  /-- Länge einer beworbenen Rückzahlungs-Schonfrist in Monaten (Art. 8 Abs. 8 Buchst. c: > 3 Monate). -/
  schonfristMonate : Nat
  /-- Hat der Mitgliedstaat die fakultativen Verbote des Art. 8 Abs. 8 (a, b, c) umgesetzt? -/
  msVerbietetLeichtSchnell : Bool
  msVerbietetPreisnachlassKopplung : Bool
  msVerbietetLangeSchonfrist : Bool
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit einer Kreditwerbung nach Art. 7 und Art. 8 Abs. 1, 2, 7 und 8. -/
def werbungZulaessigArt7_8 (w : WerbungFall) : Ergebnis :=
  -- Zwingende Verbote und Pflichthinweise nach Art. 8 Abs. 1, 2, 7
  if !w.enthaeltStandardWarnhinweis then
    .nein
  else if w.nenntZinsOderKostenZahl && !w.enthaeltStandardinformationen then
    .nein
  else if w.suggeriertFinanzverbesserung || w.behauptetDatenbankIrrelevant ||
          w.suggeriertErsatzFuerErsparnisse then
    .nein
  -- Fakultative mitgliedstaatliche Verbote nach Art. 8 Abs. 8
  else if (w.msVerbietetLeichtSchnell && w.hebtLeichtSchnellHervor) ||
          (w.msVerbietetPreisnachlassKopplung && w.preisnachlassAbhaengigVonKredit) ||
          (w.msVerbietetLangeSchonfrist && w.schonfristMonate > schonfristWerbungGrenzeMonate) then
    .nein
  else
    optionBoolZuErgebnis w.redlichEindeutigNichtIrrefuehrend

/-! ## Kopplungs- und Bündelungsgeschäfte sowie Krebs-„Recht auf Vergessenwerden“ (Art. 14) -/

/-- Gestaltung des Angebots einer Nebenleistung zusammen mit einem Kreditvertrag nach Art. 14. -/
inductive KopplungsArt where
  /-- Kreditvertrag ist separat abschließbar (Bündelungsgeschäft, Art. 3 Nr. 16, Art. 14 Abs. 1). -/
  | buendelungsgeschaeft
  /-- Verpflichtendes Zahlungs- oder Sparkonto (Art. 14 Abs. 2 Buchst. a–d). -/
  | kopplungKonto (einzigerZweckAbs2 : Bool) (msErlaubtAbs2 : Bool)
  /-- Verpflichtende kreditbezogene Versicherungspolice (Art. 14 Abs. 3 und 5). -/
  | kopplungVersicherung
      (msErlaubtAbs3 : Bool)
      (verhaeltnismaessig : Option Bool)
      (akzeptiertGleichwertigenDrittanbieterOhneAenderung : Bool)
      (vergleichsfristTage : Nat)
      (verbraucherWuenschtAusdruecklichFrueherenAbschluss : Bool)
  /-- Sonstige Kopplung, bei der der Kreditvertrag nicht separat abschließbar ist (Art. 14 Abs. 1). -/
  | sonstigeKopplung
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit eines Bündelungs- oder Kopplungsgeschäfts nach Art. 14 Abs. 1–3 und 5. -/
def kopplungOderBuendelungZulaessigArt14 : KopplungsArt → Ergebnis
  | .buendelungsgeschaeft => .ja
  | .sonstigeKopplung => .nein
  | .kopplungKonto zweckOk msErlaubt =>
    if zweckOk && msErlaubt then .ja else .nein
  | .kopplungVersicherung msErlaubt verhaelt drittOk fristTage frueherWunsch =>
    if !msErlaubt || !drittOk then
      .nein
    else if fristTage < versicherungVergleichMinTage && !frueherWunsch then
      .nein
    else
      optionBoolZuErgebnis verhaelt

/-- Sachverhalt zur Prüfung des Verbots der Verwendung von Diagnosedaten onkologischer
    Erkrankungen für kreditbezogene Versicherungen nach Art. 14 Abs. 4 („Recht auf Vergessenwerden“). -/
structure KrebsDatenVersicherungFall where
  /-- Betrifft die Datenverwendung eine Diagnose einer onkologischen Erkrankung? -/
  istOnkologischeDiagnose : Bool
  /-- Erfolgt die Verwendung für eine Versicherungspolice im Zusammenhang mit einem Kreditvertrag? -/
  fuerKreditbezogeneVersicherung : Bool
  /-- Vom Mitgliedstaat festgelegter Zeitraum nach Art. 14 Abs. 4 in Jahren (darf 15 nicht übersteigen). -/
  msFristJahre : Nat
  /-- Volle Jahre seit Beendigung der medizinischen Behandlung des Verbrauchers. -/
  jahreNachBehandlungsende : Nat
deriving DecidableEq, Repr

/-- Ist die vom Mitgliedstaat nach Art. 14 Abs. 4 festgelegte Frist unionsrechtskonform (≤ 15 Jahre)? -/
def msKrebsFristZulaessigArt14Abs4 (msFristJahre : Nat) : Bool :=
  msFristJahre ≤ krebsVergessenMaxJahre

/-- Ist die Verwendung der Diagnosedaten nach Art. 14 Abs. 4 **verboten**?
    * `.ja`: Verwendung zwingend verboten (Frist abgelaufen — bei richtlinienkonformer Umsetzung
      spätestens ab vollendetem 15. Jahr nach Behandlungsende, bzw. früher bei kürzerer MS-Frist).
    * `.nein`: Art. 14 Abs. 4 verbietet die Verwendung (noch) nicht (z. B. andere Erkrankung oder
      innerhalb einer zulässigen nationalen Frist `jahreNachBehandlungsende < msFristJahre`).
    * `.offen`: Mitgliedstaat hat unionsrechtswidrig `msFristJahre > 15` gewählt und der
      Verbraucher liegt bereits bei `≥ 15` Jahren (unmittelbare Richtlinienwirkung / Auslegung). -/
def krebsdatenVerwendungVerbotenArt14Abs4 (k : KrebsDatenVersicherungFall) : Ergebnis :=
  if !k.istOnkologischeDiagnose || !k.fuerKreditbezogeneVersicherung then
    .nein
  else if k.msFristJahre ≤ krebsVergessenMaxJahre then
    if k.jahreNachBehandlungsende ≥ k.msFristJahre then .ja else .nein
  else
    -- Unionsrechtswidrige MS-Frist > 15 Jahre: ab 15 Jahren zumindest Richtlinienverstoß
    if k.jahreNachBehandlungsende ≥ krebsVergessenMaxJahre then .ja else .offen

/-! ## Angenommene Zustimmung und nicht angeforderte Kredite (Art. 15 und Art. 17) -/

/-- Sachverhalt zur Prüfung einer Zustimmung zu einem Kreditvertrag oder einer Nebenleistung
    nach Art. 15 Abs. 1–2. -/
structure ZustimmungFall where
  /-- Wurde das Angebot über eine voreingestellte Option (z. B. bereits angekreuztes Kästchen)
      präsentiert, ohne dass der Verbraucher aktiv eingegriffen hat? -/
  voreingestellteOptionOhneAktiveHandlung : Bool
  /-- Liegt eine unmissverständliche, eindeutige bestätigende Handlung des Verbrauchers vor? -/
  eindeutigeBestaetigendeHandlung : Bool
  /-- Erfolgte die Bekundung freiwillig, für den konkreten Fall und in informierter Weise? -/
  freiwilligKonkretInformiert : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Wirksamkeit der Zustimmung nach Art. 15 Abs. 1–2. -/
def zustimmungWirksamArt15 (z : ZustimmungFall) : Ergebnis :=
  if z.voreingestellteOptionOhneAktiveHandlung || !z.eindeutigeBestaetigendeHandlung then
    .nein
  else
    optionBoolZuErgebnis z.freiwilligKonkretInformiert

/-- Prüft nach Art. 17, ob die Kreditgewährung wegen fehlender vorheriger Anforderung oder
    fehlender ausdrücklicher Zustimmung verboten ist (`.ja` = verboten). -/
def kreditNichtAngefordertVerbotenArt17
    (vorherigeAnforderung : Bool)
    (ausdruecklicheZustimmung : Bool) : Bool :=
  !(vorherigeAnforderung && ausdruecklicheZustimmung)

/-! ## Kreditwürdigkeitsprüfung, Automatisierung und Datenbanken (Art. 18 und Art. 19) -/

/-- Grad der Automatisierung bei der Kreditwürdigkeitsprüfung (entscheidend für den
    Systemkontrast zwischen CCD2 Art. 18 Abs. 8 und DSGVO Art. 22 Abs. 1). -/
inductive Automatisierungsgrad where
  /-- Rein manuelle Prüfung ohne automatisierte Datenverarbeitung. -/
  | keineAutomatisierung
  /-- Teilautomatisierte Prüfung (automatisierte Verarbeitung als Baustein + menschliche Prüfung). -/
  | teilautomatisiertMitMensch
  /-- Ausschließlich auf automatisierter Verarbeitung beruhende Entscheidung (inkl. Scoring). -/
  | ausschliesslichAutomatisiert
deriving DecidableEq, Repr

/-- Sachverhalt einer Kreditwürdigkeitsprüfung nach Art. 18 Abs. 1, 3, 6, 8 und 11. -/
structure KreditwuerdigkeitFall where
  /-- Wurde eine eingehende Kreditwürdigkeitsprüfung vor Vertragsschluss durchgeführt (Abs. 1)? -/
  pruefungDurchgefuehrt : Bool
  /-- Wurden besondere Datenkategorien nach Art. 9 Abs. 1 DSGVO (z. B. Gesundheitsdaten)
      verwendet (Verbot nach Art. 18 Abs. 3 Satz 3 und Art. 19 Abs. 5)? -/
  verwendetArt9DsgvoDaten : Bool
  /-- Wurden Daten aus sozialen Netzwerken herangezogen (Verbot nach Art. 18 Abs. 3 Satz 5
      und Art. 19 Abs. 5)? -/
  verwendetSozialeNetzwerke : Bool
  /-- Stützt sich die Prüfung ausschließlich auf die Kredithistorie (Verbot nach Art. 18 Abs. 11)? -/
  ausschliesslichKredithistorie : Bool
  /-- Ergibt die Prüfung, dass die vertragsgemäße Erfüllung wahrscheinlich ist (Art. 18 Abs. 6)? -/
  erfuellungWahrscheinlich : Option Bool
  /-- Grad der automatisierten Datenverarbeitung in der Prüfung (Art. 18 Abs. 8). -/
  automatisierung : Automatisierungsgrad
deriving DecidableEq, Repr

/-- Darf der Kreditgeber den Kredit nach Art. 18 Abs. 1, 3, 6 und 11 gewähren?
    * Bei unterlassener Prüfung, verbotenen Datenkategorien (Art. 9 Abs. 1 DSGVO oder soziale
      Netzwerke), ausschließlicher Kredithistorien-Prüfung oder negativer Erfüllungsprognose
      (Art. 18 Abs. 6) gilt der **Kreditverweigerungsgrundsatz** (`.nein`). -/
def kreditgewaehrungZulaessigArt18 (k : KreditwuerdigkeitFall) : Ergebnis :=
  if !k.pruefungDurchgefuehrt ||
     k.verwendetArt9DsgvoDaten ||
     k.verwendetSozialeNetzwerke ||
     k.ausschliesslichKredithistorie then
    .nein
  else
    optionBoolZuErgebnis k.erfuellungWahrscheinlich

/-- Darf der Kreditgeber einen geschlossenen Kreditvertrag nachträglich mit der Begründung
    mangelhafter Kreditwürdigkeitsprüfung widerrufen oder zum Nachteil des Verbrauchers ändern
    (Art. 18 Abs. 7)? Nur bei nachgewiesenem wissentlichem Vorenthalten oder Fälschen von
    Art.-18-Abs.-3-Informationen durch den Verbraucher. -/
def nachtraeglicheAenderungWegenPrueffehlerZulaessigArt18Abs7
    (verbraucherWissentlichVorenthaltenOderGefaelschtNachgewiesen : Bool) : Bool :=
  verbraucherWissentlichVorenthaltenOderGefaelschtNachgewiesen

/-- Rechtebündel des Verbrauchers bei automatisierter Kreditwürdigkeitsprüfung nach Art. 18 Abs. 8:
    klare und verständliche Erläuterung (inkl. Logik, Risiken, Bedeutung, Auswirkungen), Darlegung
    des eigenen Standpunkts, Überprüfung durch eine Person aufseiten des Kreditgebers sowie
    Unterrichtung über dieses Recht. -/
structure RechteAutomatisiertePruefung where
  menschlichesEingreifenUndUeberpruefung : Bool
  klareErlaeuterungLogikUndRisiken : Bool
  darlegungEigenerStandpunkt : Bool
  unterrichtungUeberRecht : Bool
  /-- Einstufung eines zur Kreditwürdigkeitsbewertung eingesetzten KI-Systems als
      Hochrisiko-KI-System nach AI Act Anhang III Nr. 5 Buchst. b (vgl. ErwG 56 CCD2). -/
  kiSystemHochrisikoHinweis : Bool
deriving DecidableEq, Repr

/-- Löst der Automatisierungsgrad das Schutzregime des **Art. 18 Abs. 8 CCD2** aus?
    Entscheidend: Art. 18 Abs. 8 spricht von „beinhaltet“ — greift also bereits bei
    `teilautomatisiertMitMensch`! -/
def loestArt18Abs8Aus : Automatisierungsgrad → Bool
  | .keineAutomatisierung => false
  | .teilautomatisiertMitMensch => true
  | .ausschliesslichAutomatisiert => true

/-- Kontrast zu **Art. 22 Abs. 1 DSGVO** („ausschließlich auf einer automatisierten Verarbeitung
    beruhenden Entscheidung“): greift bei bloßer Teilautomatisierung mit echter menschlicher
    Letztentscheidung noch nicht, wohl aber bei ausschließlicher Automatisierung (inkl. maßgeblichem
    Scoring nach EuGH *SCHUFA* C-634/21). -/
def loestDsgvoArt22Abs1Aus : Automatisierungsgrad → Bool
  | .keineAutomatisierung => false
  | .teilautomatisiertMitMensch => false
  | .ausschliesslichAutomatisiert => true

/-- Ermittelt die Rechte des Verbrauchers nach Art. 18 Abs. 8 CCD2 (und den AI-Act-Bezug nach
    ErwG 56 bei KI-Einsatz). -/
def rechteAutomatisiertePruefungArt18Abs8
    (grad : Automatisierungsgrad)
    (kiSystemEingesetzt : Bool) : RechteAutomatisiertePruefung :=
  let aktiv := loestArt18Abs8Aus grad
  { menschlichesEingreifenUndUeberpruefung := aktiv
    klareErlaeuterungLogikUndRisiken := aktiv
    darlegungEigenerStandpunkt := aktiv
    unterrichtungUeberRecht := aktiv
    kiSystemHochrisikoHinweis := aktiv && kiSystemEingesetzt }

/-- Ist die Unterrichtung des Verbrauchers über die Eintragung von Zahlungsrückständen in einer
    Datenbank fristgerecht nach Art. 19 Abs. 7 Buchst. a (innerhalb von 30 Tagen)? -/
def datenbankRueckstandInfoFristgerechtArt19Abs7
    (tageNachEintragung : Nat)
    (ueberDsgvoRechteUnterrichtet : Bool) : Bool :=
  tageNachEintragung ≤ datenbankRueckstandInfoMaxTage && ueberDsgvoRechteUnterrichtet

/-! ## Beispiele und Grenzfall-Theoreme -/

/-- Basis-Werbung ohne Verstöße für Grenzfalltests. -/
private def basisWerbung : WerbungFall where
  redlichEindeutigNichtIrrefuehrend := some true
  enthaeltStandardWarnhinweis := true
  nenntZinsOderKostenZahl := true
  enthaeltStandardinformationen := true
  suggeriertFinanzverbesserung := false
  behauptetDatenbankIrrelevant := false
  suggeriertErsatzFuerErsparnisse := false
  hebtLeichtSchnellHervor := false
  preisnachlassAbhaengigVonKredit := false
  schonfristMonate := 0
  msVerbietetLeichtSchnell := false
  msVerbietetPreisnachlassKopplung := false
  msVerbietetLangeSchonfrist := false

/-- Standardwarnhinweis (Art. 8 Abs. 1), zwingendes Verbot der Situationsverbesserungs-Suggestion
    (Art. 8 Abs. 7 Buchst. a) sowie exakte 3- vs. 4-Monate-Grenze bei fakultativen Schonfrist-
    verboten (Art. 8 Abs. 8 Buchst. c). -/
theorem werbung_warnhinweis_und_schonfrist_3_vs_4_monate :
    werbungZulaessigArt7_8 basisWerbung = .ja ∧
    werbungZulaessigArt7_8 { basisWerbung with enthaeltStandardWarnhinweis := false } = .nein ∧
    werbungZulaessigArt7_8 { basisWerbung with suggeriertFinanzverbesserung := true } = .nein ∧
    werbungZulaessigArt7_8
      { basisWerbung with msVerbietetLangeSchonfrist := true, schonfristMonate := 3 } = .ja ∧
    werbungZulaessigArt7_8
      { basisWerbung with msVerbietetLangeSchonfrist := true, schonfristMonate := 4 } = .nein ∧
    werbungZulaessigArt7_8
      { basisWerbung with msVerbietetLangeSchonfrist := false, schonfristMonate := 6 } = .ja := by
  decide

/-- Kopplungsverbot vs. zulässige Bündelungsgeschäfte (Art. 14 Abs. 1–3) sowie exakte
    2- vs. 3-Tage-Vergleichsfrist für kreditbezogene Versicherungsangebote (Art. 14 Abs. 5). -/
theorem kopplung_buendelung_und_versicherung_3_tage_art14 :
    kopplungOderBuendelungZulaessigArt14 .buendelungsgeschaeft = .ja ∧
    kopplungOderBuendelungZulaessigArt14 .sonstigeKopplung = .nein ∧
    kopplungOderBuendelungZulaessigArt14 (.kopplungKonto true true) = .ja ∧
    kopplungOderBuendelungZulaessigArt14 (.kopplungKonto false true) = .nein ∧
    kopplungOderBuendelungZulaessigArt14
      (.kopplungVersicherung true (some true) true 3 false) = .ja ∧
    kopplungOderBuendelungZulaessigArt14
      (.kopplungVersicherung true (some true) true 2 false) = .nein ∧
    kopplungOderBuendelungZulaessigArt14
      (.kopplungVersicherung true (some true) true 2 true) = .ja ∧
    kopplungOderBuendelungZulaessigArt14
      (.kopplungVersicherung true (some true) false 5 false) = .nein := by
  decide

/-- Exakte 15-Jahres-Grenze des „Rechts auf Vergessenwerden“ bei onkologischen Erkrankungen
    (Art. 14 Abs. 4) sowie Systemkontrast zur Kreditwürdigkeitsprüfung (Art. 18 Abs. 3 Satz 3):
    * Zulässige MS-Frist: 15 Jahre zulässig, 16 Jahre unzulässig.
    * Bei 15-Jahres-Frist: nach 14 Jahren noch nicht durch Art. 14 Abs. 4 verboten, ab 15 Jahren
      zwingend verboten; bei kürzerer MS-Frist (z. B. 5 Jahre) bereits ab Jahr 5 verboten.
    * Andere (nicht-onkologische) Erkrankungen werden von Art. 14 Abs. 4 nicht erfasst — während
      Art. 18 Abs. 3 Satz 3 für die Kreditwürdigkeitsprüfung selbst **alle** Art.-9-Gesundheitsdaten
      bereits ab Jahr 0 verbietet! -/
theorem krebs_vergessen_grenze_15_jahre_und_systemkontrast :
    msKrebsFristZulaessigArt14Abs4 15 = true ∧
    msKrebsFristZulaessigArt14Abs4 16 = false ∧
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := true
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 15
        jahreNachBehandlungsende := 14 } = .nein ∧
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := true
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 15
        jahreNachBehandlungsende := 15 } = .ja ∧
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := true
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 5
        jahreNachBehandlungsende := 5 } = .ja ∧
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := false
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 15
        jahreNachBehandlungsende := 20 } = .nein := by
  decide

/-- Verbot vorausgewählter Kästchen / angenommener Zustimmung (Art. 15) und nicht angeforderter
    Kredite (Art. 17). -/
theorem art15_vorausgewaehltes_kaestchen_und_art17 :
    zustimmungWirksamArt15
      { voreingestellteOptionOhneAktiveHandlung := true
        eindeutigeBestaetigendeHandlung := false
        freiwilligKonkretInformiert := some true } = .nein ∧
    zustimmungWirksamArt15
      { voreingestellteOptionOhneAktiveHandlung := false
        eindeutigeBestaetigendeHandlung := true
        freiwilligKonkretInformiert := some true } = .ja ∧
    zustimmungWirksamArt15
      { voreingestellteOptionOhneAktiveHandlung := false
        eindeutigeBestaetigendeHandlung := true
        freiwilligKonkretInformiert := none } = .offen ∧
    kreditNichtAngefordertVerbotenArt17 false true = true ∧
    kreditNichtAngefordertVerbotenArt17 true true = false := by
  decide

/-- Kreditverweigerungsgrundsatz (Art. 18 Abs. 6), Verbot von Art.-9-DSGVO-Daten und sozialen
    Netzwerken (Art. 18 Abs. 3) sowie Verbot ausschließlicher Kredithistorien-Prüfung (Abs. 11). -/
theorem art18_kreditverweigerung_und_datenverbote :
    let sauberPositiv : KreditwuerdigkeitFall :=
      { pruefungDurchgefuehrt := true
        verwendetArt9DsgvoDaten := false
        verwendetSozialeNetzwerke := false
        ausschliesslichKredithistorie := false
        erfuellungWahrscheinlich := some true
        automatisierung := .teilautomatisiertMitMensch }
    kreditgewaehrungZulaessigArt18 sauberPositiv = .ja ∧
    kreditgewaehrungZulaessigArt18
      { sauberPositiv with erfuellungWahrscheinlich := some false } = .nein ∧
    kreditgewaehrungZulaessigArt18
      { sauberPositiv with verwendetArt9DsgvoDaten := true } = .nein ∧
    kreditgewaehrungZulaessigArt18
      { sauberPositiv with verwendetSozialeNetzwerke := true } = .nein ∧
    kreditgewaehrungZulaessigArt18
      { sauberPositiv with ausschliesslichKredithistorie := true } = .nein ∧
    kreditgewaehrungZulaessigArt18
      { sauberPositiv with erfuellungWahrscheinlich := none } = .offen := by
  decide

/-- Systemvergleich **CCD2 Art. 18 Abs. 8 vs. DSGVO Art. 22 Abs. 1** (samt AI-Act-Brücke nach
    ErwG 56 / Anhang III Nr. 5 Buchst. b):
    Bei **teilautomatisierter** Kreditwürdigkeitsprüfung greift DSGVO Art. 22 Abs. 1 noch **nicht**
    (`false`), während CCD2 Art. 18 Abs. 8 **bereits voll eingreift** (`true`: Erläuterung von Logik
    und Risiken, Standpunkt, menschliche Überprüfung und Unterrichtung). -/
theorem art18_abs8_vs_dsgvo_art22_teilautomatisierung :
    loestDsgvoArt22Abs1Aus .teilautomatisiertMitMensch = false ∧
    loestArt18Abs8Aus .teilautomatisiertMitMensch = true ∧
    (rechteAutomatisiertePruefungArt18Abs8 .teilautomatisiertMitMensch true).menschlichesEingreifenUndUeberpruefung = true ∧
    (rechteAutomatisiertePruefungArt18Abs8 .teilautomatisiertMitMensch true).klareErlaeuterungLogikUndRisiken = true ∧
    (rechteAutomatisiertePruefungArt18Abs8 .teilautomatisiertMitMensch true).kiSystemHochrisikoHinweis = true ∧
    loestDsgvoArt22Abs1Aus .ausschliesslichAutomatisiert = true ∧
    loestArt18Abs8Aus .keineAutomatisierung = false := by
  decide

/-- Bestandsschutz nach Art. 18 Abs. 7 (kein Widerruf wegen mangelhafter Prüfung außer bei
    nachgewiesener wissentlicher Täuschung) und exakte 30- vs. 31-Tage-Frist für die
    Datenbank-Rückstandsmitteilung nach Art. 19 Abs. 7 Buchst. a. -/
theorem art18_abs7_und_art19_abs7_30_vs_31_tage :
    nachtraeglicheAenderungWegenPrueffehlerZulaessigArt18Abs7 false = false ∧
    nachtraeglicheAenderungWegenPrueffehlerZulaessigArt18Abs7 true = true ∧
    datenbankRueckstandInfoFristgerechtArt19Abs7 30 true = true ∧
    datenbankRueckstandInfoFristgerechtArt19Abs7 31 true = false ∧
    datenbankRueckstandInfoFristgerechtArt19Abs7 15 false = false := by
  decide

end EuLawLean.Verbraucherkredit
