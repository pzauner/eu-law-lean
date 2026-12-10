import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Sicherheitsanforderungen und Meldepflichten der Vertrauensdiensteanbieter

Fassungen:
* eIDAS-VO (EU) Nr. 910/2014, konsolidierte Fassung vom 18. 10. 2024 (`02014R0910-20241018`)
* NIS-2-Richtlinie (EU) 2022/2555, ABl. L 333 vom 27. 12. 2022, S. 80 (`32022L2555`)

**Art. 19 eIDAS-VO ist gestrichen.** Art. 42 der NIS-2-Richtlinie streicht Art. 19 der
eIDAS-VO mit Wirkung vom 18. 10. 2024 (Zitat `nis2_art42`). Die konsolidierte Fassung nennt die NIS-2-Richtlinie im Kopf
als Änderungsrechtsakt und enthält keinen Art. 19 mehr. An seine Stelle treten:
* Art. 21 und 23 NIS-2: Vertrauensdiensteanbieter fallen in den Anwendungsbereich der Richtlinie,
  „um das gleiche Niveau der Sicherheitsanforderungen und der Aufsicht zu gewährleisten, wie es
  zuvor in der genannten Verordnung für Vertrauensdiensteanbieter festgelegt war“ (ErwG 11,
  Zitat `nis2_erwg11`); ihre Pflichten ergänzen die der eIDAS-VO (ErwG 93).
  Qualifizierte Vertrauensdiensteanbieter gelten unabhängig von ihrer Größe als wesentliche
  Einrichtungen (Art. 3 Abs. 1 Buchst. b). Erfasste Vertrauensdiensteanbieter trifft nach Umsetzung
  in nationales Recht die Pflicht zu Risikomanagementmaßnahmen (Art. 21) und die auf 24 Stunden
  verkürzte Meldefrist (Art. 23 Abs. 4 Unterabs. 2).
* in der eIDAS-VO selbst Art. 19a (nichtqualifizierte Anbieter) und Art. 24 Abs. 2 Buchst. fa
  und fb (qualifizierte Anbieter), jeweils „unbeschadet des Artikels 21 der Richtlinie (EU)
  2022/2555“; die Anforderungen des Art. 24 gelten nach ErwG 93 NIS-2 weiter.

Modelliert sind die Meldefristen gegenüber der Aufsichtsstelle nach eIDAS-VO und gegenüber dem
CSIRT bzw. der zuständigen Behörde nach NIS-2. Der Unterschied im Fristbeginn ist der Kern:
Art. 19a Abs. 1 Buchst. b lässt die 24 Stunden mit der Kenntnis laufen, Art. 24 Abs. 2
Buchst. fb mit dem Vorfall selbst. Alle Fristen gelten „unverzüglich, spätestens …“; das Modell
kann eine Verspätung nach Ablauf der Höchstfrist feststellen (`nein`), die Unverzüglichkeit
innerhalb der Frist aber nicht (`offen`).

Nicht modelliert: Inhalt der Risikomanagementmaßnahmen (Art. 21 Abs. 2 NIS-2, Art. 19a Abs. 1
Buchst. a, Art. 24 Abs. 2 Buchst. fa), Erheblichkeit eines Vorfalls (Art. 23 Abs. 3 NIS-2,
Wertung, als Eingabe), Umsetzung der Richtlinie in nationales Recht, Zwischen- und Abschlussberichte (Art. 23 Abs. 4 Buchst. c bis e NIS-2).
-/

namespace EuLawLean.eIDAS

open EuLawLean

/-- Die NIS-2-Richtlinie in der modellierten Fassung. -/
def nis2RL : Rechtsakt where
  celex := "32022L2555"
  kurz := "NIS-2-Richtlinie"
  titel := "Richtlinie (EU) 2022/2555 über Maßnahmen für ein hohes gemeinsames \
    Cybersicherheitsniveau in der Union"
  fassung := "ABl. L 333 vom 27. 12. 2022, S. 80"

def nis2_art42 : Zitat := zitat "32022L2555" "Art. 42"
  "In der Verordnung (EU) Nr. 910/2014 wird Artikel 19 mit Wirkung vom 18. Oktober 2024 gestrichen."

def nis2_erwg11 : Zitat := zitat "32022L2555" "ErwG 11"
  "Vertrauensdiensteanbieter, die in den Anwendungsbereich der Verordnung (EU) Nr. 910/2014 des \
  Europäischen Parlaments und des Rates (6) fallen, sollten in den Anwendungsbereich dieser \
  Richtlinie fallen, um das gleiche Niveau der Sicherheitsanforderungen und der Aufsicht zu \
  gewährleisten, wie es zuvor in der genannten Verordnung für Vertrauensdiensteanbieter festgelegt \
  war."

def nis2_erwg93_ergaenzung : Zitat := zitat "32022L2555" "ErwG 93"
  "Die in dieser Richtlinie festgelegten Cybersicherheitspflichten sollten als Ergänzung zu den \
  Anforderungen betrachtet werden, denen die Vertrauensdiensteanbieter gemäß der Verordnung (EU) \
  Nr. 910/2014 unterliegen."

def nis2_erwg93_art24 : Zitat := zitat "32022L2555" "ErwG 93"
  "Die Anforderungen an qualifizierte Vertrauensdiensteanbieter gemäß Artikel 24 der Verordnung \
  (EU) Nr. 910/2014 gelten weiterhin."

def nis2_art3_1_b : Zitat := zitat "32022L2555" "Art. 3 Abs. 1 Buchst. b"
  "qualifizierte Vertrauensdiensteanbieter und Domänennamenregister der Domäne oberster Stufe \
  sowie DNS-Diensteanbieter, unabhängig von ihrer Größe;"

def nis2_art21_1 : Zitat := zitat "32022L2555" "Art. 21 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass wesentliche und wichtige Einrichtungen geeignete und \
  verhältnismäßige technische, operative und organisatorische Maßnahmen ergreifen, um die Risiken \
  für die Sicherheit der Netz- und Informationssysteme, die diese Einrichtungen für ihren Betrieb \
  oder für die Erbringung ihrer Dienste nutzen, zu beherrschen"

def nis2_art23_4_a : Zitat := zitat "32022L2555" "Art. 23 Abs. 4 Buchst. a"
  "unverzüglich, in jedem Fall aber innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen \
  Sicherheitsvorfalls, eine Frühwarnung"

def nis2_art23_4_b : Zitat := zitat "32022L2555" "Art. 23 Abs. 4 Buchst. b"
  "unverzüglich, in jedem Fall aber innerhalb von 72 Stunden nach Kenntnisnahme des erheblichen \
  Sicherheitsvorfalls, eine Meldung über den Sicherheitsvorfall"

def nis2_art23_4_vda : Zitat := zitat "32022L2555" "Art. 23 Abs. 4 Unterabs. 2"
  "Abweichend von Unterabsatz 1 Buchstabe b unterrichtet ein Vertrauensdiensteanbieter das CSIRT \
  oder gegebenenfalls die zuständige Behörde in Bezug auf erhebliche Sicherheitsvorfälle, die sich \
  auf die Erbringung seiner Vertrauensdienste auswirken, unverzüglich, in jedem Fall aber innerhalb \
  von 24 Stunden nach Kenntnisnahme des erheblichen Sicherheitsvorfalls."

def art19a_1_b : Zitat := zitat "02014R0910-20241018" "Art. 19a Abs. 1 Buchst. b"
  "unverzüglich, spätestens jedoch 24 Stunden, nachdem sie von etwaigen Sicherheitsverletzungen \
  oder Störungen Kenntnis erlangt haben"

def art24_2_fa : Zitat := zitat "02014R0910-20241018" "Art. 24 Abs. 2 Buchst. fa"
  "Unbeschadet des Artikels 21 der Richtlinie (EU) 2022/2555 haben sie angemessene Strategien und \
  treffen entsprechende Maßnahmen zur Beherrschung rechtlicher, geschäftlicher, betrieblicher und \
  sonstiger direkter oder indirekter Risiken bei der Erbringung des qualifizierten \
  Vertrauensdienstes"

def art24_2_fb : Zitat := zitat "02014R0910-20241018" "Art. 24 Abs. 2 Buchst. fb"
  "unverzüglich, in jedem Fall innerhalb von 24 Stunden nach dem Vorfall, alle Sicherheitsverstöße \
  oder Störungen bei der Erbringung des Dienstes"

/-! ## Meldefristen -/

/-- Ab welchem Ereignis eine Meldefrist läuft. -/
inductive Fristbeginn where
  /-- ab dem Vorfall selbst -/
  | vorfall
  /-- ab der Kenntnis des Anbieters vom Vorfall -/
  | kenntnis
deriving DecidableEq, Repr

/-- Eine Meldepflicht mit Höchstfrist in Stunden. -/
structure Meldepflicht where
  zitat : Zitat
  /-- Höchstfrist in Stunden -/
  stunden : Nat
  beginn : Fristbeginn

/-- Gegenüber der Aufsichtsstelle nach eIDAS-VO. -/
def eidasMeldepflicht (qualifiziert : Bool) : Meldepflicht :=
  if qualifiziert then ⟨art24_2_fb, 24, .vorfall⟩ else ⟨art19a_1_b, 24, .kenntnis⟩

/-- Gegenüber dem CSIRT oder der zuständigen Behörde nach Art. 23 Abs. 4 NIS-2 (Meldung nach
    Buchst. b): für Vertrauensdiensteanbieter 24 statt 72 Stunden. -/
def nis2Meldepflicht (vertrauensdiensteanbieter : Bool) : Meldepflicht :=
  if vertrauensdiensteanbieter then ⟨nis2_art23_4_vda, 24, .kenntnis⟩
  else ⟨nis2_art23_4_b, 72, .kenntnis⟩

/-- Zeitpunkte eines Vorfalls in vollen Stunden ab dem Vorfall. -/
structure Vorfallzeiten where
  /-- Stunden vom Vorfall bis zur Kenntnis des Anbieters -/
  bisKenntnis : Nat
  /-- Stunden vom Vorfall bis zur Meldung -/
  bisMeldung : Nat
deriving DecidableEq, Repr

/-- Verstrichene Stunden ab Fristbeginn bis zur Meldung (bei Meldung vor Kenntnis: 0). -/
def Vorfallzeiten.ab (z : Vorfallzeiten) : Fristbeginn → Nat
  | .vorfall => z.bisMeldung
  | .kenntnis => z.bisMeldung - z.bisKenntnis

/-- War die Meldung rechtzeitig? Nach Ablauf der Höchstfrist: `nein`. Innerhalb der Frist
    hängt es an der Unverzüglichkeit, einer Wertung: `offen`. -/
def rechtzeitig (p : Meldepflicht) (z : Vorfallzeiten) : Ergebnis :=
  if p.stunden < z.ab p.beginn then .nein else .offen

theorem rechtzeitig_nie_ja (p : Meldepflicht) (z : Vorfallzeiten) : rechtzeitig p z ≠ .ja := by
  unfold rechtzeitig
  split <;> decide

/-- Kern des Unterschieds: Erfährt ein Anbieter erst 30 Stunden nach dem Vorfall davon und meldet
    zwei Stunden später, ist das für einen qualifizierten Anbieter nach eIDAS Art. 24 Abs. 2
    Buchst. fb verspätet (Frist ab Vorfall), für einen nichtqualifizierten nach Art. 19a Abs. 1
    Buchst. b sowie unter NIS-2 Art. 23 Abs. 4 UAbs. 2 hingegen nicht feststellbar verspätet
    (Frist ab Kenntnis). -/
theorem spaltung_meldeuhr_vorfall_vs_kenntnis :
    rechtzeitig (eidasMeldepflicht true) ⟨30, 32⟩ = .nein ∧
    rechtzeitig (eidasMeldepflicht false) ⟨30, 32⟩ = .offen ∧
    rechtzeitig (nis2Meldepflicht true) ⟨30, 32⟩ = .offen := by
  decide

/-- Für qualifizierte Anbieter ist die Frist nach Art. 24 Abs. 2 Buchst. fb nie länger als die
    nach Art. 19a Abs. 1 Buchst. b: Ist die Meldung nach Art. 19a verspätet, dann auch nach
    Art. 24. -/
theorem qualifiziert_strenger (z : Vorfallzeiten)
    (h : rechtzeitig (eidasMeldepflicht false) z = .nein) :
    rechtzeitig (eidasMeldepflicht true) z = .nein := by
  have h' : 24 < z.bisMeldung - z.bisKenntnis := by
    apply Classical.byContradiction
    intro hc
    simp [rechtzeitig, eidasMeldepflicht, Vorfallzeiten.ab, hc] at h
  have h'' : 24 < z.bisMeldung := by omega
  simp [rechtzeitig, eidasMeldepflicht, Vorfallzeiten.ab, h'']

/-- NIS-2: Für Vertrauensdiensteanbieter ist die Meldung nach 48 Stunden verspätet, für andere
    Einrichtungen noch nicht feststellbar. -/
example : rechtzeitig (nis2Meldepflicht true) ⟨0, 48⟩ = .nein := by decide
example : rechtzeitig (nis2Meldepflicht false) ⟨0, 48⟩ = .offen := by decide

/-- Beidseitige Grenzfälle nach NIS-2 Art. 23 Abs. 4: 24 Stunden (VDA) und 72 Stunden (sonstige). -/
example : rechtzeitig (nis2Meldepflicht true) ⟨0, 24⟩ = .offen := by decide
example : rechtzeitig (nis2Meldepflicht true) ⟨0, 25⟩ = .nein := by decide
example : rechtzeitig (nis2Meldepflicht false) ⟨0, 72⟩ = .offen := by decide
example : rechtzeitig (nis2Meldepflicht false) ⟨0, 73⟩ = .nein := by decide

/-- Grenzfall: genau 24 volle Stunden nach Kenntnis. Die Höchstfrist ist nicht überschritten;
    ob unverzüglich gemeldet wurde, bleibt offen. -/
example : rechtzeitig (eidasMeldepflicht false) ⟨5, 29⟩ = .offen := by decide
example : rechtzeitig (eidasMeldepflicht false) ⟨5, 30⟩ = .nein := by decide

/-! ## Art. 3 Abs. 1 Buchst. b NIS-2: qualifizierte Anbieter sind wesentliche Einrichtungen -/

/-- Größenklassen nach der Empfehlung 2003/361/EG (Eingabe). -/
inductive Groesse where
  | kleinst
  | klein
  | mittel
  | gross
deriving DecidableEq, Repr

/-- Ist ein qualifizierter Vertrauensdiensteanbieter wesentliche Einrichtung? Nach Art. 3
    Abs. 1 Buchst. b unabhängig von der Größe. Für nichtqualifizierte Anbieter hängt die
    Einstufung an Art. 3 Abs. 1 Buchst. a und Abs. 2 sowie an Anhang I (nicht modelliert). -/
def wesentlicheEinrichtung (qualifiziert : Bool) (_g : Groesse) : Ergebnis :=
  if qualifiziert then .ja else .offen

theorem qualifiziert_wesentlich_jede_groesse (g : Groesse) :
    wesentlicheEinrichtung true g = .ja := rfl

/-- Grenzfall: Auch ein Kleinstunternehmen mit qualifiziertem Status ist wesentliche Einrichtung. -/
example : wesentlicheEinrichtung true .kleinst = .ja := rfl
example : wesentlicheEinrichtung false .gross = .offen := rfl

end EuLawLean.eIDAS
