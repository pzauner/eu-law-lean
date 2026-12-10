import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.PPWR.RecyclingUndStoffe

/-!
# PPWR: Wiederverwendungsziele, Gastgewerbe und Pfand (Art. 29, 32, 33, 50 VO (EU) 2025/40)

Fassung: Amtsblatt der EU L 2025/40 vom 22. 1. 2025 (`32025R0040`).

Modelliert:
* Art. 29 Abs. 1, 4, 13: Verbindliche 40-%-Wiederverwendungsquote ab 1. Januar 2030 für bestimmte
  Transport- und Verkaufsverpackungen zur Beförderung von Produkten samt Ausnahmen nach Abs. 4
  (Gefahrgut, große Maschinen/Ausrüstung/Rohstoffe nach individuellen Anforderungen, flexible
  Formate mit direktem Lebens- oder Futtermittelkontakt, Kisten aus Pappe oder Karton) und
  Kleinstunternehmens-Ausnahme bis höchstens 1 000 kg Verpackungen pro Jahr nach Abs. 13
  (ohne 100-m²-Ausnahme, da Abs. 10 nur für Abs. 6 gilt).
* Art. 29 Abs. 6, 7, 10, 13: Verbindliche 10-%-Wiederverwendungsquote ab 1. Januar 2030 für
  Endvertreiber alkoholischer und nichtalkoholischer Getränke in Verkaufsverpackungen samt
  Getränkeausnahmen nach Abs. 7, Verkaufsflächen-Ausnahme bis höchstens 100 m² nach Abs. 10 und
  Kleinstunternehmens-Ausnahme bis höchstens 1 000 kg Verpackungen pro Jahr nach Abs. 13.
* Art. 32 Abs. 1, 2 (Umsetzungsfrist 12. Februar 2027) und Art. 33 Abs. 1, 3, 4 (Umsetzungsfrist
  12. Februar 2028): Preis- und Bedingungsgleichheit beim eigenen mitgebrachten Behältnis und beim
  obligatorischen Mehrwegangebot im Take-away-Gastgewerbe; Kleinstunternehmens-Ausnahme in
  Art. 33 Abs. 4 (gilt nicht für Art. 32).
* Art. 50 Abs. 1 bis 5, 7, 8: Pfand- und Rücknahmesystem ab 1. Januar 2029 (90-%-Sammlungsziel
  für Einweggetränkeflaschen aus Kunststoff und Einweggetränkebehälter aus Metall bis 3 Liter),
  mitgliedstaatliche Gastgewerbe-Ausnahme bei Öffnen, Konsum und Rückgabe in den Räumlichkeiten
  (Abs. 3), Ausnahmen nach Abs. 4 (bestimmte Weinbauerzeugnisse, gegorene Getränke KN 2206 00,
  alkoholbasierte alkoholhaltige Getränke KN 2208, Milch und Milcherzeugnisse; zudem
  mitgliedstaatliche Ausnahme für unter 0,1 Liter bei technischer Unmöglichkeit),
  Voraussetzungen der 80-%-Befreiung eines Mitgliedstaats (Abs. 5) samt Berücksichtigung in der
  Pfandgrundpflicht, Entfall der Befreiung nach drei aufeinanderfolgenden Kalenderjahren unter
  90 % (Abs. 7) sowie Bemühenspflicht für Glas und Getränkekartons (Abs. 8).

Nicht modelliert:
* Bemühenspflichten ab 1. Januar 2040 („bemühen sich“: 70 % in Art. 29 Abs. 1 UAbs. 2, 25 % in
  Art. 29 Abs. 5 UAbs. 2, 40 % in Art. 29 Abs. 6 UAbs. 2) sowie Bemühenspflicht 10 % in Art. 33
  Abs. 5.
* 100-%-Wiederverwendbarkeit zwischen eigenen oder verbundenen Standorten (Art. 29 Abs. 2) sowie
  bei Lieferungen an andere Wirtschaftsakteure innerhalb desselben Mitgliedstaats (Art. 29 Abs. 3).
* 10-%-Wiederverwendungsquote für Umverpackungen in Form von Kisten außerhalb von Pappe oder
  Karton (Art. 29 Abs. 5), Inseln mit unter 2 000 Einwohnern und dünn besiedelte Gemeinden
  (< 54 Personen/km², Art. 29 Abs. 11), Poolbildung von Endvertreibern (Art. 29 Abs. 12),
  befristete 5-Jahres-Ausnahme bei Übererfüllung der Recycling- und Vermeidungsziele (Art. 29
  Abs. 14), nationale Höherfestlegungen (Art. 29 Abs. 15 und 16) sowie delegierte Rechtsakte der
  Kommission für weitere Ausnahmen (Art. 29 Abs. 18).
* Nachweispflicht für Wiederverwendungsziele ab dem 1. Januar 2030 oder 18 Monate nach
  Inkrafttreten des Durchführungsrechtsakts nach Art. 30 Abs. 3, je nachdem, welcher Zeitpunkt der
  spätere ist (Art. 30 Abs. 4).
* Frist zur Einrichtung eines Pfandsystems nach Wegfall der Ausnahmeregelung bis zum 1. Januar
  des zweiten auf die Kommissionsmitteilung folgenden Kalenderjahres (Art. 50 Abs. 7 Satz 2),
  weitergehende nationale Anforderungen (Art. 50 Abs. 9), Rücknahme wiederverwendbarer
  Verpackungen (Art. 50 Abs. 10) und Mindestanforderungen des Anhangs X (Art. 50 Abs. 11 und 12).
-/

namespace EuLawLean.PPWR

open EuLawLean

def art29_1 : Zitat := zitat "32025R0040" "Art. 29 Abs. 1"
  "Ab dem 1. Januar 2030 gewährleisten Wirtschaftsakteure, die Transportverpackungen oder \
  Verkaufsverpackungen, die der Beförderung von Produkten, einschließlich über den elektronischen \
  Handel vertriebener Produkte, dienen, im Hoheitsgebiet der Union, in Form von Paletten, \
  klappbaren Kunststoffkisten, Kisten, Schalen, Kunststoffkästen, Großpackmitteln, Kübeln, Fässern \
  und Kanistern jeglicher Größe und jeglichen Materials, auch in flexiblen Formen oder \
  Palettenumhüllungen oder Umreifungsbändern zur Stabilisierung und zum Schutz von auf Paletten \
  transportierten Produkten, verwenden, dass mindestens 40 % solcher verwendeten Verpackungen \
  insgesamt wiederverwendbare Verpackungen innerhalb eines Wiederverwendungssystems sind."

def art29_4_a : Zitat := zitat "32025R0040" "Art. 29 Abs. 4"
  "die für die Beförderung gefährlicher Güter gemäß der Richtlinie 2008/68/EG verwendet werden;"

def art29_4_b : Zitat := zitat "32025R0040" "Art. 29 Abs. 4"
  "die für die Beförderung großer Maschinen, Ausrüstung und Rohstoffe verwendet werden, für die \
  Verpackungen entsprechend den individuellen Anforderungen des auftraggebenden Wirtschaftsakteurs \
  gestaltet sind;"

def art29_4_c : Zitat := zitat "32025R0040" "Art. 29 Abs. 4"
  "die in einem flexiblen Format für die Beförderung verwendet werden und in direktem Kontakt mit \
  Lebens- und Futtermitteln im Sinne von Artikel 2 und Artikel 3 Nummer 4 der Verordnung (EG) \
  Nr. 178/2002 oder Zutaten im Sinne von Artikel 2 Absatz 2 Buchstabe f der Verordnung (EU) \
  Nr. 1169/2011 des Europäischen Parlaments und des Rates (69) stehen;"

def art29_4_d : Zitat := zitat "32025R0040" "Art. 29 Abs. 4"
  "in Form von Kisten aus Pappe oder Karton."

def art29_6 : Zitat := zitat "32025R0040" "Art. 29 Abs. 6"
  "Ab dem 1. Januar 2030 stellen Endvertreiber, die Verbrauchern alkoholische und \
  nichtalkoholische Getränke in Verkaufsverpackungen im Hoheitsgebiet eines Mitgliedstaats \
  bereitstellen, sicher, dass mindestens 10 % dieser Produkte in wiederverwendbaren Verpackungen \
  innerhalb eines Wiederverwendungssystems bereitgestellt werden."

def art29_7_a : Zitat := zitat "32025R0040" "Art. 29 Abs. 7"
  "Getränke, die im Sinne des Artikels 24 der Verordnung (EU) Nr. 1169/2011 sehr leicht verderblich \
  sind, und Milch und Milcherzeugnisse, die in Anhang I Teil XVI der Verordnung (EU) Nr. 1308/2013 \
  aufgeführt sind, und ihre Ersatzprodukte der Codes 2202 99 11 und 2202 99 15 der Kombinierten \
  Nomenklatur (KN) in Anhang I der Verordnung (EWG) Nr. 2658/87 des Rates (70);"

def art29_7_b : Zitat := zitat "32025R0040" "Art. 29 Abs. 7"
  "Kategorien von Weinbauerzeugnissen gemäß Anhang VII Teil II Nummern 1, 3 bis 9, 11, 12, 15, 16 \
  und 17 der Verordnung (EU) Nr. 1308/2013;"

def art29_7_c : Zitat := zitat "32025R0040" "Art. 29 Abs. 7"
  "aromatisierte Weinerzeugnisse im Sinne der Verordnung (EU) Nr. 251/2014 des Europäischen \
  Parlaments und des Rates (71);"

def art29_7_d : Zitat := zitat "32025R0040" "Art. 29 Abs. 7"
  "Weinerzeugnissen und aromatisierten Weinerzeugnissen ähnliche Erzeugnisse aus anderen Früchten \
  als Weintrauben und Gemüse sowie andere gegorene Getränke des KN-Codes 2206 00;"

def art29_7_e : Zitat := zitat "32025R0040" "Art. 29 Abs. 7"
  "alkoholbasierte alkoholhaltige Getränke, die unter die KN-Position 2208 fallen."

def art29_10 : Zitat := zitat "32025R0040" "Art. 29 Abs. 10"
  "Verfügt ein Endvertreiber in einem bestimmten Kalenderjahr über eine Verkaufsfläche von \
  höchstens 100 m2, so ist dieser Endvertreiber in diesem Kalenderjahr von der Verpflichtung zur \
  Erfüllung der Zielvorgaben gemäß Absatz 6 ausgenommen."

def art29_13_a : Zitat := zitat "32025R0040" "Art. 29 Abs. 13"
  "höchstens 1 000 kg Verpackungen im Hoheitsgebiet eines Mitgliedstaats bereitgestellt haben und"

def art29_13_b : Zitat := zitat "32025R0040" "Art. 29 Abs. 13"
  "unter die am 11. Februar 2025 geltende Definition Kleinstunternehmen gemäß der Empfehlung \
  2003/361/EG fallen."

def art32_1_a : Zitat := zitat "32025R0040" "Art. 32 Abs. 1"
  "Bis zum 12. Februar 2027 a) sehen Endvertreiber, die im Gastgewerbe tätig sind und im \
  Hoheitsgebiet eines Mitgliedstaats heiße oder kalte Getränke in Verpackungen zum Mitnehmen \
  bereitstellen, ein System vor, bei dem die Verbraucher ihr eigenes Behältnis zum Befüllen \
  mitbringen können;"

def art32_1_b : Zitat := zitat "32025R0040" "Art. 32 Abs. 1"
  "sehen Endvertreiber, die im Gastgewerbe tätig sind und im Hoheitsgebiet eines Mitgliedstaats \
  fertig zubereitete Lebensmittel in Verpackungen zum Mitnehmen bereitstellen, ein System vor, bei \
  dem die Verbraucher ihr eigenes Behältnis zum Befüllen mitbringen können."

def art32_2 : Zitat := zitat "32025R0040" "Art. 32 Abs. 2"
  "dürfen Endvertreiber gemäß Absatz 1 ihnen die Produkte zu keinem höheren Preis und nicht zu weniger \
  günstigen Bedingungen anbieten als beim Verkauf der Verkaufseinheit, die aus dem gleichen Produkt \
  und einer Einwegverpackung besteht."

def art33_1 : Zitat := zitat "32025R0040" "Art. 33 Abs. 1"
  "Bis zum 12. Februar 2028 müssen Endvertreiber, die im Gastgewerbe tätig sind und im Hoheitsgebiet \
  eines Mitgliedstaats heiße oder kalte Getränke oder fertig zubereitete Lebensmittel in \
  Verpackungen zum Mitnehmen bereitstellen, den Verbrauchern die Möglichkeit einräumen, die \
  Produkte in einer wiederverwendbaren Verpackung innerhalb eines Wiederverwendungssystems zu \
  erhalten."

def art33_3 : Zitat := zitat "32025R0040" "Art. 33 Abs. 3"
  "Die Endvertreiber dürfen die in die wiederverwendbare Verpackung gefüllten Produkte zu keinem \
  höheren Preis oder nicht zu weniger günstigen Bedingungen als eine Verkaufseinheit anbieten, die \
  aus dem gleichen Produkt und einer Einwegverpackung besteht."

def art33_4 : Zitat := zitat "32025R0040" "Art. 33 Abs. 4"
  "Endvertreiber sind von der Anwendung dieses Artikels ausgenommen, wenn sie unter die am \
  11. Februar 2025 geltende Definition eines Kleinstunternehmens gemäß der Empfehlung 2003/361/EG \
  fallen."

def art50_1 : Zitat := zitat "32025R0040" "Art. 50 Abs. 1"
  "Die Mitgliedstaaten treffen bis zum 1. Januar 2029 die erforderlichen Maßnahmen, um \
  sicherzustellen, dass bei mindestens 90 % nach Gewicht pro Jahr der folgenden Verpackungsformate"

def art50_1_kunststoff : Zitat := zitat "32025R0040" "Art. 50 Abs. 1"
  "Einweggetränkeflaschen aus Kunststoff mit einem Fassungsvermögen von bis zu drei Litern und"

def art50_1_metall : Zitat := zitat "32025R0040" "Art. 50 Abs. 1"
  "Einweggetränkebehälter aus Metall mit einem Fassungsvermögen von bis zu drei Litern."

def art50_3 : Zitat := zitat "32025R0040" "Art. 50 Abs. 3"
  "Abweichend von Absatz 2 können die Mitgliedstaaten Wirtschaftsakteure im Gastgewerbe von der \
  Pfanderhebung ausnehmen, wenn die folgenden Bedingungen erfüllt sind: a) Das Öffnen der \
  Pfandverpackungen erfolgt in den Räumlichkeiten, b) der Konsum des Produkts erfolgt in den \
  Räumlichkeiten und c) die Rückgabe der leeren Pfandverpackungen erfolgt in den Räumlichkeiten des \
  Gastgewerbes."

def art50_4_a : Zitat := zitat "32025R0040" "Art. 50 Abs. 4"
  "Kategorien von Weinbauerzeugnissen gemäß Anhang VII Teil II Nummern 1, 3, 8, 9, 11, 12, 15, 16 \
  und 17 der Verordnung (EU) Nr. 1308/2013 oder für aromatisierte Weinerzeugnisse im Sinne der \
  Verordnung (EU) Nr. 251/2014;"

def art50_4_b : Zitat := zitat "32025R0040" "Art. 50 Abs. 4"
  "Weinerzeugnissen und aromatisierten Weinerzeugnissen ähnliche Erzeugnisse aus anderen Früchten \
  als Weintrauben und aus Gemüse sowie für andere gegorene Getränke des KN-Codes 2206 00;"

def art50_4_c : Zitat := zitat "32025R0040" "Art. 50 Abs. 4"
  "alkoholbasierte alkoholhaltige Getränke, die unter die KN-Position 2208 fallen, und"

def art50_4_d : Zitat := zitat "32025R0040" "Art. 50 Abs. 4"
  "Milch und Milcherzeugnisse gemäß Anhang I Teil XVI der Verordnung (EU) Nr. 1308/2013."

def art50_4_klein : Zitat := zitat "32025R0040" "Art. 50 Abs. 4"
  "Abweichend von Absatz 2 können die Mitgliedstaaten Einweggetränkeflaschen aus Kunststoff und \
  Einweggetränkebehälter aus Metall mit einem Fassungsvermögen von weniger als 0,1 Litern von der \
  Teilnahme an Pfand- und Rücknahmesystemen ausnehmen, wenn eine solche Teilnahme technisch nicht \
  möglich ist."

def art50_5_a : Zitat := zitat "32025R0040" "Art. 50 Abs. 5"
  "Die Quote der getrennten Sammlung gemäß Artikel 48 des betreffenden Verpackungsformats, die der \
  Kommission gemäß Artikel 56 Absatz 1 Buchstabe c gemeldet wurde, beträgt nach Gewicht 80 % oder \
  mehr der entsprechenden Verpackungen, die im Kalenderjahr 2026 erstmals im Hoheitsgebiet dieses \
  Mitgliedstaats bereitgestellt wurden; und"

def art50_5_b : Zitat := zitat "32025R0040" "Art. 50 Abs. 5"
  "bis zum 1. Januar 2028 übermittelt der Mitgliedstaat der Kommission seinen Antrag auf Ausnahme \
  und legt einen Umsetzungsplan vor, der eine Strategie mit konkreten Maßnahmen enthält, \
  einschließlich ihres Zeitplans, um sicherzustellen, dass die in Absatz 1 genannte Quote der \
  getrennten Sammlung von 90 % der Verpackungen nach Gewicht erreicht wird."

def art50_7 : Zitat := zitat "32025R0040" "Art. 50 Abs. 7"
  "Sinkt die Quote der getrennten Sammlung der in Absatz 1 genannten Verpackungen in einem \
  Mitgliedstaat und liegt sie in drei aufeinanderfolgenden Kalenderjahren für ein bestimmtes in \
  Verkehr gebrachtes Verpackungsformat unter 90 % nach Gewicht, so teilt die Kommission diesem \
  Mitgliedstaat mit, dass die Ausnahmeregelung nicht mehr gilt."

def art50_8 : Zitat := zitat "32025R0040" "Art. 50 Abs. 8"
  "Die Mitgliedstaaten bemühen sich, Pfand- und Rücknahmesysteme insbesondere für \
  Einweggetränkeflaschen aus Glas und Getränkekartons einzurichten und aufrechtzuerhalten."

/-- Ausnahmen von den Wiederverwendungspflichten für Transport- und Verkaufsverpackungen zur
    Beförderung von Produkten nach Art. 29 Abs. 4 Buchst. a bis d. -/
inductive Art29Abs4Ausnahme where
  | keine
  /-- Buchst. a: Beförderung gefährlicher Güter gemäß RL 2008/68/EG. -/
  | gefahrgut
  /-- Buchst. b: Beförderung großer Maschinen, Ausrüstung und Rohstoffe nach individuellen Anforderungen. -/
  | grosseMaschinenIndividuell
  /-- Buchst. c: flexibles Format in direktem Kontakt mit Lebens-, Futtermitteln oder Zutaten. -/
  | flexibelLebensFuttermittelKontakt
  /-- Buchst. d: Kisten aus Pappe oder Karton. -/
  | kistePappeOderKarton
deriving DecidableEq, Repr

/-- Art. 29 Abs. 1, 4 und 13: Gilt für den Wirtschaftsakteur ab 1. Januar 2030 die
    40-%-Wiederverwendungspflicht für Transport- und Verkaufsverpackungen zur Beförderung von
    Produkten? Die 100-m²-Verkaufsflächenausnahme (Abs. 10) gilt hier ausdrücklich NICHT; wohl aber
    gelten die Produkt- und Materialausnahmen des Abs. 4 sowie die Kleinstunternehmens-Ausnahme
    nach Abs. 13 (Kleinstunternehmen ∧ ≤ 1 000 kg Verpackungen pro Jahr). -/
def wiederverwendungsPflichtTransport (stichtag : DatumZahl) (jahresMasseKg : Nat)
    (kleinstunternehmen : Bool) (ausnahme : Art29Abs4Ausnahme) : Ergebnis :=
  if stichtag < 20300101 then .nein
  else
    match ausnahme with
    | .gefahrgut | .grosseMaschinenIndividuell | .flexibelLebensFuttermittelKontakt
    | .kistePappeOderKarton => .nein
    | .keine =>
      if kleinstunternehmen && jahresMasseKg ≤ 1000 then .nein
      else .ja

/-- Art. 29 Abs. 1, 4 und 13: Erfüllt der Wirtschaftsakteur die 40-%-Wiederverwendungsquote für
    Transport- und Verkaufsverpackungen zur Beförderung? `anteilProzent` wird als abgerundete ganze
    Prozentzahl übergeben (z. B. 39,9 % → 39). Vorbehaltlich der Nachweisfrist des Art. 30 Abs. 4. -/
def wiederverwendungsQuoteTransportKonform (stichtag : DatumZahl)
    (anteilProzent jahresMasseKg : Nat) (kleinstunternehmen : Bool)
    (ausnahme : Art29Abs4Ausnahme) : Ergebnis :=
  match wiederverwendungsPflichtTransport stichtag jahresMasseKg kleinstunternehmen ausnahme with
  | .nein => .ja
  | .offen => .offen
  | .ja => if anteilProzent ≥ 40 then .ja else .nein

/-- Art. 29 Abs. 6, 7, 10 und 13: Gilt für den Getränke-Endvertreiber ab 1. Januar 2030 die
    10-%-Wiederverwendungspflicht nach Abs. 6? Prüft die Getränkeausnahmen nach Abs. 7 sowie die
    beiden De-minimis-Schwellen (≤ 100 m² Verkaufsfläche in Abs. 10; Kleinstunternehmen ∧
    ≤ 1 000 kg in Abs. 13). Gilt ausschließlich für Abs. 6, nicht für Abs. 1. -/
def wiederverwendungsPflichtGetraenke (stichtag : DatumZahl) (verkaufsflaecheQm jahresMasseKg : Nat)
    (kleinstunternehmen ausgenommenesGetraenkArt29Abs7 : Bool) : Ergebnis :=
  if stichtag < 20300101 || ausgenommenesGetraenkArt29Abs7 then .nein
  else if verkaufsflaecheQm ≤ 100 then .nein
  else if kleinstunternehmen && jahresMasseKg ≤ 1000 then .nein
  else .ja

/-- Art. 29 Abs. 6, 7, 10 und 13: Erfüllt der Getränke-Endvertreiber die 10-%-Wiederverwendungsquote
    nach Abs. 6? `anteilProzent` wird als abgerundete ganze Prozentzahl übergeben (z. B. 9,9 % → 9).
    Vorbehaltlich der Nachweisfrist des Art. 30 Abs. 4. -/
def wiederverwendungsQuoteGetraenkeKonform (stichtag : DatumZahl)
    (anteilProzent verkaufsflaecheQm jahresMasseKg : Nat)
    (kleinstunternehmen ausgenommenesGetraenkArt29Abs7 : Bool) : Ergebnis :=
  match wiederverwendungsPflichtGetraenke stichtag verkaufsflaecheQm jahresMasseKg
      kleinstunternehmen ausgenommenesGetraenkArt29Abs7 with
  | .nein => .ja
  | .offen => .offen
  | .ja => if anteilProzent ≥ 10 then .ja else .nein

/-- Art. 32 Abs. 1, 2 und Art. 33 Abs. 1, 3, 4 im Take-away-Gastgewerbe: Darf das Café oder der
    Imbiss bei selbst mitgebrachtem Behältnis (`eigenesBehaeltnis = true`, Art. 32) bzw. beim
    obligatorischen Mehrwegsystem (`eigenesBehaeltnis = false`, Art. 33) nach diesen Vorschriften
    einen Aufpreis gegenüber der Einwegverpackung verlangen?
    * **Lesart zu den Stichtagen:** Art. 32 Abs. 2 und Art. 33 Abs. 3 nennen keinen eigenen
      Geltungsbeginn; nur Art. 32 Abs. 1 („Bis zum 12. Februar 2027“) und Art. 33 Abs. 1 („Bis zum
      12. Februar 2028“) setzen Fristen für die Bereitstellung der Systeme. Vor diesen Daten liefert
      das Modell ehrlich `offen`, weil Art. 32 Abs. 2 bzw. Art. 33 Abs. 3 bei freiwillig bereits
      ab dem allgemeinen Geltungsbeginn am 12. August 2026 (`art71_geltung`) angebotenen Systemen
      schon eingreifen können.
    * **Kleinstunternehmen:** Art. 32 enthält keine Kleinstunternehmens-Ausnahme (ab 12. Februar
      2027 daher auch für Kleinstunternehmen `.nein`). Art. 33 Abs. 4 nimmt Kleinstunternehmen
      dagegen vom gesamten Art. 33 aus, sodass nach Art. 33 PPWR kein Aufpreisverbot besteht
      (`.ja`, unbeschadet etwaiger nationaler Vorschriften). -/
def takeAwayAufpreisZulaessig (stichtag : DatumZahl) (eigenesBehaeltnis : Bool)
    (kleinstunternehmen : Bool) : Ergebnis :=
  if eigenesBehaeltnis then
    if stichtag ≥ 20270212 then .nein else .offen
  else if stichtag ≥ 20280212 then
    if kleinstunternehmen then .ja else .nein
  else .offen

/-- Verpackungsformat nach Art. 50 Abs. 1 und 8. -/
inductive PfandMaterial where
  | kunststoffFlasche
  | metallBehaelter
  | glasOderKarton
deriving DecidableEq, Repr

/-- Art. 50 Abs. 5: Erfüllt ein Mitgliedstaat die Voraussetzungen für eine Befreiung von der
    Pfandsystempflicht nach Art. 50 Abs. 2 (Sammelquote 2026 ≥ 80 % nach Gewicht und Antrag samt
    Umsetzungsplan bis 1. Januar 2028)? `sammelquote2026Prozent` als abgerundete ganze Prozentzahl. -/
def pfandAusnahmeAbs5VoraussetzungenErfuellt (sammelquote2026Prozent : Nat)
    (antragUndPlanBis2028 : Bool) : Bool :=
  sammelquote2026Prozent ≥ 80 && antragUndPlanBis2028

/-- Art. 50 Abs. 1 bis 5 und 8: Besteht ab 1. Januar 2029 grundsätzlich eine Unions-Pfandsystempflicht
    für das jeweilige Behältnis (`volumenMl` bis 3 000 ml = 3 Liter)?
    * `art50Abs4Ausnahme`: `true`, wenn das Getränk unter Art. 50 Abs. 4 Buchst. a bis d fällt:
      (a) Weinbauerzeugnisse nach Anhang VII Teil II Nr. 1, 3, 8, 9, 11, 12, 15, 16 und 17 der
      VO (EU) Nr. 1308/2013 (beachte: Nr. 4 bis 7 sind hier im Unterschied zu Art. 29 Abs. 7
      Buchst. b nicht aufgeführt) sowie aromatisierte Weinerzeugnisse nach VO (EU) Nr. 251/2014;
      (b) weinähnliche Erzeugnisse aus anderen Früchten/Gemüse und andere gegorene Getränke des
      KN-Codes 2206 00; (c) alkoholbasierte alkoholhaltige Getränke der KN-Position 2208;
      (d) Milch und Milcherzeugnisse nach Anhang I Teil XVI der VO (EU) Nr. 1308/2013.
    * `gastgewerbeVorOrtAbs3`: `true`, wenn alle drei kumulativen Bedingungen des Art. 50 Abs. 3
      Buchst. a bis c erfüllt sind (Öffnen, Konsum *und* Rückgabe der leeren Pfandverpackung
      erfolgen in den Räumlichkeiten des Gastgewerbes); der Mitgliedstaat kann dann ausnehmen
      (`offen`).
    * `art50Abs5Befreit`: Ist der Mitgliedstaat für dieses Verpackungsformat nach Art. 50 Abs. 5
      von Abs. 2 befreit (`some true` → `.nein`, `some false` → weiter, `none` → `.offen`)?
    * Für `< 100 ml` (0,1 l) kann der Mitgliedstaat bei technischer Unmöglichkeit ausnehmen
      (Art. 50 Abs. 4 UAbs. 2, `offen`).
    * Glas und Getränkekartons unterliegen nur einer Bemühenspflicht (Art. 50 Abs. 8, `offen`). -/
def pfandGrundpflicht (stichtag : DatumZahl) (material : PfandMaterial) (volumenMl : Nat)
    (art50Abs4Ausnahme gastgewerbeVorOrtAbs3 : Bool)
    (art50Abs5Befreit : Option Bool) : Ergebnis :=
  if stichtag < 20290101 then .offen
  else match material with
    | .glasOderKarton => .offen -- Art. 50 Abs. 8 („bemühen sich“)
    | .kunststoffFlasche | .metallBehaelter =>
      if volumenMl = 0 || volumenMl > 3000 then .nein
      else if art50Abs4Ausnahme then .nein
      else if volumenMl < 100 || gastgewerbeVorOrtAbs3 then .offen
      else
        match art50Abs5Befreit with
        | some true => .nein
        | some false => .ja
        | none => .offen

/-- Art. 50 Abs. 7: Erlischt eine nach Abs. 5 gewährte nationale Befreiung vom Pfandsystem?
    Liegt die getrennte Sammelquote in drei aufeinanderfolgenden Kalenderjahren jeweils unter 90 %,
    teilt die Kommission das Ende der Ausnahmeregelung mit. -/
def pfandAusnahmeErlischt (quoteJahr1 quoteJahr2 quoteJahr3 : Nat) : Bool :=
  quoteJahr1 < 90 && quoteJahr2 < 90 && quoteJahr3 < 90

-- Schwellen- und Grenzsätze --

theorem wiederverwendung_transport_und_getraenke_grenzen :
    -- Art. 29 Abs. 1 Transportverpackungen: Stichtag 20291231/20300101, Abs. 4, Abs. 13, Quote 39/40
    wiederverwendungsPflichtTransport 20291231 5000 false .keine = .nein ∧
    wiederverwendungsPflichtTransport 20300101 5000 false .keine = .ja ∧
    wiederverwendungsPflichtTransport 20300101 1000 true .keine = .nein ∧
    wiederverwendungsPflichtTransport 20300101 1001 true .keine = .ja ∧
    wiederverwendungsPflichtTransport 20300101 1000 false .keine = .ja ∧
    wiederverwendungsPflichtTransport 20300101 5000 false .gefahrgut = .nein ∧
    wiederverwendungsPflichtTransport 20300101 5000 false .kistePappeOderKarton = .nein ∧
    wiederverwendungsQuoteTransportKonform 20300101 39 5000 false .keine = .nein ∧
    wiederverwendungsQuoteTransportKonform 20300101 40 5000 false .keine = .ja ∧
    wiederverwendungsQuoteTransportKonform 20291231 39 5000 false .keine = .ja ∧
    -- Art. 29 Abs. 6 Getränke-Endvertreiber: Stichtag 20291231/20300101, Abs. 7, 10, 13, Quote 9/10
    wiederverwendungsPflichtGetraenke 20291231 200 5000 false false = .nein ∧
    wiederverwendungsPflichtGetraenke 20300101 100 5000 false false = .nein ∧
    wiederverwendungsPflichtGetraenke 20300101 101 1000 true false = .nein ∧
    wiederverwendungsPflichtGetraenke 20300101 101 1001 true false = .ja ∧
    wiederverwendungsPflichtGetraenke 20300101 101 1000 false false = .ja ∧
    wiederverwendungsPflichtGetraenke 20300101 200 5000 false true = .nein ∧
    wiederverwendungsQuoteGetraenkeKonform 20300101 9 200 5000 false false = .nein ∧
    wiederverwendungsQuoteGetraenkeKonform 20300101 10 200 5000 false false = .ja ∧
    wiederverwendungsQuoteGetraenkeKonform 20291231 9 200 5000 false false = .ja := by
  decide

theorem gastro_mehrweg_preisverbot :
    -- Art. 32 (eigenes Behältnis): Stichtagsnachbarn 20270211/20270212, keine Kleinstunternehmens-Ausnahme
    takeAwayAufpreisZulaessig 20270211 true false = .offen ∧
    takeAwayAufpreisZulaessig 20270212 true false = .nein ∧
    takeAwayAufpreisZulaessig 20270212 true true = .nein ∧
    -- Art. 33 (Mehrwegsystem): Stichtagsnachbarn 20280211/20280212, Kleinstunternehmen nach Abs. 4 ausgenommen
    takeAwayAufpreisZulaessig 20280211 false false = .offen ∧
    takeAwayAufpreisZulaessig 20280212 false false = .nein ∧
    takeAwayAufpreisZulaessig 20280212 false true = .ja := by
  decide

theorem pfand_liter_abs5_und_drei_jahre :
    -- Stichtag vor 2029 → .offen
    pfandGrundpflicht 20281231 .kunststoffFlasche 500 false false (some false) = .offen ∧
    -- Volumen- und Ausnahmegrenzen ab 1. Januar 2029
    pfandGrundpflicht 20290101 .kunststoffFlasche 3000 false false (some false) = .ja ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 3001 false false (some false) = .nein ∧
    pfandGrundpflicht 20290101 .metallBehaelter 500 true false (some false) = .nein ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 500 false true (some false) = .offen ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 99 false false (some false) = .offen ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 100 false false (some false) = .ja ∧
    pfandGrundpflicht 20290101 .glasOderKarton 500 false false (some false) = .offen ∧
    -- Art. 50 Abs. 5 Befreiung in `pfandGrundpflicht` und 79/80-Schwelle
    pfandGrundpflicht 20290101 .kunststoffFlasche 500 false false (some true) = .nein ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 500 false false none = .offen ∧
    pfandAusnahmeAbs5VoraussetzungenErfuellt 79 true = false ∧
    pfandAusnahmeAbs5VoraussetzungenErfuellt 80 true = true ∧
    pfandAusnahmeAbs5VoraussetzungenErfuellt 80 false = false ∧
    -- Art. 50 Abs. 7: drei aufeinanderfolgende Jahre unter 90 % (alle drei Positionen geprüft)
    pfandAusnahmeErlischt 89 89 89 = true ∧
    pfandAusnahmeErlischt 90 89 89 = false ∧
    pfandAusnahmeErlischt 89 90 89 = false ∧
    pfandAusnahmeErlischt 89 89 90 = false := by
  decide

end EuLawLean.PPWR
