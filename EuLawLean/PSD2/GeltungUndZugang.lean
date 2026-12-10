import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Geoblocking.ZahlungUndPassivverkauf
import EuLawLean.Verbraucherrechte.GeltungUndInformation

/-!
# PSD2: Geltungsbereich, Ausnahmen, Surcharging und Open-Banking-Zugang (Art. 1–4, 37–38, 61–63, 65–68 und Anhang I RL (EU) 2015/2366)

Rechtsakt: Richtlinie (EU) 2015/2366 des Europäischen Parlaments und des Rates vom 25. November
2015 über Zahlungsdienste im Binnenmarkt (PSD2), konsolidierte Fassung vom 17. 1. 2025
(`02015L2366-20250117`, einschließlich der Änderungen durch die DORA-Änderungsrichtlinie
RL (EU) 2022/2556 und die Sofortzahlungs-Verordnung (EU) 2024/886 sowie der Berichtigungen
ABl. L 169/2016, L 102/2018 und L 126/2018); ergänzend Erstfassung ABl. L 337 vom 23. 12. 2015,
S. 35 (`32015L2366`) ausschließlich für Erwägungsgründe (ErwG 11, 13, 14, 16, 18, 20, 66, 67, 68,
93) sowie Verbraucherrechte-Richtlinie 2011/83/EU (`02011L0083-20260927`, Art. 19) und
Geoblocking-Verordnung (EU) 2018/302 (importiert über `EuLawLean.Geoblocking.ZahlungUndPassivverkauf`).

Text- und Verweisbefunde im konsolidierten Normtext (`02015L2366-20250117`):
* **Art. 67 Abs. 3 Buchst. a (deutschsprachiger Redaktionsfehler):** Im Artikel über
  *Kontoinformationsdienste* (AISP) verpflichtet die deutsche Fassung ABl. L 337, unverändert
  konsolidiert, den kontoführenden Zahlungsdienstleister, „mit den Zahlungsauslösedienstleistern
  auf sichere Weise“ zu kommunizieren (statt wie in EN „account information service providers“ /
  FR „prestataires de services d'information sur les comptes“ mit den
  *Kontoinformationsdienstleistern*).
* **Art. 3 Buchst. b vs. ErwG 11 (Handelsagentenausnahme bei zweiseitiger Plattform ohne
  Geldverfügung):** Der operative Wortlaut des Art. 3 Buchst. b verlangt Handeln „nur im Namen des
  Zahlers oder nur im Namen des Zahlungsempfängers“, während **ErwG 11 Satz 6** (`32015L2366`)
  zweiseitig tätige Handelsagenten/Plattformen ausdrücklich von der Ausnahme erfasst sieht, sofern
  sie zu keinem Zeitpunkt im Besitz von Kundengeldern sind oder diese kontrollieren (modelliert
  über `LesartHandelsagentArt3b`).
* **Art. 2 Abs. 4 (One-Leg-Ausnahmen — deklaratorisches Art. 62 Abs. 4 vs. echte Ausnahmen in
  Art. 76–77 und Art. 89):** Da Kapitel II der Interbankenentgelt-VO (EU) 2015/751 (Art. 1 Abs. 1)
  und die SEPA-VO (EU) Nr. 260/2012 (Art. 1 Abs. 1) ohnehin nur gelten, wenn *beide* beteiligten
  ZDL (bzw. der einzige ZDL) in der Union ansässig sind, ist eine One-Leg-Konstellation mit
  IFReg-Kap.-II-Karte oder SEPA-Dienst rechtlich ausgeschlossen — der Ausschluss des Art. 62
  Abs. 4 in Art. 2 Abs. 4 wirkt insoweit klarstellend (deklaratorisch), während die
  Direktkostendeckelung nach Art. 62 Abs. 3 Satz 2, die nationale Verbotsoption nach Art. 62
  Abs. 5 sowie im B2C-Bereich Art. 19 RL 2011/83/EU auch auf den Unionsbestandteil von
  One-Leg-Vorgängen anwendbar bleiben. Echte materielle One-Leg-Ausnahmen bewirkt Art. 2 Abs. 4
  hingegen u. a. für **Art. 76–77** (bei Nicht-SEPA-empfängerausgelösten Zahlungen, etwa
  Kartenabbuchungen ohne vorherige Betragsangabe im Drittlandsverkehr) und **Art. 89** (Haftung
  für nicht erfolgte oder fehlerhafte Ausführung).
* **Veraltete Rechtsaktsverweise:** Art. 65 Abs. 3 verweist noch auf die aufgehobene RL 95/46/EG
  (umgeleitet über Art. 94 Abs. 2 DSGVO); **Art. 18 Abs. 6**, Art. 38 Abs. 3 und Art. 61 Abs. 4
  verweisen auf die zum 20. 11. 2026 aufgehobene RL 2008/48/EG (umgeleitet über Art. 47 UAbs. 4
  RL (EU) 2023/2225); Art. 4 Nr. 41–42 verweisen auf die aufgehobene RL 2002/21/EG (umgeleitet
  über Art. 125 RL (EU) 2018/1972).
* **Wirkungslose deutschsprachige Amtsblatt-Tippfehler (deutsche Fassung ABl. L 337, unverändert
  konsolidiert):** `Art. 62 Abs. 4` („festgelegt geregelt werden“), `Art. 65 Abs. 6` („im Sinne im
  Sinne des Artikels 2 Nummer 2 der Richtlinie 2009/110/EG“), `Art. 103 Abs. 1` („zu
  sicherzustellen“) sowie Fußnote `*4` zu `Art. 112` (Änderung der VO (EU) Nr. 1093/2010:
  „Richtlinie 2003/36/EU des Europäischen Parlaments und des Rates vom 26. Juni 2013“ statt
  `2013/36/EU`).

Lesarten:
* `LesartHandelsagentArt3b`:
  - `wortlautArt3bNurEineSeite`: Wortlautnahe Lesart des Art. 3 Buchst. b („nur im Namen des
    Zahlers oder nur im Namen des Zahlungsempfängers“) — zweiseitig tätige Plattformen fallen auch
    ohne Besitz oder Kontrolle von Kundengeldern nicht unter Art. 3 Buchst. b.
  - `erwg11BeideOhneGeldverfuegung`: Erwägungsgrund-11-Lesart (ErwG 11 Satz 6) — zweiseitig tätige
    Handelsagenten/Plattformen unterfallen Art. 3 Buchst. b, solange sie zu keinem Zeitpunkt im
    Besitz von Kundengeldern sind oder diese kontrollieren.

Modelliert:
* **Art. 1 Abs. 1 und Anhang I Nr. 1–8:** Alle sechs Kategorien von Zahlungsdienstleistern und alle
  acht Zahlungsdienste einschließlich Zahlungsauslösediensten (Nr. 7) und Kontoinformationsdiensten
  (Nr. 8).
* **Art. 2 Abs. 1–5:** Räumlicher und währungsbezogener Anwendungsbereich in exakter Trennung
  zwischen Two-Leg- bzw. Ein-ZDL-Vorgängen in Unionswährung (Abs. 2), Two-Leg-Vorgängen in
  Drittstaatswährung (Abs. 3) und **One-Leg-Vorgängen** in allen Währungen (Abs. 4 — u. a.
  deklaratorischer Ausschluss des Art. 62 Abs. 4 sowie materielle Ausschlüsse für Art. 76–77 und
  Art. 89) sowie mitgliedstaatlicher Ausnahmeoption für Art.-2-Abs.-5-CRD-Institute (Abs. 5).
* **Art. 3 Buchst. a–o und Art. 37 Abs. 1–3:** Vollständiger Ausnahmekatalog einschließlich
  - der nach PSD1 verengten **Handelsagentenausnahme** (Art. 3 Buchst. b vs. ErwG 11: explizite
    `LesartHandelsagentArt3b` für zweiseitige Plattformen ohne Besitz/Kontrolle von Kundengeldern),
  - der **Ausnahme für begrenzte Netze** (Art. 3 Buchst. k Ziff. i–iii) mit der
    **1-Mio.-EUR-Anzeigeschwelle** nach Art. 37 Abs. 2 (ausschließlich für Ziff. i und ii, nicht
    Ziff. iii; exakte zweiseitige Kante `1_000_000` vs. `1_000_001` EUR),
  - der **Telekommunikationsausnahme** (Art. 3 Buchst. l, Art. 37 Abs. 3) mit **50 EUR**
    Einzelzahlungsgrenze (`50` vs. `51` EUR), **300 EUR** Monatsgrenze (`300` vs. `301` EUR),
    Zweckbindung (digitale Inhalte, Sprachdienste, gemeinnützige Zwecke, elektronische Tickets —
    keine physischen Waren) sowie Anzeige- und jährlicher Bestätigungspflicht,
  - der Ausnahme für unabhängige Geldausgabeautomaten (Art. 3 Buchst. o) bei fortbestehenden
    Gebührentransparenzpflichten nach Art. 45, 48, 49, 59.
* **Art. 4:** Begriffsbestimmungen u. a. für Verbraucher (Nr. 20), Kleinstunternehmen (Nr. 36 i. V. m.
  Empfehlung 2003/361/EG: `< 10` Beschäftigte und Umsatz oder Bilanzsumme `≤ 2_000_000` EUR),
  Zahlungskonto (Nr. 12), Zahlungsdienstnutzer/Zahler/Zahlungsempfänger (Nr. 8–10) und starke
  Kundenauthentifizierung (Nr. 30).
* **Art. 38, Art. 61 und Art. 63:** Corporate Opt-out für Nicht-Verbraucher in Titel III (Art. 38
  Abs. 1) und in Titel IV (Art. 61 Abs. 1 — abschließender Katalog abdingbarer Normen, *ohne*
  Art. 62 Abs. 4, Art. 73, Art. 94 und Art. 97!), mitgliedstaatliche Gleichstellungsoption für
  Kleinstunternehmen (Art. 38 Abs. 2, Art. 61 Abs. 3) sowie Ausnahmeregelung für
  Kleinbetragszahlungsinstrumente (`30`/`150` EUR, Prepaid bis `500` EUR nach Art. 63 Abs. 1–2).
* **Art. 62 Abs. 3–5 mit Cross-Act-Brücke zu Geoblocking-VO Art. 5 Abs. 3 und VRRL Art. 19:**
  Direktkostendeckel (Abs. 3 Satz 2, B2C und B2B), unionsweites Surcharging-Verbot für nach
  Kapitel II VO (EU) 2015/751 regulierte Karten sowie SEPA-Zahlungsdienste nach VO (EU) Nr. 260/2012
  (Abs. 4 — unter Wahrung der Two-Leg-EU-Kohärenz nach Art. 1 Abs. 1 IFReg / Art. 1 Abs. 1 SEPA-VO),
  mitgliedstaatliche Verbots- oder Begrenzungsoption für übrige Instrumente (Abs. 5) sowie formaler
  Dreiecksvergleich mit `EuLawLean.Geoblocking.zahlungsEntgeltZulaessigArt5Abs3` und Art. 19
  RL 2011/83/EU.
* **Art. 65–68 (Open Banking):** Deckungsbestätigung für kartenausgebende Drittdienstleister
  (Art. 65: Online-Zugänglichkeit, beiderseitige ausdrückliche Zustimmung, reine „Ja“/„Nein“-Antwort
  ohne Kontostand, Blockierungsverbot, E-Geld-Ausschluss), Zugang zu Zahlungskonten für
  Zahlungsauslösedienste (Art. 66) und Kontoinformationsdienste (Art. 67 — kein Vertragszwang mit
  ASPSP, Online-Zugänglichkeit, Gleichbehandlung, Pflichtenbindung) sowie Sperrung von
  Zahlungsinstrumenten und Verweigerung des Drittdienstleisterzugangs mit Behördenmeldepflicht
  (Art. 68).

Nicht modelliert:
* Zulassungs-, Eigenmittel-, Sicherungs- und Passporting-Vorschriften für Zahlungsinstitute in
  Titel II (Art. 5–36 einschließlich Art. 35a aus VO (EU) 2024/886).
* Einzelne vorvertragliche und laufende Informationspflichten in Titel III (Art. 40–60).
* Technische Kommunikationsstandards und Ausnahmen der Delegierten Verordnung (EU) 2018/389
  (RTS SCA & CSC nach Art. 98): sie werden über `Option Bool` ehrlich offen gehalten.
-/

namespace EuLawLean.PSD2

open EuLawLean

/-- Richtlinie (EU) 2015/2366 (PSD2) in der konsolidierten Fassung vom 17. 1. 2025. -/
def psd2RL : Rechtsakt where
  celex := "02015L2366-20250117"
  kurz := "PSD2"
  titel := "Richtlinie (EU) 2015/2366 über Zahlungsdienste im Binnenmarkt"
  fassung := "Konsolidierte Fassung vom 17. 1. 2025 inkl. RL (EU) 2022/2556 (DORA) und VO (EU) 2024/886 (Sofortzahlungen); Erwägungsgründe aus Erstfassung 32015L2366"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des PSD2-Pakets. -/
abbrev DatumZahl := Nat

/-- Geldbetrag in Euro-Cent. -/
abbrev Cent := Nat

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

/-- Umwandlung eines optional geklärten Sachverhaltsmerkmals in `Ergebnis` (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

/-! ## Wörtliche Zitate (`02015L2366-20250117`, ErwG aus `32015L2366`, VRRL aus `02011L0083-20260927`) -/

def art1_1_einleitung : Zitat := zitat "02015L2366-20250117" "Art. 1 Abs. 1"
  "In dieser Richtlinie werden die Regeln festgelegt, nach denen die Mitgliedstaaten die folgenden \
  Kategorien von Zahlungsdienstleistern unterscheiden:"

def art2_1 : Zitat := zitat "02015L2366-20250117" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für Zahlungsdienste, die innerhalb der Union erbracht werden."

def art2_2 : Zitat := zitat "02015L2366-20250117" "Art. 2 Abs. 2"
  "Die Titel III und IV gelten für Zahlungsvorgänge in der Währung eines Mitgliedstaats, wenn \
  sowohl der Zahlungsdienstleister des Zahlers als auch der des Zahlungsempfängers oder — falls \
  nur ein einziger Zahlungsdienstleister an dem Zahlungsvorgang beteiligt ist — dieser in der \
  Union ansässig ist."

def art2_3 : Zitat := zitat "02015L2366-20250117" "Art. 2 Abs. 3"
  "Titel III, mit Ausnahme des Artikels 45 Absatz 1 Buchstabe b, des Artikels 52 Nummer 2 \
  Buchstabe e und des Artikels 56 Buchstabe a, sowie Titel IV, mit Ausnahme der Artikel 81 bis \
  86, gelten für Zahlungsvorgänge in einer Währung, die keine Währung eines Mitgliedstaats ist, \
  wenn sowohl der Zahlungsdienstleister des Zahlers als auch der des Zahlungsempfängers in der \
  Union ansässig sind oder — falls nur ein einziger Zahlungsdienstleister an dem Zahlungsvorgang \
  beteiligt ist — dieser in der Union ansässig ist, für die Bestandteile der Zahlungsvorgänge, \
  die in der Union getätigt werden."

def art2_4 : Zitat := zitat "02015L2366-20250117" "Art. 2 Abs. 4"
  "Titel III, mit Ausnahme des Artikels 45 Absatz 1 Buchstabe b, des Artikels 52 Nummer 2 \
  Buchstabe e, des Artikels 52 Nummer 5 Buchstabe g und des Artikels 56 Buchstabe a, sowie Titel \
  IV, mit Ausnahme des Artikels 62 Absätze 2 und 4 und der Artikel 76, 77 und 81, des Artikels \
  83 Absatz 1 und der Artikel 89 und 92, gelten für Zahlungsvorgänge in allen Währungen, bei \
  denen lediglich einer der beteiligten Zahlungsdienstleister in der Union ansässig ist, für die \
  Bestandteile der Zahlungsvorgänge, die in der Union getätigt werden."

def art2_5 : Zitat := zitat "02015L2366-20250117" "Art. 2 Abs. 5"
  "Die Mitgliedstaaten können die in Artikel 2 Absatz 5 Nummern 4 bis 23 der Richtlinie \
  2013/36/EU genannten Institute von der Anwendung dieser Richtlinie ganz oder teilweise ausnehmen."

def art3_b : Zitat := zitat "02015L2366-20250117" "Art. 3 Buchst. b"
  "Zahlungsvorgänge zwischen Zahler und Zahlungsempfänger über einen Handelsagenten, der aufgrund \
  einer Vereinbarung befugt ist, den Verkauf oder Kauf von Waren oder Dienstleistungen nur im \
  Namen des Zahlers oder nur im Namen des Zahlungsempfängers auszuhandeln oder abzuschließen;"

def art3_j : Zitat := zitat "02015L2366-20250117" "Art. 3 Buchst. j"
  "Dienste, die von technischen Dienstleistern erbracht werden, die zwar zur Erbringung der \
  Zahlungsdienste beitragen, jedoch zu keiner Zeit in den Besitz der zu transferierenden \
  Geldbeträge gelangen, wie die Verarbeitung und Speicherung von Daten, vertrauensbildende \
  Maßnahmen und Dienste zum Schutz der Privatsphäre, Nachrichten- und Instanzenauthentisierung, \
  Bereitstellung von Informations- und Kommunikationstechnologie (IKT) und Kommunikationsnetzen \
  sowie Bereitstellung und Wartung der für Zahlungsdienste genutzten Endgeräte und Einrichtungen \
  mit Ausnahme von Zahlungsauslösediensten und Kontoinformationsdiensten;"

def art3_k : Zitat := zitat "02015L2366-20250117" "Art. 3 Buchst. k"
  "Dienste, die auf bestimmten nur begrenzt verwendbaren Zahlungsinstrumenten beruhen, die eine \
  der folgenden Bedingungen erfüllen: i) die Instrumente gestatten ihrem Inhaber, Waren oder \
  Dienstleistungen lediglich in den Geschäftsräumen des Emittenten oder innerhalb eines \
  begrenzten Netzes von Dienstleistern im Rahmen einer Geschäftsvereinbarung mit einem \
  professionellen Emittenten zu erwerben; ii) die Instrumente können nur zum Erwerb eines sehr \
  begrenzten Waren- oder Dienstleistungsspektrums verwendet werden; iii) die Instrumente sind nur \
  in einem Mitgliedstaat gültig, werden auf Ersuchen eines Unternehmens oder einer öffentlichen \
  Stelle bereitgestellt, unterliegen zu bestimmten sozialen oder steuerlichen Zwecken den \
  Vorschriften einer nationalen oder regionalen öffentlichen Stelle und dienen dem Erwerb \
  bestimmter Waren oder Dienstleistungen von Anbietern, die eine gewerbliche Vereinbarung mit dem \
  Emittenten geschlossen haben."

def art3_l : Zitat := zitat "02015L2366-20250117" "Art. 3 Buchst. l"
  "Zahlungsvorgänge, die von einem Anbieter elektronischer Kommunikationsnetze oder -dienste \
  zusätzlich zu elektronischen Kommunikationsdiensten für einen Teilnehmer des Netzes oder \
  Dienstes bereitgestellt werden: i) im Zusammenhang mit dem Erwerb von digitalen Inhalten und \
  Sprachdiensten, ungeachtet des für den Erwerb oder Konsum des digitalen Inhalts verwendeten \
  Geräts, und die auf der entsprechenden Rechnung abgerechnet werden, oder ii) die von einem \
  elektronischen Gerät aus oder über dieses ausgeführt und auf der entsprechenden Rechnung im \
  Rahmen einer gemeinnützigen Tätigkeit oder für den Erwerb von Tickets abgerechnet werden; \
  sofern der Wert einer Einzelzahlung nach den Ziffern i und ii 50 EUR nicht überschreitet und — \
  der kumulative Wert der Zahlungsvorgänge eines einzelnen Teilnehmers monatlich 300 EUR nicht \
  überschreitet oder — der kumulative Wert der Zahlungsvorgänge innerhalb pro Monat 300 EUR nicht \
  überschreitet, wenn ein Teilnehmer auf sein Konto bei einem Anbieter elektronischer \
  Kommunikationsnetze oder -dienste Vorauszahlungen tätigt;"

def art3_o : Zitat := zitat "02015L2366-20250117" "Art. 3 Buchst. o"
  "Bargeldabhebungsdienste, die von Dienstleistern über Geldausgabeautomaten für einen oder \
  mehrere Kartenemittenten angeboten werden, die keinen Rahmenvertrag mit dem Geld von einem \
  Zahlungskonto abhebenden Kunden geschlossen haben, vorausgesetzt, dass diese Dienstleister \
  keine anderen der in Anhang I genannten Zahlungsdienste erbringen. Jedoch sind dem Kunden über \
  alle Gebühren für Geldabhebungen nach den Artikeln 45, 48, 49 und 59 sowohl vor der Abhebung \
  als auch auf der Quittung nach dem Erhalt von Bargeld mitzuteilen."

def art4_nr8_12 : Zitat := zitat "02015L2366-20250117" "Art. 4 Nr. 8–12"
  "„Zahler“ eine natürliche oder juristische Person, die Inhaber eines Zahlungskontos ist und die \
  einen Zahlungsauftrag von diesem Zahlungskonto gestattet oder — falls kein Zahlungskonto \
  vorhanden ist — eine natürliche oder juristische Person, die den Auftrag für einen \
  Zahlungsvorgang erteilt;"

def art4_nr20 : Zitat := zitat "02015L2366-20250117" "Art. 4 Nr. 20"
  "„Verbraucher“ eine natürliche Person, die bei den von dieser Richtlinie erfassten \
  Zahlungsdienstverträgen zu Zwecken handelt, die nicht ihrer gewerblichen oder beruflichen \
  Tätigkeit zugerechnet werden können;"

def art4_nr30 : Zitat := zitat "02015L2366-20250117" "Art. 4 Nr. 30"
  "„starke Kundenauthentifizierung“ eine Authentifizierung unter Heranziehung von mindestens zwei \
  Elementen der Kategorien Wissen (etwas, das nur der Nutzer weiß), Besitz (etwas, das nur der \
  Nutzer besitzt) oder Inhärenz (etwas, das der Nutzer ist), die insofern voneinander unabhängig \
  sind, als die Nichterfüllung eines Kriteriums die Zuverlässigkeit der anderen nicht in Frage \
  stellt, und die so konzipiert ist, dass die Vertraulichkeit der Authentifizierungsdaten \
  geschützt ist;"

def art4_nr36 : Zitat := zitat "02015L2366-20250117" "Art. 4 Nr. 36"
  "„Kleinstunternehmen“ ein Unternehmen, das zum Zeitpunkt des Abschlusses des \
  Zahlungsdienstvertrags ein Unternehmen im Sinne des Artikels 1 und des Artikels 2 Absätze 1 und \
  3 des Anhangs der Empfehlung 2003/361/EG ist;"

def art37_1 : Zitat := zitat "02015L2366-20250117" "Art. 37 Abs. 1"
  "Die Mitgliedstaaten untersagen natürlichen oder juristischen Personen, die weder \
  Zahlungsdienstleister noch ausdrücklich vom Anwendungsbereich dieser Richtlinie ausgenommen \
  sind, Zahlungsdienste zu erbringen."

def art37_2 : Zitat := zitat "02015L2366-20250117" "Art. 37 Abs. 2"
  "Die Mitgliedstaaten verpflichten Dienstleister, die eine der Tätigkeiten nach Artikel 3 \
  Buchstabe k Ziffer i und ii oder beide Tätigkeiten ausüben, wobei der Gesamtwert der \
  Zahlungsvorgänge der vorangegangenen 12 Monate den Betrag von 1 Mio. EUR überschreitet, diese \
  Tatsache den zuständigen Behörden anzuzeigen und in einer Beschreibung der angebotenen \
  Dienstleistungen anzugeben, welche Ausnahme nach Artikel 3 Buchstabe k Ziffern i und ii für die \
  Ausübung der Tätigkeit in Anspruch genommen wird."

def art37_3 : Zitat := zitat "02015L2366-20250117" "Art. 37 Abs. 3"
  "Die Mitgliedstaaten verpflichten Dienstleister, die eine Tätigkeit nach Artikel 3 Buchstabe l \
  ausüben, diese Tatsache den zuständigen Behörden anzuzeigen und ihnen einen jährlichen \
  Bestätigungsvermerk mitzuteilen, aus dem hervorgeht, dass die Tätigkeit mit den in Artikel 3 \
  Buchstabe l festgesetzten Obergrenzen vereinbar ist."

def art38_1_2 : Zitat := zitat "02015L2366-20250117" "Art. 38 Abs. 1–2"
  "Dieser Titel gilt für Einzelzahlungen sowie für Rahmenverträge und die von ihnen erfassten \
  Zahlungsvorgänge. Die Parteien können vereinbaren, dass dieser Titel insgesamt oder teilweise \
  keine Anwendung findet, wenn es sich bei dem Zahlungsdienstnutzer nicht um einen Verbraucher \
  handelt. (2) Die Mitgliedstaaten können die Bestimmungen dieses Titels auf Kleinstunternehmen \
  in gleicher Weise anwenden wie auf Verbraucher."

def art61_1_3 : Zitat := zitat "02015L2366-20250117" "Art. 61 Abs. 1–3"
  "Handelt es sich bei dem Zahlungsdienstnutzer nicht um einen Verbraucher, können der \
  Zahlungsdienstnutzer und der Zahlungsdienstleister vereinbaren, dass Artikel 62 Absatz 1, \
  Artikel 64 Absatz 3 sowie die Artikel 72, 74, 76, 77, 80, 89 und 90 ganz oder teilweise nicht \
  angewandt werden. Der Zahlungsdienstnutzer und der Zahlungsdienstleister können auch andere als \
  die in Artikel 71 vorgesehenen Fristen vereinbaren. (2) Die Mitgliedstaaten können vorsehen, \
  dass Artikel 102 keine Anwendung findet, wenn es sich bei dem Zahlungsdienstnutzer nicht um \
  einen Verbraucher handelt. (3) Die Mitgliedstaaten können vorsehen, dass die Bestimmungen dieses \
  Titels auf Kleinstunternehmen in gleicher Weise angewandt werden wie auf Verbraucher."

def art62_3 : Zitat := zitat "02015L2366-20250117" "Art. 62 Abs. 3"
  "Der Zahlungsdienstleister darf dem Zahlungsempfänger nicht verwehren, vom Zahler für die \
  Nutzung eines bestimmten Zahlungsinstruments ein Entgelt zu verlangen, ihm eine Ermäßigung \
  anzubieten oder ihm anderweitig einen Anreiz zur Nutzung dieses Instruments zu geben. Entgelte \
  dürfen nicht höher sein als die direkten Kosten, die dem Zahlungsempfänger für die Nutzung des \
  betreffenden Zahlungsinstruments entstehen."

def art62_4 : Zitat := zitat "02015L2366-20250117" "Art. 62 Abs. 4"
  "Die Mitgliedstaaten stellen in jedem Fall sicher, dass der Zahlungsempfänger keine Entgelte \
  für die Nutzung von Zahlungsinstrumenten verlangt, für die mit Kapitel II der Verordnung (EU) \
  2015/751 Interbankenentgelte festgelegt geregelt werden, und für die Zahlungsdienstleistungen, \
  auf die die Verordnung (EU) Nr. 260/2012 anwendbar ist."

def art62_5 : Zitat := zitat "02015L2366-20250117" "Art. 62 Abs. 5"
  "Die Mitgliedstaaten können dem Zahlungsempfänger die Erhebung von Entgelten untersagen oder \
  dieses Recht begrenzen; dabei tragen sie der Notwendigkeit Rechnung, den Wettbewerb und die \
  Nutzung effizienter Zahlungsinstrumente zu fördern."

def art63_1_2 : Zitat := zitat "02015L2366-20250117" "Art. 63 Abs. 1–2"
  "Im Falle von Zahlungsinstrumenten, die gemäß dem Rahmenvertrag nur einzelne Zahlungsvorgänge \
  bis höchstens 30 EUR betreffen oder die entweder eine Ausgabenobergrenze von 150 EUR haben oder \
  Geldbeträge speichern, die zu keiner Zeit 150 EUR übersteigen, können die Zahlungsdienstleister \
  mit ihren Zahlungsdienstnutzern vereinbaren, dass"

def art63_2 : Zitat := zitat "02015L2366-20250117" "Art. 63 Abs. 2"
  "Für innerstaatliche Zahlungsvorgänge können die Mitgliedstaaten oder ihre zuständigen Behörden \
  die in Absatz 1 genannten Beträge verringern oder verdoppeln. Für Zahlungsinstrumente auf \
  Guthabenbasis können diese Beträge auf bis zu 500 EUR erhöht werden."

def art65_1_4_6 : Zitat := zitat "02015L2366-20250117" "Art. 65 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass ein kontoführender Zahlungsdienstleister auf Ersuchen \
  eines Zahlungsdienstleisters, der kartengebundene Zahlungsinstrumente ausgibt, unverzüglich \
  bestätigt, ob ein für die Ausführung eines kartengebundenen Zahlungsvorgangs erforderlicher \
  Betrag auf dem Zahlungskonto des Zahlers verfügbar ist, sofern alle nachfolgenden \
  Voraussetzungen erfüllt sind:"

def art65_3_4 : Zitat := zitat "02015L2366-20250117" "Art. 65 Abs. 3–4"
  "Die Bestätigung nach Absatz 1 besteht im Einklang mit der Richtlinie 95/46/EG ausschließlich \
  aus „Ja“ oder „Nein“, nicht jedoch in der Mitteilung des Kontostands. Diese Antwort darf nicht \
  gespeichert oder für andere Zwecke als für die Ausführung des kartengebundenen Zahlungsvorgangs \
  verwendet werden. (4) Die Bestätigung nach Absatz 1 gestattet dem kontoführenden \
  Zahlungsdienstleister nicht, einen Geldbetrag auf dem Zahlungskonto des Zahlers zu blockieren."

def art65_6 : Zitat := zitat "02015L2366-20250117" "Art. 65 Abs. 6"
  "Dieser Artikel gilt nicht für Zahlungsvorgänge, die durch kartengebundene Zahlungsinstrumente \
  ausgelöst wurden, auf denen E-Geld im Sinne im Sinne des Artikels 2 Nummer 2 der Richtlinie \
  2009/110/EG gespeichert ist."

def art66_1_5 : Zitat := zitat "02015L2366-20250117" "Art. 66 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass ein Zahler das Recht hat, die in Anhang I Nummer 7 \
  genannten Zahlungsdienste über einen Zahlungsauslösedienstleister zu nutzen. Das Recht, einen \
  Zahlungsauslösedienstleister zu nutzen, besteht nicht, wenn das Zahlungskonto nicht online \
  zugänglich ist."

def art66_5 : Zitat := zitat "02015L2366-20250117" "Art. 66 Abs. 5"
  "Das Erbringen von Zahlungsauslösediensten ist nicht vom Bestehen einer vertraglichen Beziehung \
  zu diesem Zweck zwischen den Zahlungsauslösedienstleistern und den kontoführenden \
  Zahlungsdienstleistern abhängig."

def art67_1 : Zitat := zitat "02015L2366-20250117" "Art. 67 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass ein Zahlungsdienstnutzer das Recht hat, Dienste, die \
  den Zugang zu Zahlungskontoinformationen gemäß Anhang I Nummer 8 ermöglichen, zu nutzen. Dieses \
  Recht besteht nicht, wenn das Zahlungskonto nicht online zugänglich ist."

/-- Art. 67 Abs. 3 Buchst. a — **deutschsprachiger Redaktionsfehler:** Die deutsche Fassung
    ABl. L 337, unverändert konsolidiert, nennt im Artikel über *Kontoinformationsdienste* (AISP)
    „Zahlungsauslösedienstleistern“ statt „Kontoinformationsdienstleistern“ (EN: „account
    information service providers“). -/
def art67_3_a_de_fehler : Zitat := zitat "02015L2366-20250117" "Art. 67 Abs. 3 Buchst. a"
  "gemäß Artikel 98 Absatz 1 Buchstabe d mit den Zahlungsauslösedienstleistern auf sichere Weise \
  kommunizieren und"

def art67_4 : Zitat := zitat "02015L2366-20250117" "Art. 67 Abs. 4"
  "Das Erbringen von Kontoinformationsdiensten ist nicht vom Bestehen einer vertraglichen \
  Beziehung zu diesem Zweck zwischen den Kontoinformationsdienstleistern und den kontoführenden \
  Zahlungsdienstleistern abhängig."

def art68_2 : Zitat := zitat "02015L2366-20250117" "Art. 68 Abs. 2"
  "Bei einer entsprechenden Vereinbarung im Rahmenvertrag kann der Zahlungsdienstleister sich das \
  Recht vorbehalten, ein Zahlungsinstrument zu sperren, wenn objektive Gründe im Zusammenhang mit \
  der Sicherheit des Zahlungsinstruments es rechtfertigen, der Verdacht einer nicht autorisierten \
  oder betrügerischen Nutzung des Zahlungsinstruments besteht oder im Fall eines \
  Zahlungsinstruments mit einer Kreditlinie ein beträchtlich erhöhtes Risiko besteht, dass der \
  Zahler seiner Zahlungspflicht nicht nachkommen kann."

def art68_5_6 : Zitat := zitat "02015L2366-20250117" "Art. 68 Abs. 5–6"
  "Ein kontoführender Zahlungsdienstleister kann einem Kontoinformationsdienstleister oder einem \
  Zahlungsauslösedienstleister den Zugang zu einem Zahlungskonto verweigern, wenn objektive und \
  gebührend nachgewiesene Gründe im Zusammenhang mit einem nicht autorisierten oder betrügerischen \
  Zugang des Kontoinformationsdienstleisters oder des Zahlungsauslösedienstleisters zum \
  Zahlungskonto, einschließlich der nicht autorisierten oder betrügerischen Auslösung eines \
  Zahlungsvorgangs, es rechtfertigen."

def art68_6 : Zitat := zitat "02015L2366-20250117" "Art. 68 Abs. 6"
  "In den Fällen nach Absatz 5 meldet der kontoführende Zahlungsdienstleister der zuständigen \
  Behörde unverzüglich den Vorfall im Zusammenhang mit dem Kontoinformationsdienstleister oder dem \
  Zahlungsauslösedienstleister."

def anhangI_nr7_8 : Zitat := zitat "02015L2366-20250117" "Anhang I Nr. 7–8"
  "(7) Zahlungsauslösedienste (8) Kontoinformationsdienste"

def erwg11_handelsagent : Zitat := zitat "32015L2366" "ErwG 11"
  "Um diesen Bedenken zu begegnen, sollte die Ausnahme daher dann anwendbar sein, wenn Agenten \
  entweder ausschließlich im Namen des Zahlers oder ausschließlich im Namen des Zahlungsempfängers \
  tätig sind, unabhängig davon, ob sie im Besitz von Kundengeldern sind oder nicht. Sind Agenten \
  im Namen sowohl des Zahlers als auch des Zahlungsempfängers tätig (wie etwa bestimmte \
  Plattformen des elektronischen Geschäftsverkehrs), sollte die Ausnahme für sie nur dann gelten, \
  wenn sie zu keinem Zeitpunkt im Besitz von Kundengeldern sind oder diese kontrollieren."

def erwg16_telekom_tickets : Zitat := zitat "32015L2366" "ErwG 16"
  "Elektronische Tickets ermöglichen und erleichtern die Bereitstellung von Diensten, die die \
  Kunden andernfalls in Papierform erwerben würden, und gelten in den Bereichen Beförderung, \
  Unterhaltung, Parken und Eintritt zu Veranstaltungen, jedoch nicht für körperliche Waren."

def erwg66_surcharging : Zitat := zitat "32015L2366" "ErwG 66"
  "Die Verordnung (EU) 2015/751 begrenzt die Interbankenentgelte. Diese Begrenzungen gelten, bevor \
  das in der vorliegenden Richtlinie bestimmte Verbot greift."

/-- Parallelnorm in der Verbraucherrechte-Richtlinie (Art. 19 RL 2011/83/EU) für den
    Cross-Act-Vergleich mit Art. 62 Abs. 3–5 PSD2 und Art. 5 Abs. 3 Geoblocking-VO. -/
def vrrl_art19 : Zitat := zitat "02011L0083-20260927" "Art. 19"
  "Die Mitgliedstaaten verbieten Unternehmern, von Verbrauchern für die Nutzung von Zahlungsmitteln \
  Entgelte zu verlangen, die über die Kosten hinausgehen, die dem Unternehmer für die Nutzung \
  solcher Zahlungsmittel entstehen."

/-! ## Zahlungsdienste (Anhang I), Kategorien von ZDL (Art. 1) und Begriffe (Art. 4) -/

/-- Die acht Zahlungsdienste nach Anhang I i. V. m. Art. 4 Nr. 3. -/
inductive ZahlungsdienstAnhangI where
  /-- Nr. (1): Bareinzahlungen auf ein Zahlungskonto samt Kontoführungsvorgängen. -/
  | bareinzahlungNr1
  /-- Nr. (2): Barabhebungen von einem Zahlungskonto samt Kontoführungsvorgängen. -/
  | barabhebungNr2
  /-- Nr. (3): Ausführung von Zahlungsvorgängen (Lastschrift, Karte, Überweisung) ohne Kreditrahmen. -/
  | zahlungsvorgangOhneKreditrahmenNr3
  /-- Nr. (4): Ausführung von Zahlungsvorgängen gedeckt durch einen Kreditrahmen. -/
  | zahlungsvorgangMitKreditrahmenNr4
  /-- Nr. (5): Ausgabe von Zahlungsinstrumenten und/oder Acquiring von Zahlungsvorgängen. -/
  | ausgabeOderAcquiringNr5
  /-- Nr. (6): Finanztransfer (Art. 4 Nr. 22, ohne Einrichtung eines Zahlungskontos). -/
  | finanztransferNr6
  /-- Nr. (7): Zahlungsauslösedienste (PIS, Art. 4 Nr. 15). -/
  | zahlungsausloesedienstNr7
  /-- Nr. (8): Kontoinformationsdienste (AIS, Art. 4 Nr. 16). -/
  | kontoinformationsdienstNr8
deriving DecidableEq, Repr

namespace ZahlungsdienstAnhangI

/-- Vollständiger Katalog der acht Zahlungsdienste des Anhangs I. -/
def alle : List ZahlungsdienstAnhangI :=
  [bareinzahlungNr1, barabhebungNr2, zahlungsvorgangOhneKreditrahmenNr3,
   zahlungsvorgangMitKreditrahmenNr4, ausgabeOderAcquiringNr5, finanztransferNr6,
   zahlungsausloesedienstNr7, kontoinformationsdienstNr8]

theorem alle_laenge : alle.length = 8 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (z : ZahlungsdienstAnhangI) : z ∈ alle := by
  cases z <;> decide

/-- Ist der Dienst ein durch PSD2 neu regulierter Open-Banking-Drittdienst (Anhang I Nr. 7 oder 8)? -/
def istOpenBankingDienst : ZahlungsdienstAnhangI → Bool
  | .zahlungsausloesedienstNr7 | .kontoinformationsdienstNr8 => true
  | _ => false

end ZahlungsdienstAnhangI

/-- Kategorien von Zahlungsdienstleistern nach Art. 1 Abs. 1 Buchst. a–f sowie Sonderstatus nach
    Art. 32, Art. 33 PSD2 und Art. 9 Abs. 1 RL 2009/110/EG (relevant u. a. für die
    DORA-Abgrenzung in Art. 95 Abs. 1 UAbs. 2 und Art. 96 Abs. 7). -/
inductive ZahlungsdienstleisterKategorie where
  /-- Art. 1 Abs. 1 Buchst. a: Kreditinstitut (inkl. Unionszweigstellen). -/
  | kreditinstitut
  /-- Art. 1 Abs. 1 Buchst. b: E-Geld-Institut. -/
  | egeldInstitut
  /-- Art. 1 Abs. 1 Buchst. c: Postscheckamt, nach nationalem Recht berechtigt. -/
  | postscheckamt
  /-- Art. 1 Abs. 1 Buchst. d: Zugelassenes Zahlungsinstitut (Art. 11). -/
  | zahlungsinstitut
  /-- Art. 1 Abs. 1 Buchst. e: EZB oder nationale Zentralbank außerhalb hoheitlicher Tätigkeit. -/
  | zentralbankNichtHoheitlich
  /-- Art. 1 Abs. 1 Buchst. f: Mitgliedstaat oder Gebietskörperschaft außerhalb hoheitlicher Tätigkeit. -/
  | gebietskoerperschaftNichtHoheitlich
  /-- Art. 33 Abs. 1: Ausschließlich Kontoinformationsdienste erbringender Dienstleister (AISP). -/
  | kontoinformationsdienstleisterArt33
  /-- Art. 32 Abs. 1: Nach nationaler Option ausgenommenes Zahlungsinstitut. -/
  | ausgenommenesZahlungsinstitutArt32
  /-- Art. 9 Abs. 1 RL 2009/110/EG: Ausgenommenes E-Geld-Institut. -/
  | ausgenommenesEgeldInstitutEmd2Art9
  /-- Kein Zahlungsdienstleister i. S. d. Art. 4 Nr. 11 (unzulässig nach Art. 37 Abs. 1 ohne Ausnahme). -/
  | keinZdl
deriving DecidableEq, Repr

/-- Art. 4 Nr. 11: Ist die Stelle ein Zahlungsdienstleister im Sinne der PSD2? -/
def istZahlungsdienstleister : ZahlungsdienstleisterKategorie → Bool
  | .keinZdl => false
  | _ => true

/-- Die drei Elementkategorien der starken Kundenauthentifizierung (SCA) nach Art. 4 Nr. 30. -/
inductive ScaElementKategorie where
  /-- Wissen (etwas, das nur der Nutzer weiß, z. B. Passwort, PIN). -/
  | wissen
  /-- Besitz (etwas, das nur der Nutzer besitzt, z. B. Smartphone, Hardware-Token, Karte). -/
  | besitz
  /-- Inhärenz (etwas, das der Nutzer ist, z. B. Fingerabdruck, Gesichtserkennung). -/
  | inhaerenz
deriving DecidableEq, Repr

/-- Unternehmenskennzahlen zur Prüfung der Kleinstunternehmenseigenschaft nach Art. 4 Nr. 36
    i. V. m. Art. 2 Abs. 3 des Anhangs der Empfehlung 2003/361/EG (`< 10` Beschäftigte UND
    Jahresumsatz ODER Jahresbilanzsumme `≤ 2_000_000` EUR). -/
structure KleinstunternehmenDaten where
  /-- Zahl der beschäftigten Personen (Jahresarbeitseinheiten): streng `< 10`. -/
  beschaeftigte : Nat
  /-- Jahresumsatz in Euro (`≤ 2_000_000`). -/
  jahresumsatzEuro : Nat
  /-- Jahresbilanzsumme in Euro (`≤ 2_000_000`). -/
  jahresbilanzsummeEuro : Nat
deriving DecidableEq, Repr

/-- Höchstzahl Beschäftigter (exklusiv) für Kleinstunternehmen nach Empfehlung 2003/361/EG: `< 10`. -/
def schwelleKleinstBeschaeftigte : Nat := 10

/-- Höchstbetrag Jahresumsatz bzw. Jahresbilanzsumme für Kleinstunternehmen: `2_000_000` EUR. -/
def schwelleKleinstFinanzEuro : Nat := 2_000_000

/-- Art. 4 Nr. 36 i. V. m. Empfehlung 2003/361/EG Anhang Art. 2 Abs. 3: Ist das Unternehmen ein
    Kleinstunternehmen? -/
def istKleinstunternehmenArt4Nr36 (d : KleinstunternehmenDaten) : Bool :=
  d.beschaeftigte < schwelleKleinstBeschaeftigte &&
    (d.jahresumsatzEuro ≤ schwelleKleinstFinanzEuro ||
     d.jahresbilanzsummeEuro ≤ schwelleKleinstFinanzEuro)

/-- Status des Zahlungsdienstnutzers nach Art. 4 Nr. 10, Nr. 20 und Nr. 36. -/
inductive NutzerStatus where
  /-- Verbraucher (Art. 4 Nr. 20): natürliche Person außerhalb gewerblicher/beruflicher Tätigkeit. -/
  | verbraucher
  /-- Kleinstunternehmen (Art. 4 Nr. 36): Gegenstand der Gleichstellungsoption in Art. 38 Abs. 2
      und Art. 61 Abs. 3. -/
  | kleinstunternehmen
  /-- Sonstiger Nicht-Verbraucher (Unternehmer oberhalb der Kleinstunternehmensschwelle). -/
  | sonstigerUnternehmer
  /-- Status tatsächlich ungeklärt (`→ .offen`). -/
  | ungeklaert
deriving DecidableEq, Repr

/-! ## Räumlicher und währungsbezogener Anwendungsbereich (Art. 2 Abs. 1–5) -/

/-- Ansässigkeit der am Zahlungsvorgang beteiligten Zahlungsdienstleister (Art. 2 Abs. 2–4). -/
inductive ZdlStandortKonstellation where
  /-- Two-Leg innerhalb der Union: sowohl ZDL des Zahlers als auch ZDL des Zahlungsempfängers in der Union. -/
  | beideZdlInUnion
  /-- Ein einziger beteiligter ZDL, und dieser ist in der Union ansässig. -/
  | einzelnerZdlInUnion
  /-- One-Leg: lediglich einer von zwei beteiligten ZDL ist in der Union ansässig (Art. 2 Abs. 4). -/
  | nurEinZdlInUnionOneLeg
  /-- Kein beteiligter ZDL in der Union ansässig (außerhalb Art. 2 Abs. 1). -/
  | keinZdlInUnion
deriving DecidableEq, Repr

/-- Währung des Zahlungsvorgangs im Sinne des Art. 2 Abs. 2–4. -/
inductive WaehrungsKategorie where
  /-- Euro (Währung des Euro-Währungsgebiets). -/
  | euro
  /-- Währung eines nicht dem Euro-Währungsgebiet angehörenden Mitgliedstaats (z. B. PLN, SEK, DKK). -/
  | andereMitgliedstaatWaehrung
  /-- Währung eines Drittstaats (z. B. USD, CHF, GBP). -/
  | drittstaatWaehrung
deriving DecidableEq, Repr

/-- Geltungsregime der Titel III und IV nach Art. 2 Abs. 1–4. -/
inductive TitelGeltungsRegimeArt2 where
  /-- Art. 2 Abs. 2: Volle Geltung der Titel III und IV (Two-Leg / ein ZDL in EU + EU-Währung). -/
  | vollArt2Abs2
  /-- Art. 2 Abs. 3: Eingeschränkte Geltung für Drittstaatswährungen bei Two-Leg / einem ZDL in EU
      (nur Unionsbestandteile; ohne Art. 45(1)(b), 52(2)(e), 56(a) und Art. 81–86). -/
  | drittwaehrungTwoLegArt2Abs3
  /-- Art. 2 Abs. 4: One-Leg-Regime in allen Währungen (nur Unionsbestandteile; ohne u. a.
      **Art. 62 Abs. 2 und 4**, **Art. 76–77**, Art. 81, 83(1), **Art. 89** und Art. 92). -/
  | oneLegArt2Abs4
  /-- Nicht im Anwendungsbereich der Titel III und IV (Art. 2 Abs. 1). -/
  | nichtAnwendbar
deriving DecidableEq, Repr

/-- Bestimmt das einschlägige Geltungsregime nach Art. 2 Abs. 1–4. -/
def bestimmeGeltungsRegimeArt2 (standort : ZdlStandortKonstellation)
    (waehrung : WaehrungsKategorie) : TitelGeltungsRegimeArt2 :=
  match standort with
  | .keinZdlInUnion => .nichtAnwendbar
  | .nurEinZdlInUnionOneLeg => .oneLegArt2Abs4
  | .beideZdlInUnion | .einzelnerZdlInUnion =>
    match waehrung with
    | .euro | .andereMitgliedstaatWaehrung => .vollArt2Abs2
    | .drittstaatWaehrung => .drittwaehrungTwoLegArt2Abs3

/-- Art. 2 Abs. 2–4: Gilt das unionsweite Surcharging-Verbot des **Art. 62 Abs. 4** für dieses
    Geltungsregime? Bei One-Leg-Zahlungsvorgängen (Art. 2 Abs. 4) ausdrücklich ausgenommen
    (deklaratorisch, da Kapitel II VO (EU) 2015/751 und VO (EU) Nr. 260/2012 nach deren jeweiligen
    Art. 1 Abs. 1 bereits zwei EU-ansässige ZDL bzw. einen alleinigen EU-ZDL voraussetzen). -/
def art62Abs4AnwendbarNachArt2 (r : TitelGeltungsRegimeArt2) : Bool :=
  match r with
  | .vollArt2Abs2 | .drittwaehrungTwoLegArt2Abs3 => true
  | .oneLegArt2Abs4 | .nichtAnwendbar => false

/-- Art. 2 Abs. 2–4: Gelten die Erstattungsansprüche für vom Zahlungsempfänger ausgelöste
    Zahlungen / Lastschriften (**Art. 76 und 77**)? Bei One-Leg (Art. 2 Abs. 4) AUSGENOMMEN! -/
def art76_77AnwendbarNachArt2 (r : TitelGeltungsRegimeArt2) : Bool :=
  match r with
  | .vollArt2Abs2 | .drittwaehrungTwoLegArt2Abs3 => true
  | .oneLegArt2Abs4 | .nichtAnwendbar => false

/-- Art. 2 Abs. 2–4: Gilt die Haftung für nicht erfolgte, fehlerhafte oder verspätete Ausführung
    (**Art. 89**)? Bei One-Leg (Art. 2 Abs. 4) AUSGENOMMEN! -/
def art89AnwendbarNachArt2 (r : TitelGeltungsRegimeArt2) : Bool :=
  match r with
  | .vollArt2Abs2 | .drittwaehrungTwoLegArt2Abs3 => true
  | .oneLegArt2Abs4 | .nichtAnwendbar => false

/-- Art. 2 Abs. 2–4: Gilt die Kostendeckelung nach **Art. 62 Abs. 3** sowie die nationale
    Verbotsoption nach **Art. 62 Abs. 5** (für die Unionsbestandteile)? Auch bei One-Leg erfasst! -/
def art62Abs3Und5AnwendbarNachArt2 (r : TitelGeltungsRegimeArt2) : Bool :=
  r != .nichtAnwendbar

/-! ## Ausnahmen vom Anwendungsbereich (Art. 3 Buchst. a–o) und Meldepflichten (Art. 37) -/

/-- Konstellation eines Handelsagenten im Sinne von Art. 3 Buchst. b und ErwG 11. -/
inductive HandelsagentKonstellation where
  /-- Befugt zur Aushandlung oder zum Abschluss ausschließlich im Namen des Zahlers. -/
  | nurImNamenDesZahlers
  /-- Befugt zur Aushandlung oder zum Abschluss ausschließlich im Namen des Zahlungsempfängers. -/
  | nurImNamenDesZahlungsempfaengers
  /-- Handelt im Namen SOWOHL des Zahlers als auch des Zahlungsempfängers (z. B. Marktplatz),
      gelangt jedoch zu keinem Zeitpunkt in Besitz oder Kontrolle von Kundengeldern (ErwG 11). -/
  | fuerBeideOhneGeldverfuegung
  /-- Handelt im Namen SOWOHL des Zahlers als auch des Zahlungsempfängers UND nimmt Kundengelder
      entgegen oder kontrolliert sie (nach PSD2 Art. 3 Buchst. b NICHT mehr privilegiert!). -/
  | fuerBeideMitGeldverfuegung
  /-- Keine Vereinbarung mit echter Verhandlungs- oder Abschlussbefugnis (bloßer Zahlungsvermittler). -/
  | ohneVerhandlungsOderAbschlussbefugnis
deriving DecidableEq, Repr

/-- Explizite Lesarten zum Spannungsverhältnis zwischen dem operativen Wortlaut des **Art. 3
    Buchst. b** („nur im Namen des Zahlers oder nur im Namen des Zahlungsempfängers“) und
    **ErwG 11 Satz 6** („Sind Agenten im Namen sowohl des Zahlers als auch des Zahlungsempfängers
    tätig …, sollte die Ausnahme für sie nur dann gelten, wenn sie zu keinem Zeitpunkt im Besitz von
    Kundengeldern sind oder diese kontrollieren.“). -/
inductive LesartHandelsagentArt3b where
  /-- **Wortlautlesart (Art. 3 Buchst. b):** Streng einseitige Vertretung („nur … oder nur“);
      zweiseitig tätige Plattformen fallen selbst ohne Besitz oder Kontrolle von Kundengeldern
      nicht unter Art. 3 Buchst. b (eine Erlaubnisfreiheit wäre gesondert außerhalb von Art. 3
      Buchst. b zu prüfen, z. B. mangels Zahlungsdienst nach Anhang I oder nach Art. 3 Buchst. j). -/
  | wortlautArt3bNurEineSeite
  /-- **Erwägungsgrund-11-Lesart (teleologisch-systematisch):** Auch zweiseitig im Namen sowohl des
      Zahlers als auch des Zahlungsempfängers tätige Handelsagenten/Plattformen unterfallen der
      Ausnahme des Art. 3 Buchst. b, solange sie zu keinem Zeitpunkt im Besitz von Kundengeldern
      sind oder diese kontrollieren (ErwG 11 Satz 6). -/
  | erwg11BeideOhneGeldverfuegung
deriving DecidableEq, Repr

/-- Art. 3 Buchst. b i. V. m. ErwG 11: Greift die Handelsagentenausnahme unter der gewählten
    Auslegungslesart `lesart`?
    * Ausschließlich einseitige Vertretung (Zahler ODER Zahlungsempfänger) → unter beiden Lesarten
      `true` (unabhängig vom Besitz von Kundengeldern).
    * Zweiseitige Plattform MIT Besitz/Kontrolle von Kundengeldern oder fehlende
      Verhandlungs- oder Abschlussbefugnis → unter beiden Lesarten `false`.
    * Zweiseitige Plattform OHNE Besitz/Kontrolle von Kundengeldern (`.fuerBeideOhneGeldverfuegung`)
      → Divergenzpunkt: `false` unter `.wortlautArt3bNurEineSeite`, `true` unter
      `.erwg11BeideOhneGeldverfuegung`! -/
def handelsagentAusnahmeArt3b (lesart : LesartHandelsagentArt3b)
    (k : HandelsagentKonstellation) : Bool :=
  match k with
  | .nurImNamenDesZahlers | .nurImNamenDesZahlungsempfaengers => true
  | .fuerBeideOhneGeldverfuegung =>
    match lesart with
    | .wortlautArt3bNurEineSeite => false
    | .erwg11BeideOhneGeldverfuegung => true
  | .fuerBeideMitGeldverfuegung | .ohneVerhandlungsOderAbschlussbefugnis => false

/-- Unterfall der Ausnahme für begrenzte Netze nach Art. 3 Buchst. k Ziff. i–iii. -/
inductive BegrenztesNetzFallArt3k where
  /-- Ziff. i: Nur Geschäftsräume des Emittenten oder begrenztes Netz von Dienstleistern. -/
  | begrenztesNetzZiffI
  /-- Ziff. ii: Sehr begrenztes Waren- oder Dienstleistungsspektrum. -/
  | sehrBegrenztesSpektrumZiffII
  /-- Ziff. iii: Nur in einem Mitgliedstaat gültiges sozial- oder steuerrechtlich reguliertes Instrument. -/
  | sozialSteuerInstrumentZiffIII
  /-- Instrument zur allgemeinen Verwendung (keine Ausnahme nach Art. 3 Buchst. k). -/
  | allgemeinesZahlungsinstrument
deriving DecidableEq, Repr

/-- Anzeigeschwelle nach Art. 37 Abs. 2: Gesamtwert der Zahlungsvorgänge der vorangegangenen
    12 Monate überschreitet **1 Mio. EUR** (`> 1_000_000`). -/
def anzeigeSchwelleBegrenztesNetzEuro : Nat := 1_000_000

/-- Art. 3 Buchst. k: Ist das Instrument sachlich vom Anwendungsbereich ausgenommen? -/
def begrenztesNetzAusnahmeArt3k : BegrenztesNetzFallArt3k → Bool
  | .allgemeinesZahlungsinstrument => false
  | _ => true

/-- Art. 37 Abs. 2: Besteht die gesetzliche Anzeigepflicht gegenüber der zuständigen Behörde?
    Gilt **nur** für Art. 3 Buchst. k **Ziff. i und ii** (nicht Ziff. iii!) und **nur** bei strenger
    Überschreitung von `1_000_000` EUR in den vorangegangenen 12 Monaten (`> 1_000_000`). -/
def anzeigepflichtBegrenztesNetzArt37Abs2 (fall : BegrenztesNetzFallArt3k)
    (gesamtwertVor12MonateEuro : Nat) : Bool :=
  match fall with
  | .begrenztesNetzZiffI | .sehrBegrenztesSpektrumZiffII =>
    gesamtwertVor12MonateEuro > anzeigeSchwelleBegrenztesNetzEuro
  | .sozialSteuerInstrumentZiffIII | .allgemeinesZahlungsinstrument => false

/-- Verwendungszweck eines über einen Telekommunikationsanbieter abgerechneten Zahlungsvorgangs
    nach Art. 3 Buchst. l Ziff. i–ii und ErwG 16. -/
inductive TelekomZahlungsZweck where
  /-- Ziff. i: Erwerb digitaler Inhalte oder Sprachdienste auf der Telekommunikationsrechnung. -/
  | digitaleInhalteOderSprachdienste
  /-- Ziff. ii Alt. 1: Gemeinnützige Tätigkeit (Spenden) über elektronisches Gerät auf Rechnung. -/
  | gemeinnuetzigeTaetigkeit
  /-- Ziff. ii Alt. 2: Erwerb von (elektronischen) Tickets (ErwG 16: Beförderung, Parken, Eintritt). -/
  | tickets
  /-- Körperliche Waren oder sonstige Zwecke (ausdrücklich NICHT erfasst, ErwG 16!). -/
  | koerperlicheWarenOderSonstiges
deriving DecidableEq, Repr

/-- Obergrenze einer Einzelzahlung nach Art. 3 Buchst. l: **50 EUR** (`≤ 50`). -/
def telekomGrenzeEinzelzahlungEuro : Nat := 50

/-- Monatliche kumulative Obergrenze pro Teilnehmer nach Art. 3 Buchst. l: **300 EUR** (`≤ 300`). -/
def telekomGrenzeMonatlichEuro : Nat := 300

/-- Sachverhalt zur Prüfung der Telekommunikationsausnahme nach Art. 3 Buchst. l und Art. 37 Abs. 3. -/
structure TelekomAusnahmeSachverhalt where
  /-- Wird der Dienst von einem Anbieter elektronischer Kommunikationsnetze oder -dienste
      zusätzlich zu elektronischen Kommunikationsdiensten für einen Teilnehmer erbracht? -/
  anbieterElektronischerKommunikation : Bool
  /-- Verwendungszweck nach Art. 3 Buchst. l Ziff. i–ii. -/
  zweck : TelekomZahlungsZweck
  /-- Wert der Einzelzahlung in Euro (höchstens 50 EUR). -/
  einzelzahlungEuro : Nat
  /-- Kumulativer Wert der Zahlungsvorgänge des Teilnehmers im Monat in Euro (höchstens 300 EUR). -/
  monatlichKumulativEuro : Nat
deriving DecidableEq, Repr

/-- Art. 3 Buchst. l: Ist der Zahlungsvorgang von der PSD2 ausgenommen? -/
def telekomAusnahmeArt3l (s : TelekomAusnahmeSachverhalt) : Bool :=
  s.anbieterElektronischerKommunikation &&
    s.zweck != .koerperlicheWarenOderSonstiges &&
    s.einzelzahlungEuro ≤ telekomGrenzeEinzelzahlungEuro &&
    s.monatlichKumulativEuro ≤ telekomGrenzeMonatlichEuro

/-- Art. 37 Abs. 3: Besteht Anzeige- und jährliche Bestätigungsvermerkpflicht für einen Anbieter
    unter der Telekommunikationsausnahme (ohne Betrags-Freigrenze!)? -/
def anzeigeUndPruefpflichtTelekomArt37Abs3 (s : TelekomAusnahmeSachverhalt) : Bool :=
  telekomAusnahmeArt3l s

/-- Überblick über alle 15 Ausnahmetatbestände des Art. 3 Buchst. a–o. -/
inductive AusnahmeKatalogArt3 where
  | a_direkteBargeldzahlung
  | b_handelsagent (k : HandelsagentKonstellation)
  | c_gewerbsmaessigerGeldtransport
  | d_nichtGewerbsmaessigeGemeinnuetzigeBargelduebergabe
  | e_cashbackBeimHaendler
  | f_bargeldwechselOhneZahlungskonto
  | g_papierinstrumenteScheckWechselGutschein
  | h_zahlungsOderWertpapierabwicklungssystem
  | i_wertpapieranlagenBedienung
  | j_technischerDienstleister (besitzAnGeldbetraegen : Bool) (istPisOderAis : Bool)
  | k_begrenztesNetz (fall : BegrenztesNetzFallArt3k)
  | l_telekommunikation (s : TelekomAusnahmeSachverhalt)
  | m_eigenrechnungZwischenZdl
  | n_konzerninternOhneExternenZdl
  | o_unabhaengigerGeldautomat (erbringtWeitereAnhangIDienste : Bool)
  | keineAusnahme
deriving DecidableEq, Repr

/-- Art. 3 Buchst. a–o: Greift der geltend gemachte Ausnahmetatbestand unter der gewählten
    Lesart für die Handelsagentenausnahme (Art. 3 Buchst. b vs. ErwG 11)? -/
def ausnahmeArt3Anwendbar (lesart : LesartHandelsagentArt3b) : AusnahmeKatalogArt3 → Bool
  | .a_direkteBargeldzahlung => true
  | .b_handelsagent k => handelsagentAusnahmeArt3b lesart k
  | .c_gewerbsmaessigerGeldtransport => true
  | .d_nichtGewerbsmaessigeGemeinnuetzigeBargelduebergabe => true
  | .e_cashbackBeimHaendler => true
  | .f_bargeldwechselOhneZahlungskonto => true
  | .g_papierinstrumenteScheckWechselGutschein => true
  | .h_zahlungsOderWertpapierabwicklungssystem => true
  | .i_wertpapieranlagenBedienung => true
  | .j_technischerDienstleister besitzAnGeldern istPisOderAis => !besitzAnGeldern && !istPisOderAis
  | .k_begrenztesNetz fall => begrenztesNetzAusnahmeArt3k fall
  | .l_telekommunikation s => telekomAusnahmeArt3l s
  | .m_eigenrechnungZwischenZdl => true
  | .n_konzerninternOhneExternenZdl => true
  | .o_unabhaengigerGeldautomat weitereDienste => !weitereDienste
  | .keineAusnahme => false

/-- Art. 3 Buchst. o Satz 2: Bleiben die Gebührentransparenzpflichten der Art. 45, 48, 49 und 59
    trotz Ausnahmestellung des unabhängigen Geldautomatenbetreibers verbindlich? -/
def atmTransparenzpflichtArt3o : AusnahmeKatalogArt3 → Bool
  | .o_unabhaengigerGeldautomat false => true
  | _ => false

/-! ## Corporate Opt-out (Art. 38, Art. 61) und Kleinbetragsinstrumente (Art. 63) -/

/-- Art. 38 Abs. 1–2: Darf Titel III zwischen ZDL und Zahlungsdienstnutzer ganz oder teilweise
    vertraglich abbedungen werden (Corporate Opt-out)?
    * Verbraucher → `.nein`.
    * Sonstiger Nicht-Verbraucher → `.ja`.
    * Kleinstunternehmen → hängt an der nationalen Option nach Art. 38 Abs. 2
      (`msGleichstellungKleinstunternehmen = some true` → `.nein`, `some false` → `.ja`,
      `none` → `.offen`). -/
def corporateOptOutTitelIIIZulaessig (nutzer : NutzerStatus)
    (msGleichstellungKleinstunternehmen : Option Bool) : Ergebnis :=
  match nutzer with
  | .verbraucher => .nein
  | .sonstigerUnternehmer => .ja
  | .kleinstunternehmen => ergebnisNicht (vonOption msGleichstellungKleinstunternehmen)
  | .ungeklaert => .offen

/-- Einzelne Vorschriften des Titels IV zur Prüfung der Abdingbarkeit nach Art. 61 Abs. 1. -/
inductive TitelIVVorschrift where
  | art62Abs1_entgelteInformationspflichten
  | art62Abs4_surchargingVerbot
  | art64Abs3_widerrufZustimmung
  | art71_anzeigefrist13Monate
  | art72_beweislastAuthentifizierung
  | art73_haftungZdlNichtAutorisiert
  | art74_haftungZahler50Eur
  | art76_77_erstattungLastschrift
  | art80_unwiderruflichkeit
  | art89_90_haftungAusfuehrung
  | art94_datenschutz
  | art97_starkeKundenauthentifizierung
deriving DecidableEq, Repr

/-- Art. 61 Abs. 1: Gehört die Vorschrift zum abschließenden Katalog der im B2B-Bereich
    abdingbaren bzw. (bei Art. 71) in der Frist modifizierbaren Bestimmungen des Titels IV?
    **Nicht abdingbar** sind insbesondere Art. 62 Abs. 4 (Surcharging-Verbot), Art. 73 (Erstattung
    durch ZDL bei nicht autorisiertem Vorgang), Art. 94 (Datenschutz) und Art. 97 (SCA)! -/
def istNachArt61Abs1Abdingbar : TitelIVVorschrift → Bool
  | .art62Abs1_entgelteInformationspflichten
  | .art64Abs3_widerrufZustimmung
  | .art71_anzeigefrist13Monate
  | .art72_beweislastAuthentifizierung
  | .art74_haftungZahler50Eur
  | .art76_77_erstattungLastschrift
  | .art80_unwiderruflichkeit
  | .art89_90_haftungAusfuehrung => true
  | .art62Abs4_surchargingVerbot
  | .art73_haftungZdlNichtAutorisiert
  | .art94_datenschutz
  | .art97_starkeKundenauthentifizierung => false

/-- Art. 61 Abs. 1 und 3: Darf eine bestimmte Vorschrift des Titels IV zwischen ZDL und Nutzer
    abbedungen bzw. (Art. 71) fristlich abgeändert werden? -/
def corporateOptOutTitelIVZulaessig (v : TitelIVVorschrift) (nutzer : NutzerStatus)
    (msGleichstellungKleinstunternehmen : Option Bool) : Ergebnis :=
  if !istNachArt61Abs1Abdingbar v then
    .nein
  else
    match nutzer with
    | .verbraucher => .nein
    | .sonstigerUnternehmer => .ja
    | .kleinstunternehmen => ergebnisNicht (vonOption msGleichstellungKleinstunternehmen)
    | .ungeklaert => .offen

/-- Standard-Obergrenzen für Kleinbetragszahlungsinstrumente nach Art. 63 Abs. 1:
    30 EUR Einzelzahlung bzw. 150 EUR Ausgabenobergrenze oder maximal gespeicherter Betrag. -/
def kleinbetragEinzelGrenzeEuro : Nat := 30
def kleinbetragSpeicherOderAusgabenGrenzeEuro : Nat := 150
/-- Höchstgrenze bei nationaler Erhöhung für Instrumente auf Guthabenbasis nach Art. 63 Abs. 2: 500 EUR. -/
def kleinbetragPrepaidMaxEuro : Nat := 500

/-- Art. 63 Abs. 1: Qualifiziert sich ein Zahlungsinstrument unter den Standard-EU-Grenzen als
    Kleinbetragszahlungsinstrument (ohne nationale Verdopplung/Prepaid-Erhöhung nach Abs. 2)? -/
def istKleinbetragsinstrumentStandardArt63Abs1 (maxEinzelzahlungEuro : Option Nat)
    (ausgabenObergrenzeEuro : Option Nat) (maxGespeichertEuro : Option Nat) : Bool :=
  (match maxEinzelzahlungEuro with | some e => e ≤ kleinbetragEinzelGrenzeEuro | none => false) ||
  (match ausgabenObergrenzeEuro with | some a => a ≤ kleinbetragSpeicherOderAusgabenGrenzeEuro | none => false) ||
  (match maxGespeichertEuro with | some g => g ≤ kleinbetragSpeicherOderAusgabenGrenzeEuro | none => false)

/-- Art. 63 Abs. 2 Satz 2: Liegt ein national erhöhter Guthabenbetrag (Prepaid) noch innerhalb der
    unionsrechtlichen Obergrenze von 500 EUR? -/
def prepaidGrenzeZulaessigArt63Abs2 (betragEuro : Nat) : Bool :=
  betragEuro ≤ kleinbetragPrepaidMaxEuro

/-! ## Surcharging-Verbot (Art. 62 Abs. 3–5) und Cross-Act-Brücke zu Geoblocking Art. 5 Abs. 3 & VRRL Art. 19 -/

/-- Einordnung des Zahlungsinstruments für das Surcharging-Verbot nach Art. 62 Abs. 4. -/
inductive SurchargingInstrumentKategorie where
  /-- Vier-Parteien-Verbraucherkarte (Debit/Kredit), deren Interbankenentgelte durch Kapitel II
      der VO (EU) 2015/751 reguliert werden. -/
  | karteReguliertIfregKapII
  /-- SEPA-Überweisung oder SEPA-Lastschrift im Anwendungsbereich der VO (EU) Nr. 260/2012. -/
  | sepaZahlungsdienstVo260_2012
  /-- Nicht durch Kapitel II VO (EU) 2015/751 regulierte Karte (z. B. Firmenkarte, Drei-Parteien-System). -/
  | karteAusserhalbIfregKapII
  /-- Sonstiges Zahlungsinstrument außerhalb von IFReg Kap. II und SEPA-VO. -/
  | sonstigesAusserhalbSepaUndIfreg
deriving DecidableEq, Repr

/-- Eingaben zur Prüfung der Zulässigkeit eines vom Zahlungsempfänger verlangten Entgelts
    (Surcharging) nach Art. 62 Abs. 3–5 i. V. m. Art. 2 Abs. 2–4. -/
structure SurchargingAnfrageArt62 where
  /-- Räumliche und währungsbezogene Konstellation (entscheidend für Art. 2 Abs. 4 One-Leg!). -/
  standort : ZdlStandortKonstellation
  waehrung : WaehrungsKategorie
  /-- Art des Zahlungsinstruments. -/
  instrument : SurchargingInstrumentKategorie
  /-- Vom Zahlungsempfänger erhobenes Zusatzentgelt in Cent (`0` = kein Aufschlag). -/
  entgeltCent : Cent
  /-- Direkte Kosten, die dem Zahlungsempfänger für die Nutzung des Instruments entstehen (Cent). -/
  direkteKostenCent : Cent
  /-- Hat der Mitgliedstaat von der Verbots- oder Begrenzungsoption nach Art. 62 Abs. 5 für dieses
      Instrument Gebrauch gemacht? `none` → `.offen`. -/
  msVerbotArt62Abs5 : Option Bool
deriving DecidableEq, Repr

/-- Prüft die unionsrechtliche Kohärenz zwischen ZDL-Standort, Währung und Instrumentenkategorie:
    Kapitel II der Interbankenentgelt-VO (EU) 2015/751 (Art. 1 Abs. 1) und die SEPA-VO (EU) Nr.
    260/2012 (Art. 1 Abs. 1 — zudem auf Euro beschränkt) setzen zwingend voraus, dass *beide*
    beteiligten ZDL (bzw. der alleinige ZDL) in der Union ansässig sind. Eine One-Leg-Konstellation
    mit IFReg-Kap.-II-Karte oder SEPA-Dienst ist daher rechtlich ausgeschlossen. -/
def istKoharenteSurchargingKonstellation (standort : ZdlStandortKonstellation)
    (waehrung : WaehrungsKategorie) (instrument : SurchargingInstrumentKategorie) : Bool :=
  match instrument with
  | .karteReguliertIfregKapII =>
    standort == .beideZdlInUnion || standort == .einzelnerZdlInUnion
  | .sepaZahlungsdienstVo260_2012 =>
    (standort == .beideZdlInUnion || standort == .einzelnerZdlInUnion) && waehrung == .euro
  | .karteAusserhalbIfregKapII | .sonstigesAusserhalbSepaUndIfreg => true

/-- Art. 62 Abs. 3–5 i. V. m. Art. 2 Abs. 2–4: Ist die Erhebung des Zahlungsentgelts nach PSD2
    zulässig?
    * Außerhalb des räumlichen Geltungsbereichs (Art. 2 Abs. 1) oder bei rechtlich widersprüchlicher
      Eingabekombination (z. B. One-Leg mit IFReg-Kap.-II-Karte oder SEPA-Dienst, die nach Art. 1
      Abs. 1 VO (EU) 2015/751 bzw. Art. 1 Abs. 1 VO (EU) Nr. 260/2012 Two-Leg-EU voraussetzen) →
      `.offen`.
    * `entgeltCent = 0` → `.ja` (kein Entgelt; Ermäßigungen/Anreize sind nach Abs. 3 Satz 1 stets
      erlaubt).
    * Überschreitung der direkten Kosten (`entgeltCent > direkteKostenCent`) → stets `.nein`
      (Art. 62 Abs. 3 Satz 2, sowohl B2C als auch B2B und auch auf dem Unionsbestandteil von
      One-Leg-Zahlungsvorgängen!).
    * IFReg-Kap.-II-Karte oder SEPA-Dienst (stets Two-Leg / einzelner EU-ZDL) → stets `.nein`
      (zwingendes unionsweites Verbot nach Art. 62 Abs. 4).
    * Übrige Instrumente (einschließlich kohärenter One-Leg-Zahlungen mit Drittlandskarten oder
      Nicht-SEPA-Instrumenten, bei denen Art. 2 Abs. 4 den Ausschluss von Art. 62 Abs. 4 deklaratorisch
      bestätigt) → hängt an mitgliedstaatlichem Verbot nach Art. 62 Abs. 5 (`some true` → `.nein`,
      `some false` → `.ja`, `none` → `.offen`). -/
def surchargingZulaessigArt62 (a : SurchargingAnfrageArt62) : Ergebnis :=
  let regime := bestimmeGeltungsRegimeArt2 a.standort a.waehrung
  if regime == .nichtAnwendbar ||
     !istKoharenteSurchargingKonstellation a.standort a.waehrung a.instrument then
    .offen
  else if a.entgeltCent == 0 then
    .ja
  else if a.entgeltCent > a.direkteKostenCent then
    .nein
  else
    let unterArt62Abs4Verbot :=
      art62Abs4AnwendbarNachArt2 regime &&
      (a.instrument == .karteReguliertIfregKapII || a.instrument == .sepaZahlungsdienstVo260_2012)
    if unterArt62Abs4Verbot then
      .nein
    else
      ergebnisNicht (vonOption a.msVerbotArt62Abs5)

/-- Cross-Act-Projektion einer PSD2-Surcharging-Anfrage in die Geoblocking-Prüfung nach
    **Art. 5 Abs. 3 VO (EU) 2018/302** (`EuLawLean.Geoblocking.zahlungsEntgeltZulaessigArt5Abs3`). -/
def zuGeoblockingArt5Abs3 (a : SurchargingAnfrageArt62) :
    EuLawLean.Geoblocking.ZahlungsEntgeltAnfrageArt5Abs3 where
  karteAusserhalbInterbankenDeckel2015_751 := a.instrument == .karteAusserhalbIfregKapII
  zahlungsdienstAusserhalbSepa260_2012 := a.instrument == .sonstigesAusserhalbSepaUndIfreg
  mitgliedstaatlichesSurchargingVerbotArt62Abs5 := a.msVerbotArt62Abs5
  entgeltCent := a.entgeltCent
  unmittelbareKostenCent := a.direkteKostenCent

/-- Cross-Act-Bewertung nach **Art. 19 RL 2011/83/EU (Verbraucherrechte-Richtlinie)** unter Nutzung
    des importierten `EuLawLean.Verbraucherrechte.GeltungsModus`:
    * Gilt im B2C-Bereich (einschließlich Teilgeltung für Pauschalreisen und Personenbeförderung
      nach Art. 3 Abs. 3 Buchst. g und k RL 2011/83/EU, d. h. `modus ≠ .ausgeschlossen`).
    * Verbietet ausschließlich Entgelte *oberhalb* der unmittelbaren Kosten (`entgelt > kosten`),
      enthält aber selbst kein absolutes Surcharging-Verbot für regulierte Karten oder SEPA!
    * Im reinen B2B-Verkehr (`modus = .ausgeschlossen`) trifft Art. 19 VRRL keine Aussage (`.offen`). -/
def vrrlArt19EntgeltZulaessig (modus : EuLawLean.Verbraucherrechte.GeltungsModus)
    (entgeltCent direkteKostenCent : Cent) : Ergebnis :=
  if modus == .ausgeschlossen then
    .offen
  else
    vonBool (entgeltCent ≤ direkteKostenCent)

/-! ## Open Banking: Deckungsbestätigung (Art. 65), PIS (Art. 66), AIS (Art. 67) und Sperrung (Art. 68) -/

/-- Sachverhalt für ein Ersuchen um Deckungsbestätigung (Confirmation of Availability of Funds)
    nach Art. 65 Abs. 1–6. -/
structure DeckungsbestaetigungAnfrageArt65 where
  /-- Art. 65 Abs. 6: Ist auf dem kartengebundenen Zahlungsinstrument E-Geld gespeichert? -/
  istEgeldKarte : Bool
  /-- Art. 65 Abs. 1 Buchst. a: Ist das Zahlungskonto des Zahlers online zugänglich? -/
  zahlungskontoOnlineZugaenglich : Bool
  /-- Art. 65 Abs. 1 Buchst. b–c: Ausdrückliche Zustimmung des Zahlers gegenüber dem ASPSP vor
      dem ersten Ersuchen erteilt? -/
  ausdruecklicheZustimmungGegenueberAspspVorab : Bool
  /-- Art. 65 Abs. 2 Buchst. a: Ausdrückliche Zustimmung des Zahlers gegenüber dem CBPII erteilt? -/
  ausdruecklicheZustimmungGegenueberCbpii : Bool
  /-- Art. 65 Abs. 2 Buchst. b: Kartengebundener Zahlungsvorgang für den Betrag ausgelöst? -/
  kartenzahlungAusgeloest : Bool
  /-- Art. 65 Abs. 2 Buchst. c: Sichere Authentifizierung und Kommunikation nach Art. 98 Abs. 1
      Buchst. d erfüllt? `none` → `.offen`. -/
  sichereAuthentifizierungNachArt98Erfuellt : Option Bool
deriving DecidableEq, Repr

/-- Rechtsfolge eines zulässigen Art.-65-Ersuchens (Art. 65 Abs. 1, 3, 4). -/
inductive DeckungsbestaetigungErgebnisArt65 where
  /-- Zwingende unverzügliche binäre Antwort („Ja“ oder „Nein“), ohne Kontostandsmitteilung,
      ohne Speicher- oder Zweckentfremdungsrecht und ohne Recht des ASPSP zur Betragsblockierung. -/
  | binaereAntwortOhneKontostandUndOhneBlockierung
  /-- Kein Anspruch auf Deckungsbestätigung (z. B. E-Geld-Karte, Konto nicht online, fehlende
      Zustimmung oder fehlende sichere Authentifizierung). -/
  | ausgeschlossen
  /-- Abhängig von geklärter Art.-98-Authentifizierung (`none`). -/
  | offen
deriving DecidableEq, Repr

/-- Art. 65 Abs. 1–6: Prüft Anspruch und Rechtsfolge einer Deckungsbestätigung. -/
def pruefeDeckungsbestaetigungArt65 (a : DeckungsbestaetigungAnfrageArt65) :
    DeckungsbestaetigungErgebnisArt65 :=
  if a.istEgeldKarte || !a.zahlungskontoOnlineZugaenglich ||
     !a.ausdruecklicheZustimmungGegenueberAspspVorab ||
     !a.ausdruecklicheZustimmungGegenueberCbpii || !a.kartenzahlungAusgeloest then
    .ausgeschlossen
  else
    match a.sichereAuthentifizierungNachArt98Erfuellt with
    | some true => .binaereAntwortOhneKontostandUndOhneBlockierung
    | some false => .ausgeschlossen
    | none => .offen

/-- Art des Open-Banking-Zugangs (Art. 66 PIS vs. Art. 67 AIS). -/
inductive OpenBankingDienstArt where
  /-- Art. 66 / Anhang I Nr. 7: Zahlungsauslösedienst (PIS). -/
  | zahlungsausloesedienstPIS
  /-- Art. 67 / Anhang I Nr. 8: Kontoinformationsdienst (AIS). -/
  | kontoinformationsdienstAIS
deriving DecidableEq, Repr

/-- Sachverhalt zum Open-Banking-Kontozugang nach Art. 66 und Art. 67. -/
structure OpenBankingZugangAnfrage where
  dienst : OpenBankingDienstArt
  /-- Art. 66 Abs. 1 Satz 2 / Art. 67 Abs. 1 Satz 2: Ist das Zahlungskonto online zugänglich? -/
  zahlungskontoOnlineZugaenglich : Bool
  /-- Art. 66 Abs. 2 / Art. 67 Abs. 2 Buchst. a: Liegt die ausdrückliche Zustimmung des Nutzers vor? -/
  ausdruecklicheZustimmungNutzer : Bool
  /-- Art. 66 Abs. 5 / Art. 67 Abs. 4: Besteht eine vertragliche Beziehung zwischen Drittdienstleister
      und ASPSP? (Rechtlich ausdrücklich IRRELEVANT für das Zugangsrecht!) -/
  vertragMitAspspBesteht : Bool
  /-- Art. 66 Abs. 3 Buchst. d / Art. 67 Abs. 2 Buchst. c: Sichere Identifizierung und Kommunikation
      nach Art. 98 Abs. 1 Buchst. d? `none` → `.offen`. -/
  sichereIdentifizierungNachArt98 : Option Bool
  /-- Art. 66 Abs. 3 Buchst. a, e, h (PIS: kein Geldbesitz, keine Speicherung sensibler Daten,
      keine Änderung von Betrag/Empfänger) bzw. Art. 67 Abs. 2 Buchst. d–f (AIS: nur bezeichnete
      Konten, keine sensiblen Zahlungsdaten, Zweckbindung) eingehalten? -/
  tppPflichtenEingehalten : Option Bool
deriving DecidableEq, Repr

/-- Art. 66 und Art. 67: Besteht das gesetzliche Zugangsrecht zum Zahlungskonto (unabhängig vom
    Bestehen einer vertraglichen Beziehung zwischen Drittdienstleister und ASPSP)? -/
def openBankingZugangsrechtArt66_67 (a : OpenBankingZugangAnfrage) : Ergebnis :=
  if !a.zahlungskontoOnlineZugaenglich || !a.ausdruecklicheZustimmungNutzer then
    .nein
  else
    ergebnisUnd (vonOption a.sichereIdentifizierungNachArt98)
      (vonOption a.tppPflichtenEingehalten)

/-- Sachverhalt zur Zugangsverweigerung gegenüber einem PISP oder AISP durch den ASPSP nach
    Art. 68 Abs. 5–6. -/
structure TppZugangsverweigerungAnfrageArt68 where
  /-- Art. 68 Abs. 5 Satz 1: Liegen objektive und gebührend nachgewiesene Gründe im Zusammenhang
      mit einem nicht autorisierten oder betrügerischen Zugang des PISP/AISP vor? -/
  objektiveNachgewieseneBetrugsOderMissbrauchsgruende : Option Bool
  /-- Art. 68 Abs. 5 UAbs. 2: Bestehen die Gründe derzeit noch fort? -/
  gruendeBestehenNochFort : Bool
  /-- Art. 68 Abs. 5 Satz 2–3: Wurde der Zahler (möglichst vor, spätestens unverzüglich nach
      Verweigerung) unterrichtet? -/
  zahlerUnterrichtet : Bool
  /-- Art. 68 Abs. 5 Satz 3 Ausnahme: Würde die Unterrichtung objektiv begründeten
      Sicherheitserwägungen oder Unions- oder nationalem Recht zuwiderlaufen? -/
  unterrichtungAusSicherheitsOderRechtsgruendenUnzulaessig : Option Bool
  /-- Art. 68 Abs. 6: Wurde der Vorfall unverzüglich der zuständigen Behörde gemeldet? -/
  vorfallBehoerdeGemeldet : Bool
deriving DecidableEq, Repr

/-- Art. 68 Abs. 5: Ist die Verweigerung des Kontozugangs gegenüber dem PISP/AISP materiell
    gerechtfertigt (einschließlich sofortiger Aufhebungspflicht nach Wegfall der Gründe)? -/
def tppZugangsverweigerungMateriellZulaessigArt68Abs5
    (a : TppZugangsverweigerungAnfrageArt68) : Ergebnis :=
  if !a.gruendeBestehenNochFort then
    .nein
  else
    vonOption a.objektiveNachgewieseneBetrugsOderMissbrauchsgruende

/-- Art. 68 Abs. 5–6: Ist das Vorgehen des ASPSP insgesamt (materielle Rechtfertigung,
    Zahlerunterrichtung oder Befreiungsgrund UND zwingende Behördenmeldung nach Abs. 6)
    rechtskonform? -/
def tppZugangsverweigerungVollKonformArt68Abs5_6
    (a : TppZugangsverweigerungAnfrageArt68) : Ergebnis :=
  let unterrichtungOk : Ergebnis :=
    if a.zahlerUnterrichtet then .ja
    else vonOption a.unterrichtungAusSicherheitsOderRechtsgruendenUnzulaessig
  ergebnisUnd (tppZugangsverweigerungMateriellZulaessigArt68Abs5 a)
    (ergebnisUnd unterrichtungOk (vonBool a.vorfallBehoerdeGemeldet))

/-! ## Beweise, beidseitige Schwellenkanten und Cross-Act-Struktursätze -/

/-- Art. 4 Nr. 36 i. V. m. Empfehlung 2003/361/EG: Beidseitige Schwellenkanten für
    Kleinstunternehmen (`9` vs. `10` Beschäftigte; `2_000_000` vs. `2_000_001` EUR). -/
theorem art4_nr36_kleinstunternehmen_grenzen :
    istKleinstunternehmenArt4Nr36 ⟨9, 2_000_000, 5_000_000⟩ = true ∧
    istKleinstunternehmenArt4Nr36 ⟨10, 2_000_000, 2_000_000⟩ = false ∧
    istKleinstunternehmenArt4Nr36 ⟨9, 2_000_001, 2_000_000⟩ = true ∧
    istKleinstunternehmenArt4Nr36 ⟨9, 2_000_001, 2_000_001⟩ = false := by
  decide

/-- Art. 2 Abs. 2–4: Systematische Trennung von Two-Leg (EU-Währung vs. Drittstaatswährung) und
    One-Leg — einschließlich der materiellen One-Leg-Ausnahmen für **Art. 76–77** (nicht-SEPA
    empfängerausgelöste Zahlungen) und **Art. 89** (Ausführungshaftung), des gegenüber VO (EU)
    2015/751 und VO (EU) Nr. 260/2012 deklaratorischen Ausschlusses von Art. 62 Abs. 4 sowie der
    Fortgeltung von Art. 62 Abs. 3 Satz 2 und Art. 62 Abs. 5 für den Unionsbestandteil. -/
theorem art2_one_leg_ausnahmen :
    bestimmeGeltungsRegimeArt2 .beideZdlInUnion .euro = .vollArt2Abs2 ∧
    bestimmeGeltungsRegimeArt2 .beideZdlInUnion .drittstaatWaehrung = .drittwaehrungTwoLegArt2Abs3 ∧
    bestimmeGeltungsRegimeArt2 .nurEinZdlInUnionOneLeg .euro = .oneLegArt2Abs4 ∧
    art62Abs4AnwendbarNachArt2 .vollArt2Abs2 = true ∧
    art62Abs4AnwendbarNachArt2 .oneLegArt2Abs4 = false ∧
    art76_77AnwendbarNachArt2 .vollArt2Abs2 = true ∧
    art76_77AnwendbarNachArt2 .oneLegArt2Abs4 = false ∧
    art89AnwendbarNachArt2 .vollArt2Abs2 = true ∧
    art89AnwendbarNachArt2 .oneLegArt2Abs4 = false ∧
    art62Abs3Und5AnwendbarNachArt2 .oneLegArt2Abs4 = true := by
  decide

/-- Art. 3 Buchst. b (unstreitiger Kern unter beiden Lesarten): Rein einseitige Vertretung (Zahler
    ODER Zahlungsempfänger) ist stets erfasst; zweiseitige Plattformen *mit* Besitz oder Kontrolle
    von Kundengeldern sowie fehlende Verhandlungs- oder Abschlussbefugnis fallen unter keiner Lesart
    unter Art. 3 Buchst. b. -/
theorem art3_b_handelsagent_nur_einseitig (l : LesartHandelsagentArt3b) :
    handelsagentAusnahmeArt3b l .nurImNamenDesZahlers = true ∧
    handelsagentAusnahmeArt3b l .nurImNamenDesZahlungsempfaengers = true ∧
    handelsagentAusnahmeArt3b l .fuerBeideMitGeldverfuegung = false ∧
    handelsagentAusnahmeArt3b l .ohneVerhandlungsOderAbschlussbefugnis = false := by
  cases l <;> decide

/-- **Befundsatz zu Art. 3 Buchst. b vs. ErwG 11 (`PS-N1`, zweiseitiger Handelsagent ohne
    Geldverfügung):**
    1. **Echte Lesartendivergenz auf `.fuerBeideOhneGeldverfuegung`:** Unter der strengen
       Wortlautlesart des Art. 3 Buchst. b („nur im Namen des Zahlers oder nur im Namen des
       Zahlungsempfängers“) greift die Ausnahme nicht (`false`), während die Erwägungsgrund-11-Lesart
       (ErwG 11 Satz 6: beiderseitige Vertretung ohne Besitz oder Kontrolle von Kundengeldern) die
       Ausnahme bejaht (`true`) — sowohl in `handelsagentAusnahmeArt3b` als auch durchgereicht über
       `ausnahmeArt3Anwendbar`.
    2. **Übereinstimmung in allen übrigen Konstellationen (beide Lesarten):** Rein einseitige
       Vertretung ist stets privilegiert (`true`), zweiseitige Vertretung *mit* Geldverfügung und
       fehlende Abschlussbefugnis sind stets ausgeschlossen (`false`). -/
theorem art3_b_handelsagent_vs_erwg11_divergenz :
    handelsagentAusnahmeArt3b .wortlautArt3bNurEineSeite .fuerBeideOhneGeldverfuegung = false ∧
    handelsagentAusnahmeArt3b .erwg11BeideOhneGeldverfuegung .fuerBeideOhneGeldverfuegung = true ∧
    ausnahmeArt3Anwendbar .wortlautArt3bNurEineSeite (.b_handelsagent .fuerBeideOhneGeldverfuegung) = false ∧
    ausnahmeArt3Anwendbar .erwg11BeideOhneGeldverfuegung (.b_handelsagent .fuerBeideOhneGeldverfuegung) = true ∧
    (∀ l : LesartHandelsagentArt3b,
      handelsagentAusnahmeArt3b l .nurImNamenDesZahlers = true ∧
      handelsagentAusnahmeArt3b l .nurImNamenDesZahlungsempfaengers = true ∧
      handelsagentAusnahmeArt3b l .fuerBeideMitGeldverfuegung = false ∧
      handelsagentAusnahmeArt3b l .ohneVerhandlungsOderAbschlussbefugnis = false) := by
  refine ⟨rfl, rfl, rfl, rfl, fun l => ?_⟩
  cases l <;> decide

/-- Art. 3 Buchst. k und Art. 37 Abs. 2: Beidseitige Schwellenkante bei **1 Mio. EUR**
    (`1_000_000` vs. `1_000_001` EUR) sowie Befreiung der Ziff. iii von der Anzeigepflicht. -/
theorem art37_2_begrenztes_netz_1mio_grenze :
    anzeigepflichtBegrenztesNetzArt37Abs2 .begrenztesNetzZiffI 1_000_000 = false ∧
    anzeigepflichtBegrenztesNetzArt37Abs2 .begrenztesNetzZiffI 1_000_001 = true ∧
    anzeigepflichtBegrenztesNetzArt37Abs2 .sehrBegrenztesSpektrumZiffII 1_000_000 = false ∧
    anzeigepflichtBegrenztesNetzArt37Abs2 .sehrBegrenztesSpektrumZiffII 1_000_001 = true ∧
    anzeigepflichtBegrenztesNetzArt37Abs2 .sozialSteuerInstrumentZiffIII 5_000_000 = false := by
  decide

/-- Art. 3 Buchst. l und Art. 37 Abs. 3: Exakte beidseitige Betragsgrenzen der
    Telekommunikationsausnahme (**50 vs. 51 EUR** Einzelzahlung; **300 vs. 301 EUR** monatlich)
    sowie Ausschluss körperlicher Waren (ErwG 16). -/
theorem art3_l_telekom_grenzen_50_und_300 :
    telekomAusnahmeArt3l ⟨true, .digitaleInhalteOderSprachdienste, 50, 300⟩ = true ∧
    telekomAusnahmeArt3l ⟨true, .digitaleInhalteOderSprachdienste, 51, 300⟩ = false ∧
    telekomAusnahmeArt3l ⟨true, .tickets, 50, 300⟩ = true ∧
    telekomAusnahmeArt3l ⟨true, .tickets, 50, 301⟩ = false ∧
    telekomAusnahmeArt3l ⟨true, .koerperlicheWarenOderSonstiges, 10, 10⟩ = false ∧
    anzeigeUndPruefpflichtTelekomArt37Abs3 ⟨true, .gemeinnuetzigeTaetigkeit, 50, 300⟩ = true := by
  decide

/-- Art. 3 Buchst. o: Unabhängige Geldautomatenbetreiber bleiben trotz Ausnahmestellung an die
    Gebührentransparenzpflichten der Art. 45, 48, 49 und 59 gebunden. -/
theorem art3_o_atm_transparenz_trotz_ausnahme (l : LesartHandelsagentArt3b) :
    ausnahmeArt3Anwendbar l (.o_unabhaengigerGeldautomat false) = true ∧
    atmTransparenzpflichtArt3o (.o_unabhaengigerGeldautomat false) = true ∧
    ausnahmeArt3Anwendbar l (.o_unabhaengigerGeldautomat true) = false := by
  cases l <;> decide

/-- Art. 38, Art. 61 und Art. 63: Corporate Opt-out, nationale Kleinstunternehmensoption und
    unabdingbarer Kern des Titels IV (Art. 62 Abs. 4, Art. 73, Art. 94, Art. 97) sowie
    Kleinbetragsgrenzen (`30`/`31`, `150`/`151`, Prepaid `500`/`501` EUR). -/
theorem art38_61_63_opt_out_und_kleinbetrag :
    corporateOptOutTitelIIIZulaessig .verbraucher (some false) = .nein ∧
    corporateOptOutTitelIIIZulaessig .sonstigerUnternehmer (some true) = .ja ∧
    corporateOptOutTitelIIIZulaessig .kleinstunternehmen (some true) = .nein ∧
    corporateOptOutTitelIIIZulaessig .kleinstunternehmen (some false) = .ja ∧
    corporateOptOutTitelIIIZulaessig .kleinstunternehmen none = .offen ∧
    corporateOptOutTitelIVZulaessig .art74_haftungZahler50Eur .sonstigerUnternehmer none = .ja ∧
    corporateOptOutTitelIVZulaessig .art62Abs4_surchargingVerbot .sonstigerUnternehmer none = .nein ∧
    corporateOptOutTitelIVZulaessig .art73_haftungZdlNichtAutorisiert .sonstigerUnternehmer none = .nein ∧
    corporateOptOutTitelIVZulaessig .art97_starkeKundenauthentifizierung .sonstigerUnternehmer none = .nein ∧
    istKleinbetragsinstrumentStandardArt63Abs1 (some 30) none none = true ∧
    istKleinbetragsinstrumentStandardArt63Abs1 (some 31) none none = false ∧
    istKleinbetragsinstrumentStandardArt63Abs1 none (some 150) none = true ∧
    istKleinbetragsinstrumentStandardArt63Abs1 none (some 151) none = false ∧
    prepaidGrenzeZulaessigArt63Abs2 500 = true ∧
    prepaidGrenzeZulaessigArt63Abs2 501 = false := by
  decide

/-- **Cross-Act-Satz (PSD2 Art. 62 Abs. 3–5 + Art. 2 Abs. 4 × Geoblocking-VO Art. 5 Abs. 3 ×
    Verbraucherrechte-RL Art. 19):**
    1. Bei Two-Leg-Zahlungen mit IFReg-Kap.-II-regulierter Karte oder SEPA-Dienst verschärft Art. 62
       Abs. 4 PSD2 (gleichlaufend mit `Geoblocking.zahlungsEntgeltZulaessigArt5Abs3`) das reine
       Kostendeckelungsgebot des Art. 19 VRRL zu einem absoluten Surcharging-Verbot (`entgelt = 100`
       bei `kosten = 100`: VRRL `.ja`, PSD2 `.nein`, Geoblocking `.nein`).
    2. Bei nicht regulierten Karten (z. B. Firmenkarte/Drei-Parteien-System) und fehlendem nationalen
       Verbot nach Art. 62 Abs. 5 laufen PSD2, Geoblocking-VO und VRRL an der exakten Cent-Kante
       (`100` vs. `101` Cent) deckungsgleich; im reinen B2B-Verkehr greift Art. 19 VRRL nicht,
       während Art. 62 Abs. 3 Satz 2 PSD2 die Direktkostendeckelung dennoch durchsetzt.
    3. **Kohärente One-Leg-Konstellation (Art. 2 Abs. 4 PSD2) und Unmöglichkeit von
       One-Leg-IFReg/SEPA:** Da Kapitel II VO (EU) 2015/751 (Art. 1 Abs. 1) und die SEPA-VO (EU)
       Nr. 260/2012 (Art. 1 Abs. 1) zwei EU-ansässige ZDL (bzw. einen alleinigen EU-ZDL)
       voraussetzen, weist `surchargingZulaessigArt62` widersprüchliche One-Leg-IFReg/SEPA-Eingaben
       ehrlich als `.offen` ab; für kohärente One-Leg-Kartenzahlungen (z. B. Drittlandsemittent,
       `.karteAusserhalbIfregKapII`) greift Art. 62 Abs. 4 deklaratorisch nicht, während die
       Direktkostendeckelung nach Art. 62 Abs. 3 Satz 2 (`100` vs. `101` Cent), die nationale
       Verbotsoption nach Art. 62 Abs. 5 sowie im B2C-Bereich Art. 19 VRRL unverändert greifen. -/
theorem cross_act_surcharging_psd2_geoblocking_vrrl :
    let twoLegIfreg : SurchargingAnfrageArt62 :=
      ⟨.beideZdlInUnion, .euro, .karteReguliertIfregKapII, 100, 100, some false⟩
    let twoLegSepa : SurchargingAnfrageArt62 :=
      ⟨.beideZdlInUnion, .euro, .sepaZahlungsdienstVo260_2012, 50, 100, some false⟩
    let firmenkarteGleich : SurchargingAnfrageArt62 :=
      ⟨.beideZdlInUnion, .euro, .karteAusserhalbIfregKapII, 100, 100, some false⟩
    let firmenkarteUeber : SurchargingAnfrageArt62 :=
      ⟨.beideZdlInUnion, .euro, .karteAusserhalbIfregKapII, 101, 100, some false⟩
    let oneLegDrittlandKarte : SurchargingAnfrageArt62 :=
      ⟨.nurEinZdlInUnionOneLeg, .euro, .karteAusserhalbIfregKapII, 100, 100, some false⟩
    -- 1. Two-Leg IFReg & SEPA: PSD2 Art. 62(4) & Geoblocking Art. 5(3) verbieten strikt, VRRL Art. 19 erlaubt Kostendeckung
    surchargingZulaessigArt62 twoLegIfreg = .nein ∧
    EuLawLean.Geoblocking.zahlungsEntgeltZulaessigArt5Abs3 (zuGeoblockingArt5Abs3 twoLegIfreg) = .nein ∧
    vrrlArt19EntgeltZulaessig .voll twoLegIfreg.entgeltCent twoLegIfreg.direkteKostenCent = .ja ∧
    surchargingZulaessigArt62 twoLegSepa = .nein ∧
    EuLawLean.Geoblocking.zahlungsEntgeltZulaessigArt5Abs3 (zuGeoblockingArt5Abs3 twoLegSepa) = .nein ∧
    -- 2. Firmenkarte / Drei-Parteien-System: exakte Cent-Kante (100 vs. 101) in allen drei Akten + B2B-Abdeckung
    surchargingZulaessigArt62 firmenkarteGleich = .ja ∧
    EuLawLean.Geoblocking.zahlungsEntgeltZulaessigArt5Abs3 (zuGeoblockingArt5Abs3 firmenkarteGleich) = .ja ∧
    vrrlArt19EntgeltZulaessig .voll firmenkarteGleich.entgeltCent firmenkarteGleich.direkteKostenCent = .ja ∧
    surchargingZulaessigArt62 firmenkarteUeber = .nein ∧
    EuLawLean.Geoblocking.zahlungsEntgeltZulaessigArt5Abs3 (zuGeoblockingArt5Abs3 firmenkarteUeber) = .nein ∧
    vrrlArt19EntgeltZulaessig .voll firmenkarteUeber.entgeltCent firmenkarteUeber.direkteKostenCent = .nein ∧
    vrrlArt19EntgeltZulaessig .ausgeschlossen firmenkarteUeber.entgeltCent firmenkarteUeber.direkteKostenCent = .offen ∧
    -- 3. Kohärente One-Leg-Drittlandskarte (Art. 62 Abs. 3 S. 2, Abs. 5 & VRRL Art. 19 greifen; inkohärentes One-Leg-IFReg/SEPA → .offen):
    surchargingZulaessigArt62 oneLegDrittlandKarte = .ja ∧
    surchargingZulaessigArt62 { oneLegDrittlandKarte with entgeltCent := 101 } = .nein ∧
    surchargingZulaessigArt62 { oneLegDrittlandKarte with msVerbotArt62Abs5 := some true } = .nein ∧
    vrrlArt19EntgeltZulaessig .voll oneLegDrittlandKarte.entgeltCent oneLegDrittlandKarte.direkteKostenCent = .ja ∧
    vrrlArt19EntgeltZulaessig .voll 101 oneLegDrittlandKarte.direkteKostenCent = .nein ∧
    surchargingZulaessigArt62 ⟨.nurEinZdlInUnionOneLeg, .euro, .karteReguliertIfregKapII, 100, 100, some false⟩ = .offen ∧
    surchargingZulaessigArt62 ⟨.nurEinZdlInUnionOneLeg, .euro, .sepaZahlungsdienstVo260_2012, 100, 100, some false⟩ = .offen := by
  decide

/-- Universeller Invarianzsatz zu Art. 66 Abs. 5 und Art. 67 Abs. 4: Das Bestehen oder Fehlen einer
    vertraglichen Beziehung zwischen Drittdienstleister (PISP/AISP) und ASPSP hat keinerlei Einfluss
    auf das gesetzliche Open-Banking-Zugangsrecht. -/
theorem art66_67_kein_vertragszwang_mit_aspsp (a : OpenBankingZugangAnfrage) :
    openBankingZugangsrechtArt66_67 { a with vertragMitAspspBesteht := true } =
    openBankingZugangsrechtArt66_67 { a with vertragMitAspspBesteht := false } := by
  rfl

/-- Art. 65, Art. 66–67 und Art. 68: E-Geld-Ausschluss bei Deckungsbestätigung, Online-Erfordernis
    bei Open Banking und zwingende Behördenmeldung (Art. 68 Abs. 6) bei Zugangsverweigerung. -/
theorem art65_68_open_banking_und_sperrung :
    pruefeDeckungsbestaetigungArt65 ⟨false, true, true, true, true, some true⟩ =
      .binaereAntwortOhneKontostandUndOhneBlockierung ∧
    pruefeDeckungsbestaetigungArt65 ⟨true, true, true, true, true, some true⟩ = .ausgeschlossen ∧
    pruefeDeckungsbestaetigungArt65 ⟨false, false, true, true, true, some true⟩ = .ausgeschlossen ∧
    openBankingZugangsrechtArt66_67 ⟨.zahlungsausloesedienstPIS, true, true, false, some true, some true⟩ = .ja ∧
    openBankingZugangsrechtArt66_67 ⟨.kontoinformationsdienstAIS, false, true, true, some true, some true⟩ = .nein ∧
    tppZugangsverweigerungVollKonformArt68Abs5_6 ⟨some true, true, true, some false, true⟩ = .ja ∧
    tppZugangsverweigerungVollKonformArt68Abs5_6 ⟨some true, true, true, some false, false⟩ = .nein ∧
    tppZugangsverweigerungMateriellZulaessigArt68Abs5 ⟨some true, false, true, some false, true⟩ = .nein := by
  decide

end EuLawLean.PSD2
