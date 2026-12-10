import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Begriffe und Anbieterstufen (Art. 3 DSA)

Rechtsakt: Verordnung (EU) 2022/2065 (Gesetz über digitale Dienste, DSA).
Fassung: Amtsblattfassung, ABl. L 277 vom 27. 10. 2022, S. 1 (CELEX `32022R2065`).
Eine konsolidierte Fassung mit späteren Änderungen gibt es nicht: CELLAR führt nur
`02022R2065-20221027`, also die Ausgangsfassung. Für die deutsche Sprachfassung sind Berichtigungen
erschienen (ABl. L 310 vom 1. 12. 2022, S. 17; ABl. L 2025/90880; ABl. L 2026/90109;
ABl. L 2026/90210; ABl. L 2026/90910). Sie betreffen Art. 2 Abs. 1, Art. 9 Abs. 1, Art. 10,
Art. 32 Abs. 1 UAbs. 2, Art. 35 Abs. 1 Buchst. i, Art. 56, Art. 69, Art. 92 und Erwägungsgründe.
Keine der in diesem Paket zitierten Stellen ist berichtigt; bei Art. 92 betrifft die
Berichtigung nur die Überschrift.

Modelliert:
* Art. 3 Buchst. g: die drei Arten von Vermittlungsdiensten (reine Durchleitung, Caching, Hosting).
* Art. 3 Buchst. i und k: Online-Plattform als Hostingdienst mit öffentlicher Verbreitung, mit
  der Ausnahme für unbedeutende Nebenfunktionen und deren Rückausnahme bei Umgehung.
* Art. 3 Buchst. j: Online-Suchmaschine als Vermittlungsdienst eigener Art.
* Die Anbieterstufen als Halbordnung: alle Vermittlungsdienste ⊇ Hostingdienste ⊇
  Online-Plattformen ⊇ sehr große Online-Plattformen; daneben Online-Suchmaschinen ⊇ sehr große
  Online-Suchmaschinen. Suchmaschinen sind keine Hostingdienste im Sinne der Stufenleiter.
* Dreiwertige Verknüpfung von Ergebnissen (Kleene-Logik), damit Wertungen als `offen`
  durchgereicht werden.

Nicht modelliert: Ob eine Funktion „unbedeutend“ ist und ob die Integration der Umgehung dient,
sind Wertungen; sie gehen als `Ergebnis` ein. Die Einordnung von Suchmaschinen unter Art. 3
Buchst. g (Durchleitung, Caching oder Hosting) lässt die Verordnung offen; das Modell führt sie
nur als eigene Stufe. Räumlicher Anwendungsbereich (Art. 2, „wesentliche Verbindung zur Union“)
wird vorausgesetzt.
-/

namespace EuLawLean.DSA

open EuLawLean

/-- Das Gesetz über digitale Dienste in der modellierten Fassung. -/
def dsaVO : Rechtsakt where
  celex := "32022R2065"
  kurz := "DSA"
  titel := "Verordnung (EU) 2022/2065 über einen Binnenmarkt für digitale Dienste und zur \
    Änderung der Richtlinie 2000/31/EG (Gesetz über digitale Dienste)"
  fassung := "Amtsblattfassung, ABl. L 277 vom 27. 10. 2022"

/-! ## Dreiwertige Verknüpfung -/

/-- Verneinung: `offen` bleibt `offen`. -/
def nichtE : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konjunktion nach Kleene: ein `nein` entscheidet, sonst macht ein `offen` das Ganze offen. -/
def undE : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Disjunktion nach Kleene. -/
def oderE (a b : Ergebnis) : Ergebnis := nichtE (undE (nichtE a) (nichtE b))

/-- Eine im Modell feststehende Tatsache als Ergebnis. -/
def ausBool : Bool → Ergebnis
  | true => .ja
  | false => .nein

theorem undE_ja_iff (a b : Ergebnis) : undE a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem oderE_nein_iff (a b : Ergebnis) : oderE a b = .nein ↔ a = .nein ∧ b = .nein := by
  cases a <;> cases b <;> decide

/-! ## Art. 3: Vermittlungsdienste -/

def art3_g_i : Zitat := zitat "32022R2065" "Art. 3 Buchst. g Ziff. i"
  "eine „reine Durchleitung“, die darin besteht, von einem Nutzer bereitgestellte Informationen in \
  einem Kommunikationsnetz zu übermitteln oder den Zugang zu einem Kommunikationsnetz zu vermitteln,"

def art3_g_ii : Zitat := zitat "32022R2065" "Art. 3 Buchst. g Ziff. ii"
  "eine „Caching“-Leistung, die darin besteht, von einem Nutzer bereitgestellte Informationen in \
  einem Kommunikationsnetz zu übermitteln, wobei eine automatische, zeitlich begrenzte \
  Zwischenspeicherung dieser Informationen zu dem alleinigen Zweck erfolgt, die Übermittlung der \
  Information an andere Nutzer auf deren Anfrage effizienter zu gestalten,"

def art3_g_iii : Zitat := zitat "32022R2065" "Art. 3 Buchst. g Ziff. iii"
  "ein „Hosting“-Dienst, der darin besteht, von einem Nutzer bereitgestellte Informationen in \
  dessen Auftrag zu speichern;"

def art3_i : Zitat := zitat "32022R2065" "Art. 3 Buchst. i"
  "„Online-Plattform“ einen Hostingdienst, der im Auftrag eines Nutzers Informationen speichert und \
  öffentlich verbreitet, sofern es sich bei dieser Tätigkeit nicht nur um eine unbedeutende und \
  reine Nebenfunktion eines anderen Dienstes oder um eine unbedeutende Funktion des Hauptdienstes \
  handelt, die aus objektiven und technischen Gründen nicht ohne diesen anderen Dienst genutzt \
  werden kann, und sofern die Integration der Funktion der Nebenfunktion oder der unbedeutenden \
  Funktion in den anderen Dienst nicht dazu dient, die Anwendbarkeit dieser Verordnung zu umgehen;"

def art3_j : Zitat := zitat "32022R2065" "Art. 3 Buchst. j"
  "„Online-Suchmaschine“ einen Vermittlungsdienst, der es Nutzern ermöglicht, in Form eines \
  Stichworts, einer Spracheingabe, einer Wortgruppe oder einer anderen Eingabe Anfragen einzugeben, \
  um prinzipiell auf allen Websites oder auf allen Websites in einer bestimmten Sprache eine Suche \
  zu einem beliebigen Thema vorzunehmen"

def art3_k : Zitat := zitat "32022R2065" "Art. 3 Buchst. k"
  "„öffentliche Verbreitung“ die Bereitstellung von Informationen für eine potenziell unbegrenzte \
  Zahl von Dritten im Auftrag des Nutzers, der die Informationen bereitgestellt hat;"

/-- Art. 3 Buchst. g: die drei Arten von Vermittlungsdiensten. -/
inductive Vermittlungsart where
  | durchleitung
  | caching
  | hosting
deriving DecidableEq, Repr

/-- Merkmale eines Hostingdienstes für die Prüfung nach Art. 3 Buchst. i. -/
structure Dienst where
  art : Vermittlungsart
  /-- Art. 3 Buchst. k: Bereitstellung für eine potenziell unbegrenzte Zahl von Dritten. -/
  oeffentlicheVerbreitung : Bool
  /-- Wertung: Die Verbreitung ist nur unbedeutende und reine Nebenfunktion eines anderen Dienstes
      oder unbedeutende, technisch untrennbare Funktion des Hauptdienstes. -/
  nebenfunktion : Ergebnis
  /-- Wertung: Die Integration der Funktion dient der Umgehung der Verordnung. -/
  umgehung : Ergebnis
deriving Repr

/-- Art. 3 Buchst. i: Ist der Dienst eine Online-Plattform? Ohne Hosting oder ohne öffentliche
    Verbreitung `nein`; sonst entscheidet die Nebenfunktionsausnahme mit ihrer Rückausnahme. -/
def istOnlinePlattform (d : Dienst) : Ergebnis :=
  if d.art = .hosting ∧ d.oeffentlicheVerbreitung = true then
    nichtE (undE d.nebenfunktion (nichtE d.umgehung))
  else .nein

/-- Ohne Hosting keine Online-Plattform. -/
theorem plattform_setzt_hosting_voraus (d : Dienst) (h : d.art ≠ .hosting) :
    istOnlinePlattform d = .nein := by
  simp [istOnlinePlattform, h]

/-- Ohne öffentliche Verbreitung keine Online-Plattform (etwa ein privater Cloudspeicher). -/
theorem plattform_setzt_verbreitung_voraus (d : Dienst) (h : d.oeffentlicheVerbreitung = false) :
    istOnlinePlattform d = .nein := by
  simp [istOnlinePlattform, h]

/-- Beispiel: soziales Netzwerk, Verbreitung ist Hauptzweck. -/
def sozialesNetzwerk : Dienst := ⟨.hosting, true, .nein, .nein⟩
/-- Beispiel: privater Cloudspeicher ohne öffentliche Freigabe. -/
def cloudspeicher : Dienst := ⟨.hosting, false, .nein, .nein⟩
/-- Beispiel: Kommentarbereich einer Online-Zeitung, als Nebenfunktion gewertet. -/
def kommentarbereich : Dienst := ⟨.hosting, true, .ja, .nein⟩
/-- Beispiel: Nebenfunktion, aber zur Umgehung in den Dienst eingebaut. -/
def umgehungskonstrukt : Dienst := ⟨.hosting, true, .ja, .ja⟩
/-- Beispiel: Nebenfunktion noch nicht bewertet. -/
def ungewerteteFunktion : Dienst := ⟨.hosting, true, .offen, .nein⟩
/-- Beispiel: Zugangsanbieter (reine Durchleitung). -/
def zugangsanbieter : Dienst := ⟨.durchleitung, true, .nein, .nein⟩

theorem sozialesNetzwerk_plattform : istOnlinePlattform sozialesNetzwerk = .ja := by decide
theorem cloudspeicher_keine_plattform : istOnlinePlattform cloudspeicher = .nein := by decide
theorem kommentarbereich_keine_plattform : istOnlinePlattform kommentarbereich = .nein := by decide
theorem umgehung_plattform : istOnlinePlattform umgehungskonstrukt = .ja := by decide
theorem ungewertet_offen : istOnlinePlattform ungewerteteFunktion = .offen := by decide
theorem zugangsanbieter_keine_plattform : istOnlinePlattform zugangsanbieter = .nein := by decide

/-! ## Anbieterstufen -/

/-- Stufen des gestuften Pflichtensystems (Kapitel III Abschnitte 1 bis 5). Die sehr großen Stufen
    meinen Dienste, für die Abschnitt 5 nach Benennung (Art. 33 Abs. 4 und 6) anwendbar ist; wie
    diese Stufe entsteht, steht in `EuLawLean.DSA.Nutzerzahlen`. -/
inductive Stufe where
  /-- Vermittlungsdienst, der weder Hostingdienst noch Suchmaschine ist (Durchleitung, Caching). -/
  | vermittlung
  /-- Hostingdienst, der keine Online-Plattform ist. -/
  | hosting
  /-- Online-Plattform, nicht als sehr groß benannt. -/
  | plattform
  /-- Sehr große Online-Plattform. -/
  | sehrGrossePlattform
  /-- Online-Suchmaschine, nicht als sehr groß benannt. -/
  | suchmaschine
  /-- Sehr große Online-Suchmaschine. -/
  | sehrGrosseSuchmaschine
deriving DecidableEq, Repr

namespace Stufe

/-- Alle Stufen. -/
def alle : List Stufe :=
  [vermittlung, hosting, plattform, sehrGrossePlattform, suchmaschine, sehrGrosseSuchmaschine]

theorem mem_alle (s : Stufe) : s ∈ alle := by cases s <;> decide

/-- Die Stufe gehört zu den Hostingdiensten (Kapitel III Abschnitt 2). -/
def istHosting : Stufe → Bool
  | hosting | plattform | sehrGrossePlattform => true
  | _ => false

/-- Die Stufe gehört zu den Online-Plattformen (Abschnitt 3). -/
def istPlattform : Stufe → Bool
  | plattform | sehrGrossePlattform => true
  | _ => false

/-- Die Stufe ist eine Online-Suchmaschine. -/
def istSuchmaschine : Stufe → Bool
  | suchmaschine | sehrGrosseSuchmaschine => true
  | _ => false

/-- Sehr große Online-Plattform oder Suchmaschine (Abschnitt 5). -/
def sehrGross : Stufe → Bool
  | sehrGrossePlattform | sehrGrosseSuchmaschine => true
  | _ => false

/-- Halbordnung der Stufen: `unter a b` heißt, `b` erfüllt alle Stufenmerkmale von `a`. -/
def unter : Stufe → Stufe → Bool
  | vermittlung, _ => true
  | hosting, hosting | hosting, plattform | hosting, sehrGrossePlattform => true
  | plattform, plattform | plattform, sehrGrossePlattform => true
  | sehrGrossePlattform, sehrGrossePlattform => true
  | suchmaschine, suchmaschine | suchmaschine, sehrGrosseSuchmaschine => true
  | sehrGrosseSuchmaschine, sehrGrosseSuchmaschine => true
  | _, _ => false

theorem unter_refl (a : Stufe) : unter a a = true := by cases a <;> rfl

theorem unter_trans (a b c : Stufe) (h₁ : unter a b = true) (h₂ : unter b c = true) :
    unter a c = true := by
  cases a <;> cases b <;> cases c <;> simp_all [unter]

theorem unter_antisymm (a b : Stufe) (h₁ : unter a b = true) (h₂ : unter b a = true) :
    a = b := by
  cases a <;> cases b <;> simp_all [unter]

/-- Die Merkmale sind monoton entlang der Halbordnung. -/
theorem istHosting_monoton (a b : Stufe) (h : unter a b = true) (ha : a.istHosting = true) :
    b.istHosting = true := by
  cases a <;> cases b <;> simp_all [unter, istHosting]

theorem istPlattform_monoton (a b : Stufe) (h : unter a b = true) (ha : a.istPlattform = true) :
    b.istPlattform = true := by
  cases a <;> cases b <;> simp_all [unter, istPlattform]

theorem istSuchmaschine_monoton (a b : Stufe) (h : unter a b = true)
    (ha : a.istSuchmaschine = true) : b.istSuchmaschine = true := by
  cases a <;> cases b <;> simp_all [unter, istSuchmaschine]

theorem sehrGross_monoton (a b : Stufe) (h : unter a b = true) (ha : a.sehrGross = true) :
    b.sehrGross = true := by
  cases a <;> cases b <;> simp_all [unter, sehrGross]

/-- Kette: jede Online-Plattform ist Hostingdienst. -/
theorem plattform_ist_hosting (s : Stufe) (h : s.istPlattform = true) : s.istHosting = true := by
  cases s <;> simp_all [istPlattform, istHosting]

/-- Kette: jede sehr große Stufe außerhalb der Suchmaschinen ist Online-Plattform. -/
theorem sehrGross_ist_plattform_oder_suchmaschine (s : Stufe) (h : s.sehrGross = true) :
    s.istPlattform = true ∨ s.istSuchmaschine = true := by
  cases s <;> simp_all [sehrGross, istPlattform, istSuchmaschine]

/-- Suchmaschinen stehen neben der Hostingkette: keine Suchmaschinenstufe ist Hostingdienst. -/
theorem suchmaschine_kein_hosting (s : Stufe) (h : s.istSuchmaschine = true) :
    s.istHosting = false := by
  cases s <;> simp_all [istSuchmaschine, istHosting]

/-- Die reine Vermittlungsstufe liegt unter allen anderen. -/
theorem vermittlung_unter (s : Stufe) : unter vermittlung s = true := rfl

/-- Eine sehr große Suchmaschine liegt nicht über einem Hostingdienst. -/
theorem sehrGrosseSuchmaschine_nicht_ueber_hosting : unter hosting sehrGrosseSuchmaschine = false :=
  rfl

end Stufe

end EuLawLean.DSA
