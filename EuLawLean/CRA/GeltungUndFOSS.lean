import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Cyber Resilience Act (CRA): Anwendungsbereich, FOSS, Kategorien und Geltungsbeginn (Art. 2, 3, 7, 8, 12, 32, 69, 71 sowie Anhänge III und IV VO (EU) 2024/2847)

Rechtsakt: Verordnung (EU) 2024/2847 des Europäischen Parlaments und des Rates vom 23. Oktober 2024
über horizontale Cybersicherheitsanforderungen für Produkte mit digitalen Elementen und zur Änderung
der Verordnungen (EU) Nr. 168/2013 und (EU) 2019/1020 und der Richtlinie (EU) 2020/1828
(Cyberresilienz-Verordnung / CRA), konsolidierte Fassung vom 20. 11. 2024 inkl. der Berichtigungen
ABl. L 90555 vom 2. 7. 2025, ABl. L 90828 vom 17. 10. 2025 und ABl. L 90667 vom 6. 8. 2026
(CELEX `02024R2847-20241120`; Erwägungsgründe aus der Amtsblatt-Erstfassung `32024R2847`).

Berichtigungsgeschichte (Erstfassung `32024R2847` vs. konsolidierte Fassung `02024R2847-20241120`):
* In **Art. 64 Abs. 10** hieß es in der Erstfassung `32024R2847` noch „Abweichend von den Absätzen 3
  bis 9“ (wodurch Buchst. a für die 24-Stunden-Frist des Art. 14 leerlief, da Verstöße gegen Art. 14
  in Abs. 2 sanktioniert sind); die konsolidierte Fassung `02024R2847-20241120` berichtigt dies zu
  „Absätzen 2 bis 9“ (enthält dabei zugleich den Satzzeichenfehler „nicht für.“).
* In **Art. 13 Abs. 8 UAbs. 1** wurde gegenüber der Erstfassung `32024R2847` die Wendung „während
  der erwarteten Produktlebensdauer und“ gestrichen, sodass die Pflicht zur Schwachstellenbehandlung
  nur noch an das Inverkehrbringen und den Unterstützungszeitraum anknüpft.
* Hinweis zur Quellenlage: Aus dem konsolidierten Gesamtextrakt `02024R2847-20241120` lässt sich
  nicht ablesen, welche der drei Einzelberichtigungen (ABl. L 90555/2025, ABl. L 90828/2025,
  ABl. L 90667/2026) die einzelne Textstelle betraf.

Modelliert:
* **Art. 71 Abs. 1–2 und Art. 69 Abs. 1–3**: Gestaffelter Geltungsbeginn (`20260611` Kapitel IV
  Notifizierung von Konformitätsbewertungsstellen, `20260911` Meldepflichten nach Art. 14,
  `20271211` Vollanwendung der übrigen Verordnung), explizite Modellierung des **15-Monats-Zeitfensters**
  (`20260911 ≤ datum < 20271211`), in dem Art. 14 bereits für alle bereits in Verkehr gebrachten
  Produkte gilt (Art. 69 Abs. 2 gilt dort noch nicht; erst ab `20271211` gewährt Art. 69 Abs. 2
  Bestandsschutz bis zu einer wesentlichen Änderung, während Art. 69 Abs. 3 Art. 14 weiterhin ohne
  zeitliche Rückwärtsgrenze auf Altprodukte erstreckt), sowie Abgrenzung noch nicht in Verkehr
  gebrachter Produkte (`pruefdatum < inverkehrbringen`).
* **Art. 2 Abs. 1–7, Art. 3 Nr. 1–2, 13–14, 19, 21–22, 48 i. V. m. ErwG 12, 15, 18, 19**:
  Sachlicher und persönlicher Anwendungsbereich (Produkte mit digitalen Elementen mit direkter oder
  indirekter logischer/physischer Datenverbindung; Datenfernverarbeitungslösungen / SaaS nach Art. 3
  Nr. 2 und ErwG 12; KMU-Größenklassen nach Art. 3 Nr. 19 i. V. m. Anhang Empfehlung 2003/361/EG
  auf Basis von Jahresarbeitseinheiten nach Art. 5 und Zweijahresregel nach Art. 4 Abs. 2; sektorale
  Bereichsausnahmen für Medizinprodukte nach VO (EU) 2017/745, In-vitro-Diagnostika nach
  VO (EU) 2017/746, Kraftfahrzeuge nach VO (EU) 2019/2144, zertifizierte Luftfahrtprodukte nach
  VO (EU) 2018/1139, Schiffsausrüstung nach RL 2014/90/EU, delegierte Ausschlüsse nach Art. 2
  Abs. 5, identische Ersatzteile nach Art. 2 Abs. 6 sowie nationale Sicherheit, Verteidigung und
  Verschlusssachen nach Art. 2 Abs. 7).
* **Freie und quelloffene Software (FOSS) und Verwalter quelloffener Software (Art. 3 Nr. 14, 22, 48,
  ErwG 15, 18, 19)**: Da Art. 2 — anders als Art. 2 Abs. 2 ProdHaftRL und Art. 2 Abs. 12 AI Act —
  keine eigene FOSS-Ausnahme enthält, erfolgt die Freistellung allein über die fehlende
  „Bereitstellung auf dem Markt … im Rahmen einer Geschäftstätigkeit“ (Art. 2 Abs. 1 i. V. m. Art. 3
  Nr. 22). Abgrenzung des eigenständigen Regimes des Verwalters quelloffener Software (Art. 3 Nr. 14,
  Art. 24) vom Herstellerregime (Art. 3 Nr. 13, Art. 13).
* **Art. 7, Art. 8, Art. 12 Abs. 1–3, Art. 32 Abs. 1–5 sowie Anhänge III und IV**:
  Produktkategorien (Standardprodukte, wichtige Produkte Klasse I und Klasse II nach Anhang III,
  kritische Produkte nach Anhang IV), jeweils zulässige Konformitätsbewertungsverfahren (Modul A,
  Modul B+C, Modul H, europäisches Cybersicherheitszertifikat ≥ Vertrauenswürdigkeitsstufe „mittel“),
  FOSS-Selbstbewertungsprivileg bei öffentlicher technischer Dokumentation für Anhang III (auch
  Klasse II) — nicht aber Anhang IV — (Art. 32 Abs. 5) sowie dessen unmittelbare Folgewirkung bei
  der Verzahnung mit dem AI Act für Hochrisiko-KI-Systeme (Art. 12 Abs. 1–3).

Lesarten:
* `LesartArt71Akzessorisch` zum 15-Monats-Zeitfenster (`20260911 ≤ datum < 20271211`):
  `strengerWortlautArt71` wendet Art. 71 Abs. 2 wortgetreu an — ab dem 11. 9. 2026 gilt allein
  Art. 14, während auch die einheitliche Meldeplattform (Art. 16), die Marktüberwachung (Art. 52)
  und die Bußgelder (Art. 64) wörtlich erst ab dem 11. 12. 2027 gelten; `teleologischPlattformArt16`
  zieht allein die von Art. 14 Abs. 1 und 3 unmittelbar vorausgesetzte einheitliche Meldeplattform
  (Art. 16) auf den 11. 9. 2026 vor. Für Bußgelder nach Art. 64 ist eine teleologische Vorziehung
  hingegen wegen des strafrechtlichen/strafähnlichen Bestimmtheitsgebots (Art. 49 Abs. 1 GRCh,
  *nulla poena sine lege*) in **beiden** Lesarten ausgeschlossen — im 15-Monats-Zeitfenster
  verbleibt unionsrechtlich die CRA-Sanktionslücke bzw. allenfalls nationales Sanktionsrecht aus
  Art. 4 Abs. 3 EUV.
* `LesartFossGeschaeftstaetigkeit` zur Abgrenzung kommerzieller vs. nichtkommerzieller FOSS:
  `erwg18Monetarisierung` folgt den Konkretisierungen der ErwG 15 und 18 (Monetarisierung,
  kostendeckungsüberschreitender Support/Spenden, zweckfremde Datenverarbeitung als
  Geschäftstätigkeit; gemeinnützige Reinvestition, bloßes Sponsoring, regelmäßige Releases und
  Einzelbeiträge dagegen nicht); `strengerWortlautOhneErwg` lässt Grenzfälle ohne ausdrückliches
  Entgelt ehrlich `.offen`.

Nicht modelliert:
* Art. 4 (freier Verkehr, Messe- und Testsoftware-Ausnahmen), Art. 5 (öffentliche Beschaffung) und
  Art. 11 (Verhältnis zur allgemeinen Produktsicherheitsverordnung (EU) 2023/988).
* Technische Detailbeschreibungen der Produktkategorien der Anhänge III und IV aus dem
  Durchführungsrechtsakt der Kommission nach Art. 7 Abs. 4 sowie künftige Änderungen der Anhänge
  nach Art. 7 Abs. 3 und Art. 8 Abs. 2.
* Materielle Einzelanforderungen des Anhangs I Teil I (Produkteigenschaften) sowie die
  Verfahrensdetails der Konformitätsbewertungsmodule in Anhang VIII und der Notifizierung in
  Kapitel IV (Art. 35–51).
* Tatsächliche Wertungen unbestimmter Begriffe („vernünftigerweise vorhersehbare Verwendung“,
  „Kernfunktionen“, „systematisch und nachhaltig“, „Gewinnerzielungsabsicht“): sie werden als
  Parameter übergeben und liefern bei fehlender Festlegung ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.CRA

open EuLawLean

/-- Verordnung (EU) 2024/2847 (Cyber Resilience Act / Cyberresilienz-Verordnung). -/
def craVO : Rechtsakt where
  celex := "02024R2847-20241120"
  kurz := "CRA"
  titel := "Verordnung (EU) 2024/2847 (Cyberresilienz-Verordnung)"
  fassung := "konsolidierte Fassung vom 20. 11. 2024 inkl. Berichtigungen ABl. L 90555/2025, L 90828/2025 und L 90667/2026 (Erwägungsgründe aus Erstfassung 32024R2847)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des CRA-Pakets. -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines eindeutigen Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Umwandlung eines optional geklärten Sachverhaltsmerkmals in `Ergebnis`. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02024R2847-20241120`, Erwägungsgründe aus `32024R2847`) -/

def art2_1 : Zitat := zitat "02024R2847-20241120" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für auf dem Markt bereitgestellte Produkte mit digitalen Elementen, deren \
  bestimmungsgemäßer Zweck oder vernünftigerweise vorhersehbare Verwendung eine direkte oder \
  indirekte logische oder physische Datenverbindung mit einem Gerät oder Netz einschließt."

def art2_2 : Zitat := zitat "02024R2847-20241120" "Art. 2 Abs. 2"
  "Diese Verordnung gilt nicht für Produkte mit digitalen Elementen, auf die folgende Rechtsakte \
  der Union Anwendung finden: a) Verordnung (EU) 2017/745, b) Verordnung (EU) 2017/746, c) \
  Verordnung (EU) 2019/2144."

def art2_3 : Zitat := zitat "02024R2847-20241120" "Art. 2 Abs. 3"
  "Diese Verordnung gilt nicht für Produkte mit digitalen Elementen, die nach der Verordnung (EU) \
  2018/1139 zertifiziert worden sind."

def art2_4 : Zitat := zitat "02024R2847-20241120" "Art. 2 Abs. 4"
  "Diese Verordnung gilt nicht für Geräte, die in den Anwendungsbereich der Richtlinie 2014/90/EU \
  des Europäischen Parlaments und des Rates ( 1 ) fallen."

def art2_5_uabs1 : Zitat := zitat "02024R2847-20241120" "Art. 2 Abs. 5 UAbs. 1"
  "Die Anwendung dieser Verordnung auf Produkte mit digitalen Elementen, die unter andere \
  Rechtsvorschriften der Union mit Anforderungen für alle oder einige der von den grundlegenden \
  Cybersicherheitsanforderungen in Anhang I abgedeckten Risiken fallen, kann eingeschränkt oder \
  ausgeschlossen werden, wenn a) eine solche Einschränkung oder ein solcher Ausschluss mit dem für \
  diese Produkte geltenden allgemeinen Rechtsrahmen vereinbar ist und b) mit den sektorspezifischen \
  Vorschriften dasselbe Schutzniveau erreicht wird, wie es diese Verordnung gewährleistet, oder ein \
  höheres."

def art2_6 : Zitat := zitat "02024R2847-20241120" "Art. 2 Abs. 6"
  "Diese Verordnung gilt nicht für Ersatzteile, die auf dem Markt bereitgestellt werden, um \
  identische Komponenten in Produkten mit digitalen Elementen zu ersetzen, und die nach denselben \
  Spezifikationen hergestellt werden wie die Bauteile, die sie ersetzen sollen."

def art2_7 : Zitat := zitat "02024R2847-20241120" "Art. 2 Abs. 7"
  "Diese Verordnung gilt nicht für Produkte mit digitalen Elementen, die ausschließlich für Zwecke \
  der nationalen Sicherheit oder für Verteidigungszwecke entwickelt oder geändert wurden, und auch \
  nicht für Produkte, die speziell für die Verarbeitung von Verschlusssachen konzipiert sind."

def art3_1 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 1"
  "„Produkt mit digitalen Elementen“ ein Software- oder Hardwareprodukt und dessen \
  Datenfernverarbeitungslösungen, einschließlich Software- oder Hardwarekomponenten, die getrennt \
  in den Verkehr gebracht werden;"

def art3_2 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 2"
  "„Datenfernverarbeitung“ entfernt stattfindende Datenverarbeitung, für die eine Software vom \
  Hersteller selbst oder unter dessen Verantwortung konzipiert und entwickelt wird und ohne die das \
  Produkt mit digitalen Elementen eine seiner Funktionen nicht erfüllen könnte;"

def art3_13 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 13"
  "„Hersteller“ eine natürliche oder juristische Person, die Produkte mit digitalen Elementen \
  entwickelt oder herstellt oder die Produkte mit digitalen Elementen konzipieren, entwickeln oder \
  herstellen lässt und sie unter ihrem Namen oder ihrer Marke vermarktet, sei es gegen Bezahlung, \
  zur Monetarisierung oder unentgeltlich;"

def art3_14 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 14"
  "„Verwalter quelloffener Software“ eine juristische Person, bei der es sich nicht um einen \
  Hersteller handelt, die den Zweck oder das Ziel hat, die Entwicklung spezifischer Produkte mit \
  digitalen Elementen, die als freie und quelloffene Software gelten und für kommerzielle \
  Tätigkeiten bestimmt sind, systematisch und nachhaltig zu unterstützen, und die die Brauchbarkeit \
  dieser Produkte sicherstellt;"

def art3_19 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 19"
  "„Kleinstunternehmen“, „kleine Unternehmen“ und „mittlere Unternehmen“ Kleinstunternehmen, kleine \
  Unternehmen bzw. mittlere Unternehmen im Sinne des Anhangs der Empfehlung 2003/361/EG;"

def art3_20 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 20"
  "„Unterstützungszeitraum“ den Zeitraum, in dem der Hersteller sicherstellen muss, dass die \
  Schwachstellen des Produkts mit digitalen Elementen wirksam und im Einklang mit den grundlegenden \
  Cybersicherheitsanforderungen in Anhang I Teil II behandelt werden;"

def art3_21 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 21"
  "„Inverkehrbringen“ bzw. „in den Verkehr bringen“ die erstmalige Bereitstellung eines Produkts \
  mit digitalen Elementen auf dem Unionsmarkt;"

def art3_22 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 22"
  "„Bereitstellung auf dem Markt“ die entgeltliche oder unentgeltliche Abgabe eines Produkts mit \
  digitalen Elementen zum Vertrieb oder zur Verwendung auf dem Unionsmarkt im Rahmen einer \
  Geschäftstätigkeit;"

def art3_30 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 30"
  "„wesentliche Änderung“ eine Änderung des Produkts mit digitalen Elementen nach dessen \
  Inverkehrbringen, die sich auf die Konformität des Produkts mit den grundlegenden \
  Cybersicherheitsanforderungen in Anhang I Teil I auswirkt oder zu einer Änderung des \
  bestimmungsgemäßen Zwecks, für den das Produkt geprüft wurde, führt;"

def art3_48 : Zitat := zitat "02024R2847-20241120" "Art. 3 Nr. 48"
  "„freie und quelloffene Software“ eine Software, deren Quellcode offen geteilt wird und die im \
  Rahmen einer kostenlosen Open-Source-Lizenz zur Verfügung gestellt wird, die alle Rechte \
  vorsieht, um sie frei zugänglich, nutzbar, veränderbar und weiterverteilbar zu machen;"

def art7_1 : Zitat := zitat "02024R2847-20241120" "Art. 7 Abs. 1"
  "Produkte mit digitalen Elementen, die die Kernfunktionen einer in Anhang III aufgeführten \
  Produktkategorie aufweisen, gelten als wichtige Produkte mit digitalen Elementen und unterliegen \
  den in Artikel 32 Absätze 2 und 3 genannten Konformitätsbewertungsverfahren. Die Integration \
  eines Produkts mit digitalen Elementen, das die Kernfunktionen einer in Anhang III aufgeführten \
  Produktkategorie aufweist, führt für sich genommen nicht dazu, dass das Produkt, in das es \
  integriert ist, den Konformitätsbewertungsverfahren gemäß Artikel 32 Absätze 2 und 3 unterliegt."

def art8_1_uabs1 : Zitat := zitat "02024R2847-20241120" "Art. 8 Abs. 1 UAbs. 1 Satz 1"
  "Der Kommission wird die Befugnis übertragen, gemäß Artikel 61 delegierte Rechtsakte zur \
  Ergänzung dieser Verordnung zu erlassen, um festzulegen, welche Produkte mit digitalen Elementen, \
  die die Kernfunktionen einer in Anhang IV dieser Verordnung aufgeführten Produktkategorie \
  aufweisen, ein europäisches Cybersicherheitszertifikat mindestens der Vertrauenswürdigkeitsstufe \
  „mittel“ im Rahmen eines gemäß der Verordnung (EU) 2019/881 erlassenen europäischen Schemas für \
  die Cybersicherheitszertifizierung erhalten müssen, um die Konformität mit den grundlegenden \
  Cybersicherheitsanforderungen in Anhang I der vorliegenden Verordnung oder Teilen davon \
  nachzuweisen, sofern ein europäisches Schema für die Cybersicherheitszertifizierung für diese \
  Produktkategorien mit digitalen Elementen gemäß der Verordnung (EU) 2019/881 angenommen wurde und \
  den Herstellern zur Verfügung steht."

def art8_1_uabs2_satz3 : Zitat := zitat "02024R2847-20241120" "Art. 8 Abs. 1 UAbs. 2 Satz 3"
  "Wurden keine delegierten Rechtsakte gemäß Unterabsatz 1 erlassen, so unterliegen Produkte mit \
  digitalen Elementen, die Kernfunktionen einer Produktkategorie gemäß Anhang IV aufweisen, den \
  Konformitätsbewertungsverfahren gemäß Artikel 32 Absatz 3."

def art12_1 : Zitat := zitat "02024R2847-20241120" "Art. 12 Abs. 1"
  "Unbeschadet der Anforderungen in Bezug auf Genauigkeit und Robustheit gemäß Artikel 15 der \
  Verordnung (EU) 2024/1689 gelten Produkte mit digitalen Elementen, die in den Anwendungsbereich \
  der vorliegenden Verordnung fallen und die gemäß Artikel 6 der genannten Verordnung als \
  Hochrisiko-KI-Systeme eingestuft werden, als mit den Cybersicherheitsanforderungen gemäß Artikel \
  15 der genannten Verordnung konform, wenn a) diese Produkte die grundlegenden \
  Cybersicherheitsanforderungen gemäß Anhang I Teil I erfüllen; b) die vom Hersteller festgelegten \
  Verfahren den grundlegenden Cybersicherheitsanforderungen in Anhang I Teil II entsprechen, und c) \
  die Verwirklichung des gemäß Artikel 15 der Verordnung (EU) 2024/1689 erforderlichen \
  Cybersicherheitsniveaus in der gemäß dieser Verordnung ausgestellten EU-Konformitätserklärung \
  nachgewiesen wird."

def art12_3 : Zitat := zitat "02024R2847-20241120" "Art. 12 Abs. 3"
  "Abweichend von Absatz 2 des vorliegenden Artikels unterliegen die in Anhang III der vorliegenden \
  Verordnung aufgeführten wichtigen Produkte mit digitalen Elementen, die den \
  Konformitätsbewertungsverfahren gemäß Artikel 32 Absatz 2 Buchstaben a und b und Artikel 32 \
  Absatz 3 der vorliegenden Verordnung unterliegen, sowie in Anhang IV der vorliegenden Verordnung \
  aufgeführte kritische Produkte mit digitalen Elementen, die gemäß Artikel 8 Absatz 1 der \
  vorliegenden Verordnung ein europäisches Cybersicherheitszertifikat erhalten müssen oder — in \
  Ermangelung eines solchen Zertifikats — die den Konformitätsbewertungsverfahren gemäß Artikel 32 \
  Absatz 3 der vorliegenden Verordnung unterliegen, und auch nach Artikel 6 der Verordnung (EU) \
  2024/1689 als Hochrisiko-KI-Systeme eingestuft sind und für die das \
  Konformitätsbewertungsverfahren auf der Grundlage einer internen Kontrolle gemäß Anhang VI der \
  Verordnung (EU) 2024/1689 gilt, den in der vorliegenden Verordnung vorgesehenen \
  Konformitätsbewertungsverfahren, soweit dies die in der vorliegenden Verordnung festgelegten \
  grundlegenden Cybersicherheitsanforderungen betrifft."

def art32_1 : Zitat := zitat "02024R2847-20241120" "Art. 32 Abs. 1"
  "Der Hersteller erbringt den Nachweis der Konformität mit den grundlegenden \
  Cybersicherheitsanforderungen anhand eines der folgenden Verfahren: a) internes Kontrollverfahren \
  (auf der Grundlage von Modul A) gemäß Anhang VIII b) EU-Baumusterprüfverfahren (auf der Grundlage \
  von Modul B) gemäß Anhang VIII und anschließend Konformität mit dem EU-Baumuster auf der \
  Grundlage der internen Fertigungskontrolle (auf der Grundlage von Modul C) gemäß Anhang VIII c) \
  Konformitätsbewertung auf der Grundlage einer umfassenden Qualitätssicherung (auf der Grundlage \
  von Modul H) gemäß Anhang VIII; oder d) sofern verfügbar und anwendbar, ein europäisches Schema \
  für die Cybersicherheitszertifizierung gemäß Artikel 27 Absatz 9."

def art32_2 : Zitat := zitat "02024R2847-20241120" "Art. 32 Abs. 2"
  "Hat der Hersteller bei der Bewertung der Konformität eines wichtigen Produkts mit digitalen \
  Elementen, das in Klasse I gemäß Anhang III fällt, und der von dessen Hersteller festgelegten \
  Verfahren mit den grundlegenden Cybersicherheitsanforderungen in Anhang I harmonisierte Normen, \
  gemeinsame Spezifikationen oder europäische Systeme für die Cybersicherheitszertifizierung \
  mindestens der Vertrauenswürdigkeitsstufe „mittel“ gemäß Artikel 27 nicht oder nur zum Teil \
  angewandt oder sind solche harmonisierten Normen, gemeinsamen Spezifikationen oder europäischen \
  Schemata für die Cybersicherheitszertifizierung nicht vorhanden, so sind die Produkte mit \
  digitalen Elementen und die vom Hersteller festgelegten Verfahren im Hinblick auf die \
  grundlegenden Cybersicherheitsanforderungen einem der folgenden Verfahren zu unterziehen: a) \
  EU-Baumusterprüfverfahren (auf der Grundlage von Modul B) gemäß Anhang VIII und anschließend \
  Konformität mit dem EU-Baumuster auf der Grundlage der internen Fertigungskontrolle (auf der \
  Grundlage von Modul C) gemäß Anhang VIII oder b) eine Konformitätsbewertung auf der Grundlage \
  einer umfassenden Qualitätssicherung (auf der Grundlage von Modul H) gemäß Anhang VIII."

def art32_3 : Zitat := zitat "02024R2847-20241120" "Art. 32 Abs. 3"
  "Handelt es sich bei dem Produkt um ein wichtiges Produkt mit digitalen Elementen, das in Klasse \
  II gemäß Anhang III fällt, so erbringt der Hersteller den Nachweis der Konformität mit den \
  grundlegenden Cybersicherheitsanforderungen in Anhang I anhand eines der folgenden Verfahren: a) \
  EU-Baumusterprüfverfahren (auf der Grundlage von Modul B) gemäß Anhang VIII und anschließend \
  Konformität mit dem EU-Baumuster auf der Grundlage der internen Fertigungskontrolle (auf der \
  Grundlage von Modul C) gemäß Anhang VIII; b) eine Konformitätsbewertung auf der Grundlage einer \
  umfassenden Qualitätssicherung (auf der Grundlage von Modul H) gemäß Anhang VIII, oder c) sofern \
  verfügbar und anwendbar, ein europäisches Schema für die Cybersicherheitszertifizierung gemäß \
  Artikel 27 Absatz 9 der vorliegenden Verordnung mindestens auf der Vertrauenswürdigkeitsstufe \
  „mittel“ gemäß der Verordnung (EU) 2019/881."

def art32_4 : Zitat := zitat "02024R2847-20241120" "Art. 32 Abs. 4"
  "Bei in Anhang IV aufgeführten kritischen Produkten mit digitalen Elementen wird der Nachweis der \
  Konformität mit den grundlegenden Cybersicherheitsanforderungen in Anhang I anhand eines der \
  folgenden Verfahren erbracht: a) ein europäisches Schema für die Cybersicherheitszertifizierung \
  gemäß Artikel 8 Absatz 1 oder b) wenn die Bedingungen des Artikels 8 Absatz 1 nicht erfüllt sind, \
  eines der in Absatz 3 genannten Verfahren."

def art32_5 : Zitat := zitat "02024R2847-20241120" "Art. 32 Abs. 5"
  "Hersteller von Produkten mit digitalen Elementen, die als freie und quelloffene Software gelten \
  und in die in Anhang III aufgeführten Kategorien fallen, können die Konformität mit den \
  grundlegenden Cybersicherheitsanforderungen in Anhang I anhand eines der in Absatz 1 dieses \
  Artikels genannten Verfahren nachweisen, sofern die in Artikel 31 genannte technische \
  Dokumentation zum Zeitpunkt des Inverkehrbringens dieser Produkte der Öffentlichkeit zugänglich \
  gemacht wird."

def art69_2 : Zitat := zitat "02024R2847-20241120" "Art. 69 Abs. 2"
  "Produkte mit digitalen Elementen, die vor dem 11. Dezember 2027 in den Verkehr gebracht wurden, \
  unterliegen den in dieser Verordnung festgelegten Anforderungen nur dann, wenn nach diesem \
  Zeitpunkt diese Produkte einer wesentlichen Änderung unterliegen."

def art69_3 : Zitat := zitat "02024R2847-20241120" "Art. 69 Abs. 3"
  "Abweichend von Absatz 2 des vorliegenden Artikels gelten die in Artikel 14 festgelegten Pflichten \
  für alle Produkte mit digitalen Elementen, die in den Anwendungsbereich dieser Verordnung fallen \
  und vor dem 11. Dezember 2027 in den Verkehr gebracht wurden."

def art71_2 : Zitat := zitat "02024R2847-20241120" "Art. 71 Abs. 2"
  "Diese Verordnung gilt ab dem 11. Dezember 2027. Artikel 14 gilt jedoch ab dem 11. September \
  2026, und Kapitel IV (Artikel 35 bis 51) gilt ab dem 11. Juni 2026."

def anhangIII_klasseI_auszug : Zitat := zitat "02024R2847-20241120" "Anhang III Klasse I Nr. 2–3"
  "2. eigenständige und eingebettete Browser 3. Passwort-Manager"

def anhangIII_klasseII : Zitat := zitat "02024R2847-20241120" "Anhang III Klasse II"
  "Klasse II 1. Hypervisoren und Container-Runtime-Systeme, die eine virtualisierte Ausführung von \
  Betriebssystemen und ähnlichen Umgebungen unterstützen 2. Firewalls, Intrusion-Detection-Systeme \
  und Intrusion-Prevention-Systeme 3. manipulationssichere Mikroprozessoren 4. manipulationssichere \
  Mikrocontroller"

def anhangIV_voll : Zitat := zitat "02024R2847-20241120" "Anhang IV"
  "1. Hardwaregeräte mit Sicherheitsboxen 2. Smart-Meter-Gateways in intelligenten Messsystemen im \
  Sinne des Artikels 2 Nummer 23 der Richtlinie (EU) 2019/944 des Europäischen Parlaments und des \
  Rates ( 5 ) sowie andere Geräte für fortgeschrittene Sicherheitszwecke, einschließlich der \
  sicheren Kryptoverarbeitung 3. Chipkarten oder ähnliche Geräte, einschließlich \
  Sicherheitselemente"

def erwg12_saas : Zitat := zitat "32024R2847" "ErwG 12 Satz 3–5"
  "Dagegen fallen Websites, die die Funktionalität eines Produkts mit digitalen Elementen nicht \
  unterstützen, oder Cloud-Dienste, die außerhalb der Verantwortung eines Herstellers eines \
  Produkts mit digitalen Elementen entworfen und entwickelt wurden, nicht in den Anwendungsbereich \
  dieser Verordnung. Die Richtlinie (EU) 2022/2555 gilt für Cloud-Computing-Dienste und \
  Cloud-Dienstmodelle wie SaaS (Software as a Service), PaaS (Platform as a Service) oder IaaS \
  (Infrastructure as a Service). Die Einrichtungen, die Cloud-Computing-Dienste in der Union \
  erbringen und die gemäß Artikel 2 des Anhangs der Empfehlung 2003/361/EG als mittlere Unternehmen \
  gelten oder die Schwellenwerte für mittlere Unternehmen gemäß Absatz 1 jenes Artikels \
  überschreiten, fallen in den Anwendungsbereich der genannten Richtlinie."

def erwg15_geschaeftstaetigkeit : Zitat := zitat "32024R2847" "ErwG 15 Satz 2–3"
  "Eine Lieferung im Zusammenhang mit einer Geschäftstätigkeit ist möglicherweise nicht nur dadurch \
  gekennzeichnet, dass für ein Produkt mit digitalen Elementen ein Preis verlangt wird, sondern \
  auch dadurch, dass für technische Unterstützungsleistungen ein Entgelt verlangt wird, das nicht \
  nur der Deckung der tatsächlichen Kosten dient, dass eine Gewinnerzielungsabsicht besteht, \
  beispielsweise durch Bereitstellung einer Softwareplattform, über die der Hersteller andere \
  Dienste gewinnorientiert anbietet, oder dass als Bedingung für die Nutzung die Verarbeitung \
  personenbezogener Daten zu anderen Zwecken als der alleinigen Verbesserung der Sicherheit, \
  Kompatibilität oder Interoperabilität der Software verlangt wird oder dass Spenden angenommen \
  werden, die die mit der Konzeption, Entwicklung und Bereitstellung eines Produkts mit digitalen \
  Elementen verbundenen Kosten übersteigen. Die Annahme von Spenden ohne Gewinnabsicht sollte nicht \
  als Geschäftstätigkeit gelten."

def erwg18_foss : Zitat := zitat "32024R2847" "ErwG 18 Satz 3–7"
  "In Bezug auf Wirtschaftsakteure, die in den Anwendungsbereich dieser Verordnung fallen, sollte \
  nur freie und quelloffene Software, die auf dem Markt bereitgestellt und somit zum Vertrieb oder \
  zur Nutzung im Rahmen einer Geschäftstätigkeit verfügbar gemacht wird, in den Anwendungsbereich \
  dieser Verordnung fallen. Die bloßen Umstände, unter denen das Produkt mit digitalen Elementen \
  entwickelt wurde, oder die Art und Weise, wie die Entwicklung finanziert wurde, sollten daher bei \
  der Bestimmung des kommerziellen oder nichtkommerziellen Charakters der entsprechenden Tätigkeit \
  nicht berücksichtigt werden. Insbesondere sollte für die Zwecke dieser Verordnung und in Bezug \
  auf die Wirtschaftsakteure, die in ihren Anwendungsbereich fallen, die Bereitstellung von \
  Produkten mit digitalen Elementen, die als freie und quelloffene Software eingestuft und von ihren \
  Herstellern nicht zu Geld gemacht werden, nicht als Geschäftstätigkeit betrachtet werden, damit \
  sichergestellt ist, dass klar zwischen der Entwicklungs- und der Lieferphase unterschieden wird. \
  Darüber hinaus sollte die Lieferung von Produkten mit digitalen Elementen, die als freie und \
  quelloffene Softwarekomponenten eingestuft werden und zur Integration durch andere Hersteller in \
  ihre eigenen Produkte mit digitalen Elementen bestimmt sind, nur dann als Bereitstellung auf dem \
  Markt betrachtet werden, wenn die Komponente von ihrem ursprünglichen Hersteller zu Geld gemacht \
  wird. Beispielsweise sollte allein der Umstand, dass ein Produkt quelloffener Software mit \
  digitalen Elementen von den Herstellern finanziell unterstützt wird oder dass Hersteller zur \
  Entwicklung eines solchen Produkts beitragen, für sich genommen nicht ausschlaggebend für die \
  Feststellung sein, dass die Tätigkeit kommerzieller Art ist."

def erwg18_gemeinnuetzig : Zitat := zitat "32024R2847" "ErwG 18 Satz 9–10"
  "Schließlich sollte für die Zwecke dieser Verordnung die Entwicklung von Produkten mit digitalen \
  Elementen, die als freie und quelloffene Software eingestuft werden, durch gemeinnützige \
  Organisationen nicht als kommerzielle Tätigkeit betrachtet werden, sofern die Organisation so \
  angelegt ist, dass sichergestellt ist, dass alle Einnahmen nach Abzug der Kosten zur \
  Verwirklichung gemeinnütziger Ziele verwendet werden. Diese Verordnung gilt nicht für natürliche \
  oder juristische Personen, die mit Quellcode zu Produkten mit digitalen Elementen beitragen, die \
  als freie und quelloffene Software eingestuft sind und nicht ihrer Verantwortung unterliegen."

def erwg19_verwalter : Zitat := zitat "32024R2847" "ErwG 19 Satz 6"
  "Da in der vereinfachten und maßgeschneiderten Regulierungsregelung für Verwalter quelloffener \
  Software nicht dieselben Verpflichtungen wie für Hersteller im Rahmen dieser Verordnung \
  vorgesehen sind, sollte es ihnen nicht gestattet sein, die CE-Kennzeichnung auf Produkten mit \
  digitalen Elementen, deren Entwicklung sie unterstützen, anzubringen."

/-! ## 1. Gestaffelter Geltungsbeginn und 15-Monats-Zeitfenster (Art. 71 Abs. 2, Art. 69 Abs. 2–3) -/

/-- Beginn der Anwendung von Kapitel IV (Art. 35 bis 51 — Notifizierung von
    Konformitätsbewertungsstellen): 11. Juni 2026 (`20260611`). -/
def stichtagKapitelIV : DatumZahl := 20260611

/-- Beginn der Anwendung der Meldepflichten nach Art. 14: 11. September 2026 (`20260911`). -/
def stichtagMeldepflicht : DatumZahl := 20260911

/-- Beginn der Vollanwendung der übrigen Verordnung: 11. Dezember 2027 (`20271211`). -/
def stichtagVollanwendung : DatumZahl := 20271211

/-- Regelungsbereiche des CRA für die zeitliche Anwendbarkeitsprüfung nach Art. 71 Abs. 2. -/
inductive RegelungsbereichCRA where
  /-- Kapitel IV (Art. 35 bis 51): Notifizierung von Konformitätsbewertungsstellen. -/
  | kapitelIVNotifizierung
  /-- Art. 14: Meldepflichten der Hersteller. -/
  | meldepflichtArt14
  /-- Art. 13: Materielle Herstellerpflichten (inkl. Unterstützungszeitraum und Anhang I). -/
  | herstellerpflichtenArt13
  /-- Art. 16: Einheitliche Meldeplattform der ENISA (von Art. 14 Abs. 1 und 3 vorausgesetzt). -/
  | meldeplattformArt16
  /-- Art. 24 Abs. 3: Meldepflichten der Verwalter quelloffener Software. -/
  | verwalterArt24
  /-- Art. 52–58: Marktüberwachung und Durchsetzung. -/
  | marktueberwachungArt52
  /-- Art. 64: Geldbußen (insbesondere Art. 64 Abs. 2 für Verstöße gegen Art. 14). -/
  | sanktionenArt64
  /-- Sonstige Bestimmungen der Verordnung (z. B. Art. 18–23, 28–32, 65). -/
  | vollanwendungAllgemein
deriving DecidableEq, Repr

/-- Auslegungslesart zum Verhältnis zwischen dem vorgezogenen Geltungsbeginn von Art. 14
    (11. 9. 2026) und der von Art. 14 Abs. 1 und 3 vorausgesetzten einheitlichen Meldeplattform
    des Art. 16.
    Wichtig: Für Geldbußen nach Art. 64 ist eine teleologische Vorziehung auf den 11. 9. 2026
    wegen des strafrechtlichen/strafähnlichen Bestimmtheitsgebots (Art. 49 Abs. 1 GRCh,
    *nulla poena sine lege*) in **beiden** Lesarten ausgeschlossen; zwischen `20260911` und
    `20271210` verbleibt für Art.-14-Verstöße unionsrechtlich die CRA-Sanktionslücke bzw.
    allenfalls nationales Sanktionsrecht aus Art. 4 Abs. 3 EUV. -/
inductive LesartArt71Akzessorisch where
  /-- Strenger Wortlaut des Art. 71 Abs. 2: Vor dem 11. 12. 2027 gelten ausschließlich Kapitel IV
      (ab 11. 6. 2026) und Art. 14 (ab 11. 9. 2026); Art. 16, Art. 52 und Art. 64 gelten erst ab
      dem 11. 12. 2027. -/
  | strengerWortlautArt71
  /-- Teleologische Akzessorietät allein für die einheitliche Meldeplattform (Art. 16): Da
      Art. 14 Abs. 1 und 3 die Meldung über die Plattform nach Art. 16 vorschreiben, gilt Art. 16
      ab dem 11. 9. 2026 mit; Art. 52 und insbesondere Art. 64 (Art. 49 Abs. 1 GRCh) bleiben erst
      ab dem 11. 12. 2027 anwendbar. -/
  | teleologischPlattformArt16
deriving DecidableEq, Repr

/-- Liegt das Datum im 15-Monats-Zeitfenster (`20260911 ≤ d < 20271211`), in dem Art. 14 bereits
    gilt, Art. 13 aber noch nicht gilt? -/
def imFuenfzehnMonatsFenster (datum : DatumZahl) : Bool :=
  stichtagMeldepflicht ≤ datum && datum < stichtagVollanwendung

/-- Stichtagsprüfung nach Art. 71 Abs. 2 unter Berücksichtigung der gewählten Akzessorietätslesart.
    Art. 64 (Geldbußen) gilt wegen Art. 49 Abs. 1 GRCh in *keiner* Lesart vor dem 11. 12. 2027. -/
def giltAmStichtag (lesart : LesartArt71Akzessorisch)
    (bereich : RegelungsbereichCRA) (datum : DatumZahl) : Bool :=
  match bereich with
  | .kapitelIVNotifizierung => stichtagKapitelIV ≤ datum
  | .meldepflichtArt14 => stichtagMeldepflicht ≤ datum
  | .herstellerpflichtenArt13
  | .verwalterArt24
  | .marktueberwachungArt52
  | .sanktionenArt64
  | .vollanwendungAllgemein => stichtagVollanwendung ≤ datum
  | .meldeplattformArt16 =>
      match lesart with
      | .strengerWortlautArt71 => stichtagVollanwendung ≤ datum
      | .teleologischPlattformArt16 => stichtagMeldepflicht ≤ datum

/-- Übergangsrechtliche Anwendbarkeit auf ein Produkt anhand seines Inverkehrbringensdatums und
    einer etwaigen wesentlichen Änderung nach dem 11. Dezember 2027 (Art. 69 Abs. 2–3). -/
structure UebergangsSachverhalt where
  /-- Datum des erstmaligen Inverkehrbringens auf dem Unionsmarkt (Art. 3 Nr. 21). -/
  inverkehrbringen : DatumZahl
  /-- Erfolgte ab dem 11. 12. 2027 eine wesentliche Änderung (Art. 3 Nr. 30, Art. 69 Abs. 2)? -/
  wesentlicheAenderungAbStichtag : Option Bool
  /-- Prüfzeitpunkt (z. B. Zeitpunkt einer Schwachstellenkenntnis oder Marktüberwachung). -/
  pruefdatum : DatumZahl
deriving DecidableEq, Repr

/-- Unterliegt das Produkt am `pruefdatum` den materiellen CRA-Anforderungen (Art. 13, Anhang I)?
    Ein am `pruefdatum` noch nicht in Verkehr gebrachtes Produkt (`pruefdatum < inverkehrbringen`)
    unterliegt zu diesem Zeitpunkt noch nicht der Verordnung. -/
def unterliegtMateriellenAnforderungen (s : UebergangsSachverhalt) : Ergebnis :=
  if s.pruefdatum < stichtagVollanwendung then
    .nein
  else if s.pruefdatum < s.inverkehrbringen then
    .nein
  else if stichtagVollanwendung ≤ s.inverkehrbringen then
    .ja
  else
    -- Vor dem 11. 12. 2027 in Verkehr gebracht: nur bei wesentlicher Änderung ab dem 11. 12. 2027.
    vonOption s.wesentlicheAenderungAbStichtag

/-- Unterliegt ein im sachlichen Anwendungsbereich liegendes Produkt am `pruefdatum` der
    Meldepflicht nach Art. 14 (Art. 71 Abs. 2 i. V. m. Art. 69 Abs. 3)?
    * Vor dem 11. 9. 2026 (`stichtagMeldepflicht`) gilt Art. 14 noch nicht (`.nein`).
    * Ein erst nach `pruefdatum` in Verkehr gebrachtes Produkt (`pruefdatum < inverkehrbringen`,
      z. B. Inverkehrbringen erst 2028 bei Prüfung im Zeitraum `20260911..20271210`) unterliegt am
      Prüfzeitpunkt noch nicht der Meldepflicht (`.nein`).
    * Ab dem 11. 9. 2026 gilt Art. 14 für jedes bereits in Verkehr gebrachte Produkt
      uneingeschränkt (`.ja`): Im 15-Monats-Zeitfenster (`20260911..20271210`) greift die
      Bestandsschutzausnahme des Art. 69 Abs. 2 noch gar nicht, und ab dem 11. 12. 2027 erstreckt
      Art. 69 Abs. 3 Art. 14 ausdrücklich auf sämtliche Altprodukte ohne zeitliche Rückwärtsgrenze. -/
def unterliegtMeldepflichtZeitlich (s : UebergangsSachverhalt) : Ergebnis :=
  if s.pruefdatum < stichtagMeldepflicht then
    .nein
  else if s.pruefdatum < s.inverkehrbringen then
    .nein
  else
    .ja

/-! ## 2. Sachlicher Anwendungsbereich, Datenfernverarbeitung/SaaS und FOSS (Art. 2, Art. 3) -/

/-- Sektorale Bereichsausnahmen und Ausschlusstatbestände nach Art. 2 Abs. 2–7. -/
inductive SektorAusnahme where
  /-- Keine sektorale Bereichsausnahme nach Art. 2 Abs. 2–7. -/
  | keine
  /-- Medizinprodukte nach VO (EU) 2017/745 (Art. 2 Abs. 2 Buchst. a). -/
  | medizinprodukte2017_745
  /-- In-vitro-Diagnostika nach VO (EU) 2017/746 (Art. 2 Abs. 2 Buchst. b). -/
  | inVitroDiagnostika2017_746
  /-- Kraftfahrzeuge und Fahrzeugsysteme oder -bauteile nach VO (EU) 2019/2144 (Art. 2 Abs. 2 Buchst. c). -/
  | kraftfahrzeuge2019_2144
  /-- Nach VO (EU) 2018/1139 zertifizierte Luftfahrtprodukte (Art. 2 Abs. 3). -/
  | luftfahrtZertifiziert2018_1139
  /-- Schiffsausrüstung nach RL 2014/90/EU (Art. 2 Abs. 4). -/
  | schiffsausruestung2014_90
  /-- Durch delegierten Rechtsakt nach Art. 2 Abs. 5 ausgeschlossenes Produkt. -/
  | delegierterAusschlussArt2Abs5
  /-- Identisches Ersatzteil nach denselben Spezifikationen (Art. 2 Abs. 6). -/
  | ersatzteilIdentischArt2Abs6
  /-- Ausschließlich für nationale Sicherheit oder Verteidigung entwickelt/geändert (Art. 2 Abs. 7). -/
  | nationaleSicherheitOderVerteidigungArt2Abs7
  /-- Speziell für die Verarbeitung von Verschlusssachen konzipiert (Art. 2 Abs. 7). -/
  | verschlusssachenArt2Abs7
deriving DecidableEq, Repr

/-- Beschaffenheit eines digitalen Angebots zur Abgrenzung von Produkt mit digitalen Elementen,
    Datenfernverarbeitungslösung und bloßem Cloud- oder SaaS-Dienst (Art. 3 Nr. 1–2, ErwG 12). -/
inductive ProduktOderDienstArt where
  /-- Lokales oder eingebettetes Hardware- oder Softwareprodukt (inkl. getrennt in Verkehr
      gebrachter Komponenten, Art. 3 Nr. 1). -/
  | hardwareOderSoftwareProdukt
  /-- Entfernt stattfindende Datenverarbeitung / Cloud-Backend: nur dann Teil eines Produkts mit
      digitalen Elementen, wenn die Software vom Hersteller oder unter dessen Verantwortung
      konzipiert und entwickelt wurde UND ohne sie das Produkt eine seiner Funktionen nicht
      erfüllen könnte (Art. 3 Nr. 2, ErwG 12). -/
  | datenfernverarbeitung (unterHerstellerverantwortung : Option Bool)
      (fuerProduktfunktionErforderlich : Option Bool)
  /-- Eigenständiger Cloud-, SaaS-, PaaS- oder IaaS-Dienst oder reine Website ohne funktionale
      Bindung an ein Produkt mit digitalen Elementen (ErwG 12). -/
  | reinesSaaSOderWebsite
deriving DecidableEq, Repr

/-- Prüfung, ob ein digitales Angebot als Produkt mit digitalen Elementen einschließlich seiner
    Datenfernverarbeitungslösung gilt (Art. 3 Nr. 1–2, ErwG 12). -/
def istProduktMitDigitalenElementen : ProduktOderDienstArt → Ergebnis
  | .hardwareOderSoftwareProdukt => .ja
  | .datenfernverarbeitung verantw erf =>
      ergebnisUnd (vonOption verantw) (vonOption erf)
  | .reinesSaaSOderWebsite => .nein

/-- Auslegungslesart zur Frage, wann freie und quelloffene Software (Art. 3 Nr. 48) „im Rahmen
    einer Geschäftstätigkeit“ auf dem Unionsmarkt bereitgestellt wird (Art. 2 Abs. 1, Art. 3 Nr. 22,
    ErwG 15 und ErwG 18). -/
inductive LesartFossGeschaeftstaetigkeit where
  /-- Konkretisierung nach ErwG 15 und ErwG 18: Monetarisierung, gewinnorientierter Support,
      Plattform-Monetarisierung, zweckfremde Datenverarbeitung oder kostendeckungsüberschreitende
      Spenden begründen Geschäftstätigkeit; reine Entwicklung, Sponsoring durch Dritte,
      regelmäßige Releases, gemeinnützige Reinvestition und Spenden ohne Gewinnabsicht nicht. -/
  | erwg18Monetarisierung
  /-- Enge Wortlautlesart allein anhand von Art. 3 Nr. 22 ohne Bindungswirkung der
      Erwägungsgründe: nur unmittelbares Entgelt ist sicher `.ja`, reine Eigen- oder Privatnutzung
      sicher `.nein`, alle atypischen Finanzierungsmodelle bleiben `.offen`. -/
  | strengerWortlautOhneErwg
deriving DecidableEq, Repr

/-- Vertriebs- oder Bereitstellungsmodell bei freier und quelloffener Software (ErwG 15, 18, 20). -/
inductive FossVertriebsmodell where
  /-- Keine FOSS, sondern proprietäre Software oder Hardware im geschäftlichen Verkehr. -/
  | keineFossGeschaeftlich
  /-- Keine FOSS, aber rein private/nichtgeschäftliche Abgabe oder behördlicher Eigenbedarf
      (Art. 3 Nr. 22, ErwG 16). -/
  | keineFossNichtGeschaeftlich
  /-- FOSS gegen Kauf- oder Lizenzpreis oder sonstige unmittelbare Monetarisierung (ErwG 15, 18). -/
  | fossGegenEntgeltOderMonetarisierung
  /-- FOSS mit entgeltlichem technischem Support oberhalb reiner Kostendeckung (ErwG 15). -/
  | fossBezahlterSupportUeberKosten
  /-- FOSS als Plattform, über die der Hersteller andere Dienste gewinnorientiert anbietet (ErwG 15). -/
  | fossPlattformGewinnorientiert
  /-- FOSS, deren Nutzung an eine Verarbeitung personenbezogener Daten zu anderen Zwecken als
      Sicherheit, Kompatibilität oder Interoperabilität geknüpft ist (ErwG 15). -/
  | fossDatenverarbeitungZweckfremd
  /-- FOSS mit Spendenannahme oberhalb der Konzeptions-, Entwicklungs- und Bereitstellungskosten
      mit Gewinnerzielungsabsicht (ErwG 15). -/
  | fossSpendenUeberKosten
  /-- FOSS mit Spenden ohne Gewinnerzielungsabsicht (ErwG 15 Satz 3). -/
  | fossSpendenOhneGewinnabsicht
  /-- FOSS-Entwicklung durch gemeinnützige Organisation, deren Einnahmen nach Abzug der Kosten
      vollständig gemeinnützigen Zielen dienen (ErwG 18 Satz 9). -/
  | fossGemeinnuetzigMitReinvestition
  /-- Nicht monetarisierte FOSS-Komponente (auch bei finanzieller Unterstützung oder Codebeiträgen
      anderer Hersteller oder regelmäßigen Releases, ErwG 18 Satz 6–8). -/
  | fossNichtMonetarisiertTrotzSponsoring
  /-- Bloßer Quellcode-Beitragender zu fremdem FOSS-Projekt (ErwG 18 Satz 10). -/
  | fossNurCodeBeitragender
  /-- Bloße Bereitstellung in offenem Archiv / Paketmanager ohne eigene Geschäftstätigkeit (ErwG 20). -/
  | fossOffenesArchivOhneGeschaeft
  /-- Ungeklärter Grenzfall der Geschäftstätigkeit. -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Prüfung, ob eine Bereitstellung auf dem Markt „im Rahmen einer Geschäftstätigkeit“ nach
    Art. 3 Nr. 22 (i. V. m. ErwG 15, 18, 20) vorliegt. -/
def imRahmenEinerGeschaeftstaetigkeit (lesart : LesartFossGeschaeftstaetigkeit)
    (modell : FossVertriebsmodell) : Ergebnis :=
  match modell with
  | .keineFossGeschaeftlich => .ja
  | .keineFossNichtGeschaeftlich => .nein
  | .fossGegenEntgeltOderMonetarisierung => .ja
  | .fossNurCodeBeitragender => .nein
  | .ungeklaert => .offen
  | .fossBezahlterSupportUeberKosten
  | .fossPlattformGewinnorientiert
  | .fossDatenverarbeitungZweckfremd
  | .fossSpendenUeberKosten =>
      match lesart with
      | .erwg18Monetarisierung => .ja
      | .strengerWortlautOhneErwg => .offen
  | .fossSpendenOhneGewinnabsicht
  | .fossGemeinnuetzigMitReinvestition
  | .fossNichtMonetarisiertTrotzSponsoring
  | .fossOffenesArchivOhneGeschaeft =>
      match lesart with
      | .erwg18Monetarisierung => .nein
      | .strengerWortlautOhneErwg => .offen

/-- Sachverhalt zur Prüfung des sachlichen Anwendungsbereichs des CRA (Art. 2 Abs. 1–7, Art. 3). -/
structure GeltungsSachverhalt where
  /-- Produkt- oder Dienstkategorie (Art. 3 Nr. 1–2, ErwG 12). -/
  angebot : ProduktOderDienstArt
  /-- Schließt der bestimmungsgemäße Zweck oder die vernünftigerweise vorhersehbare Verwendung
      eine direkte oder indirekte logische oder physische Datenverbindung mit einem Gerät oder
      Netz ein (Art. 2 Abs. 1)? -/
  hatDatenverbindung : Option Bool
  /-- Abgabe zum Vertrieb oder zur Verwendung auf dem Unionsmarkt (Art. 3 Nr. 22)? -/
  aufUnionsmarktAbgegeben : Bool
  /-- Vertriebs- bzw. FOSS-Geschäftsmodell (Art. 3 Nr. 22, ErwG 15, 18). -/
  vertriebsmodell : FossVertriebsmodell
  /-- Etwaige sektorale Bereichsausnahme nach Art. 2 Abs. 2–7. -/
  ausnahme : SektorAusnahme
deriving DecidableEq, Repr

/-- Fällt das Produkt in den sachlichen Anwendungsbereich des CRA (Art. 2 Abs. 1–7, Art. 3)? -/
def faelltInAnwendungsbereich (lesart : LesartFossGeschaeftstaetigkeit)
    (s : GeltungsSachverhalt) : Ergebnis :=
  if s.ausnahme ≠ .keine then
    .nein
  else if !s.aufUnionsmarktAbgegeben then
    .nein
  else
    let prod := istProduktMitDigitalenElementen s.angebot
    let verb := vonOption s.hatDatenverbindung
    let gesch := imRahmenEinerGeschaeftstaetigkeit lesart s.vertriebsmodell
    ergebnisUnd prod (ergebnisUnd verb gesch)

/-! ### Verwalter quelloffener Software (Art. 3 Nr. 14) -/

/-- Sachverhalt zur Einordnung als „Verwalter quelloffener Software“ nach Art. 3 Nr. 14. -/
structure VerwalterSachverhalt where
  /-- Handelt es sich um eine juristische Person (natürliche Personen sind ausgeschlossen)? -/
  istJuristischePerson : Bool
  /-- Ist die Person bereits Hersteller des Produkts im Sinne von Art. 3 Nr. 13? -/
  istHersteller : Bool
  /-- Gilt das Produkt als freie und quelloffene Software (Art. 3 Nr. 48)? -/
  istFreieUndQuelloffeneSoftware : Bool
  /-- Ist das Produkt für kommerzielle Tätigkeiten bestimmt (Art. 3 Nr. 14, ErwG 19)? -/
  fuerKommerzielleTaetigkeitenBestimmt : Option Bool
  /-- Besteht der Zweck oder das Ziel in systematischer und nachhaltiger Entwicklungsunterstützung? -/
  systematischeNachhaltigeUnterstuetzung : Option Bool
  /-- Stellt die juristische Person die Brauchbarkeit dieser Produkte sicher? -/
  stelltBrauchbarkeitSicher : Option Bool
deriving DecidableEq, Repr

/-- Prüfung der Eigenschaft als „Verwalter quelloffener Software“ nach Art. 3 Nr. 14.
    Verwalter quelloffener Software unterliegen dem abgespeckten Sonderregime des Art. 24 (nicht
    Art. 13), dürfen keine CE-Kennzeichnung anbringen (ErwG 19) und sind nach Art. 64 Abs. 10
    Buchst. b vollständig von Geldbußen befreit. -/
def istVerwalterQuelloffenerSoftware (v : VerwalterSachverhalt) : Ergebnis :=
  if !v.istJuristischePerson || v.istHersteller || !v.istFreieUndQuelloffeneSoftware then
    .nein
  else
    ergebnisUnd (vonOption v.fuerKommerzielleTaetigkeitenBestimmt)
      (ergebnisUnd (vonOption v.systematischeNachhaltigeUnterstuetzung)
        (vonOption v.stelltBrauchbarkeitSicher))

/-- Darf ein Verwalter quelloffener Software (als solcher, nicht als Hersteller) die
    CE-Kennzeichnung auf den von ihm unterstützten FOSS-Produkten anbringen (ErwG 19 Satz 6)? -/
def verwalterDarfCEAnbringen (v : VerwalterSachverhalt) : Ergebnis :=
  match istVerwalterQuelloffenerSoftware v with
  | .ja => .nein
  | .nein => .offen
  | .offen => .offen

/-! ### Unternehmensgrößenklassen (Art. 3 Nr. 19 i. V. m. Anhang Empfehlung 2003/361/EG) -/

/-- Unternehmensgrößenklassen nach Art. 3 Nr. 19 CRA i. V. m. Art. 2 Anhang Empfehlung 2003/361/EG
    (maßgeblich sowohl für die NIS-2-Abgrenzung in ErwG 12 / Art. 2 RL (EU) 2022/2555 als auch
    für die Bußgeldprivilegierung nach Art. 64 Abs. 10 Buchst. a CRA). -/
inductive Unternehmensgroesse where
  /-- Kleinstunternehmen: `< 10` JAE und (Umsatz `≤ 2 000 000 EUR` oder Bilanzsumme `≤ 2 000 000 EUR`). -/
  | kleinst
  /-- Kleinunternehmen: `< 50` JAE und (Umsatz `≤ 10 000 000 EUR` oder Bilanzsumme `≤ 10 000 000 EUR`). -/
  | klein
  /-- Mittleres Unternehmen: `< 250` JAE und (Umsatz `≤ 50 000 000 EUR` oder Bilanzsumme `≤ 43 000 000 EUR`). -/
  | mittel
  /-- Großunternehmen (oberhalb der KMU-Schwellen). -/
  | gross
deriving DecidableEq, Repr

/-- Ordnung der Unternehmensgrößenklassen (`kleinst < klein < mittel < gross`). -/
def groessenRang : Unternehmensgroesse → Nat
  | .kleinst => 0
  | .klein => 1
  | .mittel => 2
  | .gross => 3

/-- Umkehrung von `groessenRang` für die Zweijahresregel nach Art. 4 Abs. 2 Anhang
    Empfehlung 2003/361/EG. -/
def groesseVonRang : Nat → Unternehmensgroesse
  | 0 => .kleinst
  | 1 => .klein
  | 2 => .mittel
  | _ => .gross

/-- Schwellenwert-Einordnung eines *einzelnen* Geschäftsjahres anhand der
    **Jahresarbeitseinheiten (JAE)** nach Art. 5 Anhang Empfehlung 2003/361/EG (Vollzeitäquivalente
    über das gesamte Berichtsjahr, nicht bloße Kopfzahl), des Jahresumsatzes und der Bilanzsumme
    (Art. 2 Anhang; aggregierte Daten von Partner- und verbundenen Unternehmen nach Art. 6 Anhang
    vorausgesetzt).
    Hinweis: Ein einmaliges Über- oder Unterschreiten in einem Geschäftsjahr allein führt nach
    Art. 4 Abs. 2 Anhang noch nicht zum Statuswechsel — maßgeblich ist erst
    `kmuStatusNachZweijahresregel`. -/
def schwellenklasseGeschaeftsjahr (jae : Nat) (jahresumsatzEUR : Nat)
    (bilanzsummeEUR : Nat) : Unternehmensgroesse :=
  if jae < 10 && (jahresumsatzEUR ≤ 2000000 || bilanzsummeEUR ≤ 2000000) then
    .kleinst
  else if jae < 50 && (jahresumsatzEUR ≤ 10000000 || bilanzsummeEUR ≤ 10000000) then
    .klein
  else if jae < 250 && (jahresumsatzEUR ≤ 50000000 || bilanzsummeEUR ≤ 43000000) then
    .mittel
  else
    .gross

/-- Effektiver KMU-Status unter Anwendung der **Zweijahresregel** des Art. 4 Abs. 2 Anhang
    Empfehlung 2003/361/EG:
    Ein Unternehmen verliert oder erwirbt einen Status erst dann, wenn die maßgeblichen
    Schwellenwerte in **zwei aufeinanderfolgenden Geschäftsjahren** (`klasseVorjahr` und
    `klasseAktuell`) über- bzw. unterschritten werden. Mathematisch entspricht dies für jede
    Schwellengrenze dem Median von `(bisherigerStatus, klasseVorjahr, klasseAktuell)`. -/
def kmuStatusNachZweijahresregel (bisherigerStatus : Unternehmensgroesse)
    (klasseVorjahr klasseAktuell : Unternehmensgroesse) : Unternehmensgroesse :=
  let rb := groessenRang bisherigerStatus
  let r1 := groessenRang klasseVorjahr
  let r2 := groessenRang klasseAktuell
  if rb < r1 && rb < r2 then
    groesseVonRang (min r1 r2)
  else if r1 < rb && r2 < rb then
    groesseVonRang (max r1 r2)
  else
    bisherigerStatus

/-- Ist das Unternehmen ein Kleinst- oder Kleinunternehmen (relevant für Art. 64 Abs. 10 Buchst. a
    CRA sowie als Negativabgrenzung zu Art. 2 Abs. 1 NIS-2-RL)? -/
def istKleinstOderKlein : Unternehmensgroesse → Bool
  | .kleinst | .klein => true
  | .mittel | .gross => false

/-- Erreicht oder überschreitet das Unternehmen die Schwellenwerte für mittlere Unternehmen
    (Art. 2 Abs. 1 RL (EU) 2022/2555, ErwG 12 Satz 5 CRA)? -/
def istMittleresOderGrossesUnternehmen : Unternehmensgroesse → Bool
  | .kleinst | .klein => false
  | .mittel | .gross => true

/-! ## 3. Produktkategorien und Konformitätsbewertung (Art. 7, Art. 8, Art. 12, Art. 32, Anhänge III & IV) -/

/-- Alle 19 Produktkategorien der Klasse I in Anhang III. -/
inductive AnhangIIIKlasseI where
  | identitaetsmanagementUndPrivilegierterZugang
  | browser
  | passwortManager
  | schadsoftwareSucheEntfernungQuarantaene
  | vpnProdukt
  | netzmanagementsystem
  | siemSystem
  | bootmanager
  | pkiUndZertifikatssoftware
  | netzschnittstellen
  | betriebssystem
  | routerModemSwitch
  | mikroprozessorSicherheitsrelevant
  | mikrocontrollerSicherheitsrelevant
  | asicFpgaSicherheitsrelevant
  | virtuellerAssistentSmartHome
  | smartHomeSicherheitsprodukt
  | vernetztesSpielzeugInteraktionOderOrtung
  | wearableGesundheitOderKinder
deriving DecidableEq, Repr

/-- Alle 4 Produktkategorien der Klasse II in Anhang III. -/
inductive AnhangIIIKlasseII where
  | hypervisorOderContainerRuntime
  | firewallIdsIps
  | manipulationssichererMikroprozessor
  | manipulationssichererMikrocontroller
deriving DecidableEq, Repr

/-- Alle 3 Kategorien kritischer Produkte in Anhang IV. -/
inductive AnhangIVKategorie where
  | hardwaregeraetMitSicherheitsbox
  | smartMeterGatewayOderKryptoverarbeitung
  | chipkarteOderSicherheitselement
deriving DecidableEq, Repr

/-- Risikokategorie eines Produkts mit digitalen Elementen nach Art. 7, Art. 8 und Anhängen III/IV. -/
inductive ProduktkategorieCRA where
  /-- Standardprodukt (weder Anhang III noch Anhang IV). -/
  | standard
  /-- Wichtiges Produkt Klasse I (Art. 7 Abs. 1, Anhang III Klasse I). -/
  | wichtigKlasseI (kat : AnhangIIIKlasseI)
  /-- Wichtiges Produkt Klasse II (Art. 7 Abs. 1, Anhang III Klasse II). -/
  | wichtigKlasseII (kat : AnhangIIIKlasseII)
  /-- Kritisches Produkt (Art. 8 Abs. 1, Anhang IV). -/
  | kritisch (kat : AnhangIVKategorie)
deriving DecidableEq, Repr

/-- Konformitätsbewertungsverfahren gemäß Art. 32 Abs. 1–4 und Anhang VIII. -/
inductive Konformitaetsverfahren where
  /-- Internes Kontrollverfahren / Selbstbewertung (Modul A, Art. 32 Abs. 1 Buchst. a). -/
  | modulAIntern
  /-- EU-Baumusterprüfung + interne Fertigungskontrolle (Modul B+C, Art. 32 Abs. 1 Buchst. b). -/
  | modulBC
  /-- Umfassende Qualitätssicherung durch notifizierte Stelle (Modul H, Art. 32 Abs. 1 Buchst. c). -/
  | modulH
  /-- Europäisches Schema für die Cybersicherheitszertifizierung nach VO (EU) 2019/881
      mindestens der Vertrauenswürdigkeitsstufe „mittel“ (Art. 8 Abs. 1, Art. 27 Abs. 9, Art. 32). -/
  | euZertifizierungMittelOderHoeher
deriving DecidableEq, Repr

/-- Kontextparameter für die Wahl des Konformitätsbewertungsverfahrens nach Art. 32. -/
structure KonformitaetsKontext where
  /-- Risikokategorie des Produkts (Art. 7, Art. 8, Anhänge III/IV). -/
  kategorie : ProduktkategorieCRA
  /-- Wurden harmonisierte Normen, gemeinsame Spezifikationen oder ein europäisches
      Zertifizierungsschema ≥ „mittel“ nach Art. 27 vollständig angewandt (relevant für
      Klasse I nach Art. 32 Abs. 2)? -/
  harmonisierteNormVollstaendigAngewandt : Bool
  /-- Ist ein einschlägiges europäisches Zertifizierungsschema nach Art. 27 Abs. 9 verfügbar und
      anwendbar? -/
  zertifizierungsschemaVerfuegbar : Bool
  /-- Hat die Kommission einen delegierten Rechtsakt nach Art. 8 Abs. 1 erlassen, der eine
      obligatorische Zertifizierung für diese Anhang-IV-Kategorie vorschreibt? -/
  delegierterRechtsaktArt8Abs1Erlassen : Bool
  /-- Gilt das Produkt als freie und quelloffene Software (Art. 3 Nr. 48)? -/
  istFoss : Bool
  /-- Wird die technische Dokumentation nach Art. 31 bei Inverkehrbringen öffentlich zugänglich
      gemacht (Voraussetzung des FOSS-Privilegs in Art. 32 Abs. 5)? -/
  technischeDokuOeffentlich : Bool
deriving DecidableEq, Repr

/-- Prüfung, ob das gewählte Konformitätsbewertungsverfahren nach Art. 32 Abs. 1–5 zulässig ist. -/
def konformitaetsverfahrenZulaessig (k : KonformitaetsKontext)
    (v : Konformitaetsverfahren) : Ergebnis :=
  let zulaessigArt32Abs1 : Bool :=
    match v with
    | .modulAIntern | .modulBC | .modulH => true
    | .euZertifizierungMittelOderHoeher => k.zertifizierungsschemaVerfuegbar
  let zulaessigArt32Abs3 : Bool :=
    match v with
    | .modulAIntern => false
    | .modulBC | .modulH => true
    | .euZertifizierungMittelOderHoeher => k.zertifizierungsschemaVerfuegbar
  match k.kategorie with
  | .standard =>
      vonBool zulaessigArt32Abs1
  | .wichtigKlasseI _ =>
      if k.istFoss && k.technischeDokuOeffentlich then
        -- Art. 32 Abs. 5: FOSS in Anhang III darf stets nach Art. 32 Abs. 1 (inkl. Modul A) bewerten.
        vonBool zulaessigArt32Abs1
      else if k.harmonisierteNormVollstaendigAngewandt then
        vonBool zulaessigArt32Abs1
      else
        -- Art. 32 Abs. 2: Ohne vollständige Norm- oder Spezifikationsanwendung kein Modul A.
        match v with
        | .modulAIntern => .nein
        | .modulBC | .modulH => .ja
        | .euZertifizierungMittelOderHoeher =>
            -- Art. 27 Abs. 9 Satz 2: Zertifikat ≥ mittel hebt Drittprüfungspflicht nach Art. 32 Abs. 2 a/b auf.
            vonBool k.zertifizierungsschemaVerfuegbar
  | .wichtigKlasseII _ =>
      if k.istFoss && k.technischeDokuOeffentlich then
        -- Art. 32 Abs. 5 gilt für ALLE in Anhang III aufgeführten Kategorien (auch Klasse II!).
        vonBool zulaessigArt32Abs1
      else
        vonBool zulaessigArt32Abs3
  | .kritisch _ =>
      -- Art. 32 Abs. 4: Das FOSS-Privileg des Art. 32 Abs. 5 gilt NICHT für Anhang IV!
      if k.delegierterRechtsaktArt8Abs1Erlassen && k.zertifizierungsschemaVerfuegbar then
        match v with
        | .euZertifizierungMittelOderHoeher => .ja
        | _ => .nein
      else
        -- Rückfall nach Art. 8 Abs. 1 UAbs. 2 Satz 3 und Art. 32 Abs. 4 Buchst. b auf Art. 32 Abs. 3.
        vonBool zulaessigArt32Abs3

/-- Verzahnung mit dem AI Act (Art. 12 Abs. 2–3 CRA):
    Unterliegt ein Hochrisiko-KI-System, das zugleich Produkt mit digitalen Elementen ist, für die
    CRA-Cybersicherheitsanforderungen dem Konformitätsbewertungsverfahren des AI Act (Art. 43 KI-VO)
    oder abweichend den strengeren CRA-Verfahren (Art. 12 Abs. 3 CRA)? -/
inductive KonformitaetsRegimeKI where
  /-- Grundsatz des Art. 12 Abs. 2 CRA: Konformitätsbewertung nach Art. 43 VO (EU) 2024/1689. -/
  | aiActArt43
  /-- Rückausnahme des Art. 12 Abs. 3 CRA: Für die CRA-Cybersicherheitsanforderungen gelten die
      Drittprüfungs- oder Zertifizierungsverfahren des CRA statt der internen Kontrolle nach Anhang VI KI-VO. -/
  | craVerfahrenVorrangig
deriving DecidableEq, Repr

/-- Bestimmung des maßgeblichen Konformitätsbewertungsregimes für ein Hochrisiko-KI-System mit
    digitalen Elementen (Art. 12 Abs. 2–3 CRA). -/
def konformitaetsRegimeFuerHochrisikoKI (k : KonformitaetsKontext)
    (aiActInterneKontrolleAnhangVI : Bool) : KonformitaetsRegimeKI :=
  if !aiActInterneKontrolleAnhangVI then
    .aiActArt43
  else
    -- Art. 12 Abs. 3 greift, wenn das Produkt unter Art. 32 Abs. 2 a/b, Abs. 3 oder Anhang IV fällt.
    let unterliegtCRADrittpruefung : Bool :=
      match k.kategorie with
      | .standard => false
      | .wichtigKlasseI _ =>
          !(k.istFoss && k.technischeDokuOeffentlich) && !k.harmonisierteNormVollstaendigAngewandt
      | .wichtigKlasseII _ =>
          !(k.istFoss && k.technischeDokuOeffentlich)
      | .kritisch _ => true
    if unterliegtCRADrittpruefung then .craVerfahrenVorrangig else .aiActArt43

/-! ## Beidseitige Grenzen, Beispiele und universelle Sätze -/

/-! ### Stichtagsgrenzen (Art. 71 Abs. 2) und 15-Monats-Zeitfenster -/

/-- Exakt einen Tag vor dem 11. 6. 2026 gilt Kapitel IV noch nicht. -/
theorem kapitelIV_tagDavor :
    giltAmStichtag .strengerWortlautArt71 .kapitelIVNotifizierung 20260610 = false := rfl

/-- Ab dem 11. 6. 2026 gilt Kapitel IV. -/
theorem kapitelIV_abStichtag :
    giltAmStichtag .strengerWortlautArt71 .kapitelIVNotifizierung 20260611 = true := rfl

/-- Exakt einen Tag vor dem 11. 9. 2026 gilt Art. 14 noch nicht. -/
theorem meldepflicht_tagDavor :
    giltAmStichtag .strengerWortlautArt71 .meldepflichtArt14 20260910 = false := rfl

/-- Ab dem 11. 9. 2026 gilt Art. 14 (Beginn des 15-Monats-Zeitfensters). -/
theorem meldepflicht_abStichtag :
    giltAmStichtag .strengerWortlautArt71 .meldepflichtArt14 20260911 = true := rfl

/-- Exakt einen Tag vor dem 11. 12. 2027 gilt Art. 13 noch nicht (Ende des 15-Monats-Fensters). -/
theorem vollanwendung_tagDavor :
    giltAmStichtag .strengerWortlautArt71 .herstellerpflichtenArt13 20271210 = false := rfl

/-- Ab dem 11. 12. 2027 gilt Art. 13 (Beginn der Vollanwendung). -/
theorem vollanwendung_abStichtag :
    giltAmStichtag .strengerWortlautArt71 .herstellerpflichtenArt13 20271211 = true := rfl

/-- Beidseitige Grenzen des 15-Monats-Zeitfensters. -/
theorem fuenfzehnMonatsFenster_grenzen :
    imFuenfzehnMonatsFenster 20260910 = false ∧
    imFuenfzehnMonatsFenster 20260911 = true ∧
    imFuenfzehnMonatsFenster 20271210 = true ∧
    imFuenfzehnMonatsFenster 20271211 = false := by
  decide

/-- Universeller Satz zum 15-Monats-Zeitfenster (Art. 71 Abs. 2):
    An jedem Tag im 15-Monats-Fenster gilt Art. 14 bereits, während Art. 13 (und Art. 24)
    unabhängig von der gewählten Akzessorietätslesart noch nicht gelten. -/
theorem fuenfzehnMonatsFenster_art14_ohne_art13
    (lesart : LesartArt71Akzessorisch) (d : DatumZahl)
    (h : imFuenfzehnMonatsFenster d = true) :
    giltAmStichtag lesart .meldepflichtArt14 d = true ∧
    giltAmStichtag lesart .herstellerpflichtenArt13 d = false ∧
    giltAmStichtag lesart .verwalterArt24 d = false := by
  unfold imFuenfzehnMonatsFenster at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, h2⟩ := h
  unfold giltAmStichtag
  refine ⟨?_, ?_, ?_⟩ <;> simp <;> omega

/-- Universeller Befund-Satz zur Plattform- und Sanktionslücke im 15-Monats-Fenster (Art. 71 Abs. 2):
    An jedem Tag des 15-Monats-Fensters (`20260911 ≤ d < 20271211`) gilt Art. 14 bereits.
    Für die einheitliche Meldeplattform (Art. 16) divergieren die Lesarten (strenger Wortlaut:
    `false`, teleologische Vorziehung: `true`), während Marktüberwachung (Art. 52) und insbesondere
    Bußgelder nach Art. 64 (Art. 49 Abs. 1 GRCh, *nulla poena sine lege*) in *jeder* Lesart erst ab
    dem 11. 12. 2027 gelten (`false`). -/
theorem fuenfzehnMonatsFenster_plattform_und_sanktionsluecke
    (lesart : LesartArt71Akzessorisch) (d : DatumZahl)
    (h : imFuenfzehnMonatsFenster d = true) :
    giltAmStichtag lesart .meldepflichtArt14 d = true ∧
    giltAmStichtag .strengerWortlautArt71 .meldeplattformArt16 d = false ∧
    giltAmStichtag .teleologischPlattformArt16 .meldeplattformArt16 d = true ∧
    giltAmStichtag lesart .marktueberwachungArt52 d = false ∧
    giltAmStichtag lesart .sanktionenArt64 d = false := by
  unfold imFuenfzehnMonatsFenster at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, h2⟩ := h
  unfold giltAmStichtag
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp <;> omega

/-- Universeller Satz zur zeitlichen Reihenfolge von Inverkehrbringen und Prüfdatum (Art. 14, Art. 71):
    Ein erst *nach* dem Prüfdatum in Verkehr gebrachtes Produkt (z. B. Inverkehrbringen 2028 bei
    Prüfung im 15-Monats-Fenster `20260911..20271210`) unterliegt am Prüfdatum niemals der
    Meldepflicht nach Art. 14. -/
theorem noch_nicht_inverkehrgebracht_keine_meldepflicht (s : UebergangsSachverhalt)
    (h : s.pruefdatum < s.inverkehrbringen) :
    unterliegtMeldepflichtZeitlich s = .nein := by
  simp [unterliegtMeldepflichtZeitlich, h]

/-- Konkretes Gegenbeispiel zur zeitlichen Reihenfolge: Ein erst 2028 in Verkehr gebrachtes Produkt
    liefert im 15-Monats-Fenster (`20260911..20271210`) stets `.nein`. -/
theorem produkt_2028_im_fuenfzehnMonatsFenster_keine_meldepflicht :
    unterliegtMeldepflichtZeitlich ⟨20280101, none, 20260911⟩ = .nein ∧
    unterliegtMeldepflichtZeitlich ⟨20280101, none, 20271210⟩ = .nein := by
  decide

/-- Universeller Satz zu Altprodukten im 15-Monats-Fenster (`20260911..20271210`):
    Weil Art. 69 Abs. 2 im 15-Monats-Fenster noch gar nicht gilt, unterliegt jedes bereits vor oder
    am Prüfdatum in Verkehr gebrachte Produkt im Anwendungsbereich uneingeschränkt Art. 14 (`.ja`). -/
theorem fuenfzehnMonatsFenster_altprodukt_meldepflichtig
    (inverkehrbringen pruefdatum : DatumZahl) (wes : Option Bool)
    (hFenster : imFuenfzehnMonatsFenster pruefdatum = true)
    (hImMarkt : inverkehrbringen ≤ pruefdatum) :
    unterliegtMeldepflichtZeitlich ⟨inverkehrbringen, wes, pruefdatum⟩ = .ja := by
  unfold imFuenfzehnMonatsFenster at hFenster
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hFenster
  obtain ⟨h1, _⟩ := hFenster
  unfold unterliegtMeldepflichtZeitlich
  have hNotLt1 : ¬ pruefdatum < stichtagMeldepflicht := Nat.not_lt.mpr h1
  have hNotLt2 : ¬ pruefdatum < inverkehrbringen := Nat.not_lt.mpr hImMarkt
  simp [hNotLt1, hNotLt2]

/-- Universeller Satz zu Art. 69 Abs. 2–3: Ab Vollanwendung (`20271211`) genießt jedes vor dem
    11. 12. 2027 in Verkehr gebrachte Produkt ohne wesentliche Änderung materiellen Bestandsschutz
    nach Art. 69 Abs. 2 (`.nein`), unterliegt aber nach Art. 69 Abs. 3 ohne zeitliche
    Rückwärtsgrenze weiterhin der Meldepflicht nach Art. 14 (`.ja`). -/
theorem art69_3_altprodukt_ohne_zeitliche_rueckwaertsgrenze
    (inverkehrbringen pruefdatum : DatumZahl)
    (hAlt : inverkehrbringen < stichtagVollanwendung)
    (hPruef : stichtagVollanwendung ≤ pruefdatum) :
    unterliegtMateriellenAnforderungen
      ⟨inverkehrbringen, some false, pruefdatum⟩ = .nein ∧
    unterliegtMeldepflichtZeitlich
      ⟨inverkehrbringen, some false, pruefdatum⟩ = .ja := by
  unfold unterliegtMateriellenAnforderungen unterliegtMeldepflichtZeitlich
  have hNotLtV : ¬ pruefdatum < stichtagVollanwendung := Nat.not_lt.mpr hPruef
  have hNotGeI : ¬ stichtagVollanwendung ≤ inverkehrbringen := Nat.not_le.mpr hAlt
  have hImMarkt : inverkehrbringen ≤ pruefdatum :=
    Nat.le_trans (Nat.le_of_lt hAlt) hPruef
  have hNotLtI : ¬ pruefdatum < inverkehrbringen := Nat.not_lt.mpr hImMarkt
  have hNotLtM : ¬ pruefdatum < stichtagMeldepflicht :=
    Nat.not_lt.mpr (Nat.le_trans (by decide) hPruef)
  simp [hNotLtV, hNotLtI, hNotGeI, hNotLtM, vonOption]

/-- Universeller Satz zur KMU-Zweijahresregel nach Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG:
    Ein einmaliges Über- oder Unterschreiten der Schwellenwerte in einem einzigen Geschäftsjahr
    (wenn das Vorjahr noch dem bisherigen Status entsprach) führt niemals zum Statusverlust. -/
theorem art4_2_empfehlung_einmalige_ueberschreitung_kein_statusverlust
    (bisher neu : Unternehmensgroesse) :
    kmuStatusNachZweijahresregel bisher bisher neu = bisher := by
  unfold kmuStatusNachZweijahresregel
  simp

/-- Bei zwei aufeinanderfolgenden Geschäftsjahren mit derselben neuen Schwellenklasse tritt der
    Statuswechsel nach Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG ein. -/
theorem art4_2_empfehlung_zwei_aufeinanderfolgende_jahre_statuswechsel
    (bisher neu : Unternehmensgroesse) :
    kmuStatusNachZweijahresregel bisher neu neu = neu := by
  cases bisher <;> cases neu <;> rfl

/-! ### Anwendungsbereich: SaaS, Sektorausnahmen, FOSS und Verwalter -/

/-- Universeller Satz zu Art. 2 Abs. 2–7: Jede sektorale Bereichsausnahme schließt den
    Anwendungsbereich des CRA unabhängig von Vertriebsmodell und Lesart aus. -/
theorem sektorAusnahme_schliesst_cra_aus (lesart : LesartFossGeschaeftstaetigkeit)
    (s : GeltungsSachverhalt) (h : s.ausnahme ≠ .keine) :
    faelltInAnwendungsbereich lesart s = .nein := by
  unfold faelltInAnwendungsbereich
  simp [h]

/-- Universeller Satz zu ErwG 12: Reine SaaS- oder Cloud-Dienste oder Websites ohne Bindung an ein
    Produkt mit digitalen Elementen fallen nicht in den Anwendungsbereich des CRA. -/
theorem reines_saas_nicht_im_cra (lesart : LesartFossGeschaeftstaetigkeit)
    (s : GeltungsSachverhalt) (h : s.angebot = .reinesSaaSOderWebsite) :
    faelltInAnwendungsbereich lesart s = .nein := by
  unfold faelltInAnwendungsbereich
  split
  · rfl
  · split
    · rfl
    · simp [h, istProduktMitDigitalenElementen, ergebnisUnd]

/-- Beispiel Datenfernverarbeitung: Eine Cloud-Steuerung unter Herstellerverantwortung, die für die
    Funktion eines Smart-Home-Geräts erforderlich ist, fällt in den CRA; eine Drittanbieter-Cloud
    ohne Herstellerverantwortung nicht (Art. 3 Nr. 2, ErwG 12). -/
theorem datenfernverarbeitung_beispiel :
    istProduktMitDigitalenElementen (.datenfernverarbeitung (some true) (some true)) = .ja ∧
    istProduktMitDigitalenElementen (.datenfernverarbeitung (some false) (some true)) = .nein ∧
    istProduktMitDigitalenElementen (.datenfernverarbeitung (some true) (some false)) = .nein := by
  decide

/-- Lesarten-Divergenz bei FOSS ohne unmittelbares Entgelt (ErwG 15/18 vs. strenger Wortlaut):
    Bei bezahltem Support oberhalb der Kostendeckung bejaht `erwg18Monetarisierung` den CRA,
    während `strengerWortlautOhneErwg` ehrlich `.offen` liefert; umgekehrt verneint
    `erwg18Monetarisierung` bei gemeinnütziger Reinvestition, während der bloße Wortlaut `.offen`
    bleibt. -/
theorem foss_lesarten_divergenz :
    let basis (m : FossVertriebsmodell) : GeltungsSachverhalt :=
      ⟨.hardwareOderSoftwareProdukt, some true, true, m, .keine⟩
    faelltInAnwendungsbereich .erwg18Monetarisierung (basis .fossBezahlterSupportUeberKosten) = .ja ∧
    faelltInAnwendungsbereich .strengerWortlautOhneErwg (basis .fossBezahlterSupportUeberKosten) = .offen ∧
    faelltInAnwendungsbereich .erwg18Monetarisierung (basis .fossGemeinnuetzigMitReinvestition) = .nein ∧
    faelltInAnwendungsbereich .strengerWortlautOhneErwg (basis .fossGemeinnuetzigMitReinvestition) = .offen := by
  decide

/-- Universeller Satz zu Art. 3 Nr. 14: Eine natürliche Person kann niemals Verwalter quelloffener
    Software sein — nur eine juristische Person kommt in Betracht. -/
theorem natuerlichePerson_nie_verwalter (v : VerwalterSachverhalt)
    (h : v.istJuristischePerson = false) :
    istVerwalterQuelloffenerSoftware v = .nein := by
  unfold istVerwalterQuelloffenerSoftware
  simp [h]

/-- Universeller Satz zu Art. 3 Nr. 14: Hersteller und Verwalter quelloffener Software schließen
    einander für dasselbe Produkt aus. -/
theorem hersteller_und_verwalter_disjunkt (v : VerwalterSachverhalt)
    (h : v.istHersteller = true) :
    istVerwalterQuelloffenerSoftware v = .nein := by
  unfold istVerwalterQuelloffenerSoftware
  simp [h]

/-- Beispiel positiver und negativer Verwalter-Einordnung inkl. CE-Verbot (ErwG 19). -/
theorem verwalter_beispiel :
    let stiftung : VerwalterSachverhalt :=
      ⟨true, false, true, some true, some true, some true⟩
    istVerwalterQuelloffenerSoftware stiftung = .ja ∧
    verwalterDarfCEAnbringen stiftung = .nein := by
  decide

/-! ### Produktkategorien, FOSS-Selbstbewertungsprivileg und AI-Act-Verzahnung (Art. 7, Art. 8, Art. 12, Art. 32) -/

/-- Universeller Satz zu Art. 32 Abs. 2: Ein proprietäres wichtiges Produkt Klasse I darf Modul A
    genau dann nutzen, wenn harmonisierte Normen/Spezifikationen vollständig angewandt wurden. -/
theorem klasseI_proprietaer_modulA_grenze (kat : AnhangIIIKlasseI) (zert del8 doku : Bool) :
    konformitaetsverfahrenZulaessig
      ⟨.wichtigKlasseI kat, true, zert, del8, false, doku⟩ .modulAIntern = .ja ∧
    konformitaetsverfahrenZulaessig
      ⟨.wichtigKlasseI kat, false, zert, del8, false, doku⟩ .modulAIntern = .nein := by
  constructor <;> rfl

/-- Universeller Satz zu Art. 32 Abs. 2, 3, 4 und 5 (FOSS-Selbstbewertungsprivileg für Anhang III
    vs. Ausschluss bei Anhang IV):
    1. Bei Anhang III Klasse I ohne harmonisierte Normen eröffnet Art. 32 Abs. 5 für kommerzielle
       FOSS mit öffentlicher technischer Dokumentation die Selbstbewertung (Modul A).
    2. Bei Anhang III Klasse II dürfen proprietäre Produkte (sowie FOSS ohne öffentliche technische
       Dokumentation) Modul A niemals nutzen; kommerzielle FOSS mit öffentlicher technischer
       Dokumentation darf dagegen nach Art. 32 Abs. 5 Modul A nutzen.
    3. Für kritische Produkte nach Anhang IV bleibt Modul A hingegen selbst bei FOSS mit
       öffentlicher technischer Dokumentation stets unzulässig (Art. 32 Abs. 4 vs. Abs. 5). -/
theorem art32_5_foss_privileg_nur_anhangIII_nicht_anhangIV
    (katI : AnhangIIIKlasseI) (katII : AnhangIIIKlasseII) (katIV : AnhangIVKategorie)
    (norm zert del8 : Bool) :
    konformitaetsverfahrenZulaessig
      ⟨.wichtigKlasseI katI, false, zert, del8, true, true⟩ .modulAIntern = .ja ∧
    konformitaetsverfahrenZulaessig
      ⟨.wichtigKlasseII katII, norm, zert, del8, false, true⟩ .modulAIntern = .nein ∧
    konformitaetsverfahrenZulaessig
      ⟨.wichtigKlasseII katII, norm, zert, del8, true, true⟩ .modulAIntern = .ja ∧
    konformitaetsverfahrenZulaessig
      ⟨.wichtigKlasseII katII, norm, zert, del8, true, false⟩ .modulAIntern = .nein ∧
    konformitaetsverfahrenZulaessig
      ⟨.kritisch katIV, norm, zert, del8, true, true⟩ .modulAIntern = .nein := by
  cases del8 <;> cases zert <;> simp [konformitaetsverfahrenZulaessig, vonBool]

/-- Universeller Satz zu Art. 8 Abs. 1 UAbs. 2 Satz 3 und Art. 32 Abs. 4:
    Besteht ein delegierter Rechtsakt nach Art. 8 Abs. 1 samt verfügbarem Zertifizierungsschema,
    ist bei Anhang-IV-Produkten ausschließlich die europäische Cybersicherheitszertifizierung
    zulässig; fehlt der delegierte Rechtsakt, greifen hilfsweise Modul B+C und Modul H. -/
theorem art32_4_kritisch_zertifizierung_vs_rueckfall (kat : AnhangIVKategorie)
    (norm foss doku : Bool) :
    konformitaetsverfahrenZulaessig
      ⟨.kritisch kat, norm, true, true, foss, doku⟩ .euZertifizierungMittelOderHoeher = .ja ∧
    konformitaetsverfahrenZulaessig
      ⟨.kritisch kat, norm, true, true, foss, doku⟩ .modulBC = .nein ∧
    konformitaetsverfahrenZulaessig
      ⟨.kritisch kat, norm, true, false, foss, doku⟩ .modulBC = .ja := by
  simp [konformitaetsverfahrenZulaessig, vonBool]

/-- Universeller Satz zur Kopplung von Art. 32 Abs. 5 (FOSS-Selbstbewertung) und Art. 12 Abs. 3
    CRA (Hochrisiko-KI-Systeme mit interner Kontrolle nach Anhang VI KI-VO):
    * Proprietäre Klasse-II-Produkte sowie FOSS-Klasse-II-Produkte *ohne* öffentliche technische
      Dokumentation unterliegen Art. 32 Abs. 3 → Art. 12 Abs. 3 CRA verdrängt die KI-VO-interne
      Kontrolle zugunsten der CRA-Drittprüfung (`.craVerfahrenVorrangig`).
    * Kommerzielle FOSS-Klasse-II-Produkte *mit* öffentlicher technischer Dokumentation fallen
      über Art. 32 Abs. 5 aus Art. 32 Abs. 3 heraus → Art. 12 Abs. 3 greift nicht ein, sodass es
      beim KI-VO-Verfahren nach Art. 43 bleibt (`.aiActArt43`)!
    * Kritische Produkte nach Anhang IV unterliegen dagegen selbst als FOSS mit öffentlicher
      technischer Dokumentation stets der Verdrängung nach Art. 12 Abs. 3 (`.craVerfahrenVorrangig`). -/
theorem art32_5_foss_privileg_und_art12_3_hochrisikoKI
    (katII : AnhangIIIKlasseII) (katIV : AnhangIVKategorie) (norm zert del8 : Bool) :
    konformitaetsRegimeFuerHochrisikoKI
      ⟨.wichtigKlasseII katII, norm, zert, del8, false, true⟩ true = .craVerfahrenVorrangig ∧
    konformitaetsRegimeFuerHochrisikoKI
      ⟨.wichtigKlasseII katII, norm, zert, del8, true, false⟩ true = .craVerfahrenVorrangig ∧
    konformitaetsRegimeFuerHochrisikoKI
      ⟨.wichtigKlasseII katII, norm, zert, del8, true, true⟩ true = .aiActArt43 ∧
    konformitaetsRegimeFuerHochrisikoKI
      ⟨.kritisch katIV, norm, zert, del8, true, true⟩ true = .craVerfahrenVorrangig ∧
    konformitaetsRegimeFuerHochrisikoKI
      ⟨.standard, norm, zert, del8, false, false⟩ true = .aiActArt43 := by
  simp [konformitaetsRegimeFuerHochrisikoKI]

end EuLawLean.CRA
