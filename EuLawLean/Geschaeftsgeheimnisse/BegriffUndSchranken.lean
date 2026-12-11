import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Geschäftsgeheimnis-Richtlinie: Harmonisierungsgrenzen, Begriff, rechtmäßiger/rechtswidriger Erwerb und zwingende Ausnahmen (Art. 1–5 RL (EU) 2016/943)

Rechtsakt: Richtlinie (EU) 2016/943 des Europäischen Parlaments und des Rates vom 8. Juni 2016
über den Schutz vertraulichen Know-hows und vertraulicher Geschäftsinformationen
(Geschäftsgeheimnisse) vor rechtswidrigem Erwerb sowie rechtswidriger Nutzung und Offenlegung
(ABl. L 157 vom 15. 6. 2016, S. 1), CELEX `32016L0943`.

CELLAR- und Fassungsprüfung:
* Die konsolidierte Fassung `02016L0943-20160615` existiert im CELLAR ausschließlich in
  slowakischer Sprache (`['SLK']`, keine deutsche Sprachfassung).
* Die Berichtigung `32016L0943R(01)` betrifft ebenfalls ausschließlich die slowakische
  Sprachfassung (`['SLK']`) und berührt die deutsche Fassung nicht.
* Maßgebliche und einzige deutsche Fassung ist daher die Amtsblatt-Erstfassung `32016L0943`
  (23 Amtssprachen einschl. `DEU`, `ENG`, `FRA`).
* **Prüftermin:** Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (CELEX `52026PC1186`,
  Verfahren `2026/0388(COD)`): ergänzt Art. 2 um Nr. 5–7, benennt Kapitel IV um und fügt ein
  neues Kapitel V (Art. 16a–16f) für behördliche Verfahren bei Geheimnisverletzungen im
  Zusammenhang mit Auslandsinvestitionen (einschl. eigenem Zwangsgeld in Art. 16e) ein; Art. 1,
  3–5, 9 und 13–16 bleiben unberührt.

Sprach- und Systematikprüfung (DE vs. EN/FR auf CELLAR):
* **Art. 1 Abs. 1 UAbs. 2 (gespaltene Harmonisierung / Obergrenzenkatalog):** In DE, EN und FR
  identisch bindet die Obergrenze für einen weitergehenden mitgliedstaatlichen Schutz genau
  `Art. 3, Art. 5, Art. 6, Art. 7 Abs. 1, Art. 8, Art. 9 Abs. 1 UAbs. 2, Art. 9 Abs. 3 und 4,
  Art. 10 Abs. 2, Art. 11, Art. 13 und Art. 15 Abs. 3`. Weder `Art. 7 Abs. 2`
  (Missbrauchssanktionen) noch `Art. 9 Abs. 2` (einschließlich des Mindestpersonenkreises von
  „mindestens eine natürliche Person jeder Partei“ in Art. 9 Abs. 2 UAbs. 3) sind in diesem
  Katalog genannt.
* **Art. 3 Abs. 1 Buchst. b & ErwG 16 (Reverse Engineering):** In DE („der keiner rechtsgültigen
  Pflicht zur Beschränkung des Erwerbs des Geschäftsgeheimnisses unterliegt“), EN („who is free
  from any legally valid duty to limit the acquisition of the trade secret“) und FR („et qui n'est
  pas liée par une obligation juridiquement valide de limiter l'obtention du secret d'affaires“)
  schließt der Relativsatz grammatisch an die zweite Alternative (rechtmäßiger Besitz) an, während
  ErwG 16 allgemein auf vertragliche Abweichungen verweist; daher wird `LesartReverseEngineeringVertrag`
  als genuine Auslegungslesart modelliert.
* **Art. 3 Abs. 1 Buchst. d & Art. 4 Abs. 2 Buchst. b:** Die deutsche Fassung verwendet „seriöse
  Geschäftspraxis“ (EN: „honest commercial practices“, FR: „usages honnêtes en matière
  commerciale“).
* **Art. 5 Buchst. b (Whistleblowing):** In DE („zur Aufdeckung eines beruflichen oder sonstigen
  Fehlverhaltens oder einer illegalen Tätigkeit, sofern der Antragsgegner in der Absicht gehandelt
  hat, das allgemeine öffentliche Interesse zu schützen“), EN („for revealing misconduct,
  wrongdoing or illegal activity, provided that the respondent acted for the purpose of protecting
  the general public interest“) und FR („à condition que le défendeur ait agi dans le but de
  protéger l'intérêt public général“) deckungsgleich — im systematischen Spannungsverhältnis zur
  späteren Hinweisgeber-RL (EU) 2019/1937, die Schutz an objektiv hinreichende Gründe knüpft und
  subjektive Motive nicht verlangt (ErwG 32 Satz 5 RL (EU) 2019/1937). Im Anwendungsbereich der
  RL (EU) 2019/1937 fängt deren Art. 21 Abs. 7 UAbs. 2 dieses Spannungsverhältnis über einen
  ausdrücklichen Verweis auf Art. 3 Abs. 2 RL (EU) 2016/943 auf (Meldung/Offenlegung gilt
  motivunabhängig als rechtmäßig); außerhalb des Anwendungsbereichs der RL (EU) 2019/1937 gelten
  die Rechtsbehelfe und Ausnahmen der RL (EU) 2016/943 nach ErwG 98 Satz 5 RL (EU) 2019/1937
  jedoch unverändert weiter, sodass dort das subjektive Absichtserfordernis bestehen bleibt.

Modelliert:
* **Art. 1 Abs. 1–3:** Gespaltene Harmonisierung (Mindestharmonisierung nach UAbs. 1 vs. zwingender
  Obergrenzenkatalog nach UAbs. 2), Unberührtheitsbereiche (Grundrechte, Behördenoffenlegung,
  Tarifautonomie) sowie zwingendes Verbot der Beschränkung der Arbeitnehmermobilität (Abs. 3).
* **Art. 2 Nr. 1–4 (i. V. m. ErwG 14):** Die drei kumulativen Merkmale des Geschäftsgeheimnisses
  (Geheimheit, kommerzieller Wert gerade wegen der Geheimheit, den Umständen entsprechende
  angemessene Geheimhaltungsmaßnahmen durch den rechtmäßigen Kontrollinhaber) samt Ausschluss
  belangloser Informationen und normaler Berufserfahrung; Inhaber, Rechtsverletzer und
  rechtsverletzende Produkte („in erheblichem Umfang“ → `.offen`).
* **Art. 3 Abs. 1–2 (i. V. m. ErwG 16, 18):** Rechtmäßiger Erwerb durch unabhängige Entdeckung
  oder Schöpfung, Reverse Engineering (mit `LesartReverseEngineeringVertrag` und Prüfung der
  rechtlichen Gültigkeit vertraglicher Beschränkungen), Arbeitnehmer-Information und -Anhörung,
  sonstige seriöse Geschäftspraxis sowie unions- oder mitgliedstaatlich vorgeschriebenen oder
  erlaubten Erwerb, Nutzung oder Offenlegung (Abs. 2).
* **Art. 4 Abs. 1–5:** Rechtswidriger Erwerb ohne Zustimmung (unbefugter Zugang/Aneignung/Kopieren
  oder Verstoß gegen seriöse Geschäftspraxis), rechtswidrige Nutzung oder Offenlegung (Abs. 3),
  mittelbarer Dritterwerb, Drittnutzung oder Drittoffenlegung bei Kenntnis oder Kennenmüssen (Abs. 4, mit
  ehrlichem `.offen` für „hätte wissen müssen“) sowie rechtsverletzende Produkte (Abs. 5).
* **Art. 5 Buchst. a–d (i. V. m. ErwG 19–20):** Zwingende Ablehnung von Anträgen bei
  Meinungs-, Informations- und Medienfreiheit (a), Whistleblowing im allgemeinen öffentlichen Interesse
  (b), Offenlegung durch Arbeitnehmer gegenüber ihren Vertretern (c) sowie Schutz eines durch
  Unionsrecht oder nationales Recht anerkannten legitimen Interesses (d).

Lesarten:
* `LesartReverseEngineeringVertrag` zu Art. 3 Abs. 1 Buchst. b i. V. m. ErwG 16:
  - `.nurBeiNichtOeffentlichemBesitz`: Die Freiheit von einer vertraglichen Beschränkung gilt nach
    der Satzstruktur nur für die zweite Alternative (nicht öffentlich verfügbar gemachte Gegenstände
    im rechtmäßigen Besitz); bei öffentlich verfügbar gemachten Produkten bleibt Reverse Engineering
    stets rechtmäßig.
  - `.auchBeiOeffentlichVerfuegbaremProdukt`: Eine rechtlich gültige vertragliche Beschränkung
    (soweit nicht durch vorrangiges Recht wie Software-RL 2009/24/EG oder Data Act untersagt,
    ErwG 16 Satz 4) schließt Art. 3 Abs. 1 Buchst. b auch bei öffentlich verfügbaren Produkten aus.

Nicht modelliert:
* Nationales Arbeits-, Wettbewerbs- (UWG / sklavische Nachahmung nach ErwG 17), Straf- und
  Vertragsrecht einschließlich Wirksamkeit nachvertraglicher Wettbewerbsverbote (ErwG 13) und
  Schranken vertraglicher Reverse-Engineering-Verbote nach RL 2009/24/EG.
* Konkrete Bewertung unbestimmter Rechtsbegriffe („allgemein bekannt oder ohne weiteres
  zugänglich“, „kommerzieller Wert“, „angemessene Geheimhaltungsmaßnahmen“, „seriöse
  Geschäftspraxis“, „in erheblichem Umfang“, „unter den gegebenen Umständen hätte wissen müssen“,
  „allgemeines öffentliches Interesse“, „legitimes Interesse“): diese werden ohne versteckte
  Standardwerte als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
* Verfahren, Fristen, Vertraulichkeitsclub, vorläufige/endgültige Maßnahmen und Schadensersatz
  (Art. 6–16, 19): diese folgen in `EuLawLean.Geschaeftsgeheimnisse.VerfahrenUndAbhilfen`.
-/

namespace EuLawLean.Geschaeftsgeheimnisse

open EuLawLean

/-- Richtlinie (EU) 2016/943 (Geschäftsgeheimnis-Richtlinie). -/
def geschaeftsgeheimnisRL : Rechtsakt where
  celex := "32016L0943"
  kurz := "Geschäftsgeheimnis-RL"
  titel := "Richtlinie (EU) 2016/943 über den Schutz vertraulichen Know-hows und vertraulicher \
    Geschäftsinformationen (Geschäftsgeheimnisse) vor rechtswidrigem Erwerb sowie rechtswidriger \
    Nutzung und Offenlegung"
  fassung := "Amtsblatt-Erstfassung ABl. L 157 vom 15. 6. 2016, S. 1 (einzige deutsche Fassung; \
    02016L0943-20160615 und Berichtigung 32016L0943R(01) existieren ausschließlich auf Slowakisch; \
    Prüftermin: COM(2026) 1186 / 52026PC1186 vom 9. 12. 2026, 2026/0388(COD), Art. 2 Nr. 5–7 und \
    neues Kapitel V Art. 16a–16f)"

/-- Kalenderstichtag im ISO-Format `YYYYMMDD` (z. B. `20180609` für den 9. Juni 2018). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Verknüpfungen für `Ergebnis` -/

/-- Dreiwertige Konjunktion (Kleene-Logik): `.nein` dominiert, `.ja` nur wenn beide `.ja`. -/
def undErgebnis (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (Kleene-Logik): `.ja` dominiert, `.nein` nur wenn beide `.nein`. -/
def oderErgebnis (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation: vertauscht `.ja` und `.nein`, bewahrt `.offen`. -/
def nichtErgebnis : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert `Option Bool` ohne versteckte Standardannahme in `Ergebnis`. -/
def optionZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte Konvertierung `Option Bool → Ergebnis`. -/
def optionNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

theorem undErgebnis_eq_ja (a b : Ergebnis) :
    undErgebnis a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem oderErgebnis_eq_ja (a b : Ergebnis) :
    oderErgebnis a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

theorem optionZuErgebnis_eq_ja (o : Option Bool) :
    optionZuErgebnis o = .ja ↔ o = some true := by
  cases o with
  | none => decide
  | some b => cases b <;> decide

/-! ## Wörtliche Zitate (`32016L0943`) -/

def erwg10_harmonisierung : Zitat := zitat "32016L0943" "ErwG 10"
  "Diese Regeln sollten die Mitgliedstaaten nicht daran hindern, einen weitergehenden Schutz vor \
  rechtswidrigem Erwerb oder vor rechtswidriger Nutzung oder Offenlegung von Geschäftsgeheimnissen \
  vorzuschreiben, sofern die in dieser Richtlinie ausdrücklich festgelegten Regelungen zum Schutz \
  der Interessen anderer Parteien eingehalten werden."

def erwg14_definition : Zitat := zitat "32016L0943" "ErwG 14"
  "Die Definition eines Geschäftsgeheimnisses schließt belanglose Informationen und die \
  Erfahrungen und Qualifikationen, die Beschäftigte im Zuge der Ausübung ihrer üblichen \
  Tätigkeiten erwerben, sowie Informationen aus, die den Personenkreisen, die üblicherweise mit \
  derartigen Informationen umgehen, generell bekannt sind bzw. für sie leicht zugänglich sind."

def erwg16_reverseEngineering : Zitat := zitat "32016L0943" "ErwG 16"
  "Das „Reverse Engineering“ bei einem rechtmäßig erworbenen Produkt sollte als ein rechtlich \
  zulässiges Mittel zum Erwerb von Informationen angesehen werden, es sei denn, dass vertraglich \
  etwas anderes vereinbart wurde. Die Freiheit zum Abschluss derartiger vertraglicher \
  Vereinbarungen kann jedoch rechtlich beschränkt werden."

def erwg18_behoerdenGeheimhaltung : Zitat := zitat "32016L0943" "ErwG 18"
  "Insbesondere sollte diese Richtlinie die Behörden nicht von ihrer Pflicht zur Geheimhaltung von \
  Informationen, die ihnen von Inhabern von Geschäftsgeheimnissen übermittelt werden, entbinden, \
  und zwar unabhängig davon, ob diese Pflichten in Rechtsvorschriften der Union oder der \
  Mitgliedstaaten festgelegt sind."

def erwg19_medienfreiheit : Zitat := zitat "32016L0943" "ErwG 19"
  "doch darf die Ausübung des Rechts auf Freiheit der Meinungsäußerung und Informationsfreiheit, \
  das sich gemäß Artikel 11 der Charta der Grundrechte der Europäischen Union (im Folgenden \
  „Charta“) auch auf die Freiheit der Medien und ihre Pluralität erstreckt, keinesfalls \
  eingeschränkt werden, insbesondere was den investigativen Journalismus und den Schutz der \
  journalistischen Quellen anbelangt."

def erwg20_whistleblowing : Zitat := zitat "32016L0943" "ErwG 20"
  "Die in dieser Richtlinie vorgesehenen Maßnahmen, Verfahren und Rechtsbehelfe sollten nicht dazu \
  dienen, Whistleblowing-Aktivitäten einzuschränken. Daher sollte sich der Schutz von \
  Geschäftsgeheimnissen nicht auf Fälle erstrecken, in denen die Offenlegung eines \
  Geschäftsgeheimnisses insoweit dem öffentlichen Interesse dient, als ein regelwidriges \
  Verhalten, ein Fehlverhalten oder eine illegale Tätigkeit von unmittelbarer Relevanz aufgedeckt \
  wird."

def erwg38_wettbewerbsrecht : Zitat := zitat "32016L0943" "ErwG 38"
  "Diese Richtlinie sollte die Anwendung der Wettbewerbsvorschriften, insbesondere der Artikel 101 \
  und 102 des Vertrags über die Arbeitsweise der Europäischen Union (AEUV), unberührt lassen."

def erwg39_lexSpecialis : Zitat := zitat "32016L0943" "ErwG 39"
  "Im Falle einer Überschneidung des Anwendungsbereichs der Richtlinie 2004/48/EG des \
  Europäischen Parlament und des Rates (11) mit dem Anwendungsbereich dieser Richtlinie geht diese \
  Richtlinie als Lex specialis der anderen Richtlinie vor."

def art1_1 : Zitat := zitat "32016L0943" "Art. 1 Abs. 1"
  "Diese Richtlinie legt Vorschriften für den Schutz von Geschäftsgeheimnissen vor rechtswidrigem \
  Erwerb, rechtswidriger Nutzung und rechtswidriger Offenlegung fest. Die Mitgliedstaaten können \
  unter Beachtung der Bestimmungen des AEUV einen weitergehenden als den durch diese Richtlinie \
  vorgeschriebenen Schutz von Geschäftsgeheimnissen vor rechtswidrigem Erwerb, rechtswidriger \
  Nutzung und rechtswidriger Offenlegung vorsehen, sofern gewährleistet ist, dass Artikel 3, \
  Artikel 5, Artikel 6, Artikel 7 Absatz 1, Artikel 8, Artikel 9 Absatz 1 Unterabsatz 2, Artikel 9 \
  Absätze 3 und 4, Artikel 10 Absatz 2, Artikel 11, Artikel 13 und Artikel 15 Absatz 3 eingehalten \
  werden."

def art1_2 : Zitat := zitat "32016L0943" "Art. 1 Abs. 2"
  "Diese Richtlinie berührt nicht a) die Ausübung des Rechts der freien Meinungsäußerung und der \
  Informationsfreiheit gemäß der Charta, einschließlich der Achtung der Freiheit und der Pluralität \
  der Medien, b) die Anwendung von Vorschriften der Union oder der Mitgliedstaaten, nach denen die \
  Inhaber von Geschäftsgeheimnissen verpflichtet sind, aus Gründen des öffentlichen Interesses \
  Informationen, auch Geschäftsgeheimnisse, gegenüber der Öffentlichkeit oder den \
  Verwaltungsbehörden oder den Gerichten offenzulegen, damit diese ihre Aufgaben wahrnehmen \
  können, c) die Anwendung von Vorschriften der Union oder der Mitgliedstaaten, nach denen es den \
  Organen und Einrichtungen der Union oder den nationalen Behörden vorgeschrieben oder gestattet \
  ist, von Unternehmen vorgelegte Informationen offenzulegen, die diese Organe, Einrichtungen oder \
  Behörden in Einhaltung der Pflichten und gemäß den Rechten, die im Unionsrecht oder im \
  nationalen Recht niedergelegt sind, besitzen, d) die Autonomie der Sozialpartner und ihr Recht, \
  Kollektivverträge gemäß dem Unionsrecht sowie gemäß den Gepflogenheiten und den \
  Rechtsvorschriften der Mitgliedstaaten einzugehen."

def art1_3 : Zitat := zitat "32016L0943" "Art. 1 Abs. 3"
  "Keine Bestimmung dieser Richtlinie darf so ausgelegt werden, dass sie eine Grundlage dafür \
  bietet, die Mobilität der Arbeitnehmer zu beschränken. Was die Ausübung dieser Mobilität \
  anbelangt, so bietet diese Richtlinie insbesondere keinerlei Grund für a) die Beschränkung der \
  Nutzung von Informationen, die kein Geschäftsgeheimnis im Sinne des Artikels 2 Nummer 1 \
  darstellen, durch die Arbeitnehmer; b) die Beschränkung der Nutzung von Erfahrungen und \
  Fähigkeiten, die Arbeitnehmer im normalen Verlauf ihrer Tätigkeit ehrlich erworben haben; c) die \
  Auferlegung zusätzlicher Beschränkungen für Arbeitnehmer in ihren Arbeitsverträgen, die nicht \
  gemäß dem Unionsrecht oder dem nationalen Recht auferlegt werden."

def art2_1 : Zitat := zitat "32016L0943" "Art. 2 Nr. 1"
  "„Geschäftsgeheimnis“ Informationen, die alle nachstehenden Kriterien erfüllen: a) Sie sind in \
  dem Sinne geheim, dass sie weder in ihrer Gesamtheit noch in der genauen Anordnung und \
  Zusammensetzung ihrer Bestandteile den Personen in den Kreisen, die üblicherweise mit dieser Art \
  von Informationen umgehen, allgemein bekannt oder ohne weiteres zugänglich sind; b) sie sind von \
  kommerziellem Wert, weil sie geheim sind; c) sie sind Gegenstand von den Umständen \
  entsprechenden angemessenen Geheimhaltungsmaßnahmen durch die Person, die die rechtmäßige \
  Kontrolle über die Informationen besitzt;"

def art2_2_bis_4 : Zitat := zitat "32016L0943" "Art. 2 Nr. 2–4"
  "„Inhaber eines Geschäftsgeheimnisses“ jede natürliche oder juristische Person, die die \
  rechtmäßige Kontrolle über ein Geschäftsgeheimnis besitzt; 3. „Rechtsverletzer“ jede natürliche \
  oder juristische Person, die auf rechtswidrige Weise Geschäftsgeheimnisse erworben, genutzt oder \
  offengelegt hat; 4. „rechtsverletzende Produkte“ Produkte, deren Konzeption, Merkmale, \
  Funktionsweise, Herstellungsprozess oder Marketing in erheblichem Umfang auf rechtswidrig \
  erworbenen, genutzten oder offengelegten Geschäftsgeheimnissen beruhen."

def art3_1 : Zitat := zitat "32016L0943" "Art. 3 Abs. 1"
  "Der Erwerb eines Geschäftsgeheimnisses gilt als rechtmäßig, wenn das Geschäftsgeheimnis auf \
  eine der folgenden Weisen erlangt wird: a) unabhängige Entdeckung oder Schöpfung; b) \
  Beobachtung, Untersuchung, Rückbau oder Testen eines Produkts oder Gegenstands, das bzw. der \
  öffentlich verfügbar gemacht wurde oder sich im rechtmäßigen Besitz des Erwerbers der \
  Information befindet, der keiner rechtsgültigen Pflicht zur Beschränkung des Erwerbs des \
  Geschäftsgeheimnisses unterliegt; c) Inanspruchnahme des Rechts der Arbeitnehmer oder \
  Arbeitnehmervertreter auf Information und Anhörung gemäß dem Unionsrecht sowie gemäß den \
  Rechtsvorschriften und den Gepflogenheiten der Mitgliedstaaten, d) jede andere Vorgehensweise, \
  die unter den gegebenen Umständen mit einer seriösen Geschäftspraxis vereinbar ist."

def art3_2 : Zitat := zitat "32016L0943" "Art. 3 Abs. 2"
  "Der Erwerb, die Nutzung oder die Offenlegung eines Geschäftsgeheimnisses gilt insofern als \
  rechtmäßig, als der Erwerb, die Nutzung oder die Offenlegung durch Unionsrecht oder nationales \
  Recht vorgeschrieben oder erlaubt ist."

def art4_1_2 : Zitat := zitat "32016L0943" "Art. 4 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass die Inhaber von Geschäftsgeheimnissen berechtigt sind, \
  die in dieser Richtlinie vorgesehenen Maßnahmen, Verfahren und Rechtsbehelfe zu beantragen, um \
  einen rechtswidrigen Erwerb, eine rechtswidrige Nutzung oder eine rechtswidrige Offenlegung \
  ihres Geschäftsgeheimnisses zu verhindern oder eine Entschädigung zu erlangen. (2) Der Erwerb \
  eines Geschäftsgeheimnisses ohne Zustimmung des Inhabers des Geschäftsgeheimnisses gilt als \
  rechtswidrig, wenn er erfolgt durch a) unbefugten Zugang zu, unbefugte Aneignung oder \
  unbefugtes Kopieren von Dokumenten, Gegenständen, Materialien, Stoffen oder elektronischen \
  Dateien, die der rechtmäßigen Kontrolle durch den Inhaber des Geschäftsgeheimnisses unterliegen \
  und die das Geschäftsgeheimnis enthalten oder aus denen sich das Geschäftsgeheimnis ableiten \
  lässt; b) jedes sonstige Verhalten, das unter den jeweiligen Umständen als mit einer seriösen \
  Geschäftspraxis nicht vereinbar gilt."

def art4_3 : Zitat := zitat "32016L0943" "Art. 4 Abs. 3"
  "Die Nutzung oder Offenlegung eines Geschäftsgeheimnisses gilt als rechtswidrig, wenn sie ohne \
  Zustimmung des Inhabers des Geschäftsgeheimnisses durch eine Person erfolgt, von der sich \
  erweist, dass auf sie eine der folgenden Bedingungen zutrifft: a) Sie hat das Geschäftsgeheimnis \
  auf rechtswidrige Weise erworben. b) Sie verstößt gegen eine Vertraulichkeitsvereinbarung oder \
  eine sonstige Verpflichtung, das Geschäftsgeheimnis nicht offenzulegen. c) Sie verstößt gegen \
  eine vertragliche oder sonstige Verpflichtung zur Beschränkung der Nutzung des \
  Geschäftsgeheimnisses."

def art4_4 : Zitat := zitat "32016L0943" "Art. 4 Abs. 4"
  "Ebenfalls als rechtswidrig gilt der Erwerb, die Nutzung oder die Offenlegung eines \
  Geschäftsgeheimnisses, wenn eine Person zum Zeitpunkt des Erwerbs, der Nutzung oder der \
  Offenlegung wusste oder unter den gegebenen Umständen hätte wissen müssen, dass sie unmittelbar \
  oder mittelbar über eine andere Person in den Besitz des Geschäftsgeheimnisses gelangt war, die \
  dieses rechtswidrig im Sinne des Absatzes 3 genutzt oder offengelegt hat."

def art4_5 : Zitat := zitat "32016L0943" "Art. 4 Abs. 5"
  "Das Herstellen, Anbieten oder Inverkehrbringen von rechtsverletzenden Produkten oder die \
  Einfuhr, Ausfuhr oder Lagerung von rechtsverletzenden Produkten für diese Zwecke stellt \
  ebenfalls eine rechtswidrige Nutzung eines Geschäftsgeheimnisses dar, wenn die Person, die diese \
  Tätigkeiten durchführt, wusste oder unter den gegebenen Umständen hätte wissen müssen, dass das \
  Geschäftsgeheimnis rechtswidrig im Sinne des Absatzes 3 genutzt wurde."

def art5_ausnahmen : Zitat := zitat "32016L0943" "Art. 5"
  "Die Mitgliedstaaten stellen sicher, dass ein Antrag auf die in dieser Richtlinie vorgesehenen \
  Maßnahmen, Verfahren und Rechtsbehelfe abgelehnt wird, wenn der angebliche Erwerb oder die \
  angebliche Nutzung oder Offenlegung des Geschäftsgeheimnisses in einem der folgenden Fälle \
  erfolgt ist: a) zur Ausübung des Rechts der freien Meinungsäußerung und der Informationsfreiheit \
  gemäß der Charta, einschließlich der Achtung der Freiheit und der Pluralität der Medien; b) zur \
  Aufdeckung eines beruflichen oder sonstigen Fehlverhaltens oder einer illegalen Tätigkeit, \
  sofern der Antragsgegner in der Absicht gehandelt hat, das allgemeine öffentliche Interesse zu \
  schützen; c) Offenlegung durch Arbeitnehmer gegenüber ihren Vertretern im Rahmen der \
  rechtmäßigen Erfüllung der Aufgaben dieser Vertreter gemäß dem Unionsrecht oder dem nationalen \
  Recht, sofern die Offenlegung zur Erfüllung dieser Aufgaben erforderlich war; d) zum Schutz \
  eines durch das Unionsrecht oder das nationale Recht anerkannten legitimen Interesses."

/-! ## Art. 1: Gespaltene Harmonisierung, Unberührtheitsbereiche und Arbeitnehmermobilität -/

/-- Operative Einzelbestimmungen der RL (EU) 2016/943 zur exakten Abbildung des
    Obergrenzenkatalogs in Art. 1 Abs. 1 UAbs. 2. -/
inductive NormInRichtlinie where
  | art2_1_begriff
  | art3_rechtmaessigerErwerb
  | art4_rechtswidrigerErwerb
  | art5_ausnahmen
  | art6_allgemeineVerpflichtung
  | art7_1_verhaeltnismaessigkeit
  | art7_2_missbrauchKlage
  | art8_verjaehrung
  | art9_1_uabs1_vertraulichkeit
  | art9_1_uabs2_fortbestandUndEnde
  | art9_2_vertraulichkeitsclub
  | art9_3_abwaegungVertraulichkeit
  | art9_4_datenschutz
  | art10_1_vorlaeufigeMassnahmen
  | art10_2_sicherheitsleistungAlternative
  | art11_vorlaeufigeSchutzmassnahmen
  | art12_endgueltigeMassnahmen
  | art13_endgueltigeSchutzmassnahmen
  | art14_schadensersatz
  | art15_1_2_veroeffentlichung
  | art15_3_veroeffentlichungAbwaegung
  | art16_sanktionen
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1 UAbs. 2 (wörtlicher Katalog in DE, EN und FR): Gehört die Vorschrift zu den
    zwingenden Obergrenzen (Schutzschranken zugunsten Dritter und Antragsgegner), die ein
    Mitgliedstaat auch bei einem „weitergehenden Schutz“ von Geschäftsgeheimnissen zwingend
    einhalten muss?
    Bemerkenswert: `Art. 7 Abs. 2` und `Art. 9 Abs. 2` (einschl. der Mindestteilnehmerzahl in
    Art. 9 Abs. 2 UAbs. 3) fehlen in diesem Katalog in allen geprüften Sprachfassungen! -/
def istObergrenzeArt1Abs1Uabs2 : NormInRichtlinie → Bool
  | .art3_rechtmaessigerErwerb => true
  | .art5_ausnahmen => true
  | .art6_allgemeineVerpflichtung => true
  | .art7_1_verhaeltnismaessigkeit => true
  | .art8_verjaehrung => true
  | .art9_1_uabs2_fortbestandUndEnde => true
  | .art9_3_abwaegungVertraulichkeit => true
  | .art9_4_datenschutz => true
  | .art10_2_sicherheitsleistungAlternative => true
  | .art11_vorlaeufigeSchutzmassnahmen => true
  | .art13_endgueltigeSchutzmassnahmen => true
  | .art15_3_veroeffentlichungAbwaegung => true
  | _ => false

/-- Art. 1 Abs. 1 UAbs. 2: Ist eine mitgliedstaatliche Vorschrift mit weitergehendem Schutz für
    Geschäftsgeheimnisinhaber zulässig?
    * Verletzt oder unterschreitet sie eine im Obergrenzenkatalog des Art. 1 Abs. 1 UAbs. 2
      genannte Schutzvorschrift: zwingend `.nein`.
    * Wahrt sie die betroffene Norm: hängt von der Beachtung des AEUV (`aeuvKonform`) ab.
    * Betrifft sie eine nicht im Obergrenzenkatalog genannte Vorschrift (wie `Art. 9 Abs. 2` oder
      `Art. 7 Abs. 2`) und weicht von dieser ab: `.offen` (systematische Auslegungsfrage, ob
      Art. 1 Abs. 1 UAbs. 2 trotz der Pflichtform „Die Mitgliedstaaten stellen sicher“ eine
      Verschärfung zulässt oder ob Art. 9 Abs. 3 / Art. 47 GRC dies sperrt). -/
def weitergehenderNationalerSchutzZulaessig (norm : NormInRichtlinie)
    (weichtVonNormZulastenGegenseiteAb : Bool) (aeuvKonform : Option Bool) : Ergebnis :=
  if weichtVonNormZulastenGegenseiteAb then
    if istObergrenzeArt1Abs1Uabs2 norm then .nein
    else
      match aeuvKonform with
      | some false => .nein
      | _ => .offen
  else
    optionZuErgebnis aeuvKonform

/-- Die vier ausdrücklich unberührten Rechtsbereiche in Art. 1 Abs. 2 Buchst. a–d. -/
inductive UnberuehrterBereichArt1Abs2 where
  /-- Buchst. a: Recht der freien Meinungsäußerung und Informationsfreiheit (Charta), einschl.
      Freiheit und Pluralität der Medien. -/
  | meinungsUndMedienfreiheit
  /-- Buchst. b: Unions- oder nationale Vorschriften zur Offenlegung gegenüber Öffentlichkeit,
      Verwaltungsbehörden oder Gerichten aus Gründen des öffentlichen Interesses. -/
  | gesetzlicheOffenlegungspflichtOeffentlichesInteresse
  /-- Buchst. c: Unions- oder nationale Vorschriften über Offenlegung von Unternehmensangaben
      durch EU-Organe und -Einrichtungen oder nationale Behörden. -/
  | behoerdlicheOffenlegungVorgelegterInformationen
  /-- Buchst. d: Autonomie der Sozialpartner und Recht auf Kollektivverträge. -/
  | autonomieSozialpartnerUndKollektivvertraege
deriving DecidableEq, Repr

/-- Art. 1 Abs. 2: Berührt die RL (EU) 2016/943 einen der vier genannten Bereiche? Stets `false`. -/
def beruehrtBereichArt1Abs2 (_ : UnberuehrterBereichArt1Abs2) : Bool := false

/-- Geschützte Konstellationen der Arbeitnehmermobilität nach Art. 1 Abs. 3 Buchst. a–c. -/
inductive ArbeitnehmerMobilitaetArt1Abs3 where
  /-- Buchst. a: Nutzung von Informationen, die kein Geschäftsgeheimnis nach Art. 2 Nr. 1 sind. -/
  | nutzungNichtGeschaeftsgeheimnis
  /-- Buchst. b: Nutzung ehrlich erworbener Erfahrungen und Fähigkeiten aus normaler Tätigkeit. -/
  | nutzungEhrlichErworbenerErfahrungenUndFaehigkeiten
  /-- Buchst. c: Zusätzliche arbeitsvertragliche Beschränkungen ohne Grundlage im Unions- oder
      nationalen Recht. -/
  | zusaetzlicheArbeitsvertraglicheBeschraenkungOhneRechtsgrundlage
deriving DecidableEq, Repr

/-- Art. 1 Abs. 3: Bietet die RL (EU) 2016/943 eine Grundlage zur Beschränkung der
    Arbeitnehmermobilität in den Konstellationen Buchst. a–c? Stets `.nein`. -/
def bietetGrundlageFuerMobilitaetsbeschraenkung (_ : ArbeitnehmerMobilitaetArt1Abs3) : Ergebnis :=
  .nein

/-! ## Art. 2: Begriffsbestimmungen (Geschäftsgeheimnis, Inhaber, Rechtsverletzer, Produkte) -/

/-- Prüfungseingaben für das Vorliegen eines Geschäftsgeheimnisses nach Art. 2 Nr. 1 Buchst. a–c
    i. V. m. ErwG 14. Alle wertenden oder tatsächlichen Merkmale sind explizit als `Option Bool`
    ohne versteckte Standardwerte modelliert. -/
structure GeschaeftsgeheimnisKriterien where
  /-- Art. 2 Nr. 1 Buchst. a: Weder insgesamt noch in genauer Anordnung/Zusammensetzung den
      üblicherweise damit umgehenden Kreisen allgemein bekannt oder ohne weiteres zugänglich? -/
  geheim : Option Bool
  /-- Art. 2 Nr. 1 Buchst. b: Von (realem oder potenziellem) kommerziellem Wert, *weil* geheim? -/
  kommerziellerWertWeilGeheim : Option Bool
  /-- Art. 2 Nr. 1 Buchst. c: Gegenstand von den Umständen entsprechenden angemessenen
      Geheimhaltungsmaßnahmen? -/
  angemesseneGeheimhaltungsmassnahmen : Option Bool
  /-- Art. 2 Nr. 1 Buchst. c & Nr. 2: Erfolgen die Maßnahmen durch die Person mit rechtmäßiger
      Kontrolle über die Information? -/
  rechtmaessigeKontrolle : Option Bool
  /-- ErwG 14 & Art. 1 Abs. 3 Buchst. b: Handelt es sich lediglich um belanglose Informationen
      oder im normalen Tätigkeitsverlauf erworbene Erfahrungen/Qualifikationen von Beschäftigten?
      (`none` → ehrlich `.offen`, sofern kein sonstiges Kriterium bereits `.nein` ergibt). -/
  nurBelanglosOderNormaleBerufserfahrung : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 1 i. V. m. ErwG 14: Erfüllen die Informationen sämtliche kumulativen Kriterien
    eines Geschäftsgeheimnisses? -/
def istGeschaeftsgeheimnis (k : GeschaeftsgeheimnisKriterien) : Ergebnis :=
  undErgebnis (optionNichtZuErgebnis k.nurBelanglosOderNormaleBerufserfahrung)
    (undErgebnis (optionZuErgebnis k.geheim)
      (undErgebnis (optionZuErgebnis k.kommerziellerWertWeilGeheim)
        (undErgebnis (optionZuErgebnis k.angemesseneGeheimhaltungsmassnahmen)
          (optionZuErgebnis k.rechtmaessigeKontrolle))))

/-- Art. 2 Nr. 2: Ist eine Person Inhaber eines Geschäftsgeheimnisses? -/
def istInhaberGeschaeftsgeheimnis (k : GeschaeftsgeheimnisKriterien)
    (personHatRechtmaessigeKontrolle : Option Bool) : Ergebnis :=
  undErgebnis (istGeschaeftsgeheimnis k) (optionZuErgebnis personHatRechtmaessigeKontrolle)

/-- Art. 2 Nr. 4: Handelt es sich um „rechtsverletzende Produkte“?
    Erfordert, dass Konzeption, Merkmale, Funktionsweise, Herstellungsprozess oder Marketing
    „in erheblichem Umfang“ auf rechtswidrig erworbenen, genutzten oder offengelegten
    Geschäftsgeheimnissen beruhen (`beruhtInErheblichemUmfang : Option Bool`). -/
def istRechtsverletzendesProdukt (geschaeftsgeheimnisRechtswidrigBetroffen : Ergebnis)
    (beruhtInErheblichemUmfang : Option Bool) : Ergebnis :=
  undErgebnis geschaeftsgeheimnisRechtswidrigBetroffen (optionZuErgebnis beruhtInErheblichemUmfang)

/-! ## Art. 3: Rechtmäßiger Erwerb, rechtmäßige Nutzung und rechtmäßige Offenlegung -/

/-- Auslegungslesart zur Reichweite vertraglicher Reverse-Engineering-Beschränkungen nach
    Art. 3 Abs. 1 Buchst. b i. V. m. ErwG 16 (sprachlich identische Satzstruktur in DE, EN, FR). -/
inductive LesartReverseEngineeringVertrag where
  /-- Grammatisch-enge Lesart: Der Nebensatz „der keiner rechtsgültigen Pflicht zur Beschränkung
      des Erwerbs des Geschäftsgeheimnisses unterliegt“ bezieht sich allein auf die zweite
      Alternative (nicht öffentlich verfügbare Produkte im rechtmäßigen Besitz, z. B. geleaste
      Prototypen); bei öffentlich verfügbar gemachten Produkten ist Reverse Engineering stets
      rechtmäßig. -/
  | nurBeiNichtOeffentlichemBesitz
  /-- Weite Lesart (ErwG 16 Satz 3–4): Eine rechtlich gültige vertragliche Abweichung (soweit
      nicht durch vorrangiges Unions- oder nationales Recht wie Software-RL 2009/24/EG oder
      Data Act ausgeschlossen) beschränkt Reverse Engineering auch bei öffentlich verfügbar
      gemachten Produkten. -/
  | auchBeiOeffentlichVerfuegbaremProdukt
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Reverse Engineering nach Art. 3 Abs. 1 Buchst. b i. V. m. ErwG 16. -/
structure ReverseEngineeringLage where
  /-- Wurde das Produkt oder der Gegenstand öffentlich verfügbar gemacht? -/
  oeffentlichVerfuegbar : Bool
  /-- Befindet sich das Produkt oder der Gegenstand im rechtmäßigen Besitz des Erwerbers? -/
  rechtmaessigerBesitz : Bool
  /-- Besteht eine vertragliche Pflicht zur Beschränkung des Erwerbs des Geschäftsgeheimnisses
      (Reverse-Engineering-Verbot)? -/
  vertraglichesVerbotVereinbart : Bool
  /-- Art. 3 Abs. 1 Buchst. b & ErwG 16 Satz 4: Ist eine etwaige vertragliche Beschränkung
      nach dem anwendbaren Unions- oder nationalen Recht (z. B. Software-RL, Kartellrecht,
      AGB-Kontrolle, Data Act) „rechtsgültig“? (`none` → `.offen`). -/
  vertraglichesVerbotRechtsgueltig : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 Buchst. b: Ist der Erwerb durch Beobachtung, Untersuchung, Rückbau oder Testen
    (Reverse Engineering) nach Art. 3 Abs. 1 Buchst. b rechtmäßig?
    Hinweis: `.nein` bedeutet allein, dass die Rechtmäßigkeitsfiktion des Art. 3 Abs. 1 Buchst. b
    nicht greift; ob der Erwerb rechtswidrig ist, richtet sich ausschließlich nach Art. 4. -/
def reverseEngineeringRechtmaessig (l : LesartReverseEngineeringVertrag)
    (r : ReverseEngineeringLage) : Ergebnis :=
  if !r.oeffentlichVerfuegbar && !r.rechtmaessigerBesitz then .nein
  else
    let pflichtRelevant : Bool :=
      match l with
      | .nurBeiNichtOeffentlichemBesitz => !r.oeffentlichVerfuegbar
      | .auchBeiOeffentlichVerfuegbaremProdukt => true
    if !pflichtRelevant || !r.vertraglichesVerbotVereinbart then .ja
    else optionNichtZuErgebnis r.vertraglichesVerbotRechtsgueltig

/-- Erwerbswege nach Art. 3 Abs. 1 Buchst. a–d. -/
inductive ErwerbswegArt3Abs1 where
  /-- Buchst. a: Unabhängige Entdeckung oder Schöpfung. -/
  | unabhaengigeEntdeckungOderSchoepfung
  /-- Buchst. b: Beobachtung, Untersuchung, Rückbau oder Testen (Reverse Engineering). -/
  | reverseEngineering (lage : ReverseEngineeringLage)
  /-- Buchst. c: Inanspruchnahme des Rechts der Arbeitnehmer oder Arbeitnehmervertreter auf
      Information und Anhörung nach Unionsrecht oder nationalem Recht/Gepflogenheiten. -/
  | arbeitnehmerInformationUndAnhoerung (rechtmaessigAusgeuebt : Option Bool)
  /-- Buchst. d: Jede andere Vorgehensweise, die unter den gegebenen Umständen mit einer seriösen
      Geschäftspraxis vereinbar ist. -/
  | sonstigeSerioeseGeschaeftspraxis (vereinbarMitSerioeserPraxis : Option Bool)
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1: Gilt der Erwerb über den angegebenen Erwerbsweg nach Art. 3 Abs. 1 als
    rechtmäßig?
    Hinweis: `.nein` bedeutet nur, dass dieser Erwerbsweg keine Rechtmäßigkeit nach Art. 3 Abs. 1
    begründet; Rechtswidrigkeit richtet sich allein nach Art. 4. -/
def erwerbRechtmaessigArt3Abs1 (l : LesartReverseEngineeringVertrag) :
    ErwerbswegArt3Abs1 → Ergebnis
  | .unabhaengigeEntdeckungOderSchoepfung => .ja
  | .reverseEngineering lage => reverseEngineeringRechtmaessig l lage
  | .arbeitnehmerInformationUndAnhoerung ok => optionZuErgebnis ok
  | .sonstigeSerioeseGeschaeftspraxis ok => optionZuErgebnis ok

/-- Art. 3 Abs. 2: Gilt Erwerb, Nutzung oder Offenlegung aufgrund einer Vorschrift oder
    Erlaubnis des Unionsrechts oder nationalen Rechts als rechtmäßig?
    Hinweis: Greift insbesondere bei gesetzlichen Datenzugangspflichten (vgl. Brücke zum
    Data Act in `EuLawLean.Geschaeftsgeheimnisse.DatenrechtBruecken`). -/
def handlungRechtmaessigArt3Abs2 (durchUnionsOderNationalesRechtVorgeschriebenOderErlaubt : Option Bool) :
    Ergebnis :=
  optionZuErgebnis durchUnionsOderNationalesRechtVorgeschriebenOderErlaubt

/-! ## Art. 4: Rechtswidriger Erwerb, rechtswidrige Nutzung und rechtswidrige Offenlegung -/

/-- Sachverhalt zur Prüfung des unmittelbaren rechtswidrigen Erwerbs nach Art. 4 Abs. 2. -/
structure ErwerbArt4Abs2Lage where
  /-- Liegt die Zustimmung des Inhabers des Geschäftsgeheimnisses vor? -/
  zustimmungInhaber : Bool
  /-- Art. 3 Abs. 2: Ist der Erwerb durch Unionsrecht oder nationales Recht vorgeschrieben oder
      erlaubt? -/
  gesetzlichErlaubtArt3Abs2 : Option Bool
  /-- Art. 4 Abs. 2 Buchst. a: Unbefugter Zugang zu, unbefugte Aneignung oder unbefugtes
      Kopieren von unter rechtmäßiger Kontrolle stehenden Dokumenten, Gegenständen, Materialien,
      Stoffen oder elektronischen Dateien? -/
  unbefugterZugangAneignungKopieren : Option Bool
  /-- Art. 4 Abs. 2 Buchst. b: Sonstiges Verhalten, das unter den jeweiligen Umständen als mit
      einer seriösen Geschäftspraxis nicht vereinbar gilt? -/
  verstossGegenSerioeseGeschaeftspraxis : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2 i. V. m. Art. 3 Abs. 2: Ist der unmittelbare Erwerb rechtswidrig? -/
def erwerbRechtswidrigArt4Abs2 (e : ErwerbArt4Abs2Lage) : Ergebnis :=
  if e.zustimmungInhaber then .nein
  else
    match e.gesetzlichErlaubtArt3Abs2 with
    | some true => .nein
    | none =>
      match oderErgebnis (optionZuErgebnis e.unbefugterZugangAneignungKopieren)
              (optionZuErgebnis e.verstossGegenSerioeseGeschaeftspraxis) with
      | .nein => .nein
      | _ => .offen
    | some false =>
      oderErgebnis (optionZuErgebnis e.unbefugterZugangAneignungKopieren)
        (optionZuErgebnis e.verstossGegenSerioeseGeschaeftspraxis)

/-- Sachverhalt zur Prüfung der rechtswidrigen Nutzung oder Offenlegung nach Art. 4 Abs. 3. -/
structure NutzungOffenlegungArt4Abs3Lage where
  /-- Liegt die Zustimmung des Inhabers vor? -/
  zustimmungInhaber : Bool
  /-- Art. 3 Abs. 2: Ist Nutzung oder Offenlegung durch Unionsrecht oder nationales Recht
      vorgeschrieben oder erlaubt? -/
  gesetzlichErlaubtArt3Abs2 : Option Bool
  /-- Art. 4 Abs. 3 Buchst. a: Hat die Person das Geschäftsgeheimnis auf rechtswidrige Weise
      erworben? -/
  rechtswidrigErworben : Ergebnis
  /-- Art. 4 Abs. 3 Buchst. b: Verstoß gegen eine Vertraulichkeitsvereinbarung oder sonstige
      Verpflichtung zur Nichtoffenlegung? -/
  verstossGeheimhaltungspflicht : Option Bool
  /-- Art. 4 Abs. 3 Buchst. c: Verstoß gegen eine vertragliche oder sonstige Verpflichtung zur
      Beschränkung der Nutzung? -/
  verstossNutzungsbeschraenkung : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 3 i. V. m. Art. 3 Abs. 2: Ist die Nutzung oder Offenlegung rechtswidrig? -/
def nutzungOderOffenlegungRechtswidrigArt4Abs3 (n : NutzungOffenlegungArt4Abs3Lage) : Ergebnis :=
  if n.zustimmungInhaber then .nein
  else
    let tatbestand :=
      oderErgebnis n.rechtswidrigErworben
        (oderErgebnis (optionZuErgebnis n.verstossGeheimhaltungspflicht)
          (optionZuErgebnis n.verstossNutzungsbeschraenkung))
    match n.gesetzlichErlaubtArt3Abs2 with
    | some true => .nein
    | some false => tatbestand
    | none =>
      match tatbestand with
      | .nein => .nein
      | _ => .offen

/-- Sachverhalt zur mittelbaren Drittverletzung (Erwerb, Nutzung oder Offenlegung über eine
    rechtswidrig handelnde Mittelsperson) nach Art. 4 Abs. 4.
    Das normative Element „unter den gegebenen Umständen hätte wissen müssen“ wird ehrlich als
    `Option Bool` geführt (`none` → `.offen`, sofern keine positive Kenntnis `wusste = true`). -/
structure DritterKenntnisArt4Abs4Lage where
  /-- Erlangung unmittelbar oder mittelbar über eine andere Person, die das Geschäftsgeheimnis
      rechtswidrig i. S. d. Art. 4 Abs. 3 genutzt oder offengelegt hat? -/
  ueberRechtswidrigHandelndenDrittenAbs3 : Option Bool
  /-- Positive Kenntnis zum Zeitpunkt des Erwerbs, der Nutzung oder der Offenlegung? -/
  wussteZumZeitpunkt : Bool
  /-- Hätte die Person es unter den gegebenen Umständen zum Zeitpunkt des Erwerbs, der Nutzung
      oder der Offenlegung wissen müssen? (`none` → `.offen`). -/
  haetteWissenMuessenZumZeitpunkt : Option Bool
  /-- Art. 3 Abs. 2: Gesetzlich vorgeschrieben oder erlaubt? -/
  gesetzlichErlaubtArt3Abs2 : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 4: Ist Erwerb, Nutzung oder Offenlegung durch den Dritten rechtswidrig? -/
def dritterHandlungRechtswidrigArt4Abs4 (d : DritterKenntnisArt4Abs4Lage) : Ergebnis :=
  let kenntnis : Ergebnis :=
    if d.wussteZumZeitpunkt then .ja
    else optionZuErgebnis d.haetteWissenMuessenZumZeitpunkt
  let tatbestand := undErgebnis (optionZuErgebnis d.ueberRechtswidrigHandelndenDrittenAbs3) kenntnis
  match d.gesetzlichErlaubtArt3Abs2 with
  | some true => .nein
  | some false => tatbestand
  | none =>
    match tatbestand with
    | .nein => .nein
    | _ => .offen

/-- Tätigkeiten mit rechtsverletzenden Produkten nach Art. 4 Abs. 5. -/
inductive ProduktTaetigkeitArt4Abs5 where
  | herstellen
  | anbieten
  | inverkehrbringen
  | einfuhrFuerDieseZwecke
  | ausfuhrFuerDieseZwecke
  | lagerungFuerDieseZwecke
deriving DecidableEq, Repr

/-- Sachverhalt zur rechtswidrigen Nutzung über rechtsverletzende Produkte nach Art. 4 Abs. 5. -/
structure RechtsverletzendeProdukteArt4Abs5Lage where
  taetigkeit : ProduktTaetigkeitArt4Abs5
  /-- Erfüllt das Produkt die Definition des Art. 2 Nr. 4 („in erheblichem Umfang“)? -/
  produktIstRechtsverletzend : Ergebnis
  /-- Positive Kenntnis der handelnden Person, dass das Geschäftsgeheimnis rechtswidrig i. S. d.
      Art. 4 Abs. 3 genutzt wurde? -/
  wussteUmRechtswidrigeNutzungAbs3 : Bool
  /-- Hätte die handelnde Person unter den gegebenen Umständen wissen müssen, dass das
      Geschäftsgeheimnis rechtswidrig i. S. d. Art. 4 Abs. 3 genutzt wurde? (`none` → `.offen`). -/
  haetteWissenMuessenAbs3 : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 5: Stellt die Produkt-Tätigkeit eine rechtswidrige Nutzung eines
    Geschäftsgeheimnisses dar? -/
def produkthandlungRechtswidrigArt4Abs5 (p : RechtsverletzendeProdukteArt4Abs5Lage) : Ergebnis :=
  let kenntnis : Ergebnis :=
    if p.wussteUmRechtswidrigeNutzungAbs3 then .ja
    else optionZuErgebnis p.haetteWissenMuessenAbs3
  undErgebnis p.produktIstRechtsverletzend kenntnis

/-! ## Art. 5: Zwingende Ausnahmen (Pflicht zur Antragsablehnung) -/

/-- Sachverhalt zu den vier zwingenden Ablehnungsgründen des Art. 5 Buchst. a–d. -/
structure AusnahmePruefungArt5 where
  /-- Buchst. a: Ausübung des Rechts der freien Meinungsäußerung und Informationsfreiheit gemäß
      der Charta (Art. 11 GRC), einschl. Freiheit und Pluralität der Medien? -/
  meinungsUndMedienfreiheit : Option Bool
  /-- Buchst. b (objektiv): Aufdeckung eines beruflichen oder sonstigen Fehlverhaltens oder einer
      illegalen Tätigkeit? -/
  whistleblowingFehlverhaltenOderIllegal : Option Bool
  /-- Buchst. b (subjektiv): Hat der Antragsgegner *in der Absicht gehandelt*, das allgemeine
      öffentliche Interesse zu schützen? (FR: „à condition que le défendeur ait agi dans le but de
      protéger l'intérêt public général“; im Anwendungsbereich der Hinweisgeber-RL (EU) 2019/1937
      greift deren Auffangregel Art. 21 Abs. 7 UAbs. 2 über Art. 3 Abs. 2 RL (EU) 2016/943
      motivunabhängig, während außerhalb ihres Anwendungsbereichs nach ErwG 98 Satz 5 RL (EU)
      2019/1937 weiterhin RL (EU) 2016/943 gilt.) -/
  whistleblowingAbsichtOeffentlichesInteresse : Option Bool
  /-- Buchst. c (Rahmen): Offenlegung durch Arbeitnehmer gegenüber ihren Vertretern im Rahmen
      der rechtmäßigen Erfüllung der Aufgaben dieser Vertreter? -/
  arbeitnehmerAnVertreterRechtmaessig : Option Bool
  /-- Buchst. c (Erforderlichkeit): War die Offenlegung zur Erfüllung dieser Aufgaben
      erforderlich? -/
  arbeitnehmerOffenlegungErforderlich : Option Bool
  /-- Buchst. d: Zum Schutz eines durch das Unionsrecht oder das nationale Recht anerkannten
      legitimen Interesses? -/
  anerkanntesLegitimesInteresse : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Buchst. b: Ist die Whistleblowing-Ausnahme erfüllt? Erfordert kumulativ sowohl ein
    Fehlverhalten / eine illegale Tätigkeit als auch die subjektive Absicht zum Schutz des
    allgemeinen öffentlichen Interesses. -/
def ausnahmeWhistleblowingArt5b (a : AusnahmePruefungArt5) : Ergebnis :=
  undErgebnis (optionZuErgebnis a.whistleblowingFehlverhaltenOderIllegal)
    (optionZuErgebnis a.whistleblowingAbsichtOeffentlichesInteresse)

/-- Art. 5 Buchst. c: Ist die Ausnahme für die Offenlegung durch Arbeitnehmer gegenüber ihren
    Vertretern erfüllt? -/
def ausnahmeArbeitnehmerVertreterArt5c (a : AusnahmePruefungArt5) : Ergebnis :=
  undErgebnis (optionZuErgebnis a.arbeitnehmerAnVertreterRechtmaessig)
    (optionZuErgebnis a.arbeitnehmerOffenlegungErforderlich)

/-- Art. 5 Buchst. a–d: Muss ein Antrag auf Maßnahmen, Verfahren und Rechtsbehelfe nach dieser
    Richtlinie zwingend abgelehnt werden?
    Greift auch nur einer der vier Tatbestände (`.ja`), lautet das Ergebnis zwingend `.ja`. -/
def antragMussAbgelehntWerdenArt5 (a : AusnahmePruefungArt5) : Ergebnis :=
  oderErgebnis (optionZuErgebnis a.meinungsUndMedienfreiheit)
    (oderErgebnis (ausnahmeWhistleblowingArt5b a)
      (oderErgebnis (ausnahmeArbeitnehmerVertreterArt5c a)
        (optionZuErgebnis a.anerkanntesLegitimesInteresse)))

/-- Gesamtprüfung eines Abhilfeanspruchs nach Art. 2 Nr. 1, Art. 4 und Art. 5:
    Besteht dem Grunde nach ein durchsetzbarer Anspruch (Geschäftsgeheimnis vorhanden ∧
    rechtswidriges Verhalten ∧ keine zwingende Ausnahme nach Art. 5)? -/
def schutzanspruchDemGrundeNach (geheimnis : GeschaeftsgeheimnisKriterien)
    (verhaltenRechtswidrig : Ergebnis) (ausnahme : AusnahmePruefungArt5) : Ergebnis :=
  undErgebnis (istGeschaeftsgeheimnis geheimnis)
    (undErgebnis verhaltenRechtswidrig
      (nichtErgebnis (antragMussAbgelehntWerdenArt5 ausnahme)))

/-! ## Beweise, Nicht-Leerheits-Zeugen und Grenzfälle -/

/-- Art. 1 Abs. 1 UAbs. 2: Vollständige Verifikation des zwingenden Obergrenzenkatalogs über alle
    Konstruktoren von `NormInRichtlinie` einschließlich der Auslassung von Art. 7 Abs. 2 und
    Art. 9 Abs. 2. -/
theorem art1_1_uabs2_obergrenzen_katalog :
    ∀ n : NormInRichtlinie,
      istObergrenzeArt1Abs1Uabs2 n = true ↔
        n ∈ [ NormInRichtlinie.art3_rechtmaessigerErwerb
            , .art5_ausnahmen
            , .art6_allgemeineVerpflichtung
            , .art7_1_verhaeltnismaessigkeit
            , .art8_verjaehrung
            , .art9_1_uabs2_fortbestandUndEnde
            , .art9_3_abwaegungVertraulichkeit
            , .art9_4_datenschutz
            , .art10_2_sicherheitsleistungAlternative
            , .art11_vorlaeufigeSchutzmassnahmen
            , .art13_endgueltigeSchutzmassnahmen
            , .art15_3_veroeffentlichungAbwaegung ] := by
  intro n
  cases n <;> decide

/-- Art. 1 Abs. 1 UAbs. 2: Jede Abweichung zulasten der Gegenseite von einer Katalogvorschrift
    ist auch bei AEUV-Konformität zwingend unzulässig (`.nein`); bei ausgelassenen Normen wie
    Art. 9 Abs. 2 bleibt die Frage ehrlich `.offen`. -/
theorem art1_1_uabs2_sperrwirkung :
    weitergehenderNationalerSchutzZulaessig .art5_ausnahmen true (some true) = .nein ∧
    weitergehenderNationalerSchutzZulaessig .art8_verjaehrung true (some true) = .nein ∧
    weitergehenderNationalerSchutzZulaessig .art9_2_vertraulichkeitsclub true (some true) = .offen ∧
    weitergehenderNationalerSchutzZulaessig .art14_schadensersatz false (some true) = .ja ∧
    weitergehenderNationalerSchutzZulaessig .art14_schadensersatz false none = .offen := by
  decide

/-- Art. 1 Abs. 2 und Abs. 3: Unberührtheit aller vier Bereiche sowie absolutes Verbot einer
    auf diese Richtlinie gestützten Beschränkung der Arbeitnehmermobilität. -/
theorem art1_2_und_3_schranken (b : UnberuehrterBereichArt1Abs2)
    (m : ArbeitnehmerMobilitaetArt1Abs3) :
    beruehrtBereichArt1Abs2 b = false ∧
    bietetGrundlageFuerMobilitaetsbeschraenkung m = .nein := by
  cases b <;> cases m <;> decide

/-- Art. 2 Nr. 1: Kumulativität der drei Tatbestandsmerkmale und ehrliches `.offen` bei
    ungeklärten unbestimmten Rechtsbegriffen (insb. „angemessene Geheimhaltungsmaßnahmen“ sowie
    Abgrenzung zu belanglosen Informationen / normaler Berufserfahrung nach ErwG 14). -/
theorem art2_1_kumulativ_und_offen :
    -- Positivzeuge: alle Kriterien erfüllt
    istGeschaeftsgeheimnis ⟨some true, some true, some true, some true, some false⟩ = .ja ∧
    -- Fehlende angemessene Geheimhaltungsmaßnahmen → kein Geschäftsgeheimnis
    istGeschaeftsgeheimnis ⟨some true, some true, some false, some true, some false⟩ = .nein ∧
    -- Ungeklärte Angemessenheit der Geheimhaltungsmaßnahmen → ehrlich `.offen`
    istGeschaeftsgeheimnis ⟨some true, some true, none, some true, some false⟩ = .offen ∧
    -- Fehlender kommerzieller Wert → kein Geschäftsgeheimnis
    istGeschaeftsgeheimnis ⟨some true, some false, some true, some true, some false⟩ = .nein ∧
    -- Normale Berufserfahrung (ErwG 14 / Art. 1 Abs. 3 Buchst. b) → ausgeschlossen
    istGeschaeftsgeheimnis ⟨some true, some true, some true, some true, some true⟩ = .nein ∧
    -- Abgrenzung zu bloßer Berufserfahrung ungeklärt → ehrlich `.offen`
    istGeschaeftsgeheimnis ⟨some true, some true, some true, some true, none⟩ = .offen := by
  decide

/-- Art. 2 Nr. 1: Struktursatz — `.ja` erfordert alle vier positiven Merkmale sowie Ausschluss
    bloßer Berufserfahrung/Belanglosigkeit. -/
theorem art2_1_ja_iff (k : GeschaeftsgeheimnisKriterien) :
    istGeschaeftsgeheimnis k = .ja ↔
      k.nurBelanglosOderNormaleBerufserfahrung = some false ∧
      k.geheim = some true ∧
      k.kommerziellerWertWeilGeheim = some true ∧
      k.angemesseneGeheimhaltungsmassnahmen = some true ∧
      k.rechtmaessigeKontrolle = some true := by
  cases k with
  | mk g w m c b =>
    cases b with
    | none => simp [istGeschaeftsgeheimnis, optionNichtZuErgebnis, undErgebnis_eq_ja]
    | some v =>
      cases v <;>
        simp [istGeschaeftsgeheimnis, optionNichtZuErgebnis, undErgebnis_eq_ja, optionZuErgebnis_eq_ja]

/-- Art. 3 Abs. 1 Buchst. b i. V. m. ErwG 16: Echte Auslegungsdivergenz bei vertraglichem
    Reverse-Engineering-Verbot für ein öffentlich verfügbar gemachtes Produkt; ist das Verbot
    dagegen unwirksam (z. B. wegen vorrangigen Unionsrechts nach ErwG 16 Satz 4), ist Reverse
    Engineering unter beiden Lesarten rechtmäßig. -/
theorem art3_1_b_reverse_engineering_lesarten :
    let oeffentlichMitGueltigemVerbot : ReverseEngineeringLage :=
      ⟨true, true, true, some true⟩
    let oeffentlichMitUnwirksamemVerbot : ReverseEngineeringLage :=
      ⟨true, true, true, some false⟩
    let oeffentlichUngeklaert : ReverseEngineeringLage :=
      ⟨true, true, true, none⟩
    let nichtOeffentlichMitGueltigemVerbot : ReverseEngineeringLage :=
      ⟨false, true, true, some true⟩
    -- Divergenz bei öffentlich verfügbarem Produkt + gültigem Verbot:
    reverseEngineeringRechtmaessig .nurBeiNichtOeffentlichemBesitz oeffentlichMitGueltigemVerbot = .ja ∧
    reverseEngineeringRechtmaessig .auchBeiOeffentlichVerfuegbaremProdukt oeffentlichMitGueltigemVerbot = .nein ∧
    -- Einigkeit bei unwirksamem Verbot (ErwG 16 Satz 4):
    reverseEngineeringRechtmaessig .nurBeiNichtOeffentlichemBesitz oeffentlichMitUnwirksamemVerbot = .ja ∧
    reverseEngineeringRechtmaessig .auchBeiOeffentlichVerfuegbaremProdukt oeffentlichMitUnwirksamemVerbot = .ja ∧
    -- Ehrliches `.offen` bei ungeklärter Rechtsgültigkeit unter weiter Lesart:
    reverseEngineeringRechtmaessig .auchBeiOeffentlichVerfuegbaremProdukt oeffentlichUngeklaert = .offen ∧
    -- Einigkeit bei nicht öffentlich verfügbarem Gegenstand im rechtmäßigen Besitz + gültigem Verbot:
    reverseEngineeringRechtmaessig .nurBeiNichtOeffentlichemBesitz nichtOeffentlichMitGueltigemVerbot = .nein ∧
    reverseEngineeringRechtmaessig .auchBeiOeffentlichVerfuegbaremProdukt nichtOeffentlichMitGueltigemVerbot = .nein ∧
    -- Weder öffentlich verfügbar noch rechtmäßiger Besitz → Art. 3 Abs. 1 Buchst. b greift nicht (Rechtswidrigkeit nur nach Art. 4)
    reverseEngineeringRechtmaessig .nurBeiNichtOeffentlichemBesitz ⟨false, false, false, none⟩ = .nein := by
  decide

/-- Art. 4 Abs. 2 bis Abs. 5: Nicht-Leerheits-Zeugen und ehrliches `.offen` beim normativen
    Sorgfaltsmaßstab „unter den gegebenen Umständen hätte wissen müssen“. -/
theorem art4_rechtswidrigkeit_und_kennenmuessen_offen :
    -- Art. 4 Abs. 2: unbefugtes Kopieren ohne Zustimmung und ohne gesetzliche Erlaubnis → rechtswidrig
    erwerbRechtswidrigArt4Abs2 ⟨false, some false, some true, some false⟩ = .ja ∧
    -- Art. 4 Abs. 2 i. V. m. Art. 3 Abs. 2: gesetzliche Erlaubnis schließt Rechtswidrigkeit aus
    erwerbRechtswidrigArt4Abs2 ⟨false, some true, some true, some true⟩ = .nein ∧
    -- Art. 4 Abs. 4: Drittkenntnis — „hätte wissen müssen“ ungeklärt → ehrlich `.offen`
    dritterHandlungRechtswidrigArt4Abs4 ⟨some true, false, none, some false⟩ = .offen ∧
    dritterHandlungRechtswidrigArt4Abs4 ⟨some true, false, some true, some false⟩ = .ja ∧
    dritterHandlungRechtswidrigArt4Abs4 ⟨some true, false, some false, some false⟩ = .nein ∧
    -- Art. 4 Abs. 5: rechtsverletzende Produkte — „erheblicher Umfang“ oder Kennenmüssen offen → `.offen`
    produkthandlungRechtswidrigArt4Abs5
      ⟨.inverkehrbringen, istRechtsverletzendesProdukt .ja (some true), false, none⟩ = .offen ∧
    produkthandlungRechtswidrigArt4Abs5
      ⟨.inverkehrbringen, istRechtsverletzendesProdukt .ja (some true), true, none⟩ = .ja ∧
    produkthandlungRechtswidrigArt4Abs5
      ⟨.inverkehrbringen, istRechtsverletzendesProdukt .ja (some false), true, some true⟩ = .nein := by
  decide

/-- Art. 5 Buchst. a–d: Zwingende Ablehnung sperrt jeden Schutzanspruch nach Art. 4;
    bei Art. 5 Buchst. b (Whistleblowing) wirkt das subjektive Absichtserfordernis („das allgemeine
    öffentliche Interesse zu schützen“) als eigenständige Hürde neben der objektiven Aufdeckung. -/
theorem art5_zwingende_ablehnung_und_whistleblowing_absicht :
    let geheim : GeschaeftsgeheimnisKriterien := ⟨some true, some true, some true, some true, some false⟩
    let keineAusnahme : AusnahmePruefungArt5 :=
      ⟨some false, some false, some false, some false, some false, some false⟩
    let medienAusnahme : AusnahmePruefungArt5 :=
      ⟨some true, some false, some false, some false, some false, some false⟩
    let whistleblowerMitAbsicht : AusnahmePruefungArt5 :=
      ⟨some false, some true, some true, some false, some false, some false⟩
    let whistleblowerOhneAbsicht : AusnahmePruefungArt5 :=
      ⟨some false, some true, some false, some false, some false, some false⟩
    let whistleblowerAbsichtOffen : AusnahmePruefungArt5 :=
      ⟨some false, some true, none, some false, some false, some false⟩
    -- Ohne Ausnahme: Anspruch dem Grunde nach gegeben
    schutzanspruchDemGrundeNach geheim .ja keineAusnahme = .ja ∧
    -- Art. 5 Buchst. a (Medienfreiheit): zwingende Ablehnung
    antragMussAbgelehntWerdenArt5 medienAusnahme = .ja ∧
    schutzanspruchDemGrundeNach geheim .ja medienAusnahme = .nein ∧
    -- Art. 5 Buchst. b (Whistleblowing): mit öffentlicher Schutzabsicht → zwingende Ablehnung
    antragMussAbgelehntWerdenArt5 whistleblowerMitAbsicht = .ja ∧
    schutzanspruchDemGrundeNach geheim .ja whistleblowerMitAbsicht = .nein ∧
    -- Art. 5 Buchst. b: ohne subjektive Schutzabsicht trotz erwiesener Illegalität → keine Ablehnung nach Buchst. b
    ausnahmeWhistleblowingArt5b whistleblowerOhneAbsicht = .nein ∧
    schutzanspruchDemGrundeNach geheim .ja whistleblowerOhneAbsicht = .ja ∧
    -- Art. 5 Buchst. b: subjektive Schutzabsicht ungeklärt → ehrlich `.offen`
    ausnahmeWhistleblowingArt5b whistleblowerAbsichtOffen = .offen ∧
    schutzanspruchDemGrundeNach geheim .ja whistleblowerAbsichtOffen = .offen := by
  decide

/-- Art. 5: Universeller Sperrsatz — sobald `antragMussAbgelehntWerdenArt5 a = .ja`, scheitert
    der Schutzanspruch unabhängig vom Bestehen des Geschäftsgeheimnisses oder der Rechtswidrigkeit. -/
theorem art5_sperrt_schutzanspruch (g : GeschaeftsgeheimnisKriterien) (r : Ergebnis)
    (a : AusnahmePruefungArt5) (hAus : antragMussAbgelehntWerdenArt5 a = .ja) :
    schutzanspruchDemGrundeNach g r a = .nein := by
  unfold schutzanspruchDemGrundeNach
  rw [hAus]
  cases istGeschaeftsgeheimnis g <;> cases r <;> rfl

end EuLawLean.Geschaeftsgeheimnisse
