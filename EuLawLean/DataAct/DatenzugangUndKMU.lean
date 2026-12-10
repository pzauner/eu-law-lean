import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Data Act: Geltungsbeginn, Datenzugang vernetzter Produkte, Torwächter-Ausschluss und KMU-Ausnahmen (Art. 1, 3, 4, 5, 6, 7, 50 VO (EU) 2023/2854)

Fassung: Amtsblatt der EU L, 2023/2854 vom 22. 12. 2023 (`32023R2854`), Verordnung (EU) 2023/2854
vom 13. Dezember 2023 (Datenverordnung / Data Act).

Modelliert:
* Art. 50 Abs. 2 und 3: allgemeiner Geltungsbeginn ab dem 12. September 2025 (`20250912`) sowie
  Geltungsbeginn der Konzeptionspflicht nach Art. 3 Abs. 1 für vernetzte Produkte und verbundene
  Dienste, die nach dem 12. September 2026 in Verkehr gebracht wurden.
* Art. 1 Abs. 2 Buchst. a, Abs. 3 Buchst. a und b, Abs. 4: sachlicher und räumlich-persönlicher
  Anwendungsbereich von Kapitel II (vernetzte Produkte auf dem Unionsmarkt, verbundene Dienste,
  Nutzer in der Union, niederlassungsunabhängig; Einbeziehung virtueller Assistenten bei
  Interaktion; Ausschluss von Inhalten).
* Art. 7 Abs. 1 und 2: Befreiung von Kleinst- und Kleinunternehmen (sofern kein Partner- oder
  verbundenes Unternehmen oberhalb dieser Schwelle besteht und keine Unterauftragnehmerschaft
  vorliegt), Übergangsfristen für mittlere Unternehmen (weniger als ein Jahr als mittleres
  Unternehmen eingestuft sowie ein Jahr ab Inverkehrbringen eines vernetzten Produkts) und
  Unabdingbarkeit der Nutzerrechte nach Kapitel II zu deren Nachteil.
* Art. 3 Abs. 1: Pflicht zum direkten Datenzugang durch Technikgestaltung („Access by Design“),
  mit `.offen` bei unbestimmten Rechtsbegriffen („relevant und technisch durchführbar“).
* Art. 4 Abs. 1, 2, 6, 7, 8, 12 und 13: indirekter Datenzugang auf einfaches Verlangen
  unverzüglich und unentgeltlich; Sicherheitsvorbehalt mit vertraglicher Beschränkung und
  Behördenmitteilung (Abs. 2); Geschäftsgeheimnis-Schutz und „Handbremse“ (Abs. 6 bis 8:
  vorherige Vertraulichkeitsmaßnahmen, Verweigerung/Aussetzung bei fehlender Einigung,
  Nichtumsetzung oder Verletzung, außergewöhnliche Einzelfallablehnung bei hohem Risiko schweren
  wirtschaftlichen Schadens); Datenschutzvorbehalt bei Nutzer ≠ betroffene Person (Abs. 12);
  Nutzung nicht-personenbezogener Daten durch den Dateninhaber nur auf Vertragsgrundlage und
  Verbot der Untergrabung der gewerblichen Position des Nutzers (Abs. 13).
* Art. 5 Abs. 1, 2 und 3 sowie Art. 6 Abs. 2 Buchst. d: Datenweitergabe an Dritte auf
  Nutzerverlangen (für den Nutzer unentgeltlich, Ausnahme für Prüfdaten noch nicht in Verkehr
  gebrachter Produkte) sowie strikter Ausschluss von gemäß Art. 3 DMA (VO (EU) 2022/1925)
  benannten Torwächtern als zugelassene Dritte einschließlich Aufforderungs-, Anreiz-, Empfangs-
  und Weiterleitungsverbot.

Lesarten:
* `LesartStichtagNach` zu Art. 50 Abs. 3 („die nach dem 12. September 2026 in Verkehr gebracht
  wurden“): `LesartStichtagNach.wortlaut` verlangt strenges „nach“ (`inverkehrbringen > 20260912`,
  also ab `20260913`), während `LesartStichtagNach.abStichtag` den 12. September 2026 als
  Stichtagsbeginn einbezieht (`inverkehrbringen ≥ 20260912`).

Nicht modelliert:
* Vorvertragliche Informationspflichten (Art. 3 Abs. 2 und 3), Verbot irreführender
  Schnittstellengestaltung („Dark Patterns“, Art. 4 Abs. 4), Verbot der Produktentwicklung im
  Wettbewerb durch Nutzer oder Dritte (Art. 4 Abs. 10, Art. 6 Abs. 2 Buchst. e), weitere
  Drittpflichten (Art. 6 Abs. 1 und Abs. 2 Buchst. a bis c, f bis h) sowie Streitbeilegung und
  Aufsichtsverfahren (Art. 4 Abs. 3 und 9, Art. 5 Abs. 12, Art. 10, Art. 37 bis 40).
* Einstufung als Kleinst-, Klein- oder mittleres Unternehmen nach Anhang der Empfehlung
  2003/361/EG (Mitarbeiterzahl, Umsatz, Bilanzsumme, Berechnungszeiträume, Verbundstruktur):
  Unternehmensgröße und Verbundmerkmale werden als Eingabe übergeben. Ein-Jahres-Fristen in
  Art. 7 Abs. 1 UAbs. 2 werden in vollen Monaten gezählt (`< 12` volle Monate).
* Unbestimmte Rechtsbegriffe wie „ohne Weiteres verfügbare Daten“, „relevant und technisch
  durchführbar“, „schwerwiegende nachteilige Auswirkungen auf Gesundheit oder Sicherheit“,
  „hohe Wahrscheinlichkeit eines schweren wirtschaftlichen Schadens“ und „gültige
  DSGVO-Rechtsgrundlage“ werden als `Option Bool` übergeben und liefern bei `none` ehrlich `.offen`.
* Sektorale Sondervorschriften und Datenbank-Sui-generis-Ausschluss (Art. 43 und 44) sowie
  Kapitel V (Datenbereitstellung für öffentliche Stellen wegen außergewöhnlicher Notwendigkeit).
-/

namespace EuLawLean.DataAct

open EuLawLean

/-- Verordnung (EU) 2023/2854 (Datenverordnung / Data Act). -/
def dataActVO : Rechtsakt where
  celex := "32023R2854"
  kurz := "Data Act"
  titel := "Verordnung (EU) 2023/2854 über harmonisierte Vorschriften für einen fairen Datenzugang und eine faire Datennutzung (Datenverordnung)"
  fassung := "Amtsblatt L, 2023/2854 vom 22. 12. 2023"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des Data-Act-Pakets
    (bewusst lokal belassen, ohne `Grundlagen/` zu ändern). -/
abbrev DatumZahl := Nat

/-! ## Wörtliche Zitate (`32023R2854`) -/

def art1_2_a : Zitat := zitat "32023R2854" "Art. 1 Abs. 2 Buchst. a"
  "Kapitel II gilt für Daten, mit Ausnahme von Inhalten, die die Leistung, Nutzung und Umgebung \
  von vernetzten Produkten und verbundenen Diensten betreffen;"

def art1_3_a : Zitat := zitat "32023R2854" "Art. 1 Abs. 3 Buchst. a"
  "Hersteller vernetzter Produkte, die in der Union in Verkehr gebracht werden, und Anbieter \
  verbundener Dienste, unabhängig vom Ort der Niederlassung dieser Hersteller oder Anbieter;"

def art1_3_b : Zitat := zitat "32023R2854" "Art. 1 Abs. 3 Buchst. b"
  "die Nutzer der unter Buchstabe a genannten vernetzten Produkte oder verbundenen Dienste in der \
  Union;"

def art1_4 : Zitat := zitat "32023R2854" "Art. 1 Abs. 4"
  "Wird in dieser Verordnung auf vernetzte Produkte oder verbundene Dienste Bezug genommen, so \
  gilt, dass diese Bezugnahmen auch virtuelle Assistenten einschließen, soweit diese mit einem \
  vernetzten Produkt oder verbundenen Dienst interagieren."

def art3_1 : Zitat := zitat "32023R2854" "Art. 3 Abs. 1"
  "Vernetzte Produkte werden so konzipiert und hergestellt und verbundene Dienste werden so \
  konzipiert und erbracht, dass die Produktdaten und verbundenen Dienstdaten – einschließlich der \
  für die Auslegung und Nutzung dieser Daten erforderlichen relevanten Metadaten – standardmäßig \
  für den Nutzer einfach, sicher, unentgeltlich in einem umfassenden, strukturierten, gängigen \
  und maschinenlesbaren Format und, soweit relevant und technisch durchführbar, direkt zugänglich \
  sind."

def art4_1 : Zitat := zitat "32023R2854" "Art. 4 Abs. 1"
  "Soweit der Nutzer nicht direkt vom vernetzten Produkt oder verbundenen Dienst aus auf die Daten \
  zugreifen kann, stellen die Dateninhaber dem Nutzer ohne Weiteres verfügbare Daten \
  einschließlich der zur Auslegung und Nutzung der Daten erforderlichen Metadaten unverzüglich, \
  einfach, sicher, unentgeltlich, in einem umfassenden, gängigen und maschinenlesbaren Format und \
  – falls relevant und technisch durchführbar – in der gleichen Qualität wie für den Dateninhaber \
  kontinuierlich und in Echtzeit bereit."

def art4_2 : Zitat := zitat "32023R2854" "Art. 4 Abs. 2"
  "Nutzer und Dateninhaber können den Zugang zu sowie die Nutzung oder die erneute Weitergabe von \
  Daten vertraglich beschränken, wenn eine solche Verarbeitung die im Unionsrecht oder im \
  nationalen Recht festgelegten Sicherheitsanforderungen des vernetzten Produkts beeinträchtigen \
  und damit zu schwerwiegenden nachteiligen Auswirkungen auf die Gesundheit oder die Sicherheit \
  von natürlichen Personen führen könnte."

def art4_6 : Zitat := zitat "32023R2854" "Art. 4 Abs. 6"
  "Geschäftsgeheimnisse werden gewahrt und nur offengelegt, wenn vom Dateninhaber und vom Nutzer \
  vor der Offenlegung alle Maßnahmen getroffen worden sind, die erforderlich sind, um die \
  Vertraulichkeit der Geschäftsgeheimnisse, insbesondere gegenüber Dritten, zu wahren."

def art4_7 : Zitat := zitat "32023R2854" "Art. 4 Abs. 7"
  "Wenn keine Einigung über die in Absatz 6 genannten erforderlichen Maßnahmen erzielt wird oder \
  wenn vom Nutzer die gemäß Absatz 6 vereinbarten Maßnahmen nicht umgesetzt werden oder die \
  Vertraulichkeit der Geschäftsgeheimnisse verletzt wird, kann der Dateninhaber die Weitergabe von \
  Daten, die als Geschäftsgeheimnisse eingestuft wurden, verweigern oder gegebenenfalls aussetzen."

def art4_8 : Zitat := zitat "32023R2854" "Art. 4 Abs. 8"
  "Wenn unter außergewöhnlichen Umständen der Dateninhaber, der Inhaber eines Geschäftsgeheimnisses \
  ist, nachweisen kann, dass er trotz der vom Nutzer gemäß Absatz 6 des vorliegenden Artikels \
  getroffenen technischen und organisatorischen Maßnahmen mit hoher Wahrscheinlichkeit einen \
  schweren wirtschaftlichen Schaden durch die Offenlegung von Geschäftsgeheimnissen erleiden wird, \
  kann er ein Datenzugangsverlangen für die betreffenden speziellen Daten im Einzelfall ablehnen."

def art4_12 : Zitat := zitat "32023R2854" "Art. 4 Abs. 12"
  "Handelt es sich bei dem Nutzer nicht um die betroffene Person, deren personenbezogene Daten \
  verlangt werden, so darf der Dateninhaber personenbezogene Daten, die bei der Nutzung eines \
  vernetzten Produktes oder verbundenen Dienstes generiert werden, dem Nutzer nur dann \
  bereitstellen, wenn es für die Verarbeitung eine gültige Rechtsgrundlage gemäß Artikel 6 der \
  Verordnung (EU) 2016/679 gibt und gegebenenfalls die Bedingungen des Artikels 9 jener Verordnung \
  sowie des Artikels 5 Absatz 3 der Richtlinie 2002/58/EG erfüllt sind."

def art4_13 : Zitat := zitat "32023R2854" "Art. 4 Abs. 13"
  "Der Dateninhaber darf ohne Weiteres verfügbare Daten, bei denen es sich um \
  nicht-personenbezogene Daten handelt, nur auf der Grundlage eines Vertrags mit dem Nutzer nutzen. \
  Der Dateninhaber darf solche Daten nicht verwenden, um daraus Einblicke in die wirtschaftliche \
  Lage, Vermögenswerte und Produktionsmethoden des Nutzers oder in die Nutzung durch den Nutzer \
  auf jegliche andere Art, die die gewerbliche Position dieses Nutzers auf Märkten, auf denen \
  dieser tätig ist, untergraben könnte, zu erlangen."

def art5_1 : Zitat := zitat "32023R2854" "Art. 5 Abs. 1"
  "Auf Verlangen eines Nutzers oder einer im Namen eines Nutzers handelnden Partei stellt der \
  Dateninhaber einem Dritten ohne Weiteres verfügbare Daten sowie die für die Auslegung und \
  Nutzung dieser Daten erforderlichen Metadaten unverzüglich, für den Nutzer unentgeltlich, in \
  derselben Qualität, die dem Dateninhaber zur Verfügung steht, einfach, sicher, für den Nutzer \
  unentgeltlich, in einem umfassenden, strukturierten, gängigen und maschinenlesbaren Format und, \
  soweit relevant und technisch durchführbar, kontinuierlich und in Echtzeit bereit."

def art5_2 : Zitat := zitat "32023R2854" "Art. 5 Abs. 2"
  "Absatz 1 gilt nicht für ohne Weiteres verfügbare Daten im Zusammenhang mit der Prüfung neuer \
  vernetzter Produkte, Stoffe oder Verfahren, die noch nicht in Verkehr gebracht werden, es sei \
  denn, ihre Verwendung durch Dritte ist vertraglich genehmigt."

def art5_3 : Zitat := zitat "32023R2854" "Art. 5 Abs. 3"
  "Ein Unternehmen, das gemäß Artikel 3 der Verordnung (EU) 2022/1925 als Torwächter benannt \
  wurde, gilt nicht als im Sinne des vorliegenden Artikels zugelassener Dritter und ist daher \
  nicht berechtigt,"

def art5_3_a : Zitat := zitat "32023R2854" "Art. 5 Abs. 3 Buchst. a"
  "einen Nutzer dazu aufzufordern oder durch geschäftliche Anreize in irgendeiner Weise, auch \
  durch eine finanzielle oder sonstige Gegenleistung, dafür zu gewinnen, Daten, die vom Nutzer \
  aufgrund eines Verlangens nach Artikel 4 Absatz 1 erlangt wurden, für einen seiner Dienste \
  bereitzustellen;"

def art5_3_b : Zitat := zitat "32023R2854" "Art. 5 Abs. 3 Buchst. b"
  "einen Nutzer dazu aufzufordern oder durch geschäftliche Anreize dafür zu gewinnen, vom \
  Dateninhaber zu verlangen, gemäß Absatz 1 dieses Artikels Daten für einen seiner Dienste \
  bereitzustellen;"

def art5_3_c : Zitat := zitat "32023R2854" "Art. 5 Abs. 3 Buchst. c"
  "von einem Nutzer Daten zu erhalten, die der Nutzer aufgrund eines Verlangens nach Artikel 4 \
  Absatz 1 erlangt hat."

def art6_2_d : Zitat := zitat "32023R2854" "Art. 6 Abs. 2 Buchst. d"
  "die erhaltenen Daten einem Unternehmen, das gemäß Artikel 3 der Verordnung (EU) 2022/1925 als \
  Torwächter benannt wurde, bereitzustellen;"

def art7_1_uabs1 : Zitat := zitat "32023R2854" "Art. 7 Abs. 1 UAbs. 1"
  "Die Pflichten nach diesem Kapitel gelten nicht für Daten, die bei der Nutzung von vernetzten \
  Produkten generiert werden, die von einem Kleinstunternehmen oder einem Kleinunternehmen \
  hergestellt oder konzipiert werden oder die bei der Nutzung von verbundenen Diensten generiert \
  werden, die von einem solchen Unternehmen erbracht werden, sofern dieses Unternehmen kein \
  Partnerunternehmen oder kein verbundenes Unternehmen im Sinne des Artikels 3 des Anhangs der \
  Empfehlung 2003/361/EG hat, das nicht als Kleinstunternehmen oder Kleinunternehmen gilt, und \
  sofern das Kleinstunternehmen oder Kleinunternehmen nicht als Unterauftragnehmer mit der \
  Herstellung oder der Konzeption eines vernetzten Produkts oder der Erbringung eines verbundenen \
  Dienstes beauftragt wurde."

def art7_1_uabs2 : Zitat := zitat "32023R2854" "Art. 7 Abs. 1 UAbs. 2"
  "Das Gleiche gilt für Daten, die durch die Nutzung von vernetzten Produkten generiert werden, die \
  von einem Unternehmen hergestellt werden, das seit weniger als einem Jahr als mittleres \
  Unternehmen Sinne des Artikels 2 des Anhangs der Empfehlung 2003/361/EG eingestuft ist, oder \
  für verbundene Dienste, die von einem solchen Unternehmen erbracht werden, und für vernetzten \
  Produkte für ein Jahr nach dem Zeitpunkt ihres Inverkehrbringens durch ein mittleres Unternehmen."

def art7_2 : Zitat := zitat "32023R2854" "Art. 7 Abs. 2"
  "Vertragsklauseln, die zum Nachteil des Nutzers die Anwendung der Rechte des Nutzers nach diesem \
  Kapitel ausschließen, davon abweichen oder die Wirkung dieser Rechte abändern, sind für den \
  Nutzer nicht bindend."

def art50_geltung : Zitat := zitat "32023R2854" "Art. 50"
  "Sie gilt ab dem 12. September 2025."

def art50_art3_1 : Zitat := zitat "32023R2854" "Art. 50"
  "Die Verpflichtung gemäß Artikel 3 Absatz 1 gilt für vernetzte Produkte und die mit ihnen \
  verbundenen Dienste, die nach dem 12. September 2026 in Verkehr gebracht wurden."

/-! ## Geltungsbeginn und Stichtage (Art. 50) -/

/-- Allgemeiner Geltungsbeginn der Verordnung (EU) 2023/2854: 12. September 2025 (Art. 50 Abs. 2). -/
def geltungAllgemein : DatumZahl := 20250912

/-- Stichtag für die Konzeptionspflicht nach Art. 3 Abs. 1 (Art. 50 Abs. 3): 12. September 2026. -/
def stichtagArt3Abs1 : DatumZahl := 20260912

/-- Lesarten für Formulierungen „nach dem <Stichtag>“ in Art. 50 (etwa Art. 50 Abs. 3). -/
inductive LesartStichtagNach where
  /-- Streng am Wortlaut („nach dem 12. September 2026“): erst ab dem Folgetag (`>`). -/
  | wortlaut
  /-- Stichtagsbeginn am genannten Datum selbst („ab dem 12. September 2026“, `≥`). -/
  | abStichtag
deriving DecidableEq, Repr

/-- Art. 50 Abs. 2: Gilt der Data Act allgemein am `stichtag`? -/
def dataActAllgemeinGeltend (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ geltungAllgemein)

/-- Art. 50 Abs. 3: Gilt die Konzeptionspflicht nach Art. 3 Abs. 1 für ein Produkt/einen Dienst
    mit Inverkehrbringensdatum `inverkehrbringen` unter der jeweiligen Lesart? -/
def art3Abs1ZeitlichAnwendbar (l : LesartStichtagNach) (inverkehrbringen : DatumZahl) : Bool :=
  match l with
  | .wortlaut => decide (inverkehrbringen > stichtagArt3Abs1)
  | .abStichtag => decide (inverkehrbringen ≥ stichtagArt3Abs1)

/-! ## Anwendungsbereich Kapitel II und KMU-Ausnahmen (Art. 1, Art. 7) -/

/-- Gegenstand im Sinne von Kapitel II (Art. 1 Abs. 2 Buchst. a und Abs. 4). -/
inductive KapitelIIGegenstand where
  | vernetztesProdukt
  | verbundenerDienst
  | virtuellerAssistentMitInteraktion
  | virtuellerAssistentOhneInteraktion
  | reinerInhalt
deriving DecidableEq, Repr

/-- Art. 1 Abs. 2 Buchst. a, Abs. 3 Buchst. a und b, Abs. 4: Fällt der Sachverhalt in den
    sachlichen und räumlich-persönlichen Anwendungsbereich von Kapitel II (niederlassungsunabhängig
    für Hersteller/Anbieter)? -/
def kapitelIIAnwendbar (gegenstand : KapitelIIGegenstand)
    (aufUnionsmarktInVerkehrGebracht : Bool) (nutzerInUnion : Bool) : Bool :=
  aufUnionsmarktInVerkehrGebracht && nutzerInUnion &&
    match gegenstand with
    | .vernetztesProdukt | .verbundenerDienst | .virtuellerAssistentMitInteraktion => true
    | .virtuellerAssistentOhneInteraktion | .reinerInhalt => false

/-- Unternehmensgröße gemäß Empfehlung 2003/361/EG (Eingabeparameter). -/
inductive Unternehmensgroesse where
  | kleinst
  | klein
  | mittel
  | gross
deriving DecidableEq, Repr

/-- Angaben zur Prüfung der KMU-Befreiung nach Art. 7 Abs. 1. -/
structure KmuProfilKapitelII where
  groesse : Unternehmensgroesse
  /-- Partner- oder verbundenes Unternehmen i. S. d. Art. 3 Anhang Empfehlung 2003/361/EG, das
      nicht als Kleinst- oder Kleinunternehmen gilt (relevant für Art. 7 Abs. 1 UAbs. 1). -/
  hatNichtKleinstKleinVerbund : Bool
  /-- Als Unterauftragnehmer mit Herstellung/Konzeption oder Erbringung beauftragt. -/
  alsUnterauftragnehmerBeauftragt : Bool
  /-- `true` für vernetztes Produkt, `false` für verbundenen Dienst. -/
  istVernetztesProdukt : Bool
  /-- Bei mittleren Unternehmen: volle Monate seit Einstufung als mittleres Unternehmen. -/
  monateAlsMittleres : Option Nat
  /-- Bei vernetzten Produkten mittlerer Unternehmen: volle Monate seit Inverkehrbringen. -/
  monateSeitInverkehrbringen : Option Nat
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1: Ist das Unternehmen von den Pflichten nach Kapitel II befreit?
    * Kleinst- und Kleinunternehmen (UAbs. 1): befreit (`.ja`), wenn kein Partner- oder verbundenes
      Unternehmen oberhalb der Kleinunternehmensschwelle besteht und keine Unterauftragnehmerschaft
      vorliegt; sonst `.nein`.
    * Mittlere Unternehmen (UAbs. 2): befreit (`.ja`), wenn keine Unterauftragnehmerschaft vorliegt
      und entweder seit weniger als einem Jahr (`< 12` volle Monate) als mittleres Unternehmen
      eingestuft oder (nur für vernetzte Produkte) weniger als ein Jahr (`< 12` volle Monate) seit
      Inverkehrbringen vergangen ist. Fehlen die Monatsangaben, ist das Ergebnis `.offen`.
    * Große Unternehmen: nie befreit (`.nein`). -/
def kmuAusnahmeKapitelII (p : KmuProfilKapitelII) : Ergebnis :=
  match p.groesse with
  | .gross => .nein
  | .kleinst | .klein =>
    if p.hatNichtKleinstKleinVerbund || p.alsUnterauftragnehmerBeauftragt then .nein
    else .ja
  | .mittel =>
    if p.alsUnterauftragnehmerBeauftragt then .nein
    else
      let fristEinstufung : Option Bool := p.monateAlsMittleres.map (fun m => decide (m < 12))
      let fristProdukt : Option Bool :=
        if p.istVernetztesProdukt then
          p.monateSeitInverkehrbringen.map (fun m => decide (m < 12))
        else some false
      match fristEinstufung, fristProdukt with
      | some true, _ | _, some true => .ja
      | some false, some false => .nein
      | _, _ => .offen

/-- Art. 7 Abs. 2: Ist eine Vertragsklausel, die Kapitel-II-Nutzerrechte zum Nachteil des Nutzers
    ausschließt, davon abweicht oder deren Wirkung abändert, für den Nutzer bindend? -/
def kapitelIIKlauselFuerNutzerBindend (stichtag : DatumZahl)
    (schliesstRechteZumNachteilAus : Bool) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag then .offen
  else if schliesstRechteZumNachteilAus then .nein
  else .offen

/-! ## Direkter Zugang (Art. 3 Abs. 1) und Indirekter Zugang (Art. 4) -/

/-- Art. 3 Abs. 1 i. V. m. Art. 7 Abs. 1 und Art. 50 Abs. 3: Besteht eine Pflicht zum standardmäßig
    direkten Datenzugang durch Technikgestaltung? -/
def direkterZugangPflicht (l : LesartStichtagNach) (inverkehrbringen : DatumZahl)
    (imAnwendungsbereich : Bool) (kmu : KmuProfilKapitelII)
    (relevantUndTechnischDurchfuehrbar : Option Bool) : Ergebnis :=
  if !imAnwendungsbereich || !art3Abs1ZeitlichAnwendbar l inverkehrbringen then .nein
  else
    match kmuAusnahmeKapitelII kmu with
    | .ja => .nein
    | .offen => .offen
    | .nein =>
      match relevantUndTechnischDurchfuehrbar with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Zustand der Geschäftsgeheimnis-Schutzmaßnahmen nach Art. 4 Abs. 6 bis 8. -/
inductive GeschaeftsgeheimnisLage where
  /-- Keine Geschäftsgeheimnisse in den verlangten Daten enthalten. -/
  | nichtBetroffen
  /-- Erforderliche Vertraulichkeitsmaßnahmen nach Abs. 6 vereinbart und eingehalten. -/
  | massnahmenVereinbartUndEingehalten
  /-- Keine Einigung über erforderliche Maßnahmen, Nichtumsetzung oder Vertraulichkeitsbruch
      (Art. 4 Abs. 7). -/
  | keineEinigungOderVerletzung
  /-- Außergewöhnlicher Einzelfall (Art. 4 Abs. 8): Nachweis hoher Wahrscheinlichkeit eines
      schweren wirtschaftlichen Schadens trotz getroffener Maßnahmen (`none` = noch unklar). -/
  | aussergewoehnlicherSchaden (nachweisErbracht : Option Bool)
deriving DecidableEq, Repr

/-- Eingaben für das indirekte Datenzugangsverlangen des Nutzers nach Art. 4 Abs. 1, 2, 6–8, 12. -/
structure IndirekterZugangAnfrage where
  stichtag : DatumZahl
  imAnwendungsbereich : Bool
  kmu : KmuProfilKapitelII
  /-- Ist direkter Zugang nach Art. 3 Abs. 1 bereits möglich? -/
  direkterZugangMoeglich : Bool
  /-- Handelt es sich um „ohne Weiteres verfügbare Daten“ (Art. 2 Nr. 17)? -/
  ohneWeiteresVerfuegbar : Option Bool
  /-- Art. 4 Abs. 2: Liegt eine vertragliche Sicherheitsbeschränkung wegen drohender
      schwerwiegender nachteiliger Auswirkungen auf Gesundheit/Sicherheit vor? -/
  sicherheitsbeschraenkungVereinbart : Bool
  sicherheitsRisikoErheblich : Option Bool
  /-- Art. 4 Abs. 6–8: Geschäftsgeheimnis-Schutz und Handbremse. -/
  geheimnisLage : GeschaeftsgeheimnisLage
  /-- Art. 4 Abs. 12: Enthält der Datensatz personenbezogene Daten einer anderen Person als dem
      Nutzer, und falls ja, besteht eine gültige Rechtsgrundlage nach Art. 6 DSGVO (ggf. Art. 9
      DSGVO / Art. 5 Abs. 3 ePrivacy-RL)? -/
  personenbezogenFremdePerson : Bool
  dsgvoRechtsgrundlage : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1, 2, 6, 7, 8, 12 i. V. m. Art. 7 Abs. 1 und Art. 50 Abs. 2: Besteht ein Anspruch
    des Nutzers auf unentgeltliche, unverzügliche indirekte Bereitstellung der verlangten Daten?
    * Vor dem 12. September 2025, außerhalb von Kapitel II, bei KMU-Ausnahme oder wenn bereits
      direkter Zugang besteht: `.nein`.
    * Bei wirksamer Sicherheitsbeschränkung (Abs. 2), fehlenden Geschäftsgeheimnis-Maßnahmen
      (Abs. 7), nachgewiesenem außergewöhnlichem schwerem wirtschaftlichem Schaden (Abs. 8) oder
      fehlender DSGVO-Rechtsgrundlage für fremde personenbezogene Daten (Abs. 12): `.nein`.
    * Ungeklärte unbestimmte Rechtsbegriffe (`none`) führen ehrlich zu `.offen`. -/
def indirekterZugangAnspruch (a : IndirekterZugangAnfrage) : Ergebnis :=
  if !dataActAllgemeinGeltend a.stichtag || !a.imAnwendungsbereich || a.direkterZugangMoeglich then
    .nein
  else
    match kmuAusnahmeKapitelII a.kmu with
    | .ja => .nein
    | .offen => .offen
    | .nein =>
      match a.ohneWeiteresVerfuegbar with
      | some false => .nein
      | none => .offen
      | some true =>
        -- Sicherheitsvorbehalt nach Art. 4 Abs. 2
        if a.sicherheitsbeschraenkungVereinbart then
          match a.sicherheitsRisikoErheblich with
          | some true => .nein
          | none => .offen
          | some false =>
            -- Vertragliche Beschränkung ohne tatsächliches Sicherheitsrisiko deckt Verweigerung nicht
            -- (unzulässige Abweichung i. S. d. Art. 7 Abs. 2); weiter zu Geheimnis & Datenschutz
            match a.geheimnisLage with
            | .keineEinigungOderVerletzung => .nein
            | .aussergewoehnlicherSchaden (some true) => .nein
            | .aussergewoehnlicherSchaden none => .offen
            | .nichtBetroffen | .massnahmenVereinbartUndEingehalten
            | .aussergewoehnlicherSchaden (some false) =>
              if a.personenbezogenFremdePerson then
                match a.dsgvoRechtsgrundlage with
                | some true => .ja
                | some false => .nein
                | none => .offen
              else .ja
        else
          match a.geheimnisLage with
          | .keineEinigungOderVerletzung => .nein
          | .aussergewoehnlicherSchaden (some true) => .nein
          | .aussergewoehnlicherSchaden none => .offen
          | .nichtBetroffen | .massnahmenVereinbartUndEingehalten
          | .aussergewoehnlicherSchaden (some false) =>
            if a.personenbezogenFremdePerson then
              match a.dsgvoRechtsgrundlage with
              | some true => .ja
              | some false => .nein
              | none => .offen
            else .ja

/-- Art. 4 Abs. 13: Darf der Dateninhaber ohne Weiteres verfügbare nicht-personenbezogene Daten
    nutzen? Erforderlich ist stets ein Vertrag mit dem Nutzer; zudem darf die Nutzung keine
    Einblicke ermöglichen, die die gewerbliche Position des Nutzers untergraben könnten. -/
def dateninhaberNutzungNichtPersonenbezogen (stichtag : DatumZahl)
    (imAnwendungsbereich : Bool) (kmu : KmuProfilKapitelII)
    (vertragMitNutzer : Bool) (untergraebtGewerblichePosition : Option Bool) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag || !imAnwendungsbereich then .offen
  else
    match kmuAusnahmeKapitelII kmu with
    | .ja => .offen
    | .offen => .offen
    | .nein =>
      if !vertragMitNutzer then .nein
      else
        match untergraebtGewerblichePosition with
        | some true => .nein
        | some false => .ja
        | none => .offen

/-! ## Weitergabe an Dritte und strikter Torwächter-Ausschluss (Art. 5, Art. 6 Abs. 2 Buchst. d) -/

/-- Art. 5 Abs. 3 Buchst. a bis c: Ein gemäß Art. 3 DMA (VO (EU) 2022/1925) benannter Torwächter
    ist niemals ein zugelassener Dritter nach Art. 5. -/
def istZugelassenerDritter (benannterTorwaechterDMA : Bool) : Bool :=
  !benannterTorwaechterDMA

/-- Handlungen eines Unternehmens im Zusammenhang mit Art. 5 Abs. 3 und Art. 6 Abs. 2 Buchst. d. -/
inductive TorwaechterHandlung where
  /-- Art. 5 Abs. 3 Buchst. a: Nutzer auffordern oder durch Anreize gewinnen, Art.-4-Daten
      bereitzustellen. -/
  | aufforderungArt4Daten
  /-- Art. 5 Abs. 3 Buchst. b: Nutzer auffordern oder durch Anreize gewinnen, Art.-5-Weitergabe
      zu verlangen. -/
  | aufforderungArt5Weitergabe
  /-- Art. 5 Abs. 3 Buchst. c: vom Nutzer Daten empfangen, die dieser nach Art. 4 Abs. 1 erlangt
      hat. -/
  | empfangArt4DatenVonNutzer
  /-- Art. 5 Abs. 1 i. V. m. Abs. 3: Daten direkt vom Dateninhaber als Dritter nach Art. 5
      erhalten. -/
  | direkterEmpfangNachArt5
  /-- Art. 6 Abs. 2 Buchst. d: Weiterleitung von nach Art. 5 erhaltenen Daten durch einen anderen
      Dritten an das Unternehmen. -/
  | weiterleitungDurchDritten
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3 und Art. 6 Abs. 2 Buchst. d: Ist die jeweilige Datenbezugs- oder Anreizhandlung
    für ein Unternehmen zulässig? Für benannte DMA-Torwächter ab dem 12. September 2025 stets
    `.nein`. Für Nicht-Torwächter richtet sich die Zulässigkeit nach den sonstigen Voraussetzungen
    (deshalb `.offen` ohne Prüfung von Vertrag/DSGVO/Geheimnissen). -/
def torwaechterHandlungZulaessig (stichtag : DatumZahl)
    (benannterTorwaechterDMA : Bool) (_handlung : TorwaechterHandlung) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag then .offen
  else if benannterTorwaechterDMA then .nein
  else .offen

/-- Eingaben für den Drittweitergabeanspruch nach Art. 5 Abs. 1 bis 3. -/
structure DrittweitergabeAnfrage where
  stichtag : DatumZahl
  imAnwendungsbereich : Bool
  kmu : KmuProfilKapitelII
  nutzerVerlangenLiegtVor : Bool
  /-- Art. 5 Abs. 3: Ist der benannte Empfänger ein gemäß Art. 3 DMA benannter Torwächter? -/
  empfaengerIstTorwaechterDMA : Bool
  /-- Art. 5 Abs. 2: Stammen die Daten aus der Prüfung neuer, noch nicht in Verkehr gebrachter
      Produkte/Stoffe/Verfahren? -/
  pruefdatenNochNichtInVerkehr : Bool
  pruefdatenVertraglichGenehmigt : Bool
  ohneWeiteresVerfuegbar : Option Bool
  geheimnisLage : GeschaeftsgeheimnisLage
  personenbezogenFremdePerson : Bool
  dsgvoRechtsgrundlage : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1, 2 und 3 i. V. m. Art. 7 Abs. 1 und Art. 50 Abs. 2: Besteht eine Pflicht des
    Dateninhabers zur Bereitstellung der Daten an den vom Nutzer benannten Dritten (für den Nutzer
    unentgeltlich)? Benannte DMA-Torwächter sind absolut ausgeschlossen (`.nein`). -/
def drittweitergabePflicht (a : DrittweitergabeAnfrage) : Ergebnis :=
  if !dataActAllgemeinGeltend a.stichtag || !a.imAnwendungsbereich || !a.nutzerVerlangenLiegtVor then
    .nein
  else if a.empfaengerIstTorwaechterDMA then .nein
  else if a.pruefdatenNochNichtInVerkehr && !a.pruefdatenVertraglichGenehmigt then .nein
  else
    match kmuAusnahmeKapitelII a.kmu with
    | .ja => .nein
    | .offen => .offen
    | .nein =>
      match a.ohneWeiteresVerfuegbar with
      | some false => .nein
      | none => .offen
      | some true =>
        match a.geheimnisLage with
        | .keineEinigungOderVerletzung => .nein
        | .aussergewoehnlicherSchaden (some true) => .nein
        | .aussergewoehnlicherSchaden none => .offen
        | .nichtBetroffen | .massnahmenVereinbartUndEingehalten
        | .aussergewoehnlicherSchaden (some false) =>
          if a.personenbezogenFremdePerson then
            match a.dsgvoRechtsgrundlage with
            | some true => .ja
            | some false => .nein
            | none => .offen
          else .ja

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Beispielprofil eines großen, nicht privilegierten Herstellers. -/
private def beispielGross : KmuProfilKapitelII where
  groesse := .gross
  hatNichtKleinstKleinVerbund := false
  alsUnterauftragnehmerBeauftragt := false
  istVernetztesProdukt := true
  monateAlsMittleres := none
  monateSeitInverkehrbringen := none

/-- Beidseitige Stichtagsgrenzen nach Art. 50 Abs. 2 (`20250911`/`20250912`) und Abs. 3
    (`20260911`/`20260912` sowie `20260912`/`20260913` je nach Lesart). -/
theorem art50_stichtagsgrenzen :
    dataActAllgemeinGeltend 20250911 = false ∧
    dataActAllgemeinGeltend 20250912 = true ∧
    art3Abs1ZeitlichAnwendbar .abStichtag 20260911 = false ∧
    art3Abs1ZeitlichAnwendbar .abStichtag 20260912 = true ∧
    art3Abs1ZeitlichAnwendbar .wortlaut 20260912 = false ∧
    art3Abs1ZeitlichAnwendbar .wortlaut 20260913 = true := by
  decide

/-- Art. 3 Abs. 1: Beidseitige Stichtagsgrenzen und ehrliches `.offen` bei ungeklärter
    technischer Durchführbarkeit. -/
theorem art3_1_grenzen_und_offen :
    direkterZugangPflicht .abStichtag 20260911 true beispielGross (some true) = .nein ∧
    direkterZugangPflicht .abStichtag 20260912 true beispielGross (some true) = .ja ∧
    direkterZugangPflicht .wortlaut 20260912 true beispielGross (some true) = .nein ∧
    direkterZugangPflicht .wortlaut 20260913 true beispielGross (some true) = .ja ∧
    direkterZugangPflicht .wortlaut 20260913 true beispielGross none = .offen ∧
    direkterZugangPflicht .wortlaut 20260913 true beispielGross (some false) = .nein := by
  decide

/-- Art. 1 Abs. 2 bis 4: Anwendungsbereich inkl. virtueller Assistenten und Inhaltsausschluss. -/
theorem art1_anwendungsbereich_beispiele :
    kapitelIIAnwendbar .vernetztesProdukt true true = true ∧
    kapitelIIAnwendbar .virtuellerAssistentMitInteraktion true true = true ∧
    kapitelIIAnwendbar .virtuellerAssistentOhneInteraktion true true = false ∧
    kapitelIIAnwendbar .reinerInhalt true true = false ∧
    kapitelIIAnwendbar .vernetztesProdukt true false = false ∧
    kapitelIIAnwendbar .vernetztesProdukt false true = false := by
  decide

/-- Art. 7 Abs. 1: KMU-Ausnahmen, Verbund- und Unterauftragnehmer-Rückausnahmen sowie
    beidseitige 1-Jahres-Grenzen (`11` vs. `12` Monate) für mittlere Unternehmen. -/
theorem art7_1_kmu_grenzen :
    -- Kleinst- und Kleinunternehmen ohne Verbund und ohne Unterauftrag → befreit
    kmuAusnahmeKapitelII ⟨.kleinst, false, false, true, none, none⟩ = .ja ∧
    kmuAusnahmeKapitelII ⟨.klein, false, false, false, none, none⟩ = .ja ∧
    -- Verbund mit Nicht-Kleinst- oder Kleinunternehmen oder Unterauftragnehmer → keine Befreiung
    kmuAusnahmeKapitelII ⟨.klein, true, false, true, none, none⟩ = .nein ∧
    kmuAusnahmeKapitelII ⟨.kleinst, false, true, true, none, none⟩ = .nein ∧
    -- Mittleres Unternehmen: 11 vs. 12 Monate seit Einstufung (auch für verbundene Dienste)
    kmuAusnahmeKapitelII ⟨.mittel, false, false, false, some 11, none⟩ = .ja ∧
    kmuAusnahmeKapitelII ⟨.mittel, false, false, false, some 12, none⟩ = .nein ∧
    -- Mittleres Unternehmen (≥ 12 Monate eingestuft): 11 vs. 12 Monate ab Inverkehrbringen Produkt
    kmuAusnahmeKapitelII ⟨.mittel, false, false, true, some 24, some 11⟩ = .ja ∧
    kmuAusnahmeKapitelII ⟨.mittel, false, false, true, some 24, some 12⟩ = .nein ∧
    -- Verbundener Dienst genießt die produktbezogene 1-Jahres-Frist ab Inverkehrbringen nicht
    kmuAusnahmeKapitelII ⟨.mittel, false, false, false, some 24, some 3⟩ = .nein ∧
    -- Fehlende Monatsangaben beim mittleren Unternehmen → offen
    kmuAusnahmeKapitelII ⟨.mittel, false, false, true, none, none⟩ = .offen ∧
    -- Großes Unternehmen → nie befreit
    kmuAusnahmeKapitelII beispielGross = .nein := by
  decide

/-- Art. 4 Abs. 1, 2, 6–8, 12 und 13: Positivbeispiel, Stichtag, Geschäftsgeheimnis-Handbremse,
    Sicherheitsvorbehalt, Datenschutzvorbehalt und Vertragsbindung für nicht-personenbezogene Daten. -/
theorem art4_zugang_und_grenzen :
    let basis : IndirekterZugangAnfrage := {
      stichtag := 20250912
      imAnwendungsbereich := true
      kmu := beispielGross
      direkterZugangMoeglich := false
      ohneWeiteresVerfuegbar := some true
      sicherheitsbeschraenkungVereinbart := false
      sicherheitsRisikoErheblich := some false
      geheimnisLage := .massnahmenVereinbartUndEingehalten
      personenbezogenFremdePerson := false
      dsgvoRechtsgrundlage := none
    }
    -- Beidseitige Stichtagsgrenze 20250911 / 20250912
    indirekterZugangAnspruch { basis with stichtag := 20250911 } = .nein ∧
    indirekterZugangAnspruch basis = .ja ∧
    -- Geschäftsgeheimnis-Handbremse (Abs. 7 und Abs. 8)
    indirekterZugangAnspruch { basis with geheimnisLage := .keineEinigungOderVerletzung } = .nein ∧
    indirekterZugangAnspruch { basis with geheimnisLage := .aussergewoehnlicherSchaden (some true) } = .nein ∧
    indirekterZugangAnspruch { basis with geheimnisLage := .aussergewoehnlicherSchaden none } = .offen ∧
    -- Sicherheitsvorbehalt (Abs. 2)
    indirekterZugangAnspruch { basis with
      sicherheitsbeschraenkungVereinbart := true
      sicherheitsRisikoErheblich := some true } = .nein ∧
    indirekterZugangAnspruch { basis with
      sicherheitsbeschraenkungVereinbart := true
      sicherheitsRisikoErheblich := none } = .offen ∧
    -- Personenbezogene Daten Dritter ohne DSGVO-Rechtsgrundlage (Abs. 12)
    indirekterZugangAnspruch { basis with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := some false } = .nein ∧
    indirekterZugangAnspruch { basis with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := none } = .offen ∧
    indirekterZugangAnspruch { basis with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := some true } = .ja ∧
    -- Art. 4 Abs. 13: Nutzung nicht-personenbezogener Daten nur mit Vertrag und ohne Untergrabung
    dateninhaberNutzungNichtPersonenbezogen 20250912 true beispielGross false (some false) = .nein ∧
    dateninhaberNutzungNichtPersonenbezogen 20250912 true beispielGross true (some true) = .nein ∧
    dateninhaberNutzungNichtPersonenbezogen 20250912 true beispielGross true none = .offen ∧
    dateninhaberNutzungNichtPersonenbezogen 20250912 true beispielGross true (some false) = .ja := by
  decide

/-- Art. 5 Abs. 3: Ein benannter DMA-Torwächter ist absolut kein zugelassener Dritter und kann
    niemals Daten über Art. 5 Abs. 1 verlangen oder erhalten. -/
theorem art5_3_torwaechter_absolut_ausgeschlossen (a : DrittweitergabeAnfrage)
    (h : a.empfaengerIstTorwaechterDMA = true) :
    drittweitergabePflicht a = .nein := by
  unfold drittweitergabePflicht
  by_cases h1 : (!dataActAllgemeinGeltend a.stichtag || !a.imAnwendungsbereich ||
      !a.nutzerVerlangenLiegtVor) = true
  · simp [h1]
  · simp [h1, h]

/-- Art. 5 Abs. 3 und Art. 6 Abs. 2 Buchst. d: Ab dem 12. September 2025 sind sämtliche
    Torwächter-Handlungen (Aufforderung, Anreize, Empfang vom Nutzer, direkter Art.-5-Bezug,
    Weiterleitung durch Dritte) unzulässig. -/
theorem art5_3_alle_torwaechter_handlungen_verboten (stichtag : DatumZahl)
    (hs : stichtag ≥ geltungAllgemein) (h : TorwaechterHandlung) :
    torwaechterHandlungZulaessig stichtag true h = .nein := by
  have hg : dataActAllgemeinGeltend stichtag = true := by
    simp [dataActAllgemeinGeltend, hs]
  simp [torwaechterHandlungZulaessig, hg]

/-- Art. 5 Abs. 1 und 2: Regulärer Dritter (kein Torwächter) erhält Daten; Prüfdaten noch nicht
    in Verkehr gebrachter Produkte nur bei vertraglicher Genehmigung. -/
theorem art5_drittweitergabe_beispiele :
    let regulär : DrittweitergabeAnfrage := {
      stichtag := 20250912
      imAnwendungsbereich := true
      kmu := beispielGross
      nutzerVerlangenLiegtVor := true
      empfaengerIstTorwaechterDMA := false
      pruefdatenNochNichtInVerkehr := false
      pruefdatenVertraglichGenehmigt := false
      ohneWeiteresVerfuegbar := some true
      geheimnisLage := .nichtBetroffen
      personenbezogenFremdePerson := false
      dsgvoRechtsgrundlage := none
    }
    drittweitergabePflicht regulär = .ja ∧
    drittweitergabePflicht { regulär with empfaengerIstTorwaechterDMA := true } = .nein ∧
    drittweitergabePflicht { regulär with pruefdatenNochNichtInVerkehr := true } = .nein ∧
    drittweitergabePflicht { regulär with
      pruefdatenNochNichtInVerkehr := true
      pruefdatenVertraglichGenehmigt := true } = .ja ∧
    kapitelIIKlauselFuerNutzerBindend 20250911 true = .offen ∧
    kapitelIIKlauselFuerNutzerBindend 20250912 true = .nein := by
  decide

end EuLawLean.DataAct
