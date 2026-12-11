import EuLawLean.EUDR.GeltungVerbotUndSorgfaltspflicht
import EuLawLean.EUDR.KontrollenBenchmarkingUndSanktionen
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.ESPR.GeltungOekodesignUndProduktpass
import EuLawLean.PPWR.RecyclingUndStoffe
import EuLawLean.PPWR.WiederverwendungUndPfand
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken

/-!
# EUDR / Entwaldungsverordnung: Fünf Live-Cross-Act-Brücken und Gesamt-Stichtagschronologie (2020–2030)

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/1115 (EUDR)**, konsolidierte Fassung vom 18. 9. 2026
  (`02023R1115-20260918`), Erstfassung (`32023R1115`), `VO (EU) 2024/3234` (`32024R3234`),
  `VO (EU) 2025/2650` (`32025R2650`), `DelVO (EU) 2026/2102` (`32026R2102`) und
  `DVO (EU) 2025/1093` (`32025R1093`).
* **Richtlinie (EU) 2019/1937 (Hinweisgeber-RL)**, konsolidierte Fassung vom 30. 12. 2024
  (`02019L1937-20241230`) und Erstfassung (`32019L1937` für ErwG 19).
* **Richtlinie (EU) 2024/1203 (Umweltstrafrechts-RL)**, Amtsblatt vom 30. 4. 2024 (`32024L1203`).
* **Verordnung (EU) 2024/1781 (ESPR / Ökodesign-VO)**, konsolidierte Fassung vom 28. 6. 2024
  (`02024R1781-20240628`).
* **Verordnung (EU) 2025/40 (PPWR / Verpackungsverordnung)**, Amtsblatt vom 22. 1. 2025
  (`32025R0040`).
* **Richtlinie (EU) 2020/1828 (Verbandsklagen-RL)**, konsolidierte Fassung vom 2. 8. 2026
  (`02020L1828-20260802`).
* **Richtlinie (EU) 2016/943 (Geschäftsgeheimnis-RL)**, Amtsblatt vom 15. 6. 2016
  (`32016L0943`).

Modellierte fünf Live-Cross-Act-Brücken (ohne Tautologien, mit strenger `.ja`/`.nein`/`.offen`-
Monotonie und direkten Funktionsaufrufen in die importierten Pakete):
1. **Brücke 1 — EUDR × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`):**
   `Art. 31 Abs. 4 EUDR` vs. `RL (EU) 2019/1937` Anhang Teil I.E.6 Ziff. vi, Anhang Teil I.E.1
   (i. V. m. `Art. 26`, `Art. 3 Abs. 2 Buchst. p` i. V. m. Abs. 1, 3, 4 und 8, `Art. 4 Abs. 1–2`
   und `Art. 28 Abs. 1 RL (EU) 2024/1203`), ErwG 19, ErwG 32, Art. 3, Art. 4 Abs. 1–4, Art. 5 Nr. 7
   & Art. 6 Abs. 1 Buchst. a.
   Die EUDR ist im Anhang der Hinweisgeber-RL (`02019L1937-20241230`) **nicht** direkt gelistet,
   wohl aber ihre durch Art. 37 Abs. 1 EUDR ab `30. 12. 2026` aufgehobene Vorgängerverordnung
   `VO (EU) Nr. 995/2010` (EU-Holzhandelsverordnung) in **Anhang Teil I.E.6 Ziff. vi** — wobei
   **Art. 37 EUDR keine gesetzliche Bezugnahme-Umleitungsnorm enthält**! Drei Lesarten zu ErwG 19
   RL (EU) 2019/1937 (vollständige Ersetzung / nur Holzsektor / strenger Wortlaut ohne
   Umleitungsnorm) modellieren diese EUTR-Nachfolgefrage; **unabhängig davon** eröffnet
   **Anhang Teil I.E.1 RL (EU) 2019/1937** (`RL 2008/99/EG`, ersetzt für die an `RL (EU) 2024/1203`
   gebundenen Mitgliedstaaten über **Art. 26 RL (EU) 2024/1203**) bei strafbaren EUDR-Verstößen
   nach **Art. 3 Abs. 2 Buchst. p** (i. V. m. Abs. 1, 3, 4 und 8; `umweltstraftatRL2024_1203Art3Abs2p`)
   sowie bei strafbarem Versuch, Anstiftung oder Beihilfe nach **Art. 4 Abs. 1–2 RL (EU) 2024/1203**
   (`versuchOderTeilnahmeRL2024_1203Art4`) einen eigenständigen objektiven Zugang zum sachlichen
   Anwendungsbereich, während weder vollendet noch als Versuch/Teilnahme strafbare bzw. unerhebliche
   Mengen betreffende Verstöße (`some false` / `some false`) sowie nicht gebundene Mitgliedstaaten
   objektiv allein von der EUTR-Nachfolgelesart oder einer nationalen Ausdehnung nach Art. 2 Abs. 2
   (bzw. rein mitgliedstaatlichen Umweltstraftaten nach Art. 3 Abs. 5 RL (EU) 2024/1203, pauschal
   über `nationaleAusdehnungArt2Abs2`) abhängen. `MeldeSchutzProfilEudr` trennt diese **objektive
   ex-post Einordnung** (`sachlichErfasstObjektivRL2019_1937` über
   `hinweisgeberSachlichErfasstFuerEudr`) sauber vom **ex-ante Schutzanspruch**
   (`vollerWhistleblowerSchutzRL2019_1937` über `Hinweisgeber.anwendbarNachArt3`, **primäre**
   Hinweisgebereigenschaft nach **Art. 5 Nr. 7** — natürliche Person — und **Art. 4 Abs. 1–3**
   mittels `Hinweisgeber.istPrimaererHinweisgeberArt4` und `Hinweisgeber.persoenlichErfasstArt4`
   sowie `Hinweisgeber.schutzAnspruchArt6Abs1` einschl. Meldeweg `.keineMeldung` → `.nein`), sodass
   gemäß **Art. 6 Abs. 1 Buchst. a & ErwG 32 RL (EU) 2019/1937** gutgläubige Irrtümer im
   Meldezeitpunkt über das Eingreifen des Anwendungsbereichs geschützt bleiben. Der Parameter
   `personenKategorieArt4` bezeichnet dabei ausschließlich die **Rolle der meldenden Person für die
   konkret geprüfte Meldung**: Die Ausgabe `.nein` für `.mittler`, `.verbundenerDritter` und
   `.verbundeneJuristischePerson` betrifft nur Personen, die ausschließlich in dieser
   **Art.-4-Abs.-4-Rolle** für die geprüfte Meldung eingegeben werden (weil ihr gesetzlicher
   Kapitel-VI-Schutz gemäß Art. 4 Abs. 4 *„soweit einschlägig“* an eine geschützte Meldung eines
   *anderen*, primären Hinweisgebers anknüpft), während eine natürliche Person in einer
   **Doppelrolle** (z. B. eine Arbeitnehmerin, die bei einer fremden Meldung als Mittlerin
   unterstützt hat und nun eine **eigene qualifizierte Meldung** über Informationen aus ihrer
   Arbeitstätigkeit abgibt) für ihre eigene Meldung unter ihre **primäre Rolle** (z. B.
   `.arbeitnehmerArt45AEUV`, Art. 4 Abs. 1–3, Art. 5 Nr. 7, Art. 6 Abs. 1) fällt und `.ja` erhält —
   im klaren Kontrast zum weiteren persönlichen Anwendungsbereich des Art. 31 Abs. 4 EUDR (jede
   natürliche *und* juristische Person).
2. **Brücke 2 — EUDR × ESPR (`EuLawLean.ESPR.*`):**
   Zoll-Schnittstelle **EU CSW-CERTEX** (`Art. 26, 28 EUDR` vs. `Art. 13, 15 ESPR`) und digitale
   Rückverfolgbarkeit für doppelt erfasste Holzerzeugnisse (z. B. Holzmöbel `ex 9403` unter einem
   ESPR-delegierten Rechtsakt). Exakte Gegenüberstellung der Fristen (`1. 12. 2029` EUDR vs.
   `19. 7. 2026` DPP-Register / `6. 8. 2030` ESPR CSW-CERTEX), der Ausfuhr- und
   `VO (EU) 2019/1020`-Asymmetrie (EUDR umfasst Einfuhr *und* Ausfuhr und schließt Kapitel VII
   VO 2019/1020 ausdrücklich aus; ESPR Art. 15 erfasst nur die Überlassung zum freien Verkehr und
   wahrt VO 2019/1020) sowie der kumulativen Zollfreigabe-Prüfung (einschl. `.unbekannt` → `.offen`).
3. **Brücke 3 — EUDR × PPWR (`EuLawLean.PPWR.*`):**
   Holz- und Papierverpackungen (`ex 4401`, `ex 4405`, `ex 4415`, `ex 4416`, `ex 48` i. d. F.
   `DelVO (EU) 2026/2102`) im Zusammenspiel mit `VO (EU) 2025/40` (Schwermetalle Art. 5 Abs. 4,
   Recyclingfähigkeit Art. 6 mit expliziten `Option`-Parametern für Stufen- und RaS-Geltungsbeginn und
   tatsächliches Recycling in großem Maßstab, 40-%-Mehrwegquote Art. 29 Abs. 1 mit expliziter
   Verwender-Voraussetzung `ppwrVerwendetZurBefoerderungArt29Abs1`). Exakter Nachweis der
   Regelungs-Schere zwischen eigenständig verkauften leeren Verpackungen (EUDR-pflichtig, aber
   ohne Art.-29-Abs.-1-Verwenderpflicht), Einwegverpackungen mit Produkt, Mehrwegverpackungen vor
   vs. ab Erstverwendung und Altpapierverpackungen.
4. **Brücke 4 — EUDR × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`):**
   Rechtsbehelfe nach `Art. 31–32 EUDR` (verwaltungs- bzw. behördenbezogen) vs. fehlende direkte
   Aufnahme der EUDR in Anhang I der `RL (EU) 2020/1828` (`02020L1828-20260802`), verbunden mit
   der mittelbaren Greenwashing-Brücke über `UGP-RL 2005/29/EG` (Anhang I Nr. `(14)`).
5. **Brücke 5 — EUDR × Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse.*`) & Art. 21 Abs. 7 Hinweisgeber-RL:**
   Geolokalisierungs- und Lieferkettendaten (`Art. 4 Abs. 2 & 7, Art. 5 Abs. 3, Art. 9, Art. 12
   Abs. 3–4, Art. 31, Art. 33 Abs. 5 EUDR`) im Spiegel von `Art. 1 Abs. 2, Art. 2 Nr. 1, Art. 3
   Abs. 2, Art. 4 und Art. 5 Buchst. b RL (EU) 2016/943` sowie **Art. 21 Abs. 7 UAbs. 2
   RL (EU) 2019/1937** (über `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7`) — klare
   Trennung zwischen gesetzlich vorgeschriebener Offenlegung (Art. 3 Abs. 2), zweckwidriger
   kommerzieller Verwertung (Art. 4 Abs. 3), motivunabhängigem Hinweisgeberschutz nach Art. 21
   Abs. 7 RL (EU) 2019/1937 und der Auffangschranke des Art. 5 Buchst. b RL (EU) 2016/943.

Nicht modelliert:
* Nationale Ausdehnungen nach Art. 2 Abs. 2 Hinweisgeber-RL oder ErwG 18 Verbandsklagen-RL sowie
  über Art. 3 Abs. 2 Buchst. p und Art. 4 Abs. 1–2 RL (EU) 2024/1203 hinausgehende rein
  mitgliedstaatliche Umweltstraftaten nach **Art. 3 Abs. 5 RL (EU) 2024/1203** (werden nicht
  gesondert typisiert, sondern pauschal über `nationaleAusdehnungArt2Abs2` bzw. als `Option Bool`-
  Parameter abgebildet).
* Der abgeleitete Schutz nach **Art. 4 Abs. 4 Buchst. a–c RL (EU) 2019/1937** (Kapitel VI,
  *„soweit einschlägig“*) zugunsten von Mittlern (`.mittler`), verbundenen Dritten
  (`.verbundenerDritter`) und verbundenen juristischen Personen (`.verbundeneJuristischePerson`)
  anlässlich einer geschützten Meldung eines *anderen*, primären Hinweisgebers (natürliche Person
  nach Art. 5 Nr. 7 i. V. m. Art. 4 Abs. 1–3). Der Parameter `personenKategorieArt4` bezeichnet in
  `pruefeMeldeSchutzEudr` ausschließlich die **Rolle der meldenden Person für die konkret geprüfte
  Meldung**: Die Ausgabe `vollerWhistleblowerSchutzRL2019_1937 = .nein` betrifft daher **nur** den
  Fall einer Person, die ausschließlich in einer Art.-4-Abs.-4-Rolle für die geprüfte Meldung
  eingegeben wird; eine natürliche Person in einer **Doppelrolle** (z. B. eine Arbeitnehmerin, die
  bei einer fremden Meldung als Mittlerin unterstützt hat und nun eine **eigene qualifizierte
  Meldung** über Informationen aus ihrer Arbeitstätigkeit abgibt) fällt für ihre eigene Meldung
  unter ihre **primäre Rolle** (z. B. `.arbeitnehmerArt45AEUV`, Art. 4 Abs. 1–3, Art. 5 Nr. 7,
  Art. 6 Abs. 1) und erhält dafür `.ja`.
* Datenschutzrechtliche Detailprüfung (Art. 6 DSGVO) der Kleinbauern-Geolokalisierungsdaten
  gemäß ErwG 84 EUDR und DVO (EU) 2024/3084 i. d. F. DVO (EU) 2026/1565.
-/

namespace EuLawLean.EUDR

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02023R1115-20260918`, `02019L1937-20241230`, `32019L1937`, `32024L1203`, `02024R1781-20240628`) -/

def hinweisgeber_anhang_e6_vi : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.E.6 Ziff. vi"
  "Verordnung (EU) Nr. 995/2010 des Europäischen Parlaments und des Rates vom 20. Oktober 2010 über \
  die Verpflichtungen von Marktteilnehmern, die Holz und Holzerzeugnisse in Verkehr bringen \
  (ABl. L 295 vom 12.11.2010, S. 23);"

def hinweisgeber_anhang_e1_umweltstraftaten : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.E.1"
  "1. Vorschriften in Bezug auf Umweltstraftaten gemäß der Richtlinie 2008/99/EG des Europäischen \
  Parlaments und des Rates vom 19. November 2008 über den strafrechtlichen Schutz der Umwelt \
  (ABl. L 328 vom 6.12.2008, S. 28) und rechtwidrige Handlungen, mit denen gegen die im Anhang der \
  Richtlinie 2008/99/EG genannten Rechtsvorschriften verstoßen wird."

def hinweisgeber_art5_nr7_natuerliche_person : Zitat := zitat "02019L1937-20241230" "Art. 5 Nr. 7"
  "„Hinweisgeber“ eine natürliche Person, die im Zusammenhang mit ihren Arbeitstätigkeiten erlangte \
  Informationen über Verstöße meldet oder offenlegt;"

def hinweisgeber_art4_abs4_mittelbar : Zitat := zitat "02019L1937-20241230" "Art. 4 Abs. 4"
  "Die Maßnahmen zum Schutz von Hinweisgebern gemäß Kapitel VI gelten, soweit einschlägig, auch für \
  a) Mittler, b) Dritte, die mit den Hinweisgebern in Verbindung stehen und in einem beruflichen \
  Kontext Repressalien erleiden könnten, wie z. B. Kollegen oder Verwandte des Hinweisgebers, und \
  c) juristische Personen, die im Eigentum des Hinweisgebers stehen oder für die der Hinweisgeber \
  arbeitet oder mit denen er in einem beruflichen Kontext anderweitig in Verbindung steht."

def hinweisgeber_erwg19_dynamisch : Zitat := zitat "32019L1937" "ErwG 19"
  "Darüber hinaus ist die Bezugnahme auf die Unionsrechtsakte im Anhang als dynamische Bezugnahme \
  im Sinne des üblichen Systems für Bezugnahmen in Unionsrechtsakten zu verstehen. Demzufolge \
  bezieht sich die Bezugnahme, wenn der Unionsrechtsakt im Anhang geändert wird, auf die geänderte \
  Fassung des Rechtsakts, und wenn der Unionsrechtsakt im Anhang ersetzt wird, bezieht sich die \
  Bezugnahme auf den neuen Rechtsakt."

def umweltstrafrecht_2024_1203_art3_2_p : Zitat := zitat "32024L1203" "Art. 3 Abs. 2 Buchst. p"
  "p) das Inverkehrbringen oder die Bereitstellung auf dem Unionsmarkt oder die Ausfuhr aus dem \
  Unionsmarkt von relevanten Rohstoffen oder relevanten Erzeugnissen, die unter Verstoß gegen das \
  Verbot gemäß Artikel 3 der Verordnung (EU) 2023/1115, mit Ausnahme der Fälle, in denen die \
  Handlung eine unerhebliche Menge betrifft;"

def umweltstrafrecht_2024_1203_art3_4 : Zitat := zitat "32024L1203" "Art. 3 Abs. 4"
  "(4) Die Mitgliedstaaten stellen sicher, dass die in Absatz 2 Buchstaben a bis d, Buchstaben f \
  und g, Buchstaben i bis q, Ziffer r ii und Buchstaben s und t aufgeführten Handlungen eine \
  Straftat darstellen, wenn sie rechtswidrig und zumindest grob fahrlässig begangen werden."

def umweltstrafrecht_2024_1203_art4_1 : Zitat := zitat "32024L1203" "Art. 4 Abs. 1"
  "(1) Die Mitgliedstaaten stellen sicher, dass die Anstiftung und die Beihilfe zur Begehung einer \
  Straftat gemäß Artikel 3 Absätze 2 und 3 als Straftat geahndet werden können."

def umweltstrafrecht_2024_1203_art4_2 : Zitat := zitat "32024L1203" "Art. 4 Abs. 2"
  "(2) Die Mitgliedstaaten stellen sicher, dass der Versuch der Begehung einer Straftat gemäß \
  Artikel 3 Absatz 2 Buchstaben a bis d, f, g, i bis m und Buchstaben o, p, r, s und t als \
  Straftat geahndet werden kann."

def umweltstrafrecht_2024_1203_art26 : Zitat := zitat "32024L1203" "Art. 26"
  "Die Richtlinie 2008/99/EG wird hinsichtlich der Mitgliedstaaten ersetzt, die durch die vorliegende \
  Richtlinie gebunden sind, unbeschadet der Verpflichtungen dieser Mitgliedstaaten im Zusammenhang \
  mit der Frist für die Umsetzung dieser Richtlinie in nationales Recht. Hinsichtlich der \
  Mitgliedstaaten, die durch die vorliegende Richtlinie gebunden sind, gelten Bezugnahmen auf die \
  Richtlinie 2008/99/EG als Bezugnahmen auf die vorliegende Richtlinie. Die Mitgliedstaaten, die \
  nicht durch diese Richtlinie gebunden sind, bleiben weiterhin von der Richtlinie 2008/99/EG \
  gebunden."

def umweltstrafrecht_2024_1203_art28_1 : Zitat := zitat "32024L1203" "Art. 28 Abs. 1"
  "(1) Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich \
  sind, um dieser Richtlinie bis zum 21. Mai 2026 nachzukommen. Sie setzen die Kommission \
  unverzüglich davon in Kenntnis."

def espr_art15_csw : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 3"
  "Die Kommission verknüpft das Register mit dem Single-Window-System der EU für den Austausch von \
  Bescheinigungen im Zollbereich (EU CSW-CERTEX), wodurch der automatisierte Informationsaustausch \
  mit den nationalen Zollsystemen über die Single-Window-Umgebung der EU für den Zoll gemäß der \
  Verordnung (EU) 2022/2399 ermöglicht wird."

def espr_art15_5_vo2019_1020 : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 5"
  "Dieser Artikel lässt die Verordnung (EU) Nr. 952/2013 und Kapitel VII der Verordnung (EU) \
  2019/1020 sowie anderes Unionsrecht unberührt."

def eudr_art12_4 : Zitat := zitat "02023R1115-20260918" "Art. 12 Abs. 4"
  "Unbeschadet der Datenschutzvorschriften der Union enthalten die Berichte nach Absatz 3 die \
  folgenden Informationen über die relevanten Rohstoffe und relevanten Erzeugnisse: a) eine \
  Übersicht der in Artikel 9 Absatz 1 Buchstaben a, b und c genannten Informationen;"

def eudr_art33_5 : Zitat := zitat "02023R1115-20260918" "Art. 33 Abs. 5"
  "Im Einklang mit der Politik des offenen Datenzugangs der Union gewährt die Kommission der \
  breiten Öffentlichkeit Zugang zu den vollständigen anonymisierten Datensätzen des \
  Informationssystems in einem offenen Format, das maschinenlesbar ist und Interoperabilität, \
  Weiterverwendung und Zugänglichkeit gewährleistet."

def eudr_art27_3 : Zitat := zitat "02023R1115-20260918" "Art. 27 Abs. 3"
  "Die Zollbehörden dürfen im Einklang mit Artikel 12 Absatz 1 der Verordnung (EU) Nr. 952/2013 \
  vertrauliche Informationen, die sie im Zuge der Wahrnehmung ihrer Aufgaben erheben oder die \
  ihnen auf vertraulicher Basis übermittelt werden, an die zuständige Behörde des Mitgliedstaats \
  übermitteln, in dem der Marktteilnehmer, nachgelagerte Marktteilnehmer, Händler oder \
  Bevollmächtigte niedergelassen ist."

/-! ## Brücke 1: EUDR Art. 31 Abs. 4 × Hinweisgeber-RL (RL (EU) 2019/1937) -/

/-- Textgeprüfter Befund gegen `02019L1937-20241230`: Die EUDR (`VO (EU) 2023/1115`) ist im Anhang
    der Hinweisgeber-RL **nicht** ausdrücklich aufgeführt (`false`), wohl aber ihre Vorgängerin
    `VO (EU) Nr. 995/2010` in Anhang Teil I.E.6 Ziff. vi (`true`), ohne dass Art. 37 EUDR eine
    gesetzliche Bezugnahme-Umleitungsnorm enthält. -/
def eudrDirektInAnhangHinweisgeberRL : Bool := false
def eutr995InAnhangHinweisgeberRL : Bool := true
def art37EudrHatUmleitungsnorm : Bool := false

/-- Auslegungslesart speziell zur **EUTR-Nachfolgefrage** bei der Einbeziehung der EUDR in den
    sachlichen Anwendungsbereich der Hinweisgeber-RL (`RL (EU) 2019/1937` Art. 2 Abs. 1 Buchst. a
    Ziff. v, Anhang Teil I.E.6 Ziff. vi `VO (EU) Nr. 995/2010` und ErwG 19) mangels
    Umleitungsnorm in Art. 37 EUDR.

    **Unabhängig von diesen drei EUTR-Nachfolgelesarten** erfasst **Anhang Teil I.E.1
    RL (EU) 2019/1937** (`RL 2008/99/EG`, ersetzt durch `RL (EU) 2024/1203` über **Art. 26
    RL (EU) 2024/1203** für die an `RL (EU) 2024/1203` gebundenen Mitgliedstaaten) strafbare
    EUDR-Verstöße nach **Art. 3 Abs. 2 Buchst. p** (i. V. m. Abs. 1, 3, 4 und 8; nicht unerhebliche
    Menge, Vorsatz oder zumindest grobe Fahrlässigkeit, gebundener Mitgliedstaat und umgesetztes
    nationales Strafrecht; Parameter `umweltstraftatRL2024_1203Art3Abs2p`) **sowie** strafbaren
    Versuch, Anstiftung oder Beihilfe nach **Art. 4 Abs. 1–2 RL (EU) 2024/1203** (Parameter
    `versuchOderTeilnahmeRL2024_1203Art4`). Weder vollendet noch als Versuch/Teilnahme strafbare
    oder unerhebliche Mengen betreffende EUDR-Verstöße (`some false` / `some false`) sowie nicht an
    `RL (EU) 2024/1203` gebundene Mitgliedstaaten hängen hingegen objektiv allein von dieser
    EUTR-Nachfolgelesart oder einer nationalen Ausdehnung nach Art. 2 Abs. 2 RL (EU) 2019/1937
    (einschl. pauschal darüber abgebildeter rein mitgliedstaatlicher Umweltstraftaten nach
    Art. 3 Abs. 5 RL (EU) 2024/1203) ab. -/
inductive LesartHinweisgeberEudrNachfolge where
  /-- Weite dynamische Lesart (ErwG 19 RL 2019/1937): Da die EUDR die in Anhang Teil I.E.6
      Ziff. vi gelistete VO (EU) Nr. 995/2010 ersetzt, bezieht sich die dynamische Verweisung auf
      die gesamte EUDR (alle 7 Rohstoffe). -/
  | dynamischeErsetzungAlleRohstoffe
  /-- Sektorale dynamische Lesart: Da VO (EU) Nr. 995/2010 ausschließlich Holz und Holzerzeugnisse
      regelte und Art. 37 EUDR keine allgemeine Umleitungsnorm enthält, greift die dynamische
      Nachfolge nur für `.holz`, nicht aber für die 6 neuen Agrarrohstoffe. -/
  | dynamischeErsetzungNurHolzSektor
  /-- Strenge Wortlautlesart: Weder direkte Anhangs-Nennung noch gesetzliche Umleitungsnorm in
      Art. 37 EUDR; Art. 31 Abs. 4 EUDR („Unbeschadet“) enthält keinen eigenen Anwendungsbefehl
      (anders als z. B. Art. 87 KI-VO), sodass über Anhang Teil I.E.6 Ziff. vi kein unmittelbarer
      Zugang zu RL (EU) 2019/1937 besteht (unberührt bleiben der eigenständige
      Umweltstraftaten-Weg über Anhang Teil I.E.1 i. V. m. Art. 26, Art. 3 Abs. 2 Buchst. p
      (i. V. m. Abs. 1, 3, 4, 8) und Art. 4 Abs. 1–2 RL (EU) 2024/1203 sowie eine nationale
      Ausdehnung nach Art. 2 Abs. 2). -/
  | strengerWortlautOhneUmleitungsnorm
deriving DecidableEq, Repr

/-- Live-Brücke 1a: Bildet einen EUDR-Verstoß unter beiden eigenständigen sachlichen Zugangswegen
    direkt auf `Hinweisgeber.sachlichErfasstArt2` und `Hinweisgeber.anwendbarNachArt3` ab:
    1. **EUTR-Nachfolgeweg** (`lesart : LesartHinweisgeberEudrNachfolge` zu Anhang Teil I.E.6
       Ziff. vi `VO (EU) Nr. 995/2010` vs. fehlende Umleitungsnorm in Art. 37 EUDR), sowie
    2. **Umweltstraftaten-Weg** über **Anhang Teil I.E.1 RL (EU) 2019/1937** (`RL 2008/99/EG`, für
       die an `RL (EU) 2024/1203` gebundenen Mitgliedstaaten umgeleitet durch **Art. 26
       RL (EU) 2024/1203**) als Kleene-Disjunktion zweier eigenständiger Tatbestandsgruppen:
       - `umweltstraftatRL2024_1203Art3Abs2p : Option Bool := none` — vollendete Straftat nach
         **Art. 3 Abs. 2 Buchst. p** (i. V. m. Abs. 1, 3, 4 und 8) RL (EU) 2024/1203 (nicht
         unerhebliche Menge, Vorsatz oder zumindest grobe Fahrlässigkeit, gebundener Mitgliedstaat
         und umgesetztes nationales Strafrecht);
       - `versuchOderTeilnahmeRL2024_1203Art4 : Option Bool := none` — strafbarer Versuch,
         Anstiftung oder Beihilfe nach **Art. 4 Abs. 1–2 RL (EU) 2024/1203** zu einer Straftat
         nach Art. 3 Abs. 2 Buchst. p (bzw. Abs. 3) RL (EU) 2024/1203.
       Verknüpfung:
       - Ist mindestens einer der beiden Parameter `some true` (vollendete Tat oder strafbarer
         Versuch/Teilnahme), eröffnet der Umweltstraftaten-Weg unabhängig von der
         EUTR-Nachfolgelesart den sachlichen Anwendungsbereich (`.anhangRechtsakt .umweltschutz`);
       - Sind beide `some false` (weder vollendete Tat noch strafbarer Versuch/Teilnahme bzw. nicht
         gebundener Mitgliedstaat), hängt das Ergebnis objektiv allein von der
         EUTR-Nachfolgelesart oder `nationaleAusdehnungArt2Abs2` ab;
       - Ist keiner `some true`, aber mindestens einer `none` (Standard), liefert die
         Kleene-Disjunktion `.ja`, sobald der Nachfolgeweg bereits greift, sonst ehrlich `.offen`
         (streng informationsmonoton in beiden Parametern). -/
def hinweisgeberSachlichErfasstFuerEudr (lesart : LesartHinweisgeberEudrNachfolge)
    (rohstoff : RelevanterRohstoff) (nationaleAusdehnungArt2Abs2 : Option Bool)
    (vorrangLage : Hinweisgeber.VorrangUndAusschlussLageArt3 := Hinweisgeber.keineAusschluesseArt3)
    (umweltstraftatRL2024_1203Art3Abs2p : Option Bool := none)
    (versuchOderTeilnahmeRL2024_1203Art4 : Option Bool := none) :
    Ergebnis :=
  let sachbereich : Hinweisgeber.SachbereichArt2 :=
    match lesart with
    | .dynamischeErsetzungAlleRohstoffe => .anhangRechtsakt .umweltschutz
    | .dynamischeErsetzungNurHolzSektor =>
      if rohstoff == .holz then .anhangRechtsakt .umweltschutz else .nichtInArt2Abs1
    | .strengerWortlautOhneUmleitungsnorm => .nichtInArt2Abs1
  let nachfolgeErfasst :=
    Hinweisgeber.sachlichErfasstArt2 sachbereich nationaleAusdehnungArt2Abs2
  let strafbarRL2024_1203 : Ergebnis :=
    ergebnisOder
      (optionBoolZuErgebnis umweltstraftatRL2024_1203Art3Abs2p)
      (optionBoolZuErgebnis versuchOderTeilnahmeRL2024_1203Art4)
  let umweltstraftatWeg : Ergebnis :=
    match strafbarRL2024_1203 with
    | .ja =>
      Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .umweltschutz) nationaleAusdehnungArt2Abs2
    | .nein => .nein
    | .offen => .offen
  ergebnisUnd
    (ergebnisOder nachfolgeErfasst umweltstraftatWeg)
    (Hinweisgeber.anwendbarNachArt3 vorrangLage)

/-- Live-Brücke 1b: Kombiniertes Schutzprofil bei Meldung eines EUDR-Verstoßes — saubere Trennung
    zwischen drei rechtlich eigenständigen Ebenen:
    * `identitaetsschutzArt31Abs4Eudr` (**Art. 31 Abs. 4 EUDR**): Identitätsschutz für **jede**
      natürliche oder juristische Person, die begründete Bedenken vorlegt oder Untersuchungen
      durchführt — auch ohne beruflichen Kontext und ausdrücklich auch für juristische Personen,
      aber ohne den vollen Katalog gegen Repressalien und Beweislastumkehr des Kapitels VI
      RL (EU) 2019/1937.
    * `sachlichErfasstObjektivRL2019_1937` (**objektive ex-post Einordnung nach Art. 2–3
      RL (EU) 2019/1937** über `hinweisgeberSachlichErfasstFuerEudr`): prüft objektiv, ob der
      gemeldete Sachverhalt über die EUTR-Nachfolgelesart zu Anhang Teil I.E.6 Ziff. vi, über den
      eigenständigen Umweltstraftaten-Weg nach Anhang Teil I.E.1 i. V. m. Art. 26, **Art. 3 Abs. 2
      Buchst. p** (i. V. m. Abs. 1, 3, 4 und 8) **und Art. 4 Abs. 1–2 RL (EU) 2024/1203** (Versuch,
      Anstiftung, Beihilfe) oder über eine nationale Ausdehnung nach Art. 2 Abs. 2 in den
      sachlichen Anwendungsbereich fällt und nicht nach Art. 3 ausgeschlossen ist.
    * `vollerWhistleblowerSchutzRL2019_1937` (**ex-ante Schutzanspruch für primäre Hinweisgeber
      nach Art. 3, Art. 4 Abs. 1–3, Art. 5 Nr. 7 und Art. 6 Abs. 1 Buchst. a i. V. m. ErwG 32
      RL (EU) 2019/1937**): setzt fehlenden Vorrang bzw. Ausschluss
      (`Hinweisgeber.anwendbarNachArt3`), die Eigenschaft als **primärer Hinweisgeber** (natürliche
      Person nach Art. 5 Nr. 7 i. V. m. Art. 4 Abs. 1–3 über
      `Hinweisgeber.istPrimaererHinweisgeberArt4` und `Hinweisgeber.persoenlichErfasstArt4`) im
      beruflichen Kontext sowie einen qualifizierten Meldeweg samt hinreichender Gründe im
      Meldezeitpunkt (`Hinweisgeber.schutzAnspruchArt6Abs1`; ohne Meldung `.keineMeldung` stets
      `.nein`) voraus. Der Parameter `personenKategorieArt4` bezeichnet dabei ausschließlich die
      **Rolle der meldenden Person für die konkret geprüfte Meldung**: Die Ausgabe `.nein` für
      `.mittler`, `.verbundenerDritter` und `.verbundeneJuristischePerson` betrifft **nur** den Fall
      einer Person, die ausschließlich in dieser Art.-4-Abs.-4-Rolle für die geprüfte Meldung
      eingegeben wird (weil ihr gesetzlicher Schutz nach Kapitel VI gemäß **Art. 4 Abs. 4 Buchst.
      a–c** *„soweit einschlägig“* an eine geschützte Meldung eines *anderen*, primären
      Hinweisgebers anknüpft; `identitaetsschutzArt31Abs4Eudr` nach Art. 31 Abs. 4 EUDR bleibt auch
      für juristische Personen bestehen). Eine natürliche Person in einer **Doppelrolle** (z. B.
      eine Arbeitnehmerin, die bei einer fremden Meldung als Mittlerin unterstützt hat und nun eine
      **eigene qualifizierte Meldung** über Informationen aus ihrer Arbeitstätigkeit abgibt) fällt
      für ihre eigene Meldung unter ihre **primäre Rolle** (z. B. `.arbeitnehmerArt45AEUV`, Art. 4
      Abs. 1–3, Art. 5 Nr. 7, Art. 6 Abs. 1) und erhält dafür `.ja`. Gutgläubige Irrtümer eines
      primären Hinweisgebers im Meldezeitpunkt über das objektive Eingreifen des Anwendungsbereichs
      (`hinreichenderGrundAnwendungsbereich := some true`, z. B. wenn sich die gemeldete Menge
      nachträglich als unerheblich bzw. weder vollendet noch als Versuch/Teilnahme strafbar nach
      Art. 3 Abs. 2 Buchst. p und Art. 4 Abs. 1–2 RL (EU) 2024/1203 herausstellt) bleiben nach
      Art. 6 Abs. 1 Buchst. a und ErwG 32 geschützt (`.ja`). -/
structure MeldeSchutzProfilEudr where
  identitaetsschutzArt31Abs4Eudr : Ergebnis
  sachlichErfasstObjektivRL2019_1937 : Ergebnis
  vollerWhistleblowerSchutzRL2019_1937 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 1b (Auswertung): Ermittelt für eine EUDR-Meldung parallel
    1. den Identitätsschutz nach **Art. 31 Abs. 4 EUDR** (`identitaetsschutzArt31Abs4Eudr` — gilt
       für natürliche und juristische Personen gleichermaßen),
    2. die **objektive ex-post Einordnung** im sachlichen Anwendungsbereich nach **Art. 2–3
       RL (EU) 2019/1937** (`sachlichErfasstObjektivRL2019_1937` über
       `hinweisgeberSachlichErfasstFuerEudr` — unter Einbeziehung der EUTR-Nachfolgelesart `lesart`,
       einer nationalen Ausdehnung `nationaleAusdehnungArt2Abs2`, des eigenständigen
       Umweltstraftaten-Wegs nach Anhang Teil I.E.1 i. V. m. Art. 26, **Art. 3 Abs. 2 Buchst. p**
       (i. V. m. Abs. 1, 3, 4 und 8; `umweltstraftatRL2024_1203Art3Abs2p`) **und Art. 4 Abs. 1–2
       RL (EU) 2024/1203** (Versuch, Anstiftung, Beihilfe; `versuchOderTeilnahmeRL2024_1203Art4`)
       sowie des Art.-3-Vorrangs `vorrangLage`), und
    3. den davon entkoppelten **ex-ante Schutzanspruch für primäre Hinweisgeber** nach **Art. 3,
       Art. 4 Abs. 1–3, Art. 5 Nr. 7 und Art. 6 Abs. 1 Buchst. a i. V. m. ErwG 32
       RL (EU) 2019/1937** (`vollerWhistleblowerSchutzRL2019_1937`):
       Maßgeblich sind `Hinweisgeber.anwendbarNachArt3`, die auf **primäre** Hinweisgeber
       (`Hinweisgeber.istPrimaererHinweisgeberArt4`, d. h. natürliche Personen nach Art. 5 Nr. 7
       und Art. 4 Abs. 1–3) begrenzte persönliche Erfassung über
       `Hinweisgeber.persoenlichErfasstArt4` sowie `Hinweisgeber.schutzAnspruchArt6Abs1`.
       Der Parameter `personenKategorieArt4` bezeichnet dabei ausschließlich die **Rolle der
       meldenden Person für die konkret geprüfte Meldung**: Die Ausgabe
       `vollerWhistleblowerSchutzRL2019_1937 = .nein` für `.mittler`, `.verbundenerDritter` und
       `.verbundeneJuristischePerson` betrifft **nur** den Fall einer Person, die ausschließlich in
       dieser Art.-4-Abs.-4-Rolle für die geprüfte Meldung eingegeben wird (weil deren gesetzlicher
       Schutz nach Kapitel VI gemäß **Art. 4 Abs. 4 Buchst. a–c** *„soweit einschlägig“* an eine
       geschützte Meldung eines *anderen*, primären Hinweisgebers anknüpft;
       `identitaetsschutzArt31Abs4Eudr` für juristische Personen bleibt unberührt). Eine natürliche
       Person in einer **Doppelrolle** (z. B. eine Arbeitnehmerin, die bei einer fremden Meldung
       als Mittlerin unterstützt hat und nun eine **eigene qualifizierte Meldung** über
       Informationen aus ihrer Arbeitstätigkeit abgibt) ist für ihre eigene Meldung unter ihrer
       **primären Rolle** (z. B. `.arbeitnehmerArt45AEUV`, Art. 4 Abs. 1–3, Art. 5 Nr. 7,
       Art. 6 Abs. 1) zu prüfen und erhält dafür `.ja`.
       Gutgläubige Irrtümer primärer Hinweisgeber im Meldezeitpunkt über den Anwendungsbereich
       bleiben nach Art. 6 Abs. 1 Buchst. a und ErwG 32 geschützt, selbst wenn sich der gemeldete
       Sachverhalt nachträglich objektiv als geringfügig oder weder vollendet noch als
       Versuch/Teilnahme strafbar herausstellt (`umweltstraftatRL2024_1203Art3Abs2p := some false`,
       `versuchOderTeilnahmeRL2024_1203Art4 := some false`). -/
def pruefeMeldeSchutzEudr (lesart : LesartHinweisgeberEudrNachfolge)
    (rohstoff : RelevanterRohstoff) (begruendeteBedenkenOderUntersuchungArt31 : Bool)
    (personenKategorieArt4 : Hinweisgeber.PersonenKategorieArt4)
    (beruflicherKontextArt4 : Option Bool)
    (schutzLageArt6 : Hinweisgeber.SchutzLageArt6)
    (nationaleAusdehnungArt2Abs2 : Option Bool)
    (vorrangLage : Hinweisgeber.VorrangUndAusschlussLageArt3 := Hinweisgeber.keineAusschluesseArt3)
    (umweltstraftatRL2024_1203Art3Abs2p : Option Bool := none)
    (versuchOderTeilnahmeRL2024_1203Art4 : Option Bool := none) :
    MeldeSchutzProfilEudr where
  identitaetsschutzArt31Abs4Eudr := boolZuErgebnis begruendeteBedenkenOderUntersuchungArt31
  sachlichErfasstObjektivRL2019_1937 :=
    hinweisgeberSachlichErfasstFuerEudr lesart rohstoff nationaleAusdehnungArt2Abs2 vorrangLage
      umweltstraftatRL2024_1203Art3Abs2p versuchOderTeilnahmeRL2024_1203Art4
  vollerWhistleblowerSchutzRL2019_1937 :=
    let primaerPersoenlichErfasst : Ergebnis :=
      if Hinweisgeber.istPrimaererHinweisgeberArt4 personenKategorieArt4 then
        Hinweisgeber.persoenlichErfasstArt4 personenKategorieArt4 beruflicherKontextArt4
      else
        .nein
    ergebnisUnd
      (Hinweisgeber.anwendbarNachArt3 vorrangLage)
      (ergebnisUnd
        primaerPersoenlichErfasst
        (Hinweisgeber.schutzAnspruchArt6Abs1 schutzLageArt6))

/-! ## Brücke 2: EUDR Art. 26, 28 × ESPR Art. 13, 15 (Zoll-Schnittstelle EU CSW-CERTEX) -/

/-- Stichtag für ESPR EU CSW-CERTEX-Verknüpfung (Art. 15 Abs. 3 ESPR: 4 Jahre nach Inkrafttreten
    des DVO (EU) 2026/1778 nach Art. 13 Abs. 5 → `6. August 2030`, vgl. `EuLawLean.ESPR`). -/
def stichtagEsprCswCertex : DatumZahl := 20300806

/-- Live-Brücke 2a: Kumulative Zoll-Überlassungsprüfung für ein doppelt erfasstes Produkt
    (z. B. Holzmöbel `ex 9403`, das sowohl unter Anhang I EUDR als auch unter einen delegierten
    ESPR-Rechtsakt mit Digitalem Produktpass fällt).
    Ruft direkt `zollUeberlassungZulaessigArt26` (EUDR) **und** `ESPR.zollUeberlassungZulaessigArt15`
    auf! Beachte die strukturelle Ausfuhr-Asymmetrie: ESPR Art. 15 prüft nur die Überlassung zum
    zollrechtlich freien Verkehr (`.ueberlassungFreierVerkehr`), nicht die Ausfuhr (`.ausfuhr`)! -/
def doppelteZollFreigabeEudrEspr (verfahren : ZollVerfahrenEUDR) (rolle : AkteursRolle)
    (eudrCswAktiv : Bool) (eudrRefVorgelegt : Option Bool) (eudrUeberArt28Abs2 : Bool)
    (eudrStatus : ZollStatusArt26) (sonstigeZollFormalitaeten : Option Bool)
    (esprRegisterAktiv : Bool) (esprCswAktiv : Bool) (esprKennungUebermittelt : Bool)
    (esprKennungUndWarencodePassen : Option Bool) : Ergebnis :=
  let eudrErg :=
    zollUeberlassungZulaessigArt26 verfahren rolle eudrCswAktiv eudrRefVorgelegt
      eudrUeberArt28Abs2 eudrStatus sonstigeZollFormalitaeten
  match verfahren with
  | .ausfuhr =>
    -- ESPR Art. 15 regelt ausschließlich die Überlassung zum freien Verkehr, nicht die Ausfuhr.
    eudrErg
  | .ueberlassungFreierVerkehr =>
    let esprErg :=
      ESPR.zollUeberlassungZulaessigArt15 esprRegisterAktiv esprCswAktiv
        esprKennungUebermittelt esprKennungUndWarencodePassen
    ergebnisUnd eudrErg esprErg

/-- Live-Brücke 2b: Kumulative Rückverfolgbarkeits-Grundkonformität (EUDR Art. 9 Geolokalisierung
    UND ESPR Art. 9–11 Digitaler Produktpass) für ein doppelt reguliertes Holzprodukt. -/
def doppelteRueckverfolgbarkeitEudrEspr (geo : GeolokalisierungLage)
    (dpp : ESPR.DppKonformitaetsLage) : Ergebnis :=
  ergebnisUnd (geolokalisierungKonform geo) (ESPR.dppGrundkonform dpp)

/-! ## Brücke 3: EUDR Anhang I (i. d. F. `DelVO (EU) 2026/2102`) × PPWR (`VO (EU) 2025/40`) -/

/-- Konkrete Verpackungs-Fallkonstellation aus Holz oder Papier/Pappe (`ex 4415`, `ex 4416`,
    `ex 48`) an der Schnittstelle zwischen EUDR Anhang I und PPWR.
    Alle Rechts- und Sachverhaltsparameter der PPWR (Art. 5 Abs. 4 geschlossener Kreislauf,
    Art. 6 Stufen- und RaS-Geltungsbeginn und tatsächliches Recycling in großem Maßstab, Art. 29 Abs. 1
    Verwendung der Verpackung zur Beförderung) werden explizit als Parameter übergeben und nicht
    hartkodiert. -/
structure HolzPapierVerpackungLage where
  /-- Handelt es sich um eine reguläre Holz- bzw. Papierverpackung (`.regulaerImAnhangI`)? -/
  anhangI : AnhangIStatus
  /-- Besteht die Verpackung ausschließlich aus Wiedergewinnungsprodukten/Altpapier? -/
  altpapierOderLebenszyklusAbfall : Bool
  /-- Verwendungsmodus nach Anhang I i. d. F. `DelVO (EU) 2026/2102` (eigenständige leere
      Verpackung vs. Einweg mit Produkt vs. Mehrweg ab Erstverwendung mit Produkt). -/
  verpackung : VerpackungsVerwendung
  /-- Geschäftsvorgang nach EUDR (erstmaliges Inverkehrbringen, Bereitstellung oder Ausfuhr). -/
  geschaeftsvorgang : GeschaeftsvorgangEUDR := .erstmaligesInverkehrbringen
  /-- Erzeugungs- bzw. Einschlagdatum des zugrunde liegenden relevanten Rohstoffs (Holz bzw.
      Faserholz für Papier/Pappe) nach Art. 1 Abs. 2 EUDR und Kommissionsleitlinie `C/2026/3896`
      Abschnitt 3 S. 9 — nicht das spätere Herstellungsdatum der Verpackung. -/
  erzeugungsDatumRohstoff : DatumZahl
  stichtag : DatumZahl
  /-- Fällt die Holzverpackung (z. B. eigenständig in Verkehr gebrachte Holzpalette der
      Position `4415`) unter den Anhang der Holzhandels-VO (EU) Nr. 995/2010 (relevant für
      die Rückausnahme des Art. 37 Abs. 3 EUDR ab `31. Dezember 2029` bei vor dem `29. Juni 2023`
      geschlagenem Holz; `none` → ehrlich `.offen`, sobald nur die EUTR-Eigenschaft den
      Ausschlag gibt)? -/
  altHolzNachVO995_2010 : Option Bool := none
  /-- PPWR Art. 5 Abs. 4: Schwermetall-Gesamtkonzentration in mg/kg (`≤ 100`). -/
  schwermetallMgProKg : Nat
  /-- PPWR Art. 5 Abs. 4 i. V. m. Art. 70 Abs. 3: Geltend gemachte Ausnahme für geschlossene
      Kreisläufe (Beschlüsse 2001/171/EG und 2009/292/EG)? -/
  ppwrGeschlossenerKreislaufAusnahme : Bool := false
  /-- PPWR Art. 6 Abs. 3 & Abs. 11: DfR-Recyclinganteil in ganzen Prozent & etwaige Ausnahme
      (z. B. `.verkaufsverpackungBuchstG` für Verkaufsverpackungen aus leichtem Holz). -/
  dfrProzent : Nat
  ppwrArt6Ausnahme : PPWR.Art6Ausnahme
  /-- PPWR Art. 6 Abs. 10: Kalenderjahr des Inverkehrbringens einer anerkannten innovativen
      Verpackung (`none`, falls keine Innovationsausnahme). -/
  ppwrInnovativInverkehrbringenJahr : Option Nat := none
  /-- PPWR Art. 6 Abs. 3 UAbs. 2: Maßgeblicher Geltungsbeginn der Recycling-Leistungsstufen
      (`1. 1. 2030` oder 24 Monate nach delegiertem Rechtsakt; `none` → ehrlich `.offen`!). -/
  ppwrBeginnStufen : Option DatumZahl
  /-- PPWR Art. 6 Abs. 2 UAbs. 5: Maßgeblicher Geltungsbeginn des Recyclings in großem Maßstab
      (`1. 1. 2035` oder 5 Jahre nach Durchführungsrechtsakt; `none` → ehrlich `.offen`!). -/
  ppwrBeginnRaS : Option DatumZahl
  /-- PPWR Art. 6 Abs. 2 UAbs. 5: Tatsächliche Recyclingfähigkeit in großem Maßstab ab 2035
      erfüllt? (`none` → ehrlich `.offen`!). -/
  ppwrRasErfuelltAb2035 : Option Bool
  /-- PPWR Art. 29 Abs. 1: *Verwendet* der betreffende Wirtschaftsakteur die Transportverpackung
      tatsächlich zur Beförderung von Produkten (Adressaten-Voraussetzung des Art. 29 Abs. 1 —
      der isolierte Verkauf einer leeren Palette durch den Hersteller ist `some false`!)? -/
  ppwrVerwendetZurBefoerderungArt29Abs1 : Option Bool
  /-- PPWR Art. 29 Abs. 1 & Abs. 4: Jahresmasse in kg, Kleinstunternehmen-Status & Ausnahme
      (z. B. `.kistePappeOderKarton` für Pappkartons). -/
  ppwrJahresMasseKg : Nat
  ppwrKleinstunternehmen : Bool
  ppwrArt29Ausnahme : PPWR.Art29Abs4Ausnahme
deriving DecidableEq, Repr

/-- Kombiniertes Ergebnis der EUDR- und PPWR-Prüfung für eine Holz- bzw. Papierverpackung. -/
structure VerpackungDoppelPruefung where
  eudrErfasst : Ergebnis
  ppwrSchwermetallKonform : Ergebnis
  ppwrRecyclingZulaessig : Ergebnis
  ppwrTransportMehrwegPflicht : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 3: Prüft für eine Holz- bzw. Papierverpackung gleichzeitig die EUDR-Anwendbarkeit
    (`erzeugnisImAnwendungsbereich` nach `DelVO (EU) 2026/2102`) und die zentralen PPWR-Pflichten
    (`PPWR.schwermetallKonform`, `PPWR.recyclingfaehigZulaessig` und
    `PPWR.wiederverwendungsPflichtTransport` i. V. m. der Verwender-Voraussetzung des Art. 29 Abs. 1). -/
def pruefeHolzPapierVerpackungEudrPpwr (v : HolzPapierVerpackungLage) :
    VerpackungDoppelPruefung where
  eudrErfasst :=
    let pruefeMitAltHolz (istAltHolz : Bool) : Ergebnis :=
      erzeugnisImAnwendungsbereich
        { rohstoff := .holz, anhangI := v.anhangI,
          enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
          musterOderPruefungAnm5 := false,
          ausschliesslichLebenszyklusAbfall := v.altpapierOderLebenszyklusAbfall,
          nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
          verpackung := v.verpackung, geschaeftsvorgang := v.geschaeftsvorgang,
          erzeugungsDatumRohstoff := v.erzeugungsDatumRohstoff, handelsDatum := v.stichtag,
          altHolzNachVO995_2010 := istAltHolz }
    match v.altHolzNachVO995_2010 with
    | some b => pruefeMitAltHolz b
    | none =>
      let rFalse := pruefeMitAltHolz false
      let rTrue := pruefeMitAltHolz true
      if rFalse == rTrue then rFalse else .offen
  ppwrSchwermetallKonform :=
    PPWR.schwermetallKonform v.stichtag v.schwermetallMgProKg v.ppwrGeschlossenerKreislaufAusnahme
  ppwrRecyclingZulaessig :=
    PPWR.recyclingfaehigZulaessig v.stichtag v.dfrProzent v.ppwrArt6Ausnahme
      v.ppwrInnovativInverkehrbringenJahr v.ppwrBeginnStufen v.ppwrBeginnRaS v.ppwrRasErfuelltAb2035
  ppwrTransportMehrwegPflicht :=
    ergebnisUnd
      (optionBoolZuErgebnis v.ppwrVerwendetZurBefoerderungArt29Abs1)
      (PPWR.wiederverwendungsPflichtTransport v.stichtag v.ppwrJahresMasseKg
        v.ppwrKleinstunternehmen v.ppwrArt29Ausnahme)

/-! ## Brücke 4: EUDR Art. 31–32 × Verbandsklagen-RL (RL (EU) 2020/1828) -/

/-- Textgeprüfter Befund gegen `02020L1828-20260802`: Die EUDR (`VO (EU) 2023/1115`) ist **nicht**
    in Anhang I der Verbandsklagen-RL aufgeführt (`false`). -/
def eudrInAnhangIVerbandsklagen : Bool := false

/-- Kombiniertes Rechtsschutz-Profil bei einem EUDR-Verstoß mit oder ohne begleitende irreführende
    „entwaldungsfrei“-Werbung (Greenwashing nach UGP-RL 2005/29/EG, Anhang I Nr. `(14)`). -/
structure RechtsschutzProfilEudrVerbandsklagen where
  /-- Behördenbezogener Zugang zu Verwaltungs- oder Gerichtsverfahren nach Art. 32 EUDR. -/
  eudrZugangZurJustizArt32 : Ergebnis
  /-- Unmittelbare unionsrechtliche Verbandsklage wegen EUDR-Verstoß nach Art. 2 Abs. 1 RL
      (EU) 2020/1828 (stets `.nein`, da EUDR nicht in Anhang I!). -/
  direkteVerbandsklageWegenEudr : Ergebnis
  /-- Mittelbare unionsrechtliche Verbandsklage über UGP-RL (Anhang I Nr. `(14)`), sofern zugleich
      eine irreführende „entwaldungsfrei“-Werbeaussage gegenüber Verbrauchern vorliegt. -/
  mittelbareVerbandsklageUeberUGP : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 4: Vergleicht den behördenbezogenen EUDR-Rechtsschutz (`zugangZurJustizArt32`)
    direkt mit `Verbandsklagen.anwendungsbereichEroeffnetArt2` und
    `Verbandsklagen.vonAnhangIErfasst` (für UGP Nr. `(14)`). -/
def pruefeRechtsschutzEudrVerbandsklagen (stichtag : DatumZahl)
    (ausreichendesInteresseArt32 : Option Bool) (vorverfahrenErforderlich : Option Bool)
    (vorverfahrenAusgeschoepft : Bool) (verstossDurchUnternehmer : Option Bool)
    (kollektivinteressenVerbraucher : Option Bool) (irrefuehrendeUmweltaussageUGP : Bool) :
    RechtsschutzProfilEudrVerbandsklagen where
  eudrZugangZurJustizArt32 :=
    zugangZurJustizArt32 ausreichendesInteresseArt32 vorverfahrenErforderlich
      vorverfahrenAusgeschoepft
  direkteVerbandsklageWegenEudr :=
    Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := verstossDurchUnternehmer,
        normInAnhangI := eudrInAnhangIVerbandsklagen,
        kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucher,
        zeitstatus := .fortdauernd,
        nationaleAusdehnungErwG18 := false }
  mittelbareVerbandsklageUeberUGP :=
    if !irrefuehrendeUmweltaussageUGP then .nein
    else
      Verbandsklagen.anwendungsbereichEroeffnetArt2
        { verstossDurchUnternehmer := verstossDurchUnternehmer,
          normInAnhangI := Verbandsklagen.vonAnhangIErfasst stichtag .ugp_2005_29,
          kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucher,
          zeitstatus := .fortdauernd,
          nationaleAusdehnungErwG18 := false }

/-! ## Brücke 5: EUDR Geolokalisierung/Lieferkette × Geschäftsgeheimnis-RL (RL (EU) 2016/943) -/

/-- Konkreter Datenfluss von Geolokalisierungs- oder Lieferkettendaten im Rahmen der EUDR. -/
inductive EudrDatenflussArt where
  /-- Art. 4 Abs. 2, Art. 9 Abs. 1–2, Art. 27 Abs. 3, Art. 33: Gesetzlich vorgeschriebene
      Übermittlung an zuständige Behörden, Zollbehörden oder Informationssystem. -/
  | behoerdenVorlageArt4Und9
  /-- Art. 4 Abs. 7 & Art. 5 Abs. 3 Buchst. a (i. d. F. `VO (EU) 2025/2650`): Gesetzlich
      vorgeschriebene Mitteilung der Referenz- bzw. Identifikationsnummer vom Marktteilnehmer an den
      ersten nachgelagerten Akteur/Händler. -/
  | referenzWeitergabeErsteStufeArt4Abs7
  /-- Art. 5 Abs. 3 Buchst. a (nach `VO (EU) 2025/2650`): Weitergabe vertraulicher
      Vorlieferanten- bzw. Geolokalisierungsdaten über den gesetzlichen Mindestumfang hinaus (z. B.
      zweckwidrige kommerzielle Auswertung durch nachgelagerten Abnehmer entgegen NDA). -/
  | zweckwidrigeKommerzielleNutzungLieferkette
  /-- Art. 31 EUDR: Übermittlung vertraulicher Lieferkettendaten im Rahmen begründeter Bedenken
      an zuständige Behörden zur Aufdeckung eines EUDR-Verstoßes. -/
  | meldungBegruendeteBedenkenArt31
deriving DecidableEq, Repr

/-- Voraussetzungen des Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937 für die unionsrechtlich erlaubte
    Offenlegung eines Geschäftsgeheimnisses (über Art. 3 Abs. 2 RL (EU) 2016/943, motivunabhängig
    auch ohne gesonderte Gemeinwohlabsicht nach Art. 5 Buchst. b RL 2016/943!). -/
structure Art21Abs7SchutzLageEudr where
  /-- Ergebnis der Schutzprüfung nach RL (EU) 2019/1937 (z. B. aus
      `(pruefeMeldeSchutzEudr ...).vollerWhistleblowerSchutzRL2019_1937`). -/
  schutzVoraussetzungenRL2019_1937 : Ergebnis
  /-- Art. 21 Abs. 7: Hinreichender Grund zur Annahme, dass die Offenlegung des
      Geschäftsgeheimnisses erforderlich war, um den EUDR-Verstoß aufzudecken. -/
  hinreichenderGrundZurAnnahmeErforderlichkeit : Option Bool
  /-- Keine Ausschluss- oder Vorrangsperre nach Art. 3 Abs. 2–3 RL (EU) 2019/1937. -/
  keineArt3Abs2Abs3Sperre : Ergebnis := .ja
deriving DecidableEq, Repr

/-- Standardlage außerhalb des Schutzes der Hinweisgeber-RL (EU) 2019/1937 (z. B. unbeteiligter
    Dritter ohne beruflichen Kontext). -/
def ausserhalbHinweisgeberSchutzArt21Abs7 : Art21Abs7SchutzLageEudr where
  schutzVoraussetzungenRL2019_1937 := .nein
  hinreichenderGrundZurAnnahmeErforderlichkeit := some false
  keineArt3Abs2Abs3Sperre := .ja

/-- Live-Brücke 5a: Prüft anhand von `Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3`,
    `Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach` und
    `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7`, ob ein Geschäftsgeheimnis-Inhaber gegen
    den jeweiligen EUDR-Datenfluss einen Abhilfeanspruch nach RL (EU) 2016/943 hat.
    * Bei `behoerdenVorlageArt4Und9` und `referenzWeitergabeErsteStufeArt4Abs7` ist die
      Offenlegung unmittelbar durch Unionsrecht vorgeschrieben (`gesetzlichErlaubtArt3Abs2 := some true`
      → Art. 3 Abs. 2 RL 2016/943 rechtmäßig → kein Abhilfeanspruch: `.nein`).
    * Bei `zweckwidrigeKommerzielleNutzungLieferkette` fehlt eine unionsrechtliche Erlaubnis
      (`gesetzlichErlaubtArt3Abs2 := some false`), sodass eine NDA-Verletzung einen
      Geschäftsgeheimnis-Schutzanspruch auslösen kann!
    * Bei `meldungBegruendeteBedenkenArt31` greifen **zwei** Schutzschienen:
      1. **Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937 → Art. 3 Abs. 2 RL (EU) 2016/943:** Erfüllt
         die meldende Person die Schutzvoraussetzungen der Hinweisgeber-RL **und** hatte sie
         hinreichenden Grund zur Annahme der Erforderlichkeit, ist die Offenlegung kraft
         Unionsrechts rechtmäßig (`.nein` — selbst *ohne* Nachweis der Gemeinwohlabsicht nach
         Art. 5 Buchst. b RL 2016/943!).
      2. **Art. 5 Buchst. b RL (EU) 2016/943 (Auffangschranke außerhalb von Art. 21 Abs. 7):**
         Aufdeckung einer illegalen Tätigkeit in Schutzabsicht für das allgemeine öffentliche
         Interesse → Antragsablehnung (`.nein`), bei fehlender Gemeinwohlabsicht außerhalb von
         Art. 21 Abs. 7 hingegen `.ja`, bei ungeklärter Absicht `.offen`. -/
def geschaeftsgeheimnisAnspruchGegenEudrDatenfluss
    (geheimnis : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien)
    (fluss : EudrDatenflussArt)
    (verstossGegenNdaOderNutzungsbeschraenkung : Option Bool)
    (rechtswidrigerEudrVerstoss : Option Bool)
    (absichtOeffentlichesInteresse : Option Bool)
    (art21Abs7 : Art21Abs7SchutzLageEudr := ausserhalbHinweisgeberSchutzArt21Abs7) : Ergebnis :=
  match fluss with
  | .behoerdenVorlageArt4Und9 | .referenzWeitergabeErsteStufeArt4Abs7 =>
    let rechtswidrig :=
      Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
        { zustimmungInhaber := false,
          gesetzlichErlaubtArt3Abs2 := some true,
          rechtswidrigErworben := .nein,
          verstossGeheimhaltungspflicht := verstossGegenNdaOderNutzungsbeschraenkung,
          verstossNutzungsbeschraenkung := verstossGegenNdaOderNutzungsbeschraenkung }
    Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach geheimnis rechtswidrig
      { meinungsUndMedienfreiheit := some false,
        whistleblowingFehlverhaltenOderIllegal := some false,
        whistleblowingAbsichtOeffentlichesInteresse := some false,
        arbeitnehmerAnVertreterRechtmaessig := some false,
        arbeitnehmerOffenlegungErforderlich := some false,
        anerkanntesLegitimesInteresse := some false }
  | .zweckwidrigeKommerzielleNutzungLieferkette =>
    let rechtswidrig :=
      Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
        { zustimmungInhaber := false,
          gesetzlichErlaubtArt3Abs2 := some false,
          rechtswidrigErworben := .nein,
          verstossGeheimhaltungspflicht := verstossGegenNdaOderNutzungsbeschraenkung,
          verstossNutzungsbeschraenkung := verstossGegenNdaOderNutzungsbeschraenkung }
    Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach geheimnis rechtswidrig
      { meinungsUndMedienfreiheit := some false,
        whistleblowingFehlverhaltenOderIllegal := some false,
        whistleblowingAbsichtOeffentlichesInteresse := some false,
        arbeitnehmerAnVertreterRechtmaessig := some false,
        arbeitnehmerOffenlegungErforderlich := some false,
        anerkanntesLegitimesInteresse := some false }
  | .meldungBegruendeteBedenkenArt31 =>
    let art21Abs7Erg :=
      Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
        { schutzVoraussetzungenErfuellt := art21Abs7.schutzVoraussetzungenRL2019_1937,
          keineArt3Abs2Abs3Sperre := art21Abs7.keineArt3Abs2Abs3Sperre,
          hinreichenderGrundNotwendigkeit := art21Abs7.hinreichenderGrundZurAnnahmeErforderlichkeit }
    let erlaubtArt3Abs2 : Option Bool :=
      match art21Abs7Erg with
      | .ja => some true
      | .nein => some false
      | .offen => none
    let rechtswidrig :=
      Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
        { zustimmungInhaber := false,
          gesetzlichErlaubtArt3Abs2 := erlaubtArt3Abs2,
          rechtswidrigErworben := .nein,
          verstossGeheimhaltungspflicht := verstossGegenNdaOderNutzungsbeschraenkung,
          verstossNutzungsbeschraenkung := some false }
    Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach geheimnis rechtswidrig
      { meinungsUndMedienfreiheit := some false,
        whistleblowingFehlverhaltenOderIllegal := rechtswidrigerEudrVerstoss,
        whistleblowingAbsichtOeffentlichesInteresse := absichtOeffentlichesInteresse,
        arbeitnehmerAnVertreterRechtmaessig := some false,
        arbeitnehmerOffenlegungErforderlich := some false,
        anerkanntesLegitimesInteresse := some false }

/-- Live-Brücke 5b: Verlangt die öffentliche Berichtspflicht nach Art. 12 Abs. 4 EUDR oder der
    Open-Data-Zugang nach Art. 33 Abs. 5 EUDR die Veröffentlichung von Grundstücks-Geolokalisierungen
    (Art. 9 Abs. 1 Buchst. d) oder Lieferantennamen (Art. 9 Abs. 1 Buchst. e–f)?
    Nein (`false`): Art. 12 Abs. 4 Buchst. a beschränkt sich auf eine Übersicht der Buchst. a–c,
    und Art. 33 Abs. 5 gewährt ausschließlich Zugang zu *anonymisierten* Datensätzen. -/
def oeffentlicheEudrBerichteLegenGeolokalisierungOderLieferantenOffen : Bool := false

/-! ## Beweise über alle fünf Live-Cross-Act-Brücken und die Gesamt-Stichtagschronologie -/

/-- **Brücke 1 (EUDR × Hinweisgeber-RL inkl. Art. 6 Meldeweg und Trennung objektiver Erfassung vs. Schutzanspruch):**
    1. Für einen Kaffee-Verstoß divergieren die drei Lesarten in der objektiven Erfassung
       (`hinweisgeberSachlichErfasstFuerEudr`) scharf.
    2. Ein NGO-Dritter (`.unbeteiligterDritter`) erhält über Art. 31 Abs. 4 EUDR Identitätsschutz
       (`.ja`), nicht aber vollen RL-2019/1937-Schutz (`.nein`), selbst bei objektiver Erfassung
       (`sachlichErfasstObjektivRL2019_1937 := .ja`).
    3. Ohne qualifizierte Meldung (`meldeweg := .keineMeldung`) ergibt auch für einen Arbeitnehmer
       trotz objektiver Erfassung sowie positiver Art.-4- und Art.-6-Überzeugungen
       `vollerWhistleblowerSchutzRL2019_1937 = .nein`; erst bei qualifiziertem Meldeweg (z. B.
       `.externArt10`) greift voller Schutz (`.ja`). -/
theorem bruecke1_hinweisgeber_lesarten_meldeweg_und_ngo_kontrast :
    let art6Extern : Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true,
        hinreichenderGrundAnwendungsbereich := some true,
        meldeweg := .externArt10,
        wegVoraussetzungenErfuellt := .ja }
    let art6Keine : Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true,
        hinreichenderGrundAnwendungsbereich := some true,
        meldeweg := .keineMeldung,
        wegVoraussetzungenErfuellt := .ja }
    hinweisgeberSachlichErfasstFuerEudr .dynamischeErsetzungAlleRohstoffe .kaffee none = .ja ∧
    hinweisgeberSachlichErfasstFuerEudr .dynamischeErsetzungNurHolzSektor .holz none = .ja ∧
    hinweisgeberSachlichErfasstFuerEudr .dynamischeErsetzungNurHolzSektor .kaffee none = .offen ∧
    hinweisgeberSachlichErfasstFuerEudr .strengerWortlautOhneUmleitungsnorm .holz none = .offen ∧
    pruefeMeldeSchutzEudr .dynamischeErsetzungAlleRohstoffe .holz true
      .unbeteiligterDritter (some false) art6Extern none =
      { identitaetsschutzArt31Abs4Eudr := .ja,
        sachlichErfasstObjektivRL2019_1937 := .ja,
        vollerWhistleblowerSchutzRL2019_1937 := .nein } ∧
    pruefeMeldeSchutzEudr .dynamischeErsetzungAlleRohstoffe .kaffee false
      .arbeitnehmerArt45AEUV (some true) art6Keine none =
      { identitaetsschutzArt31Abs4Eudr := .nein,
        sachlichErfasstObjektivRL2019_1937 := .ja,
        vollerWhistleblowerSchutzRL2019_1937 := .nein } ∧
    pruefeMeldeSchutzEudr .dynamischeErsetzungAlleRohstoffe .kaffee true
      .arbeitnehmerArt45AEUV (some true) art6Extern none =
      { identitaetsschutzArt31Abs4Eudr := .ja,
        sachlichErfasstObjektivRL2019_1937 := .ja,
        vollerWhistleblowerSchutzRL2019_1937 := .ja } :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Brücke 1 (Umweltstraftaten-Weg nach Anhang Teil I.E.1 RL (EU) 2019/1937 i. V. m. Art. 26,
    Art. 3 Abs. 2 Buchst. p und Art. 4 Abs. 1–2 RL (EU) 2024/1203 sowie Trennung objektiver
    Erfassung vs. ex-ante Schutzanspruch nach Art. 3, Art. 6 Abs. 1 Buchst. a & ErwG 32
    RL (EU) 2019/1937):**
    Für einen Kaffee-Verstoß (`.kaffee`, `nationaleAusdehnungArt2Abs2 := some false`) über alle
    drei EUTR-Nachfolgelesarten `[.dynamischeErsetzungAlleRohstoffe, .dynamischeErsetzungNurHolzSektor,
    .strengerWortlautOhneUmleitungsnorm]`:
    1. **Vollendete Tat** `(some true, some false)` → `.sachlichErfasstObjektivRL2019_1937 = [.ja, .ja, .ja]`.
    2. **Strafbarer Versuch / Teilnahme ohne vollendete Tat** `(some false, some true)` →
       `.sachlichErfasstObjektivRL2019_1937 = [.ja, .ja, .ja]`.
    3. **Weder vollendete Tat noch Versuch/Teilnahme** `(some false, some false)` →
       `.sachlichErfasstObjektivRL2019_1937 = [.ja, .nein, .nein]`, bei begründetem Irrtum
       (`hinreichenderGrundAnwendungsbereich := some true`) nach Art. 6 Abs. 1 Buchst. a & ErwG 32
       aber `.vollerWhistleblowerSchutzRL2019_1937 = [.ja, .ja, .ja]`.
    4. **Keine vollendete Tat, Versuch/Teilnahme offen** `(some false, none)` →
       `.sachlichErfasstObjektivRL2019_1937 = [.ja, .offen, .offen]`.
    5. **Beide offen** `(none, none)` → `.sachlichErfasstObjektivRL2019_1937 = [.ja, .offen, .offen]`.
    6. **Fehlender hinreichender Anwendungsbereichsgrund** (`hinreichenderGrundAnwendungsbereich :=
       some false`) → `.vollerWhistleblowerSchutzRL2019_1937 = [.nein, .nein, .nein]`.
    7. **Ausschluss/Vorrang nach Art. 3 RL (EU) 2019/1937** (`verteidigungsvergabeOhneUnionsrecht :=
       some true`) → sperrt sowohl `.sachlichErfasstObjektivRL2019_1937` als auch
       `.vollerWhistleblowerSchutzRL2019_1937` auf `[.nein, .nein, .nein]`. -/
theorem bruecke1_hinweisgeber_umweltstraftat_rl2024_1203 :
    let art6Extern : Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true,
        hinreichenderGrundAnwendungsbereich := some true,
        meldeweg := .externArt10,
        wegVoraussetzungenErfuellt := .ja }
    let art6OhneGrundAnwendungsbereich : Hinweisgeber.SchutzLageArt6 :=
      { art6Extern with hinreichenderGrundAnwendungsbereich := some false }
    let art3Ausschluss : Hinweisgeber.VorrangUndAusschlussLageArt3 :=
      { Hinweisgeber.keineAusschluesseArt3 with
          verteidigungsvergabeOhneUnionsrecht := some true }
    let alleLesarten : List LesartHinweisgeberEudrNachfolge :=
      [ .dynamischeErsetzungAlleRohstoffe,
        .dynamischeErsetzungNurHolzSektor,
        .strengerWortlautOhneUmleitungsnorm ]
    let profil (art6 : Hinweisgeber.SchutzLageArt6)
        (vorrang : Hinweisgeber.VorrangUndAusschlussLageArt3)
        (straftat : Option Bool) (versuchTeilnahme : Option Bool) :=
      alleLesarten.map fun l =>
        pruefeMeldeSchutzEudr l .kaffee true .arbeitnehmerArt45AEUV (some true)
          art6 (some false) vorrang straftat versuchTeilnahme
    (profil art6Extern Hinweisgeber.keineAusschluesseArt3 (some true) (some false)).map
      (·.sachlichErfasstObjektivRL2019_1937) = [.ja, .ja, .ja] ∧
    (profil art6Extern Hinweisgeber.keineAusschluesseArt3 (some false) (some true)).map
      (·.sachlichErfasstObjektivRL2019_1937) = [.ja, .ja, .ja] ∧
    (profil art6Extern Hinweisgeber.keineAusschluesseArt3 (some false) (some false)).map
      (·.sachlichErfasstObjektivRL2019_1937) = [.ja, .nein, .nein] ∧
    (profil art6Extern Hinweisgeber.keineAusschluesseArt3 (some false) (some false)).map
      (·.vollerWhistleblowerSchutzRL2019_1937) = [.ja, .ja, .ja] ∧
    (profil art6Extern Hinweisgeber.keineAusschluesseArt3 (some false) none).map
      (·.sachlichErfasstObjektivRL2019_1937) = [.ja, .offen, .offen] ∧
    (profil art6Extern Hinweisgeber.keineAusschluesseArt3 none none).map
      (·.sachlichErfasstObjektivRL2019_1937) = [.ja, .offen, .offen] ∧
    (profil art6OhneGrundAnwendungsbereich Hinweisgeber.keineAusschluesseArt3 (some true) (some false)).map
      (·.vollerWhistleblowerSchutzRL2019_1937) = [.nein, .nein, .nein] ∧
    (profil art6Extern art3Ausschluss (some true) (some false)).map
      (·.sachlichErfasstObjektivRL2019_1937) = [.nein, .nein, .nein] ∧
    (profil art6Extern art3Ausschluss (some true) (some false)).map
      (·.vollerWhistleblowerSchutzRL2019_1937) = [.nein, .nein, .nein] := by
  decide

/-- **Brücke 1 (Rollenabgrenzung Art. 5 Nr. 7 & Art. 4 Abs. 1–3 vs. Art. 4 Abs. 4 RL (EU) 2019/1937
    und Doppelrollen):**
    Der Parameter `personenKategorieArt4` bezeichnet ausschließlich die **Rolle der meldenden
    Person für die konkret geprüfte Meldung**:
    1. Wird eine Person **ausschließlich in einer Art.-4-Abs.-4-Rolle** (`[.mittler,
       .verbundenerDritter, .verbundeneJuristischePerson]`) für die geprüfte Meldung eingegeben,
       ergibt `vollerWhistleblowerSchutzRL2019_1937` jeweils `.nein`, weil der gesetzliche Schutz
       nach Kapitel VI gemäß Art. 4 Abs. 4 *„soweit einschlägig“* an eine geschützte Meldung eines
       *anderen*, primären Hinweisgebers anknüpft (und Art. 5 Nr. 7 Hinweisgeber auf natürliche
       Personen begrenzt); für `.verbundeneJuristischePerson` bleibt `identitaetsschutzArt31Abs4Eudr
       = .ja` nach Art. 31 Abs. 4 EUDR unberührt.
    2. **Doppelrolle einer natürlichen Person:** Unterstützt etwa eine Arbeitnehmerin bei einer
       fremden Meldung als `.mittler` (→ hierfür kein primärer Eigenmeldungs-Schutz: `.nein`) und
       gibt sodann eine **eigene qualifizierte Meldung** über Informationen aus ihrer
       Arbeitstätigkeit ab, fällt sie für ihre eigene Meldung unter ihre **primäre Rolle**
       (`.arbeitnehmerArt45AEUV`, Art. 4 Abs. 1–3, Art. 5 Nr. 7, Art. 6 Abs. 1) und erhält `.ja`.
    3. Alle 7 primären Personenkategorien nach Art. 4 Abs. 1–3
       (`Hinweisgeber.PersonenKategorieArt4.alle.filter Hinweisgeber.istPrimaererHinweisgeberArt4`)
       erhalten bei ansonsten erfüllten Voraussetzungen `vollerWhistleblowerSchutzRL2019_1937 = .ja`. -/
theorem bruecke1_hinweisgeber_art4_abs4_keine_primaere_eigenmeldung :
    let art6Extern : Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true,
        hinreichenderGrundAnwendungsbereich := some true,
        meldeweg := .externArt10,
        wegVoraussetzungenErfuellt := .ja }
    let mittelbare : List Hinweisgeber.PersonenKategorieArt4 :=
      [.mittler, .verbundenerDritter, .verbundeneJuristischePerson]
    let doppelrolle : List Hinweisgeber.PersonenKategorieArt4 :=
      [.mittler, .arbeitnehmerArt45AEUV]
    let primaere : List Hinweisgeber.PersonenKategorieArt4 :=
      Hinweisgeber.PersonenKategorieArt4.alle.filter Hinweisgeber.istPrimaererHinweisgeberArt4
    let profil (kat : Hinweisgeber.PersonenKategorieArt4) : MeldeSchutzProfilEudr :=
      pruefeMeldeSchutzEudr .dynamischeErsetzungAlleRohstoffe .holz true kat (some true)
        art6Extern none
    (mittelbare.map fun k => (profil k).vollerWhistleblowerSchutzRL2019_1937) =
      [.nein, .nein, .nein] ∧
    (doppelrolle.map fun k => (profil k).vollerWhistleblowerSchutzRL2019_1937) =
      [.nein, .ja] ∧
    (profil .verbundeneJuristischePerson).identitaetsschutzArt31Abs4Eudr = .ja ∧
    primaere.length = 7 ∧
    (primaere.map fun k => (profil k).vollerWhistleblowerSchutzRL2019_1937) =
      List.replicate 7 .ja := by
  decide

/-- **Kleene-Monotonie von `hinweisgeberSachlichErfasstFuerEudr`
    (`umweltstraftatRL2024_1203Art3Abs2p`: `none → some b`):**
    Die Klärung der vollendeten Umweltstraftat nach Anhang Teil I.E.1 RL (EU) 2019/1937 i. V. m.
    Art. 26 und Art. 3 Abs. 2 Buchst. p RL (EU) 2024/1203 kippt bei beliebigem
    `versuchOderTeilnahmeRL2024_1203Art4` ein bei `none` bereits feststehendes `.ja` oder `.nein`
    niemals um. -/
theorem hinweisgeberSachlichErfasstFuerEudr_monoton_umweltstraftat
    (lesart : LesartHinweisgeberEudrNachfolge) (rohstoff : RelevanterRohstoff)
    (nationaleAusdehnungArt2Abs2 : Option Bool)
    (vorrangLage : Hinweisgeber.VorrangUndAusschlussLageArt3)
    (versuchOderTeilnahmeRL2024_1203Art4 : Option Bool) (b : Bool) :
    ergebnisInfoLe
      (hinweisgeberSachlichErfasstFuerEudr lesart rohstoff nationaleAusdehnungArt2Abs2 vorrangLage
        none versuchOderTeilnahmeRL2024_1203Art4)
      (hinweisgeberSachlichErfasstFuerEudr lesart rohstoff nationaleAusdehnungArt2Abs2 vorrangLage
        (some b) versuchOderTeilnahmeRL2024_1203Art4) := by
  simp only [hinweisgeberSachlichErfasstFuerEudr]
  apply ergebnisUnd_monoton _ (Or.inr rfl)
  apply ergebnisOder_monoton (Or.inr rfl)
  cases versuchOderTeilnahmeRL2024_1203Art4 with
  | none =>
    cases b <;> simp [optionBoolZuErgebnis, ergebnisOder, ergebnisInfoLe]
  | some v =>
    cases v <;> cases b <;> simp [optionBoolZuErgebnis, ergebnisOder, ergebnisInfoLe]

/-- **Kleene-Monotonie von `hinweisgeberSachlichErfasstFuerEudr`
    (`versuchOderTeilnahmeRL2024_1203Art4`: `none → some b`):**
    Die Klärung von Versuch, Anstiftung oder Beihilfe nach Anhang Teil I.E.1 RL (EU) 2019/1937
    i. V. m. Art. 26 und Art. 4 Abs. 1–2 RL (EU) 2024/1203 kippt bei beliebigem
    `umweltstraftatRL2024_1203Art3Abs2p` ein bei `none` bereits feststehendes `.ja` oder `.nein`
    niemals um. -/
theorem hinweisgeberSachlichErfasstFuerEudr_monoton_versuchOderTeilnahme
    (lesart : LesartHinweisgeberEudrNachfolge) (rohstoff : RelevanterRohstoff)
    (nationaleAusdehnungArt2Abs2 : Option Bool)
    (vorrangLage : Hinweisgeber.VorrangUndAusschlussLageArt3)
    (umweltstraftatRL2024_1203Art3Abs2p : Option Bool) (b : Bool) :
    ergebnisInfoLe
      (hinweisgeberSachlichErfasstFuerEudr lesart rohstoff nationaleAusdehnungArt2Abs2 vorrangLage
        umweltstraftatRL2024_1203Art3Abs2p none)
      (hinweisgeberSachlichErfasstFuerEudr lesart rohstoff nationaleAusdehnungArt2Abs2 vorrangLage
        umweltstraftatRL2024_1203Art3Abs2p (some b)) := by
  simp only [hinweisgeberSachlichErfasstFuerEudr]
  apply ergebnisUnd_monoton _ (Or.inr rfl)
  apply ergebnisOder_monoton (Or.inr rfl)
  cases umweltstraftatRL2024_1203Art3Abs2p with
  | none =>
    cases b <;> simp [optionBoolZuErgebnis, ergebnisOder, ergebnisInfoLe]
  | some u =>
    cases u <;> cases b <;> simp [optionBoolZuErgebnis, ergebnisOder, ergebnisInfoLe]

/-- **Brücke 2 (EUDR × ESPR CSW-CERTEX):**
    1. Bei Einfuhr eines doppelt regulierten Holzmöbels (`ex 9403`) mit aktiven Schnittstellen
       sperrt eine fehlende ESPR-Registrierungskennung die Freigabe selbst bei einwandfreier
       EUDR-Sorgfaltserklärung (`.nein`); erst wenn beide stimmen, gilt `.ja`.
    2. Bei **Ausfuhr** gilt ESPR Art. 15 nicht, sodass ein nachgelagerter Marktteilnehmer nach
       EUDR Art. 26 Abs. 4 Satz 3 ohne Referenznummer ausführen darf (`.ja`), selbst wenn keine
       ESPR-Kennung übermittelt wurde.
    3. Bei unbekanntem EUDR-Zollstatus (`.unbekannt`) bleibt die doppelte Einfuhrfreigabe ehrlich
       `.offen` (nicht-tautologische Funktionsprüfung beider Pakete). -/
theorem bruecke2_espr_csw_certex_doppelpruefung_und_asymmetrie :
    doppelteZollFreigabeEudrEspr .ueberlassungFreierVerkehr .marktteilnehmer true (some true) false
      .keinKontrollbedarf (some true) true true false (some true) = .nein ∧
    doppelteZollFreigabeEudrEspr .ueberlassungFreierVerkehr .marktteilnehmer true (some true) false
      .keinKontrollbedarf (some true) true true true (some true) = .ja ∧
    doppelteZollFreigabeEudrEspr .ausfuhr .nachgelagerterMarktteilnehmer true (some false) false
      .keinKontrollbedarf (some true) true true false none = .ja ∧
    doppelteZollFreigabeEudrEspr .ueberlassungFreierVerkehr .marktteilnehmer true (some true) false
      .unbekannt (some true) true true true (some true) = .offen :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Brücke 3 (EUDR × PPWR nach `DelVO (EU) 2026/2102`, ohne hartkodierte Annahmen):**
    1. Eine eigenständig verkaufte leere Holzpalette (`ex 4415`, `ppwrVerwendetZurBefoerderungArt29Abs1
       := some false`) fällt in die **EUDR** (`.ja`), löst beim Verkäufer aber *keine* Art.-29-Abs.-1-
       Verwender-Mehrwegpflicht aus (`.nein`)!
    2. Dieselbe wiederverwendbare Holzpalette beim **Verwender** zur Beförderung ab Erstverwendung
       (`verpackung := .mehrwegAbErstverwendungMitProdukt`, `ppwrVerwendetZurBefoerderungArt29Abs1 :=
       some true`) ist EUDR-frei (`.nein`), unterliegt aber der PPWR-Mehrwegpflicht (`.ja`).
    3. Bei `69 %` DfR am `1. 1. 2030` ergibt `ppwrBeginnStufen := none` ehrlich `.offen` (identisch
       zu `PPWR.recyclingfaehigZulaessig`), erst `some 20300101` ergibt `.nein`; und ab `2035`
       sperrt `ppwrRasErfuelltAb2035 := some false` bei `ppwrBeginnRaS := some 20350101` (`.nein`). -/
theorem bruecke3_ppwr_verpackungs_schere :
    (pruefeHolzPapierVerpackungEudrPpwr
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := false,
        verpackung := .eigenstaendigesErzeugnis, erzeugungsDatumRohstoff := 20290601,
        stichtag := 20300101, schwermetallMgProKg := 80, dfrProzent := 85,
        ppwrArt6Ausnahme := .keine, ppwrBeginnStufen := some 20300101,
        ppwrBeginnRaS := none, ppwrRasErfuelltAb2035 := none,
        ppwrVerwendetZurBefoerderungArt29Abs1 := some false,
        ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .keine }) =
      { eudrErfasst := .ja, ppwrSchwermetallKonform := .ja,
        ppwrRecyclingZulaessig := .ja, ppwrTransportMehrwegPflicht := .nein } ∧
    (pruefeHolzPapierVerpackungEudrPpwr
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := false,
        verpackung := .mehrwegAbErstverwendungMitProdukt, erzeugungsDatumRohstoff := 20290601,
        stichtag := 20300101, schwermetallMgProKg := 80, dfrProzent := 85,
        ppwrArt6Ausnahme := .keine, ppwrBeginnStufen := some 20300101,
        ppwrBeginnRaS := none, ppwrRasErfuelltAb2035 := none,
        ppwrVerwendetZurBefoerderungArt29Abs1 := some true,
        ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .keine }) =
      { eudrErfasst := .nein, ppwrSchwermetallKonform := .ja,
        ppwrRecyclingZulaessig := .ja, ppwrTransportMehrwegPflicht := .ja } ∧
    (pruefeHolzPapierVerpackungEudrPpwr
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := false,
        verpackung := .eigenstaendigesErzeugnis, erzeugungsDatumRohstoff := 20290601,
        stichtag := 20300101, schwermetallMgProKg := 80, dfrProzent := 69,
        ppwrArt6Ausnahme := .keine, ppwrBeginnStufen := none,
        ppwrBeginnRaS := none, ppwrRasErfuelltAb2035 := none,
        ppwrVerwendetZurBefoerderungArt29Abs1 := some false,
        ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .keine }).ppwrRecyclingZulaessig = .offen ∧
    (pruefeHolzPapierVerpackungEudrPpwr
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := false,
        verpackung := .eigenstaendigesErzeugnis, erzeugungsDatumRohstoff := 20340601,
        stichtag := 20350601, schwermetallMgProKg := 80, dfrProzent := 85,
        ppwrArt6Ausnahme := .keine, ppwrBeginnStufen := some 20300101,
        ppwrBeginnRaS := some 20350101, ppwrRasErfuelltAb2035 := some false,
        ppwrVerwendetZurBefoerderungArt29Abs1 := some false,
        ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .keine }).ppwrRecyclingZulaessig = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Brücke 3b (EUDR × PPWR — Altholz-Rückausnahme Art. 37 Abs. 3 bei Holzpaletten `ex 4415`):**
    Für eine unbenutzte, eigenständig erstmals in Verkehr gebrachte Holzpalette aus vor dem
    `29. Juni 2023` geschlagenem Holz (`erzeugungsDatumRohstoff := 20230628`):
    1. Am `30. Dezember 2029` ergibt sich unabhängig von `altHolzNachVO995_2010` (`some true`,
       `some false`, `none`) stets `eudrErfasst = .nein`.
    2. Am `31. Dezember 2029` und `1. Januar 2030` ergibt sich paritätisch zu
       `erzeugnisImAnwendungsbereich`: `some true → .ja`, `some false → .nein`, `none → .offen`.
    3. Bei `.einwegMitAnderemErzeugnis` oder bloßer `.bereitstellungAufDemMarkt` am `31. Dezember 2029`
       bleibt `eudrErfasst = .nein` — selbst für `some true` und `none`. -/
theorem bruecke3_ppwr_altholz_art37_abs3_regression :
    let palette (stichtag : DatumZahl) (verp : VerpackungsVerwendung)
        (vorgang : GeschaeftsvorgangEUDR) (altHolz : Option Bool) : HolzPapierVerpackungLage :=
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := false,
        verpackung := verp, geschaeftsvorgang := vorgang,
        erzeugungsDatumRohstoff := 20230628, stichtag := stichtag,
        altHolzNachVO995_2010 := altHolz,
        schwermetallMgProKg := 80, dfrProzent := 85,
        ppwrArt6Ausnahme := .keine, ppwrBeginnStufen := some 20300101,
        ppwrBeginnRaS := none, ppwrRasErfuelltAb2035 := none,
        ppwrVerwendetZurBefoerderungArt29Abs1 := some false,
        ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .keine }
    let direkt (stichtag : DatumZahl) (altHolz : Bool) : Ergebnis :=
      erzeugnisImAnwendungsbereich
        { rohstoff := .holz, anhangI := .regulaerImAnhangI,
          enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
          musterOderPruefungAnm5 := false, ausschliesslichLebenszyklusAbfall := false,
          nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
          verpackung := .eigenstaendigesErzeugnis,
          geschaeftsvorgang := .erstmaligesInverkehrbringen,
          erzeugungsDatumRohstoff := 20230628, handelsDatum := stichtag,
          altHolzNachVO995_2010 := altHolz }
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291230 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some true))).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291230 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some false))).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291230 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen none)).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some true))).eudrErfasst = .ja ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some true))).eudrErfasst = direkt 20291231 true ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some false))).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some false))).eudrErfasst = direkt 20291231 false ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen none)).eudrErfasst = .offen ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20300101 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some true))).eudrErfasst = .ja ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20300101 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some true))).eudrErfasst = direkt 20300101 true ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20300101 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some false))).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20300101 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen (some false))).eudrErfasst = direkt 20300101 false ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20300101 .eigenstaendigesErzeugnis .erstmaligesInverkehrbringen none)).eudrErfasst = .offen ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .einwegMitAnderemErzeugnis .erstmaligesInverkehrbringen (some true))).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .einwegMitAnderemErzeugnis .erstmaligesInverkehrbringen none)).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .eigenstaendigesErzeugnis .bereitstellungAufDemMarkt (some true))).eudrErfasst = .nein ∧
    (pruefeHolzPapierVerpackungEudrPpwr (palette 20291231 .eigenstaendigesErzeugnis .bereitstellungAufDemMarkt none)).eudrErfasst = .nein := by
  decide

/-- **Kleene-Monotonie von `pruefeHolzPapierVerpackungEudrPpwr` (`altHolzNachVO995_2010`: `none → some b`):**
    Die Nachlieferung der EUTR-Altholz-Einordnung (`some b`) kippt ein bei `none` bereits
    feststehendes `.ja` oder `.nein` niemals um; `.offen` entsteht genau dann, wenn ausschließlich
    die EUTR-Eigenschaft den Ausschlag gibt. -/
theorem pruefeHolzPapierVerpackungEudrPpwr_monoton_altHolz
    (v : HolzPapierVerpackungLage) (b : Bool) :
    ergebnisInfoLe
      (pruefeHolzPapierVerpackungEudrPpwr { v with altHolzNachVO995_2010 := none }).eudrErfasst
      (pruefeHolzPapierVerpackungEudrPpwr { v with altHolzNachVO995_2010 := some b }).eudrErfasst := by
  simp only [pruefeHolzPapierVerpackungEudrPpwr, ergebnisInfoLe]
  cases b
  · split
    · exact Or.inr rfl
    · exact Or.inl rfl
  · split
    · rename_i h
      exact Or.inr (beq_iff_eq.mp h)
    · exact Or.inl rfl

/-- **Brücke 4 (EUDR × Verbandsklagen-RL):** Unmittelbare Verbandsklagen wegen EUDR-Verstößen
    sind unionsrechtlich ausgeschlossen (`.nein`), während Art. 32 EUDR bei ausreichendem nationalen
    Interesse behördenbezogenen Rechtsschutz eröffnet (`.ja`) und bei zusätzlicher irreführender
    „entwaldungsfrei“-Werbung die mittelbare Verbandsklage über UGP-RL Nr. `(14)` greift (`.ja`). -/
theorem bruecke4_verbandsklagen_ausschluss_und_ugp_umweg :
    pruefeRechtsschutzEudrVerbandsklagen 20270101 (some true) (some false) false
      (some true) (some true) false =
      { eudrZugangZurJustizArt32 := .ja,
        direkteVerbandsklageWegenEudr := .nein,
        mittelbareVerbandsklageUeberUGP := .nein } ∧
    pruefeRechtsschutzEudrVerbandsklagen 20270101 (some true) (some false) false
      (some true) (some true) true =
      { eudrZugangZurJustizArt32 := .ja,
        direkteVerbandsklageWegenEudr := .nein,
        mittelbareVerbandsklageUeberUGP := .ja } :=
  ⟨rfl, rfl⟩

/-- **Brücke 5 (EUDR × Geschäftsgeheimnis-RL & Art. 21 Abs. 7 Hinweisgeber-RL):**
    Bei erfüllten Geschäftsgeheimnis-Kriterien (Art. 2 Nr. 1 RL 2016/943):
    1. Behördenvorlage (Art. 4/9) und Erststufen-Referenzweitergabe (Art. 4 Abs. 7) sind nach
       Art. 3 Abs. 2 RL 2016/943 rechtmäßig → kein Abhilfeanspruch (`.nein`).
    2. Zweckwidrige kommerzielle Auswertung entgegen NDA löst den Schutzanspruch aus (`.ja`).
    3. Begründete Bedenken nach Art. 31 EUDR **außerhalb** des Schutzes der Hinweisgeber-RL
       hängen an Art. 5 Buchst. b RL 2016/943 (`[.offen, .nein, .ja]` für unbekannte, vorhandene
       und fehlende Gemeinwohlabsicht).
    4. Erfüllt die meldende Person hingegen die Voraussetzungen der **Hinweisgeber-RL** samt
       hinreichendem Grund zur Annahme der Erforderlichkeit (**Art. 21 Abs. 7 UAbs. 2**), schließt
       Art. 3 Abs. 2 RL 2016/943 den Anspruch bereits **ohne** Gemeinwohlabsicht aus (`.nein` selbst
       bei `absichtOeffentlichesInteresse := some false`!). -/
theorem bruecke5_geschaeftsgeheimnisse_und_art21_abs7_hinweisgeber :
    let g : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien :=
      { geheim := some true, kommerziellerWertWeilGeheim := some true,
        angemesseneGeheimhaltungsmassnahmen := some true, rechtmaessigeKontrolle := some true,
        nurBelanglosOderNormaleBerufserfahrung := some false }
    let mitArt21Abs7 : Art21Abs7SchutzLageEudr :=
      { schutzVoraussetzungenRL2019_1937 := .ja,
        hinreichenderGrundZurAnnahmeErforderlichkeit := some true,
        keineArt3Abs2Abs3Sperre := .ja }
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .behoerdenVorlageArt4Und9 (some true) none none = .nein ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .referenzWeitergabeErsteStufeArt4Abs7 (some true) none none = .nein ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .zweckwidrigeKommerzielleNutzungLieferkette (some true) none none = .ja ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .meldungBegruendeteBedenkenArt31 (some true) (some true) none = .offen ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .meldungBegruendeteBedenkenArt31 (some true) (some true) (some true) = .nein ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .meldungBegruendeteBedenkenArt31 (some true) (some true) (some false) = .ja ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .meldungBegruendeteBedenkenArt31 (some true) (some true) (some false) mitArt21Abs7 = .nein ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .meldungBegruendeteBedenkenArt31 (some true) (some true) none mitArt21Abs7 = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Gesamt-Stichtagschronologie (2020–2030)** über EUDR, DVO (EU) 2025/1093, DelVO (EU) 2026/2102,
    PPWR und ESPR in streng aufsteigender Folge. -/
theorem gesamt_stichtagschronologie_2020_bis_2030 :
    stichtagEntwaldung < stichtagInkrafttreten ∧
    stichtagInkrafttreten < stichtagDvo2025_1093Inkrafttreten ∧
    stichtagDvo2025_1093Inkrafttreten < stichtagBenchmarkingListeFrist ∧
    stichtagBenchmarkingListeFrist < ESPR.stichtagDppRegister ∧
    ESPR.stichtagDppRegister < stichtagInkrafttreten2026_2102 ∧
    stichtagInkrafttreten2026_2102 < stichtagGeltungAllgemein ∧
    stichtagGeltungAllgemein < stichtagGeltungKlein ∧
    stichtagGeltungKlein < stichtagAnhangINeu2026 ∧
    stichtagAnhangINeu2026 < stichtagCswCertexAktuell ∧
    stichtagCswCertexAktuell < stichtagUebergangAltholz ∧
    stichtagUebergangAltholz < stichtagEsprCswCertex := by
  decide

end EuLawLean.EUDR
