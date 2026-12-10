import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.eIDAS.Fristen
import EuLawLean.eIDAS.Stufen

/-!
# Europäische Brieftasche für die Digitale Identität (EUDI-Wallet), Art. 5a bis 5f

Fassung: eIDAS-VO (EU) Nr. 910/2014, konsolidierte Fassung vom 18. 10. 2024
(`02014R0910-20241018`), also nach der Änderung durch die Verordnung (EU) 2024/1183.

Modelliert:
* Art. 5a Abs. 1: Bereitstellungspflicht der Mitgliedstaaten binnen 24 Monaten nach
  Inkrafttreten der Durchführungsrechtsakte (Art. 5a Abs. 23, Art. 5c Abs. 6).
* Art. 5a Abs. 13: Ausstellung, Verwendung und Widerruf sind für natürliche Personen kostenlos.
* Art. 5a Abs. 5 Buchst. g und Unterabs. 2: kostenlose qualifizierte Signatur für natürliche
  Personen; die Mitgliedstaaten dürfen sie auf nichtgewerbliche Zwecke beschränken.
* Art. 5a Abs. 9: Widerrufsgründe.
* Art. 5a Abs. 15: Freiwilligkeit und Benachteiligungsverbot.
* Art. 5b Abs. 3: Datenanforderung nur im Umfang der Registrierung.
* Art. 5b Abs. 9 Satz 2: Pseudonyme.
* Art. 5c Abs. 4: Zertifizierung höchstens fünf Jahre.
* Art. 5e Abs. 1 Unterabs. 2 und Abs. 2: Entzug nach Sicherheitsverletzung.
* Art. 5f Abs. 1 bis 3: Akzeptanzpflichten öffentlicher Stellen, privater vertrauender
  Beteiligter und sehr großer Online-Plattformen.

Eingaben: Der Tag des Inkrafttretens der Durchführungsrechtsakte steht nicht in der
Verordnung; Fristen werden deshalb in vollen Monaten ab diesem Tag übergeben. Die Einstufung als
Kleinst- oder Kleinunternehmen (Empfehlung 2003/361/EG) und als sehr große Online-Plattform
(Art. 33 der Verordnung (EU) 2022/2065) wird ebenfalls übergeben.

Nicht modelliert: technische Funktionen (Abs. 4, 5 Buchst. a bis f), Zertifizierungsverfahren
(Art. 5c Abs. 1 bis 3), Liste zertifizierter Brieftaschen (Art. 5d), Datenschutz im Einzelnen
(Abs. 14, 16, 17), Barrierefreiheit (Abs. 21), Verhaltenskodizes (Art. 5f Abs. 4). Ob nationale
Zusatzfunktionen (Abs. 7) kostenpflichtig sein dürfen, regelt Abs. 13 nicht ausdrücklich
(`offen`). Für juristische Personen ordnet Abs. 13 keine Kostenfreiheit an (`offen`).
Sonderregeln anderer Rechtsakte zu Nutzungspflichten und Ausnahmen vom Benachteiligungsverbot
des Abs. 15 sind nicht modelliert.

Lesart zu Abs. 13: Ob die Kostenfreiheit der „Verwendung“ nur den Bereitsteller der Brieftasche
bindet oder auch vertrauende Beteiligte, ist dem Wortlaut nicht sicher zu entnehmen. Das Modell
wendet Abs. 13 nur auf Entgelte des Mitgliedstaats oder Anbieters der Brieftasche an.
-/

namespace EuLawLean.eIDAS

open EuLawLean

def art5a_1 : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 1"
  "stellt jeder Mitgliedstaat innerhalb von 24 Monaten nach dem Tag des Inkrafttretens der in \
  Absatz 23 und Artikel 5c Absatz 6 genannten Durchführungsrechtsakte mindestens eine europäische \
  Brieftasche für die Digitale Identität bereit."

def art5a_5_g : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 5 Buchst. g"
  "allen natürlichen Personen die Möglichkeit bieten, mittels qualifizierter elektronischer \
  Signaturen kostenlos zu unterzeichnen."

def art5a_5_uabs2 : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 5 Unterabs. 2"
  "Ungeachtet des Unterabsatzes 1 Buchstabe g können die Mitgliedstaaten verhältnismäßige Maßnahmen \
  vorsehen, um sicherzustellen, dass die kostenlose Verwendung qualifizierter elektronischer \
  Signaturen durch natürliche Personen auf nichtgewerbliche Zwecke beschränkt wird."

def art5a_9 : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 9"
  "Die Mitgliedstaaten tragen dafür Sorge, dass die Gültigkeit der europäischen Brieftasche für die \
  Digitale Identität unter den folgenden Umständen widerrufen werden kann:"

def art5a_9_a : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 9 Buchst. a"
  "auf ausdrückliches Ersuchen des Nutzers,"

def art5a_9_b : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 9 Buchst. b"
  "wenn die Sicherheit der europäischen Brieftasche für die Digitale Identität kompromittiert \
  worden ist,"

def art5a_9_c : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 9 Buchst. c"
  "nach dem Tod des Nutzers oder der Einstellung der Tätigkeit der juristischen Person."

def art5a_13 : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 13"
  "Die Ausstellung, die Verwendung und der Widerruf von europäischen Brieftaschen für die Digitale \
  Identität erfolgt für alle natürlichen Personen kostenlos."

def art5a_15 : Zitat := zitat "02014R0910-20241018" "Art. 5a Abs. 15"
  "Die Nutzung von europäischen Brieftaschen für die Digitale Identität ist freiwillig. Natürliche \
  oder juristische Personen, die die europäische Brieftasche für die Digitale Identität nicht \
  nutzen, dürfen in ihrem Zugang zu öffentlichen und privaten Diensten und zum Arbeitsmarkt sowie \
  in ihrer unternehmerischen Freiheit in keiner Weise eingeschränkt oder benachteiligt werden. Der \
  Zugang zu öffentlichen und privaten Diensten muss weiterhin über andere bestehende \
  Identifizierungs- und Authentifizierungsmittel möglich sein."

def art5b_3 : Zitat := zitat "02014R0910-20241018" "Art. 5b Abs. 3"
  "Vertrauende Beteiligte dürfen von Nutzern keine anderen Daten als die Daten verlangen, die gemäß \
  Absatz 2 Buchstabe c angegeben wurden."

def art5b_9 : Zitat := zitat "02014R0910-20241018" "Art. 5b Abs. 9"
  "Vertrauende Beteiligte dürfen die Verwendung von Pseudonymen nicht verweigern, wenn die \
  Identifizierung des Nutzers nicht im Unionsrecht oder im nationalen Recht vorgeschrieben ist."

def art5c_4 : Zitat := zitat "02014R0910-20241018" "Art. 5c Abs. 4"
  "Die Zertifizierung gemäß Absatz 1 gilt für einen Zeitraum von bis zu fünf Jahren, sofern alle \
  zwei Jahre eine Schwachstellenbeurteilung durchgeführt wird. Wird eine Schwachstelle festgestellt \
  und nicht zeitnah behoben, so wird die Zertifizierung aufgehoben."

def art5e_1_uabs2 : Zitat := zitat "02014R0910-20241018" "Art. 5e Abs. 1 Unterabs. 2"
  "Wenn dies durch die Schwere der in Unterabsatz 1 genannten Sicherheitsverletzung oder \
  -beeinträchtigung gerechtfertigt ist, entzieht der Mitgliedstaat europäische Brieftaschen für \
  die Digitale Identität unverzüglich."

def art5e_2 : Zitat := zitat "02014R0910-20241018" "Art. 5e Abs. 2"
  "Wird die in Absatz 1 Unterabsatz 1 dieses Artikels genannte Sicherheitsverletzung oder \
  -beeinträchtigung nicht innerhalb von drei Monaten nach der Aussetzung behoben, so entzieht der \
  Mitgliedstaat, der die europäischen Brieftaschen für die Digitale Identität bereitgestellt hat, \
  europäische Brieftaschen für die Digitale Identität und widerruft deren Gültigkeit."

def art5f_1 : Zitat := zitat "02014R0910-20241018" "Art. 5f Abs. 1"
  "Verlangen Mitgliedstaaten für den Zugang zu einem von einer öffentlichen Stelle erbrachten \
  Online-Dienst eine elektronische Identifizierung und Authentifizierung, so akzeptieren sie auch \
  europäische Brieftaschen für die Digitale Identität, die gemäß dieser Verordnung bereitgestellt \
  werden."

def art5f_2_ausnahme : Zitat := zitat "02014R0910-20241018" "Art. 5f Abs. 2"
  "Sind private vertrauende Beteiligte, die Dienste erbringen — mit Ausnahme von Kleinst- und \
  kleinen Unternehmen im Sinne von Artikel 2 des Anhangs der Empfehlung 2003/361/EG der Kommission"

def art5f_2_pflicht : Zitat := zitat "02014R0910-20241018" "Art. 5f Abs. 2"
  "nach Unionsrecht oder nationalem Recht verpflichtet, eine Online-Identifizierung mit starker \
  Nutzerauthentifizierung vorzunehmen, oder ist eine Online-Identifizierung mit starker \
  Nutzerauthentifizierung vertraglich vorgeschrieben"

def art5f_2_frist : Zitat := zitat "02014R0910-20241018" "Art. 5f Abs. 2"
  "so akzeptieren diese privaten vertrauenden Beteiligten hierfür spätestens 36 Monate nach dem Tag \
  des Inkrafttretens der Durchführungsrechtsakte gemäß Artikel 5a Absatz 23 und Artikel 5c Absatz 6 \
  und nur auf das freiwilliges Verlangen des Nutzers auch europäische Brieftaschen für die Digitale \
  Identität, die gemäß dieser Verordnung bereitgestellt werden."

def art5f_3 : Zitat := zitat "02014R0910-20241018" "Art. 5f Abs. 3"
  "so akzeptieren und erleichtern sie hierfür auch die Verwendung von europäischen Brieftaschen für \
  die Digitale Identität, die gemäß dieser Verordnung zur Nutzerauthentifizierung bereitgestellt \
  werden, und zwar nur auf freiwilliges Verlangen des Nutzers und nur mit den Mindestdaten, die für \
  den spezifischen Online-Dienst, für den die Authentifizierung verlangt wird, erforderlich sind."

/-! ## Art. 5a Abs. 1: Bereitstellung -/

/-- Ist die Frist zur Bereitstellung mindestens einer Brieftasche abgelaufen? Eingabe: volle
    Monate seit Inkrafttreten der Durchführungsrechtsakte nach Abs. 23 und Art. 5c Abs. 6. -/
def bereitstellungsfristAbgelaufen (monate : Nat) : Ergebnis := fristAbgelaufen 24 monate

/-- Verstößt ein Mitgliedstaat gegen Abs. 1? Nur wenn er keine Brieftasche bereitgestellt hat
    und die Frist abgelaufen ist. -/
def verstoesstGegenBereitstellung (bereitgestellt : Bool) (monate : Nat) : Ergebnis :=
  if bereitgestellt then .nein else bereitstellungsfristAbgelaufen monate

example : verstoesstGegenBereitstellung false 12 = .nein := by decide
example : verstoesstGegenBereitstellung false 24 = .offen := by decide
example : verstoesstGegenBereitstellung false 25 = .ja := by decide
example : verstoesstGegenBereitstellung true 40 = .nein := by decide

/-! ## Art. 5a Abs. 13 und Abs. 5 Buchst. g: Kostenfreiheit -/

/-- Vorgänge rund um die Brieftasche. -/
inductive Vorgang where
  | ausstellung
  | verwendung
  | widerruf
  /-- z. B. nationale Zusatzfunktion nach Abs. 7 -/
  | sonstiger
deriving DecidableEq, Repr

/-- Darf der Mitgliedstaat oder der Anbieter der Brieftasche für den Vorgang ein Entgelt
    verlangen? Für natürliche Personen bei Ausstellung, Verwendung und Widerruf `nein`. Sonst trifft
    Abs. 13 keine Aussage. Ob Abs. 13 auch vertrauenden Beteiligten verbietet, für die Verwendung
    der Brieftasche bei ihnen ein Entgelt zu verlangen, sagt der Wortlaut nicht eindeutig; das
    Modell beschränkt sich auf den Bereitsteller (engere Lesart). -/
def entgeltZulaessig (p : Person) (v : Vorgang) : Ergebnis :=
  match p, v with
  | .natuerlich, .ausstellung => .nein
  | .natuerlich, .verwendung => .nein
  | .natuerlich, .widerruf => .nein
  | _, _ => .offen

theorem kostenlos_fuer_natuerliche (v : Vorgang) (h : v ≠ .sonstiger) :
    entgeltZulaessig .natuerlich v = .nein := by
  cases v <;> first | rfl | exact absurd rfl h

/-- Grenzfall: Ein Unternehmen, das eine Brieftasche für juristische Personen nutzt, kann sich
    nicht auf Abs. 13 berufen. -/
example : entgeltZulaessig .juristisch .ausstellung = .offen := rfl

/-- Zweck einer qualifizierten Signatur. -/
inductive Zweck where
  | nichtgewerblich
  | gewerblich
deriving DecidableEq, Repr

/-- Darf ein Entgelt für das Unterzeichnen mit qualifizierter Signatur über die Brieftasche
    verlangt werden? Für natürliche Personen zu nichtgewerblichen Zwecken: `nein`. Zu
    gewerblichen Zwecken ebenfalls `nein`, solange der Mitgliedstaat keine Beschränkung nach
    Unterabs. 2 vorsieht; hat er eine vorgesehen, hängt es an ihrer Verhältnismäßigkeit und
    Ausgestaltung (`offen`). Für juristische Personen gilt Buchst. g nicht (`offen`). -/
def qesEntgeltZulaessig (p : Person) (z : Zweck) (beschraenkungVorgesehen : Bool) : Ergebnis :=
  match p, z with
  | .juristisch, _ => .offen
  | .natuerlich, .nichtgewerblich => .nein
  | .natuerlich, .gewerblich => if beschraenkungVorgesehen then .offen else .nein

theorem qes_privat_stets_kostenlos (b : Bool) :
    qesEntgeltZulaessig .natuerlich .nichtgewerblich b = .nein := rfl

/-- Beispiel: Eine Privatperson unterschreibt ihren Mietvertrag mit der Brieftasche. -/
example : qesEntgeltZulaessig .natuerlich .nichtgewerblich true = .nein := rfl
/-- Grenzfall: Eine Selbstständige signiert Rechnungen; der Mitgliedstaat hat beschränkt. -/
example : qesEntgeltZulaessig .natuerlich .gewerblich true = .offen := rfl
/-- Ohne Beschränkung bleibt auch die gewerbliche Verwendung kostenlos. -/
example : qesEntgeltZulaessig .natuerlich .gewerblich false = .nein := rfl

/-! ## Art. 5a Abs. 9: Widerruf -/

inductive Widerrufsanlass where
  /-- a) ausdrückliches Ersuchen des Nutzers -/
  | ersuchenDesNutzers
  /-- b) Sicherheit kompromittiert -/
  | kompromittiert
  /-- c) Tod des Nutzers oder Einstellung der Tätigkeit der juristischen Person -/
  | todOderEinstellung
  | sonstiger
deriving DecidableEq, Repr

/-- Muss der Mitgliedstaat sicherstellen, dass aus diesem Anlass widerrufen werden kann? -/
def widerrufMussMoeglichSein : Widerrufsanlass → Ergebnis
  | .sonstiger => .offen
  | _ => .ja

example : widerrufMussMoeglichSein .ersuchenDesNutzers = .ja := rfl
example : widerrufMussMoeglichSein .sonstiger = .offen := rfl

/-! ## Art. 5a Abs. 15: Freiwilligkeit -/

/-- Maßnahmen gegenüber Personen, die die Brieftasche nicht nutzen. -/
inductive Massnahme where
  /-- Pflicht zur Nutzung der Brieftasche -/
  | nutzungspflicht
  /-- Zugang zu einem öffentlichen oder privaten Dienst nur über die Brieftasche -/
  | zugangNurUeberBrieftasche
  /-- Benachteiligung beim Zugang zu Diensten, zum Arbeitsmarkt oder in der unternehmerischen
      Freiheit (etwa höhere Gebühren, längere Wartezeiten) -/
  | benachteiligung
  /-- Angebot der Brieftasche als zusätzlicher Weg neben bestehenden Mitteln -/
  | zusaetzlichesAngebot
deriving DecidableEq, Repr

/-- Ist die Maßnahme nach Abs. 15 zulässig? Die ersten drei verbietet Abs. 15 (`nein`). Das
    zusätzliche Angebot berührt Abs. 15 nicht; seine Zulässigkeit im Übrigen bleibt `offen`. -/
def massnahmeZulaessig : Massnahme → Ergebnis
  | .zusaetzlichesAngebot => .offen
  | _ => .nein

theorem freiwilligkeit_nie_ja (m : Massnahme) : massnahmeZulaessig m ≠ .ja := by
  cases m <;> decide

/-- Beispiel: Ein Online-Händler lässt Kunden sich nur noch mit der Brieftasche ausweisen. -/
example : massnahmeZulaessig .zugangNurUeberBrieftasche = .nein := rfl
/-- Gegenbeispiel: Ein Amt bietet die Brieftasche neben dem Personalausweis-Login an. -/
example : massnahmeZulaessig .zusaetzlichesAngebot = .offen := rfl

/-! ## Art. 5b Abs. 3 und 9: vertrauende Beteiligte -/

/-- Darf der vertrauende Beteiligte diese Daten verlangen? Verlangt er etwas, das nicht in der
    Registrierung nach Abs. 2 Buchst. c angegeben ist: `nein`. Bleibt er im registrierten
    Umfang, entscheidet Abs. 3 nicht (etwa die DSGVO bleibt zu prüfen): `offen`. -/
def datenanforderungZulaessig {α : Type} [DecidableEq α] (registriert angefordert : List α) :
    Ergebnis :=
  if angefordert.all (fun d => decide (d ∈ registriert)) then .offen else .nein

/-- Beispielhafte Datenarten. -/
inductive Datum where
  | name
  | geburtsdatum
  | volljaehrig
  | anschrift
deriving DecidableEq, Repr

/-- Beispiel: Ein Online-Shop hat für die Altersprüfung nur „volljährig“ registriert und verlangt
    das Geburtsdatum. -/
example : datenanforderungZulaessig [Datum.volljaehrig] [Datum.geburtsdatum] = .nein := by decide
example : datenanforderungZulaessig [Datum.volljaehrig] [Datum.volljaehrig] = .offen := by decide
/-- Grenzfall: Teilmenge der registrierten Daten. -/
example : datenanforderungZulaessig [Datum.name, Datum.anschrift] [Datum.name] = .offen := by decide

theorem datenanforderung_nie_ja {α : Type} [DecidableEq α] (r a : List α) :
    datenanforderungZulaessig r a ≠ .ja := by
  unfold datenanforderungZulaessig
  split <;> decide

/-- Darf der vertrauende Beteiligte die Verwendung eines Pseudonyms verweigern? Eingabe: ob
    Unionsrecht oder nationales Recht die Identifizierung vorschreibt (als `Ergebnis`, weil das
    außerhalb des Modells liegt). Schreibt es sie nicht vor: `nein`. Sonst `offen`. -/
def pseudonymVerweigerungZulaessig (identifizierungVorgeschrieben : Ergebnis) : Ergebnis :=
  match identifizierungVorgeschrieben with
  | .nein => .nein
  | _ => .offen

example : pseudonymVerweigerungZulaessig .nein = .nein := rfl
/-- Grenzfall: Ob das nationale Recht Identifizierung verlangt, ist ungeklärt. -/
example : pseudonymVerweigerungZulaessig .offen = .offen := rfl
/-- Bankkonto mit gesetzlicher Identifizierungspflicht (Geldwäscherecht): Abs. 9 hilft nicht. -/
example : pseudonymVerweigerungZulaessig .ja = .offen := rfl

/-! ## Art. 5c Abs. 4: Geltungsdauer der Zertifizierung -/

/-- Gilt die Zertifizierung noch? Nach mehr als fünf Jahren (60 Monaten) `nein`. Davor hängt es
    an den Schwachstellenbeurteilungen alle zwei Jahre und an der zeitnahen Behebung festgestellter
    Schwachstellen (Wertung): `offen`. -/
def zertifizierungGilt (monateSeitZertifizierung : Nat) : Ergebnis :=
  if 60 < monateSeitZertifizierung then .nein else .offen

example : zertifizierungGilt 61 = .nein := by decide
example : zertifizierungGilt 60 = .offen := by decide
example : zertifizierungGilt 6 = .offen := by decide

/-! ## Art. 5e: Entzug nach Sicherheitsverletzung -/

/-- Muss der Mitgliedstaat die Brieftaschen entziehen? Ist die Verletzung behoben: `nein`
    (stattdessen Wiederherstellung nach Abs. 3). Ist sie mehr als drei Monate nach der Aussetzung
    nicht behoben: `ja` (Abs. 2). Davor hängt der Entzug an der Schwere der Verletzung
    (Abs. 1 Unterabs. 2, Wertung): `offen`. -/
def entzugPflicht (behoben : Bool) (monateSeitAussetzung : Nat) : Ergebnis :=
  if behoben then .nein
  else if 3 < monateSeitAussetzung then .ja
  else .offen

example : entzugPflicht false 4 = .ja := by decide
example : entzugPflicht false 2 = .offen := by decide
/-- Grenzfall: genau drei volle Monate; der Fristablauf ist tagesgenau zu bestimmen. -/
example : entzugPflicht false 3 = .offen := by decide
example : entzugPflicht true 12 = .nein := by decide

/-! ## Art. 5f: Akzeptanzpflichten -/

/-- Art. 5f Abs. 1: Muss die öffentliche Stelle die Brieftasche akzeptieren? -/
def oeffentlicheAkzeptanzpflicht (verlangtElektronischeIdentifizierung : Bool) : Ergebnis :=
  if verlangtElektronischeIdentifizierung then .ja else .nein

/-- Angaben zu einem privaten vertrauenden Beteiligten. -/
structure PrivaterBeteiligter where
  /-- Starke Nutzerauthentifizierung gesetzlich oder vertraglich vorgeschrieben -/
  starkeAuthentifizierungVorgeschrieben : Bool
  /-- Kleinst- oder Kleinunternehmen nach Art. 2 des Anhangs der Empfehlung 2003/361/EG -/
  kleinstOderKlein : Bool
deriving DecidableEq, Repr

/-- Art. 5f Abs. 2: Muss der private vertrauende Beteiligte die Brieftasche akzeptieren?
    Eingaben: volle Monate seit Inkrafttreten der Durchführungsrechtsakte, Verlangen des Nutzers.
    Vor Ablauf der 36 Monate besteht die Pflicht noch nicht (`nein`), an der Grenze `offen`. -/
def privateAkzeptanzpflicht (b : PrivaterBeteiligter) (monate : Nat) (nutzerVerlangt : Bool) :
    Ergebnis :=
  if b.starkeAuthentifizierungVorgeschrieben && !b.kleinstOderKlein && nutzerVerlangt then
    fristAbgelaufen 36 monate
  else .nein

/-- Bank mit gesetzlicher starker Kundenauthentifizierung, vier Jahre nach Inkrafttreten,
    Kundin möchte die Brieftasche nutzen. -/
example : privateAkzeptanzpflicht ⟨true, false⟩ 48 true = .ja := by decide
/-- Ausnahme: Kleinunternehmen. -/
example : privateAkzeptanzpflicht ⟨true, true⟩ 48 true = .nein := by decide
/-- Nur auf freiwilliges Verlangen des Nutzers. -/
example : privateAkzeptanzpflicht ⟨true, false⟩ 48 false = .nein := by decide
/-- Grenzfälle an der 36-Monats-Frist. -/
example : privateAkzeptanzpflicht ⟨true, false⟩ 35 true = .nein := by decide
example : privateAkzeptanzpflicht ⟨true, false⟩ 36 true = .offen := by decide
example : privateAkzeptanzpflicht ⟨true, false⟩ 37 true = .ja := by decide
/-- Ohne Pflicht zur starken Authentifizierung keine Akzeptanzpflicht nach Abs. 2. -/
example : privateAkzeptanzpflicht ⟨false, false⟩ 48 true = .nein := by decide

/-- Art. 5f Abs. 3: Muss eine sehr große Online-Plattform die Brieftasche akzeptieren und ihre
    Verwendung erleichtern? Die Datenminimierung („nur mit den Mindestdaten“) begrenzt den Umfang
    und ist hier nicht Teil der Prüfung. -/
def plattformAkzeptanzpflicht (sehrGrossePlattform verlangtAuthentifizierung nutzerVerlangt : Bool) :
    Ergebnis :=
  if sehrGrossePlattform && verlangtAuthentifizierung && nutzerVerlangt then .ja else .nein

theorem plattform_nur_auf_verlangen (a b : Bool) : plattformAkzeptanzpflicht a b false = .nein := by
  cases a <;> cases b <;> rfl

example : plattformAkzeptanzpflicht true true true = .ja := rfl
/-- Grenzfall: Online-Plattform, die nicht als sehr groß benannt ist. -/
example : plattformAkzeptanzpflicht false true true = .nein := rfl

end EuLawLean.eIDAS
