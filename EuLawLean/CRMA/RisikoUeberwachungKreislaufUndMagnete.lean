import EuLawLean.CRMA.GeltungBenchmarksUndStrategischeProjekte

/-!
# CRMA / Verordnung über kritische Rohstoffe (VO (EU) 2024/1252): Stichtage, Risikoüberwachung, Unternehmensvorsorge, Kreislaufwirtschaft, Dauermagnete und Nachhaltigkeit (Art. 19–34, 38, 40–49, Anhänge IV–V)

Rechtsakte und Fassungen (`sources/manifest.json`):
* Konsolidierte Fassung `02024R1252-20240503` (inkl. Berichtigungen `32024R1252R(01)` vom
  3. 6. 2024 und `32024R1252R(02)` vom 1. 10. 2024), Erstfassung `32024R1252` (ABl. L,
  2024/1252 vom 3. 5. 2024) sowie Durchführungsverordnung (EU) 2026/1116 (`32026R1116`,
  ABl. L, 2026/1116 vom 27. 5. 2026; Inkrafttreten am 16. 6. 2026).

CELLAR- und Mehrsprachenbefunde (DE/EN/FR, Stand 11. Dezember 2026):
* **Berichtigung `32024R1252R(01)` (3. 6. 2024 — 8 Stichtagsfehler der Erstfassung):** In der
  Amtsblatt-Erstfassung `32024R1252` standen 6 Fristen fälschlich auf dem `24. November 2026`
  statt `24. November 2025` (Art. 27 Abs. 6, Art. 27 Abs. 7 Buchst. a, Art. 28 Abs. 2, Art. 31
  Abs. 2, Art. 44 Abs. 1, Art. 47) — was in Art. 27 Abs. 7 sogar eine chronologische Umkehrung
  erzeugte (Stufe 1 Dokumentenprüfung `24. 11. 2026` *nach* Stufe 2 Probennahme `24. 5. 2026`!) —
  sowie 2 Fristen auf `24. Mai 2028` statt `24. Mai 2029` (Art. 48 Abs. 1, Art. 49 Abs. 2).
* **Art. 20 Abs. 3 UAbs. 2 (DE vs. EN/FR):** DE wechselt in der Beschreibung des Stresstest-
  Gegenstands in UAbs. 2 auf „des relevanten **kritischen** Rohstoffs“ (34 Rohstoffe, nebst
  Doppelung „der Union … in der Union“), während die Anordnung des Stresstests in **UAbs. 1**
  auch in DE ebenso wie Buchst. a/e/f sowie EN (*„relevant strategic raw material“*) und FR
  (*„matières premières stratégiques pertinentes“*) einheitlich **strategische** Rohstoffe
  (17 Rohstoffe, ggf. qualitätsbeschränkt nach Anhang I) erfasst (`LesartArt20Abs3Stresstest`;
  `deWortlautUAbs2KritischeRohstoffe` bildet allein diese isolierte Wortlautabweichung in UAbs. 2
  ab und begründet keine zweite gesetzliche Testpflicht).
* **Art. 25 Abs. 3 (DE vs. EN/FR) & Abs. 4 (dreisprachig):** DE formuliert in Abs. 3 „Auf der
  Grundlage des in Absatz 2 genannten **Systems**“, während EN (*„assessment referred to in
  paragraph 2“*) und FR (*„évaluation visée au paragraphe 2“*) zutreffend auf die
  Marktauswirkungs**bewertung** verweisen. In Abs. 4 verweisen alle drei Sprachfassungen auf
  „das in Absatz 3 Buchstabe b genannte System“ statt auf Absatz 1.
* **Art. 27 Abs. 1 UAbs. 2 (materielle DE-vs.-EN/FR-Beweismaßdivergenz):** DE befreit Betreiber
  von Entsorgungseinrichtungen für mineralische Abfälle bei „**mit plausibel** nachweisen können“
  (grammatisch defekter Rest einer Fehlredaktion und abgesenktes Beweismaß bloßer Plausibilität),
  während EN (*„with a high degree of certainty“*) und FR (*„avec un degré élevé de certitude“*)
  ein **hohes Maß an Sicherheit** verlangen (`LesartArt27Abs1Befreiung`).
* **Art. 28 Abs. 10 vs. Art. 28 Abs. 1–3 & Art. 29 Abs. 6 (Datums-Inversion bei überfälligem
  Sekundärrecht):** Die Art.-28-Abs.-2-DVO (Frist `24. 11. 2025`) und die Art.-29-Abs.-2-DelVO
  (Frist `24. 5. 2026`) liegen auf CELLAR bis 11. 12. 2026 noch nicht vor. Während Art. 28 Abs. 1/3
  gleitend `2 Jahre nach Inkrafttreten der DVO` gelten, legt Art. 28 Abs. 10 für MRT,
  Kraftfahrzeuge und L-Klasse-Leichtfahrzeuge den **starren Stichtag `24. Mai 2029`** ohne
  Später-Klausel fest: Tritt die DVO nach dem `24. Mai 2027` in Kraft, werden die privilegierten
  Sondergruppen *vor* den regulären Produktkategorien pflichtig — anders als bei Art. 29 Abs. 6
  (relativ `5 Jahre nach Inkrafttreten der DelVO`).
* **Art. 44 Abs. 5 (Anknüpfung an den Prognosebericht nach Abs. 1):** Alle drei Fassungen
  (DE/EN/FR) knüpfen den Korrekturmaßnahmen-Prüfauftrag an den Prognosebericht nach **Absatz 1**
  (Frist `24. 11. 2025`, vorgelegt als `COM(2026) 631` vom 8. 12. 2026), was zur vorausschauenden
  Zielerreichungsbewertung passt; offen bleibt im Wortlaut allein, ob sich dieser Prüfauftrag nach
  den späteren dreijährlichen Fortschrittsberichten gemäß **Absatz 2** (`24. 5. 2027` ff.)
  wiederholt.

Modelliert:
* Sämtliche Stichtage (`20240523` bis `20311231`) inklusive `CrmaFassung`-Vergleich vor und nach
  Berichtigung `R(01)` und der konkreten `32026R1116`-Frist (`16. 6. 2028`) nach Art. 26 Abs. 1.
* Art. 20–23 (Überwachung, 3-Jahres-Stresstests, Verweigerungsrecht wichtiger Marktteilnehmer
  bei Geschäftsgeheimnissen, strategische Vorräte und ausdrückliche Nichtverpflichtungsklausel
  Art. 23 Abs. 8).
* Art. 24 (Großunternehmen-Risikobewertung: strikt `> 500` Beschäftigte **und** `> 150 Mio. EUR`
  weltweiter Nettoumsatz mit beidseitigen Grenzbeweisen `500`/`501` und
  `150_000_000`/`150_000_001`, erschöpfender 14-Sektoren-Katalog des Art. 24 Abs. 1,
  3-Jahres-Turnus, Rückgriff auf öffentliche Daten bei Lieferantenverweigerung nach Abs. 3,
  sowie präzise Trennung zwischen freiwilliger Verwaltungsratsvorlage nach Abs. 5 und
  mitgliedstaatlicher Opt-in-Pflicht nach Abs. 6).
* Art. 25 (Gemeinsame Beschaffung: EU-Sitz, Art.-215-AEUV-Sanktionsausschluss, Mindestmengen,
  Wettbewerbsrecht, EU-Serverlokalisierung nach Abs. 9).
* Art. 26–27 (Nationale Kreislaufprogramme, 5-Jahres-Überprüfung, Verwertung mineralischer
  Abfälle, stillgelegte Anlagen und Beweismaßdivergenz DE vs. EN/FR).
* Art. 28–29 (Alle 13 Dauermagnet-Produktkategorien inkl. Spaltung leichter Verkehrsmittel in
  Klasse L vs. E-Bikes und E-Scooter, alle 4 Magnettypen mit Ferrit-Ausschluss in Art. 29, alle
  8 Rezyklat-Elemente samt Gd/Ce-Asymmetrie gegenüber Anhang I Buchst. n, Gewichtsschwelle
  `> 200 g` mit beidseitigen Grenzbeweisen `200`/`201`, Ausnahmen für Verteidigung/Raumfahrt,
  Spezial-, Kleinserien- und Mehrstufenfahrzeuge und Harmonisierungs-Lex-specialis, sowie
  Insolvenzfestigkeit `Lebensdauer + 10 Jahre` und Datums-Inversion).
* Art. 30–34 (Anerkannte Zertifizierungssysteme mit 4 zwingenden Anhang-IV-Nr.-1-Kriterien und
  12-Monats-Abhilfefrist, Erklärung zum ökologischen Fußabdruck mit Ausschluss von Zwischen- und
  Endprodukten nach Art. 31 Abs. 6 UAbs. 2, Messeausnahme Art. 32 Abs. 2, Konformitätsbewertung
  und CE-Kennzeichnung Art. 33 inkl. Typgenehmigungs-Ausnahme nach Abs. 3).
-/

namespace EuLawLean.CRMA

open EuLawLean

/-! ## Wörtliche Zitate (`02024R1252-20240503`, `32024R1252`, `32026R1116`) -/

def art2_nr29_grosses_unternehmen : Zitat := zitat "02024R1252-20240503" "Art. 2 Nr. 29"
  "„großes Unternehmen“ bezeichnet ein Unternehmen mit durchschnittlich mehr als 500 Beschäftigten \
  und einem weltweiten Nettoumsatz von mehr als 150 Mio. EUR im unmittelbar vorausgehenden \
  Geschäftsjahr, für das ein Jahresabschluss erstellt wurde;"

def art20_abs3_stresstest_de : Zitat := zitat "02024R1252-20240503" "Art. 20 Abs. 3"
  "Die in Unterabsatz 1 genannten Stresstests bestehen aus einer Bewertung der Anfälligkeit der \
  Rohstofflieferkette der Union des relevanten kritischen Rohstoffs in der Union für \
  Versorgungsunterbrechungen"

def art21_abs2_geheimnis : Zitat := zitat "02024R1252-20240503" "Art. 21 Abs. 2 UAbs. 2"
  "Wichtige Marktteilnehmer dürfen die Übermittlung der gemäß Unterabsatz 1 Buchstabe a in diesen \
  Erhebungen angeforderten Daten verweigern, wenn die Weitergabe dieser Daten zur Offenlegung von \
  Betriebs- oder Geschäftsgeheimnissen führen würde. Sie müssen diese Daten nur insoweit \
  übermitteln, als sie ihnen bereits zur Verfügung stehen."

def art23_abs8_keine_vorratspflicht : Zitat := zitat "02024R1252-20240503" "Art. 23 Abs. 8"
  "Weder dieser Artikel noch Artikel 22 verpflichtet die Mitgliedstaaten, strategische Vorräte zu \
  halten oder freizugeben."

def art24_abs1_sektoren : Zitat := zitat "02024R1252-20240503" "Art. 24 Abs. 1"
  "Bis zum 24. Mai 2025 und innerhalb von 12 Monaten nach jeder Aktualisierung der Liste der \
  strategischen Rohstoffe gemäß Artikel 3 Absatz 3 ermitteln die Mitgliedstaaten die in ihrem \
  Hoheitsgebiet tätigen großen Unternehmen, die strategische Rohstoffe für die Herstellung von \
  Batterien für die Energiespeicherung und Elektromobilität, Ausrüstung für die Erzeugung und \
  Nutzung von Wasserstoff, Ausrüstung für die Erzeugung von Energie aus erneuerbaren Quellen, \
  Luftfahrzeuge, Antriebsmotoren, Wärmepumpen, Ausrüstung für die Datenübertragung und \
  -speicherung, mobile elektronische Geräte, Ausrüstung für die additive Fertigung, Ausrüstung für \
  Robotik, Drohnen, Raketenwerfer, Satelliten oder fortgeschrittene Chips verwenden."

def art24_abs2_und_5_6 : Zitat := zitat "02024R1252-20240503" "Art. 24 Abs. 5–6"
  "Die in Absatz 1 genannten großen Unternehmen können ihrem Verwaltungsrat einen Bericht vorlegen, \
  der die Ergebnisse der in Absatz 2 genannten Risikobewertung enthält, einschließlich der Quelle \
  der Informationen, auf die sich die Bewertung stützt, aller festgestellten erheblichen Risiken \
  sowie der geplanten bzw. umgesetzten Risikominderungsmaßnahmen. (6) Die Mitgliedstaaten können \
  verlangen, dass die in Absatz 1 genannten großen Unternehmen ihrem Verwaltungsrat den in \
  Absatz 5 genannten Bericht und die in Absatz 3 genannten Auskunftsersuchen vorlegen."

def art25_abs3_de_system_fehler : Zitat := zitat "02024R1252-20240503" "Art. 25 Abs. 3"
  "Auf der Grundlage des in Absatz 2 genannten Systems ergreift die Kommission bei der Einrichtung \
  und dem Betrieb des in Absatz 1 genannten Systems folgende Maßnahmen:"

def art25_abs6_sanktionen : Zitat := zitat "02024R1252-20240503" "Art. 25 Abs. 6"
  "Einrichtungen sind von der Teilnahme an der Bündelung der Nachfrage und an der gemeinsamen \
  Beschaffung und von der Teilnahme als Anbieter oder Dienstleister ausgeschlossen, wenn sie a) \
  von den restriktiven Maßnahmen der Union nach Artikel 215 AEUV betroffen sind,"

def art26_abs1_frist : Zitat := zitat "02024R1252-20240503" "Art. 26 Abs. 1"
  "Jeder Mitgliedstaat muss spätestens zwei Jahre nach dem Datum des Inkrafttretens des in \
  Absatz 7 genannten Durchführungsrechtsakts nationale Programme annehmen und durchführen"

def art27_abs1_de_plausibel : Zitat := zitat "02024R1252-20240503" "Art. 27 Abs. 1 UAbs. 2"
  "Die Betreiber sind von der Verpflichtung nach Unterabsatz 1 dieses Absatzes befreit, wenn sie \
  der zuständigen Behörde im Sinne des Artikels 3 Nummer 27 der Richtlinie 2006/21/EG gegenüber \
  mit plausibel nachweisen können, dass die mineralischen Abfälle keine kritischen Rohstoffe \
  enthalten, deren Verwertung technisch möglich ist."

def art27_abs7_erstfassung_inversion : Zitat := zitat "32024R1252" "Art. 27 Abs. 7 Buchst. a"
  "für stillgelegte Entsorgungseinrichtungen für mineralische Abfälle überprüfen die Mitgliedstaaten \
  bis zum 24. November 2026 die verfügbaren Genehmigungsunterlagen"

def art27_abs7_konsolidiert_korrigiert : Zitat := zitat "02024R1252-20240503" "Art. 27 Abs. 7 Buchst. a"
  "für stillgelegte Entsorgungseinrichtungen für mineralische Abfälle überprüfen die Mitgliedstaaten \
  bis zum 24. November 2025 die verfügbaren Genehmigungsunterlagen"

def art28_abs1_und_10_magnete : Zitat := zitat "02024R1252-20240503" "Art. 28 Abs. 10"
  "Dieser Artikel gilt ab dem 24. Mai 2029 für Magnetresonanztomografen, Kraftfahrzeuge und leichte \
  Verkehrsmittel, bei denen es sich um typgenehmigte Fahrzeuge der Klasse L handelt."

def art28_abs7_lebensdauer_plus_10 : Zitat := zitat "02024R1252-20240503" "Art. 28 Abs. 7"
  "während eines Zeitraums verfügbar bleiben, der mindestens der typischen Lebensdauer des Produkts \
  plus zehn Jahre entspricht, auch nach einer Insolvenz, Liquidation oder Einstellung der Tätigkeit \
  der verantwortlichen natürlichen oder juristischen Person in der Union."

def art29_abs1_schwelle : Zitat := zitat "02024R1252-20240503" "Art. 29 Abs. 1"
  "Ab dem 24. Mai 2027 oder zwei Jahre nach Inkrafttreten des in Absatz 2 genannten delegierten \
  Rechtsakts, je nachdem, welcher Zeitpunkt der spätere ist, macht jede natürliche oder juristische \
  Person, die in Artikel 28 Absatz 1 genannte Produkte in Verkehr bringt, die einen oder mehrere \
  der in Artikel 28 Absatz 1 Buchstabe b Ziffern i, ii und iii genannten Dauermagnete enthalten \
  und bei denen das Gesamtgewicht aller dieser Dauermagnete 0,2 kg übersteigt, den Anteil von \
  Neodym, Dysprosium, Praseodym, Terbium, Bor, Samarium, Nickel und Kobalt, der aus dem in den \
  Dauermagneten enthaltenen Verbraucherabfall verwertet wurde, auf einer frei zugänglichen Website \
  öffentlich zugänglich."

def art29_abs6_fuenf_jahre : Zitat := zitat "02024R1252-20240503" "Art. 29 Abs. 6"
  "Für Magnetresonanztomografen, Kraftfahrzeuge und leichte Verkehrsmittel, bei denen es sich um \
  typgenehmigte Fahrzeuge der Klasse L handelt, gelten die Anforderungen der Absätze 1 und 5 fünf \
  Jahre nach Inkrafttreten des in Absatz 2 genannten delegierten Rechtsakts."

def art30_abs7_abhelfefrist : Zitat := zitat "02024R1252-20240503" "Art. 30 Abs. 7"
  "Stellt die Kommission Mängel in einem anerkannten System fest, die sich auf die Grundlage für \
  die Anerkennung auswirken, so kann sie dem Systemeigentümer eine angemessene Frist von \
  höchstens zwölf Monaten einräumen, um Abhilfemaßnahmen zu ergreifen."

def art31_abs6_ausschluss_produkte : Zitat := zitat "02024R1252-20240503" "Art. 31 Abs. 6 UAbs. 2"
  "Die Anforderung gemäß Unterabsatz 1 gilt für jede einzelne Art der in Verkehr gebrachten \
  kritischen Rohstoffe und gilt nicht für kritische Rohstoffe, die in Zwischen- oder Endprodukten \
  enthalten sind."

def art32_abs2_messeschild : Zitat := zitat "02024R1252-20240503" "Art. 32 Abs. 2"
  "sofern ein sichtbares Schild deutlich darauf hinweist, dass diese Produkte oder kritischen \
  Rohstoffe dieser Verordnung nicht entsprechen und dass sie erst auf dem Markt bereitgestellt \
  werden dürfen, wenn ihre Konformität mit dieser Verordnung hergestellt ist."

def art33_abs2_und_3 : Zitat := zitat "02024R1252-20240503" "Art. 33 Abs. 2–3"
  "Das Konformitätsbewertungsverfahren für Produkte, die unter die Anforderungen des Artikels 28 \
  dieser Verordnung fallen, ist das in Anhang IV der Richtlinie 2009/125/EG festgelegte Verfahren, \
  es sei denn, diese Produkte fallen auch unter die Anforderungen des Artikels 29 dieser Verordnung; \
  in diesem Fall ist das Konformitätsbewertungsverfahren das Verfahren, das in den gemäß Artikel 29 \
  Absatz 2 dieser Verordnung erlassenen Berechnungs- und Überprüfungsvorschriften festgelegt ist. \
  (3) Dieser Artikel gilt nicht für Produkte, die unter eine Typgenehmigung nach der Verordnung \
  (EU) 2018/858 oder der Verordnung (EU) Nr. 168/2013 fallen."

def espr_art79_abs3_verweisumleitung : Zitat := zitat "02024R1781-20240628" "Art. 79 Abs. 3"
  "Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende \
  Verordnung und sind nach Maßgabe der Entsprechungstabelle in Anhang VIII zu lesen."

def espr_anhangVIII_anhangIV_entsprechung : Zitat := zitat "02024R1781-20240628" "Anhang VIII"
  "Anhang III — Anhang IV Anhang IV Anhang V —"

def art38_abs2_phantom_art34_1 : Zitat := zitat "02024R1252-20240503" "Art. 38 Abs. 2"
  "Artikel 31 Absätze 1 und 8 und Artikel 34 Absatz 1 wird der Kommission für einen Zeitraum von \
  acht Jahren ab dem 24. Juni 2024 übertragen."

def art44_abs5_absatz1_verweis : Zitat := zitat "02024R1252-20240503" "Art. 44 Abs. 5"
  "Gelangt die Kommission auf der Grundlage des in Absatz 1 genannten Berichts zu dem Schluss, dass \
  die Union die in Artikel 5 genannten Ziele voraussichtlich nicht erreichen wird, so bewertet sie, \
  ob es durchführbar und verhältnismäßig ist, Maßnahmen vorzuschlagen, um die Verwirklichung \
  dieser Ziele sicherzustellen."

def art49_erstfassung_2028 : Zitat := zitat "32024R1252" "Art. 49 Abs. 2"
  "Abweichend von Absatz 1 dieses Artikels gelten die Artikel 40 und 41 ab dem 24. Mai 2028."

def art49_konsolidiert_2029 : Zitat := zitat "02024R1252-20240503" "Art. 49 Abs. 2"
  "Abweichend von Absatz 1 dieses Artikels gelten die Artikel 40 und 41 ab dem 24. Mai 2029 ."

def dvo2026_1116_art1_und_2 : Zitat := zitat "32026R1116" "Art. 2"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

/-! ## Stichtage, Meilensteine und Berichtigung `32024R1252R(01)` (Art. 47–49 u. a.) -/

/-- Fassungsstand der CRMA-VO im Hinblick auf die Berichtigung `32024R1252R(01)` vom 3. 6. 2024. -/
inductive CrmaFassung where
  /-- Geltende konsolidierte Fassung `02024R1252-20240503` (nach Berichtigungen `R(01)` und `R(02)`). -/
  | konsolidiertNachR01
  /-- Unberichtigte Amtsblatt-Erstfassung `32024R1252` vom 3. 5. 2024 (8 Stichtagsfehler). -/
  | erstfassungVorR01
deriving DecidableEq, Repr

/-- Art. 49 Abs. 1: Inkrafttreten am 20. Tag nach Veröffentlichung am 3. 5. 2024 → `23. Mai 2024`. -/
def stichtagInkrafttreten : DatumZahl := 20240523

/-- Art. 38 Abs. 2: Beginn der 8-jährigen Befugnisübertragung → `24. Juni 2024`. -/
def stichtagBefugnisuebertragung : DatumZahl := 20240624

/-- Art. 7 Abs. 3: Spätester erster Stichtag für Anträge strategischer Projekte → `24. August 2024`. -/
def stichtagErsterProjektStichtag : DatumZahl := 20240824

/-- Art. 7 Abs. 2: Gesetzliche Frist für die Antragsvorlage-DVO → `24. November 2024`
    (tatsächlich erlassen durch DVO (EU) 2025/2194 mit Geltung ab `18. November 2025`). -/
def stichtagAntragsvorlageDvoGesetz : DatumZahl := 20241124
def stichtagAntragsvorlageDvoGeltung : DatumZahl := 20251118

/-- Art. 19 Abs. 1, Art. 24 Abs. 1, Art. 26 Abs. 7, Art. 44 Abs. 4 → `24. Mai 2025`. -/
def stichtagExplorationUndArt24Ermittlung : DatumZahl := 20250524

/-- Die 6 durch Berichtigung `R(01)` vom `24. 11. 2026` auf den `24. 11. 2025` korrigierten
    Stichtage (Art. 27 Abs. 6, Art. 27 Abs. 7 Buchst. a, Art. 28 Abs. 2, Art. 31 Abs. 2,
    Art. 44 Abs. 1, Art. 47). -/
def stichtagSechsFristenR01 : CrmaFassung → DatumZahl
  | .konsolidiertNachR01 => 20251124
  | .erstfassungVorR01 => 20261124

/-- Die 2 durch Berichtigung `R(01)` vom `24. 5. 2028` auf den `24. 5. 2029` korrigierten
    Stichtage (Art. 48 Abs. 1 Bewertung, Art. 49 Abs. 2 Geltung Art. 40 und 41). -/
def stichtagArt40_41UndBewertungR01 : CrmaFassung → DatumZahl
  | .konsolidiertNachR01 => 20290524
  | .erstfassungVorR01 => 20280524

/-- Art. 16 Abs. 2, Art. 23 Abs. 1, Art. 27 Abs. 7 Buchst. b, Art. 29 Abs. 2, Art. 45 Abs. 1 → `24. Mai 2026`. -/
def stichtagVorraeteUndRezyklatDelVOUndProben : DatumZahl := 20260524

/-- Inkrafttreten der DVO (EU) 2026/1116 (`32026R1116`, veröffentlicht 27. 5. 2026 + 20 Tage) → `16. Juni 2026`. -/
def stichtagKreislaufListeDvoInkrafttreten : DatumZahl := 20260616

/-- Art. 26 Abs. 1 i. V. m. DVO (EU) 2026/1116: Nationale Kreislaufprogramme binnen 2 Jahren → `16. Juni 2028`. -/
def stichtagNationaleKreislaufProgramme : DatumZahl :=
  plusJahre stichtagKreislaufListeDvoInkrafttreten 2

/-- Art. 27 Abs. 3: Vorläufige wirtschaftliche Bewertung aktiver Betreiber → `24. November 2026`. -/
def stichtagMineralischeAbfaelleBetreiber : DatumZahl := 20261124

/-- Art. 5 Abs. 3: Delegierte Rechtsakte zu Abfallstrom-Recyclingrichtwerten → `1. Januar 2027`. -/
def stichtagRecyclingRichtwerteDelVO : DatumZahl := 20270101

/-- Art. 27 Abs. 7 Buchst. c: Detaillierte Probennahme mit Kernprotokollierung → `24. März 2027`. -/
def stichtagMineralischeAbfaelleDetailProben : DatumZahl := 20270324

/-- Art. 3 Abs. 3, Art. 4 Abs. 3, Art. 27 Abs. 6 (Daten-Einspeisung), Art. 29 Abs. 1 (frühestens),
    Art. 30 Abs. 1, Art. 44 Abs. 2 → `24. Mai 2027`. -/
def stichtagListenPruefungUndRezyklatFruehestens : DatumZahl := 20270524

/-- Art. 27 Abs. 5: Nationale Maßnahmen zur Verwertung aus mineralischen Abfällen → `24. November 2027`. -/
def stichtagMineralischeAbfaelleMassnahmen : DatumZahl := 20271124

/-- Art. 28 Abs. 10 (starrer Stichtag für MRT, Kraftfahrzeuge, L-Klasse-Leichtfahrzeuge),
    Art. 48 Abs. 1 und Art. 49 Abs. 2 (nach `R(01)`) → `24. Mai 2029`. -/
def stichtagDauermagneteSondergruppen : DatumZahl := 20290524

/-- Art. 5 Abs. 1: Zieljahr 2030 für die Richtwerte → `31. Dezember 2030`. -/
def stichtagRichtwerte2030 : DatumZahl := 20301231

/-- Art. 29 Abs. 3: Spätester Erlass von Mindest-Rezyklatanteilen für Dauermagnete → `31. Dezember 2031`. -/
def stichtagMindestRezyklatDelVO : DatumZahl := 20311231

/-- Formaler Nachweis der chronologischen Umkehrung in der unberichtigten Erstfassung `32024R1252`:
    Art. 27 Abs. 7 Buchst. a (Stufe 1: Unterlagenprüfung) lag *nach* Buchst. b (Stufe 2:
    geochemische Probennahme auf Basis von Stufe 1), und Art. 49 Abs. 2 (`Art. 40/41`) lag
    1 Jahr *vor* Art. 28 Abs. 10. Berichtigung `R(01)` stellt beide Ordnungen wieder her. -/
theorem berichtigung_R01_behebt_chronologiebruch :
    stichtagSechsFristenR01 .erstfassungVorR01 > stichtagVorraeteUndRezyklatDelVOUndProben ∧
    stichtagSechsFristenR01 .konsolidiertNachR01 < stichtagVorraeteUndRezyklatDelVOUndProben ∧
    stichtagArt40_41UndBewertungR01 .erstfassungVorR01 < stichtagDauermagneteSondergruppen ∧
    stichtagArt40_41UndBewertungR01 .konsolidiertNachR01 = stichtagDauermagneteSondergruppen ∧
    stichtagNationaleKreislaufProgramme = 20280616 := by
  decide

/-! ## Art. 20–23: Überwachung, Stresstests, Wichtige Marktteilnehmer & Strategische Vorräte -/

/-- Lesart zur DE-vs.-EN/FR-Wortlautabweichung in **Art. 20 Abs. 3 UAbs. 2** (Beschreibung des
    Stresstest-Gegenstands): Die Anordnung des Stresstests in **UAbs. 1** bleibt auch in DE auf
    **strategische** Rohstoffe beschränkt (17 Rohstoffe, teils qualitätsgebunden nach Anhang I);
    allein UAbs. 2 spricht in DE abweichend von „des relevanten **kritischen** Rohstoffs“
    (34 Rohstoffe), während EN/FR durchgängig strategische Rohstoffe nennen.
    `deWortlautUAbs2KritischeRohstoffe` bildet ausschließlich diese isolierte Wortlautabweichung
    in UAbs. 2 ab und begründet keine zweite gesetzliche Testpflicht. -/
inductive LesartArt20Abs3Stresstest where
  /-- Unionsrechtskonforme EN/FR- und UAbs.-1-Lesart: nur strategische Rohstoffe nach Anhang I
      (inkl. Qualitätsprüfung bei den 7 qualitätsabhängig abgedeckten Anhang-II-Einträgen). -/
  | enFrNurStrategischeRohstoffe
  /-- Isolierte Wortlautabweichung der DE-Fassung in UAbs. 2: alle 34 kritischen Rohstoffe. -/
  | deWortlautUAbs2KritischeRohstoffe
deriving DecidableEq, Repr

/-- Art. 20 Abs. 3: Ist für den Rohstoff ein Stresstest fällig?
    Fällig mindestens alle `3` Jahre (`jahreSeitLetztemStresstest ≥ 3`) oder bei erheblichem
    Anstieg der Versorgungsrisiken in der Überwachung nach Abs. 1.
    Bei den 7 kritischen Rohstoffen, die nur in einer engeren Qualitätsstufe oder Teilgruppe in
    Anhang I stehen (z. B. `Grafit` / `Mangan` — Batteriequalität), hängt die strategische
    Erfassung von `erfuelltAnhangIStrategischeQualitaet` ab (`none` → `.offen`). -/
def stresstestFaelligArt20Abs3 (lesart : LesartArt20Abs3Stresstest := .enFrNurStrategischeRohstoffe)
    (rohstoff : KritischerRohstoff) (jahreSeitLetztemTest : Option Nat)
    (erheblicherRisikoanstieg : Option Bool)
    (erfuelltAnhangIStrategischeQualitaet : Option Bool := none) : Ergebnis :=
  let erfasst : Ergebnis :=
    match lesart with
    | .enFrNurStrategischeRohstoffe =>
      match rohstoff.strategischeAbdeckung with
      | .stetsStrategisch => .ja
      | .nieStrategisch => .nein
      | .qualitaetsAbhaengigStrategisch =>
        optionBoolZuErgebnis erfuelltAnhangIStrategischeQualitaet
    | .deWortlautUAbs2KritischeRohstoffe => .ja
  ergebnisUnd erfasst
    (ergebnisOder (optionMindestens jahreSeitLetztemTest 3)
      (optionBoolZuErgebnis erheblicherRisikoanstieg))

theorem stresstestFaelligArt20Abs3_monoton (l : LesartArt20Abs3Stresstest) (r : KritischerRohstoff)
    {j₁ j₂ : Option Nat} {e₁ e₂ q₁ q₂ : Option Bool}
    (hj : optionNatInfoLe j₁ j₂) (he : optionBoolInfoLe e₁ e₂) (hq : optionBoolInfoLe q₁ q₂) :
    ergebnisInfoLe (stresstestFaelligArt20Abs3 l r j₁ e₁ q₁)
      (stresstestFaelligArt20Abs3 l r j₂ e₂ q₂) := by
  unfold stresstestFaelligArt20Abs3
  apply ergebnisUnd_monoton
  · cases l with
    | deWortlautUAbs2KritischeRohstoffe => exact ergebnisInfoLe_refl .ja
    | enFrNurStrategischeRohstoffe =>
      cases r.strategischeAbdeckung with
      | stetsStrategisch => exact ergebnisInfoLe_refl .ja
      | nieStrategisch => exact ergebnisInfoLe_refl .nein
      | qualitaetsAbhaengigStrategisch => exact optionBoolZuErgebnis_monoton hq
  · exact ergebnisOder_monoton (optionMindestens_monoton 3 hj) (optionBoolZuErgebnis_monoton he)

/-- Nachweis der DE-vs.-EN/FR-Wortlautabweichung in Art. 20 Abs. 3 UAbs. 2 (am Beispiel Antimon)
    sowie der Qualitätsstufen-Differenzierung nach Anhang I (am Beispiel Grafit und Mangan). -/
theorem art20_abs3_divergenz_antimon :
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .antimon (some 3) (some false) none = .nein ∧
    stresstestFaelligArt20Abs3 .deWortlautUAbs2KritischeRohstoffe .antimon (some 3) (some false) none = .ja :=
  ⟨rfl, rfl⟩

theorem art20_abs3_qualitaetsstufe_grafit_und_mangan :
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .grafit (some 3) (some false) none = .offen ∧
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .grafit (some 3) (some false) (some false) = .nein ∧
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .grafit (some 3) (some false) (some true) = .ja ∧
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .mangan (some 3) (some false) none = .offen ∧
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .mangan (some 3) (some false) (some false) = .nein ∧
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .mangan (some 3) (some false) (some true) = .ja ∧
    stresstestFaelligArt20Abs3 .enFrNurStrategischeRohstoffe .kobalt (some 3) (some false) none = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 21 Abs. 2 UAbs. 2: Besteht für einen wichtigen Marktteilnehmer eine Datenübermittlungspflicht
    im Rahmen einer mitgliedstaatlichen Erhebung?
    * Besteht keine Pflicht, wenn die Daten nicht bereits vorliegen (`bereitsVorhanden = some false`)
      oder ihre Weitergabe Betriebs- oder Geschäftsgeheimnisse offenlegen würde (`geheimnis = some true`).
    * Bei Verweigerung oder fehlender Verfügbarkeit besteht jedoch eine Begründungspflicht! -/
def datenUebermittlungsPflichtArt21Abs2 (istWichtigerMarktteilnehmer : Option Bool)
    (datenBereitsVorhanden : Option Bool) (offenlegungGeschaeftsgeheimnis : Option Bool) :
    Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis istWichtigerMarktteilnehmer)
    (ergebnisUnd (optionBoolZuErgebnis datenBereitsVorhanden)
      (optionBoolNichtZuErgebnis offenlegungGeschaeftsgeheimnis))

theorem datenUebermittlungsPflichtArt21Abs2_monoton
    {w₁ w₂ v₁ v₂ g₁ g₂ : Option Bool}
    (hw : optionBoolInfoLe w₁ w₂) (hv : optionBoolInfoLe v₁ v₂) (hg : optionBoolInfoLe g₁ g₂) :
    ergebnisInfoLe (datenUebermittlungsPflichtArt21Abs2 w₁ v₁ g₁)
      (datenUebermittlungsPflichtArt21Abs2 w₂ v₂ g₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hw)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hv) (optionBoolNichtZuErgebnis_monoton hg))

/-- Art. 45 Abs. 1 i. V. m. Art. 22 Abs. 1: Wahrung der Erstberichtsfrist der Mitgliedstaaten
    (`bis zum 24. Mai 2026`). Der 24. Mai 2026 markiert das Fristende der ersten Berichtsvorlage,
    nicht den zeitlichen Beginn der Berichtspflicht. -/
def art22ErstberichtsFristEingehalten (datum : DatumZahl) : Bool :=
  datum ≤ stichtagVorraeteUndRezyklatDelVOUndProben

/-- Art. 22 Abs. 1 & Art. 23 Abs. 8: Berichtspflicht über strategische Vorräte (mit
    Verteidigungs- und Sicherheitsschranke) ab Inkrafttreten der CRMA-VO (`23. Mai 2024`;
    erste Vorlagefrist gemäß Art. 45 Abs. 1 bis `24. Mai 2026`, vgl.
    `art22ErstberichtsFristEingehalten`), im Kontrast zum ausdrücklichen Ausschluss einer
    Bevorratungs- oder Freigabepflicht der Mitgliedstaaten (Art. 23 Abs. 8). -/
def vorratsBerichtsPflichtArt22Abs1 (datum : DatumZahl)
    (gefaehrdetVerteidigungOderNationaleSicherheit : Option Bool) : Ergebnis :=
  if datum < stichtagInkrafttreten then .nein
  else optionBoolNichtZuErgebnis gefaehrdetVerteidigungOderNationaleSicherheit

def mitgliedstaatMussStrategischeVorraeteHaltenOderFreigebenArt23Abs8 : Bool := false

theorem vorratsBerichtsPflichtArt22Abs1_monoton (d : DatumZahl) {g₁ g₂ : Option Bool}
    (hg : optionBoolInfoLe g₁ g₂) :
    ergebnisInfoLe (vorratsBerichtsPflichtArt22Abs1 d g₁)
      (vorratsBerichtsPflichtArt22Abs1 d g₂) := by
  unfold vorratsBerichtsPflichtArt22Abs1
  split
  · exact ergebnisInfoLe_refl .nein
  · exact optionBoolNichtZuErgebnis_monoton hg

theorem art22_erstberichtsfrist_vs_geltung :
    vorratsBerichtsPflichtArt22Abs1 20240522 (some false) = .nein ∧
    vorratsBerichtsPflichtArt22Abs1 20260301 (some false) = .ja ∧
    art22ErstberichtsFristEingehalten 20260524 = true ∧
    art22ErstberichtsFristEingehalten 20260525 = false := ⟨rfl, rfl, rfl, rfl⟩

/-! ## Art. 24: Risikovorsorge großer Unternehmen (Schwellen, 14 Sektoren & Verwaltungsrat) -/

/-- Schwellenwerte des „großen Unternehmens“ nach Art. 2 Nr. 29 VO (EU) 2024/1252 (strikte
    Überschreitung `>` im unmittelbar vorausgehenden Geschäftsjahr mit Jahresabschluss). -/
def art2Nr29BeschaeftigteSchwelle : Nat := 500
def art2Nr29WeltweiterNettoumsatzSchwelleEur : Nat := 150_000_000

/-- Die 14 in Art. 24 Abs. 1 abschließend aufgezählten Herstellungsbereiche (enger als die
    allgemeine Definition „strategische Technologien“ in Art. 2 Nr. 30!). -/
inductive Art24Sektor where
  | batterienEnergiespeicherungUndElektromobilitaet
  | wasserstoffErzeugungUndNutzung
  | erneuerbareEnergienAusruestung
  | luftfahrzeuge
  | antriebsmotoren
  | waermepumpen
  | datenuebertragungUndSpeicherung
  | mobileElektronischeGeraete
  | additiveFertigung
  | robotik
  | drohnen
  | raketenwerfer
  | satelliten
  | fortgeschritteneChips
deriving DecidableEq, Repr

namespace Art24Sektor

def alle : List Art24Sektor :=
  [ batterienEnergiespeicherungUndElektromobilitaet, wasserstoffErzeugungUndNutzung,
    erneuerbareEnergienAusruestung, luftfahrzeuge, antriebsmotoren, waermepumpen,
    datenuebertragungUndSpeicherung, mobileElektronischeGeraete, additiveFertigung,
    robotik, drohnen, raketenwerfer, satelliten, fortgeschritteneChips ]

theorem alle_laenge : alle.length = 14 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (s : Art24Sektor) : s ∈ alle := by
  cases s <;> decide

end Art24Sektor

/-- Art. 2 Nr. 29: Erfüllt ein Unternehmen die kumulativen Größenkriterien eines „großen
    Unternehmens“ (`> 500` durchschnittliche Beschäftigte **und** `> 150 000 000 EUR`
    weltweiter Nettoumsatz im unmittelbar vorausgehenden Geschäftsjahr)? -/
def istGrossesUnternehmenArt2Nr29 (beschaeftigte : Option Nat)
    (weltweiterNettoumsatzEur : Option Nat) : Ergebnis :=
  ergebnisUnd (optionGroesserAls beschaeftigte art2Nr29BeschaeftigteSchwelle)
    (optionGroesserAls weltweiterNettoumsatzEur art2Nr29WeltweiterNettoumsatzSchwelleEur)

theorem istGrossesUnternehmenArt2Nr29_monoton {b₁ b₂ u₁ u₂ : Option Nat}
    (hb : optionNatInfoLe b₁ b₂) (hu : optionNatInfoLe u₁ u₂) :
    ergebnisInfoLe (istGrossesUnternehmenArt2Nr29 b₁ u₁)
      (istGrossesUnternehmenArt2Nr29 b₂ u₂) :=
  ergebnisUnd_monoton (optionGroesserAls_monoton _ hb) (optionGroesserAls_monoton _ hu)

-- Exakte beidseitige Grenzbeweise für Art. 2 Nr. 29 (`500` vs. `501`, `150 Mio.` vs. `150 Mio. + 1`):

theorem art2Nr29_grenze_beschaeftigte_500_nein :
    istGrossesUnternehmenArt2Nr29 (some 500) (some 150_000_001) = .nein := rfl

theorem art2Nr29_grenze_beschaeftigte_501_ja :
    istGrossesUnternehmenArt2Nr29 (some 501) (some 150_000_001) = .ja := rfl

theorem art2Nr29_grenze_umsatz_150Mio_nein :
    istGrossesUnternehmenArt2Nr29 (some 501) (some 150_000_000) = .nein := rfl

theorem art2Nr29_grenze_umsatz_150MioPlus1_ja :
    istGrossesUnternehmenArt2Nr29 (some 501) (some 150_000_001) = .ja := rfl

/-- Sachverhalt zur Prüfung der Risikovorsorgepflicht nach Art. 24 Abs. 1–6 VO (EU) 2024/1252. -/
structure RisikovorsorgeSachverhaltArt24 where
  datum : DatumZahl
  /-- Im Hoheitsgebiet eines Mitgliedstaats tätig (Art. 24 Abs. 1)? -/
  taetigInMitgliedstaat : Option Bool
  beschaeftigteVorjahr : Option Nat
  weltweiterNettoumsatzVorjahrEur : Option Nat
  /-- Verwendet das Unternehmen strategische Rohstoffe (Anhang I Abschnitt 1)? -/
  verwendetStrategischeRohstoffe : Option Bool
  /-- Stellt das Unternehmen Produkte in einem der 14 Sektoren des Art. 24 Abs. 1 her? -/
  inArt24Sektorenliste : Option Bool
  /-- Vom Mitgliedstaat gemäß Art. 24 Abs. 1 ermittelt (`some true` bei bestätigter Ermittlung,
      `some false` bei verneinter Ermittlung, `none` bei unbekanntem Ermittlungsstand → liefert
      bei materieller Erfassung ehrlich `.offen` in `risikobewertungPflichtigArt24`). -/
  vomMitgliedstaatErmittelt : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `RisikovorsorgeSachverhaltArt24` (bei gleichem `datum`). -/
def risikovorsorgeSachverhaltInfoLe (a b : RisikovorsorgeSachverhaltArt24) : Prop :=
  a.datum = b.datum ∧
  optionBoolInfoLe a.taetigInMitgliedstaat b.taetigInMitgliedstaat ∧
  optionNatInfoLe a.beschaeftigteVorjahr b.beschaeftigteVorjahr ∧
  optionNatInfoLe a.weltweiterNettoumsatzVorjahrEur b.weltweiterNettoumsatzVorjahrEur ∧
  optionBoolInfoLe a.verwendetStrategischeRohstoffe b.verwendetStrategischeRohstoffe ∧
  optionBoolInfoLe a.inArt24Sektorenliste b.inArt24Sektorenliste ∧
  optionBoolInfoLe a.vomMitgliedstaatErmittelt b.vomMitgliedstaatErmittelt

/-- Art. 24 Abs. 1: Wahrung der Erstermittlungsfrist der Mitgliedstaaten (`bis zum 24. Mai 2025`).
    Der 24. Mai 2025 ist das späteste Datum für die erste Ermittlung durch die Mitgliedstaaten,
    kein Geltungsbeginn der Pflicht. -/
def art24ErmittlungsfristEingehalten (datum : DatumZahl) : Bool :=
  datum ≤ stichtagExplorationUndArt24Ermittlung

/-- Art. 24 Abs. 1: Materielle Erfassung eines Unternehmens (Geltung ab Inkrafttreten `23. Mai 2024`,
    Tätigkeit in einem Mitgliedstaat, großes Unternehmen nach Art. 2 Nr. 29, Verwendung strategischer
    Rohstoffe, einer der 14 Herstellungsbereiche), unabhängig von der formellen Ermittlung durch
    den Mitgliedstaat. -/
def risikovorsorgeMateriellErfasstArt24 (s : RisikovorsorgeSachverhaltArt24) : Ergebnis :=
  if s.datum < stichtagInkrafttreten then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis s.taetigInMitgliedstaat)
      (ergebnisUnd (istGrossesUnternehmenArt2Nr29 s.beschaeftigteVorjahr s.weltweiterNettoumsatzVorjahrEur)
        (ergebnisUnd (optionBoolZuErgebnis s.verwendetStrategischeRohstoffe)
          (optionBoolZuErgebnis s.inArt24Sektorenliste)))

/-- Art. 24 Abs. 1–2: Unterliegt das Unternehmen der Pflicht zur mindestens dreijährlichen
    Lieferketten-Risikobewertung für strategische Rohstoffe (materielle Erfassung **und**
    Ermittlung durch den Mitgliedstaat nach Art. 24 Abs. 1; ein bereits vor Ablauf der
    Erstermittlungsfrist `24. Mai 2025` ermitteltes Unternehmen ist ab Inkrafttreten erfasst)? -/
def risikobewertungPflichtigArt24 (s : RisikovorsorgeSachverhaltArt24) : Ergebnis :=
  ergebnisUnd (risikovorsorgeMateriellErfasstArt24 s)
    (optionBoolZuErgebnis s.vomMitgliedstaatErmittelt)

theorem risikovorsorgeMateriellErfasstArt24_monoton {a b : RisikovorsorgeSachverhaltArt24}
    (h : risikovorsorgeSachverhaltInfoLe a b) :
    ergebnisInfoLe (risikovorsorgeMateriellErfasstArt24 a)
      (risikovorsorgeMateriellErfasstArt24 b) := by
  rcases h with ⟨hd, ht, hb, hu, hv, hs, _⟩
  unfold risikovorsorgeMateriellErfasstArt24
  rw [hd]
  split
  · exact ergebnisInfoLe_refl .nein
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ht)
      (ergebnisUnd_monoton (istGrossesUnternehmenArt2Nr29_monoton hb hu)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hv)
          (optionBoolZuErgebnis_monoton hs)))

theorem risikobewertungPflichtigArt24_monoton {a b : RisikovorsorgeSachverhaltArt24}
    (h : risikovorsorgeSachverhaltInfoLe a b) :
    ergebnisInfoLe (risikobewertungPflichtigArt24 a) (risikobewertungPflichtigArt24 b) :=
  ergebnisUnd_monoton (risikovorsorgeMateriellErfasstArt24_monoton h)
    (optionBoolZuErgebnis_monoton h.2.2.2.2.2.2)

/-- Gegenproben zu Art. 24 Abs. 1:
    1. Bereits vor Ablauf der Erstermittlungsfrist (`24. Mai 2025`) am `1. März 2025` ermittelte
       Unternehmen sind pflichtig (`.ja`), bei unbekannter Ermittlung ehrlich `.offen`.
    2. Weglassen von `vomMitgliedstaatErmittelt` ergibt exakt dasselbe Ergebnis wie explizites `none`
       (keine versteckte Unterstellung einer Ermittlung!). -/
theorem art24_ermittlungsfrist_und_default_none :
    let basisVorFrist : RisikovorsorgeSachverhaltArt24 :=
      { datum := 20250301
        taetigInMitgliedstaat := some true
        beschaeftigteVorjahr := some 600
        weltweiterNettoumsatzVorjahrEur := some 200_000_000
        verwendetStrategischeRohstoffe := some true
        inArt24Sektorenliste := some true }
    let basisNachFrist : RisikovorsorgeSachverhaltArt24 :=
      { basisVorFrist with datum := 20250601 }
    risikovorsorgeMateriellErfasstArt24 basisVorFrist = .ja ∧
    risikobewertungPflichtigArt24 { basisVorFrist with vomMitgliedstaatErmittelt := some true } = .ja ∧
    risikobewertungPflichtigArt24 basisVorFrist = .offen ∧
    risikobewertungPflichtigArt24 { basisVorFrist with vomMitgliedstaatErmittelt := none } = .offen ∧
    risikobewertungPflichtigArt24 basisNachFrist = .offen ∧
    risikobewertungPflichtigArt24 { basisNachFrist with vomMitgliedstaatErmittelt := none } = .offen ∧
    art24ErmittlungsfristEingehalten 20250524 = true ∧
    art24ErmittlungsfristEingehalten 20250525 = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 24 Abs. 2–4: Konformitätsprüfung einer durchgeführten Risikobewertung:
    * Turnus höchstens `3` Jahre (`jahreSeitLetzterBewertung ≤ 3`),
    * Kartierung + Einflussfaktorenanalyse + Anfälligkeitsbewertung (entweder auf Lieferantenbasis
      oder im Rückgriff auf Art.-20-Abs.-4-Dashboard / öffentliche Daten nach Art. 24 Abs. 3),
    * Bei erheblicher Anfälligkeit: Anstrengungen zur Risikominderung (Art. 24 Abs. 4). -/
def risikobewertungKonformArt24 (jahreSeitLetzterBewertung : Option Nat)
    (dreiElementeAufVerfuegbarerDatenbasisErfuellt : Option Bool)
    (erheblicheAnfaelligkeitFestgestellt : Option Bool)
    (minderungsAnstrengungenUnternommen : Option Bool) : Ergebnis :=
  let turnusOk := optionHoechstens jahreSeitLetzterBewertung 3
  let minderungOk :=
    ergebnisOder (optionBoolNichtZuErgebnis erheblicheAnfaelligkeitFestgestellt)
      (optionBoolZuErgebnis minderungsAnstrengungenUnternommen)
  ergebnisUnd turnusOk
    (ergebnisUnd (optionBoolZuErgebnis dreiElementeAufVerfuegbarerDatenbasisErfuellt) minderungOk)

theorem risikobewertungKonformArt24_monoton
    {j₁ j₂ : Option Nat} {e₁ e₂ a₁ a₂ m₁ m₂ : Option Bool}
    (hj : optionNatInfoLe j₁ j₂) (he : optionBoolInfoLe e₁ e₂)
    (ha : optionBoolInfoLe a₁ a₂) (hm : optionBoolInfoLe m₁ m₂) :
    ergebnisInfoLe (risikobewertungKonformArt24 j₁ e₁ a₁ m₁)
      (risikobewertungKonformArt24 j₂ e₂ a₂ m₂) :=
  ergebnisUnd_monoton (optionHoechstens_monoton 3 hj)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton he)
      (ergebnisOder_monoton (optionBoolNichtZuErgebnis_monoton ha) (optionBoolZuErgebnis_monoton hm)))

theorem art24_turnus_grenze_3_vs_4 :
    risikobewertungKonformArt24 (some 3) (some true) (some false) none = .ja ∧
    risikobewertungKonformArt24 (some 4) (some true) (some false) none = .nein := ⟨rfl, rfl⟩

/-- Art. 24 Abs. 5 vs. Abs. 6: Ist das Unternehmen zur Vorlage des Risikoberichts an seinen
    Verwaltungsrat **verpflichtet**?
    * Nach Art. 24 Abs. 5 (Unionsrecht) besteht lediglich eine Befugnis („können“).
    * Eine Rechtspflicht besteht nur, wenn der zuständige Mitgliedstaat von der Öffnungsklausel
      des Art. 24 Abs. 6 Gebrauch macht („Die Mitgliedstaaten können verlangen“)! -/
def verwaltungsratsVorlagePflichtigArt24 (s : RisikovorsorgeSachverhaltArt24)
    (mitgliedstaatVerlangtVorlageArt24Abs6 : Option Bool) : Ergebnis :=
  ergebnisUnd (risikobewertungPflichtigArt24 s)
    (optionBoolZuErgebnis mitgliedstaatVerlangtVorlageArt24Abs6)

theorem verwaltungsratsVorlagePflichtigArt24_monoton
    {a b : RisikovorsorgeSachverhaltArt24} {m₁ m₂ : Option Bool}
    (hs : risikovorsorgeSachverhaltInfoLe a b) (hm : optionBoolInfoLe m₁ m₂) :
    ergebnisInfoLe (verwaltungsratsVorlagePflichtigArt24 a m₁)
      (verwaltungsratsVorlagePflichtigArt24 b m₂) :=
  ergebnisUnd_monoton (risikobewertungPflichtigArt24_monoton hs) (optionBoolZuErgebnis_monoton hm)

/-- Art. 24 Abs. 5–6: Ohne mitgliedstaatliche Opt-in-Anordnung besteht trotz Pflicht nach Art. 24
    Abs. 2 **keine** Vorlagepflicht an den Verwaltungsrat. -/
theorem art24_abs5_6_kein_unionsweiter_verwaltungsratszwang (s : RisikovorsorgeSachverhaltArt24) :
    verwaltungsratsVorlagePflichtigArt24 s (some false) = .nein := by
  unfold verwaltungsratsVorlagePflichtigArt24
  cases risikobewertungPflichtigArt24 s <;> rfl

/-! ## Art. 25: Gemeinsame Beschaffung -/

/-- Art. 25 Abs. 1, 3–6: Ist ein Unternehmen zur Teilnahme am System für gemeinsame Beschaffung
    strategischer Rohstoffe zugelassen?
    * Sitz in der Union (Abs. 1, 4),
    * Bedarf an ausgewähltem strategischem Rohstoff oberhalb der Mindestmenge (Abs. 3),
    * Kein Ausschluss nach Art. 25 Abs. 6 wegen restriktiver Maßnahmen nach Art. 215 AEUV
      (unmittelbar, direkt/indirekt im Eigentum oder unter Kontrolle oder im Namen/auf Anweisung). -/
def teilnahmeGemeinsameBeschaffungArt25 (sitzInUnion : Option Bool)
    (erreichtMindestmenge : Option Bool) (betroffenVonArt215AeuvSanktion : Option Bool) :
    Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis sitzInUnion)
    (ergebnisUnd (optionBoolZuErgebnis erreichtMindestmenge)
      (optionBoolNichtZuErgebnis betroffenVonArt215AeuvSanktion))

theorem teilnahmeGemeinsameBeschaffungArt25_monoton
    {s₁ s₂ m₁ m₂ a₁ a₂ : Option Bool}
    (hs : optionBoolInfoLe s₁ s₂) (hm : optionBoolInfoLe m₁ m₂) (ha : optionBoolInfoLe a₁ a₂) :
    ergebnisInfoLe (teilnahmeGemeinsameBeschaffungArt25 s₁ m₁ a₁)
      (teilnahmeGemeinsameBeschaffungArt25 s₂ m₂ a₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hs)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hm) (optionBoolNichtZuErgebnis_monoton ha))

/-! ## Art. 26–27: Kreislaufwirtschaft & Mineralische Abfälle (inkl. DE/EN/FR-Beweismaßdivergenz) -/

/-- Art. 26 Abs. 2: Überprüfungszyklus der nationalen Kreislaufprogramme (`≤ 5` Jahre). -/
def kreislaufProgrammUeberpruefungsZyklusJahreArt26 : Nat := 5

/-- Lesart zur materiellen **Beweismaßdivergenz in Art. 27 Abs. 1 UAbs. 2** (Befreiung aktiver
    Betreiber mineralischer Abfallentsorgungseinrichtungen von der vorläufigen wirtschaftlichen
    Bewertung):
    * DE: „mit plausibel nachweisen können“ (abgesenktes Plausibilitätsmaß, grammatisch defekt);
    * EN: *„with a high degree of certainty“* / FR: *„avec un degré élevé de certitude“* (hohes
      Maß an Sicherheit). -/
inductive LesartArt27Abs1Befreiung where
  /-- Unionsrechtskonforme EN/FR-Lesart: hohes Maß an Sicherheit erforderlich. -/
  | enFrHoheSicherheit
  /-- Wörtliche DE-Lesart: bloße Plausibilität genügt. -/
  | deWortlautPlausibel
deriving DecidableEq, Repr

/-- Art. 27 Abs. 1 UAbs. 2: Ist ein Betreiber von der vorläufigen wirtschaftlichen Bewertung
    befreit, weil die mineralischen Abfälle keine technisch verwertbaren kritischen Rohstoffe
    enthalten? -/
def befreitVonAbfallBewertungArt27Abs1 (lesart : LesartArt27Abs1Befreiung := .enFrHoheSicherheit)
    (nachweisPlausibel : Option Bool) (nachweisHoheSicherheit : Option Bool) : Ergebnis :=
  match lesart with
  | .enFrHoheSicherheit => optionBoolZuErgebnis nachweisHoheSicherheit
  | .deWortlautPlausibel => optionBoolZuErgebnis nachweisPlausibel

theorem befreitVonAbfallBewertungArt27Abs1_monoton (l : LesartArt27Abs1Befreiung)
    {p₁ p₂ h₁ h₂ : Option Bool} (hp : optionBoolInfoLe p₁ p₂) (hh : optionBoolInfoLe h₁ h₂) :
    ergebnisInfoLe (befreitVonAbfallBewertungArt27Abs1 l p₁ h₁)
      (befreitVonAbfallBewertungArt27Abs1 l p₂ h₂) := by
  cases l with
  | enFrHoheSicherheit => exact optionBoolZuErgebnis_monoton hh
  | deWortlautPlausibel => exact optionBoolZuErgebnis_monoton hp

/-- Nachweis der materiellen DE-vs.-EN/FR-Divergenz in Art. 27 Abs. 1 UAbs. 2: Bei plausibler,
    aber nicht mit hohem Maß an Sicherheit geführter Nachweislage ist der Betreiber nach wörtlichem
    DE befreit (`.ja`), nach EN/FR jedoch **nicht** befreit (`.nein`). -/
theorem art27_abs1_beweismass_divergenz_de_vs_enfr :
    befreitVonAbfallBewertungArt27Abs1 .deWortlautPlausibel (some true) (some false) = .ja ∧
    befreitVonAbfallBewertungArt27Abs1 .enFrHoheSicherheit (some true) (some false) = .nein :=
  ⟨rfl, rfl⟩

/-! ## Art. 28–29: Dauermagnete — Kategorien, Gewichtsschwelle, Ausnahmen & Datums-Inversion -/

/-- Stand eines erforderlichen Durchführungs- oder delegierten Rechtsakts der Kommission
    (Art. 28 Abs. 2, Art. 29 Abs. 2, Art. 31 Abs. 1). -/
inductive SekundaerrechtStand where
  /-- Rechtsakt ist zum Prüfzeitpunkt noch nicht in Kraft getreten. -/
  | nochNichtInKraft
  /-- Rechtsakt ist am genannten Datum (`YYYYMMDD`) in Kraft getreten. -/
  | inKraftSeit (inkrafttreten : DatumZahl)
deriving DecidableEq, Repr

/-- Die 13 Produktkategorien des Art. 28 Abs. 1 VO (EU) 2024/1252, wobei leichte Verkehrsmittel
    (Art. 2 Nr. 44) entsprechend Art. 28 Abs. 10 / Art. 29 Abs. 6 präzise in typgenehmigte
    Fahrzeuge der Klasse L (späterer Stichtag) und sonstige leichte Verkehrsmittel wie E-Bikes
    und E-Scooter (allgemeiner Stichtag!) unterteilt werden. -/
inductive DauermagnetProdukt where
  | magnetresonanztomograf
  | windenergiegenerator
  | industrieroboter
  | kraftfahrzeug
  | leichtesVerkehrsmittelKlasseL
  | leichtesVerkehrsmittelNichtKlasseL
  | kuehlgenerator
  | waermepumpe
  | elektromotor
  | waschautomat
  | waeschetrockner
  | mikrowellengeraet
  | staubsauger
  | geschirrspueler
deriving DecidableEq, Repr

namespace DauermagnetProdukt

def alle : List DauermagnetProdukt :=
  [ magnetresonanztomograf, windenergiegenerator, industrieroboter, kraftfahrzeug,
    leichtesVerkehrsmittelKlasseL, leichtesVerkehrsmittelNichtKlasseL, kuehlgenerator,
    waermepumpe, elektromotor, waschautomat, waeschetrockner, mikrowellengeraet,
    staubsauger, geschirrspueler ]

theorem alle_laenge : alle.length = 14 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (p : DauermagnetProdukt) : p ∈ alle := by
  cases p <;> decide

/-- Fällt das Produkt unter die verzögerten Sondergruppen nach Art. 28 Abs. 10 & Art. 29 Abs. 6
    (Magnetresonanztomografen, Kraftfahrzeuge, typgenehmigte L-Klasse-Leichtfahrzeuge)?
    Beachte: Nicht typgenehmigte E-Bikes und E-Scooter (`leichtesVerkehrsmittelNichtKlasseL`)
    fallen **nicht** unter die Verzögerung! -/
def istSondergruppeArt28Abs10 : DauermagnetProdukt → Bool
  | .magnetresonanztomograf
  | .kraftfahrzeug
  | .leichtesVerkehrsmittelKlasseL => true
  | _ => false

end DauermagnetProdukt

/-- Die 4 in Art. 28 Abs. 1 Buchst. b aufgeführten Dauermagnet-Typen. -/
inductive DauermagnetTyp where
  /-- Ziff. i: Neodym-Eisen-Bor (NdFeB) — Art. 28 und Art. 29. -/
  | neodymEisenBor
  /-- Ziff. ii: Samarium-Kobalt (SmCo) — Art. 28 und Art. 29. -/
  | samariumKobalt
  /-- Ziff. iii: Aluminium-Nickel-Kobalt (AlNiCo) — Art. 28 und Art. 29. -/
  | aluminiumNickelKobalt
  /-- Ziff. iv: Ferrit — **nur** Art. 28, ausdrücklich **nicht** Art. 29! -/
  | ferrit
deriving DecidableEq, Repr

/-- Ist der Dauermagnet-Typ von Art. 29 Abs. 1 (Rezyklatanteil) erfasst? Nur Ziff. i–iii,
    **nicht** Ferrit (Ziff. iv)! -/
def DauermagnetTyp.erfasstVonArt29 : DauermagnetTyp → Bool
  | .ferrit => false
  | .neodymEisenBor | .samariumKobalt | .aluminiumNickelKobalt => true

/-- Die 8 in Art. 29 Abs. 1–3 aufgeführten Rezyklat-Elemente (beachte: Gadolinium `Gd` und Cer
    `Ce` aus Anhang I Buchst. n fehlen in Art. 29!). -/
inductive RezyklatElementArt29 where
  | neodym
  | dysprosium
  | praseodym
  | terbium
  | bor
  | samarium
  | nickel
  | kobalt
deriving DecidableEq, Repr

namespace RezyklatElementArt29

def alle : List RezyklatElementArt29 :=
  [ neodym, dysprosium, praseodym, terbium, bor, samarium, nickel, kobalt ]

theorem alle_laenge : alle.length = 8 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (e : RezyklatElementArt29) : e ∈ alle := by
  cases e <;> decide

end RezyklatElementArt29

/-- Gewichtsschwelle für die Rezyklatanteil-Pflicht nach Art. 29 Abs. 1 in Gramm
    (`0,2 kg = 200 g`; strikte Überschreitung `> 200 g` erforderlich!). -/
def art29GewichtsschwelleGramm : Nat := 200

/-- Gesetzliche Ausnahmen von Art. 28 (Abs. 8, 9, 11) und Art. 29 (Abs. 4, 5, 7).
    Alle drei Felder sind standardmäßig `none` (ungeklärt), damit nicht geprüfte Ausnahmen
    ehrlich `.offen` statt voreilig `.ja` liefern. -/
structure DauermagnetAusnahmeLage where
  /-- Art. 28 Abs. 9 / Art. 29 Abs. 5: In erster Linie für Verteidigungs- oder Raumfahrtanwendungen
      ausgelegt? (`none` bei unbekanntem Stand). -/
  primaerVerteidigungOderRaumfahrt : Option Bool := none
  /-- Art. 28 Abs. 11 / Art. 29 Abs. 7: Fahrzeug mit besonderer Zweckbestimmung, Mehrstufen-
      Typgenehmigungsteil (außer Basisfahrzeug) der Klassen N1–N3/M2–M3 oder Kleinserienfahrzeug?
      (`none` bei unbekanntem Stand). -/
  ausgenommenesSonderfahrzeug : Option Bool := none
  /-- Art. 28 Abs. 8 / Art. 29 Abs. 4: Bestehen vorrangige EU-Harmonisierungsrechtsvorschriften
      für das Produkt hinsichtlich der jeweiligen Dauermagnet-Anforderung? (`none` bei unbekanntem
      Stand). -/
  vorrangigeEuHarmonisierung : Option Bool := none
deriving DecidableEq, Repr

/-- Expliziter Sachverhalt ohne gesetzliche Dauermagnet-Ausnahme (alle drei Ausnahmen verneint). -/
def keineDauermagnetAusnahmeVorliegend : DauermagnetAusnahmeLage where
  primaerVerteidigungOderRaumfahrt := some false
  ausgenommenesSonderfahrzeug := some false
  vorrangigeEuHarmonisierung := some false

def dauermagnetAusnahmeInfoLe (a b : DauermagnetAusnahmeLage) : Prop :=
  optionBoolInfoLe a.primaerVerteidigungOderRaumfahrt b.primaerVerteidigungOderRaumfahrt ∧
  optionBoolInfoLe a.ausgenommenesSonderfahrzeug b.ausgenommenesSonderfahrzeug ∧
  optionBoolInfoLe a.vorrangigeEuHarmonisierung b.vorrangigeEuHarmonisierung

/-- Prüft, ob keine der Ausnahmen des Art. 28 Abs. 8, 9, 11 (bzw. Art. 29 Abs. 4, 5, 7) greift. -/
def keineDauermagnetAusnahme (a : DauermagnetAusnahmeLage) : Ergebnis :=
  ergebnisUnd (optionBoolNichtZuErgebnis a.primaerVerteidigungOderRaumfahrt)
    (ergebnisUnd (optionBoolNichtZuErgebnis a.ausgenommenesSonderfahrzeug)
      (optionBoolNichtZuErgebnis a.vorrangigeEuHarmonisierung))

theorem keineDauermagnetAusnahme_monoton {a b : DauermagnetAusnahmeLage}
    (h : dauermagnetAusnahmeInfoLe a b) :
    ergebnisInfoLe (keineDauermagnetAusnahme a) (keineDauermagnetAusnahme b) := by
  rcases h with ⟨h1, h2, h3⟩
  exact ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton h1)
    (ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton h2)
      (optionBoolNichtZuErgebnis_monoton h3))

/-- Art. 28 Abs. 1, 2 und 10: Zeitliche Geltung des Art. 28 für ein Produkt.
    * Allgemeine Produkte: `2 Jahre` nach Inkrafttreten der Art.-28-Abs.-2-DVO.
    * Sondergruppen (MRT, Kraftfahrzeuge, L-Klasse-Leichtfahrzeuge): starrer Stichtag
      `24. Mai 2029` (`stichtagDauermagneteSondergruppen`) gemäß dem Wortlaut des Art. 28 Abs. 10! -/
def art28ZeitlichAktiv (datum : DatumZahl) (produkt : DauermagnetProdukt)
    (dvoArt28Abs2 : Option SekundaerrechtStand) : Ergebnis :=
  if produkt.istSondergruppeArt28Abs10 then
    boolZuErgebnis (datum ≥ stichtagDauermagneteSondergruppen)
  else
    match dvoArt28Abs2 with
    | none => .offen
    | some .nochNichtInKraft => .nein
    | some (.inKraftSeit dInkraft) => boolZuErgebnis (datum ≥ plusJahre dInkraft 2)

/-- Art. 28 Abs. 1, 8–11: Besteht die **Etikettierungspflicht** nach Art. 28 Abs. 1?
    Gilt für alle 13 Produktkategorien nach zeitlichem Anwendungsbeginn, **auch wenn kein
    Dauermagnet enthalten ist** (Angabe auf dem Etikett, *ob* das Produkt einen oder mehrere
    Dauermagnete enthält). -/
def art28EtikettPflichtig (datum : DatumZahl) (produkt : DauermagnetProdukt)
    (dvoArt28Abs2 : Option SekundaerrechtStand) (ausnahmen : DauermagnetAusnahmeLage) : Ergebnis :=
  ergebnisUnd (art28ZeitlichAktiv datum produkt dvoArt28Abs2)
    (keineDauermagnetAusnahme ausnahmen)

theorem art28EtikettPflichtig_monoton (datum : DatumZahl) (p : DauermagnetProdukt)
    (dvo : Option SekundaerrechtStand) {a₁ a₂ : DauermagnetAusnahmeLage}
    (ha : dauermagnetAusnahmeInfoLe a₁ a₂) :
    ergebnisInfoLe (art28EtikettPflichtig datum p dvo a₁)
      (art28EtikettPflichtig datum p dvo a₂) :=
  ergebnisUnd_monoton (ergebnisInfoLe_refl _) (keineDauermagnetAusnahme_monoton ha)

/-- Art. 28 Abs. 3, 8–11: Besteht die **Datenträgerpflicht** nach Art. 28 Abs. 3?
    Gilt nur, wenn das Produkt mindestens einen Dauermagneten der Typen i–iv enthält
    (`enthaeltDauermagnetTypIbisIV`). Für erfasste Produkte ohne Dauermagnet entfällt der
    Datenträger nach Abs. 3 (`.nein`), während das Etikett nach Abs. 1 (`art28EtikettPflichtig`)
    weiterhin erforderlich ist! -/
def art28DatentraegerPflichtig (datum : DatumZahl) (produkt : DauermagnetProdukt)
    (dvoArt28Abs2 : Option SekundaerrechtStand) (enthaeltDauermagnetTypIbisIV : Option Bool)
    (ausnahmen : DauermagnetAusnahmeLage) : Ergebnis :=
  ergebnisUnd (art28ZeitlichAktiv datum produkt dvoArt28Abs2)
    (ergebnisUnd (optionBoolZuErgebnis enthaeltDauermagnetTypIbisIV)
      (keineDauermagnetAusnahme ausnahmen))

theorem art28DatentraegerPflichtig_monoton (datum : DatumZahl) (p : DauermagnetProdukt)
    (dvo : Option SekundaerrechtStand) {m₁ m₂ : Option Bool}
    {a₁ a₂ : DauermagnetAusnahmeLage}
    (hm : optionBoolInfoLe m₁ m₂) (ha : dauermagnetAusnahmeInfoLe a₁ a₂) :
    ergebnisInfoLe (art28DatentraegerPflichtig datum p dvo m₁ a₁)
      (art28DatentraegerPflichtig datum p dvo m₂ a₂) :=
  ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hm) (keineDauermagnetAusnahme_monoton ha))

/-- Gegenproben zu Art. 28 Abs. 1 vs. Abs. 3 und Default-Ausnahmen (`none`):
    1. Eine erfasste Wärmepumpe ohne Dauermagnet ist etikettierungspflichtig (`.ja`), aber
       **nicht** datenträgerpflichtig (`.nein`).
    2. Ungeklärte Ausnahmen (`{}` = dreimal `none`) liefern bei aktivem Stichtag ehrlich `.offen`
       für Etikett und Datenträger. -/
theorem art28_etikett_vs_datentraeger_und_default_none :
    let d := 20280901
    let dvo := some (SekundaerrechtStand.inKraftSeit 20260101)
    art28EtikettPflichtig d .waermepumpe dvo keineDauermagnetAusnahmeVorliegend = .ja ∧
    art28DatentraegerPflichtig d .waermepumpe dvo (some false) keineDauermagnetAusnahmeVorliegend = .nein ∧
    art28EtikettPflichtig d .waermepumpe dvo {} = .offen ∧
    art28DatentraegerPflichtig d .waermepumpe dvo (some true) {} = .offen :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Befund-Theorem (Datums-Inversion in Art. 28 Abs. 10):**
    Tritt die (seit `24. 11. 2025` überfällige) Durchführungsverordnung nach Art. 28 Abs. 2
    erst nach dem `24. Mai 2027` in Kraft (z. B. am `1. 7. 2027` oder noch gar nicht am
    `24. 5. 2029`), so werden die eigentlich länger verschonten Sondergruppen (MRT, Kraftfahrzeuge,
    L-Klasse-Leichtfahrzeuge) am `24. Mai 2029` bereits von Art. 28 erfasst (`.ja`), während
    reguläre Produkte (z. B. Windenergiegeneratoren oder Waschautomaten) noch `.nein` liefern! -/
theorem art28_datumsInversion_sondergruppeVorAllgemein :
    let d := stichtagDauermagneteSondergruppen
    art28ZeitlichAktiv d .kraftfahrzeug (some (.inKraftSeit 20270701)) = .ja ∧
    art28ZeitlichAktiv d .windenergiegenerator (some (.inKraftSeit 20270701)) = .nein ∧
    art28ZeitlichAktiv d .magnetresonanztomograf (some .nochNichtInKraft) = .ja ∧
    art28ZeitlichAktiv d .waschautomat (some .nochNichtInKraft) = .nein := by
  decide

/-- Art. 28 Abs. 7: Mindestverfügbarkeit der Datenträger-Informationen in Jahren
    (`typischeLebensdauerJahre + 10`, auch nach Insolvenz, Liquidation oder Tätigkeitseinstellung). -/
def art28MindestVerfuegbarkeitJahre (typischeLebensdauerJahre : Nat) : Nat :=
  typischeLebensdauerJahre + 10

/-- Art. 29 Abs. 1, 2 und 6: Zeitliche Geltung der Rezyklatanteil-Offenlegungspflicht nach Art. 29.
    * Allgemeine Produkte: `max 20270524 (delVO + 2 Jahre)`.
    * Sondergruppen (MRT, Kraftfahrzeuge, L-Klasse-Leichtfahrzeuge): `delVO + 5 Jahre`. -/
def art29ZeitlichAktiv (datum : DatumZahl) (produkt : DauermagnetProdukt)
    (delVoArt29Abs2 : Option SekundaerrechtStand) : Ergebnis :=
  match delVoArt29Abs2 with
  | none => .offen
  | some .nochNichtInKraft => .nein
  | some (.inKraftSeit dInkraft) =>
    let start :=
      if produkt.istSondergruppeArt28Abs10 then
        plusJahre dInkraft 5
      else
        max stichtagListenPruefungUndRezyklatFruehestens (plusJahre dInkraft 2)
    boolZuErgebnis (datum ≥ start)

/-- Kontrast-Theorem zu Art. 28 Abs. 10: Bei Art. 29 Abs. 6 (`delVO + 5 Jahre`) tritt für jede
    nach Inkrafttreten der CRMA-VO (`≥ 20240523`) erlassene DelVO **keine** Datums-Inversion ein:
    Der Stichtag der Sondergruppen liegt stets strikt hinter dem allgemeinen Stichtag! -/
theorem art29_keineDatumsInversion (dInkraft : Nat) (h : dInkraft ≥ stichtagInkrafttreten) :
    max stichtagListenPruefungUndRezyklatFruehestens (plusJahre dInkraft 2) <
      plusJahre dInkraft 5 := by
  have h0 : 20240523 ≤ dInkraft := h
  have h2 : plusJahre dInkraft 2 ≤ dInkraft + 20000 := (plusJahre_schranken dInkraft 2).2
  have h5 : dInkraft + 50000 - 1 ≤ plusJahre dInkraft 5 := (plusJahre_schranken dInkraft 5).1
  change max 20270524 (plusJahre dInkraft 2) < plusJahre dInkraft 5
  exact Nat.max_lt.mpr
    ⟨Nat.lt_of_lt_of_le (by omega) h5,
     Nat.lt_of_le_of_lt h2 (Nat.lt_of_lt_of_le (by omega) h5)⟩

/-- Art. 29 Abs. 1, 4–7: Besteht die Pflicht zur öffentlichen Angabe des Rezyklatanteils der
    8 Elemente auf einer frei zugänglichen Website?
    Voraussetzungen:
    * Zeitlich aktiv nach Abs. 1 / Abs. 6,
    * Magnettyp gehört zu Ziff. i, ii oder iii (**nicht** Ferrit!),
    * Gesamtgewicht aller erfassten Dauermagnete im Produkt **übersteigt `0,2 kg` (`> 200 g`)**,
    * Keine Ausnahme nach Abs. 4, 5 oder 7. -/
def art29RezyklatOffenlegungPflichtig (datum : DatumZahl) (produkt : DauermagnetProdukt)
    (delVoArt29Abs2 : Option SekundaerrechtStand) (magnetTyp : DauermagnetTyp)
    (gesamtGewichtGramm : Option Nat) (ausnahmen : DauermagnetAusnahmeLage) : Ergebnis :=
  ergebnisUnd (art29ZeitlichAktiv datum produkt delVoArt29Abs2)
    (ergebnisUnd (boolZuErgebnis magnetTyp.erfasstVonArt29)
      (ergebnisUnd (optionGroesserAls gesamtGewichtGramm art29GewichtsschwelleGramm)
        (keineDauermagnetAusnahme ausnahmen)))

theorem art29RezyklatOffenlegungPflichtig_monoton (datum : DatumZahl) (p : DauermagnetProdukt)
    (delVo : Option SekundaerrechtStand) (typ : DauermagnetTyp)
    {g₁ g₂ : Option Nat} {a₁ a₂ : DauermagnetAusnahmeLage}
    (hg : optionNatInfoLe g₁ g₂) (ha : dauermagnetAusnahmeInfoLe a₁ a₂) :
    ergebnisInfoLe (art29RezyklatOffenlegungPflichtig datum p delVo typ g₁ a₁)
      (art29RezyklatOffenlegungPflichtig datum p delVo typ g₂ a₂) :=
  ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    (ergebnisUnd_monoton (ergebnisInfoLe_refl _)
      (ergebnisUnd_monoton (optionGroesserAls_monoton _ hg) (keineDauermagnetAusnahme_monoton ha)))

-- Beidseitige Grenzbeweise für Art. 29 Abs. 1 (`200 g` vs. `201 g`, Ferrit-Ausschluss, L-Klasse-Spaltung):

theorem art29_grenze_gewicht_200g_vs_201g :
    let d := 20290101
    let delVo := some (SekundaerrechtStand.inKraftSeit 20260601)
    let ausn : DauermagnetAusnahmeLage := keineDauermagnetAusnahmeVorliegend
    art29RezyklatOffenlegungPflichtig d .waermepumpe delVo .neodymEisenBor (some 200) ausn = .nein ∧
    art29RezyklatOffenlegungPflichtig d .waermepumpe delVo .neodymEisenBor (some 201) ausn = .ja ∧
    art29RezyklatOffenlegungPflichtig d .waermepumpe delVo .neodymEisenBor (some 201) {} = .offen :=
  ⟨rfl, rfl, rfl⟩

theorem art29_ferrit_stets_ausgenommen (d : DatumZahl) (p : DauermagnetProdukt)
    (delVo : Option SekundaerrechtStand) (g : Option Nat) (a : DauermagnetAusnahmeLage) :
    art29RezyklatOffenlegungPflichtig d p delVo .ferrit g a = .nein := by
  unfold art29RezyklatOffenlegungPflichtig
  simp only [DauermagnetTyp.erfasstVonArt29, boolZuErgebnis]
  cases art29ZeitlichAktiv d p delVo <;> rfl

/-- E-Bike (`leichtesVerkehrsmittelNichtKlasseL`) unterliegt bereits ab `delVO + 2 Jahre` Art. 29,
    während ein typgenehmigtes L-Klasse-Fahrzeug (`leichtesVerkehrsmittelKlasseL`) erst ab
    `delVO + 5 Jahre` erfasst wird! -/
theorem art29_lmt_spaltung_ebike_vor_klasseL :
    let d := 20290101
    let delVo := some (SekundaerrechtStand.inKraftSeit 20260601)
    let ausn : DauermagnetAusnahmeLage := keineDauermagnetAusnahmeVorliegend
    art29RezyklatOffenlegungPflichtig d .leichtesVerkehrsmittelNichtKlasseL delVo .neodymEisenBor
      (some 350) ausn = .ja ∧
    art29RezyklatOffenlegungPflichtig d .leichtesVerkehrsmittelKlasseL delVo .neodymEisenBor
      (some 350) ausn = .nein :=
  ⟨rfl, rfl⟩

/-! ## Art. 30–34: Zertifizierungssysteme, Ökologischer Fußabdruck & Konformität -/

/-- Art. 30 Abs. 3 UAbs. 2 & Anhang IV Nr. 1 Buchst. a–d: Die 4 zwingenden Mindestvoraussetzungen
    für die Anerkennung eines Nachhaltigkeits-Zertifizierungssystems durch die Kommission. -/
structure ZertifizierungsSystemLageArt30 where
  /-- Anhang IV Nr. 1 Buchst. a: Offen, fair, diskriminierungsfrei und Multi-Stakeholder-Governance. -/
  offenUndMultiStakeholder : Option Bool
  /-- Anhang IV Nr. 1 Buchst. b: Objektive, unabhängige, normbasierte Überprüfung. -/
  objektiveUnabhaengigePruefung : Option Bool
  /-- Anhang IV Nr. 1 Buchst. c: Kompetenz und Unabhängigkeit der Prüfstellen gesichert. -/
  pruefstellenKompetenzUndUnabhaengigkeit : Option Bool
  /-- Anhang IV Nr. 1 Buchst. d: Standortbezogener Prüfbericht vorgeschrieben. -/
  standortbezogenerPruefbericht : Option Bool
deriving DecidableEq, Repr

def zertifizierungsSystemInfoLe (a b : ZertifizierungsSystemLageArt30) : Prop :=
  optionBoolInfoLe a.offenUndMultiStakeholder b.offenUndMultiStakeholder ∧
  optionBoolInfoLe a.objektiveUnabhaengigePruefung b.objektiveUnabhaengigePruefung ∧
  optionBoolInfoLe a.pruefstellenKompetenzUndUnabhaengigkeit b.pruefstellenKompetenzUndUnabhaengigkeit ∧
  optionBoolInfoLe a.standortbezogenerPruefbericht b.standortbezogenerPruefbericht

/-- Art. 30 Abs. 2–3: Erfüllt ein Zertifizierungssystem die zwingenden Anerkennungsvoraussetzungen
    nach Anhang IV Nr. 1 Buchst. a–d? -/
def zertifizierungsSystemAnerkennungsfaehigArt30 (z : ZertifizierungsSystemLageArt30) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis z.offenUndMultiStakeholder)
    (ergebnisUnd (optionBoolZuErgebnis z.objektiveUnabhaengigePruefung)
      (ergebnisUnd (optionBoolZuErgebnis z.pruefstellenKompetenzUndUnabhaengigkeit)
        (optionBoolZuErgebnis z.standortbezogenerPruefbericht)))

theorem zertifizierungsSystemAnerkennungsfaehigArt30_monoton {a b : ZertifizierungsSystemLageArt30}
    (h : zertifizierungsSystemInfoLe a b) :
    ergebnisInfoLe (zertifizierungsSystemAnerkennungsfaehigArt30 a)
      (zertifizierungsSystemAnerkennungsfaehigArt30 b) := by
  rcases h with ⟨h1, h2, h3, h4⟩
  exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h2)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h3) (optionBoolZuErgebnis_monoton h4)))

/-- Art. 30 Abs. 7: Maximale Abhilfefrist bei Mängeln eines anerkannten Systems (`12` Monate). -/
def abhilfeFristKonformArt30Abs7 (monate : Nat) : Bool :=
  monate ≤ 12

theorem art30_abs7_grenzen :
    abhilfeFristKonformArt30Abs7 12 = true ∧ abhilfeFristKonformArt30Abs7 13 = false := ⟨rfl, rfl⟩

/-- Art. 31 Abs. 1 & 6: Besteht beim Inverkehrbringen die Pflicht zur Bereitstellung einer
    Erklärung zum ökologischen Fußabdruck?
    * Nur für kritische Rohstoffe (einschl. verarbeiteter/rezyklierter), für die die Kommission
      Berechnungs- und Überprüfungsvorschriften nach Art. 31 Abs. 1 erlassen hat;
    * **Gilt ausdrücklich NICHT für kritische Rohstoffe, die in Zwischen- oder Endprodukten
      enthalten sind** (Art. 31 Abs. 6 UAbs. 2)! -/
def oekologischerFussabdruckPflichtigArt31 (datum : DatumZahl)
    (delVoArt31Abs1FuerRohstoff : Option SekundaerrechtStand)
    (inZwischenOderEndproduktEnthalten : Option Bool) : Ergebnis :=
  let delVoAktiv : Ergebnis :=
    match delVoArt31Abs1FuerRohstoff with
    | none => .offen
    | some .nochNichtInKraft => .nein
    | some (.inKraftSeit dInkraft) => boolZuErgebnis (datum ≥ dInkraft)
  ergebnisUnd delVoAktiv (optionBoolNichtZuErgebnis inZwischenOderEndproduktEnthalten)

theorem oekologischerFussabdruckPflichtigArt31_monoton (datum : DatumZahl)
    (delVo : Option SekundaerrechtStand) {z₁ z₂ : Option Bool} (hz : optionBoolInfoLe z₁ z₂) :
    ergebnisInfoLe (oekologischerFussabdruckPflichtigArt31 datum delVo z₁)
      (oekologischerFussabdruckPflichtigArt31 datum delVo z₂) :=
  ergebnisUnd_monoton (ergebnisInfoLe_refl _) (optionBoolNichtZuErgebnis_monoton hz)

theorem art31_abs6_endprodukt_stets_ausgenommen (d : DatumZahl)
    (delVo : Option SekundaerrechtStand) :
    oekologischerFussabdruckPflichtigArt31 d delVo (some true) = .nein := by
  unfold oekologischerFussabdruckPflichtigArt31
  simp only [optionBoolNichtZuErgebnis]
  cases delVo with
  | none => rfl
  | some s =>
    cases s with
    | nochNichtInKraft => rfl
    | inKraftSeit dInkraft =>
      dsimp only
      cases boolZuErgebnis (decide (d ≥ dInkraft)) <;> rfl

/-- Art. 31 Abs. 1: Mindestzahl der in den Berechnungsvorschriften anzugebenden relevantesten
    Umweltauswirkungskategorien (`≥ 3`, einschließlich Treibhausgasemissionen). -/
def fussabdruckKategorienKonformArt31Abs1 (anzahlKategorien : Nat)
    (enthaeltTreibhausgasemissionen : Bool) : Bool :=
  anzahlKategorien ≥ 3 && enthaeltTreibhausgasemissionen

/-- Art. 32 Abs. 2: Kumulative Anforderungen an das sichtbare Messeschild beim Ausstellen
    nichtkonformer Produkte oder kritischer Rohstoffe auf Messen, Ausstellungen oder Vorführungen
    (Sichtbarkeit des Schildes sowie beide gesetzlichen Hinweise). -/
structure MesseSchildArt32Abs2 where
  /-- Art. 32 Abs. 2: Ein sichtbares Schild ist angebracht („sofern ein sichtbares Schild
      deutlich darauf hinweist“). -/
  schildSichtbar : Option Bool := none
  /-- Deutlicher Hinweis, dass die Produkte oder kritischen Rohstoffe der CRMA-VO nicht entsprechen. -/
  hinweisAufNichtkonformitaet : Option Bool := none
  /-- Deutlicher Hinweis, dass sie erst auf dem Markt bereitgestellt werden dürfen, wenn ihre
      Konformität mit der CRMA-VO hergestellt ist. -/
  hinweisBereitstellungErstNachKonformitaet : Option Bool := none
deriving DecidableEq, Repr

def messeSchildArt32Abs2InfoLe (a b : MesseSchildArt32Abs2) : Prop :=
  optionBoolInfoLe a.schildSichtbar b.schildSichtbar ∧
  optionBoolInfoLe a.hinweisAufNichtkonformitaet b.hinweisAufNichtkonformitaet ∧
  optionBoolInfoLe a.hinweisBereitstellungErstNachKonformitaet
    b.hinweisBereitstellungErstNachKonformitaet

/-- Art. 32 Abs. 2: Zulässigkeit des Ausstellens von Produkten mit Dauermagneten oder kritischen
    Rohstoffen auf Messen, Ausstellungen oder Vorführungen (entweder konform oder vollständiges
    sichtbares Schild mit beiden gesetzlichen Hinweisen). -/
def messeAusstellungZulaessigArt32Abs2 (istKonform : Option Bool)
    (schild : MesseSchildArt32Abs2) : Ergebnis :=
  ergebnisOder (optionBoolZuErgebnis istKonform)
    (ergebnisUnd (optionBoolZuErgebnis schild.schildSichtbar)
      (ergebnisUnd (optionBoolZuErgebnis schild.hinweisAufNichtkonformitaet)
        (optionBoolZuErgebnis schild.hinweisBereitstellungErstNachKonformitaet)))

theorem messeAusstellungZulaessigArt32Abs2_monoton {k₁ k₂ : Option Bool}
    {s₁ s₂ : MesseSchildArt32Abs2}
    (hk : optionBoolInfoLe k₁ k₂) (hs : messeSchildArt32Abs2InfoLe s₁ s₂) :
    ergebnisInfoLe (messeAusstellungZulaessigArt32Abs2 k₁ s₁)
      (messeAusstellungZulaessigArt32Abs2 k₂ s₂) := by
  rcases hs with ⟨hSichtbar, h1, h2⟩
  exact ergebnisOder_monoton (optionBoolZuErgebnis_monoton hk)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hSichtbar)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1) (optionBoolZuErgebnis_monoton h2)))

theorem art32_abs2_messeschild_kumulativ :
    messeAusstellungZulaessigArt32Abs2 (some false)
      { schildSichtbar := some false
        hinweisAufNichtkonformitaet := some true
        hinweisBereitstellungErstNachKonformitaet := some true } = .nein ∧
    messeAusstellungZulaessigArt32Abs2 (some false)
      { schildSichtbar := none
        hinweisAufNichtkonformitaet := some true
        hinweisBereitstellungErstNachKonformitaet := some true } = .offen ∧
    messeAusstellungZulaessigArt32Abs2 (some false)
      { schildSichtbar := some true
        hinweisAufNichtkonformitaet := some true
        hinweisBereitstellungErstNachKonformitaet := some false } = .nein ∧
    messeAusstellungZulaessigArt32Abs2 (some false)
      { schildSichtbar := some true
        hinweisAufNichtkonformitaet := some true
        hinweisBereitstellungErstNachKonformitaet := none } = .offen ∧
    messeAusstellungZulaessigArt32Abs2 (some false)
      { schildSichtbar := some true
        hinweisAufNichtkonformitaet := some true
        hinweisBereitstellungErstNachKonformitaet := some true } = .ja ∧
    messeAusstellungZulaessigArt32Abs2 (some true) {} = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 79 Abs. 1 ESPR (`VO (EU) 2024/1781`): Aufhebung der RL 2009/125/EG mit Wirkung vom
    `18. Juli 2024` (vorbehaltlich der Übergangsfortgeltung nach Art. 79 Abs. 1 Buchst. a–b und
    der Verweisumleitung nach Art. 79 Abs. 3 i. V. m. Anhang VIII ESPR). -/
def stichtagEsprAufhebungRL2009_125 : DatumZahl := 20240718

/-- Anzuwendendes Konformitätsregime nach Art. 33 Abs. 1–3, Art. 40–41 CRMA sowie Art. 79 Abs. 1,
    Abs. 3 und Anhang VIII ESPR (`VO (EU) 2024/1781`). -/
inductive KonformitaetsRegimeArt33 where
  /-- Art. 33 Abs. 3: Fahrzeug mit Typgenehmigung nach VO (EU) 2018/858 oder VO (EU) Nr. 168/2013
      — Art. 33 (EU-Konformitätserklärung/CE) gilt **nicht**; Durchsetzung ab `24. 5. 2029` über
      Typgenehmigungsrecht (Art. 40–41). -/
  | typgenehmigungStattArt33
  /-- Art. 33 Abs. 2 Hs. 1 vor dem `18. 7. 2024`: Nur Art. 28 anwendbar → Verfahren nach
      Anhang IV RL 2009/125/EG (vor Aufhebung durch ESPR). -/
  | anhangIV_RL2009_125_vorEspr
  /-- Art. 33 Abs. 2 Hs. 1 i. V. m. Art. 79 Abs. 1 Buchst. a–b ESPR (ab `18. 7. 2024`): Nur Art. 28
      anwendbar und Übergangsfortgeltung nach Art. 79 Abs. 1 ESPR einschlägig → Fortgeltung von
      Anhang IV RL 2009/125/EG. -/
  | anhangIV_RL2009_125_uebergangArt79Abs1Espr
  /-- Art. 33 Abs. 2 Hs. 1 i. V. m. Art. 79 Abs. 3 & Anhang VIII ESPR (ab `18. 7. 2024`): Nur Art. 28
      anwendbar ohne Übergangsfortgeltung nach Art. 79 Abs. 1 ESPR → Bezugnahme auf Anhang IV
      RL 2009/125/EG gilt gemäß Entsprechungstabelle (Anhang VIII ESPR) als Bezugnahme auf
      **Anhang IV ESPR**. -/
  | anhangIV_ESPR_viaArt79Abs3UndAnhangVIII
  /-- Ab `18. 7. 2024`, nur Art. 28 anwendbar, aber Übergangsfortgeltung nach Art. 79 Abs. 1 ESPR
      ungeklärt (`none`) → Regimewahl zwischen Anhang IV RL 2009/125/EG und Anhang IV ESPR offen. -/
  | offenUebergangArt79Espr
  /-- Anwendbarkeit von Art. 28 und/oder Art. 29 ist `.offen`, sodass das Konformitätsregime nach
      Art. 33 noch nicht zwischen `.nichtErfasst`, Anhang IV (RL 2009/125/EG bzw. ESPR) und dem
      Modul gemäß Art.-29-Abs.-2-DelVO entschieden werden kann. -/
  | offenAnwendbarkeitArt28_29
  /-- Art. 33 Abs. 1–2 Hs. 2 i. V. m. Art. 29 Abs. 2: Art. 29 anwendbar (typischerweise kumulativ
      mit Art. 28; auch bei eigenständiger Erfassung nach Art. 33 Abs. 1 über Art. 29) → Modul
      gemäß Art.-29-Abs.-2-DelVO. -/
  | modulNachArt29Abs2DelVO
  /-- Weder Art. 28 noch Art. 29 anwendbar. -/
  | nichtErfasst
deriving DecidableEq, Repr

/-- Art. 33 Abs. 1–3 CRMA i. V. m. Art. 79 Abs. 1, Abs. 3 & Anhang VIII ESPR:
    Bestimmt das einschlägige Konformitätsbewertungsregime unter Bewahrung dreiwertiger
    Ungewissheit (`.offen`) für Art. 28 und Art. 29. -/
def bestimmeKonformitaetsRegimeArt33 (datum : DatumZahl)
    (typgenehmigung2018_858Oder168_2013 : Bool)
    (art28Gilt : Ergebnis) (art29Gilt : Ergebnis)
    (esprUebergangsFortgeltungArt79Abs1 : Option Bool := none) : KonformitaetsRegimeArt33 :=
  if typgenehmigung2018_858Oder168_2013 then
    .typgenehmigungStattArt33
  else
    match art29Gilt with
    | .ja => .modulNachArt29Abs2DelVO
    | .offen => .offenAnwendbarkeitArt28_29
    | .nein =>
      match art28Gilt with
      | .ja =>
        if datum < stichtagEsprAufhebungRL2009_125 then
          .anhangIV_RL2009_125_vorEspr
        else
          match esprUebergangsFortgeltungArt79Abs1 with
          | some true => .anhangIV_RL2009_125_uebergangArt79Abs1Espr
          | some false => .anhangIV_ESPR_viaArt79Abs3UndAnhangVIII
          | none => .offenUebergangArt79Espr
      | .offen => .offenAnwendbarkeitArt28_29
      | .nein => .nichtErfasst

theorem art33_abs3_typgenehmigte_fahrzeuge_ausgenommen :
    bestimmeKonformitaetsRegimeArt33 20280901 true .ja .ja (some false) = .typgenehmigungStattArt33 ∧
    bestimmeKonformitaetsRegimeArt33 20240717 false .ja .nein none = .anhangIV_RL2009_125_vorEspr ∧
    bestimmeKonformitaetsRegimeArt33 20240718 false .ja .nein (some true) =
      .anhangIV_RL2009_125_uebergangArt79Abs1Espr ∧
    bestimmeKonformitaetsRegimeArt33 20240718 false .ja .nein (some false) =
      .anhangIV_ESPR_viaArt79Abs3UndAnhangVIII ∧
    bestimmeKonformitaetsRegimeArt33 20240718 false .ja .nein none = .offenUebergangArt79Espr ∧
    bestimmeKonformitaetsRegimeArt33 20280901 false .ja .ja (some false) = .modulNachArt29Abs2DelVO ∧
    bestimmeKonformitaetsRegimeArt33 20280901 false .nein .nein none = .nichtErfasst ∧
    bestimmeKonformitaetsRegimeArt33 20280901 false .offen .nein (some false) =
      .offenAnwendbarkeitArt28_29 ∧
    bestimmeKonformitaetsRegimeArt33 20280901 false .nein .offen (some false) =
      .offenAnwendbarkeitArt28_29 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Auslegungsfrage zu **Art. 44 Abs. 5** (Korrekturmaßnahmen-Prüfauftrag bei drohender Verfehlung
    der Art.-5-Ziele): DE/EN/FR knüpfen wörtlich an den Prognosebericht nach **Abs. 1**
    (Berichtsfrist `24. 11. 2025`, veröffentlicht als `COM(2026) 631` vom `8. 12. 2026`) an, was
    zur vorausschauenden Bewertung passt; offen bleibt im Wortlaut allein, ob der Prüfauftrag nach
    den späteren dreijährlichen Fortschrittsberichten gemäß **Abs. 2** (Berichtsfrist `24. 5. 2027`
    ff.) wiederholt wird. -/
inductive LesartArt44Abs5Bericht where
  | wortlautAbsatz1Prognose2025
  | teleologischAbsatz2Fortschrittsbericht2027ff
deriving DecidableEq, Repr

/-- Gesetzliche **Berichtsfristen** zu Art. 44 Abs. 1 (`20251124`, Bericht veröffentlicht als
    `COM(2026) 631` vom `8. 12. 2026`) und Art. 44 Abs. 2 (`20270524`).
    Dies sind ausdrücklich nur die jeweiligen Berichtsfristen — **nicht** der materielle Auslöser
    des Prüfauftrags nach Art. 44 Abs. 5 (hierfür siehe `art44Abs5KorrekturPruefauftragAusgeloest`). -/
def art44BerichtsFristStichtag : LesartArt44Abs5Bericht → DatumZahl
  | .wortlautAbsatz1Prognose2025 => stichtagSechsFristenR01 .konsolidiertNachR01
  | .teleologischAbsatz2Fortschrittsbericht2027ff => stichtagListenPruefungUndRezyklatFruehestens

theorem art44_berichtsfrist_stichtag_unterschied :
    art44BerichtsFristStichtag .wortlautAbsatz1Prognose2025 = 20251124 ∧
    art44BerichtsFristStichtag .teleologischAbsatz2Fortschrittsbericht2027ff = 20270524 :=
  ⟨rfl, rfl⟩

/-- Art. 44 Abs. 5: Materieller Auslöser des Korrekturmaßnahmen-Prüfauftrags (getrennt von den
    bloßen Berichtsfristen nach Abs. 1/2): Gelangt die Kommission auf der Grundlage des vorgelegten
    Berichts zu dem Schluss, dass die Union die Ziele des Art. 5 voraussichtlich nicht erreichen
    wird, muss sie bewerten, ob es durchführbar und verhältnismäßig ist, Maßnahmen vorzuschlagen. -/
def art44Abs5KorrekturPruefauftragAusgeloest
    (berichtVorgelegt : Option Bool)
    (zielverfehlungWahrscheinlichAufGrundlageBericht : Option Bool) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis berichtVorgelegt)
    (optionBoolZuErgebnis zielverfehlungWahrscheinlichAufGrundlageBericht)

theorem art44Abs5KorrekturPruefauftragAusgeloest_monoton
    {b₁ b₂ z₁ z₂ : Option Bool}
    (hb : optionBoolInfoLe b₁ b₂) (hz : optionBoolInfoLe z₁ z₂) :
    ergebnisInfoLe (art44Abs5KorrekturPruefauftragAusgeloest b₁ z₁)
      (art44Abs5KorrekturPruefauftragAusgeloest b₂ z₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hb) (optionBoolZuErgebnis_monoton hz)

theorem art44_abs5_korrekturpruefauftrag_ausloeser :
    art44Abs5KorrekturPruefauftragAusgeloest (some true) (some true) = .ja ∧
    art44Abs5KorrekturPruefauftragAusgeloest (some true) (some false) = .nein ∧
    art44Abs5KorrekturPruefauftragAusgeloest (some true) none = .offen ∧
    art44Abs5KorrekturPruefauftragAusgeloest (some false) (some true) = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

end EuLawLean.CRMA
