import EuLawLean.ECommerce.GeltungUndHerkunftsland
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# E-Commerce-Richtlinie: Zulassungsfreiheit, Impressum, Werbung und reglementierte Berufe (Art. 2 Buchst. f–g, Art. 4–8 RL 2000/31/EG)

Rechtsakt: Richtlinie 2000/31/EG des Europäischen Parlaments und des Rates vom 8. Juni 2000
über bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des
elektronischen Geschäftsverkehrs, im Binnenmarkt („Richtlinie über den elektronischen
Geschäftsverkehr“).

Fassungen und Zitierkonvention:
* **Alle operativen Artikel der RL 2000/31/EG** werden streng nach der konsolidierten
  Post-DSA-Fassung vom **17. 2. 2024** (`02000L0031-20240217`) zitiert.
* **Erwägungsgründe (`ErwG`) der RL 2000/31/EG** werden ausschließlich nach der
  Amtsblatt-Erstfassung ABl. L 178 vom 17. 7. 2000, S. 1 (`32000L0031`) zitiert.
* **Cross-Act-Zitate** beziehen sich auf die lokal geführten konsolidierten Auszüge der
  UGP-Richtlinie (`02005L0029-20260927`, Anhang I Nr. 26) und der Verbandsklagen-Richtlinie
  (`02020L1828-20260802`, Anhang I Nr. `(6)`).

Modelliert:
* **Art. 4 Abs. 1–2 und ErwG 28:** Grundsatz der Zulassungsfreiheit für Aufnahme und Ausübung
  von Diensten der Informationsgesellschaft (Verbot von Zulassungspflichten und Anforderungen
  gleicher Wirkung) sowie die zulässigen Ausnahmen nach Abs. 2 (allgemeine, nicht speziell und
  ausschließlich auf Informationsgesellschaftsdienste bezogene Zulassungsverfahren;
  Telekommunikationsgenehmigungen nach RL 97/13/EG — heute EECC RL (EU) 2018/1972) und ErwG 28
  (physische Postdienste nach RL 97/67/EG; freiwillige Akkreditierungssysteme).
* **Art. 5 Abs. 1–2:** Allgemeine Informationspflichten („Impressum“: leichte, unmittelbare und
  ständige Verfügbarkeit für Nutzer und zuständige Behörden) — Name, geographische Anschrift,
  Schnellkontakt-Angaben einschließlich E-Mail-Adresse unter unmittelbarer operativer Umsetzung der
  verbindlichen Rechtsprechung des **EuGH Rs. C-298/07 (*Bundesverband der Verbraucherzentralen /
  deutsche internet versicherung AG*, Tenor)**: (i) E-Mail-Adresse allein genügt nicht, ein
  zweiter schneller, unmittelbarer und effizienter Kommunikationsweg (z. B. elektronische
  Anfragemaske mit zügiger Antwort, nicht zwingend Telefon) ist erforderlich, und (ii) auf
  Verlangen eines Nutzers ohne Internetzugang ist ein nicht-elektronischer Kommunikationsweg zu
  eröffnen; Handelsregister und Registernummer, Aufsichtsbehörde bei Zulassungspflicht, Angaben bei
  reglementierten Berufen, USt-IdNr. (Verweis auf Art. 22 Abs. 1 RL 77/388/EWG — heute MwStSystRL
  2006/112/EG) sowie klare und unzweideutige Preisangaben einschließlich Hinweis auf Steuern und
  Versandkosten (Abs. 2).
* **Art. 2 Buchst. f und Art. 6:** Begriff der kommerziellen Kommunikation einschließlich der
  beiden gesetzlichen Negativabgrenzungen (direkter Zugang wie Domain-Name oder E-Mail-Adresse;
  unabhängige, insbesondere unentgeltliche Angaben) sowie die kumulativen Transparenzpflichten
  nach Art. 6 Buchst. a–d (Erkennbarkeit, Auftraggeber-Identifikation, Verkaufsförderung,
  Preisausschreiben und Gewinnspiele — korrespondierend zur ErwG-16-Gegenausnahme gegenüber
  Art. 1 Abs. 5 Buchst. d!).
* **Art. 7 Abs. 1–2, ErwG 30–31 und Cross-Act-Abgrenzung zu ePrivacy-RL 2002/58/EG Art. 13 sowie
  UGP-RL Anhang I Nr. 26:** Begleitpflichten bei nicht angeforderter kommerzieller E-Mail —
  Erkennbarkeit bereits bei Eingang (Abs. 1, gilt für natürliche und juristische Personen) und
  regelmäßige Konsultation und Beachtung von **Robinson-Listen** (Abs. 2, nur für **natürliche
  Personen**). Art. 7 erteilt **niemals** eine eigenständige Erlaubnis für unaufgeforderte
  E-Mail-Werbung: Abs. 1 setzt eine mitgliedstaatliche Zulassung voraus, Abs. 2 gilt ausdrücklich
  „Unbeschadet der Richtlinien 97/7/EG und 97/66/EG“ (über Art. 19 Satz 2 RL 2002/58/EG
  umgeleitet auf Art. 13 ePrivacy-RL: zwingendes Opt-in für natürliche Personen außer
  Bestandskunden-Soft-Opt-in nach Art. 13 Abs. 2), ErwG 30 stellt klar, dass die Zustimmungsfrage
  nicht Gegenstand dieser Richtlinie ist, und **Anhang I Nr. 26 UGP-RL** (`02005L0029-20260927`)
  verbietet hartnäckiges und unerwünschtes Ansprechen von Verbrauchern per se.
* **Art. 2 Buchst. g und Art. 8 Abs. 1, 4:** Grundsätzliche Zulässigkeit kommerzieller
  Kommunikationen für Angehörige reglementierter Berufe (Verweis auf die aufgehobenen Richtlinien
  89/48/EWG und 92/51/EWG — heute RL 2005/36/EG) unter Wahrung der berufsrechtlichen Regeln
  (Unabhängigkeit, Würde und Ehre, Berufsgeheimnis, lauteres Verhalten). Die Unzulässigkeit
  pauschaler nationaler Totalverbote kommerzieller Online-Kommunikation für reglementierte Berufe
  folgt unmittelbar aus dem Gestattungsgebot des **Art. 8 Abs. 1 RL 2000/31/EG** („gestattet ist,
  soweit die berufsrechtlichen Regeln … eingehalten werden“); als rechtsvergleichende Parallele im
  allgemeinen Dienstleistungsrecht vgl. zu Art. 24 Abs. 1 der Dienstleistungsrichtlinie 2006/123/EG
  EuGH Rs. C-119/09 (*Société fiduciaire nationale d'expertise comptable*).
* **Cross-Act-Brücke zu `EuLawLean.Verbandsklagen` (Anhang I Nr. `(6)` RL (EU) 2020/1828):**
  Formale Erfassung, welche Artikel der RL 2000/31/EG über Verbandsklagen kollektiv durchsetzbar
  sind (**Art. 5, 6, 7, 10 und 11**) und welche nicht (Art. 3, 4, 8, 9).

Hinweis zu EuGH-geklärten und systematisch abgegrenzten Fragen (keine offenen Lesarten):
* **Art. 5 Abs. 1 Buchst. c (Kontaktangaben):** Durch EuGH Rs. C-298/07 (*deutsche internet
  versicherung AG*, Tenor) verbindlich geklärt und unmittelbar operativ in
  `kontaktAngabenKonformArt5Abs1c` / `impressumKonformArt5Abs1` umgesetzt (E-Mail plus zweiter
  schneller direkter Weg sowie nicht-elektronischer Weg auf Verlangen eines Nutzers ohne
  Internetzugang; keine zwingende Telefonnummer). Die verworfenen Vergleichspositionen (isolierte
  Nur-E-Mail-Wortlautlesart und zwingende Telefonnummer) werden ausschließlich als ausdrücklich
  gekennzeichnete Vergleichsfunktionen (`...VerworfenNurEMail`, `...VerworfenZwingendTelefon`)
  geführt, um die Text-vs.-EuGH-Spannung formal zu dokumentieren.
* **Art. 7 Abs. 1–2 vs. Art. 13 ePrivacy-RL:** Keine gleichrangige Opt-out-Lesart — Art. 7 Abs. 2
  gilt streng „unbeschadet“ der ePrivacy-Regeln (Art. 19 Satz 2 RL 2002/58/EG → Art. 13) und
  regelt nach ErwG 30 die Einwilligungsfrage nicht. Daher trennt das Modell sauber zwischen
  den bloßen Begleitpflichten (`begleitpflichtenArt7Abs1Und2Erfuellt`) und der materiellen
  Gesamtzulässigkeit unter Einbezug von Art. 13 ePrivacy-RL (`unaufgeforderteEMailZulaessigMitEPrivacy`).

Nicht modelliert:
* Nationales Berufs-, Standes-, Handelsregister- und Preisangabenrecht (z. B. RL 98/6/EG,
  RL 2011/83/EU Art. 6) sowie die Einzelvoraussetzungen des Bestandskunden-Soft-Opt-in nach
  Art. 13 Abs. 2 ePrivacy-RL (die ePrivacy-RL 2002/58/EG liegt nicht in `sources/extracts/`,
  weshalb das Vorliegen einer Einwilligung bzw. eines Soft-Opt-in als expliziter Parameter
  übergeben und nicht wörtlich zitiert wird).
* Einzelfallwertungen zu „leicht, unmittelbar und ständig verfügbar“, „klar und unzweideutig“,
  „unmittelbar und effizient“, „unabhängig“ (Art. 2 Buchst. f), „hartnäckig und unerwünscht“
  (UGP Anhang I Nr. 26) und „Wahrung von Unabhängigkeit, Würde und Ehre“ (Art. 8 Abs. 1): diese
  gehen über `Option Bool` ein und liefern bei `none` ehrlich `.offen`.
-/

namespace EuLawLean.ECommerce

open EuLawLean

/-! ## Wörtliche Zitate — Operative Artikel (`02000L0031-20240217`) -/

def art2_f : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. f"
  "„kommerzielle Kommunikation“ alle Formen der Kommunikation, die der unmittelbaren oder \
  mittelbaren Förderung des Absatzes von Waren und Dienstleistungen oder des Erscheinungsbilds \
  eines Unternehmens, einer Organisation oder einer natürlichen Person dienen, die eine Tätigkeit \
  in Handel, Gewerbe oder Handwerk oder einen reglementierten Beruf ausübt; die folgenden Angaben \
  stellen als solche keine Form der kommerziellen Kommunikation dar: — Angaben, die direkten Zugang \
  zur Tätigkeit des Unternehmens bzw. der Organisation oder Person ermöglichen, wie insbesondere ein \
  Domain-Name oder eine Adresse der elektronischen Post; — Angaben in bezug auf Waren und \
  Dienstleistungen oder das Erscheinungsbild eines Unternehmens, einer Organisation oder Person, \
  die unabhängig und insbesondere ohne finanzielle Gegenleistung gemacht werden;"

def art2_g : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. g"
  "„reglementierter Beruf“ alle Berufe im Sinne von Artikel 1 Buchstabe d) der Richtlinie \
  89/48/EWG des Rates vom 21. Dezember 1988 über eine allgemeine Regelung zur Anerkennung der \
  Hochschuldiplome, die eine mindestens dreijährige Berufsausbildung abschließen ( 1 ), oder im \
  Sinne von Artikel 1 Buchstabe f) der Richtlinie 92/51/EWG des Rates vom 18. Juni 1992 über eine \
  zweite allgemeine Regelung zur Anerkennung beruflicher Befähigungsnachweise in Ergänzung zur \
  Richtlinie 89/48/EWG ( 2 );"

def art4_1 : Zitat := zitat "02000L0031-20240217" "Art. 4 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, daß die Aufnahme und die Ausübung der Tätigkeit eines \
  Anbieters von Diensten der Informationsgesellschaft nicht zulassungspflichtig ist und keiner \
  sonstigen Anforderung gleicher Wirkung unterliegt."

def art4_2 : Zitat := zitat "02000L0031-20240217" "Art. 4 Abs. 2"
  "Absatz 1 gilt unbeschadet der Zulassungsverfahren, die nicht speziell und ausschließlich Dienste \
  der Informationsgesellschaft betreffen oder die in den Anwendungsbereich der Richtlinie 97/13/EG \
  des Europäischen Parlaments und des Rates vom 10. April 1997 über einen gemeinsamen Rahmen für \
  Allgemein- und Einzelgenehmigungen für Telekommunikationsdienste ( 3 ) fallen."

def art5_1 : Zitat := zitat "02000L0031-20240217" "Art. 5 Abs. 1"
  "Zusätzlich zu den sonstigen Informationsanforderungen nach dem Gemeinschaftsrecht stellen die \
  Mitgliedstaaten sicher, daß der Diensteanbieter den Nutzern des Dienstes und den zuständigen \
  Behörden zumindest die nachstehend aufgeführten Informationen leicht, unmittelbar und ständig \
  verfügbar macht: a) den Namen des Diensteanbieters; b) die geographische Anschrift, unter der \
  der Diensteanbieter niedergelassen ist; c) Angaben, die es ermöglichen, schnell mit dem \
  Diensteanbieter Kontakt aufzunehmen und unmittelbar und effizient mit ihm zu kommunizieren, \
  einschließlich seiner Adresse der elektronischen Post; d) wenn der Diensteanbieter in ein \
  Handelsregister oder ein vergleichbares öffentliches Register eingetragen ist, das \
  Handelsregister, in das der Diensteanbieter eingetragen ist, und seine Handelsregisternummer oder \
  eine gleichwertige in diesem Register verwendete Kennung; e) soweit für die Tätigkeit eine \
  Zulassung erforderlich ist, die Angaben zur zuständigen Aufsichtsbehörde; f) hinsichtlich \
  reglementierter Berufe: — gegebenenfalls der Berufsverband, die Kammer oder eine ähnliche \
  Einrichtung, dem oder der der Diensteanbieter angehört, — die Berufsbezeichnung und der \
  Mitgliedstaat, in der sie verliehen worden ist; — eine Verweisung auf die im Mitgliedstaat der \
  Niederlassung anwendbaren berufsrechtlichen Regeln und Angaben dazu, wie sie zugänglich sind; \
  g) in Fällen, in denen der Diensteanbieter Tätigkeiten ausübt, die der Mehrwertsteuer \
  unterliegen, die Identifikationsnummer gemäß Artikel 22 Absatz 1 der Sechsten Richtlinie \
  77/388/EWG des Rates vom 17. Mai 1977 zur Harmonisierung der Rechtsvorschriften der \
  Mitgliedstaaten über die Umsatzsteuer — Gemeinsames Mehrwertsteuersystem: einheitliche \
  steuerpflichtige Bemessungsgrundlage ( 4 )."

def art5_2 : Zitat := zitat "02000L0031-20240217" "Art. 5 Abs. 2"
  "Zusätzlich zu den sonstigen Informationsanforderungen nach dem Gemeinschaftsrecht tragen die \
  Mitgliedstaaten zumindest dafür Sorge, daß, soweit Dienste der Informationsgesellschaft auf \
  Preise Bezug nehmen, diese klar und unzweideutig ausgewiesen werden und insbesondere angegeben \
  wird, ob Steuern und Versandkosten in den Preisen enthalten sind."

def art6 : Zitat := zitat "02000L0031-20240217" "Art. 6"
  "Zusätzlich zu den sonstigen Informationsanforderungen nach dem Gemeinschaftsrecht stellen die \
  Mitgliedstaaten sicher, daß kommerzielle Kommunikationen, die Bestandteil eines Dienstes der \
  Informationsgesellschaft sind oder einen solchen Dienst darstellen, zumindest folgende \
  Bedingungen erfuellen: a) Kommerzielle Kommunikationen müssen klar als solche zu erkennen sein; \
  b) die natürliche oder juristische Person, in deren Auftrag kommerzielle Kommunikationen \
  erfolgen, muß klar identifizierbar sein; c) soweit Angebote zur Verkaufsförderung wie \
  Preisnachlässe, Zugaben und Geschenke im Mitgliedstaat der Niederlassung des Diensteanbieters \
  zulässig sind, müssen sie klar als solche erkennbar sein, und die Bedingungen für ihre \
  Inanspruchnahme müssen leicht zugänglich sein sowie klar und unzweideutig angegeben werden; \
  d) soweit Preisausschreiben oder Gewinnspiele im Mitgliedstaat der Niederlassung des \
  Diensteanbieters zulässig sind, müssen sie klar als solche erkennbar sein, und die \
  Teilnahmebedingungen müssen leicht zugänglich sein sowie klar und unzweideutig angegeben werden."

def art7_1 : Zitat := zitat "02000L0031-20240217" "Art. 7 Abs. 1"
  "Zusätzlich zu den sonstigen Anforderungen des Gemeinschaftsrechts stellen Mitgliedstaaten, die \
  nicht angeforderte kommerzielle Kommunikation mittels elektronischer Post zulassen, sicher, daß \
  solche kommerziellen Kommunikationen eines in ihrem Hoheitsgebiet niedergelassenen \
  Diensteanbieters bei Eingang beim Nutzer klar und unzweideutig als solche erkennbar sind."

def art7_2 : Zitat := zitat "02000L0031-20240217" "Art. 7 Abs. 2"
  "Unbeschadet der Richtlinien 97/7/EG und 97/66/EG ergreifen die Mitgliedstaaten Maßnahmen um \
  sicherzustellen, daß Diensteanbieter, die nicht angeforderte kommerzielle Kommunikation durch \
  elektronische Post übermitteln, regelmäßig sog. Robinson-Listen konsultieren, in die sich \
  natürliche Personen eintragen können, die keine derartigen kommerziellen Kommunikationen zu \
  erhalten wünschen, und daß die Diensteanbieter diese Listen beachten."

def art8_1 : Zitat := zitat "02000L0031-20240217" "Art. 8 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, daß die Verwendung kommerzieller Kommunikationen, die \
  Bestandteil eines von einem Angehörigen eines reglementierten Berufs angebotenen Dienstes der \
  Informationsgesellschaft sind oder einen solchen Dienst darstellen, gestattet ist, soweit die \
  berufsrechtlichen Regeln, insbesondere zur Wahrung von Unabhängigkeit, Würde und Ehre des \
  Berufs, des Berufsgeheimnisses und eines lauteren Verhaltens gegenüber Kunden und \
  Berufskollegen, eingehalten werden."

def art8_4 : Zitat := zitat "02000L0031-20240217" "Art. 8 Abs. 4"
  "Diese Richtlinie findet zusätzlich zu den Gemeinschaftsrichtlinien betreffend den Zugang zu \
  und die Ausübung von Tätigkeiten im Rahmen der reglementierten Berufe Anwendung."

/-! ## Wörtliche Zitate — Erwägungsgründe (`32000L0031`) und Cross-Act-Normen -/

def erwg28_zulassung_ausnahmen : Zitat := zitat "32000L0031" "ErwG 28"
  "Die Verpflichtung der Mitgliedstaaten, den Zugang zur Tätigkeit eines Anbieters von Diensten \
  der Informationsgesellschaft keiner Zulassung zu unterwerfen, gilt nicht für Postdienste, die \
  unter die Richtlinie 97/67/EG des Europäischen Parlaments und des Rates vom 15. Dezember 1997 \
  über gemeinsame Vorschriften für die Entwicklung des Binnenmarktes der Postdienste der \
  Gemeinschaft und die Verbesserung der Dienstequalität(23) fallen und in der materiellen \
  Auslieferung ausgedruckter Mitteilungen der elektronischen Post bestehen; freiwillige \
  Akkreditierungssysteme, insbesondere für Anbieter von Diensten für die Zertifizierung \
  elektronischer Signaturen, sind hiervon ebenfalls nicht betroffen."

def erwg30_unaufgeforderte_email : Zitat := zitat "32000L0031" "ErwG 30"
  "Die Frage der Zustimmung der Empfänger bestimmter Formen der nicht angeforderten kommerziellen \
  Kommunikation ist nicht Gegenstand dieser Richtlinie, sondern ist, insbesondere in den \
  Richtlinien 97/7/EG und 97/66/EG, bereits geregelt."

def erwg31_robinson : Zitat := zitat "32000L0031" "ErwG 31"
  "Mitgliedstaaten, die in ihrem Hoheitsgebiet niedergelassenen Diensteanbietern die Versendung \
  nicht angeforderter kommerzieller Kommunikation mit elektronischer Post ohne vorherige \
  Zustimmung des Empfängers gestatten, müssen dafür Sorge tragen, daß die Diensteanbieter \
  regelmäßig sog. Robinson-Listen konsultieren, in die sich natürliche Personen eintragen können, \
  die keine derartigen Informationen zu erhalten wünschen, und daß die Diensteanbieter diese \
  Listen beachten."

def ugp_anhangI_nr26 : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 26"
  "Kunden werden durch hartnäckiges und unerwünschtes Ansprechen über Telefon, Fax, E-Mail oder \
  sonstige für den Fernabsatz geeignete Medien geworben, außer in Fällen und in den Grenzen, in \
  denen ein solches Verhalten nach den nationalen Rechtsvorschriften gerechtfertigt ist, um eine \
  vertragliche Verpflichtung durchzusetzen."

def verbandsklagen_anhangI_nr6 : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (6)"
  "(6) Richtlinie 2000/31/EG des Europäischen Parlaments und des Rates vom 8. Juni 2000 über \
  bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des \
  elektronischen Geschäftsverkehrs, im Binnenmarkt („Richtlinie über den elektronischen \
  Geschäftsverkehr“) (ABl. L 178 vom 17.7.2000, S. 1): Artikel 5 bis 7 sowie Artikel 10 und 11."

/-! ## Art. 4: Grundsatz der Zulassungsfreiheit -/

/-- Art der nationalen Zulassungs- oder Genehmigungsanforderung für Art. 4 und ErwG 28. -/
inductive ZulassungsAnforderungArt4 where
  /-- Speziell und ausschließlich für Dienste der Informationsgesellschaft geltende
      Zulassungspflicht oder Anforderung gleicher Wirkung (verboten nach Art. 4 Abs. 1). -/
  | speziellUndAusschliesslichOnline
  /-- Allgemeines Zulassungsverfahren, das nicht speziell und ausschließlich Dienste der
      Informationsgesellschaft betrifft (zulässig nach Art. 4 Abs. 2 Alt. 1, z. B. allgemeine
      Banken-, Apotheken- oder Gewerbeerlaubnis). -/
  | allgemeinNichtSpeziellOnline
  /-- Telekommunikations-Genehmigung (RL 97/13/EG → EECC RL (EU) 2018/1972; Art. 4 Abs. 2
      Alt. 2). -/
  | telekommunikationsGenehmigung
  /-- Physischer Postdienst (materielle Auslieferung ausgedruckter E-Mails, RL 97/67/EG;
      ErwG 28). -/
  | physischerPostdienstErwg28
  /-- Freiwilliges Akkreditierungssystem (z. B. elektronische Signaturen / eIDAS; ErwG 28). -/
  | freiwilligeAkkreditierungErwg28
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1–2 i. V. m. ErwG 28: Verstößt die nationale Anforderung gegen den Grundsatz der
    Zulassungsfreiheit (`.ja` = Verstoß / unzulässig, `.nein` = mit Art. 4 vereinbar)? -/
def verstoesstGegenZulassungsfreiheitArt4 : ZulassungsAnforderungArt4 → Ergebnis
  | .speziellUndAusschliesslichOnline => .ja
  | .allgemeinNichtSpeziellOnline => .nein
  | .telekommunikationsGenehmigung => .nein
  | .physischerPostdienstErwg28 => .nein
  | .freiwilligeAkkreditierungErwg28 => .nein

/-! ## Art. 5: Allgemeine Informationspflichten (Impressum) und Preisangaben -/

/-- Vorhandene Kontaktangaben des Diensteanbieters nach Art. 5 Abs. 1 Buchst. c im Lichte der
    verbindlichen Rechtsprechung des EuGH (Rs. C-298/07, *Bundesverband der Verbraucherzentralen /
    deutsche internet versicherung AG*, Tenor):
    1. Adresse der elektronischen Post (`emailAdresseAngegeben`),
    2. ein weiterer schneller, unmittelbarer und effizienter Kommunikationsweg — entweder
       Telefonnummer (`telefonNummerAngegeben`) oder ein anderer schneller direkter Weg (z. B.
       elektronische Anfragemaske mit zügiger Antwort, `andererSchnellerDirekterWeg`),
    3. auf Verlangen eines Nutzers ohne Zugang zum elektronischen Netz Eröffnung eines
       nicht-elektronischen Kommunikationswegs (`nichtElektronischerWegAufVerlangen`; bei bereits
       angegebener Telefonnummer steht ein nicht-elektronischer Weg ohnehin bereit). -/
structure KontaktAngabenArt5Abs1c where
  /-- Adresse der elektronischen Post angegeben? -/
  emailAdresseAngegeben : Bool
  /-- Telefonnummer angegeben? -/
  telefonNummerAngegeben : Bool
  /-- Anderer schneller, unmittelbarer und effizienter zweiter Kommunikationsweg angegeben
      (z. B. elektronische Anfragemaske mit Antwort binnen 30–60 Min. nach EuGH C-298/07)? -/
  andererSchnellerDirekterWeg : Option Bool
  /-- EuGH Rs. C-298/07 (Tenor): Stellt der Anbieter einem Nutzer, der nach Aufnahme des
      elektronischen Kontakts keinen Zugang zum elektronischen Netz hat, auf dessen Verlangen
      Zugang zu einem nicht-elektronischen Kommunikationsweg bereit? -/
  nichtElektronischerWegAufVerlangen : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1 Buchst. c (verbindliche EuGH-Linie Rs. C-298/07, *deutsche internet versicherung
    AG*, Tenor):
    * Fehlende E-Mail-Adresse → stets `.nein`.
    * E-Mail-Adresse + Telefonnummer → stets `.ja` (zweiter schneller Weg und nicht-elektronischer
      Kommunikationsweg sind unmittelbar gegeben).
    * E-Mail-Adresse ohne Telefonnummer → erfordert kumulativ (i) einen anderen schnellen,
      unmittelbaren und effizienten Kommunikationsweg (z. B. zügig beantwortete elektronische
      Anfragemaske) **und** (ii) Bereitstellung eines nicht-elektronischen Kommunikationswegs auf
      Verlangen eines Nutzers ohne Internetzugang. -/
def kontaktAngabenKonformArt5Abs1c (k : KontaktAngabenArt5Abs1c) : Ergebnis :=
  if !k.emailAdresseAngegeben then .nein
  else if k.telefonNummerAngegeben then .ja
  else
    ergebnisUnd (optionBoolZuErgebnis k.andererSchnellerDirekterWeg)
      (optionBoolZuErgebnis k.nichtElektronischerWegAufVerlangen)

/-- Vom EuGH (Rs. C-298/07, *deutsche internet versicherung AG*) **verworfene** isolierte enge
    Wortlautlesart zu Art. 5 Abs. 1 Buchst. c („einschließlich seiner Adresse der elektronischen
    Post“), die bereits die bloße Angabe einer E-Mail-Adresse ohne zweiten Kommunikationsweg
    genügen ließ. Dient ausschließlich zur Dokumentation der Text-vs.-EuGH-Spannung (keine
    gleichrangige Auslegungslesart). -/
def kontaktAngabenKonformArt5Abs1cVerworfenNurEMail (k : KontaktAngabenArt5Abs1c) : Ergebnis :=
  if k.emailAdresseAngegeben then .ja else .nein

/-- Vom EuGH (Rs. C-298/07, *deutsche internet versicherung AG*) **verworfene** überstrenge
    nationale Maximalforderung zu Art. 5 Abs. 1 Buchst. c, die zwingend eine Telefonnummer
    verlangte. Dient ausschließlich der historischen Gegenüberstellung. -/
def kontaktAngabenKonformArt5Abs1cVerworfenZwingendTelefon (k : KontaktAngabenArt5Abs1c) :
    Ergebnis :=
  if k.emailAdresseAngegeben && k.telefonNummerAngegeben then .ja else .nein

/-- Vollständiger Impressums-Sachverhalt nach Art. 5 Abs. 1 Buchst. a–g. -/
structure ImpressumLageArt5Abs1 where
  /-- Leicht, unmittelbar und ständig für Nutzer und zuständige Behörden verfügbar? -/
  leichtUnmittelbarStaendigVerfuegbar : Option Bool
  /-- Buchst. a: Name des Diensteanbieters angegeben? -/
  nameAngegeben : Bool
  /-- Buchst. b: Geographische Anschrift der Niederlassung angegeben? -/
  geographischeAnschriftAngegeben : Bool
  /-- Buchst. c: Kontaktangaben inkl. E-Mail-Adresse. -/
  kontakt : KontaktAngabenArt5Abs1c
  /-- Buchst. d: Ist der Anbieter in ein Handelsregister oder vergleichbares öffentliches
      Register eingetragen? -/
  inRegisterEingetragen : Bool
  /-- Buchst. d: Register und Registernummer/Kennung angegeben? -/
  registerUndNummerAngegeben : Bool
  /-- Buchst. e: Ist für die Tätigkeit eine Zulassung erforderlich? -/
  zulassungErforderlich : Bool
  /-- Buchst. e: Angaben zur zuständigen Aufsichtsbehörde gemacht? -/
  aufsichtsbehoerdeAngegeben : Bool
  /-- Buchst. f: Gehört der Anbieter einem reglementierten Beruf an (Art. 2 Buchst. g)? -/
  istReglementierterBeruf : Bool
  /-- Buchst. f Gedankenstriche 1–3: Kammer/Berufsverband (falls Mitglied), Berufsbezeichnung und
      Verleihungsmitgliedstaat sowie Verweisung auf anwendbare berufsrechtliche Regeln und deren
      Zugänglichkeit angegeben? -/
  berufsrechtlicheAngabenVollstaendig : Bool
  /-- Buchst. g: Übt der Anbieter mehrwertsteuerpflichtige Tätigkeiten aus? -/
  mehrwertsteuerpflichtig : Bool
  /-- Buchst. g: Umsatzsteuer-Identifikationsnummer angegeben? -/
  ustIdNrAngegeben : Bool
deriving DecidableEq, Repr

private def impressumMitKontaktPruefung (pruefeKontakt : KontaktAngabenArt5Abs1c → Ergebnis)
    (i : ImpressumLageArt5Abs1) : Ergebnis :=
  let pflichtBasis : Bool :=
    i.nameAngegeben &&
    i.geographischeAnschriftAngegeben &&
    (!i.inRegisterEingetragen || i.registerUndNummerAngegeben) &&
    (!i.zulassungErforderlich || i.aufsichtsbehoerdeAngegeben) &&
    (!i.istReglementierterBeruf || i.berufsrechtlicheAngabenVollstaendig) &&
    (!i.mehrwertsteuerpflichtig || i.ustIdNrAngegeben)
  if !pflichtBasis then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis i.leichtUnmittelbarStaendigVerfuegbar)
      (pruefeKontakt i.kontakt)

/-- Art. 5 Abs. 1 Buchst. a–g (verbindliche EuGH-Linie Rs. C-298/07): Erfüllt der Diensteanbieter
    sämtliche allgemeinen Informationspflichten? -/
def impressumKonformArt5Abs1 (i : ImpressumLageArt5Abs1) : Ergebnis :=
  impressumMitKontaktPruefung kontaktAngabenKonformArt5Abs1c i

/-- Impressumsprüfung unter der vom EuGH (Rs. C-298/07) **verworfenen** engen Wortlautlesart
    (bloße E-Mail-Adresse ohne zweiten Kommunikationsweg). Ausschließlich zu Vergleichszwecken. -/
def impressumKonformArt5Abs1VerworfenNurEMail (i : ImpressumLageArt5Abs1) : Ergebnis :=
  impressumMitKontaktPruefung kontaktAngabenKonformArt5Abs1cVerworfenNurEMail i

/-- Impressumsprüfung unter der vom EuGH (Rs. C-298/07) **verworfenen** Telefonpflicht-Forderung.
    Ausschließlich zu Vergleichszwecken. -/
def impressumKonformArt5Abs1VerworfenZwingendTelefon (i : ImpressumLageArt5Abs1) : Ergebnis :=
  impressumMitKontaktPruefung kontaktAngabenKonformArt5Abs1cVerworfenZwingendTelefon i

/-- Preisangaben-Sachverhalt nach Art. 5 Abs. 2. -/
structure PreisangabeLageArt5Abs2 where
  /-- Nimmt der Dienst der Informationsgesellschaft überhaupt auf Preise Bezug? -/
  nimmtAufPreiseBezug : Bool
  /-- Sind die Preise klar und unzweideutig ausgewiesen? -/
  preiseKlarUndUnzweideutig : Option Bool
  /-- Ist angegeben, ob Steuern im Preis enthalten sind? -/
  steuernHinweisAngegeben : Bool
  /-- Ist angegeben, ob Versandkosten im Preis enthalten sind? -/
  versandkostenHinweisAngegeben : Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2: Entspricht die Preisdarstellung den Anforderungen des Art. 5 Abs. 2?
    Nimmt der Dienst nicht auf Preise Bezug, ist Art. 5 Abs. 2 erfüllt (`.ja`). -/
def preisangabeKonformArt5Abs2 (p : PreisangabeLageArt5Abs2) : Ergebnis :=
  if !p.nimmtAufPreiseBezug then .ja
  else if !p.steuernHinweisAngegeben || !p.versandkostenHinweisAngegeben then .nein
  else optionBoolZuErgebnis p.preiseKlarUndUnzweideutig

/-! ## Art. 2 Buchst. f und Art. 6: Kommerzielle Kommunikationen -/

/-- Einordnung einer Angabe oder Mitteilung im Hinblick auf Art. 2 Buchst. f. -/
inductive KommunikationsTypArt2f where
  /-- Absatz- oder Imageförderung eines Unternehmens, einer Organisation oder einer Person in
      Handel, Gewerbe, Handwerk oder reglementiertem Beruf. -/
  | absatzOderImageFoerderung
  /-- Negativausnahme 1 (Art. 2 Buchst. f Gedankenstrich 1): Bloße Zugangsangabe (z. B.
      Domain-Name oder E-Mail-Adresse). -/
  | blosseZugangsangabeDomainOderEMail
  /-- Negativausnahme 2 (Art. 2 Buchst. f Gedankenstrich 2): Unabhängige Angabe über Waren,
      Dienstleistungen oder Erscheinungsbild, insbesondere ohne finanzielle Gegenleistung
      (`unabhaengigUndOhneGegenleistung`). -/
  | unabhaengigeAngabe (unabhaengigUndOhneGegenleistung : Option Bool)
  /-- Nicht-wirtschaftliche private oder rein behördliche Äußerung ohne Förderungszweck. -/
  | keinFoerderungszweck
deriving DecidableEq, Repr

/-- Art. 2 Buchst. f: Handelt es sich um eine kommerzielle Kommunikation? -/
def istKommerzielleKommunikationArt2f : KommunikationsTypArt2f → Ergebnis
  | .absatzOderImageFoerderung => .ja
  | .blosseZugangsangabeDomainOderEMail => .nein
  | .unabhaengigeAngabe u => optionBoolNichtZuErgebnis u
  | .keinFoerderungszweck => .nein

/-- Sachverhalt zur Transparenzprüfung kommerzieller Kommunikationen nach Art. 6 Buchst. a–d. -/
structure WerbeTransparenzLageArt6 where
  /-- Kommunikationsart nach Art. 2 Buchst. f. -/
  typ : KommunikationsTypArt2f
  /-- Buchst. a: Klar als kommerzielle Kommunikation erkennbar? -/
  klarAlsKommerzielleKommunikationErkennbar : Option Bool
  /-- Buchst. b: Auftraggeber (natürliche oder juristische Person) klar identifizierbar? -/
  auftraggeberKlarIdentifizierbar : Option Bool
  /-- Buchst. c: Enthält die Kommunikation ein Angebot zur Verkaufsförderung (Preisnachlässe,
      Zugaben, Geschenke)? -/
  enthaeltVerkaufsfoerderung : Bool
  /-- Buchst. c: Verkaufsförderung klar erkennbar und Bedingungen leicht zugänglich, klar und
      unzweideutig angegeben? -/
  verkaufsfoerderungTransparenzErfuellt : Option Bool
  /-- Buchst. d: Enthält die Kommunikation ein Preisausschreiben oder Gewinnspiel
      (vgl. ErwG 16)? -/
  enthaeltPreisausschreibenOderGewinnspiel : Bool
  /-- Buchst. d: Preisausschreiben/Gewinnspiel klar erkennbar und Teilnahmebedingungen leicht
      zugänglich, klar und unzweideutig angegeben? -/
  gewinnspielTransparenzErfuellt : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Buchst. a–d: Genügt die kommerzielle Kommunikation den Transparenzpflichten?
    Liegt keine kommerzielle Kommunikation vor (Art. 2 Buchst. f), findet Art. 6 keine Anwendung
    (`.ja`, kein Verstoß gegen Art. 6). -/
def werbeTransparenzKonformArt6 (w : WerbeTransparenzLageArt6) : Ergebnis :=
  match istKommerzielleKommunikationArt2f w.typ with
  | .nein => .ja
  | .offen => .offen
  | .ja =>
    let buchstC : Ergebnis :=
      if w.enthaeltVerkaufsfoerderung then optionBoolZuErgebnis w.verkaufsfoerderungTransparenzErfuellt
      else .ja
    let buchstD : Ergebnis :=
      if w.enthaeltPreisausschreibenOderGewinnspiel then
        optionBoolZuErgebnis w.gewinnspielTransparenzErfuellt
      else .ja
    ergebnisUnd (optionBoolZuErgebnis w.klarAlsKommerzielleKommunikationErkennbar)
      (ergebnisUnd (optionBoolZuErgebnis w.auftraggeberKlarIdentifizierbar)
        (ergebnisUnd buchstC buchstD))

/-! ## Art. 7: Nicht angeforderte E-Mail-Werbung (Begleitpflichten unbeschadet ePrivacy Art. 13 & UGP Nr. 26) -/

/-- Empfängerkategorie für Art. 7 Abs. 1–2 und Art. 13 ePrivacy-RL:
    Art. 7 Abs. 1 schützt jeden „Nutzer“ (natürliche und juristische Personen), während Art. 7
    Abs. 2 („Robinson-Listen“) ausdrücklich nur „natürliche Personen“ erfasst! -/
inductive EmpfaengerArtEMail where
  | natuerlichePerson
  | juristischePerson
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung nicht angeforderter kommerzieller E-Mail-Kommunikation nach Art. 7
    Abs. 1–2 (unbeschadet RL 97/7/EG, RL 97/66/EG → über Art. 19 Satz 2 RL 2002/58/EG umgeleitet
    auf Art. 13 ePrivacy-RL) sowie Anhang I Nr. 26 UGP-RL. -/
structure UnaufgeforderteEMailLageArt7 where
  /-- Natürliche oder juristische Person als Empfänger. -/
  empfaenger : EmpfaengerArtEMail
  /-- Lässt der maßgebliche Mitgliedstaat unaufgeforderte E-Mail-Werbung in dieser Konstellation
      ohne vorherige Einwilligung überhaupt zu (vgl. Anhang Gedankenstrich 8: Ausnahme vom
      Herkunftslandprinzip; bei natürlichen Personen seit Art. 13 Abs. 1–2 ePrivacy-RL nur noch im
      Rahmen des Bestandskunden-Soft-Opt-in unionsrechtskonform)? -/
  mitgliedstaatLaesstOhneOptInZu : Bool
  /-- Liegt eine vorherige Einwilligung (Opt-in) oder ein zulässiger Bestandskunden-Ausnahmefall
      (Art. 13 Abs. 2 ePrivacy-RL) vor? -/
  einwilligungOderBestandskundeEPrivacy : Bool
  /-- Art. 7 Abs. 1: Ist die kommerzielle Kommunikation bereits bei Eingang beim Nutzer klar und
      unzweideutig als solche erkennbar? -/
  beiEingangKlarUndUnzweideutigErkennbar : Option Bool
  /-- Art. 7 Abs. 2: Konsultiert der Anbieter regelmäßig Robinson-Listen und beachtet Einträge? -/
  robinsonListenRegelmaessigKonsultiertUndBeachtet : Option Bool
  /-- Anhang I Nr. 26 UGP-RL (B2C): Handelt es sich um ein hartnäckiges und unerwünschtes
      Ansprechen? -/
  hartnaeckigUndUnerwuenschtUgpNr26 : Option Bool
  /-- Anhang I Nr. 26 UGP-RL Ausnahme: Nach nationalem Recht gerechtfertigt zur Durchsetzung einer
      vertraglichen Verpflichtung? -/
  gerechtfertigtZurVertragsdurchsetzung : Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1: Ist die Kennzeichnungspflicht bei Eingang erfüllt?
    Gilt für natürliche UND juristische Personen, sofern der MS unaufgeforderte E-Mail-Werbung
    zulässt. -/
def kennzeichnungBeiEingangKonformArt7Abs1 (e : UnaufgeforderteEMailLageArt7) : Ergebnis :=
  if !e.mitgliedstaatLaesstOhneOptInZu then .ja
  else optionBoolZuErgebnis e.beiEingangKlarUndUnzweideutigErkennbar

/-- Art. 7 Abs. 2: Besteht eine Robinson-Listen-Pflicht nach dem Wortlaut von Art. 7 Abs. 2?
    Nur für **natürliche Personen**! Juristische Personen fallen nicht unter den Wortlaut
    „in die sich natürliche Personen eintragen können“. -/
def robinsonListenPflichtGiltArt7Abs2 (e : UnaufgeforderteEMailLageArt7) : Bool :=
  e.empfaenger == .natuerlichePerson

/-- Art. 7 Abs. 1–2 Begleitpflichten (Kennzeichnung bei Eingang + regelmäßige Robinson-Listen-
    Konsultation für natürliche Personen):
    **Wichtig (ErwG 30 und Unbeschadet-Vorbehalt in Art. 7 Abs. 2):** Die Erfüllung dieser
    Begleitpflichten begründet **niemals** eine eigenständige Erlaubnis für unaufgeforderte
    E-Mail-Werbung! Art. 7 Abs. 1 setzt eine anderweitige Zulassung voraus, Art. 7 Abs. 2 gilt
    ausdrücklich „unbeschadet der Richtlinien 97/7/EG und 97/66/EG“ (heute Art. 13 ePrivacy-RL
    2002/58/EG über Art. 19 Satz 2 RL 2002/58/EG), und ErwG 30 klärt, dass die Zustimmungsfrage
    nicht Gegenstand der E-Commerce-RL ist. -/
def begleitpflichtenArt7Abs1Und2Erfuellt (e : UnaufgeforderteEMailLageArt7) : Ergebnis :=
  let robinsonOk : Ergebnis :=
    if robinsonListenPflichtGiltArt7Abs2 e then
      optionBoolZuErgebnis e.robinsonListenRegelmaessigKonsultiertUndBeachtet
    else .ja
  ergebnisUnd (kennzeichnungBeiEingangKonformArt7Abs1 e) robinsonOk

/-- Materielle Gesamtzulässigkeit einer nicht angeforderten Werbe-E-Mail unter kumulativer
    Beachtung des vorrangigen Zustimmungsregimes (Art. 13 RL 2002/58/EG, über Art. 19 Satz 2
    RL 2002/58/EG Gegenstand des Unbeschadet-Vorbehalts in Art. 7 Abs. 2 und ErwG 30) **und**
    der Eingangskennzeichnung nach Art. 7 Abs. 1:
    * **Natürliche Personen:** Ohne Einwilligung oder zulässiges Bestandskunden-Soft-Opt-in
      (Art. 13 Abs. 1–2 ePrivacy-RL) stets unzulässig (`.nein`), auch wenn Art.-7-Begleitpflichten
      erfüllt wären.
    * **Juristische Personen:** Sofern der Mitgliedstaat E-Mail-Werbung gegenüber juristischen
      Personen ohne Opt-in zulässt (Art. 13 Abs. 5 ePrivacy-RL), richtet sich die Konformität nach
      der Eingangskennzeichnung (Art. 7 Abs. 1); andernfalls ist Einwilligung erforderlich. -/
def unaufgeforderteEMailZulaessigMitEPrivacy (e : UnaufgeforderteEMailLageArt7) : Ergebnis :=
  match e.empfaenger with
  | .natuerlichePerson =>
    if !e.einwilligungOderBestandskundeEPrivacy then .nein
    else optionBoolZuErgebnis e.beiEingangKlarUndUnzweideutigErkennbar
  | .juristischePerson =>
    if !e.mitgliedstaatLaesstOhneOptInZu && !e.einwilligungOderBestandskundeEPrivacy then .nein
    else optionBoolZuErgebnis e.beiEingangKlarUndUnzweideutigErkennbar

/-- Cross-Act-Prüfung zu **Anhang I Nr. 26 UGP-RL (`02005L0029-20260927`)**:
    Ist die E-Mail-Werbung an einen Verbraucher (natürliche Person) eine per se unlautere
    aggressive Geschäftspraktik nach Anhang I Nr. 26 UGP-RL?
    (Vorbehaltlich der Rechtfertigung zur Durchsetzung einer vertraglichen Verpflichtung.) -/
def istPerSeUnlauterUgpAnhangINr26 (e : UnaufgeforderteEMailLageArt7) : Ergebnis :=
  match e.empfaenger with
  | .juristischePerson => .nein
  | .natuerlichePerson =>
    if e.gerechtfertigtZurVertragsdurchsetzung then .nein
    else optionBoolZuErgebnis e.hartnaeckigUndUnerwuenschtUgpNr26

/-! ## Art. 8: Reglementierte Berufe -/

/-- Sachverhalt zur Zulässigkeit kommerzieller Kommunikation eines Angehörigen eines
    reglementierten Berufs nach Art. 8 Abs. 1. -/
structure ReglementierterBerufWerbungArt8 where
  /-- Handelt es sich um einen reglementierten Beruf i. S. d. Art. 2 Buchst. g (heute
      RL 2005/36/EG)? -/
  istReglementierterBeruf : Bool
  /-- Wahrung von Unabhängigkeit, Würde und Ehre des Berufs? -/
  unabhaengigkeitWuerdeEhreGewahrt : Option Bool
  /-- Wahrung des Berufsgeheimnisses? -/
  berufsgeheimnisGewahrt : Option Bool
  /-- Lauteres Verhalten gegenüber Kunden und Berufskollegen? -/
  lauteresVerhaltenGewahrt : Option Bool
  /-- Sieht das nationale Recht ein pauschales Totalverbot jeder kommerziellen Online-Kommunikation
      für den reglementierten Beruf vor (unvereinbar mit dem grundsätzlichen Gestattungsgebot des
      **Art. 8 Abs. 1 RL 2000/31/EG**, „gestattet ist, soweit die berufsrechtlichen Regeln …
      eingehalten werden“; rechtsvergleichende Parallele zu Art. 24 Abs. 1 Dienstleistungs-RL
      2006/123/EG: EuGH Rs. C-119/09 *Société fiduciaire*)? -/
  nationalesPauschalesTotalverbot : Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1: Muss die kommerzielle Kommunikation eines Angehörigen eines reglementierten
    Berufs gestattet sein? -/
def kommerzielleKommunikationGestattetArt8 (r : ReglementierterBerufWerbungArt8) : Ergebnis :=
  if !r.istReglementierterBeruf then .ja
  else
    ergebnisUnd (optionBoolZuErgebnis r.unabhaengigkeitWuerdeEhreGewahrt)
      (ergebnisUnd (optionBoolZuErgebnis r.berufsgeheimnisGewahrt)
        (optionBoolZuErgebnis r.lauteresVerhaltenGewahrt))

/-- Art. 8 Abs. 1 RL 2000/31/EG: Verstößt ein pauschales nationales Totalverbot kommerzieller
    Online-Kommunikation für reglementierte Berufe unmittelbar gegen das Gestattungsgebot des
    Art. 8 Abs. 1 („gestattet ist, soweit die berufsrechtlichen Regeln … eingehalten werden“)?
    (Rechtsvergleichende Parallele zu Art. 24 Abs. 1 Dienstleistungs-RL 2006/123/EG: EuGH
    Rs. C-119/09 *Société fiduciaire*, die nicht Art. 8 RL 2000/31/EG auslegt.) -/
def pauschalesBerufsWerbeverbotUnzulaessigArt8 (r : ReglementierterBerufWerbungArt8) : Ergebnis :=
  if r.istReglementierterBeruf && r.nationalesPauschalesTotalverbot then .ja else .nein

/-! ## Cross-Act-Brücke zu `EuLawLean.Verbandsklagen` Anhang I Nr. `(6)` -/

/-- Kernartikel der E-Commerce-Richtlinie im Hinblick auf ihre Einbeziehung in Anhang I Nr. `(6)`
    der Verbandsklagen-RL (EU) 2020/1828 (`02020L1828-20260802`). -/
inductive ECommerceArtikelGruppe where
  | art3Herkunftsland
  | art4Zulassungsfreiheit
  | art5ImpressumUndPreise
  | art6WerbeTransparenz
  | art7UnaufgeforderteEMail
  | art8ReglementierteBerufe
  | art9ElektronischeVertraege
  | art10VorvertraglicheInfosUndAGB
  | art11Bestellvorgang
deriving DecidableEq, Repr

/-- Anhang I Nr. `(6)` RL (EU) 2020/1828 (`02020L1828-20260802`):
    Erfasst sind ausdrücklich **Art. 5 bis 7 sowie Art. 10 und 11** RL 2000/31/EG — **nicht**
    jedoch Art. 3, 4, 8 oder 9! -/
def vonVerbandsklagenAnhangINr6Erfasst : ECommerceArtikelGruppe → Bool
  | .art5ImpressumUndPreise => true
  | .art6WerbeTransparenz => true
  | .art7UnaufgeforderteEMail => true
  | .art10VorvertraglicheInfosUndAGB => true
  | .art11Bestellvorgang => true
  | .art3Herkunftsland => false
  | .art4Zulassungsfreiheit => false
  | .art8ReglementierteBerufe => false
  | .art9ElektronischeVertraege => false

/-- Kopplung mit `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2`:
    Setzt den Anwendungsbereich einer Verbandsklage wegen eines E-Commerce-RL-Verstoßes
    zusammen (Anhang I Nr. `(6)` gilt nur für Art. 5–7, 10 und 11). -/
def verbandsklageFuerECommerceArtikelEroeffnet
    (art : ECommerceArtikelGruppe)
    (kollektivInteressenBetroffen : Option Bool)
    (gegenUnternehmer : Option Bool)
    (verstossZeitstatus : Verbandsklagen.VerstossZeitstatus) : Ergebnis :=
  Verbandsklagen.anwendungsbereichEroeffnetArt2 {
    verstossDurchUnternehmer := gegenUnternehmer
    normInAnhangI := vonVerbandsklagenAnhangINr6Erfasst art
    kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivInteressenBetroffen
    zeitstatus := verstossZeitstatus
    nationaleAusdehnungErwG18 := false
  }

/-! ## Beispiele und Beweise -/

/-- Beispiel: Vollständiges Impressum mit E-Mail, zügig beantworteter elektronischer Anfragemaske
    und nicht-elektronischem Kommunikationsweg auf Verlangen eines Nutzers ohne Internetzugang,
    aber ohne Telefonnummer (Konstellation EuGH Rs. C-298/07
    *deutsche internet versicherung AG*). -/
def beispielImpressumOhneTelefonC298_07 : ImpressumLageArt5Abs1 where
  leichtUnmittelbarStaendigVerfuegbar := some true
  nameAngegeben := true
  geographischeAnschriftAngegeben := true
  kontakt := {
    emailAdresseAngegeben := true
    telefonNummerAngegeben := false
    andererSchnellerDirekterWeg := some true
    nichtElektronischerWegAufVerlangen := some true
  }
  inRegisterEingetragen := true
  registerUndNummerAngegeben := true
  zulassungErforderlich := false
  aufsichtsbehoerdeAngegeben := false
  istReglementierterBeruf := false
  berufsrechtlicheAngabenVollstaendig := false
  mehrwertsteuerpflichtig := true
  ustIdNrAngegeben := true

/-- Beispiel: Impressum nur mit E-Mail-Adresse (kein zweiter Kommunikationsweg, kein
    nicht-elektronischer Weg auf Verlangen). -/
def beispielImpressumNurEMail : ImpressumLageArt5Abs1 :=
  { beispielImpressumOhneTelefonC298_07 with
      kontakt := {
        emailAdresseAngegeben := true
        telefonNummerAngegeben := false
        andererSchnellerDirekterWeg := some false
        nichtElektronischerWegAufVerlangen := some false
      } }

/-- Art. 4 Abs. 1–2 und ErwG 28: Spezielle Online-Zulassungspflicht ist unzulässig; allgemeine
    Gewerbezulassung, Telekommunikationsgenehmigung, physische Postdienste und freiwillige
    Akkreditierung sind zulässig. -/
theorem art4_zulassungsfreiheit_und_ausnahmen :
    verstoesstGegenZulassungsfreiheitArt4 .speziellUndAusschliesslichOnline = .ja ∧
    verstoesstGegenZulassungsfreiheitArt4 .allgemeinNichtSpeziellOnline = .nein ∧
    verstoesstGegenZulassungsfreiheitArt4 .telekommunikationsGenehmigung = .nein ∧
    verstoesstGegenZulassungsfreiheitArt4 .physischerPostdienstErwg28 = .nein ∧
    verstoesstGegenZulassungsfreiheitArt4 .freiwilligeAkkreditierungErwg28 = .nein := by
  decide

/-- Art. 5 Abs. 1 Buchst. c im Lichte der verbindlichen EuGH-Rechtsprechung Rs. C-298/07
    (*Bundesverband der Verbraucherzentralen / deutsche internet versicherung AG*, Tenor) samt
    Text-vs.-EuGH-Divergenznachweis:
    * **Nur E-Mail-Adresse** ohne zweiten Weg: unter dem verbindlichen Maßstab
      (`impressumKonformArt5Abs1`) unzureichend (`.nein`), während die verworfene isolierte
      Wortlautlesart (`impressumKonformArt5Abs1VerworfenNurEMail`) `.ja` geliefert hätte!
    * **E-Mail + zügige Anfragemaske + nicht-elektronischer Weg auf Verlangen, ohne Telefon
      (C-298/07-Fall)**: unter `impressumKonformArt5Abs1` ausreichend (`.ja`), unter der
      verworfenen nationalen Telefonpflicht (`...VerworfenZwingendTelefon`) hingegen `.nein`!
    * **Fehlender nicht-elektronischer Weg auf Verlangen** (bei sonst vorhandener Anfragemaske
      ohne Telefon): nach EuGH C-298/07 unzureichend (`.nein`).
    * **E-Mail + Telefonnummer**: unmittelbar ausreichend (`.ja`).
    * **Fehlende E-Mail-Adresse** oder fehlende USt-IdNr. bei USt-Pflicht: `.nein`.
    * **Ungeklärte Effizienz des zweiten Weges oder ungeklärter nicht-elektronischer Weg**:
      ehrlich `.offen`. -/
theorem art5_1c_eugh_c298_07_text_vs_eugh_abgrenzung :
    -- Nur E-Mail (Text-vs.-EuGH-Spannung):
    impressumKonformArt5Abs1 beispielImpressumNurEMail = .nein ∧
    impressumKonformArt5Abs1VerworfenNurEMail beispielImpressumNurEMail = .ja ∧
    impressumKonformArt5Abs1VerworfenZwingendTelefon beispielImpressumNurEMail = .nein ∧
    -- E-Mail + zügige Anfragemaske + nicht-elektronischer Weg auf Verlangen, ohne Telefon (C-298/07):
    impressumKonformArt5Abs1 beispielImpressumOhneTelefonC298_07 = .ja ∧
    impressumKonformArt5Abs1VerworfenZwingendTelefon beispielImpressumOhneTelefonC298_07 = .nein ∧
    -- Fehlender nicht-elektronischer Weg auf Verlangen (C-298/07 Teil ii) -> .nein:
    impressumKonformArt5Abs1
      { beispielImpressumOhneTelefonC298_07 with
          kontakt := ⟨true, false, some true, some false⟩ } = .nein ∧
    -- E-Mail + Telefonnummer -> unmittelbar .ja:
    impressumKonformArt5Abs1
      { beispielImpressumOhneTelefonC298_07 with
          kontakt := ⟨true, true, some false, some false⟩ } = .ja ∧
    -- Fehlende E-Mail-Adresse stets .nein:
    impressumKonformArt5Abs1
      { beispielImpressumOhneTelefonC298_07 with
          kontakt := ⟨false, true, some true, some true⟩ } = .nein ∧
    -- Fehlende USt-IdNr. bei USt-Pflicht -> .nein; ungeklärte Bewertung -> .offen:
    impressumKonformArt5Abs1
      { beispielImpressumOhneTelefonC298_07 with ustIdNrAngegeben := false } = .nein ∧
    impressumKonformArt5Abs1
      { beispielImpressumOhneTelefonC298_07 with
          kontakt := ⟨true, false, none, some true⟩ } = .offen ∧
    impressumKonformArt5Abs1
      { beispielImpressumOhneTelefonC298_07 with
          kontakt := ⟨true, false, some true, none⟩ } = .offen := by
  decide

/-- Art. 5 Abs. 2: Preisangaben müssen klar/unzweideutig sein und Steuern sowie Versandkosten
    ausweisen; fehlt einer der beiden Hinweise, liegt ein Verstoß (`.nein`) vor. -/
theorem art5_2_preisangaben_steuern_und_versandkosten :
    preisangabeKonformArt5Abs2 ⟨false, none, false, false⟩ = .ja ∧
    preisangabeKonformArt5Abs2 ⟨true, some true, true, true⟩ = .ja ∧
    preisangabeKonformArt5Abs2 ⟨true, some true, true, false⟩ = .nein ∧
    preisangabeKonformArt5Abs2 ⟨true, some true, false, true⟩ = .nein ∧
    preisangabeKonformArt5Abs2 ⟨true, none, true, true⟩ = .offen := by
  decide

/-- Art. 2 Buchst. f und Art. 6:
    * Bloße Domain/E-Mail-Angaben und unabhängige unentgeltliche Angaben sind keine kommerzielle
      Kommunikation.
    * Absatzförderung mit Verkaufsförderung oder Gewinnspiel erfordert kumulativ Erkennbarkeit,
      Auftraggeber-Identifikation sowie klare Bedingungen. -/
theorem art2f_und_art6_kommerzielle_kommunikation :
    let basisWerbung : WerbeTransparenzLageArt6 := {
      typ := .absatzOderImageFoerderung
      klarAlsKommerzielleKommunikationErkennbar := some true
      auftraggeberKlarIdentifizierbar := some true
      enthaeltVerkaufsfoerderung := true
      verkaufsfoerderungTransparenzErfuellt := some true
      enthaeltPreisausschreibenOderGewinnspiel := true
      gewinnspielTransparenzErfuellt := some true
    }
    istKommerzielleKommunikationArt2f .blosseZugangsangabeDomainOderEMail = .nein ∧
    istKommerzielleKommunikationArt2f (.unabhaengigeAngabe (some true)) = .nein ∧
    istKommerzielleKommunikationArt2f (.unabhaengigeAngabe none) = .offen ∧
    werbeTransparenzKonformArt6 basisWerbung = .ja ∧
    werbeTransparenzKonformArt6
      { basisWerbung with auftraggeberKlarIdentifizierbar := some false } = .nein ∧
    werbeTransparenzKonformArt6
      { basisWerbung with gewinnspielTransparenzErfuellt := some false } = .nein ∧
    werbeTransparenzKonformArt6
      { basisWerbung with verkaufsfoerderungTransparenzErfuellt := none } = .offen ∧
    werbeTransparenzKonformArt6
      { basisWerbung with
          typ := .blosseZugangsangabeDomainOderEMail
          klarAlsKommerzielleKommunikationErkennbar := some false } = .ja := by
  decide

/-- Art. 7 Abs. 1–2 RL 2000/31/EG (Begleitpflichten streng unbeschadet Art. 13 ePrivacy-RL und
    Anhang I Nr. 26 UGP-RL):
    * **Keine eigenständige Erlaubnis durch Art. 7 (ErwG 30 & Unbeschadet-Vorbehalt):** Selbst wenn
      Kennzeichnung bei Eingang (Art. 7 Abs. 1) und Robinson-Listen-Konsultation (Art. 7 Abs. 2)
      erfüllt sind (`begleitpflichtenArt7Abs1Und2Erfuellt = .ja`), ist eine unaufgeforderte
      Werbe-E-Mail an eine **natürliche Person** ohne Einwilligung / Bestandskunden-Ausnahme
      (Art. 13 Abs. 1–2 RL 2002/58/EG) unzulässig (`unaufgeforderteEMailZulaessigMitEPrivacy =
      .nein`)!
    * **Persönliche Asymmetrie in Art. 7 Abs. 2:** Robinson-Listen nach Art. 7 Abs. 2 erfassen
      nur **natürliche Personen** (`true`), nicht juristische Personen (`false`), während Art. 7
      Abs. 1 (Erkennbarkeit bei Eingang) für beide gilt.
    * **UGP Anhang I Nr. 26:** Hartnäckiges unerwünschtes E-Mail-Ansprechen an Verbraucher ist
      per se unlauter (`.ja`), außer bei Rechtfertigung zur Vertragsdurchsetzung (`.nein`). -/
theorem art7_begleitpflichten_unbeschadet_eprivacy_und_ugp_nr26 :
    let mailNatuerlichOhneOptIn : UnaufgeforderteEMailLageArt7 := {
      empfaenger := .natuerlichePerson
      mitgliedstaatLaesstOhneOptInZu := true
      einwilligungOderBestandskundeEPrivacy := false
      beiEingangKlarUndUnzweideutigErkennbar := some true
      robinsonListenRegelmaessigKonsultiertUndBeachtet := some true
      hartnaeckigUndUnerwuenschtUgpNr26 := some true
      gerechtfertigtZurVertragsdurchsetzung := false
    }
    let mailJuristisch : UnaufgeforderteEMailLageArt7 :=
      { mailNatuerlichOhneOptIn with empfaenger := .juristischePerson }
    -- Erfüllte Begleitpflichten nach Art. 7 Abs. 1–2 legitimieren ohne ePrivacy-Einwilligung
    -- niemals unaufgeforderte E-Mail-Werbung an natürliche Personen:
    begleitpflichtenArt7Abs1Und2Erfuellt mailNatuerlichOhneOptIn = .ja ∧
    unaufgeforderteEMailZulaessigMitEPrivacy mailNatuerlichOhneOptIn = .nein ∧
    -- Bei Bestandskunden-Soft-Opt-in / Einwilligung + Kennzeichnung: zulässig:
    unaufgeforderteEMailZulaessigMitEPrivacy
      { mailNatuerlichOhneOptIn with einwilligungOderBestandskundeEPrivacy := true } = .ja ∧
    -- Persönliche Asymmetrie: Robinson-Listen nur für natürliche Personen, nicht für B2B:
    robinsonListenPflichtGiltArt7Abs2 mailNatuerlichOhneOptIn = true ∧
    robinsonListenPflichtGiltArt7Abs2 mailJuristisch = false ∧
    -- Art. 7 Abs. 1 gilt auch für juristische Personen (fehlende Kennzeichnung -> .nein):
    kennzeichnungBeiEingangKonformArt7Abs1
      { mailJuristisch with beiEingangKlarUndUnzweideutigErkennbar := some false } = .nein ∧
    -- UGP Anhang I Nr. 26:
    istPerSeUnlauterUgpAnhangINr26 mailNatuerlichOhneOptIn = .ja ∧
    istPerSeUnlauterUgpAnhangINr26
      { mailNatuerlichOhneOptIn with gerechtfertigtZurVertragsdurchsetzung := true } = .nein ∧
    istPerSeUnlauterUgpAnhangINr26 mailJuristisch = .nein := by
  decide

/-- Art. 7 Abs. 2 / ErwG 30 Allgemeinsatz: Für eine natürliche Person ist eine nicht angeforderte
    Werbe-E-Mail ohne Einwilligung bzw. Bestandskunden-Ausnahme (Art. 13 Abs. 1–2 ePrivacy-RL)
    unter `unaufgeforderteEMailZulaessigMitEPrivacy` unabhängig von Robinson-Listen oder
    Kennzeichnung stets `.nein`. -/
theorem art7_ohne_eprivacy_einwilligung_nie_zulaessig_fuer_natuerliche_person
    (e : UnaufgeforderteEMailLageArt7)
    (hNat : e.empfaenger = .natuerlichePerson)
    (hKeinOptIn : e.einwilligungOderBestandskundeEPrivacy = false) :
    unaufgeforderteEMailZulaessigMitEPrivacy e = .nein := by
  simp [unaufgeforderteEMailZulaessigMitEPrivacy, hNat, hKeinOptIn]

/-- Art. 8 Abs. 1 RL 2000/31/EG: Angehörige reglementierter Berufe dürfen kommerziell
    kommunizieren, soweit die berufsrechtlichen Regeln gewahrt sind; ein pauschales nationales
    Totalverbot verstößt unmittelbar gegen das Gestattungsgebot des Art. 8 Abs. 1 (als
    rechtsvergleichende Parallele zu Art. 24 Abs. 1 Dienstleistungs-RL 2006/123/EG vgl. EuGH
    Rs. C-119/09 *Société fiduciaire*). -/
theorem art8_reglementierte_berufe_und_totalverbot :
    let berufsWerbungOk : ReglementierterBerufWerbungArt8 := {
      istReglementierterBeruf := true
      unabhaengigkeitWuerdeEhreGewahrt := some true
      berufsgeheimnisGewahrt := some true
      lauteresVerhaltenGewahrt := some true
      nationalesPauschalesTotalverbot := false
    }
    kommerzielleKommunikationGestattetArt8 berufsWerbungOk = .ja ∧
    kommerzielleKommunikationGestattetArt8
      { berufsWerbungOk with berufsgeheimnisGewahrt := some false } = .nein ∧
    kommerzielleKommunikationGestattetArt8
      { berufsWerbungOk with unabhaengigkeitWuerdeEhreGewahrt := none } = .offen ∧
    pauschalesBerufsWerbeverbotUnzulaessigArt8
      { berufsWerbungOk with nationalesPauschalesTotalverbot := true } = .ja ∧
    pauschalesBerufsWerbeverbotUnzulaessigArt8 berufsWerbungOk = .nein := by
  decide

/-- Cross-Act-Brücke zu `EuLawLean.Verbandsklagen` Anhang I Nr. `(6)`:
    Verbandsklagen nach RL (EU) 2020/1828 sind für **Art. 5, 6, 7, 10 und 11** RL 2000/31/EG
    eröffnet, nicht jedoch für Art. 8 (reglementierte Berufe) oder Art. 9 (elektronische
    Verträge). -/
theorem verbandsklagen_anhangI_nr6_art5_bis_7_und_10_11 :
    verbandsklageFuerECommerceArtikelEroeffnet .art5ImpressumUndPreise
      (some true) (some true) .fortdauernd = .ja ∧
    verbandsklageFuerECommerceArtikelEroeffnet .art6WerbeTransparenz
      (some true) (some true) .fortdauernd = .ja ∧
    verbandsklageFuerECommerceArtikelEroeffnet .art7UnaufgeforderteEMail
      (some true) (some true) .fortdauernd = .ja ∧
    verbandsklageFuerECommerceArtikelEroeffnet .art10VorvertraglicheInfosUndAGB
      (some true) (some true) .fortdauernd = .ja ∧
    verbandsklageFuerECommerceArtikelEroeffnet .art11Bestellvorgang
      (some true) (some true) .fortdauernd = .ja ∧
    verbandsklageFuerECommerceArtikelEroeffnet .art8ReglementierteBerufe
      (some true) (some true) .fortdauernd = .nein ∧
    verbandsklageFuerECommerceArtikelEroeffnet .art9ElektronischeVertraege
      (some true) (some true) .fortdauernd = .nein := by
  decide

end EuLawLean.ECommerce
