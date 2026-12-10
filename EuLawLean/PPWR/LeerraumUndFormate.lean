import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.PPWR.RecyclingUndStoffe

/-!
# PPWR: Übermäßige Verpackungen und Formatbeschränkungen (Art. 10, 24, 25, 70, Anhang V VO (EU) 2025/40)

Fassung: Amtsblatt der EU L 2025/40 vom 22. 1. 2025 (`32025R0040`).

Modelliert:
* Art. 24 Abs. 1, 3, 5 i. V. m. Art. 10 Abs. 1: Leerraumverhältnis von höchstens 50 % ab dem
  1. Januar 2030 oder drei Jahre nach Inkrafttreten der Durchführungsrechtsakte nach Art. 24 Abs. 2
  (je nachdem, welcher Zeitpunkt der spätere ist, abgebildet über `Option DatumZahl`) für
  Umverpackungen, Transportverpackungen und Verpackungen für den elektronischen Handel
  (Lesart: Rohformel nach Abs. 3 ohne die besondere Berechnungsmethode nach Abs. 2).
  Füllmaterial zählt als Leerraum. Ausnahme Abs. 5 für Verkaufsverpackungen als
  E-Commerce-Verpackung und für wiederverwendbare Verpackungen innerhalb eines
  Wiederverwendungssystems (vorbehaltlich Art. 10 ab 1. Januar 2030, über `art10Eingehalten : Option Bool`
  mit Default `none`).
* Art. 25 Abs. 1, 4, Art. 70 Abs. 4, Art. 3 Abs. 1 Nr. 57 sowie Anhang V Nr. 1 bis 6:
  Beschränkungen für sechs Einwegformate ab 1. Januar 2030 (Einwegumverpackungen aus Kunststoff
  zur Bündelung an der Verkaufsstelle, fertigverpacktes frisches Obst und Gemüse unter 1,5 kg samt
  Parameter für mitgliedstaatliche Ausnahmen nach Anhang V Nr. 2 Satz 2, Gastgewerbe-Vor-Ort-Verzehr
  samt Trinkwasser- und Kleinstunternehmens-Ausnahme nach Art. 25 Abs. 4, Einzelportionen im
  Gastgewerbe, Hotel-Kosmetik je Einzelbuchung, sehr leichte Kunststofftragetaschen mit Wandstärke
  unter 15 Mikron) sowie beibehaltene nationale Vorschriften für Anhang V Nr. 2 und 3 bis zum
  1. Januar 2030 nach Art. 70 Abs. 4.

Nicht modelliert:
* Spezielle Berechnungsmethode der Durchführungsrechtsakte der Kommission nach Art. 24 Abs. 2
  (unregelmäßige Formen, Flüssigkeiten, mehrere Verkaufsverpackungen, Versandetikettfläche).
* Leerraumbeschränkung für Verkaufsverpackungen ab 12. Februar 2028 (Art. 24 Abs. 4) sowie die
  inhaltliche Bewertung der Verpackungsminimierung nach Art. 10 Abs. 1 bis 4 (Leistungskriterien
  des Anhangs IV, Muster-, Marken- und Herkunftsausnahmen).
* Vor dem 1. Januar 2025 erlassene nationale Beschränkungen für Formate und Verwendungen des
  Anhangs V aus *nicht* in Anhang V aufgeführten Materialien (Art. 25 Abs. 2), die über 2030
  hinaus aufrechterhalten werden können.
* Leitlinien der Kommission nach Art. 25 Abs. 6 (einschließlich der nicht erschöpfenden Liste von
  Obst und Gemüse, das von Anhang V Nr. 2 ausgenommen ist).
* Inhaltliche Prüfung beibehaltener nationaler Vorschriften nach Art. 70 Abs. 4 sowie der
  tatbestandlichen Nachweise nach Art. 25 Abs. 4 (technische Unmöglichkeit) und Anhang V Nr. 2
  Satz 2 (Vermeidung von Wasserverlust/Erschütterungen/Oxidation, Bio-Trennung nach VO (EU) 2018/848).
-/

namespace EuLawLean.PPWR

open EuLawLean

def art3_1_57 : Zitat := zitat "32025R0040" "Art. 3 Abs. 1 Nr. 57"
  "„sehr leichte Kunststofftragetaschen“ Kunststofftragetaschen mit einer Wandstärke unter 15 \
  Mikron;"

def art10_1 : Zitat := zitat "32025R0040" "Art. 10 Abs. 1"
  "Ab dem 1. Januar 2030 stellt der Erzeuger oder Importeur sicher, dass die in Verkehr gebrachten \
  Verpackungen so gestaltet sind, dass ihr Gewicht und ihr Volumen unter Berücksichtigung der Form \
  und des Materials, aus dem die Verpackungen bestehen, auf das zur Gewährleistung ihrer \
  Funktionsfähigkeit erforderliche Mindestmaß reduziert sind."

def art24_1 : Zitat := zitat "32025R0040" "Art. 24 Abs. 1"
  "Bis zum 1. Januar 2030 oder drei Jahre nach Inkrafttreten der gemäß Absatz 2 erlassenen \
  Durchführungsrechtsakte, je nachdem, welcher Zeitpunkt der spätere ist, müssen die \
  Wirtschaftsakteure, die Umverpackungen, Transportverpackungen oder Verpackungen für den \
  elektronischen Handel befüllen, sicherstellen, dass sich das Leerraumverhältnis als Prozentsatz \
  ausgedrückt auf maximal 50 % beläuft."

def art24_3_a : Zitat := zitat "32025R0040" "Art. 24 Abs. 3"
  "„Leerraum“ die Differenz zwischen dem Gesamtvolumen von Umverpackungen, Transportverpackungen \
  oder Verpackungen für den elektronischen Handel und dem Volumen der darin enthaltenen \
  Verkaufsverpackungen;"

def art24_3_b : Zitat := zitat "32025R0040" "Art. 24 Abs. 3"
  "„Leerraumverhältnis“ das Verhältnis des Leerraums im Sinne von Buchstabe a zum Gesamtvolumen \
  der Umverpackungen, Transportverpackungen oder Verpackungen für den elektronischen Handel."

def art24_3_fuell : Zitat := zitat "32025R0040" "Art. 24 Abs. 3"
  "Raum, der mit Füllmaterial wie Papier, Luftpolstern, Luftpolsterfolie, Schwamm- oder \
  Schaumstoff-Füllmaterial, Holzwolle, Polystyrol oder Styropor-Chips befüllt ist, gilt als Leerraum."

def art24_5 : Zitat := zitat "32025R0040" "Art. 24 Abs. 5"
  "Wirtschaftsakteure, die Verkaufsverpackungen als Verpackungen für den elektronischen Handel oder \
  wiederverwendbare Verpackungen innerhalb eines Wiederverwendungssystems verwenden, sind von der \
  Verpflichtung nach Absatz 1 dieses Artikels ausgenommen."

def art24_5_art10 : Zitat := zitat "32025R0040" "Art. 24 Abs. 5"
  "Sie müssen jedoch sicherstellen, dass diese Verkaufsverpackungen den in Artikel 10 festgelegten \
  Anforderungen entsprechen."

def art25_1 : Zitat := zitat "32025R0040" "Art. 25 Abs. 1"
  "Ab 1. Januar 2030 dürfen Wirtschaftsakteure Verpackungen nicht in den Formaten und zu den \
  Verwendungszwecken, die in Anhang V aufgeführt sind, in Verkehr bringen."

def art25_4 : Zitat := zitat "32025R0040" "Art. 25 Abs. 4"
  "Abweichend von Absatz 1 dieses Artikels können die Mitgliedstaaten den Kleinstunternehmen im \
  Sinne der Empfehlung 2003/361/EG in der am 11. Februar 2025 geltenden Fassung gestatten, \
  Verpackungen in den in Anhang V Nummer 3 dieser Verordnung aufgeführten Formaten und für den in \
  Anhang V Nummer 3 dieser Verordnung aufgeführten Verwendungszweck in Verkehr zu bringen, wenn \
  nachgewiesen wurde, dass es technisch nicht möglich ist, keine derartigen Verpackungen zu \
  verwenden oder Zugang zu Infrastrukturen zu erhalten, die für ein funktionierendes \
  Wiederverwendungssystems erforderlich sind."

def art70_4 : Zitat := zitat "32025R0040" "Art. 70 Abs. 4"
  "Die Mitgliedstaaten können nationale Vorschriften zur Beschränkung des Inverkehrbringens von \
  Verpackungen in den in Anhang V Nummern 2 und 3 aufgeführten Formaten und Verwendungen bis zum \
  1. Januar 2030 beibehalten. Artikel 4 Absatz 3 gilt für diese nationalen Maßnahmen bis zum \
  1. Januar 2030 nicht."

def anhang5_nr1 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegkunststoffverpackungen, die an der Verkaufsstelle zur Bündelung von Waren verwendet \
  werden, die in Flaschen, Dosen, Töpfen, Gefäßen und Packungen verkauft werden, die als \
  Convenience-Verpackungen ausgelegt sind, um den Verbrauchern den Kauf von mehr als einem Produkt \
  zu ermöglichen oder nahezulegen. Dies schließt Umverpackungen aus, die zur Erleichterung der \
  Handhabung erforderlich sind."

def anhang5_nr2 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegkunststoffverpackungen für fertigverpacktes frisches Obst und Gemüse mit einem Gewicht unter \
  1,5 kg."

def anhang5_nr2_ausnahme : Zitat := zitat "32025R0040" "Anhang V"
  "Die Mitgliedstaaten können Ausnahmen hinsichtlich dieser Beschränkung vorsehen, wenn \
  nachgewiesen ist, dass der Verlust von Wasser oder der Prallheit, mikrobiologische Gefahren oder \
  physische Erschütterungen und Oxidation vermieden werden müssen oder wenn keine andere \
  Möglichkeit besteht, die Vermischung von ökologischem/biologischem Obst und Gemüse mit \
  nichtökologischem/nichtbiologischem Obst und Gemüse gemäß den Anforderungen hinsichtlich der \
  Zertifizierung oder Kennzeichnung in der Verordnung (EU) 2018/848 des Europäischen Parlaments und \
  des Rates (1) zu vermeiden, ohne unverhältnismäßige wirtschaftliche und administrative Kosten zu \
  verursachen."

def anhang5_nr3 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegkunststoffverpackungen für Lebensmittel und Getränke, die in den Räumlichkeiten des \
  Gastgewerbes befüllt und verzehrt werden;"

def anhang5_nr3_trinkwasser : Zitat := zitat "32025R0040" "Anhang V"
  "Betriebe des Gastgewerbes, die keinen Zugang zu Trinkwasser haben, sind ausgenommen."

def anhang5_nr4 : Zitat := zitat "32025R0040" "Anhang V"
  "Einwegkunststoffverpackungen für Einzelportionen im Gastgewerbe, die für Würzmittel, Aufstriche, \
  Soßen, Kaffeesahne, Zucker und Gewürze verwendet werden, ausgenommen in den folgenden Fällen:"

def anhang5_nr4_a : Zitat := zitat "32025R0040" "Anhang V"
  "Die Verpackungen werden zusammen mit Speisen zum Mitnehmen zum unmittelbaren Verzehr ohne \
  weitere Zubereitung bereitgestellt;"

def anhang5_nr4_b : Zitat := zitat "32025R0040" "Anhang V"
  "die Verpackungen sind erforderlich, um Sicherheit und Hygiene in Einrichtungen zu gewährleisten, \
  in denen individuelle Pflege medizinisch erforderlich ist, etwa Krankenhäuser, Kliniken oder \
  Pflegeheime."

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

/-- Parameter einer Versand- oder Umverpackung nach Art. 24 Abs. 1 und 3.
    * `verkaufsverpackungsVolumen`: Volumen der darin enthaltenen Verkaufsverpackungen gemäß
      Art. 24 Abs. 3 Buchst. a (Art. 24 Abs. 3 bezieht sich auf Verkaufsverpackungen, nicht auf
      unverpackte Produkte).
    * `fuellmaterialVolumen`: Volumen des verwendeten Füllmaterials (zählt nach Art. 24 Abs. 3
      UAbs. 2 als Leerraum; geometrisch muss `verkaufsverpackungsVolumen + fuellmaterialVolumen ≤ gesamtVolumen`
      gelten).
    * `art10Eingehalten`: Einhaltung der Minimierungspflicht nach Art. 10 Abs. 1 (gilt ab
      1. Januar 2030); Default ist ehrlich `none`, da Art. 10 eine wertende Einzelfallprüfung
      erfordert. -/
structure VersandPackung where
  art : LeerraumVerpackungsart
  gesamtVolumen : Nat
  verkaufsverpackungsVolumen : Nat
  fuellmaterialVolumen : Nat
  art10Eingehalten : Option Bool := none
deriving DecidableEq, Repr

/-- Hilfsfunktion für die gemeinsame Bewertung von Art. 24 Abs. 1, 3 und 5 i. V. m. Art. 10 Abs. 1
    in der Lesart „Rohformel nach Abs. 3 ohne die besondere Berechnungsmethode nach Abs. 2“. -/
private def bewerteLeerraumRoh (stichtag : DatumZahl) (beginnArt24Abs1 : Option DatumZahl)
    (art : LeerraumVerpackungsart) (gesamtVolumen leerraum : Nat)
    (art10Eingehalten : Option Bool) : Ergebnis :=
  if gesamtVolumen = 0 || leerraum > gesamtVolumen then .offen
  else
    match art with
    | .verkaufsverpackungAlsEcommerce | .wiederverwendbarImSystem =>
      -- Art. 24 Abs. 5 nimmt von Abs. 1 aus; Art. 10 Abs. 1 gilt erst ab 1. Januar 2030.
      if stichtag < 20300101 then .ja
      else
        match art10Eingehalten with
        | some true => .ja
        | some false => .nein
        | none => .offen
    | .umverpackung | .transportverpackung | .ecommerceVerpackung =>
      if stichtag < 20300101 then .ja
      else
        let rohOk := 2 * leerraum ≤ gesamtVolumen
        match beginnArt24Abs1 with
        | some b =>
          if stichtag < max 20300101 b then .ja
          else if rohOk then .ja
          else .nein
        | none =>
          -- Bei unbekanntem Inkrafttreten der Durchführungsrechtsakte nach Abs. 2 ist eine
          -- Überschreitung von 50 % ab 2030 noch unbestimmt (`offen`).
          if rohOk then .ja else .offen

/-- Art. 24 Abs. 1, 3, 5 i. V. m. Art. 10 Abs. 1 (Lesart: Rohformel nach Abs. 3 ohne Methode nach
    Abs. 2): Zulässigkeit des Leerraums ohne Rundungsverfälschung (`2 * leerraum ≤ gesamt`).
    * `beginnArt24Abs1`: maßgeblicher Geltungsbeginn nach Art. 24 Abs. 1 (1. Januar 2030 oder drei
      Jahre nach Inkrafttreten der Durchführungsrechtsakte nach Abs. 2, je nachdem, welcher
      Zeitpunkt der spätere ist); `none`, wenn noch nicht bekannt.
    * Bei fehlendem Gesamtvolumen oder geometrisch unmöglichen Angaben
      (`verkaufsverpackungsVolumen + fuellmaterialVolumen > gesamtVolumen`) liefert die Prüfung
      `offen`. -/
def leerraumZulaessig (stichtag : DatumZahl) (beginnArt24Abs1 : Option DatumZahl)
    (p : VersandPackung) : Ergebnis :=
  if p.gesamtVolumen = 0 || p.verkaufsverpackungsVolumen + p.fuellmaterialVolumen > p.gesamtVolumen then
    .offen
  else
    -- Art. 24 Abs. 3: Differenz `gesamt - verkauf` ist der gesamte Raum außerhalb der
    -- Verkaufsverpackungen; darin befindliches Füllmaterial mindert diesen Leerraum nicht.
    bewerteLeerraumRoh stichtag beginnArt24Abs1 p.art p.gesamtVolumen
      (p.gesamtVolumen - p.verkaufsverpackungsVolumen) p.art10Eingehalten

/-- Variante mit getrenntem Netto-Leerraum (`luftVolumen`) und `fuellmaterialVolumen` in derselben
    Lesart (Rohformel nach Abs. 3 ohne Methode nach Abs. 2), die zeigt, warum Luftpolster/Papier
    die 50-%-Grenze nicht senken (Art. 24 Abs. 3 UAbs. 2). Verhält sich hinsichtlich `beginnArt24Abs1`
    und `art10Eingehalten` identisch zu `leerraumZulaessig`. -/
def leerraumProzentMitFuellungOk (stichtag : DatumZahl) (beginnArt24Abs1 : Option DatumZahl)
    (art : LeerraumVerpackungsart)
    (verkaufsverpackungsVolumen luftVolumen fuellmaterialVolumen : Nat)
    (art10Eingehalten : Option Bool := none) : Ergebnis :=
  let leerraum := luftVolumen + fuellmaterialVolumen
  let gesamt := verkaufsverpackungsVolumen + leerraum
  bewerteLeerraumRoh stichtag beginnArt24Abs1 art gesamt leerraum art10Eingehalten

/-- Fälle des Anhangs V zur Formatbeschränkung nach Art. 25 Abs. 1. -/
inductive AnhangVFall where
  /-- Nr. 1: Einwegumverpackungen aus Kunststoff zur Bündelung an der Verkaufsstelle;
      `zurHandhabungErforderlich = true` schließt die Beschränkung aus (Anhang V Nr. 1 Satz 2). -/
  | buendelungEinweg (zurHandhabungErforderlich : Bool)
  /-- Nr. 2: Einwegkunststoffverpackungen für fertigverpacktes frisches Obst und Gemüse mit Gewicht
      in Gramm (`gewichtGramm < 1500`).
      `mitgliedstaatAusnahme`: `some true`, wenn der Mitgliedstaat eine Ausnahme nach Anhang V
      Nr. 2 Satz 2 vorgesehen hat und die tatbestandlichen Voraussetzungen nachgewiesen sind;
      `some false`, wenn keine solche Ausnahme greift; `none`, wenn dies offen ist. -/
  | obstGemueseEinweg (gewichtGramm : Nat) (mitgliedstaatAusnahme : Option Bool)
  /-- Nr. 3: Einwegkunststoffverpackungen beim Befüllen und Verzehr in den Räumlichkeiten des
      Gastgewerbes.
      * `keinTrinkwasser`: Betrieb hat keinen Zugang zu Trinkwasser (Anhang V Nr. 3 letzter Satz).
      * `kleinstunternehmenMitAusnahme`: Mitgliedstaat hat dem Kleinstunternehmen die Ausnahme nach
        Art. 25 Abs. 4 gestattet und der Nachweis der technischen Unmöglichkeit ist erbracht. -/
  | gastgewerbeVorOrt (keinTrinkwasser : Bool) (kleinstunternehmenMitAusnahme : Bool)
  /-- Nr. 4: Einwegkunststoffverpackungen für Einzelportionen (Würzmittel, Aufstriche, Soßen,
      Kaffeesahne, Zucker, Gewürze) im Gastgewerbe; Buchst. a (mit Speisen zum Mitnehmen) und
      Buchst. b (medizinisch erforderliche individuelle Pflege) sind ausgenommen. -/
  | einzelportionGastgewerbe (mitSpeisenZumMitnehmen : Bool) (medizinischePflege : Bool)
  /-- Nr. 5: Einwegverpackungen für Kosmetik-, Hygiene- und Toilettenartikel im Beherbergungssektor
      je Einzelbuchung. -/
  | hotelEinzelbuchungKosmetik
  /-- Nr. 6: Kunststofftragetaschen mit `wandstaerkeMikron`. Nur Wandstärken unter 15 Mikron
      (Art. 3 Abs. 1 Nr. 57) sind „sehr leichte Kunststofftragetaschen“; ab 15 Mikron greift
      Anhang V Nr. 6 nicht. -/
  | sehrLeichteTragetasche (wandstaerkeMikron : Nat) (hygieneOderLoseLebensmittel : Bool)
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1 und 4, Art. 70 Abs. 4 sowie Anhang V Nr. 1 bis 6: Darf dieses Einwegformat in
    Verkehr gebracht werden?
    * Vor dem 1. Januar 2030 gilt Art. 25 Abs. 1 noch nicht. Nach Art. 70 Abs. 4 können
      Mitgliedstaaten jedoch nationale Vorschriften zur Beschränkung der in Anhang V Nr. 2 und 3
      aufgeführten Formate und Verwendungen bis zum 1. Januar 2030 beibehalten
      (`nationaleVorschriftArt70Abs4`). Die EU-Ausnahmen des Art. 25 Abs. 4 und des Anhangs V
      begrenzen diese beibehaltenen nationalen Vorschriften nicht; besteht eine solche nationale
      Vorschrift, bleibt die Zulässigkeit vor 2030 daher `offen` (nationales Recht). Ohne nationale
      Vorschrift besteht vor 2030 keine Beschränkung nach Art. 25 Abs. 1 / Art. 70 Abs. 4 (`.ja`).
    * Art. 25 Abs. 2 (andere Materialien, vor 1. Januar 2025) ist nicht modelliert. -/
def formatZulaessig (stichtag : DatumZahl) (nationaleVorschriftArt70Abs4 : Bool)
    (fall : AnhangVFall) : Ergebnis :=
  if stichtag < 20300101 then
    match fall with
    | .obstGemueseEinweg g _ =>
      if g < 1500 && nationaleVorschriftArt70Abs4 then .offen else .ja
    | .gastgewerbeVorOrt _ _ =>
      if nationaleVorschriftArt70Abs4 then .offen else .ja
    | _ => .ja
  else
    match fall with
    | .buendelungEinweg true => .ja
    | .buendelungEinweg false => .nein
    | .obstGemueseEinweg g mAusn =>
      if g ≥ 1500 then .ja
      else
        match mAusn with
        | some true => .ja
        | some false => .nein
        | none => .offen
    | .gastgewerbeVorOrt keinWasser kleinstAusn =>
      if keinWasser || kleinstAusn then .ja else .nein
    | .einzelportionGastgewerbe takeAway pflege =>
      if takeAway || pflege then .ja else .nein
    | .hotelEinzelbuchungKosmetik => .nein
    | .sehrLeichteTragetasche wandstaerkeMikron hygieneLose =>
      if wandstaerkeMikron ≥ 15 || hygieneLose then .ja else .nein

-- Schwellen- und Grenzsätze --

theorem leerraum_fuellmaterial_und_art10 :
    -- 50 L Verkaufsverpackung + 20 L Luft + 30 L Styropor-Chips = 50 % Leerraum → genau zulässig
    leerraumProzentMitFuellungOk 20300101 (some 20300101) .ecommerceVerpackung 50 20 30 = .ja ∧
    -- Schon 31 L Styropor-Chips (51 L Leerraum / 101 L gesamt > 50 %) → unzulässig
    leerraumProzentMitFuellungOk 20300101 (some 20300101) .ecommerceVerpackung 50 20 31 = .nein ∧
    -- Bei unbekanntem Durchführungsrechtsakt-Beginn (Art. 24 Abs. 1/2) bleibt Überschreitung offen
    leerraumProzentMitFuellungOk 20300101 none .ecommerceVerpackung 50 20 31 = .offen ∧
    -- Bei nach hinten verschobenem Beginn (z. B. 2031-06-01) vor dem Beginn zulässig, ab Beginn unzulässig
    leerraumProzentMitFuellungOk 20300101 (some 20310601) .ecommerceVerpackung 50 20 31 = .ja ∧
    leerraumProzentMitFuellungOk 20310601 (some 20310601) .ecommerceVerpackung 50 20 31 = .nein ∧
    -- Stichtagsnachbar vor 2030: keine Art.-24-Abs.-1-Sperre
    leerraumProzentMitFuellungOk 20291231 (some 20300101) .ecommerceVerpackung 50 20 31 = .ja ∧
    -- Beidseitige Grenzfälle und Geometrieprüfung in `leerraumZulaessig`
    leerraumZulaessig 20300101 (some 20300101)
      { art := .ecommerceVerpackung, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 50, fuellmaterialVolumen := 30 } = .ja ∧
    leerraumZulaessig 20300101 (some 20300101)
      { art := .ecommerceVerpackung, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 49, fuellmaterialVolumen := 30 } = .nein ∧
    leerraumZulaessig 20300101 none
      { art := .ecommerceVerpackung, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 49, fuellmaterialVolumen := 30 } = .offen ∧
    leerraumZulaessig 20291231 (some 20300101)
      { art := .ecommerceVerpackung, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 49, fuellmaterialVolumen := 30 } = .ja ∧
    -- Ungültige Volumina (0 gesamt oder Füllmaterial + Verkaufsverpackung > gesamt) → .offen
    leerraumZulaessig 20300101 (some 20300101)
      { art := .ecommerceVerpackung, gesamtVolumen := 0,
        verkaufsverpackungsVolumen := 0, fuellmaterialVolumen := 0 } = .offen ∧
    leerraumZulaessig 20300101 (some 20300101)
      { art := .ecommerceVerpackung, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 50, fuellmaterialVolumen := 51 } = .offen ∧
    -- Art. 24 Abs. 5 + Art. 10 Abs. 1: einheitlich in beiden Funktionen, Default `none` → `.offen` ab 2030
    leerraumZulaessig 20300101 (some 20300101)
      { art := .wiederverwendbarImSystem, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 20, fuellmaterialVolumen := 60 } = .offen ∧
    leerraumProzentMitFuellungOk 20300101 (some 20300101) .wiederverwendbarImSystem 20 20 60 = .offen ∧
    leerraumZulaessig 20300101 (some 20300101)
      { art := .wiederverwendbarImSystem, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 20, fuellmaterialVolumen := 60,
        art10Eingehalten := some true } = .ja ∧
    leerraumProzentMitFuellungOk 20300101 (some 20300101) .wiederverwendbarImSystem 20 20 60 (some true) = .ja ∧
    leerraumZulaessig 20300101 (some 20300101)
      { art := .verkaufsverpackungAlsEcommerce, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 20, fuellmaterialVolumen := 60,
        art10Eingehalten := some false } = .nein ∧
    -- Art. 10 Abs. 1 gilt erst ab 1. Januar 2030
    leerraumZulaessig 20291231 (some 20300101)
      { art := .wiederverwendbarImSystem, gesamtVolumen := 100,
        verkaufsverpackungsVolumen := 20, fuellmaterialVolumen := 60 } = .ja ∧
    leerraumProzentMitFuellungOk 20291231 (some 20300101) .wiederverwendbarImSystem 20 20 60 = .ja := by
  decide

theorem anhang5_schwellen_und_stichtage :
    -- Stichtagsnachbar vor 2030 (20291231) für alle sechs Anhang-V-Fälle ohne nationale Vorschrift → .ja
    formatZulaessig 20291231 false (.buendelungEinweg false) = .ja ∧
    formatZulaessig 20291231 false (.obstGemueseEinweg 1000 (some false)) = .ja ∧
    formatZulaessig 20291231 false (.gastgewerbeVorOrt false false) = .ja ∧
    formatZulaessig 20291231 false (.einzelportionGastgewerbe false false) = .ja ∧
    formatZulaessig 20291231 false .hotelEinzelbuchungKosmetik = .ja ∧
    formatZulaessig 20291231 false (.sehrLeichteTragetasche 14 false) = .ja ∧
    -- Art. 70 Abs. 4 vor 2030 bei beibehaltener nationaler Vorschrift: Nr. 2 (< 1500 g) und Nr. 3 → .offen,
    -- unabhängig von EU-Ausnahmen nach Art. 25 Abs. 4 / Anhang V Nr. 3; ab 1500 g greift Nr. 2 nicht
    formatZulaessig 20291231 true (.obstGemueseEinweg 1499 (some true)) = .offen ∧
    formatZulaessig 20291231 true (.obstGemueseEinweg 1500 (some false)) = .ja ∧
    formatZulaessig 20291231 true (.gastgewerbeVorOrt false false) = .offen ∧
    formatZulaessig 20291231 true (.gastgewerbeVorOrt true true) = .offen ∧
    -- Ab 1. Januar 2030: Nr. 1 bis 6 mit beidseitigen Schwellen
    formatZulaessig 20300101 false (.buendelungEinweg false) = .nein ∧
    formatZulaessig 20300101 false (.buendelungEinweg true) = .ja ∧
    formatZulaessig 20300101 false (.obstGemueseEinweg 1499 (some false)) = .nein ∧
    formatZulaessig 20300101 false (.obstGemueseEinweg 1499 none) = .offen ∧
    formatZulaessig 20300101 false (.obstGemueseEinweg 1499 (some true)) = .ja ∧
    formatZulaessig 20300101 false (.obstGemueseEinweg 1500 (some false)) = .ja ∧
    formatZulaessig 20300101 false (.gastgewerbeVorOrt false false) = .nein ∧
    formatZulaessig 20300101 false (.gastgewerbeVorOrt true false) = .ja ∧
    formatZulaessig 20300101 false (.gastgewerbeVorOrt false true) = .ja ∧
    formatZulaessig 20300101 false (.einzelportionGastgewerbe false false) = .nein ∧
    formatZulaessig 20300101 false (.einzelportionGastgewerbe true false) = .ja ∧
    formatZulaessig 20300101 false (.einzelportionGastgewerbe false true) = .ja ∧
    formatZulaessig 20300101 false .hotelEinzelbuchungKosmetik = .nein ∧
    -- Nr. 6 Wandstärkengrenze < 15 Mikron (Art. 3 Abs. 1 Nr. 57) beidseitig
    formatZulaessig 20300101 false (.sehrLeichteTragetasche 14 false) = .nein ∧
    formatZulaessig 20300101 false (.sehrLeichteTragetasche 14 true) = .ja ∧
    formatZulaessig 20300101 false (.sehrLeichteTragetasche 15 false) = .ja := by
  decide

end EuLawLean.PPWR
