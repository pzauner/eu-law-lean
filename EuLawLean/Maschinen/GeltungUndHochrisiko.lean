import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Maschinenverordnung (VO (EU) 2023/1230): Geltungsbereich, Begriffe, Hochrisiko-Kategorien und Übergangsrecht (Art. 1–3, 6–9, 47, 51–54 und Anhang I VO (EU) 2023/1230)

Rechtsakt: Verordnung (EU) 2023/1230 des Europäischen Parlaments und des Rates vom 14. Juni 2023
über Maschinen und zur Aufhebung der Richtlinie 2006/42/EG des Europäischen Parlaments und des
Rates und der Richtlinie 73/361/EWG des Rates (Maschinenverordnung).

Fassung: Konsolidierte (nicht amtliche EUR-Lex-)Fassung vom 27. 7. 2026 (`02023R1230-20260727`),
einschließlich der Änderungen durch:
* **VO (EU) 2024/2748** vom 9. Oktober 2024 (ABl. L, 2024/2748 vom 8. 11. 2024 — IMERA-Notfallverfahren
  Kapitel IVa Art. 25a–25e sowie Art. 3 Nr. 37–38),
* **VO (EU) 2026/1744** vom 8. Juli 2026 (ABl. L, 2026/1744 vom 24. 7. 2026 — Digital-Omnibus-Verordnung
  zur KI: Anfügung von Art. 8 Abs. 3–4, Art. 20 Abs. 10 sowie Erweiterung des Art. 47 Abs. 2, 3, 6
  ab 27. 7. 2026 bei gleichzeitiger Verschiebung der Maschinenverordnung von Anhang I Abschnitt A
  in Abschnitt B Nr. 21 der KI-VO (EU) 2024/1689; zur DE-Berichtigung `32026R1744R(01)`
  ABl. L, 2026/90810 betreffend AI Act Art. 6 Abs. 1b — bereits im AI-Act-Extrakt enthalten —
  ergeben sich keine Änderungen am Text der Maschinenverordnung),
* sowie der Berichtigungen ABl. L 169 vom 4. 7. 2023, S. 35 (`32023R1230R(01)` — 14 Stichtags-
  korrekturen, u. a. Verschiebung der Vollanwendung und RL-2006/42/EG-Aufhebung vom `14. Januar
  2027` auf den `20. Januar 2027` sowie Art. 54 Abs. 3 Buchst. b vom `14. Oktober 2023` auf den
  `20. Oktober 2026`) und ABl. L, 2025/90297 vom 1. 4. 2025 (`32023R1230R(03)` — terminologische und
  Verweiskorrekturen in der deutschen Fassung).
* **Noch nicht in `02023R1230-20260727` konsolidierte Berichtigung:** `32023R1230R(05)`
  (ABl. L, 2026/90989 vom 18. 11. 2026 zu Anhang V Teil A Nr. 1 und Teil B Nr. 1: „Produkt-, Typ-,
  Modell-, Chargen- oder Seriennummer“); da Anhang V nicht modelliert ist, ohne Modellwirkung.

Sämtliche operativen Artikel- und Anhangszitate stammen aus `02023R1230-20260727`; sämtliche
Erwägungsgründe stammen ausschließlich aus der Amtsblatt-Erstfassung ABl. L 165 vom 29. 6. 2023
(`32023R1230`).

Modelliert:
* **Art. 51–54, Art. 6 Abs. 9–10, Art. 8 Abs. 3–4, Art. 47 Abs. 2 (Zeitliche Anwendbarkeit,
  Aufhebung und Übergangsbestimmungen):**
  - Vollständige Stichtagsstaffelung nach der berichtigten konsolidierten Fassung:
    `20230719` (Inkrafttreten, Art. 6 Abs. 7, Art. 48, Art. 52 einschl. Kapitel VI für
    RL-2006/42/EG-Altprodukte nach Art. 52 Abs. 1 Satz 2; zum Bruch mit Art. 47 Abs. 2 Satz 1 vs.
    Art. 54 Abs. 3 Buchst. d siehe `stichtagInkrafttreten`),
    `20240120` (Art. 26–42 Notifizierung),
    `20240720` (Art. 6 Abs. 2–6, 8, 11, Art. 47, Art. 53 Abs. 3 sowie Frist Art. 6 Abs. 10 UAbs. 4),
    `20250720` (Datenübermittlungsfrist Art. 6 Abs. 9),
    `20260720` (Bewertungsbericht Art. 53 Abs. 3),
    `20260727` (Inkrafttreten VO (EU) 2026/1744 / Beginn der 5-Jahres-Delegation nach Art. 47
    Abs. 2 Satz 2 für Art. 8 Abs. 3),
    `20261020` (Art. 50 Abs. 1 und Mitteilungsfrist Art. 50 Abs. 2),
    `20270120` (Vollanwendung Art. 54 Abs. 2, Aufhebung RL 2006/42/EG Art. 51 Abs. 2,
    Altprodukt-Stichtag Art. 52 Abs. 1 Satz 1 sowie früheste Geltung delegierter KI-Rechtsakte nach
    Art. 8 Abs. 3–4 unter der EN/FR-Höchstfrist-Lesart),
    `20280720` (Bewertungsbericht Art. 53 Abs. 1),
    `20280802` (Geltungsstichtag delegierter KI-Rechtsakte nach Art. 8 Abs. 4 Satz 2).
  - Übergangsschutz für vor dem `20. Januar 2027` RL-2006/42/EG-konform in Verkehr gebrachte
    Produkte (Art. 52 Abs. 1 Satz 1) bei gleichzeitiger Vorziehung von Kapitel VI ab `19. Juli 2023`
    (Art. 52 Abs. 1 Satz 2) sowie Fortgeltung von EG-Baumusterprüfbescheinigungen und Zulassungen
    nach Art. 12 RL 2006/42/EG bis zu ihrem Ablauf (Art. 52 Abs. 2).
* **Art. 1–3, Art. 9 (Sachlicher Anwendungsbereich, alle 17 Bereichsausnahmen, Kernbegriffe):**
  - Die sieben Produktkategorien des Art. 2 Abs. 1 (Maschinen einschl. fehlender Software nach Art. 3
    Nr. 1 Buchst. f, auswechselbare Ausrüstungen, physische/digitale Sicherheitsbauteile einschl.
    eigenständiger Software, Lastaufnahmemittel, Ketten/Seile/Gurte, abnehmbare Gelenkwellen,
    unvollständige Maschinen);
  - Alle 17 Ausnahmen des Art. 2 Abs. 2 Buchst. a–q samt den ausdrücklichen Gegenausnahmen
    (auf Beförderungsmitteln/Fahrzeugen angebrachte Maschinen in Buchst. e, g, h, i; bedingte
    Luftfahrt-Ausnahme in Buchst. f „sofern ... abdeckt“; Abgrenzung zu Niederspannungs-RL
    2014/35/EU und Funkanlagen-RL 2014/53/EU in Buchst. p mit Rückausnahmen für **elektrisch
    betriebene Möbel** [Ziff. i] und **3D-Drucker / additive Fertigung** [Ziff. iv];
    Hochspannungsausrüstungen in Buchst. q);
  - Vorrang spezifischerer Harmonisierungsrechtsvorschriften nach Art. 9 („soweit“);
  - Legaldefinition der **wesentlichen Veränderung** nach Art. 3 Nr. 16 (kumulativ: nach
    Inverkehrbringen/Inbetriebnahme, vom Hersteller nicht vorgesehen/geplant, Sicherheitsbeeinträch-
    tigung durch neue Gefährdung oder Risikoerhöhung, und Erforderlichkeit von Buchst. a oder b).
* **Art. 6 und Anhang I (Potenziell hochriskante Maschinenkategorien):**
  - **Anhang I Teil A** (alle 6 Kategorien, zwingende Konformitätsbewertung durch notifizierte Stelle
    nach Art. 25 Abs. 2, einschl. Nr. 5 selbstentwickelnde ML-Sicherheitsbauteile und Nr. 6
    Maschinen mit nicht gesondert in Verkehr gebrachten eingebetteten ML-Sicherheitssystemen —
    sowie Abgrenzung nach ErwG 54 und ErwG 55);
  - **Anhang I Teil B** (alle 19 Kategorien, mit exakten quantitativen Schwellenwerten für
    **Nr. 9** Metallkaltbearbeitungspressen: Hub `> 6 mm` UND Geschwindigkeit `> 30 mm/s`, sowie
    **Nr. 14** Personenhebevorrichtungen: vertikale Absturzhöhe `> 3 m` [`> 300 cm`]);
  - Kriterien der Kommission für die Einstufung in Teil A vs. Teil B nach Art. 6 Abs. 7.

Lesarten:
* `LesartArt54Auslassungen`: Zu den drei in **Art. 54 Abs. 3 Buchst. a–d** nicht genannten Normen,
  deren eigene Fristen vor dem `20. Januar 2027` liegen — **Art. 6 Abs. 9** (Mitgliedstaaten-Daten
  bis `20. Juli 2025`), **Art. 6 Abs. 10** (erster Kommissions-Durchführungsrechtsakt bis
  `20. Juli 2024`) und **Art. 50 Abs. 2** (Sanktionsmitteilung bis `20. Oktober 2026`):
  `.strengerWortlautArt54` wendet Art. 54 Abs. 2 wortgetreu an (`20. Januar 2027`, sodass die
  Fristen bei formeller Anwendbarkeit bereits abgelaufen sind); `.systematischTerminVorziehend`
  zieht die Anwendbarkeit systematisch auf den jeweiligen Sachblock vor (`20. Juli 2024` für
  Art. 6 Abs. 9–10, `20. Oktober 2026` für Art. 50 Abs. 2).
* `LesartArt8KIDatum`: Zur Sprachfassungsabweichung (`S`) in **Art. 8 Abs. 4 Satz 2** (eingefügt
  durch VO (EU) 2026/1744): DE („Diese delegierten Rechtsakte gelten **ab dem 2. August 2028**“)
  und PL („od dnia“) setzen einen starren Geltungsbeginn erst am `20280802`, während EN („shall
  apply **by 2 August 2028**“), FR („sont applicables **le 2 août 2028 au plus tard**“), IT, ES und
  NL eine Höchstfrist setzen, die eine frühere Anwendung bereits erlassener delegierter Rechtsakte
  zulässt — Erlass ab `27. 7. 2026` (Art. 47 Abs. 2 Satz 2), Geltung frühestens ab `20. 1. 2027`
  (Art. 54 Abs. 2, da VO (EU) 2026/1744 Art. 8 nicht in Art. 54 Abs. 3 aufgenommen hat).

Nicht modelliert:
* Einzelne materiell-technische Sicherheits- und Gesundheitsschutzanforderungen des Anhangs III
  (mit Ausnahme der in `AkteureUndKonformitaet` aufgegriffenen Abschnitte 1.1.9 und 1.2.1),
  Inhalt der technischen Unterlagen (Anhang IV), Mustererklärungen (Anhang V, einschl. der noch
  nicht konsolidierten Berichtigung `R(05)`, ABl. L, 2026/90989) und Moduldetails (Anhänge VI–XI).
* Ausschuss- und Befugnisübertragungsdetails nach Art. 47 Abs. 3–6 und Art. 48 (mit Ausnahme des
  Dringlichkeitsverfahrens in `MarktueberwachungUndSanktionen`).
* Materielle Risikobeurteilung und unbestimmte Rechtsbegriffe („ernstes inhärentes potenzielles
  Risiko“, „vernünftigerweise vorhersehbare Fehlanwendung“, „speziell für Forschungszwecke“ sowie
  die entsprechenden Zweck- und Sicherheitsmerkmale in Art. 2 Abs. 2 Buchst. c, f und l):
  sie werden ehrlich als `Option Bool` übergeben und liefern bei `none` `Ergebnis.offen`.
-/

namespace EuLawLean.Maschinen

open EuLawLean

/-- Verordnung (EU) 2023/1230 über Maschinen (Maschinenverordnung). -/
def maschinenVO : Rechtsakt where
  celex := "02023R1230-20260727"
  kurz := "Maschinen-VO"
  titel := "Verordnung (EU) 2023/1230 des Europäischen Parlaments und des Rates vom 14. Juni 2023 über Maschinen"
  fassung := "konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 (DE-Berichtigung ABl. L, 2026/90810 betrifft nur AI Act Art. 6 Abs. 1b) sowie Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Berichtigung R(05) ABl. L, 2026/90989 (Anhang V) noch nicht konsolidiert und ohne Modellwirkung (Erwägungsgründe aus Erstfassung 32023R1230)"

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20270120` = 20. Januar 2027). -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines geklärten Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Ehrliche Umwandlung eines optional geklärten Sachverhaltsmerkmals in `Ergebnis`. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02023R1230-20260727`, Erwägungsgründe aus `32023R1230`) -/

def art1_gegenstand : Zitat := zitat "02023R1230-20260727" "Art. 1"
  "In dieser Verordnung werden Sicherheits- und Gesundheitsschutzanforderungen an Konstruktion und \
  Bau von Maschinen, dazugehörigen Produkten und unvollständigen Maschinen festgelegt, um deren \
  Bereitstellung auf dem Markt oder Inbetriebnahme zu ermöglichen und gleichzeitig ein hohes Maß \
  an Schutz der Sicherheit und Gesundheit von Personen, insbesondere von Verbrauchern und \
  professionellen Nutzern, und gegebenenfalls von Haustieren und Sachen sowie, soweit anwendbar, \
  der Umwelt zu gewährleisten."

def art2_1 : Zitat := zitat "02023R1230-20260727" "Art. 2 Abs. 1"
  "(1) Diese Verordnung gilt für Maschinen und folgende dazugehörige Produkte: a) auswechselbare \
  Ausrüstungen; b) Sicherheitsbauteile; c) Lastaufnahmemittel; d) Ketten, Seile und Gurte; e) \
  abnehmbare Gelenkwellen; Diese Verordnung gilt auch für unvollständige Maschinen."

def art2_2_a_d : Zitat := zitat "02023R1230-20260727" "Art. 2 Abs. 2 Buchst. a–d"
  "Diese Verordnung gilt nicht für a) Sicherheitsbauteile, die als Ersatzteile zur Ersetzung \
  identischer Bauteile bestimmt sind und die vom Hersteller der ursprünglichen Maschine, des \
  dazugehörigen Produkts oder der unvollständigen Maschine geliefert werden; b) spezielle \
  Einrichtungen für die Verwendung auf Jahrmärkten oder in Vergnügungsparks; c) Maschinen und \
  dazugehörige Produkte, die speziell für die Verwendung in einer kerntechnischen Anlage \
  konstruiert sind oder dort verwendet werden und bei denen es zu einer Beeinträchtigung der \
  kerntechnischen Sicherheit dieser Anlage käme, wenn sie den Bestimmungen dieser Verordnung \
  entsprechen würden; d) Waffen einschließlich Feuerwaffen;"

def art2_2_e_i : Zitat := zitat "02023R1230-20260727" "Art. 2 Abs. 2 Buchst. e–i"
  "e) Beförderungsmittel für die Beförderung in der Luft, auf dem Wasser und auf Schienennetzen \
  mit Ausnahme der auf diesen Beförderungsmitteln angebrachten Maschinen; f) luftfahrttechnische \
  Produkte, Teile und Ausrüstungen, die in den Anwendungsbereich der Verordnung (EU) 2018/1139 des \
  Europäischen Parlaments und des Rates ( 1 ) und unter die Begriffsbestimmung von Maschinen gemäß \
  dieser Verordnung fallen, sofern die Verordnung (EU) 2018/1139 die einschlägigen grundlegenden \
  Sicherheits- und Gesundheitsschutzanforderungen dieser Verordnung abdeckt; g) Kraftfahrzeuge \
  und Kraftfahrzeuganhänger sowie Systeme, Bauteile, selbstständige technische Einheiten, Teile \
  und Ausrüstungen, die für solche Fahrzeuge konstruiert und gebaut wurden und in den \
  Anwendungsbereich der Verordnung (EU) 2018/858 fallen, mit Ausnahme der auf diesen Fahrzeugen \
  angebrachten Maschinen;"

def art2_2_p_q : Zitat := zitat "02023R1230-20260727" "Art. 2 Abs. 2 Buchst. p–q"
  "p) die folgenden elektrischen und elektronischen Produkte, soweit sie in den Anwendungsbereich \
  der Richtlinie 2014/35/EU oder der Richtlinie 2014/53/EU fallen: i) für den häuslichen Gebrauch \
  bestimmte Haushaltsgeräte, bei denen es sich nicht um elektrisch betriebene Möbel handelt; ii) \
  Audio- und Videogeräte; iii) informationstechnische Geräte; iv) gewöhnliche Büromaschinen, \
  ausgenommen Maschinen zur Herstellung dreidimensionaler Produkte mittels additiver Fertigung; v) \
  Niederspannungsschaltgeräte und -steuergeräte; vi) Elektromotoren; q) die folgenden elektrischen \
  Hochspannungsausrüstungen: i) Schalt- und Steuergeräte; ii) Transformatoren."

def art3_1_f : Zitat := zitat "02023R1230-20260727" "Art. 3 Nr. 1 Buchst. f"
  "f) eine Gesamtheit im Sinne der Buchstaben a bis e, bei der lediglich das Aufspielen einer für \
  die vom Hersteller vorgesehene bestimmte Anwendung vorgesehenen Software fehlt;"

def art3_3_sicherheitsbauteil : Zitat := zitat "02023R1230-20260727" "Art. 3 Nr. 3"
  "„Sicherheitsbauteil“ bezeichnet ein physisches oder digitales Bauteil, einschließlich Software, \
  eines in den Anwendungsbereich dieser Verordnung fallenden Produkts, die zur Gewährleistung \
  einer Sicherheitsfunktion konstruiert oder bestimmt ist, gesondert in Verkehr gebracht wird und \
  dessen Ausfall oder Fehlfunktion die Sicherheit von Personen gefährdet, die aber für das \
  Funktionieren dieses Produkts nicht erforderlich ist oder durch normale Bauteile ersetzt werden \
  kann, um den Betrieb dieser Produkte zu gewährleisten;"

def art3_16_wesentlicheVeraenderung : Zitat := zitat "02023R1230-20260727" "Art. 3 Nr. 16"
  "„wesentliche Veränderung“ bezeichnet eine vom Hersteller nicht vorgesehene oder geplante \
  physische oder digitale Veränderung einer Maschine oder eines dazugehörigen Produkts nach deren \
  bzw. dessen Inverkehrbringen oder Inbetriebnahme, die die Sicherheit der jeweiligen Maschine \
  oder des dazugehörigen Produkts beeinträchtigt, indem eine neue Gefährdung entsteht oder sich \
  ein bestehendes Risiko erhöht, wodurch es erforderlich wird, a) die Maschine oder das \
  dazugehörige Produkt um trennende oder nichttrennende Schutzeinrichtungen zu ergänzen, deren \
  Einbindung eine Anpassung des bestehenden Sicherheitssteuerungssystems erforderlich macht, oder \
  b) zusätzliche Schutzmaßnahmen zur Gewährleistung der Stabilität oder der Festigkeit der \
  jeweiligen Maschine oder des dazugehörigen Produkts zu ergreifen;"

def art6_1 : Zitat := zitat "02023R1230-20260727" "Art. 6 Abs. 1"
  "Maschinen und dazugehörige Produkte, die unter die in Anhang I Teil A aufgeführten Kategorien \
  fallen, unterliegen den in Artikel 25 Absatz 2 genannten spezifischen \
  Konformitätsbewertungsverfahren, und Maschinen und dazugehörige Produkte, die unter die in \
  Anhang I Teil B aufgeführten Kategorien fallen, unterliegen den in Artikel 25 Absatz 3 genannten \
  spezifischen Konformitätsbewertungsverfahren."

def art6_7 : Zitat := zitat "02023R1230-20260727" "Art. 6 Abs. 7"
  "Eine Kategorie von Maschinen oder dazugehörigen Produkten wird in Anhang I Teil A aufgenommen, \
  wenn sie gemäß der Bewertung nach Absatz 4 und unter Berücksichtigung der verfügbaren \
  Informationen, einschließlich der in Absatz 5 genannten Daten, ein ernstes inhärentes \
  potenzielles Risiko darstellt und eine oder mehrere der folgenden Bedingungen erfüllt sind:"

def art6_7_uabs2 : Zitat := zitat "02023R1230-20260727" "Art. 6 Abs. 7 UAbs. 2"
  "Jede sonstige Kategorie von Maschinen oder dazugehörigen Produkten, die nach dieser Bewertung \
  ein ernstes inhärentes potenzielles Risiko darstellt, aber nicht eine oder mehrere der unter den \
  Buchstaben a bis d genannten Bedingungen erfüllt, wird in Anhang I Teil B aufgenommen."

def art6_9_und_10 : Zitat := zitat "02023R1230-20260727" "Art. 6 Abs. 9–10"
  "Bis zum 20. Juli 2025 und danach alle fünf Jahre legen die Mitgliedstaaten die in Absatz 5 \
  genannten Daten und Informationen vor"

def art6_10_frist : Zitat := zitat "02023R1230-20260727" "Art. 6 Abs. 10 UAbs. 4"
  "Der erste entsprechende Durchführungsrechtsakt wird spätestens am 20. Juli 2024 erlassen."

def art8_abs3_4 : Zitat := zitat "02023R1230-20260727" "Art. 8 Abs. 3–4"
  "Die Kommission erlässt gemäß Artikel 47 dieser Verordnung delegierte Rechtsakte zur Änderung \
  des Anhangs III dieser Verordnung durch Hinzufügung von Sicherheits- und \
  Gesundheitsschutzanforderungen in Bezug auf künstliche Intelligenz (KI)-Systeme, die gemäß \
  Artikel 6 Absatz 1 der Verordnung (EU) 2024/1689 als hochriskant eingestuft werden, weil sie \
  ein Sicherheitsbauteil eines unter diese Verordnung fallenden Produkts oder selbst ein unter \
  diese Verordnung fallendes Produkt sind. Diese Anforderungen müssen sicherstellen, dass den \
  einschlägigen Anforderungen in Kapitel III Abschnitt 2 und den Artikeln 17, 19, 72 und 73 der \
  Verordnung (EU) 2024/1689 des Europäischen Parlaments und des Rates ( 3 ) Rechnung getragen \
  wird. Beim Erlass der in Absatz 3 genannten delegierten Rechtsakte berücksichtigt die Kommission \
  die Ziele der Verordnung (EU) 2024/1689 und gewährleistet ein Schutzniveau, das mit der \
  genannten Verordnung im Einklang steht. Diese delegierten Rechtsakte gelten ab dem 2. August \
  2028."

def art9_lexSpecialis : Zitat := zitat "02023R1230-20260727" "Art. 9"
  "Werden bei einem bestimmten Produkt, das in den Anwendungsbereich dieser Verordnung fällt, die \
  Risiken, die von den grundlegenden Sicherheits- und Gesundheitsschutzanforderungen in Anhang III \
  erfasst werden, ganz oder teilweise durch Harmonisierungsrechtsvorschriften der Union abgedeckt, \
  die spezifischer sind als diese Verordnung, so gilt diese Verordnung nicht für dieses Produkt, \
  soweit diese spezifischen Rechtsvorschriften der Union diese Risiken abdecken."

def art47_2 : Zitat := zitat "02023R1230-20260727" "Art. 47 Abs. 2"
  "Die Befugnis zum Erlass delegierter Rechtsakte gemäß Artikel 6 Absätze 2 und 11 und Artikel 7 \
  Absatz 2 wird der Kommission für einen Zeitraum von fünf Jahren ab dem 19. Juli 2023 übertragen. \
  Die Befugnis zum Erlass delegierter Rechtsakte gemäß Artikel 8 Absatz 3 wird der Kommission für \
  einen Zeitraum von fünf Jahren ab dem 27. Juli 2026 übertragen."

def art51_1_2 : Zitat := zitat "02023R1230-20260727" "Art. 51 Abs. 1–2"
  "(1) Die Richtlinie 73/361/EWG wird aufgehoben. Bezugnahmen auf die aufgehobene Richtlinie \
  73/361/EWG gelten als Bezugnahmen auf die vorliegende Verordnung. (2) Die Richtlinie 2006/42/EG \
  wird mit Wirkung vom 20. Januar 2027 aufgehoben. Bezugnahmen auf die aufgehobene Richtlinie \
  2006/42/EG gelten als Bezugnahmen auf die vorliegende Verordnung und sind nach Maßgabe der \
  Entsprechungstabelle in Anhang XII zu lesen."

def art52_1_2 : Zitat := zitat "02023R1230-20260727" "Art. 52 Abs. 1–2"
  "(1) Die Mitgliedstaaten dürfen die Bereitstellung von Produkten auf dem Markt nicht behindern, \
  die entsprechend der Richtlinie 2006/42/EG vor dem 20. Januar 2027 in Verkehr gebracht wurden. \
  Kapitel VI dieser Verordnung gilt jedoch ab dem 19. Juli 2023 entsprechend für solche Produkte \
  anstelle von Artikel 11 der genannten Richtlinie, auch für Produkte, für die bereits ein \
  Verfahren nach Artikel 11 der Richtlinie 2006/42/EG eingeleitet wurde. (2) \
  EG-Baumusterprüfbescheinigungen und Zulassungen, die gemäß Artikel 12 der Richtlinie 2006/42/EG \
  ausgestellt bzw. erteilt wurden, bleiben bis zu ihrem Ablauf gültig."

def art53_1_und_3 : Zitat := zitat "02023R1230-20260727" "Art. 53 Abs. 1"
  "Bis zum 20. Juli 2028 und danach alle vier Jahre legt die Kommission dem Europäischen Parlament \
  und dem Rat einen Bericht über die Bewertung und Überprüfung dieser Verordnung vor."

def art53_3_frist : Zitat := zitat "02023R1230-20260727" "Art. 53 Abs. 3"
  "Bis zum 20. Juli 2026 und danach alle fünf Jahre legt die Kommission dem Europäischen Parlament \
  und dem Rat einen spezifischen Bericht über die Bewertung von Artikel 6 Absätze 4 und 5 dieser \
  Verordnung vor."

def art54_anwendung : Zitat := zitat "02023R1230-20260727" "Art. 54"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 20. Januar 2027 . Die folgenden Artikel gelten \
  jedoch ab folgenden Zeitpunkten: a) Artikel 26 bis 42 ab dem 20. Januar 2024 ; b) Artikel 50 \
  Absatz 1 ab dem 20. Oktober 2026 ; c) Artikel 6 Absatz 7, Artikel 48 und Artikel 52 ab dem 19. \
  Juli 2023 ; d) Artikel 6 Absätze 2 bis 6, 8 und 11 sowie Artikel 47 und Artikel 53 Absatz 3 ab \
  dem 20. Juli 2024."

def anhangI_teilA : Zitat := zitat "02023R1230-20260727" "Anhang I Teil A"
  "1. Abnehmbare Gelenkwellen einschließlich ihrer trennenden Schutzeinrichtungen. 2. Trennende \
  Schutzeinrichtungen für abnehmbare Gelenkwellen. 3. Hebebühnen für Fahrzeuge. 4. Tragbare \
  Befestigungsgeräte mit Treibladung und andere Schussgeräte. 5. Sicherheitsbauteile mit \
  vollständig oder teilweise selbstentwickelndem Verhalten unter Verwendung von Ansätzen des \
  maschinellen Lernens, die Sicherheitsfunktionen gewährleisten. 6. Maschinen, die über \
  eingebettete Systeme mit vollständig oder teilweise selbstentwickelndem Verhalten unter \
  Verwendung von Ansätzen des maschinellen Lernens verfügen, die Sicherheitsfunktionen \
  gewährleisten, die nicht gesondert in Verkehr gebracht wurden, nur in Bezug auf diese Systeme."

def anhangI_teilB_nr9 : Zitat := zitat "02023R1230-20260727" "Anhang I Teil B Nr. 9"
  "9. Pressen, einschließlich Biegepressen, für die Kaltbearbeitung von Metall mit Handbeschickung \
  und/oder Handentnahme, deren beim Arbeitsvorgang bewegliche Teile einen Hub von mehr als 6 mm \
  und eine Geschwindigkeit von mehr als 30 mm/s haben können."

def anhangI_teilB_nr14 : Zitat := zitat "02023R1230-20260727" "Anhang I Teil B Nr. 14"
  "14. Geräte zum Heben von Personen oder von Personen und Gütern, bei denen die Gefährdung durch \
  einen Absturz aus einer vertikalen Höhe von mehr als 3 m besteht."

def erwg17_ebikes : Zitat := zitat "32023R1230" "ErwG 17"
  "Das bedeutet, dass Fahrzeuge einschließlich Elektrofahrräder, Elektroroller und sonstige \
  persönliche Mobilitätshilfen, für die keine EU-Typgenehmigung gemäß der Verordnung (EU) Nr. \
  167/2013 des Europäischen Parlaments und des Rates (8) oder der Verordnung (EU) Nr. 168/2013 \
  des Europäischen Parlaments und des Rates (9) oder keine Genehmigung gemäß der Verordnung (EU) \
  2018/858 des Europäischen Parlaments und des Rates (10) erforderlich ist, von dieser Verordnung \
  erfasst werden."

def erwg54_eingebetteteML : Zitat := zitat "32023R1230" "ErwG 54"
  "Wenn jedoch in eine Maschine ein System eingebettet ist, dessen Sicherheitsbauteile bereits \
  einer Konformitätsbewertung durch unabhängige Dritte unterzogen wurde, als sie unabhängig in \
  Verkehr gebracht wurde, sollte diese Maschine nicht allein aufgrund dessen von unabhängigen \
  Dritten neu zertifiziert werden müssen, dass dieses System eingebettet wurde."

def erwg55_deterministischeSoftware : Zitat := zitat "32023R1230" "ErwG 55"
  "Dagegen sollten diese Bestimmungen nicht für Software gelten, die weder lern- noch \
  weiterentwicklungsfähig ist und nur für die Ausführung bestimmter automatisierter Funktionen \
  von Maschinen oder dazugehörigen Produkten programmiert ist."

/-! ## 1. Zeitliche Anwendbarkeit, Aufhebung und Übergangsrecht (Art. 51–54, Art. 6, Art. 8) -/

/-- Inkrafttreten (20. Tag nach Veröffentlichung im ABl. L 165 vom 29. 6. 2023) sowie Geltungsbeginn
    von Art. 6 Abs. 7, Art. 48 und Art. 52 (einschl. Kapitel VI für RL-2006/42/EG-Produkte)
    (nach Berichtigung `R(01)` vom 13. 7. 2023 auf 19. 7. 2023 verschoben).
    Hinweis zum zeitlichen Bruch in Art. 47: Art. 47 Abs. 2 Satz 1 normiert eine 5-Jahres-Delegation
    ab dem `19. Juli 2023`, Art. 47 selbst gilt nach Art. 54 Abs. 3 Buchst. d jedoch erst ab dem
    `20. Juli 2024` (die stillschweigende Verlängerung in Art. 47 Abs. 2 Satz 3 fängt den Bruch
    praktisch auf). -/
def stichtagInkrafttreten : DatumZahl := 20230719

/-- Art. 54 Abs. 3 Buchst. a: Geltungsbeginn für Art. 26–42 (Notifizierung von
    Konformitätsbewertungsstellen; nach `R(01)` vom 14. 1. 2024 auf 20. 1. 2024). -/
def stichtagNotifizierung : DatumZahl := 20240120

/-- Art. 54 Abs. 3 Buchst. d und Art. 6 Abs. 10 UAbs. 4: Geltungsbeginn für Art. 6 Abs. 2–6, 8, 11,
    Art. 47 und Art. 53 Abs. 3 sowie Frist für ersten Durchführungsrechtsakt (nach `R(01)` vom
    14. 7. 2024 auf 20. 7. 2024). -/
def stichtagDelegationUndAnhangI : DatumZahl := 20240720

/-- Art. 6 Abs. 9: Erstmalige Frist für Datenübermittlung der Mitgliedstaaten (nach `R(01)` vom
    14. 7. 2025 auf 20. 7. 2025). -/
def stichtagMitgliedstaatenDaten : DatumZahl := 20250720

/-- Art. 53 Abs. 3 UAbs. 1: Erster Kommissionsbericht zu Art. 6 Abs. 4–5 (nach `R(01)` vom
    14. 7. 2026 auf 20. 7. 2026). -/
def stichtagBerichtArt53Abs3 : DatumZahl := 20260720

/-- Art. 47 Abs. 2 Satz 2 (eingefügt durch VO (EU) 2026/1744, ABl. L, 2026/1744 vom 24. 7. 2026):
    Beginn der 5-Jahres-Befugnisübertragung für den *Erlass* delegierter KI-Rechtsakte nach
    Art. 8 Abs. 3 (deren *Geltung* ist nach Art. 54 Abs. 2 frühestens ab `20270120` möglich). -/
def stichtagOmnibusKI : DatumZahl := 20260727

/-- Art. 54 Abs. 3 Buchst. b und Art. 50 Abs. 2: Geltungsbeginn Art. 50 Abs. 1 und
    Sanktions-Mitteilungsfrist (nach `R(01)` in Art. 54 Abs. 3 Buchst. b von `14. Oktober 2023`
    um über drei Jahre auf `20. Oktober 2026` berichtigt!). -/
def stichtagSanktionen : DatumZahl := 20261020

/-- Art. 54 Abs. 2, Art. 51 Abs. 2 und Art. 52 Abs. 1 Satz 1: Allgemeine Anwendung der
    Maschinenverordnung, Aufhebung der Richtlinie 2006/42/EG und Stichtag für Altprodukte
    (nach `R(01)` vom `14. Januar 2027` auf `20. Januar 2027` berichtigt). -/
def stichtagVollanwendung : DatumZahl := 20270120

/-- Art. 53 Abs. 1: Erster allgemeiner Bewertungs- und Überprüfungsbericht der Kommission. -/
def stichtagBewertungsbericht : DatumZahl := 20280720

/-- Art. 8 Abs. 4 Satz 2 (eingefügt durch VO (EU) 2026/1744): Geltungsstichtag der delegierten
    KI-Rechtsakte zur Änderung von Anhang III (`2. August 2028`; DE: „ab dem“, PL: „od dnia“,
    EN: „by“, FR: „au plus tard“). -/
def stichtagKIDelegierteAkte : DatumZahl := 20280802

/-- Regelungsblöcke für die zeitliche Anwendbarkeitsprüfung nach Art. 51–54. -/
inductive RegelungsblockZeit where
  /-- Art. 6 Abs. 7, Art. 48, Art. 52 (inkl. Kapitel VI für RL-2006/42/EG-Altprodukte nach Art. 52 Abs. 1 Satz 2). -/
  | uebergangUndAusschussArt54c
  /-- Art. 26–42 (Notifizierung von Konformitätsbewertungsstellen). -/
  | notifizierungArt26Bis42
  /-- Art. 6 Abs. 2–6, 8, 11, Art. 47, Art. 53 Abs. 3. -/
  | anhangIDelegationArt54d
  /-- Art. 6 Abs. 9 (Mitgliedstaaten-Daten bis 20. 7. 2025) — fehlt in Art. 54 Abs. 3! -/
  | mitgliedstaatenDatenArt6Abs9
  /-- Art. 6 Abs. 10 (Durchführungsrechtsakt-Vorlage bis 20. 7. 2024) — fehlt in Art. 54 Abs. 3! -/
  | datenvorlageArt6Abs10
  /-- Art. 50 Abs. 1 (Erlass von Sanktionsvorschriften). -/
  | sanktionenErlassArt50Abs1
  /-- Art. 50 Abs. 2 (Mitteilung der Sanktionen bis 20. 10. 2026) — fehlt in Art. 54 Abs. 3 Buchst. b! -/
  | sanktionenMitteilungArt50Abs2
  /-- Allgemeine Anwendung der übrigen Vorschriften (insb. Kapitel I–IV, VI für neue Produkte). -/
  | allgemeineAnwendungArt54Abs2
  /-- Art. 8 Abs. 3–4 (delegierte KI-Rechtsakte zur Änderung des Anhangs III). -/
  | kiDelegierteAkteArt8
deriving DecidableEq, Repr

/-- Auslegungslesart zu den drei in Art. 54 Abs. 3 ausgelassenen Fristnormen
    (Art. 6 Abs. 9, Art. 6 Abs. 10, Art. 50 Abs. 2):
    * `strengerWortlautArt54`: Art. 54 Abs. 3 zählt abschließend auf; die ausgelassenen Absätze
      gelten nach der Grundregel des Art. 54 Abs. 2 erst ab dem `20. Januar 2027` — nach Ablauf
      ihrer eigenen Fristen (`20. 7. 2024`, `20. 7. 2025`, `20. 10. 2026`).
    * `systematischTerminVorziehend`: Systematisch-teleologische Korrektur zur Wahrung des
      *effet utile* der gesetzlichen Fristen (`20. 7. 2024` für Art. 6 Abs. 9–10, `20. 10. 2026`
      für Art. 50 Abs. 2). -/
inductive LesartArt54Auslassungen where
  | strengerWortlautArt54
  | systematischTerminVorziehend
deriving DecidableEq, Repr

/-- Sprachfassungslesart zu Art. 8 Abs. 4 Satz 2 (eingefügt durch VO (EU) 2026/1744):
    * `deWortlautAbStichtag`: Deutsche („gelten ab dem 2. August 2028“) und polnische („od dnia“)
      Fassung sperren eine frühere Anwendbarkeit vor dem `20280802`.
    * `enFrWortlautSpaetestensBisStichtag`: Englische („shall apply by 2 August 2028“) und
      französische („sont applicables le 2 août 2028 au plus tard“) Fassung (ebenso IT, ES, NL)
      setzen eine Höchstfrist: Erlass ab `27. 7. 2026` (Art. 47 Abs. 2 Satz 2), Geltung frühestens
      ab `20. 1. 2027` (Art. 54 Abs. 2, da Art. 8 und Anhang III trotz Omnibus-VO erst ab
      Vollanwendung gelten). -/
inductive LesartArt8KIDatum where
  | deWortlautAbStichtag
  | enFrWortlautSpaetestensBisStichtag
deriving DecidableEq, Repr

/-- Gilt ein Regelungsblock der Maschinenverordnung am `stichtag` (`JJJJMMTT`)?
    Bei `kiDelegierteAkteArt8` gilt:
    * Vor dem `20. Januar 2027` (`stichtagVollanwendung`) sind Art. 8 und Anhang III nach Art. 54
      Abs. 2 noch nicht anwendbar (`.nein`) — Erlass ab `27. 7. 2026` (Art. 47 Abs. 2 Satz 2),
      Geltung frühestens ab `20. 1. 2027`.
    * Vom `20. Januar 2027` bis `1. August 2028` sperrt `.deWortlautAbStichtag` die Geltung
      (`.nein`), während `.enFrWortlautSpaetestensBisStichtag` auf den tatsächlichen Erlass (mit
      Anwendungsbeginn am `stichtag`) abstellt (`erlassen`).
    * Ab dem `2. August 2028` (`stichtagKIDelegierteAkte`) hängt die Geltung unter beiden Lesarten
      davon ab, ob tatsächlich ein delegierter Rechtsakt nach Art. 8 Abs. 3 erlassen ist
      (`erlassen`). -/
def regelungsblockAnwendbar
    (lesart54 : LesartArt54Auslassungen)
    (lesart8 : LesartArt8KIDatum)
    (erlassen : Option Bool)
    (stichtag : DatumZahl)
    (block : RegelungsblockZeit) : Ergebnis :=
  match block with
  | .uebergangUndAusschussArt54c => vonBool (stichtag ≥ stichtagInkrafttreten)
  | .notifizierungArt26Bis42 => vonBool (stichtag ≥ stichtagNotifizierung)
  | .anhangIDelegationArt54d => vonBool (stichtag ≥ stichtagDelegationUndAnhangI)
  | .mitgliedstaatenDatenArt6Abs9 | .datenvorlageArt6Abs10 =>
      match lesart54 with
      | .strengerWortlautArt54 => vonBool (stichtag ≥ stichtagVollanwendung)
      | .systematischTerminVorziehend => vonBool (stichtag ≥ stichtagDelegationUndAnhangI)
  | .sanktionenErlassArt50Abs1 => vonBool (stichtag ≥ stichtagSanktionen)
  | .sanktionenMitteilungArt50Abs2 =>
      match lesart54 with
      | .strengerWortlautArt54 => vonBool (stichtag ≥ stichtagVollanwendung)
      | .systematischTerminVorziehend => vonBool (stichtag ≥ stichtagSanktionen)
  | .allgemeineAnwendungArt54Abs2 => vonBool (stichtag ≥ stichtagVollanwendung)
  | .kiDelegierteAkteArt8 =>
      if stichtag < stichtagVollanwendung then
        .nein
      else if stichtag ≥ stichtagKIDelegierteAkte then
        vonOption erlassen
      else
        match lesart8 with
        | .deWortlautAbStichtag => .nein
        | .enFrWortlautSpaetestensBisStichtag => vonOption erlassen

/-- Art. 51 Abs. 2: Ist die alte Maschinenrichtlinie 2006/42/EG am `stichtag` bereits aufgehoben? -/
def rl2006_42Aufgehoben (stichtag : DatumZahl) : Bool :=
  stichtag ≥ stichtagVollanwendung

/-- Art. 52 Abs. 1 Satz 1: Dürfen Mitgliedstaaten die weitere Bereitstellung auf dem Markt nicht
    behindern, weil das Produkt RL-2006/42/EG-konform vor dem `20. Januar 2027` in Verkehr
    gebracht wurde? -/
def bestandsschutzArt52Abs1 (konformMitRL2006_42 : Bool)
    (datumInverkehrbringen : DatumZahl) : Bool :=
  konformMitRL2006_42 && datumInverkehrbringen < stichtagVollanwendung

/-- Art. 52 Abs. 1 Satz 2: Gilt Kapitel VI (Marktüberwachung und Unionsschutzklauselverfahren,
    Art. 43–46) am `stichtag` bereits entsprechend für ein nach RL 2006/42/EG in Verkehr
    gebrachtes Altprodukt (anstelle von Art. 11 RL 2006/42/EG)? -/
def kapitelVIGiltFuerAltproduktArt52Abs1 (stichtag : DatumZahl)
    (datumInverkehrbringen : DatumZahl) : Bool :=
  stichtag ≥ stichtagInkrafttreten && datumInverkehrbringen < stichtagVollanwendung

/-- Art. 52 Abs. 2: Bleibt eine nach Art. 12 RL 2006/42/EG erteilte EG-Baumusterprüfbescheinigung
    oder Zulassung am `stichtag` gültig? (Gültig bis zum Ablaufdatum `ablaufdatum`.) -/
def altBescheinigungGueltigArt52Abs2 (nachArt12RL2006_42Erteilt : Bool)
    (stichtag ablaufdatum : DatumZahl) : Bool :=
  nachArt12RL2006_42Erteilt && stichtag ≤ ablaufdatum

/-! ## 2. Sachlicher Anwendungsbereich, Ausnahmen und Begriffe (Art. 1–3, Art. 9) -/

/-- Unterfälle der Begriffsbestimmung „Maschine“ nach Art. 3 Nr. 1 Buchst. a–f. -/
inductive MaschinenUnterartArt3Nr1 where
  /-- Buchst. a: Antriebssystem ≠ unmittelbar menschliche/tierische Kraft, mind. ein bewegliches Teil. -/
  | angetriebeneGesamtheit
  /-- Buchst. b: Gesamtheit nach a, der nur Verbindungs- oder Energieanschlussteile fehlen. -/
  | ohneAnschlussteile
  /-- Buchst. c: Einbaufertig auf Beförderungsmittel oder in Gebäude/Bauwerk. -/
  | einbaufertigBefoerderungOderGebaeude
  /-- Buchst. d: Gesamtheit von Maschinen oder unvollständigen Maschinen (verkettete Anlage). -/
  | gesamtheitVonMaschinen
  /-- Buchst. e: Hebevorgänge mit einziger Antriebsquelle unmittelbar menschliche Kraft. -/
  | manuellesHebezeug
  /-- Buchst. f: Gesamtheit nach a–e, bei der lediglich das Aufspielen der vorgesehenen Software fehlt. -/
  | nurSoftwareAufspielenFehlt
deriving DecidableEq, Repr

/-- Produktkategorien des sachlichen Anwendungsbereichs nach Art. 2 Abs. 1 i. V. m. Art. 3 Nr. 1–10. -/
inductive ProduktKategorieArt2 where
  /-- Art. 2 Abs. 1 UAbs. 1: Maschine (Art. 3 Nr. 1 Buchst. a–f). -/
  | maschine (unterart : MaschinenUnterartArt3Nr1)
  /-- Art. 2 Abs. 1 UAbs. 1 Buchst. a, Art. 3 Nr. 2: Auswechselbare Ausrüstung (kein Werkzeug). -/
  | auswechselbareAusruestung
  /-- Art. 2 Abs. 1 UAbs. 1 Buchst. b, Art. 3 Nr. 3: Physisches oder digitales Sicherheitsbauteil
      (einschl. gesondert in Verkehr gebrachter Sicherheitssoftware). -/
  | sicherheitsbauteil (istDigitalOderSoftware : Bool)
  /-- Art. 2 Abs. 1 UAbs. 1 Buchst. c, Art. 3 Nr. 5: Lastaufnahmemittel. -/
  | lastaufnahmemittel
  /-- Art. 2 Abs. 1 UAbs. 1 Buchst. d, Art. 3 Nr. 6–8: Ketten, Seile und Gurte für Hebezwecke. -/
  | kettenSeileGurte
  /-- Art. 2 Abs. 1 UAbs. 1 Buchst. e, Art. 3 Nr. 9: Abnehmbare Gelenkwelle. -/
  | abnehmbareGelenkwelle
  /-- Art. 2 Abs. 1 UAbs. 2, Art. 3 Nr. 10: Unvollständige Maschine. -/
  | unvollstaendigeMaschine
  /-- Kein in Art. 2 Abs. 1 genanntes Produkt (z. B. einfaches Werkzeug nach Art. 3 Nr. 2). -/
  | keinesDieserProdukte
deriving DecidableEq, Repr

/-- Gehört das Produkt zu den „Maschinen oder dazugehörigen Produkten“ (d. h. vollständige
    Konformitätspflichten Art. 10, CE-Kennzeichnung Art. 24, Konformitätsbewertung Art. 25),
    im Unterschied zu „unvollständigen Maschinen“ (Art. 11, Einbauerklärung Art. 22)? -/
def istMaschineOderDazugehoerigesProdukt : ProduktKategorieArt2 → Bool
  | .maschine _ | .auswechselbareAusruestung | .sicherheitsbauteil _
  | .lastaufnahmemittel | .kettenSeileGurte | .abnehmbareGelenkwelle => true
  | .unvollstaendigeMaschine | .keinesDieserProdukte => false

/-- Alle 17 Bereichsausnahmen des Art. 2 Abs. 2 Buchst. a–q samt den normierten Gegenausnahmen. -/
inductive AusschlussArt2Abs2 where
  | keiner
  /-- Buchst. a: Identisches Ersatzteil-Sicherheitsbauteil vom Originalhersteller geliefert. -/
  | a_identischesErsatzteilOriginalhersteller
  /-- Buchst. b: Spezielle Einrichtungen für Jahrmärkte oder Vergnügungsparks. -/
  | b_jahrmarktVergnuegungspark
  /-- Buchst. c: Kerntechnische Anlage — speziell für deren Verwendung konstruiert/verwendet mit
      Beeinträchtigung der kerntechnischen Sicherheit bei Verordnungsanwendung (`none` = fachliche
      Abgrenzung ungeklärt). -/
  | c_kerntechnischeSicherheit (speziellUndBeeintraechtigtSicherheit : Option Bool)
  /-- Buchst. d: Waffen einschließlich Feuerwaffen. -/
  | d_waffen
  /-- Buchst. e: Luft-, Wasser- und Schienenbeförderungsmittel (Ausnahme für darauf angebrachte Maschinen!). -/
  | e_befoerderungLuftWasserSchiene (aufBefoerderungsmittelAngebrachteMaschine : Bool)
  /-- Buchst. f: Luftfahrtprodukte unter VO (EU) 2018/1139, *sofern* diese die einschlägigen
      Anhang-III-Anforderungen abdeckt (`none` = fachliche Abdeckung ungeklärt). -/
  | f_luftfahrtVO2018_1139 (decktAnhangIIIAnforderungenAb : Option Bool)
  /-- Buchst. g: Kraftfahrzeuge/Anhänger unter VO (EU) 2018/858 (Ausnahme für darauf angebrachte Maschinen!). -/
  | g_kraftfahrzeugVO2018_858 (aufFahrzeugAngebrachteMaschine : Bool)
  /-- Buchst. h: Zwei-, drei- und vierrädrige Fahrzeuge unter VO (EU) Nr. 168/2013 (Ausnahme für darauf angebrachte Maschinen!). -/
  | h_fahrzeugVO168_2013 (aufFahrzeugAngebrachteMaschine : Bool)
  /-- Buchst. i: Land- und forstwirtschaftliche Zugmaschinen unter VO (EU) Nr. 167/2013 (Ausnahme für darauf angebrachte Maschinen!). -/
  | i_zugmaschineVO167_2013 (aufZugmaschineAngebrachteMaschine : Bool)
  /-- Buchst. j: Ausschließlich für sportliche Wettbewerbe bestimmte Kraftfahrzeuge. -/
  | j_sportwettbewerbKraftfahrzeug
  /-- Buchst. k: Seeschiffe, bewegliche Offshore-Anlagen und darauf installierte Maschinen. -/
  | k_seeschiffOffshoreAnlage
  /-- Buchst. l: Speziell für militärische Zwecke oder zur Aufrechterhaltung der öffentlichen
      Ordnung konstruiert und gebaut (`none` = unbestimmtes Zweckmerkmal ungeklärt). -/
  | l_militaerOeffentlicheOrdnung (speziellFuerMilitaerOderOeffentlicheOrdnung : Option Bool)
  /-- Buchst. m: Speziell für Forschungszwecke konstruiert/gebaut und zur vorübergehenden
      Verwendung in Laboratorien bestimmt (`none` = „speziell für Forschungszwecke“ ungeklärt). -/
  | m_forschungLaborVoruebergehend (speziellFuerForschungszweckeImLabor : Option Bool)
  /-- Buchst. n: Schachtförderanlagen. -/
  | n_schachtfoerderanlage
  /-- Buchst. o: Beförderung von Darstellern während künstlerischer Vorführungen. -/
  | o_buehnenbefoerderungDarsteller
  /-- Buchst. p Ziff. i: Haushaltsgeräte für den häuslichen Gebrauch unter LVD 2014/35/EU oder
      RED 2014/53/EU — **Rückausnahme**: elektrisch betriebene Möbel bleiben erfasst! -/
  | p_i_haushaltsgeraetLvdRed (unterLvdOderRed : Bool) (istElektrischBetriebenesMoebel : Bool)
  /-- Buchst. p Ziff. ii: Audio- und Videogeräte unter LVD oder RED. -/
  | p_ii_audioVideoLvdRed (unterLvdOderRed : Bool)
  /-- Buchst. p Ziff. iii: Informationstechnische Geräte unter LVD oder RED. -/
  | p_iii_itGeraetLvdRed (unterLvdOderRed : Bool)
  /-- Buchst. p Ziff. iv: Gewöhnliche Büromaschinen unter LVD oder RED — **Rückausnahme**:
      3D-Drucker / additive Fertigung bleiben erfasst! -/
  | p_iv_bueromaschineLvdRed (unterLvdOderRed : Bool) (istAdditiveFertigung3DDruck : Bool)
  /-- Buchst. p Ziff. v: Niederspannungsschalt- und -steuergeräte unter LVD oder RED. -/
  | p_v_niederspannungSchaltSteuerLvdRed (unterLvdOderRed : Bool)
  /-- Buchst. p Ziff. vi: Elektromotoren unter LVD oder RED. -/
  | p_vi_elektromotorLvdRed (unterLvdOderRed : Bool)
  /-- Buchst. q: Elektrische Hochspannungsausrüstungen (Schalt- und Steuergeräte oder Transformatoren). -/
  | q_hochspannungsausruestung
deriving DecidableEq, Repr

/-- Prüft, ob ein Ausschlussgrund nach Art. 2 Abs. 2 greift (`.ja` = ausgeschlossen,
    `.nein` = nicht ausgeschlossen, `.offen` = bedingter Ausschluss ungeklärt). -/
def istAusgeschlossenArt2Abs2 : AusschlussArt2Abs2 → Ergebnis
  | .keiner => .nein
  | .a_identischesErsatzteilOriginalhersteller
  | .b_jahrmarktVergnuegungspark
  | .d_waffen
  | .j_sportwettbewerbKraftfahrzeug
  | .k_seeschiffOffshoreAnlage
  | .n_schachtfoerderanlage
  | .o_buehnenbefoerderungDarsteller
  | .q_hochspannungsausruestung => .ja
  | .c_kerntechnischeSicherheit speziellUndBeeintraechtigt => vonOption speziellUndBeeintraechtigt
  | .e_befoerderungLuftWasserSchiene angebracht => vonBool (!angebracht)
  | .f_luftfahrtVO2018_1139 decktAb => vonOption decktAb
  | .g_kraftfahrzeugVO2018_858 angebracht => vonBool (!angebracht)
  | .h_fahrzeugVO168_2013 angebracht => vonBool (!angebracht)
  | .i_zugmaschineVO167_2013 angebracht => vonBool (!angebracht)
  | .l_militaerOeffentlicheOrdnung speziellMilitaer => vonOption speziellMilitaer
  | .m_forschungLaborVoruebergehend speziellForschung => vonOption speziellForschung
  | .p_i_haushaltsgeraetLvdRed unterLvdRed istMoebel => vonBool (unterLvdRed && !istMoebel)
  | .p_ii_audioVideoLvdRed unterLvdRed => vonBool unterLvdRed
  | .p_iii_itGeraetLvdRed unterLvdRed => vonBool unterLvdRed
  | .p_iv_bueromaschineLvdRed unterLvdRed ist3DDruck => vonBool (unterLvdRed && !ist3DDruck)
  | .p_v_niederspannungSchaltSteuerLvdRed unterLvdRed => vonBool unterLvdRed
  | .p_vi_elektromotorLvdRed unterLvdRed => vonBool unterLvdRed

/-- Sachverhalt zur Prüfung des sachlichen Anwendungsbereichs (Art. 1–2, Art. 9). -/
structure GeltungsSachverhaltMaschinen where
  /-- Produktkategorie nach Art. 2 Abs. 1. -/
  kategorie : ProduktKategorieArt2
  /-- Wird das Produkt auf dem Unionsmarkt bereitgestellt oder (bei Maschine/dazugehörigem Produkt)
      in der Union in Betrieb genommen (Art. 1, Art. 3 Nr. 11–13)? -/
  bereitgestelltOderInBetriebGenommenInUnion : Option Bool
  /-- Greift ein Ausschlussgrund nach Art. 2 Abs. 2 ein? -/
  ausschluss : AusschlussArt2Abs2
  /-- Art. 9 (lex specialis): Werden die betreffenden Anhang-III-Risiken vollständig durch
      spezifischere Harmonisierungsrechtsvorschriften der Union abgedeckt? (`some true` = verdrängt,
      `some false` = nicht verdrängt, `none` = fachliche Risikoabgrenzung offen). -/
  vollstaendigDurchSpezifischeresUnionsrechtAbgedecktArt9 : Option Bool
deriving DecidableEq, Repr

/-- Fällt das Produkt in den sachlichen Anwendungsbereich der Maschinenverordnung (Art. 1–2, Art. 9)? -/
def faelltInAnwendungsbereichArt2 (s : GeltungsSachverhaltMaschinen) : Ergebnis :=
  match s.kategorie with
  | .keinesDieserProdukte => .nein
  | _ =>
      let nichtAusgeschlossen := ergebnisNicht (istAusgeschlossenArt2Abs2 s.ausschluss)
      let nichtVerdraengtArt9 :=
        ergebnisNicht (vonOption s.vollstaendigDurchSpezifischeresUnionsrechtAbgedecktArt9)
      ergebnisUnd (vonOption s.bereitgestelltOderInBetriebGenommenInUnion)
        (ergebnisUnd nichtAusgeschlossen nichtVerdraengtArt9)

/-- Sachverhalt zur Legaldefinition der „wesentlichen Veränderung“ nach Art. 3 Nr. 16. -/
structure WesentlicheVeraenderungLageArt3Nr16 where
  /-- Betrifft die Veränderung eine Maschine oder ein dazugehöriges Produkt (nicht lediglich eine
      unvollständige Maschine)? -/
  istMaschineOderDazugehoerigesProdukt : Bool
  /-- Handelt es sich um eine physische oder digitale Veränderung *nach* Inverkehrbringen oder
      Inbetriebnahme? -/
  nachInverkehrbringenOderInbetriebnahme : Bool
  /-- War die Veränderung vom Hersteller vorgesehen oder geplant? (`some true` schließt Art. 3 Nr. 16 aus!) -/
  vomHerstellerVorgesehenOderGeplant : Option Bool
  /-- Beeinträchtigt die Veränderung die Sicherheit, indem eine neue Gefährdung entsteht oder sich
      ein bestehendes Risiko erhöht? -/
  neueGefaehrdungOderErhoehtesRisiko : Option Bool
  /-- Art. 3 Nr. 16 Buchst. a: Erfordert die Veränderung das Ergänzen trennender oder nichttrennender
      Schutzeinrichtungen, deren Einbindung eine Anpassung des bestehenden
      Sicherheitssteuerungssystems erforderlich macht? -/
  erfordertSchutzeinrichtungMitSteuerungsanpassung : Option Bool
  /-- Art. 3 Nr. 16 Buchst. b: Erfordert die Veränderung zusätzliche Schutzmaßnahmen zur
      Gewährleistung der Stabilität oder der Festigkeit? -/
  erfordertZusatzmassnahmenStabilitaetFestigkeit : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Nr. 16: Liegt eine „wesentliche Veränderung“ vor?
    Erfordert kumulativ: (1) Maschine oder dazugehöriges Produkt, (2) nach Inverkehrbringen oder
    Inbetriebnahme, (3) nicht vom Hersteller vorgesehen/geplant, (4) Sicherheitsbeeinträchtigung
    durch neue Gefährdung oder erhöhtes Risiko, sowie (5) Erforderlichkeit von Buchst. a *oder* b. -/
def istWesentlicheVeraenderungArt3Nr16 (v : WesentlicheVeraenderungLageArt3Nr16) : Ergebnis :=
  if !v.istMaschineOderDazugehoerigesProdukt || !v.nachInverkehrbringenOderInbetriebnahme then
    .nein
  else
    let nichtGeplant := ergebnisNicht (vonOption v.vomHerstellerVorgesehenOderGeplant)
    let risiko := vonOption v.neueGefaehrdungOderErhoehtesRisiko
    let schutzmassnahme :=
      ergebnisOder
        (vonOption v.erfordertSchutzeinrichtungMitSteuerungsanpassung)
        (vonOption v.erfordertZusatzmassnahmenStabilitaetFestigkeit)
    ergebnisUnd nichtGeplant (ergebnisUnd risiko schutzmassnahme)

/-! ## 3. Kategorien mit höherem Risikopotenzial: Art. 6 und Anhang I (Teil A vs. Teil B) -/

/-- Alle sechs Kategorien des Anhangs I Teil A (zwingende Einschaltung einer notifizierten Stelle
    nach Art. 25 Abs. 2; keine interne Fertigungskontrolle nach Modul A zulässig). -/
inductive AnhangITeilAKategorie where
  /-- Nr. 1: Abnehmbare Gelenkwellen einschließlich ihrer trennenden Schutzeinrichtungen. -/
  | nr1_abnehmbareGelenkwellenInklSchutz
  /-- Nr. 2: Trennende Schutzeinrichtungen für abnehmbare Gelenkwellen. -/
  | nr2_schutzFuerAbnehmbareGelenkwellen
  /-- Nr. 3: Hebebühnen für Fahrzeuge. -/
  | nr3_fahrzeughebebuehnen
  /-- Nr. 4: Tragbare Befestigungsgeräte mit Treibladung und andere Schussgeräte. -/
  | nr4_tragbareSchussgeraeteTreibladung
  /-- Nr. 5: Sicherheitsbauteile mit vollständig oder teilweise selbstentwickelndem Verhalten unter
      Verwendung von Ansätzen des maschinellen Lernens, die Sicherheitsfunktionen gewährleisten. -/
  | nr5_mlSicherheitsbauteilSelbstentwickelnd
  /-- Nr. 6: Maschinen mit eingebetteten Systemen mit vollständig oder teilweise selbstentwickelndem
      Verhalten unter Verwendung von Ansätzen des maschinellen Lernens für Sicherheitsfunktionen,
      sofern diese Systeme *nicht gesondert in Verkehr gebracht wurden* (nur in Bezug auf diese
      Systeme; vgl. ErwG 54). -/
  | nr6_maschineMitNichtGesondertemEingebettetemMLSystem
deriving DecidableEq, Repr

/-- Quantitativer Schwellenwert in Anhang I Teil B Nr. 9 (Metallkaltbearbeitungspressen):
    Hub von *mehr als* 6 mm (`hubMm > 6`). -/
def schwellePresseHubMm : Nat := 6

/-- Quantitativer Schwellenwert in Anhang I Teil B Nr. 9 (Metallkaltbearbeitungspressen):
    Geschwindigkeit von *mehr als* 30 mm/s (`geschwindigkeitMmProSek > 30`). -/
def schwellePresseGeschwindigkeitMmProSek : Nat := 30

/-- Quantitativer Schwellenwert in Anhang I Teil B Nr. 14 (Personenhebevorrichtungen):
    Vertikale Absturzhöhe von *mehr als* 3 m (`absturzhoeheCm > 300`). -/
def schwellePersonenhebenAbsturzhoeheCm : Nat := 300

/-- Die 19 Kategorien des Anhangs I Teil B (Art. 25 Abs. 3: Modul A nur bei vollständiger Einhaltung
    einschlägiger harmonisierter Normen oder gemeinsamer Spezifikationen, sonst notifizierte Stelle).
    Nr. 9 und Nr. 14 tragen ihre gesetzlichen Schwellenwerte als explizite Parameter. -/
inductive AnhangITeilBKategorie where
  | nr1_kreissaegenHolzFleisch
  | nr2_abrichthobelHandvorschub
  | nr3_hobelmaschineEinseitigHolz
  | nr4_bandsaegenHolzFleisch
  | nr5_kombinationHolzbearbeitung
  | nr6_mehrspindelZapfenfraesmaschine
  | nr7_senkrechteTischfraesmaschine
  | nr8_handkettensaegenHolz
  /-- Nr. 9: Metallkaltbearbeitungspressen mit Handbeschickung oder Handentnahme; Teil B gilt nur bei
      `hubMm > 6 ∧ geschwindigkeitMmProSek > 30`. -/
  | nr9_metallkaltbearbeitungspresse (hubMm : Nat) (geschwindigkeitMmProSek : Nat)
  | nr10_kunststoffspritzgiessmaschine
  | nr11_gummispritzgiessmaschine
  | nr12_unterTageLokomotivenSchreitausbau
  | nr13_hausmuellsammelwagenPressvorrichtung
  /-- Nr. 14: Geräte zum Heben von Personen (oder Personen und Gütern); Teil B gilt nur bei
      Absturzhöhe `> 3 m` (`absturzhoeheCm > 300`). -/
  | nr14_personenhebegeraet (absturzhoeheCm : Nat)
  | nr15_schutzeinrichtungenPersonendetektion
  | nr16_kraftbetriebeneBeweglicheTrennendeSchutzeinrichtung
  | nr17_logikeinheitenSicherheitsfunktionen
  | nr18_ueberrollschutzaufbauROPS
  | nr19_schutzaufbauHerabfallendeGegenstaendeFOPS
deriving DecidableEq, Repr

/-- Erfüllt eine Kategorie des Anhangs I Teil B tatsächlich die gesetzlichen Schwellenwerte
    (insbesondere Nr. 9: Hub `> 6 mm` UND Geschwindigkeit `> 30 mm/s`; Nr. 14: Absturzhöhe `> 3 m`)? -/
def anhangITeilBSchwelleErfuellt : AnhangITeilBKategorie → Bool
  | .nr9_metallkaltbearbeitungspresse hubMm geschwMmProSek =>
      hubMm > schwellePresseHubMm && geschwMmProSek > schwellePresseGeschwindigkeitMmProSek
  | .nr14_personenhebegeraet hoeheCm =>
      hoeheCm > schwellePersonenhebenAbsturzhoeheCm
  | _ => true

/-- Gesamteinstufung einer Maschine oder eines dazugehörigen Produkts in Anhang I. -/
inductive AnhangIKlassifikation where
  | nichtInAnhangI
  | teilA (kat : AnhangITeilAKategorie)
  | teilB (kat : AnhangITeilBKategorie)
deriving DecidableEq, Repr

/-- Effektive Anhang-I-Zuordnung unter Berücksichtigung der quantitativen Schwellen in Teil B
    Nr. 9 und Nr. 14 (unterschreitet eine Presse oder ein Hebegerät die Schwelle, fällt sie nicht
    unter Anhang I Teil B, sondern unter Art. 25 Abs. 4). -/
inductive AnhangIEffektiveStufe where
  | nichtInAnhangI
  | teilA
  | teilB
deriving DecidableEq, Repr

def effektiveAnhangIStufe : AnhangIKlassifikation → AnhangIEffektiveStufe
  | .nichtInAnhangI => .nichtInAnhangI
  | .teilA _ => .teilA
  | .teilB kat => if anhangITeilBSchwelleErfuellt kat then .teilB else .nichtInAnhangI

/-- Prüft anhand von Anhang I Teil A Nr. 5–6 sowie ErwG 54–55, ob eine software- oder KI-gestützte
    Sicherheitsfunktion unter Anhang I Teil A fällt:
    * Deterministische (nicht selbstentwickelnde / nicht ML-basierte) Software fällt **nicht** unter
      Teil A Nr. 5–6 (ErwG 55).
    * Ein ML-Sicherheitsbauteil, das gesondert in Verkehr gebracht wird → Teil A Nr. 5.
    * Eine Maschine mit eingebettetem ML-Sicherheitssystem: nur Teil A Nr. 6, wenn das System
      **nicht** bereits gesondert in Verkehr gebracht (und drittbewertet) wurde (ErwG 54). -/
def mlSicherheitsfunktionAnhangITeilA
    (selbstentwickelndMitML : Bool)
    (gewaehrleistetSicherheitsfunktion : Bool)
    (gesondertInVerkehrGebracht : Bool)
    (istGesamtmaschineMitEingebettetemSystem : Bool) : Option AnhangITeilAKategorie :=
  if !selbstentwickelndMitML || !gewaehrleistetSicherheitsfunktion then
    none
  else if !istGesamtmaschineMitEingebettetemSystem then
    if gesondertInVerkehrGebracht then some .nr5_mlSicherheitsbauteilSelbstentwickelnd else none
  else
    if !gesondertInVerkehrGebracht then some .nr6_maschineMitNichtGesondertemEingebettetemMLSystem
    else none

/-- Ergebnis der Kommissionsbewertung nach Art. 6 Abs. 7 für die Aufnahme einer Kategorie in
    Anhang I (delegierter Rechtsakt nach Art. 6 Abs. 2). -/
inductive AufnahmeErgebnisArt6Abs7 where
  | teilA
  | teilB
  | keineAufnahme
  | offen
deriving DecidableEq, Repr

/-- Bewertungsmerkmale der Kommission gemäß Art. 6 Abs. 7 UAbs. 1 Buchst. a–d und UAbs. 2. -/
structure KommissionsBewertungArt6Abs7 where
  /-- Ernste inhärente potenzielle Risikoqualität nach Art. 6 Abs. 4–5. -/
  ernstesInhaerentesPotenziellesRisiko : Option Bool
  /-- Buchst. a: Fehlen harmonisierter Normen oder gemeinsamer Spezifikationen. -/
  a_keineNormenOderSpezifikationen : Option Bool
  /-- Buchst. b: Wiederholte schwere oder tödliche Unfälle trotz Restrisiko-Schutzmaßnahmen. -/
  b_wiederholteSchwereUnfaelleRestrisiko : Option Bool
  /-- Buchst. c: Wiederholte unrechtmäßige Normenanwendung ohne Abhilfe durch Marktüberwachung. -/
  c_wiederholteUnrechtmaessigeNormanwendung : Option Bool
  /-- Buchst. d: Gewisses Maß an Ungewissheit bei Risikobeurteilungsmethoden für neue Technologien. -/
  d_ungewissheitRisikobeurteilungNeueTech : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 7: Einstufung einer Produktkategorie in Anhang I Teil A, Teil B oder keine Aufnahme. -/
def einstufungKommissionArt6Abs7 (k : KommissionsBewertungArt6Abs7) : AufnahmeErgebnisArt6Abs7 :=
  match k.ernstesInhaerentesPotenziellesRisiko with
  | some false => .keineAufnahme
  | none => .offen
  | some true =>
      let zusatzKriterium :=
        ergebnisOder (vonOption k.a_keineNormenOderSpezifikationen)
          (ergebnisOder (vonOption k.b_wiederholteSchwereUnfaelleRestrisiko)
            (ergebnisOder (vonOption k.c_wiederholteUnrechtmaessigeNormanwendung)
              (vonOption k.d_ungewissheitRisikobeurteilungNeueTech)))
      match zusatzKriterium with
      | .ja => .teilA
      | .nein => .teilB
      | .offen => .offen

/-! ## 4. Beidseitige Grenztheoreme und Nicht-Leerheits-Zeugen -/

/-! ### 4.1 Beidseitige Stichtagsgrenzen (Art. 51–54, Art. 6, Art. 8) -/

theorem grenze_inkrafttreten_vorher :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20230718
      .uebergangUndAusschussArt54c = .nein := rfl

theorem grenze_inkrafttreten_ab :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20230719
      .uebergangUndAusschussArt54c = .ja := rfl

theorem grenze_notifizierung_vorher :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20240119
      .notifizierungArt26Bis42 = .nein := rfl

theorem grenze_notifizierung_ab :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20240120
      .notifizierungArt26Bis42 = .ja := rfl

theorem grenze_delegation_vorher :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20240719
      .anhangIDelegationArt54d = .nein := rfl

theorem grenze_delegation_ab :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20240720
      .anhangIDelegationArt54d = .ja := rfl

theorem grenze_sanktionen_vorher :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20261019
      .sanktionenErlassArt50Abs1 = .nein := rfl

theorem grenze_sanktionen_ab :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20261020
      .sanktionenErlassArt50Abs1 = .ja := rfl

theorem grenze_vollanwendung_vorher :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20270119
      .allgemeineAnwendungArt54Abs2 = .nein ∧
    rl2006_42Aufgehoben 20270119 = false := ⟨rfl, rfl⟩

theorem grenze_vollanwendung_ab :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20270120
      .allgemeineAnwendungArt54Abs2 = .ja ∧
    rl2006_42Aufgehoben 20270120 = true := ⟨rfl, rfl⟩

/-- Nach Berichtigung `R(01)` gilt am ursprünglichen Erstfassungs-Stichtag `14. Januar 2027`
    noch die Richtlinie 2006/42/EG (sechstägige Verschiebung bis `20. Januar 2027`). -/
theorem berichtigung_r01_14_januar_2027_noch_altrecht :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20270114
      .allgemeineAnwendungArt54Abs2 = .nein ∧
    rl2006_42Aufgehoben 20270114 = false ∧
    bestandsschutzArt52Abs1 true 20270114 = true := ⟨rfl, rfl, rfl⟩

/-- Beidseitige Grenze für den Bestandsschutz nach Art. 52 Abs. 1 Satz 1 (`19. 1. 2027` vs. `20. 1. 2027`). -/
theorem grenze_bestandsschutz_art52 :
    bestandsschutzArt52Abs1 true 20270119 = true ∧
    bestandsschutzArt52Abs1 true 20270120 = false := ⟨rfl, rfl⟩

/-- Beidseitige Grenze für die Vorziehung von Kapitel VI auf Altprodukte ab `19. Juli 2023`
    (Art. 52 Abs. 1 Satz 2). -/
theorem grenze_kapitelVI_altprodukte_art52 :
    kapitelVIGiltFuerAltproduktArt52Abs1 20230718 20220501 = false ∧
    kapitelVIGiltFuerAltproduktArt52Abs1 20230719 20220501 = true := ⟨rfl, rfl⟩

/-- Beidseitige Grenze für Altbescheinigungen nach Art. 52 Abs. 2 (am Ablauftag noch gültig, am
    Folgetag abgelaufen). -/
theorem grenze_altbescheinigung_art52Abs2 :
    altBescheinigungGueltigArt52Abs2 true 20280630 20280630 = true ∧
    altBescheinigungGueltigArt52Abs2 true 20280701 20280630 = false := ⟨rfl, rfl⟩

/-- **Zeitliche Normkollision (`K`) in Art. 54 Abs. 3**: Am Fristtag `20. Juli 2024` (Art. 6
    Abs. 10 UAbs. 4), am Fristtag `20. Juli 2025` (Art. 6 Abs. 9) und am Fristtag `20. Oktober
    2026` (Art. 50 Abs. 2) sind die drei in Art. 54 Abs. 3 ausgelassenen Absätze nach dem strengen
    Wortlaut des Art. 54 Abs. 2 noch **nicht** anwendbar (`.nein`), nach der systematischen
    Lesart hingegen schon (`.ja`). -/
theorem art54_auslassungen_divergenz_an_fristtagen :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20240720
      .datenvorlageArt6Abs10 = .nein ∧
    regelungsblockAnwendbar .systematischTerminVorziehend .deWortlautAbStichtag none 20240720
      .datenvorlageArt6Abs10 = .ja ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20250720
      .mitgliedstaatenDatenArt6Abs9 = .nein ∧
    regelungsblockAnwendbar .systematischTerminVorziehend .deWortlautAbStichtag none 20250720
      .mitgliedstaatenDatenArt6Abs9 = .ja ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20261020
      .sanktionenMitteilungArt50Abs2 = .nein ∧
    regelungsblockAnwendbar .systematischTerminVorziehend .deWortlautAbStichtag none 20261020
      .sanktionenMitteilungArt50Abs2 = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Sprachfassungsabweichung (`S`) in Art. 8 Abs. 4 Satz 2** (DE „ab dem 2. August 2028“ / PL
    „od dnia“ vs. EN „by 2 August 2028“ / FR „le 2 août 2028 au plus tard“): Am `1. August 2028`
    (`20280801`) sperrt der deutsche Wortlaut einen bereits erlassenen delegierten KI-Rechtsakt
    (`.nein`), während die englische/französische Fassung dessen Geltung zulässt (`.ja`); ab
    `2. August 2028` stimmen beide Fassungen überein (`.ja` bei Erlass). -/
theorem art8_uabs4_sprachabweichung_20280801_vs_20280802 :
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag (some true) 20280801
      .kiDelegierteAkteArt8 = .nein ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .enFrWortlautSpaetestensBisStichtag (some true) 20280801
      .kiDelegierteAkteArt8 = .ja ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag (some true) 20280802
      .kiDelegierteAkteArt8 = .ja ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .enFrWortlautSpaetestensBisStichtag (some true) 20280802
      .kiDelegierteAkteArt8 = .ja :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Beidseitige Untergrenze für Art. 8 Abs. 3–4 (`20270119` vs. `20270120`) und Erlassvorbehalt
    ab `20280802`:**
    Obwohl die Befugnis zum *Erlass* delegierter KI-Rechtsakte nach Art. 47 Abs. 2 Satz 2 bereits ab
    `27. 7. 2026` besteht, gelten Art. 8 und Anhang III nach Art. 54 Abs. 2 frühestens ab dem
    `20. Januar 2027` (auch unter der EN/FR-Lesart). Ab `2. August 2028` setzt die Geltung unter
    beiden Lesarten voraus, dass tatsächlich ein delegierter Rechtsakt erlassen ist (`erlassen`). -/
theorem grenze_art8_abs4_vollanwendung_20270119_vs_20270120 :
    regelungsblockAnwendbar .strengerWortlautArt54 .enFrWortlautSpaetestensBisStichtag (some true) 20261101
      .kiDelegierteAkteArt8 = .nein ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .enFrWortlautSpaetestensBisStichtag (some true) 20270119
      .kiDelegierteAkteArt8 = .nein ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .enFrWortlautSpaetestensBisStichtag (some true) 20270120
      .kiDelegierteAkteArt8 = .ja ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag (some true) 20270120
      .kiDelegierteAkteArt8 = .nein ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag (some false) 20280802
      .kiDelegierteAkteArt8 = .nein ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .enFrWortlautSpaetestensBisStichtag (some false) 20280802
      .kiDelegierteAkteArt8 = .nein ∧
    regelungsblockAnwendbar .strengerWortlautArt54 .deWortlautAbStichtag none 20280802
      .kiDelegierteAkteArt8 = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-! ### 4.2 Anwendungsbereich, Rückausnahmen und wesentliche Veränderung (Art. 2–3, Art. 9) -/

/-- Beispiel: E-Bike ohne EU-Typgenehmigung nach VO 168/2013 fällt als Maschine in den
    Anwendungsbereich (Art. 2 Abs. 1, ErwG 17). -/
def beispielEBikeOhneTypgenehmigung : GeltungsSachverhaltMaschinen where
  kategorie := .maschine .angetriebeneGesamtheit
  bereitgestelltOderInBetriebGenommenInUnion := some true
  ausschluss := .keiner
  vollstaendigDurchSpezifischeresUnionsrechtAbgedecktArt9 := some false

theorem beispiel_ebike_erfasst :
    faelltInAnwendungsbereichArt2 beispielEBikeOhneTypgenehmigung = .ja := rfl

/-- Gegenausnahmen in Art. 2 Abs. 2 Buchst. p: Gewöhnliches Haushaltsgerät (LVD/RED) ist
    ausgeschlossen, **elektrisch betriebenes Möbel** (Ziff. i) und **3D-Drucker** (Ziff. iv)
    hingegen bleiben im Anwendungsbereich der Maschinenverordnung! -/
theorem art2_abs2_p_rueckausnahmen_moebel_und_3ddruck :
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .p_i_haushaltsgeraetLvdRed true false, some false⟩ = .nein ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .p_i_haushaltsgeraetLvdRed true true, some false⟩ = .ja ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .p_iv_bueromaschineLvdRed true false, some false⟩ = .nein ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .p_iv_bueromaschineLvdRed true true, some false⟩ = .ja :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Gegenausnahme in Art. 2 Abs. 2 Buchst. g: Kraftfahrzeug unter VO (EU) 2018/858 ist
    ausgeschlossen, der darauf montierte Ladekran (auf dem Fahrzeug angebrachte Maschine) hingegen
    fällt in die Maschinenverordnung. -/
theorem art2_abs2_g_ladekran_auf_lkw :
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .g_kraftfahrzeugVO2018_858 false, some false⟩ = .nein ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .g_kraftfahrzeugVO2018_858 true, some false⟩ = .ja :=
  ⟨rfl, rfl⟩

/-- Eigenständige Sicherheitssoftware (Art. 3 Nr. 3) und Maschine ohne aufgespielte Software
    (Art. 3 Nr. 1 Buchst. f) fallen in den Anwendungsbereich; bei ungeklärter Art.-9-Abdeckung
    bleibt das Ergebnis ehrlich `.offen`. -/
theorem art2_software_und_ehrliches_offen :
    faelltInAnwendungsbereichArt2
      ⟨.sicherheitsbauteil true, some true, .keiner, some false⟩ = .ja ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .nurSoftwareAufspielenFehlt, some true, .keiner, some false⟩ = .ja ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .keiner, none⟩ = .offen :=
  ⟨rfl, rfl, rfl⟩

/-- Ehrliche `.offen`-Modellierung der unbestimmten Zweck- und Sicherheitsmerkmale in Art. 2
    Abs. 2 Buchst. c (kerntechnische Sicherheit), Buchst. l (militärische Zwecke / öffentliche
    Ordnung) und Buchst. m („speziell für Forschungszwecke“ zur vorübergehenden Verwendung in
    Laboratorien). -/
theorem art2_abs2_clm_ehrliches_offen :
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .c_kerntechnischeSicherheit (some true), some false⟩ = .nein ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .c_kerntechnischeSicherheit none, some false⟩ = .offen ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .l_militaerOeffentlicheOrdnung (some false), some false⟩ = .ja ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .l_militaerOeffentlicheOrdnung none, some false⟩ = .offen ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .m_forschungLaborVoruebergehend (some true), some false⟩ = .nein ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .m_forschungLaborVoruebergehend (some false), some false⟩ = .ja ∧
    faelltInAnwendungsbereichArt2
      ⟨.maschine .angetriebeneGesamtheit, some true, .m_forschungLaborVoruebergehend none, some false⟩ = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Wesentliche Veränderung (Art. 3 Nr. 16): Positivfall (Steuerungsanpassung erforderlich),
    Negativfall (vom Hersteller vorgesehenes Software-Update) und offener Fall. -/
theorem art3_nr16_zeugen :
    istWesentlicheVeraenderungArt3Nr16
      ⟨true, true, some false, some true, some true, some false⟩ = .ja ∧
    istWesentlicheVeraenderungArt3Nr16
      ⟨true, true, some true, some true, some true, some false⟩ = .nein ∧
    istWesentlicheVeraenderungArt3Nr16
      ⟨true, true, some false, some true, some false, some false⟩ = .nein ∧
    istWesentlicheVeraenderungArt3Nr16
      ⟨true, true, some false, none, some true, some false⟩ = .offen :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ### 4.3 Beidseitige quantitative Grenzen in Anhang I Teil B und ML-Abgrenzung in Teil A -/

/-- **Beidseitige Schwellenwertgrenze Anhang I Teil B Nr. 9** (Metallkaltbearbeitungspressen:
    Hub `> 6 mm` UND Geschwindigkeit `> 30 mm/s`): Sowohl `(6, 31)` als auch `(7, 30)` liegen
    außerhalb von Teil B; erst `(7, 31)` überschreitet beide Schwellen. -/
theorem grenze_anhangI_teilB_nr9_pressen :
    effektiveAnhangIStufe (.teilB (.nr9_metallkaltbearbeitungspresse 6 31)) = .nichtInAnhangI ∧
    effektiveAnhangIStufe (.teilB (.nr9_metallkaltbearbeitungspresse 7 30)) = .nichtInAnhangI ∧
    effektiveAnhangIStufe (.teilB (.nr9_metallkaltbearbeitungspresse 7 31)) = .teilB :=
  ⟨rfl, rfl, rfl⟩

/-- **Beidseitige Schwellenwertgrenze Anhang I Teil B Nr. 14** (Personenhebevorrichtungen:
    vertikale Absturzhöhe `> 3 m` = `> 300 cm`): Exakt `300 cm` liegt noch außerhalb, `301 cm`
    löst Anhang I Teil B aus. -/
theorem grenze_anhangI_teilB_nr14_personenheben :
    effektiveAnhangIStufe (.teilB (.nr14_personenhebegeraet 300)) = .nichtInAnhangI ∧
    effektiveAnhangIStufe (.teilB (.nr14_personenhebegeraet 301)) = .teilB :=
  ⟨rfl, rfl⟩

/-- Anhang I Teil A Nr. 5–6 i. V. m. ErwG 54–55:
    (1) Deterministische Sicherheitssoftware ohne ML fällt nicht unter Teil A;
    (2) gesondert in Verkehr gebrachtes ML-Sicherheitsbauteil → Teil A Nr. 5;
    (3) Maschine mit nicht gesondert in Verkehr gebrachtem ML-System → Teil A Nr. 6;
    (4) Maschine mit bereits gesondert in Verkehr gebrachtem (drittbewertetem) ML-Bauteil →
        keine erneute Teil-A-Nr.-6-Pflicht (ErwG 54). -/
theorem anhangI_teilA_ml_abgrenzung :
    mlSicherheitsfunktionAnhangITeilA false true true false = none ∧
    mlSicherheitsfunktionAnhangITeilA true true true false =
      some .nr5_mlSicherheitsbauteilSelbstentwickelnd ∧
    mlSicherheitsfunktionAnhangITeilA true true false true =
      some .nr6_maschineMitNichtGesondertemEingebettetemMLSystem ∧
    mlSicherheitsfunktionAnhangITeilA true true true true = none :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Nicht-Leerheits-Zeugen für Art. 6 Abs. 7 (Teil A vs. Teil B vs. keine Aufnahme vs. offen). -/
theorem art6_abs7_zeugen :
    einstufungKommissionArt6Abs7 ⟨some true, some true, some false, some false, some false⟩ = .teilA ∧
    einstufungKommissionArt6Abs7 ⟨some true, some false, some false, some false, some false⟩ = .teilB ∧
    einstufungKommissionArt6Abs7 ⟨some false, some true, some true, some true, some true⟩ = .keineAufnahme ∧
    einstufungKommissionArt6Abs7 ⟨some true, none, some false, some false, some false⟩ = .offen :=
  ⟨rfl, rfl, rfl, rfl⟩

end EuLawLean.Maschinen
