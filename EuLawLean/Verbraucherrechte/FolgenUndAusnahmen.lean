import EuLawLean.Verbraucherrechte.Widerrufsrecht

/-!
# Verbraucherrechte-Richtlinie: Widerrufsfolgen, Wertersatz, Ausnahmen und Unabdingbarkeit (Art. 7 Abs. 3, Art. 8 Abs. 8, Art. 12–16, Art. 25 RL 2011/83/EU)

Fassung: Konsolidierte Fassung vom 27. 9. 2026 (`02011L0083-20260927`, einschließlich RL (EU)
2019/2161, RL (EU) 2023/2673 und RL (EU) 2024/825) der Richtlinie 2011/83/EU über die Rechte
der Verbraucher.

Redaktions- und Verweishinweise (`02011L0083-20260927`):
* Art. 15 Abs. 1 verweist noch auf Art. 15 der Verbraucherkredit-RL 2008/48/EG; diese wird gemäß
  Art. 47 RL (EU) 2023/2225 mit Wirkung vom 20. 11. 2026 aufgehoben und umgeleitet (Verweise gelten
  als Verweise auf RL (EU) 2023/2225).
* Bestätigte Redaktionsfehler aus RL (EU) 2019/2161 im deutschen Amtsblatt (fortgeführt in
  `02011L0083-20260927`): Art. 16 Abs. 1 Buchst. a („vollständig erbracht worden ist ab, sofern“
  statt „ist, aber, sofern“) sowie Art. 16 Abs. 3 („Die Mitgliedstaaten können vorstehen“ statt
  „vorsehen“). Die wörtlichen Zitate unten geben den amtlichen Konsolidierungstext originalgetreu
  wieder.

Modelliert:
* Art. 12 und Art. 15 Abs. 1: Beendigung der Erfüllungs- und Abschlusspflichten sowie
  automatische, kostenfreie Beendigung akzessorischer Verträge bei Ausübung des Widerrufsrechts.
* Art. 13 Abs. 1 bis 3, 5 und 6: Rückzahlungspflicht des Unternehmers binnen 14 Tagen ab Zugang
  der Widerrufsmitteilung (einschließlich der Kosten der günstigsten Standardlieferung, ohne
  Express-Mehrkosten nach Abs. 2), Zurückbehaltungsrecht beim Kaufvertrag bis Wareneingang oder
  Rücksendungsnachweis (Abs. 3, außer bei angebotener Selbstabholung) sowie Nutzungsverbot und
  Herausgabeanspruch für nicht-personenbezogene nutzererstellte Inhalte bei digitalen Inhalten
  und digitalen Dienstleistungen (Abs. 5 und 6).
* Art. 14 Abs. 1 bis 5 i. V. m. Art. 7 Abs. 3 und Art. 8 Abs. 8: Rücksendepflicht binnen
  14 Tagen (Fristwahrung durch rechtzeitige Absendung), Rücksendekosten-Umkehr bei fehlender
  Vorabinformation (Art. 6 Abs. 1 Buchst. i) sowie Abholpflicht bei nicht-postversandfähigen
  AGV-Waren; Wertersatz für Wertverlust nur bei nicht zur Prüfung notwendigem Umgang und
  **absoluter Ausschluss bei fehlender Widerrufsbelehrung** (Abs. 2 Satz 2); Wertersatz für
  teilweise erbrachte Dienstleistungen nur bei vollständiger Belehrung (Art. 6 Abs. 1 Buchst. h
  und j) und ausdrücklichem Verlangen (bei AGV auf dauerhaftem Datenträger, Art. 7 Abs. 3) sowie
  Null-Wertersatz-Sanktion bei digitalen Inhalten ohne kumulative Schutzvoraussetzungen
  (Abs. 4 Buchst. a und b, Abs. 5).
* Art. 16 Abs. 1 Buchst. a bis m sowie Abs. 2 und 3: vollständiger Katalog aller 13
  Ausnahmetatbestände (insbesondere vollständig erbrachte Dienstleistungen Buchst. a,
  Maßanfertigung Buchst. c — vgl. EuGH Rs. C-529/19 *Möbel Kraft*, schnell verderbliche Waren
  Buchst. d, versiegelte Gesundheits- und Hygienewaren Buchst. e einschl. des gesetzlichen
  Merkmals `nichtZurRueckgabeGeeignet : Option Bool` nach EuGH Rs. C-681/17 *slewo*, entsiegelte
  Audio-, Video- und Softwarewaren Buchst. i, alkoholische Getränke nach > 30 Tagen Buchst. g,
  dringende Reparaturen mit Gegenausnahme für Zusatzleistungen Buchst. h, Zeitungen mit
  Gegenausnahme für Abonnements Buchst. j, Freizeit- und Beherbergungsleistungen mit spezifischem
  Termin Buchst. l sowie nicht-körperliche digitale Inhalte Buchst. m samt kumulativer dreistufiger
  Zustimmungs-, Kenntnisnahme- und Bestätigungspflicht bei Entgeltlichkeit — im Kontrast zum
  unmittelbaren Rechtsverlust bei datenbezahlten Verträgen nach Art. 3 Abs. 1a!), zuzüglich der
  mitgliedstaatlichen Öffnungsklauseln nach Abs. 2 (unerbetene Besuche und Ausflüge für Buchst. a,
  b, c, e) und Abs. 3 (angeforderte Reparaturbesuche).
* Art. 25: Unabdingbarkeit der Richtlinie bei Anwendbarkeit des Rechts eines Mitgliedstaats
  (Unwirksamkeit von Verzichten und unmittelbar oder mittelbar einschränkenden Vertragsklauseln).

Nicht modelliert:
* Berechnung der konkreten Wertersatzhöhe nach dem Marktwert bei überhöhtem Gesamtpreis (Art. 14
  Abs. 3 Satz 3), Einzelheiten der Beendigung akzessorischer Verträge nach nationalem Recht
  (Art. 15 Abs. 2) sowie Rückabwicklung im Sonderregime für Fernabsatz-Finanzdienstleistungen
  (Art. 16c, 30-Kalendertage-Frist).
* Ausnahmen vom Nutzungsverbot für nicht-personenbezogene Inhalte im Einzelnen (Art. 13 Abs. 5
  Buchst. a bis d) und DSGVO-Folgepflichten (Art. 13 Abs. 4; zum datenschutzrechtlichen
  Löschungsanspruch bei Einwilligungswiderruf vgl. `EuLawLean/DSGVO/Betroffenenrechte.lean`).
* Unbestimmte Rechtsbegriffe („zur Prüfung der Beschaffenheit, Eigenschaften und Funktionsweise
  nicht notwendiger Umgang“; „aus Gründen des Gesundheitsschutzes oder aus Hygienegründen nicht
  zur Rückgabe geeignet“) werden über `Option Bool` ehrlich als `.offen` ausgewiesen.
-/

namespace EuLawLean.Verbraucherrechte

open EuLawLean

/-! ## Wörtliche Zitate (`02011L0083-20260927`) -/

def art7_3 : Zitat := zitat "02011L0083-20260927" "Art. 7 Abs. 3"
  "Möchte ein Verbraucher, dass die Dienstleistung oder die Lieferung von Wasser, Gas oder Strom, \
  wenn sie nicht in einem begrenzten Volumen oder in einer bestimmten Menge zum Verkauf angeboten \
  werden, oder von Fernwärme während der Widerrufsfrist gemäß Artikel 9 Absatz 2 beginnt, und \
  verpflichtet der Vertrag den Verbraucher zur Zahlung, so fordert der Unternehmer den \
  Verbraucher dazu auf, ein entsprechendes ausdrückliches Verlangen auf einem dauerhaften \
  Datenträger zu erklären und verlangt vom Verbraucher die Bestätigung, dass dieser zur Kenntnis \
  genommen hat, dass er das Widerrufsrecht mit vollständiger Vertragserfüllung durch den \
  Unternehmer verliert."

def art8_8 : Zitat := zitat "02011L0083-20260927" "Art. 8 Abs. 8"
  "Möchte ein Verbraucher, dass die Dienstleistung oder die Lieferung von Wasser, Gas oder Strom, \
  wenn sie nicht in einem begrenzten Volumen oder in einer bestimmten Menge zum Verkauf angeboten \
  werden, oder von Fernwärme während der Widerrufsfrist gemäß Artikel 9 Absatz 2 beginnt, und \
  verpflichtet der Vertrag den Verbraucher zur Zahlung, so fordert der Unternehmer den \
  Verbraucher dazu auf, ein entsprechendes ausdrückliches Verlangen zu erklären und verlangt vom \
  Verbraucher die Bestätigung, dass dieser zur Kenntnis genommen hat, dass er das Widerrufsrecht \
  mit vollständiger Vertragserfüllung durch den Unternehmer verliert."

def art12 : Zitat := zitat "02011L0083-20260927" "Art. 12"
  "Mit der Ausübung des Widerrufsrechts enden die Verpflichtungen der Vertragsparteien"

def art13_1 : Zitat := zitat "02011L0083-20260927" "Art. 13 Abs. 1"
  "Der Unternehmer hat alle Zahlungen, die er vom Verbraucher erhalten hat, gegebenenfalls \
  einschließlich der Lieferkosten, unverzüglich und in jedem Fall spätestens binnen 14 Tagen ab \
  dem Tag zurückzuzahlen, an dem er gemäß Artikel 11 über den Entschluss des Verbrauchers \
  informiert wird, den Vertrag zu widerrufen."

def art13_2 : Zitat := zitat "02011L0083-20260927" "Art. 13 Abs. 2"
  "Unbeschadet des Absatzes 1 ist der Unternehmer nicht verpflichtet, zusätzliche Kosten zu \
  erstatten, wenn sich der Verbraucher ausdrücklich für eine andere Art der Lieferung als die vom \
  Unternehmer angebotene, günstigste Standardlieferung entschieden hat."

def art13_3 : Zitat := zitat "02011L0083-20260927" "Art. 13 Abs. 3"
  "Bei Kaufverträgen kann der Unternehmer die Rückzahlung verweigern, bis er die Waren wieder \
  zurückerhalten hat oder bis der Verbraucher den Nachweis erbracht hat, dass er die Waren \
  zurückgeschickt hat, je nachdem, welches der frühere Zeitpunkt ist, es sei denn, der \
  Unternehmer hat angeboten, die Waren selbst abzuholen."

def art13_6 : Zitat := zitat "02011L0083-20260927" "Art. 13 Abs. 6"
  "Mit Ausnahme der in Absatz 5 Buchstabe a, b oder c genannten Fälle stellt der Unternehmer dem \
  Verbraucher auf dessen Ersuchen alle Inhalte, die nicht personenbezogene Daten sind, bereit, \
  welche vom Verbraucher bei der Nutzung der vom Unternehmer bereitgestellten digitalen Inhalte \
  oder digitalen Dienstleistungen bereitgestellt oder erstellt wurden."

def art14_1 : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 1 UAbs. 1"
  "Der Verbraucher hat die Waren unverzüglich und in jedem Fall spätestens nach 14 Tagen ab dem \
  Tag, an dem er dem Unternehmer gemäß Artikel 11 seinen Entschluss mitgeteilt hat, den Vertrag \
  zu widerrufen, an den Unternehmer oder eine von diesem zur Entgegennahme der Waren ermächtigte \
  Person zurückzusenden oder zu übergeben, es sei denn, der Unternehmer hat angeboten, die Waren \
  selbst abzuholen. Die Frist ist gewahrt, wenn der Verbraucher die Waren vor Ablauf der Frist \
  von 14 Tagen absendet."

def art14_1_kosten : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 1 UAbs. 2"
  "Der Verbraucher hat nur die unmittelbaren Kosten der Rücksendung der Waren zu tragen, es sei \
  denn, der Unternehmer hat sich bereit erklärt, diese Kosten zu tragen oder der Unternehmer hat \
  es unterlassen, den Verbraucher darüber zu unterrichten, dass er diese Kosten zu tragen hat."

def art14_1_abholung : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 1 UAbs. 3"
  "Im Falle von außerhalb von Geschäftsräumen geschlossenen Verträgen, bei denen die Waren zum \
  Zeitpunkt des Vertragsabschlusses zur Wohnung des Verbrauchers geliefert worden sind, holt der \
  Unternehmer die Waren auf eigene Kosten ab, wenn die Waren so beschaffen sind, dass sie \
  normalerweise nicht per Post zurückgesandt werden können."

def art14_2 : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 2"
  "Der Verbraucher haftet für einen etwaigen Wertverlust der Waren nur, wenn dieser Wertverlust \
  auf einen zur Prüfung der Beschaffenheit, Eigenschaften und Funktionsweise der Waren nicht \
  notwendigen Umgang mit den Waren zurückzuführen ist. Der Verbraucher haftet in keinem Fall für \
  den Wertverlust der Waren, wenn er vom Unternehmer nicht gemäß Artikel 6 Absatz 1 Buchstabe h \
  über sein Widerrufsrecht belehrt wurde."

def art14_3 : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 3"
  "Übt ein Verbraucher das Widerrufsrecht aus, nachdem er ein Verlangen gemäß Artikel 7 Absatz 3 \
  oder Artikel 8 Absatz 8 erklärt hat, so zahlt er dem Unternehmer einen Betrag, der \
  verhältnismäßig dem entspricht, was bis zu dem Zeitpunkt, zu dem der Verbraucher den \
  Unternehmer von der Ausübung des Widerrufsrechts unterrichtet, im Vergleich zum Gesamtumfang \
  der vertraglich vereinbarten Leistungen geleistet worden ist."

def art14_4_a_i : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 4 Buchst. a Ziff. i"
  "der Unternehmer es unterlassen hat, die Informationen gemäß Artikel 6 Absatz 1 Buchstaben h oder \
  j bereitzustellen oder"

def art14_4_a_ii : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 4 Buchst. a Ziff. ii"
  "der Verbraucher nicht ausdrücklich gemäß Artikel 7 Absatz 3 und Artikel 8 Absatz 8 verlangt \
  hat, dass die Erbringung der Leistung während der Widerrufsfrist beginnen soll, oder"

def art14_4_b : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 4 Buchst. b"
  "die vollständige oder teilweise Bereitstellung von digitalen Inhalten, die nicht auf einem \
  körperlichen Datenträger geliefert werden, wenn i) der Verbraucher sich nicht zuvor \
  ausdrücklich damit einverstanden erklärt hat, dass die Erfüllung des Vertrags vor Ablauf der in \
  Artikel 9 genannten Frist von 14 oder 30 Tagen beginnt; ii) der Verbraucher nicht zur Kenntnis \
  genommen hat, dass er mit seiner Zustimmung sein Widerrufsrecht verliert, oder iii) der \
  Unternehmer es unterlassen hat, eine Bestätigung gemäß Artikel 7 Absatz 2 oder Artikel 8 \
  Absatz 7 zur Verfügung zu stellen."

def art14_5 : Zitat := zitat "02011L0083-20260927" "Art. 14 Abs. 5"
  "Sofern in Artikel 13 Absatz 2 und diesem Artikel nichts anderes vorgesehen ist, kann der \
  Verbraucher aufgrund der Ausübung seines Widerrufsrechts nicht in Anspruch genommen werden."

def art15_1 : Zitat := zitat "02011L0083-20260927" "Art. 15 Abs. 1"
  "werden, wenn der Verbraucher sein Recht auf Widerruf eines im Fernabsatz oder außerhalb von \
  Geschäftsräumen geschlossenen Vertrags gemäß den Artikeln 9 bis 14 dieser Richtlinie ausübt, \
  auch alle akzessorischen Verträge automatisch beendet, ohne dass dem Verbraucher dafür Kosten \
  entstehen dürfen, außer solchen, die gemäß Artikel 13 Absatz 2 und Artikel 14 dieser Richtlinie \
  vorgesehen sind."

def art16_a : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. a"
  "bei Dienstleistungsverträgen die Dienstleistung vollständig erbracht worden ist ab, sofern der \
  Vertrag den Verbraucher zur Zahlung verpflichtet, nur wenn der Unternehmer die Erbringung mit \
  der vorherigen ausdrücklichen Zustimmung und Bestätigung des Verbrauchers, dass er zur Kenntnis \
  genommen hat, dass er sein Widerrufsrecht mit vollständiger Vertragserfüllung durch den \
  Unternehmer verliert, begonnen hatte;"

def art16_c : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. c"
  "Waren geliefert werden, die nach Kundenspezifikation angefertigt werden oder eindeutig auf die \
  persönlichen Bedürfnisse zugeschnitten sind;"

def art16_d : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. d"
  "Waren geliefert werden, die schnell verderben können oder deren Verfallsdatum schnell \
  überschritten würde;"

def art16_e : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. e"
  "versiegelte Waren geliefert werden, die aus Gründen des Gesundheitsschutzes oder aus \
  Hygienegründen nicht zur Rückgabe geeignet sind und deren Versiegelung nach der Lieferung \
  entfernt wurde;"

def art16_g : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. g"
  "alkoholische Getränke geliefert werden, deren Preis beim Abschluss des Kaufvertrags vereinbart \
  wurde, deren Lieferung aber erst nach 30 Tagen erfolgen kann und deren aktueller Wert von \
  Schwankungen auf dem Markt abhängt, auf die der Unternehmer keinen Einfluss hat;"

def art16_h : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. h"
  "es sich um Verträge handelt, bei denen der Verbraucher den Unternehmer ausdrücklich zu einem \
  Besuch aufgefordert hat, um dringende Reparatur- oder Instandhaltungsarbeiten vorzunehmen; \
  erbringt der Unternehmer bei einem solchen Besuch weitere Dienstleistungen, die der Verbraucher \
  nicht ausdrücklich verlangt hat, oder liefert er Waren, die bei der Instandhaltung oder \
  Reparatur nicht unbedingt als Ersatzteile benötigt werden, so steht dem Verbraucher in Bezug \
  auf diese zusätzlichen Dienstleistungen oder Waren ein Widerrufsrecht zu;"

def art16_i : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. i"
  "Ton- oder Videoaufnahmen oder Computersoftware in einer versiegelten Packung geliefert wurden \
  und die Versiegelung nach der Lieferung entfernt wurde;"

def art16_j : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. j"
  "Zeitungen, Zeitschriften oder Illustrierte geliefert werden, mit Ausnahme von \
  Abonnement-Verträgen über die Lieferung solcher Publikationen;"

def art16_l : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. l"
  "Dienstleistungen in den Bereichen Beherbergung zu anderen Zwecken als zu Wohnzwecken, \
  Beförderung von Waren, Mietwagen, Lieferung von Speisen und Getränken sowie Dienstleistungen im \
  Zusammenhang mit Freizeitbetätigungen erbracht werden und der Vertrag für die Erbringung einen \
  spezifischen Termin oder Zeitraum vorsieht;"

def art16_m : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 1 Buchst. m"
  "bei Verträgen über die Bereitstellung digitaler Inhalte, die nicht auf einem körperlichen \
  Datenträger geliefert werden, die Vertragserfüllung begonnen hat, und, sofern der Vertrag den \
  Verbraucher zur Zahlung verpflichtet, wenn i) der Verbraucher dem Beginn der Vertragserfüllung \
  während der Widerrufsfrist ausdrücklich zugestimmt hat; ii) der Verbraucher bestätigt hat, dass \
  er zur Kenntnis genommen hat, dass er hierdurch sein Widerrufsrecht verliert und iii) der \
  Unternehmer eine Bestätigung gemäß Artikel 7 Absatz 2 oder Artikel 8 Absatz 7 zur Verfügung \
  gestellt hat."

def art16_abs2 : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 2"
  "Zum Schutz der berechtigten Interessen der Verbraucher in Bezug auf aggressive oder \
  irreführende Vermarktungs- oder Verkaufspraktiken können Mitgliedstaaten von den in Absatz 1 \
  Buchstaben a, b, c und e vorgesehenen Ausnahmen vom Widerrufsrecht für Verträge abweichen, die \
  im Zusammenhang mit unerbetenen Besuchen eines Unternehmers in der Wohnung eines Verbrauchers \
  oder im Zusammenhang mit Ausflügen geschlossen werden, die von einem Unternehmer in der Absicht \
  oder mit dem Ergebnis organisiert werden, dass für den Verkauf von Produkten bei Verbrauchern \
  geworben wird oder Produkte an Verbraucher verkauft werden."

def art16_abs3 : Zitat := zitat "02011L0083-20260927" "Art. 16 Abs. 3"
  "Die Mitgliedstaaten können vorstehen, dass der Verbraucher bei Dienstleistungsverträgen, die \
  ihm eine Zahlungspflicht auferlegen, sein Widerrufsrecht verliert, nachdem die Dienstleistung \
  vollständig erbracht worden ist, wenn die Leistungserbringung mit der vorherigen ausdrücklichen \
  Zustimmung des Verbrauchers begonnen hat und der Verbraucher den Unternehmer ausdrücklich zu \
  einem Besuch aufgefordert hat, um Reparaturarbeiten vornehmen zu lassen."

def art25 : Zitat := zitat "02011L0083-20260927" "Art. 25"
  "Ist auf den Vertrag das Recht eines Mitgliedstaats anwendbar, so können Verbraucher auf die \
  Rechte, die ihnen mit den einzelstaatlichen Maßnahmen zur Umsetzung dieser Richtlinie \
  eingeräumt werden, nicht verzichten. Vertragsklauseln, die einen Verzicht auf die sich aus \
  dieser Richtlinie ergebenden Rechte oder deren Einschränkung unmittelbar oder mittelbar \
  bewirken, sind für den Verbraucher nicht bindend."

/-! ## Pflichten des Unternehmers im Widerrufsfall (Art. 13) -/

/-- Rückzahlungsfrist des Unternehmers nach Art. 13 Abs. 1: 14 Tage ab Zugang der
    Widerrufsmitteilung. -/
def rueckzahlungsfristUnternehmerTage : Nat := 14

/-- Art. 13 Abs. 1: Erfolgte die Rückzahlung innerhalb der 14-Tage-Frist ab Zugang der
    Widerrufsmitteilung? -/
def rueckzahlungRechtzeitig (tageSeitZugangWiderruf : Nat) : Bool :=
  tageSeitZugangWiderruf ≤ rueckzahlungsfristUnternehmerTage

/-- Art. 13 Abs. 1 und 2: Berechnet den zu erstattenden Betrag in Cent einschließlich Lieferkosten,
    gedeckelt auf die günstigste angebotene Standardlieferung, sofern der Verbraucher ausdrücklich
    eine andere Lieferart (z. B. Expresslieferung) gewählt hat. -/
def erstattungsbetragCent (wareOderLeistungCent gezahlteLieferkostenCent
    guenstigsteStandardlieferungCent : Nat) (ausdruecklichAndereLieferartGewaehlt : Bool) : Nat :=
  let zuErstattendeLieferkosten :=
    if ausdruecklichAndereLieferartGewaehlt then
      Nat.min gezahlteLieferkostenCent guenstigsteStandardlieferungCent
    else
      gezahlteLieferkostenCent
  wareOderLeistungCent + zuErstattendeLieferkosten

/-- Art. 13 Abs. 3: Darf der Unternehmer beim Kaufvertrag die Rückzahlung noch verweigern
    (Zurückbehaltungsrecht)?
    Entfällt bei Nicht-Kaufverträgen, bei angebotener Selbstabholung sowie ab dem früheren
    Zeitpunkt von Wareneingang oder Versandnachweis durch den Verbraucher. -/
def unternehmerDarfRueckzahlungZurueckbehalten (art : Vertragsart)
    (selbstabholungAngeboten wareZurueckerhalten versandnachweisErbracht : Bool) : Bool :=
  art == .kaufvertrag && !selbstabholungAngeboten &&
    !wareZurueckerhalten && !versandnachweisErbracht

/-! ## Pflichten des Verbrauchers und Wertersatz im Widerrufsfall (Art. 14) -/

/-- Rücksendefrist des Verbrauchers nach Art. 14 Abs. 1: 14 Tage ab Mitteilung des Widerrufs
    (Fristwahrung durch rechtzeitige Absendung). -/
def ruecksendefristVerbraucherTage : Nat := 14

/-- Art. 14 Abs. 1 UAbs. 1: Ist die Rücksendung rechtzeitig (oder wegen angebotener
    Selbstabholung entbehrlich)? -/
def ruecksendungRechtzeitig (tageSeitMitteilung : Nat) (selbstabholungAngeboten : Bool) : Bool :=
  selbstabholungAngeboten || tageSeitMitteilung ≤ ruecksendefristVerbraucherTage

/-- Kostenträger der Rücksendung nach Art. 14 Abs. 1 UAbs. 2 und 3. -/
inductive RuecksendekostenTraeger where
  | verbraucher
  | unternehmer
deriving DecidableEq, Repr

/-- Art. 14 Abs. 1 UAbs. 2 und 3: Wer trägt die unmittelbaren Rücksendekosten?
    * Bei AGV mit Wohnungsanlieferung bei Vertragsschluss und nicht-postversandfähiger Ware holt
      der Unternehmer die Waren stets auf eigene Kosten ab (UAbs. 3).
    * Im Übrigen trägt der Unternehmer die Kosten, wenn er sich dazu bereit erklärt oder die
      Information nach Art. 6 Abs. 1 Buchst. i unterlassen hat (UAbs. 2). -/
def traegerRuecksendekosten (weg : Vertriebsweg) (unternehmerUebernahmeErklaert : Bool)
    (ueberKostenpflichtInformiertArt6i : Bool) (beiVertragsschlussZurWohnungGeliefert : Bool)
    (nichtPostversandfaehig : Bool) : RuecksendekostenTraeger :=
  let agvAbholpflicht :=
    match weg with
    | .ausserhalbGeschaeftsraeume _ =>
      beiVertragsschlussZurWohnungGeliefert && nichtPostversandfaehig
    | _ => false
  if agvAbholpflicht || unternehmerUebernahmeErklaert || !ueberKostenpflichtInformiertArt6i then
    .unternehmer
  else
    .verbraucher

/-- Art. 14 Abs. 2: Haftet der Verbraucher für einen Wertverlust der Waren?
    Bei fehlender Belehrung über das Widerrufsrecht nach Art. 6 Abs. 1 Buchst. h ist eine
    Haftung **in keinem Fall** gegeben (Satz 2). -/
def wertverlustHaftung (belehrtArt6h wertverlustEingetreten : Bool)
    (umgangUeberPruefungHinaus : Option Bool) : Ergebnis :=
  if !belehrtArt6h || !wertverlustEingetreten then
    .nein
  else
    match umgangUeberPruefungHinaus with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Sachverhalt zur Prüfung des anteiligen Wertersatzes bei Dienstleistungen und
    Versorgungsverträgen nach Art. 14 Abs. 3 und Abs. 4 Buchst. a i. V. m. Art. 7 Abs. 3 und
    Art. 8 Abs. 8. -/
structure DienstleistungsWertersatzFall where
  weg : Vertriebsweg
  /-- Belehrung über das Widerrufsrecht nach Art. 6 Abs. 1 Buchst. h erteilt. -/
  belehrtArt6h : Bool
  /-- Belehrung über die Wertersatzpflicht nach Art. 6 Abs. 1 Buchst. j erteilt. -/
  belehrtArt6j : Bool
  /-- Verbraucher hat ausdrücklich verlangt, dass die Leistung während der Widerrufsfrist beginnt. -/
  ausdruecklichesVerlangen : Bool
  /-- Bei AGV (Art. 7 Abs. 3): Verlangen auf einem dauerhaften Datenträger erklärt. -/
  verlangenAufDauerhaftemDatentraeger : Bool
deriving DecidableEq, Repr

/-- Art. 14 Abs. 3 und Abs. 4 Buchst. a i. V. m. Art. 7 Abs. 3, Art. 8 Abs. 8 und Art. 14 Abs. 5:
    Schuldet der Verbraucher anteiligen Wertersatz für vor dem Widerruf erbrachte Dienstleistungen
    (bzw. unbegrenzte Versorgung mit Wasser/Gas/Strom oder Fernwärme)?
    Fehlt eine der Informationen nach Art. 6 Abs. 1 Buchst. h oder j oder das ausdrückliche
    Verlangen (bei AGV auf dauerhaftem Datenträger), gilt zwingend `.nein` (Null-Wertersatz). -/
def dienstleistungsWertersatzGeschuldet (f : DienstleistungsWertersatzFall) : Ergebnis :=
  if !f.belehrtArt6h || !f.belehrtArt6j || !f.ausdruecklichesVerlangen then
    .nein
  else
    match f.weg with
    | .ausserhalbGeschaeftsraeume _ =>
      if f.verlangenAufDauerhaftemDatentraeger then .ja else .nein
    | .fernabsatz _ => .ja
    | .geschaeftsraum => .offen

/-- Art. 14 Abs. 4 Buchst. b: Schuldet der Verbraucher Wertersatz für vor dem Widerruf
    bereitgestellte nicht-körperliche digitale Inhalte?
    Fehlt auch nur eine der drei Schutzvoraussetzungen (i) ausdrückliche vorherige Zustimmung,
    (ii) Kenntnisnahme des Verlusts oder (iii) Bestätigung nach Art. 7 Abs. 2 bzw. Art. 8 Abs. 7,
    so schuldet der Verbraucher zwingend nichts (`.nein`). -/
def wertersatzDigitaleInhalteGeschuldet (ausdruecklicheZustimmung kenntnisnahmeVerlust
    bestaetigungArt7Abs2Oder8Abs7 : Bool) : Ergebnis :=
  if !ausdruecklicheZustimmung || !kenntnisnahmeVerlust || !bestaetigungArt7Abs2Oder8Abs7 then
    .nein
  else
    .ja

/-! ## Ausnahmen vom Widerrufsrecht (Art. 16 Abs. 1 Buchst. a bis m, Abs. 2 und Abs. 3) -/

/-- Alle 13 Ausnahmetatbestände des Art. 16 Abs. 1 Buchst. a bis m einschließlich ihrer
    Gegenausnahmen und Schutzvoraussetzungen. -/
inductive Art16AusnahmeTatbestand where
  /-- Kein Ausnahmetatbestand einschlägig. -/
  | keiner
  /-- Buchst. a: Vollständig erbrachte Dienstleistung. Bei Zahlungspflicht nur bei vorheriger
      ausdrücklicher Zustimmung und Bestätigung der Kenntnisnahme des Verlusts (unter Vorbehalt
      von Abs. 3 bei ausdrücklich angefordertem Reparaturbesuch). Bei datenbezahlten digitalen
      Diensten (`verpflichtetZurZahlung = false`, Art. 3 Abs. 1a) greift die Schutzbedingung nach
      dem Wortlaut nicht. -/
  | a_dienstleistungVollstaendig (verpflichtetZurZahlung : Bool)
      (vorherigeAusdruecklicheZustimmung : Bool) (kenntnisnahmeVerlust : Bool)
      (ausdruecklichAngeforderterReparaturbesuch : Bool)
  /-- Buchst. b: Preis hängt von nicht beeinflussbaren Finanzmarktschwankungen ab. -/
  | b_finanzmarktschwankungen
  /-- Buchst. c: Maßanfertigung nach Kundenspezifikation oder persönlicher Zuschnitt (gilt nach
      EuGH Rs. C-529/19 *Möbel Kraft* auch dann, wenn der Unternehmer mit der Herstellung noch
      nicht begonnen hat). -/
  | c_massanfertigung
  /-- Buchst. d: Schnell verderbliche Waren oder kurzes Verfallsdatum. -/
  | d_schnellVerderblich
  /-- Buchst. e: Versiegelte Waren, die aus Gründen des Gesundheitsschutzes oder aus Hygienegründen
      nicht zur Rückgabe geeignet sind (`nichtZurRueckgabeGeeignet : Option Bool`, vgl. EuGH
      Rs. C-681/17 *slewo*: eine Matratze mit entfernter Schutzfolie bleibt nach Reinigung
      rückgabefähig → `some false` → kein Ausschluss!) und deren Versiegelung nach der Lieferung
      entfernt wurde (`versiegelungEntfernt = true`). -/
  | e_hygieneWaren (nichtZurRueckgabeGeeignet : Option Bool) (versiegelungEntfernt : Bool)
  /-- Buchst. f: Nach Lieferung untrennbar mit anderen Gütern vermischte Waren. -/
  | f_untrennbarVermischt
  /-- Buchst. g: Alkoholische Getränke mit Preisvereinbarung bei Vertragsschluss, Lieferung erst
      nach > 30 Tagen und Marktwertschwankungen. -/
  | g_alkoholischeGetraenke (liefertageNachVertrag : Nat) (marktschwankungen : Bool)
  /-- Buchst. h: Dringende Reparatur- oder Instandhaltungsarbeiten auf ausdrückliche Aufforderung
      des Verbrauchers — Gegenausnahme für nicht ausdrücklich verlangte Zusatzleistungen oder
      nicht unbedingt benötigte Waren. -/
  | h_dringendeReparatur (istNichtVerlangteZusatzleistungOderWare : Bool)
  /-- Buchst. i: Versiegelte Ton-, Videoaufnahmen oder Computersoftware nach Entsiegelung. -/
  | i_tonVideoSoftware (versiegelungEntfernt : Bool)
  /-- Buchst. j: Zeitungen, Zeitschriften oder Illustrierte — Gegenausnahme für Abonnements. -/
  | j_zeitungenZeitschriften (istAbonnement : Bool)
  /-- Buchst. k: Vertrag auf einer öffentlichen Versteigerung (Art. 2 Nr. 13). -/
  | k_oeffentlicheVersteigerung
  /-- Buchst. l: Beherbergung (nicht Wohnzwecke), Güterbeförderung, Mietwagen, Speisen/Getränke,
      Freizeitbetätigungen mit spezifischem Termin oder Zeitraum. -/
  | l_terminbezogeneFreizeitOderBeherbergung (spezifischerTerminOderZeitraum : Bool)
  /-- Buchst. m: Bereitstellung nicht-körperlicher digitaler Inhalte nach Erfüllungsbeginn.
      Bei Zahlungspflicht nur kumulativ bei (i) ausdrücklicher Zustimmung, (ii) Bestätigung der
      Kenntnisnahme des Verlusts und (iii) Bestätigung nach Art. 7 Abs. 2 oder Art. 8 Abs. 7.
      Bei datenbezahlten digitalen Inhalten (`verpflichtetZurZahlung = false`, Art. 3 Abs. 1a)
      entfallen (i) bis (iii) nach dem Wortlaut — sofortiger Verlust bei Erfüllungsbeginn! -/
  | m_digitaleInhalteNichtKoerperlich (erfuellungBegonnen : Bool)
      (verpflichtetZurZahlung : Bool) (ausdruecklicheZustimmung : Bool)
      (kenntnisnahmeVerlust : Bool) (bestaetigungArt7Abs2Oder8Abs7 : Bool)
deriving DecidableEq, Repr

/-- Mitgliedstaatliche Öffnungsklauseln in Art. 16 Abs. 2 und Abs. 3. -/
structure MitgliedstaatArt16Optionen where
  /-- Art. 16 Abs. 2: Mitgliedstaat weicht bei unerbetenen Hausbesuchen oder organisierten
      Ausflügen von den Ausnahmen Buchst. a, b, c und e ab (erhält also das Widerrufsrecht!). -/
  abweichungAbs2FuerABCE : Option Bool
  /-- Art. 16 Abs. 3: Mitgliedstaat sieht bei entgeltlichen Dienstleistungen auf ausdrücklich
      angeforderten Reparaturbesuch den Verlust nach vollständiger Erbringung schon mit bloßer
      vorheriger ausdrücklicher Zustimmung (ohne gesonderte Verlust-Kenntnisnahme) vor. -/
  reparaturOptionAbs3 : Option Bool
deriving DecidableEq, Repr

/-- Hilfsfunktion: Prüft für Buchst. a, b, c und e, ob Art. 16 Abs. 2 bei einem unerbetenen
    Hausbesuch oder organisierten Ausflug die Ausnahme wieder aufhebt. -/
private def pruefeAbs2Abweichung (weg : Vertriebsweg) (opt : MitgliedstaatArt16Optionen) :
    Ergebnis :=
  match istUnerbetenerBesuchOderAusflug weg with
  | .ja =>
    match opt.abweichungAbs2FuerABCE with
    | some true => .nein   -- Mitgliedstaat weicht von Ausnahme ab → Widerrufsrecht besteht!
    | some false => .ja    -- Keine Abweichung → Ausnahme greift.
    | none => .offen       -- Nationale Umsetzung unbekannt.
  | .nein => .ja
  | .offen =>
    match opt.abweichungAbs2FuerABCE with
    | some false => .ja    -- Keine MS-Abweichung → Ausnahme greift unabhängig vom Besuch.
    | some true | none => .offen

/-- Art. 16 Abs. 1 Buchst. a bis m, Abs. 2 und Abs. 3: Ist das Widerrufsrecht ausgeschlossen?
    * `.ja`: Widerrufsrecht nach Art. 16 ausgeschlossen.
    * `.nein`: Ausnahme greift nicht (Widerrufsrecht bleibt erhalten).
    * `.offen`: Ergebnis hängt von nicht übergebener mitgliedstaatlicher Option nach Abs. 2 oder
      Abs. 3, ungeklärter Ansprache nach Art. 2 Nr. 8 Buchst. c oder ungeklärter Rückgabeeignung
      nach Buchst. e ab. -/
def widerrufsrechtAusgeschlossenArt16 (weg : Vertriebsweg) (opt : MitgliedstaatArt16Optionen)
    (t : Art16AusnahmeTatbestand) : Ergebnis :=
  match t with
  | .keiner => .nein
  | .a_dienstleistungVollstaendig zahlung zustimmung kenntnis reparaturbesuch =>
    if !zahlung then
      -- Art. 16 Abs. 1 Buchst. a: „sofern der Vertrag den Verbraucher zur Zahlung verpflichtet“
      pruefeAbs2Abweichung weg opt
    else if !zustimmung then
      .nein
    else if kenntnis then
      pruefeAbs2Abweichung weg opt
    else if reparaturbesuch then
      -- Art. 16 Abs. 3: MS kann bei angefordertem Reparaturbesuch auf Kenntnisnahme verzichten
      match opt.reparaturOptionAbs3 with
      | some true => pruefeAbs2Abweichung weg opt
      | some false => .nein
      | none => .offen
    else
      .nein
  | .b_finanzmarktschwankungen => pruefeAbs2Abweichung weg opt
  | .c_massanfertigung => pruefeAbs2Abweichung weg opt
  | .d_schnellVerderblich => .ja
  | .e_hygieneWaren nichtGeeignet entsiegelt =>
    if !entsiegelt then
      .nein
    else
      match nichtGeeignet with
      | some false => .nein
      | none =>
        match pruefeAbs2Abweichung weg opt with
        | .nein => .nein
        | _ => .offen
      | some true => pruefeAbs2Abweichung weg opt
  | .f_untrennbarVermischt => .ja
  | .g_alkoholischeGetraenke liefertage schwankungen =>
    if liefertage > 30 && schwankungen then .ja else .nein
  | .h_dringendeReparatur istZusatz =>
    if istZusatz then .nein else .ja
  | .i_tonVideoSoftware entsiegelt =>
    if entsiegelt then .ja else .nein
  | .j_zeitungenZeitschriften istAbo =>
    if istAbo then .nein else .ja
  | .k_oeffentlicheVersteigerung => .ja
  | .l_terminbezogeneFreizeitOderBeherbergung mitTermin =>
    if mitTermin then .ja else .nein
  | .m_digitaleInhalteNichtKoerperlich begonnen zahlung zustimmung kenntnis bestaetigung =>
    if !begonnen then
      .nein
    else if !zahlung then
      -- Art. 16 Abs. 1 Buchst. m: „und, sofern der Vertrag den Verbraucher zur Zahlung verpflichtet,
      -- wenn i) ... ii) ... iii) ...“ — bei datenbezahlten Verträgen (Art. 3 Abs. 1a) greifen
      -- (i)–(iii) nicht!
      .ja
    else if zustimmung && kenntnis && bestaetigung then
      .ja
    else
      .nein

/-! ## Unabdingbarkeit (Art. 25) -/

/-- Art. 25 Satz 1: Ist ein Verzicht des Verbrauchers auf seine Rechte aus den
    Umsetzungsvorschriften wirksam? Bei Anwendbarkeit des Rechts eines Mitgliedstaats stets `.nein`. -/
def verbraucherVerzichtWirksam (rechtEinesMitgliedstaatsAnwendbar : Bool) : Ergebnis :=
  if rechtEinesMitgliedstaatsAnwendbar then .nein else .offen

/-- Art. 25 Satz 2: Ist eine Vertragsklausel, die unmittelbar oder mittelbar einen Verzicht oder
    eine Einschränkung der Richtlinienrechte bewirkt, für den Verbraucher bindend? -/
def einschraenkendeKlauselBindend (rechtEinesMitgliedstaatsAnwendbar : Bool)
    (bewirktVerzichtOderEinschraenkung : Bool) : Ergebnis :=
  if rechtEinesMitgliedstaatsAnwendbar && bewirktVerzichtOderEinschraenkung then
    .nein
  else
    .offen

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 13 Abs. 1 bis 3: 14-Tage-Rückzahlungsfrist (`14` vs. `15` Tage), Kappung von
    Express-Mehrkosten auf die günstigste Standardlieferung sowie Zurückbehaltungsrecht beim
    Kaufvertrag (entfällt bei Versandnachweis, Wareneingang, Selbstabholung oder Dienstleistung). -/
theorem art13_rueckzahlung_und_zurueckbehaltung :
    -- 14 vs. 15 Tage Rückzahlungsfrist
    rueckzahlungRechtzeitig 14 = true ∧
    rueckzahlungRechtzeitig 15 = false ∧
    -- Standardlieferung (4,90 €) voll erstattet; Expresslieferung (14,90 €) auf 4,90 € gekappt
    erstattungsbetragCent 5000 490 490 false = 5490 ∧
    erstattungsbetragCent 5000 1490 490 true = 5490 ∧
    -- Zurückbehaltungsrecht beim Kaufvertrag
    unternehmerDarfRueckzahlungZurueckbehalten .kaufvertrag false false false = true ∧
    unternehmerDarfRueckzahlungZurueckbehalten .kaufvertrag false false true = false ∧
    unternehmerDarfRueckzahlungZurueckbehalten .kaufvertrag false true false = false ∧
    unternehmerDarfRueckzahlungZurueckbehalten .kaufvertrag true false false = false ∧
    -- Kein Zurückbehaltungsrecht bei Dienstleistungen
    unternehmerDarfRueckzahlungZurueckbehalten .dienstleistungsvertrag false false false = false := by
  decide

/-- Art. 14 Abs. 1 bis 4: Rücksendefrist (`14` vs. `15` Tage), Rücksendekosten-Umkehr bei
    fehlender Info nach Art. 6 Abs. 1 Buchst. i, AGV-Abholpflicht bei sperrigen Waren,
    Wertverlust-Haftung sowie Wertersatz bei Dienstleistungen (einschl. AGV-Datenträgerpflicht
    nach Art. 7 Abs. 3) und digitalen Inhalten. -/
theorem art14_ruecksendung_und_wertersatz :
    let web := Vertriebsweg.fernabsatz .onlineBenutzeroberflaeche
    let agv := Vertriebsweg.ausserhalbGeschaeftsraeume (.abschlussAusserhalb false)
    -- Rücksendefrist 14 vs. 15 Tage; entbehrlich bei Selbstabholung
    ruecksendungRechtzeitig 14 false = true ∧
    ruecksendungRechtzeitig 15 false = false ∧
    ruecksendungRechtzeitig 30 true = true ∧
    -- Rücksendekosten: Verbraucher trägt sie nur bei Information + fehlender Übernahme + keiner AGV-Abholpflicht
    traegerRuecksendekosten web false true false false = .verbraucher ∧
    traegerRuecksendekosten web false false false false = .unternehmer ∧
    traegerRuecksendekosten web true true false false = .unternehmer ∧
    traegerRuecksendekosten agv false true true true = .unternehmer ∧
    -- Wertverlust (Art. 14 Abs. 2)
    wertverlustHaftung true true (some true) = .ja ∧
    wertverlustHaftung true true (some false) = .nein ∧
    wertverlustHaftung true true none = .offen ∧
    wertverlustHaftung false true (some true) = .nein ∧
    -- Wertersatz bei Dienstleistungen (Art. 14 Abs. 3 vs. Abs. 4 Buchst. a)
    dienstleistungsWertersatzGeschuldet ⟨web, true, true, true, false⟩ = .ja ∧
    dienstleistungsWertersatzGeschuldet ⟨agv, true, true, true, true⟩ = .ja ∧
    -- AGV ohne dauerhaften Datenträger (Art. 7 Abs. 3) → kein Wertersatz!
    dienstleistungsWertersatzGeschuldet ⟨agv, true, true, true, false⟩ = .nein ∧
    -- Fehlende Belehrung Art. 6 Abs. 1 Buchst. h oder j oder fehlendes Verlangen → kein Wertersatz!
    dienstleistungsWertersatzGeschuldet ⟨web, false, true, true, true⟩ = .nein ∧
    dienstleistungsWertersatzGeschuldet ⟨web, true, false, true, true⟩ = .nein ∧
    dienstleistungsWertersatzGeschuldet ⟨web, true, true, false, true⟩ = .nein ∧
    -- Wertersatz bei digitalen Inhalten (Art. 14 Abs. 4 Buchst. b): fehlt eine von 3 Voraussetzungen → nein
    wertersatzDigitaleInhalteGeschuldet false true true = .nein ∧
    wertersatzDigitaleInhalteGeschuldet true false true = .nein ∧
    wertersatzDigitaleInhalteGeschuldet true true false = .nein := by
  decide

/-- Universeller Satz zu Art. 14 Abs. 2 Satz 2: Ohne Widerrufsbelehrung nach Art. 6 Abs. 1
    Buchst. h haftet der Verbraucher **in keinem Fall** für einen Wertverlust der Waren. -/
theorem art14_2_kein_wertverlust_ohne_belehrung (wertverlust : Bool) (umgang : Option Bool) :
    wertverlustHaftung false wertverlust umgang = .nein := by
  simp [wertverlustHaftung]

/-- Universeller Satz zu Art. 14 Abs. 4 Buchst. a (Null-Wertersatz-Sanktion, vgl. EuGH C-97/22
    *DC/HJ*): Fehlt die Belehrung nach Art. 6 Abs. 1 Buchst. h oder j oder das ausdrückliche
    Verlangen, schuldet der Verbraucher für vor Widerruf erbrachte Dienstleistungen keinen
    Wertersatz. -/
theorem art14_4_a_kein_wertersatz_ohne_belehrung_oder_verlangen (f : DienstleistungsWertersatzFall)
    (h : f.belehrtArt6h = false ∨ f.belehrtArt6j = false ∨ f.ausdruecklichesVerlangen = false) :
    dienstleistungsWertersatzGeschuldet f = .nein := by
  unfold dienstleistungsWertersatzGeschuldet
  rcases h with h | h | h <;> simp [h]

/-- Art. 16 Abs. 1 Buchst. a bis m: Kernbeispiele, Gegenausnahmen (Buchst. g `30` vs. `31` Tage,
    Buchst. h Zusatzleistungen, Buchst. j Abonnements, Buchst. e und i versiegelt vs. entsiegelt,
    Buchst. l mit vs. ohne Termin). -/
theorem art16_ausnahmen_und_gegenausnahmen :
    let web := Vertriebsweg.fernabsatz .onlineBenutzeroberflaeche
    let stdOpt : MitgliedstaatArt16Optionen := ⟨some false, some false⟩
    widerrufsrechtAusgeschlossenArt16 web stdOpt .keiner = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt .c_massanfertigung = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt .d_schnellVerderblich = .ja ∧
    -- Versiegelte Hygiene- und Audio-/Software-Waren (Buchst. e und i)
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren (some true) false) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren (some true) true) = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren (some false) true) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren none true) = .offen ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.i_tonVideoSoftware false) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.i_tonVideoSoftware true) = .ja ∧
    -- Alkoholische Getränke (Buchst. g): erst nach > 30 Tagen (`30` vs. `31`)
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.g_alkoholischeGetraenke 30 true) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.g_alkoholischeGetraenke 31 true) = .ja ∧
    -- Dringende Reparatur (Buchst. h): Gegenausnahme für nicht verlangte Zusatzleistungen
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.h_dringendeReparatur false) = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.h_dringendeReparatur true) = .nein ∧
    -- Zeitungen (Buchst. j): Gegenausnahme für Abonnements
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.j_zeitungenZeitschriften false) = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.j_zeitungenZeitschriften true) = .nein ∧
    -- Freizeit/Beherbergung (Buchst. l): nur mit spezifischem Termin oder Zeitraum
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.l_terminbezogeneFreizeitOderBeherbergung true) = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.l_terminbezogeneFreizeitOderBeherbergung false) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt .k_oeffentlicheVersteigerung = .ja := by
  decide

/-- Art. 16 Abs. 1 Buchst. e i. V. m. EuGH Rs. C-681/17 (*slewo*): Das bloße Entfernen einer
    Schutzfolie bzw. Versiegelung genügt für den Ausschluss des Widerrufsrechts nicht — die Ware
    muss zusätzlich aus Gründen des Gesundheitsschutzes oder aus Hygienegründen nicht zur Rückgabe
    geeignet sein. Ist sie nach Reinigung/Desinfektion rückgabefähig (z. B. Matratze mit entfernter
    Schutzfolie wie in *slewo*, `nichtZurRueckgabeGeeignet = some false`), greift Buchst. e
    universell nicht (`.nein`); bei ungeklärter Rückgabeeignung bleibt das Ergebnis `.offen`. -/
theorem art16_1_e_hygiene_slewo_c681_17 (weg : Vertriebsweg) (opt : MitgliedstaatArt16Optionen)
    (entsiegelt : Bool) :
    let web := Vertriebsweg.fernabsatz .onlineBenutzeroberflaeche
    let stdOpt : MitgliedstaatArt16Optionen := ⟨some false, some false⟩
    widerrufsrechtAusgeschlossenArt16 weg opt (.e_hygieneWaren (some false) entsiegelt) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren (some false) true) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren none true) = .offen ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren none false) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt (.e_hygieneWaren (some true) true) = .ja := by
  cases entsiegelt <;> simp [widerrufsrechtAusgeschlossenArt16, pruefeAbs2Abweichung,
    istUnerbetenerBesuchOderAusflug]

/-- Art. 16 Abs. 1 Buchst. m und Buchst. a i. V. m. Art. 3 Abs. 1a: Kumulative dreistufige
    Schutzprüfung bei entgeltlichen nicht-körperlichen digitalen Inhalten — und scharfe
    Schutz-Asymmetrie bei datenbezahlten Verträgen (Art. 3 Abs. 1a, ohne Zahlungspflicht), bei
    denen das Widerrufsrecht nach dem Wortlaut sofort mit Erfüllungsbeginn (Buchst. m) bzw.
    vollständiger Erbringung (Buchst. a) auch **ohne** Zustimmung, Kenntnisnahme und Bestätigung
    erlischt! (Datenschutzrechtliche Rechte nach der DSGVO — insbesondere Einwilligungswiderruf
    und Löschungsanspruch nach Art. 17 Abs. 1 Buchst. b DSGVO, vgl.
    `EuLawLean/DSGVO/Betroffenenrechte.lean` — bleiben unberührt, ersetzen aber nicht das
    vertragliche Widerrufsrecht nach Art. 9–15 VRR.) -/
theorem art16_m_und_a_entgelt_vs_datenbezahlung :
    let web := Vertriebsweg.fernabsatz .onlineBenutzeroberflaeche
    let stdOpt : MitgliedstaatArt16Optionen := ⟨some false, some false⟩
    -- Entgeltliche digitale Inhalte (Buchst. m): alle 3 Voraussetzungen kumulativ erforderlich
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.m_digitaleInhalteNichtKoerperlich true true true true true) = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.m_digitaleInhalteNichtKoerperlich true true false true true) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.m_digitaleInhalteNichtKoerperlich true true true false true) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.m_digitaleInhalteNichtKoerperlich true true true true false) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.m_digitaleInhalteNichtKoerperlich false true true true true) = .nein ∧
    -- Datenbezahlte digitale Inhalte (Art. 3 Abs. 1a, zahlung = false): sofortiger Verlust ohne (i)–(iii)!
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.m_digitaleInhalteNichtKoerperlich true false false false false) = .ja ∧
    -- Entgeltliche Dienstleistung (Buchst. a): Zustimmung UND Kenntnisnahme nötig
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.a_dienstleistungVollstaendig true true true false) = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.a_dienstleistungVollstaendig true true false false) = .nein ∧
    -- Datenbezahlte digitale Dienstleistung (Art. 3 Abs. 1a, zahlung = false): Verlust ohne Zustimmung/Kenntnisnahme!
    widerrufsrechtAusgeschlossenArt16 web stdOpt
      (.a_dienstleistungVollstaendig false false false false) = .ja := by
  decide

/-- Art. 16 Abs. 2 und Abs. 3: Mitgliedstaatliche Öffnungsklauseln bei unerbetenen Hausbesuchen
    (inkl. Art. 2 Nr. 8 Buchst. c) und Ausflügen (Abweichung von Buchst. a, b, c, e — nicht aber
    von d oder m!) sowie bei ausdrücklich angeforderten Reparaturbesuchen (Abs. 3). -/
theorem art16_abs2_und_abs3_mitgliedstaatliche_optionen :
    let hausbesuch := Vertriebsweg.ausserhalbGeschaeftsraeume (.abschlussAusserhalb true)
    let anspracheOffen :=
      Vertriebsweg.ausserhalbGeschaeftsraeume (.unmittelbarerAnschlussNachAnsprache none)
    let web := Vertriebsweg.fernabsatz .onlineBenutzeroberflaeche
    let optAbweichung : MitgliedstaatArt16Optionen := ⟨some true, some false⟩
    let optKeineAbweichung : MitgliedstaatArt16Optionen := ⟨some false, some false⟩
    let optUnbekannt : MitgliedstaatArt16Optionen := ⟨none, none⟩
    let optReparatur : MitgliedstaatArt16Optionen := ⟨some false, some true⟩
    -- Art. 16 Abs. 2: MS schützt bei unerbetenem Hausbesuch auch bei Maßanfertigung (c) und Hygiene (e)
    widerrufsrechtAusgeschlossenArt16 hausbesuch optAbweichung .c_massanfertigung = .nein ∧
    widerrufsrechtAusgeschlossenArt16 hausbesuch optAbweichung
      (.e_hygieneWaren (some true) true) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 hausbesuch optUnbekannt .c_massanfertigung = .offen ∧
    -- Art. 2 Nr. 8 Buchst. c mit ungeklärtem Hausbesuchszusammenhang: bei MS-Abweichung offen, ohne Abweichung .ja
    widerrufsrechtAusgeschlossenArt16 anspracheOffen optAbweichung .c_massanfertigung = .offen ∧
    widerrufsrechtAusgeschlossenArt16 anspracheOffen optKeineAbweichung .c_massanfertigung = .ja ∧
    -- Aber Abs. 2 umfasst Buchst. d (verderblich) und m (digitale Inhalte) NICHT!
    widerrufsrechtAusgeschlossenArt16 hausbesuch optAbweichung .d_schnellVerderblich = .ja ∧
    widerrufsrechtAusgeschlossenArt16 hausbesuch optAbweichung
      (.m_digitaleInhalteNichtKoerperlich true true true true true) = .ja ∧
    -- Art. 16 Abs. 3: MS kann bei angefordertem Reparaturbesuch auf Verlust-Kenntnisnahme verzichten
    widerrufsrechtAusgeschlossenArt16 web optReparatur
      (.a_dienstleistungVollstaendig true true false true) = .ja ∧
    widerrufsrechtAusgeschlossenArt16 web optAbweichung
      (.a_dienstleistungVollstaendig true true false true) = .nein ∧
    widerrufsrechtAusgeschlossenArt16 web optUnbekannt
      (.a_dienstleistungVollstaendig true true false true) = .offen := by
  decide

/-- Art. 25: Unabdingbarkeit der Richtlinie — bei Anwendbarkeit des Rechts eines Mitgliedstaats
    ist jeder Verzicht des Verbrauchers unwirksam und jede einschränkende Vertragsklausel nicht
    bindend. -/
theorem art25_unabdingbarkeit_definition :
    verbraucherVerzichtWirksam true = .nein ∧
    verbraucherVerzichtWirksam false = .offen ∧
    einschraenkendeKlauselBindend true true = .nein ∧
    einschraenkendeKlauselBindend true false = .offen ∧
    einschraenkendeKlauselBindend false true = .offen := by
  decide

end EuLawLean.Verbraucherrechte
