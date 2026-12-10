import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Rechtswirkung elektronischer Signaturen (Art. 25 eIDAS-VO)

Fassung: konsolidierte Fassung vom 18. 10. 2024 (`02014R0910-20241018`), also nach der
Änderung durch die Verordnung (EU) 2024/1183. Art. 25 Abs. 3 (Anerkennung qualifizierter
Signaturen in allen Mitgliedstaaten) ist in dieser Fassung gestrichen.

Modelliert:
* Abs. 2: Eine qualifizierte elektronische Signatur hat die Wirkung einer handschriftlichen
  Unterschrift.
* Abs. 1: Die Rechtswirkung darf einer elektronischen Signatur nicht *allein* deshalb
  abgesprochen werden, weil sie elektronisch oder nicht qualifiziert ist.

Das gemeinsame Muster der Art. 25, 35, 41, 43, 45b, 45i, 45k und 46 steht in
`Rechtswirkung.lean`; dort binden `signatur_wie_art25_abs1` und `signatur_wie_art25_abs2` dieses
Modell an das allgemeine. Die Einstufung einfach, fortgeschritten, qualifiziert nach Art. 3 Nr. 11,
12 und Art. 26 steht in `Stufen.lean`.

Nicht modelliert: Ob eine einfache oder fortgeschrittene Signatur im Einzelfall eine
Formvorschrift erfüllt, regelt das nationale Recht (für Deutschland etwa § 126a BGB); das
Modell antwortet dort `offen`. Beweiswürdigung im Einzelfall.
-/

namespace EuLawLean.eIDAS

open EuLawLean

/-- Die eIDAS-VO in der modellierten Fassung. -/
def eidasVO : Rechtsakt where
  celex := "02014R0910-20241018"
  kurz := "eIDAS-VO"
  titel := "Verordnung (EU) Nr. 910/2014 über elektronische Identifizierung und Vertrauensdienste \
    für elektronische Transaktionen im Binnenmarkt"
  fassung := "konsolidierte Fassung vom 18. 10. 2024"

def art25_1 : Zitat := zitat "02014R0910-20241018" "Art. 25 Abs. 1"
  "Einer elektronischen Signatur darf die Rechtswirkung und die Zulässigkeit als Beweismittel in \
  Gerichtsverfahren nicht allein deshalb abgesprochen werden, weil sie in elektronischer Form \
  vorliegt oder weil sie die Anforderungen an qualifizierte elektronische Signaturen nicht erfüllt."

def art25_2 : Zitat := zitat "02014R0910-20241018" "Art. 25 Abs. 2"
  "Eine qualifizierte elektronische Signatur hat die gleiche Rechtswirkung wie eine handschriftliche \
  Unterschrift."

/-- Stufen der elektronischen Signatur (Art. 3 Nr. 10 bis 12). -/
inductive Signaturart where
  | einfach
  | fortgeschritten
  | qualifiziert
deriving DecidableEq, Repr

/-- Art. 25 Abs. 2: Hat die Signatur die Rechtswirkung einer handschriftlichen Unterschrift?
    Für nicht qualifizierte Signaturen entscheidet die eIDAS-VO das nicht. -/
def gleichwertigHandschriftlich : Signaturart → Ergebnis
  | .qualifiziert => .ja
  | _ => .offen

/-- Gründe, aus denen einer elektronischen Signatur die Rechtswirkung abgesprochen wird. -/
inductive Ablehnungsgrund where
  /-- Die Signatur liegt in elektronischer Form vor. -/
  | elektronischeForm
  /-- Die Signatur erfüllt nicht die Anforderungen an qualifizierte Signaturen. -/
  | nichtQualifiziert
  /-- Ein anderer Grund (z. B. Zweifel an der Echtheit, nationale Formvorschrift). -/
  | sonstiger
deriving DecidableEq, Repr

/-- Nach Art. 25 Abs. 1 unzulässige Gründe. -/
def Ablehnungsgrund.unzulaessig : Ablehnungsgrund → Bool
  | .sonstiger => false
  | _ => true

/-- Art. 25 Abs. 1: Ist die Ablehnung mit diesen Gründen zulässig? Stützt sie sich nur auf
    unzulässige Gründe, lautet die Antwort `nein`. Trägt ein anderer Grund, entscheidet die
    eIDAS-VO nicht (`offen`). Ohne Grund ist der Fall nicht modelliert (`offen`). -/
def ablehnungZulaessig (gruende : List Ablehnungsgrund) : Ergebnis :=
  if gruende ≠ [] ∧ gruende.all Ablehnungsgrund.unzulaessig then .nein else .offen

theorem qes_gleichwertig : gleichwertigHandschriftlich .qualifiziert = .ja := rfl

theorem nur_qes_bestimmt (s : Signaturart) :
    (gleichwertigHandschriftlich s).bestimmt = true ↔ s = .qualifiziert := by
  cases s <;> decide

theorem allein_elektronisch_unzulaessig :
    ablehnungZulaessig [.elektronischeForm] = .nein := by decide

theorem beide_gruende_unzulaessig :
    ablehnungZulaessig [.elektronischeForm, .nichtQualifiziert] = .nein := by decide

/-- Kommt ein anderer Grund hinzu, entscheidet Art. 25 Abs. 1 nicht mehr. -/
theorem sonstiger_grund_offen (gs : List Ablehnungsgrund) :
    ablehnungZulaessig (.sonstiger :: gs) = .offen := by
  simp [ablehnungZulaessig, Ablehnungsgrund.unzulaessig]

/-- Art. 25 Abs. 1 bejaht nie eine Ablehnung: Das Modell gibt nur `nein` oder `offen`. -/
theorem nie_ja (gs : List Ablehnungsgrund) : ablehnungZulaessig gs ≠ .ja := by
  unfold ablehnungZulaessig
  split <;> decide

end EuLawLean.eIDAS
