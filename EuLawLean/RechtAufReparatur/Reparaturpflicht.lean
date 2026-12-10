import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Recht auf Reparatur: Hersteller-Reparaturpflicht und Gewährleistungsverlängerung (RL (EU) 2024/1799)

Fassung: Amtsblatt der EU L, 2024/1799 vom 10. 7. 2024 (`32024L1799`).

Modelliert:
* Art. 1 Abs. 2, 3, Art. 2 Nr. 9 und Anhang II: Geltungsbereich für Waren von Verbrauchern außerhalb
  der Verkäuferhaftung sowie Begrenzung der Art. 5 und 6 auf Waren nach Anhang II (zehn Kategorien).
* Art. 5 Abs. 1 bis 3: Reparaturpflicht des Herstellers (außer bei Unmöglichkeit) und verbindliche
  Ersatzhaftungs-Kaskade bei Sitz außerhalb der Union (Bevollmächtigter → Importeur → Vertreiber).
* Art. 5 Abs. 6 und 7: Behinderungsverbot (einschließlich Software- und Ersatzteilsperren, außer
  bei legitimen objektiven Faktoren wie Schutz geistigen Eigentums → `offen`) sowie absolutes
  Verbot der Ablehnung wegen früherer Fremdreparatur (Abs. 7).
* Art. 14 Abs. 1 und 2: Zwingender Charakter zugunsten des Verbrauchers.
* Art. 16 Nr. 2, Art. 21 und Art. 22: Änderung der Richtlinie (EU) 2019/771 (einmalige
  Verlängerung des Haftungszeitraums um 12 Monate bei gewählter Nachbesserung ab Kaufverträgen vom
  31. Juli 2026; Mindestdauer 3 Jahre nach Art. 10 Abs. 5a bei abweichenden nationalen Modellen).

Nicht modelliert:
* Konkrete Lebensdauer-, Ersatzteil- und Fristvorgaben innerhalb der zehn einzelnen Rechtsakte des
  Anhangs II (etwa Ecodesign-Verordnungen oder Batterieverordnung).
* Angemessenheit von Preis und Reparaturfrist im Einzelfall (Art. 5 Abs. 2 Buchstabe a und b),
  überholte Ersatzware als Angebot bei Unmöglichkeit (Abs. 2 Buchstabe d) und nationale
  Umsetzungsdetails außerhalb des Stichtags 31. Juli 2026 (Art. 22).
-/

namespace EuLawLean.RechtAufReparatur

open EuLawLean

/-- Richtlinie (EU) 2024/1799 zur Förderung der Reparatur von Waren („Recht auf Reparatur“). -/
def r2rRL : Rechtsakt where
  celex := "32024L1799"
  kurz := "R2R-RL"
  titel := "Richtlinie (EU) 2024/1799 über gemeinsame Vorschriften zur Förderung der Reparatur von \
    Waren"
  fassung := "Amtsblatt vom 10. 7. 2024"

def art1_2 : Zitat := zitat "32024L1799" "Art. 1 Abs. 2"
  "Diese Richtlinie gilt für die Reparatur von Waren, die von Verbrauchern erworben wurden, im Falle \
  eines Mangels der Waren, der außerhalb der Haftung des Verkäufers gemäß Artikel 10 der Richtlinie \
  (EU) 2019/771 eintritt oder offenbar wird."

def art1_3 : Zitat := zitat "32024L1799" "Art. 1 Abs. 3"
  "Die Artikel 5 und 6 gelten ausschließlich für Waren, für die in den in Anhang II aufgeführten \
  Rechtsakten der Union Anforderungen an die Reparierbarkeit festgelegt sind, in dem in diesen \
  Rechtsakten festgelegten Umfang."

def art2_9 : Zitat := zitat "32024L1799" "Art. 2 Nr. 9"
  "Waren im Sinne von Artikel 2 Nummer 5 der Richtlinie (EU) 2019/771 mit Ausnahme von Wasser, Gas \
  und Strom;"

def art5_1 : Zitat := zitat "32024L1799" "Art. 5 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass der Hersteller auf Verlangen eines Verbrauchers Waren, \
  für die in den in Anhang II aufgeführten Rechtsakten der Union Anforderungen an die Reparierbarkeit \
  festgelegt sind, in dem in diesen Rechtsakten festgelegten Umfang repariert. Der Hersteller ist \
  nicht verpflichtet, solche Waren zu reparieren, wenn eine Reparatur unmöglich ist."

def art5_3 : Zitat := zitat "32024L1799" "Art. 5 Abs. 3"
  "Hat der gemäß Absatz 1 zur Reparatur verpflichtete Hersteller seinen Sitz außerhalb der Union, so \
  erfüllt sein Bevollmächtigter in der Union die Verpflichtung des Herstellers. Hat der Hersteller \
  in der Union keinen Bevollmächtigten, so erfüllt der Importeur der betreffenden Ware die \
  Verpflichtung des Herstellers. Gibt es keinen Importeur, so erfüllt der Vertreiber der \
  betreffenden Ware die Verpflichtung des Herstellers."

def art5_6 : Zitat := zitat "32024L1799" "Art. 5 Abs. 6"
  "Die Hersteller verwenden keine Vertragsklauseln und setzen keine Hardware- oder Softwaretechniken \
  ein, die die Reparatur von Waren, die unter die in Anhang II aufgeführten Rechtsakte der Union \
  fallen, behindern, es sei denn, dies ist durch legitime und objektive Faktoren wie den Schutz der \
  Rechte des geistigen Eigentums nach Unionsrecht und nationalem Recht gerechtfertigt."

def art5_7 : Zitat := zitat "32024L1799" "Art. 5 Abs. 7"
  "Der Hersteller darf die Reparatur von Waren, die unter die in Anhang II aufgeführten Rechtsakte \
  der Union fallen, nicht allein deshalb ablehnen, weil eine frühere Reparatur von anderen \
  Reparaturbetrieben oder anderen Personen vorgenommen wurde."

def art14_1 : Zitat := zitat "32024L1799" "Art. 14 Abs. 1"
  "Sofern diese Richtlinie nichts anderes bestimmt, ist jede vertragliche Vereinbarung, die die \
  Anwendung nationaler Maßnahmen zur Umsetzung dieser Richtlinie zum Nachteil des Verbrauchers \
  ausschließt, davon abweicht oder deren Wirkungen abändert, für den Verbraucher nicht verbindlich."

def art16_10_2a : Zitat := zitat "32024L1799" "Art. 16"
  "Erfolgt gemäß Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe, um den vertragsgemäßen Zustand \
  der Waren herzustellen, so wird der Haftungszeitraum einmal um zwölf Monate verlängert."

def art16_10_5a : Zitat := zitat "32024L1799" "Art. 16"
  "dass die Haftung des Verkäufers oder die Verjährungsfrist für die Abhilfen im Falle einer \
  Nachbesserung mindestens drei Jahre beträgt."

def art21_stichtag : Zitat := zitat "32024L1799" "Art. 21"
  "Artikel 16 dieser Richtlinie gilt nicht für Kaufverträge, die vor dem 31. Juli 2026 geschlossen \
  wurden."

def art22_umsetzung : Zitat := zitat "32024L1799" "Art. 22"
  "Die Mitgliedstaaten wenden diese Vorschriften ab dem 31. Juli 2026 an."

def anhang2_tele : Zitat := zitat "32024L1799" "Anhang II"
  "Mobiltelefone, schnurlose Telefone und Slate-Tablets: Verordnung (EU) 2023/1670 der Kommission"

/-- Warenkategorien nach Anhang II der Richtlinie (EU) 2024/1799. -/
inductive AnhangIIWare where
  | waschmaschine
  | geschirrspueler
  | kuehlgeraet
  | elektronischesDisplay
  | schweissgeraet
  | staubsauger
  | serverUndSpeicher
  | mobiltelefonOderTablet
  | waeschetrockner
  | leichteVerkehrsmittelBatterie
  | nichtInAnhangII
deriving DecidableEq, Repr

/-- Akteur in der Kaskade nach Art. 5 Abs. 1 und 3. -/
inductive VerpflichteterAkteur where
  | hersteller
  | bevollmaechtigter
  | importeur
  | vertreiber
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1 und 3: Wer schuldet dem Verbraucher die Reparatur? Bei Drittlandsherstellern greift
    streng nacheinander Bevollmächtigter → Importeur → Vertreiber. -/
def verpflichteterAkteur (herstellerInUnion hatBevollmaechtigten hatImporteur : Bool) :
    VerpflichteterAkteur :=
  if herstellerInUnion then .hersteller
  else if hatBevollmaechtigten then .bevollmaechtigter
  else if hatImporteur then .importeur
  else .vertreiber

/-- Art. 1 Abs. 2–3 und Art. 5 Abs. 1: Besteht ab Anwendbarkeit (31. Juli 2026) auf Verlangen des
    Verbrauchers ein Reparaturanspruch außerhalb der Verkäuferhaftung? -/
def reparaturAnspruchArt5 (stichtag : Nat) (istVerbraucher : Bool) (ware : AnhangIIWare)
    (reparaturUnmoeglich imUmfangAnhangII : Bool) : Ergebnis :=
  if stichtag < 20260731 || !istVerbraucher then .nein
  else match ware with
    | .nichtInAnhangII => .nein
    | _ =>
      if !imUmfangAnhangII || reparaturUnmoeglich then .nein
      else .ja

/-- Art. 5 Abs. 6: Sind Vertrags- oder Softwarebeschränkungen (etwa Teile-Pairing) zulässig?
    Besteht eine Rechtfertigung durch legitime objektive Faktoren (z. B. geistiges Eigentum),
    entscheidet die Einzelfallprüfung (`offen`); ohne solchen Faktor ist die Behinderung unzulässig. -/
def reparaturBehinderungZulaessig (legitimerObjektiverFaktor : Option Bool) : Ergebnis :=
  match legitimerObjektiverFaktor with
  | some false => .nein
  | some true => .offen
  | none => .offen

/-- Art. 5 Abs. 7: Darf der Hersteller die Reparatur ablehnen, weil bereits ein unabhängiger
    Betrieb oder der Verbraucher selbst repariert hat (ohne dass Unmöglichkeit eingetreten ist)? -/
def ablehnungWegenFremdreparatur (nurWegenFruehererFremdreparatur reparaturUnmoeglich : Bool) :
    Ergebnis :=
  if nurWegenFruehererFremdreparatur && !reparaturUnmoeglich then .nein
  else if reparaturUnmoeglich then .nein
  else .ja

/-- Art. 14 Abs. 1 und 2: Ist eine vom Verbrauchervertrag abweichende Vereinbarung verbindlich? -/
def abweichendeKlauselVerbindlich (zumNachteilDesVerbrauchers : Bool) : Ergebnis :=
  if zumNachteilDesVerbrauchers then .nein else .ja

/-- Art. 16 Nr. 2 iVm Art. 21: Gesamte Verkäufer-Haftungsdauer in Monaten (Regelfall nach
    RL (EU) 2019/771 Art. 10: `basisMonate`, bei erstmaliger Nachbesserung einmalig + 12 Monate für
    Kaufverträge ab dem 31. Juli 2026). -/
def haftungsDauerMonate (kaufdatum : Nat) (basisMonate : Nat)
    (nachbesserungGewaehlt bereisVerlaengert : Bool) : Nat :=
  if kaufdatum < 20260731 then basisMonate
  else if nachbesserungGewaehlt && !bereisVerlaengert then basisMonate + 12
  else basisMonate

-- Schwellen- und Grenzsätze --

theorem verpflichtetenkette_stufen :
    verpflichteterAkteur true true true = .hersteller ∧
    verpflichteterAkteur false true true = .bevollmaechtigter ∧
    verpflichteterAkteur false false true = .importeur ∧
    verpflichteterAkteur false false false = .vertreiber := by
  decide

theorem anspruch_grenzen :
    reparaturAnspruchArt5 20260730 true .waschmaschine false true = .nein ∧
    reparaturAnspruchArt5 20260731 true .waschmaschine false true = .ja ∧
    reparaturAnspruchArt5 20260731 true .waschmaschine true true = .nein ∧
    reparaturAnspruchArt5 20260731 true .nichtInAnhangII false true = .nein ∧
    reparaturAnspruchArt5 20260731 false .mobiltelefonOderTablet false true = .nein := by
  decide

theorem fremdreparatur_nie_ablehnungsgrund :
    ablehnungWegenFremdreparatur true false = .nein ∧
    reparaturBehinderungZulaessig (some false) = .nein ∧
    reparaturBehinderungZulaessig (some true) = .offen ∧
    abweichendeKlauselVerbindlich true = .nein ∧
    abweichendeKlauselVerbindlich false = .ja := by
  decide

theorem haftungsverlaengerung_stichtag_und_einmaligkeit :
    haftungsDauerMonate 20260730 24 true false = 24 ∧
    haftungsDauerMonate 20260731 24 true false = 36 ∧
    haftungsDauerMonate 20260731 36 true true = 36 ∧
    haftungsDauerMonate 20260731 24 false false = 24 := by
  decide

end EuLawLean.RechtAufReparatur
