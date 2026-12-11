import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Verbraucher-ADR-Richtlinie: Geltungsbereich, Verfahren, Qualität und EuGH *Menini* (Art. 1–12 RL 2013/11/EU i. d. F. RL (EU) 2025/2647)

Rechtsakte und Fassungen:
* **Richtlinie 2013/11/EU** des Europäischen Parlaments und des Rates vom 21. Mai 2013 über die
  alternative Beilegung verbraucherrechtlicher Streitigkeiten (Richtlinie über alternative
  Streitbeilegung in Verbraucherangelegenheiten — Verbraucher-ADR-RL), Erstfassung ABl. L 165 vom
  18. 6. 2013, S. 63 (`32013L0011`, einzige verbindliche deutsche Fassung bis 19. 9. 2028; die
  CELLAR-Berichtigungen `32013L0011R(01)` und `32013L0011R(02)` betreffen ausschließlich die
  niederländische bzw. spanische Sprachfassung).
* **Konsolidierte Fassung vom 20. 9. 2028** (`02013L0011-20280920`) unter Einarbeitung der
  **ADR-Modernisierungsrichtlinie (EU) 2025/2647** vom 16. Dezember 2025, ABl. L, 2025/2647,
  30. 12. 2025 (`32025L2647`, Umsetzungsfrist 20. 3. 2028, Anwendungsbeginn **20. 9. 2028** gemäß
  Art. 5 Abs. 1 RL (EU) 2025/2647).
* **ODR-Aufhebungsverordnung (EU) 2024/3228** vom 19. Dezember 2024, ABl. L, 2024/3228,
  30. 12. 2024 (`32024R3228`, vertieft in `InformationspflichtenUndReform2025.lean` und
  `CrossActBrueckenUndStichtage.lean`).

Quellen-, Sprach- und Strukturhinweise (streng anhand `32013L0011`, `02013L0011-20280920` und
`32025L2647` sowie DE/EN/FR-Prüfung):
* **Vorvertragliche Streitigkeiten bleiben vertragsschlussgebunden (Art. 2 Abs. 1 n. F.):** Auch
  nach der Modernisierung durch Art. 1 Nr. 1 RL (EU) 2025/2647 setzt Art. 2 Abs. 1 UAbs. 1 voraus,
  dass ein Kauf- oder Dienstleistungsvertrag „geschlossen wurde“ (EN: „has been concluded“; FR:
  „a été conclu“; bestätigt durch ErwG 5–6 RL (EU) 2025/2647). Reine vorvertragliche Streitigkeiten
  *ohne* Vertragsschluss (z. B. Kontrahierungsverweigerung, Diskriminierung bei der Anbahnung oder
  abgebrochene Verhandlungen) bleiben vom unionsrechtlichen Mindestgeltungsbereich ausgenommen.
* **Kollisionsvorrang Art. 3 Abs. 1 vs. DSA Art. 21 (ErwG 11 RL (EU) 2025/2647):** Art. 3 Abs. 1
  ordnen einen Vorrang der ADR-RL vor anderen Unionsrechtsakten über verbraucherinitiierte
  außergerichtliche Rechtsbehelfsverfahren an, „sofern in dieser Richtlinie nichts anderes vorgesehen
  ist“. ErwG 11 RL (EU) 2025/2647 weist jedoch Art. 21 VO (EU) 2022/2065 (DSA) für Streitigkeiten
  über Inhaltsmoderation den Vorrang zu, ohne Art. 3 operativ zu ändern (`LesartDsaArt21VsAdrArt3Abs1`).
* **Verlängerungsbefugnis der 90-Tage-Frist ohne bezifferte Obergrenze (Art. 8 Buchst. e):** Die
  90-Kalendertage-Frist läuft erst ab Eingang der *vollständigen Beschwerdeakte* und darf bei hoch
  komplexen Streitigkeiten von der AS-Stelle „nach eigenem Ermessen“ verlängert werden, sofern die
  Parteien von **jeder** Verlängerung und von der zu erwartenden Zeitspanne bis zur Beilegung
  unterrichtet werden. Art. 8 Buchst. e enthält keine gesetzlich bezifferte Höchstdauer (anders als
  die starre 30-Arbeitstage-Obergrenze in Art. 5 Abs. 9 n. F.); bei national vorgeschriebener
  vorgerichtlicher Pflichtmediation bleibt jedoch die eigenständige Grenze aus EuGH *Menini*
  (C-75/16: keine erhebliche Verzögerung des Gerichtszugangs nach Art. 47 GRCh) maßgeblich.
* **Rechtmäßigkeitsschutz (Art. 11) und Verjährungsschutz (Art. 12) je nach Bindungswirkung:**
  - Art. 11 Abs. 1 bindet an zwingendes Verbraucherrecht (einschl. Art. 6 Abs. 1–2 Rom-I-VO) nur
    bei *auferlegten* (verbindlichen) Lösungen; bei bloß vorgeschlagenen Lösungen warnt Art. 9 Abs. 2
    Buchst. b Ziff. iii ausdrücklich vor Abweichungen von Rechtsvorschriften.
  - Art. 12 Abs. 1 schützt vor Verjährungsablauf bei AS-Verfahren, deren **konkretes Ergebnis**
    nicht verbindlich ist (unter Berücksichtigung des Art. 9 Abs. 3, wonach selbst bei einer
    vorgeschlagenen Lösung nationale Bindungswirkung für den Unternehmer eintreten kann), und lässt
    nach Art. 12 Abs. 2 einschlägige **Verjährungsbestimmungen** internationaler Übereinkommen
    (z. B. Montrealer Übereinkommen) unberührt.
* **Veraltete Verweise auf RL 95/46/EG bis 19. 9. 2028:** Art. 5 Abs. 2 Buchst. f und Art. 17 Abs. 3
  der Erstfassung `32013L0011` verweisen noch auf die durch Art. 94 Abs. 2 DSGVO rechtlich
  umgeleitete RL 95/46/EG; erst ab 20. 9. 2028 ersetzt RL (EU) 2025/2647 den Verweis durch
  VO (EU) 2016/679 (DSGVO).
* **Wirkungslose deutschsprachige Amtsblatt-Sprachfehler:** Art. 5 Überschrift („Zugang zur
  AS-Stellen“), Art. 5 Abs. 1a („Zugang der … Verbrauchern“), Art. 5 Abs. 4 Buchst. a n. F.
  (fehlendes „und“ vor „die Angelegenheit“), Art. 5 Abs. 9 Buchst. b („können Ergebnissen erzielt
  werden“).

Lesarten:
* `LesartDsaArt21VsAdrArt3Abs1`: Verhältnis von Art. 3 Abs. 1 RL 2013/11/EU zu Art. 21 DSA bei
  Streitigkeiten über Online-Plattform-Inhaltsmoderation:
  - `.erwg11DsaArt21VorrangLexSpecialis`: Anwendung des Art. 21 DSA als speziellere Norm gemäß
    ErwG 11 RL (EU) 2025/2647 (vorbehaltlich Art. 2 Abs. 4 DSA).
  - `.wortlautArt3Abs1OhneAusnahme`: Strenger Wortlaut des unveränderten Art. 3 Abs. 1 RL 2013/11/EU
    (Vorrang der ADR-RL mangels ausdrücklicher Ausnahme im verfügenden Richtlinientext).

Modelliert:
* **Art. 1–4, 4a (`32013L0011` & `02013L0011-20280920`):** Zeitparametrisierter Geltungsbereich
  (inländisch, grenzübergreifend, ab `20280920` auch Drittlandunternehmer mit Ausrichtung nach
  Rom I Art. 6 Abs. 1 Buchst. b / Brüssel Ia Art. 17 Abs. 1 Buchst. c, digitale Inhalte/Dienste
  gegen personenbezogene Daten unter Ausschluss des Art. 3 Abs. 1a VRRL sowie vorvertragliche
  Pflichten bei Vertragsschluss), Ausschlüsse des Art. 2 Abs. 2 (inkl. Einzelunternehmer-Stellen
  mit Gegenausnahme Art. 6 Abs. 3) und Kollisionsregel des Art. 3 Abs. 1.
* **Art. 5 Abs. 1, 1a, 2, 4–6:** Getrennte Prüfung von materiellem Geltungsbereich (Art. 2 Abs. 1
  i. V. m. Art. 4 Abs. 1 Buchst. fa) und Drittland-Zugangsvoraussetzungen nach Art. 5 Abs. 1a
  UAbs. 1–3 (gemeinsames Ersuchen, zulässige nationale Rechtswahl-, Verfahrensregel- und
  Betriebsschutzbedingungen nach UAbs. 2 sowie zwingender Verbraucherschutz nach UAbs. 3),
  digitale und nicht digitale Zugänglichkeit, Transparenz und menschliche Überprüfung bei
  automatisierten Mitteln (Abs. 2 Buchst. d–e n. F.), Fallbündelung (Abs. 2 Buchst. f n. F.),
  sämtliche sechs Ablehnungsgründe des Art. 5 Abs. 4 Buchst. a–f (inkl. 2025-Schranke gegen
  unverhältnismäßige Kontaktvorschriften in Buchst. a, kalender- und schaltjahresgenaue
  1-Jahres-Mindestfrist nach Art. 3 VO 1182/71 in Buchst. e und 3-Wochen-Begründungsfrist in
  Abs. 4 UAbs. 2) sowie Wegfall einer Auffangstellenpflicht (Abs. 6).
* **Art. 6–12:** Unabhängigkeits- und Fachwissensanforderungen (einschl. Art. 6 Abs. 3 für
  unternehmenseigene Stellen: 3-Jahres-Amtszeit, 3-Jahres-Karenzzeit, 2025-Datentrennung Buchst. aa
  und verpflichtende Schulungen Abs. 6 n. F.), Effektivität und 90-Kalendertage-Frist inkl.
  Ermessens- und Unterrichtungsvoraussetzungen (Art. 8), Fairness-Anker (Art. 9 Abs. 2–3),
  Handlungsfreiheit und spezielle Unverbindlichkeitsregel für vorgängige Gerichtsweg-Ausschlussklauseln
  sowie zwingende Vorabinformation auch bei gesetzlicher Unternehmerbindung (Art. 10),
  Rechtmäßigkeit und Rom-I-Mindestschutz nur bei auferlegten Lösungen (Art. 11) sowie
  Verjährungshemmung anhand der konkreten Ergebnisbindung (Art. 12 i. V. m. Art. 9 Abs. 3).
* **EuGH, Urteil vom 14. 6. 2017, Rs. C-75/16 (*Menini und Rampanelli*, `ECLI:EU:C:2017:457`):**
  Kumulative Unionsrechtskonformitätskriterien für mitgliedstaatlich verpflichtende vorgerichtliche
  ADR- bzw. Mediationsverfahren nach Art. 1 Satz 2 RL 2013/11/EU i. V. m. Art. 47 GRCh (einschl.
  Rn. 70 zur zulässigen Pflichtteilnahme an einem ersten Treffen unter der zwingenden Voraussetzung
  anschließenden freien Abbruchs ohne wichtigen Grund).

Nicht modelliert:
* Mitgliedstaatliche Erweiterungen über die Mindestharmonisierung hinaus (Art. 2 Abs. 3 Satz 2,
  z. B. freiwillige Einbeziehung von Kleinstunternehmen oder B2B nach ErwG 39 RL (EU) 2025/2647).
* Einzelne Verfahrensschritte der allgemeinen Fairness nach Art. 9 Abs. 1–2 (wie konkrete
  Stellungnahmefristen oder Überlegungsfristen) werden außerhalb von Art. 9 Abs. 2 Buchst. a
  (*Menini*) und Art. 9 Abs. 3 (Ergebnisbindung in Art. 12) als Zitatkontext erfasst, nicht als
  eigene Entscheidungsfunktionen zerlegt.
* Konkrete nationale Schwellenbeträge und deren Einzelfallbewertung einer „erheblichen
  Beeinträchtigung“ (Art. 5 Abs. 5) sowie die konkrete Höhe einer „Schutzgebühr“ (Art. 8 Buchst. c):
  werden ehrlich als `Option Bool` übergeben (`none` → `.offen`).
* Mitgliedstaatsspezifische gesetzliche **Feiertage** nach Art. 3 Abs. 4 VO (EWG, Euratom)
  Nr. 1182/71 (liegen außerhalb des einheitlichen EU-Modells; die unionsweit einheitliche
  Wochenendverschiebung von Samstag/Sonntag auf den folgenden Montag wird modelliert).
* Unternehmer-Informationspflichten (Art. 13), Einladungs- und 20-Arbeitstage-Antwortpflicht
  (Art. 5 Abs. 8–9), Kontaktstellen, Behördenaufsicht, ODR-Aufhebung (VO (EU) 2024/3228) und
  Cross-Act-Brücken: folgen in `InformationspflichtenUndReform2025.lean` und
  `CrossActBrueckenUndStichtage.lean`.
-/

namespace EuLawLean.VerbraucherADR

open EuLawLean

/-! ## Rechtsakt-Metadaten, Zeitstempel und dreiwertige Hilfsfunktionen -/

/-- Verbraucher-ADR-Richtlinie 2013/11/EU in der Erstfassung (geltend bis 19. 9. 2028) sowie der
    konsolidierten Fassung vom 20. 9. 2028 (geändert durch RL (EU) 2025/2647). -/
def verbraucherAdrRL : Rechtsakt where
  celex := "02013L0011-20280920"
  kurz := "Verbraucher-ADR-RL"
  titel := "Richtlinie 2013/11/EU über die alternative Beilegung verbraucherrechtlicher Streitigkeiten"
  fassung := "Konsolidierte Fassung vom 20. 9. 2028 (inkl. RL (EU) 2025/2647); Erstfassung und Erwägungsgründe aus 32013L0011 (ABl. L 165 vom 18. 6. 2013, S. 63)"

/-- ADR-Modernisierungsrichtlinie (EU) 2025/2647 vom 16. Dezember 2025. -/
def adrModernisierungsRL2025 : Rechtsakt where
  celex := "32025L2647"
  kurz := "ADR-Modernisierungs-RL 2025"
  titel := "Richtlinie (EU) 2025/2647 zur Änderung der Richtlinie 2013/11/EU und der Richtlinien (EU) 2015/2302, (EU) 2019/2161 und (EU) 2020/1828"
  fassung := "Amtsblattfassung ABl. L, 2025/2647, 30. 12. 2025 (Umsetzung bis 20. 3. 2028, Anwendung ab 20. 9. 2028)"

/-- ODR-Aufhebungsverordnung (EU) 2024/3228 vom 19. Dezember 2024. -/
def odrAufhebungsVO2024 : Rechtsakt where
  celex := "32024R3228"
  kurz := "ODR-Aufhebungs-VO"
  titel := "Verordnung (EU) 2024/3228 zur Aufhebung der Verordnung (EU) Nr. 524/2013 und zur Änderung der Verordnungen (EU) 2017/2394 und (EU) 2018/1724"
  fassung := "Amtsblattfassung ABl. L, 2024/3228, 30. 12. 2024 (Beschwerdeschluss 20. 3. 2025, Aufhebung 20. 7. 2025)"

/-- Kalenderdatum im ganzzahligen Format `JJJJMMTT`. -/
abbrev DatumZahl := Nat

/-- Maßgeblicher Rechtsstand der Verbraucher-ADR-Richtlinie. -/
inductive AdrRechtsstand where
  /-- Erstfassung RL 2013/11/EU (`32013L0011`, anwendbar ab `9. 7. 2015` bis `19. 9. 2028`). -/
  | erstfassung2013
  /-- Modernisierte Fassung i. d. F. RL (EU) 2025/2647 (`02013L0011-20280920`, anwendbar ab
      `20. 9. 2028` gemäß Art. 5 Abs. 1 UAbs. 2 RL (EU) 2025/2647). -/
  | modernisiert2025Ab20280920
deriving DecidableEq, Repr

/-- Anwendungsbeginn der ADR-Modernisierungsrichtlinie (EU) 2025/2647 (Art. 5 Abs. 1 UAbs. 2):
    **20. September 2028**. -/
def stichtagAnwendungReform2025 : DatumZahl := 20280920

/-- Ordnet einem Kalenderstichtag (ab dem 9. 7. 2015) den maßgeblichen Rechtsstand der RL 2013/11/EU zu. -/
def rechtsstandAmDatum (stichtag : DatumZahl) : AdrRechtsstand :=
  if stichtag ≥ stichtagAnwendungReform2025 then .modernisiert2025Ab20280920
  else .erstfassung2013

/-- Dreiwertige Konjunktion. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Wandelt `Option Bool` ehrlich in `Ergebnis` um (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Wandelt `Bool` in `Ergebnis` um. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Schaltjahresprüfung im gregorianischen Kalender. -/
def istSchaltjahr (jahr : Nat) : Bool :=
  (jahr % 4 == 0 && jahr % 100 != 0) || jahr % 400 == 0

/-- Anzahl der Kalendertage eines Monats (`1`–`12`) im angegebenen Jahr. -/
def tageImMonat (jahr monat : Nat) : Nat :=
  match monat with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if istSchaltjahr jahr then 29 else 28
  | _ => 30

/-- Kalender- und tagesgenaue Addition von `monate` Kalendermonaten auf ein Datum im Format
    `JJJJMMTT` gemäß **Art. 3 Abs. 2 Buchst. c VO (EWG, Euratom) Nr. 1182/71** (gleicher
    Kalendertag im Zielmonat; existiert dieser Tag im Zielmonat nicht — z. B. 31. Januar + 1 Monat
    oder 29. Februar + 12 Monate —, endet die Frist mit Ablauf des letzten Tages des Zielmonats).
    Die unionsweit einheitliche Wochenendverschiebung nach **Art. 3 Abs. 4 VO 1182/71** wird über
    `verschiebeWochenendeAufMontag` angewendet; mitgliedstaatsspezifische gesetzliche **Feiertage**
    liegen außerhalb des einheitlichen EU-Modells. -/
def addiereMonateDatum (startDatum : DatumZahl) (monate : Nat) : DatumZahl :=
  let jahr := startDatum / 10000
  let monat := (startDatum % 10000) / 100
  let tag := startDatum % 100
  let gesamtMonate0 := (monat - 1) + monate
  let zielJahr := jahr + gesamtMonate0 / 12
  let zielMonat := (gesamtMonate0 % 12) + 1
  let zielTag := min tag (tageImMonat zielJahr zielMonat)
  zielJahr * 10000 + zielMonat * 100 + zielTag

/-- Kalender- und tagesgenaue Addition von `jahre` Kalenderjahren auf ein Datum im Format
    `JJJJMMTT` gemäß **Art. 3 Abs. 2 Buchst. c VO (EWG, Euratom) Nr. 1182/71**
    (entspricht `12 * jahre` Kalendermonaten unter exakter Schaltjahresbehandlung). -/
def addiereJahreDatum (startDatum : DatumZahl) (jahre : Nat) : DatumZahl :=
  addiereMonateDatum startDatum (jahre * 12)

/-- Wochentag eines gregorianischen Kalenderdatums im Format `JJJJMMTT` in reiner
    Ganzzahlarithmetik (`0 = Montag`, `1 = Dienstag`, …, `4 = Freitag`, `5 = Samstag`,
    `6 = Sonntag`). -/
def wochentagDatum (d : DatumZahl) : Nat :=
  let jahr := d / 10000
  let monat := (d % 10000) / 100
  let tag := d % 100
  let y := if monat < 3 then jahr - 1 else jahr
  let monatsVersatz : Nat :=
    match monat with
    | 1 => 0
    | 2 => 3
    | 3 => 2
    | 4 => 5
    | 5 => 0
    | 6 => 3
    | 7 => 5
    | 8 => 1
    | 9 => 4
    | 10 => 6
    | 11 => 2
    | 12 => 4
    | _ => 0
  let sonntagNull := (y + y / 4 + y / 400 - y / 100 + monatsVersatz + tag) % 7
  (sonntagNull + 6) % 7

/-- Folgetag eines gregorianischen Kalenderdatums im Format `JJJJMMTT` (mit exaktem
    Monats-, Schaltjahres- und Jahresüberlauf). -/
def naechsterTagDatum (d : DatumZahl) : DatumZahl :=
  let jahr := d / 10000
  let monat := (d % 10000) / 100
  let tag := d % 100
  if tag < tageImMonat jahr monat then
    jahr * 10000 + monat * 100 + (tag + 1)
  else if monat < 12 then
    jahr * 10000 + (monat + 1) * 100 + 1
  else
    (jahr + 1) * 10000 + 101

/-- **Art. 3 Abs. 4 VO (EWG, Euratom) Nr. 1182/71 (Wochenendregel):**
    Fällt der letzte Tag einer nach Monaten oder Jahren bemessenen Frist auf einen Samstag (`5`)
    oder Sonntag (`6`), so endet die Frist mit Ablauf des folgenden Montags (Samstag → `+2` Tage,
    Sonntag → `+1` Tag, inkl. Monats- und Jahresüberlauf).
    *Modellgrenze:* Gesetzliche **Feiertage** nach Art. 3 Abs. 4 VO (EWG, Euratom) Nr. 1182/71
    sind mitgliedstaatsspezifisch und liegen daher außerhalb des einheitlichen EU-Modells, während
    die Wochenendverschiebung (Samstag/Sonntag → Montag) unionsweit einheitlich gilt. -/
def verschiebeWochenendeAufMontag (d : DatumZahl) : DatumZahl :=
  match wochentagDatum d with
  | 5 => naechsterTagDatum (naechsterTagDatum d)
  | 6 => naechsterTagDatum d
  | _ => d

/-! ## Wörtliche Zitate (`32013L0011`, `02013L0011-20280920`, `32025L2647`) -/

def art1 : Zitat := zitat "32013L0011" "Art. 1"
  "Der Zweck dieser Richtlinie ist es, durch das Erreichen eines hohen Verbraucherschutzniveaus \
  zum reibungslosen Funktionieren des Binnenmarkts beizutragen, indem dafür gesorgt wird, dass \
  Verbraucher auf freiwilliger Basis Beschwerden gegen Unternehmer bei Stellen einreichen können, \
  die unabhängige, unparteiische, transparente, effektive, schnelle und faire AS-Verfahren \
  anbieten. Diese Richtlinie berührt nicht die nationalen Rechtsvorschriften, die die Teilnahme \
  an solchen Verfahren verbindlich vorschreiben, sofern diese Rechtsvorschriften die Parteien \
  nicht an der Ausübung ihres Rechts auf Zugang zum Gerichtssystem hindern."

def art2_1_alt : Zitat := zitat "32013L0011" "Art. 2 Abs. 1"
  "(1) Diese Richtlinie gilt für Verfahren zur außergerichtlichen Beilegung von inländischen und \
  grenzübergreifenden Streitigkeiten über vertragliche Verpflichtungen aus Kaufverträgen oder \
  Dienstleistungsverträgen zwischen einem in der Union niedergelassenen Unternehmer und einem in \
  der Union wohnhaften Verbraucher durch Einschalten einer AS-Stelle, die eine Lösung vorschlägt \
  oder auferlegt oder die Parteien mit dem Ziel zusammenbringt, sie zu einer gütlichen Einigung \
  zu veranlassen."

def art2_1_neu : Zitat := zitat "02013L0011-20280920" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für Verfahren zur außergerichtlichen Beilegung von inländischen \
  Streitigkeiten, grenzübergreifenden Streitigkeiten und Drittlandunternehmer-Streitigkeiten \
  zwischen einem in der Union wohnhaften Verbraucher und einem Unternehmer durch Einschalten \
  einer AS-Stelle, die eine Lösung vorschlägt oder auferlegt oder die Parteien mit dem Ziel \
  zusammenbringt, sie zu einer gütlichen Lösung zu veranlassen, wenn ein Kaufvertrag oder \
  Dienstleistungsvertrag, einschließlich eines Vertrags über die Bereitstellung digitaler Inhalte \
  oder digitaler Dienstleistungen, zwischen einem Verbraucher und einem Unternehmer geschlossen \
  wurde, bei dem der Verbraucher den Preis zahlt oder dessen Zahlung zusagt, und eine Streitigkeit \
  im Zusammenhang mit vertraglichen Verpflichtungen, einschließlich Verpflichtungen aus der \
  vorvertraglichen Phase, entstanden ist."

def art2_1_uabs2_3_neu : Zitat := zitat "02013L0011-20280920" "Art. 2 Abs. 1 UAbs. 2–3"
  "Diese Richtlinie gilt auch, wenn der Unternehmer dem Verbraucher digitale Inhalte, die nicht \
  auf einem körperlichen Datenträger geliefert werden, bereitstellt oder deren Bereitstellung \
  zusagt oder für den Verbraucher digitale Dienstleistungen bereitstellt oder deren Bereitstellung \
  zusagt und der Verbraucher dem Unternehmer personenbezogene Daten bereitstellt oder deren \
  Bereitstellung zusagt. Diese Richtlinie gilt nicht für Fälle, die unter die Ausnahmen gemäß \
  Artikel 3 Absatz 1a der Richtlinie 2011/83/EU des Europäischen Parlaments und des Rates ( 1 ) \
  fallen."

def art2_2 : Zitat := zitat "32013L0011" "Art. 2 Abs. 2"
  "(2) Diese Richtlinie gilt nicht für a) Verfahren vor Streitbeilegungsstellen, bei denen die \
  mit der Streitbeilegung betrauten natürlichen Personen ausschließlich von einem einzelnen \
  Unternehmer beschäftigt oder bezahlt werden, es sei denn, dass die Mitgliedstaaten beschließen, \
  solche Verfahren als AS-Verfahren gemäß dieser Richtlinie zu gestatten, und dass die in \
  Kapitel II vorgesehenen Anforderungen, einschließlich der spezifischen Anforderungen an die \
  Unabhängigkeit und Transparenz gemäß Artikel 6 Absatz 3, erfüllt sind; b) Verfahren vor \
  Verbraucherbeschwerdestellen, die vom Unternehmer betrieben werden; c) nichtwirtschaftliche \
  Dienstleistungen von allgemeinem Interesse; d) Streitigkeiten zwischen Unternehmern; e) direkte \
  Verhandlungen zwischen dem Verbraucher und dem Unternehmer; f) Bemühungen von Richtern um die \
  gütliche Beilegung eines Rechtsstreits im Rahmen eines Gerichtsverfahrens, das diesen \
  Rechtsstreit betrifft; g) von Unternehmern gegen Verbraucher eingeleitete Verfahren; h) \
  Gesundheitsdienstleistungen, die von Angehörigen der Gesundheitsberufe gegenüber Patienten \
  erbracht werden, um deren Gesundheitszustand zu beurteilen, zu erhalten oder wiederherzustellen, \
  einschließlich der Verschreibung, Abgabe und Bereitstellung von Arzneimitteln und \
  Medizinprodukten; i) öffentliche Anbieter von Weiter- oder Hochschulbildung."

def art2_3_4 : Zitat := zitat "32013L0011" "Art. 2 Abs. 3–4"
  "Die Mitgliedstaaten können über die Vorschriften dieser Richtlinie hinausgehende Regelungen \
  beibehalten oder einführen, um ein höheres Maß an Verbraucherschutz zu gewährleisten. (4) Mit \
  dieser Richtlinie wird anerkannt, dass es in der Zuständigkeit der Mitgliedstaaten liegt, \
  festzulegen, ob AS-Stellen in ihrem Hoheitsgebiet Lösungen auferlegen dürfen."

def art3_1_3 : Zitat := zitat "32013L0011" "Art. 3 Abs. 1–3"
  "(1) Sofern in dieser Richtlinie nichts anderes vorgesehen ist, hat in dem Fall, dass eine \
  Bestimmung dieser Richtlinie mit einer Bestimmung eines anderen Unionsrechtsakts über von \
  einem Verbraucher gegen einen Unternehmer eingeleitete außergerichtliche Rechtsbehelfsverfahren \
  kollidiert, die Bestimmung dieser Richtlinie Vorrang. (2) Die Richtlinie 2008/52/EG wird durch \
  die vorliegende Richtlinie nicht berührt. (3) Artikel 13 der vorliegenden Richtlinie berührt \
  nicht die Bestimmungen über Information der Verbraucher über außergerichtliche \
  Rechtsbehelfsverfahren in anderen Unionsrechtsakten, die zusätzlich zu jenem Artikel gelten."

def art4_1_fa_neu : Zitat := zitat "02013L0011-20280920" "Art. 4 Abs. 1 Buchst. fa"
  "„Drittlandunternehmer-Streitigkeit“ eine Streitigkeit zwischen einem Verbraucher und einem \
  Unternehmer gemäß Artikel 2 Absatz 1 in Bezug auf vertragliche Verpflichtungen, sofern dieser \
  Verbraucher zum Zeitpunkt der Bestellung der Waren oder Dienstleistungen in einem Mitgliedstaat \
  wohnt und der Unternehmer außerhalb der Union niedergelassen ist und im Sinne von Artikel 6 \
  Absatz 1 Buchstabe b der Verordnung (EG) Nr. 593/2008 oder Artikel 17 Absatz 1 Buchstabe c der \
  Verordnung (EU) Nr. 1215/2012 des Europäischen Parlaments und des Rates ( 4 ) seine Tätigkeit \
  auf diesen Mitgliedstaat ausrichtet;"

def art4a_neu : Zitat := zitat "02013L0011-20280920" "Art. 4a"
  "Die Mitgliedstaaten verfügen über Maßnahmen, mit denen die Beteiligung von Unternehmern und \
  Verbrauchern an AS-Verfahren gefördert wird."

def art5_1a_neu : Zitat := zitat "02013L0011-20280920" "Art. 5 Abs. 1a UAbs. 1"
  "Die Mitgliedstaaten erleichtern zudem den Zugang der in ihrem jeweiligen Hoheitsgebiet \
  wohnhaften Verbrauchern zu AS-Verfahren zur Beilegung von unter diese Richtlinie fallenden \
  Drittlandunternehmer-Streitigkeiten und sorgen dafür, dass diese Streitigkeiten auf gemeinsames \
  Ersuchen des Verbrauchers und des Drittlandunternehmers einer AS-Stelle vorgelegt werden \
  können, die den Anforderungen dieser Richtlinie genügt."

def art5_1a_uabs2_neu : Zitat := zitat "02013L0011-20280920" "Art. 5 Abs. 1a UAbs. 2"
  "Die Mitgliedstaaten können den Zugang zu AS-Verfahren zur Beilegung einer \
  Drittlandunternehmer-Streitigkeit davon abhängig machen, dass die Parteien eine Vereinbarung \
  über die Beilegung dieser Streitigkeit auf der Grundlage des in dem Mitgliedstaat, in dem die \
  AS-Stelle eingerichtet ist und in dem der betreffende Verbraucher wohnhaft ist, anwendbaren \
  Rechts treffen und der Unternehmer sich verpflichtet, sich an die AS-Verfahrensregeln zu halten, \
  die gegebenenfalls regelmäßig anfallende Gebühren einschließen. Die Mitgliedstaaten können \
  zusätzliche Bedingungen festlegen, um sicherzustellen, dass die Befassung mit solchen \
  Streitigkeiten den effektiven Betrieb der AS-Stellen nicht ernsthaft beeinträchtigt."

def art5_1a_uabs3_neu : Zitat := zitat "02013L0011-20280920" "Art. 5 Abs. 1a UAbs. 3"
  "Die Vereinbarung zwischen dem Unternehmer und dem Verbraucher über das anzuwendende Recht \
  gemäß Unterabsatz 2 darf nicht dazu führen, dass der Verbraucher den Schutz verliert, der ihm \
  durch die Bestimmungen gewährt wird, von denen gemäß dem Recht des Mitgliedstaats, in dem er \
  seinen gewöhnlichen Aufenthalt hat, nicht durch eine Vereinbarung abgewichen werden darf."

def art5_2_d_f_neu : Zitat := zitat "02013L0011-20280920" "Art. 5 Abs. 2 Buchst. d–f"
  "d) wenn automatisierte Mittel beim AS-Entscheidungsprozess eingesetzt werden: i) die Parteien \
  im Voraus in klarer, verständlicher und leicht zugänglicher Weise über deren Einsatz \
  informieren und ii) sicherstellen, dass die Parteien das Recht haben, zu verlangen, dass das \
  Ergebnis des AS-Verfahrens von einer natürlichen Person der AS-Stelle, die die Anforderungen des \
  Artikels 6 Absatz 1 erfüllt, überprüft wird; e) die Parteien über ihr Recht informieren, zu \
  verlangen, dass das Ergebnis des AS-Verfahrens von einer natürlichen Person gemäß Buchstabe d \
  Ziffer ii überprüft wird; f) Fälle bündeln können, sofern i) der Verbraucher über die Bündelung \
  informiert wird und ii) die für die gebündelten Fälle zuständigen natürlichen Personen über ein \
  ausreichendes Wissen gemäß Artikel 6 Absatz 1 Buchstabe a verfügen, um den Fall bearbeiten zu \
  können;"

def art5_2_e_f_alt : Zitat := zitat "32013L0011" "Art. 5 Abs. 2 Buchst. e–f"
  "e) sowohl inländische als auch grenzübergreifende Streitigkeiten akzeptieren, und zwar auch \
  Streitigkeiten, die unter die Verordnung (EU) Nr. 524/2013 fallen, und f) in Verfahren zur \
  Beilegung von unter diese Richtlinie fallenden Streitigkeiten die notwendigen Maßnahmen treffen, \
  um dafür zu sorgen, dass die Verarbeitung personenbezogener Daten im Einklang mit den \
  nationalen Rechtsvorschriften zur Umsetzung der Richtlinie 95/46/EG des Mitgliedstaats erfolgt, \
  in dem die AS-Stelle eingerichtet ist."

def art5_4_alt : Zitat := zitat "32013L0011" "Art. 5 Abs. 4"
  "(4) Die Mitgliedstaaten können nach ihrem Ermessen den AS-Stellen gestatten, Verfahrensregeln \
  beizubehalten und einzuführen, die es ihnen erlauben, die Bearbeitung einer Beschwerde \
  abzulehnen, wenn a) der Verbraucher nicht zuerst versucht hat, Kontakt mit dem betreffenden \
  Unternehmer aufzunehmen, um seine Beschwerde zu erörtern und die Angelegenheit unmittelbar mit \
  dem Unternehmer zu lösen; b) die Streitigkeit mutwillig oder schikanös ist; c) die Streitigkeit \
  von einer anderen AS-Stelle oder einem Gericht behandelt wird oder bereits behandelt worden ist; \
  d) der Streitwert unter oder über einem im Voraus festgelegten Schwellenbetrag liegt; e) der \
  Verbraucher die Beschwerde nicht innerhalb einer im Voraus festgelegten Frist, die mindestens \
  ein Jahr nach dem Zeitpunkt, zu dem der Verbraucher die Beschwerde beim Unternehmer eingereicht \
  hat, beträgt, bei der AS-Stelle eingereicht hat; f) die Behandlung dieser Art von Streitigkeit \
  den effektiven Betrieb der AS-Stelle ansonsten ernsthaft beeinträchtigen würde."

def art5_4_a_neu : Zitat := zitat "02013L0011-20280920" "Art. 5 Abs. 4 Buchst. a"
  "der Verbraucher nicht zuerst versucht hat, Kontakt mit dem betreffenden Unternehmer \
  aufzunehmen, um die Beschwerde zu erörtern, die Angelegenheit unmittelbar mit diesem \
  Unternehmer zu lösen, sofern keine unverhältnismäßigen Vorschriften über die Form und den \
  Inhalt einer solchen Kontaktaufnahme eingeführt wurden;"

def art5_4_uabs2_3 : Zitat := zitat "32013L0011" "Art. 5 Abs. 4 UAbs. 2–3"
  "Ist eine AS-Stelle gemäß den Verfahrensregeln nicht in der Lage, eine bei ihr eingereichte \
  Beschwerde zu behandeln, so übermittelt die betreffende AS-Stelle beiden Parteien innerhalb von \
  drei Wochen nach Eingang der Beschwerdeakte eine Erklärung, in der die Gründe angegeben sind, \
  aus denen sie die Streitigkeit nicht behandeln kann. Solche Verfahrensregeln dürfen den Zugang \
  der Verbraucher zu AS-Verfahren, einschließlich im Fall von grenzübergreifenden Streitigkeiten, \
  nicht erheblich beeinträchtigen."

def art5_5_6 : Zitat := zitat "32013L0011" "Art. 5 Abs. 5–6"
  "(5) Die Mitgliedstaaten sorgen dafür, dass AS-Stellen — wenn es ihnen gestattet ist, im Voraus \
  festgelegte Schwellenbeträge zu verwenden, um den Zugang zu AS-Verfahren zu beschränken — die \
  Schwellenbeträge nicht in einer Höhe festsetzen, in der sie den Zugang der Verbraucher zur \
  Bearbeitung von Beschwerden durch AS-Stellen erheblich beeinträchtigen. (6) Ist eine AS-Stelle \
  nach den Verfahrensregeln gemäß Absatz 4 nicht in der Lage, eine ihr vorgelegte Beschwerde zu \
  behandeln, so ist ein Mitgliedstaat nicht verpflichtet, dafür zu sorgen, dass der Verbraucher \
  seine Beschwerde bei einer anderen AS-Stelle einreichen kann."

def art6_1_a_neu : Zitat := zitat "02013L0011-20280920" "Art. 6 Abs. 1 Buchst. a"
  "über das Wissen und die Fähigkeiten verfügen, die im Bereich der alternativen oder der \
  gerichtlichen Beilegung verbraucherrechtlicher Streitigkeiten erforderlich sind, sowie ein \
  allgemeines Rechtsverständnis und, wenn sie grenzübergreifende Streitigkeiten bearbeiten, ein \
  allgemeines Verständnis des internationalen Privatrechts besitzen;"

def art6_3_neu : Zitat := zitat "02013L0011-20280920" "Art. 6 Abs. 3"
  "aa) wird eine Streitigkeit von einer AS-Stelle bearbeitet und werden die mit der \
  Streitbeilegung betrauten natürlichen Personen ausschließlich von einem einzelnen Unternehmer \
  beschäftigt oder vergütet, so hat die AS-Stelle nur Zugang zu den Daten, die sich unmittelbar \
  auf den Fall beziehen und von dem Unternehmer oder dem Verbraucher eigens zur Verfügung \
  gestellt werden; b) die Amtszeit der mit der Streitbeilegung betrauten natürlichen Personen \
  beträgt mindestens drei Jahre, damit die Unabhängigkeit ihres Handelns gewährleistet ist; c) \
  die mit der Streitbeilegung betrauten natürlichen Personen verpflichten sich, für einen Zeitraum \
  von drei Jahren nach Ablauf ihrer in der Streitbeilegungsstelle zurückgelegten Amtszeit weder \
  für den Unternehmer noch für einen Berufs- oder Wirtschaftsverband, dessen Mitglied der \
  Unternehmer ist, tätig zu sein;"

def art6_6_neu : Zitat := zitat "02013L0011-20280920" "Art. 6 Abs. 6"
  "Für die Zwecke von Absatz 1 Buchstabe a des vorliegenden Artikels sorgen die Mitgliedstaaten \
  dafür, dass die AS-Stellen die erforderlichen Schulungen für die mit der AS betrauten \
  natürlichen Personen zur Verfügung stellen."

def art8 : Zitat := zitat "32013L0011" "Art. 8"
  "a) Das AS-Verfahren ist für beide Parteien online und offline verfügbar und leicht zugänglich, \
  und zwar unabhängig davon, wo sie sind; b) die Parteien haben Zugang zu dem Verfahren, ohne \
  einen Rechtsanwalt oder einen Rechtsberater beauftragen zu müssen, aber das Verfahren nimmt den \
  Parteien nicht das Recht auf unabhängige Beratung oder darauf, sich in jedem Verfahrensstadium \
  von einem Dritten vertreten oder unterstützen zu lassen; c) das AS-Verfahren ist für \
  Verbraucher entweder kostenlos oder gegen eine Schutzgebühr zugänglich; d) die AS-Stelle, bei \
  der eine Beschwerde eingereicht wurde, benachrichtigt die Parteien der Streitigkeit, sobald sie \
  alle Unterlagen mit den erforderlichen Informationen zur Beschwerde erhalten hat; e) das \
  Ergebnis des AS-Verfahrens ist binnen 90 Kalendertagen nach Eingang der vollständigen \
  Beschwerdeakte bei der AS-Stelle verfügbar. Bei hoch komplexen Streitigkeiten kann die mit der \
  Beilegung betraute AS-Stelle die Frist von 90 Kalendertagen nach eigenem Ermessen verlängern. \
  Die Parteien sind von jeder Verlängerung dieser Frist und von der zu erwartenden Zeitspanne \
  bis zur Beilegung der Streitigkeit zu unterrichten."

def art9_2_a_b : Zitat := zitat "32013L0011" "Art. 9 Abs. 2 Buchst. a–b"
  "a) die Parteien in jedem Stadium die Möglichkeit haben, das Verfahren abzubrechen, wenn sie \
  die Durchführung oder den Ablauf des Verfahrens für unbefriedigend erachten. Sie müssen vor \
  Einleitung des Verfahrens von diesem Recht unterrichtet werden. Wenn nationale \
  Rechtsvorschriften eine verpflichtende Teilnahme des Unternehmers an AS-Verfahren vorsehen, \
  gilt dieser Buchstabe ausschließlich für den Verbraucher; b) die Parteien über Folgendes \
  informiert werden, bevor sie einer vorgeschlagenen Lösung zustimmen oder diese befolgen: i) \
  dass sie die Wahl haben, der vorgeschlagenen Lösung zuzustimmen oder diese zu befolgen oder \
  nicht; ii) dass die Beteiligung an dem Verfahren die Möglichkeit nicht ausschließt, die \
  Durchsetzung ihrer Rechte vor Gericht zu suchen; iii) dass die vorgeschlagene Lösung anders \
  sein kann als das Ergebnis eines Gerichtsverfahrens, in dem Rechtsvorschriften angewandt werden;"

def art9_3 : Zitat := zitat "32013L0011" "Art. 9 Abs. 3"
  "(3) Sehen AS-Verfahren im Einklang mit nationalem Recht vor, dass ihre Ergebnisse für den \
  Unternehmer verbindlich werden, sobald der Verbraucher die vorgeschlagene Lösung akzeptiert hat, \
  so gilt Artikel 9 Absatz 2 nur für den Verbraucher."

def art10_1_2 : Zitat := zitat "32013L0011" "Art. 10 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass eine Vereinbarung zwischen einem Verbraucher und \
  einem Unternehmer darüber, Beschwerden bei einer AS-Stelle einzureichen, für den Verbraucher \
  nicht verbindlich ist, wenn sie vor dem Entstehen der Streitigkeit getroffen wurde und wenn sie \
  dazu führt, dass dem Verbraucher das Recht entzogen wird, die Gerichte zur Beilegung des \
  Streitfalls anzurufen. (2) Die Mitgliedstaaten stellen sicher, dass bei AS-Verfahren, bei denen \
  die Streitigkeit durch das Auferlegen einer verbindlichen Lösung beigelegt werden soll, die \
  auferlegte Lösung nur dann verbindlich für die Parteien sein kann, wenn die Parteien vorher \
  über den verbindlichen Charakter der Lösung informiert wurden und sie dies ausdrücklich \
  akzeptiert haben. Die ausdrückliche Zustimmung des Unternehmers ist nicht erforderlich, wenn in \
  den nationalen Rechtsvorschriften bestimmt ist, dass die Lösungen für die Unternehmer \
  verbindlich sind."

def art11_1_2 : Zitat := zitat "32013L0011" "Art. 11 Abs. 1–2"
  "(1) Die Mitgliedstaaten sorgen dafür, dass in AS-Verfahren, bei denen die Streitigkeit mittels \
  einer dem Verbraucher auferlegten Lösung beigelegt werden soll, a) die auferlegte Lösung — \
  sofern keine Rechtskollision vorliegt — nicht dazu führen darf, dass der Verbraucher den Schutz \
  verliert, der ihm durch die Bestimmungen gewährt wird, von denen nicht durch Vereinbarung gemäß \
  dem Recht des Mitgliedstaats, in dem der Verbraucher und der Unternehmer ihren gewöhnlichen \
  Aufenthalt haben, abgewichen werden darf; b) die von der AS-Stelle auferlegte Lösung — sofern \
  eine Rechtskollision vorliegt, bei der das für den Kauf- oder Dienstleistungsvertrag geltende \
  Recht gemäß Artikel 6 Absätze 1 und 2 der Verordnung (EG) Nr. 593/2008 bestimmt wird — nicht \
  dazu führen darf, dass der Verbraucher den Schutz verliert, der ihm durch die Bestimmungen \
  gewährt wird, von denen nicht durch Vereinbarung gemäß dem Recht des Mitgliedstaats, in dem er \
  seinen gewöhnlichen Aufenthalt hat, abgewichen werden darf; c) die von der AS-Stelle auferlegte \
  Lösung — sofern eine Rechtskollision vorliegt, bei der das für den Kauf- oder \
  Dienstleistungsvertrag geltende Recht gemäß Artikel 5 Absätze 1 bis 3 des Übereinkommens von \
  Rom vom 19. Juni 1980 über das auf vertragliche Schuldverhältnisse anzuwendende Recht bestimmt \
  wird — nicht dazu führen darf, dass der Verbraucher den Schutz verliert, der ihm durch die \
  zwingenden Vorschriften des Rechts des Mitgliedstaats, in dem er seinen gewöhnlichen Aufenthalt \
  hat, gewährt wird. (2) Für die Zwecke dieses Artikels wird der „gewöhnliche Aufenthalt“ nach \
  Maßgabe der Verordnung (EG) Nr. 593/2008 bestimmt."

def art12_1_2 : Zitat := zitat "32013L0011" "Art. 12 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass die Parteien, die zur Beilegung einer \
  Streitigkeit AS-Verfahren in Anspruch nehmen, deren Ergebnis nicht verbindlich ist, im \
  Anschluss daran nicht durch den Ablauf der Verjährungsfristen während des AS-Verfahrens daran \
  gehindert werden, in Bezug auf dieselbe Streitigkeit ein Gerichtsverfahren einzuleiten. (2) \
  Absatz 1 gilt unbeschadet der Bestimmungen über die Verjährung in internationalen \
  Übereinkommen, denen die Mitgliedstaaten angehören."

def erwg11_reform2025_dsa : Zitat := zitat "32025L2647" "ErwG 11"
  "Bei Streitigkeiten zwischen einem Anbieter einer Online-Plattform und einem Nutzer der Dienste \
  dieses Anbieters in Bezug auf Tätigkeiten dieses Anbieters zur Moderation rechtswidriger oder \
  schädlicher Inhalte auf seiner Plattform gilt Artikel 21 der Verordnung (EU) 2022/2065 des \
  Europäischen Parlaments und des Rates (17) hinsichtlich der außergerichtlichen Beilegung von \
  Streitigkeiten vorbehaltlich des Artikels 2 Absatz 4 der genannten Verordnung, da Artikel 21 der \
  genannten Verordnung ausführlichere Vorschriften im Zusammenhang mit solchen Streitigkeiten \
  enthält."

def erwg5_reform2025_vorvertraglich : Zitat := zitat "32025L2647" "ErwG 5"
  "Wird ein Vertrag zwischen einem Verbraucher und einem Unternehmer geschlossen, sollte der \
  Verbraucher die Möglichkeit haben, bei Praktiken, die ihm vor oder nach Abschluss des Vertrags \
  Schaden zugefügt haben, im Rahmen der Richtlinie 2013/11/EU den Schutz seiner Rechte \
  einzufordern."

/-! ## Geltungsbereich und Begriffsbestimmungen (Art. 1–4) -/

/-- Räumliche Streitigkeitskategorie nach Art. 4 Abs. 1 Buchst. e, f und fa (`02013L0011-20280920`). -/
inductive StreitigkeitsTypArt4 where
  /-- Art. 4 Abs. 1 Buchst. e: Verbraucher wohnt bei Bestellung im Niederlassungs-MS des Unternehmers. -/
  | inlaendisch
  /-- Art. 4 Abs. 1 Buchst. f: Verbraucher wohnt bei Bestellung in einem anderen MS als dem des Unternehmers. -/
  | grenzuebergreifend
  /-- Art. 4 Abs. 1 Buchst. fa (neu ab 20. 9. 2028): Unternehmer außerhalb der EU niedergelassen,
      richtet Tätigkeit i. S. d. Art. 6 Abs. 1 Buchst. b Rom-I-VO oder Art. 17 Abs. 1 Buchst. c
      Brüssel-Ia-VO auf den Wohnsitzmitgliedstaat des Verbrauchers aus. -/
  | drittlandunternehmerMitAusrichtung
  /-- Unternehmer außerhalb der EU *ohne* Ausrichtung auf den Verbrauchermitgliedstaat, oder
      Verbraucher nicht in der Union wohnhaft. -/
  | keineUnionsAnknuepfung
deriving DecidableEq, Repr

/-- Art der vertraglichen Gegenleistung nach Art. 2 Abs. 1 (`32013L0011` vs. `02013L0011-20280920`). -/
inductive GegenleistungsArtArt2 where
  /-- Verbraucher zahlt den Preis oder sagt dessen Zahlung zu. -/
  | entgelt
  /-- Ab 20. 9. 2028 (Art. 2 Abs. 1 UAbs. 2): Nicht auf körperlichem Datenträger gelieferte
      digitale Inhalte oder digitale Dienstleistungen gegen Bereitstellung personenbezogener Daten
      (außerhalb der Ausnahmen des Art. 3 Abs. 1a VRRL). -/
  | personenbezogeneDatenDigitalNichtKoerperlich
  /-- Ausnahmefall nach Art. 3 Abs. 1a RL 2011/83/EU (Daten ausschließlich zur Bereitstellung oder
      Erfüllung gesetzlicher Anforderungen verarbeitet → nach Art. 2 Abs. 1 UAbs. 3 ausgeschlossen). -/
  | personenbezogeneDatenAusnahmeArt3Abs1aVRRL
  /-- Rein unentgeltliche Leistung ohne Entgelt und ohne Daten-Gegenleistung. -/
  | reinUnentgeltlich
deriving DecidableEq, Repr

/-- Vertragsphase des streitigen Vorgangs nach Art. 2 Abs. 1 (`32013L0011` vs. `02013L0011-20280920`). -/
inductive StreitPhaseArt2 where
  /-- Streitigkeit über vertragliche Verpflichtungen aus der Vertragsdurchführung. -/
  | vertraglich
  /-- Streitigkeit über Pflichten aus der vorvertraglichen Phase (z. B. irreführende Werbung oder
      Pflichtinformationen), *nachdem* ein Vertrag geschlossen wurde (Art. 2 Abs. 1 UAbs. 1 n. F.,
      ErwG 5–6 RL (EU) 2025/2647). -/
  | vorvertraglichMitVertragsschluss
  /-- Reine vorvertragliche Streitigkeit *ohne* Zustandekommen eines Vertrags (z. B. verweigerter
      Vertragsschluss, Geoblocking-Abbruch, vorvertragliche Diskriminierung ohne Abschluss). -/
  | vorvertraglichOhneVertragsschluss
  /-- Nachvertragliche Pflicht aus einem geschlossenen Vertrag (z. B. Nichtverwendung von
      Verbraucherinhalten nach Vertragsbeendigung, ErwG 9 RL (EU) 2025/2647). -/
  | nachvertraglichMitVertragsschluss
deriving DecidableEq, Repr

/-- Ausschlusstatbestände nach Art. 2 Abs. 2 Buchst. a–i. -/
inductive AusschlussGrundArt2Abs2 where
  | keiner
  /-- Art. 2 Abs. 2 Buchst. a Gegenausnahme: Einzelunternehmer-Stelle, die vom Mitgliedstaat
      zugelassen ist UND sämtliche Anforderungen des Kapitels II einschl. Art. 6 Abs. 3 erfüllt. -/
  | einzelunternehmerStelleZugelassenUndArt6Abs3
  /-- Art. 2 Abs. 2 Buchst. a: Einzelunternehmer-Stelle ohne nationale Zulassung oder ohne Art. 6 Abs. 3. -/
  | einzelunternehmerStelleNichtZugelassen
  /-- Art. 2 Abs. 2 Buchst. b: Vom Unternehmer betriebene Verbraucherbeschwerdestelle. -/
  | unternehmerBeschwerdestelle
  /-- Art. 2 Abs. 2 Buchst. c: Nichtwirtschaftliche Dienstleistungen von allgemeinem Interesse. -/
  | nichtwirtschaftlicheDaseinsvorsorge
  /-- Art. 2 Abs. 2 Buchst. d: Streitigkeiten zwischen Unternehmern (B2B). -/
  | b2bStreitigkeit
  /-- Art. 2 Abs. 2 Buchst. e: Direkte Verhandlungen zwischen Verbraucher und Unternehmer. -/
  | direkteVerhandlung
  /-- Art. 2 Abs. 2 Buchst. f: Richterliche Einigungsbemühungen im Gerichtsverfahren. -/
  | richterlicherEinigungsversuch
  /-- Art. 2 Abs. 2 Buchst. g: Von Unternehmern gegen Verbraucher eingeleitete Verfahren. -/
  | unternehmerGegenVerbraucher
  /-- Art. 2 Abs. 2 Buchst. h: Gesundheitsdienstleistungen durch Angehörige der Gesundheitsberufe. -/
  | gesundheitsdienstleistung
  /-- Art. 2 Abs. 2 Buchst. i: Öffentliche Anbieter von Weiter- oder Hochschulbildung. -/
  | oeffentlicheWeiterOderHochschulbildung
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des materiellen Geltungsbereichs nach Art. 2 Abs. 1–2 und Art. 4.
    Hinweis: Das gemeinsame Ersuchen für Drittlandunternehmer-Streitigkeiten ist keine
    Voraussetzung des materiellen Geltungsbereichs nach Art. 2 Abs. 1 i. V. m. Art. 4 Abs. 1
    Buchst. fa, sondern Zugangsvoraussetzung für die Vorlage an eine AS-Stelle nach Art. 5 Abs. 1a
    (gesondert modelliert in `ZugangDrittlandAnfrageArt5Abs1a` / `zugangDrittlandStreitigkeitArt5Abs1a`). -/
structure GeltungsAnfrageArt2 where
  /-- Handelt der Beschwerdeführer als Verbraucher (Art. 4 Abs. 1 Buchst. a; bei Dual-Purpose
      ErwG 18 `none` → `.offen`)? -/
  istVerbraucher : Option Bool
  /-- Handelt die Gegenseite als Unternehmer (Art. 4 Abs. 1 Buchst. b)? -/
  istUnternehmer : Bool
  /-- Räumliche Einordnung nach Art. 4 Abs. 1 Buchst. e, f, fa. -/
  streitigkeitsTyp : StreitigkeitsTypArt4
  /-- Gegenleistungsart (Entgelt vs. Daten gegen digitale Inhalte/Dienste). -/
  gegenleistung : GegenleistungsArtArt2
  /-- Vertragsphase der Streitigkeit. -/
  phase : StreitPhaseArt2
  /-- Ausschlussgrund nach Art. 2 Abs. 2 Buchst. a–i. -/
  ausschluss : AusschlussGrundArt2Abs2
  /-- Einschaltung einer auf Dauer eingerichteten, gelisteten AS-Stelle (Art. 4 Abs. 1 Buchst. h). -/
  gelisteteAsStelle : Bool
deriving DecidableEq, Repr

/-- Art. 2 Abs. 2: Greift ein sachlicher oder persönlicher Ausschlusstatbestand? -/
def ausgeschlossenArt2Abs2 : AusschlussGrundArt2Abs2 → Bool
  | .keiner | .einzelunternehmerStelleZugelassenUndArt6Abs3 => false
  | _ => true

/-- **Art. 2 Abs. 1–2 i. V. m. Art. 4 Abs. 1:** Fällt die Streitigkeit unter dem gewählten `stand`
    (`erstfassung2013` vs. `modernisiert2025Ab20280920`) in den materiellen unionsrechtlichen
    Geltungsbereich der Verbraucher-ADR-Richtlinie?
    Ein auf EU-Verbraucher ausgerichteter Drittlandunternehmer fällt ab `20. 9. 2028` bei erfüllten
    übrigen Merkmalen nach Art. 2 Abs. 1 i. V. m. Art. 4 Abs. 1 Buchst. fa auch ohne gemeinsames
    Ersuchen in den Geltungsbereich (`.ja`); die Vorlage- und Zugangsvoraussetzungen nach Art. 5
    Abs. 1a UAbs. 1–3 prüft gesondert `zugangDrittlandStreitigkeitArt5Abs1a`. -/
def imGeltungsbereichArt2 (stand : AdrRechtsstand) (a : GeltungsAnfrageArt2) : Ergebnis :=
  if !a.istUnternehmer || !a.gelisteteAsStelle || ausgeschlossenArt2Abs2 a.ausschluss then
    .nein
  else
    let raumOk : Bool :=
      match stand, a.streitigkeitsTyp with
      | _, .inlaendisch => true
      | _, .grenzuebergreifend => true
      | .modernisiert2025Ab20280920, .drittlandunternehmerMitAusrichtung => true
      | _, _ => false
    let gegenleistungOk : Bool :=
      match stand, a.gegenleistung with
      | _, .entgelt => true
      | .modernisiert2025Ab20280920, .personenbezogeneDatenDigitalNichtKoerperlich => true
      | _, _ => false
    let phaseOk : Bool :=
      match stand, a.phase with
      | _, .vertraglich => true
      | _, .nachvertraglichMitVertragsschluss => true
      | .modernisiert2025Ab20280920, .vorvertraglichMitVertragsschluss => true
      | _, _ => false
    if raumOk && gegenleistungOk && phaseOk then
      vonOption a.istVerbraucher
    else
      .nein

/-- Sachverhalt zur Zugangs- und Vorlageprüfung bei Drittlandunternehmer-Streitigkeiten nach
    **Art. 5 Abs. 1a UAbs. 1–3 n. F.** (`02013L0011-20280920`, anwendbar ab `20. 9. 2028`). -/
structure ZugangDrittlandAnfrageArt5Abs1a where
  /-- Materieller Geltungsbereich (Art. 2 Abs. 1 i. V. m. Art. 4 Abs. 1 Buchst. fa). -/
  geltungsAnfrage : GeltungsAnfrageArt2
  /-- Art. 5 Abs. 1a UAbs. 1: Liegt ein gemeinsames Ersuchen des Verbrauchers und des
      Drittlandunternehmers vor? -/
  gemeinsamesErsuchen : Bool
  /-- Art. 5 Abs. 1a UAbs. 2 Satz 1: Macht der Mitgliedstaat den Zugang von einer
      Rechtswahlvereinbarung (Recht des Sitz- und Wohnsitz-MS) und der Unterwerfung des Unternehmers
      unter die AS-Verfahrensregeln (einschl. etwaiger Gebühren) abhängig? -/
  msVerlangtRechtswahlUndVerfahrensregeln : Bool := false
  /-- Sind die nach UAbs. 2 Satz 1 ggf. verlangten Bedingungen (Rechtswahl + Bindung an
      AS-Verfahrensregeln/Gebühren) erfüllt? -/
  rechtswahlUndVerfahrensregelnErfuellt : Bool := true
  /-- Art. 5 Abs. 1a UAbs. 2 Satz 2: Sind etwaige zusätzliche nationale Bedingungen zum Schutz des
      effektiven Betriebs der AS-Stellen erfüllt (`some true` = erfüllt / nicht vorgesehen,
      `some false` = nicht erfüllt, `none` = offen)? -/
  zusaetzlicheNationaleBedingungenErfuellt : Option Bool := some true
  /-- Art. 5 Abs. 1a UAbs. 3: Wahrt eine Rechtswahlvereinbarung nach UAbs. 2 den zwingenden
      Verbraucherschutz des Mitgliedstaats des gewöhnlichen Aufenthalts des Verbrauchers
      (`some true` = kein Schutzentzug, `some false` = unzulässiger Schutzentzug, `none` = offen)? -/
  zwingenderVerbraucherschutzAufenthaltsstaatGewahrt : Option Bool := some true
deriving DecidableEq, Repr

/-- **Art. 5 Abs. 1a UAbs. 1–3 n. F.:** Prüft getrennt vom materiellen Geltungsbereich
    (`imGeltungsbereichArt2`), ob eine Drittlandunternehmer-Streitigkeit einer AS-Stelle vorgelegt
    werden kann:
    * Unter `.erstfassung2013` existiert Art. 5 Abs. 1a noch nicht (`.nein`).
    * Ab `20. 9. 2028` erforderlich: (1) Drittlandunternehmer-Streitigkeit im materiellen
      Geltungsbereich nach Art. 2 Abs. 1 / Art. 4 Abs. 1 Buchst. fa, (2) gemeinsames Ersuchen nach
      UAbs. 1, (3) Erfüllung etwaiger zulässiger nationaler Bedingungen nach UAbs. 2 Satz 1–2 und
      (4) Wahrung der zwingenden Verbraucherschutzgrenze nach UAbs. 3. -/
def zugangDrittlandStreitigkeitArt5Abs1a (stand : AdrRechtsstand)
    (z : ZugangDrittlandAnfrageArt5Abs1a) : Ergebnis :=
  match stand with
  | .erstfassung2013 => .nein
  | .modernisiert2025Ab20280920 =>
      if z.geltungsAnfrage.streitigkeitsTyp != .drittlandunternehmerMitAusrichtung then
        .nein
      else if !z.gemeinsamesErsuchen then
        .nein
      else if z.msVerlangtRechtswahlUndVerfahrensregeln && !z.rechtswahlUndVerfahrensregelnErfuellt then
        .nein
      else
        ergebnisUnd (imGeltungsbereichArt2 stand z.geltungsAnfrage)
          (ergebnisUnd (vonOption z.zusaetzlicheNationaleBedingungenErfuellt)
            (vonOption z.zwingenderVerbraucherschutzAufenthaltsstaatGewahrt))

/-! ## Verhältnis zu anderen Unionsrechtsakten (Art. 3 Abs. 1 & ErwG 11 RL (EU) 2025/2647) -/

/-- Explizite Lesarten zum Spannungsverhältnis zwischen **Art. 3 Abs. 1 RL 2013/11/EU** (genereller
    Vorrang der ADR-RL bei Kollisionen mangels ausdrücklicher Ausnahme in dieser Richtlinie) und
    **ErwG 11 RL (EU) 2025/2647** (Vorrang des Art. 21 DSA für Inhaltsmoderations-Streitigkeiten
    ohne Änderung des Art. 3). -/
inductive LesartDsaArt21VsAdrArt3Abs1 where
  /-- Teleologische Lesart nach ErwG 11 RL (EU) 2025/2647: Art. 21 VO (EU) 2022/2065 (DSA) geht
      als speziellere Regelung vor (vorbehaltlich Art. 2 Abs. 4 DSA). -/
  | erwg11DsaArt21VorrangLexSpecialis
  /-- Strenge Wortlautlesart des unveränderten Art. 3 Abs. 1 RL 2013/11/EU: Mangels operativer
      Ausnahme im Richtlinientext beansprucht Art. 3 Abs. 1 Vorrang der ADR-RL. -/
  | wortlautArt3Abs1OhneAusnahme
deriving DecidableEq, Repr

/-- Vorrangiges außergerichtliches Regime bei Kollision mit Art. 21 DSA. -/
inductive VorrangRegimeKollision where
  | verbraucherAdrRL2013_11
  | dsaArt21
deriving DecidableEq, Repr

/-- Bestimmt bei einer Kollision zwischen RL 2013/11/EU und Art. 21 DSA (Inhaltsmoderation auf
    einer Online-Plattform) das vorrangige Regime nach der jeweiligen Lesart. -/
def kollisionsVorrangDsaArt21 (l : LesartDsaArt21VsAdrArt3Abs1)
    (betrifftPlattformInhaltsmoderation : Bool) : VorrangRegimeKollision :=
  if !betrifftPlattformInhaltsmoderation then
    .verbraucherAdrRL2013_11
  else
    match l with
    | .erwg11DsaArt21VorrangLexSpecialis => .dsaArt21
    | .wortlautArt3Abs1OhneAusnahme => .verbraucherAdrRL2013_11

/-! ## Zugang, Automatisierung, Bündelung und Ablehnungsgründe (Art. 5 Abs. 1a, 2, 4–6) -/

/-- Höchstfrist für die begründete Ablehnungserklärung einer AS-Stelle nach Art. 5 Abs. 4 UAbs. 2:
    **3 Wochen (= 21 Kalendertage)** nach Eingang der Beschwerdeakte. -/
def ablehnungsBegruendungFristTageArt5Abs4 : Nat := 21

/-- Gesetzliche Mindest-Einreichungsfrist nach Art. 5 Abs. 4 Buchst. e: **1 Kalenderjahr**
    ab Beschwerdeeinreichung beim Unternehmer (Art. 3 Abs. 2 Buchst. c VO (EWG, Euratom) Nr. 1182/71). -/
def mindestEinreichungsfristJahreArt5Abs4e : Nat := 1

/-- Berechnet das exakte Mindest-Fristende nach Art. 5 Abs. 4 Buchst. e i. V. m. Art. 3 Abs. 2
    Buchst. c und **Art. 3 Abs. 4 VO (EWG, Euratom) Nr. 1182/71** (1 Kalenderjahr ab
    `beschwerdeBeimUnternehmerDatum` unter exakter Schaltjahresbehandlung sowie unionsweit
    einheitlicher Wochenendverschiebung von Samstag/Sonntag auf den folgenden Montag: z. B.
    Beschwerde am `1. 3. 2023` → Fristende Freitag, `1. 3. 2024`; Beschwerde am `1. 3. 2024` →
    Samstag `1. 3. 2025` verschoben auf Montag, `3. 3. 2025`, Ablehnung frühestens ab `4. 3. 2025`).
    *Modellgrenze:* Gesetzliche **Feiertage** nach Art. 3 Abs. 4 VO 1182/71 sind
    mitgliedstaatsspezifisch und liegen außerhalb des einheitlichen EU-Modells, während das
    Wochenendende (Samstag/Sonntag → Montag) unionsweit einheitlich geregelt ist. -/
def mindestFristEndeArt5Abs4e (beschwerdeBeimUnternehmerDatum : DatumZahl) : DatumZahl :=
  verschiebeWochenendeAufMontag
    (addiereJahreDatum beschwerdeBeimUnternehmerDatum mindestEinreichungsfristJahreArt5Abs4e)

/-- Die sechs abschließenden fakultativen Ablehnungsgründe nach Art. 5 Abs. 4 Buchst. a–f. -/
inductive AblehnungsGrundArt5Abs4 where
  /-- Buchst. a: Fehlender vorheriger Kontaktversuch beim Unternehmer (ab 20. 9. 2028 gesperrt,
      wenn der Unternehmer unverhältnismäßige Form- oder Inhaltsvorschriften aufstellt!). -/
  | keinVorherigerKontaktversuch (unverhaeltnismaessigeKontaktRegeln : Option Bool)
  /-- Buchst. b: Streitigkeit ist mutwillig oder schikanös. -/
  | mutwilligOderSchikanoes (bewertung : Option Bool)
  /-- Buchst. c: Bereits von anderer AS-Stelle oder Gericht behandelt oder anhängig. -/
  | anderweitigBehandeltOderAnhaengig
  /-- Buchst. d i. V. m. Abs. 5: Streitwert unter/über im Voraus festgelegtem Schwellenbetrag,
      sofern dieser den Verbraucherzugang nicht erheblich beeinträchtigt. -/
  | streitwertAusserhalbSchwelle (schwelleBeeintraechtigtZugangErheblich : Option Bool)
  /-- Buchst. e: Einreichung nach Ablauf einer im Voraus festgelegten Frist von *mindestens*
      einem Kalenderjahr ab Beschwerde beim Unternehmer (`Art. 3 Abs. 2 Buchst. c VO 1182/71`):
      * `beschwerdeBeimUnternehmerDatum` (`JJJJMMTT`): Einreichung beim Unternehmer;
      * `festgelegtesFristEndeDatum` (`JJJJMMTT`): konkretes Fristende nach den Verfahrensregeln
        (unzulässig, falls `< mindestFristEndeArt5Abs4e beschwerdeBeimUnternehmerDatum`, z. B. eine
        starre 365-Tage-Frist im Schaltjahr);
      * `einreichungBeiAsStelleDatum` (`JJJJMMTT`): Einreichung bei der AS-Stelle. -/
  | fristAbgelaufen
      (beschwerdeBeimUnternehmerDatum : DatumZahl)
      (festgelegtesFristEndeDatum : DatumZahl)
      (einreichungBeiAsStelleDatum : DatumZahl)
  /-- Buchst. f: Ernsthafte Beeinträchtigung des effektiven Betriebs der AS-Stelle. -/
  | ernsthafteBetriebsbeeintraechtigung (bewertung : Option Bool)
  /-- Sonstiger nicht in Art. 5 Abs. 4 genannter Grund (unzulässig!). -/
  | keinArt5Abs4Grund
deriving DecidableEq, Repr

/-- **Art. 5 Abs. 4–5:** Darf die AS-Stelle die Bearbeitung der Beschwerde auf Grundlage des
    angegebenen Verfahrensregel-Grundes ablehnen (sofern der Mitgliedstaat die Regel gestattet hat
    und die Verfahrensregeln den Verbraucherzugang nach Abs. 4 UAbs. 3 nicht erheblich
    beeinträchtigen)? -/
def ablehnungZulaessigArt5Abs4 (stand : AdrRechtsstand)
    (msGestattetVerfahrensregel : Bool)
    (zugangErheblichBeeintraechtigt : Option Bool)
    (grund : AblehnungsGrundArt5Abs4) : Ergebnis :=
  if !msGestattetVerfahrensregel then
    .nein
  else
    let allgemeinOk := ergebnisNicht (vonOption zugangErheblichBeeintraechtigt)
    let grundOk : Ergebnis :=
      match grund with
      | .keinVorherigerKontaktversuch unverhaeltnismaessig =>
          match stand with
          | .erstfassung2013 => .ja
          | .modernisiert2025Ab20280920 => ergebnisNicht (vonOption unverhaeltnismaessig)
      | .mutwilligOderSchikanoes b => vonOption b
      | .anderweitigBehandeltOderAnhaengig => .ja
      | .streitwertAusserhalbSchwelle beeintraechtigt => ergebnisNicht (vonOption beeintraechtigt)
      | .fristAbgelaufen beschwerdeDatum festgelegtesFristEnde einreichungsDatum =>
          -- Art. 5 Abs. 4 Buchst. e i. V. m. Art. 3 Abs. 2 Buchst. c VO 1182/71:
          -- Die im Voraus festgelegte Frist darf das kalendergenaue 1-Jahres-Fristende nicht
          -- unterschreiten, und die Beschwerde darf erst nach Ablauf des Fristendes abgelehnt werden!
          vonBool
            (festgelegtesFristEnde ≥ mindestFristEndeArt5Abs4e beschwerdeDatum &&
             einreichungsDatum > festgelegtesFristEnde)
      | .ernsthafteBetriebsbeeintraechtigung b => vonOption b
      | .keinArt5Abs4Grund => .nein
    ergebnisUnd allgemeinOk grundOk

/-- Art. 5 Abs. 4 UAbs. 2: Wurde die begründete Ablehnungserklärung rechtzeitig innerhalb von
    3 Wochen (21 Kalendertagen) an beide Parteien übermittelt? -/
def ablehnungsErklaerungFristgerechtArt5Abs4 (tageBisUebermittlung : Nat)
    (anBeideParteienMitGruenden : Bool) : Bool :=
  anBeideParteienMitGruenden && tageBisUebermittlung ≤ ablehnungsBegruendungFristTageArt5Abs4

/-- Art. 5 Abs. 6: Besteht nach zulässiger Ablehnung durch eine AS-Stelle eine unionsrechtliche
    Pflicht des Mitgliedstaats, dem Verbraucher eine andere (Auffang-)AS-Stelle bereitzustellen?
    Nach Art. 5 Abs. 6 ausdrücklich `false`! -/
def auffangAsStellePflichtNachAblehnungArt5Abs6 (_ablehnungNachArt5Abs4 : Bool) : Bool :=
  false

/-- **Art. 5 Abs. 2 Buchst. d–e n. F. (`02013L0011-20280920`):** Anforderungen bei Einsatz
    automatisierter Mittel im AS-Entscheidungsprozess ab 20. 9. 2028. -/
structure AutomatisierungAnfrageArt5Abs2 where
  automatisierteMittelImEntscheidungsprozess : Bool
  vorabKlarVerstaendlichInformiert : Bool
  rechtAufUeberpruefungDurchNatuerlichePersonArt6Abs1 : Bool
  parteienUeberUeberpruefungsrechtInformiert : Bool
deriving DecidableEq, Repr

/-- Prüft die Konformität des Einsatzes automatisierter Mittel nach Art. 5 Abs. 2 Buchst. d–e n. F. -/
def automatisierungKonformArt5Abs2 (a : AutomatisierungAnfrageArt5Abs2) : Bool :=
  !a.automatisierteMittelImEntscheidungsprozess ||
    (a.vorabKlarVerstaendlichInformiert &&
     a.rechtAufUeberpruefungDurchNatuerlichePersonArt6Abs1 &&
     a.parteienUeberUeberpruefungsrechtInformiert)

/-- **Art. 5 Abs. 2 Buchst. f n. F. (`02013L0011-20280920`):** Zulässigkeit der Fallbündelung. -/
def fallbuendelungKonformArt5Abs2f (verbraucherInformiert : Bool)
    (fachwissenArt6Abs1aVorhanden : Bool)
    (zusaetzlicheNationaleBedingungenErfuellt : Option Bool) : Ergebnis :=
  if !verbraucherInformiert || !fachwissenArt6Abs1aVorhanden then .nein
  else vonOption zusaetzlicheNationaleBedingungenErfuellt

/-! ## Qualitätsanforderungen: Fachwissen, Effektivität, Fairness, Handlungsfreiheit, Rechtmäßigkeit, Verjährung (Art. 6–12) -/

/-- Mindestamtszeit und Nachbeschäftigungs-Karenzzeit bei Einzelunternehmer-AS-Stellen
    (Art. 6 Abs. 3 Buchst. b–c): jeweils **3 Jahre**. -/
def einzelunternehmerStelleMindestJahreArt6Abs3 : Nat := 3

/-- Sachverhalt zur Prüfung der besonderen Unabhängigkeitsanforderungen für von einem einzelnen
    Unternehmer beschäftigte/vergütete AS-Stellen (Art. 6 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. a). -/
structure EinzelunternehmerStelleAnfrageArt6Abs3 where
  paritaetischesKollegialgremiumTransparentErnannt : Bool
  amtszeitJahre : Nat
  karenzzeitNachAmtszeitJahre : Nat
  getrennterAusreichenderHaushaltUndKeineHierarchie : Bool
  /-- Neu ab 20. 9. 2028 (Art. 6 Abs. 3 Buchst. aa): Datenzugang strikt auf unmittelbar
      fallbezogene, eigens bereitgestellte Daten begrenzt. -/
  fallbezogeneDatentrennungArt6Abs3aa : Bool
deriving DecidableEq, Repr

/-- **Art. 6 Abs. 3:** Erfüllt eine Einzelunternehmer-AS-Stelle die spezifischen Unabhängigkeits-
    und (ab 20. 9. 2028) Datentrennungsanforderungen? -/
def einzelunternehmerStelleKonformArt6Abs3 (stand : AdrRechtsstand)
    (a : EinzelunternehmerStelleAnfrageArt6Abs3) : Bool :=
  a.paritaetischesKollegialgremiumTransparentErnannt &&
  a.amtszeitJahre ≥ einzelunternehmerStelleMindestJahreArt6Abs3 &&
  a.karenzzeitNachAmtszeitJahre ≥ einzelunternehmerStelleMindestJahreArt6Abs3 &&
  a.getrennterAusreichenderHaushaltUndKeineHierarchie &&
  (match stand with
   | .erstfassung2013 => true
   | .modernisiert2025Ab20280920 => a.fallbezogeneDatentrennungArt6Abs3aa)

/-- **Art. 6 Abs. 1 Buchst. a & Abs. 6:** Prüft Fachwissen (inkl. IPR-Verständnis bei
    grenzübergreifenden Streitigkeiten ab 20. 9. 2028) und Schulungspflicht (ab 20. 9. 2028
    zwingend statt bloßer Ermutigung). -/
def fachwissenUndSchulungKonformArt6 (stand : AdrRechtsstand)
    (allgemeinesRechtsUndAdrWissen : Bool)
    (grenzuebergreifendeStreitigkeit : Bool)
    (allgemeinesIprVerstaendnis : Bool)
    (erforderlicheSchulungenBereitgestellt : Bool) : Bool :=
  allgemeinesRechtsUndAdrWissen &&
  (match stand with
   | .erstfassung2013 => true
   | .modernisiert2025Ab20280920 =>
       erforderlicheSchulungenBereitgestellt &&
       (!grenzuebergreifendeStreitigkeit || allgemeinesIprVerstaendnis))

/-- Regel-Verfahrensdauer nach Art. 8 Buchst. e Satz 1: **90 Kalendertage** ab Eingang der
    vollständigen Beschwerdeakte. -/
def ergebnisFristKalendertageArt8e : Nat := 90

/-- Sachverhalt zur Effektivitätsprüfung nach Art. 8 Buchst. a–e. -/
structure EffektivitaetsAnfrageArt8 where
  onlineUndOfflineLeichtZugaenglich : Bool
  zugangOhneAnwaltszwangMitBeratungsrecht : Bool
  /-- Art. 8 Buchst. c: Kostenlos (`some true`) oder Schutzgebühr (`some true`); unklar (`none`);
      höher als Schutzgebühr (`some false`). -/
  kostenlosOderSchutzgebuehr : Option Bool
  benachrichtigungBeiVollstaendigerAkte : Bool
  kalendertageAbVollstaendigerAkte : Nat
  /-- Art. 8 Buchst. e Satz 2: Handelt es sich um eine hoch komplexe Streitigkeit (unbestimmter
      Rechtsbegriff → `Option Bool`)? -/
  hochKomplexeStreitigkeit : Option Bool
  /-- Art. 8 Buchst. e Satz 2: Hat die mit der Beilegung betraute AS-Stelle eine
      Ermessensentscheidung über die Verlängerung wegen hoher Komplexität getroffen? -/
  ermessensEntscheidungAsStelle : Bool
  /-- Art. 8 Buchst. e Satz 3: Wurden die Parteien von **jeder** Verlängerung dieser Frist UND
      von der zu erwartenden Zeitspanne bis zur Beilegung der Streitigkeit unterrichtet? -/
  parteienUeberJedeVerlaengerungUndErwarteteDauerUnterrichtet : Bool
  /-- Art. 8 Buchst. e Satz 2–3: Konkret von der AS-Stelle im Einzelfall festgelegtes und den
      Parteien mitgeteiltes verlängertes Fristziel in Kalendertagen ab Eingang der vollständigen
      Beschwerdeakte (bei fehlender Verlängerung regulär `90` Tage). -/
  gewaehrteVerlaengerteFristTage : Nat := ergebnisFristKalendertageArt8e
deriving DecidableEq, Repr

/-- **Art. 8 Buchst. e:** Prüft die Voraussetzungen der 90-Kalendertage-Frist ab Eingang der
    vollständigen Beschwerdeakte:
    * `≤ 90` Kalendertage: `.ja`.
    * `> 90` Kalendertage: nur zulässig, wenn kumulativ
      (1) eine Ermessensentscheidung der AS-Stelle vorliegt,
      (2) die Parteien von **jeder** Verlängerung und der zu erwartenden Zeitspanne bis zur
          Beilegung unterrichtet wurden,
      (3) das konkret gewährte und mitgeteilte Verlängerungsziel `gewaehrteVerlaengerteFristTage ≥ 90`
          beträgt UND `kalendertageAbVollstaendigerAkte ≤ gewaehrteVerlaengerteFristTage` gilt
          (bei Überschreitung des konkret gewährten Fristziels zwingend `.nein`!), UND
      (4) eine hoch komplexe Streitigkeit vorliegt (`some true` → `.ja`, `some false` → `.nein`,
          `none` → `.offen`).
    * **Eingrenzung:** Art. 8 Buchst. e enthält keine gesetzlich bezifferte Höchstdauer *für das
      im Einzelfall gewährte Fristziel*; die Überschreitung des konkret gesetzten Ziels ist jedoch
      stets verspätet (`.nein`), und bei nationaler Pflichtmediation greift zudem die eigenständige
      Grenze aus EuGH *Menini* (C-75/16: keine erhebliche Verzögerung nach Art. 47 GRCh). -/
def ergebnisFristgerechtArt8e (kalendertageAbVollstaendigerAkte : Nat)
    (hochKomplexeStreitigkeit : Option Bool)
    (ermessensEntscheidungAsStelle : Bool)
    (parteienUeberJedeVerlaengerungUndErwarteteDauerUnterrichtet : Bool)
    (gewaehrteVerlaengerteFristTage : Nat) : Ergebnis :=
  if kalendertageAbVollstaendigerAkte ≤ ergebnisFristKalendertageArt8e then
    .ja
  else if !ermessensEntscheidungAsStelle ||
          !parteienUeberJedeVerlaengerungUndErwarteteDauerUnterrichtet ||
          gewaehrteVerlaengerteFristTage < ergebnisFristKalendertageArt8e ||
          kalendertageAbVollstaendigerAkte > gewaehrteVerlaengerteFristTage then
    .nein
  else
    vonOption hochKomplexeStreitigkeit

/-- **Art. 8 Buchst. a–e insgesamt:** Erfüllt das AS-Verfahren sämtliche Effektivitätsanforderungen? -/
def effektivitaetKonformArt8 (a : EffektivitaetsAnfrageArt8) : Ergebnis :=
  if !a.onlineUndOfflineLeichtZugaenglich ||
     !a.zugangOhneAnwaltszwangMitBeratungsrecht ||
     !a.benachrichtigungBeiVollstaendigerAkte then
    .nein
  else
    ergebnisUnd (vonOption a.kostenlosOderSchutzgebuehr)
      (ergebnisFristgerechtArt8e a.kalendertageAbVollstaendigerAkte
        a.hochKomplexeStreitigkeit a.ermessensEntscheidungAsStelle
        a.parteienUeberJedeVerlaengerungUndErwarteteDauerUnterrichtet
        a.gewaehrteVerlaengerteFristTage)

/-- Verfahrensziel eines AS-Verfahrens (Art. 2 Abs. 1, Art. 9–11). -/
inductive VerfahrensZielAdr where
  /-- AS-Stelle erlegt eine für den Verbraucher verbindliche Lösung auf (Art. 10 Abs. 2, Art. 11). -/
  | auferlegteLoesung
  /-- AS-Stelle schlägt eine Lösung vor (Art. 9 Abs. 2; beachte Art. 9 Abs. 3 für mögliche
      einseitige Bindung des Unternehmers nach nationalem Recht!). -/
  | vorgeschlageneLoesung
  /-- AS-Stelle bringt Parteien zu einer gütlichen Einigung zusammen (Art. 9 Abs. 2 Buchst. d). -/
  | guetlicheEinigung
deriving DecidableEq, Repr

/-- Rechtsfolge einer AS-Vereinbarung nach **Art. 10 Abs. 1** für den Verbraucher. -/
inductive WirkungVereinbarungArt10Abs1 where
  /-- Art. 10 Abs. 1 greift: eine vor Streitentstehung getroffene Vereinbarung, die dem
      Verbraucher das Recht zur Anrufung der Gerichte entzieht, ist für ihn zwingend unverbindlich. -/
  | fuerVerbraucherUnverbindlich
  /-- Die spezielle Unverbindlichkeitsregel des Art. 10 Abs. 1 greift nicht; die tatsächliche
      Wirksamkeit richtet sich nach dem übrigen nationalen und Unionsrecht (z. B. Klausel-RL). -/
  | art10Abs1SperreGreiftNicht
deriving DecidableEq, Repr

/-- **Art. 10 Abs. 1 (Handlungsfreiheit — vorgängige Schieds- oder AS-Klausel):**
    Prüft, ob die spezielle Unverbindlichkeitsregel des Art. 10 Abs. 1 eingreift:
    * Bei kumulativem Vorliegen von (1) Vereinbarung *vor* Entstehung der Streitigkeit UND
      (2) Entzug des Rechts zur Anrufung der Gerichte → `.fuerVerbraucherUnverbindlich`.
    * In allen übrigen Fällen trägt Art. 10 Abs. 1 allein die Aussage
      `.art10Abs1SperreGreiftNicht` (keine Aussage über die sonstige Verbindlichkeit!). -/
def pruefeVereinbarungArt10Abs1
    (vorStreitentstehungGetroffen : Bool)
    (entziehtGerichtszugang : Bool) : WirkungVereinbarungArt10Abs1 :=
  if vorStreitentstehungGetroffen && entziehtGerichtszugang then
    .fuerVerbraucherUnverbindlich
  else
    .art10Abs1SperreGreiftNicht

/-- **Art. 10 Abs. 2 (Verbindlichkeit auferlegter Lösungen):**
    Kann eine von der AS-Stelle auferlegte Lösung die betreffende Partei binden?
    * Die **vorherige Information** über den verbindlichen Charakter der Lösung ist gemäß Satz 1
      stets für **beide** Parteien zwingend erforderlich (Satz 2 dispensiert bei gesetzlicher
      Unternehmerbindung allein von der *ausdrücklichen Zustimmung* des Unternehmers, nicht von
      der vorherigen Information!).
    * Für den **Verbraucher** (`istVerbraucher = true`): vorherige Information UND ausdrückliche
      Zustimmung.
    * Für den **Unternehmer** (`istVerbraucher = false`): vorherige Information UND (ausdrückliche
      Zustimmung ODER gesetzliche Verbindlichkeit nach nationalem Recht gemäß Satz 2). -/
def auferlegteLoesungBindendArt10Abs2 (istVerbraucher : Bool)
    (vorherUeberVerbindlichkeitInformiert : Bool)
    (ausdruecklichAkzeptiert : Bool)
    (nationalesRechtBindendFuerUnternehmer : Bool) : Bool :=
  vorherUeberVerbindlichkeitInformiert &&
    (if istVerbraucher then
       ausdruecklichAkzeptiert
     else
       ausdruecklichAkzeptiert || nationalesRechtBindendFuerUnternehmer)

/-- Kollisionsrechtliche Konstellation nach Art. 11 Abs. 1 Buchst. a–c. -/
inductive RechtskollisionsLageArt11 where
  /-- Buchst. a: Kein Kollisionsfall (Verbraucher und Unternehmer gewöhnlicher Aufenthalt im selben MS). -/
  | keineRechtskollision
  /-- Buchst. b: Rechtskollision, bei der das Vertragsstatut nach Art. 6 Abs. 1–2 Rom-I-VO bestimmt wird. -/
  | romIArt6Abs1Und2
  /-- Buchst. c: Rechtskollision, bei der das Vertragsstatut nach Art. 5 Abs. 1–3 Übereinkommen
      von Rom 1980 bestimmt wird (insbesondere Dänemark / Altverträge). -/
  | romUebereinkommen1980Art5
  /-- Rechtskollision *außerhalb* von Art. 6 Abs. 1–2 Rom-I-VO und Art. 5 Rom-Übereinkommen
      (z. B. Ausnahmekatalog des Art. 6 Abs. 4 Rom-I-VO wie reine Auslandsdienstleistung oder
      isolierter Beförderungsvertrag!). -/
  | kollisionAusserhalbArt6RomI
deriving DecidableEq, Repr

/-- **Art. 11 Abs. 1 (Rechtmäßigkeit — Mindestschutz durch zwingendes Verbraucherrecht):**
    Verlangt Art. 11 Abs. 1, dass das Ergebnis des AS-Verfahrens dem Verbraucher nicht den Schutz
    zwingender Bestimmungen seines Aufenthaltsstaates entzieht?
    * Nur bei `.auferlegteLoesung` und den Lagen `a`, `b` oder `c` greift die Schutzschranke (`true`).
    * Bei `.vorgeschlageneLoesung` oder `.guetlicheEinigung` greift Art. 11 **nicht** (`false` —
      Art. 9 Abs. 2 Buchst. b Ziff. iii warnt gerade vor Abweichungen von Rechtsvorschriften!).
    * Auch bei `.kollisionAusserhalbArt6RomI` (z. B. Art. 6 Abs. 4 Rom-I-VO) greift Art. 11 Abs. 1
      Buchst. b dem Wortlaut nach **nicht** (`false`). -/
def zwingenderVerbraucherschutzGrenzeArt11 (ziel : VerfahrensZielAdr)
    (lage : RechtskollisionsLageArt11) : Bool :=
  match ziel, lage with
  | .auferlegteLoesung, .keineRechtskollision
  | .auferlegteLoesung, .romIArt6Abs1Und2
  | .auferlegteLoesung, .romUebereinkommen1980Art5 => true
  | _, _ => false

/-- Konkrete Bindungswirkung des Ergebnisses eines AS-Verfahrens für **Art. 12 Abs. 1**
    (unter Berücksichtigung des **Art. 9 Abs. 3**, wonach auch bei einer vorgeschlagenen Lösung
    nach nationalem Recht Bindungswirkung für den Unternehmer eintreten kann). -/
inductive ErgebnisBindungAdr where
  /-- Das konkrete Verfahrensergebnis ist für beide Parteien unverbindlich. -/
  | nichtVerbindlich
  /-- Einseitige Bindung für den Unternehmer nach nationalem Recht i. S. d. Art. 9 Abs. 3 (sobald
      der Verbraucher die vorgeschlagene Lösung akzeptiert); für den Verbraucher unverbindlich. -/
  | nurFuerUnternehmerVerbindlichArt9Abs3
  /-- Das konkrete Verfahrensergebnis ist für beide Parteien verbindlich (z. B. Art. 10 Abs. 2). -/
  | fuerBeideParteienVerbindlich
deriving DecidableEq, Repr

/-- Ist das konkrete Verfahrensergebnis für die jeweilige Partei (`istVerbraucher`) verbindlich? -/
def istErgebnisVerbindlichFuerPartei (bindung : ErgebnisBindungAdr) (istVerbraucher : Bool) : Bool :=
  match bindung with
  | .nichtVerbindlich => false
  | .nurFuerUnternehmerVerbindlichArt9Abs3 => !istVerbraucher
  | .fuerBeideParteienVerbindlich => true

/-- Verhältnis von Verjährungsbestimmungen internationaler Übereinkommen der Mitgliedstaaten zum
    Verjährungsschutz nach Art. 12 Abs. 1 (**Art. 12 Abs. 2 RL 2013/11/EU**).
    Art. 12 Abs. 2 lässt Verjährungsbestimmungen internationaler Übereinkommen unberührt; er
    schließt Art. 12 Abs. 1 daher nur aus, wenn das Übereinkommen selbst eine Hemmung oder
    Unterbrechung ausschließt (z. B. Art. 35 Montrealer Übereinkommen), nicht hingegen, wenn das
    Übereinkommen für die Hemmung auf das nationale Recht des angerufenen Gerichts verweist
    (z. B. Art. 32 Abs. 3 CMR, *lex fori*). -/
inductive UebereinkommenVerjaehrungArt12Abs2 where
  | keinEinschlaegigesUebereinkommen
  | uebereinkommenSchliesstHemmungAus -- z. B. Art. 35 Montrealer Übereinkommen
  | uebereinkommenVerweistAufNationalesRecht -- z. B. Art. 32 Abs. 3 CMR (lex fori)
deriving DecidableEq, Repr

/-- **Art. 12 Abs. 1–2 (Auswirkung von AS-Verfahren auf Verjährungsfristen):**
    Schützt Art. 12 Abs. 1 die betreffende Partei vor dem Ablauf von Verjährungsfristen während des
    AS-Verfahrens?
    * Maßgeblich ist die **Bindungswirkung des konkreten Verfahrensergebnisses** für die jeweilige
      Partei (nicht pauschal das allgemeine Verfahrensziel, da nach Art. 9 Abs. 3 selbst bei einer
      vorgeschlagenen Lösung Bindungswirkung für den Unternehmer gelten kann!).
    * Nach Art. 12 Abs. 2 schaltet nur `.uebereinkommenSchliesstHemmungAus` (z. B. Art. 35
      Montrealer Übereinkommen) den Schutz nach Abs. 1 aus (`false`); sowohl
      `.keinEinschlaegigesUebereinkommen` als auch `.uebereinkommenVerweistAufNationalesRecht`
      (z. B. Art. 32 Abs. 3 CMR, *lex fori*) erhalten den Schutz nach Art. 12 Abs. 1. -/
def verjaehrungsschutzArt12 (bindung : ErgebnisBindungAdr) (istVerbraucher : Bool)
    (uebereinkommen : UebereinkommenVerjaehrungArt12Abs2) : Bool :=
  match uebereinkommen with
  | .uebereinkommenSchliesstHemmungAus => false
  | .keinEinschlaegigesUebereinkommen
  | .uebereinkommenVerweistAufNationalesRecht =>
      !istErgebnisVerbindlichFuerPartei bindung istVerbraucher

/-! ## EuGH *Menini und Rampanelli* (Rs. C-75/16, 14. 6. 2017, ECLI:EU:C:2017:457) -/

/-- Ausgestaltungsmerkmale eines nationalen vorgerichtlichen Pflicht-ADR- bzw. Mediationsverfahrens
    (Art. 1 Satz 2 RL 2013/11/EU i. V. m. Art. 47 GRCh und EuGH, Urt. v. 14. 6. 2017, C-75/16,
    *Menini und Rampanelli*, ECLI:EU:C:2017:457, Rn. 61–71). -/
structure PflichtAdrAusgestaltungMenini where
  /-- Das Ergebnis des Pflichtverfahrens ist für den Verbraucher nicht verbindlich. -/
  ergebnisNichtVerbindlich : Bool
  /-- Das Verfahren verursacht keine erhebliche Verzögerung (eigenständige Art.-47-GRCh-Grenze
      auch gegenüber der unbezifferten Verlängerungsbefugnis in Art. 8 Buchst. e!). -/
  keineErheblicheVerzoegerung : Bool
  /-- Verjährungsfristen werden während des Pflichtverfahrens gehemmt (Art. 12). -/
  verjaehrungGehemmt : Bool
  /-- Das Verfahren ist kostenlos oder nur mit sehr geringen Kosten verbunden (Art. 8 Buchst. c). -/
  kostenlosOderSehrGeringeKosten : Bool
  /-- Elektronischer Zugang ist nicht der einzige Zugangsweg (Art. 8 Buchst. a). -/
  nichtNurElektronischZugaenglich : Bool
  /-- Einstweiliger Rechtsschutz in dringenden Fällen bleibt jederzeit möglich. -/
  einstweiligerRechtsschutzMoeglich : Bool
  /-- Kein Anwaltszwang für Verbraucher (Art. 8 Buchst. b; ausdrückliches Verbot in C-75/16!). -/
  keinAnwaltszwang : Bool
  /-- Art. 9 Abs. 2 Buchst. a; EuGH C-75/16 Rn. 70: Verbraucher darf das Verfahren (auch nach
      einer etwaigen Pflichtteilnahme an einem ersten Treffen) jederzeit frei abbrechen, ohne einen
      wichtigen Grund nachweisen oder Nachteile befürchten zu müssen. -/
  freierAbbruchOhneWichtigenGrund : Bool
  /-- EuGH C-75/16 Rn. 70: Pflicht zur Teilnahme an einem ersten Informationstreffen ist allein
      unschädlich, *sofern* `freierAbbruchOhneWichtigenGrund = true` (und alle übrigen Kriterien
      erfüllt sind). -/
  pflichtTeilnahmeErstesTreffen : Bool := false
deriving DecidableEq, Repr

/-- **EuGH *Menini und Rampanelli* (C-75/16):** Ist die nationale Pflicht zur vorgerichtlichen
    Durchführung eines ADR- oder Mediationsverfahrens als Zulässigkeitsvoraussetzung einer Klage mit
    Art. 1 Satz 2, Art. 8 Buchst. b, Art. 9 Abs. 2 Buchst. a RL 2013/11/EU und Art. 47 GRCh
    vereinbar? Eine Pflicht zur Teilnahme am ersten Treffen (Rn. 70) ist unionsrechtskonform,
    sofern der Verbraucher das Verfahren danach frei ohne wichtigen Grund abbrechen kann und alle
    übrigen sieben Kriterien gewahrt sind. -/
def pflichtAdrUnionsrechtskonformMenini (m : PflichtAdrAusgestaltungMenini) : Bool :=
  m.ergebnisNichtVerbindlich &&
  m.keineErheblicheVerzoegerung &&
  m.verjaehrungGehemmt &&
  m.kostenlosOderSehrGeringeKosten &&
  m.nichtNurElektronischZugaenglich &&
  m.einstweiligerRechtsschutzMoeglich &&
  m.keinAnwaltszwang &&
  m.freierAbbruchOhneWichtigenGrund

/-! ## Maschinell bewiesene Sätze, Grenzfälle und Struktureigenschaften (Art. 1–12) -/

/-- **Reformvergleich Art. 2 Abs. 1 (2013 vs. 2025), Drittland-Zugang (Art. 5 Abs. 1a) & vorvertragliche Lücke:**
    1. **Saubere Trennung von Geltungsbereich (Art. 2 / Art. 4 Abs. 1 Buchst. fa) und Zugang
       (Art. 5 Abs. 1a UAbs. 1–3):** Ein auf EU-Verbraucher ausgerichteter Drittlandunternehmer
       fällt ab `20. 9. 2028` bei erfüllten übrigen Merkmalen bereits **ohne** gemeinsames Ersuchen
       in den materiellen Geltungsbereich (`imGeltungsbereichArt2 = .ja`), während die Vorlage an
       eine AS-Stelle nach Art. 5 Abs. 1a ohne gemeinsames Ersuchen, bei Nichterfüllung nationaler
       UAbs.-2-Bedingungen oder bei Verstoß gegen die zwingende Verbraucherschutzgrenze des UAbs. 3
       scheitert (`zugangDrittlandStreitigkeitArt5Abs1a = .nein`).
    2. Digitale Dienste gegen personenbezogene Daten sowie vorvertragliche Pflichten *mit*
       Vertragsschluss liegen unter `2013` außerhalb (`.nein`), ab `20. 9. 2028` innerhalb (`.ja`).
    3. Eine **vorvertragliche Streitigkeit ohne Vertragsschluss** bleibt unter **beiden**
       Rechtsständen außerhalb des unionsrechtlichen Mindestgeltungsbereichs (`.nein`).
    4. Datenverarbeitung im Ausnahmefall des Art. 3 Abs. 1a VRRL bleibt ausgeschlossen (`.nein`). -/
theorem art2_geltungsbereich_reform_2025_und_vorvertragliche_luecke :
    let basis : GeltungsAnfrageArt2 :=
      { istVerbraucher := some true
      , istUnternehmer := true
      , streitigkeitsTyp := .inlaendisch
      , gegenleistung := .entgelt
      , phase := .vertraglich
      , ausschluss := .keiner
      , gelisteteAsStelle := true }
    let drittland : GeltungsAnfrageArt2 :=
      { basis with streitigkeitsTyp := .drittlandunternehmerMitAusrichtung }
    let zugangMitErsuchen : ZugangDrittlandAnfrageArt5Abs1a :=
      { geltungsAnfrage := drittland
      , gemeinsamesErsuchen := true }
    let zugangOhneErsuchen : ZugangDrittlandAnfrageArt5Abs1a :=
      { geltungsAnfrage := drittland
      , gemeinsamesErsuchen := false }
    let zugangNationaleBedingungFehlt : ZugangDrittlandAnfrageArt5Abs1a :=
      { geltungsAnfrage := drittland
      , gemeinsamesErsuchen := true
      , msVerlangtRechtswahlUndVerfahrensregeln := true
      , rechtswahlUndVerfahrensregelnErfuellt := false }
    let zugangUabs3Schutzentzug : ZugangDrittlandAnfrageArt5Abs1a :=
      { geltungsAnfrage := drittland
      , gemeinsamesErsuchen := true
      , msVerlangtRechtswahlUndVerfahrensregeln := true
      , rechtswahlUndVerfahrensregelnErfuellt := true
      , zwingenderVerbraucherschutzAufenthaltsstaatGewahrt := some false }
    let datenDigital : GeltungsAnfrageArt2 :=
      { basis with gegenleistung := .personenbezogeneDatenDigitalNichtKoerperlich }
    let datenAusnahmeVrrl : GeltungsAnfrageArt2 :=
      { basis with gegenleistung := .personenbezogeneDatenAusnahmeArt3Abs1aVRRL }
    let vorvertragMitAbschluss : GeltungsAnfrageArt2 :=
      { basis with phase := .vorvertraglichMitVertragsschluss }
    let vorvertragOhneAbschluss : GeltungsAnfrageArt2 :=
      { basis with phase := .vorvertraglichOhneVertragsschluss }
    let dualPurposeOffen : GeltungsAnfrageArt2 :=
      { basis with istVerbraucher := none }
    -- Standardfall gilt unter beiden Rechtsständen:
    imGeltungsbereichArt2 .erstfassung2013 basis = .ja ∧
    imGeltungsbereichArt2 .modernisiert2025Ab20280920 basis = .ja ∧
    -- Drittlandunternehmer: materieller Geltungsbereich (Art. 2 / Art. 4(1)(fa)) vs. Zugang (Art. 5(1a)):
    imGeltungsbereichArt2 .erstfassung2013 drittland = .nein ∧
    imGeltungsbereichArt2 .modernisiert2025Ab20280920 drittland = .ja ∧
    zugangDrittlandStreitigkeitArt5Abs1a .erstfassung2013 zugangMitErsuchen = .nein ∧
    zugangDrittlandStreitigkeitArt5Abs1a .modernisiert2025Ab20280920 zugangOhneErsuchen = .nein ∧
    zugangDrittlandStreitigkeitArt5Abs1a .modernisiert2025Ab20280920 zugangMitErsuchen = .ja ∧
    zugangDrittlandStreitigkeitArt5Abs1a .modernisiert2025Ab20280920 zugangNationaleBedingungFehlt = .nein ∧
    zugangDrittlandStreitigkeitArt5Abs1a .modernisiert2025Ab20280920 zugangUabs3Schutzentzug = .nein ∧
    -- Weitere Erweiterungen der Reform 2025:
    imGeltungsbereichArt2 .erstfassung2013 datenDigital = .nein ∧
    imGeltungsbereichArt2 .modernisiert2025Ab20280920 datenDigital = .ja ∧
    imGeltungsbereichArt2 .modernisiert2025Ab20280920 datenAusnahmeVrrl = .nein ∧
    imGeltungsbereichArt2 .erstfassung2013 vorvertragMitAbschluss = .nein ∧
    imGeltungsbereichArt2 .modernisiert2025Ab20280920 vorvertragMitAbschluss = .ja ∧
    -- Vorvertragliche Streitigkeit OHNE Vertragsschluss bleibt auch 2028 draußen:
    imGeltungsbereichArt2 .erstfassung2013 vorvertragOhneAbschluss = .nein ∧
    imGeltungsbereichArt2 .modernisiert2025Ab20280920 vorvertragOhneAbschluss = .nein ∧
    -- Ehrliches `.offen` bei ungeklärter Dual-Purpose-Verbrauchereigenschaft (ErwG 18):
    imGeltungsbereichArt2 .modernisiert2025Ab20280920 dualPurposeOffen = .offen := by
  decide

/-- **Art. 2 Abs. 2 Ausschlüsse & Art. 3 Abs. 1 vs. DSA Art. 21 (Lesartendivergenz):**
    * B2B-Streitigkeiten, vom Unternehmer eingeleitete Verfahren und Gesundheitsdienstleistungen
      sind ausgeschlossen; zugelassene Einzelunternehmer-Stellen mit Art. 6 Abs. 3 fallen unter die
      Gegenausnahme.
    * Bei Plattform-Inhaltsmoderation divergieren die ErwG-11-Lesart (`.dsaArt21`) und die
      strenge Art.-3-Abs.-1-Wortlautlesart (`.verbraucherAdrRL2013_11`). -/
theorem art2_abs2_ausschluesse_und_art3_dsa_lesarten :
    ausgeschlossenArt2Abs2 .einzelunternehmerStelleZugelassenUndArt6Abs3 = false ∧
    ausgeschlossenArt2Abs2 .einzelunternehmerStelleNichtZugelassen = true ∧
    ausgeschlossenArt2Abs2 .b2bStreitigkeit = true ∧
    ausgeschlossenArt2Abs2 .unternehmerGegenVerbraucher = true ∧
    ausgeschlossenArt2Abs2 .gesundheitsdienstleistung = true ∧
    kollisionsVorrangDsaArt21 .erwg11DsaArt21VorrangLexSpecialis true = .dsaArt21 ∧
    kollisionsVorrangDsaArt21 .wortlautArt3Abs1OhneAusnahme true = .verbraucherAdrRL2013_11 ∧
    kollisionsVorrangDsaArt21 .erwg11DsaArt21VorrangLexSpecialis false = .verbraucherAdrRL2013_11 := by
  decide

/-- **Art. 5 Abs. 4–6 (Ablehnungsgründe, exakte Kalenderfrist VO 1182/71 inkl. Wochenendregel, Reform 2025 & keine Auffangpflicht):**
    * **Kalendergenaue 1-Jahres-Mindestfrist (Buchst. e i. V. m. Art. 3 Abs. 2 Buchst. c und Abs. 4
      VO 1182/71):**
      - Beschwerde am `1. 3. 2023` (`20230301`) → Fristende im Schaltjahr Freitag, `1. 3. 2024`
        (`20240301`); eine starre 365-Tage-Frist (Ende `29. 2. 2024`) unterschreitet das Mindestjahr
        (`.nein`); Ablehnung am `1. 3. 2024` noch `.nein`, erst ab `2. 3. 2024` `.ja`.
      - Beschwerde am `29. 2. 2024` (`20240229`) → Fristende Freitag, `28. 2. 2025` (`20250228`).
      - **Wochenendverschiebung (Art. 3 Abs. 4 VO 1182/71):** Beschwerde am `1. 3. 2024` (`20240301`)
        → Samstag `1. 3. 2025` verschiebt sich auf Montag, `3. 3. 2025` (`20250303`): Einreichung am
        `3. 3. 2025` noch nicht ablehnbar (`.nein`), erst ab `4. 3. 2025` (`.ja`). Zudem Monats-
        und Jahreswechselproben (`20250531` Sa → `20250602` Mo; `20231231` So → `20240101` Mo).
    * **3-Wochen-Begründungsfrist (Abs. 4 UAbs. 2):** `21` Tage fristgerecht (`true`), `22` Tage
      verspätet (`false`).
    * **Reform 2025 Buchst. a:** Unverhältnismäßige Kontaktvorschriften des Unternehmers sperren die
      Ablehnung ab `20280920` (`.nein`), während die Erstfassung `2013` diese Schranke noch nicht
      kannte (`.ja`).
    * **Art. 5 Abs. 6:** Nach zulässiger Ablehnung besteht keine Pflicht zur Bereitstellung einer
      weiteren AS-Stelle (`false`). -/
theorem art5_ablehnungsgruende_und_beidseitige_kanten :
    -- Buchst. e i. V. m. Art. 3 Abs. 2 Buchst. c und Abs. 4 VO 1182/71 (Schaltjahr & Wochenende):
    mindestFristEndeArt5Abs4e 20230301 = 20240301 ∧
    mindestFristEndeArt5Abs4e 20240229 = 20250228 ∧
    mindestFristEndeArt5Abs4e 20240301 = 20250303 ∧
    -- Monats- und Jahreswechsel bei der Wochenendverschiebung (Sa/So → Mo):
    verschiebeWochenendeAufMontag 20250531 = 20250602 ∧
    verschiebeWochenendeAufMontag 20231231 = 20240101 ∧
    -- Unzulässige 365-Tage-Frist im Schaltjahr (Ende 29. 2. 2024 < 1. 3. 2024):
    ablehnungZulaessigArt5Abs4 .erstfassung2013 true (some false)
      (.fristAbgelaufen 20230301 20240229 20240301) = .nein ∧
    -- Zulässige 1-Jahres-Frist (Ende Fr 1. 3. 2024): am 1. 3. 2024 noch `.nein`, erst am 2. 3. 2024 `.ja`!
    ablehnungZulaessigArt5Abs4 .erstfassung2013 true (some false)
      (.fristAbgelaufen 20230301 20240301 20240301) = .nein ∧
    ablehnungZulaessigArt5Abs4 .erstfassung2013 true (some false)
      (.fristAbgelaufen 20230301 20240301 20240302) = .ja ∧
    -- Wochenendverschiebung (Sa 1. 3. 2025 → Mo 3. 3. 2025): Einreichung am 3. 3. `.nein`, am 4. 3. `.ja`:
    ablehnungZulaessigArt5Abs4 .erstfassung2013 true (some false)
      (.fristAbgelaufen 20240301 20250301 20250303) = .nein ∧
    ablehnungZulaessigArt5Abs4 .erstfassung2013 true (some false)
      (.fristAbgelaufen 20240301 20250303 20250303) = .nein ∧
    ablehnungZulaessigArt5Abs4 .erstfassung2013 true (some false)
      (.fristAbgelaufen 20240301 20250303 20250304) = .ja ∧
    -- Buchst. a: Schranke gegen unverhältnismäßige Kontaktvorschriften ab 2025-Reform:
    ablehnungZulaessigArt5Abs4 .erstfassung2013 true (some false)
      (.keinVorherigerKontaktversuch (some true)) = .ja ∧
    ablehnungZulaessigArt5Abs4 .modernisiert2025Ab20280920 true (some false)
      (.keinVorherigerKontaktversuch (some true)) = .nein ∧
    ablehnungZulaessigArt5Abs4 .modernisiert2025Ab20280920 true (some false)
      (.keinVorherigerKontaktversuch none) = .offen ∧
    -- Buchst. d / Abs. 5: Schwellenbetrag mit erheblicher Zugangsbeeinträchtigung unzulässig:
    ablehnungZulaessigArt5Abs4 .modernisiert2025Ab20280920 true (some false)
      (.streitwertAusserhalbSchwelle (some true)) = .nein ∧
    ablehnungZulaessigArt5Abs4 .modernisiert2025Ab20280920 true (some false)
      (.streitwertAusserhalbSchwelle (some false)) = .ja ∧
    -- 3-Wochen-Begründungsfrist (21 vs. 22 Tage) und Art. 5 Abs. 6:
    ablehnungsErklaerungFristgerechtArt5Abs4 21 true = true ∧
    ablehnungsErklaerungFristgerechtArt5Abs4 22 true = false ∧
    auffangAsStellePflichtNachAblehnungArt5Abs6 true = false := by
  decide

/-- **Art. 5 Abs. 2 Buchst. d–f (Automatisierung & Fallbündelung) und Art. 6 (Unabhängigkeit):**
    Beidseitige Kante der 3-Jahres-Amtszeit/Karenzzeit (`2` vs. `3` Jahre), neue Datentrennung
    (`Art. 6 Abs. 3 Buchst. aa`) sowie verpflichtende Schulung und IPR-Kenntnis ab 2028. -/
theorem art5_automatisierung_buendelung_und_art6_qualitaet :
    automatisierungKonformArt5Abs2 ⟨true, true, true, true⟩ = true ∧
    automatisierungKonformArt5Abs2 ⟨true, true, false, true⟩ = false ∧
    automatisierungKonformArt5Abs2 ⟨false, false, false, false⟩ = true ∧
    fallbuendelungKonformArt5Abs2f true true (some true) = .ja ∧
    fallbuendelungKonformArt5Abs2f false true (some true) = .nein ∧
    fallbuendelungKonformArt5Abs2f true true none = .offen ∧
    einzelunternehmerStelleKonformArt6Abs3 .erstfassung2013 ⟨true, 3, 3, true, false⟩ = true ∧
    einzelunternehmerStelleKonformArt6Abs3 .modernisiert2025Ab20280920 ⟨true, 3, 3, true, false⟩ = false ∧
    einzelunternehmerStelleKonformArt6Abs3 .modernisiert2025Ab20280920 ⟨true, 3, 3, true, true⟩ = true ∧
    einzelunternehmerStelleKonformArt6Abs3 .modernisiert2025Ab20280920 ⟨true, 2, 3, true, true⟩ = false ∧
    fachwissenUndSchulungKonformArt6 .erstfassung2013 true true false false = true ∧
    fachwissenUndSchulungKonformArt6 .modernisiert2025Ab20280920 true true false true = false ∧
    fachwissenUndSchulungKonformArt6 .modernisiert2025Ab20280920 true true true true = true := by
  decide

/-- **Art. 8 Buchst. e (90-Kalendertage-Kante, konkretes Verlängerungsziel & Fehlen einer gesetzlich bezifferten Obergrenze):**
    * `90` Tage stets `.ja`; `91` Tage ohne hohe Komplexität, ohne Ermessensentscheidung der
      AS-Stelle, ohne Unterrichtung über jede Verlängerung und erwartete Dauer oder bei einem
      Verlängerungsziel `< 90` Tage `.nein`; bei ungeklärter hoher Komplexität innerhalb des
      gewährten Ziels `.offen`.
    * **Konkret gewährtes Verlängerungsziel:** Wird die Frist im Einzelfall auf `100` Tage
      verlängert, ist Tag `100` fristgerecht (`.ja`), Tag `101` hingegen strikt verspätet (`.nein`).
    * **Keine gesetzlich bezifferte Obergrenze für das gewährte Fristziel:** Für jedes im Einzelfall
      gewährte und mitgeteilte Fristziel `limit ≥ 90` ist Tag `limit` bei erfüllten Voraussetzungen
      `.ja`, während Tag `limit + 1` strikt `.nein` liefert.
    * **Eigenständige Grenze bei Pflichtmediation (*Menini*, C-75/16):** Führt eine überlange
      Verfahrensdauer bei national vorgeschriebener Pflichtmediation zu einer erheblichen
      Verzögerung des Gerichtszugangs, verstößt das Pflichtverfahren gleichwohl gegen Unionsrecht
      (vgl. `eugh_menini_rampanelli_c75_16`). -/
theorem art8_90_tage_kante_und_fehlende_bezifferte_obergrenze :
    ergebnisFristgerechtArt8e 90 (some false) false false 90 = .ja ∧
    ergebnisFristgerechtArt8e 91 (some false) true true 100 = .nein ∧
    ergebnisFristgerechtArt8e 91 (some true) false true 100 = .nein ∧
    ergebnisFristgerechtArt8e 91 (some true) true false 100 = .nein ∧
    ergebnisFristgerechtArt8e 91 (some true) true true 89 = .nein ∧
    ergebnisFristgerechtArt8e 91 none true true 100 = .offen ∧
    ergebnisFristgerechtArt8e 100 (some true) true true 100 = .ja ∧
    ergebnisFristgerechtArt8e 101 (some true) true true 100 = .nein ∧
    (∀ limit : Nat, 90 ≤ limit →
      ergebnisFristgerechtArt8e limit (some true) true true limit = .ja) ∧
    (∀ limit : Nat, 90 ≤ limit →
      ergebnisFristgerechtArt8e (limit + 1) (some true) true true limit = .nein) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, ?_, ?_⟩
  · intro limit hlimit
    unfold ergebnisFristgerechtArt8e ergebnisFristKalendertageArt8e
    split
    · rfl
    · split
      · rename_i h
        simp only [Bool.not_true, Bool.false_or, Bool.or_eq_true, decide_eq_true_eq] at h
        omega
      · rfl
  · intro limit hlimit
    unfold ergebnisFristgerechtArt8e ergebnisFristKalendertageArt8e
    split
    · omega
    · split
      · rfl
      · rename_i h
        exfalso
        apply h
        simp only [Bool.not_true, Bool.false_or, Bool.or_eq_true, decide_eq_true_eq]
        omega

/-- **Art. 9 Abs. 3, Art. 10 (Handlungsfreiheit), Art. 11 (Rechtmäßigkeit) & Art. 12 (Verjährung):**
    1. Art. 10 Abs. 1 ordnet zwingende Unverbindlichkeit für den Verbraucher bei vorgängigen,
       gerichtszugangsentziehenden AS-Klauseln an; in den übrigen Fällen greift lediglich diese
       Spezialregel nicht (`.art10Abs1SperreGreiftNicht`).
    2. Art. 10 Abs. 2: Die vorherige Information über den verbindlichen Charakter ist **stets**
       zwingend — auch für den Unternehmer bei gesetzlicher Bindung nach Satz 2
       (`auferlegteLoesungBindendArt10Abs2 false false false true = false`); erst bei vorliegender
       Vorabinformation dispensiert Satz 2 von der ausdrücklichen Zustimmung des Unternehmers
       (`false true false true = true`).
    3. Art. 11 Abs. 1 schützt zwingendes Verbraucherrecht **nur** bei auferlegten Lösungen (nicht
       bei vorgeschlagenen Lösungen und nicht bei Kollisionsfällen außerhalb von Art. 6 Rom I).
    4. Art. 12 Abs. 1–2 knüpft an die **Bindungswirkung des konkreten Verfahrensergebnisses** an
       und differenziert bei internationalen Übereinkommen präzise:
       - Art. 35 Montrealer Übereinkommen (`.uebereinkommenSchliesstHemmungAus`) schaltet Art. 12
         Abs. 1 aus (`false`).
       - Art. 32 Abs. 3 CMR (`.uebereinkommenVerweistAufNationalesRecht`, *lex fori*) erhält den
         Verjährungsschutz nach Art. 12 Abs. 1 bei unverbindlichen Verfahren (`true`). -/
theorem art10_11_12_freiheit_rechtmaessigkeit_verjaehrung :
    pruefeVereinbarungArt10Abs1 true true = .fuerVerbraucherUnverbindlich ∧
    pruefeVereinbarungArt10Abs1 false true = .art10Abs1SperreGreiftNicht ∧
    pruefeVereinbarungArt10Abs1 true false = .art10Abs1SperreGreiftNicht ∧
    auferlegteLoesungBindendArt10Abs2 true true false true = false ∧
    auferlegteLoesungBindendArt10Abs2 true true true false = true ∧
    auferlegteLoesungBindendArt10Abs2 false false false true = false ∧
    auferlegteLoesungBindendArt10Abs2 false true false true = true ∧
    auferlegteLoesungBindendArt10Abs2 false true false false = false ∧
    zwingenderVerbraucherschutzGrenzeArt11 .auferlegteLoesung .romIArt6Abs1Und2 = true ∧
    zwingenderVerbraucherschutzGrenzeArt11 .vorgeschlageneLoesung .romIArt6Abs1Und2 = false ∧
    zwingenderVerbraucherschutzGrenzeArt11 .auferlegteLoesung .kollisionAusserhalbArt6RomI = false ∧
    verjaehrungsschutzArt12 .nichtVerbindlich true .keinEinschlaegigesUebereinkommen = true ∧
    verjaehrungsschutzArt12 .nurFuerUnternehmerVerbindlichArt9Abs3 true .keinEinschlaegigesUebereinkommen = true ∧
    verjaehrungsschutzArt12 .nurFuerUnternehmerVerbindlichArt9Abs3 false .keinEinschlaegigesUebereinkommen = false ∧
    verjaehrungsschutzArt12 .fuerBeideParteienVerbindlich true .keinEinschlaegigesUebereinkommen = false ∧
    -- Art. 12 Abs. 2: Montrealer Übereinkommen (Art. 35) vs. CMR (Art. 32 Abs. 3, lex fori):
    verjaehrungsschutzArt12 .nichtVerbindlich true .uebereinkommenSchliesstHemmungAus = false ∧
    verjaehrungsschutzArt12 .nichtVerbindlich true .uebereinkommenVerweistAufNationalesRecht = true ∧
    verjaehrungsschutzArt12 .fuerBeideParteienVerbindlich true .uebereinkommenVerweistAufNationalesRecht = false := by
  decide

/-- **EuGH *Menini und Rampanelli* (Rs. C-75/16, `ECLI:EU:C:2017:457`):**
    Ein nationales vorgerichtliches Pflicht-Mediations- oder ADR-Verfahren ist mit Art. 1 Satz 2
    RL 2013/11/EU und Art. 47 GRCh vereinbar (`true`), wenn alle acht Kriterien erfüllt sind.
    * **Rn. 70 (Pflicht zur Teilnahme am ersten Treffen):** Zulässig (`true`), *sofern* der
      Verbraucher danach jederzeit frei ohne wichtigen Grund abbrechen kann; ohne freien Abbruch
      unionsrechtswidrig (`false`).
    * **Verzögerungsgrenze (Art. 47 GRCh / EuGH C-75/16):** Erhebliche Verzögerung macht das Pflichtverfahren unabhängig
      von Art. 8 Buchst. e unionsrechtswidrig (`false`).
    * Anwaltszwang, Bindungswirkung, fehlender einstweiliger Rechtsschutz, fehlende
      Verjährungshemmung oder rein elektronischer Zugang führen ebenfalls zu `false`. -/
theorem eugh_menini_rampanelli_c75_16 :
    let konform : PflichtAdrAusgestaltungMenini :=
      ⟨true, true, true, true, true, true, true, true, false⟩
    pflichtAdrUnionsrechtskonformMenini konform = true ∧
    -- Rn. 70: Pflichtteilnahme am ersten Treffen nur mit anschließendem freiem Abbruch zulässig:
    pflichtAdrUnionsrechtskonformMenini { konform with pflichtTeilnahmeErstesTreffen := true } = true ∧
    pflichtAdrUnionsrechtskonformMenini
      { konform with pflichtTeilnahmeErstesTreffen := true, freierAbbruchOhneWichtigenGrund := false } = false ∧
    -- Verzögerungsgrenze als eigenständige Schranke neben Art. 8 Buchst. e:
    pflichtAdrUnionsrechtskonformMenini { konform with keineErheblicheVerzoegerung := false } = false ∧
    pflichtAdrUnionsrechtskonformMenini { konform with keinAnwaltszwang := false } = false ∧
    pflichtAdrUnionsrechtskonformMenini { konform with freierAbbruchOhneWichtigenGrund := false } = false ∧
    pflichtAdrUnionsrechtskonformMenini { konform with ergebnisNichtVerbindlich := false } = false ∧
    pflichtAdrUnionsrechtskonformMenini { konform with nichtNurElektronischZugaenglich := false } = false ∧
    pflichtAdrUnionsrechtskonformMenini { konform with einstweiligerRechtsschutzMoeglich := false } = false ∧
    pflichtAdrUnionsrechtskonformMenini { konform with verjaehrungGehemmt := false } = false := by
  decide

end EuLawLean.VerbraucherADR
