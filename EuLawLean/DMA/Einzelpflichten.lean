import EuLawLean.DMA.Pflichten

/-!
# Einzelne Pflichten als Regeln (Art. 5 Abs. 2 und 3, Art. 6 Abs. 3, Art. 7 Abs. 2 und 5 DMA)

Fassung: Amtsblattfassung, ABl. L 265 vom 12. 10. 2022 (`32022R1925`), bis 10. 12. 2026 nicht
geändert; Einzelheiten zu Berichtigungen in `EuLawLean.DMA.Grundbegriffe`.

Modelliert:
* Art. 5 Abs. 2 Unterabs. 1 und 3: Werbenutzung von Drittdaten, Zusammenführung,
  Weiterverwendung und Anmeldung in anderen Diensten (Buchst. a bis d) sind untersagt, außer mit
  spezifischer Wahl und Einwilligung; die Berufung auf Art. 6 Abs. 1 Buchst. c, d und e DSGVO
  bleibt unberührt.
* Art. 5 Abs. 2 Unterabs. 2: Nach Verweigerung oder Widerruf darf das Ersuchen um Einwilligung
  für denselben Zweck innerhalb eines Jahres höchstens einmal wiederholt werden.
* Art. 5 Abs. 3: Verbot, gewerbliche Nutzer an abweichenden Preisen oder Bedingungen über
  Vermittlungsdienste Dritter oder eigene direkte Online-Vertriebskanäle zu hindern.
* Art. 6 Abs. 3 Unterabs. 1: Deinstallation von Software-Anwendungen und ihre zulässige
  Beschränkung.
* Art. 6 Abs. 3 Unterabs. 2: Standardeinstellungen und Auswahlbildschirm.
* Art. 7 Abs. 2: die acht grundlegenden Funktionen mit gestaffelten Fristen; Art. 7 Abs. 5 und 6:
  Erfüllung eines zumutbaren Antrags binnen drei Monaten, verlängerbar durch die Kommission.

Wertungen werden als Parameter übergeben: ob eine Einwilligung nach der DSGVO wirksam ist, ob
eine Anwendung für das Funktionieren des Betriebssystems „unabdingbar“ ist, ob ein Antrag
„zumutbar“ ist. Fehlt eine Wertung im Modell, lautet das Ergebnis `offen`.

Lesarten:
* Art. 5 Abs. 2 Unterabs. 2: Ob das Jahr ab der Verweigerung bzw. dem Widerruf läuft oder als
  gleitender Zeitraum zu verstehen ist, lässt der Wortlaut offen; das Modell erhält die Zahl der
  Wiederholungen im maßgeblichen Jahr als Parameter.
* Art. 7 Abs. 2 Buchst. a („im Anschluss an die Aufführung im Benennungsbeschluss“): sofort oder
  erst mit Ablauf der Sechs-Monats-Frist des Art. 3 Abs. 10 (auf die Art. 7 Abs. 4 für das
  Referenzangebot verweist). Beide Lesarten sind modelliert.

Nicht modelliert: „auf einfache Weise“ (Art. 6 Abs. 3), die Liste der „wesentlichen verfügbaren
Diensteanbieter“ im Auswahlbildschirm, Sicherheitsniveau und Datenminimierung (Art. 7 Abs. 3
und 8), Integritätsmaßnahmen (Art. 7 Abs. 9). Die Bezugszeitpunkte „Aufführung“ und
„Benennung“ in Art. 7 Abs. 2 werden gleichgesetzt (Dienst im ursprünglichen
Benennungsbeschluss aufgeführt).
-/

namespace EuLawLean.DMA

open EuLawLean

/-! ## Art. 5 Abs. 2: Einwilligung bei Datenzusammenführung -/

def art5_2_b : Zitat := zitat "32022R1925" "Art. 5 Abs. 2 Buchst. b"
  "personenbezogene Daten aus dem betreffenden zentralen Plattformdienst nicht mit \
  personenbezogenen Daten aus weiteren zentralen Plattformdiensten oder aus anderen vom \
  Torwächter bereitgestellten Diensten oder mit personenbezogenen Daten aus Diensten Dritter \
  zusammenführen,"

def art5_2_ausnahme : Zitat := zitat "32022R1925" "Art. 5 Abs. 2"
  "außer wenn dem Endnutzer die spezifische Wahl gegeben wurde und er im Sinne des Artikels 4 \
  Nummer 11 und des Artikels 7 der Verordnung (EU) 2016/679 eingewilligt hat."

def art5_2_wiederholung : Zitat := zitat "32022R1925" "Art. 5 Abs. 2"
  "Wurde die für die Zwecke des Unterabsatz 1 gegebene Einwilligung vom Endnutzer verweigert oder \
  widerrufen, so darf der Torwächter sein Ersuchen um Einwilligung für denselben Zweck innerhalb \
  eines Jahres nicht mehr als einmal wiederholen."

def art5_2_dsgvo : Zitat := zitat "32022R1925" "Art. 5 Abs. 2"
  "Dieser Absatz berührt nicht die Möglichkeit des Torwächters, sich gegebenenfalls auf Artikel 6 \
  Absatz 1 Buchstaben c, d und e der Verordnung (EU) 2016/679 zu berufen."

/-- Die in Art. 5 Abs. 2 Unterabs. 1 Buchst. a bis d erfassten Handlungen. -/
inductive Datenhandlung where
  /-- Buchst. a: Verarbeitung von Daten aus Diensten Dritter für Online-Werbung -/
  | werbungMitDrittdaten
  /-- Buchst. b: Zusammenführung -/
  | zusammenfuehrung
  /-- Buchst. c: Weiterverwendung in getrennt bereitgestellten Diensten -/
  | weiterverwendung
  /-- Buchst. d: Anmeldung in anderen Diensten zur Zusammenführung -/
  | anmeldungAndererDienst
deriving DecidableEq, Repr

/-- Die Rechtsgrundlage, auf die sich der Torwächter stützt (Art. 6 Abs. 1 Buchst. a bis f
    DSGVO). Ob sie im Einzelfall trägt, prüft das Modell nicht. -/
inductive Rechtsgrundlage where
  /-- Buchst. a: Einwilligung (wirksam nach Art. 4 Nr. 11 und Art. 7 DSGVO) -/
  | einwilligung
  /-- Buchst. b: Vertragserfüllung -/
  | vertrag
  /-- Buchst. c: rechtliche Verpflichtung -/
  | rechtlicheVerpflichtung
  /-- Buchst. d: lebenswichtige Interessen -/
  | lebenswichtigeInteressen
  /-- Buchst. e: öffentliche Aufgabe -/
  | oeffentlicheAufgabe
  /-- Buchst. f: berechtigte Interessen -/
  | berechtigteInteressen
deriving DecidableEq, Repr

/-- Untersagt Art. 5 Abs. 2 die Handlung `h`? Die Ausnahme gilt für alle vier Handlungen gleich:
    Einwilligung mit spezifischer Wahl hebt das Verbot auf (`nein`); bei Art. 6 Abs. 1
    Buchst. c bis e DSGVO bleibt die Berufung darauf unberührt, ob sie trägt, entscheidet die DSGVO
    (`offen`); Vertrag oder berechtigte Interessen helfen nicht (`ja`). -/
def art5_2_untersagt (_h : Datenhandlung) (spezifischeWahl : Bool) : Rechtsgrundlage → Ergebnis
  | .einwilligung => if spezifischeWahl then .nein else .ja
  | .rechtlicheVerpflichtung | .lebenswichtigeInteressen | .oeffentlicheAufgabe => .offen
  | .vertrag | .berechtigteInteressen => .ja

theorem einwilligung_mit_wahl (h : Datenhandlung) :
    art5_2_untersagt h true .einwilligung = .nein := rfl

/-- Eine Einwilligung ohne spezifische Wahl (etwa nur „alles oder nichts“) genügt nicht. -/
theorem einwilligung_ohne_wahl (h : Datenhandlung) :
    art5_2_untersagt h false .einwilligung = .ja := rfl

/-- Berechtigte Interessen (Art. 6 Abs. 1 Buchst. f DSGVO) tragen die Zusammenführung nicht. -/
theorem berechtigte_interessen_genuegen_nicht (h : Datenhandlung) (w : Bool) :
    art5_2_untersagt h w .berechtigteInteressen = .ja := rfl

theorem vertrag_genuegt_nicht (h : Datenhandlung) (w : Bool) :
    art5_2_untersagt h w .vertrag = .ja := rfl

theorem rechtliche_verpflichtung_offen (h : Datenhandlung) (w : Bool) :
    art5_2_untersagt h w .rechtlicheVerpflichtung = .offen := rfl

/-- `nein` nur mit Einwilligung und spezifischer Wahl. -/
theorem art5_2_nein_iff (h : Datenhandlung) (w : Bool) (g : Rechtsgrundlage) :
    art5_2_untersagt h w g = .nein ↔ g = .einwilligung ∧ w = true := by
  cases g <;> cases w <;> simp [art5_2_untersagt]

/-- Art. 5 Abs. 2 Unterabs. 2: Ist ein weiteres Ersuchen zulässig? `wiederholungen` zählt die
    Wiederholungen im maßgeblichen Jahr nach Verweigerung oder Widerruf, das geplante Ersuchen
    eingeschlossen. -/
def erneutesErsuchenZulaessig (wiederholungen : Nat) : Bool := wiederholungen ≤ 1

theorem eine_wiederholung_zulaessig : erneutesErsuchenZulaessig 1 = true := rfl
theorem zwei_wiederholungen_unzulaessig : erneutesErsuchenZulaessig 2 = false := rfl

/-! ## Art. 5 Abs. 3: Paritätsklauseln -/

/-- Vertriebskanäle, für die eine Klausel abweichende Preise oder Bedingungen untersagt. -/
inductive Kanal where
  /-- Online-Vermittlungsdienste Dritter -/
  | vermittlungDritter
  /-- eigene direkte Online-Vertriebskanäle des gewerblichen Nutzers -/
  | eigenerOnlineVertrieb
  /-- Vertrieb außerhalb des Internets -/
  | offline
deriving DecidableEq, Repr

/-- Verbietet Art. 5 Abs. 3 eine Klausel, die abweichende Preise oder Bedingungen auf den
    Kanälen `kanaele` untersagt? Betrifft sie einen Online-Kanal, ja. Betrifft sie nur den
    Offline-Vertrieb, erfasst Art. 5 Abs. 3 sie nicht; ob anderes Recht (etwa Art. 102 AEUV) sie
    verbietet, ist offen. Ohne betroffenen Kanal liegt keine Behinderung vor. -/
def art5_3_verboten (kanaele : List Kanal) : Ergebnis :=
  if kanaele.any (· != .offline) then .ja
  else if kanaele.isEmpty then .nein
  else .offen

/-- Weite Paritätsklausel (auch gegenüber anderen Plattformen): verboten. -/
theorem weite_klausel : art5_3_verboten [.vermittlungDritter, .eigenerOnlineVertrieb] = .ja := rfl

/-- Enge Paritätsklausel (nur eigener Online-Shop): ebenfalls verboten. -/
theorem enge_klausel : art5_3_verboten [.eigenerOnlineVertrieb] = .ja := rfl

/-- Nur Ladengeschäft: Art. 5 Abs. 3 entscheidet nicht. -/
theorem nur_offline : art5_3_verboten [.offline] = .offen := rfl

theorem keine_klausel : art5_3_verboten [] = .nein := rfl

/-! ## Art. 6 Abs. 3: Deinstallation, Standardeinstellungen, Auswahlbildschirm -/

def art6_3_ausnahme : Zitat := zitat "32022R1925" "Art. 6 Abs. 3"
  "dies gilt unbeschadet der Möglichkeit des Torwächters, die Deinstallation von \
  Software-Anwendungen zu beschränken, die für das Funktionieren des Betriebssystems oder des \
  Geräts unabdingbar sind und die aus technischen Gründen nicht von Dritten eigenständig \
  angeboten werden können."

def art6_3_voreinstellungen : Zitat := zitat "32022R1925" "Art. 6 Abs. 3"
  "Der Torwächter gestattet es Endnutzern und ermöglicht es ihnen technisch, \
  Standardeinstellungen des Betriebssystems, virtuellen Assistenten und Webbrowsers des \
  Torwächters, die Endnutzer zu vom Torwächter angebotenen Produkten oder Dienstleistungen leiten \
  oder lenken, auf einfache Weise zu ändern."

def art6_3_auswahl : Zitat := zitat "32022R1925" "Art. 6 Abs. 3"
  "Dazu gehört, dass Endnutzer bei der ersten Nutzung einer Online-Suchmaschine, eines virtuellen \
  Assistenten oder eines Webbrowsers des Torwächters, die bzw. der im Benennungsbeschluss nach \
  Artikel 3 Absatz 9 aufgeführt sind, aufgefordert werden"

/-- Eine Software-Anwendung auf dem Betriebssystem des Torwächters. Beide Merkmale sind
    technische Wertungen und werden übergeben. -/
structure Anwendung where
  /-- für das Funktionieren des Betriebssystems oder des Geräts unabdingbar -/
  unabdingbar : Bool
  /-- kann aus technischen Gründen eigenständig von Dritten angeboten werden -/
  vonDrittenAnbietbar : Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 3 Unterabs. 1: Darf der Torwächter die Deinstallation beschränken? Nur wenn die
    Anwendung unabdingbar ist *und* nicht von Dritten eigenständig angeboten werden kann. -/
def deinstallationBeschraenkbar (a : Anwendung) : Ergebnis :=
  if a.unabdingbar && !a.vonDrittenAnbietbar then .ja else .nein

/-- Vorinstallierte Wetter-App (erfundenes Beispiel): weder unabdingbar noch drittexklusiv. -/
theorem wetter_app : deinstallationBeschraenkbar ⟨false, true⟩ = .nein := rfl

/-- Systemeinstellungen (erfundenes Beispiel): unabdingbar und nicht von Dritten anbietbar. -/
theorem systemeinstellungen : deinstallationBeschraenkbar ⟨true, false⟩ = .ja := rfl

/-- Unabdingbar, aber von Dritten anbietbar (etwa ein Webbrowser in dieser Annahme): keine
    Beschränkung. -/
theorem unabdingbar_aber_anbietbar : deinstallationBeschraenkbar ⟨true, true⟩ = .nein := rfl

/-- Beide Voraussetzungen sind nötig. -/
theorem beschraenkbar_iff (a : Anwendung) :
    deinstallationBeschraenkbar a = .ja ↔ a.unabdingbar = true ∧ a.vonDrittenAnbietbar = false := by
  cases a with
  | mk u d => cases u <;> cases d <;> simp [deinstallationBeschraenkbar]

/-- Art. 6 Abs. 3 Unterabs. 2 Satz 1: Dienste, deren Standardeinstellungen änderbar sein müssen. -/
def standardeinstellungAenderbar (d : Plattformdienst) : Bool :=
  [.betriebssystem, .virtuellerAssistent, .webbrowser].contains d

/-- Art. 6 Abs. 3 Unterabs. 2 Satz 2: Ist bei der ersten Nutzung ein Auswahlbildschirm zu zeigen?
    Nur für Online-Suchmaschine, virtuellen Assistenten und Webbrowser, die im
    Benennungsbeschluss aufgeführt sind. -/
def auswahlbildschirm (d : Plattformdienst) (aufgefuehrt ersteNutzung : Bool) : Bool :=
  aufgefuehrt && ersteNutzung &&
    [.onlineSuchmaschine, .virtuellerAssistent, .webbrowser].contains d

theorem auswahl_browser : auswahlbildschirm .webbrowser true true = true := rfl
theorem auswahl_suchmaschine : auswahlbildschirm .onlineSuchmaschine true true = true := rfl
theorem keine_auswahl_soziales_netzwerk : auswahlbildschirm .sozialesNetzwerk true true = false :=
  rfl
theorem keine_auswahl_nicht_aufgefuehrt : auswahlbildschirm .webbrowser false true = false := rfl
theorem keine_auswahl_spaetere_nutzung : auswahlbildschirm .webbrowser true false = false := rfl

/-- Die Suchmaschine hat einen Auswahlbildschirm, aber keine nach Satz 1 änderbare
    Standardeinstellung; beim Betriebssystem ist es umgekehrt. -/
theorem suchmaschine_und_betriebssystem :
    standardeinstellungAenderbar .onlineSuchmaschine = false ∧
    standardeinstellungAenderbar .betriebssystem = true ∧
    auswahlbildschirm .betriebssystem true true = false := ⟨rfl, rfl, rfl⟩

/-! ## Art. 7 Abs. 2, 5 und 6: Interoperabilität von Messengern -/

def art7_2_a : Zitat := zitat "32022R1925" "Art. 7 Abs. 2 Buchst. a"
  "im Anschluss an die Aufführung im Benennungsbeschluss nach Artikel 3 Absatz 9:"

def art7_2_b : Zitat := zitat "32022R1925" "Art. 7 Abs. 2 Buchst. b"
  "innerhalb von zwei Jahren nach der Benennung:"

def art7_2_c : Zitat := zitat "32022R1925" "Art. 7 Abs. 2 Buchst. c"
  "innerhalb von vier Jahren nach der Benennung:"

def art7_5 : Zitat := zitat "32022R1925" "Art. 7 Abs. 5"
  "Der Torwächter kommt jedem zumutbaren Antrag auf Interoperabilität innerhalb von drei Monaten \
  nach Eingang des Antrags nach, indem er die beantragten grundlegenden Funktionen bereitstellt."

def art7_6 : Zitat := zitat "32022R1925" "Art. 7 Abs. 6"
  "Die Kommission kann die Fristen für die Einhaltung der Verpflichtungen nach Absatz 2 oder 5 auf \
  begründeten Antrag des Torwächters ausnahmsweise verlängern"

/-- Die grundlegenden Funktionen nach Art. 7 Abs. 2. -/
inductive Grundfunktion where
  /-- Buchst. a Ziff. i -/
  | textEinzeln
  /-- Buchst. a Ziff. ii -/
  | dateienEinzeln
  /-- Buchst. b Ziff. i -/
  | textGruppe
  /-- Buchst. b Ziff. ii -/
  | dateienGruppe
  /-- Buchst. c Ziff. i -/
  | sprachanrufEinzeln
  /-- Buchst. c Ziff. ii -/
  | videoanrufEinzeln
  /-- Buchst. c Ziff. iii -/
  | sprachanrufGruppe
  /-- Buchst. c Ziff. iv -/
  | videoanrufGruppe
deriving DecidableEq, Repr

namespace Grundfunktion

def alle : List Grundfunktion :=
  [textEinzeln, dateienEinzeln, textGruppe, dateienGruppe,
   sprachanrufEinzeln, videoanrufEinzeln, sprachanrufGruppe, videoanrufGruppe]

theorem alle_laenge : alle.length = 8 := rfl

/-- Buchstabe in Art. 7 Abs. 2. -/
def buchstabe : Grundfunktion → Char
  | textEinzeln | dateienEinzeln => 'a'
  | textGruppe | dateienGruppe => 'b'
  | _ => 'c'

end Grundfunktion

/-- Lesarten zu Art. 7 Abs. 2 Buchst. a (siehe Dateikopf). -/
inductive LesartArt7a where
  /-- sofort mit der Aufführung -/
  | sofort
  /-- mit Ablauf der Sechs-Monats-Frist des Art. 3 Abs. 10 -/
  | nachArt3Abs10
deriving DecidableEq, Repr

/-- Frist in Monaten seit der Benennung, nach deren Ablauf die Funktion bereitzustellen ist;
    `verlaengerung` ist eine Fristverlängerung durch die Kommission nach Abs. 6. -/
def frist (l : LesartArt7a) (verlaengerung : Nat) (f : Grundfunktion) : Nat :=
  verlaengerung + match f.buchstabe with
    | 'a' => (match l with | .sofort => 0 | .nachArt3Abs10 => 6)
    | 'b' => 24
    | _ => 48

/-- Muss die Funktion `f` nach der seit der Benennung verstrichenen Zeit `v` bereits
    interoperabel sein (vorausgesetzt, der Torwächter stellt sie eigenen Endnutzern bereit)? -/
def interoperabilitaetFaellig (l : LesartArt7a) (verlaengerung : Nat) (f : Grundfunktion)
    (v : Verstrichen) : Bool :=
  !(v.innerhalb (frist l verlaengerung f))

theorem gruppentext_nach_zwei_jahren_genau :
    interoperabilitaetFaellig .sofort 0 .textGruppe ⟨24, 0⟩ = false := rfl
theorem gruppentext_zwei_jahre_und_ein_tag :
    interoperabilitaetFaellig .sofort 0 .textGruppe ⟨24, 1⟩ = true := rfl
theorem videoanruf_nach_drei_jahren :
    interoperabilitaetFaellig .sofort 0 .videoanrufEinzeln ⟨36, 0⟩ = false := rfl
theorem videoanruf_vier_jahre_genau :
    interoperabilitaetFaellig .sofort 0 .videoanrufEinzeln ⟨48, 0⟩ = false := rfl
theorem videoanruf_vier_jahre_ein_tag :
    interoperabilitaetFaellig .sofort 0 .videoanrufEinzeln ⟨48, 1⟩ = true := rfl
theorem videoanruf_nach_vier_jahren_und_einem_monat :
    interoperabilitaetFaellig .sofort 0 .videoanrufEinzeln ⟨49, 0⟩ = true := rfl

/-- Die Lesarten zu Buchst. a unterscheiden sich nach drei Monaten. -/
theorem lesarten_art7a :
    interoperabilitaetFaellig .sofort 0 .textEinzeln ⟨3, 0⟩ = true ∧
    interoperabilitaetFaellig .nachArt3Abs10 0 .textEinzeln ⟨3, 0⟩ = false := ⟨rfl, rfl⟩

/-- Eine Verlängerung nach Abs. 6 verschiebt die Fälligkeit. -/
theorem verlaengerung_wirkt :
    interoperabilitaetFaellig .sofort 6 .textGruppe ⟨25, 0⟩ = false := rfl

/-- Staffelung: Ist eine Funktion mit längerer Frist fällig, ist es jede mit kürzerer Frist auch. -/
theorem staffelung (l : LesartArt7a) (n : Nat) (f g : Grundfunktion) (v : Verstrichen)
    (hfg : frist l n g ≤ frist l n f) (hf : interoperabilitaetFaellig l n f v = true) :
    interoperabilitaetFaellig l n g v = true := by
  simp only [interoperabilitaetFaellig, Bool.not_eq_true'] at *
  cases hg : v.innerhalb (frist l n g) with
  | false => rfl
  | true => rw [Verstrichen.innerhalb_mono hfg hg] at hf; cases hf

/-- Die Frist für Buchst. c ist in beiden Lesarten die längste. -/
theorem c_spaetestens (l : LesartArt7a) (n : Nat) (f : Grundfunktion) :
    frist l n f ≤ frist l n .videoanrufGruppe := by
  cases l <;> cases f <;> simp [frist, Grundfunktion.buchstabe]

/-- Art. 7 Abs. 5: Hat der Torwächter die Antragsfrist versäumt? Ob der Antrag zumutbar ist, wird
    übergeben; `bereitgestelltNach` ist die Zeit vom Eingang des Antrags bis zur Bereitstellung
    (oder bis heute, wenn noch nicht bereitgestellt). -/
def antragsfristVersaeumt (zumutbar : Bool) (verlaengerung : Nat) (bereitgestelltNach : Verstrichen) :
    Ergebnis :=
  if !zumutbar then .nein
  else if bereitgestelltNach.innerhalb (3 + verlaengerung) then .nein
  else .ja

theorem antrag_genau_drei_monate : antragsfristVersaeumt true 0 ⟨3, 0⟩ = .nein := rfl
theorem antrag_drei_monate_ein_tag : antragsfristVersaeumt true 0 ⟨3, 1⟩ = .ja := rfl
theorem antrag_unzumutbar : antragsfristVersaeumt false 0 ⟨12, 0⟩ = .nein := rfl
theorem antrag_verlaengert : antragsfristVersaeumt true 2 ⟨4, 0⟩ = .nein := rfl

end EuLawLean.DMA
