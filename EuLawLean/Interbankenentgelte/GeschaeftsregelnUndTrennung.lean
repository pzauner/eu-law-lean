import EuLawLean.Interbankenentgelte.GeltungUndObergrenzen

/-!
# Interbankenentgelte-Verordnung (IFReg): Geschäftsregeln, Trennung, Co-Badging, Unblending, HACR und Steering (Art. 6–12 VO (EU) 2015/751 und DelVO (EU) 2018/72)

Rechtsakte:
* Verordnung (EU) 2015/751 vom 29. April 2015 (`32015R0751`, ABl. L 123 vom 19. 5. 2015, S. 1),
  Kapitel III (Art. 6–12) sowie Art. 1 Abs. 4 und Art. 2 Nr. 30–35.
* Delegierte Verordnung (EU) 2018/72 der Kommission vom 4. Oktober 2017 in der konsolidierten
  DE-Fassung **`02018R0072-20180118`** (ABl. L 13 vom 18. 1. 2018, S. 1, i. d. F. der
  DE-Berichtigung **`32018R0072R(01)`**, ABl. L 74 vom 16. 3. 2018, S. 11; in Kraft ab 7. Februar
  2018 gemäß Art. 18) — technische Regulierungsstandards (RTS) nach Art. 7 Abs. 6 zur
  Unabhängigkeit von Kartenzahlverfahren und abwickelnden Stellen hinsichtlich Rechnungslegung,
  Organisation und Entscheidungsverfahren.

Sprachfassungs- und Textbefunde (DE vs. EN `32015R0751` und FR `02015R0751-20150519`):
* **Art. 8 Abs. 6 UAbs. 1 („und“ vs. „or“ / „ou“):** Die deutsche Fassung verbietet automatische
  Mechanismen, „die die Wahl der Zahlungsmarke oder Zahlungsanwendung des Zahlers **und** des
  Zahlungsempfängers ... einschränken“, während EN („by the payer **or** the payee“) und FR
  („par le payeur **ou** le bénéficiaire“) eindeutig disjunktiv bereits die Beschränkung nur einer
  Seite erfassen (modelliert über `LesartArt8Abs6Beschraenkung`).
* **Art. 11 Abs. 3 (veralteter Verweis `V | W1`):** Verweist noch auf die aufgehobene PSD1
  (`RL 2007/64/EG`), rechtlich umgeleitet auf PSD2 (`RL (EU) 2015/2366`, insb. Art. 62 Abs. 3–5)
  über **Art. 114 UAbs. 2** RL (EU) 2015/2366.
* **Redaktionelle DE-Tippfehler (wirkungslos):** Art. 10 Abs. 4 UAbs. 2 („In Falle des
  Versandhandels“), Art. 10 Abs. 5 („eindeutig festzustellen können“) sowie in der konsolidierten
  DelVO-Fassung `02018R0072-20180118` fortbestehend Art. 1 („abwickelnde Stellen“; der frühere
  Tippfehler in Art. 2 Nr. 1 wurde durch `32018R0072R(01)` zu „die Entscheidungen“ berichtigt).

Lesarten:
* `LesartArt8Abs6Beschraenkung`: Kontrastiert die EN/FR-Lesart (disjunktiv: Einschränkung der
  Wahl des Zahlers **oder** des Zahlungsempfängers verboten) mit einer streng kumulativen
  deutschen Wortlautlesart („des Zahlers **und** des Zahlungsempfängers“).

Modelliert:
* **Art. 6 Abs. 1–2:** Verbot territorialer Beschränkungen innerhalb der Union und Verbot
  länderspezifischer Lizenz- oder Zulassungspflichten bei grenzüberschreitender Kartenausgabe oder
  Annahme und Abrechnung (ab `20151209`).
* **Art. 7 Abs. 1–6, Art. 1 Abs. 4 und DelVO (EU) 2018/72:** Befreiung reiner Drei-Parteien-Systeme
  von Art. 7 (Art. 1 Abs. 4 — hingegen volle Bindung gleichgestellter Drei-Parteien-Systeme nach
  Art. 1 Abs. 5, unabhängig von der historischen 3-%-Kapitel-II-Ausnahme!), Unabhängigkeit in
  Rechnungslegung, Organisation und Entscheidungsverfahren, Verbot von Paketpreisen,
  Quersubventionen, Kopplungen und territorialer Diskriminierung, Trennung von Autorisierung und
  Clearing, Interoperabilität sowie die RTS-Kernanforderungen der DelVO (EU) 2018/72 einschl. der
  **12-Monats-Karenzzeit (Cooling-off) für Führungskräfte nach Art. 9 DelVO (EU) 2018/72**
  (`11` vs. `12` Monate).
* **Art. 8 Abs. 1–6 (Co-Badging & POS-Markenwahl):** Verbot von Co-Badging-Hindernissen,
  Verbraucherwahlrecht mit vorvertraglicher Information (Abs. 2), Nichtdiskriminierung, Verbot von
  Fremdtransaktionsentgelten (Abs. 4), diskriminierungsfreies Routing (Abs. 5) sowie die Balance
  am Point of Sale (Abs. 6): zulässige automatische Händler-Vorauswahl bei zwingendem
  Überschreibungsrecht des Zahlers für die vom Händler akzeptierten Kartenkategorien (Verschränkung
  mit Art. 10 Abs. 1).
* **Art. 9 Abs. 1–2 (Entgeltaufschlüsselung / *Unblending*):** Aufgeschlüsselte Händlerentgelte und
  Vertragsangaben nach Kartenart und -marke; Pauschalbündelung nur auf ausdrückliche
  **schriftliche** Bitte bzw. nachträglichen schriftlichen Antrag des Zahlungsempfängers.
* **Art. 10 Abs. 1–5 (Begrenzung der *Honour-All-Cards-Rule* — HACR):** Verbot von *Honour All
  Products* (Abs. 1), enge Rückausnahme für gedeckelte Verbraucherkarten derselben Marke und
  derselben Art (Guthaben-, Debit- oder Kreditkarte, Abs. 2), Fortgeltung von *Honour All Issuers*
  (Abs. 3), Transparenzpflicht des selektiv ablehnenden Händlers am Geschäftseingang **und** an der
  Kasse bzw. im Versandhandel auf Website/App sowie kanalübergreifend **rechtzeitig vor Abschluss
  eines Kaufvertrags** (Abs. 4 Satz 4) und elektronische/optische Kartenidentifizierbarkeit (Abs. 5).
* **Art. 11 Abs. 1–3 (Lenkungsregeln / *Steering*):** Verbot von Anti-Steering-Klauseln und
  Informationsverboten zu Interbanken- und Händlerentgelten, unbeschadet PSD2/VRRL.
* **Art. 12 Abs. 1–2 (Information an den Zahlungsempfänger):** Einzeltransaktionsangaben (Referenz,
  Betrag, gesonderte Ausweisung Händler- und Interbankenentgelt), Zusammenfassung nur mit
  vorheriger ausdrücklicher Zustimmung, periodische Bereitstellung (mindestens einmal pro Monat,
  unverändert speicher- und reproduzierbar).

Nicht modelliert:
* Detailvorschriften der Prozesskostenrechnung (Art. 4 DelVO (EU) 2018/72) und Einzelinhalte des
  Prüfberichts (Art. 6 Abs. 2 DelVO (EU) 2018/72).
-/

namespace EuLawLean.Interbankenentgelte

open EuLawLean

/-- Delegierte Verordnung (EU) 2018/72 (RTS zur Trennung von Kartenzahlverfahren und abwickelnden
    Stellen nach Art. 7 Abs. 6 VO (EU) 2015/751) in der konsolidierten deutschen Fassung
    `02018R0072-20180118` einschl. der DE-Berichtigung `32018R0072R(01)`. -/
def delVo2018_72 : Rechtsakt where
  celex := "02018R0072-20180118"
  kurz := "DelVO (EU) 2018/72"
  titel := "Delegierte Verordnung (EU) 2018/72 (RTS zur Trennung nach Art. 7 Abs. 6 VO (EU) 2015/751)"
  fassung := "Konsolidierte DE-Fassung 02018R0072-20180118 (ABl. L 13 vom 18. 1. 2018, S. 1, i. d. F. der DE-Berichtigung 32018R0072R(01), ABl. L 74 vom 16. 3. 2018, S. 11; in Kraft seit 7. 2. 2018)"

/-- Inkrafttreten der Delegierten Verordnung (EU) 2018/72 (20. Tag nach Veröffentlichung am
    18. 1. 2018 gemäß Art. 18): **7. Februar 2018**. -/
def stichtagInkrafttretenDelVo2018_72 : DatumZahl := 20180207

/-- Mindestkarenzzeit (Cooling-off) für Führungskräfte nach Art. 9 DelVO (EU) 2018/72:
    **mindestens ein Jahr** (`12` volle Monate). -/
def karenzzeitFuehrungskraefteMonateRts : Nat := 12

/-! ## Wörtliche Zitate (`32015R0751` Art. 2 Nr. 31, Art. 6–12 & `02018R0072-20180118` Art. 1, 6, 7, 9, 14, 17) -/

/-- Art. 2 Nr. 31–32: Begriffsbestimmungen „Co-badging“ und „Co-branding“ (DE erfasst allgemein
    „zwei oder mehr Zahlungsmarken oder Zahlungsanwendungen“, deckt sich im Ergebnis mit EN/FR
    „of the same brand / de la même marque“). -/
def art2_nr31_32 : Zitat := zitat "32015R0751" "Art. 2 Nr. 31–32"
  "„Co-badging“ das Aufnehmen von zwei oder mehr Zahlungsmarken oder Zahlungsanwendungen auf \
  dasselbe kartengebundene Zahlungsinstrument; 32. „Co-branding“ das Aufnehmen von mindestens einer \
  Zahlungsmarke und mindestens einer Nicht-Zahlungsmarke auf dasselbe kartengebundene \
  Zahlungsinstrument;"

def art2_nr33_35 : Zitat := zitat "32015R0751" "Art. 2 Nr. 33–35"
  "„Debitkarte“ eine Zahlungsinstrumentenart, die es dem Zahler ermöglicht, \
  Debitkartentransaktionen zu veranlassen, mit Ausnahme von Zahlungsvorgängen mit Guthabenkarten; \
  34. „Kreditkarte“ eine Zahlungsinstrumentenart, die es dem Zahler ermöglicht, \
  Kreditkartentransaktionen zu veranlassen; 35. „Guthabenkarte“ eine Zahlungsinstrumentenart, auf \
  der E-Geld im Sinne von Artikel 2 Nummer 2 der Richtlinie 2009/110/EG gespeichert ist."

def art6_1_2 : Zitat := zitat "32015R0751" "Art. 6 Abs. 1–2"
  "Jede territoriale Beschränkung innerhalb der Union und jede Vorschrift gleicher Wirkung in \
  Lizenzvereinbarungen oder in den Vorschriften von Kartenzahlverfahren für die Ausgabe von \
  Zahlungskarten oder die Annahme und Abrechnung von kartengebundenen Zahlungsvorgängen ist \
  untersagt. (2) Jede Anforderung oder Pflicht, wonach für grenzüberschreitende Tätigkeiten eine \
  länderspezifische Lizenz oder Zulassung eingeholt werden muss, und jede Vorschrift gleicher \
  Wirkung in Lizenzvereinbarungen oder in den Vorschriften von Kartenzahlverfahren für die Ausgabe \
  von Zahlungskarten oder die Annahme und Abrechnung von kartengebundenen Zahlungsvorgängen ist \
  untersagt."

def art7_1 : Zitat := zitat "32015R0751" "Art. 7 Abs. 1"
  "Kartenzahlverfahren und abwickelnde Stellen a) sind hinsichtlich ihrer Rechnungslegung, ihrer \
  Organisation und ihrer Entscheidungsverfahren voneinander unabhängig; b) weisen die Preise für \
  Tätigkeiten des Kartenzahlverfahrens und die Preise für Abwicklungstätigkeiten nicht als \
  Paketpreis aus und nehmen keine Quersubventionen zwischen diesen Tätigkeiten vor; c) \
  gewährleisten, dass ihre Tochterunternehmen und Gesellschafter auf der einen und die Nutzer von \
  Kartenzahlverfahren und andere Vertragspartner auf der anderen Seite gleich behandelt werden und \
  machen die Erbringung ihrer Dienstleistungen nicht in irgendeiner Weise davon abhängig, dass ihr \
  Vertragspartner einen ihrer anderen Dienste akzeptiert."

def art7_3_5 : Zitat := zitat "32015R0751" "Art. 7 Abs. 3–5"
  "Kartenzahlverfahren lassen die Möglichkeit zu, dass Autorisierung und Clearing einzelner \
  kartengebundener Zahlungsvorgänge voneinander getrennt und von unterschiedlichen abwickelnden \
  Stellen abgewickelt werden. (4) Jede territoriale Diskriminierung bei den Abwicklungsvorschriften \
  von Kartenzahlverfahren ist untersagt. (5) Die abwickelnden Stellen in der Union stellen die \
  technische Interoperabilität ihres Systems mit den Systemen anderer abwickelnden Stellen in der \
  Union sicher, indem sie die Normen internationaler oder europäischer Normungsgremien verwenden. \
  Zusätzlich dazu sehen Kartenzahlverfahren davon ab, Geschäftsregeln einzuführen oder anzuwenden, \
  die die Interoperabilität der abwickelnden Stellen in der Union einschränken."

def art8_1_2 : Zitat := zitat "32015R0751" "Art. 8 Abs. 1–2"
  "Jegliche Vorschriften von Kartenzahlverfahren und jegliche in Lizenzvereinbarungen enthaltenen \
  Vorschriften oder Maßnahmen gleicher Wirkung, die einen Emittenten daran hindern, ein \
  kartengebundenes Zahlungsinstrument mit zwei oder mehr unterschiedlichen Zahlungsmarken oder \
  Zahlungsanwendungen (Co-badging) auszustatten, sind untersagt. (2) Geht ein Verbraucher ein \
  Vertragsverhältnis mit einem Zahlungsdienstleister ein, so kann der Verbraucher verlangen, dass \
  er zwei oder mehrere unterschiedliche Zahlungsmarken auf seinem kartengebundenen \
  Zahlungsinstrument erhält, vorausgesetzt sein Zahlungsdienstleister bietet diesen Dienst an. \
  Rechtzeitig vor der Unterzeichnung des Vertrags informiert der Zahlungsdienstleister den \
  Verbraucher in klarer und objektiver Weise über alle verfügbaren Zahlungsmarken und deren \
  Eigenschaften, einschließlich ihrer Funktionsweise, Kosten und Sicherheit."

def art8_4_5 : Zitat := zitat "32015R0751" "Art. 8 Abs. 4–5"
  "Kartenzahlverfahren schreiben kartenausgebenden und abrechnenden Zahlungsdienstleistern für \
  Transaktionen mit einem Gerät, das ihre Zahlungsmarke trägt, aber über ein anderes \
  Kartenzahlverfahren abgewickelt werden, keine Meldepflichten, Entgeltzahlungen oder ähnliche \
  Verpflichtungen gleicher Zielsetzung oder Wirkung vor. (5) Jede Weiterleitungsregel oder Maßnahme \
  gleicher Wirkung, die darauf abzielt, Transaktionen über bestimmte Kanäle oder Prozesse \
  abzuwickeln, sowie alle anderen Technik- und Sicherheitsstandards und -anforderungen, die den \
  Umgang mit kartengebundenen Zahlungsinstrumenten, die zwei oder mehrere unterschiedliche \
  Zahlungsmarken oder Zahlungsanwendungen tragen, betreffen, dürfen keine dieser Marken \
  diskriminieren und sind diskriminierungsfrei anzuwenden."

/-- Art. 8 Abs. 6 — **DE-Sprachabweichung in UAbs. 1:** „des Zahlers **und** des
    Zahlungsempfängers“ statt EN „by the payer **or** the payee“ / FR „par le payeur **ou** le
    bénéficiaire“. -/
def art8_6 : Zitat := zitat "32015R0751" "Art. 8 Abs. 6"
  "Kartenzahlverfahren, Emittenten, Acquirer, abwickelnde Stellen und andere Anbieter von \
  technischen Diensten statten ein Zahlungsinstrument oder eine an der Verkaufsstelle genutzte \
  Ausrüstung nicht mit automatischen Mechanismen, Software oder Vorrichtungen aus, die die Wahl der \
  Zahlungsmarke oder Zahlungsanwendung des Zahlers und des Zahlungsempfängers bei der Verwendung \
  eines mit mehreren Akzeptanzmarken versehenen Zahlungsinstruments (Co-badging) einschränken. Die \
  Zahlungsempfänger behalten die Möglichkeit, in der an der Verkaufsstelle genutzten Ausrüstung \
  automatische Mechanismen zu installieren, die eine Vorauswahl einer bestimmten Zahlungsmarke oder \
  Zahlungsanwendung treffen, allerdings dürfen die Zahlungsempfänger den Zahler nicht daran \
  hindern, sich bei den Kategorien der vom Zahlungsempfänger akzeptierten Karten oder \
  entsprechenden Zahlungsinstrumenten über diese automatische Vorauswahl, die der Zahlungsempfänger \
  in seinen Geräten festgelegt hat, hinwegzusetzen."

def art9_1_2 : Zitat := zitat "32015R0751" "Art. 9 Abs. 1–2"
  "Jeder Acquirer bietet und fakturiert seinem Zahlungsempfänger für die verschiedenen Kartenarten \
  und -marken mit unterschiedlich hohen Interbankenentgelten individuell aufgeschlüsselte \
  Händlerentgelte, es sei denn, die Zahlungsempfänger haben die Acquirer schriftlich um Bündelung \
  der Händlerentgelte gebeten. (2) In ihren Vereinbarungen mit den Zahlungsempfängern nehmen die \
  Acquirer nach Kartenart und -marke individuell aufgeschlüsselte Angaben zur Höhe der \
  Händlerentgelte, Interbankenentgelte und Entgelte des Kartenzahlverfahrens auf, es sei denn, der \
  Zahlungsempfänger stellt in der Folge schriftlich einen anderslautenden Antrag."

def art10_1_3 : Zitat := zitat "32015R0751" "Art. 10 Abs. 1–3"
  "Kartenzahlverfahren und Zahlungsdienstleister sehen von jeder Regel ab, die Zahlungsempfänger, \
  die die von einem Emittenten ausgegebenen kartengebundenen Zahlungsinstrumente akzeptieren, dazu \
  verpflichtet, auch andere kartengebundene Zahlungsinstrumente zu akzeptieren, die im Rahmen \
  desselben Kartenzahlverfahrens ausgegeben wurden. (2) Absatz 1 gilt nicht für \
  verbraucherkartengebundene Zahlungsinstrumente derselben Marke und derselben Art (Guthaben-, \
  Debit- oder Kreditkarte), die Interbankenentgelten nach Kapitel II dieser Verordnung unterliegen. \
  (3) Absatz 1 schließt nicht aus, dass Kartenzahlverfahren und Zahlungsdienstleister vorschreiben \
  können, dass Karten nicht deswegen abgelehnt werden dürfen, weil es sich um bestimmte Emittenten \
  oder Karteninhaber handelt."

def art10_4_5 : Zitat := zitat "32015R0751" "Art. 10 Abs. 4–5"
  "Zahlungsempfänger, die entscheiden, nicht alle Karten oder sonstigen Zahlungsinstrumente eines \
  Kartenzahlverfahrens zu akzeptieren, teilen dies den Verbrauchern klar, unmissverständlich und zu \
  demselben Zeitpunkt mit, zu dem sie die Verbraucher über die Akzeptanz anderer Karten und \
  Zahlungsinstrumente des Kartenzahlverfahrens informieren. Diese Information wird am \
  Geschäftseingang und an der Kasse deutlich sichtbar angezeigt In Falle des Versandhandels ist \
  diese Information auf der Website des Zahlungsempfängers oder einem anderen elektronischen oder \
  mobilen Medium anzuzeigen. Diese Information wird dem Zahler rechtzeitig vor Abschluss eines \
  Kaufvertrags zwischen dem Zahler und dem Zahlungsempfänger zur Verfügung gestellt. (5) Die \
  Emittenten stellen sicher, dass ihre Zahlungsinstrumente elektronisch identifizierbar sind und \
  neu ausgegebene kartengebundene Zahlungsinstrumente auch optisch identifiziert werden können, \
  damit Zahlungsempfänger und Zahler eindeutig festzustellen können, welche Marke und Art von \
  Guthaben-, Debit-, Kredit- oder Firmenkarte der Zahler gewählt hat."

def art11_1_3 : Zitat := zitat "32015R0751" "Art. 11 Abs. 1–3"
  "Lizenzvereinbarungen, Regeln der Kartenzahlverfahren, die von Kartenzahlverfahren angewandt \
  werden, und zwischen Acquirern und Zahlungsempfängern geschlossene Vereinbarungen dürfen keine \
  Regel enthalten, die Zahlungsempfänger daran hindert, Verbrauchern Anreize zur Nutzung eines vom \
  Zahlungsempfänger bevorzugten Zahlungsinstruments zu geben. Unter dieses Verbot fällt auch jede \
  Regel, die es Zahlungsempfängern untersagt, die kartengebundenen Zahlungsinstrumente eines \
  bestimmten Kartenzahlverfahrens gegenüber anderen zu bevorzugen oder zu benachteiligen. (2) \
  Lizenzvereinbarungen, Regeln der Kartenzahlverfahren, die von Kartenzahlverfahren angewandt \
  werden, und zwischen Acquirern und Zahlungsempfängern geschlossene Vereinbarungen dürfen keine \
  Regel enthalten, die Zahlungsempfänger daran hindert, die Zahler über Interbankenentgelte und \
  Händlerentgelte zu informieren. (3) Die Absätze 1 und 2 berühren nicht die Bestimmungen der \
  Richtlinie 2007/64/EG und der Richtlinie 2011/83/EU über Entgelte, Ermäßigungen oder andere \
  Anreize."

def art12_1_2 : Zitat := zitat "32015R0751" "Art. 12 Abs. 1–2"
  "Nach Ausführung eines kartengebundenen Zahlungsvorgangs übermittelt der Zahlungsdienstleister \
  des Zahlungsempfängers diesem die folgenden Angaben: a) die Referenz, die dem Zahlungsempfänger \
  die Identifizierung des kartengebundenen Zahlungsvorgangs ermöglicht; b) den Betrag, der \
  Gegenstand des Zahlungsvorgangs ist, in der Währung, in der die Gutschrift auf dem Zahlungskonto \
  des Zahlungsempfängers erfolgt; c) die Höhe aller etwaigen für den kartengebundenen \
  Zahlungsvorgang zu entrichtenden Entgelte, wobei die Händlerentgelte und das Interbankenentgelt \
  gesondert ausgewiesen werden. Die Angaben nach Unterabsatz 1 können nach Marken, Anwendungen, \
  Zahlungsinstrumentenarten und den für den jeweiligen Zahlungsvorgang geltenden \
  Interbankenentgeltsätzen zusammengefasst werden, wenn der Zahlungsempfänger dem vorab \
  ausdrücklich zugestimmt hat. (2) Verträge zwischen Acquirern und Zahlungsempfängern dürfen eine \
  Klausel enthalten, wonach die Angaben nach Absatz 1 Unterabsatz 1 regelmäßig, mindestens aber \
  einmal im Monat, nach einem vereinbarten Verfahren so zu übermitteln oder bereitzustellen sind, \
  dass die Zahlungsempfänger sie unverändert speichern und reproduzieren können."

def rts_art1_zitat : Zitat := zitat "02018R0072-20180118" "Art. 1"
  "In dieser Verordnung werden die Anforderungen festgelegt, die von Kartenzahlverfahren und \
  abwickelnde Stellen zur Gewährleistung der Anwendung des Artikels 7 Absatz 1 Buchstabe a der \
  Verordnung (EU) 2015/751 zu erfüllen sind."

def rts_art6_3_zitat : Zitat := zitat "02018R0072-20180118" "Art. 6 Abs. 3"
  "Die Finanzinformationen gemäß den Artikeln 3, 4 und 5 werden dem in Absatz 1 genannten Prüfer \
  jährlich vorgelegt und den zuständigen Behörden zusammen mit dem Prüfbericht auf Antrag in \
  vollem Umfang zur Verfügung gestellt."

def rts_art7_8_zitat : Zitat := zitat "02018R0072-20180118" "Art. 7"
  "Kartenzahlverfahren und abwickelnde Stellen, bei denen es sich nicht um separate juristische \
  Personen handelt, werden als zwei getrennte interne Geschäftsbereiche organisiert."

def rts_art9_zitat : Zitat := zitat "02018R0072-20180118" "Art. 9"
  "Führungskräfte von Kartenzahlverfahren oder entsprechenden Geschäftsbereichen dürfen nicht \
  gleichzeitig Führungskräfte von abwickelnden Stellen oder entsprechenden Geschäftsbereichen sein \
  und müssen unabhängig handeln. Führungskräfte von Kartenzahlverfahren oder entsprechenden \
  Geschäftsbereichen dürfen nach Ende ihrer Tätigkeit für diese Stelle mindestens ein Jahr lang \
  nicht für abwickelnde Stellen oder entsprechende Geschäftsbereiche tätig werden, und umgekehrt."

def rts_art14_zitat : Zitat := zitat "02018R0072-20180118" "Art. 14"
  "Sensible Informationen, die entweder dem Kartenzahlverfahren oder der abwickelnden Stelle einen \
  Wettbewerbsvorteil verschaffen, dürfen von Kartenzahlverfahren und abwickelnden Stellen nicht \
  ausgetauscht werden, wenn diese Informationen anderen Wettbewerbern nicht zur Verfügung gestellt \
  werden."

def rts_art17_1_zitat : Zitat := zitat "02018R0072-20180118" "Art. 17 Abs. 1"
  "Kartenzahlverfahren und abwickelnde Stellen verfügen über getrennte jährliche Geschäftspläne, in \
  denen die Mittelausstattung einschließlich Investitions- und Betriebsaufwendungen sowie etwaige \
  Befugnisübertragungen für die Tätigung dieser Ausgaben festgelegt sind, und die ihrem jeweiligen \
  Leitungsorgan oder gegebenenfalls dem Leitungsorgan gemäß Artikel 16 zur Genehmigung vorgelegt \
  werden."

/-! ## Lizenzvergabe und Verbot territorialer Beschränkungen (Art. 6) -/

/-- Art einer Lizenz- oder Verfahrensregel für die Prüfung nach Art. 6 Abs. 1–2. -/
inductive LizenzKlauselArt6 where
  /-- Keine territoriale oder länderspezifische Beschränkung. -/
  | keineBeschraenkung
  /-- Art. 6 Abs. 1: Territoriale Beschränkung innerhalb der Union (z. B. Bindung des Acquirers
      an Händler im eigenen Mitgliedstaat) oder Vorschrift gleicher Wirkung. -/
  | territorialeBeschraenkungInnerhalbUnion
  /-- Art. 6 Abs. 2: Anforderung einer länderspezifischen Lizenz oder Zulassung für
      grenzüberschreitende Ausgabe oder Annahme und Abrechnung. -/
  | laenderspezifischeLizenzpflichtGrenzueberschreitend
  /-- Territoriale Beschränkung ausschließlich außerhalb der Union (Drittstaaten — nicht von
      Art. 6 Abs. 1 „innerhalb der Union“ erfasst). -/
  | nurDrittstaatenBeschraenkung
  /-- Ob eine Maßnahme „gleiche Wirkung“ entfaltet, ist tatsächlich ungeklärt (`→ .offen`). -/
  | gleicheWirkungUngeklaert
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–2 i. V. m. Art. 18 Abs. 2 (ab `20151209`): Ist die Klausel in einer
    Lizenzvereinbarung oder in Verfahrensregeln **untersagt**? -/
def lizenzKlauselVerbotenArt6 (stichtag : DatumZahl) (k : LizenzKlauselArt6) : Ergebnis :=
  if stichtag < stichtagKapitelIIUndArt6_12 then
    .nein
  else
    match k with
    | .keineBeschraenkung | .nurDrittstaatenBeschraenkung => .nein
    | .territorialeBeschraenkungInnerhalbUnion
    | .laenderspezifischeLizenzpflichtGrenzueberschreitend => .ja
    | .gleicheWirkungUngeklaert => .offen

/-! ## Trennung von Kartenzahlverfahren und abwickelnden Stellen (Art. 7, Art. 1 Abs. 4 & DelVO (EU) 2018/72) -/

/-- Prüft nach Art. 1 Abs. 4–5 und Art. 18 Abs. 2 (ab `20160609`), ob ein Kartenzahlverfahren der
    **Trennungspflicht des Art. 7** unterliegt.
    * **Echte Drei-Parteien-Systeme** sind nach Art. 1 Abs. 4 ausdrücklich von Art. 7 ausgenommen.
    * **Gleichgestellte Drei-Parteien-Systeme** (Art. 1 Abs. 5 Satz 1, Art. 2 Nr. 18 Satz 2)
      gelten als Vier-Parteien-Systeme und unterliegen daher Art. 7 — die befristete
      3-%-Ausnahme des Art. 1 Abs. 5 Satz 2 galt ausschließlich für **Kapitel II**, nicht für Art. 7! -/
def art7TrennungAnwendbar (l : LesartDreiParteienGleichstellung) (stichtag : DatumZahl)
    (verfahren : KartenzahlverfahrenTyp) : Bool :=
  stichtag ≥ stichtagArt7Bis10 && giltAlsVierParteienVerfahren l verfahren

/-- Kernanforderungen der Trennung nach Art. 7 Abs. 1, 3–5 und der DelVO (EU) 2018/72. -/
structure TrennungPruefungArt7 where
  /-- Art. 7 Abs. 1 Buchst. a & DelVO 2018/72 Art. 3–6: Getrennte GuV / Finanzinformationen mit
      jährlicher Prüfung durch unabhängigen Prüfer. -/
  rechnungslegungUnabhaengig : Option Bool
  /-- Art. 7 Abs. 1 Buchst. a & DelVO 2018/72 Art. 7–8, 10–11, 14–15: Funktionelle Trennung
      (mindestens getrennte interne Geschäftsbereiche), getrennte Geschäftsräume, unterschiedliches
      Personal, entkoppelte Vergütung, kein Austausch sensibler Informationen, Verhaltenskodex bei
      Konzernzugehörigkeit. -/
  organisationUnabhaengig : Option Bool
  /-- Art. 7 Abs. 1 Buchst. a & DelVO 2018/72 Art. 16–17: Unabhängige Entscheidungsverfahren,
      Interessenkonfliktregeln der Leitungsorgane und getrennte jährliche Geschäftspläne. -/
  entscheidungsverfahrenUnabhaengig : Option Bool
  /-- DelVO (EU) 2018/72 Art. 9: Gleichzeitige Führungstätigkeit in Kartenzahlverfahren und
      abwickelnder Stelle ausgeschlossen (`false` = kein Doppelmandat) UND bei Wechsel einer
      Führungskraft vergangene volle Monate seit Tätigkeitsende (`none` = kein Wechsel;
      `some m` erfordert `m ≥ 12` Monate Karenzzeit!). -/
  fuehrungskraftDoppelmandat : Bool
  fuehrungskraftWechselKarenzMonate : Option Nat
  /-- Art. 7 Abs. 1 Buchst. b: Keine Paketpreise und keine Quersubventionen. -/
  keinePaketpreiseUndQuersubvention : Option Bool
  /-- Art. 7 Abs. 1 Buchst. c: Gleichbehandlung und kein Kopplungszwang. -/
  gleichbehandlungUndKeinKopplungszwang : Option Bool
  /-- Art. 7 Abs. 3: Trennung von Autorisierung und Clearing durch unterschiedliche abwickelnde
      Stellen zugelassen. -/
  autorisierungUndClearingTrennbar : Bool
  /-- Art. 7 Abs. 4: Keine territoriale Diskriminierung in Abwicklungsvorschriften. -/
  keineTerritorialeDiskriminierung : Bool
  /-- Art. 7 Abs. 5: Technische Interoperabilität nach internationalen oder europäischen Normen
      und keine interoperabilitätsbeschränkenden Geschäftsregeln. -/
  interoperabilitaetGewaehrleistet : Option Bool
deriving DecidableEq, Repr

/-- DelVO (EU) 2018/72 Art. 9: Ist die Unabhängigkeit der Führungskräfte einschließlich der
    **12-Monats-Karenzzeit (Cooling-off)** beim Wechsel zwischen Kartenzahlverfahren und
    abwickelnder Stelle gewahrt? -/
def fuehrungskraefteUnabhaengigRtsArt9 (doppelmandat : Bool)
    (wechselKarenzMonate : Option Nat) : Bool :=
  !doppelmandat &&
    match wechselKarenzMonate with
    | none => true
    | some monate => monate ≥ karenzzeitFuehrungskraefteMonateRts

/-- Art. 7 Abs. 1, 3–5 i. V. m. DelVO (EU) 2018/72: Ist die Trennung zwischen Kartenzahlverfahren
    und abwickelnder Stelle rechtskonform?
    * Ist Art. 7 nicht anwendbar (z. B. echtes Drei-Parteien-System nach Art. 1 Abs. 4), besteht
      keine Trennungspflicht nach Art. 7 → `.ja`.
    * Ab `20180207` (Inkrafttreten DelVO (EU) 2018/72) wird die 12-Monats-Karenzzeit des Art. 9
      zwingend mitgeprüft. -/
def trennungKonformArt7 (l : LesartDreiParteienGleichstellung) (stichtag : DatumZahl)
    (verfahren : KartenzahlverfahrenTyp) (p : TrennungPruefungArt7) : Ergebnis :=
  if !art7TrennungAnwendbar l stichtag verfahren then
    .ja
  else
    let rtsFuehrungOk : Bool :=
      if stichtag ≥ stichtagInkrafttretenDelVo2018_72 then
        fuehrungskraefteUnabhaengigRtsArt9 p.fuehrungskraftDoppelmandat
          p.fuehrungskraftWechselKarenzMonate
      else
        !p.fuehrungskraftDoppelmandat
    let fixeKriterien : Ergebnis :=
      vonBool (rtsFuehrungOk && p.autorisierungUndClearingTrennbar &&
        p.keineTerritorialeDiskriminierung)
    ergebnisUnd fixeKriterien
      (ergebnisUnd (vonOption p.rechnungslegungUnabhaengig)
        (ergebnisUnd (vonOption p.organisationUnabhaengig)
          (ergebnisUnd (vonOption p.entscheidungsverfahrenUnabhaengig)
            (ergebnisUnd (vonOption p.keinePaketpreiseUndQuersubvention)
              (ergebnisUnd (vonOption p.gleichbehandlungUndKeinKopplungszwang)
                (vonOption p.interoperabilitaetGewaehrleistet))))))

/-! ## Co-Badging und Wahl der Zahlungsmarke oder Zahlungsanwendung (Art. 8 & Art. 2 Nr. 31) -/

/-- Ausstattung eines kartengebundenen Zahlungsinstruments mit Marken und Anwendungen. -/
inductive CoBadgingKonstellation where
  /-- Nur eine Zahlungsmarke und eine Zahlungsanwendung. -/
  | einzelneMarkeUndAnwendung
  /-- Zwei oder mehr unterschiedliche Zahlungsmarken (z. B. girocard + Visa/Mastercard). -/
  | zweiUnterschiedlicheMarken
  /-- Zwei oder mehr Zahlungsanwendungen derselben Zahlungsmarke (z. B. Debit- und
      Kredit-Anwendung derselben Marke auf einer Kombikarte). -/
  | zweiAnwendungenDerselbenMarke
deriving DecidableEq, Repr

/-- Prüft nach Art. 2 Nr. 31, ob ein Co-Badging-Instrument vorliegt (zwei oder mehr Zahlungsmarken
    oder Zahlungsanwendungen — sowohl DE als auch EN/FR erfassen zwei Zahlungsanwendungen
    derselben Marke). -/
def istCoBadgingInstrumentArt2Nr31 : CoBadgingKonstellation → Bool
  | .einzelneMarkeUndAnwendung => false
  | .zweiUnterschiedlicheMarken => true
  | .zweiAnwendungenDerselbenMarke => true

/-- Explizite Lesarten zur **DE-Sprachabweichung in Art. 8 Abs. 6 UAbs. 1** („des Zahlers **und**
    des Zahlungsempfängers“ vs. EN „by the payer **or** the payee“ / FR „par le payeur **ou** le
    bénéficiaire“). -/
inductive LesartArt8Abs6Beschraenkung where
  | enFrZahlerOderEmpfaenger
  | deWortlautZahlerUndEmpfaenger
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Markenwahl am Point of Sale bei Co-Badging nach Art. 8 Abs. 6
    (einschließlich Verschränkung mit der selektiven Kartenakzeptanz nach Art. 10 Abs. 1). -/
structure PosMarkenwahlAnfrageArt8Abs6 where
  /-- Stichtag (Art. 8 gilt ab `20160609`, Art. 18 Abs. 2). -/
  stichtag : DatumZahl
  /-- Ausstattung des Zahlungsinstruments (Co-Badging nach Art. 2 Nr. 31). -/
  coBadging : CoBadgingKonstellation
  /-- Art. 8 Abs. 6 UAbs. 1: Hat ein System, Emittent, Acquirer, Abwickler oder technischer
      Dienstleister einen automatischen Mechanismus eingebaut, der die Wahl des **Zahlers**
      einschränkt? -/
  drittAnbieterSchraenktZahlerEin : Bool
  /-- Art. 8 Abs. 6 UAbs. 1: Hat ein solcher Akteur einen automatischen Mechanismus eingebaut, der
      die Wahl des **Zahlungsempfängers** einschränkt? -/
  drittAnbieterSchraenktEmpfaengerEin : Bool
  /-- Art. 8 Abs. 6 UAbs. 2: Hat der Zahlungsempfänger im POS-Terminal eine automatische
      **Vorauswahl** einer bestimmten Zahlungsmarke oder -anwendung installiert? (Grundsätzlich erlaubt!) -/
  empfaengerSetztVorauswahl : Bool
  /-- Art. 8 Abs. 6 UAbs. 2: Hindert der Zahlungsempfänger den Zahler daran, diese automatische
      Vorauswahl am POS zu **überschreiben**? -/
  empfaengerHindertZahlerAmUeberschreiben : Bool
  /-- Art. 8 Abs. 6 UAbs. 2 i. V. m. Art. 10 Abs. 1: Gehört die vom Zahler gewünschte alternative
      Marke/Kategorie zu den **vom Zahlungsempfänger akzeptierten** Kartenkategorien?
      (Nur für akzeptierte Kategorien besteht das Überschreibungsrecht!) -/
  gewuenschteKategorieVomEmpfaengerAkzeptiert : Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 6 UAbs. 1: Verstößt ein automatischer Mechanismus von System, Emittent, Acquirer,
    Abwickler oder Technikdienstleister gegen das Beschränkungsverbot? -/
def drittMechanismusVerstoesstGegenArt8Abs6 (lAbs6 : LesartArt8Abs6Beschraenkung)
    (a : PosMarkenwahlAnfrageArt8Abs6) : Bool :=
  if a.stichtag < stichtagArt7Bis10 || !istCoBadgingInstrumentArt2Nr31 a.coBadging then
    false
  else
    match lAbs6 with
    | .enFrZahlerOderEmpfaenger =>
      a.drittAnbieterSchraenktZahlerEin || a.drittAnbieterSchraenktEmpfaengerEin
    | .deWortlautZahlerUndEmpfaenger =>
      a.drittAnbieterSchraenktZahlerEin && a.drittAnbieterSchraenktEmpfaengerEin

/-- Art. 8 Abs. 6 UAbs. 2: Ist das Verhalten des **Zahlungsempfängers** am Point of Sale (Vorauswahl
    vs. Überschreibungsrecht des Zahlers) mit Art. 8 Abs. 6 UAbs. 2 vereinbar?
    * Eine bloße automatische Vorauswahl durch den Zahlungsempfänger ist ausdrücklich zulässig!
    * Ein Verstoß liegt erst vor, wenn der Zahlungsempfänger den Zahler daran hindert, die
      Vorauswahl zugunsten einer **vom Zahlungsempfänger akzeptierten** Kartenkategorie zu
      überschreiben. -/
def empfaengerPosVorauswahlKonformArt8Abs6 (a : PosMarkenwahlAnfrageArt8Abs6) : Bool :=
  if a.stichtag < stichtagArt7Bis10 || !istCoBadgingInstrumentArt2Nr31 a.coBadging then
    true
  else if !a.empfaengerSetztVorauswahl then
    true
  else if a.empfaengerHindertZahlerAmUeberschreiben && a.gewuenschteKategorieVomEmpfaengerAkzeptiert then
    false
  else
    true

/-- Art. 8 Abs. 2: Besteht ein Anspruch des Verbrauchers auf Co-Badging bei Vertragsschluss und
    wurde die vorvertragliche Informationspflicht über alle verfügbaren Marken (Funktionsweise,
    Kosten, Sicherheit) erfüllt? -/
structure VerbraucherCoBadgingAnfrageArt8Abs2 where
  stichtag : DatumZahl
  istVerbraucher : Bool
  zdlBietetCoBadgingAn : Bool
  vorvertraglicheInfoKlarUndObjektiv : Option Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 2 Satz 1: Kann der Verbraucher bei Vertragsschluss zwei oder mehrere Zahlungsmarken
    verlangen? (Nur für Verbraucher und nur, sofern der ZDL diesen Dienst anbietet.) -/
def verbraucherKannCoBadgingVerlangenArt8Abs2 (a : VerbraucherCoBadgingAnfrageArt8Abs2) : Bool :=
  a.stichtag ≥ stichtagArt7Bis10 && a.istVerbraucher && a.zdlBietetCoBadgingAn

/-- Art. 8 Abs. 2 Satz 2: Hat der ZDL seine vorvertragliche Informationspflicht erfüllt? -/
def vorvertraglicheInfoKonformArt8Abs2 (a : VerbraucherCoBadgingAnfrageArt8Abs2) : Ergebnis :=
  if a.stichtag < stichtagArt7Bis10 || !a.istVerbraucher then
    .ja
  else
    vonOption a.vorvertraglicheInfoKlarUndObjektiv

/-! ## Entgeltaufschlüsselung / Unblending (Art. 9) -/

/-- Sachverhalt zur Entgeltaufschlüsselung (Unblending) nach Art. 9 Abs. 1–2. -/
structure UnblendingAnfrageArt9 where
  stichtag : DatumZahl
  /-- Weisen die verschiedenen Kartenarten und -marken unterschiedlich hohe Interbankenentgelte auf? -/
  unterschiedlicheInterbankenentgelte : Bool
  /-- Bietet und fakturiert der Acquirer individuell aufgeschlüsselte Händlerentgelte (Abs. 1)? -/
  individuellAufgeschluesseltAngebotenUndFakturiert : Bool
  /-- Hat der Zahlungsempfänger den Acquirer **schriftlich** um Bündelung (*blended merchant
      service charges*) gebeten (Abs. 1)? (Bloß mündliche oder formularmäßige Zustimmung ohne
      schriftliche Bitte genügt nicht!) -/
  schriftlicheBitteUmBuendelung : Bool
  /-- Enthält der Vertrag nach Kartenart und -marke individuell aufgeschlüsselte Angaben zu
      Händler-, Interbanken- und Systementgelten (Abs. 2)? -/
  vertragMitAufgeschluesseltenAngaben : Bool
  /-- Hat der Zahlungsempfänger in der Folge **schriftlich** einen anderslautenden Antrag
      gestellt (Abs. 2)? -/
  nachtraeglicherSchriftlicherAnderslautenderAntrag : Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1: Ist die Fakturierung der Händlerentgelte durch den Acquirer konform? -/
def fakturierungKonformArt9Abs1 (a : UnblendingAnfrageArt9) : Bool :=
  if a.stichtag < stichtagArt7Bis10 || !a.unterschiedlicheInterbankenentgelte then
    true
  else
    a.individuellAufgeschluesseltAngebotenUndFakturiert || a.schriftlicheBitteUmBuendelung

/-- Art. 9 Abs. 2: Sind die vertraglichen Entgeltangaben des Acquirers konform? -/
def vertragsangabenKonformArt9Abs2 (a : UnblendingAnfrageArt9) : Bool :=
  if a.stichtag < stichtagArt7Bis10 then
    true
  else
    a.vertragMitAufgeschluesseltenAngaben || a.nachtraeglicherSchriftlicherAnderslautenderAntrag

/-! ## Begrenzung der Honour-All-Cards-Rule (Art. 10) -/

/-- Kartenart im Sinne von Art. 10 Abs. 2 und Art. 2 Nr. 33–35 (ausdrückliche Dreiteilung für
    Verbraucherkarten plus Firmenkarte). -/
inductive KartenArtArt10 where
  /-- Art. 2 Nr. 35: Guthabenkarte (E-Geld-Prepaid). -/
  | verbraucherGuthabenkarte
  /-- Art. 2 Nr. 33: Debitkarte (ohne Guthabenkarten). -/
  | verbraucherDebitkarte
  /-- Art. 2 Nr. 34: Kreditkarte. -/
  | verbraucherKreditkarte
  /-- Art. 2 Nr. 6: Firmenkarte (nie von Art. 10 Abs. 2 erfasst!). -/
  | firmenkarte
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer **Honour-All-Cards-Verpflichtung** nach Art. 10 Abs. 1–3. -/
structure HacrRegelAnfrageArt10 where
  stichtag : DatumZahl
  /-- Akzeptierte Zahlungsmarke (z. B. `"Visa"`, `"Mastercard"`). -/
  akzeptierteMarke : String
  /-- Akzeptierte Kartenart (z. B. Verbraucherdebitkarte). -/
  akzeptierteKartenArt : KartenArtArt10
  /-- Marke der weiteren Karte, deren Akzeptanz das Kartenzahlverfahren/ZDL vorschreiben will. -/
  weitereKarteMarke : String
  /-- Kartenart der weiteren Karte. -/
  weitereKartenArt : KartenArtArt10
  /-- Unterliegt die weitere Karte den Interbankenentgelten nach **Kapitel II** (Art. 10 Abs. 2)?
      (`false` z. B. bei Firmenkarten, echten Drei-Parteien-Karten oder Drittlands-Karten;
      `none → .offen`.) -/
  weitereKarteUnterliegtKapitelII : Option Bool
  /-- Betrifft die Klausel lediglich das Verbot, Karten wegen der **Identität des Emittenten oder
      des Karteninhabers** abzulehnen (*Honour All Issuers*, Art. 10 Abs. 3)? -/
  nurVerbotAblehnungWegenEmittentOderInhaber : Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 1–3: Darf ein Kartenzahlverfahren oder Zahlungsdienstleister den Zahlungsempfänger
    zur Akzeptanz der weiteren Karte **verpflichten** (zulässige HACR = `.ja`, verbotene
    *Honour-All-Products*-Regel = `.nein`)?
    * Art. 10 Abs. 3 (*Honour All Issuers*): stets zulässig (`.ja`).
    * Art. 10 Abs. 2 (enge Rückausnahme): zulässig **nur**, wenn kumulativ
      (1) Verbraucherkarte (keine Firmenkarte),
      (2) dieselbe Zahlungsmarke,
      (3) dieselbe Kartenart (Guthaben-, Debit- **oder** Kreditkarte — streng getrennt!), UND
      (4) Unterwerfung unter die Interbankenentgelt-Obergrenzen des Kapitels II! -/
def hacrVerpflichtungZulaessigArt10 (a : HacrRegelAnfrageArt10) : Ergebnis :=
  if a.stichtag < stichtagArt7Bis10 then
    .ja
  else if a.nurVerbotAblehnungWegenEmittentOderInhaber then
    .ja
  else if a.weitereKartenArt == .firmenkarte then
    .nein
  else if a.akzeptierteMarke != a.weitereKarteMarke ||
      a.akzeptierteKartenArt != a.weitereKartenArt then
    .nein
  else
    vonOption a.weitereKarteUnterliegtKapitelII

/-- Vertriebskanal für die Transparenzpflicht des selektiv ablehnenden Zahlungsempfängers nach
    Art. 10 Abs. 4 Sätze 2–3. -/
inductive VertriebskanalArt10Abs4 where
  /-- Stationärer Handel (Art. 10 Abs. 4 Satz 2): Anzeige muss deutlich sichtbar **am
      Geschäftseingang UND an der Kasse** erfolgen. -/
  | stationaer (amEingangSichtbar anDerKasseSichtbar : Bool)
  /-- Versandhandel / E-Commerce (Art. 10 Abs. 4 Satz 3): Anzeige auf der Website oder einem
      anderen elektronischen oder mobilen Medium. -/
  | versandhandel (aufWebsiteOderAppAngezeigt : Bool)
deriving DecidableEq, Repr

/-- Sachverhalt zur Transparenzpflicht nach Art. 10 Abs. 4 bei selektiver Kartenakzeptanz. -/
structure AblehnungsTransparenzAnfrageArt10Abs4 where
  stichtag : DatumZahl
  /-- Lehnt der Zahlungsempfänger bestimmte Karten eines von ihm teilweise akzeptierten
      Kartenzahlverfahrens ab? -/
  lehntEinzelneKartenDesVerfahrensAb : Bool
  /-- Abs. 4 Satz 1: Erfolgt die Mitteilung klar, unmissverständlich und gleichzeitig mit der
      Akzeptanzinformation? -/
  klarUnmissverstaendlichUndGleichzeitig : Option Bool
  /-- Abs. 4 Sätze 2–3: Spezifische Platzierungsanforderung je Vertriebskanal. -/
  kanal : VertriebskanalArt10Abs4
  /-- Abs. 4 Satz 4 (gilt kanalübergreifend für stationären Handel **und** Versandhandel!):
      Wird diese Information dem Zahler rechtzeitig vor Abschluss eines Kaufvertrags zwischen dem
      Zahler und dem Zahlungsempfänger zur Verfügung gestellt? -/
  rechtzeitigVorVertragsschluss : Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 4: Erfüllt der selektiv ablehnende Zahlungsempfänger seine Hinweispflicht gegenüber
    Verbrauchern bzw. Zahlern (einschließlich der kanalübergreifenden Zeitanforderung „rechtzeitig
    vor Abschluss eines Kaufvertrags“ nach Satz 4)? -/
def ablehnungsTransparenzKonformArt10Abs4 (a : AblehnungsTransparenzAnfrageArt10Abs4) : Ergebnis :=
  if a.stichtag < stichtagArt7Bis10 || !a.lehntEinzelneKartenDesVerfahrensAb then
    .ja
  else
    let kanalOk : Bool :=
      match a.kanal with
      | .stationaer eingang kasse => eingang && kasse
      | .versandhandel website => website
    ergebnisUnd (vonBool (kanalOk && a.rechtzeitigVorVertragsschluss))
      (vonOption a.klarUnmissverstaendlichUndGleichzeitig)

/-- Art. 10 Abs. 5: Erfüllt der Emittent die Identifizierbarkeitspflicht für ein kartengebundenes
    Zahlungsinstrument? (Elektronisch stets erforderlich; optisch zusätzlich bei neu ausgegebenen
    Instrumenten.) -/
def kartenIdentifizierbarkeitKonformArt10Abs5 (stichtag : DatumZahl)
    (neuAusgegeben elektronischIdentifizierbar optischIdentifizierbar : Bool) : Bool :=
  if stichtag < stichtagArt7Bis10 then
    true
  else
    elektronischIdentifizierbar && (!neuAusgegeben || optischIdentifizierbar)

/-! ## Lenkungsregeln / Steering (Art. 11) und Transaktionsinformation an den Zahlungsempfänger (Art. 12) -/

/-- Art einer vertraglichen oder Verfahrensklausel im Rahmen von Art. 11 Abs. 1–2. -/
inductive SteeringKlauselArt11 where
  /-- Keine Lenkungs- oder Informationsbeschränkung. -/
  | keineBeschraenkung
  /-- Art. 11 Abs. 1 Satz 1: Klausel hindert den Zahlungsempfänger daran, Verbrauchern Anreize zur
      Nutzung eines bevorzugten Zahlungsinstruments zu geben. -/
  | verbotAnreizeFuerBevorzugtesInstrument
  /-- Art. 11 Abs. 1 Satz 2: Klausel untersagt, Karten eines Verfahrens gegenüber anderen zu
      bevorzugen oder zu benachteiligen. -/
  | verbotBevorzugungOderBenachteiligungVerfahren
  /-- Art. 11 Abs. 2: Klausel hindert den Zahlungsempfänger daran, Zahler über Interbankenentgelte
      und Händlerentgelte zu informieren. -/
  | verbotEntgeltInformationAnZahler
deriving DecidableEq, Repr

/-- Art. 11 Abs. 1–2 i. V. m. Art. 18 Abs. 2 (gilt bereits ab **8. Juni 2015**, `20150608`!):
    Ist die Anti-Steering-Klausel in Lizenzvereinbarungen, Verfahrensregeln oder Acquiring-Verträgen
    **verboten**? (Unbeschadet PSD2/VRRL über Aufschläge, Art. 11 Abs. 3.) -/
def antiSteeringKlauselVerbotenArt11 (stichtag : DatumZahl) (k : SteeringKlauselArt11) : Bool :=
  stichtag ≥ stichtagInkrafttreten && k != .keineBeschraenkung

/-- Gregorianische Schaltjahrregel zur Kalenderdatum-Validierung für periodische
    Bereitstellungsdaten nach Art. 12 Abs. 2. -/
def istSchaltjahr (jahr : Nat) : Bool :=
  (jahr % 4 == 0 && jahr % 100 != 0) || jahr % 400 == 0

/-- Anzahl der Kalendertage eines Monats (`1..12`) im gegebenen Jahr. -/
def tageImKalendermonat (jahr monat : Nat) : Nat :=
  match monat with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if istSchaltjahr jahr then 29 else 28
  | _ => 0

/-- Prüft, ob eine `DatumZahl` (`YYYYMMDD`) ein gültiges gregorianisches Kalenderdatum ist. -/
def istGueltigesKalenderdatum (d : DatumZahl) : Bool :=
  let jahr := d / 10000
  let monat := (d / 100) % 100
  let tag := d % 100
  1 ≤ monat && monat ≤ 12 && 1 ≤ tag && tag ≤ tageImKalendermonat jahr monat

/-- Fortlaufender Kalendermonatsindex (`jahr * 12 + monat`), um Monats- und Jahreswechsel exakt
    zu berechnen. -/
def kalendermonatIndex (d : DatumZahl) : Nat :=
  (d / 10000) * 12 + ((d / 100) % 100)

/-- **Art. 12 Abs. 2 („regelmäßig, mindestens aber einmal im Monat“):**
    Prüft kalendermonatlich anhand zweier aufeinanderfolgender Bereitstellungsdaten
    (`vorherigeBereitstellungDatum` → `aktuelleBereitstellungDatum`), dass beide Daten gültige
    Kalenderdaten sind, zeitlich fortschreiten (`vorherige < aktuelle`) und kein voller
    Kalendermonat übersprungen wird (`kalendermonatIndex aktuelle - kalendermonatIndex vorherige ≤ 1`).
    Dadurch werden tägliche, wöchentliche und monatliche Zyklen (z. B. `20250131 → 20250228`,
    `20250101 → 20250228`, `20250115 → 20250215`, `20251231 → 20260131`) anerkannt, während das
    Überspringen eines ganzen Monats trotz `≤ 31` Tagen Abstand (z. B. `20250131 → 20250303`,
    Februar komplett ausgelassen) zuverlässig als unzulässig (`false`) erkannt wird. -/
def mindestensEinmalImMonatKalendarisch
    (vorherigeBereitstellungDatum aktuelleBereitstellungDatum : DatumZahl) : Bool :=
  istGueltigesKalenderdatum vorherigeBereitstellungDatum &&
    istGueltigesKalenderdatum aktuelleBereitstellungDatum &&
    vorherigeBereitstellungDatum < aktuelleBereitstellungDatum &&
    kalendermonatIndex aktuelleBereitstellungDatum -
      kalendermonatIndex vorherigeBereitstellungDatum ≤ 1

/-- Sachverhalt zur Einzeltransaktions-Informationspflicht des Acquirers gegenüber dem
    Zahlungsempfänger nach Art. 12 Abs. 1–2 (gilt ab `20151209`). -/
structure AcquirerInfoAnfrageArt12 where
  stichtag : DatumZahl
  /-- Abs. 1 Buchst. a: Referenz zur Identifizierung des Zahlungsvorgangs enthalten? -/
  referenzEnthalten : Bool
  /-- Abs. 1 Buchst. b: Betrag in der Gutschriftswährung des Empfängerkontos enthalten? -/
  betragInGutschriftswaehrung : Bool
  /-- Abs. 1 Buchst. c: Höhe aller Entgelte mit **gesonderter Ausweisung** von Händlerentgelt und
      Interbankenentgelt enthalten? -/
  haendlerUndInterbankenentgeltGesondert : Bool
  /-- Abs. 1 UAbs. 2: Werden die Angaben nach Marken/Anwendungen/Arten/Sätzen zusammengefasst? -/
  angabenZusammengefasst : Bool
  /-- Abs. 1 UAbs. 2: Hat der Zahlungsempfänger der Zusammenfassung **vorab ausdrücklich**
      zugestimmt? -/
  vorherigeAusdruecklicheZustimmungZusammenfassung : Bool
  /-- Abs. 2: Erfolgt die Übermittlung periodisch statt nach jeder Einzeltransaktion? -/
  periodischeBereitstellung : Bool
  /-- Abs. 2: Vertraglich vereinbart, regelmäßig und **mindestens aber einmal im Monat**
      (geprüft über `vorherigeBereitstellungDatum` → `aktuelleBereitstellungDatum` mittels
      `mindestensEinmalImMonatKalendarisch`) sowie unverändert speicher- und reproduzierbar? -/
  periodischVertraglichVereinbart : Bool
  vorherigeBereitstellungDatum : DatumZahl
  aktuelleBereitstellungDatum : DatumZahl
  unveraendertSpeicherUndReproduzierbar : Bool
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1–2: Erfüllt der Zahlungsdienstleister des Zahlungsempfängers (Acquirer) seine
    Informationspflicht nach Ausführung kartengebundener Zahlungsvorgänge? -/
def acquirerInfoKonformArt12 (a : AcquirerInfoAnfrageArt12) : Bool :=
  if a.stichtag < stichtagKapitelIIUndArt6_12 then
    true
  else
    let pflichtangabenOk :=
      a.referenzEnthalten && a.betragInGutschriftswaehrung &&
        a.haendlerUndInterbankenentgeltGesondert
    let zusammenfassungOk :=
      !a.angabenZusammengefasst || a.vorherigeAusdruecklicheZustimmungZusammenfassung
    let periodikOk :=
      !a.periodischeBereitstellung ||
        (a.periodischVertraglichVereinbart &&
          mindestensEinmalImMonatKalendarisch a.vorherigeBereitstellungDatum
            a.aktuelleBereitstellungDatum &&
          a.unveraendertSpeicherUndReproduzierbar)
    pflichtangabenOk && zusammenfassungOk && periodikOk

/-! ## Beweise, Grenzkanten und Sprachdivergenz-Sätze (Art. 6–12) -/

/-- Art. 6 Abs. 1–2: Territoriale Beschränkungen innerhalb der Union und länderspezifische
    Lizenzpflichten sind ab dem `9. Dezember 2015` verboten (`.ja`), am `8. Dezember 2015` noch
    nicht (`.nein`), während reine Drittstaatenbeschränkungen außerhalb der Union nicht erfasst
    sind (`.nein`). -/
theorem art6_lizenzvergabe_stichtag_und_territorialgrenze :
    lizenzKlauselVerbotenArt6 20151208 .territorialeBeschraenkungInnerhalbUnion = .nein ∧
    lizenzKlauselVerbotenArt6 20151209 .territorialeBeschraenkungInnerhalbUnion = .ja ∧
    lizenzKlauselVerbotenArt6 20151209 .laenderspezifischeLizenzpflichtGrenzueberschreitend = .ja ∧
    lizenzKlauselVerbotenArt6 20151209 .nurDrittstaatenBeschraenkung = .nein ∧
    lizenzKlauselVerbotenArt6 20151209 .gleicheWirkungUngeklaert = .offen := by
  decide

/-- **Art. 7, Art. 1 Abs. 4–5 und DelVO (EU) 2018/72 Art. 9 (12-Monats-Karenzzeit):**
    1. Reine Drei-Parteien-Systeme sind von Art. 7 befreit (`false`), während ein Drei-Parteien-
       System mit Co-Branding-Partner (EuGH C-304/16) Art. 7 ab `20160609` voll unterliegt (`true`).
    2. **Zweiseitige Karenzzeit-Kante nach Art. 9 DelVO (EU) 2018/72 (`11` vs. `12` Monate):**
       Wechselt eine Führungskraft nach `11` Monaten zwischen Kartenzahlverfahren und abwickelnder
       Stelle, ist die Trennung ab `20180207` unzulässig (`.nein`); nach `12` vollen Monaten ist
       sie zulässig (`.ja`). -/
theorem art7_und_rts_karenzzeit_12monate_kante :
    let okBasis : Option Nat → TrennungPruefungArt7 := fun monate =>
      { rechnungslegungUnabhaengig := some true
        organisationUnabhaengig := some true
        entscheidungsverfahrenUnabhaengig := some true
        fuehrungskraftDoppelmandat := false
        fuehrungskraftWechselKarenzMonate := monate
        keinePaketpreiseUndQuersubvention := some true
        gleichbehandlungUndKeinKopplungszwang := some true
        autorisierungUndClearingTrennbar := true
        keineTerritorialeDiskriminierung := true
        interoperabilitaetGewaehrleistet := some true }
    art7TrennungAnwendbar .eughC304_16Verbindlich 20260501 .dreiParteienRein = false ∧
    art7TrennungAnwendbar .eughC304_16Verbindlich 20260501 (.dreiParteienMitCoBrandingPartner false) = true ∧
    art7TrennungAnwendbar .eughC304_16Verbindlich 20160608 .vierParteien = false ∧
    art7TrennungAnwendbar .eughC304_16Verbindlich 20160609 .vierParteien = true ∧
    -- Exakte 12-Monats-Karenzzeit-Kante nach Art. 9 DelVO (EU) 2018/72:
    trennungKonformArt7 .eughC304_16Verbindlich 20260501 .vierParteien (okBasis (some 11)) = .nein ∧
    trennungKonformArt7 .eughC304_16Verbindlich 20260501 .vierParteien (okBasis (some 12)) = .ja ∧
    -- Reine Drei-Parteien-Systeme bleiben auch bei Doppelmandat außerhalb Art. 7:
    trennungKonformArt7 .eughC304_16Verbindlich 20260501 .dreiParteienRein
      { okBasis (some 0) with fuehrungskraftDoppelmandat := true } = .ja := by
  decide

/-- **Sprachdivergenz in Art. 8 Abs. 6 UAbs. 1 sowie POS-Vorauswahl vs. Überschreibung:**
    1. **Divergenz Art. 8 Abs. 6 UAbs. 1 (DE „und“ vs. EN/FR „or / ou“):** Schränkt ein technischer
       Mechanismus eines Acquirers nur die Wahl des Zahlungsempfängers (nicht des Zahlers) ein,
       ist dies nach EN/FR verboten (`true`), nach streng kumulativem DE-Wortlaut nicht (`false`).
    2. **POS-Balance Art. 8 Abs. 6 UAbs. 2 × Art. 10 Abs. 1:** Automatische Vorauswahl des Händlers
       mit Überschreibungsmöglichkeit ist zulässig (`true`); Blockade der Überschreibung bei einer
       akzeptierten Kategorie ist verboten (`false`); bei einer vom Händler nach Art. 10 Abs. 1
       **nicht akzeptierten** Kategorie besteht hingegen kein Überschreibungszwang (`true`)! -/
theorem art8_cobadging_divergenzen_und_pos_ueberschreibung :
    let fallDritt : PosMarkenwahlAnfrageArt8Abs6 :=
      { stichtag := 20260501
        coBadging := .zweiUnterschiedlicheMarken
        drittAnbieterSchraenktZahlerEin := false
        drittAnbieterSchraenktEmpfaengerEin := true
        empfaengerSetztVorauswahl := false
        empfaengerHindertZahlerAmUeberschreiben := false
        gewuenschteKategorieVomEmpfaengerAkzeptiert := true }
    let fallVorauswahlOk : PosMarkenwahlAnfrageArt8Abs6 :=
      { fallDritt with
        drittAnbieterSchraenktEmpfaengerEin := false
        empfaengerSetztVorauswahl := true
        empfaengerHindertZahlerAmUeberschreiben := false }
    let fallBlockadeAkzeptiert : PosMarkenwahlAnfrageArt8Abs6 :=
      { fallVorauswahlOk with empfaengerHindertZahlerAmUeberschreiben := true }
    let fallNichtAkzeptierteKategorie : PosMarkenwahlAnfrageArt8Abs6 :=
      { fallBlockadeAkzeptiert with gewuenschteKategorieVomEmpfaengerAkzeptiert := false }
    -- 1. Art. 8 Abs. 6 UAbs. 1 Divergenz (DE „und“ vs. EN/FR „or/ou“):
    drittMechanismusVerstoesstGegenArt8Abs6 .enFrZahlerOderEmpfaenger fallDritt = true ∧
    drittMechanismusVerstoesstGegenArt8Abs6 .deWortlautZahlerUndEmpfaenger fallDritt = false ∧
    -- 2. Art. 8 Abs. 6 UAbs. 2 POS-Balance (auch bei zwei Anwendungen derselben Marke):
    istCoBadgingInstrumentArt2Nr31 .zweiAnwendungenDerselbenMarke = true ∧
    empfaengerPosVorauswahlKonformArt8Abs6 fallVorauswahlOk = true ∧
    empfaengerPosVorauswahlKonformArt8Abs6 fallBlockadeAkzeptiert = false ∧
    empfaengerPosVorauswahlKonformArt8Abs6 fallNichtAkzeptierteKategorie = true := by
  decide

/-- **Art. 9 (Unblending) & Art. 12 (Einzeltransaktionsinformation):**
    * Ohne schriftliche Bitte des Zahlungsempfängers ist die Bündelung (Blending) von
      Händlerentgelten bei unterschiedlichen Interbankenentgelten unzulässig (`false`); mit
      schriftlicher Bitte zulässig (`true`).
    * Nach Art. 12 Abs. 1–2 erfordert eine Zusammenfassung vorherige ausdrückliche Zustimmung, und
      eine periodische Bereitstellung („mindestens aber einmal im Monat“) muss kalendermonatlich
      erfolgen: tägliche (`20250101 → 20250102`), wöchentliche (`20250101 → 20250108`) und
      monatliche (`20250131 → 20250228`, `20250101 → 20250228`, `20250115 → 20250215`) Zyklen sind
      zulässig (`true`); nicht fortschreitende Daten (`20250131 → 20250131`) sowie das Überspringen
      eines vollen Kalendermonats (selbst bei `31` Tagen Abstand wie `20250131 → 20250303` ohne
      Februar!) sind unzulässig (`false`). -/
theorem art9_unblending_und_art12_transaktionsinfo :
    let blendingOhneAntrag : UnblendingAnfrageArt9 :=
      ⟨20260501, true, false, false, false, false⟩
    let blendingMitSchriftlichemAntrag : UnblendingAnfrageArt9 :=
      ⟨20260501, true, false, true, false, true⟩
    let infoMonatlichOk : AcquirerInfoAnfrageArt12 :=
      ⟨20250228, true, true, true, true, true, true, true, 20250131, 20250228, true⟩
    let infoTaeglichOk : AcquirerInfoAnfrageArt12 :=
      { infoMonatlichOk with
        stichtag := 20250102
        vorherigeBereitstellungDatum := 20250101
        aktuelleBereitstellungDatum := 20250102 }
    let infoWoechentlichOk : AcquirerInfoAnfrageArt12 :=
      { infoMonatlichOk with
        stichtag := 20250108
        vorherigeBereitstellungDatum := 20250101
        aktuelleBereitstellungDatum := 20250108 }
    let infoOhneZustimmung : AcquirerInfoAnfrageArt12 :=
      { infoMonatlichOk with vorherigeAusdruecklicheZustimmungZusammenfassung := false }
    let infoIdentischerTag : AcquirerInfoAnfrageArt12 :=
      { infoMonatlichOk with
        vorherigeBereitstellungDatum := 20250131
        aktuelleBereitstellungDatum := 20250131 }
    let infoFebruarAusgelassen : AcquirerInfoAnfrageArt12 :=
      { infoMonatlichOk with
        stichtag := 20250303
        vorherigeBereitstellungDatum := 20250131
        aktuelleBereitstellungDatum := 20250303 }
    fakturierungKonformArt9Abs1 blendingOhneAntrag = false ∧
    vertragsangabenKonformArt9Abs2 blendingOhneAntrag = false ∧
    fakturierungKonformArt9Abs1 blendingMitSchriftlichemAntrag = true ∧
    vertragsangabenKonformArt9Abs2 blendingMitSchriftlichemAntrag = true ∧
    acquirerInfoKonformArt12 infoTaeglichOk = true ∧
    acquirerInfoKonformArt12 infoWoechentlichOk = true ∧
    acquirerInfoKonformArt12 infoMonatlichOk = true ∧
    acquirerInfoKonformArt12 infoOhneZustimmung = false ∧
    acquirerInfoKonformArt12 infoIdentischerTag = false ∧
    acquirerInfoKonformArt12 infoFebruarAusgelassen = false := by
  decide

/-- **Kalendermonatliche Gegenprobe zu Art. 12 Abs. 2 („mindestens aber einmal im Monat“):**
    * `20250131 → 20250303` (31 Tage Abstand, aber Februar komplett ausgelassen) → `false`!
    * `20250131 → 20250228`, `20250101 → 20250228`, `20250115 → 20250215`, Jahreswechsel
      `20251231 → 20260131`, Schaltjahr `20240131 → 20240229`, wöchentlich und täglich → `true`!
    * Jahreswechsel mit ausgelassenem Januar (`20251231 → 20260201`), ungültiges Nicht-Schaltjahr-
      Datum (`20250229`) und rückläufige Daten (`20250228 → 20250131`) → `false`! -/
theorem art12_abs2_kalendermonat_kante_februar_gegenprobe :
    let fall : DatumZahl → DatumZahl → AcquirerInfoAnfrageArt12 := fun vor akt =>
      ⟨akt, true, true, true, true, true, true, true, vor, akt, true⟩
    acquirerInfoKonformArt12 (fall 20250131 20250303) = false ∧
    acquirerInfoKonformArt12 (fall 20250131 20250228) = true ∧
    acquirerInfoKonformArt12 (fall 20250101 20250228) = true ∧
    acquirerInfoKonformArt12 (fall 20250115 20250215) = true ∧
    acquirerInfoKonformArt12 (fall 20251231 20260131) = true ∧
    acquirerInfoKonformArt12 (fall 20251231 20260201) = false ∧
    acquirerInfoKonformArt12 (fall 20240131 20240229) = true ∧
    acquirerInfoKonformArt12 (fall 20250131 20250229) = false ∧
    acquirerInfoKonformArt12 (fall 20250228 20250131) = false := by
  decide

/-- **Art. 10 (Begrenzung der Honour-All-Cards-Rule & Transparenzpflicht):**
    1. Innerhalb derselben Marke und derselben Verbraucherkartenart mit Kapitel-II-Deckel bleibt
       die HACR zulässig (`.ja`).
    2. Für **Firmenkarten**, für eine **andere Kartenart** (Kreditkarte oder Guthabenkarte statt
       Debitkarte!) sowie für **ungedeckelte Karten** (z. B. echte Drei-Parteien- oder
       Drittlandskarten, `weitereKarteUnterliegtKapitelII = some false`) ist die HACR-Pflicht
       verboten (`.nein`) — der Händler darf sie ablehnen!
    3. *Honour All Issuers* (Abs. 3) bleibt stets zulässig (`.ja`).
    4. Lehnt der Händler stationär bestimmte Karten ab, reicht der Hinweis nur an der Kasse
       (ohne Geschäftseingang) nach Art. 10 Abs. 4 **nicht** aus (`.nein`); ebenso gilt Satz 4
       („rechtzeitig vor Abschluss eines Kaufvertrags“) kanalübergreifend auch im stationären Handel! -/
theorem art10_hacr_begrenzung_und_transparenz :
    let selbeDebitGedeckelt : HacrRegelAnfrageArt10 :=
      ⟨20260501, "Visa", .verbraucherDebitkarte, "Visa", .verbraucherDebitkarte, some true, false⟩
    let firmenkarteSelbeMarke : HacrRegelAnfrageArt10 :=
      { selbeDebitGedeckelt with weitereKartenArt := .firmenkarte, weitereKarteUnterliegtKapitelII := some false }
    let kreditStattDebit : HacrRegelAnfrageArt10 :=
      { selbeDebitGedeckelt with weitereKartenArt := .verbraucherKreditkarte }
    let guthabenStattDebit : HacrRegelAnfrageArt10 :=
      { selbeDebitGedeckelt with weitereKartenArt := .verbraucherGuthabenkarte }
    let drittlandUngedeckelt : HacrRegelAnfrageArt10 :=
      { selbeDebitGedeckelt with weitereKarteUnterliegtKapitelII := some false }
    let honourAllIssuers : HacrRegelAnfrageArt10 :=
      { firmenkarteSelbeMarke with nurVerbotAblehnungWegenEmittentOderInhaber := true }
    let stationaerVoll : AblehnungsTransparenzAnfrageArt10Abs4 :=
      ⟨20260501, true, some true, .stationaer true true, true⟩
    let stationaerNurKasse : AblehnungsTransparenzAnfrageArt10Abs4 :=
      ⟨20260501, true, some true, .stationaer false true, true⟩
    let stationaerZuSpaet : AblehnungsTransparenzAnfrageArt10Abs4 :=
      ⟨20260501, true, some true, .stationaer true true, false⟩
    let versandhandelOk : AblehnungsTransparenzAnfrageArt10Abs4 :=
      ⟨20260501, true, some true, .versandhandel true, true⟩
    let versandhandelZuSpaet : AblehnungsTransparenzAnfrageArt10Abs4 :=
      ⟨20260501, true, some true, .versandhandel true, false⟩
    hacrVerpflichtungZulaessigArt10 selbeDebitGedeckelt = .ja ∧
    hacrVerpflichtungZulaessigArt10 firmenkarteSelbeMarke = .nein ∧
    hacrVerpflichtungZulaessigArt10 kreditStattDebit = .nein ∧
    hacrVerpflichtungZulaessigArt10 guthabenStattDebit = .nein ∧
    hacrVerpflichtungZulaessigArt10 drittlandUngedeckelt = .nein ∧
    hacrVerpflichtungZulaessigArt10 honourAllIssuers = .ja ∧
    ablehnungsTransparenzKonformArt10Abs4 stationaerVoll = .ja ∧
    ablehnungsTransparenzKonformArt10Abs4 stationaerNurKasse = .nein ∧
    ablehnungsTransparenzKonformArt10Abs4 stationaerZuSpaet = .nein ∧
    ablehnungsTransparenzKonformArt10Abs4 versandhandelOk = .ja ∧
    ablehnungsTransparenzKonformArt10Abs4 versandhandelZuSpaet = .nein ∧
    kartenIdentifizierbarkeitKonformArt10Abs5 20260501 true true false = false ∧
    kartenIdentifizierbarkeitKonformArt10Abs5 20260501 false true false = true := by
  decide

/-- Art. 11 Abs. 1–2 (Lenkungsregeln / Steering): Gilt bereits ab dem **8. Juni 2015**
    (`20150608`), zweiseitige Stichtagskante `20150607` vs. `20150608`. -/
theorem art11_steering_stichtagskante :
    antiSteeringKlauselVerbotenArt11 20150607 .verbotAnreizeFuerBevorzugtesInstrument = false ∧
    antiSteeringKlauselVerbotenArt11 20150608 .verbotAnreizeFuerBevorzugtesInstrument = true ∧
    antiSteeringKlauselVerbotenArt11 20150608 .verbotEntgeltInformationAnZahler = true ∧
    antiSteeringKlauselVerbotenArt11 20150608 .keineBeschraenkung = false := by
  decide

end EuLawLean.Interbankenentgelte
