import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# CBAM-Verordnung (VO (EU) 2023/956 i. d. F. Omnibus-I VO (EU) 2025/2083): Anwendungsbereich, 50-Tonnen-Schwelle, Umgehung und zugelassener CBAM-Anmelder (Art. 1–5, 17, 25, 25a, 27, Anhänge I–III, VII)

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/956 des Europäischen Parlaments und des Rates vom 10. Mai 2023** zur
  Schaffung eines CO2-Grenzausgleichssystems (CBAM-Verordnung), **konsolidierte Fassung vom
  20. Oktober 2025** nach Änderung durch die Omnibus-I-Verordnung (EU) 2025/2083 und einschließlich
  der Berichtigungen ABl. L 163 vom 29. 6. 2023, S. 107 (`32023R0956`) sowie ABl. L, 2025/90902
  vom 12. 11. 2025 (`32025R2083R(01)`), CELEX `02023R0956-20251020`.
* **Verordnung (EU) 2023/956 (Amtsblatt-Erstfassung vom 16. Mai 2023)**, ABl. L 130 vom 16. 5. 2023,
  S. 52–104 (CELEX `32023R0956`), für historische Vergleichsregeln (insbesondere die frühere
  150-EUR-Sendungsbagatelle nach Art. 2 Abs. 3 a. F.) und Erwägungsgründe.
* **Verordnung (EU) 2025/2083 des Europäischen Parlaments und des Rates vom 8. Oktober 2025** zur
  Änderung der Verordnung (EU) 2023/956 im Hinblick auf die Vereinfachung und Stärkung des
  CO2-Grenzausgleichssystems (Omnibus-I-CBAM-Reform), ABl. L, 2025/2083 vom 17. 10. 2025,
  in Kraft getreten am 20. 10. 2025 (CELEX `32025R2083`).

CELLAR- und Mehrsprachenprüfung (DE/EN/FR, Stand Dezember 2026):
* **`02023R0956-20251020` Art. 5 Abs. 5 Buchst. ga (DE-Übersetzungsfehler gegenüber EN/FR,
  Einstufung `S`/`W1`/`B2`):** In der deutschen Fassung verlangt der Zulassungsantrag *„die Nummer
  des Zertifikats des zugelassenen Wirtschaftsbeteiligten (AEO-Zertifikat), sofern dem Antragsteller
  der Status eines **zugelassenen CBAM-Anmelders** erteilt wurde, gemäß Artikel 38 der Verordnung
  (EU) Nr. 952/2013“*. Da Art. 38 UZK den AEO-Status regelt, der DE-Text selbst das
  *„AEO-Zertifikat“* nennt und der Antragsteller den CBAM-Anmelderstatus erst beantragt, führt
  eine einheitliche Auslegung nach **EN** (*„if the applicant has been granted the status of an
  **authorised economic operator** in accordance with Article 38 of Regulation (EU) No 952/2013“*)
  und **FR** (*„si le statut d’**opérateur économique agréé** a été accordé au demandeur
  conformément à l’article 38 du règlement (UE) no 952/2013“*) ohne abweichende materielle Wirkung
  zum AEO-Status; die Berichtigung `32025R2083R(01)` (ABl. L, 2025/90902) korrigierte diese Stelle
  nicht.
* **`02023R0956-20251020` Art. 3 Nr. 10 (verwaiste Begriffsbestimmung nach Omnibus-I, `V`/`W1`):**
  Die Definition *„Einzelwert“* (Art. 1 Nr. 48 DelVO (EU) 2015/2446) verblieb nach Streichung der
  150-EUR-Sendungsbagatelle (Art. 2 Abs. 3 a. F. und Art. 27 Abs. 2 Buchst. b a. F.) ohne jeden
  normativen Verwendungsbezug im übrigen Verordnungstext (identisch in DE, EN *„intrinsic value“*
  und FR *„valeur intrinsèque“*).
* **`02023R0956-20251020` Anhang I vs. Anhang II (`KN 2601 12 00` — agglomerierte Eisenerze,
  `K`/`W1`):** In Anhang I steht `2601 12 00` (Agglomerierte Eisenerze und ihre Konzentrate) in der
  Kategorie *Eisen und Stahl*; in Anhang II (Liste der Waren, bei denen gemäß Art. 7 Abs. 1 nur
  direkte Emissionen berücksichtigt werden) fehlt `2601 12 00` bereits seit der Erstfassung, sodass
  hierfür auch indirekte Emissionen zählen (die Fußnote in Anhang VII betrifft dagegen nur die
  `Ej`-Werte der Schwellenmethodik und begründet keine Rechtskollision).
* **Weitere redaktionelle DE-Versehen (ohne materielle Fehlzuordnung):** Art. 3 Nr. 9 (*„im gemäß
  Artikel 55“*), Art. 11 Abs. 1 (*„zuständige Beörde“*), Art. 19 Abs. 4 (*„Informationen. und die
  Kommission“*, seit `32023R0956`), Art. 28 **Abs. 2** (*„Absätze10“*; die Berichtigung
  `32025R2083R(01)` behob nur Art. 28 Abs. 3), Art. 33 Abs. 2 (*„das das Datum“*), Anhang VII
  doppelte Fußnotenziffer `(7)` statt `(8)`.

Modelliert:
* **Kleene-Logik und Informationsmonotonie (`ergebnisInfoLe`, `optionBoolInfoLe`,
  `optionNatInfoLe`)**: Dreiwertige Operatoren und formale `_monoton`-Beweise für alle exportierten
  Prüfungen.
* **Art. 1, Art. 2 Abs. 1–11, Anhänge I–III**: Alle 6 Warenkategorien (Zement, Strom, Düngemittel,
  Eisen und Stahl, Aluminium, Wasserstoff), KN-Code-Ausnahmen (z. B. Stahlschrott `7204`,
  PK-Düngemittel `3105 60 00`, bestimmte Ferrolegierungen `7202`, nicht gebrannter kaolinhaltiger
  Ton `ex 2507 00 80`), Differenzierung `2601 12 00` in Anhang I vs. Anhang II, Zollverfahren
  (Überlassung zum zollrechtlich freien Verkehr nach Art. 201 UZK, aktive Veredelung nach Art. 256
  UZK inkl. Rückwaren nach Art. 205 UZK, passive Veredelung nach Art. 259 UZK, Rückwaren nach
  Art. 203 UZK, Offshore-Verbringung nach Art. 2 Abs. 2), Militärausnahme (Art. 2 Abs. 3),
  Gebiets- und EHS-Ausnahmen (Anhang III Nr. 1 Länder IS/LI/NO/CH und Gebiete Büsingen, Helgoland,
  Livigno, Ceuta, Melilla; Festlandsockel/AWZ eines MS oder eines Anhang-III-Nr.-1-Landes für alle
  Anhang-I-Waren nach Art. 2 Abs. 1/4 & Omnibus-I-Erwägungsgrund; Anhang III Nr. 2 reine, derzeit
  leere Strom-Marktkopplungs-Ausnahme inkl. nicht abschließendem 550-g-Regelbeispiel und
  Kausalitätserfordernis bei 5-%-Streichung nach Art. 2 Abs. 9).
* **Art. 2a, Art. 25a, Art. 27 & Anhang VII (Omnibus-I 50-Tonnen-Reform vs. 150-EUR-Altfassung)**:
  Exakte Abgrenzung der 50-Tonnen-Eigenmasseschwelle (`50 000 kg`) ausschließlich auf Zement,
  Düngemittel, Eisen und Stahl sowie Aluminium unter bewusstem Ausschluss von **Strom** und
  **Wasserstoff** (Art. 2a Abs. 4; bewusste Reformwahl laut Omnibus-I-Erwägungsgrund auch mit
  Wegfall der 150-EUR-Bagatelle für Wasserstoff, `G`/`W2`), unterjährige Schwellenüberschreitung
  mit voller Rückwirkung auf sämtliche Jahreseinfuhren (Art. 2a Abs. 2), 90-%-Frühwarnschwelle
  (`45 000 kg`, Art. 25a Abs. 1), 15-Tonnen-Anpassungskorridor (Art. 2a Abs. 3) und Umgehungsabwehr
  gegen künstliche Aufteilung (Art. 25a Abs. 4, Art. 27 Abs. 2 Buchst. b) samt beidseitigen
  Grenzwertbeweisen.
* **Art. 4, Art. 5, Art. 17 & Art. 25**: Zulassung als CBAM-Anmelder (EU- vs. Drittlandseinführer,
  indirekter Zollvertreter mit expliziter Modellierung von **Art. 5 Abs. 1a Satz 1 vs. Satz 2**
  über `LesartArt5Abs1a` und von **Art. 25 Abs. 1 „Unbeschadet des Artikels 2a“ vs. Art. 5 Abs. 2**
  über `LesartZollsperreBefreiterDrittlaender`, Strom-Fiktion nach Art. 5 Abs. 4, 4 Zulassungs-
  kriterien nach Art. 17 Abs. 2, Sicherheitsleistung bei < 2 Geschäftsjahren nach Art. 17 Abs. 5,
  beide Sprachlesarten zu Art. 5 Abs. 5 Buchst. ga), vorläufige Einfuhrfortsetzung nach **Art. 17
  Abs. 7a** bei Antragstellung bis **31. März 2026** (bewusste Übergangsregelung ErwG 11,
  `G`/`W2`, ab Ende 2026 nur noch für Altanträge relevant) sowie die zollbehördliche Einfuhrsperre
  nach **Art. 25 Abs. 1** mit aus `grund.eingefuehrteWare` und `grund.verfahren` abgeleiteter
  Warenkategorie.

Nicht modelliert:
* Einzelne Durchführungsrechtsakte zum Zulassungsverfahren, CBAM-Register und Zoll-Datenaustausch
  (Art. 5 Abs. 8, Art. 14 Abs. 6, Art. 17 Abs. 10, Art. 25 Abs. 6); deren materielle Ergebnisse
  werden als explizite `Option Bool`-Parameter übergeben.
* Vollständige Tarifsubsumtion unter die Kombinierte Nomenklatur nach VO (EWG) Nr. 2658/87 sowie
  die detaillierte nichtpräferenzielle Ursprungsbestimmung nach Art. 59 UZK (als Eingabeparameter
  modelliert).
* Die genaue Höhe einer Sicherheitsleistung nach Art. 17 Abs. 5 in EUR (abhängig von künftigen
  EU-EHS-Auktionspreisen und geschätzten Einfuhrmengen).
-/

namespace EuLawLean.CBAM

open EuLawLean

/-- CBAM-Verordnung in der geltenden konsolidierten Fassung nach Omnibus-I (`VO (EU) 2025/2083`). -/
def cbamVO : Rechtsakt where
  celex := "02023R0956-20251020"
  kurz := "CBAM-VO"
  titel := "Verordnung (EU) 2023/956 zur Schaffung eines CO2-Grenzausgleichssystems"
  fassung := "konsolidierte Fassung vom 20. 10. 2025 (i. d. F. VO (EU) 2025/2083 und \
    Berichtigungen ABl. L 163/2023 sowie ABl. L, 2025/90902)"

/-- CBAM-Verordnung in der Amtsblatt-Erstfassung vom 16. Mai 2023 (inkl. Erwägungsgründe). -/
def cbamVO_erstfassung : Rechtsakt where
  celex := "32023R0956"
  kurz := "CBAM-VO (2023)"
  titel := "Verordnung (EU) 2023/956 zur Schaffung eines CO2-Grenzausgleichssystems"
  fassung := "Amtsblatt-Erstfassung ABl. L 130 vom 16. 5. 2023, S. 52"

/-- Omnibus-I-Änderungsverordnung (EU) 2025/2083 zur Vereinfachung und Stärkung des CBAM. -/
def cbamOmnibusI : Rechtsakt where
  celex := "32025R2083"
  kurz := "VO (EU) 2025/2083 (Omnibus-I CBAM)"
  titel := "Verordnung (EU) 2025/2083 zur Änderung der Verordnung (EU) 2023/956 im Hinblick auf \
    die Vereinfachung und Stärkung des CO2-Grenzausgleichssystems"
  fassung := "Amtsblatt-Erstfassung ABl. L, 2025/2083 vom 17. 10. 2025 (in Kraft seit 20. 10. 2025)"

/-- Kalenderstichtag als Ganzzahl im Format `JJJJMMTT` (z. B. `20260101` für den 1. Januar 2026). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Kleene-Logik und Informationsmonotonie (`ergebnisInfoLe`) -/

/-- Dreiwertige Kleene-Konjunktion: `.nein` dominiert, `.ja` nur bei beidseitigem `.ja`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Kleene-Disjunktion: `.ja` dominiert, `.nein` nur bei beidseitigem `.nein`. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Kleene-Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein eindeutiges `Bool` in `Ergebnis`. -/
def boolZuErgebnis (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-- Informationsordnung auf `Ergebnis`: `.offen` ist informationsärmer als `.ja` und `.nein`. -/
def ergebnisInfoLe (a b : Ergebnis) : Prop :=
  a = .offen ∨ a = b

/-- Informationsordnung auf `Option Bool`: `none` ist informationsärmer als `some true`/`some false`. -/
def optionBoolInfoLe (a b : Option Bool) : Prop :=
  a = none ∨ a = b

/-- Informationsordnung auf `Option Nat`: `none` ist informationsärmer als `some n`. -/
def optionNatInfoLe (a b : Option Nat) : Prop :=
  a = none ∨ a = b

theorem ergebnisInfoLe_refl (a : Ergebnis) : ergebnisInfoLe a a :=
  Or.inr rfl

theorem ergebnisInfoLe_offen (b : Ergebnis) : ergebnisInfoLe .offen b :=
  Or.inl rfl

theorem ergebnisInfoLe_trans {a b c : Ergebnis}
    (hab : ergebnisInfoLe a b) (hbc : ergebnisInfoLe b c) : ergebnisInfoLe a c := by
  rcases hab with rfl | rfl
  · exact Or.inl rfl
  · exact hbc

theorem optionBoolInfoLe_refl (a : Option Bool) : optionBoolInfoLe a a :=
  Or.inr rfl

theorem optionNatInfoLe_refl (a : Option Nat) : optionNatInfoLe a a :=
  Or.inr rfl

theorem optionBoolZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolZuErgebnis a) (optionBoolZuErgebnis b) := by
  cases a <;> cases b <;> simp_all [optionBoolInfoLe, optionBoolZuErgebnis, ergebnisInfoLe]

theorem optionBoolNichtZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolNichtZuErgebnis a) (optionBoolNichtZuErgebnis b) := by
  cases a <;> cases b <;> simp_all [optionBoolInfoLe, optionBoolNichtZuErgebnis, ergebnisInfoLe]

theorem ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisUnd a₁ b₁) (ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisUnd]

theorem ergebnisOder_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisOder a₁ b₁) (ergebnisOder a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisOder]

theorem ergebnisNicht_monoton {a₁ a₂ : Ergebnis} (ha : ergebnisInfoLe a₁ a₂) :
    ergebnisInfoLe (ergebnisNicht a₁) (ergebnisNicht a₂) := by
  cases a₁ <;> cases a₂ <;> simp_all [ergebnisInfoLe, ergebnisNicht]

/-! ## Wörtliche Zitate (`02023R0956-20251020`, `32023R0956`, `32025R2083`) -/

def zitat_art2_1 : Zitat := zitat "02023R0956-20251020" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für die in Anhang I aufgelisteten Waren mit Ursprung in einem Drittland, \
  sofern diese Waren oder in der aktiven Veredelung dieser Waren entstandene Veredelungserzeugnisse \
  gemäß Artikel 256 der Verordnung (EU) Nr. 952/2013 in das Zollgebiet der Union eingeführt werden."

def zitat_art2_2 : Zitat := zitat "02023R0956-20251020" "Art. 2 Abs. 2"
  "Diese Verordnung gilt auch für in Anhang I der vorliegenden Verordnung aufgelistete Waren mit \
  Ursprung in einem Drittland, wenn diese Waren oder in der aktiven Veredelung dieser Waren \
  entstandene Veredelungserzeugnisse gemäß Artikel 256 der Verordnung (EU) Nr. 952/2013 auf eine \
  künstliche Insel, eine feste oder schwimmende Struktur oder eine andere Struktur auf dem \
  Festlandsockel oder in der ausschließlichen Wirtschaftszone eines Mitgliedstaats, die an das \
  Zollgebiet der Union angrenzt, verbracht werden."

def zitat_art2_3_militaer : Zitat := zitat "02023R0956-20251020" "Art. 2 Abs. 3"
  "Abweichend von den Absätzen 1 und 2 gilt diese Verordnung nicht für im Rahmen militärischer \
  Aktivitäten zu befördernde oder zu verwendende Waren im Sinne von Artikel 1 Nummer 49 der \
  Delegierten Verordnung (EU) 2015/2446 der Kommission"

def zitat_art2_3_erstfassung_150eur : Zitat := zitat "32023R0956" "Art. 2 Abs. 3"
  "in Anhang I der vorliegenden Verordnung aufgeführte Waren, die in das Zollgebiet der Union \
  eingeführt werden, sofern der Einzelwert dieser Waren je Sendung den für Waren mit geringem Wert \
  gemäß Artikel 23 der Verordnung (EG) Nr. 1186/2009 des Rates (22) festgelegten Wert nicht \
  übersteigt;"

def zitat_art2_3a : Zitat := zitat "02023R0956-20251020" "Art. 2 Abs. 3a"
  "Die vorliegende Verordnung gilt nicht für a) elektrischen Strom, der auf dem Festlandsockel \
  oder in der ausschließlichen Wirtschaftszone eines Mitgliedstaats oder eines in Anhang III \
  Nummer 1 oder 2 dieser Verordnung aufgeführten Landes oder Gebiets erzeugt wird. b) Wasserstoff \
  mit Ursprung auf dem Festlandsockel oder in der ausschließlichen Wirtschaftszone eines \
  Mitgliedstaats oder eines in Anhang III Nummer 1 dieser Verordnung aufgeführten Landes oder \
  Gebiets."

def zitat_art2_4 : Zitat := zitat "02023R0956-20251020" "Art. 2 Abs. 4"
  "Abweichend von den Absätzen 1 und 2 gilt diese Verordnung nicht für Waren mit Ursprung in den \
  in Anhang III Nummer 1 genannten Drittländern oder Gebieten."

def zitat_art2_6 : Zitat := zitat "02023R0956-20251020" "Art. 2 Abs. 6"
  "Drittländer und Gebiete werden in Anhang III Nummer 1 aufgeführt, wenn alle folgenden \
  Bedingungen erfüllt sind: a) Das EU-EHS gilt für dieses Drittland oder Gebiet, oder es wurde ein \
  Abkommen zwischen dem Drittland oder Gebiet und der Union geschlossen, durch das das EU-EHS \
  vollständig mit dem Emissionshandelssystem dieses Drittlands oder Gebiets verknüpft wird; b) der \
  in dem Land, in dem die Waren ihren Ursprung haben, gezahlte CO2-Preis wird ohne Abzüge, die über \
  die im Einklang mit dem EU-EHS angewendeten Abzüge hinausgehen, tatsächlich auf die mit diesen \
  Waren verbundenen Treibhausgasemissionen erhoben."

def zitat_art2_9 : Zitat := zitat "02023R0956-20251020" "Art. 2 Abs. 9"
  "wenn dieses Drittland oder Gebiet Schritte unternommen hat, die seinen Dekarbonisierungszielen \
  zuwiderlaufen, wie etwa die Gewährung einer öffentlichen Unterstützung für die Schaffung neuer \
  Erzeugungskapazitäten, die Emissionen von mehr als 550 Gramm Kohlenstoffdioxid („CO2“) aus \
  fossilen Brennstoffen je Kilowattstunde Elektrizität ausstoßen;"

def zitat_art2a_1_2 : Zitat := zitat "02023R0956-20251020" "Art. 2a Abs. 1–2"
  "Ein Einführer, einschließlich Einführern mit dem Status eines zugelassenen CBAM-Anmelders, ist \
  von den Verpflichtungen gemäß dieser Verordnung befreit, wenn die Eigenmasse der eingeführten \
  Waren in einem bestimmten Kalenderjahr kumulativ den in Anhang VII Nummer 1 (im Folgenden \
  „massenbasierter Schwellenwert“) festgelegten massenbasierten Schwellenwert nicht überschreitet. \
  Dieser Schwellenwert gilt für die Gesamteigenmasse aller Waren aller KN-Codes, aggregiert pro \
  Einführer und pro Kalenderjahr. In solch einem Fall weist der betreffende Einführer, \
  einschließlich Einführern mit dem Status eines zugelassenen CBAM-Anmelders, in der jeweiligen \
  Zollanmeldung auf diese Befreiung hin. (2) Überschreitet ein Einführer, einschließlich Einführern \
  mit dem Status eines zugelassenen CBAM-Anmelders, in dem betreffenden Kalenderjahr den \
  massenbasierten Schwellenwert, so unterliegt der Einführer oder dieser zugelassene CBAM-Anmelder \
  allen Verpflichtungen gemäß dieser Verordnung in Bezug auf alle grauen Emissionen, die mit allen \
  in diesem Kalenderjahr eingeführten Waren verbunden sind."

def zitat_art2a_3_4 : Zitat := zitat "02023R0956-20251020" "Art. 2a Abs. 3–4"
  "Die Kommission erlässt delegierte Rechtsakte in Einklang mit Artikel 28, um den massenbasierten \
  Schwellenwert unter Anwendung der in Nummer 2 des Anhangs VII beschriebenen Methode zu ändern, \
  wenn der Wert des sich daraus ergebenden Schwellenwerts um mehr als 15 Tonnen von dem geltenden \
  Schwellenwert abweicht. Der geänderte massenbasierte Schwellenwert gilt ab dem 1. Januar des \
  folgenden Kalenderjahres. (4) Dieser Artikel gilt nicht für Einfuhren von Strom oder Wasserstoff."

def zitat_art3_nr10_verwaist : Zitat := zitat "02023R0956-20251020" "Art. 3 Nr. 10"
  "„Einzelwert“ den Einzelwert von Waren zu kommerziellen Zwecken im Sinne von Artikel 1 Nummer 48 \
  der Delegierten Verordnung (EU) 2015/2446;"

def zitat_art4 : Zitat := zitat "02023R0956-20251020" "Art. 4"
  "Waren dürfen nur von einem zugelassenen CBAM-Anmelder in das Zollgebiet der Union eingeführt \
  werden."

def zitat_art5_1a_2 : Zitat := zitat "02023R0956-20251020" "Art. 5 Abs. 1a–2"
  "Ein indirekter Zollvertreter hat vor der Einfuhr von Waren in das Zollgebiet der Union den \
  Status eines zugelassenen CBAM-Anmelders zu erlangen. Ein indirekter Zollvertreter fungiert als \
  zugelassener CBAM-Anmelder, wenn dieser indirekte Zollvertreter von einem Einführer gemäß \
  Artikel 18 der Verordnung (EU) Nr. 952/2013 benannt wird und sich bereit erklärt, als \
  zugelassener CBAM-Anmelder zu fungieren, unabhängig davon, ob der Einführer nach Artikel 2a der \
  vorliegenden Verordnung von den Verpflichtungen aus der vorliegenden Verordnung befreit ist. \
  (1b) Findet Artikel 2a Anwendung, so stellt der Einführer den Zulassungsantrag in denjenigen \
  Fällen, in denen dieser Einführer davon ausgeht, dass er den massenbasierten Schwellenwert \
  überschreiten wird. (2) Ist der Einführer nicht in einem Mitgliedstaat niedergelassen, so hat \
  der indirekte Zollvertreter den Status eines zugelassenen CBAM-Anmelders zu erlangen, \
  unabhängig davon, ob der Einführer nach Artikel 2a von den Verpflichtungen aus dieser \
  Verordnung befreit ist."

def zitat_art5_4 : Zitat := zitat "02023R0956-20251020" "Art. 5 Abs. 4"
  "Abweichend von Absatz 1 gilt im Falle der Vergabe der Übertragungskapazität für die Einfuhr von \
  Strom im Wege der expliziten Kapazitätsvergabe die Person, an die die Kapazität für die Einfuhr \
  vergeben wurde und die diese Einfuhrkapazität nominiert, für die Zwecke dieser Verordnung als \
  zugelassener CBAM-Anmelder in dem Mitgliedstaat, in dem sie die Stromeinfuhr in der \
  Zollanmeldung deklariert."

def zitat_art5_5_ga_de : Zitat := zitat "02023R0956-20251020" "Art. 5 Abs. 5 Buchst. ga"
  "die Nummer des Zertifikats des zugelassenen Wirtschaftsbeteiligten (AEO-Zertifikat), sofern dem \
  Antragsteller der Status eines zugelassenen CBAM-Anmelders erteilt wurde, gemäß Artikel 38 der \
  Verordnung (EU) Nr. 952/2013;"

def zitat_art17_2 : Zitat := zitat "02023R0956-20251020" "Art. 17 Abs. 2"
  "Für die Gewährung des Status eines zugelassenen CBAM-Anmelders gelten die folgenden Kriterien: \
  a) Der Antragsteller war an keinen schwerwiegenden oder wiederholten Verstößen gegen die zoll- \
  oder steuerrechtlichen Vorschriften, die Marktmissbrauchsregeln oder diese Verordnung bzw. im \
  Rahmen dieser Verordnung erlassene delegierte Rechtsakte oder Durchführungsrechtsakte beteiligt \
  und insbesondere hat er in den fünf Jahren vor der Antragstellung keine schweren Straftaten im \
  Rahmen seiner Geschäftstätigkeit begangen; b) der Antragsteller erbringt den Nachweis über seine \
  finanzielle und operative Leistungsfähigkeit zur Erfüllung der Pflichten gemäß dieser Verordnung; \
  c) der Antragsteller ist in dem Mitgliedstaat niedergelassen, in dem der Antrag gestellt wird, \
  und d) dem Antragsteller wurde eine EORI-Nummer gemäß Artikel 9 der Verordnung (EU) Nr. 952/2013 \
  zugewiesen."

def zitat_art17_5 : Zitat := zitat "02023R0956-20251020" "Art. 17 Abs. 5"
  "Damit die Erfüllung der Kriterien gemäß Absatz 2 Buchstabe b des vorliegenden Artikels \
  gewährleistet ist, verlangt die zuständige Behörde die Leistung einer Sicherheit, wenn der \
  Antragsteller nicht in den zwei Geschäftsjahren vor dem Jahr, in dem der Antrag gemäß Artikel 5 \
  Absatz 1 gestellt wurde, durchgängig niedergelassen war."

def zitat_art17_7a : Zitat := zitat "02023R0956-20251020" "Art. 17 Abs. 7a"
  "Abweichend von Artikel 4 kann ein Einführer oder indirekter Zollvertreter, der bis zum 31. März \
  2026 einen Antrag gemäß Artikel 5 gestellt hat, vorläufig weiterhin Waren einführen, bis die \
  zuständige Behörde eine Entscheidung gemäß diesem Artikel trifft."

def zitat_art25_1 : Zitat := zitat "02023R0956-20251020" "Art. 25 Abs. 1"
  "Unbeschadet des Artikels 2a gestatten die Zollbehörden die Einfuhr von Waren durch andere \
  Personen als zugelassene CBAM-Anmelder nicht."

def zitat_art25a_1_4 : Zitat := zitat "02023R0956-20251020" "Art. 25a Abs. 1"
  "Diese Informationen enthalten eine Liste derjenigen Einführer, die 90 % des massenbasierten \
  Schwellenwerts überschreiten."

def zitat_art25a_4 : Zitat := zitat "02023R0956-20251020" "Art. 25a Abs. 4"
  "Zwecks Feststellung, ob ein Einführer den massenbasierten Schwellenwert überschritten hat, lässt \
  die zuständige Behörde eine Vorgehensweise, Vorkehrung oder eine Reihe solcher Vorgehensweisen \
  oder Vorkehrungen außer Acht, die in erster Linie oder als einem der Hauptzwecke dazu eingeführt \
  wurden, den massenbasierten Schwellenwert zu unterschreiten, und welche unangemessen sind."

def zitat_art27_2_b : Zitat := zitat "02023R0956-20251020" "Art. 27 Abs. 2 Buchst. b"
  "die künstliche Aufteilung von Einfuhren, auch mittels unangemessener Vorkehrungen, um eine \
  Überschreitung des massenbasierten Schwellenwerts zu vermeiden."

def zitat_anhang_vii_1 : Zitat := zitat "02023R0956-20251020" "Anhang VII Nr. 1"
  "1. Der in Artikel 2a genannte massenbasierte Schwellenwert wird auf 50 Tonnen Eigenmasse \
  festgesetzt."

def zitat_anhang_iii_1 : Zitat := zitat "02023R0956-20251020" "Anhang III Nr. 1"
  "Die vorliegende Verordnung gilt nicht für Waren mit Ursprung in den folgenden Ländern: — Island \
  — Liechtenstein — Norwegen — Schweiz Die vorliegende Verordnung gilt nicht für Waren mit Ursprung \
  in den folgenden Gebieten: — Büsingen — Helgoland — Livigno — Ceuta — Melilla"

def zitat_erwg11_omnibusI : Zitat := zitat "32025R2083" "ErwG 11"
  "es Einführern und indirekten Zollvertretern, die bis zum 31. März 2026 einen Antrag auf \
  Zulassung gestellt haben, zu gestatten, die Waren im Jahr 2026 bis zur Entscheidung über die \
  Erteilung der Zulassung auch nach Überschreitung des massenbasierten Schwellenwerts weiterhin \
  einzuführen."

/-! ## 1. Warenkategorien, Treibhausgase, KN-Codes und Zollverfahren (Art. 2, Art. 6 Abs. 3–5, Anhänge I–II) -/

/-- Die 6 Warenkategorien des Anhangs I der CBAM-VO (Chemikalien umfasst ausschließlich Wasserstoff
    `KN 2804 10 00`). -/
inductive AnhangIKategorie where
  | zement
  | strom
  | duengemittel
  | eisenUndStahl
  | aluminium
  | wasserstoff
deriving DecidableEq, Repr

/-- Alle 6 Warenkategorien des Anhangs I. -/
def AnhangIKategorie.alle : List AnhangIKategorie :=
  [.zement, .strom, .duengemittel, .eisenUndStahl, .aluminium, .wasserstoff]

theorem anhangIKategorie_alle_laenge : AnhangIKategorie.alle.length = 6 := rfl
theorem anhangIKategorie_alle_nodup : AnhangIKategorie.alle.Nodup := by decide
theorem anhangIKategorie_mem_alle (k : AnhangIKategorie) : k ∈ AnhangIKategorie.alle := by
  cases k <;> decide

/-- Die von Anhang I erfassten Treibhausgase. -/
inductive Treibhausgas where
  | kohlendioxid
  | distickstoffoxid
  | perfluorierteKohlenwasserstoffe
deriving DecidableEq, Repr

/-- Von Anhang I je Warenkategorie grundsätzlich erfasste Treibhausgase (bei Düngemitteln ohne
    Ammoniak `2814` zusätzlich `N2O`; bei Aluminium zusätzlich `PFC`). -/
def treibhausgaseKategorie : AnhangIKategorie → List Treibhausgas
  | .zement => [.kohlendioxid]
  | .strom => [.kohlendioxid]
  | .duengemittel => [.kohlendioxid, .distickstoffoxid]
  | .eisenUndStahl => [.kohlendioxid]
  | .aluminium => [.kohlendioxid, .perfluorierteKohlenwasserstoffe]
  | .wasserstoff => [.kohlendioxid]

/-- Feinklassifikation einer Ware in Anhang I / Anhang II einschließlich gesetzlich ausgenommener
    KN-Positionen und der Sonderstellung agglomerierter Eisenerze (`KN 2601 12 00`). -/
inductive WarenKnEinstufung where
  /-- Anhang I Zement (inkl. gebrannter kaolinhaltiger Ton `ex 2507 00 80`, Klinker, Portland- u. a.
      Zement `2523`). Nicht in Anhang II → direkte **und** indirekte Emissionen. -/
  | zementAnhangI
  /-- Anhang I Strom (`2716 00 00`). Auch in Anhang II → nur direkte Emissionen. -/
  | stromAnhangI
  /-- Anhang I Düngemittel (`2808`, `2814`, `2834 21 00`, `3102`, `3105` ohne `3105 60 00`).
      Nicht in Anhang II → direkte **und** indirekte Emissionen. -/
  | duengemittelAnhangI
  /-- **Sonderposition Anhang I (`2601 12 00` — Agglomerierte Eisenerze und ihre Konzentrate):**
      In Anhang I unter *Eisen und Stahl* gelistet, fehlt aber in **Anhang II** → nach Art. 7
      Abs. 1 Satz 2 unterliegen sie sowohl direkten als auch indirekten Emissionen! -/
  | eisenStahlAgglomerierteErze_2601_12_00
  /-- Übrige Waren der Kategorie Eisen und Stahl in Anhang I (`72` ohne ausgenommene Ferrolegierungen
      und `7204`, sowie `7301`–`7311`, `7318`, `7326`). Auch in Anhang II → nur direkte Emissionen. -/
  | eisenStahlSonstigeAnhangI
  /-- Anhang I Aluminium (`7601`, `7603`–`7614`, `7616`). Auch in Anhang II → nur direkte Emissionen. -/
  | aluminiumAnhangI
  /-- Anhang I Chemikalien: Wasserstoff (`2804 10 00`). Auch in Anhang II → nur direkte Emissionen. -/
  | wasserstoffAnhangI
  /-- Ausdrücklich aus Anhang I ausgenommene Positionen (z. B. nicht gebrannter kaolinhaltiger Ton
      `ex 2507 00 80`, PK-Düngemittel `3105 60 00`, Ferrolegierungen `7202 2`/`7202 30 00` ff.,
      Eisen- und Stahlschrott `7204`, vorgefertigte Gebäude `9406`, isolierte Alukabel) oder sonstige
      Waren außerhalb Anhang I. -/
  | nichtInAnhangI
deriving DecidableEq, Repr

/-- Ordnet eine `WarenKnEinstufung` ihrer Anhang-I-Kategorie zu (`none`, wenn außerhalb Anhang I). -/
def kategorieVonWare : WarenKnEinstufung → Option AnhangIKategorie
  | .zementAnhangI => some .zement
  | .stromAnhangI => some .strom
  | .duengemittelAnhangI => some .duengemittel
  | .eisenStahlAgglomerierteErze_2601_12_00 => some .eisenUndStahl
  | .eisenStahlSonstigeAnhangI => some .eisenUndStahl
  | .aluminiumAnhangI => some .aluminium
  | .wasserstoffAnhangI => some .wasserstoff
  | .nichtInAnhangI => none

/-- Art. 7 Abs. 1 Satz 2 i. V. m. Anhang II: Werden bei der Ware ausschließlich **direkte**
    Emissionen berechnet und berücksichtigt?
    * `true` für Strom, Wasserstoff, Aluminium und Eisen/Stahl *außer* `2601 12 00`.
    * `false` für Zement, Düngemittel sowie **agglomerierte Eisenerze (`2601 12 00`)**, die in
      Anhang I enthalten sind, aber in Anhang II fehlen! -/
def nurDirekteEmissionenAnhangII : WarenKnEinstufung → Bool
  | .stromAnhangI
  | .eisenStahlSonstigeAnhangI
  | .aluminiumAnhangI
  | .wasserstoffAnhangI => true
  | .zementAnhangI
  | .duengemittelAnhangI
  | .eisenStahlAgglomerierteErze_2601_12_00
  | .nichtInAnhangI => false

/-- Maßgebliches Zoll- oder Verbringungsverfahren für die CBAM-Erfassung (Art. 2 Abs. 1–2,
    Art. 3 Nr. 4, Art. 6 Abs. 3–5, Art. 34). -/
inductive ZollVerfahrenCBAM where
  /-- Reguläre Überlassung zum zollrechtlich freien Verkehr (Art. 201 UZK, Art. 2 Abs. 1). -/
  | ueberlassungFreierVerkehrArt201
  /-- Überlassung von in der aktiven Veredelung aus Anhang-I-Vorprodukten entstandenen
      Veredelungserzeugnissen nach Art. 256 UZK — auch wenn das Veredelungserzeugnis selbst
      nicht in Anhang I steht (Art. 2 Abs. 1, Art. 6 Abs. 3 Satz 1). -/
  | aktiveVeredelungErzeugnisArt256 (vorproduktInAnhangI : WarenKnEinstufung)
  /-- Rückwaren aus der aktiven Veredelung nach Art. 205 UZK — nach Art. 6 Abs. 3 Satz 2 und
      Art. 34 Abs. 1 Satz 2 ausdrücklich **erfasst**! -/
  | aktiveVeredelungRueckwareArt205 (vorproduktInAnhangI : WarenKnEinstufung)
  /-- Passive Veredelung nach Art. 259 UZK: in der Regelphase nur Emissionen des Drittlands-
      Veredelungsvorgangs (Art. 6 Abs. 4); im Übergangszeitraum ausgenommen (Art. 34 Abs. 2 Buchst. a). -/
  | passiveVeredelungArt259
  /-- Rückwaren nach Art. 203 UZK: in der Regelphase mit grauen Emissionen „Null“ separat
      anzugeben (Art. 6 Abs. 5); im Übergangszeitraum ausgenommen (Art. 34 Abs. 2 Buchst. b). -/
  | rueckwareArt203
  /-- Verbringung auf eine künstliche Insel / Offshore-Struktur auf Festlandsockel oder in AWZ
      eines Mitgliedstaats (Art. 2 Abs. 2; gilt erst ab 1. 1. 2026 nach Art. 36 Abs. 2 Buchst. b). -/
  | offshoreFestlandsockelOderAwzArt2Abs2
  /-- Sonstiges Nicht-Einfuhr-Verfahren (z. B. externe Durchfuhr, Zolllager ohne Überlassung
      zum zollrechtlich freien Verkehr). -/
  | keineUeberlassungFreierVerkehr
deriving DecidableEq, Repr

/-- Bestimmt die CBAM-maßgebliche Anhang-I-Ware unter Berücksichtigung der aktiven Veredelung
    nach Art. 2 Abs. 1 und Art. 6 Abs. 3 (bei aktiver Veredelung kommt es auf das überführte
    Anhang-I-Vorprodukt an, auch wenn das Veredelungserzeugnis selbst nicht in Anhang I steht). -/
def massgeblicheCbamWare (eingefuehrteWare : WarenKnEinstufung)
    (verfahren : ZollVerfahrenCBAM) : WarenKnEinstufung :=
  match verfahren with
  | .aktiveVeredelungErzeugnisArt256 vorprodukt => vorprodukt
  | .aktiveVeredelungRueckwareArt205 vorprodukt => vorprodukt
  | .keineUeberlassungFreierVerkehr => .nichtInAnhangI
  | _ => eingefuehrteWare

/-! ## 2. Gebiets-, Offshore- und EU-EHS-Ausnahmen (Art. 2 Abs. 3a–11 & Anhang III) -/

/-- Die 4 in Anhang III Nr. 1 ausgenommenen Drittländer (EWR-EFTA + Schweiz). -/
inductive AnhangIIINr1Land where
  | island
  | liechtenstein
  | norwegen
  | schweiz
deriving DecidableEq, Repr

/-- Die 5 in Anhang III Nr. 1 ausgenommenen Gebiete außerhalb des Zollgebiets der Union. -/
inductive AnhangIIINr1Gebiet where
  | buesingen
  | helgoland
  | livigno
  | ceuta
  | melilla
deriving DecidableEq, Repr

/-- Nichtpräferenzieller Ursprung bzw. Erzeugungsort der Ware (Art. 2 Abs. 3a–7, Art. 3 Nr. 7,
    Anhang III). -/
inductive UrsprungsLage where
  /-- Zollgebiet der Union (kein Drittlandsursprung nach Art. 2 Abs. 1, Art. 3 Nr. 6–7). -/
  | zollgebietDerUnion
  /-- In Anhang III Nr. 1 gelistetes Drittland (IS, LI, NO, CH). -/
  | anhangIIINr1Land (land : AnhangIIINr1Land)
  /-- In Anhang III Nr. 1 gelistetes Gebiet (Büsingen, Helgoland, Livigno, Ceuta, Melilla). -/
  | anhangIIINr1Gebiet (gebiet : AnhangIIINr1Gebiet)
  /-- In Anhang III Nr. 2 gelistetes Drittland/Gebiet (Strom-Marktkopplung, Art. 2 Abs. 7–8). -/
  | anhangIIINr2StromMarktkopplung
  /-- Festlandsockel oder ausschließliche Wirtschaftszone (AWZ) eines Mitgliedstaats
      (Art. 2 Abs. 3a). -/
  | festlandsockelOderAwzMitgliedstaat
  /-- Festlandsockel oder AWZ eines in Anhang III Nr. 1 gelisteten Landes/Gebiets
      (Art. 2 Abs. 3a). -/
  | festlandsockelOderAwzAnhangIIINr1
  /-- Festlandsockel oder AWZ eines in Anhang III Nr. 2 gelisteten Landes/Gebiets
      (Art. 2 Abs. 3a Buchst. a vs. Buchst. b!). -/
  | festlandsockelOderAwzAnhangIIINr2
  /-- Sonstiges nicht ausgenommenes Drittland oder Gebiet. -/
  | sonstigesDrittland
deriving DecidableEq, Repr

/-- Prüft die gebiets- und offshorebezogene Befreiung nach Art. 2 Abs. 1, 3a, 4 und 7 i. V. m.
    Anhang III.
    * **Festlandsockel / AWZ eines Mitgliedstaats oder eines Anhang-III-Nr.-1-Landes:** Nach Art. 2
      Abs. 1 und 4 CBAM-VO i. V. m. dem nichtpräferenziellen Ursprungsrecht (Art. 60 UZK; vgl.
      für Strom und Wasserstoff ausdrücklich Art. 2 Abs. 3a und ErwG 17 VO (EU) 2025/2083)
      sind **alle** Anhang-I-Waren mit Ursprung auf dem Festlandsockel oder in der AWZ eines
      Mitgliedstaats oder eines in Anhang III Nr. 1 gelisteten Landes/Gebiets vom Anwendungsbereich
      ausgenommen (`true`); Art. 2 Abs. 3a stellt dies für Strom und Wasserstoff klar.
    * **Anhang III Nr. 2 (reine Strom-Marktkopplungs-Ausnahme, derzeit leer):** Nimmt ausschließlich
      **Strom** (Art. 2 Abs. 7 und Art. 2 Abs. 3a Buchst. a) aus, keine anderen Waren. -/
def ursprungVonCbamAusgenommen (kat : AnhangIKategorie) (ursprung : UrsprungsLage) : Bool :=
  match ursprung with
  | .zollgebietDerUnion => true
  | .anhangIIINr1Land _ => true
  | .anhangIIINr1Gebiet _ => true
  | .anhangIIINr2StromMarktkopplung => kat == .strom
  | .festlandsockelOderAwzMitgliedstaat => true
  | .festlandsockelOderAwzAnhangIIINr1 => true
  | .festlandsockelOderAwzAnhangIIINr2 => kat == .strom
  | .sonstigesDrittland => false

/-- Art. 2 Abs. 6: Kumulative Voraussetzungen für die Aufnahme eines Drittlands/Gebiets in
    Anhang III Nr. 1 (EU-EHS-Geltung oder vollständige EHS-Verknüpfung + tatsächliche CO2-Bepreisung
    ohne über das EU-EHS hinausgehende Abzüge). -/
def anhangIIINr1AufnahmeZulaessigArt2Abs6
    (euEhsGiltOderVollstaendigVerknuepft : Option Bool)
    (co2PreisTatsaechlichOhneUebermaessigeAbzuege : Option Bool) : Ergebnis :=
  ergebnisUnd
    (optionBoolZuErgebnis euEhsGiltOderVollstaendigVerknuepft)
    (optionBoolZuErgebnis co2PreisTatsaechlichOhneUebermaessigeAbzuege)

theorem anhangIIINr1AufnahmeZulaessigArt2Abs6_monoton
    {a₁ a₂ b₁ b₂ : Option Bool}
    (ha : optionBoolInfoLe a₁ a₂) (hb : optionBoolInfoLe b₁ b₂) :
    ergebnisInfoLe
      (anhangIIINr1AufnahmeZulaessigArt2Abs6 a₁ b₁)
      (anhangIIINr1AufnahmeZulaessigArt2Abs6 a₂ b₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolZuErgebnis_monoton hb)

/-- Art. 2 Abs. 9 Buchst. b–c: Gesetzliche numerische Grenzwerte für die Streichung eines
    Drittlands aus Anhang III Nr. 2 (Strom-Marktkopplung). -/
def grenzeFossileStromFoerderungGrammCo2JeKwh : Nat := 550
def grenzeStromEmissionsAnstiegProzentArt2Abs9 : Nat := 5

/-- Art. 2 Abs. 9: Muss ein in Anhang III Nr. 2 aufgeführtes Drittland aus der Strom-Ausnahmeliste
    gestrichen werden? (Streichung bei Vorliegen *mindestens einer* der drei Bedingungen a–c):
    * **Buchst. b** nennt die Förderung neuer Erzeugungskapazitäten mit `> 550 g CO2/kWh` ausdrücklich
      nur als **nicht abschließendes Regelbeispiel** (*„wie etwa ...“*); sonstige den
      Dekarbonisierungszielen zuwiderlaufende Schritte werden daher ehrlich über
      `sonstigeZuwiderlaufendeSchritteArt2Abs9b` (`none` → `.offen`) geprüft!
    * **Buchst. c** verlangt einen Emissionsanstieg von `≥ 5 %` gegenüber dem 1. 1. 2026 **infolge
      gestiegener Stromausfuhren in die Union** (*„as a result of increased exports of electricity to
      the Union“*); die Kausalität wird über `kausalDurchErhoehteStromausfuhrenArt2Abs9c`
      (`none` → `.offen`) geprüft! -/
def streichungAnhangIIINr2GebotenArt2Abs9
    (unvereinbarOderKeinFortschrittBuchstA : Option Bool)
    (foerdertNeueFossileKapazitaetGrammCo2JeKwh : Option Nat)
    (emissionsAnstiegStromProzentSeit20260101 : Option Nat)
    (sonstigeZuwiderlaufendeSchritteArt2Abs9b : Option Bool := none)
    (kausalDurchErhoehteStromausfuhrenArt2Abs9c : Option Bool := none) : Ergebnis :=
  let bedA := optionBoolZuErgebnis unvereinbarOderKeinFortschrittBuchstA
  let beispielB : Ergebnis :=
    match foerdertNeueFossileKapazitaetGrammCo2JeKwh with
    | none => .offen
    | some g => boolZuErgebnis (g > grenzeFossileStromFoerderungGrammCo2JeKwh)
  let bedB : Ergebnis :=
    ergebnisOder beispielB (optionBoolZuErgebnis sonstigeZuwiderlaufendeSchritteArt2Abs9b)
  let prozentC : Ergebnis :=
    match emissionsAnstiegStromProzentSeit20260101 with
    | none => .offen
    | some p => boolZuErgebnis (p ≥ grenzeStromEmissionsAnstiegProzentArt2Abs9)
  let bedC : Ergebnis :=
    ergebnisUnd prozentC (optionBoolZuErgebnis kausalDurchErhoehteStromausfuhrenArt2Abs9c)
  ergebnisOder bedA (ergebnisOder bedB bedC)

theorem streichungAnhangIIINr2GebotenArt2Abs9_monoton
    {a₁ a₂ s₁ s₂ k₁ k₂ : Option Bool} {b₁ b₂ c₁ c₂ : Option Nat}
    (ha : optionBoolInfoLe a₁ a₂) (hb : optionNatInfoLe b₁ b₂) (hc : optionNatInfoLe c₁ c₂)
    (hs : optionBoolInfoLe s₁ s₂) (hk : optionBoolInfoLe k₁ k₂) :
    ergebnisInfoLe
      (streichungAnhangIIINr2GebotenArt2Abs9 a₁ b₁ c₁ s₁ k₁)
      (streichungAnhangIIINr2GebotenArt2Abs9 a₂ b₂ c₂ s₂ k₂) := by
  unfold streichungAnhangIIINr2GebotenArt2Abs9
  refine ergebnisOder_monoton (optionBoolZuErgebnis_monoton ha)
    (ergebnisOder_monoton (ergebnisOder_monoton ?_ (optionBoolZuErgebnis_monoton hs))
      (ergebnisUnd_monoton ?_ (optionBoolZuErgebnis_monoton hk)))
  · rcases hb with rfl | rfl
    · exact ergebnisInfoLe_offen _
    · exact ergebnisInfoLe_refl _
  · rcases hc with rfl | rfl
    · exact ergebnisInfoLe_offen _
    · exact ergebnisInfoLe_refl _

/-! ## 3. Sachlicher und räumlicher Grundanwendungsbereich (Art. 2 Abs. 1–4) -/

/-- Sachverhalt zur Prüfung des sachlich-räumlichen Grundanwendungsbereichs nach Art. 2 Abs. 1–4
    (vor Anwendung der De-minimis-Ausnahme nach Art. 2a). -/
structure GrundGeltungsLageArt2 where
  datum : DatumZahl
  eingefuehrteWare : WarenKnEinstufung
  verfahren : ZollVerfahrenCBAM
  ursprung : UrsprungsLage
  /-- Art. 2 Abs. 3: Im Rahmen militärischer Aktivitäten zu befördernde/verwendende Ware
      (Art. 1 Nr. 49 DelVO (EU) 2015/2446)? Standardmäßig `none` (→ `.offen`, kein stiller
      optimistischer Default). -/
  militaerischeAktivitaetArt2Abs3 : Option Bool := none
deriving DecidableEq, Repr

/-- Stichtag Beginn des Übergangszeitraums (Art. 32, Art. 36 Abs. 2): `1. Oktober 2023`. -/
def stichtagUebergangBeginn : DatumZahl := 20231001

/-- Stichtag Beginn der Regelphase und Geltung von Art. 2 Abs. 2, Art. 2a, Art. 4 (Art. 36 Abs. 2
    Buchst. b): `1. Januar 2026`. -/
def stichtagRegelphaseBeginn : DatumZahl := 20260101

/-- Art. 2 Abs. 1–4 & Art. 36 Abs. 2: Fällt die konkrete Einfuhr/Verbringung (vor Art. 2a) in den
    Anwendungsbereich der CBAM-VO?
    * Vor dem `1. 10. 2023` gilt die Verordnung nicht (`.nein`).
    * Offshore-Verbringung nach Art. 2 Abs. 2 gilt erst ab `1. 1. 2026` (Art. 36 Abs. 2 Buchst. b).
    * Passive Veredelung (Art. 259 UZK) und Rückwaren (Art. 203 UZK) sind im Übergangszeitraum
      (`20231001`–`20251231`) von der Berichtspflicht nach Art. 34 Abs. 2 ausgenommen; ab
      `20260101` gelten Art. 6 Abs. 4–5 (wobei Rückwaren nach Art. 203 mit „Null“ deklariert werden).
    * Militärausnahme nach Art. 2 Abs. 3 schließt den Anwendungsbereich vollständig aus. -/
def imGrundAnwendungsbereichArt2 (g : GrundGeltungsLageArt2) : Ergebnis :=
  if g.datum < stichtagUebergangBeginn then
    .nein
  else
    let ware := massgeblicheCbamWare g.eingefuehrteWare g.verfahren
    match kategorieVonWare ware with
    | none => .nein
    | some kat =>
      if ursprungVonCbamAusgenommen kat g.ursprung then
        .nein
      else
        let verfahrenAktiv : Bool :=
          match g.verfahren with
          | .keineUeberlassungFreierVerkehr => false
          | .offshoreFestlandsockelOderAwzArt2Abs2 => g.datum ≥ stichtagRegelphaseBeginn
          | .passiveVeredelungArt259 | .rueckwareArt203 => g.datum ≥ stichtagRegelphaseBeginn
          | .ueberlassungFreierVerkehrArt201
          | .aktiveVeredelungErzeugnisArt256 _
          | .aktiveVeredelungRueckwareArt205 _ => true
        if !verfahrenAktiv then
          .nein
        else
          optionBoolNichtZuErgebnis g.militaerischeAktivitaetArt2Abs3

theorem imGrundAnwendungsbereichArt2_monoton
    (g₁ g₂ : GrundGeltungsLageArt2)
    (hd : g₁.datum = g₂.datum)
    (hw : g₁.eingefuehrteWare = g₂.eingefuehrteWare)
    (hv : g₁.verfahren = g₂.verfahren)
    (hu : g₁.ursprung = g₂.ursprung)
    (hm : optionBoolInfoLe g₁.militaerischeAktivitaetArt2Abs3 g₂.militaerischeAktivitaetArt2Abs3) :
    ergebnisInfoLe (imGrundAnwendungsbereichArt2 g₁) (imGrundAnwendungsbereichArt2 g₂) := by
  cases g₁; cases g₂; simp only at hd hw hv hu hm
  subst hd; subst hw; subst hv; subst hu
  rcases hm with hNone | hEq
  · subst hNone
    simp only [imGrundAnwendungsbereichArt2]
    split
    · exact ergebnisInfoLe_refl _
    · split
      · exact ergebnisInfoLe_refl _
      · split
        · exact ergebnisInfoLe_refl _
        · split <;> (first | exact ergebnisInfoLe_refl _ | (split <;> first | exact ergebnisInfoLe_refl _ | exact ergebnisInfoLe_offen _))
  · subst hEq
    exact ergebnisInfoLe_refl _

/-! ## 4. Omnibus-I 50-Tonnen-Schwelle (Art. 2a, Art. 25a, Anhang VII) vs. 150-EUR-Altfassung (Art. 2 Abs. 3 a. F.) -/

/-- Normenfassung für die Bagatell- bzw. De-minimis-Ausnahme. -/
inductive CbamSchwellenFassung where
  /-- Amtsblatt-Erstfassung `32023R0956` (Art. 2 Abs. 3 Buchst. a–b): `≤ 150 EUR` Einzelwert je
      Sendung bzw. im persönlichen Reisegepäck (galt auch für Wasserstoff!). -/
  | erstfassung2023_150Eur
  /-- Geltende Omnibus-I-Fassung `02023R0956-20251020` (Art. 2a & Anhang VII Nr. 1, anwendbar ab
      `1. 1. 2026` nach Art. 36 Abs. 2 Buchst. b): einheitlicher massenbasierter Jahresschwellenwert
      von `50 Tonnen` (`50 000 kg`) Eigenmasse je Einführer und Kalenderjahr — **ohne** Strom und
      **ohne** Wasserstoff! -/
  | omnibusI2025_50Tonnen
deriving DecidableEq, Repr

/-- Gesetzlicher massenbasierter Schwellenwert nach Anhang VII Nr. 1 in Tonnen (`50 t`). -/
def schwelleMasseTonnenOmnibusI : Nat := 50

/-- Gesetzlicher massenbasierter Schwellenwert nach Anhang VII Nr. 1 in Kilogramm (`50 000 kg`),
    für exakte ganzzahlige Grenzwertmodellierung ohne Rundungsverluste bei kg-Sendungen. -/
def schwelleMasseKgOmnibusI : Nat := 50_000

/-- 90-%-Überwachungsschwelle nach Art. 25a Abs. 1 UAbs. 3 in Kilogramm (`45 000 kg` = `45 t`). -/
def fruehwarnSchwelle90ProzentKg : Nat := 45_000

/-- Historische Sendungsbagatelle nach Art. 2 Abs. 3 Buchst. a–b `32023R0956` i. V. m. Art. 23
    VO (EG) Nr. 1186/2009 in vollen EUR (`150 EUR`). -/
def schwelleEinzelwertEur2023 : Nat := 150

/-- Mindestabweichung in Tonnen, ab der die Kommission den Schwellenwert per delegiertem Rechtsakt
    ändern muss (Art. 2a Abs. 3: „um mehr als 15 Tonnen“). -/
def schwellenAnpassungsAbweichungTonnen : Nat := 15

/-- Art. 2a Abs. 4 & Anhang VII Nr. 2: Gilt der massenbasierte 50-Tonnen-Schwellenwert für diese
    Warenkategorie?
    * `true` ausschließlich für die vier Sektoren **Zement**, **Düngemittel**, **Eisen und Stahl**
      sowie **Aluminium**.
    * `false` für **Strom** und **Wasserstoff**! -/
def faelltUnterMassenSchwelleArt2a : AnhangIKategorie → Bool
  | .zement | .duengemittel | .eisenUndStahl | .aluminium => true
  | .strom | .wasserstoff => false

/-- Sachverhalt zur Prüfung der De-minimis-Ausnahme im Fassungsvergleich (`32023R0956` vs.
    `02023R0956-20251020`).
    * **Eingabedomäne (`Nat`):** `kumulierteJahresEigenmasseKg` und `zuzurechnendeUmgehungsMasseKg`
      in vollen Kilogramm (oder aufgerundeten ganzen kg, damit Bruchteile oberhalb `50 000 kg`
      niemals abgerundet werden); `sendungsEinzelwertEur : Option Nat := none` in vollen EUR
      (`none` → `.offen` unter `.erstfassung2023_150Eur`, kein stiller 0-EUR-Default!). -/
structure DeMinimisLage where
  kategorie : AnhangIKategorie
  /-- Kumulierte Eigenmasse (in kg) aller bereits in diesem Kalenderjahr eingeführten Waren der
      vier Art.-2a-Sektoren eines Einführers einschließlich der aktuellen Sendung. -/
  kumulierteJahresEigenmasseKg : Nat
  /-- Art. 25a Abs. 4 / Art. 27 Abs. 2 Buchst. b: Durch unangemessene Vorkehrungen (z. B. künstliche
      Aufteilung) dem Einführer zuzurechnende weitere Eigenmasse in kg. -/
  zuzurechnendeUmgehungsMasseKg : Nat := 0
  /-- Art. 25a Abs. 4: Liegt nach Feststellung der zuständigen Behörde eine unangemessene
      Umgehungs-Vorkehrung vor? (`none` → unbekannt / laufende Prüfung; bei
      `zuzurechnendeUmgehungsMasseKg = 0` ohne Auswirkung). -/
  unangemesseneUmgehungsVorkehrung : Option Bool := none
  /-- Nur für historischen Vergleich `erstfassung2023_150Eur`: Einzelwert der Sendung in EUR
      (`none` → `.offen`, verhindert fälschliche Befreiung ohne Wertangabe!). -/
  sendungsEinzelwertEur : Option Nat := none
deriving DecidableEq, Repr

/-- Mengen- und Umgehungslage nach Art. 2a / Art. 25a Abs. 4 ohne redundantes Kategoriefeld:
    In `ZollFreigabeLageArt25` wird die Warenkategorie eindeutig aus `grund.eingefuehrteWare` und
    `grund.verfahren` über `massgeblicheCbamWare` abgeleitet, sodass widersprüchliche Eingaben
    (z. B. Strom-Einfuhr mit Zement-De-minimis-Lage) typseitig ausgeschlossen sind. -/
structure DeMinimisMengenLage where
  kumulierteJahresEigenmasseKg : Nat
  zuzurechnendeUmgehungsMasseKg : Nat := 0
  unangemesseneUmgehungsVorkehrung : Option Bool := none
  sendungsEinzelwertEur : Option Nat := none
deriving DecidableEq, Repr

/-- Verbindet eine kategoriefreie `DeMinimisMengenLage` mit der abgeleiteten Anhang-I-Kategorie. -/
def DeMinimisMengenLage.mitKategorie (kat : AnhangIKategorie)
    (m : DeMinimisMengenLage) : DeMinimisLage :=
  { kategorie := kat
    kumulierteJahresEigenmasseKg := m.kumulierteJahresEigenmasseKg
    zuzurechnendeUmgehungsMasseKg := m.zuzurechnendeUmgehungsMasseKg
    unangemesseneUmgehungsVorkehrung := m.unangemesseneUmgehungsVorkehrung
    sendungsEinzelwertEur := m.sendungsEinzelwertEur }

/-- Prüft, ob die Einfuhr nach der jeweiligen Normenfassung von den CBAM-Verpflichtungen befreit ist
    (Art. 2a Abs. 1 & 4 n. F. vs. Art. 2 Abs. 3 a. F.).
    * In `omnibusI2025_50Tonnen`:
      - Für **Strom** und **Wasserstoff** gilt Art. 2a nicht → stets `.nein` (Null-Schwelle!).
      - Überschreitet bereits die deklarierte Eigenmasse `50 000 kg` (`> 50 000`), greift Art. 2a
        nicht → `.nein` (unabhängig vom Ausgang einer Umgehungsprüfung!).
      - Bleibt die deklarierte Eigenmasse `≤ 50 000 kg`, aber eine mögliche Umgehungsvorkehrung
        würde den Schwellenwert sprengen (`kumuliert + umgangen > 50 000`), entscheidet
        `unangemesseneUmgehungsVorkehrung` (`some true` → `.nein`, `some false` → `.ja`,
        `none` → `.offen`).
    * In `erstfassung2023_150Eur`: Befreiung bei `sendungsEinzelwertEur = some eur` mit `eur ≤ 150`
      (`none` → `.offen`; ausgenommen Strom, der nicht als Einzelsendung i. S. d. Art. 23
      VO (EG) Nr. 1186/2009 gilt; Wasserstoff-Flaschen fielen dagegen unter die 150-EUR-Grenze). -/
def istDeMinimisBefreit (fassung : CbamSchwellenFassung) (d : DeMinimisLage) : Ergebnis :=
  match fassung with
  | .erstfassung2023_150Eur =>
    match d.kategorie with
    | .strom => .nein
    | _ =>
      match d.sendungsEinzelwertEur with
      | none => .offen
      | some eur => boolZuErgebnis (eur ≤ schwelleEinzelwertEur2023)
  | .omnibusI2025_50Tonnen =>
    if !faelltUnterMassenSchwelleArt2a d.kategorie then
      .nein
    else if d.kumulierteJahresEigenmasseKg > schwelleMasseKgOmnibusI then
      .nein
    else if d.kumulierteJahresEigenmasseKg + d.zuzurechnendeUmgehungsMasseKg ≤
        schwelleMasseKgOmnibusI then
      .ja
    else
      optionBoolNichtZuErgebnis d.unangemesseneUmgehungsVorkehrung

theorem istDeMinimisBefreit_monoton (fassung : CbamSchwellenFassung) (d₁ d₂ : DeMinimisLage)
    (hk : d₁.kategorie = d₂.kategorie)
    (hm : d₁.kumulierteJahresEigenmasseKg = d₂.kumulierteJahresEigenmasseKg)
    (hz : d₁.zuzurechnendeUmgehungsMasseKg = d₂.zuzurechnendeUmgehungsMasseKg)
    (he : optionNatInfoLe d₁.sendungsEinzelwertEur d₂.sendungsEinzelwertEur)
    (hu : optionBoolInfoLe d₁.unangemesseneUmgehungsVorkehrung d₂.unangemesseneUmgehungsVorkehrung) :
    ergebnisInfoLe (istDeMinimisBefreit fassung d₁) (istDeMinimisBefreit fassung d₂) := by
  cases d₁; cases d₂; simp only at hk hm hz he hu
  subst hk; subst hm; subst hz
  cases fassung
  · simp only [istDeMinimisBefreit]
    split
    · exact ergebnisInfoLe_refl _
    · rcases he with hNone | hEq
      · subst hNone; exact ergebnisInfoLe_offen _
      · subst hEq; exact ergebnisInfoLe_refl _
  · rcases hu with hNone | hEq
    · subst hNone
      simp only [istDeMinimisBefreit]
      split
      · exact ergebnisInfoLe_refl _
      · split
        · exact ergebnisInfoLe_refl _
        · split
          · exact ergebnisInfoLe_refl _
          · exact ergebnisInfoLe_offen _
    · subst hEq
      exact ergebnisInfoLe_refl _

/-- Umfang der Verpflichtungen eines Einführers bei unterjähriger Überschreitung des
    massenbasierten Schwellenwerts (Art. 2a Abs. 1 vs. Abs. 2). -/
inductive JahresPflichtUmfangArt2a where
  /-- Von den CBAM-Verpflichtungen für dieses Kalenderjahr befreit (Art. 2a Abs. 1; Hinweis in
      Zollanmeldung erforderlich). -/
  | befreitMitZollHinweis
  /-- **Alle** CBAM-Verpflichtungen für **sämtliche** im gesamten Kalenderjahr eingeführten Waren
      (einschließlich der vor der Schwellenüberschreitung eingeführten Mengen, Art. 2a Abs. 2;
      oder bei Strom/Wasserstoff stets ab der ersten Einheit nach Art. 2a Abs. 4). -/
  | vollpflichtigFuerAlleJahreseinfuhren
  /-- Offen wegen ungeklärter Umgehungsprüfung nach Art. 25a Abs. 4. -/
  | offen
deriving DecidableEq, Repr

/-- Modelliert die unterjährige Kumulierung (`bisherigeMasseKg + neueSendungKg`) nach Art. 2a
    Abs. 1–2 und Abs. 4: Sobald die kumulierte Jahresmenge `50 000 kg` überschreitet, erfasst die
    CBAM-Pflicht rückwirkend **alle** im Kalenderjahr eingeführten Waren! -/
def jahresPflichtNachSendungArt2a (kat : AnhangIKategorie)
    (bisherigeJahresMasseKg neueSendungKg : Nat)
    (umgehung : Option Bool := none) (umgehungsMasseKg : Nat := 0) :
    JahresPflichtUmfangArt2a :=
  match istDeMinimisBefreit .omnibusI2025_50Tonnen
      { kategorie := kat
        kumulierteJahresEigenmasseKg := bisherigeJahresMasseKg + neueSendungKg
        zuzurechnendeUmgehungsMasseKg := umgehungsMasseKg
        unangemesseneUmgehungsVorkehrung := umgehung } with
  | .ja => .befreitMitZollHinweis
  | .nein => .vollpflichtigFuerAlleJahreseinfuhren
  | .offen => .offen

/-- Art. 25a Abs. 1 UAbs. 3: Wird der Einführer auf die automatische 90-%-Überwachungsliste der
    Kommission gesetzt (`> 45 000 kg`, d. h. strikt über 90 % von `50 000 kg`)? -/
def aufFruehwarnListe90ProzentArt25a (kat : AnhangIKategorie) (jahresEigenmasseKg : Nat) : Bool :=
  faelltUnterMassenSchwelleArt2a kat && jahresEigenmasseKg > fruehwarnSchwelle90ProzentKg

/-- Art. 2a Abs. 3 Satz 2: Muss die Kommission den massenbasierten Schwellenwert per delegiertem
    Rechtsakt anpassen (wenn der neu ermittelte Schwellenwert um **mehr als 15 Tonnen** vom
    geltenden Schwellenwert abweicht)? -/
def schwellenAnpassungPflichtArt2aAbs3 (geltenderSchwellenwertTonnen neuerSchwellenwertTonnen : Nat) :
    Bool :=
  let diff :=
    if neuerSchwellenwertTonnen ≥ geltenderSchwellenwertTonnen then
      neuerSchwellenwertTonnen - geltenderSchwellenwertTonnen
    else
      geltenderSchwellenwertTonnen - neuerSchwellenwertTonnen
  diff > schwellenAnpassungsAbweichungTonnen

/-! ## 5. Zugelassener CBAM-Anmelder, indirekte Zollvertretung und vorläufige Einfuhr (Art. 4, 5, 17, 25) -/

/-- Niederlassung des Einführers (Art. 3 Nr. 19, Art. 5 Abs. 1–2). -/
inductive NiederlassungEinfuehrer where
  | inMitgliedstaat (ms : Mitgliedstaat)
  | nichtInMitgliedstaat
deriving DecidableEq, Repr

/-- Akteurskonstellation bei der Zollanmeldung (Art. 5 Abs. 1, 1a, 2, 4). -/
inductive AnmelderKonstellationArt5 where
  /-- In einem Mitgliedstaat niedergelassener Einführer handelt selbst (Art. 5 Abs. 1). -/
  | euEinfuehrerSelbst
  /-- In einem Mitgliedstaat niedergelassener Einführer benennt einen indirekten Zollvertreter
      (Art. 18 UZK), der sich bereit erklärt, als zugelassener CBAM-Anmelder zu fungieren
      (Art. 5 Abs. 1a). -/
  | euEinfuehrerMitIndirektemZollvertreter (vertreterEinverstanden : Bool)
  /-- Nicht in einem Mitgliedstaat niedergelassener Einführer: der indirekte Zollvertreter muss
      zwingend den Status eines zugelassenen CBAM-Anmelders erlangen (Art. 5 Abs. 2). -/
  | drittlandsEinfuehrerMitIndirektemZollvertreter
  /-- Stromeinfuhr bei expliziter Kapazitätsvergabe: die nominierende Person gilt gesetzlich als
      zugelassener CBAM-Anmelder (Art. 5 Abs. 4). -/
  | stromExpliziteKapazitaetsvergabeArt5Abs4
deriving DecidableEq, Repr

/-- Wer muss den Status eines zugelassenen CBAM-Anmelders innehaben (Art. 5 Abs. 1–2 & 4)? -/
inductive PflichtigerCBAMAnmelder where
  | einfuehrer
  | indirekterZollvertreter
  | stromKapazitaetsNominiererFiktionArt5Abs4
deriving DecidableEq, Repr

/-- Bestimmt den zuständigen CBAM-Anmelder nach Art. 5 Abs. 1, 1a, 2 und 4. -/
def zustaendigerCbamAnmelderArt5 : AnmelderKonstellationArt5 → PflichtigerCBAMAnmelder
  | .euEinfuehrerSelbst => .einfuehrer
  | .euEinfuehrerMitIndirektemZollvertreter true => .indirekterZollvertreter
  | .euEinfuehrerMitIndirektemZollvertreter false => .einfuehrer
  | .drittlandsEinfuehrerMitIndirektemZollvertreter => .indirekterZollvertreter
  | .stromExpliziteKapazitaetsvergabeArt5Abs4 => .stromKapazitaetsNominiererFiktionArt5Abs4

/-- Auslegungslesarten zum Verhältnis von **Art. 5 Abs. 1a Satz 1** zu **Satz 2** bei einem
    in der Union niedergelassenen Einführer mit einem indirekten Zollvertreter, der sich **nicht**
    bereit erklärt hat, als CBAM-Anmelder zu fungieren (`vertreterEinverstanden = false`):
    * `.offenUngeklaert` (Standard): Art. 5 Abs. 1a Satz 1 formuliert unbedingt (*„Ein indirekter
      Zollvertreter hat vor der Einfuhr von Waren in das Zollgebiet der Union den Status eines
      zugelassenen CBAM-Anmelders zu erlangen“*, wortgleich in DE, EN und FR), während Satz 2 das
      Fungieren als CBAM-Anmelder vom Einverständnis abhängig macht. Ohne Festlegung einer Lesart
      bleibt der Fall bei Art.-2a-Befreiung des EU-Einführers ehrlich `.offen`!
    * `.satz1Unbedingt`: Wörtliche Lesart des Satzes 1 — der indirekte Zollvertreter muss vor jeder
      CBAM-Wareneinfuhr zugelassen sein (`.ja`).
    * `.satz1AufSatz2Beschraenkt`: Systematische Lesart — Satz 1 gilt nur, soweit der indirekte
      Zollvertreter nach Satz 2 (Einverständnis) oder Abs. 2 (Drittlandseinführer) als
      CBAM-Anmelder fungiert; andernfalls richtet sich die Pflicht nach dem EU-Einführer
      (Art. 5 Abs. 1, Abs. 1b i. V. m. Art. 2a). -/
inductive LesartArt5Abs1a where
  | offenUngeklaert
  | satz1Unbedingt
  | satz1AufSatz2Beschraenkt
deriving DecidableEq, Repr

/-- **Verhältnis von Art. 5 Abs. 1a & Abs. 2 zu Art. 2a Abs. 1 (`U`/`W2` mit Lesarten):**
    Muss die handelnde Person vor der Einfuhr den Status eines zugelassenen CBAM-Anmelders
    erlangen?
    * Beim **EU-Einführer**, der selbst anmeldet und nach Art. 2a befreit ist (`.ja`), besteht nach
      Art. 5 Abs. 1b erst dann eine Antragspflicht, wenn er eine Überschreitung erwartet (`.nein`,
      solange er unter der Schwelle bleibt).
    * Beim **indirekten Zollvertreter** eines **Drittlandseinführers** (Art. 5 Abs. 2) — und eines
      EU-Einführers bei Einverständnis (Art. 5 Abs. 1a Satz 2) — ordnet der Wortlaut ausdrücklich
      an, dass er den Status eines zugelassenen CBAM-Anmelders erlangen muss, **„unabhängig davon,
      ob der Einführer nach Artikel 2a von den Verpflichtungen aus dieser Verordnung befreit ist“**!
    * Beim **indirekten Zollvertreter** eines **EU-Einführers ohne Einverständnis** (`false`)
      entscheidet `lesartArt5Abs1a` (Standard `.offenUngeklaert` liefert bei befreitem EU-Einführer
      ehrlich `.offen`, niemals stilles `.nein`!).
    * Bei expliziter Strom-Kapazitätsvergabe (Art. 5 Abs. 4) greift die gesetzliche Fiktion
      (keine gesonderte Vorab-Zulassung nach Art. 5 Abs. 1 erforderlich). -/
def zulassungsPflichtVorEinfuhrArt5 (konstellation : AnmelderKonstellationArt5)
    (einfuehrerNachArt2aBefreit : Ergebnis)
    (lesartArt5Abs1a : LesartArt5Abs1a := .offenUngeklaert) : Ergebnis :=
  match konstellation with
  | .stromExpliziteKapazitaetsvergabeArt5Abs4 => .nein
  | .drittlandsEinfuehrerMitIndirektemZollvertreter => .ja
  | .euEinfuehrerMitIndirektemZollvertreter true => .ja
  | .euEinfuehrerSelbst => ergebnisNicht einfuehrerNachArt2aBefreit
  | .euEinfuehrerMitIndirektemZollvertreter false =>
    match lesartArt5Abs1a with
    | .offenUngeklaert =>
      match einfuehrerNachArt2aBefreit with
      | .nein => .ja
      | _ => .offen
    | .satz1Unbedingt => .ja
    | .satz1AufSatz2Beschraenkt => ergebnisNicht einfuehrerNachArt2aBefreit

theorem zulassungsPflichtVorEinfuhrArt5_monoton (konstellation : AnmelderKonstellationArt5)
    (lesartArt5Abs1a : LesartArt5Abs1a := .offenUngeklaert)
    {b₁ b₂ : Ergebnis} (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe
      (zulassungsPflichtVorEinfuhrArt5 konstellation b₁ lesartArt5Abs1a)
      (zulassungsPflichtVorEinfuhrArt5 konstellation b₂ lesartArt5Abs1a) := by
  cases konstellation with
  | stromExpliziteKapazitaetsvergabeArt5Abs4 => exact ergebnisInfoLe_refl _
  | drittlandsEinfuehrerMitIndirektemZollvertreter => exact ergebnisInfoLe_refl _
  | euEinfuehrerSelbst => exact ergebnisNicht_monoton hb
  | euEinfuehrerMitIndirektemZollvertreter v =>
    cases v
    · cases lesartArt5Abs1a
      · rcases hb with rfl | rfl
        · exact ergebnisInfoLe_offen _
        · exact ergebnisInfoLe_refl _
      · exact ergebnisInfoLe_refl _
      · exact ergebnisNicht_monoton hb
    · exact ergebnisInfoLe_refl _

/-- Sprachlesarten zu **Art. 5 Abs. 5 Buchst. ga** (`02023R0956-20251020`, DE vs. EN/FR, `S`/`W1`):
    * **EN/FR (teleologisch-unionsrechtskonform):** Angabe der AEO-Zertifikatsnummer, sofern der
      Antragsteller den Status eines *zugelassenen Wirtschaftsbeteiligten (AEO)* gemäß Art. 38 UZK
      besitzt (diese einheitliche Auslegung stützt auch der DE-Text selbst durch die Nennung
      *„AEO-Zertifikat“* und Art. 38 UZK).
    * **DE-Wortlaut (wörtlich zirkulär):** *„sofern dem Antragsteller der Status eines zugelassenen
      CBAM-Anmelders erteilt wurde, gemäß Artikel 38 der Verordnung (EU) Nr. 952/2013“* — ein
      Erstantragsteller hat diesen Status begriffsnotwendig noch nicht. -/
inductive LesartArt5Abs5ga where
  | enFrKorrektAEO
  | deWortlautZirkulaer
deriving DecidableEq, Repr

/-- Ist die AEO-Zertifikatsnummer gemäß Art. 5 Abs. 5 Buchst. ga im Erstantrag anzugeben? -/
def aeoNummerAnzugebenArt5Abs5ga (lesart : LesartArt5Abs5ga)
    (hatAeoStatusArt38Uzk : Bool) (hatBereitsCbamAnmelderStatus : Bool) : Bool :=
  match lesart with
  | .enFrKorrektAEO => hatAeoStatusArt38Uzk
  | .deWortlautZirkulaer => hatBereitsCbamAnmelderStatus

/-- Sachverhalt zur Prüfung der Zulassungsvoraussetzungen nach Art. 17 Abs. 2–3 und 5. -/
structure ZulassungsLageArt17 where
  /-- Art. 17 Abs. 2 Buchst. a: Keine schwerwiegenden/wiederholten Verstöße gegen Zoll-, Steuer-,
      Marktmissbrauchs- oder CBAM-Recht und keine schweren geschäftsbezogenen Straftaten in den
      letzten 5 Jahren (unangemessene Umgehung nach Art. 25a Abs. 4 gilt als schwerwiegender
      Verstoß!). -/
  zuverlaessigArt17Abs2a : Option Bool
  /-- Art. 17 Abs. 2 Buchst. b: Nachweis der finanziellen und operativen Leistungsfähigkeit. -/
  leistungsfaehigArt17Abs2b : Option Bool
  /-- Art. 17 Abs. 2 Buchst. c: Niederlassung im Mitgliedstaat der Antragstellung. -/
  imAntragsMitgliedstaatNiedergelassen : Bool
  /-- Art. 17 Abs. 2 Buchst. d: EORI-Nummer nach Art. 9 UZK zugewiesen. -/
  hatEoriNummer : Bool
  /-- Art. 17 Abs. 3: Pflichtangaben nach Art. 5 Abs. 5 vollständig gemacht? -/
  antragsAngabenVollstaendigArt5Abs5 : Option Bool
  /-- Art. 17 Abs. 5: War der Antragsteller in den **zwei Geschäftsjahren** vor dem Antragsjahr
      durchgängig niedergelassen? (`false` → Sicherheitsleistung zwingend erforderlich!). -/
  durchgaengigZweiGeschaeftsjahreNiedergelassen : Bool
  /-- Art. 17 Abs. 5: Wurde die ggf. erforderliche Bank- oder gleichwertige Bürgschaft geleistet?
      Standardmäßig `none` (→ `.offen`, wenn Sicherheit erforderlich; kein stiller `some true`-Default!). -/
  sicherheitGeleistet : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 17 Abs. 5: Muss die zuständige Behörde eine Sicherheitsleistung verlangen? -/
def sicherheitErforderlichArt17Abs5 (durchgaengigZweiGeschaeftsjahreNiedergelassen : Bool) : Bool :=
  !durchgaengigZweiGeschaeftsjahreNiedergelassen

/-- Art. 17 Abs. 1–3 & 5: Besteht Anspruch auf Gewährung des Status eines zugelassenen
    CBAM-Anmelders? -/
def zulassungZuGewaehrenArt17 (z : ZulassungsLageArt17) : Ergebnis :=
  if !z.imAntragsMitgliedstaatNiedergelassen || !z.hatEoriNummer then
    .nein
  else
    let sicherheitOk : Ergebnis :=
      if sicherheitErforderlichArt17Abs5 z.durchgaengigZweiGeschaeftsjahreNiedergelassen then
        optionBoolZuErgebnis z.sicherheitGeleistet
      else .ja
    ergebnisUnd (optionBoolZuErgebnis z.zuverlaessigArt17Abs2a)
      (ergebnisUnd (optionBoolZuErgebnis z.leistungsfaehigArt17Abs2b)
        (ergebnisUnd (optionBoolZuErgebnis z.antragsAngabenVollstaendigArt5Abs5)
          sicherheitOk))

theorem zulassungZuGewaehrenArt17_monoton (z₁ z₂ : ZulassungsLageArt17)
    (hn : z₁.imAntragsMitgliedstaatNiedergelassen = z₂.imAntragsMitgliedstaatNiedergelassen)
    (he : z₁.hatEoriNummer = z₂.hatEoriNummer)
    (hd : z₁.durchgaengigZweiGeschaeftsjahreNiedergelassen =
          z₂.durchgaengigZweiGeschaeftsjahreNiedergelassen)
    (h1 : optionBoolInfoLe z₁.zuverlaessigArt17Abs2a z₂.zuverlaessigArt17Abs2a)
    (h2 : optionBoolInfoLe z₁.leistungsfaehigArt17Abs2b z₂.leistungsfaehigArt17Abs2b)
    (h3 : optionBoolInfoLe z₁.antragsAngabenVollstaendigArt5Abs5
          z₂.antragsAngabenVollstaendigArt5Abs5)
    (h4 : optionBoolInfoLe z₁.sicherheitGeleistet z₂.sicherheitGeleistet) :
    ergebnisInfoLe (zulassungZuGewaehrenArt17 z₁) (zulassungZuGewaehrenArt17 z₂) := by
  cases z₁; cases z₂; simp only at hn he hd h1 h2 h3 h4
  subst hn; subst he; subst hd
  unfold zulassungZuGewaehrenArt17
  split
  · exact ergebnisInfoLe_refl _
  · refine ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1) ?_
    refine ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h2) ?_
    refine ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h3) ?_
    split
    · exact optionBoolZuErgebnis_monoton h4
    · exact ergebnisInfoLe_refl _

/-- Gesetzlicher Stichtag für die Omnibus-I-Übergangsregelung zur vorläufigen Einfuhrfortsetzung
    nach **Art. 17 Abs. 7a**: Antragstellung bis spätestens **`31. März 2026`**. -/
def stichtagVorlaeufigerAntragArt17Abs7a : DatumZahl := 20260331

/-- Bearbeitungsstatus eines Zulassungsantrags nach Art. 5 / Art. 17. -/
inductive ZulassungsStatusArt17 where
  /-- Rechtskräftig zugelassener CBAM-Anmelder (Art. 17 Abs. 1, nicht widerrufen). -/
  | zugelassen
  /-- Antrag gestellt am `antragsDatum`, Entscheidung der zuständigen Behörde steht noch aus. -/
  | antragAnhaengig (antragsDatum : DatumZahl)
  /-- Antrag wurde gemäß Art. 17 Abs. 3 abgelehnt. -/
  | abgelehnt
  /-- Status wurde gemäß Art. 17 Abs. 8 widerrufen. -/
  | widerrufen
  /-- Kein Antrag gestellt und kein Status vorhanden. -/
  | keinAntrag
deriving DecidableEq, Repr

/-- Art. 17 Abs. 7a: Darf ein Antragsteller mit noch anhängigem Zulassungsantrag vorläufig
    weiterhin Waren einführen?
    * Nur, wenn der Antrag **bis zum `31. März 2026`** (`antragsDatum ≤ 20260331`) gestellt wurde
      und noch keine ablehnende Entscheidung vorliegt!
    * **Struktureller Befund (Mitte-des-Jahres-Falle):** Stellt ein Einführer erst ab dem
      `1. April 2026` (`20260401`) einen Antrag (etwa weil er erst im Sommer unerwartet 50 t
      überschreitet), greift Art. 17 Abs. 7a **nicht**! -/
def vorlaeufigeEinfuhrErlaubtArt17Abs7a : ZulassungsStatusArt17 → Bool
  | .antragAnhaengig antragsDatum => antragsDatum ≤ stichtagVorlaeufigerAntragArt17Abs7a
  | _ => false

/-- Rechtsfolge einer Ablehnung nach vorläufiger Einfuhr gemäß Art. 17 Abs. 7a UAbs. 2–3:
    Die zuständige Behörde ermittelt binnen **1 Monats** die grauen Emissionen ab `1. 1. 2026`
    anhand von **Standardwerten** (inkl. Aufschlag nach Anhang IV Nr. 4.1) als Bemessungsgrundlage
    für Sanktionen nach **Art. 26 Abs. 2a**. -/
def fristEmissionsFestsetzungNachAblehnungMonate : Nat := 1

/-- Auslegungslesarten zum Verhältnis von **Art. 25 Abs. 1** (*„Unbeschadet des Artikels 2a“*)
    zu **Art. 5 Abs. 1a Satz 2 & Abs. 2** (Zulassungspflicht des indirekten Zollvertreters
    *„unabhängig davon, ob der Einführer nach Artikel 2a ... befreit ist“*):
    * `.sperreNachArt5Abs2Und1a` (Strenge Lesart): Art. 5 Abs. 1a/2 ist lex specialis für den
      indirekten Zollvertreter; ohne zugelassenen CBAM-Anmelder sperrt Art. 25 Abs. 1 die Einfuhr
      auch dann, wenn der Einführer materiell nach Art. 2a befreit ist.
    * `.sperreNachArt5Abs2Und1a` (Voreinstellung, strenge Wortlautlesart): Erteilt der Anmelder nicht
      rechtzeitig eine Zulassung bzw. greift Art. 17 Abs. 7a nicht, greift im Anwendungsbereich von
      Art. 5 Abs. 2 / Abs. 1a Satz 2 die Sperre (`.nein`). Note: Systematisch spricht ErwG 9 Satz 5
      VO (EU) 2025/2083 für `.vorbehaltArt2aBefreitEinfuhr`, weil die Zollbehörden erst bei Kenntnis
      von einer Schwellenüberschreitung keine weiteren Einfuhren mehr zulassen sollen.
    * `.vorbehaltArt2aBefreitEinfuhr` (Gegenlesart): Der ausdrückliche Vorbehalt *„Unbeschadet des
      Artikels 2a“* am Beginn des Art. 25 Abs. 1 (sowie ErwG 9 Satz 5 VO (EU) 2025/2083) schließt
      die zollbehördliche Einfuhrsperre bei materieller Art.-2a-Befreiung aus (unbeschadet der
      gesonderten Zulassungspflicht des Vertreters nach Art. 5 Abs. 2). -/
inductive LesartZollsperreBefreiterDrittlaender where
  | sperreNachArt5Abs2Und1a
  | vorbehaltArt2aBefreitEinfuhr
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der zollbehördlichen Einfuhrfreigabe nach **Art. 25 Abs. 1** i. V. m.
    Art. 2, Art. 2a, Art. 4, Art. 5 Abs. 1a/2/4 und Art. 17 Abs. 7a.
    Die für Art. 2a maßgebliche Warenkategorie wird eindeutig aus `grund.eingefuehrteWare` und
    `grund.verfahren` abgeleitet (`massgeblicheCbamWare`), sodass widersprüchliche Eingaben
    (z. B. Strom-Einfuhr mit Zement-Menge) ausgeschlossen sind. -/
structure ZollFreigabeLageArt25 where
  grund : GrundGeltungsLageArt2
  mengenLage : DeMinimisMengenLage
  konstellation : AnmelderKonstellationArt5
  anmelderStatus : ZulassungsStatusArt17
deriving DecidableEq, Repr

/-- **Art. 25 Abs. 1 i. V. m. Art. 2, Art. 2a, Art. 4, Art. 5 Abs. 1a/2/4, Art. 17 Abs. 7a und
    Art. 36 Abs. 2 Buchst. b:**
    Darf die Zollbehörde die Einfuhr aus CBAM-Sicht gestatten?
    * Vor dem `1. 1. 2026` gilt die Sperre des Art. 25 Abs. 1 noch nicht (Übergangszeitraum,
      Art. 32, Art. 36 Abs. 2 Buchst. b) → `.ja` (unbeschadet der Berichtspflicht Art. 35).
    * Fällt die Ware gar nicht in den Grundanwendungsbereich des Art. 2 → `.ja` (keine CBAM-Sperre).
    * Bei expliziter Strom-Kapazitätsvergabe (Art. 5 Abs. 4) greift die gesetzliche Anmelderfiktion
      → `.ja`.
    * Ist der Anmelder zugelassen (`.zugelassen`) oder greift die vorläufige Einfuhrerlaubnis nach
      Art. 17 Abs. 7a (Antrag `≤ 20260331` anhängig) → `.ja`.
    * Andernfalls (kein zugelassener CBAM-Anmelder und keine vorläufige Einfuhrerlaubnis) leitet
      die Funktion die Warenkategorie über `massgeblicheCbamWare` aus `z.grund` ab und prüft
      `istDeMinimisBefreit .omnibusI2025_50Tonnen`:
      - Beim indirekten Zollvertreter nach Art. 5 Abs. 2 oder Abs. 1a Satz 2 (`true`) entscheidet
        `lesartZollsperre`: unter `.sperreNachArt5Abs2Und1a` → `.nein`; unter
        `.vorbehaltArt2aBefreitEinfuhr` → `demBefreit`.
      - Beim indirekten Zollvertreter eines EU-Einführers ohne Einverständnis (`false`) entscheidet
        `lesartArt5Abs1a` (Standard `.offenUngeklaert` liefert bei `demBefreit = .nein` → `.nein`,
        sonst ehrlich `.offen` — niemals stilles `.ja`!).
      - Beim selbst anmeldenden EU-Einführer greift *„Unbeschadet des Artikels 2a“* → `demBefreit`. -/
def zollEinfuhrGestattetArt25 (z : ZollFreigabeLageArt25)
    (lesartArt5Abs1a : LesartArt5Abs1a := .offenUngeklaert)
    (lesartZollsperre : LesartZollsperreBefreiterDrittlaender := .sperreNachArt5Abs2Und1a) :
    Ergebnis :=
  if z.grund.datum < stichtagRegelphaseBeginn then
    .ja
  else
    let ware := massgeblicheCbamWare z.grund.eingefuehrteWare z.grund.verfahren
    let demBefreit : Ergebnis :=
      match kategorieVonWare ware with
      | none => .ja
      | some kat =>
        istDeMinimisBefreit .omnibusI2025_50Tonnen (z.mengenLage.mitKategorie kat)
    let anmelderFrei : Ergebnis :=
      match z.konstellation with
      | .stromExpliziteKapazitaetsvergabeArt5Abs4 => .ja
      | _ =>
        if z.anmelderStatus == .zugelassen ||
            vorlaeufigeEinfuhrErlaubtArt17Abs7a z.anmelderStatus then
          .ja
        else
          match z.konstellation with
          | .drittlandsEinfuehrerMitIndirektemZollvertreter
          | .euEinfuehrerMitIndirektemZollvertreter true =>
            match lesartZollsperre with
            | .sperreNachArt5Abs2Und1a => .nein
            | .vorbehaltArt2aBefreitEinfuhr => demBefreit
          | .euEinfuehrerMitIndirektemZollvertreter false =>
            match lesartArt5Abs1a with
            | .offenUngeklaert =>
              match demBefreit with
              | .nein => .nein
              | _ => .offen
            | .satz1Unbedingt =>
              match lesartZollsperre with
              | .sperreNachArt5Abs2Und1a => .nein
              | .vorbehaltArt2aBefreitEinfuhr => demBefreit
            | .satz1AufSatz2Beschraenkt => demBefreit
          | .euEinfuehrerSelbst => demBefreit
          | .stromExpliziteKapazitaetsvergabeArt5Abs4 => .ja
    ergebnisOder (ergebnisNicht (imGrundAnwendungsbereichArt2 z.grund)) anmelderFrei

theorem zollEinfuhrGestattetArt25_monoton (z₁ z₂ : ZollFreigabeLageArt25)
    (lesartArt5Abs1a : LesartArt5Abs1a := .offenUngeklaert)
    (lesartZollsperre : LesartZollsperreBefreiterDrittlaender := .sperreNachArt5Abs2Und1a)
    (hd : z₁.grund.datum = z₂.grund.datum)
    (hw : z₁.grund.eingefuehrteWare = z₂.grund.eingefuehrteWare)
    (hv : z₁.grund.verfahren = z₂.grund.verfahren)
    (hu : z₁.grund.ursprung = z₂.grund.ursprung)
    (hm : optionBoolInfoLe z₁.grund.militaerischeAktivitaetArt2Abs3
          z₂.grund.militaerischeAktivitaetArt2Abs3)
    (hkg : z₁.mengenLage.kumulierteJahresEigenmasseKg = z₂.mengenLage.kumulierteJahresEigenmasseKg)
    (hz : z₁.mengenLage.zuzurechnendeUmgehungsMasseKg = z₂.mengenLage.zuzurechnendeUmgehungsMasseKg)
    (he : optionNatInfoLe z₁.mengenLage.sendungsEinzelwertEur z₂.mengenLage.sendungsEinzelwertEur)
    (hum : optionBoolInfoLe z₁.mengenLage.unangemesseneUmgehungsVorkehrung
           z₂.mengenLage.unangemesseneUmgehungsVorkehrung)
    (hkon : z₁.konstellation = z₂.konstellation)
    (hst : z₁.anmelderStatus = z₂.anmelderStatus) :
    ergebnisInfoLe
      (zollEinfuhrGestattetArt25 z₁ lesartArt5Abs1a lesartZollsperre)
      (zollEinfuhrGestattetArt25 z₂ lesartArt5Abs1a lesartZollsperre) := by
  have hGrund := imGrundAnwendungsbereichArt2_monoton z₁.grund z₂.grund hd hw hv hu hm
  have hDem : ∀ kat, ergebnisInfoLe
      (istDeMinimisBefreit .omnibusI2025_50Tonnen (z₁.mengenLage.mitKategorie kat))
      (istDeMinimisBefreit .omnibusI2025_50Tonnen (z₂.mengenLage.mitKategorie kat)) := fun kat =>
    istDeMinimisBefreit_monoton .omnibusI2025_50Tonnen
      (z₁.mengenLage.mitKategorie kat) (z₂.mengenLage.mitKategorie kat)
      rfl hkg hz he hum
  have hDemAll : ergebnisInfoLe
      (match kategorieVonWare (massgeblicheCbamWare z₁.grund.eingefuehrteWare z₁.grund.verfahren) with
        | none => .ja
        | some kat => istDeMinimisBefreit .omnibusI2025_50Tonnen (z₁.mengenLage.mitKategorie kat))
      (match kategorieVonWare (massgeblicheCbamWare z₂.grund.eingefuehrteWare z₂.grund.verfahren) with
        | none => .ja
        | some kat => istDeMinimisBefreit .omnibusI2025_50Tonnen (z₂.mengenLage.mitKategorie kat)) := by
    rw [← hw, ← hv]
    cases kategorieVonWare (massgeblicheCbamWare z₁.grund.eingefuehrteWare z₁.grund.verfahren) with
    | none => exact ergebnisInfoLe_refl _
    | some kat => exact hDem kat
  unfold zollEinfuhrGestattetArt25
  rw [← hd, ← hkon, ← hst]
  split
  · exact ergebnisInfoLe_refl _
  · refine ergebnisOder_monoton (ergebnisNicht_monoton hGrund) ?_
    cases z₁.konstellation with
    | stromExpliziteKapazitaetsvergabeArt5Abs4 => exact ergebnisInfoLe_refl _
    | drittlandsEinfuehrerMitIndirektemZollvertreter =>
      dsimp only
      split
      · exact ergebnisInfoLe_refl _
      · cases lesartZollsperre
        · exact ergebnisInfoLe_refl _
        · exact hDemAll
    | euEinfuehrerMitIndirektemZollvertreter v =>
      cases v
      · dsimp only
        split
        · exact ergebnisInfoLe_refl _
        · cases lesartArt5Abs1a
          · rcases hDemAll with hOffen | hEq
            · rw [hOffen]; exact ergebnisInfoLe_offen _
            · rw [hEq]; exact ergebnisInfoLe_refl _
          · cases lesartZollsperre
            · exact ergebnisInfoLe_refl _
            · exact hDemAll
          · exact hDemAll
      · dsimp only
        split
        · exact ergebnisInfoLe_refl _
        · cases lesartZollsperre
          · exact ergebnisInfoLe_refl _
          · exact hDemAll
    | euEinfuehrerSelbst =>
      dsimp only
      split
      · exact ergebnisInfoLe_refl _
      · exact hDemAll

/-! ## 6. Formale Grenzwert-, Schwellen- und Strukturtheoreme -/

/-- **Struktursatz (Art. 2a Abs. 4 — Ausschluss von Strom und Wasserstoff):**
    Die 50-Tonnen-De-minimis-Ausnahme gilt exakt für die vier Güterkategorien Zement, Düngemittel,
    Eisen/Stahl und Aluminium — niemals für Strom oder Wasserstoff, selbst bei `0 kg` oder `1 kg`! -/
theorem art2a_gilt_nicht_fuer_strom_und_wasserstoff (masseKg : Nat) :
    faelltUnterMassenSchwelleArt2a .zement = true ∧
    faelltUnterMassenSchwelleArt2a .duengemittel = true ∧
    faelltUnterMassenSchwelleArt2a .eisenUndStahl = true ∧
    faelltUnterMassenSchwelleArt2a .aluminium = true ∧
    faelltUnterMassenSchwelleArt2a .strom = false ∧
    faelltUnterMassenSchwelleArt2a .wasserstoff = false ∧
    istDeMinimisBefreit .omnibusI2025_50Tonnen
      { kategorie := .strom, kumulierteJahresEigenmasseKg := masseKg } = .nein ∧
    istDeMinimisBefreit .omnibusI2025_50Tonnen
      { kategorie := .wasserstoff, kumulierteJahresEigenmasseKg := masseKg } = .nein := by
  simp [faelltUnterMassenSchwelleArt2a, istDeMinimisBefreit]

/-- **Reform-Vergleich (Wegfall der 150-EUR-Bagatelle für Wasserstoff durch Omnibus-I, `G`/`W2`):**
    Eine Kleinsendung Wasserstoff (`1 kg`, Einzelwert `100 EUR`) war in der Erstfassung `32023R0956`
    (Art. 2 Abs. 3) befreit (`.ja`), verliert diese Befreiung aber durch Omnibus-I (`VO (EU)
    2025/2083`) bewusst (`.nein`), weil Art. 2 Abs. 3 gestrichen wurde und Art. 2a Abs. 4
    Wasserstoff von der 50-Tonnen-Schwelle ausschließt (Omnibus-I-Erwägungsgrund: bewusste
    Ausnahme für Strom und Wasserstoff). Zugleich bleibt bei fehlendem Einzelwert (`none`) die
    Erstfassungsprüfung selbst bei `10 000 t` Stahl ehrlich `.offen` (kein stiller 0-EUR-Default!). -/
theorem wasserstoff_verlust_der_150eur_bagatelle_durch_omnibusI :
    let kleinSendungH2 : DeMinimisLage :=
      { kategorie := .wasserstoff
        kumulierteJahresEigenmasseKg := 1
        sendungsEinzelwertEur := some 100 }
    istDeMinimisBefreit .erstfassung2023_150Eur kleinSendungH2 = .ja ∧
    istDeMinimisBefreit .omnibusI2025_50Tonnen kleinSendungH2 = .nein ∧
    istDeMinimisBefreit .erstfassung2023_150Eur
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 10_000_000 } = .offen := by
  decide

/-- **Beidseitige Grenzwertbeweise für die 50-Tonnen-Schwelle (`50 000 kg` vs. `50 001 kg`) und
    historische 150-EUR-Schwelle (`150 EUR` vs. `151 EUR`):**
    * Exakt `50 000 kg` (`50 t`) Stahl bleiben nach Art. 2a Abs. 1 befreit (`.ja`).
    * Bereits `50 001 kg` (`50 t + 1 kg`) lassen die Befreiung entfallen (`.nein`), sodass nach
      Art. 2a Abs. 2 sämtliche Jahreseinfuhren vollpflichtig werden.
    * Historisch (`32023R0956`): `150 EUR` befreit (`.ja`), `151 EUR` vollpflichtig (`.nein`). -/
theorem grenzwert_50t_und_150eur_beidseitig :
    istDeMinimisBefreit .omnibusI2025_50Tonnen
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 50_000 } = .ja ∧
    istDeMinimisBefreit .omnibusI2025_50Tonnen
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 50_001 } = .nein ∧
    jahresPflichtNachSendungArt2a .aluminium 40_000 10_000 = .befreitMitZollHinweis ∧
    jahresPflichtNachSendungArt2a .aluminium 40_000 10_001 = .vollpflichtigFuerAlleJahreseinfuhren ∧
    istDeMinimisBefreit .erstfassung2023_150Eur
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 10,
        sendungsEinzelwertEur := some 150 } = .ja ∧
    istDeMinimisBefreit .erstfassung2023_150Eur
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 10,
        sendungsEinzelwertEur := some 151 } = .nein := by
  decide

/-- **Beidseitiger Grenzwertbeweis für die 90-%-Überwachungsschwelle (Art. 25a Abs. 1) und den
    15-Tonnen-Anpassungskorridor (Art. 2a Abs. 3):**
    * `45 000 kg` (exakt 90 %) lösen die Liste noch nicht aus (`false`); `45 001 kg` lösen sie aus (`true`).
    * Eine Abweichung von exakt `15 t` (`50 t → 65 t` oder `50 t → 35 t`) löst keine Anpassungspflicht
      aus (`false`); ab `16 t` (`50 t → 66 t` oder `50 t → 34 t`) muss die Kommission handeln (`true`). -/
theorem grenzwert_90prozent_und_15t_korridor :
    aufFruehwarnListe90ProzentArt25a .zement 45_000 = false ∧
    aufFruehwarnListe90ProzentArt25a .zement 45_001 = true ∧
    aufFruehwarnListe90ProzentArt25a .wasserstoff 49_000 = false ∧
    schwellenAnpassungPflichtArt2aAbs3 50 65 = false ∧
    schwellenAnpassungPflichtArt2aAbs3 50 66 = true ∧
    schwellenAnpassungPflichtArt2aAbs3 50 35 = false ∧
    schwellenAnpassungPflichtArt2aAbs3 50 34 = true := by
  decide

/-- **Künstliche Aufteilung / Umgehungsabwehr (Art. 25a Abs. 4):**
    Ein Einführer mit `30 000 kg` eigener Einfuhr und `25 000 kg` künstlich abgespaltener Einfuhr
    verliert bei festgestellter unangemessener Vorkehrung (`some true`) die Art.-2a-Befreiung
    (`.nein`), bleibt bei laufender Prüfung (`none`) ehrlich `.offen` und ist bei wirtschaftlich
    triftigem Grund (`some false`) befreit (`.ja`). -/
theorem umgehung_kuenstliche_aufteilung_art25a_abs4 :
    let basis : DeMinimisLage :=
      { kategorie := .eisenUndStahl
        kumulierteJahresEigenmasseKg := 30_000
        zuzurechnendeUmgehungsMasseKg := 25_000
        unangemesseneUmgehungsVorkehrung := some true }
    istDeMinimisBefreit .omnibusI2025_50Tonnen basis = .nein ∧
    istDeMinimisBefreit .omnibusI2025_50Tonnen { basis with unangemesseneUmgehungsVorkehrung := none } = .offen ∧
    istDeMinimisBefreit .omnibusI2025_50Tonnen { basis with unangemesseneUmgehungsVorkehrung := some false } = .ja := by
  decide

/-- **Anhang-I vs. Anhang-II-Differenzierung (`KN 2601 12 00` — agglomerierte Eisenerze, `K`/`W1`):**
    Agglomerierte Eisenerze fallen in die Kategorie `.eisenUndStahl` des Anhangs I, fehlen aber in
    Anhang II (seit der Erstfassung) — sie unterliegen daher sowohl direkten als auch indirekten
    Emissionen (`false`), während übriger Stahl, Aluminium, Wasserstoff und Strom nur direkten
    Emissionen unterliegen (`true`). -/
theorem anhangI_vs_anhangII_agglomerierte_eisenerze :
    kategorieVonWare .eisenStahlAgglomerierteErze_2601_12_00 = some .eisenUndStahl ∧
    nurDirekteEmissionenAnhangII .eisenStahlAgglomerierteErze_2601_12_00 = false ∧
    nurDirekteEmissionenAnhangII .eisenStahlSonstigeAnhangI = true ∧
    nurDirekteEmissionenAnhangII .aluminiumAnhangI = true ∧
    nurDirekteEmissionenAnhangII .wasserstoffAnhangI = true ∧
    nurDirekteEmissionenAnhangII .stromAnhangI = true ∧
    nurDirekteEmissionenAnhangII .zementAnhangI = false ∧
    nurDirekteEmissionenAnhangII .duengemittelAnhangI = false := by
  decide

/-- **Gebiets- und Offshore-Ausnahmen (Art. 2 Abs. 1, 3a, 4 & Anhang III):**
    * Anhang III Nr. 1 (z. B. Norwegen, Schweiz, Büsingen, Helgoland) sowie der Festlandsockel /
      die AWZ eines Mitgliedstaats oder eines Anhang-III-Nr.-1-Landes nehmen **alle** Anhang-I-Waren
      aus (Ursprung = Küstenstaat nach Art. 2 Abs. 1/4 & Omnibus-I-Erwägungsgrund, z. B. auch
      Zement und Stahl → `imGrundAnwendungsbereichArt2 = .nein`).
    * Anhang III Nr. 2 ist eine reine, derzeit leere Strom-Marktkopplungs-Ausnahme (Art. 2 Abs. 7
      und Abs. 3a Buchst. a): nur Strom ist ausgenommen (`true`), Wasserstoff nicht (`false`). -/
theorem gebiets_und_offshore_ausnahmen_art2_und_anhangIII :
    ursprungVonCbamAusgenommen .eisenUndStahl (.anhangIIINr1Land .norwegen) = true ∧
    ursprungVonCbamAusgenommen .zement (.anhangIIINr1Gebiet .helgoland) = true ∧
    ursprungVonCbamAusgenommen .zement .festlandsockelOderAwzMitgliedstaat = true ∧
    ursprungVonCbamAusgenommen .eisenUndStahl .festlandsockelOderAwzAnhangIIINr1 = true ∧
    imGrundAnwendungsbereichArt2
      { datum := 20260601
        eingefuehrteWare := .zementAnhangI
        verfahren := .ueberlassungFreierVerkehrArt201
        ursprung := .festlandsockelOderAwzMitgliedstaat
        militaerischeAktivitaetArt2Abs3 := some false } = .nein ∧
    ursprungVonCbamAusgenommen .strom .anhangIIINr2StromMarktkopplung = true ∧
    ursprungVonCbamAusgenommen .wasserstoff .anhangIIINr2StromMarktkopplung = false ∧
    ursprungVonCbamAusgenommen .strom .festlandsockelOderAwzAnhangIIINr2 = true ∧
    ursprungVonCbamAusgenommen .wasserstoff .festlandsockelOderAwzAnhangIIINr2 = false ∧
    ursprungVonCbamAusgenommen .wasserstoff .festlandsockelOderAwzAnhangIIINr1 = true := by
  decide

/-- **Beidseitige Grenzwert- und Offenheitsbeweise zu Art. 2 Abs. 9 (Streichung aus Anhang III Nr. 2):**
    * Ohne Ausschluss sonstiger zuwiderlaufender Schritte (`none`) liefert `550 g CO2/kWh` bei `4 %`
      ehrlich `.offen` (Regelbeispiel *„wie etwa“* ist nicht abschließend!).
    * Ohne Kausalitätsnachweis (`none`) liefert `5 %` Emissionsanstieg ehrlich `.offen`
      (*„infolge der gestiegenen Stromausfuhren in die Union“*!).
    * Bei ausgeschlossenen sonstigen Schritten (`some false`) und nachgewiesener Kausalität
      (`some true`) gelten die scharfen Grenzen `550` vs. `551 g CO2/kWh` und `4 %` vs. `5 %`. -/
theorem grenzwert_art2_abs9_streichung_anhangIII_nr2 :
    streichungAnhangIIINr2GebotenArt2Abs9 (some false) (some 550) (some 4) = .offen ∧
    streichungAnhangIIINr2GebotenArt2Abs9 (some false) (some 0) (some 5) = .offen ∧
    streichungAnhangIIINr2GebotenArt2Abs9 (some false) (some 550) (some 4) (some false) (some true) = .nein ∧
    streichungAnhangIIINr2GebotenArt2Abs9 (some false) (some 551) (some 4) (some false) (some true) = .ja ∧
    streichungAnhangIIINr2GebotenArt2Abs9 (some false) (some 550) (some 5) (some false) (some true) = .ja ∧
    streichungAnhangIIINr2GebotenArt2Abs9 (some false) (some 550) (some 5) (some false) (some false) = .nein := by
  decide

/-- **Aktive Veredelung (Art. 256 / Art. 205 UZK) vs. Rückwaren (Art. 203 UZK), Offshore
    (Art. 2 Abs. 2) und Militärausnahme-Default (Art. 2 Abs. 3):**
    * Selbst wenn das Veredelungserzeugnis nicht in Anhang I steht, erfasst Art. 2 Abs. 1 / Art. 6
      Abs. 3 die Einfuhr über das Anhang-I-Vorprodukt (auch bei Rückwaren nach Art. 205 UZK!).
    * Offshore-Verbringung nach Art. 2 Abs. 2 greift erst ab `20260101` (`20251231` → `.nein`,
      `20260101` → `.ja`).
    * Ohne Angabe zur Militärausnahme (`none` als Standard) bleibt der Anwendungsbereich `.offen`. -/
theorem aktive_veredelung_und_offshore_stichtag :
    imGrundAnwendungsbereichArt2
      { datum := 20260501
        eingefuehrteWare := .nichtInAnhangI
        verfahren := .aktiveVeredelungRueckwareArt205 .aluminiumAnhangI
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false } = .ja ∧
    imGrundAnwendungsbereichArt2
      { datum := 20260501
        eingefuehrteWare := .nichtInAnhangI
        verfahren := .aktiveVeredelungRueckwareArt205 .aluminiumAnhangI
        ursprung := .sonstigesDrittland } = .offen ∧
    imGrundAnwendungsbereichArt2
      { datum := 20251231
        eingefuehrteWare := .eisenStahlSonstigeAnhangI
        verfahren := .offshoreFestlandsockelOderAwzArt2Abs2
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false } = .nein ∧
    imGrundAnwendungsbereichArt2
      { datum := 20260101
        eingefuehrteWare := .eisenStahlSonstigeAnhangI
        verfahren := .offshoreFestlandsockelOderAwzArt2Abs2
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false } = .ja := by
  decide

/-- **Indirekter Zollvertreter (Art. 5 Abs. 1a Satz 1 vs. Satz 2 & Abs. 2 vs. Art. 25 Abs. 1),
    Sicherheitsleistungs-Default (Art. 17 Abs. 5) und DE/EN/FR-Divergenz in Art. 5 Abs. 5 Buchst. ga:**
    * Beim nicht einverstandenen indirekten Zollvertreter eines befreiten EU-Einführers (`1 t` Stahl)
      bleiben Zulassungspflicht und Zollfreigabe im Standard `.offenUngeklaert` ehrlich `.offen`
      (Satz 1 unbedingt → `.ja`/`.nein`, Satz 1 auf Satz 2 beschränkt → `.nein`/`.ja`).
    * Beim befreiten Drittlandseinführer (`1 t` Stahl) führt die strenge Lesart zu `.nein`, die
      Gegenlesart über Art. 25 Abs. 1 (*„Unbeschadet des Artikels 2a“*) zu `.ja`.
    * Ohne 2 Jahre Niederlassung bleibt `zulassungZuGewaehrenArt17` bei fehlender Sicherheitsangabe
      (`none`) ehrlich `.offen`!
    * In Art. 5 Abs. 5 Buchst. ga weichen EN/FR-Lesart (AEO-Status Art. 38 UZK) und zirkulärer
      DE-Wortlaut formal ab (`true` vs. `false`, einheitliche Auslegung nach EN/FR `S`/`W1`). -/
theorem indirekter_zollvertreter_asymmetrie_und_art5_5_ga_divergenz :
    let kleinMenge : DeMinimisMengenLage := { kumulierteJahresEigenmasseKg := 1_000 }
    let grundStahl : GrundGeltungsLageArt2 :=
      { datum := 20260601
        eingefuehrteWare := .eisenStahlSonstigeAnhangI
        verfahren := .ueberlassungFreierVerkehrArt201
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false }
    let lageDrittland : ZollFreigabeLageArt25 :=
      { grund := grundStahl, mengenLage := kleinMenge
        konstellation := .drittlandsEinfuehrerMitIndirektemZollvertreter
        anmelderStatus := .keinAntrag }
    let lageEuIndirektOhneEinverst : ZollFreigabeLageArt25 :=
      { grund := grundStahl, mengenLage := kleinMenge
        konstellation := .euEinfuehrerMitIndirektemZollvertreter false
        anmelderStatus := .keinAntrag }
    zulassungsPflichtVorEinfuhrArt5 .drittlandsEinfuehrerMitIndirektemZollvertreter .ja = .ja ∧
    zulassungsPflichtVorEinfuhrArt5 .euEinfuehrerSelbst .ja = .nein ∧
    zulassungsPflichtVorEinfuhrArt5 (.euEinfuehrerMitIndirektemZollvertreter false) .ja = .offen ∧
    zulassungsPflichtVorEinfuhrArt5 (.euEinfuehrerMitIndirektemZollvertreter false) .ja .satz1Unbedingt = .ja ∧
    zulassungsPflichtVorEinfuhrArt5 (.euEinfuehrerMitIndirektemZollvertreter false) .ja .satz1AufSatz2Beschraenkt = .nein ∧
    zollEinfuhrGestattetArt25 lageDrittland .offenUngeklaert .sperreNachArt5Abs2Und1a = .nein ∧
    zollEinfuhrGestattetArt25 lageDrittland .offenUngeklaert .vorbehaltArt2aBefreitEinfuhr = .ja ∧
    zollEinfuhrGestattetArt25 lageEuIndirektOhneEinverst = .offen ∧
    zollEinfuhrGestattetArt25 lageEuIndirektOhneEinverst .satz1Unbedingt .sperreNachArt5Abs2Und1a = .nein ∧
    zollEinfuhrGestattetArt25 lageEuIndirektOhneEinverst .satz1AufSatz2Beschraenkt = .ja ∧
    zollEinfuhrGestattetArt25
      { grund := grundStahl, mengenLage := kleinMenge
        konstellation := .euEinfuehrerSelbst
        anmelderStatus := .keinAntrag } = .ja ∧
    zulassungZuGewaehrenArt17
      { zuverlaessigArt17Abs2a := some true
        leistungsfaehigArt17Abs2b := some true
        imAntragsMitgliedstaatNiedergelassen := true
        hatEoriNummer := true
        antragsAngabenVollstaendigArt5Abs5 := some true
        durchgaengigZweiGeschaeftsjahreNiedergelassen := false } = .offen ∧
    aeoNummerAnzugebenArt5Abs5ga .enFrKorrektAEO true false = true ∧
    aeoNummerAnzugebenArt5Abs5ga .deWortlautZirkulaer true false = false := by
  decide

/-- **Beidseitiger Stichtagsbeweis für die vorläufige Einfuhrfortsetzung (Art. 17 Abs. 7a, `G`/`W2`):**
    Ein bis zum `31. März 2026` (`20260331`) gestellter anhängiger Zulassungsantrag gestattet
    die vorläufige Einfuhr auch oberhalb von `50 t` (`.ja`), während ein bereits einen Tag später
    am `1. April 2026` (`20260401`) gestellter Antrag **keine** vorläufige Einfuhr erlaubt (`.nein`);
    bewusste Übergangsregelung laut ErwG 11 VO (EU) 2025/2083 (ab Ende 2026 nur für Altanträge). -/
theorem art17_abs7a_vorlaeufige_einfuhr_stichtag_20260331 :
    let grossMenge : DeMinimisMengenLage := { kumulierteJahresEigenmasseKg := 80_000 }
    let grundStahl : GrundGeltungsLageArt2 :=
      { datum := 20260601
        eingefuehrteWare := .eisenStahlSonstigeAnhangI
        verfahren := .ueberlassungFreierVerkehrArt201
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false }
    vorlaeufigeEinfuhrErlaubtArt17Abs7a (.antragAnhaengig 20260331) = true ∧
    vorlaeufigeEinfuhrErlaubtArt17Abs7a (.antragAnhaengig 20260401) = false ∧
    zollEinfuhrGestattetArt25
      { grund := grundStahl, mengenLage := grossMenge
        konstellation := .euEinfuehrerSelbst
        anmelderStatus := .antragAnhaengig 20260331 } = .ja ∧
    zollEinfuhrGestattetArt25
      { grund := grundStahl, mengenLage := grossMenge
        konstellation := .euEinfuehrerSelbst
        anmelderStatus := .antragAnhaengig 20260401 } = .nein := by
  decide

end EuLawLean.CBAM
