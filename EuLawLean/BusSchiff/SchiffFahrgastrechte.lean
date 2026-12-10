import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Fahrgastrechte im See- und Binnenschiffsverkehr (VO (EU) Nr. 1177/2010)

Fassung: Amtsblatt der EU L 334 vom 17. 12. 2010, S. 1 (`32010R1177`).
Unmittelbare Geltung als Verordnung ab dem 18. Dezember 2012 (Art. 31).

Modelliert:
* Art. 31: Anwendungsbeginn am 18. Dezember 2012 (`20121218`) und unmittelbare Geltung.
* Art. 2 Abs. 1–2, 4 und Art. 3 Buchst. e, f, j, k, t: Geltungsbereich für Personenverkehrsdienste
  (mit Einschiffung in einem Mitgliedstaat oder Ausschiffung in einem Mitgliedstaat durch einen
  Beförderer aus der Union) und Kreuzfahrten (> 2 Übernachtungen an Bord, Einschiffung in einem
  Mitgliedstaat; ohne Art. 16 Abs. 2, Art. 18, Art. 19, Art. 20 Abs. 1 und 4), alle Ausschlüsse
  nach Art. 2 Abs. 2 (≤ 12 Fahrgäste, ≤ 3 Besatzungsmitglieder, < 500 m einfache Fahrt, Ausflugs-
  und Besichtigungsfahrten ohne Kreuzfahrtcharakter, Schiffe ohne Maschinenantrieb sowie vor 1965
  entworfene historische Fahrgastschiffe ≤ 36 Fahrgäste — mit zwei Lesarten zum Bezug der
  36-Fahrgast-Grenze), offene Einordnung bei Freizeitfahrten mit Unterbringung bis zu zwei
  Übernachtungen sowie die mitgliedstaatliche Ausnahme nach Art. 2 Abs. 4.
* Art. 4 Abs. 2 und Art. 6: Diskriminierungsverbot bei Beförderungsbedingungen und Tarifen
  (unbeschadet Sozialtarife) sowie Unabdingbarkeit (Ausschluss der Rechts- und
  Verpflichtungsbeschränkung).
* Art. 8 Abs. 5, Art. 11 Abs. 1 Buchst. a–b, Abs. 4 und Art. 13 Abs. 1 (Art. 7 Abs. 1–2 nur
  zitiert): Schriftliche Gründe binnen fünf Arbeitstagen, Voraussetzungen der Hilfeleistung
  (48-Stunden-Voranmeldung vorbehaltlich kürzerer Vereinbarung; Einfinden höchstens 60 Minuten vor
  veröffentlichter Einschiffungszeit bzw. mangels Angabe spätestens 60 Minuten vor fahrplanmäßiger
  Abfahrtszeit; Bemühenspflicht ohne Meldung) sowie die Schwelle von mehr als 100 000 gewerblichen
  Fahrgastbewegungen für Qualitätsstandards.
* Art. 16 Abs. 1: Informationspflicht bei Annullierung oder Abfahrtsverspätung (unbedingt bei
  Abfahrt von Hafenterminals; „wenn möglich“ bei Abfahrt von Häfen → `.offen` mangels Klärung)
  und 30-Minuten-Informationsfrist (für Personenverkehrsdienste und Kreuzfahrten).
* Art. 17 Abs. 1–2 und Art. 20 Abs. 1–3: Kostenlose Hilfeleistung für Fahrgäste **in
  Hafenterminals** bei Annullierung oder Abfahrtsverspätung von mehr als 90 Minuten (Verpflegung
  nach Abs. 1; Unterbringung an Bord oder an Land bis 80 EUR je Fahrgast und Nacht für höchstens
  drei Nächte nach Abs. 2, sofern praktisch durchführbar); Ausnahmen bei offenem Reisedatum
  (Abs. 1), vorheriger Information oder Fahrgastverschulden (Abs. 2) sowie die eng auf
  sicherheitsbeeinträchtigende Wetterbedingungen begrenzte Befreiung von der Unterbringungspflicht
  nach Art. 20 Abs. 3 (nicht bei bloßen sonstigen außergewöhnlichen Umständen).
* Art. 18 Abs. 1–3 und Art. 20 Abs. 1: Wahlrecht zwischen anderweitiger Beförderung und
  Fahrpreiserstattung binnen sieben Tagen bei Annullierung oder Abfahrtsverspätung von mehr als
  90 Minuten ab Hafenterminal (Abs. 1) oder Hafen (Abs. 2; nur Personenverkehrsdienste, nicht
  Kreuzfahrten).
* Art. 19 Abs. 1–6 und Art. 20 Abs. 1, 2, 4: Verspätungsentschädigung bei verspäteter Ankunft
  am Endziel (nur Personenverkehrsdienste): 25 % ab 1 h (≤ 4 h), 2 h (> 4 bis 8 h), 3 h (> 8 bis
  24 h) bzw. 6 h (> 24 h) und 50 % bei mehr als dem Doppelten dieser Zeiten (> 2 h / > 4 h /
  > 6 h / > 12 h), Verweisung auf Entschädigungsbedingungen des Beförderers bei Zeitfahrkarten
  (Abs. 2 → `.offen`), tatsächlich entrichteter Fahrpreis bzw. halber Fahrpreis als Grundlage bei
  Hin- und Rückfahrt (Abs. 3–4), einmonatige Zahlungsfrist und Geldzahlungsanspruch auf Verlangen
  (Abs. 5), höchstens 6 EUR (600 Cent) Mindestbetrag und Verbot der Kürzung um Transaktionskosten
  (Abs. 6) sowie Befreiung bei nachgewiesenen sicherheitsbeeinträchtigenden Wetterbedingungen oder
  unvermeidbaren außergewöhnlichen Umständen (Art. 20 Abs. 4).
* Art. 24 Abs. 2: Beschwerdefristen (Einreichung binnen zwei Monaten, Zwischenbescheid binnen
  eines Monats, endgültige Beantwortung binnen zwei Monaten).

Nicht modelliert:
* Befristete zweijährige Ausnahme ab 18. Dezember 2012 für inländische Seeschiffe unter 300 BRZ
  (Art. 2 Abs. 3, zeitlich ausgelaufen) sowie die Auslegungsregel zu technischen Anforderungen
  (Art. 2 Abs. 5).
* Zurechnung anderer ausführender Parteien (Art. 5), Beförderungsanspruch und Aufpreisverbot
  (Art. 7 Abs. 1–2, nur zitiert), Ausnahmen vom Beförderungsanspruch und Einzelheiten zu
  Begleitpersonen (Art. 8 Abs. 1–4), Zugangsbedingungen, Anlaufstellen, Begleithunde, Unterweisung
  und Entschädigung für Mobilitätshilfen samt Verhältnis zu VO (EG) Nr. 392/2009 (Art. 9–10,
  Art. 11 Abs. 2–3, 5, Art. 12, 14–15) sowie die Anhänge I bis IV.
* Anschlussinformationen (Art. 16 Abs. 2), konkrete Entschädigungsbedingungen einzelner Beförderer
  für Zeitfahrkarten (Art. 19 Abs. 2) und weitergehende Ansprüche nach nationalem Recht oder
  Pauschalreiserecht (Art. 21; Hinweis: Verweise auf RL 90/314/EWG in Art. 3 Buchst. q und Art. 21
  gelten nach Art. 29 RL (EU) 2015/2302 als Verweise auf die Pauschalreiserichtlinie (EU)
  2015/2302).
* Allgemeine Reiseinformationen, Unterrichtung über Fahrgastrechte, nationale Durchsetzungsstellen,
  Berichterstattung, Zusammenarbeit und Sanktionen (Art. 22–23, 25–30).
-/

namespace EuLawLean.BusSchiff.Schiff

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20121218` für den 18. Dezember 2012). -/
abbrev DatumZahl := Nat

/-- Verordnung (EU) Nr. 1177/2010 über die Fahrgastrechte im See- und Binnenschiffsverkehr. -/
def schiffFahrgastrechteVO : Rechtsakt where
  celex := "32010R1177"
  kurz := "Schiff-Fahrgastrechte-VO"
  titel := "Verordnung (EU) Nr. 1177/2010 über die Fahrgastrechte im See- und Binnenschiffsverkehr"
  fassung := "Amtsblatt L 334 vom 17. 12. 2010"

-- Amtliche Zitate aus sources/extracts/32010R1177.txt --

def art2_1 : Zitat := zitat "32010R1177" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für Fahrgäste, die a) mit Personenverkehrsdiensten reisen, bei denen der \
  Einschiffungshafen im Hoheitsgebiet eines Mitgliedstaats liegt; b) mit Personenverkehrsdiensten \
  reisen, bei denen der Einschiffungshafen nicht im Hoheitsgebiet eines Mitgliedstaats liegt und \
  der Ausschiffungshafen im Hoheitsgebiet eines Mitgliedstaats liegt, sofern der Verkehrsdienst \
  von einem Beförderer aus der Union gemäß der Definition des Artikels 3 Buchstabe e erbracht \
  wird; c) an einer Kreuzfahrt teilnehmen, bei der der Einschiffungshafen im Hoheitsgebiet eines \
  Mitgliedstaats liegt. Für diese Fahrgäste gelten jedoch nicht Artikel 16 Absatz 2, die Artikel \
  18 und 19 sowie Artikel 20 Absätze 1 und 4."

def art2_2 : Zitat := zitat "32010R1177" "Art. 2 Abs. 2"
  "Diese Verordnung gilt nicht für Fahrgäste, die a) mit Schiffen reisen, die für die Beförderung \
  von maximal zwölf Fahrgästen zugelassen sind, b) mit Schiffen reisen, deren für den \
  Schiffsbetrieb verantwortliche Besatzung aus höchstens drei Personen besteht oder die im \
  Personenverkehr eine Gesamtstrecke von weniger als 500 m (einfache Fahrt) zurücklegen, c) an \
  Ausflugs- und Besichtigungsfahrten teilnehmen, bei denen es sich nicht um Kreuzfahrten handelt, \
  oder d) mit Schiffen ohne Maschinenantrieb oder mit vor 1965 entworfenen und hauptsächlich mit \
  den Originalwerkstoffen gebauten historischen Fahrgastschiffen im Original oder als \
  Einzelnachbildung reisen, die für die Beförderung von maximal 36 Fahrgästen zugelassen sind."

def art2_4 : Zitat := zitat "32010R1177" "Art. 2 Abs. 4"
  "Die Mitgliedstaaten können Personenverkehrsdienste, die im Rahmen gemeinwirtschaftlicher \
  Verpflichtungen, öffentlicher Dienstleistungsverträge oder integrierter Verkehrsdienste \
  erbracht werden, von der Anwendung dieser Verordnung ausnehmen, sofern die Fahrgastrechte nach \
  dieser Verordnung durch einzelstaatliche Rechtsvorschriften vergleichbar gewährleistet sind."

def art3_e : Zitat := zitat "32010R1177" "Art. 3 Buchst. e"
  "„Beförderer aus der Union“ einen Beförderer, der im Hoheitsgebiet eines Mitgliedstaats \
  niedergelassen ist oder Beförderungen im Rahmen von Personenverkehrsdiensten in das oder aus \
  dem Hoheitsgebiet eines Mitgliedstaats anbietet;"

def art3_f : Zitat := zitat "32010R1177" "Art. 3 Buchst. f"
  "„Personenverkehrsdienst“ einen gewerblichen Verkehrsdienst zur Personenbeförderung auf See \
  oder Binnenwasserstraßen nach einem veröffentlichten Fahrplan;"

def art3_j : Zitat := zitat "32010R1177" "Art. 3 Buchst. j"
  "„Hafen“ einen Ort oder ein geografisches Gebiet, der/das so angelegt und eingerichtet ist, \
  dass er/es Schiffe aufnehmen kann, die für das regelmäßige Ein- oder Ausschiffen von Fahrgästen \
  genutzt werden können;"

def art3_k : Zitat := zitat "32010R1177" "Art. 3 Buchst. k"
  "„Hafenterminal“ einen durch einen Beförderer oder Terminalbetreiber besetzten Terminal \
  innerhalb eines Hafens mit Einrichtungen, wie z. B. Abfertigungs- und Ticketschaltern oder \
  Wartebereichen, und Personal für das Ein- oder Ausschiffen von Fahrgästen, die mit einem \
  Personenverkehrsdienst reisen oder eine Kreuzfahrt unternehmen;"

def art3_t : Zitat := zitat "32010R1177" "Art. 3 Buchst. t"
  "„Kreuzfahrt“ einen Verkehrsdienst auf See oder Binnenwasserstraßen, der ausschließlich \
  Vergnügungs- oder Freizeitzwecken dient, Unterbringung und andere Zusatzleistungen umfasst und \
  einen Aufenthalt von mehr als zwei Übernachtungen an Bord beinhaltet;"

def art4_2 : Zitat := zitat "32010R1177" "Art. 4 Abs. 2"
  "Unbeschadet von Sozialtarifen werden die von Beförderern oder Fahrscheinverkäufern angewandten \
  Vertragsbedingungen und Tarife der Allgemeinheit ohne jegliche unmittelbare oder mittelbare \
  Diskriminierung aufgrund der Staatsangehörigkeit des Endkunden oder des Ortes der Niederlassung \
  des Beförderers oder Fahrscheinverkäufers in der Union angeboten."

def art6 : Zitat := zitat "32010R1177" "Art. 6"
  "Die Rechte und Verpflichtungen gemäß dieser Verordnung dürfen nicht aufgehoben oder \
  eingeschränkt werden, insbesondere nicht durch abweichende oder einschränkende Bestimmungen im \
  Beförderungsvertrag."

def art7_1 : Zitat := zitat "32010R1177" "Art. 7 Abs. 1"
  "Beförderer, Reisevermittler sowie Reiseveranstalter dürfen sich nicht aufgrund der Behinderung \
  oder der eingeschränkten Mobilität von Personen als solcher weigern, eine Buchung vorzunehmen, \
  einen Fahrschein auszustellen oder auf sonstige Weise zur Verfügung zu stellen oder die Personen \
  an Bord des Schiffes zu nehmen."

def art7_2 : Zitat := zitat "32010R1177" "Art. 7 Abs. 2"
  "Buchungen und Fahrscheine werden für behinderte Menschen und Personen mit eingeschränkter \
  Mobilität ohne Aufpreis zu denselben Bedingungen angeboten, wie sie für alle anderen Fahrgäste \
  gelten."

def art8_5 : Zitat := zitat "32010R1177" "Art. 8 Abs. 5"
  "Auf Antrag müssen diese Gründe dem behinderten Menschen oder der Person mit eingeschränkter \
  Mobilität spätestens fünf Arbeitstage nach der Beantragung schriftlich mitgeteilt werden."

def art11_1 : Zitat := zitat "32010R1177" "Art. 11 Abs. 1 Buchst. a und b"
  "der Hilfsbedarf einer Person in jeder verfügbaren Form, einschließlich auf elektronischem Wege \
  oder per SMS, dem Beförderer oder Terminalbetreiber spätestens 48 Stunden vor dem Zeitpunkt, zu \
  dem die Hilfeleistung benötigt wird, gemeldet wird, es sei denn, eine kürzere Frist wird \
  zwischen dem Fahrgast und dem Beförderer oder Terminalbetreiber vereinbart, und b) der \
  behinderte Mensch oder die Person mit eingeschränkter Mobilität sich wie folgt in dem/der in \
  Artikel 12 Absatz 3 genannten Hafen oder ausgewiesenen Anlaufstelle einfindet: i) zu einem vom \
  Beförderer schriftlich angegebenen Zeitpunkt, der höchstens 60 Minuten vor der veröffentlichten \
  Einschiffungszeit liegt, oder ii) falls keine Einschiffungszeit angegeben wurde, spätestens \
  60 Minuten vor der fahrplanmäßigen Abfahrtszeit, es sei denn, eine kürzere Frist wird zwischen \
  dem Fahrgast und dem Beförderer oder Terminalbetreiber vereinbart."

def art11_4 : Zitat := zitat "32010R1177" "Art. 11 Abs. 4"
  "Ist keine Meldung gemäß Absatz 1 Buchstabe a und Absatz 2 erfolgt, so unternehmen die \
  Beförderer und Terminalbetreiber dennoch alle zumutbaren Anstrengungen, um zu gewährleisten, \
  dass die Hilfeleistung derart erfolgt, dass behinderte Menschen oder Personen mit \
  eingeschränkter Mobilität einschiffen, ausschiffen und mit dem Schiff reisen können."

def art13_1 : Zitat := zitat "32010R1177" "Art. 13 Abs. 1"
  "In Zusammenarbeit mit Interessenverbänden von behinderten Menschen und von Personen mit \
  eingeschränkter Mobilität legen Terminalbetreiber und Beförderer, die Hafenterminals oder \
  Personenverkehrsdienste mit insgesamt mehr als 100 000 gewerblichen Fahrgastbewegungen im \
  vorangegangenen Kalenderjahr betreiben, innerhalb ihres jeweiligen Zuständigkeitsbereichs \
  Qualitätsstandards für die Hilfeleistung gemäß den Anhängen II und III fest und ermitteln — \
  gegebenenfalls über ihre Organisationen — den zur Einhaltung dieser Standards notwendigen \
  Ressourcenaufwand."

def art16_1 : Zitat := zitat "32010R1177" "Art. 16 Abs. 1"
  "Bei Annullierung oder Verspätung einer Abfahrt eines Personenverkehrsdienstes oder einer \
  Kreuzfahrt informiert der Beförderer oder gegebenenfalls der Terminalbetreiber die Fahrgäste, \
  die von Hafenterminals abfahren, oder, wenn möglich, Fahrgäste, die von Häfen abfahren, so rasch \
  wie möglich, jedoch spätestens 30 Minuten nach der fahrplanmäßigen Abfahrtszeit, über die Lage \
  und, sobald diese Informationen vorliegen, über die voraussichtliche Abfahrtszeit und die \
  voraussichtliche Ankunftszeit."

def art17_1 : Zitat := zitat "32010R1177" "Art. 17 Abs. 1"
  "Muss ein Beförderer vernünftigerweise davon ausgehen, dass die Abfahrt eines \
  Personenverkehrsdienstes oder einer Kreuzfahrt annulliert wird oder sich um mehr als 90 Minuten \
  über die fahrplanmäßige Abfahrtszeit hinaus verzögert, so sind den Fahrgästen in Hafenterminals \
  kostenlos Imbisse, Mahlzeiten oder Erfrischungen in angemessenem Verhältnis zur Wartezeit \
  anzubieten, sofern diese verfügbar oder in zumutbarer Weise zu beschaffen sind."

def art17_2 : Zitat := zitat "32010R1177" "Art. 17 Abs. 2"
  "Bei Annullierung oder Verspätung einer Abfahrt, die einen Aufenthalt von einer oder mehreren \
  Nächten oder eine Verlängerung des von den Fahrgästen geplanten Aufenthalts notwendig machen, \
  bietet der Beförderer, sofern dies praktisch durchführbar ist, den Fahrgästen in Hafenterminals \
  zusätzlich zu den Imbissen, Mahlzeiten oder Erfrischungen gemäß Absatz 1 kostenlos eine \
  angemessene Unterbringung an Bord oder an Land sowie die Beförderung zwischen dem Hafenterminal \
  und der Unterkunft an. Der Beförderer kann die Gesamtkosten der Unterbringung an Land — ohne die \
  Kosten der Beförderung zwischen dem Hafenterminal und der Unterkunft — auf 80 EUR je Fahrgast \
  und Nacht für höchstens drei Nächte beschränken."

def art18_1 : Zitat := zitat "32010R1177" "Art. 18 Abs. 1"
  "Muss ein Beförderer vernünftigerweise davon ausgehen, dass die Abfahrt eines \
  Personenverkehrsdienstes von einem Hafenterminal annulliert wird oder sich um mehr als \
  90 Minuten verzögert, so bietet er den Fahrgästen unverzüglich Folgendes zur Auswahl:"

def art18_1_a : Zitat := zitat "32010R1177" "Art. 18 Abs. 1 Buchst. a"
  "zum frühestmöglichen Zeitpunkt und ohne Aufpreis anderweitige Beförderung zum im \
  Beförderungsvertrag festgelegten Endziel unter vergleichbaren Bedingungen;"

def art18_1_b : Zitat := zitat "32010R1177" "Art. 18 Abs. 1 Buchst. b"
  "Erstattung des Fahrpreises und gegebenenfalls zum frühestmöglichen Zeitpunkt kostenlose \
  Rückfahrt zum im Beförderungsvertrag festgelegten Abfahrtsort."

def art18_2 : Zitat := zitat "32010R1177" "Art. 18 Abs. 2"
  "Wird die Abfahrt eines Personenverkehrsdienstes von einem Hafen annulliert oder verzögert sie \
  sich um mehr als 90 Minuten, so haben die Fahrgäste Anspruch auf eine solche anderweitige \
  Beförderung oder Erstattung des Fahrpreises durch den Beförderer."

def art18_3 : Zitat := zitat "32010R1177" "Art. 18 Abs. 3"
  "Die in Absatz 1 Buchstabe b und Absatz 2 vorgesehene Erstattung des vollen Fahrpreises in der \
  entrichteten Höhe für den Teil oder die Teile der Fahrt, die nicht durchgeführt wurden, sowie \
  für bereits durchgeführte Teile, falls die Fahrt im Hinblick auf die ursprünglichen Reisepläne \
  des Fahrgastes zwecklos geworden ist, erfolgt binnen sieben Tagen durch Barzahlung, \
  elektronische Überweisung, Gutschrift oder Scheck. Mit Zustimmung des Fahrgasts kann die \
  Erstattung des vollen Fahrpreises auch in Form von Gutscheinen und/oder anderen Dienstleistungen \
  erfolgen, deren Wert der Höhe des entrichteten Preises entspricht, sofern deren Bedingungen, \
  insbesondere bezüglich des Gültigkeitszeitraums und des Zielorts, flexibel sind."

def art19_1 : Zitat := zitat "32010R1177" "Art. 19 Abs. 1"
  "Fahrgäste haben bei einer verspäteten Ankunft am Endziel gemäß dem Beförderungsvertrag Anspruch \
  auf Entschädigung durch den Beförderer, ohne das Recht auf Beförderung zu verlieren. Die \
  Entschädigung beträgt mindestens 25 % des Fahrpreises bei einer Verspätung von mindestens a) \
  einer Stunde bei einer planmäßigen Fahrtdauer von bis zu vier Stunden, b) zwei Stunden bei einer \
  planmäßigen Fahrtdauer von mehr als vier bis zu acht Stunden, c) drei Stunden bei einer \
  planmäßigen Fahrtdauer von mehr als acht bis zu 24 Stunden oder d) sechs Stunden bei einer \
  planmäßigen Fahrtdauer von mehr als 24 Stunden. Beträgt die Verspätung mehr als das Doppelte der \
  in den Buchstaben a bis d angegebenen Zeiten, so beträgt die Entschädigung 50 % des Fahrpreises."

def art19_2 : Zitat := zitat "32010R1177" "Art. 19 Abs. 2"
  "Fahrgäste, die eine Zeitfahrkarte besitzen und denen während der Gültigkeitsdauer ihrer \
  Zeitfahrkarte wiederholt Verspätungen bei der Ankunft widerfahren, können eine angemessene \
  Entschädigung gemäß den Entschädigungsbedingungen des Beförderers verlangen. In den \
  Entschädigungsbedingungen werden die Kriterien zur Bestimmung der Verspätung bei der Ankunft \
  und für die Berechnung der Entschädigung festgelegt."

def art19_3 : Zitat := zitat "32010R1177" "Art. 19 Abs. 3"
  "Die Entschädigung wird im Verhältnis zu dem Preis berechnet, den der Fahrgast für den \
  verspäteten Personenverkehrsdienst tatsächlich entrichtet hat."

def art19_4 : Zitat := zitat "32010R1177" "Art. 19 Abs. 4"
  "Handelt es sich bei der Beförderung um eine Hin- und Rückfahrt, so wird die Entschädigung für \
  eine entweder auf der Hin- oder auf der Rückfahrt aufgetretene Verspätung bei der Ankunft auf \
  der Grundlage des halben Fahrpreises für diesen Personenverkehrsdienst berechnet."

def art19_5 : Zitat := zitat "32010R1177" "Art. 19 Abs. 5"
  "Die Zahlung der Entschädigung muss innerhalb eines Monats nach Einreichung des Antrags auf \
  Entschädigung erfolgen. Die Entschädigung kann in Form von Gutscheinen und/oder anderen \
  Leistungen erfolgen, sofern deren Bedingungen, insbesondere bezüglich des Gültigkeitszeitraums \
  und des Zielorts, flexibel sind. Auf Verlangen des Fahrgastes erfolgt die Entschädigung in Form \
  eines Geldbetrags."

def art19_6 : Zitat := zitat "32010R1177" "Art. 19 Abs. 6"
  "Der Entschädigungsbetrag darf nicht um Kosten der Finanztransaktion wie Gebühren, Telefonkosten \
  oder Porti gekürzt werden. Die Beförderer dürfen Mindestbeträge festlegen, unterhalb deren keine \
  Entschädigungszahlungen vorgenommen werden. Dieser Mindestbetrag darf höchstens 6 EUR betragen."

def art20_1 : Zitat := zitat "32010R1177" "Art. 20 Abs. 1"
  "Die Artikel 17, 18 und 19 gelten nicht für Fahrgäste mit Fahrscheinen mit offenen Reisedaten, \
  solange keine Abfahrtszeit festgelegt ist, mit Ausnahme von Fahrgästen, die eine Zeitfahrkarte \
  besitzen."

def art20_2 : Zitat := zitat "32010R1177" "Art. 20 Abs. 2"
  "Die Artikel 17 und 19 kommen nicht zur Anwendung, wenn der Fahrgast vor dem Kauf des \
  Fahrscheins über die Annullierung oder Verspätung informiert wird oder wenn die Annullierung \
  oder Verspätung auf das Verschulden des Fahrgasts zurückgeht."

def art20_3 : Zitat := zitat "32010R1177" "Art. 20 Abs. 3"
  "Artikel 17 Absatz 2 kommt nicht zur Anwendung, wenn der Beförderer nachweist, dass die \
  Annullierung oder Verspätung durch Wetterbedingungen, die den sicheren Betrieb des Schiffes \
  beeinträchtigen, verursacht wurde."

def art20_4 : Zitat := zitat "32010R1177" "Art. 20 Abs. 4"
  "Artikel 19 kommt nicht zur Anwendung, wenn der Beförderer nachweist, dass die Annullierung oder \
  Verspätung durch Wetterbedingungen, die den sicheren Betrieb des Schiffes beeinträchtigen, oder \
  durch außergewöhnliche Umstände verursacht wurde, die die Erbringung des Personenverkehrsdienstes \
  behindern und die auch dann nicht hätten vermieden werden können, wenn alle zumutbaren Maßnahmen \
  getroffen worden wären."

def art24_2 : Zitat := zitat "32010R1177" "Art. 24 Abs. 2"
  "Will ein Fahrgast im Rahmen dieser Verordnung eine Beschwerde an den Beförderer oder den \
  Terminalbetreiber richten, so muss er diese innerhalb von zwei Monaten nach der tatsächlichen \
  oder geplanten Durchführung des Verkehrsdienstes einreichen. Der Beförderer oder \
  Terminalbetreiber muss dem Fahrgast innerhalb eines Monats nach Eingang der Beschwerde \
  mitteilen, ob seiner Beschwerde stattgegeben wurde, ob sie abgelehnt wurde oder ob sie noch \
  bearbeitet wird. Die Frist für die endgültige Beantwortung darf zwei Monate ab Eingang der \
  Beschwerde nicht überschreiten."

def art31 : Zitat := zitat "32010R1177" "Art. 31"
  "Sie gilt ab dem 18. Dezember 2012. Diese Verordnung ist in allen ihren Teilen verbindlich und \
  gilt unmittelbar in jedem Mitgliedstaat."

-- Konstanten und Typen --

/-- Anwendungsbeginn der VO (EU) Nr. 1177/2010 nach Art. 31 (18. Dezember 2012). -/
def anwendungsbeginn : DatumZahl := 20121218

/-- Verstrichene Frist in vollen Monaten zuzüglich weiterer Tage über die volle Monatszahl hinaus
    (z. B. `⟨1, 0⟩` = genau 1 Monat, `⟨1, 1⟩` = 1 Monat und 1 Tag).
    Vermeidet ungenaue Abrundungen auf ganze `Nat`-Monate. -/
structure VerstricheneFrist where
  /-- Zahl der vollständig verstrichenen Monate. -/
  monate : Nat
  /-- Zusätzliche Tage über die vollen Monate hinaus (`0` für die exakte Monatsgrenze). -/
  zusaetzlicheTage : Nat
deriving DecidableEq, Repr

/-- Prüft, ob eine verstrichene Frist innerhalb von `maxMonate` Monaten liegt:
    entweder weniger als `maxMonate` volle Monate oder genau `maxMonate` Monate ohne zusätzliche
    Tage (`⟨maxMonate, 0⟩`). -/
def innerhalbMonate (frist : VerstricheneFrist) (maxMonate : Nat) : Bool :=
  frist.monate < maxMonate || (frist.monate == maxMonate && frist.zusaetzlicheTage == 0)

/-- Ergebnis einer Fristprüfung, das fehlende Anwendbarkeit der Vorschrift sauber von
    Fristwahrung, Verfristung und offener Anwendbarkeit trennt. -/
inductive FristErgebnis where
  /-- Die Fristvorschrift findet auf den vorliegenden Schutzumfang keine Anwendung. -/
  | nichtAnwendbar
  /-- Frist wurde eingehalten. -/
  | fristgerecht
  /-- Frist wurde überschritten (verfristet). -/
  | verfristet
  /-- Anwendbarkeit der Vorschrift auf den Dienst ist offen. -/
  | offen
deriving DecidableEq, Repr

/-- Art der Schifffahrtsleistung nach Art. 2 Abs. 1–2 und Art. 3 Buchst. f, t. -/
inductive FahrtArt where
  /-- Gewerblicher Personenverkehrsdienst nach veröffentlichtem Fahrplan (Art. 3 Buchst. f). -/
  | personenverkehrsdienst
  /-- Freizeitdienst mit Unterbringung und Zusatzleistungen sowie der angegebenen Zahl an
      Übernachtungen an Bord (Art. 3 Buchst. t: Kreuzfahrt ab mehr als zwei Übernachtungen;
      bei höchstens zwei Übernachtungen hängt die Einordnung als Personenverkehrsdienst nach
      Art. 3 Buchst. f oder ausgeschlossene Ausflugsfahrt nach Art. 2 Abs. 2 Buchst. c von den
      Umständen ab). -/
  | freizeitMitUnterbringung (uebernachtungenAnBord : Nat)
  /-- Ausflugs- oder Besichtigungsfahrt ohne Kreuzfahrtcharakter (Art. 2 Abs. 2 Buchst. c). -/
  | ausflugsOderBesichtigungsfahrt
deriving DecidableEq, Repr

/-- Art. 3 Buchst. t: Ist ein Freizeitdienst mit Unterbringung eine „Kreuzfahrt“ (mehr als zwei
    Übernachtungen an Bord, also mindestens 3 Übernachtungen)? -/
def istKreuzfahrt (uebernachtungenAnBord : Nat) : Bool :=
  uebernachtungenAnBord > 2

/-- Technische und betriebliche Schiffsmerkmale für die Ausschlüsse nach Art. 2 Abs. 2. -/
structure SchiffMerkmale where
  /-- Zugelassene Höchstzahl an Fahrgästen (Art. 2 Abs. 2 Buchst. a und d). -/
  maxFahrgastzahl : Nat
  /-- Zahl der für den Schiffsbetrieb verantwortlichen Besatzungsmitglieder (Abs. 2 Buchst. b). -/
  besatzung : Nat
  /-- Gesamtstrecke im Personenverkehr in Metern (einfache Fahrt, Abs. 2 Buchst. b). -/
  streckeMeter : Nat
  /-- Schiff ohne Maschinenantrieb (Abs. 2 Buchst. d). -/
  ohneMaschinenantrieb : Bool
  /-- Vor 1965 entworfenes und hauptsächlich mit Originalwerkstoffen gebautes historisches
      Fahrgastschiff im Original oder als Einzelnachbildung (Abs. 2 Buchst. d). -/
  historischVor1965 : Bool
deriving DecidableEq, Repr

/-- Auslegungslesarten zu Art. 2 Abs. 2 Buchst. d hinsichtlich der 36-Fahrgast-Grenze:
    Bezieht sich der Relativsatz „die für die Beförderung von maximal 36 Fahrgästen zugelassen
    sind“ nur auf die vor 1965 entworfenen historischen Fahrgastschiffe oder auch auf Schiffe
    ohne Maschinenantrieb? -/
inductive LesartArt2Abs2d where
  /-- Grenze von 36 Fahrgästen bezieht sich nur auf historische Fahrgastschiffe; Schiffe ohne
      Maschinenantrieb sind unabhängig von der Fahrgastzahl ausgeschlossen. -/
  | nurHistorischeBis36
  /-- Grenze von 36 Fahrgästen gilt auch für Schiffe ohne Maschinenantrieb (ein Segelschiff ohne
      Maschinenantrieb für 37 Fahrgäste fällt danach nicht unter Buchst. d). -/
  | auchOhneMaschinenantriebBis36
deriving DecidableEq, Repr

/-- Prüft die Ausschlüsse nach Art. 2 Abs. 2 Buchst. a–d.
    * Buchst. c schließt nur Ausflugs- und Besichtigungsfahrten aus, die keine Kreuzfahrten sind;
      ein Freizeitdienst mit 1–2 Übernachtungen (`.freizeitMitUnterbringung n`, `n ≤ 2`) wird
      hier nicht pauschal ausgeschlossen, da bei veröffentlichtem Fahrplan ein
      Personenverkehrsdienst nach Art. 3 Buchst. f vorliegen kann. -/
def ausgeschlossenArt2Abs2 (lesart : LesartArt2Abs2d) (fahrt : FahrtArt)
    (schiff : SchiffMerkmale) : Bool :=
  let ausschlussA := schiff.maxFahrgastzahl ≤ 12
  let ausschlussB :=
    schiff.besatzung ≤ 3 ||
    (match fahrt with
     | .personenverkehrsdienst => schiff.streckeMeter < 500
     | _ => false)
  let ausschlussC :=
    match fahrt with
    | .ausflugsOderBesichtigungsfahrt => true
    | .freizeitMitUnterbringung _ => false
    | .personenverkehrsdienst => false
  let ausschlussD :=
    match lesart with
    | .nurHistorischeBis36 =>
      schiff.ohneMaschinenantrieb || (schiff.historischVor1965 && schiff.maxFahrgastzahl ≤ 36)
    | .auchOhneMaschinenantriebBis36 =>
      (schiff.ohneMaschinenantrieb || schiff.historischVor1965) && schiff.maxFahrgastzahl ≤ 36
  ausschlussA || ausschlussB || ausschlussC || ausschlussD

/-- Schutzumfang der VO (EU) Nr. 1177/2010 nach Art. 2 Abs. 1–2, 4 und Art. 31. -/
inductive Schutzumfang where
  /-- Verordnung gilt nicht. -/
  | nichtAnwendbar
  /-- Personenverkehrsdienst im Geltungsbereich (alle Kapitel einschließlich Art. 18 und 19). -/
  | personenverkehrsdienst
  /-- Kreuzfahrt im Geltungsbereich (Art. 2 Abs. 1 Buchst. c: ohne Art. 16 Abs. 2, Art. 18,
      Art. 19 sowie Art. 20 Abs. 1 und 4). -/
  | kreuzfahrt
  /-- Mitgliedstaat hat Ausnahme nach Art. 2 Abs. 4 erklärt, deren Voraussetzung eines
      vergleichbaren nationalen Schutzes aber nicht geklärt ist. -/
  | offenWegenNationalerAusnahme
  /-- Freizeitfahrt mit Unterbringung und höchstens 2 Übernachtungen an Bord: keine Kreuzfahrt
      nach Art. 3 Buchst. t; ob ein Personenverkehrsdienst nach Art. 3 Buchst. f (mit
      veröffentlichtem Fahrplan) oder eine nach Art. 2 Abs. 2 Buchst. c ausgeschlossene Ausflugs-
      bzw. Besichtigungsfahrt vorliegt, bleibt ohne weitere Einordnung offen. -/
  | offenWegenEinordnung
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1–2, 4 und Art. 31: Bestimmt den Anwendungsbereich der VO (EU) Nr. 1177/2010.
    * `nationaleAusnahmeArt2Abs4`: Wurde eine Ausnahme für gemeinwirtschaftliche Verpflichtungen,
      öffentliche Dienstleistungsverträge oder integrierte Verkehrsdienste erklärt?
    * `vergleichbarerNationalerSchutz`: Steht fest, dass nationale Rechtsvorschriften die
      Fahrgastrechte vergleichbar gewährleisten (`some true` → Ausnahme wirksam, `some false` →
      Ausnahme unwirksam, `none` → `offenWegenNationalerAusnahme`)?
    * Bei `.freizeitMitUnterbringung n` mit `n ≤ 2` (keine Kreuzfahrt) liefert die Prüfung
      `.offenWegenEinordnung`, sofern der räumliche Bezug eines Personenverkehrsdienstes und die
      Schiffsmerkmale keinen eindeutigen Ausschluss begründen. -/
def schutzumfang (lesart : LesartArt2Abs2d) (stichtag : DatumZahl)
    (einschiffungInMS ausschiffungInMS unionsBefoerderer : Bool)
    (fahrt : FahrtArt) (schiff : SchiffMerkmale)
    (nationaleAusnahmeArt2Abs4 : Bool) (vergleichbarerNationalerSchutz : Option Bool) :
    Schutzumfang :=
  if stichtag < anwendungsbeginn then .nichtAnwendbar
  else if ausgeschlossenArt2Abs2 lesart fahrt schiff then .nichtAnwendbar
  else match fahrt with
    | .personenverkehrsdienst =>
      let raeumlich := einschiffungInMS || (ausschiffungInMS && unionsBefoerderer)
      if !raeumlich then .nichtAnwendbar
      else if nationaleAusnahmeArt2Abs4 then
        match vergleichbarerNationalerSchutz with
        | some true => .nichtAnwendbar
        | some false => .personenverkehrsdienst
        | none => .offenWegenNationalerAusnahme
      else .personenverkehrsdienst
    | .freizeitMitUnterbringung n =>
      if istKreuzfahrt n then
        if einschiffungInMS then .kreuzfahrt else .nichtAnwendbar
      else
        let raeumlichPersonenverkehr := einschiffungInMS || (ausschiffungInMS && unionsBefoerderer)
        if raeumlichPersonenverkehr && schiff.streckeMeter ≥ 500 then
          .offenWegenEinordnung
        else
          .nichtAnwendbar
    | .ausflugsOderBesichtigungsfahrt => .nichtAnwendbar

/-- Gilt Art. 18 (anderweitige Beförderung / Erstattung) bzw. Art. 19 (Ankunftsverspätung)?
    Nach Art. 2 Abs. 1 Buchst. c gelten Art. 18 und 19 nur für Personenverkehrsdienste, **nicht**
    für Kreuzfahrten. -/
def art18Und19Anwendbar : Schutzumfang → Ergebnis
  | .personenverkehrsdienst => .ja
  | .kreuzfahrt | .nichtAnwendbar => .nein
  | .offenWegenNationalerAusnahme | .offenWegenEinordnung => .offen

/-- Gilt Art. 16 Abs. 1 (30-Min.-Info), Art. 17 (Hilfeleistung) oder Art. 24 (Beschwerde)?
    Diese Vorschriften gelten sowohl für Personenverkehrsdienste als auch für Kreuzfahrten. -/
def allgemeinAnwendbar : Schutzumfang → Ergebnis
  | .personenverkehrsdienst | .kreuzfahrt => .ja
  | .nichtAnwendbar => .nein
  | .offenWegenNationalerAusnahme | .offenWegenEinordnung => .offen

/-- Art. 4 Abs. 2: Diskriminierungsverbot bei Vertragsbedingungen und Tarifen (unbeschadet
    Sozialtarife). -/
def tarifDiskriminierungZulaessig (sozialtarif diskriminierungNachHerkunftOderSitz : Bool) :
    Ergebnis :=
  if !diskriminierungNachHerkunftOderSitz then .ja
  else if sozialtarif then .offen
  else .nein

/-- Art. 6: Verbot der Aufhebung oder Einschränkung von Rechten und Verpflichtungen durch
    abweichende oder einschränkende Vertragsbestimmungen. -/
def abweichendeKlauselZulaessig (aufhebendOderEinschraenkend : Bool) : Ergebnis :=
  if aufhebendOderEinschraenkend then .nein else .offen

-- PRM-Vorschriften (Art. 8 Abs. 5, Art. 11, Art. 13) --

/-- Art. 8 Abs. 5: Schriftliche Mitteilung der Ablehnungsgründe binnen 5 Arbeitstagen nach
    Beantragung. -/
def art8BegruendungFristgerecht (arbeitstageNachAntrag : Nat) : Bool :=
  arbeitstageNachAntrag ≤ 5

/-- Art. 11 Abs. 1 Buchst. a–b und Abs. 4: Voraussetzungen des unbedingten Anspruchs auf
    PRM-Hilfeleistung.
    * `voranmeldungStunden`: Stunden zwischen Meldung und Bedarfszeitpunkt (Regelfrist: `≥ 48` h;
      eine vereinbarte kürzere Frist `vereinbarteKuerzereVoranmeldungStunden` tritt an ihre Stelle).
    * `schriftlichAngegebeneMinVorEinschiffung`: `some m` bei Ziff. i (vom Beförderer schriftlich
      angegebener Zeitpunkt, höchstens 60 Minuten vor der **veröffentlichten Einschiffungszeit**);
      `none` bei Ziff. ii (keine Einschiffungszeit angegeben: spätestens 60 Minuten vor der
      **fahrplanmäßigen Abfahrtszeit**, vorbehaltlich einer vereinbarten kürzeren Frist
      `vereinbarteKuerzereEinfindeMin`).
    * `tatsaechlichesEinfindenMinVorZeitpunkt`: Tatsächliches Eintreffen am Hafen bzw. der
      ausgewiesenen Anlaufstelle — bei Ziff. i (`some _`) gemessen in Minuten vor der
      **veröffentlichten Einschiffungszeit**, bei Ziff. ii (`none`) gemessen in Minuten vor der
      **fahrplanmäßigen Abfahrtszeit**.
    * Ohne Meldung greift nach Art. 11 Abs. 4 die Pflicht zu allen zumutbaren Anstrengungen. -/
def prmHilfeleistungAnspruchArt11 (umfang : Schutzumfang) (voranmeldungStunden : Nat)
    (vereinbarteKuerzereVoranmeldungStunden : Option Nat)
    (schriftlichAngegebeneMinVorEinschiffung : Option Nat)
    (vereinbarteKuerzereEinfindeMin : Option Nat)
    (tatsaechlichesEinfindenMinVorZeitpunkt : Nat) : Ergebnis :=
  match allgemeinAnwendbar umfang with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    let erforderlicheVoranmeldung :=
      match vereinbarteKuerzereVoranmeldungStunden with
      | some k => Nat.min k 48
      | none => 48
    if voranmeldungStunden < erforderlicheVoranmeldung then .nein
    else
      let erforderlicheEinfindezeit :=
        match schriftlichAngegebeneMinVorEinschiffung with
        | some v => Nat.min v 60
        | none =>
          match vereinbarteKuerzereEinfindeMin with
          | some k => Nat.min k 60
          | none => 60
      if tatsaechlichesEinfindenMinVorZeitpunkt ≥ erforderlicheEinfindezeit then .ja else .nein

/-- Art. 11 Abs. 1 Buchst. b Ziff. i: Zulässigkeit der schriftlich vom Beförderer vorgegebenen
    Einfindezeit (höchstens 60 Minuten vor veröffentlichter Einschiffungszeit). -/
def prmEinfindeVorgabeZulaessig (vorgabeMin : Nat) : Bool :=
  vorgabeMin ≤ 60

/-- Art. 13 Abs. 1: Pflicht zur Festlegung von Qualitätsstandards für Hilfeleistungen ab mehr als
    100 000 gewerblichen Fahrgastbewegungen im vorangegangenen Kalenderjahr. -/
def qualitaetsstandardsPflichtArt13 (fahrgastbewegungenVorjahr : Nat) : Bool :=
  fahrgastbewegungenVorjahr > 100000

-- Kapitel III: Information, Hilfeleistung, Erstattung, Entschädigung, Ausnahmen (Art. 16–20) --

/-- Abfahrtsort nach Art. 3 Buchst. j–k und Art. 16–18. -/
inductive AbfahrtsortSchiff where
  /-- Durch einen Beförderer oder Terminalbetreiber besetzter Terminal innerhalb eines Hafens mit
      Einrichtungen und Personal (Art. 3 Buchst. k). -/
  | hafenterminal
  /-- Sonstiger Hafen ohne Hafenterminal (Art. 3 Buchst. j). -/
  | hafen
deriving DecidableEq, Repr

/-- Fahrscheinart für Art. 19 Abs. 2 und Art. 20 Abs. 1. -/
inductive FahrscheinArt where
  | festeAbfahrtszeit
  | offeneReisedatenOhneAbfahrtszeit
  | zeitfahrkarte
deriving DecidableEq, Repr

/-- Störungsereignis bei Abfahrt (Art. 16–18). -/
inductive AbfahrtsStoerung where
  | annullierung
  | verspaetung (minuten : Nat)
deriving DecidableEq, Repr

/-- Prüft die Ausnahme nach Art. 20 Abs. 1 (offene Reisedaten ohne festgelegte Abfahrtszeit,
    ausgenommen Zeitfahrkarten). Nach Art. 2 Abs. 1 Buchst. c gilt Art. 20 Abs. 1 nicht für
    Kreuzfahrten. -/
def ausnahmeOffeneReisedatenArt20Abs1 (umfang : Schutzumfang) (fahrschein : FahrscheinArt) :
    Bool :=
  match umfang with
  | .kreuzfahrt => false
  | _ =>
    match fahrschein with
    | .offeneReisedatenOhneAbfahrtszeit => true
    | .festeAbfahrtszeit | .zeitfahrkarte => false

/-- Art. 16 Abs. 1: Besteht bei Annullierung oder Verspätung einer Abfahrt (Personenverkehrsdienst
    oder Kreuzfahrt) eine Informationspflicht (so rasch wie möglich, spätestens 30 Minuten nach
    fahrplanmäßiger Abfahrtszeit; Fristprüfung separat in `infoFrist30MinEingehalten`)?
    * Bei `.hafenterminal`: Pflicht besteht unbedingt (`.ja`).
    * Bei `.hafen`: Pflicht besteht nur „wenn möglich“ (`moeglich = some true` → `.ja`,
      `some false` → `.nein`, `none` → `.offen`). -/
def informationspflichtArt16Abs1 (umfang : Schutzumfang) (ort : AbfahrtsortSchiff)
    (moeglich : Option Bool) : Ergebnis :=
  match ort, moeglich with
  | .hafen, some false => .nein
  | _, _ =>
    match allgemeinAnwendbar umfang with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      match ort with
      | .hafenterminal => .ja
      | .hafen =>
        match moeglich with
        | some true => .ja
        | some false => .nein
        | none => .offen

/-- Art. 16 Abs. 1: Wahrung der 30-Minuten-Informationsfrist nach fahrplanmäßiger Abfahrtszeit. -/
def infoFrist30MinEingehalten (minutenNachPlanmaessigerAbfahrt : Nat) : Bool :=
  minutenNachPlanmaessigerAbfahrt ≤ 30

/-- Prüft, ob eine Annullierung oder eine Abfahrtsverspätung von mehr als 90 Minuten vorliegt
    (Schwellenwert für Art. 17 und Art. 18). -/
def ueber90MinOderAnnulliert : AbfahrtsStoerung → Bool
  | .annullierung => true
  | .verspaetung m => m > 90

/-- Art. 17 Abs. 1 i. V. m. Art. 20 Abs. 1–2: Anspruch auf kostenlose Imbisse, Mahlzeiten oder
    Erfrischungen für Fahrgäste **in Hafenterminals** (`.hafenterminal`; nicht bei bloßen `.hafen`
    ohne Hafenterminal) bei Annullierung oder Abfahrtsverspätung von mehr als 90 Minuten
    (Personenverkehrsdienste und Kreuzfahrten).
    * Ausnahme nach Art. 20 Abs. 2: Information vor Fahrscheinkauf oder Verschulden des Fahrgasts.
    * Wichtig: Weder Wetterbedingungen (Art. 20 Abs. 3 gilt nur für Art. 17 Abs. 2) noch
      außergewöhnliche Umstände (Art. 20 Abs. 4 gilt nur für Art. 19) befreien von Art. 17 Abs. 1! -/
def verpflegungsAnspruchArt17Abs1 (umfang : Schutzumfang) (ort : AbfahrtsortSchiff)
    (fahrschein : FahrscheinArt) (stoerung : AbfahrtsStoerung)
    (vorKaufInformiertOderEigenverschulden : Bool)
    (verfuegbarOderZumutbarBeschaffbar : Option Bool) : Ergebnis :=
  if ort != .hafenterminal then .nein
  else match allgemeinAnwendbar umfang with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      if ausnahmeOffeneReisedatenArt20Abs1 umfang fahrschein ||
         vorKaufInformiertOderEigenverschulden || !ueber90MinOderAnnulliert stoerung then
        .nein
      else match verfuegbarOderZumutbarBeschaffbar with
        | some true => .ja
        | some false => .nein
        | none => .offen

/-- Art. 17 Abs. 2 i. V. m. Art. 20 Abs. 1–3: Anspruch auf kostenlose angemessene Unterbringung
    an Bord oder an Land (samt Beförderung zwischen Hafenterminal und Unterkunft) für Fahrgäste
    **in Hafenterminals** (`.hafenterminal`; nicht bei bloßen `.hafen`) bei notwendiger
    Übernachtung bzw. Verlängerung des geplanten Aufenthalts.
    * **Bezug auf Abs. 1 (> 90 Minuten)**: Art. 17 Abs. 2 gewährt die Unterbringung „zusätzlich zu
      den Imbissen, Mahlzeiten oder Erfrischungen gemäß Absatz 1“, knüpft also an eine Annullierung
      oder Abfahrtsverspätung von mehr als 90 Minuten nach Abs. 1 an.
    * **Dreiwertige Konjunktion**: Steht fest, dass die Unterbringung nicht praktisch durchführbar
      ist (`praktischDurchfuehrbar = some false`), oder sind sicherheitsbeeinträchtigende
      Wetterbedingungen nachgewiesen (`wetterbedingungenNachgewiesen = some true`), lautet das
      Ergebnis jeweils `.nein` — auch wenn der jeweils andere Faktor `none` ist.
    * **Wesentlicher Unterschied zwischen Art. 20 Abs. 3 und Art. 20 Abs. 4**:
      Art. 20 Abs. 3 befreit von Art. 17 Abs. 2 **ausschließlich** bei nachgewiesenen
      **Wetterbedingungen**, die den sicheren Betrieb des Schiffes beeinträchtigen — **nicht** bei
      sonstigen außergewöhnlichen Umständen (diese nennt erst Art. 20 Abs. 4 für Art. 19; daher
      sieht diese Funktion keinen Befreiungsparameter für außergewöhnliche Umstände vor). -/
def unterbringungsAnspruchArt17Abs2 (umfang : Schutzumfang) (ort : AbfahrtsortSchiff)
    (fahrschein : FahrscheinArt) (stoerung : AbfahrtsStoerung)
    (vorKaufInformiertOderEigenverschulden : Bool) (uebernachtungNotwendig : Bool)
    (praktischDurchfuehrbar : Option Bool) (wetterbedingungenNachgewiesen : Option Bool) :
    Ergebnis :=
  if ort != .hafenterminal then .nein
  else match allgemeinAnwendbar umfang with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      if ausnahmeOffeneReisedatenArt20Abs1 umfang fahrschein ||
         vorKaufInformiertOderEigenverschulden || !ueber90MinOderAnnulliert stoerung ||
         !uebernachtungNotwendig then
        .nein
      else match praktischDurchfuehrbar, wetterbedingungenNachgewiesen with
        | some false, _ => .nein
        | _, some true => .nein
        | some true, some false => .ja
        | _, _ => .offen

/-- Höchstbetrag der Landunterbringung je Fahrgast und Nacht nach Art. 17 Abs. 2 in Cent:
    80 EUR = 8000 Cent. -/
def hotelDeckelProNachtCent : Nat := 8000

/-- Höchstzahl erstattungsfähiger Nächte an Land nach Art. 17 Abs. 2: 3 Nächte
    (im Unterschied zu 2 Nächten im Busverkehr nach Art. 21 Buchst. b VO (EU) Nr. 181/2011). -/
def hotelMaxNaechte : Nat := 3

/-- Art. 17 Abs. 2 Satz 2: Gedeckelte Gesamtkosten der Unterbringung an Land je Fahrgast in Cent
    (ohne Beförderungskosten zwischen Hafenterminal und Unterkunft). -/
def gedeckelteHotelKostenSchiffCent (kostenProNachtCent benoetigteNaechte : Nat) : Nat :=
  Nat.min kostenProNachtCent hotelDeckelProNachtCent * Nat.min benoetigteNaechte hotelMaxNaechte

/-- Art. 17 Abs. 2 Satz 2: Prüft, ob eine vom Beförderer gesetzte Landunterbringungs-Obergrenze
    mindestens 80 EUR/Nacht und mindestens 3 Nächte gewährt. -/
def hotelObergrenzeBefoerdererZulaessig (grenzeProNachtCent grenzeNaechte : Nat) : Bool :=
  grenzeProNachtCent ≥ hotelDeckelProNachtCent && grenzeNaechte ≥ hotelMaxNaechte

/-- Art. 18 Abs. 1–2 i. V. m. Art. 2 Abs. 1 Buchst. c und Art. 20 Abs. 1: Wahlrecht auf
    anderweitige Beförderung ohne Aufpreis oder Fahrpreiserstattung (+ ggf. kostenlose Rückfahrt)
    bei Annullierung oder Abfahrtsverspätung von mehr als 90 Minuten — sowohl ab Hafenterminal
    (Abs. 1: unverzügliches Angebot) als auch ab Hafen (Abs. 2: Anspruch) — für
    Personenverkehrsdienste (nicht Kreuzfahrten). -/
def wahlrechtArt18 (umfang : Schutzumfang) (fahrschein : FahrscheinArt)
    (stoerung : AbfahrtsStoerung) : Ergebnis :=
  match art18Und19Anwendbar umfang with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    if ausnahmeOffeneReisedatenArt20Abs1 umfang fahrschein then .nein
    else if ueber90MinOderAnnulliert stoerung then .ja
    else .nein

/-- Art. 18 Abs. 3: Wahrung der 7-Tage-Erstattungsfrist und Zahlungsform (Geld oder mit
    Zustimmung des Fahrgasts flexible Gutscheine/Dienstleistungen). -/
def erstattungArt18FristUndFormErfuellt (tage : Nat)
    (inGeld zustimmungZuFlexiblemGutschein : Bool) : Bool :=
  tage ≤ 7 && (inGeld || zustimmungZuFlexiblemGutschein)

-- Art. 19 und Art. 20 Abs. 4: Verspätungsentschädigung bei verspäteter Ankunft --

/-- Art. 19 Abs. 1 Buchst. a–d: Mindestverspätung bei der Ankunft in Minuten für den
    25-%-Entschädigungssatz in Abhängigkeit von der planmäßigen Fahrtdauer (in Minuten):
    * bis zu 4 Stunden (`≤ 240` Min.): 1 Stunde (`60` Min.)
    * mehr als 4 bis zu 8 Stunden (`241..480` Min.): 2 Stunden (`120` Min.)
    * mehr als 8 bis zu 24 Stunden (`481..1440` Min.): 3 Stunden (`180` Min.)
    * mehr als 24 Stunden (`> 1440` Min.): 6 Stunden (`360` Min.) -/
def mindestVerspaetung25Min (planDauerMin : Nat) : Nat :=
  if planDauerMin ≤ 240 then 60
  else if planDauerMin ≤ 480 then 120
  else if planDauerMin ≤ 1440 then 180
  else 360

/-- Art. 19 Abs. 1: Entschädigungssatz in Prozent (`0`, `25` oder `50`) nach planmäßiger
    Fahrtdauer und Ankunftsverspätung (beide in Minuten).
    Nach dem eindeutigen Wortlaut von Art. 19 Abs. 1 Unterabs. 2 („Beträgt die Verspätung **mehr
    als das Doppelte** der in den Buchstaben a bis d angegebenen Zeiten“, engl. „exceeds double“)
    greift der 50-%-Satz streng ab `ankunftsVerspaetungMin > 2 * s`. -/
def entschaedigungsSatzProzent (planDauerMin ankunftsVerspaetungMin : Nat) : Nat :=
  let s := mindestVerspaetung25Min planDauerMin
  if ankunftsVerspaetungMin > 2 * s then 50
  else if ankunftsVerspaetungMin ≥ s then 25
  else 0

/-- Art. 19 Abs. 3 und 4: Bemessungsgrundlage in Cent. Nach Abs. 3 ist der tatsächlich entrichtete
    Fahrpreis maßgeblich; bei einer Hin- und Rückfahrt wird die Entschädigung auf Grundlage des
    halben Fahrpreises berechnet (Abs. 4). -/
def bemessungsgrundlageCent (fahrpreisCent : Nat) (istHinUndRueckfahrt : Bool) : Nat :=
  if istHinUndRueckfahrt then fahrpreisCent / 2 else fahrpreisCent

/-- Art. 19 Abs. 1, 3–4: Berechneter Entschädigungsbetrag in Cent für Einzelfahrscheine
    (ganzzahlige Abrundung). -/
def entschaedigungBetragCent (planDauerMin ankunftsVerspaetungMin fahrpreisCent : Nat)
    (istHinUndRueckfahrt : Bool) : Nat :=
  let satz := entschaedigungsSatzProzent planDauerMin ankunftsVerspaetungMin
  let basis := bemessungsgrundlageCent fahrpreisCent istHinUndRueckfahrt
  (basis * satz) / 100

/-- Höchstzulässiger Mindestbetrag nach Art. 19 Abs. 6 in Cent: 6 EUR = 600 Cent. -/
def maxMindestbetragCent : Nat := 600

/-- Art. 19 Abs. 6 Satz 3: Ist ein vom Beförderer festgelegter Mindestbetrag (in Cent), unterhalb
    dessen keine Entschädigung ausgezahlt wird, zulässig (höchstens 6 EUR = 600 Cent)? -/
def mindestbetragZulaessig (mindestbetragCent : Nat) : Bool :=
  mindestbetragCent ≤ maxMindestbetragCent

/-- Art. 19 Abs. 1–6 i. V. m. Art. 2 Abs. 1 Buchst. c und Art. 20 Abs. 1, 2, 4: Besteht ein
    auszahlbarer Anspruch auf Entschädigung bei verspäteter Ankunft am Endziel?
    * **Zeitfahrkarten (Art. 19 Abs. 2)**: Zeitfahrkarten fallen nicht unter die Ausnahme des
      Art. 20 Abs. 1, werden aber nicht nach der 25-%- bzw. 50-%-Staffel für Einzelfahrscheine
      berechnet; Art. 19 Abs. 2 verweist bei wiederholten Verspätungen auf die
      Entschädigungsbedingungen des Beförderers → `.offen` (sofern kein Ausschluss nach
      Art. 20 Abs. 2 oder Abs. 4 eingreift).
    * `mindestbetragBefoerdererCent`: Vom Beförderer festgelegter Mindestbetrag; unionsrechtlich
      wirksam ist höchstens `min mindestbetragBefoerdererCent 600` (Art. 19 Abs. 6).
    * Ausnahmen nach Art. 20 Abs. 4: Beförderer weist nach, dass die Verspätung durch
      sicherheitsbeeinträchtigende **Wetterbedingungen** ODER unvermeidbare **außergewöhnliche
      Umstände** verursacht wurde (`some true` → `nein`, `none` → `offen`, beide `some false` →
      kein Ausschluss). -/
def entschaedigungsAnspruchArt19 (umfang : Schutzumfang)
    (fahrschein : FahrscheinArt) (planDauerMin ankunftsVerspaetungMin fahrpreisCent : Nat)
    (istHinUndRueckfahrt : Bool) (mindestbetragBefoerdererCent : Nat)
    (vorKaufInformiertOderEigenverschulden : Bool)
    (wetterbedingungenNachgewiesen aussergewoehnlicheUmstaendeNachgewiesen : Option Bool) :
    Ergebnis :=
  match art18Und19Anwendbar umfang with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    if ausnahmeOffeneReisedatenArt20Abs1 umfang fahrschein ||
       vorKaufInformiertOderEigenverschulden then
      .nein
    else match fahrschein with
      | .zeitfahrkarte =>
        match wetterbedingungenNachgewiesen, aussergewoehnlicheUmstaendeNachgewiesen with
        | some true, _ | _, some true => .nein
        | _, _ => .offen
      | .festeAbfahrtszeit | .offeneReisedatenOhneAbfahrtszeit =>
        let betrag :=
          entschaedigungBetragCent planDauerMin ankunftsVerspaetungMin
            fahrpreisCent istHinUndRueckfahrt
        let wirksamerMindestbetrag := Nat.min mindestbetragBefoerdererCent maxMindestbetragCent
        if betrag == 0 || betrag < wirksamerMindestbetrag then .nein
        else match wetterbedingungenNachgewiesen, aussergewoehnlicheUmstaendeNachgewiesen with
          | some true, _ | _, some true => .nein
          | some false, some false => .ja
          | _, _ => .offen

/-- Art. 19 Abs. 5–6: Zahlungsfrist (innerhalb eines Monats nach Einreichung des Antrags:
    `⟨1, 0⟩` noch rechtzeitig, `⟨1, 1⟩` verfristet), Zahlungsform (auf Verlangen des Fahrgasts in
    Geld; sonst flexible Gutscheine zulässig) und Verbot der Kürzung um Transaktionskosten. -/
def entschaedigungZahlungOrdnungsgemaess (fristNachAntrag : VerstricheneFrist)
    (fahrgastVerlangtGeld gezahltInGeld flexiblerGutschein transaktionskostenAbgezogen : Bool) :
    Bool :=
  innerhalbMonate fristNachAntrag 1 && !transaktionskostenAbgezogen &&
    if fahrgastVerlangtGeld then gezahltInGeld else (gezahltInGeld || flexiblerGutschein)

-- Beschwerdefristen (Art. 24 Abs. 2) --

/-- Art. 24 Abs. 2 Satz 1: Fristgerechte Einreichung einer Beschwerde durch den Fahrgast innerhalb
    von 2 Monaten nach tatsächlicher oder geplanter Durchführung des Verkehrsdienstes (`⟨2, 0⟩`
    noch rechtzeitig, `⟨2, 1⟩` verfristet). Trennt fehlende Anwendbarkeit (`.nichtAnwendbar`) und
    offene Anwendbarkeit (`.offen`) sauber von Verfristung (`.verfristet`). -/
def beschwerdeEinreichungFristgerecht (umfang : Schutzumfang)
    (fristNachDurchfuehrung : VerstricheneFrist) : FristErgebnis :=
  match allgemeinAnwendbar umfang with
  | .nein => .nichtAnwendbar
  | .offen => .offen
  | .ja => if innerhalbMonate fristNachDurchfuehrung 2 then .fristgerecht else .verfristet

/-- Art. 24 Abs. 2 Sätze 2–3: Fristgerechte Bearbeitung durch den Beförderer oder
    Terminalbetreiber:
    * Zwischenbescheid innerhalb 1 Monats ab Eingang (`⟨1, 0⟩` vs. `⟨1, 1⟩`),
    * endgültige Beantwortung innerhalb 2 Monaten ab Eingang (`⟨2, 0⟩` vs. `⟨2, 1⟩`). -/
def beschwerdeAntwortFristgerecht
    (fristBisZwischenbescheid fristBisEndantwort : VerstricheneFrist) : Bool :=
  innerhalbMonate fristBisZwischenbescheid 1 && innerhalbMonate fristBisEndantwort 2

-- Schwellen-, Grenz- und Struktursätze --

/-- Beispiel eines regulären Fahrgastschiffs im Geltungsbereich (50 Fahrgäste, 6 Besatzung,
    5 000 m Strecke, mit Maschinenantrieb, nicht historisch). -/
def standardFaehre : SchiffMerkmale where
  maxFahrgastzahl := 50
  besatzung := 6
  streckeMeter := 5000
  ohneMaschinenantrieb := false
  historischVor1965 := false

/-- Zweiseitige Grenzen für Anwendungsbeginn (18. Dezember 2012), räumlichen Bezug,
    Kreuzfahrt-Definition (> 2 Übernachtungen vs. offene Einordnung bei ≤ 2 Übernachtungen) und
    sämtliche Ausschlüsse nach Art. 2 Abs. 2 (12/13 Fahrgäste, 3/4 Besatzung, 499/500 m,
    Ausflugsfahrt, historisch 36/37 Fahrgäste, beide Lesarten zu Schiffen ohne Maschinenantrieb)
    sowie alle drei Fälle der nationalen Ausnahme nach Art. 2 Abs. 4. -/
theorem schutzumfang_und_ausschluesse_grenzen :
    -- Anwendungsbeginn 18. 12. 2012
    schutzumfang .nurHistorischeBis36 20121217 true true true .personenverkehrsdienst
      standardFaehre false none = .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      standardFaehre false none = .personenverkehrsdienst ∧
    -- Drittland-Einschiffung nur mit EU-Beförderer
    schutzumfang .nurHistorischeBis36 20121218 false true true .personenverkehrsdienst
      standardFaehre false none = .personenverkehrsdienst ∧
    schutzumfang .nurHistorischeBis36 20121218 false true false .personenverkehrsdienst
      standardFaehre false none = .nichtAnwendbar ∧
    -- Kreuzfahrt: 2 vs. 3 Übernachtungen (Art. 3 Buchst. t) und offene Einordnung bei ≤ 2
    istKreuzfahrt 2 = false ∧
    istKreuzfahrt 3 = true ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false (.freizeitMitUnterbringung 2)
      standardFaehre false none = .offenWegenEinordnung ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false (.freizeitMitUnterbringung 2)
      { standardFaehre with maxFahrgastzahl := 12 } false none = .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 false false false (.freizeitMitUnterbringung 2)
      standardFaehre false none = .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false (.freizeitMitUnterbringung 3)
      standardFaehre false none = .kreuzfahrt ∧
    allgemeinAnwendbar .offenWegenEinordnung = .offen ∧
    art18Und19Anwendbar .offenWegenEinordnung = .offen ∧
    -- Ausschluss a: 12 vs. 13 Fahrgäste
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with maxFahrgastzahl := 12 } false none = .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with maxFahrgastzahl := 13 } false none = .personenverkehrsdienst ∧
    -- Ausschluss b: 3 vs. 4 Besatzung und 499 vs. 500 m
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with besatzung := 3 } false none = .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with besatzung := 4 } false none = .personenverkehrsdienst ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with streckeMeter := 499 } false none = .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with streckeMeter := 500 } false none = .personenverkehrsdienst ∧
    -- Ausschluss c: Ausflugs- und Besichtigungsfahrt
    schutzumfang .nurHistorischeBis36 20121218 true false false .ausflugsOderBesichtigungsfahrt
      standardFaehre false none = .nichtAnwendbar ∧
    -- Ausschluss d: historisches Schiff 36 vs. 37 Fahrgäste
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with maxFahrgastzahl := 36, historischVor1965 := true } false none =
      .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with maxFahrgastzahl := 37, historischVor1965 := true } false none =
      .personenverkehrsdienst ∧
    -- Lesarten-Unterschied bei Schiff ohne Maschinenantrieb mit 37 Fahrgästen
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with maxFahrgastzahl := 37, ohneMaschinenantrieb := true } false none =
      .nichtAnwendbar ∧
    schutzumfang .auchOhneMaschinenantriebBis36 20121218 true false false .personenverkehrsdienst
      { standardFaehre with maxFahrgastzahl := 37, ohneMaschinenantrieb := true } false none =
      .personenverkehrsdienst ∧
    -- Nationale Ausnahme Art. 2 Abs. 4 (`some true`, `some false`, `none`)
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      standardFaehre true (some true) = .nichtAnwendbar ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      standardFaehre true (some false) = .personenverkehrsdienst ∧
    schutzumfang .nurHistorischeBis36 20121218 true false false .personenverkehrsdienst
      standardFaehre true none = .offenWegenNationalerAusnahme := by
  decide

/-- Art. 4 Abs. 2, Art. 6, Art. 8 Abs. 5, Art. 11 Abs. 1 und Art. 13 Abs. 1: Zweiseitige Grenzen
    für 48-Stunden-PRM-Voranmeldung, 60-Minuten-Einfindefrist, 5 Arbeitstage und 100 000
    Fahrgastbewegungen. -/
theorem prm_und_grundregeln_grenzen :
    tarifDiskriminierungZulaessig false true = .nein ∧
    tarifDiskriminierungZulaessig true true = .offen ∧
    abweichendeKlauselZulaessig true = .nein ∧
    abweichendeKlauselZulaessig false = .offen ∧
    art8BegruendungFristgerecht 5 = true ∧
    art8BegruendungFristgerecht 6 = false ∧
    prmHilfeleistungAnspruchArt11 .personenverkehrsdienst 47 none none none 60 = .nein ∧
    prmHilfeleistungAnspruchArt11 .personenverkehrsdienst 48 none none none 60 = .ja ∧
    prmHilfeleistungAnspruchArt11 .personenverkehrsdienst 48 none none none 59 = .nein ∧
    prmHilfeleistungAnspruchArt11 .personenverkehrsdienst 24 (some 24) none (some 30) 30 = .ja ∧
    prmHilfeleistungAnspruchArt11 .kreuzfahrt 48 none (some 45) none 45 = .ja ∧
    prmEinfindeVorgabeZulaessig 60 = true ∧
    prmEinfindeVorgabeZulaessig 61 = false ∧
    qualitaetsstandardsPflichtArt13 100000 = false ∧
    qualitaetsstandardsPflichtArt13 100001 = true := by
  decide

/-- Art. 16 Abs. 1, Art. 17 Abs. 1–2, Art. 18 Abs. 1–3 und Art. 20 Abs. 1–3: Zweiseitige Grenzen
    für Informationspflicht (Hafenterminal vs. Hafen „wenn möglich“) und 30-Min.-Frist, > 90 Min.
    Abfahrtsverspätung (90/91), Beschränkung von Art. 17 auf Hafenterminals, dreiwertige
    Durchführbarkeits- und Wetterprüfung, 80 EUR / 3 Nächte, 7-Tage-Erstattung, Kreuzfahrt-Ausschluss
    und offenes Ticket bei Art. 18. -/
theorem art16_17_18_hilfeleistung_und_erstattung_grenzen :
    -- Art. 16 Abs. 1: Hafenterminal unbedingt, Hafen „wenn möglich“, 30-Min.-Frist
    informationspflichtArt16Abs1 .personenverkehrsdienst .hafenterminal none = .ja ∧
    informationspflichtArt16Abs1 .kreuzfahrt .hafenterminal none = .ja ∧
    informationspflichtArt16Abs1 .personenverkehrsdienst .hafen none = .offen ∧
    informationspflichtArt16Abs1 .personenverkehrsdienst .hafen (some true) = .ja ∧
    informationspflichtArt16Abs1 .personenverkehrsdienst .hafen (some false) = .nein ∧
    informationspflichtArt16Abs1 .nichtAnwendbar .hafenterminal none = .nein ∧
    infoFrist30MinEingehalten 30 = true ∧
    infoFrist30MinEingehalten 31 = false ∧
    -- > 90 Minuten (90 vs. 91) und Hafenterminal-Bindung bei Art. 17 Abs. 1 (Verpflegung)
    verpflegungsAnspruchArt17Abs1 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      (.verspaetung 90) false (some true) = .nein ∧
    verpflegungsAnspruchArt17Abs1 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      (.verspaetung 91) false (some true) = .ja ∧
    verpflegungsAnspruchArt17Abs1 .personenverkehrsdienst .hafen .festeAbfahrtszeit
      (.verspaetung 91) false (some true) = .nein ∧
    verpflegungsAnspruchArt17Abs1 .kreuzfahrt .hafenterminal .festeAbfahrtszeit
      (.verspaetung 91) false (some true) = .ja ∧
    verpflegungsAnspruchArt17Abs1 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      .annullierung true (some true) = .nein ∧
    verpflegungsAnspruchArt17Abs1 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      .annullierung false none = .offen ∧
    -- Art. 17 Abs. 2 (Unterbringung) i. V. m. Art. 20 Abs. 3:
    -- Hafenterminal-Bindung und dreiwertige Konjunktion (Durchführbarkeit × Wetter)
    unterbringungsAnspruchArt17Abs2 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      (.verspaetung 91) false true (some true) (some false) = .ja ∧
    unterbringungsAnspruchArt17Abs2 .personenverkehrsdienst .hafen .festeAbfahrtszeit
      (.verspaetung 91) false true (some true) (some false) = .nein ∧
    unterbringungsAnspruchArt17Abs2 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      (.verspaetung 91) false true (some true) (some true) = .nein ∧
    unterbringungsAnspruchArt17Abs2 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      (.verspaetung 91) false true (some false) none = .nein ∧
    unterbringungsAnspruchArt17Abs2 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      (.verspaetung 91) false true none (some true) = .nein ∧
    unterbringungsAnspruchArt17Abs2 .personenverkehrsdienst .hafenterminal .festeAbfahrtszeit
      (.verspaetung 91) false true (some true) none = .offen ∧
    unterbringungsAnspruchArt17Abs2 .kreuzfahrt .hafenterminal .festeAbfahrtszeit
      .annullierung false true (some true) (some false) = .ja ∧
    -- Deckelung 80 EUR/Nacht und höchstens 3 Nächte (240 EUR = 24 000 Cent)
    gedeckelteHotelKostenSchiffCent 8000 3 = 24000 ∧
    gedeckelteHotelKostenSchiffCent 12000 5 = 24000 ∧
    hotelObergrenzeBefoerdererZulaessig 8000 3 = true ∧
    hotelObergrenzeBefoerdererZulaessig 7999 3 = false ∧
    hotelObergrenzeBefoerdererZulaessig 8000 2 = false ∧
    -- Art. 18: Personenverkehrsdienst ja (> 90 Min.), Kreuzfahrt & offener Fahrschein nein,
    -- Zeitfahrkarte ja, 7-Tage-Frist
    wahlrechtArt18 .personenverkehrsdienst .festeAbfahrtszeit (.verspaetung 90) = .nein ∧
    wahlrechtArt18 .personenverkehrsdienst .festeAbfahrtszeit (.verspaetung 91) = .ja ∧
    wahlrechtArt18 .personenverkehrsdienst .offeneReisedatenOhneAbfahrtszeit .annullierung = .nein ∧
    wahlrechtArt18 .personenverkehrsdienst .zeitfahrkarte .annullierung = .ja ∧
    wahlrechtArt18 .kreuzfahrt .festeAbfahrtszeit .annullierung = .nein ∧
    erstattungArt18FristUndFormErfuellt 7 true false = true ∧
    erstattungArt18FristUndFormErfuellt 8 true false = false ∧
    erstattungArt18FristUndFormErfuellt 7 false false = false ∧
    erstattungArt18FristUndFormErfuellt 7 false true = true := by
  decide

/-- Struktureller Satz zu Art. 17 Abs. 2: Die gedeckelten Kosten der Unterbringung an Land
    überschreiten niemals 240 EUR (24 000 Cent = 3 Nächte × 80 EUR). -/
theorem hotelkosten_schiff_hoehe_beschraenkt (kostenProNacht benoetigteNaechte : Nat) :
    gedeckelteHotelKostenSchiffCent kostenProNacht benoetigteNaechte ≤ 24000 := by
  unfold gedeckelteHotelKostenSchiffCent hotelDeckelProNachtCent hotelMaxNaechte
  have h1 : Nat.min kostenProNacht 8000 ≤ 8000 := Nat.min_le_right _ _
  have h2 : Nat.min benoetigteNaechte 3 ≤ 3 := Nat.min_le_right _ _
  exact Nat.mul_le_mul h1 h2

/-- Art. 19 Abs. 1: Zweiseitige Grenzen aller vier Fahrtdauer-Bänder (≤ 4 h, > 4 bis 8 h,
    > 8 bis 24 h, > 24 h) sowie sämtlicher 25-%- und 50-%-Verspätungsstufen (≥ 1/2/3/6 h und
    > 2/4/6/12 h). -/
theorem art19_baender_und_stufen_grenzen :
    -- Bandgrenzen bei 240/241, 480/481, 1440/1441 Minuten
    mindestVerspaetung25Min 240 = 60 ∧
    mindestVerspaetung25Min 241 = 120 ∧
    mindestVerspaetung25Min 480 = 120 ∧
    mindestVerspaetung25Min 481 = 180 ∧
    mindestVerspaetung25Min 1440 = 180 ∧
    mindestVerspaetung25Min 1441 = 360 ∧
    -- Band a (≤ 4 h): 59 → 0 %, 60 → 25 %, 120 → 25 %, 121 → 50 %
    entschaedigungsSatzProzent 240 59 = 0 ∧
    entschaedigungsSatzProzent 240 60 = 25 ∧
    entschaedigungsSatzProzent 240 120 = 25 ∧
    entschaedigungsSatzProzent 240 121 = 50 ∧
    -- Band b (> 4 bis 8 h): 119 → 0 %, 120 → 25 %, 240 → 25 %, 241 → 50 %
    entschaedigungsSatzProzent 480 119 = 0 ∧
    entschaedigungsSatzProzent 480 120 = 25 ∧
    entschaedigungsSatzProzent 480 240 = 25 ∧
    entschaedigungsSatzProzent 480 241 = 50 ∧
    -- Band c (> 8 bis 24 h): 179 → 0 %, 180 → 25 %, 360 → 25 %, 361 → 50 %
    entschaedigungsSatzProzent 1440 179 = 0 ∧
    entschaedigungsSatzProzent 1440 180 = 25 ∧
    entschaedigungsSatzProzent 1440 360 = 25 ∧
    entschaedigungsSatzProzent 1440 361 = 50 ∧
    -- Band d (> 24 h): 359 → 0 %, 360 → 25 %, 720 → 25 %, 721 → 50 %
    entschaedigungsSatzProzent 1441 359 = 0 ∧
    entschaedigungsSatzProzent 1441 360 = 25 ∧
    entschaedigungsSatzProzent 1441 720 = 25 ∧
    entschaedigungsSatzProzent 1441 721 = 50 := by
  decide

/-- Art. 19 Abs. 2–6 und Art. 20 Abs. 1, 2, 4: Zweiseitige Grenzen für 6-EUR-Mindestbetrag
    (599/600 Cent, Grenze 600/601 Cent), Hin- und Rückfahrt, Zeitfahrkarten-Verweisung (`.offen`),
    exakte 1-Monats-Zahlungsfrist (`⟨1, 0⟩` vs. `⟨1, 1⟩`), Kreuzfahrt-Ausschluss sowie Wetter- und
    außergewöhnliche Umstände. -/
theorem art19_mindestbetrag_und_ausnahmen_grenzen :
    mindestbetragZulaessig 600 = true ∧
    mindestbetragZulaessig 601 = false ∧
    -- 25 % von 2396 Cent = 599 Cent (< 600 → nein); 25 % von 2400 Cent = 600 Cent (≥ 600 → ja)
    entschaedigungBetragCent 240 60 2396 false = 599 ∧
    entschaedigungBetragCent 240 60 2400 false = 600 ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .festeAbfahrtszeit 240 60 2396 false 600 false (some false) (some false) = .nein ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .festeAbfahrtszeit 240 60 2400 false 600 false (some false) (some false) = .ja ∧
    -- Hin- und Rückfahrt: halber Fahrpreis (Art. 19 Abs. 4)
    entschaedigungBetragCent 240 60 4800 true = 600 ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .festeAbfahrtszeit 240 60 4800 true 600 false (some false) (some false) = .ja ∧
    -- Kreuzfahrt ausgeschlossen (Art. 2 Abs. 1 Buchst. c)
    entschaedigungsAnspruchArt19 .kreuzfahrt
      .festeAbfahrtszeit 240 150 20000 false 600 false (some false) (some false) = .nein ∧
    -- Ausnahmen nach Art. 20 Abs. 1, 2 und 4 sowie Zeitfahrkarten nach Art. 19 Abs. 2
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .offeneReisedatenOhneAbfahrtszeit 240 150 20000 false 600 false (some false) (some false) =
      .nein ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .zeitfahrkarte 240 150 20000 false 600 false (some false) (some false) = .offen ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .zeitfahrkarte 240 150 20000 false 600 false (some true) (some false) = .nein ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .festeAbfahrtszeit 240 150 20000 false 600 true (some false) (some false) = .nein ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .festeAbfahrtszeit 240 150 20000 false 600 false (some true) (some false) = .nein ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .festeAbfahrtszeit 240 150 20000 false 600 false (some false) (some true) = .nein ∧
    entschaedigungsAnspruchArt19 .personenverkehrsdienst
      .festeAbfahrtszeit 240 150 20000 false 600 false (some false) none = .offen ∧
    -- Zahlungsfrist 1 Monat (⟨1, 0⟩ vs. ⟨1, 1⟩), Geld auf Verlangen, keine Kürzung
    entschaedigungZahlungOrdnungsgemaess ⟨0, 30⟩ true true false false = true ∧
    entschaedigungZahlungOrdnungsgemaess ⟨1, 0⟩ true true false false = true ∧
    entschaedigungZahlungOrdnungsgemaess ⟨1, 1⟩ true true false false = false ∧
    entschaedigungZahlungOrdnungsgemaess ⟨1, 0⟩ true false true false = false ∧
    entschaedigungZahlungOrdnungsgemaess ⟨1, 0⟩ false false true false = true ∧
    entschaedigungZahlungOrdnungsgemaess ⟨1, 0⟩ true true false true = false := by
  decide

/-- Art. 24 Abs. 2: Zweiseitige Grenzen für Beschwerdefristen (`⟨2, 0⟩` vs. `⟨2, 1⟩` Einreichung,
    `⟨1, 0⟩` vs. `⟨1, 1⟩` Zwischenbescheid, `⟨2, 0⟩` vs. `⟨2, 1⟩` endgültige Antwort; gilt für
    Personenverkehrsdienste und Kreuzfahrten; fehlende/offene Anwendbarkeit sauber getrennt). -/
theorem beschwerdefristen_schiff_grenzen :
    beschwerdeEinreichungFristgerecht .personenverkehrsdienst ⟨1, 30⟩ = .fristgerecht ∧
    beschwerdeEinreichungFristgerecht .personenverkehrsdienst ⟨2, 0⟩ = .fristgerecht ∧
    beschwerdeEinreichungFristgerecht .personenverkehrsdienst ⟨2, 1⟩ = .verfristet ∧
    beschwerdeEinreichungFristgerecht .kreuzfahrt ⟨2, 0⟩ = .fristgerecht ∧
    beschwerdeEinreichungFristgerecht .kreuzfahrt ⟨2, 1⟩ = .verfristet ∧
    beschwerdeEinreichungFristgerecht .nichtAnwendbar ⟨1, 0⟩ = .nichtAnwendbar ∧
    beschwerdeEinreichungFristgerecht .offenWegenNationalerAusnahme ⟨1, 0⟩ = .offen ∧
    beschwerdeEinreichungFristgerecht .offenWegenEinordnung ⟨1, 0⟩ = .offen ∧
    beschwerdeAntwortFristgerecht ⟨1, 0⟩ ⟨2, 0⟩ = true ∧
    beschwerdeAntwortFristgerecht ⟨1, 1⟩ ⟨2, 0⟩ = false ∧
    beschwerdeAntwortFristgerecht ⟨1, 0⟩ ⟨2, 1⟩ = false := by
  decide

end EuLawLean.BusSchiff.Schiff
