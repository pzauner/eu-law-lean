import EuLawLean.Warenkauf.GeltungUndVertragsmaessigkeit

/-!
# Warenkaufrichtlinie: Verkäuferhaftung, R2R-Fristverlängerung, Beweislast und Rügeobliegenheit (Art. 10–12 RL (EU) 2019/771)

Fassung: Konsolidierte Fassung vom 31. 7. 2026 (`02019L0771-20260731`), Richtlinie (EU) 2019/771
des Europäischen Parlaments und des Rates vom 20. Mai 2019 über bestimmte vertragsrechtliche Aspekte
des Warenkaufs, geändert durch Art. 16 Nr. 2 der Recht-auf-Reparatur-Richtlinie (EU) 2024/1799
vom 13. Juni 2024 (`32024L1799`, anwendbar für Kaufverträge ab dem 31. Juli 2026 gemäß Art. 21
RL (EU) 2024/1799).

Modelliert:
* Art. 10 Abs. 1: 2-Jahres-Mindesthaftungsfrist (24 Monate ab Lieferung) für Vertragswidrigkeiten,
  die bei Lieferung bestanden haben und innerhalb von zwei Jahren offenbar werden; Geltung auch für
  Waren mit digitalen Elementen „Unbeschadet des Artikels 7 Absatz 3“ (mit explizitem
  Lesartenvergleich für einmalige Bereitstellung digitaler Elemente mit > 2-jähriger
  Update-Erwartung).
* Art. 10 Abs. 2: Haftung des Verkäufers bei Waren mit digitalen Elementen und fortlaufender
  Bereitstellung für jede innerhalb von 24 Monaten bzw. innerhalb des längeren vertraglichen
  Bereitstellungszeitraums eintretende oder offenbar werdende Vertragswidrigkeit des digitalen
  Elements.
* Art. 10 Abs. 2a (R2R-Änderung durch Art. 16 Nr. 2 Buchst. a RL (EU) 2024/1799): einmalige
  Verlängerung des Haftungszeitraums um 12 Monate, wenn gemäß Art. 13 Abs. 2 eine Nachbesserung
  als Abhilfe erfolgt — einschließlich des expliziten Lesartenvergleichs zwischen dem objektiven
  Normwortlaut („Erfolgt gemäß Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe“) und ErwG 40
  RL (EU) 2024/1799 („sofern der Verbraucher die Reparatur als Abhilfe ... wählt“) sowie der
  Abgrenzung zur überholten Ersatzware (Art. 14 Abs. 1 UAbs. 3), die als Ersatzlieferung keine
  Verlängerung auslöst.
* Art. 10 Abs. 3, 4, 5 und 5a (R2R-Änderung durch Art. 16 Nr. 2 Buchst. b und c RL (EU) 2024/1799):
  - Abs. 3: mitgliedstaatliche Befugnis zu längeren Fristen als in Abs. 1, 2 und 2a vorgesehen;
  - Abs. 4: zusätzliche nationale Verjährungsfrist neben der Haftungsfrist (einschließlich
    Dokumentation und Lesartenmodellierung der fehlenden redaktionellen Ergänzung um „Absatz 2a“
    in Art. 10 Abs. 4);
  - Abs. 5: reine nationale Verjährungsfrist statt gesonderter Haftungsfrist;
  - Abs. 5a: Abweichungsmöglichkeit von Abs. 2a ausschließlich für Mitgliedstaaten ohne feste
    Haftungsfrist (Abs. 3) oder mit reiner Verjährungsfrist (Abs. 5), sofern im Falle einer
    Nachbesserung mindestens drei Jahre (36 Monate) gewährleistet sind (während Mitgliedstaaten
    mit fester längerer Haftungsfrist nach Abs. 3 — z. B. 36 Monate — von Abs. 5a nicht erfasst
    werden und die 12-Monats-Verlängerung additiv gewähren müssen).
* Art. 10 Abs. 6: optionale mitgliedstaatliche Zulassung kürzerer vertraglicher Haftungs- oder
  Verjährungsfristen bei Gebrauchtwaren bis zu einer absoluten Untergrenze von 1 Jahr (12 Monaten).
* Art. 11 Abs. 1–3: Beweislastumkehr zugunsten des Verbrauchers innerhalb von 1 Jahr (12 Monaten) ab
  Lieferung (Abs. 1, vorbehaltlich Gegenbeweis oder Unvereinbarkeit mit Art der Ware oder des
  Mangels), mitgliedstaatliche Option auf 2 Jahre (24 Monate, Abs. 2) sowie Beweislast des
  Verkäufers während des gesamten Art.-10-Abs.-2-Zeitraums bei fortlaufender Bereitstellung
  digitaler Elemente (Abs. 3) — einschließlich des formellen Nachweises, dass die Beweislastumkehr
  im verlängerten 3. Haftungsjahr nach Art. 10 Abs. 2a nicht greift.
* Art. 12: mitgliedstaatliche Option einer Rügeobliegenheit des Verbrauchers von mindestens zwei
  Monaten ab Feststellung der Vertragswidrigkeit.

Lesarten:
* `LesartNachbesserungsAusloeserAbs2a`: objektiver Wortlaut des Art. 10 Abs. 2a („Erfolgt gemäß
  Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe“) vs. ErwG 40 RL (EU) 2024/1799 („sofern der
  Verbraucher die Reparatur als Abhilfe ... wählt“).
* `LesartUpdateHaftungEinmalig`: Tragweite des Vorbehalts „Unbeschadet des Artikels 7 Absatz 3“ in
  Art. 10 Abs. 1 Satz 2 bei einmaliger Bereitstellung digitaler Elemente über 24 Monate hinaus.
* `LesartVerjaehrungAbs4MitAbs2a`: fehlende Folgeanpassung in Art. 10 Abs. 4 („gemäß den Absätzen 1
  und 2“ ohne Nennung von Abs. 2a) — wortlautstrenge vs. systematisch-erweiternde Auslegung.

Nicht modelliert:
* Nationale Hemmungs-, Ablaufhemmungs- und Unterbrechungstatbestände für Verjährungsfristen
  (z. B. während laufender Verhandlungen oder Reparaturdauer) sowie tagesgenaue Kalenderarithmetik
  (Fristen werden in ganzen Monaten ab Lieferung bzw. Feststellung modelliert).
* Mitgliedstaatliche Sonderregeln für eine verlängerte Haftung ausschließlich für reparierte Teile
  (vgl. ErwG 40 Satz 7 RL (EU) 2024/1799).
-/

namespace EuLawLean.Warenkauf

open EuLawLean

/-! ## Wörtliche Zitate (`02019L0771-20260731`, ergänzend `32024L1799`) -/

def art10_1 : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 1"
  "Der Verkäufer haftet dem Verbraucher für jede Vertragswidrigkeit, die zum Zeitpunkt der \
  Lieferung der Waren besteht und innerhalb von zwei Jahren nach diesem Zeitpunkt offenbar wird. \
  Unbeschadet des Artikels 7 Absatz 3 gilt dieser Absatz auch für Waren mit digitalen Elementen."

def art10_2 : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 2"
  "Ist im Falle von Waren mit digitalen Elementen im Kaufvertrag die fortlaufende Bereitstellung \
  des digitalen Inhalts oder der digitalen Dienstleistung über einen Zeitraum hinweg vorgesehen, \
  haftet der Verkäufer auch für jede Vertragswidrigkeit des digitalen Inhalts oder der digitalen \
  Dienstleistung, die innerhalb von zwei Jahren nach dem Zeitpunkt der Lieferung der Waren mit \
  digitalen Elementen eintritt oder offenbar wird. Ist im Vertrag eine fortlaufende Bereitstellung \
  über einen Zeitraum von mehr als zwei Jahren vorgesehen, haftet der Verkäufer für jede \
  Vertragswidrigkeit des digitalen Inhalts oder der digitalen Dienstleistung, die innerhalb des \
  Zeitraums eintritt oder offenbar wird, über den der digitale Inhalt oder die digitale \
  Dienstleistung laut Kaufvertrag bereitzustellen ist."

def art10_2a : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 2a"
  "Erfolgt gemäß Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe, um den vertragsgemäßen Zustand \
  der Waren herzustellen, so wird der Haftungszeitraum einmal um zwölf Monate verlängert."

def art10_3 : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 3"
  "Die Mitgliedstaaten können längere Fristen beibehalten oder einführen als in den Absätzen 1, 2 \
  und 2a vorgesehen."

def art10_4 : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 4"
  "Unterliegen die Abhilfen nach Artikel 13 gemäß nationalem Recht auch einer Verjährungsfrist, \
  stellen die Mitgliedstaaten sicher, dass diese Verjährungsfrist dem Verbraucher ermöglicht, die \
  Abhilfen nach Artikel 13 bei einer Vertragswidrigkeit, für die der Verkäufer gemäß den Absätzen 1 \
  und 2 des vorliegenden Artikels haftet und die innerhalb des in diesen Absätzen genannten \
  Zeitraums offenbar wird, in Anspruch zu nehmen."

def art10_5 : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 5"
  "Ungeachtet der Absätze 1 und 2 des vorliegenden Artikels kann ein Mitgliedstaat nur eine \
  Verjährungsfrist für die Abhilfen nach Artikel 13 beibehalten oder einführen. Die Mitgliedstaaten \
  stellen sicher, dass es diese Verjährungsfrist dem Verbraucher ermöglicht, die Abhilfen nach \
  Artikel 13 bei einer Vertragswidrigkeit, für die der Verkäufer gemäß den Absätzen 1 und 2 des \
  vorliegenden Artikels haftet und die innerhalb des in diesen Absätzen genannten Zeitraums offenbar \
  wird, in Anspruch zu nehmen."

def art10_5a : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 5a"
  "Die Mitgliedstaaten, die entweder keine festen Fristen für die Haftung des Verkäufers nach \
  Absatz 3 festlegen oder lediglich eine Verjährungsfrist für die Abhilfen nach Absatz 5 vorsehen, \
  können von Absatz 2a unter der Voraussetzung abweichen, dass sie gewährleisten, dass die Haftung \
  des Verkäufers oder die Verjährungsfrist für die Abhilfen im Falle einer Nachbesserung mindestens \
  drei Jahre beträgt."

def art10_6 : Zitat := zitat "02019L0771-20260731" "Art. 10 Abs. 6"
  "Die Mitgliedstaaten können vorsehen, dass sich der Verkäufer und der Verbraucher im Falle von \
  gebrauchten Waren auf Vertragsklauseln oder Vereinbarungen über kürzere Haftungszeiträume oder \
  Verjährungsfristen als in den Absätzen 1, 2 und 5 genannt einigen können, sofern diese kürzeren \
  Fristen ein Jahr nicht unterschreiten."

def art11_1 : Zitat := zitat "02019L0771-20260731" "Art. 11 Abs. 1"
  "Bei Vertragswidrigkeiten, die innerhalb eines Jahres nach dem Zeitpunkt der Lieferung der Waren \
  offenbar werden, wird vermutet, dass sie bereits zu dem Zeitpunkt der Lieferung der Waren \
  bestanden haben, es sei denn, das Gegenteil wird bewiesen oder diese Vermutung ist mit der Art \
  der Waren oder der Art der Vertragswidrigkeit unvereinbar. Dieser Absatz gilt auch für Waren mit \
  digitalen Elementen."

def art11_2 : Zitat := zitat "02019L0771-20260731" "Art. 11 Abs. 2"
  "Statt der Frist von einem Jahr gemäß Absatz 1 können die Mitgliedstaaten eine Frist von zwei \
  Jahren ab dem Zeitpunkt der Lieferung der Waren beibehalten oder einführen."

def art11_3 : Zitat := zitat "02019L0771-20260731" "Art. 11 Abs. 3"
  "Ist im Falle von Waren mit digitalen Elementen im Kaufvertrag die fortlaufende Bereitstellung \
  des digitalen Inhalts oder der digitalen Dienstleistung über einen Zeitraum vorgesehen, so trägt \
  bei einer Vertragswidrigkeit, die innerhalb des in Artikel 10 Absatz 2 genannten Zeitraums \
  offenbar wird, der Verkäufer die Beweislast dafür, dass der digitale Inhalt oder die digitale \
  Dienstleistung innerhalb des in dem angeführten Artikel genannten Zeitraums vertragsgemäß war."

def art12_ruege : Zitat := zitat "02019L0771-20260731" "Art. 12"
  "Die Mitgliedstaaten können Bestimmungen beibehalten oder einführen, nach denen der Verbraucher \
  zur Inanspruchnahme seiner Rechte den Verkäufer innerhalb eines Zeitraums von mindestens zwei \
  Monaten ab dem Zeitpunkt, zu dem er die Vertragswidrigkeit festgestellt hat, über diese \
  Vertragswidrigkeit unterrichten muss."

def r2r_erwg40_wahl : Zitat := zitat "32024L1799" "ErwG 40"
  "sofern der Verbraucher die Reparatur als Abhilfe zur Herstellung des vertragsgemäßen Zustands \
  wählt, sollte die Richtlinie (EU) 2019/771 geändert werden, um den Haftungszeitraum des \
  Verkäufers um zwölf Monate zu verlängern"

/-! ## Fristmodelle der Mitgliedstaaten und Lesarten (Art. 10) -/

/-- Mitgliedstaatliches Grundsystem für Haftungs- und Verjährungsfristen nach Art. 10 Abs. 1–5a. -/
inductive MitgliedstaatFristmodellArt10 where
  /-- Regelmodell nach Art. 10 Abs. 1–3: feste gesetzliche Haftungsfrist von `haftungsMonate`
      Monaten (mindestens 24 Monate, ggf. länger nach Abs. 3) ohne Abweichung nach Abs. 5a
      (eine Abweichung nach Abs. 5a ist bei festen Haftungsfristen unzulässig!). -/
  | festeHaftungsfrist (haftungsMonate : Nat)
  /-- Art. 10 Abs. 3 + Abs. 5a Alt. 1: Mitgliedstaat legt *keine feste* Haftungsfrist fest
      (z. B. lebensdauerabhängige Haftung) und kann nach Abs. 5a von Abs. 2a abweichen, sofern im
      Nachbesserungsfall mindestens 36 Monate gewährleistet sind. -/
  | keineFesteFristAbs3 (weichtNachAbs5aAb : Bool) (garantierteMonateBeiNachbesserung : Nat)
  /-- Art. 10 Abs. 5 + Abs. 5a Alt. 2: Mitgliedstaat sieht *lediglich eine Verjährungsfrist*
      (ohne gesonderte Haftungsfrist) vor und kann nach Abs. 5a von Abs. 2a abweichen, sofern die
      Verjährungsfrist im Nachbesserungsfall mindestens 36 Monate beträgt. -/
  | reineVerjaehrungsfristAbs5 (basisMonate : Nat) (weichtNachAbs5aAb : Bool)
      (monateBeiNachbesserung : Nat)
deriving DecidableEq, Repr

/-- Art der erfolgten primären Abhilfe im Hinblick auf Art. 10 Abs. 2a und Art. 14 Abs. 1 UAbs. 3. -/
inductive AbhilfeErfolgtArt10 where
  /-- Bisher keine Abhilfe nach Art. 13 Abs. 2 erfolgt. -/
  | keine
  /-- Nachbesserung gemäß Art. 13 Abs. 2 erfolgte auf eigene Wahl des Verbrauchers. -/
  | nachbesserungVomVerbraucherGewaehlt
  /-- Verbraucher hatte Ersatzlieferung gewählt, Verkäufer verweigerte diese jedoch nach
      Art. 13 Abs. 2 wegen Unmöglichkeit oder unverhältnismäßiger Kosten und führte stattdessen
      Nachbesserung durch. -/
  | nachbesserungNachErsatzverweigerung
  /-- Ersatzlieferung mit Neuware. -/
  | ersatzlieferungNeuware
  /-- Ersatzlieferung mit überholter Ware auf ausdrücklichen Wunsch des Verbrauchers
      (Art. 14 Abs. 1 UAbs. 3). -/
  | ersatzlieferungUeberholteWare
deriving DecidableEq, Repr

/-- Lesart zur Auslösung der 12-Monats-Haftungsverlängerung nach Art. 10 Abs. 2a:
    * `wortlautArt10Abs2aObjektiv`: Maßgeblich ist allein der Wortlaut des Art. 10 Abs. 2a
      („Erfolgt gemäß Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe“) — erfasst auch eine nach
      Ersatzverweigerung durchgeführte Nachbesserung.
    * `erwg40Verbraucherwahl`: Maßgeblich ist ErwG 40 RL (EU) 2024/1799 („sofern der Verbraucher
      die Reparatur als Abhilfe ... wählt“) — erfasst nur die vom Verbraucher gewählte Reparatur. -/
inductive LesartNachbesserungsAusloeserAbs2a where
  | wortlautArt10Abs2aObjektiv
  | erwg40Verbraucherwahl
deriving DecidableEq, Repr

/-- Löst die erfolgte Abhilfe unter der gewählten Lesart den Tatbestand des Art. 10 Abs. 2a aus?
    Überholte Ersatzware (Art. 14 Abs. 1 UAbs. 3) ist Ersatzlieferung und löst unter *keiner*
    Lesart eine Nachbesserungsverlängerung aus. -/
def loestNachbesserungsVerlaengerungAus (lesart : LesartNachbesserungsAusloeserAbs2a)
    (abhilfe : AbhilfeErfolgtArt10) : Bool :=
  match abhilfe with
  | .nachbesserungVomVerbraucherGewaehlt => true
  | .nachbesserungNachErsatzverweigerung =>
    match lesart with
    | .wortlautArt10Abs2aObjektiv => true
    | .erwg40Verbraucherwahl => false
  | .keine => false
  | .ersatzlieferungNeuware => false
  | .ersatzlieferungUeberholteWare => false

/-- Art. 10 Abs. 5a: Ist das mitgliedstaatliche Fristmodell (insbesondere eine Abweichung von
    Art. 10 Abs. 2a) unionsrechtskonform?
    * `festeHaftungsfrist h`: zulässig ab `h ≥ 24`; eine Abweichung von Abs. 2a steht Staaten mit
      fester Haftungsfrist nach dem eindeutigen Wortlaut des Abs. 5a *nicht* offen!
    * `keineFesteFristAbs3 abweichung garMon`: bei Abweichung (`true`) zwingend `garMon ≥ 36`.
    * `reineVerjaehrungsfristAbs5 basis abweichung nachbMon`: `basis ≥ 24`, und bei Abweichung
      (`true`) zwingend `nachbMon ≥ 36`. -/
def fristmodellAbs5aUnionsrechtskonform (m : MitgliedstaatFristmodellArt10) : Ergebnis :=
  match m with
  | .festeHaftungsfrist h =>
    if h ≥ 24 then .ja else .nein
  | .keineFesteFristAbs3 weichtAb garMon =>
    if weichtAb then
      if garMon ≥ 36 then .ja else .nein
    else .ja
  | .reineVerjaehrungsfristAbs5 basis weichtAb nachbMon =>
    if basis < 24 then .nein
    else if weichtAb then
      if nachbMon ≥ 36 then .ja else .nein
    else .ja

/-- Art. 10 Abs. 6: Ist eine vertragliche Verkürzung der Haftungs- oder Verjährungsfrist auf
    `vereinbarteMonate` Monate unionsrechtlich zulässig?
    Zulässig nur kumulativ bei: (1) Gebrauchtware, (2) entsprechender mitgliedstaatlicher
    Öffnungsnorm nach Art. 10 Abs. 6 und (3) `vereinbarteMonate ≥ 12` (mindestens ein Jahr). -/
def verkuerzungGebrauchtwarenZulaessig (istGebrauchtware msErlaubtArt10Abs6 : Bool)
    (vereinbarteMonate : Nat) : Ergebnis :=
  if istGebrauchtware && msErlaubtArt10Abs6 && vereinbarteMonate ≥ 12 then .ja else .nein

/-- Art. 10 Abs. 1, 2, 2a, 3, 5a und 6: Unionsrechtliche Mindesthaftungsdauer des Verkäufers in
    Monaten ab Lieferung.
    * `basisMonate`: reguläre Basisfrist (mindestens 24 für Neuwaren, mindestens 12 bei wirksamer
      Gebrauchtwarenverkürzung nach Abs. 6, bzw. `max 24 fortlaufendeDauer` bei fortlaufender
      Bereitstellung digitaler Elemente nach Abs. 2 Satz 2).
    * `vertragsschluss` + `lesartStichtag`: Art. 10 Abs. 2a gilt erst ab dem R2R-Stichtag
      (Art. 21 RL (EU) 2024/1799).
    * `bereitsEinmalVerlaengert`: Art. 10 Abs. 2a greift unionsrechtlich nur *einmal*.
    * Bei `reineVerjaehrungsfristAbs5 _ true _` oder `keineFesteFristAbs3 true _` (zulässige
      Abweichung nach Abs. 5a) verlangt die Richtlinie mindestens `max basisMonate 36` Monate;
      bei `festeHaftungsfrist h` (auch wenn `h = 36`!) greift Abs. 5a *nicht*, sodass sich die
      Frist additiv um 12 Monate (`basisMonate + 12`) verlängert! -/
def mindestHaftungsdauerMonate (lesartStichtag : LesartStichtagR2R)
    (lesartAusloeser : LesartNachbesserungsAusloeserAbs2a)
    (vertragsschluss : DatumZahl)
    (modell : MitgliedstaatFristmodellArt10)
    (basisMonate : Nat)
    (abhilfe : AbhilfeErfolgtArt10)
    (bereitsEinmalVerlaengert : Bool) : Nat :=
  if !r2rAenderungAnwendbar lesartStichtag vertragsschluss then
    basisMonate
  else if !loestNachbesserungsVerlaengerungAus lesartAusloeser abhilfe || bereitsEinmalVerlaengert then
    basisMonate
  else match modell with
    | .festeHaftungsfrist _ => basisMonate + 12
    | .keineFesteFristAbs3 true _ => Nat.max basisMonate 36
    | .keineFesteFristAbs3 false _ => basisMonate + 12
    | .reineVerjaehrungsfristAbs5 _ true _ => Nat.max basisMonate 36
    | .reineVerjaehrungsfristAbs5 _ false _ => basisMonate + 12

/-! ## Art. 10 Abs. 1 Satz 2 (einmalige digitale Elemente) und Art. 10 Abs. 4 (Verjährung neben Abs. 2a) -/

/-- Lesart zu Art. 10 Abs. 1 Satz 2 („Unbeschadet des Artikels 7 Absatz 3 gilt dieser Absatz auch
    für Waren mit digitalen Elementen“) bei einmaliger Bereitstellung digitaler Elemente, wenn der
    vernünftigerweise erwartbare Aktualisierungszeitraum nach Art. 7 Abs. 3 Buchst. a über die
    2-Jahres-Frist hinausgeht:
    * `unbeschadetErstrecktHaftung`: Art. 10 Abs. 1 Satz 2 erstreckt die Haftung für fehlende
      Updates nach Art. 7 Abs. 3 Buchst. a auf den gesamten vernünftigerweise erwartbaren Zeitraum.
    * `strengeZweiJahresGrenze`: Mangels einer Art. 10 Abs. 2 Satz 2 entsprechenden Regelung endet
      die Verkäuferhaftung nach Art. 10 Abs. 1 nach 24 Monaten (zzgl. ggf. 12 Monate nach Abs. 2a). -/
inductive LesartUpdateHaftungEinmalig where
  | unbeschadetErstrecktHaftung
  | strengeZweiJahresGrenze
deriving DecidableEq, Repr

/-- Haftet der Verkäufer nach Art. 10 Abs. 1 Satz 2 i. V. m. Art. 7 Abs. 3 Buchst. a für eine
    Vertragswidrigkeit wegen ausbleibender Aktualisierungen bei einmaliger Bereitstellung digitaler
    Elemente im Monat `monatSeitLieferung`? -/
def haftetFuerUpdateMangelEinmalig (lesart : LesartUpdateHaftungEinmalig)
    (haftungsDauerMonate : Nat) (imErwartbarenUpdateZeitraum : Option Bool)
    (monatSeitLieferung : Nat) : Ergebnis :=
  if monatSeitLieferung ≤ haftungsDauerMonate then
    match imErwartbarenUpdateZeitraum with
    | some true => .ja
    | some false => .nein
    | none => .offen
  else match lesart with
    | .strengeZweiJahresGrenze => .nein
    | .unbeschadetErstrecktHaftung =>
      match imErwartbarenUpdateZeitraum with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Lesart zur fehlenden redaktionellen Folgeanpassung in Art. 10 Abs. 4 (der auch in der
    konsolidierten Fassung `02019L0771-20260731` weiterhin nur auf „die Absätze 1 und 2“ verweist
    und Absatz 2a — anders als Art. 10 Abs. 3 — nicht erwähnt):
    * `wortlautNurAbs1Und2`: Art. 10 Abs. 4 sichert eine zusätzliche nationale Verjährungsfrist
      nach seinem Wortlaut nur für Mängel ab, die innerhalb der Zeiträume der Abs. 1 und 2 offenbar
      werden — nicht für das verlängerte 3. Jahr nach Abs. 2a.
    * `systematischInklAbs2a`: Effektive Richtlinienauslegung (effet utile / ErwG 40 RL (EU)
      2024/1799) erstreckt die Verjährungsabsicherung des Abs. 4 auch auf die 12-Monats-Verlängerung
      des Abs. 2a. -/
inductive LesartVerjaehrungAbs4MitAbs2a where
  | wortlautNurAbs1Und2
  | systematischInklAbs2a
deriving DecidableEq, Repr

/-- Art. 10 Abs. 4: Verlangt das Unionsrecht, dass eine zusätzlich zur Haftungsfrist bestehende
    nationale Verjährungsfrist von `verjaehrungsMonate` Monaten auch einen erst im Monat
    `offenbarMonat` (innerhalb des durch Abs. 2a verlängerten Zeitraums) offenbar gewordenen
    Mangel durchsetzbar hält? -/
def verjaehrungsfristAbs4Ausreichend (lesart : LesartVerjaehrungAbs4MitAbs2a)
    (basisHaftungMonate verlaengerteHaftungMonate verjaehrungsMonate : Nat) : Ergebnis :=
  match lesart with
  | .wortlautNurAbs1Und2 =>
    if verjaehrungsMonate ≥ basisHaftungMonate then .ja else .nein
  | .systematischInklAbs2a =>
    if verjaehrungsMonate ≥ verlaengerteHaftungMonate then .ja else .nein

/-- Art. 10 Abs. 1 und 2: Besteht im Grundsatz zeitlich eine Haftung des Verkäufers für eine im
    Monat `monatSeitLieferung` offenbar gewordene Vertragswidrigkeit?
    * Bei fortlaufender Bereitstellung digitaler Elemente (Art. 10 Abs. 2): Haftung für *jede*
      innerhalb von `max 24 vertraglicheDauer` Monaten (zzgl. ggf. R2R-Verlängerung) eintretende
      oder offenbar werdende Vertragswidrigkeit — sie muss *nicht* schon bei Lieferung bestanden
      haben!
    * Bei sonstigen Mängeln (Art. 10 Abs. 1): Mangel muss bereits bei Lieferung bestanden haben
      (`bestandBeiLieferung`) und innerhalb der maßgeblichen Haftungsdauer offenbar werden. -/
def verkaeuferHaftetZeitlichArt10 (istFortlaufendesDigitalesElement : Bool)
    (bestandBeiLieferung : Option Bool)
    (massgeblicheHaftungsDauerMonate monatSeitLieferung : Nat) : Ergebnis :=
  if monatSeitLieferung > massgeblicheHaftungsDauerMonate then .nein
  else if istFortlaufendesDigitalesElement then .ja
  else match bestandBeiLieferung with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-! ## Art. 11: Beweislastumkehr -/

/-- Mitgliedstaatliche Wahl der Beweislastumkehrfrist nach Art. 11 Abs. 1 und Abs. 2:
    * `einJahrAbs1`: Standardfrist von 12 Monaten ab Lieferung (Art. 11 Abs. 1).
    * `zweiJahreAbs2`: Mitgliedstaatliche Option von 24 Monaten ab Lieferung (Art. 11 Abs. 2). -/
inductive BeweislastOptionArt11 where
  | einJahrAbs1
  | zweiJahreAbs2
deriving DecidableEq, Repr

/-- Dauer der Beweislastumkehr nach Art. 11 Abs. 1 bzw. Abs. 2 in Monaten. -/
def beweislastFristMonateArt11Abs1Und2 (opt : BeweislastOptionArt11) : Nat :=
  match opt with
  | .einJahrAbs1 => 12
  | .zweiJahreAbs2 => 24

/-- Sachverhalt zur Beweislastprüfung nach Art. 11 Abs. 1–3. -/
structure BeweislastLageArt11 where
  /-- Handelt es sich um eine Vertragswidrigkeit eines fortlaufend bereitgestellten digitalen
      Inhalts oder einer fortlaufend bereitgestellten digitalen Dienstleistung (Art. 11 Abs. 3)? -/
  istFortlaufendesDigitalesElement : Bool
  /-- Bei fortlaufender Bereitstellung: vereinbarte Bereitstellungsdauer in Monaten (maßgeblich
      ist nach Art. 11 Abs. 3 der Zeitraum des Art. 10 Abs. 2, also `max 24 dauer`). -/
  vertraglicheBereitstellungMonate : Nat
  /-- Mitgliedstaatliche Option nach Art. 11 Abs. 1 (12 Monate) vs. Abs. 2 (24 Monate). -/
  msOption : BeweislastOptionArt11
  /-- Zeitpunkt (in Monaten seit Lieferung), zu dem die Vertragswidrigkeit offenbar wird. -/
  monatOffenbar : Nat
  /-- Abs. 1: Hat der Verkäufer das Gegenteil bewiesen (Widerlegung)? -/
  gegenteilBewiesen : Bool
  /-- Abs. 1: Ist die Vermutung mit der Art der Waren oder der Art der Vertragswidrigkeit
      unvereinbar (z. B. offenkundige äußere Beschädigung oder verderbliche Ware)? -/
  unvereinbarMitArtDerWareOderMangel : Option Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 1–3: Greift zugunsten des Verbrauchers die Beweislastumkehr (Vermutung des
    Vorliegens bei Lieferung nach Abs. 1–2 bzw. Beweislast des Verkäufers für fortdauernde
    Vertragsmäßigkeit nach Abs. 3)?
    Wichtiger Befund zur R2R-Reform: Weder Art. 11 Abs. 1–2 (höchstens 24 Monate) noch Art. 11
    Abs. 3 (Verweis ausschließlich auf Art. 10 Abs. 2, nicht auf Art. 10 Abs. 2a) erstrecken die
    Beweislastumkehr auf den durch Art. 10 Abs. 2a verlängerten Zeitraum! -/
def beweislastUmkehrGreiftArt11 (b : BeweislastLageArt11) : Ergebnis :=
  if b.istFortlaufendesDigitalesElement then
    let dauerAbs2 := Nat.max 24 b.vertraglicheBereitstellungMonate
    if b.monatOffenbar ≤ dauerAbs2 then .ja else .nein
  else
    let frist := beweislastFristMonateArt11Abs1Und2 b.msOption
    if b.monatOffenbar > frist || b.gegenteilBewiesen then .nein
    else match b.unvereinbarMitArtDerWareOderMangel with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-! ## Art. 12: Optionale Rügeobliegenheit -/

/-- Mitgliedstaatliche Ausgestaltung der Rügeobliegenheit nach Art. 12:
    * `keineRuegeobliegenheit`: Mitgliedstaat hat von Art. 12 keinen Gebrauch gemacht.
    * `ruegefristMonate n`: Mitgliedstaat schreibt Unterrichtung binnen `n` Monaten ab Feststellung
      vor (unionsrechtlich nur zulässig, wenn `n ≥ 2`). -/
inductive RuegeOptionArt12 where
  | keineRuegeobliegenheit
  | ruegefristMonate (monate : Nat)
deriving DecidableEq, Repr

/-- Art. 12: Ist die mitgliedstaatliche Rügeobliegenheit unionsrechtskonform?
    Keine Rügeobliegenheit ist stets zulässig; eine eingeführte Frist muss mindestens 2 Monate ab
    Feststellung betragen. -/
def ruegeRegelArt12Unionsrechtskonform (opt : RuegeOptionArt12) : Ergebnis :=
  match opt with
  | .keineRuegeobliegenheit => .ja
  | .ruegefristMonate m => if m ≥ 2 then .ja else .nein

/-- Art. 12: Wahrung der Rügeobliegenheit durch den Verbraucher (`monateSeitFeststellung`: Zeit
    zwischen Feststellung der Vertragswidrigkeit durch den Verbraucher und Unterrichtung des
    Verkäufers).
    * Ohne nationale Rügeobliegenheit ist die Anzeige stets gewahrt (`.ja`).
    * Bei unionsrechtskonformer Rügefrist `m ≥ 2` ist die Obliegenheit gewahrt, wenn
      `monateSeitFeststellung ≤ m` (`.ja`), andernfalls verletzt (`.nein`).
    * Bei unionsrechtswidrig verkürzter Frist `m < 2` darf die zu kurze Frist nicht entgegengehalten
      werden (`offen`, da mindestens 2 Monate unionsrechtlich garantiert wären). -/
def ruegeObliegenheitGewahrtArt12 (opt : RuegeOptionArt12) (monateSeitFeststellung : Nat) :
    Ergebnis :=
  match opt with
  | .keineRuegeobliegenheit => .ja
  | .ruegefristMonate m =>
    if m < 2 then .offen
    else if monateSeitFeststellung ≤ m then .ja
    else .nein

/-! ## Grenzsätze und universelle Theoreme -/

/-- Beidseitige Grenzen zur R2R-Haftungsverlängerung (Art. 10 Abs. 2a, 3, 5a, 6 und Art. 21 RL (EU)
    2024/1799):
    * Vor dem 31. Juli 2026 (`20260730`) bleibt es bei 24 Monaten; ab dem 31. Juli 2026 (`20260731`)
      verlängert sich die Frist einmalig auf 36 Monate (`24 + 12`), bei zweiter Nachbesserung
      (`bereitsEinmalVerlaengert = true`) bleibt es bei 36 Monaten.
    * Lesartendivergenz bei Nachbesserung nach Ersatzverweigerung: `wortlautArt10Abs2aObjektiv`
      gibt 36 Monate, `erwg40Verbraucherwahl` bleibt bei 24 Monaten.
    * Überholte Ersatzware (Art. 14 Abs. 1 UAbs. 3) löst unter *keiner* Lesart die
      12-Monats-Verlängerung aus (bleibt bei 24 Monaten).
    * Asymmetrie bei Art. 10 Abs. 5a: Ein Mitgliedstaat mit 36-monatiger reiner Verjährungsfrist
      (Abs. 5) darf abweichen und bei 36 Monaten bleiben; ein Mitgliedstaat mit fester 36-monatiger
      Haftungsfrist (Abs. 3) darf nicht abweichen und schuldet `36 + 12 = 48` Monate!
    * Gebrauchtwaren-Untergrenze (Art. 10 Abs. 6): `11` Monate `.nein` vs. `12` Monate `.ja`;
      bei Nachbesserung einer Gebrauchtware mit 12 Monaten Frist → `12 + 12 = 24` Monate. -/
theorem art10_r2r_haftungsverlaengerung_grenzen :
    let fest24 := MitgliedstaatFristmodellArt10.festeHaftungsfrist 24
    let fest36 := MitgliedstaatFristmodellArt10.festeHaftungsfrist 36
    let verj36Abw := MitgliedstaatFristmodellArt10.reineVerjaehrungsfristAbs5 36 true 36
    let verj24Abw := MitgliedstaatFristmodellArt10.reineVerjaehrungsfristAbs5 24 true 35
    -- Zeitliche Grenze R2R (30. 7. 2026 vs. 31. 7. 2026) & Einmaligkeit
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260730
      fest24 24 .nachbesserungVomVerbraucherGewaehlt false = 24 ∧
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260731
      fest24 24 .nachbesserungVomVerbraucherGewaehlt false = 36 ∧
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260731
      fest24 36 .nachbesserungVomVerbraucherGewaehlt true = 36 ∧
    -- Lesartendivergenz: Nachbesserung nach Ersatzverweigerung (Art. 10 Abs. 2a vs. ErwG 40)
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260731
      fest24 24 .nachbesserungNachErsatzverweigerung false = 36 ∧
    mindestHaftungsdauerMonate .art21Operativ .erwg40Verbraucherwahl 20260731
      fest24 24 .nachbesserungNachErsatzverweigerung false = 24 ∧
    -- Überholte Ersatzware (Art. 14 Abs. 1 UAbs. 3) löst keine Verlängerung aus
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260731
      fest24 24 .ersatzlieferungUeberholteWare false = 24 ∧
    mindestHaftungsdauerMonate .art21Operativ .erwg40Verbraucherwahl 20260731
      fest24 24 .ersatzlieferungUeberholteWare false = 24 ∧
    -- Abs. 5a Asymmetrie: 36-Monats-Verjährungsstaat bleibt bei 36; 36-Monats-Haftungsstaat → 48!
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260731
      verj36Abw 36 .nachbesserungVomVerbraucherGewaehlt false = 36 ∧
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260731
      fest36 36 .nachbesserungVomVerbraucherGewaehlt false = 48 ∧
    -- Abs. 5a Mindestdauer-Grenze: 35 Monate `.nein` vs. 36 Monate `.ja`
    fristmodellAbs5aUnionsrechtskonform verj24Abw = .nein ∧
    fristmodellAbs5aUnionsrechtskonform verj36Abw = .ja ∧
    fristmodellAbs5aUnionsrechtskonform (.festeHaftungsfrist 23) = .nein ∧
    fristmodellAbs5aUnionsrechtskonform (.festeHaftungsfrist 24) = .ja ∧
    -- Gebrauchtwaren-Grenze Art. 10 Abs. 6: 11 vs. 12 Monate sowie +12 bei Nachbesserung
    verkuerzungGebrauchtwarenZulaessig true true 11 = .nein ∧
    verkuerzungGebrauchtwarenZulaessig true true 12 = .ja ∧
    verkuerzungGebrauchtwarenZulaessig false true 12 = .nein ∧
    verkuerzungGebrauchtwarenZulaessig true false 12 = .nein ∧
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv 20260731
      fest24 12 .nachbesserungVomVerbraucherGewaehlt false = 24 := by
  decide

/-- Universeller Satz zu Art. 10 Abs. 2a und Art. 14 Abs. 1 UAbs. 3: Die Bereitstellung einer
    überholten Ersatzware auf ausdrücklichen Wunsch des Verbrauchers gilt als Ersatzlieferung und
    löst unabhängig von Lesart, Vertragsschlussdatum und Mitgliedstaatsmodell niemals die
    12-monatige Nachbesserungsverlängerung aus. -/
theorem ueberholte_ersatzware_keine_verlaengerung (ls : LesartStichtagR2R)
    (la : LesartNachbesserungsAusloeserAbs2a) (d : DatumZahl)
    (m : MitgliedstaatFristmodellArt10) (b : Nat) (bereits : Bool) :
    mindestHaftungsdauerMonate ls la d m b .ersatzlieferungUeberholteWare bereits = b := by
  simp [mindestHaftungsdauerMonate, loestNachbesserungsVerlaengerungAus]

/-- Universeller Satz zur Einmaligkeit von Art. 10 Abs. 2a: Nach bereits erfolgter einmaliger
    Verlängerung (`bereitsEinmalVerlaengert = true`) bleibt die unionsrechtliche Mindestdauer bei
    weiterer Nachbesserung unverändert. -/
theorem art10_2a_einmaligkeit_universell (ls : LesartStichtagR2R)
    (la : LesartNachbesserungsAusloeserAbs2a) (d : DatumZahl)
    (m : MitgliedstaatFristmodellArt10) (b : Nat) (a : AbhilfeErfolgtArt10) :
    mindestHaftungsdauerMonate ls la d m b a true = b := by
  simp [mindestHaftungsdauerMonate]

/-- Universeller Satz zu Art. 10 Abs. 2a bei festen Haftungsfristen (Art. 10 Abs. 1–3): Ab dem
    31. Juli 2026 verlängert sich jede feste Haftungsfrist `b` bei vom Verbraucher gewählter
    erstmaliger Nachbesserung stets additiv auf `b + 12` Monate — unabhängig davon, ob der
    Mitgliedstaat bereits eine längere feste Frist nach Abs. 3 (z. B. 36 oder 60 Monate) vorsieht. -/
theorem art10_2a_feste_frist_immer_additiv (h b : Nat) (la : LesartNachbesserungsAusloeserAbs2a)
    (d : DatumZahl) (hd : d ≥ stichtagR2RAenderung) :
    mindestHaftungsdauerMonate .art21Operativ la d (.festeHaftungsfrist h) b
      .nachbesserungVomVerbraucherGewaehlt false = b + 12 := by
  simp [mindestHaftungsdauerMonate, r2rAenderungAnwendbar, loestNachbesserungsVerlaengerungAus, hd]

/-- Beidseitige Grenzen und Lesartendivergenzen zu Art. 10 Abs. 1 Satz 2 (einmalige digitale
    Elemente > 24 Monate) sowie zur fehlenden Folgeanpassung in Art. 10 Abs. 4 (Verjährungsfrist
    von 24 Monaten neben 36-monatiger verlängerter Haftungsfrist). -/
theorem art10_abs1_updates_und_abs4_luecke :
    -- Einmalige digitale Elemente im Monat 30 (innerhalb erwartbarer 36-Monats-Update-Dauer):
    -- Lesartendivergenz zwischen `unbeschadetErstrecktHaftung` (`.ja`) und `strengeZweiJahresGrenze` (`.nein`)
    haftetFuerUpdateMangelEinmalig .unbeschadetErstrecktHaftung 24 (some true) 24 = .ja ∧
    haftetFuerUpdateMangelEinmalig .strengeZweiJahresGrenze 24 (some true) 24 = .ja ∧
    haftetFuerUpdateMangelEinmalig .unbeschadetErstrecktHaftung 24 (some true) 25 = .ja ∧
    haftetFuerUpdateMangelEinmalig .strengeZweiJahresGrenze 24 (some true) 25 = .nein ∧
    haftetFuerUpdateMangelEinmalig .unbeschadetErstrecktHaftung 24 none 30 = .offen ∧
    -- Art. 10 Abs. 4 ohne Verweis auf Abs. 2a: Eine 24-Monats-Verjährungsfrist genügt dem Wortlaut
    -- nach (`wortlautNurAbs1Und2 = .ja`), verfehlt aber die 36-Monats-Verlängerung (`systematischInklAbs2a = .nein`)
    verjaehrungsfristAbs4Ausreichend .wortlautNurAbs1Und2 24 36 24 = .ja ∧
    verjaehrungsfristAbs4Ausreichend .systematischInklAbs2a 24 36 24 = .nein ∧
    verjaehrungsfristAbs4Ausreichend .systematischInklAbs2a 24 36 35 = .nein ∧
    verjaehrungsfristAbs4Ausreichend .systematischInklAbs2a 24 36 36 = .ja ∧
    -- Art. 10 Abs. 2: Fortlaufende digitale Elemente haften auch ohne Vorliegen bei Lieferung!
    verkaeuferHaftetZeitlichArt10 true (some false) 48 36 = .ja ∧
    verkaeuferHaftetZeitlichArt10 true (some false) 48 48 = .ja ∧
    verkaeuferHaftetZeitlichArt10 true (some false) 48 49 = .nein ∧
    verkaeuferHaftetZeitlichArt10 false (some false) 24 12 = .nein ∧
    verkaeuferHaftetZeitlichArt10 false (some true) 24 24 = .ja ∧
    verkaeuferHaftetZeitlichArt10 false (some true) 24 25 = .nein := by
  decide

/-- Beidseitige Grenzen zur Beweislastumkehr (Art. 11 Abs. 1–3) und zur Rügeobliegenheit (Art. 12):
    * Art. 11 Abs. 1: Monat `12` `.ja` vs. Monat `13` `.nein`.
    * Art. 11 Abs. 2 (MS-Option): Monat `24` `.ja` vs. Monat `25` `.nein` — selbst bei
      36-monatiger R2R-Verlängerung nach Art. 10 Abs. 2a endet die Beweislastumkehr spätestens
      nach 24 Monaten!
    * Art. 11 Abs. 3 (fortlaufende digitale Elemente, z. B. 48-Monats-Vertrag): Monat `48` `.ja`
      vs. Monat `49` `.nein`; bei 12-Monats-Vertrag greift die 24-Monats-Mindestdauer (`24` `.ja`
      vs. `25` `.nein`).
    * Art. 12 (Rügeobliegenheit): nationale Frist `1` Monat unzulässig (`.nein`) vs. `2` Monate
      zulässig (`.ja`); Anzeige nach `2` Monaten gewahrt (`.ja`) vs. `3` Monaten verspätet (`.nein`);
      ohne nationale Rügeobliegenheit auch nach `12` Monaten gewahrt (`.ja`). -/
theorem art11_beweislast_und_art12_ruege_grenzen :
    -- Art. 11 Abs. 1 (1 Jahr)
    beweislastUmkehrGreiftArt11 ⟨false, 0, .einJahrAbs1, 12, false, some false⟩ = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨false, 0, .einJahrAbs1, 13, false, some false⟩ = .nein ∧
    beweislastUmkehrGreiftArt11 ⟨false, 0, .einJahrAbs1, 6, true, some false⟩ = .nein ∧
    beweislastUmkehrGreiftArt11 ⟨false, 0, .einJahrAbs1, 6, false, some true⟩ = .nein ∧
    beweislastUmkehrGreiftArt11 ⟨false, 0, .einJahrAbs1, 6, false, none⟩ = .offen ∧
    -- Art. 11 Abs. 2 (2 Jahre MS-Option): endet bei Monat 24, greift im R2R-Jahr 3 (Monat 25) nicht!
    beweislastUmkehrGreiftArt11 ⟨false, 0, .zweiJahreAbs2, 24, false, some false⟩ = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨false, 0, .zweiJahreAbs2, 25, false, some false⟩ = .nein ∧
    -- Art. 11 Abs. 3 (fortlaufende digitale Elemente)
    beweislastUmkehrGreiftArt11 ⟨true, 48, .einJahrAbs1, 48, false, some false⟩ = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨true, 48, .einJahrAbs1, 49, false, some false⟩ = .nein ∧
    beweislastUmkehrGreiftArt11 ⟨true, 12, .einJahrAbs1, 24, false, some false⟩ = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨true, 12, .einJahrAbs1, 25, false, some false⟩ = .nein ∧
    -- Art. 12 (Rügeobliegenheit)
    ruegeRegelArt12Unionsrechtskonform .keineRuegeobliegenheit = .ja ∧
    ruegeRegelArt12Unionsrechtskonform (.ruegefristMonate 1) = .nein ∧
    ruegeRegelArt12Unionsrechtskonform (.ruegefristMonate 2) = .ja ∧
    ruegeObliegenheitGewahrtArt12 (.ruegefristMonate 2) 2 = .ja ∧
    ruegeObliegenheitGewahrtArt12 (.ruegefristMonate 2) 3 = .nein ∧
    ruegeObliegenheitGewahrtArt12 .keineRuegeobliegenheit 12 = .ja ∧
    ruegeObliegenheitGewahrtArt12 (.ruegefristMonate 1) 2 = .offen := by
  decide

/-- Universeller Satz zum Beweislastbruch im verlängerten R2R-Haftungsjahr (Art. 10 Abs. 2a vs.
    Art. 11 Abs. 1–2): Für physische Waren (und einmalig bereitgestellte digitale Elemente) greift
    die Beweislastumkehr des Art. 11 ab Monat 25 (`monatOffenbar > 24`) unabhängig von der
    mitgliedstaatlichen Option nach Art. 11 Abs. 2 niemals — auch nicht während der 12-monatigen
    Haftungsverlängerung nach Art. 10 Abs. 2a. -/
theorem art11_keine_beweislastumkehr_im_verlaengerten_r2r_jahr (opt : BeweislastOptionArt11)
    (monat : Nat) (gegenteil : Bool) (unvereinbar : Option Bool) (h : monat > 24) :
    beweislastUmkehrGreiftArt11 ⟨false, 0, opt, monat, gegenteil, unvereinbar⟩ = .nein := by
  cases opt with
  | einJahrAbs1 =>
    have h12 : monat > 12 := Nat.lt_trans (by decide : 12 < 24) h
    simp [beweislastUmkehrGreiftArt11, beweislastFristMonateArt11Abs1Und2, h12]
  | zweiJahreAbs2 =>
    simp [beweislastUmkehrGreiftArt11, beweislastFristMonateArt11Abs1Und2, h]

end EuLawLean.Warenkauf
