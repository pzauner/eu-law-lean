import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# PPWR: Stoffe, Recyclingfähigkeit und Mindestrezyklatanteil (Art. 5, 6, 7, 70, 71 VO (EU) 2025/40)

Fassung: Amtsblatt der EU L 2025/40 vom 22. 1. 2025 (`32025R0040`).

Modelliert:
* Art. 5 Abs. 4 i. V. m. Art. 70 Abs. 3 und Art. 71: Schwermetallgrenze (Summe Blei, Cadmium,
  Quecksilber, Chrom VI ≤ 100 mg/kg) ab 12. August 2026; Ausnahmen für geschlossene Kreisläufe nach
  den fortgeltenden Beschlüssen 2001/171/EG und 2009/292/EG werden als Parameter übergeben und
  führen zu `Ergebnis.offen`.
* Art. 5 Abs. 5: PFAS-Grenzwerte für Lebensmittelkontaktverpackungen ab 12. August 2026
  (25 ppb einzeln, 250 ppb Summe ohne polymere PFAS, 50 ppm gesamt inkl. polymere PFAS).
* Art. 6 Abs. 2 UAbs. 1 Buchst. b und UAbs. 5, Abs. 3, 10, 11 sowie Anhang II Tabelle 3:
  Leistungsstufen A (≥ 95 %), B (≥ 80 %), C (≥ 70 %) ab dem 1. Januar 2030 oder 24 Monate nach
  Inkrafttreten der delegierten Rechtsakte nach Art. 6 Abs. 4 (je nachdem, welcher Zeitpunkt der
  spätere ist), Recycling in großem Maßstab (RaS) ab dem 1. Januar 2035 oder fünf Jahre nach
  Inkrafttreten der Durchführungsrechtsakte nach Art. 6 Abs. 5 (je nachdem, welcher Zeitpunkt der
  spätere ist), Wegfall von Stufe C ab dem 1. Januar 2038, Innovationsausnahme (bis zu fünf Jahre
  ab Ablauf des Kalenderjahres des Inverkehrbringens) und Ausnahmenkatalog nach Art. 6 Abs. 11
  Buchst. a bis g (Primärverpackungen für Arzneimittel; kontaktempfindliche Verpackungen für
  Medizinprodukte, In-vitro-Diagnostika und Säuglingsnahrung/besondere medizinische Zwecke;
  zur Qualitätserhaltung notwendige äußere Arzneimittelumhüllungen; Gefahrgutverpackungen;
  Verkaufsverpackungen aus leichtem Holz, Kork, Textil, Gummi, Keramik, Porzellan oder Wachs).
* Art. 7 Abs. 1, 2, 4, 5: Mindestrezyklatanteil in Kunststoffverpackungen (als Jahresdurchschnitt
  je Fertigungsbetrieb, Verpackungsart und -format) ab dem 1. Januar 2030 oder drei Jahre nach
  Inkrafttreten des Durchführungsrechtsakts nach Art. 7 Abs. 8 (je nachdem, welcher Zeitpunkt der
  spätere ist) sowie ab dem 1. Januar 2040, Ausnahmen nach Abs. 4 Buchst. a bis h,
  Lebensmittelsicherheitsausnahme nach Abs. 5 Buchst. a (als Parameter `Option Bool`) und
  Bagatellausnahme für Kunststoffanteile unter 5 % des Gesamtgewichts (Abs. 5 Buchst. b).

Nicht modelliert:
* Strengere oder ergänzende Stoffbeschränkungen aus anderen Unionsrechtsakten, die Art. 5 Abs. 4
  und 5 ausdrücklich unberührt lassen (insbesondere Anhang XVII der REACH-Verordnung (EG)
  Nr. 1907/2006, Verordnung (EG) Nr. 1935/2004 über Lebensmittelkontaktmaterialien und
  POP-Verordnung (EU) 2019/1021).
* Materieller Anwendungsbereich der nach Art. 70 Abs. 3 fortgeltenden Beschlüsse 2001/171/EG und
  2009/292/EG sowie künftige delegierte Rechtsakte nach Art. 5 Abs. 7 und 8.
* Inhaltliche Bemessung der Design-for-Recycling-Kriterien und RaS-Schwellenwerte durch delegierte
  Rechtsakte nach Art. 6 Abs. 4 bzw. Durchführungsrechtsakte nach Art. 6 Abs. 5 sowie der
  Berechnungs- und Überprüfungsmethode nach Art. 7 Abs. 8 bis 11; die dadurch möglichen
  Fristverschiebungen werden über optionale Beginn-Parameter (`Option DatumZahl`) abgebildet.
* Getrennte Sammlung und Sortierbarkeit nach Art. 6 Abs. 2 UAbs. 1 Buchst. b unabhängig von der
  RaS-Bewertung, behördliche Prüfung und Mitteilungspflicht bei innovativen Verpackungen
  (Art. 6 Abs. 10 UAbs. 2 bis 3) sowie EPR-Gebührenmodulation (Art. 6 Abs. 8).
* Herkunfts- und Gleichwertigkeitsanforderungen an Kunststoffabfälle und Drittlandsanlagen
  (Art. 7 Abs. 3, 9, 10) sowie delegierte Rechtsakte zu weiteren Ausnahmen oder
  Marktanpassungen (Art. 7 Abs. 12 und 13).
-/

namespace EuLawLean.PPWR

open EuLawLean

/-- Verordnung (EU) 2025/40 über Verpackungen und Verpackungsabfälle (PPWR). -/
def ppwrVO : Rechtsakt where
  celex := "32025R0040"
  kurz := "PPWR"
  titel := "Verordnung (EU) 2025/40 über Verpackungen und Verpackungsabfälle"
  fassung := "Amtsblatt vom 22. 1. 2025"

def art5_4 : Zitat := zitat "32025R0040" "Art. 5 Abs. 4"
  "Unbeschadet der Beschränkungen für chemische Stoffe gemäß Anhang XVII der Verordnung (EG) \
  Nr. 1907/2006 oder gegebenenfalls der Beschränkungen und spezifischen Maßnahmen für \
  Lebensmittelkontaktmaterialien und -gegenstände gemäß der Verordnung (EG) Nr. 1935/2004 darf \
  die Summe der Konzentrationen von Blei, Cadmium, Quecksilber und sechswertigem Chrom aus \
  Stoffen in Verpackungen oder Verpackungsbestandteilen 100 mg/kg nicht überschreiten."

def art5_5 : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "Ab dem 12. August 2026 dürfen Verpackungen, die mit Lebensmitteln in Berührung kommen, nicht mehr \
  in Verkehr gebracht werden, wenn sie per- und polyfluorierte Alkylsubstanzen (PFAS) in einer \
  Konzentration von oder über folgenden Grenzwerten enthalten, soweit das Inverkehrbringen von \
  Verpackungen, die eine solche Konzentration von PFAS enthalten, nicht nach einem anderen \
  Rechtsakt der Union verboten ist:"

def art5_5_ppb : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "25 ppb für jedes im Rahmen einer gezielten Analyse der PFAS gemessene PFAS"

def art5_5_summe : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "250 ppb für die Summe der PFAS gemessen als die Summe aus der gezielten Analyse der PFAS"

def art5_5_ppm : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "50 ppm für PFAS (einschließlich polymere PFAS)"

def art6_2_ras : Zitat := zitat "32025R0040" "Art. 6 Abs. 2"
  "wenn sie zu Abfall werden, können sie gemäß Artikel 48 Absätze 1 und 5 getrennt gesammelt \
  werden, in spezifische Abfallströme sortiert werden, ohne dass die Recyclingfähigkeit anderer \
  Abfallströme beeinträchtigt wird, und auf der Grundlage der gemäß Absatz 5 des vorliegenden \
  Artikels festgelegten Methode in großem Maßstab recycelt werden."

def art6_2_ras_beginn : Zitat := zitat "32025R0040" "Art. 6 Abs. 2"
  "Unterabsatz 1 Buchstabe b dieses Absatzes gilt ab dem 1. Januar 2035 oder, im Hinblick auf die \
  Anforderung des Recyclings in großem Maßstab, ab dem 1. Januar 2035 oder fünf Jahre nach \
  Inkrafttreten der gemäß Absatz 5 erlassenen Durchführungsrechtsakte, je nachdem, welcher \
  Zeitpunkt der spätere ist."

def art6_3_stufen : Zitat := zitat "32025R0040" "Art. 6 Abs. 3"
  "Die Recyclingfähigkeit von Verpackungen ist in den Leistungsstufen für die Recyclingfähigkeit A, B \
  oder C gemäß Anhang II Tabelle 3 auszudrücken."

def art6_3_2030 : Zitat := zitat "32025R0040" "Art. 6 Abs. 3"
  "Unbeschadet des Absatzes 10 dürfen Verpackungen ab dem 1. Januar 2030 oder ab 24 Monate nach dem \
  Inkrafttreten der gemäß Absatz 4 des vorliegenden Artikels erlassenen delegierten Rechtsakte, je \
  nachdem, welcher Zeitpunkt der spätere ist, nur dann in Verkehr gebracht werden, wenn sie nach \
  den Leistungsstufen A, B oder C gemäß Anhang II Tabelle 3 recyclingfähig sind."

def art6_3_2038 : Zitat := zitat "32025R0040" "Art. 6 Abs. 3"
  "Unbeschadet des Absatzes 10 des vorliegenden Artikels dürfen Verpackungen ab dem 1. Januar 2038 nur \
  dann in Verkehr gebracht werden, wenn sie entsprechend der Leistungsstufen A oder B gemäß Anhang \
  II Tabelle 3 recyclingfähig sind."

def anhang2_tabelle3 : Zitat := zitat "32025R0040" "Anhang II Tabelle 3"
  "Liegt die Leistungsstufe für die Recyclingfähigkeit einer Verpackungseinheit unter 70 %, so gilt \
  sie als die Leistungsstufen für die Recyclingfähigkeit nicht einhaltend und die Verpackung gilt daher \
  als technisch nicht recyclingfähig und ihr Inverkehrbringen wird beschränkt."

def art6_10_innovation : Zitat := zitat "32025R0040" "Art. 6 Abs. 10"
  "Abweichend von den Absätzen 2 und 3 dürfen innovative Verpackungen, die die Anforderungen gemäß \
  Absatz 2 nicht erfüllen, ab dem 1. Januar 2030 bis zu fünf Jahre ab dem Ablauf des \
  Kalenderjahres, in dem sie in Verkehr gebracht wurden, auf dem Markt bereitgestellt werden."

def art6_11_a : Zitat := zitat "32025R0040" "Art. 6 Abs. 11"
  "Primärverpackungen im Sinne von Artikel 1 Nummer 23 der Richtlinie 2001/83/EG und Artikel 4 \
  Nummer 25 der Verordnung (EU) 2019/6;"

def art6_11_b : Zitat := zitat "32025R0040" "Art. 6 Abs. 11"
  "kontaktempfindliche Verpackungen von Medizinprodukten, die unter die Verordnung (EU) 2017/745 \
  fallen;"

def art6_11_c : Zitat := zitat "32025R0040" "Art. 6 Abs. 11"
  "kontaktempfindliche Verpackungen von In-vitro-Diagnostika, die unter die Verordnung (EU) 2017/746 \
  fallen;"

def art6_11_d : Zitat := zitat "32025R0040" "Art. 6 Abs. 11"
  "äußere Umhüllungen im Sinne von Artikel 1 Nummer 24 der Richtlinie 2001/83/EG und Artikel 4 \
  Nummer 26 der Verordnung (EU) 2019/6, wenn solche Verpackungen notwendig sind, um spezifischen \
  Anforderungen zur Erhaltung der Qualität des Arzneimittels zu genügen;"

def art6_11_e : Zitat := zitat "32025R0040" "Art. 6 Abs. 11"
  "kontaktempfindliche Verpackungen für Säuglingsanfangsnahrung und Folgenahrung, Getreidebeikost \
  und andere Beikost sowie Lebensmittel für besondere medizinische Zwecke im Sinne von Artikel 1 \
  Buchstaben a, b und c der Verordnung (EU) Nr. 609/2013;"

def art6_11_f : Zitat := zitat "32025R0040" "Art. 6 Abs. 11"
  "Verpackungen, die für die Beförderung gefährlicher Güter gemäß der Richtlinie 2008/68/EG \
  verwendet werden;"

def art6_11_g : Zitat := zitat "32025R0040" "Art. 6 Abs. 11"
  "Verkaufsverpackungen aus leichtem Holz, Kork, Textil, Gummi, Keramik, Porzellan oder Wachs; für \
  diese Verpackungen gilt jedoch Absatz 8."

def art7_1_beginn : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "Ab dem 1. Januar 2030 oder drei Jahre nach Inkrafttreten des in Absatz 8 dieses Artikels \
  genannten Durchführungsrechtsakts, je nachdem, welcher Zeitpunkt der spätere ist, enthält jedweder \
  Kunststoffanteil von in Verkehr gebrachten Verpackungen pro Verpackungsart und -format gemäß \
  Anhang II Tabelle 1, berechnet als Durchschnitt je Fertigungsbetrieb und Jahr, die folgenden \
  Mindestprozentsätze an Rezyklatanteil, der aus der Verwertung von Verbraucher-Kunststoffabfällen \
  gewonnen wurde:"

def art7_1_pet : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "30 % bei kontaktempfindlichen Verpackungen mit Polyethylenterephthalat (PET) als Hauptbestandteil, \
  ausgenommen Einweggetränkeflaschen aus Kunststoff;"

def art7_1_nichtPet : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "10 % bei kontaktempfindlichen Verpackungen aus anderen Kunststoffmaterialien als PET, \
  ausgenommen Einweggetränkeflaschen aus Kunststoff;"

def art7_1_flaschen : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "30 % bei Einweggetränkeflaschen aus Kunststoff;"

def art7_1_sonstige : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "35 % bei anderen als den unter den Buchstaben a, b und c des vorliegenden Absatzes genannten \
  Kunststoffverpackungen."

def art7_2_beginn : Zitat := zitat "32025R0040" "Art. 7 Abs. 2"
  "Ab dem 1. Januar 2040 enthält jedweder Kunststoffanteil von in Verkehr gebrachten Verpackungen \
  pro Verpackungsart und -format gemäß Anhang II Tabelle 1, berechnet als Durchschnitt je \
  Fertigungsbetrieb und Jahr, die folgenden Mindestprozentsätze an Rezyklatanteil, der aus der \
  Verwertung von Verbraucher-Kunststoffabfällen gewonnen wurde:"

def art7_2_pet : Zitat := zitat "32025R0040" "Art. 7 Abs. 2"
  "50 % bei kontaktempfindlichen Verpackungen mit PET als Hauptbestandteil, ausgenommen \
  Einweggetränkeflaschen aus Kunststoff;"

def art7_2_nichtPet : Zitat := zitat "32025R0040" "Art. 7 Abs. 2"
  "25 % bei kontaktempfindlichen Verpackungen aus anderen Kunststoffmaterialien als PET, \
  ausgenommen Einweggetränkeflaschen aus Kunststoff;"

def art7_2_flaschen : Zitat := zitat "32025R0040" "Art. 7 Abs. 2"
  "65 % bei Einweggetränkeflaschen aus Kunststoff;"

def art7_2_sonstige : Zitat := zitat "32025R0040" "Art. 7 Abs. 2"
  "65 % bei anderen als den unter den Buchstaben a, b und c des vorliegenden Absatzes genannten \
  Kunststoffverpackungen."

def art7_4_a : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "Primärverpackungen im Sinne von Artikel 1 Nummer 23 der Richtlinie 2001/83/EG und Artikel 4 \
  Nummer 25 der Verordnung (EU) 2019/6;"

def art7_4_b : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "kontaktempfindliche Kunststoffverpackungen von Medizinprodukten, ausschließlich für \
  Forschungszwecke bestimmten Produkten und Prüfprodukten, die unter die Verordnung (EU) 2017/745 \
  fallen;"

def art7_4_c : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "kontaktempfindliche Kunststoffverpackungen von In-vitro-Diagnostika, die unter die Verordnung \
  (EU) 2017/746 fallen;"

def art7_4_d : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "äußere Umhüllungen im Sinne von Artikel 1 Nummer 24 der Richtlinie 2001/83/EG und Artikel 4 \
  Nummer 26 der Verordnung (EU) 2019/6, wenn solche Verpackungen notwendig sind, um spezifischen \
  Anforderungen zur Erhaltung der Qualität des Arzneimittels zu genügen;"

def art7_4_e : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "kompostierbare Kunststoffverpackungen;"

def art7_4_f : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "Verpackungen, die für die Beförderung gefährlicher Güter gemäß der Richtlinie 2008/68/EG \
  verwendet werden;"

def art7_4_g : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "kontaktempfindliche Kunststoffverpackungen für Lebensmittel, die nur für Säuglinge und \
  Kleinkinder bestimmt sind, für Lebensmittel für besondere medizinische Zwecke sowie für Getränke \
  und Lebensmittel, die typischerweise für Kleinkinder verwendet werden, gemäß Artikel 1 Buchstaben \
  a, b und c der Verordnung (EU) Nr. 609/2013;"

def art7_4_h : Zitat := zitat "32025R0040" "Art. 7 Abs. 4"
  "Verpackungen für Vorräte, Bestandteile und Bestandteile von Primärverpackungen für die \
  Herstellung von Arzneimitteln gemäß der Richtlinie 2001/83/EG und Tierarzneimitteln gemäß der \
  Verordnung (EU) 2019/6, wenn diese Verpackungen benötigt werden, um den Qualitätsnormen des \
  Arzneimittels zu entsprechen."

def art7_5_risiko : Zitat := zitat "32025R0040" "Art. 7 Abs. 5"
  "Kunststoffverpackungen, die dazu bestimmt sind, mit Lebensmitteln in Berührung zu kommen, wenn \
  die Menge des Rezyklatanteils eine Gefahr für die menschliche Gesundheit darstellt und dazu führt, \
  dass verpackte Produkte gegen die Verordnung (EG) Nr. 1935/2004 verstoßen;"

def art7_5_bagatell : Zitat := zitat "32025R0040" "Art. 7 Abs. 5"
  "jedwede Kunststoffanteile, die weniger als 5 % des Gesamtgewichts der gesamten Verpackungseinheit \
  ausmachen."

def art70_3 : Zitat := zitat "32025R0040" "Art. 70 Abs. 3"
  "Die Beschlüsse 2001/171/EG und 2009/292/EG bleiben in Kraft und gelten weiterhin, bis sie durch \
  delegierte Rechtsakte, die die Kommission gemäß Artikel 5 Absatz 8 erlässt, aufgehoben werden."

def art71_geltung : Zitat := zitat "32025R0040" "Art. 71"
  "Sie gilt ab dem 12. August 2026."

/-- Vereinfachter Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des
    PPWR-Pakets (bewusst lokal belassen, ohne `Grundlagen/` zu ändern). -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion für voneinander unabhängige Anforderungen. -/
private def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Art. 5 Abs. 4 i. V. m. Art. 70 Abs. 3 und Art. 71: Konformität mit dem Schwermetallgrenzwert
    (≤ 100 mg/kg) ab dem 12. August 2026. Vor dem 12. August 2026 gilt Art. 5 Abs. 4 noch nicht
    (bis dahin gilt die RL 94/62/EG nach Art. 70 Abs. 1), daher `offen`. Bei geltend gemachter
    Ausnahme für geschlossene Kreisläufe nach den gemäß Art. 70 Abs. 3 fortgeltenden Beschlüssen
    2001/171/EG und 2009/292/EG entscheidet das Modell nicht (`offen`). Ein Ergebnis `.ja` betrifft
    nur Art. 5 Abs. 4 PPWR, unbeschadet strengerer Stoffbeschränkungen anderer Unionsrechtsakte
    (insbesondere Anhang XVII der VO (EG) Nr. 1907/2006 und VO (EG) Nr. 1935/2004). -/
def schwermetallKonform (stichtag : DatumZahl) (summeMgProKg : Nat)
    (geschlossenerKreislaufAusnahme : Bool) : Ergebnis :=
  if stichtag < 20260812 then .offen
  else if geschlossenerKreislaufAusnahme then .offen
  else if summeMgProKg ≤ 100 then .ja
  else .nein

/-- Art. 5 Abs. 5: Konformität mit den PFAS-Grenzwerten ab 12. August 2026 für
    Lebensmittelkontaktverpackungen (einzeln `< 25 ppb`, Summe `< 250 ppb`, gesamt `< 50 ppm`).
    Ein Ergebnis `.ja` bedeutet ausschließlich Konformität mit Art. 5 Abs. 5 PPWR, unbeschadet
    etwaiger strengerer Verbote in anderen Unionsrechtsakten. -/
def pfasLebensmittelKonform (stichtag : DatumZahl) (lebensmittelkontakt : Bool)
    (einzelPpb summePpb gesamtPpm : Nat) : Ergebnis :=
  if stichtag < 20260812 || !lebensmittelkontakt then .ja
  else if einzelPpb ≥ 25 || summePpb ≥ 250 || gesamtPpm ≥ 50 then .nein
  else .ja

/-- Leistungsstufe für Recyclingfähigkeit nach Anhang II Tabelle 3. -/
inductive RecyclingStufe where
  | stufeA
  | stufeB
  | stufeC
  | nichtRecyclingfaehig
deriving DecidableEq, Repr

/-- Einstufung anhand des gewichteten Design-for-Recycling-Anteils in ganzen Prozent nach
    Anhang II Tabelle 3. `dfrProzent` wird als abgerundete ganze Prozentzahl übergeben
    (z. B. 69,9 % → 69), sodass die Schwellen `≥ 70`, `≥ 80` und `≥ 95` konservativ exakt sind. -/
def recyclingStufe (dfrProzent : Nat) : RecyclingStufe :=
  if dfrProzent ≥ 95 then .stufeA
  else if dfrProzent ≥ 80 then .stufeB
  else if dfrProzent ≥ 70 then .stufeC
  else .nichtRecyclingfaehig

/-- Ausnahmebereich des Art. 6 Abs. 11 Buchstabe a bis g. Der Aufrufer muss im Einzelfall prüfen,
    ob alle tatbestandlichen Voraussetzungen des jeweiligen Buchstabens erfüllt sind (insbesondere
    Kontaktempfindlichkeit bei Buchst. b, c und e, Erforderlichkeit zur Qualitätserhaltung des
    Arzneimittels bei Buchst. d sowie Verkaufsverpackungseigenschaft bei Buchst. g). -/
inductive Art6Ausnahme where
  | keine
  /-- Buchst. a: Primärverpackungen für Human- oder Tierarzneimittel (RL 2001/83/EG, VO (EU) 2019/6). -/
  | primaerverpackungArzneimittel
  /-- Buchst. b: kontaktempfindliche Verpackungen von Medizinprodukten (VO (EU) 2017/745). -/
  | kontaktempfindlichMedizinprodukt
  /-- Buchst. c: kontaktempfindliche Verpackungen von In-vitro-Diagnostika (VO (EU) 2017/746). -/
  | kontaktempfindlichInVitroDiagnostikum
  /-- Buchst. d: äußere Umhüllungen von Arzneimitteln, soweit zur Qualitätserhaltung notwendig. -/
  | aeussereUmhuellungArzneimittelQualitaet
  /-- Buchst. e: kontaktempfindliche Verpackungen für Säuglingsnahrung / besondere medizinische Zwecke (VO (EU) Nr. 609/2013). -/
  | kontaktempfindlichSaeuglingsOderMedNahrung
  /-- Buchst. f: Verpackungen für die Beförderung gefährlicher Güter (RL 2008/68/EG). -/
  | gefahrgut
  /-- Buchst. g: Verkaufsverpackungen aus leichtem Holz, Kork, Textil, Gummi, Keramik, Porzellan oder Wachs (Abs. 8 gilt jedoch weiter). -/
  | verkaufsverpackungBuchstG
deriving DecidableEq, Repr

/-- Art. 6 Abs. 10 UAbs. 1: Fällt `stichtag` in das Innovationsfenster (ab 1. Januar 2030 bis zu
    fünf Jahre ab Ablauf des Kalenderjahres `inverkehrbringenJahr`, in dem die innovative Verpackung
    in Verkehr gebracht wurde)? Vorausgesetzt wird, dass die Mitteilung nach Art. 6 Abs. 10 UAbs. 2
    erfolgt ist und die zuständige Behörde die Innovationseigenschaft nicht verneint hat. -/
def innovationsFensterAktiv (stichtag : DatumZahl) (inverkehrbringenJahr : Nat) : Bool :=
  stichtag ≥ 20300101 && stichtag ≤ (inverkehrbringenJahr + 5) * 10000 + 1231

/-- Art. 6 Abs. 2 UAbs. 1 Buchst. b und UAbs. 5, Abs. 3, 10 und 11: Zulässigkeit des
    Inverkehrbringens nach der Recyclingfähigkeit.
    * `dfrProzent`: gewichteter DfR-Anteil in abgerundeten ganzen Prozent (z. B. 69,9 % → 69).
    * `innovativInverkehrbringenJahr`: `some jahr`, falls eine anerkannte innovative Verpackung
      im Kalenderjahr `jahr` in Verkehr gebracht wurde (Ausnahme bis `(jahr + 5)1231`).
    * `beginnStufen`: maßgeblicher Geltungsbeginn für Art. 6 Abs. 3 UAbs. 2 (1. Januar 2030 oder
      24 Monate nach Inkrafttreten der delegierten Rechtsakte nach Abs. 4, je nachdem, welcher
      Zeitpunkt der spätere ist); `none`, wenn noch nicht bekannt.
    * `beginnRaS`: maßgeblicher Geltungsbeginn für das Recycling in großem Maßstab nach Art. 6
      Abs. 2 UAbs. 5 (1. Januar 2035 oder fünf Jahre nach Inkrafttreten der Durchführungsrechtsakte
      nach Abs. 5, je nachdem, welcher Zeitpunkt der spätere ist); `none`, wenn noch nicht bekannt.
    * `rasErfuelltAb2035`: erfüllt die Verpackung die RaS-Anforderung (`some true`/`some false`/`none`)?
    Ab dem 1. Januar 2038 verlangt Art. 6 Abs. 3 UAbs. 3 fest Leistungsstufe A oder B. -/
def recyclingfaehigZulaessig (stichtag : DatumZahl) (dfrProzent : Nat)
    (ausnahme : Art6Ausnahme) (innovativInverkehrbringenJahr : Option Nat)
    (beginnStufen beginnRaS : Option DatumZahl)
    (rasErfuelltAb2035 : Option Bool) : Ergebnis :=
  match ausnahme with
  | .primaerverpackungArzneimittel
  | .kontaktempfindlichMedizinprodukt
  | .kontaktempfindlichInVitroDiagnostikum
  | .aeussereUmhuellungArzneimittelQualitaet
  | .kontaktempfindlichSaeuglingsOderMedNahrung
  | .gefahrgut
  | .verkaufsverpackungBuchstG => .ja
  | .keine =>
    if stichtag < 20300101 then .ja
    else
      let innovativAktiv :=
        match innovativInverkehrbringenJahr with
        | some jahr => innovationsFensterAktiv stichtag jahr
        | none => false
      if innovativAktiv then .ja
      else
        let stufe := recyclingStufe dfrProzent
        let dfrErgebnis : Ergebnis :=
          if stichtag ≥ 20380101 then
            if stufe == .stufeA || stufe == .stufeB then .ja else .nein
          else
            match beginnStufen with
            | some b =>
              if stichtag < max 20300101 b then .ja
              else if stufe != .nichtRecyclingfaehig then .ja
              else .nein
            | none =>
              if stufe != .nichtRecyclingfaehig then .ja else .offen
        let rasErgebnis : Ergebnis :=
          if stichtag < 20350101 then .ja
          else
            match beginnRaS with
            | some b =>
              if stichtag < max 20350101 b then .ja
              else
                match rasErfuelltAb2035 with
                | some true => .ja
                | some false => .nein
                | none => .offen
            | none =>
              match rasErfuelltAb2035 with
              | some true => .ja
              | some false | none => .offen
        ergebnisUnd dfrErgebnis rasErgebnis

/-- Kategorien für den Mindestrezyklatanteil in Kunststoffverpackungen nach Art. 7 Abs. 1 und 2. -/
inductive KunststoffKategorie where
  | petKontaktempfindlich
  | nichtPetKontaktempfindlich
  | einwegGetraenkeflasche
  | sonstigeKunststoffverpackung
deriving DecidableEq, Repr

/-- Gesetzlicher Mindestprozentsatz ab 2030 (Art. 7 Abs. 1) bzw. ab 2040 (Art. 7 Abs. 2) in ganzen
    Prozent. `beginnRezyklat` gibt den tatsächlichen Geltungsbeginn nach Art. 7 Abs. 1 an
    (1. Januar 2030 oder drei Jahre nach Inkrafttreten des Durchführungsrechtsakts nach Art. 7
    Abs. 8, je nachdem, welcher Zeitpunkt der spätere ist). Liegt `stichtag` zwischen dem
    1. Januar 2030 und dem 31. Dezember 2039 und ist `beginnRezyklat = none`, bleibt der
    anwendbare Mindestprozentsatz unbestimmt (`none`). -/
def mindestRezyklatProzent (stichtag : DatumZahl) (beginnRezyklat : Option DatumZahl)
    (kat : KunststoffKategorie) : Option Nat :=
  if stichtag ≥ 20400101 then
    some <| match kat with
      | .petKontaktempfindlich => 50
      | .nichtPetKontaktempfindlich => 25
      | .einwegGetraenkeflasche => 65
      | .sonstigeKunststoffverpackung => 65
  else if stichtag < 20300101 then
    some 0
  else
    match beginnRezyklat with
    | none => none
    | some b =>
      if stichtag < max 20300101 b then some 0
      else
        some <| match kat with
          | .petKontaktempfindlich => 30
          | .nichtPetKontaktempfindlich => 10
          | .einwegGetraenkeflasche => 30
          | .sonstigeKunststoffverpackung => 35

/-- Art. 7 Abs. 1, 2, 4 und 5: Erfüllt der Kunststoffanteil die Rezyklatpflicht?
    * `rezyklatProzent`: abgerundeter ganzer Prozentsatz (z. B. 29,9 % → 29), nach Art. 7 Abs. 1
      und 2 berechnet pro Verpackungsart und -format gemäß Anhang II Tabelle 1 als Durchschnitt je
      Fertigungsbetrieb und Jahr.
    * `kunststoffAnteilGewichtProzent`: Anteil am Gesamtgewicht der Verpackungseinheit in ganzen
      Prozent; unter 5 % entfällt die Pflicht (Abs. 5 Buchst. b).
    * `abs4Ausnahme`: eine Ausnahme nach Art. 7 Abs. 4 Buchst. a bis h greift ein.
    * `lebensmittelRisikoAbs5a`: greift Art. 7 Abs. 5 Buchst. a ein (Gefahr für die menschliche
      Gesundheit und Verstoß gegen VO (EG) Nr. 1935/2004)? `some true` befreit (`.ja`), `none`
      lässt das Ergebnis bei unterschrittener Quote `.offen`.
    * `beginnRezyklat`: Geltungsbeginn nach Art. 7 Abs. 1 (1. Januar 2030 oder drei Jahre nach
      Inkrafttreten des Durchführungsrechtsakts nach Art. 7 Abs. 8, je nachdem, welcher Zeitpunkt
      der spätere ist); `none` führt zwischen 2030 und 2039 bei unterschrittener 2030-Quote zu
      `.offen`. -/
def rezyklatKonform (stichtag : DatumZahl) (beginnRezyklat : Option DatumZahl)
    (kat : KunststoffKategorie)
    (kunststoffAnteilGewichtProzent rezyklatProzent : Nat)
    (abs4Ausnahme : Bool) (lebensmittelRisikoAbs5a : Option Bool) : Ergebnis :=
  if abs4Ausnahme || kunststoffAnteilGewichtProzent < 5 || stichtag < 20300101 then .ja
  else if lebensmittelRisikoAbs5a == some true then .ja
  else
    match mindestRezyklatProzent stichtag beginnRezyklat kat with
    | some schwelle =>
      if rezyklatProzent ≥ schwelle then .ja
      else
        match lebensmittelRisikoAbs5a with
        | some false => .nein
        | none => .offen
        | some true => .ja
    | none =>
      -- Zwischen 2030 und 2039 bei unbekanntem Inkrafttreten des Durchführungsrechtsakts nach
      -- Art. 7 Abs. 8: Ist die 2030-Quote bereits erreicht, ist die Verpackung in jedem Fall konform.
      let schwelle2030 :=
        match kat with
        | .petKontaktempfindlich => 30
        | .nichtPetKontaktempfindlich => 10
        | .einwegGetraenkeflasche => 30
        | .sonstigeKunststoffverpackung => 35
      if rezyklatProzent ≥ schwelle2030 then .ja else .offen

-- Schwellen- und Grenzsätze --

theorem schwermetall_grenze :
    schwermetallKonform 20260811 100 false = .offen ∧
    schwermetallKonform 20260811 500 false = .offen ∧
    schwermetallKonform 20260812 100 false = .ja ∧
    schwermetallKonform 20260812 101 false = .nein ∧
    schwermetallKonform 20260812 500 true = .offen := by
  decide

theorem pfas_stichtag_und_grenzen :
    pfasLebensmittelKonform 20260811 true 100 500 80 = .ja ∧
    pfasLebensmittelKonform 20260812 true 24 249 49 = .ja ∧
    pfasLebensmittelKonform 20260812 true 25 249 49 = .nein ∧
    pfasLebensmittelKonform 20260812 true 24 250 49 = .nein ∧
    pfasLebensmittelKonform 20260812 true 24 249 50 = .nein ∧
    pfasLebensmittelKonform 20260812 false 100 500 80 = .ja := by
  decide

theorem recycling_stufen_grenzen :
    recyclingStufe 69 = .nichtRecyclingfaehig ∧
    recyclingStufe 70 = .stufeC ∧
    recyclingStufe 79 = .stufeC ∧
    recyclingStufe 80 = .stufeB ∧
    recyclingStufe 94 = .stufeB ∧
    recyclingStufe 95 = .stufeA := by
  decide

theorem recycling_stichtage_und_ausnahmen :
    -- 2030 Stichtagsgrenze bei feststehendem Beginn (delegierter Rechtsakt rechtzeitig)
    recyclingfaehigZulaessig 20291231 69 .keine none (some 20300101) none none = .ja ∧
    recyclingfaehigZulaessig 20300101 69 .keine none (some 20300101) none none = .nein ∧
    recyclingfaehigZulaessig 20300101 70 .keine none (some 20300101) none none = .ja ∧
    -- Unbekannter oder nach hinten verschobener Beginn der delegierten Rechtsakte (Art. 6 Abs. 3 UAbs. 2)
    recyclingfaehigZulaessig 20300101 69 .keine none none none none = .offen ∧
    recyclingfaehigZulaessig 20300101 69 .keine none (some 20310601) none none = .ja ∧
    recyclingfaehigZulaessig 20310601 69 .keine none (some 20310601) none none = .nein ∧
    -- 2035 RaS-Stichtagsgrenze beidseitig sowie bei unbekanntem/verschobenem RaS-Beginn
    recyclingfaehigZulaessig 20341231 95 .keine none (some 20300101) none none = .ja ∧
    recyclingfaehigZulaessig 20350101 95 .keine none (some 20300101) none none = .offen ∧
    recyclingfaehigZulaessig 20350101 95 .keine none (some 20300101) none (some false) = .offen ∧
    recyclingfaehigZulaessig 20350101 95 .keine none (some 20300101) (some 20350101) (some false) = .nein ∧
    recyclingfaehigZulaessig 20350101 95 .keine none (some 20300101) (some 20350101) (some true) = .ja ∧
    recyclingfaehigZulaessig 20350101 95 .keine none (some 20300101) (some 20360101) (some false) = .ja ∧
    recyclingfaehigZulaessig 20360101 95 .keine none (some 20300101) (some 20360101) (some false) = .nein ∧
    -- 2038 Stichtagsgrenze: Wegfall von Stufe C (Art. 6 Abs. 3 UAbs. 3)
    recyclingfaehigZulaessig 20371231 70 .keine none (some 20300101) (some 20350101) (some true) = .ja ∧
    recyclingfaehigZulaessig 20380101 70 .keine none (some 20300101) (some 20350101) (some true) = .nein ∧
    recyclingfaehigZulaessig 20380101 80 .keine none (some 20300101) (some 20350101) (some true) = .ja ∧
    -- Innovationsausnahme (Art. 6 Abs. 10): Inverkehrbringen 2030 → bis 31.12.2035 zulässig, ab 1.1.2036 nicht mehr
    recyclingfaehigZulaessig 20351231 40 .keine (some 2030) (some 20300101) (some 20350101) (some false) = .ja ∧
    recyclingfaehigZulaessig 20360101 40 .keine (some 2030) (some 20300101) (some 20350101) (some false) = .nein ∧
    -- Ausnahmen nach Art. 6 Abs. 11
    recyclingfaehigZulaessig 20380101 40 .gefahrgut none none none none = .ja ∧
    recyclingfaehigZulaessig 20380101 40 .verkaufsverpackungBuchstG none none none none = .ja := by
  decide

theorem rezyklat_schwellen_2030_und_2040 :
    -- Bagatellgrenze < 5 % (Art. 7 Abs. 5 Buchst. b)
    rezyklatKonform 20300101 (some 20300101) .einwegGetraenkeflasche 4 0 false (some false) = .ja ∧
    rezyklatKonform 20300101 (some 20300101) .einwegGetraenkeflasche 5 29 false (some false) = .nein ∧
    -- Alle vier Kategorien ab 2030 (beidseitig)
    rezyklatKonform 20300101 (some 20300101) .petKontaktempfindlich 50 29 false (some false) = .nein ∧
    rezyklatKonform 20300101 (some 20300101) .petKontaktempfindlich 50 30 false (some false) = .ja ∧
    rezyklatKonform 20300101 (some 20300101) .nichtPetKontaktempfindlich 50 9 false (some false) = .nein ∧
    rezyklatKonform 20300101 (some 20300101) .nichtPetKontaktempfindlich 50 10 false (some false) = .ja ∧
    rezyklatKonform 20300101 (some 20300101) .einwegGetraenkeflasche 5 30 false (some false) = .ja ∧
    rezyklatKonform 20300101 (some 20300101) .sonstigeKunststoffverpackung 50 34 false (some false) = .nein ∧
    rezyklatKonform 20300101 (some 20300101) .sonstigeKunststoffverpackung 50 35 false (some false) = .ja ∧
    -- Alle vier Kategorien ab 2040 (beidseitig)
    rezyklatKonform 20400101 none .petKontaktempfindlich 50 49 false (some false) = .nein ∧
    rezyklatKonform 20400101 none .petKontaktempfindlich 50 50 false (some false) = .ja ∧
    rezyklatKonform 20400101 none .nichtPetKontaktempfindlich 50 24 false (some false) = .nein ∧
    rezyklatKonform 20400101 none .nichtPetKontaktempfindlich 50 25 false (some false) = .ja ∧
    rezyklatKonform 20400101 none .einwegGetraenkeflasche 5 64 false (some false) = .nein ∧
    rezyklatKonform 20400101 none .einwegGetraenkeflasche 5 65 false (some false) = .ja ∧
    rezyklatKonform 20400101 none .sonstigeKunststoffverpackung 50 64 false (some false) = .nein ∧
    rezyklatKonform 20400101 none .sonstigeKunststoffverpackung 50 65 false (some false) = .ja ∧
    -- Stichtagsnachbarn 20291231/20300101 und 20391231/20400101 sowie unbekannter/verschobener Abs.-8-Beginn
    rezyklatKonform 20291231 (some 20300101) .petKontaktempfindlich 50 29 false (some false) = .ja ∧
    rezyklatKonform 20300101 none .petKontaktempfindlich 50 29 false (some false) = .offen ∧
    rezyklatKonform 20300101 (some 20310601) .petKontaktempfindlich 50 29 false (some false) = .ja ∧
    rezyklatKonform 20310601 (some 20310601) .petKontaktempfindlich 50 29 false (some false) = .nein ∧
    rezyklatKonform 20391231 (some 20300101) .petKontaktempfindlich 50 49 false (some false) = .ja ∧
    rezyklatKonform 20400101 (some 20300101) .petKontaktempfindlich 50 49 false (some false) = .nein ∧
    -- Ausnahmen Abs. 4 und Abs. 5 Buchst. a (some true → .ja, none → .offen)
    rezyklatKonform 20300101 (some 20300101) .petKontaktempfindlich 50 0 false (some true) = .ja ∧
    rezyklatKonform 20300101 (some 20300101) .petKontaktempfindlich 50 0 false none = .offen ∧
    rezyklatKonform 20300101 (some 20300101) .petKontaktempfindlich 50 0 true (some false) = .ja := by
  decide

end EuLawLean.PPWR
