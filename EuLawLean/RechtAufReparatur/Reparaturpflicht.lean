import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Recht auf Reparatur: Hersteller-Reparaturpflicht und Gewährleistungsverlängerung (RL (EU) 2024/1799)

Fassung: Amtsblatt der EU L, 2024/1799 vom 10. 7. 2024 (`32024L1799`).

Richtliniencharakter (Art. 22 und Art. 24):
Die RL (EU) 2024/1799 ist eine an die Mitgliedstaaten gerichtete Richtlinie (Art. 24), die bis zum
31. Juli 2026 umzusetzen und ab diesem Stichtag anzuwenden ist (Art. 22 Abs. 1). Sie begründet
ohne nationale Umsetzung keine unmittelbare horizontale Verpflichtung zwischen Privaten. Die
nachfolgenden Funktionen geben daher den unionsrechtlich vorgegebenen Inhalt des umzusetzenden
nationalen Rechts wieder; bei `reparaturAnspruchArt5` wird der Umsetzungsstand zusätzlich über den
Parameter `umgesetzt` abgebildet.

Modelliert:
* Art. 1 Abs. 2, 3, Art. 2 Nr. 9 und Anhang II: Geltungsbereich für Waren von Verbrauchern außerhalb
  der Verkäuferhaftung gemäß Art. 10 RL (EU) 2019/771 sowie Begrenzung der Art. 5 und 6 auf Waren
  nach Anhang II (zehn Kategorien im Amtsblattstand vom 10. 7. 2024).
* Art. 5 Abs. 1 und 3: Reparaturpflicht des Herstellers auf Verlangen des Verbrauchers (außer bei
  Unmöglichkeit) sowie die Erfüllungskaskade bei Sitz außerhalb der Union (Bevollmächtigter →
  Importeur → Vertreiber).
* Art. 5 Abs. 6: Verbot von Vertrags-, Hardware- oder Softwarebehinderungen (Satz 1, Ausnahme bei
  Rechtfertigung durch legitime und objektive Faktoren) sowie gesondertes Behinderungsverbot für
  rechtskonforme Original-, Gebraucht-, kompatible oder mittels 3D-Druck hergestellte Ersatzteile
  bei Verwendung durch unabhängige Reparaturbetriebe (Satz 2, unbeschadet Satz 3).
* Art. 5 Abs. 7 i. V. m. Abs. 1 Satz 2: Verbot, die Reparatur allein wegen einer früheren
  Fremdreparatur abzulehnen (Ausnahme bei Unmöglichkeit nach Abs. 1 Satz 2).
* Art. 14 Abs. 1 und 2: Zwingender Charakter nationaler Umsetzungsmaßnahmen zugunsten des
  Verbrauchers (vorbehaltlich abweichender Bestimmungen der Richtlinie; günstigere Bedingungen
  nach Abs. 2 unbenommen).
* Art. 16 Nr. 2, Art. 21 und Art. 22: Änderung der Richtlinie (EU) 2019/771 (einmalige
  Verlängerung des Haftungszeitraums um 12 Monate bei Nachbesserung nach Art. 10 Abs. 2a für
  Kaufverträge ab dem 31. Juli 2026; nationale Abweichung nach Art. 10 Abs. 5a mit
  Mindestdauer von 3 Jahren ausschließlich für Mitgliedstaaten ohne feste Haftungsfrist nach
  Abs. 3 oder mit reiner Verjährungsfrist nach Abs. 5, nicht hingegen für Mitgliedstaaten mit
  fester längerer Haftungsfrist nach Abs. 3).

Nicht modelliert:
* Art. 3 (Vollharmonisierung) sowie Durchsetzung, Verbraucherinformationen, nationale
  Fördermaßnahmen, Sanktionen, Verbandsklagen, CPC-Verordnung und Überprüfung (Art. 11–13, 15,
  17–20).
* Konkrete Lebensdauer-, Ersatzteil- und Fristvorgaben innerhalb der zehn einzelnen Rechtsakte des
  Anhangs II sowie künftige Aktualisierungen von Anhang II durch delegierte Rechtsakte der
  Kommission nach Art. 5 Abs. 9 (die geschlossene Aufzählung `AnhangIIWare` bildet nur den
  Amtsblattstand vom 10. 7. 2024 ab).
* Angemessenheit von Preis und Reparaturfrist (Art. 5 Abs. 2 Buchst. a und b), Leihware während
  der Reparatur (Abs. 2 Buchst. c), Angebot einer überholten Ware bei Unmöglichkeit (Abs. 2
  Buchst. d), Untervergabe von Reparaturen (Abs. 1 Satz 3 und Abs. 3 Satz 4), angemessene Preise
  für Ersatzteile und Werkzeuge (Abs. 4), Richtpreise auf einer frei zugänglichen Website (Abs. 5)
  und freie Wahl des Reparaturbetriebs durch den Verbraucher (Abs. 8).
* Besondere Anforderungen der Rechtsakte nach Anhang II sowie das Unions- und nationale Recht zum
  Schutz der Rechte des geistigen Eigentums (Art. 5 Abs. 6 Satz 3).
* Weitere Änderungen der Richtlinie (EU) 2019/771 durch Art. 16 Nr. 1 (Art. 7 Abs. 1 Buchst. d),
  Nr. 3 (neuer Art. 13 Abs. 2a: Informationspflicht des Verkäufers über Wahlrecht und mögliche
  Haftungsverlängerung) und Nr. 4 (Art. 14 Abs. 1: Leihware und überholte Ersatzware).
* Nationale Umsetzungsdetails, eigenständige nationale Ansprüche, richtlinienkonforme Auslegung,
  vertikale Direktwirkung sowie Staatshaftung bei fehlender oder verspäteter Umsetzung.
-/

namespace EuLawLean.RechtAufReparatur

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20260731` für den 31. Juli 2026). -/
abbrev DatumZahl := Nat

/-- Richtlinie (EU) 2024/1799 zur Förderung der Reparatur von Waren (gebräuchlich: Recht auf
    Reparatur). -/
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

def art5_6_satz2 : Zitat := zitat "32024L1799" "Art. 5 Abs. 6"
  "Die Hersteller behindern insbesondere die Verwendung von Originalersatzteilen, gebrauchten \
  Ersatzteilen, kompatiblen Ersatzteilen oder Ersatzteilen, die mittels 3D-Druck hergestellt wurden, \
  durch unabhängige Reparaturbetriebe nicht, wenn diese Ersatzteile den Anforderungen des \
  Unionsrechts bzw. des nationalen Rechts, beispielsweise den Anforderungen an die Produktsicherheit \
  oder in Bezug auf das geistige Eigentum, entsprechen."

def art5_6_satz3 : Zitat := zitat "32024L1799" "Art. 5 Abs. 6"
  "Dieser Absatz gilt unbeschadet der besonderen Anforderungen der in Anhang II aufgeführten \
  Rechtsakte der Union und unbeschadet des Unionsrechts und des nationalen Rechts zum Schutz der \
  Rechte des geistigen Eigentums."

def art5_7 : Zitat := zitat "32024L1799" "Art. 5 Abs. 7"
  "Der Hersteller darf die Reparatur von Waren, die unter die in Anhang II aufgeführten Rechtsakte \
  der Union fallen, nicht allein deshalb ablehnen, weil eine frühere Reparatur von anderen \
  Reparaturbetrieben oder anderen Personen vorgenommen wurde."

def art14_1 : Zitat := zitat "32024L1799" "Art. 14 Abs. 1"
  "Sofern diese Richtlinie nichts anderes bestimmt, ist jede vertragliche Vereinbarung, die die \
  Anwendung nationaler Maßnahmen zur Umsetzung dieser Richtlinie zum Nachteil des Verbrauchers \
  ausschließt, davon abweicht oder deren Wirkungen abändert, für den Verbraucher nicht verbindlich."

def art14_2 : Zitat := zitat "32024L1799" "Art. 14 Abs. 2"
  "Diese Richtlinie hindert den Reparaturbetrieb nicht daran, den Verbrauchern Vertragsbedingungen \
  anzubieten, die über den in dieser Richtlinie vorgesehenen Schutz hinausgehen."

def art16_10_2a : Zitat := zitat "32024L1799" "Art. 16"
  "Erfolgt gemäß Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe, um den vertragsgemäßen Zustand \
  der Waren herzustellen, so wird der Haftungszeitraum einmal um zwölf Monate verlängert."

def art16_10_3 : Zitat := zitat "32024L1799" "Art. 16"
  "Die Mitgliedstaaten können längere Fristen beibehalten oder einführen als in den Absätzen 1, 2 \
  und 2a vorgesehen."

def art16_10_5a : Zitat := zitat "32024L1799" "Art. 16"
  "Die Mitgliedstaaten, die entweder keine festen Fristen für die Haftung des Verkäufers nach \
  Absatz 3 festlegen oder lediglich eine Verjährungsfrist für die Abhilfen nach Absatz 5 vorsehen, \
  können von Absatz 2a unter der Voraussetzung abweichen, dass sie gewährleisten, dass die Haftung \
  des Verkäufers oder die Verjährungsfrist für die Abhilfen im Falle einer Nachbesserung mindestens \
  drei Jahre beträgt."

def art21_stichtag : Zitat := zitat "32024L1799" "Art. 21"
  "Artikel 16 dieser Richtlinie gilt nicht für Kaufverträge, die vor dem 31. Juli 2026 geschlossen \
  wurden."

def art22_umsetzung_frist : Zitat := zitat "32024L1799" "Art. 22 Abs. 1"
  "Die Mitgliedstaaten setzen die erforderlichen Rechts- und Verwaltungsvorschriften in Kraft, die \
  erforderlich sind, um dieser Richtlinie spätestens bis zum 31. Juli 2026 nachzukommen."

def art22_umsetzung : Zitat := zitat "32024L1799" "Art. 22 Abs. 1"
  "Die Mitgliedstaaten wenden diese Vorschriften ab dem 31. Juli 2026 an."

def art24_adressaten : Zitat := zitat "32024L1799" "Art. 24"
  "Diese Richtlinie ist an die Mitgliedstaaten gerichtet."

def anhang2_1 : Zitat := zitat "32024L1799" "Anhang II"
  "Haushaltswaschmaschinen und Haushaltswaschtrockner: Verordnung (EU) 2019/2023 der Kommission"

def anhang2_2 : Zitat := zitat "32024L1799" "Anhang II"
  "Haushaltsgeschirrspüler: Verordnung (EU) 2019/2022 der Kommission"

def anhang2_3 : Zitat := zitat "32024L1799" "Anhang II"
  "Kühlgeräte: Verordnung (EU) 2019/2019 der Kommission"

def anhang2_4 : Zitat := zitat "32024L1799" "Anhang II"
  "Elektronische Displays: Verordnung (EU) 2019/2021 der Kommission"

def anhang2_5 : Zitat := zitat "32024L1799" "Anhang II"
  "Schweißgeräte: Verordnung (EU) 2019/1784 der Kommission"

def anhang2_6 : Zitat := zitat "32024L1799" "Anhang II"
  "Staubsauger: Verordnung (EU) Nr. 666/2013 der Kommission"

def anhang2_7 : Zitat := zitat "32024L1799" "Anhang II"
  "Server und Datenspeicherprodukte: Verordnung (EU) 2019/424 der Kommission"

def anhang2_8 : Zitat := zitat "32024L1799" "Anhang II"
  "Mobiltelefone, schnurlose Telefone und Slate-Tablets: Verordnung (EU) 2023/1670 der Kommission"

def anhang2_9 : Zitat := zitat "32024L1799" "Anhang II"
  "Haushaltswäschetrockner: Verordnung (EU) 2023/2533 der Kommission"

def anhang2_10 : Zitat := zitat "32024L1799" "Anhang II"
  "Waren, die Batterien für leichte Verkehrsmittel enthalten: Verordnung (EU) 2023/1542 des \
  Europäischen Parlaments und des Rates"

/-- Warenkategorien nach Anhang II der Richtlinie (EU) 2024/1799 (Amtsblattstand vom 10. 7. 2024;
    künftige Erweiterungen durch delegierte Rechtsakte nach Art. 5 Abs. 9 nicht modelliert). -/
inductive AnhangIIWare where
  | haushaltswaschmaschineOderWaschtrockner
  | haushaltsgeschirrspueler
  | kuehlgeraet
  | elektronischesDisplay
  | schweissgeraet
  | staubsauger
  | serverUndDatenspeicherprodukt
  | mobiltelefonSchnurlosesTelefonOderSlateTablet
  | haushaltswaeschetrockner
  | wareMitLeichtverkehrsmittelBatterie
  | nichtInAnhangII
deriving DecidableEq, Repr

/-- Wirtschaftsakteur in der Erfüllungskaskade nach Art. 5 Abs. 1 und 3. -/
inductive VerpflichteterAkteur where
  | hersteller
  | bevollmaechtigter
  | importeur
  | vertreiber
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1 und 3: Welcher in der Union niedergelassene Wirtschaftsakteur erfüllt dem
    Verbraucher gegenüber die Reparaturverpflichtung?
    Lesart: Nach Art. 5 Abs. 3 „erfüllt“ bei einem Drittlandshersteller nacheinander der
    Bevollmächtigte, der Importeur oder der Vertreiber die Verpflichtung des Herstellers; primär
    Verpflichteter nach Abs. 1 bleibt der Hersteller (die Funktion bestimmt den in der Union zur
    Erfüllung heranzuziehenden Akteur; Untervergabe nach Abs. 1 Satz 3 und Abs. 3 Satz 4 nicht
    modelliert). -/
def verpflichteterAkteur (herstellerInUnion hatBevollmaechtigten hatImporteur : Bool) :
    VerpflichteterAkteur :=
  if herstellerInUnion then .hersteller
  else if hatBevollmaechtigten then .bevollmaechtigter
  else if hatImporteur then .importeur
  else .vertreiber

/-- Art. 1 Abs. 2–3, Art. 5 Abs. 1, Art. 22 Abs. 1 und Art. 24: Besteht nach dem gemäß RL (EU)
    2024/1799 umgesetzten nationalen Recht auf Verlangen des Verbrauchers ein Reparaturanspruch
    gegen den Hersteller (bzw. den nach Art. 5 Abs. 3 zur Erfüllung heranzuziehenden Akteur)?
    * `stichtag < 20260731`: Vor dem Anwendungsstichtag (31. Juli 2026) verlangt die Richtlinie
      keine Anwendung (`nein`; etwaiges früheres nationales Recht nicht modelliert).
    * `ausserhalbVerkaeuferhaftung`: Art. 1 Abs. 2 verlangt einen Mangel außerhalb der
      Verkäuferhaftung gemäß Art. 10 RL (EU) 2019/771 (`some false` → `nein`, `none` → `offen`).
    * `umgesetzt`: Als Richtlinie (Art. 24) wirkt Art. 5 zwischen Privaten erst über nationales
      Umsetzungsrecht (`some true` → `ja`, `some false` → `nein` mangels unmittelbarer horizontaler
      Richtlinienwirkung, `none` → `offen`; eigenständiges nationales Recht oder Staatshaftung
      nicht modelliert). -/
def reparaturAnspruchArt5 (stichtag : DatumZahl) (umgesetzt : Option Bool) (istVerbraucher : Bool)
    (ausserhalbVerkaeuferhaftung : Option Bool) (ware : AnhangIIWare)
    (imUmfangAnhangII reparaturUnmoeglich : Bool) : Ergebnis :=
  if stichtag < 20260731 || !istVerbraucher then .nein
  else match ware with
    | .nichtInAnhangII => .nein
    | _ =>
      if !imUmfangAnhangII || reparaturUnmoeglich then .nein
      else match ausserhalbVerkaeuferhaftung with
        | some false => .nein
        | none => .offen
        | some true =>
          match umgesetzt with
          | some true => .ja
          | some false => .nein
          | none => .offen

/-- Art. 5 Abs. 6 Satz 1: Ist eine Vertragsklausel oder eine Hardware- bzw. Softwaretechnik, die
    die Reparatur einer Anhang-II-Ware behindert (als im Normtext nicht genanntes Auslegungsbeispiel
    etwa sog. Teile-Pairing), nach dem umzusetzenden Recht zulässig?
    * `some false`: Keine Rechtfertigung durch legitime und objektive Faktoren → unzulässig (`nein`).
    * `some true`: Rechtfertigung durch legitime und objektive Faktoren (z. B. Schutz geistigen
      Eigentums) steht fest → nach Satz 1 zulässig (`ja`), unbeschadet der besonderen Anforderungen
      der Rechtsakte nach Anhang II und des Rechts des geistigen Eigentums (Satz 3).
    * `none`: Rechtfertigung im Einzelfall nicht geklärt (`offen`). -/
def reparaturBehinderungZulaessig (durchLegitimenObjektivenFaktorGerechtfertigt : Option Bool) :
    Ergebnis :=
  match durchLegitimenObjektivenFaktorGerechtfertigt with
  | some false => .nein
  | some true => .ja
  | none => .offen

/-- Art. 5 Abs. 6 Satz 2 und 3: Darf der Hersteller die Verwendung von Originalersatzteilen,
    gebrauchten Ersatzteilen, kompatiblen Ersatzteilen oder mittels 3D-Druck hergestellten
    Ersatzteilen durch unabhängige Reparaturbetriebe behindern?
    * `teilRechtskonform = some true`: Die Ersatzteile entsprechen den Anforderungen des Unions-
      und nationalen Rechts (einschließlich Produktsicherheit, geistigem Eigentum und etwaiger
      besonderer Anforderungen nach Anhang II gemäß Satz 3) → Behinderung unzulässig (`nein`).
    * `some false` oder `none`: Das besondere Verbot nach Satz 2 greift nicht bzw. seine
      Voraussetzungen stehen nicht fest; die Beurteilung richtet sich nach sonstigem Unions- und
      nationalem Recht bzw. Satz 1 (`offen`). -/
def ersatzteilBehinderungZulaessig (teilRechtskonform : Option Bool) : Ergebnis :=
  match teilRechtskonform with
  | some true => .nein
  | some false => .offen
  | none => .offen

/-- Art. 5 Abs. 1 Satz 2 und Abs. 7: Darf der Hersteller die Reparatur einer unter Anhang II
    fallenden Ware nach dem umzusetzenden Recht ablehnen?
    * `reparaturUnmoeglich = true`: Befreiung von der Reparaturpflicht nach Art. 5 Abs. 1 Satz 2 →
      Ablehnung zulässig (`ja`).
    * `reparaturUnmoeglich = false` und `nurWegenFruehererFremdreparatur = true`: Ablehnung allein
      wegen einer früheren Reparatur durch andere Reparaturbetriebe oder andere Personen ist nach
      Art. 5 Abs. 7 unzulässig (`nein`).
    * `reparaturUnmoeglich = false` und `nurWegenFruehererFremdreparatur = false`: Andere
      Ablehnungsgründe werden hier nicht entschieden (`offen`; rein wirtschaftliche Gründe tragen
      nach ErwG 24 keine Ablehnung). -/
def ablehnungWegenFremdreparatur (nurWegenFruehererFremdreparatur reparaturUnmoeglich : Bool) :
    Ergebnis :=
  if reparaturUnmoeglich then .ja
  else if nurWegenFruehererFremdreparatur then .nein
  else .offen

/-- Art. 14 Abs. 1 und 2: Ist eine vertragliche Vereinbarung, die die Anwendung nationaler
    Maßnahmen zur Umsetzung dieser Richtlinie ausschließt, davon abweicht oder deren Wirkungen
    abändert, für den Verbraucher verbindlich?
    * `durchRichtlinieZugelassen = true`: Vorbehalt „Sofern diese Richtlinie nichts anderes
      bestimmt“ (Abs. 1) → Verbindlichkeit richtet sich nach nationalem Vertragsrecht (`offen`).
    * `durchRichtlinieZugelassen = false` und `zumNachteilDesVerbrauchers = true`: Für den
      Verbraucher nicht verbindlich (`nein`).
    * `zumNachteilDesVerbrauchers = false`: Günstigere Bedingungen werden durch die Richtlinie
      nicht gehindert (Abs. 2); ob sie wirksam vereinbart und verbindlich sind, bestimmt das
      nationale Vertragsrecht (`offen`). -/
def abweichendeKlauselVerbindlich (durchRichtlinieZugelassen zumNachteilDesVerbrauchers : Bool) :
    Ergebnis :=
  if durchRichtlinieZugelassen then .offen
  else if zumNachteilDesVerbrauchers then .nein
  else .offen

/-- Nationales Fristensystem im Sinne von Art. 10 Abs. 1–5a RL (EU) 2019/771 (i. d. F. Art. 16
    Nr. 2 RL (EU) 2024/1799):
    * `festeHaftungsfrist`: Mitgliedstaat legt eine feste gesetzliche Haftungsfrist fest (24 Monate
      nach Abs. 1–2 oder eine längere feste Frist nach Abs. 3, z. B. 36 Monate). Eine Abweichung
      nach Art. 10 Abs. 5a ist hier **unzulässig** — bei Nachbesserung greift zwingend die additive
      12-Monats-Verlängerung nach Abs. 2a (`basisMonate + 12`, also z. B. 48 Monate bei
      36-monatiger Basisfrist).
    * `keineFesteHaftungsfristAbs3`: Mitgliedstaat legt *keine feste* Haftungsfrist nach Abs. 3
      fest; eine Abweichung von Abs. 2a nach Abs. 5a ist zulässig, sofern mindestens 3 Jahre
      (36 Monate) gewährleistet werden.
    * `reineVerjaehrungsfristAbs5`: Mitgliedstaat sieht *lediglich eine Verjährungsfrist* nach
      Abs. 5 vor; eine Abweichung von Abs. 2a nach Abs. 5a ist zulässig, sofern die
      Verjährungsfrist im Falle einer Nachbesserung mindestens 3 Jahre (36 Monate) beträgt. -/
inductive FristensystemArt10 where
  | festeHaftungsfrist
  | keineFesteHaftungsfristAbs3
  | reineVerjaehrungsfristAbs5
deriving DecidableEq, Repr

/-- Art. 16 Nr. 2 Buchst. c (Art. 10 Abs. 5a RL (EU) 2019/771): Steht einem Mitgliedstaat mit dem
    Fristensystem `system` die Abweichungsmöglichkeit von Art. 10 Abs. 2a nach Art. 10 Abs. 5a
    überhaupt offen? Nur bei fehlender fester Haftungsfrist nach Abs. 3 oder reiner
    Verjährungsfrist nach Abs. 5 (`true`), *nicht* bei fester Haftungsfrist (`false`). -/
def abs5aAbweichungZulaessig (system : FristensystemArt10) : Bool :=
  match system with
  | .festeHaftungsfrist => false
  | .keineFesteHaftungsfristAbs3 => true
  | .reineVerjaehrungsfristAbs5 => true

/-- Art. 16 Nr. 2 (Art. 10 Abs. 2a, 3 und 5a RL (EU) 2019/771) i. V. m. Art. 21: Unionsrechtliche
    Mindesthaftungsdauer des Verkäufers in Monaten als Vorgabe für das umzusetzende nationale Recht
    (längere nationale Fristen nach Art. 10 Abs. 3 RL (EU) 2019/771 bleiben unberührt).
    * Vor Vertragsschluss am 31. Juli 2026 (`vertragsschluss < 20260731`) gilt Art. 16 nicht
      (Art. 21): es verbleibt bei `basisMonate`.
    * Zu `nachbesserungErfolgt`: Art. 10 Abs. 2a knüpft am Wortlaut nach an „Erfolgt gemäß
      Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe“, während ErwG 40 auf die Wahl der
      Reparatur durch den Verbraucher abstellt („sofern der Verbraucher die Reparatur als Abhilfe
      … wählt“).
    * Bei fester Haftungsfrist (`system = .festeHaftungsfrist`, einschließlich einer festen
      längeren Frist wie 36 Monate nach Art. 10 Abs. 3) ist eine Abweichung nach Art. 10 Abs. 5a
      ausgeschlossen (`abs5aAbweichungZulaessig = false`): Die Mindesthaftungsdauer verlängert sich
      unabhängig von `weichtNachAbs5aAb` zwingend einmalig additiv um 12 Monate (`basisMonate + 12`).
    * Nur bei zulässiger nationaler Abweichung nach Art. 10 Abs. 5a
      (`weichtNachAbs5aAb = true` und `system ∈ {.keineFesteHaftungsfristAbs3, .reineVerjaehrungsfristAbs5}`)
      verlangt die Richtlinie statt der 12-Monats-Verlängerung eine Haftungs- bzw. Verjährungsfrist
      von mindestens 3 Jahren (36 Monaten; bestehende längere Fristen bleiben unberührt). -/
def haftungsDauerMonate (vertragsschluss : DatumZahl) (system : FristensystemArt10)
    (basisMonate : Nat) (nachbesserungErfolgt bereitsVerlaengert weichtNachAbs5aAb : Bool) : Nat :=
  if vertragsschluss < 20260731 then basisMonate
  else if !nachbesserungErfolgt || bereitsVerlaengert then basisMonate
  else if weichtNachAbs5aAb && abs5aAbweichungZulaessig system then Nat.max basisMonate 36
  else basisMonate + 12

/-- Art. 16 Nr. 2 Buchst. c (Art. 10 Abs. 5a RL (EU) 2019/771): Erfüllt eine nationale Haftungs-
    oder Verjährungsfrist (in Monaten) im Fall einer Nachbesserung die unionsrechtliche
    Mindestdauer von drei Jahren (36 Monaten) als Voraussetzung der Abweichung von Abs. 2a? -/
def abs5aMindestdauerErfuellt (monate : Nat) : Bool :=
  monate ≥ 36

-- Schwellen- und Grenzsätze --

theorem verpflichtetenkette_stufen :
    verpflichteterAkteur true true true = .hersteller ∧
    verpflichteterAkteur false true true = .bevollmaechtigter ∧
    verpflichteterAkteur false false true = .importeur ∧
    verpflichteterAkteur false false false = .vertreiber := by
  decide

theorem anspruch_grenzen :
    reparaturAnspruchArt5 20260730 (some true) true (some true)
      .haushaltswaschmaschineOderWaschtrockner true false = .nein ∧
    reparaturAnspruchArt5 20260731 (some true) true (some true)
      .haushaltswaschmaschineOderWaschtrockner true false = .ja ∧
    reparaturAnspruchArt5 20260731 (some false) true (some true)
      .haushaltswaschmaschineOderWaschtrockner true false = .nein ∧
    reparaturAnspruchArt5 20260731 none true (some true)
      .haushaltswaschmaschineOderWaschtrockner true false = .offen ∧
    reparaturAnspruchArt5 20260731 (some true) true (some false)
      .haushaltswaschmaschineOderWaschtrockner true false = .nein ∧
    reparaturAnspruchArt5 20260731 (some true) true none
      .haushaltswaschmaschineOderWaschtrockner true false = .offen ∧
    reparaturAnspruchArt5 20260731 (some true) true (some true)
      .haushaltswaschmaschineOderWaschtrockner false false = .nein ∧
    reparaturAnspruchArt5 20260731 (some true) true (some true)
      .haushaltswaschmaschineOderWaschtrockner true true = .nein ∧
    reparaturAnspruchArt5 20260731 (some true) true (some true)
      .nichtInAnhangII true false = .nein ∧
    reparaturAnspruchArt5 20260731 (some true) false (some true)
      .mobiltelefonSchnurlosesTelefonOderSlateTablet true false = .nein := by
  decide

/-- Alle vier Fallkombinationen zu Art. 5 Abs. 1 Satz 2 und Abs. 7. -/
theorem fremdreparatur_allein_kein_ablehnungsgrund :
    ablehnungWegenFremdreparatur true false = .nein ∧
    ablehnungWegenFremdreparatur false true = .ja ∧
    ablehnungWegenFremdreparatur true true = .ja ∧
    ablehnungWegenFremdreparatur false false = .offen := by
  decide

-- Definitionssätze zu Art. 5 Abs. 6 und Art. 14 Abs. 1–2 --

theorem behinderung_und_zwingender_charakter_definition :
    reparaturBehinderungZulaessig (some false) = .nein ∧
    reparaturBehinderungZulaessig (some true) = .ja ∧
    reparaturBehinderungZulaessig none = .offen ∧
    ersatzteilBehinderungZulaessig (some true) = .nein ∧
    ersatzteilBehinderungZulaessig (some false) = .offen ∧
    ersatzteilBehinderungZulaessig none = .offen ∧
    abweichendeKlauselVerbindlich false true = .nein ∧
    abweichendeKlauselVerbindlich false false = .offen ∧
    abweichendeKlauselVerbindlich true true = .offen ∧
    abweichendeKlauselVerbindlich true false = .offen := by
  decide

theorem haftungsverlaengerung_stichtag_und_einmaligkeit :
    haftungsDauerMonate 20260730 .festeHaftungsfrist 24 true false false = 24 ∧
    haftungsDauerMonate 20260731 .festeHaftungsfrist 24 true false false = 36 ∧
    haftungsDauerMonate 20260731 .festeHaftungsfrist 36 true true false = 36 ∧
    haftungsDauerMonate 20260731 .festeHaftungsfrist 24 false false false = 24 ∧
    -- Feste 36-Monats-Haftungsfrist nach Art. 10 Abs. 3: Abs. 5a unanwendbar → zwingend 48 Monate!
    haftungsDauerMonate 20260731 .festeHaftungsfrist 36 true false false = 48 ∧
    haftungsDauerMonate 20260731 .festeHaftungsfrist 36 true false true = 48 ∧
    -- Reine Verjährungsfrist (Abs. 5) bzw. keine feste Haftungsfrist (Abs. 3): Abs. 5a zulässig
    haftungsDauerMonate 20260731 .reineVerjaehrungsfristAbs5 24 true false true = 36 ∧
    haftungsDauerMonate 20260731 .reineVerjaehrungsfristAbs5 36 true false true = 36 ∧
    haftungsDauerMonate 20260731 .reineVerjaehrungsfristAbs5 48 true false true = 48 ∧
    haftungsDauerMonate 20260731 .keineFesteHaftungsfristAbs3 24 true false true = 36 ∧
    abs5aAbweichungZulaessig .festeHaftungsfrist = false ∧
    abs5aAbweichungZulaessig .keineFesteHaftungsfristAbs3 = true ∧
    abs5aAbweichungZulaessig .reineVerjaehrungsfristAbs5 = true ∧
    abs5aMindestdauerErfuellt 35 = false ∧
    abs5aMindestdauerErfuellt 36 = true := by
  decide

/-- Universeller Satz zu Art. 10 Abs. 2a, 3 und 5a RL (EU) 2019/771: Bei fester gesetzlicher
    Haftungsfrist (einschließlich längerer fester Fristen nach Art. 10 Abs. 3 wie 36 Monate)
    verlängert sich die Mindesthaftungsdauer ab dem 31. Juli 2026 bei erstmaliger Nachbesserung
    unabhängig von `weichtAb` stets additiv auf `b + 12` Monate. -/
theorem haftungsverlaengerung_formel (b : Nat) (weichtAb : Bool) :
    haftungsDauerMonate 20260731 .festeHaftungsfrist b true false weichtAb = b + 12 := by
  simp [haftungsDauerMonate, abs5aAbweichungZulaessig]

end EuLawLean.RechtAufReparatur
