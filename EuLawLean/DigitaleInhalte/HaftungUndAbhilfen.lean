import EuLawLean.DigitaleInhalte.GeltungUndBereitstellung

/-!
# Digitale-Inhalte-Richtlinie: Haftung, Beweislast und Abhilfen (Art. 11–14 RL (EU) 2019/770)

Fassung: Konsolidierte Fassung vom 22. 5. 2019 (`02019L0770-20190522`, einschließlich der
Berichtigung ABl. L 305 vom 26. 11. 2019, S. 62) der Richtlinie (EU) 2019/770; ergänzend
Erstfassung (`32019L0770`) für Erwägungsgründe (ErwG 59, 60, 67 — keiner dieser Erwägungsgründe
ist durch Berichtigung ABl. L 305/62 verfälscht; zu den berichtigten Erwägungsgründen s. Modulkopf
`GeltungUndBereitstellung`).

Modelliert:
* Art. 11: Haftung des Unternehmers für unterbliebene Bereitstellung (Abs. 1), Haftung bei
  einmaliger Bereitstellung oder einer Reihe einzelner Bereitstellungen mit nationaler
  Mindest-Haftungsdauer von 2 Jahren (`≥ 24` Monate, unbeschadet der Aktualisierungspflicht nach
  Art. 8 Abs. 2 Buchst. b) und Verjährungsfrist-Untergrenze (Abs. 2) sowie Haftung über den
  gesamten Bereitstellungszeitraum bei fortlaufender Bereitstellung (Abs. 3).
* Art. 12: Beweislast für Bereitstellung stets beim Unternehmer (Abs. 1), 1-Jahres-Beweislastumkehr
  (`≤ 12` Monate) für den Zustand bei Bereitstellung bei einmaliger Bereitstellung (Abs. 2)
  gegenüber Beweislastumkehr über den gesamten Bereitstellungszeitraum bei fortlaufender
  Bereitstellung (Abs. 3), Ausschluss der Beweislastumkehr (nur Abs. 2 und 3!) bei nachgewiesener
  Inkompatibilität der digitalen Umgebung des Verbrauchers samt vorvertraglicher
  Informationspflicht (Abs. 4) sowie Rückverlagerung der Beweislast bei verweigerter
  minimal-invasiver Mitwirkung des Verbrauchers samt vorvertraglicher Information (Abs. 5).
* Art. 13: Abhilfen bei unterbliebener Bereitstellung — gestufte Aufforderung und unverzügliche
  bzw. ausdrücklich vereinbarte Nachfrist (Abs. 1), sofortiges Beendigungsrecht ohne vorherige
  Aufforderung in allen Konstellationen des Abs. 2 Buchst. a (Verweigerungserklärung oder
  eindeutige Erkennbarkeit aus den Umständen) und Buchst. b (vereinbarter oder aus den
  begleitenden Umständen eindeutig erkennbarer wesentlicher Bereitstellungszeitpunkt), Verweis auf
  Art. 15–18 (Abs. 3) sowie Nichtanwendbarkeit auf reine körperliche Datenträger (Art. 3 Abs. 3).
* Art. 14: Zweistufiges Abhilfesystem bei Vertragswidrigkeit — vorrangiger Anspruch auf
  unentgeltliche Herstellung des vertragsgemäßen Zustands innerhalb angemessener Frist ohne
  erhebliche Unannehmlichkeiten unter dem Vorbehalt von Unmöglichkeit und unverhältnismäßigen
  Kosten (Abs. 1–3), Übergang zu Minderung oder Beendigung in den fünf Fällen des Abs. 4
  Buchst. a–e, anteilmäßige Preisminderung ausschließlich bei Bereitstellung gegen Zahlung eines
  Preises (Abs. 4–5 — strikter Ausschluss bei reiner Daten-Gegenleistung!), sowie Beendigung des
  Vertrags nach Abs. 6: Geringfügigkeitssperre mit Unternehmer-Beweislast bei Preiszahlung
  (einschließlich hybrider Preis-Daten-Verträge gemäß Art. 14 Abs. 6 Satz 1 i. V. m. ErwG 67
  Satz 4 „sofern alle anderen Bedingungen erfüllt sind“ — 0-vs.-1-Cent-Kante!), dagegen Beendigung
  auch bei geringfügiger Vertragswidrigkeit ohne Geringfügigkeitssperre bei reiner
  Daten-Gegenleistung!

Lesarten:
* `LesartUpdateBeweislast`: Spannung zwischen Art. 11 Abs. 2 („unbeschadet des Artikels 8 Absatz 2
  Buchstabe b“) und Art. 12 Abs. 2 (Beweislastumkehr nur für den Zustand *bei Bereitstellung*
  innerhalb von 12 Monaten, ohne Regelung für spätere Aktualisierungspflichtverletzungen):
  `wortlautAbBereitstellung` (`.offen` für spätere Updates wegen Tatbestandsgrenze des Art. 12
  Abs. 2), `teleologischFuerUpdatezeitraum` (Erstreckung des Art. 12 Abs. 2 unter den Ausnahmen der
  Abs. 4–5) vs. `unternehmerUpdatePflichtAnalogArt12Abs1` (Erfüllungsbeweislast des Unternehmers
  analog Art. 12 Abs. 1 / Beweisnähe nach ErwG 59 ohne Abs.-4/5-Ausschluss).
* `LesartMitwirkungInfo`: Abweichung zwischen Art. 12 Abs. 5 Wortlaut (vorvertragliche Information
  nur über „diese Pflicht“ zur Zusammenarbeit) und ErwG 60 (Unterrichtung auch „über diese Folge
  mangelnder Zusammenarbeit“, also die Rückverlagerung der Beweislast).

Nicht modelliert:
* Nationale Verjährungsfristen im Einzelnen (Art. 11 Abs. 2 UAbs. 3, Abs. 3 UAbs. 2 — geprüft wird
  nur die unionsrechtliche Vereinbarkeitsgrenze), Schadensersatzansprüche (Art. 3 Abs. 10) sowie
  die konkrete Bezifferung der Wertminderung im Einzelfall (modelliert wird die exakte
  Proportionalformel in ganzzahligen Cent-Beträgen als Untergrenze bzw. Verhältnis).
-/

namespace EuLawLean.DigitaleInhalte

open EuLawLean

/-! ## Wörtliche Zitate (`02019L0770-20190522` und `32019L0770`) -/

def art11_1 : Zitat := zitat "02019L0770-20190522" "Art. 11 Abs. 1"
  "Der Unternehmer haftet für jede nicht in Übereinstimmung mit Artikel 5 erfolgte Bereitstellung \
  der digitalen Inhalte oder Dienstleistungen."

def art11_2_uabs1_2 : Zitat := zitat "02019L0770-20190522" "Art. 11 Abs. 2 UAbs. 1–2"
  "Sieht ein Vertrag eine einmalige Bereitstellung oder eine Reihe einzelner Bereitstellungen vor, \
  so haftet der Unternehmer unbeschadet des Artikels 8 Absatz 2 Buchstabe b für jede \
  Vertragswidrigkeit im Sinne der Artikel 7, 8 und 9, die zum Zeitpunkt der Bereitstellung \
  besteht. Ist der Unternehmer gemäß dem nationalen Recht nur für Vertragswidrigkeiten haftbar, \
  die innerhalb eines bestimmten Zeitraums nach der Bereitstellung offenbar werden, so beträgt \
  dieser Zeitraum unbeschadet des Artikels 8 Absatz 2 Buchstabe b nicht weniger als zwei Jahre ab \
  dem Zeitpunkt der Bereitstellung."

def art11_2_uabs3 : Zitat := zitat "02019L0770-20190522" "Art. 11 Abs. 2 UAbs. 3"
  "Unterliegen die Ansprüche nach Artikel 14 gemäß dem nationalen Recht unter anderem oder \
  ausschließlich einer Verjährungsfrist, so stellen die Mitgliedstaaten sicher, dass es diese \
  Verjährungsfrist dem Verbraucher ermöglicht, die Abhilfen nach Artikel 14 bei einer \
  Vertragswidrigkeit, die zu dem in Unterabsatz 1 genannten Zeitpunkt besteht und innerhalb des in \
  Unterabsatz 2 genannten Zeitraums offenbar wird, in Anspruch zu nehmen."

def art11_3 : Zitat := zitat "02019L0770-20190522" "Art. 11 Abs. 3"
  "Sieht ein Vertrag eine fortlaufende Bereitstellung über einen Zeitraum vor, so haftet der \
  Unternehmer für eine Vertragswidrigkeit im Sinne der Artikel 7, 8 und 9, die während des \
  Zeitraums, in dem die digitalen Inhalte oder Dienstleistungen aufgrund des Vertrags bereitzustellen \
  sind, eintritt oder offenbar wird."

def art12_1 : Zitat := zitat "02019L0770-20190522" "Art. 12 Abs. 1"
  "Die Beweislast dafür, dass die digitalen Inhalte oder digitalen Dienstleistungen im Einklang mit \
  Artikel 5 bereitgestellt wurden, trägt der Unternehmer."

def art12_2 : Zitat := zitat "02019L0770-20190522" "Art. 12 Abs. 2"
  "In den Fällen nach Artikel 11 Absatz 2 trägt der Unternehmer bei einer Vertragswidrigkeit, die \
  innerhalb eines Jahres nach Bereitstellung der digitalen Inhalte oder digitalen Dienstleistungen \
  offenbar wird, die Beweislast dafür, dass die digitalen Inhalte oder digitalen Dienstleistungen \
  zu dem Zeitpunkt der Bereitstellung in vertragsgemäßem Zustand waren."

def art12_3 : Zitat := zitat "02019L0770-20190522" "Art. 12 Abs. 3"
  "In den Fällen nach Artikel 11 Absatz 3 trägt der Unternehmer für eine Vertragswidrigkeit, die \
  während des Zeitraums, in dem die digitalen Inhalte oder digitalen Dienstleistungen im Rahmen des \
  Vertrags bereitzustellen sind, offenbar wird, die Beweislast dafür, dass die digitalen Inhalte \
  oder digitalen Dienstleistungen während dieses Zeitraums in vertragsgemäßem Zustand waren."

def art12_4 : Zitat := zitat "02019L0770-20190522" "Art. 12 Abs. 4"
  "Die Absätze 2 und 3 finden keine Anwendung, wenn der Unternehmer nachweist, dass die digitale \
  Umgebung des Verbrauchers in Bezug auf die technischen Anforderungen der digitalen Inhalte oder \
  digitalen Dienstleistungen nicht kompatibel ist, und wenn er den Verbraucher vor Vertragsschluss \
  in klarer und verständlicher Weise von diesen Anforderungen in Kenntnis gesetzt hat."

def art12_5 : Zitat := zitat "02019L0770-20190522" "Art. 12 Abs. 5"
  "Der Verbraucher arbeitet mit dem Unternehmer zusammen, soweit dies vernünftigerweise notwendig \
  und möglich ist, um festzustellen, ob die Ursache für die Vertragswidrigkeit der digitalen Inhalte \
  oder Dienstleistungen zu dem in Artikel 11 Absatz 2 oder Absatz 3 genannten Zeitpunkt in der \
  digitalen Umgebung des Verbrauchers lag. Die Pflicht zur Zusammenarbeit ist auf die technisch \
  verfügbaren Mittel beschränkt, die für den Verbraucher den geringsten Eingriff darstellen. Kommt \
  der Verbraucher seiner Pflicht zur Zusammenarbeit nicht nach und hat der Unternehmer den \
  Verbraucher vor Vertragsschluss in klarer und verständlicher Weise von dieser Pflicht in Kenntnis \
  gesetzt, trägt der Verbraucher die Beweislast dafür, dass die Vertragswidrigkeit zu dem in \
  Artikel 11 Absatz 2 bzw. 3 genannten Zeitpunkt vorlag."

def art13_1 : Zitat := zitat "02019L0770-20190522" "Art. 13 Abs. 1"
  "Hat der Unternehmer die digitalen Inhalte oder digitalen Dienstleistungen nicht gemäß Artikel 5 \
  bereitgestellt, so fordert der Verbraucher den Unternehmer auf, die digitalen Inhalte oder \
  Dienstleistungen bereitzustellen. Versäumt es der Unternehmer daraufhin, die digitalen Inhalte \
  oder Dienstleistungen unverzüglich oder innerhalb einer ausdrücklich zwischen den \
  Vertragsparteien vereinbarten zusätzlichen Frist bereitzustellen, so ist der Verbraucher zur \
  Beendigung des Vertrags berechtigt."

def art13_2 : Zitat := zitat "02019L0770-20190522" "Art. 13 Abs. 2"
  "Absatz 1 findet keine Anwendung und der Verbraucher ist zur sofortigen Beendigung des Vertrags \
  berechtigt, wenn a) der Unternehmer erklärt hat oder aus den Umständen eindeutig zu erkennen ist, \
  dass er die digitalen Inhalte oder Dienstleistungen nicht bereitstellen wird; b) der Verbraucher \
  und der Unternehmer vereinbart haben oder aus den den Vertragsschluss begleitenden Umständen \
  eindeutig zu erkennen ist, dass für den Verbraucher ein bestimmter Zeitpunkt für die \
  Bereitstellung von wesentlicher Bedeutung ist, und der Unternehmer es versäumt, die digitalen \
  Inhalte oder Dienstleistungen bis zu oder zu diesem Zeitpunkt bereitzustellen."

def art13_3 : Zitat := zitat "02019L0770-20190522" "Art. 13 Abs. 3"
  "Beendet der Verbraucher den Vertrag gemäß Absatz 1 oder Absatz 2 des vorliegenden Artikels, so \
  finden die Artikel 15 bis 18 entsprechend Anwendung."

def art14_1 : Zitat := zitat "02019L0770-20190522" "Art. 14 Abs. 1"
  "Bei Vertragswidrigkeit hat der Verbraucher unter den in diesem Artikel genannten Bedingungen \
  Anspruch auf Herstellung des vertragsgemäßen Zustands der digitalen Inhalte oder digitalen \
  Dienstleistungen, auf eine anteilmäßige Preisminderung oder auf Beendigung des Vertrags."

def art14_2 : Zitat := zitat "02019L0770-20190522" "Art. 14 Abs. 2"
  "Der Verbraucher hat Anspruch auf Herstellung des vertragsgemäßen Zustands der digitalen Inhalte \
  oder digitalen Dienstleistungen, es sei denn, dies wäre unmöglich oder würde dem Unternehmer \
  Kosten verursachen, die unter Berücksichtigung aller Umstände des Einzelfalls unverhältnismäßig \
  wären; zu diesen Umständen zählt Folgendes: a) der Wert, den die digitalen Inhalte oder digitalen \
  Dienstleistungen hätten, wenn keine Vertragswidrigkeit vorläge, und b) die Bedeutung der \
  Vertragswidrigkeit."

def art14_3 : Zitat := zitat "02019L0770-20190522" "Art. 14 Abs. 3"
  "Der Unternehmer hat den vertragsgemäßen Zustand der digitalen Inhalte oder digitalen \
  Dienstleistungen gemäß Absatz 2 innerhalb einer angemessenen Frist, nachdem er vom Verbraucher von \
  der Vertragswidrigkeit in Kenntnis gesetzt wurde, unentgeltlich und ohne erhebliche \
  Unannehmlichkeiten für den Verbraucher herzustellen, wobei die Art der digitalen Inhalte oder \
  digitalen Dienstleistungen und der Zweck, für den der Verbraucher die digitalen Inhalte oder \
  digitalen Dienstleistungen benötigt, zu berücksichtigen sind."

def art14_4 : Zitat := zitat "02019L0770-20190522" "Art. 14 Abs. 4"
  "Der Verbraucher hat Anspruch entweder auf eine anteilmäßige Minderung des Preises gemäß Absatz 5, \
  wenn die digitalen Inhalte oder digitalen Dienstleistungen gegen Zahlung eines Preises \
  bereitgestellt werden, oder auf Beendigung des Vertrags gemäß Absatz 6, wenn einer der folgenden \
  Fälle vorliegt: a) Die Herstellung des vertragsgemäßen Zustands der digitalen Inhalte oder \
  digitalen Dienstleistungen ist gemäß Absatz 2 unmöglich oder unverhältnismäßig; b) der \
  Unternehmer hat den vertragsgemäßen Zustand der digitalen Inhalte oder digitalen Dienstleistungen \
  nicht gemäß Absatz 3 hergestellt; c) eine Vertragswidrigkeit tritt trotz des Versuchs des \
  Unternehmers ein, den vertragsgemäßen Zustand der digitalen Inhalte oder digitalen \
  Dienstleistungen herzustellen; d) die Vertragswidrigkeit ist derart schwerwiegend, dass eine \
  sofortige Preisminderung oder Beendigung des Vertrags gerechtfertigt ist; oder e) der Unternehmer \
  hat erklärt oder es ist klar aus den Umständen zu erkennen, dass er den vertragsgemäßen Zustand \
  der digitalen Inhalte oder digitalen Dienstleistungen nicht innerhalb einer angemessenen Frist \
  bzw. nicht ohne erhebliche Unannehmlichkeiten für den Verbraucher herstellen wird."

def art14_5 : Zitat := zitat "02019L0770-20190522" "Art. 14 Abs. 5"
  "Die Preisminderung bemisst sich nach dem Verhältnis, in dem der verminderte Wert der dem \
  Verbraucher bereitgestellten digitalen Inhalte oder digitalen Dienstleistungen zu dem Wert steht, \
  den die digitalen Inhalte oder digitalen Dienstleistungen gehabt hätten, wenn sie vertragsgemäß \
  gewesen wären. Ist in dem Vertrag festgelegt, dass die digitalen Inhalte oder digitalen \
  Dienstleistungen über einen Zeitraum gegen Zahlung eines Preises bereitgestellt werden, so gilt \
  die Preisminderung für den Zeitraum, in dem die digitalen Inhalte oder digitalen Dienstleistungen \
  nicht in vertragsgemäßem Zustand waren."

def art14_6 : Zitat := zitat "02019L0770-20190522" "Art. 14 Abs. 6"
  "Wurden die digitalen Inhalte oder digitalen Dienstleistungen gegen Zahlung eines Preises \
  bereitgestellt, so ist der Verbraucher nur dann berechtigt, den Vertrag zu beenden, wenn die \
  Vertragswidrigkeit nicht geringfügig ist. Der Unternehmer trägt die Beweislast dafür, dass die \
  Vertragswidrigkeit geringfügig ist."

def erwg59_beweisnaehe : Zitat := zitat "32019L0770" "ErwG 59"
  "Aufgrund des besonderen und äußerst komplexen Charakters digitaler Inhalte und digitaler \
  Dienstleistungen und des Umstands, dass der Unternehmer über bessere Fachkenntnisse verfügt und \
  Zugang zu Know-how, technischen Informationen und Unterstützung durch Hochtechnologie hat, kann \
  der Unternehmer wahrscheinlich besser als der Verbraucher beurteilen, warum digitale Inhalte oder \
  digitale Dienstleistungen nicht bereitgestellt werden oder vertragswidrig sind."

def erwg60_mitwirkung_folgen : Zitat := zitat "32019L0770" "ErwG 60"
  "Arbeitet der Verbraucher jedoch nicht mit dem Unternehmer zusammen und wurde er über diese Folge \
  mangelnder Zusammenarbeit unterrichtet, sollte nicht nur die Beweislast für die \
  Vertragswidrigkeit digitaler Inhalte oder digitaler Dienstleistungen beim Verbraucher liegen"

def erwg67_daten_geringfuegig : Zitat := zitat "32019L0770" "ErwG 67"
  "Wenn die digitalen Inhalte oder digitalen Dienstleistungen zwar nicht gegen Zahlung eines Preises \
  bereitgestellt werden, der Verbraucher jedoch personenbezogene Daten bereitstellt, so sollte der \
  Verbraucher das Recht haben, den Vertrag auch in Fällen einer geringfügigen Vertragswidrigkeit zu \
  beenden, da ihm Abhilfe in Form einer Preisminderung nicht zur Verfügung steht."

def erwg67_hybrid : Zitat := zitat "32019L0770" "ErwG 67"
  "In Fällen, in denen der Verbraucher sowohl einen Preis zahlt als auch personenbezogene Daten \
  bereitstellt, sollte der Verbraucher im Fall einer Vertragswidrigkeit Anspruch auf alle zur \
  Verfügung stehenden Abhilfen haben. Insbesondere sollte der Verbraucher, sofern alle anderen \
  Bedingungen erfüllt sind, Anspruch auf Herstellung des vertragsgemäßen Zustands der digitalen \
  Inhalte oder digitalen Dienstleistungen, eine Minderung des für die digitalen Inhalte oder \
  digitalen Dienstleistungen gezahlten Preises oder die Beendigung des Vertrags haben."

/-! ## 1. Haftung des Unternehmers (Art. 11) -/

/-- Unionsrechtliche Mindest-Haftungsdauer bei einmaliger Bereitstellung oder einer Reihe einzelner
    Bereitstellungen nach Art. 11 Abs. 2 UAbs. 2: nicht weniger als zwei Jahre (`24` Monate). -/
def mindestHaftungsdauerMonate : Nat := 24

/-- Prüft, ob eine nationale gesetzliche Haftungsfrist für einmalige Bereitstellungen mit
    Art. 11 Abs. 2 UAbs. 2 vereinbar ist (`≥ 24` Monate; `none` = keine zeitliche Begrenzung im
    nationalen Recht → ebenfalls unionsrechtskonform). -/
def nationaleHaftungsfristZulaessigArt11Abs2 (nationaleFristMonate : Option Nat) : Bool :=
  match nationaleFristMonate with
  | none => true
  | some m => m ≥ mindestHaftungsdauerMonate

/-- Nationale Haftungsfrist-Konfiguration für einmalige Bereitstellungen (Art. 11 Abs. 2 UAbs. 2). -/
inductive NationaleHaftungsfrist where
  /-- Nationales Recht begrenzt die Haftungsdauer nicht über Art. 11 Abs. 2 UAbs. 1 hinaus. -/
  | unbegrenzt
  /-- Nationales Recht begrenzt die Haftung auf `monate` (unionsrechtlich mindestens `24` Monate!). -/
  | begrenzt (monate : Nat)
  /-- Nationale Umsetzung nicht spezifiziert. -/
  | unbekannt
deriving DecidableEq, Repr

/-- Sachverhalt für die zeitliche Haftungsprüfung nach Art. 11 Abs. 2 und Abs. 3. -/
structure HaftungsPruefungArt11 where
  bereitstellungsart : Bereitstellungsart
  /-- Maßgeblicher Monat nach Bereitstellung: Bei einmaliger Bereitstellung (Art. 11 Abs. 2) der
      Monat des Offenbarwerdens; bei fortlaufender Bereitstellung (Art. 11 Abs. 3: „eintritt oder
      offenbar wird“) bildet der einzelne Monatsparameter das Minimum beider Zeitpunkte
      (`min(Monat des Eintritts, Monat des Offenbarwerdens)`) ab. -/
  monatDesOffenbarwerdens : Nat
  /-- Nur relevant bei einmaliger Bereitstellung: Bestand die Vertragswidrigkeit (oder ihre Anlage)
      zum Zeitpunkt der Bereitstellung (`some true`/`some false`/`none`)? -/
  bestandBeiBereitstellung : Option Bool
  /-- Handelt es sich um eine Verletzung der Aktualisierungspflicht nach Art. 8 Abs. 2 Buchst. b
      innerhalb des vom Verbraucher vernünftigerweise erwartbaren Aktualisierungszeitraums?
      (Art. 11 Abs. 2 UAbs. 1 und 2 gelten ausdrücklich „unbeschadet des Artikels 8 Absatz 2
      Buchstabe b“!) -/
  istUpdatePflichtVerletzungImErwartungszeitraum : Bool
  /-- Nationale Haftungsfrist-Regelung (nur relevant für Art. 11 Abs. 2). -/
  nationaleFrist : NationaleHaftungsfrist
deriving DecidableEq, Repr

/-- Art. 11 Abs. 2 und Abs. 3: Haftet der Unternehmer zeitlich für die Vertragswidrigkeit?
    * Bei fortlaufender Bereitstellung (Art. 11 Abs. 3, „eintritt oder offenbar wird“): Haftung
      während des gesamten Vertragszeitraums (`none` = unbefristet → stets `.ja`; `some dauer` →
      `.ja` genau dann, wenn `monatDesOffenbarwerdens ≤ dauer`, wobei `monatDesOffenbarwerdens` das
      Minimum aus Eintritts- und Offenbarwerdensmonat abbildet). Keine 2-Jahres-Begrenzung!
    * Bei einmaliger Bereitstellung oder Reihe einzelner Bereitstellungen (Art. 11 Abs. 2):
      - Bei Verletzung der Aktualisierungspflicht im vernünftigerweise erwartbaren Zeitraum
        (Art. 8 Abs. 2 Buchst. b) greift der Vorbehalt „unbeschadet des Artikels 8 Absatz 2
        Buchstabe b“ → `.ja` auch über 24 Monate hinaus!
      - Sonst muss die Vertragswidrigkeit zum Bereitstellungszeitpunkt bestanden haben; bei
        Offenbarwerden `≤ 24` Monate ist sie unionsrechtlich zwingend abgedeckt (`.ja`, selbst
        gegenüber einer unionsrechtswidrig kürzeren nationalen Frist); oberhalb von 24 Monaten hängt
        die Haftung von der nationalen Frist ab (`unbegrenzt` oder `≤ m` → `.ja`, `> m` → `.nein`,
        `unbekannt` → `.offen`). -/
def unternehmerHaftetArt11 (h : HaftungsPruefungArt11) : Ergebnis :=
  match h.bereitstellungsart with
  | .fortlaufend none => .ja
  | .fortlaufend (some dauerMonate) =>
    if h.monatDesOffenbarwerdens ≤ dauerMonate then .ja else .nein
  | .einmalig | .reiheEinzelner =>
    if h.istUpdatePflichtVerletzungImErwartungszeitraum then
      .ja
    else
      match h.bestandBeiBereitstellung with
      | some false => .nein
      | none => .offen
      | some true =>
        if h.monatDesOffenbarwerdens ≤ mindestHaftungsdauerMonate then
          .ja
        else
          match h.nationaleFrist with
          | .unbegrenzt => .ja
          | .begrenzt m =>
            if h.monatDesOffenbarwerdens ≤ Nat.max m mindestHaftungsdauerMonate then .ja else .nein
          | .unbekannt => .offen

/-- Art. 11 Abs. 1: Haftung für nicht in Übereinstimmung mit Art. 5 erfolgte Bereitstellung. -/
def haftungFuerNichtbereitstellungArt11Abs1 (p : BereitstellungsPruefung) : Ergebnis :=
  match bereitstellungErfuelltArt5 p with
  | .nein => .ja
  | .ja => .nein
  | .offen => .offen

/-! ## 2. Beweislast und Beweislastumkehr (Art. 12) -/

/-- Unionsrechtliche Frist der Beweislastumkehr bei einmaliger Bereitstellung nach Art. 12 Abs. 2:
    ein Jahr (`12` Monate) ab Bereitstellung. -/
def beweislastUmkehrMonateEinmalig : Nat := 12

/-- Partei, die die Beweislast für das Vorliegen bzw. Nichtvorliegen der Vertragsmäßigkeit trägt. -/
inductive BeweislastTraeger where
  | unternehmer
  | verbraucher
  | offen
deriving DecidableEq, Repr

/-- Beweisgegenstand im Rahmen des Art. 12:
    * `bereitstellungNachArt5`: Frage, ob die digitalen Inhalte oder Dienstleistungen überhaupt im
      Einklang mit Art. 5 bereitgestellt wurden (Art. 12 Abs. 1 — Ausnahmen der Abs. 4–5 gelten
      hier ausdrücklich NICHT!).
    * `vertragsmaessigkeitNachArt6Bis9`: Frage, ob die bereitgestellten digitalen Inhalte oder
      Dienstleistungen vertragsgemäß waren (Art. 12 Abs. 2–5). -/
inductive BeweisgegenstandArt12 where
  | bereitstellungNachArt5
  | vertragsmaessigkeitNachArt6Bis9
deriving DecidableEq, Repr

/-- Lesarten zur Beweislast bei Verletzung der Aktualisierungspflicht nach Art. 8 Abs. 2 Buchst. b
    (einmalige Bereitstellung oder Reihe einzelner Bereitstellungen):
    **Wesentliche Tatbestandstrennung:** Art. 12 Abs. 2 betrifft nach seinem Wortlaut ausschließlich
    die Beweislast dafür, dass die digitalen Inhalte oder Dienstleistungen *zum Zeitpunkt der
    Bereitstellung* vertragsgemäß waren (innerhalb eines Jahres ab Bereitstellung). Für spätere
    Aktualisierungspflichtverletzungen nach Art. 8 Abs. 2 Buchst. b enthält Art. 12 Abs. 2 keine
    ausdrückliche Regelung. Daraus ergeben sich drei Lesarten:
    * `wortlautAbBereitstellung`: Strikte Trennung nach dem Wortlaut des Art. 12 Abs. 2 — da
      Abs. 2 nur den Zustand *bei Bereitstellung* regelt, bleibt die Beweislast für spätere
      Update-Pflichtverletzungen unionsrechtlich `.offen`.
    * `teleologischFuerUpdatezeitraum`: Erstreckt die Beweislastumkehr des Art. 12 Abs. 2
      entsprechend dem Vorbehalt in Art. 11 Abs. 2 („unbeschadet des Artikels 8 Absatz 2
      Buchstabe b“) auf den gesamten erwartbaren Aktualisierungszeitraum → Unternehmer trägt die
      Beweislast, allerdings vorbehaltlich der für Abs. 2 geltenden Ausnahmen in Art. 12 Abs. 4–5.
    * `unternehmerUpdatePflichtAnalogArt12Abs1`: Unternehmer trägt die Beweislast für die Erfüllung
      der Aktualisierungspflicht (Bereitstellung und Information über erforderliche Updates) analog
      Art. 12 Abs. 1 und nach dem Beweisnähe-Gedanken des ErwG 59 → `.unternehmer` unabhängig von
      der 1-Jahres-Frist des Art. 12 Abs. 2 und ohne die ausdrücklich auf „Absätze 2 und 3“
      beschränkten Ausnahmen der Art. 12 Abs. 4–5. -/
inductive LesartUpdateBeweislast where
  | wortlautAbBereitstellung
  | teleologischFuerUpdatezeitraum
  | unternehmerUpdatePflichtAnalogArt12Abs1
deriving DecidableEq, Repr

/-- Lesarten zur vorvertraglichen Informationspflicht bei Art. 12 Abs. 5 (Mitwirkungspflicht des
    Verbrauchers):
    * `wortlautArt12Abs5Pflicht`: Nach dem Wortlaut des Art. 12 Abs. 5 Satz 3 genügt die klare und
      verständliche vorvertragliche Information „von dieser Pflicht“.
    * `erwg60Folgenhinweis`: Nach ErwG 60 Satz 4 muss der Verbraucher zusätzlich über die *Folge*
      mangelnder Zusammenarbeit (Rückverlagerung der Beweislast) unterrichtet worden sein. -/
inductive LesartMitwirkungInfo where
  | wortlautArt12Abs5Pflicht
  | erwg60Folgenhinweis
deriving DecidableEq, Repr

/-- Sachverhalt zur Bestimmung der Beweislast nach Art. 12 Abs. 1–5. -/
structure BeweislastPruefungArt12 where
  bereitstellungsart : Bereitstellungsart
  /-- Maßgeblicher Monat nach Bereitstellung: Bei einmaliger Bereitstellung (Art. 12 Abs. 2) der
      Monat des Offenbarwerdens; bei fortlaufender Bereitstellung (Art. 12 Abs. 3) bildet der
      einzelne Monatsparameter das Minimum aus Eintritt und Offenbarwerden ab (wobei der Wortlaut
      des Art. 12 Abs. 3 enger als Art. 11 Abs. 3 „eintritt oder offenbar wird“ auf das
      „Offenbarwerden“ während des Bereitstellungszeitraums abstellt). -/
  monatDesOffenbarwerdens : Nat
  /-- Betrifft die gerügte Vertragswidrigkeit eine Verletzung der Aktualisierungspflicht nach
      Art. 8 Abs. 2 Buchst. b innerhalb des erwartbaren Update-Zeitraums (d. h. keine Frage des
      Zustands *bei Bereitstellung* nach Art. 12 Abs. 2, sondern der späteren Update-Erfüllung)? -/
  istUpdateMangelArt8Abs2b : Bool
  /-- Art. 12 Abs. 4: Hat der Unternehmer nachgewiesen, dass die digitale Umgebung des Verbrauchers
      mit den technischen Anforderungen nicht kompatibel ist? -/
  umgebungInkompatibelNachgewiesen : Bool
  /-- Art. 12 Abs. 4: Wurde der Verbraucher vor Vertragsschluss klar und verständlich über diese
      technischen Anforderungen informiert? -/
  vorvertraglichUeberTechnikInformiert : Bool
  /-- Art. 12 Abs. 5: Ist der Verbraucher seiner zumutbaren Mitwirkungspflicht nicht nachgekommen? -/
  verbraucherVerweigertMitwirkung : Bool
  /-- Art. 12 Abs. 5 Satz 2: War die verlangte Mitwirkung auf die technisch verfügbaren Mittel mit
      dem geringsten Eingriff beschränkt (`none` bei ungeklärter Verhältnismäßigkeit)? -/
  mitwirkungGeringsterEingriff : Option Bool
  /-- Art. 12 Abs. 5 Satz 3: Vorvertragliche klare und verständliche Information über die
      Mitwirkungspflicht. -/
  vorvertraglichUeberMitwirkungspflichtInformiert : Bool
  /-- ErwG 60: Vorvertragliche Information auch über die *Beweislastfolge* mangelnder
      Zusammenarbeit. -/
  vorvertraglichUeberBeweislastfolgeInformiert : Bool
deriving DecidableEq, Repr

/-- Prüft die Ausnahmen des Art. 12 Abs. 4 (Inkompatibilität) und Abs. 5 (verweigerte Mitwirkung)
    auf eine grundsätzlich greifende Beweislastumkehr nach Art. 12 Abs. 2 oder Abs. 3. -/
def beweislastUnterAusnahmenArt12Abs4Und5 (lm : LesartMitwirkungInfo)
    (p : BeweislastPruefungArt12) : BeweislastTraeger :=
  if p.umgebungInkompatibelNachgewiesen && p.vorvertraglichUeberTechnikInformiert then
    -- Art. 12 Abs. 4: Abs. 2 und 3 finden keine Anwendung
    .verbraucher
  else if p.verbraucherVerweigertMitwirkung then
    let infoAusreichend :=
      match lm with
      | .wortlautArt12Abs5Pflicht => p.vorvertraglichUeberMitwirkungspflichtInformiert
      | .erwg60Folgenhinweis =>
        p.vorvertraglichUeberMitwirkungspflichtInformiert &&
          p.vorvertraglichUeberBeweislastfolgeInformiert
    if !infoAusreichend then
      .unternehmer
    else
      match p.mitwirkungGeringsterEingriff with
      | some true => .verbraucher
      | some false => .unternehmer
      | none => .offen
  else
    .unternehmer

/-- Art. 12 Abs. 2–5: Wer trägt die Beweislast für die Vertragsmäßigkeit bzw. Vertragswidrigkeit?
    * Fortlaufende Bereitstellung (Art. 12 Abs. 3): Beweislastumkehr während des gesamten
      Vertragszeitraums (vorbehaltlich Abs. 4 und 5).
    * Einmalige Bereitstellung / Reihe einzelner Bereitstellungen:
      - Normaler Bereitstellungsmangel (`istUpdateMangelArt8Abs2b = false`): Art. 12 Abs. 2 gilt
        für den Zustand *bei Bereitstellung* innerhalb von 12 Monaten (`≤ 12` → Unternehmer
        vorbehaltlich Abs. 4–5; `> 12` → Verbraucher).
      - Spätere Aktualisierungspflichtverletzung nach Art. 8 Abs. 2 Buchst. b
        (`istUpdateMangelArt8Abs2b = true`): Art. 12 Abs. 2 betrifft nur den Zustand bei
        Bereitstellung und lässt spätere Updates offen → Dreiteilung über `LesartUpdateBeweislast`! -/
def beweislastVertragsmaessigkeitArt12 (lu : LesartUpdateBeweislast) (lm : LesartMitwirkungInfo)
    (p : BeweislastPruefungArt12) : BeweislastTraeger :=
  match p.bereitstellungsart with
  | .fortlaufend none =>
    beweislastUnterAusnahmenArt12Abs4Und5 lm p
  | .fortlaufend (some dauerMonate) =>
    if p.monatDesOffenbarwerdens ≤ dauerMonate then
      beweislastUnterAusnahmenArt12Abs4Und5 lm p
    else
      .verbraucher
  | .einmalig | .reiheEinzelner =>
    if p.istUpdateMangelArt8Abs2b then
      -- Art. 12 Abs. 2 betrifft nur den Zustand *bei Bereitstellung*, nicht spätere Updates!
      match lu with
      | .wortlautAbBereitstellung => .offen
      | .teleologischFuerUpdatezeitraum => beweislastUnterAusnahmenArt12Abs4Und5 lm p
      | .unternehmerUpdatePflichtAnalogArt12Abs1 => .unternehmer
    else if p.monatDesOffenbarwerdens ≤ beweislastUmkehrMonateEinmalig then
      beweislastUnterAusnahmenArt12Abs4Und5 lm p
    else
      .verbraucher

/-- Einheitlicher Art.-12-Entscheider (Abs. 1–5): Trennt ausdrücklich zwischen dem
    Bereitstellungsbeweis nach Art. 12 Abs. 1 (stets Unternehmer — Ausnahmen der Abs. 4 und 5
    gelten ausdrücklich nur für Abs. 2 und 3!) und dem Vertragsmäßigkeitsbeweis nach Art. 12
    Abs. 2–5. -/
def beweislastArt12 (gegenstand : BeweisgegenstandArt12) (lu : LesartUpdateBeweislast)
    (lm : LesartMitwirkungInfo) (p : BeweislastPruefungArt12) : BeweislastTraeger :=
  match gegenstand with
  | .bereitstellungNachArt5 => .unternehmer
  | .vertragsmaessigkeitNachArt6Bis9 => beweislastVertragsmaessigkeitArt12 lu lm p

/-! ## 3. Abhilfen bei nicht erfolgter Bereitstellung (Art. 13) -/

/-- Sachverhalt einer nicht erfolgten Bereitstellung nach Art. 13 Abs. 1 und Abs. 2.
    Hinweis zum Normtext: Art. 13 Abs. 2 gliedert sich in zwei Buchstaben (`a` und `b`), die
    zusammen alle vier Konstellationen sofortiger Beendigung erfassen (Verweigerungserklärung,
    eindeutige Erkennbarkeit der Nichtbereitstellung aus den Umständen, vereinbarter wesentlicher
    Termin sowie aus den Begleitumständen eindeutig erkennbarer wesentlicher Termin). -/
structure NichtbereitstellungsFallArt13 where
  modus : GeltungsModus
  /-- Liegt überhaupt eine nicht gemäß Art. 5 erfolgte Bereitstellung vor? -/
  nichtBereitgestellt : Bool
  /-- Art. 13 Abs. 2 Buchst. a Alt. 1: Unternehmer hat erklärt, nicht bereitzustellen. -/
  unternehmerErklaertNichtbereitstellung : Bool
  /-- Art. 13 Abs. 2 Buchst. a Alt. 2: Aus den Umständen eindeutig erkennbar, dass der Unternehmer
      nicht bereitstellen wird. -/
  nichtbereitstellungAusUmstaendenEindeutig : Option Bool
  /-- Art. 13 Abs. 2 Buchst. b Alt. 1: Bestimmter wesentlicher Zeitpunkt zwischen den Parteien
      vereinbart und versäumt. -/
  wesentlicherZeitpunktVereinbartUndVersaeumt : Bool
  /-- Art. 13 Abs. 2 Buchst. b Alt. 2: Wesentlichkeit des Zeitpunkts aus den den Vertragsschluss
      begleitenden Umständen eindeutig erkennbar und Zeitpunkt versäumt. -/
  wesentlicherZeitpunktAusUmstaendenEindeutigVersaeumt : Option Bool
  /-- Art. 13 Abs. 1 Satz 1: Verbraucher hat den Unternehmer zur Bereitstellung aufgefordert. -/
  verbraucherHatAufgefordert : Bool
  /-- Art. 13 Abs. 1 Satz 2: Unternehmer versäumt nach Aufforderung unverzügliche Bereitstellung
      bzw. ausdrücklich vereinbarte zusätzliche Frist. -/
  nachfristOderUnverzueglichVersaeumt : Option Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 1 und Abs. 2 i. V. m. Art. 3 Abs. 3: Ist der Verbraucher zur Beendigung des
    Vertrags wegen unterbliebener Bereitstellung berechtigt? -/
def beendigungsrechtNichtbereitstellungArt13 (f : NichtbereitstellungsFallArt13) : Ergebnis :=
  if !art5Und13Anwendbar f.modus then
    .offen
  else if !f.nichtBereitgestellt then
    .nein
  else if f.unternehmerErklaertNichtbereitstellung ||
      f.nichtbereitstellungAusUmstaendenEindeutig == some true ||
      f.wesentlicherZeitpunktVereinbartUndVersaeumt ||
      f.wesentlicherZeitpunktAusUmstaendenEindeutigVersaeumt == some true then
    -- Sofortiges Beendigungsrecht nach Art. 13 Abs. 2 Buchst. a oder b
    .ja
  else if f.verbraucherHatAufgefordert then
    match f.nachfristOderUnverzueglichVersaeumt with
    | some true => .ja
    | some false => .nein
    | none => .offen
  else
    -- Keine Aufforderung: bleibt nur offen, wenn ein Umstands-Tatbestand des Abs. 2 ungeklärt ist
    match f.nichtbereitstellungAusUmstaendenEindeutig,
        f.wesentlicherZeitpunktAusUmstaendenEindeutigVersaeumt with
    | none, _ | _, none => .offen
    | some false, some false => .nein
    | _, _ => .ja

/-! ## 4. Abhilfen bei Vertragswidrigkeit (Art. 14) -/

/-- Prüfung der Voraussetzungen für die Herstellung des vertragsgemäßen Zustands (Stufe 1) sowie
    der fünf Übergangsgründe zu Preisminderung oder Beendigung (Stufe 2) nach Art. 14 Abs. 2–4. -/
structure AbhilfeFallArt14 where
  gegenleistung : Gegenleistung
  /-- Art. 14 Abs. 2: Ist die Herstellung des vertragsgemäßen Zustands unmöglich? -/
  herstellungUnmoeglich : Bool
  /-- Art. 14 Abs. 2 Buchst. a–b: Würde die Herstellung unverhältnismäßige Kosten verursachen? -/
  herstellungUnverhaeltnismaessig : Option Bool
  /-- Art. 14 Abs. 4 Buchst. b i. V. m. Abs. 3: Hat der Unternehmer den vertragsgemäßen Zustand
      nicht innerhalb angemessener Frist, unentgeltlich und ohne erhebliche Unannehmlichkeiten
      hergestellt? -/
  nichtGemaessAbs3Hergestellt : Option Bool
  /-- Art. 14 Abs. 4 Buchst. c: Tritt eine Vertragswidrigkeit trotz Herstellungsversuchs erneut
      bzw. weiterhin ein? -/
  mangelTrotzVersuch : Bool
  /-- Art. 14 Abs. 4 Buchst. d: Ist die Vertragswidrigkeit derart schwerwiegend, dass sofortige
      Minderung oder Beendigung gerechtfertigt ist? -/
  mangelSchwerwiegendSofortigeAbhilfe : Option Bool
  /-- Art. 14 Abs. 4 Buchst. e: Hat der Unternehmer erklärt oder ist aus den Umständen klar
      erkennbar, dass er nicht gemäß Abs. 3 herstellen wird? -/
  verweigerungOderKlarErkennbarKeineHerstellung : Option Bool
  /-- Art. 14 Abs. 6: Hat der Unternehmer nachgewiesen, dass die Vertragswidrigkeit geringfügig
      ist? (`some true` = nachweislich geringfügig, `some false` = nicht geringfügig, `none` =
      nicht bewiesen → geht gemäß Art. 14 Abs. 6 Satz 2 zu Lasten des Unternehmers!). -/
  mangelGeringfuegigVomUnternehmerBewiesen : Option Bool
deriving DecidableEq, Repr

/-- Art. 14 Abs. 2: Besteht ein durchsetzbarer Anspruch auf Herstellung des vertragsgemäßen
    Zustands (Stufe 1)? -/
def anspruchHerstellungArt14Abs2 (f : AbhilfeFallArt14) : Ergebnis :=
  if f.herstellungUnmoeglich then
    .nein
  else
    match f.herstellungUnverhaeltnismaessig with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Prüft die fünf Übergangsgründe des Art. 14 Abs. 4 Buchst. a bis e zu den sekundären Abhilfen
    (Preisminderung oder Vertragsbeendigung). -/
def uebergangZuStufe2Art14Abs4 (f : AbhilfeFallArt14) : Ergebnis :=
  if f.herstellungUnmoeglich ||
      f.herstellungUnverhaeltnismaessig == some true ||
      f.nichtGemaessAbs3Hergestellt == some true ||
      f.mangelTrotzVersuch ||
      f.mangelSchwerwiegendSofortigeAbhilfe == some true ||
      f.verweigerungOderKlarErkennbarKeineHerstellung == some true then
    .ja
  else
    match f.herstellungUnverhaeltnismaessig, f.nichtGemaessAbs3Hergestellt,
        f.mangelSchwerwiegendSofortigeAbhilfe, f.verweigerungOderKlarErkennbarKeineHerstellung with
    | some false, some false, some false, some false => .nein
    | _, _, _, _ => .offen

/-- Art. 14 Abs. 4 und Abs. 5: Hat der Verbraucher Anspruch auf eine anteilmäßige Preisminderung?
    **Wesentliches Strukturmerkmal:** Bei reiner Daten-Gegenleistung (ohne Zahlung eines Preises)
    ist die Preisminderung unionsrechtlich stets ausgeschlossen (`.nein`)! -/
def anspruchPreisminderungArt14Abs5 (f : AbhilfeFallArt14) : Ergebnis :=
  if !gegenZahlungEinesPreises f.gegenleistung then
    .nein
  else
    uebergangZuStufe2Art14Abs4 f

/-- Art. 14 Abs. 5 Satz 1: Proportionalitätsformel der Preisminderung (in ganzzahligen Cent-Beträgen,
    abgerundet auf volle Cent; bei `wertVertragsgemaess = 0` oder `wertVermindert ≥ wertVertragsgemaess`
    ergibt sich keine Minderung `0`). -/
def preisminderungsBetragCent (preisCent wertVertragsgemaess wertVermindert : Nat) : Nat :=
  if wertVertragsgemaess == 0 || wertVermindert ≥ wertVertragsgemaess then
    0
  else
    (preisCent * (wertVertragsgemaess - wertVermindert)) / wertVertragsgemaess

/-- Art. 14 Abs. 4 und Abs. 6 i. V. m. ErwG 67 Satz 1–4: Hat der Verbraucher Anspruch auf
    Beendigung des Vertrags wegen Vertragswidrigkeit?
    * Voraussetzung ist stets ein Übergangsgrund nach Art. 14 Abs. 4.
    * Bei **reiner Daten-Gegenleistung** (kein Preis): KEINE Geringfügigkeitssperre → `.ja` auch
      bei nachweislich geringfügiger Vertragswidrigkeit (Art. 14 Abs. 6 Umkehrschluss, ErwG 67
      Satz 2).
    * Bei **Preiszahlung** (Geld, digitale Wertdarstellung oder hybrider Preis-Daten-Vertrag mit
      `c > 0`): Geringfügigkeitssperre greift nach Art. 14 Abs. 6 Satz 1 i. V. m. ErwG 67 Satz 4
      („sofern alle anderen Bedingungen erfüllt sind“) ausdrücklich auch für Hybridverträge — nur
      bei nachweislich geringfügigem Mangel (`some true`) entfällt das Beendigungsrecht (`.nein`);
      bei ungeklärter Geringfügigkeit (`none`) greift die Unternehmer-Beweislast aus Art. 14 Abs. 6
      Satz 2 → `.ja`! -/
def anspruchBeendigungArt14Abs6 (f : AbhilfeFallArt14) : Ergebnis :=
  match uebergangZuStufe2Art14Abs4 f with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    match f.gegenleistung with
    | .personenbezogeneDaten _ =>
      -- Art. 14 Abs. 6 Umkehrschluss & ErwG 67 Satz 2: keine Geringfügigkeitssperre!
      .ja
    | .geldpreis c | .digitaleWertdarstellung c =>
      if c == 0 then
        .nein
      else
        match f.mangelGeringfuegigVomUnternehmerBewiesen with
        | some true => .nein
        | some false | none => .ja
    | .hybridPreisUndDaten c _ =>
      if c == 0 then
        .ja
      else
        -- Art. 14 Abs. 6 Satz 1 i. V. m. ErwG 67 Satz 4 („sofern alle anderen Bedingungen erfüllt sind“)
        match f.mangelGeringfuegigVomUnternehmerBewiesen with
        | some true => .nein
        | some false | none => .ja
    | .reineWerbungOderMetadaten | .keine => .nein

/-! ## 5. Beweise, beidseitige Grenzen und universelle Struktursätze -/

/-- Art. 11 Abs. 2 und Abs. 3: Beidseitige 2-Jahres-Mindestgrenze (`23` vs. `24` Monate) für
    nationale Haftungsfristen bei einmaliger Bereitstellung, Vorrang des Art. 8 Abs. 2 Buchst. b
    über 24 Monate hinaus, sowie durchgehende Haftung bei fortlaufender Bereitstellung (z. B. 48
    oder 60 Monate). -/
theorem art11_haftung_grenzen_einmalig_vs_fortlaufend :
    -- Beidseitige Prüfung der nationalen Mindest-Haftungsdauer (`23` unzulässig vs. `24` zulässig)
    nationaleHaftungsfristZulaessigArt11Abs2 (some 23) = false ∧
    nationaleHaftungsfristZulaessigArt11Abs2 (some 24) = true ∧
    nationaleHaftungsfristZulaessigArt11Abs2 none = true ∧
    -- Einmalige Bereitstellung: Monat 24 zwingend gedeckt, Monat 25 hängt von nationaler Frist ab
    unternehmerHaftetArt11 ⟨.einmalig, 24, some true, false, .begrenzt 24⟩ = .ja ∧
    unternehmerHaftetArt11 ⟨.einmalig, 25, some true, false, .begrenzt 24⟩ = .nein ∧
    unternehmerHaftetArt11 ⟨.einmalig, 25, some true, false, .begrenzt 36⟩ = .ja ∧
    unternehmerHaftetArt11 ⟨.einmalig, 25, some true, false, .unbekannt⟩ = .offen ∧
    -- Unionsrechtswidrig kurze nationale Frist (12 Monate) schneidet Monat 24 NICHT ab!
    unternehmerHaftetArt11 ⟨.einmalig, 24, some true, false, .begrenzt 12⟩ = .ja ∧
    -- Art. 8 Abs. 2 Buchst. b: Update-Pflichtverletzung im Monat 30 trotz 24-Monats-Frist gedeckt!
    unternehmerHaftetArt11 ⟨.einmalig, 30, some false, true, .begrenzt 24⟩ = .ja ∧
    -- Fortlaufende Bereitstellung (48-Monats-Abo): Monat 48 gedeckt, Monat 49 nicht mehr
    unternehmerHaftetArt11 ⟨.fortlaufend (some 48), 48, none, false, .begrenzt 24⟩ = .ja ∧
    unternehmerHaftetArt11 ⟨.fortlaufend (some 48), 49, none, false, .begrenzt 24⟩ = .nein ∧
    -- Unbefristeter fortlaufender Dienst (z. B. Social Media): auch im Monat 120 Haftung!
    unternehmerHaftetArt11 ⟨.fortlaufend none, 120, none, false, .begrenzt 24⟩ = .ja := by
  decide

/-- Art. 12: Beidseitige 1-Jahres-Grenze (`12` vs. `13` Monate) für den Zustand bei Bereitstellung
    (Art. 12 Abs. 2), fortlaufende Beweislastumkehr über den gesamten Zeitraum (Art. 12 Abs. 3),
    Ausnahmen der Abs. 4 und 5 jeweils nur mit vorvertraglicher Information, dreistufige
    Lesartendivergenz bei späten Updates (Art. 8 Abs. 2 Buchst. b vs. Art. 12 Abs. 2 / Abs. 1 /
    ErwG 59) einschließlich Trennung gegenüber Art. 12 Abs. 4 sowie ErwG-60-Folgenhinweis. -/
theorem art12_beweislast_grenzen_und_ausnahmen :
    let einmalig (m : Nat) (upd : Bool) : BeweislastPruefungArt12 :=
      ⟨.einmalig, m, upd, false, false, false, some true, false, false⟩
    let fortl36 (m : Nat) : BeweislastPruefungArt12 :=
      ⟨.fortlaufend (some 36), m, false, false, false, false, some true, false, false⟩
    -- Beidseitige 1-Jahres-Grenze bei einmaliger Bereitstellung für Zustand *bei Bereitstellung* (`12` vs. `13` Monate)
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      (einmalig 12 false) = .unternehmer ∧
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      (einmalig 13 false) = .verbraucher ∧
    beweislastVertragsmaessigkeitArt12 .unternehmerUpdatePflichtAnalogArt12Abs1 .wortlautArt12Abs5Pflicht
      (einmalig 13 false) = .verbraucher ∧
    -- Dreistufige Lesartendivergenz bei fehlendem Sicherheitsupdate im Monat 18 (Art. 8 Abs. 2 Buchst. b):
    -- 1. Wortlaut Art. 12 Abs. 2 (betrifft nur Zustand *bei Bereitstellung*) → offen!
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      (einmalig 18 true) = .offen ∧
    -- 2. Teleologische Erstreckung des Art. 12 Abs. 2 → Unternehmer (aber mit Abs.-4-Ausschluss!)
    beweislastVertragsmaessigkeitArt12 .teleologischFuerUpdatezeitraum .wortlautArt12Abs5Pflicht
      (einmalig 18 true) = .unternehmer ∧
    beweislastVertragsmaessigkeitArt12 .teleologischFuerUpdatezeitraum .wortlautArt12Abs5Pflicht
      { einmalig 18 true with umgebungInkompatibelNachgewiesen := true, vorvertraglichUeberTechnikInformiert := true } =
      .verbraucher ∧
    -- 3. Erfüllungsbeweislast analog Art. 12 Abs. 1 / Beweisnähe nach ErwG 59 → Unternehmer (auch bei Abs. 4!)
    beweislastVertragsmaessigkeitArt12 .unternehmerUpdatePflichtAnalogArt12Abs1 .wortlautArt12Abs5Pflicht
      (einmalig 18 true) = .unternehmer ∧
    beweislastVertragsmaessigkeitArt12 .unternehmerUpdatePflichtAnalogArt12Abs1 .wortlautArt12Abs5Pflicht
      { einmalig 18 true with umgebungInkompatibelNachgewiesen := true, vorvertraglichUeberTechnikInformiert := true } =
      .unternehmer ∧
    -- Fortlaufende Bereitstellung (36 Monate): Beweislastumkehr im Monat 36, Ende im Monat 37
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      (fortl36 36) = .unternehmer ∧
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      (fortl36 37) = .verbraucher ∧
    -- Art. 12 Abs. 4: Inkompatibilität hebt Beweislastumkehr NUR mit vorvertraglicher Info auf!
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      { einmalig 6 false with umgebungInkompatibelNachgewiesen := true, vorvertraglichUeberTechnikInformiert := false } =
      .unternehmer ∧
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      { einmalig 6 false with umgebungInkompatibelNachgewiesen := true, vorvertraglichUeberTechnikInformiert := true } =
      .verbraucher ∧
    -- Art. 12 Abs. 5: Verweigerte Mitwirkung nur bei geringstem Eingriff + vorvertraglicher Info
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      { einmalig 6 false with
        verbraucherVerweigertMitwirkung := true,
        mitwirkungGeringsterEingriff := some false,
        vorvertraglichUeberMitwirkungspflichtInformiert := true } = .unternehmer ∧
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .wortlautArt12Abs5Pflicht
      { einmalig 6 false with
        verbraucherVerweigertMitwirkung := true,
        mitwirkungGeringsterEingriff := some true,
        vorvertraglichUeberMitwirkungspflichtInformiert := true,
        vorvertraglichUeberBeweislastfolgeInformiert := false } = .verbraucher ∧
    -- Lesartendivergenz Art. 12 Abs. 5 Wortlaut vs. ErwG 60 (Pflichtinfo ohne Folgenhinweis)
    beweislastVertragsmaessigkeitArt12 .wortlautAbBereitstellung .erwg60Folgenhinweis
      { einmalig 6 false with
        verbraucherVerweigertMitwirkung := true,
        mitwirkungGeringsterEingriff := some true,
        vorvertraglichUeberMitwirkungspflichtInformiert := true,
        vorvertraglichUeberBeweislastfolgeInformiert := false } = .unternehmer := by
  decide

/-- Universeller Struktursatz zu Art. 12 Abs. 1 vs. Art. 12 Abs. 2–4:
    Selbst wenn der Unternehmer nach Art. 12 Abs. 4 nachweist, dass die digitale Umgebung des
    Verbrauchers inkompatibel ist und er darüber vorvertraglich informiert hat — sodass bei einem
    normalen Vertragsmäßigkeitsstreit (`istUpdateMangelArt8Abs2b = false`) der einheitliche
    Art.-12-Entscheider `beweislastArt12` die Beweislast für `.vertragsmaessigkeitNachArt6Bis9` auf
    den `.verbraucher` verlagert —, bleibt die Beweislast für die ordnungsgemäße Bereitstellung
    (`.bereitstellungNachArt5`, Art. 12 Abs. 1) stets beim `.unternehmer`! -/
theorem art12_1_bereitstellungsbeweis_immer_unternehmer
    (lu : LesartUpdateBeweislast) (lm : LesartMitwirkungInfo) (p : BeweislastPruefungArt12)
    (hKeinUpd : p.istUpdateMangelArt8Abs2b = false)
    (hInkomp : p.umgebungInkompatibelNachgewiesen = true)
    (hInfo : p.vorvertraglichUeberTechnikInformiert = true) :
    beweislastArt12 .bereitstellungNachArt5 lu lm p = .unternehmer ∧
    beweislastArt12 .vertragsmaessigkeitNachArt6Bis9 lu lm p = .verbraucher := by
  refine ⟨rfl, ?_⟩
  unfold beweislastArt12 beweislastVertragsmaessigkeitArt12 beweislastUnterAusnahmenArt12Abs4Und5
  cases p.bereitstellungsart with
  | fortlaufend d =>
    cases d with
    | none => simp [hInkomp, hInfo]
    | some m =>
      by_cases hle : p.monatDesOffenbarwerdens ≤ m <;> simp [hle, hInkomp, hInfo]
  | einmalig | reiheEinzelner =>
    by_cases hle : p.monatDesOffenbarwerdens ≤ beweislastUmkehrMonateEinmalig <;>
      simp [hKeinUpd, hle, hInkomp, hInfo]

/-- Art. 13 Abs. 1–2 i. V. m. Art. 3 Abs. 3: Gestuftes Beendigungsrecht nach Aufforderung und
    sofortiges Beendigungsrecht in allen Fallgruppen des Art. 13 Abs. 2 Buchst. a und b sowie
    Nichtanwendbarkeit auf körperliche Datenträger. -/
theorem art13_nichtbereitstellung_stufen_und_sofortbeendigung :
    let basis : NichtbereitstellungsFallArt13 :=
      ⟨.voll, true, false, some false, false, some false, false, none⟩
    -- Ohne Aufforderung und ohne Abs.-2-Grund → noch kein Beendigungsrecht
    beendigungsrechtNichtbereitstellungArt13 basis = .nein ∧
    -- Nach Aufforderung + versäumter Nachfrist (Abs. 1) → Beendigungsrecht
    beendigungsrechtNichtbereitstellungArt13
      { basis with verbraucherHatAufgefordert := true, nachfristOderUnverzueglichVersaeumt := some true } = .ja ∧
    -- Alle vier Sofort-Beendigungsgründe des Art. 13 Abs. 2 Buchst. a und b ohne Aufforderung:
    beendigungsrechtNichtbereitstellungArt13 { basis with unternehmerErklaertNichtbereitstellung := true } = .ja ∧
    beendigungsrechtNichtbereitstellungArt13 { basis with nichtbereitstellungAusUmstaendenEindeutig := some true } = .ja ∧
    beendigungsrechtNichtbereitstellungArt13 { basis with wesentlicherZeitpunktVereinbartUndVersaeumt := true } = .ja ∧
    beendigungsrechtNichtbereitstellungArt13
      { basis with wesentlicherZeitpunktAusUmstaendenEindeutigVersaeumt := some true } = .ja ∧
    -- Art. 3 Abs. 3: Körperlicher Datenträger → Art. 13 unanwendbar (.offen, stattdessen Art. 18 VRRL)
    beendigungsrechtNichtbereitstellungArt13
      { basis with modus := .ohneArt5Und13KoerperlicherDatentraeger, unternehmerErklaertNichtbereitstellung := true } = .offen := by
  decide

/-- Universeller Satz zu Art. 14 Abs. 4–5: Bei reiner Bereitstellung personenbezogener Daten (ohne
    Zahlung eines Preises) besteht in keinem Fall ein Anspruch auf Preisminderung. -/
theorem art14_5_keine_preisminderung_bei_reiner_datenbezahlung
    (z : Datenverarbeitungszweck) (f : AbhilfeFallArt14)
    (hg : f.gegenleistung = .personenbezogeneDaten z) :
    anspruchPreisminderungArt14Abs5 f = .nein := by
  simp [anspruchPreisminderungArt14Abs5, hg, gegenZahlungEinesPreises]

/-- Universeller Satz zu Art. 14 Abs. 6 (Umkehrschluss & ErwG 67 Satz 2): Bei reiner Bereitstellung
    personenbezogener Daten (ohne Preis) berechtigt jeder Übergangsgrund nach Art. 14 Abs. 4
    unabhängig von der Geringfügigkeit der Vertragswidrigkeit zur Vertragsbeendigung — selbst wenn
    der Unternehmer die Geringfügigkeit beweist! -/
theorem art14_6_beendigung_trotz_geringfuegigkeit_bei_reiner_datenbezahlung
    (z : Datenverarbeitungszweck) (f : AbhilfeFallArt14)
    (hg : f.gegenleistung = .personenbezogeneDaten z)
    (hu : uebergangZuStufe2Art14Abs4 f = .ja) :
    anspruchBeendigungArt14Abs6 f = .ja := by
  simp [anspruchBeendigungArt14Abs6, hu, hg]

/-- Universeller Satz zu Art. 14 Abs. 6 Satz 1 i. V. m. ErwG 67 Satz 4 (Hybridverträge):
    Bei jedem hybriden Preis-Daten-Vertrag mit positivem Preis (`c > 0`, bereits ab 1 Cent!) greift
    bei nachweislich geringfügiger Vertragswidrigkeit (`some true`) die Geringfügigkeitssperre
    eindeutig (`.nein`), während bei `c = 0` keine Sperre greift (`.ja`). -/
theorem art14_6_hybrid_geringfuegigkeitssperre_ab_1_cent
    (c : Nat) (hc : c > 0) (z : Datenverarbeitungszweck) (f : AbhilfeFallArt14)
    (hg : f.gegenleistung = .hybridPreisUndDaten c z)
    (hu : uebergangZuStufe2Art14Abs4 f = .ja)
    (hm : f.mangelGeringfuegigVomUnternehmerBewiesen = some true) :
    anspruchBeendigungArt14Abs6 f = .nein := by
  have hc0 : (c == 0) = false := by
    cases c with
    | zero => omega
    | succ _ => rfl
  simp [anspruchBeendigungArt14Abs6, hu, hg, hc0, hm]

/-- Art. 14: Stufensystem, Preisminderung, Geringfügigkeitssperre mit Unternehmer-Beweislast bei
    Preiszahlung vs. Entfall der Sperre bei reiner Datenbezahlung sowie Hybrid-Kante (0 Cent vs.
    1 Cent) nach Art. 14 Abs. 6 Satz 1 i. V. m. ErwG 67 Satz 4. -/
theorem art14_stufensystem_daten_und_hybrid_asymmetrie :
    let fall (g : Gegenleistung) (geringf : Option Bool) : AbhilfeFallArt14 :=
      ⟨g, false, some false, some true, false, some false, some false, geringf⟩
    let erstStufe1 : AbhilfeFallArt14 :=
      ⟨.geldpreis 1000, false, some false, some false, false, some false, some false, some false⟩
    -- Vorrang Stufe 1: ohne Übergangsgrund nur Herstellung, keine Minderung/Beendigung
    anspruchHerstellungArt14Abs2 erstStufe1 = .ja ∧
    anspruchPreisminderungArt14Abs5 erstStufe1 = .nein ∧
    anspruchBeendigungArt14Abs6 erstStufe1 = .nein ∧
    -- Nach Scheitern Stufe 1 bei Geldpreis:
    -- 1. Nachweislich geringfügig → Preisminderung ja, Beendigung NEIN!
    anspruchPreisminderungArt14Abs5 (fall (.geldpreis 1000) (some true)) = .ja ∧
    anspruchBeendigungArt14Abs6 (fall (.geldpreis 1000) (some true)) = .nein ∧
    -- 2. Geringfügigkeit ungeklärt (`none`) → Beweislast beim Unternehmer (Art. 14 Abs. 6 Satz 2) → Beendigung JA!
    anspruchBeendigungArt14Abs6 (fall (.geldpreis 1000) none) = .ja ∧
    -- Nach Scheitern Stufe 1 bei reiner Daten-Gegenleistung (auch bei geringfügigem Mangel!):
    -- Preisminderung NEIN, aber Beendigung JA!
    anspruchPreisminderungArt14Abs5 (fall (.personenbezogeneDaten .auchSonstigeZwecke) (some true)) = .nein ∧
    anspruchBeendigungArt14Abs6
      (fall (.personenbezogeneDaten .auchSonstigeZwecke) (some true)) = .ja ∧
    -- Hybrid-Kante (0 Cent vs. 1 Cent zuzüglich Daten-Profiling) nach Art. 14 Abs. 6 S. 1 i. V. m. ErwG 67 S. 4:
    -- Bei 0 Cent keine Sperre (.ja), bereits ab 1 Cent greift die Geringfügigkeitssperre (.nein)!
    anspruchBeendigungArt14Abs6
      (fall (.hybridPreisUndDaten 0 .auchSonstigeZwecke) (some true)) = .ja ∧
    anspruchBeendigungArt14Abs6
      (fall (.hybridPreisUndDaten 1 .auchSonstigeZwecke) (some true)) = .nein ∧
    -- Proportionalformel der Preisminderung (Art. 14 Abs. 5): 2000 Cent Preis, Wert 100 → 75 ⇒ 500 Cent Minderung
    preisminderungsBetragCent 2000 100 75 = 500 ∧
    preisminderungsBetragCent 2000 100 100 = 0 := by
  decide

end EuLawLean.DigitaleInhalte
