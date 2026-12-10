import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.eIDAS.Fristen

/-!
# Vertrauensdienste und Vertrauensdiensteanbieter

Fassung: eIDAS-VO (EU) Nr. 910/2014, konsolidierte Fassung vom 18. 10. 2024
(`02014R0910-20241018`), also nach der Änderung durch die Verordnung (EU) 2024/1183.

Modelliert:
* Art. 3 Nr. 16: Vertrauensdienst als elektronischer Dienst mit mindestens einer der
  Tätigkeiten a bis n. „In der Regel gegen Entgelt“ ist kein Tatbestandsmerkmal; das Modell liest
  die Wendung als typische Beschreibung, nicht als Voraussetzung (Lesart, siehe unten).
* Art. 3 Nr. 17, 19, 20: qualifizierter Vertrauensdienst, (qualifizierter)
  Vertrauensdiensteanbieter. Der Status setzt die Verleihung durch die Aufsichtsstelle voraus.
* Art. 21 Abs. 3: Beginn erst nach Ausweisung in der Vertrauensliste.
* Art. 20 Abs. 1: Prüfung mindestens alle 24 Monate, Bericht binnen drei Arbeitstagen.
* Art. 13 Abs. 1 Unterabs. 2 und 3: Beweislast für Vorsatz oder Fahrlässigkeit.
* Art. 13 Abs. 2: Haftungsausschluss bei ersichtlichen Verwendungsbeschränkungen.

Lesart zu Art. 3 Nr. 16: Ein Dienst, der unentgeltlich erbracht wird, ist nach dem Modell
ebenfalls Vertrauensdienst. Wer „in der Regel gegen Entgelt“ als Voraussetzung liest, müsste
`Dienst.entgeltlich` hinzunehmen; der Satz `entgelt_unerheblich` macht die gewählte Lesart
sichtbar.

Nicht modelliert: Der Schadensersatzanspruch selbst (Art. 13 Abs. 1 Unterabs. 1) richtet sich
nach Unionsrecht und nationalem Haftungsrecht (Art. 13 Abs. 3), also `offen`. Ob die
Anforderungen eines qualifizierten Dienstes erfüllt sind, ist eine Tatsachenfrage und wird als
Wahrheitswert übergeben. Aufsicht im Einzelnen (Art. 20 Abs. 2 bis 3c, Art. 46b),
Vertrauenslisten (Art. 22), EU-Vertrauenssiegel (Art. 23), Drittstaaten (Art. 14),
Sanktionen (Art. 16).
-/

namespace EuLawLean.eIDAS

open EuLawLean

def art3_16 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 16"
  "„Vertrauensdienst“ ist ein elektronischer Dienst, der in der Regel gegen Entgelt erbracht wird \
  und aus irgendeiner der folgenden Tätigkeiten besteht:"

def art3_17 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 17"
  "„Qualifizierter Vertrauensdienst“ ist ein Vertrauensdienst, der die einschlägigen Anforderungen \
  dieser Verordnung erfüllt."

def art3_19 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 19"
  "„Vertrauensdiensteanbieter“ ist eine natürliche oder juristische Person, die einen oder mehrere \
  Vertrauensdienste als qualifizierter oder nichtqualifizierter Vertrauensdiensteanbieter erbringt."

def art3_20 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 20"
  "„Qualifizierter Vertrauensdiensteanbieter“ ist ein Vertrauensdiensteanbieter, der einen oder \
  mehrere qualifizierte Vertrauensdienste erbringt und dem von der Aufsichtsstelle der Status eines \
  qualifizierten Anbieters verliehen wurde."

def art21_3 : Zitat := zitat "02014R0910-20241018" "Art. 21 Abs. 3"
  "Qualifizierte Vertrauensdiensteanbieter können mit der Erbringung des qualifizierten \
  Vertrauensdienstes beginnen, nachdem der qualifizierte Status in den in Artikel 22 Absatz 1 \
  genannten Vertrauenslisten ausgewiesen wurde."

def art20_1_pruefung : Zitat := zitat "02014R0910-20241018" "Art. 20 Abs. 1"
  "Qualifizierte Vertrauensdiensteanbieter werden mindestens alle 24 Monate auf eigene Kosten von \
  einer Konformitätsbewertungsstelle geprüft."

def art20_1_bericht : Zitat := zitat "02014R0910-20241018" "Art. 20 Abs. 1"
  "Die qualifizierten Vertrauensdiensteanbieter legen der Aufsichtsstelle den entsprechenden \
  Konformitätsbewertungsbericht innerhalb von drei Arbeitstagen nach dessen Eingang vor."

def art13_1_nichtqualifiziert : Zitat := zitat "02014R0910-20241018" "Art. 13 Abs. 1"
  "Die Beweislast für den Nachweis des Vorsatzes oder der Fahrlässigkeit seitens eines \
  nichtqualifizierten Vertrauensdiensteanbieters liegt bei der natürlichen oder juristischen \
  Person, die den in Unterabsatz 1 genannten Schaden geltend macht."

def art13_1_qualifiziert : Zitat := zitat "02014R0910-20241018" "Art. 13 Abs. 1"
  "Bei einem qualifizierten Vertrauensdiensteanbieter wird von Vorsatz oder Fahrlässigkeit \
  ausgegangen, es sei denn, der qualifizierte Vertrauensdiensteanbieter weist nach, dass der in \
  Unterabsatz 1 genannte Schaden entstanden ist, ohne dass er vorsätzlich oder fahrlässig \
  gehandelt hat."

def art13_2 : Zitat := zitat "02014R0910-20241018" "Art. 13 Abs. 2"
  "Unterrichten Vertrauensdiensteanbieter ihre Kunden im Voraus hinreichend über Beschränkungen der \
  Verwendung der von ihnen erbrachten Dienste und sind diese Beschränkungen für dritte Beteiligte \
  ersichtlich, so haften die Vertrauensdiensteanbieter nicht für Schäden, die bei einer über diese \
  Beschränkungen hinausgehenden Verwendung der Dienste entstanden sind."

def art13_3 : Zitat := zitat "02014R0910-20241018" "Art. 13 Abs. 3"
  "Die Absätze 1 und 2 werden im Einklang mit den nationalen Vorschriften über die Haftung \
  angewendet."

/-! ## Art. 3 Nr. 16: Vertrauensdienst -/

/-- Die Tätigkeiten nach Art. 3 Nr. 16 Buchst. a bis n. -/
inductive Taetigkeit where
  /-- a) Ausstellung von Zertifikaten -/
  | zertifikatAusstellen
  /-- b) Validierung von Zertifikaten -/
  | zertifikatValidieren
  /-- c) Erstellung elektronischer Signaturen oder Siegel -/
  | signaturSiegelErstellen
  /-- d) Validierung elektronischer Signaturen oder Siegel -/
  | signaturSiegelValidieren
  /-- e) Bewahrung von Signaturen, Siegeln oder Zertifikaten -/
  | bewahren
  /-- f) Verwaltung von Fernsignatur- oder Fernsiegelerstellungseinheiten -/
  | fernerstellungseinheitVerwalten
  /-- g) Ausstellung elektronischer Attributsbescheinigungen -/
  | attributsbescheinigungAusstellen
  /-- h) Validierung elektronischer Attributsbescheinigungen -/
  | attributsbescheinigungValidieren
  /-- i) Erstellung elektronischer Zeitstempel -/
  | zeitstempelErstellen
  /-- j) Validierung elektronischer Zeitstempel -/
  | zeitstempelValidieren
  /-- k) Zustellung elektronischer Einschreiben -/
  | einschreibenZustellen
  /-- l) Validierung von Daten aus Einschreibediensten -/
  | einschreibenValidieren
  /-- m) elektronische Archivierung -/
  | archivieren
  /-- n) Aufzeichnung in einem elektronischen Journal -/
  | journalFuehren
deriving DecidableEq, Repr

namespace Taetigkeit

def alle : List Taetigkeit :=
  [zertifikatAusstellen, zertifikatValidieren, signaturSiegelErstellen, signaturSiegelValidieren,
   bewahren, fernerstellungseinheitVerwalten, attributsbescheinigungAusstellen,
   attributsbescheinigungValidieren, zeitstempelErstellen, zeitstempelValidieren,
   einschreibenZustellen, einschreibenValidieren, archivieren, journalFuehren]

/-- Buchst. a bis n: vierzehn Tätigkeiten. -/
theorem alle_laenge : alle.length = 14 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (t : Taetigkeit) : t ∈ alle := by cases t <;> decide

end Taetigkeit

/-- Ein Dienst, wie er sich tatsächlich darstellt. -/
structure Dienst where
  /-- elektronischer Dienst -/
  elektronisch : Bool
  /-- gegen Entgelt erbracht (nach der gewählten Lesart unerheblich) -/
  entgeltlich : Bool
  /-- ausgeübte Tätigkeiten aus dem Katalog des Art. 3 Nr. 16 -/
  taetigkeiten : List Taetigkeit
deriving DecidableEq, Repr

/-- Art. 3 Nr. 16: elektronischer Dienst, der aus irgendeiner der Tätigkeiten besteht. -/
def Dienst.istVertrauensdienst (d : Dienst) : Bool :=
  d.elektronisch && !d.taetigkeiten.isEmpty

/-- Lesart: Ob der Dienst entgeltlich ist, ändert die Einordnung nicht. -/
theorem entgelt_unerheblich (e : Bool) (t : List Taetigkeit) :
    (Dienst.mk e true t).istVertrauensdienst = (Dienst.mk e false t).istVertrauensdienst := rfl

/-- Beispiel: Ein kostenloser Online-Zeitstempeldienst ist ein Vertrauensdienst. -/
example : (Dienst.mk true false [.zeitstempelErstellen]).istVertrauensdienst = true := rfl

/-- Gegenbeispiel: Ein Cloud-Speicher ohne Tätigkeit aus dem Katalog ist keiner. -/
example : (Dienst.mk true true []).istVertrauensdienst = false := rfl

/-- Grenzfall: Ein Notar, der Urkunden auf Papier archiviert, erbringt keinen elektronischen
    Dienst, auch wenn „Archivierung“ im Katalog steht (Buchst. m betrifft elektronische Daten). -/
example : (Dienst.mk false true [.archivieren]).istVertrauensdienst = false := rfl

/-! ## Art. 3 Nr. 17, 19, 20 und Art. 21 Abs. 3: qualifizierte Anbieter -/

structure Anbieter where
  /-- Erbringt mindestens einen Vertrauensdienst (Art. 3 Nr. 19). -/
  erbringtVertrauensdienst : Bool
  /-- Mindestens einer dieser Dienste erfüllt die einschlägigen Anforderungen (Art. 3 Nr. 17). -/
  erfuelltAnforderungen : Bool
  /-- Die Aufsichtsstelle hat den Qualifikationsstatus verliehen (Art. 3 Nr. 20, Art. 21 Abs. 2). -/
  statusVerliehen : Bool
  /-- Der Status ist in der Vertrauensliste ausgewiesen (Art. 21 Abs. 3, Art. 22 Abs. 1). -/
  inVertrauensliste : Bool
deriving DecidableEq, Repr

def Anbieter.istVertrauensdiensteanbieter (a : Anbieter) : Bool := a.erbringtVertrauensdienst

/-- Art. 3 Nr. 20: qualifizierte Dienste und verliehener Status. -/
def Anbieter.istQualifiziert (a : Anbieter) : Bool :=
  a.erbringtVertrauensdienst && a.erfuelltAnforderungen && a.statusVerliehen

/-- Art. 21 Abs. 3: Darf der Anbieter den qualifizierten Dienst erbringen? Erst nach Ausweisung
    in der Vertrauensliste; vorher `nein`. Danach `ja`, soweit es die eIDAS-VO betrifft. -/
def Anbieter.darfQualifiziertErbringen (a : Anbieter) : Ergebnis :=
  if a.istQualifiziert && a.inVertrauensliste then .ja else .nein

/-- Wer alle Anforderungen erfüllt, aber keinen Status verliehen bekommen hat, ist kein
    qualifizierter Vertrauensdiensteanbieter. -/
theorem ohne_status_nicht_qualifiziert (a : Anbieter) (h : a.statusVerliehen = false) :
    a.istQualifiziert = false := by
  simp [Anbieter.istQualifiziert, h]

/-- Ohne Ausweisung in der Vertrauensliste kein Beginn, selbst bei verliehenem Status. -/
theorem ohne_liste_kein_beginn (a : Anbieter) (h : a.inVertrauensliste = false) :
    a.darfQualifiziertErbringen = .nein := by
  simp [Anbieter.darfQualifiziertErbringen, h]

example : (Anbieter.mk true true true true).darfQualifiziertErbringen = .ja := rfl
/-- Grenzfall: Status verliehen, Liste noch nicht aktualisiert. -/
example : (Anbieter.mk true true true false).darfQualifiziertErbringen = .nein := rfl
/-- Grenzfall: Anforderungen erfüllt und Konformitätsbericht vorgelegt, Status noch nicht
    verliehen. -/
example : (Anbieter.mk true true false false).istQualifiziert = false := rfl

/-! ## Art. 20 Abs. 1: Prüfung und Bericht -/

/-- Ist die Frist für die nächste Prüfung abgelaufen? Eingabe: volle Monate seit der letzten
    Prüfung. -/
def pruefungUeberfaellig (monateSeitLetzterPruefung : Nat) : Ergebnis :=
  fristAbgelaufen 24 monateSeitLetzterPruefung

/-- Ist die Frist zur Vorlage des Berichts abgelaufen? Eingabe: volle Arbeitstage seit Eingang;
    welche Tage Arbeitstage sind, bestimmt das Modell nicht. -/
def berichtsfristAbgelaufen (arbeitstageSeitEingang : Nat) : Ergebnis :=
  fristAbgelaufen 3 arbeitstageSeitEingang

example : pruefungUeberfaellig 23 = .nein := by decide
example : pruefungUeberfaellig 24 = .offen := by decide
example : pruefungUeberfaellig 25 = .ja := by decide
example : berichtsfristAbgelaufen 2 = .nein := by decide
example : berichtsfristAbgelaufen 3 = .offen := by decide
example : berichtsfristAbgelaufen 4 = .ja := by decide

/-! ## Art. 13: Beweislast und Haftungsbeschränkung -/

/-- Wer Vorsatz oder Fahrlässigkeit beweisen muss. -/
inductive Beweislast where
  /-- Die geschädigte Person muss das Verschulden nachweisen. -/
  | geschaedigter
  /-- Verschulden wird vermutet; der Anbieter muss sich entlasten. -/
  | anbieter
deriving DecidableEq, Repr

/-- Art. 13 Abs. 1 Unterabs. 2 und 3. -/
def beweislastVerschulden (qualifiziert : Bool) : Beweislast :=
  if qualifiziert then .anbieter else .geschaedigter

theorem qualifiziert_beweislastumkehr : beweislastVerschulden true = .anbieter := rfl
theorem nichtqualifiziert_geschaedigter : beweislastVerschulden false = .geschaedigter := rfl

/-- Art. 13 Abs. 2: Haftet der Anbieter für einen Schaden aus einer Verwendung? Liegen alle drei
    Voraussetzungen des Ausschlusses vor, `nein`. Sonst richtet sich die Haftung nach Abs. 1 in
    Verbindung mit dem nationalen Haftungsrecht (Abs. 3): `offen`. -/
def haftetFuerVerwendung (kundenVorabUnterrichtet fuerDritteErsichtlich
    verwendungUeberBeschraenkung : Bool) : Ergebnis :=
  if kundenVorabUnterrichtet && fuerDritteErsichtlich && verwendungUeberBeschraenkung then .nein
  else .offen

theorem haftung_nie_ja (a b c : Bool) : haftetFuerVerwendung a b c ≠ .ja := by
  cases a <;> cases b <;> cases c <;> decide

/-- Beispiel: Zertifikat mit ersichtlicher Transaktionsgrenze von 1 000 EUR, verwendet für
    einen Vertrag über 50 000 EUR: kein Ersatz für den daraus entstandenen Schaden. -/
example : haftetFuerVerwendung true true true = .nein := rfl

/-- Grenzfall: Kunde unterrichtet, aber die Beschränkung war für Dritte nicht ersichtlich. -/
example : haftetFuerVerwendung true false true = .offen := rfl

end EuLawLean.eIDAS
