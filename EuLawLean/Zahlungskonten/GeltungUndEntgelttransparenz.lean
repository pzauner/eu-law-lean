import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Zahlungskonten-Richtlinie (PAD): Anwendungsbereich, Begriffe und Entgelttransparenz (Art. 1–8 RL 2014/92/EU)

Rechtsakt: Richtlinie 2014/92/EU des Europäischen Parlaments und des Rates vom 23. Juli 2014 über
die Vergleichbarkeit von Zahlungskontoentgelten, den Wechsel von Zahlungskonten und den Zugang zu
Zahlungskonten mit grundlegenden Funktionen (Payment Accounts Directive — PAD), Erstfassung im
Amtsblatt ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`).

Quellen- und Fassungshinweis (CELLAR-Audit):
* `32014L0092` (ABl. L 257 vom 28. 8. 2014, S. 214) ist die **einzige maßgebliche deutsche Fassung**.
  Es existieren keine Änderungsrechtsakte bis 2026; die konsolidierte Fassung
  `02014L0092-20140828` (nur `CES`) sowie die drei Berichtigungen `32014L0092R(01)` (`CES`,
  23. 3. 2018), `32014L0092R(02)` (`CES`, 27. 7. 2023) und `32014L0092R(03)` (vom **10. 12. 2026**,
  nur `ITA`, `MLT`, `POL`, `SLK`, `SPA`) enthalten kein `DEU`.

Text-, System-, Sprach- und Rechtsprechungsbefunde in Kapitel I–II (`32014L0092`):
* **Funktionaler Kontobegriff (Art. 1 Abs. 6) vs. tägliche Nutzung / Alltagsnutzung (ErwG 12):**
  - Der verfügende Teil (Art. 1 Abs. 6 UAbs. 1) definiert den Anwendungsbereich rein funktional
    anhand dreier Mindestfunktionen (Einzahlung, Bargeldabhebung, Ausführung/Empfang von
    Zahlungsvorgängen einschl. Überweisungen an und von Dritten).
  - ErwG 12 schließt Spar-, Kreditkarten-, Hypotheken-Giro- und E-Geld-Konten grundsätzlich aus
    und holt sie erst zurück, wenn sie sämtliche drei Funktionen umfassen *und* zusätzlich in DE
    „auf täglicher Basis für Zahlungsvorgänge genutzt werden“ (Frequenzkriterium) — gegenüber EN
    „used for day-to-day payment transactions“ und FR „utilisés pour exécuter des opérations de
    paiement quotidiennes“ (Art der Nutzung als Alltagszahlungen).
  - Nach ständiger Rechtsprechung des EuGH entfalten Erwägungsgründe keine verbindliche
    Rechtswirkung und rechtfertigen keine Abweichung vom verfügenden Teil (EuGH C-162/97,
    *Nilsson*, Rn. 54; C-136/04, *Deutsches Milch-Kontor*, Rn. 32). Auch **EuGH, Urt. v.
    4. 10. 2018, C-191/17, *ING-DiBa*, ECLI:EU:C:2018:809** stellt für den Zahlungskontobegriff
    (unter ausdrücklicher Bezugnahme auf RL 2014/92/EU) funktional auf die unmittelbare Möglichkeit
    von Zahlungsvorgängen an und von Dritten ab. Modelliert über `LesartArt1Abs6Erwg12`.
* **Veraltete Rechtsaktsverweise (`V`):**
  - Art. 2 Nr. 4, 6, 7 und 9 sowie Art. 4 Abs. 1 und Art. 5 Abs. 1 verweisen noch auf die durch
    RL (EU) 2015/2366 (PSD2) zum 13. 1. 2018 aufgehobene **RL 2007/64/EG** (PSD1) — rechtlich
    aufgefangen durch die Umleitungsnorm des **Art. 114 RL (EU) 2015/2366** (Live-Brücke in
    `DurchsetzungUndZahlungsverkehrBruecken.lean`).
  - Art. 1 Abs. 7 verweist noch auf die aufgehobene **RL 2005/60/EG** (AMLD3) — aufgefangen über
    Art. 66 RL (EU) 2015/849 (AMLD4; künftig abgelöst durch RL (EU) 2024/1640 / VO (EU) 2024/1624).
  - Art. 4 Abs. 1 und Art. 5 Abs. 1 verweisen auf **RL 2008/48/EG** (aufgehoben zum 20. 11. 2026
    mit Umleitung auf CCD2 RL (EU) 2023/2225 nach Art. 47 UAbs. 4 RL (EU) 2023/2225).
* **Gesamtkostenindikator nur im Erwägungsgrund (ErwG 19 vs. Art. 4):**
  ErwG 19 nennt ausdrücklich die Möglichkeit der Mitgliedstaaten, einen umfassenden
  Kostenindikator (jährliche Gesamtkosten) mit der Entgeltinformation vorzuschreiben; der operative
  Wortlaut des Art. 4 selbst enthält jedoch keine unionsweite Pflicht zu einem Gesamtkostenindikator
  (allenfalls gemeinsame Übermittlung nach Art. 4 Abs. 2 UAbs. 2).
* **Art. 8 (Paketkonten) — bloße Aufklärungspflicht ohne Entbündelungspflicht:**
  Im Gegensatz zum strengen Kopplungsverbot beim Basiskonto (Art. 16 Abs. 9) verpflichtet Art. 8
  bei regulären Paketkonten nicht zum separaten Angebot des Zahlungskontos. Ist das Zahlungskonto
  *nicht* separat erwerbbar, greift nach dem Wortlaut („und, falls ja, gesondert Auskunft über die
  Kosten und Entgelte erteilt…“) nicht einmal die Pflicht zur gesonderten Kostenaufschlüsselung der
  übrigen Paketbestandteile.
* **Wirkungsloser deutschsprachiger Amtsblatt-Tippfehler:** ErwG 17 enthält eine Wortdoppelung
  („der der Kommission“).

Lesarten:
* `LesartArt1Abs6Erwg12`:
  - `funktionalArt1Abs6`: Rein funktionale Lesart des verfügenden Teils (Art. 1 Abs. 6 UAbs. 1)
    im Lichte von *Nilsson*, *Deutsches Milch-Kontor* und *ING-DiBa* (C-191/17) — jedes
    Verbraucherkonto mit allen drei Kernfunktionen ist unabhängig von täglicher Nutzung erfasst.
  - `erwg12Alltagsnutzung`: Lesart mit zusätzlichem Nutzungskriterium aus ErwG 12 (DE „auf
    täglicher Basis“ vs. EN „day-to-day“ / FR „opérations de paiement quotidiennes“).

Modelliert:
* **Art. 1 Abs. 1–7 und Art. 2 Nr. 1, 3, 15, 17, 24:**
  - Sachlicher und persönlicher Anwendungsbereich (Kap. II und III für alle Zahlungsdienstleister;
    Kap. IV zwingend für Kreditinstitute, optional für sonstige ZDL nach Abs. 4 UAbs. 2;
    Ausnahmeoption für Art.-2-Abs.-5-CRD-Unternehmen nach Abs. 5).
  - Funktionaler Zahlungskontobegriff (Art. 1 Abs. 6: Einzahlung von Geldbeträgen, Bargeldabhebung
    sowie Ausführung und Empfang von Zahlungsvorgängen einschl. Überweisungen an/von Dritte;
    Abgrenzung eingeschränkter Konten wie Spar-, Kreditkarten-, Hypotheken-Giro- oder E-Geld-Konten
    nach ErwG 12; mitgliedstaatliche Ausweitungsoption nach Abs. 6 UAbs. 2).
  - Verbraucherbegriff (Art. 2 Nr. 1 i. V. m. ErwG 12 einschließlich ad-personam-Abgrenzung).
* **Art. 3:** Vorläufige Liste von **10 bis 20** repräsentativsten entgeltpflichtigen Diensten
  (Abs. 1; beidseitige Grenzen `9`/`10` und `20`/`21`), Veröffentlichungsfrist von **3 Monaten**
  nach Inkrafttreten des RTS (Abs. 5; `3`/`4` Monate) und **4-Jahres**-Bewertungszyklus (Abs. 6;
  `4`/`5` Jahre).
* **Art. 4:** Vorvertragliche **Entgeltinformation** (Abs. 1–3, 5 — eigenständiges kurzes Dokument,
  Überschrift „Entgeltinformation“, gemeinsames Symbol, Schwarz-Weiß-Lesbarkeit, Paketoffenlegung,
  jederzeitige Zugänglichkeit einschl. für Nichtkunden, unentgeltliche Aushändigung, fakultativer
  nationaler Gesamtkostenindikator nach ErwG 19) und **Glossar** (Abs. 4–5).
* **Art. 5:** Mindestens **jährliche** (`≤ 12` Monate; `12`/`13` Monate) unentgeltliche
  **Entgeltaufstellung** mit Pflichtangaben (Abs. 2 Buchst. a–e) und Formvorgaben (Abs. 3).
* **Art. 6:** Verwendung standardisierter Begriffe und Zulässigkeit firmeneigener
  Produktbezeichnungen (in Entgeltinformation/Entgeltaufstellung nur zusätzlich und untergeordnet;
  in sonstigen Vertrags-, Geschäfts- und Marketinginformationen bei eindeutiger Zuordnung).
* **Art. 7:** Unabhängige, entgeltfreie **Vergleichswebsites** und sämtliche sieben
  Qualitätskriterien des Abs. 3 Buchst. a–g (unbestimmte Rechtsbegriffe wie „wesentlicher Teil des
  Marktes“ ehrlich über `Option Bool` → `.offen`).
* **Art. 8:** Informations- und Kostenaufschlüsselungspflichten bei **Paketkonten** in Kombination
  mit Nicht-Zahlungskonto-Produkten oder -Diensten.

Nicht modelliert:
* Einzelne technische Regulierungs- und Durchführungsstandards der EBA (DelVO (EU) 2018/32 zur
  Unionsterminologie sowie DVO (EU) 2018/33 und DVO (EU) 2018/34 zu Format und Symbol von
  Entgeltaufstellung und Entgeltinformation nach Art. 3 Abs. 4, Art. 4 Abs. 6 und Art. 5 Abs. 4).
* Konkrete nationale Listen der repräsentativsten Dienste und nationale Vorgaben zur
  Aktualisierungsfrequenz von Vergleichswebsites (ErwG 23).
-/

namespace EuLawLean.Zahlungskonten

open EuLawLean

/-- Richtlinie 2014/92/EU (Zahlungskonten-Richtlinie / PAD) in der maßgeblichen deutschen
    Amtsblattfassung ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`). -/
def zahlungskontenRL : Rechtsakt where
  celex := "32014L0092"
  kurz := "Zahlungskonten-RL (PAD)"
  titel := "Richtlinie 2014/92/EU über die Vergleichbarkeit von Zahlungskontoentgelten, den Wechsel von Zahlungskonten und den Zugang zu Zahlungskonten mit grundlegenden Funktionen"
  fassung := "Amtsblatt ABl. L 257 vom 28. 8. 2014, S. 214 (32014L0092; einzige amtliche deutsche Fassung, keine Änderungsakte bis 2026)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des PAD-Pakets. -/
abbrev DatumZahl := Nat

/-- Geldbetrag in Euro-Cent. -/
abbrev Cent := Nat

/-- Dreiwertige Konjunktion (`Kleene-UND`) für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (`Kleene-ODER`) für alternative Tatbestandsmerkmale. -/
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

/-- Umwandlung eines eindeutigen Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Umwandlung eines optional geklärten Tatsachen- oder Wertungsmerkmals in `Ergebnis`
    (`none` → `.offen`). -/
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

theorem vonOption_eq_ja (o : Option Bool) :
    vonOption o = .ja ↔ o = some true := by
  cases o with
  | none => decide
  | some b => cases b <;> decide

/-! ## Wörtliche Zitate (`32014L0092`, ErwG 12–24 und Art. 1–8) -/

def erwg12_kontobegriff : Zitat := zitat "32014L0092" "ErwG 12"
  "Sämtliche Bestimmungen der vorliegenden Richtlinie sollten Zahlungskonten betreffen, die \
  Verbrauchern die Möglichkeit zur Durchführung folgender Zahlungsvorgänge eröffnen: Einzahlung von \
  Geldbeträgen, Abhebung von Bargeld sowie Ausführung und Empfang von Zahlungsvorgängen an Dritte \
  und von Dritten, einschließlich der Ausführung von Überweisungen. Folglich sollten Konten mit \
  eingeschränkteren Funktionen ausgenommen sein. So sollten beispielsweise Konten wie Sparkonten, \
  Kreditkartenkonten, auf die üblicherweise Geldbeträge ausschließlich zum Zweck der Tilgung von \
  Kreditkartenschulden eingezahlt werden, Hypotheken-Girokonten („current account mortgages“) oder \
  E-Geld-Konten grundsätzlich aus dem Anwendungsbereich dieser Richtlinie ausgenommen sein. Sollten \
  diese Konten jedoch auf täglicher Basis für Zahlungsvorgänge genutzt werden und sollten sie \
  sämtliche der vorstehend genannten Funktionen umfassen, so fallen sie in den Anwendungsbereich \
  dieser Richtlinie. Konten, deren Inhaber Unternehmen, einschließlich Klein- und \
  Kleinstunternehmen, sind, sollten nicht in den Anwendungsbereich dieser Richtlinie fallen, es sei \
  denn, es handelt sich um ad personam geführte Konten."

def erwg13_basiskonto_als_zahlungskonto : Zitat := zitat "32014L0092" "ErwG 13"
  "Da Zahlungskonten mit grundlegenden Funktionen als eine Art von Zahlungskonten im Sinne dieser \
  Richtlinie gelten, sollten die Bestimmungen über die Transparenz und den Kontowechsel auch für \
  diese Art von Konten gelten."

def erwg19_kostenindikator : Zitat := zitat "32014L0092" "ErwG 19"
  "Die Mitgliedstaaten sollten vorschreiben können, dass Schlüsselindikatoren wie etwa ein \
  umfassender Kostenindikator, in dem die dem Verbraucher für das Zahlungskonto entstehenden \
  jährlichen Gesamtkosten zusammengefasst sind, mit der Entgeltinformation bereitgestellt werden."

def erwg21_produktbezeichnungen : Zitat := zitat "32014L0092" "ErwG 21"
  "Entscheiden sie sich für die Verwendung firmeneigener Produktbezeichnungen in der \
  Entgeltinformation oder der Entgeltaufstellung, so sollten diese zusätzlich zu der \
  standardisierten Terminologie verwendet werden und eine untergeordnete Bezeichnung darstellen, \
  beispielsweise in Klammern gesetzt sein oder eine geringere Schriftgröße aufweisen."

def erwg24_paketkonten : Zitat := zitat "32014L0092" "ErwG 24"
  "Daher sollten die Mitgliedstaaten sicherstellen, dass die Verbraucher, wenn \
  Zahlungsdienstleister Zahlungskonten im Paket anbieten, Informationen darüber erhalten, ob das \
  Zahlungskonto separat erworben werden kann, und wenn ja, ihnen gesonderte Informationen über die \
  Kosten und Entgelte bereitgestellt werden, die für die jeweiligen anderen im Paket enthaltenen \
  Produkte oder Dienste, die separat erworben werden können, anfallen."

def art1_1_2 : Zitat := zitat "32014L0092" "Art. 1 Abs. 1–2"
  "(1) In dieser Richtlinie werden Vorschriften für die Transparenz und Vergleichbarkeit von \
  Entgelten, die Verbrauchern für ihre in der Union gehaltenen Zahlungskonten in Rechnung gestellt \
  werden, Vorschriften für einen Wechsel des Zahlungskontos innerhalb eines Mitgliedstaats und \
  Vorschriften für eine Erleichterung der grenzüberschreitenden Zahlungskontoeröffnung für \
  Verbraucher festgelegt. (2) Darüber hinaus wird mit dieser Richtlinie ein Rahmen für die \
  Vorschriften und Bedingungen vorgegeben, aufgrund deren die Mitgliedstaaten verpflichtet sind, \
  Verbrauchern das Recht auf Eröffnung und Nutzung von Zahlungskonten mit grundlegenden Funktionen \
  in der Union zu garantieren."

def art1_3_5 : Zitat := zitat "32014L0092" "Art. 1 Abs. 3–5"
  "(3) Die Kapitel II und III gelten für Zahlungsdienstleister. (4) Kapitel IV gilt für \
  Kreditinstitute. Die Mitgliedstaaten können beschließen, Kapitel IV auf Zahlungsdienstleister, \
  die keine Kreditinstitute sind, anzuwenden. (5) Die Mitgliedstaaten können beschließen, diese \
  Richtlinie nicht oder nur teilweise auf Unternehmen gemäß Artikel 2 Absatz 5 der Richtlinie \
  2013/36/EU des Europäischen Parlaments und des Rates (17) anzuwenden."

def art1_6 : Zitat := zitat "32014L0092" "Art. 1 Abs. 6"
  "(6) Diese Richtlinie gilt für Zahlungskonten, die dem Verbraucher mindestens Folgendes \
  ermöglichen: a) die Einzahlung eines Geldbetrags auf ein Zahlungskonto; b) die Bargeldabhebung \
  von einem Zahlungskonto; c) die Ausführung und den Empfang von Zahlungsvorgängen, einschließlich \
  Überweisungen, an Dritte und von Dritten. Die Mitgliedstaaten können beschließen, diese \
  Richtlinie auf Zahlungskonten, die nicht in Unterabsatz 1 genannt sind, ganz oder teilweise \
  anzuwenden."

def art1_7 : Zitat := zitat "32014L0092" "Art. 1 Abs. 7"
  "(7) Die Eröffnung und Nutzung eines Zahlungskontos mit grundlegenden Funktionen gemäß dieser \
  Richtlinie muss im Einklang mit der Richtlinie 2005/60/EG erfolgen."

def art2_1_3 : Zitat := zitat "32014L0092" "Art. 2 Nr. 1–3"
  "1. „Verbraucher“ jede natürliche Person, die zu Zwecken handelt, die nicht ihrer gewerblichen, \
  geschäftlichen, handwerklichen oder beruflichen Tätigkeit zugerechnet werden können; 2. „mit \
  rechtmäßigem Aufenthalt in der Union“ den Fall, dass eine natürliche Person aufgrund des \
  Unionsrechts oder aufgrund nationalen Rechts das Recht auf Aufenthalt in einem Mitgliedstaat hat, \
  einschließlich Verbraucher ohne festen Wohnsitz und Asylsuchende im Sinne des Genfer Abkommens \
  vom 28. Juli 1951 über die Rechtsstellung der Flüchtlinge, des dazugehörigen Protokolls vom \
  31. Januar 1967 und anderer einschlägiger völkerrechtlicher Verträge; 3. „Zahlungskonto“ ein auf \
  den Namen eines oder mehrerer Verbraucher lautendes Konto, das für die Ausführung von \
  Zahlungsvorgängen genutzt wird;"

def art2_4 : Zitat := zitat "32014L0092" "Art. 2 Nr. 4"
  "4. „Zahlungsdienst“ einen Zahlungsdienst im Sinne des Artikels 4 Nummer 3 der Richtlinie \
  2007/64/EG;"

def art2_7_zdl : Zitat := zitat "32014L0092" "Art. 2 Nr. 7"
  "7. „Zahlungsdienstleister“ einen Zahlungsdienstleister im Sinne des Artikels 4 Nummer 9 der \
  Richtlinie 2007/64/EG;"

def art2_8_kreditinstitut : Zitat := zitat "32014L0092" "Art. 2 Nr. 8"
  "8. „Kreditinstitut“ ein Kreditinstitut im Sinne des Artikels 4 Absatz 1 Nummer 1 der Verordnung \
  (EU) Nr. 575/2013 des Europäischen Parlaments und des Rates (18);"

def art2_15_entgelte : Zitat := zitat "32014L0092" "Art. 2 Nr. 15"
  "15. „Entgelte“ alle etwaigen Kosten und eventuelle Vertragsstrafen, die der Verbraucher für oder \
  in Bezug auf die Erbringung von mit einem Zahlungskonto verbundenen Diensten an den \
  Zahlungsdienstleister zu entrichten hat;"

def art2_17_datentraeger : Zitat := zitat "32014L0092" "Art. 2 Nr. 17"
  "17. „dauerhafter Datenträger“ jedes Medium, das es dem Verbraucher gestattet, an ihn persönlich \
  gerichtete Informationen derart zu speichern, dass er sie in der Folge für eine für die Zwecke \
  der Informationen angemessene Dauer einsehen kann, und das die unveränderte Wiedergabe der \
  gespeicherten Informationen ermöglicht;"

def art2_24_geschaeftstag : Zitat := zitat "32014L0092" "Art. 2 Nr. 24"
  "24. „Geschäftstag“ jeden Tag, an dem der jeweilige Zahlungsdienstleister den für die Ausführung \
  von Zahlungsvorgängen erforderlichen Geschäftsbetrieb unterhält;"

def art3_1 : Zitat := zitat "32014L0092" "Art. 3 Abs. 1"
  "(1) Die Mitgliedstaaten legen eine vorläufige Liste von mindestens zehn und höchstens zwanzig der \
  repräsentativsten mit einem Zahlungskonto verbundenen Dienste fest, die auf nationaler Ebene \
  bei mindestens einem Zahlungsdienstleister entgeltpflichtig angeboten werden. Die Liste enthält \
  Begriffe und Begriffsbestimmungen zu jedem der aufgeführten Dienste. In der Amtssprache eines \
  Mitgliedstaats ist für jeden dieser Dienste jeweils nur ein Begriff zu verwenden."

def art3_5_6 : Zitat := zitat "32014L0092" "Art. 3 Abs. 5–6"
  "(5) Die Mitgliedstaaten integrieren die nach Absatz 4 festgelegte standardisierte \
  Unionsterminologie in die nach Absatz 1 erstellte vorläufige Liste und veröffentlichen die daraus \
  resultierende endgültige Liste der repräsentativsten mit einem Zahlungskonto verbundenen Dienste \
  unverzüglich, spätestens aber innerhalb von drei Monaten nach Inkrafttreten des delegierten \
  Rechtsakts nach Absatz 4. (6) Alle vier Jahre nach der Veröffentlichung der in Absatz 5 genannten \
  endgültigen Liste bewerten die Mitgliedstaaten die gemäß den Absätzen 1 und 2 erstellte Liste der \
  repräsentativsten Dienste und aktualisieren sie gegebenenfalls."

def art4_1 : Zitat := zitat "32014L0092" "Art. 4 Abs. 1"
  "(1) Unbeschadet des Artikels 42 Absatz 3 der Richtlinie 2007/64/EG und des Kapitels II der \
  Richtlinie 2008/48/EG stellen die Mitgliedstaaten sicher, dass Zahlungsdienstleister einem \
  Verbraucher rechtzeitig, bevor sie mit ihm einen Vertrag über ein Zahlungskonto abschließen, eine \
  Entgeltinformation in Papierform oder auf einem anderen dauerhaften Datenträger aushändigen, die \
  die standardisierten Begriffe in der endgültigen Liste der repräsentativsten mit einem \
  Zahlungskonto verbundenen Dienste gemäß Artikel 3 Absatz 5 dieser Richtlinie und — sofern diese \
  Dienste von dem Zahlungsdienstleister angeboten werden — Angaben zu den für die einzelnen Dienste \
  verlangten Entgelten enthält."

def art4_2_a_g : Zitat := zitat "32014L0092" "Art. 4 Abs. 2"
  "(2) Die Entgeltinformation muss a) ein kurz gehaltenes eigenständiges Dokument sein; b) auf eine \
  Art und Weise präsentiert und aufgemacht sein, die klar und leicht verständlich ist, wobei \
  Buchstaben in gut leserlicher Größe zu verwenden sind; c) auch als Schwarz-Weiß-Ausdruck oder \
  -Fotokopie nicht weniger gut lesbar sein, wenn sie ursprünglich farbig gestaltet war; d) in der \
  Amtssprache des Mitgliedstaats abgefasst sein, in dem das Zahlungskonto angeboten wird, oder in \
  einer anderen Sprache, auf die sich Verbraucher und Zahlungsdienstleister geeinigt haben; e) \
  sachlich richtig und nicht irreführend sein und auf die Währung des Zahlungskontos oder auf eine \
  andere Unionswährung, auf die sich Verbraucher und Zahlungsdienstleister geeinigt haben, \
  abgestellt sein; f) die Überschrift „Entgeltinformation“ am oberen Ende der ersten Seite neben \
  einem gemeinsamen Symbol enthalten, sodass das Dokument von anderen Unterlagen zu unterscheiden \
  ist; und g) eine Erläuterung enthalten, dass darin die Entgelte für die repräsentativsten mit \
  einem Zahlungskonto verbundenen Dienste aufgeführt sind und dass die vollständigen \
  vorvertraglichen Informationen und Vertragsinformationen zu sämtlichen Diensten anderen \
  Dokumenten zu entnehmen sind."

def art4_3_5 : Zitat := zitat "32014L0092" "Art. 4 Abs. 3–5"
  "(3) Werden einer oder mehrere der Dienste als Teil eines Dienstleistungspakets für ein \
  Zahlungskonto angeboten, so muss die Entgeltinformation offenlegen, welche Entgelte für das \
  Gesamtpaket zu zahlen sind, welche Dienste und in welchem Umfang in dem Paket enthalten sind und \
  welche zusätzlichen Entgelte für etwaige Dienste, die über den von den Entgelten für das \
  Gesamtpaket erfassten Umfang hinausgehen, anfallen. (4) Die Mitgliedstaaten verpflichten die \
  Zahlungsdienstleister, den Verbrauchern ein Glossar zur Verfügung zu stellen, das zumindest die \
  standardisierten Begriffe, die in der endgültigen Liste gemäß Artikel 3 Absatz 5 festgelegt sind, \
  und die entsprechenden Begriffsbestimmungen enthält. Die Mitgliedstaaten tragen dafür Sorge, dass \
  das gemäß Unterabsatz 1 bereitgestellte Glossar einschließlich etwaiger weiterer \
  Begriffsbestimmungen in klarer, eindeutiger und allgemein verständlicher Sprache abgefasst und \
  nicht irreführend ist. (5) Die Entgeltinformation und das Glossar werden den Verbrauchern von den \
  Zahlungsdienstleistern jederzeit zur Verfügung gestellt. Beide Dokumente werden, einschließlich \
  auch für Nichtkunden, in leicht zugänglicher Weise in elektronischer Form auf der Website des \
  Zahlungsdienstleisters, sofern verfügbar, und in den Verbrauchern zugänglichen Geschäftsräumen \
  des Zahlungsdienstleisters zugänglich gemacht. Sie sind dem Verbraucher außerdem auf Anfrage \
  unentgeltlich in Papierform oder auf einem anderen dauerhaften Datenträger auszuhändigen."

def art5_1 : Zitat := zitat "32014L0092" "Art. 5 Abs. 1"
  "(1) Unbeschadet der Artikel 47 und 48 der Richtlinie 2007/64/EG und des Artikels 12 der \
  Richtlinie 2008/48/EG stellen die Mitgliedstaaten sicher, dass Zahlungsdienstleister den \
  Verbrauchern mindestens einmal jährlich unentgeltlich eine Aufstellung sämtlicher Entgelte, die \
  für die mit einem Zahlungskonto verbundenen Dienste angefallen sind, sowie gegebenenfalls \
  Informationen hinsichtlich der in Absatz 2 Buchstaben c und d dieses Artikels genannten Zinsen \
  zur Verfügung stellen. Gegebenenfalls verwenden die Zahlungsdienstleister die in der endgültigen \
  Liste enthaltenen standardisierten Begriffe gemäß Artikel 3 Absatz 5 dieser Richtlinie. Es wird \
  mit dem Verbraucher vereinbart, über welchen Kommunikationskanal die Entgeltaufstellung zur \
  Verfügung gestellt wird. Die Entgeltaufstellung wird zumindest auf Verlangen des Verbrauchers auf \
  Papier zur Verfügung gestellt."

def art5_2 : Zitat := zitat "32014L0092" "Art. 5 Abs. 2"
  "(2) Die Entgeltaufstellung muss mindestens folgende Angaben enthalten: a) das in Rechnung \
  gestellte Einzelentgelt je Dienst und die Anzahl der Inanspruchnahmen der betreffenden Dienste \
  während des Bezugszeitraums sowie für den Fall, dass die Dienste in einem Paket zusammengefasst \
  sind, das für das Gesamtpaket in Rechnung gestellte Entgelt, die Angabe, wie oft das Entgelt für \
  das Gesamtpaket im Bezugszeitraum in Rechnung gestellt wurde, und das für jeden Dienst, der über \
  den im Entgelt für das Paket enthaltenen Umfang hinausgeht, in Rechnung gestellte zusätzliche \
  Entgelt; b) den Gesamtbetrag der im Bezugszeitraum angefallenen Entgelte für jeden Dienst, jedes \
  Dienstpaket und für Dienste, die über den im Entgelt für das Paket erfassten Umfang hinausgehen; \
  c) gegebenenfalls den Überziehungszinssatz für das Zahlungskonto und den Gesamtbetrag der wegen \
  des Überziehungskredits im Bezugszeitraum in Rechnung gestellten Zinsen; d) gegebenenfalls den \
  Habenzinssatz für das Zahlungskonto und den Gesamtbetrag der im Bezugszeitraum aufgelaufenen \
  Zinsen; e) den in Rechnung gestellten Gesamtbetrag der Entgelte für sämtliche der im \
  Bezugszeitraum geleisteten Dienste."

def art6_1_2 : Zitat := zitat "32014L0092" "Art. 6 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass Zahlungsdienstleister in ihren Vertrags-, Geschäfts- \
  und Marketinginformationen für Verbraucher gegebenenfalls die in der endgültigen Liste gemäß \
  Artikel 3 Absatz 5 enthaltenen standardisierten Begriffe verwenden. Zahlungsdienstleister können \
  in der Entgeltinformation und in der Entgeltaufstellung firmeneigene Produktbezeichnungen unter \
  der Voraussetzung verwenden, dass diese firmeneigenen Produktbezeichnungen zusätzlich zu den in \
  der Liste gemäß Artikel 3 Absatz 5 enthaltenen standardisierten Begriffen verwendet werden und \
  eine untergeordnete Bezeichnung für diese Dienste darstellen. (2) Zahlungsdienstleister können \
  in ihren Vertrags-, Geschäfts- und Marketinginformationen für Verbraucher firmeneigene \
  Bezeichnungen für ihre Dienste unter der Voraussetzung verwenden, dass sie gegebenenfalls die in \
  der Liste gemäß Artikel 3 Absatz 5 festgelegten entsprechenden standardisierten Begriffe jenen \
  eindeutig zuordnen."

def art7_1 : Zitat := zitat "32014L0092" "Art. 7 Abs. 1"
  "(1) Die Mitgliedstaaten stellen sicher, dass die Verbraucher entgeltfreien Zugang zu mindestens \
  einer Website haben, die einen Vergleich der Entgelte ermöglicht, die von Zahlungsdienstleistern \
  auf nationaler Ebene für zumindest die in der endgültigen Liste gemäß Artikel 3 Absatz 5 \
  aufgeführten Dienste berechnet werden. Vergleichswebsites können sowohl von privaten Anbietern \
  als auch von staatlichen Stellen betrieben werden."

def art7_3_a_g : Zitat := zitat "32014L0092" "Art. 7 Abs. 3"
  "(3) Gemäß Absatz 1 eingerichtete Vergleichswebsites müssen a) unabhängig betrieben werden, wobei \
  sicherzustellen ist, dass Zahlungsdienstleister bei den Suchergebnissen gleich behandelt werden; \
  b) ihre Inhaber eindeutig offenlegen; c) klare, objektive Kriterien enthalten, auf die sich der \
  Vergleich stützt; d) eine leicht verständliche und eindeutige Sprache und gegebenenfalls die in \
  der Liste gemäß Artikel 3 Absatz 5 enthaltenen standardisierten Begriffe verwenden; e) korrekte \
  und aktualisierte Informationen bereitstellen und den Zeitpunkt der letzten Aktualisierung \
  angeben; f) eine breite Palette an Zahlungskontoangeboten, die einen wesentlichen Teil des \
  Marktes abdeckt, enthalten und, falls die gebotene Information keine vollständige Marktübersicht \
  darstellt, eine eindeutige diesbezügliche Erklärung geben, bevor sie Ergebnisse anzeigen; und g) \
  ein wirksames Verfahren für die Meldung unrichtiger Informationen über veröffentlichte Entgelte \
  vorsehen."

def art8_paketkonten : Zitat := zitat "32014L0092" "Art. 8"
  "Die Mitgliedstaaten stellen sicher, dass ein Zahlungsdienstleister, der ein Zahlungskonto als \
  Teil eines Pakets in Kombination mit einem anderen Produkt oder einem anderen Dienst, das bzw. \
  der nicht Bestandteil der eigentlichen Zahlungskontodienstleistung ist, anbietet, den Verbraucher \
  darüber aufklärt, ob es auch möglich ist, das Zahlungskonto separat zu erwerben, und, falls ja, \
  gesondert Auskunft über die Kosten und Entgelte erteilt, die jeweils für die übrigen im Paket \
  enthaltenen Produkte und Dienste anfallen, die separat erworben werden können."

/-! ## Anwendungsbereich, Anbieterkategorien, Verbraucher- und Kontobegriff (Art. 1–2) -/

/-- Regelungskapitel der PAD (entscheidend für die Spaltung zwischen ZDL und Kreditinstituten in
    Art. 1 Abs. 3 und Abs. 4). -/
inductive PadKapitel where
  /-- Kapitel II (Art. 3–8): Vergleichbarkeit von Zahlungskontoentgelten — gilt für alle ZDL. -/
  | kapitelIIEntgelttransparenz
  /-- Kapitel III (Art. 9–14): Kontowechsel und grenzüberschreitende Kontoeröffnung — alle ZDL. -/
  | kapitelIIIKontowechsel
  /-- Kapitel IV (Art. 15–20): Nichtdiskriminierung und Basiskonto — zwingend nur Kreditinstitute,
      optional national auch sonstige ZDL (Art. 1 Abs. 4 UAbs. 2). -/
  | kapitelIVBasiskonto
deriving DecidableEq, Repr

/-- Kategorie des Anbieters nach Art. 1 Abs. 3–5 und Art. 2 Nr. 7–8. -/
inductive AnbieterKategorieArt1 where
  /-- Kreditinstitut i. S. d. Art. 4 Abs. 1 Nr. 1 VO (EU) Nr. 575/2013 (Art. 2 Nr. 8). -/
  | kreditinstitut
  /-- Sonstiger Zahlungsdienstleister (z. B. Zahlungsinstitut, E-Geld-Institut — Art. 2 Nr. 7). -/
  | sonstigerZahlungsdienstleister
  /-- Unternehmen gemäß Art. 2 Abs. 5 RL 2013/36/EU (insb. Zentralbanken, Postscheckämter,
      ausdrücklich benannte nationale Förder- oder Sonderkreditinstitute — Art. 1 Abs. 5). -/
  | crdArt2Abs5Unternehmen
  /-- Kein Zahlungsdienstleister im Sinne der Richtlinie (z. B. allgemeiner Händler). -/
  | keinZdl
deriving DecidableEq, Repr

/-- Art. 1 Abs. 3–5: Unterfällt der Anbieter dem jeweiligen PAD-Kapitel?
    * `nationaleAusnahmeCrdArt2Abs5`: Hat der Mitgliedstaat gemäß Art. 1 Abs. 5 beschlossen, die
      Richtlinie (insoweit) nicht auf dieses Art.-2-Abs.-5-CRD-Unternehmen anzuwenden?
      `some true` → ausgenommen (`.nein`), `some false` → erfasst (`.ja`), `none` → `.offen`.
    * `nationaleAusweitungKapIVAufNichtBanken`: Hat der Mitgliedstaat gemäß Art. 1 Abs. 4 UAbs. 2
      beschlossen, Kapitel IV auch auf ZDL anzuwenden, die keine Kreditinstitute sind?
      `some true` → `.ja`, `some false` → `.nein`, `none` → `.offen`. -/
def anbieterErfasstArt1 (kat : AnbieterKategorieArt1) (kap : PadKapitel)
    (nationaleAusnahmeCrdArt2Abs5 : Option Bool := none)
    (nationaleAusweitungKapIVAufNichtBanken : Option Bool := none) : Ergebnis :=
  match kat with
  | .keinZdl => .nein
  | .kreditinstitut => .ja
  | .sonstigerZahlungsdienstleister =>
    match kap with
    | .kapitelIIEntgelttransparenz | .kapitelIIIKontowechsel => .ja
    | .kapitelIVBasiskonto => vonOption nationaleAusweitungKapIVAufNichtBanken
  | .crdArt2Abs5Unternehmen =>
    ergebnisNicht (vonOption nationaleAusnahmeCrdArt2Abs5)

/-- Sachverhalt zur Prüfung der Verbrauchereigenschaft nach Art. 2 Nr. 1 i. V. m. ErwG 12. -/
structure VerbraucherAnfrageArt2Nr1 where
  /-- Handelt es sich um eine natürliche Person? (Juristische Personen und Unternehmen fallen nach
      ErwG 12 nicht darunter, es sei denn, es handelt sich um ein ad personam geführtes Konto einer
      natürlichen Person außerhalb gewerblicher/beruflicher Zwecke.) -/
  natuerlichePerson : Bool
  /-- Handelt die Person zu Zwecken, die nicht ihrer gewerblichen, geschäftlichen, handwerklichen
      oder beruflichen Tätigkeit zugerechnet werden können? `none` → `.offen` (z. B. ungeklärter
      Dual-Purpose-Fall). -/
  ausserhalbGewerblichBeruflich : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 1: Handelt es sich um einen Verbraucher im Sinne der Zahlungskonten-Richtlinie? -/
def istVerbraucherArt2Nr1 (v : VerbraucherAnfrageArt2Nr1) : Ergebnis :=
  if !v.natuerlichePerson then .nein
  else vonOption v.ausserhalbGewerblichBeruflich

/-- Explizite Lesarten zum Verhältnis zwischen dem rein funktionalen Zahlungskontobegriff des
    verfügenden Teils (**Art. 1 Abs. 6 UAbs. 1**) und dem zusätzlichen Nutzungskriterium in
    **ErwG 12** (DE „auf täglicher Basis“ vs. EN „day-to-day payment transactions“ / FR
    „opérations de paiement quotidiennes“).
    Nach ständiger EuGH-Rechtsprechung entfalten Erwägungsgründe keine verbindliche Rechtswirkung
    und können keine Abweichung vom verfügenden Teil begründen (C-162/97 *Nilsson*, Rn. 54;
    C-136/04 *Deutsches Milch-Kontor*, Rn. 32). Auch **EuGH, Urt. v. 4. 10. 2018, C-191/17,
    *ING-DiBa*** (ECLI:EU:C:2018:809) stellt für den Zahlungskontobegriff funktional auf die
    unmittelbare Möglichkeit von Zahlungsvorgängen an und von Dritten ab. -/
inductive LesartArt1Abs6Erwg12 where
  /-- **Funktionale Lesart (Art. 1 Abs. 6 UAbs. 1):** Jedes Verbraucherkonto mit sämtlichen drei
      Kernfunktionen ist unabhängig von Kontobezeichnung und täglicher Nutzung erfasst (`.ja`). -/
  | funktionalArt1Abs6
  /-- **ErwG-12-Lesart (Alltagsnutzung / tägliche Nutzung):** Verlangt bei Sonderkonten (Spar-,
      Kreditkarten-, Hypotheken-Giro- oder E-Geld-Konten) kumulativ zu den drei Kernfunktionen die
      Nutzung für alltägliche / tägliche Zahlungsvorgänge (`vonOption`). -/
  | erwg12Alltagsnutzung
deriving DecidableEq, Repr

/-- Funktionale Merkmale eines Zahlungskontos nach Art. 1 Abs. 6 und ErwG 12.
    Der Kontotyp (z. B. Spar-, Kreditkarten- oder E-Geld-Konto) wird bewusst **nicht** als
    automatischer Ausschlusstatbestand geführt; maßgeblich sind die drei Kernfunktionen des
    Art. 1 Abs. 6 sowie — allein unter `LesartArt1Abs6Erwg12.erwg12Alltagsnutzung` — das
    Nutzungskriterium aus ErwG 12. -/
structure KontoFunktionenArt1Abs6 where
  /-- Art. 2 Nr. 3: Lautet das Konto auf den Namen eines oder mehrerer Verbraucher und wird es in
      der Union geführt (Art. 1 Abs. 1)? -/
  verbraucherKontoInUnion : Bool
  /-- Art. 1 Abs. 6 Buchst. a: Ermöglicht das Konto die Einzahlung eines Geldbetrags? -/
  einzahlungGeldbetrag : Bool
  /-- Art. 1 Abs. 6 Buchst. b: Ermöglicht das Konto die Bargeldabhebung? -/
  bargeldabhebung : Bool
  /-- Art. 1 Abs. 6 Buchst. c: Ermöglicht das Konto Ausführung und Empfang von Zahlungsvorgängen,
      einschließlich Überweisungen, an Dritte und von Dritten? -/
  zahlungsvorgaengeAnUndVonDritteInklUeberweisungen : Bool
  /-- ErwG 12 (nur unter `LesartArt1Abs6Erwg12.erwg12Alltagsnutzung` entscheidend): Wird das Konto
      für alltägliche bzw. tägliche Zahlungsvorgänge genutzt? Standardmäßig `none` → `.offen`
      (kein versteckter Default!). -/
  taeglicheNutzungFuerZahlungsvorgaenge : Option Bool := none
  /-- Art. 1 Abs. 6 UAbs. 2: Hat der Mitgliedstaat beschlossen, die Richtlinie auf Zahlungskonten
      (Verbraucherkonten i. S. d. Art. 2 Nr. 3) außerhalb des Unterabsatzes 1 ganz oder teilweise
      auszuweiten? Standardmäßig `none` → `.offen` (kein versteckter Default!). -/
  nationaleAusweitungArt1Abs6Uabs2 : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 1 Abs. 6 UAbs. 1 Buchst. a–c: Erfüllt das Konto alle drei unionsweiten
    Mindestfunktionen des funktionalen Zahlungskontobegriffs? -/
def erfuelltDreiKernfunktionenArt1Abs6 (k : KontoFunktionenArt1Abs6) : Bool :=
  k.einzahlungGeldbetrag &&
  k.bargeldabhebung &&
  k.zahlungsvorgaengeAnUndVonDritteInklUeberweisungen

/-- Art. 1 Abs. 6 i. V. m. Art. 2 Nr. 3 und ErwG 12: Fällt das Konto in den sachlichen
    Anwendungsbereich der Zahlungskonten-Richtlinie?
    * Fehlt die Eigenschaft als Verbraucherkonto in der Union → `.nein`.
    * Sind alle drei Kernfunktionen erfüllt:
      - unter `LesartArt1Abs6Erwg12.funktionalArt1Abs6` → zwingend `.ja` (verfügender Teil des
        Art. 1 Abs. 6 UAbs. 1; *Nilsson*, *Deutsches Milch-Kontor*, *ING-DiBa*),
      - unter `LesartArt1Abs6Erwg12.erwg12Alltagsnutzung` → `vonOption
        k.taeglicheNutzungFuerZahlungsvorgaenge` (`.ja` bei festgestellter Alltagsnutzung, `.offen`
        bei `none`, `.nein` bei verneinter Nutzung vorbehaltlich nationaler Ausweitung nach
        Art. 1 Abs. 6 UAbs. 2).
    * Fehlt mindestens eine der drei Kernfunktionen → unionsrechtlich nicht pflichterfasst;
      Erfassung nur bei mitgliedstaatlicher Ausweitung nach Art. 1 Abs. 6 UAbs. 2. -/
def zahlungskontoErfasstArt1Abs6 (l : LesartArt1Abs6Erwg12)
    (k : KontoFunktionenArt1Abs6) : Ergebnis :=
  if !k.verbraucherKontoInUnion then
    .nein
  else if erfuelltDreiKernfunktionenArt1Abs6 k then
    match l with
    | .funktionalArt1Abs6 => .ja
    | .erwg12Alltagsnutzung =>
      ergebnisOder (vonOption k.taeglicheNutzungFuerZahlungsvorgaenge)
        (vonOption k.nationaleAusweitungArt1Abs6Uabs2)
  else
    vonOption k.nationaleAusweitungArt1Abs6Uabs2

/-! ## Vergleichbarkeit von Entgelten (Art. 3–8) -/

/-- Mindestzahl der Dienste in der vorläufigen nationalen Liste nach Art. 3 Abs. 1: **10**. -/
def minDiensteVorlaeufigeListeArt3 : Nat := 10

/-- Höchstzahl der Dienste in der vorläufigen nationalen Liste nach Art. 3 Abs. 1: **20**. -/
def maxDiensteVorlaeufigeListeArt3 : Nat := 20

/-- Höchstfrist für die Veröffentlichung der endgültigen nationalen Liste nach Inkrafttreten des
    delegierten RTS (Art. 3 Abs. 5): **3 Monate**. -/
def maxVeroeffentlichungMonateArt3Abs5 : Nat := 3

/-- Überprüfungs- und Aktualisierungszyklus der Liste der repräsentativsten Dienste nach
    Art. 3 Abs. 6: **alle 4 Jahre**. -/
def bewertungsZyklusJahreArt3Abs6 : Nat := 4

/-- Maximales Intervall zwischen zwei Entgeltaufstellungen nach Art. 5 Abs. 1 („mindestens einmal
    jährlich“): **12 Monate**. -/
def maxIntervallEntgeltaufstellungMonateArt5 : Nat := 12

/-- Art. 3 Abs. 1: Genügt eine vorläufige nationale Liste der repräsentativsten Dienste den
    unionsrechtlichen Vorgaben (`10 ≤ anzahlDienste ≤ 20`, entgeltpflichtig bei mind. 1 ZDL,
    Begriffe + Begriffsbestimmungen, jeweils genau ein Begriff pro Amtssprache)? -/
def vorlaeufigeListeKonformArt3Abs1 (anzahlDienste : Nat)
    (alleBeiMindEinemZdlEntgeltpflichtig : Bool)
    (enthaeltBegriffeUndDefinitionen : Bool)
    (einBegriffProDienstInAmtssprache : Bool) : Bool :=
  minDiensteVorlaeufigeListeArt3 ≤ anzahlDienste &&
  anzahlDienste ≤ maxDiensteVorlaeufigeListeArt3 &&
  alleBeiMindEinemZdlEntgeltpflichtig &&
  enthaeltBegriffeUndDefinitionen &&
  einBegriffProDienstInAmtssprache

/-- Art. 3 Abs. 5: Wurde die endgültige Liste innerhalb der 3-Monats-Frist veröffentlicht? -/
def veroeffentlichungFristgerechtArt3Abs5 (monateNachRtsInkrafttreten : Nat) : Bool :=
  monateNachRtsInkrafttreten ≤ maxVeroeffentlichungMonateArt3Abs5

/-- Art. 3 Abs. 6: Ist der 4-Jahres-Bewertungszyklus der Diensteliste eingehalten? -/
def bewertungsZyklusEingehaltenArt3Abs6 (jahreSeitLetzterVeroeffentlichung : Nat) : Bool :=
  jahreSeitLetzterVeroeffentlichung ≤ bewertungsZyklusJahreArt3Abs6

/-- Sachverhalt zur Prüfung der vorvertraglichen Entgeltinformation (FID) nach Art. 4 Abs. 1–3, 5
    einschließlich der fakultativen nationalen Gesamtkostenindikator-Vorgabe aus ErwG 19. -/
structure EntgeltinformationAnfrageArt4 where
  /-- Art. 4 Abs. 1: Wurde die Entgeltinformation rechtzeitig *vor* Vertragsschluss ausgehändigt?
      (`none` → `.offen`, da „rechtzeitig“ ein unbestimmter Rechtsbegriff ist.) -/
  rechtzeitigVorVertragsschluss : Option Bool
  /-- Art. 4 Abs. 1: Aushändigung in Papierform oder auf einem anderen dauerhaften Datenträger
      (Art. 2 Nr. 17)? -/
  papierOderDauerhafterDatentraeger : Bool
  /-- Art. 4 Abs. 1: Verwendet die standardisierten Begriffe aus der endgültigen Liste (Art. 3
      Abs. 5) und gibt die Entgelte für die angebotenen Dienste an? -/
  standardisierteBegriffeUndEntgelte : Bool
  /-- Art. 4 Abs. 2 Buchst. a–g (formale Kriterien): kurz gehaltenes eigenständiges Dokument,
      Schwarz-Weiß-Lesbarkeit, zulässige Sprache/Währung, Überschrift „Entgeltinformation“ mit
      gemeinsamem Symbol am oberen Ende der ersten Seite, Verweis auf vollständige Dokumente. -/
  formaleKriterienArt4Abs2Erfuellt : Bool
  /-- Art. 4 Abs. 2 Buchst. b und e (wertungsabhängig): klar, leicht verständlich, sachlich
      richtig und nicht irreführend? `none` → `.offen`. -/
  klarVerstaendlichUndNichtIrrefuehrend : Option Bool
  /-- Art. 4 Abs. 3: Werden Dienste als Teil eines Dienstleistungspakets für das Zahlungskonto
      angeboten? -/
  istDienstleistungspaket : Bool
  /-- Art. 4 Abs. 3 (nur bei Paket relevant): Legt die Entgeltinformation Gesamtentgelt,
      enthaltene Dienste samt Umfang sowie Zusatzentgelte oberhalb des Paketumfangs offen? -/
  paketAngabenVollstaendig : Bool
  /-- Art. 4 Abs. 5: Jederzeit auf Website (sofern verfügbar) und in Geschäftsräumen auch für
      Nichtkunden leicht zugänglich sowie auf Anfrage unentgeltlich ausgehändigt? -/
  jederzeitUndUnentgeltlichZugaenglich : Bool
  /-- ErwG 19 (fakultative nationale Regelung — nicht im operativen Art. 4 vorgeschrieben!):
      Schreibt der Mitgliedstaat einen umfassenden jährlichen Gesamtkostenindikator vor? -/
  msSchreibtGesamtkostenindikatorVorErwg19 : Bool
  /-- Ist ein solcher Gesamtkostenindikator mit der Entgeltinformation bereitgestellt? -/
  gesamtkostenindikatorBereitgestellt : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1–3, 5 i. V. m. ErwG 19: Genügt die Entgeltinformation sämtlichen Anforderungen?
    Hinweis: Ohne nationale Vorgabe (`msSchreibtGesamtkostenindikatorVorErwg19 = false`) ist ein
    Gesamtkostenindikator nach dem operativen Text des Art. 4 unionsrechtlich nicht zwingend. -/
def entgeltinformationKonformArt4 (a : EntgeltinformationAnfrageArt4) : Ergebnis :=
  let formalOk :=
    a.papierOderDauerhafterDatentraeger &&
    a.standardisierteBegriffeUndEntgelte &&
    a.formaleKriterienArt4Abs2Erfuellt &&
    (!a.istDienstleistungspaket || a.paketAngabenVollstaendig) &&
    a.jederzeitUndUnentgeltlichZugaenglich &&
    (!a.msSchreibtGesamtkostenindikatorVorErwg19 || a.gesamtkostenindikatorBereitgestellt)
  if !formalOk then
    .nein
  else
    ergebnisUnd (vonOption a.rechtzeitigVorVertragsschluss)
      (vonOption a.klarVerstaendlichUndNichtIrrefuehrend)

/-- Art. 4 Abs. 4–5: Genügt das Glossar den Anforderungen (mindestens alle Begriffe und
    Definitionen der endgültigen Liste, jederzeit auch für Nichtkunden und unentgeltlich auf
    Anfrage zugänglich, klare/eindeutige/allgemein verständliche und nicht irreführende Sprache)? -/
def glossarKonformArt4Abs4 (enthaeltAlleStandardBegriffeUndDefinitionen : Bool)
    (jederzeitUndUnentgeltlichZugaenglich : Bool)
    (klarEindeutigNichtIrrefuehrend : Option Bool) : Ergebnis :=
  if !enthaeltAlleStandardBegriffeUndDefinitionen || !jederzeitUndUnentgeltlichZugaenglich then
    .nein
  else
    vonOption klarEindeutigNichtIrrefuehrend

/-- Sachverhalt zur Prüfung der regelmäßigen Entgeltaufstellung (SoF) nach Art. 5 Abs. 1–3. -/
structure EntgeltaufstellungAnfrageArt5 where
  /-- Art. 5 Abs. 1: Erfolgt die Bereitstellung unentgeltlich? -/
  unentgeltlich : Bool
  /-- Art. 5 Abs. 1: Abstand seit der letzten Entgeltaufstellung in Monaten („mindestens einmal
      jährlich“ → `≤ 12`). -/
  intervallMonate : Nat
  /-- Art. 5 Abs. 1 UAbs. 2: Über vereinbarten Kommunikationskanal und auf Verlangen des
      Verbrauchers zumindest auf Papier bereitgestellt? -/
  vereinbarterKanalUndPapierAufVerlangen : Bool
  /-- Art. 5 Abs. 1 Satz 2 und Abs. 2 Buchst. a–e: Standardisierte Begriffe, Einzelentgelte &
      Häufigkeit, Paketangaben, ggf. Überziehungs- und Habenzinssätze samt Gesamtzinsen sowie
      Gesamtbetrag aller Entgelte enthalten? -/
  pflichtangabenAbs2Vollstaendig : Bool
  /-- Art. 5 Abs. 3 Buchst. a–d (formal): Überschrift „Entgeltaufstellung“ neben gemeinsamem
      Symbol, zulässige Sprache und Währung. -/
  formaleKriterienAbs3Erfuellt : Bool
  /-- Art. 5 Abs. 3 Buchst. a–b (wertungsabhängig): klar, leicht lesbar, sachlich richtig und
      nicht irreführend? `none` → `.offen`. -/
  klarLesbarNichtIrrefuehrend : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1–3: Genügt die Entgeltaufstellung den gesetzlichen Vorgaben? -/
def entgeltaufstellungKonformArt5 (a : EntgeltaufstellungAnfrageArt5) : Ergebnis :=
  if !a.unentgeltlich ||
     a.intervallMonate > maxIntervallEntgeltaufstellungMonateArt5 ||
     !a.vereinbarterKanalUndPapierAufVerlangen ||
     !a.pflichtangabenAbs2Vollstaendig ||
     !a.formaleKriterienAbs3Erfuellt then
    .nein
  else
    vonOption a.klarLesbarNichtIrrefuehrend

/-- Kommunikationskontext für firmeneigene Produktbezeichnungen nach Art. 6 Abs. 1–2. -/
inductive KommunikationsDokumentArt6 where
  /-- Entgeltinformation (Art. 4) oder Entgeltaufstellung (Art. 5): strengere Vorgabe des
      Art. 6 Abs. 1 Satz 2 (nur zusätzlich UND untergeordnete Bezeichnung, z. B. in Klammern). -/
  | entgeltinformationOderAufstellung
  /-- Sonstige Vertrags-, Geschäfts- oder Marketinginformationen für Verbraucher (Art. 6 Abs. 2):
      eindeutige Zuordnung zum standardisierten Begriff genügt. -/
  | sonstigesVertragsGeschaeftsOderMarketingDokument
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–2: Ist die Verwendung einer firmeneigenen Produktbezeichnung zulässig? -/
def produktbezeichnungZulaessigArt6 (dok : KommunikationsDokumentArt6)
    (standardisierterBegriffEindeutigZugeordnet : Bool)
    (zusaetzlichUndUntergeordnet : Bool) : Bool :=
  match dok with
  | .entgeltinformationOderAufstellung =>
    standardisierterBegriffEindeutigZugeordnet && zusaetzlichUndUntergeordnet
  | .sonstigesVertragsGeschaeftsOderMarketingDokument =>
    standardisierterBegriffEindeutigZugeordnet

/-- Sachverhalt zur Prüfung einer nationalen Vergleichswebsite nach Art. 7 Abs. 1–4. -/
structure VergleichswebsiteAnfrageArt7 where
  /-- Art. 7 Abs. 1: Entgeltfreier Zugang für Verbraucher und Vergleich mindestens aller Dienste
      der endgültigen nationalen Liste nach Art. 3 Abs. 5? -/
  entgeltfreierZugangUndEndgueltigeListe : Bool
  /-- Art. 7 Abs. 3 Buchst. a: Unabhängig von ZDL betrieben und Gleichbehandlung der ZDL bei den
      Suchergebnissen? `none` → `.offen`. -/
  unabhaengigUndGleichbehandlung : Option Bool
  /-- Art. 7 Abs. 3 Buchst. b: Eindeutige Offenlegung der Inhaber? -/
  inhaberOffengelegt : Bool
  /-- Art. 7 Abs. 3 Buchst. c: Klare, objektive Vergleichskriterien? `none` → `.offen`. -/
  klareObjektiveKriterien : Option Bool
  /-- Art. 7 Abs. 3 Buchst. d: Leicht verständliche, eindeutige Sprache und standardisierte
      Begriffe der Liste nach Art. 3 Abs. 5? -/
  verstaendlicheSpracheUndStandardBegriffe : Bool
  /-- Art. 7 Abs. 3 Buchst. e: Korrekte, aktualisierte Informationen und Angabe des Zeitpunkts
      der letzten Aktualisierung? -/
  korrektAktuellMitZeitpunkt : Bool
  /-- Art. 7 Abs. 3 Buchst. f: Deckt das Angebot einen „wesentlichen Teil des Marktes“ ab?
      (Unbestimmter Rechtsbegriff, von MS nach ErwG 23 zu konkretisieren → `Option Bool`.) -/
  wesentlicherTeilDesMarktesAbgedeckt : Option Bool
  /-- Art. 7 Abs. 3 Buchst. f: Stellt die Website eine vollständige Marktübersicht dar? -/
  vollstaendigeMarktuebersicht : Bool
  /-- Art. 7 Abs. 3 Buchst. f (nur bei unvollständiger Marktübersicht relevant): Eindeutige
      Erklärung vor Anzeige der Ergebnisse, dass keine vollständige Marktübersicht vorliegt? -/
  erklaerungBeiUnvollstaendigerUebersichtVorErgebnissen : Bool
  /-- Art. 7 Abs. 3 Buchst. g: Wirksames Verfahren für die Meldung unrichtiger Informationen über
      veröffentlichte Entgelte? `none` → `.offen`. -/
  wirksamesMeldeverfahren : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1 und Abs. 3 Buchst. a–g: Erfüllt die Vergleichswebsite alle Qualitätskriterien? -/
def vergleichswebsiteKonformArt7 (w : VergleichswebsiteAnfrageArt7) : Ergebnis :=
  let formalOk :=
    w.entgeltfreierZugangUndEndgueltigeListe &&
    w.inhaberOffengelegt &&
    w.verstaendlicheSpracheUndStandardBegriffe &&
    w.korrektAktuellMitZeitpunkt &&
    (w.vollstaendigeMarktuebersicht || w.erklaerungBeiUnvollstaendigerUebersichtVorErgebnissen)
  if !formalOk then
    .nein
  else
    ergebnisUnd (vonOption w.unabhaengigUndGleichbehandlung)
      (ergebnisUnd (vonOption w.klareObjektiveKriterien)
        (ergebnisUnd (vonOption w.wesentlicherTeilDesMarktesAbgedeckt)
          (vonOption w.wirksamesMeldeverfahren)))

/-- Sachverhalt zur Prüfung eines Paketkontos nach Art. 8 (Zahlungskonto kombiniert mit einem
    anderen Produkt oder Dienst, der nicht Bestandteil der Zahlungskontodienstleistung ist, z. B.
    Hausratversicherung oder Finanzberatung nach ErwG 24). -/
structure PaketkontoAnfrageArt8 where
  /-- Wird das Zahlungskonto im Paket mit einem Nicht-Zahlungskonto-Produkt oder -Dienst angeboten? -/
  kombiniertMitFremdprodukt : Bool
  /-- Klärt der ZDL den Verbraucher darüber auf, ob das Zahlungskonto auch separat erworben werden
      kann? -/
  aufklaerungUeberSeparateErhaeltlichkeit : Bool
  /-- Ist es tatsächlich möglich, das Zahlungskonto separat zu erwerben? -/
  zahlungskontoSeparatErwerbbar : Bool
  /-- Gibt es im Paket übrige Produkte/Dienste, die separat erworben werden können? -/
  uebrigeProdukteSeparatErwerbbar : Bool
  /-- Erteilt der ZDL (für den Fall separater Erwerbbarkeit des Zahlungskontos) gesondert
      Auskunft über die Kosten und Entgelte der übrigen separat erwerbbaren Produkte und Dienste? -/
  gesonderteKostenauskunftFuerUebrige : Bool
deriving DecidableEq, Repr

/-- Art. 8: Erfüllt der Zahlungsdienstleister die Aufklärungspflicht für Paketkonten?
    Beachte die strukturelle Enge der Norm (im Kontrast zum Kopplungsverbot des Art. 16 Abs. 9 beim
    Basiskonto):
    1. Art. 8 enthält **kein Entbündelungsgebot** — das Zahlungskonto muss nicht separat angeboten
       werden.
    2. Ist das Zahlungskonto *nicht* separat erwerbbar (`zahlungskontoSeparatErwerbbar = false`),
       greift die Pflicht zur gesonderten Kostenaufschlüsselung für die übrigen Paketbestandteile
       nach dem Wortlaut („und, falls ja, gesondert Auskunft über die Kosten und Entgelte erteilt…“)
       nicht! -/
def paketkontoKonformArt8 (p : PaketkontoAnfrageArt8) : Bool :=
  if !p.kombiniertMitFremdprodukt then
    true
  else if !p.aufklaerungUeberSeparateErhaeltlichkeit then
    false
  else if p.zahlungskontoSeparatErwerbbar && p.uebrigeProdukteSeparatErwerbbar then
    p.gesonderteKostenauskunftFuerUebrige
  else
    true

/-! ## Beweise, beidseitige Schwellengrenzen und Struktursätze (Art. 1–8) -/

/-- Art. 1 Abs. 3–5: Kreditinstitute unterfallen sämtlichen Kapiteln; sonstige ZDL unterfallen
    Kap. II und III zwingend, Kap. IV jedoch nur bei nationaler Ausweitung (sonst `.offen`/`.nein`);
    CRD-Art.-2-Abs.-5-Unternehmen bleiben ohne geklärte nationale Ausnahmeentscheidung `.offen`. -/
theorem art1_anbieter_spaltung_kapitel :
    (∀ kap, anbieterErfasstArt1 .kreditinstitut kap = .ja) ∧
    anbieterErfasstArt1 .sonstigerZahlungsdienstleister .kapitelIIEntgelttransparenz = .ja ∧
    anbieterErfasstArt1 .sonstigerZahlungsdienstleister .kapitelIIIKontowechsel = .ja ∧
    anbieterErfasstArt1 .sonstigerZahlungsdienstleister .kapitelIVBasiskonto none (some false) = .nein ∧
    anbieterErfasstArt1 .sonstigerZahlungsdienstleister .kapitelIVBasiskonto none none = .offen ∧
    anbieterErfasstArt1 .sonstigerZahlungsdienstleister .kapitelIVBasiskonto none (some true) = .ja ∧
    anbieterErfasstArt1 .crdArt2Abs5Unternehmen .kapitelIIEntgelttransparenz (some true) = .nein ∧
    anbieterErfasstArt1 .crdArt2Abs5Unternehmen .kapitelIIEntgelttransparenz (some false) = .ja ∧
    anbieterErfasstArt1 .crdArt2Abs5Unternehmen .kapitelIIEntgelttransparenz none = .offen := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  intro kap
  cases kap <;> rfl

/-- Art. 1 Abs. 6: Alle drei funktionalen Kriterien (Einzahlung, Bargeldabhebung, Ausführung/Empfang
    von Zahlungsvorgängen einschl. Überweisungen) sind für den unionsweiten Mindestbegriff unter
    beiden Lesarten kumulativ erforderlich — fehlt auch nur eines, ist das Konto ohne nationale
    Ausweitung ausgeschlossen. -/
theorem art1Abs6_drei_funktionen_kumulativ (l : LesartArt1Abs6Erwg12)
    (k : KontoFunktionenArt1Abs6)
    (hKeineAusweitung : k.nationaleAusweitungArt1Abs6Uabs2 = some false) :
    (k.einzahlungGeldbetrag = false ∨
     k.bargeldabhebung = false ∨
     k.zahlungsvorgaengeAnUndVonDritteInklUeberweisungen = false) →
    zahlungskontoErfasstArt1Abs6 l k = .nein := by
  intro hFehlt
  have hNichtAlle : erfuelltDreiKernfunktionenArt1Abs6 k = false := by
    unfold erfuelltDreiKernfunktionenArt1Abs6
    rcases hFehlt with h | h | h <;> simp [h]
  unfold zahlungskontoErfasstArt1Abs6
  cases k.verbraucherKontoInUnion <;> simp [hNichtAlle, hKeineAusweitung, vonOption]

/-- Art. 1 Abs. 6 & ErwG 12: Nicht-Leerheit und echte Lesartendivergenz —
    1. Voll funktionsfähiges Konto mit täglicher Nutzung → `.ja` unter beiden Lesarten.
    2. Reines Sparkonto ohne Überweisungsfunktion → `.nein` unter beiden Lesarten (ohne nationale
       Ausweitung).
    3. Voll funktionsfähiges E-Geld- oder Sonderkonto, das nur wenige Male im Monat genutzt wird
       (`taeglicheNutzungFuerZahlungsvorgaenge = some false`): unter `funktionalArt1Abs6`
       (verfügender Teil, *Nilsson*, *Deutsches Milch-Kontor*, *ING-DiBa*) `.ja`, unter
       `erwg12Alltagsnutzung` (ErwG 12 DE-Frequenzkriterium) `.nein`!
    4. Voll funktionsfähiges Konto ohne festgestellte Nutzung (Defaults `none`): unter
       `funktionalArt1Abs6` `.ja`, unter `erwg12Alltagsnutzung` ehrlich `.offen`! -/
theorem art1Abs6_erwg12_beispiele :
    let giroTaeglich : KontoFunktionenArt1Abs6 :=
      ⟨true, true, true, true, some true, some false⟩
    let sparkontoOhneUeberweisung : KontoFunktionenArt1Abs6 :=
      ⟨true, true, true, false, some false, some false⟩
    let egeldNurMonatlich : KontoFunktionenArt1Abs6 :=
      ⟨true, true, true, true, some false, some false⟩
    let egeldDefaultsUngeklaert : KontoFunktionenArt1Abs6 :=
      { verbraucherKontoInUnion := true
      , einzahlungGeldbetrag := true
      , bargeldabhebung := true
      , zahlungsvorgaengeAnUndVonDritteInklUeberweisungen := true }
    zahlungskontoErfasstArt1Abs6 .funktionalArt1Abs6 giroTaeglich = .ja ∧
    zahlungskontoErfasstArt1Abs6 .erwg12Alltagsnutzung giroTaeglich = .ja ∧
    zahlungskontoErfasstArt1Abs6 .funktionalArt1Abs6 sparkontoOhneUeberweisung = .nein ∧
    zahlungskontoErfasstArt1Abs6 .erwg12Alltagsnutzung sparkontoOhneUeberweisung = .nein ∧
    zahlungskontoErfasstArt1Abs6 .funktionalArt1Abs6 egeldNurMonatlich = .ja ∧
    zahlungskontoErfasstArt1Abs6 .erwg12Alltagsnutzung egeldNurMonatlich = .nein ∧
    zahlungskontoErfasstArt1Abs6 .funktionalArt1Abs6 egeldDefaultsUngeklaert = .ja ∧
    zahlungskontoErfasstArt1Abs6 .erwg12Alltagsnutzung egeldDefaultsUngeklaert = .offen := by
  decide

/-- Art. 3 Abs. 1: Beidseitige Schwellengrenzen für die vorläufige Diensteliste (`9` vs. `10`
    Dienste an der Untergrenze, `20` vs. `21` Dienste an der Obergrenze). -/
theorem art3Abs1_diensteliste_beidseitige_grenzen :
    vorlaeufigeListeKonformArt3Abs1 9 true true true = false ∧
    vorlaeufigeListeKonformArt3Abs1 10 true true true = true ∧
    vorlaeufigeListeKonformArt3Abs1 20 true true true = true ∧
    vorlaeufigeListeKonformArt3Abs1 21 true true true = false := by
  decide

/-- Art. 3 Abs. 5–6 und Art. 5 Abs. 1: Beidseitige Fristgrenzen (`3` vs. `4` Monate für die
    Veröffentlichung der endgültigen Liste; `4` vs. `5` Jahre für den Bewertungszyklus; `12` vs.
    `13` Monate für die jährliche Entgeltaufstellung). -/
theorem art3_art5_fristen_beidseitige_grenzen :
    veroeffentlichungFristgerechtArt3Abs5 3 = true ∧
    veroeffentlichungFristgerechtArt3Abs5 4 = false ∧
    bewertungsZyklusEingehaltenArt3Abs6 4 = true ∧
    bewertungsZyklusEingehaltenArt3Abs6 5 = false ∧
    let basisSoF : EntgeltaufstellungAnfrageArt5 :=
      ⟨true, 12, true, true, true, some true⟩
    entgeltaufstellungKonformArt5 basisSoF = .ja ∧
    entgeltaufstellungKonformArt5 { basisSoF with intervallMonate := 13 } = .nein ∧
    entgeltaufstellungKonformArt5 { basisSoF with klarLesbarNichtIrrefuehrend := none } = .offen := by
  decide

/-- Art. 4 & ErwG 19: Ohne nationale Anordnung ist die Entgeltinformation auch ohne
    Gesamtkostenindikator unionsrechtskonform; bei nationaler Anordnung fehlt er jedoch (`.nein`),
    und bei ungeklärter Rechtzeitigkeit bleibt das Urteil ehrlich `.offen`. -/
theorem art4_entgeltinformation_und_kostenindikator :
    let basisFid : EntgeltinformationAnfrageArt4 :=
      ⟨some true, true, true, true, some true, false, false, true, false, false⟩
    entgeltinformationKonformArt4 basisFid = .ja ∧
    entgeltinformationKonformArt4 { basisFid with msSchreibtGesamtkostenindikatorVorErwg19 := true } = .nein ∧
    entgeltinformationKonformArt4
      { basisFid with
        msSchreibtGesamtkostenindikatorVorErwg19 := true,
        gesamtkostenindikatorBereitgestellt := true } = .ja ∧
    entgeltinformationKonformArt4 { basisFid with rechtzeitigVorVertragsschluss := none } = .offen := by
  decide

/-- Art. 6 Abs. 1–2: Strengere Bindung firmeneigener Produktbezeichnungen in Entgeltinformation und
    Entgeltaufstellung (zusätzlich und untergeordnet) gegenüber sonstigen Vertrags-, Geschäfts-
    und Marketinginformationen (eindeutige Zuordnung genügt). -/
theorem art6_produktbezeichnung_asymmetrie :
    produktbezeichnungZulaessigArt6 .entgeltinformationOderAufstellung true false = false ∧
    produktbezeichnungZulaessigArt6 .sonstigesVertragsGeschaeftsOderMarketingDokument true false = true ∧
    produktbezeichnungZulaessigArt6 .entgeltinformationOderAufstellung true true = true := by
  decide

/-- Art. 7 Abs. 3: Unbestimmte Rechtsbegriffe (z. B. „wesentlicher Teil des Marktes“ nach Buchst. f)
    führen ehrlich zu `.offen`, während fehlende Unvollständigkeitserklärung vor Ergebnisanzeige
    zwingend `.nein` auslöst. -/
theorem art7_vergleichswebsite_ehrlich_offen :
    let basisWeb : VergleichswebsiteAnfrageArt7 :=
      ⟨true, some true, true, some true, true, true, some true, false, true, some true⟩
    vergleichswebsiteKonformArt7 basisWeb = .ja ∧
    vergleichswebsiteKonformArt7 { basisWeb with wesentlicherTeilDesMarktesAbgedeckt := none } = .offen ∧
    vergleichswebsiteKonformArt7
      { basisWeb with erklaerungBeiUnvollstaendigerUebersichtVorErgebnissen := false } = .nein := by
  decide

/-- Art. 8 (Paketkonten — strukturelle Enge / Aufklärungslücke bei unentbündeltem Paket):
    Bietet ein Zahlungsdienstleister ein Zahlungskonto ausschließlich im Paket mit einer
    Versicherung an (`zahlungskontoSeparatErwerbbar = false`), so erfüllt er Art. 8 bereits durch
    den bloßen Hinweis auf die fehlende separate Erwerbbarkeit — selbst wenn er die Kosten der
    separat erhältlichen Versicherung nicht gesondert ausweist! Erst wenn das Zahlungskonto separat
    erwerbbar ist, zwingt Art. 8 zur gesonderten Kostenauskunft für die übrigen Paketbestandteile. -/
theorem art8_paketkonto_aufklaerungsgrenze :
    let paketNichtSeparatOhneKostenauskunft : PaketkontoAnfrageArt8 :=
      ⟨true, true, false, true, false⟩
    let paketSeparatOhneKostenauskunft : PaketkontoAnfrageArt8 :=
      ⟨true, true, true, true, false⟩
    let paketSeparatMitKostenauskunft : PaketkontoAnfrageArt8 :=
      ⟨true, true, true, true, true⟩
    paketkontoKonformArt8 paketNichtSeparatOhneKostenauskunft = true ∧
    paketkontoKonformArt8 paketSeparatOhneKostenauskunft = false ∧
    paketkontoKonformArt8 paketSeparatMitKostenauskunft = true := by
  decide

end EuLawLean.Zahlungskonten
