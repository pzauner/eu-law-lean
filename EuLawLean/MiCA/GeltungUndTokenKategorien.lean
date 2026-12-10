import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Verbraucherrechte.Widerrufsrecht
import EuLawLean.DSGVO.HaftungUndBussgeld

/-!
# MiCA: Anwendungsbereich, Token-Kategorien, Titel-II-Ausnahmen, Widerrufsrecht und Übergangsfristen (Art. 1–4, 13, 143, 149 VO (EU) 2023/1114)

Rechtsakt: Verordnung (EU) 2023/1114 des Europäischen Parlaments und des Rates vom 31. Mai 2023
über Märkte für Kryptowerte und zur Änderung der Verordnungen (EU) Nr. 1093/2010 und (EU)
Nr. 1095/2010 sowie der Richtlinien 2013/36/EU und (EU) 2019/1937 (MiCA), konsolidierte Fassung
vom 9. 1. 2024 (`02023R1114-20240109`, einschließlich der Änderung durch die ESAP-Verordnung
(EU) 2023/2869 sowie der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 [`32023R1114R(03)`] und
ABl. L 2024/90658 vom 30. 10. 2024 [`32023R1114R(04)`]); ergänzend Erstfassung ABl. L 150 vom
9. 6. 2023, S. 40 (`32023R1114`) ausschließlich für Erwägungsgründe (ErwG 10, 11, 18, 22, 37) sowie
Verbraucherrechte-Richtlinie 2011/83/EU (`EuLawLean.Verbraucherrechte.Widerrufsrecht`) und DSGVO
(`EuLawLean.DSGVO.HaftungUndBussgeld`).

Berichtigungsgeschichte (Erstfassung `32023R1114` vs. konsolidierte Fassung `02023R1114-20240109`):
* `32023R1114R(03)` (ABl. L 2024/90275 vom 2. 5. 2024, alle 24 Sprachen): berichtigt Art. 45 Abs. 4 UAbs. 1
  (Verweis „Artikel 36 Absatz 4“ statt „Artikel 36 Absatz 6“), Art. 81 Abs. 15 Buchst. a („gemäß
  Absatz 7“ statt „des Kunden gemäß Absatz 2“), Art. 92 Abs. 2 (Ergänzung der RTS-Befugnis der
  Kommission) und Art. 111 Abs. 1 UAbs. 3 (Mitteilungsfrist „30. Juni 2025“ statt „30. Juni 2024“).
* `32023R1114R(04)` (ABl. L 2024/90658 vom 30. 10. 2024, 7 Sprachen: DE/HR/IT/PL/PT/SK/SL — nicht
  in EN/FR): bereinigt einen Doppelsatz in Art. 20 Abs. 3 und ersetzt „Krypto-Dienstleistung“
  durchgängig durch „Kryptowerte-Dienstleistungen“.

Text- und Systembefunde im konsolidierten Normtext (`02023R1114-20240109`):
* **Art. 13 Abs. 1, 3–5 i. V. m. Art. 10 Abs. 1 & ErwG 37 vs. Verbraucherrechte-RL (Art. 16a–16e,
  insb. Art. 16b Abs. 1 UAbs. 3 & Abs. 6 RL 2011/83/EU i. d. F. RL (EU) 2023/2673):**
  1. Nach ErwG 37 verdrängt das MiCA-Widerrufsrecht das Widerrufsrecht der RL 2002/65/EG (heute
     über Art. 3 RL (EU) 2023/2673 umgeleitet auf **Art. 16a–16e VRRL**; vgl. den Sektorvorrang in
     Art. 16b Abs. 6 VRRL). Ohne MiCA wäre das Widerrufsrecht eines über sein Widerrufsrecht
     unbelehrten Verbrauchers nach **Art. 16b Abs. 1 UAbs. 3 Satz 2 VRRL** zeitlich **unbefristet**
     (kein absolutes Erlöschen). Art. 13 MiCA sieht trotz Belehrungspflicht im Whitepaper (Abs. 3)
     **keine** Fristverlängerung oder -hemmung bei unterbliebener Belehrung vor — es bleibt starr
     bei `14` Kalendertagen.
  2. Zudem schneidet **Art. 13 Abs. 5** das Widerrufsrecht mit Ablauf einer nach Art. 10 Abs. 1
     gesetzten Zeichnungsfrist (ohne gesetzliche Mindestdauer) vollständig ab, und **Art. 13 Abs. 4**
     schließt es bei bereits vor dem Kauf zum Handel zugelassenen Kryptowerten gänzlich aus. Ein
     Kleinanleger, der am letzten Tag der Zeichnungsfrist kauft (`verbleibendeZeichnungsfristTage =
     some 0`), kann den Widerruf nur noch **am Kauftag selbst** ausüben (`0` zusätzliche Tage nach
     dem Kauftag).
* **Art. 2 Abs. 1 i. V. m. Art. 5 Abs. 2 und ErwG 22 (Emittentenlose Kryptowerte, ESMA Q&A 2552):**
  Der Ausschluss emittentenloser Kryptowerte aus den Titeln II–IV ergibt sich allein aus **ErwG 22
  Satz 4** (ohne eigenständige rechtliche Bindungswirkung, EuGH C-162/97 *Nilsson*, Rn. 54) und
  steht in Spannung zu **Art. 5 Abs. 2** (Whitepaper-Pflicht des Handelsplattformbetreibers bei
  Zulassung auf eigene Initiative) sowie Art. 143 Abs. 2 Buchst. b. Die **ESMA Q&A 2552** vom
  18. 2. 2026 (Antwort der Europäischen Kommission) folgt der ErwG-22-Lesart, sodass Art. 5 Abs. 2
  insoweit leerläuft; modelliert über `LesartEmittentenloseToken`.
* **Art. 4 Abs. 2 vs. Abs. 3 (Restpflichten trotz „Ausnahme“):** Art. 4 Abs. 2 (`< 150` Personen
  je Mitgliedstaat, `≤ 1 000 000 EUR` über 12 Monate, qualifizierte Anleger) befreit **nur** von
  Art. 4 Abs. 1 Buchst. b, c, d und f (Erstellung, Notifizierung und Veröffentlichung des Whitepapers sowie
  Marketing-Veröffentlichung), lässt jedoch Buchst. a (Rechtsform juristische Person), Buchst. e
  (Art. 7 Marketinganforderungen), Buchst. g (Art. 14 Wohlverhaltenspflichten) sowie Art. 13
  (Widerrufsrecht) unberührt. Demgegenüber nimmt Art. 4 Abs. 3 den gesamten Titel II (und über
  Abs. 5 auch Verwahrung/Transfer von Art. 59) aus; kostenlose Angebote verlieren diese Ausnahme
  jedoch nach **Art. 4 Abs. 3 UAbs. 2**, sobald personenbezogene Daten (DSGVO-Bezug) im Tausch
  verlangt werden.
* **Art. 143 Abs. 2 Buchst. a (1-Tages-Wortlautlücke am `30. Dezember 2024`):** Alle drei
  geprüften Sprachfassungen (DE „nach dem 30. Dezember 2024“, EN „after 30 December 2024“, FR
  „après le 30 décembre 2024“) erfassen Marketingmitteilungen für vor dem 30. 12. 2024 zum Handel
  zugelassene Alt-Token wortlautgemäß erst ab dem 31. 12. 2024 (`> 20241230`), obwohl die
  Verordnung nach Art. 149 Abs. 2 bereits ab dem `30. Dezember 2024` (`≥ 20241230`) gilt.
* **Art. 143 Abs. 3–5 (Fehlendes Grandfathering für EMT-Emittenten):** Während Art. 143 Abs. 3
  Bestandsschutz für vor dem `30. 12. 2024` tätige CASP bis längstens `1. 7. 2026` und Art. 143
  Abs. 4–5 Bestandsschutz für vor dem `30. 6. 2024` tätige ART-Emittenten (Antrag/Mitteilung vor
  dem `30. 7. 2024`) vorsehen, enthält Art. 143 **keine** Übergangsregelung für vor dem
  `30. 6. 2024` aktive Emittenten von E-Geld-Token ohne KI/EMI-Zulassung (harter Stichtag
  `30. 6. 2024`; formaler Beweis in `ArtEmtUndReserven.lean`, `theorem art143_emt_ohne_bestandsschutz`).
* **Redaktionelle Amtsblatt-Versehen (DE, wirkungslos):** Art. 4 Abs. 1 („Eine Person, darf“),
  Art. 13 Abs. 1 („Kleinanleger, die … erwirbt“), Art. 149 Abs. 4 (fehlende Kommasetzung und
  gedoppeltes Verb „gelten Artikel 2 Absatz 5, … und Artikel 139 gelten ab dem 29. Juni 2023“).

Lesarten:
* `LesartNftAbgrenzung`:
  - `strengWortlautArt2Abs3`: Wortlautnahe Anwendung des Art. 2 Abs. 3 (Teilanteile gelten wegen
    gegenseitiger Fungibilität bereits nach dem Wortlaut als nicht ausgenommen; eine bloße große
    Serie/Sammlung bleibt ohne gesonderte Fungibilitätsprüfung außer Betracht).
  - `wirtschaftlicheBetrachtungErwg11`: Einbeziehung der wirtschaftlichen Betrachtungsweise aus
    ErwG 11 Satz 2 (Ausgabe in großer Serie oder Sammlung ist Fungibilitätsindikator und führt
    ohne geklärte Behördenwertung zu `.offen`).
* `LesartEmittentenloseToken`:
  - `erwg22UndEsmaQa2552`: Ausschluss emittentenloser Kryptowerte aus Titel II–IV nach ErwG 22
    Satz 4 und ESMA Q&A 2552 vom 18. 2. 2026 (Titel V und VI bleiben unberührt; Art. 5 Abs. 2
    läuft insoweit leer).
  - `wortlautArt5Abs2OhneErwg22`: Streng am bindenden verfügenden Normtext (Art. 2 Abs. 1,
    Art. 5 Abs. 2; ohne bindende Einschränkung durch ErwG 22, EuGH C-162/97 *Nilsson*, Rn. 54).

Modelliert:
* **Art. 149 & Art. 143 Abs. 2–5:** Gestaffelter Geltungsbeginn (`20230629` Inkrafttreten/Ermächtigungen,
  `20240630` Titel III und IV, `20241230` Titel I, II, V, VI und VII) sowie die Übergangsregelungen
  Art. 143 Abs. 2–5 (Alt-Zulassungen: Marketing ab `> 20241230`, Whitepaper bis `20271231`;
  CASP-Grandfathering bis längstens `20260701` mit nationaler Verkürzungsoption; ART-Grandfathering
  bei Antrag/Mitteilung vor `20240730`).
* **Art. 1–2, 5 Abs. 2 & ErwG 10–11, 22:** Sachlicher und persönlicher Anwendungsbereich, alle 6
  Akteursausnahmen (Art. 2 Abs. 2 Buchst. a–f inkl. Art.-47-Rückausnahme für Insolvenzverwalter),
  alle 10 Finanzprodukt-Ausschlüsse (Art. 2 Abs. 4 Buchst. a–j inkl. MiFID-II-Finanzinstrumente und
  EMT-Rückausnahme bei Geldbeträgen), NFT-Abgrenzung mit `LesartNftAbgrenzung` sowie DeFi- und
  Emittentenlosigkeits-Abgrenzung mit `LesartEmittentenloseToken`.
* **Art. 3 Abs. 1 Nr. 5–7, 9, 37:** Vollständige, paarweise disjunkte Token-Dreiteilung (EMT,
  ART, anderer Kryptowert inkl. Utility-Token) sowie Legaldefinition des Kleinanlegers (Nr. 37).
* **Art. 4 Abs. 1–5:** Titel-II-Pflichtenkatalog, Teilausnahmen nach Abs. 2 (`< 150` Personen je
  Mitgliedstaat, `≤ 1 000 000 EUR` in 12 Monaten, qualifizierte Anleger), Vollausnahmen nach
  Abs. 3 (kostenlos inkl. DSGVO-Daten-Anti-Umgehung nach UAbs. 2, Mining/Validierung, bestehender
  Utility-Token, begrenztes Händlernetz inkl. 1-Mio.-EUR-Anzeigeschwelle nach UAbs. 3),
  Zulassungsabsichts-Rückausnahme (Abs. 4) und akzessorische CASP-Befreiung (Abs. 5).
* **Art. 13 & Cross-Act-Brücke zu `EuLawLean.Verbraucherrechte.Widerrufsrecht`:** 14-tägiges
  Widerrufsrecht der Kleinanleger, Erstattungsfrist (14 Tage), Ausschluss bei vorheriger
  Handelszulassung (Abs. 4), Abschneidewirkung der Art.-10-Zeichnungsfrist (Abs. 5) sowie
  formaler Vergleich mit **Art. 16b Abs. 1 UAbs. 3 & Abs. 6 RL 2011/83/EU** (Finanzdienstleistungen
  im Fernabsatz nach RL (EU) 2023/2673).

Nicht modelliert:
* Art. 143 Abs. 1 (vor dem 30. 12. 2024 abgelaufene öffentliche Alt-Angebote), Art. 143 Abs. 6
  (vereinfachtes nationales CASP-Zulassungsverfahren zwischen 30. 12. 2024 und 1. 7. 2026) und
  Art. 143 Abs. 7 (Aufnahme der EBA-Aufsichtsaufgaben nach Art. 117 ab Geltung der delegierten
  Rechtsakte nach Art. 43 Abs. 11).
* Inhaltliche Mindestanforderungen an das Kryptowerte-Whitepaper (Art. 6 und Anhang I),
  Marketingmitteilungen (Art. 7), Notifizierungs- und Veröffentlichungsfristen (Art. 8–9),
  Änderungspflichten (Art. 12) und zivilrechtliche Whitepaper-Haftung (Art. 15).
* ESMA-Leitlinien zur Finanzinstrument-Qualifikation nach Art. 2 Abs. 5 (wird als ehrlicher
  Wertungsparameter `finanzproduktStatus : Option FinanzproduktArt2Abs4` übergeben).
-/

namespace EuLawLean.MiCA

open EuLawLean

/-- Verordnung (EU) 2023/1114 über Märkte für Kryptowerte (MiCA) in konsolidierter Fassung. -/
def micaVO : Rechtsakt where
  celex := "02023R1114-20240109"
  kurz := "MiCA"
  titel := "Verordnung (EU) 2023/1114 über Märkte für Kryptowerte"
  fassung := "konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 sowie Berichtigungen ABl. L 2024/90275 (2. 5. 2024) und ABl. L 2024/90658 (30. 10. 2024)"

/-- Erstfassung der MiCA-Verordnung im Amtsblatt (ausschließlich für Erwägungsgründe). -/
def micaErstfassung : Rechtsakt where
  celex := "32023R1114"
  kurz := "MiCA (Erstfassung)"
  titel := "Verordnung (EU) 2023/1114 über Märkte für Kryptowerte"
  fassung := "ABl. L 150 vom 9. 6. 2023, S. 40 (für Erwägungsgründe)"

/-- Kalendertag als ganze Zahl `JJJJMMTT` (z. B. `20241230` für den 30. Dezember 2024). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Kleene-Verknüpfungen über `EuLawLean.Ergebnis` -/

/-- Dreiwertiges UND (Kleene): `.nein` dominiert, `.offen` propagiert ohne `.nein`. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertiges ODER (Kleene): `.ja` dominiert, `.offen` propagiert ohne `.ja`. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertiges NICHT (Kleene). -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein feststehendes `Bool` in ein bestimmtes `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Konvertiert eine optionale Wertung ehrlich: `none` wird stets zu `.offen`. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02023R1114-20240109` & `32023R1114`) -/

def art1_1 : Zitat := zitat "02023R1114-20240109" "Art. 1 Abs. 1"
  "Mit dieser Verordnung werden einheitliche Anforderungen für das öffentliche Angebot und die \
  Zulassung zum Handel auf einer Handelsplattform von anderen Kryptowerten als \
  vermögenswertereferenzierten Token und E-Geld-Token, von vermögenswertereferenzierten Token \
  und E-Geld-Token sowie Anforderungen für Anbieter von Kryptowerte-Dienstleistungen festgelegt."

def art2_1 : Zitat := zitat "02023R1114-20240109" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für natürliche und juristische Personen und bestimmte andere \
  Unternehmen, die in der Union mit der Ausgabe, dem öffentlichen Angebot und der Zulassung zum \
  Handel von Kryptowerten befasst sind oder die Dienstleistungen im Zusammenhang mit Kryptowerten \
  erbringen."

def art2_2 : Zitat := zitat "02023R1114-20240109" "Art. 2 Abs. 2"
  "Diese Verordnung gilt nicht für a) Personen, die Kryptowerte-Dienstleistungen ausschließlich \
  für ihre Mutterunternehmen, ihre eigenen Tochterunternehmen oder andere Tochterunternehmen \
  ihrer Mutterunternehmen erbringen; b) Liquidatoren oder Verwalter, die im Laufe eines \
  Insolvenzverfahrens handeln, außer für die Zwecke des Artikels 47; c) die EZB, die \
  Zentralbanken der Mitgliedstaaten, wenn sie in ihrer Eigenschaft als Währungsbehörde handeln, \
  oder andere Behörden der Mitgliedstaaten; d) die Europäische Investitionsbank und ihre \
  Tochtergesellschaften; e) die Europäische Finanzstabilisierungsfazilität und den Europäischen \
  Stabilitätsmechanismus; f) internationale Organisationen des öffentlichen Rechts."

def art2_3 : Zitat := zitat "02023R1114-20240109" "Art. 2 Abs. 3"
  "Diese Verordnung gilt nicht für Kryptowerte, die einmalig und nicht mit anderen Kryptowerten \
  fungibel sind."

def art2_4_einl : Zitat := zitat "02023R1114-20240109" "Art. 2 Abs. 4"
  "Diese Verordnung gilt nicht für Kryptowerte, die einer oder mehreren der folgenden Kategorien \
  angehören: a) Finanzinstrumente; b) Einlagen einschließlich strukturierter Einlagen; c) \
  Geldbeträge, sofern diese nicht als E-Geld-Token einzustufen sind;"

def art2_5 : Zitat := zitat "02023R1114-20240109" "Art. 2 Abs. 5"
  "Bis zum 30. Dezember 2024 gibt die ESMA für die Zwecke von Absatz 4 Buchstabe a des \
  vorliegenden Artikels Leitlinien gemäß Artikel 16 der Verordnung (EU) Nr. 1095/2010 zu den \
  Bedingungen und Kriterien für die Einstufung von Kryptowerten als Finanzinstrumente heraus."

def art3_1_nr5 : Zitat := zitat "02023R1114-20240109" "Art. 3 Abs. 1 Nr. 5"
  "„Kryptowert“ eine digitale Darstellung eines Werts oder eines Rechts, der bzw. das unter \
  Verwendung der Distributed-Ledger-Technologie oder einer ähnlichen Technologie elektronisch \
  übertragen und gespeichert werden kann;"

def art3_1_nr6 : Zitat := zitat "02023R1114-20240109" "Art. 3 Abs. 1 Nr. 6"
  "„vermögenswertereferenzierter Token“ einen Kryptowert, der kein E-Geld-Token ist und dessen \
  Wertstabilität durch Bezugnahme auf einen anderen Wert oder ein anderes Recht oder eine \
  Kombination davon, einschließlich einer oder mehrerer amtlicher Währungen, gewahrt werden soll;"

def art3_1_nr7 : Zitat := zitat "02023R1114-20240109" "Art. 3 Abs. 1 Nr. 7"
  "„E-Geld-Token“ einen Kryptowert, dessen Wertstabilität unter Bezugnahme auf den Wert einer \
  amtlichen Währung gewahrt werden soll;"

def art3_1_nr9 : Zitat := zitat "02023R1114-20240109" "Art. 3 Abs. 1 Nr. 9"
  "„Utility-Token“ einen Kryptowert, der ausschließlich dazu bestimmt ist, Zugang zu einer Ware \
  oder Dienstleistung zu verschaffen, die von seinem Emittenten bereitgestellt wird;"

def art3_1_nr37 : Zitat := zitat "02023R1114-20240109" "Art. 3 Abs. 1 Nr. 37"
  "„Kleinanleger“ jede natürliche Person, die zu Zwecken handelt, die außerhalb ihrer \
  gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit liegen;"

def art4_1 : Zitat := zitat "02023R1114-20240109" "Art. 4 Abs. 1"
  "Eine Person, darf in der Union andere Kryptowerte als vermögenswertereferenzierte Token oder \
  E-Geld-Token nicht öffentlich anbieten, es sei denn, diese Person a) ist eine juristische \
  Person, b) hat in Bezug auf diese Kryptowerte ein Kryptowerte-Whitepaper gemäß Artikel 6 \
  erstellt, c) hat das Kryptowerte-Whitepaper gemäß Artikel 8 übermittelt, d) hat das \
  Kryptowerte-Whitepaper gemäß Artikel 9 veröffentlicht, e) hat in Bezug auf diesen Kryptowert die \
  Marketingmitteilungen, sofern vorhanden, gemäß Artikel 7 erstellt, f) hat in Bezug auf diesen \
  Kryptowert die Marketingmitteilungen, sofern vorhanden, gemäß Artikel 9 veröffentlicht, g) \
  erfüllt die in Artikel 14 festgelegten Anforderungen für Anbieter."

def art4_2 : Zitat := zitat "02023R1114-20240109" "Art. 4 Abs. 2"
  "Absatz 1 Buchstaben b, c, d und f gilt nicht für folgende öffentliche Angebote von anderen \
  Kryptowerten als vermögenswertereferenzierten Token oder E-Geld-Token: a) Ein Angebot an \
  weniger als 150 natürliche oder juristische Personen je Mitgliedstaat, wenn diese Personen für \
  eigene Rechnung handeln; b) ein öffentliches Angebot eines Kryptowerts in der Union, dessen \
  Gesamtgegenwert über einen Zeitraum von zwölf Monaten ab dem Beginn des Angebots 1 000 000 EUR \
  oder den Gegenwert in einer anderen amtlichen Währung oder in Kryptowerten nicht übersteigt; \
  c) ein Angebot eines Kryptowerts, das sich ausschließlich an qualifizierte Anleger richtet, \
  sofern der Kryptowert nur von diesen qualifizierten Anlegern gehalten werden kann."

def art4_3_uabs1 : Zitat := zitat "02023R1114-20240109" "Art. 4 Abs. 3 UAbs. 1"
  "Dieser Titel findet keine Anwendung auf öffentliche Angebote von anderen Kryptowerten als \
  vermögenswertereferenzierten Token oder E-Geld-Token, wenn einer oder mehrere der folgenden \
  Fälle zutreffen: a) der Kryptowert wird kostenlos angeboten; b) der Kryptowert wird als \
  Gegenleistung für die Pflege des Distributed Ledgers oder die Validierung von Transaktionen \
  automatisch geschürft; c) das Angebot betrifft einen Utility-Token, der Zugang zu einer Ware \
  oder Dienstleistung bietet, die bereits besteht oder bereits erbracht wird; d) der Inhaber des \
  Kryptowerts ist berechtigt, diesen Kryptowert nur für den Tausch gegen Waren und \
  Dienstleistungen in einem begrenzten Netz von Händlern mit vertraglichen Vereinbarungen mit \
  dem Anbieter zu nutzen."

def art4_3_uabs2 : Zitat := zitat "02023R1114-20240109" "Art. 4 Abs. 3 UAbs. 2"
  "Für die Zwecke von Unterabsatz 1 Buchstabe a gilt ein Angebot eines Kryptowerts nicht als \
  kostenlos, wenn der Käufer verpflichtet ist oder sich bereit erklären muss, dem Anbieter im \
  Tausch gegen diesen Kryptowert personenbezogene Daten zur Verfügung zu stellen, oder wenn der \
  Anbieter eines Kryptowerts von den potenziellen Inhabern dieses Kryptowerts im Tausch gegen \
  diesen Kryptowert Gebühren, Provisionen, monetäre oder nicht monetäre Vorteile erhält."

def art4_3_uabs3 : Zitat := zitat "02023R1114-20240109" "Art. 4 Abs. 3 UAbs. 3"
  "Übersteigt der Gesamtgegenwert eines öffentlichen Angebots eines Kryptowerts unter den in \
  Unterabsatz 1 Buchstabe d genannten Umständen in der Union in jedem Zwölfmonatszeitraum ab \
  Beginn des ersten öffentlichen Angebots 1 000 000 EUR, so übermittelt der Anbieter der \
  zuständigen Behörde eine Mitteilung mit einer Beschreibung des Angebots und einer Erläuterung, \
  warum das Angebot gemäß Unterabsatz 1 Buchstabe d von diesem Titel ausgenommen ist."

def art4_4 : Zitat := zitat "02023R1114-20240109" "Art. 4 Abs. 4"
  "Die in den Absätzen 2 und 3 genannten Ausnahmen gelten nicht, wenn der Anbieter oder eine \
  andere im Namen des Anbieters handelnde Person in einer Mitteilung seine bzw. ihre Absicht \
  bekundet, die Zulassung zum Handel mit einem anderen Kryptowert als einem \
  vermögenswertereferenzierten Token oder E-Geld-Token zu beantragen."

def art4_5 : Zitat := zitat "02023R1114-20240109" "Art. 4 Abs. 5"
  "Für die Verwahrung und Verwaltung von Kryptowerten für Kunden oder für Transferdienstleistungen \
  für Kryptowerte im Zusammenhang mit Kryptowerten, für die in Bezug auf das öffentliche Angebot \
  eine Ausnahme gemäß Absatz 3 des vorliegenden Artikels besteht, ist eine Zulassung als Anbieter \
  von Kryptowerte-Dienstleistungen gemäß Artikel 59 nicht erforderlich, es sei denn, a) es besteht \
  ein anderes öffentliches Angebot für denselben Kryptowert und dieses Angebot fällt nicht unter \
  die Ausnahme, oder b) der angebotene Kryptowert ist zum Handel auf einer Handelsplattform \
  zugelassen."

def art5_2 : Zitat := zitat "02023R1114-20240109" "Art. 5 Abs. 2"
  "Wird ein Kryptowert auf Initiative des Betreibers der Handelsplattform zugelassen und wurde in \
  den in dieser Verordnung vorgeschriebenen Fällen kein Kryptowerte-Whitepaper gemäß Artikel 9 \
  veröffentlicht, so trägt der Betreiber der jeweiligen Handelsplattform den in Absatz 1 des \
  vorliegenden Artikels festgelegten Anforderungen Rechnung."

def art10_1 : Zitat := zitat "02023R1114-20240109" "Art. 10 Abs. 1"
  "Anbieter von anderen Kryptowerten als vermögenswertereferenzierten Token oder E-Geld-Token, die \
  für ihr öffentliches Angebot dieser Kryptowerte eine Frist setzen, müssen auf ihrer Website \
  innerhalb von 20 Arbeitstagen nach Ablauf der Zeichnungsfrist das Ergebnis des öffentlichen \
  Angebots veröffentlichen."

def art13_1 : Zitat := zitat "02023R1114-20240109" "Art. 13 Abs. 1"
  "Kleinanleger, die andere Kryptowerte als vermögenswertereferenzierte Token und E-Geld-Token \
  entweder direkt von einem Anbieter oder von einem Anbieter von Kryptowerte-Dienstleistungen, \
  der Kryptowerte für diesen Anbieter platziert, erwirbt, genießen ein Widerrufsrecht. \
  Kleinanleger haben eine Frist von 14 Kalendertagen, um ihre Zustimmung zum Kauf von anderen \
  Kryptowerten als vermögenswertereferenzierten Token und E-Geld-Token gebührenfrei und \
  kostenlos sowie ohne Angabe von Gründen zu widerrufen. Die Widerrufsfrist läuft ab dem Tag der \
  Zustimmung des Kleinanlegers zum Kauf dieser Kryptowerte."

def art13_2 : Zitat := zitat "02023R1114-20240109" "Art. 13 Abs. 2"
  "Sämtliche von einem Kleinanleger erhaltene Zahlungen, einschließlich etwaiger Gebühren, werden \
  unverzüglich und in jedem Fall spätestens 14 Tage nach dem Tag erstattet, an dem der Anbieter \
  oder der Anbieter von Kryptowerte-Dienstleistungen, der Kryptowerte für diesen Anbieter \
  platziert, über die Entscheidung des Kleinanlegers, von der Zustimmung zum Kauf dieser \
  Kryptowerte zurückzutreten, unterrichtet wird."

def art13_3_bis_5 : Zitat := zitat "02023R1114-20240109" "Art. 13 Abs. 3–5"
  "(3) Die Anbieter von Kryptowerten informieren in ihrem Kryptowerte-Whitepaper über das in \
  Absatz 1 genannte Widerrufsrecht. (4) Das in Absatz 1 genannte Widerrufsrecht gilt nicht, wenn \
  die Kryptowerte bereits vor ihrem Kauf durch den Kleinanleger zum Handel zugelassen waren. \
  (5) Haben Anbieter für ihr öffentliches Angebot dieser Kryptowerte gemäß Artikel 10 eine Frist \
  gesetzt, so kann das Widerrufsrecht nach Ablauf der Zeichnungsfrist nicht mehr ausgeübt werden."

def art143_1_bis_3 : Zitat := zitat "02023R1114-20240109" "Art. 143 Abs. 1–3"
  "(1) Die Artikel 4 bis 15 gelten nicht für öffentliche Angebote von Kryptowerten, die vor dem \
  30. Dezember 2024 abgelaufen sind. (2) Abweichend von Titel II gelten für andere Kryptowerte als \
  vermögenswertereferenzierte Token und E-Geld-Token, die vor dem 30. Dezember 2024 zum Handel \
  zugelassen wurden, nur die folgenden Anforderungen: a) Die Artikel 7 und 9 gelten für \
  Marketingmitteilungen, die nach dem 30. Dezember 2024 veröffentlicht werden; b) Betreiber von \
  Handelsplattformen stellen bis zum 31. Dezember 2027 sicher, dass in den in dieser Verordnung \
  vorgeschriebenen Fällen ein Kryptowerte-Whitepaper gemäß den Artikeln 6, 8 und 9 erstellt, \
  übermittelt und veröffentlicht und gemäß Artikel 12 aktualisiert wird. (3) Anbieter von \
  Kryptowerte-Dienstleistungen, die ihre Dienste nach geltendem Recht vor dem 30. Dezember 2024 \
  erbracht haben, dürfen damit bis zum 1. Juli 2026 oder bis zu dem Zeitpunkt fortfahren, zu dem \
  sie eine Zulassung oder Verweigerung nach Artikel 63 erhalten, je nachdem, welcher Zeitpunkt \
  zuerst eintritt."

def art143_4_bis_5 : Zitat := zitat "02023R1114-20240109" "Art. 143 Abs. 4–5"
  "(4) Emittenten vermögenswertereferenzierter Token, die keine Kreditinstitute sind und \
  vermögenswertereferenzierte Token nach geltendem Recht vor dem 30. Juni 2024 ausgegeben haben, \
  dürfen damit fortfahren, bis ihnen eine Zulassung gemäß Artikel 21 erteilt oder verweigert \
  wird, sofern sie vor dem 30. Juli 2024 eine Zulassung beantragen. (5) Kreditinstitute, die \
  vermögenswertereferenzierte Token nach geltendem Recht vor dem 30. Juni 2024 ausgegeben haben, \
  dürfen damit fortfahren, bis das Kryptowerte-Whitepaper gemäß Artikel 17 genehmigt oder nicht \
  genehmigt wurde, sofern sie die für sie zuständige Behörde gemäß Absatz 1 jenes Artikels vor \
  dem 30. Juli 2024 darüber benachrichtigen."

def art149_1_bis_3 : Zitat := zitat "02023R1114-20240109" "Art. 149 Abs. 1–3"
  "(1) Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. (2) Diese Verordnung gilt ab 30. Dezember 2024. (3) Abweichend \
  von Absatz 2 gelten die Titel III und IV ab 30. Juni 2024."

def erwg10_nft : Zitat := zitat "32023R1114" "ErwG 10"
  "Diese Verordnung sollte keine Anwendung auf Kryptowerte finden, die einmalig und nicht mit \
  anderen Kryptowerten fungibel sind, einschließlich digitaler Kunst und Sammlerstücken."

def erwg11_nft_fraktional : Zitat := zitat "32023R1114" "ErwG 11"
  "Die Teilanteile an einem einmaligen und nicht fungiblen Kryptowert sollten nicht als einmalig \
  und nicht fungibel gelten. Die Ausgabe von Kryptowerten als nicht fungible Token in einer \
  großen Serie oder Sammlung sollte als Indikator für ihre Fungibilität betrachtet werden."

def erwg18_dreiteilung : Zitat := zitat "32023R1114" "ErwG 18"
  "Mit dieser Verordnung werden Kryptowerte in drei Arten unterteilt, die voneinander unterschieden \
  werden sollten und die je nach den mit ihnen verbundenen Risiken unterschiedlichen Anforderungen \
  unterliegen sollten."

def erwg22_defi : Zitat := zitat "32023R1114" "ErwG 22"
  "Werden Kryptowerte-Dienstleistungen ohne eines Intermediärs in ausschließlich dezentralisierter \
  Weise erbracht, so sollten sie nicht in den Anwendungsbereich dieser Verordnung fallen."

def erwg22_ohne_emittent : Zitat := zitat "32023R1114" "ErwG 22"
  "Kryptowerte ohne identifizierbaren Emittenten sollten nicht in den Anwendungsbereich der Titel \
  II, III oder IV dieser Verordnung fallen."

def erwg37_widerruf : Zitat := zitat "32023R1114" "ErwG 37"
  "Um zu gewährleisten, dass zeitlich begrenzte öffentliche Angebote über Kryptowerte reibungslos \
  zum Abschluss gebracht werden können, sollte das Widerrufsrecht vom Kleinanleger nach Ablauf der \
  Zeichnungsfrist nicht mehr ausgeübt werden. Außerdem sollte kein Widerrufsrecht gelten, wenn \
  Kryptowerte, bei denen es sich nicht um vermögenswertereferenzierte Token oder E-Geld-Token \
  handelt, vor dem Kauf durch den Kleinanleger zum Handel zugelassen wurden, da der Preis der \
  betreffenden Kryptowerte in diesem Falle von den Schwankungen der Märkte für Kryptowerte \
  abhängig wäre. Hat der Kleinanleger ein Widerrufsrecht gemäß dieser Verordnung, so sollte das \
  Widerrufsrecht gemäß der Richtlinie 2002/65/EG des Europäischen Parlaments und des Rates (16) \
  nicht gelten."

/-! ## 1. Zeitliche Geltung & Übergangsmaßnahmen (Art. 149 & Art. 143) -/

/-- Inkrafttreten am 20. Tag nach Veröffentlichung im ABl. L 150 vom 9. 6. 2023 (Art. 149 Abs. 1, 4). -/
def inkrafttretenDatum : DatumZahl := 20230629

/-- Vorgezogener Geltungsbeginn der Titel III (ART) und IV (EMT) nach Art. 149 Abs. 3. -/
def geltungsbeginnArtEmtDatum : DatumZahl := 20240630

/-- Allgemeiner Geltungsbeginn der Titel I, II, V, VI und VII nach Art. 149 Abs. 2. -/
def geltungsbeginnAllgemeinDatum : DatumZahl := 20241230

/-- Ausschlussfrist für ART-Bestandsschutz-Antrag/Mitteilung: „vor dem 30. Juli 2024“ (Art. 143 Abs. 4–5). -/
def artGrandfatheringFristDatum : DatumZahl := 20240730

/-- Höchstgrenze der CASP-Übergangsfrist: „bis zum 1. Juli 2026“ (Art. 143 Abs. 3 UAbs. 1). -/
def caspGrandfatheringMaxDatum : DatumZahl := 20260701

/-- Frist für Handelsplattform-Whitepaper bei vor dem 30. 12. 2024 zugelassenen Alt-Token (Art. 143 Abs. 2 Buchst. b). -/
def altTokenWhitepaperFristDatum : DatumZahl := 20271231

/-- Die materiellen Titel der MiCA-Verordnung für die zeitliche Geltungsprüfung (Art. 149 Abs. 2–3). -/
inductive MicaTitel where
  /-- Titel II: Andere Kryptowerte als ART oder EMT (Art. 4–15). -/
  | titelII
  /-- Titel III: Vermögenswertereferenzierte Token / ART (Art. 16–47). -/
  | titelIII
  /-- Titel IV: E-Geld-Token / EMT (Art. 48–58). -/
  | titelIV
  /-- Titel V: Anbieter von Kryptowerte-Dienstleistungen / CASP (Art. 59–85). -/
  | titelV
  /-- Titel VI: Verhinderung und Verbot von Marktmissbrauch (Art. 86–92). -/
  | titelVI
  /-- Titel VII: Zuständige Behörden, EBA, ESMA und Sanktionen (Art. 93–138). -/
  | titelVII
deriving DecidableEq, Repr

/-- Maßgeblicher Geltungsbeginn eines MiCA-Titels nach Art. 149 Abs. 2–3. -/
def geltungsbeginnTitel : MicaTitel → DatumZahl
  | .titelIII | .titelIV => geltungsbeginnArtEmtDatum
  | .titelII | .titelV | .titelVI | .titelVII => geltungsbeginnAllgemeinDatum

/-- Gilt der betreffende MiCA-Titel am angegebenen Stichtag (Art. 149 Abs. 2–3)? -/
def micaTitelZeitlichAnwendbar (titel : MicaTitel) (datum : DatumZahl) : Bool :=
  datum ≥ geltungsbeginnTitel titel

/-- Gelten Art. 7 und 9 nach dem übereinstimmenden DE/EN/FR-Wortlaut des Art. 143 Abs. 2 Buchst. a
    („nach dem 30. Dezember 2024“ / „after 30 December 2024“ / „après le 30 décembre 2024“) für eine
    Marketingmitteilung zu einem vor dem 30. 12. 2024 zum Handel zugelassenen Titel-II-Alt-Token? -/
def altTokenMarketingGiltArt7Und9 (zugelassenVorStichtag : Bool)
    (veroeffentlichungsDatum : DatumZahl) : Bool :=
  zugelassenVorStichtag && veroeffentlichungsDatum > geltungsbeginnAllgemeinDatum

/-- Nationale Entscheidung nach Art. 143 Abs. 3 UAbs. 2 über die CASP-Übergangsfrist. -/
inductive NationaleUebergangsfristArt143Abs3 where
  /-- Keine nationale Verkürzung: volle unionsrechtliche Frist bis `20260701`. -/
  | vollBis1Juli2026
  /-- Nationale Verkürzung auf ein früheres Enddatum (`enddatum ≤ 20260701`). -/
  | verkuerztBis (enddatum : DatumZahl)
  /-- Mitgliedstaat nimmt die Übergangsregelung gar nicht in Anspruch. -/
  | nichtInAnspruchGenommen
  /-- Nationale Umsetzung nicht bekannt (ehrlich `.offen`). -/
  | unbekannt
deriving DecidableEq, Repr

/-- Sachverhalt für die CASP-Bestandsschutzprüfung nach Art. 143 Abs. 3. -/
structure CaspGrandfatheringSachverhalt where
  /-- Dienste nach geltendem Recht vor dem 30. Dezember 2024 erbracht? -/
  erbrachtNachGeltendemRechtVor20241230 : Bool
  /-- Stichtag der Prüfung (`JJJJMMTT`). -/
  pruefDatum : DatumZahl
  /-- Wurde bis zum Prüfdatum bereits eine Zulassung oder Verweigerung nach Art. 63 erteilt? -/
  entscheidungArt63BereitsErfolgt : Bool
  /-- Nationale Entscheidung nach Art. 143 Abs. 3 UAbs. 2. -/
  nationaleRegelung : NationaleUebergangsfristArt143Abs3
deriving DecidableEq, Repr

/-- Darf der CASP seine Dienste am `pruefDatum` aufgrund von Art. 143 Abs. 3 vorläufig fortführen? -/
def caspGrandfatheringZulaessig (s : CaspGrandfatheringSachverhalt) : Ergebnis :=
  if !s.erbrachtNachGeltendemRechtVor20241230 then .nein
  else if s.entscheidungArt63BereitsErfolgt then .nein
  else if s.pruefDatum < geltungsbeginnAllgemeinDatum then .ja
  else if s.pruefDatum > caspGrandfatheringMaxDatum then .nein
  else
    match s.nationaleRegelung with
    | .vollBis1Juli2026 => .ja
    | .verkuerztBis ende =>
        vonBool (s.pruefDatum ≤ min ende caspGrandfatheringMaxDatum)
    | .nichtInAnspruchGenommen => .nein
    | .unbekannt => .offen

/-- Sachverhalt für die ART-Bestandsschutzprüfung nach Art. 143 Abs. 4 (Nicht-KI) bzw. Abs. 5 (KI). -/
structure ArtGrandfatheringSachverhalt where
  /-- ART nach geltendem Recht vor dem 30. Juni 2024 ausgegeben? -/
  ausgegebenVor20240630 : Bool
  /-- Datum der Antragstellung (Art. 21) bzw. Behördenbenachrichtigung (Art. 17 Abs. 1). -/
  antragsOderMitteilungsDatum : Option DatumZahl
  /-- Ist eine Entscheidung (Zulassung/Verweigerung bzw. Whitepaper-Genehmigung/Ablehnung) bereits ergangen? -/
  entscheidungBereitsErfolgt : Bool
deriving DecidableEq, Repr

/-- Darf ein ART-Emittent seine Ausgabe nach Art. 143 Abs. 4–5 vorläufig fortführen?
    Verlangt kumulativ Ausgabe vor `20240630`, Antrag/Mitteilung **vor** `20240730` und noch ausstehende Entscheidung. -/
def artGrandfatheringZulaessig (s : ArtGrandfatheringSachverhalt) : Bool :=
  s.ausgegebenVor20240630 &&
  !s.entscheidungBereitsErfolgt &&
  match s.antragsOderMitteilungsDatum with
  | some d => d < artGrandfatheringFristDatum
  | none => false

/-! ## 2. Anwendungsbereich, Ausschlüsse, NFTs & DeFi (Art. 2 & ErwG 10–11, 22) -/

/-- Akteursbezogene Bereichsausnahmen nach Art. 2 Abs. 2 Buchst. a–f. -/
inductive AkteursAusschlussArt2Abs2 where
  /-- Keine Akteursausnahme einschlägig. -/
  | keiner
  /-- Buchst. a: Ausschließlich konzerninterne Kryptowerte-Dienstleistungen. -/
  | konzernintern
  /-- Buchst. b: Liquidator oder Verwalter im Insolvenzverfahren (Rückausnahme: Art. 47 gilt!). -/
  | insolvenzverwalter (fuerZweckeArt47 : Bool)
  /-- Buchst. c: EZB, nationale Zentralbanken als Währungsbehörde oder sonstige Behörden. -/
  | zentralbankOderBehoerde
  /-- Buchst. d: Europäische Investitionsbank und ihre Tochtergesellschaften. -/
  | eib
  /-- Buchst. e: EFSF und ESM. -/
  | efsfOderEsm
  /-- Buchst. f: Internationale Organisationen des öffentlichen Rechts. -/
  | internationaleOrganisation
deriving DecidableEq, Repr

/-- Greift eine akteursbezogene Bereichsausnahme nach Art. 2 Abs. 2? -/
def istNachArt2Abs2Ausgenommen : AkteursAusschlussArt2Abs2 → Bool
  | .keiner => false
  | .insolvenzverwalter true => false  -- Rückausnahme: „außer für die Zwecke des Artikels 47“
  | _ => true

/-- Produktbezogene Bereichsausnahmen nach Art. 2 Abs. 4 Buchst. a–j. -/
inductive FinanzproduktArt2Abs4 where
  /-- Kein ausgeschlossenes reguliertes Finanzprodukt. -/
  | keines
  /-- Buchst. a: Finanzinstrument i. S. d. MiFID II (RL 2014/65/EU). -/
  | finanzinstrument
  /-- Buchst. b: Einlage einschließlich strukturierter Einlage. -/
  | einlage
  /-- Buchst. c: Geldbetrag, sofern kein E-Geld-Token. -/
  | geldbetrag (istEGeldToken : Bool)
  /-- Buchst. d: Verbriefungsposition nach VO (EU) 2017/2402. -/
  | verbriefungsposition
  /-- Buchst. e: Versicherungs-, Rückversicherungs- oder Retrozessionsprodukt (Solvabilität II). -/
  | versicherungsprodukt
  /-- Buchst. f: National anerkanntes Altersvorsorgeprodukt. -/
  | nationalesAltersvorsorgeprodukt
  /-- Buchst. g: Amtlich anerkanntes betriebliches Altersversorgungssystem (EbAV II / Solvabilität II). -/
  | betrieblicheAltersversorgung
  /-- Buchst. h: Individuelles Altersvorsorgeprodukt mit gesetzlichem Arbeitgeberbeitrag ohne Wahlrecht. -/
  | arbeitgeberPensionsprodukt
  /-- Buchst. i: Paneuropäisches Privates Pensionsprodukt (PEPP, VO (EU) 2019/1238). -/
  | pepp
  /-- Buchst. j: System der sozialen Sicherheit (VO (EG) Nr. 883/2004 und 987/2009). -/
  | sozialeSicherheit
deriving DecidableEq, Repr

/-- Ist der Kryptowert nach Art. 2 Abs. 4 vom Anwendungsbereich der MiCA ausgenommen? -/
def istNachArt2Abs4Ausgenommen : FinanzproduktArt2Abs4 → Bool
  | .keines => false
  | .geldbetrag true => false  -- Rückausnahme: „sofern diese nicht als E-Geld-Token einzustufen sind“
  | _ => true

/-- Auslegungslesart zur NFT-Ausnahme (Art. 2 Abs. 3 vs. ErwG 10–11 Satz 2). -/
inductive LesartNftAbgrenzung where
  /-- Eng am Wortlaut des Art. 2 Abs. 3 (Teilanteile sind untereinander fungibel und damit nie
      ausgenommen; bloße Serien- oder Sammlungsgröße löst keinen Fungibilitätsvorbehalt aus). -/
  | strengWortlautArt2Abs3
  /-- Wirtschaftliche Betrachtungsweise nach ErwG 11 Satz 2 (große Serie oder Sammlung ist
      Fungibilitätsindikator und führt ohne geklärte Wertung zu `.offen`). -/
  | wirtschaftlicheBetrachtungErwg11
deriving DecidableEq, Repr

/-- Sachverhalt zur Einordnung eines angeblich einmaligen und nicht fungiblen Kryptowerts (NFT). -/
structure NftSachverhalt where
  /-- Hat der Kryptowert formal eine eindeutige Kennung und ist dem Anschein nach einmalig? -/
  formalEinmaligUndNichtFungibel : Ergebnis
  /-- Handelt es sich um Teilanteile (fraktionalisierter NFT, untereinander fungibel, ErwG 11 Satz 1)? -/
  istTeilanteil : Bool
  /-- Wird der Token in einer großen Serie oder Sammlung ausgegeben (ErwG 11 Satz 2)? -/
  grosseSerieOderSammlung : Bool
  /-- Behördliche/gerichtliche Wertung der De-facto-Fungibilität nach wirtschaftlicher Betrachtung. -/
  deFactoFungibelWertung : Option Bool
deriving DecidableEq, Repr

/-- Greift die NFT-Ausnahme des Art. 2 Abs. 3 (`.ja` = von MiCA ausgenommen, `.nein` = nicht ausgenommen,
    `.offen` = hängt an offener Fungibilitätswertung)?
    Teilanteile eines NFT sind untereinander fungibel und daher in beiden Lesarten nicht ausgenommen;
    die Auslegungsdivergenz betrifft den Serien- und Sammlungsindikator des ErwG 11 Satz 2. -/
def nftAusnahmeArt2Abs3 (lesart : LesartNftAbgrenzung) (s : NftSachverhalt) : Ergebnis :=
  if s.istTeilanteil then .nein
  else
    match lesart with
    | .strengWortlautArt2Abs3 => s.formalEinmaligUndNichtFungibel
    | .wirtschaftlicheBetrachtungErwg11 =>
        match s.deFactoFungibelWertung with
        | some true => .nein
        | some false => s.formalEinmaligUndNichtFungibel
        | none =>
            if s.grosseSerieOderSammlung then
              match s.formalEinmaligUndNichtFungibel with
              | .nein => .nein
              | _ => .offen
            else s.formalEinmaligUndNichtFungibel

/-- Auslegungslesart zur Einbeziehung emittentenloser Kryptowerte in Titel II–IV
    (ErwG 22 Satz 4 & ESMA Q&A 2552 vom 18. 2. 2026 vs. Wortlaut von Art. 2 Abs. 1 und Art. 5 Abs. 2). -/
inductive LesartEmittentenloseToken where
  /-- ErwG 22 Satz 4 i. V. m. ESMA Q&A 2552 (18. 2. 2026, Antwort der Kommission): Kryptowerte ohne
      identifizierbaren Emittenten fallen nicht unter Titel II–IV (Art. 5 Abs. 2 läuft insoweit leer);
      Titel V (CASP) und Titel VI (Marktmissbrauch) bleiben anwendbar. -/
  | erwg22UndEsmaQa2552
  /-- Bindender Wortlaut von Art. 2 Abs. 1 und Art. 5 Abs. 2 (ohne eigenständige Bindungswirkung des
      ErwG 22, EuGH C-162/97 *Nilsson*, Rn. 54): Titel II bleibt bei Zulassung auf Initiative eines
      Handelsplattformbetreibers anwendbar. -/
  | wortlautArt5Abs2OhneErwg22
deriving DecidableEq, Repr

/-- Gesamtsachverhalt für den persönlichen und sachlichen Anwendungsbereich (Art. 2 & ErwG 22). -/
structure GeltungsSachverhalt where
  /-- Unionsbezug nach Art. 2 Abs. 1 (Ausgabe, Angebot, Handelszulassung oder Dienstleistung in der Union). -/
  bezugZurUnion : Bool
  /-- Akteursausnahme nach Art. 2 Abs. 2. -/
  akteursAusschluss : AkteursAusschlussArt2Abs2
  /-- Produktbezogener Ausschluss nach Art. 2 Abs. 4 (mit `none`, falls ESMA-Finanzinstrument-Abgrenzung offen). -/
  finanzproduktStatus : Option FinanzproduktArt2Abs4
  /-- NFT-Sachverhalt nach Art. 2 Abs. 3. -/
  nftSachverhalt : Option NftSachverhalt
  /-- Wird die Dienstleistung ohne Intermediär ausschließlich dezentralisiert erbracht (ErwG 22)? -/
  vollstaendigDezentralisiertOhneIntermediaer : Ergebnis
  /-- Hat der Kryptowert einen identifizierbaren Emittenten (relevant für Titel II–IV nach ErwG 22)? -/
  hatIdentifizierbarenEmittenten : Bool
  /-- Geprüfter MiCA-Titel. -/
  titel : MicaTitel
deriving DecidableEq, Repr

/-- Prüft, ob MiCA für den angegebenen Titel auf den Sachverhalt anwendbar ist (Art. 2, Art. 5 Abs. 2
    & ErwG 10–11, 22; ESMA Q&A 2552). -/
def micaSachlichAnwendbar (lesartNft : LesartNftAbgrenzung)
    (lesartEmittentenlos : LesartEmittentenloseToken) (s : GeltungsSachverhalt) : Ergebnis :=
  if !s.bezugZurUnion then .nein
  else if istNachArt2Abs2Ausgenommen s.akteursAusschluss then .nein
  else
    -- Unter `erwg22UndEsmaQa2552` greifen Titel II–IV ohne identifizierbaren Emittenten nicht
    -- (ErwG 22 Satz 4, ESMA Q&A 2552 vom 18. 2. 2026), während Titel V und VI unberührt bleiben.
    -- Unter `wortlautArt5Abs2OhneErwg22` bleibt Art. 5 Abs. 2 (Titel II) auch ohne Emittenten offen.
    let emittentenSchranke : Bool :=
      match lesartEmittentenlos, s.titel with
      | .erwg22UndEsmaQa2552, .titelII
      | .erwg22UndEsmaQa2552, .titelIII
      | .erwg22UndEsmaQa2552, .titelIV => s.hatIdentifizierbarenEmittenten
      | _, _ => true
    if !emittentenSchranke then .nein
    else
      let keinFinanzprodukt : Ergebnis :=
        match s.finanzproduktStatus with
        | none => .offen
        | some p => vonBool (!istNachArt2Abs4Ausgenommen p)
      let keinNft : Ergebnis :=
        match s.nftSachverhalt with
        | none => .ja
        | some nft => ergebnisNicht (nftAusnahmeArt2Abs3 lesartNft nft)
      let keinReinesDeFi : Ergebnis :=
        ergebnisNicht s.vollstaendigDezentralisiertOhneIntermediaer
      ergebnisUnd keinFinanzprodukt (ergebnisUnd keinNft keinReinesDeFi)

/-! ## 3. Begriffsbestimmungen & Token-Dreiteilung (Art. 3 Abs. 1 Nr. 5–7, 9) -/

/-- Art der angestrebten Wertstabilisierung eines Kryptowerts i. S. d. Art. 3 Abs. 1 Nr. 5–7. -/
inductive WertstabilisierungsBezug where
  /-- Keine Wertstabilisierung durch Bezugnahme auf andere Werte oder Rechte (inkl. Utility-Token). -/
  | keine (istReinerUtilityToken : Bool)
  /-- Wertstabilisierung unter Bezugnahme auf genau eine amtliche Währung (Nr. 7 → EMT). -/
  | genauEineAmtlicheWaehrung
  /-- Wertstabilisierung durch Bezugnahme auf anderen Wert/Recht oder Kombination einschl. mehrerer Währungen (Nr. 6 → ART). -/
  | andererWertRechtOderKombination
deriving DecidableEq, Repr

/-- Die drei Token-Kategorien der MiCA-Verordnung (Art. 1 Abs. 1, Art. 3 Abs. 1 Nr. 5–7, 9; ErwG 18). -/
inductive TokenKategorie where
  /-- E-Geld-Token / EMT (Titel IV, Art. 3 Abs. 1 Nr. 7). -/
  | eGeldToken
  /-- Vermögenswertereferenzierter Token / ART (Titel III, Art. 3 Abs. 1 Nr. 6). -/
  | vermoegenswertereferenzierterToken
  /-- Anderer Kryptowert als ART oder EMT (Titel II), ggf. als Utility-Token (Art. 3 Abs. 1 Nr. 9). -/
  | andererKryptowert (istUtilityToken : Bool)
deriving DecidableEq, Repr

/-- Ordnet einen Kryptowert eindeutig einer der drei MiCA-Kategorien zu (Art. 3 Abs. 1 Nr. 5–7, 9). -/
def bestimmeTokenKategorie : WertstabilisierungsBezug → TokenKategorie
  | .genauEineAmtlicheWaehrung => .eGeldToken
  | .andererWertRechtOderKombination => .vermoegenswertereferenzierterToken
  | .keine u => .andererKryptowert u

/-- Maßgeblicher MiCA-Angebotstitel je Token-Kategorie. -/
def angebotsTitelFuerKategorie : TokenKategorie → MicaTitel
  | .eGeldToken => .titelIV
  | .vermoegenswertereferenzierterToken => .titelIII
  | .andererKryptowert _ => .titelII

/-! ## 4. Titel II: Ausnahmen von der Whitepaper- und Notifizierungspflicht (Art. 4 Abs. 1–5) -/

/-- Personen-Schwelle nach Art. 4 Abs. 2 Buchst. a: „weniger als 150“ (`< 150`). -/
def schwellePersonenJeMitgliedstaat : Nat := 150

/-- Gesamtgegenwert-Schwelle nach Art. 4 Abs. 2 Buchst. b („nicht übersteigt 1 000 000 EUR“)
    und Anzeigeschwelle nach Art. 4 Abs. 3 UAbs. 3 („übersteigt 1 000 000 EUR“). -/
def schwelleTitelIIGegenwertEuro : Nat := 1_000_000

/-- Angaben zur Kostenlosigkeit nach Art. 4 Abs. 3 UAbs. 1 Buchst. a und UAbs. 2 (DSGVO-Bezug!). -/
structure KostenlosPruefungArt4Abs3a where
  /-- Wird kein direkter Kaufpreis erhoben? -/
  keinKaufpreis : Bool
  /-- Muss der Käufer im Tausch personenbezogene Daten (i. S. d. DSGVO) bereitstellen? -/
  gegenleistungPersonenbezogeneDaten : Bool
  /-- Erhält der Anbieter im Tausch Gebühren, Provisionen, monetäre oder nicht monetäre Vorteile? -/
  sonstigeGebuehrenOderVorteile : Bool
deriving DecidableEq, Repr

/-- Gilt das Angebot nach Art. 4 Abs. 3 UAbs. 1 Buchst. a i. V. m. UAbs. 2 als „kostenlos“?
    Das Verlangen personenbezogener Daten (Cross-Act-Bezug zu `EuLawLean.DSGVO`) zerstört die Kostenlosigkeit. -/
def istKostenlosArt4Abs3a (k : KostenlosPruefungArt4Abs3a) : Bool :=
  k.keinKaufpreis && !k.gegenleistungPersonenbezogeneDaten && !k.sonstigeGebuehrenOderVorteile

/-- Sachverhalt eines öffentlichen Angebots eines anderen Kryptowerts (Titel II, Art. 4). -/
structure TitelIIAngebotSachverhalt where
  /-- Ist der Anbieter eine juristische Person (Art. 4 Abs. 1 Buchst. a)? -/
  istJuristischePerson : Bool
  /-- Bekundet der Anbieter oder ein Beauftragter die Absicht, Zulassung zum Handel zu beantragen (Art. 4 Abs. 4)? -/
  absichtZulassungZumHandel : Bool
  /-- Maximale Zahl angesprochener natürlicher oder juristischer Personen auf eigene Rechnung in einem Mitgliedstaat. -/
  maxPersonenInEinemMitgliedstaat : Nat
  /-- Handeln alle angesprochenen Personen für eigene Rechnung (Art. 4 Abs. 2 Buchst. a)? -/
  alleAufEigeneRechnung : Bool
  /-- Gesamtgegenwert des öffentlichen Angebots in der Union über 12 Monate (in EUR). -/
  gesamtgegenwert12MonateEuro : Nat
  /-- Richtet sich das Angebot ausschließlich an qualifizierte Anleger UND nur von diesen haltbar (Art. 4 Abs. 2 Buchst. c)? -/
  nurQualifizierteAnlegerUndHaltbar : Bool
  /-- Prüfung eines kostenlosen Angebots (Art. 4 Abs. 3 Buchst. a + UAbs. 2). -/
  kostenlosPruefung : Option KostenlosPruefungArt4Abs3a
  /-- Automatisch geschürft als Gegenleistung für DLT-Pflege / Validierung (Art. 4 Abs. 3 Buchst. b)? -/
  automatischesMiningOderValidierung : Bool
  /-- Utility-Token für eine bereits bestehende Ware oder bereits erbrachte Dienstleistung (Art. 4 Abs. 3 Buchst. c)? -/
  utilityTokenBestehendeLeistung : Bool
  /-- Begrenztes Netz von Händlern mit vertraglichen Vereinbarungen mit dem Anbieter (Art. 4 Abs. 3 Buchst. d)? -/
  begrenztesHaendlernetz : Ergebnis
deriving DecidableEq, Repr

/-- Liegt eine Teilausnahme nach Art. 4 Abs. 2 vor (vorbehaltlich Art. 4 Abs. 4)? -/
def ausnahmeArt4Abs2 (s : TitelIIAngebotSachverhalt) : Bool :=
  !s.absichtZulassungZumHandel &&
  ((s.maxPersonenInEinemMitgliedstaat < schwellePersonenJeMitgliedstaat && s.alleAufEigeneRechnung) ||
   s.gesamtgegenwert12MonateEuro ≤ schwelleTitelIIGegenwertEuro ||
   s.nurQualifizierteAnlegerUndHaltbar)

/-- Liegt eine Vollausnahme vom gesamten Titel II nach Art. 4 Abs. 3 vor (vorbehaltlich Art. 4 Abs. 4)? -/
def ausnahmeArt4Abs3 (s : TitelIIAngebotSachverhalt) : Ergebnis :=
  if s.absichtZulassungZumHandel then .nein
  else
    let kostenlos : Bool :=
      match s.kostenlosPruefung with
      | some k => istKostenlosArt4Abs3a k
      | none => false
    if kostenlos || s.automatischesMiningOderValidierung || s.utilityTokenBestehendeLeistung then .ja
    else s.begrenztesHaendlernetz

/-- Rechtsfolgenstatus nach Art. 4 Abs. 1–4 für ein öffentliches Angebot in Titel II. -/
structure TitelIIPflichtenStatus where
  /-- Besteht die Pflicht zur Erstellung, Notifizierung und Veröffentlichung eines Whitepapers (Art. 4 Abs. 1 b–d)? -/
  whitepaperPflicht : Ergebnis
  /-- Muss der Anbieter zwingend eine juristische Person sein (Art. 4 Abs. 1 Buchst. a)? -/
  rechtsformJuristischePersonPflicht : Ergebnis
  /-- Gelten Art. 7 (Marketinginhalt) und Art. 14 (Wohlverhaltenspflichten) weiter? -/
  art7UndArt14Pflicht : Ergebnis
  /-- Besteht eine Behörden-Mitteilungspflicht wegen Überschreitens von 1 Mio. EUR im begrenzten Netz (Art. 4 Abs. 3 UAbs. 3)? -/
  anzeigepflichtBegrenztesNetz : Ergebnis
deriving DecidableEq, Repr

/-- Ermittelt den genauen Pflichtenstatus eines Titel-II-Angebots nach Art. 4 Abs. 1–4.
    Wichtig: Art. 4 Abs. 2 befreit NUR von Abs. 1 Buchst. b, c, d, f — nicht von a, e, g! -/
def bestimmeTitelIIPflichten (s : TitelIIAngebotSachverhalt) : TitelIIPflichtenStatus :=
  let vollausnahme := ausnahmeArt4Abs3 s
  let teilausnahme := vonBool (ausnahmeArt4Abs2 s)
  let whitepaperBefreit := ergebnisOder vollausnahme teilausnahme
  let anzeigeNetz : Ergebnis :=
    if s.absichtZulassungZumHandel then .nein
    else if s.gesamtgegenwert12MonateEuro > schwelleTitelIIGegenwertEuro then s.begrenztesHaendlernetz
    else .nein
  { whitepaperPflicht := ergebnisNicht whitepaperBefreit
    rechtsformJuristischePersonPflicht := ergebnisNicht vollausnahme
    art7UndArt14Pflicht := ergebnisNicht vollausnahme
    anzeigepflichtBegrenztesNetz := anzeigeNetz }

/-- Ist nach Art. 4 Abs. 5 für Verwahrung/Verwaltung oder Transferdienstleistungen im Zusammenhang mit
    einem nach Art. 4 Abs. 3 ausgenommenen Kryptowert ausnahmsweise KEINE CASP-Zulassung nach Art. 59 nötig? -/
def caspBefreiungArt4Abs5 (ausnahmeAbs3 : Ergebnis)
    (anderesNichtAusgenommenesAngebot : Bool) (zumHandelZugelassen : Bool) : Ergebnis :=
  if anderesNichtAusgenommenesAngebot || zumHandelZugelassen then .nein
  else ausnahmeAbs3

/-! ## 5. Art. 13 Widerrufsrecht der Kleinanleger & Cross-Act-Brücke zu `EuLawLean.Verbraucherrechte` -/

/-- Reguläre Widerrufsfrist nach Art. 13 Abs. 1 UAbs. 2 MiCA: 14 Kalendertage. -/
def widerrufsfristMicaTage : Nat := 14

/-- Späteste Erstattungsfrist nach Art. 13 Abs. 2 UAbs. 1 MiCA: 14 Tage nach Unterrichtung. -/
def erstattungsfristMicaTage : Nat := 14

/-- Sachverhalt zur Prüfung des Widerrufsrechts nach Art. 13 MiCA. -/
structure WiderrufsSachverhaltArt13 where
  /-- Kategorie des erworbenen Kryptowerts (Art. 13 gilt nur für Titel II, nicht ART/EMT). -/
  tokenKategorie : TokenKategorie
  /-- Handelt der Erwerber als Kleinanleger i. S. d. Art. 3 Abs. 1 Nr. 37? -/
  istKleinanleger : Ergebnis
  /-- Erwerb direkt vom Anbieter oder von einem für diesen platzierenden CASP (Art. 13 Abs. 1)? -/
  direktOderUeberPlatzierendenCasp : Bool
  /-- Waren die Kryptowerte bereits vor dem Kauf zum Handel zugelassen (Art. 13 Abs. 4)? -/
  vorKaufZumHandelZugelassen : Bool
  /-- Verstrichene Kalendertage seit dem Tag der Zustimmung zum Kauf. -/
  tageSeitKaufZustimmung : Nat
  /-- Falls der Anbieter eine Zeichnungsfrist nach Art. 10 gesetzt hat: verbleibende Tage ab Kauf bis Ablauf (Art. 13 Abs. 5). -/
  verbleibendeZeichnungsfristTage : Option Nat
  /-- Wurde im Whitepaper über das Widerrufsrecht belehrt (Art. 13 Abs. 3 — löst KEINE Verlängerung aus!)? -/
  imWhitepaperBelehrt : Bool
deriving DecidableEq, Repr

/-- Effektiv nutzbare Höchstdauer der MiCA-Widerrufsfrist in zusätzlichen Kalendertagen nach dem
    Kauftag (Art. 13 Abs. 1, Abs. 5).
    * Eine fehlende Belehrung nach Art. 13 Abs. 3 verlängert die Frist — anders als bei
      Fernabsatz-Finanzdienstleistungen nach Art. 16b Abs. 1 UAbs. 3 Satz 2 RL 2011/83/EU
      (`EuLawLean.Verbraucherrechte.art16bWiderrufZeitlichMoeglich`: unbefristetes Widerrufsrecht
      des Unbelehrten) — **nicht**.
    * Bei `verbleibendeZeichnungsfristTage = some 0` (Kauf am letzten Tag einer nach Art. 10 Abs. 1
      gesetzten Zeichnungsfrist) ergibt sich `0`, d. h. ein Widerruf ist nur noch **am Kauftag
      selbst** (`tageSeitKaufZustimmung = 0`) möglich. -/
def effektiveWiderrufsfristMicaTage (verbleibendeZeichnungsfristTage : Option Nat) : Nat :=
  match verbleibendeZeichnungsfristTage with
  | none => widerrufsfristMicaTage
  | some rest => min widerrufsfristMicaTage rest

/-- Kann der Erwerber den Kauf nach Art. 13 Abs. 1, 4 und 5 MiCA wirksam, kostenfrei und ohne
    Angabe von Gründen widerrufen? -/
def widerrufsrechtArt13Wirksam (s : WiderrufsSachverhaltArt13) : Ergebnis :=
  match s.tokenKategorie with
  | .eGeldToken | .vermoegenswertereferenzierterToken => .nein
  | .andererKryptowert _ =>
      if !s.direktOderUeberPlatzierendenCasp then .nein
      else if s.vorKaufZumHandelZugelassen then .nein
      else
        let fristGewahrt :=
          s.tageSeitKaufZustimmung ≤ effektiveWiderrufsfristMicaTage s.verbleibendeZeichnungsfristTage
        if !fristGewahrt then .nein
        else s.istKleinanleger

/-- Rechtzeitigkeit der Rückerstattung nach Art. 13 Abs. 2 (unverzüglich, spätestens 14 Tage).
    Innerhalb von 14 Tagen bleibt „unverzüglich“ ohne Einzelfallwertung ehrlich `.offen`. -/
def erstattungArt13Abs2Rechtzeitig (tageSeitUnterrichtung : Nat)
    (unverzueglichWertung : Option Bool) : Ergebnis :=
  if tageSeitUnterrichtung > erstattungsfristMicaTage then .nein
  else vonOption unverzueglichWertung

/-! ## 6. Formale Beweise, Grenzwerte & Cross-Act-Theoreme -/

/-- Art. 149 Abs. 2–3: Gestaffelter Geltungsbeginn — am 30. Juni 2024 gelten Titel III und IV,
    während Titel II, V, VI und VII erst ab dem 30. Dezember 2024 anwendbar sind. -/
theorem art149_staffelung_grenzen :
    micaTitelZeitlichAnwendbar .titelIII 20240629 = false ∧
    micaTitelZeitlichAnwendbar .titelIII 20240630 = true ∧
    micaTitelZeitlichAnwendbar .titelIV 20240630 = true ∧
    micaTitelZeitlichAnwendbar .titelII 20241229 = false ∧
    micaTitelZeitlichAnwendbar .titelII 20241230 = true ∧
    micaTitelZeitlichAnwendbar .titelV 20241229 = false ∧
    micaTitelZeitlichAnwendbar .titelV 20241230 = true := by
  decide

/-- Art. 143 Abs. 2 Buchst. a i. V. m. Art. 149 Abs. 2 (eintägige Stichtagslücke am `30. Dezember 2024`):
    Während Titel II nach Art. 149 Abs. 2 bereits ab dem `30. Dezember 2024` (`20241230`) gilt,
    erfasst Art. 143 Abs. 2 Buchst. a nach übereinstimmendem DE/EN/FR-Wortlaut („nach dem“ /
    „after“ / „après“) Marketingmitteilungen für vor dem Stichtag zum Handel zugelassene Alt-Token
    erst ab dem `31. Dezember 2024` (`20241231`). -/
theorem art143_abs2a_stichtagsluecke_20241230 :
    micaTitelZeitlichAnwendbar .titelII 20241230 = true ∧
    altTokenMarketingGiltArt7Und9 true 20241230 = false ∧
    altTokenMarketingGiltArt7Und9 true 20241231 = true := by
  decide

/-- Art. 143 Abs. 3: Konstruktive Grenzbeweise für CASP-Grandfathering (volle Frist bis `20260701`,
    Ende am `20260702`, vorzeitige Beendigung bei Art.-63-Entscheidung, nationale Verkürzung und
    `.offen` bei unbekannter nationaler Umsetzung). -/
theorem art143_abs3_casp_grandfathering_grenzen :
    caspGrandfatheringZulaessig ⟨true, 20260701, false, .vollBis1Juli2026⟩ = .ja ∧
    caspGrandfatheringZulaessig ⟨true, 20260702, false, .vollBis1Juli2026⟩ = .nein ∧
    caspGrandfatheringZulaessig ⟨true, 20250601, true, .vollBis1Juli2026⟩ = .nein ∧
    caspGrandfatheringZulaessig ⟨true, 20251231, false, .verkuerztBis 20251230⟩ = .nein ∧
    caspGrandfatheringZulaessig ⟨true, 20250601, false, .unbekannt⟩ = .offen := by
  decide

/-- Art. 143 Abs. 4–5: Grenzbeweise für den ART-Bestandsschutz — Antrag/Mitteilung vor
    `20240730` (`20240729` genügt, `20240730` ist verspätet; vgl. für den fehlenden EMT-Bestandsschutz
    `ArtEmtUndReserven.lean`, `theorem art143_emt_ohne_bestandsschutz`). -/
theorem art143_art_grandfathering_grenzen :
    artGrandfatheringZulaessig ⟨true, some 20240729, false⟩ = true ∧
    artGrandfatheringZulaessig ⟨true, some 20240730, false⟩ = false ∧
    artGrandfatheringZulaessig ⟨false, some 20240729, false⟩ = false := by
  decide

/-- Art. 3 Abs. 1 Nr. 5–7: Vollständige, paarweise disjunkte Partitionierung aller Kryptowerte in
    genau eine der drei MiCA-Kategorien (EMT, ART, anderer Kryptowert). -/
theorem art3_token_dreiteilung_eindeutig (b : WertstabilisierungsBezug) :
    (bestimmeTokenKategorie b = .eGeldToken ∧ angebotsTitelFuerKategorie (bestimmeTokenKategorie b) = .titelIV) ∨
    (bestimmeTokenKategorie b = .vermoegenswertereferenzierterToken ∧ angebotsTitelFuerKategorie (bestimmeTokenKategorie b) = .titelIII) ∨
    (∃ u, bestimmeTokenKategorie b = .andererKryptowert u ∧ angebotsTitelFuerKategorie (bestimmeTokenKategorie b) = .titelII) := by
  cases b with
  | genauEineAmtlicheWaehrung => left; exact ⟨rfl, rfl⟩
  | andererWertRechtOderKombination => right; left; exact ⟨rfl, rfl⟩
  | keine u => right; right; exact ⟨u, rfl, rfl⟩

/-- Art. 2 Abs. 3 vs. ErwG 11: Teilanteile eines NFT sind untereinander fungibel und damit in
    **beiden** Lesarten nicht von MiCA ausgenommen; die echte Auslegungsdivergenz entsteht beim
    Serien- und Sammlungsindikator (ErwG 11 Satz 2: unter `strengWortlautArt2Abs3` noch `.ja`, unter
    `wirtschaftlicheBetrachtungErwg11` ohne Behördenwertung ehrlich `.offen`). -/
theorem art2_abs3_nft_lesarten_divergenz :
    ∃ nftFraktional nftSammlung : NftSachverhalt,
      nftAusnahmeArt2Abs3 .strengWortlautArt2Abs3 nftFraktional = .nein ∧
      nftAusnahmeArt2Abs3 .wirtschaftlicheBetrachtungErwg11 nftFraktional = .nein ∧
      nftAusnahmeArt2Abs3 .strengWortlautArt2Abs3 nftSammlung = .ja ∧
      nftAusnahmeArt2Abs3 .wirtschaftlicheBetrachtungErwg11 nftSammlung = .offen := by
  refine ⟨⟨.ja, true, false, none⟩, ⟨.ja, false, true, none⟩, ?_, ?_, ?_, ?_⟩ <;> rfl

/-- Art. 2 Abs. 1–4, Art. 5 Abs. 2 & ErwG 22 (ESMA Q&A 2552 vom 18. 2. 2026):
    1. Bei einem Kryptowert ohne identifizierbaren Emittenten (z. B. Bitcoin) divergieren die
       beiden Lesarten für Titel II: unter `erwg22UndEsmaQa2552` (ErwG 22 Satz 4 / ESMA Q&A 2552)
       fällt Titel II aus (`.nein`, sodass Art. 5 Abs. 2 insoweit leerläuft), während unter
       `wortlautArt5Abs2OhneErwg22` der bindende Normtext Titel II anwendbar hält (`.ja`).
    2. Titel V (CASP) und Titel VI (Marktmissbrauch) gelten in beiden Lesarten (`.ja`);
       vollständig dezentralisiertes DeFi fällt heraus (`.nein`); ungeklärte Finanzinstrument-
       Eigenschaft bleibt ehrlich `.offen`. -/
theorem art2_und_erwg22_defi_und_ohne_emittent :
    let basis : GeltungsSachverhalt :=
      { bezugZurUnion := true
        akteursAusschluss := .keiner
        finanzproduktStatus := some .keines
        nftSachverhalt := none
        vollstaendigDezentralisiertOhneIntermediaer := .nein
        hatIdentifizierbarenEmittenten := false
        titel := .titelII }
    micaSachlichAnwendbar .wirtschaftlicheBetrachtungErwg11 .erwg22UndEsmaQa2552 basis = .nein ∧
    micaSachlichAnwendbar .wirtschaftlicheBetrachtungErwg11 .wortlautArt5Abs2OhneErwg22 basis = .ja ∧
    micaSachlichAnwendbar .wirtschaftlicheBetrachtungErwg11 .erwg22UndEsmaQa2552 { basis with titel := .titelV } = .ja ∧
    micaSachlichAnwendbar .wirtschaftlicheBetrachtungErwg11 .erwg22UndEsmaQa2552 { basis with titel := .titelVI } = .ja ∧
    micaSachlichAnwendbar .wirtschaftlicheBetrachtungErwg11 .erwg22UndEsmaQa2552
      { basis with titel := .titelV, vollstaendigDezentralisiertOhneIntermediaer := .ja } = .nein ∧
    micaSachlichAnwendbar .wirtschaftlicheBetrachtungErwg11 .erwg22UndEsmaQa2552
      { basis with titel := .titelV, finanzproduktStatus := none } = .offen := by
  decide

/-- Art. 2 Abs. 2 Buchst. b & Abs. 4 Buchst. c: Rückausnahmen für Insolvenzverwalter (Art. 47)
    und für Geldbeträge, die als E-Geld-Token einzustufen sind. -/
theorem art2_rueckausnahmen :
    istNachArt2Abs2Ausgenommen (.insolvenzverwalter false) = true ∧
    istNachArt2Abs2Ausgenommen (.insolvenzverwalter true) = false ∧
    istNachArt2Abs4Ausgenommen (.geldbetrag false) = true ∧
    istNachArt2Abs4Ausgenommen (.geldbetrag true) = false := by
  decide

/-- Art. 4 Abs. 2: Beidseitige Schwellen-Grenzbeweise (`149` vs. `150` Personen je Mitgliedstaat
    und `1 000 000` vs. `1 000 001` EUR) sowie Nachweis der fortbestehenden Pflichten nach
    Art. 4 Abs. 1 Buchst. a (juristische Person), e (Art. 7) und g (Art. 14). -/
theorem art4_abs2_schwellen_und_restpflichten :
    let angebot149 : TitelIIAngebotSachverhalt :=
      { istJuristischePerson := true
        absichtZulassungZumHandel := false
        maxPersonenInEinemMitgliedstaat := 149
        alleAufEigeneRechnung := true
        gesamtgegenwert12MonateEuro := 2_000_000
        nurQualifizierteAnlegerUndHaltbar := false
        kostenlosPruefung := none
        automatischesMiningOderValidierung := false
        utilityTokenBestehendeLeistung := false
        begrenztesHaendlernetz := .nein }
    let angebot150 := { angebot149 with maxPersonenInEinemMitgliedstaat := 150 }
    let angebot1Mio := { angebot150 with gesamtgegenwert12MonateEuro := 1_000_000 }
    let angebot1Mio1 := { angebot150 with gesamtgegenwert12MonateEuro := 1_000_001 }
    (bestimmeTitelIIPflichten angebot149).whitepaperPflicht = .nein ∧
    (bestimmeTitelIIPflichten angebot149).rechtsformJuristischePersonPflicht = .ja ∧
    (bestimmeTitelIIPflichten angebot149).art7UndArt14Pflicht = .ja ∧
    (bestimmeTitelIIPflichten angebot150).whitepaperPflicht = .ja ∧
    (bestimmeTitelIIPflichten angebot1Mio).whitepaperPflicht = .nein ∧
    (bestimmeTitelIIPflichten angebot1Mio1).whitepaperPflicht = .ja := by
  decide

/-- Art. 4 Abs. 3 UAbs. 2 (DSGVO-Anti-Umgehung) & UAbs. 3 (`1 000 000` vs. `1 000 001` EUR
    Anzeigeschwelle im begrenzten Netz) & Abs. 4 (Zulassungsabsicht sperrt jede Ausnahme):
    Verlangt ein „kostenloser“ Airdrop personenbezogene Daten als Gegenleistung, greift die
    Vollausnahme des Art. 4 Abs. 3 nicht. -/
theorem art4_abs3_daten_gegenleistung_und_abs4_sperre :
    let airdropFrei : TitelIIAngebotSachverhalt :=
      { istJuristischePerson := false
        absichtZulassungZumHandel := false
        maxPersonenInEinemMitgliedstaat := 500
        alleAufEigeneRechnung := true
        gesamtgegenwert12MonateEuro := 2_000_000
        nurQualifizierteAnlegerUndHaltbar := false
        kostenlosPruefung := some ⟨true, false, false⟩
        automatischesMiningOderValidierung := false
        utilityTokenBestehendeLeistung := false
        begrenztesHaendlernetz := .nein }
    let airdropMitDaten := { airdropFrei with kostenlosPruefung := some ⟨true, true, false⟩ }
    let airdropMitListing := { airdropFrei with absichtZulassungZumHandel := true }
    let netz1Mio := { airdropFrei with
        kostenlosPruefung := none, begrenztesHaendlernetz := .ja, gesamtgegenwert12MonateEuro := 1_000_000 }
    let netz1Mio1 := { netz1Mio with gesamtgegenwert12MonateEuro := 1_000_001 }
    (bestimmeTitelIIPflichten airdropFrei).whitepaperPflicht = .nein ∧
    (bestimmeTitelIIPflichten airdropFrei).rechtsformJuristischePersonPflicht = .nein ∧
    (bestimmeTitelIIPflichten airdropMitDaten).whitepaperPflicht = .ja ∧
    (bestimmeTitelIIPflichten airdropMitListing).whitepaperPflicht = .ja ∧
    (bestimmeTitelIIPflichten netz1Mio).anzeigepflichtBegrenztesNetz = .nein ∧
    (bestimmeTitelIIPflichten netz1Mio1).anzeigepflichtBegrenztesNetz = .ja := by
  decide

/-- Art. 13 MiCA vs. Verbraucherrechte-RL Art. 16b (`EuLawLean.Verbraucherrechte.Widerrufsrecht`,
    Finanzdienstleistungen im Fernabsatz nach RL (EU) 2023/2673, Umleitung für RL 2002/65/EG nach
    deren Art. 3 i. V. m. ErwG 37 MiCA):
    1. Die reguläre Grundfrist stimmt überein (`14` Tage).
    2. Ohne MiCA (`.keine`) wäre das Widerrufsrecht eines über sein Widerrufsrecht unbelehrten
       Verbrauchers nach **Art. 16b Abs. 1 UAbs. 3 Satz 2 VRRL** zeitlich **unbefristet** (selbst
       nach `400` Tagen noch `.ja`), während der Sektorvorrang des **Art. 16b Abs. 6 VRRL**
       (`.vorrangSektorakt`) Art. 16b zugunsten von MiCA verdrängt (`.offen` aus Sicht der VRRL).
       Unter Art. 13 MiCA bleibt es trotz Belehrungspflicht in Abs. 3 starr bei `14` Tagen.
    3. Läuft eine nach Art. 10 Abs. 1 gesetzte Zeichnungsfrist am Kauftag ab (`some 0`), verkürzt
       Art. 13 Abs. 5 die zusätzliche Frist auf `0` Tage (Widerruf nur noch am Kauftag selbst). -/
theorem art13_cross_act_vrrl_divergenz :
    widerrufsfristMicaTage = EuLawLean.Verbraucherrechte.widerrufsfristRegulaerTage ∧
    effektiveWiderrufsfristMicaTage none = 14 ∧
    EuLawLean.Verbraucherrechte.art16bWiderrufZeitlichMoeglich .keine false false true false 400 365 = .ja ∧
    EuLawLean.Verbraucherrechte.art16bWiderrufZeitlichMoeglich .vorrangSektorakt false false true false 400 365 = .offen ∧
    effektiveWiderrufsfristMicaTage (some 0) = 0 := by
  decide

/-- Art. 13 Abs. 1, 3, 4, 5 i. V. m. Art. 10 Abs. 1: Beidseitige Grenzbeweise für das Widerrufsrecht
    (Tag 14 vs. Tag 15 auch ohne Belehrung, vollständiger Ausschluss bei vorheriger Handelszulassung
    nach Abs. 4, Ausschluss bei ART/EMT, Abschneidung nach Ablauf der Zeichnungsfrist nach Abs. 5
    einschl. Kauf am letzten Zeichnungstag — Widerruf nur am Kauftag `0`, bereits am Tag `1`
    ausgeschlossen — sowie `.offen` bei ungeklärter Kleinanleger-Eigenschaft). -/
theorem art13_widerrufsrecht_grenzen :
    let kauf : WiderrufsSachverhaltArt13 :=
      { tokenKategorie := .andererKryptowert false
        istKleinanleger := .ja
        direktOderUeberPlatzierendenCasp := true
        vorKaufZumHandelZugelassen := false
        tageSeitKaufZustimmung := 14
        verbleibendeZeichnungsfristTage := none
        imWhitepaperBelehrt := false }
    widerrufsrechtArt13Wirksam kauf = .ja ∧
    widerrufsrechtArt13Wirksam { kauf with tageSeitKaufZustimmung := 15 } = .nein ∧
    widerrufsrechtArt13Wirksam { kauf with vorKaufZumHandelZugelassen := true } = .nein ∧
    widerrufsrechtArt13Wirksam { kauf with tokenKategorie := .eGeldToken } = .nein ∧
    widerrufsrechtArt13Wirksam { kauf with verbleibendeZeichnungsfristTage := some 3, tageSeitKaufZustimmung := 4 } = .nein ∧
    widerrufsrechtArt13Wirksam { kauf with verbleibendeZeichnungsfristTage := some 0, tageSeitKaufZustimmung := 0 } = .ja ∧
    widerrufsrechtArt13Wirksam { kauf with verbleibendeZeichnungsfristTage := some 0, tageSeitKaufZustimmung := 1 } = .nein ∧
    widerrufsrechtArt13Wirksam { kauf with istKleinanleger := .offen } = .offen := by
  decide

/-- Art. 13 Abs. 2: Erstattungsfrist-Grenze (`14` Tage bei offener Unverzüglichkeit `.offen`,
    `15` Tage zwingend `.nein`). -/
theorem art13_abs2_erstattung_grenzen :
    erstattungArt13Abs2Rechtzeitig 14 (some true) = .ja ∧
    erstattungArt13Abs2Rechtzeitig 14 none = .offen ∧
    erstattungArt13Abs2Rechtzeitig 15 (some true) = .nein := by
  decide

end EuLawLean.MiCA
