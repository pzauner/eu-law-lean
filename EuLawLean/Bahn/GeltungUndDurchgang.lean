import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Bahnfahrgastrechte: Anwendungsbereich, Fahrräder und Durchgangsfahrkarten (VO (EU) 2021/782)

Fassung: Amtsblatt der EU L 172 vom 17. 5. 2021, S. 1 (`32021R0782`, Neufassung).

Verordnungscharakter (Art. 41):
Die Verordnung (EU) 2021/782 ist in allen ihren Teilen verbindlich und gilt unmittelbar in jedem
Mitgliedstaat seit dem 7. Juni 2023 (Art. 41 Abs. 2 und 4); für Art. 6 Abs. 4 (Fahrradstellplätze
bei neuen oder umfangreich aufgerüsteten Fahrzeugen) gilt der gesonderte Anwendungsbeginn am
7. Juni 2025 (Art. 41 Abs. 3).

Modelliert:
* Art. 41 und Art. 2 Abs. 1, 2, 4, 5, 6, 8: Unmittelbare Geltung ab 7. Juni 2023 (Art. 6 Abs. 4 ab
  7. Juni 2025), unionsweiter Anwendungsbereich für von nach RL 2012/34/EU genehmigten
  Eisenbahnunternehmen erbrachte internationale und inländische Dienste sowie die
  mitgliedstaatlichen Ausnahmebefugnisse (historische/touristische Dienste ohne Art. 13 und 14;
  befristete Verlängerung inländischer Alt-Ausnahmen nach VO (EG) Nr. 1371/2007 um höchstens fünf
  Jahre für Art. 15, 17, 19, Art. 20 Abs. 2 Buchst. a und b sowie Art. 30 Abs. 2; Art.-10-Ausnahme
  bis 7. Juni 2030 bei technischer Undurchführbarkeit; Ausnahmen für Stadt-, Vorort-, Regional- und
  Drittlands-Fernverkehr samt unabdingbarem Kernbestand nach Art. 2 Abs. 8 UAbs. 1 und 2 sowie der
  Übergangsfrist bis 7. Juni 2028 für Art. 12 Abs. 1 und Art. 18 Abs. 3 im Regionalverkehr).
* Art. 6 Abs. 1, 3 und 4 (i. V. m. Art. 41 Abs. 3): Grundsätzlicher Fahrradmitnahmeanspruch samt
  Einschränkungsvorbehalt nach Abs. 3, Rechte nach Art. 18, 19 und Art. 20 Abs. 2 bei unberechtigter
  Beförderungsverweigerung trotz Buchung sowie Mindestzahl von vier Fahrradstellplätzen (oder höherer
  nationaler Mindestzahl bzw. Planwert nach Abs. 5) ab 7. Juni 2025 bei neuen oder umfangreich
  aufgerüsteten Fahrzeugen (ohne Speise-, Schlaf- oder Liegewagen).
* Art. 7 Abs. 1 und 2: Zwingender Charakter der Verordnung zugunsten der Fahrgäste (Unverbindlichkeit
  einschränkender Vertragsklauseln; Zulässigkeit günstigerer Bedingungen).
* Art. 12 Abs. 1 bis 7: Angebotspflicht für Durchgangsfahrkarten bei einem einzigen
  Eisenbahnunternehmen (einschließlich gleicher Eigentümer oder hundertprozentiger Tochtergesellschaft)
  im Fern- und Regionalverkehr, Vorabinformationspflicht, Haftung als Durchgangsfahrkarte bei Kauf in
  einer einzigen geschäftlichen Transaktion beim Eisenbahnunternehmen (Abs. 3: Art. 18, 19, 20) sowie
  bei eigeninitiativ gebündelten Fahrkarten durch Fahrkartenverkäufer oder Reiseveranstalter (Abs. 4:
  Erstattung des Gesamtbetrags zuzüglich 75 % Entschädigung), kumulative Haftungsausschlussbedingungen
  nach Abs. 5, Beweislast nach Abs. 6 und 30-Tage-Zahlungsfrist nach Abs. 7.

Nicht modelliert:
* Fortgeltung vor dem 6. Juni 2021 nach VO (EG) Nr. 1371/2007 gewährter Alt-Ausnahmen bis zu ihrem
  jeweiligen Ablauf (Art. 2 Abs. 3) sowie Mitteilungs- und Begründungspflichten der Mitgliedstaaten
  gegenüber der Kommission (Art. 2 Abs. 7) und die zweijährliche Überprüfungspflicht nach Art. 2
  Abs. 5 Satz 2.
* Konkrete mitgliedstaatliche Ausnahmelisten (ob ein bestimmter Mitgliedstaat eine zulässige
  Ausnahme tatsächlich erklärt hat, wird als Parameter `Option Bool` übergeben und führt bei `none`
  zu `Ergebnis.offen`).
* Begriffsbestimmungen des Art. 3 im Einzelnen (Verweise auf RL 2012/34/EU), allgemeines
  Diskriminierungsverbot (Art. 5), Informations- und Buchungspflichten der Art. 8 bis 11, Haftung
  bei Personenschäden und Gepäck nach Kapitel III (Art. 13 bis 16) sowie CIV-Regeln in Anhang I.
* Inhaltliche Aufstellung, öffentliche Anhörung und Veröffentlichung von Fahrradplänen (Art. 6
  Abs. 5 und 6) sowie Detailregeln zur Beaufsichtigung von Fahrrädern ohne Stellplatz (Art. 6 Abs. 2).
* Weitergehende nationale Schadensersatzansprüche neben Art. 12 Abs. 4 UAbs. 1 (Art. 12 Abs. 4 UAbs. 2)
  und realistische Mindestanschlusszeiten (ErwG 26).
-/

namespace EuLawLean.Bahn

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20230607` für den 7. Juni 2023). -/
abbrev DatumZahl := Nat

/-- Geldbetrag in Eurocent (z. B. `400` für 4,00 EUR). -/
abbrev Cent := Nat

/-- Verordnung (EU) 2021/782 über die Rechte und Pflichten der Fahrgäste im Eisenbahnverkehr. -/
def bahnVO : Rechtsakt where
  celex := "32021R0782"
  kurz := "VO (EU) 2021/782"
  titel := "Verordnung (EU) 2021/782 über die Rechte und Pflichten der Fahrgäste im Eisenbahnverkehr \
    (Neufassung)"
  fassung := "Amtsblatt L 172 vom 17. 5. 2021, S. 1"

-- Wörtliche Zitate --

def art41_geltung : Zitat := zitat "32021R0782" "Art. 41"
  "Sie gilt ab dem 7. Juni 2023. Artikel 6 Absatz 4 gilt jedoch ab dem 7. Juni 2025. Diese \
  Verordnung ist in allen ihren Teilen verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

def art2_1 : Zitat := zitat "32021R0782" "Art. 2 Abs. 1"
  "Diese Verordnung gilt unionsweit für internationale und inländische Eisenbahnfahrten und \
  Schienenverkehrsdienste, die von einem oder mehreren nach der Richtlinie 2012/34/EU des \
  Europäischen Parlaments und des Rates (10) genehmigten Eisenbahnunternehmen erbracht werden."

def art2_2 : Zitat := zitat "32021R0782" "Art. 2 Abs. 2"
  "Die Mitgliedstaaten können Dienste, die ausschließlich zu historischen oder touristischen \
  Zwecken betrieben werden, vom Anwendungsbereich dieser Verordnung ausnehmen. Diese Ausnahme gilt \
  nicht bezüglich der Artikel 13 und 14."

def art2_4 : Zitat := zitat "32021R0782" "Art. 2 Abs. 4"
  "Vor Ablauf einer inländischen Schienenpersonenverkehrsdiensten gemäß Artikel 2 Absatz 4 der \
  Verordnung (EG) Nr. 1371/2007 gewährten Ausnahme können die Mitgliedstaaten die betreffenden \
  inländischen Schienenpersonenverkehrsdienste für einen weiteren Zeitraum von höchstens fünf \
  Jahren von der Anwendung der Artikel 15, 17 und 19, des Artikels 20 Absatz 2 Buchstaben a und b \
  und des Artikels 30 Absatz 2 der vorliegenden Verordnung ausnehmen."

def art2_5 : Zitat := zitat "32021R0782" "Art. 2 Abs. 5"
  "Bis zum 7. Juni 2030 können Mitgliedstaaten festlegen, dass Artikel 10 nicht zur Anwendung kommt, \
  wenn es für einen Infrastrukturbetreiber nicht technisch durchführbar ist, Echtzeitdaten im Sinne \
  von Artikel 10 Absatz 1 an Eisenbahnunternehmen, Fahrkartenverkäufern, Reiseveranstaltern oder \
  Bahnhofsbetreibern weiterzugeben."

def art2_6 : Zitat := zitat "32021R0782" "Art. 2 Abs. 6"
  "Vorbehaltlich des Absatzes 8 können die Mitgliedstaaten die folgenden Dienste von der Anwendung \
  dieser Verordnung ausnehmen: a) Schienenpersonenverkehrsdienste des Stadtverkehrs, Vorortverkehrs \
  und Regionalverkehrs, b) internationale Schienenpersonenverkehrsdienste, bei denen ein erheblicher \
  Teil, der mindestens einen fahrplanmäßigen Bahnhofshalt umfasst, außerhalb der Union betrieben \
  wird."

def art2_8 : Zitat := zitat "32021R0782" "Art. 2 Abs. 8"
  "Gemäß Absatz 6 Buchstabe a gewährte Ausnahmen gelten nicht in Bezug auf die Artikel 5, 11, 13, \
  14, 21, 22, 27 und 28. Wenn diese Ausnahmen Schienenpersonenverkehrsdienste des Regionalverkehrs \
  betreffen, gelten sie außerdem nicht in Bezug auf Artikel 6 und 12, Artikel 18 Absatz 3 und \
  Kapitel V. Ungeachtet des Unterabsatzes 2 des vorliegenden Absatzes können \
  Schienenpersonenverkehrsdiensten des Regionalverkehrs gewährte Ausnahmen von der Anwendung des \
  Artikels 12 Absatz 1 und des Artikels 18 Absatz 3 bis zum 7. Juni 2028 gelten."

def art6_1 : Zitat := zitat "32021R0782" "Art. 6 Abs. 1"
  "Vorbehaltlich der Einschränkungen gemäß Absatz 3 und gegebenenfalls gegen Zahlung eines \
  zumutbaren Entgelt haben Fahrgäste Anspruch auf Mitnahme von Fahrrädern im Zug. Bei \
  reservierungspflichtigen Zügen muss die Möglichkeit bestehen, eine Buchung für die Beförderung \
  eines Fahrrads zu tätigen. Hat ein Fahrgast eine Buchung für ein Fahrrad getätigt und wird die \
  Beförderung des Fahrrads ohne berechtigten Grund verweigert, so hat der Fahrgast Anspruch auf \
  Weiterreise mit geänderter Streckenführung oder eine Erstattung gemäß Artikel 18, eine \
  Entschädigung gemäß Artikel 19 und Hilfeleistung gemäß Artikel 20 Absatz 2."

def art6_3 : Zitat := zitat "32021R0782" "Art. 6 Abs. 3"
  "Eisenbahnunternehmen können das Recht von Fahrgästen auf Mitnahme von Fahrrädern in Zügen aus \
  Sicherheitsgründen oder aus betrieblichen Gründen einschränken, insbesondere aufgrund begrenzter \
  Kapazität während der Hauptverkehrszeiten oder wenn dies aufgrund der eingesetzten Fahrzeuge nicht \
  möglich ist. Eisenbahnunternehmen können die Beförderung von Fahrrädern auch nach Gewicht und \
  Abmessungen der Fahrräder einschränken."

def art6_4 : Zitat := zitat "32021R0782" "Art. 6 Abs. 4"
  "Bei der Einleitung von Vergabeverfahren für neue Fahrzeuge oder bei einer umfangreichen \
  Aufrüstung von Fahrzeugen, die eine neue Genehmigung für das Inverkehrbringen von Fahrzeugen \
  gemäß Artikel 21 Absatz 12 der Richtlinie (EU) 2016/797 des Europäischen Parlaments und des Rates \
  (12) erforderlich macht, stellen Eisenbahnunternehmen sicher, dass es in Zugbildungen mit diesen \
  Fahrzeugen eine angemessene Anzahl von Fahrradstellplätzen gibt. Dieser Unterabsatz gilt nicht \
  für Speise-, Schlaf- oder Liegewagen."

def art6_4_uabs2_3 : Zitat := zitat "32021R0782" "Art. 6 Abs. 4"
  "Wenn kein solcher Plan vorliegt oder die Anzahl in den Plänen nicht festgelegt ist, hat jede \
  Zugbildung über mindestens vier Fahrradstellplätze zu verfügen. Die Mitgliedstaaten können für \
  die angemessene Mindestanzahl von Stellplätzen bei bestimmten Arten von Diensten eine höhere Zahl \
  als vier festlegen, die dann anstelle der gemäß Unterabsatz 2 ermittelten Zahl gilt."

def art7_1_2 : Zitat := zitat "32021R0782" "Art. 7"
  "Die Verpflichtungen gegenüber Fahrgästen gemäß dieser Verordnung dürfen – insbesondere durch \
  abweichende oder einschränkende Bestimmungen im Beförderungsvertrag – nicht eingeschränkt oder \
  ausgeschlossen werden. Vertragsbedingungen, die direkt oder indirekt vorgeben, dass die Rechte \
  gemäß dieser Verordnung aufgehoben oder eingeschränkt werden oder davon abgewichen wird, sind für \
  die Fahrgäste nicht verbindlich. (2) Die Eisenbahnunternehmen, Reiseveranstalter oder \
  Fahrkartenverkäufer können Vertragsbedingungen anbieten, die für den Fahrgast günstiger sind als \
  die in dieser Verordnung festgelegten Bedingungen."

def art12_1 : Zitat := zitat "32021R0782" "Art. 12 Abs. 1"
  "Wenn Schienenpersonenverkehrsdienste des Fernverkehrs oder Schienenpersonenverkehrsdienste des \
  Regionalverkehrs von einem einzigen Eisenbahnunternehmen betrieben werden, bietet dieses \
  Unternehmen für diese Dienste Durchgangsfahrkarten an. Bei anderen Schienenpersonenverkehrsdiensten \
  unternehmen Eisenbahnunternehmen alle zumutbaren Anstrengungen, um Durchgangsfahrkarten \
  anzubieten, und arbeiten zu diesem Zweck zusammen. Für die Zwecke von Unterabsatz 1 erstreckt \
  sich der Ausdruck „ein einziges Eisenbahnunternehmen“ auch auf alle Eisenbahnunternehmen, die \
  demselben Eigentümer gehören oder hundertprozentige Tochtergesellschaften eines der beteiligten \
  Eisenbahnunternehmen sind."

def art12_2_3 : Zitat := zitat "32021R0782" "Art. 12 Abs. 2"
  "(2) Bei Fahrten, die einen oder mehrere Anschlüsse umfassen, ist der Fahrgast vor dem \
  Fahrkartenkauf darüber zu informieren, ob die Fahrkarte oder Fahrkarten als Durchgangsfahrkarte \
  gilt bzw. gelten. (3) Für Reisen mit einem oder mehreren Anschlüssen gilt bzw. gelten eine \
  Fahrkarte oder mehrere Fahrkarten, die im Rahmen einer einzigen geschäftlichen Transaktion bei \
  einem Eisenbahnunternehmen erworben wird bzw. werden, als Durchgangsfahrkarte, und das \
  Eisenbahnunternehmen haftet nach den Artikeln 18, 19 und 20, wenn der Fahrgast einen oder mehrere \
  Anschlüsse verpasst."

def art12_4 : Zitat := zitat "32021R0782" "Art. 12 Abs. 4"
  "Wenn eine Fahrkarte oder mehrere Fahrkarten im Rahmen einer einzigen geschäftlichen Transaktion \
  erworben wird bzw. werden und der Fahrkartenverkäufer oder Reiseveranstalter die Fahrkarten auf \
  eigene Initiative kombiniert hat, ist der Fahrkartenverkäufer oder Reiseveranstalter, der die \
  Fahrkarte oder Fahrkarten verkauft hat, für die Erstattung des im Rahmen dieser Transaktion für \
  die Fahrkarte oder Fahrkarten gezahlten Gesamtbetrags zuzüglich einer Entschädigung in Höhe von \
  75 % dieses Betrags haftbar, wenn der Fahrgast einen oder mehrere Anschlüsse verpasst."

def art12_5_6 : Zitat := zitat "32021R0782" "Art. 12 Abs. 5"
  "(5) Die in den Absätzen 3 und 4 genannten Haftungsansprüche gelten nicht, wenn auf den Fahrkarten \
  oder einer anderen Unterlage oder in einem elektronischen Format auf eine Weise, die dem Fahrgast \
  die Wiedergabe dieser Information zur späteren Verwendung ermöglicht, angegeben ist, dass die \
  Fahrkarten getrennte Beförderungsverträge darstellen, und der Fahrgast vor dem Kauf darüber \
  informiert wurde. (6) Die Beweislast dafür, dass dem Fahrgast die in diesem Artikel genannten \
  Informationen erteilt wurden, liegt bei dem Eisenbahnunternehmen, dem Reiseveranstalter oder dem \
  Fahrkartenverkäufer, das bzw. der die Fahrkarte oder Fahrkarten verkauft hat."

def art12_7 : Zitat := zitat "32021R0782" "Art. 12 Abs. 7"
  "Für die Bearbeitung von unter Absatz 4 fallenden Anfragen und möglichen Beschwerden der \
  Fahrgäste sind die Fahrkartenverkäufer oder Reiseveranstalter zuständig. Die Zahlung der \
  Erstattung und der Entschädigung gemäß Absatz 4 erfolgt binnen 30 Tagen nach Eingang des Antrags."

-- Anwendungsbereich und Ausnahmen (Art. 2, Art. 41) --

/-- Art des Schienenpersonenverkehrsdienstes im Sinne der Art. 2 und 3. -/
inductive DienstArt where
  /-- Inländischer Schienenpersonenverkehrsdienst des Fernverkehrs. -/
  | fernverkehrInlaendisch
  /-- Internationaler Schienenpersonenverkehrsdienst innerhalb der Union (ohne erheblichen
      Drittlandsanteil nach Art. 2 Abs. 6 Buchst. b). -/
  | fernverkehrInternationalEU
  /-- Internationaler Schienenpersonenverkehrsdienst, bei dem ein erheblicher Teil mit mindestens
      einem fahrplanmäßigen Bahnhofshalt außerhalb der Union betrieben wird (Art. 2 Abs. 6 Buchst. b). -/
  | internationalErheblichAusserhalbEU
  /-- Schienenpersonenverkehrsdienst des Regionalverkehrs (Art. 2 Abs. 6 Buchst. a, Abs. 8). -/
  | regionalverkehr
  /-- Schienenpersonenverkehrsdienst des Stadt- oder Vorortverkehrs (Art. 2 Abs. 6 Buchst. a, Abs. 8). -/
  | stadtOderVorortverkehr
  /-- Dienst, der ausschließlich zu historischen oder touristischen Zwecken betrieben wird
      (Art. 2 Abs. 2). -/
  | historischOderTouristisch
deriving DecidableEq, Repr

/-- Gruppierung der Vorschriften nach ihrer Ausnahmefähigkeit gemäß Art. 2 Abs. 2, 4, 5, 6 und 8. -/
inductive Vorschriftengruppe where
  /-- Art. 13 und 14 (Haftung für Fahrgäste/Gepäck, Versicherung): auch bei historischen/touristischen
      Diensten nicht ausnahmefähig (Art. 2 Abs. 2 Satz 2, Abs. 8 UAbs. 1). -/
  | haftungUndVersicherungArt13_14
  /-- Übriger unabdingbarer Kernbestand nach Art. 2 Abs. 8 UAbs. 1 (Art. 5, 11, 21, 22, 27, 28):
      nicht ausnahmefähig bei Stadt-, Vorort- und Regionalverkehr. -/
  | kernbestandArt2Abs8UAbs1
  /-- Im Regionalverkehr nicht ausnahmefähig (Art. 2 Abs. 8 UAbs. 2): Art. 6, Art. 12 Abs. 2 bis 7
      sowie Art. 23 bis 26 (übriges Kapitel V). -/
  | regionalKernOhneUebergang
  /-- Im Regionalverkehr nur befristet bis 7. Juni 2028 ausnahmefähig (Art. 2 Abs. 8 UAbs. 3):
      Art. 12 Abs. 1 und Art. 18 Abs. 3. -/
  | regionalUebergangBis2028
  /-- Art. 10 (Echtzeitdaten): bis 7. Juni 2030 bei technischer Undurchführbarkeit ausnahmefähig
      (Art. 2 Abs. 5). -/
  | echtzeitdatenArt10
  /-- Vorschriften, die bei fortgeltender Alt-Ausnahme nach Art. 2 Abs. 4 um höchstens fünf Jahre
      ausgenommen werden können: Art. 15, 17, 19, Art. 20 Abs. 2 Buchst. a und b, Art. 30 Abs. 2. -/
  | verlaengerungsfaehigArt2Abs4
  /-- Sonstige Vorschriften der Verordnung (z. B. Art. 18 Abs. 1, Art. 20 Abs. 1). -/
  | sonstigeVorschrift
deriving DecidableEq, Repr

/-- Art. 2 Abs. 4: Ist eine mitgliedstaatliche Verlängerung einer früheren inländischen Ausnahme
    nach Art. 2 Abs. 4 VO (EG) Nr. 1371/2007 zulässig? Sie darf höchstens fünf Jahre betragen und
    erfordert eine vor Ablauf fortbestehende Alt-Ausnahme. -/
def ausnahmeAbs4VerlaengerungZulaessig (hatteAltAusnahmeVO1371 : Bool)
    (verlaengerungJahre : Nat) : Bool :=
  hatteAltAusnahmeVO1371 && verlaengerungJahre ≥ 1 && verlaengerungJahre ≤ 5

/-- Art. 2 Abs. 5: Darf ein Mitgliedstaat am `stichtag` Art. 10 (Echtzeitdaten) ausnehmen?
    Zulässig bis einschließlich 7. Juni 2030, wenn die Weitergabe für den Infrastrukturbetreiber
    technisch nicht durchführbar ist (`none` → `offen`). -/
def ausnahmeArt10Zulaessig (stichtag : DatumZahl)
    (technischUndurchfuehrbar : Option Bool) : Ergebnis :=
  if stichtag < 20230607 then .nein
  else if stichtag > 20300607 then .nein
  else match technischUndurchfuehrbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 2 Abs. 1, 2, 4, 5, 6, 8 und Art. 41: Ist eine Vorschriftengruppe der VO (EU) 2021/782 auf
    den Schienenverkehrsdienst anwendbar?
    * `genehmigtNachRL2012_34`: Genehmigung des Eisenbahnunternehmens nach RL 2012/34/EU (Art. 2
      Abs. 1).
    * `msAusnahmeGewaehrt`: Hat der Mitgliedstaat von einer unionsrechtlich zulässigen
      Ausnahmebefugnis tatsächlich Gebrauch gemacht (`some true` = Ausnahme aktiv, `some false` =
      keine Ausnahme, `none` = nationaler Ausnahmestatus nicht im Modell → `offen`)?
    * Hinweis zu `regionalUebergangBis2028`: Bis 7. Juni 2028 (`≤ 20280607`) darf der Mitgliedstaat
      Regionalverkehr von Art. 12 Abs. 1 und Art. 18 Abs. 3 ausnehmen; ab dem 8. Juni 2028
      (`> 20280607`) greift Art. 2 Abs. 8 UAbs. 2 zwingend (`.ja`). -/
def voAnwendbar (stichtag : DatumZahl) (genehmigtNachRL2012_34 : Bool)
    (dienst : DienstArt) (gruppe : Vorschriftengruppe)
    (msAusnahmeGewaehrt : Option Bool) : Ergebnis :=
  if stichtag < 20230607 || !genehmigtNachRL2012_34 then .nein
  else
    let ausnahmeZulaessig : Bool :=
      match dienst, gruppe with
      | .historischOderTouristisch, .haftungUndVersicherungArt13_14 => false
      | .historischOderTouristisch, _ => true
      | .internationalErheblichAusserhalbEU, _ => true
      | .stadtOderVorortverkehr, .haftungUndVersicherungArt13_14 => false
      | .stadtOderVorortverkehr, .kernbestandArt2Abs8UAbs1 => false
      | .stadtOderVorortverkehr, _ => true
      | .regionalverkehr, .haftungUndVersicherungArt13_14 => false
      | .regionalverkehr, .kernbestandArt2Abs8UAbs1 => false
      | .regionalverkehr, .regionalKernOhneUebergang => false
      | .regionalverkehr, .regionalUebergangBis2028 => stichtag ≤ 20280607
      | .regionalverkehr, _ => true
      | .fernverkehrInlaendisch, .verlaengerungsfaehigArt2Abs4 => true
      | .fernverkehrInlaendisch, .echtzeitdatenArt10 => stichtag ≤ 20300607
      | .fernverkehrInlaendisch, _ => false
      | .fernverkehrInternationalEU, .echtzeitdatenArt10 => stichtag ≤ 20300607
      | .fernverkehrInternationalEU, _ => false
    if !ausnahmeZulaessig then .ja
    else match msAusnahmeGewaehrt with
      | some true => .nein
      | some false => .ja
      | none => .offen

-- Fahrräder (Art. 6 und Art. 41 Abs. 3) --

/-- Art. 6 Abs. 1 und 3: Besteht im konkreten Zug ein Anspruch auf Mitnahme eines Fahrrads?
    Die Einschränkungsgründe nach Abs. 3 (Sicherheit, betriebliche Gründe/Kapazität in der
    Hauptverkehrszeit, Fahrzeugbauart, Gewicht/Abmessungen) und die Zumutbarkeit eines etwaigen
    Entgelts sind Wertungs- bzw. Tatsachenfragen (`none` → `offen`). -/
def fahrradMitnahmeAnspruch (stichtag : DatumZahl) (einschraenkungArt6Abs3 : Option Bool)
    (zumutbaresEntgeltEntrichtet : Option Bool) : Ergebnis :=
  if stichtag < 20230607 then .nein
  else match einschraenkungArt6Abs3 with
    | some true => .nein
    | none => .offen
    | some false =>
      match zumutbaresEntgeltEntrichtet with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Art. 6 Abs. 1 UAbs. 3: Hat ein Fahrgast mit Fahrrad-Buchung bei Verweigerung der
    Fahrradbeförderung Anspruch auf Weiterreise/Erstattung (Art. 18), Entschädigung (Art. 19) und
    Hilfeleistung (Art. 20 Abs. 2)? Hängt daran, ob die Verweigerung „ohne berechtigten Grund“
    erfolgte (`berechtigterGrund = none` → `offen`). -/
def fahrradVerweigerungFolgerechte (stichtag : DatumZahl) (fahrradGebucht : Bool)
    (berechtigterGrund : Option Bool) : Ergebnis :=
  if stichtag < 20230607 || !fahrradGebucht then .nein
  else match berechtigterGrund with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Art. 6 Abs. 4 i. V. m. Art. 41 Abs. 3: Genügt eine Zugbildung mit neu beschafften oder
    umfangreich aufgerüsteten Fahrzeugen (ohne Speise-, Schlaf- oder Liegewagen) der Pflicht zur
    Bereitstellung von Fahrradstellplätzen?
    * Gilt erst ab dem **7. Juni 2025** (`20250607`, Art. 41 Abs. 3).
    * Hat ein Mitgliedstaat für die betreffende Dienstart eine höhere Mindestzahl als 4 festgelegt
      (`msMindestzahl > 4`), geht diese vor (Abs. 4 UAbs. 3).
    * Andernfalls gilt eine im Plan nach Abs. 5 festgelegte Zahl; fehlt ein Plan oder eine
      Zahlenangabe im Plan, müssen mindestens **4 Fahrradstellplätze** vorhanden sein (Abs. 4 UAbs. 2).
      Ob eine im Plan festgelegte Zahl unter 4 im Einzelfall „angemessen“ ist (vgl. ErwG 17), wird
      als unbestimmter Rechtsbegriff nicht durch das Modell entschieden (`offen`). -/
def fahrradStellplaetzeKonform (stichtag : DatumZahl) (neubeschaffungOderGrosseAufruestung : Bool)
    (speiseSchlafOderLiegewagen : Bool) (vorhandeneStellplaetze : Nat)
    (planAnzahl : Option Nat) (msMindestzahlUeberVier : Option Nat) : Ergebnis :=
  if stichtag < 20250607 || !neubeschaffungOderGrosseAufruestung || speiseSchlafOderLiegewagen then
    .ja
  else match msMindestzahlUeberVier with
    | some msMin =>
      let schwelle := max msMin 4
      if vorhandeneStellplaetze ≥ schwelle then .ja else .nein
    | none =>
      match planAnzahl with
      | none => if vorhandeneStellplaetze ≥ 4 then .ja else .nein
      | some p =>
        if p < 4 then .offen -- Angemessenheit einer Planzahl unter 4 (ErwG 17) nicht modelliert
        else if vorhandeneStellplaetze ≥ p then .ja else .nein

-- Zwingendes Recht (Art. 7) --

/-- Charakter einer Vertragsklausel im Vergleich zu den Vorgaben der VO (EU) 2021/782. -/
inductive KlauselWirkung where
  /-- Klausel hebt Rechte nach der Verordnung auf, schränkt sie ein oder weicht zulasten des
      Fahrgasts davon ab (Art. 7 Abs. 1). -/
  | einschraenkend
  /-- Klausel bietet für den Fahrgast günstigere Bedingungen (Art. 7 Abs. 2). -/
  | guenstiger
  /-- Bewertung im Einzelfall offen. -/
  | unklar
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1 und 2: Ist eine Beförderungsvertragsklausel für den Fahrgast verbindlich? -/
def vertragsklauselVerbindlich (wirkung : KlauselWirkung) : Ergebnis :=
  match wirkung with
  | .einschraenkend => .nein
  | .guenstiger => .ja
  | .unklar => .offen

-- Durchgangsfahrkarten (Art. 12) --

/-- Art. 12 Abs. 1: Ist das Eisenbahnunternehmen verpflichtet, Durchgangsfahrkarten anzubieten?
    Gilt bei Fern- oder Regionalverkehr durch ein einziges Eisenbahnunternehmen (einschließlich
    Unternehmen desselben Eigentümers oder hundertprozentiger Tochtergesellschaften). Bei
    Regionalverkehr bleibt die mitgliedstaatliche Übergangsausnahme bis 7. Juni 2028 nach Art. 2
    Abs. 8 UAbs. 3 vorbehalten. Bei anderen Diensten besteht nur eine Bemühenspflicht („alle
    zumutbaren Anstrengungen“ → `offen`). -/
def durchgangsfahrkarteAngebotspflicht (stichtag : DatumZahl)
    (fernOderRegionalverkehr : Bool) (istRegionalverkehr : Bool)
    (einzigesUnternehmenOderKonzern : Bool)
    (msRegionalAusnahmeBis2028 : Option Bool) : Ergebnis :=
  if stichtag < 20230607 then .nein
  else if fernOderRegionalverkehr && einzigesUnternehmenOderKonzern then
    if istRegionalverkehr && stichtag ≤ 20280607 then
      match msRegionalAusnahmeBis2028 with
      | some true => .nein
      | some false => .ja
      | none => .offen
    else .ja
  else .offen -- Art. 12 Abs. 1 Satz 2: „alle zumutbaren Anstrengungen“

/-- Verkäuferrolle bei einer geschäftlichen Transaktion mit mehreren Anschlüssen (Art. 12 Abs. 3–4). -/
inductive VerkaeuferRolle where
  | eisenbahnunternehmen
  | fahrkartenverkaeuferOderReiseveranstalter
deriving DecidableEq, Repr

/-- Rechtsfolge bei verpasstem Anschluss nach Art. 12 Abs. 3 bis 6. -/
inductive DurchgangsHaftungsfolge where
  /-- Art. 12 Abs. 3: Haftung des Eisenbahnunternehmens wie bei Durchgangsfahrkarte (Art. 18, 19, 20). -/
  | haftungNachArt18_19_20
  /-- Art. 12 Abs. 4: Erstattung des Gesamtbetrags zuzüglich 75 % Entschädigung durch
      Fahrkartenverkäufer oder Reiseveranstalter. -/
  | erstattungPlus75Prozent
  /-- Keine Haftung nach Art. 12 Abs. 3 oder 4 (z. B. wirksamer Hinweis auf getrennte Verträge
      nach Abs. 5 oder getrennte geschäftliche Transaktionen). -/
  | keineHaftungArt12
  /-- Nachweis der Informationserteilung (Beweislast nach Abs. 6) oder Tatbestand offen. -/
  | offen
deriving DecidableEq, Repr

/-- Art. 12 Abs. 2 bis 6: Haftungsfolge bei verpasstem Anschluss.
    * `einzigeTransaktion`: Kauf im Rahmen einer einzigen geschäftlichen Transaktion.
    * `eigeneInitiativeKombiniert`: Bei Fahrkartenverkäufer/Reiseveranstalter: Kombination auf
      eigene Initiative (Art. 12 Abs. 4).
    * `hinweisGetrennteVertraegeDokumentiert`: Auf Fahrkarte/Unterlage/wiedergabefähigem
      elektronischem Format angegeben, dass getrennte Beförderungsverträge vorliegen (Art. 12 Abs. 5).
    * `vorKaufInformiertNachgewiesen`: Nachweis durch den Verkäufer (Beweislast nach Abs. 6!),
      dass der Fahrgast vor dem Kauf informiert wurde (`some true` = nachgewiesen, `some false` =
      nicht nachgewiesen/nicht erfolgt, `none` = Beweislage ungeklärt → bei dokumentiertem Hinweis
      greift nach **Lesart Beweislast** zugunsten des Fahrgasts die Haftung, sofern der Verkäufer
      den Nachweis nicht führt; das Modell bildet fehlenden Nachweis explizit über `some false` ab
      und gibt bei offenem Sachverhalt `offen` zurück). -/
def durchgangsHaftungArt12 (rolle : VerkaeuferRolle) (einzigeTransaktion : Bool)
    (anschlussVerpasst : Bool) (eigeneInitiativeKombiniert : Bool)
    (hinweisGetrennteVertraegeDokumentiert : Bool)
    (vorKaufInformiertNachgewiesen : Option Bool) : DurchgangsHaftungsfolge :=
  if !einzigeTransaktion || !anschlussVerpasst then .keineHaftungArt12
  else
    let ausschlussNachAbs5 : Ergebnis :=
      if !hinweisGetrennteVertraegeDokumentiert then .nein
      else match vorKaufInformiertNachgewiesen with
        | some true => .ja
        | some false => .nein
        | none => .offen
    match ausschlussNachAbs5 with
    | .ja => .keineHaftungArt12
    | .offen => .offen
    | .nein =>
      match rolle with
      | .eisenbahnunternehmen => .haftungNachArt18_19_20
      | .fahrkartenverkaeuferOderReiseveranstalter =>
        if eigeneInitiativeKombiniert then .erstattungPlus75Prozent
        else .keineHaftungArt12

/-- Art. 12 Abs. 4: Berechnet die 75-%-Zusatzentschädigung (abgerundet in Cent) sowie den
    Gesamtanspruch (100 % Erstattung + 75 % Entschädigung) bei Haftung des Fahrkartenverkäufers
    oder Reiseveranstalters. -/
def durchgangsEntschaedigung75ProzentCent (gesamtpreisCent : Cent) : Cent :=
  (gesamtpreisCent * 75) / 100

def durchgangsGesamtanspruchVerkaeuferCent (gesamtpreisCent : Cent) : Cent :=
  gesamtpreisCent + durchgangsEntschaedigung75ProzentCent gesamtpreisCent

/-- Art. 12 Abs. 7 Satz 2: Erfolgte die Zahlung der Erstattung und Entschädigung nach Abs. 4
    fristgerecht binnen 30 Tagen nach Eingang des Antrags? -/
def zahlungsfristArt12Eingehalten (tageNachAntrag : Nat) : Bool :=
  tageNachAntrag ≤ 30

-- Schwellen-, Grenz- und Struktursätze --

theorem geltung_stichtage_und_ausnahmen :
    -- Art. 41: Geltungsbeginn 7. Juni 2023 (6./7. Juni)
    voAnwendbar 20230606 true .fernverkehrInternationalEU .sonstigeVorschrift (some false) = .nein ∧
    voAnwendbar 20230607 true .fernverkehrInternationalEU .sonstigeVorschrift (some false) = .ja ∧
    -- Art. 2 Abs. 1: ohne Genehmigung nach RL 2012/34/EU nicht anwendbar
    voAnwendbar 20230607 false .fernverkehrInternationalEU .sonstigeVorschrift (some false) = .nein ∧
    -- Art. 2 Abs. 2: historische/touristische Dienste — Art. 13/14 unabdingbar, sonst ausnahmefähig
    voAnwendbar 20230607 true .historischOderTouristisch .haftungUndVersicherungArt13_14 (some true) = .ja ∧
    voAnwendbar 20230607 true .historischOderTouristisch .sonstigeVorschrift (some true) = .nein ∧
    voAnwendbar 20230607 true .historischOderTouristisch .sonstigeVorschrift none = .offen ∧
    -- Art. 2 Abs. 4: höchstens 5 Jahre Verlängerung (5 vs. 6)
    ausnahmeAbs4VerlaengerungZulaessig true 5 = true ∧
    ausnahmeAbs4VerlaengerungZulaessig true 6 = false ∧
    ausnahmeAbs4VerlaengerungZulaessig false 5 = false ∧
    -- Art. 2 Abs. 5: Art.-10-Ausnahme bis 7. Juni 2030 (20300607 vs. 20300608)
    ausnahmeArt10Zulaessig 20300607 (some true) = .ja ∧
    ausnahmeArt10Zulaessig 20300608 (some true) = .nein ∧
    ausnahmeArt10Zulaessig 20300607 none = .offen ∧
    -- Art. 2 Abs. 8: Regionalverkehr — Kernbestand und Übergangsfrist bis 7. Juni 2028 (20280607/20280608)
    voAnwendbar 20230607 true .regionalverkehr .regionalKernOhneUebergang (some true) = .ja ∧
    voAnwendbar 20280607 true .regionalverkehr .regionalUebergangBis2028 (some true) = .nein ∧
    voAnwendbar 20280608 true .regionalverkehr .regionalUebergangBis2028 (some true) = .ja ∧
    -- Stadt- und Vorortverkehr: Kernbestand Abs. 8 UAbs. 1 unabdingbar, Art. 6 aber ausnahmefähig
    voAnwendbar 20230607 true .stadtOderVorortverkehr .kernbestandArt2Abs8UAbs1 (some true) = .ja ∧
    voAnwendbar 20230607 true .stadtOderVorortverkehr .regionalKernOhneUebergang (some true) = .nein := by
  decide

theorem fahrrad_grenzen_und_stichtag :
    -- Art. 6 Abs. 4 i. V. m. Art. 41 Abs. 3: Geltungsbeginn 7. Juni 2025 (20250606/20250607)
    fahrradStellplaetzeKonform 20250606 true false 2 none none = .ja ∧
    fahrradStellplaetzeKonform 20250607 true false 3 none none = .nein ∧
    fahrradStellplaetzeKonform 20250607 true false 4 none none = .ja ∧
    -- Speise-, Schlaf- oder Liegewagen ausgenommen
    fahrradStellplaetzeKonform 20250607 true true 0 none none = .ja ∧
    -- Mitgliedstaatliche höhere Mindestzahl (z. B. 8) geht vor (7 vs. 8)
    fahrradStellplaetzeKonform 20250607 true false 7 (some 4) (some 8) = .nein ∧
    fahrradStellplaetzeKonform 20250607 true false 8 (some 4) (some 8) = .ja ∧
    -- Planzahl unter 4 → Wertungsfrage Angemessenheit (offen)
    fahrradStellplaetzeKonform 20250607 true false 2 (some 2) none = .offen ∧
    -- Art. 6 Abs. 1 und 3: Mitnahmeanspruch und Verweigerung bei gebuchtem Fahrrad
    fahrradMitnahmeAnspruch 20230607 (some false) (some true) = .ja ∧
    fahrradMitnahmeAnspruch 20230607 (some true) (some true) = .nein ∧
    fahrradMitnahmeAnspruch 20230607 none (some true) = .offen ∧
    fahrradVerweigerungFolgerechte 20230607 true (some false) = .ja ∧
    fahrradVerweigerungFolgerechte 20230607 true (some true) = .nein ∧
    fahrradVerweigerungFolgerechte 20230607 true none = .offen := by
  decide

theorem durchgangsfahrkarte_haftung_und_fristen :
    -- Art. 7: Zwingendes Recht vs. günstigere Bedingungen
    vertragsklauselVerbindlich .einschraenkend = .nein ∧
    vertragsklauselVerbindlich .guenstiger = .ja ∧
    vertragsklauselVerbindlich .unklar = .offen ∧
    -- Art. 12 Abs. 1: Angebotspflicht im Fernverkehr vs. Regionalverkehr-Übergangsfrist 2028
    durchgangsfahrkarteAngebotspflicht 20230607 true false true none = .ja ∧
    durchgangsfahrkarteAngebotspflicht 20280607 true true true (some true) = .nein ∧
    durchgangsfahrkarteAngebotspflicht 20280608 true true true (some true) = .ja ∧
    durchgangsfahrkarteAngebotspflicht 20230607 true false false none = .offen ∧
    -- Art. 12 Abs. 3 bis 6: Eisenbahnunternehmen vs. Fahrkartenverkäufer/Reiseveranstalter
    durchgangsHaftungArt12 .eisenbahnunternehmen true true false false (some false) =
      .haftungNachArt18_19_20 ∧
    durchgangsHaftungArt12 .eisenbahnunternehmen true true false true (some true) =
      .keineHaftungArt12 ∧
    durchgangsHaftungArt12 .eisenbahnunternehmen true true false true (some false) =
      .haftungNachArt18_19_20 ∧
    durchgangsHaftungArt12 .eisenbahnunternehmen true true false true none =
      .offen ∧
    durchgangsHaftungArt12 .fahrkartenverkaeuferOderReiseveranstalter true true true false (some false) =
      .erstattungPlus75Prozent ∧
    durchgangsHaftungArt12 .fahrkartenverkaeuferOderReiseveranstalter true true true true (some true) =
      .keineHaftungArt12 ∧
    -- Art. 12 Abs. 4: 100 % Erstattung + 75 % Entschädigung (z. B. 100,00 EUR → 175,00 EUR)
    durchgangsEntschaedigung75ProzentCent 10000 = 7500 ∧
    durchgangsGesamtanspruchVerkaeuferCent 10000 = 17500 ∧
    -- Art. 12 Abs. 7: 30-Tage-Frist (30 vs. 31)
    zahlungsfristArt12Eingehalten 30 = true ∧
    zahlungsfristArt12Eingehalten 31 = false := by
  decide

end EuLawLean.Bahn
