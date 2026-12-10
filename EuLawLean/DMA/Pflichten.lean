import EuLawLean.DMA.Benennung

/-!
# Pflichtenkatalog der Torwächter (Art. 5 bis 7, Art. 8 Abs. 2, Art. 17 Abs. 4 DMA)

Fassung: Amtsblattfassung, ABl. L 265 vom 12. 10. 2022 (`32022R1925`), bis 10. 12. 2026 nicht
geändert; Einzelheiten zu Berichtigungen in `EuLawLean.DMA.Grundbegriffe`. Art. 5 Abs. 4 ist
durch ABl. L 116 vom 4. 5. 2023 berichtigt („Möglichkeit n,“ statt „Möglichkeit,“); das Zitat
unten beginnt nach der berichtigten Stelle.

Modelliert:
* Art. 5 Abs. 2 bis 10, Art. 6 Abs. 2 bis 13 und Art. 7 als Katalog von 22 Pflichten, jeweils
  mit Artikel, Absatz und wörtlichem Zitat.
* Dienstarten, an die der Wortlaut einer Pflicht ausdrücklich anknüpft (z. B. Art. 6 Abs. 3:
  Betriebssystem, virtueller Assistent, Webbrowser, Online-Suchmaschine; Art. 7:
  nummernunabhängige interpersonelle Kommunikationsdienste).
* Art. 5 Abs. 1, Art. 6 Abs. 1 mit Art. 3 Abs. 10: Die Pflichten gelten für die im
  Benennungsbeschluss aufgeführten Dienste und sind sechs Monate nach der Aufführung zu erfüllen.
* Art. 8 Abs. 2 Unterabs. 2 und 3: Durchführungsrechtsakte zur Konkretisierung betreffen
  Art. 6 und 7, im Umgehungsverfahren nach Art. 13 auch Art. 5.
* Art. 17 Abs. 4: Für Torwächter, die eine gefestigte Position erst absehbar erlangen werden,
  können nur Art. 5 Abs. 3 bis 6 und Art. 6 Abs. 4, 7, 9, 10 und 13 für anwendbar erklärt werden.

Einzelne Pflichten als Regeln mit Beispielen stehen in `EuLawLean.DMA.Einzelpflichten`.

Nicht modelliert: Inhalt und Reichweite der übrigen Pflichten, die Ausnahmen zum Schutz der
Integrität und Sicherheit (Art. 6 Abs. 4 Unterabs. 2 und 3, Abs. 7 Unterabs. 2, Art. 7 Abs. 9),
Aussetzung und Befreiung (Art. 9, 10), Aktualisierung der Pflichten (Art. 12),
Umgehungsverbot (Art. 13) im Einzelnen. Die Zuordnung zu Dienstarten erfasst nur ausdrückliche
Nennungen im Wortlaut; Pflichten ohne Nennung gelten für alle aufgeführten Dienste, soweit sie
sachlich passen, was das Modell nicht beurteilt.
-/

namespace EuLawLean.DMA

open EuLawLean

def art5_1 : Zitat := zitat "32022R1925" "Art. 5 Abs. 1"
  "Der Torwächter hält alle Verpflichtungen nach diesem Artikel in Bezug auf jeden seiner \
  zentralen Plattformdienste ein, die im Benennungsbeschluss nach Artikel 3 Absatz 9 aufgeführt \
  sind."

def art6_1 : Zitat := zitat "32022R1925" "Art. 6 Abs. 1"
  "Der Torwächter hält alle Verpflichtungen nach diesem Artikel in Bezug auf jeden seiner \
  zentralen Plattformdienste ein, die im Benennungsbeschluss nach Artikel 3 Absatz 9 aufgeführt \
  sind."

def art8_2_2 : Zitat := zitat "32022R1925" "Art. 8 Abs. 2"
  "Die Kommission kann Durchführungsrechtsakte erlassen, in denen die Maßnahmen festgelegt werden, \
  die der betreffende Torwächter zu ergreifen hat, um den Verpflichtungen aus Artikel 6 und 7 \
  wirksam nachzukommen."

def art8_2_3 : Zitat := zitat "32022R1925" "Art. 8 Abs. 2"
  "Leitet die Kommission von Amts wegen ein Verfahren wegen Umgehung nach Artikel 13 ein, so können \
  diese Maßnahmen die Verpflichtungen aus den Artikeln 5, 6 und 7 betreffen."

def art17_4 : Zitat := zitat "32022R1925" "Art. 17 Abs. 4"
  "so kann sie lediglich eine oder mehrere der Verpflichtungen des Artikels 5 Absätze 3 bis 6 und \
  des Artikels 6 Absätze 4, 7, 9, 10 und 13, die im Benennungsbeschluss aufgeführt werden, für \
  diesen Torwächter für anwendbar erklären."

/-! ## Katalog -/

/-- Die Pflichten der Art. 5 bis 7 (Kurzbezeichnungen). -/
inductive Pflicht where
  /-- Art. 5 Abs. 2: keine Werbenutzung, Zusammenführung, Weiterverwendung oder Anmeldung ohne
      Einwilligung -/
  | datenZusammenfuehrung
  /-- Art. 5 Abs. 3: keine Preisparitätsklauseln -/
  | paritaetsklauseln
  /-- Art. 5 Abs. 4: Kommunikation und Vertragsschluss außerhalb der Plattform -/
  | angeboteAusserhalb
  /-- Art. 5 Abs. 5: Zugriff auf anderweitig erworbene Inhalte über Apps -/
  | zugriffUeberApp
  /-- Art. 5 Abs. 6: keine Behinderung von Beschwerden bei Behörden -/
  | beschwerdeBehoerden
  /-- Art. 5 Abs. 7: kein Zwang zu Identifizierungs-, Browser-Engine- oder Zahlungsdiensten -/
  | keinZwangNebendienste
  /-- Art. 5 Abs. 8: kein Zwang zu weiteren zentralen Plattformdiensten -/
  | keinZwangPlattformdienste
  /-- Art. 5 Abs. 9: Auskunft an Werbetreibende -/
  | auskunftWerbetreibende
  /-- Art. 5 Abs. 10: Auskunft an Herausgeber -/
  | auskunftHerausgeber
  /-- Art. 6 Abs. 2: keine Nutzung nicht öffentlicher Daten gewerblicher Nutzer -/
  | keineNutzungGeschaeftsdaten
  /-- Art. 6 Abs. 3: Deinstallation, Standardeinstellungen, Auswahlbildschirm -/
  | deinstallationVoreinstellungen
  /-- Art. 6 Abs. 4: Apps und App-Stores Dritter -/
  | appsDritter
  /-- Art. 6 Abs. 5: keine Selbstbevorzugung beim Ranking -/
  | keineSelbstbevorzugung
  /-- Art. 6 Abs. 6: Wechselfreiheit -/
  | wechselfreiheit
  /-- Art. 6 Abs. 7: Interoperabilität mit Betriebssystem- und Hardwarefunktionen -/
  | interoperabilitaetFunktionen
  /-- Art. 6 Abs. 8: Zugang zu Instrumenten der Leistungsmessung -/
  | werbemessung
  /-- Art. 6 Abs. 9: Datenübertragbarkeit für Endnutzer -/
  | datenuebertragbarkeit
  /-- Art. 6 Abs. 10: Datenzugang für gewerbliche Nutzer -/
  | datenzugangGewerblich
  /-- Art. 6 Abs. 11: Zugang zu Suchdaten für andere Suchmaschinen -/
  | suchdaten
  /-- Art. 6 Abs. 12: faire Zugangsbedingungen für App-Stores, Suchmaschinen, soziale Netzwerke -/
  | zugangsbedingungen
  /-- Art. 6 Abs. 13: verhältnismäßige Kündigungsbedingungen -/
  | kuendigung
  /-- Art. 7: Interoperabilität nummernunabhängiger interpersoneller Kommunikationsdienste -/
  | messengerInteroperabilitaet
deriving DecidableEq, Repr

namespace Pflicht

def alle : List Pflicht :=
  [datenZusammenfuehrung, paritaetsklauseln, angeboteAusserhalb, zugriffUeberApp,
   beschwerdeBehoerden, keinZwangNebendienste, keinZwangPlattformdienste,
   auskunftWerbetreibende, auskunftHerausgeber,
   keineNutzungGeschaeftsdaten, deinstallationVoreinstellungen, appsDritter,
   keineSelbstbevorzugung, wechselfreiheit, interoperabilitaetFunktionen, werbemessung,
   datenuebertragbarkeit, datenzugangGewerblich, suchdaten, zugangsbedingungen, kuendigung,
   messengerInteroperabilitaet]

theorem alle_laenge : alle.length = 22 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (p : Pflicht) : p ∈ alle := by
  cases p <;> decide

/-- Artikel der Pflicht. -/
def artikel : Pflicht → Nat
  | datenZusammenfuehrung | paritaetsklauseln | angeboteAusserhalb | zugriffUeberApp
  | beschwerdeBehoerden | keinZwangNebendienste | keinZwangPlattformdienste
  | auskunftWerbetreibende | auskunftHerausgeber => 5
  | messengerInteroperabilitaet => 7
  | _ => 6

/-- Absatz der Pflicht (bei Art. 7 der Grundtatbestand in Abs. 1). -/
def absatz : Pflicht → Nat
  | datenZusammenfuehrung => 2
  | paritaetsklauseln => 3
  | angeboteAusserhalb => 4
  | zugriffUeberApp => 5
  | beschwerdeBehoerden => 6
  | keinZwangNebendienste => 7
  | keinZwangPlattformdienste => 8
  | auskunftWerbetreibende => 9
  | auskunftHerausgeber => 10
  | keineNutzungGeschaeftsdaten => 2
  | deinstallationVoreinstellungen => 3
  | appsDritter => 4
  | keineSelbstbevorzugung => 5
  | wechselfreiheit => 6
  | interoperabilitaetFunktionen => 7
  | werbemessung => 8
  | datenuebertragbarkeit => 9
  | datenzugangGewerblich => 10
  | suchdaten => 11
  | zugangsbedingungen => 12
  | kuendigung => 13
  | messengerInteroperabilitaet => 1

/-- Artikel und Absatz bestimmen die Pflicht eindeutig. -/
theorem fundstellen_eindeutig : (alle.map fun p => (p.artikel, p.absatz)).Nodup := by decide

theorem neun_in_art5 : (alle.filter (·.artikel == 5)).length = 9 := rfl
theorem zwoelf_in_art6 : (alle.filter (·.artikel == 6)).length = 12 := rfl
theorem eine_in_art7 : (alle.filter (·.artikel == 7)).length = 1 := rfl

/-- Art. 5 umfasst die Absätze 2 bis 10, Art. 6 die Absätze 2 bis 13. -/
theorem absaetze_art5 :
    (alle.filter (·.artikel == 5)).map absatz = [2, 3, 4, 5, 6, 7, 8, 9, 10] := rfl
theorem absaetze_art6 :
    (alle.filter (·.artikel == 6)).map absatz = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13] := rfl

/-- Wörtliches Zitat zu jeder Pflicht. -/
def zitat : Pflicht → Zitat
  | datenZusammenfuehrung => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 2 Buchst. a"
      "personenbezogene Daten von Endnutzern, die Dienste Dritter nutzen, welche zentrale \
      Plattformdienste des Torwächters in Anspruch nehmen, nicht zum Zweck des Betriebs von \
      Online-Werbediensten verarbeiten,"
  | paritaetsklauseln => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 3"
      "Der Torwächter darf die gewerbliche Nutzer nicht daran hindern, Endnutzern dieselben \
      Produkte oder Dienstleistungen über Online-Vermittlungsdienste Dritter oder über ihre eigenen \
      direkten Online-Vertriebskanäle zu anderen Preisen oder Bedingungen anzubieten als über die \
      Online-Vermittlungsdienste des Torwächters."
  | angeboteAusserhalb => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 4"
      "Angebote gegenüber Endnutzern, die über seinen zentralen Plattformdienst oder über andere \
      Kanäle akquiriert wurden, kostenlos zu kommunizieren und zu bewerben"
  | zugriffUeberApp => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 5"
      "Der Torwächter gibt Endnutzern die Möglichkeit, über seine zentralen Plattformdienste durch \
      Nutzung der Software-Anwendung eines gewerblichen Nutzers auf Inhalte, Abonnements, \
      Funktionen oder andere Elemente zuzugreifen und diese zu nutzen"
  | beschwerdeBehoerden => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 6"
      "Der Torwächter darf gewerbliche Nutzer oder Endnutzer nicht direkt oder indirekt daran \
      hindern, einer zuständigen Behörde, einschließlich nationaler Gerichte, eine etwaige \
      Nichteinhaltung des einschlägigen Unionsrechts oder nationalen Rechts durch den Torwächter \
      im Zusammenhang mit den Praktiken des Torwächters mitzuteilen"
  | keinZwangNebendienste => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 7"
      "Der Torwächter darf von Endnutzern oder gewerblichen Nutzern nicht verlangen, dass sie einen \
      Identifizierungsdienst, eine Webbrowser-Engine oder einen Zahlungsdienst"
  | keinZwangPlattformdienste => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 8"
      "Der Torwächter darf von gewerblichen Nutzern oder Endnutzern nicht verlangen, dass sie \
      weitere zentrale Plattformdienste"
  | auskunftWerbetreibende => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 9"
      "Der Torwächter gibt jedem Werbetreibenden, für den er Online-Werbedienste erbringt"
  | auskunftHerausgeber => EuLawLean.zitat "32022R1925" "Art. 5 Abs. 10"
      "Der Torwächter gibt jedem Herausgeber, für den er Online-Werbedienste erbringt"
  | keineNutzungGeschaeftsdaten => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 2"
      "Der Torwächter darf im Wettbewerb mit gewerblichen Nutzern keine nicht öffentlich \
      zugänglichen Daten verwenden"
  | deinstallationVoreinstellungen => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 3"
      "Der Torwächter gestattet es Endnutzern und ermöglicht es ihnen technisch, \
      Software-Anwendungen auf dem Betriebssystem des Torwächters auf einfache Weise zu \
      deinstallieren"
  | appsDritter => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 4"
      "Der Torwächter gestattet es und ermöglicht es technisch, Software-Anwendungen Dritter und \
      von Dritten betriebene Geschäfte für Software-Anwendungen, die sein Betriebssystem nutzen \
      oder mit diesem interoperieren, zu installieren und effektiv zu nutzen"
  | keineSelbstbevorzugung => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 5"
      "Der Torwächter darf von ihm selbst angebotene Dienstleistungen und Produkte beim Ranking \
      sowie bei der damit verbundenen Indexierung und dem damit verbundenen Auffinden gegenüber \
      ähnlichen Dienstleistungen oder Produkten eines Dritten nicht bevorzugen."
  | wechselfreiheit => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 6"
      "Der Torwächter darf die Möglichkeiten der Endnutzer, zwischen verschiedenen \
      Software-Anwendungen und Diensten, auf die über die zentralen Plattformdienste des \
      Torwächters zugegriffen wird, zu wechseln oder solche zu abonnieren, weder technisch noch \
      anderweitig beschränken"
  | interoperabilitaetFunktionen => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 7"
      "Der Torwächter ermöglicht Diensteanbietern und Anbietern von Hardware kostenlos wirksame \
      Interoperabilität"
  | werbemessung => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 8"
      "Der Torwächter gewährt Werbetreibenden und Herausgebern sowie von Werbetreibenden und \
      Herausgebern beauftragten Dritten auf ihren Antrag hin kostenlos Zugang zu seinen \
      Instrumenten zur Leistungsmessung"
  | datenuebertragbarkeit => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 9"
      "Der Torwächter ermöglicht Endnutzern und von ihnen beauftragten Dritten auf ihren Antrag hin \
      kostenlos die effektive Übertragbarkeit der Daten"
  | datenzugangGewerblich => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 10"
      "Der Torwächter gewährt gewerblichen Nutzern und von einem gewerblichen Nutzer zugelassenen \
      Dritten auf ihren Antrag hin kostenlos einen effektiven, hochwertigen und permanenten \
      Echtzeitzugang zu aggregierten und nichtaggregierten Daten"
  | suchdaten => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 11"
      "Der Torwächter gewährt Drittunternehmen, die Online-Suchmaschinen bereitstellen, auf ihren \
      Antrag hin zu fairen, zumutbaren und diskriminierungsfreien Bedingungen Zugang zu Ranking-, \
      Anfrage-, Klick- und Ansichtsdaten"
  | zugangsbedingungen => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 12"
      "Der Torwächter wendet für den Zugang gewerblicher Nutzer zu seinen im Benennungsbeschluss \
      nach Artikel 3 Absatz 9 aufgeführten Geschäften für Software-Anwendungen, \
      Online-Suchmaschinen und Online-Diensten sozialer Netzwerke faire, zumutbare und \
      diskriminierungsfreie allgemeine Bedingungen an."
  | kuendigung => EuLawLean.zitat "32022R1925" "Art. 6 Abs. 13"
      "Die allgemeinen Bedingungen des Torwächters für die Kündigung eines zentralen \
      Plattformdienstes dürfen nicht unverhältnismäßig sein."
  | messengerInteroperabilitaet => EuLawLean.zitat "32022R1925" "Art. 7 Abs. 1"
      "so sorgt er für die Interoperabilität der grundlegenden Funktionen seiner \
      nummernunabhängigen interpersonellen Kommunikationsdienste mit den nummernunabhängigen \
      interpersonellen Kommunikationsdiensten anderer Anbieter"

/-- Dienstarten, an die der Wortlaut der Pflicht ausdrücklich anknüpft; `none`, wenn er keine
    Dienstart nennt. Geschäfte für Software-Anwendungen sind Online-Vermittlungsdienste
    (Art. 2 Nr. 14). -/
def dienstarten : Pflicht → Option (List Plattformdienst)
  | paritaetsklauseln => some [.onlineVermittlungsdienst]
  | auskunftWerbetreibende | auskunftHerausgeber => some [.onlineWerbedienst]
  | deinstallationVoreinstellungen =>
      some [.betriebssystem, .virtuellerAssistent, .webbrowser, .onlineSuchmaschine]
  | appsDritter => some [.betriebssystem]
  | interoperabilitaetFunktionen => some [.betriebssystem, .virtuellerAssistent]
  | suchdaten => some [.onlineSuchmaschine]
  | zugangsbedingungen => some [.onlineVermittlungsdienst, .onlineSuchmaschine, .sozialesNetzwerk]
  | messengerInteroperabilitaet => some [.nummernunabhaengigeKommunikation]
  | _ => none

theorem art7_nur_messenger :
    messengerInteroperabilitaet.dienstarten = some [.nummernunabhaengigeKommunikation] := rfl

/-- Art. 8 Abs. 2: Kann die Kommission die Pflicht durch Durchführungsrechtsakt konkretisieren?
    Für Art. 6 und 7 stets, für Art. 5 nur im Umgehungsverfahren nach Art. 13. -/
def konkretisierbar (umgehungsverfahren : Bool) (p : Pflicht) : Bool :=
  p.artikel != 5 || umgehungsverfahren

theorem art5_nicht_ohne_umgehung : konkretisierbar false paritaetsklauseln = false := rfl
theorem art5_im_umgehungsverfahren : konkretisierbar true paritaetsklauseln = true := rfl
theorem art6_stets (u : Bool) : konkretisierbar u keineSelbstbevorzugung = true := by
  cases u <;> rfl

/-- Art. 17 Abs. 4: Pflichten, die für einen Torwächter mit erst absehbar gefestigter Position
    für anwendbar erklärt werden können. -/
def fuerAbsehbareAnwendbar (p : Pflicht) : Bool :=
  (p.artikel == 5 && 3 ≤ p.absatz && p.absatz ≤ 6) ||
  (p.artikel == 6 && [4, 7, 9, 10, 13].contains p.absatz)

theorem neun_fuer_absehbare : (alle.filter fuerAbsehbareAnwendbar).length = 9 := rfl

theorem absehbare_liste :
    alle.filter fuerAbsehbareAnwendbar =
      [paritaetsklauseln, angeboteAusserhalb, zugriffUeberApp, beschwerdeBehoerden,
       appsDritter, interoperabilitaetFunktionen, datenuebertragbarkeit, datenzugangGewerblich,
       kuendigung] := rfl

theorem datenzusammenfuehrung_nicht_fuer_absehbare :
    fuerAbsehbareAnwendbar datenZusammenfuehrung = false := rfl

theorem art7_nicht_fuer_absehbare : fuerAbsehbareAnwendbar messengerInteroperabilitaet = false :=
  rfl

end Pflicht

/-! ## Geltung für einen Dienst (Art. 5 Abs. 1, Art. 6 Abs. 1, Art. 3 Abs. 10) -/

/-- Muss der Torwächter die Pflichten für einen Dienst bereits erfüllen? Der Dienst muss im
    Benennungsbeschluss aufgeführt sein, und die Sechs-Monats-Frist seit der Aufführung muss
    abgelaufen sein. -/
def pflichtenZuErfuellen (aufgefuehrt : Bool) (seitAufuehrung : Verstrichen) : Bool :=
  aufgefuehrt && erfuellungsfristAbgelaufen seitAufuehrung

theorem nicht_aufgefuehrt (v : Verstrichen) : pflichtenZuErfuellen false v = false := rfl
theorem aufgefuehrt_sechs_monate_ein_tag : pflichtenZuErfuellen true ⟨6, 1⟩ = true := rfl
theorem aufgefuehrt_nach_sieben_monaten : pflichtenZuErfuellen true ⟨7, 0⟩ = true := rfl
theorem aufgefuehrt_genau_sechs_monate : pflichtenZuErfuellen true ⟨6, 0⟩ = false := rfl

end EuLawLean.DMA
