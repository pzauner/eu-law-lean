import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# DSGVO: Geltung, Modalitäten, Fristen und Auskunftsrecht (Art. 2, 3, 12, 15, 99 VO (EU) 2016/679)

Fassung: Amtsblatt der Europäischen Union L 119/1 vom 4. 5. 2016 (`32016R0679`).

Modelliert:
* Art. 99 Abs. 2: Zeitlicher Anwendungsbeginn ab dem 25. Mai 2018 (`20180525`).
* Art. 2 Abs. 1, 2 und 3: Sachlicher Anwendungsbereich (ganz oder teilweise automatisierte
  Verarbeitung sowie nichtautomatisierte Verarbeitung in oder für ein Dateisystem) und gesetzliche
  Ausnahmen, insbesondere die Haushaltsausnahme nach Art. 2 Abs. 2 Buchst. c (natürliche Personen
  zur Ausübung ausschließlich persönlicher oder familiärer Tätigkeiten) sowie Ausnahmen nach
  Buchst. a, b, d und Abs. 3 (Unionsorgane).
* Art. 3 Abs. 1, 2 und 3: Räumlicher Anwendungsbereich — Niederlassungsprinzip (Abs. 1,
  unabhängig vom Verarbeitungsort), Marktortprinzip (Abs. 2 Buchst. a: Anbieten von Waren oder
  Dienstleistungen in der Union unabhängig von einer Zahlungspflicht; Buchst. b: Beobachtung des
  Verhaltens betroffener Personen in der Union) und Geltung aufgrund Völkerrechts (Abs. 3).
* Art. 12 Abs. 3 und 4: Antwortfrist für Anträge nach Art. 15 bis 22 („unverzüglich, in jedem Fall
  aber innerhalb eines Monats“), Fristverlängerung um höchstens zwei weitere Monate (insgesamt
  maximal drei Monate) bei Erforderlichkeit wegen Komplexität und Anzahl der Anträge samt
  zwingender Unterrichtung mit Gründen innerhalb eines Monats sowie Unterrichtungspflicht bei
  Untätigbleiben innerhalb eines Monats (Abs. 4).
* Art. 12 Abs. 5: Grundsatz der Unentgeltlichkeit für Art. 13, 14, 15 bis 22 und 34; Ausnahme
  (angemessenes Entgelt auf Grundlage der Verwaltungskosten oder Weigerung tätig zu werden) nur bei
  offenkundig unbegründetem oder exzessivem Antrag und Nachweis durch den Verantwortlichen
  (Beweislast beim Verantwortlichen).
* Art. 15 Abs. 1, 3 und 4: Auskunftsrecht (Bestätigung und Auskunft), Anspruch auf kostenlose
  erste Kopie der verarbeiteten personenbezogenen Daten, angemessenes Entgelt auf Grundlage der
  Verwaltungskosten nur für weitere Kopien, gängiges elektronisches Format bei elektronischem
  Antrag sowie Schranke der Rechte und Freiheiten anderer Personen (Abs. 4).

Lesarten:
* Art. 15 Abs. 4: Die modellierte Amtsblattfassung ABl. L 119/1 vom 4. 5. 2016 verweist wörtlich
  auf „das Recht auf Erhalt einer Kopie gemäß Absatz 1b“ (Redaktionsversehen aus dem
  Gesetzgebungsverfahren; durch Berichtigung ABl. L 127/2 vom 23. 5. 2018 auf „Absatz 3“
  korrigiert). `Lesart15Abs4.absatz3` bezieht die Schranke sachgerecht auf das Kopierecht nach
  Art. 15 Abs. 3; `Lesart15Abs4.wortlautAmtsblatt` dokumentiert die wörtlich ins Leere gehende
  Verweisung der Ursprungsfassung.
* Art. 12 Abs. 3 „unverzüglich“: Auch innerhalb der Höchstfrist von einem Monat (bzw. drei Monaten
  bei wirksamer Verlängerung) ist die Frage, ob „unverzüglich“ gehandelt wurde, eine
  Einzelfallwertung; das Modell liefert insoweit ehrlich `.offen`, sofern die Unverzüglichkeit
  nicht gesondert als Parameter geklärt ist.

Nicht modelliert:
* Tagesgenaue Kalenderfristberechnung nach der VO (EWG, Euratom) Nr. 1182/71 (das Fristmodell
  rechnet vereinfacht mit verstrichenen vollen Monaten als Schwellenvergleich).
* Identitätsprüfung bei begründeten Zweifeln (Art. 12 Abs. 6) und Verarbeitung ohne
  Identifizierungsmöglichkeit (Art. 11 Abs. 2 i. V. m. Art. 12 Abs. 2 Satz 2).
* Formanforderungen nach Art. 12 Abs. 1 (klare und einfache Sprache) und Bildsymbole (Art. 12
  Abs. 7 und 8).
* Einzelne Kataloginhalte nach Art. 15 Abs. 1 Buchst. a bis h, Drittlandsgarantien nach Art. 15
  Abs. 2 sowie mitgliedstaatliche Beschränkungen nach Art. 23.
* Verhältnis zur Richtlinie 2000/31/EG (Art. 2 Abs. 4) und zur Richtlinie 2002/58/EG (Art. 95).
-/

namespace EuLawLean.DSGVO

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20180525` für den 25. Mai 2018). -/
abbrev DatumZahl := Nat

/-- Verordnung (EU) 2016/679 (Datenschutz-Grundverordnung). -/
def dsgvo : Rechtsakt where
  celex := "32016R0679"
  kurz := "DSGVO"
  titel := "Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung \
    personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG \
    (Datenschutz-Grundverordnung)"
  fassung := "Amtsblatt L 119/1 vom 4. 5. 2016"

/-! ## Zitate -/

def art99_2 : Zitat := zitat "32016R0679" "Art. 99 Abs. 2"
  "Sie gilt ab dem 25. Mai 2018."

def art2_1 : Zitat := zitat "32016R0679" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für die ganz oder teilweise automatisierte Verarbeitung personenbezogener \
  Daten sowie für die nichtautomatisierte Verarbeitung personenbezogener Daten, die in einem \
  Dateisystem gespeichert sind oder gespeichert werden sollen."

def art2_2_a : Zitat := zitat "32016R0679" "Art. 2 Abs. 2 Buchst. a"
  "im Rahmen einer Tätigkeit, die nicht in den Anwendungsbereich des Unionsrechts fällt,"

def art2_2_b : Zitat := zitat "32016R0679" "Art. 2 Abs. 2 Buchst. b"
  "durch die Mitgliedstaaten im Rahmen von Tätigkeiten, die in den Anwendungsbereich von Titel V \
  Kapitel 2 EUV fallen,"

def art2_2_c : Zitat := zitat "32016R0679" "Art. 2 Abs. 2 Buchst. c"
  "durch natürliche Personen zur Ausübung ausschließlich persönlicher oder familiärer Tätigkeiten,"

def art2_2_d : Zitat := zitat "32016R0679" "Art. 2 Abs. 2 Buchst. d"
  "durch die zuständigen Behörden zum Zwecke der Verhütung, Ermittlung, Aufdeckung oder Verfolgung \
  von Straftaten oder der Strafvollstreckung, einschließlich des Schutzes vor und der Abwehr von \
  Gefahren für die öffentliche Sicherheit."

def art2_3 : Zitat := zitat "32016R0679" "Art. 2 Abs. 3"
  "Für die Verarbeitung personenbezogener Daten durch die Organe, Einrichtungen, Ämter und Agenturen \
  der Union gilt die Verordnung (EG) Nr. 45/2001."

def art3_1 : Zitat := zitat "32016R0679" "Art. 3 Abs. 1"
  "Diese Verordnung findet Anwendung auf die Verarbeitung personenbezogener Daten, soweit diese im \
  Rahmen der Tätigkeiten einer Niederlassung eines Verantwortlichen oder eines Auftragsverarbeiters \
  in der Union erfolgt, unabhängig davon, ob die Verarbeitung in der Union stattfindet."

def art3_2 : Zitat := zitat "32016R0679" "Art. 3 Abs. 2"
  "Diese Verordnung findet Anwendung auf die Verarbeitung personenbezogener Daten von betroffenen \
  Personen, die sich in der Union befinden, durch einen nicht in der Union niedergelassenen \
  Verantwortlichen oder Auftragsverarbeiter, wenn die Datenverarbeitung im Zusammenhang damit steht"

def art3_2_a : Zitat := zitat "32016R0679" "Art. 3 Abs. 2 Buchst. a"
  "betroffenen Personen in der Union Waren oder Dienstleistungen anzubieten, unabhängig davon, ob \
  von diesen betroffenen Personen eine Zahlung zu leisten ist;"

def art3_2_b : Zitat := zitat "32016R0679" "Art. 3 Abs. 2 Buchst. b"
  "das Verhalten betroffener Personen zu beobachten, soweit ihr Verhalten in der Union erfolgt."

def art3_3 : Zitat := zitat "32016R0679" "Art. 3 Abs. 3"
  "Diese Verordnung findet Anwendung auf die Verarbeitung personenbezogener Daten durch einen nicht \
  in der Union niedergelassenen Verantwortlichen an einem Ort, der aufgrund Völkerrechts dem Recht \
  eines Mitgliedstaats unterliegt."

def art12_3 : Zitat := zitat "32016R0679" "Art. 12 Abs. 3"
  "Der Verantwortliche stellt der betroffenen Person Informationen über die auf Antrag gemäß den \
  Artikeln 15 bis 22 ergriffenen Maßnahmen unverzüglich, in jedem Fall aber innerhalb eines Monats \
  nach Eingang des Antrags zur Verfügung. Diese Frist kann um weitere zwei Monate verlängert \
  werden, wenn dies unter Berücksichtigung der Komplexität und der Anzahl von Anträgen erforderlich \
  ist. Der Verantwortliche unterrichtet die betroffene Person innerhalb eines Monats nach Eingang \
  des Antrags über eine Fristverlängerung, zusammen mit den Gründen für die Verzögerung."

def art12_4 : Zitat := zitat "32016R0679" "Art. 12 Abs. 4"
  "Wird der Verantwortliche auf den Antrag der betroffenen Person hin nicht tätig, so unterrichtet \
  er die betroffene Person ohne Verzögerung, spätestens aber innerhalb eines Monats nach Eingang \
  des Antrags über die Gründe hierfür und über die Möglichkeit, bei einer Aufsichtsbehörde \
  Beschwerde einzulegen oder einen gerichtlichen Rechtsbehelf einzulegen."

def art12_5 : Zitat := zitat "32016R0679" "Art. 12 Abs. 5"
  "Informationen gemäß den Artikeln 13 und 14 sowie alle Mitteilungen und Maßnahmen gemäß den \
  Artikeln 15 bis 22 und Artikel 34 werden unentgeltlich zur Verfügung gestellt. Bei offenkundig \
  unbegründeten oder — insbesondere im Fall von häufiger Wiederholung — exzessiven Anträgen einer \
  betroffenen Person kann der Verantwortliche entweder"

def art12_5_a : Zitat := zitat "32016R0679" "Art. 12 Abs. 5 Buchst. a"
  "ein angemessenes Entgelt verlangen, bei dem die Verwaltungskosten für die Unterrichtung oder die \
  Mitteilung oder die Durchführung der beantragten Maßnahme berücksichtigt werden, oder"

def art12_5_b : Zitat := zitat "32016R0679" "Art. 12 Abs. 5 Buchst. b"
  "sich weigern, aufgrund des Antrags tätig zu werden."

def art12_5_nachweis : Zitat := zitat "32016R0679" "Art. 12 Abs. 5"
  "Der Verantwortliche hat den Nachweis für den offenkundig unbegründeten oder exzessiven Charakter \
  des Antrags zu erbringen."

def art15_1 : Zitat := zitat "32016R0679" "Art. 15 Abs. 1"
  "Die betroffene Person hat das Recht, von dem Verantwortlichen eine Bestätigung darüber zu \
  verlangen, ob sie betreffende personenbezogene Daten verarbeitet werden; ist dies der Fall, so \
  hat sie ein Recht auf Auskunft über diese personenbezogenen Daten und auf folgende Informationen:"

def art15_3 : Zitat := zitat "32016R0679" "Art. 15 Abs. 3"
  "Der Verantwortliche stellt eine Kopie der personenbezogenen Daten, die Gegenstand der \
  Verarbeitung sind, zur Verfügung. Für alle weiteren Kopien, die die betroffene Person beantragt, \
  kann der Verantwortliche ein angemessenes Entgelt auf der Grundlage der Verwaltungskosten \
  verlangen. Stellt die betroffene Person den Antrag elektronisch, so sind die Informationen in \
  einem gängigen elektronischen Format zur Verfügung zu stellen, sofern sie nichts anderes angibt."

def art15_4 : Zitat := zitat "32016R0679" "Art. 15 Abs. 4"
  "Das Recht auf Erhalt einer Kopie gemäß Absatz 1b darf die Rechte und Freiheiten anderer Personen \
  nicht beeinträchtigen."

/-! ## Zeitlicher, sachlicher und räumlicher Anwendungsbereich (Art. 99 Abs. 2, Art. 2, Art. 3) -/

/-- Stichtag des Geltungsbeginns der DSGVO nach Art. 99 Abs. 2: 25. Mai 2018. -/
def geltungsbeginnDSGVO : DatumZahl := 20180525

/-- Art. 99 Abs. 2: Gilt die DSGVO am angegebenen Datum? -/
def zeitlichAnwendbar (datum : DatumZahl) : Bool :=
  datum ≥ geltungsbeginnDSGVO

/-- Art der Datenverarbeitung nach Art. 2 Abs. 1. -/
inductive Verarbeitungsart where
  /-- Ganz oder teilweise automatisierte Verarbeitung. -/
  | automatisiert
  /-- Nichtautomatisierte Verarbeitung in einem Dateisystem oder dafür bestimmt. -/
  | dateisystemNichtAutomatisiert
  /-- Nichtautomatisierte Verarbeitung ohne Dateisystembezug (nicht erfasst). -/
  | sonstigNichtAutomatisiert
deriving DecidableEq, Repr

/-- Sachlicher Anwendungsbereich nach Art. 2 Abs. 1 bis 3.
    Ausnahmetatbestände sind als `Option Bool` bzw. `Bool` abgebildet, um offene Wertungen
    (z. B. Abgrenzung der Haushaltsausnahme) ehrlich als `.offen` darzustellen. -/
structure SachlicherBereich where
  /-- Betrifft die Verarbeitung personenbezogene Daten einer natürlichen Person? -/
  personenbezogen : Bool
  verarbeitungsart : Verarbeitungsart
  /-- Art. 2 Abs. 2 Buchst. c: Natürliche Person, ausschließlich persönliche oder familiäre
      Tätigkeit (Haushaltsausnahme). -/
  haushaltsausnahme : Option Bool := some false
  /-- Art. 2 Abs. 2 Buchst. a, b, d oder Abs. 3 (außerhalb Unionsrecht, GASP, Strafverfolgung
      durch zuständige Behörden, Unionsorgane). -/
  sonstigeAusnahmeArt2 : Bool := false
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1 bis 3: Fällt die Verarbeitung in den sachlichen Anwendungsbereich der DSGVO? -/
def sachlichAnwendbar (s : SachlicherBereich) : Ergebnis :=
  if !s.personenbezogen || s.verarbeitungsart == .sonstigNichtAutomatisiert || s.sonstigeAusnahmeArt2
  then .nein
  else match s.haushaltsausnahme with
    | some true => .nein
    | none => .offen
    | some false => .ja

/-- Räumliche Anknüpfung nach Art. 3 Abs. 1 bis 3. -/
structure RaeumlicherBereich where
  /-- Art. 3 Abs. 1: Verarbeitung im Rahmen der Tätigkeiten einer Niederlassung des
      Verantwortlichen oder Auftragsverarbeiters in der Union (unabhängig vom Verarbeitungsort). -/
  niederlassungInUnion : Bool
  /-- Art. 3 Abs. 2: Betroffene Person befindet sich in der Union. -/
  betroffenePersonInUnion : Bool := false
  /-- Art. 3 Abs. 2 Buchst. a: Zusammenhang mit dem Angebot von Waren oder Dienstleistungen an
      betroffene Personen in der Union (unabhängig von Entgeltlichkeit). -/
  angebotInUnion : Bool := false
  /-- Art. 3 Abs. 2 Buchst. b: Zusammenhang mit der Beobachtung des Verhaltens betroffener
      Personen, soweit dieses Verhalten in der Union erfolgt. -/
  verhaltensbeobachtungInUnion : Bool := false
  /-- Art. 3 Abs. 3: Verarbeitung durch nicht in der Union niedergelassenen Verantwortlichen an
      einem Ort, der aufgrund Völkerrechts dem Recht eines Mitgliedstaats unterliegt. -/
  voelkerrechtMitgliedstaat : Bool := false
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 bis 3: Ist die DSGVO räumlich anwendbar? -/
def raeumlichAnwendbar (r : RaeumlicherBereich) : Bool :=
  r.niederlassungInUnion ||
  (r.betroffenePersonInUnion && (r.angebotInUnion || r.verhaltensbeobachtungInUnion)) ||
  r.voelkerrechtMitgliedstaat

/-- Kombinierte Prüfung von Art. 99 Abs. 2, Art. 2 und Art. 3: Ist die DSGVO anwendbar? -/
def dsgvoAnwendbar (datum : DatumZahl) (s : SachlicherBereich) (r : RaeumlicherBereich) :
    Ergebnis :=
  if !zeitlichAnwendbar datum || !raeumlichAnwendbar r then .nein
  else sachlichAnwendbar s

/-! ## Fristen und Modalitäten (Art. 12 Abs. 3 bis 5) -/

/-- Sachverhalt einer Fristprüfung nach Art. 12 Abs. 3 für Anträge nach Art. 15 bis 22.
    Alle Monatsangaben bilden verstrichene volle Monate ab Antragseingang ab (vereinfachte
    Schwellenprüfung ohne tagesgenaue Kalenderberechnung). -/
structure FristfallArt12 where
  /-- Verstrichene Monate bis zur Bereitstellung der Informationen über ergriffene Maßnahmen. -/
  antwortMonate : Nat
  /-- Wurde eine Fristverlängerung wegen Komplexität und Anzahl von Anträgen geltend gemacht? -/
  verlaengerungBeansprucht : Bool
  /-- Ist die Verlängerung unter Berücksichtigung von Komplexität und Anzahl der Anträge
      erforderlich? (Unbestimmter Rechtsbegriff → im Zweifel `.offen`.) -/
  komplexitaetUndAnzahlErforderlich : Ergebnis := .offen
  /-- Wurde die betroffene Person samt Gründen für die Verzögerung über die Verlängerung
      unterrichtet? -/
  verlaengerungMitGruendenUnterrichtet : Bool := false
  /-- Verstrichene Monate bis zur Unterrichtung über die Fristverlängerung (muss ≤ 1 sein). -/
  unterrichtungMonate : Nat := 0
  /-- Bewertung des unbestimmten Rechtsbegriffs „unverzüglich“ im Einzelfall. -/
  unverzueglich : Ergebnis := .offen
deriving DecidableEq, Repr

/-- Art. 12 Abs. 3: Prüft die Einhaltung der Antwortfrist auf einen Antrag nach Art. 15 bis 22.
    * Über 3 Monate sind stets fristwidrig (`.nein`).
    * Bis 1 Monat ist die Höchstfrist gewahrt; das Ergebnis hängt an „unverzüglich“
      (`.ja`, `.nein` oder `.offen`).
    * Bei 2 oder 3 Monaten ist die Verlängerung nur wirksam, wenn sie beansprucht wurde, die
      betroffene Person innerhalb von 1 Monat samt Gründen unterrichtet wurde und Komplexität/Anzahl
      sie erfordern; fehlt die rechtzeitige Unterrichtung oder Erforderlichkeit, ergibt sich `.nein`.
-/
def art12FristEingehalten (f : FristfallArt12) : Ergebnis :=
  if f.antwortMonate ≤ 1 then
    f.unverzueglich
  else if f.antwortMonate ≤ 3 then
    if !f.verlaengerungBeansprucht || !f.verlaengerungMitGruendenUnterrichtet ||
        f.unterrichtungMonate > 1 then
      .nein
    else match f.komplexitaetUndAnzahlErforderlich, f.unverzueglich with
      | .nein, _ | _, .nein => .nein
      | .ja, .ja => .ja
      | _, _ => .offen
  else
    .nein

/-- Art. 12 Abs. 4: Prüft die Unterrichtungspflicht bei Untätigbleiben des Verantwortlichen.
    Spätestens nach einem Monat muss der Verantwortliche über die Gründe sowie über Beschwerderecht
    und gerichtlichen Rechtsbehelf unterrichten; „ohne Verzögerung“ bleibt Einzelfallwertung. -/
def art12Abs4UntaetigkeitOrdnungsgemaess (unterrichtungMonate : Nat)
    (gruendeGenannt rechtsbehelfshinweisErteilt : Bool) (ohneVerzoegerung : Ergebnis := .offen) :
    Ergebnis :=
  if unterrichtungMonate > 1 || !gruendeGenannt || !rechtsbehelfshinweisErteilt then .nein
  else ohneVerzoegerung

/-- Reaktion des Verantwortlichen auf einen Antrag im Rahmen von Art. 12 Abs. 5. -/
inductive MassnahmeArt12Abs5 where
  /-- Entgelt auf Grundlage der Verwaltungskosten (Abs. 5 Buchst. a). -/
  | angemessenesEntgelt
  /-- Weigerung, aufgrund des Antrags tätig zu werden (Abs. 5 Buchst. b). -/
  | weigerung
deriving DecidableEq, Repr

/-- Art. 12 Abs. 5: Darf der Verantwortliche für Mitteilungen/Maßnahmen nach Art. 13–14, 15–22 oder
    34 ein angemessenes Entgelt verlangen oder sich weigern tätig zu werden?
    * Grundsatz: unentgeltlich und Pflicht zum Tätigwerden.
    * Ausnahme nur, wenn der Antrag offenkundig unbegründet oder exzessiv ist **und** der
      Verantwortliche hierfür den Nachweis erbringt (Art. 12 Abs. 5 letzter Satz).
    * Beim Entgelt bleibt dessen „Angemessenheit“ eine gesonderte Wertung (`entgeltAngemessen`). -/
def art12Abs5AusnahmeZulaessig (m : MassnahmeArt12Abs5)
    (offenkundigUnbegruendetOderExzessiv : Ergebnis)
    (nachweisDurchVerantwortlichenErbracht : Bool)
    (entgeltAngemessen : Ergebnis := .offen) : Ergebnis :=
  if !nachweisDurchVerantwortlichenErbracht then .nein
  else match offenkundigUnbegruendetOderExzessiv with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      match m with
      | .weigerung => .ja
      | .angemessenesEntgelt => entgeltAngemessen

/-! ## Auskunftsrecht und kostenlose erste Kopie (Art. 15 Abs. 1, 3 und 4) -/

/-- Lesarten zu Art. 15 Abs. 4 (Redaktionsversehen „Absatz 1b“ in ABl. L 119/1 vs. Berichtigung
    2018 auf „Absatz 3“). -/
inductive Lesart15Abs4 where
  /-- Berichtigte/systematische Lesart: Schranke bezieht sich auf das Kopierecht nach Art. 15 Abs. 3. -/
  | absatz3
  /-- Wörtliche Amtsblattfassung L 119/1 vom 4. 5. 2016 („gemäß Absatz 1b“, kein solcher Absatz). -/
  | wortlautAmtsblatt
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1: Umfang des Auskunftsrechts.
    * Verarbeitet der Verantwortliche keine personenbezogenen Daten der betroffenen Person, besteht
      ein Anspruch auf Negativbestätigung (`.bestaetigungNurNegativ`), nicht auf Datenauskunft.
    * Werden Daten verarbeitet, besteht Anspruch auf Bestätigung, Auskunft über die Daten und die
      Informationen nach Art. 15 Abs. 1 Buchst. a bis h. -/
inductive Auskunftsumfang where
  | bestaetigungNurNegativ
  | datenUndInformationen
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1: Welcher Auskunftsumfang besteht (bei anwendbarer DSGVO und vorbehaltlich
    nationaler Beschränkungen nach Art. 23)? -/
def art15Auskunftsumfang (datenWerdenVerarbeitet : Bool) : Auskunftsumfang :=
  if datenWerdenVerarbeitet then .datenUndInformationen else .bestaetigungNurNegativ

/-- Art. 15 Abs. 3 i. V. m. Art. 12 Abs. 5: Darf der Verantwortliche für die `kopieNummer`-te
    Kopie der verarbeiteten personenbezogenen Daten ein Entgelt verlangen?
    * `kopieNummer = 0`: Keine Kopie beantragt → `.nein`.
    * `kopieNummer = 1` (erste Kopie): Grundsätzlich unentgeltlich (Art. 15 Abs. 3 Satz 1 i. V. m.
      Art. 12 Abs. 5); ein Entgelt kommt nur bei nachgewiesenem offenkundig unbegründetem oder
      exzessivem Antrag nach Art. 12 Abs. 5 Buchst. a in Betracht.
    * `kopieNummer ≥ 2` (weitere Kopien): Art. 15 Abs. 3 Satz 2 erlaubt ein angemessenes Entgelt
      auf der Grundlage der Verwaltungskosten (Höhe/Angemessenheit ist Einzelfallwertung
      `entgeltAngemessen`, Default `.offen`). -/
def art15KopieEntgeltZulaessig (kopieNummer : Nat)
    (offenkundigUnbegruendetOderExzessiv : Ergebnis := .nein)
    (nachweisErbracht : Bool := false)
    (entgeltAngemessen : Ergebnis := .offen) : Ergebnis :=
  if kopieNummer = 0 then .nein
  else if kopieNummer = 1 then
    art12Abs5AusnahmeZulaessig .angemessenesEntgelt offenkundigUnbegruendetOderExzessiv
      nachweisErbracht entgeltAngemessen
  else
    entgeltAngemessen

/-- Art. 15 Abs. 3 Satz 3: Besteht Anspruch auf Bereitstellung in einem gängigen elektronischen
    Format? -/
def art15ElektronischesFormatGeschuldet (antragElektronisch anderweitigAngegeben : Bool) : Bool :=
  antragElektronisch && !anderweitigAngegeben

/-- Art. 15 Abs. 3 und 4: Anspruch auf Erhalt einer ungeschwärzten Kopie.
    * Werden keine Daten verarbeitet, besteht kein Kopieanspruch (`.nein`).
    * In `Lesart15Abs4.absatz3` schränkt eine Beeinträchtigung der Rechte und Freiheiten anderer
      Personen das Recht auf Erhalt einer ungeschwärzten Kopie ein (`.nein` bei feststehender
      Beeinträchtigung, `.offen` bei ungeklärter Abwägung, `.ja` wenn keine Beeinträchtigung).
    * In `Lesart15Abs4.wortlautAmtsblatt` geht der Verweis auf „Absatz 1b“ wörtlich ins Leere; die
      Schrankenwirkung bleibt daher rechtlich `.offen`, wenn Rechte anderer berührt sind. -/
def art15KopieUngeschwaerztAnspruch (l : Lesart15Abs4) (datenWerdenVerarbeitet : Bool)
    (beeintraechtigtRechteAnderer : Ergebnis) : Ergebnis :=
  if !datenWerdenVerarbeitet then .nein
  else match beeintraechtigtRechteAnderer with
    | .nein => .ja
    | .offen => .offen
    | .ja =>
      match l with
      | .absatz3 => .nein
      | .wortlautAmtsblatt => .offen

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Beidseitige Stichtagsgrenze nach Art. 99 Abs. 2: 24. Mai 2018 vs. 25. Mai 2018. -/
theorem art99_stichtag_grenze :
    zeitlichAnwendbar 20180524 = false ∧
    zeitlichAnwendbar 20180525 = true := by
  decide

/-- Haushaltsausnahme (Art. 2 Abs. 2 Buchst. c) und sachlicher Anwendungsbereich (Art. 2 Abs. 1). -/
theorem art2_sachlicher_bereich_beispiele :
    let auto : SachlicherBereich :=
      { personenbezogen := true, verarbeitungsart := .automatisiert }
    let datei : SachlicherBereich :=
      { personenbezogen := true, verarbeitungsart := .dateisystemNichtAutomatisiert }
    let loseZettel : SachlicherBereich :=
      { personenbezogen := true, verarbeitungsart := .sonstigNichtAutomatisiert }
    let privat : SachlicherBereich := { auto with haushaltsausnahme := some true }
    let grenzfallPrivat : SachlicherBereich := { auto with haushaltsausnahme := none }
    sachlichAnwendbar auto = .ja ∧
    sachlichAnwendbar datei = .ja ∧
    sachlichAnwendbar loseZettel = .nein ∧
    sachlichAnwendbar privat = .nein ∧
    sachlichAnwendbar grenzfallPrivat = .offen := by
  decide

/-- Räumlicher Anwendungsbereich (Art. 3 Abs. 1 bis 3): Niederlassungs- und Marktortprinzip. -/
theorem art3_raeumlicher_bereich_beispiele :
    -- Niederlassung in der Union (Art. 3 Abs. 1)
    raeumlichAnwendbar { niederlassungInUnion := true } = true ∧
    -- Drittland-Anbieter mit kostenlosem Dienst für Personen in der Union (Art. 3 Abs. 2 Buchst. a)
    raeumlichAnwendbar
      { niederlassungInUnion := false, betroffenePersonInUnion := true,
        angebotInUnion := true } = true ∧
    -- Drittland-Anbieter mit Verhaltensbeobachtung in der Union (Art. 3 Abs. 2 Buchst. b)
    raeumlichAnwendbar
      { niederlassungInUnion := false, betroffenePersonInUnion := true,
        verhaltensbeobachtungInUnion := true } = true ∧
    -- Drittland-Anbieter ohne Bezug zur Union: nicht erfasst
    raeumlichAnwendbar
      { niederlassungInUnion := false, betroffenePersonInUnion := false,
        angebotInUnion := true } = false ∧
    -- Art. 3 Abs. 3: Völkerrechtliche Geltung des Rechts eines Mitgliedstaats
    raeumlichAnwendbar
      { niederlassungInUnion := false, voelkerrechtMitgliedstaat := true } = true := by
  decide

/-- Kombinierter Anwendungsbereich mit Stichtagsgrenze 24./25. Mai 2018. -/
theorem dsgvo_anwendbar_stichtag_und_haushalt :
    let sachl : SachlicherBereich :=
      { personenbezogen := true, verarbeitungsart := .automatisiert }
    let raeuml : RaeumlicherBereich := { niederlassungInUnion := true }
    dsgvoAnwendbar 20180524 sachl raeuml = .nein ∧
    dsgvoAnwendbar 20180525 sachl raeuml = .ja ∧
    dsgvoAnwendbar 20180525 { sachl with haushaltsausnahme := some true } raeuml = .nein ∧
    dsgvoAnwendbar 20180525 { sachl with haushaltsausnahme := none } raeuml = .offen := by
  decide

/-- Art. 12 Abs. 3: Beidseitige Monatsgrenzen (1 vs. 2 Monate ohne Verlängerung; 3 vs. 4 Monate mit
    Verlängerung; Unterrichtung innerhalb 1 vs. 2 Monaten; „unverzüglich“ offen). -/
theorem art12_3_fristgrenzen :
    -- 1 Monat, unverzüglich offen → .offen; unverzüglich ja → .ja
    art12FristEingehalten
      { antwortMonate := 1, verlaengerungBeansprucht := false } = .offen ∧
    art12FristEingehalten
      { antwortMonate := 1, verlaengerungBeansprucht := false, unverzueglich := .ja } = .ja ∧
    -- 2 Monate ohne Verlängerung → .nein
    art12FristEingehalten
      { antwortMonate := 2, verlaengerungBeansprucht := false, unverzueglich := .ja } = .nein ∧
    -- 3 Monate mit wirksamer Verlängerung und rechtzeitiger Unterrichtung (1 Monat) → .ja / .offen
    art12FristEingehalten
      { antwortMonate := 3, verlaengerungBeansprucht := true,
        komplexitaetUndAnzahlErforderlich := .ja,
        verlaengerungMitGruendenUnterrichtet := true, unterrichtungMonate := 1,
        unverzueglich := .ja } = .ja ∧
    art12FristEingehalten
      { antwortMonate := 3, verlaengerungBeansprucht := true,
        komplexitaetUndAnzahlErforderlich := .offen,
        verlaengerungMitGruendenUnterrichtet := true, unterrichtungMonate := 1,
        unverzueglich := .ja } = .offen ∧
    -- Unterrichtung erst im 2. Monat → Verlängerung unwirksam → .nein
    art12FristEingehalten
      { antwortMonate := 2, verlaengerungBeansprucht := true,
        komplexitaetUndAnzahlErforderlich := .ja,
        verlaengerungMitGruendenUnterrichtet := true, unterrichtungMonate := 2,
        unverzueglich := .ja } = .nein ∧
    -- 4 Monate: auch mit Verlängerung und Gründen stets .nein
    art12FristEingehalten
      { antwortMonate := 4, verlaengerungBeansprucht := true,
        komplexitaetUndAnzahlErforderlich := .ja,
        verlaengerungMitGruendenUnterrichtet := true, unterrichtungMonate := 1,
        unverzueglich := .ja } = .nein := by
  decide

/-- Über drei Monate sind nach Art. 12 Abs. 3 ausnahmslos fristwidrig. -/
theorem art12_3_ueber_drei_monate_immer_nein (f : FristfallArt12) (h : f.antwortMonate > 3) :
    art12FristEingehalten f = .nein := by
  unfold art12FristEingehalten
  have h1 : ¬ (f.antwortMonate ≤ 1) := by omega
  have h3 : ¬ (f.antwortMonate ≤ 3) := by omega
  simp [h1, h3]

/-- Art. 12 Abs. 4: Unterrichtung bei Untätigbleiben (1 vs. 2 Monate, Gründe und Hinweis nötig). -/
theorem art12_4_untaetigkeit_grenzen :
    art12Abs4UntaetigkeitOrdnungsgemaess 1 true true .ja = .ja ∧
    art12Abs4UntaetigkeitOrdnungsgemaess 1 true true .offen = .offen ∧
    art12Abs4UntaetigkeitOrdnungsgemaess 2 true true .ja = .nein ∧
    art12Abs4UntaetigkeitOrdnungsgemaess 1 true false .ja = .nein ∧
    art12Abs4UntaetigkeitOrdnungsgemaess 1 false true .ja = .nein := by
  decide

/-- Art. 12 Abs. 5: Beweislast des Verantwortlichen für offenkundig unbegründete/exzessive Anträge. -/
theorem art12_5_beweislast :
    -- Ohne Nachweis des Verantwortlichen stets unzulässig, selbst bei Behauptung
    art12Abs5AusnahmeZulaessig .weigerung .ja false = .nein ∧
    art12Abs5AusnahmeZulaessig .angemessenesEntgelt .ja false .ja = .nein ∧
    -- Mit Nachweis: Weigerung zulässig; Entgelt hängt an Angemessenheit
    art12Abs5AusnahmeZulaessig .weigerung .ja true = .ja ∧
    art12Abs5AusnahmeZulaessig .angemessenesEntgelt .ja true .offen = .offen ∧
    art12Abs5AusnahmeZulaessig .angemessenesEntgelt .ja true .ja = .ja ∧
    -- Nicht exzessiv / nicht offenkundig unbegründet → .nein
    art12Abs5AusnahmeZulaessig .weigerung .nein true = .nein ∧
    -- Wertung „offenkundig unbegründet/exzessiv“ offen → .offen
    art12Abs5AusnahmeZulaessig .weigerung .offen true = .offen := by
  decide

/-- Ohne Nachweis durch den Verantwortlichen greift keine Ausnahme nach Art. 12 Abs. 5. -/
theorem art12_5_ohne_nachweis_nie_zulaessig (m : MassnahmeArt12Abs5) (e a : Ergebnis) :
    art12Abs5AusnahmeZulaessig m e false a = .nein := by
  simp [art12Abs5AusnahmeZulaessig]

/-- Art. 15 Abs. 3: Erste Kopie ist kostenlos (Grenze 1 vs. 2), weitere Kopien gegen angemessenes
    Entgelt auf Verwaltungskostenbasis. -/
theorem art15_erste_kopie_vs_weitere :
    -- Erste Kopie im Regelfall kostenlos → Entgelt unzulässig
    art15KopieEntgeltZulaessig 1 .nein false .ja = .nein ∧
    -- Erste Kopie: selbst ohne Nachweis bei behauptetem Exzess kostenlos
    art15KopieEntgeltZulaessig 1 .ja false .ja = .nein ∧
    -- Zweite Kopie: angemessenes Entgelt zulässig (Höhe im Einzelfall offen)
    art15KopieEntgeltZulaessig 2 .nein false .offen = .offen ∧
    art15KopieEntgeltZulaessig 2 .nein false .ja = .ja ∧
    art15KopieEntgeltZulaessig 2 .nein false .nein = .nein ∧
    -- Elektronischer Antrag → gängiges elektronisches Format
    art15ElektronischesFormatGeschuldet true false = true ∧
    art15ElektronischesFormatGeschuldet true true = false ∧
    art15ElektronischesFormatGeschuldet false false = false := by
  decide

/-- Art. 15 Abs. 1 und 4: Auskunftsumfang und Lesartenvergleich zur Schranke der Rechte anderer. -/
theorem art15_auskunft_und_lesarten :
    art15Auskunftsumfang false = .bestaetigungNurNegativ ∧
    art15Auskunftsumfang true = .datenUndInformationen ∧
    art15KopieUngeschwaerztAnspruch .absatz3 true .nein = .ja ∧
    art15KopieUngeschwaerztAnspruch .absatz3 true .ja = .nein ∧
    art15KopieUngeschwaerztAnspruch .wortlautAmtsblatt true .ja = .offen ∧
    art15KopieUngeschwaerztAnspruch .absatz3 false .nein = .nein := by
  decide

end EuLawLean.DSGVO
