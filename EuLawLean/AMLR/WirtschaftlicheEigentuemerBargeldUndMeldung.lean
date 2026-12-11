import EuLawLean.AMLR.GeltungVerpflichteteUndSorgfalt

/-!
# EU-Geldwäscheverordnung (AMLR): Wirtschaftliche Eigentümer, Bargeldobergrenze, Anonymitätsverbot, Meldungen & Aufbewahrung (Art. 51–80 VO (EU) 2024/1624)

Rechtsakt: Verordnung (EU) 2024/1624 (AMLR), Amtsblattfassung ABl. L, 2024/1624, 19.6.2024
(`32024R1624`, DE/EN/FR ohne Berichtigung).

System-, Schwellen- und Sprachbefunde in diesem Modul:
* **Art. 52 Abs. 1 vs. AMLD4 (`25 % oder mehr` statt `über 25 %`):**
  AMLR senkt die Kante des wirtschaftlichen Eigentums von bislang „mehr als 25 %“ (Art. 3 Nr. 6
  Buchst. a Ziff. i RL (EU) 2015/849) auf „**25 % oder mehr**“ (`≥ 25,00 %`): Exakt `25,00 %`
  begründen ab dem `10. 7. 2027` wirtschaftliches Eigentum!
* **Art. 52 Abs. 1 vs. Art. 54 (Nicht-Monotonie mehrstufiger Eigentums- und Kontrollstrukturen):**
  Hält eine natürliche Person `49 %` an einer Zwischenholding, die `49 %` an der Zielgesellschaft
  hält (`24,01 %` wirtschaftlicher Anteil, auf keiner Stufe Kontrolle nach Art. 53 Abs. 2 Buchst. c),
  greift Art. 54 nicht und die Multiplikation nach Art. 52 Abs. 1 ergibt `24,01 % < 25 %` → **kein**
  wirtschaftlicher Eigentümer. Hält sie hingegen nur `25 %` an einer Zwischenholding, die `51 %`
  an der Zielgesellschaft hält (`12,75 %` wirtschaftlicher Anteil — knapp die Hälfte!), greift
  **Art. 54 Buchst. b** → **wirtschaftlicher Eigentümer**!
* **Art. 63 Abs. 6 (Auflösungs-Aufbewahrungslücke in DE, EN und FR):**
  Bei Auflösung einer juristischen Person schreibt Art. 63 Abs. 6 einheitlich in DE, EN und FR
  die fünfjährige Aufbewahrung ausschließlich für „die **in Absatz 4** genannten Angaben“ vor
  (d. h. die Auffangangaben zu Führungskräften nach Abs. 3–4, wenn kein wirtschaftlicher Eigentümer
  ermittelt werden konnte), nicht jedoch für reguläre Eigentümerangaben nach **Absatz 1**
  (`LesartArt63Abs6Aufloesung`).
* **Art. 74 Abs. 1 (`≥`) vs. Anhang IV (`>`) & Art. 74 Abs. 2 (DE „Verkauf“ vs. EN „purchase“ /
  FR „achat“):**
  Anhang IV definiert hochwertige Güter über strenge Überschreitung (`> 250.000 EUR` Kfz,
  `> 7.500.000 EUR` Luft- und Wasserfahrzeuge), während Art. 74 Abs. 1 die Meldepflicht für
  Händler hochwertiger Güter bereits ab **`≥ 250.000 EUR`** bzw. **`≥ 7.500.000 EUR`** auslöst
  (einheitlich in DE, EN, FR). Zudem nennt Art. 74 Abs. 2 in DE Finanzdienstleistungen im
  Zusammenhang mit dem „**Verkauf** oder der Übertragung von Eigentum“, während EN („**purchase**
  or transfer of ownership“) und FR („l’**achat** … ou au transfert de propriété“) den **Kauf**
  erfassen (`LesartArt74Abs2Bankdienstleistung`).
* **Art. 79 Abs. 1 UAbs. 1 (DE „in hohem Maß zu verschleiern“ vs. EN „increased obfuscation“ /
  FR „opacification accrue“ / ErwG 160 DE „verstärkte Verschleierung“):**
  Die deutsche Vorschrift formuliert für Konten mit Verschleierungsfunktion eine engere
  Qualifikationsschwelle als EN, FR und der eigene ErwG 160 DE (`LesartArt79Abs1Verschleierung`).
* **Art. 76 Abs. 5 & Fn. 45:** Unausgefüllter Verweisplatzhalter auf den AI Act
  („Verordnung (EU) 2024/xxx … (noch nicht im Amtsblatt veröffentlicht)“).

Modelliert:
* **Art. 51–54, 63, 66:** Wirtschaftliches Eigentum (`25 %` Regelgrenze, `15 %` Hochrisiko-Obergrenze
  für delegierten Rechtsakt nach Art. 52 Abs. 2, exakte mehrstufige Beteiligungsmultiplikation und
  Kettensummierung ohne Rundungsverlust, Kontrolle durch `50 % + 1` oder anderweitige Kontrolle
  nach Art. 53, Koexistenzregel nach Art. 54, Führungskräfte-Fallback nach Art. 63 Abs. 3–4,
  `28`-Tage-Änderungsfrist nach Art. 63 Abs. 2, Auflösungs-Aufbewahrungslücke nach Art. 63 Abs. 6
  sowie Nominee-Offenlegungspflichten nach Art. 66).
* **Art. 80:** EU-weite **`10.000,00 EUR`-Bargeldobergrenze** mit exakter Cent-Kante (`10.000,00` vs.
  `10.000,01 EUR`), verbundenen Zahlungen, Privatpersonen-Ausnahme (Abs. 4 Buchst. a), Bank- und
  ZDL-Schalterausnahme samt FIU-Meldepflicht (Abs. 4 Buchst. b & UAbs. 2), Vorrang niedrigerer
  nationaler Grenzen (Abs. 2–3), Sanktionsadressaten-Grenze (Abs. 5: nur in beruflicher Eigenschaft)
  und Höhere-Gewalt-Aussetzung (Abs. 7).
* **Art. 79:** Verbot anonymer Konten, Sparbücher, Schließfächer, anonymer Kryptowertekonten und
  anonymitätsverstärkender Kryptowährungen (systematisch oder optional nach Art. 2 Abs. 1 Nr. 25),
  Abgrenzung zu selbst gehosteten Geldbörsen (ErwG 160), Bestandskonten-CDD vor Nutzung,
  Acquirer-Verbot für anonyme Drittlands-Prepaid-Karten (Abs. 2) sowie Inhaberaktien-Fristen
  `10. 7. 2029` / `10. 7. 2030` (Abs. 3).
* **Art. 69–77:** FIU-Verdachtsmeldung (`5` Arbeitstage Auskunftsfrist), Rechtsberufe-Ausnahme
  (Art. 70 Abs. 2), Stillhaltepflicht (`3` Arbeitstage, Art. 71), Tipping-off-Verbot samt fünf
  Ausnahmen (Art. 73), schwellenwertbasierte Meldung hochwertiger Güter für nichtgewerbliche Zwecke
  (Art. 74), Datenschutz/Zweckbindung/KI-Aufsicht (Art. 76) und Aufbewahrung (`5` Jahre Regel +
  höchstens `5` Jahre Einzelfallverlängerung durch zuständige Behörden = `10` Jahre max., Art. 77).

Nicht modelliert:
* Detailvorschriften zu Express Trusts, Discretionary Trusts und Organismen für gemeinsame Anlagen
  (Art. 55–61) sowie Partnerschaften für den Informationsaustausch im Einzelnen (Art. 75).
* Nationales Sanktionsmaß im Einzelfall nach Art. 68 und Art. 80 Abs. 6 (bleibt Parameter / `.offen`).
-/

namespace EuLawLean.AMLR

open EuLawLean

/-- Beteiligungsanteil in exakten Basispunkten (`10_000` = `100,00 %`, `2_500` = `25,00 %`,
    `1_500` = `15,00 %`). Vermeidet jede Gleitkomma- oder Rundungsunschärfe. -/
abbrev Basispunkte := Nat

/-! ## Wörtliche Zitate (`32024R1624`) -/

def art51 : Zitat := zitat "32024R1624" "Art. 51"
  "Bei juristischen Personen sind die wirtschaftlichen Eigentümer diejenigen natürlichen Personen, \
  die a) direkt oder indirekt eine Eigentumsbeteiligung an der Gesellschaft halten, b) die \
  Gesellschaft oder sonstige juristische Personen entweder durch Eigentumsbeteiligung oder \
  anderweitig direkt oder indirekt kontrollieren."

def art52_1 : Zitat := zitat "32024R1624" "Art. 52 Abs. 1"
  "(1) Für die Zwecke des Artikels 51 Absatz 1 Buchstabe a bezeichnet der Ausdruck \
  „Eigentumsbeteiligung an der Gesellschaft“ das direkte oder indirekte Eigentum von 25 % oder \
  mehr der Anteile oder Stimmrechte oder sonstiger Eigentumsbeteiligungen an der Gesellschaft, \
  einschließlich des Rechts auf einen Anteil an Gewinnen, an anderen internen Ressourcen oder am \
  Liquidationssaldo. Das indirekte Eigentum wird berechnet, indem die Anteile oder Stimmrechte oder \
  sonstigen Eigentumsbeteiligungen, die von den zwischengeschalteten Gesellschaften in der Kette \
  von Gesellschaften gehalten werden, an der der wirtschaftliche Eigentümer Anteile oder \
  Stimmrechte hält, multipliziert und die Ergebnisse aus diesen verschiedenen Ketten addiert \
  werden, es sei denn, Artikel 54 findet Anwendung."

def art52_2_uabs2 : Zitat := zitat "32024R1624" "Art. 52 Abs. 2"
  "Der in Unterabsatz 1 genannte niedrigere Schwellenwert wird auf höchstens 15 % der \
  Eigentumsbeteiligungen an der Gesellschaft festgesetzt, es sei denn, die Kommission kommt \
  aufgrund des Risikos zu dem Schluss, dass ein höherer Schwellenwert verhältnismäßiger wäre, der \
  in jedem Fall auf weniger als 25 % festgesetzt wird."

def art53_2_c : Zitat := zitat "32024R1624" "Art. 53 Abs. 2"
  "c) „Kontrolle durch Eigentumsbeteiligung an der Gesellschaft“ das direkte oder indirekte \
  Eigentum von 50 % zuzüglich eines der Anteile oder Stimmrechte oder einer der sonstigen \
  Eigentumsbeteiligungen an der Gesellschaft."

def art54 : Zitat := zitat "32024R1624" "Art. 54"
  "Besitzt eine Gesellschaft eine vielschichtige Eigentümerstruktur und bestehen in einer oder \
  mehreren Ketten dieser Struktur eine Eigentumsbeteiligung und eine Kontrolle in Bezug auf \
  verschiedene Ebenen der Kette nebeneinander, so sind die wirtschaftlichen Eigentümer a) \
  diejenigen natürlichen Personen, die direkt oder indirekt, durch Eigentumsbeteiligung oder \
  anderweitig diejenigen juristischen Personen kontrollieren, die einzeln oder kumulativ eine \
  direkte Eigentumsbeteiligung an der Gesellschaft halten; b) diejenigen natürlichen Personen, die \
  einzeln oder kumulativ, direkt oder indirekt eine Eigentumsbeteiligung an derjenigen \
  Gesellschaft halten, die die Gesellschaft direkt oder indirekt durch Eigentumsbeteiligung oder \
  anderweitig kontrolliert."

def art63_2_bis_4 : Zitat := zitat "32024R1624" "Art. 63 Abs. 2–4"
  "Jede Änderung der Informationen ist dem Zentralregister unverzüglich und in jedem Fall \
  innerhalb von 28 Kalendertagen danach zu übermitteln."

def art63_4_fallback : Zitat := zitat "32024R1624" "Art. 63 Abs. 4"
  "b) den in Artikel 62 Absatz 1 Unterabsatz 2 Buchstabe a der vorliegenden Verordnung verlangten \
  Angaben gleichwertige Informationen über alle natürlichen Personen, die Angehörige der \
  Führungsebene der juristischen Person sind."

def art63_6_luecke : Zitat := zitat "32024R1624" "Art. 63 Abs. 6"
  "(6) Nach Auflösung oder anderweitiger Beendigung einer juristischen Person werden die in Absatz \
  4 genannten Angaben entweder von den von der juristischen Person zu diesem Zweck bestimmten \
  Personen oder von Verwaltern, Liquidatoren oder anderen an der Auflösung der Gesellschaft \
  beteiligten Personen fünf Jahre lang aufbewahrt."

def art66_nominees : Zitat := zitat "32024R1624" "Art. 66"
  "Nominelle Anteilseigner und nominelle Direktoren einer juristischen Person halten angemessene, \
  zutreffende und aktuelle Informationen über die Identität ihrer Nominatoren sowie deren \
  wirtschaftliche Eigentümer vor und legen diese sowie deren Status gegenüber der juristischen \
  Person offen. Die juristische Person übermittelt diese Informationen den Zentralregistern."

def art69_1 : Zitat := zitat "32024R1624" "Art. 69 Abs. 1"
  "Für die Zwecke von Unterabsatz 1 beantworten Verpflichtete ein Auskunftsersuchen der zentralen \
  Meldestelle innerhalb von fünf Arbeitstagen. In begründeten und dringenden Fällen können die \
  zentralen Meldestellen eine solche Frist — auch auf weniger als 24 Stunden — verkürzen."

def art70_2 : Zitat := zitat "32024R1624" "Art. 70 Abs. 2"
  "(2) Notare, Rechtsanwälte, andere selbstständige Angehörige von rechtsberatenden Berufen, \
  Abschlussprüfer, externe Buchprüfer und Steuerberater sind von den in Artikel 69 Absatz 1 \
  festgelegten Anforderungen ausgenommen, soweit dies Informationen betrifft, die sie von einem \
  Mandanten erhalten oder in Bezug auf diesen einholen, wenn sie für ihn die Rechtslage beurteilen \
  oder ihn in oder im Zusammenhang mit einem Gerichtsverfahren verteidigen oder vertreten, wozu \
  auch eine Beratung über das Betreiben oder Vermeiden solcher Verfahren zählt, wobei unerheblich \
  ist, ob diese Informationen vor, bei oder nach einem solchen Verfahren empfangen oder eingeholt \
  werden."

def art71_1 : Zitat := zitat "32024R1624" "Art. 71 Abs. 1"
  "Verpflichtete können die betreffende Transaktion durchführen, nachdem sie die mit der \
  Durchführung der Transaktion verbundenen Risiken bewertet haben, wenn sie innerhalb von drei \
  Arbeitstagen nach Übermittlung des Berichts keine gegenteiligen Anweisungen von der zentralen \
  Meldestelle erhalten haben."

def art73_1 : Zitat := zitat "32024R1624" "Art. 73 Abs. 1"
  "(1) Verpflichtete, ihre Direktoren und ihre Mitarbeiter oder Personen in vergleichbaren \
  Positionen, einschließlich Vermittler und Vertriebspartner, dürfen weder den betroffenen Kunden \
  noch Dritte davon in Kenntnis setzen, dass die Transaktionen oder Tätigkeiten gemäß Artikel 69 \
  bewertet werden oder wurden, dass gemäß den Artikeln 69 oder 70 eine Informationsweitergabe \
  stattfindet, stattfinden wird oder stattgefunden hat oder dass eine Analyse in Bezug auf \
  Geldwäsche oder Terrorismusfinanzierung stattfindet oder stattfinden könnte."

def art74_1_2 : Zitat := zitat "32024R1624" "Art. 74 Abs. 1–2"
  "(1) Personen, die mit hochwertigen Gütern handeln, melden der zentralen Meldestelle alle \
  Transaktionen im Zusammenhang mit dem Verkauf der folgenden hochwertigen Güter, wenn diese Güter \
  für nichtgewerbliche Zwecke erworben werden: a) Kraftfahrzeuge zu einem Preis von mindestens \
  250 000 EUR oder dem Gegenwert in Landeswährung; b) Wasserfahrzeuge zu einem Preis von \
  mindestens 7 500 000 EUR oder dem Gegenwert in Landeswährung; c) Luftfahrzeuge zu einem Preis \
  von mindestens 7 500 000 EUR oder dem Gegenwert in Landeswährung. (2) Kredit- und \
  Finanzinstitute, die Dienstleistungen im Zusammenhang mit dem Verkauf oder der Übertragung von \
  Eigentum von den in Absatz 1 genannten Gütern erbringen, melden der zentralen Meldestelle auch \
  alle Transaktionen, die sie für ihre Kunden im Zusammenhang mit diesen Gütern ausführen."

def art76_4_exakt : Zitat := zitat "32024R1624" "Art. 76 Abs. 4"
  "(4) Personenbezogene Daten dürfen von Verpflichteten auf der Grundlage dieser Verordnung \
  ausschließlich für die Zwecke der Verhinderung von Geldwäsche und Terrorismusfinanzierung \
  verarbeitet werden und dürfen nicht in einer Weise weiterverarbeitet werden, die mit diesen \
  Zwecken unvereinbar ist. Es ist untersagt, personenbezogene Daten auf der Grundlage dieser \
  Verordnung für kommerzielle Zwecke zu verarbeiten."

def art76_5_ki_platzhalter : Zitat := zitat "32024R1624" "Art. 76 Abs. 5"
  "(5) Verpflichtete können Entscheidungen treffen, die sich aus automatisierten Verfahren, \
  einschließlich Profiling im Sinne von Artikel 4 Nummer 4 der Verordnung (EU) 2016/679, oder aus \
  Verfahren ergeben, bei denen Systeme der KI im Sinne von Artikel 3 Nummer 1 der Verordnung (EU) \
  2024/xxx des Europäischen Parlaments und des Rates (45) zur Anwendung kommen, sofern"

def art77_3 : Zitat := zitat "32024R1624" "Art. 77 Abs. 3"
  "(3) Die in den Absätzen 1 und 2 genannten Informationen werden fünf Jahre lang aufbewahrt, und \
  zwar ab dem Tag der Beendigung der Geschäftsbeziehung oder ab dem Tag der Ausführung der \
  gelegentlichen Transaktion bzw. ab dem Tag der Verweigerung der Aufnahme einer \
  Geschäftsbeziehung oder der Verweigerung der Ausführung einer gelegentlichen Transaktion. \
  Unbeschadet der Aufbewahrungsfristen für Daten, die für die Zwecke anderer Rechtsakte der Union \
  oder nationaler Rechtsvorschriften im Einklang mit der Verordnung (EU) 2016/679 erhoben werden, \
  löschen die Verpflichteten personenbezogene Daten nach Ablauf der fünfjährigen \
  Aufbewahrungsfrist. Die zuständigen Behörden können von Fall zu Fall eine weitere Aufbewahrung \
  der in Unterabsatz 1 genannten Informationen verlangen, sofern diese Aufbewahrung für die \
  Verhinderung, Aufdeckung, Ermittlung oder Verfolgung von Geldwäsche oder Terrorismusfinanzierung \
  erforderlich ist. Die Frist für diese weitere Aufbewahrung darf einen Zeitraum von fünf Jahren \
  nicht überschreiten."

def art79_1_bis_3 : Zitat := zitat "32024R1624" "Art. 79 Abs. 1–3"
  "(1) Kreditinstitute, Finanzinstitute und Anbieter von Kryptowerte-Dienstleistungen dürfen weder \
  anonyme Bank- und Zahlungskonten, anonyme Sparbücher, anonyme Schließfächer oder anonyme \
  Kryptowertekonten noch sonstige Konten führen, die es in anderer Weise ermöglichen, den Inhaber \
  des betreffenden Kundenkontos zu anonymisieren oder Transaktionen zu anonymisieren oder in hohem \
  Maß zu verschleiern, auch durch anonymitätsverstärkende Kryptowährungen."

def art79_3_inhaberaktien : Zitat := zitat "32024R1624" "Art. 79 Abs. 3"
  "Bei bestehenden Inhaberaktien, die bis zum 10. Juli 2029 nicht umgewandelt, immobilisiert oder \
  hinterlegt wurden, werden alle mit diesen Aktien verbundenen Stimmrechte und Rechte auf \
  Ausschüttungen automatisch bis zu ihrer Umwandlung, Immobilisierung oder Hinterlegung ausgesetzt. \
  Alle diese Aktien, die bis zum 10. Juli 2030 nicht umgewandelt, immobilisiert oder hinterlegt \
  wurden, werden gelöscht, was zu einer Verringerung des Aktienkapitals in entsprechender Höhe \
  führt."

def art80_1_bis_5 : Zitat := zitat "32024R1624" "Art. 80 Abs. 1–5"
  "(1) Personen, die mit Gütern handeln oder Dienstleistungen erbringen, dürfen Barzahlungen nur in \
  Höhe von maximal 10 000 EUR oder dem entsprechenden Gegenwert in der nationalen oder einer \
  Fremdwährung entgegennehmen oder vornehmen, unabhängig davon, ob die Transaktion in einem \
  einzigen Vorgang oder in mehreren Vorgängen, zwischen denen eine Verbindung zu bestehen scheint, \
  getätigt wird. (2) Nach Anhörung der Europäischen Zentralbank gemäß Artikel 2 Absatz 1 der \
  Entscheidung 98/415/EG des Rates (47) dürfen die Mitgliedstaaten niedrigere Obergrenzen \
  festlegen. Diese sind der Kommission innerhalb von drei Monaten nach ihrer Einführung auf \
  nationaler Ebene mitzuteilen. (3) Bestehen auf nationaler Ebene bereits Obergrenzen, die unter \
  der in Absatz 1 festgelegten Obergrenze liegen, so behalten diese ihre Gültigkeit. Die \
  Mitgliedstaaten teilen der Kommission diese Obergrenzen bis zum 10. Oktober 2024 mit. (4) Die in \
  Absatz 1 genannte Obergrenze gilt nicht für a) Zahlungen zwischen natürlichen Personen, die nicht \
  in ihrer beruflichen Eigenschaft handeln; b) Zahlungen oder Einlagen, die in den Räumlichkeiten \
  von Kreditinstituten, E-Geld-Emittenten im Sinne von Artikel 2 Nummer 3 der Richtlinie \
  2009/110/EG und Zahlungsdienstleistern im Sinne von Artikel 4 Nummer 11 der Richtlinie (EU) \
  2015/2366 vorgenommen werden. In Unterabsatz 1 Buchstabe b genannte Zahlungen oder Einlagen, die \
  über die Obergrenze hinausgehen, werden der zentralen Meldestelle innerhalb der von ihr \
  festgelegten Fristen gemeldet."

def erwg160_selbstgehostet : Zitat := zitat "32024R1624" "ErwG 160"
  "Dieses Verbot gilt nicht für Anbieter von Hardware und Software oder Anbieter von selbst \
  gehosteten Geldbörsen, sofern sie weder Zugang zu diesen Krypto-Geldbörsen noch Kontrolle darüber \
  haben."

/-! ## 1. Wirtschaftliche Eigentümer (Art. 51–54, 63, 66) -/

/-- Regel-Eigentumsschwelle nach Art. 52 Abs. 1: **25 % oder mehr** (`2_500` Basispunkte). -/
def schwelleWirtschaftlichesEigentumStandardBp : Basispunkte := 2_500

/-- Regel-Obergrenze des abgesenkten Schwellenwerts für Hochrisiko-Gesellschaftskategorien
    (z. B. risikobehaftete Rohstoff- oder andere Sektoren via delegierten Rechtsakt nach
    Art. 52 Abs. 2 UAbs. 2): **höchstens 15 %** (`1_500` Basispunkte; im Ausnahmefall `< 25 %`). -/
def schwelleHochrisikoRegelMaxBpArt52Abs2 : Basispunkte := 1_500

/-- Maßgebliche Eigentumsschwelle in Basispunkten (Standard `25 %` oder abgesenkter Wert nach
    delegiertem Rechtsakt gemäß Art. 52 Abs. 2). -/
inductive EigentumsSchwelleKategorieArt52 where
  /-- Art. 52 Abs. 1: Allgemeine Schwelle `25,00 %` (`≥ 2_500` Bp). -/
  | standard25Prozent
  /-- Art. 52 Abs. 2 UAbs. 2: Abgesenkte Schwelle für Hochrisiko-Sektoren/Kategorien
      (Regel-Obergrenze `≤ 15,00 %`, in jedem Fall streng `< 25,00 %`). -/
  | hochrisikoKategorie (delegierterSchwellenwertBp : Basispunkte)
deriving DecidableEq, Repr

/-- Gibt die anwendbare Eigentumsschwelle in Basispunkten zurück. -/
def anwendbareEigentumsSchwelleBp : EigentumsSchwelleKategorieArt52 → Basispunkte
  | .standard25Prozent => schwelleWirtschaftlichesEigentumStandardBp
  | .hochrisikoKategorie s => s

/-- Prüft, ob ein per delegiertem Rechtsakt festgelegter niedrigerer Schwellenwert die Vorgaben
    des Art. 52 Abs. 2 UAbs. 2 einhält: Regelgrenze `≤ 15 %` (außer begründete Ausnahme `< 25 %`). -/
def delegierterSchwellenwertKonformArt52Abs2 (schwelleBp : Basispunkte)
    (ausnahmeVerhaeltnismaessigkeitBegruendet : Bool) : Bool :=
  if ausnahmeVerhaeltnismaessigkeitBegruendet then
    schwelleBp < schwelleWirtschaftlichesEigentumStandardBp && schwelleBp > 0
  else
    schwelleBp ≤ schwelleHochrisikoRegelMaxBpArt52Abs2 && schwelleBp > 0

/-- **Art. 52 Abs. 1 Satz 1 (direktes Eigentum):** Begründet der direkte Anteil in Basispunkten
    eine Eigentumsbeteiligung (`anteilBp ≥ schwelleBp`)? Beachte den Unterschied zur alten AMLD4
    (`anteilBp > 2500`!): Exakt `25,00 %` (`2500` Bp) genügt unter der AMLR! -/
def istDirekteEigentumsbeteiligungArt52 (k : EigentumsSchwelleKategorieArt52)
    (anteilBp : Basispunkte) : Bool :=
  anteilBp ≥ anwendbareEigentumsSchwelleBp k

/-- Exakte mehrstufige Beteiligungsberechnung nach **Art. 52 Abs. 1 Satz 2** ohne Rundungsverlust:
    Jede Kette `c : List Basispunkte` repräsentiert die Beteiligungsstufen von der natürlichen
    Person bis zur Zielgesellschaft (z. B. `[5000, 5000]` für `50 % × 50 % = 25 %`).
    Alle nichtleeren Ketten werden auf den gemeinsamen Nenner `10_000 ^ maxLen` skaliert,
    summiert und exakt gegen `schwelleBp * 10_000 ^ (maxLen - 1)` verglichen. -/
def mehrstufigesEigentumErreichtSchwelleArt52 (k : EigentumsSchwelleKategorieArt52)
    (ketten : List (List Basispunkte)) : Bool :=
  let nichtleere := ketten.filter (fun c => !c.isEmpty)
  if nichtleere.isEmpty then false
  else
    let maxLen : Nat := nichtleere.foldl (fun acc c => max acc c.length) 1
    let gesamtZaehler : Nat :=
      nichtleere.foldl
        (fun acc c =>
          let prod := c.foldl (fun p bp => p * bp) 1
          acc + prod * (10_000 ^ (maxLen - c.length)))
        0
    let schwelleZaehler : Nat :=
      anwendbareEigentumsSchwelleBp k * (10_000 ^ (maxLen - 1))
    gesamtZaehler ≥ schwelleZaehler

/-- **Art. 53 Abs. 2 Buchst. c:** Kontrolle durch Eigentumsbeteiligung (`50 % zuzüglich eines
    Anteils oder Stimmrechts`), exakt ganzzahlig geprüft: `2 * gehalteneAnteile ≥ gesamtAnteile + 2`
    bei gerader Stückzahl bzw. allgemein `gehalteneAnteile ≥ gesamtAnteile / 2 + 1` (für
    `gesamtAnteile > 0`; bei `100` Anteilen exakt `≥ 51`!). -/
def hatKontrolleDurchEigentumArt53Abs2c (gehalteneAnteile gesamtAnteile : Nat) : Bool :=
  gesamtAnteile > 0 && gehalteneAnteile ≥ gesamtAnteile / 2 + 1

/-- Zweistufige Beteiligungs- und Kontrollstruktur (natürliche Person `P` → Zwischenholding `H` →
    Zielgesellschaft `Z`) zur präzisen Gegenüberstellung von **Art. 52 Abs. 1** (Multiplikation)
    und **Art. 54** (Koexistenz von Eigentumsbeteiligung und Kontrolle). -/
structure ZweistufigeStrukturArt52_54 where
  /-- Anteil von `P` an Zwischenholding `H` in Basispunkten. -/
  pAnHBp : Basispunkte
  /-- Kontrolliert `P` die Zwischenholding `H` (durch Eigentum `50 % + 1` oder anderweitig)? -/
  pKontrolliertH : Bool
  /-- Anteil von Zwischenholding `H` an Zielgesellschaft `Z` in Basispunkten. -/
  hAnZBp : Basispunkte
  /-- Kontrolliert `H` die Zielgesellschaft `Z` (durch Eigentum `50 % + 1` oder anderweitig)? -/
  hKontrolliertZ : Bool
  /-- Anwendbare Eigentumsschwelle (`25 %` Standard oder abgesenkt nach Art. 52 Abs. 2). -/
  schwelle : EigentumsSchwelleKategorieArt52 := .standard25Prozent
deriving DecidableEq, Repr

/-- **Art. 51, 52 Abs. 1, 53 & 54:** Ist die natürliche Person `P` in der zweistufigen Struktur
    wirtschaftlicher Eigentümer der Zielgesellschaft `Z`?
    1. Indirekte Kontrolle über alle Ebenen (`pKontrolliertH && hKontrolliertZ`, Art. 51(b) / 53(2)(b)).
    2. **Art. 54 Buchst. a:** `P` kontrolliert `H` UND `H` hält eine direkte Eigentumsbeteiligung
       (`≥ Schwelle`) an `Z`.
    3. **Art. 54 Buchst. b:** `P` hält eine Eigentumsbeteiligung (`≥ Schwelle`) an `H` UND `H`
       kontrolliert `Z`.
    4. **Art. 52 Abs. 1 Satz 2 (Multiplikation):** Durchmultiplizierter Anteil `pAnHBp * hAnZBp`
       erreicht die Schwelle (`≥ schwelleBp * 10_000`). -/
def istWirtschaftlicherEigentuemerZweistufig (s : ZweistufigeStrukturArt52_54) : Bool :=
  let sBp := anwendbareEigentumsSchwelleBp s.schwelle
  (s.pKontrolliertH && s.hKontrolliertZ) ||
  (s.pKontrolliertH && decide (s.hAnZBp ≥ sBp)) ||
  (decide (s.pAnHBp ≥ sBp) && s.hKontrolliertZ) ||
  mehrstufigesEigentumErreichtSchwelleArt52 s.schwelle [[s.pAnHBp, s.hAnZBp]]

/-- Art. 63 Abs. 2 Satz 2: Höchstfrist für die Meldung von Änderungen zum wirtschaftlichen
    Eigentümer an das Zentralregister: **28 Kalendertage**. -/
def aenderungsMeldeFristKalendertageArt63Abs2 : Nat := 28

/-- Ist die Änderungsmeldung nach Art. 63 Abs. 2 fristgerecht? -/
def boAenderungFristgerechtArt63Abs2 (tageSeitAenderung : Nat) : Bool :=
  tageSeitAenderung ≤ aenderungsMeldeFristKalendertageArt63Abs2

/-- **Art. 63 Abs. 3–4 (Führungskräfte-Fallback / Senior Managing Officials):**
    Darf die juristische Person ersatzweise alle Angehörigen der Führungsebene melden?
    Nur nach **Ausschöpfung aller Ermittlungswege** nach Art. 51–57 (wenn kein BO ermittelbar ist
    oder erhebliche und berechtigte Zweifel bestehen) UND mit schriftlicher Begründung nach Abs. 4
    Buchst. a! -/
def fuehrungskraefteFallbackZulaessigArt63Abs4 (alleErmittlungswegeArt51Bis57Ausgeschoepft : Bool)
    (keinBoOderBerechtigteZweifel : Bool) (begruendungUndMassnahmenDokumentiert : Bool) : Bool :=
  alleErmittlungswegeArt51Bis57Ausgeschoepft &&
  keinBoOderBerechtigteZweifel &&
  begruendungUndMassnahmenDokumentiert

/-- **Auslegungslesarten zur Auflösungs-Aufbewahrungslücke in Art. 63 Abs. 6 (DE, EN und FR):**
    - `wortlautNurAbsatz4`: Der identische Wortlaut in DE („die in Absatz 4 genannten Angaben“),
      EN („paragraph 4“) und FR („paragraphe 4“) ordnet die fünfjährige Aufbewahrungspflicht nach
      Auflösung der Gesellschaft nur für die Auffangangaben (Abs. 4) an — reguläre BO-Angaben nach
      Abs. 1 fehlen!
    - `teleologischAuchAbsatz1`: Teleologische Erstreckung auf reguläre BO-Angaben nach Abs. 1
      (flankiert von der fünfjährigen Registeraufbewahrung nach Art. 10 Abs. 15 RL (EU) 2024/1640). -/
inductive LesartArt63Abs6Aufloesung where
  | wortlautNurAbsatz4
  | teleologischAuchAbsatz1
deriving DecidableEq, Repr

/-- Art der gespeicherten BO-Angaben einer aufgelösten juristischen Person. -/
inductive BoAngabenTypArt63 where
  | regulaereBoAngabenAbs1
  | auffangFuehrungskraefteAbs4
deriving DecidableEq, Repr

/-- Besteht nach Art. 63 Abs. 6 eine fünfjährige Aufbewahrungspflicht der benannten Person / des
    Liquidators nach Auflösung der Gesellschaft? -/
def aufbewahrungNachAufloesungArt63Abs6 (l : LesartArt63Abs6Aufloesung)
    (typ : BoAngabenTypArt63) (vollendeteJahreSeitAufloesung : Nat) : Bool :=
  if vollendeteJahreSeitAufloesung ≥ 5 then false
  else
    match typ with
    | .auffangFuehrungskraefteAbs4 => true
    | .regulaereBoAngabenAbs1 =>
        match l with
        | .wortlautNurAbsatz4 => false
        | .teleologischAuchAbsatz1 => true

/-- **Art. 66 (Nominees):** Erfüllt ein nomineller Anteilseigner oder nomineller Direktor seine
    Offenlegungspflichten (aktuelle Angaben zu Nominator und dessen BO gegenüber der Gesellschaft,
    Status-Offenlegung, Weiterleitung an Zentralregister und Verpflichtete)? -/
def nomineeOffenlegungKonformArt66 (identitaetNominatorUndDessenBoOffengelegt : Bool)
    (nomineeStatusOffengelegt : Bool) (anZentralregisterUebermittelt : Bool) : Bool :=
  identitaetNominatorUndDessenBoOffengelegt &&
  nomineeStatusOffengelegt &&
  anZentralregisterUebermittelt

/-! ## 2. EU-weite 10.000-EUR-Bargeldobergrenze (Art. 80) -/

/-- Art. 80 Abs. 1: Unionsweite Bargeldobergrenze für Güter und Dienstleistungen:
    **`10.000,00 EUR`** (`1_000_000` Cent, inklusiv: bis einschließlich `10.000,00 EUR` zulässig!). -/
def bargeldObergrenzeEuCentArt80 : Cent := 1_000_000

/-- Art. 80 Abs. 3 Satz 2: Mitteilungsfrist der Mitgliedstaaten für bestehende niedrigere
    nationale Bargeldobergrenzen: **10. Oktober 2024** (`20241010`) — fast 3 Jahre vor dem
    Geltungsbeginn der AMLR nach Art. 90 (`10. 7. 2027`)! -/
def mitteilungsfristAltObergrenzenArt80Abs3Datum : DatumZahl := 20241010

/-- Sachverhalt einer Barzahlungsprüfung nach Art. 80 Abs. 1–7. -/
structure BargeldZahlungsFallArt80 where
  /-- Betrag der einzelnen Barzahlung in Cent. -/
  einzelbetragCent : Cent
  /-- Gesamtbetrag bei mehreren möglicherweise verbundenen Barzahlungen in Cent. -/
  verbundeneGesamtCent : Cent
  /-- Scheint zwischen den Teilzahlungen eine Verbindung zu bestehen (`none` → ehrlich `.offen`)? -/
  verbunden : Option Bool := some false
  /-- Art. 80 Abs. 4 Buchst. a: Handeln **beide** Parteien als natürliche Personen **nicht** in
      ihrer beruflichen Eigenschaft (reines Privatgeschäft)? -/
  beideSeitenPrivatNichtBeruflich : Bool := false
  /-- Art. 80 Abs. 4 Buchst. b: Erfolgt die Zahlung oder Einlage in den Räumlichkeiten eines
      Kreditinstituts, E-Geld-Emittenten oder Zahlungsdienstleisters? -/
  inBankOderZdlRaeumlichkeiten : Bool := false
  /-- Art. 80 Abs. 2–3: Besteht eine niedrigere nationale Bargeldobergrenze (in Cent)?
      (Werte oberhalb von `10.000,00 EUR` sind unionsrechtlich nicht zulässig; wirksam ist stets
      `min 1_000_000 natLimit`.) -/
  nationaleNiedrigereObergrenzeCent : Option Cent := none
  /-- Art. 80 Abs. 7: Ist die Bargeldobergrenze wegen höherer Gewalt (Ausfall bargeldloser
      Zahlungsmittel auf nationaler Ebene) vorübergehend ausgesetzt? -/
  aussetzungHoehereGewaltAktiv : Bool := false
deriving DecidableEq, Repr

/-- Berechnet die tatsächlich geltende Bargeldobergrenze in Cent (EU-Obergrenze `10.000,00 EUR`
    oder niedrigere nationale Obergrenze nach Art. 80 Abs. 2–3). -/
def wirksameBargeldObergrenzeCentArt80 (nat : Option Cent) : Cent :=
  match nat with
  | none => bargeldObergrenzeEuCentArt80
  | some n => min bargeldObergrenzeEuCentArt80 n

/-- Prüft, ob die Barzahlung die wirksame Obergrenze streng überschreitet (`betrag > grenze`),
    ehrlich dreiwertig bei unklarer Verbindung mehrerer Vorgänge. -/
def ueberschreitetBargeldObergrenzeArt80 (f : BargeldZahlungsFallArt80) : Ergebnis :=
  let grenze := wirksameBargeldObergrenzeCentArt80 f.nationaleNiedrigereObergrenzeCent
  if f.einzelbetragCent > grenze then .ja
  else if f.verbundeneGesamtCent ≤ grenze then .nein
  else vonOption f.verbunden

/-- **Art. 80 Abs. 1–4 & 7:** Ist die Barzahlung unionsrechtlich zulässig?
    * Privat-zu-Privat (Abs. 4 Buchst. a), Bank- und ZDL-Räumlichkeiten (Abs. 4 Buchst. b) und
      vorübergehende Aussetzung wegen höherer Gewalt (Abs. 7) sind stets zulässig (`.ja`).
    * Ansonsten zulässig bis einschließlich der wirksamen Obergrenze (`≤ 10.000,00 EUR` bzw.
      niedrigere nationale Grenze), darüber verboten (`.nein`). -/
def barzahlungZulaessigArt80 (f : BargeldZahlungsFallArt80) : Ergebnis :=
  if f.beideSeitenPrivatNichtBeruflich || f.inBankOderZdlRaeumlichkeiten ||
     f.aussetzungHoehereGewaltAktiv then
    .ja
  else
    ergebnisNicht (ueberschreitetBargeldObergrenzeArt80 f)

/-- **Art. 80 Abs. 4 UAbs. 2:** Löst eine nach Abs. 4 Buchst. b zulässige Barzahlung oder
    Bareinlage in den Räumlichkeiten eines Kreditinstituts / E-Geld-Emittenten / ZDL die
    zwingende **FIU-Meldepflicht** aus (sobald sie die Obergrenze überschreitet)? -/
def barEinzahlungFiuMeldepflichtigArt80Abs4 (f : BargeldZahlungsFallArt80) : Ergebnis :=
  if !f.inBankOderZdlRaeumlichkeiten then .nein
  else ueberschreitetBargeldObergrenzeArt80 f

/-- **Art. 80 Abs. 5 (Sanktionsadressaten-Grenze):** Unterliegt eine am Verstoß beteiligte Person
    den nationalen Sanktionen nach Art. 80 Abs. 5? Nur wenn sie **in ihrer beruflichen
    Eigenschaft** gehandelt hat (nicht der privat handelnde Verbraucher!). -/
def sanktionierbarNachArt80Abs5 (verstossGegenObergrenze : Bool)
    (handeltInBeruflicherEigenschaft : Bool) : Bool :=
  verstossGegenObergrenze && handeltInBeruflicherEigenschaft

/-! ## 3. Verbot anonymer Konten, Krypto-Konten, Privacy Coins & Inhaberaktien (Art. 79) -/

/-- **Sprachfassungs-Lesarten zu Art. 79 Abs. 1 UAbs. 1 (Verschleierungsschwelle):**
    - `enFrUndErwg160`: Maßgebliche EN-Fassung („increased obfuscation“), FR („opacification
      accrue“) und ErwG 160 DE („verstärkte Verschleierung“) — bereits jede *verstärkte*
      Verschleierung von Transaktionen ist verboten.
    - `deNormtextHohesMass`: Engerer Wortlaut des deutschen Normtexts („in hohem Maß zu
      verschleiern“) — erfasst erst hochgradige Verschleierung, nicht bloß moderat erhöhte
      Verschleierung ohne vollständige Anonymisierung. -/
inductive LesartArt79Abs1Verschleierung where
  | enFrUndErwg160
  | deNormtextHohesMass
deriving DecidableEq, Repr

/-- Art des Kontos, Instruments oder Kryptowerts zur Prüfung nach Art. 79 Abs. 1 & ErwG 160. -/
inductive KontoOderKryptoTypArt79 where
  /-- Standardkonto mit identifiziertem Inhaber ohne Anonymisierungs- oder Verschleierungsfunktion. -/
  | regulaeresIdentifiziertesKonto
  /-- Anonymes Bank- oder Zahlungskonto, anonymes Sparbuch oder anonymes Schließfach. -/
  | anonymesBankSparOderSchliessfach
  /-- Anonymes Kryptowertekonto bei einem CASP. -/
  | anonymesKryptowertekonto
  /-- Kryptowertekonto mit anonymitätsverstärkenden Kryptowährungen nach Art. 2 Abs. 1 Nr. 25
      (entweder systematische oder optionale eingebaute Anonymisierung!). -/
  | kontoMitPrivacyCoin (systematisch : Bool)
  /-- Konto mit moderat erhöhter, aber nicht hochgradiger Transaktionsverschleierung (testet die
      Sprachdivergenz DE „in hohem Maß“ vs. EN/FR „increased obfuscation“!). -/
  | kontoMitVerstaerkterAberNichtHochgradigerVerschleierung
  /-- Selbst gehostete Krypto-Geldbörse (Hardware/Software ohne Zugriff/Kontrolle eines CASP):
      nach ErwG 160 **nicht** vom Art.-79-Verbot erfasst! -/
  | selbstGehosteteWalletOhneCaspKontrolle
deriving DecidableEq, Repr

/-- **Art. 79 Abs. 1 UAbs. 1 & Art. 2 Abs. 1 Nr. 25:** Ist das Führen dieses Kontos bzw. Instruments
    für Kreditinstitute, Finanzinstitute oder CASP **verboten**? -/
def kontoFuehrungVerbotenArt79Abs1 (l : LesartArt79Abs1Verschleierung)
    (istKreditFinanzOderCasp : Bool) (typ : KontoOderKryptoTypArt79) : Bool :=
  if !istKreditFinanzOderCasp then false
  else
    match typ with
    | .regulaeresIdentifiziertesKonto => false
    | .selbstGehosteteWalletOhneCaspKontrolle => false
    | .anonymesBankSparOderSchliessfach => true
    | .anonymesKryptowertekonto => true
    | .kontoMitPrivacyCoin _ => true
    | .kontoMitVerstaerkterAberNichtHochgradigerVerschleierung =>
        match l with
        | .enFrUndErwg160 => true
        | .deNormtextHohesMass => false

/-- **Art. 79 Abs. 1 UAbs. 2:** Darf ein bestehendes anonymes Konto/Sparbuch/Schließfach/Kryptokonto
    genutzt werden? Nur nachdem zuvor Sorgfaltsmaßnahmen gegenüber Kunden (CDD) durchgeführt wurden! -/
def nutzungBestehendesAnonymesKontoZulaessigArt79Abs1 (cddVorNutzungDurchgefuehrt : Bool) : Bool :=
  cddVorNutzungDurchgefuehrt

/-- **Art. 79 Abs. 3 (Inhaberaktien):** Status nicht börsennotierter, nicht intermediär verwahrter
    Inhaberaktien nach dem `10. 7. 2029` (Aussetzung der Stimm- und Ausschüttungsrechte) bzw.
    nach dem `10. 7. 2030` (automatische Löschung und Kapitalherabsetzung). -/
def inhaberaktienAussetzungDatumArt79Abs3 : DatumZahl := 20290710
def inhaberaktienLoeschungDatumArt79Abs3 : DatumZahl := 20300710

inductive InhaberaktienStatusArt79Abs3 where
  | zulaessigBoersennotiertOderIntermediaer
  | umgewandeltImmobilisiertOderHinterlegt
  | uebergangsfristBis20290710
  | stimmUndAusschuettungsrechteAusgesetzt
  | geloeschtKapitalherabsetzung
deriving DecidableEq, Repr

/-- Bestimmt den Rechtsstatus bestehender Inhaberaktien am Stichtag `datum` nach Art. 79 Abs. 3. -/
def statusInhaberaktienArt79Abs3 (boersennotiertOderIntermediaer : Bool)
    (umgewandeltImmobilisiertOderHinterlegt : Bool) (datum : DatumZahl) :
    InhaberaktienStatusArt79Abs3 :=
  if boersennotiertOderIntermediaer then .zulaessigBoersennotiertOderIntermediaer
  else if umgewandeltImmobilisiertOderHinterlegt then .umgewandeltImmobilisiertOderHinterlegt
  else if datum ≤ inhaberaktienAussetzungDatumArt79Abs3 then .uebergangsfristBis20290710
  else if datum ≤ inhaberaktienLoeschungDatumArt79Abs3 then .stimmUndAusschuettungsrechteAusgesetzt
  else .geloeschtKapitalherabsetzung

/-! ## 4. FIU-Meldung, Stillhaltepflicht, Tipping-off, Art. 74 & Aufbewahrung (Art. 69–77) -/

/-- Art. 69 Abs. 1 UAbs. 3: Regel-Beantwortungsfrist für Auskunftsersuchen der FIU: **5 Arbeitstage**. -/
def fiuAuskunftsRegelfristArbeitstageArt69 : Nat := 5

/-- Art. 71 Abs. 1 Satz 2: Stillhaltefrist nach Verdachtsmeldung, nach deren Ablauf ohne
    gegenteilige FIU-Anweisung nach Risikobewertung durchgeführt werden darf: **3 Arbeitstage**. -/
def stillhalteFristArbeitstageArt71 : Nat := 3

/-- **Art. 69 & Art. 70 Abs. 2:** Besteht eine Pflicht zur Verdachtsmeldung an die FIU?
    * Unabhängig vom Betrag (inkl. Versuch und CDD-Unmöglichkeit nach Art. 69 Abs. 1 UAbs. 2).
    * Befreiung für Rechts- und Steuerberufe nach Art. 70 Abs. 2 UAbs. 1 nur bei
      Rechtslagenbeurteilung oder Prozessvertretung ohne eigene Beteiligung/Missbrauch (UAbs. 2)
      und ohne abweichende nationale Risikoklausel (Abs. 3). -/
def fiuVerdachtsmeldePflichtArt69_70 (verdachtOderKenntnisOderBerechtigterGrund : Bool)
    (istPrivilegierterRechtsSteuerBerufMandatskontext : Bool)
    (beteiligungOderMissbrauchArt70Abs2UAbs2 : Bool)
    (nationaleAusnahmeAufhebungArt70Abs3 : Bool) : Bool :=
  if !verdachtOderKenntnisOderBerechtigterGrund then false
  else if istPrivilegierterRechtsSteuerBerufMandatskontext &&
      !beteiligungOderMissbrauchArt70Abs2UAbs2 &&
      !nationaleAusnahmeAufhebungArt70Abs3 then false
  else true

/-- **Art. 71 Abs. 1–2 (Stillhaltepflicht):** Darf eine verdächtige Transaktion durchgeführt werden?
    * Vor Meldung: nur wenn Absehen unmöglich ist oder die Strafverfolgung vereiteln würde
      (dann unmittelbare Nachmeldung nach Abs. 2!).
    * Nach Meldung: nicht bei gegenteiliger FIU-Anweisung; ansonsten nach Ablauf von `3`
      Arbeitstagen (und durchgeführter Risikobewertung) oder bei ausdrücklicher FIU-Freigabe. -/
def durchfuehrungVerdaechtigerTransaktionZulaessigArt71 (absehenUnmoeglichOderVereiteltVerfolgung : Bool)
    (meldungUebermittelt : Bool) (gegenteiligeFiuAnweisung : Bool)
    (ausdruecklicheFiuFreigabe : Bool) (arbeitstageSeitMeldung : Nat)
    (risikoBewertet : Bool) : Bool :=
  if absehenUnmoeglichOderVereiteltVerfolgung then true
  else if !meldungUebermittelt || gegenteiligeFiuAnweisung then false
  else ausdruecklicheFiuFreigabe || (arbeitstageSeitMeldung ≥ stillhalteFristArbeitstageArt71 && risikoBewertet)

/-- Kategorien möglicher Informationsweitergaben zur Prüfung des Tipping-off-Verbots (Art. 73). -/
inductive WeitergabeEmpfaengerArt73 where
  /-- Betroffener Kunde oder unbeteiligter Dritter → streng verboten (Art. 73 Abs. 1)! -/
  | kundeOderUnbeteiligterDritter
  /-- Aufsichtsbehörde, Selbstverwaltungseinrichtung oder Strafverfolgung (Art. 73 Abs. 2) → erlaubt. -/
  | behoerdeOderStrafverfolgungAbs2
  /-- Gruppeninterne Weitergabe bei uneingeschränkter Gruppen-Compliance (Art. 73 Abs. 3) → erlaubt. -/
  | gruppeMitComplianceAbs3 (gruppeComplianceErfuellt : Bool)
  /-- Gemeinsame Struktur / Netzwerk von Rechts- oder Steuerberufen (Art. 73 Abs. 4) → erlaubt. -/
  | berufsnetzwerkArt3Nr3abAbs4
  /-- Zwei Verpflichtete derselben Transaktion mit Berufsgeheimnis & Datenschutz (Art. 73 Abs. 5). -/
  | selberFallZweiVerpflichteteAbs5 (berufsgeheimnisUndDatenschutzErfuellt : Bool)
  /-- Bemühen eines Rechts- oder Steuerberufs, Mandanten von rechtswidriger Handlung abzuhalten (Abs. 6). -/
  | abhaltenVonRechtswidrigerHandlungAbs6
deriving DecidableEq, Repr

/-- **Art. 73 Abs. 1–6 (Tipping-off-Verbot):** Ist die Weitergabe der Information über eine
    Bewertung, Verdachtsmeldung oder Analyse zulässig? -/
def informationsweitergabeZulaessigArt73 : WeitergabeEmpfaengerArt73 → Bool
  | .kundeOderUnbeteiligterDritter => false
  | .behoerdeOderStrafverfolgungAbs2 => true
  | .gruppeMitComplianceAbs3 ok => ok
  | .berufsnetzwerkArt3Nr3abAbs4 => true
  | .selberFallZweiVerpflichteteAbs5 ok => ok
  | .abhaltenVonRechtswidrigerHandlungAbs6 => true

/-- **Art. 74 Abs. 1 (Schwellenwertbasierte Meldung bestimmter hochwertiger Güter):**
    Schwellenwerte **`≥ 250.000,00 EUR`** (Kraftfahrzeuge) bzw. **`≥ 7.500.000,00 EUR`**
    (Wasser- und Luftfahrzeuge) — man beachte die **`≥`-vs.-`>`-Asymmetrie** gegenüber Anhang IV! -/
def meldeSchwelleArt74Cent : HochwertigesGutKategorie → Option Cent
  | .kraftfahrzeug => some 25_000_000
  | .wasserfahrzeug => some 750_000_000
  | .luftfahrzeug => some 750_000_000
  | .schmuckGoldSilber | .uhren => none

/-- Löst der Verkauf eines hochwertigen Guts die schwellenwertbasierte FIU-Meldepflicht nach
    Art. 74 Abs. 1 aus (nur bei nichtgewerblichem Erwerb und Preis **`≥`** Art.-74-Schwelle)? -/
def luxusgutMeldepflichtArt74Abs1 (istHaendlerHochwertigerGueter : Bool)
    (gut : HochwertigesGutKategorie) (preisCent : Cent) (erwerbNichtgewerblich : Bool) : Bool :=
  if !istHaendlerHochwertigerGueter || !erwerbNichtgewerblich then false
  else
    match meldeSchwelleArt74Cent gut with
    | none => false
    | some s => preisCent ≥ s

/-- **Sprachfassungs-Lesarten zu Art. 74 Abs. 2 (DE „Verkauf“ vs. EN „purchase“ / FR „achat“):**
    Betrifft Bankdienstleistungen im Zusammenhang mit einem Luxusgut, die keine unmittelbare
    Eigentumsübertragung darstellen (z. B. reine Käuferfinanzierung vs. Verkäuferberatung). -/
inductive LesartArt74Abs2Bankdienstleistung where
  | enFrKaufUndEigentumsuebertragung
  | deVerkaufUndEigentumsuebertragung
deriving DecidableEq, Repr

inductive BankDienstleistungTypArt74Abs2 where
  | reineKaeuferFinanzierungOhneEigentumsuebertragung
  | reineVerkaeuferBegleitungOhneEigentumsuebertragung
  | eigentumsuebertragung
deriving DecidableEq, Repr

/-- Erfasst Art. 74 Abs. 2 die Bankdienstleistung wörtlich unter der jeweiligen Sprachfassung? -/
def bankMeldepflichtWortlautArt74Abs2 (l : LesartArt74Abs2Bankdienstleistung) :
    BankDienstleistungTypArt74Abs2 → Bool
  | .eigentumsuebertragung => true
  | .reineKaeuferFinanzierungOhneEigentumsuebertragung =>
      match l with
      | .enFrKaufUndEigentumsuebertragung => true
      | .deVerkaufUndEigentumsuebertragung => false
  | .reineVerkaeuferBegleitungOhneEigentumsuebertragung =>
      match l with
      | .enFrKaufUndEigentumsuebertragung => false
      | .deVerkaufUndEigentumsuebertragung => true

/-- Verarbeitungszweck nach Art. 76 Abs. 4 (absolutes Verbot kommerzieller Weiterverarbeitung!). -/
inductive VerarbeitungsZweckAmlrArt76 where
  | amlCftVerhinderung
  | kommerziellerZweck
  | sonstigerUnvereinbarerZweck
  | vereinbarkeitUngeklaert
deriving DecidableEq, Repr

/-- **Art. 76 Abs. 4:** Ist die Datenverarbeitung auf Grundlage der AMLR zweckgebunden zulässig? -/
def verarbeitungZulaessigArt76Abs4 : VerarbeitungsZweckAmlrArt76 → Ergebnis
  | .amlCftVerhinderung => .ja
  | .kommerziellerZweck | .sonstigerUnvereinbarerZweck => .nein
  | .vereinbarkeitUngeklaert => .offen

/-- **Art. 76 Abs. 5:** Ist eine automatisierte Entscheidung (inkl. Profiling oder KI-System)
    zulässig? Erfordert Datenbeschränkung auf Kapitel III, sinnvolles menschliches Eingreifen
    und Erklärungs- sowie Anfechtungsrecht (außer bei Zusammenhang mit einer Art.-69-Meldung). -/
def automatisierteEntscheidungZulaessigArt76Abs5 (nurKapitelIIIDaten : Bool)
    (sinnvollesMenschlichesEingreifen : Bool) (imZusammenhangMitArt69Meldung : Bool)
    (erklaerungUndAnfechtungMoeglich : Bool) : Bool :=
  nurKapitelIIIDaten &&
  sinnvollesMenschlichesEingreifen &&
  (imZusammenhangMitArt69Meldung || erklaerungUndAnfechtungMoeglich)

/-- Aufbewahrungsfristen nach **Art. 77 Abs. 3**: `5` Jahre Pflichtfrist + höchstens `5` Jahre
    Einzelfallverlängerung auf Verlangen zuständiger Behörden = **`10` Jahre** Obergrenze. -/
def aufbewahrungRegelfristJahreArt77 : Nat := 5
def aufbewahrungEinzelfallVerlaengerungMaxJahreArt77 : Nat := 5
def aufbewahrungHoechstfristJahreArt77 : Nat :=
  aufbewahrungRegelfristJahreArt77 + aufbewahrungEinzelfallVerlaengerungMaxJahreArt77

/-- Sachverhalt zur Aufbewahrungsprüfung nach Art. 77 Abs. 3. -/
structure AufbewahrungsFallArt77 where
  /-- Vollständig verstrichene Jahre seit Ende der Geschäftsbeziehung, Ausführung der gelegentlichen
      Transaktion oder Verweigerung der Aufnahme/Ausführung (`0..4` = Pflichtfrist, `5..9` =
      mögliche Einzelfallverlängerung, `≥ 10` = AMLR-Höchstfrist abgelaufen). -/
  vollendeteJahre : Nat
  /-- Dauer einer von der zuständigen Behörde **von Fall zu Fall** verlangten Verlängerung in Jahren
      (`0` = kein Verlängerungsverlangen; unionsrechtlich gedeckelt auf höchstens `5` Jahre). -/
  behoerdlicheEinzelfallVerlaengerungJahre : Nat
  /-- Ist die weitere Aufbewahrung für AML/CFT-Verhinderung, -Aufdeckung, -Ermittlung oder
      -Verfolgung erforderlich (`none` → `.offen`)? -/
  verlaengerungErforderlich : Option Bool
deriving DecidableEq, Repr

/-- **Art. 77 Abs. 3:** Trägt die AMLR die Aufbewahrung der Unterlagen nach `vollendeteJahre` noch? -/
def aufbewahrungAufAmlrGestuetztArt77 (f : AufbewahrungsFallArt77) : Ergebnis :=
  if f.vollendeteJahre < aufbewahrungRegelfristJahreArt77 then
    .ja
  else if f.vollendeteJahre ≥ aufbewahrungHoechstfristJahreArt77 then
    .nein
  else if f.vollendeteJahre ≥ aufbewahrungRegelfristJahreArt77 +
      min f.behoerdlicheEinzelfallVerlaengerungJahre
        aufbewahrungEinzelfallVerlaengerungMaxJahreArt77 then
    .nein
  else
    vonOption f.verlaengerungErforderlich

/-- **Art. 77 Abs. 3 UAbs. 1 Satz 2:** Löschungspflicht nach Ablauf der AMLR-Frist vorbehaltlich
    anderer Unions- oder nationaler Aufbewahrungsfristen im Einklang mit der DSGVO. -/
def loeschungspflichtArt77Abs3 (f : AufbewahrungsFallArt77)
    (anderweitigeDsgvoKonformeRechtsgrundlage : Option Bool) : Ergebnis :=
  match aufbewahrungAufAmlrGestuetztArt77 f with
  | .ja => .nein
  | .nein =>
      match anderweitigeDsgvoKonformeRechtsgrundlage with
      | some false => .ja
      | some true => .nein
      | none => .offen
  | .offen =>
      match anderweitigeDsgvoKonformeRechtsgrundlage with
      | some true => .nein
      | _ => .offen

/-! ## 5. Formale Beweise, Schwellen-Kanten & Systembefunde -/

/-- **Beidseitige Kanten des wirtschaftlichen Eigentums (Art. 52 Abs. 1 & 2, Art. 53 Abs. 2c):**
    * Standard `25,00 %`: `24,99 %` (`2499` Bp) = `false` vs. `25,00 %` (`2500` Bp) = `true`
      (scharfe Absenkung gegenüber AMLD4 `> 25 %`!).
    * Hochrisiko-Kategorie `15,00 %`: `14,99 %` = `false` vs. `15,00 %` = `true`; delegierte
      Schwelle `15,00 %` regelkonform vs. `15,01 %` ohne Ausnahme unzulässig.
    * Mehrstufige Kettensumme: `15 %` direkt + `40 % × 25 % = 10 %` indirekt = exakt `25,00 %` → `true`! -/
theorem art52_eigentumsschwellen_und_ketten_kanten :
    istDirekteEigentumsbeteiligungArt52 .standard25Prozent 2_499 = false ∧
    istDirekteEigentumsbeteiligungArt52 .standard25Prozent 2_500 = true ∧
    istDirekteEigentumsbeteiligungArt52 (.hochrisikoKategorie 1_500) 1_499 = false ∧
    istDirekteEigentumsbeteiligungArt52 (.hochrisikoKategorie 1_500) 1_500 = true ∧
    delegierterSchwellenwertKonformArt52Abs2 1_500 false = true ∧
    delegierterSchwellenwertKonformArt52Abs2 1_501 false = false ∧
    delegierterSchwellenwertKonformArt52Abs2 2_499 true = true ∧
    delegierterSchwellenwertKonformArt52Abs2 2_500 true = false ∧
    mehrstufigesEigentumErreichtSchwelleArt52 .standard25Prozent [[1_500], [4_000, 2_500]] = true ∧
    mehrstufigesEigentumErreichtSchwelleArt52 .standard25Prozent [[1_499], [4_000, 2_500]] = false ∧
    hatKontrolleDurchEigentumArt53Abs2c 50 100 = false ∧
    hatKontrolleDurchEigentumArt53Abs2c 51 100 = true := by
  decide

/-- **Nicht-Monotonie mehrstufiger Beteiligungsstrukturen (Art. 52 Abs. 1 vs. Art. 54):**
    * Fall A (`49 % → 49 %`, keine Kontrolle auf irgendeiner Ebene): wirtschaftlicher Anteil
      `24,01 %` → **kein** wirtschaftlicher Eigentümer (`false`).
    * Fall B (`25 % → 51 %`, Zwischenholding kontrolliert Zielgesellschaft): wirtschaftlicher Anteil
      nur `12,75 %` (weniger als die Hälfte von Fall A!), aber nach **Art. 54 Buchst. b**
      **wirtschaftlicher Eigentümer** (`true`)!
    * Fall C (`51 % → 25 %`, Person kontrolliert Zwischenholding): ebenfalls nur `12,75 %`, aber
      nach **Art. 54 Buchst. a** **wirtschaftlicher Eigentümer** (`true`)! -/
theorem wirtschaftliches_eigentum_art54_vs_art52_nicht_monoton :
    istWirtschaftlicherEigentuemerZweistufig
      { pAnHBp := 4_900, pKontrolliertH := false, hAnZBp := 4_900, hKontrolliertZ := false } = false ∧
    istWirtschaftlicherEigentuemerZweistufig
      { pAnHBp := 2_500, pKontrolliertH := false, hAnZBp := 5_100, hKontrolliertZ := true } = true ∧
    istWirtschaftlicherEigentuemerZweistufig
      { pAnHBp := 5_100, pKontrolliertH := true, hAnZBp := 2_500, hKontrolliertZ := false } = true := by
  decide

/-- **Beidseitige Cent-Kante der EU-Bargeldobergrenze (Art. 80):**
    * `10.000,00 EUR` (`1_000_000` Cent) zulässig (`.ja`) vs. `10.000,01 EUR` (`1_000_001` Cent)
      verboten (`.nein`).
    * Privat-zu-Privat (`Art. 80 Abs. 4 Buchst. a`): auch `50.000,00 EUR` zulässig (`.ja`).
    * Bank- oder ZDL-Schalter (`Art. 80 Abs. 4 Buchst. b`): `10.000,01 EUR` zulässig (`.ja`),
      löst aber zwingend FIU-Meldepflicht aus (`Art. 80 Abs. 4 UAbs. 2`: `.ja`), während
      `10.000,00 EUR` am Bankschalter nicht nach Art. 80 Abs. 4 meldepflichtig ist (`.nein`).
    * Niedrigere nationale Grenze (`3.000,00 EUR`): `3.000,00 EUR` zulässig vs. `3.000,01 EUR`
      verboten (Art. 80 Abs. 2–3). -/
theorem art80_bargeldobergrenze_alle_kanten :
    barzahlungZulaessigArt80
      { einzelbetragCent := 1_000_000, verbundeneGesamtCent := 1_000_000 } = .ja ∧
    barzahlungZulaessigArt80
      { einzelbetragCent := 1_000_001, verbundeneGesamtCent := 1_000_001 } = .nein ∧
    barzahlungZulaessigArt80
      { einzelbetragCent := 5_000_000, verbundeneGesamtCent := 5_000_000,
        beideSeitenPrivatNichtBeruflich := true } = .ja ∧
    barzahlungZulaessigArt80
      { einzelbetragCent := 1_000_001, verbundeneGesamtCent := 1_000_001,
        inBankOderZdlRaeumlichkeiten := true } = .ja ∧
    barEinzahlungFiuMeldepflichtigArt80Abs4
      { einzelbetragCent := 1_000_000, verbundeneGesamtCent := 1_000_000,
        inBankOderZdlRaeumlichkeiten := true } = .nein ∧
    barEinzahlungFiuMeldepflichtigArt80Abs4
      { einzelbetragCent := 1_000_001, verbundeneGesamtCent := 1_000_001,
        inBankOderZdlRaeumlichkeiten := true } = .ja ∧
    barzahlungZulaessigArt80
      { einzelbetragCent := 300_000, verbundeneGesamtCent := 300_000,
        nationaleNiedrigereObergrenzeCent := some 300_000 } = .ja ∧
    barzahlungZulaessigArt80
      { einzelbetragCent := 300_001, verbundeneGesamtCent := 300_001,
        nationaleNiedrigereObergrenzeCent := some 300_000 } = .nein ∧
    sanktionierbarNachArt80Abs5 true true = true ∧
    sanktionierbarNachArt80Abs5 true false = false := by
  decide

/-- **Art. 79 Verbot anonymer Konten, Privacy Coins (systematisch & optional) & Sprachdivergenz:**
    * Anonyme Bank- und Kryptokonten und sowohl systematische als auch optionale Privacy Coins sind
      für CASP/Institute unter beiden Lesarten verboten.
    * Selbst gehostete Geldbörsen ohne CASP-Kontrolle sind nach ErwG 160 nicht verboten.
    * Bei moderat erhöhter Verschleierung divergieren EN/FR/ErwG 160 (`true`) und DE-Normtext (`false`). -/
theorem art79_anonymitaetsverbot_privacy_coins_und_sprachdivergenz :
    kontoFuehrungVerbotenArt79Abs1 .enFrUndErwg160 true .anonymesKryptowertekonto = true ∧
    kontoFuehrungVerbotenArt79Abs1 .enFrUndErwg160 true (.kontoMitPrivacyCoin true) = true ∧
    kontoFuehrungVerbotenArt79Abs1 .enFrUndErwg160 true (.kontoMitPrivacyCoin false) = true ∧
    kontoFuehrungVerbotenArt79Abs1 .enFrUndErwg160 true .selbstGehosteteWalletOhneCaspKontrolle = false ∧
    kontoFuehrungVerbotenArt79Abs1 .enFrUndErwg160 true
      .kontoMitVerstaerkterAberNichtHochgradigerVerschleierung = true ∧
    kontoFuehrungVerbotenArt79Abs1 .deNormtextHohesMass true
      .kontoMitVerstaerkterAberNichtHochgradigerVerschleierung = false ∧
    statusInhaberaktienArt79Abs3 false false 20290710 = .uebergangsfristBis20290710 ∧
    statusInhaberaktienArt79Abs3 false false 20290711 = .stimmUndAusschuettungsrechteAusgesetzt ∧
    statusInhaberaktienArt79Abs3 false false 20300711 = .geloeschtKapitalherabsetzung := by
  decide

/-- **Schwellen-Asymmetrie Art. 74 Abs. 1 (`≥`) vs. Anhang IV (`>`) & Sprachdivergenz Art. 74 Abs. 2:**
    * Ein Kraftfahrzeug für exakt **`250.000,00 EUR`** fällt **nicht** unter Anhang IV (`> 250.000`),
      löst aber für einen Händler hochwertiger Güter bei nichtgewerblichem Erwerb bereits die
      FIU-Meldepflicht des Art. 74 Abs. 1 Buchst. a (`≥ 250.000`) aus! Ebenso exakt `7.500.000,00 EUR`
      für Wasser- und Luftfahrzeuge.
    * Bei reiner Käuferfinanzierung ohne Eigentumsübertragung divergieren DE („Verkauf“) und
      EN/FR („purchase“ / „achat“) in Art. 74 Abs. 2! -/
theorem art74_vs_anhangIV_schwellenasymmetrie_und_sprachdivergenz :
    istHochwertigesGutAnhangIV .kraftfahrzeug 25_000_000 = false ∧
    luxusgutMeldepflichtArt74Abs1 true .kraftfahrzeug 25_000_000 true = true ∧
    luxusgutMeldepflichtArt74Abs1 true .kraftfahrzeug 25_000_000 false = false ∧
    istHochwertigesGutAnhangIV .wasserfahrzeug 750_000_000 = false ∧
    luxusgutMeldepflichtArt74Abs1 true .wasserfahrzeug 750_000_000 true = true ∧
    bankMeldepflichtWortlautArt74Abs2 .enFrKaufUndEigentumsuebertragung
      .reineKaeuferFinanzierungOhneEigentumsuebertragung = true ∧
    bankMeldepflichtWortlautArt74Abs2 .deVerkaufUndEigentumsuebertragung
      .reineKaeuferFinanzierungOhneEigentumsuebertragung = false := by
  decide

/-- **Auflösungs-Aufbewahrungslücke Art. 63 Abs. 6 & Fristkanten Art. 63, 71, 73, 77:**
    * Unter dem Wortlaut von Art. 63 Abs. 6 (DE/EN/FR) sind reguläre BO-Angaben (Abs. 1) nach
      Auflösung nicht erfasst, wohl aber Auffangangaben zu Führungskräften (Abs. 4).
    * Art. 63 Abs. 2: `28` vs. `29` Kalendertage; Art. 71 Abs. 1: `2` vs. `3` Arbeitstage.
    * Art. 77 Abs. 3: `5 + 5 = 10` Jahre Aufbewahrungsgrenze (`4`, `5`, `9`, `10` Jahre). -/
theorem art63_71_73_77_kanten_und_aufloesungsluecke :
    aufbewahrungNachAufloesungArt63Abs6 .wortlautNurAbsatz4 .regulaereBoAngabenAbs1 1 = false ∧
    aufbewahrungNachAufloesungArt63Abs6 .wortlautNurAbsatz4 .auffangFuehrungskraefteAbs4 1 = true ∧
    aufbewahrungNachAufloesungArt63Abs6 .teleologischAuchAbsatz1 .regulaereBoAngabenAbs1 1 = true ∧
    boAenderungFristgerechtArt63Abs2 28 = true ∧
    boAenderungFristgerechtArt63Abs2 29 = false ∧
    durchfuehrungVerdaechtigerTransaktionZulaessigArt71 false true false false 2 true = false ∧
    durchfuehrungVerdaechtigerTransaktionZulaessigArt71 false true false false 3 true = true ∧
    informationsweitergabeZulaessigArt73 .kundeOderUnbeteiligterDritter = false ∧
    informationsweitergabeZulaessigArt73 .behoerdeOderStrafverfolgungAbs2 = true ∧
    aufbewahrungAufAmlrGestuetztArt77
      { vollendeteJahre := 4, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } = .ja ∧
    aufbewahrungAufAmlrGestuetztArt77
      { vollendeteJahre := 5, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some true } = .nein ∧
    aufbewahrungAufAmlrGestuetztArt77
      { vollendeteJahre := 9, behoerdlicheEinzelfallVerlaengerungJahre := 5,
        verlaengerungErforderlich := some true } = .ja ∧
    aufbewahrungAufAmlrGestuetztArt77
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 8,
        verlaengerungErforderlich := some true } = .nein := by
  decide

end EuLawLean.AMLR
