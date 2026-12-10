import EuLawLean.eIDAS.Signaturwirkung

/-!
# Rechtswirkung elektronischer Vertrauensdienste: das gemeinsame Muster

Fassung: eIDAS-VO (EU) Nr. 910/2014, konsolidierte Fassung vom 18. 10. 2024
(`02014R0910-20241018`), also nach der Änderung durch die Verordnung (EU) 2024/1183.

Acht Bestimmungen folgen demselben Bauplan:

| Artikel | Gegenstand | Abs. 1: nicht allein wegen … abzusprechen | Abs. 2: qualifizierte Wirkung |
|---|---|---|---|
| Art. 25 | elektronische Signatur | elektronische Form, nicht qualifiziert | wie handschriftliche Unterschrift |
| Art. 35 | elektronisches Siegel | elektronische Form, nicht qualifiziert | Vermutung: Unversehrtheit, Herkunft |
| Art. 41 | elektronischer Zeitstempel | elektronische Form, nicht qualifiziert | Vermutung: Datum und Zeit, Unversehrtheit |
| Art. 43 | elektronisches Einschreiben | elektronische Form, nicht qualifiziert | Vermutung: Unversehrtheit, Absendung, Empfang, Datum und Zeit |
| Art. 45b | elektronische Attributsbescheinigung | elektronische Form, nicht qualifiziert | wie Papierbescheinigung (auch Bescheinigung einer öffentlichen Stelle für eine authentische Quelle) |
| Art. 45i | elektronische Archivierung | elektronische Form, nicht qualifiziert archiviert | Vermutung: Unversehrtheit, Herkunft |
| Art. 45k | elektronisches Journal | elektronische Form, nicht qualifiziert | Vermutung: Reihenfolge, Unversehrtheit |
| Art. 46 | elektronisches Dokument | nur elektronische Form | keine |

Modelliert:
* Abs. 1 als Nichtdiskriminierung: Stützt sich das Absprechen von Rechtswirkung oder
  Beweiszulässigkeit nur auf die geschützten Gründe, ist es unzulässig (`nein`). Kommt ein
  anderer Grund hinzu, entscheidet die eIDAS-VO nicht (`offen`). Der übergreifende Satz
  `absprechen_nie_ja` zeigt, dass keine dieser Bestimmungen ein Absprechen je erlaubt.
* Abs. 2 als Rechtsfolge der qualifizierten Stufe: Die eIDAS-VO ordnet die genannte Wirkung an
  (`ja`). Für nicht qualifizierte Gegenstände und für nicht genannte Wirkungen schweigt sie; ob
  das nationale Recht dieselbe Wirkung vorsieht, bleibt `offen`. Ein `nein` gibt es deshalb nicht.
* Art. 45b Abs. 2: Auch eine Attributsbescheinigung, die von oder im Namen einer für eine
  authentische Quelle zuständigen öffentlichen Stelle ausgestellt wird, hat die Wirkung einer
  Papierbescheinigung.
* `Signaturwirkung.lean` ist der Sonderfall `Gegenstand.signatur`; die Sätze
  `signatur_wie_art25_abs1` und `signatur_wie_art25_abs2` binden beide Modelle aneinander.

Nicht modelliert: Wie stark die Vermutungen wirken und wie sie widerlegt werden können, sagt
die Verordnung nicht; das regelt das nationale Verfahrensrecht. Ob ein nicht qualifizierter
Gegenstand im Einzelfall eine Formvorschrift erfüllt oder beweiskräftig ist (Beweiswürdigung),
ist nationales Recht (`offen`). Die zeitliche Begrenzung der Archivierungsvermutung auf den
Bewahrungszeitraum (Art. 45i Abs. 2) wird nur dokumentiert. Art. 45b Abs. 3 (Anerkennung in allen
Mitgliedstaaten) und Art. 45c sind nicht modelliert.
-/

namespace EuLawLean.eIDAS

open EuLawLean

def art35_1 : Zitat := zitat "02014R0910-20241018" "Art. 35 Abs. 1"
  "Einem elektronischen Siegel darf die Rechtswirkung und die Zulässigkeit als Beweismittel in \
  Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil es in einer elektronischen Form \
  vorliegt oder nicht die Anforderungen an qualifizierte elektronische Siegel erfüllt."

def art35_2 : Zitat := zitat "02014R0910-20241018" "Art. 35 Abs. 2"
  "Für ein qualifiziertes elektronisches Siegel gilt die Vermutung der Unversehrtheit der Daten und \
  der Richtigkeit der Herkunftsangabe der Daten, mit denen das qualifizierte elektronische Siegel \
  verbunden ist."

def art41_1 : Zitat := zitat "02014R0910-20241018" "Art. 41 Abs. 1"
  "Einem elektronischen Zeitstempel darf die Rechtswirkung und die Zulässigkeit als Beweismittel in \
  Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil er in elektronischer Form \
  vorliegt oder nicht die Anforderungen an qualifizierte elektronische Zeitstempel erfüllt."

def art41_2 : Zitat := zitat "02014R0910-20241018" "Art. 41 Abs. 2"
  "Für qualifizierte elektronische Zeitstempel gilt die Vermutung der Richtigkeit des Datums und \
  der Zeit, die darin angegeben sind, sowie der Unversehrtheit der mit dem Datum und der Zeit \
  verbundenen Daten."

def art43_1 : Zitat := zitat "02014R0910-20241018" "Art. 43 Abs. 1"
  "Daten, die mittels eines Dienstes für die Zustellung elektronischer Einschreiben abgesendet und \
  empfangen werden, darf die Rechtswirkung und die Zulässigkeit als Beweismittel in \
  Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil sie in elektronischer Form \
  vorliegen oder weil die Anforderungen an qualifizierte Dienste für die Zustellung \
  elektronischer Einschreiben nicht erfüllt sind."

def art43_2 : Zitat := zitat "02014R0910-20241018" "Art. 43 Abs. 2"
  "Für Daten, die mittels eines qualifizierten Dienstes für die Zustellung elektronischer \
  Einschreiben abgesendet und empfangen werden, gilt die Vermutung der Unversehrtheit der Daten, \
  der Absendung dieser Daten durch den identifizierten Absender und des Empfangs der Daten durch \
  den identifizierten Empfänger und der Korrektheit des Datums und der Uhrzeit der Absendung und \
  des Empfangs, wie sie von dem qualifizierten Dienst für die Zustellung elektronischer \
  Einschreiben angegeben werden."

def art45b_1 : Zitat := zitat "02014R0910-20241018" "Art. 45b Abs. 1"
  "Einer elektronischen Attributsbescheinigung darf die Rechtswirkung oder die Zulässigkeit als \
  Beweismittel in Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil sie in \
  elektronischer Form vorliegt oder nicht die Anforderungen an qualifizierte elektronische \
  Attributsbescheinigungen erfüllt."

def art45b_2 : Zitat := zitat "02014R0910-20241018" "Art. 45b Abs. 2"
  "Eine qualifizierte elektronische Attributsbescheinigung und Attributsbescheinigungen, die von \
  oder im Namen einer für eine authentische Quelle zuständigen öffentlichen Stelle ausgestellt \
  werden, haben dieselbe Rechtswirkung wie rechtmäßig ausgestellte Bescheinigungen in Papierform."

def art45i_1 : Zitat := zitat "02014R0910-20241018" "Art. 45i Abs. 1"
  "Elektronischen Daten und elektronischen Dokumenten, die mittels eines elektronischen \
  Archivierungsdienstes aufbewahrt werden, darf die Rechtswirkung oder die Zulässigkeit als \
  Beweismittel in Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil sie in \
  elektronischer Form vorliegen oder weil sie nicht mittels eines qualifizierten elektronischen \
  Archivierungsdienstes aufbewahrt werden."

def art45i_2 : Zitat := zitat "02014R0910-20241018" "Art. 45i Abs. 2"
  "Für elektronische Daten und elektronische Dokumente, die mittels eines qualifizierten \
  elektronischen Archivierungsdienstes aufbewahrt werden, gilt die Vermutung der Unversehrtheit \
  und der Richtigkeit der Herkunftsangabe für den Zeitraum der Bewahrung durch den qualifizierten \
  Vertrauensdiensteanbieter."

def art45k_1 : Zitat := zitat "02014R0910-20241018" "Art. 45k Abs. 1"
  "Einem elektronischen Journal darf die Rechtswirkung oder die Zulässigkeit als Beweismittel in \
  Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil es in elektronischer Form \
  vorliegt oder die Anforderungen an qualifizierte elektronische Journale nicht erfüllt."

def art45k_2 : Zitat := zitat "02014R0910-20241018" "Art. 45k Abs. 2"
  "Für Datensätze in einem qualifizierten elektronischen Journal gilt die Vermutung der eindeutigen \
  und genauen fortlaufenden chronologischen Reihenfolge und der Unversehrtheit."

def art46 : Zitat := zitat "02014R0910-20241018" "Art. 46"
  "Einem elektronischen Dokument darf die Rechtswirkung und die Zulässigkeit als Beweismittel in \
  Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil es in elektronischer Form \
  vorliegt."

/-- Die Gegenstände, deren Rechtswirkung die eIDAS-VO nach demselben Muster regelt. -/
inductive Gegenstand where
  /-- Art. 25 -/
  | signatur
  /-- Art. 35 -/
  | siegel
  /-- Art. 41 -/
  | zeitstempel
  /-- Art. 43 -/
  | einschreiben
  /-- Art. 45b -/
  | attributsbescheinigung
  /-- Art. 45i -/
  | archivierung
  /-- Art. 45k -/
  | journal
  /-- Art. 46 -/
  | dokument
deriving DecidableEq, Repr

namespace Gegenstand

def alle : List Gegenstand :=
  [signatur, siegel, zeitstempel, einschreiben, attributsbescheinigung, archivierung, journal,
   dokument]

theorem mem_alle (g : Gegenstand) : g ∈ alle := by cases g <;> decide

/-- Fundstelle der Nichtdiskriminierungsregel. -/
def nichtdiskriminierung : Gegenstand → Zitat
  | signatur => art25_1
  | siegel => art35_1
  | zeitstempel => art41_1
  | einschreiben => art43_1
  | attributsbescheinigung => art45b_1
  | archivierung => art45i_1
  | journal => art45k_1
  | dokument => art46

/-- Fundstelle der Wirkung der qualifizierten Stufe, falls es eine gibt. -/
def qualifizierteFolge : Gegenstand → Option Zitat
  | signatur => some art25_2
  | siegel => some art35_2
  | zeitstempel => some art41_2
  | einschreiben => some art43_2
  | attributsbescheinigung => some art45b_2
  | archivierung => some art45i_2
  | journal => some art45k_2
  | dokument => none

end Gegenstand

/-! ## Abs. 1: Nichtdiskriminierung -/

/-- Welche Ablehnungsgründe die jeweilige Bestimmung ausschließt. Art. 46 kennt keine
    qualifizierte Stufe und schützt deshalb nur gegen den Grund der elektronischen Form. -/
def geschuetzterGrund : Gegenstand → Ablehnungsgrund → Bool
  | _, .elektronischeForm => true
  | .dokument, .nichtQualifiziert => false
  | _, .nichtQualifiziert => true
  | _, .sonstiger => false

/-- Ist das Absprechen der Rechtswirkung oder der Zulässigkeit als Beweismittel mit diesen
    Gründen zulässig? Nur geschützte Gründe: `nein`. Sonst entscheidet die eIDAS-VO nicht. -/
def absprechenZulaessig (g : Gegenstand) (gruende : List Ablehnungsgrund) : Ergebnis :=
  if gruende ≠ [] ∧ gruende.all (geschuetzterGrund g) then .nein else .offen

/-- Übergreifender Satz: Keine der acht Bestimmungen erlaubt je, einem Gegenstand die
    Rechtswirkung abzusprechen. Sie verbieten nur, und nur für bestimmte Gründe. -/
theorem absprechen_nie_ja (g : Gegenstand) (gs : List Ablehnungsgrund) :
    absprechenZulaessig g gs ≠ .ja := by
  unfold absprechenZulaessig
  split <;> decide

/-- Übergreifender Satz: Allein die elektronische Form trägt bei keinem Gegenstand. -/
theorem allein_elektronisch_nie (g : Gegenstand) :
    absprechenZulaessig g [.elektronischeForm] = .nein := by
  cases g <;> decide

/-- Das Fehlen der qualifizierten Stufe trägt bei allen Gegenständen außer dem Dokument nicht. -/
theorem nicht_qualifiziert_geschuetzt (g : Gegenstand) (h : g ≠ .dokument) :
    absprechenZulaessig g [.nichtQualifiziert] = .nein := by
  cases g <;> first | decide | exact absurd rfl h

/-- Grenzfall Art. 46: Für elektronische Dokumente gibt es keine qualifizierte Stufe; ein
    darauf gestützter Einwand fällt nicht unter Art. 46. -/
theorem dokument_nicht_qualifiziert_offen :
    absprechenZulaessig .dokument [.nichtQualifiziert] = .offen := by decide

/-- Kommt ein anderer Grund hinzu, entscheidet keine der Bestimmungen. -/
theorem sonstiger_grund_offen_allgemein (g : Gegenstand) (gs : List Ablehnungsgrund) :
    absprechenZulaessig g (.sonstiger :: gs) = .offen := by
  simp [absprechenZulaessig, geschuetzterGrund]

/-- Ohne Begründung ist der Fall nicht modelliert. -/
theorem ohne_grund_offen (g : Gegenstand) : absprechenZulaessig g [] = .offen := by
  simp [absprechenZulaessig]

theorem geschuetzt_signatur_eq : geschuetzterGrund .signatur = Ablehnungsgrund.unzulaessig := by
  funext a; cases a <;> rfl

/-- Das allgemeine Muster stimmt für Signaturen mit dem Modell von Art. 25 Abs. 1 überein. -/
theorem signatur_wie_art25_abs1 (gs : List Ablehnungsgrund) :
    absprechenZulaessig .signatur gs = ablehnungZulaessig gs := by
  simp only [absprechenZulaessig, ablehnungZulaessig, geschuetzt_signatur_eq]

/-! ## Abs. 2: Wirkung der qualifizierten Stufe -/

/-- Ausprägung des Gegenstands. -/
inductive Auspraegung where
  /-- nicht qualifiziert -/
  | nichtQualifiziert
  /-- qualifiziert (bzw. mit einem qualifizierten Dienst übermittelt oder archiviert) -/
  | qualifiziert
  /-- Attributsbescheinigung von oder im Namen einer für eine authentische Quelle zuständigen
      öffentlichen Stelle (Art. 3 Nr. 46, Art. 45b Abs. 2) -/
  | oeffentlicheStelle
deriving DecidableEq, Repr

/-- Inhalte der gesetzlichen Vermutungen. -/
inductive Vermutungsinhalt where
  | unversehrtheit
  /-- Richtigkeit der Herkunftsangabe -/
  | herkunft
  /-- Richtigkeit von Datum und Zeit -/
  | datumZeit
  /-- Absendung durch den identifizierten Absender -/
  | absendung
  /-- Empfang durch den identifizierten Empfänger -/
  | empfang
  /-- eindeutige und genaue fortlaufende chronologische Reihenfolge -/
  | reihenfolge
deriving DecidableEq, Repr

/-- Rechtswirkungen, die die eIDAS-VO qualifizierten Gegenständen beilegt. -/
inductive Wirkung where
  | wieHandschriftlich
  | wiePapierbescheinigung
  | vermutung (inhalt : Vermutungsinhalt)
deriving DecidableEq, Repr

/-- Abs. 2 der jeweiligen Bestimmung. -/
def wirkungen : Gegenstand → List Wirkung
  | .signatur => [.wieHandschriftlich]
  | .siegel => [.vermutung .unversehrtheit, .vermutung .herkunft]
  | .zeitstempel => [.vermutung .datumZeit, .vermutung .unversehrtheit]
  | .einschreiben =>
      [.vermutung .unversehrtheit, .vermutung .absendung, .vermutung .empfang,
       .vermutung .datumZeit]
  | .attributsbescheinigung => [.wiePapierbescheinigung]
  | .archivierung => [.vermutung .unversehrtheit, .vermutung .herkunft]
  | .journal => [.vermutung .reihenfolge, .vermutung .unversehrtheit]
  | .dokument => []

/-- Löst die Ausprägung die Wirkung des Abs. 2 aus? -/
def privilegiert : Gegenstand → Auspraegung → Bool
  | .dokument, _ => false
  | _, .qualifiziert => true
  | .attributsbescheinigung, .oeffentlicheStelle => true
  | _, _ => false

/-- Ordnet die eIDAS-VO diese Wirkung an? `ja`, wenn die Ausprägung privilegiert ist und
    Abs. 2 die Wirkung nennt; sonst schweigt die Verordnung (`offen`). -/
def hatWirkung (g : Gegenstand) (a : Auspraegung) (w : Wirkung) : Ergebnis :=
  if privilegiert g a = true ∧ w ∈ wirkungen g then .ja else .offen

theorem hatWirkung_nie_nein (g : Gegenstand) (a : Auspraegung) (w : Wirkung) :
    hatWirkung g a w ≠ .nein := by
  unfold hatWirkung
  split <;> decide

theorem hatWirkung_bestimmt_iff (g : Gegenstand) (a : Auspraegung) (w : Wirkung) :
    (hatWirkung g a w).bestimmt = true ↔ privilegiert g a = true ∧ w ∈ wirkungen g := by
  unfold hatWirkung
  split <;> simp_all [Ergebnis.bestimmt]

/-- Übergreifender Satz: Jede Vermutung, die die Verordnung anordnet, umfasst die
    Unversehrtheit der Daten. -/
theorem vermutung_umfasst_unversehrtheit (g : Gegenstand) (v : Vermutungsinhalt)
    (h : Wirkung.vermutung v ∈ wirkungen g) :
    Wirkung.vermutung .unversehrtheit ∈ wirkungen g := by
  cases g <;> cases v <;> simp_all [wirkungen]

/-- Das elektronische Dokument hat keine qualifizierte Stufe und keine besondere Wirkung. -/
theorem dokument_ohne_wirkung (a : Auspraegung) (w : Wirkung) :
    hatWirkung .dokument a w = .offen := by
  simp [hatWirkung, privilegiert]

/-- Übersetzung der Signaturstufen in die Ausprägung. -/
def Signaturart.auspraegung : Signaturart → Auspraegung
  | .qualifiziert => .qualifiziert
  | _ => .nichtQualifiziert

/-- Das allgemeine Muster stimmt für Signaturen mit dem Modell von Art. 25 Abs. 2 überein. -/
theorem signatur_wie_art25_abs2 (s : Signaturart) :
    hatWirkung .signatur s.auspraegung .wieHandschriftlich = gleichwertigHandschriftlich s := by
  cases s <;> decide

/-! ## Beispiele und Grenzfälle -/

/-- Qualifiziertes Siegel einer Behörde: Unversehrtheit und Herkunft werden vermutet. -/
example : hatWirkung .siegel .qualifiziert (.vermutung .herkunft) = .ja := by decide

/-- Nicht qualifiziertes Siegel: Die eIDAS-VO ordnet keine Vermutung an. -/
example : hatWirkung .siegel .nichtQualifiziert (.vermutung .unversehrtheit) = .offen := by decide

/-- Grenzfall: Auch ein qualifiziertes Siegel begründet keine Vermutung über den Zeitpunkt;
    dafür ist der qualifizierte Zeitstempel da. -/
example : hatWirkung .siegel .qualifiziert (.vermutung .datumZeit) = .offen := by decide
example : hatWirkung .zeitstempel .qualifiziert (.vermutung .datumZeit) = .ja := by decide

/-- Grenzfall: Ein qualifizierter Zeitstempel belegt nicht, von wem die Daten stammen. -/
example : hatWirkung .zeitstempel .qualifiziert (.vermutung .herkunft) = .offen := by decide

/-- Qualifiziertes Einschreiben: Empfang durch den identifizierten Empfänger wird vermutet. -/
example : hatWirkung .einschreiben .qualifiziert (.vermutung .empfang) = .ja := by decide

/-- Attributsbescheinigung einer für eine authentische Quelle zuständigen öffentlichen Stelle
    wirkt wie eine Papierbescheinigung, auch ohne qualifiziert zu sein. -/
example : hatWirkung .attributsbescheinigung .oeffentlicheStelle .wiePapierbescheinigung = .ja := by
  decide

/-- Grenzfall: Die Ausprägung „öffentliche Stelle“ gibt es nur bei Attributsbescheinigungen. -/
example : hatWirkung .siegel .oeffentlicheStelle (.vermutung .herkunft) = .offen := by decide

/-- Ein Gericht weist eine E-Mail als Beweismittel nur deshalb zurück, weil sie elektronisch
    ist: unzulässig nach Art. 46. -/
example : absprechenZulaessig .dokument [.elektronischeForm] = .nein := by decide

/-- Ein Zeitstempel wird zurückgewiesen, weil er elektronisch und nicht qualifiziert ist und
    weil zusätzlich Zweifel an der Zeitquelle bestehen: Die eIDAS-VO entscheidet nicht. -/
example :
    absprechenZulaessig .zeitstempel [.elektronischeForm, .nichtQualifiziert, .sonstiger] = .offen := by
  decide

end EuLawLean.eIDAS
