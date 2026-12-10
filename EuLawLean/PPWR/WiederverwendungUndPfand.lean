import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.PPWR.RecyclingUndStoffe

/-!
# PPWR: Wiederverwendungsziele, Gastgewerbe und Pfand (Art. 29, 32, 33, 50, 71 VO (EU) 2025/40)

Fassung: Amtsblatt der EU L 2025/40 vom 22. 1. 2025 (`32025R0040`).

Modelliert:
* Art. 29 Abs. 1, 6, 10, 13: Verbindliche Wiederverwendungsquoten ab 2030 (40 % für bestimmte
  Transport- und Verkaufspackungen, 10 % für Getränke beim Endvertrieb) und Zielwerte ab 2040,
  Ausnahme für Endvertreiber bis höchstens 100 m² Verkaufsfläche (Abs. 10) und für
  Kleinstunternehmen bis höchstens 1 000 kg Verpackungen pro Jahr (Abs. 13).
* Art. 32 Abs. 1, 2 (ab 12. Februar 2027) und Art. 33 Abs. 1 bis 4 (ab 12. Februar 2028):
  Eigenes Behältnis mitbringen und wiederverwendbares Angebot im Take-away-Gastgewerbe jeweils ohne
  Preisaufschlag oder schlechtere Bedingungen; Kleinstunternehmens-Ausnahme in Art. 33 Abs. 4.
* Art. 50 Abs. 1 bis 4, 7: Pfand- und Rücknahmesystem ab 1. Januar 2029 (90-%-Sammlungsziel für
  Einwegkunststoffflaschen und Einwegmetallgetränkebehälter bis 3 Liter), Gastgewerbe-Vor-Ort-Ausnahme
  (Abs. 3), Wein-, Milch- und Spirituosenausnahme (Abs. 4), mitgliedstaatliche 80-%-Befreiung (Abs. 5)
  und deren Entfall nach drei aufeinanderfolgenden Jahren unter 90 % (Abs. 7).
* Art. 71: Allgemeiner Geltungsbeginn am 12. August 2026.

Nicht modelliert:
* Inseln mit unter 2 000 Einwohnern und dünn besiedelte Gemeinden (< 54 Einw./km², Art. 29 Abs. 11),
  Poolbildung von Endvertreibern (Abs. 12) sowie nationale Höherfestlegungen nach Art. 29 Abs. 15–16.
-/

namespace EuLawLean.PPWR

open EuLawLean

def art29_1 : Zitat := zitat "32025R0040" "Art. 29 Abs. 1"
  "dass mindestens 40 % solcher verwendeten Verpackungen insgesamt wiederverwendbare Verpackungen \
  innerhalb eines Wiederverwendungssystems sind."

def art29_6 : Zitat := zitat "32025R0040" "Art. 29 Abs. 6"
  "stellen Endvertreiber, die Verbrauchern alkoholische und nichtalkoholische Getränke in \
  Verkaufsverpackungen im Hoheitsgebiet eines Mitgliedstaats bereitstellen, sicher, dass mindestens \
  10 % dieser Produkte in wiederverwendbaren Verpackungen innerhalb eines Wiederverwendungssystems \
  bereitgestellt werden."

def art29_10 : Zitat := zitat "32025R0040" "Art. 29 Abs. 10"
  "Verfügt ein Endvertreiber in einem bestimmten Kalenderjahr über eine Verkaufsfläche von \
  höchstens 100 m2, so ist dieser Endvertreiber in diesem Kalenderjahr von der Verpflichtung zur \
  Erfüllung der Zielvorgaben gemäß Absatz 6 ausgenommen."

def art29_13 : Zitat := zitat "32025R0040" "Art. 29 Abs. 13"
  "höchstens 1 000 kg Verpackungen im Hoheitsgebiet eines Mitgliedstaats bereitgestellt haben"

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
  Pfanderhebung ausnehmen"

def art50_7 : Zitat := zitat "32025R0040" "Art. 50 Abs. 7"
  "Sinkt die Quote der getrennten Sammlung der in Absatz 1 genannten Verpackungen in einem \
  Mitgliedstaat und liegt sie in drei aufeinanderfolgenden Kalenderjahren für ein bestimmtes in \
  Verkehr gebrachtes Verpackungsformat unter 90 % nach Gewicht, so teilt die Kommission diesem \
  Mitgliedstaat mit, dass die Ausnahmeregelung nicht mehr gilt."

def art71_geltung : Zitat := zitat "32025R0040" "Art. 71"
  "Sie gilt ab dem 12. August 2026."

/-- Gilt die allgemeine Wiederverwendungsquote für Transportverpackungen nach Art. 29 Abs. 1 (ab 2030:
    40 %) bzw. für Getränke-Endvertreiber nach Art. 29 Abs. 6 (ab 2030: 10 %)? Prüft auch die beiden
    De-minimis-Schwellen (≤ 100 m² Verkaufsfläche in Abs. 10; Kleinstunternehmen ∧ ≤ 1 000 kg in
    Abs. 13). -/
def wiederverwendungsPflichtGetraenke (stichtag : DatumZahl) (verkaufsflaecheQm jahresMasseKg : Nat)
    (kleinstunternehmen ausgenommenesGetraenk : Bool) : Ergebnis :=
  if stichtag < 20300101 || ausgenommenesGetraenk then .nein
  else if verkaufsflaecheQm ≤ 100 then .nein
  else if kleinstunternehmen && jahresMasseKg ≤ 1000 then .nein
  else .ja

/-- Art. 32 und 33 im Take-away-Gastgewerbe: Darf das Café oder der Imbiss bei selbst mitgebrachtem
    Behältnis (ab 12.2.2027) bzw. beim obligatorischen Mehrwegsystem (ab 12.2.2028, außer
    Kleinstunternehmen) einen Aufpreis gegenüber der Einwegverpackung verlangen? -/
def takeAwayAufpreisZulaessig (stichtag : DatumZahl) (eigenesBehaeltnis : Bool)
    (kleinstunternehmen : Bool) : Ergebnis :=
  if eigenesBehaeltnis then
    if stichtag ≥ 20270212 then .nein else .offen
  else if stichtag ≥ 20280212 then
    if kleinstunternehmen then .offen else .nein
  else .offen

/-- Getränkeart für die Pfandausnahme nach Art. 50 Abs. 4. -/
inductive PfandMaterial where
  | kunststoffFlasche
  | metallBehaelter
  | glasOderKarton
deriving DecidableEq, Repr

/-- Art. 50 Abs. 1 bis 4: Besteht ab 1. Januar 2029 grundsätzlich eine Unions-Pfandsystempflicht für
    das jeweilige Behältnis (`volumenMl` bis 3 000 ml = 3 Liter)? Für `< 100 ml` (0,1 l) und bei
    Verzehr im Gastgewerbe darf der Mitgliedstaat ausnehmen (`offen`); für Wein, Milch und
    Spirituosen gilt Abs. 2 nicht (`nein`). -/
def pfandGrundpflicht (stichtag : DatumZahl) (material : PfandMaterial) (volumenMl : Nat)
    (weinMilchSpirituose gastgewerbeVorOrt : Bool) : Ergebnis :=
  if stichtag < 20290101 then .offen
  else match material with
    | .glasOderKarton => .offen -- Art. 50 Abs. 8 („bemühen sich“)
    | .kunststoffFlasche | .metallBehaelter =>
      if volumenMl = 0 || volumenMl > 3000 then .nein
      else if weinMilchSpirituose then .nein
      else if volumenMl < 100 || gastgewerbeVorOrt then .offen
      else .ja

/-- Art. 50 Abs. 7: Erlischt eine nach Abs. 5 gewährte nationale Befreiung vom Pfandsystem?
    Liegt die getrennte Sammelquote in drei aufeinanderfolgenden Kalenderjahren jeweils unter 90 %,
    teilt die Kommission das Ende der Ausnahmeregelung mit. -/
def pfandAusnahmeErlischt (quoteJahr1 quoteJahr2 quoteJahr3 : Nat) : Bool :=
  quoteJahr1 < 90 && quoteJahr2 < 90 && quoteJahr3 < 90

-- Schwellen- und Grenzsätze --

theorem wiederverwendung_ausnahmen_grenzen :
    wiederverwendungsPflichtGetraenke 20300101 100 5000 false false = .nein ∧
    wiederverwendungsPflichtGetraenke 20300101 101 1000 true false = .nein ∧
    wiederverwendungsPflichtGetraenke 20300101 101 1001 true false = .ja ∧
    wiederverwendungsPflichtGetraenke 20300101 101 1000 false false = .ja ∧
    wiederverwendungsPflichtGetraenke 20300101 200 5000 false true = .nein := by
  decide

theorem gastro_mehrweg_preisverbot :
    takeAwayAufpreisZulaessig 20270211 true false = .offen ∧
    takeAwayAufpreisZulaessig 20270212 true false = .nein ∧
    takeAwayAufpreisZulaessig 20280212 false false = .nein ∧
    takeAwayAufpreisZulaessig 20280212 false true = .offen := by
  decide

theorem pfand_liter_und_drei_jahre :
    pfandGrundpflicht 20290101 .kunststoffFlasche 3000 false false = .ja ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 3001 false false = .nein ∧
    pfandGrundpflicht 20290101 .metallBehaelter 500 true false = .nein ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 500 false true = .offen ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 99 false false = .offen ∧
    pfandGrundpflicht 20290101 .kunststoffFlasche 100 false false = .ja ∧
    pfandAusnahmeErlischt 89 89 89 = true ∧
    pfandAusnahmeErlischt 89 90 89 = false := by
  decide

end EuLawLean.PPWR
