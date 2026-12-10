import EuLawLean.P2B.GeltungUndAGB
import EuLawLean.DSA.Kleinunternehmen

/-!
# P2B-VO: Internes Beschwerdemanagement, Mediation, Verbandsklage, Durchsetzung und Geltungsbeginn (Art. 11, 12, 14, 15, 19 VO (EU) 2019/1150)

Rechtsakt: Verordnung (EU) 2019/1150 des Europäischen Parlaments und des Rates vom 20. Juni 2019
(P2B-VO), Amtsblattfassung ABl. L 186 vom 11. 7. 2019, S. 57–79 (CELEX `32019R1150`).
Schnittstelle ohne Änderung der Bestandsmodule zum DSA (`32022R2065`, über
`EuLawLean.DSA.Kleinunternehmen`).

Modelliert:
* **KMU-Schwellenwert für kleine Unternehmen nach Anhang der Empfehlung 2003/361/EG (Art. 11 Abs. 5,
  Art. 12 Abs. 7)**: `< 50` Beschäftigte (JAE) UND (`Jahresumsatz ≤ 10 Mio. EUR` ODER
  `Jahresbilanzsumme ≤ 10 Mio. EUR`), einschließlich Konsolidierung (Partner- und verbundene
  Unternehmen, ErwG 38 und 41) und Zweijahresregel nach Art. 4 Abs. 2 des Anhangs (einmaliges
  Über- oder Unterschreiten erhält den `vorjahresStatus`; nur bei fehlender Vorjahresangabe bleibt
  der Status `.offen`). Beidseitige Grenzwertbeweise an `49` / `50` / `51` Beschäftigten sowie
  `10_000_000` / `10_000_001` EUR.
  **Cross-Act-Brücke zu DSA Art. 19 (`EuLawLean.DSA.abschnitt3Ausgenommen`)**: Im Gegensatz zu
  Art. 19 Abs. 2 DSA (keine Ausnahme für sehr große Online-Plattformen) und Art. 19 Abs. 1 UAbs. 2
  DSA (12-Monats-Übergangsfrist) kennt die P2B-VO weder eine VLOP-Rückausnahme noch eine
  eigenständige Übergangsfrist im Verordnungstext.
* **Art. 11 Abs. 1–5 (Internes Beschwerdemanagementsystem)**: Pflicht für Anbieter von
  Online-Vermittlungsdiensten (nicht für Online-Suchmaschinen) zur Einrichtung eines leicht
  zugänglichen, kostenfreien internen Systems (Auslagerung mit voller Befugnis zulässig, ErwG 39)
  für alle drei Beschwerdegegenstände (Abs. 1 Buchst. a–c), Verfahrens- und Unterrichtungspflichten
  (Abs. 2), AGB-Information (Abs. 3), jährliche Überprüfung und Veröffentlichung der vier
  Wirksamkeitskennzahlen (Abs. 4, monats- und tagesgenaue Grenze `⟨11, 30⟩` / `⟨12, 0⟩` vs.
  `⟨12, 1⟩` / `⟨13, 0⟩`) sowie vollständige Befreiung kleiner Unternehmen (Abs. 5) — einschließlich
  der offenen Wechselwirkung mit Art. 4 Abs. 3 Satz 1 (`LesartArt4Abs3BeiKmu`: Art. 11 Abs. 5 nimmt
  Art. 4 Abs. 3 nicht ausdrücklich aus).
* **Art. 12 Abs. 1–7 (Mediation)**: Benennung von **zwei oder mehr** Mediatoren (`≥ 2`) in den AGB
  mit beidseitigen Grenzwertbeweisen (`0`, `1`, `2`, `3` und allgemeiner Grenze `n < 2` vs.
  `2 ≤ n`), Drittlandsmediatoren-Schranke (Abs. 1 UAbs. 2), sechs kumulative Mediatorkriterien
  (Abs. 2 Buchst. a–f), Treu-und-Glauben-Pflicht bei freiwilligem Verfahren (Abs. 3, samt Lesart
  zu den nur in ErwG 42 genannten Missbrauchsausnahmen), angemessener Kostenanteil des Anbieters
  (Abs. 4), jederzeit unberührter gerichtlicher Rechtsschutz (Abs. 5), Auskunftspflicht auf
  Ersuchen vor oder während einer Mediation (Abs. 6, getrennt in `auskunftsersuchenGestellt` und
  `auskunftErteilt : Option Bool`) sowie die **textliche Asymmetrie der KMU-Ausnahme in Art. 12
  Abs. 7 gegenüber Art. 11 Abs. 5** (`LesartArt12Abs7Kmu`: enger Wortlaut „Die in Absatz 1 genannte
  Verpflichtung“ vs. systematisch-akzessorische Auslegung von „gemäß diesem Artikel“ in Abs. 3).
* **Art. 14 Abs. 1, 3–7 und 9 (Verbandsklagebefugnis und öffentliche Stellen)**: Unterlassungs- und
  Beendigungsklage gegen Online-Vermittlungsdienste und Online-Suchmaschinen, vier kumulative
  Kriterien für Verbände (Abs. 3 Buchst. a–d) plus Offenlegung von Mitgliedern und
  Finanzierungsquellen (Abs. 3 UAbs. 2 mit Lesarten), gesondertes Regime für öffentliche Stellen
  ohne Abs.-3-Kriterien (Abs. 4), fakultative Benennung und Amtsblattliste mit gerichtlichem
  Prüfungsvorbehalt für den Einzelfallzweck (Abs. 5–7) sowie Unberührtheit individueller Klagen
  (Abs. 9).
* **Art. 15 und Art. 19 (Durchsetzung und zeitlicher Geltungsbeginn)**: Durchsetzungspflicht der
  Mitgliedstaaten ohne Verpflichtung zu neuen Behörden, *ex officio*-Aufsicht oder Geldbußen
  (ErwG 46 — scharfer Kontrast zu DMA Art. 30 und DSA Art. 52/74) sowie Inkrafttreten am
  31. Juli 2019 (`20190731`) und unmittelbare Geltung ab **12. Juli 2020** (`20200712`, beidseitige
  Grenzwertbeweise `20200711` / `20200712` / `20200713`, ohne Übergangsvorschrift für Altverträge).

Lesarten:
* `LesartArt4Abs3BeiKmu`: Bleibt bei kleinen Online-Vermittlungsdiensten (befreit nach Art. 11
  Abs. 5) eine formfreie Klärungsmöglichkeit nach Art. 4 Abs. 3 Satz 1 geschuldet (da Art. 11 Abs. 5
  Art. 4 Abs. 3 nicht ausdrücklich ausnimmt) oder entfällt sie akzessorisch mangels Art.-11-System?
* `LesartArt12Abs7Kmu`: Befreit Art. 12 Abs. 7 kleine Unternehmen streng nach dem Wortlaut nur von
  Abs. 1 (AGB-Benennung) oder systematisch wegen „gemäß diesem Artikel“ (Abs. 3) auch von Abs. 3–6?
* `LesartArt12Missbrauch`: Erlauben frühere Bösgläubigkeit oder mehrfach gescheiterte
  Mediationsversuche dem Anbieter eine Ablehnung der Einlassung nach Treu und Glauben (so ErwG 42),
  obwohl Art. 12 Abs. 3 selbst keine solche Ausnahme kodifiziert?
* `LesartArt14Offenlegung`: Ist die Veröffentlichung von Mitgliedschaft und Finanzierungsquellen
  (Art. 14 Abs. 3 UAbs. 2) eine zwingende fünfte Zulässigkeitsvoraussetzung oder lediglich ein
  Beweismittel zur Beurteilung von Buchst. d (vgl. ErwG 44)?

Nicht modelliert:
* Art. 13 (Förderung spezialisierter Mediationsorganisationen), Art. 16 (Überwachung), Art. 17
  (Verhaltenskodizes) und Art. 18 (Evaluierung) als reine Auftrags- und Programmnormen ohne
  unmittelbare Rechtsfolgen zwischen Plattform und gewerblichem Nutzer.
* Detailberechnung von Partner- und verbundenen Unternehmen (25 % / 50 %-Beteiligungsschwellen)
  nach Art. 3 des Anhangs zur Empfehlung 2003/361/EG (Konsolidierung und Zweijahresregel werden
  über explizite Parameter erfasst).
-/

namespace EuLawLean.P2B

open EuLawLean

/-! ## Wörtliche Zitate (`32019R1150`) -/

def art11_1 : Zitat := zitat "32019R1150" "Art. 11 Abs. 1"
  "Die Anbieter von Online-Vermittlungsdiensten richten ein internes System für die Bearbeitung von \
  Beschwerden gewerblicher Nutzer ein. Dieses interne Beschwerdemanagementsystem muss für \
  gewerbliche Nutzer leicht zugänglich und kostenfrei sein, und eine Bearbeitung innerhalb eines \
  angemessenen Zeitrahmens muss sichergestellt sein. Es muss auf den Grundsätzen der Transparenz, \
  der Gleichbehandlung in gleichen Situationen und der Behandlung von Beschwerden in einer Art und \
  Weise beruhen, die ihrer Bedeutung und ihrer Komplexität angemessen ist. Es muss gewerblichen \
  Nutzern die Möglichkeit bieten, Beschwerden in Bezug auf die folgenden Probleme direkt bei dem \
  betreffenden Anbieter einzureichen: a) die mutmaßliche Nichteinhaltung einer der in dieser \
  Verordnung festgelegten Verpflichtungen durch den Anbieter, die sich auf den Beschwerde führenden \
  gewerblichen Nutzer (im Folgenden „Beschwerdeführer“) auswirkt, b) technische Probleme, die in \
  direktem Zusammenhang mit der Bereitstellung von Online-Vermittlungsdiensten stehen und die sich \
  auf den Beschwerdeführer auswirken; c) Maßnahmen oder Verhaltensweisen des Anbieters, die in \
  direktem Zusammenhang mit der Bereitstellung der Online-Vermittlungsdienste stehen und die sich \
  auf den Beschwerdeführer auswirken."

def art11_2 : Zitat := zitat "32019R1150" "Art. 11 Abs. 2"
  "Im Rahmen ihres internen Beschwerdemanagementsystems haben Anbieter von Online-Vermittlungsdiensten \
  folgende Pflichten: a) die sorgfältige Prüfung der eingereichten Beschwerden und die möglicherweise \
  notwendige weitere Bearbeitung der Beschwerden, um eine angemessene Lösung für das Problem \
  herbeizuführen; b) die zügige und wirksame Bearbeitung von Beschwerden unter Berücksichtigung der \
  Bedeutung und Komplexität des Problems; c) die individuelle sowie klar und verständlich formulierte \
  Unterrichtung des Beschwerdeführers über das Ergebnis des internen Beschwerdemanagementverfahrens."

def art11_3 : Zitat := zitat "32019R1150" "Art. 11 Abs. 3"
  "Die Anbieter von Online-Vermittlungsdiensten stellen in ihren allgemeinen Geschäftsbedingungen \
  alle einschlägigen Informationen zur Verfügung, die sich auf den Zugang zu ihrem internen \
  Beschwerdemanagementsystem und dessen Funktionsweise beziehen."

def art11_4 : Zitat := zitat "32019R1150" "Art. 11 Abs. 4"
  "Die Anbieter von Online-Vermittlungsdiensten erstellen Informationen zur Funktionsweise und \
  Wirksamkeit ihres internen Beschwerdemanagementsystems und machen diese Informationen öffentlich \
  leicht verfügbar. Sie überprüfen die Informationen mindestens einmal jährlich und aktualisieren \
  sie, wenn wesentliche Änderungen erforderlich sind. Hierbei sind die Anzahl der eingereichten \
  Beschwerden, die wichtigsten Arten von Beschwerden, der durchschnittliche Zeitbedarf für die \
  Bearbeitung der Beschwerden und aggregierte Informationen über das Ergebnis der Beschwerden \
  anzugeben."

def art11_5 : Zitat := zitat "32019R1150" "Art. 11 Abs. 5"
  "Die Bestimmungen dieses Artikels gelten nicht für Anbieter von Online-Vermittlungsdiensten, bei \
  denen es sich um kleine Unternehmen im Sinne des Anhangs zur Empfehlung 2003/361/EG der \
  Kommission handelt."

def erwg39 : Zitat := zitat "32019R1150" "ErwG 39"
  "Der Gebrauch des Wortes „intern“ sollte nicht dahingehend verstanden werden, dass ein internes \
  Beschwerdemanagementsystem nicht an einen externen Dienstleister oder eine andere Unternehmensform \
  ausgelagert werden darf, solange ein solcher Anbieter oder eine solche andere Unternehmensstruktur \
  über die volle Befugnis und Möglichkeit verfügt, dafür zu sorgen, dass das interne \
  Beschwerdemanagementsystem die Anforderungen dieser Verordnung erfüllt."

def art12_1 : Zitat := zitat "32019R1150" "Art. 12 Abs. 1"
  "Die Anbieter von Online-Vermittlungsdiensten geben in ihren allgemeinen Geschäftsbedingungen zwei \
  oder mehr Mediatoren an, mit denen sie bereit sind zusammenzuarbeiten, um mit gewerblichen Nutzern \
  eine außergerichtliche Beilegung etwaiger Streitigkeiten zwischen dem Anbieter und dem gewerblichen \
  Nutzer zu erzielen, die sich auf die Bereitstellung der betreffenden Online-Vermittlungsdienste, \
  darunter auch auf Beschwerden beziehen, die nicht mit den in Artikel 11 genannten Mitteln des \
  internen Beschwerdemanagementsystems gelöst werden können."

def art12_1_uabs2 : Zitat := zitat "32019R1150" "Art. 12 Abs. 1 UAbs. 2"
  "Die Anbieter von Online-Vermittlungsdiensten können nur dann Mediatoren benennen, die ihre \
  Mediationsdienste von einem Ort außerhalb der Europäischen Union erbringen, wenn sichergestellt \
  ist, dass den betroffenen gewerblichen Nutzern effektiv kein im Unionsrecht oder dem Recht eines \
  Mitgliedstaats festgelegter Rechtsschutz infolge der Tatsache vorenthalten wird, dass die \
  Mediatoren ihre Mediationsdienste von außerhalb der Europäischen Union erbringen."

def art12_2 : Zitat := zitat "32019R1150" "Art. 12 Abs. 2"
  "Die in Absatz 1 genannten Mediatoren müssen folgende Bedingungen erfüllen: a) Sie sind unparteiisch \
  und unabhängig. b) Ihre Mediationsdienste sind für gewerbliche Nutzer der betreffenden \
  Online-Vermittlungsdienste erschwinglich. c) Sie sind in der Lage, ihre Mediationsdienste in der \
  Sprache der allgemeinen Geschäftsbedingungen zu erbringen, die das Vertragsverhältnis zwischen dem \
  Anbieter der Online-Vermittlungsdienste und dem betroffenen gewerblichen Nutzer regeln. d) Sie sind \
  entweder physisch am Ort der Niederlassung oder am Wohnsitz des gewerblichen Nutzers oder mittels \
  Kommunikationstechnik aus der Ferne leicht zu erreichen. e) Sie können ihre Mediationsdienste \
  unverzüglich erbringen. f) Sie verfügen über ein ausreichendes Verständnis der allgemeinen \
  Geschäftsbeziehungen zwischen Unternehmen, sodass sie wirksam zum Versuch der Streitbeilegung \
  beitragen können."

def art12_3 : Zitat := zitat "32019R1150" "Art. 12 Abs. 3"
  "Ungeachtet des freiwilligen Charakters der Mediation beteiligen sich Anbieter von \
  Online-Vermittlungsdiensten und gewerbliche Nutzer nach Treu und Glauben an allen \
  Mediationsversuchen, die gemäß diesem Artikel unternommen werden."

def erwg42_missbrauch : Zitat := zitat "32019R1150" "ErwG 42"
  "Die Anbieter von Online-Vermittlungsdiensten sollten nicht verpflichtet sein, in die Mediation zu \
  gehen, wenn ein gewerblicher Nutzer ein Verfahren in einer Streitsache einleitet, zu der dieser \
  gewerbliche Nutzer in der Vergangenheit ein Mediationsverfahren eingeleitet hat und in der der \
  Mediator zu dem Schluss gekommen ist, dass der gewerbliche Nutzer wider Treu und Glauben gehandelt \
  hat. Die Anbieter von Online-Vermittlungsdiensten sollten ebenso wenig verpflichtet sein, mit \
  gewerblichen Nutzern in die Mediation zu gehen, deren Mediationsversuche mehrfach gescheitert sind."

def art12_4 : Zitat := zitat "32019R1150" "Art. 12 Abs. 4"
  "Die Anbieter von Online-Vermittlungsdiensten tragen in jedem Einzelfall einen angemessenen Anteil \
  an den Gesamtkosten der Mediation."

def art12_5 : Zitat := zitat "32019R1150" "Art. 12 Abs. 5"
  "Jeder Versuch, nach diesem Artikel eine Einigung über die Streitbeilegung durch Mediation \
  herbeizuführen, berührt nicht das Recht der betreffenden Anbieter von Online-Vermittlungsdiensten \
  und der betroffenen gewerblichen Nutzer, zu jedem Zeitpunkt vor, während oder nach der Mediation \
  Klage vor Gericht zu erheben."

def art12_6 : Zitat := zitat "32019R1150" "Art. 12 Abs. 6"
  "Auf Ersuchen eines gewerblichen Nutzers müssen die Anbieter von Online-Vermittlungsdiensten vor \
  oder während einer Mediation Informationen über das Funktionieren und die Wirksamkeit der Mediation \
  im Zusammenhang mit ihren Tätigkeiten bereitstellen."

def art12_7 : Zitat := zitat "32019R1150" "Art. 12 Abs. 7"
  "Die in Absatz 1 genannte Verpflichtung gilt nicht für Anbieter von Online-Vermittlungsdiensten, \
  bei denen es sich um kleine Unternehmen im Sinne des Anhangs zur Empfehlung 2003/361/EG handelt."

def art14_1 : Zitat := zitat "32019R1150" "Art. 14 Abs. 1"
  "Organisationen und Verbände, die ein berechtigtes Interesse an der Vertretung gewerblicher Nutzer \
  oder von Nutzern mit Unternehmenswebsite haben, sowie in den Mitgliedstaaten eingerichtete \
  öffentliche Stellen haben das Recht, zuständige nationale Gerichte in der Europäischen Union \
  anzurufen, und zwar entsprechend den Rechtsvorschriften des Mitgliedstaats, in dem die Klage gegen \
  einen Anbieter von Online-Vermittlungsdiensten oder von Online-Suchmaschinen wegen der \
  Nichteinhaltung der einschlägigen, in dieser Verordnung festgelegten Bestimmungen mit dem Ziel \
  eingereicht wird, diese Nichteinhaltung zu beenden oder zu untersagen."

def art14_3 : Zitat := zitat "32019R1150" "Art. 14 Abs. 3"
  "Organisationen oder Verbände haben das in Absatz 1 genannte Recht nur dann, wenn sie alle \
  folgenden Bedingungen erfüllen: a) Sie sind nach dem Recht eines Mitgliedstaats ordnungsgemäß \
  errichtet. b) Sie verfolgen Ziele, die im kollektiven Interesse der Gruppe gewerblicher Nutzer oder \
  der Nutzer mit Unternehmenswebsite sind, die sie dauerhaft vertreten. c) Sie verfolgen keine \
  Gewinnerzielungsabsicht. d) Ihre Entscheidungsfindung wird nicht unangemessen durch \
  Drittgeldgeber, insbesondere durch Anbieter von Online-Vermittlungsdiensten oder \
  Online-Suchmaschinen, beeinflusst. Zu diesem Zweck veröffentlichen die Organisationen und Verbände \
  alle Informationen darüber, wer ihre Mitglieder sind, und über ihre Finanzierungsquellen."

def art14_4 : Zitat := zitat "32019R1150" "Art. 14 Abs. 4"
  "In Mitgliedstaaten, in denen öffentliche Stellen eingerichtet wurden, sind diese berechtigt, das \
  in Absatz 1 genannte Recht auszuüben, sofern sie nach dem Recht des betreffenden Mitgliedstaats \
  damit beauftragt wurden, die kollektiven Interessen von gewerblichen Nutzern oder von Nutzern mit \
  Unternehmenswebsite wahrzunehmen, oder dafür zu sorgen, dass die in dieser Verordnung festgelegten \
  Bestimmungen eingehalten werden."

def art14_7 : Zitat := zitat "32019R1150" "Art. 14 Abs. 7"
  "Die Gerichte akzeptieren die Liste nach Absatz 6 als Nachweis der Berechtigung der Organisation, \
  des Verbands oder der öffentlichen Stelle zur Klageerhebung unbeschadet ihres Rechts zu prüfen, ob \
  der Zweck des Klägers dessen Klageerhebung im Einzelfall rechtfertigt."

def art14_9 : Zitat := zitat "32019R1150" "Art. 14 Abs. 9"
  "Das in Absatz 1 genannte Recht gilt unbeschadet des Rechts gewerblicher Nutzer und der Nutzer mit \
  Unternehmenswebsite, vor den zuständigen nationalen Gerichten und entsprechend dem Recht des \
  Mitgliedstaats, in dem die Klage eingereicht wird, eine Klage zu erheben, die auf individuellen \
  Rechten beruht und darauf abzielt, eine Nichteinhaltung der einschlägigen in dieser Verordnung \
  festgelegten Bestimmungen durch Anbieter von Online-Vermittlungsdiensten oder Anbieter von \
  Online-Suchmaschinen zu unterbinden."

def art15_1_2 : Zitat := zitat "32019R1150" "Art. 15"
  "(1) Jeder Mitgliedstaat sorgt für eine angemessene und wirksame Durchsetzung dieser Verordnung. \
  (2) Die Mitgliedstaaten erlassen Vorschriften über die Maßnahmen, die bei Verstößen gegen diese \
  Verordnung anwendbar sind, und stellen deren Umsetzung sicher. Die Maßnahmen müssen wirksam, \
  verhältnismäßig und abschreckend sein."

def erwg46 : Zitat := zitat "32019R1150" "ErwG 46"
  "Es bestehen bereits verschiedene Durchsetzungssysteme in den Mitgliedstaaten, und sie sollten \
  nicht verpflichtet werden, neue nationale Durchsetzungsstellen einzurichten. Die Mitgliedstaaten \
  sollten die Möglichkeit haben, bereits bestehende Behörden, einschließlich Gerichten, mit der \
  Durchsetzung dieser Verordnung zu betrauen. Die Mitgliedstaaten sollten mit dieser Verordnung \
  nicht verpflichtet werden, eine Durchsetzung von Amts wegen vorzusehen oder Geldbußen festzusetzen."

def art19_1_2 : Zitat := zitat "32019R1150" "Art. 19"
  "(1) Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. (2) Sie gilt ab dem 12. Juli 2020."

/-! ## KMU-Schwellenwerte nach Anhang Empfehlung 2003/361/EG (Art. 11 Abs. 5, Art. 12 Abs. 7) -/

/-- Schwellenwert für kleine Unternehmen nach Art. 2 Abs. 2 (einschließlich Kleinstunternehmen nach
    Art. 2 Abs. 3) des Anhangs zur Empfehlung 2003/361/EG:
    weniger als 50 Beschäftigte (`< 50`) UND (Jahresumsatz `≤ 10 Mio. EUR` ODER Jahresbilanzsumme
    `≤ 10 Mio. EUR`). -/
def erfuelltKleinunternehmenSchwelle (beschaeftigte jahresumsatzEuro jahresbilanzsummeEuro : Nat) :
    Bool :=
  beschaeftigte < 50 &&
    (jahresumsatzEuro ≤ 10_000_000 || jahresbilanzsummeEuro ≤ 10_000_000)

/-- Vollständige Kennzahlen eines Anbieters zur Bestimmung des KMU-Status nach Anhang der Empfehlung
    2003/361/EG (inkl. Konsolidierung verbundener Unternehmen und Zweijahresregel nach Art. 4
    Abs. 2 des Anhangs). -/
structure KmuKennzahlen where
  /-- Konsolidierte Mitarbeiterzahl in Jahresarbeitseinheiten (JAE). -/
  beschaeftigte : Nat
  /-- Konsolidierter Jahresumsatz in Euro. -/
  jahresumsatzEuro : Nat
  /-- Konsolidierte Jahresbilanzsumme in Euro. -/
  jahresbilanzsummeEuro : Nat
  /-- Wurden Partner- und verbundene Unternehmen nach Art. 3 Anhang Empfehlung 2003/361/EG
      konsolidiert (ErwG 38, 41)? -/
  verbundKonsolidiert : Bool
  /-- Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG: Sind die aktuellen Schwellenwerte in zwei
      aufeinanderfolgenden Geschäftsjahren (bzw. bei Neugründung) bestätigt (`some true`), handelt
      es sich um eine bloß einmalige Schwellenüberschreitung oder -unterschreitung in einem
      einzelnen Geschäftsjahr (`some false`) oder ist die Zweijahresstabilität ungeklärt (`none`)? -/
  schwellenStatusStabil : Option Bool
  /-- Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG: Qualifizierte sich das Unternehmen im
      vorangegangenen Geschäftsjahr als kleines Unternehmen (einschließlich Kleinstunternehmen)?
      Bei einmaliger Schwellenänderung (`schwellenStatusStabil = some false`) bleibt dieser
      Vorjahresstatus erhalten (`some true` → `.ja`, `some false` → `.nein`, `none` → `.offen`). -/
  vorjahresStatus : Option Bool
deriving DecidableEq, Repr

/-- Bestimmt, ob der Anbieter als kleines Unternehmen im Sinne des Anhangs zur Empfehlung 2003/361/EG
    gilt (Art. 11 Abs. 5, Art. 12 Abs. 7 P2B-VO).
    - Fehlt die Verbundkonsolidierung (`verbundKonsolidiert = false`) oder ist die
      Zweijahresstabilität ungeklärt (`schwellenStatusStabil = none`), lautet das Ergebnis `.offen`.
    - Bei stabilen Kennzahlen (`some true`) entscheiden die aktuellen Schwellenwerte.
    - Bei bloß einmaliger Über- oder Unterschreitung (`some false`, Art. 4 Abs. 2 des Anhangs)
      bleibt der Vorjahresstatus erhalten (`optionZuErgebnis k.vorjahresStatus`; nur bei
      `vorjahresStatus = none` bleibt das Ergebnis `.offen`). -/
def istKleinesUnternehmenP2B (k : KmuKennzahlen) : Ergebnis :=
  if !k.verbundKonsolidiert then
    .offen
  else
    match k.schwellenStatusStabil with
    | some true =>
        if erfuelltKleinunternehmenSchwelle k.beschaeftigte k.jahresumsatzEuro
             k.jahresbilanzsummeEuro then .ja else .nein
    | some false => optionZuErgebnis k.vorjahresStatus
    | none => .offen

/-! ### Beidseitige Grenzwertbeweise zu den KMU-Schwellen (`< 50`, `≤ 10 Mio. EUR`) und Zweijahresregel -/

/-- Beschäftigtengrenze: 49 Beschäftigte erfüllt (bei Umsatz ≤ 10 Mio. EUR), 50 und 51 nicht —
    selbst bei 0 EUR Umsatz und 0 EUR Bilanzsumme! -/
theorem kmu_beschaeftigte_grenze :
    erfuelltKleinunternehmenSchwelle 49 10_000_000 10_000_000 = true ∧
    erfuelltKleinunternehmenSchwelle 50 0 0 = false ∧
    erfuelltKleinunternehmenSchwelle 51 0 0 = false :=
  ⟨rfl, rfl, rfl⟩

/-- Finanzgrenzen (ODER-Verknüpfung zwischen Jahresumsatz und Jahresbilanzsumme):
    Exakt 10 Mio. EUR Umsatz genügt auch bei 20 Mio. EUR Bilanzsumme (und umgekehrt);
    erst bei Überschreitung *beider* Grenzen (`10_000_001` EUR) entfällt der Status. -/
theorem kmu_finanz_grenze :
    erfuelltKleinunternehmenSchwelle 49 10_000_000 20_000_000 = true ∧
    erfuelltKleinunternehmenSchwelle 49 20_000_000 10_000_000 = true ∧
    erfuelltKleinunternehmenSchwelle 49 10_000_001 10_000_001 = false :=
  ⟨rfl, rfl, rfl⟩

/-- Allgemeine Charakterisierung der Kleinunternehmensschwelle (`< 50` UND `(≤ 10 Mio. ∨ ≤ 10 Mio.)`). -/
theorem kmu_schwelle_iff (b u bil : Nat) :
    erfuelltKleinunternehmenSchwelle b u bil = true ↔
      b < 50 ∧ (u ≤ 10_000_000 ∨ bil ≤ 10_000_000) := by
  simp [erfuelltKleinunternehmenSchwelle]

/-- Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG (Zweijahresregel — konkrete Grenzfälle):
    1. Ein bisheriges Kleinunternehmen (`vorjahresStatus = some true`), das die Schwellen erst in
       einem einzelnen Geschäftsjahr überschreitet (55 Beschäftigte, 12 Mio. EUR Umsatz/Bilanz,
       `schwellenStatusStabil = some false`), behält seinen Kleinunternehmensstatus (`.ja`)!
    2. Umgekehrt erwirbt ein bisheriges Nicht-Kleinunternehmen (`vorjahresStatus = some false`) bei
       einmaligem Unterschreiten (40 Beschäftigte, 8 Mio. EUR Umsatz) den Status noch nicht (`.nein`).
    3. Nur wenn der Vorjahresstatus unbekannt ist (`vorjahresStatus = none`), bleibt das Ergebnis
       ehrlich `.offen`. -/
theorem kmu_zweijahresregel_erhaelt_vorjahresstatus :
    let einmaligUeber : KmuKennzahlen :=
      { beschaeftigte := 55
        jahresumsatzEuro := 12_000_000
        jahresbilanzsummeEuro := 12_000_000
        verbundKonsolidiert := true
        schwellenStatusStabil := some false
        vorjahresStatus := some true }
    let einmaligUnter : KmuKennzahlen :=
      { beschaeftigte := 40
        jahresumsatzEuro := 8_000_000
        jahresbilanzsummeEuro := 7_000_000
        verbundKonsolidiert := true
        schwellenStatusStabil := some false
        vorjahresStatus := some false }
    let vorjahrUnbekannt : KmuKennzahlen :=
      { einmaligUeber with vorjahresStatus := none }
    erfuelltKleinunternehmenSchwelle 55 12_000_000 12_000_000 = false ∧
    istKleinesUnternehmenP2B einmaligUeber = .ja ∧
    erfuelltKleinunternehmenSchwelle 40 8_000_000 7_000_000 = true ∧
    istKleinesUnternehmenP2B einmaligUnter = .nein ∧
    istKleinesUnternehmenP2B vorjahrUnbekannt = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Allgemeine Fassung der Zweijahresregel (Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG):
    Bei konsolidierten Zahlen und bloß einmaliger Schwellenänderung (`schwellenStatusStabil =
    some false`) hängt `istKleinesUnternehmenP2B` unabhängig von den aktuellen Jahresschwellen
    ausschließlich vom Vorjahresstatus ab. -/
theorem kmu_einmaliges_ueberschreiten_erhaelt_vorjahresstatus (b u bil : Nat)
    (v : Option Bool) :
    istKleinesUnternehmenP2B
      { beschaeftigte := b
        jahresumsatzEuro := u
        jahresbilanzsummeEuro := bil
        verbundKonsolidiert := true
        schwellenStatusStabil := some false
        vorjahresStatus := v } = optionZuErgebnis v := rfl

/-- **Cross-Act-Brücke P2B Art. 11 Abs. 5 vs. DSA Art. 19 (`EuLawLean.DSA.abschnitt3Ausgenommen`):**
    Ein sehr großes Online-Plattformunternehmen (VLOP i. S. d. Art. 33 DSA), das unter 50
    Beschäftigte und ≤ 10 Mio. EUR Umsatz/Bilanzsumme hat, bleibt nach **Art. 19 Abs. 2 DSA**
    zwingend an Abschnitt 3 DSA (inkl. Art. 20 DSA Beschwerdemanagement) gebunden
    (`abschnitt3Ausgenommen = false`), fällt aber nach dem Wortlaut von **Art. 11 Abs. 5 P2B-VO**
    weiterhin unter die KMU-Ausnahme (`.ja`), da die P2B-VO keine VLOP-Rückausnahme kennt! -/
theorem p2b_kmu_vs_dsa_art19_vlop_divergenz :
    let kleineVlop : KmuKennzahlen :=
      { beschaeftigte := 35
        jahresumsatzEuro := 8_000_000
        jahresbilanzsummeEuro := 5_000_000
        verbundKonsolidiert := true
        schwellenStatusStabil := some true
        vorjahresStatus := some true }
    istKleinesUnternehmenP2B kleineVlop = .ja ∧
    DSA.abschnitt3Ausgenommen .kleinOderKleinst .sehrGrossePlattform = false ∧
    DSA.abschnitt3Ausgenommen .kleinOderKleinst .plattform = true :=
  ⟨rfl, rfl, rfl⟩

/-! ## Art. 11: Internes Beschwerdemanagementsystem -/

/-- Beschwerdegegenstand nach Art. 11 Abs. 1 Buchst. a–c. -/
inductive BeschwerdegegenstandArt11 where
  /-- Buchst. a: mutmaßliche Nichteinhaltung einer P2B-Verpflichtung mit Auswirkung auf den
      Beschwerdeführer. -/
  | p2bVerstoss
  /-- Buchst. b: technisches Problem in direktem Zusammenhang mit dem Online-Vermittlungsdienst. -/
  | technischesProblem
  /-- Buchst. c: Maßnahme oder Verhaltensweise des Anbieters in direktem Zusammenhang mit dem Dienst. -/
  | anbieterMassnahmeOderVerhalten
  /-- Sonstiges Anliegen ohne Bezug zur Bereitstellung der Online-Vermittlungsdienste. -/
  | ohneDienstBezug
deriving DecidableEq, Repr

/-- Muss das interne Beschwerdemanagementsystem eine Beschwerde zu diesem Gegenstand zulassen? -/
def beschwerdefaehigArt11 : BeschwerdegegenstandArt11 → Bool
  | .p2bVerstoss | .technischesProblem | .anbieterMassnahmeOderVerhalten => true
  | .ohneDienstBezug => false

/-- Verstrichene Zeitspanne seit der letzten Überprüfung in vollen Monaten und überschießenden
    Tagen (für die Jahresfrist „mindestens einmal jährlich“ in Art. 11 Abs. 4 Satz 2). -/
structure ZeitraumMonateTage where
  volleMonate : Nat
  zusaetzlicheTage : Nat
deriving DecidableEq, Repr

/-- Liegt die verstrichene Zeitspanne noch innerhalb eines Jahres (höchstens 12 Monate und 0
    überschießende Tage)? Bereits 12 Monate und 1 Tag überschreiten die Jahresfrist! -/
def innerhalbEinesJahres (z : ZeitraumMonateTage) : Bool :=
  z.volleMonate < 12 || (z.volleMonate == 12 && z.zusaetzlicheTage == 0)

theorem innerhalbEinesJahres_iff (z : ZeitraumMonateTage) :
    innerhalbEinesJahres z = true ↔
      z.volleMonate < 12 ∨ (z.volleMonate = 12 ∧ z.zusaetzlicheTage = 0) := by
  simp [innerhalbEinesJahres]

/-- Sachverhalt zur Prüfung der Einhaltung von Art. 11 Abs. 1–5. -/
structure BeschwerdesystemFall where
  adressat : P2BAdressat
  kmuStatus : KmuKennzahlen
  /-- Ist ein internes (oder nach ErwG 39 mit voller Befugnis ausgelagertes) System eingerichtet? -/
  systemEingerichtet : Bool
  /-- ErwG 39: Ist das System an einen externen Dienstleister mit voller Befugnis ausgelagert?
      (Zulässig — ändert an der Konformität nichts.) -/
  ausgelagertMitVollerBefugnis : Bool
  /-- Abs. 1: leicht zugänglich und kostenfrei, alle drei Gegenstände (a–c) abgedeckt. -/
  leichtZugaenglichKostenfreiAlleGegenstaende : Bool
  /-- Abs. 1–2: angemessener Zeitrahmen, Transparenz, Gleichbehandlung, sorgfältige und zügige
      Bearbeitung, individuelle klare Unterrichtung (Wertung). -/
  verfahrensQualitaetAbs1_2 : Option Bool
  /-- Abs. 3: alle einschlägigen Informationen zu Zugang und Funktionsweise in den AGB. -/
  infoInAGB : Bool
  /-- Abs. 4: öffentlich leicht verfügbare Informationen mit allen vier Pflichtkennzahlen
      (Anzahl, Arten, durchschnittlicher Zeitbedarf, aggregierte Ergebnisse). -/
  berichtMitVierKennzahlenOeffentlich : Bool
  /-- Abs. 4 Satz 2: verstrichene Zeit seit der letzten Überprüfung in Monaten und Tagen
      (mindestens einmal jährlich: höchstens `⟨12, 0⟩`). -/
  zeitSeitLetzterUeberpruefung : ZeitraumMonateTage
deriving DecidableEq, Repr

/-- Besteht für den Anbieter eine Pflicht zur Einrichtung eines internen Beschwerdemanagementsystems
    nach Art. 11 Abs. 1 i. V. m. Abs. 5?
    - Online-Suchmaschinen: `.nein` (Art. 11 gilt nur für Online-Vermittlungsdienste).
    - Kleine Unternehmen nach Empfehlung 2003/361/EG: `.nein` (Art. 11 Abs. 5).
    - Nicht-kleine Online-Vermittlungsdienste: `.ja`. -/
def beschwerdesystemPflichtArt11 (a : P2BAdressat) (k : KmuKennzahlen) : Ergebnis :=
  match a with
  | .onlineSuchmaschine => .nein
  | .onlineVermittlungsdienst =>
      match istKleinesUnternehmenP2B k with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen

/-- Erfüllt der Anbieter Art. 11 Abs. 1–5? -/
def beschwerdesystemKonformArt11 (f : BeschwerdesystemFall) : Ergebnis :=
  match beschwerdesystemPflichtArt11 f.adressat f.kmuStatus with
  | .nein => .ja
  | .offen => .offen
  | .ja =>
      if !f.systemEingerichtet ||
         !f.leichtZugaenglichKostenfreiAlleGegenstaende ||
         !f.infoInAGB ||
         !f.berichtMitVierKennzahlenOeffentlich ||
         !innerhalbEinesJahres f.zeitSeitLetzterUeberpruefung then
        .nein
      else
        optionZuErgebnis f.verfahrensQualitaetAbs1_2

/-- ErwG 39: Die Auslagerung an einen externen Dienstleister mit voller Befugnis beeinträchtigt die
    Konformität nach Art. 11 nicht. -/
theorem art11_auslagerung_zulaessig (f : BeschwerdesystemFall) (ext : Bool) :
    beschwerdesystemKonformArt11 { f with ausgelagertMitVollerBefugnis := ext } =
    beschwerdesystemKonformArt11 f := rfl

/-- Online-Suchmaschinen unterliegen Art. 11 nicht (Nutzer mit Unternehmenswebsite haben kein
    P2B-Art.-11-Beschwerderecht gegen Suchmaschinen). -/
theorem art11_suchmaschine_nicht_verpflichtet (k : KmuKennzahlen) :
    beschwerdesystemPflichtArt11 .onlineSuchmaschine k = .nein := rfl

/-- Beidseitige Grenzwertbeweise zur jährlichen Überprüfungspflicht (Art. 11 Abs. 4 Satz 2) mit
    Monats- und Tagespräzision: `11 Monate + 30 Tage` und exakt `12 Monate + 0 Tage` sind konform,
    bereits `12 Monate + 1 Tag` (sowie `13 Monate + 0 Tage`) verstoßen gegen die Jahresfrist! -/
theorem art11_abs4_jaehrliche_ueberpruefung_grenze :
    let gross : KmuKennzahlen :=
      { beschaeftigte := 120
        jahresumsatzEuro := 25_000_000
        jahresbilanzsummeEuro := 18_000_000
        verbundKonsolidiert := true
        schwellenStatusStabil := some true
        vorjahresStatus := some false }
    let basis (z : ZeitraumMonateTage) : BeschwerdesystemFall :=
      { adressat := .onlineVermittlungsdienst
        kmuStatus := gross
        systemEingerichtet := true
        ausgelagertMitVollerBefugnis := false
        leichtZugaenglichKostenfreiAlleGegenstaende := true
        verfahrensQualitaetAbs1_2 := some true
        infoInAGB := true
        berichtMitVierKennzahlenOeffentlich := true
        zeitSeitLetzterUeberpruefung := z }
    beschwerdesystemKonformArt11 (basis ⟨11, 30⟩) = .ja ∧
    beschwerdesystemKonformArt11 (basis ⟨12, 0⟩) = .ja ∧
    beschwerdesystemKonformArt11 (basis ⟨12, 1⟩) = .nein ∧
    beschwerdesystemKonformArt11 (basis ⟨13, 0⟩) = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Auslegungslesarten zur Wechselwirkung zwischen Art. 4 Abs. 3 Satz 1 (Klärungsmöglichkeit „im
    Rahmen des internen Beschwerdemanagementverfahrens gemäß Artikel 11“) und Art. 11 Abs. 5
    (Befreiung kleiner Unternehmen von „den Bestimmungen dieses Artikels“ — Art. 4 Abs. 3 wird in
    Art. 11 Abs. 5 NICHT ausdrücklich ausgenommen!). -/
inductive LesartArt4Abs3BeiKmu where
  /-- Schutzorientiert-wortlautnahe Lesart zu Art. 11 Abs. 5: Art. 11 Abs. 5 befreit kleine
      Unternehmen ausschließlich von den formalen System-, Berichts- und AGB-Pflichten des Art. 11,
      nicht aber von Art. 4 Abs. 3; eine einfache/formfreie Möglichkeit zur Klärung der Tatsachen
      und Umstände (samt Wiedereinsetzung nach Abs. 3 Satz 2) bleibt geschuldet. -/
  | formfreieKlaerungBleibtGeschuldet
  /-- Systematisch-akzessorische Lesart: Weil Art. 4 Abs. 3 Satz 1 auf das Beschwerdemanagement
      „gemäß Artikel 11“ verweist und kleine Unternehmen nach Art. 11 Abs. 5 kein Art.-11-System
      einrichten müssen, entfällt die Klärungspflicht nach Art. 4 Abs. 3 Satz 1 mangels
      Art.-11-System. -/
  | pflichtEntfaelltMangelsArt11System
deriving DecidableEq, Repr

/-- Besteht bei einer Einschränkung, Aussetzung oder Beendigung (Art. 4) für einen Anbieter von
    Online-Vermittlungsdiensten eine Klärungspflicht nach Art. 4 Abs. 3 Satz 1?
    - Nicht-kleine Unternehmen (`istKleinesUnternehmenP2B = .nein`): stets `.ja` (im Art.-11-System).
    - Kleine Unternehmen (`istKleinesUnternehmenP2B = .ja`): divergiert nach `LesartArt4Abs3BeiKmu`.
    - Ungeklärter KMU-Status (`.offen`): `.ja` unter `.formfreieKlaerungBleibtGeschuldet`,
      `.offen` unter `.pflichtEntfaelltMangelsArt11System`. -/
def klaerungspflichtArt4Abs3 (l : LesartArt4Abs3BeiKmu) (k : KmuKennzahlen) : Ergebnis :=
  match istKleinesUnternehmenP2B k with
  | .nein => .ja
  | .ja =>
      match l with
      | .formfreieKlaerungBleibtGeschuldet => .ja
      | .pflichtEntfaelltMangelsArt11System => .nein
  | .offen =>
      match l with
      | .formfreieKlaerungBleibtGeschuldet => .ja
      | .pflichtEntfaelltMangelsArt11System => .offen

/-- Lesarten-Divergenz Art. 4 Abs. 3 Satz 1 × Art. 11 Abs. 5 bei einer KMU-Plattform:
    Während Art. 11 Abs. 5 kleine Unternehmen eindeutig vom internen Beschwerdemanagementsystem
    befreit (`beschwerdesystemPflichtArt11 = .nein`), nimmt Art. 11 Abs. 5 Art. 4 Abs. 3 nicht
    ausdrücklich aus. Am KMU-Fall divergieren beide Lesarten unmittelbar:
    - `.formfreieKlaerungBleibtGeschuldet` → `.ja`
    - `.pflichtEntfaelltMangelsArt11System` → `.nein` -/
theorem art4_abs3_bei_kmu_lesarten_divergenz :
    let klein : KmuKennzahlen :=
      { beschaeftigte := 25
        jahresumsatzEuro := 4_000_000
        jahresbilanzsummeEuro := 3_000_000
        verbundKonsolidiert := true
        schwellenStatusStabil := some true
        vorjahresStatus := some true }
    istKleinesUnternehmenP2B klein = .ja ∧
    beschwerdesystemPflichtArt11 .onlineVermittlungsdienst klein = .nein ∧
    klaerungspflichtArt4Abs3 .formfreieKlaerungBleibtGeschuldet klein = .ja ∧
    klaerungspflichtArt4Abs3 .pflichtEntfaelltMangelsArt11System klein = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Für nicht-kleine Online-Vermittlungsdienste bejahen beide Lesarten zu Art. 4 Abs. 3 Satz 1 die
    Klärungspflicht übereinstimmend. -/
theorem art4_abs3_nicht_kmu_beide_lesarten_ja (l : LesartArt4Abs3BeiKmu) (k : KmuKennzahlen)
    (h : istKleinesUnternehmenP2B k = .nein) :
    klaerungspflichtArt4Abs3 l k = .ja := by
  simp [klaerungspflichtArt4Abs3, h]

/-! ## Art. 12: Mediation (mindestens 2 Mediatoren, 6 Kriterien und KMU-Asymmetrie Art. 12 Abs. 7) -/

/-- Kumulative Anforderungen an benannte Mediatoren nach Art. 12 Abs. 1 UAbs. 2 und Abs. 2 a–f. -/
structure MediatorQualifikationArt12 where
  /-- Abs. 2 Buchst. a: unparteiisch und unabhängig. -/
  unparteiischUndUnabhaengig : Option Bool
  /-- Abs. 2 Buchst. b: erschwinglich für gewerbliche Nutzer. -/
  erschwinglich : Option Bool
  /-- Abs. 2 Buchst. c: Erbringung in der Sprache der AGB möglich. -/
  spracheDerAGB : Bool
  /-- Abs. 2 Buchst. d: physisch vor Ort oder mittels Fernkommunikation leicht erreichbar. -/
  leichtErreichbar : Bool
  /-- Abs. 2 Buchst. e: unverzügliche Erbringung möglich. -/
  unverzueglich : Option Bool
  /-- Abs. 2 Buchst. f: ausreichendes Verständnis allgemeiner B2B-Geschäftsbeziehungen. -/
  ausreichendesB2BVerstaendnis : Option Bool
  /-- Abs. 1 UAbs. 2: Erbringt der Mediator seine Dienste von außerhalb der EU? -/
  sitzAusserhalbEU : Bool
  /-- Abs. 1 UAbs. 2: Ist sichergestellt, dass dem gewerblichen Nutzer effektiv kein Unions- oder
      Mitgliedstaats-Rechtsschutz vorenthalten wird? -/
  rechtsschutzEffektivGesichert : Option Bool
deriving DecidableEq, Repr

/-- Erfüllt ein Mediator alle Anforderungen nach Art. 12 Abs. 1 UAbs. 2 und Abs. 2? -/
def mediatorGeeignetArt12 (m : MediatorQualifikationArt12) : Ergebnis :=
  if !m.spracheDerAGB || !m.leichtErreichbar then
    .nein
  else
    let basis :=
      konjOption m.unparteiischUndUnabhaengig
        (konjOption m.erschwinglich
          (konjOption m.unverzueglich m.ausreichendesB2BVerstaendnis))
    if m.sitzAusserhalbEU then
      optionZuErgebnis (konjOption basis m.rechtsschutzEffektivGesichert)
    else
      optionZuErgebnis basis

/-- Art. 12 Abs. 1 UAbs. 2: Ein Drittlandsmediator ohne effektive Sicherung des Unions- und
    Mitgliedstaats-Rechtsschutzes darf nicht benannt werden. -/
theorem art12_drittlandsmediator_ohne_schutz_unzulassig :
    mediatorGeeignetArt12
      { unparteiischUndUnabhaengig := some true
        erschwinglich := some true
        spracheDerAGB := true
        leichtErreichbar := true
        unverzueglich := some true
        ausreichendesB2BVerstaendnis := some true
        sitzAusserhalbEU := true
        rechtsschutzEffektivGesichert := some false } = .nein := rfl

/-- Lesarten zur Missbrauchsausnahme in ErwG 42 im Verhältnis zum Wortlaut von Art. 12 Abs. 3. -/
inductive LesartArt12Missbrauch where
  /-- Strenger Wortlaut von Art. 12 Abs. 3: Treu-und-Glauben-Pflicht ohne kodifizierte
      Ablehnungsausnahme im Normtext. -/
  | wortlautOhneAusnahme
  /-- ErwG 42: Keine Einlassungspflicht bei früherer vom Mediator festgestellter Bösgläubigkeit
      in derselben Streitsache oder mehrfach gescheiterten Mediationsversuchen. -/
  | erwg42MissbrauchsAusnahme
deriving DecidableEq, Repr

/-- Auslegungslesarten zur Reichweite der KMU-Ausnahme in Art. 12 Abs. 7 („Die in Absatz 1 genannte
    Verpflichtung gilt nicht für … kleine Unternehmen“) im Zusammenspiel mit Art. 12 Abs. 3
    („gemäß diesem Artikel“), Abs. 4 (Kostenanteil) und Abs. 6 (Auskunftspflicht). -/
inductive LesartArt12Abs7Kmu where
  /-- Enger Wortlaut von Art. 12 Abs. 7: Befreit kleine Unternehmen ausschließlich von der
      AGB-Benennungspflicht nach Abs. 1; bei tatsächlich eingeleiteter Mediation oder gestelltem
      Auskunftsersuchen gelten Abs. 3, 4 und 6 fort. -/
  | wortlautNurAbs1
  /-- Systematisch-akzessorische Lesart zu „gemäß diesem Artikel“ (Abs. 3) / „der Mediation“
      (Abs. 4, 6): Mangels Benennungspflicht nach Abs. 1 findet eine freiwillige Mediation kleiner
      Unternehmen nicht „gemäß Artikel 12“ statt, sodass auch Abs. 3, 4 und 6 entfallen
      (Parallele zu Art. 11 Abs. 5). -/
  | systematischGesamterArt12Ausgenommen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung von Art. 12 Abs. 1, 3, 4, 6 und 7. -/
structure MediationFallArt12 where
  adressat : P2BAdressat
  kmuStatus : KmuKennzahlen
  /-- Anzahl in den AGB benannter, Art.-12-Abs.-2-konformer Mediatoren (`≥ 2` nach Abs. 1). -/
  anzahlBenannteMediatoren : Nat
  /-- Findet tatsächlich eine Mediation statt oder liegt ein Mediationsersuchen vor? -/
  mediationAktivOderErsucht : Bool
  /-- ErwG 42: Liegt ein früherer bösgläubiger oder mehrfach gescheiterter Mediationsversuch
      desselben gewerblichen Nutzers mit Sachbezug vor? -/
  fruehererMissbrauchOderMehrfachGescheitert : Bool
  /-- Abs. 3: Beteiligt sich der Anbieter nach Treu und Glauben? -/
  beteiligungTreuUndGlauben : Option Bool
  /-- Abs. 4: Trägt der Anbieter einen angemessenen Anteil an den Gesamtkosten (ausgehend vom
      Vorschlag des Mediators)? -/
  angemessenerKostenanteil : Option Bool
  /-- Abs. 6: Hat ein gewerblicher Nutzer vor oder während einer Mediation ein Auskunftsersuchen
      über Funktionieren und Wirksamkeit der Mediation gestellt? -/
  auskunftsersuchenGestellt : Bool
  /-- Abs. 6: Falls ein Ersuchen gestellt wurde — wurden die Informationen bereitgestellt
      (`some true`), verweigert (`some false`) oder ist die Vollständigkeit ungeklärt (`none`)? -/
  auskunftErteilt : Option Bool
deriving DecidableEq, Repr

/-- Pflicht zur Benennung von mindestens zwei Mediatoren in den AGB (Art. 12 Abs. 1 i. V. m.
    Abs. 7): entfällt für kleine Unternehmen und für Online-Suchmaschinen. -/
def benennungspflichtArt12Abs1 (a : P2BAdressat) (k : KmuKennzahlen) : Ergebnis :=
  beschwerdesystemPflichtArt11 a k

/-- Prüft die Konformität der AGB-Benennungspflicht nach Art. 12 Abs. 1 und 7. -/
def benennungKonformArt12Abs1 (f : MediationFallArt12) : Ergebnis :=
  match benennungspflichtArt12Abs1 f.adressat f.kmuStatus with
  | .nein => .ja
  | .offen => .offen
  | .ja => if 2 ≤ f.anzahlBenannteMediatoren then .ja else .nein

/-- Prüft isoliert die Auskunftspflicht nach Art. 12 Abs. 6 („Auf Ersuchen … vor oder während einer
    Mediation“): Ohne Ersuchen besteht keine Pflicht (`.ja`, unabhängig von `auskunftErteilt`);
    wurde ein Ersuchen gestellt, entscheidet `optionZuErgebnis auskunftErteilt`. -/
def auskunftKonformArt12Abs6 (ersuchenGestellt : Bool) (auskunftErteilt : Option Bool) : Ergebnis :=
  if !ersuchenGestellt then .ja
  else optionZuErgebnis auskunftErteilt

/-- Prüft die Verfahrens-, Kosten- und Auskunftspflichten nach Art. 12 Abs. 3, 4 und 6 bei einer
    tatsächlich eingeleiteten/ersuchten Mediation oder einem (auch vorab gestellten)
    Auskunftsersuchen nach Abs. 6.
    Wichtige textliche Besonderheit (`LesartArt12Abs7Kmu`): **Art. 12 Abs. 7** nimmt nach seinem
    Wortlaut ausdrücklich nur „Die in Absatz 1 genannte Verpflichtung“ aus (`.wortlautNurAbs1`),
    während eine systematische Auslegung von „gemäß diesem Artikel“ in Abs. 3 kleine Unternehmen
    auch von Abs. 3–6 freistellt (`.systematischGesamterArt12Ausgenommen`). -/
def durchfuehrungKonformArt12Abs3_6 (lKmu : LesartArt12Abs7Kmu) (lMiss : LesartArt12Missbrauch)
    (f : MediationFallArt12) : Ergebnis :=
  if f.adressat == .onlineSuchmaschine ||
     (!f.mediationAktivOderErsucht && !f.auskunftsersuchenGestellt) then
    .ja
  else
    let auskunftOk : Ergebnis :=
      auskunftKonformArt12Abs6 f.auskunftsersuchenGestellt f.auskunftErteilt
    let verfahrenOk : Ergebnis :=
      if !f.mediationAktivOderErsucht then
        .ja
      else if lMiss == .erwg42MissbrauchsAusnahme &&
              f.fruehererMissbrauchOderMehrfachGescheitert then
        .ja
      else
        optionZuErgebnis (konjOption f.beteiligungTreuUndGlauben f.angemessenerKostenanteil)
    let kernErgebnis : Ergebnis := konjErgebnis verfahrenOk auskunftOk
    match lKmu with
    | .wortlautNurAbs1 => kernErgebnis
    | .systematischGesamterArt12Ausgenommen =>
        if kernErgebnis == .ja then
          .ja
        else
          match istKleinesUnternehmenP2B f.kmuStatus with
          | .ja => .ja
          | .nein => kernErgebnis
          | .offen => .offen

/-! ### Beidseitige Grenzwertbeweise zu `≥ 2` Mediatoren und KMU-Asymmetrie (Art. 12) -/

/-- Hilfsfall eines nicht-kleinen Online-Vermittlungsdienstes mit `n` benannten Mediatoren. -/
def standardMediationBenennung (n : Nat) : MediationFallArt12 where
  adressat := .onlineVermittlungsdienst
  kmuStatus :=
    { beschaeftigte := 80
      jahresumsatzEuro := 15_000_000
      jahresbilanzsummeEuro := 12_000_000
      verbundKonsolidiert := true
      schwellenStatusStabil := some true
      vorjahresStatus := some false }
  anzahlBenannteMediatoren := n
  mediationAktivOderErsucht := false
  fruehererMissbrauchOderMehrfachGescheitert := false
  beteiligungTreuUndGlauben := some true
  angemessenerKostenanteil := some true
  auskunftsersuchenGestellt := false
  auskunftErteilt := none

/-- Beidseitige Grenzwertbeweise zu Art. 12 Abs. 1: `0` und `1` Mediator verstoßen, `2` und `3`
    Mediatoren erfüllen die gesetzliche Mindestzahl. -/
theorem art12_abs1_mediatoren_grenzwerte :
    benennungKonformArt12Abs1 (standardMediationBenennung 0) = .nein ∧
    benennungKonformArt12Abs1 (standardMediationBenennung 1) = .nein ∧
    benennungKonformArt12Abs1 (standardMediationBenennung 2) = .ja ∧
    benennungKonformArt12Abs1 (standardMediationBenennung 3) = .ja :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Allgemeine beidseitige Schwellencharakterisierung für Art. 12 Abs. 1 (`n < 2` vs. `2 ≤ n`). -/
theorem art12_abs1_mindestens_zwei_allgemein (n : Nat) :
    (n < 2 → benennungKonformArt12Abs1 (standardMediationBenennung n) = .nein) ∧
    (2 ≤ n → benennungKonformArt12Abs1 (standardMediationBenennung n) = .ja) := by
  constructor
  · intro h
    have hge : ¬(2 ≤ n) := by omega
    simp [benennungKonformArt12Abs1, benennungspflichtArt12Abs1, beschwerdesystemPflichtArt11,
      istKleinesUnternehmenP2B, erfuelltKleinunternehmenSchwelle, standardMediationBenennung, hge]
  · intro h
    simp [benennungKonformArt12Abs1, benennungspflichtArt12Abs1, beschwerdesystemPflichtArt11,
      istKleinesUnternehmenP2B, erfuelltKleinunternehmenSchwelle, standardMediationBenennung, h]

/-- **Befund zur textlichen Asymmetrie Art. 12 Abs. 7 vs. Art. 11 Abs. 5 samt Lesarten-Divergenz
    zu „gemäß diesem Artikel“ (Art. 12 Abs. 3):**
    Ein kleines Unternehmen (20 Beschäftigte, 3 Mio. EUR Umsatz) ist nach Art. 11 Abs. 5 vom
    *gesamten* Art. 11 und nach Art. 12 Abs. 7 von der Benennungspflicht nach Art. 12 *Abs. 1*
    befreit (`benennungKonformArt12Abs1 = .ja` selbst bei 0 benannten Mediatoren). Lässt es sich
    aber auf eine Mediation ein und verweigert den angemessenen Kostenanteil (Abs. 4), divergieren
    die Lesarten zu Art. 12 Abs. 7 × Abs. 3:
    - Enger Wortlaut (`.wortlautNurAbs1`): `.nein` (Abs. 7 nimmt nur Abs. 1 aus!);
    - Systematisch (`.systematischGesamterArt12Ausgenommen`): `.ja` (keine Mediation „gemäß diesem
      Artikel“). -/
theorem art12_abs7_vs_art11_abs5_kmu_asymmetrie (lMiss : LesartArt12Missbrauch) :
    let kleinMediation : MediationFallArt12 :=
      { adressat := .onlineVermittlungsdienst
        kmuStatus :=
          { beschaeftigte := 20
            jahresumsatzEuro := 3_000_000
            jahresbilanzsummeEuro := 2_000_000
            verbundKonsolidiert := true
            schwellenStatusStabil := some true
            vorjahresStatus := some true }
        anzahlBenannteMediatoren := 0
        mediationAktivOderErsucht := true
        fruehererMissbrauchOderMehrfachGescheitert := false
        beteiligungTreuUndGlauben := some true
        angemessenerKostenanteil := some false
        auskunftsersuchenGestellt := false
        auskunftErteilt := none }
    beschwerdesystemPflichtArt11 .onlineVermittlungsdienst kleinMediation.kmuStatus = .nein ∧
    benennungKonformArt12Abs1 kleinMediation = .ja ∧
    durchfuehrungKonformArt12Abs3_6 .wortlautNurAbs1 lMiss kleinMediation = .nein ∧
    durchfuehrungKonformArt12Abs3_6 .systematischGesamterArt12Ausgenommen lMiss kleinMediation =
      .ja := by
  cases lMiss <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- Lesarten-Divergenz zu Art. 12 Abs. 3 vs. ErwG 42 bei früherem Missbrauch / mehrfach gescheiterter
    Mediation (für ein nicht-kleines Unternehmen unter beiden KMU-Lesarten identisch). -/
theorem art12_missbrauch_lesarten_divergenz (lKmu : LesartArt12Abs7Kmu) :
    let fall : MediationFallArt12 :=
      { standardMediationBenennung 2 with
        mediationAktivOderErsucht := true
        fruehererMissbrauchOderMehrfachGescheitert := true
        beteiligungTreuUndGlauben := some false
        angemessenerKostenanteil := some true
        auskunftsersuchenGestellt := false
        auskunftErteilt := none }
    durchfuehrungKonformArt12Abs3_6 lKmu .wortlautOhneAusnahme fall = .nein ∧
    durchfuehrungKonformArt12Abs3_6 lKmu .erwg42MissbrauchsAusnahme fall = .ja := by
  cases lKmu <;> exact ⟨rfl, rfl⟩

/-- Art. 12 Abs. 6 (saubere Trennung von „kein Ersuchen gestellt“ vs. „Ersuchen beantwortet /
    verweigert / ungeklärt“, auch bereits *vor* Beginn einer Mediation):
    1. Kein Ersuchen gestellt (`false`, `none`): konform (`.ja`);
    2. Ersuchen gestellt und beantwortet (`true`, `some true`): konform (`.ja`);
    3. Ersuchen vor Mediation gestellt und verweigert (`true`, `some false`): Verstoß (`.nein`);
    4. Ersuchen gestellt, Vollständigkeit ungeklärt (`true`, `none`): ehrlich `.offen`. -/
theorem art12_abs6_ersuchen_und_auskunft_getrennt
    (lKmu : LesartArt12Abs7Kmu) (lMiss : LesartArt12Missbrauch) :
    let basis := standardMediationBenennung 2
    durchfuehrungKonformArt12Abs3_6 lKmu lMiss
      { basis with auskunftsersuchenGestellt := false, auskunftErteilt := none } = .ja ∧
    durchfuehrungKonformArt12Abs3_6 lKmu lMiss
      { basis with auskunftsersuchenGestellt := true, auskunftErteilt := some true } = .ja ∧
    durchfuehrungKonformArt12Abs3_6 lKmu lMiss
      { basis with auskunftsersuchenGestellt := true, auskunftErteilt := some false } = .nein ∧
    durchfuehrungKonformArt12Abs3_6 lKmu lMiss
      { basis with auskunftsersuchenGestellt := true, auskunftErteilt := none } = .offen := by
  cases lKmu <;> cases lMiss <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- Zeitpunkt in Bezug auf ein Mediationsverfahren (Art. 12 Abs. 5). -/
inductive MediationsPhase where
  | keineMediation
  | vorMediation
  | waehrendMediation
  | nachMediation
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des gerichtlichen Rechtsschutzes nach Art. 12 Abs. 5 i. V. m. Art. 14
    Abs. 9. -/
structure GerichtsklageFallArt12Abs5 where
  /-- Betrifft die Klage eine Partei des Online-Vermittlungsdienstes (Anbieter oder gewerblicher
      Nutzer)? -/
  parteiDesVermittlungsdienstes : Bool
  /-- Stand eines etwaigen Mediationsversuchs nach Art. 12 (nach Art. 12 Abs. 5 unerheblich). -/
  mediationsPhase : MediationsPhase
  /-- Besteht die Klagebefugnis bzw. Zulässigkeit nach dem anwendbaren nationalen Prozessrecht? -/
  nachNationalemRechtZulaessig : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit einer Gerichtsklage im Verhältnis zu Art. 12 Abs. 5. -/
def gerichtsklageZulaessigArt12Abs5 (f : GerichtsklageFallArt12Abs5) : Ergebnis :=
  if !f.parteiDesVermittlungsdienstes then .nein
  else optionZuErgebnis f.nachNationalemRechtZulaessig

/-- Art. 12 Abs. 5: Ein Mediationsversuch — vor, während oder nach der Mediation — verändert die
    Zulässigkeit einer gerichtlichen Klage niemals (nicht-konstante Invarianz). -/
theorem art12_abs5_mediation_sperrt_rechtsweg_nicht (f : GerichtsklageFallArt12Abs5)
    (p : MediationsPhase) :
    gerichtsklageZulaessigArt12Abs5 { f with mediationsPhase := p } =
    gerichtsklageZulaessigArt12Abs5 f := by
  cases p <;> rfl

theorem art12_abs5_waehrend_mediation_klage_moeglich_und_nicht_automatisch :
    gerichtsklageZulaessigArt12Abs5
      { parteiDesVermittlungsdienstes := true
        mediationsPhase := .waehrendMediation
        nachNationalemRechtZulaessig := some true } = .ja ∧
    gerichtsklageZulaessigArt12Abs5
      { parteiDesVermittlungsdienstes := true
        mediationsPhase := .waehrendMediation
        nachNationalemRechtZulaessig := some false } = .nein ∧
    gerichtsklageZulaessigArt12Abs5
      { parteiDesVermittlungsdienstes := true
        mediationsPhase := .waehrendMediation
        nachNationalemRechtZulaessig := none } = .offen :=
  ⟨rfl, rfl, rfl⟩

/-! ## Art. 14: Verbandsklagebefugnis und öffentliche Stellen -/

/-- Klageziel nach Art. 14 Abs. 1. -/
inductive KlagezielArt14 where
  | beendigungOderUntersagung
  | schadensersatz
deriving DecidableEq, Repr

/-- Lesarten zur Offenlegungspflicht in Art. 14 Abs. 3 UAbs. 2 (Mitglieder & Finanzierungsquellen). -/
inductive LesartArt14Offenlegung where
  /-- Strenge Lesart: Veröffentlichung von Mitgliedern und Finanzierungsquellen ist eigenständige
      zwingende Zulässigkeitsvoraussetzung. -/
  | eigenstaendigeVoraussetzung
  /-- ErwG-44-Lesart: Offenlegung dient als Transparenz- und Beweiserleichterung zur Prüfung von
      Buchst. d („sollte den nationalen Gerichten die Beurteilung der Frage erleichtern“). -/
  | beweiserleichterung
deriving DecidableEq, Repr

/-- Profil einer repräsentativen Organisation / eines Verbands (Art. 14 Abs. 3, 5–7). -/
structure VerbandProfilArt14 where
  /-- Abs. 3 Buchst. a: nach dem Recht eines Mitgliedstaats ordnungsgemäß errichtet. -/
  ordnungsgemaessErrichtet : Bool
  /-- Abs. 3 Buchst. b: dauerhafte Verfolgung von Zielen im kollektiven Interesse der vertretenen
      gewerblichen Nutzer oder Nutzer mit Unternehmenswebsite. -/
  dauerhaftKollektivesInteresse : Bool
  /-- Abs. 3 Buchst. c: keine Gewinnerzielungsabsicht. -/
  keineGewinnerzielungsabsicht : Bool
  /-- Abs. 3 Buchst. d: Entscheidungsfindung nicht unangemessen durch Drittgeldgeber (insb.
      Plattformen/Suchmaschinen) beeinflusst. -/
  freiVonUnangemessenemDrittgeldgeberEinfluss : Option Bool
  /-- Abs. 3 UAbs. 2: alle Informationen über Mitglieder und Finanzierungsquellen veröffentlicht. -/
  mitgliederUndFinanzierungVeroeffentlicht : Bool
  /-- Abs. 5–7: im Verzeichnis der Kommission im Amtsblatt eingetragen. -/
  aufAmtsblattListe : Bool
  /-- Abs. 7: Rechtfertigt der Zweck des Klägers die Klageerhebung im konkreten Einzelfall? -/
  zweckRechtfertigtEinzelfall : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Verbandsklagebefugnis nach Art. 14 Abs. 1, 3 und 7.
    - Art. 14 Abs. 1 deckt nur Unterlassungs- und Beendigungsklagen, keinen Schadensersatz.
    - Eintragung auf der Amtsblattliste (Abs. 6–7) gilt als Nachweis der abstrakten Berechtigung,
      entbindet das Gericht aber nicht von der Einzelfallprüfung des Klägerzwecks (Abs. 7).
    - Nicht benannte Verbände bleiben direkt nach Abs. 3 klagebefugt (ErwG 45). -/
def verbandKlagebefugtArt14 (l : LesartArt14Offenlegung) (ziel : KlagezielArt14)
    (v : VerbandProfilArt14) : Ergebnis :=
  match ziel with
  | .schadensersatz => .nein
  | .beendigungOderUntersagung =>
      if v.aufAmtsblattListe then
        optionZuErgebnis v.zweckRechtfertigtEinzelfall
      else if !v.ordnungsgemaessErrichtet ||
              !v.dauerhaftKollektivesInteresse ||
              !v.keineGewinnerzielungsabsicht then
        .nein
      else if l == .eigenstaendigeVoraussetzung && !v.mitgliederUndFinanzierungVeroeffentlicht then
        .nein
      else
        optionZuErgebnis
          (konjOption v.freiVonUnangemessenemDrittgeldgeberEinfluss v.zweckRechtfertigtEinzelfall)

/-- Art. 14 Abs. 4: Berechtigung öffentlicher Stellen — alleiniger Maßstab ist die Beauftragung
    nach dem Recht des Mitgliedstaats (die Abs.-3-Kriterien gelten nicht, ErwG 44). -/
def oeffentlicheStelleKlagebefugtArt14 (ziel : KlagezielArt14)
    (nationalBeauftragt : Bool) (zweckImEinzelfall : Option Bool) : Ergebnis :=
  match ziel with
  | .schadensersatz => .nein
  | .beendigungOderUntersagung =>
      if !nationalBeauftragt then .nein
      else optionZuErgebnis zweckImEinzelfall

/-- Hilfsprofil eines vollständig qualifizierten, nicht vorab gelisteten Verbands. -/
def musterVerband : VerbandProfilArt14 where
  ordnungsgemaessErrichtet := true
  dauerhaftKollektivesInteresse := true
  keineGewinnerzielungsabsicht := true
  freiVonUnangemessenemDrittgeldgeberEinfluss := some true
  mitgliederUndFinanzierungVeroeffentlicht := true
  aufAmtsblattListe := false
  zweckRechtfertigtEinzelfall := some true

/-- Jedes einzelne der vier kumulativen Kriterien des Art. 14 Abs. 3 Buchst. a–d ist zwingend
    erforderlich; fehlt auch nur eines, besteht keine Klagebefugnis. -/
theorem art14_abs3_vier_kriterien_kumulativ (l : LesartArt14Offenlegung) :
    verbandKlagebefugtArt14 l .beendigungOderUntersagung musterVerband = .ja ∧
    verbandKlagebefugtArt14 l .beendigungOderUntersagung
      { musterVerband with ordnungsgemaessErrichtet := false } = .nein ∧
    verbandKlagebefugtArt14 l .beendigungOderUntersagung
      { musterVerband with dauerhaftKollektivesInteresse := false } = .nein ∧
    verbandKlagebefugtArt14 l .beendigungOderUntersagung
      { musterVerband with keineGewinnerzielungsabsicht := false } = .nein ∧
    verbandKlagebefugtArt14 l .beendigungOderUntersagung
      { musterVerband with freiVonUnangemessenemDrittgeldgeberEinfluss := some false } = .nein := by
  cases l <;> exact ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Lesarten-Divergenz zu Art. 14 Abs. 3 UAbs. 2: Bei fehlender Veröffentlichung der Mitglieder und
    Finanzierungsquellen trotz nachgewiesener Unabhängigkeit von Drittgeldgebern verneint
    `eigenstaendigeVoraussetzung` die Klagebefugnis, während `beweiserleichterung` sie bejaht. -/
theorem art14_offenlegung_lesarten_divergenz :
    let ohneOffenlegung : VerbandProfilArt14 :=
      { musterVerband with mitgliederUndFinanzierungVeroeffentlicht := false }
    verbandKlagebefugtArt14 .eigenstaendigeVoraussetzung
      .beendigungOderUntersagung ohneOffenlegung = .nein ∧
    verbandKlagebefugtArt14 .beweiserleichterung
      .beendigungOderUntersagung ohneOffenlegung = .ja :=
  ⟨rfl, rfl⟩

/-- Art. 14 Abs. 7: Selbst bei Eintragung auf der Amtsblattliste kann das nationale Gericht die
    Klage mangels Einzelfall-Zweckdeckung abweisen. -/
theorem art14_abs7_liste_sperrt_einzelfall_zweckpruefung_nicht (l : LesartArt14Offenlegung) :
    verbandKlagebefugtArt14 l .beendigungOderUntersagung
      { musterVerband with
        aufAmtsblattListe := true
        zweckRechtfertigtEinzelfall := some false } = .nein := by
  cases l <;> rfl

/-- Art. 14 Abs. 1: Die Verbandsklage dient ausschließlich der Beendigung oder Untersagung,
    nicht dem Schadensersatz. -/
theorem art14_abs1_kein_schadensersatz (l : LesartArt14Offenlegung) (v : VerbandProfilArt14) :
    verbandKlagebefugtArt14 l .schadensersatz v = .nein := rfl

/-- Art. 14 Abs. 4: Eine national beauftragte öffentliche Stelle ist für Unterlassungsklagen
    unabhängig von den Abs.-3-Kriterien klagebefugt; ohne Auftrag oder für Schadensersatz nicht. -/
theorem art14_abs4_oeffentliche_stelle_beidseitig :
    oeffentlicheStelleKlagebefugtArt14 .beendigungOderUntersagung true (some true) = .ja ∧
    oeffentlicheStelleKlagebefugtArt14 .beendigungOderUntersagung false (some true) = .nein ∧
    oeffentlicheStelleKlagebefugtArt14 .schadensersatz true (some true) = .nein :=
  ⟨rfl, rfl, rfl⟩

/-! ## Art. 15 und Art. 19: Durchsetzung (ohne Bußgeldzwang) und Geltungsbeginn 12. 7. 2020 -/

/-- Veröffentlichung im Amtsblatt (ABl. L 186/57): 11. Juli 2019. -/
def p2bVeroeffentlichung : DatumZahl := 20190711

/-- Inkrafttreten nach Art. 19 Abs. 1 (20. Tag nach Veröffentlichung): 31. Juli 2019. -/
def p2bInkrafttreten : DatumZahl := 20190731

/-- Unmittelbarer Geltungsbeginn nach Art. 19 Abs. 2: 12. Juli 2020 (ohne Übergangsfrist für
    Altverträge). -/
def p2bGeltungsbeginn : DatumZahl := 20200712

/-- Ist die P2B-VO am Stichtag `datum` (Format JJJJMMTT) zeitlich anwendbar (Art. 19 Abs. 2)? -/
def p2bZeitlichAnwendbar (datum : DatumZahl) : Bool :=
  p2bGeltungsbeginn ≤ datum

/-- Beidseitige Grenzwertbeweise zum Geltungsbeginn (Art. 19 Abs. 2):
    11. 7. 2020 noch nicht anwendbar, 12. 7. 2020 und 13. 7. 2020 anwendbar; zwischen Inkrafttreten
    (31. 7. 2019) und Geltungsbeginn (12. 7. 2020) liegt eine knapp einjährige Vorlaufphase. -/
theorem art19_geltungsbeginn_grenzwerte :
    p2bZeitlichAnwendbar 20200711 = false ∧
    p2bZeitlichAnwendbar 20200712 = true ∧
    p2bZeitlichAnwendbar 20200713 = true ∧
    p2bInkrafttreten < p2bGeltungsbeginn ∧
    p2bZeitlichAnwendbar p2bInkrafttreten = false :=
  ⟨rfl, rfl, rfl, by decide, rfl⟩

/-- Allgemeine beidseitige Schwellencharakterisierung des Geltungsbeginns nach Art. 19 Abs. 2. -/
theorem art19_geltungsbeginn_allgemein (d : DatumZahl) :
    (d < p2bGeltungsbeginn → p2bZeitlichAnwendbar d = false) ∧
    (p2bGeltungsbeginn ≤ d → p2bZeitlichAnwendbar d = true) := by
  constructor
  · intro h
    have hge : ¬(p2bGeltungsbeginn ≤ d) := Nat.not_le.mpr h
    simp [p2bZeitlichAnwendbar, hge]
  · intro h
    simp [p2bZeitlichAnwendbar, h]

/-- Ausgestaltung der mitgliedstaatlichen Durchsetzung nach Art. 15 i. V. m. ErwG 46. -/
structure DurchsetzungAusgestaltungArt15 where
  /-- Wurde eine neue nationale Durchsetzungsbehörde eingerichtet? (Nach ErwG 46 nicht zwingend.) -/
  neueBehoerdeEingerichtet : Bool
  /-- Ist eine Durchsetzung von Amts wegen (*ex officio*) vorgesehen? (Nach ErwG 46 nicht zwingend.) -/
  durchsetzungVonAmtsWegen : Bool
  /-- Sind Geldbußen vorgesehen? (Nach ErwG 46 nicht zwingend.) -/
  geldbussenVorgesehen : Bool
  /-- Art. 15 Abs. 2: Sind die vorgesehenen Maßnahmen (etwa Zivilgerichts- und Verbandsklagen)
      wirksam, verhältnismäßig und abschreckend (Wertung)? -/
  massnahmenWirksamVerhaeltnismaessigAbschreckend : Option Bool
deriving DecidableEq, Repr

/-- Genügt die nationale Durchsetzungsarchitektur den unionsrechtlichen Vorgaben des Art. 15
    i. V. m. ErwG 46?
    Anders als DMA (Art. 30: bis 10 % / 20 % Weltumsatz) und DSA (Art. 52/74: bis 6 % Weltumsatz,
    zwingender Koordinator für digitale Dienste) erzwingt Art. 15 P2B-VO weder eine neue Behörde
    noch *ex officio*-Aufsicht noch Geldbußen. -/
def durchsetzungKonformArt15 (d : DurchsetzungAusgestaltungArt15) : Ergebnis :=
  optionZuErgebnis d.massnahmenWirksamVerhaeltnismaessigAbschreckend

/-- Befund Art. 15 i. V. m. ErwG 46: Eine rein zivilgerichtliche Durchsetzung ohne neue Behörde,
    ohne *ex officio*-Aufsicht und ohne Geldbußen ist mit Art. 15 vereinbar, sofern die Maßnahmen
    wirksam, verhältnismäßig und abschreckend sind — die drei Strukturmerkmale sind im Unionsrecht
    der P2B-VO freigestellt. -/
theorem art15_erwg46_ohne_behoerde_und_bussgeld_zulaessig (d : DurchsetzungAusgestaltungArt15)
    (beh exOff buss : Bool) :
    durchsetzungKonformArt15
      { d with
        neueBehoerdeEingerichtet := beh
        durchsetzungVonAmtsWegen := exOff
        geldbussenVorgesehen := buss } =
    durchsetzungKonformArt15 d := rfl

theorem art15_rein_zivilgerichtlich_konform_und_gegenbeispiel :
    durchsetzungKonformArt15
      { neueBehoerdeEingerichtet := false
        durchsetzungVonAmtsWegen := false
        geldbussenVorgesehen := false
        massnahmenWirksamVerhaeltnismaessigAbschreckend := some true } = .ja ∧
    durchsetzungKonformArt15
      { neueBehoerdeEingerichtet := true
        durchsetzungVonAmtsWegen := true
        geldbussenVorgesehen := true
        massnahmenWirksamVerhaeltnismaessigAbschreckend := some false } = .nein ∧
    durchsetzungKonformArt15
      { neueBehoerdeEingerichtet := false
        durchsetzungVonAmtsWegen := false
        geldbussenVorgesehen := false
        massnahmenWirksamVerhaeltnismaessigAbschreckend := none } = .offen :=
  ⟨rfl, rfl, rfl⟩

end EuLawLean.P2B
