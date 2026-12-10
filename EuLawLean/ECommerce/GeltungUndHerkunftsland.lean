import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.RomI.GeltungUndRechtswahl
import EuLawLean.RomI.SchutzvertraegeUndEingriff
import EuLawLean.Verbraucherrechte.GeltungUndInformation

/-!
# E-Commerce-Richtlinie: Geltungsbereich, Niederlassung, Herkunftslandprinzip und Abweichungsverfahren (Art. 1–3, Anhang RL 2000/31/EG)

Rechtsakt: Richtlinie 2000/31/EG des Europäischen Parlaments und des Rates vom 8. Juni 2000
über bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des
elektronischen Geschäftsverkehrs, im Binnenmarkt („Richtlinie über den elektronischen
Geschäftsverkehr“).

Fassungen und Zitierkonvention:
* **Alle operativen Artikel und der Anhang** werden streng nach der konsolidierten
  Post-DSA-Fassung vom **17. 2. 2024** (`02000L0031-20240217`, geändert durch Art. 89 VO (EU)
  2022/2065 — Streichung der Art. 12–15) zitiert.
* **Sämtliche Erwägungsgründe (`ErwG`)** werden ausschließlich nach der Amtsblatt-Erstfassung
  ABl. L 178 vom 17. 7. 2000, S. 1 (`32000L0031`) zitiert, da die konsolidierte Fassung keine
  Präambel enthält.

Modelliert:
* **Art. 1 Abs. 1–6 und ErwG 16, 58:** Zielsetzung, Ergänzungsverhältnis zum übrigen Unionsrecht
  (Abs. 3), IPR- und Zuständigkeitsvorbehalt (Abs. 4), sämtliche Bereichsausnahmen des Abs. 5
  (Besteuerung, Datenschutz nach RL 95/46/EG und RL 97/66/EG — heute DSGVO VO (EU) 2016/679
  und ePrivacy-RL 2002/58/EG —, Kartellrecht, Notare mit unmittelbarer und besonderer Verbindung
  zur Ausübung öffentlicher Befugnisse, gerichtliche Prozessvertretung sowie Glücksspiele mit
  geldwertem Einsatz, einschließlich der **Gegenausnahme nach ErwG 16** für verkaufsfördernde
  Preisausschreiben und Gewinnspiele ohne eigenständigen Geldeinsatz, die Art. 6 Buchst. d
  unterfallen) sowie kulturelle und sprachliche Vielfalt (Abs. 6).
* **Art. 2 Buchst. a–e und h sowie ErwG 17–19:** Begriff des Dienstes der Informationsgesellschaft
  (Verweis auf Art. 1 Nr. 2 RL 98/34/EG i. d. F. RL 98/48/EG, heute Art. 1 Abs. 1 Buchst. b
  RL (EU) 2015/1535: wirtschaftliche Tätigkeit in der Regel gegen Entgelt, Fernabsatz,
  elektronisch, auf individuellen Abruf; Abgrenzung zu Rundfunk, Offline-Tätigkeiten, rein
  privater E-Mail und Arbeitsverhältnissen), **Niederlassung** (Art. 2 Buchst. c i. V. m. ErwG 19:
  tatsächliche Ausübung einer Wirtschaftstätigkeit mittels fester Einrichtung auf unbestimmte Zeit;
  bloße Server- und Technikpräsenz oder bloße Abrufbarkeit einer Website begründen keine Niederlassung;
  Schwerpunktregel bei Mehrfachniederlassung; Ausschluss von Drittlandsanbietern nach ErwG 58),
  **Verbraucherbegriff** (Art. 2 Buchst. e) mit direkter **Dual-Use-Brücke** zu
  `EuLawLean.Verbraucherrechte.istVerbraucher` (`LesartDualUse.gruberGeringfuegig` vs.
  `LesartDualUse.erwg17NichtUeberwiegend`) sowie der **koordinierte Bereich** (Art. 2 Buchst. h
  Ziff. i und ii: Online-Aufnahme- und -Ausübungsanforderungen vs. Waren als solche,
  Warenlieferung und Offline-Dienste).
* **Art. 3 Abs. 1–3, Anhang (8 Ausnahmebereiche) sowie ErwG 23, 55–57:**
  Herkunftslandprinzip (Aufsichtspflicht des Niederlassungsstaats nach Abs. 1 und
  Beschränkungsverbot des Bestimmungsstaats nach Abs. 2; unmittelbar verbindliche sachrechtliche
  Korrekturwirkung nach EuGH *eDate Advertising*, verb. Rs. C-509/09 & C-161/10 Tenor Nr. 2),
  vollständiger Katalog der acht Ausnahmen im Anhang nach Art. 3 Abs. 3 (die **sowohl Abs. 1 als
  auch Abs. 2** ausschließen), Umgehungs- und Missbrauchsvorbehalt nach ErwG 57 sowie **direkte
  Cross-Act-Brücke zu `EuLawLean.RomI`** (Anhang Gedankenstrich 5 „Freiheit der Rechtswahl“ ↔
  Art. 3 Rom-I-VO; Anhang Gedankenstrich 6 „vertragliche Schuldverhältnisse in bezug auf
  Verbraucherverträge“ — Sprachfassungshinweis: die englische ABl.- und Konsolidierungsfassung
  druckt wörtlich den Tippfehler `"contractual obligations concerning consumer contacts"` statt
  `"consumer contracts"`, vgl. EN ErwG 55, DE „Verbraucherverträge“, FR „contrats conclus par les
  consommateurs“ — ↔ Art. 6 Abs. 1–2 Rom-I-VO samt Günstigkeitsvergleich).
* **Art. 3 Abs. 4–6:** Streng kumulative materielle und verfahrensrechtliche Voraussetzungen für
  Abweichungen des Bestimmungsmitgliedstaats (Schutzzielkatalog Buchst. a Ziff. i, konkreter
  Dienst und Beeinträchtigung oder ernsthafte und schwerwiegende Gefahr Ziff. ii,
  Verhältnismäßigkeit Ziff. iii; vorherige Aufforderung an den Herkunftsmitgliedstaat und
  Unterrichtung von Kommission und Herkunftsmitgliedstaat nach Buchst. b; Privilegierung von
  Gerichts- und strafrechtlichen Ermittlungsverfahren; Dringlichkeitsabweichung nach Abs. 5 mit
  unverzüglicher Ex-post-Mitteilung samt Dringlichkeitsbegründung; nicht-konstitutive
  Kommissionsprüfung und Einstellungsaufforderung nach Abs. 6 — „Unbeschadet der Möglichkeit des
  Mitgliedstaates, die betreffenden Maßnahmen durchzuführen“) unter unmittelbarer Umsetzung der
  verbindlichen Rechtsprechung des **EuGH (Große Kammer), Rs. C-376/22 (*Google Ireland, Meta
  Platforms Ireland, TikTok*)**, bestätigt durch verb. Rs. C-662/22 & C-667/22 vom 30. 5. 2024,
  zur Unzulässigkeit generell-abstrakter nationaler Plattformgesetze unter Art. 3 Abs. 4.

Lesarten (offene Auslegungsfragen im Normtext):
* `LesartDualUseECommerce`: Da Art. 2 Buchst. e RL 2000/31/EG keinen Dual-Use-Erwägungsgrund wie
  ErwG 17 RL 2011/83/EU enthält, werden beide Auslegungslinien — `.gruberGeringfuegig` (EuGH
  Rs. C-464/01 *Gruber*) und `.nichtUeberwiegendAnalogErwg17` (Übertragung von ErwG 17
  RL 2011/83/EU / EuGH Rs. C-570/21 *YYY*) — nebeneinander modelliert.
* `LesartVerbraucherVertragAnhang`: Reichweite von Anhang Gedankenstrich 6 („vertragliche
  Schuldverhältnisse in bezug auf Verbraucherverträge“; EN-Textbefund: Tippfehler
  `"consumer contacts"` statt `"consumer contracts"`, vgl. EN ErwG 55, DE „Verbraucherverträge“,
  FR „contrats conclus par les consommateurs“) bei vorvertraglichen Informationen über wesentliche
  Vertragsmerkmale: `.weitMitErwg56` (ErwG 56: umfasst auch kaufentscheidende vorvertragliche
  Informationen über wesentliche Vertragselemente) vs. `.engNurVertragspflichten` (strenger
  Wortlaut des Anhangs, der nur vertragliche Schuldverhältnisse nennt).

Hinweis zu EuGH-geklärten Fragen (keine gleichrangigen Lesarten):
* **Art. 1 Abs. 4 / Art. 3 Abs. 2 (IPR-Verhältnis):** Durch EuGH *eDate Advertising* (verb.
  Rs. C-509/09 & C-161/10, Tenor Nr. 2) verbindlich geklärt — Art. 3 Abs. 2 ist keine
  IPR-Kollisionsnorm, wirkt aber unmittelbar als sachrechtliches Korrektiv (`Günstigkeitsvergleich`)
  in `herkunftslandFreiverkehrSperrtArt3Abs2`. Die verworfene enge Lesart ohne privatrechtliche
  Korrekturwirkung steht ausschließlich als historische Vergleichsfunktion
  `herkunftslandFreiverkehrSperrtArt3Abs2VerworfenNurOeffentlichRechtlich`.
* **Art. 3 Abs. 4 (Maßnahmentyp):** Durch EuGH (Große Kammer), Rs. C-376/22 (*Google Ireland, Meta
  Platforms Ireland, TikTok*), bestätigt durch verb. Rs. C-662/22 & C-667/22 vom 30. 5. 2024,
  verbindlich geklärt — generell-abstrakte nationale Gesetze (wie das öKoPl-G) sind unter
  Art. 3 Abs. 4 stets unzulässig (`pruefeAbweichungArt3Abs4`). Die verworfene weite Wortlautlesart
  steht ausschließlich als Vergleichsfunktion
  `pruefeAbweichungArt3Abs4VerworfenAuchGenerellAbstrakt` zur Dokumentation der Text-vs.-EuGH-
  Transparenzspannung.

Nicht modelliert:
* **Gemischte Dienste (EuGH-Abgrenzung zur Hauptdienstleistung):** Die Einzelfallabgrenzung bei
  gemischten Plattform- und Offline-Diensten nach EuGH Rs. C-434/15 (*Asociación Profesional Elite
  Taxi*) und Rs. C-390/18 (*Airbnb Ireland*) — also ob ein elektronischer Vermittlungsdienst
  integraler Bestandteil einer anderweitigen Hauptdienstleistung (z. B. im Verkehrsbereich) ist —
  ist im ISS-Prädikat (`istDienstDerInformationsgesellschaft`) bewusst nicht formalisiert.
* Nationales Steuer-, Kartell-, Berufs-, Glücksspiel-, Straf- und Zivilprozessrecht sowie die
  materielle Einzelprüfung von Datenschutzrecht (DSGVO / ePrivacy-RL) und Sekundärrechtsakten
  im Anhang (Urheberrecht, E-Geld-RL 2009/110/EG, OGAW-RL 2009/65/EG, Solvency II RL 2009/138/EG).
* Einzelfallwertungen zu unbestimmten Rechtsbegriffen („tatsächliche Ausübung“, „ernsthafte und
  schwerwiegende Gefahr“, „angemessenes Verhältnis“, „Unzulänglichkeit“ der Maßnahmen des
  Herkunftsstaats, „Dringlichkeit“, „innerhalb kürzestmöglicher Zeit“, Umgehungsabsicht nach
  ErwG 57): diese gehen als `Option Bool` ein und liefern bei `none` ehrlich `.offen`.
* Kommerzielle Kommunikation, Zulassungsfreiheit und Impressum (Art. 4–8) stehen in
  `EuLawLean.ECommerce.InformationUndWerbung`; elektronische Verträge, Art. 16–22 und die
  DSA-Abgrenzung zu den gestrichenen Art. 12–15 stehen in
  `EuLawLean.ECommerce.VertragsschlussUndDsaAbgrenzung`.
-/

namespace EuLawLean.ECommerce

open EuLawLean

/-- Richtlinie 2000/31/EG (E-Commerce-Richtlinie) in der konsolidierten Post-DSA-Fassung
    vom 17. 2. 2024. -/
def ecommerceRL : Rechtsakt where
  celex := "02000L0031-20240217"
  kurz := "E-Commerce-RL"
  titel := "Richtlinie 2000/31/EG über bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des elektronischen Geschäftsverkehrs, im Binnenmarkt"
  fassung := "Konsolidierte Fassung vom 17. 2. 2024 (CELEX 02000L0031-20240217, nach Art. 89 VO (EU) 2022/2065)"

/-- Richtlinie 2000/31/EG in der Amtsblatt-Erstfassung vom 17. 7. 2000 (für Erwägungsgründe
    und historische Art. 12–15). -/
def ecommerceRLErstfassung : Rechtsakt where
  celex := "32000L0031"
  kurz := "E-Commerce-RL (Erstfassung)"
  titel := "Richtlinie 2000/31/EG über bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des elektronischen Geschäftsverkehrs, im Binnenmarkt"
  fassung := "Amtsblattfassung ABl. L 178 vom 17. 7. 2000, S. 1 (CELEX 32000L0031)"

/-- Kalenderdatum als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des E-Commerce-Pakets. -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Kleene-Verknüpfungen -/

/-- Konjunktion auf `Ergebnis`: ein `.nein` entscheidet, sonst bewahrt `.offen` die Offenheit. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Disjunktion auf `Ergebnis`: ein `.ja` entscheidet, sonst bewahrt `.offen` die Offenheit. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Verneinung auf `Ergebnis`: `.offen` bleibt `.offen`. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Überführung einer optionalen Tatsache/Wertung in `Ergebnis`. -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte Überführung einer optionalen Tatsache/Wertung in `Ergebnis`. -/
def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-! ## Wörtliche Zitate — Operative Artikel & Anhang (`02000L0031-20240217`) -/

def art1_1 : Zitat := zitat "02000L0031-20240217" "Art. 1 Abs. 1"
  "Diese Richtlinie soll einen Beitrag zum einwandfreien Funktionieren des Binnenmarktes leisten, \
  indem sie den freien Verkehr von Diensten der Informationsgesellschaft zwischen den \
  Mitgliedstaaten sicherstellt."

def art1_3 : Zitat := zitat "02000L0031-20240217" "Art. 1 Abs. 3"
  "Diese Richtlinie ergänzt das auf die Dienste der Informationsgesellschaft anwendbare \
  Gemeinschaftsrecht und läßt dabei das Schutzniveau insbesondere für die öffentliche Gesundheit \
  und den Verbraucherschutz, wie es sich aus Gemeinschaftsrechtsakten und einzelstaatlichen \
  Rechtsvorschriften zu deren Umsetzung ergibt, unberührt, soweit die Freiheit, Dienste der \
  Informationsgesellschaft anzubieten, dadurch nicht eingeschränkt wird."

def art1_4 : Zitat := zitat "02000L0031-20240217" "Art. 1 Abs. 4"
  "Diese Richtlinie schafft weder zusätzliche Regeln im Bereich des internationalen Privatrechts, \
  noch befaßt sie sich mit der Zuständigkeit der Gerichte."

def art1_5 : Zitat := zitat "02000L0031-20240217" "Art. 1 Abs. 5"
  "Diese Richtlinie findet keine Anwendung auf a) den Bereich der Besteuerung, b) Fragen \
  betreffend die Dienste der Informationsgesellschaft, die von den Richtlinien 95/46/EG und \
  97/66/EG erfaßt werden, c) Fragen betreffend Vereinbarungen oder Verhaltensweisen, die dem \
  Kartellrecht unterliegen, d) die folgenden Tätigkeiten der Dienste der Informationsgesellschaft: \
  — Tätigkeiten von Notaren oder Angehörigen gleichwertiger Berufe, soweit diese eine unmittelbare \
  und besondere Verbindung zur Ausübung öffentlicher Befugnisse aufweisen; — Vertretung eines \
  Mandanten und Verteidigung seiner Interessen vor Gericht; — Gewinnspiele mit einem einen \
  Geldwert darstellenden Einsatz bei Glücksspielen, einschließlich Lotterien und Wetten."

def art1_6 : Zitat := zitat "02000L0031-20240217" "Art. 1 Abs. 6"
  "Maßnahmen auf gemeinschaftlicher oder einzelstaatlicher Ebene, die unter Wahrung des \
  Gemeinschaftsrechts der Förderung der kulturellen und sprachlichen Vielfalt und dem Schutz des \
  Pluralismus dienen, bleiben von dieser Richtlinie unberührt."

def art2_a : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. a"
  "„Dienste der Informationsgesellschaft“ Dienste im Sinne von Artikel 1 Nummer 2 der Richtlinie \
  98/34/EG in der Fassung der Richtlinie 98/48/EG;"

def art2_b : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. b"
  "„Diensteanbieter“ jede natürliche oder juristische Person, die einen Dienst der \
  Informationsgesellschaft anbietet;"

def art2_c : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. c"
  "„niedergelassener Diensteanbieter“ ein Anbieter, der mittels einer festen Einrichtung auf \
  unbestimmte Zeit eine Wirtschaftstätigkeit tatsächlich ausübt; Vorhandensein und Nutzung \
  technischer Mittel und Technologien, die zum Anbieten des Dienstes erforderlich sind, begründen \
  allein keine Niederlassung des Anbieters;"

def art2_d : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. d"
  "„Nutzer“ jede natürliche oder juristische Person, die zu beruflichen oder sonstigen Zwecken \
  einen Dienst der Informationsgesellschaft in Anspruch nimmt, insbesondere um Informationen zu \
  erlangen oder zugänglich zu machen;"

def art2_e : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. e"
  "„Verbraucher“ jede natürliche Person, die zu Zwecken handelt, die nicht zu ihren gewerblichen, \
  geschäftlichen oder beruflichen Tätigkeiten gehören;"

def art2_h : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. h"
  "„koordinierter Bereich“ die für die Anbieter von Diensten der Informationsgesellschaft und die \
  Dienste der Informationsgesellschaft in den Rechtssystemen der Mitgliedstaaten festgelegten \
  Anforderungen, ungeachtet der Frage, ob sie allgemeiner Art oder speziell für sie bestimmt sind."

def art2_h_i : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. h Ziff. i"
  "Der koordinierte Bereich betrifft vom Diensteanbieter zu erfuellende Anforderungen in bezug auf \
  — die Aufnahme der Tätigkeit eines Dienstes der Informationsgesellschaft, beispielsweise \
  Anforderungen betreffend Qualifikationen, Genehmigung oder Anmeldung; — die Ausübung der \
  Tätigkeit eines Dienstes der Informationsgesellschaft, beispielsweise Anforderungen betreffend das \
  Verhalten des Diensteanbieters, Anforderungen betreffend Qualität oder Inhalt des Dienstes, \
  einschließlich der auf Werbung und Verträge anwendbaren Anforderungen, sowie Anforderungen \
  betreffend die Verantwortlichkeit des Diensteanbieters."

def art2_h_ii : Zitat := zitat "02000L0031-20240217" "Art. 2 Buchst. h Ziff. ii"
  "Der koordinierte Bereich umfaßt keine Anforderungen wie — Anforderungen betreffend die Waren als \
  solche; — Anforderungen betreffend die Lieferung von Waren; — Anforderungen betreffend Dienste, \
  die nicht auf elektronischem Wege erbracht werden."

def art3_1 : Zitat := zitat "02000L0031-20240217" "Art. 3 Abs. 1"
  "Jeder Mitgliedstaat trägt dafür Sorge, daß die Dienste der Informationsgesellschaft, die von \
  einem in seinem Hoheitsgebiet niedergelassenen Diensteanbieter erbracht werden, den in diesem \
  Mitgliedstaat geltenden innerstaatlichen Vorschriften entsprechen, die in den koordinierten \
  Bereich fallen."

def art3_2 : Zitat := zitat "02000L0031-20240217" "Art. 3 Abs. 2"
  "Die Mitgliedstaaten dürfen den freien Verkehr von Diensten der Informationsgesellschaft aus \
  einem anderen Mitgliedstaat nicht aus Gründen einschränken, die in den koordinierten Bereich \
  fallen."

def art3_3 : Zitat := zitat "02000L0031-20240217" "Art. 3 Abs. 3"
  "Die Absätze 1 und 2 finden keine Anwendung auf die im Anhang genannten Bereiche."

def art3_4 : Zitat := zitat "02000L0031-20240217" "Art. 3 Abs. 4"
  "Die Mitgliedstaaten können Maßnahmen ergreifen, die im Hinblick auf einen bestimmten Dienst der \
  Informationsgesellschaft von Absatz 2 abweichen, wenn die folgenden Bedingungen erfuellt sind: \
  a) Die Maßnahmen i) sind aus einem der folgenden Gründe erforderlich: — Schutz der öffentlichen \
  Ordnung, insbesondere Verhütung, Ermittlung, Aufklärung und Verfolgung von Straftaten, \
  einschließlich des Jugendschutzes und der Bekämpfung der Hetze aus Gründen der Rasse, des \
  Geschlechts, des Glaubens oder der Nationalität, sowie von Verletzungen der Menschenwürde \
  einzelner Personen, — Schutz der öffentlichen Gesundheit, — Schutz der öffentlichen Sicherheit, \
  einschließlich der Wahrung nationaler Sicherheits- und Verteidigungsinteressen, — Schutz der \
  Verbraucher, einschließlich des Schutzes von Anlegern; ii) betreffen einen bestimmten Dienst der \
  Informationsgesellschaft, der die unter Ziffer i) genannten Schutzziele beeinträchtigt oder eine \
  ernsthafte und schwerwiegende Gefahr einer Beeinträchtigung dieser Ziele darstellt; iii) stehen \
  in einem angemessenen Verhältnis zu diesen Schutzzielen. b) Der Mitgliedstaat hat vor Ergreifen \
  der betreffenden Maßnahmen unbeschadet etwaiger Gerichtsverfahren, einschließlich Vorverfahren \
  und Schritten im Rahmen einer strafrechtlichen Ermittlung, — den in Absatz 1 genannten \
  Mitgliedstaat aufgefordert, Maßnahmen zu ergreifen, und dieser hat dem nicht Folge geleistet oder \
  die von ihm getroffenen Maßnahmen sind unzulänglich; — die Kommission und den in Absatz 1 \
  genannten Mitgliedstaat über seine Absicht, derartige Maßnahmen zu ergreifen, unterrichtet."

def art3_5 : Zitat := zitat "02000L0031-20240217" "Art. 3 Abs. 5"
  "Die Mitgliedstaaten können in dringlichen Fällen von den in Absatz 4 Buchstabe b) genannten \
  Bedingungen abweichen. In diesem Fall müssen die Maßnahmen so bald wie möglich und unter Angabe \
  der Gründe, aus denen der Mitgliedstaat der Auffassung ist; daß es sich um einen dringlichen Fall \
  handelt, der Kommission und dem in Absatz 1 genannten Mitgliedstaat mitgeteilt werden."

def art3_6 : Zitat := zitat "02000L0031-20240217" "Art. 3 Abs. 6"
  "Unbeschadet der Möglichkeit des Mitgliedstaates, die betreffenden Maßnahmen durchzuführen, muß \
  die Kommission innerhalb kürzestmöglicher Zeit prüfen, ob die mitgeteilten Maßnahmen mit dem \
  Gemeinschaftsrecht vereinbar sind; gelangt sie zu dem Schluß, daß die Maßnahme nicht mit dem \
  Gemeinschaftsrecht vereinbar ist, so fordert sie den betreffenden Mitgliedstaat auf, davon \
  Abstand zu nehmen, die geplanten Maßnahmen zu ergreifen, bzw. bereits ergriffene Maßnahmen \
  unverzüglich einzustellen."

def anhang_ausnahmen_einl : Zitat := zitat "02000L0031-20240217" "Anhang"
  "Bereiche gemäß Artikel 3 Absatz 3, auf die Artikel 3 Absätze 1 und 2 keine Anwendung findet:"

def anhang_ip : Zitat := zitat "02000L0031-20240217" "Anhang (Gedankenstrich 1)"
  "Urheberrecht, verwandte Schutzrechte, Rechte im Sinne der Richtlinie 87/54/EWG ( 5 ) und der \
  Richtlinie 96/9/EG ( 6 ) sowie gewerbliche Schutzrechte;"

def anhang_egeld : Zitat := zitat "02000L0031-20240217" "Anhang (Gedankenstrich 2)"
  "Ausgabe elektronischen Geldes durch Institute, auf die die Mitgliedstaaten eine der in Artikel 8 \
  Absatz 1 der Richtlinie 2000/46/EG ( 7 ) vorgesehenen Ausnahmen angewendet haben;"

def anhang_ogaw : Zitat := zitat "02000L0031-20240217" "Anhang (Gedankenstrich 3)"
  "Artikel 44 Absatz 2 der Richtlinie 85/611/EWG ( 8 );"

def anhang_versicherung : Zitat := zitat "02000L0031-20240217" "Anhang (Gedankenstrich 4)"
  "Artikel 30 und Titel IV der Richtlinie 92/49/EWG ( 9 ), Titel IV der Richtlinie 92/96/EWG ( 10 ) \
  sowie die Artikel 7 und 8 der Richtlinie 88/357/EWG ( 11 ) und Artikel 4 der Richtlinie \
  90/619/EWG ( 12 );"

def anhang_rechtswahl_und_verbraucher : Zitat := zitat "02000L0031-20240217" "Anhang (Gedankenstriche 5–6)"
  "Freiheit der Rechtswahl für Vertragsparteien; — vertragliche Schuldverhältnisse in bezug auf \
  Verbraucherverträge;"

def anhang_immobilien_und_spam : Zitat := zitat "02000L0031-20240217" "Anhang (Gedankenstriche 7–8)"
  "formale Gültigkeit von Verträgen, die Rechte an Immobilien begründen oder übertragen, sofern \
  diese Verträge nach dem Recht des Mitgliedstaates, in dem sich die Immobilie befindet, zwingenden \
  Formvorschriften unterliegen; — Zulässigkeit nicht angeforderter kommerzieller Kommunikation \
  mittels elektronischer Post."

/-! ## Wörtliche Zitate — Erwägungsgründe (`32000L0031`, Amtsblatt-Erstfassung) -/

def erwg16_gluecksspiel_gegenausnahme : Zitat := zitat "32000L0031" "ErwG 16"
  "Die Ausklammerung von Gewinnspielen aus dem Anwendungsbereich dieser Richtlinie betrifft nur \
  Glücksspiele, Lotterien und Wetten mit einem einen Geldwert darstellenden Einsatz. \
  Preisausschreiben und Gewinnspiele, mit denen der Verkauf von Waren oder Dienstleistungen \
  gefördert werden soll und bei denen etwaige Zahlungen nur dem Erwerb der angebotenen Waren oder \
  Dienstleistungen dienen, werden hiervon nicht erfaßt."

def erwg17_informationsgesellschaft : Zitat := zitat "32000L0031" "ErwG 17"
  "Diese Definition umfaßt alle Dienstleistungen, die in der Regel gegen Entgelt im Fernabsatz \
  mittels Geräten für die elektronische Verarbeitung (einschließlich digitaler Kompression) und \
  Speicherung von Daten auf individuellen Abruf eines Empfängers erbracht werden."

def erwg18_online_und_abgrenzung : Zitat := zitat "32000L0031" "ErwG 18"
  "Die Dienste der Informationsgesellschaft beschränken sich nicht nur auf Dienste, bei denen \
  online Verträge geschlossen werden können, sondern erstrecken sich, soweit es sich überhaupt um \
  eine wirtschaftliche Tätigkeit handelt, auch auf Dienste, die nicht von denjenigen vergütet \
  werden, die sie empfangen, wie etwa Online-Informationsdienste, kommerzielle Kommunikation oder \
  Dienste, die Instrumente zur Datensuche, zum Zugang zu Daten und zur Datenabfrage bereitstellen."

def erwg19_niederlassung : Zitat := zitat "32000L0031" "ErwG 19"
  "Erbringt ein Unternehmen Dienstleistungen über eine Web-Site des Internets, so ist es weder dort \
  niedergelassen, wo sich die technischen Mittel befinden, die diese Web-Site beherbergen, noch \
  dort, wo die Web-Site zugänglich ist, sondern an dem Ort, an dem es seine Wirtschaftstätigkeit \
  ausübt. In Fällen, in denen ein Anbieter an mehreren Orten niedergelassen ist, ist es wichtig zu \
  bestimmen, von welchem Niederlassungsort aus der betreffende Dienst erbracht wird. Ist im Falle \
  mehrerer Niederlassungsorte schwierig zu bestimmen, von welchem Ort aus ein bestimmter Dienst \
  erbracht wird, so gilt als solcher der Ort, an dem sich der Mittelpunkt der Tätigkeiten des \
  Anbieters in bezug auf diesen bestimmten Dienst befindet."

def erwg23_ipr : Zitat := zitat "32000L0031" "ErwG 23"
  "Diese Richtlinie zielt weder darauf ab, zusätzliche Regeln im Bereich des internationalen \
  Privatrechts hinsichtlich des anwendbaren Rechts zu schaffen, noch befaßt sie sich mit der \
  Zuständigkeit der Gerichte; Vorschriften des anwendbaren Rechts, die durch Regeln des \
  Internationalen Privatrechts bestimmt sind, dürfen die Freiheit zur Erbringung von Diensten der \
  Informationsgesellschaft im Sinne dieser Richtlinie nicht einschränken."

def erwg55_verbrauchervertraege : Zitat := zitat "32000L0031" "ErwG 55"
  "Diese Richtlinie läßt das Recht unberührt, das für die sich aus Verbraucherverträgen ergebenden \
  vertraglichen Schuldverhältnisse gilt. Dementsprechend kann diese Richtlinie nicht dazu führen, \
  daß dem Verbraucher der Schutz entzogen wird, der ihm von den zwingenden Vorschriften für \
  vertragliche Verpflichtungen nach dem Recht des Mitgliedstaates, in dem er seinen gewöhnlichen \
  Wohnsitz hat, gewährt wird."

def erwg56_vorvertraglich : Zitat := zitat "32000L0031" "ErwG 56"
  "Im Hinblick auf die in dieser Richtlinie vorgesehene Ausnahme für vertragliche \
  Schuldverhältnisse in bezug auf Verbraucherverträge ist zu beachten, daß diese Schuldverhältnisse \
  auch Informationen zu den wesentlichen Elementen des Vertrags erfassen; dazu gehören auch die \
  Verbraucherrechte, die einen bestimmenden Einfluß auf die Entscheidung zum Vertragschluß haben."

def erwg57_umgehung : Zitat := zitat "32000L0031" "ErwG 57"
  "Nach ständiger Rechtsprechung des Gerichtshofs ist ein Mitgliedstaat weiterhin berechtigt, \
  Maßnahmen gegen einen in einem anderen Mitgliedstaat niedergelassenen Diensteanbieter zu \
  ergreifen, dessen Tätigkeit ausschließlich oder überwiegend auf das Hoheitsgebiet des ersten \
  Mitgliedstaates ausgerichtet ist, wenn die Niederlassung gewählt wurde, um die Rechtsvorschriften \
  zu umgehen, die auf den Anbieter Anwendung fänden, wenn er im Hoheitsgebiet des ersten \
  Mitgliedstaats niedergelassen wäre."

def erwg58_drittland : Zitat := zitat "32000L0031" "ErwG 58"
  "Diese Richtlinie soll keine Anwendung auf Dienste von Anbietern finden, die in einem Drittland \
  niedergelassen sind."

/-! ## Art. 2 Buchst. a und ErwG 17–18: Dienst der Informationsgesellschaft -/

/-- Abgrenzungsfall nach ErwG 18 (z. B. Rundfunk, Offline-Tätigkeit, private E-Mail,
    Arbeitsverhältnis). -/
inductive DienstKategorieErwg18 where
  /-- Regulärer Online-Dienst (einschließlich Online-Warenverkauf, Suche, Hosting,
      werbefinanzierte Online-Informationsdienste, Video-on-Demand). -/
  | regulaererOnlineDienst
  /-- Rundfunk- oder Fernsehsendung (kein individueller Abruf, ErwG 18). -/
  | rundfunkOderFernsehen
  /-- Rein physische Offline-Leistung oder bloße Warenlieferung als solche (ErwG 18). -/
  | offlineLeistungOderWarenlieferung
  /-- Private E-Mail / individuelle Kommunikation außerhalb gewerblicher/beruflicher Tätigkeit
      (ErwG 18). -/
  | privateIndividualKommunikation
  /-- Vertragliche Beziehung zwischen Arbeitnehmer und Arbeitgeber (ErwG 18). -/
  | arbeitsverhaeltnis
deriving DecidableEq, Repr

/-- Sachverhalt zur Qualifikation als Dienst der Informationsgesellschaft nach Art. 2 Buchst. a
    i. V. m. Art. 1 Nr. 2 RL 98/34/EG (heute Art. 1 Abs. 1 Buchst. b RL (EU) 2015/1535) und
    ErwG 17–18. -/
structure InformationsgesellschaftsDienstLage where
  /-- Kategoriale Vorabgrenzung nach ErwG 18. -/
  kategorie : DienstKategorieErwg18
  /-- Wirtschaftliche Tätigkeit, in der Regel gegen Entgelt (auch indirekt/werbefinanziert
      nach ErwG 18). -/
  wirtschaftlichInDerRegelGegenEntgelt : Option Bool
  /-- Im Fernabsatz ohne gleichzeitige physische Anwesenheit der Parteien erbracht. -/
  imFernabsatz : Option Bool
  /-- Elektronische Verarbeitung (inkl. digitaler Kompression) und Speicherung von Daten. -/
  elektronischErbracht : Option Bool
  /-- Auf individuellen Abruf eines Empfängers erbracht. -/
  aufIndividuellenAbruf : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. a i. V. m. ErwG 17–18: Handelt es sich um einen Dienst der
    Informationsgesellschaft?
    Hinweis: Die EuGH-Abgrenzung bei gemischten Diensten (Rs. C-434/15 *Asociación Profesional
    Elite Taxi*, Rs. C-390/18 *Airbnb Ireland*: Gesamtwertung, ob der elektronische Dienst
    integraler Bestandteil einer Offline-Hauptdienstleistung ist) ist nicht formalisiert; sie ist
    ggf. vorgelagert bei der Einordnung von `kategorie` zu berücksichtigen. -/
def istDienstDerInformationsgesellschaft (l : InformationsgesellschaftsDienstLage) : Ergebnis :=
  match l.kategorie with
  | .rundfunkOderFernsehen
  | .offlineLeistungOderWarenlieferung
  | .privateIndividualKommunikation
  | .arbeitsverhaeltnis => .nein
  | .regulaererOnlineDienst =>
    ergebnisUnd (optionBoolZuErgebnis l.wirtschaftlichInDerRegelGegenEntgelt)
      (ergebnisUnd (optionBoolZuErgebnis l.imFernabsatz)
        (ergebnisUnd (optionBoolZuErgebnis l.elektronischErbracht)
          (optionBoolZuErgebnis l.aufIndividuellenAbruf)))

/-! ## Art. 2 Buchst. c und ErwG 19, 58: Niederlassung des Diensteanbieters -/

/-- Territorialer Sitz der maßgeblichen Niederlassung. -/
inductive NiederlassungTerritorium where
  /-- Niederlassung in einem der 27 EU-Mitgliedstaaten. -/
  | mitgliedstaat (ms : Mitgliedstaat)
  /-- Niederlassung in einem Drittland (außerhalb der EU, ErwG 58). -/
  | drittland (code : String)
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Niederlassung nach Art. 2 Buchst. c i. V. m. ErwG 19. -/
structure NiederlassungsLageArt2c where
  /-- Territorium, für das eine Niederlassung geprüft wird. -/
  territorium : NiederlassungTerritorium
  /-- Besteht dort eine feste Einrichtung auf unbestimmte Zeit (auch bei befristeter
      Gesellschaftsgründung nach ErwG 19)? -/
  festeEinrichtungAufUnbestimmteZeit : Option Bool
  /-- Wird mittels dieser festen Einrichtung tatsächlich eine Wirtschaftstätigkeit ausgeübt? -/
  tatsaechlicheWirtschaftstaetigkeit : Option Bool
  /-- Stehen dort lediglich technische Mittel / Server oder ist die Website dort bloß abrufbar?
      Nach Art. 2 Buchst. c Satz 2 und ErwG 19 begründet dies allein niemals eine Niederlassung. -/
  nurTechnischeMittelOderAbrufbarkeit : Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. c i. V. m. ErwG 19: Ist der Diensteanbieter am geprüften Ort niedergelassen?
    Bloße Server-Technik oder Website-Abrufbarkeit genügt ausdrücklich nicht (`.nein`). -/
def istNiedergelassenArt2c (l : NiederlassungsLageArt2c) : Ergebnis :=
  if l.nurTechnischeMittelOderAbrufbarkeit then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis l.festeEinrichtungAufUnbestimmteZeit)
      (optionBoolZuErgebnis l.tatsaechlicheWirtschaftstaetigkeit)

/-- ErwG 19 Sätze 4–5: Bestimmung des maßgeblichen Niederlassungsorts bei Mehrfachniederlassung. -/
structure MehrfachNiederlassungErwg19 where
  /-- Niederlassungsort, von dem aus der konkrete Dienst eindeutig erbracht wird (falls klar). -/
  dienstErbringungsOrt : Option NiederlassungTerritorium
  /-- Mittelpunkt der Tätigkeiten des Anbieters in Bezug auf diesen bestimmten Dienst
      (Auffangkriterium nach ErwG 19 Satz 5). -/
  mittelpunktFuerDiesenDienst : Option NiederlassungTerritorium
deriving DecidableEq, Repr

/-- ErwG 19: Liefert den maßgeblichen Niederlassungsort bei Mehrfachniederlassung. -/
def massgeblicherNiederlassungsortErwg19 (m : MehrfachNiederlassungErwg19) :
    Option NiederlassungTerritorium :=
  match m.dienstErbringungsOrt with
  | some ort => some ort
  | none => m.mittelpunktFuerDiesenDienst

/-! ## Art. 2 Buchst. d–e: Nutzer und Verbraucher (Dual-Use-Brücke zu RL 2011/83/EU) -/

/-- Art. 2 Buchst. e RL 2000/31/EG enthält — anders als RL 2011/83/EU (ErwG 17) — keinen
    Erwägungsgrund zu Dual-Use-Verträgen. Beide unionsrechtlichen Auslegungslinien werden
    nebeneinander abgebildet und auf `EuLawLean.Verbraucherrechte.LesartDualUse` abgebildet. -/
inductive LesartDualUseECommerce where
  /-- Strenge EuGH-Linie *Gruber* (Rs. C-464/01): gewerblicher Zweck muss völlig untergeordnet
      sein. -/
  | gruberGeringfuegig
  /-- Übertragung von ErwG 17 RL 2011/83/EU / EuGH *YYY* (Rs. C-570/21): gewerblicher Zweck
      überwiegt im Gesamtzusammenhang nicht. -/
  | nichtUeberwiegendAnalogErwg17
deriving DecidableEq, Repr

/-- Abbildung der E-Commerce-Dual-Use-Lesart auf die Lesart der Verbraucherrechte-RL. -/
def zuVerbraucherrechteLesart : LesartDualUseECommerce → Verbraucherrechte.LesartDualUse
  | .gruberGeringfuegig => .gruberGeringfuegig
  | .nichtUeberwiegendAnalogErwg17 => .erwg17NichtUeberwiegend

/-- Art. 2 Buchst. e: Ist die handelnde Person Verbraucher im Sinne der E-Commerce-RL?
    Nutzt direkt die harmonisierte Dual-Use-Prüfung aus `EuLawLean.Verbraucherrechte`. -/
def istVerbraucherArt2e (l : LesartDualUseECommerce)
    (rf : Verbraucherrechte.Rechtsform)
    (zweck : Verbraucherrechte.Handlungszweck) : Ergebnis :=
  Verbraucherrechte.istVerbraucher (zuVerbraucherrechteLesart l) rf zweck

/-! ## Art. 1 Abs. 5 und ErwG 16: Sachliche Bereichsausnahmen -/

/-- Sachliche Einordnung einer Frage oder Tätigkeit für Art. 1 Abs. 5. -/
inductive SachbereichArt1Abs5 where
  /-- Regulärer Anwendungsbereich (keine Bereichsausnahme nach Art. 1 Abs. 5). -/
  | regulaer
  /-- Art. 1 Abs. 5 Buchst. a: Bereich der Besteuerung. -/
  | besteuerung
  /-- Art. 1 Abs. 5 Buchst. b: Datenschutzfragen (RL 95/46/EG → DSGVO; RL 97/66/EG → ePrivacy). -/
  | datenschutzUndEPrivacy
  /-- Art. 1 Abs. 5 Buchst. c: Kartellrechtliche Vereinbarungen oder Verhaltensweisen. -/
  | kartellrecht
  /-- Art. 1 Abs. 5 Buchst. d Gedankenstrich 1: Notare / gleichwertige Berufe; nur ausgeschlossen,
      soweit eine unmittelbare und besondere Verbindung zur Ausübung öffentlicher Befugnisse
      besteht (`verbindungOeffentlicheBefugnisse`). -/
  | notarielleTaetigkeit (verbindungOeffentlicheBefugnisse : Option Bool)
  /-- Art. 1 Abs. 5 Buchst. d Gedankenstrich 2: Vertretung eines Mandanten und Verteidigung seiner
      Interessen vor Gericht. -/
  | gerichtlicheVertretung
  /-- Art. 1 Abs. 5 Buchst. d Gedankenstrich 3 i. V. m. ErwG 16: Glücksspiele, Lotterien, Wetten
      mit geldwertem Einsatz (`geldwerterEinsatz`) vs. bloß verkaufsfördernde Preisausschreiben /
      Gewinnspiele, bei denen etwaige Zahlungen nur dem Erwerb der Ware/Dienstleistung dienen
      (`nurVerkaufsfoerderungOhneEinsatz` → Gegenausnahme ErwG 16, fällt unter Art. 6 Buchst. d!). -/
  | gluecksspielOderGewinnspiel
      (geldwerterEinsatz : Option Bool)
      (nurVerkaufsfoerderungOhneEinsatz : Option Bool)
deriving DecidableEq, Repr

/-- Art. 1 Abs. 5 i. V. m. ErwG 16: Ist die Richtlinie sachlich ausgeschlossen (`.ja` =
    ausgeschlossen, `.nein` = nicht ausgeschlossen, `.offen` = ungeklärte Abgrenzung)? -/
def istAusgeschlossenArt1Abs5 : SachbereichArt1Abs5 → Ergebnis
  | .regulaer => .nein
  | .besteuerung => .ja
  | .datenschutzUndEPrivacy => .ja
  | .kartellrecht => .ja
  | .notarielleTaetigkeit verbindung => optionBoolZuErgebnis verbindung
  | .gerichtlicheVertretung => .ja
  | .gluecksspielOderGewinnspiel einsatz nurVerkaufsfoerderung =>
    match einsatz, nurVerkaufsfoerderung with
    | some true, some true => .offen
    | _, some true => .nein
    | _, some false => optionBoolZuErgebnis einsatz
    | some false, none => .nein
    | _, none => .offen

/-- Gesamte sachliche und räumliche Eröffnung des Anwendungsbereichs der RL 2000/31/EG
    (Art. 1 Abs. 1, Abs. 5, Art. 2 Buchst. a und c, ErwG 58). -/
structure AnwendungsbereichLage where
  dienst : InformationsgesellschaftsDienstLage
  niederlassung : NiederlassungsLageArt2c
  sachbereich : SachbereichArt1Abs5
deriving DecidableEq, Repr

/-- Prüft, ob die E-Commerce-Richtlinie auf den Dienst anwendbar ist:
    1. Dienst der Informationsgesellschaft (Art. 2 Buchst. a),
    2. tatsächliche Niederlassung in einem EU-Mitgliedstaat (Art. 2 Buchst. c, ErwG 58),
    3. keine Bereichsausnahme nach Art. 1 Abs. 5. -/
def richtlinieAnwendbar (a : AnwendungsbereichLage) : Ergebnis :=
  let istEU := match a.niederlassung.territorium with
    | .mitgliedstaat _ => istNiedergelassenArt2c a.niederlassung
    | .drittland _ => .nein
  ergebnisUnd (istDienstDerInformationsgesellschaft a.dienst)
    (ergebnisUnd istEU (ergebnisNicht (istAusgeschlossenArt1Abs5 a.sachbereich)))

/-! ## Art. 2 Buchst. h: Koordinierter Bereich -/

/-- Art der nationalen Rechtsanforderung für die Zuordnung zum koordinierten Bereich nach
    Art. 2 Buchst. h Ziff. i und ii sowie ErwG 21. -/
inductive AnforderungArt2h where
  /-- Aufnahme der Online-Tätigkeit (z. B. Qualifikation, Genehmigung, Anmeldung; Ziff. i
      Gedankenstrich 1). -/
  | aufnahmeOnlineTaetigkeit
  /-- Ausübung der Online-Tätigkeit (Verhalten, Qualität, Inhalt, Werbung, Verträge,
      Verantwortlichkeit; Ziff. i Gedankenstrich 2), unabhängig davon, ob allgemein oder speziell
      für Informationsgesellschaftsdienste erlassen. -/
  | ausuebungOnlineTaetigkeit (speziellFuerOnline : Bool)
  /-- Anforderungen betreffend die Waren als solche (Sicherheit, Kennzeichnung, Produkthaftung;
      Ziff. ii Gedankenstrich 1, ErwG 21). -/
  | warenAlsSolche
  /-- Anforderungen betreffend die physische Lieferung oder Beförderung von Waren (Ziff. ii
      Gedankenstrich 2, ErwG 21). -/
  | warenlieferung
  /-- Anforderungen betreffend Dienste, die nicht auf elektronischem Wege erbracht werden
      (Ziff. ii Gedankenstrich 3). -/
  | nichtElektronischerDienst
deriving DecidableEq, Repr

/-- Art. 2 Buchst. h: Fällt die nationale Anforderung in den koordinierten Bereich? -/
def imKoordiniertenBereichArt2h : AnforderungArt2h → Bool
  | .aufnahmeOnlineTaetigkeit => true
  | .ausuebungOnlineTaetigkeit _ => true
  | .warenAlsSolche => false
  | .warenlieferung => false
  | .nichtElektronischerDienst => false

/-! ## Art. 3 Abs. 1–3 und Anhang: Herkunftslandprinzip, Anhang-Ausnahmen und Rom-I-Brücke -/

/-- Die acht abschließenden Ausnahmebereiche des Anhangs nach Art. 3 Abs. 3, auf die weder
    Art. 3 Abs. 1 noch Art. 3 Abs. 2 Anwendung findet. -/
inductive AnhangAusnahmeArt3Abs3 where
  /-- Kein Ausnahmebereich des Anhangs. -/
  | keine
  /-- Gedankenstrich 1: Urheberrecht, verwandte Schutzrechte, RL 87/54/EWG, RL 96/9/EG,
      gewerbliche Schutzrechte. -/
  | geistigesEigentum
  /-- Gedankenstrich 2: Ausgabe elektronischen Geldes durch ausgenommene Institute
      (Art. 8 Abs. 1 RL 2000/46/EG → heute Art. 9 RL 2009/110/EG). -/
  | eGeldAusnahmeInstitute
  /-- Gedankenstrich 3: OGAW-Vertrieb (Art. 44 Abs. 2 RL 85/611/EWG → heute Art. 91 Abs. 2
      RL 2009/65/EG). -/
  | ogawVertrieb
  /-- Gedankenstrich 4: Versicherungsrechtliche Bestimmungen (RL 92/49, 92/96, 88/357, 90/619 →
      heute Solvency II RL 2009/138/EG). -/
  | versicherungsvorschriften
  /-- Gedankenstrich 5: Freiheit der Rechtswahl für Vertragsparteien (↔ Art. 3 Rom-I-VO). -/
  | freiheitDerRechtswahl
  /-- Gedankenstrich 6: Vertragliche Schuldverhältnisse in Bezug auf Verbraucherverträge
      (↔ Art. 6 Rom-I-VO, ErwG 55–56; Sprachfassungshinweis: die englische ABl.- und
      Konsolidierungsfassung druckt wörtlich den Tippfehler `"contractual obligations concerning
      consumer contacts"` statt `"consumer contracts"`, vgl. EN ErwG 55, DE „Verbraucherverträge“,
      FR „contrats conclus par les consommateurs“). -/
  | verbrauchervertragSchuldverhaeltnis
  /-- Gedankenstrich 6 (Grenzfall ErwG 56): Vorvertragliche Informationen über wesentliche
      Elemente des Verbrauchervertrags mit bestimmendem Einfluss auf die Abschlussentscheidung. -/
  | verbraucherVorvertraglicheWesentlicheInfo
  /-- Gedankenstrich 7: Formale Gültigkeit von Immobilienverträgen bei zwingenden Formvorschriften
      des Belegenheitsmitgliedstaats (`zwingendeFormImBelegenheitsMS`). -/
  | immobilienFormgueltigkeit (zwingendeFormImBelegenheitsMS : Option Bool)
  /-- Gedankenstrich 8: Zulässigkeit nicht angeforderter kommerzieller Kommunikation mittels
      elektronischer Post. -/
  | zulaessigkeitUnaufgeforderteEMail
deriving DecidableEq, Repr

/-- Lesart zu Anhang Gedankenstrich 6 bei vorvertraglichen wesentlichen Informationen
    (Spannungsfeld zwischen knappem Anhang-Wortlaut und ErwG 56).
    Sprachfassungshinweis (Anhang Gedankenstrich 6): Die englische Amtsblatt- und
    Konsolidierungsfassung enthält wörtlich den Tippfehler `"contractual obligations concerning
    consumer contacts"` (statt `"consumer contracts"`, vgl. EN ErwG 55, DE „Verbraucherverträge“,
    FR „contrats conclus par les consommateurs“). -/
inductive LesartVerbraucherVertragAnhang where
  /-- Standardlesart nach ErwG 56: Auch vorvertragliche Informationen über wesentliche
      Vertragselemente und Verbraucherrechte fallen unter die Ausnahme. -/
  | weitMitErwg56
  /-- Enge Wortlautlesart des Anhangs: Nur vertragliche Schuldverhältnisse im engeren Sinne. -/
  | engNurVertragspflichten
deriving DecidableEq, Repr

/-- Art. 3 Abs. 3 i. V. m. Anhang: Greift eine Ausnahme des Anhangs? -/
def greiftAnhangAusnahmeArt3Abs3 (l : LesartVerbraucherVertragAnhang) :
    AnhangAusnahmeArt3Abs3 → Ergebnis
  | .keine => .nein
  | .geistigesEigentum => .ja
  | .eGeldAusnahmeInstitute => .ja
  | .ogawVertrieb => .ja
  | .versicherungsvorschriften => .ja
  | .freiheitDerRechtswahl => .ja
  | .verbrauchervertragSchuldverhaeltnis => .ja
  | .verbraucherVorvertraglicheWesentlicheInfo =>
    match l with
    | .weitMitErwg56 => .ja
    | .engNurVertragspflichten => .nein
  | .immobilienFormgueltigkeit zwingend => optionBoolZuErgebnis zwingend
  | .zulaessigkeitUnaufgeforderteEMail => .ja

/-- Umgehungs- und Missbrauchslage nach ErwG 57 (*Centros*/*TV10*-Gedanke). -/
structure UmgehungslageErwg57 where
  /-- Ist die Tätigkeit ausschließlich oder überwiegend auf den Bestimmungsmitgliedstaat
      ausgerichtet? -/
  ausschliesslichOderUeberwiegendAufBestimmungsMS : Option Bool
  /-- Wurde die Niederlassung im Herkunftsmitgliedstaat gewählt, um die Rechtsvorschriften des
      Bestimmungsmitgliedstaats zu umgehen? -/
  niederlassungZurUmgehungGewaehlt : Option Bool
deriving DecidableEq, Repr

/-- ErwG 57: Liegt ein Missbrauchs- oder Umgehungsfall vor, der das Herkunftslandprivileg durchbricht? -/
def umgehungNachErwg57 (u : UmgehungslageErwg57) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis u.ausschliesslichOderUeberwiegendAufBestimmungsMS)
    (optionBoolZuErgebnis u.niederlassungZurUmgehungGewaehlt)

/-- Sachverhalt zur Prüfung des Herkunftslandprinzips nach Art. 3 Abs. 1–3. -/
structure HerkunftslandLageArt3 where
  /-- Anwendungsbereichslage des Dienstes (Art. 1 Abs. 5, Art. 2 Buchst. a und c). -/
  anwendung : AnwendungsbereichLage
  /-- Bestimmungsmitgliedstaat, dessen Vorschrift oder Maßnahme geprüft wird. -/
  bestimmungsMS : Mitgliedstaat
  /-- Betroffene nationale Anforderung (Art. 2 Buchst. h). -/
  anforderung : AnforderungArt2h
  /-- Eventuelle Bereichsausnahme des Anhangs (Art. 3 Abs. 3). -/
  anhangAusnahme : AnhangAusnahmeArt3Abs3
  /-- Handelt es sich um eine privatrechtliche Sachnorm, die über das IPR berufen wurde
      (relevant für Art. 1 Abs. 4 / ErwG 23 / *eDate Advertising*)? -/
  istUeberIPRBerufenePrivatrechtsnorm : Bool
  /-- Eventuelle Umgehungslage nach ErwG 57. -/
  umgehung : UmgehungslageErwg57
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 und Abs. 3: Besteht die Aufsichtspflicht des Herkunftsmitgliedstaats für
    diesen Dienst und diese Anforderung?
    Bei Eingreifen einer Anhang-Ausnahme entfällt nach Art. 3 Abs. 3 auch Abs. 1! -/
def herkunftsstaatAufsichtspflichtArt3Abs1
    (lAnhang : LesartVerbraucherVertragAnhang) (h : HerkunftslandLageArt3) : Ergebnis :=
  if !imKoordiniertenBereichArt2h h.anforderung then .nein
  else
    ergebnisUnd (richtlinieAnwendbar h.anwendung)
      (ergebnisNicht (greiftAnhangAusnahmeArt3Abs3 lAnhang h.anhangAusnahme))

/-- Art. 3 Abs. 2 und Abs. 3 (verbindliche EuGH-Linie *eDate Advertising*, verb. Rs. C-509/09
    und C-161/10, Tenor Nr. 2): Sperrt das Herkunftslandprinzip (vorbehaltlich einer wirksamen
    Abweichung nach Art. 3 Abs. 4–5) beschränkende Vorschriften des Bestimmungsmitgliedstaats?
    * Nur bei grenzüberschreitendem Dienst aus einem *anderen* EU-Mitgliedstaat (`herkunftsMS ≠
      bestimmungsMS`).
    * Drittlandsanbieter genießen keinen Schutz nach Art. 3 Abs. 2 (ErwG 58).
    * Nicht im koordinierten Bereich oder im Anhang → `.nein`.
    * Umgehung nach ErwG 57 hebt den Schutz auf.
    * Auch über das IPR berufene privatrechtliche Sachnormen (`istUeberIPRBerufenePrivatrechtsnorm`)
      unterliegen nach *eDate Advertising* dem sachrechtlichen Korrektiv (Günstigkeitsvergleich:
      keine strengeren Anforderungen als im Niederlassungsstaat), soweit keine Ausnahme im Anhang
      greift. -/
def herkunftslandFreiverkehrSperrtArt3Abs2
    (lAnhang : LesartVerbraucherVertragAnhang) (h : HerkunftslandLageArt3) : Ergebnis :=
  if !imKoordiniertenBereichArt2h h.anforderung then .nein
  else
    match h.anwendung.niederlassung.territorium with
    | .drittland _ => .nein
    | .mitgliedstaat herkunftsMS =>
      if herkunftsMS == h.bestimmungsMS then .nein
      else
        ergebnisUnd (richtlinieAnwendbar h.anwendung)
          (ergebnisUnd
            (ergebnisNicht (greiftAnhangAusnahmeArt3Abs3 lAnhang h.anhangAusnahme))
            (ergebnisNicht (umgehungNachErwg57 h.umgehung)))

/-- Vom EuGH (*eDate Advertising*, verb. Rs. C-509/09 und C-161/10, Tenor Nr. 2) **verworfene**
    historische Vergleichslesart zu Art. 1 Abs. 4 / Art. 3 Abs. 2: hätte Art. 3 Abs. 2 rein auf
    öffentlich-rechtliche Beschränkungen begrenzt und über das IPR berufene privatrechtliche
    Sachnormen pauschal ausgenommen. Dient ausschließlich zur Dokumentation der Spannung zwischen
    Art. 1 Abs. 4 und der verbindlichen *eDate*-Korrektur (keine gleichrangige Auslegungslesart). -/
def herkunftslandFreiverkehrSperrtArt3Abs2VerworfenNurOeffentlichRechtlich
    (lAnhang : LesartVerbraucherVertragAnhang) (h : HerkunftslandLageArt3) : Ergebnis :=
  if h.istUeberIPRBerufenePrivatrechtsnorm then .nein
  else herkunftslandFreiverkehrSperrtArt3Abs2 lAnhang h

/-! ### Cross-Act-Brücke zu `EuLawLean.RomI` (Anhang Gedankenstriche 5 und 6) -/

/-- Brücke zwischen RL 2000/31/EG Anhang Gedankenstrich 5 („Freiheit der Rechtswahl für
    Vertragsparteien“) und Art. 3 Rom-I-VO: Art. 3 Abs. 2 RL 2000/31/EG hindert die freie
    Rechtswahl nach `EuLawLean.RomI.rechtswahlBestimmungArt3` niemals. -/
def rechtswahlUnterECommerceUndRomI (rw : RomI.RechtswahlAnfrage) : RomI.Rechtsbestimmung :=
  RomI.rechtswahlBestimmungArt3 rw

/-- Brücke zwischen RL 2000/31/EG Anhang Gedankenstrich 6 („vertragliche Schuldverhältnisse in
    bezug auf Verbraucherverträge“, ErwG 55) und Art. 6 Abs. 1–2 Rom-I-VO:
    Zwingender Verbraucherschutz des Aufenthaltsstaats nach `EuLawLean.RomI` bleibt trotz
    Niederlassung des Diensteanbieters in einem anderen EU-Mitgliedstaat unberührt. -/
def verbraucherSchutzUnterECommerceUndRomI (vv : RomI.VerbraucherVertragAnfrage) :
    RomI.Rechtsbestimmung × Ergebnis :=
  (RomI.verbraucherObjektivesRechtArt6 vv, RomI.verbraucherZwingenderSchutzVorrangArt6Abs2 vv)

/-! ## Art. 3 Abs. 4–6: Abweichungsverfahren des Bestimmungsstaats & EuGH C-376/22 -/

/-- Schutzziele nach Art. 3 Abs. 4 Buchst. a Ziff. i (abschließender Katalog). -/
inductive SchutzzielArt3Abs4 where
  /-- Schutz der öffentlichen Ordnung (insbes. Straftaten, Jugendschutz, Bekämpfung von Hetze,
      Schutz der Menschenwürde). -/
  | oeffentlicheOrdnung
  /-- Schutz der öffentlichen Gesundheit. -/
  | oeffentlicheGesundheit
  /-- Schutz der öffentlichen Sicherheit (einschl. nationaler Sicherheits- und
      Verteidigungsinteressen). -/
  | oeffentlicheSicherheit
  /-- Schutz der Verbraucher einschließlich des Schutzes von Anlegern. -/
  | verbraucherschutzUndAnleger
  /-- Sonstiges nationales Ziel außerhalb des abschließenden Katalogs von Art. 3 Abs. 4 Buchst. a
      Ziff. i (z. B. reine Wirtschaftslenkung oder allgemeines Berufsstandesrecht ohne
      Katalogbezug). -/
  | sonstigesZiel
deriving DecidableEq, Repr

/-- Art der beschränkenden nationalen Maßnahme im Hinblick auf die verbindliche Rechtsprechung
    des EuGH (Große Kammer, Rs. C-376/22 *Google Ireland, Meta Platforms Ireland, TikTok*,
    bestätigt durch verb. Rs. C-662/22 & C-667/22 vom 30. 5. 2024). -/
inductive MassnahmentypArt3Abs4 where
  /-- Individuell-konkrete Maßnahme gegen einen bestimmten, einzeln bezeichneten Dienst der
      Informationsgesellschaft. -/
  | individuellKonkretBestimmterDienst
  /-- Generell-abstrakte nationale Regelung (z. B. allgemeines Plattformgesetz wie das
      österreichische KoPl-G), die eine allgemein umschriebene Kategorie von Diensten erfasst. -/
  | generellAbstraktesGesetzFuerKategorie
deriving DecidableEq, Repr

/-- Verfahrenskontext der Maßnahme im Hinblick auf Art. 3 Abs. 4 Buchst. b und Abs. 5. -/
inductive VerfahrenskontextArt3Abs4 where
  /-- Reguläres Verwaltungsverfahren: kumulatives Vorverfahren nach Art. 3 Abs. 4 Buchst. b
      (vorherige Aufforderung an Herkunfts-MS + vorherige Unterrichtung von Kommission und
      Herkunfts-MS). -/
  | regelVerwaltungsverfahren
  /-- Dringlichkeitsfall nach Art. 3 Abs. 5: Abweichung von Buchst. b zulässig, aber
      unverzügliche Ex-post-Mitteilung samt Begründung der Dringlichkeit erforderlich. -/
  | dringlichkeitsfallArt3Abs5
  /-- Gerichtsverfahren (einschl. Vorverfahren) oder Schritte im Rahmen einer strafrechtlichen
      Ermittlung (Art. 3 Abs. 4 Buchst. b „unbeschadet“, ErwG 25–26): Befreiung von den
      Verfahrensbedingungen des Buchst. b. -/
  | gerichtsOderStrafverfolgung
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Abweichungsmaßnahme nach Art. 3 Abs. 4–6. -/
structure AbweichungLageArt3Abs4 where
  /-- Maßnahmentyp (individuell-konkret vs. generell-abstrakt, EuGH C-376/22). -/
  massnahmentyp : MassnahmentypArt3Abs4
  /-- Verfolgtes Schutzziel (Buchst. a Ziff. i). -/
  schutzziel : SchutzzielArt3Abs4
  /-- Ist die Maßnahme aus dem genannten Schutzzielgrund erforderlich (Buchst. a Ziff. i)? -/
  erforderlich : Option Bool
  /-- Beeinträchtigt der Dienst das Schutzziel oder stellt er eine ernsthafte und schwerwiegende
      Gefahr einer Beeinträchtigung dar (Buchst. a Ziff. ii)? -/
  beeintraechtigungOderErnsthafteGefahr : Option Bool
  /-- Steht die Maßnahme in einem angemessenen Verhältnis zum Schutzziel (Buchst. a Ziff. iii)? -/
  verhaeltnismaessig : Option Bool
  /-- Verfahrenskontext (Regelverfahren, Dringlichkeit Abs. 5, Gericht/Strafverfolgung). -/
  verfahrenskontext : VerfahrenskontextArt3Abs4
  /-- Buchst. b Gedankenstrich 1: Herkunfts-MS zuvor aufgefordert? -/
  herkunftsMSVorherAufgefordert : Bool
  /-- Buchst. b Gedankenstrich 1: Herkunfts-MS hat nicht Folge geleistet oder Maßnahmen sind
      unzulänglich? -/
  herkunftsMSUntaetigOderUnzulaenglich : Option Bool
  /-- Buchst. b Gedankenstrich 2: Kommission und Herkunfts-MS vorab über Absicht unterrichtet? -/
  kommissionUndHerkunftsMSVorabUnterrichtet : Bool
  /-- Abs. 5: Liegt objektiv ein dringlicher Fall vor? -/
  dringlichkeitVorliegend : Option Bool
  /-- Abs. 5 Satz 2: Maßnahme so bald wie möglich mit Dringlichkeitsbegründung an Kommission und
      Herkunfts-MS mitgeteilt? -/
  dringlichkeitExPostMitBegruendungMitgeteilt : Option Bool
  /-- Abs. 6 (nicht-konstitutive Kommissionsprüfung): Hat die Kommission die Unvereinbarkeit mit
      dem Unionsrecht festgestellt und den Mitgliedstaat zur Abstandnahme bzw. unverzüglichen
      Einstellung aufgefordert? Wirkt nach Art. 3 Abs. 6 („Unbeschadet der Möglichkeit des
      Mitgliedstaates, die betreffenden Maßnahmen durchzuführen“) **nicht** als konstitutives
      Rechtsverbot (Auslöser für ggf. nachfolgendes Vertragsverletzungsverfahren nach Art. 258
      AEUV). -/
  kommissionStelltUnvereinbarkeitFest : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 4 Buchst. a (verbindliche EuGH-Linie Große Kammer Rs. C-376/22 *Google Ireland,
    Meta, TikTok*, bestätigt durch verb. Rs. C-662/22 & C-667/22 vom 30. 5. 2024):
    Materielle Voraussetzungen der Abweichungsmaßnahme. Generell-abstrakte nationale Gesetze für
    Kategorien von Diensten sind stets unzulässig (`.nein`). -/
def abweichungMateriellZulaessigArt3Abs4a (a : AbweichungLageArt3Abs4) : Ergebnis :=
  let typOk : Ergebnis := match a.massnahmentyp with
    | .individuellKonkretBestimmterDienst => .ja
    | .generellAbstraktesGesetzFuerKategorie => .nein
  let zielOk : Ergebnis := match a.schutzziel with
    | .sonstigesZiel => .nein
    | _ => .ja
  ergebnisUnd typOk
    (ergebnisUnd zielOk
      (ergebnisUnd (optionBoolZuErgebnis a.erforderlich)
        (ergebnisUnd (optionBoolZuErgebnis a.beeintraechtigungOderErnsthafteGefahr)
          (optionBoolZuErgebnis a.verhaeltnismaessig))))

/-- Art. 3 Abs. 4 Buchst. b und Abs. 5: Verfahrensrechtliche Voraussetzungen der Abweichung. -/
def abweichungVerfahrenZulaessigArt3Abs4bAbs5 (a : AbweichungLageArt3Abs4) : Ergebnis :=
  match a.verfahrenskontext with
  | .gerichtsOderStrafverfolgung => .ja
  | .regelVerwaltungsverfahren =>
    if !a.herkunftsMSVorherAufgefordert || !a.kommissionUndHerkunftsMSVorabUnterrichtet then .nein
    else optionBoolZuErgebnis a.herkunftsMSUntaetigOderUnzulaenglich
  | .dringlichkeitsfallArt3Abs5 =>
    ergebnisUnd (optionBoolZuErgebnis a.dringlichkeitVorliegend)
      (optionBoolZuErgebnis a.dringlichkeitExPostMitBegruendungMitgeteilt)

/-- Art. 3 Abs. 4–5 gesamt (verbindliche EuGH-Linie Große Kammer Rs. C-376/22 *Google Ireland,
    Meta, TikTok*, bestätigt durch verb. Rs. C-662/22 & C-667/22 vom 30. 5. 2024):
    Bestimmt die Rechtmäßigkeit der mitgliedstaatlichen Abweichungsmaßnahme allein nach Art. 3
    Abs. 4 und Abs. 5. Eine Kommissionsaufforderung nach Art. 3 Abs. 6 wirkt nicht konstitutiv
    auf die Rechtmäßigkeit nach Abs. 4–5 (vgl. `bewertungUnterEinbezugArt3Abs6`). -/
def pruefeAbweichungArt3Abs4 (a : AbweichungLageArt3Abs4) : Ergebnis :=
  ergebnisUnd (abweichungMateriellZulaessigArt3Abs4a a)
    (abweichungVerfahrenZulaessigArt3Abs4bAbs5 a)

/-- Art. 3 Abs. 6 (nicht-konstitutive Kommissionsprüfung): Ergänzende Gesamtbewertung unter
    Einbezug einer etwaigen Kommissionsaufforderung nach Art. 3 Abs. 6.
    Da Art. 3 Abs. 6 ausdrücklich „Unbeschadet der Möglichkeit des Mitgliedstaates, die
    betreffenden Maßnahmen durchzuführen“ gilt und lediglich eine Aufforderung zur Abstandnahme
    oder Einstellung begründet (ggf. Vorstufe eines Vertragsverletzungsverfahrens nach Art. 258
    AEUV), überschreibt eine negative Kommissionsstellungnahme (`some true`) ein nach Art. 3
    Abs. 4–5 rechtmäßiges Ergebnis **niemals** zu `.nein`, sondern belässt die Bewertung ehrlich
    als `.offen` (streitig / beanstandet). -/
def bewertungUnterEinbezugArt3Abs6 (a : AbweichungLageArt3Abs4) : Ergebnis :=
  match pruefeAbweichungArt3Abs4 a with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    match a.kommissionStelltUnvereinbarkeitFest with
    | some false => .ja
    | some true => .offen
    | none => .offen

/-- Vom EuGH (Große Kammer, Rs. C-376/22 *Google Ireland, Meta, TikTok*, bestätigt durch verb.
    Rs. C-662/22 & C-667/22 vom 30. 5. 2024) **verworfene** weite Wortlautlesart zu Art. 3 Abs. 4:
    Prüft die materiellen und verfahrensrechtlichen Voraussetzungen von Art. 3 Abs. 4–5 ohne die
    Einzelfall-Sperre gegen generell-abstrakte Kategoriegesetze (z. B. öKoPl-G), weil der
    Richtlinientext („im Hinblick auf einen bestimmten Dienst der Informationsgesellschaft“)
    generell-abstrakte Maßnahmen nicht ausdrücklich benennt.
    Dient ausschließlich dem historischen Vergleich und der Dokumentation der Text-vs.-EuGH-
    Transparenzspannung (keine gleichrangige Auslegungslesart). -/
def pruefeAbweichungArt3Abs4VerworfenAuchGenerellAbstrakt
    (a : AbweichungLageArt3Abs4) : Ergebnis :=
  let zielOk : Ergebnis := match a.schutzziel with
    | .sonstigesZiel => .nein
    | _ => .ja
  let materiellOhneEinzelfallSperre : Ergebnis :=
    ergebnisUnd zielOk
      (ergebnisUnd (optionBoolZuErgebnis a.erforderlich)
        (ergebnisUnd (optionBoolZuErgebnis a.beeintraechtigungOderErnsthafteGefahr)
          (optionBoolZuErgebnis a.verhaeltnismaessig)))
  ergebnisUnd materiellOhneEinzelfallSperre (abweichungVerfahrenZulaessigArt3Abs4bAbs5 a)

/-! ## Beispiele und Beweise -/

/-- Beispiel: Regulärer werbefinanzierter Online-Dienst in Irland. -/
def beispielOnlineDienst : InformationsgesellschaftsDienstLage where
  kategorie := .regulaererOnlineDienst
  wirtschaftlichInDerRegelGegenEntgelt := some true
  imFernabsatz := some true
  elektronischErbracht := some true
  aufIndividuellenAbruf := some true

/-- Beispiel: Feste Niederlassung in Irland. -/
def beispielNiederlassungIE : NiederlassungsLageArt2c where
  territorium := .mitgliedstaat .IE
  festeEinrichtungAufUnbestimmteZeit := some true
  tatsaechlicheWirtschaftstaetigkeit := some true
  nurTechnischeMittelOderAbrufbarkeit := false

/-- Beispiel: Bloßer Server-Standort in Deutschland (keine Niederlassung nach Art. 2 Buchst. c
    Satz 2 und ErwG 19). -/
def beispielNurServerDE : NiederlassungsLageArt2c where
  territorium := .mitgliedstaat .DE
  festeEinrichtungAufUnbestimmteZeit := some true
  tatsaechlicheWirtschaftstaetigkeit := some false
  nurTechnischeMittelOderAbrufbarkeit := true

/-- Beispiel: Niederlassung in einem Drittland (USA) — nicht vom Anwendungsbereich erfasst
    (ErwG 58). -/
def beispielNiederlassungUS : NiederlassungsLageArt2c where
  territorium := .drittland "US"
  festeEinrichtungAufUnbestimmteZeit := some true
  tatsaechlicheWirtschaftstaetigkeit := some true
  nurTechnischeMittelOderAbrufbarkeit := false

/-- Beispiel: Reguläre, nicht umgehende Ausgangslage für Art. 3 Abs. 1–2 (Anbieter in IE,
    Bestimmungsstaat DE). -/
def beispielHerkunftslandIEDE : HerkunftslandLageArt3 where
  anwendung := ⟨beispielOnlineDienst, beispielNiederlassungIE, .regulaer⟩
  bestimmungsMS := .DE
  anforderung := .ausuebungOnlineTaetigkeit true
  anhangAusnahme := .keine
  istUeberIPRBerufenePrivatrechtsnorm := false
  umgehung := ⟨some false, some false⟩

/-- Beispiel: Zulässige individuell-konkrete Abweichungsmaßnahme nach Art. 3 Abs. 4. -/
def beispielAbweichungZulaessig : AbweichungLageArt3Abs4 where
  massnahmentyp := .individuellKonkretBestimmterDienst
  schutzziel := .oeffentlicheOrdnung
  erforderlich := some true
  beeintraechtigungOderErnsthafteGefahr := some true
  verhaeltnismaessig := some true
  verfahrenskontext := .regelVerwaltungsverfahren
  herkunftsMSVorherAufgefordert := true
  herkunftsMSUntaetigOderUnzulaenglich := some true
  kommissionUndHerkunftsMSVorabUnterrichtet := true
  dringlichkeitVorliegend := some false
  dringlichkeitExPostMitBegruendungMitgeteilt := some false
  kommissionStelltUnvereinbarkeitFest := some false

/-- Art. 2 Buchst. a und c sowie ErwG 18–19, 58:
    * Regulärer Online-Dienst ist erfasst; Rundfunk, Offline-Warenlieferung, private E-Mail und
      Arbeitsverhältnis sind ausgeschlossen.
    * Bloße Server-Technik begründet niemals eine Niederlassung (selbst wenn sonstige Felder
      positiv gesetzt wären).
    * Drittlandsanbieter (z. B. USA) sind vom Anwendungsbereich der RL 2000/31/EG ausgeschlossen. -/
theorem art2_dienst_niederlassung_und_drittland :
    istDienstDerInformationsgesellschaft beispielOnlineDienst = .ja ∧
    istDienstDerInformationsgesellschaft
      { beispielOnlineDienst with kategorie := .rundfunkOderFernsehen } = .nein ∧
    istDienstDerInformationsgesellschaft
      { beispielOnlineDienst with kategorie := .privateIndividualKommunikation } = .nein ∧
    istDienstDerInformationsgesellschaft
      { beispielOnlineDienst with elektronischErbracht := none } = .offen ∧
    istNiedergelassenArt2c beispielNiederlassungIE = .ja ∧
    istNiedergelassenArt2c beispielNurServerDE = .nein ∧
    richtlinieAnwendbar ⟨beispielOnlineDienst, beispielNiederlassungIE, .regulaer⟩ = .ja ∧
    richtlinieAnwendbar ⟨beispielOnlineDienst, beispielNiederlassungUS, .regulaer⟩ = .nein := by
  decide

/-- Art. 2 Buchst. c Satz 2 (Allgemeinsatz): Bloße technische Mittel / Server begründen unabhängig
    von Territorium und sonstigen Angaben niemals eine Niederlassung. -/
theorem art2c_nur_server_nie_niederlassung (t : NiederlassungTerritorium)
    (f w : Option Bool) :
    istNiedergelassenArt2c ⟨t, f, w, true⟩ = .nein := rfl

/-- Art. 1 Abs. 5 und ErwG 16: Bereichsausnahmen einschließlich der Gegenausnahme für
    verkaufsfördernde Gewinnspiele ohne eigenständigen Geldeinsatz und ehrlicher `.offen`-Führung
    bei ungeklärter öffentlicher Befugnis eines Notars. -/
theorem art1_5_bereichsausnahmen_und_erwg16_gegenausnahme :
    istAusgeschlossenArt1Abs5 .besteuerung = .ja ∧
    istAusgeschlossenArt1Abs5 .datenschutzUndEPrivacy = .ja ∧
    istAusgeschlossenArt1Abs5 .kartellrecht = .ja ∧
    istAusgeschlossenArt1Abs5 .gerichtlicheVertretung = .ja ∧
    istAusgeschlossenArt1Abs5 (.notarielleTaetigkeit (some true)) = .ja ∧
    istAusgeschlossenArt1Abs5 (.notarielleTaetigkeit (some false)) = .nein ∧
    istAusgeschlossenArt1Abs5 (.notarielleTaetigkeit none) = .offen ∧
    -- Glücksspiel mit geldwertem Einsatz -> ausgeschlossen; verkaufsförderndes Gewinnspiel ohne
    -- eigenständigen Einsatz (ErwG 16) -> NICHT ausgeschlossen (fällt unter Art. 6 Buchst. d);
    -- widersprüchliche gleichzeitige Bejahung beider Merkmale -> ehrlich .offen:
    istAusgeschlossenArt1Abs5 (.gluecksspielOderGewinnspiel (some true) (some false)) = .ja ∧
    istAusgeschlossenArt1Abs5 (.gluecksspielOderGewinnspiel (some false) (some true)) = .nein ∧
    istAusgeschlossenArt1Abs5 (.gluecksspielOderGewinnspiel (some true) (some true)) = .offen ∧
    istAusgeschlossenArt1Abs5 (.gluecksspielOderGewinnspiel (some true) none) = .offen := by
  decide

/-- Art. 2 Buchst. e vs. `EuLawLean.Verbraucherrechte.istVerbraucher`:
    Beidseitige Dual-Use-Divergenz beim gemischten, aber nicht überwiegend gewerblichen Handeln
    (`gemischtGewerblichNichtUeberwiegend`) zwischen *Gruber* (`.nein`) und ErwG-17-Analogie
    (`.ja`), während rein privates, geringfügig gemischtes und überwiegend gewerbliches Handeln
    sowie juristische Personen übereinstimmen. -/
theorem art2e_verbraucher_dual_use_divergenz :
    istVerbraucherArt2e .gruberGeringfuegig .natuerlichePerson .reinPrivat = .ja ∧
    istVerbraucherArt2e .nichtUeberwiegendAnalogErwg17 .natuerlichePerson .reinPrivat = .ja ∧
    istVerbraucherArt2e .gruberGeringfuegig .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .nein ∧
    istVerbraucherArt2e .nichtUeberwiegendAnalogErwg17 .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .ja ∧
    istVerbraucherArt2e .gruberGeringfuegig .natuerlichePerson .gemischtSchwerpunktUnklar = .offen ∧
    istVerbraucherArt2e .gruberGeringfuegig .juristischePersonPrivat .reinPrivat = .nein := by
  decide

/-- Art. 2 Buchst. h: Online-Aufnahme- und -Ausübungsanforderungen (auch allgemeiner Art) fallen
    in den koordinierten Bereich; Waren als solche, Warenlieferung und Offline-Dienste nicht. -/
theorem art2h_koordinierter_bereich_abgrenzung :
    imKoordiniertenBereichArt2h .aufnahmeOnlineTaetigkeit = true ∧
    imKoordiniertenBereichArt2h (.ausuebungOnlineTaetigkeit false) = true ∧
    imKoordiniertenBereichArt2h (.ausuebungOnlineTaetigkeit true) = true ∧
    imKoordiniertenBereichArt2h .warenAlsSolche = false ∧
    imKoordiniertenBereichArt2h .warenlieferung = false ∧
    imKoordiniertenBereichArt2h .nichtElektronischerDienst = false := by
  decide

/-- Art. 3 Abs. 1–3, Anhang und *eDate Advertising* (verb. Rs. C-509/09 & C-161/10):
    * Im grenzüberschreitenden Regelfall (IE → DE) greifen sowohl Aufsichtspflicht (Abs. 1) als
      auch Beschränkungsverbot (Abs. 2).
    * Im reinen Inlandsfall (IE → IE) greift Abs. 1, aber nicht Abs. 2.
    * Eine Ausnahme im Anhang (z. B. Urheberrecht, Verbrauchervertrag, unaufgeforderte E-Mail)
      schließt nach Art. 3 Abs. 3 **sowohl Abs. 1 als auch Abs. 2** aus!
    * Vorvertragliche wesentliche Verbraucherinformationen trennen die Lesarten
      `.weitMitErwg56` (ausgenommen) vs. `.engNurVertragspflichten` (nicht ausgenommen).
    * Über das IPR berufene privatrechtliche Sachnormen (außerhalb des Anhangs) werden unter der
      verbindlichen *eDate*-Rechtsprechung erfasst (`.ja`), anders als unter der verworfenen
      historischen Vergleichsfunktion (`...VerworfenNurOeffentlichRechtlich` → `.nein`).
    * Umgehung nach ErwG 57 durchbricht Abs. 2; offene Umgehungsabsicht führt ehrlich zu `.offen`. -/
theorem art3_herkunftsland_anhang_und_umgehung :
    herkunftsstaatAufsichtspflichtArt3Abs1 .weitMitErwg56 beispielHerkunftslandIEDE = .ja ∧
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56 beispielHerkunftslandIEDE = .ja ∧
    herkunftsstaatAufsichtspflichtArt3Abs1 .weitMitErwg56
      { beispielHerkunftslandIEDE with bestimmungsMS := .IE } = .ja ∧
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56
      { beispielHerkunftslandIEDE with bestimmungsMS := .IE } = .nein ∧
    -- Anhang-Ausnahme schließt Abs. 1 UND Abs. 2 aus:
    herkunftsstaatAufsichtspflichtArt3Abs1 .weitMitErwg56
      { beispielHerkunftslandIEDE with anhangAusnahme := .verbrauchervertragSchuldverhaeltnis } = .nein ∧
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56
      { beispielHerkunftslandIEDE with anhangAusnahme := .verbrauchervertragSchuldverhaeltnis } = .nein ∧
    -- ErwG 56 Lesartentrennung bei vorvertraglichen wesentlichen Informationen:
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56
      { beispielHerkunftslandIEDE with anhangAusnahme := .verbraucherVorvertraglicheWesentlicheInfo } = .nein ∧
    herkunftslandFreiverkehrSperrtArt3Abs2 .engNurVertragspflichten
      { beispielHerkunftslandIEDE with anhangAusnahme := .verbraucherVorvertraglicheWesentlicheInfo } = .ja ∧
    -- eDate Advertising (C-509/09 & C-161/10): sachrechtliches Korrektiv gilt auch für über IPR
    -- berufene Privatrechtsnormen (im Gegensatz zur verworfenen rein öffentlich-rechtlichen Lesart):
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56
      { beispielHerkunftslandIEDE with istUeberIPRBerufenePrivatrechtsnorm := true } = .ja ∧
    herkunftslandFreiverkehrSperrtArt3Abs2VerworfenNurOeffentlichRechtlich .weitMitErwg56
      { beispielHerkunftslandIEDE with istUeberIPRBerufenePrivatrechtsnorm := true } = .nein ∧
    -- Umgehung nach ErwG 57 (positiv -> Sperre entfällt; offen -> ehrlich .offen):
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56
      { beispielHerkunftslandIEDE with umgehung := ⟨some true, some true⟩ } = .nein ∧
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56
      { beispielHerkunftslandIEDE with umgehung := ⟨some true, none⟩ } = .offen := by
  decide

/-- Art. 3 Abs. 3 Allgemeinsatz: Greift eine Ausnahme des Anhangs sicher (`.ja`), schließen
    sowohl Art. 3 Abs. 1 als auch Art. 3 Abs. 2 ausnahmslos `.nein` ab. -/
theorem art3_3_anhang_schliesst_abs1_und_abs2_aus
    (lAnhang : LesartVerbraucherVertragAnhang)
    (h : HerkunftslandLageArt3)
    (hAusn : greiftAnhangAusnahmeArt3Abs3 lAnhang h.anhangAusnahme = .ja) :
    herkunftsstaatAufsichtspflichtArt3Abs1 lAnhang h = .nein ∧
    herkunftslandFreiverkehrSperrtArt3Abs2 lAnhang h = .nein := by
  constructor
  · unfold herkunftsstaatAufsichtspflichtArt3Abs1
    by_cases hk : imKoordiniertenBereichArt2h h.anforderung = true
    · simp only [hk, Bool.not_true, Bool.false_eq_true, ↓reduceIte, hAusn, ergebnisNicht]
      cases richtlinieAnwendbar h.anwendung <;> rfl
    · simp [hk]
  · unfold herkunftslandFreiverkehrSperrtArt3Abs2
    by_cases hk : imKoordiniertenBereichArt2h h.anforderung = true
    · cases ht : h.anwendung.niederlassung.territorium with
      | drittland c => simp [hk]
      | mitgliedstaat ms =>
        by_cases hEq : (ms == h.bestimmungsMS) = true
        · simp [hk, hEq]
        · simp only [hk, Bool.not_true, Bool.false_eq_true, ↓reduceIte, hEq, hAusn,
            ergebnisNicht, ergebnisUnd]
          cases richtlinieAnwendbar h.anwendung <;> rfl
    · simp [hk]

/-- Cross-Act-Brücke zu `EuLawLean.RomI` (Anhang Gedankenstriche 5 und 6, ErwG 55):
    Ein in Irland niedergelassener Online-Anbieter, der seinen Dienst auf Deutschland ausrichtet
    und irisches Recht wählt, kann das zwingende deutsche Verbraucherrecht nach Art. 6 Abs. 2
    Rom-I-VO nicht über Art. 3 Abs. 2 RL 2000/31/EG aushebeln:
    * Art. 3 Abs. 2 RL 2000/31/EG sperrt nicht (Anhang Gedankenstrich 6 → `.nein`).
    * Die Rechtswahl zugunsten Irlands nach Art. 3 Rom-I-VO ist zulässig (Anhang Gedankenstrich 5).
    * Zugleich setzt sich der zwingende Verbraucherschutz Deutschlands nach Art. 6 Abs. 2 Rom-I-VO
      durch (`.ja`), wenn irisches Recht im Streitpunkt ungünstiger ist. -/
theorem anhang_romi_art3_und_art6_bruecke :
    let rw : RomI.RechtswahlAnfrage := {
      romIGilt := true
      wahl := .ausdruecklich (.mitgliedstaat .IE)
      nurVertragsteil := false
      nachtraeglicheAenderung := false
      einigungWirksam := some true
    }
    let vv : RomI.VerbraucherVertragAnfrage := {
      istVerbraucher := true
      istUnternehmer := true
      verbraucherAufenthalt := .mitgliedstaat .DE
      uebtTaetigkeitImVerbraucherstaatAus := false
      richtetTaetigkeitAufVerbraucherstaatAus := true
      vertragInTaetigkeitsbereich := true
      vertragsart := .allgemein
      gewaehltesRecht := some (.mitgliedstaat .IE)
      gewaehltesRechtMindestensEbensoGuenstig := some false
    }
    herkunftslandFreiverkehrSperrtArt3Abs2 .weitMitErwg56
      { beispielHerkunftslandIEDE with anhangAusnahme := .verbrauchervertragSchuldverhaeltnis } = .nein ∧
    rechtswahlUnterECommerceUndRomI rw = .bestimmt (.mitgliedstaat .IE) ∧
    verbraucherSchutzUnterECommerceUndRomI vv = (.bestimmt (.mitgliedstaat .DE), .ja) := by
  decide

/-- Art. 3 Abs. 4–6 und EuGH Große Kammer Rs. C-376/22 (*Google Ireland, Meta, TikTok*,
    bestätigt durch verb. Rs. C-662/22 & C-667/22 vom 30. 5. 2024):
    * Individuell-konkrete Maßnahme im ordnungsgemäßen Verfahren → `.ja`.
    * **Generell-abstraktes Plattformgesetz (öKoPl-G-Konstellation)**: unter der verbindlichen
      EuGH-Linie (`pruefeAbweichungArt3Abs4`) stets `.nein`, selbst wenn alle übrigen
      Voraussetzungen erfüllt sind (während die verworfene Wortlautlesart
      `pruefeAbweichungArt3Abs4VerworfenAuchGenerellAbstrakt` `.ja` geliefert hätte).
    * Fehlendes Vorverfahren (ohne vorherige Aufforderung oder Vorabunterrichtung) → `.nein`.
    * Gerichts- oder strafrechtliche Ermittlungsverfahren befreien von Buchst. b (`.ja`).
    * Dringlichkeitsfall nach Abs. 5: zulässig nur bei objektiver Dringlichkeit und Ex-post-
      Mitteilung mit Dringlichkeitsbegründung (fehlt letztere → `.nein`).
    * **Art. 3 Abs. 6 nicht-konstitutiv:** Stellt die Kommission nach Abs. 6 Unvereinbarkeit fest,
      bleibt die eigenständige Art.-3-Abs.-4–5-Prüfung `.ja`, und die ergänzende Gesamtbewertung
      `bewertungUnterEinbezugArt3Abs6` liefert `.offen` (keine konstitutive Umwandlung in `.nein`)!
    * Offene Verhältnismäßigkeit → ehrlich `.offen`. -/
theorem art3_4_bis_6_abweichung_und_eugh_c376_22 :
    pruefeAbweichungArt3Abs4 beispielAbweichungZulaessig = .ja ∧
    bewertungUnterEinbezugArt3Abs6 beispielAbweichungZulaessig = .ja ∧
    -- EuGH C-376/22 (bestätigt durch C-662/22 & C-667/22): generell-abstraktes Gesetz unzulässig:
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with
          massnahmentyp := .generellAbstraktesGesetzFuerKategorie } = .nein ∧
    pruefeAbweichungArt3Abs4VerworfenAuchGenerellAbstrakt
      { beispielAbweichungZulaessig with
          massnahmentyp := .generellAbstraktesGesetzFuerKategorie } = .ja ∧
    -- Fehlendes Vorverfahren nach Buchst. b -> .nein:
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with herkunftsMSVorherAufgefordert := false } = .nein ∧
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with kommissionUndHerkunftsMSVorabUnterrichtet := false } = .nein ∧
    -- Gerichts-/Strafverfolgungsverfahren befreit von Buchst. b:
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with
          verfahrenskontext := .gerichtsOderStrafverfolgung
          herkunftsMSVorherAufgefordert := false
          kommissionUndHerkunftsMSVorabUnterrichtet := false } = .ja ∧
    -- Dringlichkeit nach Abs. 5:
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with
          verfahrenskontext := .dringlichkeitsfallArt3Abs5
          herkunftsMSVorherAufgefordert := false
          kommissionUndHerkunftsMSVorabUnterrichtet := false
          dringlichkeitVorliegend := some true
          dringlichkeitExPostMitBegruendungMitgeteilt := some true } = .ja ∧
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with
          verfahrenskontext := .dringlichkeitsfallArt3Abs5
          dringlichkeitVorliegend := some true
          dringlichkeitExPostMitBegruendungMitgeteilt := some false } = .nein ∧
    -- Art. 3 Abs. 6 Kommissionsaufforderung ist NICHT konstitutiv (Abs. 4–5 bleibt .ja,
    -- Gesamtbewertung mit Abs. 6 wird .offen statt .nein):
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with kommissionStelltUnvereinbarkeitFest := some true } = .ja ∧
    bewertungUnterEinbezugArt3Abs6
      { beispielAbweichungZulaessig with kommissionStelltUnvereinbarkeitFest := some true } = .offen ∧
    -- Offene Verhältnismäßigkeit -> ehrlich .offen:
    pruefeAbweichungArt3Abs4
      { beispielAbweichungZulaessig with verhaeltnismaessig := none } = .offen := by
  decide

/-- Art. 3 Abs. 6 Allgemeinsatz: Die Rechtmäßigkeit nach Art. 3 Abs. 4–5 (`pruefeAbweichungArt3Abs4`)
    ist unabhängig von einer Kommissionsstellungnahme nach Art. 3 Abs. 6, und eine negative
    Kommissionsaufforderung (`some true`) verwandelt eine nach Art. 3 Abs. 4–5 zulässige Maßnahme
    unter `bewertungUnterEinbezugArt3Abs6` niemals konstitutiv in `.nein` (sondern belässt `.offen`). -/
theorem art3_6_kommission_nicht_konstitutiv (a : AbweichungLageArt3Abs4)
    (k : Option Bool) (hOk : pruefeAbweichungArt3Abs4 a = .ja) :
    pruefeAbweichungArt3Abs4 { a with kommissionStelltUnvereinbarkeitFest := k } = .ja ∧
    bewertungUnterEinbezugArt3Abs6 { a with kommissionStelltUnvereinbarkeitFest := some true } = .offen := by
  have hInv : pruefeAbweichungArt3Abs4 { a with kommissionStelltUnvereinbarkeitFest := k } =
      pruefeAbweichungArt3Abs4 a := rfl
  have hInvTrue : pruefeAbweichungArt3Abs4 { a with kommissionStelltUnvereinbarkeitFest := some true } =
      pruefeAbweichungArt3Abs4 a := rfl
  constructor
  · rw [hInv, hOk]
  · simp [bewertungUnterEinbezugArt3Abs6, hInvTrue, hOk]

/-- EuGH C-376/22 Allgemeinsatz: Unter der verbindlichen Rechtsprechung der Großen Kammer
    (Rs. C-376/22 *Google Ireland, Meta, TikTok*, bestätigt durch verb. Rs. C-662/22 & C-667/22
    vom 30. 5. 2024) ist jede generell-abstrakte nationale Regelung unabhängig von Schutzziel,
    Verhältnismäßigkeit, Dringlichkeit oder Verfahren nach Art. 3 Abs. 4 unzulässig (`.nein`). -/
theorem art3_4_eugh_c376_22_generell_abstrakt_stets_unzulaessig
    (a : AbweichungLageArt3Abs4)
    (hGen : a.massnahmentyp = .generellAbstraktesGesetzFuerKategorie) :
    pruefeAbweichungArt3Abs4 a = .nein ∧
    bewertungUnterEinbezugArt3Abs6 a = .nein := by
  have h45 : pruefeAbweichungArt3Abs4 a = .nein := by
    simp [pruefeAbweichungArt3Abs4, abweichungMateriellZulaessigArt3Abs4a, hGen, ergebnisUnd]
  exact ⟨h45, by simp [bewertungUnterEinbezugArt3Abs6, h45]⟩

/-- Nicht-leerer Text-vs.-EuGH-Divergenznachweis zu Art. 3 Abs. 4 (Transparenzrisiko des
    Wortlauts „im Hinblick auf einen bestimmten Dienst der Informationsgesellschaft“):
    Für ein generell-abstraktes nationales Plattformgesetz (öKoPl-G-Konstellation), das alle
    übrigen Voraussetzungen des Art. 3 Abs. 4 erfüllt, führt die verbindliche EuGH-Rechtsprechung
    (Große Kammer Rs. C-376/22, bestätigt durch verb. Rs. C-662/22 & C-667/22) zu `.nein`,
    während die verworfene weite Wortlautlesart `.ja` ergeben hätte. -/
theorem art3_4_eugh_c376_22_text_vs_eugh_divergenz :
    let koplGKonstellation : AbweichungLageArt3Abs4 :=
      { beispielAbweichungZulaessig with
          massnahmentyp := .generellAbstraktesGesetzFuerKategorie }
    pruefeAbweichungArt3Abs4 koplGKonstellation = .nein ∧
    pruefeAbweichungArt3Abs4VerworfenAuchGenerellAbstrakt koplGKonstellation = .ja := by
  decide

end EuLawLean.ECommerce
