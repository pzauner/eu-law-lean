import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.PPWR.RecyclingUndStoffe

/-!
# PPWR: Übermäßige Verpackungen und Formatbeschränkungen (Art. 24, 25, Anhang V VO (EU) 2025/40)

Fassung: Amtsblatt der EU L 2025/40 vom 22. 1. 2025 (`32025R0040`).

Modelliert:
* Art. 24 Abs. 1, 3, 5: Leerraumverhältnis von höchstens 50 % ab 1. Januar 2030 für
  Umverpackungen, Transportverpackungen und Verpackungen für den elektronischen Handel;
  Füllmaterial (Papier, Luftpolsterfolie, Schaumstoff, Holzwolle, Styropor-Chips) zählt als
  Leerraum; Ausnahme Abs. 5 für Verkaufsverpackungen als E-Commerce-Verpackung und für
  wiederverwendbare Verpackungen innerhalb eines Wiederverwendungssystems (vorbehaltlich Art. 10).
* Art. 25 Abs. 1, 4, Art. 70 Abs. 4 und Anhang V Nr. 1 bis 6: Beschränkungen für sechs
  Einwegformate ab 1. Januar 2030 (Bündelungsfolie, Obst und Gemüse unter 1,5 kg,
  Gastgewerbe-Vor-Ort-Verzehr, Einzelportionen im Gastgewerbe, Hotel-Kosmetik je Einzelbuchung,
  sehr leichte Kunststofftragetaschen), nationale Übergangsvorschriften bis 2030 sowie
  Kleinstunternehmens-Ausnahme für Nr. 3.

Nicht modelliert:
* Spezielle Berechnungsmethode der Kommission nach Art. 24 Abs. 2 (unregelmäßige Formen,
  Flüssigkeiten, Versandetikettfläche), die die Anwendbarkeit über „je nachdem, welcher Zeitpunkt
  der spätere ist“ verschieben kann.
* Nationale Ausnahmen für Obst/Gemüse nach Anhang V Nr. 2 (Verdunstungs- oder Stoßschutz, Bio-Trennung)
  sowie die qualitative Frage nach Art. 10 (Minimierung auf Funktionsmindestmaß), die in
  Grenzfällen zu `Ergebnis.offen` führen.
-/

namespace EuLawLean.PPWR

open EuLawLean

def art24_1 : Zitat := zitat "32025R0040" "Art. 24 Abs. 1"
  "Bis zum 1. Januar 2030 oder drei Jahre nach Inkrafttreten der gemäß Absatz 2 erlassenen \
  Durchführungsrechtsakte, je nachdem, welcher Zeitpunkt der spätere ist, müssen die \
  Wirtschaftsakteure, die Umverpackungen, Transportverpackungen oder Verpackungen für den \
  elektronischen Handel befüllen, sicherstellen, dass sich das Leerraumverhältnis als Prozentsatz \
  ausgedrückt auf maximal 50 % beläuft."

def art24_3_fuell : Zitat := zitat "32025R0040" "Art. 24 Abs. 3"
  "Raum, der mit Füllmaterial wie Papier, Luftpolstern, Luftpolsterfolie, Schwamm- oder \
  Schaumstoff-Füllmaterial, Holzwolle, Polystyrol oder Styropor-Chips befüllt ist, gilt als Leerraum."

def art24_5 : Zitat := zitat "32025R0040" "Art. 24 Abs. 5"
  "Wirtschaftsakteure, die Verkaufsverpackungen als Verpackungen für den elektronischen Handel oder \
  wiederverwendbare Verpackungen innerhalb eines Wiederverwendungssystems verwenden, sind von der \
  Verpflichtung nach Absatz 1 dieses Artikels ausgenommen."

def art25_1 : Zitat := zitat "32025R0040" "Art. 25 Abs. 1"
  "Ab 1. Januar 2030 dürfen Wirtschaftsakteure Verpackungen nicht in den Formaten und zu den \
  Verwendungszwecken, die in Anhang V aufgeführt sind, in Verkehr bringen."

def art25_4 : Zitat := zitat "32025R0040" "Art. 25 Abs. 4"
  "Abweichend von Absatz 1 dieses Artikels können die Mitgliedstaaten den Kleinstunternehmen im \
  Sinne der Empfehlung 2003/361/EG in der am 11. Februar 2025 geltenden Fassung gestatten, \
  Verpackungen in den in Anhang V Nummer 3 dieser Verordnung aufgeführten Formaten und für den in \
  Anhang V Nummer 3 dieser Verordnung aufgeführten Verwendungszweck in Verkehr zu bringen"

def anhang5_nr2 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegkunststoffverpackungen für fertigverpacktes frisches Obst und Gemüse mit einem Gewicht unter \
  1,5 kg."

def anhang5_nr3 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegkunststoffverpackungen für Lebensmittel und Getränke, die in den Räumlichkeiten des \
  Gastgewerbes befüllt und verzehrt werden;"

def anhang5_nr4 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegkunststoffverpackungen für Einzelportionen im Gastgewerbe, die für Würzmittel, Aufstriche, \
  Soßen, Kaffeesahne, Zucker und Gewürze verwendet werden, ausgenommen in den folgenden Fällen:"

def anhang5_nr5 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegverpackungen für Kosmetik-, Hygiene- und Toilettenartikel für die Verwendung im \
  Beherbergungssektor, wie in der NACE Rev. 2 — Aufstellung der statistischen Systematik der \
  Wirtschaftszweige beschrieben, die nur für eine einzelne Buchung und die Entsorgung vor der Ankunft \
  des nächsten Gastes bestimmt sind."

def anhang5_nr6 : Zitat := zitat "32025R0040" "Anhang V"
  "Sehr leichte Kunststofftragetaschen, ausgenommen sehr leichte Kunststofftragetaschen, die aus \
  Hygienegründen erforderlich sind oder als Verkaufsverpackung für lose Lebensmittel vorgesehen sind, \
  sofern dies zur Vermeidung von Lebensmittelverschwendung beiträgt."

/-- Verpackungsart für die Prüfung des Leerraumverhältnisses nach Art. 24 Abs. 1 und 5. -/
inductive LeerraumVerpackungsart where
  | umverpackung
  | transportverpackung
  | ecommerceVerpackung
  | verkaufsverpackungAlsEcommerce
  | wiederverwendbarImSystem
deriving DecidableEq, Repr

/-- Parameter einer Versand- oder Umverpackung nach Art. 24 Abs. 1 und 3. Füllmaterial (`fuellmaterialVolumen`)
    zählt rechtlich als Leerraum, nicht als Produktvolumen! -/
structure VersandPackung where
  art : LeerraumVerpackungsart
  gesamtVolumen : Nat
  produktOderVerkaufsVolumen : Nat
  fuellmaterialVolumen : Nat
  art10Eingehalten : Option Bool := some true
deriving DecidableEq, Repr

/-- Art. 24 Abs. 1, 3, 5: Zulässigkeit des Leerraums ohne Rundungsverfälschung (`2 * leerraum ≤ gesamt`).
    Bei fehlendem Gesamtvolumen oder ungültigem Volumenverhältnis liefert die Prüfung `offen`. -/
def leerraumZulaessig (stichtag : DatumZahl) (p : VersandPackung) : Ergebnis :=
  if p.gesamtVolumen = 0 || p.produktOderVerkaufsVolumen > p.gesamtVolumen then .offen
  else
    match p.art with
    | .verkaufsverpackungAlsEcommerce | .wiederverwendbarImSystem =>
      match p.art10Eingehalten with
      | some true => .ja
      | some false => .nein
      | none => .offen
    | .umverpackung | .transportverpackung | .ecommerceVerpackung =>
      if stichtag < 20300101 then .ja
      else
        -- Art. 24 Abs. 3: Differenz `gesamt - verkauf` ist bereits der gesamte Raum außerhalb
        -- der Verkaufsverpackung; darin befindliches Füllmaterial mindert diesen Leerraum nicht.
        if 2 * (p.gesamtVolumen - p.produktOderVerkaufsVolumen) ≤ p.gesamtVolumen then .ja
        else .nein

/-- Genauer: Modell mit getrenntem Netto-Leerraum (`luftVolumen`) und `fuellmaterialVolumen`, das
    zeigt, warum Luftpolster/Papier die 50-%-Grenze nicht senken (Art. 24 Abs. 3 Unterabsatz 2). -/
def leerraumProzentMitFuellungOk (stichtag : DatumZahl) (art : LeerraumVerpackungsart)
    (verkaufsVolumen luftVolumen fuellmaterialVolumen : Nat) : Ergebnis :=
  match art with
  | .verkaufsverpackungAlsEcommerce | .wiederverwendbarImSystem => .offen -- hängt an Art. 10
  | _ =>
    if stichtag < 20300101 then .ja
    else
      let leerraum := luftVolumen + fuellmaterialVolumen
      let gesamt := verkaufsVolumen + leerraum
      if gesamt = 0 then .offen
      else if 2 * leerraum ≤ gesamt then .ja
      else .nein

/-- Fälle des Anhangs V zur Formatbeschränkung nach Art. 25 Abs. 1. -/
inductive AnhangVFall where
  /-- Nr. 1: Einwegkunststoff-Bündelungsfolie an Verkaufsstelle; `zurHandhabungErforderlich = true` ist ausgenommen. -/
  | buendelungEinweg (zurHandhabungErforderlich : Bool)
  /-- Nr. 2: Frisches Obst und Gemüse in Einwegkunststoff mit Gewicht in Gramm (`gewichtGramm < 1500`). -/
  | obstGemueseEinweg (gewichtGramm : Nat) (mitgliedstaatAusnahme : Bool)
  /-- Nr. 3: Einwegkunststoff beim Verzehr vor Ort im Gastgewerbe. -/
  | gastgewerbeVorOrt (keinTrinkwasser : Bool) (kleinstunternehmenMitAusnahme : Bool)
  /-- Nr. 4: Einzelportionen Soßen/Zucker im Gastgewerbe. -/
  | einzelportionGastgewerbe (mitSpeisenZumMitnehmen : Bool) (medizinischePflege : Bool)
  /-- Nr. 5: Einwegkosmetik und -hygiene je Einzelbuchung im Hotel- oder Beherbergungssektor. -/
  | hotelEinzelbuchungKosmetik
  /-- Nr. 6: Sehr leichte Kunststofftragetaschen. -/
  | sehrLeichteTragetasche (hygieneOderLoseLebensmittel : Bool)
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1 und 4, Art. 70 Abs. 4 sowie Anhang V: Darf dieses Einwegformat in Verkehr
    gebracht werden? Vor 2030 gilt Art. 25 Abs. 1 noch nicht, allerdings können Mitgliedstaaten
    für Nr. 2 und 3 vor 2025 erlassene Verbote beibehalten (`nationalesAltverbotVor2025`). -/
def formatZulaessig (stichtag : DatumZahl) (nationalesAltverbotVor2025 : Bool)
    (fall : AnhangVFall) : Ergebnis :=
  if stichtag < 20300101 then
    match fall with
    | .obstGemueseEinweg g _ =>
      if g < 1500 && nationalesAltverbotVor2025 then .nein else .offen
    | .gastgewerbeVorOrt false false =>
      if nationalesAltverbotVor2025 then .nein else .ja
    | _ => .ja
  else
    match fall with
    | .buendelungEinweg true => .ja
    | .buendelungEinweg false => .nein
    | .obstGemueseEinweg g mAusn =>
      if g ≥ 1500 then .ja
      else if mAusn then .offen
      else .nein
    | .gastgewerbeVorOrt keinWasser kleinstAusn =>
      if keinWasser || kleinstAusn then .ja else .nein
    | .einzelportionGastgewerbe takeAway pflege =>
      if takeAway || pflege then .ja else .nein
    | .hotelEinzelbuchungKosmetik => .nein
    | .sehrLeichteTragetasche hygieneLose =>
      if hygieneLose then .ja else .nein

-- Schwellen- und Grenzsätze --

theorem leerraum_fuellmaterial_falle :
    -- 50 L Verkaufsware + 20 L Luft + 30 L Styropor-Chips = 50 % Leerraum → genau an der Grenze zulässig
    leerraumProzentMitFuellungOk 20300101 .ecommerceVerpackung 50 20 30 = .ja ∧
    -- Schon 31 L Styropor-Chips (51 L Leerraum / 101 L gesamt > 50 %) → unzulässig!
    leerraumProzentMitFuellungOk 20300101 .ecommerceVerpackung 50 20 31 = .nein ∧
    -- Vor 2030 keine Art.-24-Abs.-1-Sperre
    leerraumProzentMitFuellungOk 20291231 .ecommerceVerpackung 50 20 31 = .ja ∧
    -- Ausnahme Art. 24 Abs. 5 für wiederverwendbare Systemverpackung hängt nur noch an Art. 10
    leerraumZulaessig 20300101
      { art := .wiederverwendbarImSystem, gesamtVolumen := 100,
        produktOderVerkaufsVolumen := 20, fuellmaterialVolumen := 60 } = .ja := by
  decide

theorem anhang5_schwellen :
    formatZulaessig 20300101 false (.obstGemueseEinweg 1499 false) = .nein ∧
    formatZulaessig 20300101 false (.obstGemueseEinweg 1500 false) = .ja ∧
    formatZulaessig 20300101 false (.buendelungEinweg false) = .nein ∧
    formatZulaessig 20300101 false (.buendelungEinweg true) = .ja ∧
    formatZulaessig 20300101 false (.gastgewerbeVorOrt false false) = .nein ∧
    formatZulaessig 20300101 false (.gastgewerbeVorOrt false true) = .ja ∧
    formatZulaessig 20300101 false (.einzelportionGastgewerbe false false) = .nein ∧
    formatZulaessig 20300101 false (.einzelportionGastgewerbe true false) = .ja ∧
    formatZulaessig 20300101 false .hotelEinzelbuchungKosmetik = .nein ∧
    formatZulaessig 20300101 false (.sehrLeichteTragetasche false) = .nein ∧
    formatZulaessig 20300101 false (.sehrLeichteTragetasche true) = .ja := by
  decide

end EuLawLean.PPWR
