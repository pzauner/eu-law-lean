import EuLawLean.AIAct.GeltungUndVerbote

/-!
# AI Act: Hochrisiko-Einstufung und GPAI-Modelle (Art. 6, Art. 51 bis 55, Art. 111 Abs. 3, Anhänge I, III, XIII VO (EU) 2024/1689)

Rechtsakt: Verordnung (EU) 2024/1689 über künstliche Intelligenz (KI-VO / AI Act),
konsolidierte Fassung vom 27. 7. 2026 (geändert durch Verordnung (EU) 2026/1744, ABl. L 1744
vom 24. 7. 2026; CELEX `02024R1689-20260727`).

Modelliert:
* **Art. 6 Abs. 1, 1a, 1b und 1c i. V. m. Anhang I** (ab 2. 8. 2028 nach Art. 113 Abs. 3 Buchst. c
  Ziff. ii): Hochrisiko-Einstufung über die Produkt- und Sicherheitsbauteil-Schiene einschließlich
  der durch VO (EU) 2026/1744 eingefügten Präzisierungen für nicht sicherheitsrelevante Funktionen
  (Abs. 1a), Gesundheits- und Sicherheitsgefährdung bei Ausfall (Abs. 1b) sowie Drittprüfungen
  allein wegen Nicht-Sicherheitsrisiken wie Funkfrequenzen oder EMV (Abs. 1c).
* **Art. 6 Abs. 2, 3 und 4 i. V. m. Anhang III** (ab 2. 12. 2027 nach Art. 113 Abs. 3 Buchst. c
  Ziff. i): Hochrisiko-Einstufung über die acht Bereiche des Anhangs III (mit expliziter
  Anwendungsfall-Prüfung und gesondertem Zulässigkeitsvorbehalt nach Unions- oder nationalem Recht für
  Nr. 1, 6 und 7) sowie die Ausnahme des Art. 6 Abs. 3 bei fehlendem erheblichem Risiko
  (Buchst. a bis d) samt der zwingenden Profiling-Rückausnahme nach Art. 6 Abs. 3 UAbs. 3
  („immer dann als hochriskant“) und Dokumentations- und Registrierungspflicht nach Abs. 4.
* **Art. 51 Abs. 1 und 2, Art. 52 Abs. 1 bis 4 und Anhang XIII** (ab 2. 8. 2025 nach Art. 113
  Abs. 3 Buchst. b): Einstufung von KI-Modellen mit allgemeinem Verwendungszweck (GPAI) mit
  systemischem Risiko anhand von Fähigkeiten mit hohem Wirkungsgrad (Art. 51 Abs. 1 Buchst. a),
  der Rechenleistungsschwelle `> 10^25` FLOPs (Art. 51 Abs. 2; im Plaintext-Auszug als `1025`
  dargestellt), der unverzüglichen Zwei-Wochen-Meldefrist (Art. 52 Abs. 1), der
  Widerlegungsmöglichkeit durch begründete Argumente und Kommissionsentscheidung (Art. 52 Abs. 2
  und 3), der Kommissionsbenennung nach Anhang XIII (Art. 51 Abs. 1 Buchst. b, Art. 52 Abs. 4
  UAbs. 1) einschließlich der Binnenmarktschwelle von mindestens 10 000 registrierten gewerblichen
  Nutzern in der Union (Anhang XIII Buchst. f).
* **Art. 53 Abs. 1 und 2, Art. 54 Abs. 1 und 6, Art. 55 Abs. 1 sowie Art. 111 Abs. 3**: Pflichten
  für Anbieter von GPAI-Modellen (technische Dokumentation, Informationen für nachgelagerte
  Anbieter, Urheberrechtsstrategie einschl. TDM-Vorbehalt nach Art. 4 Abs. 3 RL (EU) 2019/790,
  Trainingsdaten-Zusammenfassung, Bevollmächtigter bei Drittlandsanbietern), Übergangsfrist bis
  zum 2. August 2027 für vor dem 2. August 2025 in Verkehr gebrachte GPAI-Modelle (Art. 111 Abs. 3),
  Zusatzpflichten bei systemischem Risiko (Art. 55 Abs. 1) und die Open-Source-Teilausnahme
  (Art. 53 Abs. 2, Art. 54 Abs. 6: nur für Dokumentation, nachgelagerte Infos und Bevollmächtigten;
  nie für Urheberrechtsstrategie oder Trainingsdaten-Zusammenfassung und nie bei systemischem
  Risiko).

Lesarten:
* `LesartArt6Abs3` zum Verhältnis von Art. 6 Abs. 3 UAbs. 1 („kein erhebliches Risiko“) und
  UAbs. 2 („Unterabsatz 1 gilt, wenn eine der folgenden Bedingungen erfüllt ist“):
  `kumulativ` verlangt neben einem der Buchstaben a bis d die eigenständige Feststellung, dass
  kein erhebliches Risiko besteht (sonst `.offen`); `konkretisierung` versteht die Buchstaben a
  bis d als abschließende Konkretisierung der Risikofreiheit (vorbehaltlich UAbs. 3 Profiling).

Nicht modelliert:
* Einzelne materiell-rechtliche Hochrisiko-Pflichten in Kapitel III Abschnitt 2 und 3
  (Art. 8 bis 27, etwa Risikomanagement, Daten-Governance, menschliche Aufsicht,
  Konformitätsbewertung), Übergangsregeln des Art. 111 Abs. 1 und 2 (Groß-IT-Systeme und
  bestehende Hochrisiko-KI-Systeme; Art. 111 Abs. 4 ist in `TransparenzUndSanktionen` modelliert)
  sowie sektorspezifische Teilgeltung für Anhang I Abschnitt B nach Art. 2 Abs. 2.
* Verfahren zur Neubewertung einer Kommissionsausweisung auf Antrag des Anbieters frühestens
  sechs Monate nach der Ausweisung (Art. 52 Abs. 5) sowie die Veröffentlichung der Liste nach
  Art. 52 Abs. 6.
* Künftige Änderungen der Anhänge I, III oder XIII oder der Rechenleistungsschwelle durch
  delegierte Rechtsakte (Art. 6 Abs. 6 bis 7, Art. 7, Art. 51 Abs. 3, Art. 52 Abs. 4 UAbs. 2).
* Inhaltliche Bemessung der technischen Dokumentation (Anhänge IV, XI, XII) und Praxisleitfäden
  nach Art. 56 sowie konkrete Bewertungsmaßstäbe für „Fähigkeiten mit hohem Wirkungsgrad“
  außerhalb der 10^25-FLOPs-Vermutung (Art. 51 Abs. 1 Buchst. a ohne Abs. 2; wird als `Ergebnis`
  mit Standardwert `.offen` übergeben).
-/

namespace EuLawLean.AIAct

open EuLawLean

/-! ## Wörtliche Zitate (Art. 6, Art. 51 bis 55, Art. 111 Abs. 3, Anhänge III und XIII) -/

def art6_1 : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 1"
  "Ungeachtet dessen, ob ein KI-System unabhängig von den unter den Buchstaben a und b genannten \
  Produkten in Verkehr gebracht oder in Betrieb genommen wird, gilt es als Hochrisiko-KI-System, \
  wenn die beiden folgenden Bedingungen erfüllt sind:"

def art6_1_a : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 1 Buchst. a"
  "das KI-System soll als Sicherheitsbauteil eines unter die in Anhang I aufgeführten \
  Harmonisierungsrechtsvorschriften der Union fallenden Produkts verwendet werden oder das \
  KI-System ist selbst ein solches Produkt;"

def art6_1_b : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 1 Buchst. b"
  "das Produkt, dessen Sicherheitsbauteil gemäß Buchstabe a das KI-System ist, oder das KI-System \
  selbst als Produkt muss einer Konformitätsbewertung durch Dritte im Hinblick auf das \
  Inverkehrbringen oder die Inbetriebnahme dieses Produkts gemäß den in Anhang I aufgeführten \
  Harmonisierungsrechtsvorschriften der Union unterzogen werden."

def art6_1a : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 1a"
  "Für die Zwecke dieser Verordnung, einschließlich des Absatzes 1 dieses Artikels, gelten \
  KI-Systeme, die ausschließlich für nicht sicherheitsrelevante Aspekte der Nutzerunterstützung, \
  Leistungsoptimierung, Leistungseffizienz, Automatisierung oder Benutzerfreundlichkeit oder \
  Qualitätskontrolle verwendet werden, nicht als Sicherheitsbauteile."

def art6_1b : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 1b"
  "Ungeachtet des Absatzes 1a gelten KI-Systeme, deren Ausfall oder Fehlfunktion Gesundheit und \
  Sicherheit gefährden würde, als Sicherheitsbauteile."

def art6_1c : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 1c"
  "Ein Produkt, das ausschließlich aufgrund anderer Risiken als Risiken für Gesundheit und \
  Sicherheit einer Konformitätsbewertung durch Dritte unterzogen werden muss, insbesondere \
  aufgrund von Risiken im Zusammenhang mit der Verbreitung von Funkfrequenzen oder \
  elektromagnetischen Interferenzen, die Gesundheit und Sicherheit nicht beeinträchtigen, gilt \
  nicht als Produkt, das die Bedingung in Absatz 1 Buchstabe b erfüllt."

def art6_2 : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 2"
  "Zusätzlich zu den in Absatz 1 genannten Hochrisiko-KI-Systemen gelten die in Anhang III \
  genannten KI-Systeme als hochriskant."

def art6_3_uabs1 : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 3 UAbs. 1"
  "Abweichend von Absatz 2 gilt ein in Anhang III genanntes KI-System nicht als hochriskant, wenn \
  es kein erhebliches Risiko der Beeinträchtigung in Bezug auf die Gesundheit, Sicherheit oder \
  Grundrechte natürlicher Personen birgt, indem es unter anderem nicht das Ergebnis der \
  Entscheidungsfindung wesentlich beeinflusst."

def art6_3_a : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 3 UAbs. 2 Buchst. a"
  "das KI-System ist dazu bestimmt, eine eng gefasste Verfahrensaufgabe durchzuführen;"

def art6_3_b : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 3 UAbs. 2 Buchst. b"
  "das KI-System ist dazu bestimmt, das Ergebnis einer zuvor abgeschlossenen menschlichen Tätigkeit \
  zu verbessern;"

def art6_3_c : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 3 UAbs. 2 Buchst. c"
  "das KI-System ist dazu bestimmt, Entscheidungsmuster oder Abweichungen von früheren \
  Entscheidungsmustern zu erkennen, und ist nicht dazu gedacht, die zuvor abgeschlossene \
  menschliche Bewertung ohne eine angemessene menschliche Überprüfung zu ersetzen oder zu \
  beeinflussen; oder"

def art6_3_d : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 3 UAbs. 2 Buchst. d"
  "das KI-System ist dazu bestimmt, eine vorbereitende Aufgabe für eine Bewertung durchzuführen, \
  die für die Zwecke der in Anhang III aufgeführten Anwendungsfälle relevant ist."

def art6_3_profiling : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 3 UAbs. 3"
  "Ungeachtet des Unterabsatzes 1 gilt ein in Anhang III aufgeführtes KI-System immer dann als \
  hochriskant, wenn es ein Profiling natürlicher Personen vornimmt."

def art6_4 : Zitat := zitat "02024R1689-20260727" "Art. 6 Abs. 4"
  "Ein Anbieter, der der Auffassung ist, dass ein in Anhang III aufgeführtes KI-System nicht \
  hochriskant ist, dokumentiert seine Bewertung, bevor dieses System in Verkehr gebracht oder in \
  Betrieb genommen wird. Dieser Anbieter unterliegt der Registrierungspflicht gemäß Artikel 49 \
  Absatz 2. Auf Verlangen der zuständigen nationalen Behörden legt der Anbieter die Dokumentation \
  der Bewertung vor."

def anhang3_kopf : Zitat := zitat "02024R1689-20260727" "Anhang III"
  "Als Hochrisiko-KI-Systeme gemäß Artikel 6 Absatz 2 gelten die in folgenden Bereichen aufgeführten \
  KI-Systeme:"

def anhang3_nr1_vorbehalt : Zitat := zitat "02024R1689-20260727" "Anhang III Nr. 1"
  "Biometrie, soweit ihr Einsatz nach einschlägigem Unionsrecht oder nationalem Recht zugelassen ist:"

def art51_1 : Zitat := zitat "02024R1689-20260727" "Art. 51 Abs. 1"
  "Ein KI-Modell mit allgemeinem Verwendungszweck wird als KI-Modell mit allgemeinem \
  Verwendungszweck mit systemischem Risiko eingestuft, wenn eine der folgenden Bedingungen erfüllt \
  ist:"

def art51_1_a : Zitat := zitat "02024R1689-20260727" "Art. 51 Abs. 1 Buchst. a"
  "Es verfügt über Fähigkeiten mit hohem Wirkungsgrad, die mithilfe geeigneter technischer \
  Instrumente und Methoden, einschließlich Indikatoren und Benchmarks, bewertet werden;"

def art51_1_b : Zitat := zitat "02024R1689-20260727" "Art. 51 Abs. 1 Buchst. b"
  "einem unter Berücksichtigung der in Anhang XIII festgelegten Kriterien von der Kommission von \
  Amts wegen oder aufgrund einer qualifizierten Warnung des wissenschaftlichen Gremiums getroffenen \
  Entscheidung zufolge verfügt es über Fähigkeiten oder eine Wirkung, die denen gemäß Buchstabe a \
  entsprechen."

/-- Hinweis: Im XHTML-Auszug wird hochgestelltes `10²⁵` als `1025` extrahiert. -/
def art51_2 : Zitat := zitat "02024R1689-20260727" "Art. 51 Abs. 2"
  "Bei einem KI-Modell mit allgemeinem Verwendungszweck wird angenommen, dass es über Fähigkeiten \
  mit hohem Wirkungsgrad gemäß Absatz 1 Buchstabe a verfügt, wenn die kumulierte Menge der für \
  sein Training verwendeten Berechnungen, gemessen in Gleitkommaoperationen, mehr als 1025 beträgt."

def art52_1 : Zitat := zitat "02024R1689-20260727" "Art. 52 Abs. 1 Satz 1"
  "Erfüllt ein KI-Modell mit allgemeinem Verwendungszweck die Bedingung gemäß Artikel 51 Absatz 1 \
  Buchstabe a, so teilt der betreffende Anbieter dies der Kommission unverzüglich, in jedem Fall \
  jedoch innerhalb von zwei Wochen, nachdem diese Bedingung erfüllt ist oder bekannt wird, dass \
  sie erfüllt wird, mit."

def art52_2 : Zitat := zitat "02024R1689-20260727" "Art. 52 Abs. 2"
  "Der Anbieter eines KI-Modells mit allgemeinem Verwendungszweck, das die in Artikel 51 Absatz 1 \
  Buchstabe a genannte Bedingung erfüllt, kann in seiner Mitteilung hinreichend begründete \
  Argumente vorbringen, um nachzuweisen, dass das KI-Modell mit allgemeinem Verwendungszweck, \
  obwohl es diese Bedingung erfüllt, aufgrund seiner besonderen Merkmale außerordentlicherweise \
  keine systemischen Risiken birgt und daher nicht als KI-Modell mit allgemeinem Verwendungszweck \
  mit systemischem Risiko eingestuft werden sollte."

def art52_3 : Zitat := zitat "02024R1689-20260727" "Art. 52 Abs. 3"
  "Gelangt die Kommission zu dem Schluss, dass die gemäß Absatz 2 vorgebrachten Argumente nicht \
  hinreichend begründet sind, und konnte der betreffende Anbieter nicht nachweisen, dass das \
  KI-Modell mit allgemeinem Verwendungszweck aufgrund seiner besonderen Merkmale keine systemischen \
  Risiken aufweist, weist sie diese Argumente zurück, und das KI-Modell mit allgemeinem \
  Verwendungszweck gilt als KI-Modell mit allgemeiner Zweckbestimmung mit systemischem Risiko."

def art52_4_uabs1 : Zitat := zitat "02024R1689-20260727" "Art. 52 Abs. 4 UAbs. 1"
  "Die Kommission kann ein KI-Modell mit allgemeinem Verwendungszweck von Amts wegen oder aufgrund \
  einer qualifizierten Warnung des wissenschaftlichen Gremiums gemäß Artikel 90 Absatz 1 Buchstabe a \
  auf der Grundlage der in Anhang XIII festgelegten Kriterien als KI-Modell mit systemischen \
  Risiken ausweisen."

def art53_1_a : Zitat := zitat "02024R1689-20260727" "Art. 53 Abs. 1 Buchst. a"
  "erstellen und aktualisieren die technische Dokumentation des Modells, einschließlich seines \
  Trainings- und Testverfahrens und der Ergebnisse seiner Bewertung, die mindestens die in \
  Anhang XI aufgeführten Informationen enthält, damit sie dem Büro für Künstliche Intelligenz und \
  den zuständigen nationalen Behörden auf Anfrage zur Verfügung gestellt werden kann;"

def art53_1_b : Zitat := zitat "02024R1689-20260727" "Art. 53 Abs. 1 Buchst. b"
  "erstellen und aktualisieren Informationen und die Dokumentation und stellen sie Anbietern von \
  KI-Systemen zur Verfügung, die beabsichtigen, das KI-Modell mit allgemeinem Verwendungszweck in \
  ihre KI-Systeme zu integrieren."

def art53_1_c : Zitat := zitat "02024R1689-20260727" "Art. 53 Abs. 1 Buchst. c"
  "bringen eine Strategie zur Einhaltung des Urheberrechts der Union und damit zusammenhängender \
  Rechte und insbesondere zur Ermittlung und Einhaltung eines gemäß Artikel 4 Absatz 3 der \
  Richtlinie (EU) 2019/790 geltend gemachten Rechtsvorbehalts, auch durch modernste Technologien, \
  auf den Weg;"

def art53_1_d : Zitat := zitat "02024R1689-20260727" "Art. 53 Abs. 1 Buchst. d"
  "erstellen und veröffentlichen eine hinreichend detaillierte Zusammenfassung der für das Training \
  des KI-Modells mit allgemeinem Verwendungszweck verwendeten Inhalte nach einer vom Büro für \
  Künstliche Intelligenz bereitgestellten Vorlage."

def art53_2 : Zitat := zitat "02024R1689-20260727" "Art. 53 Abs. 2"
  "Die Pflichten gemäß Absatz 1 Buchstaben a und b gelten nicht für Anbieter von KI-Modellen, die \
  im Rahmen einer freien und quelloffenen Lizenz bereitgestellt werden, die den Zugang, die \
  Nutzung, die Änderung und die Verbreitung des Modells ermöglicht und deren Parameter, \
  einschließlich Gewichte, Informationen über die Modellarchitektur und Informationen über die \
  Modellnutzung, öffentlich zugänglich gemacht werden. Diese Ausnahme gilt nicht für KI-Modellen \
  mit allgemeinem Verwendungszweck mit systemischen Risiken."

def art54_1 : Zitat := zitat "02024R1689-20260727" "Art. 54 Abs. 1"
  "Anbieter, die in Drittländern niedergelassen sind, benennen vor dem Inverkehrbringen eines \
  KI-Modells mit allgemeinem Verwendungszweck auf dem Unionsmarkt schriftlich einen in der Union \
  niedergelassenen Bevollmächtigten."

def art54_6 : Zitat := zitat "02024R1689-20260727" "Art. 54 Abs. 6"
  "Die Pflicht gemäß diesem Artikel gilt nicht für Anbieter von KI-Modellen, die im Rahmen einer \
  freien und quelloffenen Lizenz bereitgestellt werden, die den Zugang, die Nutzung, die Änderung \
  und die Verbreitung des Modells ermöglicht und deren Parameter, einschließlich Gewichte, \
  Informationen über die Modellarchitektur und Informationen über die Modellnutzung, öffentlich \
  zugänglich gemacht werden, es sei denn, die KI-Modelle mit allgemeinem Verwendungszweck bergen \
  systemische Risiken."

def art55_1 : Zitat := zitat "02024R1689-20260727" "Art. 55 Abs. 1"
  "Zusätzlich zu den in den Artikeln 53 und 54 aufgeführten Pflichten müssen Anbieter von \
  KI-Modellen mit allgemeinem Verwendungszweck mit systemischem Risiko"

def art55_1_a : Zitat := zitat "02024R1689-20260727" "Art. 55 Abs. 1 Buchst. a"
  "eine Modellbewertung mit standardisierten Protokollen und Instrumenten, die dem Stand der \
  Technik entsprechen, durchführen, wozu auch die Durchführung und Dokumentation von Angriffstests \
  beim Modell gehören, um systemische Risiken zu ermitteln und zu mindern,"

def art55_1_b : Zitat := zitat "02024R1689-20260727" "Art. 55 Abs. 1 Buchst. b"
  "mögliche systemische Risiken auf Unionsebene — einschließlich ihrer Ursachen —, die sich aus \
  der Entwicklung, dem Inverkehrbringen oder der Verwendung von KI-Modellen mit allgemeinem \
  Verwendungszweck mit systemischem Risiko ergeben können, bewerten und mindern,"

def art55_1_c : Zitat := zitat "02024R1689-20260727" "Art. 55 Abs. 1 Buchst. c"
  "einschlägige Informationen über schwerwiegende Vorfälle und mögliche Abhilfemaßnahmen erfassen \
  und dokumentieren und das Büro für Künstliche Intelligenz und gegebenenfalls die zuständigen \
  nationalen Behörden unverzüglich darüber unterrichten,"

def art55_1_d : Zitat := zitat "02024R1689-20260727" "Art. 55 Abs. 1 Buchst. d"
  "ein angemessenes Maß an Cybersicherheit für die KI-Modelle mit allgemeinem Verwendungszweck mit \
  systemischem Risiko und die physische Infrastruktur des Modells gewährleisten."

def art111_3 : Zitat := zitat "02024R1689-20260727" "Art. 111 Abs. 3"
  "Anbieter von KI-Modellen mit allgemeinem Verwendungszweck, die vor dem 2. August 2025 in \
  Verkehr gebracht wurden, treffen die erforderlichen Maßnahmen für die Erfüllung der in dieser \
  Verordnung festgelegten Pflichten bis zum 2. August 2027."

def anhang13_f : Zitat := zitat "02024R1689-20260727" "Anhang XIII Buchst. f"
  "ob es aufgrund seiner Reichweite große Auswirkungen auf den Binnenmarkt hat — davon wird \
  ausgegangen, wenn es mindestens 10 000 in der Union niedergelassenen registrierten gewerblichen \
  Nutzern zur Verfügung gestellt wurde;"

/-! ## Art. 6 Abs. 1, 1a, 1b und 1c: Hochrisiko-Schiene 1 (Produktsicherheit / Anhang I) -/

/-- Abschnitt des Anhangs I, unter den ein Produkt fällt. -/
inductive AnhangIAbschnitt where
  | keiner
  /-- Abschnitt A: Harmonisierungsrechtsvorschriften nach dem neuen Rechtsrahmen (z. B. Spielzeug,
      Medizinprodukte, Maschinen, Aufzüge). -/
  | abschnittA
  /-- Abschnitt B: Sonstige Harmonisierungsrechtsvorschriften (z. B. Zivilluftfahrt, Fahrzeuge,
      Eisenbahn, Schiffsausrüstung; eingeschränkte Geltung nach Art. 2 Abs. 2). -/
  | abschnittB
deriving DecidableEq, Repr

/-- Sachverhalt für die Hochrisiko-Einstufung nach Art. 6 Abs. 1, 1a, 1b und 1c. -/
structure ProduktHochrisikoFall where
  anhangI : AnhangIAbschnitt
  /-- Das KI-System ist selbst ein Produkt unter Anhang I. -/
  selbstProdukt : Bool := false
  /-- Das KI-System soll als Sicherheitsbauteil eines Produkts nach Anhang I verwendet werden. -/
  alsSicherheitsbauteilBestimmt : Bool := false
  /-- Abs. 1a: Ausschließliche Verwendung für nicht sicherheitsrelevante Aspekte (Nutzerunterstützung,
      Leistungsoptimierung, Effizienz, Automatisierung, Benutzerfreundlichkeit, Qualitätskontrolle). -/
  nurNichtSicherheitsrelevantAbs1a : Bool := false
  /-- Abs. 1b: Ausfall oder Fehlfunktion würde Gesundheit und Sicherheit gefährden (überschreibt Abs. 1a). -/
  ausfallGefaehrdetGesundheitSicherheitAbs1b : Bool := false
  /-- Abs. 1 Buchst. b: Konformitätsbewertung durch Dritte nach den Rechtsvorschriften des Anhangs I
      erforderlich. -/
  konformitaetsbewertungDurchDritte : Bool := false
  /-- Abs. 1c: Konformitätsbewertung durch Dritte allein wegen anderer Risiken als Gesundheit und
      Sicherheit (insbesondere Funkfrequenzen oder elektromagnetische Interferenzen). -/
  nurAndereRisikenAbs1c : Bool := false
deriving Repr

/-- Art. 6 Abs. 1 Buchst. a i. V. m. Abs. 1a und 1b: Erfüllt das System die Sicherheitsbauteil- oder
    Produkteigenschaft? -/
def erfuelltArt6Abs1a (f : ProduktHochrisikoFall) : Bool :=
  if f.anhangI == .keiner then false
  else if f.selbstProdukt then true
  else if f.ausfallGefaehrdetGesundheitSicherheitAbs1b then true
  else if f.nurNichtSicherheitsrelevantAbs1a then false
  else f.alsSicherheitsbauteilBestimmt

/-- Art. 6 Abs. 1 Buchst. b i. V. m. Abs. 1c: Erforderlichkeit einer gesundheits- oder
    sicherheitsbezogenen Konformitätsbewertung durch Dritte. -/
def erfuelltArt6Abs1b (f : ProduktHochrisikoFall) : Bool :=
  f.konformitaetsbewertungDurchDritte && !f.nurAndereRisikenAbs1c

/-- Art. 6 Abs. 1, 1a, 1b und 1c i. V. m. Art. 113 Abs. 3 Buchst. c Ziff. ii (Geltungsbeginn
    2. 8. 2028): Unterliegt das System am `stichtag` der Hochrisiko-Einstufung nach der
    Produktschiene?
    Hinweis zur Abgrenzung von Einstufung und zeitlicher Anwendbarkeit: Vor dem 2. August 2028
    gibt die Funktion `.nein` zurück, da Kapitel III Abschnitte 1 bis 3 (einschließlich Art. 6
    Abs. 1) für Anhang-I-Systeme nach Art. 113 Abs. 3 Buchst. c Ziff. ii noch nicht anwendbar
    sind — unbeschadet einer vorbereitenden materiellen Einordnung oder anderer bereits geltender
    Bestimmungen (etwa Art. 5 oder Art. 50). -/
def hochrisikoProduktSchiene (stichtag : DatumZahl) (f : ProduktHochrisikoFall) : Ergebnis :=
  if !bereichAnwendbar stichtag .hochrisikoAnhangI then .nein
  else vonBool (erfuelltArt6Abs1a f && erfuelltArt6Abs1b f)

/-! ## Art. 6 Abs. 2 bis 4 und Anhang III: Hochrisiko-Schiene 2 & Ausnahme -/

/-- Die acht Bereiche des Anhangs III (Art. 6 Abs. 2). -/
inductive AnhangIIIBereich where
  | keiner
  | biometrie
  | kritischeInfrastruktur
  | bildung
  | beschaeftigungUndPersonal
  | grundlegendeDienste
  | strafverfolgung
  | migrationAsylGrenzkontrolle
  | rechtspflegeUndDemokratie
deriving DecidableEq, Repr

/-- Gilt für diesen Bereich des Anhangs III der ausdrückliche Zulässigkeitsvorbehalt
    („soweit ihr Einsatz nach einschlägigem Unionsrecht oder nationalem Recht zugelassen ist“ —
    Anhang III Nr. 1 Biometrie, Nr. 6 Strafverfolgung und Nr. 7 Migration, Asyl, Grenzkontrolle)? -/
def AnhangIIIBereich.hatZulaessigkeitsvorbehalt : AnhangIIIBereich → Bool
  | .biometrie | .strafverfolgung | .migrationAsylGrenzkontrolle => true
  | _ => false

/-- Die vier Ausnahmebedingungen des Art. 6 Abs. 3 UAbs. 2 Buchst. a bis d. -/
inductive Art6Abs3Bedingung where
  | keine
  /-- Buchst. a: Eng gefasste Verfahrensaufgabe. -/
  | engGefassteVerfahrensaufgabe
  /-- Buchst. b: Verbesserung des Ergebnisses einer zuvor abgeschlossenen menschlichen Tätigkeit. -/
  | verbesserungMenschlicherTaetigkeit
  /-- Buchst. c: Erkennung von Entscheidungsmustern oder Abweichungen ohne Ersetzung oder
      Beeinflussung der menschlichen Bewertung ohne angemessene Überprüfung. -/
  | mustererkennungOhneErsetzung
  /-- Buchst. d: Vorbereitende Aufgabe für eine Bewertung zu einem Anhang-III-Anwendungsfall. -/
  | vorbereitendeAufgabe
deriving DecidableEq, Repr

/-- Lesart zum Verhältnis zwischen Art. 6 Abs. 3 UAbs. 1 („kein erhebliches Risiko“) und
    UAbs. 2 Buchst. a bis d (siehe Dateikopf). -/
inductive LesartArt6Abs3 where
  /-- UAbs. 1 und eine Bedingung aus UAbs. 2 Buchst. a bis d müssen kumulativ vorliegen. -/
  | kumulativ
  /-- Eine Bedingung aus UAbs. 2 Buchst. a bis d konkretisiert die Risikofreiheit abschließend. -/
  | konkretisierung
deriving DecidableEq, Repr

/-- Sachverhalt für die Hochrisiko-Einstufung nach Art. 6 Abs. 2 und 3 i. V. m. Anhang III. -/
structure AnhangIIIHochrisikoFall where
  bereich : AnhangIIIBereich
  /-- Erfüllt das KI-System einen der konkret aufgeführten Anwendungsfälle innerhalb des jeweiligen
      Bereichs des Anhangs III (z. B. ohne Betrugsaufdeckung bei Nr. 5 Buchst. b oder bloße
      biometrische Verifizierung bei Nr. 1 Buchst. a)? Pflichtfeld ohne Default. -/
  anwendungsfallErfuellt : Bool
  /-- Nur für Anhang III Nr. 1 (Biometrie), Nr. 6 (Strafverfolgung) und Nr. 7 (Migration, Asyl,
      Grenzkontrolle): Ist der Einsatz nach einschlägigem Unionsrecht oder nationalem Recht
      zugelassen? Standardwert `.offen`; bei den übrigen Bereichen (Nr. 2–5, 8) wird dieses Feld
      nicht herangezogen. -/
  einsatzZugelassen : Ergebnis := .offen
  /-- Art. 6 Abs. 3 UAbs. 3: Nimmt das System ein Profiling natürlicher Personen vor?
      Falls `true`, ist das System (soweit unter Anhang III erfasst) IMMER hochriskant. -/
  profilingNatuerlicherPersonen : Bool := false
  /-- Art. 6 Abs. 3 UAbs. 2: Welche Ausnahmebedingung (Buchst. a bis d) ist erfüllt? -/
  ausnahmeBedingung : Art6Abs3Bedingung := .keine
  /-- Art. 6 Abs. 3 UAbs. 1: Birgt das System kein erhebliches Risiko der Beeinträchtigung von
      Gesundheit, Sicherheit oder Grundrechten (unbestimmter Rechtsbegriff)? -/
  keinErheblichesRisiko : Ergebnis := .offen
deriving Repr

/-- Art. 6 Abs. 2 und 3 i. V. m. Art. 113 Abs. 3 Buchst. c Ziff. i (Geltungsbeginn 2. 12. 2027):
    Unterliegt das KI-System am `stichtag` der Hochrisiko-Einstufung nach Anhang III?
    * Hinweis zur Abgrenzung von Einstufung und zeitlicher Anwendbarkeit: Vor dem 2. Dezember 2027
      gibt die Funktion `.nein` zurück, da Kapitel III Abschnitte 1 bis 3 (einschließlich Art. 6
      Abs. 2 und 3) für Anhang-III-Systeme nach Art. 113 Abs. 3 Buchst. c Ziff. i noch nicht
      anwendbar sind — unbeschadet einer vorbereitenden Einordnung oder anderer bereits geltender
      Vorschriften (etwa Art. 5 oder Art. 50).
    * In den Bereichen mit Zulässigkeitsvorbehalt (Nr. 1, 6 und 7) hängt die Einordnung zusätzlich
      an `einsatzZugelassen` (bei `.nein` außerhalb des Anhangs III, bei `.offen` bleibt die
      Hochrisiko-Einordnung offen).
    * Nimmt ein unter Anhang III fallendes KI-System ein Profiling natürlicher Personen vor, gilt
      es nach Art. 6 Abs. 3 UAbs. 3 ungeachtet aller Ausnahmen immer als hochriskant (`.ja`). -/
def hochrisikoAnhangIIISchiene (l : LesartArt6Abs3) (stichtag : DatumZahl)
    (f : AnhangIIIHochrisikoFall) : Ergebnis :=
  if !bereichAnwendbar stichtag .hochrisikoAnhangIII then .nein
  else if f.bereich == .keiner || !f.anwendungsfallErfuellt then .nein
  else
    let einordnung : Ergebnis :=
      if f.profilingNatuerlicherPersonen then .ja
      else if f.ausnahmeBedingung == .keine then .ja
      else
        match l with
        | .konkretisierung => .nein
        | .kumulativ =>
          match f.keinErheblichesRisiko with
          | .ja => .nein
          | .nein => .ja
          | .offen => .offen
    if f.bereich.hatZulaessigkeitsvorbehalt then
      ergebnisUnd f.einsatzZugelassen einordnung
    else einordnung

/-- Art. 6 Abs. 4: Besteht für den Anbieter eine Dokumentations- und Registrierungspflicht nach
    Art. 49 Abs. 2, weil er der Auffassung ist (`anbieterHaeltNichtHochriskant = true`), dass ein
    in Anhang III aufgeführtes KI-System nicht hochriskant ist?
    Bei Anhang III Nr. 1, 6 und 7 hängt die Zugehörigkeit zu Anhang III zudem am
    Zulässigkeitsvorbehalt `einsatzZugelassen` (bei `.offen` bleibt das Ergebnis `.offen`). -/
def dokumentationsPflichtArt6Abs4 (stichtag : DatumZahl) (f : AnhangIIIHochrisikoFall)
    (anbieterHaeltNichtHochriskant : Bool) : Ergebnis :=
  if !bereichAnwendbar stichtag .hochrisikoAnhangIII then .nein
  else if f.bereich == .keiner || !f.anwendungsfallErfuellt || !anbieterHaeltNichtHochriskant then .nein
  else if f.bereich.hatZulaessigkeitsvorbehalt then f.einsatzZugelassen
  else .ja

/-! ## Art. 51 bis 55, Art. 111 Abs. 3 & Anhang XIII: GPAI-Modelle und systemisches Risiko -/

/-- Kumulierte Trainingsrechenleistung in wissenschaftlicher Notation: `mantisse * 10^exponent` FLOPs.
    Ermöglicht exakte, überlauffreie Vergleiche an der Schwelle `10^25` FLOPs ohne Division. -/
structure FlopsWissenschaftlich where
  mantisse : Nat
  exponent : Nat
deriving DecidableEq, Repr

/-- Art. 51 Abs. 2: Überschreitet die Trainingsrechenleistung die Schwelle von `10^25` FLOPs
    strikt (`mantisse * 10^exponent > 10^25`)? -/
def ueberschreitet10Hoch25 (r : FlopsWissenschaftlich) : Bool :=
  decide (r.mantisse * 10 ^ r.exponent > 10 ^ 25)

/-- Anhang XIII Buchst. f: Vermutung großer Auswirkungen auf den Binnenmarkt ab mindestens
    10 000 in der Union niedergelassenen registrierten gewerblichen Nutzern. -/
def grosseBinnenmarktAuswirkungAnhangXIII (registrierteGewerblicheNutzerEU : Nat) : Bool :=
  decide (registrierteGewerblicheNutzerEU ≥ 10000)

/-- Art. 52 Abs. 1: Wurde die Mitteilung an die Kommission unverzüglich, in jedem Fall jedoch
    innerhalb der Zwei-Wochen-Höchstfrist (14 Tage), abgegeben?
    * Bei Überschreitung von 14 Tagen stets `.nein`.
    * Innerhalb von 14 Tagen entscheidet die tatbestandliche Wertung `unverzueglich`. -/
def mitteilungsfristArt52Eingehalten (tageSeitErfuellungOderKenntnis : Nat)
    (unverzueglich : Ergebnis) : Ergebnis :=
  if decide (tageSeitErfuellungOderKenntnis ≤ 14) then unverzueglich
  else .nein

/-- Sachverhalt zur Einstufung eines GPAI-Modells als Modell mit systemischem Risiko
    (Art. 51 Abs. 1 und 2, Art. 52 Abs. 2 bis 4). -/
structure GpaiRisikoFall where
  /-- Kumulierte Trainingsrechenleistung in FLOPs (Art. 51 Abs. 2). -/
  trainingsFlops : FlopsWissenschaftlich
  /-- Art. 51 Abs. 1 Buchst. a unabhängig von der 10^25-Vermutung (Indikatoren/Benchmarks):
      Standardwert `.offen`, da die 10^25-FLOPs-Schwelle des Abs. 2 nur eine Vermutung begründet
      und Buchst. a auch unterhalb von `10^25` FLOPs erfüllt sein kann. -/
  hoherWirkungsgradDurchBenchmarks : Ergebnis := .offen
  /-- Art. 51 Abs. 1 Buchst. b und Art. 52 Abs. 4 UAbs. 1: Ausweisung durch Kommissionsentscheidung. -/
  kommissionsAusweisung : Bool := false
  /-- Art. 52 Abs. 2: Anbieter hat hinreichend begründete Widerlegungsargumente vorgebracht. -/
  widerlegungEingereicht : Bool := false
  /-- Art. 52 Abs. 3: Hat die Kommission die Widerlegung akzeptiert (`some true`), zurückgewiesen
      (`some false`) oder noch nicht entschieden (`none`)? -/
  kommissionWiderlegungAkzeptiert : Option Bool := none
deriving Repr

/-- Art. 51 Abs. 1 und 2 i. V. m. Art. 52 Abs. 2 bis 4 und Art. 113 Abs. 3 Buchst. b (ab 2. 8. 2025):
    Ist das GPAI-Modell am `stichtag` als GPAI-Modell mit systemischem Risiko eingestuft? -/
def gpaiSystemischesRisiko (stichtag : DatumZahl) (f : GpaiRisikoFall) : Ergebnis :=
  if !bereichAnwendbar stichtag .gpaiUndSanktionenOhneArt101 then .nein
  else if f.kommissionsAusweisung then .ja
  else
    let buchstA : Ergebnis :=
      if ueberschreitet10Hoch25 f.trainingsFlops then .ja
      else f.hoherWirkungsgradDurchBenchmarks
    match buchstA with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      if !f.widerlegungEingereicht then .ja
      else
        match f.kommissionWiderlegungAkzeptiert with
        | some true => .nein
        | some false => .ja
        | none => .offen

/-- Pflichten der Anbieter von GPAI-Modellen nach Art. 53, Art. 54 und Art. 55. -/
inductive GpaiPflicht where
  /-- Art. 53 Abs. 1 Buchst. a: Technische Dokumentation (Anhang XI). -/
  | technischeDokumentation
  /-- Art. 53 Abs. 1 Buchst. b: Informationen für nachgelagerte Anbieter (Anhang XII). -/
  | nachgelagerteInformationen
  /-- Art. 53 Abs. 1 Buchst. c: Urheberrechtsstrategie (einschl. TDM-Vorbehalt Art. 4 Abs. 3 RL 2019/790). -/
  | urheberrechtsStrategie
  /-- Art. 53 Abs. 1 Buchst. d: Veröffentlichung einer Trainingsdaten-Zusammenfassung. -/
  | trainingsdatenZusammenfassung
  /-- Art. 54 Abs. 1 und 6: Schriftliche Benennung eines Bevollmächtigten in der Union (Drittlandsanbieter). -/
  | bevollmaechtigterDrittland
  /-- Art. 55 Abs. 1 Buchst. a: Modellbewertung und Angriffstests (Adversarial Testing). -/
  | modellbewertungUndAngriffstests
  /-- Art. 55 Abs. 1 Buchst. b: Bewertung und Minderung systemischer Risiken. -/
  | risikobewertungUndMinderung
  /-- Art. 55 Abs. 1 Buchst. c: Erfassung und Meldung schwerwiegender Vorfälle. -/
  | meldungSchwerwiegenderVorfaelle
  /-- Art. 55 Abs. 1 Buchst. d: Angemessene Cybersicherheit für Modell und physische Infrastruktur. -/
  | cybersicherheit
deriving DecidableEq, Repr

/-- Art. 53 Abs. 1 und 2, Art. 54 Abs. 1 und 6 sowie Art. 55 Abs. 1 i. V. m. Art. 113 Abs. 3
    Buchst. b und Art. 111 Abs. 3:
    Gilt die jeweilige GPAI-Pflicht am `stichtag`?
    * Für ab dem 2. August 2025 in Verkehr gebrachte GPAI-Modelle (`inVerkehrVor20250802 = false`)
      gilt Kapitel V ab dem 2. August 2025 (`20250802`).
    * Für vor dem 2. August 2025 in Verkehr gebrachte GPAI-Modelle (`inVerkehrVor20250802 = true`)
      gewährt Art. 111 Abs. 3 eine Übergangsfrist bis zum 2. August 2027 (`20270802`).
    * Die Open-Source-Teilausnahme (Art. 53 Abs. 2, Art. 54 Abs. 6) befreit nur von
      `technischeDokumentation`, `nachgelagerteInformationen` und `bevollmaechtigterDrittland`,
      niemals von `urheberrechtsStrategie` oder `trainingsdatenZusammenfassung`, und greift
      niemals bei GPAI-Modellen mit systemischem Risiko. -/
def gpaiPflichtGilt (stichtag : DatumZahl) (inVerkehrVor20250802 : Bool)
    (systemischesRisiko : Ergebnis) (openSourceMitOffenenParametern : Bool)
    (drittlandAnbieter : Bool) (pflicht : GpaiPflicht) : Ergebnis :=
  let zeitlichAnwendbar : Bool :=
    if inVerkehrVor20250802 then decide (stichtag ≥ 20270802)
    else bereichAnwendbar stichtag .gpaiUndSanktionenOhneArt101
  if !zeitlichAnwendbar then .nein
  else
    match pflicht with
    | .urheberrechtsStrategie | .trainingsdatenZusammenfassung => .ja
    | .technischeDokumentation | .nachgelagerteInformationen =>
      if !openSourceMitOffenenParametern then .ja
      else
        match systemischesRisiko with
        | .ja => .ja
        | .nein => .nein
        | .offen => .offen
    | .bevollmaechtigterDrittland =>
      if !drittlandAnbieter then .nein
      else if !openSourceMitOffenenParametern then .ja
      else
        match systemischesRisiko with
        | .ja => .ja
        | .nein => .nein
        | .offen => .offen
    | .modellbewertungUndAngriffstests
    | .risikobewertungUndMinderung
    | .meldungSchwerwiegenderVorfaelle
    | .cybersicherheit => systemischesRisiko

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Art. 6 Abs. 1, 1a, 1b und 1c: Produktschiene mit Stichtag 2. 8. 2028 und Ausnahmen der VO (EU) 2026/1744. -/
theorem art6_produktschiene_grenzen :
    let basis : ProduktHochrisikoFall :=
      { anhangI := .abschnittA, alsSicherheitsbauteilBestimmt := true,
        konformitaetsbewertungDurchDritte := true }
    -- Stichtag 2. 8. 2028 beidseitig
    hochrisikoProduktSchiene 20280801 basis = .nein ∧
    hochrisikoProduktSchiene 20280802 basis = .ja ∧
    -- Abs. 1a: reine Leistungsoptimierung/Benutzerfreundlichkeit kein Sicherheitsbauteil
    hochrisikoProduktSchiene 20280802
      { basis with nurNichtSicherheitsrelevantAbs1a := true } = .nein ∧
    -- Abs. 1b: Ausfall gefährdet Gesundheit/Sicherheit überschreibt Abs. 1a
    hochrisikoProduktSchiene 20280802
      { basis with nurNichtSicherheitsrelevantAbs1a := true,
                   ausfallGefaehrdetGesundheitSicherheitAbs1b := true } = .ja ∧
    -- Abs. 1c: Drittprüfung allein wegen Funkfrequenzen/EMV reicht nicht
    hochrisikoProduktSchiene 20280802
      { basis with nurAndereRisikenAbs1c := true } = .nein := by
  decide

/-- Art. 6 Abs. 2, 3 und 4: Anhang-III-Stichtag 2. 12. 2027, explizite Anwendungsfall-Prüfung,
    Zulässigkeitsvorbehalt für Nr. 1, 6 und 7, Lesart-Divergenz und Dokumentationspflicht nach Abs. 4. -/
theorem art6_anhangIII_grenzen_und_lesarten :
    let kredit : AnhangIIIHochrisikoFall :=
      { bereich := .grundlegendeDienste, anwendungsfallErfuellt := true,
        ausnahmeBedingung := .keine }
    let verfahren : AnhangIIIHochrisikoFall :=
      { bereich := .beschaeftigungUndPersonal, anwendungsfallErfuellt := true,
        ausnahmeBedingung := .engGefassteVerfahrensaufgabe,
        keinErheblichesRisiko := .offen }
    let biometrie : AnhangIIIHochrisikoFall :=
      { bereich := .biometrie, anwendungsfallErfuellt := true,
        einsatzZugelassen := .ja, ausnahmeBedingung := .keine }
    -- Stichtag 2. 12. 2027 beidseitig
    hochrisikoAnhangIIISchiene .kumulativ 20271201 kredit = .nein ∧
    hochrisikoAnhangIIISchiene .kumulativ 20271202 kredit = .ja ∧
    -- Anwendungsfall nicht erfüllt (z. B. Betrugsaufdeckung bei Nr. 5 Buchst. b) → `.nein`
    hochrisikoAnhangIIISchiene .kumulativ 20271202
      { kredit with anwendungsfallErfuellt := false } = .nein ∧
    -- Anhang III Nr. 1 (sowie Nr. 6, 7): Zulässigkeitsvorbehalt `.ja` / `.nein` / `.offen`
    hochrisikoAnhangIIISchiene .kumulativ 20271202 biometrie = .ja ∧
    hochrisikoAnhangIIISchiene .kumulativ 20271202
      { biometrie with einsatzZugelassen := .nein } = .nein ∧
    hochrisikoAnhangIIISchiene .kumulativ 20271202
      { biometrie with einsatzZugelassen := .offen } = .offen ∧
    -- Lesart-Divergenz bei offener Risikobewertung unter Buchst. a
    hochrisikoAnhangIIISchiene .kumulativ 20271202 verfahren = .offen ∧
    hochrisikoAnhangIIISchiene .konkretisierung 20271202 verfahren = .nein ∧
    -- Bei festgestellter Risikofreiheit stimmen beide Lesarten überein
    hochrisikoAnhangIIISchiene .kumulativ 20271202
      { verfahren with keinErheblichesRisiko := .ja } = .nein ∧
    -- Bei festgestelltem erheblichem Risiko greift die Ausnahme auch bei Buchst. a nicht (kumulativ)
    hochrisikoAnhangIIISchiene .kumulativ 20271202
      { verfahren with keinErheblichesRisiko := .nein } = .ja ∧
    -- Dokumentationspflicht nach Abs. 4: hängt an Auffassung des Anbieters („der Auffassung ist“)
    dokumentationsPflichtArt6Abs4 20271202 verfahren true = .ja ∧
    dokumentationsPflichtArt6Abs4 20271202 verfahren false = .nein ∧
    dokumentationsPflichtArt6Abs4 20271202 kredit false = .nein ∧
    dokumentationsPflichtArt6Abs4 20271202 { biometrie with einsatzZugelassen := .offen } true = .offen := by
  decide

-- Definitionssätze zu Art. 6 Abs. 3 UAbs. 3 --

/-- Art. 6 Abs. 3 UAbs. 3: Nimmt ein von Anhang III erfasstes KI-System ein Profiling natürlicher
    Personen vor, ist es ab dem 2. 12. 2027 unter BEIDEN Lesarten zwingend hochriskant — unabhängig
    von den Ausnahmebedingungen Buchst. a bis d und von `keinErheblichesRisiko`. -/
theorem art6_3_profiling_immer_hochriskant_definition (l : LesartArt6Abs3) (stichtag : DatumZahl)
    (f : AnhangIIIHochrisikoFall)
    (hDatum : stichtag ≥ 20271202)
    (hBereich : f.bereich ≠ .keiner)
    (hFall : f.anwendungsfallErfuellt = true)
    (hZug : f.bereich.hatZulaessigkeitsvorbehalt = true → f.einsatzZugelassen = .ja)
    (hProf : f.profilingNatuerlicherPersonen = true) :
    hochrisikoAnhangIIISchiene l stichtag f = .ja := by
  have hAnw : bereichAnwendbar stichtag .hochrisikoAnhangIII = true := by
    simp [bereichAnwendbar, geltungsbeginn, hDatum]
  have hB : (f.bereich == .keiner) = false := beq_false_of_ne hBereich
  cases hV : f.bereich.hatZulaessigkeitsvorbehalt
  · simp [hochrisikoAnhangIIISchiene, hAnw, hB, hFall, hProf, hV]
  · have hZ := hZug hV
    simp [hochrisikoAnhangIIISchiene, hAnw, hB, hFall, hProf, hV, hZ, ergebnisUnd]

/-- Beidseitige Schwellenwerte für `10^25` FLOPs (Art. 51 Abs. 2), 10 000 gewerbliche Nutzer
    (Anhang XIII Buchst. f), unverzügliche 14-Tage-Frist (Art. 52 Abs. 1), Stichtag 2. 8. 2025
    und Übergangsschwelle 2. 8. 2027 (Art. 111 Abs. 3). -/
theorem gpai_schwellen_und_widerlegung :
    -- Exakt 10^25 FLOPs reicht NICHT („mehr als 10^25“); 1,1 × 10^25 und 10^25 + 1 überschreiten
    ueberschreitet10Hoch25 ⟨1, 25⟩ = false ∧
    ueberschreitet10Hoch25 ⟨10, 24⟩ = false ∧
    ueberschreitet10Hoch25 ⟨11, 24⟩ = true ∧
    ueberschreitet10Hoch25 ⟨2, 25⟩ = true ∧
    ueberschreitet10Hoch25 ⟨10 ^ 25, 0⟩ = false ∧
    ueberschreitet10Hoch25 ⟨10 ^ 25 + 1, 0⟩ = true ∧
    -- Stichtag 2. 8. 2025 beidseitig und Art. 51 Abs. 1 Buchst. a (Standardwert `.offen` vs. `.nein`/`.ja`)
    gpaiSystemischesRisiko 20250801 { trainingsFlops := ⟨2, 25⟩ } = .nein ∧
    gpaiSystemischesRisiko 20250802 { trainingsFlops := ⟨2, 25⟩ } = .ja ∧
    gpaiSystemischesRisiko 20250802
      { trainingsFlops := ⟨1, 25⟩, hoherWirkungsgradDurchBenchmarks := .nein } = .nein ∧
    gpaiSystemischesRisiko 20250802 { trainingsFlops := ⟨1, 25⟩ } = .offen ∧
    gpaiSystemischesRisiko 20250802
      { trainingsFlops := ⟨1, 24⟩, hoherWirkungsgradDurchBenchmarks := .ja } = .ja ∧
    -- Kommissionsausweisung (Art. 51 Abs. 1 Buchst. b) auch unter 10^25 FLOPs
    gpaiSystemischesRisiko 20250802
      { trainingsFlops := ⟨1, 24⟩, kommissionsAusweisung := true } = .ja ∧
    -- Widerlegung (Art. 52 Abs. 2 und 3): offen bis zur Entscheidung, dann `.nein` oder `.ja`
    gpaiSystemischesRisiko 20250802
      { trainingsFlops := ⟨2, 25⟩, widerlegungEingereicht := true,
        kommissionWiderlegungAkzeptiert := none } = .offen ∧
    gpaiSystemischesRisiko 20250802
      { trainingsFlops := ⟨2, 25⟩, widerlegungEingereicht := true,
        kommissionWiderlegungAkzeptiert := some true } = .nein ∧
    gpaiSystemischesRisiko 20250802
      { trainingsFlops := ⟨2, 25⟩, widerlegungEingereicht := true,
        kommissionWiderlegungAkzeptiert := some false } = .ja ∧
    -- Anhang XIII Buchst. f: 9 999 vs. 10 000 gewerbliche Nutzer
    grosseBinnenmarktAuswirkungAnhangXIII 9999 = false ∧
    grosseBinnenmarktAuswirkungAnhangXIII 10000 = true ∧
    -- Art. 52 Abs. 1: unverzüglich + 14 vs. 15 Tage Mitteilungsfrist
    mitteilungsfristArt52Eingehalten 14 .ja = .ja ∧
    mitteilungsfristArt52Eingehalten 14 .offen = .offen ∧
    mitteilungsfristArt52Eingehalten 14 .nein = .nein ∧
    mitteilungsfristArt52Eingehalten 15 .ja = .nein ∧
    -- Art. 111 Abs. 3: Übergangsschwelle 2. 8. 2027 beidseitig für vor dem 2. 8. 2025
    -- in Verkehr gebrachte GPAI-Modelle (im Gegensatz zu neuen Modellen ab 2. 8. 2025)
    gpaiPflichtGilt 20250801 false .nein false false .urheberrechtsStrategie = .nein ∧
    gpaiPflichtGilt 20250802 false .nein false false .urheberrechtsStrategie = .ja ∧
    gpaiPflichtGilt 20270801 true .nein false false .urheberrechtsStrategie = .nein ∧
    gpaiPflichtGilt 20270802 true .nein false false .urheberrechtsStrategie = .ja := by
  decide

-- Definitionssätze zu Art. 53 Abs. 2, Art. 54 Abs. 6 und Art. 55 Abs. 1 --

/-- Art. 53 Abs. 2 und Art. 54 Abs. 6: Auch bei Open-Source-GPAI-Modellen ohne systemisches Risiko
    (in Verkehr ab 2. 8. 2025) gelten ab dem 2. 8. 2025 stets Urheberrechtsstrategie und
    Trainingsdaten-Zusammenfassung, während Dokumentation, nachgelagerte Informationen und
    Bevollmächtigter entfallen. -/
theorem gpai_opensource_ohne_systemisches_risiko_definition (stichtag : DatumZahl)
    (hDatum : stichtag ≥ 20250802) (drittland : Bool) :
    gpaiPflichtGilt stichtag false .nein true drittland .technischeDokumentation = .nein ∧
    gpaiPflichtGilt stichtag false .nein true drittland .nachgelagerteInformationen = .nein ∧
    gpaiPflichtGilt stichtag false .nein true drittland .bevollmaechtigterDrittland = .nein ∧
    gpaiPflichtGilt stichtag false .nein true drittland .urheberrechtsStrategie = .ja ∧
    gpaiPflichtGilt stichtag false .nein true drittland .trainingsdatenZusammenfassung = .ja ∧
    gpaiPflichtGilt stichtag false .nein true drittland .modellbewertungUndAngriffstests = .nein := by
  have hAnw : bereichAnwendbar stichtag .gpaiUndSanktionenOhneArt101 = true := by
    simp [bereichAnwendbar, geltungsbeginn, hDatum]
  cases drittland <;> simp [gpaiPflichtGilt, hAnw]

/-- Art. 53 Abs. 2 Satz 2, Art. 54 Abs. 6 und Art. 55 Abs. 1: Bei einem GPAI-Modell mit
    systemischem Risiko (in Verkehr ab 2. 8. 2025) greift die Open-Source-Ausnahme nie; sämtliche
    Pflichten (einschließlich Art. 55 Abs. 1) gelten ab dem 2. 8. 2025. -/
theorem gpai_opensource_mit_systemischem_risiko_keine_ausnahme_definition (stichtag : DatumZahl)
    (hDatum : stichtag ≥ 20250802) (p : GpaiPflicht) :
    gpaiPflichtGilt stichtag false .ja true true p = .ja := by
  have hAnw : bereichAnwendbar stichtag .gpaiUndSanktionenOhneArt101 = true := by
    simp [bereichAnwendbar, geltungsbeginn, hDatum]
  cases p <;> simp [gpaiPflichtGilt, hAnw]

end EuLawLean.AIAct
