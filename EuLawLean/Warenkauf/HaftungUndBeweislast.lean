import EuLawLean.Warenkauf.GeltungUndVertragsmaessigkeit
import EuLawLean.RechtAufReparatur.Reparaturpflicht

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
  Waren mit digitalen Elementen „Unbeschadet des Artikels 7 Absatz 3“ — zusammen mit Art. 7 Abs. 3
  Buchst. a greift die Haftung für unterlassene Aktualisierungen bei einmaliger Bereitstellung
  während des gesamten vernünftigerweise erwartbaren Aktualisierungszeitraums, auch über 24 Monate
  hinaus (konsistent zu Art. 11 Abs. 2 Digitale-Inhalte-RL (EU) 2019/770).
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
  - Abs. 3: mitgliedstaatliche Befugnis zu längeren Fristen als in Abs. 1, 2 **und 2a** vorgesehen;
  - Abs. 4: zusätzliche nationale Verjährungsfrist neben der Haftungsfrist (einschließlich
    Dokumentation und Lesartenmodellierung der fehlenden redaktionellen Ergänzung um „Absatz 2a“
    in Art. 10 Abs. 4 gegenüber Art. 10 Abs. 3);
  - Abs. 5: reine nationale Verjährungsfrist statt gesonderter Haftungsfrist (einschließlich der
    entsprechenden fehlenden redaktionellen Ergänzung um „Absatz 2a“ in Art. 10 Abs. 5 Satz 2 bei
    Verzicht auf die Abweichung nach Abs. 5a);
  - Abs. 5a: Abweichungsmöglichkeit von Abs. 2a ausschließlich für Mitgliedstaaten ohne feste
    Haftungsfrist (Abs. 3) oder mit reiner Verjährungsfrist (Abs. 5), sofern im Falle einer
    Nachbesserung mindestens drei Jahre (36 Monate) gewährleistet sind (während Mitgliedstaaten
    mit fester längerer Haftungsfrist nach Abs. 3 — z. B. 36 Monate — von Abs. 5a nicht erfasst
    werden und die 12-Monats-Verlängerung additiv gewähren müssen; formell als Brückensatz
    abgeglichen mit `EuLawLean.RechtAufReparatur.Reparaturpflicht`).
* Art. 10 Abs. 6: optionale mitgliedstaatliche Zulassung kürzerer vertraglicher Haftungs- oder
  Verjährungsfristen bei Gebrauchtwaren bis zu einer absoluten Untergrenze von 1 Jahr (12 Monaten).
* Art. 11 Abs. 1–3: Beweislastumkehr zugunsten des Verbrauchers innerhalb von 1 Jahr (12 Monaten) ab
  Lieferung (Abs. 1, vorbehaltlich Gegenbeweis oder Unvereinbarkeit mit Art der Ware oder des
  Mangels), mitgliedstaatliche Option auf 2 Jahre (24 Monate, Abs. 2 — beide starren Fristen waren
  nie an die Haftungsdauer gekoppelt) sowie Beweislast des Verkäufers während des gesamten
  Art.-10-Abs.-2-Zeitraums bei fortlaufender Bereitstellung digitaler Elemente (Abs. 3) —
  einschließlich des formellen Nachweises der fehlenden R2R-Folgeanpassung in **Art. 11 Abs. 3**
  (Verweis nur auf Art. 10 Abs. 2, ohne Erstreckung auf das durch Art. 10 Abs. 2a verlängerte Jahr).
* Art. 12: mitgliedstaatliche Option einer Rügeobliegenheit des Verbrauchers von mindestens zwei
  Monaten ab Feststellung der Vertragswidrigkeit.

Lesarten:
* `LesartNachbesserungsAusloeserAbs2a`: objektiver Wortlaut des Art. 10 Abs. 2a („Erfolgt gemäß
  Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe“) vs. ErwG 40 RL (EU) 2024/1799 („sofern der
  Verbraucher die Reparatur als Abhilfe ... wählt“).
* `LesartVerjaehrungMitAbs2a`: fehlende redaktionelle Folgeanpassung in Art. 10 Abs. 4 und Art. 10
  Abs. 5 Satz 2 („gemäß den Absätzen 1 und 2“ ohne Nennung von Abs. 2a, im Gegensatz zur
  R2R-Erweiterung des Art. 10 Abs. 3) — wortlautstrenge vs. systematisch-erweiternde Auslegung.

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

/-! ## Art. 10 Abs. 1 Satz 2 (einmalige digitale Elemente) und Art. 10 Abs. 3–5 (Verjährung neben Abs. 2a) -/

/-- Art. 10 Abs. 1 Satz 2 („Unbeschadet des Artikels 7 Absatz 3 gilt dieser Absatz auch für Waren
    mit digitalen Elementen“) i. V. m. Art. 7 Abs. 3 Buchst. a: Haftet der Verkäufer für eine
    Vertragswidrigkeit wegen ausbleibender erforderlicher Aktualisierungen bei einmaliger
    Bereitstellung digitaler Elemente im Monat `monatSeitLieferung`?
    Wegen des ausdrücklichen Vorbehalts „Unbeschadet des Artikels 7 Absatz 3“ greift die
    Update-Haftung bei einmaliger Bereitstellung während des gesamten vernünftigerweise erwartbaren
    Aktualisierungszeitraums nach Art. 7 Abs. 3 Buchst. a — auch über 24 Monate hinaus (konsistent
    zu Art. 11 Abs. 2 Digitale-Inhalte-RL (EU) 2019/770). -/
def haftetFuerUpdateMangelEinmalig (imErwartbarenUpdateZeitraum : Option Bool)
    (_monatSeitLieferung : Nat) : Ergebnis :=
  match imErwartbarenUpdateZeitraum with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Normverweis-Inventar zu Art. 10 Abs. 3, Abs. 4 und Abs. 5 Satz 2 in der konsolidierten Fassung
    `02019L0771-20260731` nach Inkrafttreten des Art. 16 Nr. 2 RL (EU) 2024/1799: Während Abs. 3
    ausdrücklich um „und 2a“ erweitert wurde, verweisen sowohl Abs. 4 als auch Abs. 5 Satz 2
    weiterhin nur auf „die Absätze 1 und 2“. -/
inductive AbsatzVerweisArt10 where
  | abs3_laengereFristen
  | abs4_zusaetzlicheVerjaehrung
  | abs5_satz2_reineVerjaehrung
deriving DecidableEq, Repr

/-- Erwähnt der jeweilige Absatz des Art. 10 (Fassung `02019L0771-20260731`) die durch die R2R-RL
    eingefügte 12-Monats-Verlängerung des Art. 10 Abs. 2a ausdrücklich im Normtext? -/
def verweistAusdruecklichAufAbs2a (a : AbsatzVerweisArt10) : Bool :=
  match a with
  | .abs3_laengereFristen => true
  | .abs4_zusaetzlicheVerjaehrung => false
  | .abs5_satz2_reineVerjaehrung => false

/-- Lesart zur fehlenden redaktionellen Folgeanpassung in Art. 10 Abs. 4 und Art. 10 Abs. 5 Satz 2
    (beide Vorschriften verweisen auch in der konsolidierten Fassung `02019L0771-20260731`
    weiterhin nur auf „die Absätze 1 und 2“ und erwähnen Absatz 2a — anders als Art. 10 Abs. 3 —
    nicht):
    * `wortlautNurAbs1Und2`: Dem reinen Wortlaut von Abs. 4 bzw. Abs. 5 Satz 2 nach genügt eine
      nationale Verjährungsfrist, wenn sie Mängel aus den Zeiträumen der Abs. 1 und 2 erfasst —
      ohne Absicherung des durch Abs. 2a verlängerten Zeitraums.
    * `systematischInklAbs2a`: Effektive Richtlinienauslegung (effet utile / Art. 10 Abs. 2a, 3
      und 5a sowie ErwG 40 RL (EU) 2024/1799) erstreckt die Verjährungsabsicherung des Abs. 4 und
      des Abs. 5 Satz 2 auch auf die 12-Monats-Verlängerung des Abs. 2a. -/
inductive LesartVerjaehrungMitAbs2a where
  | wortlautNurAbs1Und2
  | systematischInklAbs2a
deriving DecidableEq, Repr

/-- Art. 10 Abs. 4: Verlangt das Unionsrecht, dass eine zusätzlich zur Haftungsfrist bestehende
    nationale Verjährungsfrist von `verjaehrungsMonate` Monaten auch einen innerhalb des durch
    Abs. 2a verlängerten Zeitraums offenbar gewordenen Mangel durchsetzbar hält? -/
def verjaehrungsfristAbs4Ausreichend (lesart : LesartVerjaehrungMitAbs2a)
    (basisHaftungMonate verlaengerteHaftungMonate verjaehrungsMonate : Nat) : Ergebnis :=
  match lesart with
  | .wortlautNurAbs1Und2 =>
    if verjaehrungsMonate ≥ basisHaftungMonate then .ja else .nein
  | .systematischInklAbs2a =>
    if verjaehrungsMonate ≥ verlaengerteHaftungMonate then .ja else .nein

/-- Art. 10 Abs. 5 Satz 2 i. V. m. Abs. 5a: Genügt eine reine nationale Verjährungsfrist von
    `verjaehrungsMonate` Monaten im Nachbesserungsfall den Vorgaben des Unionsrechts?
    * Macht der Mitgliedstaat von der Abweichungsklausel des Art. 10 Abs. 5a Gebrauch
      (`weichtNachAbs5aAb = true`), greift unmittelbar die klare Untergrenze des Abs. 5a
      (`verjaehrungsMonate ≥ Nat.max basisHaftungMonate 36`), unabhängig von der Lesart des Abs. 5
      Satz 2.
    * Verzichtet der Mitgliedstaat auf Abs. 5a (`weichtNachAbs5aAb = false`), entsteht wegen des
      unveränderten Verweises „gemäß den Absätzen 1 und 2“ in Art. 10 Abs. 5 Satz 2 dieselbe
      Wortlaut- vs. Systematik-Spannung wie in Art. 10 Abs. 4 (`wortlautNurAbs1Und2` vs.
      `systematischInklAbs2a`). -/
def verjaehrungsfristAbs5Satz2Ausreichend (lesart : LesartVerjaehrungMitAbs2a)
    (weichtNachAbs5aAb : Bool)
    (basisHaftungMonate verlaengerteHaftungMonate verjaehrungsMonate : Nat) : Ergebnis :=
  if weichtNachAbs5aAb then
    if verjaehrungsMonate ≥ Nat.max basisHaftungMonate 36 then .ja else .nein
  else match lesart with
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
    Wichtiger Befund zur R2R-Reform: Während die starren Vermutungsfristen des Art. 11 Abs. 1
    (12 Monate) und Abs. 2 (24 Monate) nie an die Haftungsdauer gekoppelt waren, verweist
    **Art. 11 Abs. 3** für fortlaufend bereitgestellte digitale Elemente ausdrücklich auf den
    Haftungszeitraum des Art. 10 Abs. 2 — wurde durch die R2R-RL jedoch *nicht* um Art. 10 Abs. 2a
    ergänzt, sodass die Verkäuferbeweislast nach Art. 11 Abs. 3 im durch Art. 10 Abs. 2a
    verlängerten Zeitraum entfällt! -/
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

/-- Rechtsaktübergreifender Brückensatz zur Konsistenz mit `EuLawLean.RechtAufReparatur.Reparaturpflicht`
    (Art. 16 Nr. 2 RL (EU) 2024/1799 ↔ Art. 10 Abs. 2a, 3 und 5a RL (EU) 2019/771):
    Für alle Vertragsschlussdaten `d`, Basisfristen `b`, Wiederholungszustände `bereits` und
    Abweichungsflags `weichtAb` liefern `mindestHaftungsdauerMonate` (unter der verbindlichen
    Art.-21- und Art.-10-Abs.-2a-Wortlautlesart) und `RechtAufReparatur.haftungsDauerMonate` in
    allen drei mitgliedstaatlichen Fristensystemen (feste Haftungsfrist, keine feste Frist nach
    Abs. 3, reine Verjährungsfrist nach Abs. 5) sowie ohne Nachbesserung exakt denselben Wert. -/
theorem art10_konsistenz_mit_r2r_reparaturpflicht (d : DatumZahl) (h b garMon nachbMon : Nat)
    (bereits weichtAb : Bool) :
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv d
      (.festeHaftungsfrist h) b .nachbesserungVomVerbraucherGewaehlt bereits =
      RechtAufReparatur.haftungsDauerMonate d .festeHaftungsfrist b true bereits weichtAb ∧
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv d
      (.keineFesteFristAbs3 weichtAb garMon) b .nachbesserungVomVerbraucherGewaehlt bereits =
      RechtAufReparatur.haftungsDauerMonate d .keineFesteHaftungsfristAbs3 b true bereits weichtAb ∧
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv d
      (.reineVerjaehrungsfristAbs5 h weichtAb nachbMon) b .nachbesserungVomVerbraucherGewaehlt bereits =
      RechtAufReparatur.haftungsDauerMonate d .reineVerjaehrungsfristAbs5 b true bereits weichtAb ∧
    mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv d
      (.festeHaftungsfrist h) b .keine bereits =
      RechtAufReparatur.haftungsDauerMonate d .festeHaftungsfrist b false bereits weichtAb := by
  by_cases hlt : d < 20260731
  · have hge : ¬ d ≥ stichtagR2RAenderung := Nat.not_le.mpr hlt
    simp [mindestHaftungsdauerMonate, RechtAufReparatur.haftungsDauerMonate,
      r2rAenderungAnwendbar, hlt, hge]
  · have hge : d ≥ stichtagR2RAenderung := Nat.le_of_not_lt hlt
    cases bereits <;> cases weichtAb <;>
      simp [mindestHaftungsdauerMonate, RechtAufReparatur.haftungsDauerMonate,
        RechtAufReparatur.abs5aAbweichungZulaessig, r2rAenderungAnwendbar,
        loestNachbesserungsVerlaengerungAus, hlt, hge]

/-- Universeller Satz zu Art. 10 Abs. 1 Satz 2 („Unbeschadet des Artikels 7 Absatz 3“) i. V. m.
    Art. 7 Abs. 3 Buchst. a: Bei einmaliger Bereitstellung digitaler Elemente greift die
    Update-Haftung während des gesamten vernünftigerweise erwartbaren Zeitraums für jeden beliebigen
    Monat `monat` — auch über die 24-Monats-Frist des Art. 10 Abs. 1 Satz 1 hinaus. -/
theorem art10_1_satz2_update_haftung_ueber_24_monate (monat : Nat) :
    haftetFuerUpdateMangelEinmalig (some true) monat = .ja :=
  rfl

/-- Universeller Satz zur R2R-Folgeanpassungs-Asymmetrie zwischen Art. 10 Abs. 3 (um Abs. 2a
    ergänzt) und Art. 10 Abs. 4 sowie Art. 10 Abs. 5 Satz 2 (weiterhin nur Verweis auf Abs. 1 und
    Abs. 2): Liegt eine nationale Verjährungsfrist zwischen Basisfrist und verlängerter Frist
    (`basis ≤ verjaehrung < verlaengert`), so fallen Wortlaut- und Systematiklesart sowohl in
    Art. 10 Abs. 4 als auch in Art. 10 Abs. 5 Satz 2 (ohne Abs.-5a-Abweichung) auseinander. -/
theorem art10_abs4_und_abs5_satz2_divergenz_zu_abs2a (basis verlaengert verjaehrung : Nat)
    (h1 : basis ≤ verjaehrung) (h2 : verjaehrung < verlaengert) :
    verweistAusdruecklichAufAbs2a .abs3_laengereFristen = true ∧
    verweistAusdruecklichAufAbs2a .abs4_zusaetzlicheVerjaehrung = false ∧
    verweistAusdruecklichAufAbs2a .abs5_satz2_reineVerjaehrung = false ∧
    verjaehrungsfristAbs4Ausreichend .wortlautNurAbs1Und2 basis verlaengert verjaehrung = .ja ∧
    verjaehrungsfristAbs4Ausreichend .systematischInklAbs2a basis verlaengert verjaehrung = .nein ∧
    verjaehrungsfristAbs5Satz2Ausreichend .wortlautNurAbs1Und2 false basis verlaengert verjaehrung = .ja ∧
    verjaehrungsfristAbs5Satz2Ausreichend .systematischInklAbs2a false basis verlaengert verjaehrung = .nein := by
  have hnotge : ¬ verjaehrung ≥ verlaengert := Nat.not_le.mpr h2
  simp [verweistAusdruecklichAufAbs2a, verjaehrungsfristAbs4Ausreichend,
    verjaehrungsfristAbs5Satz2Ausreichend, h1, hnotge]

/-- Beidseitige Grenzen zu Art. 10 Abs. 1 Satz 2 (Update-Haftung bei einmaliger Bereitstellung auch
    über 24 Monate hinaus), zur R2R-Asymmetrie in Art. 10 Abs. 3 vs. Abs. 4 und Abs. 5 Satz 2
    sowie zu Art. 10 Abs. 2 (fortlaufende digitale Elemente). -/
theorem art10_abs1_updates_und_abs4_luecke :
    -- Art. 10 Abs. 1 Satz 2 i. V. m. Art. 7 Abs. 3 Buchst. a: Update-Haftung bei einmaliger
    -- Bereitstellung in den Monaten 24, 25 und 30 (innerhalb vs. außerhalb des erwartbaren Zeitraums)
    haftetFuerUpdateMangelEinmalig (some true) 24 = .ja ∧
    haftetFuerUpdateMangelEinmalig (some true) 25 = .ja ∧
    haftetFuerUpdateMangelEinmalig (some true) 30 = .ja ∧
    haftetFuerUpdateMangelEinmalig (some false) 30 = .nein ∧
    haftetFuerUpdateMangelEinmalig none 30 = .offen ∧
    -- Asymmetrie Art. 10 Abs. 3 (nennt Abs. 2a) vs. Abs. 4 und Abs. 5 Satz 2 (nur Abs. 1 und 2)
    verweistAusdruecklichAufAbs2a .abs3_laengereFristen = true ∧
    verweistAusdruecklichAufAbs2a .abs4_zusaetzlicheVerjaehrung = false ∧
    verweistAusdruecklichAufAbs2a .abs5_satz2_reineVerjaehrung = false ∧
    -- Art. 10 Abs. 4 ohne Verweis auf Abs. 2a: 24-Monats-Verjährungsfrist genügt dem Wortlaut nach
    -- (`wortlautNurAbs1Und2 = .ja`), verfehlt aber die 36-Monats-Verlängerung (`systematischInklAbs2a = .nein`)
    verjaehrungsfristAbs4Ausreichend .wortlautNurAbs1Und2 24 36 24 = .ja ∧
    verjaehrungsfristAbs4Ausreichend .systematischInklAbs2a 24 36 24 = .nein ∧
    verjaehrungsfristAbs4Ausreichend .systematischInklAbs2a 24 36 35 = .nein ∧
    verjaehrungsfristAbs4Ausreichend .systematischInklAbs2a 24 36 36 = .ja ∧
    -- Art. 10 Abs. 5 Satz 2 (ohne Abs.-5a-Abweichung) zeigt dieselbe Divergenz; bei Abs.-5a-Abweichung
    -- gilt unmittelbar die 36-Monats-Untergrenze unter beiden Lesarten
    verjaehrungsfristAbs5Satz2Ausreichend .wortlautNurAbs1Und2 false 24 36 24 = .ja ∧
    verjaehrungsfristAbs5Satz2Ausreichend .systematischInklAbs2a false 24 36 24 = .nein ∧
    verjaehrungsfristAbs5Satz2Ausreichend .wortlautNurAbs1Und2 true 24 36 35 = .nein ∧
    verjaehrungsfristAbs5Satz2Ausreichend .wortlautNurAbs1Und2 true 24 36 36 = .ja ∧
    verjaehrungsfristAbs5Satz2Ausreichend .systematischInklAbs2a true 24 36 35 = .nein ∧
    verjaehrungsfristAbs5Satz2Ausreichend .systematischInklAbs2a true 24 36 36 = .ja ∧
    -- Art. 10 Abs. 2: Fortlaufende digitale Elemente haften auch ohne Vorliegen bei Lieferung!
    verkaeuferHaftetZeitlichArt10 true (some false) 48 36 = .ja ∧
    verkaeuferHaftetZeitlichArt10 true (some false) 48 48 = .ja ∧
    verkaeuferHaftetZeitlichArt10 true (some false) 48 49 = .nein ∧
    verkaeuferHaftetZeitlichArt10 false (some false) 24 12 = .nein ∧
    verkaeuferHaftetZeitlichArt10 false (some true) 24 24 = .ja ∧
    verkaeuferHaftetZeitlichArt10 false (some true) 24 25 = .nein := by
  decide

/-- Beidseitige Grenzen zur Beweislastumkehr (Art. 11 Abs. 1–3) und zur Rügeobliegenheit (Art. 12):
    * Art. 11 Abs. 1 (starre 1-Jahres-Vermutungsfrist): Monat `12` `.ja` vs. Monat `13` `.nein`.
    * Art. 11 Abs. 2 (starre 2-Jahres-MS-Option, nie an die Haftungsdauer gekoppelt): Monat `24`
      `.ja` vs. Monat `25` `.nein`.
    * Art. 11 Abs. 3 (fortlaufende digitale Elemente, verweist auf Art. 10 Abs. 2 ohne Abs. 2a):
      - bei 48-Monats-Vertrag: Monat `48` `.ja` vs. Monat `49` `.nein` (im R2R-Verlängerungsjahr
        49–60 greift Art. 11 Abs. 3 nicht mehr);
      - bei 24-Monats-Vertrag (oder 12-Monats-Vertrag mit 24-Monats-Mindestdauer): Monat `24` `.ja`
        vs. Monat `25` `.nein` (im R2R-Verlängerungsjahr 25–36 greift Art. 11 Abs. 3 nicht!).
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
    -- Art. 11 Abs. 2 (starre 2-Jahres-MS-Option)
    beweislastUmkehrGreiftArt11 ⟨false, 0, .zweiJahreAbs2, 24, false, some false⟩ = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨false, 0, .zweiJahreAbs2, 25, false, some false⟩ = .nein ∧
    -- Art. 11 Abs. 3 (fortlaufende digitale Elemente — gekoppelt nur an Art. 10 Abs. 2, ohne Abs. 2a!)
    beweislastUmkehrGreiftArt11 ⟨true, 48, .einJahrAbs1, 48, false, some false⟩ = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨true, 48, .einJahrAbs1, 49, false, some false⟩ = .nein ∧
    beweislastUmkehrGreiftArt11 ⟨true, 24, .zweiJahreAbs2, 24, false, some false⟩ = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨true, 24, .zweiJahreAbs2, 25, false, some false⟩ = .nein ∧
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

/-- Universeller Satz zur fehlenden R2R-Folgeanpassung in **Art. 11 Abs. 3** (fortlaufende
    Bereitstellung digitaler Elemente): Während die starren Vermutungsfristen des Art. 11 Abs. 1
    (12 Monate) und Abs. 2 (24 Monate) nie an die Haftungsdauer gekoppelt waren, knüpft Art. 11
    Abs. 3 die Verkäuferbeweislast ausdrücklich an den Zeitraum des Art. 10 Abs. 2
    (`max 24 vertragsDauer`). Weil die R2R-RL Art. 11 Abs. 3 nicht um Art. 10 Abs. 2a ergänzt hat,
    entfällt die Beweislast des Verkäufers im gesamten durch Art. 10 Abs. 2a verlängerten Jahr
    (`max 24 vertragsDauer < monat ≤ max 24 vertragsDauer + 12`), obwohl der Verkäufer nach Art. 10
    Abs. 2 i. V. m. Abs. 2a zeitlich weiterhin haftet! -/
theorem art11_keine_beweislastumkehr_im_verlaengerten_r2r_jahr (vertragsDauer monat h : Nat)
    (d : DatumZahl) (opt : BeweislastOptionArt11) (gegenteil : Bool) (unvereinbar : Option Bool)
    (hd : d ≥ stichtagR2RAenderung)
    (hNachAbs2 : monat > Nat.max 24 vertragsDauer)
    (hInAbs2a : monat ≤ Nat.max 24 vertragsDauer + 12) :
    let verlaengerteDauer :=
      mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv d
        (.festeHaftungsfrist h) (Nat.max 24 vertragsDauer) .nachbesserungVomVerbraucherGewaehlt false
    verkaeuferHaftetZeitlichArt10 true (some false) verlaengerteDauer monat = .ja ∧
    beweislastUmkehrGreiftArt11 ⟨true, vertragsDauer, opt, monat, gegenteil, unvereinbar⟩ = .nein := by
  have hVerl :
      mindestHaftungsdauerMonate .art21Operativ .wortlautArt10Abs2aObjektiv d
        (.festeHaftungsfrist h) (Nat.max 24 vertragsDauer) .nachbesserungVomVerbraucherGewaehlt false =
        Nat.max 24 vertragsDauer + 12 := by
    simp [mindestHaftungsdauerMonate, r2rAenderungAnwendbar, loestNachbesserungsVerlaengerungAus, hd]
  have hNotGt : ¬ monat > Nat.max 24 vertragsDauer + 12 := Nat.not_lt.mpr hInAbs2a
  have hNotLe : ¬ monat ≤ Nat.max 24 vertragsDauer := Nat.not_le.mpr hNachAbs2
  constructor
  · simp [hVerl, verkaeuferHaftetZeitlichArt10, hNotGt]
  · simp [beweislastUmkehrGreiftArt11, hNotLe]

end EuLawLean.Warenkauf
