import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Roaming.RlahUndDienstqualitaet

/-!
# EU-Roaming-Verordnung (VO (EU) 2022/612): Degressive Vorleistungsobergrenzen, Taktung, Notruf-Entgeltfreiheit und Sprach- bzw. Einheitenlesarten (Art. 1 Abs. 4, Art. 3 Abs. 4, Art. 9–12)

Rechtsakt: Verordnung (EU) 2022/612 des Europäischen Parlaments und des Rates vom 6. April 2022
über das Roaming in öffentlichen Mobilfunknetzen in der Union (Neufassung).

Fassung: Amtliche Amtsblatt-Erstfassung ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`).

Modelliert (vollständig in exakter Ganzzahl-Arithmetik ohne Fließkommazahlen):
* **Art. 9 (Vorleistungsentgelte für regulierte Roaminganrufe — in Milli-EUR / Zehntelcent je Minute):**
  - `0,022 EUR/Min` (`22` Milli-EUR) vom `1. 7. 2022` bis `31. 12. 2024`;
  - `0,019 EUR/Min` (`19` Milli-EUR) vom `1. 1. 2025` bis `30. 6. 2032`;
  - Sekundengenaue Aggregation mit zulässiger anfänglicher Mindestabrechnungsdauer von höchstens
    `30` Sekunden (Art. 9 Abs. 3) und rundungsfreier Kreuzmultiplikation (`entgelt * 60 ≤ cap * sek`).
* **Art. 10 (Vorleistungsentgelte für regulierte SMS-Roamingnachrichten — in Milli-EUR je SMS):**
  - `0,004 EUR/SMS` (`4` Milli-EUR) vom `1. 7. 2022` bis `31. 12. 2024`;
  - `0,003 EUR/SMS` (`3` Milli-EUR) vom `1. 1. 2025` bis `30. 6. 2032`;
  - Verbot gesonderter Zustellungsentgelte für ankommende regulierte SMS (Art. 10 Abs. 4).
* **Art. 11 (Vorleistungsentgelte für regulierte Datenroamingdienste — in Cent je Gigabyte):**
  - `2,00 EUR/GB` (`200` Cent) vom `1. 7. 2022` bis `31. 12. 2022`;
  - `1,80 EUR/GB` (`180` Cent) im Jahr `2023`;
  - `1,55 EUR/GB` (`155` Cent) im Jahr `2024`;
  - `1,30 EUR/GB` (`130` Cent) im Jahr `2025`;
  - `1,10 EUR/GB` (`110` Cent) im Jahr `2026`;
  - `1,00 EUR/GB` (`100` Cent) vom `1. 1. 2027` bis `30. 6. 2032`;
  - Kilobytegenaue Aggregation (Art. 11 Abs. 3) ohne Rundungsverlust.
* **Art. 12 (Vorleistungsentgelte für Notrufe):**
  - Vollständige Entgeltfreiheit (`0`) für alle Arten ausgelöster Notrufe sowie für die Übermittlung
    der Angaben zum Anruferstandort.
* **Art. 3 Abs. 4 UAbs. 1 (Einvernehmliche Abbedingung der Vorleistungsobergrenzen):**
  - Beide Parteien können ausdrücklich vereinbaren, dass während der Laufzeit der
    Vorleistungsvereinbarung die maximalen Vorleistungsentgelte nach Art. 9–11 nicht gelten
    (unbeschadet der Endkundenpflichten, ErwG 21).
* **Art. 1 Abs. 3–4 (Währungsumrechnung für Nicht-Euro-Mitgliedstaaten):**
  - Durchschnitt der EZB-Referenzwechselkurse vom `15. Januar`, `15. Februar` und `15. März`,
    jährliche Überprüfung ab `2023`, Geltung jeweils ab dem `15. Mai`.

Lesarten:
* `LesartArt10SmsNenner`: **Verbindliche Sprachfassungsabweichung (DE vs. EN/FR) in Art. 10 Abs. 3!**
  Die **deutsche** Fassung ermittelt das durchschnittliche SMS-Vorleistungsentgelt durch Teilung der
  Einnahmen für „abgehende und ankommende“ SMS durch die Gesamtzahl der „abgehenden und ankommenden“
  SMS, obwohl nach Art. 10 Abs. 1 und Abs. 4 nur *abgehende* SMS bepreist werden dürfen. Die
  **englische** (`origination and transmission` / `originated and transmitted`) und **französische**
  Fassung (`départ et transmission` / `émis et transmis`) erfassen im Nenner dagegen ausschließlich
  abgehende (übermittelte) SMS. Unter der wörtlichen deutschen Lesart ließe sich das
  durchschnittliche Entgelt durch Hinzurechnung unentgeltlicher eingehender SMS im Nenner künstlich
  halbieren (bewiesen in `art10_sprachfassungsabweichung_sms_nenner`).
* `LesartArt11DatenEinheit`: **Einheitenbruch zwischen Art. 11 Abs. 1 (`Gigabyte`) und Art. 11
  Abs. 3 (`Megabyte`, einheitlich in DE, EN und FR!)** sowie fehlende gesetzliche Festlegung auf
  dezimal (`1 GB = 1 000 000 KB`) vs. binär (`1 GiB = 1 048 576 KB`):
  - `.dezimalGigabyte`: teleologische Umrechnung mit `1 GB = 1 000 000 KB`;
  - `.binaerGibibyte`: teleologische Umrechnung mit `1 GiB = 1 048 576 KB`;
  - `.wortlautMegabyteDivisor`: wörtliche Anwendung des Art. 11 Abs. 3 (Teilung durch die
    Gesamtzahl der *Megabyte* gegen die Schutzobergrenze pro *Gigabyte* — ein historisches Relikt
    aus Art. 12 Abs. 3 VO (EU) Nr. 531/2012 vor der Umstellung auf Gigabyte durch VO (EU) 2017/920).

Nicht modelliert:
* Tatsächliche EZB-Wechselkursreihen nach Art. 1 Abs. 4 für Nicht-Euro-Währungen (nur die
  Stichtags- und Geltungsmechanik wird modelliert).
* Etwaige künftige gesetzgeberische Änderungen der Obergrenzen nach den Kommissionsberichten gemäß
  Art. 21 (`unbeschadet des Artikels 21`).
* Bilaterale 12-Monats-Clearing-Perioden über einen Jahreswechsel hinweg (wenn eine 12-Monats-
  Abrechnungsperiode nach Art. 9 Abs. 2 / Art. 10 Abs. 2 / Art. 11 Abs. 2 zwei Kalenderjahre mit
  unterschiedlichen Staffeln überspannt, richtet sich die zeitanteilige Aufteilung nach der
  jeweiligen Geltungsperiode; hier wird die Prüfung je Geltungsstichtag abgebildet).
-/

namespace EuLawLean.Roaming

open EuLawLean

/-! ## Wörtliche Zitate (Art. 1 Abs. 3–4, Art. 3 Abs. 4, Art. 9–12) -/

def art1_3_4 : Zitat := zitat "32022R0612" "Art. 1 Abs. 3–4"
  "Soweit Höchstentgelte nach den Artikeln 8 bis 11 in anderen Währungen als dem Euro angegeben werden, sind die Beträge in diesen Währungen anhand der durchschnittlichen, am 15. Januar, 15. Februar und 15. März des betreffenden Kalenderjahres von der Europäischen Zentralbank im Amtsblatt der Europäischen Union veröffentlichten Referenzwechselkurse festzulegen. Für die Höchstentgelte werden die Obergrenzen, die nicht in Euro, sondern in einer anderen Währung angegeben werden, ab 2023 jährlich überprüft. Die jährlich überprüften Obergrenzen in diesen Währungen gelten ab dem 15. Mai."

def art3_4_optout : Zitat := zitat "32022R0612" "Art. 3 Abs. 4"
  "Die Vorschriften über regulierte Roamingvorleistungsentgelte in den Artikeln 9, 10 und 11 gelten für die Gewährung des Zugangs zu allen Komponenten eines Roamingvorleistungszugangs im Sinne des Absatzes 3 des vorliegenden Artikels, es sei denn, beide Parteien der Roamingvorleistungsvereinbarung vereinbaren ausdrücklich, dass ein durchschnittliches Roamingvorleistungsentgelt, das sich aus der Anwendung der Vereinbarung ergibt, während der Laufzeit der Vereinbarung nicht dem maximalen regulierten Roamingvorleistungsentgelt unterliegt."

def art9_1 : Zitat := zitat "32022R0612" "Art. 9 Abs. 1"
  "Das durchschnittliche Vorleistungsentgelt, das der Betreiber eines besuchten Netzes dem Roaminganbieter für die Abwicklung eines regulierten Roaminganrufs aus dem besuchten Netz berechnet, einschließlich unter anderem der Kosten für Verbindungsaufbau, Transit und Anrufzustellung, darf eine Schutzobergrenze von 0,022 EUR pro Minute nicht übersteigen. Dieses maximale Vorleistungsentgelt sinkt am 1. Januar 2025 auf 0,019 EUR pro Minute und bleibt unbeschadet des Artikels 21 bis zum 30. Juni 2032 bei 0,019 EUR pro Minute."

def art9_2 : Zitat := zitat "32022R0612" "Art. 9 Abs. 2"
  "Das durchschnittliche Vorleistungsentgelt gemäß Absatz 1 gilt zwischen zwei beliebigen Betreibern und wird für einen Zeitraum von 12 Monaten oder einen kürzeren Zeitraum, der bis zur Aufhebung des maximalen durchschnittlichen Vorleistungsentgelts gemäß Absatz 1 oder bis zum 30. Juni 2032 verbleibt, berechnet."

def art9_3 : Zitat := zitat "32022R0612" "Art. 9 Abs. 3"
  "Das durchschnittliche Vorleistungsentgelt gemäß Absatz 1 wird durch Teilung der gesamten Roamingvorleistungseinnahmen durch die Zahl der gesamten, sekundengenau aggregierten Roamingvorleistungsminuten ermittelt, die der jeweilige Betreiber in dem betreffenden Zeitraum innerhalb der Union für die Abwicklung von Roaminganrufen auf der Vorleistungsebene tatsächlich genutzt hat, wobei im Hinblick auf die Möglichkeit für den Betreiber des besuchten Netzes, eine anfängliche Mindestabrechnungsdauer von höchstens 30 Sekunden zugrunde zu legen, eine Anpassung vorzunehmen ist."

def art10_1 : Zitat := zitat "32022R0612" "Art. 10 Abs. 1"
  "Das durchschnittliche Vorleistungsentgelt, das der Betreiber eines besuchten Netzes dem Roaminganbieter für die Abwicklung einer aus dem besuchten Netz abgehenden regulierten SMS-Roamingnachricht berechnet, darf eine Schutzobergrenze von 0,004 EUR pro SMS-Nachricht nicht übersteigen. Dieses maximale Vorleistungsentgelt sinkt am 1. Januar 2025 auf 0,003 EUR pro SMS-Nachricht und bleibt unbeschadet des Artikels 21 bis zum 30. Juni 2032 bei 0,003 EUR."

def art10_3 : Zitat := zitat "32022R0612" "Art. 10 Abs. 3"
  "Das durchschnittliche Vorleistungsentgelt gemäß Absatz 1 wird durch Teilung der gesamten Einnahmen, die der Betreiber des besuchten Netzes oder der Heimatnetzbetreiber auf der Vorleistungsebene für die Abwicklung abgehender und ankommender regulierter SMS-Roamingnachrichten innerhalb der Union in dem betreffenden Zeitraum erzielt hat, durch die Gesamtzahl der im gleichen Zeitraum für die jeweiligen Roaminganbieter oder Heimatnetzbetreiber abgewickelten abgehenden und ankommenden SMS-Nachrichten ermittelt."

def art10_4 : Zitat := zitat "32022R0612" "Art. 10 Abs. 4"
  "Der Betreiber eines besuchten Netzes darf dem Roaminganbieter oder dem Betreiber des Heimatnetzes eines Roamingkunden für die Zustellung einer regulierten SMS-Roamingnachricht, die an einen in seinem besuchten Netz eingebuchten Roamingkunden gesendet wird, außer dem in Absatz 1 genannten Entgelt kein sonstiges Entgelt in Rechnung stellen."

def art11_1 : Zitat := zitat "32022R0612" "Art. 11 Abs. 1"
  "Das durchschnittliche Vorleistungsentgelt, das der Betreiber eines besuchten Netzes dem Roaminganbieter für die Abwicklung regulierter Datenroamingdienste über das besuchte Netz berechnet, darf eine Schutzobergrenze von 2,00 EUR pro Gigabyte übertragener Daten nicht übersteigen. Dieses maximale Vorleistungsentgelt sinkt am 1. Januar 2023 auf 1,80 EUR pro Gigabyte übertragener Daten, am 1. Januar 2024 auf 1,55 EUR pro Gigabyte übertragener Daten, am 1. Januar 2025 auf 1,30 EUR pro Gigabyte übertragener Daten, am 1. Januar 2026 auf 1,10 EUR pro Gigabyte übertragener Daten und am 1. Januar 2027 auf 1,00 EUR pro Gigabyte übertragener Daten und bleibt danach unbeschadet des Artikels 21 bis zum 30. Juni 2032 bei 1,00 EUR pro Gigabyte übertragener Daten."

def art11_3 : Zitat := zitat "32022R0612" "Art. 11 Abs. 3"
  "Das durchschnittliche Vorleistungsentgelt gemäß Absatz 1 wird ermittelt durch Teilung der gesamten Vorleistungseinnahmen, die der Betreiber des besuchten Netzes oder des Heimatnetzes für die Abwicklung regulierter Datenroamingdienste in dem betreffenden Zeitraum erzielt hat, durch die Gesamtzahl der Megabyte der Daten, die in Erbringung dieser Dienste in diesem Zeitraum für die jeweiligen Roaminganbieter oder Heimatnetzbetreiber in diesem Zeitraum tatsächlich übertragen wurden, und zwar auf kilobytegenau aggregierter Grundlage."

def art12_notruf : Zitat := zitat "32022R0612" "Art. 12"
  "Unbeschadet der Artikel 9, 10 und 11 stellt der Betreiber eines besuchten Netzes dem Roaminganbieter keine Entgelte für alle Arten der vom Roamingkunden ausgelösten Notrufe oder für die Übermittlung der Angaben zum Anruferstandort in Rechnung."

def erwg43_taktung : Zitat := zitat "32022R0612" "ErwG 43"
  "Die Mobilfunknetzbetreiber sollten deshalb zur sekundengenauen Abrechnung der auf der Vorleistungsebene abgewickelten regulierten Roaminganrufe verpflichtet werden."

def erwg44_notruf : Zitat := zitat "32022R0612" "ErwG 44"
  "Damit Roamingkunden ununterbrochen und effektiv kostenlosen Zugang zu Notdiensten haben, sollten besuchte Netze den Roaminganbietern für keinerlei Notrufe Vorleistungsentgelte in Rechnung stellen."

/-! ## 1. Stichtage der Geltungsdauer und Vorleistungsstaffeln (Art. 9–11, Art. 24) -/

/-- Inkrafttreten der VO (EU) 2022/612: `1. Juli 2022` (Art. 24 UAbs. 1). -/
def stichtagInkrafttreten : DatumZahl := 20220701

/-- Erste Daten-Staffelsenkung (`2,00` → `1,80 EUR/GB`): `1. Januar 2023` (Art. 11 Abs. 1). -/
def stichtagDatenStaffel2023 : DatumZahl := 20230101

/-- Zweite Daten-Staffelsenkung (`1,80` → `1,55 EUR/GB`): `1. Januar 2024` (Art. 11 Abs. 1). -/
def stichtagDatenStaffel2024 : DatumZahl := 20240101

/-- Gemeinsame Staffelsenkung Sprache (`0,022` → `0,019`), SMS (`0,004` → `0,003`) und Daten
    (`1,55` → `1,30 EUR/GB`): `1. Januar 2025` (Art. 9 Abs. 1, Art. 10 Abs. 1, Art. 11 Abs. 1). -/
def stichtagStaffel2025 : DatumZahl := 20250101

/-- Vierte Daten-Staffelsenkung (`1,30` → `1,10 EUR/GB`): `1. Januar 2026` (Art. 11 Abs. 1). -/
def stichtagDatenStaffel2026 : DatumZahl := 20260101

/-- Fünfte und finale Daten-Staffelsenkung (`1,10` → `1,00 EUR/GB`): `1. Januar 2027`
    (Art. 11 Abs. 1; vgl. DE „am 1. Januar 2027“ vs. EN „by 1 January 2027“ / FR „au plus tard le
    1er janvier 2027“). -/
def stichtagDatenStaffel2027 : DatumZahl := 20270101

/-- Letzter Geltungstag der VO (EU) 2022/612: `30. Juni 2032` (Art. 24 UAbs. 3). -/
def stichtagAuslaufen : DatumZahl := 20320630

/-- Prüft, ob ein Kalenderdatum (`YYYYMMDD`) innerhalb der zehnjährigen Geltungsdauer der
    VO (EU) 2022/612 liegt (`20220701 ≤ datum ≤ 20320630`). -/
def verordnungInKraft (datum : DatumZahl) : Bool :=
  stichtagInkrafttreten ≤ datum && datum ≤ stichtagAuslaufen

/-! ## 2. Sprach-Vorleistungsobergrenzen und 30-Sekunden-Taktung (Art. 9) -/

/-- Art. 9 Abs. 1: Maximales durchschnittliches Vorleistungsentgelt für regulierte Roaminganrufe
    in **Milli-EUR (= Zehntelcent, `0,001 EUR`) pro Minute**:
    * `20220701`–`20241231`: `22` (`0,022 EUR/Min`)
    * `20250101`–`20320630`: `19` (`0,019 EUR/Min`)
    * außerhalb der Geltungsdauer: `none`. -/
def sprachVorleistungsobergrenzeMilliEurArt9 (datum : DatumZahl) : Option Nat :=
  if !verordnungInKraft datum then
    none
  else if datum < stichtagStaffel2025 then
    some 22
  else
    some 19

/-- Art. 9 Abs. 3: Höchstzulässige anfängliche Mindestabrechnungsdauer auf der Vorleistungsebene
    (`30` Sekunden). -/
def maxMindestabrechnungVorleistungSekundenArt9 : Nat := 30

/-- Art. 9 Abs. 3: Ist eine vom Betreiber des besuchten Netzes angewandte anfängliche
    Mindestabrechnungsdauer (in Sekunden) zulässig (`≤ 30`)? -/
def sprachVorleistungsMindestdauerZulaessigArt9Abs3 (mindestdauerSekunden : Nat) : Bool :=
  mindestdauerSekunden ≤ maxMindestabrechnungVorleistungSekundenArt9

/-- Art. 9 Abs. 3: Berechnet die für einen einzelnen Sprachanruf nach Art. 9 Abs. 3 anrechenbaren
    Sekunden (bei `0` Sekunden keine Berechnung; bei `> 0` Sekunden gilt `max tatsaechlicheSekunden
    mindestdauerSekunden`, sofern `mindestdauerSekunden ≤ 30`). -/
def abgerechneteSekundenEinzelanrufArt9
    (tatsaechlicheSekunden mindestdauerSekunden : Nat) : Nat :=
  if tatsaechlicheSekunden == 0 then
    0
  else
    max tatsaechlicheSekunden mindestdauerSekunden

/-- Art. 9 Abs. 1–3 i. V. m. Art. 3 Abs. 4: Prüft ohne Rundungsfehler (Kreuzmultiplikation
    `entgeltGesamtMilliEur * 60 ≤ obergrenzeMilliEurProMin * abgerechneteSekundenGesamt`), ob ein
    Vorleistungsentgelt für Sprachanrufe die Schutzobergrenze einhält.
    * Bei ausdrücklicher beidseitiger Abbedingung nach Art. 3 Abs. 4 greift die Obergrenze nicht (`.ja`).
    * Bei unzulässiger Mindestabrechnungsdauer (`> 30` Sekunden) liegt ein Verstoß gegen Art. 9 Abs. 3
      vor (`.nein`).
    * Bei `abgerechneteSekundenGesamt = 0` ist nur ein Entgelt von `0` zulässig. -/
def sprachVorleistungsentgeltKonformArt9
    (datum : DatumZahl)
    (entgeltGesamtMilliEur : Nat)
    (abgerechneteSekundenGesamt : Nat)
    (mindestdauerSekunden : Nat)
    (beideParteienAbgewichenArt3Abs4 : Bool) : Ergebnis :=
  match sprachVorleistungsobergrenzeMilliEurArt9 datum with
  | none => .offen
  | some obergrenze =>
    if beideParteienAbgewichenArt3Abs4 then
      .ja
    else if !sprachVorleistungsMindestdauerZulaessigArt9Abs3 mindestdauerSekunden then
      .nein
    else
      vonBool (entgeltGesamtMilliEur * 60 ≤ obergrenze * abgerechneteSekundenGesamt)

/-! ## 3. SMS-Vorleistungsobergrenzen und DE/EN/FR-Nenner-Lesart (Art. 10) -/

/-- Art. 10 Abs. 1: Maximales durchschnittliches Vorleistungsentgelt für abgehende regulierte
    SMS-Roamingnachrichten in **Milli-EUR (= Zehntelcent, `0,001 EUR`) pro SMS**:
    * `20220701`–`20241231`: `4` (`0,004 EUR/SMS`)
    * `20250101`–`20320630`: `3` (`0,003 EUR/SMS`)
    * außerhalb der Geltungsdauer: `none`. -/
def smsVorleistungsobergrenzeMilliEurArt10 (datum : DatumZahl) : Option Nat :=
  if !verordnungInKraft datum then
    none
  else if datum < stichtagStaffel2025 then
    some 4
  else
    some 3

/-- Lesart zur Sprachfassungsabweichung in Art. 10 Abs. 3 (DE „abgehender und ankommender“ vs.
    EN „origination and transmission“ / FR „départ et transmission“). -/
inductive LesartArt10SmsNenner where
  /-- **EN/FR-Lesart (systematisch im Einklang mit Art. 10 Abs. 1 & 4):** Nur abgehende (übermittelte)
      SMS bilden den Nenner; unentgeltliche ankommende SMS verwässern das Durchschnittsentgelt nicht. -/
  | enFrAbgehendUndUebermittelt
  /-- **Wörtliche DE-Lesart („abgehenden und ankommenden“):** Sowohl abgehende als auch ankommende
      SMS fließen in den Nenner ein, wodurch das berechnete Durchschnittsentgelt künstlich sinkt. -/
  | deAbgehendUndAnkommend
deriving DecidableEq, Repr

/-- Art. 10 Abs. 1, 3, 4 i. V. m. Art. 3 Abs. 4: Prüft ohne Rundungsfehler, ob die
    SMS-Vorleistungsabrechnung den Vorgaben entspricht (einschließlich des Verbots gesonderter
    Zustellungsentgelte für ankommende SMS nach Art. 10 Abs. 4). -/
def smsVorleistungsentgeltKonformArt10
    (lesart : LesartArt10SmsNenner)
    (datum : DatumZahl)
    (entgeltGesamtMilliEur : Nat)
    (abgehendeSms : Nat)
    (ankommendeSms : Nat)
    (gesondertesZustellungsentgeltMilliEur : Nat)
    (beideParteienAbgewichenArt3Abs4 : Bool) : Ergebnis :=
  match smsVorleistungsobergrenzeMilliEurArt10 datum with
  | none => .offen
  | some obergrenze =>
    if beideParteienAbgewichenArt3Abs4 then
      .ja
    else if gesondertesZustellungsentgeltMilliEur > 0 then
      .nein
    else
      let nenner :=
        match lesart with
        | .enFrAbgehendUndUebermittelt => abgehendeSms
        | .deAbgehendUndAnkommend => abgehendeSms + ankommendeSms
      vonBool (entgeltGesamtMilliEur ≤ obergrenze * nenner)

/-! ## 4. Daten-Vorleistungsobergrenzen, Kilobyte-Aggregation und GB/MB-Einheitenlesart (Art. 11) -/

/-- Art. 11 Abs. 1: Maximales durchschnittliches Vorleistungsentgelt für regulierte
    Datenroamingdienste in **Cent (`0,01 EUR`) pro Gigabyte**:
    * `20220701`–`20221231`: `200` (`2,00 EUR/GB`)
    * `20230101`–`20231231`: `180` (`1,80 EUR/GB`)
    * `20240101`–`20241231`: `155` (`1,55 EUR/GB`)
    * `20250101`–`20251231`: `130` (`1,30 EUR/GB`)
    * `20260101`–`20261231`: `110` (`1,10 EUR/GB`)
    * `20270101`–`20320630`: `100` (`1,00 EUR/GB`)
    * außerhalb der Geltungsdauer: `none`. -/
def datenVorleistungsobergrenzeCentProGbArt11 (datum : DatumZahl) : Option Nat :=
  if !verordnungInKraft datum then
    none
  else if datum < stichtagDatenStaffel2023 then
    some 200
  else if datum < stichtagDatenStaffel2024 then
    some 180
  else if datum < stichtagStaffel2025 then
    some 155
  else if datum < stichtagDatenStaffel2026 then
    some 130
  else if datum < stichtagDatenStaffel2027 then
    some 110
  else
    some 100

/-- Lesart zum Einheitenbruch in Art. 11 Abs. 1 (`Gigabyte`) vs. Art. 11 Abs. 3 (`Megabyte`,
    kilobytegenau aggregiert) sowie zur fehlenden gesetzlichen Definition von `1 GB` (`1000²` vs.
    `1024²` Kilobyte). -/
inductive LesartArt11DatenEinheit where
  /-- Teleologische Auslegung mit dezimalem Gigabyte (`1 GB = 1 000 000 KB`). -/
  | dezimalGigabyte
  /-- Teleologische Auslegung mit binärem Gibibyte (`1 GiB = 1 048 576 KB`). -/
  | binaerGibibyte
  /-- Wörtlicher Divisor des Art. 11 Abs. 3 („Gesamtzahl der Megabyte“, `1 MB = 1 000 KB`),
      unmittelbar verglichen mit dem numerischen Betrag pro Gigabyte aus Art. 11 Abs. 1 (zeigt die
      Faktor-1000-Verzerrung des unveränderten Art. 11 Abs. 3-Wortlauts). -/
  | wortlautMegabyteDivisor
deriving DecidableEq, Repr

/-- Kilobyte pro Bezugseinheit je nach `LesartArt11DatenEinheit`. -/
def kilobyteProBezugseinheit : LesartArt11DatenEinheit → Nat
  | .dezimalGigabyte => 1000000
  | .binaerGibibyte => 1048576
  | .wortlautMegabyteDivisor => 1000

/-- Art. 11 Abs. 1–3 i. V. m. Art. 3 Abs. 4: Prüft ohne Rundungsverlust auf kilobytegenau
    aggregierter Grundlage (`entgeltGesamtCent * kbProEinheit ≤ obergrenzeCent * datenKilobyte`),
    ob ein Daten-Vorleistungsentgelt die Schutzobergrenze einhält. -/
def datenVorleistungsentgeltKonformArt11
    (lesart : LesartArt11DatenEinheit)
    (datum : DatumZahl)
    (entgeltGesamtCent : Nat)
    (datenKilobyte : Nat)
    (kilobytegenauAggregiert : Bool)
    (beideParteienAbgewichenArt3Abs4 : Bool) : Ergebnis :=
  match datenVorleistungsobergrenzeCentProGbArt11 datum with
  | none => .offen
  | some obergrenze =>
    if beideParteienAbgewichenArt3Abs4 then
      .ja
    else if !kilobytegenauAggregiert then
      .nein
    else
      vonBool (entgeltGesamtCent * kilobyteProBezugseinheit lesart ≤ obergrenze * datenKilobyte)

/-! ## 5. Notruf-Vorleistungsentgeltfreiheit (Art. 12) und Währungsumrechnung (Art. 1 Abs. 4) -/

/-- Art. 12: Zulässigkeit von Vorleistungsentgelten für Notrufe und die Übermittlung von Angaben
    zum Anruferstandort — ausschließlich `0` ist zulässig (unbeschadet der Art. 9–11). -/
def notrufVorleistungsentgeltKonformArt12
    (datum : DatumZahl)
    (notrufEntgeltMilliEur : Nat)
    (standortUebermittlungsEntgeltMilliEur : Nat) : Ergebnis :=
  if !verordnungInKraft datum then
    .offen
  else
    vonBool (notrufEntgeltMilliEur == 0 && standortUebermittlungsEntgeltMilliEur == 0)

/-- Art. 1 Abs. 4 i. V. m. ErwG 13: Bestimmt das maßgebliche Referenzjahr für die jährliche
    Überprüfung der Nicht-Euro-Obergrenzen (Stichtag `15. Mai` ab `2023`; vom `1. 7. 2022` bis
    `14. 5. 2023` gelten die Werte 2022, ab `15. Mai` eines Kalenderjahres `J ≥ 2023` die aus den
    EZB-Kursen vom `15. 1.`, `15. 2.` und `15. 3.` des Jahres `J` ermittelten Obergrenzen). -/
def referenzJahrNichtEuroObergrenzenArt1Abs4 (datum : DatumZahl) : Option Nat :=
  if !verordnungInKraft datum then
    none
  else
    let jahr := datum / 10000
    let mmdd := datum % 10000
    if jahr ≤ 2022 then
      some 2022
    else if mmdd < 515 then
      some (jahr - 1)
    else
      some jahr

/-! ## Beidseitige Grenzsätze und Monotoniebeweise (Art. 9–12, Art. 1 Abs. 4) -/

/-- Beidseitiger Grenzsatz für den **1. Juli 2022** (`20220630` vs. `20220701`):
    Inkrafttreten der VO (EU) 2022/612 und Beginn der Anfangsobergrenzen
    (Sprache `22` Milli-EUR, SMS `4` Milli-EUR, Daten `200` Cent/GB). -/
theorem grenze_20220630_20220701 :
    sprachVorleistungsobergrenzeMilliEurArt9 20220630 = none ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20220701 = some 22 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20220630 = none ∧
    smsVorleistungsobergrenzeMilliEurArt10 20220701 = some 4 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20220630 = none ∧
    datenVorleistungsobergrenzeCentProGbArt11 20220701 = some 200 := by
  decide

/-- Beidseitiger Grenzsatz für den **1. Januar 2023** (`20221231` vs. `20230101`):
    Daten sinken von `2,00` (`200`) auf `1,80 EUR/GB` (`180`); Sprache (`22`) und SMS (`4`)
    bleiben unverändert. -/
theorem grenze_20221231_20230101 :
    datenVorleistungsobergrenzeCentProGbArt11 20221231 = some 200 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20230101 = some 180 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20221231 = some 22 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20230101 = some 22 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20221231 = some 4 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20230101 = some 4 := by
  decide

/-- Beidseitiger Grenzsatz für den **1. Januar 2024** (`20231231` vs. `20240101`):
    Daten sinken von `1,80` (`180`) auf `1,55 EUR/GB` (`155`); Sprache (`22`) und SMS (`4`)
    bleiben unverändert. -/
theorem grenze_20231231_20240101 :
    datenVorleistungsobergrenzeCentProGbArt11 20231231 = some 180 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20240101 = some 155 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20231231 = some 22 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20240101 = some 22 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20231231 = some 4 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20240101 = some 4 := by
  decide

/-- Beidseitiger Grenzsatz für den **1. Januar 2025** (`20241231` vs. `20250101`):
    Alle drei Vorleistungsobergrenzen sinken gleichzeitig — Sprache `22` → `19` Milli-EUR/Min,
    SMS `4` → `3` Milli-EUR/SMS, Daten `155` → `130` Cent/GB! -/
theorem grenze_20241231_20250101 :
    sprachVorleistungsobergrenzeMilliEurArt9 20241231 = some 22 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20250101 = some 19 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20241231 = some 4 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20250101 = some 3 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20241231 = some 155 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20250101 = some 130 := by
  decide

/-- Beidseitiger Grenzsatz für den **1. Januar 2026** (`20251231` vs. `20260101`):
    Daten sinken von `1,30` (`130`) auf `1,10 EUR/GB` (`110`); Sprache (`19`) und SMS (`3`)
    bleiben unverändert. -/
theorem grenze_20251231_20260101 :
    datenVorleistungsobergrenzeCentProGbArt11 20251231 = some 130 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20260101 = some 110 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20251231 = some 19 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20260101 = some 19 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20251231 = some 3 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20260101 = some 3 := by
  decide

/-- Beidseitiger Grenzsatz für den **1. Januar 2027** (`20261231` vs. `20270101`):
    Daten erreichen ihre Endstufe `1,00 EUR/GB` (`110` → `100` Cent/GB); Sprache (`19`) und SMS (`3`)
    bleiben unverändert. -/
theorem grenze_20261231_20270101 :
    datenVorleistungsobergrenzeCentProGbArt11 20261231 = some 110 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20270101 = some 100 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20261231 = some 19 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20270101 = some 19 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20261231 = some 3 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20270101 = some 3 := by
  decide

/-- Beidseitiger Grenzsatz für das **Auslaufdatum 30. Juni 2032** (`20320630` vs. `20320701`):
    Am `30. Juni 2032` gelten alle Endstufen (`19`, `3`, `100`), ab dem `1. Juli 2032` treten
    die Verordnung und sämtliche Vorleistungsobergrenzen außer Kraft (`none`). -/
theorem grenze_20320630_20320701 :
    sprachVorleistungsobergrenzeMilliEurArt9 20320630 = some 19 ∧
    sprachVorleistungsobergrenzeMilliEurArt9 20320701 = none ∧
    smsVorleistungsobergrenzeMilliEurArt10 20320630 = some 3 ∧
    smsVorleistungsobergrenzeMilliEurArt10 20320701 = none ∧
    datenVorleistungsobergrenzeCentProGbArt11 20320630 = some 100 ∧
    datenVorleistungsobergrenzeCentProGbArt11 20320701 = none := by
  decide

/-- Beidseitige Betragsgrenzsätze für **jeden einzelnen** Vorleistungshöchstbetrag in Art. 9, 10
    und 11 (exakt auf der Grenze `.ja`, 1 Einheit darüber `.nein`). -/
theorem vorleistungsbetraege_beidseitige_grenzsaetze :
    -- Art. 9 Sprache: 22/23 (2022–2024) und 19/20 (2025–2032) für je 60 Sekunden (1 Minute)
    sprachVorleistungsentgeltKonformArt9 20241231 22 60 30 false = .ja ∧
    sprachVorleistungsentgeltKonformArt9 20241231 23 60 30 false = .nein ∧
    sprachVorleistungsentgeltKonformArt9 20250101 19 60 30 false = .ja ∧
    sprachVorleistungsentgeltKonformArt9 20250101 20 60 30 false = .nein ∧
    -- Art. 10 SMS (EN/FR-Lesart): 4/5 (2022–2024) und 3/4 (2025–2032) für 1 abgehende SMS
    smsVorleistungsentgeltKonformArt10 .enFrAbgehendUndUebermittelt 20241231 4 1 0 0 false = .ja ∧
    smsVorleistungsentgeltKonformArt10 .enFrAbgehendUndUebermittelt 20241231 5 1 0 0 false = .nein ∧
    smsVorleistungsentgeltKonformArt10 .enFrAbgehendUndUebermittelt 20250101 3 1 0 0 false = .ja ∧
    smsVorleistungsentgeltKonformArt10 .enFrAbgehendUndUebermittelt 20250101 4 1 0 0 false = .nein ∧
    -- Art. 10 Abs. 4: gesondertes Zustellungsentgelt für ankommende SMS (1 Milli-EUR) stets verboten
    smsVorleistungsentgeltKonformArt10 .enFrAbgehendUndUebermittelt 20250101 0 1 1 1 false = .nein ∧
    -- Art. 11 Daten (dezimal 1 GB = 1 000 000 KB): alle 6 Staffeln beidseitig!
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20220701 200 1000000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20220701 201 1000000 true false = .nein ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20230101 180 1000000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20230101 181 1000000 true false = .nein ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20240101 155 1000000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20240101 156 1000000 true false = .nein ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20250101 130 1000000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20250101 131 1000000 true false = .nein ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20260101 110 1000000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20260101 111 1000000 true false = .nein ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20270101 100 1000000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20270101 101 1000000 true false = .nein ∧
    -- Art. 3 Abs. 4: einvernehmliche Abbedingung lässt abweichendes Entgelt zu
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20270101 250 1000000 true true = .ja := by
  decide

/-- Beidseitiger Grenzsatz für die **30-Sekunden-Taktung** nach Art. 9 Abs. 3:
    `30` Sekunden Mindestabrechnung zulässig, `31` Sekunden unzulässig; Einzelanruf-Anrechnung bei
    `0`, `1`, `29`, `30` und `31` Sekunden sowie Ablehnung eines 31-Sekunden-Takts trotz niedrigem
    Minutenpreis. -/
theorem art9_taktung_30_sekunden_grenzfall :
    sprachVorleistungsMindestdauerZulaessigArt9Abs3 30 = true ∧
    sprachVorleistungsMindestdauerZulaessigArt9Abs3 31 = false ∧
    abgerechneteSekundenEinzelanrufArt9 0 30 = 0 ∧
    abgerechneteSekundenEinzelanrufArt9 1 30 = 30 ∧
    abgerechneteSekundenEinzelanrufArt9 29 30 = 30 ∧
    abgerechneteSekundenEinzelanrufArt9 30 30 = 30 ∧
    abgerechneteSekundenEinzelanrufArt9 31 30 = 31 ∧
    sprachVorleistungsentgeltKonformArt9 20250101 19 60 30 false = .ja ∧
    sprachVorleistungsentgeltKonformArt9 20250101 19 60 31 false = .nein := by
  decide

/-- **Sprachfassungsabweichung Art. 10 Abs. 3 (DE vs. EN/FR):**
    Bei `1000` abgehenden und `1000` ankommenden SMS und `6,00 EUR` (`6000` Milli-EUR)
    Gesamteinnahmen im Jahr 2025 (Obergrenze `0,003 EUR/SMS`):
    * Unter **EN/FR** (`origination and transmission` / `départ et transmission`):
      `6000 / 1000 = 6 > 3` → **Verstoß (`.nein`)**;
    * Unter dem **deutschen Wortlaut** („abgehenden und ankommenden“):
      `6000 / 2000 = 3 ≤ 3` → scheinbar **konform (`.ja`)**, Verdoppelung des effektiven Preises
      pro abgehender SMS! -/
theorem art10_sprachfassungsabweichung_sms_nenner :
    smsVorleistungsentgeltKonformArt10 .enFrAbgehendUndUebermittelt 20250101 6000 1000 1000 0 false = .nein ∧
    smsVorleistungsentgeltKonformArt10 .deAbgehendUndAnkommend 20250101 6000 1000 1000 0 false = .ja := by
  decide

/-- **Einheitenbruch Art. 11 Abs. 1 (`Gigabyte`) vs. Art. 11 Abs. 3 (`Megabyte`) sowie Dezimal-
    vs. Binär-Grenze:**
    * Bei `1 024 000 KB` und `102 Cent` (`1,02 EUR`) im Jahr 2027 (Obergrenze `1,00 EUR/GB`):
      unter `.dezimalGigabyte` (`1,024 GB`) konform (`.ja`), unter `.binaerGibibyte`
      (`1 024 000 / 1 048 576 < 1 GiB`) bereits über der Obergrenze (`.nein`)!
    * Unter dem unveränderten Wortlaut des Art. 11 Abs. 3 (`.wortlautMegabyteDivisor`, Teilung
      durch Megabyte gegen den GB-Deckel) wäre selbst `100 000 Cent` (= `1 000 EUR` für `1 GB`!)
      rechnerisch zulässig (`.ja`), während `.dezimalGigabyte` es klar verwirft (`.nein`). -/
theorem art11_einheitenbruch_gb_mb_und_dezimal_binaer :
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20270101 102 1024000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .binaerGibibyte 20270101 102 1024000 true false = .nein ∧
    datenVorleistungsentgeltKonformArt11 .wortlautMegabyteDivisor 20270101 100000 1000000 true false = .ja ∧
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20270101 100000 1000000 true false = .nein ∧
    -- Nicht-kilobytegenaue Aggregation (z. B. Megabyte-Taktung) verstößt gegen Art. 11 Abs. 3
    datenVorleistungsentgeltKonformArt11 .dezimalGigabyte 20270101 100 1000000 false false = .nein := by
  decide

/-- Art. 12 und Art. 1 Abs. 4: Absolutes Entgeltverbot für Notrufe und Anruferstandort auf der
    Vorleistungsebene sowie 15.-Mai-Stichtagswechsel für Nicht-Euro-Obergrenzen. -/
theorem art12_notruf_und_art1_waehrungsstichtag :
    notrufVorleistungsentgeltKonformArt12 20250101 0 0 = .ja ∧
    notrufVorleistungsentgeltKonformArt12 20250101 1 0 = .nein ∧
    notrufVorleistungsentgeltKonformArt12 20250101 0 1 = .nein ∧
    notrufVorleistungsentgeltKonformArt12 20320701 0 0 = .offen ∧
    referenzJahrNichtEuroObergrenzenArt1Abs4 20230514 = some 2022 ∧
    referenzJahrNichtEuroObergrenzenArt1Abs4 20230515 = some 2023 ∧
    referenzJahrNichtEuroObergrenzenArt1Abs4 20260514 = some 2025 ∧
    referenzJahrNichtEuroObergrenzenArt1Abs4 20260515 = some 2026 := by
  decide

/-- Struktursatz (Degressivität / Monotonie): Für je zwei Stichtage `d1 ≤ d2` innerhalb der
    Geltungsdauer (`20220701` bis `20320630`) sind die Vorleistungsobergrenzen für Sprache, SMS
    und Daten monoton fallend. -/
theorem vorleistungsobergrenzen_monoton_fallend (d1 d2 : Nat)
    (h1 : verordnungInKraft d1 = true) (h2 : verordnungInKraft d2 = true) (hle : d1 ≤ d2) :
    (∀ c1 c2, sprachVorleistungsobergrenzeMilliEurArt9 d1 = some c1 →
              sprachVorleistungsobergrenzeMilliEurArt9 d2 = some c2 → c2 ≤ c1) ∧
    (∀ c1 c2, smsVorleistungsobergrenzeMilliEurArt10 d1 = some c1 →
              smsVorleistungsobergrenzeMilliEurArt10 d2 = some c2 → c2 ≤ c1) ∧
    (∀ c1 c2, datenVorleistungsobergrenzeCentProGbArt11 d1 = some c1 →
              datenVorleistungsobergrenzeCentProGbArt11 d2 = some c2 → c2 ≤ c1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro c1 c2 hc1 hc2
    simp only [sprachVorleistungsobergrenzeMilliEurArt9, stichtagStaffel2025, h1, h2,
      Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hc1 hc2
    by_cases hA : d1 < 20250101 <;> by_cases hB : d2 < 20250101 <;>
      simp only [hA, hB, ↓reduceIte, Option.some.injEq] at hc1 hc2 <;> omega
  · intro c1 c2 hc1 hc2
    simp only [smsVorleistungsobergrenzeMilliEurArt10, stichtagStaffel2025, h1, h2,
      Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hc1 hc2
    by_cases hA : d1 < 20250101 <;> by_cases hB : d2 < 20250101 <;>
      simp only [hA, hB, ↓reduceIte, Option.some.injEq] at hc1 hc2 <;> omega
  · intro c1 c2 hc1 hc2
    simp only [datenVorleistungsobergrenzeCentProGbArt11, stichtagDatenStaffel2023,
      stichtagDatenStaffel2024, stichtagStaffel2025, stichtagDatenStaffel2026,
      stichtagDatenStaffel2027, h1, h2, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hc1 hc2
    have hVal : ∀ d c,
        (if d < 20230101 then some 200
         else if d < 20240101 then some 180
         else if d < 20250101 then some 155
         else if d < 20260101 then some 130
         else if d < 20270101 then some 110
         else some 100) = some c →
        (d < 20230101 ∧ c = 200) ∨
        (20230101 ≤ d ∧ d < 20240101 ∧ c = 180) ∨
        (20240101 ≤ d ∧ d < 20250101 ∧ c = 155) ∨
        (20250101 ≤ d ∧ d < 20260101 ∧ c = 130) ∨
        (20260101 ≤ d ∧ d < 20270101 ∧ c = 110) ∨
        (20270101 ≤ d ∧ c = 100) := by
      intro d c hc
      by_cases p1 : d < 20230101
      · simp only [p1, ↓reduceIte, Option.some.injEq] at hc; omega
      · by_cases p2 : d < 20240101
        · simp only [p1, p2, ↓reduceIte, Option.some.injEq] at hc; omega
        · by_cases p3 : d < 20250101
          · simp only [p1, p2, p3, ↓reduceIte, Option.some.injEq] at hc; omega
          · by_cases p4 : d < 20260101
            · simp only [p1, p2, p3, p4, ↓reduceIte, Option.some.injEq] at hc; omega
            · by_cases p5 : d < 20270101
              · simp only [p1, p2, p3, p4, p5, ↓reduceIte, Option.some.injEq] at hc; omega
              · simp only [p1, p2, p3, p4, p5, ↓reduceIte, Option.some.injEq] at hc; omega
    have hv1 := hVal d1 c1 hc1
    have hv2 := hVal d2 c2 hc2
    omega

end EuLawLean.Roaming
