import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Produkthaftungsrichtlinie: Geltungsbeginn, Produktbegriff, Fehlerhaftigkeit und Schaden (Art. 1–7, 21, 22 RL (EU) 2024/2853)

Fassung: Erstfassung im Amtsblatt ABl. L, 2024/2853 vom 18. 11. 2024 (`32024L2853`),
Richtlinie (EU) 2024/2853 des Europäischen Parlaments und des Rates vom 23. Oktober 2024
über die Haftung für fehlerhafte Produkte und zur Aufhebung der Richtlinie 85/374/EWG des Rates.

Modelliert:
* Art. 2 Abs. 1, Art. 21 und Art. 22 Abs. 1 i. V. m. ErwG 63: zeitlicher Geltungsbeginn
  (Umsetzung bis zum 9. Dezember 2026; Aufhebung der RL 85/374/EWG mit Wirkung vom 9. Dezember
  2026 bei Fortgeltung für Produkte, die vor diesem Zeitpunkt in Verkehr gebracht oder in Betrieb
  genommen wurden) samt Stichtags-Lesarten für den 9. Dezember 2026 (`20261209`).
* Art. 2 Abs. 2 bis 4, Art. 3 sowie Art. 4 Nr. 1 bis 5 und 7 bis 9 i. V. m. ErwG 13 bis 16:
  Vollharmonisierung, erweiterter Produktbegriff (bewegliche Sachen inkl. Einbau/Verbindung,
  Elektrizität, Rohstoffe, digitale Konstruktionsunterlagen und Software einschließlich
  KI-Systemen), verbundene Dienste als Komponenten unter Kontrolle des Herstellers,
  Bereichsausnahme für freie und quelloffene Software außerhalb einer Geschäftstätigkeit (mit
  Abgrenzung zur Integration als Komponente in kommerzielle Produkte nach ErwG 15),
  Nuklearschadens-Ausnahme (Abs. 3) sowie Unberührtheit von Datenschutzrecht (DSGVO) und
  anderen nationalen Haftungsregelungen (Abs. 4).
* Art. 5 und Art. 6 i. V. m. ErwG 20 bis 25: Anspruchsberechtigung natürlicher Personen (sowie
  Rechtsnachfolger und Vertreter nach Abs. 2), ersatzfähige Schäden (Tod/Körperverletzung inkl.
  medizinisch anerkannter psychischer Gesundheitsschäden; Sachschäden ohne die frühere
  500-EUR-Selbstbeteiligung und unter Einschluss gemischt genutzter Sachen, jedoch unter
  Ausschluss des fehlerhaften Produkts selbst, durch kontrollierte Komponenten beschädigter
  Produkte und ausschließlich beruflich genutzter Sachen; Datenvernichtung und -beschädigung nur für
  nicht zu beruflichen Zwecken verwendete Daten; Vermögensschäden sowie immaterielle Schäden nach
  nationalem Recht; Ausschluss reiner Datenschutz-, Privatsphäre- und reiner Vermögensschäden).
* Art. 7 Abs. 1 bis 3 i. V. m. ErwG 30 bis 35: Fehlerhaftigkeitsbegriff (objektive
  Sicherheitserwartung oder gesetzlich vorgeschriebene Sicherheit), Verschiebung des maßgeblichen
  Bewertungszeitpunkts bei fortdauernder Kontrolle des Herstellers (Abs. 2 Buchst. e),
  Berücksichtigung von Weiterlernen/KI, vernetzten Produkten, Cybersicherheitsanforderungen und
  Schadensverhütungszweck ehrlich über `Option Bool` / `Ergebnis.offen`, fehlende
  Fehlervermutung allein wegen Produktrückrufen (ErwG 34) sowie Sperre gegen die Annahme eines
  Fehlers allein wegen eines späteren besseren Produkts oder Updates/Upgrades (Abs. 3).
* Anhang (Entsprechungstabelle zu Art. 21 Abs. 2): Dokumentation des redaktionellen Fehlverweises
  auf den in der Richtlinie nicht existierenden „Artikel 2 Absatz 5“ statt Art. 2 Abs. 4.

Lesarten:
* `LesartStichtag` zur Kollision zwischen Art. 2 Abs. 1 („nach dem 9. Dezember 2026“, `> 20261209`)
  und Art. 21 („mit Wirkung vom 9. Dezember 2026 aufgehoben ... gilt jedoch weiterhin für Produkte,
  die vor diesem Zeitpunkt ...“, `< 20261209`): `LesartStichtag.wortlaut` legt beide Normen
  wörtlich aus, sodass Produkte vom exakt `20261209` weder von der RL 85/374/EWG noch von der
  RL (EU) 2024/2853 erfasst werden (1-Tages-Stichtagslücke); `LesartStichtag.teleologischAbStichtag`
  liest Art. 2 Abs. 1 im Einklang mit ErwG 63, Art. 21 und Art. 22 Abs. 1 als „ab dem
  9. Dezember 2026“ (`≥ 20261209`).

Nicht modelliert:
* Berechnung der Schadensersatzhöhe nach nationalem Recht (ErwG 23) sowie nationale
  Sonderhaftungsregelungen vom 30. Juli 1985 (Art. 2 Abs. 4 Buchst. c, z. B. deutsches AMG)
  und nationale Entschädigungssysteme (ErwG 11).
* Konkrete Abwägung aller Einzelfallumstände des Art. 7 Abs. 2 Buchst. a bis i (Aufmachung,
  vernünftigerweise vorhersehbarer Gebrauch, Weiterlernen, Nutzerbedürfnisse): diese unbestimmten
  Wertungen werden als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
* Nationale Umsetzungsvorschriften der Mitgliedstaaten nach Art. 22 und Veröffentlichungs- sowie
  Evaluierungspflichten (Art. 19 und Art. 20).
-/

namespace EuLawLean.Produkthaftung

open EuLawLean

/-- Richtlinie (EU) 2024/2853 (neue Produkthaftungsrichtlinie). -/
def produkthaftungsRL : Rechtsakt where
  celex := "32024L2853"
  kurz := "ProdHaftRL 2024"
  titel := "Richtlinie (EU) 2024/2853 über die Haftung für fehlerhafte Produkte und zur Aufhebung der Richtlinie 85/374/EWG"
  fassung := "Amtsblattfassung ABl. L, 2024/2853 vom 18. 11. 2024 (Richtlinie vom 23. 10. 2024)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des
    Produkthaftungs-Pakets (bewusst lokal belassen, ohne `Grundlagen/` zu ändern). -/
abbrev DatumZahl := Nat

/-- Maßgeblicher Umsetzungs- und Aufhebungsstichtag: 9. Dezember 2026 (`20261209`). -/
def stichtagProdukthaftung : DatumZahl := 20261209

/-! ## Wörtliche Zitate (`32024L2853`) -/

def art1_gegenstand : Zitat := zitat "32024L2853" "Art. 1"
  "Mit dieser Richtlinie werden gemeinsame Vorschriften über die Haftung von Wirtschaftsakteuren \
  für Schäden, die natürlichen Personen durch fehlerhafte Produkte entstanden sind, und über den \
  Ersatz derartiger Schäden festgelegt."

def art2_1 : Zitat := zitat "32024L2853" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für Produkte, die nach dem 9. Dezember 2026 in Verkehr gebracht oder in \
  Betrieb genommen werden."

def art2_2 : Zitat := zitat "32024L2853" "Art. 2 Abs. 2"
  "Diese Richtlinie gilt nicht für freie und quelloffene Software, die außerhalb einer \
  Geschäftstätigkeit entwickelt oder bereitgestellt wird."

def art2_3 : Zitat := zitat "32024L2853" "Art. 2 Abs. 3"
  "Diese Richtlinie gilt nicht für Schäden aus nuklearen Unfällen, soweit die Haftung für solche \
  Schäden durch von den Mitgliedstaaten ratifizierte internationale Übereinkommen erfasst ist."

def art2_4_a : Zitat := zitat "32024L2853" "Art. 2 Abs. 4 Buchst. a"
  "die Anwendbarkeit des Unionsrechts über den Schutz personenbezogener Daten, insbesondere der \
  Verordnung (EU) 2016/679 sowie der Richtlinien 2002/58/EG und (EU) 2016/680;"

def art2_4_b : Zitat := zitat "32024L2853" "Art. 2 Abs. 4 Buchst. b"
  "Ansprüche, die eine geschädigte Person gemäß den nationalen Vorschriften über die vertragliche \
  oder außervertragliche Haftung aus anderen Gründen als der Fehlerhaftigkeit eines Produkts gemäß \
  dieser Richtlinie hat, einschließlich nationaler Vorschriften zur Umsetzung von Unionsrecht;"

def art2_4_c : Zitat := zitat "32024L2853" "Art. 2 Abs. 4 Buchst. c"
  "Ansprüche, die eine geschädigte Person aufgrund einer am 30. Juli 1985 im nationalen Recht \
  bestehenden besonderen Haftungsregelung hat."

def art3_vollharmonisierung : Zitat := zitat "32024L2853" "Art. 3"
  "Sofern diese Richtlinie nichts anderes bestimmt, erhalten die Mitgliedstaaten weder von den \
  Bestimmungen dieser Richtlinie abweichendes nationales Recht aufrecht noch führen sie solches \
  ein; dies gilt auch für strengere oder weniger strenge Bestimmungen zur Erreichung eines anderen \
  Schutzniveaus für Verbraucher und andere natürliche Personen."

def art4_1 : Zitat := zitat "32024L2853" "Art. 4 Nr. 1"
  "„Produkt“ bezeichnet jede bewegliche Sache, auch wenn diese in eine andere bewegliche oder \
  unbewegliche Sache integriert oder damit verbunden ist; unter „Produkt“ sind auch Elektrizität, \
  digitale Konstruktionsunterlagen, Rohstoffe und Software zu verstehen;"

def art4_2 : Zitat := zitat "32024L2853" "Art. 4 Nr. 2"
  "„digitale Konstruktionsunterlage“ bezeichnet eine digitale Version einer beweglichen Sache \
  oder eine digitale Vorlage dafür, die die funktionalen Informationen enthält, die zur \
  Herstellung eines körperlichen Gegenstands erforderlich sind, indem sie die automatische \
  Steuerung von Maschinen oder Werkzeugen ermöglicht;"

def art4_3 : Zitat := zitat "32024L2853" "Art. 4 Nr. 3"
  "„verbundener Dienst“ bezeichnet einen digitalen Dienst, der so in ein Produkt integriert oder \
  so mit ihm verbunden ist, dass das Produkt ohne ihn eine oder mehrere seiner Funktionen nicht \
  ausführen könnte;"

def art4_4 : Zitat := zitat "32024L2853" "Art. 4 Nr. 4"
  "„Komponente“ bezeichnet jeden körperlichen oder nicht-körperlichen Gegenstand, Rohstoff oder \
  verbundenen Dienst, der in ein Produkt integriert oder mit dem Produkt verbunden ist;"

def art4_5 : Zitat := zitat "32024L2853" "Art. 4 Nr. 5"
  "„Kontrolle des Herstellers“ bezeichnet den Umstand, dass a) der Hersteller eines Produkts \
  folgende Handlungen vornimmt oder — wenn es sich um Handlungen Dritter handelt — diese genehmigt \
  bzw. ihnen zustimmt: i) die Integration, Verbindung oder Bereitstellung einer Komponente, \
  einschließlich Software-Updates oder -Upgrades; oder ii) die Änderung des Produkts, \
  einschließlich wesentlicher Änderungen; b) der Hersteller eines Produkts in der Lage ist, \
  Software-Updates oder -Upgrades selbst bereitzustellen oder durch einen Dritten bereitstellen zu \
  lassen;"

def art4_7 : Zitat := zitat "32024L2853" "Art. 4 Nr. 7"
  "„Bereitstellen auf dem Markt“ bezeichnet jede entgeltliche oder unentgeltliche Abgabe eines \
  Produkts zum Vertrieb, Verbrauch oder zur Verwendung auf dem Unionsmarkt im Rahmen einer \
  Geschäftstätigkeit;"

def art4_8 : Zitat := zitat "32024L2853" "Art. 4 Nr. 8"
  "„Inverkehrbringen“ bezeichnet das erstmalige Bereitstellen eines Produkts auf dem Unionsmarkt;"

def art4_9 : Zitat := zitat "32024L2853" "Art. 4 Nr. 9"
  "„Inbetriebnahme“ bezeichnet die erstmalige entgeltliche oder unentgeltliche Verwendung eines \
  Produkts in der Union im Rahmen einer Geschäftstätigkeit in Fällen, in denen dieses Produkt vor \
  seiner ersten Verwendung nicht in Verkehr gebracht wurde;"

def art5_1 : Zitat := zitat "32024L2853" "Art. 5 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass jede natürliche Person, die einen durch ein \
  fehlerhaftes Produkt verursachten Schaden erleidet (im Folgenden „geschädigte Person“), Anspruch \
  auf Schadensersatz gemäß dieser Richtlinie hat."

def art5_2 : Zitat := zitat "32024L2853" "Art. 5 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass auch folgende Personen Anspruch auf Schadensersatz \
  nach Absatz 1 geltend machen können: a) Personen, auf die der Anspruch der geschädigten Person \
  aufgrund von Unionsrecht oder nationalem Recht oder eines Vertrags übergegangen ist, oder b) \
  Personen, die nach Unionsrecht oder nationalem Recht im Namen einer oder mehrerer geschädigter \
  Personen handeln."

def art6_1_a : Zitat := zitat "32024L2853" "Art. 6 Abs. 1 Buchst. a"
  "Tod oder Körperverletzung, einschließlich medizinisch anerkannter Beeinträchtigungen der \
  psychischen Gesundheit;"

def art6_1_b : Zitat := zitat "32024L2853" "Art. 6 Abs. 1 Buchst. b"
  "Beschädigung oder Zerstörung von Sachen, mit Ausnahme i) des fehlerhaften Produkts selbst, ii) \
  eines Produkts, das durch eine fehlerhafte Komponente beschädigt wurde, die vom Hersteller \
  dieses Produkts oder unter der Kontrolle dieses Herstellers in das Produkt integriert oder mit \
  diesem verbunden wurde, iii) von Sachen, die ausschließlich für berufliche Zwecke verwendet \
  werden;"

def art6_1_c : Zitat := zitat "32024L2853" "Art. 6 Abs. 1 Buchst. c"
  "Vernichtung oder Beschädigung von Daten, die nicht für berufliche Zwecke verwendet werden."

def art6_2 : Zitat := zitat "32024L2853" "Art. 6 Abs. 2"
  "Der Anspruch auf Schadensersatz gemäß Artikel 5 deckt alle Vermögensschäden ab, die sich aus \
  den in Absatz 1 des vorliegenden Artikels genannten Schäden ergeben. Der Anspruch auf \
  Schadensersatz erstreckt sich auch auf immaterielle Schäden, die sich aus den in Absatz 1 des \
  vorliegenden Artikels genannten Schäden ergeben, soweit für Schäden dieser Art nach nationalem \
  Recht eine Entschädigung verlangt werden kann."

def art6_3 : Zitat := zitat "32024L2853" "Art. 6 Abs. 3"
  "Dieser Artikel berührt nicht das nationale Recht über den Ersatz von Schäden im Rahmen anderer \
  Haftungsregelungen."

def art7_1 : Zitat := zitat "32024L2853" "Art. 7 Abs. 1"
  "Ein Produkt ist als fehlerhaft anzusehen, wenn es nicht die Sicherheit bietet, die eine Person \
  erwarten darf oder die gemäß Unionsrecht oder nationalem Recht vorgeschrieben ist."

def art7_2_c : Zitat := zitat "32024L2853" "Art. 7 Abs. 2 Buchst. c"
  "der Auswirkungen der Fähigkeit des Produkts, nach seinem Inverkehrbringen oder seiner \
  Inbetriebnahme weiter zu lernen oder neue Funktionen zu erwerben, auf das Produkt;"

def art7_2_d : Zitat := zitat "32024L2853" "Art. 7 Abs. 2 Buchst. d"
  "der vernünftigerweise vorhersehbaren Auswirkungen anderer Produkte auf das Produkt, bei denen \
  davon ausgegangen werden kann, dass sie zusammen mit dem Produkt verwendet werden, \
  einschließlich durch eine Verbindung mit dem Produkt;"

def art7_2_e : Zitat := zitat "32024L2853" "Art. 7 Abs. 2 Buchst. e"
  "des Zeitpunktes, zu dem das Produkt in Verkehr gebracht oder in Betrieb genommen wurde, oder, \
  wenn der Hersteller nach diesem Zeitpunkt die Kontrolle über das Produkt behält, des \
  Zeitpunktes, in dem das Produkt die Kontrolle des Herstellers verlassen hat;"

def art7_2_f : Zitat := zitat "32024L2853" "Art. 7 Abs. 2 Buchst. f"
  "der einschlägigen Anforderungen an die Produktsicherheit, einschließlich sicherheitsrelevanter \
  Cybersicherheitsanforderungen;"

def art7_2_g : Zitat := zitat "32024L2853" "Art. 7 Abs. 2 Buchst. g"
  "Produktrückrufen oder sonstiger relevanter Eingriffe einer zuständigen Behörde oder eines in \
  Artikel 8 genannten Wirtschaftsakteurs im Zusammenhang mit der Produktsicherheit;"

def art7_2_i : Zitat := zitat "32024L2853" "Art. 7 Abs. 2 Buchst. i"
  "im Falle eines Produkts, dessen Zweck gerade darin besteht, Schäden zu verhindern, der Tatsache, \
  dass das Produkt diesen Zweck nicht erfüllt."

def art7_3 : Zitat := zitat "32024L2853" "Art. 7 Abs. 3"
  "Ein Produkt ist nicht allein deshalb als fehlerhaft anzusehen, weil ein besseres Produkt, \
  einschließlich Updates oder Upgrades eines Produkts, bereits in Verkehr gebracht oder in Betrieb \
  genommen wurde oder künftig in Verkehr gebracht oder in Betrieb genommen wird."

def art21_aufhebung : Zitat := zitat "32024L2853" "Art. 21"
  "Die Richtlinie 85/374/EWG wird mit Wirkung vom 9. Dezember 2026 aufgehoben. Sie gilt jedoch \
  weiterhin für Produkte, die vor diesem Zeitpunkt in Verkehr gebracht oder in Betrieb genommen \
  wurden. Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende \
  Richtlinie und sind nach Maßgabe der Entsprechungstabelle im Anhang zu lesen."

def art22_1 : Zitat := zitat "32024L2853" "Art. 22 Abs. 1"
  "Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich \
  sind, um dieser Richtlinie bis zum 9. Dezember 2026 nachzukommen."

def erwg13_software_ki : Zitat := zitat "32024L2853" "ErwG 13"
  "Informationen sind jedoch nicht als Produkt zu betrachten, und die Produkthaftungsvorschriften \
  sollten daher nicht für den Inhalt digitaler Dateien wie Mediendateien oder E-Books oder den \
  reinen Quellcode von Software gelten. Entwickler oder Hersteller von Software, einschließlich \
  der Anbieter von KI-Systemen im Sinne der Verordnung (EU) 2024/1689 des Europäischen Parlaments \
  und des Rates (5), sollten als Hersteller betrachtet werden."

def erwg14_foss : Zitat := zitat "32024L2853" "ErwG 14"
  "Wird Software jedoch gegen einen Preis oder gegen personenbezogene Daten, die auf andere Weise \
  als ausschließlich zur Verbesserung der Sicherheit, Kompatibilität oder Interoperabilität der \
  Software verwendet werden, bereitgestellt und wird sie daher im Rahmen einer Geschäftstätigkeit \
  bereitgestellt, sollte die vorliegende Richtlinie Anwendung finden."

def erwg15_foss_komponente : Zitat := zitat "32024L2853" "ErwG 15"
  "Wenn freie und quelloffene Software, die nicht im Rahmen einer Geschäftstätigkeit bereitgestellt \
  wird, anschließend von einem Hersteller im Rahmen einer Geschäftstätigkeit als Komponente in ein \
  Produkt integriert und damit in Verkehr gebracht wird, sollte es möglich sein, diesen Hersteller \
  für Schäden haftbar zu machen, die durch die Fehlerhaftigkeit einer solchen Software verursacht \
  werden, nicht aber den Hersteller der Software, weil der Hersteller der Software die Bedingungen \
  für das Inverkehrbringen eines Produkts oder einer Komponente nicht erfüllt hätte."

def erwg20_daten_vs_datenschutz : Zitat := zitat "32024L2853" "ErwG 20"
  "Die Vernichtung oder Beschädigung von Daten ist von Datenlecks oder Verstößen gegen \
  Datenschutzbestimmungen zu unterscheiden, und in der Folge bleibt der Schadensersatz für \
  Verstöße gegen die Verordnung (EU) 2016/679 (6) oder (EU) 2018/1725 (7) des Europäischen \
  Parlaments und des Rates oder die Richtlinie 2002/58/EG (8) oder (EU) 2016/680 (9) des \
  Europäischen Parlaments und des Rates von der vorliegenden Richtlinie unberührt."

def erwg22_daten_beruflich : Zitat := zitat "32024L2853" "ErwG 22"
  "Um dem potenziellen Risiko von Rechtsstreitigkeiten in einer übermäßigen Zahl von Fällen zu \
  begegnen, sollte für die Vernichtung oder Beschädigung von Daten, die — wenn auch nicht \
  ausschließlich — für berufliche Zwecke verwendet werden, auf der Grundlage dieser Richtlinie \
  kein Schadensersatz geleistet werden."

def erwg24_sonstige_schaeden : Zitat := zitat "32024L2853" "ErwG 24"
  "Andere als die in dieser Richtlinie vorgesehenen Arten von Schäden, wie reine Vermögensschäden, \
  Verletzungen der Privatsphäre oder Diskriminierung, sollten für sich genommen keine Haftung nach \
  dieser Richtlinie auslösen."

def erwg25_gemischte_sachen : Zitat := zitat "32024L2853" "ErwG 25"
  "Da Sachen zunehmend sowohl für private als auch für berufliche Zwecke genutzt werden, ist es \
  angebracht, den Ersatz von Schäden an solchen gemischt genutzten Sachen vorzusehen. Im Hinblick \
  auf das Ziel dieser Richtlinie, natürliche Personen zu schützen, sollten Sachen, die \
  ausschließlich für berufliche Zwecke genutzt werden, von ihrem Anwendungsbereich ausgenommen \
  werden."

def erwg34_rueckruf : Zitat := zitat "32024L2853" "ErwG 34"
  "Solche Eingriffe sollten jedoch für sich genommen keine Vermutung der Fehlerhaftigkeit \
  begründen."

def erwg63_uebergang : Zitat := zitat "32024L2853" "ErwG 63"
  "Aus Gründen der Rechtssicherheit gilt diese Richtlinie nicht für Produkte, die vor dem \
  9. Dezember 2026 in Verkehr gebracht oder in Betrieb genommen wurden."

def anhang_fehlverweis_art2_5 : Zitat := zitat "32024L2853" "Anhang (Entsprechungstabelle)"
  "Artikel 13 Artikel 2 Absatz 5 Buchstaben b und c — Artikel 2 Absatz 5 Buchstabe a"

/-! ## 1. Zeitlicher Geltungsbeginn und Übergangsregelung (Art. 2 Abs. 1, Art. 21, Art. 22) -/

/-- Auslegungslesarten zum genauen Stichtag 9. Dezember 2026 (`20261209`):
    * `wortlaut`: folgt dem wörtlichen Text von Art. 2 Abs. 1 („nach dem 9. Dezember 2026“,
      `> 20261209`) und Art. 21 („mit Wirkung vom 9. Dezember 2026 aufgehoben ... gilt jedoch
      weiterhin für Produkte, die vor diesem Zeitpunkt ...“, `< 20261209`), woraus am 9. 12. 2026
      selbst eine 1-Tages-Lücke entsteht.
    * `teleologischAbStichtag`: liest Art. 2 Abs. 1 im Lichte von ErwG 63 („gilt ... nicht für
      Produkte, die vor dem 9. Dezember 2026 ...“), Art. 21 und Art. 22 Abs. 1 (Umsetzung bis zum
      9. Dezember 2026) nahtlos ab `20261209` (`≥ 20261209`). -/
inductive LesartStichtag where
  | wortlaut
  | teleologischAbStichtag
deriving DecidableEq, Repr

/-- Anwendbares unionsrechtliches Produkthaftungsregime nach dem Datum des Inverkehrbringens oder
    der Inbetriebnahme. -/
inductive Haftungsregime where
  | altRL85_374
  | neuRL2024_2853
  | stichtagsLuecke
deriving DecidableEq, Repr

/-- Fortgeltung der aufgehobenen Richtlinie 85/374/EWG nach Art. 21 Satz 2 („vor diesem Zeitpunkt“,
    also streng vor dem 9. Dezember 2026). -/
def altRL85_374GiltWeiter (datumInverkehrbringen : DatumZahl) : Bool :=
  datumInverkehrbringen < stichtagProdukthaftung

/-- Zeitliche Anwendbarkeit der Richtlinie (EU) 2024/2853 nach Art. 2 Abs. 1 je nach Lesart. -/
def neuRL2024_2853Anwendbar (l : LesartStichtag) (datumInverkehrbringen : DatumZahl) : Bool :=
  match l with
  | .wortlaut => datumInverkehrbringen > stichtagProdukthaftung
  | .teleologischAbStichtag => datumInverkehrbringen ≥ stichtagProdukthaftung

/-- Bestimmt das anwendbare unionsrechtliche Produkthaftungsregime für ein Produkt anhand seines
    Inverkehrbringens- oder Inbetriebnahmedatums. -/
def zeitlichesHaftungsregime (l : LesartStichtag) (datumInverkehrbringen : DatumZahl) :
    Haftungsregime :=
  if altRL85_374GiltWeiter datumInverkehrbringen then
    .altRL85_374
  else if neuRL2024_2853Anwendbar l datumInverkehrbringen then
    .neuRL2024_2853
  else
    .stichtagsLuecke

/-- Prüft, ob die nationale Umsetzungsfrist nach Art. 22 Abs. 1 (bis zum 9. Dezember 2026)
    eingehalten wurde. -/
def umsetzungFristgerecht (umsetzungsDatum : DatumZahl) : Bool :=
  umsetzungsDatum ≤ stichtagProdukthaftung

/-! ## 2. Produktbegriff, Herstellerkontrolle und Anwendungsbereich (Art. 2 Abs. 2–4, Art. 4) -/

/-- Kategorie eines zu prüfenden Gegenstands, digitalen Guts oder Dienstes nach Art. 4 Nr. 1–4
    und ErwG 13–17. -/
inductive Produktart where
  | beweglicheSache
  | elektrizitaet
  | rohstoff
  | digitaleKonstruktionsunterlage
  | softwareProprietaer
  | softwareFreiUndQuelloffen
  | verbundenerDienst
  | reineInformationOderInhalt
  | unbeweglicheSacheEigenstaendig
  | sonstigeDienstleistung
deriving DecidableEq, Repr

/-- Kontrolle des Herstellers nach Art. 4 Nr. 5 Buchst. a und b. -/
structure Herstellerkontrolle where
  /-- Art. 4 Nr. 5 Buchst. a: Hersteller nimmt Integration/Verbindung/Bereitstellung einer
      Komponente (inkl. Updates/Upgrades) oder Produktänderung selbst vor oder genehmigt sie bzw.
      stimmt ihr zu. -/
  integrationOderAenderungGenehmigt : Bool
  /-- Art. 4 Nr. 5 Buchst. b: Hersteller ist in der Lage, Software-Updates oder -Upgrades selbst
      bereitzustellen oder durch einen Dritten bereitstellen zu lassen. -/
  faehigZuSoftwareUpdates : Bool
deriving DecidableEq, Repr

/-- Ein Produkt oder eine Komponente steht nach Art. 4 Nr. 5 unter der Kontrolle des Herstellers,
    wenn Buchstabe a oder Buchstabe b erfüllt ist. -/
def stehtUnterHerstellerkontrolle (k : Herstellerkontrolle) : Bool :=
  k.integrationOderAenderungGenehmigt || k.faehigZuSoftwareUpdates

/-- Sachlicher Kontext für die Anwendbarkeit der Richtlinie auf ein Produkt oder eine Komponente. -/
structure ProduktKontext where
  art : Produktart
  /-- Entwicklung oder Bereitstellung im Rahmen einer Geschäftstätigkeit (Art. 2 Abs. 2,
      Art. 4 Nr. 7 und 9; bei FOSS inkl. Bereitstellung gegen Entgelt oder über Sicherheit/
      Kompatibilität/Interoperabilität hinaus genutzte personenbezogene Daten nach ErwG 14).
      `none` steht für ungeklärte Abgrenzung und führt zu `Ergebnis.offen`. -/
  imRahmenGeschaeftstaetigkeit : Option Bool
  /-- Bei verbundenen Diensten (Art. 4 Nr. 3–4, ErwG 17) oder nicht-kommerzieller FOSS als
      Komponente in einem kommerziellen Endprodukt (ErwG 15): Integration/Verbindung unter
      Kontrolle des Produktherstellers. -/
  alsKomponenteUnterHerstellerkontrolleIntegriert : Bool
  /-- Art. 2 Abs. 3: Schaden aus einem nuklearen Unfall, der durch von den Mitgliedstaaten
      ratifizierte internationale Übereinkommen erfasst ist. -/
  nuklearerUnfallDurchInternatUebereinkommenErfasst : Option Bool
deriving DecidableEq, Repr

/-- Prüft, ob ein Gegenstand als eigenständiges „Produkt“ im Sinne von Art. 4 Nr. 1 gilt
    (einschließlich Elektrizität, Rohstoffen, digitalen Konstruktionsunterlagen und Software inkl.
    KI-Systemen; ohne bloße Informationen/Inhalte, unbewegliche Sachen als solche und
    Dienstleistungen). -/
def istProduktImSinneArt4Nr1 : Produktart → Bool
  | .beweglicheSache => true
  | .elektrizitaet => true
  | .rohstoff => true
  | .digitaleKonstruktionsunterlage => true
  | .softwareProprietaer => true
  | .softwareFreiUndQuelloffen => true
  | .verbundenerDienst => false
  | .reineInformationOderInhalt => false
  | .unbeweglicheSacheEigenstaendig => false
  | .sonstigeDienstleistung => false

/-- Prüft, ob die Richtlinie (EU) 2024/2853 sachlich anwendbar ist (Art. 2 Abs. 2–3, Art. 4
    Nr. 1–5 und 7–9). Für den Hersteller freier und quelloffener Software außerhalb einer
    Geschäftstätigkeit gilt sie nach Art. 2 Abs. 2 nicht; wird diese Software jedoch als Komponente
    unter Herstellerkontrolle in ein kommerzielles Endprodukt integriert, erfasst die Haftung den
    Hersteller des Endprodukts (ErwG 15, siehe `gesamtproduktMitFossKomponenteErfasst`). -/
def sachlicherAnwendungsbereich (k : ProduktKontext) : Ergebnis :=
  match k.nuklearerUnfallDurchInternatUebereinkommenErfasst with
  | some true => .nein
  | none => .offen
  | some false =>
    match k.art with
    | .reineInformationOderInhalt | .unbeweglicheSacheEigenstaendig | .sonstigeDienstleistung =>
      .nein
    | .verbundenerDienst =>
      if !k.alsKomponenteUnterHerstellerkontrolleIntegriert then .nein
      else
        match k.imRahmenGeschaeftstaetigkeit with
        | some true => .ja
        | some false => .nein
        | none => .offen
    | .softwareFreiUndQuelloffen =>
      -- Art. 2 Abs. 2: außerhalb einer Geschäftstätigkeit ausgenommen
      match k.imRahmenGeschaeftstaetigkeit with
      | some true => .ja
      | some false => .nein
      | none => .offen
    | .beweglicheSache | .elektrizitaet | .rohstoff
    | .digitaleKonstruktionsunterlage | .softwareProprietaer =>
      match k.imRahmenGeschaeftstaetigkeit with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Differenzierung nach Art. 2 Abs. 2 i. V. m. ErwG 15: Integriert ein Hersteller im Rahmen einer
    Geschäftstätigkeit nicht-kommerzielle freie und quelloffene Software als Komponente in sein
    Produkt, fällt das Gesamtprodukt (Haftung des Endproduktherstellers) in den Anwendungsbereich,
    während der ursprüngliche FOSS-Entwickler selbst nach Art. 2 Abs. 2 ausgenommen bleibt. -/
def gesamtproduktMitFossKomponenteErfasst
    (endproduktImRahmenGeschaeftstaetigkeit : Option Bool)
    (fossUnterHerstellerkontrolleIntegriert : Bool)
    (nuklearerUnfallErfasst : Option Bool) : Ergebnis :=
  if !fossUnterHerstellerkontrolleIntegriert then .nein
  else
    sachlicherAnwendungsbereich {
      art := .beweglicheSache
      imRahmenGeschaeftstaetigkeit := endproduktImRahmenGeschaeftstaetigkeit
      alsKomponenteUnterHerstellerkontrolleIntegriert := true
      nuklearerUnfallDurchInternatUebereinkommenErfasst := nuklearerUnfallErfasst
    }

/-! ## 3. Fehlerhaftigkeit (Art. 7 Abs. 1–3) -/

/-- Maßgeblicher Bewertungszeitpunkt für die Sicherheit eines Produkts nach Art. 7 Abs. 2 Buchst. e. -/
inductive Bewertungszeitpunkt where
  | inverkehrbringenOderInbetriebnahme
  | verlassenDerHerstellerkontrolle
deriving DecidableEq, Repr

/-- Nach Art. 7 Abs. 2 Buchst. e verschiebt sich der maßgebliche Zeitpunkt vom Inverkehrbringen
    bzw. der Inbetriebnahme auf den Zeitpunkt des Verlassens der Herstellerkontrolle, solange der
    Hersteller nach dem Inverkehrbringen die Kontrolle behält. -/
def massgeblicherBewertungszeitpunkt (k : Herstellerkontrolle) : Bewertungszeitpunkt :=
  if stehtUnterHerstellerkontrolle k then
    .verlassenDerHerstellerkontrolle
  else
    .inverkehrbringenOderInbetriebnahme

/-- Eingaben für die Beurteilung der Fehlerhaftigkeit nach Art. 7 Abs. 1 bis 3.
    Alle wertungsbedürftigen Kriterien werden ehrlich über `Option Bool` modelliert (`none` führt
    zu `Ergebnis.offen`, sofern kein zwingender Verstoß feststeht). -/
structure FehlerhaftigkeitsPruefung where
  /-- Art. 7 Abs. 1 Alt. 2 i. V. m. Abs. 2 Buchst. f: Bietet das Produkt die gemäß Unionsrecht
      oder nationalem Recht vorgeschriebene Sicherheit (inkl. sicherheitsrelevanter
      Cybersicherheitsanforderungen)? -/
  erfuelltVorgeschriebeneSicherheit : Option Bool
  /-- Art. 7 Abs. 1 Alt. 1 i. V. m. Abs. 2 Buchst. a–i: Bietet das Produkt unter Berücksichtigung
      aller Umstände (Aufmachung, vernünftigerweise vorhersehbarer Gebrauch, Weiterlernen/KI,
      Auswirkungen anderer verbundener Produkte, Nutzerbedürfnisse, Schadensverhütungszweck) die
      objektiv berechtigterweise erwartbare Sicherheit? -/
  bietetErwartbareSicherheit : Option Bool
  /-- Art. 7 Abs. 2 Buchst. e: Fortdauernde Kontrolle des Herstellers nach dem Inverkehrbringen. -/
  kontrolle : Herstellerkontrolle
  /-- Art. 7 Abs. 2 Buchst. c: Fähigkeit zum Weiterlernen oder Erwerb neuer Funktionen (z. B. KI)
      als zu berücksichtigender Umstand. -/
  hatWeiterlernenOderNeueFunktionen : Bool
  /-- Art. 7 Abs. 2 Buchst. g i. V. m. ErwG 34: Produktrückruf oder sonstiger behördlicher/
      akteursseitiger Sicherheitseingriff (begründet für sich allein keine Vermutung). -/
  produktrueckrufOderBehoerdeneingriff : Bool
  /-- Art. 7 Abs. 3: Späteres oder bereits vorhandenes besseres Produkt einschließlich Updates
      oder Upgrades (begründet allein keine Fehlerhaftigkeit). -/
  besseresProduktOderUpdateVorhanden : Bool
deriving DecidableEq, Repr

/-- Beurteilung der Fehlerhaftigkeit nach Art. 7 Abs. 1 bis 3:
    * Fehlt entweder die gesetzlich vorgeschriebene oder die berechtigterweise erwartbare
      Sicherheit (`some false`), ist das Produkt fehlerhaft (`.ja`).
    * Sind beide Sicherheitsmaßstäbe erfüllt (`some true` und `some true`), ist das Produkt nicht
      fehlerhaft (`.nein`) — auch dann nicht, wenn später ein besseres Produkt oder Update
      erscheint (Art. 7 Abs. 3) oder ein Rückruf erfolgte.
    * Bleibt mindestens einer der Sicherheitsmaßstäbe ungeklärt (`none`), während kein Verstoß
      feststeht, lautet das Ergebnis ehrlich `.offen` (insbesondere begründet ein bloßer
      Produktrückruf nach ErwG 34 oder das Erscheinen eines Updates nach Art. 7 Abs. 3 allein
      keine Fehlerhaftigkeit). -/
def produktFehlerhaft (p : FehlerhaftigkeitsPruefung) : Ergebnis :=
  match p.erfuelltVorgeschriebeneSicherheit, p.bietetErwartbareSicherheit with
  | some false, _ => .ja
  | _, some false => .ja
  | some true, some true => .nein
  | _, _ => .offen

/-! ## 4. Anspruchsberechtigung und ersatzfähige Schäden (Art. 5, Art. 6, Art. 2 Abs. 4) -/

/-- Kategorie des Anspruchstellers nach Art. 5 Abs. 1 und 2. -/
inductive Anspruchsteller where
  | natuerlichePerson
  | rechtsnachfolgerOderVertreterNatuerlicherPerson
  | juristischePersonEigenanspruch
deriving DecidableEq, Repr

/-- Prüft die persönliche Anspruchsberechtigung nach Art. 5 Abs. 1 und 2. -/
def anspruchsberechtigtArt5 : Anspruchsteller → Bool
  | .natuerlichePerson => true
  | .rechtsnachfolgerOderVertreterNatuerlicherPerson => true
  | .juristischePersonEigenanspruch => false

/-- Nutzungszweck einer beschädigten Sache oder vernichteter/beschädigter Daten. -/
inductive Nutzungszweck where
  | reinPrivat
  | gemischtPrivatUndBeruflich
  | ausschliesslichBeruflich
deriving DecidableEq, Repr

/-- Schadensart nach Art. 6 Abs. 1 und ErwG 20–25.
    Beachte die Abschaffung der früheren 500-EUR-Selbstbeteiligung aus RL 85/374/EWG Art. 9
    Buchst. b (`schadenshoeheEuro` löst keine Mindestschwelle mehr aus) sowie die bewusste
    Asymmetrie zwischen gemischt genutzten Sachen (Art. 6 Abs. 1 Buchst. b Ziff. iii: erfasst) und
    gemischt genutzten Daten (Art. 6 Abs. 1 Buchst. c i. V. m. ErwG 22: ausgeschlossen). -/
inductive Schadensposition where
  /-- Art. 6 Abs. 1 Buchst. a: Tod oder Körperverletzung (einschl. medizinisch anerkannter
      Beeinträchtigungen der psychischen Gesundheit). -/
  | todOderKoerperverletzung (medizinischAnerkannt : Bool)
  /-- Art. 6 Abs. 1 Buchst. b: Sachschaden (ohne 500-EUR-Untergrenze!). -/
  | sachschaden
      (fehlerhaftesProduktSelbst : Bool)
      (produktDurchKontrollierteKomponenteBeschaedigt : Bool)
      (nutzung : Nutzungszweck)
      (schadenshoeheEuro : Nat)
  /-- Art. 6 Abs. 1 Buchst. c i. V. m. ErwG 20 und 22: Vernichtung oder Beschädigung von Daten,
      die nicht für berufliche Zwecke verwendet werden (mit Vermögensschadenserfordernis nach
      ErwG 20, z. B. keine kostenfreie Wiederherstellung aus Backup). -/
  | datenSchaden (nutzung : Nutzungszweck) (vermoegensschadenEntstanden : Option Bool)
  /-- Art. 2 Abs. 4 Buchst. a i. V. m. ErwG 20 und 24: bloße Datenschutzverletzung (z. B.
      Datenleck nach DSGVO) oder Verletzung der Privatsphäre ohne Schaden i. S. v. Art. 6 Abs. 1. -/
  | datenschutzOderPrivatsphaereVerletzung
  /-- ErwG 24: reiner Vermögensschaden oder Diskriminierung für sich genommen. -/
  | reinerVermoegensschadenOderDiskriminierung
deriving DecidableEq, Repr

/-- Art der Schadensfolge nach Art. 6 Abs. 2 (Vermögensschäden stets erfasst; immaterielle Schäden
    soweit nach nationalem Recht ersatzfähig). -/
inductive SchadensfolgeArt where
  | vermoegensschaden
  | immateriellerSchaden (nachNationalemRechtErsatzfaehig : Option Bool)
deriving DecidableEq, Repr

/-- Prüft, ob eine Schadensposition dem Grunde nach unter Art. 6 Abs. 1 fällt. -/
def schadenNachArt6Abs1Ersatzfaehig : Schadensposition → Ergebnis
  | .todOderKoerperverletzung true => .ja
  | .todOderKoerperverletzung false => .nein
  | .sachschaden selbst durchKontrollierteKomp nutzung _ =>
    if selbst || durchKontrollierteKomp then
      .nein
    else
      match nutzung with
      | .ausschliesslichBeruflich => .nein
      | .reinPrivat | .gemischtPrivatUndBeruflich => .ja
  | .datenSchaden nutzung vermoegensschaden =>
    -- Art. 6 Abs. 1 Buchst. c i. V. m. ErwG 22: nur Daten, die NICHT (auch nicht teilweise)
    -- für berufliche Zwecke verwendet werden!
    match nutzung with
    | .reinPrivat =>
      match vermoegensschaden with
      | some true => .ja
      | some false => .nein
      | none => .offen
    | .gemischtPrivatUndBeruflich | .ausschliesslichBeruflich => .nein
  | .datenschutzOderPrivatsphaereVerletzung => .nein
  | .reinerVermoegensschadenOderDiskriminierung => .nein

/-- Gesamtprüfung der Ersatzfähigkeit nach Art. 5 und Art. 6 Abs. 1–2. -/
def schadensersatzDemGrundeNach (steller : Anspruchsteller) (pos : Schadensposition)
    (folge : SchadensfolgeArt) : Ergebnis :=
  if !anspruchsberechtigtArt5 steller then
    .nein
  else
    match schadenNachArt6Abs1Ersatzfaehig pos with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      match folge with
      | .vermoegensschaden => .ja
      | .immateriellerSchaden (some true) => .ja
      | .immateriellerSchaden (some false) => .nein
      | .immateriellerSchaden none => .offen

/-- Andere Haftungsgrundlagen nach Art. 2 Abs. 4 und Art. 6 Abs. 3, die von der
    Produkthaftungsrichtlinie unberührt bleiben. -/
inductive UnberuehrtesRechtArt2Abs4 where
  | unionsDatenschutzrechtDSGVO
  | nationaleVertraglicheOderAusservertraglicheHaftung
  | besondereNationaleHaftungsregelung1985
deriving DecidableEq, Repr

/-- Alle in Art. 2 Abs. 4 genannten Rechtsgebiete und Haftungsansprüche bleiben von der
    Richtlinie (EU) 2024/2853 unberührt (wichtig auch für die Abgrenzung zu DSGVO-Schäden und
    nationalen Sonderhaftungsregelungen). -/
def bleibtNachArt2Abs4Unberuehrt (_ : UnberuehrtesRechtArt2Abs4) : Bool := true

/-- Zuordnung der in der Entsprechungstabelle (Anhang zu Art. 21 Abs. 2) genannten Fundstellen
    des Art. 2: Der Anhang verweist fehlerhaft auf „Artikel 2 Absatz 5 Buchstabe a“ bzw.
    „Buchstaben b und c“, obwohl Art. 2 nur die Absätze 1 bis 4 enthält. -/
def art2HoechsterAbsatz : Nat := 4

def anhangVerwiesenerAbsatzArt2 : Nat := 5

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- B1-Befundkandidat (Stichtagslücke am 9. Dezember 2026):
    Unter der Wortlaut-Lesart von Art. 2 Abs. 1 („nach dem 9. Dezember 2026“, `> 20261209`) und
    Art. 21 („mit Wirkung vom 9. Dezember 2026 aufgehoben ... gilt jedoch weiterhin für Produkte,
    die vor diesem Zeitpunkt ...“, `< 20261209`) fällt ein exakt am 9. Dezember 2026 (`20261209`)
    in Verkehr gebrachtes Produkt unter keines der beiden Unionsregime (`.stichtagsLuecke`),
    während beiderseits (`20261208` und `20261210`) Eindeutigkeit herrscht. Unter der
    teleologischen Lesart nach ErwG 63 schließt sich die Lücke am `20261209`. -/
theorem art2_1_art21_stichtagsluecke_20261209 :
    zeitlichesHaftungsregime .wortlaut 20261208 = .altRL85_374 ∧
    zeitlichesHaftungsregime .wortlaut 20261209 = .stichtagsLuecke ∧
    zeitlichesHaftungsregime .wortlaut 20261210 = .neuRL2024_2853 ∧
    zeitlichesHaftungsregime .teleologischAbStichtag 20261208 = .altRL85_374 ∧
    zeitlichesHaftungsregime .teleologischAbStichtag 20261209 = .neuRL2024_2853 ∧
    zeitlichesHaftungsregime .teleologischAbStichtag 20261210 = .neuRL2024_2853 ∧
    umsetzungFristgerecht 20261209 = true ∧
    umsetzungFristgerecht 20261210 = false := by
  decide

/-- Struktursatz: Unter der teleologischen Lesart (ErwG 63 / Art. 21 / Art. 22) entsteht für kein
    einziges Kalenderdatum eine Stichtagslücke. -/
theorem art2_1_teleologisch_ohne_luecke (d : DatumZahl) :
    zeitlichesHaftungsregime .teleologischAbStichtag d ≠ .stichtagsLuecke := by
  unfold zeitlichesHaftungsregime altRL85_374GiltWeiter neuRL2024_2853Anwendbar
  by_cases h : d < stichtagProdukthaftung
  · simp [h]
  · have hge : stichtagProdukthaftung ≤ d := Nat.le_of_not_lt h
    simp [h, hge]

/-- Art. 4 Nr. 1 und Art. 2 Abs. 2–3: Software (inkl. KI), digitale Konstruktionsunterlagen,
    Elektrizität, Rohstoffe und kontrollierte verbundene Dienste sind erfasst; freie und
    quelloffene Software außerhalb einer Geschäftstätigkeit, reine Inhalte/Informationen und
    internationale Nuklearschäden sind ausgenommen; Integration von FOSS in ein kommerzielles
    Endprodukt erfasst das Gesamtprodukt (ErwG 15); ungeklärte Geschäftstätigkeit führt zu `.offen`. -/
theorem art4_1_art2_2_produktbegriff_und_foss :
    -- Proprietaere Software / KI-System im Rahmen einer Geschäftstätigkeit → erfasst
    sachlicherAnwendungsbereich ⟨.softwareProprietaer, some true, false, some false⟩ = .ja ∧
    -- Digitale Konstruktionsunterlage (z. B. 3D-Druck-CAD-Datei) → erfasst
    sachlicherAnwendungsbereich ⟨.digitaleKonstruktionsunterlage, some true, false, some false⟩ = .ja ∧
    -- Elektrizität und Rohstoffe → erfasst
    sachlicherAnwendungsbereich ⟨.elektrizitaet, some true, false, some false⟩ = .ja ∧
    sachlicherAnwendungsbereich ⟨.rohstoff, some true, false, some false⟩ = .ja ∧
    -- Freie und quelloffene Software außerhalb einer Geschäftstätigkeit → ausgeschlossen
    sachlicherAnwendungsbereich ⟨.softwareFreiUndQuelloffen, some false, false, some false⟩ = .nein ∧
    -- Kommerzielle FOSS (z. B. gegen Preis / Daten jenseits Sicherheit/Kompatibilität) → erfasst
    sachlicherAnwendungsbereich ⟨.softwareFreiUndQuelloffen, some true, false, some false⟩ = .ja ∧
    -- Ungeklärte Geschäftstätigkeit bei FOSS → ehrlich offen
    sachlicherAnwendungsbereich ⟨.softwareFreiUndQuelloffen, none, false, some false⟩ = .offen ∧
    -- ErwG 15: Nicht-kommerzielle FOSS in kommerziellem Endprodukt integriert → Endprodukt erfasst
    gesamtproduktMitFossKomponenteErfasst (some true) true (some false) = .ja ∧
    -- Verbundener Dienst nur unter Herstellerkontrolle erfasst
    sachlicherAnwendungsbereich ⟨.verbundenerDienst, some true, true, some false⟩ = .ja ∧
    sachlicherAnwendungsbereich ⟨.verbundenerDienst, some true, false, some false⟩ = .nein ∧
    -- Reine Information/Inhalt (E-Book, Mediendatei, reiner Quellcode) → kein Produkt
    sachlicherAnwendungsbereich ⟨.reineInformationOderInhalt, some true, false, some false⟩ = .nein ∧
    -- Nuklearschaden unter internationalem Übereinkommen (Art. 2 Abs. 3) → ausgeschlossen
    sachlicherAnwendungsbereich ⟨.beweglicheSache, some true, false, some true⟩ = .nein ∧
    sachlicherAnwendungsbereich ⟨.beweglicheSache, some true, false, none⟩ = .offen := by
  decide

/-- Art. 6 Abs. 1 Buchst. b: Die frühere 500-EUR-Selbstbeteiligung aus Art. 9 Buchst. b der
    Richtlinie 85/374/EWG ist ersatzlos gestrichen — jeder noch so geringe Sachschaden (`n` Euro,
    einschließlich `1` € oder `499` €) an privat oder gemischt genutzten fremden Sachen ist
    ersatzfähig. -/
theorem art6_1_keine_500_euro_selbstbeteiligung (n : Nat) :
    schadensersatzDemGrundeNach .natuerlichePerson
      (.sachschaden false false .reinPrivat n) .vermoegensschaden = .ja ∧
    schadensersatzDemGrundeNach .natuerlichePerson
      (.sachschaden false false .gemischtPrivatUndBeruflich n) .vermoegensschaden = .ja := by
  simp [schadensersatzDemGrundeNach, anspruchsberechtigtArt5, schadenNachArt6Abs1Ersatzfaehig]

/-- B1-Befundkandidat (bewusste Asymmetrie bei gemischter Nutzung in Art. 6 Abs. 1 Buchst. b
    Ziff. iii vs. Buchst. c i. V. m. ErwG 22 und 25):
    Wird ein gemischt privat und beruflich genutztes Gerät (z. B. Laptop eines Freiberuflers)
    samt darauf gespeicherter gemischt genutzter Daten zerstört, ist der Sachschaden nach
    Art. 6 Abs. 1 Buchst. b Ziff. iii ersatzfähig (`.ja`), während der Datenschaden nach
    Art. 6 Abs. 1 Buchst. c i. V. m. ErwG 22 vollständig ausgeschlossen ist (`.nein`). -/
theorem art6_1_b_vs_c_asymmetrie_gemischte_nutzung (wertEuro : Nat) :
    schadensersatzDemGrundeNach .natuerlichePerson
      (.sachschaden false false .gemischtPrivatUndBeruflich wertEuro) .vermoegensschaden = .ja ∧
    schadensersatzDemGrundeNach .natuerlichePerson
      (.datenSchaden .gemischtPrivatUndBeruflich (some true)) .vermoegensschaden = .nein ∧
    -- Gegenprobe: rein private Daten mit Vermögensschaden sind ersatzfähig; ungeklärter
    -- Vermögensschaden (z. B. unklare Backup-Wiederherstellung nach ErwG 20) bleibt offen
    schadensersatzDemGrundeNach .natuerlichePerson
      (.datenSchaden .reinPrivat (some true)) .vermoegensschaden = .ja ∧
    schadensersatzDemGrundeNach .natuerlichePerson
      (.datenSchaden .reinPrivat (some false)) .vermoegensschaden = .nein ∧
    schadensersatzDemGrundeNach .natuerlichePerson
      (.datenSchaden .reinPrivat none) .vermoegensschaden = .offen := by
  simp [schadensersatzDemGrundeNach, anspruchsberechtigtArt5, schadenNachArt6Abs1Ersatzfaehig]

/-- Art. 5, Art. 6 und Art. 2 Abs. 4: Abgrenzung von Selbstschaden, kontrollierter Komponente,
    ausschließlich beruflicher Nutzung, juristischen Personen, immateriellen Schäden,
    psychischer Gesundheit sowie DSGVO- und Privatsphäre-Ausschluss. -/
theorem art5_art6_schadensgrenzen :
    -- Personenschaden inkl. medizinisch anerkannter psychischer Beeinträchtigung
    schadensersatzDemGrundeNach .natuerlichePerson (.todOderKoerperverletzung true)
      .vermoegensschaden = .ja ∧
    schadensersatzDemGrundeNach .natuerlichePerson (.todOderKoerperverletzung false)
      .vermoegensschaden = .nein ∧
    -- Immaterielle Schäden hängen nach Art. 6 Abs. 2 vom nationalen Recht ab
    schadensersatzDemGrundeNach .natuerlichePerson (.todOderKoerperverletzung true)
      (.immateriellerSchaden (some true)) = .ja ∧
    schadensersatzDemGrundeNach .natuerlichePerson (.todOderKoerperverletzung true)
      (.immateriellerSchaden (some false)) = .nein ∧
    schadensersatzDemGrundeNach .natuerlichePerson (.todOderKoerperverletzung true)
      (.immateriellerSchaden none) = .offen ∧
    -- Art. 6 Abs. 1 Buchst. b Ziff. i–iii: Selbstschaden, kontrollierte Komponente, rein beruflich
    schadensersatzDemGrundeNach .natuerlichePerson
      (.sachschaden true false .reinPrivat 200) .vermoegensschaden = .nein ∧
    schadensersatzDemGrundeNach .natuerlichePerson
      (.sachschaden false true .reinPrivat 200) .vermoegensschaden = .nein ∧
    schadensersatzDemGrundeNach .natuerlichePerson
      (.sachschaden false false .ausschliesslichBeruflich 200) .vermoegensschaden = .nein ∧
    -- Art. 5 Abs. 1–2: Juristische Person kein Eigenanspruch, aber Rechtsnachfolger/Vertreter ja
    schadensersatzDemGrundeNach .juristischePersonEigenanspruch
      (.sachschaden false false .reinPrivat 200) .vermoegensschaden = .nein ∧
    schadensersatzDemGrundeNach .rechtsnachfolgerOderVertreterNatuerlicherPerson
      (.sachschaden false false .reinPrivat 200) .vermoegensschaden = .ja ∧
    -- Art. 2 Abs. 4 Buchst. a & ErwG 20/24: reine Datenschutz-/Privatsphäre-/Vermögensschäden
    schadensersatzDemGrundeNach .natuerlichePerson
      .datenschutzOderPrivatsphaereVerletzung .vermoegensschaden = .nein ∧
    schadensersatzDemGrundeNach .natuerlichePerson
      .reinerVermoegensschadenOderDiskriminierung .vermoegensschaden = .nein ∧
    bleibtNachArt2Abs4Unberuehrt .unionsDatenschutzrechtDSGVO = true ∧
    bleibtNachArt2Abs4Unberuehrt .nationaleVertraglicheOderAusservertraglicheHaftung = true ∧
    bleibtNachArt2Abs4Unberuehrt .besondereNationaleHaftungsregelung1985 = true := by
  decide

/-- Art. 7 Abs. 3: Das Vorhandensein oder spätere Inverkehrbringen eines besseren Produkts
    einschließlich Updates oder Upgrades ändert das Ergebnis der Fehlerhaftigkeitsprüfung für sich
    allein niemals. -/
theorem art7_3_besseres_produkt_oder_update_kein_fehler (p : FehlerhaftigkeitsPruefung) :
    produktFehlerhaft { p with besseresProduktOderUpdateVorhanden := true } =
    produktFehlerhaft { p with besseresProduktOderUpdateVorhanden := false } := by
  rfl

/-- Art. 7 Abs. 1–2 i. V. m. ErwG 34: Pflichtverstoß führt zu `.ja`, unbestimmte Sicherheitswertung
    bleibt auch bei Produktrückruf oder KI-Weiterlernen ehrlich `.offen`; bei fortdauernder
    Update-Fähigkeit verschiebt sich der Bewertungszeitpunkt auf das Verlassen der Kontrolle. -/
theorem art7_fehlerhaftigkeit_und_kontrolle :
    let kontrolleUpdate : Herstellerkontrolle := ⟨false, true⟩
    let ohneKontrolle : Herstellerkontrolle := ⟨false, false⟩
    -- Art. 7 Abs. 2 Buchst. e: Verschiebung des Bewertungszeitpunkts
    massgeblicherBewertungszeitpunkt ohneKontrolle = .inverkehrbringenOderInbetriebnahme ∧
    massgeblicherBewertungszeitpunkt kontrolleUpdate = .verlassenDerHerstellerkontrolle ∧
    -- Verstoß gegen verbindliche (Cyber-)Sicherheitsanforderungen → fehlerhaft
    produktFehlerhaft ⟨some false, none, kontrolleUpdate, true, false, false⟩ = .ja ∧
    -- Unterschreitung berechtigter Sicherheitserwartung → fehlerhaft
    produktFehlerhaft ⟨some true, some false, ohneKontrolle, false, false, false⟩ = .ja ∧
    -- Beide Maßstäbe erfüllt (auch bei späterem Update/besserem Produkt) → nicht fehlerhaft
    produktFehlerhaft ⟨some true, some true, kontrolleUpdate, true, false, true⟩ = .nein ∧
    -- ErwG 34: Produktrückruf allein bei ungeklärter Gesamtwertung → ehrlich offen
    produktFehlerhaft ⟨none, none, kontrolleUpdate, true, true, false⟩ = .offen ∧
    produktFehlerhaft ⟨some true, none, kontrolleUpdate, true, true, false⟩ = .offen := by
  decide

/-- B1-Befundkandidat (redaktioneller Fehlverweis im Anhang): Die Entsprechungstabelle im Anhang
    (Art. 21 Abs. 2) verweist für Art. 13 RL 85/374/EWG auf „Artikel 2 Absatz 5 Buchstabe a“ bzw.
    „Buchstaben b und c“, obwohl Art. 2 der Richtlinie (EU) 2024/2853 nur vier Absätze besitzt. -/
theorem anhang_entsprechungstabelle_art2_abs5_existiert_nicht :
    anhangVerwiesenerAbsatzArt2 > art2HoechsterAbsatz := by
  decide

end EuLawLean.Produkthaftung
