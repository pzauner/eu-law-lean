import EuLawLean.PSD2.GeltungUndZugang

/-!
# PSD2: Autorisierung, Erstattung, Haftungsverteilung und Ausführungsfehler (Art. 64, 69–74, 76–77, 80, 88–90, 93 RL (EU) 2015/2366)

Rechtsakt: Richtlinie (EU) 2015/2366 (PSD2), konsolidierte Fassung vom 17. 1. 2025
(`02015L2366-20250117`); Erwägungsgründe (ErwG 70, 71, 72, 73, 76, 88) aus der Amtsblatt-Erstfassung
(`32015L2366`).

Text- und Verweisbefunde im konsolidierten Normtext (`02015L2366-20250117`) sowie EuGH-Rechtsprechung:
* **Art. 89 Abs. 2 UAbs. 1 (fehlerhafter Binnenverweis):** Für vom Zahlungsempfänger ausgelöste
  Zahlungsaufträge verweist die deutsche Fassung ABl. L 337, unverändert konsolidiert, auf die
  „ordnungsgemäße Übermittlung des Zahlungsauftrags an den Zahlungsdienstleister des Zahlers gemäß
  Artikel 88 Absatz 3“. Art. 88 Abs. 3 betrifft jedoch die Wiedererlangung von Geldbeträgen bei
  fehlerhaftem Kundenidentifikator; die Übermittlungspflicht bei vom Zahlungsempfänger ausgelösten
  Aufträgen steht in **Artikel 83 Absatz 3** (EN und FR verweisen zutreffend auf Art. 83 Abs. 3).
* **Art. 73 Abs. 1 Satz 1 — EuGH Rs. C-70/25 (*Tukowiecka*, Urteil vom 15. 10. 2026, CELEX
  `62025CJ0070`, Tenor und Rn. 33):** Art. 73 Abs. 1 verankert das Prinzip „erst erstatten, dann
  streiten“ (*refund first, argue later*): Ein Zahlungsdienstleister darf die unverzügliche
  Erstattung eines nicht autorisierten Zahlungsvorgangs bis zum Ende des folgenden Geschäftstags
  **nicht** unter Berufung auf eine (behauptete) grob fahrlässige Verletzung der Pflichten des
  Zahlers nach Art. 69 / Art. 74 verweigern. Art. 73 Abs. 1 kennt **nur eine einzige Ausnahme**:
  berechtigte Gründe für den Verdacht, dass Betrug vorliegt, **und** deren schriftliche Mitteilung
  an die zuständige nationale Behörde. Art. 74 regelt erst die *nachgelagerte* endgültige
  Verlustzuweisung (Regress), schiebt die Soforterstattung nach Art. 73 jedoch niemals auf.
* **Art. 74 Abs. 2 vs. Art. 74 Abs. 1 UAbs. 3 (vollständige Zahlerentlastung bei fehlender SCA):**
  Verlangt der ZDL des Zahlers keine starke Kundenauthentifizierung, trägt der Zahler einen
  finanziellen Verlust **nur** bei eigenem Betrug — selbst bei vorsätzlicher oder grob fahrlässiger
  Verletzung der Pflichten nach Art. 69 greift vollständige Haftungsfreiheit (`0` EUR).
* **Art. 2 Abs. 4 (One-Leg-Ausnahme für Art. 76–77 und Art. 89):** Bei One-Leg-Zahlungsvorgängen
  entfallen sowohl das Erstattungsrecht nach Art. 76–77 (praktisch einschlägig für nicht der
  SEPA-VO unterfallende empfängerausgelöste Zahlungen, etwa Drittlands-Kartenabbuchungen ohne
  vorherige Betragsangabe, da SEPA-Lastschriften nach Art. 1 VO (EU) Nr. 260/2012 ohnehin zwei
  EU-ansässige ZDL voraussetzen) als auch die Ausführungshaftung nach Art. 89.

Modelliert:
* **Art. 64 und Art. 80:** Autorisierung durch vorherige (oder vereinbart nachträgliche) Zustimmung,
  Widerruf bis zum Eintritt der Unwiderruflichkeit (Eingang beim ZDL nach Abs. 1; Zustimmung an
  PISP oder Empfänger nach Abs. 2; Ende des Geschäftstags vor vereinbartem Belastungs- bzw.
  Ausführungstag bei Lastschrift nach Abs. 3 und Terminauftrag nach Abs. 4 — zweiseitige Kante
  `1` vs. `0` Geschäftstage vor Termin) sowie Unautorisiertheit nachfolgender Zahlungen einer
  Zahlungsreihe nach Widerruf (Art. 64 Abs. 3 Satz 2).
* **Art. 71:** Ausschlussfrist von **13 Monaten** ab Belastungstag (exakte Monats- und Tageskante
  `⟨13, 0⟩` vs. `⟨13, 1⟩` und `⟨14, 0⟩`) zuzüglich unverzüglicher Anzeige nach Feststellung,
  **vollständiger Wegfall beider Fristen** bei unterbliebener Mitteilung oder Zugänglichmachung der
  Titel-III-Informationen (Art. 71 Abs. 1 UAbs. 2) sowie Korrekturanspruch stets direkt gegen den
  kontoführenden ZDL auch bei PISP-Beteiligung (Art. 71 Abs. 2).
* **Art. 72:** Beweislast des ZDL (und PISP in seinem Zuständigkeitsbereich) für Authentifizierung,
  ordnungsgemäße Aufzeichnung/Verbuchung und Fehlerfreiheit (Abs. 1) sowie Unzulänglichkeit bloßer
  Aufzeichnungen der Instrumentennutzung ohne unterstützende Beweismittel zum Nachweis von
  Autorisierung, Betrug oder grober Fahrlässigkeit (Abs. 2).
* **Art. 73:** Unverzügliche Erstattungspflicht des ZDL bis **spätestens Ende des folgenden
  Geschäftstags** (`1` vs. `2` Geschäftstage), Wertstellung spätestens zum Belastungsdatum
  (`wertstellungTag ≤ belastungTag`), enge Betrugsverdachtsausnahme nur mit schriftlicher
  Behördenmitteilung sowie Direktanspruch gegen den ASPSP mit Regress gegen den PISP (Abs. 2).
* **Art. 74:** Vollständige Haftungsmatrix des Zahlers:
  - Nullhaftung nach Verlustanzeige oder bei fehlendem Sperrkanal außer bei Betrug (Abs. 3),
  - vollständige Exkulpation (`0` EUR) bei fehlender starker Kundenauthentifizierung außer bei
    Betrug (Abs. 2 — einschließlich Regress gegen SCA-ablehnenden Empfänger/Acquirer),
  - unbegrenzte Haftung bei Betrug sowie vorsätzlicher oder grob fahrlässiger Verletzung des Art. 69
    (Abs. 1 UAbs. 3; mit nationaler Reduktionsoption nach letztem Unterabsatz für nicht-vorsätzliche
    und nicht-betrügerische Fälle),
  - Standard-Haftungsobergrenze **50 EUR** (`50` vs. `51` EUR bzw. `5_000` vs. `5_001` Cent) bei
    Verlust, Diebstahl oder Missbrauch, jedoch **0 EUR** bei Unbemerkbarkeit vor Zahlung (Abs. 1
    UAbs. 2 Buchst. a) oder Verursachung durch ZDL-Personal, Agenten, Zweigniederlassung oder
    Auslagerungsstelle (Abs. 1 UAbs. 2 Buchst. b).
* **Art. 76 und Art. 77:** Bedingungsloses Erstattungsrecht bei SEPA-Lastschriften (VO (EU) Nr.
  260/2012, ohne Ablehnungsrecht des ZDL nach Art. 77 Abs. 2 UAbs. 2) neben dem bedingten
  Erstattungsrecht für sonstige empfängerausgelöste Zahlungen (Abs. 1 UAbs. 1, Währungsausschluss
  Abs. 2, Rahmenvertragsausnahme mit **4-Wochen-Vorabinformation** Abs. 3 — `4` vs. `3` Wochen),
  **8-Wochen-Antragsfrist** (`8` vs. `9` Wochen; `56` vs. `57` Tage, Art. 77 Abs. 1) und
  **10-Geschäftstage-Erstattungsfrist** (`10` vs. `11` Geschäftstage, Art. 77 Abs. 2).
* **Art. 88, Art. 89, Art. 90 und Art. 93:** Haftungsbefreiung des ZDL bei fehlerhaftem
  Kundenidentifikator trotz weitergehender Angaben (Art. 88 Abs. 1, 2, 5) bei gleichzeitiger
  Wiedererlangungs- und Informationspflicht (Art. 88 Abs. 3), verschuldensunabhängige
  Ausführungshaftung mit Nachverfolgungs- und Entgeltfreiheitspflicht (Art. 89), ASPSP-Direkthaftung
  mit PISP-Regress (Art. 90) sowie Haftungsausschluss bei ungewöhnlichen und unvorhersehbaren
  Ereignissen oder gesetzlicher Bindung (Art. 93).

Nicht modelliert:
* Weitergehende zivilrechtliche Schadensersatzansprüche nach anwendbarem Vertragsrecht (Art. 73
  Abs. 3, Art. 91) sowie Inter-ZDL-Regressvereinbarungen (Art. 92 Abs. 2).
* Konkretisierung des nationalen Fahrlässigkeitsmaßstabs (ErwG 72: Bewertung grober Fahrlässigkeit
  nach nationalem Recht) — über `Option Bool` ehrlich offen gehalten.
* Empfängerüberprüfung (Verification of Payee) nach Art. 5c SEPA-VO i. d. F. VO (EU) 2024/886.
-/

namespace EuLawLean.PSD2

open EuLawLean

/-! ## Wörtliche Zitate (`02015L2366-20250117`, ErwG aus `32015L2366`) -/

def art64_1_3 : Zitat := zitat "02015L2366-20250117" "Art. 64 Abs. 1–3"
  "Die Mitgliedstaaten stellen sicher, dass ein Zahlungsvorgang nur dann als autorisiert gilt, \
  wenn der Zahler der Ausführung des Zahlungsvorgangs zugestimmt hat. Der Zahler kann einen \
  Zahlungsvorgang entweder vor oder — sofern zwischen dem Zahler und dem Zahlungsdienstleister so \
  vereinbart — nach der Ausführung autorisieren."

def art64_3 : Zitat := zitat "02015L2366-20250117" "Art. 64 Abs. 3"
  "Die Zustimmung kann vom Zahler jederzeit widerrufen werden, jedoch nur bis zu dem Zeitpunkt, \
  an dem nach Artikel 80 die Unwiderruflichkeit eintritt. Auch die Zustimmung zur Ausführung \
  mehrerer Zahlungsvorgänge kann widerrufen werden; in diesem Fall gilt jeder nachfolgende \
  Zahlungsvorgang als nicht autorisiert."

def art71_1 : Zitat := zitat "02015L2366-20250117" "Art. 71 Abs. 1"
  "Der Zahlungsdienstnutzer kann nur dann eine Korrektur eines nicht autorisierten oder fehlerhaft \
  ausgeführten Zahlungsvorgangs durch den Zahlungsdienstleister erwirken, wenn der \
  Zahlungsdienstnutzer unverzüglich nach Feststellung eines solchen Zahlungsvorgangs, der zur \
  Entstehung eines Anspruchs — einschließlich eines solchen nach Artikel 89 — geführt hat, jedoch \
  spätestens 13 Monate nach dem Tag der Belastung seinen Zahlungsdienstleister hiervon \
  unterrichtet. Die in Unterabsatz 1 festgelegten Fristen gelten nicht, wenn der \
  Zahlungsdienstleister die Angaben nach Titel III zu dem betreffenden Zahlungsvorgang nicht \
  mitgeteilt oder nicht zugänglich gemacht hat."

def art71_2 : Zitat := zitat "02015L2366-20250117" "Art. 71 Abs. 2"
  "Ist ein Zahlungsauslösedienstleister beteiligt, erwirkt der Zahlungsdienstnutzer unbeschadet \
  des Artikels 73 Absatz 2 und des Artikels 89 Absatz 1 eine Korrektur von dem kontoführenden \
  Zahlungsdienstleister gemäß Absatz 1."

def art72_1 : Zitat := zitat "02015L2366-20250117" "Art. 72 Abs. 1"
  "Die Mitgliedstaaten schreiben vor, dass ein Zahlungsdienstleister in dem Fall, dass ein \
  Zahlungsdienstnutzer bestreitet, einen ausgeführten Zahlungsvorgang autorisiert zu haben, oder \
  geltend macht, dass der Zahlungsvorgang nicht ordnungsgemäß ausgeführt wurde, nachweisen muss, \
  dass der Zahlungsvorgang authentifiziert war, ordnungsgemäß aufgezeichnet und verbucht und \
  nicht durch eine technische Panne oder einen anderen Mangel des von dem Zahlungsdienstleister \
  erbrachten Dienstes beeinträchtigt wurde."

def art72_2 : Zitat := zitat "02015L2366-20250117" "Art. 72 Abs. 2"
  "Bestreitet ein Zahlungsdienstnutzer, einen ausgeführten Zahlungsvorgang autorisiert zu haben, \
  so reicht die vom Zahlungsdienstleister, gegebenenfalls einschließlich des \
  Zahlungsauslösedienstleisters aufgezeichnete Nutzung eines Zahlungsinstruments für sich gesehen \
  nicht notwendigerweise aus, um nachzuweisen, dass der Zahler entweder den Zahlungsvorgang \
  autorisiert oder aber in betrügerischer Absicht gehandelt oder eine oder mehrere seiner \
  Pflichten nach Artikel 69 vorsätzlich oder grob fahrlässig verletzt hat. Der \
  Zahlungsdienstleister, gegebenenfalls einschließlich des Zahlungsauslösedienstleisters, muss \
  unterstützende Beweismittel vorlegen, um Betrug oder grobe Fahrlässigkeit des \
  Zahlungsdienstnutzers nachzuweisen."

def art73_1 : Zitat := zitat "02015L2366-20250117" "Art. 73 Abs. 1"
  "Die Mitgliedstaaten stellen unbeschadet des Artikels 71 sicher, dass im Falle eines nicht \
  autorisierten Zahlungsvorgangs der Zahlungsdienstleister des Zahlers diesem den Betrag des \
  nicht autorisierten Zahlungsvorgangs unverzüglich, auf jeden Fall spätestens bis zum Ende des \
  folgenden Geschäftstags erstattet, nachdem er von dem Zahlungsvorgang Kenntnis erhalten hat \
  oder dieser ihm angezeigt wurde, es sei denn, er hat berechtigte Gründe für den Verdacht, dass \
  Betrug vorliegt, und teilt der zuständigen nationalen Behörde diese Gründe schriftlich mit. Der \
  Zahlungsdienstleister des Zahlers bringt gegebenenfalls das belastete Zahlungskonto wieder auf \
  den Stand, auf dem es sich ohne den nicht autorisierten Zahlungsvorgang befunden hätte. Dabei \
  wird sichergestellt, dass der Betrag auf dem Zahlungskonto des Zahlers spätestens zum Datum der \
  Belastung des Kontos wertgestellt wird."

def art73_2_satz1 : Zitat := zitat "02015L2366-20250117" "Art. 73 Abs. 2"
  "Wird der Zahlungsvorgang über einen Zahlungsauslösedienstleister ausgelöst, so erstattet der \
  kontoführende Zahlungsdienstleister unverzüglich, auf jeden Fall spätestens bis zum Ende des \
  folgenden Geschäftstags den Betrag des nicht autorisierten Zahlungsvorgangs und bringt das \
  belastete Zahlungskonto gegebenenfalls wieder auf den Stand, auf dem es sich ohne den nicht \
  autorisierten Zahlungsvorgang befunden hätte."

def art74_1 : Zitat := zitat "02015L2366-20250117" "Art. 74 Abs. 1"
  "Abweichend von Artikel 73 kann der Zahler dazu verpflichtet werden, Schäden, die infolge eines \
  nicht autorisierten Zahlungsvorgangs unter Nutzung eines verlorenen oder gestohlenen \
  Zahlungsinstruments oder infolge der missbräuchlichen Verwendung eines Zahlungsinstruments \
  entstehen, bis höchstens 50 EUR zu tragen. Unterabsatz 1 findet keine Anwendung, wenn a) der \
  Verlust, der Diebstahl oder die missbräuchliche Verwendung des Zahlungsinstruments für den \
  Zahler vor einer Zahlung nicht bemerkbar war, es sei denn, der Zahler hat selbst in \
  betrügerischer Absicht gehandelt oder b) der Verlust durch Handlungen oder Unterlassungen eines \
  Angestellten oder eines Agenten, einer Zweigniederlassung eines Zahlungsdienstleisters oder \
  einer Stelle, an den bzw. die Tätigkeiten ausgelagert werden, verursacht wurde. Der Zahler \
  trägt alle Verluste, die in Verbindung mit nicht autorisierten Zahlungsvorgängen entstanden \
  sind, wenn er sie in betrügerischer Absicht oder durch vorsätzliche oder grob fahrlässige \
  Verletzung einer oder mehrerer der Pflichten nach Artikel 69 herbeigeführt hat. In diesen \
  Fällen findet der Höchstbetrag nach Unterabsatz 1 keine Anwendung."

def art74_1_reduktion : Zitat := zitat "02015L2366-20250117" "Art. 74 Abs. 1"
  "Wenn der Zahler weder in betrügerischer Absicht gehandelt hat noch seinen Pflichten nach \
  Artikel 69 vorsätzlich nicht nachgekommen ist, können die Mitgliedstaaten die Haftung nach dem \
  vorliegenden Absatz einschränken, wobei sie insbesondere der Art der personalisierten \
  Sicherheitsmerkmale sowie den besonderen Umständen Rechnung tragen, unter denen der Verlust, \
  der Diebstahl oder die missbräuchliche Verwendung des Zahlungsinstruments stattgefunden hat."

def art74_2 : Zitat := zitat "02015L2366-20250117" "Art. 74 Abs. 2"
  "Verlangt der Zahlungsdienstleister des Zahlers keine starke Kundenauthentifizierung, so trägt \
  der Zahler einen finanziellen Verlust nur, wenn der Zahler in betrügerischer Absicht gehandelt \
  hat. Akzeptiert der Zahlungsempfänger oder der Zahlungsdienstleister des Zahlungsempfängers \
  eine starke Kundenauthentifizierung nicht, muss er dem Zahlungsdienstleister des Zahlers den \
  finanziellen Schaden ersetzen."

def art74_3 : Zitat := zitat "02015L2366-20250117" "Art. 74 Abs. 3"
  "Nach einer Anzeige gemäß Artikel 69 Absatz 1 Buchstabe b trägt der Zahler keine finanziellen \
  Folgen der Nutzung des verlorenen, gestohlenen oder missbräuchlich verwendeten \
  Zahlungsinstruments, es sei denn, er hat in betrügerischer Absicht gehandelt. Stellt der \
  Zahlungsdienstleister nicht nach Artikel 70 Absatz 1 Buchstabe c geeignete Mittel bereit, um \
  jederzeit den Verlust, Diebstahl oder die missbräuchliche Verwendung eines Zahlungsinstruments \
  anzeigen zu können, so haftet der Zahler nicht für die finanziellen Folgen der Nutzung dieses \
  Zahlungsinstruments, es sei denn, er hat in betrügerischer Absicht gehandelt."

def art76_1_uabs4 : Zitat := zitat "02015L2366-20250117" "Art. 76 Abs. 1"
  "Unbeschadet des Absatzes 3 dieses Artikels stellen die Mitgliedstaaten sicher, dass der Zahler \
  bei Lastschriften nach Artikel 1 der Verordnung (EU) Nr. 260/2012 zusätzlich zu dem Anspruch \
  nach Unterabsatz 1 des vorliegenden Absatzes einen bedingungslosen Anspruch auf Erstattung \
  innerhalb der Fristen des Artikels 77 der vorliegenden Richtlinie hat."

def art76_3 : Zitat := zitat "02015L2366-20250117" "Art. 76 Abs. 3"
  "In einem Rahmenvertrag zwischen dem Zahler und dem Zahlungsdienstleister kann vereinbart \
  werden, dass der Zahler keinen Anspruch auf Erstattung hat, wenn a) er die Zustimmung zur \
  Ausführung des Zahlungsvorgangs dem Zahlungsdienstleister direkt erteilt hat und b) ihm \
  gegebenenfalls die Informationen über den anstehenden Zahlungsvorgang in einer vereinbarten \
  Form mindestens vier Wochen vor dem Fälligkeitstermin vom Zahlungsdienstleister oder vom \
  Zahlungsempfänger mitgeteilt oder zugänglich gemacht wurden."

def art77_1_2 : Zitat := zitat "02015L2366-20250117" "Art. 77 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass der Zahler die Erstattung eines autorisierten und von \
  einem oder über einen Zahlungsempfänger ausgelösten Zahlungsvorgangs nach Artikel 76 innerhalb \
  von acht Wochen ab dem Zeitpunkt der Belastung des betreffenden Geldbetrags verlangen kann. (2) \
  Der Zahlungsdienstleister erstattet innerhalb von zehn Geschäftstagen nach Erhalt eines \
  Erstattungsbegehrens entweder den vollständigen Betrag des Zahlungsvorgangs, oder er teilt dem \
  Zahler die Gründe für die Ablehnung der Erstattung unter Angabe der Stellen mit, an die sich \
  der Zahler nach den Artikeln 99 bis 102 wenden kann, wenn er diese Begründung nicht akzeptiert. \
  Das Recht des Zahlungsdienstleisters nach Unterabsatz 1 dieses Absatzes, eine Erstattung \
  abzulehnen, erstreckt sich nicht auf den Fall nach Artikel 76 Absatz 1 Unterabsatz 4."

def art80_1_4 : Zitat := zitat "02015L2366-20250117" "Art. 80 Abs. 1–4"
  "Die Mitgliedstaaten stellen sicher, dass der Zahlungsdienstnutzer einen Zahlungsauftrag nach \
  dem Eingang beim Zahlungsdienstleister des Zahlers nicht mehr widerrufen kann, sofern dieser \
  Artikel nichts anderes vorsieht. (2) Wurde der Zahlungsvorgang von einem \
  Zahlungsauslösedienstleister oder vom Zahlungsempfänger oder über diesen ausgelöst, darf der \
  Zahler den Zahlungsauftrag nicht mehr widerrufen, nachdem er dem Zahlungsauslösedienstleister \
  die Zustimmung zur Auslösung des Zahlungsvorgangs erteilt oder dem Zahlungsempfänger die \
  Zustimmung zur Ausführung des Zahlungsauftrags erteilt hat. (3) Im Fall einer Lastschrift kann \
  der Zahler den Zahlungsauftrag jedoch unbeschadet etwaiger Erstattungsansprüche spätestens bis \
  zum Ende des Geschäftstages vor dem vereinbarten Belastungstag widerrufen. (4) In dem Fall von \
  Artikel 78 Absatz 2 kann der Zahlungsdienstnutzer einen Zahlungsauftrag spätestens bis zum Ende \
  des Geschäftstages vor dem vereinbarten Tag widerrufen."

def art88_1_3_5 : Zitat := zitat "02015L2366-20250117" "Art. 88 Abs. 1–3"
  "Wird ein Zahlungsauftrag in Übereinstimmung mit dem Kundenidentifikator ausgeführt, gilt der \
  Zahlungsauftrag gegenüber dem durch den Kundenidentifikator bezeichneten Zahlungsempfänger als \
  korrekt ausgeführt. (2) Ist der vom Zahlungsdienstnutzer angegebene Kundenidentifikator \
  fehlerhaft, haftet der Zahlungsdienstleister nicht gemäß Artikel 89 für die nicht erfolgte oder \
  fehlerhafte Ausführung des Zahlungsvorgangs."

def art88_3 : Zitat := zitat "02015L2366-20250117" "Art. 88 Abs. 3"
  "Der Zahlungsdienstleister des Zahlers bemüht sich jedoch im Rahmen des Zumutbaren, den \
  Geldbetrag, der Gegenstand des Zahlungsvorgangs war, wiederzuerlangen. Der \
  Zahlungsdienstleister des Zahlungsempfängers beteiligt sich an diesen Bemühungen auch dadurch, \
  dass er dem Zahlungsdienstleister des Zahlers alle für die Wiedererlangung des Geldbetrags \
  maßgeblichen Informationen mitteilt. Ist die Einziehung des Geldbetrags nach Unterabsatz 1 \
  nicht möglich, so teilt der Zahlungsdienstleister des Zahlers dem Zahler auf schriftlichen \
  Antrag alle Informationen mit, über die der Zahlungsdienstleister des Zahlers verfügt, und die \
  für den Zahler relevant sind, damit dieser seinen Anspruch auf Rückerstattung des Betrags auf \
  dem Rechtsweg geltend machen kann."

def art88_5 : Zitat := zitat "02015L2366-20250117" "Art. 88 Abs. 5"
  "Macht der Zahlungsdienstnutzer weitergehende Angaben als die nach Artikel 45 Absatz 1 \
  Buchstabe a oder Artikel 52 Nummer 2 Buchstabe b, haftet der Zahlungsdienstleister nur für die \
  Ausführung von Zahlungsvorgängen in Übereinstimmung mit dem vom Zahlungsdienstnutzer \
  angegebenen Kundenidentifikator."

def art89_1_satz1 : Zitat := zitat "02015L2366-20250117" "Art. 89 Abs. 1"
  "Wird ein Zahlungsauftrag vom Zahler direkt ausgelöst, so haftet der Zahlungsdienstleister des \
  Zahlers unbeschadet des Artikels 71, des Artikels 88 Absätze 2 und 3 sowie des Artikels 93 \
  gegenüber dem Zahler für die ordnungsgemäße Ausführung des Zahlungsvorgangs, es sei denn, er \
  kann gegenüber dem Zahler und gegebenenfalls dem Zahlungsdienstleister des Zahlungsempfängers \
  nachweisen, dass der Betrag des Zahlungsvorgangs gemäß Artikel 83 Absatz 1 beim \
  Zahlungsdienstleister des Zahlungsempfängers eingegangen ist."

/-- Art. 89 Abs. 2 UAbs. 1 — **deutschsprachiger Binnenverweisfehler:** Die deutsche Fassung
    ABl. L 337, unverändert konsolidiert, verweist auf „Artikel 88 Absatz 3“ (Wiedererlangung bei
    falschem Identifikator) statt auf **Artikel 83 Absatz 3** (Übermittlung empfängerausgelöster
    Aufträge). -/
def art89_2_de_verweisfehler : Zitat := zitat "02015L2366-20250117" "Art. 89 Abs. 2"
  "Wird ein Zahlungsauftrag vom Zahlungsempfänger oder über diesen ausgelöst, haftet der \
  Zahlungsdienstleister des Zahlungsempfängers unbeschadet des Artikels 71, des Artikels 88 \
  Absätze 2 und 3 sowie des Artikels 93 gegenüber dem Zahlungsempfänger für die ordnungsgemäße \
  Übermittlung des Zahlungsauftrags an den Zahlungsdienstleister des Zahlers gemäß Artikel 88 \
  Absatz 3."

def art90_1_2 : Zitat := zitat "02015L2366-20250117" "Art. 90 Abs. 1–2"
  "Wird ein Zahlungsauftrag vom Zahler über einen Zahlungsauslösedienstleister ausgelöst, so \
  erstattet der kontoführende Zahlungsdienstleister unbeschadet des Artikels 71 und des Artikels \
  88 Absätze 2 und 3 dem Zahler den Betrag des nicht oder fehlerhaft ausgeführten Zahlungsvorgangs \
  und bringt das belastete Zahlungskonto gegebenenfalls wieder auf den Stand, auf dem es sich ohne \
  den fehlerhaft ausgeführten Zahlungsvorgang befunden hätte."

def art93_zitat : Zitat := zitat "02015L2366-20250117" "Art. 93"
  "Die Haftung nach den Kapiteln 2 oder 3 entsteht nicht für ungewöhnliche und unvorhersehbare \
  Ereignisse, auf die die Partei, die sich darauf beruft, keinen Einfluss hat und deren Folgen \
  trotz Anwendung der gebotenen Sorgfalt nicht hätten vermieden werden können, oder auf Fälle, in \
  denen ein Zahlungsdienstleister durch andere rechtliche Verpflichtungen nach dem Recht der Union \
  oder nach nationalem Recht gebunden ist."

def erwg71_50eur : Zitat := zitat "32015L2366" "ErwG 71"
  "In diesem Zusammenhang erscheint ein Betrag von 50 EUR zur Gewährleistung eines harmonisierten \
  und hochgradigen Schutzes der Nutzer innerhalb der Union angemessen. Ist der Zahler nicht in der \
  Lage, den Verlust, den Diebstahl oder die missbräuchliche Verwendung des Zahlungsinstruments zu \
  bemerken, sollte die Haftung ausgeschlossen sein."

def erwg72_grobe_fahrlaessigkeit : Zitat := zitat "32015L2366" "ErwG 72"
  "Ob und in welchem Maße fahrlässig gehandelt wurde, sollte nach nationalem Recht beurteilt \
  werden. Während der Begriff der Fahrlässigkeit einen Verstoß gegen die Sorgfaltspflicht \
  beinhaltet, sollte unter grober Fahrlässigkeit mehr als lediglich Fahrlässigkeit verstanden \
  werden, d. h. ein Verhalten, das ein erhebliches Ausmaß an Nachlässigkeit aufweist, \
  beispielsweise die offene und leicht für Dritte einzusehende Aufbewahrung der \
  Sicherheitsmerkmale, die zur Autorisierung eines Zahlungsvorgangs verwendet werden, zusammen mit \
  dem Zahlungsinstrument."

/-! ## Zustimmung, Autorisierung und Widerruf bis zur Unwiderruflichkeit (Art. 64 und Art. 80) -/

/-- Art der Auslösung eines Zahlungsauftrags für die Unwiderruflichkeit nach Art. 80 Abs. 1–4. -/
inductive AuftragsAusloesungsArtArt80 where
  /-- Art. 80 Abs. 1: Direkte Auslösung durch den Zahler (unwiderruflich ab Eingang nach Art. 78). -/
  | direktDurchZahler (beimZdlEingegangen : Bool)
  /-- Art. 80 Abs. 2: Auslösung über PISP oder durch bzw. über den Zahlungsempfänger (unwiderruflich
      ab Zustimmung gegenüber PISP oder Empfänger). -/
  | ueberPispOderEmpfaenger (zustimmungAnPispOderEmpfaengerErteilt : Bool)
  /-- Art. 80 Abs. 3: Lastschrift (widerruflich bis zum Ende des Geschäftstags vor dem vereinbarten
      Belastungstag, also `geschaeftstageVorBelastungstag ≥ 1`). -/
  | lastschrift (geschaeftstageVorBelastungstag : Nat)
  /-- Art. 80 Abs. 4 i. V. m. Art. 78 Abs. 2: Terminierter Zahlungsauftrag (widerruflich bis zum
      Ende des Geschäftstags vor dem vereinbarten Ausführungstag, also `≥ 1`). -/
  | terminAuftragArt78Abs2 (geschaeftstageVorAusfuehrungstag : Nat)
deriving DecidableEq, Repr

/-- Art. 80 Abs. 1–4: Ist der Zahlungsauftrag bereits unwiderruflich? -/
def istAuftragUnwiderruflichArt80 : AuftragsAusloesungsArtArt80 → Bool
  | .direktDurchZahler eingegangen => eingegangen
  | .ueberPispOderEmpfaenger zugestimmt => zugestimmt
  | .lastschrift tageVorher => tageVorher == 0
  | .terminAuftragArt78Abs2 tageVorher => tageVorher == 0

/-- Art. 64 Abs. 1–3 i. V. m. Art. 80: Prüft, ob ein Zahlungsvorgang wirksam autorisiert ist.
    * Ohne vorherige Zustimmung (oder ausdrücklich vereinbarte nachträgliche Zustimmung) → `false`.
    * Bei Widerruf vor Eintritt der Unwiderruflichkeit (Art. 64 Abs. 3 Satz 1) oder bei
      nachfolgendem Vorgang nach Widerruf einer Serienzustimmung (Art. 64 Abs. 3 Satz 2) → `false`. -/
def istZahlungsvorgangAutorisiertArt64 (zustimmungVorAusfuehrung : Bool)
    (nachtraeglicheZustimmungVereinbartUndErteilt : Bool)
    (widerrufErklaert : Bool) (istNachfolgevorgangEinerSerie : Bool)
    (auftrag : AuftragsAusloesungsArtArt80) : Bool :=
  let grundZustimmung := zustimmungVorAusfuehrung || nachtraeglicheZustimmungVereinbartUndErteilt
  if !grundZustimmung then
    false
  else if widerrufErklaert then
    -- Widerruf einer Zahlungsreihe macht jeden nachfolgenden Vorgang nicht autorisiert (Abs. 3 S. 2);
    -- sonst wirkt Widerruf nur vor Eintritt der Unwiderruflichkeit nach Art. 80 (Abs. 3 S. 1).
    if istNachfolgevorgangEinerSerie then false
    else istAuftragUnwiderruflichArt80 auftrag
  else
    true

/-! ## 13-Monats-Anzeigefrist (Art. 71) und Beweislast (Art. 72) -/

/-- Absolute Anzeigefrist nach Art. 71 Abs. 1 UAbs. 1: **13 Monate** ab dem Tag der Belastung. -/
def anzeigeFristMonateArt71 : Nat := 13

/-- Exakte verstrichene Frist in vollen Kalendermonaten und zusätzlichen Tagen seit dem
    Belastungstag (ohne pauschale 30-Tage-Näherung). -/
structure VerstricheneMonatsFrist where
  volleMonate : Nat
  ueberschussTage : Nat
deriving DecidableEq, Repr

/-- Prüft, ob die verstrichene Frist spätestens `anzeigeFristMonateArt71` (= 13) Monate beträgt. -/
def innerhalb13MonateArt71 (f : VerstricheneMonatsFrist) : Bool :=
  f.volleMonate < anzeigeFristMonateArt71 ||
    (f.volleMonate == anzeigeFristMonateArt71 && f.ueberschussTage == 0)

/-- Sachverhalt zur Prüfung der Anzeigefrist nach Art. 71 Abs. 1 UAbs. 1 und 2. -/
structure AnzeigeFristAnfrageArt71 where
  /-- Verstrichene Zeit seit dem Tag der Belastung bis zur Unterrichtung des ZDL. -/
  fristSeitBelastung : VerstricheneMonatsFrist
  /-- Art. 71 Abs. 1 UAbs. 1: Erfolgte die Unterrichtung „unverzüglich nach Feststellung“ des
      nicht autorisierten oder fehlerhaften Zahlungsvorgangs? `none` → `.offen`. -/
  unverzueglichNachFeststellung : Option Bool
  /-- Art. 71 Abs. 1 UAbs. 2: Hat der ZDL die Angaben nach Titel III zu dem betreffenden
      Zahlungsvorgang mitgeteilt oder zugänglich gemacht? Bei `false` gelten die Fristen des
      UAbs. 1 NICHT! -/
  titelIIIInfosBereitgestellt : Bool
deriving DecidableEq, Repr

/-- Art. 71 Abs. 1: Ist der Korrekturanspruch des Zahlungsdienstnutzers fristgerecht (nicht nach
    Art. 71 präkludiert)?
    * Hat der ZDL die Titel-III-Angaben nicht bereitgestellt (UAbs. 2), gelten *weder* die
      13-Monats-Frist *noch* die Unverzüglichkeitsfrist → stets `.ja`!
    * Andernfalls scheitert der Anspruch bei Überschreitung von 13 Monaten endgültig (`.nein`),
      innerhalb von 13 Monaten hängt er an der Unverzüglichkeit nach Feststellung. -/
def korrekturAnspruchFristgerechtArt71 (a : AnzeigeFristAnfrageArt71) : Ergebnis :=
  if !a.titelIIIInfosBereitgestellt then
    .ja
  else if !innerhalb13MonateArt71 a.fristSeitBelastung then
    .nein
  else
    vonOption a.unverzueglichNachFeststellung

/-- Sachverhalt zur Beweislastverteilung nach Art. 72 Abs. 1 und 2. -/
structure BeweisLageArt72 where
  /-- Art. 72 Abs. 1: ZDL (ggf. PISP) weist Authentifizierung, ordnungsgemäße Aufzeichnung und
      Verbuchung sowie Freiheit von technischen Pannen/Mängeln nach. -/
  authentifizierungUndAufzeichnungNachgewiesen : Bool
  /-- Art. 72 Abs. 2 Satz 2: ZDL (ggf. PISP) legt über bloße Nutzungsaufzeichnungen hinausgehende
      *unterstützende Beweismittel* für Betrug oder grobe Fahrlässigkeit des Nutzers vor. -/
  unterstuetzendeBeweismittelVorgelegt : Bool
  /-- Reichen die vorgelegten unterstützenden Beweismittel in der richterlichen Würdigung für den
      Nachweis von Betrug oder grober Fahrlässigkeit aus? `none` → `.offen`. -/
  unterstuetzendeBeweiseTragfaehig : Option Bool
deriving DecidableEq, Repr

/-- Art. 72 Abs. 2: Hat der Zahlungsdienstleister Betrug oder grobe Fahrlässigkeit des
    Zahlungsdienstnutzers bewiesen?
    Ohne **unterstützende Beweismittel** neben der bloßen Aufzeichnung der Instrumentennutzung
    (oder ohne Nachweis nach Abs. 1) ist der Beweis zwingend NICHT erbracht (`.nein`)! -/
def betrugOderGrobeFahrlaessigkeitBewiesenArt72 (b : BeweisLageArt72) : Ergebnis :=
  if !b.authentifizierungUndAufzeichnungNachgewiesen || !b.unterstuetzendeBeweismittelVorgelegt then
    .nein
  else
    vonOption b.unterstuetzendeBeweiseTragfaehig

/-! ## Erstattungspflicht des ZDL (Art. 73) und Haftung des Zahlers (Art. 74) -/

/-- Höchstfrist für die Erstattung nicht autorisierter Zahlungsvorgänge durch den ZDL nach
    Art. 73 Abs. 1 und 2: spätestens bis zum Ende des **folgenden Geschäftstags** (`1`). -/
def erstattungsFristGeschaeftstageArt73 : Nat := 1

/-- Sachverhalt zur Erstattungspflicht des kontoführenden ZDL bei einem nicht autorisierten
    Zahlungsvorgang nach Art. 73 Abs. 1 und 2. -/
structure ZdlErstattungAnfrageArt73 where
  /-- Liegt ein nicht autorisierter Zahlungsvorgang vor (Art. 64)? -/
  nichtAutorisiert : Bool
  /-- Wurde die Anzeige fristgerecht erstattet (Art. 71)? -/
  fristgerechtNachArt71 : Ergebnis
  /-- Art. 73 Abs. 1 Ausnahme: Bestehen berechtigte Gründe für den Verdacht, dass Betrug vorliegt? -/
  berechtigterBetrugsverdacht : Option Bool
  /-- Art. 73 Abs. 1 Ausnahme (kumulativ!): Wurden diese Gründe der zuständigen nationalen Behörde
      schriftlich mitgeteilt? -/
  gruendeBehoerdeSchriftlichMitgeteilt : Bool
  /-- Art. 73 Abs. 1 Satz 1: Zahl der verstrichenen Geschäftstage bis zur Erstattung (`≤ 1`). -/
  verstricheneGeschaeftstageBisErstattung : Nat
  /-- Art. 73 Abs. 1 Satz 3: Belastungstag und Wertstellungstag der Erstattung (Wertstellung muss
      `≤ belastungTag` liegen). -/
  belastungTag : Nat
  wertstellungTag : Nat
  /-- Art. 73 Abs. 2: War ein Zahlungsauslösedienstleister (PISP) beteiligt? (Ändert die
      sofortige Erst-Erstattungspflicht des kontoführenden ZDL gegenüber dem Zahler NICHT!) -/
  pispBeteiligt : Bool
deriving DecidableEq, Repr

/-- Art. 73 Abs. 1 Satz 1 (bestätigt durch **EuGH, Urteil vom 15. 10. 2026, Rs. C-70/25
    (*Tukowiecka*), CELEX `62025CJ0070`, Tenor und Rn. 33**): Darf der ZDL die Soforterstattung
    vorläufig aussetzen? Art. 73 Abs. 1 kennt **nur eine einzige Ausnahme**: kumulatives Vorliegen
    berechtigter Betrugsverdachtsgründe UND deren schriftliche Mitteilung an die zuständige
    nationale Behörde. Eine (behauptete) grobe Fahrlässigkeit des Zahlers nach Art. 69/74
    berechtigt den ZDL nicht zur Verweigerung oder Verzögerung der Soforterstattung! -/
def darfErstattungWegenBetrugsverdachtAussetzenArt73 (a : ZdlErstattungAnfrageArt73) : Ergebnis :=
  if !a.gruendeBehoerdeSchriftlichMitgeteilt then
    .nein
  else
    vonOption a.berechtigterBetrugsverdacht

/-- Art. 73 Abs. 1 und 2 (im Einklang mit **EuGH, Urteil vom 15. 10. 2026, Rs. C-70/25
    (*Tukowiecka*), CELEX `62025CJ0070`, Tenor und Rn. 33**): Besteht ein sofortiger
    Erstattungsanspruch gegen den (kontoführenden) ZDL bis spätestens zum Ende des folgenden
    Geschäftstags (unabhängig von PISP-Beteiligung)?
    Entsprechend dem Grundsatz „erst erstatten, dann streiten“ (*refund first, argue later*) enthält
    diese Funktion bewusst **keinen** Einwand der groben Fahrlässigkeit nach Art. 69/74; ein
    etwaiger Verlustausgleich bzw. Regress wegen grober Fahrlässigkeit richtet sich erst
    nachgelagert nach Art. 74 (`berechneZahlerHaftungArt74`). -/
def sofortErstattungspflichtZdlArt73 (a : ZdlErstattungAnfrageArt73) : Ergebnis :=
  if !a.nichtAutorisiert then
    .nein
  else
    ergebnisUnd a.fristgerechtNachArt71
      (ergebnisNicht (darfErstattungWegenBetrugsverdachtAussetzenArt73 a))

/-- Art. 73 Abs. 1 Satz 1 und 3: Wurden Erstattungsfrist (`≤ 1` Geschäftstag) und
    Wertstellungsdatum (`wertstellungTag ≤ belastungTag`) ordnungsgemäß eingehalten? -/
def erstattungFristUndWertstellungKonformArt73 (a : ZdlErstattungAnfrageArt73) : Bool :=
  a.verstricheneGeschaeftstageBisErstattung ≤ erstattungsFristGeschaeftstageArt73 &&
    a.wertstellungTag ≤ a.belastungTag

/-- Gesetzliche Standard-Haftungsobergrenze des Zahlers nach Art. 74 Abs. 1 UAbs. 1:
    **50 EUR** (`5_000` Cent). -/
def zahlerHaftungsgrenzeEuroArt74 : Nat := 50
def zahlerHaftungsgrenzeCentArt74 : Cent := 5_000

/-- Rechtsfolge der Zahlerhaftung nach Art. 74 Abs. 1–3. -/
inductive ZahlerHaftungErgebnisArt74 where
  /-- Keine Haftung des Zahlers (`0` Cent): etwa wegen Art. 74 Abs. 2 (fehlende SCA), Art. 74
      Abs. 3 (nach Anzeige / fehlender Sperrkanal) oder Art. 74 Abs. 1 UAbs. 2 Buchst. a–b
      (unbemerkbarer Verlust / Verursachung durch ZDL-Sphäre). -/
  | keineHaftung
  /-- Gedeckelte Haftung bis höchstens `min schadenCent 5_000` Cent (`50` EUR) nach Art. 74 Abs. 1
      UAbs. 1 (bei nationaler Reduktionsoption nach letztem UAbs. ggf. geringer). -/
  | begrenztBis50Eur (hoechstbetragCent : Cent) (nationaleReduktionMoeglich : Bool)
  /-- Unbegrenzte Haftung für den gesamten Schaden (`schadenCent`) nach Art. 74 Abs. 1 UAbs. 3
      (Betrug, vorsätzliche oder grob fahrlässige Verletzung des Art. 69; bei bloß grober
      Fahrlässigkeit kann nationales Recht nach letztem UAbs. die Haftung reduzieren). -/
  | vollhaftung (betragCent : Cent) (nationaleReduktionMoeglich : Bool)
  /-- Ein entscheidungserhebliches Tatbestandsmerkmal ist ungeklärt (`none`). -/
  | offen
deriving DecidableEq, Repr

/-- Vollständiger Sachverhalt zur Bestimmung der Zahlerhaftung bei nicht autorisierten
    Zahlungsvorgängen nach Art. 74 Abs. 1–3. -/
structure ZahlerHaftungAnfrageArt74 where
  /-- Schaden aus dem nicht autorisierten Zahlungsvorgang in Euro-Cent. -/
  schadenCent : Cent
  /-- Beruht der Schaden auf Verlust, Diebstahl oder missbräuchlicher Verwendung eines
      Zahlungsinstruments (Art. 74 Abs. 1 UAbs. 1)? -/
  verlustDiebstahlOderMissbrauchInstrument : Bool
  /-- Art. 74 Abs. 1, 2, 3: Hat der Zahler in **betrügerischer Absicht** gehandelt? -/
  betrugDesZahlers : Option Bool
  /-- Art. 74 Abs. 3 UAbs. 1: Entstand der Vorgang *nach* Anzeige gemäß Art. 69 Abs. 1 Buchst. b? -/
  nachVerlustAnzeige : Bool
  /-- Art. 74 Abs. 3 UAbs. 2: Hat der ZDL geeignete Mittel zur jederzeitigen Anzeige nach Art. 70
      Abs. 1 Buchst. c bereitgestellt? -/
  sperrAnzeigeKanalBereitgestellt : Bool
  /-- Art. 74 Abs. 2: Hat der Zahlungsdienstleister des Zahlers eine **starke
      Kundenauthentifizierung (SCA)** verlangt? Bei `some false` haftet der Zahler NUR bei Betrug! -/
  zdlVerlangtSca : Option Bool
  /-- Art. 74 Abs. 1 UAbs. 3: Hat der Zahler Pflichten nach Art. 69 **vorsätzlich** verletzt? -/
  vorsatzVerletzungArt69 : Option Bool
  /-- Art. 74 Abs. 1 UAbs. 3: Hat der Zahler Pflichten nach Art. 69 **grob fahrlässig** verletzt? -/
  grobeFahrlaessigkeitArt69 : Option Bool
  /-- Art. 74 Abs. 1 UAbs. 2 Buchst. a: War der Verlust, Diebstahl oder Missbrauch für den Zahler
      vor der Zahlung bemerkbar? (`some false` → unbemerkbar → keine 50-EUR-Haftung!). -/
  verlustVorZahlungBemerkbar : Option Bool
  /-- Art. 74 Abs. 1 UAbs. 2 Buchst. b: Wurde der Verlust durch Handlungen oder Unterlassungen
      eines Angestellten, Agenten, einer Zweigniederlassung oder Auslagerungsstelle des ZDL
      verursacht? (`some true` → keine 50-EUR-Haftung!). -/
  durchZdlSphaereVerursacht : Option Bool
  /-- Art. 74 Abs. 1 letzter Unterabsatz: Hat der Mitgliedstaat von der nationalen
      Haftungsreduktionsoption (nur bei Fehlen von Betrug und Vorsatz) Gebrauch gemacht? -/
  msHaftungsreduktionAktiv : Option Bool
deriving DecidableEq, Repr

/-- Art. 74 Abs. 1–3: Bestimmt die **nachgelagerte endgültige Verlustzuweisung** (Regress) zu
    Lasten des Zahlers bei einem nicht autorisierten Zahlungsvorgang — sie schiebt die vorherige
    Soforterstattungspflicht des ZDL nach Art. 73 Abs. 1 niemals auf (**EuGH, Urteil vom
    15. 10. 2026, Rs. C-70/25 (*Tukowiecka*), Tenor und Rn. 33**). Exakte gesetzliche
    Prüfungsreihenfolge:
    1. **Betrug des Zahlers (`some true`)** → stets unbegrenzte Vollhaftung (weder Abs. 2 noch Abs. 3
       noch nationale Reduktion greifen).
    2. **Kein Betrug (`some false`) + Entlastung nach Art. 74 Abs. 3** (nach Anzeige oder fehlender
       Anzeigekanal) **ODER Art. 74 Abs. 2 (keine SCA verlangt)** → stets `.keineHaftung` (`0` Cent),
       **selbst bei vorsätzlicher oder grob fahrlässiger Verletzung des Art. 69**!
    3. **Kein Betrug + SCA verlangt + vor Anzeige + Kanal vorhanden**:
       - Vorsätzliche Art.-69-Verletzung → `.vollhaftung` ohne nationale Reduktionsoption.
       - Grob fahrlässige Art.-69-Verletzung → `.vollhaftung` mit Hinweis auf mögliche nationale
         Reduktionsoption (Art. 74 Abs. 1 letzter UAbs.).
       - Keine qualifizierte Pflichtverletzung:
         * kein Verlust/Diebstahl/Missbrauch eines Instruments, ODER unbemerkbar (Buchst. a), ODER
           durch ZDL-Sphäre verursacht (Buchst. b) → `.keineHaftung`.
         * sonst → `.begrenztBis50Eur (Nat.min schadenCent 5_000)`! -/
def berechneZahlerHaftungArt74 (a : ZahlerHaftungAnfrageArt74) : ZahlerHaftungErgebnisArt74 :=
  match a.betrugDesZahlers with
  | some true => .vollhaftung a.schadenCent false
  | none => .offen
  | some false =>
    -- Art. 74 Abs. 3: Nach Anzeige oder ohne Anzeigekanal → 0 EUR (außer bei Betrug)
    if a.nachVerlustAnzeige || !a.sperrAnzeigeKanalBereitgestellt then
      .keineHaftung
    else
      -- Art. 74 Abs. 2: Keine SCA verlangt → 0 EUR (außer bei Betrug), auch bei grober Fahrlässigkeit/Vorsatz!
      match a.zdlVerlangtSca with
      | some false => .keineHaftung
      | none => .offen
      | some true =>
        -- Art. 74 Abs. 1 UAbs. 3: Vorsatz oder grobe Fahrlässigkeit bei Art. 69
        match a.vorsatzVerletzungArt69 with
        | some true => .vollhaftung a.schadenCent false
        | none => .offen
        | some false =>
          match a.grobeFahrlaessigkeitArt69 with
          | some true =>
            let red := a.msHaftungsreduktionAktiv == some true
            .vollhaftung a.schadenCent red
          | none => .offen
          | some false =>
            if !a.verlustDiebstahlOderMissbrauchInstrument then
              .keineHaftung
            else
              -- Art. 74 Abs. 1 UAbs. 2 Buchst. a und b: Unbemerkbarkeit oder ZDL-Sphäre → 0 EUR
              match a.durchZdlSphaereVerursacht, a.verlustVorZahlungBemerkbar with
              | some true, _ | _, some false => .keineHaftung
              | some false, some true =>
                let cap := Nat.min a.schadenCent zahlerHaftungsgrenzeCentArt74
                let red := a.msHaftungsreduktionAktiv == some true
                .begrenztBis50Eur cap red
              | _, _ => .offen

/-- Art. 74 Abs. 2 Satz 2: Besteht ein gesetzlicher Schadensersatzanspruch des ZDL des Zahlers
    gegen den Zahlungsempfänger oder dessen ZDL wegen Nichtakzeptanz einer SCA? -/
def scaAblehnungsRegressArt74Abs2Satz2 (empfaengerOderDessenZdlLehntScaAb : Bool)
    (finanziellerSchadenEntstanden : Bool) : Bool :=
  empfaengerOderDessenZdlLehntScaAb && finanziellerSchadenEntstanden

/-! ## Erstattungsrecht bei Lastschriften und empfängerausgelösten Zahlungen (Art. 76 und Art. 77) -/

/-- Antragsfrist des Zahlers nach Art. 77 Abs. 1: **8 Wochen** (= 56 Tage) ab Belastung. -/
def lastschriftAntragsfristWochenArt77 : Nat := 8
def lastschriftAntragsfristTageArt77 : Nat := 56

/-- Erstattungs- bzw. Ablehnungsfrist des ZDL nach Art. 77 Abs. 2: **10 Geschäftstage**. -/
def lastschriftErstattungsfristGeschaeftstageArt77 : Nat := 10

/-- Mindestvorlaufzeit für den vertraglichen Ausschluss des Erstattungsrechts nach Art. 76 Abs. 3
    Buchst. b: **4 Wochen** vor dem Fälligkeitstermin. -/
def vorabInfoMindestWochenArt76Abs3 : Nat := 4

/-- Sachverhalt zur Prüfung des Erstattungsanspruchs nach Art. 76 und Art. 77. -/
structure ErstattungEmpfaengerAusgeloestAnfrage where
  /-- Räumliches Geltungsregime nach Art. 2 (bei One-Leg nach Art. 2 Abs. 4 gelten Art. 76–77 NICHT!). -/
  geltungsRegime : TitelGeltungsRegimeArt2
  /-- Handelt es sich um eine SEPA-Lastschrift im Sinne des Art. 1 VO (EU) Nr. 260/2012
      (Art. 76 Abs. 1 UAbs. 4: bedingungsloser Erstattungsanspruch)? -/
  istSepaLastschriftVo260_2012 : Bool
  /-- Art. 76 Abs. 1 UAbs. 1 Buchst. a: War der genaue Betrag bei der Autorisierung NICHT angegeben? -/
  betragBeiAutorisierungNichtAngegeben : Bool
  /-- Art. 76 Abs. 1 UAbs. 1 Buchst. b: Übersteigt der Betrag das nach Ausgabeverhalten,
      Rahmenvertrag und Umständen vernünftigerweise Erwartbare? `none` → `.offen`. -/
  betragUebersteigtErwartbares : Option Bool
  /-- Art. 76 Abs. 2: Beruht die Abweichung ausschließlich auf Währungsumtausch bei Zugrundelegung
      des vereinbarten Referenzwechselkurses? -/
  nurVereinbarterReferenzwechselkurs : Bool
  /-- Art. 76 Abs. 3: Ist der Ausschluss im Rahmenvertrag vereinbart UND wurde die Zustimmung dem
      ZDL direkt erteilt? -/
  rahmenvertragAusschlussUndDirekteZustimmungAnZdl : Bool
  /-- Art. 76 Abs. 3 Buchst. b: Vorlaufzeit der Information über den anstehenden Zahlungsvorgang
      in vollen Wochen vor Fälligkeit (`≥ 4` Wochen schließt den Anspruch bei Abs. 3 aus). -/
  vorabInfoWochenVorFaelligkeit : Nat
  /-- Art. 77 Abs. 1: Verstrichene Zeit seit Belastung bis zum Erstattungsverlangen in Wochen
      (bzw. Tagen: `≤ 8` Wochen und `≤ 56` Tage). -/
  wochenSeitBelastung : Nat
  tageSeitBelastung : Nat
deriving DecidableEq, Repr

/-- Art. 76 Abs. 3: Greift der vertragliche Ausschluss des Erstattungsrechts? -/
def erstattungAusgeschlossenArt76Abs3 (a : ErstattungEmpfaengerAusgeloestAnfrage) : Bool :=
  a.rahmenvertragAusschlussUndDirekteZustimmungAnZdl &&
    a.vorabInfoWochenVorFaelligkeit ≥ vorabInfoMindestWochenArt76Abs3

/-- Art. 77 Abs. 1: Wurde das Erstattungsverlangen innerhalb der 8-Wochen-Frist (56 Tage) gestellt? -/
def erstattungsVerlangenFristgerechtArt77Abs1 (wochenSeitBelastung tageSeitBelastung : Nat) : Bool :=
  wochenSeitBelastung ≤ lastschriftAntragsfristWochenArt77 &&
    tageSeitBelastung ≤ lastschriftAntragsfristTageArt77

/-- Art. 77 Abs. 2: Hat der ZDL die 10-Geschäftstage-Frist für Erstattung oder begründete
    Ablehnung eingehalten? -/
def zdlAntwortFristgerechtArt77Abs2 (verstricheneGeschaeftstage : Nat) : Bool :=
  verstricheneGeschaeftstage ≤ lastschriftErstattungsfristGeschaeftstageArt77

/-- Art. 76 und Art. 77: Besteht der gesetzliche Erstattungsanspruch des Zahlers?
    * Widersprüchliche Eingabe „SEPA-Lastschrift nach VO (EU) Nr. 260/2012 außerhalb Two-Leg-EU in
      Euro“ (Art. 1 Abs. 1 SEPA-VO setzt zwei EU-ansässige ZDL bzw. einen alleinigen EU-ZDL und
      Euro voraus) → `.offen`.
    * Bei One-Leg-Zahlungsvorgängen (Art. 2 Abs. 4, für nicht der SEPA-VO unterfallende
      empfängerausgelöste Zahlungen, etwa Drittlands-Kartenabbuchungen ohne vorherige Betragsangabe)
      gelten Art. 76–77 nicht → `.nein`.
    * Bei Fristüberschreitung (`> 8` Wochen / `> 56` Tage) oder wirksamem Art.-76-Abs.-3-Ausschluss
      (mit `≥ 4` Wochen Vorabinformation) → `.nein`.
    * Bei SEPA-Lastschrift (Art. 76 Abs. 1 UAbs. 4) → bedingungslos `.ja` (ohne Ablehnungsrecht des
      ZDL nach Art. 77 Abs. 2 UAbs. 2!).
    * Bei sonstiger empfängerausgelöster Zahlung → kumulativ Buchst. a und Buchst. b (ohne
      Referenzwechselkurs-Grund nach Abs. 2). -/
def erstattungsAnspruchArt76_77 (a : ErstattungEmpfaengerAusgeloestAnfrage) : Ergebnis :=
  if a.istSepaLastschriftVo260_2012 && a.geltungsRegime != .vollArt2Abs2 then
    .offen
  else if !art76_77AnwendbarNachArt2 a.geltungsRegime then
    .nein
  else if !erstattungsVerlangenFristgerechtArt77Abs1 a.wochenSeitBelastung a.tageSeitBelastung then
    .nein
  else if erstattungAusgeschlossenArt76Abs3 a then
    .nein
  else if a.istSepaLastschriftVo260_2012 then
    .ja
  else if !a.betragBeiAutorisierungNichtAngegeben || a.nurVereinbarterReferenzwechselkurs then
    .nein
  else
    vonOption a.betragUebersteigtErwartbares

/-- Art. 77 Abs. 2 UAbs. 2: Darf der ZDL ein fristgerechtes, nicht nach Art. 76 Abs. 3
    ausgeschlossenes Erstattungsbegehren für eine SEPA-Lastschrift ablehnen? Stets `false`! -/
def zdlDarfSepaLastschriftErstattungAblehnen (a : ErstattungEmpfaengerAusgeloestAnfrage) : Bool :=
  if a.istSepaLastschriftVo260_2012 && erstattungsAnspruchArt76_77 a == .ja then false
  else true

/-! ## Fehlerhafter Kundenidentifikator (Art. 88), Ausführungsfehler (Art. 89–90) und höhere Gewalt (Art. 93) -/

/-- Sachverhalt zur Haftung für nicht erfolgte, fehlerhafte oder verspätete Ausführung nach
    Art. 88, Art. 89, Art. 90 und Art. 93. -/
structure AusfuehrungsFehlerAnfrageArt88_90 where
  /-- Räumliches Geltungsregime nach Art. 2 (bei One-Leg nach Art. 2 Abs. 4 gilt Art. 89 NICHT!). -/
  geltungsRegime : TitelGeltungsRegimeArt2
  /-- Art. 71: Wurde der Fehler fristgerecht angezeigt? -/
  fristgerechtNachArt71 : Ergebnis
  /-- Art. 93: Liegen ungewöhnliche und unvorhersehbare Ereignisse (höhere Gewalt) oder zwingende
      gesetzliche Verpflichtungen des ZDL vor? -/
  hoehereGewaltOderRechtspflichtArt93 : Option Bool
  /-- Art. 88 Abs. 1, 2, 5: War der vom Nutzer angegebene Kundenidentifikator (z. B. IBAN)
      fehlerhaft? (Weitergehende Angaben wie Empfängername ändern daran nach Art. 88 Abs. 5
      isoliert betrachtet nichts; ab dem 9. 10. 2025 [Euro-MS] bzw. 9. 7. 2027 [Nicht-Euro-MS]
      geht jedoch für Euro-Überweisungen im SEPA-Anwendungsbereich die spezielle
      VoP-Erstattungspflicht nach Art. 5c Abs. 8 VO (EU) Nr. 260/2012 vor — vgl.
      `EuLawLean.SEPA.psd2_art88_vs_sepa_vop_erstattung_art5cAbs8`.) -/
  kundenidentifikatorFehlerhaft : Bool
  /-- Art. 89 Abs. 1 / Art. 90: Wurde der Zahlungsauftrag über einen PISP ausgelöst? -/
  ueberPispAusgeloest : Bool
  /-- Art. 89 Abs. 1: Kann der ZDL des Zahlers nachweisen, dass der Betrag gemäß Art. 83 Abs. 1
      beim ZDL des Zahlungsempfängers eingegangen ist? -/
  eingangBeimEmpfaengerZdlNachgewiesen : Bool
deriving DecidableEq, Repr

/-- Haftungsergebnis bei nicht erfolgter oder fehlerhafter Ausführung (Art. 88–90, Art. 93). -/
inductive AusfuehrungsHaftungErgebnis where
  /-- Kontoführender ZDL des Zahlers haftet auf unverzügliche Erstattung und Kontowiederherstellung
      (bei PISP-Auslösung nach Art. 90 Abs. 1–2 mit Regress gegen den PISP). -/
  | haftungZahlerZdlMitOptionalemPispRegress (pispRegressMoeglich : Bool)
  /-- ZDL des Zahlungsempfängers haftet gegenüber dem Zahlungsempfänger (Art. 89 Abs. 1 Satz 2). -/
  | haftungEmpfaengerZdl
  /-- Keine Haftung nach Art. 89 wegen fehlerhaften Kundenidentifikators (Art. 88 Abs. 2), jedoch
      **Wiedererlangungs- und Informationspflicht** nach Art. 88 Abs. 3! -/
  | keineHaftungWegenFalscherIbanAberWiedererlangungspflichtArt88Abs3
  /-- Keine Haftung nach Art. 89–90 (z. B. One-Leg Art. 2 Abs. 4, Verfristung Art. 71 oder
      höhere Gewalt Art. 93). -/
  | keineHaftung
  /-- Vorfrage (Frist nach Art. 71 oder höhere Gewalt nach Art. 93) ungeklärt. -/
  | offen
deriving DecidableEq, Repr

/-- Art. 88, Art. 89 Abs. 1, Art. 90 Abs. 1 und Art. 93: Bestimmt die Haftungszuordnung bei einem
    vom Zahler (direkt oder über einen PISP) ausgelösten, nicht oder fehlerhaft ausgeführten
    Zahlungsvorgang. -/
def bestimmeAusfuehrungsHaftungArt88_90 (a : AusfuehrungsFehlerAnfrageArt88_90) :
    AusfuehrungsHaftungErgebnis :=
  if a.kundenidentifikatorFehlerhaft then
    .keineHaftungWegenFalscherIbanAberWiedererlangungspflichtArt88Abs3
  else if !a.ueberPispAusgeloest && !art89AnwendbarNachArt2 a.geltungsRegime then
    .keineHaftung
  else
    match a.hoehereGewaltOderRechtspflichtArt93, a.fristgerechtNachArt71 with
    | some true, _ | _, .nein => .keineHaftung
    | some false, .ja =>
      if a.ueberPispAusgeloest then
        .haftungZahlerZdlMitOptionalemPispRegress true
      else if a.eingangBeimEmpfaengerZdlNachgewiesen then
        .haftungEmpfaengerZdl
      else
        .haftungZahlerZdlMitOptionalemPispRegress false
    | _, _ => .offen

/-! ## Beweise, beidseitige Frist- und Betragskanten sowie Struktursätze -/

/-- Art. 64 und Art. 80: Widerruf bis zum Ende des Geschäftstags vor Belastungs- bzw.
    Ausführungstag (`1` vs. `0` Geschäftstage) sowie Unautorisiertheit nachfolgender Serienzahlungen. -/
theorem art64_80_widerruf_und_unwiderruflichkeit :
    istZahlungsvorgangAutorisiertArt64 true false true false (.lastschrift 1) = false ∧
    istZahlungsvorgangAutorisiertArt64 true false true false (.lastschrift 0) = true ∧
    istZahlungsvorgangAutorisiertArt64 true false true false (.terminAuftragArt78Abs2 1) = false ∧
    istZahlungsvorgangAutorisiertArt64 true false true false (.terminAuftragArt78Abs2 0) = true ∧
    istZahlungsvorgangAutorisiertArt64 true false true true (.direktDurchZahler true) = false ∧
    istZahlungsvorgangAutorisiertArt64 false false false false (.direktDurchZahler false) = false := by
  decide

/-- Art. 71 Abs. 1: Beidseitige **13-Monats-Kante** (`⟨13, 0⟩` vs. `⟨13, 1⟩` und `⟨14, 0⟩`) sowie
    vollständiger Wegfall der Ausschlussfrist bei unterbliebener Titel-III-Information (UAbs. 2). -/
theorem art71_1_dreizehn_monate_und_titelIII_ausnahme :
    korrekturAnspruchFristgerechtArt71 ⟨⟨13, 0⟩, some true, true⟩ = .ja ∧
    korrekturAnspruchFristgerechtArt71 ⟨⟨13, 1⟩, some true, true⟩ = .nein ∧
    korrekturAnspruchFristgerechtArt71 ⟨⟨14, 0⟩, some true, true⟩ = .nein ∧
    korrekturAnspruchFristgerechtArt71 ⟨⟨13, 0⟩, none, true⟩ = .offen ∧
    -- Fehlende Titel-III-Informationen: selbst nach 24 Monaten und ohne Unverzüglichkeit → .ja!
    korrekturAnspruchFristgerechtArt71 ⟨⟨24, 0⟩, some false, false⟩ = .ja := by
  decide

/-- Universeller Satz zu Art. 72 Abs. 2: Ohne über bloße Authentifizierungs- und
    Nutzungsaufzeichnungen hinausgehende unterstützende Beweismittel kann der ZDL Betrug oder grobe
    Fahrlässigkeit des Zahlers niemals nachweisen. -/
theorem art72_2_authentifizierungslog_allein_unzureichend (authOk : Bool) (tragfaehig : Option Bool) :
    betrugOderGrobeFahrlaessigkeitBewiesenArt72 ⟨authOk, false, tragfaehig⟩ = .nein := by
  cases authOk <;> rfl

/-- Art. 73 Abs. 1–2 (bestätigt durch **EuGH, Urteil vom 15. 10. 2026, Rs. C-70/25 (*Tukowiecka*),
    CELEX `62025CJ0070`, Tenor und Rn. 33**): Beidseitige Erstattungsfrist (`1` vs. `2`
    Geschäftstage), Wertstellungskante (`wertstellungTag ≤ belastungTag`), zwingende schriftliche
    Behördenmitteilung bei Betrugsverdacht als **einziger** Aussetzungsgrund (kein Zurückbehalten
    wegen behaupteter grober Fahrlässigkeit nach Art. 69/74 — *refund first, argue later*) sowie
    Invarianz der Soforterstattungspflicht gegenüber PISP-Beteiligung. -/
theorem art73_erstattung_frist_wertstellung_und_behoerdenmitteilung :
    let basis : ZdlErstattungAnfrageArt73 :=
      ⟨true, .ja, some false, false, 1, 100, 100, false⟩
    sofortErstattungspflichtZdlArt73 basis = .ja ∧
    sofortErstattungspflichtZdlArt73 { basis with pispBeteiligt := true } = .ja ∧
    -- Betrugsverdacht OHNE schriftliche Behördenmitteilung erlaubt KEINE Aussetzung!
    sofortErstattungspflichtZdlArt73 { basis with
      berechtigterBetrugsverdacht := some true,
      gruendeBehoerdeSchriftlichMitgeteilt := false } = .ja ∧
    -- Betrugsverdacht MIT schriftlicher Behördenmitteilung setzt Soforterstattung aus:
    sofortErstattungspflichtZdlArt73 { basis with
      berechtigterBetrugsverdacht := some true,
      gruendeBehoerdeSchriftlichMitgeteilt := true } = .nein ∧
    -- Frist- und Wertstellungskanten (1 vs. 2 Geschäftstage; Tag 100 vs. 101):
    erstattungFristUndWertstellungKonformArt73 basis = true ∧
    erstattungFristUndWertstellungKonformArt73 { basis with verstricheneGeschaeftstageBisErstattung := 2 } = false ∧
    erstattungFristUndWertstellungKonformArt73 { basis with wertstellungTag := 101 } = false := by
  decide

/-- **Universeller Kernsatz zu Art. 74 Abs. 2 (vollständige Zahlerentlastung bei fehlender SCA):**
    Verlangt der ZDL des Zahlers keine starke Kundenauthentifizierung und hat der Zahler nicht in
    betrügerischer Absicht gehandelt, trägt der Zahler **keinerlei** finanzielle Verluste — selbst
    bei vorsätzlicher oder grob fahrlässiger Verletzung seiner Pflichten aus Art. 69! -/
theorem art74_2_keine_sca_null_haftung_trotz_grober_fahrlaessigkeit_oder_vorsatz
    (a : ZahlerHaftungAnfrageArt74)
    (hKeinBetrug : a.betrugDesZahlers = some false)
    (hKeineSca : a.zdlVerlangtSca = some false) :
    berechneZahlerHaftungArt74 a = .keineHaftung := by
  unfold berechneZahlerHaftungArt74
  rw [hKeinBetrug]
  by_cases h : (a.nachVerlustAnzeige || !a.sperrAnzeigeKanalBereitgestellt) = true
  · simp [h]
  · simp [h, hKeineSca]

/-- Art. 74 Abs. 1–3: Beidseitige **50-EUR-Haftungskante** (`5_000` vs. `5_001` Cent, entspricht
    `50` vs. `51` EUR), Nullhaftung bei Unbemerkbarkeit (Abs. 1 UAbs. 2 Buchst. a), ZDL-Sphäre
    (Buchst. b) und nach Verlustanzeige (Abs. 3) sowie Vollhaftung bei Betrug oder grober
    Fahrlässigkeit trotz SCA. -/
theorem art74_haftungsmatrix_und_50eur_kante :
    let standard50 : ZahlerHaftungAnfrageArt74 :=
      ⟨5_000, true, some false, false, true, some true, some false, some false,
       some true, some false, some false⟩
    let ueber50 : ZahlerHaftungAnfrageArt74 := { standard50 with schadenCent := 5_100 }
    -- Exakte 50-EUR-Deckelung (5_000 vs. 5_100 Cent → Deckel greift ab 5_001 Cent):
    berechneZahlerHaftungArt74 standard50 = .begrenztBis50Eur 5_000 false ∧
    berechneZahlerHaftungArt74 { standard50 with schadenCent := 5_001 } = .begrenztBis50Eur 5_000 false ∧
    berechneZahlerHaftungArt74 ueber50 = .begrenztBis50Eur 5_000 false ∧
    -- Art. 74 Abs. 1 UAbs. 2 Buchst. a (unbemerkbar) und b (ZDL-Sphäre) → 0 EUR:
    berechneZahlerHaftungArt74 { ueber50 with verlustVorZahlungBemerkbar := some false } = .keineHaftung ∧
    berechneZahlerHaftungArt74 { ueber50 with durchZdlSphaereVerursacht := some true } = .keineHaftung ∧
    -- Art. 74 Abs. 3 (nach Verlustanzeige oder fehlender Sperrkanal) → 0 EUR:
    berechneZahlerHaftungArt74 { ueber50 with nachVerlustAnzeige := true } = .keineHaftung ∧
    berechneZahlerHaftungArt74 { ueber50 with sperrAnzeigeKanalBereitgestellt := false } = .keineHaftung ∧
    -- Art. 74 Abs. 1 UAbs. 3 (grobe Fahrlässigkeit mit SCA) → Vollhaftung:
    berechneZahlerHaftungArt74 { ueber50 with grobeFahrlaessigkeitArt69 := some true } = .vollhaftung 5_100 false ∧
    -- Art. 74 Abs. 2 (fehlende SCA bei grober Fahrlässigkeit, kein Betrug) → 0 EUR:
    berechneZahlerHaftungArt74 { ueber50 with
      grobeFahrlaessigkeitArt69 := some true,
      zdlVerlangtSca := some false } = .keineHaftung ∧
    -- Betrug durchbricht selbst fehlende SCA und Verlustanzeige → Vollhaftung:
    berechneZahlerHaftungArt74 { ueber50 with
      betrugDesZahlers := some true,
      zdlVerlangtSca := some false,
      nachVerlustAnzeige := true } = .vollhaftung 5_100 false := by
  decide

/-- Art. 76 und Art. 77: Beidseitige Fristkanten (**8 vs. 9 Wochen** bzw. **56 vs. 57 Tage**
    Antragsfrist; **10 vs. 11 Geschäftstage** ZDL-Frist; **4 vs. 3 Wochen** Vorabinformation nach
    Art. 76 Abs. 3), bedingungsloses SEPA-Lastschrift-Erstattungsrecht ohne Ablehnungsrecht des ZDL
    sowie kohärenter One-Leg-Ausschluss (Art. 2 Abs. 4) für nicht-SEPA empfängerausgelöste
    Zahlungen (z. B. Drittlands-Kartenabbuchung ohne Betragsangabe; inkohärentes SEPA + One-Leg →
    `.offen`). -/
theorem art76_77_lastschrift_fristen_und_one_leg :
    let sepaWoche8 : ErstattungEmpfaengerAusgeloestAnfrage :=
      ⟨.vollArt2Abs2, true, false, some false, false, false, 0, 8, 56⟩
    let nichtSepaEmpfaengerAusgeloest : ErstattungEmpfaengerAusgeloestAnfrage :=
      ⟨.vollArt2Abs2, false, true, some true, false, false, 0, 4, 28⟩
    -- 8 Wochen / 56 Tage vs. 9 Wochen / 57 Tage:
    erstattungsAnspruchArt76_77 sepaWoche8 = .ja ∧
    zdlDarfSepaLastschriftErstattungAblehnen sepaWoche8 = false ∧
    erstattungsAnspruchArt76_77 { sepaWoche8 with wochenSeitBelastung := 9 } = .nein ∧
    erstattungsAnspruchArt76_77 { sepaWoche8 with tageSeitBelastung := 57 } = .nein ∧
    -- 10 vs. 11 Geschäftstage ZDL-Erstattungsfrist:
    zdlAntwortFristgerechtArt77Abs2 10 = true ∧
    zdlAntwortFristgerechtArt77Abs2 11 = false ∧
    -- 4 vs. 3 Wochen Vorabinformation für Ausschluss nach Art. 76 Abs. 3:
    erstattungsAnspruchArt76_77 { sepaWoche8 with
      rahmenvertragAusschlussUndDirekteZustimmungAnZdl := true,
      vorabInfoWochenVorFaelligkeit := 4 } = .nein ∧
    erstattungsAnspruchArt76_77 { sepaWoche8 with
      rahmenvertragAusschlussUndDirekteZustimmungAnZdl := true,
      vorabInfoWochenVorFaelligkeit := 3 } = .ja ∧
    -- Echter One-Leg-Ausschluss (Art. 2 Abs. 4) bei nicht-SEPA empfängerausgelöster Zahlung:
    erstattungsAnspruchArt76_77 nichtSepaEmpfaengerAusgeloest = .ja ∧
    erstattungsAnspruchArt76_77 { nichtSepaEmpfaengerAusgeloest with geltungsRegime := .drittwaehrungTwoLegArt2Abs3 } = .ja ∧
    erstattungsAnspruchArt76_77 { nichtSepaEmpfaengerAusgeloest with geltungsRegime := .oneLegArt2Abs4 } = .nein ∧
    -- Inkohärente SEPA-Lastschrift unter One-Leg (VO (EU) Nr. 260/2012 setzt Two-Leg-EU in EUR voraus) → .offen:
    erstattungsAnspruchArt76_77 { sepaWoche8 with geltungsRegime := .oneLegArt2Abs4 } = .offen := by
  decide

/-- Art. 88, Art. 89, Art. 90 und Art. 93: Haftungsbefreiung bei fehlerhaftem Kundenidentifikator
    bei fortbestehender Wiedererlangungspflicht (Art. 88 Abs. 3), ASPSP-Direkthaftung mit
    PISP-Regress (Art. 90), One-Leg-Ausschluss (Art. 2 Abs. 4) und höhere Gewalt (Art. 93). -/
theorem art88_90_93_ausfuehrungshaftung :
    bestimmeAusfuehrungsHaftungArt88_90 ⟨.vollArt2Abs2, .ja, some false, true, false, false⟩ =
      .keineHaftungWegenFalscherIbanAberWiedererlangungspflichtArt88Abs3 ∧
    bestimmeAusfuehrungsHaftungArt88_90 ⟨.vollArt2Abs2, .ja, some false, false, false, false⟩ =
      .haftungZahlerZdlMitOptionalemPispRegress false ∧
    bestimmeAusfuehrungsHaftungArt88_90 ⟨.vollArt2Abs2, .ja, some false, false, false, true⟩ =
      .haftungEmpfaengerZdl ∧
    bestimmeAusfuehrungsHaftungArt88_90 ⟨.vollArt2Abs2, .ja, some false, false, true, false⟩ =
      .haftungZahlerZdlMitOptionalemPispRegress true ∧
    bestimmeAusfuehrungsHaftungArt88_90 ⟨.oneLegArt2Abs4, .ja, some false, false, false, false⟩ =
      .keineHaftung ∧
    bestimmeAusfuehrungsHaftungArt88_90 ⟨.vollArt2Abs2, .ja, some true, false, false, false⟩ =
      .keineHaftung := by
  decide

end EuLawLean.PSD2
