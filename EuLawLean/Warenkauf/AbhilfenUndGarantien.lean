import EuLawLean.Warenkauf.HaftungUndBeweislast

/-!
# Warenkaufrichtlinie: Abhilfen, Unentgeltlichkeit, Preisminderung, Vertragsbeendigung, Garantien, Rückgriff und zwingender Charakter (Art. 13–18, Art. 21 RL (EU) 2019/771)

Fassung: Konsolidierte Fassung vom 31. 7. 2026 (`02019L0771-20260731`), Richtlinie (EU) 2019/771
des Europäischen Parlaments und des Rates vom 20. Mai 2019 über bestimmte vertragsrechtliche Aspekte
des Warenkaufs, geändert durch Art. 16 Nr. 3 und 4 der Recht-auf-Reparatur-Richtlinie (EU) 2024/1799
vom 13. Juni 2024 (`32024L1799`, anwendbar für Kaufverträge ab dem 31. Juli 2026 gemäß Art. 21
RL (EU) 2024/1799).

Modelliert:
* Art. 13 Abs. 1–7 (einschließlich R2R-Änderung Art. 13 Abs. 2a ab 31. Juli 2026):
  - Abs. 1–2: zweistufige Abhilfehierarchie und Wahlrecht des Verbrauchers zwischen Nachbesserung
    und Ersatzlieferung vorbehaltlich Unmöglichkeit oder relativer unverhältnismäßiger Kosten;
  - Abs. 2a (R2R): vor Erbringung der Abhilfe bestehende Pflicht des Verkäufers, den Verbraucher
    über das Wahlrecht zwischen Nachbesserung und Ersatzlieferung sowie über die mögliche
    12-monatige Haftungsverlängerung nach Art. 10 Abs. 2a zu informieren (einschließlich ehrlicher
    Modellierung des Fehlens einer eigenen zivilrechtlichen Sanktionsnorm bei Pflichtverstoß);
  - Abs. 3: Totalverweigerungsrecht des Verkäufers bei Unmöglichkeit oder absoluter
    Unverhältnismäßigkeit beider primären Abhilfen;
  - Abs. 4 Buchst. a–d: abschließende vier Tatbestände für den Übergang zu Preisminderung (Art. 15)
    oder Vertragsbeendigung (Art. 16);
  - Abs. 5: Ausschluss der Vertragsbeendigung (nicht der Preisminderung) bei nur geringfügiger
    Vertragswidrigkeit samt gesetzlicher Beweislast des Verkäufers für die Geringfügigkeit (im
    Non-liquet bleibt die Vertragsbeendigung daher zulässig);
  - Abs. 6–7: Zurückbehaltungsrecht am ausstehenden Preis und mitgliedstaatliche Öffnungsklausel
    für Beiträge des Verbrauchers zur Vertragswidrigkeit (Mitverschulden).
* Art. 14 Abs. 1–4 (einschließlich R2R-Änderung Art. 14 Abs. 1 UAbs. 2 und 3):
  - Abs. 1 UAbs. 1: Unentgeltlichkeit (Art. 2 Nr. 14), angemessene Frist, keine erheblichen
    Unannehmlichkeiten;
  - Abs. 1 UAbs. 2 (R2R): freiwillige („kann“), aber bei Bereitstellung zwingend unentgeltliche
    Leihware (auch überholte Ware) während der Nachbesserung;
  - Abs. 1 UAbs. 3 (R2R): Bereitstellung einer überholten Ware als Ersatzlieferung nur auf
    ausdrücklichen Wunsch des Verbrauchers;
  - Abs. 2–4: Rücknahme ersetzter Waren auf Kosten des Verkäufers, Ausbau- und Wiedereinbaupflicht
    (oder Kostenübernahme) bei zweckgerechter Montage vor Offenbarwerden des Mangels sowie
    absoluter Ausschluss einer Nutzungsentschädigung für ersetzte Waren (Abs. 4).
* Art. 15: anteilige Preisminderung im exakten Verhältnis des verminderten Werts zum vertragsgemäßen
  Wert (ohne pauschalierte Rundung).
* Art. 16 Abs. 1–3: Vertragsbeendigung durch Erklärung (Abs. 1), Teilbeendigung und Erstreckung auf
  zusammen erworbene Waren bei Unzumutbarkeit des Behaltens (Abs. 2), Rückgabe auf Kosten des
  Verkäufers sowie Erstattungsfälligkeit sobald der Verkäufer die Waren erhält oder der Verbraucher
  einen Rücksendungsnachweis erbringt (Abs. 3). Anders als Art. 13 Abs. 1 RL 2011/83/EU (VRRL) und
  Art. 18 Abs. 1 RL (EU) 2019/770 (Digitale-Inhalte-RL) normiert Art. 16 Abs. 3 RL (EU) 2019/771
  **keine unionsrechtliche 14-Tage-Rückerstattungsfrist**, sondern überlässt die Modalitäten der
  Rückgabe und Erstattung den Mitgliedstaaten (Art. 16 Abs. 3 UAbs. 2).
* Art. 17 Abs. 1–4: Verbindlichkeit gewerblicher Garantien, direkter Anspruch gegen den Hersteller
  auf Nachbesserung oder Ersatzlieferung gemäß Art. 14 während der gesamten Dauer einer
  gewerblichen *Haltbarkeitsgarantie* des Herstellers (Abs. 1 UAbs. 1 Satz 2), Vorrang günstigerer
  unberichtigter Werbung vor der Garantieerklärung (Abs. 1 UAbs. 2), Form- und Informationspflichten
  (Abs. 2) sowie Fortbestand der Bindungswirkung trotz Verstoßes gegen Abs. 2 (Abs. 3).
* Art. 18: Rückgriffsrecht des Verkäufers in der Lieferkette (einschließlich bei unterlassenen
  Aktualisierungen nach Art. 7 Abs. 3), während Schuldnerauswahl und Modalitäten dem nationalen
  Recht vorbehalten bleiben.
* Art. 21 Abs. 1–2: zwingender Charakter zum Schutz des Verbrauchers vor Kenntnisgabe der
  Vertragswidrigkeit (vorbehaltlich ausdrücklicher Richtlinienausnahmen wie Art. 7 Abs. 5 und
  Art. 10 Abs. 6) sowie Zulässigkeit günstigerer Vertragsbedingungen.

Lesarten:
* `LesartVerstossArt13Abs2a`: Da weder Art. 13 Abs. 2a noch Art. 15 RL (EU) 2024/1799 eine
  spezifische zivilrechtliche Folge für die unterlassene Wahlrechts- und Verlängerungsbelehrung
  festlegen, bleibt die konkrete Sanktion nationalem Durchsetzungsrecht (Art. 19) bzw. nationalem
  Schadensersatzrecht (Art. 3 Abs. 6) überlassen (`nationalNachArt19Offen`); nur unter einer
  weitergehenden teleologischen Lesart käme ein Nachholungs- oder Umwahlrecht in Betracht.

Nicht modelliert:
* Konkrete Berechnung von Schadensersatzansprüchen (Art. 3 Abs. 6) sowie nationale
  Vollstreckungs-, Verbandsklage- und Behördenmaßnahmen nach Art. 19 und Art. 20.
* Einzelheiten nationaler Modalitäten für Zurückbehaltungsrecht (Art. 13 Abs. 6 Satz 2),
  Mitverschulden (Art. 13 Abs. 7), Rückgabe und Erstattung (Art. 16 Abs. 3 UAbs. 2),
  Garantiesprachen (Art. 17 Abs. 4) und Lieferkettenregress (Art. 18 Satz 2).
-/

namespace EuLawLean.Warenkauf

open EuLawLean

/-! ## Wörtliche Zitate (`02019L0771-20260731`) -/

def art2_12 : Zitat := zitat "02019L0771-20260731" "Art. 2 Nr. 12"
  "„gewerbliche Garantie“ jede dem Verbraucher gegenüber zusätzlich zur gesetzlichen \
  Gewährleistung eingegangene Verpflichtung des Verkäufers oder eines Herstellers \
  (Garantiegebers), den Kaufpreis zu erstatten oder die Waren zu ersetzen, nachzubessern oder in \
  sonstiger Weise Abhilfe zu schaffen, falls sie nicht die Eigenschaften aufweisen oder andere \
  nicht mit der Vertragsmäßigkeit verbundene Anforderungen erfüllen sollten, die in der \
  Garantieerklärung oder der einschlägigen Werbung, wie sie bei oder vor Abschluss des Vertrags \
  verfügbar war, beschrieben sind;"

def art2_14 : Zitat := zitat "02019L0771-20260731" "Art. 2 Nr. 14"
  "„unentgeltlich“ ohne die für die Herstellung des vertragsgemäßen Zustands der Waren, \
  insbesondere Versand-, Beförderungs-, Arbeits- oder Materialkosten notwendigen Kosten;"

def art13_1 : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 1"
  "Bei Vertragswidrigkeit ist der Verbraucher berechtigt, unter den in diesem Artikel genannten \
  Bedingungen entweder die Herstellung des vertragsgemäßen Zustands der Waren zu verlangen oder \
  eine anteilige Minderung des Preises zu erhalten oder aber den Vertrag zu beenden."

def art13_2 : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 2"
  "Für die Herstellung des vertragsgemäßen Zustands der Waren kann der Verbraucher zwischen \
  Nachbesserung und Ersatzlieferung wählen, es sei denn, die gewählte Abhilfe wäre unmöglich oder \
  würde dem Verkäufer im Vergleich zu der anderen Abhilfemöglichkeit unverhältnismäßig hohe Kosten \
  verursachen, und zwar unter Berücksichtigung aller Umstände, wie unter anderem a) des Werts, den \
  die Waren hätten, wenn sie vertragsgemäß wären, b) der Bedeutung der Vertragswidrigkeit, und c) \
  des Umstands, ob die alternative Abhilfe ohne erhebliche Unannehmlichkeiten für den Verbraucher \
  durchgeführt werden kann."

def art13_2a : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 2a"
  "Bevor der Verkäufer die Abhilfe erbringt, um den vertragsgemäßen Zustand der Ware herzustellen, \
  informiert er den Verbraucher über das Recht des Verbrauchers, zwischen Nachbesserung und \
  Ersatzlieferung zu wählen, sowie über die mögliche Verlängerung des Haftungszeitraums nach \
  Artikel 10 Absatz 2a."

def art13_3 : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 3"
  "Der Verkäufer kann die Herstellung des vertragsgemäßen Zustands der Waren verweigern, wenn ihm \
  sowohl Nachbesserung als auch Ersatzlieferung unter Berücksichtigung aller Umstände, \
  einschließlich der in Absatz 2 Buchstaben a und b genannten, unmöglich wären oder \
  unverhältnismäßige Kosten verursachen würden."

def art13_4 : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 4"
  "Der Verbraucher hat entweder Anspruch auf eine anteilige Minderung des Preises nach Maßgabe des \
  Artikels 15 oder auf die Beendigung des Kaufvertrags nach Maßgabe des Artikels 16, wenn einer \
  der folgenden Fälle vorliegt: a) Der Verkäufer hat die Nachbesserung oder die Ersatzlieferung \
  nicht vorgenommen oder hat gegebenenfalls die Nachbesserung oder die Ersatzlieferung nicht im \
  Einklang mit Artikel 14 Absatz 2 und Absatz 3 vorgenommen oder aber der Verkäufer hat die \
  Herstellung des vertragsgemäßen Zustands der Waren nach Absatz 3 des vorliegenden Artikels \
  verweigert; b) eine Vertragswidrigkeit tritt auf, obwohl der Verkäufer versucht hat, den \
  vertragsgemäßen Zustand der Waren herzustellen; c) die Vertragswidrigkeit ist derart \
  schwerwiegend, dass eine sofortige Preisminderung oder eine Beendigung des Kaufvertrags \
  gerechtfertigt ist; oder d) der Verkäufer hat erklärt oder es ist nach den Umständen \
  offensichtlich, dass er den vertragsgemäßen Zustand der Waren nicht innerhalb einer angemessenen \
  Frist oder nicht ohne erhebliche Unannehmlichkeiten für den Verbraucher herstellen wird."

def art13_5 : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 5"
  "Der Verbraucher hat keinen Anspruch auf die Beendigung des Vertrags, wenn die Vertragswidrigkeit \
  nur geringfügig ist. Die Beweislast dafür, ob es sich um eine geringfügige Vertragswidrigkeit \
  handelt trägt der Verkäufer."

def art13_6 : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 6"
  "Der Verbraucher ist berechtigt, die Zahlung eines ausstehenden Teiles des Preises oder eines \
  Teils davon so lange zurückzuhalten, bis der Verkäufer seine Verpflichtungen nach dieser \
  Richtlinie erfüllt hat. Die Mitgliedstaaten können die Bedingungen und Modalitäten festlegen, \
  unter denen der Verbraucher die Zahlung zurückhalten kann."

def art13_7 : Zitat := zitat "02019L0771-20260731" "Art. 13 Abs. 7"
  "Die Mitgliedstaaten können regeln, ob und in welchem Umfang ein Beitrag des Verbrauchers zu der \
  Vertragswidrigkeit dessen Recht auf Abhilfe beeinträchtigt."

def art14_1 : Zitat := zitat "02019L0771-20260731" "Art. 14 Abs. 1"
  "Eine Nachbesserung oder die Ersatzlieferung wird wie folgt vorgenommen: a) unentgeltlich; b) \
  innerhalb einer angemessenen Frist ab dem Zeitpunkt, zu dem der Verbraucher den Verkäufer über \
  die Vertragswidrigkeit unterrichtet hat; c) ohne erhebliche Unannehmlichkeiten für den \
  Verbraucher, wobei die Art der Waren sowie der Zweck, für den der Verbraucher die Waren \
  benötigt, zu berücksichtigen sind."

def art14_1_leihgabe : Zitat := zitat "02019L0771-20260731" "Art. 14 Abs. 1"
  "Während der Nachbesserung kann der Verkäufer, abhängig von den besonderen Eigenschaften der \
  entsprechenden Warenkategorie, insbesondere dem Bedarf des Verbrauchers, solche Waren ständig \
  verfügbar zu haben, dem Verbraucher unentgeltlich eine Ersatzware, auch eine überholte Ware, als \
  Leihgabe zur Verfügung stellen."

def art14_1_ueberholt : Zitat := zitat "02019L0771-20260731" "Art. 14 Abs. 1"
  "Der Verkäufer kann, auf ausdrücklichen Wunsch des Verbrauchers, zur Erfüllung seiner \
  Verpflichtung, die Ware zu ersetzen, eine überholte Ware bereitstellen."

def art14_2 : Zitat := zitat "02019L0771-20260731" "Art. 14 Abs. 2"
  "Hat die Abhilfe der Vertragswidrigkeit durch Nachbesserung der Waren oder durch Ersatzlieferung \
  zu erfolgen, so stellt der Verbraucher dem Verkäufer die Waren zur Verfügung. Der Verkäufer nimmt \
  die ersetzten Waren auf seine Kosten zurück."

def art14_3 : Zitat := zitat "02019L0771-20260731" "Art. 14 Abs. 3"
  "Erfordert die Nachbesserung die Entfernung von Waren, die entsprechend ihrer Art und ihrem Zweck \
  montiert oder installiert wurden, bevor die Vertragswidrigkeit offenbar wurde, oder sind solche \
  Waren zu ersetzen, so umfasst die Pflicht zur Nachbesserung oder Ersatzlieferung die Entfernung \
  der nicht vertragsgemäßen Waren und die Montage oder Installierung der Ersatzwaren oder der \
  nachgebesserten Waren oder die Übernahme der Kosten dieser Entfernung und Montage oder \
  Installierung."

def art14_4 : Zitat := zitat "02019L0771-20260731" "Art. 14 Abs. 4"
  "Der Verbraucher ist nicht verpflichtet, für die normale Verwendung der ersetzten Waren in der \
  Zeit vor ihrer Ersetzung zu zahlen."

def art15_minderung : Zitat := zitat "02019L0771-20260731" "Art. 15"
  "Die Preisminderung bemisst sich nach dem Verhältnis, in dem der verminderte Wert der vom \
  Verbraucher entgegengenommenen Waren zu dem Wert steht, den die Waren gehabt hätten, wenn sie \
  vertragsgemäß gewesen wären."

def art16_1 : Zitat := zitat "02019L0771-20260731" "Art. 16 Abs. 1"
  "Der Verbraucher übt sein Recht auf Beendigung des Kaufvertrags durch eine Erklärung an den \
  Verkäufer aus die seinen Entschluss zur Beendigung des Kaufvertrags zum Ausdruck bringt."

def art16_2 : Zitat := zitat "02019L0771-20260731" "Art. 16 Abs. 2"
  "Bezieht sich die Vertragswidrigkeit nur auf einen Teil der aufgrund des Kaufvertrags gelieferten \
  Waren und besteht ein Grund für die Beendigung des Kaufvertrags nach Artikel 13, so kann der \
  Verbraucher den Kaufvertrag nur in Bezug auf diese Waren beenden, sowie in Bezug auf andere \
  Waren, die er zusammen mit den nicht vertragsgemäßen Waren erworben hat, sofern vom Verbraucher \
  nicht vernünftigerweise erwartet werden kann, dass er akzeptiert, nur die vertragsgemäßen Waren \
  zu behalten."

def art16_3 : Zitat := zitat "02019L0771-20260731" "Art. 16 Abs. 3"
  "Beendet der Verbraucher den Kaufvertrag insgesamt oder in Bezug auf einen Teil der gelieferten \
  Waren gemäß Absatz 2, gilt Folgendes: a) Der Verbraucher hat dem Verkäufer die Waren auf dessen \
  Kosten zurückzugeben, und b) der Verkäufer hat dem Verbraucher den für die Waren gezahlten Preis \
  zu erstatten, sobald er die Waren erhält oder der Verbraucher einen Nachweis erbringt, dass er \
  die Waren zurückgesandt hat. Für die Zwecke dieses Absatzes können die Mitgliedstaaten die \
  Modalitäten der Rückgabe und Erstattung festlegen."

def art17_1 : Zitat := zitat "02019L0771-20260731" "Art. 17 Abs. 1"
  "Jede gewerbliche Garantie ist für den Garantiegeber zu den Bedingungen verbindlich, die in der \
  entsprechenden Garantieerklärung und einschlägiger Werbung, die zum Zeitpunkt des Vertragsschlusses \
  oder davor verfügbar war, angegeben sind. Zu den Bedingungen, die in diesem Artikel festgelegt \
  sind, und unbeschadet sonstiger anwendbarer Vorschriften der Union oder des nationalen Rechts \
  haftet der Hersteller in dem Fall, dass der Hersteller dem Verbraucher eine gewerbliche \
  Haltbarkeitsgarantie für bestimmte Waren für einen bestimmten Zeitraum anbietet, dem Verbraucher \
  direkt während des gesamten Zeitraums der gewerblichen Haltbarkeitsgarantie auf Nachbesserung der \
  Waren oder Ersatzlieferung gemäß Artikel 14."

def art17_1_uabs2 : Zitat := zitat "02019L0771-20260731" "Art. 17 Abs. 1"
  "Sind die in der Garantieerklärung genannten Bedingungen weniger vorteilhaft für den Verbraucher \
  als die in der einschlägigen Werbung angegebenen, ist die gewerbliche Garantie zu den in der \
  Werbung für diese Garantie angegebenen Bedingungen verbindlich, es sei denn die einschlägige \
  Werbung wurde vor Abschluss des Vertrags in der gleichen oder einer vergleichbaren Weise \
  berichtigt, in der sie gemacht wurde."

def art17_2 : Zitat := zitat "02019L0771-20260731" "Art. 17 Abs. 2"
  "Die Garantieerklärung wird dem Verbraucher auf einem dauerhaften Datenträger spätestens zum \
  Zeitpunkt der Lieferung der Waren zur Verfügung gestellt. Die Garantieerklärung muss in klarer \
  und verständlicher Sprache formuliert sein."

def art17_3 : Zitat := zitat "02019L0771-20260731" "Art. 17 Abs. 3"
  "Die gewerbliche Garantie bindet den Garantiegeber auch dann, wenn die Anforderungen des Absatzes \
  2 nicht eingehalten werden."

def art18_rueckgriff : Zitat := zitat "02019L0771-20260731" "Art. 18"
  "Haftet der Verkäufer dem Verbraucher aufgrund einer Vertragswidrigkeit infolge eines Handelns \
  oder Unterlassens einer Person in vorhergehenden Gliedern der Vertragskette, einschließlich des \
  Unterlassens, Aktualisierungen für Waren mit digitalen Elementen gemäß Artikel 7 Absatz 3 zur \
  Verfügung zu stellen, ist der Verkäufer berechtigt, bei den oder dem innerhalb der Vertragskette \
  Haftenden Rückgriff zu nehmen. Bei welcher Person der Verkäufer Rückgriff nehmen kann, sowie die \
  diesbezüglichen Maßnahmen und Bedingungen für die Geltendmachung der Rückgriffsansprüche bestimmt \
  das nationale Recht."

def art21_1 : Zitat := zitat "02019L0771-20260731" "Art. 21 Abs. 1"
  "Sofern diese Richtlinie nichts anderes bestimmt, ist jede vertragliche Vereinbarung, die die \
  Anwendung nationaler Maßnahmen zur Umsetzung dieser Richtlinie zum Nachteil des Verbrauchers \
  ausschließt, davon abweicht oder deren Wirkungen abändert, bevor der Verbraucher dem Verkäufer \
  die Vertragswidrigkeit der Waren zur Kenntnis gebracht hat, für den Verbraucher nicht bindend."

def art21_2 : Zitat := zitat "02019L0771-20260731" "Art. 21 Abs. 2"
  "Diese Richtlinie hindert den Verkäufer nicht daran, dem Verbraucher Vertragsbedingungen \
  anzubieten, die über den in dieser Richtlinie vorgesehenen Schutz hinausgehen."

/-! ## Art. 13: Primäre Abhilfen, Informationspflicht (R2R) und Übergang zu Sekundärabhilfen -/

/-- Primäre Abhilfeart nach Art. 13 Abs. 2. -/
inductive PrimaerAbhilfe where
  | nachbesserung
  | ersatzlieferung
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Wahlrechts nach Art. 13 Abs. 2 und des Verweigerungsrechts nach
    Art. 13 Abs. 3. -/
structure PrimaerAbhilfeLageArt13 where
  gewaehlt : PrimaerAbhilfe
  nachbesserungUnmoeglich : Bool
  ersatzlieferungUnmoeglich : Bool
  /-- Relative Unverhältnismäßigkeit der gewählten Abhilfe im Vergleich zur anderen Abhilfe
      unter Berücksichtigung von Art. 13 Abs. 2 Buchst. a–c (`none` = Wertung offen). -/
  gewaehlteRelativUnverhaeltnismaessig : Option Bool
  /-- Absolute Unverhältnismäßigkeit beider Abhilfen (Art. 13 Abs. 3; `none` = Wertung offen). -/
  beideAbsolutUnverhaeltnismaessig : Option Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 2: Hat der Verbraucher Anspruch auf die von ihm gewählte primäre Abhilfe
    (Nachbesserung oder Ersatzlieferung)? -/
def anspruchAufGewaehlteAbhilfeArt13Abs2 (l : PrimaerAbhilfeLageArt13) : Ergebnis :=
  let gewaehlteUnmoeglich :=
    match l.gewaehlt with
    | .nachbesserung => l.nachbesserungUnmoeglich
    | .ersatzlieferung => l.ersatzlieferungUnmoeglich
  if gewaehlteUnmoeglich then .nein
  else match l.beideAbsolutUnverhaeltnismaessig with
    | some true => .nein
    | _ =>
      match l.gewaehlteRelativUnverhaeltnismaessig with
      | some true => .nein
      | some false =>
        match l.beideAbsolutUnverhaeltnismaessig with
        | some false => .ja
        | _ => .offen
      | none => .offen

/-- Art. 13 Abs. 3: Darf der Verkäufer die Herstellung des vertragsgemäßen Zustands insgesamt
    verweigern (sowohl Nachbesserung als auch Ersatzlieferung unmöglich oder absolut
    unverhältnismäßig)? -/
def verkaeuferDarfHerstellungVerweigernArt13Abs3 (l : PrimaerAbhilfeLageArt13) : Ergebnis :=
  if l.nachbesserungUnmoeglich && l.ersatzlieferungUnmoeglich then .ja
  else match l.beideAbsolutUnverhaeltnismaessig with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 13 Abs. 2a (R2R-Änderung ab 31. Juli 2026): Sachverhalt zur vorab bestehenden
    Informationspflicht des Verkäufers vor Erbringung der Abhilfe. -/
structure InfoPflichtLageArt13Abs2a where
  vertragsschluss : DatumZahl
  lesartR2R : LesartStichtagR2R
  /-- Wurde die Information *vor* Erbringung der Abhilfe erteilt? -/
  vorAbhilfeErbringung : Bool
  /-- Wurde über das Wahlrecht zwischen Nachbesserung und Ersatzlieferung informiert? -/
  ueberWahlrechtInformiert : Bool
  /-- Wurde über die mögliche Verlängerung des Haftungszeitraums nach Art. 10 Abs. 2a informiert? -/
  ueberVerlaengerungArt10Abs2aInformiert : Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 2a (R2R): Hat der Verkäufer die ab 31. Juli 2026 geltende Informationspflicht vor
    Abhilfeerbringung erfüllt?
    * Vor dem R2R-Stichtag besteht die Pflicht des Art. 13 Abs. 2a nicht (`.ja` i. S. v. kein
      Verstoß gegen Art. 13 Abs. 2a).
    * Ab dem R2R-Stichtag sind alle drei Elemente (vorherige Erteilung, Wahlrecht, mögliche
      12-Monats-Verlängerung) kumulativ erforderlich. -/
def infoPflichtArt13Abs2aErfuellt (i : InfoPflichtLageArt13Abs2a) : Ergebnis :=
  if !r2rAenderungAnwendbar i.lesartR2R i.vertragsschluss then .ja
  else if i.vorAbhilfeErbringung &&
          i.ueberWahlrechtInformiert &&
          i.ueberVerlaengerungArt10Abs2aInformiert then
    .ja
  else
    .nein

/-- Lesart zu den zivilrechtlichen Rechtsfolgen einer Verletzung von Art. 13 Abs. 2a:
    Weder Art. 13 Abs. 2a noch Art. 13 Abs. 4 noch Art. 15 RL (EU) 2024/1799 ordnen eine spezifische
    unionsrechtliche Zivilsanktion an (etwa keine automatische Haftungsverlängerung oder sofortiges
    Rücktrittsrecht):
    * `wortlautKeineDirekteAbs4Folge`: Art. 13 Abs. 4 Buchst. a–d enthält den Verstoß gegen Abs. 2a
      nicht als eigenen Übergangstatbestand (`.nein`).
    * `nationalNachArt19Offen`: Ob und welche Sanktionen (etwa Schadensersatz nach Art. 3 Abs. 6
      oder nationale Durchsetzungsmaßnahmen nach Art. 19) eingreifen, bestimmt das nationale Recht
      (`.offen`). -/
inductive LesartVerstossArt13Abs2a where
  | wortlautKeineDirekteAbs4Folge
  | nationalNachArt19Offen
deriving DecidableEq, Repr

/-- Begründet allein ein Verstoß gegen die Informationspflicht des Art. 13 Abs. 2a eine
    unionsrechtliche Zivilsanktion (Übergang nach Art. 13 Abs. 4 bzw. nationale Folge nach
    Art. 19 / Art. 3 Abs. 6)? -/
def rechtsfolgeVerstossArt13Abs2a (lesart : LesartVerstossArt13Abs2a)
    (infoPflichtVerletzt : Bool) : Ergebnis :=
  if !infoPflichtVerletzt then .nein
  else match lesart with
    | .wortlautKeineDirekteAbs4Folge => .nein
    | .nationalNachArt19Offen => .offen

/-- Art. 13 Abs. 4 Buchst. a–d: Voraussetzungen für den Übergang zu Preisminderung (Art. 15) oder
    Vertragsbeendigung (Art. 16). -/
structure SekundaerAbhilfeLageArt13Abs4 where
  /-- Buchst. a: Verkäufer hat Nachbesserung/Ersatzlieferung nicht oder nicht im Einklang mit
      Art. 14 Abs. 2–3 vorgenommen oder nach Art. 13 Abs. 3 verweigert. -/
  fallA_nichtOderFehlerhaftOderVerweigert : Bool
  /-- Buchst. b: Vertragswidrigkeit tritt trotz Herstellungsversuchs des Verkäufers auf. -/
  fallB_mangelTrotzVersuch : Bool
  /-- Buchst. c: Vertragswidrigkeit derart schwerwiegend, dass sofortige Minderung oder Beendigung
      gerechtfertigt ist (`none` = Wertung offen). -/
  fallC_schwerwiegendSofort : Option Bool
  /-- Buchst. d: Verkäufer hat erklärt oder es ist offensichtlich, dass er nicht binnen
      angemessener Frist oder nicht ohne erhebliche Unannehmlichkeiten abhelfen wird. -/
  fallD_offensichtlichNichtFristgerecht : Option Bool
  /-- Art. 13 Abs. 5: Hat der *Verkäufer* bewiesen, dass die Vertragswidrigkeit nur geringfügig
      ist? Nach Satz 2 trägt der Verkäufer die Beweislast; ein Non-liquet (`none`) geht zulasten
      des Verkäufers und schließt die Vertragsbeendigung *nicht* aus! -/
  geringfuegigDurchVerkaeuferBewiesen : Option Bool
deriving DecidableEq, Repr

/-- Interne Prüfung, ob mindestens einer der vier Übergangstatbestände des Art. 13 Abs. 4 vorliegt. -/
def uebergangsGrundArt13Abs4 (s : SekundaerAbhilfeLageArt13Abs4) : Ergebnis :=
  if s.fallA_nichtOderFehlerhaftOderVerweigert ||
     s.fallB_mangelTrotzVersuch ||
     s.fallC_schwerwiegendSofort == some true ||
     s.fallD_offensichtlichNichtFristgerecht == some true then
    .ja
  else if s.fallC_schwerwiegendSofort == some false &&
          s.fallD_offensichtlichNichtFristgerecht == some false then
    .nein
  else
    .offen

/-- Art. 13 Abs. 4 i. V. m. Art. 15: Hat der Verbraucher Anspruch auf anteilige Preisminderung?
    Beachte: Die Geringfügigkeitssperre des Art. 13 Abs. 5 gilt *nicht* für die Preisminderung! -/
def anspruchPreisminderungArt13Abs4 (s : SekundaerAbhilfeLageArt13Abs4) : Ergebnis :=
  uebergangsGrundArt13Abs4 s

/-- Art. 13 Abs. 4 und Abs. 5 i. V. m. Art. 16: Hat der Verbraucher Anspruch auf Beendigung des
    Kaufvertrags?
    * Nur wenn der Verkäufer die Geringfügigkeit der Vertragswidrigkeit beweist (`some true`),
      ist die Vertragsbeendigung nach Art. 13 Abs. 5 ausgeschlossen (`.nein`).
    * Bei `some false` *und* bei `none` (Beweislast des Verkäufers nach Art. 13 Abs. 5 Satz 2:
      Geringfügigkeit nicht bewiesen!) greift die Sperre nicht, sodass bei vorliegendem
      Übergangsgrund nach Abs. 4 Anspruch auf Vertragsbeendigung besteht (`.ja`). -/
def anspruchVertragsbeendigungArt13Abs4Und5 (s : SekundaerAbhilfeLageArt13Abs4) : Ergebnis :=
  match s.geringfuegigDurchVerkaeuferBewiesen with
  | some true => .nein
  | _ => uebergangsGrundArt13Abs4 s

/-! ## Art. 14: Unentgeltlichkeit, R2R-Leihware & überholte Ware, Ausbau/Wiedereinbau, Nutzungsersatz -/

/-- Art. 14 Abs. 1 UAbs. 1 Buchst. a i. V. m. Art. 2 Nr. 14: Entspricht die Durchführung von
    Nachbesserung oder Ersatzlieferung dem Gebot der Unentgeltlichkeit?
    Verlangt der Verkäufer vom Verbraucher Kosten (insbesondere Versand-, Beförderungs-, Arbeits-
    oder Materialkosten; `hatKostenVerlangt = true`), verstößt dies gegen Art. 14 Abs. 1 Buchst. a
    (`.nein`); bei kostenfreier Abhilfe (`false`) ist das Unentgeltlichkeitsgebot gewahrt (`.ja`). -/
def abhilfeUnentgeltlichkeitsKonformArt14 (hatKostenVerlangt : Bool) : Ergebnis :=
  if hatKostenVerlangt then .nein else .ja

/-- Art. 14 Abs. 1 UAbs. 2 (R2R): Besteht ein zwingender unionsrechtlicher Anspruch des
    Verbrauchers auf Bereitstellung einer Leihware während der Nachbesserung?
    Nein (`.nein`), da Art. 14 Abs. 1 UAbs. 2 ausdrücklich eine Kann-Vorschrift ist („kann der
    Verkäufer ... als Leihgabe zur Verfügung stellen“). Stellt der Verkäufer eine Leihware zur
    Verfügung, darf er hierfür jedoch kein Entgelt verlangen („unentgeltlich“). -/
def anspruchAufLeihwareArt14Abs1Uabs2 : Ergebnis := .nein

/-- Art. 14 Abs. 1 UAbs. 2 (R2R): Entspricht eine während der Nachbesserung als Leihgabe
    bereitgestellte Ersatzware dem Gebot der Unentgeltlichkeit?
    Wird ein Entgelt verlangt (`entgeltVerlangt = true`), ist dies unzulässig (`.nein`); bei
    unentgeltlicher Leihgabe (`false`) ist Art. 14 Abs. 1 UAbs. 2 gewahrt (`.ja`). -/
def leihwareUnentgeltlichkeitsKonformArt14 (entgeltVerlangt : Bool) : Ergebnis :=
  if entgeltVerlangt then .nein else .ja

/-- Art. 14 Abs. 1 UAbs. 3 (R2R): Darf der Verkäufer zur Erfüllung seiner Ersatzlieferungspflicht
    eine überholte Ware bereitstellen?
    * Vor dem R2R-Stichtag (`!r2rAenderungAnwendbar`) war die Bereitstellung einer überholten Ware
      als Ersatzlieferung in der RL (EU) 2019/771 nicht ausdrücklich geregelt; eine einvernehmliche
      Vereinbarung nach Kenntnisgabe des Mangels blieb nach Art. 21 Abs. 1 möglich (`.offen`).
    * Ab dem R2R-Stichtag ist die Bereitstellung einer überholten Ersatzware ausdrücklich nur
      **auf ausdrücklichen Wunsch des Verbrauchers** zulässig (`true` → `.ja`, `false` → `.nein`). -/
def ueberholteErsatzwareZulaessigArt14 (lesart : LesartStichtagR2R) (vertragsschluss : DatumZahl)
    (ausdruecklicherWunschVerbraucher : Bool) : Ergebnis :=
  if !r2rAenderungAnwendbar lesart vertragsschluss then .offen
  else if ausdruecklicherWunschVerbraucher then .ja
  else .nein

/-- Art. 14 Abs. 3: Sachverhalt zur Ausbau- und Wiedereinbaupflicht. -/
structure EinbauLageArt14Abs3 where
  /-- Wurde die Ware entsprechend ihrer Art und ihrem Zweck montiert oder installiert? -/
  zweckgerechtMontiertOderInstalliert : Bool
  /-- Erfolgte die Montage/Installierung *bevor* die Vertragswidrigkeit offenbar wurde? -/
  vorOffenbarwerdenDesMangelsMontiert : Bool
  /-- Erfordert die Nachbesserung die Entfernung oder ist die Ware zu ersetzen? -/
  entfernungOderErsatzErforderlich : Bool
deriving DecidableEq, Repr

/-- Art. 14 Abs. 3: Umfasst die Pflicht zur Nachbesserung oder Ersatzlieferung die Entfernung der
    mangelhaften Ware und die Montage/Installierung der nachgebesserten oder Ersatzware (oder die
    Übernahme dieser Kosten)? -/
def ausbauUndWiedereinbauPflichtArt14Abs3 (e : EinbauLageArt14Abs3) : Ergebnis :=
  if e.zweckgerechtMontiertOderInstalliert &&
     e.vorOffenbarwerdenDesMangelsMontiert &&
     e.entfernungOderErsatzErforderlich then
    .ja
  else
    .nein

/-- Art. 14 Abs. 4: Ist der Verbraucher verpflichtet, für die Verwendung der ersetzten Waren in der
    Zeit vor ihrer Ersetzung zu zahlen?
    * Für *normale Verwendung* (`istNormaleVerwendung = some true`) unabhängig von der Nutzungsdauer
      stets `.nein`.
    * Bei über normale Verwendung hinausgehender Nutzung (`some false`) oder ungeklärter
      Verwendungsart (`none`) richtet sich ein etwaiger Ausgleich nach nationalem Recht (`.offen`,
      Art. 3 Abs. 6). -/
def nutzungsentschaedigungFuerErsetzteWareArt14Abs4 (istNormaleVerwendung : Option Bool)
    (_monateNutzung : Nat) : Ergebnis :=
  match istNormaleVerwendung with
  | some true => .nein
  | some false => .offen
  | none => .offen

/-! ## Art. 15: Anteilige Preisminderung -/

/-- Art. 15: Exaktes Verhältnis der anteiligen Preisminderung.
    Ein geminderter Preis `geminderterPreis` (bzw. Minderungsbetrag `minderung`) entspricht der
    Formel des Art. 15 genau dann, wenn bei `sollWert > 0` und `mangelWert ≤ sollWert` gilt:
    `geminderterPreis * sollWert = kaufpreis * mangelWert`
    (bzw. `minderung * sollWert = kaufpreis * (sollWert - mangelWert)`).
    Für konkrete ganzzahlige Beträge (z. B. in Cent) liefert `minderungsBetragAbgerundetArt15`
    den ganzzahligen Quotienten `(kaufpreis * (sollWert - mangelWert)) / sollWert`. -/
def preisMinderungVerhaeltnisKorrektArt15 (kaufpreis sollWert mangelWert minderung : Nat) : Prop :=
  sollWert > 0 ∧ mangelWert ≤ sollWert ∧
    minderung * sollWert = kaufpreis * (sollWert - mangelWert)

/-- Art. 15: Berechnung des Minderungsbetrags (ganzzahlig, z. B. in Cent; `none` bei ungültigem
    `sollWert = 0` oder `mangelWert > sollWert`). -/
def minderungsBetragArt15 (kaufpreis sollWert mangelWert : Nat) : Option Nat :=
  if sollWert = 0 || mangelWert > sollWert then none
  else some ((kaufpreis * (sollWert - mangelWert)) / sollWert)

/-! ## Art. 16: Vertragsbeendigung, Teilbeendigung und Rückerstattung (ohne 14-Tage-Frist!) -/

/-- Art. 16 Abs. 1–2: Sachverhalt zur Ausübung und Reichweite der Vertragsbeendigung. -/
structure BeendigungsLageArt16 where
  beendigungsGrundNachArt13 : Bool
  erklaerungAnVerkaeuferAbgegeben : Bool
  /-- Betrifft die Vertragswidrigkeit nur einen Teil der gelieferten Waren (Abs. 2)? -/
  nurTeilDerWarenMangelhaft : Bool
  /-- Falls `nurTeilDerWarenMangelhaft = true`: Kann vom Verbraucher vernünftigerweise erwartet
      werden, nur die vertragsgemäßen Waren zu behalten (`some false` = unzumutbar → Gesamtbeendigung
      zulässig)? -/
  behaltenMangelfreierWarenZumutbar : Option Bool
deriving DecidableEq, Repr

/-- Art. 16 Abs. 1 und 2: Kann der Verbraucher den Kaufvertrag *insgesamt* (auch hinsichtlich
    zusammen erworbener vertragsgemäßer Waren) beenden? -/
def gesamtBeendigungZulaessigArt16 (b : BeendigungsLageArt16) : Ergebnis :=
  if !b.beendigungsGrundNachArt13 || !b.erklaerungAnVerkaeuferAbgegeben then .nein
  else if !b.nurTeilDerWarenMangelhaft then .ja
  else match b.behaltenMangelfreierWarenZumutbar with
    | some false => .ja
    | some true => .nein
    | none => .offen

/-- Art. 16 Abs. 3 Buchst. b: Ist die Kaufpreisrückerstattung durch den Verkäufer unionsrechtlich
    ausgelöst („sobald er die Waren erhält oder der Verbraucher einen Nachweis erbringt, dass er
    die Waren zurückgesandt hat“)?
    Hinweis: Art. 16 Abs. 3 RL (EU) 2019/771 enthält — anders als Art. 13 Abs. 1 VRRL 2011/83/EU
    (14 Tage) und Art. 18 Abs. 1 Digitale-Inhalte-RL (EU) 2019/770 (14 Tage) — **keine feste
    unionsrechtliche Erstattungsfrist in Tagen**; die Modalitäten bestimmen die Mitgliedstaaten
    (Art. 16 Abs. 3 UAbs. 2). -/
def rueckerstattungAusgeloestArt16Abs3 (vertragWirksamBeendet warenVomVerkaeuferErhalten
    ruecksendungsNachweisErbracht : Bool) : Ergebnis :=
  if !vertragWirksamBeendet then .nein
  else if warenVomVerkaeuferErhalten || ruecksendungsNachweisErbracht then .ja
  else .nein

/-- Art. 16 Abs. 3 Buchst. b und UAbs. 2: Befindet sich der Verkäufer nach `tageSeitAusloesung`
    Tagen ab Wareneingang bzw. Rücksendungsnachweis in Erstattungsverzug?
    * Solange der Vertrag nicht wirksam beendet ist oder weder Wareneingang noch
      Rücksendungsnachweis vorliegen, ist die Erstattung noch nicht ausgelöst (`.nein`).
    * Nach Auslösung enthält Art. 16 Abs. 3 RL (EU) 2019/771 — im Gegensatz zu Art. 13 Abs. 1 VRRL
      2011/83/EU (14 Tage) und Art. 18 Abs. 1 Digitale-Inhalte-RL (EU) 2019/770 (14 Tage) —
      **keine feste unionsrechtliche Tagesfrist**, sodass ohne konkretisierte nationale Frist nach
      Art. 16 Abs. 3 UAbs. 2 (`nationaleFristTage = none`) das Ergebnis ehrlich `.offen` bleibt;
      nur bei national festgelegter Tagesfrist (`some frist`) lässt sich die Überschreitung
      entscheiden (`tageSeitAusloesung > frist` → `.ja`, sonst `.nein`). -/
def erstattungsVerzugNachArt16Abs3 (vertragWirksamBeendet warenVomVerkaeuferErhalten
    ruecksendungsNachweisErbracht : Bool) (tageSeitAusloesung : Nat)
    (nationaleFristTage : Option Nat) : Ergebnis :=
  if !vertragWirksamBeendet || (!warenVomVerkaeuferErhalten && !ruecksendungsNachweisErbracht) then
    .nein
  else match nationaleFristTage with
    | none => .offen
    | some frist => if tageSeitAusloesung > frist then .ja else .nein

/-! ## Art. 17: Gewerbliche Garantien und Haltbarkeitsgarantie des Herstellers -/

/-- Art. 17 Abs. 1–3: Sachverhalt zu einer gewerblichen Garantie. -/
structure GarantieLageArt17 where
  /-- Ist der Garantiegeber der Hersteller (i. S. v. Art. 2 Nr. 4)? -/
  garantiegeberIstHersteller : Bool
  /-- Handelt es sich um eine gewerbliche *Haltbarkeitsgarantie* für einen bestimmten Zeitraum? -/
  istHaltbarkeitsgarantie : Bool
  /-- Dauer der Garantie in Monaten und Zeitpunkt des Garantiefalls in Monaten seit Lieferung. -/
  garantieDauerMonate : Nat
  monatDesGarantiefalls : Nat
  /-- Sind die Anforderungen des Art. 17 Abs. 2 (dauerhafter Datenträger spätestens bei Lieferung,
      klare Sprache, Pflichtangaben Buchst. a–e) eingehalten? -/
  formAnforderungenAbs2Eingehalten : Bool
  /-- Enthält die einschlägige Werbung vor/bei Vertragsschluss für den Verbraucher vorteilhaftere
      Bedingungen als die Garantieerklärung? -/
  werbungVorteilhafterAlsErklaerung : Bool
  /-- Wurde diese Werbung vor Vertragsschluss in gleicher oder vergleichbarer Weise berichtigt? -/
  werbungRechtzeitigBerichtigt : Bool
deriving DecidableEq, Repr

/-- Art. 17 Abs. 1 UAbs. 2: Maßgebliche Bedingungen der gewerblichen Garantie bei Abweichung
    zwischen Garantieerklärung und Werbung. -/
inductive MassgeblicheGarantieBedingungen where
  | garantieErklaerung
  | einschlaegigeWerbung
deriving DecidableEq, Repr

/-- Art. 17 Abs. 1 UAbs. 2: Welche Bedingungen binden den Garantiegeber?
    Vorteilhaftere Werbung setzt sich durch, sofern sie nicht vor Vertragsschluss gleichwertig
    berichtigt wurde. -/
def massgeblicheGarantieBedingungenArt17 (g : GarantieLageArt17) : MassgeblicheGarantieBedingungen :=
  if g.werbungVorteilhafterAlsErklaerung && !g.werbungRechtzeitigBerichtigt then
    .einschlaegigeWerbung
  else
    .garantieErklaerung

/-- Art. 17 Abs. 1 bis Abs. 3: Differenzierte Rechtsfolgenprüfung einer gewerblichen Garantie.
    Art. 17 Abs. 2 begründet eine eigenständige Form- und Informationspflicht (dauerhafter
    Datenträger spätestens bei Lieferung, klare und verständliche Sprache), deren Verletzung einen
    Pflichtverstoß (`formPflichtAbs2Erfuellt = .nein`) auslöst; Art. 17 Abs. 3 entkoppelt hiervon
    jedoch ausdrücklich die privatrechtliche Bindungswirkung der Garantie (`garantieBindend`). -/
structure GarantieRechtslageArt17 where
  /-- Sind die Form- und Informationspflichten des Art. 17 Abs. 2 erfüllt? -/
  formPflichtAbs2Erfuellt : Ergebnis
  /-- Ist der Garantiegeber gemäß Art. 17 Abs. 1 und Abs. 3 während des Garantiezeitraums an die
      gewerbliche Garantie gebunden? -/
  garantieBindend : Ergebnis
deriving DecidableEq, Repr

/-- Art. 17 Abs. 1–3: Prüft gemeinsam die Einhaltung der Formpflicht (Abs. 2) und die
    privatrechtliche Bindungswirkung der gewerblichen Garantie (Abs. 1 und Abs. 3). -/
def pruefeGarantieArt17 (g : GarantieLageArt17) : GarantieRechtslageArt17 :=
  let formOk : Ergebnis := if g.formAnforderungenAbs2Eingehalten then .ja else .nein
  let bindend : Ergebnis :=
    if g.monatDesGarantiefalls ≤ g.garantieDauerMonate then .ja else .nein
  ⟨formOk, bindend⟩

/-- Art. 17 Abs. 1 und Abs. 3: Ist der Garantiegeber während des Garantiezeitraums rechtlich an die
    gewerbliche Garantie gebunden — unabhängig von der Einhaltung der Formpflichten des Abs. 2? -/
def garantieBindendArt17 (g : GarantieLageArt17) : Ergebnis :=
  (pruefeGarantieArt17 g).garantieBindend

/-- Art. 17 Abs. 1 UAbs. 1 Satz 2: Haftet der Hersteller dem Verbraucher *direkt* auf Nachbesserung
    oder Ersatzlieferung gemäß Art. 14?
    Nur bei einer vom Hersteller angebotenen gewerblichen *Haltbarkeitsgarantie* während des
    Garantiezeitraums (Art. 17 Abs. 1 UAbs. 1 Satz 2); bei anderen gewerblichen Garantien richtet
    sich der Anspruch nach dem Inhalt der Garantieerklärung bzw. Werbung (`offen`). -/
def direkterHerstellerAnspruchArt14AusHaltbarkeitsgarantie (g : GarantieLageArt17) : Ergebnis :=
  if g.monatDesGarantiefalls > g.garantieDauerMonate then .nein
  else if g.garantiegeberIstHersteller && g.istHaltbarkeitsgarantie then .ja
  else .offen

/-! ## Art. 18: Rückgriff in der Lieferkette -/

/-- Art. 18: Sachverhalt zum Lieferkettenregress des Verkäufers. -/
structure RueckgriffLageArt18 where
  /-- Haftet der Verkäufer dem Verbraucher wegen einer Vertragswidrigkeit? -/
  verkaeuferHaftetDemVerbraucher : Bool
  /-- Beruht die Vertragswidrigkeit auf einem Handeln oder Unterlassen einer Person in
      vorhergehenden Gliedern der Vertragskette (einschließlich unterlassener Aktualisierungen
      gemäß Art. 7 Abs. 3)? -/
  ursacheInVorhergehenderVertragskette : Option Bool
deriving DecidableEq, Repr

/-- Art. 18 Satz 1: Besteht dem Grunde nach ein unionsrechtliches Rückgriffsrecht des Verkäufers
    innerhalb der Vertragskette? (Schuldnerauswahl, Maßnahmen und Bedingungen richten sich nach
    Satz 2 nach nationalem Recht.) -/
def rueckgriffsRechtDemGrundeNachArt18 (r : RueckgriffLageArt18) : Ergebnis :=
  if !r.verkaeuferHaftetDemVerbraucher then .nein
  else match r.ursacheInVorhergehenderVertragskette with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-! ## Art. 21: Zwingender Charakter -/

/-- Art. 21 Abs. 1 und 2: Sachverhalt zur Wirksamkeit einer von den Umsetzungsvorschriften der
    RL (EU) 2019/771 abweichenden vertraglichen Vereinbarung. -/
structure AbweichungsKlauselArt21 where
  /-- Weicht die Vereinbarung zum Nachteil des Verbrauchers ab? -/
  zumNachteilDesVerbrauchers : Bool
  /-- Wurde die Vereinbarung getroffen, *bevor* der Verbraucher dem Verkäufer die
      Vertragswidrigkeit zur Kenntnis gebracht hat? -/
  vorKenntnisgabeDesMangels : Bool
  /-- Ist die Abweichung ausdrücklich durch die Richtlinie zugelassen (z. B. Art. 7 Abs. 5 oder
      Art. 10 Abs. 6 bei Gebrauchtwaren)? -/
  durchRichtlinieAusdruecklichZugelassen : Bool
deriving DecidableEq, Repr

/-- Art. 21 Abs. 1 und 2: Ist die vertragliche Vereinbarung für den Verbraucher bindend?
    * Zum Nachteil des Verbrauchers vor Kenntnisgabe des Mangels und ohne ausdrückliche
      Richtlinienausnahme: zwingend **nicht bindend** (`.nein`).
    * Bei ausdrücklicher Richtlinienausnahme (z. B. wirksame Art.-7-Abs.-5-Vereinbarung oder
      Art.-10-Abs.-6-Gebrauchtwarenklausel), nach Kenntnisgabe des Mangels (Vergleich) oder bei
      günstigeren Bedingungen (Abs. 2): die Richtlinie sperrt die Klausel nicht; die konkrete
      Bindungswirkung bestimmt das nationale Vertragsrecht (`.offen`). -/
def klauselFuerVerbraucherBindendArt21 (k : AbweichungsKlauselArt21) : Ergebnis :=
  if k.zumNachteilDesVerbrauchers &&
     k.vorKenntnisgabeDesMangels &&
     !k.durchRichtlinieAusdruecklichZugelassen then
    .nein
  else
    .offen

/-! ## Grenzsätze und universelle Theoreme -/

/-- Beidseitige Grenzen zu Art. 13 Abs. 2, 2a, 3, 4 und 5:
    * Primäres Wahlrecht (Abs. 2) und Totalverweigerung (Abs. 3).
    * R2R-Informationspflicht (Art. 13 Abs. 2a): vor dem 31. 7. 2026 noch nicht ausgelöst, ab dem
      31. 7. 2026 nur bei kumulativer vorheriger Belehrung über Wahlrecht UND mögliche
      12-Monats-Verlängerung erfüllt — ein Verstoß löst unionsrechtlich aber nicht unmittelbar
      Art. 13 Abs. 4 aus.
    * Beweislastregel des Art. 13 Abs. 5 Satz 2: Bei bewiesener Geringfügigkeit (`some true`) ist
      Vertragsbeendigung ausgeschlossen (`.nein`), Preisminderung aber weiterhin zulässig (`.ja`);
      bei ungeklärter Geringfügigkeit (`none`, Non-liquet) bleibt die Vertragsbeendigung zulässig
      (`.ja`), weil der Verkäufer die Beweislast trägt! -/
theorem art13_abhilfen_und_beweislast_grenzen :
    let primOk : PrimaerAbhilfeLageArt13 :=
      ⟨.ersatzlieferung, false, false, some false, some false⟩
    let sekGrund : SekundaerAbhilfeLageArt13Abs4 :=
      ⟨true, false, some false, some false, some false⟩
    -- Primärwahlrecht und Verweigerung (Art. 13 Abs. 2–3)
    anspruchAufGewaehlteAbhilfeArt13Abs2 primOk = .ja ∧
    anspruchAufGewaehlteAbhilfeArt13Abs2 { primOk with gewaehlteRelativUnverhaeltnismaessig := some true } = .nein ∧
    anspruchAufGewaehlteAbhilfeArt13Abs2 { primOk with ersatzlieferungUnmoeglich := true } = .nein ∧
    anspruchAufGewaehlteAbhilfeArt13Abs2 { primOk with gewaehlteRelativUnverhaeltnismaessig := none } = .offen ∧
    verkaeuferDarfHerstellungVerweigernArt13Abs3 { primOk with nachbesserungUnmoeglich := true, ersatzlieferungUnmoeglich := true } = .ja ∧
    verkaeuferDarfHerstellungVerweigernArt13Abs3 primOk = .nein ∧
    -- R2R-Informationspflicht Art. 13 Abs. 2a
    infoPflichtArt13Abs2aErfuellt ⟨20260730, .art21Operativ, false, false, false⟩ = .ja ∧
    infoPflichtArt13Abs2aErfuellt ⟨20260731, .art21Operativ, true, true, true⟩ = .ja ∧
    infoPflichtArt13Abs2aErfuellt ⟨20260731, .art21Operativ, false, true, true⟩ = .nein ∧
    infoPflichtArt13Abs2aErfuellt ⟨20260731, .art21Operativ, true, true, false⟩ = .nein ∧
    rechtsfolgeVerstossArt13Abs2a .wortlautKeineDirekteAbs4Folge true = .nein ∧
    rechtsfolgeVerstossArt13Abs2a .nationalNachArt19Offen true = .offen ∧
    rechtsfolgeVerstossArt13Abs2a .nationalNachArt19Offen false = .nein ∧
    -- Übergang Abs. 4 und Geringfügigkeitssperre Abs. 5 inkl. Non-liquet-Wirkung
    anspruchPreisminderungArt13Abs4 { sekGrund with geringfuegigDurchVerkaeuferBewiesen := some true } = .ja ∧
    anspruchVertragsbeendigungArt13Abs4Und5 { sekGrund with geringfuegigDurchVerkaeuferBewiesen := some true } = .nein ∧
    anspruchVertragsbeendigungArt13Abs4Und5 { sekGrund with geringfuegigDurchVerkaeuferBewiesen := some false } = .ja ∧
    anspruchVertragsbeendigungArt13Abs4Und5 { sekGrund with geringfuegigDurchVerkaeuferBewiesen := none } = .ja ∧
    anspruchPreisminderungArt13Abs4 ⟨false, false, some false, some false, some false⟩ = .nein ∧
    anspruchPreisminderungArt13Abs4 ⟨false, false, none, some false, some false⟩ = .offen := by
  decide

/-- Universeller Satz zu Art. 13 Abs. 5 Satz 2: Bei fehlendem Beweis des Verkäufers für die
    Geringfügigkeit (`none`) stimmt der Anspruch auf Vertragsbeendigung stets mit dem allgemeinen
    Übergangstatbestand des Art. 13 Abs. 4 (und dem Anspruch auf Preisminderung) überein. -/
theorem art13_5_beweislast_non_liquet_zugunsten_verbraucher (s : SekundaerAbhilfeLageArt13Abs4)
    (h : s.geringfuegigDurchVerkaeuferBewiesen = none) :
    anspruchVertragsbeendigungArt13Abs4Und5 s = anspruchPreisminderungArt13Abs4 s := by
  simp [anspruchVertragsbeendigungArt13Abs4Und5, anspruchPreisminderungArt13Abs4, h]

/-- Beidseitige Grenzen zu Art. 14 (Unentgeltlichkeit, Leihware, überholte Ersatzware vor dem
    31. 7. 2026 `.offen` und ab dem 31. 7. 2026 nur auf ausdrücklichen Wunsch zulässig, Ausbau und
    Wiedereinbau, keine Nutzungsentschädigung), Art. 15 (proportionale Preisminderung) und Art. 16
    (Teilbeendigung, Fälligkeit der Rückerstattung ohne 14-Tage-Frist). -/
theorem art14_bis_16_grenzen :
    -- Art. 14 Abs. 1 (Unentgeltlichkeit, freiwillige kostenlose Leihware, überholte Ersatzware)
    abhilfeUnentgeltlichkeitsKonformArt14 true = .nein ∧
    abhilfeUnentgeltlichkeitsKonformArt14 false = .ja ∧
    anspruchAufLeihwareArt14Abs1Uabs2 = .nein ∧
    leihwareUnentgeltlichkeitsKonformArt14 true = .nein ∧
    leihwareUnentgeltlichkeitsKonformArt14 false = .ja ∧
    ueberholteErsatzwareZulaessigArt14 .art21Operativ 20260730 true = .offen ∧
    ueberholteErsatzwareZulaessigArt14 .art21Operativ 20260730 false = .offen ∧
    ueberholteErsatzwareZulaessigArt14 .art21Operativ 20260731 true = .ja ∧
    ueberholteErsatzwareZulaessigArt14 .art21Operativ 20260731 false = .nein ∧
    -- Art. 14 Abs. 3 (Ausbau und Wiedereinbau nur bei Montage vor Offenbarwerden)
    ausbauUndWiedereinbauPflichtArt14Abs3 ⟨true, true, true⟩ = .ja ∧
    ausbauUndWiedereinbauPflichtArt14Abs3 ⟨true, false, true⟩ = .nein ∧
    ausbauUndWiedereinbauPflichtArt14Abs3 ⟨false, true, true⟩ = .nein ∧
    -- Art. 14 Abs. 4 (keine Nutzungsentschädigung bei normaler Verwendung; darüber hinaus offen)
    nutzungsentschaedigungFuerErsetzteWareArt14Abs4 (some true) 23 = .nein ∧
    nutzungsentschaedigungFuerErsetzteWareArt14Abs4 (some false) 23 = .offen ∧
    nutzungsentschaedigungFuerErsetzteWareArt14Abs4 none 23 = .offen ∧
    -- Art. 15 (Beispiel: Kaufpreis 800 EUR, Sollwert 1000 EUR, Mangelwert 750 EUR → 200 EUR Minderung)
    minderungsBetragArt15 800 1000 750 = some 200 ∧
    minderungsBetragArt15 800 0 0 = none ∧
    minderungsBetragArt15 800 1000 1001 = none ∧
    -- Art. 16 Abs. 1–3 (Gesamt- vs. Teilbeendigung und Rückerstattung ohne EU-14-Tage-Frist)
    gesamtBeendigungZulaessigArt16 ⟨true, true, false, some true⟩ = .ja ∧
    gesamtBeendigungZulaessigArt16 ⟨true, true, true, some true⟩ = .nein ∧
    gesamtBeendigungZulaessigArt16 ⟨true, true, true, some false⟩ = .ja ∧
    gesamtBeendigungZulaessigArt16 ⟨true, true, true, none⟩ = .offen ∧
    gesamtBeendigungZulaessigArt16 ⟨true, false, false, some false⟩ = .nein ∧
    rueckerstattungAusgeloestArt16Abs3 true true false = .ja ∧
    rueckerstattungAusgeloestArt16Abs3 true false true = .ja ∧
    rueckerstattungAusgeloestArt16Abs3 true false false = .nein ∧
    rueckerstattungAusgeloestArt16Abs3 false true true = .nein ∧
    erstattungsVerzugNachArt16Abs3 true true false 15 none = .offen ∧
    erstattungsVerzugNachArt16Abs3 true true false 14 (some 14) = .nein ∧
    erstattungsVerzugNachArt16Abs3 true true false 15 (some 14) = .ja ∧
    erstattungsVerzugNachArt16Abs3 true false false 30 (some 14) = .nein := by
  decide

/-- Universeller Satz zu Art. 14 Abs. 4: Unabhängig von der Dauer der *normalen* Verwendung vor
    der Ersatzlieferung schuldet der Verbraucher niemals eine Nutzungsentschädigung. -/
theorem art14_4_keine_nutzungsentschaedigung_universell (monate : Nat) :
    nutzungsentschaedigungFuerErsetzteWareArt14Abs4 (some true) monate = .nein :=
  rfl

/-- Universeller Satz zu Art. 16 Abs. 3 Buchst. b und UAbs. 2: Ohne mitgliedstaatlich festgelegte
    Rückerstattungsfrist (`none`) begründet Art. 16 Abs. 3 selbst bei beliebiger Wartezeit `tage`
    nach Wareneingang oder Rücksendungsnachweis keine unionsrechtlich bezifferte Verzugsfrist
    (`.offen`) — im Unterschied zur 14-Tage-Frist in Art. 13 Abs. 1 VRRL 2011/83/EU und Art. 18
    Abs. 1 RL (EU) 2019/770. -/
theorem art16_3_keine_eu_tagesfrist_universell (tage : Nat) :
    erstattungsVerzugNachArt16Abs3 true true false tage none = .offen ∧
    erstattungsVerzugNachArt16Abs3 true false true tage none = .offen := by
  simp [erstattungsVerzugNachArt16Abs3]

/-- Universeller Satz zu Art. 15: Bei vollständiger Wertlosigkeit (`mangelWert = 0`, `sollWert > 0`)
    entspricht die proportionale Preisminderung exakt dem gesamten Kaufpreis; bei unvermindertem
    Wert (`mangelWert = sollWert`) beträgt sie `0`. -/
theorem art15_minderung_extremwerte (kaufpreis sollWert : Nat) (h : sollWert > 0) :
    preisMinderungVerhaeltnisKorrektArt15 kaufpreis sollWert 0 kaufpreis ∧
    preisMinderungVerhaeltnisKorrektArt15 kaufpreis sollWert sollWert 0 := by
  constructor
  · exact ⟨h, Nat.zero_le sollWert, by simp⟩
  · exact ⟨h, Nat.le_refl sollWert, by simp⟩

/-- Beidseitige Grenzen zu Art. 17 (gewerbliche Garantien, direkte Herstellerhaftung bei
    Haltbarkeitsgarantie, Vorrang günstigerer Werbung, Formverstoß nach Abs. 2 bei fortdauernder
    Bindung nach Abs. 3), Art. 18 (Lieferkettenregress) und Art. 21 (zwingender Charakter vor
    Mangelanzeige). -/
theorem art17_18_21_garantien_rueckgriff_zwingend :
    let garBasis : GarantieLageArt17 :=
      { garantiegeberIstHersteller := true
        istHaltbarkeitsgarantie := true
        garantieDauerMonate := 60
        monatDesGarantiefalls := 60
        formAnforderungenAbs2Eingehalten := false
        werbungVorteilhafterAlsErklaerung := true
        werbungRechtzeitigBerichtigt := false }
    -- Art. 17 Abs. 1–3: Formverstoß wird erkannt (`formPflichtAbs2Erfuellt = .nein`), Bindung
    -- bleibt dennoch bestehen (`.ja`); direkte Herstellerhaftung 60 vs. 61 Monate
    pruefeGarantieArt17 garBasis = ⟨.nein, .ja⟩ ∧
    pruefeGarantieArt17 { garBasis with formAnforderungenAbs2Eingehalten := true } = ⟨.ja, .ja⟩ ∧
    garantieBindendArt17 garBasis = .ja ∧
    garantieBindendArt17 { garBasis with monatDesGarantiefalls := 61 } = .nein ∧
    direkterHerstellerAnspruchArt14AusHaltbarkeitsgarantie garBasis = .ja ∧
    direkterHerstellerAnspruchArt14AusHaltbarkeitsgarantie { garBasis with monatDesGarantiefalls := 61 } = .nein ∧
    direkterHerstellerAnspruchArt14AusHaltbarkeitsgarantie { garBasis with istHaltbarkeitsgarantie := false } = .offen ∧
    direkterHerstellerAnspruchArt14AusHaltbarkeitsgarantie { garBasis with garantiegeberIstHersteller := false } = .offen ∧
    -- Art. 17 Abs. 1 UAbs. 2: Vorrang unberichtigter Werbung vs. berichtigter Werbung
    massgeblicheGarantieBedingungenArt17 garBasis = .einschlaegigeWerbung ∧
    massgeblicheGarantieBedingungenArt17 { garBasis with werbungRechtzeitigBerichtigt := true } = .garantieErklaerung ∧
    -- Art. 18: Lieferkettenregress
    rueckgriffsRechtDemGrundeNachArt18 ⟨true, some true⟩ = .ja ∧
    rueckgriffsRechtDemGrundeNachArt18 ⟨true, some false⟩ = .nein ∧
    rueckgriffsRechtDemGrundeNachArt18 ⟨true, none⟩ = .offen ∧
    rueckgriffsRechtDemGrundeNachArt18 ⟨false, some true⟩ = .nein ∧
    -- Art. 21: Zwingender Charakter vor Mangelanzeige vs. Ausnahme (Art. 7 Abs. 5 / Art. 10 Abs. 6)
    -- und Vergleich nach Mangelanzeige
    klauselFuerVerbraucherBindendArt21 ⟨true, true, false⟩ = .nein ∧
    klauselFuerVerbraucherBindendArt21 ⟨true, true, true⟩ = .offen ∧
    klauselFuerVerbraucherBindendArt21 ⟨true, false, false⟩ = .offen ∧
    klauselFuerVerbraucherBindendArt21 ⟨false, true, false⟩ = .offen := by
  decide

/-- Universeller Satz zu Art. 17 Abs. 2 und Abs. 3: Verletzt der Garantiegeber die Form- und
    Informationspflichten des Art. 17 Abs. 2 (`formAnforderungenAbs2Eingehalten = false`), so
    stellt `pruefeGarantieArt17` ausdrücklich den Formverstoß fest (`formPflichtAbs2Erfuellt = .nein`
    gegenüber `.ja` bei Einhaltung), lässt aber die privatrechtliche Bindungswirkung innerhalb der
    Garantiedauer gemäß Art. 17 Abs. 3 unberührt (`garantieBindend = .ja`, identisch zur
    formkonformen Garantie). -/
theorem art17_3_bindung_trotz_formverstoss (g : GarantieLageArt17)
    (h : g.monatDesGarantiefalls ≤ g.garantieDauerMonate) :
    let gVerstoss := { g with formAnforderungenAbs2Eingehalten := false }
    let gKonform := { g with formAnforderungenAbs2Eingehalten := true }
    (pruefeGarantieArt17 gVerstoss).formPflichtAbs2Erfuellt = .nein ∧
    (pruefeGarantieArt17 gKonform).formPflichtAbs2Erfuellt = .ja ∧
    (pruefeGarantieArt17 gVerstoss).garantieBindend = .ja ∧
    (pruefeGarantieArt17 gVerstoss).garantieBindend = (pruefeGarantieArt17 gKonform).garantieBindend := by
  simp [pruefeGarantieArt17, h]

/-- Universeller Äquivalenzsatz zu Art. 21 Abs. 1: Eine vertragliche Klausel ist genau dann nach
    Art. 21 Abs. 1 zwingend für den Verbraucher nicht bindend (`.nein`), wenn sie zum Nachteil des
    Verbrauchers wirkt, vor Kenntnisgabe der Vertragswidrigkeit vereinbart wurde und nicht
    ausdrücklich durch die Richtlinie zugelassen ist (wie Art. 7 Abs. 5 oder Art. 10 Abs. 6). -/
theorem art21_1_unverbindlichkeit_iff (k : AbweichungsKlauselArt21) :
    klauselFuerVerbraucherBindendArt21 k = .nein ↔
      (k.zumNachteilDesVerbrauchers = true ∧
       k.vorKenntnisgabeDesMangels = true ∧
       k.durchRichtlinieAusdruecklichZugelassen = false) := by
  cases k with
  | mk nachteil vor zugelassen =>
    cases nachteil <;> cases vor <;> cases zugelassen <;> simp [klauselFuerVerbraucherBindendArt21]

end EuLawLean.Warenkauf
