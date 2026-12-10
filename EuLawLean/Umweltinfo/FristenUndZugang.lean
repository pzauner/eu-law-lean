import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Umweltinfo.BegriffeUndStellen

/-!
# Umweltinformations-RL (RL 2003/4/EG): Zugangsrecht, Fristen und Formate (Art. 3)

Fassung: Amtsblatt der Europäischen Union Nr. L 041 vom 14. 2. 2003, S. 26–32 (`32003L0004`).

Richtliniencharakter (Art. 3 Abs. 1 und 5 i. V. m. Art. 10 und Art. 13):
Art. 3 verpflichtet die Mitgliedstaaten, das voraussetzungslose Zugangsrecht, die
Antwortfristen, die Formatwahl und die praktischen Vorkehrungen im nationalen Recht zu
gewährleisten (Umsetzungsfrist: 14. Februar 2005). Das Modell bildet den Umsetzungsstand bei
`zugangsAnspruchGrundsatz` explizit über `umgesetzt : Option Bool` und `UmsetzungsLesart` ab.

Modelliert:
* Art. 3 Abs. 1: Anspruch aller Antragsteller auf Zugang zu bei Behörden vorhandenen oder für sie
  bereitgehaltenen Umweltinformationen, ohne ein Interesse geltend machen zu müssen (vorbehaltlich
  des Art. 4).
* Art. 3 Abs. 2 Buchst. a und b: Regelantwortfrist von einem Monat nach Eingang des Antrags sowie
  Verlängerung auf zwei Monate bei kumulativem Umfang und Komplexität nebst Pflicht zur
  begründeten Verlängerungsmitteilung vor Ablauf der Einmonatsfrist (inkl. zwei Lesarten zur
  Rechtsfolge einer unterbliebenen oder verspäteten Mitteilung).
* Art. 3 Abs. 3: Pflicht zur Aufforderung zur Präzisierung innerhalb der Einmonatsfrist und zur
  Unterstützung bei zu allgemein formulierten Anträgen.
* Art. 3 Abs. 4: Anspruch auf Zugang in der gewünschten Form bzw. dem gewünschten Format nebst
  Ausnahmen (Buchst. a: bereits leicht zugänglich öffentlich verfügbar; Buchst. b: andere Form
  angemessen) sowie Begründungs- und Einmonatsfristpflicht (UAbs. 3).
* Art. 3 Abs. 5: Grundlegende Pflichten der Mitgliedstaaten zu praktischen Vorkehrungen
  (Unterstützungspflicht, öffentlich zugängliche Behördenlisten, praktische Zugangsvorkehrungen
  und Unterrichtung der Öffentlichkeit).

Nicht modelliert:
* Auslegung des Gebots „so bald wie möglich“ sowie die Berücksichtigung vom Antragsteller
  genannter kürzerer Termine innerhalb der Ein- bzw. Zweimonatsfrist (Art. 3 Abs. 2 Eingangssatz).
* Nationale Fristberechnungsvorschriften für Kalendermonate (z. B. Feiertags- und
  Wochenendverlängerungen; das Modell nutzt eine normierte Zerlegung `VerstricheneFrist` in
  abgelaufene Kalendermonate und zusätzliche Tage im Sinne von Art. 3 Abs. 2 Buchst. c
  VO (EWG, Euratom) Nr. 1182/71).
* Angemessenheitsmaßstab für die elektronische Bereithaltung in unmittelbar reproduzierbaren
  Formaten (Art. 3 Abs. 4 UAbs. 2) sowie konkrete organisatorische Ausgestaltung der praktischen
  Vorkehrungen in Art. 3 Abs. 5 Buchst. c.
* Aktive Verbreitung (Art. 7), Qualität von Umweltinformationen (Art. 8) und
  Überprüfungsverfahren/Berichtspflichten (Art. 9).
-/

namespace EuLawLean.Umweltinfo

open EuLawLean

def art3_1 : Zitat := zitat "32003L0004" "Art. 3 Abs. 1"
  "(1) Die Mitgliedstaaten gewährleisten, dass Behörden gemäß den Bestimmungen dieser Richtlinie \
  verpflichtet sind, die bei ihnen vorhandenen oder für sie bereitgehaltenen Umweltinformationen \
  allen Antragstellern auf Antrag zugänglich zu machen, ohne dass diese ein Interesse geltend zu \
  machen brauchen."

def art3_2_eingang : Zitat := zitat "32003L0004" "Art. 3 Abs. 2"
  "(2) Umweltinformationen sind dem Antragsteller vorbehaltlich des Artikels 4 und unter \
  Berücksichtigung etwaiger vom Antragsteller angegebener Termine wie folgt zugänglich zu machen:"

def art3_2_a : Zitat := zitat "32003L0004" "Art. 3 Abs. 2 Buchst. a"
  "a) so bald wie möglich, spätestens jedoch innerhalb eines Monats nach Eingang des Antrags bei \
  der Behörde nach Absatz 1 oder"

def art3_2_b : Zitat := zitat "32003L0004" "Art. 3 Abs. 2 Buchst. b"
  "b) innerhalb von zwei Monaten nach Eingang des Antrags bei der Behörde, falls die Information \
  derart umfangreich und komplex ist, dass die unter Buchstabe a) genannte einmonatige Frist \
  nicht eingehalten werden kann. In diesem Fall ist dem Antragsteller die Verlängerung der Frist \
  unter Angabe von Gründen so bald wie möglich, in jedem Fall jedoch vor Ablauf der einmonatigen \
  Frist, mitzuteilen."

def art3_3 : Zitat := zitat "32003L0004" "Art. 3 Abs. 3"
  "(3) Ist ein Antrag zu allgemein formuliert, so fordert die Behörde den Antragsteller so bald \
  wie möglich, spätestens jedoch innerhalb der in Absatz 2 Buchstabe a) vorgesehenen Frist, auf, \
  den Antrag zu präzisieren, und unterstützt ihn dabei, indem sie ihn beispielsweise über die \
  Nutzung der in Absatz 5 Buchstabe c) genannten öffentlichen Verzeichnisse unterrichtet. Die \
  Behörden können in Fällen, in denen ihnen dies angemessen erscheint, den Antrag gemäß Artikel 4 \
  Absatz 1 Buchstabe c) ablehnen."

def art3_4_uabs1 : Zitat := zitat "32003L0004" "Art. 3 Abs. 4"
  "(4) Falls ein Antragsteller eine Behörde ersucht, ihm Umweltinformationen in einer bestimmten \
  Form oder einem bestimmten Format (beispielsweise als Kopie) zugänglich zu machen, so \
  entspricht die Behörde diesem Antrag, es sei denn,"

def art3_4_a : Zitat := zitat "32003L0004" "Art. 3 Abs. 4 Buchst. a"
  "a) die Informationen sind bereits in einer anderen, den Antragstellern leicht zugänglichen \
  Form bzw. einem anderen, den Antragstellern leicht zugänglichen Format, insbesondere gemäß \
  Artikel 7, öffentlich verfügbar, oder"

def art3_4_b : Zitat := zitat "32003L0004" "Art. 3 Abs. 4 Buchst. b"
  "b) es ist für die Behörde angemessen, die Informationen in einer anderen Form bzw. einem \
  anderen Format zugänglich zu machen; in diesem Fall sind die Gründe für die Wahl dieser \
  anderen Form bzw. dieses anderen Formats anzugeben."

def art3_4_uabs2 : Zitat := zitat "32003L0004" "Art. 3 Abs. 4"
  "Zur Durchführung dieses Absatzes bemühen sich die Behörden in angemessener Weise darum, dass \
  die bei ihnen vorhandenen oder für sie bereitgehaltenen Umweltinformationen in unmittelbar \
  reproduzierbaren und über Computer-Telekommunikationsnetze oder andere elektronische Mittel \
  zugänglichen Formen oder Formaten vorliegen."

def art3_4_uabs3 : Zitat := zitat "32003L0004" "Art. 3 Abs. 4"
  "Die Gründe, aus denen es abgelehnt wird, die Informationen auszugsweise oder vollständig in der \
  gewünschten Form oder dem gewünschten Format zugänglich zu machen, sind dem Antragsteller \
  innerhalb der in Absatz 2 Buchstabe a) genannten Frist mitzuteilen."

def art3_5_a_b : Zitat := zitat "32003L0004" "Art. 3 Abs. 5"
  "(5) Zur Durchführung dieses Artikels tragen die Mitgliedstaaten dafür Sorge, dass a) Beamte \
  verpflichtet werden, die Öffentlichkeit in dem Bemühen um Zugang zu Informationen zu \
  unterstützen, b) Listen von Behörden öffentlich zugänglich sind und"

def art3_5_unterrichtung : Zitat := zitat "32003L0004" "Art. 3 Abs. 5"
  "Die Mitgliedstaaten stellen sicher, dass die Behörden die Öffentlichkeit angemessen über die \
  ihr aus dieser Richtlinie erwachsenden Rechte unterrichten und hierzu in angemessenem Umfang \
  Informationen, Orientierung und Beratung bieten."

/-- Verknüpfung mehrerer `Ergebnis`-Prüfungen durch logisches UND:
    Sobald eine Voraussetzung `nein` ist, lautet das Gesamtergebnis `nein`; nur wenn alle
    Voraussetzungen `ja` sind, lautet es `ja`; ansonsten `offen`. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Art. 3 Abs. 1 i. V. m. Art. 2, Art. 10 und Art. 13: Besteht im Grundsatz ein Anspruch auf
    Zugang zu Umweltinformationen auf Antrag?
    * `interesseGeltendGemacht` hat rechtlich keinen Einfluss („ohne dass diese ein Interesse
      geltend zu machen brauchen“); der Parameter ist explizit aufgenommen, damit die Invarianz
      als Satz bewiesen werden kann.
    * `ausnahmeNachArt4`: `some true` verneint den Anspruch (vorbehaltlich des Artikels 4),
      `some false` bejaht die Ausnahmefreiheit, `none` lässt sie `offen`. -/
def zugangsAnspruchGrundsatz (datum : DatumZahl) (umgesetzt : Option Bool)
    (lesart : UmsetzungsLesart) (behoerde : BehoerdenKontext)
    (kategorie : UmweltinfoKategorie) (form : Informationsform)
    (umweltbezugBuchstF : Option Bool) (verfuegbar : Verfuegungsart)
    (istNatuerlicheOderJuristischePerson : Bool)
    (_interesseGeltendGemacht : Bool)
    (ausnahmeNachArt4 : Option Bool) : Ergebnis :=
  let rahmen := richtlinienRahmenAnwendbar datum umgesetzt lesart
  let st := istBehoerde behoerde
  let info := istUmweltinformation kategorie form umweltbezugBuchstF
  let verf : Ergebnis := if informationVerfuegbar verfuegbar then .ja else .nein
  let antr : Ergebnis := if istNatuerlicheOderJuristischePerson then .ja else .nein
  let ausn : Ergebnis := match ausnahmeNachArt4 with
    | some true => .nein
    | some false => .ja
    | none => .offen
  ergebnisUnd rahmen
    (ergebnisUnd st
      (ergebnisUnd info
        (ergebnisUnd verf
          (ergebnisUnd antr ausn))))

/-- Seit Antragseingang verstrichene Zeit als normierte Zerlegung in vollständige Kalendermonate
    und zusätzliche Tage nach Ablauf des letzten vollständigen Monats (vgl. Art. 3 Abs. 2 Buchst. c
    VO (EWG, Euratom) Nr. 1182/71: `⟨1, 0⟩` entspricht dem Ablauf genau eines Kalendermonats,
    `⟨1, 1⟩` einem Tag darüber hinaus). -/
structure VerstricheneFrist where
  monate : Nat
  zusaetzlicheTage : Nat
deriving DecidableEq, Repr

/-- Liegt die verstrichene Frist noch innerhalb von `grenzMonate` Kalendermonaten
    (einschließlich des exakten Fristablauftags `⟨grenzMonate, 0⟩`)? -/
def innerhalbMonate (f : VerstricheneFrist) (grenzMonate : Nat) : Bool :=
  f.monate < grenzMonate || (f.monate == grenzMonate && f.zusaetzlicheTage == 0)

/-- Voraussetzungen und Mitteilung für eine Fristverlängerung auf zwei Monate nach
    Art. 3 Abs. 2 Buchst. b. -/
structure FristverlaengerungKontext where
  /-- Die beantragte Information ist umfangreich. -/
  umfangreich : Bool
  /-- Die beantragte Information ist komplex. -/
  komplex : Bool
  /-- Wegen Umfang und Komplexität kann die einmonatige Frist nicht eingehalten werden. -/
  einMonatNichtEinzuhalten : Bool
  /-- Die Mitteilung über die Verlängerung enthält eine Angabe von Gründen. -/
  mitteilungMitGruenden : Bool
  /-- Zeitpunkt der Verlängerungsmitteilung nach Eingang des Antrags (`none`, wenn keine
      Mitteilung erfolgte). -/
  mitteilungsZeitpunkt : Option VerstricheneFrist
deriving DecidableEq, Repr

/-- Art. 3 Abs. 2 Buchst. b Satz 1: Liegen die materiellen Voraussetzungen für eine Verlängerung
    auf zwei Monate vor (kumulativ umfangreich UND komplex, sodass ein Monat nicht ausreicht)? -/
def verlaengerungMateriellZulaessig (k : FristverlaengerungKontext) : Bool :=
  k.umfangreich && k.komplex && k.einMonatNichtEinzuhalten

/-- Art. 3 Abs. 2 Buchst. b Satz 2: Wurde die Fristverlängerung ordnungsgemäß unter Angabe von
    Gründen vor Ablauf der einmonatigen Frist mitgeteilt?
    Lesart: „vor Ablauf der einmonatigen Frist“ umfasst jede Mitteilung bis einschließlich des
    Ablauftags des ersten Monats (`⟨1, 0⟩`). -/
def verlaengerungsMitteilungOrdnungsgemaess (k : FristverlaengerungKontext) : Bool :=
  k.mitteilungMitGruenden &&
    match k.mitteilungsZeitpunkt with
    | some t => innerhalbMonate t 1
    | none => false

/-- Lesart zur Rechtsfolge einer fehlenden, unbegründeten oder nach Ablauf des ersten Monats
    erfolgten Verlängerungsmitteilung bei materiell umfangreichen und komplexen Informationen:
    * `strengeFristbindung`: Ohne ordnungsgemäße Mitteilung vor Ablauf des ersten Monats tritt die
      Verlängerung nicht wirksam ein; maßgeblich bleibt die Einmonatsfrist.
    * `verfahrensfehlerBeiFehlenderMitteilung`: Die materielle Zweimonatsfrist greift fort, doch
      begründet der Verstoß gegen die Mitteilungspflicht einen eigenständigen Verfahrensfehler
      (überprüfbar nach Art. 6). -/
inductive FristverlaengerungLesart where
  | strengeFristbindung
  | verfahrensfehlerBeiFehlenderMitteilung
deriving DecidableEq, Repr

/-- Art. 3 Abs. 2 Buchst. a und b: Wurde die Antwortfrist der Behörde eingehalten? -/
def antwortFristEingehalten (antwortZeitpunkt : VerstricheneFrist)
    (k : FristverlaengerungKontext) (lesart : FristverlaengerungLesart) : Bool :=
  if innerhalbMonate antwortZeitpunkt 1 then true
  else if !verlaengerungMateriellZulaessig k then false
  else match lesart with
    | .strengeFristbindung =>
      verlaengerungsMitteilungOrdnungsgemaess k && innerhalbMonate antwortZeitpunkt 2
    | .verfahrensfehlerBeiFehlenderMitteilung =>
      innerhalbMonate antwortZeitpunkt 2

/-- Art. 3 Abs. 3: Hat die Behörde bei einem zu allgemein formulierten Antrag ihre
    Mitwirkungspflichten ordnungsgemäß erfüllt (Aufforderung zur Präzisierung innerhalb der
    Einmonatsfrist nach Abs. 2 Buchst. a UND Unterstützung des Antragstellers)? -/
def praezisierungsPflichtErfuellt (aufforderungsZeitpunkt : VerstricheneFrist)
    (unterstuetzungGeleistet : Bool) : Bool :=
  innerhalbMonate aufforderungsZeitpunkt 1 && unterstuetzungGeleistet

/-- Art. 3 Abs. 4: Darf die Behörde von der vom Antragsteller gewünschten Form oder dem
    gewünschten Format abweichen?
    * Nach UAbs. 3 sind die Gründe für die Ablehnung der gewünschten Form bzw. des gewünschten
      Formats stets innerhalb der Einmonatsfrist (Abs. 2 Buchst. a) mitzuteilen; fehlt dies, ist
      die Abweichung nicht richtlinienkonform (`nein`).
    * Buchst. a: Ist die Information bereits in einer anderen, leicht zugänglichen Form/Format
      öffentlich verfügbar, ist die Abweichung zulässig (`ja`).
    * Buchst. b: Andernfalls hängt die Zulässigkeit von der Angemessenheit ab (`some true` → `ja`,
      `some false` → `nein`, `none` → `offen`). -/
def abweichungVonGewuenschterFormZulaessig
    (bereitsLeichtZugaenglichOeffentlichVerfuegbar : Bool)
    (andereFormAngemessen : Option Bool)
    (gruendeMitgeteilt : Bool)
    (mitteilungsZeitpunkt : VerstricheneFrist) : Ergebnis :=
  if !gruendeMitgeteilt || !innerhalbMonate mitteilungsZeitpunkt 1 then .nein
  else if bereitsLeichtZugaenglichOeffentlichVerfuegbar then .ja
  else match andereFormAngemessen with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 3 Abs. 5: Kernelemente der mitgliedstaatlichen Pflicht zu praktischen Vorkehrungen. -/
structure PraktischeVorkehrungen where
  /-- Buchst. a: Beamte sind verpflichtet, die Öffentlichkeit beim Zugang zu unterstützen. -/
  beamteUnterstuetzungspflichtig : Bool
  /-- Buchst. b: Listen von Behörden sind öffentlich zugänglich. -/
  behoerdenListenOeffentlich : Bool
  /-- Buchst. c: Praktische Vorkehrungen (z. B. Auskunftsbeamte, Einsichtnahmestellen,
      Verzeichnisse/Listen) sind festgelegt. -/
  praktischeVorkehrungenFestgelegt : Bool
  /-- UAbs. 2: Angemessene Unterrichtung, Orientierung und Beratung der Öffentlichkeit über ihre
      Rechte. -/
  oeffentlichkeitAngemessenUnterrichtet : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 5: Entsprechen die praktischen Vorkehrungen eines Mitgliedstaats den Vorgaben
    des Art. 3 Abs. 5? -/
def praktischeVorkehrungenKonform (p : PraktischeVorkehrungen) : Ergebnis :=
  if !p.beamteUnterstuetzungspflichtig || !p.behoerdenListenOeffentlich ||
      !p.praktischeVorkehrungenFestgelegt then .nein
  else match p.oeffentlichkeitAngemessenUnterrichtet with
    | some true => .ja
    | some false => .nein
    | none => .offen

-- Substantielle Sätze zu Art. 3 --

/-- Art. 3 Abs. 1: Der Zugangsanspruch ist vollständig unabhängig davon, ob der Antragsteller ein
    Interesse geltend macht oder nicht. -/
theorem zugang_unabhaengig_von_interesse (datum : DatumZahl) (umgesetzt : Option Bool)
    (lesart : UmsetzungsLesart) (beh : BehoerdenKontext) (kat : UmweltinfoKategorie)
    (form : Informationsform) (bezugF : Option Bool) (verf : Verfuegungsart)
    (istPers : Bool) (ausn : Option Bool) :
    zugangsAnspruchGrundsatz datum umgesetzt lesart beh kat form bezugF verf istPers true ausn =
    zugangsAnspruchGrundsatz datum umgesetzt lesart beh kat form bezugF verf istPers false ausn := by
  rfl

/-- Art. 3 Abs. 2 Buchst. a: Jede Antwort innerhalb eines Monats ist unabhängig von Umfang,
    Komplexität, Verlängerungsmitteilung und Lesart fristgerecht. -/
theorem antwort_innerhalb_eines_monats_immer_fristgerecht (t : VerstricheneFrist)
    (k : FristverlaengerungKontext) (l : FristverlaengerungLesart)
    (ht : innerhalbMonate t 1 = true) :
    antwortFristEingehalten t k l = true := by
  simp [antwortFristEingehalten, ht]

/-- Art. 3 Abs. 2: Eine Antwort nach Ablauf von zwei Monaten ist stets verspätet, auch bei
    umfangreichen und komplexen Informationen und ordnungsgemäßer Mitteilung. -/
theorem antwort_ueber_zwei_monate_nie_fristgerecht (t : VerstricheneFrist)
    (k : FristverlaengerungKontext) (l : FristverlaengerungLesart)
    (ht : innerhalbMonate t 2 = false) :
    antwortFristEingehalten t k l = false := by
  have h1 : innerhalbMonate t 1 = false := by
    unfold innerhalbMonate at ht ⊢
    cases t with
    | mk m d =>
      simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_false_iff,
        beq_eq_false_iff_ne] at ht ⊢
      obtain ⟨hm2, hrest⟩ := ht
      constructor
      · omega
      · by_cases h : m = 1
        · subst h; omega
        · left; exact h
  simp [antwortFristEingehalten, h1]
  cases verlaengerungMateriellZulaessig k <;> cases l <;> simp [ht]

/-- Art. 3 Abs. 2 Buchst. b verlangt Umfang UND Komplexität kumulativ: Fehlt eines der beiden
    Merkmale, scheidet die Fristverlängerung aus. -/
theorem verlaengerung_erfordert_umfang_und_komplexitaet (u kom e m : Bool)
    (mt : Option VerstricheneFrist) (h : u = false ∨ kom = false) :
    verlaengerungMateriellZulaessig ⟨u, kom, e, m, mt⟩ = false := by
  rcases h with rfl | rfl <;> simp [verlaengerungMateriellZulaessig]

-- Zweiseitige Schwellen- und Grenzsätze zu Art. 3 --

/-- Zwei-Seiten-Grenzen für die Einmonatsfrist (Art. 3 Abs. 2 Buchst. a), die Zweimonatsfrist
    (Buchst. b) und die einmonatige Mitteilungsfrist (Buchst. b Satz 2) unter beiden Lesarten. -/
theorem fristen_art3_zweiseitige_grenzen :
    let normal : FristverlaengerungKontext := ⟨false, false, false, false, none⟩
    let komplexGueltig : FristverlaengerungKontext := ⟨true, true, true, true, some ⟨1, 0⟩⟩
    let komplexSpaetGemeldet : FristverlaengerungKontext := ⟨true, true, true, true, some ⟨1, 1⟩⟩
    let komplexOhneGruende : FristverlaengerungKontext := ⟨true, true, true, false, some ⟨0, 20⟩⟩
    let nurUmfangreich : FristverlaengerungKontext := ⟨true, false, true, true, some ⟨0, 15⟩⟩
    -- 1-Monats-Grenze ohne Verlängerung: darunter, genau an der Grenze, darüber
    antwortFristEingehalten ⟨0, 29⟩ normal .strengeFristbindung = true ∧
    antwortFristEingehalten ⟨1, 0⟩ normal .strengeFristbindung = true ∧
    antwortFristEingehalten ⟨1, 1⟩ normal .strengeFristbindung = false ∧
    -- 2-Monats-Grenze mit zulässiger Verlängerung: darunter, genau an der Grenze, darüber
    antwortFristEingehalten ⟨1, 29⟩ komplexGueltig .strengeFristbindung = true ∧
    antwortFristEingehalten ⟨2, 0⟩ komplexGueltig .strengeFristbindung = true ∧
    antwortFristEingehalten ⟨2, 1⟩ komplexGueltig .strengeFristbindung = false ∧
    -- Mitteilungsfrist (1 Monat): rechtzeitig vs. 1 Tag zu spät unter beiden Lesarten
    verlaengerungsMitteilungOrdnungsgemaess ⟨true, true, true, true, some ⟨0, 29⟩⟩ = true ∧
    verlaengerungsMitteilungOrdnungsgemaess komplexGueltig = true ∧
    verlaengerungsMitteilungOrdnungsgemaess komplexSpaetGemeldet = false ∧
    verlaengerungsMitteilungOrdnungsgemaess komplexOhneGruende = false ∧
    antwortFristEingehalten ⟨1, 15⟩ komplexSpaetGemeldet .strengeFristbindung = false ∧
    antwortFristEingehalten ⟨1, 15⟩ komplexSpaetGemeldet .verfahrensfehlerBeiFehlenderMitteilung = true ∧
    -- Nur umfangreich ohne Komplexität reicht nicht
    antwortFristEingehalten ⟨1, 1⟩ nurUmfangreich .strengeFristbindung = false ∧
    antwortFristEingehalten ⟨1, 1⟩ nurUmfangreich .verfahrensfehlerBeiFehlenderMitteilung = false := by
  decide

/-- Zweiseitige Grenzen für Präzisierungsaufforderung (Art. 3 Abs. 3) und Formatabweichung
    (Art. 3 Abs. 4). -/
theorem praezisierung_und_format_grenzen :
    praezisierungsPflichtErfuellt ⟨0, 29⟩ true = true ∧
    praezisierungsPflichtErfuellt ⟨1, 0⟩ true = true ∧
    praezisierungsPflichtErfuellt ⟨1, 1⟩ true = false ∧
    praezisierungsPflichtErfuellt ⟨1, 0⟩ false = false ∧
    abweichungVonGewuenschterFormZulaessig true none true ⟨0, 25⟩ = .ja ∧
    abweichungVonGewuenschterFormZulaessig true none true ⟨1, 0⟩ = .ja ∧
    abweichungVonGewuenschterFormZulaessig true none true ⟨1, 1⟩ = .nein ∧
    abweichungVonGewuenschterFormZulaessig true none false ⟨0, 10⟩ = .nein ∧
    abweichungVonGewuenschterFormZulaessig false (some true) true ⟨1, 0⟩ = .ja ∧
    abweichungVonGewuenschterFormZulaessig false (some false) true ⟨1, 0⟩ = .nein ∧
    abweichungVonGewuenschterFormZulaessig false none true ⟨1, 0⟩ = .offen := by
  decide

-- Beispiel- und Definitionssätze zu Art. 3 Abs. 1 und Abs. 5 --

theorem zugangsanspruch_beispiele_und_grenzen :
    let amt : BehoerdenKontext := ⟨.verwaltungOderRegierung, false, some true, some false⟩
    let gericht : BehoerdenKontext := ⟨.verwaltungOderRegierung, true, some true, some false⟩
    zugangsAnspruchGrundsatz 20050214 (some true) .nurNachNationalerUmsetzung amt
      .umweltbestandteile .elektronisch none .beiBehoerdeVorhanden true false (some false) = .ja ∧
    zugangsAnspruchGrundsatz 20050214 (some true) .nurNachNationalerUmsetzung amt
      .faktoren .schriftlich none .fuerBehoerdeBereitgehalten true false (some false) = .ja ∧
    zugangsAnspruchGrundsatz 20050213 (some false) .unbeschadetVertikalerDirektwirkung amt
      .umweltbestandteile .elektronisch none .beiBehoerdeVorhanden true false (some false) = .nein ∧
    zugangsAnspruchGrundsatz 20050214 (some false) .unbeschadetVertikalerDirektwirkung amt
      .umweltbestandteile .elektronisch none .beiBehoerdeVorhanden true false (some false) = .offen ∧
    zugangsAnspruchGrundsatz 20050214 (some true) .nurNachNationalerUmsetzung gericht
      .umweltbestandteile .elektronisch none .beiBehoerdeVorhanden true false (some false) = .nein ∧
    zugangsAnspruchGrundsatz 20050214 (some true) .nurNachNationalerUmsetzung amt
      .umweltbestandteile .elektronisch none .nichtVerfuegbar true false (some false) = .nein ∧
    zugangsAnspruchGrundsatz 20050214 (some true) .nurNachNationalerUmsetzung amt
      .umweltbestandteile .elektronisch none .beiBehoerdeVorhanden true false (some true) = .nein ∧
    zugangsAnspruchGrundsatz 20050214 (some true) .nurNachNationalerUmsetzung amt
      .umweltbestandteile .elektronisch none .beiBehoerdeVorhanden true false none = .offen := by
  decide

theorem praktische_vorkehrungen_definition :
    praktischeVorkehrungenKonform ⟨true, true, true, some true⟩ = .ja ∧
    praktischeVorkehrungenKonform ⟨true, true, true, none⟩ = .offen ∧
    praktischeVorkehrungenKonform ⟨true, true, true, some false⟩ = .nein ∧
    praktischeVorkehrungenKonform ⟨false, true, true, some true⟩ = .nein ∧
    praktischeVorkehrungenKonform ⟨true, false, true, some true⟩ = .nein ∧
    praktischeVorkehrungenKonform ⟨true, true, false, some true⟩ = .nein := by
  decide

end EuLawLean.Umweltinfo
