import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.PSD2.AutorisierungUndHaftung
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.DORA.RisikoUndVorfallmeldung
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# PSD2: Datenschutz, DORA-Übergang, starke Kundenauthentifizierung, Beschwerden und Durchsetzung (Art. 94–103, 107–108, 115 RL (EU) 2015/2366)

Rechtsakt: Richtlinie (EU) 2015/2366 (PSD2), konsolidierte Fassung vom 17. 1. 2025
(`02015L2366-20250117`, einschließlich der Änderungen durch die DORA-Änderungsrichtlinie
RL (EU) 2022/2556 in Art. 5, Art. 19, Art. 95, Art. 96 und Art. 98); ergänzend Erstfassung
ABl. L 337 vom 23. 12. 2015, S. 35 (`32015L2366`) ausschließlich für Erwägungsgründe (ErwG 89,
91, 95, 98) sowie für den ausdrücklich als historisch gekennzeichneten Vor-DORA-Vergleich des
Art. 96 Abs. 1–6. Cross-Act-Referenzen und -Importe: DSGVO (`02016R0679-20160504`,
`EuLawLean.DSGVO.Betroffenenrechte`), DORA (`02022R2554-20221227`,
`EuLawLean.DORA.RisikoUndVorfallmeldung`) und Verbandsklagen-RL (`02020L1828-20260802`,
**Anhang I Nr. (54)** — Nr. (53) ist Pauschalreise-RL (EU) 2015/2302! —,
`EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`).

Text-, Verweis- und Cross-Act-Befunde (`02015L2366-20250117`):
* **Post-DORA-Kundenbenachrichtigungsasymmetrie (Art. 96 Abs. 1 UAbs. 2 PSD2 vs. Art. 19 Abs. 3
  UAbs. 1 DORA ab `20250117`):** Durch RL (EU) 2022/2556 klammert Art. 96 Abs. 7 PSD2 ab dem
  17. 1. 2025 die Absätze 1 bis 5 für Kredit-, Zahlungs-, E-Geld- und Kontoinformationsinstitute
  (einschl. nach Art. 32 PSD2 und Art. 9 EMD2 ausgenommener Institute) aus und verlagert deren
  Vorfallmeldung auf Kapitel III DORA (Art. 19 und Art. 23 DORA), während **Art. 96 Abs. 6**
  (jährliche Betrugsstatistiken) für *alle* ZDL weitergilt und **Postscheckämter** (Art. 1 Abs. 1
  Buchst. c PSD2, ausgenommen von DORA nach Art. 2 Abs. 3 Buchst. f DORA), Zentralbanken und
  Gebietskörperschaften weiterhin Art. 96 Abs. 1–5 PSD2 unterfallen. Dabei verpflichtet Art. 96
  Abs. 1 UAbs. 2 PSD2 zur Kundenbenachrichtigung bereits, wenn sich ein Vorfall auf finanzielle
  Nutzerinteressen „auswirkt **oder auswirken könnte**“, während Art. 19 Abs. 3 UAbs. 1 DORA nur
  greift, wenn der schwerwiegende Vorfall tatsächlich „Auswirkungen auf die finanziellen Interessen
  von Kunden **hat**“.
* **Art. 94 Abs. 1 (veralteter Verweis & DSGVO-Bindung) und Art. 94 Abs. 2 (Auslegungsspannung zur
  DSGVO):** Art. 94 Abs. 1 Satz 1 richtet sich an die Mitgliedstaaten („Die Mitgliedstaaten
  gestatten …“), und Satz 2 verweist (noch auf die aufgehobene RL 95/46/EG und VO (EG) Nr. 45/2001,
  rechtlich aufgefangen durch Art. 94 Abs. 2 DSGVO bzw. Art. 99 VO (EU) 2018/1725) zwingend auf
  die Einhaltung des allgemeinen Datenschutzrechts — sodass Betrugsbekämpfung nach Art. 94 Abs. 1
  keine unbedingte Zulässigkeit ohne tragfähige Art.-6-DSGVO-Rechtsgrundlage begründet. Art. 94
  Abs. 2 verlangt für notwendige Zahlungsdienstdaten eine „ausdrückliche Zustimmung“ (EN:
  „explicit consent“), was im Spannungsverhältnis zu Art. 6 Abs. 1 Buchst. b (Vertrag) und Art. 6
  Abs. 1 Buchst. a / Art. 7 / Art. 9 Abs. 2 Buchst. a DSGVO steht (modelliert über
  `LesartArt94Abs2Einwilligung`).
* **Art. 107 Abs. 1 (redaktionelle Auslassung in der Vollharmonisierungs-Vorbehaltsliste):** Die
  Vorbehaltsliste des Art. 107 Abs. 1 nennt die im operativen Richtlinientext ausdrücklich
  angelegten nationalen Öffnungsklauseln in **Art. 76 Abs. 4** (günstigere Erstattungsrechte bei
  Nicht-Euro-Lastschriften) und **Art. 101 Abs. 2 UAbs. 2** (günstigere Streitbeilegungsregeln)
  nicht. Dabei handelt es sich um eine bloße redaktionelle Auslassung ohne materielle
  Regelungslücke (`W1`), da beide Optionen selbst „in dieser Richtlinie festgelegt“ sind und
  Art. 101 Abs. 2 UAbs. 2 Satz 2 zudem ausdrücklich anordnet: „In diesem Fall gelten jene
  Vorschriften.“
* **Art. 108 Buchst. d (deutschsprachiger Redaktionsfehler bereits im Amtsblatt L 337):** Verweist
  für die Überprüfung der Telekommunikations-Schwellenwerte auf „Artikel 3 Nummer 1“ statt
  **Artikel 3 Buchstabe l**.
* **Wirkungslose deutschsprachige Amtsblatt-Tippfehler (deutsche Fassung ABl. L 337, unverändert
  konsolidiert):** `Art. 103 Abs. 1` („zu sicherzustellen“) sowie Fußnote `*4` zu `Art. 112`
  (Änderung der VO (EU) Nr. 1093/2010: „Richtlinie 2003/36/EU“ statt `2013/36/EU`; zu `Art. 62
  Abs. 4` und `Art. 65 Abs. 6` s. `GeltungUndZugang.lean`).
* **Verbandsklagen-RL Anhang I Nr. (54) vs. Kleinstunternehmens-Gleichstellung (Art. 38 Abs. 2,
  Art. 61 Abs. 3 PSD2):** PSD2 steht in **Anhang I Nr. (54)** der RL (EU) 2020/1828; jedoch
  schützt die Verbandsklagen-RL gemäß Art. 3 Nr. 1 und ErwG 14 ausschließlich *Verbraucher*
  (natürliche Personen), sodass selbst national den Verbrauchern gleichgestellte
  Kleinstunternehmen unionsrechtlich außerhalb der Verbandsklage bleiben.

Lesarten:
* `LesartArt94Abs2Einwilligung`:
  - `vertraglicheZustimmungEdpb06_2020`: Leitlinien 06/2020 des Europäischen Datenschutzausschusses
    (EDSA / EDPB) — Art. 94 Abs. 2 PSD2 ist eine zusätzliche *vertragliche* Zustimmung neben
    Art. 6 Abs. 1 Buchst. b DSGVO, keine frei widerrufliche datenschutzrechtliche Einwilligung
    nach Art. 4 Nr. 11 und Art. 7 DSGVO.
  - `dsgvoEinwilligungArt6Art9`: Wortlautnahe datenschutzrechtliche Lesart (EN „explicit consent“)
    — Art. 94 Abs. 2 verlangt eine Einwilligung im Sinne von Art. 4 Nr. 11, Art. 6 Abs. 1 Buchst. a
    bzw. Art. 9 Abs. 2 Buchst. a DSGVO einschließlich Freiwilligkeit (Art. 7 Abs. 4) und
    Löschungsfolge nach Art. 17 Abs. 1 Buchst. b DSGVO bei Widerruf.

Modelliert:
* **Art. 94 Abs. 1–2 × DSGVO (`EuLawLean.DSGVO.Betroffenenrechte`):** Betrugsbekämpfungsbefugnis
  (Abs. 1), Lesartenvergleich zu „ausdrückliche Zustimmung“ (Abs. 2) sowie formaler Cross-Act-Satz
  zu Art. 6, Art. 17 Abs. 1 Buchst. b und Art. 20 DSGVO.
* **Art. 95–96 × DORA (`EuLawLean.DORA.RisikoUndVorfallmeldung`):** Zeitlicher Regimewechsel am
  Stichtag **17. Januar 2025** (`20250116` vs. `20250117`), sachliche Spaltung zwischen
  DORA-erfassten ZDL (Art. 95 Abs. 1 UAbs. 2, Art. 96 Abs. 7 Buchst. a–d) und weiterhin
  PSD2-unterworfenen ZDL (Postscheckämter, Zentralbanken, Gebietskörperschaften), Fortgeltung der
  jährlichen Betrugsstatistik nach Art. 96 Abs. 6 für alle ZDL sowie formaler Nachweis der
  Kundenbenachrichtigungsasymmetrie zwischen Art. 96 Abs. 1 UAbs. 2 PSD2 und Art. 19 Abs. 3
  UAbs. 1 DORA.
* **Art. 97 und Art. 98:** Pflichtfälle der starken Kundenauthentifizierung (Online-Kontozugang,
  elektronischer Zahlungsvorgang, betrugsriskante Fernhandlung), Zwei-aus-drei-Unabhängigkeitsregel
  (`ScaElementKategorie` aus Art. 4 Nr. 30), zwingende **dynamische Verknüpfung** mit Betrag und
  Zahlungsempfänger bei elektronischen Fernzahlungsvorgängen (Art. 97 Abs. 2), RTS-Ausnahmen nach
  Art. 98 Abs. 1 Buchst. b sowie Stützungsrecht von PISP und AISP auf ASPSP-Verfahren (Art. 97
  Abs. 5).
* **Art. 99–103, Art. 107 und Art. 115 × Verbandsklagen-RL (`Anhang I Nr. (54)`):**
  Beschwerdefristen des Art. 101 Abs. 2 (**15 vs. 16 Arbeitstage** im Regelfall und für das
  vorläufige Antwortschreiben; **35 vs. 36 Arbeitstage** als absolute Höchstgrenze in
  Ausnahmefällen), Zuständigkeitsverteilung Herkunfts- vs. Aufnahmemitgliedstaat (Art. 100 Abs. 4),
  Vollharmonisierung mit Katalogprüfung (Art. 107 Abs. 1 und 3), Umsetzungsstichtag **13. Januar
  2018** (`20180112` vs. `20180113`, Art. 115 Abs. 1–2) sowie Cross-Act-Brücke zu
  `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2` und `istVerbraucherArt3Nr1`.

Nicht modelliert:
* Einzelne RTS-Ausnahmen der DelVO (EU) 2018/389 (z. B. kontaktlose Zahlungen ≤ 50 EUR,
  Transaktionsrisikoanalyse, Whitelisting): werden über `Option Bool` ehrlich abgebildet.
* Einzelne EBA-Leitlinien zu Sicherheitsmaßnahmen (Art. 95 Abs. 3) und Vorfallmeldungen (Art. 96
  Abs. 3) sowie nationales Sanktions- und Verfahrensrecht nach Art. 102–103.
-/

namespace EuLawLean.PSD2

open EuLawLean

/-! ## Wörtliche Zitate (`02015L2366-20250117`, `32015L2366`, DSGVO `02016R0679-20160504`, Verbandsklagen `02020L1828-20260802`) -/

def art94_1 : Zitat := zitat "02015L2366-20250117" "Art. 94 Abs. 1"
  "Die Mitgliedstaaten gestatten die Verarbeitung personenbezogener Daten durch Zahlungssysteme \
  und Zahlungsdienstleister, sofern das zur Verhütung, Ermittlung und Feststellung von \
  Betrugsfällen im Zahlungsverkehr notwendig ist. Die Unterrichtung natürlicher Personen über die \
  Verarbeitung personenbezogener Daten sowie die Verarbeitung solcher personenbezogener Daten und \
  jede andere Verarbeitung personenbezogener Daten für die Zwecke dieser Richtlinie erfolgt gemäß \
  der Richtlinie 95/46/EG, den nationalen Vorschriften zur Umsetzung der Richtlinie 95/46/EG, und \
  gemäß der Verordnung (EG) Nr. 45/2001."

def art94_2 : Zitat := zitat "02015L2366-20250117" "Art. 94 Abs. 2"
  "Zahlungsdienstleister dürfen die für das Erbringen ihrer Zahlungsdienste notwendigen \
  personenbezogenen Daten nur mit der ausdrücklichen Zustimmung des Zahlungsdienstnutzers \
  abrufen, verarbeiten und speichern."

def art95_1_post_dora : Zitat := zitat "02015L2366-20250117" "Art. 95 Abs. 1"
  "Unterabsatz 1 gilt unbeschadet der Anwendung von Kapitel II der Verordnung (EU) 2022/2554 auf \
  a) Zahlungsdienstleister im Sinne des Artikels 1 Absatz 1 Buchstaben a, b und d, b) \
  Kontoinformationsdienstleister im Sinne des Artikels 33 Absatz 1, c) Zahlungsinstitute, die \
  gemäß Artikel 32 Absatz 1 ausgenommen sind, und d) E-Geld-Institute, für die eine Ausnahme \
  gemäß Artikel 9 Absatz 1 der Richtlinie 2009/110/EG gilt."

def art96_1 : Zitat := zitat "02015L2366-20250117" "Art. 96 Abs. 1"
  "Im Falle eines schwerwiegenden Betriebs- oder eines Sicherheitsvorfalls unterrichten die \
  Zahlungsdienstleister unverzüglich die zuständige Behörde in dem Herkunftsmitgliedstaat des \
  Zahlungsdienstleisters. Wenn sich der Vorfall auf die finanziellen Interessen seiner \
  Zahlungsdienstnutzer auswirkt oder auswirken könnte, benachrichtigt der Zahlungsdienstleister \
  unverzüglich seine Zahlungsdienstnutzer über den Vorfall und über alle Maßnahmen, die sie \
  ergreifen können, um die negativen Auswirkungen des Vorfalls zu begrenzen."

def art96_6 : Zitat := zitat "02015L2366-20250117" "Art. 96 Abs. 6"
  "Die Mitgliedstaaten stellen sicher, dass Zahlungsdienstleister den für sie zuständigen \
  Behörden mindestens einmal jährlich statistische Daten zu Betrugsfällen in Verbindung mit den \
  unterschiedlichen Zahlungsmitteln vorlegen. Die betreffenden zuständigen Behörden stellen der \
  EBA und der EZB diese Daten in aggregierter Form zur Verfügung."

def art96_7_post_dora : Zitat := zitat "02015L2366-20250117" "Art. 96 Abs. 7"
  "Die Mitgliedstaaten stellen sicher, dass die Absätze 1 bis 5 des vorliegenden Artikels nicht \
  gelten für a) Zahlungsdienstleister im Sinne des Artikels 1 Absatz 1 Buchstaben a, b und d, b) \
  Kontoinformationsdienstleister im Sinne des Artikels 33 Absatz 1, c) Zahlungsinstitute, die \
  gemäß Artikel 32 Absatz 1 ausgenommen sind, und d) E-Geld-Institute, für die eine Ausnahme \
  gemäß Artikel 9 Absatz 1 der Richtlinie 2009/110/EG gilt."

/-- **Historischer Vor-DORA-Text (`32015L2366`, Erstfassung 2015, vor dem 17. 1. 2025):**
    In der Erstfassung endete Art. 96 nach Absatz 6 ohne die DORA-Ausnahmeklausel des Absatzes 7,
    sodass Abs. 1–5 für sämtliche Zahlungsdienstleister (einschl. Banken, Zahlungs- und
    E-Geld-Instituten sowie AISPs) galten. -/
def art96_1_historisch_vor_dora : Zitat := zitat "32015L2366" "Art. 96 Abs. 1"
  "Im Falle eines schwerwiegenden Betriebs- oder eines Sicherheitsvorfalls unterrichten die \
  Zahlungsdienstleister unverzüglich die zuständige Behörde in dem Herkunftsmitgliedstaat des \
  Zahlungsdienstleisters."

def art97_1_2 : Zitat := zitat "02015L2366-20250117" "Art. 97 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass ein Zahlungsdienstleister eine starke \
  Kundenauthentifizierung verlangt, wenn der Zahler a) online auf sein Zahlungskonto zugreift, b) \
  einen elektronischen Zahlungsvorgang auslöst, c) über einen Fernzugang eine Handlung vornimmt, \
  die das Risiko eines Betrugs im Zahlungsverkehr oder anderen Missbrauchs birgt. (2) Im Fall der \
  Einleitung elektronischer Fernzahlungsvorgänge nach Absatz 1 Buchstabe b stellen die \
  Mitgliedstaaten sicher, dass die Zahlungsdienstleister für elektronische Fernzahlungsvorgänge \
  eine starke Kundenauthentifizierung verlangen, die Elemente umfasst, die den Zahlungsvorgang \
  dynamisch mit einem bestimmten Betrag und einem bestimmten Zahlungsempfänger verknüpfen."

def art97_5 : Zitat := zitat "02015L2366-20250117" "Art. 97 Abs. 5"
  "Die Mitgliedstaaten stellen sicher, dass der kontoführende Zahlungsdienstleister dem \
  Zahlungsauslösedienstleister und dem Kontoinformationsdienstleister gestattet, sich auf die \
  Authentifizierungsverfahren zu stützen, die er dem Zahlungsdienstnutzer gemäß den Absätzen 1 \
  und 3 sowie — in Fällen, in denen der Zahlungsauslösedienstleister beteiligt ist — auch gemäß \
  den Absätzen 1, 2 und 3 bereitstellt."

def art98_5_post_dora : Zitat := zitat "02015L2366-20250117" "Art. 98 Abs. 5"
  "Gemäß Artikel 10 der Verordnung (EU) Nr. 1093/2010 überprüft und aktualisiert die EBA — soweit \
  erforderlich — die technischen Regulierungsstandards regelmäßig, um unter anderem der \
  Innovation und den technologischen Entwicklungen sowie den Bestimmungen des Kapitels II der \
  Verordnung (EU) 2022/2554 Rechnung zu tragen."

def art100_4 : Zitat := zitat "02015L2366-20250117" "Art. 100 Abs. 4"
  "Bei Verstößen oder mutmaßlichen Verstößen gegen die zur Umsetzung der Titel III und IV \
  erlassenen nationalen Rechtsvorschriften sind die zuständigen Behörden nach Absatz 1 die \
  Behörden des Herkunftsmitgliedstaats des Zahlungsdienstleisters, im Falle von Agenten und \
  Zweigniederlassungen, die auf Grundlage des Niederlassungsrechts tätig sind, jedoch die \
  Behörden des Aufnahmemitgliedstaats."

def art101_2 : Zitat := zitat "02015L2366-20250117" "Art. 101 Abs. 2"
  "In dieser Antwort, die innerhalb einer angemessenen Frist, spätestens aber innerhalb von 15 \
  Arbeitstagen nach Eingang der Beschwerde zu erfolgen hat, ist auf alle angesprochenen Fragen \
  einzugehen. Kann der Zahlungsdienstleister in Ausnahmefällen aus Gründen, die er nicht zu \
  verantworten hat, nicht innerhalb von 15 Arbeitstagen antworten, ist er verpflichtet, ein \
  vorläufiges Antwortschreiben mit eindeutiger Angabe der Gründe für die Verzögerung bei der \
  Beantwortung der Beschwerde zu versenden und darin einen Zeitpunkt zu nennen, bis zu dem der \
  Zahlungsdienstnutzer die endgültige Antwort spätestens erhält. Die Frist für den Erhalt der \
  endgültigen Antwort darf 35 Arbeitstage in keinem Fall überschreiten. Die Mitgliedstaaten \
  können Vorschriften über Streitbeilegungsverfahren einführen oder beibehalten, die für den \
  Zahlungsdienstnutzer vorteilhafter sind als die in Unterabsatz 1 genannten. In diesem Fall \
  gelten jene Vorschriften."

def art102_1_satz1 : Zitat := zitat "02015L2366-20250117" "Art. 102 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die alternativen Streitbeilegungsverfahren auf \
  Zahlungsdienstleister anwendbar sind."

def art103_1 : Zitat := zitat "02015L2366-20250117" "Art. 103 Abs. 1"
  "Die Mitgliedstaaten legen Vorschriften über die Sanktionen fest, die bei Zuwiderhandlungen \
  gegen nationales Recht zur Umsetzung dieser Richtlinie zu verhängen sind, und treffen alle \
  erforderlichen Maßnahmen, um deren Anwendung zu sicherzustellen. Die Sanktionen müssen wirksam, \
  angemessen und abschreckend sein."

def art107_1_3 : Zitat := zitat "02015L2366-20250117" "Art. 107 Abs. 1–3"
  "Unbeschadet des Artikels 2, des Artikels 8 Absatz 3, des Artikels 32, des Artikels 38 Absatz \
  2, des Artikels 42 Absatz 2, des Artikels 55 Absatz 6, des Artikels 57 Absatz 3, des Artikels \
  58Absatz 3, des Artikels 61 Absätze 2 und 3, des Artikels 62 Absatz 5, des Artikels 63 Absätze \
  2 und 3, des Artikels 74 Absatz 1 Unterabsatz 4 und des Artikels 86 dürfen die Mitgliedstaaten \
  in den Bereichen, in denen diese Richtlinie harmonisierte Bestimmungen enthält, keine anderen \
  als die in dieser Richtlinie festgelegten Bestimmungen beibehalten oder einführen."

def art107_3 : Zitat := zitat "02015L2366-20250117" "Art. 107 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass die Zahlungsdienstleister nicht zum Nachteil der \
  Zahlungsdienstnutzer von den nationalen Vorschriften zur Umsetzung dieser Richtlinie abweichen, \
  es sei denn, das ist in diesen Vorschriften ausdrücklich vorgesehen. Zahlungsdienstleister \
  können jedoch beschließen, Zahlungsdienstnutzern günstigere Konditionen einzuräumen."

/-- Art. 108 Buchst. d — **deutschsprachiger Redaktionsfehler bereits im Amtsblatt L 337:**
    Verweist auf „Artikel 3 Nummer 1“ statt auf **Artikel 3 Buchstabe l**
    (Telekommunikations-Schwellenwerte 50/300 EUR). -/
def art108_d_de_fehler : Zitat := zitat "02015L2366-20250117" "Art. 108 Buchst. d"
  "die Angemessenheit und die Auswirkungen der Schwellenwerte für die Zahlungsvorgänge nach \
  Artikel 3 Nummer 1;"

def art115_1_2 : Zitat := zitat "02015L2366-20250117" "Art. 115 Abs. 1–2"
  "Die Mitgliedstaaten erlassen und veröffentlichen bis zum 13. Januar 2018 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie setzen \
  die Kommission unverzüglich davon in Kenntnis. (2) Sie wenden diese Vorschriften ab dem 13. \
  Januar 2018 an."

def erwg95_sca_dynamisch : Zitat := zitat "32015L2366" "ErwG 95"
  "Es dürfte nicht notwendig sein, für Zahlungsvorgänge, die in anderer Form als unter Nutzung \
  elektronischer Plattformen und Geräte ausgelöst und durchgeführt werden, wie etwa \
  papiergestützte Zahlungsvorgänge oder Bestellungen per Post oder Telefon, dasselbe Schutzniveau \
  zu gewährleisten."

/-- Cross-Act-Zitat DSGVO Art. 4 Nr. 11 (Einwilligungsbegriff) für den Vergleich mit PSD2 Art. 94 Abs. 2. -/
def dsgvo_art4_nr11 : Zitat := zitat "02016R0679-20160504" "Art. 4 Nr. 11"
  "„Einwilligung“ der betroffenen Person jede freiwillig für den bestimmten Fall, in informierter \
  Weise und unmissverständlich abgegebene Willensbekundung in Form einer Erklärung oder einer \
  sonstigen eindeutigen bestätigenden Handlung, mit der die betroffene Person zu verstehen gibt, \
  dass sie mit der Verarbeitung der sie betreffenden personenbezogenen Daten einverstanden ist;"

/-- Cross-Act-Zitat DSGVO Art. 6 Abs. 1 Buchst. a–b. -/
def dsgvo_art6_1_a_b : Zitat := zitat "02016R0679-20160504" "Art. 6 Abs. 1 Buchst. a–b"
  "a) Die betroffene Person hat ihre Einwilligung zu der Verarbeitung der sie betreffenden \
  personenbezogenen Daten für einen oder mehrere bestimmte Zwecke gegeben; b) die Verarbeitung \
  ist für die Erfüllung eines Vertrags, dessen Vertragspartei die betroffene Person ist, oder zur \
  Durchführung vorvertraglicher Maßnahmen erforderlich, die auf Anfrage der betroffenen Person \
  erfolgen;"

/-- Cross-Act-Zitat DSGVO Art. 94 Abs. 2 (gesetzliche Umleitungsnorm für Verweise auf RL 95/46/EG
    in PSD2 Art. 65 Abs. 3 und Art. 94 Abs. 1). -/
def dsgvo_art94_2_umleitung : Zitat := zitat "02016R0679-20160504" "Art. 94 Abs. 2"
  "Verweise auf die aufgehobene Richtlinie gelten als Verweise auf die vorliegende Verordnung."

/-- Cross-Act-Zitat Verbandsklagen-RL (`02020L1828-20260802`) **Anhang I Nr. (54)**:
    Unmittelbare Aufnahme der PSD2 RL (EU) 2015/2366 in den unionsrechtlichen Verbandsklagekatalog
    (Nr. (53) ist RL (EU) 2015/2302 Pauschalreisen; Nr. (54) ist RL (EU) 2015/2366 PSD2!). -/
def verbandsklagen_anhangI_nr54_psd2 : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (54)"
  "Richtlinie (EU) 2015/2366 des Europäischen Parlaments und des Rates vom 25. November 2015 über \
  Zahlungsdienste im Binnenmarkt, zur Änderung der Richtlinien 2002/65/EG, 2009/110/EG, \
  2013/36/EU und der Verordnung (EU) Nr. 1093/2010 sowie zur Aufhebung der Richtlinie 2007/64/EG \
  (ABl. L 337 vom 23.12.2015, S. 35)."

/-! ## Datenschutz (Art. 94 Abs. 1–2) und Cross-Act-Vergleich mit der DSGVO -/

/-- Explizite Lesarten zur „ausdrücklichen Zustimmung“ (EN: „explicit consent“) nach **Art. 94
    Abs. 2 PSD2** im Verhältnis zu Art. 6 Abs. 1 Buchst. a–b, Art. 7 und Art. 9 Abs. 2 Buchst. a
    DSGVO. -/
inductive LesartArt94Abs2Einwilligung where
  /-- **EDSA/EDPB-Leitlinien 06/2020:** Art. 94 Abs. 2 PSD2 ist eine zusätzliche *vertragliche*
      Zustimmungspflicht für die Erbringung von Zahlungsdiensten (neben Art. 6 Abs. 1 Buchst. b
      DSGVO), keine freiwillige datenschutzrechtliche Einwilligung nach Art. 4 Nr. 11 / Art. 7
      DSGVO. -/
  | vertraglicheZustimmungEdpb06_2020
  /-- **Wortlautnahe DSGVO-Lesart:** Art. 94 Abs. 2 verlangt eine vollwertige Einwilligung im
      Sinne von Art. 4 Nr. 11, Art. 6 Abs. 1 Buchst. a bzw. (bei besonderen Kategorien) Art. 9
      Abs. 2 Buchst. a DSGVO einschließlich datenschutzrechtlicher Freiwilligkeit (Art. 7 Abs. 4)
      und unmittelbarer Löschungsfolge nach Art. 17 Abs. 1 Buchst. b DSGVO bei Widerruf. -/
  | dsgvoEinwilligungArt6Art9
deriving DecidableEq, Repr

/-- Sachverhalt zur datenschutzrechtlichen Zulässigkeit einer Datenverarbeitung durch einen
    Zahlungsdienstleister nach Art. 94 Abs. 1–2 PSD2 i. V. m. DSGVO. -/
structure DatenschutzAnfrageArt94 where
  /-- Art. 94 Abs. 1 Satz 1: Ist die Verarbeitung notwendig zur Verhütung, Ermittlung und
      Feststellung von Betrugsfällen im Zahlungsverkehr? -/
  notwendigZurBetrugsbekaempfungArt94Abs1 : Bool
  /-- Art. 94 Abs. 1 Satz 2 i. V. m. Art. 94 Abs. 2 DSGVO: Liegt für eine Verarbeitung nach Art. 94
      Abs. 1 (Betrugsbekämpfung) eine tragfähige Rechtsgrundlage nach Art. 6 DSGVO (einschl.
      nationaler Umsetzung i. S. d. Art. 94 Abs. 1 Satz 1 und allgemeiner DSGVO-Grundsätze) vor?
      `none` → `.offen` (Art. 94 Abs. 1 Satz 1 richtet sich an die Mitgliedstaaten und ersetzt
      keine Prüfung nach Art. 6 DSGVO!). -/
  dsgvoRechtsgrundlageArt6FuerAbs1 : Option Bool
  /-- Art. 94 Abs. 2: Sind die Daten für das Erbringen des Zahlungsdienstes notwendig? -/
  notwendigFuerZahlungsdienst : Bool
  /-- Art. 94 Abs. 2: Liegt eine ausdrückliche vertragliche Zustimmung des Nutzers vor? -/
  ausdruecklicheVertraglicheZustimmung : Bool
  /-- DSGVO Art. 4 Nr. 11 / Art. 7 Abs. 4: Erfüllt die Erklärung zugleich die strenge
      datenschutzrechtliche Freiwilligkeit (ohne Kopplungsdruck)? -/
  dsgvoFreiwilligkeitArt7Erfuellt : Bool
  /-- Betrifft die Verarbeitung besondere Kategorien personenbezogener Daten (Art. 9 Abs. 1 DSGVO,
      z. B. sensible Verwendungszwecke)? -/
  besondereKategorienArt9Betroffen : Bool
  /-- Wurde eine zuvor erteilte Zustimmung bzw. Einwilligung widerrufen? -/
  einwilligungWiderrufen : Bool
deriving DecidableEq, Repr

/-- Ordnet einem Zahlungsdienst-Verarbeitungsvorgang unter der jeweiligen `LesartArt94Abs2Einwilligung`
    die einschlägige `EuLawLean.DSGVO.Rechtsgrundlage` zu. -/
def dsgvoRechtsgrundlageFuerArt94Abs2 (l : LesartArt94Abs2Einwilligung)
    (besondereDaten : Bool) : EuLawLean.DSGVO.Rechtsgrundlage :=
  match l with
  | .vertraglicheZustimmungEdpb06_2020 =>
    if besondereDaten then .einwilligungArt9Abs2a else .vertragArt6Abs1b
  | .dsgvoEinwilligungArt6Art9 =>
    if besondereDaten then .einwilligungArt9Abs2a else .einwilligungArt6Abs1a

/-- Art. 94 Abs. 1–2 PSD2: Ist die Verarbeitung personenbezogener Daten unter der gewählten
    Auslegungslesart zulässig?
    * Art. 94 Abs. 1 (Betrugsbekämpfung) richtet sich in Satz 1 an die Mitgliedstaaten und bindet
      jede Verarbeitung in Satz 2 an die DSGVO (über Art. 94 Abs. 2 DSGVO): Zulässigkeit (`.ja`)
      besteht daher nur bei positiv festgestellter Art.-6-DSGVO-Rechtsgrundlage
      (`dsgvoRechtsgrundlageArt6FuerAbs1 = some true`), andernfalls `.offen` (`none`) bzw. `.nein`
      (`some false`).
    * Für die reguläre Zahlungsdiensterbringung ohne besondere Art.-9-Daten weichen die beiden
      Lesarten genau dann ab, wenn eine ausdrückliche vertragliche Zustimmung vorliegt, die jedoch
      (weil für die Zahlungsausführung unerlässlich) nicht freiwillig i. S. d. Art. 7 Abs. 4 DSGVO
      ist! -/
def datenverarbeitungZulaessigArt94 (l : LesartArt94Abs2Einwilligung)
    (a : DatenschutzAnfrageArt94) : Ergebnis :=
  if a.notwendigZurBetrugsbekaempfungArt94Abs1 then
    vonOption a.dsgvoRechtsgrundlageArt6FuerAbs1
  else if !a.notwendigFuerZahlungsdienst || a.einwilligungWiderrufen then
    .nein
  else
    match l with
    | .vertraglicheZustimmungEdpb06_2020 =>
      if a.besondereKategorienArt9Betroffen then
        vonBool (a.ausdruecklicheVertraglicheZustimmung && a.dsgvoFreiwilligkeitArt7Erfuellt)
      else
        vonBool a.ausdruecklicheVertraglicheZustimmung
    | .dsgvoEinwilligungArt6Art9 =>
      vonBool (a.ausdruecklicheVertraglicheZustimmung && a.dsgvoFreiwilligkeitArt7Erfuellt)

/-! ## Post-DORA-Übergang für Betriebs- und Sicherheitsvorfälle (Art. 95–96 × `EuLawLean.DORA`) -/

/-- Stichtag der DORA-Umstellung von Art. 95 Abs. 1 UAbs. 2 und Art. 96 Abs. 7 PSD2 (durch
    RL (EU) 2022/2556): **17. Januar 2025** (`20250117`) — deckungsgleich mit Art. 64 DORA! -/
def stichtagDoraUmstellungArt96 : DatumZahl := 20250117

theorem stichtag_dora_identisch_mit_dora_art64 :
    stichtagDoraUmstellungArt96 = EuLawLean.DORA.geltungsbeginnDatum := rfl

/-- Art. 95 Abs. 1 UAbs. 2 Buchst. a–d und Art. 96 Abs. 7 Buchst. a–d: Gehört der
    Zahlungsdienstleister zu den vier ab `20250117` in das DORA-Regime überführten Kategorien?
    * `true`: Kreditinstitute (Art. 1(1)(a)), E-Geld-Institute (Art. 1(1)(b)), Zahlungsinstitute
      (Art. 1(1)(d)), Kontoinformationsdienstleister (Art. 33(1)), nach Art. 32(1) ausgenommene
      Zahlungsinstitute und nach Art. 9(1) RL 2009/110/EG ausgenommene E-Geld-Institute.
    * `false`: Postscheckämter (Art. 1(1)(c) — von DORA nach Art. 2 Abs. 3 Buchst. f ausgenommen!),
      Zentralbanken (Art. 1(1)(e)), Mitgliedstaaten/Gebietskörperschaften (Art. 1(1)(f)). -/
def istDoraErfasstePsd2Kategorie : ZahlungsdienstleisterKategorie → Bool
  | .kreditinstitut
  | .egeldInstitut
  | .zahlungsinstitut
  | .kontoinformationsdienstleisterArt33
  | .ausgenommenesZahlungsinstitutArt32
  | .ausgenommenesEgeldInstitutEmd2Art9 => true
  | .postscheckamt
  | .zentralbankNichtHoheitlich
  | .gebietskoerperschaftNichtHoheitlich
  | .keinZdl => false

/-- Ordnet einer DORA-erfassten PSD2-Kategorie die entsprechende `EuLawLean.DORA.FinanzunternehmenKategorie`
    zu (für Cross-Act-Beweise mit `EuLawLean.DORA.RisikoUndVorfallmeldung`). -/
def zuDoraFinanzunternehmenKategorie :
    ZahlungsdienstleisterKategorie → Option EuLawLean.DORA.FinanzunternehmenKategorie
  | .kreditinstitut => some .kreditinstitut
  | .zahlungsinstitut | .ausgenommenesZahlungsinstitutArt32 => some .zahlungsinstitut
  | .kontoinformationsdienstleisterArt33 => some .kontoinformationsdienstleister
  | .egeldInstitut | .ausgenommenesEgeldInstitutEmd2Art9 => some .eGeldInstitut
  | _ => none

/-- Einschlägiges Vorfallmelderegime für einen schwerwiegenden zahlungsbezogenen Betriebs- oder
    Sicherheitsvorfall. -/
inductive VorfallMeldeRegime where
  /-- PSD2 Art. 96 Abs. 1–5 (bis 16. 1. 2025 für alle ZDL; ab 17. 1. 2025 fortgeltend für
      Postscheckämter, Zentralbanken und Gebietskörperschaften). -/
  | psd2Art96Abs1Bis5
  /-- DORA Kapitel III (Art. 19 und Art. 23 VO (EU) 2022/2554) ab 17. 1. 2025 für die in
      Art. 96 Abs. 7 Buchst. a–d PSD2 genannten ZDL. -/
  | doraKapitelIIIArt19Und23
  /-- Kein Zahlungsdienstleister im Sinne der PSD2. -/
  | keinZdl
deriving DecidableEq, Repr

/-- Bestimmt am Kalenderdatum `stichtag` (`YYYYMMDD`), ob ein Zahlungsdienstleister der
    Vorfallmeldung nach PSD2 Art. 96 Abs. 1–5 oder nach DORA Kapitel III (Art. 19 i. V. m. Art. 23)
    unterliegt. -/
def bestimmeVorfallMeldeRegime (kat : ZahlungsdienstleisterKategorie)
    (stichtag : DatumZahl) : VorfallMeldeRegime :=
  if !istZahlungsdienstleister kat then
    .keinZdl
  else if EuLawLean.DORA.doraZeitlichAnwendbar stichtag && istDoraErfasstePsd2Kategorie kat then
    .doraKapitelIIIArt19Und23
  else
    .psd2Art96Abs1Bis5

/-- Art. 96 Abs. 6 und Abs. 7: Gilt die jährliche Pflicht zur Vorlage statistischer Daten zu
    Betrugsfällen (Art. 96 Abs. 6)?
    Art. 96 Abs. 7 klammert ausschließlich „die Absätze 1 bis 5“ aus — **Art. 96 Abs. 6 gilt daher
    auch nach dem 17. 1. 2025 uneingeschränkt für ALLE Zahlungsdienstleister weiter**! -/
def betrugsStatistikPflichtArt96Abs6 (kat : ZahlungsdienstleisterKategorie)
    (_stichtag : DatumZahl) : Bool :=
  istZahlungsdienstleister kat

/-- Art. 96 Abs. 1 UAbs. 2 PSD2: Besteht unter dem PSD2-Regime eine Pflicht zur unverzüglichen
    Benachrichtigung der Zahlungsdienstnutzer bei einem schwerwiegenden Vorfall?
    Entscheidend ist der Wortlaut „auswirkt **oder auswirken könnte**“ (tatsächliche ODER bereits
    potenzielle Auswirkung auf finanzielle Interessen) — weiter als Art. 19 Abs. 3 UAbs. 1 DORA! -/
def kundenBenachrichtigungPsd2Art96Abs1 (schwerwiegenderVorfall : Bool)
    (tatsaechlicheAuswirkungAufFinanzielleInteressen : Option Bool)
    (potenzielleAuswirkungAufFinanzielleInteressen : Option Bool) : Ergebnis :=
  if !schwerwiegenderVorfall then
    .nein
  else
    ergebnisOder (vonOption tatsaechlicheAuswirkungAufFinanzielleInteressen)
      (vonOption potenzielleAuswirkungAufFinanzielleInteressen)

/-! ## Starke Kundenauthentifizierung / SCA (Art. 97 und Art. 98) -/

/-- Auslösender Vorgang für die starke Kundenauthentifizierung nach Art. 97 Abs. 1–2 und ErwG 95. -/
inductive ScaVorgangsArtArt97 where
  /-- Art. 97 Abs. 1 Buchst. a: Online-Zugriff des Zahlers auf sein Zahlungskonto. -/
  | onlineKontozugang
  /-- Art. 97 Abs. 1 Buchst. b (Nahbereich / POS): Elektronischer Zahlungsvorgang ohne Fernauslösung. -/
  | elektronischerZahlungsvorgangNahbereich
  /-- Art. 97 Abs. 1 Buchst. b i. V. m. Abs. 2: Elektronischer **Fernzahlungsvorgang** (erfordert
      zusätzlich dynamische Verknüpfung mit Betrag und Zahlungsempfänger!). -/
  | elektronischerFernzahlungsvorgang
  /-- Art. 97 Abs. 1 Buchst. c: Handlung über einen Fernzugang mit Betrugs- oder Missbrauchsrisiko. -/
  | fernhandlungMitBetrugsrisiko
  /-- Nicht-elektronischer Vorgang (z. B. Papierauftrag, Post/Telefon — ErwG 95: kein Art.-97-Fall). -/
  | nichtElektronischPapierOderTelefon
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer starken Kundenauthentifizierung nach Art. 4 Nr. 30 und Art. 97
    Abs. 1–3 i. V. m. RTS-Ausnahmen nach Art. 98 Abs. 1 Buchst. b. -/
structure ScaPruefungAnfrageArt97 where
  vorgang : ScaVorgangsArtArt97
  /-- Art. 98 Abs. 1 Buchst. b: Greift eine Ausnahme nach den RTS (DelVO (EU) 2018/389)? -/
  rtsAusnahmeArt98Greift : Option Bool
  /-- Erstes und zweites herangezogenes Authentifizierungselement (Art. 4 Nr. 30 verlangt
      mindestens **zwei verschiedene** Kategorien aus Wissen, Besitz, Inhärenz!). -/
  element1 : ScaElementKategorie
  element2 : ScaElementKategorie
  /-- Art. 4 Nr. 30: Sind die beiden Elemente voneinander unabhängig (Kompromittierung eines
      Elements gefährdet Zuverlässigkeit des anderen nicht)? -/
  elementeUnabhaengig : Option Bool
  /-- Art. 4 Nr. 30 / Art. 97 Abs. 3: Ist die Vertraulichkeit und Integrität der
      Authentifizierungsdaten geschützt? -/
  vertraulichkeitUndIntegritaetGeschuetzt : Option Bool
  /-- Art. 97 Abs. 2: Verknüpfen die Elemente den Vorgang dynamisch mit dem genauen Betrag und
      dem genauen Zahlungsempfänger (nur bei `elektronischerFernzahlungsvorgang` zwingend!)? -/
  dynamischeVerknuepfungBetragUndEmpfaenger : Option Bool
deriving DecidableEq, Repr

/-- Art. 97 Abs. 1–2: Ist eine starke Kundenauthentifizierung grundsätzlich erforderlich (sofern
    keine RTS-Ausnahme nach Art. 98 Abs. 1 Buchst. b greift)? -/
def scaPflichtigArt97 (vorgang : ScaVorgangsArtArt97) (rtsAusnahme : Option Bool) : Ergebnis :=
  match vorgang with
  | .nichtElektronischPapierOderTelefon => .nein
  | _ => ergebnisNicht (vonOption rtsAusnahme)

/-- Art. 4 Nr. 30 und Art. 97 Abs. 1–3: Genügt das eingesetzte Authentifizierungsverfahren den
    unionsrechtlichen SCA-Anforderungen (inkl. dynamischer Verknüpfung nach Abs. 2 bei
    elektronischen Fernzahlungsvorgängen)? -/
def scaAnforderungenErfuelltArt97 (a : ScaPruefungAnfrageArt97) : Ergebnis :=
  if a.element1 == a.element2 then
    -- Zwei Elemente derselben Kategorie (z. B. Passwort + PIN = zweimal Wissen) genügen NIE!
    .nein
  else
    let basis :=
      ergebnisUnd (vonOption a.elementeUnabhaengig)
        (vonOption a.vertraulichkeitUndIntegritaetGeschuetzt)
    match a.vorgang with
    | .elektronischerFernzahlungsvorgang =>
      ergebnisUnd basis (vonOption a.dynamischeVerknuepfungBetragUndEmpfaenger)
    | _ => basis

/-! ## Beschwerdefristen (Art. 101), Aufsicht (Art. 100), Vollharmonisierung (Art. 107) und Umsetzung (Art. 115) -/

/-- Regelantwortfrist für Beschwerden nach Art. 101 Abs. 2 Satz 2: **15 Arbeitstage**. -/
def beschwerdeFristRegelArbeitstageArt101 : Nat := 15

/-- Absolute Höchstfrist in Ausnahmefällen nach Art. 101 Abs. 2 Satz 4: **35 Arbeitstage**. -/
def beschwerdeFristAusnahmeMaxArbeitstageArt101 : Nat := 35

/-- Sachverhalt zur Prüfung der Beschwerdebeantwortung durch einen ZDL nach Art. 101 Abs. 2. -/
structure BeschwerdeAntwortAnfrageArt101 where
  /-- Verstrichene Arbeitstage seit Eingang der Beschwerde bis zur endgültigen Antwort. -/
  arbeitstageBisEndgueltigeAntwort : Nat
  /-- Wurde die Antwort in Papierform oder (bei Vereinbarung) auf einem anderen dauerhaften
      Datenträger erteilt und auf alle angesprochenen Fragen eingegangen? -/
  formUndVollstaendigkeitErfuellt : Bool
  /-- Liegt ein Ausnahmefall vor aus Gründen, die der ZDL nicht zu verantworten hat? -/
  ausnahmefallNichtVomZdlZuVertreten : Option Bool
  /-- Wurde innerhalb von 15 Arbeitstagen ein vorläufiges Antwortschreiben mit eindeutiger Angabe
      der Verzögerungsgründe und des endgültigen Antworttermins versandt? -/
  vorlaeufigeAntwortMitGruendenUndTerminBinnen15Tagen : Bool
  /-- Verstrichene Arbeitstage bis zum Versand des vorläufigen Antwortschreibens (nur relevant bei
      > 15 Arbeitstagen). -/
  arbeitstageBisVorlaeufigeAntwort : Nat
deriving DecidableEq, Repr

/-- Art. 101 Abs. 2: Hat der Zahlungsdienstleister die gesetzlichen Beschwerdefristen eingehalten?
    * Bis einschl. **15 Arbeitstage** (bei Form- und Vollständigkeitserfüllung) → `.ja`.
    * Über **35 Arbeitstage** → ausnahmslos `.nein` („darf 35 Arbeitstage in keinem Fall
      überschreiten“).
    * Zwischen **16 und 35 Arbeitstagen** → nur `.ja`, wenn (a) ein nicht vom ZDL zu vertretender
      Ausnahmefall vorliegt UND (b) binnen höchstens 15 Arbeitstagen ein begründetes vorläufiges
      Antwortschreiben mit Zieltermin versandt wurde! -/
def beschwerdeAntwortFristgerechtArt101 (a : BeschwerdeAntwortAnfrageArt101) : Ergebnis :=
  if !a.formUndVollstaendigkeitErfuellt then
    .nein
  else if a.arbeitstageBisEndgueltigeAntwort ≤ beschwerdeFristRegelArbeitstageArt101 then
    .ja
  else if a.arbeitstageBisEndgueltigeAntwort > beschwerdeFristAusnahmeMaxArbeitstageArt101 then
    .nein
  else if !a.vorlaeufigeAntwortMitGruendenUndTerminBinnen15Tagen ||
          a.arbeitstageBisVorlaeufigeAntwort > beschwerdeFristRegelArbeitstageArt101 then
    .nein
  else
    vonOption a.ausnahmefallNichtVomZdlZuVertreten

/-- Art. 100 Abs. 4: Zuständige Aufsichtsbehörde bei Verstößen gegen Titel III oder IV. -/
inductive ZustaendigeBehoerdeArt100Abs4 where
  | herkunftsmitgliedstaat
  | aufnahmemitgliedstaat
deriving DecidableEq, Repr

/-- Art. 100 Abs. 4: Bei grenzüberschreitender Tätigkeit über Agenten oder Zweigniederlassungen
    auf Grundlage des Niederlassungsrechts ist der **Aufnahmemitgliedstaat** zuständig; im Übrigen
    der **Herkunftsmitgliedstaat**. -/
def bestimmeZustaendigeBehoerdeArt100Abs4
    (agentOderZweigniederlassungNiederlassungsrecht : Bool) : ZustaendigeBehoerdeArt100Abs4 :=
  if agentOderZweigniederlassungNiederlassungsrecht then .aufnahmemitgliedstaat
  else .herkunftsmitgliedstaat

/-- Ausgewählte nationale Abweichungsoptionen in der PSD2 zur Prüfung gegen die
    Vollharmonisierungs-Vorbehaltsliste des **Art. 107 Abs. 1**. -/
inductive NationaleOptionPsd2 where
  | art2Abs5_crdInstituteAusnahme
  | art32_kleineZahlungsinstitute
  | art38Abs2_kleinstunternehmenTitelIII
  | art61Abs2_adrNichtVerbraucher
  | art61Abs3_kleinstunternehmenTitelIV
  | art62Abs5_surchargingVerbot
  | art63Abs2_3_kleinbetragUndEgeld
  | art74Abs1_haftungsreduktionZahler
  | art86_kuerzereAusfuehrungsfristen
  /-- Im operativen Text ausdrücklich vorgesehene nationale Option (günstigere Erstattungsrechte
      bei Nicht-Euro-Lastschriften), jedoch in der Vorbehaltsliste des Art. 107 Abs. 1 **nicht**
      aufgeführt! -/
  | art76Abs4_nichtEuroLastschriftGuenstiger
  /-- Im operativen Text ausdrücklich vorgesehene nationale Option (vorteilhaftere
      Streitbeilegungsregeln), jedoch in der Vorbehaltsliste des Art. 107 Abs. 1 **nicht**
      aufgeführt! -/
  | art101Abs2Uabs2_streitbeilegungVorteilhafter
  /-- Sonstige harmonisierte Bestimmung ohne Öffnungsklausel (unzulässig nach Art. 107 Abs. 1). -/
  | sonstigeHarmonisierteNorm
deriving DecidableEq, Repr

/-- Steht die nationale Option ausdrücklich im Ausnahmekatalog des **Art. 107 Abs. 1**? -/
def inArt107Abs1Vorbehaltsliste : NationaleOptionPsd2 → Bool
  | .art2Abs5_crdInstituteAusnahme
  | .art32_kleineZahlungsinstitute
  | .art38Abs2_kleinstunternehmenTitelIII
  | .art61Abs2_adrNichtVerbraucher
  | .art61Abs3_kleinstunternehmenTitelIV
  | .art62Abs5_surchargingVerbot
  | .art63Abs2_3_kleinbetragUndEgeld
  | .art74Abs1_haftungsreduktionZahler
  | .art86_kuerzereAusfuehrungsfristen => true
  | .art76Abs4_nichtEuroLastschriftGuenstiger
  | .art101Abs2Uabs2_streitbeilegungVorteilhafter
  | .sonstigeHarmonisierteNorm => false

/-- Enthält der operative Text der PSD2 selbst eine ausdrückliche mitgliedstaatliche
    Öffnungsklausel? (Zeigt die bloß redaktionelle Auslassung in der Vorbehaltsliste des Art. 107
    Abs. 1 für Art. 76 Abs. 4 und Art. 101 Abs. 2 UAbs. 2 — keine materielle Regelungslücke, da
    beide Optionen selbst „in dieser Richtlinie festgelegt“ sind und Art. 101 Abs. 2 UAbs. 2
    Satz 2 zudem ausdrücklich „In diesem Fall gelten jene Vorschriften“ bestimmt.) -/
def hatOperativeOeffnungsklauselInPsd2 : NationaleOptionPsd2 → Bool
  | .sonstigeHarmonisierteNorm => false
  | _ => true

/-- Art. 107 Abs. 3: Darf ein Zahlungsdienstleister vertraglich von nationalen Umsetzungsnormen
    abweichen? Nur zugunsten des Nutzers (Satz 2) oder bei ausdrücklicher gesetzlicher Erlaubnis
    (Satz 1, z. B. Art. 38 Abs. 1 / Art. 61 Abs. 1). -/
def vertraglicheAbweichungZdlZulaessigArt107Abs3 (guenstigerFuerNutzer : Bool)
    (gesetzlichAusdruecklichZugelassen : Bool) : Bool :=
  guenstigerFuerNutzer || gesetzlichAusdruecklichZugelassen

/-- Umsetzungs- und Anwendungsstichtag der PSD2 nach Art. 115 Abs. 1–2: **13. Januar 2018**
    (`20180113`). -/
def stichtagAnwendungPsd2Art115 : DatumZahl := 20180113

/-- Art. 115 Abs. 2: Gilt die PSD2-Umsetzung am gegebenen Kalenderdatum (`YYYYMMDD`)? -/
def psd2ZeitlichAnwendbarArt115 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagAnwendungPsd2Art115

/-! ## Beweise, beidseitige Kanten und Cross-Act-Struktursätze (DSGVO, DORA, Verbandsklagen) -/

/-- **Cross-Act-Satz (PSD2 Art. 94 Abs. 1–2 × DSGVO Art. 6, Art. 17 Abs. 1 Buchst. b, Art. 20):**
    1. **Lesartendivergenz bei regulären Zahlungsdienstdaten ohne DSGVO-Freiwilligkeit:**
       Liegt eine ausdrückliche vertragliche Zustimmung vor, fehlt aber mangels Freiwilligkeit
       (Art. 7 Abs. 4 DSGVO) eine DSGVO-Einwilligung, ist die Verarbeitung nach der
       EDPB-06/2020-Lesart zulässig (`.ja`, Rechtsgrundlage `DSGVO.Rechtsgrundlage.vertragArt6Abs1b`,
       übertragbarkeitsfähig nach Art. 20 DSGVO!), nach der wortlautnahen DSGVO-Lesart jedoch
       unzulässig (`.nein`, Rechtsgrundlage `DSGVO.Rechtsgrundlage.einwilligungArt6Abs1a`).
    2. **Widerrufsfolge über `EuLawLean.DSGVO.art17LoeschungAnspruch`:** Bei Einordnung als
       DSGVO-Einwilligung löst der Widerruf ohne anderweitige Rechtsgrundlage den Löschungsanspruch
       nach Art. 17 Abs. 1 Buchst. b DSGVO aus (`.ja`).
    3. **Betrugsbekämpfung (Art. 94 Abs. 1) unter DSGVO-Vorbehalt:** Da Art. 94 Abs. 1 Satz 1 an
       die Mitgliedstaaten gerichtet ist und Satz 2 die DSGVO (über Art. 94 Abs. 2 DSGVO) zwingend
       für anwendbar erklärt, führt Betrugsbekämpfung *ohne* geklärte Art.-6-DSGVO-Rechtsgrundlage
       unter beiden Lesarten ehrlich zu `.offen` (bei fehlender Grundlage `.nein`) und erst bei
       positiv festgestellter Art.-6-DSGVO-Rechtsgrundlage zu `.ja`. -/
theorem cross_act_art94_psd2_vs_dsgvo :
    let fallVertragOhneFreiwilligkeit : DatenschutzAnfrageArt94 :=
      ⟨false, none, true, true, false, false, false⟩
    let fallBetrugsbekaempfungUngeklaert : DatenschutzAnfrageArt94 :=
      ⟨true, none, false, false, false, false, false⟩
    let fallBetrugsbekaempfungMitArt6 : DatenschutzAnfrageArt94 :=
      ⟨true, some true, false, false, false, false, false⟩
    let fallBetrugsbekaempfungOhneArt6 : DatenschutzAnfrageArt94 :=
      ⟨true, some false, false, false, false, false, false⟩
    let loeschfallWiderruf : EuLawLean.DSGVO.LoeschungsfallArt17 :=
      { grund := some .einwilligungWiderrufenOhneAndereGrundlage, grundErfuellt := .ja }
    let portabilitaetVertrag : EuLawLean.DSGVO.UebertragbarkeitFallArt20 :=
      { vonBetroffenerBereitgestellt := true,
        rechtsgrundlage := dsgvoRechtsgrundlageFuerArt94Abs2 .vertraglicheZustimmungEdpb06_2020 false,
        automatisiert := true }
    -- 1. Echte Lesartendivergenz bei vertraglicher Zustimmung ohne DSGVO-Freiwilligkeit:
    datenverarbeitungZulaessigArt94 .vertraglicheZustimmungEdpb06_2020 fallVertragOhneFreiwilligkeit = .ja ∧
    datenverarbeitungZulaessigArt94 .dsgvoEinwilligungArt6Art9 fallVertragOhneFreiwilligkeit = .nein ∧
    dsgvoRechtsgrundlageFuerArt94Abs2 .vertraglicheZustimmungEdpb06_2020 false = .vertragArt6Abs1b ∧
    dsgvoRechtsgrundlageFuerArt94Abs2 .dsgvoEinwilligungArt6Art9 false = .einwilligungArt6Abs1a ∧
    -- 2. DSGVO Art. 20 (Portabilität über Vertrag) und Art. 17 Abs. 1 Buchst. b (Löschung bei Einwilligungswiderruf):
    EuLawLean.DSGVO.art20ErhaltAnspruch portabilitaetVertrag = .ja ∧
    EuLawLean.DSGVO.art17LoeschungAnspruch loeschfallWiderruf = .ja ∧
    -- 3. Art. 94 Abs. 1 Betrugsbekämpfung verlangt Art.-6-DSGVO-Rechtsgrundlage (kein unbedingtes .ja!):
    datenverarbeitungZulaessigArt94 .vertraglicheZustimmungEdpb06_2020 fallBetrugsbekaempfungUngeklaert = .offen ∧
    datenverarbeitungZulaessigArt94 .dsgvoEinwilligungArt6Art9 fallBetrugsbekaempfungUngeklaert = .offen ∧
    datenverarbeitungZulaessigArt94 .vertraglicheZustimmungEdpb06_2020 fallBetrugsbekaempfungOhneArt6 = .nein ∧
    datenverarbeitungZulaessigArt94 .vertraglicheZustimmungEdpb06_2020 fallBetrugsbekaempfungMitArt6 = .ja ∧
    datenverarbeitungZulaessigArt94 .dsgvoEinwilligungArt6Art9 fallBetrugsbekaempfungMitArt6 = .ja := by
  decide

/-- **Cross-Act-Satz (PSD2 Art. 95–96 × DORA Art. 19, Art. 23, Art. 64 — beidseitiger
    Stichtagswechsel `20250116` vs. `20250117` und Kundenbenachrichtigungsasymmetrie):**
    1. **Stichtagskante `20250116` vs. `20250117`:** Bis zum 16. 1. 2025 gilt PSD2 Art. 96 Abs. 1–5
       für Zahlungsinstitute, Kreditinstitute, E-Geld-Institute und AISPs; ab dem 17. 1. 2025
       wechseln genau die vier in Art. 96 Abs. 7 Buchst. a–d genannten Gruppen ins DORA-Regime
       (Kapitel III, Art. 19 i. V. m. Art. 23 DORA), während **Postscheckämter** (Art. 1 Abs. 1
       Buchst. c) auch ab `20250117` unter PSD2 Art. 96 Abs. 1–5 verbleiben.
    2. **Fortgeltung der jährlichen Betrugsstatistik (Art. 96 Abs. 6):** Gilt nach `20250117`
       weiterhin für *alle* ZDL einschließlich DORA-erfasster Zahlungs- und Kreditinstitute.
    3. **Kundenbenachrichtigungsasymmetrie bei *potenzieller* finanzieller Auswirkung:** Bei einem
       schwerwiegenden nicht-IKT-bezogenen Zahlungsvorfall, der sich auf finanzielle
       Kundeninteressen *auswirken könnte* (tatsächliche Auswirkung noch `some false`), löst
       **PSD2 Art. 96 Abs. 1 UAbs. 2** die Kundenbenachrichtigungspflicht aus (`.ja`), während
       **DORA Art. 19 Abs. 3 UAbs. 1** (`EuLawLean.DORA.kundenInformationspflichtArt19Abs3`) bei
       `auswirkungAufFinanzielleKundeninteressen = some false` mit `.nein` antwortet — obwohl die
       Behördenmeldepflicht nach `EuLawLean.DORA.meldepflichtZwingendArt19Abs1` (über Art. 23 DORA)
       bejaht ist (`.ja`)! -/
theorem cross_act_dora_uebergang_20250117_und_kundenbenachrichtigung :
    let doraZahlungsvorfallNurPotenziell : EuLawLean.DORA.VorfallSachverhalt :=
      { kategorie := .zahlungsinstitut,
        ereignisArt := .nichtIktZahlungsvorfall,
        betrifftKritischeOderWichtigeFunktion := some true,
        rtsWesentlichkeitsschwelleErreicht := some true,
        erheblicheCyberbedrohungNachRts := some false,
        bedrohungRelevantFuerFinanzsystemOderKunden := some false,
        auswirkungAufFinanzielleKundeninteressen := some false,
        kenntnisErlangt := some true,
        kundenSchutzmassnahmenErforderlich := some false,
        betroffeneMitgliedstaaten := 1,
        bedeutendesKreditinstitutSsm := some false,
        mitgliedstaatVerlangtDoppelmeldungNis2 := some false,
        meldepflichtAusgelagert := false,
        auslagerungSektorrechtlichZulaessig := some true,
        verletzungPersonenbezogenerDaten := some false,
        risikoFuerRechteNatuerlicherPersonen := some false }
    -- 1. Zweiseitiger Stichtagswechsel 20250116 vs. 20250117:
    EuLawLean.DORA.doraZeitlichAnwendbar 20250116 = false ∧
    EuLawLean.DORA.doraZeitlichAnwendbar 20250117 = true ∧
    bestimmeVorfallMeldeRegime .zahlungsinstitut 20250116 = .psd2Art96Abs1Bis5 ∧
    bestimmeVorfallMeldeRegime .zahlungsinstitut 20250117 = .doraKapitelIIIArt19Und23 ∧
    bestimmeVorfallMeldeRegime .ausgenommenesZahlungsinstitutArt32 20250117 = .doraKapitelIIIArt19Und23 ∧
    bestimmeVorfallMeldeRegime .kontoinformationsdienstleisterArt33 20250117 = .doraKapitelIIIArt19Und23 ∧
    -- Postscheckamt (Art. 1(1)(c) PSD2 / Art. 2(3)(f) DORA) bleibt ab 20250117 im PSD2-Regime!
    bestimmeVorfallMeldeRegime .postscheckamt 20250117 = .psd2Art96Abs1Bis5 ∧
    -- 2. Art. 96 Abs. 6 (Betrugsstatistik) gilt trotz Art. 96 Abs. 7 weiter:
    betrugsStatistikPflichtArt96Abs6 .zahlungsinstitut 20250117 = true ∧
    betrugsStatistikPflichtArt96Abs6 .kreditinstitut 20250117 = true ∧
    -- 3. Post-DORA-Kundenbenachrichtigungsasymmetrie (Art. 96 Abs. 1 UAbs. 2 PSD2 vs. Art. 19 Abs. 3 DORA):
    EuLawLean.DORA.meldepflichtZwingendArt19Abs1 doraZahlungsvorfallNurPotenziell = .ja ∧
    EuLawLean.DORA.kundenInformationspflichtArt19Abs3 doraZahlungsvorfallNurPotenziell = .nein ∧
    kundenBenachrichtigungPsd2Art96Abs1 true (some false) (some true) = .ja := by
  decide

/-- Universeller Satz zu Art. 96 Abs. 6: Die jährliche Pflicht zur Übermittlung statistischer
    Betrugsdaten bleibt für jeden Zahlungsdienstleister zu jedem Stichtag (vor und nach dem
    17. 1. 2025) bestehen. -/
theorem art96_6_betrugsstatistik_fuer_alle_zdl_unabhaengig_von_dora
    (kat : ZahlungsdienstleisterKategorie) (stichtag : DatumZahl)
    (hZdl : istZahlungsdienstleister kat = true) :
    betrugsStatistikPflichtArt96Abs6 kat stichtag = true := by
  simpa [betrugsStatistikPflichtArt96Abs6] using hZdl

/-- Universeller Satz zu Art. 4 Nr. 30 und Art. 97: Zwei Elemente aus derselben Kategorie (z. B.
    zweimal Wissen oder zweimal Besitz) erfüllen niemals die starke Kundenauthentifizierung. -/
theorem art97_gleiche_kategorie_niemals_sca (a : ScaPruefungAnfrageArt97)
    (hGleich : a.element1 = a.element2) :
    scaAnforderungenErfuelltArt97 a = .nein := by
  simp [scaAnforderungenErfuelltArt97, hGleich]

/-- Art. 97 Abs. 1–2 und ErwG 95: Pflichtfälle, Zwei-aus-drei-Kategorien und zwingende dynamische
    Verknüpfung mit Betrag und Empfänger bei elektronischen Fernzahlungsvorgängen. -/
theorem art97_sca_und_dynamische_verknuepfung :
    scaPflichtigArt97 .onlineKontozugang (some false) = .ja ∧
    scaPflichtigArt97 .elektronischerFernzahlungsvorgang (some false) = .ja ∧
    scaPflichtigArt97 .elektronischerFernzahlungsvorgang (some true) = .nein ∧
    scaPflichtigArt97 .nichtElektronischPapierOderTelefon (some false) = .nein ∧
    -- Zwei verschiedene Kategorien (Wissen + Besitz) am POS ohne dynamische Verknüpfung → .ja:
    scaAnforderungenErfuelltArt97
      ⟨.elektronischerZahlungsvorgangNahbereich, some false, .wissen, .besitz,
       some true, some true, some false⟩ = .ja ∧
    -- Bei elektronischem Fernzahlungsvorgang ohne dynamische Verknüpfung → .nein (Art. 97 Abs. 2)!
    scaAnforderungenErfuelltArt97
      ⟨.elektronischerFernzahlungsvorgang, some false, .wissen, .besitz,
       some true, some true, some false⟩ = .nein ∧
    -- Mit dynamischer Verknüpfung → .ja:
    scaAnforderungenErfuelltArt97
      ⟨.elektronischerFernzahlungsvorgang, some false, .besitz, .inhaerenz,
       some true, some true, some true⟩ = .ja ∧
    -- Gleiche Kategorie (Wissen + Wissen) → .nein:
    scaAnforderungenErfuelltArt97
      ⟨.onlineKontozugang, some false, .wissen, .wissen, some true, some true, some true⟩ = .nein := by
  decide

/-- Art. 101 Abs. 2: Exakte beidseitige Beschwerdefristkanten (**15 vs. 16 Arbeitstage** im
    Regelfall und für das vorläufige Antwortschreiben; **35 vs. 36 Arbeitstage** Höchstfrist in
    Ausnahmefällen). -/
theorem art101_2_beschwerdefristen_15_und_35_arbeitstage :
    beschwerdeAntwortFristgerechtArt101 ⟨15, true, some false, false, 0⟩ = .ja ∧
    beschwerdeAntwortFristgerechtArt101 ⟨16, true, some false, false, 0⟩ = .nein ∧
    -- Ausnahmefall mit rechtzeitiger vorläufiger Antwort binnen 15 Arbeitstagen: 35 vs. 36 Tage!
    beschwerdeAntwortFristgerechtArt101 ⟨35, true, some true, true, 15⟩ = .ja ∧
    beschwerdeAntwortFristgerechtArt101 ⟨36, true, some true, true, 15⟩ = .nein ∧
    -- Verspätete vorläufige Antwort (Tag 16) schadet selbst bei Endantwort an Tag 35!
    beschwerdeAntwortFristgerechtArt101 ⟨35, true, some true, true, 16⟩ = .nein ∧
    -- Ausnahmefall ungeklärt → ehrlich .offen:
    beschwerdeAntwortFristgerechtArt101 ⟨25, true, none, true, 10⟩ = .offen := by
  decide

/-- Art. 100 Abs. 4, Art. 107 Abs. 1 & 3 und Art. 115 Abs. 1–2: Zuständigkeitswechsel bei
    Niederlassungen, redaktionelle Auslassung in der Vollharmonisierungs-Vorbehaltsliste des
    Art. 107 Abs. 1 (Art. 76 Abs. 4 und Art. 101 Abs. 2 UAbs. 2 sind materiell selbst „in dieser
    Richtlinie festgelegt“ und von „In diesem Fall gelten jene Vorschriften“ erfasst — `W1`, keine
    materielle Regelungslücke) sowie zweiseitiger Umsetzungsstichtag `20180112` vs. `20180113`. -/
theorem art100_107_115_aufsicht_vollharmonisierung_und_stichtag :
    bestimmeZustaendigeBehoerdeArt100Abs4 false = .herkunftsmitgliedstaat ∧
    bestimmeZustaendigeBehoerdeArt100Abs4 true = .aufnahmemitgliedstaat ∧
    -- Redaktionelle Auslassung in der Vorbehaltsliste des Art. 107 Abs. 1 (materiell selbst „in dieser Richtlinie festgelegt“):
    hatOperativeOeffnungsklauselInPsd2 .art76Abs4_nichtEuroLastschriftGuenstiger = true ∧
    inArt107Abs1Vorbehaltsliste .art76Abs4_nichtEuroLastschriftGuenstiger = false ∧
    hatOperativeOeffnungsklauselInPsd2 .art101Abs2Uabs2_streitbeilegungVorteilhafter = true ∧
    inArt107Abs1Vorbehaltsliste .art101Abs2Uabs2_streitbeilegungVorteilhafter = false ∧
    -- Art. 107 Abs. 3: Günstigere Konditionen zulässig, Verschlechterung ohne Erlaubnis verboten:
    vertraglicheAbweichungZdlZulaessigArt107Abs3 true false = true ∧
    vertraglicheAbweichungZdlZulaessigArt107Abs3 false false = false ∧
    -- Art. 115 Abs. 2: Beidseitige Stichtagskante 12. 1. 2018 vs. 13. 1. 2018:
    psd2ZeitlichAnwendbarArt115 20180112 = false ∧
    psd2ZeitlichAnwendbarArt115 20180113 = true := by
  decide

/-- **Cross-Act-Satz (PSD2 Art. 38 Abs. 2, Art. 61 Abs. 3 × Verbandsklagen-RL (EU) 2020/1828
    Anhang I Nr. (54), Art. 2 Abs. 1 und Art. 3 Nr. 1):**
    1. Verbraucher-Verbandsklagen wegen PSD2-Verstößen (z. B. unzulässiges Surcharging nach Art. 62
       Abs. 4 oder fehlende Erstattung nach Art. 73) fallen über **Anhang I Nr. (54)** unmittelbar
       in den unionsrechtlichen Anwendungsbereich der Verbandsklagen-RL (auch nach Einstellung des
       Verstoßes!).
    2. **Asymmetrie bei Kleinstunternehmen:** Selbst wenn ein Mitgliedstaat Kleinstunternehmen nach
       **Art. 38 Abs. 2 und Art. 61 Abs. 3 PSD2** materiell den Verbrauchern gleichstellt (kein
       Corporate Opt-out zulässig), sind juristische Personen bzw. gewerblich handelnde
       Kleinstunternehmen nach `EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1` **keine**
       Verbraucher — sodass ihnen die unionsrechtliche Verbandsklage nach RL (EU) 2020/1828
       verschlossen bleibt (`.nein`)! -/
theorem cross_act_psd2_verbandsklagen_anhangI_nr54 :
    let verbraucherVerstossPsd2 : EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2 :=
      { verstossDurchUnternehmer := some true,
        normInAnhangI := true,
        kollektivinteressenVerbraucherBetroffenOderBedroht := some true,
        zeitstatus := .vorKlageerhebungEingestellt,
        nationaleAusdehnungErwG18 := false }
    let kleinstunternehmenAlsJuristischePerson : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 :=
      { natuerlichePerson := false,
        ausserhalbGewerblicherGeschaeftlicherBeruflicherTaetigkeit := some false }
    let einzelunternehmerGewerblich : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 :=
      { natuerlichePerson := true,
        ausserhalbGewerblicherGeschaeftlicherBeruflicherTaetigkeit := some false }
    let kleinstunternehmenVerstossOhneVerbraucher : EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2 :=
      { verstossDurchUnternehmer := some true,
        normInAnhangI := true,
        kollektivinteressenVerbraucherBetroffenOderBedroht := some false,
        zeitstatus := .fortdauernd,
        nationaleAusdehnungErwG18 := false }
    -- 1. Verbraucher-Verbandsklage gegen PSD2-Verstoß (Anhang I Nr. (54)) ist eröffnet:
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 verbraucherVerstossPsd2 = .ja ∧
    -- 2. Gleichgestelltes Kleinstunternehmen: nach PSD2 Art. 61(3) geschützt, nach Verbandsklagen-RL kein Verbraucher!
    corporateOptOutTitelIVZulaessig .art74_haftungZahler50Eur .kleinstunternehmen (some true) = .nein ∧
    EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1 kleinstunternehmenAlsJuristischePerson = .nein ∧
    EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1 einzelunternehmerGewerblich = .nein ∧
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 kleinstunternehmenVerstossOhneVerbraucher = .nein := by
  decide

end EuLawLean.PSD2
