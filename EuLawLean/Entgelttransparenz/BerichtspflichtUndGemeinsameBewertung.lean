import EuLawLean.Entgelttransparenz.GeltungTransparenzUndAuskunft

/-!
# Entgelttransparenz-Richtlinie (RL (EU) 2023/970): Berichtspflicht, Gemeinsame Entgeltbewertung, Datenschutz, Sozialer Dialog und Stichtags-Zeitleiste (Art. 9–13, 27–36)

Rechtsakt: Richtlinie (EU) 2023/970 des Europäischen Parlaments und des Rates vom 10. Mai 2023
(ABl. L 132 vom 17. 5. 2023, S. 21; CELEX `32023L0970`, Stand `11. 12. 2026`).

Modelliert:
* **Vollständige Stichtags-Zeitleiste (Art. 9, 29, 31, 34, 35, 36):**
  - `17. 5. 2023` (`20230517`): Veröffentlichung im Amtsblatt L 132/21;
  - `6. 6. 2023` (`20230606`): Inkrafttreten am 20. Tag nach Veröffentlichung (`Art. 36`);
  - `7. 6. 2026` (`20260607`): Umsetzungsstichtag der Mitgliedstaaten samt Folgenabschätzung für
    Arbeitnehmer und Arbeitgeber mit `< 250` Arbeitnehmern (`Art. 34 Abs. 1`);
  - `7. 6. 2027` (`20270607`): Erster Berichtsstichtag für Arbeitgeber mit `≥ 250` (jährlich) und
    `150–249` Arbeitnehmern (alle 3 Jahre) für das Bezugsjahr 2026 (`Art. 9 Abs. 2–3`);
  - `31. 1. 2028` (`20280131`): Erste jährliche Eurostat-Übermittlung unbereinigter nationaler
    Entgeltgefälle-Statistiken für das Bezugsjahr 2026 (`Art. 31`);
  - `7. 6. 2028` (`20280607`): Erste zweijährliche Datenübermittlung der Mitgliedstaaten an die
    Kommission (`Art. 29 Abs. 4`);
  - `7. 6. 2031` (`20310607`): Erster Berichtsstichtag für Arbeitgeber mit `100–149` Arbeitnehmern
    (alle 3 Jahre, `Art. 9 Abs. 4`) sowie Umsetzungsbericht der Mitgliedstaaten (`Art. 35 Abs. 1`);
  - `7. 6. 2033` (`20330607`): Überprüfungsbericht der Kommission an Parlament und Rat u. a. zu den
    Größenschwellen (`Art. 9–10`) und der `5-%`-Schwelle (`Art. 35 Abs. 2`).
* **Art. 9 (Berichterstattung über das geschlechtsspezifische Entgeltgefälle):** Gestaffelte
  Größenschwellen (`99/100`, `149/150`, `249/250`), alle sieben Berichtspflichtinhalte (`Abs. 1
  Buchst. a–g`), Leitungsbestätigung nach Anhörung und Methodenzugang (`Abs. 6`), Übermittlung an
  Überwachungsstelle (`Abs. 7`), Verwaltungsdaten-Entlastung strikt nur für `Buchst. a–f` (`Abs. 8`),
  Bereitstellung von `Buchst. g` samt **4-Jahres-Rückblick** (`Abs. 9`) sowie Erläuterungs- und
  Abhilfepflicht (`Abs. 10`) unter ausdrücklicher Herausarbeitung der Fristasymmetrie gegenüber
  `Art. 7 Abs. 4` (Art. 9 Abs. 10 normiert **keine** starre 2-Monats-Frist, sondern in DE/EN/FR
  lediglich „innerhalb einer angemessenen Frist“).
* **Art. 10 (Gemeinsame Entgeltbewertung):** Kumulative Auslösung (`Abs. 1 Buchst. a ∧ b ∧ c`) bei
  `≥ 5 %` (`500 bp`, exakte Kante `499` vs. `500 bp`) in einer beliebigen Arbeitnehmergruppe,
  fehlender Rechtfertigung durch objektive geschlechtsneutrale Kriterien (`Option Bool` / `.offen`)
  und unterbliebener Korrektur binnen **6 Monaten** (`6` vs. `7` Monate), inkl. Lesarten für
  freiwillige vs. national verpflichtende Berichterstattung unter `100` Arbeitnehmern; sieben
  Pflichtinhalte (`Abs. 2 Buchst. a–g`); sowie **DE vs. EN/FR Sprachdivergenz** in `Art. 10 Abs. 4`
  (EN „within a reasonable period of time“ / FR „dans un délai raisonnable“ fehlt im deutschen
  Normtext des Art. 10 Abs. 4 vollständig!).
* **Art. 11 (Unterstützung für Arbeitgeber `< 250` Arbeitnehmer):** Technische Hilfe und Schulungen
  an der Kante `249` vs. `250`.
* **Art. 12 (Datenschutz):** DSGVO-Bindung (`Abs. 1`), strikte Zweckbindung (`Abs. 2`),
  mitgliedstaatliche Schutzoption gegen direkte oder indirekte Re-Identifizierung bei kleinen
  Gruppen mit Umlenkung auf Arbeitnehmervertreter, Arbeitsaufsichtsbehörde oder
  Gleichbehandlungsstelle (`Abs. 3 Satz 1–2`) sowie uneingeschränkter Zugang für die
  Überwachungsstelle nach Art. 29 (`Abs. 3 Satz 3`).
* **Art. 13, 27–35:** Sozialer Dialog, Mindestschutz und Verschlechterungsverbot (`Art. 27`),
  Gleichbehandlungsstellen und Überwachungsstelle (`Art. 28–29`), Tarifautonomie (`Art. 30`),
  Eurostat-Statistik (`Art. 31`), Übertragung auf Sozialpartner (`Art. 33`) sowie Umsetzung und
  Überprüfung (`Art. 34–35`).

Nicht modelliert:
* National unterschiedliche Zählregeln für die Arbeitnehmerzahl (ErwG 34 verweist orientierend auf
  Empfehlung 2003/361/EG, ohne vollharmonisierte Kopfzahl- oder Vollzeitäquivalent-Berechnung).
* Detaillierte nationale Ausgestaltung von Entgelttransparenzsiegeln (ErwG 42) sowie statistische
  Mikrodaten-Verknüpfung zwischen Finanz- und Sozialversicherungsbehörden (`Art. 9 Abs. 8`).
-/

namespace EuLawLean.Entgelttransparenz

open EuLawLean

/-! ## Wörtliche Zitate (`32023L0970`, Art. 9–13, 27–36 und Erwägungsgründe) -/

def erwG43_gemeinsameBewertungFrist : Zitat := zitat "32023L0970" "ErwG 43"
  "Gemeinsame Entgeltbewertungen sollten innerhalb einer angemessenen Frist dazu führen, dass geschlechtsspezifische Entgeltdiskriminierungen beseitigt werden, indem Abhilfemaßnahmen angenommen werden."

def art9_1_a_bis_g : Zitat := zitat "32023L0970" "Art. 9 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass Arbeitgeber folgende Informationen zu ihrer Organisation gemäß diesem Artikel zur Verfügung stellen:"

def art9_1_g : Zitat := zitat "32023L0970" "Art. 9 Abs. 1 Buchst. g"
  "das geschlechtsspezifische Entgeltgefälle zwischen Arbeitnehmern bei Gruppen von Arbeitnehmern, nach dem normalen Grundlohn oder -gehalt sowie nach ergänzenden oder variablen Bestandteilen aufgeschlüsselt."

def art9_2 : Zitat := zitat "32023L0970" "Art. 9 Abs. 2"
  "Arbeitgeber mit 250 oder mehr Arbeitnehmern haben bis zum 7. Juni 2027 und in jedem darauf folgenden Jahr die Informationen nach Absatz 1 in Bezug auf das vorangehende Kalenderjahr vorzulegen."

def art9_3 : Zitat := zitat "32023L0970" "Art. 9 Abs. 3"
  "Arbeitgeber mit 150 bis 249 Arbeitnehmern haben bis zum 7. Juni 2027 und danach alle drei Jahre die Informationen nach Absatz 1 in Bezug auf das vorangehende Kalenderjahr vorzulegen."

def art9_4 : Zitat := zitat "32023L0970" "Art. 9 Abs. 4"
  "Arbeitgeber mit 100 bis 149 Arbeitnehmern haben bis zum 7. Juni 2031 und danach alle drei Jahre die Informationen nach Absatz 1 in Bezug auf das vorangehende Kalenderjahr vorzulegen."

def art9_5 : Zitat := zitat "32023L0970" "Art. 9 Abs. 5"
  "Die Mitgliedstaaten hindern Arbeitgeber mit weniger als 100 Arbeitnehmern nicht daran, die in Absatz 1 festgelegten Informationen auf freiwilliger Basis vorzulegen. Die Mitgliedstaaten können nach Maßgabe des nationalen Rechts von Arbeitgebern mit weniger als 100 Arbeitnehmern verlangen, Informationen über das Entgelt vorzulegen."

def art9_6 : Zitat := zitat "32023L0970" "Art. 9 Abs. 6"
  "Die Richtigkeit der Angaben wird von der Leitungsebene des Arbeitgebers nach Anhörung der Arbeitnehmervertreter bestätigt. Die Arbeitnehmervertreter haben Zugang zu den vom Arbeitgeber angewandten Methoden."

def art9_8 : Zitat := zitat "32023L0970" "Art. 9 Abs. 8"
  "Die Mitgliedstaaten können die in Absatz 1 Buchstaben a bis f des vorliegenden Artikels genannten Informationen selbst auf der Grundlage von Verwaltungsdaten wie etwa Daten, die Arbeitgeber den Steuer- oder Sozialversicherungsbehörden übermitteln, zusammenstellen. Diese Informationen sind gemäß Artikel 29 Absatz 3 Buchstabe c zu veröffentlichen."

def art9_9 : Zitat := zitat "32023L0970" "Art. 9 Abs. 9"
  "Arbeitgeber stellen allen ihren Arbeitnehmern und den Arbeitnehmervertretern ihrer Arbeitnehmer die in Absatz 1 Buchstabe g genannten Informationen zur Verfügung. Arbeitgeber stellen die Informationen auf Ersuchen der Arbeitsaufsichtsbehörde und der Gleichbehandlungsstelle zur Verfügung. Soweit verfügbar, sind auf Anfrage auch die Informationen der vorangegangenen vier Jahre zur Verfügung zu stellen."

def art9_10 : Zitat := zitat "32023L0970" "Art. 9 Abs. 10"
  "Arbeitnehmer, Arbeitnehmervertreter, Arbeitsaufsichtsbehörden und Gleichbehandlungsstellen haben das Recht, von Arbeitgebern zusätzliche Klarstellungen und Einzelheiten zu allen bereitgestellten Daten, einschließlich Erläuterungen zu etwaigen geschlechtsspezifischen Entgeltunterschieden, zu verlangen. Arbeitgeber übermitteln auf entsprechende Anfrage innerhalb einer angemessenen Frist eine begründete Antwort. Sind geschlechtsspezifische Entgeltunterschiede nicht durch objektive, geschlechtsneutrale Kriterien gerechtfertigt, so haben Arbeitgeber innerhalb einer angemessenen Frist in enger Zusammenarbeit mit den Arbeitnehmervertretern, der Arbeitsaufsichtsbehörde und/oder der Gleichbehandlungsstelle Abhilfe zu schaffen."

def art10_1 : Zitat := zitat "32023L0970" "Art. 10 Abs. 1"
  "Die Mitgliedstaaten ergreifen geeignete Maßnahmen, um sicherzustellen, dass Arbeitgeber, die Berichterstattungspflichten nach Artikel 9 unterliegen, in Zusammenarbeit mit ihren Arbeitnehmervertretern eine gemeinsame Entgeltbewertung vornehmen, wenn alle der folgenden Bedingungen erfüllt sind:"

def art10_1_a : Zitat := zitat "32023L0970" "Art. 10 Abs. 1 Buchst. a"
  "aus der Berichterstattung über das Entgelt ergibt sich ein Unterschied bei der durchschnittlichen Entgelthöhe von Arbeitnehmerinnen und Arbeitnehmern in Höhe von mindestens 5 Prozent in einer Gruppe von Arbeitnehmern;"

def art10_1_b : Zitat := zitat "32023L0970" "Art. 10 Abs. 1 Buchst. b"
  "der Arbeitgeber hat einen solchen Unterschied bei der durchschnittlichen Entgelthöhe nicht auf der Grundlage objektiver, geschlechtsneutraler Kriterien gerechtfertigt;"

def art10_1_c : Zitat := zitat "32023L0970" "Art. 10 Abs. 1 Buchst. c"
  "der Arbeitgeber hat einen solchen ungerechtfertigten Unterschied bei der durchschnittlichen Entgelthöhe innerhalb von sechs Monaten nach dem Tag der Berichterstattung über das Entgelt nicht korrigiert."

def art10_4 : Zitat := zitat "32023L0970" "Art. 10 Abs. 4"
  "Bei der Umsetzung der Maßnahmen aus der gemeinsamen Entgeltbewertung hat der Arbeitgeber in enger Zusammenarbeit mit den Arbeitnehmervertretern entsprechend den nationalen Rechtsvorschriften und/oder Gepflogenheiten für die ungerechtfertigten Entgeltunterschiede Abhilfe zu schaffen."

def art11_unterstuetzung : Zitat := zitat "32023L0970" "Art. 11"
  "Die Mitgliedstaaten bieten Arbeitgebern mit weniger als 250 Arbeitnehmern und den betreffenden Arbeitnehmervertretern Unterstützung in Form von technischer Hilfe und Schulungen, um die Einhaltung der in dieser Richtlinie festgelegten Verpflichtungen zu erleichtern."

def art12_1 : Zitat := zitat "32023L0970" "Art. 12 Abs. 1"
  "Soweit Informationen, die im Rahmen von Maßnahmen nach den Artikeln 7, 9 und 10 übermittelt werden, mit der Verarbeitung personenbezogener Daten verbunden sind, werden sie im Einklang mit der Verordnung (EU) 2016/679 bereitgestellt."

def art12_2 : Zitat := zitat "32023L0970" "Art. 12 Abs. 2"
  "Personenbezogene Daten, die gemäß den Artikeln 7, 9 oder 10 dieser Richtlinie verarbeitet werden, dürfen nicht für andere Zwecke als die Anwendung des Grundsatzes des gleichen Entgelts verwendet werden."

def art12_3 : Zitat := zitat "32023L0970" "Art. 12 Abs. 3"
  "Die Mitgliedstaaten können beschließen, dass in Fällen, in denen die Offenlegung von Informationen nach den Artikeln 7, 9 und 10 zur unmittelbaren oder mittelbaren Offenlegung des Entgelts eines bestimmbaren Arbeitnehmers führen würde, nur die Arbeitnehmervertreter, die Arbeitsaufsichtsbehörde oder die Gleichbehandlungsstelle Zugang zu den betreffenden Informationen haben. Die Arbeitnehmervertreter oder die Gleichbehandlungsstelle beraten Arbeitnehmer über mögliche Ansprüche nach dieser Richtlinie, ohne dass die tatsächlichen Entgelthöhen einzelner Arbeitnehmer, die gleiche oder gleichwertige Arbeit verrichten, offengelegt wird. Für Zwecke der Überwachung gemäß Artikel 29 werden die Informationen uneingeschränkt zugänglich gemacht."

def art13_sozialerDialog : Zitat := zitat "32023L0970" "Art. 13"
  "Die Mitgliedstaaten ergreifen unbeschadet der Autonomie der Sozialpartner und im Einklang mit den nationalen Rechtsvorschriften und Gepflogenheiten geeignete Maßnahmen, um sicherzustellen, dass die Sozialpartner wirksam einbezogen werden, indem die in dieser Richtlinie festgelegten Rechte und Pflichten erörtert werden, gegebenenfalls auf ihr Ersuchen."

def art27_schutzniveau : Zitat := zitat "32023L0970" "Art. 27 Abs. 1–2"
  "Die Mitgliedstaaten können Vorschriften beibehalten oder einführen, die für die Arbeitnehmer günstiger sind als die Bestimmungen dieser Richtlinie."

def art27_2 : Zitat := zitat "32023L0970" "Art. 27 Abs. 2"
  "Die Umsetzung dieser Richtlinie darf keinesfalls als Rechtfertigung für eine Absenkung des Schutzniveaus in den von dieser Richtlinie erfassten Bereichen benutzt werden."

def art29_4 : Zitat := zitat "32023L0970" "Art. 29 Abs. 4"
  "Die Mitgliedstaaten übermitteln der Kommission bis zum 7. Juni 2028 und danach alle zwei Jahre in einer einzigen Vorlage die in Absatz 3 Buchstaben c, d und e genannten Daten."

def art31_statistik : Zitat := zitat "32023L0970" "Art. 31"
  "Die in Absatz 1 genannten Daten werden ab dem 31. Januar 2028 für das Bezugsjahr 2026 übermittelt."

def art34_1 : Zitat := zitat "32023L0970" "Art. 34 Abs. 1"
  "Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich sind, um dieser Richtlinie bis zum 7. Juni 2026 nachzukommen. Sie setzen die Kommission unverzüglich davon in Kenntnis."

def art34_1_uabs2 : Zitat := zitat "32023L0970" "Art. 34 Abs. 1 UAbs. 2"
  "Wenn sie die Kommission in Kenntnis setzen, übermitteln die Mitgliedstaaten der Kommission auch eine Zusammenfassung der Ergebnisse einer Bewertung zu den Auswirkungen ihrer Umsetzungsmaßnahmen auf Arbeitnehmer sowie auf Arbeitgeber mit weniger als 250 Arbeitnehmern und einen Verweis darauf, wo diese Bewertung veröffentlicht wird."

def art35_1 : Zitat := zitat "32023L0970" "Art. 35 Abs. 1"
  "Die Mitgliedstaaten informieren die Kommission bis zum 7. Juni 2031 über die Durchführung dieser Richtlinie und ihre Auswirkungen in der Praxis."

def art35_2 : Zitat := zitat "32023L0970" "Art. 35 Abs. 2"
  "Bis zum 7. Juni 2033 legt die Kommission dem Europäischen Parlament und dem Rat einen Bericht über die Umsetzung dieser Richtlinie vor. In dem Bericht werden unter anderem die Schwellenwerte für Arbeitgeber gemäß den Artikeln 9 und 10 sowie der Schwellenwert von 5 % für die gemeinsame Entgeltbewertung gemäß Artikel 10 Absatz 1 geprüft."

def art36_inkrafttreten : Zitat := zitat "32023L0970" "Art. 36"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der Europäischen Union in Kraft."

/-! ## 1. Vollständige Stichtags-Zeitleiste (Art. 9, 29, 31, 34, 35, 36) -/

/-- Veröffentlichung im Amtsblatt L 132/21: `17. Mai 2023`. -/
def stichtagVeroeffentlichung : DatumZahl := 20230517

/-- Inkrafttreten (20. Tag nach Veröffentlichung, Art. 36): `6. Juni 2023`. -/
def stichtagInkrafttretenArt36 : DatumZahl := 20230606

/-- Umsetzungsstichtag der Mitgliedstaaten (Art. 34 Abs. 1): `7. Juni 2026`. -/
def stichtagUmsetzungArt34 : DatumZahl := 20260607

/-- Erster Berichtsstichtag für Arbeitgeber mit `≥ 250` und `150–249` Arbeitnehmern
    (Art. 9 Abs. 2–3): `7. Juni 2027` (für das Bezugsjahr 2026). -/
def stichtagBerichtAb150Art9 : DatumZahl := 20270607

/-- Erste jährliche Eurostat-Übermittlung nationaler Entgeltgefälle-Statistiken für das
    Bezugsjahr 2026 (Art. 31 Abs. 2): `31. Januar 2028`. -/
def stichtagStatistikEurostatArt31 : DatumZahl := 20280131

/-- Erste zweijährliche Datenübermittlung der Mitgliedstaaten an die Kommission
    (Art. 29 Abs. 4): `7. Juni 2028`. -/
def stichtagKommissionDatenArt29Abs4 : DatumZahl := 20280607

/-- Erster Berichtsstichtag für Arbeitgeber mit `100–149` Arbeitnehmern (Art. 9 Abs. 4) sowie
    Frist für den mitgliedstaatlichen Durchführungsbericht (Art. 35 Abs. 1): `7. Juni 2031`. -/
def stichtagBericht100Bis149UndUeberpruefung2031 : DatumZahl := 20310607

/-- Frist für den Kommissionsbericht an Parlament und Rat u. a. zu den Schwellenwerten der
    Art. 9 und 10 sowie der `5-%`-Auslöseschwelle (Art. 35 Abs. 2): `7. Juni 2033`. -/
def stichtagKommissionsberichtArt35Abs2 : DatumZahl := 20330607

/-- Art. 34 Abs. 1: Ist die Umsetzungsfrist am `datum` bereits eingetreten (`datum ≥ 20260607`)? -/
def umsetzungspflichtAktivArt34 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagUmsetzungArt34

/-- Art. 31 Abs. 2: Ist die jährliche Eurostat-Statistikübermittlungspflicht ab `31. 1. 2028`
    aktiv? -/
def statistikPflichtAktivArt31 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagStatistikEurostatArt31

/-- Art. 29 Abs. 4: Ist die Übermittlungspflicht der Mitgliedstaaten an die Kommission ab
    `7. 6. 2028` aktiv? -/
def kommissionDatenpflichtAktivArt29Abs4 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagKommissionDatenArt29Abs4

/-- Art. 35 Abs. 1: Ist die Frist für die mitgliedstaatliche Durchführungsberichterstattung am
    `7. 6. 2031` erreicht? -/
def msUeberpruefungsberichtFaelligArt35Abs1 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagBericht100Bis149UndUeberpruefung2031

/-- Art. 35 Abs. 2: Ist die Frist für den Kommissions-Überprüfungsbericht am `7. 6. 2033` erreicht? -/
def kommissionsberichtFaelligArt35Abs2 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagKommissionsberichtArt35Abs2

/-! ## 2. Berichterstattung über das geschlechtsspezifische Entgeltgefälle (Art. 9) -/

/-- Größenschwellen der Berichtspflicht nach Art. 9 Abs. 2–5. -/
def schwelleBericht100Art9 : Nat := 100
def schwelleBericht150Art9 : Nat := 150
def schwelleBericht250Art9 : Nat := 250

/-- Rückblickzeitraum für historische Berichtsdaten nach Art. 9 Abs. 9 und Art. 29 Abs. 3 Buchst. c:
    **4 Jahre**. -/
def rueckblickJahreArt9Und29 : Nat := 4

/-- Berichterstattungsregime eines Arbeitgebers nach seiner Beschäftigtenzahl (Art. 9 Abs. 2–5). -/
inductive BerichterstattungsRegimeArt9 where
  /-- `≥ 250` Arbeitnehmer: jährliche Berichterstattung ab `7. Juni 2027` (Art. 9 Abs. 2). -/
  | jaehrlichAb2027
  /-- `150–249` Arbeitnehmer: dreijährliche Berichterstattung ab `7. Juni 2027` (Art. 9 Abs. 3). -/
  | alleDreiJahreAb2027
  /-- `100–149` Arbeitnehmer: dreijährliche Berichterstattung ab `7. Juni 2031` (Art. 9 Abs. 4). -/
  | alleDreiJahreAb2031
  /-- `< 100` Arbeitnehmer: keine EU-Pflicht; freiwillige Vorlage stets zulässig, nationale
      Pflicht nach Maßgabe des Mitgliedstaats möglich (Art. 9 Abs. 5). -/
  | freiwilligOderNational
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2–5: Bestimmt das Berichterstattungsregime anhand der Arbeitnehmerzahl. -/
def bestimmeBerichtsregimeArt9 (arbeitnehmerzahl : Nat) : BerichterstattungsRegimeArt9 :=
  if arbeitnehmerzahl ≥ schwelleBericht250Art9 then .jaehrlichAb2027
  else if arbeitnehmerzahl ≥ schwelleBericht150Art9 then .alleDreiJahreAb2027
  else if arbeitnehmerzahl ≥ schwelleBericht100Art9 then .alleDreiJahreAb2031
  else .freiwilligOderNational

/-- Erster unionsrechtlicher Berichtsstichtag für das jeweilige Regime (`none` bei `< 100` AN). -/
def ersterEuBerichtsstichtagArt9 : BerichterstattungsRegimeArt9 → Option DatumZahl
  | .jaehrlichAb2027 => some stichtagBerichtAb150Art9
  | .alleDreiJahreAb2027 => some stichtagBerichtAb150Art9
  | .alleDreiJahreAb2031 => some stichtagBericht100Bis149UndUeberpruefung2031
  | .freiwilligOderNational => none

/-- Berichterstattungszyklus in Jahren (`none` bei `< 100` AN). -/
def berichtsZyklusJahreArt9 : BerichterstattungsRegimeArt9 → Option Nat
  | .jaehrlichAb2027 => some 1
  | .alleDreiJahreAb2027 => some 3
  | .alleDreiJahreAb2031 => some 3
  | .freiwilligOderNational => none

/-- Art. 9 Abs. 2–5: Gilt für einen Arbeitgeber mit `arbeitnehmerzahl` Beschäftigten am Stichtag
    `datum` bereits eine **unionsrechtliche** Entgeltberichtspflicht (unabhängig von etwaigen
    strengeren nationalen Pflichten nach Art. 9 Abs. 5 Satz 2)? -/
def euBerichtspflichtAktivAmDatumArt9 (arbeitnehmerzahl : Nat) (datum : DatumZahl) : Bool :=
  match ersterEuBerichtsstichtagArt9 (bestimmeBerichtsregimeArt9 arbeitnehmerzahl) with
  | some stichtag => datum ≥ stichtag
  | none => false

/-- Inhaltliche und verfahrensrechtliche Vollständigkeit einer Entgeltberichterstattung nach
    Art. 9 Abs. 1, 6, 7, 8 und 9. -/
structure EntgeltberichtLageArt9 where
  /-- Art. 9 Abs. 1 Buchst. a: geschlechtsspezifisches Entgeltgefälle. -/
  enthaeltBuchstA : Bool
  /-- Art. 9 Abs. 1 Buchst. b: Gefälle bei ergänzenden oder variablen Bestandteilen. -/
  enthaeltBuchstB : Bool
  /-- Art. 9 Abs. 1 Buchst. c: mittleres geschlechtsspezifisches Entgeltgefälle (Median). -/
  enthaeltBuchstC : Bool
  /-- Art. 9 Abs. 1 Buchst. d: mittleres Gefälle bei ergänzenden oder variablen Bestandteilen. -/
  enthaeltBuchstD : Bool
  /-- Art. 9 Abs. 1 Buchst. e: Anteil Frauen/Männer mit ergänzenden oder variablen Bestandteilen. -/
  enthaeltBuchstE : Bool
  /-- Art. 9 Abs. 1 Buchst. f: Anteil Frauen/Männer in jedem Entgeltquartil. -/
  enthaeltBuchstF : Bool
  /-- Art. 9 Abs. 1 Buchst. g: Gefälle nach Arbeitnehmergruppen, aufgeschlüsselt nach Grundlohn
      und ergänzenden/variablen Bestandteilen. -/
  enthaeltBuchstG : Bool
  /-- Art. 9 Abs. 8: Stellt der Mitgliedstaat die Daten `a`–`f` selbst aus Verwaltungsdaten
      (Steuer- oder Sozialversicherungsdaten) zusammen? Befreit **nicht** von `Buchst. g`! -/
  mitgliedstaatKompiliertAFNachArt9Abs8 : Bool
  /-- Art. 9 Abs. 6: Richtigkeit von Leitungsebene nach Anhörung der Arbeitnehmervertreter
      bestätigt und Methodenzugang für Vertreter gewährt? -/
  leitungBestaetigtUndMethodenzugangArt9Abs6 : Bool
  /-- Art. 9 Abs. 7: Mitteilung an Überwachungsstelle (Art. 29 Abs. 3 Buchst. c) erfolgt? -/
  anUeberwachungsstelleGemeldetArt9Abs7 : Bool
  /-- Art. 9 Abs. 9: Bereitstellung von `Buchst. g` an alle Arbeitnehmer und Vertreter erfolgt? -/
  buchstGAnArbeitnehmerUndVertreterArt9Abs9 : Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1, 6–9: Erfüllt der Arbeitgeber seine Berichtspflicht vollständig?
    Wichtig: Die Verwaltungsdaten-Option des `Art. 9 Abs. 8` ersetzt höchstens die Zusammenstellung
    der Buchstaben `a` bis `f`, **niemals** aber `Buchst. g` (Gruppen-Gefälle) und dessen
    Bereitstellung an Arbeitnehmer und Vertreter nach `Art. 9 Abs. 9`! -/
def entgeltberichtVollstaendigArt9 (b : EntgeltberichtLageArt9) : Bool :=
  let aBisFErfuellt : Bool :=
    b.mitgliedstaatKompiliertAFNachArt9Abs8 ||
    (b.enthaeltBuchstA && b.enthaeltBuchstB && b.enthaeltBuchstC &&
     b.enthaeltBuchstD && b.enthaeltBuchstE && b.enthaeltBuchstF)
  aBisFErfuellt &&
  b.enthaeltBuchstG &&
  b.leitungBestaetigtUndMethodenzugangArt9Abs6 &&
  b.anUeberwachungsstelleGemeldetArt9Abs7 &&
  b.buchstGAnArbeitnehmerUndVertreterArt9Abs9

/-- Art. 9 Abs. 10: Berechtigte Fragesteller für zusätzliche Klarstellungen und Erläuterungen. -/
inductive FragestellerArt9Abs10 where
  | arbeitnehmer
  | arbeitnehmervertreter
  | arbeitsaufsichtsbehoerde
  | gleichbehandlungsstelle
deriving DecidableEq, Repr

/-- Sachverhalt zur Erläuterungs- und Abhilfepflicht nach Art. 9 Abs. 10.
    **Normtext-Präzisierung (DE/EN/FR):** Anders als `Art. 7 Abs. 4` (starre 2-Monats-Höchstfrist)
    enthält `Art. 9 Abs. 10` **keine** ziffernmäßige Monatsfrist, sondern verlangt in allen drei
    geprüften Sprachfassungen eine begründete Antwort „innerhalb einer angemessenen Frist“
    (EN: „within a reasonable time“; FR: „dans un délai raisonnable“). -/
structure ErlaeuterungLageArt9Abs10 where
  fragesteller : FragestellerArt9Abs10
  /-- Hat der Arbeitgeber eine begründete Antwort übermittelt? -/
  begruendeteAntwortErteilt : Bool
  /-- Ist die Antwortzeit im Einzelfall „angemessen“ (unbestimmter Rechtsbegriff)? -/
  antwortFristAngemessen : Option Bool
  /-- Besteht ein geschlechtsspezifischer Entgeltunterschied ohne Rechtfertigung durch objektive,
      geschlechtsneutrale Kriterien? -/
  ungerechtfertigterUnterschiedVorhanden : Option Bool
  /-- Falls ja: Wurde innerhalb angemessener Frist in enger Zusammenarbeit mit Vertretern,
      Arbeitsaufsichtsbehörde oder Gleichbehandlungsstelle Abhilfe geschaffen? -/
  abhilfeInAngemessenerFristGeschaffen : Option Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 10: Erfüllt der Arbeitgeber seine Erläuterungs- und ggf. Abhilfepflicht? -/
def erlaeuterungUndAbhilfeKonformArt9Abs10 (e : ErlaeuterungLageArt9Abs10) : Ergebnis :=
  if !e.begruendeteAntwortErteilt then .nein
  else
    let antwortOk : Ergebnis := vonOption e.antwortFristAngemessen
    let abhilfeOk : Ergebnis :=
      match e.ungerechtfertigterUnterschiedVorhanden with
      | some false => .ja
      | some true => vonOption e.abhilfeInAngemessenerFristGeschaffen
      | none =>
        match e.abhilfeInAngemessenerFristGeschaffen with
        | some true => .ja
        | _ => .offen
    undErgebnis antwortOk abhilfeOk

/-! ## 3. Gemeinsame Entgeltbewertung (Art. 10) -/

/-- Auslöseschwelle für die gemeinsame Entgeltbewertung nach Art. 10 Abs. 1 Buchst. a:
    **mindestens 5 Prozent** (`500` Basispunkte; exakte Kante `499 bp` vs. `500 bp`). -/
def schwelleGemeinsameBewertungBpArt10 : Nat := 500

/-- Heilungs- bzw. Korrekturfrist nach Art. 10 Abs. 1 Buchst. c: **6 Monate** ab dem Tag der
    Berichterstattung über das Entgelt (exakte Kante `6` vs. `7` Monate). -/
def korrekturfristMonateArt10Abs1c : Nat := 6

/-- Auslegungslesart zum Kreis der „Arbeitgeber, die Berichterstattungspflichten nach Artikel 9
    unterliegen“ (Art. 10 Abs. 1) bei Arbeitgebern mit `< 100` Arbeitnehmern. -/
inductive LesartArt10Abs1Subjektkreis where
  /-- Enge Lesart: Freiwillige Berichterstattung nach Art. 9 Abs. 5 Satz 1 unterwirft den
      Arbeitgeber (`< 100` AN) nicht der Pflicht nach Art. 10; bei nationaler Pflicht nach
      Art. 9 Abs. 5 Satz 2 hängt die Erstreckung von nationalem Recht ab (`.offen`). -/
  | freiwilligNiePflichtNationalOffen
  /-- Erstreckungslesart für nationale Berichtspflicht nach Art. 9 Abs. 5 Satz 2: Auch national
      berichtspflichtige Arbeitgeber unter `100` AN unterliegen Art. 10 (während rein freiwillige
      Berichte nach Satz 1 stets außen vor bleiben). -/
  | nationalePflichtLoesstArt10Aus
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der kumulativen Auslösung einer gemeinsamen Entgeltbewertung nach
    Art. 10 Abs. 1 Buchst. a–c. -/
structure GemeinsameBewertungLageArt10Abs1 where
  arbeitnehmerzahl : Nat
  datum : DatumZahl
  /-- Besteht nach nationalem Recht eine Berichtspflicht für `< 100` AN (Art. 9 Abs. 5 Satz 2)? -/
  nationaleBerichtspflichtUnter100 : Bool
  /-- Hat ein Arbeitgeber mit `< 100` AN freiwillig berichtet (Art. 9 Abs. 5 Satz 1)? -/
  freiwilligerBerichtUnter100 : Bool
  /-- Maximaler absoluter Unterschied der durchschnittlichen Entgelthöhe zwischen Frauen und
      Männern in einer beliebigen Arbeitnehmergruppe in Basispunkten (`500 bp = 5,00 %`). -/
  maxKategorieGefaelleAbsBp : Nat
  /-- Art. 10 Abs. 1 Buchst. b: Hat der Arbeitgeber den Unterschied auf der Grundlage objektiver,
      geschlechtsneutraler Kriterien gerechtfertigt (dreiwertig `Option Bool`)? -/
  durchObjektiveKriterienGerechtfertigt : Option Bool
  /-- Art. 10 Abs. 1 Buchst. c: Wurde der ungerechtfertigte Unterschied tatsächlich korrigiert? -/
  unterschiedKorrigiert : Bool
  /-- Dauer bis zur Korrektur in vollen Monaten ab dem Tag der Berichterstattung (`≤ 6` = fristgerecht). -/
  korrekturMonateSeitBericht : Nat
deriving DecidableEq, Repr

/-- Art. 10 Abs. 1 Buchst. a: Ist die `5-%`-Schwelle (`≥ 500 bp`) erreicht? -/
def fuenfProzentSchwelleErreichtArt10Abs1a (gefaelleAbsBp : Nat) : Bool :=
  gefaelleAbsBp ≥ schwelleGemeinsameBewertungBpArt10

/-- Art. 10 Abs. 1 Buchst. c: Wurde innerhalb der 6-Monats-Frist korrigiert? Exakte Kante `6` vs. `7`. -/
def fristgerechtKorrigiertArt10Abs1c (korrigiert : Bool) (monateSeitBericht : Nat) : Bool :=
  korrigiert && monateSeitBericht ≤ korrekturfristMonateArt10Abs1c

/-- Art. 10 Abs. 1: Ist die Pflicht zur Durchführung einer gemeinsamen Entgeltbewertung ausgelöst?
    Alle drei Voraussetzungen (`Buchst. a`, `b` und `c`) sowie die Berichtspflicht nach Art. 9
    müssen **kumulativ** erfüllt sein. -/
def gemeinsameBewertungAusgeloestArt10Abs1 (l : LesartArt10Abs1Subjektkreis)
    (g : GemeinsameBewertungLageArt10Abs1) : Ergebnis :=
  let subjektpflicht : Ergebnis :=
    if euBerichtspflichtAktivAmDatumArt9 g.arbeitnehmerzahl g.datum then
      .ja
    else if g.arbeitnehmerzahl < schwelleBericht100Art9 && g.nationaleBerichtspflichtUnter100 then
      match l with
      | .freiwilligNiePflichtNationalOffen => .offen
      | .nationalePflichtLoesstArt10Aus => .ja
    else
      .nein
  let bedingungA : Ergebnis := vonBool (fuenfProzentSchwelleErreichtArt10Abs1a g.maxKategorieGefaelleAbsBp)
  let bedingungB : Ergebnis := vonOptionNicht g.durchObjektiveKriterienGerechtfertigt
  let bedingungC : Ergebnis :=
    vonBool (!fristgerechtKorrigiertArt10Abs1c g.unterschiedKorrigiert g.korrekturMonateSeitBericht)
  undErgebnis subjektpflicht (undErgebnis bedingungA (undErgebnis bedingungB bedingungC))

/-- Pflichtinhalte einer gemeinsamen Entgeltbewertung nach Art. 10 Abs. 2 Buchst. a–g. -/
structure GemeinsameBewertungInhaltArt10Abs2 where
  analyseGeschlechterAnteilJeGruppeA : Bool
  durchschnittUndVariableJeGruppeB : Bool
  unterschiedeJeGruppeC : Bool
  gemeinsamFestgestellteGruendeD : Bool
  entgeltverbesserungNachUrlaubWiedereinstiegE : Bool
  massnahmenZurBeseitigungF : Bool
  bewertungWirksamkeitFruehererMassnahmenG : Bool
  anArbeitnehmerVertreterUndUeberwachungsstelleAbs3 : Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 2–3: Enthält die gemeinsame Entgeltbewertung alle sieben Pflichtinhalte und wurde
    sie ordnungsgemäß zur Verfügung gestellt bzw. mitgeteilt? -/
def gemeinsameBewertungVollstaendigArt10Abs2Und3 (i : GemeinsameBewertungInhaltArt10Abs2) : Bool :=
  i.analyseGeschlechterAnteilJeGruppeA &&
  i.durchschnittUndVariableJeGruppeB &&
  i.unterschiedeJeGruppeC &&
  i.gemeinsamFestgestellteGruendeD &&
  i.entgeltverbesserungNachUrlaubWiedereinstiegE &&
  i.massnahmenZurBeseitigungF &&
  i.bewertungWirksamkeitFruehererMassnahmenG &&
  i.anArbeitnehmerVertreterUndUeberwachungsstelleAbs3

/-- Sprachfassungs-Lesart zu `Art. 10 Abs. 4 Satz 1`:
    * **DE:** „Bei der Umsetzung der Maßnahmen aus der gemeinsamen Entgeltbewertung hat der
      Arbeitgeber in enger Zusammenarbeit mit den Arbeitnehmervertretern … für die
      ungerechtfertigten Entgeltunterschiede Abhilfe zu schaffen.“ (**Ohne** jede Zeitfrist!)
    * **EN:** „… the employer shall remedy the unjustified differences in pay **within a reasonable
      period of time**, in close cooperation …“
    * **FR:** „… l’employeur remédie **dans un délai raisonnable** aux différences de rémunération
      injustifiées, en étroite coopération …“ (wie auch DE ErwG 43!). -/
inductive LesartArt10Abs4Abhilfefrist where
  /-- Wörtliche deutsche Fassung: normiert keine zeitliche Frist für die Umsetzung der Abhilfe. -/
  | deWortlautOhneZeitfrist
  /-- Verbindliche EN/FR-Fassung (und DE ErwG 43): verlangt Abhilfe „innerhalb einer angemessenen
      Frist“ (*within a reasonable period of time* / *dans un délai raisonnable*). -/
  | enFrMitAngemessenerFrist
deriving DecidableEq, Repr

/-- Art. 10 Abs. 4: Entspricht die Umsetzung der Maßnahmen aus der gemeinsamen Entgeltbewertung
    den unionsrechtlichen Vorgaben? -/
def umsetzungGemeinsameBewertungKonformArt10Abs4 (l : LesartArt10Abs4Abhilfefrist)
    (engeZusammenarbeitMitVertretern : Bool)
    (systemAnalyseOderEinrichtungDurchgefuehrt : Bool)
    (abhilfeGeschaffen : Bool)
    (umsetzungInAngemessenerFrist : Option Bool) : Ergebnis :=
  if !engeZusammenarbeitMitVertretern || !systemAnalyseOderEinrichtungDurchgefuehrt ||
     !abhilfeGeschaffen then
    .nein
  else
    match l with
    | .deWortlautOhneZeitfrist => .ja
    | .enFrMitAngemessenerFrist => vonOption umsetzungInAngemessenerFrist

/-! ## 4. Unterstützung für KMU (`< 250` AN) und Folgenabschätzung (Art. 11, Art. 34 Abs. 1 UAbs. 2) -/

/-- Art. 11 und Art. 34 Abs. 1 UAbs. 2: Fällt der Arbeitgeber unter die Unterstützungs- und
    Folgenabschätzungsschwelle von „weniger als 250 Arbeitnehmern“ (`< 250`, Kante `249` vs. `250`)? -/
def unterstuetzungsberechtigtArt11 (arbeitnehmerzahl : Nat) : Bool :=
  arbeitnehmerzahl < schwelleBericht250Art9

/-! ## 5. Datenschutz und indirekte Offenlegung bei kleinen Gruppen (Art. 12) -/

/-- Adressat einer Offenlegung nach Art. 7, 9, 10 oder 29 im Rahmen von Art. 12 Abs. 3. -/
inductive EmpfaengerArt12 where
  /-- Unmittelbare Offenlegung an den einzelnen Arbeitnehmer. -/
  | arbeitnehmerDirekt
  /-- Indirekte Offenlegung an Arbeitnehmervertreter (Beratung ohne Offenlegung von Einzelentgelten). -/
  | arbeitnehmervertreter
  /-- Offenlegung an die Arbeitsaufsichtsbehörde. -/
  | arbeitsaufsichtsbehoerde
  /-- Offenlegung an die Gleichbehandlungsstelle (Beratung ohne Offenlegung von Einzelentgelten). -/
  | gleichbehandlungsstelle
  /-- Übermittlung an die Überwachungsstelle für Zwecke des Art. 29 (Art. 12 Abs. 3 Satz 3:
      „uneingeschränkt zugänglich gemacht“!). -/
  | ueberwachungsstelleArt29
deriving DecidableEq, Repr

/-- Sachverhalt zur Datenschutzprüfung nach Art. 12 Abs. 1–3. -/
structure DatenschutzLageArt12 where
  /-- Sind personenbezogene Daten i. S. d. DSGVO betroffen (Art. 12 Abs. 1)? -/
  personenbezogeneDatenBetroffen : Bool
  /-- Ist die Verarbeitung mit der VO (EU) 2016/679 vereinbar (Art. 12 Abs. 1)? -/
  dsgvoKonform : Ergebnis
  /-- Erfolgt die Verarbeitung ausschließlich zur Anwendung des Grundsatzes des gleichen Entgelts
      (Zweckbindung nach Art. 12 Abs. 2)? -/
  nurFuerGrundsatzGleichenEntgeltsArt12Abs2 : Bool
  /-- Führt die Offenlegung zur unmittelbaren oder mittelbaren Offenlegung des Entgelts eines
      bestimmbaren Arbeitnehmers (z. B. Kleingruppe mit nur einer Person des anderen Geschlechts)? -/
  fuehrtZuIdentifizierbarkeitArt12Abs3 : Option Bool
  /-- Hat der Mitgliedstaat von der Beschränkungsoption nach Art. 12 Abs. 3 Satz 1 Gebrauch gemacht? -/
  mitgliedstaatNutztSchrankeArt12Abs3 : Bool
  empfaenger : EmpfaengerArt12
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1–3: Ist die Offenlegung an den genannten `empfaenger` zulässig?
    * Ein Verstoß gegen die Zweckbindung (`Art. 12 Abs. 2`) führt stets zu `.nein`.
    * Bei aktiver mitgliedstaatlicher Schranke (`Art. 12 Abs. 3`) und drohender direkter oder
      indirekter Identifizierbarkeit ist die **direkte** Offenlegung an den Arbeitnehmer
      (`.arbeitnehmerDirekt`) unzulässig (`.nein`), während die Umlenkung an
      `arbeitnehmervertreter`, `arbeitsaufsichtsbehoerde` oder `gleichbehandlungsstelle` zulässig
      bleibt.
    * Für die Überwachungsstelle (`Art. 29`) ordnet `Art. 12 Abs. 3 Satz 3` den uneingeschränkten
      Zugang an (vorbehaltlich `Abs. 1` und `Abs. 2`). -/
def offenlegungZulaessigArt12 (d : DatenschutzLageArt12) : Ergebnis :=
  if !d.personenbezogeneDatenBetroffen then
    .ja
  else if !d.nurFuerGrundsatzGleichenEntgeltsArt12Abs2 then
    .nein
  else
    let schrankeOk : Ergebnis :=
      if !d.mitgliedstaatNutztSchrankeArt12Abs3 then
        .ja
      else
        match d.empfaenger with
        | .ueberwachungsstelleArt29 => .ja
        | .arbeitnehmervertreter | .arbeitsaufsichtsbehoerde | .gleichbehandlungsstelle => .ja
        | .arbeitnehmerDirekt => vonOptionNicht d.fuehrtZuIdentifizierbarkeitArt12Abs3
    undErgebnis d.dsgvoKonform schrankeOk

/-! ## 6. Sozialer Dialog und Schutzniveau (Art. 13, Art. 27) -/

/-- Art. 13: Genügen die mitgliedstaatlichen Maßnahmen dem Gebot des sozialen Dialogs? -/
def sozialerDialogKonformArt13
    (autonomieSozialpartnerGewahrt : Bool)
    (wirksameEinbeziehungSichergestellt : Option Bool)
    (kollektivverhandlungenGefoerdert : Option Bool) : Ergebnis :=
  if !autonomieSozialpartnerGewahrt then .nein
  else undErgebnis (vonOption wirksameEinbeziehungSichergestellt)
    (vonOption kollektivverhandlungenGefoerdert)

/-- Art. 27 Abs. 1–2: Ist eine nationale Umsetzungsregelung mit dem Mindestschutz- und
    Verschlechterungsverbot vereinbar? -/
def nationalesSchutzniveauZulaessigArt27
    (erfuelltRichtlinienMindeststandard : Bool)
    (senktBestehendesSchutzniveauAb : Bool) : Bool :=
  erfuelltRichtlinienMindeststandard && !senktBestehendesSchutzniveauAb

/-! ## Beweise, beidseitige Grenzsätze und Sprachdivergenz-Sätze (Art. 9–13, 27–36) -/

/-- Beidseitige Größenschwellen nach Art. 9 Abs. 2–5 und Art. 11:
    `99` vs. `100`, `149` vs. `150` und `249` vs. `250` Arbeitnehmer. -/
theorem art9_und_11_groessenschwellen_grenzen :
    bestimmeBerichtsregimeArt9 99 = .freiwilligOderNational ∧
    bestimmeBerichtsregimeArt9 100 = .alleDreiJahreAb2031 ∧
    bestimmeBerichtsregimeArt9 149 = .alleDreiJahreAb2031 ∧
    bestimmeBerichtsregimeArt9 150 = .alleDreiJahreAb2027 ∧
    bestimmeBerichtsregimeArt9 249 = .alleDreiJahreAb2027 ∧
    bestimmeBerichtsregimeArt9 250 = .jaehrlichAb2027 ∧
    unterstuetzungsberechtigtArt11 249 = true ∧
    unterstuetzungsberechtigtArt11 250 = false := by
  decide

/-- Beidseitige Kalenderstichtage für Umsetzung (`Art. 34`), gestaffelte Berichtspflicht (`Art. 9`),
    Statistik (`Art. 31`), Überwachungsdaten (`Art. 29 Abs. 4`) und Überprüfung (`Art. 35`). -/
theorem stichtage_2026_2027_2028_2031_2033_grenzen :
    umsetzungspflichtAktivArt34 20260606 = false ∧
    umsetzungspflichtAktivArt34 20260607 = true ∧
    euBerichtspflichtAktivAmDatumArt9 250 20270606 = false ∧
    euBerichtspflichtAktivAmDatumArt9 250 20270607 = true ∧
    euBerichtspflichtAktivAmDatumArt9 150 20270606 = false ∧
    euBerichtspflichtAktivAmDatumArt9 150 20270607 = true ∧
    euBerichtspflichtAktivAmDatumArt9 149 20270607 = false ∧
    euBerichtspflichtAktivAmDatumArt9 100 20310606 = false ∧
    euBerichtspflichtAktivAmDatumArt9 100 20310607 = true ∧
    euBerichtspflichtAktivAmDatumArt9 99 20310607 = false ∧
    statistikPflichtAktivArt31 20280130 = false ∧
    statistikPflichtAktivArt31 20280131 = true ∧
    kommissionDatenpflichtAktivArt29Abs4 20280606 = false ∧
    kommissionDatenpflichtAktivArt29Abs4 20280607 = true ∧
    msUeberpruefungsberichtFaelligArt35Abs1 20310606 = false ∧
    msUeberpruefungsberichtFaelligArt35Abs1 20310607 = true ∧
    kommissionsberichtFaelligArt35Abs2 20330606 = false ∧
    kommissionsberichtFaelligArt35Abs2 20330607 = true := by
  decide

/-- Art. 9 Abs. 8 vs. Abs. 9: Die Verwaltungsdaten-Zusammenstellung durch den Mitgliedstaat
    befreit nur für `Buchst. a`–`f`, niemals aber für das Gruppen-Entgeltgefälle (`Buchst. g`). -/
theorem art9_8_verwaltungsdaten_ersetzen_nicht_buchst_g :
    let mitBuchstG : EntgeltberichtLageArt9 :=
      { enthaeltBuchstA := false, enthaeltBuchstB := false, enthaeltBuchstC := false
        enthaeltBuchstD := false, enthaeltBuchstE := false, enthaeltBuchstF := false
        enthaeltBuchstG := true
        mitgliedstaatKompiliertAFNachArt9Abs8 := true
        leitungBestaetigtUndMethodenzugangArt9Abs6 := true
        anUeberwachungsstelleGemeldetArt9Abs7 := true
        buchstGAnArbeitnehmerUndVertreterArt9Abs9 := true }
    let ohneBuchstG : EntgeltberichtLageArt9 := { mitBuchstG with enthaeltBuchstG := false }
    entgeltberichtVollstaendigArt9 mitBuchstG = true ∧
    entgeltberichtVollstaendigArt9 ohneBuchstG = false := by
  decide

/-- Fristasymmetrie `Art. 9 Abs. 10` vs. `Art. 7 Abs. 4`: Bei einer Antwort nach 3 Monaten ist
    `Art. 7 Abs. 4` zwingend verletzt (`.nein`), während `Art. 9 Abs. 10` keine 2-Monats-Grenze
    kennt und bei unbewerteter Angemessenheit `.offen` bleibt (und bei bejahter Angemessenheit `.ja`). -/
theorem art9_10_vs_art7_4_fristasymmetrie :
    let auskunft3Monate : AuskunftsErteilungLageArt7 :=
      { weg := .direktDurchArbeitnehmer
        schriftlicheForm := true
        individuelleEntgelthoeheEnthalten := true
        durchschnittNachGeschlechtEnthalten := true
        antwortMonateSeitAntrag := 3
        innerhalbZweiMonateAuchAngemessen := some true }
    let erlaeuterungOffen : ErlaeuterungLageArt9Abs10 :=
      { fragesteller := .arbeitnehmervertreter
        begruendeteAntwortErteilt := true
        antwortFristAngemessen := none
        ungerechtfertigterUnterschiedVorhanden := some false
        abhilfeInAngemessenerFristGeschaffen := none }
    let erlaeuterungAngemessen : ErlaeuterungLageArt9Abs10 :=
      { erlaeuterungOffen with antwortFristAngemessen := some true }
    auskunftKonformArt7Abs1Bis4 auskunft3Monate = .nein ∧
    erlaeuterungUndAbhilfeKonformArt9Abs10 erlaeuterungOffen = .offen ∧
    erlaeuterungUndAbhilfeKonformArt9Abs10 erlaeuterungAngemessen = .ja := by
  decide

/-- Beidseitige Schwellen- und Fristgrenzen für die gemeinsame Entgeltbewertung nach Art. 10 Abs. 1:
    * Exakte Basispunkt-Kante `499 bp` (`4,99 %` → `.nein`) vs. `500 bp` (`5,00 %` → `.ja`);
    * Exakte Korrekturfrist-Kante `6 Monate` (rechtzeitig geheilt → `.nein`) vs. `7 Monate` (zu spät → `.ja`);
    * Dreiwertige Rechtfertigung (`none` → `.offen`, `some true` → `.nein`, `some false` → `.ja`);
    * Übergangslücke `100–149` AN am `7. 6. 2027` (`.nein`) vs. `7. 6. 2031` (`.ja`). -/
theorem art10_1_kumulative_ausloesung_grenzen :
    let basis500 : GemeinsameBewertungLageArt10Abs1 :=
      { arbeitnehmerzahl := 200
        datum := 20270607
        nationaleBerichtspflichtUnter100 := false
        freiwilligerBerichtUnter100 := false
        maxKategorieGefaelleAbsBp := 500
        durchObjektiveKriterienGerechtfertigt := some false
        unterschiedKorrigiert := false
        korrekturMonateSeitBericht := 0 }
    let unterSchwelle499 : GemeinsameBewertungLageArt10Abs1 :=
      { basis500 with maxKategorieGefaelleAbsBp := 499 }
    let geheiltIn6Monaten : GemeinsameBewertungLageArt10Abs1 :=
      { basis500 with unterschiedKorrigiert := true, korrekturMonateSeitBericht := 6 }
    let zuSpaetIn7Monaten : GemeinsameBewertungLageArt10Abs1 :=
      { basis500 with unterschiedKorrigiert := true, korrekturMonateSeitBericht := 7 }
    let rechtfertigungOffen : GemeinsameBewertungLageArt10Abs1 :=
      { basis500 with durchObjektiveKriterienGerechtfertigt := none }
    let gerechtfertigt : GemeinsameBewertungLageArt10Abs1 :=
      { basis500 with durchObjektiveKriterienGerechtfertigt := some true }
    let mittelstand149In2027 : GemeinsameBewertungLageArt10Abs1 :=
      { basis500 with arbeitnehmerzahl := 149, datum := 20270607 }
    let mittelstand149In2031 : GemeinsameBewertungLageArt10Abs1 :=
      { basis500 with arbeitnehmerzahl := 149, datum := 20310607 }
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen unterSchwelle499 = .nein ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen basis500 = .ja ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen geheiltIn6Monaten = .nein ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen zuSpaetIn7Monaten = .ja ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen rechtfertigungOffen = .offen ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen gerechtfertigt = .nein ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen mittelstand149In2027 = .nein ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen mittelstand149In2031 = .ja := by
  decide

/-- Art. 10 Abs. 1 i. V. m. Art. 9 Abs. 5: Freiwillige Berichterstattung unter `100` AN löst unter
    keiner Lesart Art. 10 aus (`.nein`), während nationale Berichtspflichten unter `100` AN zwischen
    beiden Lesarten divergieren (`.offen` vs. `.ja`). -/
theorem art10_1_freiwillig_vs_national_unter_100 :
    let freiwillig99 : GemeinsameBewertungLageArt10Abs1 :=
      { arbeitnehmerzahl := 99
        datum := 20310607
        nationaleBerichtspflichtUnter100 := false
        freiwilligerBerichtUnter100 := true
        maxKategorieGefaelleAbsBp := 800
        durchObjektiveKriterienGerechtfertigt := some false
        unterschiedKorrigiert := false
        korrekturMonateSeitBericht := 0 }
    let nationalPflicht99 : GemeinsameBewertungLageArt10Abs1 :=
      { freiwillig99 with nationaleBerichtspflichtUnter100 := true }
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen freiwillig99 = .nein ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .nationalePflichtLoesstArt10Aus freiwillig99 = .nein ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen nationalPflicht99 = .offen ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .nationalePflichtLoesstArt10Aus nationalPflicht99 = .ja := by
  decide

/-- Art. 10 Abs. 4 Satz 1 (DE vs. EN/FR Sprachdivergenz): Schafft der Arbeitgeber zwar Abhilfe,
    jedoch erst nach unzumutbarer Verzögerung (`umsetzungInAngemessenerFrist = some false`), ist
    dies nach isoliertem deutschen Wortlaut zulässig (`.ja`), nach verbindlicher EN/FR-Fassung
    hingegen unzulässig (`.nein`). -/
theorem art10_4_abhilfefrist_de_vs_en_fr_divergenz :
    umsetzungGemeinsameBewertungKonformArt10Abs4 .deWortlautOhneZeitfrist true true true (some false) = .ja ∧
    umsetzungGemeinsameBewertungKonformArt10Abs4 .enFrMitAngemessenerFrist true true true (some false) = .nein ∧
    umsetzungGemeinsameBewertungKonformArt10Abs4 .enFrMitAngemessenerFrist true true true none = .offen ∧
    umsetzungGemeinsameBewertungKonformArt10Abs4 .enFrMitAngemessenerFrist true true true (some true) = .ja := by
  decide

/-- Art. 12 Abs. 2–3: Bei drohender Re-Identifizierung in einer Kleingruppe und aktiver
    Art.-12-Abs.-3-Schranke ist die direkte Offenlegung an den Arbeitnehmer unzulässig (`.nein`),
    während Arbeitnehmervertreter, Arbeitsaufsichtsbehörde, Gleichbehandlungsstelle und uneingeschränkt
    die Überwachungsstelle nach Art. 29 Zugang behalten (`.ja`); Zweckentfremdung sperrt alle Wege (`.nein`). -/
theorem art12_kleingruppen_schranke_und_art29_vorrang :
    let kleingruppeDirekt : DatenschutzLageArt12 :=
      { personenbezogeneDatenBetroffen := true
        dsgvoKonform := .ja
        nurFuerGrundsatzGleichenEntgeltsArt12Abs2 := true
        fuehrtZuIdentifizierbarkeitArt12Abs3 := some true
        mitgliedstaatNutztSchrankeArt12Abs3 := true
        empfaenger := .arbeitnehmerDirekt }
    let anVertreter : DatenschutzLageArt12 := { kleingruppeDirekt with empfaenger := .arbeitnehmervertreter }
    let anUeberwachung : DatenschutzLageArt12 := { kleingruppeDirekt with empfaenger := .ueberwachungsstelleArt29 }
    let zweckfremd : DatenschutzLageArt12 :=
      { anVertreter with nurFuerGrundsatzGleichenEntgeltsArt12Abs2 := false }
    offenlegungZulaessigArt12 kleingruppeDirekt = .nein ∧
    offenlegungZulaessigArt12 anVertreter = .ja ∧
    offenlegungZulaessigArt12 anUeberwachung = .ja ∧
    offenlegungZulaessigArt12 zweckfremd = .nein := by
  decide

/-- Universelle Struktursätze zu Art. 9, Art. 10, Art. 13 und Art. 27:
    * Unter `100` Arbeitnehmern entsteht zu keinem Stichtag eine unionsrechtliche Berichtspflicht;
    * Ein Entgeltgefälle unter `500 bp` (`< 5 %`) löst unter keiner Lesart Art. 10 Abs. 1 aus;
    * Nicht-Leerheits-Zeugen für Art. 10 Abs. 2–3, Art. 13 und Art. 27. -/
theorem art9_10_13_27_universelle_struktursaetze :
    (∀ n d : Nat, n < 100 → euBerichtspflichtAktivAmDatumArt9 n d = false) ∧
    (∀ l g, g.maxKategorieGefaelleAbsBp < 500 →
      gemeinsameBewertungAusgeloestArt10Abs1 l g = .nein) ∧
    sozialerDialogKonformArt13 true (some true) (some true) = .ja ∧
    sozialerDialogKonformArt13 false (some true) (some true) = .nein ∧
    sozialerDialogKonformArt13 true none (some true) = .offen ∧
    nationalesSchutzniveauZulaessigArt27 true false = true ∧
    nationalesSchutzniveauZulaessigArt27 true true = false := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide, by decide⟩
  · intro n d h
    have h1 : ¬ (n ≥ 250) := by omega
    have h2 : ¬ (n ≥ 150) := by omega
    have h3 : ¬ (n ≥ 100) := by omega
    simp [euBerichtspflichtAktivAmDatumArt9, bestimmeBerichtsregimeArt9,
      schwelleBericht250Art9, schwelleBericht150Art9, schwelleBericht100Art9,
      ersterEuBerichtsstichtagArt9, h1, h2, h3]
  · intro l g h
    have hnot : ¬ (g.maxKategorieGefaelleAbsBp ≥ 500) := by omega
    have hneinL : ∀ x : Ergebnis, undErgebnis .nein x = .nein := by intro x; rfl
    have hneinR : ∀ x : Ergebnis, undErgebnis x .nein = .nein := by intro x; cases x <;> rfl
    simp [gemeinsameBewertungAusgeloestArt10Abs1, fuenfProzentSchwelleErreichtArt10Abs1a,
      schwelleGemeinsameBewertungBpArt10, hnot, vonBool, hneinL, hneinR]

end EuLawLean.Entgelttransparenz
