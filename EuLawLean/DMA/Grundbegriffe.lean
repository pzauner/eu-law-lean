import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Gesetz über digitale Märkte: Grundbegriffe (Art. 2 Nr. 1 und 2)

Fassung: Amtsblattfassung, ABl. L 265 vom 12. 10. 2022 (`32022R1925`). Die Verordnung ist bis
zum Abruf am 10. 12. 2026 nicht geändert worden; CELLAR führt als einzige konsolidierte Fassung
`02022R1925-20221012`, die der Ausgangsfassung entspricht. Die deutsche Sprachfassung wurde
zweimal berichtigt: ABl. L 116 vom 4. 5. 2023, S. 30 (ErwG 51, Art. 2 Nr. 18, Art. 5 Abs. 4,
Tabelle im Anhang) und ABl. L, 2025/90024, vom 10. 1. 2025 (Art. 13 Abs. 8). Die dritte
Berichtigung (`32022R1925R(03)`) betrifft nur die estnische Fassung. Keine der in diesem Paket
zitierten Stellen ist von den Berichtigungen betroffen.

Modelliert:
* Art. 2 Nr. 1: Torwächter ist, wer nach Art. 3 benannt worden ist.
* Art. 2 Nr. 2: die zehn zentralen Plattformdienste als Aufzählung; Online-Werbedienste
  (Buchst. j) zählen nur, wenn dasselbe Unternehmen einen Dienst nach Buchst. a bis i
  bereitstellt.
* Hilfsbegriffe für das ganze Paket: Geldbeträge in Cent, Fristen in verstrichenen Monaten und
  Tagen, Zählung verschiedener Mitgliedstaaten.

Nicht modelliert: Ob ein konkreter Dienst etwa ein Online-Vermittlungsdienst oder ein soziales
Netzwerk ist (Art. 2 Nr. 5 bis 14 mit Verweisen auf andere Rechtsakte), bleibt eine Einordnung
außerhalb des Modells; die Dienste werden bereits eingeordnet übergeben. Die Fristberechnung
nach der Verordnung (EWG, Euratom) Nr. 1182/71 (Monatsenden, Feiertage, Wochenenden) geschieht
außerhalb des Modells.
-/

namespace EuLawLean.DMA

open EuLawLean

/-- Das Gesetz über digitale Märkte in der modellierten Fassung. -/
def dmaVO : Rechtsakt where
  celex := "32022R1925"
  kurz := "DMA"
  titel := "Verordnung (EU) 2022/1925 über bestreitbare und faire Märkte im digitalen Sektor \
    (Gesetz über digitale Märkte)"
  fassung := "ABl. L 265 vom 12. 10. 2022 (bis 10. 12. 2026 nicht geändert)"

def art2_1 : Zitat := zitat "32022R1925" "Art. 2 Nr. 1"
  "„Torwächter“ ein Unternehmen, das zentrale Plattformdienste bereitstellt und nach Artikel 3 \
  benannt worden ist;"

def art2_2 : Zitat := zitat "32022R1925" "Art. 2 Nr. 2"
  "„zentraler Plattformdienst“ die folgenden Dienste:"

def art2_2_j : Zitat := zitat "32022R1925" "Art. 2 Nr. 2 Buchst. j"
  "Online-Werbedienste, einschließlich Werbenetzwerken, Werbebörsen und sonstiger \
  Werbevermittlungsdienste, die von einem Unternehmen, das einen der unter den Buchstaben a bis i \
  genannten zentralen Plattformdienste bereitstellt, bereitgestellt werden;"

/-! ## Zentrale Plattformdienste (Art. 2 Nr. 2) -/

/-- Die Arten zentraler Plattformdienste nach Art. 2 Nr. 2 Buchst. a bis j. -/
inductive Plattformdienst where
  /-- Buchst. a -/
  | onlineVermittlungsdienst
  /-- Buchst. b -/
  | onlineSuchmaschine
  /-- Buchst. c -/
  | sozialesNetzwerk
  /-- Buchst. d -/
  | videoSharingPlattform
  /-- Buchst. e: nummernunabhängige interpersonelle Kommunikationsdienste -/
  | nummernunabhaengigeKommunikation
  /-- Buchst. f -/
  | betriebssystem
  /-- Buchst. g -/
  | webbrowser
  /-- Buchst. h -/
  | virtuellerAssistent
  /-- Buchst. i -/
  | cloudComputing
  /-- Buchst. j (nur mit einem Dienst nach Buchst. a bis i, siehe `zentral`) -/
  | onlineWerbedienst
deriving DecidableEq, Repr

namespace Plattformdienst

/-- Alle Arten in der Reihenfolge von Art. 2 Nr. 2. -/
def alle : List Plattformdienst :=
  [onlineVermittlungsdienst, onlineSuchmaschine, sozialesNetzwerk, videoSharingPlattform,
   nummernunabhaengigeKommunikation, betriebssystem, webbrowser, virtuellerAssistent,
   cloudComputing, onlineWerbedienst]

theorem alle_laenge : alle.length = 10 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (d : Plattformdienst) : d ∈ alle := by
  cases d <;> decide

/-- Buchstabe in Art. 2 Nr. 2. -/
def buchstabe : Plattformdienst → Char
  | onlineVermittlungsdienst => 'a'
  | onlineSuchmaschine => 'b'
  | sozialesNetzwerk => 'c'
  | videoSharingPlattform => 'd'
  | nummernunabhaengigeKommunikation => 'e'
  | betriebssystem => 'f'
  | webbrowser => 'g'
  | virtuellerAssistent => 'h'
  | cloudComputing => 'i'
  | onlineWerbedienst => 'j'

theorem buchstaben : alle.map buchstabe = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j'] :=
  rfl

/-- Art. 2 Nr. 2: Ist der Dienst `d` eines Unternehmens, das die Dienste `angebot` bereitstellt,
    ein zentraler Plattformdienst? Für Buchst. a bis i genügt die Bereitstellung; ein
    Online-Werbedienst zählt nur, wenn das Unternehmen auch einen Dienst nach Buchst. a bis i
    bereitstellt. -/
def zentral (angebot : List Plattformdienst) (d : Plattformdienst) : Bool :=
  angebot.contains d &&
    (d != onlineWerbedienst || angebot.any (· != onlineWerbedienst))

theorem werbedienst_allein_nicht_zentral : zentral [onlineWerbedienst] onlineWerbedienst = false :=
  rfl

theorem werbedienst_mit_suchmaschine_zentral :
    zentral [onlineSuchmaschine, onlineWerbedienst] onlineWerbedienst = true := rfl

theorem nicht_bereitgestellt_nicht_zentral : zentral [betriebssystem] webbrowser = false := rfl

/-- Dienste nach Buchst. a bis i sind ohne weitere Voraussetzung zentral, wenn sie bereitgestellt
    werden. -/
theorem zentral_ausser_werbung (angebot : List Plattformdienst) (d : Plattformdienst)
    (hd : d ≠ onlineWerbedienst) (hm : d ∈ angebot) : zentral angebot d = true := by
  simp [zentral, hd, hm]

theorem zentral_iff (angebot : List Plattformdienst) (d : Plattformdienst) :
    zentral angebot d = true ↔
      d ∈ angebot ∧ (d ≠ onlineWerbedienst ∨ ∃ e ∈ angebot, e ≠ onlineWerbedienst) := by
  simp [zentral]

end Plattformdienst

/-! ## Hilfsbegriffe -/

/-- Geldbeträge in Cent. Die Schwellenwerte der Verordnung sind ganze Euro-Beträge; Cent erlaubt
    Grenzfälle einen Cent unter der Schwelle. -/
abbrev Cent := Nat

/-- `euro n` ist der Betrag von `n` Euro in Cent. -/
def euro (n : Nat) : Cent := n * 100

/-- Seit einem fristauslösenden Ereignis verstrichene Zeit: volle Kalendermonate und die darüber
    hinaus verstrichenen Tage. Beides wird außerhalb des Modells nach der Verordnung (EWG,
    Euratom) Nr. 1182/71 ermittelt. -/
structure Verstrichen where
  monate : Nat
  tage : Nat
deriving DecidableEq, Repr

/-- Liegt der Zeitpunkt innerhalb einer Frist von `n` Monaten? Das ist der Fall, wenn weniger als
    `n` volle Monate verstrichen sind oder genau `n` ohne weitere Tage (Fristende mit Ablauf des
    Tages, der dieselbe Zahl trägt wie der Tag des Ereignisses). Ein Fristende an einem Feiertag,
    Samstag oder Sonntag (Art. 3 Abs. 4 VO 1182/71) ist nicht modelliert. -/
def Verstrichen.innerhalb (n : Nat) (v : Verstrichen) : Bool :=
  v.monate < n || (v.monate == n && v.tage == 0)

theorem Verstrichen.innerhalb_grenze (n : Nat) : (Verstrichen.mk n 0).innerhalb n = true := by
  simp [Verstrichen.innerhalb]

theorem Verstrichen.ausserhalb_einen_tag_spaeter (n : Nat) :
    (Verstrichen.mk n 1).innerhalb n = false := by
  simp [Verstrichen.innerhalb]

/-- Längere Fristen schließen kürzere ein. -/
theorem Verstrichen.innerhalb_mono {n m : Nat} {v : Verstrichen} (h : n ≤ m)
    (hv : v.innerhalb n = true) : v.innerhalb m = true := by
  simp only [Verstrichen.innerhalb, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
    decide_eq_true_eq] at *
  omega

/-- Gefilterte Listen werden mit schwächerem Filter nicht kürzer. -/
theorem laenge_filter_mono {α : Type} (l : List α) (p q : α → Bool)
    (h : ∀ a, p a = true → q a = true) : (l.filter p).length ≤ (l.filter q).length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    by_cases hp : p a = true
    · simp [hp, h a hp, ih]
    · by_cases hq : q a = true
      · simp [hp, hq]; omega
      · simp [hp, hq, ih]

/-- Zahl der verschiedenen Mitgliedstaaten in einer Liste (Doppelnennungen zählen einmal). -/
def anzahlMitgliedstaaten (ms : List Mitgliedstaat) : Nat :=
  (Mitgliedstaat.alle.filter (fun m => ms.contains m)).length

theorem anzahl_doppelt : anzahlMitgliedstaaten [.DE, .DE, .FR] = 2 := by decide

theorem anzahl_drei : anzahlMitgliedstaaten [.DE, .FR, .IT] = 3 := by decide

theorem anzahl_hoechstens_27 (ms : List Mitgliedstaat) : anzahlMitgliedstaaten ms ≤ 27 :=
  Mitgliedstaat.alle_laenge ▸ List.length_filter_le _ _

/-- Mehr Mitgliedstaaten zählen nicht weniger. -/
theorem anzahl_mono {ms ms' : List Mitgliedstaat} (h : ∀ m, m ∈ ms → m ∈ ms') :
    anzahlMitgliedstaaten ms ≤ anzahlMitgliedstaaten ms' :=
  laenge_filter_mono _ _ _ (fun m hm => by simp_all)

end EuLawLean.DMA
