import EuLawLean.Batterien.GeltungNachhaltigkeitUndKennzeichnung

/-!
# Batterien-Verordnung (VO (EU) 2023/1542): Wirtschaftsakteure, Lieferketten-Sorgfaltspflichten, Altbatterien (EPR) und Digitaler Batteriepass (Art. 38–78, Anhänge VIII–XIII, VO (EU) 2025/1561)

Rechtsakte:
* Verordnung (EU) 2023/1542 in der konsolidierten Fassung vom 13. 8. 2026 (`02023R1542-20260813`);
* Verordnung (EU) 2025/1561 vom 18. Juli 2025 (ABl. L 2025/1561 vom 30. 7. 2025, `32025R1561`),
  mit der der Geltungsbeginn der Sorgfaltspflichten (Art. 48 Abs. 1) um zwei Jahre vom
  `18. August 2025` auf den **`18. August 2027`** und die Leitlinienfrist (Art. 48 Abs. 5) vom
  `18. Februar 2025` auf den **`26. Juli 2026`** verschoben wurden.

Modelliert:
* **Kapitel VI (Art. 38–46 — Pflichten der Wirtschaftsakteure):**
  - Aufbewahrungspflicht der Erzeuger (Art. 38 Abs. 4: 10 Jahre) samt dem sprachübergreifenden
    Fehlverweis auf **Anhang IX** statt **Anhang VIII** für die technischen Unterlagen
    (`LesartArt38Abs4Anhang`);
  - Informationspflicht der Zell- und Modulzulieferer (Art. 39) samt der deutschsprachigen
    Begriffsverwechslung („dem Erzeuger … einem Hersteller“ statt EN `manufacturer` / FR `fabricant`,
    `LesartArt39Empfaenger`);
  - Bevollmächtigter (Art. 40: Schriftform + schriftliche Annahme; nicht delegierbare Pflichten
    nach Art. 40 Abs. 2: Art. 38 Abs. 1, Art. 48–52, technische Unterlagen);
  - Erzeugerfiktion für Einführer und Händler (Art. 44 Buchst. a–c) sowie Zweitnutzungsakteure
    (Art. 38 Abs. 11).
* **Kapitel VII (Art. 47–53 & Anhang X — Sorgfaltspflichten & VO (EU) 2025/1561):**
  - Nettoumsatzschwelle `40 Mio. EUR` (Art. 47 Abs. 1) mit der exakten Grenz-Asymmetrie zwischen
    Einzelunternehmen (`< 40.000.000 EUR` befreit → exakt `40.000.000 EUR` erfasst!) und
    Konzernverbund (`> 40.000.000 EUR` überschritten → Tochtergesellschaft mit `< 40 Mio. EUR` in
    einem Konzern mit exakt `40.000.000 EUR` bleibt befreit!) sowie Zweitnutzungsausnahme
    (Art. 47 Abs. 2);
  - Zeitliche Wirkung der **VO (EU) 2025/1561** (`FassungKapitelVII`: `18. 8. 2025` vs.
    `18. 8. 2027`) und formale Aufdeckung der **181-Tage-Normkollision** (`18. 2. 2027` bis
    `17. 8. 2027`), in der Art. 77 Abs. 1 i. V. m. Anhang XIII Nr. 1 Buchst. d sowie Art. 13 Abs. 6
    Buchst. b bereits den Sorgfaltspflichtenbericht nach Art. 52 Abs. 3 verlangen, obwohl Art. 48
    Abs. 1 und Art. 52 erst ab `18. 8. 2027` gelten;
  - Anerkannte Systeme und die deutschsprachige Rechtsakt-Verwechslung in **Art. 53 Abs. 3**
    (DE: „Durchführungsrechtsakte gemäß Artikel 89“ vs. EN „delegated acts in accordance with
    Article 89“ / FR „actes délégués“ und Art. 89 Abs. 2, 3, 6; `LesartArt53Abs3Rechtsakt`).
* **Kapitel VIII (Art. 55–76 & Anhänge XI–XII — Erweiterte Herstellerverantwortung & Altbatterien):**
  - Herstellerregister-Pflicht und 12-Wochen-Frist (Art. 55 Abs. 2, Abs. 9 Buchst. b) sowie
    Pflicht zur Benennung eines EPR-Bevollmächtigten im grenzüberschreitenden Fernabsatz
    (Art. 56 Abs. 3 i. V. m. Art. 3 Nr. 47 Buchst. d);
  - Sammelziele für Gerätealtbatterien (`45 %` bis `2023`, `63 %` bis `2027`, `73 %` bis `2030`,
    Art. 59 Abs. 3) und LV-Altbatterien (`51 %` bis `2028`, `61 %` bis `2031`, Art. 60 Abs. 3),
    einschließlich der 3-Jahres-Berechnungsformel (`3 * C / (S1 + S2 + S3)`) und der
    deutschsprachigen Abweichung im Nenner von **Anhang XI Nr. 1** (DE nennt „Gerätebatterien“ auch
    für LV-Batterien vs. EN `such batteries` / FR `batteries de ce type`; `LesartAnhangXINenner`);
  - Rücknahmepflichten der Händler (Art. 62 Abs. 1–2) sowie EPR-Prüfpflicht von Online-Plattformen
    (Art. 62 Abs. 6: nur für unter Kapitel III Abschnitt 4 DSA fallende Anbieter!);
  - Verbot von Beseitigung und energetischer Verwertung (Art. 70 Abs. 1), Zielvorgaben für
    Recyclingeffizienz (Anhang XII Teil B: `2025` und `2030`) und stoffliche Verwertung (Anhang XII
    Teil C: `2027` und `2031`) sowie der sprachübergreifende Teil-Fehlverweis in **Art. 71 Abs. 4**
    („Anhang XII Teil A“ statt Teil B und C).
* **Kapitel IX (Art. 77–78 & Anhang XIII — Digitaler Batteriepass ab `18. 2. 2027`):**
  - Pflicht für LV-Batterien, Industriebatterien **`> 2 kWh`** (`> 2000 Wh` vs. Befreiung bei exakt
    `2000 Wh`!) und Elektrofahrzeugbatterien (ausgenommen kerntechnische Sicherheitsanlagen nach
    Art. 1 Abs. 6);
  - Dreistufiges Zugriffsmodell (Anhang XIII Nr. 1–4), Zweitnutzungs-Verknüpfung (Art. 77 Abs. 7),
    Löschung bei Recycling (Art. 77 Abs. 8) und Datennutzungsverbot für Dienstleister (Art. 78 Buchst. d).

Lesarten:
* `LesartArt38Abs4Anhang`, `LesartArt39Empfaenger`, `LesartArt53Abs3Rechtsakt`,
  `LesartAnhangXINenner`, `LesartArt71Abs4Teil` (dokumentieren jeweils den wörtlichen deutschen
  Normtext gegenüber der systematischen bzw. EN- und FR-konformen Auslegung).

Nicht modelliert:
* Notifizierungsverfahren der Konformitätsbewertungsstellen im Einzelnen (Kapitel V Art. 21–37),
  detaillierte grenzüberschreitende Abfallverbringungsnachweise nach VO (EG) Nr. 1013/2006
  (Art. 72, Anhang XIV) sowie nationale Register- und Sicherheitsleistungsdetails (Art. 55 Abs. 5,
  Art. 58 Abs. 7).
-/

namespace EuLawLean.Batterien

open EuLawLean

/-! ## Änderungsrechtsakt und Stichtage der Kapitel VI–IX -/

/-- Verordnung (EU) 2025/1561 zur Verschiebung der Sorgfaltspflichten um zwei Jahre. -/
def vo2025_1561 : Rechtsakt where
  celex := "32025R1561"
  kurz := "VO (EU) 2025/1561"
  titel := "Verordnung (EU) 2025/1561 zur Änderung der Verordnung (EU) 2023/1542 in Bezug auf die Pflichten der Wirtschaftsakteure hinsichtlich der Strategien zur Erfüllung der für Batterien geltenden Sorgfaltspflicht"
  fassung := "Amtsblatt L, 2025/1561 vom 30. 7. 2025 (in Kraft seit 31. 7. 2025)"

/-- Zentrale Stichtage der Kapitel VII–IX (JJJJMMTT). -/
def stichtagSammelzielGeraete45 : DatumZahl := 20231231
def stichtagVO2025_1561Inkrafttreten : DatumZahl := 20250731
def stichtagKapitelVIIIUndOriginalSorgfalt : DatumZahl := 20250818
def stichtagRecyclingEffizienzStufe1 : DatumZahl := 20251231
def stichtagSorgfaltLeitlinienVerschoben : DatumZahl := 20260726
def stichtagBatteriepass : DatumZahl := 20270218
def stichtagSorgfaltVerschoben : DatumZahl := 20270818
def stichtagSammelzielGeraete63UndStoffStufe1 : DatumZahl := 20271231
def stichtagSammelzielLv51 : DatumZahl := 20281231
def stichtagSammelzielGeraete73UndEffStufe2 : DatumZahl := 20301231
def stichtagSammelzielLv61UndStoffStufe2 : DatumZahl := 20311231

/-- Nettoumsatzschwelle für Kapitel VII in Euro (`40.000.000 EUR`, Art. 47 Abs. 1). -/
def schwelleSorgfaltUmsatzEur : Nat := 40000000

/-! ## Wörtliche Zitate (`02023R1542-20260813`, `32025R1561`) -/

def art38_4 : Zitat := zitat "02023R1542-20260813" "Art. 38 Abs. 4"
  "Die Erzeuger halten ab dem Inverkehrbringen oder der Inbetriebnahme der Batterie zehn Jahre lang \
  die in Anhang IX genannten technischen Unterlagen und die EU-Konformitätserklärung für die \
  nationalen Behörden bereit."

def art38_11 : Zitat := zitat "02023R1542-20260813" "Art. 38 Abs. 11"
  "Wirtschaftsakteure, die Batterien zur Wiederverwendung oder Umnutzung vorbereiten oder umnutzen \
  oder wiederaufarbeiten und Batterien, die diese Vorgänge durchlaufen haben, in Verkehr bringen \
  oder in Betrieb nehmen, gelten für die Zwecke dieser Verordnung als Erzeuger."

def art39 : Zitat := zitat "02023R1542-20260813" "Art. 39"
  "Wenn Zulieferer von Batteriezellen und Batteriemodulen dem Erzeuger Batteriezellen und \
  Batteriemodule liefern, stellen sie einem Hersteller die zur Einhaltung der Anforderungen dieser \
  Verordnung erforderlichen Informationen und Unterlagen zur Verfügung. Diese Informationen und \
  Unterlagen werden kostenlos bereitgestellt."

def art40_1_2 : Zitat := zitat "02023R1542-20260813" "Art. 40 Abs. 1–2"
  "Das Mandat des Bevollmächtigten ist nur gültig, wenn es von diesem schriftlich angenommen wird. \
  (2) Die in Artikel 38 Absatz 1 und in den Artikeln 48 bis 52 festgelegten Pflichten und die \
  Pflicht zur Erstellung der technischen Unterlagen sind nicht Teil des Mandats des Bevollmächtigten."

def art44 : Zitat := zitat "02023R1542-20260813" "Art. 44"
  "Ein Einführer oder Händler gilt für die Zwecke dieser Verordnung als Erzeuger und unterliegt den \
  Pflichten eines Erzeugers gemäß Artikel 38, wenn eine der folgenden Bedingungen auf ihn zutrifft: \
  a) Er bringt eine Batterie unter seinem eigenen Namen oder seiner eigenen Handelsmarke in Verkehr \
  oder nimmt sie in Betrieb, b) er verändert eine bereits in Verkehr gebrachte oder in Betrieb \
  genommene Batterie so, dass die Konformität mit den einschlägigen Anforderungen dieser Verordnung \
  beeinträchtigt werden könnte, oder c) er verändert den Verwendungszweck einer bereits in Verkehr \
  gebrachten oder in Betrieb genommenen Batterie."

def art47 : Zitat := zitat "02023R1542-20260813" "Art. 47"
  "Dieses Kapitel gilt nicht für Wirtschaftsakteure, die im vorletzten Geschäftsjahr einen \
  Nettoumsatz von weniger als 40 Mio. EUR erzielt haben und keiner aus Muttergesellschaft und \
  untergeordneten Gesellschaften oder Stellen bestehenden Gruppe angehören, die den Grenzwert von \
  40 Mio. EUR auf konsolidierter Basis überschreitet."

def art47_abs2 : Zitat := zitat "02023R1542-20260813" "Art. 47"
  "Dieses Kapitel gilt nicht für Wirtschaftsakteure, die zur Wiederverwendung oder zur Umnutzung \
  vorbereitete oder umgenutzte oder wiederaufgearbeitete Batterien in Verkehr bringen oder in \
  Betrieb nehmen, wenn die Batterien bereits vor diesen Vorgängen in Verkehr oder in Betrieb waren."

def art48_1 : Zitat := zitat "02023R1542-20260813" "Art. 48 Abs. 1"
  "Ab dem 18. August 2027 kommen Wirtschaftsakteure, die Batterien in Verkehr bringen oder in \
  Betrieb nehmen, den in den Absätzen 2 und 3 des vorliegenden Artikels und in den Artikeln 49, 50 \
  und 52 festgelegten Verpflichtungen zur Erfüllung der Sorgfaltspflichten nach"

def vo2025_1561_art1 : Zitat := zitat "32025R1561" "Art. 1"
  "Artikel 48 der Verordnung (EU) 2023/1542 wird wie folgt geändert: a) in Absatz 1 wird das Datum \
  „18. August 2025“ ersetzt durch das Datum „18. August 2027“; b) in Absatz 5 wird das Datum \
  „18. Februar 2025“ ersetzt durch das Datum „26. Juli 2026“."

def art51_2 : Zitat := zitat "02023R1542-20260813" "Art. 51 Abs. 2"
  "Wenn die Strategien zur Erfüllung der für Batterien geltenden Sorgfaltspflichten gemäß Artikel \
  48 den in den Artikeln 49, 50 und 52 genannten Pflichten entsprechen, erteilt die notifizierte \
  Stelle eine Genehmigung."

def art53_3 : Zitat := zitat "02023R1542-20260813" "Art. 53 Abs. 3"
  "Die Kommission erlässt Durchführungsrechtsakte gemäß Artikel 89, in denen die Kriterien und die \
  Methode festgelegt werden, nach denen die Kommission gemäß Absatz 2 des vorliegenden Artikels \
  bestimmt, ob Systeme zur Erfüllung von Sorgfaltspflichten den Wirtschaftsakteuren ermöglichen, \
  die Anforderungen gemäß den Artikeln 48, 49, 50 und 52 dieser Verordnung zu erfüllen."

def art55_2_uabs3 : Zitat := zitat "02023R1542-20260813" "Art. 55 Abs. 2"
  "Hersteller stellen Batterien, einschließlich in Geräte, leichte Verkehrsmittel oder sonstige \
  Fahrzeuge eingebauter Batterien, nur dann auf dem Markt eines Mitgliedstaats bereit, wenn sie bzw. \
  — im Fall der Übertragung der Bevollmächtigung — ihre Bevollmächtigten für die erweiterte \
  Herstellerverantwortung in dem Mitgliedstaat registriert sind."

def art56_3 : Zitat := zitat "02023R1542-20260813" "Art. 56 Abs. 3"
  "Hersteller gemäß Artikel 3 Nummer 47 Buchstabe d benennen in jedem Mitgliedstaat, in dem sie \
  Batterien verkaufen, einen Bevollmächtigten für die erweiterte Herstellerverantwortung. Die \
  Benennung erfolgt durch schriftliches Mandat."

def art59_3 : Zitat := zitat "02023R1542-20260813" "Art. 59 Abs. 3"
  "mindestens die folgenden Zielvorgaben für die Sammlung von Gerätealtbatterien: a) 45 % bis 31. \
  Dezember 2023; b) 63 % bis 31. Dezember 2027; c) 73 % bis 31. Dezember 2030."

def art60_3 : Zitat := zitat "02023R1542-20260813" "Art. 60 Abs. 3"
  "mindestens die folgenden Zielvorgaben für die Sammlung von LV-Altbatterien: a) 51 % bis 31. \
  Dezember 2028; b) 61 % bis 31. Dezember 2031."

def art62_1 : Zitat := zitat "02023R1542-20260813" "Art. 62 Abs. 1"
  "Die Händler nehmen Altbatterien, unabhängig von deren chemischer Zusammensetzung, Marke oder \
  Herkunft, vom Endnutzer unentgeltlich und ohne den Endnutzer zu verpflichten, eine neue Batterie \
  zu kaufen oder die Batterie bei ihnen gekauft zu haben, zurück."

def art62_6 : Zitat := zitat "02023R1542-20260813" "Art. 62 Abs. 6"
  "Zur Einhaltung von Artikel 30 Absatz 1 Buchstaben d und e der Verordnung (EU) 2022/2065, holen \
  unter Kapitel III Abschnitt 4 der genannten Verordnung (fallende Anbieter von Online-Plattformen, \
  die Verbrauchern ermöglichen, mit Herstellern Fernabsatzverträge zu schließen, von den \
  Herstellern, die in der Union ansässigen Verbrauchern Batterien, einschließlich in Geräte, \
  leichte Verkehrsmittel oder sonstige Fahrzeuge eingebauter Batterien, anbieten, die folgenden \
  Informationen ein:"

def art70_1 : Zitat := zitat "02023R1542-20260813" "Art. 70 Abs. 1"
  "Gesammelte Altbatterien dürfen nicht beseitigt oder energetisch verwertet werden."

def art71_4 : Zitat := zitat "02023R1542-20260813" "Art. 71 Abs. 4"
  "Die Kommission erlässt bis zum 18. Februar 2025 einen delegierten Rechtsakt gemäß Artikel 89, um \
  diese Verordnung durch die Festlegung einer Methode für die Berechnung und Überprüfung der Quoten \
  für die Recyclingeffizienz und die stoffliche Verwertung gemäß Anhang XII Teil A und eines Formats \
  für die Dokumentation zu ergänzen."

def art77_1 : Zitat := zitat "02023R1542-20260813" "Art. 77 Abs. 1"
  "Ab dem 18. Februar 2027 muss jede in Verkehr gebrachte oder in Betrieb genommene LV-Batterie, \
  Industriebatterie mit einer Kapazität von mehr als 2 kWh und Elektrofahrzeugbatterieüber eine \
  elektronische Akte („Batteriepass“) verfügen."

def art77_7_8 : Zitat := zitat "02023R1542-20260813" "Art. 77 Abs. 7–8"
  "Diese Batterien müssen über einen neuen Batteriepass verfügen, der mit dem Batteriepass bzw. den \
  Batteriepässen der ursprünglichen Batterie bzw. Batterien verknüpft ist."

def art78_d : Zitat := zitat "02023R1542-20260813" "Art. 78 Buchst. d"
  "so sind diese Akteure nicht befugt, solche Daten — ganz oder teilweise — zu verkaufen, \
  wiederzuverwenden oder zu verarbeiten, soweit dies nicht für die Bereitstellung der einschlägigen \
  Speicher- und Verarbeitungsdienste erforderlich ist:"

def anhangXI_1 : Zitat := zitat "02023R1542-20260813" "Anhang XI"
  "im Verhältnis zu dem Gewicht der Gerätebatterien ausmacht, die die Hersteller im Durchschnitt \
  der vorausgegangenen drei Kalenderjahre in dem jeweiligen Mitgliedstaat entweder Endnutzern direkt \
  auf dem Markt bereitstellen oder Dritten liefern"

def anhangXII_teilB : Zitat := zitat "02023R1542-20260813" "Anhang XII"
  "Spätestens bis zum 31. Dezember 2025 sind beim Recycling mindestens die folgenden Zielvorgaben \
  für die Recyclingeffizienz zu erreichen: a) Recycling von 75 % des durchschnittlichen Gewichts von \
  Blei-Säure-Batterien, b) Recycling von 65 % des durchschnittlichen Gewichts von Lithium-Batterien, \
  c) Recycling von 80 % des durchschnittlichen Gewichts von Nickel-Cadmium-Batterien, d) Recycling \
  von 50 % des durchschnittlichen Gewichts sonstiger Altbatterien."

def anhangXIII_1_d : Zitat := zitat "02023R1542-20260813" "Anhang XIII"
  "Informationen zur verantwortungsvollen Beschaffung gemäß dem Bericht über die Strategie zur \
  Erfüllung der für Batterien geltenden Sorgfaltspflichten gemäß Artikel 52 Absatz 3"

/-! ## 1. Wirtschaftsakteure und Redaktions- bzw. Sprachdivergenzen in Kapitel VI (Art. 38–46) -/

/-- Lesart zum Anhang-Verweis in Art. 38 Abs. 4 (alle Amtssprachen DE/EN/FR verweisen wörtlich auf
    Anhang IX [EU-Konformitätserklärung] statt Anhang VIII [technische Unterlagen]). -/
inductive LesartArt38Abs4Anhang where
  | wortlautAnhangIX
  | systematischAnhangVIII
deriving DecidableEq, Repr

/-- Welchen Anhang benennt Art. 38 Abs. 4 für die 10 Jahre aufzubewahrenden technischen Unterlagen? -/
def anhangTechnischeUnterlagenArt38Abs4 : LesartArt38Abs4Anhang → Nat
  | .wortlautAnhangIX => 9
  | .systematischAnhangVIII => 8

/-- Lesart zum Empfänger der kostenlosen Zell- und Modulinformationen nach Art. 39
    (DE wechselt im Satz von „dem Erzeuger“ zu „einem Hersteller“; EN „manufacturer“ und
    FR „fabricant“ bezeichnen einheitlich den Erzeuger nach Art. 3 Nr. 33). -/
inductive LesartArt39Empfaenger where
  | wortlautDeHerstellerArt3Nr47
  | enFrSystematischErzeugerArt3Nr33
deriving DecidableEq, Repr

/-- Ist ein bloßer EPR-„Hersteller“ (Art. 3 Nr. 47, z. B. reiner Importeur oder Händler), der
    *nicht* zugleich „Erzeuger“ (Art. 3 Nr. 33) ist, unmittelbarer Anspruchsberechtigter nach Art. 39? -/
def zellZuliefererInfoAnspruchArt39
    (lesart : LesartArt39Empfaenger)
    (istErzeugerArt3Nr33 : Bool)
    (istHerstellerArt3Nr47 : Bool) : Bool :=
  match lesart with
  | .wortlautDeHerstellerArt3Nr47 => istHerstellerArt3Nr47
  | .enFrSystematischErzeugerArt3Nr33 => istErzeugerArt3Nr33

/-- Aufgaben, die nach Art. 40 Abs. 2 einem Bevollmächtigten übertragen bzw. nicht übertragen
    werden dürfen. -/
inductive AufgabeBevollmaechtigterArt40 where
  /-- Art. 40 Abs. 3 Buchst. a–c: Aufbewahrung 10 J., Auskunft an Behörden, Kooperation. -/
  | aufbewahrungAuskunftKooperation
  /-- Art. 38 Abs. 1: Gestaltung und Erzeugung der Batterie (nicht delegierbar). -/
  | gestaltungUndErzeugungArt38Abs1
  /-- Art. 38 Abs. 2: Erstellung der technischen Unterlagen (nicht delegierbar). -/
  | erstellungTechnischerUnterlagen
  /-- Art. 48–52: Lieferketten-Sorgfaltspflichten (nicht delegierbar). -/
  | sorgfaltspflichtenArt48Bis52
deriving DecidableEq, Repr

/-- Art. 40 Abs. 1–2: Ist die Bevollmächtigung wirksam und umfasst sie zulässigerweise die
    genannte Aufgabe? -/
def bevollmaechtigungWirksamArt40
    (schriftlichesMandat : Bool)
    (schriftlichAngenommen : Bool)
    (aufgabe : AufgabeBevollmaechtigterArt40) : Bool :=
  schriftlichesMandat && schriftlichAngenommen &&
    match aufgabe with
    | .aufbewahrungAuskunftKooperation => true
    | .gestaltungUndErzeugungArt38Abs1
    | .erstellungTechnischerUnterlagen
    | .sorgfaltspflichtenArt48Bis52 => false

/-- Art. 44 und Art. 38 Abs. 11: Gilt ein Einführer, Händler oder Zweitnutzungsakteur als
    Erzeuger im Sinne von Art. 38? -/
def giltAlsErzeugerArt44Oder38Abs11
    (eigeneMarkeOderName : Bool)
    (konformitaetsrelevanteVeraenderung : Bool)
    (verwendungszweckGeaendert : Bool)
    (zweitnutzungInVerkehr : Bool) : Bool :=
  eigeneMarkeOderName || konformitaetsrelevanteVeraenderung ||
    verwendungszweckGeaendert || zweitnutzungInVerkehr

/-! ## 2. Lieferketten-Sorgfaltspflichten (Art. 47–53, Anhang X & VO (EU) 2025/1561) -/

/-- Zeitliche Rechtslage zu Art. 48 Abs. 1 (Erstfassung `2023` vs. Verschiebung durch
    VO (EU) 2025/1561). -/
inductive FassungKapitelVII where
  /-- Ursprünglicher Geltungsbeginn in `32023R1542`: `18. August 2025` (`20250818`). -/
  | erstfassung2023
  /-- Geltende Fassung nach Art. 1 Buchst. a VO (EU) 2025/1561 (`32025R1561`): `18. August 2027`
      (`20270818`). -/
  | geaendertDurchVO2025_1561
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Anwendungsbereichs von Kapitel VII (Art. 47–48). -/
structure SorgfaltSachverhaltArt47 where
  datum : DatumZahl
  fassung : FassungKapitelVII := .geaendertDurchVO2025_1561
  /-- Bringt der Wirtschaftsakteur Batterien in Verkehr oder nimmt sie in Betrieb (Art. 48 Abs. 1)? -/
  bringtInVerkehrOderNimmtInBetrieb : Bool
  /-- Nettoumsatz des Wirtschaftsakteurs im vorletzten Geschäftsjahr in EUR (Art. 47 Abs. 1:
      `< 40.000.000` ist Einzel-Befreiungsgrenze). -/
  nettoumsatzVorletztesJahrEur : Nat
  /-- Gehört der Wirtschaftsakteur einer Gruppe aus Mutter- und Tochterunternehmen an? -/
  teilEinerUnternehmensgruppe : Bool
  /-- Konsolidierter Nettoumsatz der Gruppe im vorletzten Geschäftsjahr in EUR (Art. 47 Abs. 1:
      `> 40.000.000` = „überschreitet den Grenzwert von 40 Mio. EUR“). -/
  konsolidierterGruppenUmsatzEur : Nat := 0
  /-- Zweitnutzungsstatus (Art. 47 Abs. 2). -/
  zweitnutzung : ZweitnutzungStatus := .neu
  /-- Waren die Batterien vor dem Zweitnutzungsvorgang bereits in Verkehr oder in Betrieb? -/
  vorherBereitsInVerkehrOderBetrieb : Bool := false
deriving DecidableEq, Repr

/-- Persönlicher und sachlicher Geltungsbereich von Kapitel VII nach Art. 47 (ohne Stichtag):
    * **Einzelunternehmen:** befreit bei `< 40.000.000 EUR` → ab exakt `40.000.000 EUR` erfasst!
    * **Gruppenmitglied mit Einzelumsatz `< 40.000.000 EUR`:** nur erfasst, wenn die Gruppe den
      Grenzwert von `40.000.000 EUR` **überschreitet** (`> 40.000.000`, nicht `≥`)!
    * **Zweitnutzung** (Art. 47 Abs. 2): befreit, wenn Batterie vorher bereits in Verkehr oder
      in Betrieb war. -/
def unterliegtKapitelVIISachlichArt47 (s : SorgfaltSachverhaltArt47) : Bool :=
  if !s.bringtInVerkehrOderNimmtInBetrieb then
    false
  else if istZweitnutzung s.zweitnutzung && s.vorherBereitsInVerkehrOderBetrieb then
    false
  else
    let einzelBefreit := s.nettoumsatzVorletztesJahrEur < schwelleSorgfaltUmsatzEur
    let gruppeUeberschreitet :=
      s.teilEinerUnternehmensgruppe && s.konsolidierterGruppenUmsatzEur > schwelleSorgfaltUmsatzEur
    !(einzelBefreit && !gruppeUeberschreitet)

/-- Gelten die Sorgfaltspflichten nach Art. 48 Abs. 1 (und damit auch die jährliche Berichtspflicht
    nach Art. 52 Abs. 3) für diesen Wirtschaftsakteur am `datum`? -/
def sorgfaltspflichtAktivArt48 (s : SorgfaltSachverhaltArt47) : Bool :=
  let stichtag :=
    match s.fassung with
    | .erstfassung2023 => stichtagKapitelVIIIUndOriginalSorgfalt
    | .geaendertDurchVO2025_1561 => stichtagSorgfaltVerschoben
  s.datum ≥ stichtag && unterliegtKapitelVIISachlichArt47 s

/-- Lesart zur Rechtsaktform in Art. 53 Abs. 3 (Anerkennungskriterien für Sorgfaltssysteme):
    * `wortlautDeDurchfuehrungsrechtsakt`: DE nennt wörtlich „Durchführungsrechtsakte gemäß Artikel 89“
      (obwohl Art. 89 delegierte Rechtsakte regelt!);
    * `enFrUndArt89DelegierterRechtsakt`: EN („delegated acts in accordance with Article 89“),
      FR („actes délégués“) und Art. 89 Abs. 2, 3 und 6 (alle Sprachen) weisen einheitlich
      **delegierte Rechtsakte** aus. -/
inductive LesartArt53Abs3Rechtsakt where
  | wortlautDeDurchfuehrungsrechtsakt
  | enFrUndArt89DelegierterRechtsakt
deriving DecidableEq, Repr

/-- EU-Handlungsform nach Art. 290 bzw. 291 AEUV. -/
inductive SekundaerrechtsForm where
  | delegierterRechtsaktArt89
  | durchfuehrungsrechtsaktArt90
deriving DecidableEq, Repr

/-- Rechtsaktform nach Art. 53 Abs. 3 in Abhängigkeit von der Lesart. -/
def rechtsaktFormArt53Abs3 : LesartArt53Abs3Rechtsakt → SekundaerrechtsForm
  | .wortlautDeDurchfuehrungsrechtsakt => .durchfuehrungsrechtsaktArt90
  | .enFrUndArt89DelegierterRechtsakt => .delegierterRechtsaktArt89

/-! ## 3. Altbatterien, EPR, Sammelziele und Recycling (Kapitel VIII, Art. 55–76, Anhänge XI–XII) -/

/-- Art. 55 Abs. 2 und Art. 56 Abs. 3: Darf ein Hersteller (Art. 3 Nr. 47) Batterien auf dem Markt
    eines Mitgliedstaats bereitstellen?
    * Vor dem `18. 8. 2025` gilt Kapitel VIII noch nicht (Art. 96 Abs. 2 Buchst. c);
    * Ab `18. 8. 2025` ist die Registrierung im nationalen Herstellerregister zwingend;
    * Beim grenzüberschreitenden Fernabsatz (Art. 3 Nr. 47 Buchst. d) ist zusätzlich ein schriftlich
      mandatierter EPR-Bevollmächtigter im Zielmitgliedstaat erforderlich (Art. 56 Abs. 3). -/
def eprBereitstellungZulaessigArt55_56
    (datum : DatumZahl)
    (imZielMitgliedstaatRegistriert : Bool)
    (grenzueberschreitenderFernabsatz : Bool)
    (eprBevollmaechtigterMitSchriftlichemMandat : Bool) : Bool :=
  if datum < stichtagKapitelVIIIUndOriginalSorgfalt then
    true
  else
    imZielMitgliedstaatRegistriert &&
      (!grenzueberschreitenderFernabsatz || eprBevollmaechtigterMitSchriftlichemMandat)

/-- Zielvorgaben für die Sammelquote in Prozent nach Art. 59 Abs. 3 (Gerätebatterien: `45/63/73 %`)
    und Art. 60 Abs. 3 (LV-Batterien: `51/61 %`) am jeweiligen Kalenderjahr `jahr`. -/
def sammelzielProzentArt59_60 (kat : BatterieKategorie) (jahr : Nat) : Option Nat :=
  match kat with
  | .geraeteBatterie =>
      if jahr ≥ 2030 then some 73
      else if jahr ≥ 2027 then some 63
      else if jahr ≥ 2023 then some 45
      else none
  | .lvBatterie =>
      if jahr ≥ 2031 then some 61
      else if jahr ≥ 2028 then some 51
      else none
  | _ => none

/-- Lesart zum Nenner der Sammelquotenformel in Anhang XI Nr. 1:
    * `wortlautDeGeraetebatterien`: DE nennt im Nenner ausdrücklich „Gewicht der Gerätebatterien“,
      obwohl die Formel für Art. 59 (Geräte-) und Art. 60 (LV-Batterien) gilt!
    * `enFrSystematischJeweiligeKategorie`: EN („average weight of such batteries“) und FR
      („poids moyen des batteries de ce type“) beziehen den Nenner auf die jeweilige Kategorie. -/
inductive LesartAnhangXINenner where
  | wortlautDeGeraetebatterien
  | enFrSystematischJeweiligeKategorie
deriving DecidableEq, Repr

/-- Ganzzahlige Prüfung (ohne Rundungsfehler durch Kreuzmultiplikation!), ob das Sammelgewicht
    `gesammeltKg` im Berichtsjahr die Zielquote `zielProzent` gemäß Anhang XI (`3 * C / (S1+S2+S3)
    ≥ zielProzent / 100`, äquivalent `300 * C ≥ zielProzent * (S1 + S2 + S3)`) erreicht.
    Bei `lvBatterie` weicht der Nenner zwischen DE-Wortlaut (`verkaufGeraete3JahreSummeKg`) und
    EN/FR (`verkaufLv3JahreSummeKg`) ab! -/
def sammelzielErfuelltAnhangXI
    (lesart : LesartAnhangXINenner)
    (kat : BatterieKategorie)
    (jahr : Nat)
    (gesammeltKg : Nat)
    (verkaufGeraete3JahreSummeKg : Nat)
    (verkaufLv3JahreSummeKg : Nat) : Option Bool :=
  match sammelzielProzentArt59_60 kat jahr with
  | none => none
  | some ziel =>
      let nenner :=
        match kat, lesart with
        | .geraeteBatterie, _ => verkaufGeraete3JahreSummeKg
        | .lvBatterie, .wortlautDeGeraetebatterien => verkaufGeraete3JahreSummeKg
        | .lvBatterie, .enFrSystematischJeweiligeKategorie => verkaufLv3JahreSummeKg
        | _, _ => 0
      if nenner == 0 then none
      else some (300 * gesammeltKg ≥ ziel * nenner)

/-- Art. 62 Abs. 1–2: Besteht eine unentgeltliche Rücknahmepflicht des Händlers?
    * Keine Neukaufpflicht, keine Markenbindung;
    * Ausgeschlossen für Abfallprodukte, die Batterien enthalten (Art. 62 Abs. 2 Buchst. a);
    * Beschränkt auf Kategorien, die der Händler anbietet oder angeboten hat (Art. 62 Abs. 2 Buchst. b). -/
def haendlerRuecknahmePflichtArt62
    (datum : DatumZahl)
    (istAbfallproduktMitBatterie : Bool)
    (kategorieImSortimentOderGewesen : Bool)
    (geraeteMengeHaushaltsueblich : Option Bool)
    (kat : BatterieKategorie) : Ergebnis :=
  if datum < stichtagKapitelVIIIUndOriginalSorgfalt then
    .nein
  else if istAbfallproduktMitBatterie || !kategorieImSortimentOderGewesen then
    .nein
  else if kat == .geraeteBatterie then
    vonOption geraeteMengeHaushaltsueblich
  else
    .ja

/-- Batterietyp für die Recyclingeffizienz-Ziele (Anhang XII Teil B). -/
inductive RecyclingChemieAnhangXIIB where
  | bleiSaeure
  | lithium
  | nickelCadmium
  | sonstige
deriving DecidableEq, Repr

/-- Zielvorgaben für die Recyclingeffizienz in Prozent (Anhang XII Teil B Nr. 1–2):
    * Bis `31. 12. 2025`: Blei-Säure `75 %`, Lithium `65 %`, NiCd `80 %`, sonstige `50 %`;
    * Bis `31. 12. 2030`: Blei-Säure `80 %`, Lithium `70 %` (NiCd `80 %`, sonstige `50 %`). -/
def recyclingEffizienzZielProzentAnhangXIIB (chemie : RecyclingChemieAnhangXIIB) (jahr : Nat) :
    Nat :=
  if jahr ≥ 2030 then
    match chemie with
    | .bleiSaeure => 80
    | .lithium => 70
    | .nickelCadmium => 80
    | .sonstige => 50
  else
    match chemie with
    | .bleiSaeure => 75
    | .lithium => 65
    | .nickelCadmium => 80
    | .sonstige => 50

/-- Rückgewinnungsstoffe in Anhang XII Teil C. -/
inductive RueckgewinnungsStoffAnhangXIIC where
  | kobalt | kupfer | blei | lithium | nickel
deriving DecidableEq, Repr

/-- Zielvorgaben für die stoffliche Verwertung in Prozent (Anhang XII Teil C Nr. 1–2):
    * Bis `31. 12. 2027`: `90 %` (Co, Cu, Pb, Ni), `50 %` (Li);
    * Bis `31. 12. 2031`: `95 %` (Co, Cu, Pb, Ni), `80 %` (Li). -/
def stofflicheVerwertungZielProzentAnhangXIIC (stoff : RueckgewinnungsStoffAnhangXIIC) (jahr : Nat) :
    Nat :=
  if jahr ≥ 2031 then
    match stoff with
    | .lithium => 80
    | _ => 95
  else
    match stoff with
    | .lithium => 50
    | _ => 90

/-- Lesart zum Anhang-XII-Teil-Verweis in Art. 71 Abs. 4 (alle Sprachen nennen „Anhang XII Teil A“
    [Lagerung und Behandlung], obwohl die Quoten für Recyclingeffizienz und stoffliche Verwertung
    in **Teil B und Teil C** stehen). -/
inductive LesartArt71Abs4Teil where
  | wortlautTeilA
  | systematischTeilBUndC
deriving DecidableEq, Repr

/-! ## 4. Digitaler Batteriepass (Kapitel IX, Art. 77–78 & Anhang XIII) -/

/-- Zugangsstufe nach Art. 77 Abs. 2 und Anhang XIII Nr. 1–4. -/
inductive BatteriepassZugangsStufe where
  /-- Anhang XIII Nr. 1: öffentlich (u. a. CO₂-Fußabdruck, Rezyklatgehalt, **Art.-52-Abs.-3-Bericht**). -/
  | oeffentlichNr1
  /-- Anhang XIII Nr. 2 & 4: Personen mit berechtigtem Interesse (Reparatur, Second-Life, Recycling,
      Energieaggregatoren; Konkretisierung durch DVO nach Art. 77 Abs. 9). -/
  | berechtigtesInteresseNr2Und4
  /-- Anhang XIII Nr. 2 & 3: nur notifizierte Stellen, Marktüberwachungsbehörden und Kommission. -/
  | behoerdenUndNotifizierteStellenNr2Und3
deriving DecidableEq, Repr

/-- Art. 77 Abs. 1 i. V. m. Art. 1 Abs. 6: Besteht eine Pflicht zum Digitalen Batteriepass?
    * Ab **`18. Februar 2027`** (`20270218`);
    * Erfasst: LV-Batterien, Industriebatterien **`> 2 kWh`** (`kapazitaetWh > 2000`) und
      Elektrofahrzeugbatterien;
    * Befreit: Gerätebatterien, Starterbatterien, Industriebatterien **`≤ 2 kWh`** (`kapazitaetWh ≤ 2000`)
      sowie kerntechnische Sicherheitsanlagen (Art. 1 Abs. 6)! -/
def batteriepassPflichtArt77Abs1
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (kapazitaetWh : Nat)
    (speziellFuerKerntechnischeSicherheit : Bool := false) : Bool :=
  if datum < stichtagBatteriepass || speziellFuerKerntechnischeSicherheit then
    false
  else
    match kat with
    | .lvBatterie | .elektrofahrzeugBatterie => true
    | .industrieBatterie => kapazitaetWh > 2000
    | .geraeteBatterie | .starterBatterie => false

/-- Art. 77 Abs. 1 i. V. m. Anhang XIII Nr. 1 Buchst. d und Art. 13 Abs. 6 Buchst. b:
    Verlangt die Verordnung am `datum` die Aufnahme bzw. Verlinkung des Sorgfaltspflichtenberichts
    nach Art. 52 Abs. 3 im Batteriepass oder über den QR-Code? -/
def verlangtArt52Abs3BerichtImPassOderQR (datum : DatumZahl) : Bool :=
  datum ≥ stichtagBatteriepass

/-- Art. 78 Buchst. d: Darf ein mit Speicherung oder Verarbeitung des Batteriepasses beauftragter
    Dienstleister die Daten verkaufen, wiederverwenden oder außerhalb der Erbringung des
    Speicher- und Verarbeitungsdienstes nutzen? -/
def dienstleisterDatennutzungZulaessigArt78d
    (fuerSpeicherOderVerarbeitungsdienstErforderlich : Option Bool) : Ergebnis :=
  vonOption fuerSpeicherOderVerarbeitungsdienstErforderlich

/-! ## 5. Theoreme, Schwellengrenzen und Gegenbeispiele -/

/-- **40-Mio.-EUR-Einzel-vs.-Konzern-Asymmetrie (Art. 47 Abs. 1, DE/EN/FR wortgleich):**
    Bei **exakt `40.000.000 EUR`** Umsatz ist ein eigenständiges Unternehmen **verpflichtet**
    (da `40.000.000` nicht `< 40.000.000`), während eine Tochtergesellschaft mit `10.000.000 EUR`
    Einzelumsatz in einem Konzern mit **exakt `40.000.000 EUR`** Konzernumsatz **befreit** bleibt
    (da der Konzern den Grenzwert nicht *überschreitet*, `¬(40.000.000 > 40.000.000)`). Erst ab
    `40.000.001 EUR` Konzernumsatz greift Kapitel VII auch für die Tochtergesellschaft! -/
theorem art47_40mio_einzel_vs_konzern_asymmetrie :
    let einzel40M : SorgfaltSachverhaltArt47 :=
      { datum := 20270818, bringtInVerkehrOderNimmtInBetrieb := true,
        nettoumsatzVorletztesJahrEur := 40000000, teilEinerUnternehmensgruppe := false }
    let tochterInKonzern40M : SorgfaltSachverhaltArt47 :=
      { datum := 20270818, bringtInVerkehrOderNimmtInBetrieb := true,
        nettoumsatzVorletztesJahrEur := 10000000, teilEinerUnternehmensgruppe := true,
        konsolidierterGruppenUmsatzEur := 40000000 }
    let tochterInKonzern40MPlus1 : SorgfaltSachverhaltArt47 :=
      { tochterInKonzern40M with konsolidierterGruppenUmsatzEur := 40000001 }
    unterliegtKapitelVIISachlichArt47 einzel40M = true ∧
    unterliegtKapitelVIISachlichArt47 tochterInKonzern40M = false ∧
    unterliegtKapitelVIISachlichArt47 tochterInKonzern40MPlus1 = true := by
  decide

/-- **Zeitliche Normkollision durch VO (EU) 2025/1561 (`18. 2. 2027` bis `17. 8. 2027`):**
    Für jedes Datum `d` im 181-Tage-Fenster `20270218 ≤ d < 20270818` und für *jeden* noch so
    umsatzstarken Wirtschaftsakteur (selbst `10 Mrd. EUR` Umsatz!) verlangen Art. 77 Abs. 1 i. V. m.
    Anhang XIII Nr. 1 Buchst. d und Art. 13 Abs. 6 Buchst. b bereits den Bericht nach Art. 52 Abs. 3
    im Digitalen Batteriepass bzw. über den QR-Code, während Art. 48 Abs. 1 i. d. F. VO (EU)
    2025/1561 die Pflichten der Art. 48–52 noch gar nicht in Kraft gesetzt hat! -/
theorem kollision_batteriepass_vor_sorgfalt_durch_vo2025_1561
    (d : DatumZahl) (hLo : d ≥ stichtagBatteriepass) (hHi : d < stichtagSorgfaltVerschoben)
    (umsatz : Nat) :
    let akteur : SorgfaltSachverhaltArt47 :=
      { datum := d, fassung := .geaendertDurchVO2025_1561,
        bringtInVerkehrOderNimmtInBetrieb := true,
        nettoumsatzVorletztesJahrEur := umsatz, teilEinerUnternehmensgruppe := false }
    batteriepassPflichtArt77Abs1 d .elektrofahrzeugBatterie 60000 = true ∧
    verlangtArt52Abs3BerichtImPassOderQR d = true ∧
    sorgfaltspflichtAktivArt48 akteur = false := by
  simp only [batteriepassPflichtArt77Abs1, verlangtArt52Abs3BerichtImPassOderQR,
    sorgfaltspflichtAktivArt48, stichtagBatteriepass, stichtagSorgfaltVerschoben]
  have hLo' : 20270218 ≤ d := hLo
  have h1 : ¬(d < 20270218) := Nat.not_lt.mpr hLo'
  have h2 : ¬(20270818 ≤ d) := Nat.not_le.mpr hHi
  simp [hLo', h1, h2]

/-- **2-Jahres-Moratorium durch VO (EU) 2025/1561 (`18. 8. 2025` bis `17. 8. 2027`):**
    Für einen großen Batterieerzeuger (`100 Mio. EUR` Nettoumsatz) waren die Sorgfaltspflichten nach
    Erstfassung bereits aktiv, nach VO (EU) 2025/1561 hingegen im gesamten Zweijahresfenster
    deaktiviert; erst am `18. 8. 2027` greifen beide Fassungen übereinstimmend. -/
theorem moratorium_vo2025_1561_exakter_stichtag
    (d : DatumZahl)
    (hLo : d ≥ stichtagKapitelVIIIUndOriginalSorgfalt)
    (hHi : d < stichtagSorgfaltVerschoben) :
    sorgfaltspflichtAktivArt48
      { datum := d, fassung := .erstfassung2023,
        bringtInVerkehrOderNimmtInBetrieb := true,
        nettoumsatzVorletztesJahrEur := 100000000, teilEinerUnternehmensgruppe := false } = true ∧
    sorgfaltspflichtAktivArt48
      { datum := d, fassung := .geaendertDurchVO2025_1561,
        bringtInVerkehrOderNimmtInBetrieb := true,
        nettoumsatzVorletztesJahrEur := 100000000, teilEinerUnternehmensgruppe := false } = false := by
  simp only [sorgfaltspflichtAktivArt48, unterliegtKapitelVIISachlichArt47, istZweitnutzung,
    stichtagKapitelVIIIUndOriginalSorgfalt, stichtagSorgfaltVerschoben, schwelleSorgfaltUmsatzEur]
  have hLo' : 20250818 ≤ d := hLo
  have h2 : ¬(20270818 ≤ d) := Nat.not_le.mpr hHi
  simp [hLo', h2]

/-- **DE-Übersetzungsdivergenz in Anhang XI Nr. 1 (Sammelquoten-Nenner für LV-Batterien):**
    Ein LV-Batterie-Hersteller sammelt `20 t` LV-Altbatterien im Jahr 2029 (Ziel `51 %`) bei
    `3-Jahres-Absatz` von `100 t` LV-Batterien (echte Quote `60 % ≥ 51 %` → erfüllt!), während im
    selben Markt `1000 t` Gerätebatterien abgesetzt wurden (`6 % < 51 %` → nach wörtlichem deutschem
    Nenner verfehlt!). -/
theorem anhangXI_de_vs_enfr_lv_sammelquote_divergenz :
    sammelzielErfuelltAnhangXI .enFrSystematischJeweiligeKategorie .lvBatterie 2029 20 1000 100 =
      some true ∧
    sammelzielErfuelltAnhangXI .wortlautDeGeraetebatterien .lvBatterie 2029 20 1000 100 =
      some false := by
  decide

/-- **DE-Übersetzungsdivergenz in Art. 39 („Hersteller“ vs. EN „manufacturer“ / FR „fabricant“):**
    Ein reiner Importeur (EPR-Hersteller nach Art. 3 Nr. 47, kein Erzeuger nach Art. 3 Nr. 33)
    hätte nach dem deutschen Wortlaut einen kostenlosen Informationsanspruch gegen Zellzulieferer,
    nach EN und FR sowie der Gesetzessystematik hingegen nicht. -/
theorem art39_de_hersteller_vs_enfr_erzeuger_divergenz :
    zellZuliefererInfoAnspruchArt39 .wortlautDeHerstellerArt3Nr47 false true = true ∧
    zellZuliefererInfoAnspruchArt39 .enFrSystematischErzeugerArt3Nr33 false true = false := by
  decide

/-- **DE-Übersetzungsdivergenz in Art. 53 Abs. 3 („Durchführungsrechtsakte gemäß Artikel 89“ vs.
    EN „delegated acts“ / FR „actes délégués“):** -/
theorem art53_abs3_de_vs_enfr_rechtsaktform :
    rechtsaktFormArt53Abs3 .wortlautDeDurchfuehrungsrechtsakt ≠
      rechtsaktFormArt53Abs3 .enFrUndArt89DelegierterRechtsakt := by
  decide

/-- **Fehlverweis in Art. 38 Abs. 4 (alle Sprachen: Anhang IX statt Anhang VIII):** -/
theorem art38_abs4_anhang_fehlverweis :
    anhangTechnischeUnterlagenArt38Abs4 .wortlautAnhangIX = 9 ∧
    anhangTechnischeUnterlagenArt38Abs4 .systematischAnhangVIII = 8 := by
  decide

/-- **Batteriepass-Cliff `2000 Wh` vs. `2001 Wh` (Art. 77 Abs. 1):**
    Am und ab dem `18. Februar 2027` benötigt eine Industriebatterie mit exakt `2000 Wh` keinen
    Digitalen Batteriepass, eine mit `2001 Wh` hingegen zwingend. -/
theorem batteriepass_2kwh_cliff (d : DatumZahl) (hd : d ≥ stichtagBatteriepass) :
    batteriepassPflichtArt77Abs1 d .industrieBatterie 2000 = false ∧
    batteriepassPflichtArt77Abs1 d .industrieBatterie 2001 = true := by
  have h : ¬(d < stichtagBatteriepass) := Nat.not_lt.mpr hd
  simp [batteriepassPflichtArt77Abs1, h]

/-- **Art. 40 Abs. 2 (Nicht delegierbare Erzeugerpflichten):** Selbst bei formgültigem, schriftlich
    angenommenem Mandat kann der Bevollmächtigte weder Art. 38 Abs. 1 noch Art. 48–52 noch die
    Erstellung technischer Unterlagen übernehmen. -/
theorem art40_abs2_sorgfalt_nicht_delegierbar :
    bevollmaechtigungWirksamArt40 true true .aufbewahrungAuskunftKooperation = true ∧
    bevollmaechtigungWirksamArt40 true true .sorgfaltspflichtenArt48Bis52 = false ∧
    bevollmaechtigungWirksamArt40 true true .erstellungTechnischerUnterlagen = false := by
  decide

end EuLawLean.Batterien
