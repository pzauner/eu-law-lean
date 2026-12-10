import EuLawLean.Verbraucherkredit.GeltungUndAusnahmen
import EuLawLean.DSGVO.Betroffenenrechte

/-!
# Verbraucherkreditrichtlinie (CCD2): Werbung, Kopplung, Zustimmung, Kreditwürdigkeitsprüfung und Datenbanken (Art. 7–8, 13–15, 17–19 RL (EU) 2023/2225)

Rechtsakt: Richtlinie (EU) 2023/2225 des Europäischen Parlaments und des Rates vom 18. Oktober 2023
über Verbraucherkreditverträge und zur Aufhebung der Richtlinie 2008/48/EG, konsolidierte Fassung
vom 30. 10. 2023 einschließlich Berichtigung ABl. L 90798 vom 22. 9. 2026 (`02023L2225-20231030`;
Erwägungsgründe aus Erstfassung `32023L2225`); Schnittstellen zur DSGVO (`02016R0679-20160504`,
über `EuLawLean.DSGVO.Betroffenenrechte`) und zum AI Act (`02024R1689-20260727`, geändert durch
VO (EU) 2026/1744).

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
  Lebensstandard) sowie fakultative mitgliedstaatliche Verbote (Art. 8 Abs. 8 **„unter anderem“**
  Buchst. a–c: nicht abschließende Öffnungsklausel — unmodellierte weitergehende nationale
  Werbeverbote werden ehrlich über `sonstigesNationalesWerbeverbotArt8Abs8 : Option Bool` abgebildet
  und liefern bei `none` niemals ungeprüft `.ja`, sondern `.offen`!).
* **Art. 13**: Informationspflicht bei personalisierten Angeboten auf Grundlage automatisierter
  Datenverarbeitung.
* **Art. 14 Abs. 1–5**: Grundsätzliches Verbot von Kopplungsgeschäften bei Zulässigkeit von
  Bündelungsgeschäften (Abs. 1); mitgliedstaatliche Ausnahmen für zweckgebundene Zahlungs- oder
  Sparkonten (Abs. 2 Buchst. a–d) und verhältnismäßige kreditbezogene Versicherungspolicen unter
  Pflicht zur bedingungsneutralen Akzeptanz gleichwertiger Drittanbieter (Abs. 3); **getrennt
  davon** als verfahrensrechtliche Vorfeldpflicht die 3-Tage-Vergleichsfrist ohne Angebotsänderung
  samt Unterrichtungsgebot (Abs. 5, abdingbar auf ausdrücklichen Wunsch des Verbrauchers);
  **„Recht auf Vergessenwerden“ bei onkologischen Erkrankungen** (Abs. 4: Verbot der
  Datenverwendung für kreditbezogene Versicherungen nach höchstens **15 Jahren** ab Beendigung der
  medizinischen Behandlung, mit mitgliedstaatlicher Festlegungsspanne `≤ 15` Jahre — bei
  unionsrechtswidrig langer nationaler Frist `> 15` Jahre und `15 ≤ Jahre < msFristJahre` ehrlich
  `.offen` mangels horizontaler Direktwirkung von Richtlinien zwischen Privaten, EuGH
  *Faccini Dori* C-91/92).
* **Art. 15 Abs. 1–2 und Art. 17**: Verbot angenommener Zustimmung durch voreingestellte Optionen
  einschließlich bereits angekreuzter Kästchen (Art. 15 Abs. 1), Erfordernis einer freiwilligen,
  für den konkreten Fall, in informierter Weise und unmissverständlich abgegebenen bestätigenden
  Handlung (Art. 15 Abs. 2) sowie Verbot nicht angeforderter Kredite (Art. 17).
* **Art. 18 Abs. 1, 3, 5–11 und Art. 19 Abs. 1–2, 4–7**:
  - Saubere **Trennung** zwischen verfahrens- und datenschutzrechtlicher Ordnungsmäßigkeit der
    Prüfung (`pruefungsverfahrenKonformArt18Abs1_3_11`: Durchführung nach Abs. 1, absolutes Verbot
    von Art.-9-Abs.-1-DSGVO-Daten und sozialen Netzwerken nach Art. 18 Abs. 3 Satz 3/5 und Art. 19
    Abs. 5 sowie Verbot ausschließlicher Kredithistorien-Prüfung nach Abs. 11 Satz 2) einerseits
    und dem materiellen **Kreditverweigerungsgrundsatz (Art. 18 Abs. 6)**
    (`kreditgewaehrungZulaessigArt18Abs6`: Kreditgewährung nur bei positiver Prognose
    wahrscheinlicher Erfüllung) andererseits.
  - **Bestandsschutz trotz mangelhafter Prüfung (Art. 18 Abs. 7)**: Kein nachträglicher Widerruf
    und keine nachteilige Änderung durch den Kreditgeber wegen eigener Prüfungsfehler, außer bei
    nachgewiesenem wissentlichem Vorenthalten oder Fälschen von Angaben durch den Verbraucher.
  - **Automatisierte Kreditwürdigkeitsprüfung (Art. 18 Abs. 8–9)** mit direkter **Wiederverwendung
    von `EuLawLean.DSGVO.Betroffenenrechte` (`FallArt22`, `art22EntscheidungZulaessig`)** und
    **unabhängiger AI-Act-Schnittstelle (`02024R1689-20260727`)**:
    * CCD2 Art. 18 Abs. 8 greift bereits dann, wenn die Prüfung eine automatisierte Verarbeitung
      „beinhaltet“ (also bei echter Teilautomatisierung ebenso wie bei unklarem bloßem „Abnicken“ /
      Rubber-Stamping, wo das dreiwertige DSGVO-Art.-22-Modell `.offen` liefert, und beim
      ausschließlichen Scoring nach EuGH *SCHUFA Holding* C-634/21).
    * Die **AI-Act-Hochrisiko-Einordnung nach Anhang III Nr. 5 Buchst. b** (ausgenommen reine
      Finanzbetrugsaufdeckung) ist **vollständig unabhängig** von der Anwendbarkeit der CCD2;
      Kapitel III Abschnitte 1–3 gelten für Anhang-III-Systeme nach **Art. 113 Buchst. c Ziff. i**
      (`02024R1689-20260727` idF VO (EU) 2026/1744) erst ab dem **2. Dezember 2027** (gegenüber
      CCD2 Art. 18 Abs. 8 ab dem **20. November 2026**). Zudem tritt das Erläuterungsrecht nach
      **Art. 86 Abs. 3 AI Act** gegenüber dem sektoralen Unionsrecht des Art. 18 Abs. 8 Buchst. a
      CCD2 subsidiär zurück. Hinweis: ErwG 56 CCD2 verweist historisch noch auf den
      Kommissionsvorschlag für das KI-Gesetz.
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

/-- Geltungsbeginn von Kapitel III Abschnitte 1–3 AI Act für Hochrisiko-KI-Systeme nach Art. 6
    Abs. 2 i. V. m. Anhang III (u. a. Anhang III Nr. 5 Buchst. b: Kreditwürdigkeitsprüfung)
    gemäß Art. 113 Buchst. c Ziff. i VO (EU) 2024/1689 idF VO (EU) 2026/1744 (`02024R1689-20260727`):
    2. Dezember 2027 (über ein Jahr nach CCD2-Geltungsbeginn am 20. November 2026). -/
def geltungsbeginnAiActAnhangIII : DatumZahl := 20271202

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

def aiAct_art86_3 : Zitat := zitat "02024R1689-20260727" "Art. 86 Abs. 3"
  "Dieser Artikel gilt nur insoweit, als das Recht gemäß Absatz 1 nicht anderweitig im \
  Unionsrecht festgelegt ist."

def aiAct_art113_c_i : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. c Ziff. i"
  "Kapitel III Abschnitte 1, 2 und 3, mit Ausnahme von Artikel 6 Absatz 5, gelten ab dem: \
  i) 2. Dezember 2027 in Bezug auf KI-Systeme, die gemäß Artikel 6 Absatz 2 und Anhang III als \
  hochriskant eingestuft sind"

def aiAct_anhangIII_5b : Zitat := zitat "02024R1689-20260727" "Anhang III Nr. 5 Buchst. b"
  "KI-Systeme, die bestimmungsgemäß für die Kreditwürdigkeitsprüfung und Bonitätsbewertung \
  natürlicher Personen verwendet werden sollen, mit Ausnahme von KI-Systemen, die zur Aufdeckung \
  von Finanzbetrug verwendet werden;"

/-! ## Werbung und Marketing (Art. 7 und Art. 8) -/

/-- Sachverhalt einer Kreditwerbung zur Prüfung nach Art. 7 und Art. 8 Abs. 1, 2, 7 und 8.
    Keine versteckten Standardwerte. -/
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
  /-- Hat der Mitgliedstaat die ausdrücklich genannten fakultativen Verbote des Art. 8 Abs. 8
      (Buchst. a, b, c) umgesetzt? -/
  msVerbietetLeichtSchnell : Bool
  msVerbietetPreisnachlassKopplung : Bool
  msVerbietetLangeSchonfrist : Bool
  /-- Greift ein sonstiges, über Buchst. a–c hinausgehendes nationales Werbeverbot nach der
      nicht abschließenden Öffnungsklausel **„unter anderem“** in Art. 8 Abs. 8?
      * `some true`: nationales Verbot greift → `.nein`.
      * `some false`: nationale Rechtslage geprüft, kein weiteres Werbeverbot einschlägig.
      * `none`: weitergehende nationale Verbote unter „unter anderem“ nicht geprüft → `.offen`
        (verhindert ein fälschlich unbedingtes `.ja` trotz offener nationaler Verbotskompetenz!). -/
  sonstigesNationalesWerbeverbotArt8Abs8 : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit einer Kreditwerbung nach Art. 7 und Art. 8 Abs. 1, 2, 7 und 8
    (einschließlich der nicht abschließenden Öffnungsklausel „unter anderem“ in Art. 8 Abs. 8).
    Liefert nur dann `.ja`, wenn sämtliche unionsrechtlichen Mindestgebote erfüllt sind **und**
    ein weitergehendes nationales Verbot nach Art. 8 Abs. 8 („unter anderem“) ausdrücklich
    ausgeschlossen ist (`sonstigesNationalesWerbeverbotArt8Abs8 = some false`); bei `none`
    lautet das Ergebnis ehrlich `.offen`. -/
def werbungZulaessigArt7_8 (w : WerbungFall) : Ergebnis :=
  -- Zwingende Verbote und Pflichthinweise nach Art. 8 Abs. 1, 2, 7
  if !w.enthaeltStandardWarnhinweis then
    .nein
  else if w.nenntZinsOderKostenZahl && !w.enthaeltStandardinformationen then
    .nein
  else if w.suggeriertFinanzverbesserung || w.behauptetDatenbankIrrelevant ||
          w.suggeriertErsatzFuerErsparnisse then
    .nein
  -- Fakultative mitgliedstaatliche Verbote nach Art. 8 Abs. 8 Buchst. a–c
  else if (w.msVerbietetLeichtSchnell && w.hebtLeichtSchnellHervor) ||
          (w.msVerbietetPreisnachlassKopplung && w.preisnachlassAbhaengigVonKredit) ||
          (w.msVerbietetLangeSchonfrist && w.schonfristMonate > schonfristWerbungGrenzeMonate) then
    .nein
  else
    -- Art. 7 (Redlichkeit/Eindeutigkeit) kombiniert mit Art. 8 Abs. 8 („unter anderem“)
    ergebnisUnd
      (optionBoolZuErgebnis w.redlichEindeutigNichtIrrefuehrend)
      (ergebnisNicht (optionBoolZuErgebnis w.sonstigesNationalesWerbeverbotArt8Abs8))

/-! ## Kopplungs- und Bündelungsgeschäfte sowie Krebs-„Recht auf Vergessenwerden“ (Art. 14) -/

/-- Materielle Gestaltung des Angebots einer Nebenleistung zusammen mit einem Kreditvertrag nach
    Art. 14 Abs. 1–3 (strikt getrennt von der verfahrensrechtlichen 3-Tage-Vergleichsfrist des
    Art. 14 Abs. 5!). -/
inductive KopplungsArt where
  /-- Kreditvertrag ist separat abschließbar (Bündelungsgeschäft, Art. 3 Nr. 16, Art. 14 Abs. 1). -/
  | buendelungsgeschaeft
  /-- Verpflichtendes Zahlungs- oder Sparkonto (Art. 14 Abs. 2 Buchst. a–d). -/
  | kopplungKonto (einzigerZweckAbs2 : Bool) (msErlaubtAbs2 : Bool)
  /-- Verpflichtende kreditbezogene Versicherungspolice (materielle Voraussetzungen nach Art. 14
      Abs. 3: MS-Erlaubnis, Verhältnismäßigkeit, bedingungsneutrale Akzeptanz gleichwertiger
      Drittanbieter). Die verfahrensrechtliche 3-Tage-Vergleichsfrist des Art. 14 Abs. 5 wird
      gesondert durch `versicherungsVergleichsfristEingehaltenArt14Abs5` geprüft! -/
  | kopplungVersicherung
      (msErlaubtAbs3 : Bool)
      (verhaeltnismaessig : Option Bool)
      (akzeptiertGleichwertigenDrittanbieterOhneAenderung : Bool)
  /-- Sonstige Kopplung, bei der der Kreditvertrag nicht separat abschließbar ist (Art. 14 Abs. 1). -/
  | sonstigeKopplung
deriving DecidableEq, Repr

/-- Prüft die materielle Zulässigkeit eines Bündelungs- oder Kopplungsgeschäfts nach Art. 14
    Abs. 1–3 (entkoppelt von der verfahrensrechtlichen 3-Tage-Vergleichsfrist des Art. 14 Abs. 5). -/
def kopplungOderBuendelungZulaessigArt14 : KopplungsArt → Ergebnis
  | .buendelungsgeschaeft => .ja
  | .sonstigeKopplung => .nein
  | .kopplungKonto zweckOk msErlaubt =>
    if zweckOk && msErlaubt then .ja else .nein
  | .kopplungVersicherung msErlaubt verhaelt drittOk =>
    if !msErlaubt || !drittOk then
      .nein
    else
      optionBoolZuErgebnis verhaelt

/-- Prüft **gesondert** vom materiellen Kopplungsverbot des Art. 14 Abs. 1–3 die
    verfahrensrechtliche 3-Tage-Vergleichsfrist vor Abschluss einer kreditbezogenen
    Versicherungspolice nach Art. 14 Abs. 5:
    * Der Verbraucher muss über die Vergleichsfrist unterrichtet worden sein (`ueberFristUnterrichtet`).
    * Entweder wurden mindestens 3 Tage ohne Änderung der Angebote eingeräumt, oder der Verbraucher
      wünscht ausdrücklich den früheren Abschluss vor Fristablauf. -/
def versicherungsVergleichsfristEingehaltenArt14Abs5
    (vergleichsfristTage : Nat)
    (ueberFristUnterrichtet : Bool)
    (angeboteUnveraendert : Bool)
    (verbraucherWuenschtAusdruecklichFrueherenAbschluss : Bool) : Bool :=
  ueberFristUnterrichtet &&
  (verbraucherWuenschtAusdruecklichFrueherenAbschluss ||
    (vergleichsfristTage ≥ versicherungVergleichMinTage && angeboteUnveraendert))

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

/-- Ist die Verwendung der Diagnosedaten gegenüber einem privaten Versicherer nach Art. 14 Abs. 4
    **verboten**?
    * `.ja`: Verwendung zwingend verboten — entweder nach einer richtlinienkonformen nationalen
      Frist (`msFristJahre ≤ 15` und `jahreNachBehandlungsende ≥ msFristJahre`) oder weil selbst
      eine unionsrechtswidrig lange nationale Frist bereits abgelaufen ist
      (`jahreNachBehandlungsende ≥ msFristJahre`).
    * `.nein`: Weder nationales Recht noch die unionsrechtliche 15-Jahres-Höchstgrenze verbieten
      die Verwendung (nicht-onkologische Erkrankung, keine kreditbezogene Versicherung oder
      `jahreNachBehandlungsende < min msFristJahre 15`).
    * `.offen`: Mitgliedstaat hat unionsrechtswidrig `msFristJahre > 15` festgelegt und der
      Verbraucher liegt im Konfliktband `15 ≤ jahreNachBehandlungsende < msFristJahre`. Da eine
      Richtlinie im Horizontalverhältnis zwischen Verbraucher und privatem Versicherer **keine
      unmittelbare Wirkung** entfaltet (EuGH *Faccini Dori* C-91/92, *Marshall* 152/84), hängt das
      Verbot im Einzelfall von richtlinienkonformer Auslegung des nationalen Rechts ab (sonst
      Staatshaftung / Vertragsverletzungsverfahren) → ehrlich `.offen`! -/
def krebsdatenVerwendungVerbotenArt14Abs4 (k : KrebsDatenVersicherungFall) : Ergebnis :=
  if !k.istOnkologischeDiagnose || !k.fuerKreditbezogeneVersicherung then
    .nein
  else if k.msFristJahre ≤ krebsVergessenMaxJahre then
    if k.jahreNachBehandlungsende ≥ k.msFristJahre then .ja else .nein
  else if k.jahreNachBehandlungsende ≥ k.msFristJahre then
    -- Selbst die unionsrechtswidrig lange nationale Frist ist bereits abgelaufen.
    .ja
  else if k.jahreNachBehandlungsende ≥ krebsVergessenMaxJahre then
    -- Umsetzungsverstoß (msFristJahre > 15), aber keine horizontale Direktwirkung der Richtlinie
    -- gegenüber einem privaten Versicherer → richtlinienkonforme Auslegung / Staatshaftung (.offen).
    .offen
  else
    .nein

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

/-! ## Kreditwürdigkeitsprüfung, Automatisierung, DSGVO Art. 22 und AI Act (Art. 18 und Art. 19) -/

/-- Grad der Automatisierung bei der Kreditwürdigkeitsprüfung — abgebildet für den exakten
    Systemvergleich zwischen **CCD2 Art. 18 Abs. 8** („beinhaltet“) und dem dreiwertigen
    **DSGVO-Art.-22-Modell** aus `EuLawLean.DSGVO.Betroffenenrechte` (inkl. EuGH *SCHUFA Holding*
    C-634/21 und `.offen` bei ungeklärtem bloßem „Abnicken“ / Rubber-Stamping). -/
inductive Automatisierungsgrad where
  /-- Rein manuelle Prüfung ohne automatisierte Datenverarbeitung. -/
  | keineAutomatisierung
  /-- Teilautomatisierte Prüfung mit substanzieller menschlicher Letztentscheidung
      (automatisierte Verarbeitung als Baustein, nicht „ausschließlich automatisiert“). -/
  | teilautomatisiertMitSubstanziellerPruefung
  /-- Teilautomatisierte Prüfung mit fraglicher menschlicher Mitwirkung (bloßes „Abnicken“ /
      Rubber-Stamping): für DSGVO Art. 22 Abs. 1 dreiwertig `.offen`, während CCD2 Art. 18 Abs. 8
      („beinhaltet“) bereits zweifelsfrei greift! -/
  | teilautomatisiertUnklarObAbnicken
  /-- Ausschließlich auf automatisierter Verarbeitung beruhende Entscheidung einschließlich
      maßgeblichen Kreditscorings (EuGH Rs. C-634/21 *SCHUFA Holding*). -/
  | ausschliesslichAutomatisiertOderSchufaScoring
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

/-- Prüft **getrennt** vom materiellen Kreditverweigerungsgrundsatz des Art. 18 Abs. 6 die
    verfahrens- und datenrechtliche Ordnungsmäßigkeit der Kreditwürdigkeitsprüfung nach
    Art. 18 Abs. 1, Abs. 3 Satz 3 & 5, Abs. 11 Satz 2 und Art. 19 Abs. 5:
    * Prüfung durchgeführt,
    * keine besonderen Datenkategorien nach Art. 9 Abs. 1 DSGVO,
    * keine Daten aus sozialen Netzwerken,
    * nicht ausschließlich auf die Kredithistorie gestützt. -/
def pruefungsverfahrenKonformArt18Abs1_3_11 (k : KreditwuerdigkeitFall) : Bool :=
  k.pruefungDurchgefuehrt &&
  !k.verwendetArt9DsgvoDaten &&
  !k.verwendetSozialeNetzwerke &&
  !k.ausschliesslichKredithistorie

/-- Prüft den **materiellen Kreditverweigerungsgrundsatz** des Art. 18 Abs. 6 (i. V. m. Abs. 1)
    **entkoppelt** von Verfahrens- oder Datenverarbeitungsverstößen nach Art. 18 Abs. 3/11:
    * Ohne durchgeführte Prüfung liegt die zwingende Voraussetzung („aus der Kreditwürdigkeitsprüfung
      hervorgeht“) nicht vor → `.nein`.
    * Bei durchgeführter Prüfung entscheidet allein die Erfüllungsprognose (`erfuellungWahrscheinlich`):
      Verstöße gegen Datenverbote (Art. 18 Abs. 3, Art. 19 Abs. 5) oder Art. 18 Abs. 11 sind
      eigenständige Verfahrens- und Datenschutzverstöße (`pruefungsverfahrenKonformArt18Abs1_3_11`),
      nicht automatisch ein materielles Kreditgewährungsverbot wegen negativer Bonität. -/
def kreditgewaehrungZulaessigArt18Abs6 (k : KreditwuerdigkeitFall) : Ergebnis :=
  if !k.pruefungDurchgefuehrt then
    .nein
  else
    optionBoolZuErgebnis k.erfuellungWahrscheinlich

/-- Getrenntes Gesamtergebnis einer Kreditwürdigkeitsprüfung nach Art. 18 Abs. 1, 3, 6 und 11. -/
structure KreditwuerdigkeitsPruefErgebnis where
  /-- Verfahrens- und Datenkonformität (Art. 18 Abs. 1, 3, 11; Art. 19 Abs. 5). -/
  verfahrenKonformArt18Abs1_3_11 : Bool
  /-- Materielles Kreditgewährungsgebot bzw. -verbot nach Erfüllungsprognose (Art. 18 Abs. 6). -/
  gewaehrungZulaessigArt18Abs6 : Ergebnis
deriving DecidableEq, Repr

/-- Führt beide getrennten Prüfungen des Art. 18 (Verfahrens- und Datenkonformität vs. materieller
    Kreditverweigerungsgrundsatz) zusammen, ohne sie ineinander zu vermengen. -/
def pruefeKreditwuerdigkeitArt18 (k : KreditwuerdigkeitFall) : KreditwuerdigkeitsPruefErgebnis where
  verfahrenKonformArt18Abs1_3_11 := pruefungsverfahrenKonformArt18Abs1_3_11 k
  gewaehrungZulaessigArt18Abs6 := kreditgewaehrungZulaessigArt18Abs6 k

/-- Darf der Kreditgeber einen geschlossenen Kreditvertrag nachträglich mit der Begründung
    mangelhafter Kreditwürdigkeitsprüfung widerrufen oder zum Nachteil des Verbrauchers ändern
    (Art. 18 Abs. 7)? Nur bei nachgewiesenem wissentlichem Vorenthalten oder Fälschen von
    Art.-18-Abs.-3-Informationen durch den Verbraucher. -/
def nachtraeglicheAenderungWegenPrueffehlerZulaessigArt18Abs7
    (verbraucherWissentlichVorenthaltenOderGefaelschtNachgewiesen : Bool) : Bool :=
  verbraucherWissentlichVorenthaltenOderGefaelschtNachgewiesen

/-- Rechtebündel des Verbrauchers nach **CCD2 Art. 18 Abs. 8** bei automatisierter
    Kreditwürdigkeitsprüfung (rein CCD2-spezifisch; die davon unabhängige AI-Act-Einordnung wird
    gesondert durch `pruefeAiActKreditwuerdigkeitBezug` abgebildet!):
    klare und verständliche Erläuterung (inkl. Logik, Risiken, Bedeutung, Auswirkungen), Darlegung
    des eigenen Standpunkts, Überprüfung durch eine Person aufseiten des Kreditgebers sowie
    Unterrichtung über dieses Recht. -/
structure RechteAutomatisiertePruefung where
  menschlichesEingreifenUndUeberpruefung : Bool
  klareErlaeuterungLogikUndRisiken : Bool
  darlegungEigenerStandpunkt : Bool
  unterrichtungUeberRecht : Bool
deriving DecidableEq, Repr

/-- Löst der Automatisierungsgrad das Schutzregime des **Art. 18 Abs. 8 CCD2** aus?
    Entscheidend: Art. 18 Abs. 8 spricht von „beinhaltet“ — greift also bereits bei jeder
    Teilautomatisierung (sowohl bei substanzieller menschlicher Mitwirkung als auch bei fraglichem
    „Abnicken“ und bei ausschließlicher Automatisierung / Scoring)! -/
def loestArt18Abs8Aus : Automatisierungsgrad → Bool
  | .keineAutomatisierung => false
  | .teilautomatisiertMitSubstanziellerPruefung => true
  | .teilautomatisiertUnklarObAbnicken => true
  | .ausschliesslichAutomatisiertOderSchufaScoring => true

/-- Ermittelt die Rechte des Verbrauchers nach **Art. 18 Abs. 8 CCD2**. -/
def rechteAutomatisiertePruefungArt18Abs8
    (grad : Automatisierungsgrad) : RechteAutomatisiertePruefung :=
  let aktiv := loestArt18Abs8Aus grad
  { menschlichesEingreifenUndUeberpruefung := aktiv
    klareErlaeuterungLogikUndRisiken := aktiv
    darlegungEigenerStandpunkt := aktiv
    unterrichtungUeberRecht := aktiv }

/-- Projiziert den Automatisierungsgrad einer Kreditwürdigkeitsentscheidung (Kreditgewährung oder
    Kreditablehnung mit rechtlicher oder ähnlich erheblicher Wirkung) direkt auf das dreiwertige **DSGVO-Art.-22-Modell**
    in `EuLawLean.DSGVO.Betroffenenrechte` (`FallArt22`, `art22EntscheidungZulaessig`), sodass
    CCD2 Art. 18 Abs. 8 exakt gegen EuGH *SCHUFA Holding* C-634/21 und `.offen` bei bloßem
    „Abnicken“ (Rubber-Stamping) kontrastiert wird. -/
def zuDsgvoFallArt22
    (grad : Automatisierungsgrad)
    (ausnahme : EuLawLean.DSGVO.AusnahmeArt22Abs2)
    (garantien : EuLawLean.DSGVO.GarantienArt22Abs3)
    (besondereDaten : EuLawLean.DSGVO.BesondereDatenArt22Abs4) :
    EuLawLean.DSGVO.FallArt22 where
  entscheidungImSinneArt22 :=
    match grad with
    | .keineAutomatisierung => .nein
    | _ => .ja
  ausschliesslichAutomatisiert :=
    match grad with
    | .keineAutomatisierung | .teilautomatisiertMitSubstanziellerPruefung => .nein
    | .teilautomatisiertUnklarObAbnicken => .offen
    | .ausschliesslichAutomatisiertOderSchufaScoring => .ja
  rechtlicheOderErheblicheWirkung := .ja
  ausnahme := ausnahme
  garantienAbs3 := garantien
  besondereDaten := besondereDaten

/-- Eigenständige **AI-Act-Einordnung** eines zur Kreditwürdigkeitsprüfung eingesetzten KI-Systems
    nach **Anhang III Nr. 5 Buchst. b**, **Art. 86 Abs. 3** und **Art. 113 Buchst. c Ziff. i**
    VO (EU) 2024/1689 (`02024R1689-20260727`, geändert durch VO (EU) 2026/1744) — **vollständig
    unabhängig** von der Anwendbarkeit der CCD2 (gilt also ebenso bei Wohnimmobilienkrediten,
    Krediten > 100 000 EUR oder Altverträgen!).
    Hinweis: ErwG 56 CCD2 zitiert historisch noch den Kommissionsvorschlag für das KI-Gesetz;
    maßgeblich sind die verabschiedeten Fristen und Ausnahmen in `02024R1689-20260727`. -/
structure AiActKreditwuerdigkeitBezug where
  /-- Fällt das KI-System tatbestandlich unter Anhang III Nr. 5 Buchst. b (Kreditwürdigkeitsprüfung
      und Bonitätsbewertung natürlicher Personen, ausgenommen reine Finanzbetrugsaufdeckung;
      vorbehaltlich Art. 6 Abs. 3 bei fehlendem erheblichem Risiko ohne Profiling)?
      Unabhängig davon, ob die CCD2 anwendbar ist! -/
  anhangIIINr5bEinschlaegig : Bool
  /-- Gelten die Hochrisiko-Pflichten des Kapitels III Abschnitte 1–3 AI Act für Anhang-III-Systeme
      am `stichtag` bereits (Art. 113 Buchst. c Ziff. i idF VO (EU) 2026/1744: ab **2. 12. 2027**,
      gegenüber CCD2 Art. 18 Abs. 8 ab **20. 11. 2026**)? -/
  kapitelIIIAnhangIIIAnwendbar : Bool
  /-- Greift das individuelle Erläuterungsrecht nach **Art. 86 Abs. 1 AI Act** subsidiär?
      Nach **Art. 86 Abs. 3 AI Act** gilt Art. 86 nur, soweit das Erläuterungsrecht nicht
      anderweitig im Unionsrecht festgelegt ist — im Anwendungsbereich von CCD2 Art. 18 Abs. 8
      Buchst. a tritt Art. 86 AI Act daher zurück (`false`), außerhalb der CCD2 greift er ab
      Anwendbarkeit der Anhang-III-Einstufung (`true`). -/
  art86SubsidiaerEinschlaegig : Bool
deriving DecidableEq, Repr

/-- Prüft den AI-Act-Bezug eines KI-Systems zur Kreditwürdigkeitsprüfung **entkoppelt** von der
    CCD2-Anwendbarkeit (`ccd2Art18Abs8Gilt` steuert ausschließlich die Subsidiarität nach Art. 86
    Abs. 3 AI Act, niemals die Einstufung nach Anhang III Nr. 5 Buchst. b!). -/
def pruefeAiActKreditwuerdigkeitBezug
    (stichtag : DatumZahl)
    (kiSystemZurKreditwuerdigkeitEingesetzt : Bool)
    (nurFinanzbetrugsaufdeckung : Bool)
    (ccd2Art18Abs8Gilt : Bool) : AiActKreditwuerdigkeitBezug :=
  let anhang3 := kiSystemZurKreditwuerdigkeitEingesetzt && !nurFinanzbetrugsaufdeckung
  let kap3Aktiv := stichtag ≥ geltungsbeginnAiActAnhangIII
  { anhangIIINr5bEinschlaegig := anhang3
    kapitelIIIAnhangIIIAnwendbar := anhang3 && kap3Aktiv
    art86SubsidiaerEinschlaegig := anhang3 && kap3Aktiv && !ccd2Art18Abs8Gilt }

/-- Ist die Unterrichtung des Verbrauchers über die Eintragung von Zahlungsrückständen in einer
    Datenbank fristgerecht nach Art. 19 Abs. 7 Buchst. a (innerhalb von 30 Tagen)? -/
def datenbankRueckstandInfoFristgerechtArt19Abs7
    (tageNachEintragung : Nat)
    (ueberDsgvoRechteUnterrichtet : Bool) : Bool :=
  tageNachEintragung ≤ datenbankRueckstandInfoMaxTage && ueberDsgvoRechteUnterrichtet

/-! ## Beispiele und Grenzfall-Theoreme -/

/-- Basis-Werbung ohne Verstöße (inkl. expliziter Prüfung, dass kein weiteres nationales Verbot
    nach Art. 8 Abs. 8 „unter anderem“ greift) für Grenzfalltests. -/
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
  sonstigesNationalesWerbeverbotArt8Abs8 := some false

/-- Standardwarnhinweis (Art. 8 Abs. 1), zwingendes Verbot der Situationsverbesserungs-Suggestion
    (Art. 8 Abs. 7 Buchst. a), exakte 3- vs. 4-Monate-Grenze bei fakultativen Schonfristverboten
    (Art. 8 Abs. 8 Buchst. c) sowie ehrliches `.offen`/`.nein` bei der nicht abschließenden
    Öffnungsklausel **„unter anderem“** in Art. 8 Abs. 8. -/
theorem werbung_warnhinweis_und_schonfrist_3_vs_4_monate :
    werbungZulaessigArt7_8 basisWerbung = .ja ∧
    werbungZulaessigArt7_8 { basisWerbung with enthaeltStandardWarnhinweis := false } = .nein ∧
    werbungZulaessigArt7_8 { basisWerbung with suggeriertFinanzverbesserung := true } = .nein ∧
    werbungZulaessigArt7_8
      { basisWerbung with msVerbietetLangeSchonfrist := true, schonfristMonate := 3 } = .ja ∧
    werbungZulaessigArt7_8
      { basisWerbung with msVerbietetLangeSchonfrist := true, schonfristMonate := 4 } = .nein ∧
    werbungZulaessigArt7_8
      { basisWerbung with msVerbietetLangeSchonfrist := false, schonfristMonate := 6 } = .ja ∧
    -- Art. 8 Abs. 8 „unter anderem“: ungeprüfte weitere nationale Verbote → .offen (nie blind .ja!)
    werbungZulaessigArt7_8
      { basisWerbung with sonstigesNationalesWerbeverbotArt8Abs8 := none } = .offen ∧
    werbungZulaessigArt7_8
      { basisWerbung with sonstigesNationalesWerbeverbotArt8Abs8 := some true } = .nein := by
  decide

/-- Materielles Kopplungsverbot vs. zulässige Bündelungsgeschäfte (Art. 14 Abs. 1–3) **getrennt**
    von der verfahrensrechtlichen 2- vs. 3-Tage-Vergleichsfrist für kreditbezogene
    Versicherungsangebote (Art. 14 Abs. 5). -/
theorem kopplung_buendelung_und_versicherung_3_tage_art14 :
    -- Materielles Kopplungsregime (Art. 14 Abs. 1–3)
    kopplungOderBuendelungZulaessigArt14 .buendelungsgeschaeft = .ja ∧
    kopplungOderBuendelungZulaessigArt14 .sonstigeKopplung = .nein ∧
    kopplungOderBuendelungZulaessigArt14 (.kopplungKonto true true) = .ja ∧
    kopplungOderBuendelungZulaessigArt14 (.kopplungKonto false true) = .nein ∧
    kopplungOderBuendelungZulaessigArt14 (.kopplungVersicherung true (some true) true) = .ja ∧
    kopplungOderBuendelungZulaessigArt14 (.kopplungVersicherung true none true) = .offen ∧
    kopplungOderBuendelungZulaessigArt14 (.kopplungVersicherung true (some true) false) = .nein ∧
    -- Gesonderte verfahrensrechtliche 3-Tage-Vergleichsfrist (Art. 14 Abs. 5)
    versicherungsVergleichsfristEingehaltenArt14Abs5 3 true true false = true ∧
    versicherungsVergleichsfristEingehaltenArt14Abs5 2 true true false = false ∧
    versicherungsVergleichsfristEingehaltenArt14Abs5 2 true true true = true ∧
    versicherungsVergleichsfristEingehaltenArt14Abs5 3 false true false = false ∧
    versicherungsVergleichsfristEingehaltenArt14Abs5 3 true false false = false := by
  decide

/-- Exakte 15-Jahres-Grenze des „Rechts auf Vergessenwerden“ bei onkologischen Erkrankungen
    (Art. 14 Abs. 4) einschließlich fehlender horizontaler Direktwirkung bei unionsrechtswidriger
    nationaler Frist `> 15` Jahre sowie Systemkontrast zur Kreditwürdigkeitsprüfung (Art. 18 Abs. 3):
    * Zulässige MS-Frist: 15 Jahre zulässig, 16 Jahre unzulässig.
    * Bei 15-Jahres-Frist: nach 14 Jahren `.nein`, ab 15 Jahren zwingend verboten (`.ja`);
      bei kürzerer MS-Frist (z. B. 5 Jahre) bereits ab Jahr 5 `.ja`.
    * Bei unionsrechtswidriger MS-Frist `20` Jahre: nach 14 Jahren `.nein`, nach 15 und 19 Jahren
      ehrlich **`.offen`** (Umsetzungsverstoß ohne horizontale Richtlinienwirkung gegen einen
      privaten Versicherer, EuGH *Faccini Dori*), ab 20 Jahren `.ja` (selbst nationale Frist abgelaufen).
    * Nicht-onkologische Erkrankungen fallen nicht unter Art. 14 Abs. 4 (`.nein`) — während
      Art. 18 Abs. 3 Satz 3 für die Kreditwürdigkeitsprüfung **alle** Art.-9-Gesundheitsdaten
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
    -- Unionsrechtswidrige MS-Frist > 15 Jahre (20 Jahre): keine horizontale Direktwirkung!
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := true
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 20
        jahreNachBehandlungsende := 14 } = .nein ∧
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := true
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 20
        jahreNachBehandlungsende := 15 } = .offen ∧
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := true
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 20
        jahreNachBehandlungsende := 19 } = .offen ∧
    krebsdatenVerwendungVerbotenArt14Abs4
      { istOnkologischeDiagnose := true
        fuerKreditbezogeneVersicherung := true
        msFristJahre := 20
        jahreNachBehandlungsende := 20 } = .ja ∧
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

/-- Entkopplung zwischen **Verfahrens- und Datenverboten** (Art. 18 Abs. 1, 3, 11; Art. 19 Abs. 5)
    und dem **materiellen Kreditverweigerungsgrundsatz** (Art. 18 Abs. 6):
    * Negative Erfüllungsprognose oder unterlassene Prüfung sperrt die Kreditgewährung nach
      Art. 18 Abs. 6 (`.nein`), offene Prognose liefert `.offen`.
    * Ein Verstoß gegen Art. 18 Abs. 3 (Art.-9-DSGVO-Daten oder soziale Netzwerke) oder
      Art. 18 Abs. 11 (ausschließlich Kredithistorie) macht das **Verfahren** rechtswidrig
      (`verfahrenKonformArt18Abs1_3_11 = false`), ohne es mit dem materiellen Verbot fehlender
      Bonität (Art. 18 Abs. 6) zu vermengen! -/
theorem art18_kreditverweigerung_und_datenverbote :
    let sauberPositiv : KreditwuerdigkeitFall :=
      { pruefungDurchgefuehrt := true
        verwendetArt9DsgvoDaten := false
        verwendetSozialeNetzwerke := false
        ausschliesslichKredithistorie := false
        erfuellungWahrscheinlich := some true
        automatisierung := .teilautomatisiertMitSubstanziellerPruefung }
    pruefeKreditwuerdigkeitArt18 sauberPositiv =
      { verfahrenKonformArt18Abs1_3_11 := true, gewaehrungZulaessigArt18Abs6 := .ja } ∧
    -- Materieller Kreditverweigerungsgrundsatz (Art. 18 Abs. 6)
    pruefeKreditwuerdigkeitArt18 { sauberPositiv with erfuellungWahrscheinlich := some false } =
      { verfahrenKonformArt18Abs1_3_11 := true, gewaehrungZulaessigArt18Abs6 := .nein } ∧
    pruefeKreditwuerdigkeitArt18 { sauberPositiv with erfuellungWahrscheinlich := none } =
      { verfahrenKonformArt18Abs1_3_11 := true, gewaehrungZulaessigArt18Abs6 := .offen } ∧
    pruefeKreditwuerdigkeitArt18 { sauberPositiv with pruefungDurchgefuehrt := false } =
      { verfahrenKonformArt18Abs1_3_11 := false, gewaehrungZulaessigArt18Abs6 := .nein } ∧
    -- Verfahrens-/Datenverstöße (Art. 18 Abs. 3 & 11) getrennt von Art. 18 Abs. 6
    pruefeKreditwuerdigkeitArt18 { sauberPositiv with verwendetArt9DsgvoDaten := true } =
      { verfahrenKonformArt18Abs1_3_11 := false, gewaehrungZulaessigArt18Abs6 := .ja } ∧
    pruefeKreditwuerdigkeitArt18 { sauberPositiv with verwendetSozialeNetzwerke := true } =
      { verfahrenKonformArt18Abs1_3_11 := false, gewaehrungZulaessigArt18Abs6 := .ja } ∧
    pruefeKreditwuerdigkeitArt18 { sauberPositiv with ausschliesslichKredithistorie := true } =
      { verfahrenKonformArt18Abs1_3_11 := false, gewaehrungZulaessigArt18Abs6 := .ja } := by
  decide

/-- Systemvergleich **CCD2 Art. 18 Abs. 8 vs. DSGVO Art. 22** (direkte Wiederverwendung von
    `EuLawLean.DSGVO.Betroffenenrechte.art22EntscheidungZulaessig`, inkl. *SCHUFA* und
    Rubber-Stamping):
    * Bei **substanzieller Teilautomatisierung**: DSGVO Art. 22 verbietet die Entscheidung ohne
      Ausnahme nicht (`.ja`), CCD2 Art. 18 Abs. 8 greift jedoch **bereits voll** (`true`).
    * Bei **fraglichem bloßem „Abnicken“** (Rubber-Stamping): DSGVO Art. 22 liefert ohne Ausnahme
      ehrlich **`.offen`**, während CCD2 Art. 18 Abs. 8 („beinhaltet“) bereits **zweifelsfrei**
      greift (`true`).
    * Bei **ausschließlicher Automatisierung / maßgeblichem SCHUFA-Scoring**: DSGVO Art. 22
      verbietet die Entscheidung ohne Ausnahme (`.nein`) und erlaubt sie erst mit Ausnahme +
      Abs.-3-Garantien (`.ja`), während CCD2 Art. 18 Abs. 8 zusätzlich Erläuterung von Logik,
      Risiken, Bedeutung und Auswirkungen gewährt.
    * Bei **rein manueller Prüfung**: weder Art. 18 Abs. 8 CCD2 noch das Verbot des Art. 22 DSGVO
      greifen. -/
theorem art18_abs8_vs_dsgvo_art22_teilautomatisierung :
    let keineGarantien : EuLawLean.DSGVO.GarantienArt22Abs3 :=
      { eingreifenEinerPerson := false
        darlegungEigenerStandpunkt := false
        anfechtungEntscheidung := false }
    let volleGarantien : EuLawLean.DSGVO.GarantienArt22Abs3 :=
      { eingreifenEinerPerson := true
        darlegungEigenerStandpunkt := true
        anfechtungEntscheidung := true
        angemesseneMassnahmenGesamt := .ja }
    let ohneArt9 : EuLawLean.DSGVO.BesondereDatenArt22Abs4 := {}
    -- Substanziell teilautomatisiert: DSGVO Art. 22 sperrt nicht (.ja), CCD2 Art. 18 Abs. 8 greift!
    EuLawLean.DSGVO.art22EntscheidungZulaessig
      (zuDsgvoFallArt22 .teilautomatisiertMitSubstanziellerPruefung .keine keineGarantien ohneArt9) = .ja ∧
    loestArt18Abs8Aus .teilautomatisiertMitSubstanziellerPruefung = true ∧
    (rechteAutomatisiertePruefungArt18Abs8 .teilautomatisiertMitSubstanziellerPruefung).menschlichesEingreifenUndUeberpruefung = true ∧
    (rechteAutomatisiertePruefungArt18Abs8 .teilautomatisiertMitSubstanziellerPruefung).klareErlaeuterungLogikUndRisiken = true ∧
    -- Fragliches „Abnicken“ (Rubber-Stamping): DSGVO Art. 22 ehrlich .offen, CCD2 Art. 18 Abs. 8 sicher true!
    EuLawLean.DSGVO.art22EntscheidungZulaessig
      (zuDsgvoFallArt22 .teilautomatisiertUnklarObAbnicken .keine keineGarantien ohneArt9) = .offen ∧
    loestArt18Abs8Aus .teilautomatisiertUnklarObAbnicken = true ∧
    -- Ausschließliche Automatisierung / SCHUFA-Scoring: ohne Ausnahme .nein, mit Vertrag+Garantien .ja
    EuLawLean.DSGVO.art22EntscheidungZulaessig
      (zuDsgvoFallArt22 .ausschliesslichAutomatisiertOderSchufaScoring .keine keineGarantien ohneArt9) = .nein ∧
    EuLawLean.DSGVO.art22EntscheidungZulaessig
      (zuDsgvoFallArt22 .ausschliesslichAutomatisiertOderSchufaScoring (.vertrag .ja) volleGarantien ohneArt9) = .ja ∧
    -- Rein manuell: weder Art. 18 Abs. 8 noch Art.-22-Verbot greifen
    loestArt18Abs8Aus .keineAutomatisierung = false ∧
    EuLawLean.DSGVO.art22EntscheidungZulaessig
      (zuDsgvoFallArt22 .keineAutomatisierung .keine keineGarantien ohneArt9) = .ja := by
  decide

/-- Eigenständige **AI-Act-Schnittstelle** (Anhang III Nr. 5 Buchst. b, Art. 86 Abs. 3, Art. 113
    Buchst. c Ziff. i idF VO (EU) 2026/1744):
    * **Unabhängigkeit von der CCD2**: Auch außerhalb des CCD2-Anwendungsbereichs (`ccd2Art18Abs8Gilt = false`,
      z. B. Wohnimmobilienkredit oder Kredit > 100 000 EUR) ist ein KI-Kreditwürdigkeitssystem
      nach Anhang III Nr. 5 Buchst. b einschlägig!
    * **Zeitliche Staffelung**: Zwischen CCD2-Geltungsbeginn (`20261120`) und `20271201` gilt
      Kapitel III für Anhang-III-Systeme noch **nicht**; erst ab **2. 12. 2027** (`20271202`)
      greifen Kapitel III Abschnitte 1–3!
    * **Subsidiarität des Art. 86 Abs. 3 AI Act**: Im CCD2-Anwendungsbereich tritt Art. 86 AI Act
      gegenüber Art. 18 Abs. 8 Buchst. a CCD2 zurück (`false`); außerhalb der CCD2 greift er ab
      2. 12. 2027 (`true`).
    * **Ausnahme Finanzbetrugsaufdeckung**: Reine Betrugsaufdeckungs-KI fällt nicht unter
      Anhang III Nr. 5 Buchst. b. -/
theorem ai_act_hochrisiko_unabhaengig_und_stichtag_20271202 :
    -- Außerhalb CCD2 am 20. 11. 2026: Anhang III Nr. 5b trotzdem einschlägig, Kapitel III noch inaktiv
    pruefeAiActKreditwuerdigkeitBezug 20261120 true false false =
      { anhangIIINr5bEinschlaegig := true
        kapitelIIIAnhangIIIAnwendbar := false
        art86SubsidiaerEinschlaegig := false } ∧
    -- Exakte Stichtagskante 1. 12. 2027 vs. 2. 12. 2027 (Art. 113 Buchst. c Ziff. i)
    pruefeAiActKreditwuerdigkeitBezug 20271201 true false false =
      { anhangIIINr5bEinschlaegig := true
        kapitelIIIAnhangIIIAnwendbar := false
        art86SubsidiaerEinschlaegig := false } ∧
    pruefeAiActKreditwuerdigkeitBezug 20271202 true false false =
      { anhangIIINr5bEinschlaegig := true
        kapitelIIIAnhangIIIAnwendbar := true
        art86SubsidiaerEinschlaegig := true } ∧
    -- Art. 86 Abs. 3 Subsidiarität: im CCD2-Bereich verdrängt Art. 18 Abs. 8 Buchst. a CCD2 Art. 86 AI Act!
    pruefeAiActKreditwuerdigkeitBezug 20271202 true false true =
      { anhangIIINr5bEinschlaegig := true
        kapitelIIIAnhangIIIAnwendbar := true
        art86SubsidiaerEinschlaegig := false } ∧
    -- Reine Finanzbetrugsaufdeckung: Ausnahme in Anhang III Nr. 5 Buchst. b
    pruefeAiActKreditwuerdigkeitBezug 20271202 true true false =
      { anhangIIINr5bEinschlaegig := false
        kapitelIIIAnhangIIIAnwendbar := false
        art86SubsidiaerEinschlaegig := false } := by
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
