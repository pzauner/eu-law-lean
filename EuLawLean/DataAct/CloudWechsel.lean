import EuLawLean.DataAct.DatenzugangUndKMU

/-!
# Data Act: Cloud-Wechsel, Wechselfristen und Abschaffung von Wechselentgelten (Art. 2 Nr. 36, Art. 23, 24, 25, 29, 31, 34 Abs. 2 VO (EU) 2023/2854)

Fassung: Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`, inkl. Berichtigung
ABl. L, 2025/90691 vom 9. 9. 2025) der Verordnung (EU) 2023/2854 vom 13. Dezember 2023
(Datenverordnung / Data Act).

Modelliert:
* Art. 23 und Art. 24: Verbot und Beseitigung vorkommerzieller, gewerblicher, technischer,
  vertraglicher und organisatorischer Wechselhindernisse (einschließlich nach unentgeltlichen
  Angeboten sowie im Hinblick auf Funktionsäquivalenz nach Buchst. d), begrenzt auf Dienste,
  Verträge und Geschäftsgepflogenheiten des ursprünglichen Anbieters (Art. 24).
* Art. 31 Abs. 1 und 2: Bereichsausnahmen für maßgeschneiderte Einzelkunden-Dienste (Befreiung
  von Art. 23 Buchst. d, Art. 29 sowie Art. 30 Abs. 1 und 3, nicht aber von Art. 25) und für
  als nicht produktionsbereite Version befristet zu Test- und Bewertungszwecken bereitgestellte
  Dienste (Befreiung vom gesamten Kapitel VI, nicht aber von Kapitel VIII / Art. 34).
* Art. 25 Abs. 1 bis 5: schriftlicher, speicher- und reproduzierbarer Wechselvertrag; verbindliche
  Fristgrenzen: maximale Ankündigungsfrist ≤ 2 Monate (Abs. 2 Buchst. d, exakt modelliert über
  `VerstricheneFrist`), verbindlicher Übergangszeitraum ≤ 30 Kalendertage ab Ablauf der
  Ankündigungsfrist (Abs. 2 Buchst. a), Mindestfrist für den Datenabruf ≥ 30 Kalendertage
  (Abs. 2 Buchst. g) und vollständige Löschungsgarantie nach Abschluss (Abs. 2 Buchst. h);
  Berücksichtigung der weiteren vertraglichen Mindestinhalte (Abs. 2 Buchst. a Ziff. i bis iv,
  b, c, e, f, i und Abs. 3) über `weitereMindestinhalte : Option Bool`; anbieterseitige
  Verlängerung bei technischer Undurchführbarkeit (Abs. 4: Mitteilung binnen ≤ 14 Arbeitstagen,
  ordnungsgemäße Begründung, alternativer Übergangszeitraum ≤ 7 Monate, Dienstkontinuität) sowie
  einmaliger gesetzlicher Verlängerungsanspruch des Kunden (Abs. 5).
* Art. 29 Abs. 1 bis 3 i. V. m. Art. 2 Nr. 36: schrittweise Abschaffung von Wechselentgelten
  (einschließlich Datenextraktionsentgelten): vollständiges Verbot (0 €) ab dem 12. Januar 2027
  (`20270112`); Übergangs-Kostenobergrenze (höchstens unmittelbare Wechselkosten) vom 11. Januar
  2024 (`20240111`) bis zum 12. Januar 2027 (exklusiv); Abgrenzung zu Standarddienstentgelten und
  Sanktionen bei vorzeitiger Kündigung (Art. 2 Nr. 36).
* Art. 34 Abs. 2 (Kapitel VIII): zulässige Datenextraktionsentgelte bei paralleler Nutzung
  mehrerer Datenverarbeitungsdienste (Multi-Cloud), gedeckelt auf die entstandenen
  Extraktionskosten (für alle Dienstkategorien, da Art. 31 Abs. 2 nur von Kapitel VI befreit).

Lesarten:
* `LesartArt29` zum Beginn der Übergangs-Kostenobergrenze nach Art. 29 Abs. 2:
  `LesartArt29.wortlautArt29` wendet die Kostenobergrenze entsprechend dem ausdrücklichen Datum in
  Art. 29 Abs. 2 („Vom 11. Januar 2024 bis zum 12. Januar 2027“) bereits ab `20240111` an;
  `LesartArt29.abGeltungsbeginnArt50` lässt sie erst mit dem allgemeinen Geltungsbeginn nach
  Art. 50 UAbs. 2 ab `20250912` greifen. Ab dem 12. September 2025 stimmen beide Lesarten überein.

Nicht modelliert:
* Einzelprüfung der übrigen vertraglichen Pflichtinhalte nach Art. 25 Abs. 2 Buchst. a Ziff. i
  bis iv (Unterstützung, Geschäftskontinuität, Risikohinweise, Sicherheit), Buchst. b
  (Ausstiegsstrategie), Buchst. c (Beendigungsklausel), Buchst. e und f (erschöpfende Listen
  exportierbarer und ausgenommener Datenkategorien), Buchst. i (Wechselentgelte) sowie Art. 25
  Abs. 3 (Unterrichtungsoptionen zum Fristablauf): diese werden gebündelt als Eingabe
  `weitereMindestinhalte : Option Bool` übergeben (`none` → `.offen`).
* Vorvertragliche Register- und Informationspflichten (Art. 26, Art. 28, Art. 29 Abs. 4 bis 6,
  Art. 31 Abs. 3) sowie Zusammenarbeit nach Treu und Glauben (Art. 27).
* Technische Interoperabilitätspflichten im Einzelnen (Funktionsäquivalenz bei IaaS, offene
  Schnittstellen, harmonisierte Normen und gemeinsame Spezifikationen nach Art. 30, Art. 33,
  Art. 34 Abs. 1 und Art. 35) sowie staatlicher Drittlandszugriff (Kapitel VII, Art. 32).
* Unbestimmte Rechtsbegriffe („technisch nicht durchführbar“, „ordnungsgemäß begründet“,
  „angemessene Unterstützung“, „verhältnismäßige Sanktion bei vorzeitiger Kündigung“): diese
  werden als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.DataAct

open EuLawLean

/-! ## Wörtliche Zitate (`02023R2854-20231222`) -/

def art2_36 : Zitat := zitat "02023R2854-20231222" "Art. 2 Nr. 36"
  "„Wechselentgelte“ andere Entgelte als Standarddienstentgelte oder Sanktionen bei vorzeitiger \
  Kündigung, die ein Anbieter von Datenverarbeitungsdiensten bei einem Kunden für die Handlungen \
  erhebt, die in dieser Verordnung für den Wechsel zu den Systemen eines anderen Anbieters oder \
  IKT-Infrastruktur in eigenen Räumlichkeiten vorgeschrieben sind, einschließlich \
  Datenextraktionsentgelten;"

def art23_hindernisse : Zitat := zitat "02023R2854-20231222" "Art. 23"
  "Insbesondere dürfen Anbieter von Datenverarbeitungsdiensten keine vorkommerziellen, \
  gewerblichen, technischen, vertraglichen und organisatorischen Hindernisse aufzwingen und \
  müssen solche Hindernisse beseitigen, wenn sie die Kunden daran hindern,"

def art23_a : Zitat := zitat "02023R2854-20231222" "Art. 23 Buchst. a"
  "den Vertrag über den Datenverarbeitungsdienst nach der maximalen Ankündigungsfrist und nachdem \
  der Wechsel gemäß Artikel 25 erfolgreich vollzogen ist, zu kündigen;"

def art23_c : Zitat := zitat "02023R2854-20231222" "Art. 23 Buchst. c"
  "exportierbare Daten des Kunden und digitale Vermögenswerte zu einem anderen Anbieter von \
  Datenverarbeitungsdiensten oder zu einer IKT-Infrastruktur in eigenen Räumlichkeiten zu \
  übertragen, auch nach Inanspruchnahme eines unentgeltlichen Angebots;"

def art23_d : Zitat := zitat "02023R2854-20231222" "Art. 23 Buchst. d"
  "gemäß Artikel 24 die Funktionsäquivalenz bei der Nutzung des neuen Datenverarbeitungsdienstes \
  in der IKT-Umgebung eines anderen Anbieters von Datenverarbeitungsdiensten, der die gleiche \
  Dienstart abdeckt, zu erreichen;"

def art24_tragweite : Zitat := zitat "02023R2854-20231222" "Art. 24"
  "Die Verantwortung von Anbietern von Datenverarbeitungsdiensten gemäß der Artikel 23, 25, 29, 30 \
  und 34 gilt nur für die Dienste, Verträge oder Geschäftsgepflogenheiten, die vom ursprünglichen \
  Anbieter der Datenverarbeitungsdienste angeboten wurden."

def art25_1 : Zitat := zitat "02023R2854-20231222" "Art. 25 Abs. 1"
  "Die Rechte des Kunden und die Pflichten des Anbieters von Datenverarbeitungsdiensten in Bezug \
  auf den Wechsel zwischen Anbietern solcher Dienste oder gegebenenfalls zu einer \
  IKT-Infrastruktur in eigenen Räumlichkeiten werden eindeutig in einem schriftlichen Vertrag \
  festgelegt. Der Anbieter von Datenverarbeitungsdiensten stellt dem Kunden diesen Vertrag vor der \
  Vertragsunterzeichnung so bereit, dass er den Vertrag speichern und reproduzieren kann."

def art25_2_a : Zitat := zitat "02023R2854-20231222" "Art. 25 Abs. 2 Buchst. a"
  "Klauseln, die es dem Kunden ermöglichen, auf Verlangen zu einem Datenverarbeitungsdienst zu \
  wechseln, der von einem anderen Anbieter von Datenverarbeitungsdiensten angeboten wird, oder alle \
  exportierbaren Daten und digitalen Vermögenswerte unverzüglich und in keinem Fall zu einem \
  späteren Zeitpunkt als nach Ablauf des verbindlichen Übergangszeitraums von höchstens 30 \
  Kalendertagen ab Ablauf der in Buchstabe d genannten maximalen Ankündigungsfrist auf eine \
  IKT-Infrastruktur in eigenen Räumlichkeiten zu übertragen, innerhalb derer der \
  Dienstleistungsvertrag weiterhin gilt und wobei der Anbieter von Datenverarbeitungsdiensten in \
  dieser Frist"

def art25_2_d : Zitat := zitat "02023R2854-20231222" "Art. 25 Abs. 2 Buchst. d"
  "eine maximale Ankündigungsfrist für die Einleitung des Wechsels, die zwei Monate nicht \
  überschreiten darf;"

def art25_2_g : Zitat := zitat "02023R2854-20231222" "Art. 25 Abs. 2 Buchst. g"
  "eine Mindestfrist für den Datenabruf von mindestens 30 Kalendertagen, der nach dem Ablauf des \
  zwischen dem Kunden und dem Anbieter der Datenverarbeitungsdienste gemäß Buchstabe a des \
  vorliegenden Absatzes und Absatz 4 vereinbarten Übergangszeitraums beginnt;"

def art25_2_h : Zitat := zitat "02023R2854-20231222" "Art. 25 Abs. 2 Buchst. h"
  "eine Klausel, die garantiert, dass alle exportierbaren Daten und digitalen Vermögenswerte, die \
  direkt vom Kunden generiert werden oder sich direkt auf den Kunden beziehen, nach Ablauf des \
  unter Buchstabe g genannten Abrufzeitraums oder nach Ablauf eines vereinbarten alternativen \
  Zeitraums zu einem späteren Zeitpunkt als dem Ablaufdatum des in Buchstabe g genannten \
  Abrufzeitraums vollständig gelöscht werden, sofern der Wechsel erfolgreich vollzogen ist;"

def art25_4 : Zitat := zitat "02023R2854-20231222" "Art. 25 Abs. 4"
  "Ist der verbindliche maximale Übergangszeitraum nach Absatz 2 Buchstabe a technisch nicht \
  durchführbar, so teilt der Anbieter von Datenverarbeitungsdiensten dies dem Kunden innerhalb von \
  14 Arbeitstagen nach der Beantragung des Wechsels mit und begründet ordnungsgemäß die technische \
  Undurchführbarkeit und gibt einen alternativen Übergangszeitraum an, der sieben Monate nicht \
  überschreiten darf. Im Einklang mit Absatz 1 wird die Kontinuität des Dienstes während des \
  alternativen Übergangszeitraums sichergestellt."

def art25_5 : Zitat := zitat "02023R2854-20231222" "Art. 25 Abs. 5"
  "Unbeschadet des Absatzes 4 enthält der in Absatz 1 genannte Vertrag Klauseln, wonach der Kunde \
  berechtigt ist, den Übergangszeitraum einmal um einen Zeitraum zu verlängern, den er für seine \
  eigenen Zwecke für angemessener hält."

def art29_1 : Zitat := zitat "02023R2854-20231222" "Art. 29 Abs. 1"
  "Ab dem 12. Januar 2027 dürfen Anbieter von Datenverarbeitungsdiensten für den Vollzug des \
  Anbieterwechsels keine Wechselentgelte mehr erheben."

def art29_2 : Zitat := zitat "02023R2854-20231222" "Art. 29 Abs. 2"
  "Vom 11. Januar 2024 bis zum 12. Januar 2027 dürfen Anbieter von Datenverarbeitungsdiensten bei \
  den Kunden für den Vollzug des Wechsels ermäßigte Wechselentgelte erheben."

def art29_3 : Zitat := zitat "02023R2854-20231222" "Art. 29 Abs. 3"
  "Die in Absatz 2 genannten ermäßigten Wechselentgelte dürfen die Kosten, die dem Anbieter von \
  Datenverarbeitungsdiensten im unmittelbaren Zusammenhang mit dem betreffenden Wechsel entstehen, \
  nicht übersteigen."

def art31_1 : Zitat := zitat "02023R2854-20231222" "Art. 31 Abs. 1"
  "Die in Artikel 23 Buchstabe d, Artikel 29 und Artikel 30 Absätze 1 und 3 festgelegten \
  Verpflichtungen gelten nicht für Datenverarbeitungsdienste, bei denen die meisten zentralen \
  Funktionen auf die spezifischen Bedürfnisse eines einzelnen Kunden zugeschnitten wurden, oder \
  wenn alle Komponenten für die Zwecke eines einzelnen Kunden entwickelt wurden und wenn diese \
  Datenverarbeitungsdienste nicht im größeren kommerziellen Maßstab über den Dienstleistungskatalog \
  der Anbieter von Datenverarbeitungsdiensten angeboten werden."

def art31_2 : Zitat := zitat "02023R2854-20231222" "Art. 31 Abs. 2"
  "Die in diesem Kapitel festgelegten Verpflichtungen gelten nicht für Datenverarbeitungsdienste, \
  die als nicht produktionsbereite Version zu Test- und Bewertungszwecken und für einen begrenzten \
  Zeitraum bereitgestellt werden."

def art34_2 : Zitat := zitat "02023R2854-20231222" "Art. 34 Abs. 2"
  "Wenn ein Datenverarbeitungsdienst parallel mit einem anderen Datenverarbeitungsdienst genutzt \
  wird, können die Anbieter von Datenverarbeitungsdiensten Datenextraktionsentgelte verlangen, \
  aber nur zur Weitergabe der entstandenen Extraktionskosten, ohne diese Kosten zu übersteigen."

/-! ## Dienstkategorien, Ausnahmen und Wechselhindernisse (Art. 23, 24, 31) -/

/-- Einordnung des Datenverarbeitungsdienstes im Hinblick auf Art. 31 Abs. 1 und 2. -/
inductive CloudDienstTyp where
  /-- Regulärer Datenverarbeitungsdienst (über den Dienstleistungskatalog im größeren
      kommerziellen Maßstab angeboten). -/
  | standardDienst
  /-- Art. 31 Abs. 1: Maßgeschneiderter Einzelkunden-Dienst (nicht im größeren kommerziellen
      Maßstab über den Dienstleistungskatalog angeboten). Befreit von Art. 23 Buchst. d, Art. 29
      und Art. 30 Abs. 1 und 3, nicht aber von Art. 25. -/
  | massgeschneidertEinzelkunde
  /-- Art. 31 Abs. 2: Als nicht produktionsbereite Version zu Test- und Bewertungszwecken und für
      einen begrenzten Zeitraum bereitgestellt. Befreit vom gesamten Kapitel VI (nicht aber von
      Kapitel VIII / Art. 34). -/
  | testUndBewertungBefristet
deriving DecidableEq, Repr

/-- Gilt Art. 25 (Vertragsklauseln und Wechselfristen) für den Diensttyp? -/
def art25AnwendbarAufDienst : CloudDienstTyp → Bool
  | .standardDienst | .massgeschneidertEinzelkunde => true
  | .testUndBewertungBefristet => false

/-- Gilt Art. 29 (Abschaffung und Deckelung von Wechselentgelten) für den Diensttyp? -/
def art29AnwendbarAufDienst : CloudDienstTyp → Bool
  | .standardDienst => true
  | .massgeschneidertEinzelkunde | .testUndBewertungBefristet => false

/-- Art. 23 i. V. m. Art. 24 und Art. 31: Ist das Aufzwingen oder Aufrechterhalten eines
    Wechselhindernisses durch den ursprünglichen Anbieter unzulässig?
    * `betrifftNurFunktionsaequivalenz`: bei `true` greift für maßgeschneiderte Dienste die
      Ausnahme des Art. 31 Abs. 1 (Befreiung von Art. 23 Buchst. d).
    * `imVerantwortungsbereichUrspruenglicherAnbieter`: Art. 24 begrenzt die Verantwortung auf
      Dienste, Verträge und Geschäftsgepflogenheiten des ursprünglichen Anbieters. -/
def wechselhindernisVerboten (stichtag : DatumZahl) (dienst : CloudDienstTyp)
    (imVerantwortungsbereichUrspruenglicherAnbieter : Bool)
    (betrifftNurFunktionsaequivalenz : Bool) (hindernisBesteht : Bool) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag then .offen
  else if dienst == .testUndBewertungBefristet then .nein
  else if !imVerantwortungsbereichUrspruenglicherAnbieter then .nein
  else if dienst == .massgeschneidertEinzelkunde && betrifftNurFunktionsaequivalenz then .nein
  else if hindernisBesteht then .ja
  else .nein

/-! ## Vertragliche Wechselfristen und Verlängerungen (Art. 25) -/

/-- Kalendarische Frist in vollen Monaten zuzüglich darüber hinausgehender Tage
    (z. B. `⟨2, 0⟩` = genau zwei Monate, `⟨2, 1⟩` = zwei Monate und ein Tag).
    Vermeidet ein ungenaues Abrunden angebrochener Monate auf bloße Monats-`Nat`. -/
structure VerstricheneFrist where
  monate : Nat
  zusaetzlicheTage : Nat
deriving DecidableEq, Repr

/-- Liegt eine kalendarische Frist noch innerhalb von höchstens `maxMonate` Monaten
    (weniger als `maxMonate` volle Monate oder genau `maxMonate` Monate bei `0` zusätzlichen
    Tagen)? -/
def innerhalbMonate (f : VerstricheneFrist) (maxMonate : Nat) : Bool :=
  f.monate < maxMonate || (f.monate == maxMonate && f.zusaetzlicheTage == 0)

/-- Höchstgrenzen und Mindestfristen nach Art. 25 Abs. 2 und Abs. 4. -/
def maxAnkuendigungsfristMonate : Nat := 2
def maxUebergangsfristTage : Nat := 30
def maxMitteilungUndurchfuehrbarkeitArbeitstage : Nat := 14
def maxAlternativerUebergangMonate : Nat := 7
def minDatenabrufTage : Nat := 30

/-- Vertragsparameter für die Konformitätsprüfung nach Art. 25 Abs. 1 bis 3 und 5. -/
structure WechselvertragArt25 where
  stichtag : DatumZahl
  dienst : CloudDienstTyp
  /-- Art. 25 Abs. 1: Schriftlicher Vertrag, vor Unterzeichnung speicher- und reproduzierbar
      bereitgestellt. -/
  schriftlichUndSpeicherbar : Bool
  /-- Art. 25 Abs. 2 Buchst. d: Vereinbarte maximale Ankündigungsfrist (höchstens 2 Monate,
      exakt über `VerstricheneFrist`). -/
  ankuendigungsfrist : VerstricheneFrist
  /-- Art. 25 Abs. 2 Buchst. a: Vereinbarter verbindlicher Übergangszeitraum in Kalendertagen
      (höchstens 30). -/
  uebergangsfristKalendertage : Nat
  /-- Art. 25 Abs. 2 Buchst. g: Vereinbarte Mindestfrist für den Datenabruf in Kalendertagen
      (mindestens 30). -/
  datenabrufKalendertage : Nat
  /-- Art. 25 Abs. 2 Buchst. h: Vollständige Löschungsgarantie nach Ablauf des Abrufzeitraums bei
      erfolgreichem Wechsel. -/
  loeschungsgarantieEnthalten : Bool
  /-- Art. 25 Abs. 5: Einmaliges Verlängerungsrecht des Kunden vertraglich eingeräumt. -/
  kundenVerlaengerungsrechtEnthalten : Bool
  /-- Art. 25 Abs. 2 Buchst. a Ziff. i–iv, b, c, e, f, i und Abs. 3: Sind alle weiteren
      gesetzlichen Pflichtinhalte des Wechselvertrags erfüllt? `none` führt ehrlich zu `.offen`. -/
  weitereMindestinhalte : Option Bool
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1 bis 3 und 5 i. V. m. Art. 31 Abs. 2 und Art. 50 UAbs. 2: Erfüllt der
    Cloud-Wechselvertrag die verbindlichen Mindestanforderungen und Fristgrenzen?
    * Vor dem 12. September 2025 oder bei nach Art. 31 Abs. 2 von Kapitel VI befreiten nicht
      produktionsbereiten Test- und Bewertungsversionen: `.offen` (Art. 25 findet keine Anwendung;
      sonstiges Vertragsrecht und Art. 31 Abs. 3 bleiben unberührt).
    * Verstoß gegen Schriftform/Speicherbarkeit, maximale Ankündigungsfrist ≤ 2 Monate,
      Übergangszeitraum ≤ 30 Kalendertage, Abruffrist ≥ 30 Kalendertage, Löschungsgarantie oder
      Kundenverlängerungsrecht führt stets zu `.nein`.
    * Sind diese Kernpflichten erfüllt, entscheiden die übrigen Pflichtinhalte nach Art. 25 Abs. 2
      Buchst. a Ziff. i–iv, b, c, e, f, i und Abs. 3 (`weitereMindestinhalte`: `some true` → `.ja`,
      `some false` → `.nein`, `none` → `.offen`). -/
def wechselvertragArt25Konform (v : WechselvertragArt25) : Ergebnis :=
  if !dataActAllgemeinGeltend v.stichtag || !art25AnwendbarAufDienst v.dienst then .offen
  else if v.schriftlichUndSpeicherbar &&
      innerhalbMonate v.ankuendigungsfrist maxAnkuendigungsfristMonate &&
      v.uebergangsfristKalendertage ≤ maxUebergangsfristTage &&
      v.datenabrufKalendertage ≥ minDatenabrufTage &&
      v.loeschungsgarantieEnthalten &&
      v.kundenVerlaengerungsrechtEnthalten then
    match v.weitereMindestinhalte with
    | some true => .ja
    | some false => .nein
    | none => .offen
  else .nein

/-- Eingaben für eine anbieterseitige Verlängerung des Übergangszeitraums nach Art. 25 Abs. 4. -/
structure VerlaengerungArt25_4 where
  stichtag : DatumZahl
  dienst : CloudDienstTyp
  /-- Unbestimmter Rechtsbegriff: Ist der 30-Tage-Übergangszeitraum technisch nicht
      durchführbar? -/
  technischUndurchfuehrbar : Option Bool
  /-- Mitteilung an den Kunden in Arbeitstagen nach Beantragung des Wechsels (max. 14). -/
  mitteilungNachArbeitstagen : Nat
  /-- Unbestimmter Rechtsbegriff: Ist die technische Undurchführbarkeit ordnungsgemäß begründet? -/
  ordnungsgemaessBegruendet : Option Bool
  /-- Angegebener alternativer Übergangszeitraum (höchstens 7 Monate, exakt über
      `VerstricheneFrist`). -/
  alternativerUebergang : VerstricheneFrist
  /-- Dienstkontinuität während des alternativen Übergangszeitraums sichergestellt. -/
  dienstkontinuitaetSichergestellt : Bool
deriving DecidableEq, Repr

/-- Art. 25 Abs. 4: Ist die anbieterseitige Verlängerung des Übergangszeitraums über 30 Tage hinaus
    zulässig?
    * Vor Geltungsbeginn oder bei befreiten Test- und Bewertungsversionen (Art. 31 Abs. 2):
      `.offen` (allgemeines Vertragsrecht maßgeblich).
    * Verstöße gegen harte Grenzen (Mitteilung > 14 Arbeitstage, alternativer Zeitraum > 7 Monate,
      fehlende Dienstkontinuität) oder festgestellte technische Durchführbarkeit / fehlende
      Begründung führen stets zu `.nein`.
    * Bei ungeklärter technischer Undurchführbarkeit oder Begründung (`none`) bleibt das Ergebnis
      ehrlich `.offen`. -/
def anbieterVerlaengerungArt25_4Zulaessig (v : VerlaengerungArt25_4) : Ergebnis :=
  if !dataActAllgemeinGeltend v.stichtag || !art25AnwendbarAufDienst v.dienst then .offen
  else if v.mitteilungNachArbeitstagen > maxMitteilungUndurchfuehrbarkeitArbeitstage ||
      !innerhalbMonate v.alternativerUebergang maxAlternativerUebergangMonate ||
      !v.dienstkontinuitaetSichergestellt then .nein
  else
    match v.technischUndurchfuehrbar, v.ordnungsgemaessBegruendet with
    | some false, _ | _, some false => .nein
    | some true, some true => .ja
    | _, _ => .offen

/-- Art. 25 Abs. 5: Hat der Kunde einen gesetzlichen Anspruch darauf, den Übergangszeitraum
    einseitig zu verlängern? Der Kunde hat ab dem 12. September 2025 (bei unter Art. 25 fallenden
    Diensten) genau einmal (`bisherigeVerlaengerungen = 0`) einen gesetzlichen Anspruch auf
    Verlängerung um einen von ihm für seine Zwecke für angemessener gehaltenen Zeitraum. Für eine
    weitere Verlängerung besteht kein gesetzlicher Anspruch aus Art. 25 Abs. 5 (`.nein`); eine
    einvernehmliche vertragliche Verlängerung bleibt unberührt. -/
def kundenVerlaengerungArt25_5GesetzlicherAnspruch (stichtag : DatumZahl)
    (dienst : CloudDienstTyp) (bisherigeVerlaengerungen : Nat) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag || !art25AnwendbarAufDienst dienst then .nein
  else if bisherigeVerlaengerungen == 0 then .ja
  else .nein

/-! ## Schrittweise Abschaffung von Wechselentgelten (Art. 29) und Multi-Cloud (Art. 34 Abs. 2) -/

/-- Beginn des Übergangszeitraums nach Art. 29 Abs. 2 (Inkrafttreten): 11. Januar 2024. -/
def stichtagArt29UebergangBeginn : DatumZahl := 20240111

/-- Stichtag der vollständigen Abschaffung von Wechselentgelten nach Art. 29 Abs. 1:
    12. Januar 2027. -/
def stichtagArt29Abschaffung : DatumZahl := 20270112

/-- Lesarten zum Anwendungsbeginn der Übergangs-Kostenobergrenze nach Art. 29 Abs. 2 und 3
    (siehe Dateikopf). -/
inductive LesartArt29 where
  /-- Wortlaut des Art. 29 Abs. 2 („Vom 11. Januar 2024 bis zum 12. Januar 2027“): Deckelung
      bereits ab dem 11. Januar 2024. -/
  | wortlautArt29
  /-- Systematik mit Art. 50 UAbs. 2 („Sie gilt ab dem 12. September 2025“): Deckelung erst ab
      dem 12. September 2025. -/
  | abGeltungsbeginnArt50
deriving DecidableEq, Repr

/-- Art des erhobenen Entgelts im Sinne von Art. 2 Nr. 36 und Art. 29. -/
inductive CloudEntgeltArt where
  /-- Wechselentgelt (einschließlich Datenextraktionsentgelt für den Wechsel, Art. 2 Nr. 36). -/
  | wechselentgelt
  /-- Standarddienstentgelt für die laufende Nutzung (kein Wechselentgelt nach Art. 2 Nr. 36). -/
  | standarddienstentgelt
  /-- Sanktion bei vorzeitiger Kündigung eines befristeten Vertrags (kein Wechselentgelt nach
      Art. 2 Nr. 36; Verhältnismäßigkeit richtet sich nach sonstigem Recht). -/
  | sanktionVorzeitigeKuendigung
deriving DecidableEq, Repr

/-- Art. 29 Abs. 1 bis 3 i. V. m. Art. 2 Nr. 36 und Art. 31 Abs. 1 und 2: Ist die Erhebung des
    Entgelts beim Cloud-Wechsel nach Art. 29 zulässig?
    * Standarddienstentgelte und Kündigungssanktionen fallen nicht unter Art. 29 (`.offen` im
      Hinblick auf sonstiges Recht bzw. Verhältnismäßigkeit).
    * Maßgeschneiderte Dienste (Art. 31 Abs. 1) und befristete Testversionen (Art. 31 Abs. 2) sind
      von Art. 29 ausgenommen (`.ja` im Hinblick auf Art. 29).
    * Ab dem 12. Januar 2027 (`stichtag ≥ 20270112`): vollständiges Verbot von Wechselentgelten
      (`entgelt = 0` → `.ja`, `entgelt > 0` → `.nein`).
    * Im Übergangszeitraum vor dem 12. Januar 2027 (ab `20240111` bzw. `20250912` je nach Lesart):
      Wechselentgelt darf die unmittelbaren Wechselkosten nicht übersteigen (`entgelt ≤ kosten` →
      `.ja`, `entgelt > kosten` → `.nein`). -/
def wechselentgeltArt29Zulaessig (l : LesartArt29) (stichtag : DatumZahl)
    (dienst : CloudDienstTyp) (entgeltArt : CloudEntgeltArt)
    (entgelt direkteWechselkosten : Nat) : Ergebnis :=
  match entgeltArt with
  | .standarddienstentgelt | .sanktionVorzeitigeKuendigung => .offen
  | .wechselentgelt =>
    let uebergangStart :=
      match l with
      | .wortlautArt29 => stichtagArt29UebergangBeginn
      | .abGeltungsbeginnArt50 => geltungAllgemein
    if stichtag < uebergangStart then .offen
    else if !art29AnwendbarAufDienst dienst then .ja
    else if stichtag ≥ stichtagArt29Abschaffung then
      if entgelt == 0 then .ja else .nein
    else
      if entgelt ≤ direkteWechselkosten then .ja else .nein

/-- Art. 34 Abs. 2 (Kapitel VIII): Bei paralleler Nutzung mehrerer Datenverarbeitungsdienste
    (Multi-Cloud) sind Datenextraktionsentgelte auch über den 12. Januar 2027 hinaus zulässig,
    sofern sie die entstandenen Extraktionskosten nicht übersteigen. Da Art. 31 Abs. 2 nur von
    den Verpflichtungen des Kapitels VI befreit, gilt diese Kostenobergrenze gleichermaßen für
    alle Dienstkategorien einschließlich befristeter Test- und Bewertungsversionen. -/
def parallelNutzungExtraktionsentgeltZulaessig (stichtag : DatumZahl)
    (dienst : CloudDienstTyp) (entgelt entstandeneExtraktionskosten : Nat) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag then .offen
  else
    match dienst with
    | .standardDienst | .massgeschneidertEinzelkunde | .testUndBewertungBefristet =>
      if entgelt ≤ entstandeneExtraktionskosten then .ja
      else .nein

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 25 Abs. 1 bis 3 und 5: Exakte Fristgrenzen für Ankündigungsfrist (`⟨2, 0⟩` vs. `⟨2, 1⟩`),
    Übergangszeitraum (`30`/`31` Kalendertage), Datenabruf (`29`/`30` Kalendertage), Stichtag
    (`20250911`/`20250912`), weitere Mindestinhalte (`none` → `.offen`, `some false` → `.nein`)
    sowie Ausnahmen nach Art. 31 Abs. 1 und 2 (Testversion → `.offen`). -/
theorem art25_vertragsfristen_grenzen :
    let konform : WechselvertragArt25 := {
      stichtag := 20250912
      dienst := .standardDienst
      schriftlichUndSpeicherbar := true
      ankuendigungsfrist := ⟨2, 0⟩
      uebergangsfristKalendertage := 30
      datenabrufKalendertage := 30
      loeschungsgarantieEnthalten := true
      kundenVerlaengerungsrechtEnthalten := true
      weitereMindestinhalte := some true
    }
    -- Stichtag beidseitig 20250911 / 20250912
    wechselvertragArt25Konform { konform with stichtag := 20250911 } = .offen ∧
    wechselvertragArt25Konform konform = .ja ∧
    -- Maximale Ankündigungsfrist exakt: 1 Mon. 15 Tage / genau 2 Mon. vs. 2 Mon. 1 Tag / 3 Mon.
    wechselvertragArt25Konform { konform with ankuendigungsfrist := ⟨1, 15⟩ } = .ja ∧
    wechselvertragArt25Konform { konform with ankuendigungsfrist := ⟨2, 0⟩ } = .ja ∧
    wechselvertragArt25Konform { konform with ankuendigungsfrist := ⟨2, 1⟩ } = .nein ∧
    wechselvertragArt25Konform { konform with ankuendigungsfrist := ⟨3, 0⟩ } = .nein ∧
    -- Maximaler Übergangszeitraum beidseitig: 30 vs. 31 Kalendertage (Art. 25 Abs. 2 Buchst. a)
    wechselvertragArt25Konform { konform with uebergangsfristKalendertage := 30 } = .ja ∧
    wechselvertragArt25Konform { konform with uebergangsfristKalendertage := 31 } = .nein ∧
    -- Mindestfrist Datenabruf beidseitig: 29 vs. 30 Kalendertage (Art. 25 Abs. 2 Buchst. g)
    wechselvertragArt25Konform { konform with datenabrufKalendertage := 29 } = .nein ∧
    wechselvertragArt25Konform { konform with datenabrufKalendertage := 30 } = .ja ∧
    -- Weitere Pflichtinhalte nach Art. 25 Abs. 2 Buchst. a i–iv, b, c, e, f, i und Abs. 3
    wechselvertragArt25Konform { konform with weitereMindestinhalte := none } = .offen ∧
    wechselvertragArt25Konform { konform with weitereMindestinhalte := some false } = .nein ∧
    -- Art. 31 Abs. 1 befreit maßgeschneiderte Dienste NICHT von Art. 25
    wechselvertragArt25Konform { konform with
      dienst := .massgeschneidertEinzelkunde
      ankuendigungsfrist := ⟨2, 1⟩ } = .nein ∧
    -- Art. 31 Abs. 2 befreit Test- und Bewertungsversionen von Kapitel VI → Art. 25 nicht anwendbar (`.offen`)
    wechselvertragArt25Konform { konform with
      dienst := .testUndBewertungBefristet
      ankuendigungsfrist := ⟨6, 0⟩ } = .offen := by
  decide

/-- Art. 25 Abs. 4 und 5: Exakte Grenzen für technische Undurchführbarkeit (`14`/`15` Arbeitstage
    Mitteilung, `⟨7, 0⟩` vs. `⟨7, 1⟩` alternativer Übergangszeitraum), ehrliches `.offen` bei
    ungeklärter Undurchführbarkeit sowie einmaliger gesetzlicher Kundenverlängerungsanspruch
    (`0` vs. `1`). -/
theorem art25_4_und_5_verlaengerung_grenzen :
    let basis : VerlaengerungArt25_4 := {
      stichtag := 20250912
      dienst := .standardDienst
      technischUndurchfuehrbar := some true
      mitteilungNachArbeitstagen := 14
      ordnungsgemaessBegruendet := some true
      alternativerUebergang := ⟨7, 0⟩
      dienstkontinuitaetSichergestellt := true
    }
    -- Mitteilungsfrist beidseitig: 14 vs. 15 Arbeitstage
    anbieterVerlaengerungArt25_4Zulaessig basis = .ja ∧
    anbieterVerlaengerungArt25_4Zulaessig { basis with mitteilungNachArbeitstagen := 15 } = .nein ∧
    -- Alternativer Übergangszeitraum exakt: 6 Mon. 20 Tage / genau 7 Mon. vs. 7 Mon. 1 Tag / 8 Mon.
    anbieterVerlaengerungArt25_4Zulaessig { basis with alternativerUebergang := ⟨6, 20⟩ } = .ja ∧
    anbieterVerlaengerungArt25_4Zulaessig { basis with alternativerUebergang := ⟨7, 0⟩ } = .ja ∧
    anbieterVerlaengerungArt25_4Zulaessig { basis with alternativerUebergang := ⟨7, 1⟩ } = .nein ∧
    anbieterVerlaengerungArt25_4Zulaessig { basis with alternativerUebergang := ⟨8, 0⟩ } = .nein ∧
    -- Unbestimmte Rechtsbegriffe: ungeklärt → .offen, verneint → .nein
    anbieterVerlaengerungArt25_4Zulaessig { basis with technischUndurchfuehrbar := none } = .offen ∧
    anbieterVerlaengerungArt25_4Zulaessig { basis with technischUndurchfuehrbar := some false } = .nein ∧
    anbieterVerlaengerungArt25_4Zulaessig { basis with ordnungsgemaessBegruendet := none } = .offen ∧
    -- Fehlende Dienstkontinuität → .nein
    anbieterVerlaengerungArt25_4Zulaessig { basis with dienstkontinuitaetSichergestellt := false } = .nein ∧
    -- Gesetzlicher Kundenverlängerungsanspruch Art. 25 Abs. 5: genau einmal (0 vs. 1)
    kundenVerlaengerungArt25_5GesetzlicherAnspruch 20250911 .standardDienst 0 = .nein ∧
    kundenVerlaengerungArt25_5GesetzlicherAnspruch 20250912 .testUndBewertungBefristet 0 = .nein ∧
    kundenVerlaengerungArt25_5GesetzlicherAnspruch 20250912 .standardDienst 0 = .ja ∧
    kundenVerlaengerungArt25_5GesetzlicherAnspruch 20250912 .standardDienst 1 = .nein := by
  decide

/-- Art. 29 Abs. 1: Ab dem 12. Januar 2027 ist jedes positive Wechselentgelt bei regulären
    Datenverarbeitungsdiensten unabhängig von der Lesart und den unmittelbaren Kosten verboten. -/
theorem art29_1_null_entgelt_ab_2027 (l : LesartArt29) (stichtag : DatumZahl)
    (hs : stichtag ≥ stichtagArt29Abschaffung) (entgelt kosten : Nat) (hPos : entgelt > 0) :
    wechselentgeltArt29Zulaessig l stichtag .standardDienst .wechselentgelt entgelt kosten = .nein := by
  have hNeZero : (entgelt == 0) = false := by
    simp [Nat.ne_of_gt hPos]
  cases l
  · have hStart : ¬ (stichtag < stichtagArt29UebergangBeginn) :=
      Nat.not_lt.mpr (Nat.le_trans (by decide : stichtagArt29UebergangBeginn ≤ stichtagArt29Abschaffung) hs)
    unfold wechselentgeltArt29Zulaessig
    simp [hStart, art29AnwendbarAufDienst, hs, hNeZero]
  · have hStart : ¬ (stichtag < geltungAllgemein) :=
      Nat.not_lt.mpr (Nat.le_trans (by decide : geltungAllgemein ≤ stichtagArt29Abschaffung) hs)
    unfold wechselentgeltArt29Zulaessig
    simp [hStart, art29AnwendbarAufDienst, hs, hNeZero]

/-- Art. 29 Abs. 1 bis 3, Art. 31 Abs. 1 und Art. 34 Abs. 2: Beidseitige Stichtags- und
    Kostengrenzen (`20240110`/`20240111`, `20250911`/`20250912`, `20270111`/`20270112`,
    `100`/`101` EUR Kostenobergrenze, `0`/`1` EUR ab 2027) sowie Gegenprobe, dass Art. 31 Abs. 2
    Testversionen nicht von Art. 34 Abs. 2 (Kapitel VIII) befreit. -/
theorem art29_und_art34_grenzen :
    -- Übergangsbeginn nach Wortlaut Art. 29 Abs. 2 (20240110 / 20240111)
    wechselentgeltArt29Zulaessig .wortlautArt29 20240110 .standardDienst .wechselentgelt 200 100 = .offen ∧
    wechselentgeltArt29Zulaessig .wortlautArt29 20240111 .standardDienst .wechselentgelt 100 100 = .ja ∧
    wechselentgeltArt29Zulaessig .wortlautArt29 20240111 .standardDienst .wechselentgelt 101 100 = .nein ∧
    -- Übergangsbeginn nach Lesart Art. 50 UAbs. 2 (20250911 / 20250912)
    wechselentgeltArt29Zulaessig .abGeltungsbeginnArt50 20250911 .standardDienst .wechselentgelt 200 100 = .offen ∧
    wechselentgeltArt29Zulaessig .abGeltungsbeginnArt50 20250912 .standardDienst .wechselentgelt 100 100 = .ja ∧
    wechselentgeltArt29Zulaessig .abGeltungsbeginnArt50 20250912 .standardDienst .wechselentgelt 101 100 = .nein ∧
    -- Stichtag Abschaffung beidseitig: 20270111 (Kosten erlaubt) vs. 20270112 (nur noch 0 erlaubt)
    wechselentgeltArt29Zulaessig .wortlautArt29 20270111 .standardDienst .wechselentgelt 100 100 = .ja ∧
    wechselentgeltArt29Zulaessig .wortlautArt29 20270111 .standardDienst .wechselentgelt 101 100 = .nein ∧
    wechselentgeltArt29Zulaessig .wortlautArt29 20270112 .standardDienst .wechselentgelt 0 100 = .ja ∧
    wechselentgeltArt29Zulaessig .wortlautArt29 20270112 .standardDienst .wechselentgelt 1 100 = .nein ∧
    -- Maßgeschneiderter Dienst (Art. 31 Abs. 1) von Art. 29 befreit
    wechselentgeltArt29Zulaessig .wortlautArt29 20270112 .massgeschneidertEinzelkunde .wechselentgelt 500 100 = .ja ∧
    -- Standarddienstentgelt kein Wechselentgelt (Art. 2 Nr. 36) → .offen
    wechselentgeltArt29Zulaessig .wortlautArt29 20270112 .standardDienst .standarddienstentgelt 500 0 = .offen ∧
    -- Multi-Cloud / parallele Nutzung (Art. 34 Abs. 2, Kapitel VIII): auch ab 20270112 Kostenweitergabe zulässig (100 vs. 101)
    parallelNutzungExtraktionsentgeltZulaessig 20270112 .standardDienst 100 100 = .ja ∧
    parallelNutzungExtraktionsentgeltZulaessig 20270112 .standardDienst 101 100 = .nein ∧
    -- Gegenprobe Art. 34 Abs. 2: Art. 31 Abs. 2 befreit Testversionen nicht von Kapitel VIII
    parallelNutzungExtraktionsentgeltZulaessig 20270112 .testUndBewertungBefristet 100 100 = .ja ∧
    parallelNutzungExtraktionsentgeltZulaessig 20270112 .testUndBewertungBefristet 101 100 = .nein := by
  decide

/-- Art. 23, Art. 24 und Art. 31: Wechselhindernisse und Ausnahmen. -/
theorem art23_hindernisse_beispiele :
    wechselhindernisVerboten 20250911 .standardDienst true false true = .offen ∧
    wechselhindernisVerboten 20250912 .standardDienst true false true = .ja ∧
    wechselhindernisVerboten 20250912 .standardDienst false false true = .nein ∧
    wechselhindernisVerboten 20250912 .massgeschneidertEinzelkunde true true true = .nein ∧
    wechselhindernisVerboten 20250912 .massgeschneidertEinzelkunde true false true = .ja ∧
    wechselhindernisVerboten 20250912 .testUndBewertungBefristet true false true = .nein := by
  decide

end EuLawLean.DataAct
