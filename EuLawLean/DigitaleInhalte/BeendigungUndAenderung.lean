import EuLawLean.DigitaleInhalte.GeltungUndBereitstellung
import EuLawLean.DigitaleInhalte.HaftungUndAbhilfen

/-!
# Digitale-Inhalte-Richtlinie: Beendigung, Rückabwicklung, Änderung, Rückgriff und zwingender Charakter (Art. 15–20, 22 RL (EU) 2019/770)

Fassung: Konsolidierte Fassung vom 22. 5. 2019 (`02019L0770-20190522`, einschließlich der
Berichtigung ABl. L 305 vom 26. 11. 2019, S. 62 — durchgängig „kostenfrei“ → „unentgeltlich“ in
Art. 16 Abs. 4 und Art. 19 Abs. 2) der Richtlinie (EU) 2019/770; ergänzend Erstfassung
(`32019L0770`) für Erwägungsgründe (ErwG 78 — nicht durch Berichtigung ABl. L 305/62 verfälscht;
zu den berichtigten Erwägungsgründen s. Modulkopf `GeltungUndBereitstellung`).

Modelliert:
* Art. 15: Ausübung des Beendigungsrechts durch empfangsbedürftige Erklärung des Verbrauchers.
* Art. 16: Pflichten des Unternehmers im Fall der Beendigung — vollständige Erstattung bzw.
  anteilige Erstattung für den mangelhaften Zeitraum zuzüglich im Voraus gezahlter Restlaufzeit
  bei fortlaufender Bereitstellung (Abs. 1), DSGVO-Bindung für personenbezogene Daten (Abs. 2),
  Nutzungsverbot für nicht personenbezogene Nutzerinhalte samt aller vier Ausnahmen Buchst. a–d
  (Abs. 3), unentgeltliche maschinenlesbare Herausgabepflicht unter Ausschluss **nur** von Buchst. a,
  b oder c — nicht Buchst. d! (Abs. 4), sowie technisches Sperrrecht „unbeschadet des Absatzes 4“
  (Abs. 5).
* Art. 17: Pflichten des Verbrauchers bei Beendigung — Unterlassung weiterer Nutzung und
  Weitergabe an Dritte (Abs. 1), Rücksendung körperlicher Datenträger auf Kosten des Unternehmers
  nur bei Aufforderung innerhalb von 14 Tagen (`≤ 14` vs. `> 14` Tage, Abs. 2) sowie Ausschluss
  einer Nutzungsgebühr für mangelhafte Zeiträume vor Beendigung (Abs. 3).
* Art. 18: 14-Tage-Erstattungsfrist (`≤ 14` vs. `> 14` Tage, Abs. 1), Rückzahlung über dasselbe
  Zahlungsmittel vorbehaltlich ausdrücklicher gebührenfreier Abweichung (Abs. 2) sowie
  Gebührenverbot (Abs. 3).
* Art. 19: Einseitige Änderung digitaler Inhalte oder Dienstleistungen über das zur Erhaltung der
  Vertragsmäßigkeit (Art. 7, 8) erforderliche Maß hinaus — Beschränkung auf fortlaufende
  Bereitstellung, Ausschluss bei EECC-Paketverträgen nach Art. 3 Abs. 6 UAbs. 2, kumulative
  Voraussetzungen des Abs. 1 Buchst. a–d, unentgeltliches Beendigungsrecht innerhalb von 30 Tagen
  ab dem späteren Zeitpunkt von Informationseingang oder Änderungsdurchführung (`≤ 30` vs. `> 30`
  Tage, Abs. 2–3) mit Verweis auf Art. 15–18 sowie Ausschluss des Beendigungsrechts bei
  vertragsgemäßer Beibehaltungsmöglichkeit ohne zusätzliche Kosten (Abs. 4).
* Art. 20: Rückgriffsanspruch des Unternehmers in der gewerblichen Vertragskette mit
  Ausgestaltung nach nationalem Recht (samt FOSS-Grenze nach ErwG 78).
* Art. 22: Einseitig zwingender Charakter — Unverbindlichkeit nachteiliger Klauseln vor Anzeige
  bzw. Änderungsmitteilung vorbehaltlich ausdrücklicher Richtlinienausnahmen (Abs. 1) und
  Zulässigkeit verbrauchergünstigerer Bedingungen (Abs. 2).

Lesarten:
* `LesartArt19Beweislast`: Systematische Asymmetrie zwischen Art. 14 Abs. 6 Satz 2 (ausdrückliche
  Beweislast des Unternehmers für Geringfügigkeit) und Art. 19 Abs. 2 (fehlende ausdrückliche
  Beweislastregel für die bloß geringfügige Beeinträchtigung durch eine einseitige Änderung).
* `LesartArt20FossRegress`: Verhältnis zwischen dem allgemeinen Wortlaut des Art. 20 und ErwG 78
  (Ausschluss des Regresses gegen unentgeltliche Open-Source-Vorglieder).

Nicht modelliert:
* Nationale Ausgestaltung von Rückgriffsansprüchen (Anspruchsgegner, Verjährung, Modalitäten nach
  Art. 20 Satz 2), Rechtsdurchsetzung durch Behörden und Verbände (Art. 21) sowie nationale
  Sanktionen oder Schadensersatz bei Verstößen gegen Art. 16–19.
-/

namespace EuLawLean.DigitaleInhalte

open EuLawLean

/-! ## Wörtliche Zitate (`02019L0770-20190522` und `32019L0770`) -/

def art15 : Zitat := zitat "02019L0770-20190522" "Art. 15"
  "Der Verbraucher übt sein Recht auf Vertragsbeendigung durch eine Erklärung an den Unternehmer \
  aus, die seinen Entschluss zur Vertragsbeendigung zum Ausdruck bringt."

def art16_1 : Zitat := zitat "02019L0770-20190522" "Art. 16 Abs. 1"
  "Im Fall der Beendigung des Vertrags hat der Unternehmer dem Verbraucher alle im Rahmen des \
  Vertrags gezahlten Beträge zurückzuerstatten. In Fällen, in denen der Vertrag die Bereitstellung \
  der digitalen Inhalte oder digitalen Dienstleistungen gegen Zahlung eines Preises und über einen \
  Zeitraum vorsieht und in denen die digitalen Inhalte oder digitalen Dienstleistungen während eines \
  Zeitraums vor der Beendigung des Vertrags in vertragsgemäßem Zustand waren, hat der Unternehmer \
  dem Verbraucher jedoch nur den Anteil des gezahlten Preises zurückzuerstatten, der dem Zeitraum \
  entspricht, in dem die digitalen Inhalte oder digitalen Dienstleistungen nicht in vertragsgemäßem \
  Zustand waren, sowie gegebenenfalls den Teil des Preises, den der Verbraucher im Voraus für den \
  verbleibenden Zeitraum des Vertrags — wenn dieser nicht beendet worden wäre — gezahlt hat."

def art16_2 : Zitat := zitat "02019L0770-20190522" "Art. 16 Abs. 2"
  "In Bezug auf personenbezogene Daten des Verbrauchers hat der Unternehmer die gemäß der \
  Verordnung (EU) 2016/679 geltenden Verpflichtungen einzuhalten."

def art16_3 : Zitat := zitat "02019L0770-20190522" "Art. 16 Abs. 3"
  "Der Unternehmer darf Inhalte, die nicht personenbezogene Daten sind, und die vom Verbraucher bei \
  der Nutzung der vom Unternehmer bereitgestellten digitalen Inhalte oder digitalen Dienstleistungen \
  bereitgestellt oder erstellt wurden, nicht verwenden, es sei denn, diese Inhalte a) haben \
  außerhalb des Kontextes der von dem Unternehmer bereitgestellten digitalen Inhalte oder digitalen \
  Dienstleistungen keinen Nutzen, b) hängen ausschließlich mit der Nutzung der von dem Unternehmer \
  bereitgestellten digitalen Inhalte oder digitalen Dienstleistungen durch den Verbraucher zusammen, \
  c) wurden vom Unternehmer mit anderen Daten aggregiert und können nicht oder nur mit \
  unverhältnismäßigem Aufwand disaggregiert werden oder d) wurden vom Verbraucher gemeinsam mit \
  anderen erzeugt, und andere Verbraucher können die Inhalte weiterhin nutzen."

def art16_4 : Zitat := zitat "02019L0770-20190522" "Art. 16 Abs. 4"
  "Mit Ausnahme der in Absatz 3 Buchstaben a, b oder c genannten Fälle stellt der Unternehmer dem \
  Verbraucher auf dessen Ersuchen alle Inhalte, die nicht personenbezogene Daten sind, bereit, \
  welche vom Verbraucher bei der Nutzung der vom Unternehmer bereitgestellten digitalen Inhalte oder \
  digitalen Dienstleistungen bereitgestellt oder erstellt wurden. Der Verbraucher ist berechtigt, \
  diese digitalen Inhalte unentgeltlich , ohne Behinderung durch den Unternehmer, innerhalb einer \
  angemessenen Frist und in einem allgemein gebräuchlichen und maschinenlesbaren Format \
  wiederzuerlangen."

def art16_5 : Zitat := zitat "02019L0770-20190522" "Art. 16 Abs. 5"
  "Der Unternehmer darf jede weitere Nutzung der digitalen Inhalte oder digitalen Dienstleistungen \
  durch den Verbraucher unterbinden, insbesondere indem er unbeschadet des Absatzes 4 den Zugang des \
  Verbrauchers zu den digitalen Inhalten oder digitalen Dienstleistungen oder das Nutzerkonto des \
  Verbrauchers sperrt."

def art17_1 : Zitat := zitat "02019L0770-20190522" "Art. 17 Abs. 1"
  "Nach Beendigung des Vertrags hat der Verbraucher die Nutzung der digitalen Inhalte bzw. \
  digitalen Dienstleistungen sowie deren Zurverfügungstellung an Dritte zu unterlassen."

def art17_2 : Zitat := zitat "02019L0770-20190522" "Art. 17 Abs. 2"
  "Sofern die digitalen Inhalte auf einem körperlichen Datenträger bereitgestellt wurden, hat der \
  Verbraucher auf Aufforderung und auf Kosten des Unternehmers den körperlichen Datenträger dem \
  Unternehmer unverzüglich zurückzusenden. Beschließt der Unternehmer, die Rückgabe des \
  körperlichen Datenträgers zu fordern, so muss diese Aufforderung innerhalb von 14 Tagen ab dem \
  Tag erfolgen, an dem der Unternehmer über den Entschluss des Verbrauchers, den Vertrag zu \
  beenden, in Kenntnis gesetzt wurde."

def art17_3 : Zitat := zitat "02019L0770-20190522" "Art. 17 Abs. 3"
  "Der Verbraucher ist für die Nutzung der digitalen Inhalte oder digitalen Dienstleistungen vor \
  Beendigung des Vertrags in dem Zeitraum, in dem die digitalen Inhalte oder digitalen \
  Dienstleistungen nicht in vertragsgemäßem Zustand waren, nicht zahlungspflichtig."

def art18_1 : Zitat := zitat "02019L0770-20190522" "Art. 18 Abs. 1"
  "Jede Erstattung, die der Unternehmer dem Verbraucher gemäß Artikel 14 Absatz 4 und 5 oder gemäß \
  Artikel 16 Absatz 1 aufgrund einer Preisminderung oder der Beendigung des Vertrags schuldet, hat \
  unverzüglich und in jedem Fall innerhalb von 14 Tagen ab dem Tag, an dem der Unternehmer über \
  den Entschluss des Verbrauchers, sein Recht auf eine Preisminderung oder auf Beendigung des \
  Vertrags in Anspruch zu nehmen, in Kenntnis gesetzt wurde, zu erfolgen."

def art18_2 : Zitat := zitat "02019L0770-20190522" "Art. 18 Abs. 2"
  "Der Unternehmer nimmt die Erstattung unter Verwendung der gleichen Zahlungsmittel vor, die der \
  Verbraucher zur Zahlung der digitalen Inhalte oder digitalen Dienstleistungen verwendet hat, es \
  sei denn, der Verbraucher stimmt ausdrücklich einer anderslautenden Vereinbarung zu, und \
  vorausgesetzt, dass für den Verbraucher infolge einer solchen Erstattung keine Gebühren anfallen."

def art18_3 : Zitat := zitat "02019L0770-20190522" "Art. 18 Abs. 3"
  "Der Unternehmer berechnet dem Verbraucher für die Erstattung keine Gebühr."

def art19_1 : Zitat := zitat "02019L0770-20190522" "Art. 19 Abs. 1"
  "Über das zur Erhaltung der Vertragsmäßigkeit der digitalen Inhalte oder digitalen \
  Dienstleistungen gemäß den Artikeln 7 und 8 erforderliche Maß hinausgehende Änderungen der \
  digitalen Inhalte oder digitalen Dienstleistungen, die dem Vertrag zufolge dem Verbraucher \
  während eines Zeitraums bereitzustellen oder zugänglich zu machen sind, können vom Unternehmer \
  vorgenommen werden, wenn die folgenden Bedingungen erfüllt sind: a) Der Vertrag gestattet eine \
  solche Änderung und enthält einen triftigen Grund dafür; b) die Änderung ist für den Verbraucher \
  nicht mit zusätzlichen Kosten verbunden; c) der Verbraucher wird in klarer und verständlicher \
  Weise von der Änderung in Kenntnis gesetzt und d) in den in Absatz 2 genannten Fällen wird der \
  Verbraucher innerhalb einer angemessenen Frist im Voraus mittels eines dauerhaften Datenträgers \
  über Merkmale und Zeitpunkt der Änderung und über sein Recht, den Vertrag gemäß Absatz 2 zu \
  beenden, oder über die Möglichkeit, die digitalen Inhalte oder digitalen Dienstleistungen gemäß \
  Absatz 4 unverändert beizubehalten, unterrichtet."

def art19_2 : Zitat := zitat "02019L0770-20190522" "Art. 19 Abs. 2"
  "Der Verbraucher ist berechtigt, den Vertrag zu beenden, falls durch die Änderung der Zugang des \
  Verbrauchers zu den digitalen Inhalten oder digitalen Dienstleistungen oder deren Nutzung durch \
  den Verbraucher beeinträchtigt wird, es sei denn, diese Beeinträchtigung ist nur geringfügig. In \
  diesem Fall ist der Verbraucher berechtigt, den Vertrag innerhalb von 30 Tagen nach Eingang der \
  Information oder nach dem Zeitpunkt unentgeltlich zu beenden, zu dem die digitalen Inhalte oder \
  digitalen Dienstleistungen vom Unternehmer geändert wurden, je nachdem, welcher Zeitpunkt der \
  spätere ist."

def art19_3 : Zitat := zitat "02019L0770-20190522" "Art. 19 Abs. 3"
  "Beendet der Verbraucher den Vertrag auf der Grundlage von Absatz 2 dieses Artikels, so gelten die \
  Artikel 15 bis 18 entsprechend."

def art19_4 : Zitat := zitat "02019L0770-20190522" "Art. 19 Abs. 4"
  "Die Absätze 2 und 3 des vorliegenden Artikels finden keine Anwendung, wenn der Unternehmer dem \
  Verbraucher ermöglicht hat, die digitalen Inhalte oder digitalen Dienstleistungen ohne zusätzliche \
  Kosten unverändert beizubehalten, und wenn die Vertragsmäßigkeit der digitalen Inhalte oder \
  digitalen Dienstleistungen gewahrt bleibt."

def art20 : Zitat := zitat "02019L0770-20190522" "Art. 20"
  "Haftet der Unternehmer dem Verbraucher für die nicht erfolgte oder die nicht vertragsgemäße \
  Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen infolge eines Handelns oder \
  Unterlassens einer Person in vorhergehenden Gliedern der Vertragskette, ist der Unternehmer \
  berechtigt, den oder die innerhalb der gewerblichen Vertragskette Haftenden in Regress zu nehmen. \
  Welche Person der Unternehmer in Regress nehmen kann, sowie die diesbezüglichen Maßnahmen und \
  Bedingungen für die Geltendmachung der Rückgriffsansprüche bestimmt das nationale Recht."

def art22_1 : Zitat := zitat "02019L0770-20190522" "Art. 22 Abs. 1"
  "Vertragsklauseln, die die Anwendung nationaler Maßnahmen zur Umsetzung dieser Richtlinie zum \
  Nachteil des Verbrauchers ausschließen, davon abweichen oder deren Wirkungen abändern, bevor der \
  Verbraucher dem Unternehmer die nicht erfolgte Bereitstellung oder die Vertragswidrigkeit zur \
  Kenntnis gebracht hat oder bevor der Unternehmer dem Verbraucher die Änderung der digitalen \
  Inhalte oder digitalen Dienstleistungen gemäß Artikel 19 zur Kenntnis gebracht hat, sind für den \
  Verbraucher nicht bindend, es sei denn, diese Richtlinie bestimmt etwas anderes."

def art22_2 : Zitat := zitat "02019L0770-20190522" "Art. 22 Abs. 2"
  "Diese Richtlinie hindert den Unternehmer nicht daran, dem Verbraucher Vertragsbedingungen \
  anzubieten, die über den in dieser Richtlinie vorgesehenen Schutz hinausgehen."

def erwg78_foss_regress : Zitat := zitat "32019L0770" "ErwG 78"
  "Diese Rechte sollten sich auf den Geschäftsverkehr beschränken und sollten daher nicht in Fällen \
  gelten, in denen der Unternehmer gegenüber dem Verbraucher wegen einer Vertragswidrigkeit \
  digitaler Inhalte oder digitaler Dienstleistungen haftet, die sich aus einer Software \
  zusammensetzen oder auf einer Software aufbauen, die ohne die Zahlung eines Preises im Rahmen \
  einer freien und quelloffenen Lizenz von einer Person in vorhergehenden Gliedern der \
  Vertragskette bereitgestellt wurde."

/-! ## 1. Ausübung der Beendigung und Rückabwicklung (Art. 15–18) -/

/-- Art. 15: Wirksame Ausübung des Beendigungsrechts setzt ein bestehendes Beendigungsrecht sowie
    eine Erklärung an den Unternehmer voraus, die den Entschluss zur Beendigung zum Ausdruck bringt. -/
def beendigungWirksamAusgeuebtArt15 (beendigungsrechtBesteht : Ergebnis)
    (erklaerungAnUnternehmer : Bool) : Ergebnis :=
  if !erklaerungAnUnternehmer then
    .nein
  else
    beendigungsrechtBesteht

/-- Art. 16 Abs. 1: Berechnung des Erstattungsbetrags (in Cent) bei Beendigung eines Vertrags gegen
    Zahlung eines Preises:
    * Einmalige Bereitstellung oder Reihe einzelner Bereitstellungen (UAbs. 1): voller gezahlter
      Betrag (keine Nutzungsentschädigung).
    * Fortlaufende Bereitstellung über einen Zeitraum (UAbs. 2): anteilige Erstattung für die
      vertragswidrigen Tage zuzüglich im Voraus gezahlter Beträge für die verbleibende Restlaufzeit
      (bei `gesamtTageBezahlterZeitraum = 0` voller Betrag). -/
def erstattungsbetragArt16Abs1Cent (b : Bereitstellungsart) (gezahlterGesamtpreisCent : Nat)
    (gesamtTageBezahlterZeitraum mangelhafteTageVorBeendigung vorausgezahlteRestlaufzeitCent : Nat) :
    Nat :=
  match b with
  | .einmalig | .reiheEinzelner => gezahlterGesamtpreisCent
  | .fortlaufend _ =>
    if gesamtTageBezahlterZeitraum == 0 then
      gezahlterGesamtpreisCent
    else
      let genutzterPreis := gezahlterGesamtpreisCent - vorausgezahlteRestlaufzeitCent
      let anteilMangelhaft :=
        (genutzterPreis * Nat.min mangelhafteTageVorBeendigung gesamtTageBezahlterZeitraum) /
          gesamtTageBezahlterZeitraum
      anteilMangelhaft + vorausgezahlteRestlaufzeitCent

/-- Art. 16 Abs. 2: Für personenbezogene Daten gelten nach Beendigung die Verpflichtungen der DSGVO
    (Verordnung (EU) 2016/679) zwingend fort. -/
def dsgvoPflichtenGeltenArt16Abs2 (betrifftPersonenbezogeneDaten : Bool) : Bool :=
  betrifftPersonenbezogeneDaten

/-- Kategorie eines nicht personenbezogenen Inhalts, den der Verbraucher bei der Nutzung der
    digitalen Inhalte oder digitalen Dienstleistungen bereitgestellt oder erstellt hat
    (Art. 16 Abs. 3 Buchst. a–d und Abs. 4). -/
structure NichtDsgvoInhaltArt16 where
  /-- Art. 16 Abs. 3 Buchst. a: Kein Nutzen außerhalb des Kontextes der bereitgestellten digitalen
      Inhalte oder Dienstleistungen. -/
  keinNutzenAusserhalbKontext : Bool
  /-- Art. 16 Abs. 3 Buchst. b: Hängt ausschließlich mit der Nutzung durch den Verbraucher zusammen. -/
  ausschliesslichNutzungsbezogen : Bool
  /-- Art. 16 Abs. 3 Buchst. c: Mit anderen Daten aggregiert und nicht oder nur mit
      unverhältnismäßigem Aufwand disaggregierbar. -/
  aggregiertNichtZumutbarDisaggregierbar : Bool
  /-- Art. 16 Abs. 3 Buchst. d: Vom Verbraucher gemeinsam mit anderen erzeugt, und andere
      Verbraucher können die Inhalte weiterhin nutzen. -/
  gemeinsamErzeugtUndVonAnderenWeiterNutzbar : Bool
deriving DecidableEq, Repr

/-- Art. 16 Abs. 3: Ist dem Unternehmer die weitere Verwendung dieses nicht personenbezogenen
    Nutzerinhalts nach Beendigung **untersagt** (`true` = Nutzungsverbot)?
    Das Nutzungsverbot greift, solange keine der vier Ausnahmen (Buchst. a, b, c oder d) vorliegt. -/
def nutzungsverbotFuerUnternehmerArt16Abs3 (i : NichtDsgvoInhaltArt16) : Bool :=
  !(i.keinNutzenAusserhalbKontext ||
    i.ausschliesslichNutzungsbezogen ||
    i.aggregiertNichtZumutbarDisaggregierbar ||
    i.gemeinsamErzeugtUndVonAnderenWeiterNutzbar)

/-- Art. 16 Abs. 4: Hat der Verbraucher auf sein Ersuchen Anspruch auf unentgeltliche, ungehinderte
    Herausgabe (Wiedererlangung) in einem allgemein gebräuchlichen maschinenlesbaren Format?
    **Wesentliche Asymmetrie zu Abs. 3:** Ausgenommen sind **nur** die Fälle des Abs. 3 Buchst. a,
    b oder c — **nicht** Buchst. d (gemeinsam erzeugte Inhalte)! -/
def herausgabeanspruchVerbraucherArt16Abs4 (ersuchenGestellt : Bool)
    (i : NichtDsgvoInhaltArt16) : Bool :=
  ersuchenGestellt &&
    !(i.keinNutzenAusserhalbKontext ||
      i.ausschliesslichNutzungsbezogen ||
      i.aggregiertNichtZumutbarDisaggregierbar)

/-- Art. 16 Abs. 5: Darf der Unternehmer die weitere Nutzung unterbinden (insb. Zugangs- oder
    Kontosperrung), **unbeschadet des Absatzes 4**?
    Die Sperrung ist unzulässig, wenn sie ein bestehendes Herausgaberecht des Verbrauchers nach
    Art. 16 Abs. 4 vereitelt! -/
def sperrungZulaessigArt16Abs5 (vertragBeendet : Bool) (vereiteltHerausgabeNachAbs4 : Bool) : Bool :=
  vertragBeendet && !vereiteltHerausgabeNachAbs4

/-- Gesetzliche Frist in Tagen für die Rückforderungsaufforderung bei körperlichen Datenträgern
    (Art. 17 Abs. 2) sowie für die Erstattung durch den Unternehmer (Art. 18 Abs. 1): 14 Tage. -/
def frist14Tage : Nat := 14

/-- Art. 17 Abs. 1: Pflicht des Verbrauchers nach Beendigung, jede weitere Nutzung und
    Zurverfügungstellung an Dritte zu unterlassen. -/
def nutzungsUnterlassungspflichtArt17Abs1 (vertragBeendet : Bool) : Bool :=
  vertragBeendet

/-- Art. 17 Abs. 2: Besteht eine Rücksendepflicht des Verbrauchers für den körperlichen Datenträger
    (auf Kosten des Unternehmers)? Nur wenn der Unternehmer innerhalb von 14 Tagen ab Kenntnisnahme
    der Beendigung zur Rückgabe aufgefordert hat (`≤ 14` Tage). -/
def ruecksendepflichtDatentraegerArt17Abs2 (koerperlicherDatentraeger : Bool)
    (aufforderungErfolgt : Bool) (tageSeitKenntnisnahme : Nat) : Bool :=
  koerperlicherDatentraeger && aufforderungErfolgt && tageSeitKenntnisnahme ≤ frist14Tage

/-- Art. 17 Abs. 3 i. V. m. Art. 16 Abs. 1: Besteht eine Zahlungspflicht des Verbrauchers für die
    Nutzung digitaler Inhalte oder Dienstleistungen vor Beendigung des Vertrags?
    * Bei einmaliger Bereitstellung oder Reihe einzelner Bereitstellungen (Art. 16 Abs. 1 Satz 1):
      voller Erstattungsanspruch, keine Zahlungspflicht für vorherige Nutzung (`false`).
    * Bei fortlaufender Bereitstellung (Art. 16 Abs. 1 Satz 2 i. V. m. Art. 17 Abs. 3):
      Zahlungspflicht besteht nur für tatsächlich genutzte Zeiträume, in denen die digitalen
      Inhalte oder Dienstleistungen **vertragsgemäß** waren; für mangelhafte Zeiträume vor
      Beendigung besteht nach Art. 17 Abs. 3 **niemals** eine Zahlungspflicht (`false`). -/
def nutzungszahlungspflichtVorBeendigungArt17Abs3 (b : Bereitstellungsart)
    (nutzungStattgefunden : Bool) (zeitraumVertragsgemaess : Bool) : Bool :=
  match b with
  | .einmalig | .reiheEinzelner => false
  | .fortlaufend _ => nutzungStattgefunden && zeitraumVertragsgemaess

/-- Prüfpunkte für eine ordnungsgemäße Erstattung nach Art. 18 Abs. 1–3. -/
structure ErstattungsPruefungArt18 where
  /-- Tage zwischen Kenntnisnahme des Unternehmers (von Minderung/Beendigung) und Erstattung. -/
  tageBisErstattung : Nat
  /-- Erfolgte die Erstattung unverzüglich innerhalb der 14-Tage-Höchstfrist (`none` → `.offen`)? -/
  unverzueglichErfolgt : Option Bool
  /-- Wurde dasselbe Zahlungsmittel verwendet? -/
  gleichesZahlungsmittel : Bool
  /-- Falls abweichendes Zahlungsmittel: hat der Verbraucher ausdrücklich zugestimmt? -/
  ausdruecklicheZustimmungAnderesZahlungsmittel : Bool
  /-- Fallen für den Verbraucher Gebühren an (Art. 18 Abs. 2 und Abs. 3)? -/
  gebuehrenFuerVerbraucher : Bool
deriving DecidableEq, Repr

/-- Art. 18 Abs. 1–3: Entspricht die Erstattung den unionsrechtlichen Anforderungen an Frist
    (`≤ 14` Tage, unverzüglich), Zahlungsmittel und Gebührenfreiheit? -/
def erstattungOrdnungsgemaessArt18 (e : ErstattungsPruefungArt18) : Ergebnis :=
  if e.tageBisErstattung > frist14Tage then
    .nein
  else if e.gebuehrenFuerVerbraucher then
    .nein
  else if !e.gleichesZahlungsmittel && !e.ausdruecklicheZustimmungAnderesZahlungsmittel then
    .nein
  else
    match e.unverzueglichErfolgt with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-! ## 2. Änderung digitaler Inhalte oder digitaler Dienstleistungen (Art. 19 i. V. m. Art. 3 Abs. 6 UAbs. 2) -/

/-- Ist Art. 19 auf den vorliegenden Geltungsmodus anwendbar?
    Nach Art. 3 Abs. 6 UAbs. 2 gilt Art. 19 **nicht** für EECC-Paketverträge mit Internetzugangs-
    oder nummerngebundenen interpersonellen Kommunikationsdiensten! Bei einer punktuellen Kollision
    mit sektoralem Unionsrecht (Art. 3 Abs. 7) bleibt Art. 19 nach Maßgabe des Basis-Umfangs
    anwendbar, sofern nicht Art. 19 selbst die kollidierende Bestimmung ist. -/
def art19AnwendbarAufModus : GeltungsModus → Bool
  | .voll | .ohneArt5Und13KoerperlicherDatentraeger
  | .mitSektorVorrangFuerKollidierendeBestimmung .voll
  | .mitSektorVorrangFuerKollidierendeBestimmung .ohneArt5Und13KoerperlicherDatentraeger => true
  | .ohneArt19EeecPaket | .ohneArt5Und13Und19
  | .mitSektorVorrangFuerKollidierendeBestimmung .ohneArt19EeecPaket
  | .mitSektorVorrangFuerKollidierendeBestimmung .ohneArt5Und13Und19
  | .ausgeschlossen | .offenNationalesRecht => false

/-- Frist für das unentgeltliche Beendigungsrecht nach Art. 19 Abs. 2: 30 Tage. -/
def aenderungsBeendigungsFristTage : Nat := 30

/-- Lesarten zur Beweislast für die bloße Geringfügigkeit der Beeinträchtigung in Art. 19 Abs. 2
    (im Kontrast zu Art. 14 Abs. 6 Satz 2, der die Beweislast ausdrücklich dem Unternehmer zuweist):
    * `wortlautOhneBeweislastregelOffen`: Art. 19 Abs. 2 enthält keine ausdrückliche
      Beweislastnorm; bei ungeklärter Geringfügigkeit (`none`) bleibt das Ergebnis `.offen`.
    * `analogArt14Abs6UnternehmerBeweislast`: Überträgt die Beweislastregel des Art. 14 Abs. 6
      Satz 2 auf Art. 19 Abs. 2, sodass ungeklärte Geringfügigkeit zu Lasten des Unternehmers geht
      (`.ja`). -/
inductive LesartArt19Beweislast where
  | wortlautOhneBeweislastregelOffen
  | analogArt14Abs6UnternehmerBeweislast
deriving DecidableEq, Repr

/-- Sachverhalt einer einseitigen Änderung durch den Unternehmer nach Art. 19 Abs. 1–4. -/
structure AenderungsPruefungArt19 where
  modus : GeltungsModus
  bereitstellungsart : Bereitstellungsart
  /-- Geht die Änderung über das zur Erhaltung der Vertragsmäßigkeit nach Art. 7 und 8
      erforderliche Maß hinaus? (`false` = reine Erhaltungsaktualisierung, kein Fall des Art. 19). -/
  ueberErhaltungDerVertragsmaessigkeitHinaus : Bool
  /-- Art. 19 Abs. 1 Buchst. a: Vertrag gestattet die Änderung UND enthält einen triftigen Grund. -/
  vertragGestattetMitTriftigemGrund : Option Bool
  /-- Art. 19 Abs. 1 Buchst. b: Änderung ohne zusätzliche Kosten für den Verbraucher. -/
  keineZusaetzlichenKosten : Bool
  /-- Art. 19 Abs. 1 Buchst. c: Verbraucher wird in klarer und verständlicher Weise informiert. -/
  klarUndVerstaendlichInformiert : Option Bool
  /-- Art. 19 Abs. 2: Beeinträchtigt die Änderung Zugang oder Nutzung des Verbrauchers negativ? -/
  beeintraechtigungZugangOderNutzung : Bool
  /-- Art. 19 Abs. 2: Ist diese Beeinträchtigung nur geringfügig (`some true` = nur geringfügig,
      `some false` = mehr als geringfügig, `none` = ungeklärt)? -/
  beeintraechtigungNurGeringfuegig : Option Bool
  /-- Art. 19 Abs. 1 Buchst. d: In Fällen des Abs. 2 rechtzeitige Vorab-Unterrichtung auf einem
      dauerhaften Datenträger über Merkmale, Zeitpunkt sowie Beendigungs- oder Beibehaltungsrecht. -/
  vorabAufDauerhaftemDatentraegerInformiert : Option Bool
  /-- Art. 19 Abs. 4: Unternehmer ermöglicht unveränderte Beibehaltung ohne zusätzliche Kosten. -/
  unveraenderteBeibehaltungOhneZusatzkostenMoeglich : Bool
  /-- Art. 19 Abs. 4: Bleibt die Vertragsmäßigkeit der unveränderten Version gewahrt? -/
  vertragsmaessigkeitBeiBeibehaltungGewahrt : Option Bool
  /-- Tag des Eingangs der Information nach Abs. 1 Buchst. d (Kalendertag-Index). -/
  tagEingangInformation : Nat
  /-- Tag der tatsächlichen Durchführung der Änderung (Kalendertag-Index). -/
  tagDurchfuehrungAenderung : Nat
  /-- Tag der Beendigungserklärung des Verbrauchers (Kalendertag-Index). -/
  tagBeendigungserklaerung : Nat
deriving DecidableEq, Repr

/-- Berechnet das Fristende der 30-Tage-Beendigungsfrist nach Art. 19 Abs. 2 Satz 2:
    30 Tage nach dem späteren Zeitpunkt von Informationseingang und Änderungsdurchführung. -/
def fristendeBeendigungArt19Abs2 (tagEingangInformation tagDurchfuehrungAenderung : Nat) : Nat :=
  Nat.max tagEingangInformation tagDurchfuehrungAenderung + aenderungsBeendigungsFristTage

/-- Prüft, ob eine nicht nur geringfügige Beeinträchtigung im Sinne von Art. 19 Abs. 2 vorliegt
    (abhängig von `LesartArt19Beweislast` bei `none`). -/
def erheblicheBeeintraechtigungArt19Abs2 (lb : LesartArt19Beweislast)
    (a : AenderungsPruefungArt19) : Ergebnis :=
  if !a.beeintraechtigungZugangOderNutzung then
    .nein
  else
    match a.beeintraechtigungNurGeringfuegig with
    | some true => .nein
    | some false => .ja
    | none =>
      match lb with
      | .wortlautOhneBeweislastregelOffen => .offen
      | .analogArt14Abs6UnternehmerBeweislast => .ja

/-- Art. 19 Abs. 1 i. V. m. Art. 3 Abs. 6 UAbs. 2: Ist die einseitige Änderung des Unternehmers
    nach Art. 19 Abs. 1 zulässig? -/
def aenderungZulaessigArt19Abs1 (lb : LesartArt19Beweislast) (a : AenderungsPruefungArt19) :
    Ergebnis :=
  if !art19AnwendbarAufModus a.modus then
    .offen
  else if !a.ueberErhaltungDerVertragsmaessigkeitHinaus then
    -- Erhaltungsänderungen nach Art. 7/8 fallen nicht unter das Verbot des Art. 19 Abs. 1
    .ja
  else if !istFortlaufend a.bereitstellungsart then
    -- Art. 19 Abs. 1 regelt ausschließlich fortlaufende Bereitstellungen über einen Zeitraum;
    -- für einmalige Bereitstellungen / Reihen einzelner Bereitstellungen bleibt die Zulässigkeit
    -- außerhalb von Art. 19 unionsrechtlich offen (allgemeines Vertragsrecht / Art. 7–8).
    .offen
  else if !a.keineZusaetzlichenKosten then
    .nein
  else
    match a.vertragGestattetMitTriftigemGrund, a.klarUndVerstaendlichInformiert with
    | some false, _ | _, some false => .nein
    | some true, some true =>
      match erheblicheBeeintraechtigungArt19Abs2 lb a with
      | .nein => .ja
      | .ja =>
        -- Art. 19 Abs. 1 Buchst. d erforderlich!
        match a.vorabAufDauerhaftemDatentraegerInformiert with
        | some true => .ja
        | some false => .nein
        | none => .offen
      | .offen =>
        match a.vorabAufDauerhaftemDatentraegerInformiert with
        | some true => .ja
        | some false | none => .offen
    | _, _ => .offen

/-- Art. 19 Abs. 2 und Abs. 4 i. V. m. Art. 3 Abs. 6 UAbs. 2: Hat der Verbraucher ein unentgeltliches
    Beendigungsrecht wegen der einseitigen Änderung?
    * Nicht anwendbar bei EECC-Paketen (Art. 3 Abs. 6 UAbs. 2 → `.offen`, EECC gilt) oder bei
      bloßen Erhaltungsupdates bzw. nicht fortlaufender Bereitstellung (`.nein`).
    * Ausgeschlossen nach Art. 19 Abs. 4, wenn unveränderte Beibehaltung ohne zusätzliche Kosten UND
      bei gewahrter Vertragsmäßigkeit möglich ist (`.nein`).
    * Erfordert mehr als geringfügige Beeinträchtigung sowie Einhaltung der 30-Tage-Frist ab dem
      späteren Zeitpunkt von Informationseingang oder Änderungsdurchführung (`≤ max + 30`).
    * Beachte: Anders als Art. 14 Abs. 6 gilt die Geringfügigkeitssperre in Art. 19 Abs. 2
      unabhängig von der Gegenleistungsart (also auch bei reiner Datenbezahlung!). -/
def beendigungsrechtAenderungArt19Abs2 (lb : LesartArt19Beweislast) (a : AenderungsPruefungArt19) :
    Ergebnis :=
  if !art19AnwendbarAufModus a.modus then
    .offen
  else if !a.ueberErhaltungDerVertragsmaessigkeitHinaus || !istFortlaufend a.bereitstellungsart then
    .nein
  else if a.tagBeendigungserklaerung >
      fristendeBeendigungArt19Abs2 a.tagEingangInformation a.tagDurchfuehrungAenderung then
    .nein
  else
    match erheblicheBeeintraechtigungArt19Abs2 lb a with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      if a.unveraenderteBeibehaltungOhneZusatzkostenMoeglich then
        match a.vertragsmaessigkeitBeiBeibehaltungGewahrt with
        | some true => .nein
        | some false => .ja
        | none => .offen
      else
        .ja

/-! ## 3. Rückgriff in der Vertragskette (Art. 20) und zwingender Charakter (Art. 22) -/

/-- Lesarten zur Reichweite des Rückgriffsanspruchs nach Art. 20 gegenüber einem unentgeltlichen
    Open-Source-Vorglied (Art. 20 Wortlaut vs. ErwG 78). -/
inductive LesartArt20FossRegress where
  /-- Nach ErwG 78 Satz 3 beschränkt sich der Regress auf den Geschäftsverkehr und greift nicht
      gegenüber unentgeltlichen FOSS-Vorgliedern. -/
  | erwg78KeinRegressGegenUnentgeltlicheFoss
  /-- Nach dem offenen Wortlaut des Art. 20 Satz 2 richtet sich der Kreis der Regresspflichtigen
      nach nationalem Recht. -/
  | wortlautNationalesRechtOffen
deriving DecidableEq, Repr

/-- Art. 20 i. V. m. ErwG 78: Besteht dem Grunde nach ein unionsrechtlich garantierter
    Rückgriffsanspruch des Unternehmers in der gewerblichen Vertragskette?
    (Konkreter Anspruchsgegner und Durchsetzungsmodalitäten richten sich stets nach nationalem Recht.) -/
def rueckgriffDemGrundeNachArt20 (lf : LesartArt20FossRegress)
    (unternehmerHaftetVerbraucher : Bool)
    (ursacheInVorhergehendemKettenglied : Bool)
    (vorgliedIstUnentgeltlicheFoss : Bool) : Ergebnis :=
  if !unternehmerHaftetVerbraucher || !ursacheInVorhergehendemKettenglied then
    .nein
  else if vorgliedIstUnentgeltlicheFoss then
    match lf with
    | .erwg78KeinRegressGegenUnentgeltlicheFoss => .nein
    | .wortlautNationalesRechtOffen => .offen
  else
    .ja

/-- Zeitpunkt einer vom gesetzlichen Standard abweichenden Vertragsklausel im Sinne von Art. 22
    Abs. 1. -/
inductive KlauselZeitpunktArt22 where
  /-- Vor Kenntnisgabe der Nichtbereitstellung/Vertragswidrigkeit durch den Verbraucher bzw. vor
      Mitteilung der Änderung nach Art. 19 durch den Unternehmer. -/
  | vorAnzeigeOderAenderungsmitteilung
  /-- Erst nach Anzeige der Nichtbereitstellung/Vertragswidrigkeit bzw. nach Mitteilung der
      Änderung nach Art. 19 (nachträgliche Vergleichs- oder Einigungsvereinbarung). -/
  | nachAnzeigeOderAenderungsmitteilung
deriving DecidableEq, Repr

/-- Art. 22 Abs. 1 und Abs. 2: Ist eine abweichende Vertragsklausel für den Verbraucher bindend?
    * Verbrauchergünstigere Bedingungen (Abs. 2) sind stets bindend/zulässig (`.ja`).
    * Nachteilige Klauseln vor Anzeige bzw. Änderungsmitteilung sind für den Verbraucher **nicht
      bindend** (`.nein`), es sei denn, die Richtlinie gestattet die Abweichung ausdrücklich (z. B.
      Art. 8 Abs. 5, Art. 8 Abs. 6, Art. 5 Abs. 1, Art. 19 Abs. 1 Buchst. a).
    * Nachträgliche Vereinbarungen nach Anzeige/Mitteilung unterfallen nicht dem Verbot des Art. 22
      Abs. 1 (Wirksamkeit nach allgemeinem nationalem Vertragsrecht bzw. AGB-Kontrolle → `.offen`). -/
def klauselBindendArt22 (nachteiligFuerVerbraucher : Bool)
    (zeitpunkt : KlauselZeitpunktArt22)
    (ausdruecklichVonRichtlinieGestattet : Bool) : Ergebnis :=
  if !nachteiligFuerVerbraucher then
    .ja
  else if ausdruecklichVonRichtlinieGestattet then
    .ja
  else
    match zeitpunkt with
    | .vorAnzeigeOderAenderungsmitteilung => .nein
    | .nachAnzeigeOderAenderungsmitteilung => .offen

/-! ## 4. Beweise, beidseitige Grenzen und universelle Struktursätze -/

/-- Universeller Satz zu Art. 16 Abs. 3 vs. Abs. 4 (Asymmetrie bei Buchst. d):
    Wurden nicht personenbezogene Inhalte vom Verbraucher gemeinsam mit anderen erzeugt und können
    andere Verbraucher sie weiter nutzen (`Buchst. d`), ohne dass Buchst. a, b oder c eingreifen,
    dann gilt **kein** Nutzungsverbot für den Unternehmer (`false`) **und gleichzeitig** behält der
    Verbraucher auf sein Ersuchen den vollen unentgeltlichen Herausgabeanspruch (`true`)! -/
theorem art16_3_und_4_gemeinsam_erzeugte_inhalte_asymmetrie :
    let dInhalt : NichtDsgvoInhaltArt16 := ⟨false, false, false, true⟩
    nutzungsverbotFuerUnternehmerArt16Abs3 dInhalt = false ∧
    herausgabeanspruchVerbraucherArt16Abs4 true dInhalt = true := by
  decide

/-- Art. 16 Abs. 1–5: Erstattung (einmalig voll vs. fortlaufend anteilig + Vorauszahlung),
    DSGVO-Bindung, alle 4 Ausnahmen des Abs. 3, Herausgabeausschluss nur bei a–c (Abs. 4) sowie
    Sperrrecht unter dem Vorbehalt des Abs. 4 (Abs. 5). -/
theorem art16_pflichten_unternehmer_und_rueckabwicklung :
    let normalInhalt : NichtDsgvoInhaltArt16 := ⟨false, false, false, false⟩
    let aInhalt : NichtDsgvoInhaltArt16 := ⟨true, false, false, false⟩
    let bInhalt : NichtDsgvoInhaltArt16 := ⟨false, true, false, false⟩
    let cInhalt : NichtDsgvoInhaltArt16 := ⟨false, false, true, false⟩
    let dInhalt : NichtDsgvoInhaltArt16 := ⟨false, false, false, true⟩
    -- Art. 16 Abs. 1: Einmalig voller Preis vs. fortlaufend (12000 Cent Jahresabo: 6000 Restlaufzeit
    -- im Voraus + 6000 genutzte Hälfte über 180 Tage, davon 30 Tage mangelhaft → 1000 + 6000 = 7000 Cent)
    erstattungsbetragArt16Abs1Cent .einmalig 4999 365 30 0 = 4999 ∧
    erstattungsbetragArt16Abs1Cent (.fortlaufend (some 12)) 12000 180 30 6000 = 7000 ∧
    -- Art. 16 Abs. 2: DSGVO gilt für personenbezogene Daten
    dsgvoPflichtenGeltenArt16Abs2 true = true ∧
    -- Art. 16 Abs. 3: Nutzungsverbot für normale Nutzerinhalte, Ausnahmen bei a, b, c, d
    nutzungsverbotFuerUnternehmerArt16Abs3 normalInhalt = true ∧
    nutzungsverbotFuerUnternehmerArt16Abs3 aInhalt = false ∧
    nutzungsverbotFuerUnternehmerArt16Abs3 bInhalt = false ∧
    nutzungsverbotFuerUnternehmerArt16Abs3 cInhalt = false ∧
    nutzungsverbotFuerUnternehmerArt16Abs3 dInhalt = false ∧
    -- Art. 16 Abs. 4: Herausgabepflicht bei normalen Inhalten UND bei d, NICHT bei a, b, c
    herausgabeanspruchVerbraucherArt16Abs4 true normalInhalt = true ∧
    herausgabeanspruchVerbraucherArt16Abs4 true aInhalt = false ∧
    herausgabeanspruchVerbraucherArt16Abs4 true bInhalt = false ∧
    herausgabeanspruchVerbraucherArt16Abs4 true cInhalt = false ∧
    herausgabeanspruchVerbraucherArt16Abs4 true dInhalt = true ∧
    herausgabeanspruchVerbraucherArt16Abs4 false normalInhalt = false ∧
    -- Art. 16 Abs. 5: Sperrung zulässig nur ohne Vereitelung des Herausgabeanspruchs aus Abs. 4
    sperrungZulaessigArt16Abs5 true false = true ∧
    sperrungZulaessigArt16Abs5 true true = false := by
  decide

/-- Art. 15, Art. 17 und Art. 18: Beendigungserklärung, beidseitige 14-Tage-Grenzen (`14` vs. `15`
    Tage) für Datenträger-Rückforderung (Art. 17 Abs. 2) und Erstattung (Art. 18 Abs. 1),
    Zahlungsmittel- und Gebührenverbot (Art. 18 Abs. 2–3) sowie Ausschluss einer Nutzungsgebühr
    für mangelhafte Zeiträume (Art. 17 Abs. 3). -/
theorem art15_17_18_fristen_14_tage_und_nutzungsgebuehr :
    -- Art. 15: Ausübung nur mit Erklärung
    beendigungWirksamAusgeuebtArt15 .ja true = .ja ∧
    beendigungWirksamAusgeuebtArt15 .ja false = .nein ∧
    -- Art. 17 Abs. 2: Beidseitige 14-Tage-Grenze für Rückforderungsaufforderung (`14` vs. `15`)
    ruecksendepflichtDatentraegerArt17Abs2 true true 14 = true ∧
    ruecksendepflichtDatentraegerArt17Abs2 true true 15 = false ∧
    -- Art. 17 Abs. 3: Keine Zahlungspflicht für Nutzung in mangelhaftem Zeitraum (vs. vertragsgemäß fortlaufend)
    nutzungszahlungspflichtVorBeendigungArt17Abs3 (.fortlaufend (some 12)) true false = false ∧
    nutzungszahlungspflichtVorBeendigungArt17Abs3 (.fortlaufend (some 12)) true true = true ∧
    nutzungszahlungspflichtVorBeendigungArt17Abs3 .einmalig true true = false ∧
    -- Art. 18 Abs. 1: Beidseitige 14-Tage-Grenze für Erstattung (`14` vs. `15` Tage)
    erstattungOrdnungsgemaessArt18 ⟨14, some true, true, false, false⟩ = .ja ∧
    erstattungOrdnungsgemaessArt18 ⟨15, some true, true, false, false⟩ = .nein ∧
    -- Art. 18 Abs. 2–3: Anderes Zahlungsmittel nur mit ausdrücklicher Zustimmung, stets gebührenfrei
    erstattungOrdnungsgemaessArt18 ⟨5, some true, false, false, false⟩ = .nein ∧
    erstattungOrdnungsgemaessArt18 ⟨5, some true, false, true, false⟩ = .ja ∧
    erstattungOrdnungsgemaessArt18 ⟨5, some true, true, false, true⟩ = .nein := by
  decide

/-- Universeller Struktursatz zu Art. 17 Abs. 3 i. V. m. Art. 16 Abs. 1:
    1. Für die Nutzung in einem nicht vertragsgemäßen Zeitraum vor Beendigung (`false`) besteht
       unter **jeder** Bereitstellungsart und unabhängig von tatsächlicher Nutzung niemals eine
       Zahlungspflicht (`false`).
    2. Im Kontrast dazu besteht bei fortlaufender Bereitstellung für einen tatsächlich genutzten
       *vertragsgemäßen* Zeitraum (`true`) eine Zahlungspflicht (`true`, Art. 16 Abs. 1 Satz 2).
    3. Vollständige Erstattungskonsistenz mit `erstattungsbetragArt16Abs1Cent`: War der gesamte
       genutzte Zeitraum vor Beendigung mangelhaft (`tage > 0`, `voraus ≤ preis`), ist der volle
       gezahlte Gesamtpreis (`preis`) zurückzuerstatten — der Unternehmer darf keinerlei
       Nutzungsentgelt einbehalten. -/
theorem art17_3_niemals_nutzungsgebuehr_fuer_mangelhaften_zeitraum
    (b : Bereitstellungsart) (genutzt : Bool) (laufzeit : Option Nat)
    (preis tage voraus : Nat) (hTage : tage > 0) (hVoraus : voraus ≤ preis) :
    nutzungszahlungspflichtVorBeendigungArt17Abs3 b genutzt false = false ∧
    nutzungszahlungspflichtVorBeendigungArt17Abs3 (.fortlaufend laufzeit) true true = true ∧
    erstattungsbetragArt16Abs1Cent (.fortlaufend laufzeit) preis tage tage voraus = preis := by
  refine ⟨?_, rfl, ?_⟩
  · cases b <;> simp [nutzungszahlungspflichtVorBeendigungArt17Abs3]
  · have hTage0 : (tage == 0) = false := by
      cases tage with
      | zero => omega
      | succ _ => rfl
    simp only [erstattungsbetragArt16Abs1Cent, hTage0, Bool.false_eq_true, ↓reduceIte,
      Nat.min_self, Nat.mul_div_cancel _ hTage]
    omega

/-- Art. 19 i. V. m. Art. 3 Abs. 6 UAbs. 2: Kumulative Zulässigkeitsvoraussetzungen (Abs. 1 a–d),
    beidseitige 30-Tage-Grenze ab dem späteren Zeitpunkt von Informationseingang und
    Änderungsdurchführung (`40` vs. `41` bei Info Tag 5, Änderung Tag 10), Ausschluss bei
    vertragsgemäßer Beibehaltung ohne zusätzliche Kosten (Abs. 4), Lesartendivergenz zur Beweislast
    der Geringfügigkeit, Offenheit bei einmaliger Bereitstellung (Art. 19 regelt nur fortlaufende
    Bereitstellung) sowie Unanwendbarkeit bei EECC-Paketverträgen. -/
theorem art19_aenderung_30_tage_und_beibehaltung :
    let basis : AenderungsPruefungArt19 := {
      modus := .voll
      bereitstellungsart := .fortlaufend (some 24)
      ueberErhaltungDerVertragsmaessigkeitHinaus := true
      vertragGestattetMitTriftigemGrund := some true
      keineZusaetzlichenKosten := true
      klarUndVerstaendlichInformiert := some true
      beeintraechtigungZugangOderNutzung := true
      beeintraechtigungNurGeringfuegig := some false
      vorabAufDauerhaftemDatentraegerInformiert := some true
      unveraenderteBeibehaltungOhneZusatzkostenMoeglich := false
      vertragsmaessigkeitBeiBeibehaltungGewahrt := some true
      tagEingangInformation := 5
      tagDurchfuehrungAenderung := 10
      tagBeendigungserklaerung := 40
    }
    -- Alle 4 Voraussetzungen Abs. 1 a–d erfüllt → Änderung zulässig
    aenderungZulaessigArt19Abs1 .wortlautOhneBeweislastregelOffen basis = .ja ∧
    -- Einmalige Bereitstellung fällt nicht unter Art. 19 → Zulässigkeit .offen, kein Art.-19-Abs.-2-Beendigungsrecht
    aenderungZulaessigArt19Abs1 .wortlautOhneBeweislastregelOffen
      { basis with bereitstellungsart := .einmalig } = .offen ∧
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with bereitstellungsart := .einmalig } = .nein ∧
    -- Fehlt Buchst. b (Zusatzkosten) oder Buchst. d (kein dauerhafter Datenträger) → unzulässig!
    aenderungZulaessigArt19Abs1 .wortlautOhneBeweislastregelOffen
      { basis with keineZusaetzlichenKosten := false } = .nein ∧
    aenderungZulaessigArt19Abs1 .wortlautOhneBeweislastregelOffen
      { basis with vorabAufDauerhaftemDatentraegerInformiert := some false } = .nein ∧
    -- Beidseitige 30-Tage-Grenze ab dem SPÄTEREN Zeitpunkt (max 5 10 = 10 → Fristende Tag 40 vs. 41!)
    fristendeBeendigungArt19Abs2 5 10 = 40 ∧
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen basis = .ja ∧
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with tagBeendigungserklaerung := 41 } = .nein ∧
    -- Umgekehrte Reihenfolge: Änderung Tag 5, Info erst Tag 12 → Fristende Tag 42!
    fristendeBeendigungArt19Abs2 12 5 = 42 ∧
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with tagEingangInformation := 12, tagDurchfuehrungAenderung := 5, tagBeendigungserklaerung := 42 } = .ja ∧
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with tagEingangInformation := 12, tagDurchfuehrungAenderung := 5, tagBeendigungserklaerung := 43 } = .nein ∧
    -- Art. 19 Abs. 4: Unveränderte Beibehaltung ohne zusätzliche Kosten bei gewahrter Vertragsmäßigkeit schließt Beendigung aus,
    -- fällt aber weg, wenn die unveränderte Version nicht mehr vertragsgemäß ist!
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with unveraenderteBeibehaltungOhneZusatzkostenMoeglich := true, vertragsmaessigkeitBeiBeibehaltungGewahrt := some true } = .nein ∧
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with unveraenderteBeibehaltungOhneZusatzkostenMoeglich := true, vertragsmaessigkeitBeiBeibehaltungGewahrt := some false } = .ja ∧
    -- Lesartendivergenz bei ungeklärter Geringfügigkeit (Art. 19 Abs. 2 ohne ausdrückliche Beweislastregel!)
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with beeintraechtigungNurGeringfuegig := none } = .offen ∧
    beendigungsrechtAenderungArt19Abs2 .analogArt14Abs6UnternehmerBeweislast
      { basis with beeintraechtigungNurGeringfuegig := none } = .ja ∧
    -- Art. 3 Abs. 6 UAbs. 2: EECC-Paketvertrag → Art. 19 unanwendbar (.offen, EECC gilt)
    beendigungsrechtAenderungArt19Abs2 .wortlautOhneBeweislastregelOffen
      { basis with modus := .ohneArt19EeecPaket } = .offen := by
  decide

/-- Universeller Satz zu Art. 3 Abs. 6 UAbs. 2 i. V. m. Art. 19: Bei einem EECC-Paketvertrag
    (`.ohneArt19EeecPaket`) ist Art. 19 (sowohl Abs. 1 als auch das 30-Tage-Beendigungsrecht des
    Abs. 2) stets unanwendbar (`.offen`, weil stattdessen die Richtlinie (EU) 2018/1972 gilt). -/
theorem art3_6_uabs2_eeec_paket_schliesst_art19_aus
    (lb : LesartArt19Beweislast) (a : AenderungsPruefungArt19)
    (hm : a.modus = .ohneArt19EeecPaket) :
    aenderungZulaessigArt19Abs1 lb a = .offen ∧
    beendigungsrechtAenderungArt19Abs2 lb a = .offen := by
  simp [aenderungZulaessigArt19Abs1, beendigungsrechtAenderungArt19Abs2, hm, art19AnwendbarAufModus]

/-- Art. 20 (Rückgriff in der Vertragskette inkl. ErwG 78 FOSS-Grenze) und Art. 22 (zwingender
    Charakter vor/nach Anzeige, gesetzliche Ausnahmen wie Art. 8 Abs. 5, Günstigkeitsprinzip). -/
theorem art20_rueckgriff_und_art22_zwingender_charakter :
    -- Art. 20: Regress in gewerblicher Kette vs. unentgeltliche FOSS (Lesartenvergleich)
    rueckgriffDemGrundeNachArt20 .erwg78KeinRegressGegenUnentgeltlicheFoss true true false = .ja ∧
    rueckgriffDemGrundeNachArt20 .erwg78KeinRegressGegenUnentgeltlicheFoss true true true = .nein ∧
    rueckgriffDemGrundeNachArt20 .wortlautNationalesRechtOffen true true true = .offen ∧
    rueckgriffDemGrundeNachArt20 .erwg78KeinRegressGegenUnentgeltlicheFoss false true false = .nein ∧
    -- Art. 22 Abs. 1: Nachteilige Vorab-Klausel nicht bindend, außer ausdrücklich in RL gestattet
    klauselBindendArt22 true .vorAnzeigeOderAenderungsmitteilung false = .nein ∧
    klauselBindendArt22 true .vorAnzeigeOderAenderungsmitteilung true = .ja ∧
    -- Nachträgliche Vereinbarung nach Anzeige/Mitteilung nicht durch Art. 22 Abs. 1 gesperrt → offen
    klauselBindendArt22 true .nachAnzeigeOderAenderungsmitteilung false = .offen ∧
    -- Art. 22 Abs. 2: Verbrauchergünstigere Bedingungen stets zulässig
    klauselBindendArt22 false .vorAnzeigeOderAenderungsmitteilung false = .ja := by
  decide

/-- Universeller Satz zu Art. 22 Abs. 2: Vertragsbedingungen, die nicht zum Nachteil des
    Verbrauchers abweichen (insbesondere höheres Schutzniveau), sind unabhängig vom Zeitpunkt und
    ohne besondere Richtlinien-Ausnahme stets zulässig (`.ja`). -/
theorem art22_2_guenstigere_bedingungen_immer_zulaessig
    (z : KlauselZeitpunktArt22) (g : Bool) :
    klauselBindendArt22 false z g = .ja := rfl

end EuLawLean.DigitaleInhalte
