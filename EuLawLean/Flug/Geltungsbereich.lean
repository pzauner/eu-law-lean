import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Fluggastrechte: Anwendungsbereich, Begriffe und Entfernungskategorien (VO (EG) Nr. 261/2004)

Fassung: Amtsblatt der EU Nr. L 046 vom 17. 2. 2004, S. 1–8 (`32004R0261`, in Kraft seit
17. Februar 2005 gemäß Art. 19; CELLAR-Abruf über `Accept: text/html`; Auszug aus der
HTML-Manifestation; diese gibt ü an vier Stellen als ue wieder (amtliches PDF: ›Erfüllt‹);
Zitate folgen dem Auszug).

Modelliert:
* Art. 1 Abs. 1: Mindestrechte bei Nichtbeförderung gegen den Willen, Annullierung und Verspätung.
* Art. 2 Buchst. b, c, j, k, l: Begriffsbestimmungen (ausführendes Luftfahrtunternehmen,
  Luftfahrtunternehmen der Gemeinschaft, Nichtbeförderung, Freiwilliger, Annullierung).
* Art. 3 Abs. 1 Buchst. a und b: Räumlicher Anwendungsbereich (Abflug in einem Mitgliedstaat sowie
  Abflug aus einem Drittstaat zu einem Flughafen in einem Mitgliedstaat bei einem
  Luftfahrtunternehmen der Gemeinschaft, sofern keine Gegen- oder Ausgleichs- und
  Unterstützungsleistungen im Drittstaat gewährt wurden; Abflüge aus EWR-Staaten und der Schweiz
  sowie EWR- oder Schweizer Luftfahrtunternehmen bleiben wegen der gesonderten völkerrechtlichen
  Abkommen ehrlich `offen`).
* Art. 3 Abs. 2 Buchst. a und b: Bestätigte Buchung und rechtzeitige Abfertigung (vorgegebene
  schriftlich mitgeteilte Zeit oder mangels Angabe spätestens 45 Minuten vor der veröffentlichten
  Abflugzeit; Ausnahme bei Annullierung nach Art. 5; Verlegung auf einen anderen Flug).
* Art. 3 Abs. 3: Ausschluss kostenloser oder nicht öffentlich verfügbarer reduzierter Tarife mit
  Rückausnahme für Kundenbindungs- und andere Werbeprogramme.
* Art. 3 Abs. 4: Beschränkung auf Motorluftfahrzeuge mit festen Tragflächen.
* Art. 3 Abs. 6 Satz 2: Ausschluss bei Annullierung einer Pauschalreise aus anderen Gründen als der
  Flugannullierung (Art. 3 Abs. 5 und Art. 3 Abs. 6 Satz 1 zitiert, ohne eigene Logik).
* Art. 6 Abs. 1, Art. 7 Abs. 1, 2 und 4: Gemeinsame Entfernungskategorien nach der Methode der
  Großkreisentfernung (≤ 1500 km; innergemeinschaftlich > 1500 km bzw. sonstig > 1500 km bis
  3500 km; sonstig > 3500 km).
* Art. 19 Satz 1: Inkrafttreten am 17. Februar 2005 (Art. 19 Satz 2 zur unmittelbaren Geltung
  zitiert, ohne eigene Logik).

Nicht modelliert:
* Art. 1 Abs. 2 und 3 (Sonderregelung und Aussetzung für den Flughafen Gibraltar) sowie die
  Einzelheiten der Ausdehnung auf EWR-Staaten (Norwegen, Island, Liechtenstein) und die Schweiz
  über das EWR-Abkommen bzw. das Luftverkehrsabkommen EU–Schweiz (führen in `territorialAnwendbar`
  ehrlich zu `Ergebnis.offen`).
* Tatsächliche Berechnung der Großkreisentfernung nach geographischen Koordinaten (die
  Großkreisentfernung in Kilometern wird als Parameter übergeben) sowie Sonderfragen bei
  zusammengesetzten Anschlussflügen nach Art. 2 Buchst. h und Art. 7 Abs. 1 Satz 2.
* Die Abgrenzung, ob im Drittstaat erhaltene Leistungen den Ausschluss nach Art. 3 Abs. 1 Buchst. b
  erfüllen (wird über `Option Bool` ehrlich abgebildet).
* Die übrigen Begriffsbestimmungen des Art. 2 (Buchst. a, d–i) sowie Durchsetzung, Sanktionen,
  Bericht und Aufhebung (Art. 13, 16–18).
-/

namespace EuLawLean.Flug

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20050217` für den 17. Februar 2005). -/
abbrev DatumZahl := Nat

/-- Verordnung (EG) Nr. 261/2004 über Ausgleichs- und Unterstützungsleistungen für Fluggäste. -/
def flugVO : Rechtsakt where
  celex := "32004R0261"
  kurz := "Fluggastrechte-VO"
  titel := "Verordnung (EG) Nr. 261/2004 über eine gemeinsame Regelung für Ausgleichs- und \
    Unterstützungsleistungen für Fluggäste im Fall der Nichtbeförderung und bei Annullierung oder \
    großer Verspätung von Flügen"
  fassung := "Amtsblatt Nr. L 046 vom 17. 2. 2004, S. 1–8"

def art1_1 : Zitat := zitat "32004R0261" "Art. 1 Abs. 1"
  "Durch diese Verordnung werden unter den in ihr genannten Bedingungen Mindestrechte für \
  Fluggäste in folgenden Fällen festgelegt: a) Nichtbeförderung gegen ihren Willen, \
  b) Annullierung des Flugs, c) Verspätung des Flugs."

def art2_b : Zitat := zitat "32004R0261" "Art. 2 Buchst. b"
  "\"ausführendes Luftfahrtunternehmen\" ein Luftfahrtunternehmen, das im Rahmen eines Vertrags mit \
  einem Fluggast oder im Namen einer anderen - juristischen oder natürlichen - Person, die mit dem \
  betreffenden Fluggast in einer Vertragsbeziehung steht, einen Flug durchführt oder durchzuführen \
  beabsichtigt;"

def art2_c : Zitat := zitat "32004R0261" "Art. 2 Buchst. c"
  "\"Luftfahrtunternehmen der Gemeinschaft\" ein Luftfahrtunternehmen mit einer gültigen \
  Betriebsgenehmigung, die von einem Mitgliedstaat gemäß der Verordnung (EWG) Nr. 2407/92 des \
  Rates vom 23. Juli 1992 über die Erteilung von Betriebsgenehmigungen an Luftfahrtunternehmen(5) \
  erteilt wurde;"

def art2_j : Zitat := zitat "32004R0261" "Art. 2 Buchst. j"
  "\"Nichtbeförderung\" die Weigerung, Fluggäste zu befördern, obwohl sie sich unter den in \
  Artikel 3 Absatz 2 genannten Bedingungen am Flugsteig eingefunden haben, sofern keine \
  vertretbaren Gründe für die Nichtbeförderung gegeben sind, z. B. im Zusammenhang mit der \
  Gesundheit oder der allgemeinen oder betrieblichen Sicherheit oder unzureichenden \
  Reiseunterlagen;"

def art2_k : Zitat := zitat "32004R0261" "Art. 2 Buchst. k"
  "\"Freiwilliger\" eine Person, die sich unter den in Artikel 3 Absatz 2 genannten Bedingungen am \
  Flugsteig eingefunden hat und dem Aufruf des Luftfahrtunternehmens nachkommt, gegen eine \
  entsprechende Gegenleistung von ihrer Buchung zurückzutreten;"

def art2_l : Zitat := zitat "32004R0261" "Art. 2 Buchst. l"
  "\"Annullierung\" die Nichtdurchführung eines geplanten Fluges, für den zumindest ein Platz \
  reserviert war."

def art3_1 : Zitat := zitat "32004R0261" "Art. 3 Abs. 1"
  "Diese Verordnung gilt a) für Fluggäste, die auf Flughäfen im Gebiet eines Mitgliedstaats, das \
  den Bestimmungen des Vertrags unterliegt, einen Flug antreten; b) sofern das ausführende \
  Luftfahrtunternehmen ein Luftfahrtunternehmen der Gemeinschaft ist, für Fluggäste, die von einem \
  Flughafen in einem Drittstaat einen Flug zu einem Flughafen im Gebiet eines Mitgliedstaats, das \
  den Bestimmungen des Vertrags unterliegt, antreten, es sei denn, sie haben in diesem Drittstaat \
  Gegen- oder Ausgleichs- und Unterstützungsleistungen erhalten."

def art3_2 : Zitat := zitat "32004R0261" "Art. 3 Abs. 2"
  "Absatz 1 gilt unter der Bedingung, dass die Fluggäste a) über eine bestätigte Buchung für den \
  betreffenden Flug verfügen und - außer im Fall einer Annullierung gemäß Artikel 5 - sich - wie \
  vorgegeben und zu der zuvor schriftlich (einschließlich auf elektronischem Wege) von dem \
  Luftfahrtunternehmen, dem Reiseunternehmen oder einem zugelassenen Reisevermittler angegebenen \
  Zeit zur Abfertigung einfinden oder, falls keine Zeit angegeben wurde, - spätestens 45 Minuten \
  vor der veröffentlichten Abflugzeit zur Abfertigung einfinden oder b) von einem \
  Luftfahrtunternehmen oder Reiseunternehmen von einem Flug, für den sie eine Buchung besassen, \
  auf einen anderen Flug verlegt wurden, ungeachtet des Grundes hierfür."

def art3_3 : Zitat := zitat "32004R0261" "Art. 3 Abs. 3"
  "Diese Verordnung gilt nicht für Fluggäste, die kostenlos oder zu einem reduzierten Tarif reisen, \
  der für die Öffentlichkeit nicht unmittelbar oder mittelbar verfügbar ist. Sie gilt jedoch für \
  Fluggäste mit Flugscheinen, die im Rahmen eines Kundenbindungsprogramms oder anderer \
  Werbeprogramme von einem Luftfahrtunternehmen oder Reiseunternehmen ausgegeben wurden."

def art3_4 : Zitat := zitat "32004R0261" "Art. 3 Abs. 4"
  "Diese Verordnung gilt nur für Fluggäste, die von Motorluftfahrzeugen mit festen Tragflächen \
  befördert werden."

def art3_5 : Zitat := zitat "32004R0261" "Art. 3 Abs. 5"
  "Diese Verordnung gilt für alle ausführenden Luftfahrtunternehmen, die Beförderungen für \
  Fluggäste im Sinne der Absätze 1 und 2 erbringen. Erfuellt ein ausführendes \
  Luftfahrtunternehmen, das in keiner Vertragsbeziehung mit dem Fluggast steht, Verpflichtungen im \
  Rahmen dieser Verordnung, so wird davon ausgegangen, dass es im Namen der Person handelt, die in \
  einer Vertragsbeziehung mit dem betreffenden Fluggast steht."

def art3_6 : Zitat := zitat "32004R0261" "Art. 3 Abs. 6"
  "Diese Verordnung lässt die aufgrund der Richtlinie 90/314/EWG bestehenden Fluggastrechte \
  unberührt. Diese Verordnung gilt nicht für Fälle, in denen eine Pauschalreise aus anderen Gründen \
  als der Annullierung des Fluges annulliert wird."

def art19_inkrafttreten : Zitat := zitat "32004R0261" "Art. 19"
  "Diese Verordnung tritt am 17. Februar 2005 in Kraft. Diese Verordnung ist in allen ihren Teilen \
  verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

/-- Entfernungskategorie nach Art. 6 Abs. 1, Art. 7 Abs. 1 und 2 (auf Grundlage der
    Großkreisentfernung nach Art. 7 Abs. 4). -/
inductive Entfernungskategorie where
  /-- Alle Flüge über eine Entfernung von 1500 km oder weniger (Buchst. a). -/
  | bis1500
  /-- Alle innergemeinschaftlichen Flüge über mehr als 1500 km sowie alle anderen Flüge über eine
      Entfernung zwischen 1500 km und 3500 km (Buchst. b). -/
  | mittelOderInnergemeinschaftlich
  /-- Alle nicht unter Buchst. a oder b fallenden Flüge, also außergemeinschaftliche Flüge über
      mehr als 3500 km (Buchst. c). -/
  | ueber3500Sonstig
deriving DecidableEq, Repr

/-- Einordnung einer Flugstrecke in die drei Entfernungskategorien der Art. 6 und 7 auf Basis der
    Großkreisentfernung in Kilometern (`grosskreisKm`) und der Eigenschaft als
    innergemeinschaftlicher Flug (`innergemeinschaftlich`). -/
def entfernungskategorie (grosskreisKm : Nat) (innergemeinschaftlich : Bool) :
    Entfernungskategorie :=
  if grosskreisKm ≤ 1500 then .bis1500
  else if innergemeinschaftlich || grosskreisKm ≤ 3500 then .mittelOderInnergemeinschaftlich
  else .ueber3500Sonstig

/-- Geographische Lage von Abflug- und Zielflughafen nach Art. 3 Abs. 1. -/
inductive Streckenart where
  /-- Abflug auf einem Flughafen im Gebiet eines EU-Mitgliedstaats, das dem Vertrag unterliegt
      (Art. 3 Abs. 1 Buchst. a). -/
  | abflugInMitgliedstaat
  /-- Abflug in einem EWR-Staat (Norwegen, Island, Liechtenstein) oder der Schweiz
      (völkerrechtliche Ausdehnung über EWR- oder Schweiz-Abkommen hier nicht modelliert → `offen`). -/
  | abflugEwrOderSchweiz
  /-- Abflug in einem echten Drittstaat (außerhalb EU/EWR/Schweiz) zu einem Flughafen im Gebiet
      eines EU-Mitgliedstaats (Art. 3 Abs. 1 Buchst. b). -/
  | drittstaatZuMitgliedstaat
  /-- Abflug und Ziel liegen beide in echten Drittstaaten außerhalb EU/EWR/Schweiz
      (nicht von Art. 3 Abs. 1 erfasst). -/
  | drittstaatZuDrittstaat
deriving DecidableEq, Repr

/-- Herkunft der Betriebsgenehmigung des ausführenden Luftfahrtunternehmens im Hinblick auf
    Art. 2 Buchst. c und Art. 3 Abs. 1 Buchst. b. -/
inductive LuftfahrtunternehmenHerkunft where
  /-- Luftfahrtunternehmen der Gemeinschaft mit Betriebsgenehmigung eines EU-Mitgliedstaats
      (Art. 2 Buchst. c). -/
  | gemeinschaft
  /-- Luftfahrtunternehmen mit Betriebsgenehmigung eines EWR-Staats (Norwegen, Island,
      Liechtenstein) oder der Schweiz (Ausdehnung über EWR- oder Schweiz-Abkommen nicht modelliert
      → `offen`). -/
  | ewrOderSchweiz
  /-- Luftfahrtunternehmen eines echten Drittstaats außerhalb EU/EWR/Schweiz. -/
  | drittstaat
deriving DecidableEq, Repr

/-- Erfüllung der Abfertigungsbedingung nach Art. 3 Abs. 2 Buchst. a. -/
inductive Abfertigung where
  /-- Der Fluggast fand sich wie vorgegeben zur schriftlich angegebenen Zeit zur Abfertigung ein. -/
  | angegebeneZeitEingehalten
  /-- Es wurde eine Abfertigungszeit schriftlich angegeben, die der Fluggast nicht einhielt. -/
  | angegebeneZeitVersaeumt
  /-- Es wurde keine Abfertigungszeit angegeben; der Fluggast fand sich `minutenVorAbflug` Minuten
      vor der veröffentlichten Abflugzeit ein (Frist: spätestens 45 Minuten vor Abflug). -/
  | keineZeitAngegeben (minutenVorAbflug : Nat)
deriving DecidableEq, Repr

/-- Tarifkategorie des Fluggastes nach Art. 3 Abs. 3. -/
inductive Tarifart where
  /-- Regulärer, der Öffentlichkeit unmittelbar oder mittelbar zugänglicher Tarif. -/
  | oeffentlichZugaenglich
  /-- Flugschein im Rahmen eines Kundenbindungs- oder Werbeprogramms (Art. 3 Abs. 3 Satz 2). -/
  | kundenbindungsOderWerbeprogramm
  /-- Kostenlos oder reduzierter Tarif, der für die Öffentlichkeit nicht verfügbar ist
      (Art. 3 Abs. 3 Satz 1). -/
  | kostenlosOderNichtOeffentlichReduziert
deriving DecidableEq, Repr

/-- Vollständiger Sachverhalt zur Prüfung des Anwendungsbereichs nach Art. 3 und Art. 19. -/
structure Anwendungsfall where
  /-- Datum des Fluges als `YYYYMMDD`. -/
  datum : DatumZahl
  /-- Geographische Streckenart nach Art. 3 Abs. 1. -/
  strecke : Streckenart
  /-- Herkunft der Betriebsgenehmigung des ausführenden Luftfahrtunternehmens
      (EU-Mitgliedstaat nach Art. 2 Buchst. c, EWR/Schweiz oder echter Drittstaat). -/
  unternehmen : LuftfahrtunternehmenHerkunft
  /-- Bei Drittstaatsabflug (Art. 3 Abs. 1 Buchst. b): Hat der Fluggast im Drittstaat Gegen- oder
      Ausgleichs- und Unterstützungsleistungen erhalten? (`none`, wenn ungeklärt). -/
  drittstaatsLeistungenErhalten : Option Bool
  /-- Bestätigte Buchung für den betreffenden Flug (Art. 3 Abs. 2 Buchst. a). -/
  bestaetigteBuchung : Bool
  /-- Fall einer Annullierung gemäß Art. 5 (entbindet vom Erscheinen zur Abfertigung). -/
  istAnnullierung : Bool
  /-- Angaben zur Abfertigung (Art. 3 Abs. 2 Buchst. a). -/
  abfertigung : Abfertigung
  /-- Verlegung von einem ursprünglichen Flug, für den eine bestätigte Buchung bestand, auf einen
      anderen Flug (Art. 3 Abs. 2 Buchst. b). -/
  aufAnderenFlugVerlegt : Bool
  /-- Tarifart des Flugscheins (Art. 3 Abs. 3). -/
  tarif : Tarifart
  /-- Beförderung durch ein Motorluftfahrzeug mit festen Tragflächen (Art. 3 Abs. 4). -/
  motorluftfahrzeugFesteTragflaechen : Bool
  /-- Pauschalreise aus anderem Grund als der Annullierung des Fluges annulliert (Art. 3 Abs. 6). -/
  pauschalreiseAnderweitigAnnulliert : Bool
deriving DecidableEq, Repr

/-- Art. 19: Zeitliche Geltung ab Inkrafttreten am 17. Februar 2005 (`20050217`). -/
def zeitlichAnwendbar (datum : DatumZahl) : Bool :=
  datum ≥ 20050217

/-- Art. 3 Abs. 1: Räumlicher Anwendungsbereich.
    * Abflug in einem EU-Mitgliedstaat (Buchst. a): gilt unabhängig von der Herkunft des
      Luftfahrtunternehmens (`ja`).
    * Abflug in einem EWR-Staat (Norwegen, Island, Liechtenstein) oder der Schweiz: völkerrechtliche
      Ausdehnung (EWR-Abkommen bzw. Luftverkehrsabkommen EU–Schweiz) nicht modelliert (`offen`).
    * Abflug in einem echten Drittstaat (außerhalb EU/EWR/Schweiz) zu einem Flughafen in einem
      EU-Mitgliedstaat (Buchst. b):
      - bei einem Luftfahrtunternehmen der Gemeinschaft: gilt, wenn im Drittstaat keine Gegen- oder
        Ausgleichs- und Unterstützungsleistungen erhalten wurden (`some false` → `ja`,
        `some true` → `nein`, `none` → `offen`);
      - bei einem EWR- oder Schweizer Luftfahrtunternehmen: `offen`;
      - bei einem echten Drittstaatsunternehmen: nicht erfasst (`nein`).
    * Echter Drittstaat (außerhalb EU/EWR/Schweiz) zu echtem Drittstaat: nicht erfasst (`nein`). -/
def territorialAnwendbar (strecke : Streckenart) (unternehmen : LuftfahrtunternehmenHerkunft)
    (drittstaatsLeistungenErhalten : Option Bool) : Ergebnis :=
  match strecke with
  | .abflugInMitgliedstaat => .ja
  | .abflugEwrOderSchweiz => .offen
  | .drittstaatZuDrittstaat => .nein
  | .drittstaatZuMitgliedstaat =>
    match unternehmen with
    | .drittstaat => .nein
    | .ewrOderSchweiz => .offen
    | .gemeinschaft =>
      match drittstaatsLeistungenErhalten with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-- Art. 3 Abs. 2 Buchst. a und b: Bedingung der bestätigten Buchung und rechtzeitigen Abfertigung
    (spätestens 45 Minuten vor der veröffentlichten Abflugzeit, falls keine Zeit angegeben wurde;
    ausgenommen Annullierung nach Art. 5; alternativ Verlegung auf einen anderen Flug).
    Hinweis zu `aufAnderenFlugVerlegt` (Art. 3 Abs. 2 Buchst. b): Eine Verlegung setzt nach dem
    Normtext eine bestätigte Buchung für den ursprünglichen Flug voraus, von dem der Fluggast
    verlegt wurde; `bestaetigteBuchung` bezieht sich demgegenüber auf den betreffenden Flug nach
    Buchst. a. -/
def buchungUndAbfertigungErfuellt (bestaetigteBuchung istAnnullierung aufAnderenFlugVerlegt : Bool)
    (abfertigung : Abfertigung) : Bool :=
  if aufAnderenFlugVerlegt then true
  else if !bestaetigteBuchung then false
  else if istAnnullierung then true
  else match abfertigung with
    | .angegebeneZeitEingehalten => true
    | .angegebeneZeitVersaeumt => false
    | .keineZeitAngegeben minutenVorAbflug => minutenVorAbflug ≥ 45

/-- Art. 3 Abs. 3: Tarifvoraussetzung (Ausschluss kostenloser oder nicht öffentlich verfügbarer
    reduzierter Tarife; Rückausnahme für Kundenbindungs- und andere Werbeprogramme). -/
def tarifErfasst : Tarifart → Bool
  | .oeffentlichZugaenglich => true
  | .kundenbindungsOderWerbeprogramm => true
  | .kostenlosOderNichtOeffentlichReduziert => false

/-- Art. 3 Abs. 1–4, 6 und Art. 19: Gesamtprüfung, ob die VO (EG) Nr. 261/2004 auf den Sachverhalt
    anwendbar ist. -/
def imAnwendungsbereich (f : Anwendungsfall) : Ergebnis :=
  if !zeitlichAnwendbar f.datum then .nein
  else if !f.motorluftfahrzeugFesteTragflaechen then .nein
  else if f.pauschalreiseAnderweitigAnnulliert then .nein
  else if !tarifErfasst f.tarif then .nein
  else if !buchungUndAbfertigungErfuellt f.bestaetigteBuchung f.istAnnullierung
      f.aufAnderenFlugVerlegt f.abfertigung then .nein
  else territorialAnwendbar f.strecke f.unternehmen
      f.drittstaatsLeistungenErhalten

-- Beispiele und Grenzfälle --

/-- Standardfall eines Abflugs aus einem Mitgliedstaat im Anwendungsbereich. -/
def beispielEuAbflug : Anwendungsfall where
  datum := 20250615
  strecke := .abflugInMitgliedstaat
  unternehmen := .drittstaat
  drittstaatsLeistungenErhalten := none
  bestaetigteBuchung := true
  istAnnullierung := false
  abfertigung := .keineZeitAngegeben 45
  aufAnderenFlugVerlegt := false
  tarif := .oeffentlichZugaenglich
  motorluftfahrzeugFesteTragflaechen := true
  pauschalreiseAnderweitigAnnulliert := false

theorem entfernungskategorie_grenzen :
    entfernungskategorie 1499 false = .bis1500 ∧
    entfernungskategorie 1500 false = .bis1500 ∧
    entfernungskategorie 1501 false = .mittelOderInnergemeinschaftlich ∧
    entfernungskategorie 3500 false = .mittelOderInnergemeinschaftlich ∧
    entfernungskategorie 3501 false = .ueber3500Sonstig ∧
    entfernungskategorie 1500 true = .bis1500 ∧
    entfernungskategorie 1501 true = .mittelOderInnergemeinschaftlich ∧
    entfernungskategorie 3501 true = .mittelOderInnergemeinschaftlich := by
  decide

theorem entfernung_innergemeinschaftlich_nie_langstrecke (km : Nat) :
    entfernungskategorie km true ≠ .ueber3500Sonstig := by
  unfold entfernungskategorie
  split <;> simp

theorem zeitlich_grenzen :
    zeitlichAnwendbar 20050216 = false ∧
    zeitlichAnwendbar 20050217 = true := by
  decide

theorem checkin_45_minuten_grenzen :
    buchungUndAbfertigungErfuellt true false false (.keineZeitAngegeben 44) = false ∧
    buchungUndAbfertigungErfuellt true false false (.keineZeitAngegeben 45) = true ∧
    buchungUndAbfertigungErfuellt true false false .angegebeneZeitEingehalten = true ∧
    buchungUndAbfertigungErfuellt true false false .angegebeneZeitVersaeumt = false ∧
    buchungUndAbfertigungErfuellt true true false (.keineZeitAngegeben 0) = true ∧
    buchungUndAbfertigungErfuellt false false false (.keineZeitAngegeben 60) = false ∧
    buchungUndAbfertigungErfuellt false false true .angegebeneZeitVersaeumt = true := by
  decide

-- Definitionssätze zu Art. 3 Abs. 1 --

theorem territorial_alle_faelle_definition :
    territorialAnwendbar .abflugInMitgliedstaat .drittstaat none = .ja ∧
    territorialAnwendbar .abflugEwrOderSchweiz .drittstaat none = .offen ∧
    territorialAnwendbar .abflugEwrOderSchweiz .ewrOderSchweiz none = .offen ∧
    territorialAnwendbar .drittstaatZuMitgliedstaat .gemeinschaft (some false) = .ja ∧
    territorialAnwendbar .drittstaatZuMitgliedstaat .gemeinschaft (some true) = .nein ∧
    territorialAnwendbar .drittstaatZuMitgliedstaat .gemeinschaft none = .offen ∧
    territorialAnwendbar .drittstaatZuMitgliedstaat .ewrOderSchweiz (some false) = .offen ∧
    territorialAnwendbar .drittstaatZuMitgliedstaat .drittstaat (some false) = .nein ∧
    territorialAnwendbar .drittstaatZuDrittstaat .gemeinschaft (some false) = .nein := by
  decide

-- Gesamtprüfung und Struktursätze --

theorem anwendungsbereich_beispiele_und_ausschluesse :
    imAnwendungsbereich beispielEuAbflug = .ja ∧
    imAnwendungsbereich { beispielEuAbflug with abfertigung := .keineZeitAngegeben 44 } = .nein ∧
    imAnwendungsbereich { beispielEuAbflug with
      tarif := .kostenlosOderNichtOeffentlichReduziert } = .nein ∧
    imAnwendungsbereich { beispielEuAbflug with
      tarif := .kundenbindungsOderWerbeprogramm } = .ja ∧
    imAnwendungsbereich { beispielEuAbflug with
      motorluftfahrzeugFesteTragflaechen := false } = .nein ∧
    imAnwendungsbereich { beispielEuAbflug with
      pauschalreiseAnderweitigAnnulliert := true } = .nein ∧
    imAnwendungsbereich { beispielEuAbflug with
      strecke := .abflugEwrOderSchweiz } = .offen ∧
    imAnwendungsbereich { beispielEuAbflug with
      strecke := .drittstaatZuMitgliedstaat,
      unternehmen := .gemeinschaft,
      drittstaatsLeistungenErhalten := some false } = .ja ∧
    imAnwendungsbereich { beispielEuAbflug with
      strecke := .drittstaatZuMitgliedstaat,
      unternehmen := .gemeinschaft,
      drittstaatsLeistungenErhalten := some true } = .nein ∧
    imAnwendungsbereich { beispielEuAbflug with
      strecke := .drittstaatZuMitgliedstaat,
      unternehmen := .gemeinschaft,
      drittstaatsLeistungenErhalten := none } = .offen ∧
    imAnwendungsbereich { beispielEuAbflug with
      strecke := .drittstaatZuMitgliedstaat,
      unternehmen := .ewrOderSchweiz,
      drittstaatsLeistungenErhalten := some false } = .offen ∧
    imAnwendungsbereich { beispielEuAbflug with
      strecke := .drittstaatZuMitgliedstaat,
      unternehmen := .drittstaat,
      drittstaatsLeistungenErhalten := some false } = .nein := by
  decide

/-- Reine Drittstaatsflüge zwischen echten Drittstaaten (außerhalb EU, EWR und Schweiz) sind
    unabhängig von den übrigen Merkmalen nicht von Art. 3 Abs. 1 erfasst. -/
theorem drittstaat_zu_drittstaat_nie_erfasst (f : Anwendungsfall)
    (h : f.strecke = .drittstaatZuDrittstaat) :
    imAnwendungsbereich f = .nein := by
  unfold imAnwendungsbereich
  simp [h, territorialAnwendbar]

theorem annullierung_erfordert_keinen_checkin (a : Abfertigung) :
    buchungUndAbfertigungErfuellt true true false a = true := by
  simp [buchungUndAbfertigungErfuellt]

end EuLawLean.Flug
