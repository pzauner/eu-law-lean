import EuLawLean.SEPA.GeltungUndIbanDiskriminierung

/-!
# SEPA-Verordnung: Echtzeitüberweisungen in Euro, Entgeltgleichheit, Empfängerüberprüfung (VoP) und Sanktionsscreening (Art. 5a–5d VO (EU) Nr. 260/2012 i. d. F. VO (EU) 2024/886)

Fassung: Konsolidierte Fassung vom 8. 4. 2024 (`02012R0260-20240408`, Revision `002.004`,
einschließlich der durch VO (EU) 2024/886 eingefügten Art. 5a–5d sowie der Berichtigung
ABl. L 2025/90579 vom 7. 7. 2025 [`32024R0886R(03)`] zu Art. 5d Abs. 2 UAbs. 1); ergänzend
Änderungsverordnung ABl. L, 2024/886 vom 19. 3. 2024 (`32024R0886`) ausschließlich für
Erwägungsgründe (ErwG 7, 10, 17, 18, 20, 21, 22, 24, 25, 26, 28, 30).

Modelliert:
* **Art. 5a (Echtzeitüberweisungen in Euro):**
  - Pflicht aller ZDL, die Versendung und Empfang von Euro-Überweisungen anbieten, allen ihren
    Nutzern rund um die Uhr (24/7/365) Versendung und Entgegennahme von Echtzeitüberweisungen über
    sämtliche Zahlungsauslösekanäle anzubieten (Abs. 1, Abs. 4 Buchst. a).
  - Ausnahmen: Nicht-Euro-MS-Liquiditätsausnahme für Versendung von Landeswährungskonten außerhalb
    der Geschäftszeiten mit behördlicher Jahres-Erlaubnis und Obergrenze von **mindestens 25 000 EUR**
    (`2_500_000` Cent; zweiseitige Kante `2_499_999` vs. `2_500_000` Cent) (Abs. 2 UAbs. 1);
    EZB und nationale Zentralbanken außerhalb ihrer Behördeneigenschaft (Abs. 2 UAbs. 2).
  - Modifizierter Eingangszeitpunkt nach Abs. 3 (elektronisch sofort, terminvereinbart, nicht
    elektronisch ab Systemeingabe, Bündelauftrag ab Entbündelung, Fremdwährungskonto ab
    Währungsumrechnung).
  - **10-Sekunden-Ausführungsfrist** (Abs. 4 Buchst. c, e und Abs. 5): Gutschrift/Verfügbarmachung
    und Ausführungsbestätigung innerhalb von `≤ 10` Sekunden; bei Überschreitung (`> 10` Sekunden)
    bzw. fehlender Bestätigung unverzügliche Wiederherstellung des Zahlerkontos (Abs. 5).
  - Individueller Nutzer-Höchstbetrag pro Tag oder pro Vorgang mit Nichtausführungspflicht bei
    Überschreitung (Abs. 6) sowie Bündelungs-Gleichbehandlung ohne niedrigere Bündel-Obergrenzen
    (Abs. 7).
  - **Gestaffelte Stichtagsmatrix nach Art. 5a Abs. 8 i. V. m. Art. 16 Abs. 9:**
    - Kreditinstitute/sonstige ZDL Euro-MS: Entgegennahme `20250109`, Versendung `20251009`
    - Kreditinstitute/sonstige ZDL Nicht-Euro-MS: Entgegennahme `20270109`, Versendung `20270709`
    - Zahlungs- und E-Geld-Institute (PI/EMI) Euro-MS: Entgegennahme & Versendung `20270409`
    - Zahlungs- und E-Geld-Institute (PI/EMI) Nicht-Euro-MS: Entgegennahme `20270409`,
      Versendung `20270709`
    - Versendung von Landeswährungskonten in Nicht-Euro-MS außerhalb herkömmlicher Zeiten:
      befreit bis `20280609` (Abs. 8 UAbs. 3).
* **Art. 5b (Entgelte):**
  - Entgeltgleichheitsgebot: Entgelte für Euro-Echtzeitüberweisungen dürfen nicht höher sein als
    für andere Euro-Überweisungen der entsprechenden Art (Abs. 1; unbestimmter Vergleichsmaßstab
    „entsprechende Art“ als `Option Bool → .offen`; zweiseitige Cent-Grenze `≤` vs. `>`).
  - Strikte Unentgeltlichkeit der Empfängerüberprüfung (Art. 5c) für alle Zahlungsdienstnutzer
    (Abs. 2; Kante `0` vs. `1` Cent).
  - Stichtage: `20250109` (Euro-MS) vs. `20270109` (Nicht-Euro-MS) (Abs. 3).
* **Art. 5c (Überprüfung des Zahlungsempfängers / Verification of Payee — VoP):**
  - Gilt für **alle** Euro-Überweisungen (nicht nur Echtzeit!) unmittelbar vor Autorisierung,
    unabhängig vom Zahlungsauslösekanal (Abs. 1), mit Abgleich Match / Close Match (Bekanntgabe
    des hinterlegten Namens) / No Match (Warnhinweis nach Abs. 1 Buchst. a und Abs. 7) sowie
    Alternativ-Identifikatoren (EUID, LEI, Steuernummer) für juristische Personen (Abs. 1 Buchst. b).
  - Verbot, die Autorisierung durch den Zahler zu verhindern (Abs. 5).
  - Ausnahmen: papiergestützte Aufträge bei **Abwesenheit des Zahlers** im Eingangszeitpunkt
    (Abs. 4) sowie **Bündel-Opt-out für Nicht-Verbraucher** mit jederzeitiger Opt-in-Möglichkeit
    (Abs. 6 — unwirksam für Verbraucher und für Einzelaufträge von Nicht-Verbrauchern!).
  - **Haftung, Erstattungspflicht und Regress (Abs. 8):** Haftungsausschluss nach Art. 88 PSD2 bei
    ordnungsgemäßer Einhaltung des Art. 5c; unverzügliche Erstattungspflicht des Zahler-ZDL bei
    kausalem Verstoß gegen Abs. 1 (Zahler-ZDL) oder Abs. 2 (ZAD) samt Regress gegen Empfänger-ZDL
    bzw. ZAD (UAbs. 3).
  - Stichtage: `20251009` (Euro-MS — **ohne** PI/EMI-Aufschub auf `20270409`!) vs. `20270709`
    (Nicht-Euro-MS) (Abs. 9).
* **Art. 5d (Überprüfung auf gezielte finanzielle restriktive Maßnahmen):**
  - Pflicht zum Bestandskunden-Screening unverzüglich nach Inkrafttreten neuer/geänderter
    gezielter finanzieller restriktiver Maßnahmen (Art. 215 AEUV) sowie **mindestens einmal pro
    Kalendertag** (Abs. 1; Kante `0` vs. `1`).
  - **Verbot transaktionsbasierter Sanktionsprüfungen während der Echtzeitüberweisung (Abs. 2
    UAbs. 1)** unter ausdrücklicher Modellierung von `LesartArt5dAbs2` (Berichtigung
    `32024R0886R(03)` vom 7. 7. 2025: Übergang vom unberichtigten DE-Wortlaut „müssen ... nicht ...
    überprüfen“ zum geltenden, mit EN „shall not verify“ / FR „ne vérifient pas“ deckungsgleichen
    Verbot „überprüft ... nicht“).
  - Unberührtheitsklausel des Abs. 2 UAbs. 2 für sonstige Art.-215-Maßnahmen, Nicht-Art.-215-
    Maßnahmen sowie Unionsrecht zur Verhinderung von Geldwäsche und Terrorismusfinanzierung.
  - Einheitlicher Stichtag `20250109` für alle Echtzeitüberweisungen anbietenden ZDL (Abs. 3).

Lesarten:
* `LesartArt5dAbs2`: Kontrastiert die geltende berichtigte Fassung (`verbotGemaessBerichtigung2025`,
  `02012R0260-20240408` inkl. ABl. L 2025/90579 vom 7. 7. 2025, EN/FR) mit der vom 9. 1. 2025 bis
  6. 7. 2025 veröffentlichten unberichtigten deutschen Amtsblattfassung (`historischUnberichtigtDe2024`,
  „müssen ... nicht ... überprüfen“).

Nicht modelliert:
* Konkrete Namensabgleich-Algorithmen (String-Distanz / Transliterationsregeln für „nahezu
  überein“ nach Art. 5c Abs. 1 Buchst. a und ErwG 21; Ergebnis als expliziter Eingabetyp
  `VopAbgleichErgebnis`).
* Weitere Schadensersatzansprüche des Zahlers nach nationalem Vertragsrecht gemäß Art. 5c Abs. 8
  UAbs. 4.
* Detailregeln der VO (EU) 2021/1230 zur Entgeltgleichheit grenzüberschreitender Euro-Zahlungen
  in Nicht-Euro-Mitgliedstaaten (ErwG 30).
-/

namespace EuLawLean.SEPA

open EuLawLean

/-! ## Wörtliche Zitate (`02012R0260-20240408` für Art. 5a–5d; `32024R0886` nur für ErwG) -/

def erwg10_2024 : Zitat := zitat "32024R0886" "ErwG 10"
  "Zahlungsdienstleister mit Sitz in einem Mitgliedstaat, dessen Währung nicht der Euro ist, \
  könnten außerhalb der Geschäftszeiten begrenzten Zugang zu Liquidität in Euro haben."

def erwg17_2024 : Zitat := zitat "32024R0886" "ErwG 17"
  "Bei der Ermittlung der entsprechenden Arten von Überweisungen sollte es möglich sein, Kriterien \
  wie den Zahlungsauslösekanal oder das Zahlungsinstrument, mit dem die Zahlung ausgelöst wird, \
  den Kundenstatus und zusätzliche Funktionen oder Dienste zu berücksichtigen."

def erwg21_2024 : Zitat := zitat "32024R0886" "ErwG 21"
  "In diesen Fällen sollte der Zahlungsdienstleister — um unnötige Reibungsverluste bei der \
  Abwicklung von Überweisungen in Euro zu vermeiden und dem Zahler die Entscheidung darüber zu \
  erleichtern, ob er eine beabsichtigte Transaktion fortsetzen will, — dem Zahler den Namen des \
  mit dem vom Zahler angegebenen Identifikator für das Zahlungskonto verbundenen \
  Zahlungsempfängers in einer Weise angeben, die die Einhaltung der Verordnung (EU) 2016/679 des \
  Europäischen Parlaments und des Rates (8) gewährleistet."

def erwg25_2024 : Zitat := zitat "32024R0886" "ErwG 25"
  "sollten die Zahlungsdienstleister daher in diesem konkreten Zusammenhang keine \
  transaktionsbasierte Überprüfung mehr vornehmen, sondern regelmäßig, zumindest täglich, prüfen, \
  ob es sich bei ihren Zahlungsdienstnutzern um gezielten finanziellen restriktiven Maßnahmen \
  unterliegende Personen oder Organisationen handelt."

def art5a_1 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 1"
  "Zahlungsdienstleister, die ihren Zahlungsdienstnutzern die Versendung und den Empfang von \
  Überweisungen anbieten, bieten allen ihren Zahlungsdienstnutzern auch die Versendung und den \
  Empfang von Echtzeitüberweisungen an. Die in Unterabsatz 1 genannten Zahlungsdienstleister \
  stellen sicher, dass alle für Überweisungen erreichbaren Zahlungskonten auch an jedem \
  Kalendertag rund um die Uhr für Echtzeitüberweisungen erreichbar sind,"

def art5a_2 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 2"
  "Diese Obergrenze wird von den zuständigen Behörden festgesetzt und darf 25 000 EUR nicht \
  unterschreiten. Auf Antrag des Zahlungsdienstleisters können die zuständigen Behörden eine \
  vorherige Erlaubnis für einen Zeitraum von einem Jahr erteilen."

def art5a_3 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 3"
  "Ungeachtet des Artikels 78 Absatz 1 Unterabsatz 2 der Richtlinie (EU) 2015/2366 gilt als \
  Zeitpunkt des Eingangs eines Zahlungsauftrags für eine Echtzeitüberweisung der Zeitpunkt, zu dem \
  er beim Zahlungsdienstleister des Zahlers eingegangen ist, und zwar unabhängig von der Uhrzeit \
  oder dem welchem Kalendertag."

def art5a_4_c : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 4 Buchst. c"
  "ungeachtet des Artikels 83 und des Artikels 87 Absatz 2 der Richtlinie (EU) 2015/2366 macht der \
  Zahlungsdienstleister des Zahlungsempfängers innerhalb von zehn Sekunden nach Eingang des \
  Zahlungsauftrags für eine Echtzeitüberweisung von dem Zahlungsdienstleister des Zahlers den \
  Betrag des Zahlungsvorgangs auf dem Zahlungskonto des Zahlungsempfängers in der Währung \
  verfügbar, auf die das Konto des Zahlungsempfängers lautet, und bestätigt dem \
  Zahlungsdienstleister des Zahlers die Ausführung des Zahlungsvorgangs;"

def art5a_4_e : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 4 Buchst. e"
  "unmittelbar nach Erhalt der unter Buchstabe c genannten Ausführungsbestätigung oder, falls beim \
  Zahlungsdienstleister des Zahlers innerhalb von zehn Sekunden nach Eingang des Zahlungsauftrags \
  für eine Echtzeitüberweisung keine solche Ausführungsbestätigung vorliegt, teilt der \
  Zahlungsdienstleister des Zahlers dem Zahler sowie gegebenenfalls dem Zahlungsauslösedienstleister \
  unentgeltlich mit, ob der Betrag des Zahlungsvorgangs auf dem Zahlungskonto des \
  Zahlungsempfängers verfügbar gemacht wurde."

def art5a_5 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 5"
  "Hat der Zahlungsdienstleister des Zahlers keine Bestätigung des Zahlungsdienstleisters des \
  Zahlungsempfängers erhalten, dass die Gelder auf dem Zahlungskonto des Zahlungsempfängers \
  innerhalb von zehn Sekunden nach Eingang des Zahlungsauftrags verfügbar gemacht wurden, so bringt \
  der Zahlungsdienstleister des Zahlers ungeachtet des Artikels 89 der Richtlinie (EU) 2015/2366 \
  das Zahlungskonto des Zahlers unverzüglich wieder auf den Stand, auf dem es sich ohne den \
  Zahlungsvorgang befunden hätte."

def art5a_6 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 6"
  "Übersteigt der von einem Zahlungsdienstnutzer erteilte Zahlungsauftrag für eine \
  Echtzeitüberweisung den Höchstbetrag oder führt zu einer Überschreitung des Höchstbetrags, so \
  führt der Zahlungsdienstleister des Zahlers den Zahlungsauftrag für die Echtzeitüberweisung \
  nicht aus, teilt dies dem Zahlungsdienstnutzer mit und unterrichtet den Zahlungsdienstnutzer \
  darüber, wie der Höchstbetrag geändert werden kann."

def art5a_7 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 7"
  "Für die Anzahl der Zahlungsaufträge, die in einem Bündel von Echtzeitüberweisungen eingereicht \
  werden können, dürfen Zahlungsdienstleister keine Obergrenzen vorschreiben, die unter den \
  Obergrenzen liegen, die sie für Bündel von anderen Überweisungen vorschreiben."

def art5a_8_uabs1_2 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 8 UAbs. 1–2"
  "Sind die in Absatz 1 genannten Zahlungsdienstleister in einem Mitgliedstaat ansässig, dessen \
  Währung der Euro ist, bieten sie ihren Zahlungsdienstnutzern bis zum 9. Januar 2025 entsprechend \
  diesem Artikel die Entgegennahme von Echtzeitüberweisungen in Euro und bis zum 9. Oktober 2025 \
  entsprechend diesem Artikel die Versendung von Echtzeitüberweisungen in Euro an. Sind die in \
  Absatz 1 genannten Zahlungsdienstleister in einem Mitgliedstaat ansässig, dessen Währung nicht \
  der Euro ist, bieten sie ihren Zahlungsdienstnutzern bis zum 9. Januar 2027 entsprechend diesem \
  Artikel die Entgegennahme von Echtzeitüberweisungen in Euro und bis zum 9. Juli 2027 \
  entsprechend diesem Artikel die Versendung von Echtzeitüberweisungen in Euro an."

def art5a_8_uabs3 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 8 UAbs. 3"
  "Abweichend von Unterabsatz 2 dieses Absatzes sind Zahlungsdienstleister nach Absatz 1 dieses \
  Artikels, die in einem Mitgliedstaat ansässig sind, dessen Währung nicht der Euro ist, bis \
  9. Juni 2028 nicht verpflichtet, ihren Zahlungsdienstnutzern die Versendung von \
  Echtzeitüberweisungen in Euro von auf die Landeswährung dieses Mitgliedstaats lautenden \
  Zahlungskonten zu den Zeiten anzubieten, zu denen diese Zahlungsdienstleister in Bezug auf solche \
  Zahlungskonten herkömmliche Überweisungen in Euro weder versenden noch entgegennehmen."

def art5a_8_uabs4_5 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 8 UAbs. 4–5"
  "Ungeachtet des Unterabsatzes 1 dieses Absatzes bieten Zahlungsdienstleister, bei denen es sich \
  um E-Geld-Institute im Sinne von Artikel 2 Nummer 1 der Richtlinie 2009/110/EG oder \
  Zahlungsinstitute im Sinne von Artikel 4 Nummer 4 der Richtlinie (EU) 2015/2366 handelt und die \
  in einem Mitgliedstaat ansässig sind, dessen Währung der Euro ist, ihren Zahlungsdienstnutzern \
  ab dem 9. April 2027 entsprechend diesem Artikel die Versendung und Entgegennahme von \
  Echtzeitüberweisungen in Euro an."

def art5a_8_uabs5 : Zitat := zitat "02012R0260-20240408" "Art. 5a Abs. 8 UAbs. 5"
  "Ungeachtet des Unterabsatzes 2 dieses Absatzes bieten Zahlungsdienstleister, bei denen es sich \
  um E-Geld-Institute im Sinne von Artikel 2 Nummer 1 der Richtlinie 2009/110/EG oder \
  Zahlungsinstitute im Sinne von Artikel 4 Nummer 4 der Richtlinie (EU) 2015/2366 handelt und die \
  in einem Mitgliedstaat ansässig sind, dessen Währung nicht der Euro ist, ihren \
  Zahlungsdienstnutzern ab dem 9. April 2027 entsprechend diesem Artikel die Entgegennahme von \
  Echtzeitüberweisungen in Euro und ab dem 9. Juli 2027 entsprechend diesem Artikel die Versendung \
  von Echtzeitüberweisungen in Euro an."

def art5b_1_2 : Zitat := zitat "02012R0260-20240408" "Art. 5b Abs. 1–2"
  "Die Entgelte, die ein Zahlungsdienstleister von Zahlern und Zahlungsempfängern für die \
  Versendung und Entgegennahme von Euro-Echtzeitüberweisungen erhebt, dürfen nicht höher sein als \
  die Entgelte, die dieser Zahlungsdienstleister für die Versendung und Entgegennahme anderer \
  Überweisungen der entsprechenden Art erhebt. (2) Die in Artikel 5c genannten Dienstleistungen \
  werden für alle Zahlungsdienstnutzer unentgeltlich erbracht."

def art5b_3 : Zitat := zitat "02012R0260-20240408" "Art. 5b Abs. 3"
  "Sind Zahlungsdienstleister in einem Mitgliedstaat ansässig, dessen Währung der Euro ist, kommen \
  sie diesem Artikel bis zum 9. Januar 2025 nach. Sind Zahlungsdienstleister in einem \
  Mitgliedstaat ansässig, dessen Währung nicht der Euro ist, kommen sie diesem Artikel bis zum \
  9. Januar 2027 nach."

def art5c_1_a : Zitat := zitat "02012R0260-20240408" "Art. 5c Abs. 1 Buchst. a"
  "Bei fehlender Übereinstimmung unterrichtet der Zahlungsdienstleister des Zahlers auf der \
  Grundlage der vom Zahlungsdienstleister des Zahlungsempfängers übermittelten Informationen den \
  Zahler hierüber und teilt dem Zahler mit, dass die Autorisierung der Überweisung dazu führen \
  könnte, dass die Gelder auf ein Zahlungskonto überwiesen werden, dessen Inhaber nicht der vom \
  Zahler angegebene Zahlungsempfänger ist. Stimmen der vom Zahler angegebene Name des \
  Zahlungsempfängers und der unter Nummer 1 Buchstabe a des Anhangs genannte Identifikator des \
  Zahlungskontos nahezu überein, so gibt der Zahlungsdienstleister des Zahlers dem Zahler den \
  Namen des Zahlungsempfängers an, der mit dem vom Zahler angegebenen Identifikator des \
  Zahlungskontos gemäß Nummer 1 Buchstabe a des Anhangs verbunden ist;"

def art5c_4_5 : Zitat := zitat "02012R0260-20240408" "Art. 5c Abs. 4–5"
  "Im Falle papiergestützter Zahlungsaufträge führt der Zahlungsdienstleister des Zahlers zum \
  Zeitpunkt des Eingangs des Zahlungsauftrags die Empfängerüberprüfung durch, es sei denn, der \
  Zahler ist zum Zeitpunkt des Eingangs nicht anwesend. (5) Die Zahlungsdienstleister stellen \
  sicher, dass die Erbringung der Empfängerüberprüfung und der unter Absatz 2 beschriebenen \
  Dienstleistung den Zahler nicht daran hindern, die betreffende Überweisung zu autorisieren."

def art5c_6 : Zitat := zitat "02012R0260-20240408" "Art. 5c Abs. 6"
  "Die Zahlungsdienstleister ermöglichen Zahlungsdienstnutzern, bei denen es sich nicht um \
  Verbraucher handelt, auf die Empfängerüberprüfung zu verzichten, wenn sie mehrere \
  Zahlungsaufträge als Bündel einreichen. Die Zahlungsdienstleister stellen sicher, dass \
  Zahlungsdienstnutzer, die auf die Empfängerüberprüfung bis auf weiteres verzichtet haben, \
  jederzeit das Recht haben, diese Dienstleistung wieder in Anspruch zu nehmen."

def art5c_8 : Zitat := zitat "02012R0260-20240408" "Art. 5c Abs. 8"
  "Zahlungsdienstleister haften nicht für die Ausführung von Überweisungen an unbeabsichtigte \
  Zahlungsempfänger auf der Grundlage eines fehlerhaften Kundenidentifikators im Sinne des \
  Artikels 88 der Richtlinie (EU) 2015/2366, sofern sie die Anforderungen des vorliegenden \
  Artikels erfüllt haben. Kommt der Zahlungsdienstleister des Zahlers Absatz 1 dieses Artikels \
  nicht nach oder kommt der Zahlungsauslösedienstleister Absatz 2 dieses Artikels nicht nach und \
  führt dieser Verstoß dazu, dass ein Zahlungsvorgang fehlerhaft ausgeführt wird, so erstattet \
  der Zahlungsdienstleister des Zahlers dem Zahler unverzüglich den überwiesenen Betrag zurück \
  und bringt das belastete Zahlungskonto gegebenenfalls wieder auf den Stand, auf dem es sich \
  ohne den ausgeführten Zahlungsvorgang befunden hätte."

def art5c_9 : Zitat := zitat "02012R0260-20240408" "Art. 5c Abs. 9"
  "Sind Zahlungsdienstleister in einem Mitgliedstaat ansässig, dessen Währung der Euro ist, so \
  kommen sie diesem Artikel bis zum 9. Oktober 2025 nach. Sind Zahlungsdienstleister in einem \
  Mitgliedstaat ansässig, dessen Währung nicht der Euro ist, so kommen sie diesem Artikel bis zum \
  9. Juli 2027 nach."

def art5d_1 : Zitat := zitat "02012R0260-20240408" "Art. 5d Abs. 1"
  "Zahlungsdienstleister, die Echtzeitüberweisungen anbieten, überprüfen, ob einer ihrer \
  Zahlungsdienstnutzer eine Person oder Einrichtung ist, die gezielten finanziellen restriktiven \
  Maßnahmen unterliegt. Diese Überprüfungen führen die Zahlungsdienstleister unverzüglich nach \
  Inkrafttreten einer neuen oder geänderten gezielten finanziellen restriktiven Maßnahme durch, \
  sowie mindestens einmal pro Kalendertag."

def art5d_2_berichtigt : Zitat := zitat "02012R0260-20240408" "Art. 5d Abs. 2"
  "Während der Ausführung einer Echtzeitüberweisung überprüft der beteiligte Zahlungsdienstleister \
  des Zahlers und der beteiligte Zahlungsdienstleister des Zahlungsempfängers zusätzlich zu den \
  in Absatz 1 dieses Artikels genannten Überprüfungen nicht, ob es sich bei dem Zahler oder dem \
  Zahlungsempfänger, deren Zahlungskonten für die Ausführung dieser Echtzeitüberweisung verwendet \
  werden, um Personen oder Einrichtungen handelt, die gezielten finanziellen restriktiven \
  Maßnahmen unterliegen."

def art5d_2_uabs2 : Zitat := zitat "02012R0260-20240408" "Art. 5d Abs. 2 UAbs. 2"
  "Unterabsatz 1 gilt unbeschadet der Maßnahmen, die Zahlungsdienstleister ergreifen, um nach \
  Artikel 215 AEUV erlassenen restriktiven Maßnahmen, bei denen es sich nicht um gezielte \
  finanzielle restriktive Maßnahmen handelt, restriktiven Maßnahmen, die nicht im Einklang mit \
  Artikel 215 AEUV erlassen wurden, oder dem Unionsrecht im Bereich der Verhinderung von \
  Geldwäsche und Terrorismusfinanzierung nachzukommen."

def art5d_3 : Zitat := zitat "02012R0260-20240408" "Art. 5d Abs. 3"
  "Die Zahlungsdienstleister kommen diesem Artikel bis zum 9. Januar 2025 nach."

/-! ## Art. 5a: Echtzeitüberweisungen in Euro — Stichtage, 10-Sekunden-Frist und Ausnahmen -/

/-- Kategorie des Zahlungsdienstleisters für die Übergangsstaffelung in Art. 5a Abs. 8. -/
inductive ZdlKategorieArt5a where
  /-- Kreditinstitut oder sonstiger ZDL (kein Zahlungs- oder E-Geld-Institut). -/
  | kreditinstitutOderSonstigerZdl
  /-- Zahlungsinstitut (Art. 4 Nr. 4 RL (EU) 2015/2366) oder E-Geld-Institut
      (Art. 2 Nr. 1 RL 2009/110/EG) — Sonderfristen nach Art. 5a Abs. 8 UAbs. 4–5. -/
  | zahlungsOderEGeldInstitut
deriving DecidableEq, Repr

/-- Richtung einer Echtzeitüberweisung für die zweistufige Einführung in Art. 5a Abs. 8. -/
inductive EchtzeitRichtung where
  | entgegennahme
  | versendung
deriving DecidableEq, Repr

/-- Stichtage der VO (EU) 2024/886 in Art. 5a Abs. 8, Art. 5b Abs. 3, Art. 5c Abs. 9 und Art. 5d Abs. 3. -/
def stichtagArt5aEuroEntgegennahme : DatumZahl := 20250109
def stichtagArt5aEuroVersendung : DatumZahl := 20251009
def stichtagArt5aNichtEuroEntgegennahme : DatumZahl := 20270109
def stichtagArt5aPiEmiApril2027 : DatumZahl := 20270409
def stichtagArt5aNichtEuroVersendung : DatumZahl := 20270709
def stichtagArt5aNichtEuroLandeswaehrungAusnahmeEnde : DatumZahl := 20280609

def stichtagArt5bEuro : DatumZahl := 20250109
def stichtagArt5bNichtEuro : DatumZahl := 20270109
def stichtagArt5cEuro : DatumZahl := 20251009
def stichtagArt5cNichtEuro : DatumZahl := 20270709
def stichtagArt5dEinheitlich : DatumZahl := 20250109

/-- Maßgeblicher Pflichtstichtag nach Art. 5a Abs. 8 (einschließlich der Euro-Beitrittsregel
    des Art. 16 Abs. 9 für Mitgliedstaaten, die den Euro vor dem 9. April 2027 einführen). -/
def stichtagPflichtArt5a (gebiet : WaehrungsgebietStatus) (zdl : ZdlKategorieArt5a)
    (richtung : EchtzeitRichtung) : DatumZahl :=
  let euroTermin :=
    match zdl, richtung with
    | .kreditinstitutOderSonstigerZdl, .entgegennahme => stichtagArt5aEuroEntgegennahme
    | .kreditinstitutOderSonstigerZdl, .versendung => stichtagArt5aEuroVersendung
    | .zahlungsOderEGeldInstitut, .entgegennahme => stichtagArt5aPiEmiApril2027
    | .zahlungsOderEGeldInstitut, .versendung => stichtagArt5aPiEmiApril2027
  let nichtEuroTermin :=
    match zdl, richtung with
    | .kreditinstitutOderSonstigerZdl, .entgegennahme => stichtagArt5aNichtEuroEntgegennahme
    | .kreditinstitutOderSonstigerZdl, .versendung => stichtagArt5aNichtEuroVersendung
    | .zahlungsOderEGeldInstitut, .entgegennahme => stichtagArt5aPiEmiApril2027
    | .zahlungsOderEGeldInstitut, .versendung => stichtagArt5aNichtEuroVersendung
  match gebiet with
  | .euroMitgliedstaat => euroTermin
  | .nichtEuroMitgliedstaat => nichtEuroTermin
  | .euroBeitrittVor20270409 beitritt einJahr =>
    stichtagNachArt16Abs9 beitritt einJahr euroTermin nichtEuroTermin

/-- Greift die gesetzliche Pflicht zur Entgegennahme bzw. Versendung von Echtzeitüberweisungen
    nach Art. 5a Abs. 8 am gegebenen Datum (`datum ≥ stichtag`)? -/
def pflichtArt5aZeitlichAktiv (gebiet : WaehrungsgebietStatus) (zdl : ZdlKategorieArt5a)
    (richtung : EchtzeitRichtung) (datum : DatumZahl) : Bool :=
  datum ≥ stichtagPflichtArt5a gebiet zdl richtung

theorem stichtagsmatrix_art5a_abs8_vollstaendig :
    stichtagPflichtArt5a .euroMitgliedstaat .kreditinstitutOderSonstigerZdl .entgegennahme = 20250109 ∧
    stichtagPflichtArt5a .euroMitgliedstaat .kreditinstitutOderSonstigerZdl .versendung = 20251009 ∧
    stichtagPflichtArt5a .nichtEuroMitgliedstaat .kreditinstitutOderSonstigerZdl .entgegennahme = 20270109 ∧
    stichtagPflichtArt5a .nichtEuroMitgliedstaat .kreditinstitutOderSonstigerZdl .versendung = 20270709 ∧
    stichtagPflichtArt5a .euroMitgliedstaat .zahlungsOderEGeldInstitut .entgegennahme = 20270409 ∧
    stichtagPflichtArt5a .euroMitgliedstaat .zahlungsOderEGeldInstitut .versendung = 20270409 ∧
    stichtagPflichtArt5a .nichtEuroMitgliedstaat .zahlungsOderEGeldInstitut .entgegennahme = 20270409 ∧
    stichtagPflichtArt5a .nichtEuroMitgliedstaat .zahlungsOderEGeldInstitut .versendung = 20270709 := by
  decide

/-- Beidseitige Stichtagsgrenzen für alle fünf Haupttermine des Art. 5a Abs. 8. -/
theorem stichtage_art5a_beidseitige_grenzen :
    (pflichtArt5aZeitlichAktiv .euroMitgliedstaat .kreditinstitutOderSonstigerZdl .entgegennahme 20250108 = false ∧
     pflichtArt5aZeitlichAktiv .euroMitgliedstaat .kreditinstitutOderSonstigerZdl .entgegennahme 20250109 = true) ∧
    (pflichtArt5aZeitlichAktiv .euroMitgliedstaat .kreditinstitutOderSonstigerZdl .versendung 20251008 = false ∧
     pflichtArt5aZeitlichAktiv .euroMitgliedstaat .kreditinstitutOderSonstigerZdl .versendung 20251009 = true) ∧
    (pflichtArt5aZeitlichAktiv .nichtEuroMitgliedstaat .kreditinstitutOderSonstigerZdl .entgegennahme 20270108 = false ∧
     pflichtArt5aZeitlichAktiv .nichtEuroMitgliedstaat .kreditinstitutOderSonstigerZdl .entgegennahme 20270109 = true) ∧
    (pflichtArt5aZeitlichAktiv .euroMitgliedstaat .zahlungsOderEGeldInstitut .versendung 20270408 = false ∧
     pflichtArt5aZeitlichAktiv .euroMitgliedstaat .zahlungsOderEGeldInstitut .versendung 20270409 = true) ∧
    (pflichtArt5aZeitlichAktiv .nichtEuroMitgliedstaat .kreditinstitutOderSonstigerZdl .versendung 20270708 = false ∧
     pflichtArt5aZeitlichAktiv .nichtEuroMitgliedstaat .kreditinstitutOderSonstigerZdl .versendung 20270709 = true) := by
  decide

/-- Zeitliche Asymmetrie zwischen Art. 5c Abs. 9 (VoP) und Art. 5a Abs. 8 UAbs. 4 (Echtzeit):
    Zahlungs- und E-Geld-Institute in Euro-Mitgliedstaaten müssen bereits ab dem **9. Oktober 2025**
    die Empfängerüberprüfung (Art. 5c) für herkömmliche Euro-Überweisungen bereitstellen, obwohl
    ihre Pflicht zur Versendung und Entgegennahme von Echtzeitüberweisungen nach Art. 5a Abs. 8
    UAbs. 4 erst 18 Monate später am **9. April 2027** beginnt. -/
theorem asymmetrie_pi_emi_vop_vor_echtzeit :
    stichtagArt5cEuro <
      stichtagPflichtArt5a .euroMitgliedstaat .zahlungsOderEGeldInstitut .entgegennahme ∧
    stichtagArt5cEuro <
      stichtagPflichtArt5a .euroMitgliedstaat .zahlungsOderEGeldInstitut .versendung := by
  decide

/-- Mindestobergrenze für die behördliche Liquiditätsausnahme in Nicht-Euro-Mitgliedstaaten
    nach Art. 5a Abs. 2 UAbs. 1: **25 000 EUR** = `2_500_000` Cent. -/
def mindestObergrenzeNichtEuroArt5aAbs2Cent : Nat := 2500000

/-- Prüft, ob eine von der zuständigen Behörde nach Art. 5a Abs. 2 UAbs. 1 festgesetzte
    Transaktionsobergrenze das unionsrechtliche Minimum von 25 000 EUR wahrt. -/
def obergrenzeArt5aAbs2Zulaessig (obergrenzeCent : Nat) : Bool :=
  obergrenzeCent ≥ mindestObergrenzeNichtEuroArt5aAbs2Cent

theorem obergrenzeArt5aAbs2_iff (c : Nat) :
    obergrenzeArt5aAbs2Zulaessig c = true ↔ 2500000 ≤ c := by
  simp [obergrenzeArt5aAbs2Zulaessig, mindestObergrenzeNichtEuroArt5aAbs2Cent]

theorem obergrenzeArt5aAbs2_kante :
    obergrenzeArt5aAbs2Zulaessig 2499999 = false ∧
    obergrenzeArt5aAbs2Zulaessig 2500000 = true := by
  decide

/-- Vollständige Anfrage zur Angebotspflicht für Echtzeitüberweisungen nach Art. 5a Abs. 1, 2 und 8. -/
structure EchtzeitAngebotAnfrageArt5a where
  gebiet : WaehrungsgebietStatus
  zdlKategorie : ZdlKategorieArt5a
  richtung : EchtzeitRichtung
  datum : DatumZahl
  /-- Art. 5a Abs. 1 UAbs. 1: Bietet der ZDL seinen Nutzern sowohl Versendung als auch Empfang
      herkömmlicher Euro-Überweisungen an? -/
  bietetVersendungUndEmpfangUeberweisungen : Bool
  /-- Handelt es sich um die EZB oder eine nationale Zentralbank außerhalb ihrer Eigenschaft als
      Währungs- oder öffentliche Behörde, und geht es um Zeiten außerhalb herkömmlicher
      Überweisungszeiten (Art. 5a Abs. 2 UAbs. 2)? -/
  zentralbankAusserhalbHerkommlicherZeiten : Bool := false
  /-- Betrifft die Anfrage die Versendung von einem auf die Landeswährung eines Nicht-Euro-MS
      lautenden Konto außerhalb der Zeiten herkömmlicher Euro-Überweisungen? -/
  nichtEuroLandeswaehrungAusserhalbZeiten : Bool := false
  /-- Liegt ab dem 9. 6. 2028 eine gültige behördliche Erlaubnis nach Art. 5a Abs. 2 UAbs. 1
      mit Obergrenze `≥ 25 000 EUR` vor, und überschreitet der Vorgang diese Obergrenze? -/
  behoerdlicheLiquiditaetserlaubnisUndUeberGrenze : Option Bool := some false
deriving DecidableEq, Repr

/-- Art. 5a Abs. 1, 2 und 8: Besteht für den Zahlungsdienstleister eine Pflicht, die angefragte
    Echtzeitüberweisung (Entgegennahme oder Versendung) anzubieten? -/
def echtzeitAngebotPflichtArt5a (a : EchtzeitAngebotAnfrageArt5a) : Ergebnis :=
  if !a.bietetVersendungUndEmpfangUeberweisungen then
    .nein
  else if !pflichtArt5aZeitlichAktiv a.gebiet a.zdlKategorie a.richtung a.datum then
    .nein
  else if a.richtung == .versendung && a.zentralbankAusserhalbHerkommlicherZeiten then
    .nein
  else if a.richtung == .versendung && a.gebiet == .nichtEuroMitgliedstaat &&
          a.nichtEuroLandeswaehrungAusserhalbZeiten then
    if a.datum < stichtagArt5aNichtEuroLandeswaehrungAusnahmeEnde then
      -- Art. 5a Abs. 8 UAbs. 3: Übergangsausnahme bis 9. Juni 2028
      .nein
    else
      -- Ab 9. Juni 2028 nur bei gültiger behördlicher Erlaubnis nach Art. 5a Abs. 2 UAbs. 1 befreit
      ergebnisNicht (optionBoolZuErgebnis a.behoerdlicheLiquiditaetserlaubnisUndUeberGrenze)
  else
    .ja

theorem nichtEuro_landeswaehrung_ausnahme_20280609_kante :
    echtzeitAngebotPflichtArt5a
      { gebiet := .nichtEuroMitgliedstaat
      , zdlKategorie := .kreditinstitutOderSonstigerZdl
      , richtung := .versendung
      , datum := 20280608
      , bietetVersendungUndEmpfangUeberweisungen := true
      , nichtEuroLandeswaehrungAusserhalbZeiten := true
      , behoerdlicheLiquiditaetserlaubnisUndUeberGrenze := some false } = .nein ∧
    echtzeitAngebotPflichtArt5a
      { gebiet := .nichtEuroMitgliedstaat
      , zdlKategorie := .kreditinstitutOderSonstigerZdl
      , richtung := .versendung
      , datum := 20280609
      , bietetVersendungUndEmpfangUeberweisungen := true
      , nichtEuroLandeswaehrungAusserhalbZeiten := true
      , behoerdlicheLiquiditaetserlaubnisUndUeberGrenze := some false } = .ja := by
  decide

/-! ### Eingangszeitpunkt (Art. 5a Abs. 3) und 10-Sekunden-Ausführungsfrist (Art. 5a Abs. 4–5) -/

/-- Fallgruppen zur Bestimmung des rechtlichen Eingangszeitpunkts nach Art. 5a Abs. 3
    (maßgeblich als Startpunkt der 10-Sekunden-Ausführungsfrist!). -/
inductive EingangszeitpunktTypArt5aAbs3 where
  /-- Standardfall (Abs. 3 UAbs. 1): tatsächlicher Eingang beim Zahler-ZDL (24/7/365). -/
  | sofortigerElektronischerEingang
  /-- Terminvereinbarung (Abs. 3 UAbs. 2): vereinbarter Ausführungszeitpunkt bzw. Bereitstellung
      des Geldbetrags. -/
  | vereinbarterTermin
  /-- Buchst. a: nicht elektronischer (z. B. papiergestützter) Auftrag → Eingabe ins interne
      System des Zahler-ZDL („so bald wie möglich“). -/
  | nichtElektronischAbSystemeingabe
  /-- Buchst. b: Einzelauftrag aus einem Bündel nach Abs. 7 → Zeitpunkt der Herauslösung aus dem
      Bündel durch den Zahler-ZDL („unverzüglich ... so bald wie möglich“). -/
  | buendelAbEntbuendelung
  /-- Buchst. c: Auftrag von einem nicht auf Euro lautenden Zahlungskonto → Zeitpunkt der
      Währungsumrechnung in Euro („unmittelbar“). -/
  | fremdwaehrungskontoAbUmrechnung
deriving DecidableEq, Repr

/-- Gesetzliche Höchstdauer der Ausführung einer Echtzeitüberweisung in Sekunden
    nach Art. 5a Abs. 4 Buchst. c, e und Abs. 5. -/
def ausfuehrungsfristSekundenArt5a : Nat := 10

/-- Prüft, ob die verstrichene Ausführungsdauer (in Sekunden ab dem rechtlichen Eingangszeitpunkt
    nach Art. 5a Abs. 3) die 10-Sekunden-Grenze des Art. 5a Abs. 4 Buchst. c wahrt. -/
def ausfuehrungFristgerechtArt5aAbs4c (dauerSekunden : Nat) : Bool :=
  dauerSekunden ≤ ausfuehrungsfristSekundenArt5a

theorem ausfuehrung_10s_iff (s : Nat) :
    ausfuehrungFristgerechtArt5aAbs4c s = true ↔ s ≤ 10 := by
  unfold ausfuehrungFristgerechtArt5aAbs4c ausfuehrungsfristSekundenArt5a
  simp only [decide_eq_true_eq]

theorem ausfuehrung_10s_beidseitige_grenze :
    ausfuehrungFristgerechtArt5aAbs4c 10 = true ∧
    ausfuehrungFristgerechtArt5aAbs4c 11 = false := by
  decide

/-- Art. 5a Abs. 5: Muss der Zahler-ZDL das belastete bzw. blockierte Zahlungskonto des Zahlers
    unverzüglich wieder auf den vorherigen Stand bringen?
    - Bestätigung innerhalb von `≤ 10` Sekunden eingegangen (`some true`, `dauer ≤ 10`) → `.nein`
    - Keine Bestätigung innerhalb von `10` Sekunden (`some false` oder `dauer > 10`) → `.ja`
    - Bestätigungseingang innerhalb der 10 Sekunden noch ungeklärt (`none` bei `dauer ≤ 10`) → `.offen`. -/
def rueckbuchungspflichtArt5aAbs5 (dauerSekunden : Nat)
    (bestaetigungVomEmpfaengerZdlErhalten : Option Bool) : Ergebnis :=
  if dauerSekunden > ausfuehrungsfristSekundenArt5a then
    .ja
  else
    match bestaetigungVomEmpfaengerZdlErhalten with
    | some true => .nein
    | some false => .ja
    | none => .offen

theorem rueckbuchungspflicht_10s_vs_11s :
    rueckbuchungspflichtArt5aAbs5 10 (some true) = .nein ∧
    rueckbuchungspflichtArt5aAbs5 11 (some true) = .ja ∧
    rueckbuchungspflichtArt5aAbs5 5 (some false) = .ja ∧
    rueckbuchungspflichtArt5aAbs5 5 none = .offen := by
  decide

/-- Art. 5a Abs. 6: Darf der Zahler-ZDL den Auftrag ausführen, oder muss er ihn wegen Überschreitung
    des vom Nutzer festgelegten Höchstbetrags (pro Vorgang oder pro Tag) ablehnen?
    Gibt `true` zurück, wenn der Auftrag wegen Limitüberschreitung **nicht auszuführen** ist. -/
def nichtAusfuehrungWegenNutzerLimitArt5aAbs6 (auftragCent bereitsAusgefuehrtHeuteCent : Nat)
    (limitProVorgangCent limitProTagCent : Option Nat) : Bool :=
  let ueberVorgangsLimit :=
    match limitProVorgangCent with
    | some lim => auftragCent > lim
    | none => false
  let ueberTagesLimit :=
    match limitProTagCent with
    | some lim => auftragCent + bereitsAusgefuehrtHeuteCent > lim
    | none => false
  ueberVorgangsLimit || ueberTagesLimit

theorem nutzerLimit_art5aAbs6_beidseitige_grenzen :
    nichtAusfuehrungWegenNutzerLimitArt5aAbs6 100000 0 (some 100000) none = false ∧
    nichtAusfuehrungWegenNutzerLimitArt5aAbs6 100001 0 (some 100000) none = true ∧
    nichtAusfuehrungWegenNutzerLimitArt5aAbs6 50000 50000 none (some 100000) = false ∧
    nichtAusfuehrungWegenNutzerLimitArt5aAbs6 50001 50000 none (some 100000) = true := by
  decide

/-- Art. 5a Abs. 7 UAbs. 2: Ist die Obergrenze für die Anzahl der Zahlungsaufträge in einem
    Echtzeitüberweisungs-Bündel im Vergleich zu Bündeln anderer Überweisungen zulässig? -/
def buendelObergrenzeZulaessigArt5aAbs7 (maxEchtzeitBuendel maxStandardBuendel : Nat) : Bool :=
  maxEchtzeitBuendel ≥ maxStandardBuendel

theorem buendelObergrenze_art5aAbs7_iff (e s : Nat) :
    buendelObergrenzeZulaessigArt5aAbs7 e s = true ↔ s ≤ e := by
  simp [buendelObergrenzeZulaessigArt5aAbs7]

/-! ## Art. 5b: Entgelte für Überweisungen und Unentgeltlichkeit der Empfängerüberprüfung -/

/-- Maßgeblicher Pflichtstichtag für Art. 5b (inkl. Art. 16 Abs. 9). -/
def stichtagPflichtArt5b (gebiet : WaehrungsgebietStatus) : DatumZahl :=
  match gebiet with
  | .euroMitgliedstaat => stichtagArt5bEuro
  | .nichtEuroMitgliedstaat => stichtagArt5bNichtEuro
  | .euroBeitrittVor20270409 beitritt einJahr =>
    stichtagNachArt16Abs9 beitritt einJahr stichtagArt5bEuro stichtagArt5bNichtEuro

/-- Eingaben zur Prüfung des Entgeltgleichheitsgebots nach Art. 5b Abs. 1 und 3. -/
structure EntgeltAnfrageArt5b where
  gebiet : WaehrungsgebietStatus
  datum : DatumZahl
  /-- Erhobenes Entgelt (in Cent) für die Euro-Echtzeitüberweisung. -/
  entgeltEchtzeitCent : Nat
  /-- Erhobenes Entgelt (in Cent) für die herkömmliche Euro-Überweisung. -/
  entgeltStandardCent : Nat
  /-- Handelt es sich um „andere Überweisungen der entsprechenden Art“ i. S. d. Art. 5b Abs. 1
      (vgl. ErwG 17–18: Auslösekanal, Kundenstatus, Zusatzdienste)? `none` → `.offen`. -/
  entsprechendeArt : Option Bool
deriving DecidableEq, Repr

/-- Art. 5b Abs. 1 und 3: Verstößt das Entgelt für eine Euro-Echtzeitüberweisung gegen das
    Entgeltgleichheitsgebot?
    - Vor dem maßgeblichen Stichtag (`datum < stichtagPflichtArt5b`) → `.nein` (Pflicht noch nicht aktiv).
    - Bei `entgeltEchtzeitCent ≤ entgeltStandardCent` → `.nein` (unabhängig von Vergleichbarkeit).
    - Bei `entgeltEchtzeitCent > entgeltStandardCent`: `.ja`, wenn `entsprechendeArt = some true`;
      `.nein`, wenn `some false`; `.offen`, wenn `none`. -/
def entgeltVerstossArt5bAbs1 (a : EntgeltAnfrageArt5b) : Ergebnis :=
  if a.datum < stichtagPflichtArt5b a.gebiet then
    .nein
  else if a.entgeltEchtzeitCent ≤ a.entgeltStandardCent then
    .nein
  else
    optionBoolZuErgebnis a.entsprechendeArt

theorem entgeltVerstoss_art5bAbs1_beidseitige_grenzen (n : Nat) :
    entgeltVerstossArt5bAbs1
      { gebiet := .euroMitgliedstaat
      , datum := 20250109
      , entgeltEchtzeitCent := n
      , entgeltStandardCent := n
      , entsprechendeArt := some true } = .nein ∧
    entgeltVerstossArt5bAbs1
      { gebiet := .euroMitgliedstaat
      , datum := 20250109
      , entgeltEchtzeitCent := n + 1
      , entgeltStandardCent := n
      , entsprechendeArt := some true } = .ja := by
  simp [entgeltVerstossArt5bAbs1, stichtagPflichtArt5b, stichtagArt5bEuro, optionBoolZuErgebnis]

theorem entgeltVerstoss_art5bAbs1_stichtagskante :
    entgeltVerstossArt5bAbs1
      { gebiet := .euroMitgliedstaat
      , datum := 20250108
      , entgeltEchtzeitCent := 50
      , entgeltStandardCent := 0
      , entsprechendeArt := some true } = .nein ∧
    entgeltVerstossArt5bAbs1
      { gebiet := .euroMitgliedstaat
      , datum := 20250109
      , entgeltEchtzeitCent := 50
      , entgeltStandardCent := 0
      , entsprechendeArt := some true } = .ja ∧
    entgeltVerstossArt5bAbs1
      { gebiet := .nichtEuroMitgliedstaat
      , datum := 20270108
      , entgeltEchtzeitCent := 50
      , entgeltStandardCent := 0
      , entsprechendeArt := some true } = .nein ∧
    entgeltVerstossArt5bAbs1
      { gebiet := .nichtEuroMitgliedstaat
      , datum := 20270109
      , entgeltEchtzeitCent := 50
      , entgeltStandardCent := 0
      , entsprechendeArt := some true } = .ja := by
  decide

/-- Art. 5b Abs. 2: Verstößt ein Entgelt für die Empfängerüberprüfung (Art. 5c) gegen das
    Unentgeltlichkeitsgebot? Jedes Entgelt `> 0` Cent ist ab dem Stichtag verboten. -/
def vopEntgeltVerstossArt5bAbs2 (gebiet : WaehrungsgebietStatus) (datum entgeltVopCent : Nat) :
    Bool :=
  datum ≥ stichtagPflichtArt5b gebiet && entgeltVopCent > 0

theorem vopEntgeltVerstoss_kante :
    vopEntgeltVerstossArt5bAbs2 .euroMitgliedstaat 20250109 0 = false ∧
    vopEntgeltVerstossArt5bAbs2 .euroMitgliedstaat 20250109 1 = true := by
  decide

/-! ## Art. 5c: Überprüfung des Zahlungsempfängers (Verification of Payee — VoP) -/

/-- Maßgeblicher Pflichtstichtag für Art. 5c (inkl. Art. 16 Abs. 9; gilt einheitlich für alle
    ZDL-Kategorien einschließlich Zahlungs- und E-Geld-Instituten!). -/
def stichtagPflichtArt5c (gebiet : WaehrungsgebietStatus) : DatumZahl :=
  match gebiet with
  | .euroMitgliedstaat => stichtagArt5cEuro
  | .nichtEuroMitgliedstaat => stichtagArt5cNichtEuro
  | .euroBeitrittVor20270409 beitritt einJahr =>
    stichtagNachArt16Abs9 beitritt einJahr stichtagArt5cEuro stichtagArt5cNichtEuro

/-- Ergebnis des VoP-Abgleichs zwischen IBAN und Empfängername bzw. eindeutigem Identifikator
    (Art. 5c Abs. 1 Buchst. a–c). -/
inductive VopAbgleichErgebnis where
  /-- Vollständige Übereinstimmung (Match). -/
  | match_
  /-- Nahezu-Übereinstimmung (Close Match, Art. 5c Abs. 1 Buchst. a Satz 4: ZDL gibt dem Zahler
      den mit der IBAN verbundenen Namen an). -/
  | closeMatch (hinterlegterName : String)
  /-- Fehlende Übereinstimmung (No Match, Art. 5c Abs. 1 Buchst. a Satz 3 / Buchst. b / Buchst. c:
      Warnung vor drohender Fehlüberweisung). -/
  | noMatch
  /-- Abgleich noch nicht geklärt / technisch nicht feststellbar. -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Eingaben zur Prüfung, ob im Einzelfall eine Pflicht zur Empfängerüberprüfung nach Art. 5c
    Abs. 1, 4, 6 und 9 besteht. -/
structure VopPflichtAnfrageArt5c where
  gebiet : WaehrungsgebietStatus
  datum : DatumZahl
  /-- Handelt es sich um eine Euro-Überweisung (herkömmlich oder Echtzeit)? -/
  istEuroUeberweisung : Bool
  nutzerStatus : NutzerStatus
  /-- Handelt es sich um einen papiergestützten Zahlungsauftrag (Art. 5c Abs. 4)? -/
  papiergestuetzt : Bool := false
  /-- Falls papiergestützt: War der Zahler zum Zeitpunkt des Eingangs anwesend (`none` → `.offen`)? -/
  zahlerBeiEingangAnwesend : Option Bool := some true
  /-- Werden mehrere Zahlungsaufträge als Bündel eingereicht (Art. 5c Abs. 6)? -/
  alsBuendelEingereicht : Bool := false
  /-- Hat der Nutzer auf die Empfängerüberprüfung verzichtet (Opt-out nach Art. 5c Abs. 6) und
      diesen Verzicht nicht wieder widerrufen (Opt-in nach Abs. 6 UAbs. 2)? -/
  optOutAktiv : Bool := false
deriving DecidableEq, Repr

/-- Art. 5c Abs. 1, 4, 6 und 9: Muss der Zahler-ZDL vor Autorisierung der Überweisung eine
    Empfängerüberprüfung (VoP) durchführen? -/
def vopPflichtBestehtArt5c (a : VopPflichtAnfrageArt5c) : Ergebnis :=
  if !a.istEuroUeberweisung then
    .nein
  else if a.datum < stichtagPflichtArt5c a.gebiet then
    .nein
  else if a.optOutAktiv && a.alsBuendelEingereicht && a.nutzerStatus != .verbraucher then
    -- Art. 5c Abs. 6: wirksamer Bündel-Opt-out nur für Nicht-Verbraucher!
    .nein
  else if a.papiergestuetzt then
    -- Art. 5c Abs. 4: nur wenn Zahler zum Zeitpunkt des Eingangs anwesend ist
    optionBoolZuErgebnis a.zahlerBeiEingangAnwesend
  else
    .ja

/-- Art. 5c Abs. 6: Verbraucher können auch bei Bündelüberweisungen NICHT wirksam auf VoP verzichten;
    Nicht-Verbraucher können bei Einzelüberweisungen NICHT verzichten, bei Bündelüberweisungen
    hingegen schon. -/
theorem vop_opt_out_abgrenzung_art5cAbs6 :
    vopPflichtBestehtArt5c
      { gebiet := .euroMitgliedstaat, datum := 20251009, istEuroUeberweisung := true
      , nutzerStatus := .verbraucher, alsBuendelEingereicht := true, optOutAktiv := true } = .ja ∧
    vopPflichtBestehtArt5c
      { gebiet := .euroMitgliedstaat, datum := 20251009, istEuroUeberweisung := true
      , nutzerStatus := .sonstigesUnternehmenOderBehoerde, alsBuendelEingereicht := false
      , optOutAktiv := true } = .ja ∧
    vopPflichtBestehtArt5c
      { gebiet := .euroMitgliedstaat, datum := 20251009, istEuroUeberweisung := true
      , nutzerStatus := .kleinstunternehmen, alsBuendelEingereicht := true
      , optOutAktiv := true } = .nein ∧
    vopPflichtBestehtArt5c
      { gebiet := .euroMitgliedstaat, datum := 20251009, istEuroUeberweisung := true
      , nutzerStatus := .sonstigesUnternehmenOderBehoerde, alsBuendelEingereicht := true
      , optOutAktiv := true } = .nein := by
  decide

/-- Art. 5c Abs. 4: Bei papiergestützten Überweisungen entfällt die VoP-Pflicht, wenn der Zahler
    bei Eingang nicht anwesend ist (z. B. Briefeinwurf); ist die Anwesenheit ungeklärt, bleibt
    das Ergebnis `.offen`. -/
theorem vop_papierauftrag_anwesenheit_art5cAbs4 :
    vopPflichtBestehtArt5c
      { gebiet := .euroMitgliedstaat, datum := 20251009, istEuroUeberweisung := true
      , nutzerStatus := .verbraucher, papiergestuetzt := true
      , zahlerBeiEingangAnwesend := some false } = .nein ∧
    vopPflichtBestehtArt5c
      { gebiet := .euroMitgliedstaat, datum := 20251009, istEuroUeberweisung := true
      , nutzerStatus := .verbraucher, papiergestuetzt := true
      , zahlerBeiEingangAnwesend := some true } = .ja ∧
    vopPflichtBestehtArt5c
      { gebiet := .euroMitgliedstaat, datum := 20251009, istEuroUeberweisung := true
      , nutzerStatus := .verbraucher, papiergestuetzt := true
      , zahlerBeiEingangAnwesend := none } = .offen := by
  decide

/-- Erforderliche Reaktion des Zahler-ZDL gegenüber dem Zahler nach Art. 5c Abs. 1, 5 und 7. -/
inductive VopRueckmeldungArt5c where
  /-- Match: Bestätigung der Übereinstimmung; Autorisierung möglich. -/
  | bestaetigungOhneWarnung
  /-- Close Match: Bekanntgabe des tatsächlich hinterlegten Namens + Warnhinweis zu Haftungsfolgen
      (Abs. 1 Buchst. a Satz 4, Abs. 7); Autorisierung darf nicht verhindert werden (Abs. 5). -/
  | closeMatchNamenOffenlegenUndWarnen (hinterlegterName : String)
  /-- No Match: Warnung vor möglicher Fehlüberweisung + Haftungsfolgen (Abs. 1 Buchst. a Satz 3,
      Abs. 7); Autorisierung darf nicht verhindert werden (Abs. 5). -/
  | noMatchWarnungUndHaftungshinweis
  /-- Ergebnis offen, solange der Abgleich ungeklärt ist. -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt die gesetzlich gebotene VoP-Rückmeldung vor Autorisierung. -/
def vopRueckmeldungArt5c : VopAbgleichErgebnis → VopRueckmeldungArt5c
  | .match_ => .bestaetigungOhneWarnung
  | .closeMatch name => .closeMatchNamenOffenlegenUndWarnen name
  | .noMatch => .noMatchWarnungUndHaftungshinweis
  | .ungeklaert => .offen

/-- Art. 5c Abs. 5: Unabhängig vom VoP-Ergebnis darf der ZDL den Zahler nicht daran hindern,
    die Überweisung zu autorisieren. -/
def autorisierungZulaessigArt5cAbs5 (_erg : VopAbgleichErgebnis) : Bool := true

/-- Eingaben zur Haftungs- und Erstattungsprüfung nach Art. 5c Abs. 8. -/
structure VopHaftungAnfrageArt5cAbs8 where
  /-- Bestand überhaupt eine VoP-Pflicht (bzw. ein ZAD-Sicherstellungspflichtfall nach Abs. 2)? -/
  vopPflichtOderZadFall : Ergebnis
  /-- Hat der Zahler-ZDL seine Pflichten nach Art. 5c Abs. 1 erfüllt (`some true` = erfüllt,
      `some false` = verletzt, `none` = ungeklärt)? -/
  zahlerZdlPflichtErfuellt : Option Bool
  /-- Falls ein Zahlungsauslösedienstleister (ZAD) IBAN/Name angab (Abs. 2): Hat der ZAD seine
      Pflichten nach Art. 5c Abs. 2 erfüllt? (`some true`, wenn kein ZAD beteiligt oder erfüllt.) -/
  zadPflichtErfuellt : Option Bool := some true
  /-- Hat der Pflichtverstoß kausal dazu geführt, dass der Zahlungsvorgang fehlerhaft (an einen
      unbeabsichtigten Zahlungsempfänger) ausgeführt wurde (`none` → `.offen`)? -/
  verstossKausalFuerFehlerhafteAusfuehrung : Option Bool
deriving DecidableEq, Repr

/-- Art. 5c Abs. 8 UAbs. 1 und 2: Muss der Zahler-ZDL dem Zahler den überwiesenen Betrag
    unverzüglich erstatten und das Zahlungskonto wiederherstellen?
    - Bestand keine VoP-Pflicht (z. B. wirksamer Bündel-Opt-out nach Abs. 6 oder abwesender
      Papierauftrag nach Abs. 4) oder wurden Abs. 1 und Abs. 2 vollständig eingehalten → `.nein`
      (Haftungsausschluss nach Art. 5c Abs. 8 UAbs. 1 i. V. m. Art. 88 PSD2).
    - Bei Pflichtverstoß (Zahler-ZDL oder ZAD) hängt die Erstattungspflicht von der Kausalität
      für die fehlerhafte Ausführung ab (`some true → .ja`, `some false → .nein`, `none → .offen`). -/
def vopErstattungspflichtArt5cAbs8 (a : VopHaftungAnfrageArt5cAbs8) : Ergebnis :=
  let pflichtVerletzt : Ergebnis :=
    ergebnisOder
      (ergebnisNicht (optionBoolZuErgebnis a.zahlerZdlPflichtErfuellt))
      (ergebnisNicht (optionBoolZuErgebnis a.zadPflichtErfuellt))
  ergebnisUnd a.vopPflichtOderZadFall
    (ergebnisUnd pflichtVerletzt (optionBoolZuErgebnis a.verstossKausalFuerFehlerhafteAusfuehrung))

/-- Art. 5c Abs. 8 UAbs. 1–2: Bei ordnungsgemäßer VoP-Durchführung (z. B. Zahler ignoriert
    No-Match-Warnung) oder wirksamer Befreiung haftet der ZDL nicht; bei kausalem Verstoß muss
    der Zahler-ZDL unverzüglich erstatten. -/
theorem vop_haftung_und_erstattung_art5cAbs8 :
    vopErstattungspflichtArt5cAbs8
      { vopPflichtOderZadFall := .ja
      , zahlerZdlPflichtErfuellt := some true
      , zadPflichtErfuellt := some true
      , verstossKausalFuerFehlerhafteAusfuehrung := some true } = .nein ∧
    vopErstattungspflichtArt5cAbs8
      { vopPflichtOderZadFall := .nein
      , zahlerZdlPflichtErfuellt := some false
      , zadPflichtErfuellt := some true
      , verstossKausalFuerFehlerhafteAusfuehrung := some true } = .nein ∧
    vopErstattungspflichtArt5cAbs8
      { vopPflichtOderZadFall := .ja
      , zahlerZdlPflichtErfuellt := some false
      , zadPflichtErfuellt := some true
      , verstossKausalFuerFehlerhafteAusfuehrung := some true } = .ja ∧
    vopErstattungspflichtArt5cAbs8
      { vopPflichtOderZadFall := .ja
      , zahlerZdlPflichtErfuellt := some false
      , zadPflichtErfuellt := some true
      , verstossKausalFuerFehlerhafteAusfuehrung := none } = .offen := by
  decide

/-- Art. 5c Abs. 8 UAbs. 3: Hat der erstattungspflichtige Zahler-ZDL einen Entschädigungsanspruch
    (Regress) gegen den Empfänger-ZDL oder den ZAD? -/
def vopRegressAnspruchArt5cAbs8UAbs3 (zahlerZdlErstattenMuss : Ergebnis)
    (verstossDurchEmpfaengerZdlOderZadVerursacht : Option Bool) : Ergebnis :=
  ergebnisUnd zahlerZdlErstattenMuss
    (optionBoolZuErgebnis verstossDurchEmpfaengerZdlOderZadVerursacht)

/-! ## Art. 5d: Bestandskunden-Sanktionsscreening und Verbot transaktionsbasierter Prüfung -/

/-- Art. 5d Abs. 1 und 3: Genügt das Bestandskunden-Screening eines Echtzeitüberweisungen
    anbietenden ZDL den Anforderungen (unverzüglich nach neuer/geänderter Art.-215-AEUV-Maßnahme
    UND mindestens einmal pro Kalendertag)? -/
def bestandskundenScreeningKonformArt5dAbs1 (bietetEchtzeitAn : Bool) (datum : DatumZahl)
    (screeningsProKalendertag : Nat) (unverzueglichNachListenAenderung : Option Bool) :
    Ergebnis :=
  if !bietetEchtzeitAn || datum < stichtagArt5dEinheitlich then
    .ja
  else if screeningsProKalendertag == 0 then
    .nein
  else
    optionBoolZuErgebnis unverzueglichNachListenAenderung

theorem bestandskundenScreening_taegliche_kante :
    bestandskundenScreeningKonformArt5dAbs1 true 20250109 0 (some true) = .nein ∧
    bestandskundenScreeningKonformArt5dAbs1 true 20250109 1 (some true) = .ja ∧
    bestandskundenScreeningKonformArt5dAbs1 true 20250109 1 none = .offen := by
  decide

/-- Art der restriktiven Maßnahme bzw. Compliance-Prüfung zur Abgrenzung von Art. 5d Abs. 2
    UAbs. 1 und UAbs. 2. -/
inductive ScreeningGegenstandArt5d where
  /-- Gezielte finanzielle restriktive Maßnahmen nach Art. 215 AEUV (Einfrieren von Vermögenswerten
      / Bereitstellungsverbot, Art. 2 Nr. 1e) — fällt unter Art. 5d Abs. 2 UAbs. 1! -/
  | gezielteFinanzielleArt215AEUV
  /-- Sonstige, nicht gezielte finanzielle restriktive Maßnahmen nach Art. 215 AEUV (z. B.
      sektorale/güterbezogene Embargos) — unberührt nach Art. 5d Abs. 2 UAbs. 2! -/
  | sonstigeArt215AEUV
  /-- Restriktive Maßnahmen außerhalb von Art. 215 AEUV (z. B. nationale oder drittstaatliche
      Sanktionslisten) — unberührt nach Art. 5d Abs. 2 UAbs. 2! -/
  | nichtArt215AEUV
  /-- Unionsrecht zur Verhinderung von Geldwäsche und Terrorismusfinanzierung (AML/CFT) —
      unberührt nach Art. 5d Abs. 2 UAbs. 2! -/
  | amlCftUnionsrecht
deriving DecidableEq, Repr

/-- Explizite Lesarten zu Art. 5d Abs. 2 UAbs. 1 anlässlich der deutschen Amtsblatt-Berichtigung
    `32024R0886R(03)` (ABl. L 2025/90579 vom 7. 7. 2025):
    - `verbotGemaessBerichtigung2025`: Geltende berichtigte Fassung (`02012R0260-20240408` Rev.
      `002.004`: „überprüft ... nicht“; EN „shall not verify“; FR „ne vérifient pas“; ErwG 25
      „keine transaktionsbasierte Überprüfung mehr vornehmen“): striktes **Verbot** einer
      zusätzlichen transaktionsbasierten Prüfung während der Ausführung einer Echtzeitüberweisung.
    - `historischUnberichtigtDe2024`: Ursprüngliche deutsche Amtsblattfassung (`32024R0886` vom
      19. 3. 2024, gültig im Wortlaut bis zur Berichtigung am 7. 7. 2025: „müssen ... nicht ...
      überprüfen“): sprachlich bloße **Befreiung von einer Pflicht**, kein Verbot freiwilliger
      transaktionsbasierter Prüfungen! -/
inductive LesartArt5dAbs2 where
  | verbotGemaessBerichtigung2025
  | historischUnberichtigtDe2024
deriving DecidableEq, Repr

/-- Art. 5d Abs. 2 und 3: Ist eine **zusätzliche transaktionsbasierte** Überprüfung von Zahler
    oder Zahlungsempfänger während der Ausführung einer Echtzeitüberweisung **verboten**? -/
def transaktionsScreeningVerbotenArt5dAbs2 (l : LesartArt5dAbs2) (datum : DatumZahl)
    (gegenstand : ScreeningGegenstandArt5d) : Bool :=
  if datum < stichtagArt5dEinheitlich then
    false
  else
    match gegenstand with
    | .gezielteFinanzielleArt215AEUV =>
      match l with
      | .verbotGemaessBerichtigung2025 => true
      | .historischUnberichtigtDe2024 => false
    | .sonstigeArt215AEUV | .nichtArt215AEUV | .amlCftUnionsrecht => false

/-- Formale Divergenz der deutschen Berichtigung `32024R0886R(03)` vom 7. 7. 2025: Im Zeitfenster
    ab dem 9. 1. 2025 widersprach die unberichtigte deutsche Erstfassung („müssen ... nicht ...
    überprüfen“) dem verbindlichen Verbot der berichtigten Fassung („überprüft ... nicht“) sowie
    der englischen („shall not verify“) und französischen („ne vérifient pas“) Sprachfassung. -/
theorem art5d_abs2_berichtigung_divergenz (d : DatumZahl) (hd : 20250109 ≤ d) :
    transaktionsScreeningVerbotenArt5dAbs2 .verbotGemaessBerichtigung2025 d
      .gezielteFinanzielleArt215AEUV = true ∧
    transaktionsScreeningVerbotenArt5dAbs2 .historischUnberichtigtDe2024 d
      .gezielteFinanzielleArt215AEUV = false := by
  have hlt : ¬ (d < stichtagArt5dEinheitlich) := Nat.not_lt.mpr hd
  simp [transaktionsScreeningVerbotenArt5dAbs2, hlt]

/-- Art. 5d Abs. 2 UAbs. 2: Transaktionsbasierte Prüfungen wegen AML/CFT, sonstiger
    Art.-215-Maßnahmen oder Nicht-Art.-215-Maßnahmen bleiben unter beiden Lesarten zulässig
    (nicht verboten). -/
theorem art5d_abs2_unberuehrtheitsklausel (l : LesartArt5dAbs2) (d : DatumZahl) :
    transaktionsScreeningVerbotenArt5dAbs2 l d .amlCftUnionsrecht = false ∧
    transaktionsScreeningVerbotenArt5dAbs2 l d .sonstigeArt215AEUV = false ∧
    transaktionsScreeningVerbotenArt5dAbs2 l d .nichtArt215AEUV = false := by
  by_cases h : d < stichtagArt5dEinheitlich <;>
    simp [transaktionsScreeningVerbotenArt5dAbs2, h]

end EuLawLean.SEPA
