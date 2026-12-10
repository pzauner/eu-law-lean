import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Verbraucherrechte-Richtlinie: Geltungsbereich, Begriffe, Bagatellgrenze und Kernpflichten (Art. 1–4, 6 Abs. 6, 8 Abs. 2, 17, 18, 20, 22 RL 2011/83/EU)

Fassung: Konsolidierte Fassung vom 27. 9. 2026 (`02011L0083-20260927`, einschließlich der
Änderungen durch RL (EU) 2015/2302, RL (EU) 2019/2161, RL (EU) 2023/2673 [Anwendungsbeginn
19. 6. 2026] und RL (EU) 2024/825 [Anwendungsbeginn 27. 9. 2026]) der Richtlinie 2011/83/EU
vom 25. Oktober 2011 über die Rechte der Verbraucher; ergänzend Erstfassung ABl. L 304 vom
22. 11. 2011 (`32011L0083`) ausschließlich für Erwägungsgründe (ErwG 17 und ErwG 28).

Geltungshinweis:
* Die konsolidierte Fassung `02011L0083-20260927` gibt den ab dem 27. 9. 2026 geltenden
  Normtext wieder (u. a. neue Informationspflichten aus RL (EU) 2024/825 inkl. Verweis auf
  Art. 6 Abs. 1 Buchst. la in Art. 8 Abs. 2 sowie Sonderregime für Finanzdienstleistungen im
  Fernabsatz nach Art. 3 Abs. 1b und Widerrufsfunktion nach Art. 11a aus RL (EU) 2023/2673,
  anzuwenden ab dem 19. 6. 2026). Art. 28 Abs. 1 und 2 im konsolidierten Text nennen weiterhin
  den historischen erstmaligen Anwendungsbeginn vom 13. Juni 2014.

Modelliert:
* Art. 1 und Art. 2 Nr. 1, 2, 5 bis 11 und 16: Verbraucher (einschließlich Verträgen mit doppeltem
  Zweck / Dual-Use über `LesartDualUse` im Verhältnis von Art. 2 Nr. 1 zu ErwG 17), Unternehmer
  (privat oder öffentlich, selbst oder über Vertreter), Vertragsarten (Kaufvertrag inkl.
  gemischter Waren- und Dienstleistungsverträge, Dienstleistungsvertrag inkl. digitaler
  Dienstleistungen, nicht-körperliche digitale Inhalte, Wasser/Gas/Strom/Fernwärme) sowie
  Vertriebswege (Geschäftsraum, Fernabsatz, außerhalb von Geschäftsräumen nach Art. 2 Nr. 8
  Buchst. a bis d).
* Art. 3 Abs. 1, 1a, 1b, 2 und 3 Buchst. a bis n: Entgeltlichkeit vs. Bereitstellung
  personenbezogener Daten bei digitalen Inhalten und digitalen Dienstleistungen (Abs. 1a samt
  Rückausnahme für rein leistungs- oder gesetzeserforderliche Verarbeitung), Bereichsausnahmen
  (Abs. 3 Buchst. a bis n), Teil-Rückausnahmen für Pauschalreisen (Buchst. g: u. a. Art. 8
  Abs. 2, Art. 19, 21, 22) und Personenbeförderung (Buchst. k: Art. 8 Abs. 2, Art. 19, 21, 22)
  sowie das abschließende Sonderregime für Fernabsatz-Finanzdienstleistungen (Abs. 1b — ohne
  Art. 8 Abs. 2!).
* Art. 3 Abs. 4 i. V. m. Art. 4 und ErwG 28: 50-EUR-Bagatellgrenze (`≤ 5000` vs. `> 5000` Cent)
  bei außerhalb von Geschäftsräumen geschlossenen Verträgen, mitgliedstaatliche Öffnungsklausel
  zur Nichtanwendung oder Absenkung des Schwellenwerts (z. B. 40 EUR) sowie Lesartenvergleich zur
  Stückelung gleichzeitig geschlossener zusammenhängender Verträge (`LesartBagatellStueckelung`).
* Art. 8 Abs. 2 i. V. m. Art. 6 Abs. 6: „Button-Lösung“ bei elektronischen Fernabsatzverträgen
  mit Zahlungspflicht („zahlungspflichtig bestellen“ oder entsprechende eindeutige Formulierung),
  Rechtsfolge der Nichtbindung des Verbrauchers bei Verstoß gegen UAbs. 2 Satz 3 sowie formale
  Spaltung zwischen UAbs. 1 (hervorgehobene Vorab-Hinweise) und UAbs. 2 Satz 3 (Nichtbindung).
* Art. 17 Abs. 1 und 2, Art. 18, Art. 20 und Art. 22: 30-Tage-Lieferfrist bei Kaufverträgen
  (Standardfrist, Nachfrist- und Sofortrücktrittsrecht bei Lieferverweigerung oder wesentlichem
  Liefertermin), Risikoübergang beim Versendungskauf (physischer Besitz vs. vom Verbraucher
  beauftragter, nicht vom Unternehmer angebotener Beförderer) sowie Verbot voreingestellter
  Zusatzentgelte (Art. 22) mit Erstattungsanspruch.

Lesarten:
* `LesartDualUse` zu Verträgen mit doppeltem Zweck (Art. 2 Nr. 1 vs. ErwG 17):
  `LesartDualUse.wortlautStreng` folgt strikt dem Wortlaut des Art. 2 Nr. 1 („außerhalb ihrer
  gewerblichen … Tätigkeit“), während `LesartDualUse.erwg17NichtUeberwiegend` ErwG 17 und der
  EuGH-Linie (C-570/21) entsprechend die Verbrauchereigenschaft bejaht, wenn der gewerbliche Zweck
  im Gesamtzusammenhang nicht überwiegt.
* `LesartBagatellStueckelung` zur 50-EUR-Grenze des Art. 3 Abs. 4 im Verhältnis zu ErwG 28:
  `LesartBagatellStueckelung.einzelvertrag` prüft allein die Gegenleistung des einzelnen Vertrags
  nach dem Wortlaut des Art. 3 Abs. 4; `LesartBagatellStueckelung.gesamtbetragErwg28` addiert
  gemäß ErwG 28 die Gesamtkosten gleichzeitig geschlossener, sachlich zusammenhängender Verträge.

Nicht modelliert:
* Einzelkatalog der allgemeinen vorvertraglichen Informationspflichten nach Art. 5 (stationär),
  Art. 6 Abs. 1 Buchst. a bis v (Fernabsatz/AGV), Art. 6a (Online-Marktplätze), Art. 16a
  (Finanzdienstleistungen) sowie der harmonisierten Mitteilung/Kennzeichnung nach Art. 22a.
* Formale Besonderheiten für Kleinreparaturen ≤ 200 EUR (Art. 7 Abs. 4), begrenzten
  Darstellungsraum (Art. 8 Abs. 4), Telefonanrufe (Art. 8 Abs. 5 und 6), Zahlungsmittelentgelte
  (Art. 19), Grundtarif bei Kundenhotlines (Art. 21), unbestellte Leistungen (Art. 27) sowie
  Durchsetzung und Bußgelder (Art. 23 und 24).
* Allgemeines nationales Vertragsrecht (Art. 3 Abs. 5) und sektorspezifischer Vorrang anderer
  Unionsrechtsakte im Einzelfall (Art. 3 Abs. 2); unbestimmte Rechtsbegriffe („eindeutige
  Formulierung“, „angemessene zusätzliche Frist“, „wesentlich nach den Umständen“) werden über
  `Option Bool` ehrlich als `.offen` ausgewiesen.
-/

namespace EuLawLean.Verbraucherrechte

open EuLawLean

/-- Richtlinie 2011/83/EU über die Rechte der Verbraucher in der konsolidierten Fassung vom
    27. 9. 2026. -/
def verbraucherrechteRL : Rechtsakt where
  celex := "02011L0083-20260927"
  kurz := "Verbraucherrechte-RL"
  titel := "Richtlinie 2011/83/EU über die Rechte der Verbraucher"
  fassung := "Konsolidierte Fassung vom 27. 9. 2026 inkl. RL (EU) 2015/2302, RL (EU) 2019/2161, RL (EU) 2023/2673 (ab 19. 6. 2026) und RL (EU) 2024/825 (ab 27. 9. 2026); Erwägungsgründe aus Erstfassung 32011L0083"

/-! ## Wörtliche Zitate (`02011L0083-20260927` und `32011L0083`) -/

def art1 : Zitat := zitat "02011L0083-20260927" "Art. 1"
  "Zweck dieser Richtlinie ist es, durch Angleichung bestimmter Aspekte der Rechts- und \
  Verwaltungsvorschriften der Mitgliedstaaten in Bezug auf Verträge, die zwischen Verbrauchern \
  und Unternehmern geschlossen werden, ein hohes Verbraucherschutzniveau zu erreichen und damit \
  zum ordnungsgemäßen Funktionieren des Binnenmarkts beizutragen."

def art2_1 : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 1"
  "„Verbraucher“ jede natürliche Person, die bei von dieser Richtlinie erfassten Verträgen zu \
  Zwecken handelt, die außerhalb ihrer gewerblichen, geschäftlichen, handwerklichen oder \
  beruflichen Tätigkeit liegen;"

def erwg17_dualUse : Zitat := zitat "32011L0083" "ErwG 17"
  "Wird der Vertrag jedoch teilweise für gewerbliche und teilweise für nichtgewerbliche Zwecke \
  abgeschlossen (Verträge mit doppeltem Zweck) und ist der gewerbliche Zweck im \
  Gesamtzusammenhang des Vertrags nicht überwiegend, so sollte diese Person auch als Verbraucher \
  betrachtet werden."

def art2_2 : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 2"
  "„Unternehmer“ jede natürliche oder juristische Person, unabhängig davon, ob letztere \
  öffentlicher oder privater Natur ist, die bei von dieser Richtlinie erfassten Verträgen selbst \
  oder durch eine andere Person, die in ihrem Namen oder Auftrag handelt, zu Zwecken tätig wird, \
  die ihrer gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit zugerechnet \
  werden können;"

def art2_5 : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 5"
  "„Kaufvertrag“ jeden Vertrag, durch den der Unternehmer das Eigentum an Waren an den \
  Verbraucher überträgt oder die Übertragung des Eigentums an dieser Ware zusagt, einschließlich \
  von Verträgen, die sowohl Waren als auch Dienstleistungen zum Gegenstand haben;"

def art2_6 : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 6"
  "„Dienstleistungsvertrag“ jeden Vertrag, der kein Kaufvertrag ist und nach dem der Unternehmer \
  eine Dienstleistung, einschließlich einer digitalen Dienstleistung, für den Verbraucher \
  erbringt oder deren Erbringung zusagt;"

def art2_7 : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 7"
  "„Fernabsatzvertrag“ jeden Vertrag, der zwischen dem Unternehmer und dem Verbraucher ohne \
  gleichzeitige körperliche Anwesenheit des Unternehmers und des Verbrauchers im Rahmen eines für \
  den Fernabsatz organisierten Vertriebs- bzw. Dienstleistungssystems geschlossen wird, wobei bis \
  einschließlich zum Zeitpunkt des Vertragsabschlusses ausschließlich ein oder mehrere \
  Fernkommunikationsmittel verwendet wird/werden;"

def art2_8_a : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 8 Buchst. a"
  "der bei gleichzeitiger körperlicher Anwesenheit des Unternehmers und des Verbrauchers an einem \
  Ort geschlossen wird, der kein Geschäftsraum des Unternehmers ist;"

def art2_8_d : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 8 Buchst. d"
  "der auf einem Ausflug geschlossen wird, der von dem Unternehmer in der Absicht oder mit dem \
  Ergebnis organisiert wurde, dass er für den Verkauf von Waren oder die Erbringung von \
  Dienstleistungen beim Verbraucher wirbt und entsprechende Verträge mit dem Verbraucher \
  abschließt;"

def art2_11 : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 11"
  "„digitale Inhalte“ digitale Inhalte im Sinne von Artikel 2 Nummer 1 der Richtlinie (EU) \
  2019/770 des Europäischen Parlaments und des Rates"

def art2_16 : Zitat := zitat "02011L0083-20260927" "Art. 2 Nr. 16"
  "„digitale Dienstleistung“ eine digitale Dienstleistung im Sinne von Artikel 2 Nummer 2 der \
  Richtlinie (EU) 2019/770;"

def art3_1 : Zitat := zitat "02011L0083-20260927" "Art. 3 Abs. 1"
  "Diese Richtlinie gilt unter den Bedingungen und in dem Umfang, wie sie in ihren Bestimmungen \
  festgelegt sind, für alle Verträge, die zwischen einem Unternehmer und einem Verbraucher \
  geschlossen werden, bei denen der Verbraucher den Preis zahlt oder die Zahlung des Preises \
  zusagt. Sie gilt für Verträge über die Lieferung von Wasser, Gas, Strom oder Fernwärme, \
  einschließlich durch öffentliche Anbieter, sofern diese Güter auf vertraglicher Basis geliefert \
  werden."

def art3_1a : Zitat := zitat "02011L0083-20260927" "Art. 3 Abs. 1a"
  "Diese Richtlinie gilt auch, wenn der Unternehmer dem Verbraucher digitale Inhalte, die nicht \
  auf einem körperlichen Datenträger geliefert werden, bereitstellt oder deren Bereitstellung \
  zusagt oder für den Verbraucher digitale Dienstleistungen bereitstellt oder deren \
  Bereitstellung zusagt und der Verbraucher dem Unternehmer personenbezogene Daten bereitstellt \
  oder deren Bereitstellung zusagt, außer in Fällen, in denen die vom Verbraucher \
  bereitgestellten personenbezogenen Daten durch den Unternehmer ausschließlich zur \
  Bereitstellung digitaler Inhalte, die nicht auf einem körperlichen Datenträger geliefert \
  werden, oder digitaler Dienstleistungen im Einklang mit dieser Richtlinie oder zur Erfüllung \
  von vom Unternehmer einzuhaltenden rechtlichen Anforderungen verarbeitet werden, und der \
  Unternehmer diese Daten zu keinen anderen Zwecken verarbeitet."

def art3_1b : Zitat := zitat "02011L0083-20260927" "Art. 3 Abs. 1b"
  "Für Fernabsatzverträge über die Erbringung von Finanzdienstleistungen, die zwischen einem \
  Unternehmer und einem Verbraucher geschlossen werden, gelten nur die Artikel 1 und 2, Artikel 3 \
  Absätze 2, 5 und 6, Artikel 4, Artikel 6a, Artikel 8 Absatz 6, Artikel 11a, die Artikel 16a bis \
  16e, Artikel 19, die Artikel 21 bis 23, Artikel 24 Absätze 1 und 6, die Artikel 25 bis 27 und \
  Artikel 29."

def art3_3_d : Zitat := zitat "02011L0083-20260927" "Art. 3 Abs. 3 Buchst. d"
  "über Finanzdienstleistungen, die nicht unter Artikel 3 Absatz 1b fallen;"

def art3_3_g : Zitat := zitat "02011L0083-20260927" "Art. 3 Abs. 3 Buchst. g"
  "Artikel 6 Absatz 7, Artikel 8 Absätze 2 und 6 und Artikel 19, Artikel 21 und Artikel 22 der \
  vorliegenden Richtlinie gelten für Pauschalreisen im Sinne des Artikels 3 Nummer 2 der \
  Richtlinie (EU) 2015/2302 in Bezug auf Reisende im Sinne des Artikels 3 Nummer 6 der genannten \
  Richtlinie entsprechend;"

def art3_3_k : Zitat := zitat "02011L0083-20260927" "Art. 3 Abs. 3 Buchst. k"
  "über die Beförderung von Personen mit Ausnahme des Artikels 8 Absatz 2 und der Artikel 19, 21 \
  und 22;"

def art3_4 : Zitat := zitat "02011L0083-20260927" "Art. 3 Abs. 4"
  "Die Mitgliedstaaten können beschließen, diese Richtlinie auf außerhalb von Geschäftsräumen \
  geschlossene Verträge, bei denen die vom Verbraucher zu zahlende Gegenleistung 50 EUR nicht \
  überschreitet, nicht anzuwenden und keine entsprechenden nationalen Bestimmungen \
  aufrechtzuerhalten oder einzuführen. Die Mitgliedstaaten können in den nationalen \
  Rechtsvorschriften einen niedrigeren Schwellenwert festsetzen."

def erwg28_stueckelung : Zitat := zitat "32011L0083" "ErwG 28"
  "Werden zwei oder mehr Verträge, die in Bezug auf ihren Gegenstand zusammenhängen, vom \
  Verbraucher gleichzeitig geschlossen, so sollten deren Gesamtkosten für diesen Schwellenwert \
  maßgebend sein."

def art4 : Zitat := zitat "02011L0083-20260927" "Art. 4"
  "Sofern diese Richtlinie nichts anderes bestimmt, erhalten die Mitgliedstaaten weder von den \
  Bestimmungen dieser Richtlinie abweichende innerstaatliche Rechtsvorschriften aufrecht noch \
  führen sie solche ein; dies gilt auch für strengere oder weniger strenge Rechtsvorschriften \
  zur Gewährleistung eines anderen Verbraucherschutzniveaus."

def art6_6 : Zitat := zitat "02011L0083-20260927" "Art. 6 Abs. 6"
  "Ist der Unternehmer seiner Pflicht zur Information über die zusätzlichen und sonstigen Kosten \
  gemäß Absatz 1 Buchstabe e oder über die Kosten für die Rücksendung der Waren gemäß Absatz 1 \
  Buchstabe i nicht nachgekommen, so hat der Verbraucher die zusätzlichen und sonstigen Kosten \
  nicht zu tragen."

def art8_2_uabs1 : Zitat := zitat "02011L0083-20260927" "Art. 8 Abs. 2 UAbs. 1"
  "Wenn ein auf elektronischem Wege geschlossener Fernabsatzvertrag den Verbraucher zur Zahlung \
  verpflichtet, weist der Unternehmer den Verbraucher klar und in hervorgehobener Weise, und \
  unmittelbar bevor dieser seine Bestellung tätigt, auf die in Artikel 6 Absatz 1 Buchstaben a, e, \
  la, o und p genannten Informationen hin."

def art8_2_uabs2 : Zitat := zitat "02011L0083-20260927" "Art. 8 Abs. 2 UAbs. 2"
  "Der Unternehmer sorgt dafür, dass der Verbraucher bei der Bestellung ausdrücklich bestätigt, \
  dass die Bestellung mit einer Zahlungsverpflichtung verbunden ist. Wenn der Bestellvorgang die \
  Aktivierung einer Schaltfläche oder eine ähnliche Funktion umfasst, ist diese Schaltfläche oder \
  entsprechende Funktion gut lesbar ausschließlich mit den Worten „zahlungspflichtig bestellen“ \
  oder einer entsprechenden eindeutigen Formulierung zu kennzeichnen, die den Verbraucher darauf \
  hinweist, dass die Bestellung mit einer Zahlungsverpflichtung gegenüber dem Unternehmer \
  verbunden ist. Wenn der Unternehmer diesen Unterabsatz nicht einhält, ist der Verbraucher durch \
  den Vertrag oder die Bestellung nicht gebunden."

def art17_1 : Zitat := zitat "02011L0083-20260927" "Art. 17 Abs. 1"
  "Die Artikel 18 und 20 gelten für Kaufverträge. Diese Artikel gelten nicht für Verträge über \
  die Lieferung von Wasser, Gas oder Strom, wenn sie nicht in einem begrenzten Volumen oder in \
  einer bestimmten Menge zum Verkauf angeboten werden, von Fernwärme oder von digitalen Inhalten, \
  die nicht auf einem körperlichen Datenträger geliefert werden."

def art17_2 : Zitat := zitat "02011L0083-20260927" "Art. 17 Abs. 2"
  "Die Artikel 19, 21 und 22 finden auf Kauf- und Dienstleistungsverträge und Verträge über die \
  Lieferung von Wasser, Gas, Strom, Fernwärme oder digitalen Inhalten Anwendung."

def art18_1 : Zitat := zitat "02011L0083-20260927" "Art. 18 Abs. 1"
  "Sofern die Vertragsparteien hinsichtlich des Zeitpunkts der Lieferung nichts anderes \
  vereinbart haben, liefert der Unternehmer die Waren, indem er den physischen Besitz an den \
  Waren oder die Kontrolle über die Waren dem Verbraucher unverzüglich, jedoch nicht später als \
  dreißig Tage nach Vertragsabschluss, überträgt."

def art18_2 : Zitat := zitat "02011L0083-20260927" "Art. 18 Abs. 2"
  "Ist der Unternehmer seiner Pflicht zur Lieferung der Waren zu dem mit dem Verbraucher \
  vereinbarten Zeitpunkt oder innerhalb der in Absatz 1 genannten Frist nicht nachgekommen, so \
  fordert ihn der Verbraucher auf, die Lieferung innerhalb einer den Umständen angemessenen \
  zusätzlichen Frist vorzunehmen. Liefert der Unternehmer die Waren nicht innerhalb dieser \
  zusätzlichen Frist, so ist der Verbraucher berechtigt, vom Vertrag zurückzutreten."

def art18_2_uabs2 : Zitat := zitat "02011L0083-20260927" "Art. 18 Abs. 2 UAbs. 2"
  "Unterabsatz 1 gilt nicht für Kaufverträge, wenn sich der Unternehmer geweigert hat, die Waren \
  zu liefern, oder wenn die Lieferung innerhalb der vereinbarten Frist unter Berücksichtigung \
  aller den Vertragsabschluss begleitenden Umstände wesentlich ist oder wenn der Verbraucher dem \
  Unternehmer vor Vertragsabschluss mitteilt, dass die Lieferung bis zu einem bestimmten Datum \
  oder an einem bestimmten Tag wesentlich ist. In diesen Fällen ist der Verbraucher berechtigt, \
  sofort vom Vertrag zurückzutreten, wenn der Unternehmer die Waren nicht zu dem mit dem \
  Verbraucher vereinbarten Zeitpunkt oder innerhalb der Frist gemäß Absatz 1 liefert."

def art20 : Zitat := zitat "02011L0083-20260927" "Art. 20"
  "Bei Verträgen, bei denen der Unternehmer die Waren an den Verbraucher versendet, geht das \
  Risiko für einen Verlust oder eine Beschädigung der Waren auf den Verbraucher über, wenn er \
  oder ein vom Verbraucher benannter Dritter, der nicht der Beförderer ist, die Waren in Besitz \
  genommen hat. Unbeschadet der Rechte des Verbrauchers gegenüber dem Beförderer geht das Risiko \
  mit der Übergabe an den Beförderer jedoch auf den Verbraucher über, wenn der Beförderer vom \
  Verbraucher mit der Beförderung der Waren beauftragt wurde und diese Option nicht vom \
  Unternehmer angeboten wurde."

def art22 : Zitat := zitat "02011L0083-20260927" "Art. 22"
  "Bevor der Verbraucher durch den Vertrag oder das Angebot gebunden ist, hat der Unternehmer die \
  ausdrückliche Zustimmung des Verbrauchers zu jeder Extrazahlung einzuholen, die über das \
  vereinbarte Entgelt für die Hauptleistungspflicht des Unternehmers hinausgeht. Hat der \
  Unternehmer vom Verbraucher keine ausdrückliche Zustimmung eingeholt, sondern sie dadurch \
  herbeigeführt, dass er Voreinstellungen verwendet hat, die vom Verbraucher abgelehnt werden \
  müssen, wenn er die zusätzliche Zahlung vermeiden will, so hat der Verbraucher Anspruch auf \
  Erstattung dieser Zahlung."

/-! ## Persönlicher Anwendungsbereich: Verbraucher und Unternehmer (Art. 2 Nr. 1–2, ErwG 17) -/

/-- Rechtspersönlichkeit einer Vertragspartei (Art. 2 Nr. 1 und 2). -/
inductive Rechtsform where
  | natuerlichePerson
  | juristischePersonPrivat
  | juristischePersonOeffentlich
deriving DecidableEq, Repr

/-- Zweckrichtung des Handelns einer natürlichen Person bei Vertragsschluss (inkl. Dual-Use nach
    ErwG 17). -/
inductive Handlungszweck where
  | reinPrivat
  | gemischtGewerblichNichtUeberwiegend
  | gemischtGewerblichUeberwiegend
  | gemischtSchwerpunktUnklar
  | reinGewerblich
deriving DecidableEq, Repr

/-- Lesarten zur Einordnung von Verträgen mit doppeltem Zweck (Dual-Use):
    * `wortlautStreng`: strenger Wortlaut des Art. 2 Nr. 1 („Zwecke, die außerhalb … liegen“).
    * `erwg17NichtUeberwiegend`: ErwG 17 und EuGH-Linie (C-570/21) — Verbrauchereigenschaft bleibt
      erhalten, sofern der gewerbliche Zweck im Gesamtzusammenhang nicht überwiegt. -/
inductive LesartDualUse where
  | wortlautStreng
  | erwg17NichtUeberwiegend
deriving DecidableEq, Repr

/-- Art. 2 Nr. 1 i. V. m. ErwG 17: Ist die Partei Verbraucher im Sinne der Richtlinie? -/
def istVerbraucher (l : LesartDualUse) (rf : Rechtsform) (zweck : Handlungszweck) : Ergebnis :=
  match rf with
  | .juristischePersonPrivat | .juristischePersonOeffentlich => .nein
  | .natuerlichePerson =>
    match zweck with
    | .reinPrivat => .ja
    | .reinGewerblich => .nein
    | .gemischtGewerblichUeberwiegend => .nein
    | .gemischtGewerblichNichtUeberwiegend =>
      match l with
      | .wortlautStreng => .nein
      | .erwg17NichtUeberwiegend => .ja
    | .gemischtSchwerpunktUnklar =>
      match l with
      | .wortlautStreng => .nein
      | .erwg17NichtUeberwiegend => .offen

/-- Art. 2 Nr. 2: Ist die Partei Unternehmer (unabhängig von privater oder öffentlicher Rechtsform,
    selbst oder über eine in ihrem Namen oder Auftrag handelnde Person)? -/
def istUnternehmer (_rf : Rechtsform) (gewerblicheTaetigkeit : Option Bool) : Ergebnis :=
  match gewerblicheTaetigkeit with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Vertragsarten, Vertriebswege und Gegenleistung (Art. 2 Nr. 5–11, 16; Art. 3 Abs. 1, 1a) -/

/-- Hauptkategorien der von der Richtlinie geregelten Verträge (Art. 2 Nr. 5, 6, 11, 16;
    Art. 3 Abs. 1 und 1a; Art. 17 Abs. 1). -/
inductive Vertragsart where
  /-- Kaufvertrag über Waren (einschließlich gemischter Waren- und Dienstleistungsverträge, Art. 2
      Nr. 5). -/
  | kaufvertrag
  /-- Klassischer Dienstleistungsvertrag (kein Kaufvertrag, Art. 2 Nr. 6). -/
  | dienstleistungsvertrag
  /-- Digitale Dienstleistung (Unterfall des Dienstleistungsvertrags nach Art. 2 Nr. 6 und 16,
      eigenständig wegen Art. 3 Abs. 1a modelliert). -/
  | digitaleDienstleistung
  /-- Bereitstellung digitaler Inhalte, die nicht auf einem körperlichen Datenträger geliefert
      werden (Art. 2 Nr. 11, Art. 3 Abs. 1a). -/
  | digitaleInhalteNichtKoerperlich
  /-- Lieferung von Wasser, Gas oder Strom (nicht in begrenztem Volumen / bestimmter Menge) oder
      Fernwärme (Art. 3 Abs. 1 Satz 2, Art. 17 Abs. 1). -/
  | versorgungUnbegrenztOderFernwaerme
deriving DecidableEq, Repr

/-- Varianten eines außerhalb von Geschäftsräumen geschlossenen Vertrags (Art. 2 Nr. 8
    Buchst. a bis d) einschließlich der für Art. 9 Abs. 1a und Art. 16 Abs. 2 relevanten
    Konstellationen (unerbetener Hausbesuch / organisierter Ausflug). -/
inductive AgvVariante where
  | abschlussAusserhalb (unerbetenerHausbesuch : Bool)
  | angebotAusserhalb (unerbetenerHausbesuch : Bool)
  | unmittelbarerAnschlussNachAnsprache
  | organisierterAusflug
deriving DecidableEq, Repr

/-- Vertriebsweg des Vertrags (Art. 2 Nr. 7, 8 und 9). -/
inductive Vertriebsweg where
  | geschaeftsraum
  | fernabsatz (elektronisch : Bool) (onlineBenutzeroberflaeche : Bool)
  | ausserhalbGeschaeftsraeume (variante : AgvVariante)
deriving DecidableEq, Repr

/-- Liegt ein Fernabsatzvertrag oder ein außerhalb von Geschäftsräumen geschlossener Vertrag vor? -/
def istFernabsatzOderAGV : Vertriebsweg → Bool
  | .geschaeftsraum => false
  | .fernabsatz _ _ => true
  | .ausserhalbGeschaeftsraeume _ => true

/-- Liegt ein Fernabsatzvertrag vor? -/
def istFernabsatz : Vertriebsweg → Bool
  | .fernabsatz _ _ => true
  | _ => false

/-- Liegt ein Vertrag im Zusammenhang mit einem unerbetenen Besuch in der Wohnung des Verbrauchers
    oder einem vom Unternehmer organisierten Ausflug vor (Art. 9 Abs. 1a, Art. 16 Abs. 2)? -/
def istUnerbetenerBesuchOderAusflug : Vertriebsweg → Bool
  | .ausserhalbGeschaeftsraeume (.abschlussAusserhalb true) => true
  | .ausserhalbGeschaeftsraeume (.angebotAusserhalb true) => true
  | .ausserhalbGeschaeftsraeume .organisierterAusflug => true
  | _ => false

/-- Gegenleistung des Verbrauchers nach Art. 3 Abs. 1 (Geldpreis) und Art. 3 Abs. 1a
    (Bereitstellung personenbezogener Daten bei digitalen Inhalten oder digitalen Diensten). -/
inductive Gegenleistung where
  /-- Verbraucher zahlt einen Preis oder sagt dessen Zahlung zu (in Euro-Cent). -/
  | geldpreis (betragCent : Nat)
  /-- Verbraucher stellt personenbezogene Daten bereit oder sagt dies zu; `nurFuerLeistungOderGesetz`
      bildet die Rückausnahme in Art. 3 Abs. 1a (ausschließliche Verarbeitung zur Bereitstellung
      oder Erfüllung rechtlicher Anforderungen) ab. -/
  | personenbezogeneDaten (nurFuerLeistungOderGesetz : Bool)
  /-- Weder Geldpreis noch erfasste Datenbereitstellung. -/
  | keine
deriving DecidableEq, Repr

/-- Verpflichtet der Vertrag den Verbraucher zur Zahlung eines Preises (relevant u. a. für Art. 8
    Abs. 2, Art. 7 Abs. 3, Art. 8 Abs. 8, Art. 16 Buchst. a und Buchst. m)? -/
def verpflichtetZurZahlung : Gegenleistung → Bool
  | .geldpreis c => c > 0
  | .personenbezogeneDaten _ => false
  | .keine => false

/-- Erfasst Art. 3 Abs. 1 oder Abs. 1a die Gegenleistung für die jeweilige Vertragsart? -/
def gegenleistungErfasst (art : Vertragsart) (g : Gegenleistung) : Bool :=
  match art, g with
  | _, .geldpreis c => c > 0
  | .digitaleInhalteNichtKoerperlich, .personenbezogeneDaten false => true
  | .digitaleDienstleistung, .personenbezogeneDaten false => true
  | _, _ => false

/-! ## Bereichsausnahmen (Art. 3 Abs. 1b und Abs. 3) und Bagatellgrenze (Art. 3 Abs. 4) -/

/-- Sachbereich des Vertrags zur Prüfung der Bereichsausnahmen nach Art. 3 Abs. 3 Buchst. a bis n
    und des Sonderregimes nach Art. 3 Abs. 1b. -/
inductive Sachbereich where
  | allgemein
  | sozialeDienstleistung
  | gesundheitsdienstleistung
  | gluecksspiel
  | finanzdienstleistung
  | immobilienrechte
  | neubauUmbauWohnraummiete
  | pauschalreise
  | teilzeitnutzungRL2008_122
  | oeffentlicherAmtstraeger
  | alltagslieferungRegelmaessig
  | personenbefoerderung
  | warenautomat
  | telekomEinzelverbindung
  | zwangsvollstreckung
deriving DecidableEq, Repr

/-- Geltungsmodus der Richtlinie nach Art. 3 Abs. 1b und Abs. 3. -/
inductive GeltungsModus where
  /-- Voller Geltungsbereich der Richtlinie (Kapitel I–V je nach Vertriebsweg und Vertragsart). -/
  | voll
  /-- Abschließendes Sonderregime des Art. 3 Abs. 1b für Fernabsatzverträge über
      Finanzdienstleistungen (Art. 1–2, 3(2,5,6), 4, 6a, 8(6), 11a, 16a–16e, 19, 21–23, 24(1,6),
      25–27, 29 — ausdrücklich ohne Art. 8 Abs. 2!). -/
  | sonderregimeFinanzFernabsatz
  /-- Teilgeltung nach Art. 3 Abs. 3 Buchst. g für Pauschalreisen (Art. 6 Abs. 7, Art. 8 Abs. 2
      und 6, Art. 19, 21, 22). -/
  | teilgeltungPauschalreise
  /-- Teilgeltung nach Art. 3 Abs. 3 Buchst. k für Personenbeförderung (Art. 8 Abs. 2, Art. 19,
      21, 22). -/
  | teilgeltungPersonenbefoerderung
  /-- Vollständig vom Geltungsbereich der Richtlinie ausgenommen. -/
  | ausgeschlossen
deriving DecidableEq, Repr

/-- Ermittelt den Geltungsmodus nach Art. 3 Abs. 1, 1a, 1b und 3 für einen B2C-Vertrag. -/
def geltungsModus (bereich : Sachbereich) (art : Vertragsart) (weg : Vertriebsweg)
    (g : Gegenleistung) : GeltungsModus :=
  if !gegenleistungErfasst art g then
    .ausgeschlossen
  else
    match bereich with
    | .allgemein => .voll
    | .finanzdienstleistung =>
      if istFernabsatz weg then .sonderregimeFinanzFernabsatz else .ausgeschlossen
    | .pauschalreise => .teilgeltungPauschalreise
    | .personenbefoerderung => .teilgeltungPersonenbefoerderung
    | .sozialeDienstleistung | .gesundheitsdienstleistung | .gluecksspiel
    | .immobilienrechte | .neubauUmbauWohnraummiete | .teilzeitnutzungRL2008_122
    | .oeffentlicherAmtstraeger | .alltagslieferungRegelmaessig | .warenautomat
    | .telekomEinzelverbindung | .zwangsvollstreckung => .ausgeschlossen

/-- Unionsrechtliche Obergrenze der Bagatellausnahme bei Außergeschäftsraumverträgen nach
    Art. 3 Abs. 4: 50 EUR = 5000 Cent („50 EUR nicht überschreitet“, also `≤ 5000`). -/
def bagatellObergrenzeCent : Nat := 5000

/-- Mitgliedstaatliche Ausübung der Öffnungsklausel in Art. 3 Abs. 4 (Absenkung unter 50 EUR
    zulässig, Überschreitung unionsrechtswidrig wegen Art. 4). -/
inductive MitgliedstaatBagatellOption where
  /-- Mitgliedstaat macht von Art. 3 Abs. 4 keinen Gebrauch (Richtlinie gilt ab 1 Cent). -/
  | keineAusnahme
  /-- Mitgliedstaat schließt AGV bis einschließlich `schwelleCent` aus (zulässig für `≤ 5000`). -/
  | ausnahmeMitSchwelle (schwelleCent : Nat)
  /-- Nationale Umsetzung nicht bekannt oder nicht übergeben. -/
  | unbekannt
deriving DecidableEq, Repr

/-- Lesarten zur Frage, ob mehrere gleichzeitig geschlossene, sachlich zusammenhängende Verträge
    für die 50-EUR-Bagatellgrenze addiert werden (Art. 3 Abs. 4 vs. ErwG 28):
    * `einzelvertrag`: alleinige Prüfung des Einzelvertrags nach dem Wortlaut von Art. 3 Abs. 4.
    * `gesamtbetragErwg28`: Zusammenrechnung nach ErwG 28 Satz 4. -/
inductive LesartBagatellStueckelung where
  | einzelvertrag
  | gesamtbetragErwg28
deriving DecidableEq, Repr

/-- Art. 3 Abs. 4 i. V. m. ErwG 28: Greift die mitgliedstaatliche Bagatellausnahme für einen
    außerhalb von Geschäftsräumen geschlossenen Vertrag?
    * Bei Fernabsatz- und Geschäftsraumverträgen stets `.nein`.
    * Bei einer maßgeblichen Gegenleistung `> 5000` Cent (> 50 EUR) unionsrechtlich stets `.nein`.
    * Bei `≤ 5000` Cent richtet sich die Ausnahme nach der mitgliedstaatlichen Umsetzung
      (`.offen` bei `.unbekannt` oder bei unionsrechtswidriger Schwelle `> 5000`). -/
def art3Abs4BagatellAusnahme (l : LesartBagatellStueckelung) (weg : Vertriebsweg)
    (opt : MitgliedstaatBagatellOption) (einzelBetragCent zusammenhaengendGesamtCent : Nat) :
    Ergebnis :=
  match weg with
  | .ausserhalbGeschaeftsraeume _ =>
    let massgeblicherBetrag :=
      match l with
      | .einzelvertrag => einzelBetragCent
      | .gesamtbetragErwg28 => Nat.max einzelBetragCent zusammenhaengendGesamtCent
    if massgeblicherBetrag > bagatellObergrenzeCent then
      .nein
    else
      match opt with
      | .keineAusnahme => .nein
      | .ausnahmeMitSchwelle s =>
        if s > bagatellObergrenzeCent then .offen
        else if massgeblicherBetrag ≤ s then .ja
        else .nein
      | .unbekannt => .offen
  | .geschaeftsraum | .fernabsatz _ _ => .nein

/-! ## Formale Pflichten im elektronischen Geschäftsverkehr: Button-Lösung (Art. 8 Abs. 2) -/

/-- Ist die Button-Lösung nach Art. 8 Abs. 2 anwendbar?
    Sie gilt für auf elektronischem Wege geschlossene Fernabsatzverträge mit Zahlungspflicht im
    vollen Geltungsbereich sowie kraft ausdrücklicher Rückausnahmen bei Pauschalreisen
    (Art. 3 Abs. 3 Buchst. g) und Personenbeförderung (Art. 3 Abs. 3 Buchst. k) — nicht jedoch
    bei Fernabsatz-Finanzdienstleistungen (fehlt in der abschließenden Aufzählung des Art. 3
    Abs. 1b!) und nicht bei rein datenbezahlten Verträgen ohne Zahlungspflicht (Art. 3 Abs. 1a). -/
def art8Abs2Anwendbar (modus : GeltungsModus) (weg : Vertriebsweg) (g : Gegenleistung) : Bool :=
  let modusErfasst :=
    match modus with
    | .voll | .teilgeltungPauschalreise | .teilgeltungPersonenbefoerderung => true
    | .sonderregimeFinanzFernabsatz | .ausgeschlossen => false
  let elektronischerFernabsatz :=
    match weg with
    | .fernabsatz true _ => true
    | _ => false
  modusErfasst && elektronischerFernabsatz && verpflichtetZurZahlung g

/-- Prüfpunkte der Button-Lösung nach Art. 8 Abs. 2 UAbs. 1 und UAbs. 2. -/
structure ButtonLoesungPruefung where
  /-- UAbs. 1: Klarer, hervorgehobener Hinweis unmittelbar vor Bestellung auf Art. 6 Abs. 1
      Buchst. a, e, la, o und p. -/
  hervorgehobenePflichtinfos : Option Bool
  /-- UAbs. 2 Satz 1: Ausdrückliche Bestätigung des Verbrauchers, dass die Bestellung mit einer
      Zahlungsverpflichtung verbunden ist. -/
  ausdruecklicheBestaetigungZahlungspflicht : Bool
  /-- UAbs. 2 Satz 2: Umfasst der Bestellvorgang die Aktivierung einer Schaltfläche oder
      ähnlichen Funktion? -/
  mitSchaltflaeche : Bool
  /-- UAbs. 2 Satz 2: Schaltfläche gut lesbar ausschließlich mit „zahlungspflichtig bestellen“
      oder einer entsprechenden eindeutigen Formulierung gekennzeichnet (`none` bei unklarer
      alternativer Formulierung). -/
  schaltflaecheEindeutigGekennzeichnet : Option Bool
deriving DecidableEq, Repr

/-- Prüft isoliert die Einhaltung von Art. 8 Abs. 2 UAbs. 2 (Bestätigung und Schaltfläche). -/
def art8Abs2Uabs2Eingehalten (p : ButtonLoesungPruefung) : Ergebnis :=
  if !p.ausdruecklicheBestaetigungZahlungspflicht then
    .nein
  else if !p.mitSchaltflaeche then
    .ja
  else
    match p.schaltflaecheEindeutigGekennzeichnet with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 8 Abs. 2 UAbs. 2 Satz 3: Löst die Richtlinie die zwingende Rechtsfolge aus, dass der
    Verbraucher durch den Vertrag oder die Bestellung **nicht gebunden** ist?
    * `.ja`: Art. 8 Abs. 2 anwendbar und UAbs. 2 verletzt → Verbraucher kraft UAbs. 2 Satz 3
      zwingend nicht gebunden.
    * `.nein`: Art. 8 Abs. 2 nicht anwendbar oder UAbs. 2 eingehalten → Art. 8 Abs. 2 UAbs. 2
      Satz 3 löst keine Nichtbindung aus (auch nicht bei isoliertem Verstoß gegen UAbs. 1;
      sonstige Unwirksamkeitsgründe nach nationalem Vertragsrecht bleiben gemäß Art. 3 Abs. 5
      unberührt).
    * `.offen`: Anwendbar, aber Eindeutigkeit der Schaltflächenbeschriftung nicht geklärt. -/
def art8Abs2VerbraucherNichtGebunden (modus : GeltungsModus) (weg : Vertriebsweg)
    (g : Gegenleistung) (p : ButtonLoesungPruefung) : Ergebnis :=
  if !art8Abs2Anwendbar modus weg g then
    .nein
  else
    match art8Abs2Uabs2Eingehalten p with
    | .nein => .ja
    | .ja => .nein
    | .offen => .offen

/-- Prüft die vollständige Einhaltung von Art. 8 Abs. 2 (sowohl UAbs. 1 als auch UAbs. 2). -/
def art8Abs2VollstaendigEingehalten (p : ButtonLoesungPruefung) : Ergebnis :=
  match art8Abs2Uabs2Eingehalten p, p.hervorgehobenePflichtinfos with
  | .nein, _ => .nein
  | _, some false => .nein
  | .ja, some true => .ja
  | _, _ => .offen

/-! ## Kapitel IV: Lieferfrist (Art. 18), Risikoübergang (Art. 20) und Zusatzentgelte (Art. 22) -/

/-- Gesetzliche Standard-Lieferfrist bei Kaufverträgen mangels abweichender Vereinbarung nach
    Art. 18 Abs. 1: 30 Tage nach Vertragsabschluss. -/
def lieferfristStandardTage : Nat := 30

/-- Art. 17 Abs. 1: Gelten die Art. 18 (Lieferung) und Art. 20 (Risikoübergang)?
    Nur für Kaufverträge im vollen Geltungsbereich — nicht für Wasser/Gas/Strom (unbegrenzt),
    Fernwärme, nicht-körperliche digitale Inhalte oder reine Dienstleistungen. -/
def art18Und20Anwendbar (modus : GeltungsModus) (art : Vertragsart) : Bool :=
  modus == .voll && art == .kaufvertrag

/-- Art. 18 Abs. 1: Ist die Lieferung rechtzeitig (spätestens zum vereinbarten Zeitpunkt bzw.
    innerhalb von 30 Tagen nach Vertragsabschluss)? -/
def lieferungRechtzeitig (vereinbarteFristTage : Option Nat) (tatsaechlicheTage : Nat) : Bool :=
  tatsaechlicheTage ≤ vereinbarteFristTage.getD lieferfristStandardTage

/-- Sachverhalt eines Lieferverzugs nach Art. 18 Abs. 2. -/
structure LieferverzugFall where
  vereinbarteFristTage : Option Nat
  verstricheneTageOhneLieferung : Nat
  unternehmerHatLieferungVerweigert : Bool
  lieferterminNachUmstaendenWesentlich : Option Bool
  wesentlicherTerminVorVertragMitgeteilt : Bool
  nachfristGesetztUndFruchtlosAbgelaufen : Bool
  nachfristAngemessen : Option Bool
deriving DecidableEq, Repr

/-- Art. 18 Abs. 2: Besteht ein Rücktrittsrecht des Verbrauchers wegen Lieferverzugs?
    * Ohne Fristüberschreitung (Abs. 1) → `.nein`.
    * Bei Lieferverweigerung, vorab mitgeteiltem wesentlichem Termin oder nach den Umständen
      wesentlichem Liefertermin (Abs. 2 UAbs. 2) → sofort `.ja` (ohne Nachfrist).
    * Im Regelfall (Abs. 2 UAbs. 1) → `.ja` erst nach fruchtlosem Ablauf einer angemessenen
      Nachfrist. -/
def ruecktrittWegenLieferverzug (modus : GeltungsModus) (art : Vertragsart)
    (f : LieferverzugFall) : Ergebnis :=
  if !art18Und20Anwendbar modus art then
    .offen
  else if lieferungRechtzeitig f.vereinbarteFristTage f.verstricheneTageOhneLieferung then
    .nein
  else if f.unternehmerHatLieferungVerweigert || f.wesentlicherTerminVorVertragMitgeteilt ||
      f.lieferterminNachUmstaendenWesentlich == some true then
    .ja
  else if f.nachfristGesetztUndFruchtlosAbgelaufen then
    match f.nachfristAngemessen with
    | some true => .ja
    | some false =>
      match f.lieferterminNachUmstaendenWesentlich with
      | none => .offen
      | some false => .nein
      | some true => .ja
    | none => .offen
  else
    match f.lieferterminNachUmstaendenWesentlich with
    | none => .offen
    | some false => .nein
    | some true => .ja

/-- Sachverhalt für den Risikoübergang beim Versendungskauf nach Art. 20. -/
structure VersendungLage where
  /-- Verbraucher oder ein vom Verbraucher benannter Dritter (nicht der Beförderer) hat die
      Waren in physischen Besitz genommen. -/
  besitzDurchVerbraucherOderDritten : Bool
  /-- Waren wurden bereits an den Beförderer übergeben. -/
  uebergabeAnBefoerderer : Bool
  /-- Beförderer wurde vom Verbraucher mit der Beförderung beauftragt. -/
  befoerdererVomVerbraucherBeauftragt : Bool
  /-- Diese Beförderungsoption wurde vom Unternehmer angeboten. -/
  optionVomUnternehmerAngeboten : Bool
deriving DecidableEq, Repr

/-- Art. 20 i. V. m. Art. 17 Abs. 1: Ist das Risiko für Verlust oder Beschädigung der versendeten
    Waren bereits auf den Verbraucher übergegangen?
    * Grundsatz (Satz 1): Übergang erst mit Besitzergreifung durch Verbraucher oder benannten
      Dritten (≠ Beförderer).
    * Ausnahme (Satz 2): Vorverlagerter Übergang mit Übergabe an den Beförderer, wenn dieser vom
      Verbraucher beauftragt wurde UND diese Option nicht vom Unternehmer angeboten war. -/
def risikoAufVerbraucherUebergegangen (modus : GeltungsModus) (art : Vertragsart)
    (l : VersendungLage) : Ergebnis :=
  if !art18Und20Anwendbar modus art then
    .offen
  else if l.besitzDurchVerbraucherOderDritten then
    .ja
  else if l.uebergabeAnBefoerderer && l.befoerdererVomVerbraucherBeauftragt &&
      !l.optionVomUnternehmerAngeboten then
    .ja
  else
    .nein

/-- Art. 22 i. V. m. Art. 17 Abs. 2, Art. 3 Abs. 1b und Art. 3 Abs. 3 Buchst. g, k: Gilt das
    Verbot voreingestellter Zusatzentgelte? -/
def art22Anwendbar (modus : GeltungsModus) : Bool :=
  modus != .ausgeschlossen

/-- Art. 22: Besteht ein unionsrechtlicher Erstattungsanspruch des Verbrauchers für eine
    Extrazahlung über das vereinbarte Hauptleistungsentgelt hinaus? -/
def zusatzentgeltErstattungsanspruch (modus : GeltungsModus) (ueberHauptleistungHinaus : Bool)
    (ausdruecklicheZustimmungVorBindung : Bool) (durchVoreinstellungHerbeigefuehrt : Bool) :
    Ergebnis :=
  if !art22Anwendbar modus || !ueberHauptleistungHinaus then
    .nein
  else if ausdruecklicheZustimmungVorBindung then
    .nein
  else if durchVoreinstellungHerbeigefuehrt then
    .ja
  else
    .offen

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 2 Nr. 1 i. V. m. ErwG 17: Verbraucher- und Unternehmerbegriff einschließlich
    Lesartendivergenz bei Dual-Use-Verträgen mit nicht überwiegendem gewerblichem Zweck. -/
theorem art2_verbraucher_und_dual_use_lesarten :
    -- Reine Privatperson vs. juristische Person
    istVerbraucher .erwg17NichtUeberwiegend .natuerlichePerson .reinPrivat = .ja ∧
    istVerbraucher .erwg17NichtUeberwiegend .juristischePersonPrivat .reinPrivat = .nein ∧
    istVerbraucher .erwg17NichtUeberwiegend .juristischePersonOeffentlich .reinPrivat = .nein ∧
    -- Dual-Use mit nicht überwiegendem gewerblichem Zweck: Lesartendivergenz (Art. 2 Nr. 1 vs. ErwG 17)
    istVerbraucher .wortlautStreng .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .nein ∧
    istVerbraucher .erwg17NichtUeberwiegend .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .ja ∧
    -- Überwiegender gewerblicher Zweck → unter beiden Lesarten kein Verbraucher
    istVerbraucher .erwg17NichtUeberwiegend .natuerlichePerson .gemischtGewerblichUeberwiegend = .nein ∧
    -- Unklarer Schwerpunkt unter ErwG-17-Lesart ehrlich offen
    istVerbraucher .erwg17NichtUeberwiegend .natuerlichePerson .gemischtSchwerpunktUnklar = .offen ∧
    -- Unternehmer kann auch eine juristische Person des öffentlichen Rechts sein (Art. 2 Nr. 2)
    istUnternehmer .juristischePersonOeffentlich (some true) = .ja ∧
    istUnternehmer .natuerlichePerson (some false) = .nein ∧
    istUnternehmer .natuerlichePerson none = .offen := by
  decide

/-- Art. 3 Abs. 1, 1a, 1b und 3: Geldpreis vs. Bezahlung mit personenbezogenen Daten,
    Bereichsausnahmen und Teil-Rückausnahmen (Pauschalreisen, Personenbeförderung,
    Fernabsatz-Finanzdienstleistungen). -/
theorem art3_geltung_und_bereichsausnahmen :
    let web := Vertriebsweg.fernabsatz true true
    -- Geldpreis und Datenbezahlung (Art. 3 Abs. 1 und Abs. 1a)
    geltungsModus .allgemein .kaufvertrag web (.geldpreis 2500) = .voll ∧
    geltungsModus .allgemein .digitaleInhalteNichtKoerperlich web (.personenbezogeneDaten false) = .voll ∧
    geltungsModus .allgemein .digitaleDienstleistung web (.personenbezogeneDaten false) = .voll ∧
    -- Rückausnahme Art. 3 Abs. 1a: Datenverarbeitung nur zur Bereitstellung/Gesetzeserfüllung → ausgeschlossen
    geltungsModus .allgemein .digitaleInhalteNichtKoerperlich web (.personenbezogeneDaten true) = .ausgeschlossen ∧
    -- Kaufvertrag „gegen Daten“ fällt nicht unter Art. 3 Abs. 1a
    geltungsModus .allgemein .kaufvertrag web (.personenbezogeneDaten false) = .ausgeschlossen ∧
    -- Finanzdienstleistungen: im Fernabsatz Sonderregime Abs. 1b, stationär/AGV ausgeschlossen (Abs. 3 Buchst. d)
    geltungsModus .finanzdienstleistung .dienstleistungsvertrag web (.geldpreis 10000) = .sonderregimeFinanzFernabsatz ∧
    geltungsModus .finanzdienstleistung .dienstleistungsvertrag
      (.ausserhalbGeschaeftsraeume (.abschlussAusserhalb false)) (.geldpreis 10000) = .ausgeschlossen ∧
    -- Pauschalreisen und Personenbeförderung mit ausdrücklicher Teilgeltung (Buchst. g und k)
    geltungsModus .pauschalreise .dienstleistungsvertrag web (.geldpreis 120000) = .teilgeltungPauschalreise ∧
    geltungsModus .personenbefoerderung .dienstleistungsvertrag web (.geldpreis 5000) = .teilgeltungPersonenbefoerderung ∧
    -- Vollständige Bereichsausnahmen (z. B. Glücksspiel, Immobilien)
    geltungsModus .gluecksspiel .dienstleistungsvertrag web (.geldpreis 2000) = .ausgeschlossen ∧
    geltungsModus .immobilienrechte .kaufvertrag web (.geldpreis 50000000) = .ausgeschlossen := by
  decide

/-- Art. 3 Abs. 4 i. V. m. ErwG 28: Beidseitige Grenzfälle der 50-EUR-Bagatellgrenze
    (`5000` vs. `5001` Cent), mitgliedstaatliche Absenkung (40 EUR: `4000` vs. `4001` Cent),
    Unanwendbarkeit im Fernabsatz sowie Lesartendivergenz bei Stückelung (2 × 30 EUR). -/
theorem art3_4_bagatellgrenze_und_stueckelung :
    let agv := Vertriebsweg.ausserhalbGeschaeftsraeume (.abschlussAusserhalb false)
    let web := Vertriebsweg.fernabsatz true true
    -- Beidseitiger Schwellensprung an der 50-EUR-Obergrenze (`5000` vs. `5001` Cent)
    art3Abs4BagatellAusnahme .einzelvertrag agv (.ausnahmeMitSchwelle 5000) 5000 5000 = .ja ∧
    art3Abs4BagatellAusnahme .einzelvertrag agv (.ausnahmeMitSchwelle 5000) 5001 5001 = .nein ∧
    -- Mitgliedstaatliche Absenkung auf 40 EUR (`4000` vs. `4001` Cent)
    art3Abs4BagatellAusnahme .einzelvertrag agv (.ausnahmeMitSchwelle 4000) 4000 4000 = .ja ∧
    art3Abs4BagatellAusnahme .einzelvertrag agv (.ausnahmeMitSchwelle 4000) 4001 4001 = .nein ∧
    -- Mitgliedstaat ohne Ausnahme → auch 10 EUR geschützt
    art3Abs4BagatellAusnahme .einzelvertrag agv .keineAusnahme 1000 1000 = .nein ∧
    -- Unbekannte MS-Umsetzung: ≤ 50 EUR offen, > 50 EUR unionsrechtlich zwingend geschützt
    art3Abs4BagatellAusnahme .einzelvertrag agv .unbekannt 5000 5000 = .offen ∧
    art3Abs4BagatellAusnahme .einzelvertrag agv .unbekannt 5001 5001 = .nein ∧
    -- Fernabsatz: keine Bagatellgrenze (auch bei 1 EUR geschützt)
    art3Abs4BagatellAusnahme .einzelvertrag web (.ausnahmeMitSchwelle 5000) 100 100 = .nein ∧
    -- Stückelungs-Divergenz (2 gleichzeitig geschlossene zusammenhängende 30-EUR-Verträge = 60 EUR)
    art3Abs4BagatellAusnahme .einzelvertrag agv (.ausnahmeMitSchwelle 5000) 3000 6000 = .ja ∧
    art3Abs4BagatellAusnahme .gesamtbetragErwg28 agv (.ausnahmeMitSchwelle 5000) 3000 6000 = .nein := by
  decide

/-- Art. 3 Abs. 1b i. V. m. Art. 8 Abs. 2: Für Fernabsatzverträge über Finanzdienstleistungen
    (Sonderregime Art. 3 Abs. 1b) fehlt Art. 8 Abs. 2 in der abschließenden Normenliste — anders
    als bei Pauschalreisen (Art. 3 Abs. 3 Buchst. g) und Personenbeförderung (Buchst. k) löst die
    Button-Lösung dort unionsrechtlich keine automatische Nichtbindung aus. -/
theorem art3_1b_finanzdienstleistung_ohne_button_loesung
    (weg : Vertriebsweg) (g : Gegenleistung) (p : ButtonLoesungPruefung) :
    art8Abs2Anwendbar .sonderregimeFinanzFernabsatz weg g = false ∧
    art8Abs2VerbraucherNichtGebunden .sonderregimeFinanzFernabsatz weg g p = .nein := by
  simp [art8Abs2Anwendbar, art8Abs2VerbraucherNichtGebunden]

/-- Art. 8 Abs. 2: Button-Lösung bei Kaufverträgen, Pauschalreisen und Personenbeförderung;
    Rechtsfolge der Nichtbindung bei fehlender oder unklarer Beschriftung; Spaltung zwischen
    UAbs. 1 (hervorgehobene Vorab-Hinweise) und UAbs. 2 Satz 3 (Nichtbindung); Unanwendbarkeit bei
    rein datenbezahlten Verträgen (Art. 3 Abs. 1a). -/
theorem art8_2_button_loesung_und_uabs_spaltung :
    let web := Vertriebsweg.fernabsatz true true
    let preis := Gegenleistung.geldpreis 4990
    let konform : ButtonLoesungPruefung := ⟨some true, true, true, some true⟩
    let falscherButton : ButtonLoesungPruefung := ⟨some true, true, true, some false⟩
    let fehlendeVorabInfos : ButtonLoesungPruefung := ⟨some false, true, true, some true⟩
    let unklareFormulierung : ButtonLoesungPruefung := ⟨some true, true, true, none⟩
    -- Konformer Button → keine Nichtbindung, Art. 8 Abs. 2 vollständig eingehalten
    art8Abs2VerbraucherNichtGebunden .voll web preis konform = .nein ∧
    art8Abs2VollstaendigEingehalten konform = .ja ∧
    -- Verstoß gegen UAbs. 2 (falscher Button, z. B. „Weiter“ / „Anmelden“) → zwingend nicht gebunden
    art8Abs2VerbraucherNichtGebunden .voll web preis falscherButton = .ja ∧
    -- Auch bei Pauschalreisen (Buchst. g) und Personenbeförderung (Buchst. k) greift die Nichtbindung
    art8Abs2VerbraucherNichtGebunden .teilgeltungPauschalreise web preis falscherButton = .ja ∧
    art8Abs2VerbraucherNichtGebunden .teilgeltungPersonenbefoerderung web preis falscherButton = .ja ∧
    -- Spaltung UAbs. 1 vs. UAbs. 2 Satz 3: isolierter Verstoß gegen UAbs. 1 verletzt Art. 8 Abs. 2,
    -- löst aber nach dem Wortlaut von UAbs. 2 Satz 3 („diesen Unterabsatz“) keine Nichtbindung aus!
    art8Abs2VollstaendigEingehalten fehlendeVorabInfos = .nein ∧
    art8Abs2VerbraucherNichtGebunden .voll web preis fehlendeVorabInfos = .nein ∧
    -- Unklare Alternativformulierung → ehrlich offen
    art8Abs2VerbraucherNichtGebunden .voll web preis unklareFormulierung = .offen ∧
    -- Rein datenbezahlter Vertrag (Art. 3 Abs. 1a): keine Zahlungspflicht → Art. 8 Abs. 2 unanwendbar
    art8Abs2Anwendbar .voll web (.personenbezogeneDaten false) = false ∧
    art8Abs2VerbraucherNichtGebunden .voll web (.personenbezogeneDaten false) falscherButton = .nein := by
  decide

/-- Art. 18 i. V. m. Art. 17 Abs. 1: Beidseitige 30-Tage-Grenze (`30` vs. `31` Tage),
    Nachfrist-Erfordernis, Sofortrücktritt bei Lieferverweigerung oder wesentlichem Termin sowie
    Nichtanwendbarkeit auf nicht-körperliche digitale Inhalte. -/
theorem art18_lieferfrist_und_ruecktritt :
    let tag30 : LieferverzugFall := ⟨none, 30, false, some false, false, false, none⟩
    let tag31OhneNachfrist : LieferverzugFall := ⟨none, 31, false, some false, false, false, none⟩
    let tag31MitNachfrist : LieferverzugFall := ⟨none, 31, false, some false, false, true, some true⟩
    let tag31Verweigert : LieferverzugFall := ⟨none, 31, true, some false, false, false, none⟩
    let tag31Fixtermin : LieferverzugFall := ⟨none, 31, false, some false, true, false, none⟩
    -- 30 vs. 31 Tage Standardfrist
    lieferungRechtzeitig none 30 = true ∧
    lieferungRechtzeitig none 31 = false ∧
    ruecktrittWegenLieferverzug .voll .kaufvertrag tag30 = .nein ∧
    -- Nach Verzug: ohne Nachfrist kein Rücktritt, mit angemessener fruchtloser Nachfrist ja
    ruecktrittWegenLieferverzug .voll .kaufvertrag tag31OhneNachfrist = .nein ∧
    ruecktrittWegenLieferverzug .voll .kaufvertrag tag31MitNachfrist = .ja ∧
    -- Sofortrücktritt nach Abs. 2 UAbs. 2 (Lieferverweigerung / vorab mitgeteilter Fixtermin)
    ruecktrittWegenLieferverzug .voll .kaufvertrag tag31Verweigert = .ja ∧
    ruecktrittWegenLieferverzug .voll .kaufvertrag tag31Fixtermin = .ja ∧
    -- Art. 17 Abs. 1: Nicht anwendbar auf nicht-körperliche digitale Inhalte → offen
    ruecktrittWegenLieferverzug .voll .digitaleInhalteNichtKoerperlich tag31Verweigert = .offen := by
  decide

/-- Art. 20 i. V. m. Art. 17 Abs. 1: Risikoübergang beim Versendungskauf (Übergabe an
    Standardbeförderer lässt Risiko beim Unternehmer; vorverlagerter Übergang nur bei vom
    Verbraucher beauftragtem, nicht vom Unternehmer angebotenem Beförderer). -/
theorem art20_risikouebergang_beispiele :
    -- Normalfall: Übergabe an vom Unternehmer beauftragten Beförderer → Risiko noch beim Unternehmer
    risikoAufVerbraucherUebergegangen .voll .kaufvertrag ⟨false, true, false, true⟩ = .nein ∧
    -- Verbraucher wählt vom Unternehmer angebotene Versandoption → Risiko noch beim Unternehmer
    risikoAufVerbraucherUebergegangen .voll .kaufvertrag ⟨false, true, true, true⟩ = .nein ∧
    -- Ausnahme Satz 2: Verbraucher beauftragt eigenen, nicht angebotenen Beförderer → Übergang mit Übergabe
    risikoAufVerbraucherUebergegangen .voll .kaufvertrag ⟨false, true, true, false⟩ = .ja ∧
    -- Besitzergreifung durch Verbraucher oder benannten Dritten → stets Übergang
    risikoAufVerbraucherUebergegangen .voll .kaufvertrag ⟨true, true, false, true⟩ = .ja ∧
    -- Außerhalb von Kaufverträgen (Art. 17 Abs. 1) → offen
    risikoAufVerbraucherUebergegangen .voll .dienstleistungsvertrag ⟨true, true, false, true⟩ = .offen := by
  decide

/-- Art. 22: Verbot voreingestellter Zusatzentgelte und Erstattungsanspruch — einschließlich der
    Anwendbarkeit auf Pauschalreisen, Personenbeförderung und Fernabsatz-Finanzdienstleistungen. -/
theorem art22_zusatzentgelte_erstattung :
    zusatzentgeltErstattungsanspruch .voll true false true = .ja ∧
    zusatzentgeltErstattungsanspruch .sonderregimeFinanzFernabsatz true false true = .ja ∧
    zusatzentgeltErstattungsanspruch .teilgeltungPauschalreise true false true = .ja ∧
    zusatzentgeltErstattungsanspruch .teilgeltungPersonenbefoerderung true false true = .ja ∧
    -- Mit vorheriger ausdrücklicher Zustimmung kein Erstattungsanspruch
    zusatzentgeltErstattungsanspruch .voll true true false = .nein ∧
    -- Hauptleistungsentgelt fällt nicht unter Art. 22
    zusatzentgeltErstattungsanspruch .voll false false true = .nein ∧
    -- Vollständig ausgeschlossener Bereich → kein Anspruch aus Art. 22
    zusatzentgeltErstattungsanspruch .ausgeschlossen true false true = .nein := by
  decide

end EuLawLean.Verbraucherrechte
