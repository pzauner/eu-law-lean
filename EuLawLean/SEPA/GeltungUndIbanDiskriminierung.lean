import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Geoblocking.ZahlungUndPassivverkauf

/-!
# SEPA-Verordnung: Geltungsbereich, Erreichbarkeit, Interoperabilität, Anhang, IBAN-Diskriminierungsverbot und Übergangsbestimmungen (Art. 1–5, 6–9, 16 und Anhang VO (EU) Nr. 260/2012)

Fassung: Konsolidierte Fassung vom 8. 4. 2024 (`02012R0260-20240408`, Revision `002.004`,
einschließlich der Änderungen durch VO (EU) Nr. 248/2014 und VO (EU) 2024/886 sowie der
Berichtigung ABl. L 2025/90579 vom 7. 7. 2025 [`32024R0886R(03)`]) der Verordnung (EU)
Nr. 260/2012 des Europäischen Parlaments und des Rates vom 14. März 2012 zur Festlegung der
technischen Vorschriften und der Geschäftsanforderungen für Überweisungen und Lastschriften in
Euro und zur Änderung der Verordnung (EG) Nr. 924/2009; ergänzend Erstfassung ABl. L 94 vom
30. 3. 2012, S. 22 (`32012R0260`) ausschließlich für Erwägungsgründe (ErwG 6, 9, 13, 24).

Modelliert:
* **Art. 1 Abs. 1–3 und Art. 2 (Anwendungsbereich, Ausnahmen und Begriffsbestimmungen):**
  - Auf Euro lautende Überweisungen (inkl. Echtzeitüberweisungen, Art. 2 Nr. 1a) und Lastschriften
    innerhalb der Union, sofern entweder beide Zahlungsdienstleister (ZDL) oder der einzige
    beteiligte ZDL im Unionsgebiet ansässig ist (Art. 1 Abs. 1).
  - Ausnahmekatalog des Art. 1 Abs. 2 Buchst. a–f einschließlich der vier Rückausnahmen:
    Großbetrags-Lastschriften ohne ausdrückliches Verlangen des Zahlers (Buchst. b), Zahlungskarten
    bzw. IT- oder Telekommunikationsgeräte bzw. E-Geld, sofern sie direkt zu einer BBAN- oder IBAN-Überweisung
    oder -Lastschrift führen (Buchst. c, d, f).
  - Beschränkung bei Zahlverfahren mit optionalen Zusatzmerkmalen auf die zugrunde liegende
    Überweisung oder Lastschrift (Art. 1 Abs. 3).
* **Art. 3 (Erreichbarkeit):**
  - Überweisungen (Abs. 1): Ein für Inlandsüberweisungen erreichbarer Empfänger-ZDL muss nach einem
    unionsweiten Zahlverfahren auch für Überweisungen über jeden in einem Mitgliedstaat ansässigen
    ZDL erreichbar sein.
  - Lastschriften (Abs. 2–3): Spiegelbildliche Erreichbarkeitspflicht des Zahler-ZDL — jedoch nach
    **Art. 3 Abs. 3** ausdrücklich **nur** für Lastschriften, die für **Verbraucher als Zahler**
    nach dem Zahlverfahren verfügbar sind (Ausnahme für reine B2B- bzw. Firmenlastschriften).
* **Art. 4 (Interoperabilität):**
  - Gleichbehandlung inländischer und grenzüberschreitender Überweisungen/Lastschriften und
    Mehrheitskriterium für Zahlverfahren (Abs. 1, inkl. B2B-Sonderregel in UAbs. 2), technische
    Interoperabilität von Massenzahlungssystemen (Abs. 2) sowie befristete Ausnahme für neue
    Massenzahlverfahren mit Teilnehmern in mindestens **8 Mitgliedstaaten** für höchstens
    **3 Jahre** (Abs. 4; zweiseitige Grenzen `7` vs. `8` Mitgliedstaaten und `3` vs. `4` Jahre).
* **Art. 5, Art. 8 und Anhang Nr. 1 (Technische Anforderungen, Betragsgrenzen, R-Transaktionen):**
  - IBAN-Pflicht (Art. 5 Abs. 1 Buchst. a, c; Anhang Nr. 1 Buchst. a), ISO 20022 XML bei
    Bündelübermittlung für Nutzer, die weder Verbraucher noch Kleinstunternehmen sind (Art. 5
    Abs. 1 Buchst. d; Anhang Nr. 1 Buchst. b), BIC-Aufforderungsverbot nach dem 1. 2. 2014
    (Inland) bzw. 1. 2. 2016 (grenzüberschreitend) (Art. 5 Abs. 7).
  - Schutzrechte des Zahlers bei Lastschriften nach Art. 5 Abs. 3 Buchst. d (Betrags- und Periodizitäts-
    grenze, Mandatsprüfung, Sperr- und Positivlisten) mit B2B-Ausnahme (UAbs. 2), wenn weder Zahler
    noch Zahlungsempfänger ein Verbraucher ist.
  - Verbot multilateraler Interbankenentgelte (MIF) pro Lastschrift mit kostenbasierter Ausnahme
    für R-Transaktionen (Art. 8 Abs. 1–2).
  - **Anhang Nr. 1 Buchst. c, f, g:** Verwendungszweck mindestens **140 Zeichen** (vorbehaltlich
    gerätetechnischer Beschränkungen); Verbot von Mindestbeträgen bei fehlender Pflicht für
    Nullbeträge (`0` Cent vs. `≥ 1` Cent); Höchstgrenze der Ausführungspflicht bei
    **999 999 999,99 EUR** (`99_999_999_999` Cent vs. `100_000_000_000` Cent).
* **Art. 9 Abs. 1–2 (IBAN-Diskriminierungsverbot) und Cross-Act-Brücke zu `EuLawLean.Geoblocking`:**
  - Verbot für Zahler (Abs. 1) und Zahlungsempfänger (Abs. 2), den Mitgliedstaat des
    Zahlungskontos vorzugeben, sofern das Konto innerhalb der Union liegt und nach Art. 3 erreichbar
    ist — mit expliziter Modellierung mittelbarer Wohnsitzerfordernisse bei SEPA-Lastschriften
    nach **EuGH, Urteil vom 5. 9. 2019, Rs. C-28/18 (*VKI / Deutsche Bahn*)**
    (`mittelbareVorgabeWohnsitz`, `LesartArt9Wohnsitzklausel`) sowie der Auslegungsfrage bei
    reinen B2B-Lastschriften im Zusammenspiel mit Art. 3 Abs. 3 (`LesartArt9ErreichbarkeitB2B`).
  - Formale Kontrastierung mit **Art. 5 Abs. 1 VO (EU) 2018/302 (Geoblocking-VO)**: Beweise beider
    Trennrichtungen — Fälle, in denen Art. 9 SEPA-VO greift und Art. 5 Geoblocking-VO nicht greift
    bzw. `.offen` bleibt (nach Art. 1 Abs. 3 Geoblocking-VO ausgeschlossener Sektor elektronische
    Kommunikation, B2B-Weiterverkauf nach Art. 2 Nr. 13 Geoblocking-VO, ungeklärte
    PSD2-Authentifizierung), sowie ein Fall, in dem Art. 5 Geoblocking-VO greift und Art. 9 SEPA-VO
    nicht (Überweisung in Nicht-Euro-Währung `SEK`, Art. 1 Abs. 1 SEPA-VO).
* **Art. 16 (Übergangsbestimmungen, insb. Abs. 1, 2, 8 und 9):**
  - Historische Umstellungsfristen (2014/2016) sowie die aktuelle Euro-Beitrittsregel des
    **Art. 16 Abs. 9** für Mitgliedstaaten, die den Euro vor dem 9. April 2027 einführen.

Lesarten:
* `LesartArt9Wohnsitzklausel`: Kontrastiert den strengen Wortlaut des Art. 9 Abs. 2 (nur
  ausdrückliche Vorgabe des Kontomitgliedstaats) mit der verbindlichen Auslegung des EuGH in
  Rs. C-28/18 (*VKI / Deutsche Bahn*, ECLI:EU:C:2019:673), wonach auch ein vertragliches
  Wohnsitzerfordernis bei SEPA-Lastschriften als mittelbare Kontostaat-Vorgabe verboten ist.
* `LesartArt9ErreichbarkeitB2B`: Kontrastiert für reine B2B-Lastschriften (Art. 3 Abs. 3) die
  strenge Anknüpfung an die normative Erreichbarkeitspflicht (`normativePflichtArt3Abs3`) mit
  der funktionalen Lesart tatsächlicher (freiwilliger) Teilnahme des Zahler-ZDL am unionsweiten
  SEPA-B2B-Lastschriftverfahren (`tatsaechlicheB2bErreichbarkeit`).

Hinweise zu veralteten Richtlinienverweisen (`V | W1`):
* Auch nach der Änderung durch VO (EU) 2024/886 verweisen Art. 1 Abs. 2 Buchst. e, Art. 2 Nr. 8,
  Art. 5 Abs. 3 Buchst. a Ziff. ii und UAbs. 3 sowie Art. 10 Abs. 4 weiterhin auf die aufgehobene
  PSD1 (`RL 2007/64/EG`), Art. 2 Nr. 8 zudem auf die aufgehobene `RL 2006/48/EG` und Art. 5 Abs. 2–3
  auf die aufgehobene Datenschutz-RL `95/46/EG`. Diese Verweise sind über die gesetzlichen
  Umleitungsnormen (Art. 114 Abs. 2 RL (EU) 2015/2366, Art. 163 Abs. 2 RL 2013/36/EU, Art. 94
  Abs. 2 DSGVO) rechtlich aufgefangen (`W1`).

Nicht modelliert:
* Einzelne Datenfelderkataloge für Überweisungen und Lastschriften in Anhang Nr. 2 und Nr. 3 sowie
  detailtechnische XML-Schemadefinitionen nach ISO 20022.
* Die Änderungen an der (inzwischen durch VO (EU) 2021/1230 kodifizierten) Verordnung (EG)
  Nr. 924/2009 in Art. 17.
* Die nationale Ausgestaltung der Gültigkeit von Alt-Lastschriftmandaten vor dem 1. 2. 2014 nach
  Art. 7 Abs. 1 (nationales Recht / Kundenvereinbarung).
-/

namespace EuLawLean.SEPA

open EuLawLean

/-- Die SEPA-Verordnung in der konsolidierten Fassung vom 8. 4. 2024 (inkl. VO (EU) 2024/886
    und Berichtigung ABl. L 2025/90579 vom 7. 7. 2025). -/
def sepaVO : Rechtsakt where
  celex := "02012R0260-20240408"
  kurz := "SEPA-VO"
  titel := "Verordnung (EU) Nr. 260/2012 zur Festlegung der technischen Vorschriften und der Geschäftsanforderungen für Überweisungen und Lastschriften in Euro (i. d. F. VO (EU) 2024/886)"
  fassung := "konsolidierte Fassung vom 8. 4. 2024 (02012R0260-20240408, Rev. 002.004 inkl. Berichtigung L 2025/90579)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des SEPA-Pakets. -/
abbrev DatumZahl := Nat

/-- Ein Staat im Rahmen der SEPA-VO: entweder einer der 27 EU-Mitgliedstaaten oder ein
    Drittstaat (z. B. `"CH"`, `"NO"`, `"UK"`). -/
inductive Staat where
  | mitgliedstaat (m : Mitgliedstaat)
  | drittstaat (code : String)
deriving DecidableEq, Repr

/-- Prüft, ob es sich um einen EU-Mitgliedstaat handelt. -/
def Staat.istEU : Staat → Bool
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

/-- Übersetzt einen `SEPA.Staat` verlustfrei in `EuLawLean.Geoblocking.Staat`. -/
def Staat.zuGeoblocking : Staat → EuLawLean.Geoblocking.Staat
  | .mitgliedstaat m => .mitgliedstaat m
  | .drittstaat c => .drittstaat c

/-- Währungsstatus eines EU-Mitgliedstaats für die zeitliche Staffelung nach Art. 5a Abs. 8,
    Art. 5b Abs. 3, Art. 5c Abs. 9 und Art. 16 Abs. 9.
    Der Konstruktor `euroBeitrittVor20270409` bildet ausdrücklich Mitgliedstaaten ab, die den
    Euro vor dem 9. April 2027 einführen (z. B. Bulgarien zum 1. 1. 2026: `einJahrNachBeitritt = 20270101`). -/
inductive WaehrungsgebietStatus where
  /-- Mitgliedstaat, dessen Währung bereits der Euro ist. -/
  | euroMitgliedstaat
  /-- Mitgliedstaat, dessen Währung nicht der Euro ist (und kein Beitritt vor 9. 4. 2027). -/
  | nichtEuroMitgliedstaat
  /-- Mitgliedstaat, der den Euro an `beitrittsDatum` (< `20270409`) einführt;
      `einJahrNachBeitritt` ist das Kalenderdatum exakt ein Jahr nach dem Beitritt
      (Art. 16 Abs. 9). -/
  | euroBeitrittVor20270409 (beitrittsDatum einJahrNachBeitritt : DatumZahl)
deriving DecidableEq, Repr

/-- Dreiwertige Konjunktion (`ja ∧ ja = ja`, jeder Faktor `nein` dominiert zu `nein`, sonst `offen`). -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (`ja` dominiert, `nein ∨ nein = nein`, sonst `offen`). -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation (`ja ↔ nein`, `offen → offen`). -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Überführt ein optionales Tatsachen- oder Wertungsmerkmal ehrlich in `Ergebnis`. -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02012R0260-20240408` und Erwägungsgründe `32012R0260`) -/

def erwg6_2012 : Zitat := zitat "32012R0260" "ErwG 6"
  "Wird eine Zahlungskarte an einer Verkaufsstelle oder ein anderes Gerät wie ein Mobiltelefon \
  verwendet, um einen Zahlungsvorgang an der Verkaufsstelle oder per Fernverbindung auszulösen, \
  der direkt zu einer Überweisung oder Lastschrift auf ein durch die bestehende nationale \
  Basis-Kontonummer (im Folgenden „BBAN“) oder die internationale Kontonummer (im Folgenden \
  „IBAN“) identifiziertes Zahlungskonto bzw. von einem solchen führt, sollte dieser \
  Zahlungsvorgang jedoch erfasst werden."

def erwg9_2012 : Zitat := zitat "32012R0260" "ErwG 9"
  "Alle für eine Inlandsüberweisung erreichbaren Zahlungskonten eines Zahlungsempfängers sollten \
  auch mittels eines unionsweiten Überweisungsverfahrens erreichbar sein. Alle für eine \
  Inlandslastschrift erreichbaren Zahlungskonten von Zahlern sollten auch mittels eines \
  unionsweiten Lastschriftverfahrens erreichbar sein."

def erwg13_2012 : Zitat := zitat "32012R0260" "ErwG 13"
  "Solche Maßnahmen sollten Zahlern gestatten, ihre Zahlungsdienstleister anzuweisen, \
  Lastschrifteinzüge auf einen bestimmten Betrag oder eine bestimmte Periodizität zu begrenzen \
  und spezifische positive oder negative Listen von Zahlungsempfängern zu erstellen."

def erwg24_2012 : Zitat := zitat "32012R0260" "ErwG 24"
  "Für das ordnungsgemäße Funktionieren des Zahlungsbinnenmarkts ist es von entscheidender \
  Bedeutung, dass Zahler wie Verbraucher, Unternehmen oder Behörden Überweisungen an \
  Zahlungskonten der Zahlungsempfänger von Zahlungsdienstleistern ausführen lassen können, die in \
  anderen Mitgliedstaaten ansässig und gemäß dieser Verordnung erreichbar sind."

def art1_1 : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 1"
  "In dieser Verordnung werden Vorschriften für auf Euro lautende Überweisungen und Lastschriften \
  innerhalb der Union festgelegt, bei denen entweder der Zahlungsdienstleister des Zahlers und \
  der Zahlungsdienstleister des Zahlungsempfängers oder der einzige am Zahlungsvorgang beteiligte \
  Zahlungsdienstleister auf dem Gebiet der Union ansässig ist."

def art1_2_a : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 2 Buchst. a"
  "Zahlungsvorgänge, die von Zahlungsdienstleistern intern und untereinander, auch durch ihre \
  Agenten oder Zweigniederlassungen, auf eigene Rechnung ausgeführt werden;"

def art1_2_b : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 2 Buchst. b"
  "Zahlungsvorgänge, die über Großbetragszahlungssysteme verarbeitet und abgewickelt werden, \
  ausgenommen Zahlungen per Lastschrift, deren Abwicklung über Großbetragszahlungssysteme der \
  Zahler nicht ausdrücklich verlangt hat;"

def art1_2_c : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 2 Buchst. c"
  "Zahlungen mit Zahlungskarten oder einem ähnlichen Instrument, einschließlich Barabhebungen, \
  sofern die Zahlungskarte oder ein ähnliches Instrument nicht nur genutzt wird, um die \
  erforderlichen Informationen zu erzeugen, die erforderlich sind, um direkt eine Überweisung oder \
  eine Lastschrift zugunsten und zulasten eines durch BBAN oder IBAN identifizierten \
  Zahlungskontos vorzunehmen;"

def art1_2_d : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 2 Buchst. d"
  "Zahlungsvorgänge, die über Telekommunikations-, digitale oder IT-Geräte abgewickelt werden, \
  sofern solche Zahlungen nicht zu einer Überweisung oder Lastschrift zugunsten und zulasten \
  eines durch BBAN oder IBAN identifizierten Zahlungskontos führen;"

def art1_2_e : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 2 Buchst. e"
  "Finanztransfers gemäß der Definition in Artikel 4 Nummer 13 der Richtlinie 2007/64/EG;"

def art1_2_f : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 2 Buchst. f"
  "Zahlungsvorgänge, bei denen E-Geld gemäß der Definition in Artikel 2 Nummer 2 der Richtlinie \
  2009/110/EG des Europäischen Parlaments und des Rates vom 16. September 2009 über die Aufnahme, \
  Ausübung und Beaufsichtigung der Tätigkeit von E-Geld-Instituten"

def art1_3 : Zitat := zitat "02012R0260-20240408" "Art. 1 Abs. 3"
  "Wenn Zahlverfahren auf Zahlungen in Form von Überweisungen oder Lastschriften basieren, aber \
  zusätzliche optionale Merkmale oder Dienstleistungen aufweisen, gelten die Bestimmungen dieser \
  Verordnung nur für die zugrunde liegende Überweisung oder Lastschrift."

def art2_1 : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 1"
  "„Überweisung“ einen vom Zahler ausgelösten inländischen oder grenzüberschreitenden \
  Zahlungsdienst zum Zwecke der Erteilung einer Gutschrift auf das Zahlungskonto des \
  Zahlungsempfängers zulasten des Zahlungskontos des Zahlers, in Ausführung eines oder mehrerer \
  Zahlungsvorgänge durch den Zahlungsdienstleister, der das Zahlungskonto des Zahlers führt;"

def art2_1a : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 1a"
  "„Echtzeitüberweisung “ eine Überweisung, die an jedem Kalendertag rund um die Uhr sofort \
  ausgeführt wird;"

def art2_1e : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 1e"
  "„gezielte finanzielle restriktive Maßnahmen“ das gegen eine Person, Organisation oder \
  Einrichtung verhängte Einfrieren von Vermögenswerten oder das Verbot, einer Person, \
  Organisation oder Einrichtung direkt oder indirekt Gelder oder wirtschaftliche Ressourcen zur \
  Verfügung zu stellen oder zugutekommen zu lassen, gemäß einer im Einklang mit Artikel 215 AEUV \
  erlassenen restriktiven Maßnahme;"

def art2_2 : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 2"
  "„Lastschrift“ einen vom Zahlungsempfänger ausgelösten inländischen oder grenzüberschreitenden \
  Zahlungsdienst zur Belastung des Zahlungskontos des Zahlers, aufgrund einer Zustimmung des \
  Zahlers zu einem Zahlungsvorgang;"

def art2_5 : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 5"
  "„Zahlungskonto“ ein Zahlungskonto im Sinne des Artikels 4 Nummer 12 der Richtlinie (EU) \
  2015/2366;"

def art2_8 : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 8"
  "„Zahlungsdienstleister“ eine der in Artikel 1 Absatz 1 der Richtlinie 2007/64/EG genannten \
  Kategorien oder eine in Artikel 26 der Richtlinie 2007/64/EG genannte natürliche oder \
  juristische Person, jedoch mit Ausnahme der Einrichtungen, die in Artikel 2 der Richtlinie \
  2006/48/EG des Europäischen Parlaments und des Rates vom 14. Juni 2006 über die Aufnahme und \
  Ausübung der Tätigkeit der Kreditinstitute"

def art2_15 : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 15"
  "„IBAN“ eine internationale Nummer eines Zahlungskontos, die ein Zahlungskonto in einem \
  Mitgliedstaat eindeutig identifiziert und deren Elemente durch die Internationale Organisation \
  für Normung (ISO) spezifiziert sind;"

def art2_23 : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 23"
  "„Kleinstunternehmen“ ein Unternehmen, das zum Zeitpunkt des Abschlusses des \
  Zahlungsdienstvertrags ein Unternehmen im Sinne von Artikel 1 und Artikel 2 Absätze 1 und 3 des \
  Anhangs der Empfehlung 2003/361/EG der Kommission"

def art2_24 : Zitat := zitat "02012R0260-20240408" "Art. 2 Nr. 24"
  "„Verbraucher“ eine natürliche Person, die in Zahlungsdienstverträgen zu Zwecken handelt, die \
  nicht dem Handel oder ihrer gewerblichen oder beruflichen Tätigkeit zugerechnet werden können;"

def art3_1 : Zitat := zitat "02012R0260-20240408" "Art. 3 Abs. 1"
  "Ein Zahlungsdienstleister eines Zahlungsempfängers, der für eine Inlandsüberweisung gemäß \
  einem Zahlverfahren erreichbar ist, muss in Einklang mit den Bestimmungen eines unionsweiten \
  Zahlverfahrens auch für Überweisungen erreichbar sein, die von einem Zahler über einen in einem \
  beliebigen Mitgliedstaat ansässigen Zahlungsdienstleister ausgelöst werden."

def art3_2_3 : Zitat := zitat "02012R0260-20240408" "Art. 3 Abs. 2–3"
  "Ein Zahlungsdienstleister eines Zahlers, der für eine Inlandslastschrift gemäß einem \
  Zahlverfahren erreichbar ist, muss im Einklang mit den Bestimmungen eines unionsweiten \
  Zahlverfahrens auch für Lastschriften erreichbar sein, die von einem Zahlungsempfänger über \
  einen in einem beliebigen Mitgliedstaat ansässigen Zahlungsdienstleister veranlasst werden. (3) \
  Absatz 2 gilt nur für Lastschriften, die für die Verbraucher als Zahler nach dem Zahlverfahren \
  verfügbar sind."

def art4_1 : Zitat := zitat "02012R0260-20240408" "Art. 4 Abs. 1"
  "ihre Bestimmungen sind für inländische und grenzüberschreitende Überweisungen innerhalb der \
  Union und entsprechend für inländische und grenzüberschreitende Lastschriften innerhalb der \
  Union die gleichen und b) die Teilnehmer des Zahlverfahrens repräsentieren eine Mehrheit der \
  Zahlungsdienstleister aus einer Mehrheit der Mitgliedstaaten und entsprechen einer Mehrheit der \
  Zahlungsdienstleister innerhalb der Union, wobei nur Zahlungsdienstleister berücksichtigt \
  werden, die Überweisungen bzw. Lastschriften anbieten."

def art4_4 : Zitat := zitat "02012R0260-20240408" "Art. 4 Abs. 4"
  "Der Inhaber eines Zahlverfahrens oder mangels eines offiziellen Inhabers eines Zahlverfahrens \
  der führende Teilnehmer eines neuen Massenzahlverfahrens, das Teilnehmer in mindestens acht \
  Mitgliedstaaten hat, kann bei den zuständigen Behörden des Mitgliedstaats, in dem der \
  Eigentümer des Zahlverfahrens oder der führende Teilnehmer ansässig ist, eine befristete \
  Ausnahme von den Anforderungen gemäß Absatz 1 Unterabsatz 1 Buchstabe b beantragen. Die \
  zuständigen Behörden können nach Konsultation der zuständigen Behörden in dem anderen \
  Mitgliedstaat, in dem das neue Massenzahlverfahren einen Teilnehmer hat, der Kommission und der \
  EZB eine entsprechende Ausnahme für höchstens drei Jahre gewähren."

def art5_1_a_d : Zitat := zitat "02012R0260-20240408" "Art. 5 Abs. 1 Buchst. a–d"
  "Sie müssen sicherstellen, dass, falls ein Zahlungsdienstnutzer, der weder ein Verbraucher noch \
  ein Kleinstunternehmen ist, einzelne Überweisungen oder einzelne Lastschriften veranlasst oder \
  erhält, die nicht einzeln, sondern gebündelt übermittelt werden, die unter Nummer 1 Buchstabe b \
  des Anhangs genannten Nachrichtenformate verwendet werden."

def art5_3_d_b2b : Zitat := zitat "02012R0260-20240408" "Art. 5 Abs. 3 Buchst. d UAbs. 2"
  "Ist weder der Zahler noch der Zahlungsempfänger ein Verbraucher, so sind die \
  Zahlungsdienstleister nicht verpflichtet, Buchstabe d Ziffer i, ii oder iii einzuhalten."

def art5_7 : Zitat := zitat "02012R0260-20240408" "Art. 5 Abs. 7"
  "Nach dem 1. Februar 2014 für Inlandszahlungen und nach dem 1. Februar 2016 für \
  grenzüberschreitende Zahlungen fordern Zahlungsdienstleister Zahlungsdienstnutzer nicht auf, \
  die BIC des Zahlungsdienstleisters eines Zahlers oder des Zahlungsdienstleisters eines \
  Zahlungsempfängers anzugeben."

def art8_1 : Zitat := zitat "02012R0260-20240408" "Art. 8 Abs. 1"
  "Unbeschadet Absatz 2 finden für Lastschriften weder multilaterale Interbankenentgelte pro \
  Lastschrift noch andere vereinbarte Vergütungen mit vergleichbarem Ziel oder vergleichbarer \
  Wirkung Anwendung."

def art9_1 : Zitat := zitat "02012R0260-20240408" "Art. 9 Abs. 1"
  "Ein Zahler, der eine Überweisung an einen Zahlungsempfänger vornimmt, der Inhaber eines \
  Zahlungskontos innerhalb der Union ist, gibt nicht vor, in welchem Mitgliedstaat dieses \
  Zahlungskonto zu führen ist, sofern das Zahlungskonto gemäß Artikel 3 erreichbar ist."

def art9_2 : Zitat := zitat "02012R0260-20240408" "Art. 9 Abs. 2"
  "Ein Zahlungsempfänger, der eine Überweisung annimmt oder eine Lastschrift verwendet, um \
  Geldbeträge von einem Zahler einzuziehen, der Inhaber eines Zahlungskontos innerhalb der Union \
  ist, gibt nicht vor, in welchem Mitgliedstaat dieses Zahlungskonto zu führen ist, sofern das \
  Zahlungskonto gemäß Artikel 3 erreichbar ist."

def art16_1 : Zitat := zitat "02012R0260-20240408" "Art. 16 Abs. 1"
  "Abweichend von Artikel 6 Absätze 1 und 2 können Zahlungsdienstleister Zahlungsvorgänge in \
  Euro, deren Format nicht den Vorgaben dieser Verordnung für Überweisungen und Lastschriften \
  entspricht, bis zum 1. August 2014 weiterhin abwickeln. Die Mitgliedstaaten wenden die gemäß \
  Artikel 11 festgelegten Regeln für die im Falle eines Verstoßes gegen Artikel 6 Absätze 1 und 2 \
  zu verhängenden Sanktionen ab dem 2. August 2014 an."

def art16_9 : Zitat := zitat "02012R0260-20240408" "Art. 16 Abs. 9"
  "Wird in einem Mitgliedstaat der Euro vor dem 9. April 2027 als Währung eingeführt, so kommen \
  die Zahlungsdienstleister in diesem Mitgliedstaat den Artikeln 5a, 5b und 5c innerhalb eines \
  Jahres nach dem Tag der Einführung des Euro als Währung dieses Mitgliedstaats nach, sowie \
  spätestens zu den entsprechenden Terminen, die gemäß diesen Artikeln für Zahlungsdienstleister \
  in den Mitgliedstaaten, deren Währung nicht der Euro ist, gelten. Diese Zahlungsdienstleister \
  sind jedoch nicht verpflichtet, den Artikeln 5a, 5b und 5c früher als zu den entsprechenden, \
  für Zahlungsdienstleister in Mitgliedstaaten, deren Währung der Euro ist, festgelegten Terminen \
  nachzukommen."

def anhang1_a_b : Zitat := zitat "02012R0260-20240408" "Anhang Nr. 1 Buchst. a–b"
  "Der in Artikel 5 Absatz 1 Buchstaben a und c genannte Identifikator für Zahlungskonten muss \
  die IBAN sein. b) Der Standard für das in Artikel 5 Absatz 1 Buchstaben b und d genannte \
  Nachrichtenformat muss der XML-Standard der ISO 20022 sein."

def anhang1_c : Zitat := zitat "02012R0260-20240408" "Anhang Nr. 1 Buchst. c"
  "Das Feld „Verwendungszweck einer Zahlung“ muss 140 Zeichen zulassen. Die Zahlverfahren können \
  eine höhere Anzahl von Zeichen zulassen, es sei denn, das für die Übermittlung der \
  Informationen verwendete Gerät unterliegt hinsichtlich der Anzahl der Zeichen technischen \
  Beschränkungen, so dass in diesem Fall diese technisch bedingte Höchstgrenze des Geräts gilt."

def anhang1_f_g : Zitat := zitat "02012R0260-20240408" "Anhang Nr. 1 Buchst. f–g"
  "In den Zahlverfahren dürfen hinsichtlich des Betrags der Zahlung für Überweisungen und \
  Lastschriften keine Mindestbeträge vorgegeben werden, jedoch besteht keine Verpflichtung, \
  Zahlungen über einen Nullbetrag auszuführen. g) Die Zahlverfahren sind nicht verpflichtet, \
  Überweisungen und Lastschriften über einem Betrag von 999 999 999,99 EUR auszuführen."

/-! ## Anwendungsbereich und Ausnahmen (Art. 1 und Art. 2) -/

/-- Währung eines Zahlungsvorgangs (Art. 1 Abs. 1: nur auf Euro lautend). -/
inductive Waehrung where
  | euro
  | sonstigeWaehrung (isoCode : String)
deriving DecidableEq, Repr

/-- Grundtyp des Zahlungsdienstes nach Art. 1 Abs. 1 und Art. 2 Nr. 1, 1a, 2. -/
inductive ZahlungsartSEPA where
  | ueberweisung
  | echtzeitueberweisung
  | lastschrift
  | sonstigerZahlungsdienst
deriving DecidableEq, Repr

/-- Rolle / Status eines Zahlungsdienstnutzers (relevant für Art. 3 Abs. 3, Art. 5 Abs. 1 Buchst. d,
    Art. 5 Abs. 3 Buchst. d, Art. 5c Abs. 6, Art. 11 Abs. 2 und Art. 12 Abs. 3). -/
inductive NutzerStatus where
  /-- Natürliche Person außerhalb gewerblicher/beruflicher Tätigkeit (Art. 2 Nr. 24). -/
  | verbraucher
  /-- Unternehmen i. S. d. Empfehlung 2003/361/EG (Art. 2 Nr. 23). -/
  | kleinstunternehmen
  /-- Sonstiges Unternehmen, juristische Person oder öffentliche Behörde. -/
  | sonstigesUnternehmenOderBehoerde
deriving DecidableEq, Repr

/-- Geografische Verortung der am Zahlungsvorgang beteiligten Zahlungsdienstleister (Art. 1 Abs. 1). -/
inductive BeteiligteZdlSitz where
  /-- Zwei ZDL beteiligt (Zahler-ZDL und Empfänger-ZDL): beide müssen im Unionsgebiet ansässig
      sein („entweder der Zahlungsdienstleister des Zahlers und der Zahlungsdienstleister des
      Zahlungsempfängers ... auf dem Gebiet der Union ansässig ist“). -/
  | zweiZdl (zahlerZdl empfaengerZdl : Staat)
  /-- Einziger am Zahlungsvorgang beteiligter ZDL (z. B. Überweisung zwischen Konten derselben Bank). -/
  | einzigerZdl (zdlStaat : Staat)
deriving DecidableEq, Repr

/-- Prüft die räumliche Unionsanknüpfung nach Art. 1 Abs. 1. -/
def zdlInUnionArt1Abs1 : BeteiligteZdlSitz → Bool
  | .zweiZdl z e => z.istEU && e.istEU
  | .einzigerZdl s => s.istEU

/-- Ausnahmetatbestände nach Art. 1 Abs. 2 Buchst. a bis f (mit expliziter Rückausnahme-Prüfung). -/
inductive AusnahmePruefungArt1Abs2 where
  /-- Kein Ausnahmetatbestand nach Art. 1 Abs. 2 einschlägig. -/
  | keineAusnahme
  /-- Buchst. a: Interner oder zwischen ZDL auf eigene Rechnung ausgeführter Vorgang. -/
  | zdlEigenrechnung
  /-- Buchst. b: Großbetragszahlungssystem; Rückausnahme bei Lastschriften, wenn der Zahler die
      Abwicklung über ein Großbetragszahlungssystem **nicht ausdrücklich verlangt** hat
      (`zahlerVerlangtGrossbetrag = some false` → SEPA-VO anwendbar; `none` → `.offen`). -/
  | grossbetragszahlungssystem (zahlerVerlangtGrossbetrag : Option Bool)
  /-- Buchst. c: Zahlungskarte oder ähnliches Instrument; Rückausnahme, wenn die Karte **nur**
      genutzt wird, um Informationen für eine direkte BBAN- oder IBAN-Überweisung oder -Lastschrift zu
      erzeugen (z. B. ELV am Point of Sale; `nurFuerDirekteBbanIbanZahlung`). -/
  | zahlungskarte (nurFuerDirekteBbanIbanZahlung : Option Bool)
  /-- Buchst. d: Telekommunikations-, digitales oder IT-Gerät; Rückausnahme, wenn der Vorgang zu
      einer direkten BBAN- oder IBAN-Überweisung oder -Lastschrift führt. -/
  | telekomOderItGeraet (fuehrtZuBbanIbanZahlung : Option Bool)
  /-- Buchst. e: Finanztransfer (Money Remittance). -/
  | finanztransfer
  /-- Buchst. f: E-Geld-Übermittlung; Rückausnahme, wenn der Vorgang zu einer direkten
      BBAN- oder IBAN-Überweisung oder -Lastschrift führt. -/
  | eGeldUebermittlung (fuehrtZuBbanIbanZahlung : Option Bool)
deriving DecidableEq, Repr

/-- Eingaben zur Prüfung des Anwendungsbereichs der SEPA-VO nach Art. 1 Abs. 1–3. -/
structure GeltungsAnfrageSEPA where
  waehrung : Waehrung
  zahlungsart : ZahlungsartSEPA
  zdlSitz : BeteiligteZdlSitz
  ausnahme : AusnahmePruefungArt1Abs2
  /-- Art. 1 Abs. 3: Bei Zahlverfahren mit zusätzlichen optionalen Merkmalen oder Diensten gilt die
      SEPA-VO nur für die zugrunde liegende Überweisung/Lastschrift (`true`), nicht für die
      Zusatzfunktion selbst (`false`). -/
  betrifftZugrundeLiegendeZahlung : Bool := true
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1–3: Fällt der Zahlungsvorgang in den Anwendungsbereich der SEPA-VO? -/
def verordnungAnwendbar (a : GeltungsAnfrageSEPA) : Ergebnis :=
  if a.waehrung != .euro then
    .nein
  else if a.zahlungsart == .sonstigerZahlungsdienst then
    .nein
  else if !zdlInUnionArt1Abs1 a.zdlSitz then
    .nein
  else if !a.betrifftZugrundeLiegendeZahlung then
    .nein
  else
    match a.ausnahme with
    | .keineAusnahme => .ja
    | .zdlEigenrechnung => .nein
    | .finanztransfer => .nein
    | .grossbetragszahlungssystem verlangt =>
      if a.zahlungsart == .lastschrift then
        -- Rückausnahme Art. 1 Abs. 2 Buchst. b: Lastschrift erfasst, wenn Zahler Großbetrag
        -- NICHT ausdrücklich verlangt hat.
        ergebnisNicht (optionBoolZuErgebnis verlangt)
      else
        .nein
    | .zahlungskarte nurDirekt => optionBoolZuErgebnis nurDirekt
    | .telekomOderItGeraet fuehrtZu => optionBoolZuErgebnis fuehrtZu
    | .eGeldUebermittlung fuehrtZu => optionBoolZuErgebnis fuehrtZu

theorem verordnungAnwendbar_nicht_euro (a : GeltungsAnfrageSEPA) (code : String)
    (h : a.waehrung = .sonstigeWaehrung code) :
    verordnungAnwendbar a = .nein := by
  simp [verordnungAnwendbar, h]

theorem verordnungAnwendbar_zwei_zdl_ein_drittstaat (a : GeltungsAnfrageSEPA)
    (m : Mitgliedstaat) (dritt : String)
    (h : a.zdlSitz = .zweiZdl (.mitgliedstaat m) (.drittstaat dritt)) :
    verordnungAnwendbar a = .nein := by
  cases hw : a.waehrung <;> cases hz : a.zahlungsart <;>
    simp [verordnungAnwendbar, zdlInUnionArt1Abs1, Staat.istEU, h, hw, hz]

theorem verordnungAnwendbar_einziger_zdl_union (m : Mitgliedstaat) :
    verordnungAnwendbar
      { waehrung := .euro
      , zahlungsart := .ueberweisung
      , zdlSitz := .einzigerZdl (.mitgliedstaat m)
      , ausnahme := .keineAusnahme } = .ja := by
  simp [verordnungAnwendbar, zdlInUnionArt1Abs1, Staat.istEU]

theorem verordnungAnwendbar_grossbetrag_lastschrift_rueckausnahme (m : Mitgliedstaat) :
    verordnungAnwendbar
      { waehrung := .euro
      , zahlungsart := .lastschrift
      , zdlSitz := .einzigerZdl (.mitgliedstaat m)
      , ausnahme := .grossbetragszahlungssystem (some false) } = .ja ∧
    verordnungAnwendbar
      { waehrung := .euro
      , zahlungsart := .lastschrift
      , zdlSitz := .einzigerZdl (.mitgliedstaat m)
      , ausnahme := .grossbetragszahlungssystem (some true) } = .nein ∧
    verordnungAnwendbar
      { waehrung := .euro
      , zahlungsart := .lastschrift
      , zdlSitz := .einzigerZdl (.mitgliedstaat m)
      , ausnahme := .grossbetragszahlungssystem none } = .offen := by
  simp [verordnungAnwendbar, zdlInUnionArt1Abs1, Staat.istEU, ergebnisNicht, optionBoolZuErgebnis]

theorem verordnungAnwendbar_grossbetrag_ueberweisung_stets_ausgenommen (m : Mitgliedstaat)
    (v : Option Bool) :
    verordnungAnwendbar
      { waehrung := .euro
      , zahlungsart := .ueberweisung
      , zdlSitz := .einzigerZdl (.mitgliedstaat m)
      , ausnahme := .grossbetragszahlungssystem v } = .nein := by
  simp [verordnungAnwendbar, zdlInUnionArt1Abs1, Staat.istEU]

theorem verordnungAnwendbar_karte_elv_rueckausnahme (m1 m2 : Mitgliedstaat) :
    verordnungAnwendbar
      { waehrung := .euro
      , zahlungsart := .lastschrift
      , zdlSitz := .zweiZdl (.mitgliedstaat m1) (.mitgliedstaat m2)
      , ausnahme := .zahlungskarte (some true) } = .ja ∧
    verordnungAnwendbar
      { waehrung := .euro
      , zahlungsart := .lastschrift
      , zdlSitz := .zweiZdl (.mitgliedstaat m1) (.mitgliedstaat m2)
      , ausnahme := .zahlungskarte (some false) } = .nein := by
  simp [verordnungAnwendbar, zdlInUnionArt1Abs1, Staat.istEU, optionBoolZuErgebnis]

theorem verordnungAnwendbar_zusatzdienst_art1Abs3 (a : GeltungsAnfrageSEPA)
    (h : a.betrifftZugrundeLiegendeZahlung = false) :
    verordnungAnwendbar a = .nein := by
  cases hw : a.waehrung <;> cases hz : a.zahlungsart <;> cases hs : zdlInUnionArt1Abs1 a.zdlSitz <;>
    simp [verordnungAnwendbar, h, hw, hz, hs]

/-! ## Erreichbarkeit (Art. 3) und Interoperabilität (Art. 4) -/

/-- Eingaben zur Erreichbarkeitspflicht nach Art. 3 Abs. 1 bis 3. -/
structure ErreichbarkeitAnfrageArt3 where
  /-- Art der Zahlung (Überweisung / Echtzeitüberweisung oder Lastschrift). -/
  zahlungsart : ZahlungsartSEPA
  /-- Ist der betreffende ZDL für eine entsprechende Inlandszahlung gemäß einem Zahlverfahren
      erreichbar? -/
  fuerInlandszahlungErreichbar : Bool
  /-- Bei Lastschriften (Art. 3 Abs. 3): Ist die Lastschrift nach dem Zahlverfahren für
      Verbraucher als Zahler verfügbar (SEPA Core Direct Debit = `some true`; reine
      B2B- bzw. Firmenlastschrift = `some false`; ungeklärt = `none`)? -/
  fuerVerbraucherAlsZahlerVerfuegbar : Option Bool
  /-- Bei reinen B2B-Lastschriften (`fuerVerbraucherAlsZahlerVerfuegbar = some false`): Nimmt der
      Zahler-ZDL tatsächlich (freiwillig) am unionsweiten SEPA-B2B-Lastschriftverfahren teil?
      Relevant für `LesartArt9ErreichbarkeitB2B.tatsaechlicheB2bErreichbarkeit` (`none` → `.offen`). -/
  tatsaechlichUeberB2bVerfahrenErreichbar : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1–3: Besteht eine unionsweite Erreichbarkeitspflicht des Zahlungsdienstleisters? -/
def erreichbarkeitPflichtArt3 (e : ErreichbarkeitAnfrageArt3) : Ergebnis :=
  if !e.fuerInlandszahlungErreichbar then
    .nein
  else
    match e.zahlungsart with
    | .ueberweisung | .echtzeitueberweisung => .ja
    | .lastschrift => optionBoolZuErgebnis e.fuerVerbraucherAlsZahlerVerfuegbar
    | .sonstigerZahlungsdienst => .nein

/-- Explizite Lesarten zum Verweis „sofern das Zahlungskonto gemäß Artikel 3 erreichbar ist“ in
    Art. 9 Abs. 1–2 bei reinen B2B-Lastschriften (Art. 3 Abs. 3):
    - `normativePflichtArt3Abs3`: Verlangt das Bestehen der gesetzlichen Erreichbarkeitspflicht
      nach Art. 3 Abs. 2–3 (`erreichbarkeitPflichtArt3`); reine B2B-Lastschriften fallen wegen
      Art. 3 Abs. 3 aus Art. 9 Abs. 2 heraus (`.nein`).
    - `tatsaechlicheB2bErreichbarkeit`: Lässt bei reinen B2B-Lastschriften die tatsächliche
      (freiwillige) Teilnahme des Zahler-ZDL am unionsweiten SEPA-B2B-Lastschriftverfahren
      (`tatsaechlichUeberB2bVerfahrenErreichbar`) für die Erreichbarkeit i. S. d. Art. 9 Abs. 2
      genügen. -/
inductive LesartArt9ErreichbarkeitB2B where
  | normativePflichtArt3Abs3
  | tatsaechlicheB2bErreichbarkeit
deriving DecidableEq, Repr

/-- Bewertet die Erreichbarkeit eines Kontos für Zwecke des Art. 9 Abs. 1–2 unter der gewählten
    Auslegungslesart für reine B2B-Lastschriften (`LesartArt9ErreichbarkeitB2B`). -/
def erreichbarkeitFuerArt9 (lB2b : LesartArt9ErreichbarkeitB2B)
    (e : ErreichbarkeitAnfrageArt3) : Ergebnis :=
  match lB2b with
  | .normativePflichtArt3Abs3 => erreichbarkeitPflichtArt3 e
  | .tatsaechlicheB2bErreichbarkeit =>
    if !e.fuerInlandszahlungErreichbar then
      .nein
    else
      match e.zahlungsart with
      | .ueberweisung | .echtzeitueberweisung => .ja
      | .lastschrift =>
        match e.fuerVerbraucherAlsZahlerVerfuegbar with
        | some true => .ja
        | some false => optionBoolZuErgebnis e.tatsaechlichUeberB2bVerfahrenErreichbar
        | none =>
          ergebnisOder .offen (optionBoolZuErgebnis e.tatsaechlichUeberB2bVerfahrenErreichbar)
      | .sonstigerZahlungsdienst => .nein

theorem erreichbarkeit_ueberweisung_art3Abs1 (v : Option Bool) :
    erreichbarkeitPflichtArt3
      { zahlungsart := .ueberweisung
      , fuerInlandszahlungErreichbar := true
      , fuerVerbraucherAlsZahlerVerfuegbar := v } = .ja := rfl

/-- Struktureller Tabellencheck zu Art. 3 Abs. 3: Reine B2B-Lastschriften (nicht für Verbraucher
    als Zahler verfügbar) unterliegen keiner unionsweiten Erreichbarkeitspflicht nach Art. 3 Abs. 2. -/
theorem erreichbarkeit_b2b_lastschrift_ausgenommen_art3Abs3 :
    erreichbarkeitPflichtArt3
      { zahlungsart := .lastschrift
      , fuerInlandszahlungErreichbar := true
      , fuerVerbraucherAlsZahlerVerfuegbar := some false } = .nein ∧
    erreichbarkeitPflichtArt3
      { zahlungsart := .lastschrift
      , fuerInlandszahlungErreichbar := true
      , fuerVerbraucherAlsZahlerVerfuegbar := some true } = .ja := ⟨rfl, rfl⟩

/-- Mindestanzahl von Mitgliedstaaten für eine befristete Ausnahme neuer Massenzahlverfahren
    nach Art. 4 Abs. 4 („mindestens acht Mitgliedstaaten“). -/
def mindestMitgliedstaatenAusnahmeArt4Abs4 : Nat := 8

/-- Höchstdauer (in Jahren) einer befristeten Ausnahme nach Art. 4 Abs. 4 („höchstens drei Jahre“). -/
def hoechstdauerJahreAusnahmeArt4Abs4 : Nat := 3

/-- Prüft die quantitativen Zulässigkeitsgrenzen einer befristeten Ausnahme nach Art. 4 Abs. 4. -/
def ausnahmeArt4Abs4Zulaessig (teilnehmerMitgliedstaaten dauerJahre : Nat) : Bool :=
  teilnehmerMitgliedstaaten ≥ mindestMitgliedstaatenAusnahmeArt4Abs4 &&
  dauerJahre ≤ hoechstdauerJahreAusnahmeArt4Abs4

theorem ausnahmeArt4Abs4_grenzen_iff (ms jahre : Nat) :
    ausnahmeArt4Abs4Zulaessig ms jahre = true ↔ 8 ≤ ms ∧ jahre ≤ 3 := by
  unfold ausnahmeArt4Abs4Zulaessig mindestMitgliedstaatenAusnahmeArt4Abs4
    hoechstdauerJahreAusnahmeArt4Abs4
  simp only [Bool.and_eq_true, decide_eq_true_eq]

/-- Struktureller Kantencheck zu Art. 4 Abs. 4 (`7` vs. `8` Mitgliedstaaten, `3` vs. `4` Jahre). -/
theorem ausnahmeArt4Abs4_beidseitige_kante :
    ausnahmeArt4Abs4Zulaessig 7 3 = false ∧
    ausnahmeArt4Abs4Zulaessig 8 3 = true ∧
    ausnahmeArt4Abs4Zulaessig 8 4 = false := by
  decide

/-! ## Technische Anforderungen, Anhang Nr. 1 und Lastschriftschutzrechte (Art. 5, Art. 8, Anhang) -/

/-- Stichtag BIC-Verbot für Inlandszahlungen (Art. 5 Abs. 7): nach dem 1. Februar 2014. -/
def stichtagBicVerbotInland : DatumZahl := 20140201

/-- Stichtag BIC-Verbot für grenzüberschreitende Zahlungen (Art. 5 Abs. 7): nach dem 1. Februar 2016. -/
def stichtagBicVerbotGrenzueberschreitend : DatumZahl := 20160201

/-- Mindestlänge des Felds „Verwendungszweck einer Zahlung“ nach Anhang Nr. 1 Buchst. c. -/
def mindestzeichenVerwendungszweck : Nat := 140

/-- Höchstbetrag der Ausführungspflicht in Cent nach Anhang Nr. 1 Buchst. g
    (`999 999 999,99 EUR` = `99_999_999_999` Cent). -/
def hoechstbetragPflichtAnhang1gCent : Nat := 99999999999

/-- Art. 5 Abs. 7: Ist die Aufforderung des ZDL an den Nutzer zur Angabe der BIC verboten?
    („Nach dem 1. Februar 2014“ → strikt `>` `20140201` für Inlandszahlungen, strikt `>`
    `20160201` für grenzüberschreitende Zahlungen.) -/
def bicAufforderungVerbotenArt5Abs7 (grenzueberschreitend : Bool) (datum : DatumZahl) : Bool :=
  if grenzueberschreitend then
    datum > stichtagBicVerbotGrenzueberschreitend
  else
    datum > stichtagBicVerbotInland

/-- Struktureller Kantencheck zu Art. 5 Abs. 7 (Inlandszahlungen: `20140201` vs. `20140202`). -/
theorem bicAufforderungVerboten_inland_kante :
    bicAufforderungVerbotenArt5Abs7 false 20140201 = false ∧
    bicAufforderungVerbotenArt5Abs7 false 20140202 = true := by
  decide

/-- Struktureller Kantencheck zu Art. 5 Abs. 7 (grenzüberschreitend: `20160201` vs. `20160202`). -/
theorem bicAufforderungVerboten_grenzueberschreitend_kante :
    bicAufforderungVerbotenArt5Abs7 true 20160201 = false ∧
    bicAufforderungVerbotenArt5Abs7 true 20160202 = true := by
  decide

/-- Art. 5 Abs. 1 Buchst. d: Besteht für gebündelt übermittelte Überweisungen/Lastschriften die
    Pflicht zur Verwendung des ISO-20022-XML-Nachrichtenformats?
    Gilt kraft Gesetzes für Nutzer, die weder Verbraucher noch Kleinstunternehmen sind, sowie
    gemäß UAbs. 2 auf ausdrücklichen Antrag jedes Zahlungsdienstnutzers. -/
def iso20022XmlPflichtArt5Abs1d (nutzer : NutzerStatus) (gebuendelt ausdruecklicherAntrag : Bool) :
    Bool :=
  ausdruecklicherAntrag || (gebuendelt && nutzer == .sonstigesUnternehmenOderBehoerde)

/-- Struktureller Tabellencheck zu Art. 5 Abs. 1 Buchst. d (Ausnahme für Verbraucher und
    Kleinstunternehmen sowie freiwilliger Antrag). -/
theorem iso20022XmlPflicht_verbraucher_kleinstunternehmen_ausnahme :
    iso20022XmlPflichtArt5Abs1d .verbraucher true false = false ∧
    iso20022XmlPflichtArt5Abs1d .kleinstunternehmen true false = false ∧
    iso20022XmlPflichtArt5Abs1d .sonstigesUnternehmenOderBehoerde true false = true ∧
    iso20022XmlPflichtArt5Abs1d .verbraucher false true = true := by
  decide

/-- Art. 5 Abs. 3 Buchst. d UAbs. 2: Muss der ZDL die Lastschrift-Schutzrechte des Zahlers
    (Betrags- und Periodizitätsgrenzen, Mandatsprüfung, Sperr- und Positivlisten) einhalten?
    Verpflichtend, sobald entweder der Zahler oder der Zahlungsempfänger ein Verbraucher ist;
    im reinen B2B-Verkehr (weder Zahler noch Zahlungsempfänger ist Verbraucher) nicht zwingend. -/
def lastschriftSchutzrechtePflichtArt5Abs3d (zahler empfaenger : NutzerStatus) : Bool :=
  zahler == .verbraucher || empfaenger == .verbraucher

/-- Struktureller Tabellencheck zu Art. 5 Abs. 3 Buchst. d UAbs. 2 (B2B-Ausnahme). -/
theorem lastschriftSchutzrechte_b2b_ausnahme :
    lastschriftSchutzrechtePflichtArt5Abs3d .kleinstunternehmen .sonstigesUnternehmenOderBehoerde = false ∧
    lastschriftSchutzrechtePflichtArt5Abs3d .verbraucher .sonstigesUnternehmenOderBehoerde = true ∧
    lastschriftSchutzrechtePflichtArt5Abs3d .sonstigesUnternehmenOderBehoerde .verbraucher = true := by
  decide

/-- Anhang Nr. 1 Buchst. c: Genügt die vom Zahlverfahren zugelassene Zeichenanzahl im Feld
    „Verwendungszweck“ (vorbehaltlich technisch bedingter Gerätehöchstgrenzen)? -/
def verwendungszweckZeichenZulaessig (zeichenAnzahl : Nat) (geraeteBeschraenkung : Option Nat) :
    Bool :=
  match geraeteBeschraenkung with
  | none => zeichenAnzahl ≥ mindestzeichenVerwendungszweck
  | some maxGeraet => zeichenAnzahl ≥ min mindestzeichenVerwendungszweck maxGeraet

theorem verwendungszweck_140_grenze_iff (n : Nat) :
    verwendungszweckZeichenZulaessig n none = true ↔ 140 ≤ n := by
  simp [verwendungszweckZeichenZulaessig, mindestzeichenVerwendungszweck]

/-- Struktureller Kantencheck zu Anhang Nr. 1 Buchst. c (`139` vs. `140` Zeichen). -/
theorem verwendungszweck_140_kante :
    verwendungszweckZeichenZulaessig 139 none = false ∧
    verwendungszweckZeichenZulaessig 140 none = true := by
  decide

/-- Anhang Nr. 1 Buchst. f und g: Besteht für ein Zahlverfahren eine Ausführungspflicht für eine
    Überweisung oder Lastschrift in Höhe von `betragCent` Cent?
    - `0` Cent (Nullbetrag): keine Verpflichtung (Buchst. f)
    - `1` Cent bis `99 999 999 999` Cent (`0,01 EUR` bis `999 999 999,99 EUR`): Ausführungspflicht
      (keine Mindestbeträge zulässig, Buchst. f)
    - über `999 999 999,99 EUR` (`≥ 100 000 000 000` Cent): keine Verpflichtung (Buchst. g). -/
def betragAusfuehrungspflichtAnhang1fg (betragCent : Nat) : Bool :=
  1 ≤ betragCent && betragCent ≤ hoechstbetragPflichtAnhang1gCent

theorem betragAusfuehrungspflicht_iff (b : Nat) :
    betragAusfuehrungspflichtAnhang1fg b = true ↔ 1 ≤ b ∧ b ≤ 99999999999 := by
  unfold betragAusfuehrungspflichtAnhang1fg hoechstbetragPflichtAnhang1gCent
  simp only [Bool.and_eq_true, decide_eq_true_eq]

/-- Struktureller Kantencheck zu Anhang Nr. 1 Buchst. f–g (`0`/`1` Cent und Höchstbetrag). -/
theorem betragAusfuehrungspflicht_beidseitige_grenzen :
    betragAusfuehrungspflichtAnhang1fg 0 = false ∧
    betragAusfuehrungspflichtAnhang1fg 1 = true ∧
    betragAusfuehrungspflichtAnhang1fg 99999999999 = true ∧
    betragAusfuehrungspflichtAnhang1fg 100000000000 = false := by
  decide

/-- Art. 8 Abs. 1–2: Ist ein multilaterales Interbankenentgelt (MIF) für eine Lastschrift zulässig?
    Pro regulärer Lastschrift stets verboten (`.nein`); für R-Transaktionen nur zulässig, wenn
    sämtliche Voraussetzungen des Art. 8 Abs. 2 Buchst. a–e (strikte Kostenbasis, keine
    Doppelbelastung, keine günstigere tragfähige Alternative) erfüllt sind (`Option Bool`). -/
def mifLastschriftZulaessigArt8 (istRTransaktion : Bool) (voraussetzungenArt8Abs2 : Option Bool) :
    Ergebnis :=
  if !istRTransaktion then
    .nein
  else
    optionBoolZuErgebnis voraussetzungenArt8Abs2

theorem mifLastschrift_regulaer_stets_verboten (v : Option Bool) :
    mifLastschriftZulaessigArt8 false v = .nein := rfl

/-! ## Zugänglichkeit von Zahlungen / IBAN-Diskriminierungsverbot (Art. 9) -/

/-- Wer gibt den Mitgliedstaat des Zahlungskontos vor? -/
inductive IbanVorgabeRolle where
  /-- Art. 9 Abs. 1: Der Zahler gibt bei einer Euro-Überweisung vor, in welchem Mitgliedstaat das
      Zahlungskonto des Zahlungsempfängers zu führen ist (z. B. Arbeitgeber verlangt Inlands-IBAN). -/
  | zahlerBeiUeberweisung
  /-- Art. 9 Abs. 2 Alt. 1: Der Zahlungsempfänger gibt bei Annahme einer Euro-Überweisung vor, in
      welchem Mitgliedstaat das Zahlungskonto des Zahlers zu führen ist. -/
  | empfaengerBeiUeberweisung
  /-- Art. 9 Abs. 2 Alt. 2: Der Zahlungsempfänger gibt beim Einzug per Euro-Lastschrift vor, in
      welchem Mitgliedstaat das Zahlungskonto des Zahlers zu führen ist. -/
  | empfaengerBeiLastschrift
deriving DecidableEq, Repr

/-- Explizite Lesarten zur Reichweite des Vorgabeverbots in Art. 9 Abs. 2 bei mittelbaren
    Wohnsitzerfordernissen für SEPA-Lastschriften (**EuGH, Urteil vom 5. 9. 2019, Rs. C-28/18,
    *VKI / Deutsche Bahn*, ECLI:EU:C:2019:673, Rn. 29–36**):
    - `strengerWortlautNurKontostaat`: Beschränkung auf ausdrückliche Vorgaben des Mitgliedstaats,
      in dem das Zahlungskonto zu führen ist (`gibtKontoMitgliedstaatVor`).
    - `eughC28_18InklMittelbareWohnsitzvorgabe`: Verbindliche Auslegung nach EuGH Rs. C-28/18 —
      auch eine Vertragsklausel, die die Zahlung per SEPA-Lastschrift von einem inländischen
      Wohnsitz des Zahlers abhängig macht (`mittelbareVorgabeWohnsitz`), wirkt überwiegend zulasten
      ausländischer Zahlungskonten und ist nach Art. 9 Abs. 2 verboten. -/
inductive LesartArt9Wohnsitzklausel where
  | strengerWortlautNurKontostaat
  | eughC28_18InklMittelbareWohnsitzvorgabe
deriving DecidableEq, Repr

/-- Eingaben zur Prüfung des IBAN-Diskriminierungsverbots nach Art. 9 Abs. 1 und 2. -/
structure IbanDiskriminierungAnfrageArt9 where
  /-- Anwendungsbereich der SEPA-VO (Art. 1). -/
  geltung : GeltungsAnfrageSEPA
  /-- Rolle der vorgebenden Partei und Zahlungsart (Art. 9 Abs. 1 oder Abs. 2). -/
  rolle : IbanVorgabeRolle
  /-- Gibt die Partei ausdrücklich vor, in welchem Mitgliedstaat das gegnerische Zahlungskonto zu
      führen ist (z. B. Ablehnung einer EU-IBAN mit ausländischem Länderpräfix)? -/
  gibtKontoMitgliedstaatVor : Bool
  /-- Art. 9 Abs. 2 i. V. m. EuGH Rs. C-28/18 (*VKI / Deutsche Bahn*): Verlangt der
      Zahlungsempfänger bei einer SEPA-Lastschrift (ohne ausdrückliche IBAN-Ländervorgabe)
      einen inländischen Wohnsitz des Zahlers als mittelbare Vorgabe des Kontomitgliedstaats? -/
  mittelbareVorgabeWohnsitz : Bool := false
  /-- Staat, in dem das Zahlungskonto der anderen Partei geführt wird (muss innerhalb der Union
      liegen: „Inhaber eines Zahlungskontos innerhalb der Union“). -/
  kontoStaat : Staat
  /-- Prüfung der Erreichbarkeit dieses Kontos gemäß Art. 3 („sofern das Zahlungskonto gemäß
      Artikel 3 erreichbar ist“). -/
  erreichbarkeit : ErreichbarkeitAnfrageArt3
deriving DecidableEq, Repr

/-- Prüft die sachliche Passung zwischen `IbanVorgabeRolle` und `ZahlungsartSEPA`. -/
def rollePasstZuZahlungsart : IbanVorgabeRolle → ZahlungsartSEPA → Bool
  | .zahlerBeiUeberweisung, .ueberweisung => true
  | .zahlerBeiUeberweisung, .echtzeitueberweisung => true
  | .empfaengerBeiUeberweisung, .ueberweisung => true
  | .empfaengerBeiUeberweisung, .echtzeitueberweisung => true
  | .empfaengerBeiLastschrift, .lastschrift => true
  | _, _ => false

/-- Prüft, ob eine verbotene Kontostaat-Vorgabe (ausdrücklich oder — unter der EuGH-Lesart
    C-28/18 bei SEPA-Lastschrift — mittelbar über ein Wohnsitzerfordernis) vorliegt. -/
def vorgabeTatbestandArt9 (lWohnsitz : LesartArt9Wohnsitzklausel)
    (a : IbanDiskriminierungAnfrageArt9) : Bool :=
  a.gibtKontoMitgliedstaatVor ||
    (lWohnsitz == .eughC28_18InklMittelbareWohnsitzvorgabe &&
      a.rolle == .empfaengerBeiLastschrift &&
      a.mittelbareVorgabeWohnsitz)

/-- Art. 9 Abs. 1 und 2: Ist die Vorgabe des Mitgliedstaats des Zahlungskontos
    (unmittelbare IBAN-Diskriminierung oder — unter EuGH C-28/18 — mittelbares
    Wohnsitzerfordernis bei SEPA-Lastschriften) verboten? -/
def ibanDiskriminierungVerbotenArt9
    (lWohnsitz : LesartArt9Wohnsitzklausel)
    (lB2b : LesartArt9ErreichbarkeitB2B)
    (a : IbanDiskriminierungAnfrageArt9) : Ergebnis :=
  if !vorgabeTatbestandArt9 lWohnsitz a then
    .nein
  else if !a.kontoStaat.istEU then
    .nein
  else if !rollePasstZuZahlungsart a.rolle a.geltung.zahlungsart then
    .nein
  else if a.erreichbarkeit.zahlungsart != a.geltung.zahlungsart then
    .nein
  else
    ergebnisUnd (verordnungAnwendbar a.geltung) (erreichbarkeitFuerArt9 lB2b a.erreichbarkeit)

/-- Kernbeispiel Art. 9 Abs. 2: Ein deutscher Energieversorger lehnt für eine Euro-SEPA-Basislastschrift
    eine spanische IBAN eines Kunden ab — verboten nach Art. 9 Abs. 2. -/
def beispielIbanDiskriminierungLastschrift : IbanDiskriminierungAnfrageArt9 where
  geltung :=
    { waehrung := .euro
    , zahlungsart := .lastschrift
    , zdlSitz := .zweiZdl (.mitgliedstaat .ES) (.mitgliedstaat .DE)
    , ausnahme := .keineAusnahme }
  rolle := .empfaengerBeiLastschrift
  gibtKontoMitgliedstaatVor := true
  mittelbareVorgabeWohnsitz := false
  kontoStaat := .mitgliedstaat .ES
  erreichbarkeit :=
    { zahlungsart := .lastschrift
    , fuerInlandszahlungErreichbar := true
    , fuerVerbraucherAlsZahlerVerfuegbar := some true }

/-- Struktureller Beispielcheck zu Art. 9 Abs. 2 (ausdrückliche IBAN-Ablehnung einer spanischen
    Basislastschrift — unter allen Lesarten verboten). -/
theorem beispiel_iban_diskriminierung_lastschrift_verboten
    (lWohnsitz : LesartArt9Wohnsitzklausel) (lB2b : LesartArt9ErreichbarkeitB2B) :
    ibanDiskriminierungVerbotenArt9 lWohnsitz lB2b
      beispielIbanDiskriminierungLastschrift = .ja := by
  cases lWohnsitz <;> cases lB2b <;> rfl

/-- Struktureller Beispielcheck zu Art. 9 Abs. 1: Ein Arbeitgeber oder eine Behörde verweigert
    Gehaltsüberweisung in Euro auf ein erreichbares französisches Bankkonto — unter allen Lesarten
    verboten. -/
theorem beispiel_iban_diskriminierung_arbeitgeber_art9Abs1
    (lWohnsitz : LesartArt9Wohnsitzklausel) (lB2b : LesartArt9ErreichbarkeitB2B) :
    ibanDiskriminierungVerbotenArt9 lWohnsitz lB2b
      { geltung :=
          { waehrung := .euro
          , zahlungsart := .ueberweisung
          , zdlSitz := .zweiZdl (.mitgliedstaat .DE) (.mitgliedstaat .FR)
          , ausnahme := .keineAusnahme }
      , rolle := .zahlerBeiUeberweisung
      , gibtKontoMitgliedstaatVor := true
      , mittelbareVorgabeWohnsitz := false
      , kontoStaat := .mitgliedstaat .FR
      , erreichbarkeit :=
          { zahlungsart := .ueberweisung
          , fuerInlandszahlungErreichbar := true
          , fuerVerbraucherAlsZahlerVerfuegbar := none } } = .ja := by
  cases lWohnsitz <;> cases lB2b <;> rfl

/-- Konkreter Zeuge zu **EuGH, Urteil vom 5. 9. 2019, Rs. C-28/18 (*VKI / Deutsche Bahn*,
    ECLI:EU:C:2019:673)**: Ein deutscher Online-Ticketshop akzeptiert formal beliebige SEPA-IBANs
    (`gibtKontoMitgliedstaatVor := false`), knüpft die Zahlung per SEPA-Basislastschrift aber an
    einen Wohnsitz des Zahlers in Deutschland (`mittelbareVorgabeWohnsitz := true`), sodass ein
    Verbraucher mit österreichischem Zahlungskonto (`.AT`) ausgeschlossen wird. -/
def beispielOnlineTicketshopWohnsitzklausel : IbanDiskriminierungAnfrageArt9 where
  geltung :=
    { waehrung := .euro
    , zahlungsart := .lastschrift
    , zdlSitz := .zweiZdl (.mitgliedstaat .AT) (.mitgliedstaat .DE)
    , ausnahme := .keineAusnahme }
  rolle := .empfaengerBeiLastschrift
  gibtKontoMitgliedstaatVor := false
  mittelbareVorgabeWohnsitz := true
  kontoStaat := .mitgliedstaat .AT
  erreichbarkeit :=
    { zahlungsart := .lastschrift
    , fuerInlandszahlungErreichbar := true
    , fuerVerbraucherAlsZahlerVerfuegbar := some true }

/-- Divergenztheorem zu **EuGH Rs. C-28/18 (*VKI / Deutsche Bahn*)** am konkreten Zeugen
    (`beispielOnlineTicketshopWohnsitzklausel`):
    - Nach dem bloßen Wortlaut des Art. 9 Abs. 2 (`strengerWortlautNurKontostaat`) wäre mangels
      ausdrücklicher Kontostaat-Vorgabe kein Verstoß gegeben (`.nein`).
    - Nach der verbindlichen EuGH-Auslegung (`eughC28_18InklMittelbareWohnsitzvorgabe`) ist das
      mittelbare Wohnsitzerfordernis bei der SEPA-Lastschrift nach Art. 9 Abs. 2 verboten (`.ja`). -/
theorem art9Abs2_eughC28_18_wohnsitzklausel_divergenz
    (lB2b : LesartArt9ErreichbarkeitB2B) :
    ibanDiskriminierungVerbotenArt9 .strengerWortlautNurKontostaat lB2b
      beispielOnlineTicketshopWohnsitzklausel = .nein ∧
    ibanDiskriminierungVerbotenArt9 .eughC28_18InklMittelbareWohnsitzvorgabe lB2b
      beispielOnlineTicketshopWohnsitzklausel = .ja := by
  cases lB2b <;> decide

/-- Allgemeines Divergenztheorem zu **EuGH Rs. C-28/18 (*VKI / Deutsche Bahn*)**: Für jede
    anwendbare, erreichbare EU-SEPA-Lastschrift ohne ausdrückliche Kontostaat-Vorgabe, aber mit
    mittelbarem Wohnsitzerfordernis, fallen strenger Wortlaut (`.nein`) und EuGH-Auslegung
    (`.ja`) auseinander. -/
theorem art9Abs2_eughC28_18_wohnsitzklausel_allgemein
    (lB2b : LesartArt9ErreichbarkeitB2B) (a : IbanDiskriminierungAnfrageArt9)
    (hRolle : a.rolle = .empfaengerBeiLastschrift)
    (hZahl : a.geltung.zahlungsart = .lastschrift)
    (hErrZahl : a.erreichbarkeit.zahlungsart = .lastschrift)
    (hNichtDirekt : a.gibtKontoMitgliedstaatVor = false)
    (hMittelbar : a.mittelbareVorgabeWohnsitz = true)
    (hEu : a.kontoStaat.istEU = true)
    (hGelt : verordnungAnwendbar a.geltung = .ja)
    (hErr : erreichbarkeitFuerArt9 lB2b a.erreichbarkeit = .ja) :
    ibanDiskriminierungVerbotenArt9 .strengerWortlautNurKontostaat lB2b a = .nein ∧
    ibanDiskriminierungVerbotenArt9 .eughC28_18InklMittelbareWohnsitzvorgabe lB2b a = .ja := by
  simp [ibanDiskriminierungVerbotenArt9, vorgabeTatbestandArt9, rollePasstZuZahlungsart,
        hRolle, hZahl, hErrZahl, hNichtDirekt, hMittelbar, hEu, hGelt, hErr, ergebnisUnd]

/-- Konkreter Zeuge für reine B2B-Lastschriften im Spannungsfeld von Art. 3 Abs. 3 und Art. 9
    Abs. 2: Ein deutscher Zahlungsempfänger lehnt ein spanisches Geschäftskonto für eine reine
    SEPA-B2B-Lastschrift ab, obwohl die spanische Bank tatsächlich (freiwillig) am unionsweiten
    SEPA-B2B-Lastschriftverfahren teilnimmt (`tatsaechlichUeberB2bVerfahrenErreichbar := some true`). -/
def beispielB2bLastschriftSpanischeBank : IbanDiskriminierungAnfrageArt9 where
  geltung :=
    { waehrung := .euro
    , zahlungsart := .lastschrift
    , zdlSitz := .zweiZdl (.mitgliedstaat .ES) (.mitgliedstaat .DE)
    , ausnahme := .keineAusnahme }
  rolle := .empfaengerBeiLastschrift
  gibtKontoMitgliedstaatVor := true
  mittelbareVorgabeWohnsitz := false
  kontoStaat := .mitgliedstaat .ES
  erreichbarkeit :=
    { zahlungsart := .lastschrift
    , fuerInlandszahlungErreichbar := true
    , fuerVerbraucherAlsZahlerVerfuegbar := some false
    , tatsaechlichUeberB2bVerfahrenErreichbar := some true }

/-- Divergenz zu Art. 9 Abs. 2 i. V. m. Art. 3 Abs. 3 bei reinen B2B-Lastschriften (konkreter Fall:
    spanische Bank im SEPA-B2B-Verfahren):
    - Unter der strengen normativen Lesart (`normativePflichtArt3Abs3`, Anknüpfung an
      `erreichbarkeitPflichtArt3`) entfällt wegen Art. 3 Abs. 3 die Erreichbarkeitspflicht und
      damit Art. 9 Abs. 2 (`.nein`).
    - Unter der funktionalen Lesart (`tatsaechlicheB2bErreichbarkeit`) greift Art. 9 Abs. 2, wenn
      die spanische Bank tatsächlich am B2B-Verfahren teilnimmt (`.ja`), verneint bei fehlender
      Teilnahme (`.nein`) und bleibt bei ungeklärter Teilnahme ehrlich `.offen`. -/
theorem art9Abs2_b2b_lastschrift_erreichbarkeitsgrenze
    (lWohnsitz : LesartArt9Wohnsitzklausel) :
    ibanDiskriminierungVerbotenArt9 lWohnsitz .normativePflichtArt3Abs3
      beispielB2bLastschriftSpanischeBank = .nein ∧
    ibanDiskriminierungVerbotenArt9 lWohnsitz .tatsaechlicheB2bErreichbarkeit
      beispielB2bLastschriftSpanischeBank = .ja ∧
    ibanDiskriminierungVerbotenArt9 lWohnsitz .tatsaechlicheB2bErreichbarkeit
      { beispielB2bLastschriftSpanischeBank with
        erreichbarkeit :=
          { beispielB2bLastschriftSpanischeBank.erreichbarkeit with
            tatsaechlichUeberB2bVerfahrenErreichbar := some false } } = .nein ∧
    ibanDiskriminierungVerbotenArt9 lWohnsitz .tatsaechlicheB2bErreichbarkeit
      { beispielB2bLastschriftSpanischeBank with
        erreichbarkeit :=
          { beispielB2bLastschriftSpanischeBank.erreichbarkeit with
            tatsaechlichUeberB2bVerfahrenErreichbar := none } } = .offen := by
  cases lWohnsitz <;> decide

/-- Allgemeine Divergenz zu Art. 9 Abs. 2 i. V. m. Art. 3 Abs. 3 für beliebige EU-Mitgliedstaaten
    `zMs`, `eMs`, wenn der Zahler-ZDL tatsächlich am B2B-Lastschriftverfahren teilnimmt. -/
theorem art9Abs2_b2b_lastschrift_erreichbarkeitsgrenze_allgemein
    (lWohnsitz : LesartArt9Wohnsitzklausel) (zMs eMs : Mitgliedstaat) :
    let anfrage : IbanDiskriminierungAnfrageArt9 :=
      { geltung :=
          { waehrung := .euro
          , zahlungsart := .lastschrift
          , zdlSitz := .zweiZdl (.mitgliedstaat zMs) (.mitgliedstaat eMs)
          , ausnahme := .keineAusnahme }
      , rolle := .empfaengerBeiLastschrift
      , gibtKontoMitgliedstaatVor := true
      , mittelbareVorgabeWohnsitz := false
      , kontoStaat := .mitgliedstaat zMs
      , erreichbarkeit :=
          { zahlungsart := .lastschrift
          , fuerInlandszahlungErreichbar := true
          , fuerVerbraucherAlsZahlerVerfuegbar := some false
          , tatsaechlichUeberB2bVerfahrenErreichbar := some true } }
    ibanDiskriminierungVerbotenArt9 lWohnsitz .normativePflichtArt3Abs3 anfrage = .nein ∧
    ibanDiskriminierungVerbotenArt9 lWohnsitz .tatsaechlicheB2bErreichbarkeit anfrage = .ja := by
  cases lWohnsitz <;>
    simp [ibanDiskriminierungVerbotenArt9, vorgabeTatbestandArt9, Staat.istEU,
          rollePasstZuZahlungsart, verordnungAnwendbar, zdlInUnionArt1Abs1,
          erreichbarkeitFuerArt9, erreichbarkeitPflichtArt3, optionBoolZuErgebnis, ergebnisUnd]

/-- Drittstaats-IBAN (z. B. Schweiz `"CH"`): Art. 9 schützt unter allen Lesarten nur Konten
    „innerhalb der Union“. -/
theorem art9_drittstaatskonto_nicht_erfasst (lWohnsitz : LesartArt9Wohnsitzklausel)
    (lB2b : LesartArt9ErreichbarkeitB2B) (code : String) (a : IbanDiskriminierungAnfrageArt9)
    (h : a.kontoStaat = .drittstaat code) :
    ibanDiskriminierungVerbotenArt9 lWohnsitz lB2b a = .nein := by
  cases hv : vorgabeTatbestandArt9 lWohnsitz a <;>
    simp [ibanDiskriminierungVerbotenArt9, h, hv, Staat.istEU]

/-! ## Cross-Act-Brücke: Art. 9 SEPA-VO vs. Art. 5 Abs. 1 Geoblocking-VO (VO (EU) 2018/302) -/

/-- Vergleichendes Ergebnis der Zahlungsdiskriminierungsprüfung nach Art. 9 SEPA-VO einerseits
    und Art. 5 Abs. 1 Geoblocking-VO (`EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1`)
    andererseits. -/
structure VergleichSepaVsGeoblocking where
  verbotenNachSepaArt9 : Ergebnis
  verbotenNachGeoblockingArt5 : Ergebnis
deriving DecidableEq, Repr

/-- Wertet beide Verbotsnormen parallel für zusammengehörige Sachverhaltsanfragen aus. -/
def pruefeSepaUndGeoblocking
    (lWohnsitz : LesartArt9Wohnsitzklausel)
    (lB2b : LesartArt9ErreichbarkeitB2B)
    (sepaAnfrage : IbanDiskriminierungAnfrageArt9)
    (geoLesart : EuLawLean.Geoblocking.LesartB2BDualPurpose)
    (geoAnfrage : EuLawLean.Geoblocking.ZahlungsAnfrageArt5) : VergleichSepaVsGeoblocking where
  verbotenNachSepaArt9 := ibanDiskriminierungVerbotenArt9 lWohnsitz lB2b sepaAnfrage
  verbotenNachGeoblockingArt5 :=
    EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1 geoLesart geoAnfrage

/-- Trennungsrichtung 1a (SEPA greift, Geoblocking greift NICHT — Sektorausnahme nach Art. 1 Abs. 3
    Geoblocking-VO): Bei einer Euro-SEPA-Basislastschrift für einen vom Anwendungsbereich der
    Geoblocking-VO ausgeschlossenen Telekommunikationsvertrag (`elektronischeKommunikation`,
    Art. 1 Abs. 3 Geoblocking-VO i. V. m. Art. 2 Abs. 2 Buchst. c RL 2006/123/EG) verneint Art. 5
    Abs. 1 Geoblocking-VO ein Verbot (`.nein`), während Art. 9 Abs. 2 SEPA-VO die Ablehnung der
    spanischen EU-IBAN unter allen Lesarten verbietet (`.ja`). -/
theorem sepa_greift_wo_geoblocking_ausgeschlossen_sektor
    (lWohnsitz : LesartArt9Wohnsitzklausel) (lB2b : LesartArt9ErreichbarkeitB2B)
    (geoLesart : EuLawLean.Geoblocking.LesartB2BDualPurpose) :
    pruefeSepaUndGeoblocking
      lWohnsitz lB2b
      beispielIbanDiskriminierungLastschrift
      geoLesart
      { geltung :=
          { taetigkeit := .elektronischeKommunikation
          , kundenKategorie := .verbraucher (.mitgliedstaat .DE) (.mitgliedstaat .DE)
          , erwerbInnerhalbDerUnion := true
          , verwendungszweck := .ausschliesslichEndnutzung
          , anbieterSitz := .mitgliedstaat .DE
          , reinInlaendischerSachverhalt := false
          , stichtag := 20250501 }
      , zahlungsart := .lastschrift
      , akzeptierteMethodeMarkeUndKategorie := true
      , authentifizierungPsd2Erfuellt := some true
      , akzeptierteWaehrung := true
      , unterschiedlicheZahlungsbedingungen := true
      , grund := .standortZahlungskonto (.mitgliedstaat .ES) } =
    { verbotenNachSepaArt9 := .ja, verbotenNachGeoblockingArt5 := .nein } := by
  cases lWohnsitz <;> cases lB2b <;> cases geoLesart <;> rfl

/-- Trennungsrichtung 1b (SEPA greift bei B2B-Weiterverkauf, Geoblocking greift NICHT):
    Ein in Spanien niedergelassenes Unternehmen erwirbt von einem deutschen Lieferanten Waren zum
    Weiterverkauf (`weiterverkaufOderVerarbeitung`, grenzüberschreitender Sachverhalt) und zahlt
    per Euro-SEPA-Überweisung von seinem spanischen Geschäftskonto. Art. 2 Nr. 13 Geoblocking-VO
    schließt B2B-Käufer außerhalb ausschließlicher Endnutzung vom Kundenbegriff aus (`.nein`),
    während Art. 9 Abs. 2 Alt. 1 i. V. m. Art. 3 Abs. 1 SEPA-VO die Vorgabe einer deutschen IBAN
    für Euro-Überweisungen auch im B2B-Weiterverkauf verbietet (`.ja`). -/
theorem sepa_greift_wo_geoblocking_b2b_weiterverkauf
    (lWohnsitz : LesartArt9Wohnsitzklausel) (lB2b : LesartArt9ErreichbarkeitB2B)
    (geoLesart : EuLawLean.Geoblocking.LesartB2BDualPurpose) :
    pruefeSepaUndGeoblocking
      lWohnsitz lB2b
      { geltung :=
          { waehrung := .euro
          , zahlungsart := .ueberweisung
          , zdlSitz := .zweiZdl (.mitgliedstaat .ES) (.mitgliedstaat .DE)
          , ausnahme := .keineAusnahme }
      , rolle := .empfaengerBeiUeberweisung
      , gibtKontoMitgliedstaatVor := true
      , mittelbareVorgabeWohnsitz := false
      , kontoStaat := .mitgliedstaat .ES
      , erreichbarkeit :=
          { zahlungsart := .ueberweisung
          , fuerInlandszahlungErreichbar := true
          , fuerVerbraucherAlsZahlerVerfuegbar := none } }
      geoLesart
      { geltung :=
          { taetigkeit := .allgemeineWareOderDienstleistung
          , kundenKategorie := .unternehmen (.mitgliedstaat .ES)
          , erwerbInnerhalbDerUnion := true
          , verwendungszweck := .weiterverkaufOderVerarbeitung
          , anbieterSitz := .mitgliedstaat .DE
          , reinInlaendischerSachverhalt := false
          , stichtag := 20250501 }
      , zahlungsart := .ueberweisung
      , akzeptierteMethodeMarkeUndKategorie := true
      , authentifizierungPsd2Erfuellt := some true
      , akzeptierteWaehrung := true
      , unterschiedlicheZahlungsbedingungen := true
      , grund := .standortZahlungskonto (.mitgliedstaat .ES) } =
    { verbotenNachSepaArt9 := .ja, verbotenNachGeoblockingArt5 := .nein } := by
  cases lWohnsitz <;> cases lB2b <;> cases geoLesart <;> rfl

/-- Trennungsrichtung 1c (SEPA greift bei ungeklärter PSD2-SCA, Geoblocking bleibt `.offen`):
    Im Anwendungsbereich beider Verordnungen hängt Art. 5 Abs. 1 Buchst. b Geoblocking-VO von der
    Erfüllung der PSD2-Authentifizierungsanforderungen ab (`none → .offen`), während Art. 9 Abs. 2
    SEPA-VO für die Euro-Basislastschrift allein an die Erreichbarkeit nach Art. 3 anknüpft und
    bereits `.ja` ergibt. -/
theorem sepa_art9_unabhaengig_von_geoblocking_sca
    (lWohnsitz : LesartArt9Wohnsitzklausel) (lB2b : LesartArt9ErreichbarkeitB2B)
    (geoLesart : EuLawLean.Geoblocking.LesartB2BDualPurpose) :
    pruefeSepaUndGeoblocking
      lWohnsitz lB2b
      beispielIbanDiskriminierungLastschrift
      geoLesart
      { geltung :=
          { taetigkeit := .allgemeineWareOderDienstleistung
          , kundenKategorie := .verbraucher (.mitgliedstaat .ES) (.mitgliedstaat .ES)
          , erwerbInnerhalbDerUnion := true
          , verwendungszweck := .ausschliesslichEndnutzung
          , anbieterSitz := .mitgliedstaat .DE
          , reinInlaendischerSachverhalt := false
          , stichtag := 20250501 }
      , zahlungsart := .lastschrift
      , akzeptierteMethodeMarkeUndKategorie := true
      , authentifizierungPsd2Erfuellt := none
      , akzeptierteWaehrung := true
      , unterschiedlicheZahlungsbedingungen := true
      , grund := .standortZahlungskonto (.mitgliedstaat .ES) } =
    { verbotenNachSepaArt9 := .ja, verbotenNachGeoblockingArt5 := .offen } := by
  cases lWohnsitz <;> cases lB2b <;> cases geoLesart <;> rfl

/-- Trennungsrichtung 2 (Geoblocking greift, SEPA greift NICHT — Nicht-Euro-Währung):
    Bei einer vom schwedischen Anbieter akzeptierten Überweisung eines polnischen Verbrauchers in
    Schwedischen Kronen (`SEK`) greift Art. 9 Abs. 2 SEPA-VO mangels Euro-Währung (Art. 1 Abs. 1
    SEPA-VO) nicht (`.nein`), während Art. 5 Abs. 1 Geoblocking-VO die Ungleichbehandlung wegen
    des Kontostandorts in Polen verbietet (`.ja`). -/
theorem geoblocking_greift_wo_sepa_nicht_euro
    (lWohnsitz : LesartArt9Wohnsitzklausel) (lB2b : LesartArt9ErreichbarkeitB2B)
    (geoLesart : EuLawLean.Geoblocking.LesartB2BDualPurpose) :
    pruefeSepaUndGeoblocking
      lWohnsitz lB2b
      { geltung :=
          { waehrung := .sonstigeWaehrung "SEK"
          , zahlungsart := .ueberweisung
          , zdlSitz := .zweiZdl (.mitgliedstaat .PL) (.mitgliedstaat .SE)
          , ausnahme := .keineAusnahme }
      , rolle := .empfaengerBeiUeberweisung
      , gibtKontoMitgliedstaatVor := true
      , mittelbareVorgabeWohnsitz := false
      , kontoStaat := .mitgliedstaat .PL
      , erreichbarkeit :=
          { zahlungsart := .ueberweisung
          , fuerInlandszahlungErreichbar := true
          , fuerVerbraucherAlsZahlerVerfuegbar := none } }
      geoLesart
      { geltung :=
          { taetigkeit := .allgemeineWareOderDienstleistung
          , kundenKategorie := .verbraucher (.mitgliedstaat .PL) (.mitgliedstaat .PL)
          , erwerbInnerhalbDerUnion := true
          , verwendungszweck := .ausschliesslichEndnutzung
          , anbieterSitz := .mitgliedstaat .SE
          , reinInlaendischerSachverhalt := false
          , stichtag := 20250501 }
      , zahlungsart := .ueberweisung
      , akzeptierteMethodeMarkeUndKategorie := true
      , authentifizierungPsd2Erfuellt := some true
      , akzeptierteWaehrung := true
      , unterschiedlicheZahlungsbedingungen := true
      , grund := .standortZahlungskonto (.mitgliedstaat .PL) } =
    { verbotenNachSepaArt9 := .nein, verbotenNachGeoblockingArt5 := .ja } := by
  cases lWohnsitz <;> cases lB2b <;> cases geoLesart <;> rfl

/-! ## Übergangsbestimmungen (Art. 16, insb. Abs. 1, 2, 8 und 9) -/

/-- Ende der Migrations-Schonfrist nach Art. 16 Abs. 1 UAbs. 1 (eingefügt durch VO (EU) Nr. 248/2014):
    1. August 2014 (`20140801`), Sanktionsanwendung ab 2. August 2014 (`20140802`). -/
def stichtagMigrationSchonfristEndeArt16Abs1 : DatumZahl := 20140801
def stichtagMigrationSanktionBeginnArt16Abs1 : DatumZahl := 20140802

/-- Ende der Übergangsfrist für Nicht-Euro-Mitgliedstaaten zu Art. 3–5 nach Art. 16 Abs. 2 und 8:
    31. Oktober 2016. -/
def stichtagNichtEuroAltUebergangArt16Abs2_8 : DatumZahl := 20161031

/-- Stichtagsgrenze für die Euro-Beitritts-Übergangsregel des Art. 16 Abs. 9:
    Einführung des Euro vor dem 9. April 2027 (`20270409`). -/
def stichtagEuroBeitrittGrenzeArt16Abs9 : DatumZahl := 20270409

/-- Berechnet nach Art. 16 Abs. 9 den maßgeblichen Umsetzungsstichtag für Art. 5a, 5b oder 5c in
    einem Mitgliedstaat, der den Euro vor dem 9. April 2027 einführt:
    - innerhalb eines Jahres nach Euro-Einführung (`einJahrNachBeitritt`),
    - spätestens zum entsprechenden Nicht-Euro-Termin (`nichtEuroTermin`),
    - jedoch nicht früher als der entsprechende Euro-Termin (`euroTermin`). -/
def stichtagNachArt16Abs9 (beitrittsDatum einJahrNachBeitritt euroTermin nichtEuroTermin : DatumZahl) :
    DatumZahl :=
  if beitrittsDatum < stichtagEuroBeitrittGrenzeArt16Abs9 then
    max euroTermin (min einJahrNachBeitritt nichtEuroTermin)
  else
    nichtEuroTermin

/-- Struktureller Tabellencheck zu Art. 16 Abs. 9 (u. a. Beispiel Bulgarien: Euro-Beitritt zum
    1. 1. 2026, ein Jahr danach = 1. 1. 2027):
    - Für Art. 5a Empfang (Euro: `20250109`, Nicht-Euro: `20270109`) ergibt Art. 16 Abs. 9 den
      **1. 1. 2027** (`20270101`, 8 Tage früher als Nicht-Euro-MS).
    - Für Art. 5a Versendung & Art. 5c VoP (Euro: `20251009`, Nicht-Euro: `20270709`) ergibt
      Art. 16 Abs. 9 ebenfalls den **1. 1. 2027** (`20270101`, über 6 Monate früher als
      Nicht-Euro-MS).
    - Bei einem hypothetischen Beitritt am 1. 7. 2024 (`einJahrNachBeitritt = 20250701`) begrenzt
      Satz 2 nach unten auf den Euro-Termin `20251009`; ab Beitritt `20270409` gilt der reguläre
      Nicht-Euro-Termin `20270709`. -/
theorem art16Abs9_beispiele :
    stichtagNachArt16Abs9 20260101 20270101 20250109 20270109 = 20270101 ∧
    stichtagNachArt16Abs9 20260101 20270101 20251009 20270709 = 20270101 ∧
    stichtagNachArt16Abs9 20240701 20250701 20251009 20270709 = 20251009 ∧
    stichtagNachArt16Abs9 20270409 20280409 20251009 20270709 = 20270709 := by
  decide

/-- Strukturelle Eigenschaft des Art. 16 Abs. 9: Sofern `euroTermin ≤ nichtEuroTermin`, liegt der
    berechnete Stichtag stets im Intervall `[euroTermin, nichtEuroTermin]`. -/
theorem stichtagNachArt16Abs9_intervall
    (beitritt einJahr euroT nichtEuroT : DatumZahl) (h : euroT ≤ nichtEuroT) :
    euroT ≤ stichtagNachArt16Abs9 beitritt einJahr euroT nichtEuroT ∧
    stichtagNachArt16Abs9 beitritt einJahr euroT nichtEuroT ≤ nichtEuroT := by
  unfold stichtagNachArt16Abs9
  split
  · constructor
    · exact Nat.le_max_left _ _
    · exact Nat.max_le.mpr ⟨h, Nat.min_le_right _ _⟩
  · exact ⟨h, Nat.le_refl _⟩

end EuLawLean.SEPA
