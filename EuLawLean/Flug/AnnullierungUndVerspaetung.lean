import EuLawLean.Flug.Geltungsbereich

/-!
# Fluggastrechte: Nichtbeförderung, Annullierung und Verspätung (VO (EG) Nr. 261/2004)

Fassung: Amtsblatt der EU Nr. L 046 vom 17. 2. 2004, S. 1–8 (`32004R0261`).

Modelliert:
* Art. 4 Abs. 1–3 i. V. m. Art. 2 Buchst. j und k: Vorrang der Freiwilligensuche, Rechte
  Freiwilliger (vereinbarte Gegenleistung und Art. 8) sowie unfreiwillige Nichtbeförderung
  (Ausgleich nach Art. 7, Unterstützung nach Art. 8 und Betreuung nach Art. 9, sofern keine
  vertretbaren Gründe nach Art. 2 Buchst. j vorliegen).
* Art. 5 Abs. 1–4: Rechtsfolgen der Annullierung (Art. 8 und Art. 9 einschließlich Hotel und
  Transfer bei Abflug am Folgetag), Befreiungstatbestände von der Ausgleichspflicht nach
  Art. 5 Abs. 1 Buchst. c Ziff. i–iii (≥ 14 Tage; 7–13 Tage bei Abflug ≤ 2 h früher und Ankunft
  ≤ 4 h später; < 7 Tage bei Abflug ≤ 1 h früher und Ankunft ≤ 2 h später), Entlastung bei
  unvermeidbaren außergewöhnlichen Umständen (Art. 5 Abs. 3) sowie Beweislast des
  Luftfahrtunternehmens für die Unterrichtung (Art. 5 Abs. 4).
* Art. 6 Abs. 1 und 2: Verspätungsschwellen beim Abflug (2 h / 3 h / 4 h je nach
  Entfernungskategorie) für Betreuung nach Art. 9 Abs. 1 Buchst. a und Abs. 2, Hotel/Transfer bei
  Abflug am Folgetag (Ziff. ii) sowie Erstattung nach Art. 8 Abs. 1 Buchst. a ab 5 Stunden
  Verspätung (Ziff. iii).
* Art. 11 Abs. 2: Anspruch von Personen mit eingeschränkter Mobilität, deren Begleitpersonen sowie
  unbegleiteten Kindern auf baldmögliche Betreuung nach Art. 9 bei Verspätung beliebiger Dauer.
* Art. 14 Abs. 2: Aushändigung eines schriftlichen Hinweises bei Nichtbeförderung, Annullierung
  oder Verspätung um mindestens zwei Stunden.

Lesarten zu Art. 6 und Art. 7 (Ausgleichszahlung bei großer Verspätung):
* `Lesart.wortlautArt6` bildet den **wörtlichen Verordnungstext** (`32004R0261.txt`) ab: Art. 6
  verweist bei Verspätungen ausschließlich auf Art. 9 und (ab 5 Stunden) auf Art. 8 Abs. 1
  Buchst. a, nicht aber auf den Ausgleichsanspruch nach Art. 7.
* `Lesart.eughSturgeon` bildet die **externe EuGH-Rechtsprechungs-Lesart** ab (EuGH, Urt. v.
  19. 11. 2009, verb. Rs. C-402/07 und C-432/07, *Sturgeon*; bestätigt u. a. durch EuGH, Urt. v.
  23. 10. 2012, verb. Rs. C-581/10 und C-629/10, *Nelson*): Diese Regelung steht **nicht** im
  Normtext von `32004R0261.txt`. Danach stehen Fluggäste verspäteter Flüge hinsichtlich des
  Ausgleichsanspruchs nach Art. 7 Fluggästen annullierter Flüge gleich, wenn sie ihr Endziel mit
  einer Ankunftsverspätung von mindestens drei Stunden (`≥ 180` Minuten) erreichen, sofern das
  Luftfahrtunternehmen keine unvermeidbaren außergewöhnlichen Umstände nach Art. 5 Abs. 3 nachweist.
* Beide Lesarten sind nebeneinander modelliert; der Satz `wortlaut_vs_sturgeon_weichen_ab` weist
  ihre Abweichung ab 180 Minuten Ankunftsverspätung formal nach.

Nicht modelliert:
* Einzelfallwertung, ob konkrete Tatsachen „vertretbare Gründe“ nach Art. 2 Buchst. j oder
  „außergewöhnliche Umstände“ nebst Ergreifung „aller zumutbaren Maßnahmen“ nach Art. 5 Abs. 3
  (vgl. ErwG 14–15) darstellen — beides wird als `Option Bool` übergeben und führt bei Unklarheit
  zu `Ergebnis.offen`.
* Rechtsfortbildungen des EuGH jenseits der 3-Stunden-Gleichstellung (etwa Vorverlegung eines
  Fluges um mehr als eine Stunde als Annullierung, genaue Bestimmung der Ankunftszeit beim Öffnen
  der Flugzeugtüren oder Einzelheiten der *Sturgeon*-Kürzung bei Flügen > 3500 km zwischen 3 h
  und 4 h).
* Einzelheiten zur „nach vernünftigem Ermessen“ absehbaren Verzögerung (Art. 4 Abs. 1, Art. 6
  Abs. 1) sowie Einschränkungen der Betreuung nach ErwG 18.
-/

namespace EuLawLean.Flug

open EuLawLean

def art4_1 : Zitat := zitat "32004R0261" "Art. 4 Abs. 1"
  "Ist für ein ausführendes Luftfahrtunternehmen nach vernünftigem Ermessen absehbar, dass \
  Fluggästen die Beförderung zu verweigern ist, so versucht es zunächst, Fluggäste gegen eine \
  entsprechende Gegenleistung unter Bedingungen, die zwischen dem betreffenden Fluggast und dem \
  ausführenden Luftfahrtunternehmen zu vereinbaren sind, zum freiwilligen Verzicht auf ihre \
  Buchungen zu bewegen. Die Freiwilligen sind gemäß Artikel 8 zu unterstützen, wobei die \
  Unterstützungsleistungen zusätzlich zu dem in diesem Absatz genannten Ausgleich zu gewähren sind."

def art4_2 : Zitat := zitat "32004R0261" "Art. 4 Abs. 2"
  "Finden sich nicht genügend Freiwillige, um die Beförderung der verbleibenden Fluggäste mit \
  Buchungen mit dem betreffenden Flug zu ermöglichen, so kann das ausführende Luftfahrtunternehmen \
  Fluggästen gegen ihren Willen die Beförderung verweigern."

def art4_3 : Zitat := zitat "32004R0261" "Art. 4 Abs. 3"
  "Wird Fluggästen gegen ihren Willen die Beförderung verweigert, so erbringt das ausführende \
  Luftfahrtunternehmen diesen unverzüglich die Ausgleichsleistungen gemäß Artikel 7 und die \
  Unterstützungsleistungen gemäß den Artikeln 8 und 9."

def art5_1_ab : Zitat := zitat "32004R0261" "Art. 5 Abs. 1"
  "Bei Annullierung eines Fluges werden den betroffenen Fluggästen a) vom ausführenden \
  Luftfahrtunternehmen Unterstützungsleistungen gemäß Artikel 8 angeboten, b) vom ausführenden \
  Luftfahrtunternehmen Unterstützungsleistungen gemäß Artikel 9 Absatz 1 Buchstabe a) und Absatz 2 \
  angeboten und im Fall einer anderweitigen Beförderung, wenn die nach vernünftigem Ermessen zu \
  erwartende Abflugzeit des neuen Fluges erst am Tag nach der planmäßigen Abflugzeit des \
  annullierten Fluges liegt, Unterstützungsleistungen gemäß Artikel 9 Absatz 1 Buchstaben b) und c) \
  angeboten und"

def art5_1_c : Zitat := zitat "32004R0261" "Art. 5 Abs. 1"
  "c) vom ausführenden Luftfahrtunternehmen ein Anspruch auf Ausgleichsleistungen gemäß Artikel 7 \
  eingeräumt, es sei denn, i) sie werden über die Annullierung mindestens zwei Wochen vor der \
  planmäßigen Abflugzeit unterrichtet, oder ii) sie werden über die Annullierung in einem Zeitraum \
  zwischen zwei Wochen und sieben Tagen vor der planmäßigen Abflugzeit unterrichtet und erhalten \
  ein Angebot zur anderweitigen Beförderung, das es ihnen ermöglicht, nicht mehr als zwei Stunden \
  vor der planmäßigen Abflugzeit abzufliegen und ihr Endziel höchstens vier Stunden nach der \
  planmäßigen Ankunftszeit zu erreichen, oder iii) sie werden über die Annullierung weniger als \
  sieben Tage vor der planmäßigen Abflugzeit unterrichtet und erhalten ein Angebot zur \
  anderweitigen Beförderung, das es ihnen ermöglicht, nicht mehr als eine Stunde vor der \
  planmäßigen Abflugzeit abzufliegen und ihr Endziel höchstens zwei Stunden nach der planmäßigen \
  Ankunftszeit zu erreichen."

def art5_3 : Zitat := zitat "32004R0261" "Art. 5 Abs. 3"
  "Ein ausführendes Luftfahrtunternehmen ist nicht verpflichtet, Ausgleichszahlungen gemäß \
  Artikel 7 zu leisten, wenn es nachweisen kann, dass die Annullierung auf außergewöhnliche \
  Umstände zurückgeht, die sich auch dann nicht hätten vermeiden lassen, wenn alle zumutbaren \
  Maßnahmen ergriffen worden wären."

def art5_4 : Zitat := zitat "32004R0261" "Art. 5 Abs. 4"
  "Die Beweislast dafür, ob und wann der Fluggast über die Annullierung des Fluges unterrichtet \
  wurde, trägt das ausführende Luftfahrtunternehmen."

def art6_1 : Zitat := zitat "32004R0261" "Art. 6 Abs. 1"
  "Ist für ein ausführendes Luftfahrtunternehmen nach vernünftigem Ermessen absehbar, dass sich der \
  Abflug a) bei allen Flügen über eine Entfernung von 1500 km oder weniger um zwei Stunden oder \
  mehr oder b) bei allen innergemeinschaftlichen Flügen über eine Entfernung von mehr als 1500 km \
  und bei allen anderen Flügen über eine Entfernung zwischen 1500 km und 3500 km um drei Stunden \
  oder mehr oder c) bei allen nicht unter Buchstabe a) oder b) fallenden Flügen um vier Stunden \
  oder mehr gegenüber der planmäßigen Abflugzeit verzögert, so werden den Fluggästen vom \
  ausführenden Luftfahrtunternehmen i) die Unterstützungsleistungen gemäß Artikel 9 Absatz 1 \
  Buchstabe a) und Absatz 2 angeboten, ii) wenn die nach vernünftigem Ermessen zu erwartende \
  Abflugzeit erst am Tag nach der zuvor angekündigten Abflugzeit liegt, die \
  Unterstützungsleistungen gemäß Artikel 9 Absatz 1 Buchstaben b) und c) angeboten und, iii) wenn \
  die Verspätung mindestens fünf Stunden beträgt, die Unterstützungsleistungen gemäß Artikel 8 \
  Absatz 1 Buchstabe a) angeboten."

def art6_2 : Zitat := zitat "32004R0261" "Art. 6 Abs. 2"
  "Auf jeden Fall müssen die Unterstützungsleistungen innerhalb der vorstehend für die jeweilige \
  Entfernungskategorie vorgesehenen Fristen angeboten werden."

def art11_2 : Zitat := zitat "32004R0261" "Art. 11 Abs. 2"
  "Im Fall einer Nichtbeförderung, Annullierung oder Verspätung von beliebiger Dauer haben \
  Personen mit eingeschränkter Mobilität und deren Begleitpersonen sowie Kinder ohne Begleitung \
  Anspruch auf baldmögliche Betreuung gemäß Artikel 9."

def art14_2 : Zitat := zitat "32004R0261" "Art. 14 Abs. 2"
  "Ein ausführendes Luftfahrtunternehmen, das Fluggästen die Beförderung verweigert oder einen Flug \
  annulliert, händigt jedem betroffenen Fluggast einen schriftlichen Hinweis aus, in dem die Regeln \
  für Ausgleichs- und Unterstützungsleistungen gemäß dieser Verordnung dargelegt werden. Ferner \
  wird allen von einer Verspätung um mindestens zwei Stunden betroffenen Fluggästen ein \
  entsprechender Hinweis ausgehändigt."

-- Nichtbeförderung (Art. 4 i. V. m. Art. 2 Buchst. j, k) --

/-- Art. 4 Abs. 1 und 2: Darf das ausführende Luftfahrtunternehmen Fluggästen gegen ihren Willen
    die Beförderung verweigern? Voraussetzung ist, dass zuvor nach Freiwilligen gesucht wurde und
    sich nicht genügend Freiwillige gefunden haben. -/
def unfreiwilligeNichtbefoerderungZulaessig (freiwilligeGesucht genuegendFreiwillige : Bool) :
    Bool :=
  freiwilligeGesucht && !genuegendFreiwillige

/-- Rechtsfolgenpaket bei Nichtbeförderung nach Art. 4 Abs. 1 und 3. -/
structure NichtbefoerderungFolgen where
  /-- Anspruch auf Ausgleichsleistung nach Art. 7. -/
  ausgleichArt7 : Ergebnis
  /-- Anspruch auf Unterstützung (Erstattung/anderweitige Beförderung) nach Art. 8. -/
  unterstuetzungArt8 : Ergebnis
  /-- Anspruch auf Betreuungsleistungen nach Art. 9. -/
  betreuungArt9 : Ergebnis
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1 und 3 i. V. m. Art. 2 Buchst. j und k: Rechtsfolgen bei Nichtbeförderung im
    Anwendungsbereich der Verordnung.
    * `freiwilligerVerzicht = true` (Art. 4 Abs. 1): Der Freiwillige erhält Unterstützung nach
      Art. 8 zusätzlich zur vereinbarten Gegenleistung, jedoch keinen pauschalierten Ausgleich nach
      Art. 7 und keine Betreuung nach Art. 9 aus Art. 4 Abs. 1.
    * `freiwilligerVerzicht = false` (Art. 4 Abs. 3 i. V. m. Art. 2 Buchst. j): Gegen den Willen
      nicht beförderte Fluggäste erhalten unverzüglich Art. 7, Art. 8 und Art. 9, sofern keine
      vertretbaren Gründe für die Nichtbeförderung (z. B. Gesundheit, Sicherheit, unzureichende
      Reiseunterlagen) vorliegen (`some true` → `nein`, `none` → `offen`, `some false` → `ja`). -/
def nichtbefoerderungFolgen (freiwilligerVerzicht : Bool) (vertretbareGruende : Option Bool) :
    NichtbefoerderungFolgen :=
  if freiwilligerVerzicht then
    { ausgleichArt7 := .nein, unterstuetzungArt8 := .ja, betreuungArt9 := .nein }
  else
    match vertretbareGruende with
    | some true =>
      { ausgleichArt7 := .nein, unterstuetzungArt8 := .nein, betreuungArt9 := .nein }
    | some false =>
      { ausgleichArt7 := .ja, unterstuetzungArt8 := .ja, betreuungArt9 := .ja }
    | none =>
      { ausgleichArt7 := .offen, unterstuetzungArt8 := .offen, betreuungArt9 := .offen }

-- Annullierung (Art. 5) --

/-- Angebotene anderweitige Beförderung im Rahmen von Art. 5 Abs. 1 Buchst. c Ziff. ii und iii. -/
structure ErsatzflugAngebot where
  /-- Um wie viele Minuten vor der planmäßigen Abflugzeit fliegt der Ersatzflug ab?
      (0, wenn nicht früher). -/
  abflugFrueherMin : Nat
  /-- Um wie viele Minuten nach der planmäßigen Ankunftszeit erreicht der Ersatzflug das Endziel?
      (0, wenn pünktlich oder früher). -/
  ankunftSpaeterMin : Nat
deriving DecidableEq, Repr

/-- Nachweis der Unterrichtung über die Annullierung durch das ausführende Luftfahrtunternehmen
    nach Art. 5 Abs. 1 Buchst. c und Abs. 4. -/
inductive AnnullierungsUnterrichtung where
  /-- Das Luftfahrtunternehmen kann die Unterrichtung oder deren Zeitpunkt nicht nachweisen
      (Beweislast nach Art. 5 Abs. 4). -/
  | nichtNachgewiesen
  /-- Nachgewiesene Unterrichtung `tageVorher` volle Tage vor der planmäßigen Abflugzeit,
      gegebenenfalls verbunden mit einem Angebot zur anderweitigen Beförderung. -/
  | nachgewiesen (tageVorher : Nat) (ersatzflug : Option ErsatzflugAngebot)
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1 Buchst. c Ziff. i–iii und Abs. 4: Greift ein zeitlicher Ausschlussgrund gegen den
    Ausgleichsanspruch nach Art. 7?
    Wortlaut des deutschen Gesetzestextes (`32004R0261.txt`):
    * Ziff. i: mindestens zwei Wochen (`tageVorher ≥ 14`) vor planmäßigem Abflug → Ausschluss.
    * Ziff. ii: zwischen zwei Wochen und sieben Tagen (`7 ≤ tageVorher < 14`) mit Ersatzflug,
      der „nicht mehr als zwei Stunden“ (`≤ 120` Min) früher abfliegt und das Endziel „höchstens
      vier Stunden“ (`≤ 240` Min) später erreicht → Ausschluss.
    * Ziff. iii: weniger als sieben Tage (`tageVorher < 7`) mit Ersatzflug, der „nicht mehr als
      eine Stunde“ (`≤ 60` Min) früher abfliegt und das Endziel „höchstens zwei Stunden“ (`≤ 120`
      Min) später erreicht → Ausschluss. -/
def annullierungAusschlussArt5_1c : AnnullierungsUnterrichtung → Bool
  | .nichtNachgewiesen => false
  | .nachgewiesen tageVorher ersatzflug =>
    if tageVorher ≥ 14 then true
    else if tageVorher ≥ 7 then
      match ersatzflug with
      | some e => e.abflugFrueherMin ≤ 120 && e.ankunftSpaeterMin ≤ 240
      | none => false
    else
      match ersatzflug with
      | some e => e.abflugFrueherMin ≤ 60 && e.ankunftSpaeterMin ≤ 120
      | none => false

/-- Art. 5 Abs. 1 Buchst. c, Abs. 3 und Abs. 4: Besteht bei einer Annullierung im Anwendungsbereich
    der Verordnung ein Ausgleichsanspruch nach Art. 7?
    * Greift Art. 5 Abs. 1 Buchst. c Ziff. i–iii, besteht kein Anspruch (`nein`).
    * Weist das Luftfahrtunternehmen unvermeidbare außergewöhnliche Umstände nach Art. 5 Abs. 3
      nach (`some true`), besteht kein Anspruch (`nein`).
    * Steht fest, dass keine unvermeidbaren außergewöhnlichen Umstände vorliegen (`some false`),
      besteht der Anspruch (`ja`).
    * Ist Art. 5 Abs. 3 ungeklärt (`none`), bleibt das Ergebnis ehrlich `offen`. -/
def annullierungAusgleichArt7 (unterrichtung : AnnullierungsUnterrichtung)
    (aussergewoehnlicheUmstaendeUnvermeidbar : Option Bool) : Ergebnis :=
  if annullierungAusschlussArt5_1c unterrichtung then .nein
  else match aussergewoehnlicheUmstaendeUnvermeidbar with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Art. 5 Abs. 1 Buchst. a und b: Unterstützungs- und Betreuungsleistungen bei Annullierung
    (unabhängig von Unterrichtung und außergewöhnlichen Umständen nach Art. 5 Abs. 3). -/
structure AnnullierungBetreuungFolgen where
  /-- Unterstützung nach Art. 8 (Art. 5 Abs. 1 Buchst. a). -/
  unterstuetzungArt8 : Bool
  /-- Mahlzeiten, Erfrischungen und zwei Kommunikationen nach Art. 9 Abs. 1a und Abs. 2. -/
  mahlzeitenUndKommunikationArt9 : Bool
  /-- Hotelunterbringung und Transfer nach Art. 9 Abs. 1b und 1c bei anderweitiger Beförderung
      mit zu erwartendem Abflug erst am Tag nach dem planmäßigen Abflugtag. -/
  hotelUndTransferArt9 : Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1 Buchst. a und b: Bestimmung der Unterstützungs- und Betreuungsleistungen bei
    Annullierung. -/
def annullierungBetreuung (anderweitigeBefoerderung abflugAmFolgetag : Bool) :
    AnnullierungBetreuungFolgen where
  unterstuetzungArt8 := true
  mahlzeitenUndKommunikationArt9 := true
  hotelUndTransferArt9 := anderweitigeBefoerderung && abflugAmFolgetag

-- Verspätung (Art. 6, Art. 11 Abs. 2) und Sturgeon-Lesartentrennung --

/-- Art. 6 Abs. 1 Buchst. a–c: Abflugverspätungsschwelle in Minuten für Unterstützungs- und
    Betreuungsleistungen nach Entfernungskategorie (2 h = 120 Min, 3 h = 180 Min, 4 h = 240 Min). -/
def abflugVerspaetungSchwelleMin : Entfernungskategorie → Nat
  | .bis1500 => 120
  | .mittelOderInnergemeinschaftlich => 180
  | .ueber3500Sonstig => 240

/-- Art. 6 Abs. 1 Buchst. a–c und Ziff. i–iii sowie Art. 11 Abs. 2: Unterstützungs- und
    Betreuungsleistungen bei Verspätung (ohne Ausgleich nach Art. 7). -/
structure VerspaetungBetreuungFolgen where
  /-- Mahlzeiten, Erfrischungen und zwei Kommunikationen nach Art. 9 Abs. 1a und Abs. 2. -/
  mahlzeitenUndKommunikationArt9 : Bool
  /-- Hotelunterbringung und Transfer nach Art. 9 Abs. 1b und 1c bei zu erwartendem Abflug erst am
      Tag nach der zuvor angekündigten Abflugzeit (Art. 6 Abs. 1 Ziff. ii). -/
  hotelUndTransferArt9 : Bool
  /-- Erstattung der Flugscheinkosten (ggf. mit Rückflug) nach Art. 8 Abs. 1 Buchst. a ab fünf
      Stunden (300 Minuten) Verspätung (Art. 6 Abs. 1 Ziff. iii). -/
  erstattungArt8_1a : Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1 und Art. 11 Abs. 2: Bestimmung der Unterstützungs- und Betreuungsleistungen bei
    Verspätung.
    * Personen mit eingeschränkter Mobilität, deren Begleitpersonen sowie unbegleitete Kinder
      (`besondereBeduerftigkeit = true`) haben nach Art. 11 Abs. 2 bereits bei Verspätung beliebiger
      Dauer (`abflugVerspaetungMin > 0`) Anspruch auf Betreuung nach Art. 9.
    * Für alle übrigen Fluggäste greift Art. 6 Abs. 1 ab 120 / 180 / 240 Minuten Abflugverspätung;
      die Erstattung nach Art. 8 Abs. 1 Buchst. a greift ab 300 Minuten (5 Stunden). -/
def verspaetungBetreuung (k : Entfernungskategorie) (abflugVerspaetungMin : Nat)
    (abflugAmFolgetag besondereBeduerftigkeit : Bool) : VerspaetungBetreuungFolgen :=
  let schwelleErreicht := abflugVerspaetungMin ≥ abflugVerspaetungSchwelleMin k
  let betreuung := schwelleErreicht || (besondereBeduerftigkeit && abflugVerspaetungMin > 0)
  { mahlzeitenUndKommunikationArt9 := betreuung
    hotelUndTransferArt9 := betreuung && abflugAmFolgetag
    erstattungArt8_1a := abflugVerspaetungMin ≥ 300 }

/-- Auslegungslesart zur Frage, ob eine große Verspätung einen Ausgleichsanspruch nach Art. 7
    auslöst.
    * `wortlautArt6`: Strenger Wortlaut von Art. 6 in `32004R0261.txt` (kein Verweis auf Art. 7;
      nur Betreuung nach Art. 9 und ab 5 h Erstattung nach Art. 8 Abs. 1 Buchst. a).
    * `eughSturgeon`: **Externe EuGH-Rechtsprechungs-Lesart** (EuGH, Urt. v. 19. 11. 2009,
      verb. Rs. C-402/07 und C-432/07, *Sturgeon*; nicht im Text von `32004R0261.txt` enthalten):
      Ankunftsverspätung am Endziel von mindestens drei Stunden (`≥ 180` Minuten) begründet einen
      Ausgleichsanspruch nach Art. 7 wie bei einer Annullierung, vorbehaltlich außergewöhnlicher
      Umstände nach Art. 5 Abs. 3. -/
inductive Lesart where
  | wortlautArt6
  | eughSturgeon
deriving DecidableEq, Repr

/-- Art. 6 und Art. 7 unter ausdrücklicher Trennung von Wortlaut-Lesart (`Lesart.wortlautArt6`) und
    externer EuGH-*Sturgeon*-Lesart (`Lesart.eughSturgeon`). -/
def verspaetungAusgleichArt7 (l : Lesart) (ankunftsVerspaetungMin : Nat)
    (aussergewoehnlicheUmstaendeUnvermeidbar : Option Bool) : Ergebnis :=
  match l with
  | .wortlautArt6 => .nein
  | .eughSturgeon =>
    if ankunftsVerspaetungMin < 180 then .nein
    else match aussergewoehnlicheUmstaendeUnvermeidbar with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-- Art. 14 Abs. 2: Besteht die Pflicht zur Aushändigung eines schriftlichen Hinweises über die
    Fluggastrechte (bei Nichtbeförderung, Annullierung oder Verspätung um mindestens zwei Stunden)? -/
def schriftlicherHinweisPflichtArt14_2 (nichtbefoerderungOderAnnullierung : Bool)
    (verspaetungMin : Nat) : Bool :=
  nichtbefoerderungOderAnnullierung || verspaetungMin ≥ 120

-- Schwellen-, Grenz- und Struktursätze --

theorem nichtbefoerderung_vorrang_und_folgen :
    unfreiwilligeNichtbefoerderungZulaessig false false = false ∧
    unfreiwilligeNichtbefoerderungZulaessig true true = false ∧
    unfreiwilligeNichtbefoerderungZulaessig true false = true ∧
    (nichtbefoerderungFolgen true (some false)).ausgleichArt7 = .nein ∧
    (nichtbefoerderungFolgen true (some false)).unterstuetzungArt8 = .ja ∧
    (nichtbefoerderungFolgen false (some false)) =
      { ausgleichArt7 := .ja, unterstuetzungArt8 := .ja, betreuungArt9 := .ja } ∧
    (nichtbefoerderungFolgen false (some true)) =
      { ausgleichArt7 := .nein, unterstuetzungArt8 := .nein, betreuungArt9 := .nein } ∧
    (nichtbefoerderungFolgen false none) =
      { ausgleichArt7 := .offen, unterstuetzungArt8 := .offen, betreuungArt9 := .offen } := by
  decide

theorem annullierung_fristen_grenzen :
    -- Ziff. i: 13 Tage vs 14 Tage ohne Ersatzflug
    annullierungAusschlussArt5_1c (.nachgewiesen 13 none) = false ∧
    annullierungAusschlussArt5_1c (.nachgewiesen 14 none) = true ∧
    -- Ziff. ii (7–13 Tage): Abflug ≤ 120 Min früher und Ankunft ≤ 240 Min später
    annullierungAusschlussArt5_1c (.nachgewiesen 13 (some ⟨120, 240⟩)) = true ∧
    annullierungAusschlussArt5_1c (.nachgewiesen 7 (some ⟨120, 240⟩)) = true ∧
    annullierungAusschlussArt5_1c (.nachgewiesen 7 (some ⟨121, 240⟩)) = false ∧
    annullierungAusschlussArt5_1c (.nachgewiesen 7 (some ⟨120, 241⟩)) = false ∧
    -- Übergang 7 Tage (Ziff. ii) vs 6 Tage (Ziff. iii)
    annullierungAusschlussArt5_1c (.nachgewiesen 6 (some ⟨120, 240⟩)) = false ∧
    -- Ziff. iii (< 7 Tage): Abflug ≤ 60 Min früher und Ankunft ≤ 120 Min später
    annullierungAusschlussArt5_1c (.nachgewiesen 6 (some ⟨60, 120⟩)) = true ∧
    annullierungAusschlussArt5_1c (.nachgewiesen 0 (some ⟨60, 120⟩)) = true ∧
    annullierungAusschlussArt5_1c (.nachgewiesen 6 (some ⟨61, 120⟩)) = false ∧
    annullierungAusschlussArt5_1c (.nachgewiesen 6 (some ⟨60, 121⟩)) = false ∧
    -- Art. 5 Abs. 4: nicht nachgewiesene Unterrichtung
    annullierungAusschlussArt5_1c .nichtNachgewiesen = false := by
  decide

theorem annullierung_ausgleich_und_umstaende :
    annullierungAusgleichArt7 (.nachgewiesen 14 none) (some false) = .nein ∧
    annullierungAusgleichArt7 (.nachgewiesen 13 none) (some false) = .ja ∧
    annullierungAusgleichArt7 (.nachgewiesen 13 none) (some true) = .nein ∧
    annullierungAusgleichArt7 (.nachgewiesen 13 none) none = .offen ∧
    annullierungAusgleichArt7 .nichtNachgewiesen (some false) = .ja ∧
    annullierungAusgleichArt7 .nichtNachgewiesen (some true) = .nein ∧
    annullierungAusgleichArt7 .nichtNachgewiesen none = .offen := by
  decide

/-- Außergewöhnliche Umstände nach Art. 5 Abs. 3 lassen die Unterstützungs- und Betreuungsrechte
    nach Art. 5 Abs. 1 Buchst. a und b (Art. 8 und Art. 9) unberührt. -/
theorem annullierung_betreuung_stets_geschuldet (anderweitig folgetag : Bool) :
    (annullierungBetreuung anderweitig folgetag).unterstuetzungArt8 = true ∧
    (annullierungBetreuung anderweitig folgetag).mahlzeitenUndKommunikationArt9 = true ∧
    (annullierungBetreuung true true).hotelUndTransferArt9 = true ∧
    (annullierungBetreuung true false).hotelUndTransferArt9 = false ∧
    (annullierungBetreuung false true).hotelUndTransferArt9 = false := by
  simp [annullierungBetreuung]

theorem verspaetung_art6_grenzen :
    -- Kurzstrecke (≤ 1500 km): 119 vs 120 Min
    (verspaetungBetreuung .bis1500 119 false false).mahlzeitenUndKommunikationArt9 = false ∧
    (verspaetungBetreuung .bis1500 120 false false).mahlzeitenUndKommunikationArt9 = true ∧
    -- Mittelstrecke / innergemeinschaftlich: 179 vs 180 Min
    (verspaetungBetreuung .mittelOderInnergemeinschaftlich 179 false false).mahlzeitenUndKommunikationArt9 = false ∧
    (verspaetungBetreuung .mittelOderInnergemeinschaftlich 180 false false).mahlzeitenUndKommunikationArt9 = true ∧
    -- Langstrecke (> 3500 km sonstig): 239 vs 240 Min
    (verspaetungBetreuung .ueber3500Sonstig 239 false false).mahlzeitenUndKommunikationArt9 = false ∧
    (verspaetungBetreuung .ueber3500Sonstig 240 false false).mahlzeitenUndKommunikationArt9 = true ∧
    -- Erstattung nach Art. 8 Abs. 1a: 299 vs 300 Min (5 Stunden)
    (verspaetungBetreuung .bis1500 299 false false).erstattungArt8_1a = false ∧
    (verspaetungBetreuung .bis1500 300 false false).erstattungArt8_1a = true ∧
    -- Hotel bei Abflug am Folgetag
    (verspaetungBetreuung .bis1500 120 true false).hotelUndTransferArt9 = true ∧
    (verspaetungBetreuung .bis1500 120 false false).hotelUndTransferArt9 = false ∧
    -- Art. 11 Abs. 2: besondere Bedürftigkeit ab 1 Min Verspätung
    (verspaetungBetreuung .ueber3500Sonstig 1 false true).mahlzeitenUndKommunikationArt9 = true ∧
    (verspaetungBetreuung .ueber3500Sonstig 0 false true).mahlzeitenUndKommunikationArt9 = false := by
  decide

/-- Zentraler Trennungssatz: Die Wortlaut-Lesart von Art. 6 (`Lesart.wortlautArt6`) und die
    externe EuGH-*Sturgeon*-Lesart (`Lesart.eughSturgeon`) führen ab 180 Minuten
    Ankunftsverspätung zu gegensätzlichen Ergebnissen. -/
theorem wortlaut_vs_sturgeon_weichen_ab :
    verspaetungAusgleichArt7 .wortlautArt6 180 (some false) = .nein ∧
    verspaetungAusgleichArt7 .eughSturgeon 180 (some false) = .ja ∧
    verspaetungAusgleichArt7 .wortlautArt6 180 (some false) ≠
      verspaetungAusgleichArt7 .eughSturgeon 180 (some false) := by
  decide

theorem sturgeon_grenzen_und_umstaende :
    -- Unter 3 Stunden (179 Min): beide Lesarten verneinen
    verspaetungAusgleichArt7 .wortlautArt6 179 (some false) = .nein ∧
    verspaetungAusgleichArt7 .eughSturgeon 179 (some false) = .nein ∧
    -- Ab 3 Stunden (180 Min): Entlastung nach Art. 5 Abs. 3 wirkt auch unter Sturgeon
    verspaetungAusgleichArt7 .eughSturgeon 180 (some true) = .nein ∧
    verspaetungAusgleichArt7 .eughSturgeon 180 none = .offen ∧
    verspaetungAusgleichArt7 .wortlautArt6 300 none = .nein := by
  decide

/-- Unterhalb von 180 Minuten Ankunftsverspätung stimmen Wortlaut- und *Sturgeon*-Lesart stets
    überein (kein Ausgleichsanspruch). -/
theorem lesarten_einig_unter_drei_stunden (m : Nat) (h : m < 180) (u : Option Bool) :
    verspaetungAusgleichArt7 .wortlautArt6 m u = verspaetungAusgleichArt7 .eughSturgeon m u := by
  simp [verspaetungAusgleichArt7, h]

theorem hinweispflicht_art14_2_grenzen :
    schriftlicherHinweisPflichtArt14_2 false 119 = false ∧
    schriftlicherHinweisPflichtArt14_2 false 120 = true ∧
    schriftlicherHinweisPflichtArt14_2 true 0 = true := by
  decide

end EuLawLean.Flug
