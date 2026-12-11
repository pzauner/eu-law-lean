import EuLawLean.CBPR2.GeltungUndEntgeltgleichheit

/-!
# CBPR2 (VO (EU) 2021/1230): Währungsumrechnungstransparenz, automatische Abwicklung und Überprüfung (Art. 4–7 und Art. 14)

Rechtsakt: Verordnung (EU) 2021/1230 (CBPR2), konsolidierte Fassung vom 8. 4. 2024
(`02021R1230-20240408`, einschließlich der Änderung des Art. 6 Abs. 2 durch Art. 2 Nr. 2
VO (EU) 2024/886); ergänzend Erstfassung ABl. L 274 vom 30. 7. 2021, S. 20 (`32021R1230`) für
Erwägungsgründe (ErwG 8–16, 22).

Sprach-, Text- und Systembefunde in Art. 4–7 und Art. 14 (`02021R1230-20240408` im Abgleich DE/EN/FR):
* **Sprachfassungsabweichung in Art. 4 Abs. 5 UAbs. 2 (DE/EN vs. FR — Häufigkeit der
  elektronischen Mitteilungen):**
  - DE: „**Ungeachtet** des Unterabsatzes 1 wird eine derartige Mitteilung einmal in jedem Monat
    versendet, in dem der Zahlungsdienstleister des Zahlers vom Zahler einen Zahlungsauftrag in
    der gleichen Währung erhält.“
  - EN: „**Notwithstanding** the first subparagraph, such a message shall be sent once every month
    in which the payer’s payment service provider receives from the payer a payment order
    denominated in the same currency.“
  - FR: „**Sans préjudice** du premier alinéa, ce message est envoyé une fois par mois au cours
    duquel le prestataire de services de paiement du payeur reçoit du payeur un ordre de paiement
    libellé dans la même devise.“
  Während DE („Ungeachtet“) und EN („Notwithstanding“) i. V. m. ErwG 14 und den
  Kommissionsdienststellen-FAQ (FAQ 14–16 zur Vorgängerregel) die unverzügliche erste Mitteilung
  mit einmal monatlicher Wiederholung bei weiteren Zahlungen in derselben Währung im selben
  Kalendermonat stützen (einheitliche Auslegung nach dem Regelungszweck, vgl. EuGH, *Rockfon*,
  Rn. 28), erlaubt FR („Sans préjudice“ = „Unbeschadet“) eine kumulative Lesart mit wiederholter
  unverzüglicher Einzelmitteilung *neben* der Monatsmitteilung. Beide Lesarten sind über
  `LesartArt4Abs5Mitteilungshaeufigkeit` abgebildet.
* **Abgrenzung Online-Kartenzahlung (Art. 4) vs. Online-Überweisung / Echtzeitüberweisung (Art. 5
  + SEPA-Regime):** ErwG 11 („auf dem Bildschirm bei Online-Einkäufen“) und ErwG 14 („Karte
  regelmäßig für Online-Einkäufe“) beziehen **Online-Kartenzahlungen** ausdrücklich in den Begriff
  der Verkaufsstelle des **Art. 4** ein. Eine online über Website oder Mobile-App ausgelöste
  **Echtzeitüberweisung mit Währungsumrechnung** fällt hingegen bei erfüllten Voraussetzungen unter
  **Art. 5** (Transparenz über geschätzte Umrechnungsentgelte, Gesamt- und Empfängerbetrag) und
  zusätzlich unter das **SEPA-Entgeltregime** (Art. 5b SEPA-VO i. V. m. Art. 3 Abs. 5 CBPR2 für
  die Transaktionsentgelte, während die Umrechnungsentgelte selbst nach Art. 3 Abs. 4 von Art. 3
  Abs. 1–2 ausgenommen sind).
* **Systematische Asymmetrie bei Art. 4 Abs. 6 UAbs. 3 (Nicht-Verbraucher-Vereinbarung):**
  Die Abbedingungsbefugnis erfasst alle Nicht-Verbraucher einschließlich **Kleinstunternehmen**
  (obwohl Art. 2 Nr. 12 Kleinstunternehmen definiert und Art. 10 Abs. 3 sie beim ADR den
  Verbrauchern gleichstellt), erstreckt sich jedoch ausdrücklich **ausschließlich** auf **Abs. 5
  und Abs. 6** — die Kernpflichten der **Abs. 1 bis 4 und Abs. 7** (EZB-Aufschlag, Plattform,
  DCC-Vorabinformation, Wahlmöglichkeit, dauerhafter Datenträger, Kostenlosigkeit) bleiben auch
  im B2B-Verkehr zwingend!
* **Kanal- und Transparenz-Asymmetrie in Art. 5 (Überweisungen) gegenüber Art. 4 (Karten):**
  - Art. 5 Abs. 1 gilt nur für Überweisungen, die „direkt online über die Website oder über die
    mobile Banking-Anwendung des Zahlungsdienstleisters“ ausgelöst werden (also nicht für
    Filial-, Papier- oder Telefon-Überweisungen; für über Zahlungsauslösedienstleister [PISP]
    ausgelöste Überweisungen modelliert über `LesartArt5Abs1PispKanal`).
  - Anders als Art. 4 Abs. 1–2 schreibt Art. 5 für Überweisungen **keinen** prozentualen Aufschlag
    auf die letzten verfügbaren EZB-Euro-Referenzwechselkurse und **keine** öffentliche
    elektronische Vergleichsplattform vor, sondern lediglich geschätzte Umrechnungsentgelte sowie
    geschätzten Gesamt- und Empfängerbetrag.
* **Redaktionelle Asymmetrie in Art. 6 Abs. 2 (auch nach Neufassung durch VO (EU) 2024/886):**
  Art. 6 Abs. 2 verweist für das Ausgangsentgelt nur auf „Artikel 3 Absatz 1“ (Euro-Zahlungen),
  nicht auf „Artikel 3 Absatz 2“ (Art.-13-Opt-in-Landeswährungen wie SEK und RON); modelliert über
  `LesartArt6Abs2OptInWaehrung`.
* **Wirkungslose deutschsprachige Tippfehler:** `Art. 4 Abs. 2` („Aufschlagnach“), `Art. 6 Abs. 2`
  („260/2012angebracht“), `Art. 14 Abs. 1 Buchst. a` („Artikel 3 dieser Verordnung, anwenden“) und
  `Art. 14 Abs. 1 Buchst. e` („Rechtzur“).

Lesarten:
* `LesartArt4Abs5Mitteilungshaeufigkeit`:
  - `deEnUngeachtetMonatlicheDeckelung`: DE („Ungeachtet“) und EN („Notwithstanding“) i. V. m.
    ErwG 14 — bei weiteren Kartenzahlungen in derselben Währung im selben Kalendermonat verdrängt
    die einmal monatliche Mitteilung eine wiederholte Einzelmitteilung.
  - `frSansPrejudiceKumulativ`: FR („Sans préjudice“) — UAbs. 1 bleibt unberührt, sodass auch bei
    Folgezahlungen im selben Monat eine unverzügliche Einzelmitteilung geschuldet ist.
* `LesartArt5Abs1PispKanal`:
  - `wortlautNurDirektZdlWebsiteOderApp`: Strenger Wortlaut — über einen Dritt-PISP (Art. 66 PSD2)
    ausgelöste Überweisungen erfolgen nicht „direkt online über die Website oder über die mobile
    Banking-Anwendung des Zahlungsdienstleisters“.
  - `teleologischUeberZdlSchnittstelle`: Funktionale Einbeziehung, soweit der Zahler-ZDL selbst
    die Währungsumrechnung über seine Online-Schnittstelle anbietet.
* `LesartArt6Abs2OptInWaehrung`:
  - `wortlautNurArt3Abs1Euro`: Strenger Wortlaut — Zusatzentgelt bei fehlender IBAN/BIC nur im
    Rahmen des Art. 3 Abs. 1 (Euro).
  - `systematischAuchArt3Abs2OptIn`: Systematische Erstreckung auf Art.-13-Opt-in-Währungen nach
    Art. 3 Abs. 2.

Modelliert:
* **Exakte ganzzahlige Basispunkt- und Wechselkurs-Verhältnisarithmetik (ohne Floats):**
  Kreuzmultiplikations-Prüfung des prozentualen Aufschlags in Basispunkten (`1 bp = 0,01 % =
  1 / 10 000`) gegenüber dem EZB-Euro-Referenzwechselkurs (direkt sowie indirekt über zwei
  EZB-Referenzkurse nach ErwG 10 Satz 2) samt zweiseitigen Grenzsätzen.
* **Art. 4 Abs. 1–7:** Vorab-Offenlegung des EZB-Aufschlags (Abs. 1), öffentliche Plattform für
  ZDL (Abs. 2), DCC-Zusatzangaben (Abs. 3), deutliche Anzeige + Wahlhinweis + dauerhafter
  Datenträger (Abs. 4), unverzügliche elektronische Mitteilung und Monatsfrequenz mit
  DE/EN-vs.-FR-Lesart (Abs. 5), Kanalvereinbarung, Nutzer-Opt-out und B2B-Abbedingung ausschließlich
  für Abs. 5–6 (Abs. 6) sowie Kostenlosigkeit/Neutralität/Verständlichkeit (Abs. 7).
* **Art. 5 Abs. 1–2:** Online-Überweisungs-Transparenz (Kanalgrenze, Schätzbeträge, Kontrast zu
  Art. 4).
* **Art. 6–7:** Unentgeltlichkeit der IBAN/BIC-Angabe (`0` vs. `1` Cent, Abs. 1), Zusatzentgelt
  bei fehlender IBAN/BIC (Abs. 2), Rechnungsangabe (Abs. 3) sowie Verbot einzelzahlungsbasierter
  Zahlungsbilanz-Meldepflichten mit STP-Ausnahme (Art. 7).
* **Art. 14 Abs. 1–2:** Kommissionsbericht-Stichtag **19. April 2022** (`20220419` vs. `20220420`)
  und Mindest-Berichtszeitraum **15. Dezember 2019 bis 19. Oktober 2021** (`20191215`–`20211019`).

Nicht modelliert:
* Konkrete UX- und Schriftgrößenanforderungen für „deutlich anzeigen“ (Art. 4 Abs. 4) oder
  „verständlich und neutral“ (Art. 4 Abs. 7, Art. 5 Abs. 1–2): ehrlich als `Option Bool` übergeben.
* Einzelne nationale Meldepflichten für Geldwäscheprävention oder Steuerrecht (nach ErwG 16 Satz 2
  von Art. 7 unberührt).
-/

namespace EuLawLean.CBPR2

open EuLawLean

/-- Exakte ganzzahlige Prozentaufschläge in **Basispunkten** (`1 bp = 0,01 % = 1 / 10 000`;
    z. B. `350` bp = `3,50 %`). Keine Gleitkommazahlen! -/
abbrev Basispunkte := Nat

/-- Skalierungsfaktor für Basispunkte (`100 % = 10 000 bp`). -/
def basispunkteFaktor : Nat := 10_000

/-- Art. 14 Abs. 1: Frist für den Anwendungs- und Wirkungsbericht der Kommission — **19. April 2022**. -/
def stichtagBerichtKommissionArt14Abs1 : DatumZahl := 20220419

/-- Art. 14 Abs. 2 Satz 1: Beginn des zwingenden Mindest-Berichtszeitraums — **15. Dezember 2019**. -/
def pruefzeitraumBeginnArt14Abs2 : DatumZahl := 20191215

/-- Art. 14 Abs. 2 Satz 1: Ende des zwingenden Mindest-Berichtszeitraums — **19. Oktober 2021**. -/
def pruefzeitraumEndeArt14Abs2 : DatumZahl := 20211019

/-! ## Wörtliche Zitate (`02021R1230-20240408` Art. 4–7, 14; `32021R1230` ErwG 10–16) -/

def erwg10_ezb_referenzkurs : Zitat := zitat "32021R1230" "ErwG 10"
  "Um Vergleichbarkeit zu erreichen, sollten die Währungsumrechnungsentgelte für alle \
  kartengebundenen Zahlungen in der gleichen Weise ausgedrückt werden, nämlich als prozentuale \
  Aufschläge auf die letzten verfügbaren Euro-Referenzwechselkurse der Europäischen Zentralbank \
  (EZB). Bei einer Umrechnung zwischen zwei nicht dem Euro-Währungsgebiet angehörenden Währungen \
  muss ein Aufschlag möglicherweise auf einem Umrechnungskurs beruhen, der sich aus zwei Kursen \
  der EZB ableitet."

def erwg11_online_verkaufsstelle : Zitat := zitat "32021R1230" "ErwG 11"
  "Parteien, die Währungsumrechnungen an einem Geldautomaten oder an der Verkaufsstelle anbieten, \
  sollten Informationen über ihre Entgelte für diese Dienste in einer klaren und verständlichen \
  Weise zur Verfügung stellen, z. B. durch Anzeige ihrer Entgelte am Schalter oder in digitaler \
  Form am Terminal oder auf dem Bildschirm bei Online-Einkäufen."

def erwg14_monatliche_erinnerung : Zitat := zitat "32021R1230" "ErwG 14"
  "Regelmäßige Erinnerungen sind angebracht, wenn sich der Zahler für längere Zeit im Ausland \
  aufhält, z. B. wenn der Zahler entsandt wird, im Ausland studiert oder wenn der Zahler eine \
  Karte regelmäßig für Online-Einkäufe in der Landeswährung verwendet."

def art4_1_2 : Zitat := zitat "02021R1230-20240408" "Art. 4 Abs. 1–2"
  "In Bezug auf die Informationspflichten im Hinblick auf Währungsumrechnungsentgelte und den \
  anwendbaren Wechselkurs gemäß Artikel 45 Absatz 1, Artikel 52 Nummer 3 und Artikel 59 Absatz 2 \
  der Richtlinie (EU) 2015/2366 drücken Zahlungsdienstleister und Parteien, die \
  Währungsumrechnungen an einem Geldautomaten oder an der Verkaufsstelle gemäß Artikel 59 Absatz 2 \
  der genannten Richtlinie erbringen, die gesamten Währungsumrechnungsentgelte als prozentualen \
  Aufschlag auf die letzten verfügbaren Euro-Referenzwechselkurse der Europäischen Zentralbank \
  (EZB) aus. Dieser Aufschlag ist dem Zahler vor Auslösung des Zahlungsvorgangs offenzulegen. (2) \
  Zahlungsdienstleister machen den Aufschlagnach Absatz 1 auch in einer verständlichen und leicht \
  zugänglichen Weise auf einer allgemein verfügbaren und leicht zugänglichen elektronischen \
  Plattform zugänglich."

def art4_3_4 : Zitat := zitat "02021R1230-20240408" "Art. 4 Abs. 3–4"
  "Zusätzlich zu den in Absatz 1 genannten Informationen muss eine Partei, die eine \
  Währungsumrechnung an einem Geldautomaten oder an der Verkaufsstelle erbringt, dem Zahler vor \
  Auslösung des Zahlungsvorgangs die folgenden Informationen bereitstellen: a) den Betrag, der an \
  den Zahlungsempfänger in der vom Zahlungsempfänger verwendeten Währung zu zahlen ist; b) den \
  Betrag, der vom Zahler in der Währung des Kontos des Zahlers zu zahlen ist. (4) Eine Partei, \
  die Währungsumrechnungen an einem Geldautomaten oder an der Verkaufsstelle erbringt, muss die in \
  Absatz 1 genannten Informationen am Geldautomaten oder an der Verkaufsstelle deutlich anzeigen. \
  Vor der Auslösung des Zahlungsvorgangs informiert diese Partei den Zahler auch über die \
  Möglichkeit, in der vom Zahlungsempfänger verwendeten Währung zu zahlen und die \
  Währungsumrechnung anschließend vom Zahlungsdienstleister des Zahlers durchführen zu lassen. Die \
  in den Absätzen 1 und 3 genannten Informationen sind dem Zahler nach Auslösung des \
  Zahlungsvorgangs auch auf einem dauerhaften Datenträger zur Verfügung zu stellen."

def art4_5_6_7 : Zitat := zitat "02021R1230-20240408" "Art. 4 Abs. 5–7"
  "Für jede Zahlungskarte, die dem Zahler von seinem Zahlungsdienstleister ausgegeben wurde und \
  die mit demselben Konto verknüpft ist, übermittelt der Zahlungsdienstleister des Zahlers \
  unverzüglich nachdem er einen Zahlungsauftrag wegen einer Barabhebung an einem Geldautomaten \
  oder einer Zahlung an der Verkaufsstelle erhalten hat, der auf eine Währung der Union lautet, \
  die von der Währung des Kontos des Zahlers abweicht, dem Zahler eine elektronische Mitteilung \
  mit den in Absatz 1 genannten Informationen. Ungeachtet des Unterabsatzes 1 wird eine derartige \
  Mitteilung einmal in jedem Monat versendet, in dem der Zahlungsdienstleister des Zahlers vom \
  Zahler einen Zahlungsauftrag in der gleichen Währung erhält. (6) Der Zahlungsdienstleister \
  vereinbart mit dem Zahlungsdienstnutzer den bzw. die allgemein verfügbaren und leicht \
  zugänglichen elektronischen Kommunikationskanal bzw. -kanäle, über den bzw. die der \
  Zahlungsdienstleister die in Absatz 5 genannte Mitteilung übermittelt. Der Zahlungsdienstleister \
  bietet den Zahlungsdienstnutzern die Möglichkeit, auf den Erhalt der in Absatz 5 genannten \
  elektronischen Mitteilung zu verzichten. Der Zahlungsdienstleister und der Zahlungsdienstnutzer \
  können vereinbaren, dass Absatz 5 und dieser Absatz insgesamt oder teilweise keine Anwendung \
  finden, wenn es sich bei dem Zahlungsdienstnutzer nicht um einen Verbraucher handelt. (7) Die in \
  diesem Artikel genannten Informationen werden kostenlos und in einer neutralen und verständlichen \
  Weise zur Verfügung gestellt."

def art5_1_2 : Zitat := zitat "02021R1230-20240408" "Art. 5 Abs. 1–2"
  "Wird eine Währungsumrechnung vom Zahlungsdienstleister des Zahlers im Zusammenhang mit einer \
  Überweisung im Sinne von Artikel 4 Nummer 24 der Richtlinie (EU) 2015/2366 angeboten, die direkt \
  online über die Website oder über die mobile Banking-Anwendung des Zahlungsdienstleisters \
  getätigt wird, so informiert der Zahlungsdienstleister den Zahler im Hinblick auf Artikel 45 \
  Absatz 1 und Artikel 52 Nummer 3 der genannten Richtlinie vor Auslösung des Zahlungsvorgangs in \
  einer klaren, neutralen und verständlichen Weise über die geschätzten \
  Währungsumrechnungsentgelte, die für die Überweisung gelten. (2) Vor Auslösung eines \
  Zahlungsvorgangs teilt der Zahlungsdienstleister dem Zahler in einer klaren, neutralen und \
  verständlichen Weise den geschätzten Gesamtbetrag der Überweisung, einschließlich jeglicher \
  Entgelte für Zahlungsvorgänge und Währungsumrechnungsentgelte, in der Währung des Kontos des \
  Zahlers mit. Der Zahlungsdienstleister muss auch den geschätzten dem Zahlungsempfänger zu \
  überweisenden Betrag in der vom Zahlungsempfänger verwendeten Währung mitteilen."

def art6_1_2_3 : Zitat := zitat "02021R1230-20240408" "Art. 6 Abs. 1–3"
  "Der Zahlungsdienstleister stellt dem Zahlungsdienstnutzer für die Bereitstellung von \
  Informationen nach diesem Absatz kein Entgelt in Rechnung. (2) Der Zahlungsdienstleister kann \
  dem Zahlungsdienstnutzer über das gemäß Artikel 3 Absatz 1 der vorliegenden Verordnung erhobene \
  Entgelt hinausgehende Entgelte in Rechnung stellen, wenn der Zahlungsdienstnutzer dem \
  Zahlungsdienstleister den Auftrag zur Ausführung einer grenzüberschreitenden Zahlung ohne \
  Angabe der IBAN und, sofern gemäß der Verordnung (EU) Nr. 260/2012angebracht, der entsprechenden \
  BIC für das Zahlungskonto in dem anderen Mitgliedstaat erteilt. Diese Entgelte müssen angemessen \
  und an den anfallenden Kosten ausgerichtet sein. Sie werden zwischen dem Zahlungsdienstleister \
  und dem Zahlungsdienstnutzer vereinbart. Der Zahlungsdienstleister muss dem Zahlungsdienstnutzer \
  die Höhe der zusätzlichen Entgelte rechtzeitig, bevor der Zahlungsdienstnutzer durch eine solche \
  Vereinbarung gebunden ist, mitteilen. (3) Je nach Art des betreffenden Zahlungsvorgangs teilt ein \
  Lieferant von Waren bzw. ein Dienstleister, der unter diese Verordnung fallende Zahlungen \
  akzeptiert, bei der Rechnungsstellung für Waren und Dienstleistungen in der Union seinen Kunden \
  seine IBAN und die BIC seines Zahlungsdienstleisters mit."

def art7_1_2 : Zitat := zitat "02021R1230-20240408" "Art. 7 Abs. 1–2"
  "Die Mitgliedstaaten sehen keine zahlungsbilanzstatistisch begründeten innerstaatlichen Pflichten \
  der Zahlungsdienstleister zur Meldung von Zahlungsverkehrsdaten im Zusammenhang mit Zahlungen \
  ihrer Kunden vor. (2) Unbeschadet von Absatz 1 können die Mitgliedstaaten aggregierte Daten oder \
  andere relevante, ohne weiteres verfügbare Informationen erfassen, sofern diese Erfassung keinen \
  Einfluss auf die vollautomatische Zahlungsabwicklung hat und die Zahlungsdienstleister die Daten \
  vollautomatisch erfassen können."

def art14_1_2 : Zitat := zitat "02021R1230-20240408" "Art. 14 Abs. 1–2"
  "Die Kommission legt dem Europäischen Parlament, dem Rat, der EZB und dem Europäischen \
  Wirtschafts- und Sozialausschuss bis zum 19. April 2022 einen Bericht über die Anwendung und die \
  Auswirkungen dieser Verordnung vor, der insbesondere Folgendes enthalten muss:"

def art14_2_zeitraum : Zitat := zitat "02021R1230-20240408" "Art. 14 Abs. 2"
  "Der in Absatz 1 genannte Bericht umfasst mindestens den Zeitraum vom 15. Dezember 2019 bis zum \
  19. Oktober 2021."

/-! ## Exakte Basispunkt- und Wechselkurs-Verhältnisarithmetik (Art. 4 Abs. 1, ErwG 10) -/

/-- Exakte ganzzahlige Prüfung (ohne Floats!): Entspricht der offengelegte prozentuale Aufschlag
    `offengelegterAufschlagBp` (in Basispunkten, `1 bp = 0,01 %`) exakt dem Verhältnis von
    `angebotsKurs` zum letzten verfügbaren EZB-Referenzwechselkurs `ezbKurs` (beide strikt positiv,
    in identischer Ganzzahl-Skala, z. B. Preis in Kontowährung je 10 000 Einheiten Fremdwährung)?
    Formel per exakter Kreuzmultiplikation:
    `angebotsKurs * 10_000 = ezbKurs * (10_000 + offengelegterAufschlagBp)`. -/
def aufschlagExaktBp (angebotsKurs ezbKurs : Nat) (offengelegterAufschlagBp : Basispunkte) : Bool :=
  angebotsKurs > 0 && ezbKurs > 0 &&
  angebotsKurs * basispunkteFaktor == ezbKurs * (basispunkteFaktor + offengelegterAufschlagBp)

/-- Prüft per exakter Kreuzmultiplikation, ob der tatsächliche Kursaufschlag den offengelegten
    Aufschlag `offengelegterAufschlagBp` **nicht übersteigt** (reine Unterdeklarationsprüfung für
    positive Kurse; für die vollständige Art.-4-Abs.-1-Konformitätsprüfung einschließlich
    Festgebühren und Überdeklarationsverbot siehe `aufschlagGesamtKorrektBp`!). -/
def aufschlagNichtUnterdeklariertBp (angebotsKurs ezbKurs : Nat)
    (offengelegterAufschlagBp : Basispunkte) : Bool :=
  angebotsKurs > 0 && ezbKurs > 0 &&
  angebotsKurs * basispunkteFaktor ≤ ezbKurs * (basispunkteFaktor + offengelegterAufschlagBp)

/-- Berechnet bei `angebotsKurs ≥ ezbKurs > 0` den abgerundeten ganzzahligen Aufschlag in
    Basispunkten (`none` bei ungültigem EZB-Kurs `0` oder Abschlag unter EZB-Kurs). -/
def berechneAufschlagBpAbgerundet (angebotsKurs ezbKurs : Nat) : Option Basispunkte :=
  if ezbKurs == 0 || angebotsKurs < ezbKurs then
    none
  else
    some (((angebotsKurs - ezbKurs) * basispunkteFaktor) / ezbKurs)

/-- Berechnet den exakten ganzzahligen Gesamtpreis der Währungsumrechnung in Kontowährung
    (skaliert mit `kursBezugsEinheit`): Wechselkurspreis zuzüglich etwaiger separater, nicht
    bereits im Kurs eingerechneter Festgebühr (`Art. 4 Abs. 1`: „die gesamten
    Währungsumrechnungsentgelte“). -/
def gesamtpreisUmrechnungSkaliert (angebotsKurs zahlungsbetragFremdEinheiten
    kursBezugsEinheit : Nat) (festgebuehrUmrechnungCent : Cent) : Nat :=
  zahlungsbetragFremdEinheiten * angebotsKurs + festgebuehrUmrechnungCent * kursBezugsEinheit

/-- **Vollständige Art.-4-Abs.-1-Genauigkeitsprüfung in ganzen Basispunkten (ohne Floats):**
    Prüft per exakter ganzzahliger Arithmetik, ob der offengelegte prozentuale Aufschlag
    `offengelegterAufschlagBp` die **gesamten tatsächlichen Währungsumrechnungsentgelte**
    (Wechselkursaufschlag + separate Festgebühr `festgebuehrUmrechnungCent`) zutreffend abbildet:
    * **Normativer Hinweis zu Art. 4 Abs. 1 CBPR2:** Art. 4 Abs. 1 verlangt die Offenlegung der
      gesamten Währungsumrechnungsentgelte als **prozentualen Aufschlag** über den letzten
      verfügbaren EZB-Referenzwechselkurs und schreibt selbst **keine** Rundung auf ganze
      Basispunkte vor. Für eine verlustfreie Prüfung beliebiger prozentualer Angaben ohne Rundung
      (z. B. `0,005 % = 0,5 bp`) siehe `aufschlagGesamtExaktProzentBruch`.
    * Ungültige Eingaben (`angebotsKurs = 0`, `ezbKurs = 0`, `zahlungsbetragFremdEinheiten = 0`,
      `kursBezugsEinheit = 0`) werden stets abgelehnt (`false`).
    * Ein Gesamtpreis unterhalb des EZB-Referenzpreises (`gesamtPreis < ezbPreis`) entspricht
      keinem nicht-negativen Aufschlag `offengelegterAufschlagBp : Nat` (`false`).
    * Sowohl **Unterdeklaration** (Verschweigen von Wechselkursaufschlag oder Festgebühr) als auch
      **Überdeklaration** (z. B. Ausweis von `100` oder `9.999 bp` bei tatsächlich `0 bp`, oder
      `351 bp` bei tatsächlich `350 bp`) werden abgelehnt (`false`)!
    * Bei nicht ganzzahligen Basispunkt-Brüchen bestimmt die Formel
      `(2 * num + ezbPreis) / (2 * ezbPreis)` die **eindeutige kaufmännische Rundung (half-up)**
      auf den nächsten ganzen Basispunkt (bei exakt `0,5 bp` wird eindeutig `1 bp` akzeptiert und
      `0 bp` abgelehnt; siehe `art4_aufschlag_bp_eindeutig`). -/
def aufschlagGesamtKorrektBp (angebotsKurs ezbKurs zahlungsbetragFremdEinheiten
    kursBezugsEinheit : Nat) (festgebuehrUmrechnungCent : Cent)
    (offengelegterAufschlagBp : Basispunkte) : Bool :=
  if angebotsKurs == 0 || ezbKurs == 0 || zahlungsbetragFremdEinheiten == 0 ||
     kursBezugsEinheit == 0 then
    false
  else
    let gesamtPreis := gesamtpreisUmrechnungSkaliert angebotsKurs zahlungsbetragFremdEinheiten
      kursBezugsEinheit festgebuehrUmrechnungCent
    let ezbPreis := zahlungsbetragFremdEinheiten * ezbKurs
    if gesamtPreis < ezbPreis then
      false
    else
      let num := (gesamtPreis - ezbPreis) * basispunkteFaktor
      offengelegterAufschlagBp == (2 * num + ezbPreis) / (2 * ezbPreis)

/-- **Verlustfreie Art.-4-Abs.-1-Vergleichsprüfung ohne Rundung auf ganze Basispunkte (ohne Floats):**
    Art. 4 Abs. 1 CBPR2 verlangt einen prozentualen Aufschlag für die gesamten
    Währungsumrechnungsentgelte und schreibt selbst keine Rundung auf ganze Basispunkte vor.
    Prüft per exakter ganzzahliger Kreuzmultiplikation ohne jede Rundung, ob der tatsächliche
    Gesamtaufschlag (Wechselkursaufschlag + separate Festgebühr) exakt dem als Bruch
    `prozentZaehler / prozentNenner` Prozent offengelegten Aufschlag entspricht — sodass z. B.
    `0,005 %` (`0,5 bp`) als `5 / 1_000` (oder `1 / 200`) verlustfrei darstellbar bleibt. -/
def aufschlagGesamtExaktProzentBruch (angebotsKurs ezbKurs zahlungsbetragFremdEinheiten
    kursBezugsEinheit : Nat) (festgebuehrUmrechnungCent : Cent)
    (prozentZaehler prozentNenner : Nat) : Bool :=
  if angebotsKurs == 0 || ezbKurs == 0 || zahlungsbetragFremdEinheiten == 0 ||
     kursBezugsEinheit == 0 || prozentNenner == 0 then
    false
  else
    let gesamtPreis := gesamtpreisUmrechnungSkaliert angebotsKurs zahlungsbetragFremdEinheiten
      kursBezugsEinheit festgebuehrUmrechnungCent
    let ezbPreis := zahlungsbetragFremdEinheiten * ezbKurs
    if gesamtPreis < ezbPreis then
      false
    else
      (gesamtPreis - ezbPreis) * 100 * prozentNenner == ezbPreis * prozentZaehler

/-- ErwG 10 Satz 2 (indirekte Umrechnung zwischen zwei Nicht-Euro-EU-Währungen A und B über zwei
    EZB-Euro-Referenzkurse):
    Sind `ezbAProEur` und `ezbBProEur` die EZB-Kurse (Einheiten A bzw. B je 1 EUR in identischer
    Skala, `> 0`) und lautet der angebotene Kurs als Bruch `angebotsZaehler / angebotsNenner`
    (Einheiten A je Einheit B, beide `> 0`), so ist der abgeleitete EZB-Kreuzkurs
    `ezbAProEur / ezbBProEur`. Die exakte Kreuzmultiplikations-Bedingung gegen Unterdeklaration
    lautet ohne Rundungsfehler:
    `angebotsZaehler * ezbBProEur * 10_000 ≤ angebotsNenner * ezbAProEur * (10_000 + aufschlagBp)`. -/
def kreuzkursAufschlagNichtUnterdeklariertBp
    (angebotsZaehler angebotsNenner ezbAProEur ezbBProEur : Nat)
    (offengelegterAufschlagBp : Basispunkte) : Bool :=
  angebotsZaehler > 0 && angebotsNenner > 0 && ezbAProEur > 0 && ezbBProEur > 0 &&
  angebotsZaehler * ezbBProEur * basispunkteFaktor ≤
    angebotsNenner * ezbAProEur * (basispunkteFaktor + offengelegterAufschlagBp)

/-- ErwG 10 Satz 2: Zweiseitige Genauigkeitsprüfung für abgeleitete EZB-Kreuzkurse mit eindeutiger
    kaufmännischer Rundung (`half-up`, lehnt sowohl Unter- als auch Überdeklaration ab und verlangt
    strikt positive Kursangaben). -/
def kreuzkursAufschlagKorrektBp
    (angebotsZaehler angebotsNenner ezbAProEur ezbBProEur : Nat)
    (offengelegterAufschlagBp : Basispunkte) : Bool :=
  if angebotsZaehler == 0 || angebotsNenner == 0 || ezbAProEur == 0 || ezbBProEur == 0 then
    false
  else
    let ist := angebotsZaehler * ezbBProEur
    let ezb := angebotsNenner * ezbAProEur
    if ist < ezb then
      false
    else
      let num := (ist - ezb) * basispunkteFaktor
      offengelegterAufschlagBp == (2 * num + ezb) / (2 * ezb)

/-! ## Art. 4: Kartengebundene Zahlungsvorgänge (ATM / POS), elektronische Mitteilungen & Opt-out -/

/-- Akteur der Währungsumrechnung bei kartengebundenen Zahlungsvorgängen nach Art. 4. -/
inductive UmrechnungsAkteurArt4 where
  /-- Zahlungsdienstleister des Zahlers (Kartenherausgeber: Abs. 1, 2, 5, 6, 7). -/
  | zahlungsdienstleisterDesZahlers
  /-- Partei, die Währungsumrechnung am Geldautomaten (ATM) oder an der Verkaufsstelle (POS)
      gemäß Art. 59 Abs. 2 PSD2 anbietet (DCC-Anbieter: Abs. 1, 3, 4, 7). -/
  | dccParteiAtmOderPos
deriving DecidableEq, Repr

/-- Darstellung des nach **Art. 4 Abs. 1 CBPR2** offengelegten prozentualen Aufschlags über den
    letzten verfügbaren EZB-Referenzwechselkurs.
    * **Normativer Hintergrund:** Art. 4 Abs. 1 CBPR2 schreibt einen prozentualen Aufschlag vor und
      lässt die Rundungspräzision offen.
    * `.exakterProzentBruch` prüft den exakten verlustfreien Prozentwert ohne jede Rundung
      (z. B. `0,005 % = 5 / 1_000` oder `1 / 200`, über `aufschlagGesamtExaktProzentBruch`).
    * `.gerundetBasispunkte` verwendet als explizite Modellannahme eine eindeutige kaufmännische
      Rundung (`half-up`) auf ganze Basispunkte (über `aufschlagGesamtKorrektBp`). -/
inductive OffengelegterAufschlagArt4 where
  /-- Explizite Modellannahme: Aufschlag gerundet in ganzen Basispunkten (`1 bp = 0,01 %`) mit
      eindeutiger kaufmännischer Rundung (`half-up`, z. B. `0,5 bp` → `1 bp`). -/
  | gerundetBasispunkte (bp : Basispunkte)
  /-- Exakte, verlustfreie Prozentangabe als Bruch `zaehler / nenner` Prozent
      (z. B. `5 / 1_000` oder `1 / 200` für `0,005 %`; `nenner = 0` wird als ungültig abgelehnt). -/
  | exakterProzentBruch (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- Prüfungsanfrage für die Vorab-, Plattform- und Quittungspflichten nach Art. 4 Abs. 1–4 und 7.
    Hinweis (ErwG 11 & 14): „Verkaufsstelle“ umfasst sowohl physische POS-Terminals als auch
    Online-Kartenzahlungen (E-Commerce).
    Hinweis zu `offengelegterAufschlag`: Art. 4 Abs. 1 CBPR2 schreibt einen prozentualen Aufschlag
    vor und lässt die Rundungspräzision offen; `.exakterProzentBruch` prüft den exakten
    verlustfreien Prozentwert (z. B. `0,005 % = 5/1_000` oder `1/200`), während
    `.gerundetBasispunkte` als explizite Modellannahme kaufmännische Rundung (`half-up`) auf ganze
    Basispunkte verwendet. -/
structure KartenTransparenzAnfrageArt4 where
  /-- Anwendungsbereich nach Art. 1 Abs. 2 UAbs. 2 und Abs. 3. -/
  geltung : GeltungsAnfrageArt1
  /-- Handelnder Akteur (Kartenherausgeber-ZDL vs. DCC-Partei am ATM/POS). -/
  akteur : UmrechnungsAkteurArt4
  /-- Tatsächlicher angebotener Wechselkurs (ganzzahlig skaliert, je `kursBezugsEinheit`
      Fremdwährungseinheiten in Kontowährung-Cent; muss `> 0` sein!). -/
  angebotsKurs : Nat
  /-- Letzter verfügbarer EZB-Euro-Referenzwechselkurs (in derselben Skala; muss `> 0` sein!). -/
  ezbKurs : Nat
  /-- Zahlungsbetrag in kleinsten Einheiten der Fremdwährung (z. B. `10_000` für 100,00 Einheiten;
      maßgeblich zur Einrechnung separater Festgebühren in den Gesamt-Aufschlag nach Art. 4 Abs. 1;
      muss `> 0` sein). -/
  zahlungsbetragFremdEinheiten : Nat := 10_000
  /-- Bezugsgröße der Kurse `angebotsKurs` und `ezbKurs` (z. B. `10_000` für Kurs je 100,00
      Fremdwährungseinheiten; muss `> 0` sein). -/
  kursBezugsEinheit : Nat := 10_000
  /-- Zusätzliche, nicht bereits im Wechselkurs eingerechnete Festgebühr für die
      Währungsumrechnung (in derselben Kontowährungseinheit wie `angebotsKurs` / `ezbKurs`). -/
  festgebuehrUmrechnungCent : Cent := 0
  /-- Offengelegter prozentualer Aufschlag (Art. 4 Abs. 1): entweder als exakter verlustfreier
      Prozentbruch (`.exakterProzentBruch`) oder — als explizite Modellannahme — kaufmännisch
      (`half-up`) auf ganze Basispunkte gerundet (`.gerundetBasispunkte`). -/
  offengelegterAufschlag : OffengelegterAufschlagArt4
  /-- Wurde der Aufschlag *vor* Auslösung des Zahlungsvorgangs offengelegt (Art. 4 Abs. 1 Satz 2)? -/
  vorAusloesungOffengelegt : Bool
  /-- Art. 4 Abs. 2 (gilt für **alle Zahlungsdienstleister** i. S. d. Art. 2 Nr. 5 — auch wenn ein
      ZDL in der Rolle `.dccParteiAtmOderPos` agiert!): Aufschlag auf allgemein verfügbarer, leicht
      zugänglicher elektronischer Plattform verständlich veröffentlicht? `none` → `.offen`. -/
  oeffentlichePlattformKonformAbs2 : Option Bool
  /-- Art. 4 Abs. 3 (nur DCC-Partei ATM/POS): Betrag an Zahlungsempfänger in Empfängerwährung UND
      Betrag vom Zahler in Zahlerkontowährung vor Auslösung bereitgestellt? -/
  dccBeideBetraegeVorAusloesungAbs3 : Bool
  /-- Art. 4 Abs. 4 Satz 1 (nur DCC-Partei): Aufschlag am ATM/POS deutlich angezeigt? `none` → `.offen`. -/
  dccDeutlichAngezeigtAbs4 : Option Bool
  /-- Art. 4 Abs. 4 Satz 2 (nur DCC-Partei): Vor Auslösung über Möglichkeit informiert, in
      Empfängerwährung zu zahlen und Umrechnung vom eigenen ZDL durchführen zu lassen? -/
  dccWahlhinweisVorAusloesungAbs4 : Bool
  /-- Art. 4 Abs. 4 Satz 3 (nur DCC-Partei): Infos aus Abs. 1 und 3 nach Auslösung auf dauerhaftem
      Datenträger (z. B. Quittung) bereitgestellt? -/
  dccDauerhafterDatentraegerNachherAbs4 : Bool
  /-- Art. 4 Abs. 7: Kostenlos bereitgestellt (`entgeltInfoCent = 0`)? -/
  entgeltFuerInformationCent : Cent
  /-- Art. 4 Abs. 7: In neutraler und verständlicher Weise bereitgestellt? `none` → `.offen`. -/
  neutralUndVerstaendlichAbs7 : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1–4 und Abs. 7: Liegt ein Pflichtverstoß bei den Transparenzpflichten für den
    kartengebundenen Zahlungsvorgang (physischer ATM/POS oder Online-Verkaufsstelle) vor?
    * Außerhalb des Anwendungsbereichs (Art. 1 Abs. 2 UAbs. 2 — z. B. Drittstaatswährung USD) → `.nein`.
    * **Art. 4 Abs. 1:** Art. 4 Abs. 1 CBPR2 schreibt einen prozentualen Aufschlag vor und lässt die
      Rundungspräzision offen. Zugrunde gelegt werden stets die **gesamten tatsächlichen
      Umrechnungsentgelte** (Wechselkursaufschlag + separate Festgebühr):
      - `.exakterProzentBruch` prüft den exakten verlustfreien Prozentwert (z. B. `0,005 % = 5/1_000`
        oder `1/200`, über `aufschlagGesamtExaktProzentBruch`).
      - `.gerundetBasispunkte` verwendet als explizite Modellannahme kaufmännische Rundung
        (`half-up`) auf ganze Basispunkte (über `aufschlagGesamtKorrektBp`).
      Sowohl ungültige Eingaben (z. B. Angebotskurs `0` oder Bruchnenner `0`) als auch Unter- und
      Überdeklaration des Aufschlags begründen `.ja` Verstoß!
    * **Art. 4 Abs. 2:** Gilt für jeden **Zahlungsdienstleister** (`istZahlungsdienstleisterArt2Nr5`),
      **auch** wenn dieser am ATM oder an der Verkaufsstelle als `.dccParteiAtmOderPos` auftritt
      (unabhängige Nicht-ZDL-DCC-Parteien unterliegen dagegen nur Abs. 1, 3, 4 und 7). -/
def kartenTransparenzVerstossArt4Abs1Bis4Und7 (a : KartenTransparenzAnfrageArt4) : Ergebnis :=
  let istDcc := a.akteur == .dccParteiAtmOderPos
  if !transparenzGeltungsbereichArt4Und5 a.geltung istDcc then
    .nein
  else
    let aufschlagKorrekt : Bool :=
      match a.offengelegterAufschlag with
      | .gerundetBasispunkte bp =>
        aufschlagGesamtKorrektBp a.angebotsKurs a.ezbKurs a.zahlungsbetragFremdEinheiten
          a.kursBezugsEinheit a.festgebuehrUmrechnungCent bp
      | .exakterProzentBruch z n =>
        aufschlagGesamtExaktProzentBruch a.angebotsKurs a.ezbKurs a.zahlungsbetragFremdEinheiten
          a.kursBezugsEinheit a.festgebuehrUmrechnungCent z n
    let basisMangel : Bool :=
      !aufschlagKorrekt ||
      !a.vorAusloesungOffengelegt ||
      a.entgeltFuerInformationCent > 0
    if basisMangel then
      .ja
    else
      let neutralMangel := ergebnisNicht (vonOption a.neutralUndVerstaendlichAbs7)
      let plattformMangel : Ergebnis :=
        if istZahlungsdienstleisterArt2Nr5 a.geltung.zdlKategorie then
          ergebnisNicht (vonOption a.oeffentlichePlattformKonformAbs2)
        else
          .nein
      match a.akteur with
      | .zahlungsdienstleisterDesZahlers =>
        ergebnisOder neutralMangel plattformMangel
      | .dccParteiAtmOderPos =>
        if !a.dccBeideBetraegeVorAusloesungAbs3 ||
           !a.dccWahlhinweisVorAusloesungAbs4 ||
           !a.dccDauerhafterDatentraegerNachherAbs4 then
          .ja
        else
          let anzeigeMangel := ergebnisNicht (vonOption a.dccDeutlichAngezeigtAbs4)
          ergebnisOder neutralMangel (ergebnisOder plattformMangel anzeigeMangel)

/-- Sprachfassungs-Lesart zu **Art. 4 Abs. 5 UAbs. 2** (DE „Ungeachtet“ / EN „Notwithstanding“
    vs. FR „Sans préjudice“) für wiederholte ATM- oder POS-Kartenzahlungen in derselben Unionswährung
    innerhalb desselben Kalendermonats. -/
inductive LesartArt4Abs5Mitteilungshaeufigkeit where
  /-- DE („Ungeachtet des Unterabsatzes 1“) und EN („Notwithstanding the first subparagraph“)
      i. V. m. ErwG 14: Nach einmaliger elektronischer Mitteilung in diesem Kalendermonat für
      dieselbe Währung löst eine weitere Kartenzahlung in derselben Währung im selben Monat keine
      erneute Mitteilungspflicht aus (monatliche Deckelung). -/
  | deEnUngeachtetMonatlicheDeckelung
  /-- FR („Sans préjudice du premier alinéa“ = „Unbeschadet des Unterabsatzes 1“): Die monatliche
      Mitteilung tritt kumulativ neben UAbs. 1; die unverzügliche Einzelmitteilung bei jedem
      Zahlungsauftrag bleibt unberührt. -/
  | frSansPrejudiceKumulativ
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Pflicht zur elektronischen Mitteilung durch den Zahler-ZDL nach
    **Art. 4 Abs. 5 und Abs. 6**. -/
structure ElektronischeMitteilungAnfrageArt4Abs5_6 where
  /-- Prüfdatum (`YYYYMMDD`). -/
  datum : DatumZahl
  /-- Währung des ATM- oder POS-Zahlungsauftrags (muss eine Unionswährung sein!). -/
  zahlungsWaehrung : Waehrung
  /-- Weicht die Zahlungswährung von der Währung des Kontos des Zahlers ab? -/
  abweichendVonKontowaehrung : Bool
  /-- Rechtsstellung des Zahlungsdienstnutzers (Art. 2 Nr. 11–12). -/
  nutzerStatus : NutzerStatusArt2
  /-- Art. 4 Abs. 6 UAbs. 2: Hat der Zahlungsdienstnutzer (auch Verbraucher!) auf den Erhalt der
      elektronischen Mitteilungen verzichtet (Opt-out)? -/
  nutzerHatOptOutErklaert : Bool
  /-- Art. 4 Abs. 6 UAbs. 3: Haben ZDL und Nicht-Verbraucher die Abbedingung von Abs. 5 (und 6)
      vertraglich vereinbart? (Unwirksam gegenüber Verbrauchern!) -/
  nichtVerbraucherAbbedingungVereinbart : Bool
  /-- Wurde in diesem Kalendermonat für diese Karte und dieselbe Währung bereits eine
      elektronische Mitteilung versendet? -/
  bereitsInDiesemMonatFuerSelbeWaehrungGesendet : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 5–6: Muss der Zahler-ZDL für diesen ATM- oder POS-Zahlungsauftrag eine unverzügliche
    elektronische Mitteilung (über den vereinbarten Kanal nach Abs. 6 UAbs. 1) versenden?
    * Außerhalb Geltung (`datum < 20210819`), bei Drittstaatswährung oder gleicher Währung → `.nein`.
    * Bei erklärtem Nutzer-Opt-out (Abs. 6 UAbs. 2) → `.nein`.
    * Bei vereinbarter Nicht-Verbraucher-Abbedingung (Abs. 6 UAbs. 3): `.nein` für
      `.kleinstunternehmen` und `.sonstigerUnternehmer`, wirkungslos für `.verbraucher`, `.offen`
      für `.ungeklaert`!
    * Bei Folgetransaktion in derselben Währung im selben Monat: hängt an
      `LesartArt4Abs5Mitteilungshaeufigkeit` (DE/EN `.nein` vs. FR `.ja`). -/
def elektronischeMitteilungPflichtArt4Abs5_6 (l : LesartArt4Abs5Mitteilungshaeufigkeit)
    (a : ElektronischeMitteilungAnfrageArt4Abs5_6) : Ergebnis :=
  if !cbpr2ZeitlichInKraftArt16 a.datum || !a.zahlungsWaehrung.istEuWaehrung ||
     !a.abweichendVonKontowaehrung then
    .nein
  else if a.nutzerHatOptOutErklaert then
    .nein
  else
    let pflichtNachFrequenz : Ergebnis :=
      if a.bereitsInDiesemMonatFuerSelbeWaehrungGesendet then
        match l with
        | .deEnUngeachtetMonatlicheDeckelung => .nein
        | .frSansPrejudiceKumulativ => .ja
      else
        .ja
    if !a.nichtVerbraucherAbbedingungVereinbart then
      pflichtNachFrequenz
    else
      match a.nutzerStatus with
      | .verbraucher => pflichtNachFrequenz
      | .kleinstunternehmen | .sonstigerUnternehmer => .nein
      | .ungeklaert => ergebnisUnd .offen pflichtNachFrequenz

/-- Art. 4 Abs. 5 UAbs. 1: Wurde eine geschuldete elektronische Mitteilung fristgerecht
    („unverzüglich“ / EN „without undue delay“) versendet? Bei ungeklärter Unverzüglichkeit
    (`none`) ehrlich `.offen`. -/
def elektronischeMitteilungFristgerechtArt4Abs5 (gesendet : Bool)
    (ohneUebermaessigeVerzoegerung : Option Bool) : Ergebnis :=
  if !gesendet then .nein else vonOption ohneUebermaessigeVerzoegerung

/-- Pflichtenblöcke des Art. 4 zur Prüfung der Reichweite der Nicht-Verbraucher-Abbedingung nach
    **Art. 4 Abs. 6 UAbs. 3** (wichtig auch für die PSD2-Art.-38-Brücke!). -/
inductive Art4PflichtenBlock where
  /-- Abs. 1: Prozentualer Aufschlag auf EZB-Referenzwechselkurs vor Auslösung. -/
  | abs1_ezbAufschlagVorAusloesung
  /-- Abs. 2: Veröffentlichung auf allgemein zugänglicher elektronischer Plattform. -/
  | abs2_oeffentlichePlattform
  /-- Abs. 3: DCC-Beträge in Empfänger- und Kontowährung vor Auslösung. -/
  | abs3_dccBeideBetraege
  /-- Abs. 4: Deutliche Anzeige, Wahlhinweis und dauerhafter Datenträger. -/
  | abs4_dccAnzeigeWahlUndDatentraeger
  /-- Abs. 5: Unverzügliche / monatliche elektronische Mitteilung durch Zahler-ZDL. -/
  | abs5_elektronischeMitteilung
  /-- Abs. 6: Vereinbarung elektronischer Kanal & Opt-out-Angebot. -/
  | abs6_kanalUndOptOut
  /-- Abs. 7: Kostenlosigkeit, Neutralität und Verständlichkeit. -/
  | abs7_kostenlosNeutralVerstaendlich
deriving DecidableEq, Repr

/-- Art. 4 Abs. 6 UAbs. 3: Darf der jeweilige Pflichtenblock des Art. 4 vertraglich abbedungen
    werden?
    * Abs. 1–4 und Abs. 7 sind **zwingend** (`.nein`) — auch gegenüber Nicht-Verbrauchern!
    * Nur Abs. 5 und Abs. 6 sind abdingbar — und zwar ausschließlich gegenüber Nicht-Verbrauchern
      (einschließlich Kleinstunternehmen!). -/
def abbedingungArt4Zulaessig (block : Art4PflichtenBlock) (nutzer : NutzerStatusArt2) : Ergebnis :=
  match block with
  | .abs5_elektronischeMitteilung | .abs6_kanalUndOptOut =>
    match nutzer with
    | .verbraucher => .nein
    | .kleinstunternehmen | .sonstigerUnternehmer => .ja
    | .ungeklaert => .offen
  | _ => .nein

/-! ## Art. 5: Währungsumrechnungsentgelte bei Überweisungen -/

/-- Auslösekanal einer Überweisung im Sinne von **Art. 5 Abs. 1**. -/
inductive UeberweisungsKanalArt5 where
  /-- Direkt online über die Website des Zahler-ZDL (erfasst). -/
  | direktOnlineWebsiteZdl
  /-- Direkt online über die mobile Banking-Anwendung des Zahler-ZDL (erfasst). -/
  | direktOnlineMobileAppZdl
  /-- Nicht-Online-Kanal: Papierbeleg, Filialschalter oder Telefon (ausgenommen!). -/
  | papierFilialeOderTelefon
  /-- Online-Auslösung über einen Dritt-Zahlungsauslösedienstleister (PISP / Art. 66 PSD2). -/
  | ueberZahlungsausloesedienstleisterPisp
deriving DecidableEq, Repr

/-- Auslegungslesart zur Erfassung von über Zahlungsauslösedienstleister (PISP) eingeleiteten
    Überweisungen unter **Art. 5 Abs. 1**. -/
inductive LesartArt5Abs1PispKanal where
  /-- Wortlautlesart („direkt online über die Website oder über die mobile Banking-Anwendung des
      Zahlungsdienstleisters“): PISP-Auslösung nicht erfasst. -/
  | wortlautNurDirektZdlWebsiteOderApp
  /-- Teleologische Lesart: erfasst, sofern der Zahler-ZDL selbst über seine Online-Schnittstelle
      die Währungsumrechnung vor Auslösung anbietet. -/
  | teleologischUeberZdlSchnittstelle
deriving DecidableEq, Repr

/-- Prüft, ob der Kanal der Überweisung unter Art. 5 Abs. 1 fällt. -/
def kanalErfasstArt5Abs1 (l : LesartArt5Abs1PispKanal) : UeberweisungsKanalArt5 → Bool
  | .direktOnlineWebsiteZdl => true
  | .direktOnlineMobileAppZdl => true
  | .papierFilialeOderTelefon => false
  | .ueberZahlungsausloesedienstleisterPisp =>
    match l with
    | .wortlautNurDirektZdlWebsiteOderApp => false
    | .teleologischUeberZdlSchnittstelle => true

/-- Prüfungsanfrage für die Transparenzpflichten bei Überweisungen nach **Art. 5 Abs. 1–2**.
    Beachte den strukturellen Unterschied zu Art. 4: Art. 5 verlangt **keinen** prozentualen
    EZB-Referenzkurs-Aufschlag, sondern geschätzte Entgelte, geschätzten Gesamtbetrag (Kontowährung)
    und geschätzten Empfängerbetrag (Empfängerwährung). -/
structure UeberweisungsTransparenzAnfrageArt5 where
  geltung : GeltungsAnfrageArt1
  /-- Bietet der Zahler-ZDL selbst die Währungsumrechnung an (Art. 5 Abs. 1)? -/
  umrechnungDurchZahlerZdlAngeboten : Bool
  /-- Auslösekanal (Website, Mobile App, Papier/Filiale, PISP). -/
  kanal : UeberweisungsKanalArt5
  /-- Abs. 1: Geschätzte Währungsumrechnungsentgelte vor Auslösung mitgeteilt? -/
  geschaetzteUmrechnungsentgelteVorAusloesung : Bool
  /-- Abs. 2 Satz 1: Geschätzter Gesamtbetrag der Überweisung inkl. aller Transaktions- und
      Währungsumrechnungsentgelte in der Kontowährung des Zahlers vor Auslösung mitgeteilt? -/
  geschaetzterGesamtbetragKontowaehrungVorAusloesung : Bool
  /-- Abs. 2 Satz 2: Geschätzter dem Zahlungsempfänger zu überweisender Betrag in der
      Empfängerwährung vor Auslösung mitgeteilt? -/
  geschaetzterEmpfaengerbetragVorAusloesung : Bool
  /-- Abs. 1–2: In klarer, neutraler und verständlicher Weise mitgeteilt? `none` → `.offen`. -/
  klarNeutralVerstaendlich : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1–2: Liegt ein Verstoß gegen die vorvertraglichen Transparenzpflichten bei der
    Online-Überweisung mit Währungsumrechnung vor? -/
def ueberweisungsTransparenzVerstossArt5 (l : LesartArt5Abs1PispKanal)
    (a : UeberweisungsTransparenzAnfrageArt5) : Ergebnis :=
  if !transparenzGeltungsbereichArt4Und5 a.geltung false ||
     !a.umrechnungDurchZahlerZdlAngeboten ||
     !kanalErfasstArt5Abs1 l a.kanal then
    .nein
  else if !a.geschaetzteUmrechnungsentgelteVorAusloesung ||
          !a.geschaetzterGesamtbetragKontowaehrungVorAusloesung ||
          !a.geschaetzterEmpfaengerbetragVorAusloesung then
    .ja
  else
    ergebnisNicht (vonOption a.klarNeutralVerstaendlich)

/-! ## Art. 6 (IBAN/BIC-Erleichterung), Art. 7 (Zahlungsbilanz) und Art. 14 (Überprüfung) -/

/-- Art. 6 Abs. 1 UAbs. 3: Ist ein Entgelt des ZDL für die Mitteilung bzw. Kontoauszugsangabe von
    IBAN und BIC zulässig? Strikt unentgeltlich (`0` Cent zulässig, `≥ 1` Cent verboten). -/
def ibanBicInfoEntgeltZulaessigArt6Abs1 (entgeltCent : Cent) : Bool :=
  entgeltCent == 0

/-- Auslegungslesart zur redaktionellen Beschränkung des **Art. 6 Abs. 2** auf „Artikel 3 Absatz 1“
    (Euro) ohne Erwähnung des Art. 3 Abs. 2 (Art.-13-Opt-in-Landeswährungen). -/
inductive LesartArt6Abs2OptInWaehrung where
  /-- Wortlautlesart: Zusatzentgelt bei fehlender IBAN/BIC nur bei Euro-Zahlungen (Art. 3 Abs. 1). -/
  | wortlautNurArt3Abs1Euro
  /-- Systematische Lesart: gilt entsprechend auch für Art.-13-Opt-in-Währungen (Art. 3 Abs. 2). -/
  | systematischAuchArt3Abs2OptIn
deriving DecidableEq, Repr

/-- Art. 6 Abs. 2: Darf der ZDL ein über Art. 3 hinausgehendes Zusatzentgelt verlangen, weil der
    Zahlungsdienstnutzer die grenzüberschreitende Zahlung ohne IBAN (und sofern nach SEPA-VO
    angebracht BIC) in Auftrag gegeben hat? -/
def zusatzentgeltOhneIbanBicZulaessigArt6Abs2 (l : LesartArt6Abs2OptInWaehrung)
    (waehrung : Waehrung)
    (ibanOderErforderlicheBicFehlt : Bool)
    (vereinbartUndRechtzeitigVorherMitgeteilt : Bool)
    (angemessenUndKostenorientiert : Option Bool) : Ergebnis :=
  let waehrungErfasst : Bool :=
    match waehrung with
    | .euro => true
    | .optInEuLandeswaehrung _ _ notifiziert tage =>
      match l with
      | .wortlautNurArt3Abs1Euro => false
      | .systematischAuchArt3Abs2OptIn => optInWirksamArt13 notifiziert tage
    | _ => false
  if !waehrungErfasst || !ibanOderErforderlicheBicFehlt || !vereinbartUndRechtzeitigVorherMitgeteilt then
    .nein
  else
    vonOption angemessenUndKostenorientiert

/-- Art. 7 Abs. 1–2: Ist eine mitgliedstaatliche zahlungsbilanzstatistische Datenerhebung bei ZDL
    zulässig?
    * Einzelzahlungsbasierte Meldepflicht für Kundenzahlungen → verboten (`false`, Abs. 1).
    * Aggregierte / frei verfügbare Daten → zulässig nur, wenn KEIN Einfluss auf die
      vollautomatische Zahlungsabwicklung (STP) besteht UND die Erfassung vollautomatisch erfolgen
      kann (Abs. 2). -/
def zahlungsbilanzErhebungZulaessigArt7 (einzelzahlungsbasiertAbs1 : Bool)
    (aggregiertOderFreiVerfuegbar : Bool)
    (keinEinflussAufVollautomatischeAbwicklung : Bool)
    (vollautomatischErfassbar : Bool) : Bool :=
  !einzelzahlungsbasiertAbs1 &&
  aggregiertOderFreiVerfuegbar &&
  keinEinflussAufVollautomatischeAbwicklung &&
  vollautomatischErfassbar

/-- Art. 14 Abs. 1: Wurde der Anwendungs- und Wirkungsbericht der Kommission fristgerecht bis zum
    **19. April 2022** vorgelegt? -/
def kommissionsBerichtFristgerechtArt14Abs1 (vorlageDatum : DatumZahl) : Bool :=
  vorlageDatum ≤ stichtagBerichtKommissionArt14Abs1

/-- Art. 14 Abs. 2 Satz 1: Deckt der Berichtszeitraum `[vonDatum, bisDatum]` mindestens den
    zwingenden Zeitraum vom **15. Dezember 2019 bis zum 19. Oktober 2021** ab? -/
def berichtsZeitraumAusreichendArt14Abs2 (vonDatum bisDatum : DatumZahl) : Bool :=
  vonDatum ≤ pruefzeitraumBeginnArt14Abs2 && bisDatum ≥ pruefzeitraumEndeArt14Abs2

/-! ## Beweise, exakte Basispunkt-Grenzen und Lesartendivergenzen -/

/-- Exakte ganzzahlige Basispunkt-Grenzsätze (ohne Floats!):
    1. Direkter Kurs (`ezbKurs = 10_000`, `angebotsKurs = 10_350`, d. h. `3,50 % = 350 bp`):
       `350 bp` exakt (`true`), `349 bp` Unterdeklaration (`false`), `351 bp` Überdeklaration
       (`false`); ungültiger Angebotskurs `0` wird stets abgelehnt (`false`).
    2. Gesamtpreisprüfung (`aufschlagGesamtKorrektBp`): tatsächlich `0 bp` akzeptiert nur `0 bp`
       (nicht `1`, `100` oder `9.999 bp`!); eine separate Festgebühr (`250` Cent auf `2.500` Cent
       EZB-Referenzwert = `+1.000 bp`) muss in den Gesamtaufschlag eingerechnet werden (`200 bp`
       Kursaufschlag + `1.000 bp` Festgebühr = `1.200 bp`).
    3. Indirekte Kreuzkurs-Prüfung (ErwG 10 Satz 2: PLN → SEK über zwei EZB-Kurse) sowohl gegen
       Unter- als auch gegen Überdeklaration. -/
theorem art4_basispunkt_arithmetik_grenzen :
    aufschlagExaktBp 10_350 10_000 350 = true ∧
    aufschlagNichtUnterdeklariertBp 10_350 10_000 350 = true ∧
    aufschlagNichtUnterdeklariertBp 10_350 10_000 349 = false ∧
    aufschlagNichtUnterdeklariertBp 0 10_000 0 = false ∧
    aufschlagExaktBp 10_350 10_000 351 = false ∧
    berechneAufschlagBpAbgerundet 10_350 10_000 = some 350 ∧
    berechneAufschlagBpAbgerundet 9_900 10_000 = none ∧
    -- Gesamtpreisprüfung bei tatsächlich 0 bp: nur 0 bp zulässig, 1 / 100 / 9.999 bp abgelehnt!
    aufschlagGesamtKorrektBp 10_000 10_000 10_000 10_000 0 0 = true ∧
    aufschlagGesamtKorrektBp 10_000 10_000 10_000 10_000 0 1 = false ∧
    aufschlagGesamtKorrektBp 10_000 10_000 10_000 10_000 0 100 = false ∧
    aufschlagGesamtKorrektBp 10_000 10_000 10_000 10_000 0 9_999 = false ∧
    -- Ungültiger Angebotskurs 0 stets abgelehnt:
    aufschlagGesamtKorrektBp 0 10_000 10_000 10_000 0 0 = false ∧
    -- Wechselkursaufschlag (200 bp: 2.550 vs. 2.500) + Festgebühr (250 Cent = 1.000 bp) = 1.200 bp:
    aufschlagGesamtKorrektBp 2_550 2_500 10_000 10_000 250 200 = false ∧
    aufschlagGesamtKorrektBp 2_550 2_500 10_000 10_000 250 1_199 = false ∧
    aufschlagGesamtKorrektBp 2_550 2_500 10_000 10_000 250 1_200 = true ∧
    aufschlagGesamtKorrektBp 2_550 2_500 10_000 10_000 250 1_201 = false ∧
    -- Exakter 250-bp-Test (249 / 250 / 251 -> false / true / false):
    aufschlagGesamtKorrektBp 10_250 10_000 10_000 10_000 0 249 = false ∧
    aufschlagGesamtKorrektBp 10_250 10_000 10_000 10_000 0 250 = true ∧
    aufschlagGesamtKorrektBp 10_250 10_000 10_000 10_000 0 251 = false ∧
    -- Rundungsmittelpunkt 0,5 bp (= 0,005 %): kaufmännisch (half-up) eindeutig NUR 1 bp (0 -> false!),
    -- während `aufschlagGesamtExaktProzentBruch` den exakten Wert 0,005 % (= 5 / 1_000 %) verlustfrei akzeptiert:
    aufschlagGesamtKorrektBp 20_001 20_000 1 1 0 0 = false ∧
    aufschlagGesamtKorrektBp 20_001 20_000 1 1 0 1 = true ∧
    aufschlagGesamtKorrektBp 20_001 20_000 1 1 0 2 = false ∧
    aufschlagGesamtExaktProzentBruch 20_001 20_000 1 1 0 5 1_000 = true ∧
    aufschlagGesamtExaktProzentBruch 20_001 20_000 1 1 0 0 1 = false ∧
    aufschlagGesamtExaktProzentBruch 20_001 20_000 1 1 0 1 100 = false ∧
    -- Kreuzkurs ErwG 10 Satz 2: EZB 4,00 PLN/EUR (`40_000`), EZB 10,00 SEK/EUR (`100_000`) ->
    -- EZB-Kreuzkurs = 0,4000 PLN/SEK (`4/10`); Angebot 0,4120 PLN/SEK (`412/1000`) = exakt +3,00 % (300 bp):
    kreuzkursAufschlagNichtUnterdeklariertBp 412 1000 40_000 100_000 300 = true ∧
    kreuzkursAufschlagNichtUnterdeklariertBp 412 1000 40_000 100_000 299 = false ∧
    kreuzkursAufschlagKorrektBp 412 1000 40_000 100_000 300 = true ∧
    kreuzkursAufschlagKorrektBp 412 1000 40_000 100_000 299 = false ∧
    kreuzkursAufschlagKorrektBp 412 1000 40_000 100_000 301 = false ∧
    kreuzkursAufschlagKorrektBp 20_001 20_000 1 1 0 = false ∧
    kreuzkursAufschlagKorrektBp 20_001 20_000 1 1 1 = true := by
  decide

/-- Universeller Eindeutigkeitssatz für **Art. 4 Abs. 1** (`aufschlagGesamtKorrektBp`):
    Für gegebene exakte Aufschlagsdaten akzeptiert die kaufmännische Rundung (`half-up`)
    **höchstens einen** ganzzahligen Basispunkte-Wert — eine Doppelakzeptanz am
    Rundungsmittelpunkt (z. B. `0` und `1 bp` für `0,5 bp`) ist ausgeschlossen. -/
theorem art4_aufschlag_bp_eindeutig
    (angebotsKurs ezbKurs betrag skala : Nat) (festgebuehr : Cent) (bp1 bp2 : Basispunkte)
    (h1 : aufschlagGesamtKorrektBp angebotsKurs ezbKurs betrag skala festgebuehr bp1 = true)
    (h2 : aufschlagGesamtKorrektBp angebotsKurs ezbKurs betrag skala festgebuehr bp2 = true) :
    bp1 = bp2 := by
  by_cases hZero : (angebotsKurs == 0 || ezbKurs == 0 || betrag == 0 || skala == 0) = true
  · simp [aufschlagGesamtKorrektBp, hZero] at h1
  · by_cases hLt :
        gesamtpreisUmrechnungSkaliert angebotsKurs betrag skala festgebuehr < betrag * ezbKurs
    · simp [aufschlagGesamtKorrektBp, hZero, hLt] at h1
    · simp [aufschlagGesamtKorrektBp, hZero, hLt] at h1 h2
      exact h1.trans h2.symm

/-- Universeller Basispunkt-Grenzsatz ohne Floats: Bei positivem EZB-Kurs `ezb > 0` trennt ein
    einziger Basispunkt exakt zwischen zulässiger Offenlegung (`bp + 1`) und Unterdeklaration (`bp`). -/
theorem art4_basispunkt_allgemeine_unterdeklarationskante (ezb angebotsKurs bp : Nat)
    (hezb : ezb > 0) (hexakt : angebotsKurs * basispunkteFaktor = ezb * (basispunkteFaktor + bp + 1)) :
    aufschlagNichtUnterdeklariertBp angebotsKurs ezb (bp + 1) = true ∧
    aufschlagNichtUnterdeklariertBp angebotsKurs ezb bp = false := by
  have hpos : angebotsKurs > 0 := by
    have hmulPos : angebotsKurs * basispunkteFaktor > 0 := by
      rw [hexakt]
      exact Nat.mul_pos hezb (by simp [basispunkteFaktor])
    exact Nat.pos_of_mul_pos_right hmulPos
  constructor
  · simp [aufschlagNichtUnterdeklariertBp, hpos, hezb, hexakt, Nat.add_assoc]
  · simp [aufschlagNichtUnterdeklariertBp, hpos, hezb, hexakt]

/-- Universelle zweiseitige Genauigkeitskante für **Art. 4 Abs. 1** (`aufschlagGesamtKorrektBp`,
    inkl. Festgebühr, ohne Floats): Bei exaktem ganzzahligem Gesamtaufschlag `bp + 1` ist genau
    `bp + 1` zulässig, während sowohl `bp` (`1 bp` Unterdeklaration) als auch `bp + 2` (`1 bp`
    Überdeklaration) abgelehnt werden! -/
theorem art4_basispunkt_allgemeine_gesamtgenauigkeitskante
    (angebotsKurs ezbKurs betrag skala festgebuehr bp : Nat)
    (hangeb : angebotsKurs > 0) (hezb : ezbKurs > 0) (hbetrag : betrag > 0) (hskala : skala > 0)
    (hexakt : gesamtpreisUmrechnungSkaliert angebotsKurs betrag skala festgebuehr * basispunkteFaktor =
      (betrag * ezbKurs) * (basispunkteFaktor + bp + 1)) :
    aufschlagGesamtKorrektBp angebotsKurs ezbKurs betrag skala festgebuehr (bp + 1) = true ∧
    aufschlagGesamtKorrektBp angebotsKurs ezbKurs betrag skala festgebuehr bp = false ∧
    aufschlagGesamtKorrektBp angebotsKurs ezbKurs betrag skala festgebuehr (bp + 2) = false := by
  have hEzbPreisPos : betrag * ezbKurs > 0 := Nat.mul_pos hbetrag hezb
  have hGesamtGeEzb :
      gesamtpreisUmrechnungSkaliert angebotsKurs betrag skala festgebuehr ≥ betrag * ezbKurs := by
    have h1 : (betrag * ezbKurs) * basispunkteFaktor ≤
        (betrag * ezbKurs) * (basispunkteFaktor + bp + 1) :=
      Nat.mul_le_mul_left _ (by omega)
    rw [← hexakt] at h1
    exact Nat.le_of_mul_le_mul_right h1 (by simp [basispunkteFaktor])
  have hNotLt : ¬ (gesamtpreisUmrechnungSkaliert angebotsKurs betrag skala festgebuehr < betrag * ezbKurs) := by
    omega
  have hA : angebotsKurs ≠ 0 := by omega
  have hE : ezbKurs ≠ 0 := by omega
  have hB : betrag ≠ 0 := by omega
  have hS : skala ≠ 0 := by omega
  have hNum :
      (gesamtpreisUmrechnungSkaliert angebotsKurs betrag skala festgebuehr - betrag * ezbKurs) *
        basispunkteFaktor = (betrag * ezbKurs) * (bp + 1) := by
    rw [Nat.sub_mul, hexakt]
    have hDist : (betrag * ezbKurs) * (basispunkteFaktor + bp + 1) =
        (betrag * ezbKurs) * basispunkteFaktor + (betrag * ezbKurs) * (bp + 1) := by
      rw [← Nat.mul_add, Nat.add_assoc]
    rw [hDist]
    exact Nat.add_sub_cancel_left _ _
  have hRound :
      (2 * ((gesamtpreisUmrechnungSkaliert angebotsKurs betrag skala festgebuehr - betrag * ezbKurs) *
        basispunkteFaktor) + betrag * ezbKurs) / (2 * (betrag * ezbKurs)) = bp + 1 := by
    rw [hNum]
    have hRearrange :
        2 * ((betrag * ezbKurs) * (bp + 1)) + betrag * ezbKurs =
          betrag * ezbKurs + (2 * (betrag * ezbKurs)) * (bp + 1) := by
      rw [Nat.add_comm, ← Nat.mul_assoc]
    rw [hRearrange, Nat.add_mul_div_left _ _ (by omega : 0 < 2 * (betrag * ezbKurs))]
    have hZero : (betrag * ezbKurs) / (2 * (betrag * ezbKurs)) = 0 :=
      Nat.div_eq_of_lt (by omega)
    omega
  refine ⟨?_, ?_, ?_⟩
  · simp [aufschlagGesamtKorrektBp, hA, hE, hB, hS, hNotLt, hRound]
  · simp [aufschlagGesamtKorrektBp, hA, hE, hB, hS, hNotLt, hRound]
  · simp [aufschlagGesamtKorrektBp, hA, hE, hB, hS, hNotLt, hRound]

/-- Beweist für **Art. 4 Abs. 1–7**:
    1. Exakte Offenlegung des Gesamtaufschlags: Unterdeklaration (`349` statt `350 bp`),
       Überdeklaration (`351` statt `350 bp`; `100` oder `9.999 bp` bei tatsächlich `0 bp`),
       Angebotskurs `0`, verschwiegene Festgebühr (`250` Cent bei `0 bp` Kursaufschlag),
       fehlender DCC-Wahlhinweis sowie `1` Cent Infoentgelt begründen zwingend `.ja` Verstoß.
    2. **Art. 4 Abs. 2 gilt auch für ZDL in DCC-Rolle:** Ein ZDL (`psd2Art1Abs1Kategorie`), der
       am ATM/POS als `.dccParteiAtmOderPos` auftritt, verstößt bei fehlender elektronischer
       Plattform (`some false`) gegen Art. 4 Abs. 2 (`.ja`), während eine unabhängige Nicht-ZDL-
       DCC-Partei (`.keinZdl`) nicht an Abs. 2 gebunden ist (`.nein`).
    3. **Sprachfassungs-Divergenz in Art. 4 Abs. 5 UAbs. 2 (DE/EN vs. FR):** Bei einer zweiten
       Kartenzahlung in `PLN` im selben Monat liefert DE/EN (`deEnUngeachtetMonatlicheDeckelung`)
       `.nein`, FR (`frSansPrejudiceKumulativ`) hingegen `.ja`!
    4. **Verbraucher-Opt-out vs. Nicht-Verbraucher-Vereinbarung (Art. 4 Abs. 6 UAbs. 2–3):**
       - Verbraucher-Opt-out (UAbs. 2) schaltet die Mitteilungspflicht ab (`.nein`).
       - Vertragliche Abbedingung nach UAbs. 3 ist gegenüber `.verbraucher` unwirksam (`.ja`),
         gegenüber `.kleinstunternehmen` und `.sonstigerUnternehmer` jedoch wirksam (`.nein`).
       - Für **Abs. 1–4 und Abs. 7** ist eine Abbedingung selbst gegenüber sonstigen Unternehmen
         stets unzulässig (`.nein`)! -/
theorem art4_transparenz_lesarten_und_optout :
    let geltungPln : GeltungsAnfrageArt1 :=
      { datum := 20260101
      , zdlKategorie := .keinZdl
      , zdlZahlerStaat := .mitgliedstaat .DE
      , zdlEmpfaengerStaat := .mitgliedstaat .PL
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .sonstigeEuLandeswaehrung .PL "PLN"
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := true }
    let dccKonform : KartenTransparenzAnfrageArt4 :=
      { geltung := geltungPln
      , akteur := .dccParteiAtmOderPos
      , angebotsKurs := 10_350
      , ezbKurs := 10_000
      , offengelegterAufschlag := .gerundetBasispunkte 350
      , vorAusloesungOffengelegt := true
      , oeffentlichePlattformKonformAbs2 := none
      , dccBeideBetraegeVorAusloesungAbs3 := true
      , dccDeutlichAngezeigtAbs4 := some true
      , dccWahlhinweisVorAusloesungAbs4 := true
      , dccDauerhafterDatentraegerNachherAbs4 := true
      , entgeltFuerInformationCent := 0
      , neutralUndVerstaendlichAbs7 := some true }
    let dccNullBp : KartenTransparenzAnfrageArt4 :=
      { dccKonform with
        angebotsKurs := 10_000
        offengelegterAufschlag := .gerundetBasispunkte 0 }
    let dccMitFestgebuehr : KartenTransparenzAnfrageArt4 :=
      { dccKonform with
        angebotsKurs := 2_500
        ezbKurs := 2_500
        zahlungsbetragFremdEinheiten := 10_000
        kursBezugsEinheit := 10_000
        festgebuehrUmrechnungCent := 250
        offengelegterAufschlag := .gerundetBasispunkte 1_000 }
    let zdlAlsDccOhnePlattform : KartenTransparenzAnfrageArt4 :=
      { dccKonform with
        geltung := { geltungPln with zdlKategorie := .psd2Art1Abs1Kategorie }
        oeffentlichePlattformKonformAbs2 := some false }
    -- 1. DCC konform vs. Unterdeklaration (349), Überdeklaration (351 / 100 / 9.999 bei 0 bp),
    --    Angebotskurs 0, verschwiegene Festgebühr, fehlender Wahlhinweis, 1 Cent Infoentgelt:
    kartenTransparenzVerstossArt4Abs1Bis4Und7 dccKonform = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { dccKonform with offengelegterAufschlag := .gerundetBasispunkte 349 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { dccKonform with offengelegterAufschlag := .gerundetBasispunkte 351 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7 dccNullBp = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { dccNullBp with offengelegterAufschlag := .gerundetBasispunkte 100 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { dccNullBp with offengelegterAufschlag := .gerundetBasispunkte 9_999 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7 { dccNullBp with angebotsKurs := 0 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7 dccMitFestgebuehr = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { dccMitFestgebuehr with offengelegterAufschlag := .gerundetBasispunkte 0 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7 { dccKonform with dccWahlhinweisVorAusloesungAbs4 := false } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7 { dccKonform with entgeltFuerInformationCent := 1 } = .ja ∧
    -- 1b. ZDL in Rolle `.dccParteiAtmOderPos` unterliegt weiterhin Art. 4 Abs. 2 (Plattformpflicht!):
    kartenTransparenzVerstossArt4Abs1Bis4Und7 zdlAlsDccOhnePlattform = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { zdlAlsDccOhnePlattform with oeffentlichePlattformKonformAbs2 := some true } = .nein ∧
    -- 2. Sprachfassungs-Divergenz Art. 4 Abs. 5 UAbs. 2 (DE/EN vs. FR):
    let folgezahlungMonat : ElektronischeMitteilungAnfrageArt4Abs5_6 :=
      { datum := 20260101
      , zahlungsWaehrung := .sonstigeEuLandeswaehrung .PL "PLN"
      , abweichendVonKontowaehrung := true
      , nutzerStatus := .verbraucher
      , nutzerHatOptOutErklaert := false
      , nichtVerbraucherAbbedingungVereinbart := false
      , bereitsInDiesemMonatFuerSelbeWaehrungGesendet := true }
    elektronischeMitteilungPflichtArt4Abs5_6 .deEnUngeachtetMonatlicheDeckelung folgezahlungMonat = .nein ∧
    elektronischeMitteilungPflichtArt4Abs5_6 .frSansPrejudiceKumulativ folgezahlungMonat = .ja ∧
    -- 3. Erstzahlung im Monat: Verbraucher-Opt-out vs. B2B-Vereinbarung (inkl. Kleinstunternehmen!):
    let erstzahlung : ElektronischeMitteilungAnfrageArt4Abs5_6 :=
      { folgezahlungMonat with bereitsInDiesemMonatFuerSelbeWaehrungGesendet := false }
    elektronischeMitteilungPflichtArt4Abs5_6 .deEnUngeachtetMonatlicheDeckelung erstzahlung = .ja ∧
    elektronischeMitteilungPflichtArt4Abs5_6 .deEnUngeachtetMonatlicheDeckelung
      { erstzahlung with nutzerHatOptOutErklaert := true } = .nein ∧
    elektronischeMitteilungPflichtArt4Abs5_6 .deEnUngeachtetMonatlicheDeckelung
      { erstzahlung with nichtVerbraucherAbbedingungVereinbart := true } = .ja ∧
    elektronischeMitteilungPflichtArt4Abs5_6 .deEnUngeachtetMonatlicheDeckelung
      { erstzahlung with nutzerStatus := .kleinstunternehmen, nichtVerbraucherAbbedingungVereinbart := true } = .nein ∧
    -- 4. Unabdingbarkeit von Abs. 1–4 und Abs. 7 selbst für sonstige Unternehmen:
    abbedingungArt4Zulaessig .abs1_ezbAufschlagVorAusloesung .sonstigerUnternehmer = .nein ∧
    abbedingungArt4Zulaessig .abs4_dccAnzeigeWahlUndDatentraeger .sonstigerUnternehmer = .nein ∧
    abbedingungArt4Zulaessig .abs7_kostenlosNeutralVerstaendlich .sonstigerUnternehmer = .nein ∧
    abbedingungArt4Zulaessig .abs5_elektronischeMitteilung .verbraucher = .nein ∧
    abbedingungArt4Zulaessig .abs5_elektronischeMitteilung .kleinstunternehmen = .ja := by
  decide

/-- Beweist für **Art. 4 Abs. 1** (`kartenTransparenzVerstossArt4Abs1Bis4Und7`) am exakten
    Rundungsmittelpunkt `20_001 / 20_000` (`0,005 % = 0,5 bp`) bei sonst vollständig erfüllten
    Pflichten:
    * `.exakterProzentBruch 5 1_000` und `.exakterProzentBruch 1 200` akzeptieren den tatsächlichen
      Prozentwert `0,005 %` verlustfrei (`.nein`, kein Verstoß).
    * Abweichende bzw. ungültige Brüche (`.exakterProzentBruch 0 1`, `1 100`, `1 0`) begründen
      einen Verstoß (`.ja`).
    * Unter der expliziten Modellannahme `.gerundetBasispunkte` (kaufmännische Rundung `half-up`)
      liefern `0 / 1 / 2 bp` die Ergebnisse `.ja / .nein / .ja`.
    * Dasselbe gilt bei äquivalenter Festgebühr (`1` Cent auf Referenzpreis `20_000` = `0,005 %`). -/
theorem art4_kartenpruefung_exakter_prozentbruch_und_rundungsmittelpunkt :
    let geltungPln : GeltungsAnfrageArt1 :=
      { datum := 20260101
      , zdlKategorie := .keinZdl
      , zdlZahlerStaat := .mitgliedstaat .DE
      , zdlEmpfaengerStaat := .mitgliedstaat .PL
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .sonstigeEuLandeswaehrung .PL "PLN"
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := true }
    let basisHalberBp : KartenTransparenzAnfrageArt4 :=
      { geltung := geltungPln
      , akteur := .dccParteiAtmOderPos
      , angebotsKurs := 20_001
      , ezbKurs := 20_000
      , zahlungsbetragFremdEinheiten := 1
      , kursBezugsEinheit := 1
      , festgebuehrUmrechnungCent := 0
      , offengelegterAufschlag := .exakterProzentBruch 5 1_000
      , vorAusloesungOffengelegt := true
      , oeffentlichePlattformKonformAbs2 := none
      , dccBeideBetraegeVorAusloesungAbs3 := true
      , dccDeutlichAngezeigtAbs4 := some true
      , dccWahlhinweisVorAusloesungAbs4 := true
      , dccDauerhafterDatentraegerNachherAbs4 := true
      , entgeltFuerInformationCent := 0
      , neutralUndVerstaendlichAbs7 := some true }
    let basisFestgebuehrHalberBp : KartenTransparenzAnfrageArt4 :=
      { basisHalberBp with
        angebotsKurs := 20_000
        ezbKurs := 20_000
        festgebuehrUmrechnungCent := 1 }
    -- Exakte Prozentbrüche für 0,005 %:
    kartenTransparenzVerstossArt4Abs1Bis4Und7 basisHalberBp = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisHalberBp with offengelegterAufschlag := .exakterProzentBruch 1 200 } = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisHalberBp with offengelegterAufschlag := .exakterProzentBruch 0 1 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisHalberBp with offengelegterAufschlag := .exakterProzentBruch 1 100 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisHalberBp with offengelegterAufschlag := .exakterProzentBruch 1 0 } = .ja ∧
    -- Modellannahme kaufmännische Rundung (half-up) auf ganze Basispunkte:
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisHalberBp with offengelegterAufschlag := .gerundetBasispunkte 0 } = .ja ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisHalberBp with offengelegterAufschlag := .gerundetBasispunkte 1 } = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisHalberBp with offengelegterAufschlag := .gerundetBasispunkte 2 } = .ja ∧
    -- Äquivalente Festgebühr (1 auf Referenzpreis 20_000 = 0,005 %):
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisFestgebuehrHalberBp with offengelegterAufschlag := .exakterProzentBruch 1 200 } = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisFestgebuehrHalberBp with offengelegterAufschlag := .gerundetBasispunkte 1 } = .nein ∧
    kartenTransparenzVerstossArt4Abs1Bis4Und7
      { basisFestgebuehrHalberBp with offengelegterAufschlag := .gerundetBasispunkte 0 } = .ja := by
  decide

/-- Beweist zu **Art. 5, Art. 6, Art. 7 und Art. 14**:
    * Kanalgrenze des Art. 5 Abs. 1 (Website/App erfasst vs. Filiale/Papier ausgenommen vs.
      PISP-Lesartendivergenz),
    * beidseitige Cent-Grenze des Art. 6 Abs. 1 (`0` vs. `1` Cent),
    * Opt-in-Lesartendivergenz bei Art. 6 Abs. 2 (SEK),
    * Zahlungsbilanz-STP-Schranke nach Art. 7 Abs. 1–2,
    * beidseitige Stichtagsgrenzen des Art. 14 (`20220419` vs. `20220420`; `20191215`–`20211019`). -/
theorem art5_bis_art7_und_art14_grenzen :
    let geltungOnline : GeltungsAnfrageArt1 :=
      { datum := 20260101
      , zdlKategorie := .psd2Art1Abs1Kategorie
      , zdlZahlerStaat := .mitgliedstaat .DE
      , zdlEmpfaengerStaat := .mitgliedstaat .CZ
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .sonstigeEuLandeswaehrung .CZ "CZK"
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := true }
    let anfrageOhneInfo : UeberweisungsTransparenzAnfrageArt5 :=
      { geltung := geltungOnline
      , umrechnungDurchZahlerZdlAngeboten := true
      , kanal := .direktOnlineWebsiteZdl
      , geschaetzteUmrechnungsentgelteVorAusloesung := false
      , geschaetzterGesamtbetragKontowaehrungVorAusloesung := true
      , geschaetzterEmpfaengerbetragVorAusloesung := true
      , klarNeutralVerstaendlich := some true }
    -- Art. 5 Abs. 1 Kanalgrenzen:
    ueberweisungsTransparenzVerstossArt5 .wortlautNurDirektZdlWebsiteOderApp anfrageOhneInfo = .ja ∧
    ueberweisungsTransparenzVerstossArt5 .wortlautNurDirektZdlWebsiteOderApp
      { anfrageOhneInfo with kanal := .papierFilialeOderTelefon } = .nein ∧
    ueberweisungsTransparenzVerstossArt5 .wortlautNurDirektZdlWebsiteOderApp
      { anfrageOhneInfo with kanal := .ueberZahlungsausloesedienstleisterPisp } = .nein ∧
    ueberweisungsTransparenzVerstossArt5 .teleologischUeberZdlSchnittstelle
      { anfrageOhneInfo with kanal := .ueberZahlungsausloesedienstleisterPisp } = .ja ∧
    -- Art. 6 Abs. 1 Unentgeltlichkeit (`0` vs. `1` Cent) & Abs. 2 Lesarten bei Opt-in-Währungen (SEK & RON):
    ibanBicInfoEntgeltZulaessigArt6Abs1 0 = true ∧
    ibanBicInfoEntgeltZulaessigArt6Abs1 1 = false ∧
    zusatzentgeltOhneIbanBicZulaessigArt6Abs2 .wortlautNurArt3Abs1Euro
      (.optInEuLandeswaehrung .SE "SEK" true 14) true true (some true) = .nein ∧
    zusatzentgeltOhneIbanBicZulaessigArt6Abs2 .systematischAuchArt3Abs2OptIn
      (.optInEuLandeswaehrung .SE "SEK" true 14) true true (some true) = .ja ∧
    zusatzentgeltOhneIbanBicZulaessigArt6Abs2 .wortlautNurArt3Abs1Euro
      (.optInEuLandeswaehrung .RO "RON" true 14) true true (some true) = .nein ∧
    zusatzentgeltOhneIbanBicZulaessigArt6Abs2 .systematischAuchArt3Abs2OptIn
      (.optInEuLandeswaehrung .RO "RON" true 14) true true (some true) = .ja ∧
    -- Art. 7 Zahlungsbilanz:
    zahlungsbilanzErhebungZulaessigArt7 true true true true = false ∧
    zahlungsbilanzErhebungZulaessigArt7 false true true true = true ∧
    zahlungsbilanzErhebungZulaessigArt7 false true false true = false ∧
    -- Art. 14 Stichtage (beidseitige Kanten):
    kommissionsBerichtFristgerechtArt14Abs1 20220419 = true ∧
    kommissionsBerichtFristgerechtArt14Abs1 20220420 = false ∧
    berichtsZeitraumAusreichendArt14Abs2 20191215 20211019 = true ∧
    berichtsZeitraumAusreichendArt14Abs2 20191216 20211019 = false ∧
    berichtsZeitraumAusreichendArt14Abs2 20191215 20211018 = false := by
  decide

end EuLawLean.CBPR2
