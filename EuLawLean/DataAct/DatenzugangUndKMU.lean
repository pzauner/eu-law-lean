import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Data Act: Geltungsbeginn, Datenzugang vernetzter Produkte, Torwächter-Ausschluss und KMU-Ausnahmen (Art. 1, 3, 4, 5, 6, 7, 50 VO (EU) 2023/2854)

Fassung: Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`, inkl. Berichtigung
ABl. L, 2025/90691 vom 9. 9. 2025) der Verordnung (EU) 2023/2854 vom 13. Dezember 2023
(Datenverordnung / Data Act).

Modelliert:
* Art. 50 UAbs. 2 und 3: allgemeiner Geltungsbeginn ab dem 12. September 2025 (`20250912`) sowie
  Geltungsbeginn der Konzeptionspflicht nach Art. 3 Abs. 1 für vernetzte Produkte und verbundene
  Dienste, die nach dem 12. September 2026 (`> 20260912`) in Verkehr gebracht wurden.
* Art. 1 Abs. 2 Buchst. a, Abs. 3 Buchst. a und b, Abs. 4: sachlicher und räumlich-persönlicher
  Anwendungsbereich von Kapitel II (vernetzte Produkte auf dem Unionsmarkt, verbundene Dienste,
  Nutzer in der Union, niederlassungsunabhängig; Einbeziehung virtueller Assistenten bei
  Interaktion; Ausschluss von Inhalten).
* Art. 7 Abs. 1 und 2: Befreiung von Kleinst- und Kleinunternehmen (sofern kein Partner- oder
  verbundenes Unternehmen oberhalb dieser Schwelle besteht und keine Unterauftragnehmerschaft
  vorliegt), Übergangsfristen für mittlere Unternehmen (weniger als ein Jahr als mittleres
  Unternehmen eingestuft sowie ein Jahr ab Inverkehrbringen eines vernetzten Produkts, mit
  Lesarten zur Reichweite von „Das Gleiche gilt“) und Unabdingbarkeit der Nutzerrechte nach
  Kapitel II zu deren Nachteil.
* Art. 3 Abs. 1: Pflicht zum direkten Datenzugang durch Technikgestaltung („Access by Design“),
  mit `.offen` bei unbestimmten Rechtsbegriffen („relevant und technisch durchführbar“).
* Art. 4 Abs. 1, 2 Satz 1, 6, 7, 8, 12 und 13: indirekter Datenzugang auf einfaches Verlangen
  unverzüglich und unentgeltlich; Sicherheitsvorbehalt mit vertraglicher Beschränkung (Abs. 2
  Satz 1); Geschäftsgeheimnis-Schutz und „Handbremse“ bezogen auf die jeweils betroffenen
  Geschäftsgeheimnis-Daten (Abs. 6 bis 8: vorherige Vertraulichkeitsmaßnahmen, Verweigerung oder
  Aussetzung bei fehlender Einigung, Nichtumsetzung oder Verletzung sowie außergewöhnliche
  Einzelfallablehnung bei hohem Risiko schweren wirtschaftlichen Schadens — jeweils nur bei
  begründeter unverzüglicher schriftlicher Mitteilung an den Nutzer); Datenschutzvorbehalt bei
  Nutzer ≠ betroffene Person (Abs. 12); Nutzung nicht-personenbezogener Daten durch den
  Dateninhaber nur auf Vertragsgrundlage und Verbot von Einblicken in Lage, Vermögenswerte und
  Produktionsmethoden sowie sonstiger Untergrabung der gewerblichen Position des Nutzers (Abs. 13).
* Art. 5 Abs. 1, 2, 3, 7, 9, 10 und 11 sowie Art. 6 Abs. 2 Buchst. d: Datenweitergabe an Dritte
  auf Nutzerverlangen (für den Nutzer unentgeltlich; Ausnahme für Prüfdaten noch nicht in Verkehr
  gebrachter Produkte; Datenschutzvorbehalt nach Art. 5 Abs. 7; Geschäftsgeheimnis-Schutz nach
  Art. 5 Abs. 9 bis 11 inkl. strenger Zweckerforderlichkeit für den zwischen Nutzer und Drittem
  vereinbarten Zweck und begründeter schriftlicher Mitteilung bei Verweigerung/Aussetzung
  betroffener Geschäftsgeheimnis-Daten) sowie strikter Ausschluss von gemäß Art. 3 DMA
  (VO (EU) 2022/1925) benannten Torwächtern als zugelassene Dritte einschließlich Aufforderungs-,
  Anreiz-, Empfangs- und (an den Dritten gerichteten) Weiterleitungsverbots.

Lesarten:
* `LesartArt7Abs1Uabs2` zu „Das Gleiche gilt“ in Art. 7 Abs. 1 UAbs. 2 für mittlere Unternehmen:
  `LesartArt7Abs1Uabs2.nurFristen` erstreckt allein die Befreiung innerhalb der beiden
  Ein-Jahres-Fristen auf mittlere Unternehmen, während
  `LesartArt7Abs1Uabs2.mitBeidenRueckausnahmen` beide Rückausnahmen aus UAbs. 1
  (Unterauftragnehmerschaft sowie Partner- oder verbundene Unternehmen oberhalb der Schwelle)
  mitüberträgt.

Nicht modelliert:
* Vorvertragliche Informationspflichten (Art. 3 Abs. 2 und 3), Verbot irreführender
  Schnittstellengestaltung („Dark Patterns“, Art. 4 Abs. 4), Verbot der Produktentwicklung im
  Wettbewerb durch Nutzer oder Dritte (Art. 4 Abs. 10, Art. 6 Abs. 2 Buchst. e), Verbot der
  Weitergabe nicht-personenbezogener Produktdaten an Dritte außerhalb der Vertragserfüllung mit
  dem Nutzer (Art. 4 Abs. 14) sowie weitere Drittpflichten (Art. 6 Abs. 1 und Abs. 2 Buchst. a
  bis c, f bis h).
* Behördenmitteilungspflichten des Dateninhabers an die nach Art. 37 benannte zuständige Behörde
  bei Verweigerung oder Aussetzung (Art. 4 Abs. 2 Satz 3, Abs. 7 Satz 3, Abs. 8 Satz 3; Art. 5
  Abs. 10 Satz 3, Abs. 11 Satz 3) sowie Streitbeilegungs- und Aufsichtsverfahren (Art. 4 Abs. 3
  und 9, Art. 5 Abs. 12, Art. 10, Art. 37 bis 40).
* Einstufung als Kleinst-, Klein- oder mittleres Unternehmen nach Anhang der Empfehlung
  2003/361/EG (Mitarbeiterzahl, Umsatz, Bilanzsumme, Berechnungszeiträume, Verbundstruktur):
  Unternehmensgröße und Verbundmerkmale werden als Eingabe übergeben. Ein-Jahres-Fristen in
  Art. 7 Abs. 1 UAbs. 2 werden in vollen Monaten gezählt (`< 12` volle Monate).
* Unbestimmte Rechtsbegriffe wie „ohne Weiteres verfügbare Daten“, „relevant und technisch
  durchführbar“, „schwerwiegende nachteilige Auswirkungen auf Gesundheit oder Sicherheit“,
  „hohe Wahrscheinlichkeit eines schweren wirtschaftlichen Schadens“, „unbedingt erforderlich“
  und „gültige DSGVO-Rechtsgrundlage“ werden als `Option Bool` übergeben und liefern bei `none`
  ehrlich `.offen`.
* Sektorale Sondervorschriften und Datenbank-Sui-generis-Ausschluss (Art. 43 und 44) sowie
  Kapitel V (Datenbereitstellung für öffentliche Stellen wegen außergewöhnlicher Notwendigkeit).
-/

namespace EuLawLean.DataAct

open EuLawLean

/-- Verordnung (EU) 2023/2854 (Datenverordnung / Data Act). -/
def dataActVO : Rechtsakt where
  celex := "02023R2854-20231222"
  kurz := "Data Act"
  titel := "Verordnung (EU) 2023/2854 über harmonisierte Vorschriften für einen fairen Datenzugang und eine faire Datennutzung (Datenverordnung)"
  fassung := "Konsolidierte Fassung vom 22. 12. 2023 inkl. Berichtigung ABl. L, 2025/90691 vom 9. 9. 2025 (Erwägungsgründe aus Erstfassung 32023R2854)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des Data-Act-Pakets
    (bewusst lokal belassen, ohne `Grundlagen/` zu ändern). -/
abbrev DatumZahl := Nat

/-! ## Wörtliche Zitate (`02023R2854-20231222`) -/

def art1_2_a : Zitat := zitat "02023R2854-20231222" "Art. 1 Abs. 2 Buchst. a"
  "Kapitel II gilt für Daten, mit Ausnahme von Inhalten, die die Leistung, Nutzung und Umgebung \
  von vernetzten Produkten und verbundenen Diensten betreffen;"

def art1_3_a : Zitat := zitat "02023R2854-20231222" "Art. 1 Abs. 3 Buchst. a"
  "Hersteller vernetzter Produkte, die in der Union in Verkehr gebracht werden, und Anbieter \
  verbundener Dienste, unabhängig vom Ort der Niederlassung dieser Hersteller oder Anbieter;"

def art1_3_b : Zitat := zitat "02023R2854-20231222" "Art. 1 Abs. 3 Buchst. b"
  "die Nutzer der unter Buchstabe a genannten vernetzten Produkte oder verbundenen Dienste in der \
  Union;"

def art1_4 : Zitat := zitat "02023R2854-20231222" "Art. 1 Abs. 4"
  "Wird in dieser Verordnung auf vernetzte Produkte oder verbundene Dienste Bezug genommen, so \
  gilt, dass diese Bezugnahmen auch virtuelle Assistenten einschließen, soweit diese mit einem \
  vernetzten Produkt oder verbundenen Dienst interagieren."

def art3_1 : Zitat := zitat "02023R2854-20231222" "Art. 3 Abs. 1"
  "Vernetzte Produkte werden so konzipiert und hergestellt und verbundene Dienste werden so \
  konzipiert und erbracht, dass die Produktdaten und verbundenen Dienstdaten – einschließlich der \
  für die Auslegung und Nutzung dieser Daten erforderlichen relevanten Metadaten – standardmäßig \
  für den Nutzer einfach, sicher, unentgeltlich in einem umfassenden, strukturierten, gängigen \
  und maschinenlesbaren Format und, soweit relevant und technisch durchführbar, direkt zugänglich \
  sind."

def art4_1 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 1"
  "Soweit der Nutzer nicht direkt vom vernetzten Produkt oder verbundenen Dienst aus auf die Daten \
  zugreifen kann, stellen die Dateninhaber dem Nutzer ohne Weiteres verfügbare Daten \
  einschließlich der zur Auslegung und Nutzung der Daten erforderlichen Metadaten unverzüglich, \
  einfach, sicher, unentgeltlich, in einem umfassenden, strukturierten, gängigen und \
  maschinenlesbaren Format und – falls relevant und technisch durchführbar – in der gleichen \
  Qualität wie für den Dateninhaber kontinuierlich und in Echtzeit bereit."

def art4_2 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 2"
  "Nutzer und Dateninhaber können den Zugang zu sowie die Nutzung oder die erneute Weitergabe von \
  Daten vertraglich beschränken, wenn eine solche Verarbeitung die im Unionsrecht oder im \
  nationalen Recht festgelegten Sicherheitsanforderungen des vernetzten Produkts beeinträchtigen \
  und damit zu schwerwiegenden nachteiligen Auswirkungen auf die Gesundheit oder die Sicherheit \
  von natürlichen Personen führen könnte."

def art4_6 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 6"
  "Geschäftsgeheimnisse werden gewahrt und nur offengelegt, wenn vom Dateninhaber und vom Nutzer \
  vor der Offenlegung alle Maßnahmen getroffen worden sind, die erforderlich sind, um die \
  Vertraulichkeit der Geschäftsgeheimnisse, insbesondere gegenüber Dritten, zu wahren."

def art4_7 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 7"
  "Wenn keine Einigung über die in Absatz 6 genannten erforderlichen Maßnahmen erzielt wird oder \
  wenn vom Nutzer die gemäß Absatz 6 vereinbarten Maßnahmen nicht umgesetzt werden oder die \
  Vertraulichkeit der Geschäftsgeheimnisse verletzt wird, kann der Dateninhaber die Weitergabe von \
  Daten, die als Geschäftsgeheimnisse eingestuft wurden, verweigern oder gegebenenfalls aussetzen. \
  Die Entscheidung des Dateninhabers ist ordnungsgemäß zu begründen und dem Nutzer unverzüglich \
  schriftlich mitzuteilen. In solchen Fällen teilt der Dateninhaber der gemäß Artikel 37 benannten \
  zuständigen Behörde mit, dass er die Weitergabe von Daten verweigert oder ausgesetzt hat, und \
  gibt an, welche Maßnahmen nicht vereinbart oder umgesetzt wurden und bei welchen \
  Geschäftsgeheimnissen die Vertraulichkeit untergraben wurde."

def art4_8 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 8"
  "Wenn unter außergewöhnlichen Umständen der Dateninhaber, der Inhaber eines Geschäftsgeheimnisses \
  ist, nachweisen kann, dass er trotz der vom Nutzer gemäß Absatz 6 des vorliegenden Artikels \
  getroffenen technischen und organisatorischen Maßnahmen mit hoher Wahrscheinlichkeit einen \
  schweren wirtschaftlichen Schaden durch die Offenlegung von Geschäftsgeheimnissen erleiden wird, \
  kann er ein Datenzugangsverlangen für die betreffenden speziellen Daten im Einzelfall ablehnen. \
  Dieser Nachweis ist auf der Grundlage objektiver Fakten, insbesondere der Durchsetzbarkeit des \
  Schutzes von Geschäftsgeheimnissen in Drittländern, der Art und des Vertraulichkeitsgrads der \
  verlangten Daten sowie der Einzigartigkeit und Neuartigkeit des vernetzten Produkts hinreichend \
  zu begründen und dem Nutzer unverzüglich schriftlich vorzulegen. Verweigert der Dateninhaber die \
  Weitergabe von Daten gemäß vorliegendem Absatz, so teilt er dies der gemäß Artikel 37 benannten \
  zuständigen Behörde mit."

def art4_12 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 12"
  "Handelt es sich bei dem Nutzer nicht um die betroffene Person, deren personenbezogene Daten \
  verlangt werden, so darf der Dateninhaber personenbezogene Daten, die bei der Nutzung eines \
  vernetzten Produktes oder verbundenen Dienstes generiert werden, dem Nutzer nur dann \
  bereitstellen, wenn es für die Verarbeitung eine gültige Rechtsgrundlage gemäß Artikel 6 der \
  Verordnung (EU) 2016/679 gibt und gegebenenfalls die Bedingungen des Artikels 9 jener Verordnung \
  sowie des Artikels 5 Absatz 3 der Richtlinie 2002/58/EG erfüllt sind."

def art4_13 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 13"
  "Der Dateninhaber darf ohne Weiteres verfügbare Daten, bei denen es sich um \
  nicht-personenbezogene Daten handelt, nur auf der Grundlage eines Vertrags mit dem Nutzer nutzen. \
  Der Dateninhaber darf solche Daten nicht verwenden, um daraus Einblicke in die wirtschaftliche \
  Lage, Vermögenswerte und Produktionsmethoden des Nutzers oder in die Nutzung durch den Nutzer \
  auf jegliche andere Art, die die gewerbliche Position dieses Nutzers auf Märkten, auf denen \
  dieser tätig ist, untergraben könnte, zu erlangen."

def art5_1 : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 1"
  "Auf Verlangen eines Nutzers oder einer im Namen eines Nutzers handelnden Partei stellt der \
  Dateninhaber einem Dritten ohne Weiteres verfügbare Daten sowie die für die Auslegung und \
  Nutzung dieser Daten erforderlichen Metadaten unverzüglich, in derselben Qualität, die dem \
  Dateninhaber zur Verfügung steht, einfach, sicher, für den Nutzer unentgeltlich, in einem \
  umfassenden, strukturierten, gängigen und maschinenlesbaren Format und, soweit relevant und \
  technisch durchführbar, kontinuierlich und in Echtzeit bereit."

def art5_2 : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 2"
  "Absatz 1 gilt nicht für ohne Weiteres verfügbare Daten im Zusammenhang mit der Prüfung neuer \
  vernetzter Produkte, Stoffe oder Verfahren, die noch nicht in Verkehr gebracht werden, es sei \
  denn, ihre Verwendung durch Dritte ist vertraglich genehmigt."

def art5_3 : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 3"
  "Ein Unternehmen, das gemäß Artikel 3 der Verordnung (EU) 2022/1925 als Torwächter benannt \
  wurde, gilt nicht als im Sinne des vorliegenden Artikels zugelassener Dritter und ist daher \
  nicht berechtigt,"

def art5_3_a : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 3 Buchst. a"
  "einen Nutzer dazu aufzufordern oder durch geschäftliche Anreize in irgendeiner Weise, auch \
  durch eine finanzielle oder sonstige Gegenleistung, dafür zu gewinnen, Daten, die vom Nutzer \
  aufgrund eines Verlangens nach Artikel 4 Absatz 1 erlangt wurden, für einen seiner Dienste \
  bereitzustellen;"

def art5_3_b : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 3 Buchst. b"
  "einen Nutzer dazu aufzufordern oder durch geschäftliche Anreize dafür zu gewinnen, vom \
  Dateninhaber zu verlangen, gemäß Absatz 1 dieses Artikels Daten für einen seiner Dienste \
  bereitzustellen;"

def art5_3_c : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 3 Buchst. c"
  "von einem Nutzer Daten zu erhalten, die der Nutzer aufgrund eines Verlangens nach Artikel 4 \
  Absatz 1 erlangt hat."

def art5_7 : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 7"
  "Handelt es sich bei dem Nutzer nicht um die betroffene Person, deren personenbezogene Daten \
  verlangt werden, so dürfen personenbezogene Daten, die bei der Nutzung eines vernetzten \
  Produktes oder verbundenen Dienstes generiert werden, nur dann vom Dateninhaber dem Dritten \
  bereitgestellt werden, wenn es für die Verarbeitung eine gültige Rechtsgrundlage gemäß Artikel 6 \
  der Verordnung (EU) 2016/679 gibt und gegebenenfalls die Bedingungen des Artikels 9 jener \
  Verordnung sowie des Artikels 5 Absatz 3 der Richtlinie 2002/58/EG erfüllt sind."

def art5_9 : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 9"
  "Geschäftsgeheimnisse werden gewahrt und Dritten gegenüber nur insoweit offengelegt, als diese \
  Offenlegung für den zwischen dem Nutzer und dem Dritten vereinbarten Zweck unbedingt \
  erforderlich ist. Der Dateninhaber oder, wenn sie nicht dieselbe Person sind, der Inhaber des \
  Geschäftsgeheimnisses ermittelt, auch in den relevanten Metadaten, die als Geschäftsgeheimnisse \
  geschützten Daten und vereinbart mit dem Dritten alle angemessenen technischen und \
  organisatorischen Maßnahmen, die erforderlich sind, um die Vertraulichkeit der weitergegebenen \
  Daten zu wahren; dies gilt etwa für Mustervertragsklauseln, Vertraulichkeitsvereinbarungen, \
  strenge Zugangsprotokolle, technische Normen und die Anwendung von Verhaltenskodizes."

def art5_10 : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 10"
  "Wenn keine Einigung über die in Absatz 9 des vorliegenden Artikels genannten erforderlichen \
  Maßnahmen erzielt wird oder wenn von dem Dritten die gemäß Absatz 9 des vorliegenden Artikels \
  vereinbarten Maßnahmen nicht umgesetzt werden oder die Vertraulichkeit der Geschäftsgeheimnisse \
  verletzt wird, kann der Dateninhaber die Weitergabe von Daten, die als Geschäftsgeheimnisse \
  ermittelt wurden, verweigern oder gegebenenfalls aussetzen. Die Entscheidung des Dateninhabers \
  ist ordnungsgemäß zu begründen und dem Dritten unverzüglich schriftlich mitzuteilen. In solchen \
  Fällen teilt der Dateninhaber der gemäß Artikel 37 benannten zuständigen Behörde mit, dass er \
  die Weitergabe von Daten verweigert oder ausgesetzt hat, und gibt an, welche Maßnahmen nicht \
  vereinbart oder umgesetzt wurden und bei welchen Geschäftsgeheimnissen die Vertraulichkeit \
  verletzt wurde."

def art5_11 : Zitat := zitat "02023R2854-20231222" "Art. 5 Abs. 11"
  "Wenn unter außergewöhnlichen Umständen der Dateninhaber, der Inhaber eines Geschäftsgeheimnisses \
  ist, nachweisen kann, dass er trotz der vom Dritten gemäß Absatz 9 des vorliegenden Artikels \
  getroffenen technischen und organisatorischen Maßnahmen mit hoher Wahrscheinlichkeit einen \
  schweren wirtschaftlichen Schaden durch eine Offenlegung von Geschäftsgeheimnissen erleiden \
  wird, kann er das Datenzugangsverlangen für die betreffenden speziellen Daten im Einzelfall \
  ablehnen. Dieser Nachweis ist auf der Grundlage objektiver Fakten, insbesondere der \
  Durchsetzbarkeit des Schutzes von Geschäftsgeheimnissen in Drittländern, der Art und des Grads \
  der Vertraulichkeit der verlangten Daten sowie der Einzigartigkeit und Neuartigkeit des \
  vernetzten Produkts hinreichend zu begründen und Dritten unverzüglich schriftlich vorzulegen. \
  Verweigert der Dateninhaber die Weitergabe von Daten gemäß diesem Absatz, so teilt er dies der \
  gemäß Artikel 37 benannten zuständigen Behörde mit."

def art6_2_d : Zitat := zitat "02023R2854-20231222" "Art. 6 Abs. 2 Buchst. d"
  "die erhaltenen Daten einem Unternehmen, das gemäß Artikel 3 der Verordnung (EU) 2022/1925 als \
  Torwächter benannt wurde, bereitzustellen;"

def art7_1_uabs1 : Zitat := zitat "02023R2854-20231222" "Art. 7 Abs. 1 UAbs. 1"
  "Die Pflichten nach diesem Kapitel gelten nicht für Daten, die bei der Nutzung von vernetzten \
  Produkten generiert werden, die von einem Kleinstunternehmen oder einem Kleinunternehmen \
  hergestellt oder konzipiert werden oder die bei der Nutzung von verbundenen Diensten generiert \
  werden, die von einem solchen Unternehmen erbracht werden, sofern dieses Unternehmen kein \
  Partnerunternehmen oder kein verbundenes Unternehmen im Sinne des Artikels 3 des Anhangs der \
  Empfehlung 2003/361/EG hat, das nicht als Kleinstunternehmen oder Kleinunternehmen gilt, und \
  sofern das Kleinstunternehmen oder Kleinunternehmen nicht als Unterauftragnehmer mit der \
  Herstellung oder der Konzeption eines vernetzten Produkts oder der Erbringung eines verbundenen \
  Dienstes beauftragt wurde."

def art7_1_uabs2 : Zitat := zitat "02023R2854-20231222" "Art. 7 Abs. 1 UAbs. 2"
  "Das Gleiche gilt für Daten, die durch die Nutzung von vernetzten Produkten generiert werden, die \
  von einem Unternehmen hergestellt werden, das seit weniger als einem Jahr als mittleres \
  Unternehmen im Sinne des Artikels 2 des Anhangs der Empfehlung 2003/361/EG eingestuft ist, oder \
  für verbundene Dienste, die von einem solchen Unternehmen erbracht werden, und für vernetzten \
  Produkte für ein Jahr nach dem Zeitpunkt ihres Inverkehrbringens durch ein mittleres Unternehmen."

def art7_2 : Zitat := zitat "02023R2854-20231222" "Art. 7 Abs. 2"
  "Vertragsklauseln, die zum Nachteil des Nutzers die Anwendung der Rechte des Nutzers nach diesem \
  Kapitel ausschließen, davon abweichen oder die Wirkung dieser Rechte abändern, sind für den \
  Nutzer nicht bindend."

def art50_geltung : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 2"
  "Sie gilt ab dem 12. September 2025."

def art50_art3_1 : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 3"
  "Die Verpflichtung gemäß Artikel 3 Absatz 1 gilt für vernetzte Produkte und die mit ihnen \
  verbundenen Dienste, die nach dem 12. September 2026 in Verkehr gebracht wurden."

/-! ## Geltungsbeginn und Stichtage (Art. 50 UAbs. 2 und 3) -/

/-- Allgemeiner Geltungsbeginn der Verordnung (EU) 2023/2854: 12. September 2025
    (Art. 50 UAbs. 2). -/
def geltungAllgemein : DatumZahl := 20250912

/-- Stichtag für die Konzeptionspflicht nach Art. 3 Abs. 1 (Art. 50 UAbs. 3):
    12. September 2026 (gilt für Produkte/Dienste, die *nach* diesem Datum in Verkehr gebracht
    wurden, d. h. ab dem 13. September 2026). -/
def stichtagArt3Abs1 : DatumZahl := 20260912

/-- Art. 50 UAbs. 2: Gilt der Data Act allgemein am `stichtag`? -/
def dataActAllgemeinGeltend (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ geltungAllgemein)

/-- Art. 50 UAbs. 3: Gilt die Konzeptionspflicht nach Art. 3 Abs. 1 für ein Produkt oder einen
    verbundenen Dienst mit Inverkehrbringensdatum `inverkehrbringen` (striktes „nach dem
    12. September 2026“, also `> 20260912`)? -/
def art3Abs1ZeitlichAnwendbar (inverkehrbringen : DatumZahl) : Bool :=
  decide (inverkehrbringen > stichtagArt3Abs1)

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

/-- Lesarten zu „Das Gleiche gilt“ in Art. 7 Abs. 1 UAbs. 2 für mittlere Unternehmen. -/
inductive LesartArt7Abs1Uabs2 where
  /-- Enge Übertragung: „Das Gleiche gilt“ erstreckt nur die Befreiung von Kapitel II im Rahmen
      der beiden Ein-Jahres-Fristen auf mittlere Unternehmen, ohne die Rückausnahmen aus UAbs. 1
      (Unterauftragnehmer und Partner- oder verbundene Unternehmen) zu übertragen. -/
  | nurFristen
  /-- Volle Übertragung: „Das Gleiche gilt“ überträgt sowohl die Befreiung als auch beide
      Rückausnahmen aus UAbs. 1 (Ausschluss bei Unterauftragnehmerschaft und bei
      Partner- oder verbundenen Unternehmen oberhalb der maßgeblichen Schwelle). -/
  | mitBeidenRueckausnahmen
deriving DecidableEq, Repr

/-- Angaben zur Prüfung der KMU-Befreiung nach Art. 7 Abs. 1. -/
structure KmuProfilKapitelII where
  groesse : Unternehmensgroesse
  /-- Partner- oder verbundenes Unternehmen i. S. d. Art. 3 Anhang Empfehlung 2003/361/EG oberhalb
      der maßgeblichen Schwelle (bei Kleinst- oder Kleinunternehmen: kein Kleinst- oder Kleinunternehmen;
      bei mittleren Unternehmen unter `LesartArt7Abs1Uabs2.mitBeidenRueckausnahmen` entsprechend). -/
  hatVerbundOberhalbSchwelle : Bool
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
    * Mittlere Unternehmen (UAbs. 2): je nach `LesartArt7Abs1Uabs2` greifen die Rückausnahmen aus
      UAbs. 1 (Unterauftragnehmer und Partner- oder verbundene Unternehmen) mit oder nicht; im Übrigen
      befreit (`.ja`), wenn entweder seit weniger als einem Jahr (`< 12` volle Monate) als mittleres
      Unternehmen eingestuft oder (nur für vernetzte Produkte) weniger als ein Jahr (`< 12` volle
      Monate) seit Inverkehrbringen vergangen ist. Fehlen die Monatsangaben, ist das Ergebnis
      `.offen`.
    * Große Unternehmen: nie befreit (`.nein`). -/
def kmuAusnahmeKapitelII (l : LesartArt7Abs1Uabs2) (p : KmuProfilKapitelII) : Ergebnis :=
  match p.groesse with
  | .gross => .nein
  | .kleinst | .klein =>
    if p.hatVerbundOberhalbSchwelle || p.alsUnterauftragnehmerBeauftragt then .nein
    else .ja
  | .mittel =>
    let rueckausnahmeGreift :=
      match l with
      | .nurFristen => false
      | .mitBeidenRueckausnahmen =>
        p.hatVerbundOberhalbSchwelle || p.alsUnterauftragnehmerBeauftragt
    if rueckausnahmeGreift then .nein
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

/-- Art. 3 Abs. 1 i. V. m. Art. 7 Abs. 1 und Art. 50 UAbs. 3: Besteht eine Pflicht zum
    standardmäßig direkten Datenzugang durch Technikgestaltung? -/
def direkterZugangPflicht (l : LesartArt7Abs1Uabs2) (inverkehrbringen : DatumZahl)
    (imAnwendungsbereich : Bool) (kmu : KmuProfilKapitelII)
    (relevantUndTechnischDurchfuehrbar : Option Bool) : Ergebnis :=
  if !imAnwendungsbereich || !art3Abs1ZeitlichAnwendbar inverkehrbringen then .nein
  else
    match kmuAusnahmeKapitelII l kmu with
    | .ja => .nein
    | .offen => .offen
    | .nein =>
      match relevantUndTechnischDurchfuehrbar with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Zustand der Geschäftsgeheimnis-Schutzmaßnahmen bezogen auf die konkret betroffenen
    Geschäftsgeheimnis-Daten (Art. 4 Abs. 6 bis 8 für Nutzer; Art. 5 Abs. 9 bis 11 für Dritte).
    Eine zulässige Verweigerung oder Aussetzung erfasst stets nur die als Geschäftsgeheimnis
    eingestuften bzw. ermittelten speziellen Daten, nicht das gesamte Zugangsverlangen hinsichtlich
    sonstiger (nicht geschützter) Daten. -/
inductive GeschaeftsgeheimnisLage where
  /-- Die betreffenden Daten enthalten keine Geschäftsgeheimnisse. -/
  | nichtBetroffen
  /-- Erforderliche Vertraulichkeitsmaßnahmen nach Art. 4 Abs. 6 bzw. Art. 5 Abs. 9 vereinbart
      und eingehalten. -/
  | massnahmenVereinbartUndEingehalten
  /-- Art. 4 Abs. 7 bzw. Art. 5 Abs. 10: Keine Einigung über erforderliche Maßnahmen,
      Nichtumsetzung oder Vertraulichkeitsbruch. Verweigerung/Aussetzung setzt ordnungsgemäße
      Begründung und unverzügliche schriftliche Mitteilung an Nutzer bzw. Dritten voraus
      (`begruendetUndSchriftlichMitgeteilt`). -/
  | keineEinigungOderVerletzung (begruendetUndSchriftlichMitgeteilt : Option Bool)
  /-- Art. 4 Abs. 8 bzw. Art. 5 Abs. 11: Außergewöhnlicher Einzelfall mit hoher Wahrscheinlichkeit
      eines schweren wirtschaftlichen Schadens trotz getroffener Maßnahmen. Erfordert Nachweis auf
      Grundlage objektiver Fakten (`nachweisErbracht`) sowie hinreichend begründete unverzügliche
      schriftliche Vorlage (`begruendetUndSchriftlichMitgeteilt`). -/
  | aussergewoehnlicherSchaden (nachweisErbracht : Option Bool)
      (begruendetUndSchriftlichMitgeteilt : Option Bool)
deriving DecidableEq, Repr

/-- Gemeinsame Prüfung der Geschäftsgeheimnis-Schranke (bezogen auf die betroffenen speziellen
    Daten nach Art. 4 Abs. 6–8 bzw. Art. 5 Abs. 9–11) und des Datenschutzvorbehalts bei
    Nutzer ≠ betroffene Person (Art. 4 Abs. 12 bzw. Art. 5 Abs. 7).
    * Ohne ordnungsgemäße Begründung und unverzügliche schriftliche Mitteilung (`some false` oder
      `none`) ist eine Verweigerung/Aussetzung nicht wirksam ausgeübt (`.offen`, da die weitere
      Durchsetzung bzw. Nachholung im Aufsichts- oder Streitbeilegungsverfahren liegt). -/
private def pruefeGeheimnisUndDatenschutz (geheimnisLage : GeschaeftsgeheimnisLage)
    (personenbezogenFremdePerson : Bool) (dsgvoRechtsgrundlage : Option Bool) : Ergebnis :=
  match geheimnisLage with
  | .keineEinigungOderVerletzung (some true) => .nein
  | .keineEinigungOderVerletzung (some false) | .keineEinigungOderVerletzung none => .offen
  | .aussergewoehnlicherSchaden (some true) (some true) => .nein
  | .aussergewoehnlicherSchaden (some true) (some false)
  | .aussergewoehnlicherSchaden (some true) none
  | .aussergewoehnlicherSchaden none _ => .offen
  | .nichtBetroffen | .massnahmenVereinbartUndEingehalten
  | .aussergewoehnlicherSchaden (some false) _ =>
    if personenbezogenFremdePerson then
      match dsgvoRechtsgrundlage with
      | some true => .ja
      | some false => .nein
      | none => .offen
    else .ja

/-- Eingaben für das indirekte Datenzugangsverlangen des Nutzers nach Art. 4 Abs. 1, 2 Satz 1,
    6–8 und 12 bezogen auf einen bestimmten Datensatz. -/
structure IndirekterZugangAnfrage where
  stichtag : DatumZahl
  imAnwendungsbereich : Bool
  kmu : KmuProfilKapitelII
  /-- Ist direkter Zugang nach Art. 3 Abs. 1 bereits möglich? -/
  direkterZugangMoeglich : Bool
  /-- Handelt es sich um „ohne Weiteres verfügbare Daten“ (Art. 2 Nr. 17)? -/
  ohneWeiteresVerfuegbar : Option Bool
  /-- Art. 4 Abs. 2 Satz 1: Liegt eine vertragliche Sicherheitsbeschränkung wegen drohender
      schwerwiegender nachteiliger Auswirkungen auf Gesundheit oder Sicherheit vor? -/
  sicherheitsbeschraenkungVereinbart : Bool
  sicherheitsRisikoErheblich : Option Bool
  /-- Art. 4 Abs. 6–8: Geschäftsgeheimnis-Schutz und Handbremse für die betroffenen Daten. -/
  geheimnisLage : GeschaeftsgeheimnisLage
  /-- Art. 4 Abs. 12: Enthält der Datensatz personenbezogene Daten einer anderen Person als dem
      Nutzer, und falls ja, besteht eine gültige Rechtsgrundlage nach Art. 6 DSGVO (ggf. Art. 9
      DSGVO / Art. 5 Abs. 3 ePrivacy-RL)? -/
  personenbezogenFremdePerson : Bool
  dsgvoRechtsgrundlage : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1, 2 Satz 1, 6, 7, 8 und 12 i. V. m. Art. 7 Abs. 1 und Art. 50 UAbs. 2: Besteht
    ein Anspruch des Nutzers auf unentgeltliche, unverzügliche indirekte Bereitstellung der
    konkret verlangten Daten?
    * Vor dem 12. September 2025, außerhalb von Kapitel II, bei KMU-Ausnahme oder wenn bereits
      direkter Zugang besteht: `.nein`.
    * Bei wirksamer Sicherheitsbeschränkung (Abs. 2 Satz 1), wirksam begründeter und schriftlich
      mitgeteilter Geschäftsgeheimnis-Verweigerung für diese speziellen Daten (Abs. 7 oder Abs. 8)
      oder fehlender DSGVO-Rechtsgrundlage für fremde personenbezogene Daten (Abs. 12): `.nein`.
    * Sonstige nicht als Geschäftsgeheimnis geschützte Daten eines Verlangens werden von einer
      Verweigerung nach Abs. 7 oder Abs. 8 nicht erfasst.
    * Ungeklärte unbestimmte Rechtsbegriffe (`none`) oder fehlende Begründung/Schriftlichkeit bei
      einer Geschäftsgeheimnis-Verweigerung führen ehrlich zu `.offen`. -/
def indirekterZugangAnspruch (l : LesartArt7Abs1Uabs2) (a : IndirekterZugangAnfrage) : Ergebnis :=
  if !dataActAllgemeinGeltend a.stichtag || !a.imAnwendungsbereich || a.direkterZugangMoeglich then
    .nein
  else
    match kmuAusnahmeKapitelII l a.kmu with
    | .ja => .nein
    | .offen => .offen
    | .nein =>
      match a.ohneWeiteresVerfuegbar with
      | some false => .nein
      | none => .offen
      | some true =>
        -- Sicherheitsvorbehalt nach Art. 4 Abs. 2 Satz 1
        if a.sicherheitsbeschraenkungVereinbart then
          match a.sicherheitsRisikoErheblich with
          | some true => .nein
          | none => .offen
          | some false =>
            -- Vertragliche Beschränkung ohne tatsächliches Sicherheitsrisiko deckt Verweigerung
            -- nicht (unzulässige Abweichung i. S. d. Art. 7 Abs. 2)
            pruefeGeheimnisUndDatenschutz a.geheimnisLage a.personenbezogenFremdePerson
              a.dsgvoRechtsgrundlage
        else
          pruefeGeheimnisUndDatenschutz a.geheimnisLage a.personenbezogenFremdePerson
            a.dsgvoRechtsgrundlage

/-- Art. 4 Abs. 13: Darf der Dateninhaber ohne Weiteres verfügbare nicht-personenbezogene Daten
    nutzen? Erforderlich ist stets ein Vertrag mit dem Nutzer (Satz 1); zudem verbietet Satz 2
    sowohl die Nutzung zur Erlangung von Einblicken in die wirtschaftliche Lage, Vermögenswerte und
    Produktionsmethoden des Nutzers (`einblickeLageVermoegenProduktion`) als auch in die Nutzung
    durch den Nutzer auf jegliche andere Art, die die gewerbliche Position des Nutzers auf seinen
    Märkten untergraben könnte (`sonstigeUntergrabung`). -/
def dateninhaberNutzungNichtPersonenbezogen (l : LesartArt7Abs1Uabs2) (stichtag : DatumZahl)
    (imAnwendungsbereich : Bool) (kmu : KmuProfilKapitelII)
    (vertragMitNutzer : Bool)
    (einblickeLageVermoegenProduktion : Option Bool)
    (sonstigeUntergrabung : Option Bool) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag || !imAnwendungsbereich then .offen
  else
    match kmuAusnahmeKapitelII l kmu with
    | .ja => .offen
    | .offen => .offen
    | .nein =>
      if !vertragMitNutzer then .nein
      else
        match einblickeLageVermoegenProduktion, sonstigeUntergrabung with
        | some true, _ | _, some true => .nein
        | some false, some false => .ja
        | _, _ => .offen

/-! ## Weitergabe an Dritte und strikter Torwächter-Ausschluss (Art. 5, Art. 6 Abs. 2 Buchst. d) -/

/-- Handlungen im Zusammenhang mit dem Torwächter-Ausschluss nach Art. 5 Abs. 3 (Adressat: der
    Torwächter) und Art. 6 Abs. 2 Buchst. d (Adressat: der Dritte). -/
inductive TorwaechterHandlung where
  /-- Art. 5 Abs. 3 Buchst. a (Adressat: Torwächter): Nutzer auffordern oder durch Anreize
      gewinnen, Art.-4-Daten bereitzustellen. -/
  | aufforderungArt4Daten
  /-- Art. 5 Abs. 3 Buchst. b (Adressat: Torwächter): Nutzer auffordern oder durch Anreize
      gewinnen, Art.-5-Weitergabe zu verlangen. -/
  | aufforderungArt5Weitergabe
  /-- Art. 5 Abs. 3 Buchst. c (Adressat: Torwächter): vom Nutzer Daten empfangen, die dieser nach
      Art. 4 Abs. 1 erlangt hat. -/
  | empfangArt4DatenVonNutzer
  /-- Art. 5 Abs. 1 i. V. m. Abs. 3 (Adressat: Torwächter): Daten direkt vom Dateninhaber als
      Dritter nach Art. 5 erhalten. -/
  | direkterEmpfangNachArt5
  /-- Art. 6 Abs. 2 Buchst. d (Adressat: der Dritte, der Daten nach Art. 5 erhalten hat):
      Weiterleitung der erhaltenen Daten an ein als Torwächter benanntes Unternehmen. -/
  | weiterleitungDurchDritten
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3 und Art. 6 Abs. 2 Buchst. d: Ist die jeweilige Datenbezugs-, Anreiz- oder
    Weiterleitungshandlung zulässig?
    * Die Verbote des Art. 5 Abs. 3 Buchst. a bis c und des direkten Bezugs nach Art. 5 Abs. 1
      i. V. m. Abs. 3 richten sich an das gemäß Art. 3 DMA benannte Torwächter-Unternehmen.
    * Das Weiterleitungsverbot des Art. 6 Abs. 2 Buchst. d richtet sich demgegenüber an den
      **Dritten**, der Daten nach Art. 5 erhalten hat: ihm ist untersagt, diese Daten einem
      benannten DMA-Torwächter bereitzustellen.
    Ab dem 12. September 2025 sind sämtliche dieser Handlungen bei Beteiligung eines benannten
    DMA-Torwächters unzulässig (`.nein`). Bei Nicht-Torwächtern richtet sich die Zulässigkeit nach
    den sonstigen Voraussetzungen (`.offen`). -/
def torwaechterHandlungZulaessig (stichtag : DatumZahl)
    (benannterTorwaechterDMA : Bool) (handlung : TorwaechterHandlung) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag then .offen
  else
    match handlung with
    | .aufforderungArt4Daten | .aufforderungArt5Weitergabe
    | .empfangArt4DatenVonNutzer | .direkterEmpfangNachArt5
    | .weiterleitungDurchDritten =>
      if benannterTorwaechterDMA then .nein else .offen

/-- Eingaben für den Drittweitergabeanspruch nach Art. 5 Abs. 1 bis 3, 7 und 9 bis 11 bezogen auf
    einen bestimmten Datensatz. -/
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
  /-- Art. 5 Abs. 9 Satz 1: Soweit die betroffenen Daten Geschäftsgeheimnisse enthalten, ist deren
      Offenlegung für den zwischen Nutzer und Drittem vereinbarten Zweck unbedingt erforderlich? -/
  offenlegungFuerZweckUnbedingtErforderlich : Option Bool
  /-- Art. 5 Abs. 9–11: Geschäftsgeheimnis-Schutz und Handbremse für die betroffenen speziellen
      Daten. -/
  geheimnisLage : GeschaeftsgeheimnisLage
  /-- Art. 5 Abs. 7: Enthält der Datensatz personenbezogene Daten einer anderen Person als dem
      Nutzer, und besteht eine gültige Rechtsgrundlage nach Art. 6 DSGVO (ggf. Art. 9 DSGVO /
      Art. 5 Abs. 3 ePrivacy-RL)? -/
  personenbezogenFremdePerson : Bool
  dsgvoRechtsgrundlage : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1, 2, 3, 7 und 9 bis 11 i. V. m. Art. 7 Abs. 1 und Art. 50 UAbs. 2: Besteht eine
    Pflicht des Dateninhabers zur Bereitstellung der konkret verlangten Daten an den vom Nutzer
    benannten Dritten (für den Nutzer unentgeltlich)?
    * Benannte DMA-Torwächter sind absolut ausgeschlossen (Art. 5 Abs. 3 → `.nein`).
    * Geschäftsgeheimnisse werden Dritten nach Art. 5 Abs. 9 Satz 1 nur insoweit offengelegt, als
      dies für den zwischen Nutzer und Drittem vereinbarten Zweck unbedingt erforderlich ist; im
      Übrigen greifen Art. 5 Abs. 10 und 11 für die betroffenen speziellen Daten (mit
      Begründungs- und unverzüglicher schriftlicher Mitteilungspflicht gegenüber dem Dritten).
    * Bei personenbezogenen Daten einer anderen Person als dem Nutzer greift der
      Datenschutzvorbehalt nach Art. 5 Abs. 7. -/
def drittweitergabePflicht (l : LesartArt7Abs1Uabs2) (a : DrittweitergabeAnfrage) : Ergebnis :=
  if !dataActAllgemeinGeltend a.stichtag || !a.imAnwendungsbereich || !a.nutzerVerlangenLiegtVor then
    .nein
  else if a.empfaengerIstTorwaechterDMA then .nein
  else if a.pruefdatenNochNichtInVerkehr && !a.pruefdatenVertraglichGenehmigt then .nein
  else
    match kmuAusnahmeKapitelII l a.kmu with
    | .ja => .nein
    | .offen => .offen
    | .nein =>
      match a.ohneWeiteresVerfuegbar with
      | some false => .nein
      | none => .offen
      | some true =>
        if a.geheimnisLage != .nichtBetroffen then
          match a.offenlegungFuerZweckUnbedingtErforderlich with
          | some false => .nein
          | none => .offen
          | some true =>
            pruefeGeheimnisUndDatenschutz a.geheimnisLage a.personenbezogenFremdePerson
              a.dsgvoRechtsgrundlage
        else
          pruefeGeheimnisUndDatenschutz a.geheimnisLage a.personenbezogenFremdePerson
            a.dsgvoRechtsgrundlage

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Beispielprofil eines großen, nicht privilegierten Herstellers. -/
private def beispielGross : KmuProfilKapitelII where
  groesse := .gross
  hatVerbundOberhalbSchwelle := false
  alsUnterauftragnehmerBeauftragt := false
  istVernetztesProdukt := true
  monateAlsMittleres := none
  monateSeitInverkehrbringen := none

/-- Beidseitige Stichtagsgrenzen nach Art. 50 UAbs. 2 (`20250911`/`20250912`) und UAbs. 3
    (`20260912`/`20260913`, striktes „nach dem 12. September 2026“). -/
theorem art50_stichtagsgrenzen :
    dataActAllgemeinGeltend 20250911 = false ∧
    dataActAllgemeinGeltend 20250912 = true ∧
    art3Abs1ZeitlichAnwendbar 20260912 = false ∧
    art3Abs1ZeitlichAnwendbar 20260913 = true := by
  decide

/-- Art. 3 Abs. 1: Beidseitige Stichtagsgrenze (`20260912`/`20260913`) und ehrliches `.offen`
    bei ungeklärter technischer Durchführbarkeit. -/
theorem art3_1_grenzen_und_offen :
    direkterZugangPflicht .mitBeidenRueckausnahmen 20260912 true beispielGross (some true) = .nein ∧
    direkterZugangPflicht .mitBeidenRueckausnahmen 20260913 true beispielGross (some true) = .ja ∧
    direkterZugangPflicht .mitBeidenRueckausnahmen 20260913 true beispielGross none = .offen ∧
    direkterZugangPflicht .mitBeidenRueckausnahmen 20260913 true beispielGross (some false) = .nein := by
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

/-- Art. 7 Abs. 1: KMU-Ausnahmen, Verbund- und Unterauftragnehmer-Rückausnahmen, Lesarten zu
    „Das Gleiche gilt“ in UAbs. 2 sowie beidseitige 1-Jahres-Grenzen (`11` vs. `12` Monate) für
    mittlere Unternehmen. -/
theorem art7_1_kmu_grenzen :
    -- Kleinst- und Kleinunternehmen ohne Verbund und ohne Unterauftrag → befreit
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.kleinst, false, false, true, none, none⟩ = .ja ∧
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.klein, false, false, false, none, none⟩ = .ja ∧
    -- Verbund mit Nicht-Kleinst-/Kleinunternehmen oder Unterauftragnehmer → keine Befreiung
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.klein, true, false, true, none, none⟩ = .nein ∧
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.kleinst, false, true, true, none, none⟩ = .nein ∧
    -- Mittleres Unternehmen: 11 vs. 12 Monate seit Einstufung (auch für verbundene Dienste)
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, false, false, false, some 11, none⟩ = .ja ∧
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, false, false, false, some 12, none⟩ = .nein ∧
    -- Mittleres Unternehmen (≥ 12 Monate eingestuft): 11 vs. 12 Monate ab Inverkehrbringen Produkt
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, false, false, true, some 24, some 11⟩ = .ja ∧
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, false, false, true, some 24, some 12⟩ = .nein ∧
    -- Verbundener Dienst genießt die produktbezogene 1-Jahres-Frist ab Inverkehrbringen nicht
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, false, false, false, some 24, some 3⟩ = .nein ∧
    -- Lesartenvergleich Art. 7 Abs. 1 UAbs. 2 („Das Gleiche gilt“) bei Unterauftrag / Verbund
    kmuAusnahmeKapitelII .nurFristen ⟨.mittel, false, true, true, some 6, none⟩ = .ja ∧
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, false, true, true, some 6, none⟩ = .nein ∧
    kmuAusnahmeKapitelII .nurFristen ⟨.mittel, true, false, true, some 6, none⟩ = .ja ∧
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, true, false, true, some 6, none⟩ = .nein ∧
    -- Fehlende Monatsangaben beim mittleren Unternehmen → offen
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen ⟨.mittel, false, false, true, none, none⟩ = .offen ∧
    -- Großes Unternehmen → nie befreit
    kmuAusnahmeKapitelII .mitBeidenRueckausnahmen beispielGross = .nein := by
  decide

/-- Art. 4 Abs. 1, 2 Satz 1, 6–8, 12 und 13: Positivbeispiel, Stichtag, Geschäftsgeheimnis-
    Handbremse samt Begründungs- und Schriftlichkeitsgebot, Sicherheitsvorbehalt (inkl. Gegenprobe
    `some false`), Datenschutzvorbehalt und getrennte Verbote in Art. 4 Abs. 13 Satz 2. -/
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
    indirekterZugangAnspruch .mitBeidenRueckausnahmen { basis with stichtag := 20250911 } = .nein ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen basis = .ja ∧
    -- Geschäftsgeheimnis-Handbremse (Abs. 7 und Abs. 8) inkl. Begründung/Schriftlichkeit
    indirekterZugangAnspruch .mitBeidenRueckausnahmen
      { basis with geheimnisLage := .keineEinigungOderVerletzung (some true) } = .nein ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen
      { basis with geheimnisLage := .keineEinigungOderVerletzung (some false) } = .offen ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen
      { basis with geheimnisLage := .keineEinigungOderVerletzung none } = .offen ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen
      { basis with geheimnisLage := .aussergewoehnlicherSchaden (some true) (some true) } = .nein ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen
      { basis with geheimnisLage := .aussergewoehnlicherSchaden (some true) (some false) } = .offen ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen
      { basis with geheimnisLage := .aussergewoehnlicherSchaden none (some true) } = .offen ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen
      { basis with geheimnisLage := .aussergewoehnlicherSchaden (some false) (some false) } = .ja ∧
    -- Sicherheitsvorbehalt (Abs. 2 Satz 1) inkl. Gegenprobe `some false`
    indirekterZugangAnspruch .mitBeidenRueckausnahmen { basis with
      sicherheitsbeschraenkungVereinbart := true
      sicherheitsRisikoErheblich := some true } = .nein ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen { basis with
      sicherheitsbeschraenkungVereinbart := true
      sicherheitsRisikoErheblich := none } = .offen ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen { basis with
      sicherheitsbeschraenkungVereinbart := true
      sicherheitsRisikoErheblich := some false } = .ja ∧
    -- Personenbezogene Daten Dritter ohne DSGVO-Rechtsgrundlage (Abs. 12)
    indirekterZugangAnspruch .mitBeidenRueckausnahmen { basis with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := some false } = .nein ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen { basis with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := none } = .offen ∧
    indirekterZugangAnspruch .mitBeidenRueckausnahmen { basis with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := some true } = .ja ∧
    -- Art. 4 Abs. 13: Vertragspflicht und getrennte Verbote nach Satz 2
    dateninhaberNutzungNichtPersonenbezogen .mitBeidenRueckausnahmen
      20250912 true beispielGross false (some false) (some false) = .nein ∧
    dateninhaberNutzungNichtPersonenbezogen .mitBeidenRueckausnahmen
      20250912 true beispielGross true (some true) (some false) = .nein ∧
    dateninhaberNutzungNichtPersonenbezogen .mitBeidenRueckausnahmen
      20250912 true beispielGross true (some false) (some true) = .nein ∧
    dateninhaberNutzungNichtPersonenbezogen .mitBeidenRueckausnahmen
      20250912 true beispielGross true none (some false) = .offen ∧
    dateninhaberNutzungNichtPersonenbezogen .mitBeidenRueckausnahmen
      20250912 true beispielGross true (some false) none = .offen ∧
    dateninhaberNutzungNichtPersonenbezogen .mitBeidenRueckausnahmen
      20250912 true beispielGross true (some false) (some false) = .ja := by
  decide

/-- Art. 5 Abs. 3: Ein benannter DMA-Torwächter ist absolut kein zugelassener Dritter und kann
    niemals Daten über Art. 5 Abs. 1 verlangen oder erhalten. -/
theorem art5_3_torwaechter_absolut_ausgeschlossen (l : LesartArt7Abs1Uabs2)
    (a : DrittweitergabeAnfrage) (h : a.empfaengerIstTorwaechterDMA = true) :
    drittweitergabePflicht l a = .nein := by
  unfold drittweitergabePflicht
  by_cases h1 : (!dataActAllgemeinGeltend a.stichtag || !a.imAnwendungsbereich ||
      !a.nutzerVerlangenLiegtVor) = true
  · simp [h1]
  · simp [h1, h]

/-- Art. 5 Abs. 1, 2, 7 und 9–11: Regulärer Dritter (kein Torwächter) erhält Daten; Gegenprobe
    ohne Nutzerverlangen; Prüfdaten noch nicht in Verkehr gebrachter Produkte; Zweckerforderlichkeit
    und Handbremse bei Geschäftsgeheimnissen (Art. 5 Abs. 9–11) sowie DSGVO-Vorbehalt (Art. 5
    Abs. 7). -/
theorem art5_drittweitergabe_beispiele :
    let regulaer : DrittweitergabeAnfrage := {
      stichtag := 20250912
      imAnwendungsbereich := true
      kmu := beispielGross
      nutzerVerlangenLiegtVor := true
      empfaengerIstTorwaechterDMA := false
      pruefdatenNochNichtInVerkehr := false
      pruefdatenVertraglichGenehmigt := false
      ohneWeiteresVerfuegbar := some true
      offenlegungFuerZweckUnbedingtErforderlich := some true
      geheimnisLage := .nichtBetroffen
      personenbezogenFremdePerson := false
      dsgvoRechtsgrundlage := none
    }
    drittweitergabePflicht .mitBeidenRueckausnahmen regulaer = .ja ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen
      { regulaer with nutzerVerlangenLiegtVor := false } = .nein ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen
      { regulaer with empfaengerIstTorwaechterDMA := true } = .nein ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen
      { regulaer with pruefdatenNochNichtInVerkehr := true } = .nein ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      pruefdatenNochNichtInVerkehr := true
      pruefdatenVertraglichGenehmigt := true } = .ja ∧
    -- Art. 5 Abs. 9–11: Geschäftsgeheimnisse nur bei unbedingter Zweckerforderlichkeit
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      geheimnisLage := .massnahmenVereinbartUndEingehalten
      offenlegungFuerZweckUnbedingtErforderlich := some false } = .nein ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      geheimnisLage := .massnahmenVereinbartUndEingehalten
      offenlegungFuerZweckUnbedingtErforderlich := none } = .offen ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      geheimnisLage := .massnahmenVereinbartUndEingehalten
      offenlegungFuerZweckUnbedingtErforderlich := some true } = .ja ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      geheimnisLage := .keineEinigungOderVerletzung (some true) } = .nein ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      geheimnisLage := .keineEinigungOderVerletzung (some false) } = .offen ∧
    -- Art. 5 Abs. 7: Datenschutzvorbehalt bei Nutzer ≠ betroffene Person
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := some false } = .nein ∧
    drittweitergabePflicht .mitBeidenRueckausnahmen { regulaer with
      personenbezogenFremdePerson := true
      dsgvoRechtsgrundlage := some true } = .ja := by
  decide

-- Definitionssätze zu Art. 5 Abs. 3, Art. 6 Abs. 2 Buchst. d und Art. 7 Abs. 2 --

/-- Art. 5 Abs. 3 und Art. 6 Abs. 2 Buchst. d: Ab dem 12. September 2025 sind sämtliche
    modellierten Handlungen zugunsten eines benannten DMA-Torwächters (eigene Handlungen des
    Torwächters nach Art. 5 Abs. 3 sowie Weiterleitung durch einen Dritten nach Art. 6 Abs. 2
    Buchst. d) unzulässig. -/
theorem art5_3_alle_torwaechter_handlungen_verboten_definition (stichtag : DatumZahl)
    (hs : stichtag ≥ geltungAllgemein) (h : TorwaechterHandlung) :
    torwaechterHandlungZulaessig stichtag true h = .nein := by
  have hg : dataActAllgemeinGeltend stichtag = true := by
    simp [dataActAllgemeinGeltend, hs]
  cases h <;> simp [torwaechterHandlungZulaessig, hg]

/-- Art. 7 Abs. 2: Vertragsklauseln zum Nachteil des Nutzers sind ab dem 12. September 2025 nicht
    bindend (`.nein`); vor Geltungsbeginn oder ohne nachteilige Abweichung bleibt die
    Bindungswirkung `.offen`. -/
theorem art7_2_kapitelII_klausel_bindend_definition :
    kapitelIIKlauselFuerNutzerBindend 20250911 true = .offen ∧
    kapitelIIKlauselFuerNutzerBindend 20250912 true = .nein ∧
    kapitelIIKlauselFuerNutzerBindend 20250912 false = .offen := by
  decide

end EuLawLean.DataAct
