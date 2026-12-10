import EuLawLean.eIDAS.Signaturwirkung

/-!
# Signaturen, Siegel, Zeitstempel und Einschreiben: einfach, fortgeschritten, qualifiziert

Fassung: eIDAS-VO (EU) Nr. 910/2014, konsolidierte Fassung vom 18. 10. 2024
(`02014R0910-20241018`), also nach der Änderung durch die Verordnung (EU) 2024/1183.

Modelliert:
* Art. 3 Nr. 9 und 10: elektronische Signatur; der Unterzeichner ist eine natürliche Person.
* Art. 3 Nr. 11 und Art. 26: fortgeschrittene elektronische Signatur, vier Merkmale als
  Konjunktion.
* Art. 3 Nr. 12: qualifizierte elektronische Signatur (fortgeschritten, qualifizierte
  Signaturerstellungseinheit, qualifiziertes Zertifikat).
* Art. 3 Nr. 24 bis 27 und Art. 36: dasselbe für elektronische Siegel; der Siegelersteller ist
  eine juristische Person.
* Art. 3 Nr. 33, 34 und Art. 42 Abs. 1: qualifizierter elektronischer Zeitstempel.
* Art. 3 Nr. 36, 37 und Art. 44 Abs. 1: qualifizierter Dienst für die Zustellung elektronischer
  Einschreiben.

Die Merkmale selbst („eindeutig zugeordnet“, „hohes Maß an Vertrauen“, Anforderungen der
Anhänge I bis III) sind Tatsachen und Wertungen außerhalb des Modells und werden als
Wahrheitswerte übergeben. Das Modell bestimmt nur, wie sie sich zur Stufe zusammensetzen.

Nicht modelliert: Inhalt der Anhänge I bis III, die Vermutungen nach Art. 26 Abs. 2, Art. 36
Abs. 2, Art. 42 Abs. 1a und Art. 44 Abs. 1a (Erfüllung durch Einhaltung von Referenzstandards
aus Durchführungsrechtsakten), die Weiterleitung zwischen mehreren Anbietern (Art. 44 Abs. 1
Unterabs. 2), Validierung und Bewahrung (Art. 32 bis 34, 40).
-/

namespace EuLawLean.eIDAS

open EuLawLean

def art3_9 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 9"
  "„Unterzeichner“ ist eine natürliche Person, die eine elektronische Signatur erstellt."

def art3_10 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 10"
  "„Elektronische Signatur“ sind Daten in elektronischer Form, die anderen elektronischen Daten \
  beigefügt oder logisch mit ihnen verbunden werden und die der Unterzeichner zum Unterzeichnen \
  verwendet."

def art3_11 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 11"
  "„Fortgeschrittene elektronische Signatur“ ist eine elektronische Signatur, die die \
  Anforderungen des Artikels 26 erfüllt."

def art3_12 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 12"
  "„Qualifizierte elektronische Signatur“ ist eine fortgeschrittene elektronische Signatur, die \
  von einer qualifizierten elektronischen Signaturerstellungseinheit erstellt wurde und auf einem \
  qualifizierten Zertifikat für elektronische Signaturen beruht."

def art26 : Zitat := zitat "02014R0910-20241018" "Art. 26 Abs. 1"
  "Eine fortgeschrittene elektronische Signatur erfüllt alle folgenden Anforderungen:"

def art26_a : Zitat := zitat "02014R0910-20241018" "Art. 26 Abs. 1 Buchst. a"
  "Sie ist eindeutig dem Unterzeichner zugeordnet."

def art26_b : Zitat := zitat "02014R0910-20241018" "Art. 26 Abs. 1 Buchst. b"
  "Sie ermöglicht die Identifizierung des Unterzeichners."

def art26_c : Zitat := zitat "02014R0910-20241018" "Art. 26 Abs. 1 Buchst. c"
  "Sie wird unter Verwendung elektronischer Signaturerstellungsdaten erstellt, die der \
  Unterzeichner mit einem hohen Maß an Vertrauen unter seiner alleinigen Kontrolle verwenden kann."

def art26_d : Zitat := zitat "02014R0910-20241018" "Art. 26 Abs. 1 Buchst. d"
  "Sie ist so mit den auf diese Weise unterzeichneten Daten verbunden, dass eine nachträgliche \
  Veränderung der Daten erkannt werden kann."

def art3_24 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 24"
  "„Siegelersteller“ ist eine juristische Person, die ein elektronisches Siegel erstellt."

def art3_25 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 25"
  "„Elektronisches Siegel“ sind Daten in elektronischer Form, die anderen Daten in elektronischer \
  Form beigefügt oder logisch mit ihnen verbunden werden, um deren Ursprung und Unversehrtheit \
  sicherzustellen."

def art3_26 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 26"
  "„Fortgeschrittenes elektronisches Siegel“ ist ein elektronisches Siegel, das die Anforderungen \
  des Artikels 36 erfüllt."

def art3_27 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 27"
  "„Qualifiziertes elektronisches Siegel“ ist ein fortgeschrittenes elektronisches Siegel, das von \
  einer qualifizierten elektronischen Siegelerstellungseinheit erstellt wird und auf einem \
  qualifizierten Zertifikat für elektronische Siegel beruht."

def art36_a : Zitat := zitat "02014R0910-20241018" "Art. 36 Abs. 1 Buchst. a"
  "Es ist eindeutig dem Siegelersteller zugeordnet."

def art36_b : Zitat := zitat "02014R0910-20241018" "Art. 36 Abs. 1 Buchst. b"
  "Es ermöglicht die Identifizierung des Siegelerstellers."

def art36_c : Zitat := zitat "02014R0910-20241018" "Art. 36 Abs. 1 Buchst. c"
  "Es wird unter Verwendung von elektronischen Siegelerstellungsdaten erstellt, die der \
  Siegelersteller mit einem hohen Maß an Vertrauen unter seiner Kontrolle zum Erstellen \
  elektronischer Siegel verwenden kann."

def art36_d : Zitat := zitat "02014R0910-20241018" "Art. 36 Abs. 1 Buchst. d"
  "Es ist so mit den Daten, auf die es sich bezieht, verbunden, dass eine nachträgliche \
  Veränderung der Daten erkannt werden kann."

def art3_33 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 33"
  "„Elektronischer Zeitstempel“ bezeichnet Daten in elektronischer Form, die andere Daten in \
  elektronischer Form mit einem bestimmten Zeitpunkt verknüpfen und dadurch den Nachweis \
  erbringen, dass diese anderen Daten zu diesem Zeitpunkt vorhanden waren."

def art3_34 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 34"
  "„Qualifizierter elektronischer Zeitstempel“ ist ein elektronischer Zeitstempel, der die \
  Anforderungen des Artikels 42 erfüllt."

def art42_1_a : Zitat := zitat "02014R0910-20241018" "Art. 42 Abs. 1 Buchst. a"
  "Er verknüpft Datum und Zeit so mit Daten, dass die Möglichkeit der unbemerkten Veränderung der \
  Daten nach vernünftigem Ermessen ausgeschlossen ist."

def art42_1_b : Zitat := zitat "02014R0910-20241018" "Art. 42 Abs. 1 Buchst. b"
  "Er beruht auf einer korrekten Zeitquelle, die mit der koordinierten Weltzeit verknüpft ist."

def art42_1_c : Zitat := zitat "02014R0910-20241018" "Art. 42 Abs. 1 Buchst. c"
  "Er wird mit einer fortgeschrittenen elektronischen Signatur unterzeichnet oder einem \
  fortgeschrittenen elektronischen Siegel des qualifizierten Vertrauensdiensteanbieters versiegelt \
  oder es wird ein gleichwertiges Verfahren verwendet."

def art3_37 : Zitat := zitat "02014R0910-20241018" "Art. 3 Nr. 37"
  "„Qualifizierter Dienst für die Zustellung elektronischer Einschreiben“ ist ein Dienst für die \
  Zustellung elektronischer Einschreiben, der die Anforderungen des Artikels 44 erfüllt."

def art44_1 : Zitat := zitat "02014R0910-20241018" "Art. 44 Abs. 1"
  "Qualifizierte Dienste für die Zustellung elektronischer Einschreiben müssen folgende \
  Anforderungen erfüllen:"

/-! ## Elektronische Signatur und elektronisches Siegel: Tatbestand -/

/-- Art der Person (Art. 3 Nr. 9 und 24). -/
inductive Person where
  | natuerlich
  | juristisch
deriving DecidableEq, Repr

/-- Tatsachen zu elektronischen Daten, die als Signatur oder Siegel in Betracht kommen. -/
structure Datenbefund where
  /-- Daten in elektronischer Form. -/
  elektronisch : Bool
  /-- Anderen elektronischen Daten beigefügt oder logisch mit ihnen verbunden. -/
  verbunden : Bool
  /-- Wer die Daten erstellt. -/
  ersteller : Person
  /-- Zum Unterzeichnen verwendet (Art. 3 Nr. 10). -/
  zumUnterzeichnen : Bool
  /-- Verbunden, um Ursprung und Unversehrtheit sicherzustellen (Art. 3 Nr. 25). -/
  zurHerkunftssicherung : Bool
deriving DecidableEq, Repr

/-- Art. 3 Nr. 9 und 10: elektronische Signatur. -/
def Datenbefund.istSignatur (d : Datenbefund) : Bool :=
  d.elektronisch && d.verbunden && decide (d.ersteller = .natuerlich) && d.zumUnterzeichnen

/-- Art. 3 Nr. 24 und 25: elektronisches Siegel. -/
def Datenbefund.istSiegel (d : Datenbefund) : Bool :=
  d.elektronisch && d.verbunden && decide (d.ersteller = .juristisch) && d.zurHerkunftssicherung

/-- Erstellt eine juristische Person die Daten, sind sie keine elektronische Signatur im Sinne
    von Art. 3 Nr. 10, weil der Unterzeichner nach Nr. 9 eine natürliche Person ist. -/
theorem juristische_person_keine_signatur (d : Datenbefund) (h : d.ersteller = .juristisch) :
    d.istSignatur = false := by
  simp [Datenbefund.istSignatur, h]

/-- Umgekehrt erstellt eine natürliche Person nach Art. 3 Nr. 24 kein elektronisches Siegel. -/
theorem natuerliche_person_kein_siegel (d : Datenbefund) (h : d.ersteller = .natuerlich) :
    d.istSiegel = false := by
  simp [Datenbefund.istSiegel, h]

/-- Dieselben Daten sind nie zugleich Signatur und Siegel. -/
theorem nie_signatur_und_siegel (d : Datenbefund) :
    ¬ (d.istSignatur = true ∧ d.istSiegel = true) := by
  cases d with
  | mk e v p u h => cases p <;> simp [Datenbefund.istSignatur, Datenbefund.istSiegel]

/-! ## Fortgeschritten und qualifiziert (Art. 3 Nr. 11, 12, Art. 26) -/

/-- Die vier Anforderungen des Art. 26 Abs. 1 Buchst. a bis d. -/
structure Art26Merkmale where
  /-- a) eindeutig dem Unterzeichner zugeordnet -/
  eindeutigZugeordnet : Bool
  /-- b) ermöglicht die Identifizierung des Unterzeichners -/
  identifizierbar : Bool
  /-- c) Erstellungsdaten mit hohem Maß an Vertrauen unter alleiniger Kontrolle -/
  alleinigeKontrolle : Bool
  /-- d) nachträgliche Veränderung der Daten erkennbar -/
  veraenderungErkennbar : Bool
deriving DecidableEq, Repr

/-- Art. 26: „alle folgenden Anforderungen“, also Konjunktion. -/
def Art26Merkmale.erfuellt (m : Art26Merkmale) : Bool :=
  m.eindeutigZugeordnet && m.identifizierbar && m.alleinigeKontrolle && m.veraenderungErkennbar

/-- Befund zu einer elektronischen Signatur. -/
structure Signaturbefund where
  merkmale : Art26Merkmale
  /-- Erstellt mit einer qualifizierten elektronischen Signaturerstellungseinheit (Art. 3 Nr. 23). -/
  qualifizierteEinheit : Bool
  /-- Beruht auf einem qualifizierten Zertifikat für elektronische Signaturen (Art. 3 Nr. 15). -/
  qualifiziertesZertifikat : Bool
deriving DecidableEq, Repr

/-- Stufe einer elektronischen Signatur nach Art. 3 Nr. 11 und 12. -/
def Signaturbefund.art (s : Signaturbefund) : Signaturart :=
  if s.merkmale.erfuellt then
    if s.qualifizierteEinheit && s.qualifiziertesZertifikat then .qualifiziert else .fortgeschritten
  else .einfach

theorem signatur_qualifiziert_iff (s : Signaturbefund) :
    s.art = .qualifiziert ↔
      s.merkmale.erfuellt = true ∧ s.qualifizierteEinheit = true ∧
        s.qualifiziertesZertifikat = true := by
  cases s with
  | mk m e z =>
    cases m with
    | mk a b c d =>
      cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases z <;> decide

/-- Fehlt eine der vier Anforderungen, ist die Signatur nur einfach, gleich mit welcher
    Erstellungseinheit und welchem Zertifikat sie erstellt wurde. -/
theorem ohne_art26_einfach (s : Signaturbefund) (h : s.merkmale.erfuellt = false) :
    s.art = .einfach := by
  simp [Signaturbefund.art, h]

/-- Nur eine qualifizierte Signatur hat nach Art. 25 Abs. 2 bestimmt die Wirkung einer
    handschriftlichen Unterschrift. -/
theorem handschriftlich_nur_bei_drei_merkmalen (s : Signaturbefund) :
    gleichwertigHandschriftlich s.art = .ja ↔
      s.merkmale.erfuellt = true ∧ s.qualifizierteEinheit = true ∧
        s.qualifiziertesZertifikat = true := by
  rw [← signatur_qualifiziert_iff]
  cases s.art <;> decide

/-- Alle vier Merkmale erfüllt. -/
def alleMerkmale : Art26Merkmale := ⟨true, true, true, true⟩

/-- Beispiel: Signatur mit qualifizierter Einheit und qualifiziertem Zertifikat. -/
example : (Signaturbefund.mk alleMerkmale true true).art = .qualifiziert := rfl

/-- Beispiel: fortgeschritten, aber ohne qualifiziertes Zertifikat. -/
example : (Signaturbefund.mk alleMerkmale true false).art = .fortgeschritten := rfl

/-- Beispiel: eingescannte Unterschrift unter einer E-Mail, keine Identifizierung, keine
    Bindung an die Daten. -/
example : (Signaturbefund.mk ⟨false, false, false, false⟩ false false).art = .einfach := rfl

/-- Grenzfall: Qualifizierte Hardware und qualifiziertes Zertifikat helfen nicht, wenn der
    Unterzeichner die Erstellungsdaten nicht unter alleiniger Kontrolle hat (Buchst. c). -/
example : (Signaturbefund.mk ⟨true, true, false, true⟩ true true).art = .einfach := rfl

/-! ## Elektronische Siegel (Art. 3 Nr. 26, 27, Art. 36) -/

/-- Stufen des elektronischen Siegels (Art. 3 Nr. 25 bis 27). -/
inductive Siegelart where
  | einfach
  | fortgeschritten
  | qualifiziert
deriving DecidableEq, Repr

/-- Die vier Anforderungen des Art. 36 Abs. 1 Buchst. a bis d. Anders als Art. 26 Buchst. c
    verlangt Art. 36 Buchst. c nur Kontrolle, nicht alleinige Kontrolle. -/
structure Art36Merkmale where
  eindeutigZugeordnet : Bool
  identifizierbar : Bool
  /-- c) Erstellungsdaten mit hohem Maß an Vertrauen unter Kontrolle des Siegelerstellers -/
  kontrolle : Bool
  veraenderungErkennbar : Bool
deriving DecidableEq, Repr

def Art36Merkmale.erfuellt (m : Art36Merkmale) : Bool :=
  m.eindeutigZugeordnet && m.identifizierbar && m.kontrolle && m.veraenderungErkennbar

structure Siegelbefund where
  merkmale : Art36Merkmale
  /-- Qualifizierte elektronische Siegelerstellungseinheit (Art. 3 Nr. 32). -/
  qualifizierteEinheit : Bool
  /-- Qualifiziertes Zertifikat für elektronische Siegel (Art. 3 Nr. 30). -/
  qualifiziertesZertifikat : Bool
deriving DecidableEq, Repr

def Siegelbefund.art (s : Siegelbefund) : Siegelart :=
  if s.merkmale.erfuellt then
    if s.qualifizierteEinheit && s.qualifiziertesZertifikat then .qualifiziert else .fortgeschritten
  else .einfach

theorem siegel_qualifiziert_iff (s : Siegelbefund) :
    s.art = .qualifiziert ↔
      s.merkmale.erfuellt = true ∧ s.qualifizierteEinheit = true ∧
        s.qualifiziertesZertifikat = true := by
  cases s with
  | mk m e z =>
    cases m with
    | mk a b c d =>
      cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases z <;> decide

example : (Siegelbefund.mk ⟨true, true, true, true⟩ true true).art = .qualifiziert := rfl
example : (Siegelbefund.mk ⟨true, true, true, true⟩ false true).art = .fortgeschritten := rfl
example : (Siegelbefund.mk ⟨true, false, true, true⟩ true true).art = .einfach := rfl

/-! ## Qualifizierter elektronischer Zeitstempel (Art. 3 Nr. 34, Art. 42 Abs. 1) -/

structure Zeitstempelbefund where
  /-- a) unbemerkte Veränderung nach vernünftigem Ermessen ausgeschlossen -/
  veraenderungAusgeschlossen : Bool
  /-- b) korrekte, mit UTC verknüpfte Zeitquelle -/
  korrekteZeitquelle : Bool
  /-- c) fortgeschrittene Signatur oder fortgeschrittenes Siegel des qualifizierten
      Vertrauensdiensteanbieters oder gleichwertiges Verfahren -/
  gesichert : Bool
deriving DecidableEq, Repr

def Zeitstempelbefund.qualifiziert (z : Zeitstempelbefund) : Bool :=
  z.veraenderungAusgeschlossen && z.korrekteZeitquelle && z.gesichert

example : (Zeitstempelbefund.mk true true true).qualifiziert = true := rfl
/-- Grenzfall: Zeitquelle ohne Verknüpfung mit der koordinierten Weltzeit. -/
example : (Zeitstempelbefund.mk true false true).qualifiziert = false := rfl

/-! ## Qualifizierter Dienst für die Zustellung elektronischer Einschreiben (Art. 44 Abs. 1) -/

structure Einschreibebefund where
  /-- a) von einem oder mehreren qualifizierten Vertrauensdiensteanbietern erbracht -/
  qualifizierterAnbieter : Bool
  /-- b) Identifizierung des Absenders mit hohem Maß an Vertrauenswürdigkeit -/
  absenderIdentifiziert : Bool
  /-- c) Identifizierung des Empfängers vor der Zustellung -/
  empfaengerIdentifiziert : Bool
  /-- d) Absenden und Empfangen durch fortgeschrittene Signatur oder fortgeschrittenes Siegel
      eines qualifizierten Vertrauensdiensteanbieters gesichert -/
  gesichert : Bool
  /-- e) Veränderungen werden Absender und Empfänger deutlich angezeigt -/
  aenderungenAngezeigt : Bool
  /-- f) Datum und Zeit durch qualifizierten elektronischen Zeitstempel angezeigt -/
  qualifizierterZeitstempel : Bool
deriving DecidableEq, Repr

def Einschreibebefund.qualifiziert (e : Einschreibebefund) : Bool :=
  e.qualifizierterAnbieter && e.absenderIdentifiziert && e.empfaengerIdentifiziert &&
    e.gesichert && e.aenderungenAngezeigt && e.qualifizierterZeitstempel

example : (Einschreibebefund.mk true true true true true true).qualifiziert = true := rfl
/-- Grenzfall: alles erfüllt, aber der Empfänger wird erst nach der Zustellung identifiziert. -/
example : (Einschreibebefund.mk true true false true true true).qualifiziert = false := rfl

end EuLawLean.eIDAS
