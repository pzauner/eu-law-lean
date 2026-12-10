import EuLawLean.Verbraucherrechte.GeltungUndInformation

/-!
# Verbraucherrechte-Richtlinie: Widerrufsrecht, Fristen, Nichtaufklärung und Widerrufsfunktion (Art. 6 Abs. 1 Buchst. h, Art. 9, 10, 11, 11a, 16a Abs. 1 Buchst. s, 16b RL 2011/83/EU)

Fassung: Konsolidierte Fassung vom 27. 9. 2026 (`02011L0083-20260927`, einschließlich RL (EU)
2019/2161 und RL (EU) 2023/2673) der Richtlinie 2011/83/EU über die Rechte der Verbraucher;
ergänzend Erstfassung ABl. L 304 vom 22. 11. 2011 (`32011L0083`) für ErwG 41 und ErwG 43.

Geltungs- und Redaktionshinweis:
* Die 30-Tage-Öffnungsklausel in Art. 9 Abs. 1a (und der entsprechende Zusatz in Art. 10 Abs. 2)
  wurde durch RL (EU) 2019/2161 eingefügt.
* Die elektronische Widerrufsfunktion in Art. 11a („Vertrag widerrufen“ und „Widerruf
  bestätigen“), der zugehörige Informationszusatz in Art. 6 Abs. 1 Buchst. h sowie Kapitel IIIa
  (Art. 16a bis 16e für Finanzdienstleistungen im Fernabsatz) wurden durch RL (EU) 2023/2673
  eingefügt und sind von den Mitgliedstaaten ab dem 19. Juni 2026 anzuwenden; in der
  konsolidierten Fassung vom 27. 9. 2026 (`02011L0083-20260927`) stehen sie vollständig in Kraft.
* Redaktionsfehler im deutschen Amtsblatt (RL (EU) 2023/2673 Fußnote `*4`, fortgeführt als
  Fußnote `(10)` zu Art. 16b Abs. 7 Buchst. b in `02011L0083-20260927`): bezeichnet RL (EU)
  2023/2225 fälschlich als Richtlinie „über Wohnimmobilienkreditverträge für Verbraucher“ statt
  über Verbraucherkreditverträge (Verwechslung mit RL 2014/17/EU in Fußnote `(9)`).

Modelliert:
* Art. 9 Abs. 1, 1a und 2: reguläre 14-Tage-Widerrufsfrist bei Fernabsatz- und außerhalb von
  Geschäftsräumen geschlossenen Verträgen; mitgliedstaatliche 30-Tage-Verlängerungsoption bei
  unerbetenen Hausbesuchen und organisierten Ausflügen (Abs. 1a, inkl. Art. 2 Nr. 8 Buchst. c);
  Fristbeginn nach Vertragstyp (Abs. 2 Buchst. a: Dienstleistungsvertrag ab Vertragsschluss;
  Buchst. b: Kaufvertrag ab physischem Besitz einschl. Ziff. i letzte Ware bei einheitlicher
  Bestellung, Ziff. ii letzte Teilsendung oder letztes Stück, Ziff. iii erste Ware bei
  regelmäßiger Lieferung; Buchst. c: unbegrenzte Versorgung mit Wasser/Gas/Strom, Fernwärme und
  nicht-körperliche digitale Inhalte ab Vertragsschluss).
* Art. 10 Abs. 1 und 2: Verlängerung der Widerrufsfrist bei unterlassener Belehrung nach Art. 6
  Abs. 1 Buchst. h um 12 Monate nach Ablauf der ursprünglichen Widerrufsfrist (insgesamt 14 Tage
  plus 12 Monate bzw. 30 Tage plus 12 Monate bei Art. 9 Abs. 1a); Nachholung der Belehrung binnen
  12 Monaten ab dem in Art. 9 Abs. 2 genannten Tag lässt die 14- bzw. 30-Tage-Frist ab Erhalt
  laufen.
* Kontrast zu Art. 16b Abs. 1, Abs. 2 Buchst. c und Abs. 6 (Finanzdienstleistungen im Fernabsatz,
  Art. 3 Abs. 1b): 14 bzw. 30 Kalendertage (Altersversorgung), Fristhemmung bis Erhalt der
  Art.-16a-Informationen (Abs. 1 UAbs. 2 Buchst. b), 12-Monate-und-14-Tage-Höchstfrist bei
  fehlenden Vertragsinformationen, jedoch ausdrücklich kein Erlöschen bei unterlassener
  Widerrufsbelehrung nach Art. 16a Abs. 1 Buchst. p („ewiges Widerrufsrecht“ im Kontrast zu
  Art. 10 Abs. 1), Ausschluss bei beiderseits voll erfülltem Vertrag auf ausdrückliches Verlangen
  des Verbrauchers (Abs. 2 Buchst. c) sowie Vorrang sektorspezifischer Unionsrechtsakte (Abs. 6,
  z. B. Art. 26 RL (EU) 2023/2225, Art. 186 RL 2009/138/EG, Art. 14 RL 2014/17/EU).
* Art. 11 Abs. 1 bis 4: formfreie eindeutige Erklärung oder Muster-Widerrufsformular (Anhang I
  Teil B), Fristwahrung durch rechtzeitige Absendung (Abs. 2), freiwilliges Web-Formular mit
  Eingangsbestätigung (Abs. 3) und Beweislast beim Verbraucher (Abs. 4).
* Art. 11a Abs. 1 bis 5 i. V. m. Art. 6 Abs. 1 Buchst. h, Art. 3 Abs. 1b, Art. 16a Abs. 1
  Buchst. s und Art. 16b Abs. 1 UAbs. 2 Buchst. b: Pflicht zur elektronischen Widerrufsfunktion
  bei über Online-Benutzeroberflächen geschlossenen Fernabsatzverträgen (einschließlich
  Finanzdienstleistungen), zweistufige Beschriftung („Vertrag widerrufen“ und ausschließlich
  „Widerruf bestätigen“), unverzügliche Eingangsbestätigung auf dauerhaftem Datenträger sowie
  Systemkontrast bei fehlender Widerrufsfunktion (Auslegungslesart über Art. 6 Abs. 1 Buchst. h →
  Art. 10 bei allgemeinen Verträgen vs. unmittelbare gesetzliche Fristhemmung über Art. 16a Abs. 1
  Buchst. s → Art. 16b Abs. 1 UAbs. 2 Buchst. b bei Finanzdienstleistungen).

Lesarten:
* `LesartArt11aFehlend` zu den zivilrechtlichen Folgen einer unterlassenen Widerrufsfunktion nach
  Art. 11a bei allgemeinen Verträgen (`GeltungsModus.voll`, trotz sonstiger Belehrung nach Art. 6
  Abs. 1 Buchst. h): `keineFristverlaengerungNurArt24` geht davon aus, dass das Fehlen der
  Funktion allein Sanktionen nach Art. 23 und 24 auslöst (Wortlaut „gegebenenfalls“ in Art. 6
  Abs. 1 Buchst. h); `fristverlaengerungUeberArt6h` leitet aus der fehlenden Pflichtangabe über
  Bestehen und Platzierung der Widerrufsfunktion in Art. 6 Abs. 1 Buchst. h über Art. 10 Abs. 1
  mittelbar die 12-Monats-Verlängerung ab. Bei Fernabsatz-Finanzdienstleistungen (Art. 3 Abs. 1b)
  gilt Art. 10 nicht — dort greift statt dieser Auslegungslesart unmittelbar die gesetzliche
  Fristhemmung nach Art. 16a Abs. 1 Buchst. s i. V. m. Art. 16b Abs. 1 UAbs. 2 Buchst. b und
  UAbs. 3 Satz 1.

Nicht modelliert:
* Exakte kalendarische Fristberechnung für Schaltjahre, Monatslängen und Feiertagsverlängerungen
  nach VO (EWG, Euratom) Nr. 1182/71 (ErwG 41): 12 Monate werden parametrisiert
  (`tageProZwoelfMonate`, Standardbeispiel `365` Tage) und Kalendertage ganzzahlig ab dem
  Fristbeginn-Ereignistag gezählt (Tag 0 = Ereignistag, Tag 14 = letzter Fristtag).
* Ausübung des Widerrufsrechts beim Kaufvertrag schon vor physischer Besitzergreifung (ErwG 40)
  wird nicht durch eine untere Tagesgrenze gesperrt; für die Fristberechnung zählt die
  Obergrenze ab Fristbeginn.
* Muster-Widerrufsbelehrung und Muster-Widerrufsformular im Volltext (Anhang I Teil A und B),
  Zahlungsverbote während der Widerrufsfrist bei AGV (Art. 9 Abs. 3) sowie sonstige
  Sondervorschriften für Finanzdienstleistungen (Art. 16a im Übrigen, Art. 16b Abs. 2 Buchst. a–b,
  Abs. 4–5 und 7, Art. 16c bis 16e).
-/

namespace EuLawLean.Verbraucherrechte

open EuLawLean

/-! ## Wörtliche Zitate (`02011L0083-20260927` und `32011L0083`) -/

def art6_1_h : Zitat := zitat "02011L0083-20260927" "Art. 6 Abs. 1 Buchst. h"
  "im Falle des Bestehens eines Widerrufsrechts die Bedingungen, Fristen und Verfahren für die \
  Ausübung dieses Rechts gemäß Artikel 11 Absatz 1 sowie das Muster-Widerrufsformular gemäß \
  Anhang I Teil B und gegebenenfalls Informationen über das Bestehen und die Platzierung der \
  Widerrufsfunktion nach Artikel 11a;"

def art9_1 : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 1"
  "Sofern nicht eine der Ausnahmen gemäß Artikel 16 Anwendung findet, steht dem Verbraucher eine \
  Frist von 14 Tagen zu, in der er einen Fernabsatz- oder einen außerhalb von Geschäftsräumen \
  geschlossenen Vertrag ohne Angabe von Gründen und ohne andere Kosten als in Artikel 13 Absatz 2 \
  und Artikel 14 vorgesehen widerrufen kann."

def art9_1a : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 1a"
  "Zum Schutz der berechtigten Interessen der Verbraucher in Bezug auf aggressive oder \
  irreführende Vermarktungs- oder Verkaufspraktiken kann ein Mitgliedstaat Bestimmungen erlassen, \
  gemäß derer die in Absatz 1 genannte Widerrufsfrist von 14 Tagen auf 30 Tage verlängert wird, \
  wenn die Verträge im Zusammenhang mit unerbetenen Besuchen eines Unternehmers in der Wohnung \
  eines Verbrauchers oder im Zusammenhang mit Ausflügen geschlossen werden, die von einem \
  Unternehmer in der Absicht oder mit dem Ergebnis organisiert werden, dass für den Verkauf von \
  Produkten bei Verbrauchern geworben wird oder Produkte an Verbraucher verkauft werden. Diese \
  Bestimmungen müssen verhältnismäßig, nicht diskriminierend und aus Gründen des \
  Verbraucherschutzes gerechtfertigt sein."

def art9_2_einl : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 2"
  "Unbeschadet des Artikels 10 endet die in Absatz 1 genannte Widerrufsfrist wie folgt, wobei die \
  Dauer der Frist 30 Tage beträgt, sofern ein Mitgliedstaat Bestimmungen gemäß Absatz 1a erlassen \
  hat:"

def art9_2_a : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 2 Buchst. a"
  "bei Dienstleistungsverträgen 14 Tage ab dem Tag des Vertragsabschlusses,"

def art9_2_b : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 2 Buchst. b"
  "bei Kaufverträgen 14 Tage ab dem Tag, an dem der Verbraucher oder ein vom Verbraucher \
  benannter Dritter, der nicht der Beförderer ist, in den physischen Besitz der Waren gelangt,"

def art9_2_b_i : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 2 Buchst. b Ziff. i"
  "wenn der Verbraucher mehrere Waren im Rahmen einer einheitlichen Bestellung bestellt hat, die \
  getrennt geliefert werden, ab dem Tag, an dem der Verbraucher oder ein vom Verbraucher \
  benannter Dritter, der nicht der Beförderer ist, in den physischen Besitz der letzten Ware \
  gelangt,"

def art9_2_b_ii : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 2 Buchst. b Ziff. ii"
  "bei Lieferung einer Ware in mehreren Teilsendungen oder Stücken ab dem Tag, an dem der \
  Verbraucher oder ein vom Verbraucher benannter Dritter, der nicht der Beförderer ist, in den \
  physischen Besitz der letzten Teilsendung oder des letzten Stücks gelangt,"

def art9_2_b_iii : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 2 Buchst. b Ziff. iii"
  "bei Verträgen zur regelmäßigen Lieferung von Waren über einen festgelegten Zeitraum hinweg ab \
  dem Tag, an dem der Verbraucher oder ein vom Verbraucher benannter Dritter, der nicht der \
  Beförderer ist, in den physischen Besitz der ersten Ware gelangt,"

def art9_2_c : Zitat := zitat "02011L0083-20260927" "Art. 9 Abs. 2 Buchst. c"
  "bei Verträgen über die Lieferung von Wasser, Gas oder Strom, wenn sie nicht in einem \
  begrenzten Volumen oder in einer bestimmten Menge zum Verkauf angeboten werden, von Fernwärme \
  oder von digitalen Inhalten, die nicht auf einem körperlichen Datenträger geliefert werden, 14 \
  Tage ab dem Tag des Vertragsabschlusses."

def art10_1 : Zitat := zitat "02011L0083-20260927" "Art. 10 Abs. 1"
  "Hat der Unternehmer den Verbraucher nicht gemäß Artikel 6 Absatz 1 Buchstabe h über sein \
  Widerrufsrecht belehrt, so läuft die Widerrufsfrist 12 Monate nach Ablauf der ursprünglichen \
  Widerrufsfrist gemäß Artikel 9 Absatz 2 ab."

def art10_2 : Zitat := zitat "02011L0083-20260927" "Art. 10 Abs. 2"
  "Hat der Unternehmer dem Verbraucher die in Absatz 1 genannten Informationen binnen 12 Monaten \
  ab dem in Artikel 9 Absatz 2 genannten Tag erteilt, so endet die Widerrufsfrist 14 Tage oder, \
  sofern ein Mitgliedstaat Bestimmungen gemäß Artikel 9 Absatz 1a erlassen hat, 30 Tage nach dem \
  Tag, an dem der Verbraucher diese Informationen erhalten hat."

def art11_1 : Zitat := zitat "02011L0083-20260927" "Art. 11 Abs. 1"
  "Der Verbraucher informiert den Unternehmer vor Ablauf der Widerrufsfrist über seinen \
  Entschluss, den Vertrag zu widerrufen."

def art11_2 : Zitat := zitat "02011L0083-20260927" "Art. 11 Abs. 2"
  "Die in Artikel 9 Absatz 2 und in Artikel 10 genannte Widerrufsfrist ist gewahrt, wenn der \
  Verbraucher die Mitteilung über die Ausübung des Widerrufsrechts vor Ablauf der Widerrufsfrist \
  absendet."

def art11_3 : Zitat := zitat "02011L0083-20260927" "Art. 11 Abs. 3"
  "Der Unternehmer kann dem Verbraucher zusätzlich zu den in Absatz 1 genannten Möglichkeiten \
  auch die Wahl einräumen, entweder das Muster-Widerrufsformular des Anhangs I Teil B oder eine \
  entsprechende eindeutige Erklärung in beliebiger anderer Form auf der Webseite des Unternehmers \
  elektronisch auszufüllen und abzuschicken. In diesen Fällen hat der Unternehmer dem Verbraucher \
  unverzüglich auf einem dauerhaften Datenträger eine Bestätigung über den Eingang eines solchen \
  Widerrufs zu übermitteln."

def art11_4 : Zitat := zitat "02011L0083-20260927" "Art. 11 Abs. 4"
  "Die Beweislast für die Ausübung des Widerrufsrechts nach diesem Artikel obliegt dem \
  Verbraucher."

def art11a_1 : Zitat := zitat "02011L0083-20260927" "Art. 11a Abs. 1"
  "Bei Fernabsatzverträgen, die über eine Online-Benutzeroberfläche geschlossen werden, stellt \
  der Unternehmer sicher, dass der Verbraucher den Vertrag auch widerrufen kann, indem er eine \
  Widerrufsfunktion benutzt. Die Widerrufsfunktion wird gut lesbar mit den Worten „Vertrag \
  widerrufen“ oder einer entsprechenden eindeutigen Formulierung gekennzeichnet. Die \
  Widerrufsfunktion ist während der gesamten Widerrufsfrist durchgehend verfügbar. Sie ist auf \
  der Online-Benutzeroberfläche hervorgehoben platziert und für den Verbraucher leicht zugänglich."

def art11a_2 : Zitat := zitat "02011L0083-20260927" "Art. 11a Abs. 2"
  "Die Widerrufsfunktion ermöglicht es dem Verbraucher, eine Online-Widerrufserklärung zu \
  versenden, mit der der Unternehmer von der Entscheidung des Verbrauchers, den Vertrag zu \
  widerrufen, in Kenntnis gesetzt wird."

def art11a_3 : Zitat := zitat "02011L0083-20260927" "Art. 11a Abs. 3"
  "Sobald der Verbraucher die Online-Widerrufserklärung gemäß Absatz 2 ausgefüllt hat, ermöglicht \
  der Unternehmer dem Verbraucher, ihm diese Erklärung mittels einer Bestätigungsfunktion zu \
  übermitteln. Diese Bestätigungsfunktion wird gut lesbar und ausschließlich mit den Worten \
  „Widerruf bestätigen“ oder einer entsprechenden eindeutigen Formulierung gekennzeichnet."

def art11a_4 : Zitat := zitat "02011L0083-20260927" "Art. 11a Abs. 4"
  "Sobald der Verbraucher die Bestätigungsfunktion aktiviert hat, übermittelt der Unternehmer dem \
  Verbraucher auf einem dauerhaften Datenträger unverzüglich eine Eingangsbestätigung, die unter \
  anderem den Inhalt der Widerrufserklärung sowie das Datum und die Uhrzeit ihres Eingangs \
  enthält."

def art11a_5 : Zitat := zitat "02011L0083-20260927" "Art. 11a Abs. 5"
  "Das Widerrufsrecht des Verbrauchers gilt als innerhalb der einschlägigen Widerrufsfrist \
  ausgeübt, wenn der Verbraucher die Online-Widerrufserklärung im Sinne dieses Artikels vor \
  Ablauf dieser Frist abgegeben hat."

def art16a_1_s : Zitat := zitat "02011L0083-20260927" "Art. 16a Abs. 1 Buchst. s"
  "praktische Hinweise und Verfahren zur Ausübung des Widerrufsrechts nach Artikel 16b Absatz 1, \
  darunter Telefonnummer und E-Mail-Adresse des Unternehmers oder Angaben zu anderen einschlägigen \
  Kommunikationsmitteln für die Übermittlung der Widerrufserklärung, und bei über eine \
  Online-Benutzeroberfläche geschlossenen Finanzdienstleistungsverträgen Informationen über das \
  Bestehen und die Platzierung der Widerrufsfunktion nach Artikel 11a;"

def art16b_1_uabs1 : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 1 UAbs. 1"
  "Die Mitgliedstaaten stellen sicher, dass der Verbraucher den Vertrag innerhalb einer Frist von \
  14 Kalendertagen widerrufen kann, ohne eine Vertragsstrafe zahlen oder Gründe nennen zu müssen. \
  Bei Fernabsatzverträgen über die Altersversorgung von Einzelpersonen wird diese Frist auf 30 \
  Kalendertage verlängert."

def art16b_1_uabs2_b : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 1 UAbs. 2 Buchst. b"
  "an dem Tag, an dem der Verbraucher die Vertragsbedingungen und die Informationen nach Artikel \
  16a erhält, sofern dieser nach dem unter Buchstabe a dieses Unterabsatzes genannten Tag liegt."

def art16b_1_uabs3 : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 1 UAbs. 3"
  "Hat der Verbraucher die Vertragsbedingungen und die Informationen gemäß Artikel 16a nicht \
  erhalten, so endet die Widerrufsfrist auf jeden Fall zwölf Monate und 14 Tage nach Abschluss \
  des Fernabsatzvertrags. Dies gilt nicht, wenn der Verbraucher nicht über sein Widerrufsrecht \
  gemäß Artikel 16a Absatz 1 Buchstabe p belehrt wurde."

def art16b_2_c : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 2 Buchst. c"
  "Verträge, die auf ausdrückliches Verlangen des Verbrauchers von beiden Seiten bereits voll \
  erfüllt sind, bevor der Verbraucher sein Widerrufsrecht ausübt."

def art16b_6 : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 6"
  "Enthält ein anderer Unionsrechtsakt, der spezifische Finanzdienstleistungen regelt, \
  Vorschriften über das Widerrufsrecht, so gelten für diese spezifischen Finanzdienstleistungen \
  nur die Vorschriften über das Widerrufsrecht in dem genannten Unionsrechtsakt, sofern in dem \
  anderen Unionsrechtsakt nichts anderes bestimmt ist."

def erwg41_fristen : Zitat := zitat "32011L0083" "ErwG 41"
  "Deshalb sollten alle in dieser Richtlinie genannten Fristen als in Kalendertagen ausgedrückt \
  zu verstehen sein. Ist für den Anfang einer nach Tagen bemessenen Frist der Zeitpunkt \
  maßgebend, zu dem ein Ereignis eintritt oder eine Handlung vorgenommen wird, so sollte bei der \
  Berechnung dieser Frist der Tag nicht mitgerechnet werden, auf den das Ereignis oder die \
  Handlung fällt."

def erwg43_nichtaufklaerung : Zitat := zitat "32011L0083" "ErwG 43"
  "Wurde der Verbraucher vor dem Abschluss eines Fernabsatzvertrags oder außerhalb von \
  Geschäftsräumen geschlossenen Vertrags vom Unternehmer nicht angemessen informiert, so sollte \
  sich die Widerrufsfrist verlängern. Damit jedoch Rechtssicherheit bezüglich der Dauer der \
  Widerrufsfrist gewährleistet ist, sollte eine Begrenzung der Frist auf zwölf Monate eingeführt \
  werden."

/-! ## Widerrufsfrist, 30-Tage-Option und Fristbeginn (Art. 9) -/

/-- Reguläre Widerrufsfrist nach Art. 9 Abs. 1: 14 Kalendertage. -/
def widerrufsfristRegulaerTage : Nat := 14

/-- Optionale verlängerte Widerrufsfrist nach Art. 9 Abs. 1a: 30 Kalendertage. -/
def widerrufsfristVerlaengertArt9Abs1aTage : Nat := 30

/-- Referenzwert für 12 Monate in einem Standard-Kalenderjahr (365 Tage; Schaltjahre haben 366
    Tage und können über den Parameter `tageProZwoelfMonate` abgebildet werden). -/
def zwoelfMonateStandardTage : Nat := 365

/-- Mitgliedstaatliche Ausübung der 30-Tage-Option nach Art. 9 Abs. 1a für unerbetene Hausbesuche
    und organisierte Ausflüge. -/
inductive MitgliedstaatArt9Abs1aOption where
  /-- Mitgliedstaat belässt es bei der regulären 14-Tage-Frist. -/
  | regulaer14Tage
  /-- Mitgliedstaat verlängert nach Art. 9 Abs. 1a auf 30 Tage. -/
  | verlaengert30Tage
  /-- Nationale Umsetzung nicht bekannt. -/
  | unbekannt
deriving DecidableEq, Repr

/-- Ursprüngliche Widerrufsfrist in Kalendertagen nach Art. 9 Abs. 1 und Abs. 1a (sofern keine
    Ausnahme nach Art. 16 eingreift).
    * Im Geschäftsraum besteht kein unionsrechtliches Widerrufsrecht (`none`).
    * Bei unerbetenen Hausbesuchen und organisierten Ausflügen (einschließlich Art. 2 Nr. 8
      Buchst. c bei vorangehender Ansprache im Rahmen eines unerbetenen Hausbesuchs) hängt die
      Frist (14 vs. 30 Tage) von der nationalen Umsetzung nach Art. 9 Abs. 1a ab (`none` bei
      `.unbekannt` oder ungeklärtem Hausbesuchszusammenhang bei 30-Tage-Option).
    * Bei sonstigen Fernabsatz- und Außergeschäftsraumverträgen stets 14 Tage. -/
def urspruenglicheWiderrufsfristTage (weg : Vertriebsweg)
    (opt : MitgliedstaatArt9Abs1aOption) : Option Nat :=
  if !istFernabsatzOderAGV weg then
    none
  else
    match istUnerbetenerBesuchOderAusflug weg with
    | .ja =>
      match opt with
      | .regulaer14Tage => some widerrufsfristRegulaerTage
      | .verlaengert30Tage => some widerrufsfristVerlaengertArt9Abs1aTage
      | .unbekannt => none
    | .nein => some widerrufsfristRegulaerTage
    | .offen =>
      match opt with
      | .regulaer14Tage => some widerrufsfristRegulaerTage
      | .verlaengert30Tage | .unbekannt => none

/-- Liefergestaltung bei Kaufverträgen zur Bestimmung des Fristbeginns nach Art. 9 Abs. 2
    Buchst. b sowie Ziff. i bis iii. -/
inductive KaufLieferform where
  | einzellieferung
  | mehrereWarenGetrennt
  | mehrereTeilsendungenOderStuecke
  | regelmaessigeLieferungZeitraum
deriving DecidableEq, Repr

/-- Fristauslösendes Ereignis für den Beginn der Widerrufsfrist nach Art. 9 Abs. 2. -/
inductive FristbeginnEreignis where
  | vertragsabschluss
  | physischerBesitzWare
  | physischerBesitzLetzteWare
  | physischerBesitzLetzteTeilsendung
  | physischerBesitzErsteWare
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2: Bestimmt das fristauslösende Ereignis je nach Vertragsart und Lieferform.
    Bei Kaufverträgen ist der physische Besitz durch den Verbraucher oder einen von ihm benannten
    Dritten (der nicht der Beförderer ist) maßgeblich. -/
def widerrufsfristBeginn (art : Vertragsart) (lieferform : Option KaufLieferform) :
    Option FristbeginnEreignis :=
  match art with
  | .dienstleistungsvertrag | .digitaleDienstleistung
  | .digitaleInhalteNichtKoerperlich | .versorgungUnbegrenztOderFernwaerme =>
    some .vertragsabschluss
  | .kaufvertrag =>
    match lieferform with
    | some .einzellieferung => some .physischerBesitzWare
    | some .mehrereWarenGetrennt => some .physischerBesitzLetzteWare
    | some .mehrereTeilsendungenOderStuecke => some .physischerBesitzLetzteTeilsendung
    | some .regelmaessigeLieferungZeitraum => some .physischerBesitzErsteWare
    | none => none

/-! ## Nichtaufklärung und Nachholung der Widerrufsbelehrung (Art. 10) vs. Art. 16b -/

/-- Belehrungslage bezüglich Art. 6 Abs. 1 Buchst. h (Widerrufsbelehrung). -/
inductive BelehrungsLage where
  /-- Ordnungsgemäße Belehrung vor Vertragsabschluss nach Art. 6 Abs. 1 Buchst. h. -/
  | rechtzeitigBelehrt
  /-- Keine Belehrung nach Art. 6 Abs. 1 Buchst. h erfolgt. -/
  | nichtBelehrt
  /-- Belehrung wurde am Tag `tagSeitFristbeginn` ab dem in Art. 9 Abs. 2 genannten Tag
      nachgeholt (Art. 10 Abs. 2). -/
  | nachgeholtAmTag (tagSeitFristbeginn : Nat)
deriving DecidableEq, Repr

/-- Art. 10 Abs. 1 und 2: Berechnet den letzten Tag der Widerrufsfrist (gezählt in vollen
    Kalendertagen ab dem in Art. 9 Abs. 2 genannten Ereignistag).
    * `rechtzeitigBelehrt`: Ablauf nach `basisFristTage` (14 bzw. 30 Tage).
    * `nichtBelehrt` (Art. 10 Abs. 1): Ablauf 12 Monate nach Ablauf der ursprünglichen Frist
      (`basisFristTage + tageProZwoelfMonate`, also 379 bzw. 395 Tage im Standardjahr).
    * `nachgeholtAmTag k` (Art. 10 Abs. 2): Erfolgt die Nachholung binnen 12 Monaten ab dem
      Art.-9(2)-Tag (`k ≤ tageProZwoelfMonate`), endet die Frist nach `k + basisFristTage`.
      Erfolgt die Nachholung erst nach Ablauf dieser 12 Monate (`k > tageProZwoelfMonate`), greift
      Abs. 2 nach seinem Wortlaut nicht mehr — die Frist endet regulär nach Abs. 1 bei
      `basisFristTage + tageProZwoelfMonate` (wodurch dem Verbraucher weniger als 14 bzw. 30 Tage
      Bedenkzeit ab Nachholung verbleiben). -/
def widerrufsfristEndeTage (basisFristTage tageProZwoelfMonate : Nat)
    (belehrung : BelehrungsLage) : Nat :=
  match belehrung with
  | .rechtzeitigBelehrt => basisFristTage
  | .nichtBelehrt => basisFristTage + tageProZwoelfMonate
  | .nachgeholtAmTag k =>
    if k ≤ tageProZwoelfMonate then
      k + basisFristTage
    else
      basisFristTage + tageProZwoelfMonate

/-- Vorrang sektorspezifischer Unionsrechtsakte für das Widerrufsrecht bei
    Finanzdienstleistungen nach Art. 16b Abs. 6 (z. B. Art. 26 RL (EU) 2023/2225 für
    Verbraucherkredite, Art. 186 RL 2009/138/EG für Lebensversicherungen, Art. 14 RL 2014/17/EU
    für Wohnimmobilienkredite). -/
inductive SektoraleRegelungArt16bAbs6 where
  /-- Kein vorrangiger sektoraler Unionsrechtsakt → Art. 16b gilt. -/
  | keine
  /-- Spezifischer Unionsrechtsakt regelt Widerrufsrecht oder Bedenkzeit vorrangig → Art. 16b
      wird nach Abs. 6 verdrängt; Bestand des Widerrufsrechts richtet sich allein nach dem
      Sektorakt (`.offen` aus Sicht von Art. 16b). -/
  | vorrangSektorakt
  /-- Vorrang eines sektorspezifischen Unionsrechtsakts nicht geklärt. -/
  | unklar
deriving DecidableEq, Repr

/-- Kontrastnorm Art. 16b Abs. 1, Abs. 2 Buchst. c und Abs. 6 (Fernabsatzverträge über
    Finanzdienstleistungen): Besteht das Widerrufsrecht **nach Art. 16b** am Tag
    `tageSeitAbschluss` (bei Erhalt der Vertragsbedingungen am Abschlusstag bzw. bei Ausbleiben
    der Informationen)?
    * Greift ein vorrangiger sektorspezifischer Unionsrechtsakt nach Art. 16b Abs. 6 (z. B.
      Art. 26 RL (EU) 2023/2225, Art. 186 RL 2009/138/EG, Art. 14 RL 2014/17/EU), verdrängt dieser
      Art. 16b (`.offen` für den Bestand eines sektoralen Widerrufsrechts).
    * Ist der Vertrag auf ausdrückliches Verlangen des Verbrauchers bereits von beiden Seiten voll
      erfüllt (Art. 16b Abs. 2 Buchst. c), gilt das Widerrufsrecht nach Art. 16b nicht (`.nein`).
    * Wurde der Verbraucher nicht über sein Widerrufsrecht nach Art. 16a Abs. 1 Buchst. p
      belehrt, greift die 12-Monate-und-14-Tage-Höchstfrist nach Abs. 1 UAbs. 3 Satz 2 ausdrücklich
      **nicht** (unbefristetes Widerrufsrecht — Systembruch gegenüber Art. 10 Abs. 1!).
    * Wurde zwar über das Widerrufsrecht belehrt, fehlten aber sonstige Vertragsbedingungen oder
      Art.-16a-Informationen, endet die Frist nach Abs. 1 UAbs. 3 Satz 1 nach 12 Monaten und
      14 Tagen (nach dem Wortlaut selbst bei Altersvorsorgeverträgen mit 30-Tage-Grundfrist!). -/
def art16bWiderrufZeitlichMoeglich
    (sektoraleRegel : SektoraleRegelungArt16bAbs6)
    (beiderseitsVollErfuelltAufAusdruecklichesVerlangen : Bool)
    (istAltersversorgung : Bool)
    (sonstigeInfosArt16aErhalten : Bool) (ueberWiderrufsrechtBelehrt : Bool)
    (tageSeitAbschluss tageProZwoelfMonate : Nat) : Ergebnis :=
  match sektoraleRegel with
  | .vorrangSektorakt | .unklar => .offen
  | .keine =>
    if beiderseitsVollErfuelltAufAusdruecklichesVerlangen then
      .nein
    else
      let basisFrist := if istAltersversorgung then 30 else 14
      if !ueberWiderrufsrechtBelehrt then
        .ja
      else if !sonstigeInfosArt16aErhalten then
        if tageSeitAbschluss ≤ tageProZwoelfMonate + 14 then .ja else .nein
      else
        if tageSeitAbschluss ≤ basisFrist then .ja else .nein

/-! ## Ausübung des Widerrufs (Art. 11) und Widerrufsfunktion (Art. 11a, ab 19. 6. 2026) -/

/-- Gewählte Form der Widerrufserklärung nach Art. 11 und Art. 11a. -/
inductive Widerrufsform where
  | musterformularAnhangIB
  | sonstigeEindeutigeErklaerung
  | freiwilligesWebFormularArt11Abs3
  | widerrufsfunktionArt11a
  | nichtEindeutigeErklaerung
deriving DecidableEq, Repr

/-- Art. 11 Abs. 1, 2 und 4 sowie Art. 11a Abs. 5: Ist der Widerruf frist- und formgerecht
    ausgeübt?
    * Die Beweislast für die Ausübung obliegt dem Verbraucher (Art. 11 Abs. 4).
    * Zur Fristwahrung genügt die rechtzeitige Absendung bzw. Abgabe vor Fristablauf
      (`tagAbsendung ≤ fristEndeTage`, Art. 11 Abs. 2 und Art. 11a Abs. 5). -/
def widerrufWirksamAusgeuebt (fristEndeTage tagAbsendung : Nat) (form : Widerrufsform)
    (nachweisDurchVerbraucher : Option Bool) : Ergebnis :=
  match nachweisDurchVerbraucher with
  | some false => .nein
  | none => .offen
  | some true =>
    match form with
    | .nichtEindeutigeErklaerung => .nein
    | .musterformularAnhangIB | .sonstigeEindeutigeErklaerung
    | .freiwilligesWebFormularArt11Abs3 | .widerrufsfunktionArt11a =>
      if tagAbsendung ≤ fristEndeTage then .ja else .nein

/-- Art. 11a Abs. 1 i. V. m. Art. 3 Abs. 1b (anzuwenden ab 19. 6. 2026): Ist der Unternehmer zur
    Bereitstellung der elektronischen Widerrufsfunktion verpflichtet?
    Gilt bei über eine Online-Benutzeroberfläche geschlossenen Fernabsatzverträgen im vollen
    Geltungsbereich sowie im Sonderregime für Fernabsatz-Finanzdienstleistungen (Art. 3 Abs. 1b),
    sofern ein Widerrufsrecht besteht. -/
def art11aWiderrufsfunktionPflichtig (modus : GeltungsModus) (weg : Vertriebsweg)
    (widerrufsrechtBesteht : Bool) : Bool :=
  let modusErfasst :=
    match modus with
    | .voll | .sonderregimeFinanzFernabsatz => true
    | .teilgeltungPauschalreise | .teilgeltungPersonenbefoerderung | .ausgeschlossen => false
  let ueberOnlineOberflaeche :=
    match weg with
    | .fernabsatz .onlineBenutzeroberflaeche => true
    | _ => false
  modusErfasst && ueberOnlineOberflaeche && widerrufsrechtBesteht

/-- Prüfkriterien für die Ausgestaltung der elektronischen Widerrufsfunktion nach Art. 11a
    Abs. 1 bis 4. -/
structure WiderrufsfunktionPruefung where
  /-- Abs. 1 Satz 2: Gut lesbar mit „Vertrag widerrufen“ oder entsprechender eindeutiger
      Formulierung gekennzeichnet. -/
  widerrufsbuttonEindeutig : Option Bool
  /-- Abs. 1 Satz 3: Während der gesamten Widerrufsfrist durchgehend verfügbar. -/
  durchgehendVerfuegbar : Bool
  /-- Abs. 1 Satz 4: Hervorgehoben platziert und leicht zugänglich. -/
  hervorgehobenUndLeichtZugaenglich : Option Bool
  /-- Abs. 2 Buchst. a bis c: Online-Widerrufserklärung ermöglicht einfache Angabe/Bestätigung
      von Name, Vertragsidentifizierung und elektronischem Kommunikationsmittel. -/
  onlineErklaerungVollstaendig : Bool
  /-- Abs. 3 Satz 2: Bestätigungsfunktion gut lesbar und **ausschließlich** mit „Widerruf
      bestätigen“ oder einer entsprechenden eindeutigen Formulierung gekennzeichnet. -/
  bestaetigungsbuttonAusschliesslich : Option Bool
  /-- Abs. 4: Unverzügliche Eingangsbestätigung auf dauerhaftem Datenträger mit Inhalt, Datum
      und Uhrzeit des Eingangs. -/
  eingangsbestaetigungDauerhafterDatentraeger : Bool
deriving DecidableEq, Repr

/-- Art. 11a Abs. 1 bis 4: Entspricht die bereitgestellte Widerrufsfunktion sämtlichen
    gesetzlichen Vorgaben? -/
def art11aFunktionKonform (p : WiderrufsfunktionPruefung) : Ergebnis :=
  if !p.durchgehendVerfuegbar || !p.onlineErklaerungVollstaendig ||
      !p.eingangsbestaetigungDauerhafterDatentraeger then
    .nein
  else
    match p.widerrufsbuttonEindeutig, p.hervorgehobenUndLeichtZugaenglich,
        p.bestaetigungsbuttonAusschliesslich with
    | some false, _, _ | _, some false, _ | _, _, some false => .nein
    | some true, some true, some true => .ja
    | _, _, _ => .offen

/-- Lesarten zur zivilrechtlichen Rechtsfolge bei pflichtwidrigem Fehlen der Widerrufsfunktion
    nach Art. 11a bei allgemeinen Verträgen (`GeltungsModus.voll`, trotz sonstiger Belehrung nach
    Art. 6 Abs. 1 Buchst. h):
    * `keineFristverlaengerungNurArt24`: Art. 11a selbst sieht weder eine Nichtbindung (anders als
      Art. 8 Abs. 2) noch eine eigene Fristverlängerung vor; bei isoliertem Fehlen greifen
      Sanktionen nach Art. 23 und 24, die Widerrufsfrist bleibt unverlängert.
    * `fristverlaengerungUeberArt6h`: Das Fehlen der Widerrufsfunktion macht die nach Art. 6
      Abs. 1 Buchst. h geschuldete Information über deren Bestehen und Platzierung unmöglich und
      löst daher über Art. 10 Abs. 1 die 12-Monats-Verlängerung aus.
    Hinweis: Bei Fernabsatz-Finanzdienstleistungen (`GeltungsModus.sonderregimeFinanzFernabsatz`,
    Art. 3 Abs. 1b) gilt Art. 10 **nicht**; dort gehört die Information zur Widerrufsfunktion
    zwingend zu Art. 16a Abs. 1 Buchst. s und ihr Fehlen hemmt die Frist unmittelbar kraft Gesetzes
    über Art. 16b Abs. 1 UAbs. 2 Buchst. b (gedeckelt auf 12 Monate und 14 Tage nach UAbs. 3
    Satz 1). -/
inductive LesartArt11aFehlend where
  | keineFristverlaengerungNurArt24
  | fristverlaengerungUeberArt6h
deriving DecidableEq, Repr

/-- Status der Widerrufsfunktion nach Art. 11a und der zugehörigen Information (Art. 6 Abs. 1
    Buchst. h bzw. Art. 16a Abs. 1 Buchst. s). -/
inductive Art11aStatus where
  /-- Widerrufsfunktion und Information hierüber sind von Beginn an vorhanden. -/
  | vorhanden
  /-- Widerrufsfunktion (und damit die Information hierüber) fehlt dauerhaft. -/
  | fehlend
  /-- Widerrufsfunktion und zugehörige Information wurden am Tag `k` nach Fristbeginn bzw.
      Vertragsschluss nachgeholt. -/
  | nachgeholtAmTag (k : Nat)
deriving DecidableEq, Repr

/-- Ergebnis der Fristendeberechnung im Vergleich zwischen allgemeinem Regime (Art. 9, 10) und
    Finanzdienstleistungs-Sonderregime (Art. 3 Abs. 1b, Art. 16a, Art. 16b). -/
inductive FristEnde where
  /-- Die Widerrufsfrist endet nach `tag` Kalendertagen ab dem fristauslösenden Ereignis. -/
  | amTag (tag : Nat)
  /-- Unbefristetes („ewiges“) Widerrufsrecht nach Art. 16b Abs. 1 UAbs. 3 Satz 2 mangels
      Belehrung über das Widerrufsrecht nach Art. 16a Abs. 1 Buchst. p. -/
  | unbefristet
  /-- Im gewählten Geltungsmodus greift kein Widerrufsrecht nach Art. 9/10 oder Art. 16b. -/
  | nichtAnwendbar
deriving DecidableEq, Repr

/-- Berechnet das Fristende bei einem nach Art. 11a pflichtigen Online-Vertrag strikt getrennt
    nach Geltungsmodus:
    * `GeltungsModus.voll` (Kapitel III: Art. 6 Abs. 1 Buchst. h, Art. 9, Art. 10): Die Fristfolge
      bei fehlender Widerrufsfunktion hängt von `l : LesartArt11aFehlend` ab.
    * `GeltungsModus.sonderregimeFinanzFernabsatz` (Art. 3 Abs. 1b / Kapitel IIIa: Art. 16a Abs. 1
      Buchst. s, Art. 16b Abs. 1 UAbs. 2 Buchst. b und UAbs. 3 — **ohne Art. 10!**): Fehlt die
      Widerrufsbelehrung nach Art. 16a Abs. 1 Buchst. p (`uebrigeBelehrung = .nichtBelehrt`), gilt
      `.unbefristet`. Wurde nach Buchst. p belehrt, fehlt aber die Angabe nach Buchst. s zur
      Art.-11a-Funktion, greift unmittelbar — unabhängig von `l` — die gesetzliche Fristhemmung
      nach Art. 16b Abs. 1 UAbs. 2 Buchst. b (Anlauf erst bei Nachholung, gedeckelt auf 12 Monate
      und 14 Tage nach UAbs. 3 Satz 1).
    * Übrige Geltungsmodi → `.nichtAnwendbar`. -/
def widerrufsfristEndeMitArt11a (modus : GeltungsModus) (l : LesartArt11aFehlend)
    (art11aPflichtig : Bool) (art11a : Art11aStatus)
    (basisFristTage tageProZwoelfMonate : Nat) (uebrigeBelehrung : BelehrungsLage) : FristEnde :=
  match modus with
  | .voll =>
    let effektiveBelehrung :=
      if !art11aPflichtig then
        uebrigeBelehrung
      else
        match art11a, l with
        | .vorhanden, _ => uebrigeBelehrung
        | _, .keineFristverlaengerungNurArt24 => uebrigeBelehrung
        | .fehlend, .fristverlaengerungUeberArt6h => .nichtBelehrt
        | .nachgeholtAmTag kS, .fristverlaengerungUeberArt6h =>
          match uebrigeBelehrung with
          | .nichtBelehrt => .nichtBelehrt
          | .rechtzeitigBelehrt => .nachgeholtAmTag kS
          | .nachgeholtAmTag k0 => .nachgeholtAmTag (Nat.max k0 kS)
    .amTag (widerrufsfristEndeTage basisFristTage tageProZwoelfMonate effektiveBelehrung)
  | .sonderregimeFinanzFernabsatz =>
    -- Art. 10 gilt nach Art. 3 Abs. 1b nicht! Direkt Art. 16a(1)(p)/(s) i. V. m. Art. 16b(1).
    let deckel := tageProZwoelfMonate + 14
    match uebrigeBelehrung with
    | .nichtBelehrt => .unbefristet
    | .rechtzeitigBelehrt =>
      if !art11aPflichtig then
        .amTag basisFristTage
      else
        match art11a with
        | .vorhanden => .amTag basisFristTage
        | .fehlend => .amTag deckel
        | .nachgeholtAmTag kS => .amTag (Nat.min (kS + basisFristTage) deckel)
    | .nachgeholtAmTag kP =>
      if !art11aPflichtig then
        .amTag (kP + basisFristTage)
      else
        match art11a with
        | .vorhanden => .amTag (kP + basisFristTage)
        | .fehlend => .amTag (Nat.max (kP + basisFristTage) deckel)
        | .nachgeholtAmTag kS =>
          .amTag (Nat.min (Nat.max kP kS + basisFristTage) (Nat.max (kP + basisFristTage) deckel))
  | .teilgeltungPauschalreise | .teilgeltungPersonenbefoerderung | .ausgeschlossen =>
    .nichtAnwendbar

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 9 Abs. 1, 1a und 2: 14-Tage-Regelfrist, mitgliedstaatliche 30-Tage-Option bei
    unerbetenen Hausbesuchen (inkl. Art. 2 Nr. 8 Buchst. c) und Ausflügen sowie Fristbeginn nach
    Vertragstyp und Lieferform. -/
theorem art9_fristen_und_beginn_grenzen :
    let web := Vertriebsweg.fernabsatz .onlineBenutzeroberflaeche
    let agvNormal := Vertriebsweg.ausserhalbGeschaeftsraeume (.abschlussAusserhalb false)
    let hausbesuchUnerbeten := Vertriebsweg.ausserhalbGeschaeftsraeume (.abschlussAusserhalb true)
    let anspracheHausbesuch :=
      Vertriebsweg.ausserhalbGeschaeftsraeume (.unmittelbarerAnschlussNachAnsprache (some true))
    let anspracheStrasse :=
      Vertriebsweg.ausserhalbGeschaeftsraeume (.unmittelbarerAnschlussNachAnsprache (some false))
    let anspracheOffen :=
      Vertriebsweg.ausserhalbGeschaeftsraeume (.unmittelbarerAnschlussNachAnsprache none)
    let ausflug := Vertriebsweg.ausserhalbGeschaeftsraeume .organisierterAusflug
    -- Reguläre 14-Tage-Frist im Fernabsatz und bei regulärem AGV
    urspruenglicheWiderrufsfristTage web .verlaengert30Tage = some 14 ∧
    urspruenglicheWiderrufsfristTage agvNormal .verlaengert30Tage = some 14 ∧
    -- 30-Tage-Option nach Art. 9 Abs. 1a bei unerbetenem Hausbesuch, Art. 2 Nr. 8 Buchst. c und Ausflug
    urspruenglicheWiderrufsfristTage hausbesuchUnerbeten .verlaengert30Tage = some 30 ∧
    urspruenglicheWiderrufsfristTage anspracheHausbesuch .verlaengert30Tage = some 30 ∧
    urspruenglicheWiderrufsfristTage anspracheStrasse .verlaengert30Tage = some 14 ∧
    urspruenglicheWiderrufsfristTage anspracheOffen .verlaengert30Tage = none ∧
    urspruenglicheWiderrufsfristTage anspracheOffen .regulaer14Tage = some 14 ∧
    urspruenglicheWiderrufsfristTage ausflug .verlaengert30Tage = some 30 ∧
    urspruenglicheWiderrufsfristTage hausbesuchUnerbeten .regulaer14Tage = some 14 ∧
    urspruenglicheWiderrufsfristTage hausbesuchUnerbeten .unbekannt = none ∧
    -- Kein Widerrufsrecht im Geschäftsraum
    urspruenglicheWiderrufsfristTage .geschaeftsraum .verlaengert30Tage = none ∧
    -- Fristbeginn nach Art. 9 Abs. 2 (Dienstleistung vs. Kaufvertrag inkl. Ziff. i–iii)
    widerrufsfristBeginn .dienstleistungsvertrag none = some .vertragsabschluss ∧
    widerrufsfristBeginn .digitaleInhalteNichtKoerperlich none = some .vertragsabschluss ∧
    widerrufsfristBeginn .kaufvertrag (some .einzellieferung) = some .physischerBesitzWare ∧
    widerrufsfristBeginn .kaufvertrag (some .mehrereWarenGetrennt) = some .physischerBesitzLetzteWare ∧
    widerrufsfristBeginn .kaufvertrag (some .mehrereTeilsendungenOderStuecke) =
      some .physischerBesitzLetzteTeilsendung ∧
    widerrufsfristBeginn .kaufvertrag (some .regelmaessigeLieferungZeitraum) =
      some .physischerBesitzErsteWare := by
  decide

/-- Art. 10 Abs. 1 und 2: Beidseitige Fristgrenzen bei regulärer Belehrung (`14`/`15` bzw.
    `30`/`31` Tage), unterlassener Belehrung (`379`/`380` bzw. `395`/`396` Tage) sowie Nachholung
    innerhalb (`100` → `114`/`115`, `365` → `379`) und außerhalb der 12-Monats-Schwelle (`366` →
    Frist bleibt `379`, also nur noch 13 Tage Bedenkzeit!). -/
theorem art10_nichtaufklaerung_und_nachholung_grenzen :
    let m12 := zwoelfMonateStandardTage
    -- Reguläre Belehrung: 14 vs. 15 Tage; 30 vs. 31 Tage (Art. 9 Abs. 1a)
    widerrufsfristEndeTage 14 m12 .rechtzeitigBelehrt = 14 ∧
    widerrufWirksamAusgeuebt 14 14 .musterformularAnhangIB (some true) = .ja ∧
    widerrufWirksamAusgeuebt 14 15 .musterformularAnhangIB (some true) = .nein ∧
    widerrufsfristEndeTage 30 m12 .rechtzeitigBelehrt = 30 ∧
    widerrufWirksamAusgeuebt 30 30 .sonstigeEindeutigeErklaerung (some true) = .ja ∧
    widerrufWirksamAusgeuebt 30 31 .sonstigeEindeutigeErklaerung (some true) = .nein ∧
    -- Keine Belehrung (Art. 10 Abs. 1): 14 + 365 = 379 bzw. 30 + 365 = 395 Tage
    widerrufsfristEndeTage 14 m12 .nichtBelehrt = 379 ∧
    widerrufWirksamAusgeuebt 379 379 .musterformularAnhangIB (some true) = .ja ∧
    widerrufWirksamAusgeuebt 379 380 .musterformularAnhangIB (some true) = .nein ∧
    widerrufsfristEndeTage 30 m12 .nichtBelehrt = 395 ∧
    widerrufWirksamAusgeuebt 395 395 .musterformularAnhangIB (some true) = .ja ∧
    widerrufWirksamAusgeuebt 395 396 .musterformularAnhangIB (some true) = .nein ∧
    -- Nachholung binnen 12 Monaten (Art. 10 Abs. 2): Tag 100 → Ende 114 (bzw. 130 bei 30-Tage-Option)
    widerrufsfristEndeTage 14 m12 (.nachgeholtAmTag 100) = 114 ∧
    widerrufWirksamAusgeuebt 114 114 .musterformularAnhangIB (some true) = .ja ∧
    widerrufWirksamAusgeuebt 114 115 .musterformularAnhangIB (some true) = .nein ∧
    widerrufsfristEndeTage 30 m12 (.nachgeholtAmTag 100) = 130 ∧
    -- Grenzfall Nachholung am Tag 365 (noch binnen 12 Monaten → volle 14 bzw. 30 Tage bis 379/395)
    widerrufsfristEndeTage 14 m12 (.nachgeholtAmTag 365) = 379 ∧
    widerrufsfristEndeTage 30 m12 (.nachgeholtAmTag 365) = 395 ∧
    -- Grenzfall Nachholung am Tag 366 (nach 12 Monaten, aber noch vor Fristablauf 379/395):
    -- Abs. 2 greift nach seinem Wortlaut nicht mehr → Restfrist nur noch 13 bzw. 29 Tage!
    widerrufsfristEndeTage 14 m12 (.nachgeholtAmTag 366) = 379 ∧
    widerrufsfristEndeTage 30 m12 (.nachgeholtAmTag 366) = 395 := by
  decide

/-- Universeller Satz zur „Toten Zone“ in Art. 10 Abs. 2: Erfolgt die nachgeholte
    Widerrufsbelehrung erst nach Ablauf von 12 Monaten ab dem in Art. 9 Abs. 2 genannten Tag,
    aber noch vor Ablauf der verlängerten Frist nach Art. 10 Abs. 1, löst Art. 10 Abs. 2 nach
    seinem Wortlaut keine neue 14- bzw. 30-Tage-Frist mehr aus — dem Verbraucher verbleibt
    strikt weniger als die reguläre Bedenkzeit ab Erhalt der Belehrung. -/
theorem art10_2_tote_zone_verkuerzte_bedenkzeit (basisFristTage tageProZwoelfMonate k : Nat)
    (hNach12M : tageProZwoelfMonate < k)
    (hVorEnde : k < basisFristTage + tageProZwoelfMonate) :
    widerrufsfristEndeTage basisFristTage tageProZwoelfMonate (.nachgeholtAmTag k) - k <
      basisFristTage := by
  have hNotLe : ¬ (k ≤ tageProZwoelfMonate) := Nat.not_le.mpr hNach12M
  simp [widerrufsfristEndeTage, hNotLe]
  omega

/-- Systembruch innerhalb derselben Richtlinie zwischen Art. 10 Abs. 1 (allgemeine Fernabsatz-
    und Außergeschäftsraumverträge: absolutes Erlöschen nach 12 Monaten + 14/30 Tagen) und
    Art. 16b Abs. 1 UAbs. 3 Satz 2 (Finanzdienstleistungen im Fernabsatz: bei fehlender
    Widerrufsbelehrung nach Art. 16a Abs. 1 Buchst. p gilt die Höchstfrist nicht — zeitlich
    unbefristetes Widerrufsrecht!). Zudem bleibt UAbs. 3 Satz 1 bei fehlenden sonstigen
    Art.-16a-Informationen auch für Altersvorsorgeverträge beim Wortlaut „zwölf Monate und
    14 Tage“ (statt 30 Tagen). -/
theorem art10_vs_art16b_systembruch_und_altersversorgung :
    let m12 := zwoelfMonateStandardTage
    -- Nach 380 Tagen ohne Widerrufsbelehrung: allgemeiner Fernabsatz erloschen, Finanzdienstleistung weiterhin zulässig!
    widerrufWirksamAusgeuebt (widerrufsfristEndeTage 14 m12 .nichtBelehrt) 380
      .musterformularAnhangIB (some true) = .nein ∧
    art16bWiderrufZeitlichMoeglich .keine false false false false 380 m12 = .ja ∧
    art16bWiderrufZeitlichMoeglich .keine false false false false 2000 m12 = .ja ∧
    -- Altersversorgung (Grundfrist 30 Tage), aber sonstige Art.-16a-Infos fehlen (Belehrung erteilt):
    -- Höchstfrist nach Wortlaut UAbs. 3 Satz 1 = 12 Monate + 14 Tage = 379 (nicht 395!)
    art16bWiderrufZeitlichMoeglich .keine false true false true 379 m12 = .ja ∧
    art16bWiderrufZeitlichMoeglich .keine false true false true 380 m12 = .nein ∧
    -- Reguläre Altersvorsorge mit allen Infos: 30 vs. 31 Tage
    art16bWiderrufZeitlichMoeglich .keine false true true true 30 m12 = .ja ∧
    art16bWiderrufZeitlichMoeglich .keine false true true true 31 m12 = .nein := by
  decide

/-- Gegenregeln und Sektorvorrang in Art. 16b:
    * Art. 16b Abs. 2 Buchst. c: Ein auf ausdrückliches Verlangen des Verbrauchers beiderseits voll
      erfüllter Finanzdienstleistungsvertrag schließt das Widerrufsrecht nach Art. 16b selbst bei
      fehlender Widerrufsbelehrung aus (`.nein`).
    * Art. 16b Abs. 6: Vorrangige sektorale Widerrufs- oder Bedenkzeitregeln anderer
      Unionsrechtsakte (z. B. Art. 26 RL (EU) 2023/2225 für Verbraucherkredite, Art. 186 RL
      2009/138/EG für Lebensversicherungen, Art. 14 RL 2014/17/EU für Wohnimmobilienkredite)
      verdrängen Art. 16b vollständig (`.offen` aus Sicht der VRR). -/
theorem art16b_abs2c_und_abs6_grenzen (vollErfuellt altersversorgung infos belehrt : Bool)
    (tag m12 : Nat) :
    art16bWiderrufZeitlichMoeglich .keine true altersversorgung infos belehrt tag m12 = .nein ∧
    art16bWiderrufZeitlichMoeglich .vorrangSektorakt vollErfuellt altersversorgung infos belehrt
      tag m12 = .offen ∧
    art16bWiderrufZeitlichMoeglich .unklar vollErfuellt altersversorgung infos belehrt
      tag m12 = .offen := by
  simp [art16bWiderrufZeitlichMoeglich]

/-- Art. 11 Abs. 1, 2 und 4: Formfreiheit eindeutiger Erklärungen, Unwirksamkeit nicht
    eindeutiger Erklärungen sowie Beweislast des Verbrauchers (`none` → `.offen`). -/
theorem art11_ausuebung_und_beweislast :
    widerrufWirksamAusgeuebt 14 14 .sonstigeEindeutigeErklaerung (some true) = .ja ∧
    widerrufWirksamAusgeuebt 14 14 .freiwilligesWebFormularArt11Abs3 (some true) = .ja ∧
    widerrufWirksamAusgeuebt 14 14 .widerrufsfunktionArt11a (some true) = .ja ∧
    widerrufWirksamAusgeuebt 14 14 .nichtEindeutigeErklaerung (some true) = .nein ∧
    widerrufWirksamAusgeuebt 14 14 .musterformularAnhangIB (some false) = .nein ∧
    widerrufWirksamAusgeuebt 14 14 .musterformularAnhangIB none = .offen := by
  decide

/-- Art. 11a (anzuwenden ab 19. 6. 2026): Pflichtbereich (Online-Benutzeroberflächen inkl.
    Finanzdienstleistungen nach Art. 3 Abs. 1b; nicht bei E-Mail ohne Online-Benutzeroberfläche,
    Telefon-Fernabsatz oder AGV), Konformitätsprüfung der zweistufigen Funktion sowie Systemkontrast
    bei fehlender Widerrufsfunktion:
    * Allgemeine Verträge (`GeltungsModus.voll`): Auslegungsdivergenz über Art. 6 Abs. 1 Buchst. h
      → Art. 10 (`14` vs. `379` Tage).
    * Fernabsatz-Finanzdienstleistungen (`GeltungsModus.sonderregimeFinanzFernabsatz`, ohne Art. 10):
      unmittelbare gesetzliche Fristhemmung über Art. 16a Abs. 1 Buchst. s → Art. 16b Abs. 1 UAbs. 2
      Buchst. b (Anlauf erst bei Nachholung, z. B. Tag `100` → `114`, gedeckelt auf `379` Tage nach
      UAbs. 3 Satz 1 — unter beiden Lesarten identisch!). -/
theorem art11a_widerrufsfunktion_und_lesarten :
    let webOberflaeche := Vertriebsweg.fernabsatz .onlineBenutzeroberflaeche
    let email := Vertriebsweg.fernabsatz .elektronischOhneOnlineOberflaeche
    let telefon := Vertriebsweg.fernabsatz .nichtElektronisch
    let agv := Vertriebsweg.ausserhalbGeschaeftsraeume (.abschlussAusserhalb false)
    let konform : WiderrufsfunktionPruefung := ⟨some true, true, some true, true, some true, true⟩
    let ohneBestaetigung : WiderrufsfunktionPruefung :=
      ⟨some true, true, some true, true, some false, true⟩
    let unklarPlatziert : WiderrufsfunktionPruefung :=
      ⟨some true, true, none, true, some true, true⟩
    let m12 := zwoelfMonateStandardTage
    -- Pflichtbereich Art. 11a Abs. 1 i. V. m. Art. 3 Abs. 1b
    art11aWiderrufsfunktionPflichtig .voll webOberflaeche true = true ∧
    art11aWiderrufsfunktionPflichtig .sonderregimeFinanzFernabsatz webOberflaeche true = true ∧
    art11aWiderrufsfunktionPflichtig .voll email true = false ∧
    art11aWiderrufsfunktionPflichtig .voll telefon true = false ∧
    art11aWiderrufsfunktionPflichtig .voll agv true = false ∧
    art11aWiderrufsfunktionPflichtig .voll webOberflaeche false = false ∧
    -- Konformitätsprüfung
    art11aFunktionKonform konform = .ja ∧
    art11aFunktionKonform ohneBestaetigung = .nein ∧
    art11aFunktionKonform unklarPlatziert = .offen ∧
    -- Allgemeine Verträge (.voll): Lesartendivergenz bei fehlender Widerrufsfunktion (`14` vs. `379`)
    widerrufsfristEndeMitArt11a .voll .keineFristverlaengerungNurArt24 true .fehlend 14 m12
      .rechtzeitigBelehrt = .amTag 14 ∧
    widerrufsfristEndeMitArt11a .voll .fristverlaengerungUeberArt6h true .fehlend 14 m12
      .rechtzeitigBelehrt = .amTag 379 ∧
    -- Finanzdienstleistungen (.sonderregimeFinanzFernabsatz): kein Art. 10, sondern direkte
    -- gesetzliche Fristhemmung über Art. 16a(1)(s) → Art. 16b(1) UAbs. 2(b) & UAbs. 3 Satz 1!
    widerrufsfristEndeMitArt11a .sonderregimeFinanzFernabsatz .keineFristverlaengerungNurArt24 true
      .fehlend 14 m12 .rechtzeitigBelehrt = .amTag 379 ∧
    widerrufsfristEndeMitArt11a .sonderregimeFinanzFernabsatz .fristverlaengerungUeberArt6h true
      .fehlend 14 m12 .rechtzeitigBelehrt = .amTag 379 ∧
    widerrufsfristEndeMitArt11a .sonderregimeFinanzFernabsatz .keineFristverlaengerungNurArt24 true
      (.nachgeholtAmTag 100) 14 m12 .rechtzeitigBelehrt = .amTag 114 ∧
    widerrufsfristEndeMitArt11a .sonderregimeFinanzFernabsatz .keineFristverlaengerungNurArt24 true
      (.nachgeholtAmTag 370) 14 m12 .rechtzeitigBelehrt = .amTag 379 ∧
    widerrufsfristEndeMitArt11a .sonderregimeFinanzFernabsatz .keineFristverlaengerungNurArt24 true
      .vorhanden 14 m12 .nichtBelehrt = .unbefristet := by
  decide

/-- Universeller Struktursatz zu Art. 3 Abs. 1b i. V. m. Art. 16a Abs. 1 Buchst. s und Art. 16b
    Abs. 1 UAbs. 2 Buchst. b: Bei Fernabsatz-Finanzdienstleistungen ist die Fristfolge einer
    fehlenden Widerrufsfunktion vollständig unabhängig von der Auslegungslesart `LesartArt11aFehlend`
    (da Art. 10 hier nicht gilt und Art. 16a Abs. 1 Buchst. s unmittelbar die Fristhemmung nach
    Art. 16b Abs. 1 UAbs. 2 Buchst. b auslöst). -/
theorem art11a_finanzdienstleistung_unabhaengig_von_lesart
    (l1 l2 : LesartArt11aFehlend) (pflichtig : Bool) (status : Art11aStatus)
    (basis m12 : Nat) (belehrung : BelehrungsLage) :
    widerrufsfristEndeMitArt11a .sonderregimeFinanzFernabsatz l1 pflichtig status basis m12
      belehrung =
    widerrufsfristEndeMitArt11a .sonderregimeFinanzFernabsatz l2 pflichtig status basis m12
      belehrung := by
  rfl

end EuLawLean.Verbraucherrechte
