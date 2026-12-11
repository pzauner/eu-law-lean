import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Roaming.RlahUndDienstqualitaet
import EuLawLean.Roaming.VorleistungsobergrenzenUndSchwellen
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Verbandsklagen.UnterlassungUndAbhilfe
import EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich
import EuLawLean.EAA.GeltungUndAusnahmen
import EuLawLean.ePrivacy.DatenUndSicherheit
import EuLawLean.Verbraucherrechte.GeltungUndInformation

/-!
# EU-Roaming-Verordnung (VO (EU) 2022/612): Transparenz, Kostenairbag (50/100 EUR), Mehrwertdienste, Notruf 112, Aufsicht, Befristung und Live-Cross-Act-Brücken (Art. 13–24, Anhänge I–II)

Rechtsakt: Verordnung (EU) 2022/612 des Europäischen Parlaments und des Rates vom 6. April 2022
über das Roaming in öffentlichen Mobilfunknetzen in der Union (Neufassung).

Fassung: Amtliche Amtsblatt-Erstfassung ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`).

Modelliert:
* **Art. 13 (Transparenz für Sprach- und SMS-Roaming, Mehrwertdienste, Grenzregionen und
  nicht-terrestrische Netze):**
  - Automatische, kostenlose personalisierte Preisinformation bei Einreise in einen anderen
    Mitgliedstaat (einschl. MwSt., Fair Use, Art.-6-Aufschlag, entgeltfreier Info-Nummer, Opt-out
    und kostenlose Reaktivierung; automatische Sprachmitteilung für Kunden mit Behinderungen auf
    Wunsch, Art. 13 Abs. 1 UAbs. 6);
  - Mehrwertdienste-Warnung und kostenloser Link zu eigener Internetseite mit GEREK-Datenbank-
    Nummern und Entgelten für gebührenfreie Rufnummern (Art. 13 Abs. 1 UAbs. 3; Datenbank-Bezug
    gilt ab `1. Juni 2023` nach Art. 24 UAbs. 2);
  - Teilweise Erstreckung auf nicht-terrestrische Netze (Schiffe/Flugzeuge) und Drittstaaten
    (Art. 13 Abs. 1 UAbs. 7: UAbs. 1, 2, 5, 6 gelten, während UAbs. 3 Mehrwertdienste und UAbs. 4
    Info-Nummer ausdrücklich nicht erfasst sind!), Ausnahme für Geräte ohne SMS-Funktion
    (Art. 13 Abs. 2 Satz 3);
  - Schutzmaßnahmen gegen unbeabsichtigtes Roaming in Grenzregionen (Art. 13 Abs. 5) und
    Deaktivierungsmöglichkeit für nicht-terrestrische Netze (Art. 13 Abs. 6).
* **Art. 14 (Rechnungsschock-Kostenairbag 50/100 EUR, 80-%-Warnung, M2M und nicht-terrestrische Netze):**
  - Pauschale Standard-Obergrenze nahe bei, aber nicht über `50 EUR` ohne MwSt. (`≤ 5000` Cent) je
    monatlichem Abrechnungszeitraum (Art. 14 Abs. 4 UAbs. 2–3, 5);
  - Vorabmeldung bei Erreichen von `80 %` (`verbrauchCent * 100 ≥ 80 * hoechstbetragCent`,
    Art. 14 Abs. 4 UAbs. 6);
  - Sofortige Dienste- und Abrechnungseinstellung bei Erreichen der Obergrenze ohne ausdrückliche
    Kundenreaktion (Art. 14 Abs. 4 UAbs. 7);
  - Zusätzliche Warnmeldung bei Verbrauch von **mehr als `100 EUR`** ohne MwSt. (`> 10000` Cent) —
    nach dem Wortlaut in DE, EN und FR nur für Kunden mit Standardhöchstbetrag nach UAbs. 5!
  - Kostenlose Deaktivierung/Reaktivierung binnen `1` Arbeitstag ohne sonstige
    Vertragsbeschränkungen (Art. 14 Abs. 4 UAbs. 8);
  - M2M-Ausnahme von Abs. 2 und Abs. 4 (Art. 14 Abs. 5);
  - Erstreckung auf nicht-terrestrische Netze und Drittstaaten (Art. 14 Abs. 8 UAbs. 1) sowie
    Ausnahme bei fehlender Echtzeit-Überwachung (nach Wortlaut von UAbs. 2 nur für „in dem
    besuchten Land außerhalb der Union“ + SMS-Warnpflicht nach UAbs. 3).
* **Art. 15–16 (Notruf `112`, Barrierefreiheit, Warn-Apps und GEREK-Datenbanken):**
  - Kostenlose automatische Einreise-SMS mit Hinweis auf den kostenlosen Zugang zu `112`,
    kostenlosem Link zu einer für Menschen mit Behinderungen barrierefreien Internetseite über
    vorgeschriebene alternative Notrufzugangsarten sowie Link zu nationalen Warn-Apps (Art. 15);
  - Einrichtung der beiden unionsweiten GEREK-Datenbanken bis zum `31. Dezember 2022` (Art. 16:
    Mehrwertdienste-Nummernbereiche und Notrufzugangsarten) sowie gestaffelter Geltungsbeginn der
    datenbankgestützten Informationspflichten am `1. Juni 2023` (Art. 24 UAbs. 2).
* **Art. 17–24 (Überwachung, Streitbeilegung, Sanktionen, Überprüfung, Aufhebung und Befristung):**
  - Aufsichts- und sofortige Abstellungsbefugnisse (Art. 17), B2B-Streitbeilegung mit
    GEREK-Konsultation und Endnutzer-ADR (Art. 18), nationale Sanktionen (Art. 19: ehrlich
    `.offen` für nationale Ausgestaltung), Kommissionsberichte (`30. 6. 2025`, Zwischenbericht
    `30. 6. 2027`, `30. 6. 2029`, Art. 21), Aufhebung der VO (EU) Nr. 531/2012 samt
    Umleitungsnorm (Art. 23, Anhänge I–II) sowie Befristung / Außerkrafttreten am `30. Juni 2032`
    (Art. 24 UAbs. 3).
* **Vier Live-Cross-Act-Brücken** (echte Funktionsaufrufe gegen auf `main` vorhandene Module):
  1. **`EuLawLean.Verbandsklagen`**: Anhang I Nr. `(42)` RL (EU) 2020/1828 (`02020L1828-20260802`)
     nennt im Wortlaut weiterhin die aufgehobene VO (EU) Nr. 531/2012 — über die gesetzliche
     Umleitungsnorm des **Art. 23 UAbs. 2 VO (EU) 2022/612** gilt Nr. `(42)` nahtlos ab dem
     `1. 7. 2022` (bis `30. 6. 2022` stand VO 531/2012 selbst unmittelbar in Nr. (42)) bis zum
     `30. 6. 2032` als Bezugnahme auf VO (EU) 2022/612; vorgeschaltet wird der Anwendungsbeginn
     der RL (EU) 2020/1828 ab dem `25. 6. 2023` (`Verbandsklagen.bestimmeRegimeArt22`) geprüft
     (live gekoppelt mit `Verbandsklagen.massnahmeZulaessigArt7`,
     `Verbandsklagen.verfahrensmittelWahlZulaessigArt1Abs3` und
     `Verbandsklagen.unterlassungsEntscheidungZulaessigArt8`).
  2. **`EuLawLean.EAA`**: Barrierefreiheit von Notrufen `112` (Art. 12, Art. 15, ErwG 19 & 57
     Roaming-VO) vs. `EAA.notrufe112PflichtAktivArt31Abs3`, `EAA.dienstleistungSachlichErfasstArt2Abs2`
     und `EAA.produktSachlichErfasstArt2Abs1` — zeigt die bewusste zeitliche Staffelung zwischen
     Informationspflicht über bereits im besuchten Staat vorgeschriebene Notrufzugangsarten
     (flankiert von Art. 109 Abs. 5 EECC, vgl. ErwG 19, und Delegierter VO (EU) 2023/444) und der
     EAA-Beantwortungspflicht (`28. 6. 2025` / `28. 6. 2027`) sowie den Unterschied in der
     M2M-Abgrenzung (EAA klammert reine M2M-Übertragung aus; Roaming-VO nimmt M2M nur in
     Art. 14 Abs. 5 aus, nicht aber bei Art. 15).
  3. **`EuLawLean.ePrivacy`**: Kostenlose Übermittlung des Anruferstandorts bei Notrufen (Art. 12,
     Art. 3 Abs. 6 Roaming-VO) live gekoppelt mit `ePrivacy.standortdatenVerarbeitungZulaessigArt9`
     und `ePrivacy.standortdatenSperreAufhebbarArt10` (Art. 10 Buchst. b ePrivacy durchbricht
     fehlende Einwilligung und zeitweise Standortdaten-Untersagung).
  4. **`EuLawLean.Verbraucherrechte`**: Kumulatives Verhältnis zwischen vorvertraglicher
     Roaming-Transparenz / Verbot voreingestellter Alternativtarife (Art. 8 Abs. 2–4, Art. 13 Abs. 4,
     Art. 14 Abs. 1 Roaming-VO) und `Verbraucherrechte.geltungsModus`, `art8Abs2Anwendbar`,
     `art22Anwendbar`, `zusatzentgeltErstattungsanspruch` und `istVerbraucher` (einschl. der
     Abgrenzung Verbraucher vs. Geschäftskunde und Telekom-Einzelverbindung).

Lesarten:
* `LesartArt14MeldungSatz3`: In **Art. 14 Abs. 4 UAbs. 7 Satz 3** lautet die **deutsche** Fassung
  im Singular „In **dieser** Meldung ist der Roamingkunde darüber zu informieren, wie er die weitere
  Erbringung der Datenroamingdienste veranlassen kann …“ (unmittelbar nach dem Satz zur
  100-EUR-Zusatzmeldung), während **EN** („**Those notifications** shall indicate …“) und **FR**
  („**Ces notifications** indiquent …“) im Plural eindeutig sowohl die 50-EUR-Obergrenzen-Meldung
  als auch die 100-EUR-Zusatzmeldung erfassen.
* `LesartArt14Abs8NichtTerrestrischEchtzeit`: Art. 14 Abs. 8 UAbs. 2 befreit von der
  Kostenairbag-Funktion bei fehlender Echtzeit-Überwachung ausdrücklich nur, wenn der Betreiber
  „in dem besuchten Land außerhalb der Union“ keine Echtzeit-Überwachung zulässt.
  `.strengerWortlautNurDrittstaaten` beschränkt diese Ausnahme auf besuchte Drittländer (sodass
  nicht-terrestrische Netze auf Schiffen/Flugzeugen nicht befreit sind);
  `.analogNichtTerrestrisch` erstreckt sie bei fehlender Echtzeit-Überwachung auf
  nicht-terrestrische Netze.

Nicht modelliert:
* Materielle Barrierefreiheitsanforderungen an Webseiten öffentlicher Stellen nach RL (EU) 2016/2102
  (ErwG 57) sowie Einzelheiten des Ausschussverfahrens nach Art. 20 / VO (EU) Nr. 182/2011.
* Nationales Sanktions- und Ordnungswidrigkeitenrecht nach Art. 19 sowie nationale Verfahren der
  außergerichtlichen Streitbeilegung nach Art. 25 RL (EU) 2018/1972 (Art. 18 Abs. 2).
-/

namespace EuLawLean.Roaming

open EuLawLean

/-! ## Wörtliche Zitate aus VO (EU) 2022/612 (`32022R0612`) und Anhang I RL (EU) 2020/1828 -/

def art13_1_uabs3 : Zitat := zitat "32022R0612" "Art. 13 Abs. 1 UAbs. 3"
  "Die Roaminganbieter stellen den Roamingkunden bei Einreise in einen anderen Mitgliedstaat als den ihres inländischen Anbieters mit einer automatischen Benachrichtigung ohne unnötige Verzögerung kostenlos Informationen über das mögliche Risiko höherer Entgelte aufgrund der Nutzung von Mehrwertdiensten zur Verfügung, es sei denn, die Roamingkunden haben dem Roaminganbieter mitgeteilt, dass sie diesen Dienst nicht wünschen."

def art13_1_uabs6_7 : Zitat := zitat "32022R0612" "Art. 13 Abs. 1 UAbs. 6–7"
  "Die Roaminganbieter stellen Kunden mit Behinderungen auf Wunsch diese grundlegenden personalisierten Preisinformationen gemäß Unterabsatz 1 automatisch und kostenlos in einer Sprachmitteilung zur Verfügung. Mit Ausnahme der Bezugnahme auf die Regelung der angemessenen Nutzung und dem gemäß Artikel 6 in Rechnung gestellten Aufschlag gelten die Unterabsätze 1, 2, 5 und 6 des vorliegenden Absatzes auch für Sprach- und SMS-Roamingdienste, die von Roamingkunden beim Herstellen einer Verbindung zu nationalen oder internationalen nicht-terrestrischen öffentlichen Mobilfunknetzen genutzt und von einem Roaminganbieter bereitgestellt werden, sowie für Sprach- und SMS-Roamingdienste, die von Roamingkunden bei Reisen außerhalb der Union genutzt und von einem Roaminganbieter bereitgestellt werden."

def art13_2_sms : Zitat := zitat "32022R0612" "Art. 13 Abs. 2"
  "Die in Absatz 1 festgelegten Verpflichtungen gelten nicht für Geräte, die keine SMS-Funktion bieten."

def art13_6 : Zitat := zitat "32022R0612" "Art. 13 Abs. 6"
  "Die Roaminganbieter unternehmen alle angemessenen Schritte, um ihre Kunden davor zu bewahren, zusätzliche Entgelte für Sprachanrufe und SMS-Nachrichten bei unbeabsichtigtem Herstellen einer Verbindung zu nicht-terrestrischen öffentlichen Mobilfunknetzen zu bezahlen, etwa indem sie es den Roamingkunden ermöglichen, das Herstellen von Verbindungen zu nicht-terrestrischen Netzen deaktivieren zu lassen."

def art14_4_50eur : Zitat := zitat "32022R0612" "Art. 14 Abs. 4"
  "Einer dieser Höchstbeträge (pauschaler Höchstbetrag) liegt nahe bei 50 EUR ohne Mehrwertsteuer an ausstehenden Entgelten pro monatlichen Abrechnungszeitraum, jedoch nicht darüber."

def art14_4_80prozent : Zitat := zitat "32022R0612" "Art. 14 Abs. 4"
  "Ferner stellt jeder Roaminganbieter sicher, dass unmittelbar an das mobile Gerät des Roamingkunden eine geeignete Meldung — beispielsweise durch eine SMS-Nachricht oder eine E-Mail oder mittels einer Textnachricht oder eines Pop-up-Fensters auf dem Computer — übermittelt wird, sobald der Umfang der Datenroamingdienste 80 % des vereinbarten Höchstbetrags oder der vereinbarten Obergrenze für das Datenvolumen erreicht."

def art14_4_100eur : Zitat := zitat "32022R0612" "Art. 14 Abs. 4"
  "Sollte der Höchstbetrag oder diese Obergrenze für das Datenvolumen andernfalls überschritten werden, so ist eine Meldung an das mobile Gerät des Roamingkunden zu senden. Verbraucht ein Roamingkunde, für den ein Standardhöchstbetrag oder eine Standardobergrenze für das Datenvolumen gemäß Unterabsatz 5 gilt, in einem monatlichen Abrechnungszeitraum mehr als 100 EUR ohne Mehrwertsteuer, so wird eine zusätzliche Meldung an das mobile Gerät des Roamingkunden gesandt. In dieser Meldung ist der Roamingkunde darüber zu informieren, wie er die weitere Erbringung der Datenroamingdienste veranlassen kann, falls er dies wünscht, und welche Kosten für jede weitere Nutzungseinheit anfallen. Wenn der Roamingkunde auf die eingegangene Meldung nicht entsprechend reagiert, stellt der Roaminganbieter unverzüglich die Erbringung und Inrechnungstellung regulierter Datenroamingdienste für diesen Kunden ein, es sei denn, der Roamingkunde verlangt die weitere oder erneute Erbringung dieser Dienste."

def art14_4_arbeitstag : Zitat := zitat "32022R0612" "Art. 14 Abs. 4"
  "Falls ein Roamingkunde beantragt, eine mit dem Höchstbetrag oder der Volumenbegrenzung verbundene Funktion zu deaktivieren bzw. erneut zu aktivieren, muss die entsprechende Änderung innerhalb eines Arbeitstags ab dem Eingang des Auftrags kostenlos vorgenommen werden und darf nicht Bedingungen oder Einschränkungen zur Folge haben, die sich auf andere Elemente des Vertrags beziehen."

def art14_5_m2m : Zitat := zitat "32022R0612" "Art. 14 Abs. 5"
  "Die Absätze 2 und 4 gelten nicht für Geräte, bei denen eine mobile Datenübertragung von Maschine zu Maschine erfolgt."

def art14_8_echtzeit : Zitat := zitat "32022R0612" "Art. 14 Abs. 8"
  "Auf die in Absatz 4 Unterabsatz 1 genannte Funktion finden die Anforderungen nach Absatz 4 keine Anwendung, wenn der Betreiber eines besuchten Netzes in dem besuchten Land außerhalb der Union es nicht zulässt, dass der Roaminganbieter das Nutzerverhalten seiner Kunden in Echtzeit überwacht. In einem solchen Fall wird dem Kunden bei seiner Einreise in ein solches Land mit einer SMS ohne unnötige Verzögerung und kostenlos mitgeteilt, dass die Informationen über den bisherigen Nutzungsumfang und die Garantiefunktion, wonach ein angegebener Höchstbetrag nicht überschritten wird, nicht zur Verfügung stehen."

def art15_notruf112 : Zitat := zitat "32022R0612" "Art. 15"
  "Der Roamingkunde wird mit einer automatischen Nachricht des Roaminganbieters darauf hingewiesen, dass er über die einheitliche europäische Notrufnummer 112 kostenlos auf Notdienste zugreifen kann. In dieser Nachricht erhält der Roamingkunde auch einen Link für den kostenlosen Zugang zu einer eigenen, für Menschen mit Behinderungen barrierefreien Internetseite mit Informationen über in dem besuchten Mitgliedstaat vorgeschriebene alternative Notrufzugangsarten."

def art16_datenbanken : Zitat := zitat "32022R0612" "Art. 16"
  "Bis zum 31. Dezember 2022 muss das GEREK folgende Datenbanken einrichten und anschließend pflegen:"

def art17_7_abstellung : Zitat := zitat "32022R0612" "Art. 17 Abs. 7"
  "Stellt eine nationale Regulierungsbehörde oder stellen etwaige andere zuständige Behörden bei der Ausübung der ihnen durch nationale Rechtsvorschriften über die Umsetzung der Richtlinie (EU) 2018/1972 übertragenen Befugnisse einen Verstoß gegen Verpflichtungen aus dieser Verordnung fest, so kann bzw. können sie die sofortige Abstellung des Verstoßes anordnen."

def art18_streitbeilegung : Zitat := zitat "32022R0612" "Art. 18 Abs. 2"
  "Die Mitgliedstaaten gewährleisten, dass bei ungelösten Streitfällen, an denen Kunden oder Endnutzer beteiligt sind und die einen unter diese Verordnung fallenden Gegenstand betreffen, die in Artikel 25 der Richtlinie (EU) 2018/1972 vorgesehenen Verfahren der außergerichtlichen Streitbeilegung zur Verfügung stehen."

def art19_sanktionen : Zitat := zitat "32022R0612" "Art. 19"
  "Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen diese Verordnung zu verhängen sind, und treffen alle für die Anwendung der Sanktionen erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein."

def art21_berichte : Zitat := zitat "32022R0612" "Art. 21 Abs. 1"
  "Der erste dieser Berichte wird bis zum 30. Juni 2025 und der zweite bis zum 30. Juni 2029 vorgelegt."

def art21_zwischenbericht : Zitat := zitat "32022R0612" "Art. 21 Abs. 2"
  "Bis zum 30. Juni 2027 legt die Kommission dem Europäischen Parlament und dem Rat auf der Grundlage der vom GEREK gemäß diesem Absatz erhobenen Daten einen Zwischenbericht und anschließend erforderlichenfalls einen Gesetzgebungsvorschlag zur Änderung dieser Verordnung vor."

def art23_aufhebung : Zitat := zitat "32022R0612" "Art. 23"
  "Die Verordnung (EU) Nr. 531/2012 wird aufgehoben. Bezugnahmen auf die aufgehobene Verordnung gelten als Bezugnahmen auf die vorliegende Verordnung und sind nach Maßgabe der Entsprechungstabelle in Anhang II zu lesen."

def art24_geltungsdauer : Zitat := zitat "32022R0612" "Art. 24"
  "Diese Verordnung tritt am 1. Juli 2022 in Kraft. Die Verpflichtung der Roaminganbieter, Informationen über die in Artikel 13 Absatz 1 Unterabsatz 3 genannten Nummernbereiche für Mehrwertdienste und Informationen über die in Artikel 15 Absatz 2 genannten alternativen Notrufzugangsarten im Hinblick auf die Informationen in den in Artikel 16 genannten Datenbanken bereitzustellen, gilt jedoch ab dem 1. Juni 2023. Diese Verordnung gilt bis zum 30. Juni 2032."

def erwg19_eaa_notruf : Zitat := zitat "32022R0612" "ErwG 19"
  "Zu diesen Zugangsmitteln könnten ein Echtzeit-Textdienst oder ein Gesamtgesprächsdienst gemäß der Richtlinie (EU) 2019/882 des Europäischen Parlaments und des Rates (13) oder andere nicht-sprachliche Kommunikationsdienste wie etwa SMS, Nachrichtenübermittlungs- oder Videodienste über Notrufanwendungen oder Relay-Dienste gehören"

def erwg57_eaa_notruf : Zitat := zitat "32022R0612" "ErwG 57"
  "Solche alternativen Zugangsarten können beispielsweise durch Notrufanwendungen, Nachrichtenübermittlung, Relay-Dienste oder durch Echtzeittext oder Gesamtgesprächsdienste gemäß Artikel 4 der Richtlinie (EU) 2019/882 ermöglicht werden."

def verbandsklagen_anhangI_nr42 : Zitat := zitat "02020L1828-20260802" "Anhang I"
  "Verordnung (EU) Nr. 531/2012 des Europäischen Parlaments und des Rates vom 13. Juni 2012 über das Roaming in öffentlichen Mobilfunknetzen in der Union (ABl. L 172 vom 30.6.2012, S. 10)."

/-! ## 1. Stichtage für Datenbanken, Transparenz, Berichte und Befristung (Art. 16, 21, 24) -/

/-- Art. 16: Frist des GEREK zur Einrichtung der Datenbanken für Mehrwertdienste-Nummern und
    Notrufzugangsarten (`31. Dezember 2022`). -/
def stichtagGerekDatenbankenArt16 : DatumZahl := 20221231

/-- Art. 24 UAbs. 2: Geltungsbeginn der Pflicht der Roaminganbieter zur Bereitstellung der
    datenbankgestützten Informationen zu Mehrwertdienste-Nummern (Art. 13 Abs. 1 UAbs. 3) und
    alternativen Notrufzugangsarten (Art. 15 UAbs. 2): `1. Juni 2023`. -/
def stichtagDatenbankInfoPflichtArt24 : DatumZahl := 20230601

/-- Art. 21 Abs. 1 UAbs. 2: Erster Überprüfungsbericht der Kommission (`30. Juni 2025`). -/
def stichtagBericht1Art21 : DatumZahl := 20250630

/-- Art. 21 Abs. 2 UAbs. 5: Zwischenbericht der Kommission (`30. Juni 2027`). -/
def stichtagZwischenberichtArt21 : DatumZahl := 20270630

/-- Art. 21 Abs. 1 UAbs. 2: Zweiter Überprüfungsbericht der Kommission (`30. Juni 2029`). -/
def stichtagBericht2Art21 : DatumZahl := 20290630

/-- Art. 24 UAbs. 2: Gilt die Pflicht zur Bereitstellung der datenbankgestützten Informationen nach
    Art. 13 Abs. 1 UAbs. 3 und Art. 15 UAbs. 2 am `datum`? (`20230601 ≤ datum ≤ 20320630`). -/
def datenbankInfoPflichtAktivArt24 (datum : DatumZahl) : Bool :=
  stichtagDatenbankInfoPflichtArt24 ≤ datum && datum ≤ stichtagAuslaufen

/-! ## 2. Transparenz für Sprache, SMS, Mehrwertdienste und nicht-terrestrische Netze (Art. 13) -/

/-- Sachverhalt zur Prüfung der automatischen Einreise-Transparenz nach Art. 13 Abs. 1–2. -/
structure EinreiseTransparenzLageArt13 where
  datum : DatumZahl
  heimatMitgliedstaat : Mitgliedstaat
  genutztesNetz : MobilfunkNetzTyp
  geraetHatSmsFunktion : Bool
  kundeHatBenachrichtigungAbgelehnt : Bool
  kundeMitBehinderungWuenschtSprachmitteilung : Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 1 UAbs. 1 & 7, Art. 13 Abs. 2 Satz 3: Besteht eine Pflicht zur automatischen
    kostenlosen grundlegenden personalisierten Preisinformation?
    * Gilt für besuchte EU-Netze, nicht-terrestrische Netze (Schiff/Flugzeug) und Drittstaaten!
    * Entfällt im Heimatnetz, bei Geräten ohne SMS-Funktion (Art. 13 Abs. 2 Satz 3) sowie bei
      wirksamem Opt-out des Kunden. -/
def automatischePreisinfoPflichtArt13Abs1 (l : EinreiseTransparenzLageArt13) : Bool :=
  if !verordnungInKraft l.datum || !l.geraetHatSmsFunktion || l.kundeHatBenachrichtigungAbgelehnt then
    false
  else
    match l.genutztesNetz with
    | .terrestrischEU staat => staat != l.heimatMitgliedstaat
    | .nichtTerrestrischSchiffOderFlugzeug => true
    | .drittstaatAusserhalbEU => true

/-- Art. 13 Abs. 1 UAbs. 3 i. V. m. UAbs. 7: Besteht eine Pflicht zur automatischen
    Mehrwertdienste-Warnung einschließlich kostenloser Webseite (und ab `20230601` GEREK-Datenbank-
    Nummern)?
    **Wichtige Abgrenzung:** Art. 13 Abs. 1 UAbs. 7 erstreckt für nicht-terrestrische Netze und
    Drittstaaten ausdrücklich nur die **Unterabsätze 1, 2, 5 und 6** — **nicht** Unterabsatz 3
    (Mehrwertdienste-Warnung) und **nicht** Unterabsatz 4 (entgeltfreie Info-Nummer)! -/
def mehrwertdiensteWarnungPflichtArt13Abs1Uabs3 (l : EinreiseTransparenzLageArt13) : Bool :=
  verordnungInKraft l.datum &&
  l.geraetHatSmsFunktion &&
  !l.kundeHatBenachrichtigungAbgelehnt &&
  istBesuchtesNetzArt2Abs2d l.heimatMitgliedstaat l.genutztesNetz

/-- Art. 13 Abs. 1 UAbs. 6: Besteht ein Anspruch auf automatische kostenlose Sprachmitteilung für
    Kunden mit Behinderungen (gilt gemäß UAbs. 7 auch für nicht-terrestrische Netze und Drittstaaten)? -/
def sprachmitteilungBehinderungPflichtArt13Abs1Uabs6 (l : EinreiseTransparenzLageArt13) : Bool :=
  automatischePreisinfoPflichtArt13Abs1 l && l.kundeMitBehinderungWuenschtSprachmitteilung

/-! ## 3. Rechnungsschock-Kostenairbag 50/100 EUR & 80-%-Warnung (Art. 14) -/

/-- Art. 14 Abs. 4 UAbs. 2–3: Pauschaler Standardhöchstbetrag (`50 EUR` ohne MwSt. = `5000` Cent)
    pro monatlichem Abrechnungszeitraum. -/
def standardHoechstbetragCentArt14 : Nat := 5000

/-- Art. 14 Abs. 4 UAbs. 7 Satz 2: Schwelle für die zusätzliche Warnmeldung bei Standardhöchstbetrag
    (**mehr als `100 EUR`** ohne MwSt. = `> 10000` Cent). -/
def zusatzmeldungSchwelleCentArt14 : Nat := 10000

/-- Art. 14 Abs. 4 UAbs. 6: Vorabwarnung bei Erreichen von `80 %` der Obergrenze. -/
def vorabwarnSchwelleProzentArt14 : Nat := 80

/-- Art. 14 Abs. 4 UAbs. 8: Höchstfrist zur kostenlosen Deaktivierung/Reaktivierung des
    Kostenairbags (`1` Arbeitstag). -/
def fristKostenairbagAenderungArbeitstageArt14 : Nat := 1

/-- Lesart zur Sprachfassungsabweichung in Art. 14 Abs. 4 UAbs. 7 Satz 3 (DE Singular „In dieser
    Meldung“ vs. EN „Those notifications“ / FR „Ces notifications“). -/
inductive LesartArt14MeldungSatz3 where
  /-- **EN/FR-Lesart (Plural):** Sowohl die Obergrenzen-Meldung (50 EUR / gewählte Grenze) als auch
      die 100-EUR-Zusatzmeldung müssen das Fortsetzungsverfahren und die Stückkosten angeben. -/
  | enFrPluralBeideMeldungen
  /-- **Isolierter DE-Wortlaut (Singular „In dieser Meldung“):** Bezieht die Angabepflicht nur auf
      die unmittelbar zuvor genannte 100-EUR-Zusatzmeldung. -/
  | deSingularNur100EurMeldung
deriving DecidableEq, Repr

/-- Lesart zur Echtzeit-Überwachungs-Ausnahme des Art. 14 Abs. 8 UAbs. 2 bei nicht-terrestrischen
    Netzen (Schiffe/Flugzeuge). -/
inductive LesartArt14Abs8NichtTerrestrischEchtzeit where
  /-- **Strenger Wortlaut („in dem besuchten Land außerhalb der Union“):** Ausnahme gilt nur für
      besuchte Drittländer, nicht für nicht-terrestrische Netze (Schiff/Flugzeug). -/
  | strengerWortlautNurDrittstaaten
  /-- **Analoge Ausdehnung:** Ausnahme gilt auch, wenn ein nicht-terrestrischer Netzbetreiber keine
      Echtzeit-Überwachung zulässt. -/
  | analogNichtTerrestrisch
deriving DecidableEq, Repr

/-- Art der für den Kunden geltenden Datenroaming-Obergrenze nach Art. 14 Abs. 4. -/
inductive KostenairbagTypArt14 where
  /-- Standardhöchstbetrag nach UAbs. 2, 3, 5 („nahe bei 50 EUR ohne MwSt. ..., jedoch nicht
      darüber“; für `0 < betragCent < 5000` wird das unbestimmte Merkmal „nahe bei 50 EUR“
      ehrlich über `naheBei50Eur : Option Bool` bewertet). -/
  | standardObergrenze (betragCent : Nat) (naheBei50Eur : Option Bool)
  /-- Vom Kunden aktiv gewählte abweichende Obergrenze nach UAbs. 4 (höher oder niedriger, `> 0`). -/
  | individuellGewaehlteObergrenze (betragCent : Nat)
  /-- Kunde hat mitgeteilt, dass er den Zugang zur Funktion nicht benötigt (Opt-out, UAbs. 1). -/
  | kundeHatDeaktiviert
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Datenroaming-Kostenairbags nach Art. 14 Abs. 4, 5 und 8. -/
structure KostenairbagLageArt14 where
  datum : DatumZahl
  heimatMitgliedstaat : Mitgliedstaat
  genutztesNetz : MobilfunkNetzTyp
  istM2mGeraet : Bool
  echtzeitUeberwachungZugelassen : Bool
  airbagTyp : KostenairbagTypArt14
  warnung80ProzentAbgelehnt : Bool
  monatsVerbrauchOhneMwstCent : Nat
  /-- Kunde hat nach Erreichen der Obergrenze (z. B. 50 EUR oder individuell gewählte Grenze)
      ausdrücklich die weitere Erbringung verlangt (Art. 14 Abs. 4 UAbs. 7 Satz 4). -/
  kundeVerlangtFortsetzungNachObergrenze : Bool
  /-- Kunde hat nach der zusätzlichen 100-EUR-Meldung (Art. 14 Abs. 4 UAbs. 7 Satz 2–4; EN
      „Those notifications“ / FR „Ces notifications“) erneut ausdrücklich die weitere Erbringung
      verlangt. Fehlt diese Reaktion bei Verbrauch `> 100 EUR`, tritt erneut die Abschaltpflicht ein. -/
  kundeVerlangtFortsetzungNach100EurMeldung : Bool
deriving DecidableEq, Repr

/-- Art. 14 Abs. 4 UAbs. 2 Satz 2: Ist ein angebotener pauschaler Standardhöchstbetrag rechtmäßig
    („nahe bei 50 EUR ohne Mehrwertsteuer ..., jedoch nicht darüber“)?
    * `betragCent = 5000`: exakt 50 EUR → `.ja`.
    * `betragCent = 0` oder `betragCent > 5000`: unzulässig → `.nein`.
    * `0 < betragCent < 5000`: „nahe bei 50 EUR“ ist ein unbestimmter Rechtsbegriff und wird
      ehrlich über `naheBei50Eur : Option Bool` bewertet (`none` → `.offen`). -/
def standardObergrenzeZulaessigArt14 (betragCent : Nat) (naheBei50Eur : Option Bool) : Ergebnis :=
  if betragCent == 0 || betragCent > standardHoechstbetragCentArt14 then
    .nein
  else if betragCent == standardHoechstbetragCentArt14 then
    .ja
  else
    vonOption naheBei50Eur

/-- Art. 14 Abs. 4, 5, 8: Findet die Kostenairbag-Funktion (Abs. 4) auf diese Verbindung Anwendung? -/
def kostenairbagAnwendbarArt14
    (lesart : LesartArt14Abs8NichtTerrestrischEchtzeit) (l : KostenairbagLageArt14) : Bool :=
  if !verordnungInKraft l.datum || l.istM2mGeraet then
    false
  else
    match l.genutztesNetz with
    | .terrestrischEU staat => staat != l.heimatMitgliedstaat
    | .drittstaatAusserhalbEU => l.echtzeitUeberwachungZugelassen
    | .nichtTerrestrischSchiffOderFlugzeug =>
      match lesart with
      | .strengerWortlautNurDrittstaaten => true
      | .analogNichtTerrestrisch => l.echtzeitUeberwachungZugelassen

/-- Art. 14 Abs. 8 UAbs. 3: Muss der Anbieter den Kunden bei fehlender Echtzeit-Überwachung im
    besuchten Drittland kostenlos per SMS über das Fehlen der Kostenairbag-Garantie informieren? -/
def drittlandFehlendeEchtzeitSmsPflichtArt14Abs8 (l : KostenairbagLageArt14) : Bool :=
  verordnungInKraft l.datum &&
  !l.istM2mGeraet &&
  l.genutztesNetz == .drittstaatAusserhalbEU &&
  !l.echtzeitUeberwachungZugelassen

/-- Art. 14 Abs. 4 UAbs. 6: Ist die **80-%-Vorabmeldung** fällig?
    Exakte Ganzzahlprüfung ohne Rundungsverlust: `verbrauchCent * 100 ≥ 80 * obergrenzeCent`.
    Bei unzulässiger oder ungeklärter Standardobergrenze (z. B. `9000` Cent `> 5000` Cent oder
    `1` Cent mit `naheBei50Eur = none`) wird die Berechnung nicht stillschweigend auf den
    rechtswidrigen Betrag gestützt, sondern ehrlich `.offen` geliefert. -/
def warnung80ProzentFaelligArt14
    (lesart : LesartArt14Abs8NichtTerrestrischEchtzeit) (l : KostenairbagLageArt14) : Ergebnis :=
  if !kostenairbagAnwendbarArt14 lesart l || l.warnung80ProzentAbgelehnt then
    .nein
  else
    match l.airbagTyp with
    | .kundeHatDeaktiviert => .nein
    | .standardObergrenze grenze naheBei50Eur =>
      if standardObergrenzeZulaessigArt14 grenze naheBei50Eur != .ja then
        .offen
      else
        vonBool (l.monatsVerbrauchOhneMwstCent * 100 ≥ vorabwarnSchwelleProzentArt14 * grenze)
    | .individuellGewaehlteObergrenze grenze =>
      if grenze == 0 then
        .offen
      else
        vonBool (l.monatsVerbrauchOhneMwstCent * 100 ≥ vorabwarnSchwelleProzentArt14 * grenze)

/-- Art. 14 Abs. 4 UAbs. 7 Satz 1–4: Besteht eine Pflicht zur **sofortigen Einstellung** der
    Erbringung und Inrechnungstellung von Datenroamingdiensten?
    * Bei Erreichen der Obergrenze (`monatsVerbrauchOhneMwstCent ≥ grenze`) ohne ausdrückliche
      Fortsetzung nach der Obergrenzen-Meldung (`!kundeVerlangtFortsetzungNachObergrenze`);
    * sowie bei Standardobergrenze **erneut** bei Überschreiten von `100 EUR` (`> 10000` Cent) ohne
      ausdrückliche Fortsetzung auf die zusätzliche 100-EUR-Meldung
      (`!kundeVerlangtFortsetzungNach100EurMeldung`) — gestützt auf EN („Those notifications …
      in the notification received … cease“), FR („Ces notifications“) und erst recht DE
      („In dieser Meldung … auf die eingegangene Meldung“).
    * Bei unzulässiger/ungeklärter Standardobergrenze ehrlich `.offen`. -/
def diensteEinstellungPflichtArt14Abs4
    (lesart : LesartArt14Abs8NichtTerrestrischEchtzeit) (l : KostenairbagLageArt14) : Ergebnis :=
  if !kostenairbagAnwendbarArt14 lesart l then
    .nein
  else
    match l.airbagTyp with
    | .kundeHatDeaktiviert => .nein
    | .standardObergrenze grenze naheBei50Eur =>
      if standardObergrenzeZulaessigArt14 grenze naheBei50Eur != .ja then
        .offen
      else
        let abschaltungPrimaer :=
          l.monatsVerbrauchOhneMwstCent ≥ grenze && !l.kundeVerlangtFortsetzungNachObergrenze
        let abschaltung100Eur :=
          l.monatsVerbrauchOhneMwstCent > zusatzmeldungSchwelleCentArt14 &&
          !l.kundeVerlangtFortsetzungNach100EurMeldung
        vonBool (abschaltungPrimaer || abschaltung100Eur)
    | .individuellGewaehlteObergrenze grenze =>
      if grenze == 0 then
        .offen
      else
        vonBool (l.monatsVerbrauchOhneMwstCent ≥ grenze && !l.kundeVerlangtFortsetzungNachObergrenze)

/-- Art. 14 Abs. 4 UAbs. 7 Satz 2: Ist die **zusätzliche 100-EUR-Meldung** fällig?
    Nach dem einheitlichen Wortlaut in DE, EN und FR greift diese Pflicht **nur**, wenn
    1. der Kunde einer rechtmäßigen **Standardobergrenze nach Unterabsatz 5** unterliegt (nicht
       bei individuell gewählter höherer Obergrenze nach UAbs. 4!), und
    2. der monatliche Verbrauch **mehr als `100 EUR` ohne MwSt.** (`> 10000` Cent) beträgt! -/
def zusatzmeldung100EurFaelligArt14Abs4
    (lesart : LesartArt14Abs8NichtTerrestrischEchtzeit) (l : KostenairbagLageArt14) : Ergebnis :=
  if !kostenairbagAnwendbarArt14 lesart l then
    .nein
  else
    match l.airbagTyp with
    | .standardObergrenze grenze naheBei50Eur =>
      if standardObergrenzeZulaessigArt14 grenze naheBei50Eur != .ja then
        .offen
      else
        vonBool (l.monatsVerbrauchOhneMwstCent > zusatzmeldungSchwelleCentArt14)
    | .individuellGewaehlteObergrenze _ => .nein
    | .kundeHatDeaktiviert => .nein

/-- Art. 14 Abs. 4 UAbs. 7 Satz 3: Müssen Verfahren zur Fortsetzung und Stückkosten bereits in
    der **50-EUR-Obergrenzen-Meldung** (vor Erreichen von 100 EUR) angegeben werden? -/
def fortsetzungsHinweisIn50EurMeldungPflicht
    (lesart : LesartArt14MeldungSatz3) : Bool :=
  match lesart with
  | .enFrPluralBeideMeldungen => true
  | .deSingularNur100EurMeldung => false

/-! ## 4. Notruf 112, Barrierefreiheit, GEREK-Datenbanken, Aufsicht und Sanktionen (Art. 15–24) -/

/-- Sachverhalt zur Prüfung der Notruf-112-Transparenzpflicht bei Einreise (Art. 15, Art. 24 UAbs. 2). -/
structure NotrufTransparenzLageArt15 where
  datum : DatumZahl
  heimatMitgliedstaat : Mitgliedstaat
  genutztesNetz : MobilfunkNetzTyp
  smsUeber112UndBarrierefreieWebseiteGesendet : Bool
  webseiteBarrierefreiFuerMenschenMitBehinderungen : Option Bool
  besuchterMsHatWarnAppInDatenbankGemeldet : Bool
  warnAppHinweisUndLinkBereitgestellt : Bool
  datenbankAlternativeZugangsartenAktuell : Bool
deriving DecidableEq, Repr

/-- Art. 15 i. V. m. Art. 24 UAbs. 2: Erfüllt der Roaminganbieter bei Einreise in einen anderen
    Mitgliedstaat die Notruf-112-Transparenzpflicht?
    * Vor dem `1. Juni 2023` gilt die Grundpflicht (kostenlose 112-SMS + barrierefreie Webseite);
      Art. 24 UAbs. 2 schiebt nur die datenbankgestützte Information über alternative
      Notrufzugangsarten nach **Art. 15 Abs. 2** bis zum `1. Juni 2023` auf.
    * Die Warn-App-Pflicht nach **Art. 15 UAbs. 3** wird von Art. 24 UAbs. 2 **nicht** erfasst
      und greift daher bereits vor dem `1. Juni 2023`, sobald der besuchte Mitgliedstaat einen
      Warn-App-Link in der GEREK-Datenbank (Art. 16 Abs. 1 Buchst. b) gemeldet hat!
    * Die materielle Barrierefreiheit der Webseite (`Option Bool`) liefert bei `none` `.offen`. -/
def notrufTransparenzKonformArt15 (n : NotrufTransparenzLageArt15) : Ergebnis :=
  if !verordnungInKraft n.datum || !istBesuchtesNetzArt2Abs2d n.heimatMitgliedstaat n.genutztesNetz then
    .offen
  else if !n.smsUeber112UndBarrierefreieWebseiteGesendet then
    .nein
  else if datenbankInfoPflichtAktivArt24 n.datum && !n.datenbankAlternativeZugangsartenAktuell then
    .nein
  else if n.besuchterMsHatWarnAppInDatenbankGemeldet &&
          !n.warnAppHinweisUndLinkBereitgestellt then
    .nein
  else
    vonOption n.webseiteBarrierefreiFuerMenschenMitBehinderungen

/-- Art. 18 Abs. 1 UAbs. 2: Darf eine nationale Regulierungsbehörde in einer grenzüberschreitenden
    Vorleistungsstreitigkeit bereits Maßnahmen ergreifen, wenn das GEREK konsultiert wurde? -/
def nrbStreitbeilegungEntscheidungsreifArt18Abs1
    (grenzueberschreitend : Bool)
    (gerekGemeldet : Bool)
    (gerekKonsultiert : Bool)
    (gerekStellungnahmeVorliegt : Bool) : Bool :=
  if grenzueberschreitend && !gerekGemeldet then
    false
  else if gerekKonsultiert && !gerekStellungnahmeVorliegt then
    false
  else
    true

/-- Art. 19: Bewertung nationaler Sanktionsvorschriften (`wirksam, verhältnismäßig und abschreckend`)
    — unbestimmte Wertung und nationales Recht liefern bei `none` ehrlich `.offen`. -/
def sanktionsregimeKonformArt19
    (nationaleVorschriftenErlassen : Bool)
    (kommissionUnverzueglichMitgeteilt : Bool)
    (wirksamVerhaeltnismaessigAbschreckend : Option Bool) : Ergebnis :=
  if !nationaleVorschriftenErlassen || !kommissionUnverzueglichMitgeteilt then
    .nein
  else
    vonOption wirksamVerhaeltnismaessigAbschreckend

/-! ## 5. Live-Cross-Act-Brücken zu auf `main` vorhandenen EU-Rechtsakt-Modulen -/

/-! ### Brücke 1: Verbandsklagen-RL (RL (EU) 2020/1828 — `EuLawLean.Verbandsklagen`)

Anhang I Nr. `(42)` der Verbandsklagen-RL (`02020L1828-20260802`) nennt im Normtext weiterhin die
aufgehobene **Verordnung (EU) Nr. 531/2012**. Bis zum `30. Juni 2022` stand die VO (EU) Nr.
531/2012 selbst unmittelbar in Anhang I Nr. `(42)`; ab dem `1. Juli 2022` setzt die gesetzliche
Umleitungsnorm des **Art. 23 UAbs. 2 VO (EU) 2022/612** Nr. `(42)` **nahtlos** für die
VO (EU) 2022/612 fort — zeitlich begrenzt bis zu deren Auslaufen am `30. Juni 2032`
(Art. 24 UAbs. 3). Vorgeschaltet ist der allgemeine Geltungsbeginn der Verbandsklagen-RL am
`25. Juni 2023` (Art. 22, 24 RL (EU) 2020/1828, `Verbandsklagen.bestimmeRegimeArt22`)! -/

/-- Live-Brücke zu `Verbandsklagen.AnhangIStatus`: Zeitlich exakter Anhang-I-Status spezifisch der
    **VO (EU) 2022/612** über die gesetzliche Umleitungsnorm des Art. 23 UAbs. 2 auf Anhang I
    Nr. `(42)` RL (EU) 2020/1828.
    Hinweis zu `20220630 = .nichtInAnhangI`: An diesem Tag war die VO (EU) 2022/612 noch nicht in
    Kraft; die Vorgängerverordnung VO (EU) Nr. 531/2012 stand aber unmittelbar in Nr. `(42)`
    (nahtlose Fortsetzung, keine Lücke). -/
def roamingAnhangIStatusVerbandsklagen (datum : DatumZahl) : Verbandsklagen.AnhangIStatus :=
  if verordnungInKraft datum then
    .ueberUmleitungsnormInAnhangI 42
  else
    .nichtInAnhangI

/-- Live-Brücke zu `Verbandsklagen.bestimmeRegimeArt22` und
    `Verbandsklagen.unterlassungsEntscheidungZulaessigArt8`: Ist eine
    Verbandsklage-Unterlassungsentscheidung nach RL (EU) 2020/1828 wegen eines Verstoßes gegen die
    Roaming-VO (einschließlich Überschreitung der Art.-8-Aufschlagsdeckel!) zum `datum` statthaft?
    * Vor dem `25. Juni 2023` gilt noch das Altregime der RL 2009/22/EG
      (`Verbandsklagen.bestimmeRegimeArt22 datum = .altesRegimeRL2009_22`) → `.nein`.
    * Nach Auslaufen der VO (EU) 2022/612 (`> 20320630`) entfällt Anhang I Nr. `(42)` → `.nein`. -/
def roamingVerbandsklageUnterlassungStatthaft
    (lesartArt9 : LesartArt8VerweisArt9)
    (lesartMms : LesartArt8MmsEinheitsdeckel)
    (datum : DatumZahl)
    (rlahVerstoss : RlahEntgeltLageArt4Abs1)
    (unterlassungsArt : Verbandsklagen.UnterlassungsArtArt8)
    (nationaleKonsultationspflicht : Bool)
    (tageSeitKonsultation : Nat) : Ergebnis :=
  match Verbandsklagen.bestimmeRegimeArt22 datum with
  | .altesRegimeRL2009_22 => .nein
  | .neuesRegimeRL2020_1828 =>
    match roamingAnhangIStatusVerbandsklagen datum with
    | .nichtInAnhangI => .nein
    | _ =>
      let verstossErgebnis :=
        ergebnisNicht (rlahEntgeltZulaessigArt4Abs1 lesartArt9 lesartMms datum rlahVerstoss)
      Verbandsklagen.unterlassungsEntscheidungZulaessigArt8
        { unterlassungsArt := unterlassungsArt
          verstossArt2Abs1 := verstossErgebnis
          einzelneVerbraucherWillensaeusserung := false
          tatsaechlicherVerlustOderSchadenNachgewiesen := false
          vorsatzOderFahrlaessigkeitNachgewiesen := false
          nationaleKonsultationspflichtArt8Abs4 := nationaleKonsultationspflicht
          konsultationsersuchenZugegangen := nationaleKonsultationspflicht
          verstossDurchUnternehmerBeendet := false
          tageSeitZugangKonsultationsersuchen := tageSeitKonsultation }

/-! ### Brücke 2: Barrierefreiheitsrichtlinie / EAA (RL (EU) 2019/882 — `EuLawLean.EAA`)

ErwG 19 und ErwG 57 der Roaming-VO verweisen ausdrücklich auf Echtzeittext und
Gesamtgesprächsdienste nach der Barrierefreiheitsrichtlinie (RL (EU) 2019/882 — EAA). Der
Live-Vergleich mit `EAA.notrufe112PflichtAktivArt31Abs3`, `EAA.dienstleistungSachlichErfasstArt2Abs2`
und `EAA.produktSachlichErfasstArt2Abs1` zeigt die **bewusste zeitliche Staffelung** zwischen
* der Roaming-VO-Informationspflicht über bereits im besuchten Staat *vorgeschriebene*
  Notrufzugangsarten (`1. 7. 2022` / Datenbankpflicht `1. 6. 2023`, flankiert durch die schon
  geltende Gleichwertigkeitspflicht aus **Art. 109 Abs. 5 EECC** — vgl. ErwG 19 — sowie die
  **Delegierte VO (EU) 2023/444**), und
* der EAA-Beantwortungspflicht der Notrufabfragestellen (`28. 6. 2025` bzw. mit mitgliedstaatlichem
  Aufschub `28. 6. 2027`).
Zugleich zeigt der Vergleich die **unterschiedliche M2M-Abgrenzung**: Der EAA klammert reine
M2M-Übertragungsdienste sachlich aus, während die Roaming-VO M2M grundsätzlich erfasst (ErwG 21)
und nur in **Art. 14 Abs. 5** (Datenroaming-Transparenz/Kostenairbag) ausnimmt — nicht jedoch
bei Art. 15. -/

/-- Kombinierter Barrierefreiheitsstatus für Notrufe `112` im Roaming (Roaming-VO × EAA). -/
structure Notruf112EaaBrueckenStatus where
  roamingNotrufEntgeltfreiArt12 : Bool
  roamingDatenbankInfoPflichtArt24 : Bool
  eaaKommunikationsdienstErfasst : Bool
  eaaEndgeraetErfasst : Bool
  eaaNotruf112BeantwortungAktiv : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke zu `EuLawLean.EAA`: Verknüpft VO (EU) 2022/612 Art. 12, 15, 24 mit
    `EAA.dienstleistungSachlichErfasstArt2Abs2`, `EAA.produktSachlichErfasstArt2Abs1` und
    `EAA.notrufe112PflichtAktivArt31Abs3`. -/
def notruf112EaaBruecke
    (datum : DatumZahl)
    (mitgliedstaatEaaAufschubBis : Option DatumZahl)
    (nurM2mUebertragung : Bool) : Notruf112EaaBrueckenStatus where
  roamingNotrufEntgeltfreiArt12 := verordnungInKraft datum
  roamingDatenbankInfoPflichtArt24 := datenbankInfoPflichtAktivArt24 datum
  eaaKommunikationsdienstErfasst :=
    EAA.dienstleistungSachlichErfasstArt2Abs2
      .spezialitaetArt2Abs2c (.elektronischeKommunikation nurM2mUebertragung)
  eaaEndgeraetErfasst :=
    EAA.produktSachlichErfasstArt2Abs1 .verbraucherendgeraetKommunikation
  eaaNotruf112BeantwortungAktiv :=
    EAA.notrufe112PflichtAktivArt31Abs3 datum mitgliedstaatEaaAufschubBis

/-! ### Brücke 3: ePrivacy-RL (RL 2002/58/EG — `EuLawLean.ePrivacy`)

Nach Art. 12 und Art. 3 Abs. 6 UAbs. 1 Satz 2 VO (EU) 2022/612 müssen Angaben zum Anruferstandort
bei Notrufen kostenlos an die am besten geeignete Notrufabfragestelle übermittelt werden (ErwG 10
betont die Fortgeltung der RL 2002/58/EG). Die Live-Brücke zu
`ePrivacy.standortdatenVerarbeitungZulaessigArt9` zeigt, wie Art. 10 Buchst. b ePrivacy selbst bei
fehlender Einwilligung und aktiver zeitweiser Untersagung die Standortübermittlung freigibt. -/

/-- Live-Brücke zu `EuLawLean.ePrivacy`: Prüft die datenschutzrechtliche Zulässigkeit der
    Standortdaten-Übermittlung beim Roaming-Notruf (Art. 12 Roaming-VO × Art. 9–10 ePrivacy-RL). -/
def notrufStandortdatenBrueckeEPrivacy
    (istNotrufAnAnerkanntePsap : Option Bool)
    (kundeHatStandortdatenUntersagt : Bool) : Ergebnis :=
  ePrivacy.standortdatenVerarbeitungZulaessigArt9
    { anonymisiert := false
      erforderlichFuerDienstMitZusatznutzen := some false
      vorherigeMitteilungInklDritteArt9Abs1 := false
      einwilligung := none
      zeitweiseUntersagungArt9Abs2 := kundeHatStandortdatenUntersagt
      nurBeauftragtePersonenArt9Abs3 := true
      ausnahmeArt10 := .notrufeinrichtung_b istNotrufAnAnerkanntePsap
      nationaleErmaechtigungArt15Abs1 := some false }

/-! ### Brücke 4: Verbraucherrechte-RL (RL 2011/83/EU — `EuLawLean.Verbraucherrechte`)

Verknüpft die vorvertraglichen Informationspflichten und das Erfordernis einer *bewussten Wahl*
alternativer Roamingtarife (Art. 8 Abs. 2–4, Art. 13 Abs. 4, Art. 14 Abs. 1 Roaming-VO) live mit
`Verbraucherrechte.istVerbraucher`, `Verbraucherrechte.geltungsModus`, `art8Abs2Anwendbar`,
`art22Anwendbar` und `zusatzentgeltErstattungsanspruch`. -/

/-- Kombiniertes Ergebnis der Prüfung eines online geschlossenen Mobilfunkvertrags mit
    Roamingdiensten nach Roaming-VO und Verbraucherrechte-RL. -/
structure RoamingVerbraucherrechteBrueckenStatus where
  roamingReguliert : Bool
  crdVerbraucherStatus : Ergebnis
  crdGeltungsModus : Verbraucherrechte.GeltungsModus
  crdButtonLoesungGilt : Bool
  crdVerbotVoreingestellterZusatzentgelteGilt : Bool
  crdErstattungsanspruchBeiVoreingestelltemTarif : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke zu `EuLawLean.Verbraucherrechte`: Vergleicht den Schutz nach Roaming-VO mit der
    Anwendbarkeit der Verbraucherrechte-RL (Verbraucher vs. Geschäftskunde, Mobilfunkvertrag vs.
    Telekom-Einzelverbindung nach Art. 3 Abs. 3 Buchst. m CRD, voreingestellter Zusatz-Roamingtarif
    nach Art. 22 CRD). -/
def roamingVerbraucherrechteBruecke
    (roamingFall : EndkundenRoamingFall)
    (rechtsform : Verbraucherrechte.Rechtsform)
    (zweck : Verbraucherrechte.Handlungszweck)
    (sachbereich : Verbraucherrechte.Sachbereich)
    (vertriebsweg : Verbraucherrechte.Vertriebsweg)
    (voreingestelltesZusatzRoamingEntgelt : Bool) : RoamingVerbraucherrechteBrueckenStatus :=
  let verbraucher := Verbraucherrechte.istVerbraucher .erwg17NichtUeberwiegend rechtsform zweck
  let gegenleistung : Verbraucherrechte.Gegenleistung := .geldpreis 2999
  let modus :=
    if verbraucher == .ja then
      Verbraucherrechte.geltungsModus sachbereich .dienstleistungsvertrag vertriebsweg gegenleistung
    else
      .ausgeschlossen
  { roamingReguliert := istRegulierterEndkundenRoamingdienst roamingFall
    crdVerbraucherStatus := verbraucher
    crdGeltungsModus := modus
    crdButtonLoesungGilt :=
      Verbraucherrechte.art8Abs2Anwendbar modus vertriebsweg gegenleistung
    crdVerbotVoreingestellterZusatzentgelteGilt :=
      Verbraucherrechte.art22Anwendbar modus
    crdErstattungsanspruchBeiVoreingestelltemTarif :=
      Verbraucherrechte.zusatzentgeltErstattungsanspruch
        modus voreingestelltesZusatzRoamingEntgelt false voreingestelltesZusatzRoamingEntgelt }

/-! ## Beweise, Grenzfälle und Live-Cross-Act-Theoreme -/

/-- Art. 13 Abs. 1–2: Automatische Einreise-Preisinformation vs. Mehrwertdienste-Warnung —
    beweist insbesondere die Lücke in Art. 13 Abs. 1 UAbs. 7 (keine Mehrwertdienste-Warnpflicht
    bei nicht-terrestrischen Netzen und Drittstaaten!) sowie die Ausnahme für Geräte ohne SMS. -/
theorem art13_transparenz_und_nicht_terrestrische_abgrenzung :
    let euEinreise : EinreiseTransparenzLageArt13 :=
      { datum := 20250601, heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .ES
        geraetHatSmsFunktion := true, kundeHatBenachrichtigungAbgelehnt := false
        kundeMitBehinderungWuenschtSprachmitteilung := true }
    -- EU-Besuchsnetz: Preisinfo, Mehrwertdienste-Warnung und Sprachmitteilung alle aktiv
    automatischePreisinfoPflichtArt13Abs1 euEinreise = true ∧
    mehrwertdiensteWarnungPflichtArt13Abs1Uabs3 euEinreise = true ∧
    sprachmitteilungBehinderungPflichtArt13Abs1Uabs6 euEinreise = true ∧
    -- Schiff/Flugzeug: Preisinfo & Sprachmitteilung aktiv, aber Mehrwertdienste-Warnung AUSGENOMMEN!
    automatischePreisinfoPflichtArt13Abs1
      { euEinreise with genutztesNetz := .nichtTerrestrischSchiffOderFlugzeug } = true ∧
    mehrwertdiensteWarnungPflichtArt13Abs1Uabs3
      { euEinreise with genutztesNetz := .nichtTerrestrischSchiffOderFlugzeug } = false ∧
    -- Drittstaat: Preisinfo aktiv, Mehrwertdienste-Warnung AUSGENOMMEN!
    automatischePreisinfoPflichtArt13Abs1
      { euEinreise with genutztesNetz := .drittstaatAusserhalbEU } = true ∧
    mehrwertdiensteWarnungPflichtArt13Abs1Uabs3
      { euEinreise with genutztesNetz := .drittstaatAusserhalbEU } = false ∧
    -- Gerät ohne SMS-Funktion (Art. 13 Abs. 2 Satz 3): Pflichten nach Abs. 1 entfallen
    automatischePreisinfoPflichtArt13Abs1
      { euEinreise with geraetHatSmsFunktion := false } = false := by
  decide

/-- Art. 14 Abs. 4, 5, 8: Beidseitige Grenzfälle für den **50-EUR-Standardhöchstbetrag**
    (einschließlich unbestimmtem Merkmal „nahe bei 50 EUR“ und Zurückweisung unzulässiger
    Standardgrenzen wie `9 000` Cent), die **80-%-Warnung (`3999` vs. `4000` Cent)**, die
    **100-EUR-Zusatzmeldung und erneute Abschaltpflicht (`10000` vs. `10001` Cent — nur bei
    Standardhöchstbetrag, nicht bei gewählter 150-EUR-Grenze!)**, M2M-Ausnahme, nicht-terrestrische
    Netze und Drittland-Echtzeitausnahme sowie DE-vs.-EN/FR-Satz-3-Lesart. -/
theorem art14_kostenairbag_grenzfaelle_und_lesarten :
    -- 50-EUR-Standardhöchstbetrag beidseitig & „nahe bei 50 EUR“ ehrlich dreiwertig:
    standardObergrenzeZulaessigArt14 5000 none = .ja ∧
    standardObergrenzeZulaessigArt14 5001 (some true) = .nein ∧
    standardObergrenzeZulaessigArt14 0 (some true) = .nein ∧
    standardObergrenzeZulaessigArt14 1 none = .offen ∧
    standardObergrenzeZulaessigArt14 1 (some false) = .nein ∧
    standardObergrenzeZulaessigArt14 4950 (some true) = .ja ∧
    let basis : KostenairbagLageArt14 :=
      { datum := 20250701, heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .AT
        istM2mGeraet := false, echtzeitUeberwachungZugelassen := true
        airbagTyp := .standardObergrenze 5000 (some true), warnung80ProzentAbgelehnt := false
        monatsVerbrauchOhneMwstCent := 3999
        kundeVerlangtFortsetzungNachObergrenze := false
        kundeVerlangtFortsetzungNach100EurMeldung := false }
    -- Unzulässige Standardobergrenze (9000 Cent > 50 EUR) wird NICHT ungeprüft für 80-%-Warnung verarbeitet!
    warnung80ProzentFaelligArt14 .strengerWortlautNurDrittstaaten
      { basis with airbagTyp := .standardObergrenze 9000 none, monatsVerbrauchOhneMwstCent := 7200 } = .offen ∧
    diensteEinstellungPflichtArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with airbagTyp := .standardObergrenze 9000 none, monatsVerbrauchOhneMwstCent := 9000 } = .offen ∧
    -- 80-%-Vorabwarnung beidseitig bei 5000 Cent Grenze: 3999 Cent = .nein, 4000 Cent = .ja!
    warnung80ProzentFaelligArt14 .strengerWortlautNurDrittstaaten basis = .nein ∧
    warnung80ProzentFaelligArt14 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 4000 } = .ja ∧
    -- Dienste-Einstellung bei Erreichen von 5000 Cent (4999 = .nein, 5000 = .ja, nach Fortsetzung = .nein)
    diensteEinstellungPflichtArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 4999 } = .nein ∧
    diensteEinstellungPflichtArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 5000 } = .ja ∧
    diensteEinstellungPflichtArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 5000
                   kundeVerlangtFortsetzungNachObergrenze := true } = .nein ∧
    -- 100-EUR-Zusatzmeldung & ERNEUTE Abschaltpflicht beidseitig (> 10000 Cent):
    -- Bei 10000 Cent nach 50-EUR-Fortsetzung: noch keine Zusatzmeldung (.nein) und keine Abschaltung (.nein).
    zusatzmeldung100EurFaelligArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 10000
                   kundeVerlangtFortsetzungNachObergrenze := true } = .nein ∧
    diensteEinstellungPflichtArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 10000
                   kundeVerlangtFortsetzungNachObergrenze := true } = .nein ∧
    -- Bei 10001 Cent nach 50-EUR-Fortsetzung OHNE Reaktion auf 100-EUR-Meldung:
    -- Zusatzmeldung (.ja) UND erneute Abschaltpflicht (.ja)! Erst erneute Fortsetzung hebt sie auf (.nein).
    zusatzmeldung100EurFaelligArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 10001
                   kundeVerlangtFortsetzungNachObergrenze := true } = .ja ∧
    diensteEinstellungPflichtArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 10001
                   kundeVerlangtFortsetzungNachObergrenze := true } = .ja ∧
    diensteEinstellungPflichtArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with monatsVerbrauchOhneMwstCent := 10001
                   kundeVerlangtFortsetzungNachObergrenze := true
                   kundeVerlangtFortsetzungNach100EurMeldung := true } = .nein ∧
    -- Gewählte höhere Obergrenze (150 EUR): 100-EUR-Zusatzmeldung greift nach Wortlaut NICHT (.nein)!
    zusatzmeldung100EurFaelligArt14Abs4 .strengerWortlautNurDrittstaaten
      { basis with airbagTyp := .individuellGewaehlteObergrenze 15000
                   monatsVerbrauchOhneMwstCent := 10500 } = .nein ∧
    -- M2M-Gerät: vollständig von Art. 14 Abs. 4 ausgenommen (Art. 14 Abs. 5)
    kostenairbagAnwendbarArt14 .strengerWortlautNurDrittstaaten { basis with istM2mGeraet := true } = false ∧
    -- Nicht-terrestrisches Netz (Schiff/Flugzeug) ohne Echtzeit-Überwachung: Lesartentrennung!
    kostenairbagAnwendbarArt14 .strengerWortlautNurDrittstaaten
      { basis with genutztesNetz := .nichtTerrestrischSchiffOderFlugzeug
                   echtzeitUeberwachungZugelassen := false } = true ∧
    kostenairbagAnwendbarArt14 .analogNichtTerrestrisch
      { basis with genutztesNetz := .nichtTerrestrischSchiffOderFlugzeug
                   echtzeitUeberwachungZugelassen := false } = false ∧
    -- Drittland ohne Echtzeit-Überwachung: kein Kostenairbag, aber SMS-Warnpflicht (Art. 14 Abs. 8 UAbs. 3)
    kostenairbagAnwendbarArt14 .strengerWortlautNurDrittstaaten
      { basis with genutztesNetz := .drittstaatAusserhalbEU
                   echtzeitUeberwachungZugelassen := false } = false ∧
    drittlandFehlendeEchtzeitSmsPflichtArt14Abs8
      { basis with genutztesNetz := .drittstaatAusserhalbEU
                   echtzeitUeberwachungZugelassen := false } = true ∧
    -- Sprachfassungsabweichung Art. 14 Abs. 4 UAbs. 7 Satz 3 (DE Singular vs. EN/FR Plural)
    fortsetzungsHinweisIn50EurMeldungPflicht .enFrPluralBeideMeldungen = true ∧
    fortsetzungsHinweisIn50EurMeldungPflicht .deSingularNur100EurMeldung = false := by
  decide

/-- Art. 15, 18, 19, 24: Beidseitige Stichtagsgrenzen für die Datenbank-Informationspflicht nach
    Art. 24 UAbs. 2 (`20230531` vs. `20230601` für Art. 15 Abs. 2) und das Außerkrafttreten
    (`20320630` vs. `20320701`), sofortige Geltung der Warn-App-Pflicht nach Art. 15 UAbs. 3 auch
    vor dem 1. Juni 2023 (z. B. `20230301`) sowie ehrliches `.offen` bei nationalen Sanktionen. -/
theorem art15_art19_art24_stichtage_und_aufsicht :
    -- Beidseitige Stichtagsgrenze 1. Juni 2023 (Art. 24 UAbs. 2)
    datenbankInfoPflichtAktivArt24 20230531 = false ∧
    datenbankInfoPflichtAktivArt24 20230601 = true ∧
    -- Beidseitige Stichtagsgrenze 30. Juni 2032 (Art. 24 UAbs. 3)
    datenbankInfoPflichtAktivArt24 20320630 = true ∧
    datenbankInfoPflichtAktivArt24 20320701 = false ∧
    -- Notruf-112-Transparenz (Art. 15 Abs. 2 — alternative Zugangsarten):
    -- am 31. 5. 2023 ohne Datenbank noch .ja, ab 1. 6. 2023 .nein!
    notrufTransparenzKonformArt15
      { datum := 20230531, heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .NL
        smsUeber112UndBarrierefreieWebseiteGesendet := true
        webseiteBarrierefreiFuerMenschenMitBehinderungen := some true
        besuchterMsHatWarnAppInDatenbankGemeldet := false
        warnAppHinweisUndLinkBereitgestellt := false
        datenbankAlternativeZugangsartenAktuell := false } = .ja ∧
    notrufTransparenzKonformArt15
      { datum := 20230601, heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .NL
        smsUeber112UndBarrierefreieWebseiteGesendet := true
        webseiteBarrierefreiFuerMenschenMitBehinderungen := some true
        besuchterMsHatWarnAppInDatenbankGemeldet := false
        warnAppHinweisUndLinkBereitgestellt := false
        datenbankAlternativeZugangsartenAktuell := false } = .nein ∧
    -- Art. 15 UAbs. 3 (Warn-App) wird von Art. 24 UAbs. 2 NICHT aufgeschoben:
    -- bereits am 1. 3. 2023 führt ein fehlender Warn-App-Hinweis trotz gemeldeter App zu .nein!
    notrufTransparenzKonformArt15
      { datum := 20230301, heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .NL
        smsUeber112UndBarrierefreieWebseiteGesendet := true
        webseiteBarrierefreiFuerMenschenMitBehinderungen := some true
        besuchterMsHatWarnAppInDatenbankGemeldet := true
        warnAppHinweisUndLinkBereitgestellt := false
        datenbankAlternativeZugangsartenAktuell := false } = .nein ∧
    notrufTransparenzKonformArt15
      { datum := 20230301, heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .NL
        smsUeber112UndBarrierefreieWebseiteGesendet := true
        webseiteBarrierefreiFuerMenschenMitBehinderungen := some true
        besuchterMsHatWarnAppInDatenbankGemeldet := true
        warnAppHinweisUndLinkBereitgestellt := true
        datenbankAlternativeZugangsartenAktuell := false } = .ja ∧
    -- Ungeklärte Barrierefreiheit der Webseite → ehrlich .offen
    notrufTransparenzKonformArt15
      { datum := 20250601, heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .NL
        smsUeber112UndBarrierefreieWebseiteGesendet := true
        webseiteBarrierefreiFuerMenschenMitBehinderungen := none
        besuchterMsHatWarnAppInDatenbankGemeldet := false
        warnAppHinweisUndLinkBereitgestellt := false
        datenbankAlternativeZugangsartenAktuell := true } = .offen ∧
    -- Art. 18 Abs. 1: grenzüberschreitend ohne GEREK-Meldung bzw. ohne Abwarten nicht entscheidungsreif
    nrbStreitbeilegungEntscheidungsreifArt18Abs1 true false false false = false ∧
    nrbStreitbeilegungEntscheidungsreifArt18Abs1 true true true false = false ∧
    nrbStreitbeilegungEntscheidungsreifArt18Abs1 true true true true = true ∧
    -- Art. 19: materielle Angemessenheit nationaler Sanktionen ehrlich .offen
    sanktionsregimeKonformArt19 true true none = .offen ∧
    sanktionsregimeKonformArt19 false true (some true) = .nein := by
  decide

/-- **Live-Cross-Act-Brücke 1 (Verbandsklagen-RL × Roaming-VO):**
    Beweist:
    1. Den zeitlich exakten Anhang-I-Status der **VO (EU) 2022/612** über Art. 23 UAbs. 2 auf
       Anhang I Nr. `(42)` RL (EU) 2020/1828 (am `20220630` war VO 2022/612 noch nicht in Kraft,
       während VO (EU) Nr. 531/2012 unmittelbar in Nr. (42) stand — nahtlose Fortsetzung ab
       `20220701` bis `20320630`, Auslaufen ab `20320701`).
    2. Den vorgeschalteten Anwendungsbeginn der Verbandsklagen-RL am **25. Juni 2023** über
       `Verbandsklagen.bestimmeRegimeArt22` (`20220801` und `20230624` → `.nein`, `20230625` → `.ja`).
    3. Live die Statthaftigkeit einer Unterlassungsentscheidung (`Verbandsklagen.unterlassungsEntscheidungZulaessigArt8`)
       sowohl bei grundlosem RLAH-Aufschlag als auch bei **überhöhtem Fair-Use-Aufschlag über dem
       Art.-8-Deckel** (`1 000 EUR/GB` bzw. `111` Cent/GB vs. zulässiger `110` Cent/GB in 2026)! -/
theorem bruecke_verbandsklagen_anhangI_nr42_umleitung :
    let fallDaten : EndkundenRoamingFall :=
      { heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .FR
        vertragErmoeglichtUnionsweitesRoaming := true, dienst := .daten
        gegenstelleInDerUnion := true, kunde := .verbraucher
        kontext := .voruebergehendeReise }
    let rlahVerstoss : RlahEntgeltLageArt4Abs1 :=
      { roamingFall := fallDaten
        aufgeschlagenesEntgeltJeEinheit := 50
        allgemeinesAuslandsEntgeltMilliEur := 0
        fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false }
    let fupUeberhoehterAufschlag : RlahEntgeltLageArt4Abs1 :=
      { roamingFall := fallDaten
        aufgeschlagenesEntgeltJeEinheit := 100000 -- 1 000 EUR/GB nach Fair-Use-Überschreitung!
        allgemeinesAuslandsEntgeltMilliEur := 0
        fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false }
    let klage :=
      roamingVerbandsklageUnterlassungStatthaft
        .teleologischUeberRueckverweisArt9Abs1 .wortlautLueckeNachStreichung
    -- Zeitliche Grenzen der Art.-23-Umleitung für VO (EU) 2022/612 (nahtlose Fortsetzung nach VO 531/2012)
    roamingAnhangIStatusVerbandsklagen 20220630 = .nichtInAnhangI ∧
    roamingAnhangIStatusVerbandsklagen 20220701 = .ueberUmleitungsnormInAnhangI 42 ∧
    roamingAnhangIStatusVerbandsklagen 20320630 = .ueberUmleitungsnormInAnhangI 42 ∧
    roamingAnhangIStatusVerbandsklagen 20320701 = .nichtInAnhangI ∧
    -- Geltungsbeginn der Verbandsklagen-RL (Art. 22, 24 RL (EU) 2020/1828): vor 25. 6. 2023 noch .nein!
    klage 20220801 rlahVerstoss .einstweiligeVerfuegung false 0 = .nein ∧
    klage 20230624 rlahVerstoss .einstweiligeVerfuegung false 0 = .nein ∧
    klage 20230625 rlahVerstoss .einstweiligeVerfuegung false 0 = .ja ∧
    -- Live-Aufruf gegen Verbandsklagen: einstweilige Verfügung sofort zulässig (ohne Konsultation),
    -- endgültige Unterlassung bei nationaler Konsultationspflicht am Tag 13 noch .nein, am Tag 14 .ja!
    klage 20260601 rlahVerstoss .einstweiligeVerfuegung true 0 = .ja ∧
    klage 20260601 rlahVerstoss .endgueltigeEntscheidung true 13 = .nein ∧
    klage 20260601 rlahVerstoss .endgueltigeEntscheidung true 14 = .ja ∧
    -- Durchschlag des Art.-8-Deckels in die Verbandsklagen-Brücke (2026: Deckel 110 Cent/GB):
    -- 1 000 EUR/GB nach FUP-Überschreitung → Verstoß → Unterlassung statthaft (.ja)!
    -- 110 Cent/GB (am Deckel) → kein Verstoß (.nein); 111 Cent/GB → Verstoß (.ja)!
    klage 20260601 fupUeberhoehterAufschlag .einstweiligeVerfuegung false 0 = .ja ∧
    klage 20260601 { fupUeberhoehterAufschlag with aufgeschlagenesEntgeltJeEinheit := 110 }
      .einstweiligeVerfuegung false 0 = .nein ∧
    klage 20260601 { fupUeberhoehterAufschlag with aufgeschlagenesEntgeltJeEinheit := 111 }
      .einstweiligeVerfuegung false 0 = .ja ∧
    -- Nach Auslaufen der Roaming-VO am 1. 7. 2032 nicht mehr über Anhang I Nr. (42) statthaft
    klage 20320701 rlahVerstoss .einstweiligeVerfuegung false 0 = .nein ∧
    -- Live-Aufruf Verfahrensmittelwahl (Art. 1 Abs. 3) & Maßnahmen (Art. 7 Abs. 4)
    Verbandsklagen.verfahrensmittelWahlZulaessigArt1Abs3 .richtlinienVerbandsklage false = .ja ∧
    Verbandsklagen.massnahmeZulaessigArt7 .unterlassung false = .ja ∧
    Verbandsklagen.massnahmeZulaessigArt7 .abhilfe false = .ja := by
  decide

/-- **Live-Cross-Act-Brücke 2 (EAA × Roaming-VO — Notruf `112` und Barrierefreiheit):**
    Beweist die bewusste zeitliche Staffelung zwischen der Roaming-VO-Notruf-Informationspflicht
    über bereits im besuchten Staat *vorgeschriebene* Zugangsarten (`1. 6. 2023`, Art. 15 & Art. 24
    UAbs. 2, flankiert von Art. 109 Abs. 5 EECC — vgl. ErwG 19 — und Delegierter VO (EU) 2023/444)
    und der EAA-Notruf-112-Beantwortungspflicht (`EAA.notrufe112PflichtAktivArt31Abs3`: ab
    `28. 6. 2025` bzw. bei Aufschub `28. 6. 2027`) sowie den M2M-Unterschied (EAA klammert reine
    M2M-Übertragung aus; die Roaming-VO nimmt M2M nur in Art. 14 Abs. 5 aus, nicht bei Art. 15). -/
theorem bruecke_eaa_notruf112_staffelung_und_m2m :
    -- 1. Juni 2023: Roaming-VO-Datenbankpflicht für im besuchten Staat vorgeschriebene 112-Alternativen
    -- ist AKTIV (flankiert durch Art. 109 Abs. 5 EECC), während die EAA-Beantwortungspflicht erst
    -- gestaffelt später greift (.nein)!
    (notruf112EaaBruecke 20230601 none false).roamingDatenbankInfoPflichtArt24 = true ∧
    (notruf112EaaBruecke 20230601 none false).eaaNotruf112BeantwortungAktiv = .nein ∧
    (notruf112EaaBruecke 20230601 none false).eaaKommunikationsdienstErfasst = true ∧
    (notruf112EaaBruecke 20230601 none false).eaaEndgeraetErfasst = true ∧
    -- 28. Juni 2025: Ohne MS-Aufschub wird EAA-112-Pflicht aktiv (.ja); mit Aufschub bis 20270628 weiter .nein!
    (notruf112EaaBruecke 20250628 none false).eaaNotruf112BeantwortungAktiv = .ja ∧
    (notruf112EaaBruecke 20250628 (some 20270628) false).eaaNotruf112BeantwortungAktiv = .nein ∧
    -- 28. Juni 2027: EAA-112-Pflicht unionsweit zwingend (.ja) auch bei maximalem Aufschub!
    (notruf112EaaBruecke 20270627 (some 20270628) false).eaaNotruf112BeantwortungAktiv = .nein ∧
    (notruf112EaaBruecke 20270628 (some 20270628) false).eaaNotruf112BeantwortungAktiv = .ja ∧
    -- M2M-Kontrast: reine M2M-Übertragung ist im EAA ausgenommen (false), während die Roaming-VO
    -- M2M nur in Art. 14 Abs. 5 (nicht aber in Art. 15) ausklammert!
    (notruf112EaaBruecke 20270628 none true).eaaKommunikationsdienstErfasst = false := by
  decide

/-- **Live-Cross-Act-Brücke 3 (ePrivacy-RL × Roaming-VO — Standortdaten beim Notruf `112`):**
    Beweist live über `ePrivacy.standortdatenVerarbeitungZulaessigArt9`, dass die kostenlose
    Übermittlung des Anruferstandorts nach Art. 12 Roaming-VO datenschutzrechtlich selbst bei
    fehlender Einwilligung und aktiver zeitweiser Standort-Untersagung über Art. 10 Buchst. b
    ePrivacy zulässig ist (`.ja`), bei fehlender Notrufeigenschaft unzulässig bleibt (`.nein`) und
    bei ungeklärter PSAP-Anerkennung ehrlich `.offen` liefert. -/
theorem bruecke_eprivacy_notruf_standortdaten :
    notrufStandortdatenBrueckeEPrivacy (some true) true = .ja ∧
    notrufStandortdatenBrueckeEPrivacy (some false) true = .nein ∧
    notrufStandortdatenBrueckeEPrivacy none true = .offen ∧
    -- Kontrast: Fangschaltung nach Art. 10 Buchst. a ePrivacy hebt Standortdatensperre NICHT auf!
    ePrivacy.standortdatenSperreAufhebbarArt10 (.boeswilligeOderBelaestigendeAnrufe_a (some true)) = .nein ∧
    ePrivacy.standortdatenSperreAufhebbarArt10 (.notrufeinrichtung_b (some true)) = .ja := by
  decide

/-- **Live-Cross-Act-Brücke 4 (Verbraucherrechte-RL × Roaming-VO — Vorvertragstransparenz,
    Voreinstellungsverbot und B2B-Abgrenzung):**
    Beweist live über `Verbraucherrechte.geltungsModus`, `art8Abs2Anwendbar`, `art22Anwendbar` und
    `zusatzentgeltErstattungsanspruch`:
    1. Beim Online-Mobilfunkvertrag mit einem Verbraucher gelten CRD (`.voll`, Button-Lösung,
       Art.-22-Erstattungsanspruch bei voreingestellter Zusatz-Roamingoption) und Roaming-VO kumulativ.
    2. Bei einer Telekom-Einzelverbindung (Art. 3 Abs. 3 Buchst. m CRD) scheidet die CRD aus
       (`.ausgeschlossen`), während reguliertes EU-Roaming weiterhin der Roaming-VO unterliegt.
    3. Bei einem Geschäftskunden (`juristischePersonPrivat`) scheidet die CRD aus
       (`crdVerbraucherStatus = .nein`), während die Roaming-VO vollen RLAH-Schutz gewährt! -/
theorem bruecke_verbraucherrechte_vorvertrag_und_b2b :
    let fallVerbraucher : EndkundenRoamingFall :=
      { heimatMitgliedstaat := .DE, genutztesNetz := .terrestrischEU .IT
        vertragErmoeglichtUnionsweitesRoaming := true, dienst := .daten
        gegenstelleInDerUnion := true, kunde := .verbraucher
        kontext := .voruebergehendeReise }
    let bVerbraucher :=
      roamingVerbraucherrechteBruecke fallVerbraucher
        .natuerlichePerson .reinPrivat .allgemein
        (.fernabsatz .onlineBenutzeroberflaeche) true
    let bEinzelverbindung :=
      roamingVerbraucherrechteBruecke fallVerbraucher
        .natuerlichePerson .reinPrivat .telekomEinzelverbindung
        (.fernabsatz .onlineBenutzeroberflaeche) true
    let bGeschaeftskunde :=
      roamingVerbraucherrechteBruecke { fallVerbraucher with kunde := .geschaeftskunde }
        .juristischePersonPrivat .reinGewerblich .allgemein
        (.fernabsatz .onlineBenutzeroberflaeche) true
    -- 1. Verbraucher-Online-Mobilfunkvertrag: kumulativer Schutz + Art.-22-Erstattung (.ja)
    bVerbraucher.roamingReguliert = true ∧
    bVerbraucher.crdVerbraucherStatus = .ja ∧
    bVerbraucher.crdGeltungsModus = .voll ∧
    bVerbraucher.crdButtonLoesungGilt = true ∧
    bVerbraucher.crdVerbotVoreingestellterZusatzentgelteGilt = true ∧
    bVerbraucher.crdErstattungsanspruchBeiVoreingestelltemTarif = .ja ∧
    -- 2. Telekom-Einzelverbindung: CRD ausgeschlossen, Roaming-VO aktiv
    bEinzelverbindung.roamingReguliert = true ∧
    bEinzelverbindung.crdGeltungsModus = .ausgeschlossen ∧
    bEinzelverbindung.crdErstattungsanspruchBeiVoreingestelltemTarif = .nein ∧
    -- 3. Geschäftskunde: CRD unanwendbar, aber Roaming-VO schützt voll!
    bGeschaeftskunde.roamingReguliert = true ∧
    bGeschaeftskunde.crdVerbraucherStatus = .nein ∧
    bGeschaeftskunde.crdGeltungsModus = .ausgeschlossen := by
  decide

end EuLawLean.Roaming
