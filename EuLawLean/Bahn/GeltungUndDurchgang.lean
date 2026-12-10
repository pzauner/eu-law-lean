import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Bahnfahrgastrechte: Anwendungsbereich, Fahrräder und Durchgangsfahrkarten (VO (EU) 2021/782)

Fassung: Amtsblatt der EU L 172 vom 17. 5. 2021, S. 1 (`32021R0782`, Neufassung).

Verordnungscharakter (Art. 41):
Die Verordnung (EU) 2021/782 ist in allen ihren Teilen verbindlich und gilt unmittelbar in jedem
Mitgliedstaat seit dem 7. Juni 2023 (Art. 41 UAbs. 2 und 4); für Art. 6 Abs. 4 (Fahrradstellplätze
bei der Einleitung von Vergabeverfahren für neue Fahrzeuge oder umfangreichen Aufrüstungen mit
neuer Genehmigung) gilt der gesonderte Anwendungsbeginn am 7. Juni 2025 (Art. 41 UAbs. 3).

Modelliert:
* Art. 41 UAbs. 2 bis 4 und Art. 2 Abs. 1 bis 6, 8: Unmittelbare Geltung ab 7. Juni 2023
  (Art. 6 Abs. 4 ab 7. Juni 2025), unionsweiter Anwendungsbereich für von nach RL 2012/34/EU
  genehmigten Eisenbahnunternehmen erbrachte internationale und inländische Dienste sowie die
  mitgliedstaatlichen Ausnahmebefugnisse (historische/touristische Dienste ohne Art. 13 und 14;
  Fortgeltung vor dem 6. Juni 2021 nach VO (EG) Nr. 1371/2007 gewährter Alt-Ausnahmen als Parameter
  `altAusnahmeAbs3Aktiv` nach Art. 2 Abs. 3; befristete Verlängerung inländischer Alt-Ausnahmen nach
  Art. 2 Abs. 4 um höchstens 60 Monate / fünf Jahre samt Enddatum für Art. 15, 17, 19, Art. 20
  Abs. 2 Buchst. a und b sowie Art. 30 Abs. 2; Art.-10-Ausnahme bis 7. Juni 2030 bei technischer
  Undurchführbarkeit; Ausnahmen für Stadt-, Vorort-, Regional- und Drittlands-Fernverkehr samt
  unabdingbarem Kernbestand nach Art. 2 Abs. 8 UAbs. 1 und 2 sowie der Übergangsfrist bis
  7. Juni 2028 für Art. 12 Abs. 1 und Art. 18 Abs. 3 im Regionalverkehr).
* Art. 6 Abs. 1, 3 und 4 (i. V. m. Art. 41 UAbs. 3): Grundsätzlicher Fahrradmitnahmeanspruch samt
  Einschränkungsvorbehalt nach Abs. 3 und differenziertem Entgeltstatus (`FahrradEntgeltStatus`),
  Eröffnung der Folgerechte nach Art. 18, 19 und Art. 20 Abs. 2 bei unberechtigter
  Beförderungsverweigerung trotz Buchung sowie Mindestzahl von vier Fahrradstellplätzen (oder
  höherer mitgliedstaatlicher Mindestzahl > 4 bzw. Planwert nach Abs. 5) bei ab dem 7. Juni 2025
  eingeleiteten Vergabeverfahren für neue Fahrzeuge oder ab diesem Datum erfolgenden umfangreichen
  Aufrüstungen mit neuer Genehmigung (ohne Speise-, Schlaf- oder Liegewagen).
* Art. 7 Abs. 1 und 2: Zwingender Charakter der Verordnung zugunsten der Fahrgäste (Unverbindlichkeit
  einschränkender Vertragsklauseln; Zulässigkeit günstigerer Bedingungen).
* Art. 12 Abs. 1 und 3 bis 7 (Abs. 2 Vorabinformationspflicht wörtlich zitiert; Haftungsrelevanz
  über Abs. 5 und 6 abgebildet): Angebotspflicht für Durchgangsfahrkarten bei einem einzigen
  Eisenbahnunternehmen (einschließlich derselbe Eigentümer oder hundertprozentige
  Tochtergesellschaften gemäß Abs. 1 UAbs. 2) im Fern- und Regionalverkehr (samt Ausnahmestatus nach
  Art. 2 Abs. 6 Buchst. b und Übergangsfrist Art. 2 Abs. 8 UAbs. 3), Haftung als Durchgangsfahrkarte
  bei Kauf in einer einzigen geschäftlichen Transaktion beim Eisenbahnunternehmen (Abs. 3: Art. 18,
  19, 20) sowie bei eigeninitiativ gebündelten Fahrkarten durch Fahrkartenverkäufer oder
  Reiseveranstalter (Abs. 4: Erstattung des Gesamtbetrags zuzüglich 75 % Entschädigung), kumulative
  Haftungsausschlussbedingungen nach Abs. 5, Beweislast nach Abs. 6 und 30-Tage-Zahlungsfrist nach
  Abs. 7.

Nicht modelliert:
* Konkrete mitgliedstaatliche Ausnahmelisten (ob ein bestimmter Mitgliedstaat eine zulässige
  Ausnahme tatsächlich erklärt hat oder eine Alt-Ausnahme nach Art. 2 Abs. 3 noch fortgilt, wird als
  Parameter `Option Bool` übergeben und führt bei `none` zu `Ergebnis.offen`), Mitteilungs- und
  Begründungspflichten der Mitgliedstaaten gegenüber der Kommission (Art. 2 Abs. 7) sowie die
  zweijährliche Überprüfungspflicht nach Art. 2 Abs. 5 Satz 2.
* Begriffsbestimmungen des Art. 3 im Einzelnen (Verweise auf RL 2012/34/EU), allgemeines
  Diskriminierungsverbot (Art. 5), Informations- und Buchungspflichten der Art. 8 bis 11, Haftung
  bei Personenschäden und Gepäck nach Kapitel III (Art. 13 bis 16) sowie CIV-Regeln in Anhang I.
* Inhaltliche Aufstellung, öffentliche Anhörung und Veröffentlichung von Fahrradplänen (Art. 6
  Abs. 5 und 6) sowie Detailregeln zur Beaufsichtigung von Fahrrädern ohne Stellplatz (Art. 6 Abs. 2).
* Eigenständige Sanktionierung einer Verletzung der bloßen Vorabinformationspflicht nach Art. 12
  Abs. 2 außerhalb der Haftungsfolgen nach Abs. 3 bis 6, weitergehende nationale
  Schadensersatzansprüche neben Art. 12 Abs. 4 UAbs. 1 (Art. 12 Abs. 4 UAbs. 2) und realistische
  Mindestanschlusszeiten (ErwG 26).
-/

namespace EuLawLean.Bahn

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20230607` für den 7. Juni 2023). -/
abbrev DatumZahl := Nat

/-- Geldbetrag in Eurocent (z. B. `400` für 4,00 EUR). -/
abbrev Cent := Nat

/-- Verstrichene kalendarische Frist in vollen Monaten zuzüglich darüber hinausgehender Tage
    (z. B. `⟨1, 0⟩` = genau ein Monat, `⟨1, 1⟩` = ein Monat und ein Tag).
    Vermeidet ein ungenaues Abrunden angebrochener Monate auf bloße Monats-`Nat`. -/
structure VerstricheneFrist where
  monate : Nat
  zusaetzlicheTage : Nat
deriving DecidableEq, Repr

/-- Liegt eine verstrichene Frist noch innerhalb von höchstens `maxMonate` Monaten
    (weniger als `maxMonate` volle Monate oder genau `maxMonate` Monate bei `0` zusätzlichen Tagen)? -/
def innerhalbMonate (f : VerstricheneFrist) (maxMonate : Nat) : Bool :=
  f.monate < maxMonate || (f.monate == maxMonate && f.zusaetzlicheTage == 0)

/-- Verordnung (EU) 2021/782 über die Rechte und Pflichten der Fahrgäste im Eisenbahnverkehr. -/
def bahnVO : Rechtsakt where
  celex := "32021R0782"
  kurz := "VO (EU) 2021/782"
  titel := "Verordnung (EU) 2021/782 über die Rechte und Pflichten der Fahrgäste im Eisenbahnverkehr \
    (Neufassung)"
  fassung := "Amtsblatt L 172 vom 17. 5. 2021, S. 1"

-- Wörtliche Zitate --

def art41_geltung : Zitat := zitat "32021R0782" "Art. 41 UAbs. 2 bis 4"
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

def art2_3 : Zitat := zitat "32021R0782" "Art. 2 Abs. 3"
  "Ausnahmen, die gemäß Artikel 2 Absätze 4 und 6 der Verordnung (EG) Nr. 1371/2007 vor dem \
  6. Juni 2021 gewährt wurden, bleiben bis zum Ablauf dieser Ausnahmen gültig. Ausnahmen, die gemäß \
  Artikel 2 Absatz 5 der Verordnung (EG) Nr. 1371/2007 vor dem 6. Juni 2021 gewährt wurden, bleiben \
  bis zum 7. Juni 2023 gültig."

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

def art6_4 : Zitat := zitat "32021R0782" "Art. 6 Abs. 4 UAbs. 1"
  "Bei der Einleitung von Vergabeverfahren für neue Fahrzeuge oder bei einer umfangreichen \
  Aufrüstung von Fahrzeugen, die eine neue Genehmigung für das Inverkehrbringen von Fahrzeugen \
  gemäß Artikel 21 Absatz 12 der Richtlinie (EU) 2016/797 des Europäischen Parlaments und des Rates \
  (12) erforderlich macht, stellen Eisenbahnunternehmen sicher, dass es in Zugbildungen mit diesen \
  Fahrzeugen eine angemessene Anzahl von Fahrradstellplätzen gibt. Dieser Unterabsatz gilt nicht \
  für Speise-, Schlaf- oder Liegewagen."

def art6_4_uabs2_3 : Zitat := zitat "32021R0782" "Art. 6 Abs. 4 UAbs. 2 Satz 3 und UAbs. 3"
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

def art12_2_3 : Zitat := zitat "32021R0782" "Art. 12 Abs. 2 und 3"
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

def art12_5_6 : Zitat := zitat "32021R0782" "Art. 12 Abs. 5 und 6"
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

/-- Parameter einer mitgliedstaatlichen Verlängerung nach Art. 2 Abs. 4 (im Anschluss an eine
    inländische Alt-Ausnahme gemäß Art. 2 Abs. 4 VO (EG) Nr. 1371/2007). -/
structure VerlaengerungArt2Abs4 where
  /-- Bestand vor Ablauf eine inländische Alt-Ausnahme nach Art. 2 Abs. 4 VO (EG) Nr. 1371/2007? -/
  hatteAltAusnahmeVO1371 : Bool
  /-- Verlängerungsdauer in Monaten (höchstens fünf Jahre = `60` Monate ab Ablauf der Alt-Ausnahme). -/
  verlaengerungMonate : Nat
  /-- Enddatum des Verlängerungszeitraums (`YYYYMMDD`). -/
  verlaengerungEnddatum : DatumZahl
deriving DecidableEq, Repr

/-- Art. 2 Abs. 4: Ist am `stichtag` eine mitgliedstaatliche Verlängerung einer früheren
    inländischen Ausnahme nach Art. 2 Abs. 4 VO (EG) Nr. 1371/2007 zulässig und noch wirksam?
    Erfordert eine vor Ablauf fortbestehende Alt-Ausnahme, eine Verlängerungsdauer von
    `0 < verlaengerungMonate ≤ 60` (höchstens fünf Jahre ab Ablauf der Alt-Ausnahme) sowie ein
    `stichtag` innerhalb der Geltung der Verordnung bis einschließlich `verlaengerungEnddatum`. -/
def ausnahmeAbs4VerlaengerungZulaessig (stichtag : DatumZahl) (hatteAltAusnahmeVO1371 : Bool)
    (verlaengerungMonate : Nat) (verlaengerungEnddatum : DatumZahl) : Bool :=
  stichtag ≥ 20230607 && hatteAltAusnahmeVO1371 &&
    verlaengerungMonate > 0 && verlaengerungMonate ≤ 60 &&
    stichtag ≤ verlaengerungEnddatum

/-- Art. 2 Abs. 5: Darf ein Mitgliedstaat am `stichtag` Art. 10 (Echtzeitdaten) ausnehmen?
    Zulässig vom 7. Juni 2023 bis einschließlich 7. Juni 2030, wenn die Weitergabe für den
    Infrastrukturbetreiber technisch nicht durchführbar ist (`none` → `offen`). -/
def ausnahmeArt10Zulaessig (stichtag : DatumZahl)
    (technischUndurchfuehrbar : Option Bool) : Ergebnis :=
  if stichtag < 20230607 then .nein
  else if stichtag > 20300607 then .nein
  else match technischUndurchfuehrbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 2 Abs. 1 bis 6, 8 und Art. 41 UAbs. 2 und 4: Ist eine Vorschriftengruppe der VO (EU)
    2021/782 auf den Schienenverkehrsdienst anwendbar?
    * `genehmigtNachRL2012_34`: Genehmigung des Eisenbahnunternehmens nach RL 2012/34/EU (Art. 2
      Abs. 1).
    * `msAusnahmeGewaehrt`: Hat der Mitgliedstaat von einer unionsrechtlich zulässigen
      Ausnahmebefugnis nach Art. 2 Abs. 2, 4, 5 oder 6 tatsächlich Gebrauch gemacht (`some true` =
      Ausnahme aktiv, `some false` = keine Ausnahme, `none` = nationaler Ausnahmestatus nicht im
      Modell → `offen`)?
    * `altAusnahmeAbs3Aktiv`: Gilt am `stichtag` noch eine vor dem 6. Juni 2021 nach Art. 2 Abs. 4
      oder Abs. 6 VO (EG) Nr. 1371/2007 gewährte Alt-Ausnahme fort (Art. 2 Abs. 3 Satz 1)? Bei
      inländischem Fernverkehr (außer den bereits nach VO 1371/2007 unabdingbaren Haftungs- und
      Versicherungspflichten Art. 13/14) führt `none` ehrlich zu `offen`. Alt-Ausnahmen nach Art. 2
      Abs. 5 VO (EG) Nr. 1371/2007 (Stadt-, Vorort- und Regionalverkehr) liefen nach Art. 2 Abs. 3 Satz 2
      bereits zum 7. Juni 2023 aus.
    * `verlaengerungAbs4`: Für `fernverkehrInlaendisch` und `verlaengerungsfaehigArt2Abs4` wird
      `ausnahmeAbs4VerlaengerungZulaessig` angebunden (höchstens 60 Monate + Enddatum).
    * Hinweis zu `regionalUebergangBis2028`: Bis 7. Juni 2028 (`≤ 20280607`) darf der Mitgliedstaat
      Regionalverkehr von Art. 12 Abs. 1 und Art. 18 Abs. 3 ausnehmen; ab dem 8. Juni 2028
      (`> 20280607`) greift Art. 2 Abs. 8 UAbs. 2 zwingend (`.ja`). -/
def voAnwendbar (stichtag : DatumZahl) (genehmigtNachRL2012_34 : Bool)
    (dienst : DienstArt) (gruppe : Vorschriftengruppe)
    (msAusnahmeGewaehrt : Option Bool)
    (altAusnahmeAbs3Aktiv : Option Bool)
    (verlaengerungAbs4 : Option VerlaengerungArt2Abs4) : Ergebnis :=
  if stichtag < 20230607 || !genehmigtNachRL2012_34 then .nein
  else
    let pruefeMsAusnahme (ausnahmeZulaessig : Bool) : Ergebnis :=
      if !ausnahmeZulaessig then .ja
      else match msAusnahmeGewaehrt with
        | some true => .nein
        | some false => .ja
        | none => .offen
    match dienst, gruppe with
    | .historischOderTouristisch, .haftungUndVersicherungArt13_14 => .ja
    | .historischOderTouristisch, _ => pruefeMsAusnahme true
    | .internationalErheblichAusserhalbEU, _ =>
      match altAusnahmeAbs3Aktiv with
      | some true => .nein
      | some false => pruefeMsAusnahme true
      | none =>
        match msAusnahmeGewaehrt with
        | some true => .nein
        | _ => .offen
    | .stadtOderVorortverkehr, .haftungUndVersicherungArt13_14 => .ja
    | .stadtOderVorortverkehr, .kernbestandArt2Abs8UAbs1 => .ja
    | .stadtOderVorortverkehr, _ => pruefeMsAusnahme true
    | .regionalverkehr, .haftungUndVersicherungArt13_14 => .ja
    | .regionalverkehr, .kernbestandArt2Abs8UAbs1 => .ja
    | .regionalverkehr, .regionalKernOhneUebergang => .ja
    | .regionalverkehr, .regionalUebergangBis2028 => pruefeMsAusnahme (stichtag ≤ 20280607)
    | .regionalverkehr, _ => pruefeMsAusnahme true
    | .fernverkehrInlaendisch, .haftungUndVersicherungArt13_14 => .ja
    | .fernverkehrInlaendisch, g =>
      match altAusnahmeAbs3Aktiv with
      | some true => .nein
      | none => .offen
      | some false =>
        match g with
        | .verlaengerungsfaehigArt2Abs4 =>
          let zulaessig : Bool :=
            match verlaengerungAbs4 with
            | some v =>
              ausnahmeAbs4VerlaengerungZulaessig stichtag v.hatteAltAusnahmeVO1371
                v.verlaengerungMonate v.verlaengerungEnddatum
            | none => false
          pruefeMsAusnahme zulaessig
        | .echtzeitdatenArt10 => pruefeMsAusnahme (stichtag ≤ 20300607)
        | _ => .ja
    | .fernverkehrInternationalEU, .echtzeitdatenArt10 => pruefeMsAusnahme (stichtag ≤ 20300607)
    | .fernverkehrInternationalEU, _ => .ja

-- Fahrräder (Art. 6 und Art. 41 UAbs. 3) --

/-- Entgeltstatus für die Fahrradmitnahme nach Art. 6 Abs. 1 Satz 1 („gegebenenfalls gegen Zahlung
    eines zumutbaren Entgelts“). -/
inductive FahrradEntgeltStatus where
  /-- Kein Entgelt erhoben. -/
  | keinEntgelt
  /-- Ein zumutbares Entgelt wird erhoben und wurde entrichtet. -/
  | zumutbarGezahlt
  /-- Ein zumutbares Entgelt wird erhoben, wurde aber nicht entrichtet. -/
  | zumutbarNichtGezahlt
  /-- Ein unzumutbares Entgelt wird verlangt: Art. 6 Abs. 1 Satz 1 erlaubt nur ein zumutbares
      Entgelt; die konkrete Durchsetzungsfolge (kostenlose Mitnahme oder Herabsetzung auf das
      zumutbare Maß nach nationalem Recht) ist nicht durch die Verordnung festgelegt (`offen`). -/
  | unzumutbar
  /-- Ob ein Entgelt erhoben, zumutbar oder entrichtet ist, bleibt ungeklärt (`offen`). -/
  | unklar
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1 und 3: Besteht im konkreten Zug ein Anspruch auf Mitnahme eines Fahrrads?
    Die Einschränkungsgründe nach Abs. 3 (Sicherheit, betriebliche Gründe/Kapazität in der
    Hauptverkehrszeit, Fahrzeugbauart, Gewicht/Abmessungen) sind Wertungs- bzw. Tatsachenfragen
    (`none` → `offen`). Der Entgeltstatus wird über `FahrradEntgeltStatus` abgebildet. -/
def fahrradMitnahmeAnspruch (stichtag : DatumZahl) (einschraenkungArt6Abs3 : Option Bool)
    (entgelt : FahrradEntgeltStatus) : Ergebnis :=
  if stichtag < 20230607 then .nein
  else match einschraenkungArt6Abs3 with
    | some true => .nein
    | none => .offen
    | some false =>
      match entgelt with
      | .keinEntgelt => .ja
      | .zumutbarGezahlt => .ja
      | .zumutbarNichtGezahlt => .nein
      | .unzumutbar => .offen
      | .unklar => .offen

/-- Art. 6 Abs. 1 UAbs. 3: Eröffnet die unberechtigte Verweigerung der Fahrradbeförderung trotz
    Buchung dem Grunde nach die Folgerechte nach Art. 18 (Weiterreise/Erstattung), Art. 19
    (Entschädigung) und Art. 20 Abs. 2 (Hilfeleistung)?
    * Hängt daran, ob die Verweigerung „ohne berechtigten Grund“ erfolgte
      (`berechtigterGrund = none` → `offen`).
    * **Lesart (Rechtsgrundverweisung):** `.ja` stellt lediglich fest, dass der Verweis des Art. 6
      Abs. 1 UAbs. 3 dem Grunde nach eröffnet ist. Ein konkreter Entschädigungsanspruch nach
      Art. 19 besteht damit nur vorbehaltlich der eigenen Voraussetzungen des Art. 19 (insbesondere
      Verspätungsschwelle ab 60 Minuten nach Abs. 1, Mindestbetrag nach Abs. 8 sowie Ausschluss- und
      Befreiungstatbestände nach Abs. 9 und 10). -/
def fahrradVerweigerungFolgerechte (stichtag : DatumZahl) (fahrradGebucht : Bool)
    (berechtigterGrund : Option Bool) : Ergebnis :=
  if stichtag < 20230607 || !fahrradGebucht then .nein
  else match berechtigterGrund with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Art. 6 Abs. 4 i. V. m. Art. 41 UAbs. 3: Genügt eine Zugbildung mit neu beschafften oder
    umfangreich aufgerüsteten Fahrzeugen (ohne Speise-, Schlaf- oder Liegewagen) der Pflicht zur
    Bereitstellung von Fahrradstellplätzen?
    * Auslöser ist das `vergabeOderAufruestungsDatum` (Einleitung von Vergabeverfahren für neue
      Fahrzeuge oder umfangreiche Aufrüstung mit neuer Inverkehrbringungsgenehmigung gemäß Art. 21
      Abs. 12 RL (EU) 2016/797) ab dem **7. Juni 2025** (`≥ 20250607`, Art. 41 UAbs. 3).
    * Hat ein Mitgliedstaat für die betreffende Dienstart eine **höhere** Mindestzahl als 4
      festgelegt (`m > 4`), tritt diese an die Stelle der nach UAbs. 2 ermittelten Zahl (Abs. 4
      UAbs. 3). Eine mitgliedstaatliche Angabe `≤ 4` unterläuft die Plan-Logik des UAbs. 2 nicht.
    * Andernfalls gilt eine im Plan nach Abs. 5 festgelegte Zahl; fehlt ein Plan oder eine
      Zahlenangabe im Plan, müssen mindestens **4 Fahrradstellplätze** vorhanden sein (Abs. 4
      UAbs. 2 Satz 3). Ob eine im Plan festgelegte Zahl unter 4 im Einzelfall „angemessen“ ist
      (vgl. ErwG 17), wird als unbestimmter Rechtsbegriff nicht durch das Modell entschieden
      (`offen`). -/
def fahrradStellplaetzeKonform (vergabeOderAufruestungsDatum : DatumZahl)
    (neubeschaffungOderGrosseAufruestung : Bool) (speiseSchlafOderLiegewagen : Bool)
    (vorhandeneStellplaetze : Nat) (planAnzahl : Option Nat)
    (msMindestzahl : Option Nat) : Ergebnis :=
  if vergabeOderAufruestungsDatum < 20250607 || !neubeschaffungOderGrosseAufruestung
      || speiseSchlafOderLiegewagen then
    .ja
  else
    let pruefePlanOderVier : Ergebnis :=
      match planAnzahl with
      | none => if vorhandeneStellplaetze ≥ 4 then .ja else .nein
      | some p =>
        if p < 4 then .offen -- Angemessenheit einer Planzahl unter 4 (ErwG 17) nicht modelliert
        else if vorhandeneStellplaetze ≥ p then .ja else .nein
    match msMindestzahl with
    | some m =>
      if m > 4 then
        if vorhandeneStellplaetze ≥ m then .ja else .nein
      else
        pruefePlanOderVier
    | none => pruefePlanOderVier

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

/-- Betreiberkonstellation nach Art. 12 Abs. 1 UAbs. 1 und 2. -/
inductive BetreiberKonstellationArt12 where
  /-- Ein einziges Eisenbahnunternehmen betreibt die beteiligten Dienste. -/
  | einzigesEisenbahnunternehmen
  /-- Mehrere Eisenbahnunternehmen, die demselben Eigentümer gehören (Art. 12 Abs. 1 UAbs. 2). -/
  | derselbeEigentuemer
  /-- Mehrere Eisenbahnunternehmen, die hundertprozentige Tochtergesellschaften eines der
      beteiligten Eisenbahnunternehmen sind (Art. 12 Abs. 1 UAbs. 2). -/
  | hundertprozentigeTochtergesellschaften
  /-- Mehrere unabhängige Eisenbahnunternehmen (einschließlich bloßer Minderheitsbeteiligungen
      ohne gemeinsamen Eigentümer): nur Bemühens- und Zusammenarbeitspflicht nach Abs. 1 Satz 2. -/
  | unabhaengigeUnternehmen
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1 i. V. m. Art. 2 Abs. 2, 6 und 8: Ist das Eisenbahnunternehmen verpflichtet,
    Durchgangsfahrkarten anzubieten?
    * Zwingende Angebotspflicht im Fern- und Regionalverkehr, wenn ein einziges Eisenbahnunternehmen
      (einschließlich Unternehmen desselben Eigentümers oder hundertprozentiger
      Tochtergesellschaften nach Art. 12 Abs. 1 UAbs. 2) den Dienst betreibt.
    * Bei Regionalverkehr bleibt die mitgliedstaatliche Übergangsausnahme bis 7. Juni 2028 nach
      Art. 2 Abs. 8 UAbs. 3 vorbehalten.
    * Bei internationalen Diensten mit erheblichem Drittlandsanteil nach Art. 2 Abs. 6 Buchst. b
      greift eine mitgliedstaatliche Ausnahme nach `msAusnahmeGewaehrt` vorrangig; ohne Ausnahme gilt
      für diese Fernverkehrsdienste Art. 12 Abs. 1.
    * Bei anderen Diensten (Stadt- und Vorortverkehr, historische Dienste ohne Ausnahme) oder mehreren
      unabhängigen Unternehmen besteht nur eine Bemühenspflicht („alle zumutbaren Anstrengungen“
      → `offen`), sofern keine zulässige mitgliedstaatliche Ausnahme eingreift. -/
def durchgangsfahrkarteAngebotspflicht (stichtag : DatumZahl) (dienst : DienstArt)
    (betreiber : BetreiberKonstellationArt12) (msAusnahmeGewaehrt : Option Bool) : Ergebnis :=
  if stichtag < 20230607 then .nein
  else
    let einzigesUnternehmen : Bool :=
      match betreiber with
      | .unabhaengigeUnternehmen => false
      | _ => true
    match dienst with
    | .fernverkehrInlaendisch | .fernverkehrInternationalEU =>
      if einzigesUnternehmen then .ja else .offen
    | .regionalverkehr =>
      if stichtag ≤ 20280607 then
        match msAusnahmeGewaehrt with
        | some true => .nein
        | some false => if einzigesUnternehmen then .ja else .offen
        | none => .offen
      else
        if einzigesUnternehmen then .ja else .offen
    | .internationalErheblichAusserhalbEU =>
      match msAusnahmeGewaehrt with
      | some true => .nein
      | none => .offen
      | some false => if einzigesUnternehmen then .ja else .offen
    | .stadtOderVorortverkehr | .historischOderTouristisch =>
      match msAusnahmeGewaehrt with
      | some true => .nein
      | _ => .offen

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
  /-- Keine Haftung nach Art. 12 Abs. 3 oder 4 (z. B. fehlende Eigeninitiative des Verkäufers,
      wirksamer Hinweis auf getrennte Verträge nach Abs. 5 oder getrennte Transaktionen). -/
  | keineHaftungArt12
  /-- Nachweis der Informationserteilung (Beweislast nach Abs. 6) oder Tatbestand offen. -/
  | offen
deriving DecidableEq, Repr

/-- Art. 12 Abs. 2 bis 6: Haftungsfolge bei verpasstem Anschluss.
    * `einzigeTransaktion`: Kauf im Rahmen einer einzigen geschäftlichen Transaktion.
    * `eigeneInitiativeKombiniert`: Bei Fahrkartenverkäufer/Reiseveranstalter: Kombination auf
      eigene Initiative (Art. 12 Abs. 4). Fehlt die Eigeninitiative, ist der Haftungstatbestand des
      Abs. 4 gar nicht ausgelöst → zwingend `.keineHaftungArt12` (vorrangig vor Abs. 5).
    * `hinweisGetrennteVertraegeDokumentiert`: Auf Fahrkarte/Unterlage/wiedergabefähigem
      elektronischem Format angegeben, dass getrennte Beförderungsverträge vorliegen (Art. 12 Abs. 5).
    * `vorKaufInformiertNachgewiesen`: Die Beweislast für die rechtzeitige Information vor dem Kauf
      liegt nach Art. 12 Abs. 6 beim verkaufenden Unternehmen bzw. Verkäufer/Veranstalter:
      - `some true`: Information vor dem Kauf ist nachgewiesen → zusammen mit dokumentiertem Hinweis
        greift der Ausschluss nach Abs. 5 (`.keineHaftungArt12`).
      - `some false`: Information vor dem Kauf ist nicht erfolgt oder vom beweisbelasteten Verkäufer
        nicht nachgewiesen → kein Ausschluss nach Abs. 5, die Haftung greift.
      - `none`: Tatsachen- bzw. Beweislage dem Modell nicht mitgeteilt → bei dokumentiertem Hinweis
        ehrlich `.offen`. -/
def durchgangsHaftungArt12 (rolle : VerkaeuferRolle) (einzigeTransaktion : Bool)
    (anschlussVerpasst : Bool) (eigeneInitiativeKombiniert : Bool)
    (hinweisGetrennteVertraegeDokumentiert : Bool)
    (vorKaufInformiertNachgewiesen : Option Bool) : DurchgangsHaftungsfolge :=
  if !einzigeTransaktion || !anschlussVerpasst then .keineHaftungArt12
  else if rolle == .fahrkartenverkaeuferOderReiseveranstalter && !eigeneInitiativeKombiniert then
    .keineHaftungArt12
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
      | .fahrkartenverkaeuferOderReiseveranstalter => .erstattungPlus75Prozent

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
    -- Art. 41 UAbs. 2: Geltungsbeginn 7. Juni 2023 (6./7. Juni)
    voAnwendbar 20230606 true .fernverkehrInternationalEU .sonstigeVorschrift
      (some false) (some false) none = .nein ∧
    voAnwendbar 20230607 true .fernverkehrInternationalEU .sonstigeVorschrift
      (some false) (some false) none = .ja ∧
    -- Art. 2 Abs. 1: ohne Genehmigung nach RL 2012/34/EU nicht anwendbar
    voAnwendbar 20230607 false .fernverkehrInternationalEU .sonstigeVorschrift
      (some false) (some false) none = .nein ∧
    -- Art. 2 Abs. 2: historische/touristische Dienste — Art. 13/14 unabdingbar, sonst ausnahmefähig
    voAnwendbar 20230607 true .historischOderTouristisch .haftungUndVersicherungArt13_14
      (some true) (some false) none = .ja ∧
    voAnwendbar 20230607 true .historischOderTouristisch .sonstigeVorschrift
      (some true) (some false) none = .nein ∧
    voAnwendbar 20230607 true .historischOderTouristisch .sonstigeVorschrift
      none (some false) none = .offen ∧
    -- Art. 2 Abs. 3: inländischer Fernverkehr am 1. 7. 2023 bei unbekannter Alt-Ausnahme → offen
    voAnwendbar 20230701 true .fernverkehrInlaendisch .sonstigeVorschrift
      (some false) none none = .offen ∧
    voAnwendbar 20230701 true .fernverkehrInlaendisch .sonstigeVorschrift
      (some false) (some true) none = .nein ∧
    voAnwendbar 20230701 true .fernverkehrInlaendisch .sonstigeVorschrift
      (some false) (some false) none = .ja ∧
    -- Art. 2 Abs. 4: Verlängerung in Monaten (0/1 und 60/61 Monate) sowie Enddatum-Grenze
    ausnahmeAbs4VerlaengerungZulaessig 20250101 true 0 20281203 = false ∧
    ausnahmeAbs4VerlaengerungZulaessig 20250101 true 1 20281203 = true ∧
    ausnahmeAbs4VerlaengerungZulaessig 20250101 true 60 20281203 = true ∧
    ausnahmeAbs4VerlaengerungZulaessig 20250101 true 61 20281203 = false ∧
    ausnahmeAbs4VerlaengerungZulaessig 20250101 false 60 20281203 = false ∧
    ausnahmeAbs4VerlaengerungZulaessig 20281203 true 60 20281203 = true ∧
    ausnahmeAbs4VerlaengerungZulaessig 20281204 true 60 20281203 = false ∧
    -- Art. 2 Abs. 4 angebunden in voAnwendbar: wirksam bis Enddatum, danach und bei > 60 Mon. .ja
    voAnwendbar 20281203 true .fernverkehrInlaendisch .verlaengerungsfaehigArt2Abs4
      (some true) (some false) (some ⟨true, 60, 20281203⟩) = .nein ∧
    voAnwendbar 20281204 true .fernverkehrInlaendisch .verlaengerungsfaehigArt2Abs4
      (some true) (some false) (some ⟨true, 60, 20281203⟩) = .ja ∧
    voAnwendbar 20250101 true .fernverkehrInlaendisch .verlaengerungsfaehigArt2Abs4
      (some true) (some false) (some ⟨true, 61, 20281203⟩) = .ja ∧
    -- Art. 2 Abs. 5: Art.-10-Ausnahme beidseitig begrenzt (20230606/20230607 und 20300607/20300608)
    ausnahmeArt10Zulaessig 20230606 (some true) = .nein ∧
    ausnahmeArt10Zulaessig 20230607 (some true) = .ja ∧
    ausnahmeArt10Zulaessig 20300607 (some true) = .ja ∧
    ausnahmeArt10Zulaessig 20300608 (some true) = .nein ∧
    ausnahmeArt10Zulaessig 20300607 (some false) = .nein ∧
    ausnahmeArt10Zulaessig 20300607 none = .offen ∧
    -- Art. 2 Abs. 8: Regionalverkehr — Kernbestand und Übergangsfrist bis 7. Juni 2028 (20280607/20280608)
    voAnwendbar 20230607 true .regionalverkehr .regionalKernOhneUebergang
      (some true) (some false) none = .ja ∧
    voAnwendbar 20280607 true .regionalverkehr .regionalUebergangBis2028
      (some true) (some false) none = .nein ∧
    voAnwendbar 20280608 true .regionalverkehr .regionalUebergangBis2028
      (some true) (some false) none = .ja ∧
    -- Stadt- und Vorortverkehr: Kernbestand Abs. 8 UAbs. 1 unabdingbar, Art. 6 aber ausnahmefähig
    voAnwendbar 20230607 true .stadtOderVorortverkehr .kernbestandArt2Abs8UAbs1
      (some true) (some false) none = .ja ∧
    voAnwendbar 20230607 true .stadtOderVorortverkehr .regionalKernOhneUebergang
      (some true) (some false) none = .nein := by
  decide

theorem fahrrad_grenzen_und_stichtag :
    -- Art. 6 Abs. 4 i. V. m. Art. 41 UAbs. 3: Vergabe-/Aufrüstungsdatum 7. Juni 2025 bei gleicher Platzzahl (3)
    fahrradStellplaetzeKonform 20250606 true false 3 none none = .ja ∧
    fahrradStellplaetzeKonform 20250607 true false 3 none none = .nein ∧
    fahrradStellplaetzeKonform 20250607 true false 4 none none = .ja ∧
    -- Speise-, Schlaf- oder Liegewagen ausgenommen
    fahrradStellplaetzeKonform 20250607 true true 0 none none = .ja ∧
    -- Planzahl-Grenze 3 vs. 4 sowie Plan 4 mit 3 bzw. 4 Plätzen
    fahrradStellplaetzeKonform 20250607 true false 3 (some 3) none = .offen ∧
    fahrradStellplaetzeKonform 20250607 true false 3 (some 4) none = .nein ∧
    fahrradStellplaetzeKonform 20250607 true false 4 (some 4) none = .ja ∧
    -- Mitgliedstaatliche Mindestzahl ≤ 4 unterläuft Plan-Logik (hier Plan = 6) NICHT
    fahrradStellplaetzeKonform 20250607 true false 5 (some 6) (some 4) = .nein ∧
    fahrradStellplaetzeKonform 20250607 true false 6 (some 6) (some 4) = .ja ∧
    -- Mitgliedstaatliche höhere Mindestzahl (> 4, z. B. 5 oder 8) tritt an die Stelle von UAbs. 2
    fahrradStellplaetzeKonform 20250607 true false 4 (some 6) (some 5) = .nein ∧
    fahrradStellplaetzeKonform 20250607 true false 5 (some 6) (some 5) = .ja ∧
    fahrradStellplaetzeKonform 20250607 true false 7 (some 4) (some 8) = .nein ∧
    fahrradStellplaetzeKonform 20250607 true false 8 (some 4) (some 8) = .ja ∧
    -- Art. 6 Abs. 1 und 3: Mitnahmeanspruch mit vollständigem FahrradEntgeltStatus
    fahrradMitnahmeAnspruch 20230607 (some false) .keinEntgelt = .ja ∧
    fahrradMitnahmeAnspruch 20230607 (some false) .zumutbarGezahlt = .ja ∧
    fahrradMitnahmeAnspruch 20230607 (some false) .zumutbarNichtGezahlt = .nein ∧
    fahrradMitnahmeAnspruch 20230607 (some false) .unzumutbar = .offen ∧
    fahrradMitnahmeAnspruch 20230607 (some false) .unklar = .offen ∧
    fahrradMitnahmeAnspruch 20230607 (some true) .zumutbarGezahlt = .nein ∧
    fahrradMitnahmeAnspruch 20230607 none .zumutbarGezahlt = .offen ∧
    -- Art. 6 Abs. 1 UAbs. 3: Verweigerung bei gebuchtem Fahrrad
    fahrradVerweigerungFolgerechte 20230607 true (some false) = .ja ∧
    fahrradVerweigerungFolgerechte 20230607 true (some true) = .nein ∧
    fahrradVerweigerungFolgerechte 20230607 true none = .offen := by
  decide

theorem durchgangsfahrkarte_haftung_und_fristen :
    -- Art. 12 Abs. 1: Angebotspflicht nach DienstArt und BetreiberKonstellationArt12
    durchgangsfahrkarteAngebotspflicht 20230607 .fernverkehrInlaendisch
      .einzigesEisenbahnunternehmen none = .ja ∧
    durchgangsfahrkarteAngebotspflicht 20230607 .fernverkehrInternationalEU
      .derselbeEigentuemer none = .ja ∧
    durchgangsfahrkarteAngebotspflicht 20230607 .fernverkehrInternationalEU
      .hundertprozentigeTochtergesellschaften none = .ja ∧
    durchgangsfahrkarteAngebotspflicht 20230607 .fernverkehrInlaendisch
      .unabhaengigeUnternehmen none = .offen ∧
    -- Regionalverkehr-Übergangsfrist 7. Juni 2028 (20280607 vs. 20280608)
    durchgangsfahrkarteAngebotspflicht 20280607 .regionalverkehr
      .einzigesEisenbahnunternehmen (some true) = .nein ∧
    durchgangsfahrkarteAngebotspflicht 20280608 .regionalverkehr
      .einzigesEisenbahnunternehmen (some true) = .ja ∧
    -- Art. 2 Abs. 6 Buchst. b: Drittlands-Fernverkehr ausnahmefähig
    durchgangsfahrkarteAngebotspflicht 20230607 .internationalErheblichAusserhalbEU
      .einzigesEisenbahnunternehmen (some true) = .nein ∧
    durchgangsfahrkarteAngebotspflicht 20230607 .internationalErheblichAusserhalbEU
      .einzigesEisenbahnunternehmen none = .offen ∧
    durchgangsfahrkarteAngebotspflicht 20230607 .internationalErheblichAusserhalbEU
      .einzigesEisenbahnunternehmen (some false) = .ja ∧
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
    -- Verkäufer ohne eigene Initiative: zwingend .keineHaftungArt12 auch bei offenem Abs. 5
    durchgangsHaftungArt12 .fahrkartenverkaeuferOderReiseveranstalter true true false true none =
      .keineHaftungArt12 ∧
    -- Art. 12 Abs. 4: 100 % Erstattung + 75 % Entschädigung (z. B. 100,00 EUR → 175,00 EUR)
    durchgangsEntschaedigung75ProzentCent 10000 = 7500 ∧
    durchgangsGesamtanspruchVerkaeuferCent 10000 = 17500 ∧
    -- Art. 12 Abs. 7: 30-Tage-Frist (30 vs. 31)
    zahlungsfristArt12Eingehalten 30 = true ∧
    zahlungsfristArt12Eingehalten 31 = false := by
  decide

-- Definitionssätze zu Art. 7 Abs. 1 und 2 --

theorem vertragsklausel_art7_definition :
    vertragsklauselVerbindlich .einschraenkend = .nein ∧
    vertragsklauselVerbindlich .guenstiger = .ja ∧
    vertragsklauselVerbindlich .unklar = .offen := by
  decide

-- Allquantifizierte Struktursätze --

/-- Art. 2 Abs. 2 Satz 2: Bei historischen oder touristischen Diensten eines nach RL 2012/34/EU
    genehmigten Unternehmens sind Art. 13 und 14 ab dem 7. Juni 2023 niemals ausnahmefähig. -/
theorem historisch_art13_14_nie_ausnahmefaehig (stichtag : DatumZahl)
    (msAusnahme altAbs3 : Option Bool) (v : Option VerlaengerungArt2Abs4)
    (h : stichtag ≥ 20230607) :
    voAnwendbar stichtag true .historischOderTouristisch .haftungUndVersicherungArt13_14
      msAusnahme altAbs3 v = .ja := by
  have hlt : ¬ stichtag < 20230607 := Nat.not_lt.mpr h
  simp [voAnwendbar, hlt]

/-- Art. 2 Abs. 8 UAbs. 1 und 2: Der unabdingbare Kernbestand ist im Stadt-, Vorort- und
    Regionalverkehr ab dem 7. Juni 2023 niemals ausnahmefähig. -/
theorem stadt_und_regional_kernbestand_nie_ausnahmefaehig (stichtag : DatumZahl)
    (msAusnahme altAbs3 : Option Bool) (v : Option VerlaengerungArt2Abs4)
    (h : stichtag ≥ 20230607) :
    voAnwendbar stichtag true .stadtOderVorortverkehr .haftungUndVersicherungArt13_14
      msAusnahme altAbs3 v = .ja ∧
    voAnwendbar stichtag true .stadtOderVorortverkehr .kernbestandArt2Abs8UAbs1
      msAusnahme altAbs3 v = .ja ∧
    voAnwendbar stichtag true .regionalverkehr .haftungUndVersicherungArt13_14
      msAusnahme altAbs3 v = .ja ∧
    voAnwendbar stichtag true .regionalverkehr .kernbestandArt2Abs8UAbs1
      msAusnahme altAbs3 v = .ja ∧
    voAnwendbar stichtag true .regionalverkehr .regionalKernOhneUebergang
      msAusnahme altAbs3 v = .ja := by
  have hlt : ¬ stichtag < 20230607 := Nat.not_lt.mpr h
  simp [voAnwendbar, hlt]

/-- Art. 12 Abs. 4: Kombiniert ein Fahrkartenverkäufer oder Reiseveranstalter Fahrkarten nicht
    auf eigene Initiative, entsteht unabhängig von den Ausschlussvoraussetzungen des Abs. 5
    niemals eine Haftung nach Art. 12. -/
theorem verkaeufer_ohne_eigene_initiative_nie_haftung_art12
    (einzigeTransaktion anschlussVerpasst hinweis : Bool) (vorKauf : Option Bool) :
    durchgangsHaftungArt12 .fahrkartenverkaeuferOderReiseveranstalter einzigeTransaktion
      anschlussVerpasst false hinweis vorKauf = .keineHaftungArt12 := by
  cases einzigeTransaktion <;> cases anschlussVerpasst <;> rfl

end EuLawLean.Bahn
