import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Digitale-Inhalte-Richtlinie: Anwendungsbereich, Bereitstellung und Vertragsmäßigkeit (Art. 1–10 RL (EU) 2019/770)

Fassung: Konsolidierte Fassung vom 22. 5. 2019 (`02019L0770-20190522`, einschließlich der
Berichtigung ABl. L 305 vom 26. 11. 2019, S. 62) der Richtlinie (EU) 2019/770 des Europäischen
Parlaments und des Rates vom 20. Mai 2019 über bestimmte vertragsrechtliche Aspekte der
Bereitstellung digitaler Inhalte und digitaler Dienstleistungen; ergänzend Erstfassung ABl. L 136
vom 22. 5. 2019 (`32019L0770`) ausschließlich für Erwägungsgründe (ErwG 17, 25, 40, 41, 47, 49).

Hinweis zur Berichtigung ABl. L 305 vom 26. 11. 2019, S. 62: Die Berichtigung betrifft neben dem
verfügenden Teil (insb. durchgängig „kostenfrei“ → „unentgeltlich“ in Art. 14 Abs. 3, Art. 16
Abs. 4 und Art. 19 Abs. 2) auch die Erwägungsgründe 6, 8, 12, 21, 32, 33, 41, 48, 53, 54, 62, 65
und 83, die in EUR-Lex-Konsolidierungen nicht geführt werden. Keiner der in diesem Paket wörtlich
aus `32019L0770` zitierten Erwägungsgründe (ErwG 17, 25, 40, zitierter Abschnitt aus ErwG 41,
ErwG 47, 49, 59, 60, 67, 78) ist von dieser Berichtigung verfälscht; insbesondere wird der
berichtigte ErwG 32 bewusst nicht aus `32019L0770` zitiert.

Modelliert:
* Art. 1, Art. 2 Nr. 1–9 und 13 sowie Art. 4: Gegenstand, Begriffe (digitale Inhalte, digitale
  Dienstleistungen, Waren mit digitalen Elementen, Integration, Unternehmer, Verbraucher, Preis
  inkl. digitaler Darstellung eines Werts, personenbezogene Daten, digitale Umgebung, dauerhafter
  Datenträger) sowie Vollharmonisierung (Art. 4).
* Art. 3 Abs. 1–8:
  - Gegenleistung durch Geldpreis, digitale Wertdarstellung (Art. 2 Nr. 7, Art. 3 Abs. 1 UAbs. 1)
    oder personenbezogene Daten (Art. 3 Abs. 1 UAbs. 2) einschließlich beider Rückausnahmen
    (ausschließliche Verarbeitung zur Bereitstellung im Einklang mit der Richtlinie bzw. zur
    Erfüllung rechtlicher Anforderungen des Unternehmers, ohne Verarbeitung zu anderen Zwecken)
    sowie Abgrenzung zu bloßer Werbeeinblendung/passiver Metadatenerhebung (ErwG 25, Art. 25).
  - Maßgeschneiderte Entwicklung nach Verbraucherspezifikation (Art. 3 Abs. 2) und körperliche
    Datenträger ausschließlich als Träger digitaler Inhalte (Art. 3 Abs. 3 — ohne Art. 5 und 13!).
  - Abgrenzung zu Waren mit digitalen Elementen (Art. 3 Abs. 4 → RL (EU) 2019/771) einschließlich
    der gesetzlichen Zweifelsvermutung zugunsten des Kaufvertrags (Art. 3 Abs. 4 Satz 2).
  - Alle acht Bereichsausnahmen (Art. 3 Abs. 5 Buchst. a bis h), einschließlich der Rückausnahme
    für nummernunabhängige interpersonelle Kommunikationsdienste / OTT (Buchst. b) und der
    FOSS-Ausnahme (Buchst. f) mit Lesartenvergleich zur Kombination aus Bereitstellungs- und
    Sicherheits-, Kompatibilitäts- oder Interoperabilitäts-Datenverarbeitung.
  - Bündel- oder Paketverträge (Art. 3 Abs. 6): Geltung nur für digitale Elemente, Ausschluss von
    Art. 19 bei EECC-Paketen mit Internetzugangs- oder nummerngebundenen Kommunikationsdiensten
    (UAbs. 2) sowie nationales Recht für die Auswirkungen auf übrige Paketelemente (UAbs. 3).
  - Sektorspezifischer Unionsrechtsvorrang (Art. 3 Abs. 7: Verdrängung nur der konkret
    kollidierenden Bestimmung bei fortbestehender Anwendbarkeit der übrigen RL-Bestimmungen) und
    Vorrang des Datenschutzrechts / der DSGVO und ePrivacy-RL (Art. 3 Abs. 8, ErwG 40).
* Art. 5: Bereitstellungspflicht (unverzüglich nach Vertragsschluss mangels anderer Vereinbarung,
  Erfüllungsbegriff nach Abs. 2 Buchst. a und b unter Berücksichtigung der nicht vom Verbraucher
  bestimmten unternehmerkontrollierten Einrichtung nach ErwG 41; Nichtanwendbarkeit auf reine
  körperliche Datenträger nach Art. 3 Abs. 3).
* Art. 6–10: Vertragsmäßigkeit aus subjektiven Anforderungen (Art. 7 Buchst. a–d), objektiven
  Anforderungen (Art. 8 Abs. 1 Buchst. a–d inkl. der drei Exkulpationsgründe i–iii bei öffentlichen
  Erklärungen), Aktualisierungspflicht inkl. Sicherheitsaktualisierungen (Art. 8 Abs. 2 Buchst. a–b)
  und Haftungsausschluss bei Nichtinstallation (Art. 8 Abs. 3), durchgehende Vertragsmäßigkeit bei
  fortlaufender Bereitstellung (Art. 8 Abs. 4), strikt merkmalsbezogene ausdrückliche und gesonderte
  Abweichungsvereinbarung für bestimmte Merkmale nach Abs. 1 oder Abs. 2 (Art. 8 Abs. 5), neueste
  Version (Art. 8 Abs. 6), unsachgemäße Integration (Art. 9 Buchst. a–b) sowie Rechtsmängel / Rechte
  Dritter mit Öffnungsklausel zugunsten nationaler Nichtigkeit oder Aufhebung (Art. 10).
* Dokumentierter redaktioneller Textbefund: In Art. 24 Abs. 2 fehlt in der deutschen Amtsblatt- und
  Konsolidierungsfassung (`02019L0770-20190522`) die Jahreszahl „2022“ („ab dem 1. Januar erfolgt“).

Lesarten:
* `LesartDualUse`: Verbraucherbegriff bei Verträgen mit doppeltem Zweck (Art. 2 Nr. 6 vs. ErwG 17):
  Anders als ErwG 17 der Verbraucherrechte-RL 2011/83/EU überlässt ErwG 17 der RL (EU) 2019/770
  die Einordnung nicht überwiegend gewerblicher Dual-Use-Verträge ausdrücklich den Mitgliedstaaten.
* `LesartMetadatenWerbung`: Einordnung rein passiver Metadatenerhebung oder bloßer
  Werbeeinblendungen ohne gesonderte Datenbereitstellung (Art. 3 Abs. 1 UAbs. 2 vs. ErwG 25 und
  Art. 25): unionsrechtlich ausgenommen, sofern nationales Recht keinen Vertrag annimmt oder den
  Anwendungsbereich ausdehnt.
* `LesartFossDatenKombination`: Zusammenspiel von Art. 3 Abs. 1 UAbs. 2 und Art. 3 Abs. 5 Buchst. f
  bei unentgeltlicher freier und quelloffener Software, wenn personenbezogene Daten sowohl zur
  Bereitstellung/Gesetzeserfüllung als auch zur Verbesserung der Sicherheit, Kompatibilität oder
  Interoperabilität verarbeitet werden (`wortlautGetrennt` vs. `systematischKombiniert`).

Nicht modelliert:
* Unions- und nationales Urheberrecht und verwandte Schutzrechte (Art. 3 Abs. 9), nationale
  Vorschriften über Zustandekommen, Wirksamkeit, Nichtigkeit, Anfechtung und Schadensersatz
  (Art. 3 Abs. 10, wörtlich als Grenzbestimmung zitiert), vertragsrechtliche Folgen eines
  DSGVO-Einwilligungswiderrufs (ErwG 40) sowie die Einzelfallabwägung unbestimmter Begriffe
  („vernünftigerweise erwarten“, „unverzüglich“, „angemessene Frist“), die ehrlich als `Option Bool`
  / `Ergebnis.offen` abgebildet werden.
* Sekundärrechtliche Abgrenzungsdetails anderer Unionsrechtsakte (Art. 3 Abs. 7, z. B. EECC,
  Medizinprodukte-VO, Open-Data-RL).
-/

namespace EuLawLean.DigitaleInhalte

open EuLawLean

/-- Richtlinie (EU) 2019/770 über bestimmte vertragsrechtliche Aspekte der Bereitstellung digitaler
    Inhalte und digitaler Dienstleistungen. -/
def digitaleInhalteRL : Rechtsakt where
  celex := "02019L0770-20190522"
  kurz := "Digitale-Inhalte-RL"
  titel := "Richtlinie (EU) 2019/770 über bestimmte vertragsrechtliche Aspekte der Bereitstellung digitaler Inhalte und digitaler Dienstleistungen"
  fassung := "Konsolidierte Fassung vom 22. 5. 2019 inkl. Berichtigung ABl. L 305 vom 26. 11. 2019, S. 62; Erwägungsgründe aus Erstfassung 32019L0770"

/-! ## Wörtliche Zitate (`02019L0770-20190522` und `32019L0770`) -/

def art1 : Zitat := zitat "02019L0770-20190522" "Art. 1"
  "Ziel dieser Richtlinie ist es, zum reibungslosen Funktionieren des Binnenmarktes beizutragen \
  und dabei ein hohes Verbraucherschutzniveau herzustellen, indem gemeinsame Vorschriften über \
  bestimmte Anforderungen an zwischen Unternehmern und Verbrauchern geschlossene Verträge über die \
  Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen festgelegt werden"

def art2_1 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 1"
  "„digitale Inhalte“ Daten, die in digitaler Form erstellt und bereitgestellt werden;"

def art2_2 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 2"
  "Dienstleistungen, die dem Verbraucher die Erstellung, Verarbeitung oder Speicherung von Daten in \
  digitaler Form oder den Zugang zu solchen Daten ermöglichen, oder"

def art2_3 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 3"
  "„Waren mit digitalen Elementen“ bewegliche körperliche Gegenstände, die in einer Weise digitale \
  Inhalte oder digitale Dienstleistungen enthalten oder mit ihnen verbunden sind, dass die Waren \
  ihre Funktionen ohne diese digitalen Inhalte oder digitalen Dienstleistungen nicht erfüllen könnten;"

def art2_4 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 4"
  "„Integration“ die Verbindung und die Einbindung von digitalen Inhalten oder digitalen \
  Dienstleistungen mit den bzw. in die Komponenten der digitalen Umgebung des Verbrauchers, damit \
  die digitalen Inhalte oder digitalen Dienstleistungen gemäß den in dieser Richtlinie festgelegten \
  Anforderungen an die Vertragsmäßigkeit genutzt werden können;"

def art2_5 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 5"
  "„Unternehmer“ jede natürliche oder juristische Person, unabhängig davon, ob letztere öffentlicher \
  oder privater Natur ist, die in Bezug auf von dieser Richtlinie erfasste Verträge selbst oder \
  durch eine andere Person, die in ihrem Namen oder Auftrag handelt, zu Zwecken handelt, die \
  innerhalb ihrer gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit liegen;"

def art2_6 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 6"
  "„Verbraucher“ jede natürliche Person, die in Bezug auf von dieser Richtlinie erfasste Verträge \
  zu Zwecken handelt, die außerhalb ihrer gewerblichen, geschäftlichen, handwerklichen oder \
  beruflichen Tätigkeit liegen;"

def art2_7 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 7"
  "„Preis“ Geld oder eine digitale Darstellung eines Werts, das bzw. die im Austausch für die \
  Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen geschuldet wird;"

def art2_8 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 8"
  "„personenbezogene Daten“ personenbezogene Daten im Sinne des Artikels 4 Nummer 1 der Verordnung \
  (EU) 2016/679;"

def art2_9 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 9"
  "„digitale Umgebung“ Hardware, Software und Netzverbindungen aller Art, die von dem Verbraucher \
  für den Zugang zu oder die Nutzung von digitalen Inhalten oder digitalen Dienstleistungen verwendet \
  werden;"

def art2_13 : Zitat := zitat "02019L0770-20190522" "Art. 2 Nr. 13"
  "„dauerhafter Datenträger“ jedes Medium, das es dem Verbraucher oder dem Unternehmer gestattet, \
  an ihn persönlich gerichtete Informationen derart zu speichern, dass er sie in der Folge für eine \
  für die Zwecke der Informationen angemessene Dauer einsehen kann, und das die unveränderte \
  Wiedergabe der gespeicherten Informationen ermöglicht."

def art3_1_uabs1 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 1 UAbs. 1"
  "Diese Richtlinie gilt für alle Verträge, auf deren Grundlage der Unternehmer dem Verbraucher \
  digitale Inhalte oder digitale Dienstleistungen bereitstellt oder deren Bereitstellung zusagt und \
  der Verbraucher einen Preis zahlt oder dessen Zahlung zusagt."

def art3_1_uabs2 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 1 UAbs. 2"
  "Diese Richtlinie gilt auch, wenn der Unternehmer dem Verbraucher digitale Inhalte oder digitale \
  Dienstleistungen bereitstellt oder deren Bereitstellung zusagt und der Verbraucher dem Unternehmer \
  personenbezogene Daten bereitstellt oder deren Bereitstellung zusagt, außer in Fällen, in denen \
  die vom Verbraucher bereitgestellten personenbezogenen Daten durch den Unternehmer ausschließlich \
  zur Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen im Einklang mit dieser \
  Richtlinie oder zur Erfüllung von vom Unternehmer einzuhaltenden rechtlichen Anforderungen \
  verarbeitet werden und der Unternehmer diese Daten zu keinen anderen Zwecken verarbeitet."

def art3_2 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 2"
  "Diese Richtlinie gilt auch, wenn die digitalen Inhalte oder digitalen Dienstleistungen nach den \
  Spezifikationen des Verbrauchers entwickelt werden."

def art3_3 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 3"
  "Mit Ausnahme der Artikel 5 und 13 gilt diese Richtlinie auch für alle körperlichen Datenträger, \
  die ausschließlich als Träger digitaler Inhalte dienen."

def art3_4 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 4"
  "Diese Richtlinie gilt nicht für digitale Inhalte oder digitale Dienstleistungen, die im Sinne \
  von Artikel 2 Nummer 3 in Waren enthalten oder mit ihnen verbunden sind und gemäß einem diese \
  Waren betreffenden Kaufvertrag mit diesen Waren bereitgestellt werden, unabhängig davon, ob diese \
  digitalen Inhalte oder digitalen Dienstleistungen vom Verkäufer oder von einem Dritten \
  bereitgestellt werden. Bestehen Zweifel, ob die Bereitstellung in einer Ware enthaltener oder mit \
  ihr verbundener digitaler Inhalte oder in ihr enthaltener oder mit ihr verbundener digitaler \
  Dienstleistungen Bestandteil des Kaufvertrags ist, so wird vermutet, dass die digitalen Inhalte \
  oder digitalen Dienstleistungen vom Kaufvertrag umfasst sind."

def art3_5_a : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. a"
  "die Erbringung von Dienstleistungen, die keine digitalen Dienstleistungen sind, unabhängig davon, \
  ob der Unternehmer digitale Formen oder Mittel einsetzt, um das Ergebnis der Dienstleistung zu \
  generieren oder es dem Verbraucher zu liefern oder zu übermitteln;"

def art3_5_b : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. b"
  "elektronische Kommunikationsdienste im Sinne des Artikels 2 Nummer 4 der Richtlinie (EU) \
  2018/1972, ausgenommen nummernunabhängige interpersonelle Kommunikationsdienste im Sinne des \
  Artikels 2 Nummer 7 der genannten Richtlinie;"

def art3_5_c : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. c"
  "Gesundheitsdienstleistungen im Sinne des Artikels 3 Buchstabe a der Richtlinie 2011/24/EU;"

def art3_5_d : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. d"
  "elektronisch oder mit jeder anderen Technologie, die eine Kommunikation ermöglicht, und auf \
  individuellen Abruf eines Empfängers erbrachte Glücksspieldienstleistungen, also Dienstleistungen, \
  die bei Glücksspielen wie Lotterien, Kasinospielen, Pokerspielen und Wetten, einschließlich \
  Spielen, die eine gewisse Geschicklichkeit voraussetzen, einen geldwerten Einsatz erfordern;"

def art3_5_e : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. e"
  "Finanzdienstleistungen im Sinne des Artikels 2 Buchstabe b der Richtlinie 2002/65/EG;"

def art3_5_f : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. f"
  "Software, die der Unternehmer im Rahmen einer freien und quelloffenen Lizenz anbietet, sofern \
  der Verbraucher keinen Preis zahlt und die vom Verbraucher bereitgestellten personenbezogenen \
  Daten durch den Unternehmer ausschließlich zur Verbesserung der Sicherheit, der Kompatibilität \
  oder der Interoperabilität dieser speziellen Software verarbeitet werden;"

def art3_5_g : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. g"
  "die Bereitstellung digitaler Inhalte, wenn die digitalen Inhalte der Öffentlichkeit auf eine \
  andere Weise als durch Signalübermittlung als Teil einer Darbietung oder Veranstaltung, wie einer \
  digitalen Kinovorführung, zugänglich gemacht werden;"

def art3_5_h : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 5 Buchst. h"
  "digitale Inhalte, die gemäß der Richtlinie 2003/98/EG des Europäischen Parlaments und des Rates"

def art3_6_uabs1 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 6 UAbs. 1"
  "Unbeschadet des Absatzes 4 dieses Artikels gilt diese Richtlinie bei einem einzigen Vertrag \
  zwischen demselben Unternehmer und demselben Verbraucher, der in einem Paket neben der \
  Bereitstellung digitaler Inhalte oder Dienstleistungen Elemente der Bereitstellung anderer \
  Dienstleistungen oder Waren enthält, nur für die Elemente des Vertrags, die die digitalen Inhalte \
  bzw. Dienstleistungen betreffen."

def art3_6_uabs2 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 6 UAbs. 2"
  "Artikel 19 der vorliegenden Richtlinie gilt nicht, wenn ein Paket im Sinne der Richtlinie (EU) \
  2018/1972 Elemente eines Internetzugangsdienstes im Sinne des Artikels 2 Nummer 2 der Verordnung \
  (EU) 2015/2120"

def art3_6_uabs3 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 6 UAbs. 3"
  "Unbeschadet des Artikels 107 Absatz 2 der Richtlinie (EU) 2018/1972 werden die Auswirkungen, die \
  die Beendigung eines Elements eines Paketvertrags auf die übrigen Elemente des Paketvertrags \
  haben kann, vom nationalen Recht geregelt."

def art3_7 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 7"
  "Kollidiert eine Bestimmung dieser Richtlinie mit einer Bestimmung eines anderen Unionsrechtsakts, \
  der einen bestimmten Sektor oder Gegenstand regelt, so hat die Bestimmung dieses anderen \
  Unionsrechtsakts Vorrang vor dieser Richtlinie."

def art3_8 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 8"
  "Insbesondere lässt diese Richtlinie die Verordnung (EU) 2016/679 und die Richtlinie 2002/58/EG \
  unberührt. Im Fall von Widersprüchen zwischen Bestimmungen dieser Richtlinie und dem Unionsrecht \
  zum Schutz personenbezogener Daten ist letzteres maßgeblich."

def art3_10 : Zitat := zitat "02019L0770-20190522" "Art. 3 Abs. 10"
  "Diese Richtlinie lässt die Freiheit der Mitgliedstaaten zur Regelung von Aspekten des allgemeinen \
  Vertragsrechts, wie der Bestimmungen über das Zustandekommen, die Wirksamkeit, die Nichtigkeit \
  oder die Wirkungen eines Vertrags einschließlich der Folgen der Vertragsbeendigung, soweit diese \
  Aspekte nicht in dieser Richtlinie geregelt werden, oder zur Regelung des Rechts auf \
  Schadensersatz unberührt."

def art4 : Zitat := zitat "02019L0770-20190522" "Art. 4"
  "Sofern in dieser Richtlinie nichts anderes bestimmt ist, dürfen die Mitgliedstaaten in ihrem \
  nationalen Recht keine von den Bestimmungen dieser Richtlinie abweichenden Vorschriften \
  aufrechterhalten oder einführen; dies gilt auch für strengere oder weniger strenge Vorschriften \
  zur Gewährleistung eines anderen Verbraucherschutzniveaus."

def art5_1 : Zitat := zitat "02019L0770-20190522" "Art. 5 Abs. 1"
  "Der Unternehmer stellt die digitalen Inhalte oder digitalen Dienstleistungen dem Verbraucher \
  bereit. Sofern die Parteien nichts anderes vereinbart haben, stellt der Unternehmer die digitalen \
  Inhalte oder digitalen Dienstleistungen nach Vertragsschluss unverzüglich bereit."

def art5_2 : Zitat := zitat "02019L0770-20190522" "Art. 5 Abs. 2"
  "Der Unternehmer hat die Verpflichtung zur Bereitstellung erfüllt, sobald a) die digitalen \
  Inhalte oder jedes Mittel, die/das für den Zugang zu den digitalen Inhalten oder deren \
  Herunterladen geeignet ist, dem Verbraucher oder einer von ihm zu diesem Zweck bestimmten \
  körperlichen oder virtuellen Einrichtung zur Verfügung gestellt oder zugänglich gemacht worden \
  ist; b) die digitale Dienstleistung dem Verbraucher oder einer von ihm zu diesem Zweck bestimmten \
  körperlichen oder virtuellen Einrichtung zugänglich gemacht worden ist."

def art6 : Zitat := zitat "02019L0770-20190522" "Art. 6"
  "Der Unternehmer stellt dem Verbraucher digitale Inhalte oder digitale Dienstleistungen bereit, \
  die unbeschadet des Artikels 10 und soweit jeweils anwendbar, die Anforderungen der Artikel 7, 8 \
  und 9 erfüllen."

def art7 : Zitat := zitat "02019L0770-20190522" "Art. 7"
  "Die digitalen Inhalte oder digitalen Dienstleistungen sind vertragsgemäß, wenn sie, soweit \
  zutreffend, insbesondere a) hinsichtlich der Beschreibung, Quantität und Qualität, der \
  Funktionalität, der Kompatibilität, der Interoperabilität und sonstiger Merkmale den \
  Anforderungen entsprechen, die sich aus dem Vertrag ergeben; b) sich für einen bestimmten vom \
  Verbraucher angestrebten Zweck eignen, den der Verbraucher dem Unternehmer spätestens bei \
  Vertragsschluss zur Kenntnis gebracht hat und dem der Unternehmer zugestimmt hat; c) den \
  Anforderungen des Vertrags entsprechend mit sämtlichem Zubehör, sämtlichen Anleitungen — \
  einschließlich zur Installation — und Kundendienst bereitgestellt werden und d) wie im Vertrag \
  bestimmt aktualisiert werden."

def art8_1_a : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 1 Buchst. a"
  "sich für die Zwecke eignen, für die digitale Inhalte oder digitale Dienstleistungen derselben \
  Art in der Regel genutzt werden, soweit anwendbar unter Berücksichtigung des geltenden Unions- \
  und nationalen Rechts, technischer Normen oder, in Ermangelung solcher technischer Normen, \
  anwendbarer sektorspezifischer Verhaltenskodizes;"

def art8_1_b : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 1 Buchst. b"
  "der Quantität, den Eigenschaften und den Leistungsmerkmalen — darunter Funktionalität, \
  Kompatibilität, Zugänglichkeit, Kontinuität und Sicherheit — entsprechen, die bei digitalen \
  Inhalten oder digitalen Dienstleistungen derselben Art üblich sind und die der Verbraucher \
  aufgrund der Art der digitalen Inhalte oder digitalen Dienstleistungen und unter Berücksichtigung \
  öffentlicher Erklärungen, die von dem Unternehmer oder anderen Personen in vorhergehenden \
  Gliedern der Vertragskette oder in deren Namen insbesondere in der Werbung oder auf dem Etikett \
  abgegeben werden, vernünftigerweise erwarten kann, es sei denn, der Unternehmer weist nach, dass \
  i) der Unternehmer die betreffende öffentliche Erklärung nicht kannte und vernünftigerweise nicht \
  kennen konnte, ii) die öffentliche Erklärung bis zum Zeitpunkt des Vertragsschlusses in derselben \
  oder einer vergleichbaren Weise wie jener, in der sie abgegeben wurde, berichtigt worden ist, \
  oder iii) die Entscheidung, die digitalen Inhalte oder digitalen Dienstleistungen zu erwerben, \
  nicht durch die öffentliche Erklärung beeinflusst worden sein konnte;"

def art8_1_c : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 1 Buchst. c"
  "soweit zutreffend mit dem Zubehör und den Anleitungen, deren Erhalt der Verbraucher \
  vernünftigerweise erwarten kann, bereitgestellt werden und"

def art8_1_d : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 1 Buchst. d"
  "der durch den Unternehmer vor Vertragsschluss zur Verfügung gestellten Testversion oder \
  Voranzeige der digitalen Inhalte oder digitalen Dienstleistungen entsprechen."

def art8_2 : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 2"
  "Der Unternehmer stellt sicher, dass der Verbraucher über Aktualisierungen, einschließlich \
  Sicherheitsaktualisierungen, die für den Erhalt der Vertragsmäßigkeit der digitalen Inhalte und \
  digitalen Dienstleistungen erforderlich sind, informiert wird und dass diese ihm bereitgestellt \
  werden, und zwar während des Zeitraums, a) in dem die digitalen Inhalte oder digitalen \
  Dienstleistungen im Rahmen des Vertrags bereitzustellen sind, wenn der Vertrag eine fortlaufende \
  Bereitstellung über einen Zeitraum vorsieht, oder b) den der Verbraucher aufgrund der Art und des \
  Zwecks der digitalen Inhalte oder digitalen Dienstleistungen und unter Berücksichtigung der \
  Umstände und der Art des Vertrags vernünftigerweise erwarten kann, wenn der Vertrag eine \
  einmalige Bereitstellung oder eine Reihe einzelner Bereitstellungen vorsieht."

def art8_3 : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 3"
  "Installiert der Verbraucher Aktualisierungen, die ihm vom Unternehmer in Übereinstimmung mit \
  Absatz 2 bereitgestellt wurden, nicht innerhalb einer angemessenen Frist, so haftet der \
  Unternehmer nicht für eine etwaige Vertragswidrigkeit, die allein auf das Fehlen der \
  entsprechenden Aktualisierung zurückzuführen ist, sofern a) der Unternehmer den Verbraucher über \
  die Verfügbarkeit der Aktualisierung und darüber, welche Folgen es hat, wenn der Verbraucher \
  diese nicht installiert, informiert hat und b) die Tatsache, dass der Verbraucher die \
  Aktualisierung nicht oder unsachgemäß installiert hat, nicht auf eine vom Unternehmer \
  bereitgestellte mangelhafte Installationsanleitung zurückzuführen ist."

def art8_4 : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 4"
  "Sieht ein Vertrag die fortlaufende Bereitstellung digitaler Inhalte oder digitaler \
  Dienstleistungen über einen Zeitraum vor, so müssen die digitalen Inhalte oder digitalen \
  Dienstleistungen während des gesamten Zeitraums vertragsgemäß sein."

def art8_5 : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 5"
  "Es liegt keine Vertragswidrigkeit im Sinne der Absätze 1 oder 2 vor, wenn der Verbraucher zum \
  Zeitpunkt des Vertragsschlusses eigens darüber in Kenntnis gesetzt wurde, dass ein bestimmtes \
  Merkmal der digitalen Inhalte oder digitalen Dienstleistungen von den in den Absätzen 1 und 2 \
  vorgesehenen objektiven Anforderungen an die Vertragsmäßigkeit abweicht, und er bei \
  Vertragsschluss diese Abweichung ausdrücklich und gesondert akzeptiert hat."

def art8_6 : Zitat := zitat "02019L0770-20190522" "Art. 8 Abs. 6"
  "Sofern die Vertragsparteien nichts anderes vereinbart haben, müssen digitale Inhalte oder \
  digitale Dienstleistungen in der zum Zeitpunkt des Vertragsschlusses neuesten verfügbaren Version \
  bereitgestellt werden."

def art9 : Zitat := zitat "02019L0770-20190522" "Art. 9"
  "Jede durch die unsachgemäße Integration der digitalen Inhalte oder digitalen Dienstleistungen in \
  die digitale Umgebung des Verbrauchers verursachte Vertragswidrigkeit ist als Vertragswidrigkeit \
  der digitalen Inhalte oder digitalen Dienstleistungen anzusehen, wenn a) die digitalen Inhalte \
  oder digitalen Dienstleistungen vom Unternehmer oder unter seiner Verantwortung integriert wurden \
  oder b) die digitalen Inhalte oder digitalen Dienstleistungen vom Verbraucher zu integrieren \
  waren und die unsachgemäße Integration auf eine mangelhafte, vom Unternehmer bereitgestellte \
  Anleitung zurückzuführen ist."

def art10 : Zitat := zitat "02019L0770-20190522" "Art. 10"
  "Wenn eine Beschränkung, die sich aus der Verletzung von Rechten Dritter — insbesondere von \
  Rechten des geistigen Eigentums — ergibt, die Nutzung der digitalen Inhalte oder digitalen \
  Dienstleistungen im Sinne der Artikel 7 und 8 verhindert oder einschränkt, stellen die \
  Mitgliedstaaten sicher, dass der Verbraucher Anspruch auf die Abhilfen bei Vertragswidrigkeit \
  gemäß Artikel 14 hat, es sei denn, im nationalen Recht ist in solchen Fällen die Nichtigkeit oder \
  Aufhebung des Vertrags über die Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen \
  vorgesehen."

/-- Dokumentierter redaktioneller Textbefund in der deutschen Amtsblatt- und Konsolidierungsfassung:
    Art. 24 Abs. 2 lässt die Jahreszahl „2022“ aus („ab dem 1. Januar erfolgt“), die sich erst
    systematisch aus Art. 24 Abs. 1 UAbs. 2 („ab dem 1. Januar 2022“) erschließt. -/
def art24_2_textbefund : Zitat := zitat "02019L0770-20190522" "Art. 24 Abs. 2"
  "Die Bestimmungen dieser Richtlinie gelten für die Bereitstellung digitaler Inhalte oder \
  digitaler Dienstleistungen, die ab dem 1. Januar erfolgt mit Ausnahme der Artikel 19 und 20 \
  dieser Richtlinie, die nur auf Verträge Anwendung finden, die ab diesem Tag geschlossen werden."

def art25_werbung : Zitat := zitat "02019L0770-20190522" "Art. 25"
  "In dem Bericht ist unter anderem zu prüfen, ob es einer Harmonisierung der Vorschriften für \
  Verträge über die Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen, die nicht von \
  dieser Richtlinie erfasst sind, bedarf, einschließlich Verträge über die Bereitstellung gegen \
  Erbringung einer Gegenleistung in Form von Werbung."

def erwg17_dualUse : Zitat := zitat "32019L0770" "ErwG 17"
  "Jedoch sollte es den Mitgliedstaaten in dem Fall, dass der Vertrag teilweise für gewerbliche \
  und teilweise für nichtgewerbliche Zwecke geschlossen wird (Verträge mit doppeltem Zweck) und der \
  gewerbliche Zweck im Gesamtzusammenhang des Vertrags nicht überwiegend ist, nach wie vor \
  freistehen, festzulegen, ob und unter welchen Bedingungen diese Person auch als Verbraucher \
  betrachtet werden sollte."

def erwg25_metadaten_werbung : Zitat := zitat "32019L0770" "ErwG 25"
  "Diese Richtlinie sollte auch nicht in Fällen gelten, in denen der Unternehmer nur Metadaten wie \
  Informationen zum Gerät des Verbrauchers oder zum Browserverlauf erhebt, es sei denn, der \
  betreffende Sachverhalt gilt als Vertrag nach nationalem Recht. Ebenso wenig sollte sie in Fällen \
  gelten, in denen der Verbraucher ausschließlich zwecks Erlangung des Zugangs zu digitalen \
  Inhalten oder digitalen Dienstleistungen Werbung ausgesetzt ist, ohne mit dem Unternehmer einen \
  Vertrag abgeschlossen zu haben."

def erwg40_widerruf_einwilligung : Zitat := zitat "32019L0770" "ErwG 40"
  "Diese Richtlinie sollte nicht die Folgen für die von ihr erfassten Verträge regeln, die sich \
  ergeben, wenn der Verbraucher die Einwilligung zur Verarbeitung seiner personenbezogenen Daten \
  widerruft. Solche Folgen sollten weiterhin dem nationalen Recht unterliegen."

def erwg41_einrichtung : Zitat := zitat "32019L0770" "ErwG 41"
  "Es kann jedoch nicht davon ausgegangen werden, dass der Verbraucher die körperliche oder \
  virtuelle Einrichtung bestimmt hat, wenn sie vom Unternehmer kontrolliert wird oder mit dem \
  Unternehmer vertraglich verbunden ist oder wenn der Verbraucher diese körperliche oder virtuelle \
  Einrichtung für den Empfang der digitalen Inhalte oder digitalen Dienstleistungen ausgewählt hat, \
  diese Wahl aber vom Unternehmer als einzige angeboten wurde, um die digitalen Inhalte oder \
  digitalen Dienstleistungen zu empfangen oder Zugang zu ihnen zu erlangen."

def erwg47_updates_dauer : Zitat := zitat "32019L0770" "ErwG 47"
  "während bei anderen Arten digitaler Inhalte oder digitaler Dienstleistungen der Zeitraum, in \
  dem dem Verbraucher Aktualisierungen bereitgestellt werden sollten, dem Gewährleistungszeitraum \
  für Vertragswidrigkeit entsprechen könnte oder über diesen Zeitraum hinausgehen könnte, was \
  insbesondere bei Sicherheitsaktualisierungen der Fall sein könnte."

def erwg49_abweichung : Zitat := zitat "32019L0770" "ErwG 49"
  "Eine solche Abweichung sollte nur möglich sein, wenn der Verbraucher ausdrücklich davon \
  unterrichtet wurde und wenn er sie gesondert von anderen Erklärungen oder Vereinbarungen und \
  durch sein aktives und eindeutiges Verhalten akzeptiert hat."

/-! ## 1. Persönlicher Anwendungsbereich und Vollharmonisierung (Art. 2 Nr. 5–6, Art. 4, ErwG 17) -/

/-- Rechtsform einer Vertragspartei (Art. 2 Nr. 5 und 6). -/
inductive Rechtsform where
  | natuerlichePerson
  | juristischePersonPrivat
  | juristischePersonOeffentlich
deriving DecidableEq, Repr

/-- Handlungszweck einer natürlichen Person bei Vertragsschluss (Art. 2 Nr. 6 i. V. m. ErwG 17). -/
inductive Handlungszweck where
  | reinPrivat
  | gemischtGewerblichNichtUeberwiegend
  | gemischtGewerblichUeberwiegend
  | gemischtSchwerpunktUnklar
  | reinGewerblich
deriving DecidableEq, Repr

/-- Lesart bzw. nationale Ausübung des Spielraums aus ErwG 17 zu Verträgen mit doppeltem Zweck
    (Dual-Use): Anders als ErwG 17 der Verbraucherrechte-RL 2011/83/EU überlässt ErwG 17 der
    RL (EU) 2019/770 den Mitgliedstaaten, ob nicht überwiegend gewerbliche Dual-Use-Verträge als
    Verbraucherverträge gelten. -/
inductive LesartDualUse where
  /-- Mitgliedstaat erstreckt Verbraucherbegriff auf nicht überwiegend gewerbliche Dual-Use-Verträge. -/
  | nationalVerbraucherEinbezogen
  /-- Mitgliedstaat schließt gemischte Zwecke nach dem engen Wortlaut des Art. 2 Nr. 6 aus. -/
  | nationalEngNurReinPrivat
  /-- Nationale Umsetzung nicht spezifiziert → ehrlich `.offen`. -/
  | nationalOffen
deriving DecidableEq, Repr

/-- Art. 2 Nr. 6 i. V. m. ErwG 17: Ist die Partei Verbraucher im Sinne der Richtlinie? -/
def istVerbraucher (l : LesartDualUse) (rf : Rechtsform) (zweck : Handlungszweck) : Ergebnis :=
  match rf with
  | .juristischePersonPrivat | .juristischePersonOeffentlich => .nein
  | .natuerlichePerson =>
    match zweck with
    | .reinPrivat => .ja
    | .gemischtGewerblichNichtUeberwiegend =>
      match l with
      | .nationalVerbraucherEinbezogen => .ja
      | .nationalEngNurReinPrivat => .nein
      | .nationalOffen => .offen
    | .gemischtGewerblichUeberwiegend | .reinGewerblich => .nein
    | .gemischtSchwerpunktUnklar => .offen

/-- Art. 2 Nr. 5: Ist die Partei Unternehmer (unabhängig von privater oder öffentlicher Rechtsform)? -/
def istUnternehmer (_rf : Rechtsform) (innerhalbGewerblicherTaetigkeit : Option Bool) : Ergebnis :=
  match innerhalbGewerblicherTaetigkeit with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Art. 4: Grad der Vollharmonisierung — darf ein Mitgliedstaat abweichende strengere oder
    weniger strenge Vorschriften einführen oder aufrechterhalten? -/
def abweichendeNationaleVorschriftZulaessig (ausdruecklicheOeffnungsklauselInRL : Bool) : Bool :=
  ausdruecklicheOeffnungsklauselInRL

/-! ## 2. Gegenleistung, Bereitstellungsart und Sachbereich (Art. 2 Nr. 1–3, 7–8; Art. 3) -/

/-- Zweck der Verarbeitung vom Verbraucher bereitgestellter personenbezogener Daten
    (Art. 3 Abs. 1 UAbs. 2 und Art. 3 Abs. 5 Buchst. f). -/
inductive Datenverarbeitungszweck where
  /-- Art. 3 Abs. 1 UAbs. 2 Ausnahme 1: ausschließlich zur Bereitstellung der digitalen Inhalte
      oder Dienstleistungen im Einklang mit der Richtlinie. -/
  | ausschliesslichBereitstellung
  /-- Art. 3 Abs. 1 UAbs. 2 Ausnahme 2: ausschließlich zur Erfüllung rechtlicher Anforderungen des
      Unternehmers. -/
  | ausschliesslichRechtlicheAnforderung
  /-- Kombination aus Bereitstellung und rechtlicher Anforderung (beide in Art. 3 Abs. 1 UAbs. 2
      genannt, keine sonstigen Zwecke). -/
  | bereitstellungUndRechtlicheAnforderung
  /-- Art. 3 Abs. 5 Buchst. f (FOSS): ausschließlich zur Verbesserung der Sicherheit,
      Kompatibilität oder Interoperabilität dieser speziellen Software. -/
  | ausschliesslichFossSicherheitKompatibilitaetInteroperabilitaet
  /-- Kombination aus Bereitstellung/Gesetzeserfüllung UND FOSS-Sicherheits-, Kompatibilitäts-
      oder Interoperabilitätsverbesserung (Trennfall zwischen `wortlautGetrennt` und
      `systematischKombiniert`). -/
  | bereitstellungUndFossVerbesserung
  /-- Verarbeitung auch zu sonstigen Zwecken (z. B. Werbung, Profiling, Datenmonetarisierung). -/
  | auchSonstigeZwecke
deriving DecidableEq, Repr

/-- Gegenleistung des Verbrauchers nach Art. 2 Nr. 7 und Art. 3 Abs. 1 UAbs. 1 und 2
    einschließlich hybrider Preis-Daten-Modelle (ErwG 67) sowie reiner Werbe- oder Metadatenmodelle
    (ErwG 25, Art. 25). -/
inductive Gegenleistung where
  /-- Art. 2 Nr. 7 Alt. 1, Art. 3 Abs. 1 UAbs. 1: Geldpreis (in Cent). -/
  | geldpreis (betragCent : Nat)
  /-- Art. 2 Nr. 7 Alt. 2, Art. 3 Abs. 1 UAbs. 1: digitale Darstellung eines Werts (z. B.
      E-Gutschein, E-Coupon, anerkannte virtuelle Währung). -/
  | digitaleWertdarstellung (wertEinheiten : Nat)
  /-- Art. 3 Abs. 1 UAbs. 2: reine Bereitstellung personenbezogener Daten ohne Preis. -/
  | personenbezogeneDaten (zweck : Datenverarbeitungszweck)
  /-- ErwG 67: Kombination aus Preis (Geld oder digitale Wertdarstellung) UND Bereitstellung
      personenbezogener Daten (z. B. günstiges Basis-Abo mit zusätzlichem Tracking/Profiling). -/
  | hybridPreisUndDaten (betragCent : Nat) (zweck : Datenverarbeitungszweck)
  /-- ErwG 25 / Art. 25: bloße Erhebung passiver Metadaten oder reine Werbeeinblendung ohne
      Vertragspflicht zur Datenbereitstellung. -/
  | reineWerbungOderMetadaten
  /-- Keine Gegenleistung (weder Preis noch personenbezogene Daten). -/
  | keine
deriving DecidableEq, Repr

/-- Liegt eine Bereitstellung „gegen Zahlung eines Preises“ im Sinne von Art. 2 Nr. 7, Art. 3
    Abs. 1 UAbs. 1 und Art. 14 Abs. 4–6 vor (Geld, digitale Wertdarstellung oder Hybridmodell)? -/
def gegenZahlungEinesPreises : Gegenleistung → Bool
  | .geldpreis c => c > 0
  | .digitaleWertdarstellung w => w > 0
  | .hybridPreisUndDaten c _ => c > 0
  | .personenbezogeneDaten _ => false
  | .reineWerbungOderMetadaten => false
  | .keine => false

/-- Stellt der Verbraucher ausschließlich personenbezogene Daten (ohne Preis) zu nicht privilegierten
    Zwecken bereit (Art. 3 Abs. 1 UAbs. 2)? -/
def reineDatenGegenleistungErfasst : Gegenleistung → Bool
  | .personenbezogeneDaten .ausschliesslichBereitstellung => false
  | .personenbezogeneDaten .ausschliesslichRechtlicheAnforderung => false
  | .personenbezogeneDaten .bereitstellungUndRechtlicheAnforderung => false
  | .personenbezogeneDaten .ausschliesslichFossSicherheitKompatibilitaetInteroperabilitaet => true
  | .personenbezogeneDaten .bereitstellungUndFossVerbesserung => true
  | .personenbezogeneDaten .auchSonstigeZwecke => true
  | _ => false

/-- Lesarten zur Einordnung reiner Werbeeinblendungen oder passiver Metadatenerhebung
    (Art. 3 Abs. 1 UAbs. 2 vs. ErwG 25 und Art. 25):
    * `unionsrechtlichAusgenommen`: Nach ErwG 25 und Art. 25 ohne Vertragspflicht nicht von der RL
      erfasst (`.nein`).
    * `nationalerVertragOderErstreckungOffen`: Hängt nach ErwG 25 Satz 2–4 davon ab, ob nationales
      Recht den Sachverhalt als Vertrag qualifiziert oder die RL ausdehnt (`.offen`). -/
inductive LesartMetadatenWerbung where
  | unionsrechtlichAusgenommen
  | nationalerVertragOderErstreckungOffen
deriving DecidableEq, Repr

/-- Lesarten zur FOSS-Ausnahme in Art. 3 Abs. 5 Buchst. f im Zusammenspiel mit Art. 3 Abs. 1
    UAbs. 2, wenn unentgeltliche freie und quelloffene Software personenbezogene Daten sowohl zur
    Bereitstellung/Gesetzeserfüllung (Art. 3 Abs. 1 UAbs. 2) als auch zur Verbesserung der
    Sicherheit, Kompatibilität oder Interoperabilität (Art. 3 Abs. 5 Buchst. f) verarbeitet:
    * `wortlautGetrennt`: Prüft beide „ausschließlich“-Klauseln isoliert; die Kombination fällt
      unter keine der beiden Einzelausnahmen (`.ja`, RL anwendbar).
    * `systematischKombiniert`: Versteht Art. 3 Abs. 5 Buchst. f als Erweiterung der privilegierten
      Zwecke des Art. 3 Abs. 1 UAbs. 2 für unentgeltliche FOSS (`.nein`, RL ausgenommen). -/
inductive LesartFossDatenKombination where
  | wortlautGetrennt
  | systematischKombiniert
deriving DecidableEq, Repr

/-- Art der Bereitstellung nach Art. 8 Abs. 2, Art. 11 Abs. 2–3 und Art. 12 Abs. 2–3. -/
inductive Bereitstellungsart where
  /-- Einmalige Bereitstellung (z. B. Download eines E-Books oder einer Kauflizenz-Software). -/
  | einmalig
  /-- Reihe einzelner Bereitstellungen (z. B. wöchentliche Einzel-Downloads; Art. 8 Abs. 2 Buchst. b,
      Art. 11 Abs. 2). -/
  | reiheEinzelner
  /-- Fortlaufende Bereitstellung über einen bestimmten (`some monate`) oder unbestimmten (`none`)
      Zeitraum (z. B. Cloud-Speicher, SaaS, Streaming, Social Media; Art. 8 Abs. 2 Buchst. a,
      Art. 11 Abs. 3). -/
  | fortlaufend (laufzeitMonate : Option Nat)
deriving DecidableEq, Repr

/-- Handelt es sich um eine fortlaufende Bereitstellung über einen Zeitraum? -/
def istFortlaufend : Bereitstellungsart → Bool
  | .fortlaufend _ => true
  | .einmalig | .reiheEinzelner => false

/-- Art des Leistungsgegenstands und des Datenträgers (Art. 2 Nr. 1–3, Art. 3 Abs. 2–4). -/
inductive Leistungsgegenstand where
  /-- Nicht-körperliche digitale Inhalte (Art. 2 Nr. 1). -/
  | digitaleInhalte
  /-- Digitale Dienstleistungen (Art. 2 Nr. 2 Buchst. a oder b). -/
  | digitaleDienstleistung
  /-- Körperlicher Datenträger, der ausschließlich als Träger digitaler Inhalte dient
      (Art. 3 Abs. 3 — ohne Art. 5 und Art. 13!). -/
  | koerperlicherDatentraegerAusschliesslich
  /-- In einer Ware enthaltene oder mit ihr verbundene digitale Inhalte/Dienstleistungen, ohne die
      die Ware ihre Funktionen nicht erfüllen könnte (Art. 2 Nr. 3, Art. 3 Abs. 4).
      `bestandteilKaufvertrag`: `some true` (Bestandteil), `some false` (getrennter Vertrag),
      `none` (Zweifel → gesetzliche Vermutung des Art. 3 Abs. 4 Satz 2 zugunsten des Kaufvertrags!). -/
  | wareMitDigitalenElementen (bestandteilKaufvertrag : Option Bool)
deriving DecidableEq, Repr

/-- Alle acht Bereichsausnahmen des Art. 3 Abs. 5 Buchst. a bis h (einschließlich der Rückausnahme
    für nummernunabhängige interpersonelle Kommunikationsdienste / OTT in Buchst. b). -/
inductive Sachbereich where
  /-- Allgemeiner Anwendungsbereich (keine Bereichsausnahme nach Art. 3 Abs. 5). -/
  | allgemein
  /-- Art. 3 Abs. 5 Buchst. a: nicht-digitale Dienstleistung (auch mit digitalen Mitteln erzeugt
      oder übermittelt). -/
  | nichtDigitaleDienstleistung
  /-- Art. 3 Abs. 5 Buchst. b: elektronischer Kommunikationsdienst nach Art. 2 Nr. 4 EECC
      (ausgenommen OTT). -/
  | telekomElektronischerKommunikationsdienst
  /-- Art. 3 Abs. 5 Buchst. b Rückausnahme: nummernunabhängiger interpersoneller
      Kommunikationsdienst (OTT, z. B. Webmail/Messenger) nach Art. 2 Nr. 7 EECC → ERFASST! -/
  | ottNummernunabhaengigerKommunikationsdienst
  /-- Art. 3 Abs. 5 Buchst. c: Gesundheitsdienstleistung nach Art. 3 Buchst. a RL 2011/24/EU. -/
  | gesundheitsdienstleistung
  /-- Art. 3 Abs. 5 Buchst. d: Online-Glücksspieldienstleistung mit geldwertem Einsatz. -/
  | gluecksspielMitGeldwertemEinsatz
  /-- Art. 3 Abs. 5 Buchst. e: Finanzdienstleistung i. S. v. Art. 2 Buchst. b RL 2002/65/EG. -/
  | finanzdienstleistung
  /-- Art. 3 Abs. 5 Buchst. f: freie und quelloffene Software (FOSS). -/
  | freieUndQuelloffeneSoftware
  /-- Art. 3 Abs. 5 Buchst. g: öffentliche Darbietung/Veranstaltung ohne Signalübermittlung
      (z. B. digitale Kinovorführung; Signalübermittlung wie Digital-TV bleibt `.allgemein`). -/
  | oeffentlicheDarbietungOhneSignaluebermittlung
  /-- Art. 3 Abs. 5 Buchst. h: digitale Inhalte öffentlicher Stellen gemäß RL 2003/98/EG. -/
  | oeffentlicheStellenPSI
deriving DecidableEq, Repr

/-- Paket- oder Bündelvertragskonstellation nach Art. 3 Abs. 6. -/
inductive PaketTyp where
  /-- Kein Paketvertrag (reiner Vertrag über digitale Inhalte/Dienstleistungen). -/
  | keinPaket
  /-- Paketvertrag mit anderen Waren oder Dienstleistungen (Art. 3 Abs. 6 UAbs. 1: RL gilt nur für
      die digitalen Elemente). -/
  | paketAllgemein
  /-- EECC-Paketvertrag nach Art. 3 Abs. 6 UAbs. 2, der Elemente eines Internetzugangsdienstes
      oder nummerngebundener interpersoneller Kommunikationsdienste enthält (Art. 19 gilt NICHT!). -/
  | paketMitEeecInternetzugangOderNummerngebunden
deriving DecidableEq, Repr

/-- Kontext für die Prüfung des sachlichen Anwendungsbereichs nach Art. 3 Abs. 1–7. -/
structure GeltungsKontext where
  gegenstand : Leistungsgegenstand
  bereich : Sachbereich
  gegenleistung : Gegenleistung
  paket : PaketTyp
  /-- Art. 3 Abs. 2: nach Spezifikationen des Verbrauchers entwickelt (berührt Anwendbarkeit
      positiv — kein Ausschlussgrund). -/
  nachVerbraucherSpezifikation : Bool := false
  /-- Art. 3 Abs. 7: Kollidiert eine konkrete Bestimmung dieser Richtlinie mit einer Bestimmung
      eines anderen sektorspezifischen Unionsrechtsakts? Bewusst ohne Default-Wert, damit die
      Kollisionsprüfung nicht stillschweigend übergangen wird. -/
  vorrangigerSektorUnionsrechtsaktKollidiert : Bool
deriving DecidableEq, Repr

/-- Basis-Anwendungsbereich der Richtlinie (EU) 2019/770 nach Art. 3 Abs. 1–6 (sofern die
    Richtlinie dem Grunde nach eröffnet ist). -/
inductive BasisGeltungsUmfang where
  /-- Voller Geltungsbereich der Richtlinie (Art. 5–22). -/
  | voll
  /-- Körperlicher Datenträger nach Art. 3 Abs. 3: Richtlinie gilt mit Ausnahme von Art. 5 und
      Art. 13 (dort gilt Art. 18 VRRL 2011/83/EU). -/
  | ohneArt5Und13KoerperlicherDatentraeger
  /-- EECC-Paketvertrag nach Art. 3 Abs. 6 UAbs. 2: Richtlinie gilt für die digitalen Elemente mit
      Ausnahme von Art. 19 (Änderungsregime richtet sich nach EECC). -/
  | ohneArt19EeecPaket
  /-- Kombination aus körperlichem Datenträger (Art. 3 Abs. 3) und EECC-Paket (Art. 3 Abs. 6
      UAbs. 2): weder Art. 5/13 noch Art. 19 anwendbar. -/
  | ohneArt5Und13Und19
deriving DecidableEq, Repr

/-- Geltungsmodus der Richtlinie (EU) 2019/770 für die digitalen Elemente eines B2C-Vertrags. -/
inductive GeltungsModus where
  /-- Voller Geltungsbereich der Richtlinie (Art. 5–22). -/
  | voll
  /-- Körperlicher Datenträger nach Art. 3 Abs. 3: Richtlinie gilt mit Ausnahme von Art. 5 und
      Art. 13 (dort gilt Art. 18 VRRL 2011/83/EU). -/
  | ohneArt5Und13KoerperlicherDatentraeger
  /-- EECC-Paketvertrag nach Art. 3 Abs. 6 UAbs. 2: Richtlinie gilt für die digitalen Elemente mit
      Ausnahme von Art. 19 (Änderungsregime richtet sich nach EECC). -/
  | ohneArt19EeecPaket
  /-- Kombination aus körperlichem Datenträger (Art. 3 Abs. 3) und EECC-Paket (Art. 3 Abs. 6
      UAbs. 2): weder Art. 5/13 noch Art. 19 anwendbar. -/
  | ohneArt5Und13Und19
  /-- Art. 3 Abs. 7: Eine konkrete Bestimmung der Richtlinie kollidiert mit einer Bestimmung eines
      sektorspezifischen Unionsrechtsakts. Verdrängt wird **nur** diese konkret kollidierende
      Bestimmung; die übrigen Bestimmungen der Richtlinie bleiben nach Maßgabe von `basis`
      anwendbar (kein Gesamtausschluss der Richtlinie!). -/
  | mitSektorVorrangFuerKollidierendeBestimmung (basis : BasisGeltungsUmfang)
  /-- Vom Anwendungsbereich der Richtlinie ausgenommen. -/
  | ausgeschlossen
  /-- Anwendungsbereich hängt von nationalem Vertragsrecht / nationaler Ausdehnung ab (ErwG 25). -/
  | offenNationalesRecht
deriving DecidableEq, Repr

/-- Ist die Richtlinie (EU) 2019/770 dem Grunde nach anwendbar (einschließlich Teilverdrängung
    einzelner kollidierender Bestimmungen nach Art. 3 Abs. 7)? -/
def istRichtlinieGrundsaetzlichAnwendbar : GeltungsModus → Bool
  | .voll
  | .ohneArt5Und13KoerperlicherDatentraeger
  | .ohneArt19EeecPaket
  | .ohneArt5Und13Und19
  | .mitSektorVorrangFuerKollidierendeBestimmung _ => true
  | .ausgeschlossen | .offenNationalesRecht => false

/-- Prüft isoliert die Gegenleistungsvoraussetzung nach Art. 3 Abs. 1 UAbs. 1 und 2
    (einschließlich ErwG 25 für reine Werbung/Metadaten). -/
def gegenleistungErfasst (lm : LesartMetadatenWerbung) (g : Gegenleistung) : Ergebnis :=
  match g with
  | .geldpreis c => if c > 0 then .ja else .nein
  | .digitaleWertdarstellung w => if w > 0 then .ja else .nein
  | .hybridPreisUndDaten c z =>
    if c > 0 then .ja
    else
      match z with
      | .ausschliesslichBereitstellung | .ausschliesslichRechtlicheAnforderung
      | .bereitstellungUndRechtlicheAnforderung => .nein
      | _ => .ja
  | .personenbezogeneDaten z =>
    match z with
    | .ausschliesslichBereitstellung | .ausschliesslichRechtlicheAnforderung
    | .bereitstellungUndRechtlicheAnforderung => .nein
    | _ => .ja
  | .reineWerbungOderMetadaten =>
    match lm with
    | .unionsrechtlichAusgenommen => .nein
    | .nationalerVertragOderErstreckungOffen => .offen
  | .keine => .nein

/-- Prüft die FOSS-Bereichsausnahme nach Art. 3 Abs. 5 Buchst. f im Zusammenspiel mit Art. 3 Abs. 1
    UAbs. 2: Liefert `true`, wenn die FOSS-Software vom Anwendungsbereich **ausgeschlossen** ist. -/
def fossAusgenommen (lf : LesartFossDatenKombination) (g : Gegenleistung) : Bool :=
  if gegenZahlungEinesPreises g then
    false
  else
    match g with
    | .personenbezogeneDaten .ausschliesslichFossSicherheitKompatibilitaetInteroperabilitaet => true
    | .personenbezogeneDaten .bereitstellungUndFossVerbesserung =>
      match lf with
      | .wortlautGetrennt => false
      | .systematischKombiniert => true
    | .personenbezogeneDaten .ausschliesslichBereitstellung
    | .personenbezogeneDaten .ausschliesslichRechtlicheAnforderung
    | .personenbezogeneDaten .bereitstellungUndRechtlicheAnforderung => true
    | .keine => true
    | _ => false

/-- Prüft isoliert die Bereichsausnahmen nach Art. 3 Abs. 5 Buchst. a–h (einschließlich
    OTT-Rückausnahme und FOSS-Regelung). -/
def sachbereichAusgeschlossen (lf : LesartFossDatenKombination) (b : Sachbereich)
    (g : Gegenleistung) : Bool :=
  match b with
  | .allgemein | .ottNummernunabhaengigerKommunikationsdienst => false
  | .freieUndQuelloffeneSoftware => fossAusgenommen lf g
  | .nichtDigitaleDienstleistung | .telekomElektronischerKommunikationsdienst
  | .gesundheitsdienstleistung | .gluecksspielMitGeldwertemEinsatz
  | .finanzdienstleistung | .oeffentlicheDarbietungOhneSignaluebermittlung
  | .oeffentlicheStellenPSI => true

/-- Ermittelt den Geltungsmodus der Richtlinie (EU) 2019/770 nach Art. 3 Abs. 1–7 für die
    digitalen Elemente eines B2C-Vertrags.
    Hinweis zu Art. 3 Abs. 7: Eine Kollision mit einer Bestimmung eines sektorspezifischen
    Unionsrechtsakts schließt **nicht** die gesamte Richtlinie aus, sondern verdrängt nur die
    konkret kollidierende Bestimmung (`.mitSektorVorrangFuerKollidierendeBestimmung basis`), während
    die übrigen Bestimmungen der Richtlinie nach Maßgabe des Basis-Anwendungsbereichs anwendbar
    bleiben. -/
def geltungsModus (lm : LesartMetadatenWerbung) (lf : LesartFossDatenKombination)
    (k : GeltungsKontext) : GeltungsModus :=
  -- Art. 3 Abs. 4: Waren mit digitalen Elementen (inkl. Zweifelsvermutung in Satz 2!)
  match k.gegenstand with
  | .wareMitDigitalenElementen (some true) | .wareMitDigitalenElementen none =>
    .ausgeschlossen
  | _ =>
    -- Art. 3 Abs. 5 Buchst. a bis h
    if sachbereichAusgeschlossen lf k.bereich k.gegenleistung then
      .ausgeschlossen
    else
      match gegenleistungErfasst lm k.gegenleistung with
      | .nein => .ausgeschlossen
      | .offen => .offenNationalesRecht
      | .ja =>
        let basis : BasisGeltungsUmfang :=
          match k.gegenstand, k.paket with
          | .koerperlicherDatentraegerAusschliesslich, .paketMitEeecInternetzugangOderNummerngebunden =>
            .ohneArt5Und13Und19
          | .koerperlicherDatentraegerAusschliesslich, _ =>
            .ohneArt5Und13KoerperlicherDatentraeger
          | _, .paketMitEeecInternetzugangOderNummerngebunden =>
            .ohneArt19EeecPaket
          | _, _ => .voll
        if k.vorrangigerSektorUnionsrechtsaktKollidiert then
          .mitSektorVorrangFuerKollidierendeBestimmung basis
        else
          match basis with
          | .voll => .voll
          | .ohneArt5Und13KoerperlicherDatentraeger => .ohneArt5Und13KoerperlicherDatentraeger
          | .ohneArt19EeecPaket => .ohneArt19EeecPaket
          | .ohneArt5Und13Und19 => .ohneArt5Und13Und19

/-- Art. 3 Abs. 7: Normvorrang bei Kollision einer *konkreten* Bestimmung der RL (EU) 2019/770 mit
    einer Bestimmung eines anderen sektorspezifischen Unionsrechtsakts. -/
inductive SektorNormVorrangArt3Abs7 where
  /-- Nur die konkret kollidierende Richtlinienbestimmung wird verdrängt; die übrigen Bestimmungen
      der RL (EU) 2019/770 bleiben anwendbar. -/
  | sektorBestimmungVorrangigUebrigeRLBleibtAnwendbar
  /-- Für diese konkrete Bestimmung besteht keine Kollision → Richtlinienbestimmung anwendbar. -/
  | digitaleInhalteRLBestimmungAnwendbar
deriving DecidableEq, Repr

/-- Art. 3 Abs. 7: Entscheidet für eine einzelne Bestimmung der RL (EU) 2019/770, ob sie durch eine
    kollidierende Bestimmung eines anderen sektorspezifischen Unionsrechtsakts verdrängt wird. -/
def normVorrangArt3Abs7 (konkreteBestimmungKollidiert : Bool) : SektorNormVorrangArt3Abs7 :=
  if konkreteBestimmungKollidiert then
    .sektorBestimmungVorrangigUebrigeRLBleibtAnwendbar
  else
    .digitaleInhalteRLBestimmungAnwendbar

/-- Art. 3 Abs. 6 UAbs. 3: Auswirkung der Beendigung eines digitalen Paketelements auf die übrigen
    Elemente eines Paketvertrags richtet sich (unbeschadet Art. 107 Abs. 2 EECC) nach nationalem
    Recht → außerhalb eines EECC-Sonderregimes unionsrechtlich `.offen`. -/
def paketBeendigungAuswirkungAufUebrigeElemente (p : PaketTyp) : Ergebnis :=
  match p with
  | .keinPaket => .nein
  | .paketAllgemein | .paketMitEeecInternetzugangOderNummerngebunden => .offen

/-- Art. 3 Abs. 8: Vorrang des Unionsrechts zum Schutz personenbezogener Daten (insb. DSGVO und
    RL 2002/58/EG) bei Widersprüchen mit dieser Richtlinie. -/
inductive NormVorrang where
  | datenschutzrechtVorrangig
  | digitaleInhalteRLAnwendbar
deriving DecidableEq, Repr

/-- Art. 3 Abs. 8 Satz 3: Kollidiert eine Bestimmung der RL (EU) 2019/770 mit der DSGVO oder der
    RL 2002/58/EG, ist stets das Datenschutzrecht maßgeblich. -/
def normVorrangArt3Abs8 (widerspruchMitDsgvoOderEPrivacy : Bool) : NormVorrang :=
  if widerspruchMitDsgvoOderEPrivacy then
    .datenschutzrechtVorrangig
  else
    .digitaleInhalteRLAnwendbar

/-- Art. 3 Abs. 8 i. V. m. ErwG 40: Die Vertragsfolgen eines Widerrufs der datenschutzrechtlichen
    Einwilligung (Art. 7 Abs. 3 DSGVO) sind nicht durch diese Richtlinie harmonisiert, sondern
    richten sich nach nationalem Recht (`.offen`). -/
def vertragsfolgenDsgvoEinwilligungswiderruf : Ergebnis := .offen

/-! ## 3. Bereitstellungspflicht (Art. 5 i. V. m. Art. 3 Abs. 3 und ErwG 41) -/

/-- Gilt Art. 5 (und Art. 13) für den vorliegenden Geltungsmodus?
    Nach Art. 3 Abs. 3 gelten Art. 5 und Art. 13 NICHT für körperliche Datenträger, die
    ausschließlich als Träger digitaler Inhalte dienen. Bei einer punktuellen Kollision mit
    sektoralem Unionsrecht (Art. 3 Abs. 7) bleiben nicht kollidierende Bestimmungen — hier Art. 5
    und Art. 13 nach Maßgabe des Basis-Anwendungsbereichs — anwendbar. -/
def art5Und13Anwendbar : GeltungsModus → Bool
  | .voll | .ohneArt19EeecPaket
  | .mitSektorVorrangFuerKollidierendeBestimmung .voll
  | .mitSektorVorrangFuerKollidierendeBestimmung .ohneArt19EeecPaket => true
  | .ohneArt5Und13KoerperlicherDatentraeger | .ohneArt5Und13Und19
  | .mitSektorVorrangFuerKollidierendeBestimmung .ohneArt5Und13KoerperlicherDatentraeger
  | .mitSektorVorrangFuerKollidierendeBestimmung .ohneArt5Und13Und19
  | .ausgeschlossen | .offenNationalesRecht => false

/-- Empfänger bzw. Empfangseinrichtung für die Bereitstellung nach Art. 5 Abs. 2 i. V. m. ErwG 41. -/
inductive BereitstellungsEmpfaenger where
  /-- Direkt an den Verbraucher zur Verfügung gestellt oder zugänglich gemacht. -/
  | verbraucherDirekt
  /-- Vom Verbraucher frei bestimmte körperliche oder virtuelle Einrichtung (unabhängiger Dritter,
      nicht vom Unternehmer kontrolliert oder vertraglich mit ihm verbunden und nicht als einzige
      Option vorgegeben). -/
  | vomVerbraucherBestimmteEinrichtung
  /-- Einrichtung, die vom Unternehmer kontrolliert wird, vertraglich mit ihm verbunden ist oder
      vom Unternehmer als einzige Empfangsoption angeboten wurde (ErwG 41: zählt NICHT als vom
      Verbraucher bestimmt!). -/
  | unternehmerKontrollierteOderEinzigeOption
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Erfüllung der Bereitstellungspflicht nach Art. 5 Abs. 1–2. -/
structure BereitstellungsPruefung where
  modus : GeltungsModus
  /-- Wurden die digitalen Inhalte / das Zugangs- bzw. Downloadmittel (Abs. 2 Buchst. a) oder die
      digitale Dienstleistung (Abs. 2 Buchst. b) tatsächlich zugänglich bzw. verfügbar gemacht? -/
  zugaenglichGemacht : Bool
  empfaenger : BereitstellungsEmpfaenger
  /-- Bei unternehmerkontrollierter/einziger Einrichtung (ErwG 41): Konnte der Verbraucher selbst
      tatsächlich empfangen bzw. zugreifen? -/
  verbraucherKannTatsaechlichZugreifen : Bool
  /-- Haben die Parteien einen abweichenden Bereitstellungszeitpunkt vereinbart (Art. 5 Abs. 1
      Satz 2)? -/
  abweichenderZeitpunktVereinbart : Bool
  /-- Wurde der vereinbarte Zeitpunkt eingehalten (nur relevant bei Vereinbarung)? -/
  vereinbarterZeitpunktEingehalten : Bool
  /-- Erfolgte die Bereitstellung unverzüglich nach Vertragsschluss (`none` bei unklarer
      Unverzüglichkeit → `.offen`)? -/
  unverzueglichErfolgt : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1–2 i. V. m. ErwG 41: Hat der Unternehmer seine Bereitstellungspflicht nach Art. 5
    erfüllt? -/
def bereitstellungErfuelltArt5 (p : BereitstellungsPruefung) : Ergebnis :=
  if !art5Und13Anwendbar p.modus then
    .offen
  else if !p.zugaenglichGemacht then
    .nein
  else
    let empfaengerGenuegt :=
      match p.empfaenger with
      | .verbraucherDirekt | .vomVerbraucherBestimmteEinrichtung => true
      | .unternehmerKontrollierteOderEinzigeOption => p.verbraucherKannTatsaechlichZugreifen
    if !empfaengerGenuegt then
      .nein
    else if p.abweichenderZeitpunktVereinbart then
      if p.vereinbarterZeitpunktEingehalten then .ja else .nein
    else
      match p.unverzueglichErfolgt with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-! ## 4. Vertragsmäßigkeit, Aktualisierungspflicht, Integration und Rechte Dritter (Art. 6–10) -/

/-- Prüfpunkte der subjektiven Anforderungen an die Vertragsmäßigkeit nach Art. 7 Buchst. a–d. -/
structure SubjektiveAnforderungen where
  /-- Art. 7 Buchst. a: Beschreibung, Quantität, Qualität, Funktionalität, Kompatibilität,
      Interoperabilität und sonstige vertragliche Merkmale. -/
  vertraglicheMerkmaleErfuellt : Option Bool
  /-- Art. 7 Buchst. b: Eignung für einen vom Verbraucher spätestens bei Vertragsschluss
      mitgeteilten und vom Unternehmer akzeptierten bestimmten Zweck (`some true` auch, wenn kein
      besonderer Zweck vereinbart wurde). -/
  besondererZweckErfuellt : Option Bool
  /-- Art. 7 Buchst. c: Vertraglich geschuldetes Zubehör, Anleitungen (inkl. Installation) und
      Kundendienst. -/
  zubehoerAnleitungenKundendienstErfuellt : Option Bool
  /-- Art. 7 Buchst. d: Vertraglich vereinbarte Aktualisierungen. -/
  vertraglicheAktualisierungenErfuellt : Option Bool
deriving DecidableEq, Repr

/-- Prüft die subjektiven Anforderungen des Art. 7 (alle vier Buchstaben kumulativ). -/
def subjektivVertragsgemaess (s : SubjektiveAnforderungen) : Ergebnis :=
  match s.vertraglicheMerkmaleErfuellt, s.besondererZweckErfuellt,
      s.zubehoerAnleitungenKundendienstErfuellt, s.vertraglicheAktualisierungenErfuellt with
  | some false, _, _, _ | _, some false, _, _ | _, _, some false, _ | _, _, _, some false => .nein
  | some true, some true, some true, some true => .ja
  | _, _, _, _ => .offen

/-- Exkulpationsgründe des Unternehmers gegenüber öffentlichen Erklärungen (Werbung/Etikett) nach
    Art. 8 Abs. 1 Buchst. b Ziff. i–iii. -/
structure OeffentlicheErklaerungExkulpation where
  /-- Besteht überhaupt eine relevante Abweichung von einer öffentlichen Erklärung? -/
  abweichungVonOeffentlicherErklaerung : Bool
  /-- Ziff. i: Unternehmer kannte Erklärung nicht und konnte sie vernünftigerweise nicht kennen. -/
  kannteUndKonnteNichtKennen : Bool
  /-- Ziff. ii: Erklärung vor Vertragsschluss in gleicher/vergleichbarer Weise berichtigt. -/
  rechtzeitigBerichtigt : Bool
  /-- Ziff. iii: Erwerbsentscheidung konnte nicht durch die Erklärung beeinflusst worden sein. -/
  keineEinflussmoeglichkeit : Bool
deriving DecidableEq, Repr

/-- Bindet die öffentliche Erklärung den Unternehmer noch (Art. 8 Abs. 1 Buchst. b)?
    `true` bedeutet, dass eine nicht exkulpierte Abweichung von der öffentlichen Erklärung vorliegt. -/
def oeffentlicheErklaerungVerletzt (e : OeffentlicheErklaerungExkulpation) : Bool :=
  e.abweichungVonOeffentlicherErklaerung &&
    !(e.kannteUndKonnteNichtKennen || e.rechtzeitigBerichtigt || e.keineEinflussmoeglichkeit)

/-- Einzelnes objektives Merkmal im Sinne von Art. 8 Abs. 1 und Abs. 2, von dem nach Art. 8 Abs. 5
    nur strikt *merkmalsbezogen* („ein bestimmtes Merkmal“) durch ausdrückliche und gesonderte
    Vereinbarung abgewichen werden kann. -/
inductive ObjektivesMerkmalArt8 where
  /-- Art. 8 Abs. 1 Buchst. a: Eignung für gewöhnliche Verwendungszwecke. -/
  | gewoehnlicheEignung
  /-- Art. 8 Abs. 1 Buchst. b Satz 1: Übliche Quantität, Eigenschaften und Leistungsmerkmale. -/
  | ueblicheMerkmale
  /-- Art. 8 Abs. 1 Buchst. b Satz 2: Öffentliche Erklärungen (Werbung/Etikett). -/
  | oeffentlicheErklaerung
  /-- Art. 8 Abs. 1 Buchst. c: Übliches Zubehör und Anleitungen. -/
  | ueblichesZubehoer
  /-- Art. 8 Abs. 1 Buchst. d: Übereinstimmung mit Testversion oder Voranzeige. -/
  | testversionOderVoranzeige
  /-- Art. 8 Abs. 2: Allgemeine Erhaltungsaktualisierungen. -/
  | funktionsAktualisierungen
  /-- Art. 8 Abs. 2: Sicherheitsaktualisierungen. -/
  | sicherheitsAktualisierungen
deriving DecidableEq, Repr

/-- Merkmalsbezogene Abweichungsvereinbarung von objektiven Anforderungen (Art. 8 Abs. 1 oder
    Abs. 2) nach Art. 8 Abs. 5 i. V. m. ErwG 49: Erfasst stets nur das ausdrücklich benannte
    *bestimmte Merkmal* (`merkmal`), niemals pauschal alle übrigen Merkmale des Art. 8 Abs. 1–2. -/
structure AbweichungsVereinbarungArt8Abs5 where
  /-- Das bestimmte objektive Merkmal (Art. 8 Abs. 1 oder Abs. 2), von dem abgewichen wird. -/
  merkmal : ObjektivesMerkmalArt8
  /-- Verbraucher wurde bei Vertragsschluss eigens über die spezifische Abweichung informiert. -/
  eigensInformiert : Bool
  /-- Verbraucher hat die Abweichung bei Vertragsschluss ausdrücklich und gesondert akzeptiert. -/
  ausdruecklichUndGesondertAkzeptiert : Bool
deriving DecidableEq, Repr

/-- Ist eine einzelne Abweichungsvereinbarung nach Art. 8 Abs. 5 formell wirksam? -/
def abweichungArt8Abs5Wirksam (a : AbweichungsVereinbarungArt8Abs5) : Bool :=
  a.eigensInformiert && a.ausdruecklichUndGesondertAkzeptiert

/-- Wurde genau das bestimmte objektive Merkmal `m` durch eine der Abweichungsvereinbarungen
    wirksam nach Art. 8 Abs. 5 abbedungen? -/
def merkmalWirksamAbbedungen (abweichungen : List AbweichungsVereinbarungArt8Abs5)
    (m : ObjektivesMerkmalArt8) : Bool :=
  abweichungen.any fun a => a.merkmal == m && abweichungArt8Abs5Wirksam a

/-- Prüfung der Aktualisierungspflicht (Art. 8 Abs. 2) und des Haftungsausschlusses bei
    Nichtinstallation durch den Verbraucher (Art. 8 Abs. 3).
    Unterscheidet Allgemeine Erhaltungsaktualisierungen und Sicherheitsaktualisierungen, damit eine
    Abweichungsvereinbarung nach Art. 8 Abs. 5 strikt merkmalsbezogen greifen kann. -/
structure AktualisierungsLage where
  /-- Art. 8 Abs. 2: Wurden erforderliche allgemeine Erhaltungsaktualisierungen innerhalb des
      maßgeblichen Zeitraums (Buchst. a Vertragszeitraum bzw. Buchst. b vernünftigerweise
      erwartbarer Zeitraum) bereitgestellt und der Verbraucher darüber informiert? -/
  funktionsUpdatesBereitgestelltUndInformiert : Option Bool
  /-- Art. 8 Abs. 2: Wurden erforderliche Sicherheitsaktualisierungen innerhalb des maßgeblichen
      Zeitraums bereitgestellt und der Verbraucher darüber informiert? -/
  sicherheitsUpdatesBereitgestelltUndInformiert : Option Bool
  /-- Beruht die geltend gemachte Vertragswidrigkeit allein darauf, dass der Verbraucher eine
      ordnungsgemäß bereitgestellte Aktualisierung nicht innerhalb angemessener Frist installiert
      hat (Art. 8 Abs. 3)? -/
  mangelAlleinWegenNichtinstallationDurchVerbraucher : Bool
  /-- Art. 8 Abs. 3 Buchst. a: Information über Verfügbarkeit UND Folgen der Nichtinstallation. -/
  ueberVerfuegbarkeitUndFolgenInformiert : Bool
  /-- Art. 8 Abs. 3 Buchst. b: Keine mangelhafte Installationsanleitung des Unternehmers. -/
  installationsanleitungMangelfrei : Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 2, 3 und 5: Liegt eine dem Unternehmer zurechenbare Verletzung der
    Aktualisierungspflicht vor (`Ergebnis.ja` = Pflichtverletzung / Vertragswidrigkeit)?
    Eine wirksame Abweichungsvereinbarung nach Art. 8 Abs. 5 entlastet jeweils **nur** das konkret
    abbedungene Aktualisierungsmerkmal (z. B. nur Sicherheits- oder nur Funktionsaktualisierungen),
    während nicht abbedungene Aktualisierungspflichten voll verbindlich bleiben. -/
def aktualisierungspflichtVerletzt (abweichungen : List AbweichungsVereinbarungArt8Abs5)
    (u : AktualisierungsLage) : Ergebnis :=
  if u.mangelAlleinWegenNichtinstallationDurchVerbraucher &&
      u.ueberVerfuegbarkeitUndFolgenInformiert && u.installationsanleitungMangelfrei then
    -- Art. 8 Abs. 3: Haftungsausschluss des Unternehmers
    .nein
  else
    let funktionOk : Option Bool :=
      if merkmalWirksamAbbedungen abweichungen .funktionsAktualisierungen then
        some true
      else
        u.funktionsUpdatesBereitgestelltUndInformiert
    let sicherheitOk : Option Bool :=
      if merkmalWirksamAbbedungen abweichungen .sicherheitsAktualisierungen then
        some true
      else
        u.sicherheitsUpdatesBereitgestelltUndInformiert
    match funktionOk, sicherheitOk with
    | some false, _ | _, some false => .ja
    | some true, some true => .nein
    | _, _ => .offen

/-- Prüfpunkte der objektiven Anforderungen an die Vertragsmäßigkeit nach Art. 8 Abs. 1–6. -/
structure ObjektiveAnforderungen where
  /-- Art. 8 Abs. 1 Buchst. a: Eignung für gewöhnliche Verwendungszwecke. -/
  gewoehnlicheEignungErfuellt : Option Bool
  /-- Art. 8 Abs. 1 Buchst. b: Übliche Eigenschaften und Leistungsmerkmale (ohne öffentliche
      Erklärungen, die separat geprüft werden). -/
  ueblicheMerkmaleErfuellt : Option Bool
  /-- Art. 8 Abs. 1 Buchst. b Ziff. i–iii: Öffentliche Erklärungen und Exkulpation. -/
  oeffentlicheErklaerung : OeffentlicheErklaerungExkulpation
  /-- Art. 8 Abs. 1 Buchst. c: Übliches Zubehör und Anleitungen. -/
  ueblichesZubehoerErfuellt : Option Bool
  /-- Art. 8 Abs. 1 Buchst. d: Übereinstimmung mit vorvertraglicher Testversion/Voranzeige. -/
  testversionOderVoranzeigeErfuellt : Option Bool
  /-- Art. 8 Abs. 5: Merkmalsbezogene Abweichungsvereinbarungen für bestimmte einzelne Merkmale
      aus Art. 8 Abs. 1 oder Abs. 2. -/
  abweichungenArt8Abs5 : List AbweichungsVereinbarungArt8Abs5
  /-- Art. 8 Abs. 2, 3, 5: Aktualisierungspflicht inkl. Sicherheitsupdates. -/
  aktualisierung : AktualisierungsLage
  /-- Art. 8 Abs. 6: Neueste bei Vertragsschluss verfügbare Version bereitgestellt (oder einfach
      anders vereinbart — Abs. 6 verlangt keine Abs.-5-Förmlichkeit!). -/
  neuesteVersionOderAndersVereinbart : Bool
deriving DecidableEq, Repr

/-- Prüft isoliert Art. 8 Abs. 1 unter strikt merkmalsbezogener Berücksichtigung von Art. 8 Abs. 5:
    Jedes einzelne Merkmal (Buchst. a, b übliche Merkmale, b öffentliche Erklärungen, c, d) ist nur
    dann entlastet, wenn genau dieses Merkmal wirksam nach Art. 8 Abs. 5 abbedungen wurde. -/
def objektivAbs1Erfuellt (o : ObjektiveAnforderungen) : Ergebnis :=
  let werbungVerletzt :=
    !merkmalWirksamAbbedungen o.abweichungenArt8Abs5 .oeffentlicheErklaerung &&
      oeffentlicheErklaerungVerletzt o.oeffentlicheErklaerung
  if werbungVerletzt then
    .nein
  else
    let gewoehnlichOk :=
      if merkmalWirksamAbbedungen o.abweichungenArt8Abs5 .gewoehnlicheEignung then
        some true
      else
        o.gewoehnlicheEignungErfuellt
    let ueblichOk :=
      if merkmalWirksamAbbedungen o.abweichungenArt8Abs5 .ueblicheMerkmale then
        some true
      else
        o.ueblicheMerkmaleErfuellt
    let zubehoerOk :=
      if merkmalWirksamAbbedungen o.abweichungenArt8Abs5 .ueblichesZubehoer then
        some true
      else
        o.ueblichesZubehoerErfuellt
    let testversionOk :=
      if merkmalWirksamAbbedungen o.abweichungenArt8Abs5 .testversionOderVoranzeige then
        some true
      else
        o.testversionOderVoranzeigeErfuellt
    match gewoehnlichOk, ueblichOk, zubehoerOk, testversionOk with
    | some false, _, _, _ | _, some false, _, _ | _, _, some false, _ | _, _, _, some false => .nein
    | some true, some true, some true, some true => .ja
    | _, _, _, _ => .offen

/-- Prüft alle objektiven Anforderungen des Art. 8 (Abs. 1, 2/3, 5 und 6). -/
def objektivVertragsgemaess (o : ObjektiveAnforderungen) : Ergebnis :=
  if !o.neuesteVersionOderAndersVereinbart then
    .nein
  else
    match objektivAbs1Erfuellt o,
        aktualisierungspflichtVerletzt o.abweichungenArt8Abs5 o.aktualisierung with
    | .nein, _ | _, .ja => .nein
    | .ja, .nein => .ja
    | _, _ => .offen

/-- Sachverhalt einer unsachgemäßen Integration nach Art. 9 Buchst. a und b. -/
structure IntegrationsLage where
  unsachgemaesseIntegrationVerursachtMangel : Bool
  /-- Art. 9 Buchst. a: Integration durch Unternehmer oder unter seiner Verantwortung. -/
  durchUnternehmerOderUnterSeinerVerantwortung : Bool
  /-- Art. 9 Buchst. b: Integration durch Verbraucher wegen mangelhafter Anleitung des Unternehmers. -/
  mangelhafteIntegrationsanleitung : Bool
deriving DecidableEq, Repr

/-- Art. 9: Gilt die unsachgemäße Integration als Vertragswidrigkeit der digitalen Inhalte oder
    digitalen Dienstleistungen? -/
def integrationsVertragswidrigkeit (i : IntegrationsLage) : Bool :=
  i.unsachgemaesseIntegrationVerursachtMangel &&
    (i.durchUnternehmerOderUnterSeinerVerantwortung || i.mangelhafteIntegrationsanleitung)

/-- Art. 6–9 gesamt: Liegt eine Vertragswidrigkeit vor (`Ergebnis.ja` = vertragswidrig)? -/
def liegtVertragswidrigkeitVor (s : SubjektiveAnforderungen) (o : ObjektiveAnforderungen)
    (i : IntegrationsLage) : Ergebnis :=
  if integrationsVertragswidrigkeit i then
    .ja
  else
    match subjektivVertragsgemaess s, objektivVertragsgemaess o with
    | .nein, _ | _, .nein => .ja
    | .ja, .ja => .nein
    | _, _ => .offen

/-- Rechtsfolge bei Beschränkung der Nutzung wegen Verletzung von Rechten Dritter (Art. 10). -/
inductive RechtsmangelFolge where
  | abhilfenNachArt14
  | nationalesRechtNichtigkeitOderAufhebung
  | keineRechtsmangelBeschraenkung
  | offenNationaleRechtslage
deriving DecidableEq, Repr

/-- Art. 10: Beschränkung der vertragsgemäßen Nutzung wegen Verletzung von Rechten Dritter
    (insb. Rechte des geistigen Eigentums).
    * Ohne Nutzungsbeschränkung → `.keineRechtsmangelBeschraenkung`.
    * Mit Nutzungsbeschränkung: Abhilfen nach Art. 14, außer nationales Recht sieht Nichtigkeit
      oder Aufhebung vor (`nationalNichtigkeitOderAufhebung = some true`); bei unklarer nationaler
      Umsetzung (`none`) → ehrlich `.offenNationaleRechtslage`. -/
def rechtsmangelArt10 (nutzungDurchRechteDritterEingeschraenkt : Bool)
    (nationalNichtigkeitOderAufhebung : Option Bool) : RechtsmangelFolge :=
  if !nutzungDurchRechteDritterEingeschraenkt then
    .keineRechtsmangelBeschraenkung
  else
    match nationalNichtigkeitOderAufhebung with
    | some true => .nationalesRechtNichtigkeitOderAufhebung
    | some false => .abhilfenNachArt14
    | none => .offenNationaleRechtslage

/-! ## 5. Beweise, beidseitige Grenzen und universelle Struktursätze -/

/-- Art. 2 Nr. 6 i. V. m. ErwG 17 und Art. 2 Nr. 5: Verbraucherbegriff einschließlich der
    mitgliedstaatlichen Dual-Use-Divergenz nach ErwG 17 sowie Unternehmerbegriff. -/
theorem art2_verbraucher_dual_use_und_unternehmer :
    -- Reine Privatperson und juristische Personen unabhängig von der Dual-Use-Lesart
    istVerbraucher .nationalVerbraucherEinbezogen .natuerlichePerson .reinPrivat = .ja ∧
    istVerbraucher .nationalEngNurReinPrivat .natuerlichePerson .reinPrivat = .ja ∧
    istVerbraucher .nationalVerbraucherEinbezogen .juristischePersonPrivat .reinPrivat = .nein ∧
    istVerbraucher .nationalVerbraucherEinbezogen .juristischePersonOeffentlich .reinPrivat = .nein ∧
    -- Trennfall nach ErwG 17: nicht überwiegend gewerblicher Dual-Use-Vertrag
    istVerbraucher .nationalVerbraucherEinbezogen .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .ja ∧
    istVerbraucher .nationalEngNurReinPrivat .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .nein ∧
    istVerbraucher .nationalOffen .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .offen ∧
    -- Überwiegend gewerblich → stets kein Verbraucher
    istVerbraucher .nationalVerbraucherEinbezogen .natuerlichePerson .gemischtGewerblichUeberwiegend = .nein ∧
    -- Unternehmer kann öffentlich-rechtliche juristische Person sein (Art. 2 Nr. 5)
    istUnternehmer .juristischePersonOeffentlich (some true) = .ja ∧
    istUnternehmer .natuerlichePerson (some false) = .nein ∧
    istUnternehmer .natuerlichePerson none = .offen := by
  decide

/-- Art. 3 Abs. 1 UAbs. 1 und 2: Geldpreis, digitale Wertdarstellung (E-Gutschein/Token) und
    personenbezogene Daten samt beider Rückausnahmen (Bereitstellung / rechtliche Anforderung)
    sowie ErwG 25 (reine Werbung/Metadaten). -/
theorem art3_1_gegenleistung_und_datenausnahmen :
    let basis (g : Gegenleistung) : GeltungsKontext :=
      ⟨.digitaleDienstleistung, .allgemein, g, .keinPaket, false, false⟩
    -- Geldpreis und digitale Wertdarstellung (beidseitige Grenze 0 vs. 1)
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (basis (.geldpreis 0)) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (basis (.geldpreis 1)) = .voll ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (basis (.digitaleWertdarstellung 0)) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (basis (.digitaleWertdarstellung 1)) = .voll ∧
    -- Personenbezogene Daten: sonstige Zwecke (z. B. Werbung/Profiling) → erfasst
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (basis (.personenbezogeneDaten .auchSonstigeZwecke)) = .voll ∧
    -- Beide Ausnahmen des Art. 3 Abs. 1 UAbs. 2 → ausgeschlossen
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (basis (.personenbezogeneDaten .ausschliesslichBereitstellung)) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (basis (.personenbezogeneDaten .ausschliesslichRechtlicheAnforderung)) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (basis (.personenbezogeneDaten .bereitstellungUndRechtlicheAnforderung)) = .ausgeschlossen ∧
    -- ErwG 25 / Art. 25: reine Werbung/Metadaten → Lesartendivergenz (ausgeschlossen vs. offen)
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (basis .reineWerbungOderMetadaten) = .ausgeschlossen ∧
    geltungsModus .nationalerVertragOderErstreckungOffen .systematischKombiniert
      (basis .reineWerbungOderMetadaten) = .offenNationalesRecht := by
  decide

/-- Art. 3 Abs. 3, Abs. 4 und Abs. 6: Körperliche Datenträger (ohne Art. 5/13), Waren mit digitalen
    Elementen inkl. gesetzlicher Zweifelsvermutung zugunsten der Warenkauf-RL (EU) 2019/771 sowie
    Paketverträge (allgemein vs. EECC-Paket ohne Art. 19). -/
theorem art3_datentraeger_waren_und_pakete :
    let preis := Gegenleistung.geldpreis 999
    -- Art. 3 Abs. 3: Körperlicher Datenträger → gilt ohne Art. 5 und 13
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      ⟨.koerperlicherDatentraegerAusschliesslich, .allgemein, preis, .keinPaket, false, false⟩ =
      .ohneArt5Und13KoerperlicherDatentraeger ∧
    art5Und13Anwendbar .ohneArt5Und13KoerperlicherDatentraeger = false ∧
    art5Und13Anwendbar .voll = true ∧
    -- Art. 3 Abs. 4: Ware mit digitalen Elementen als Bestandteil ODER bei Zweifeln (`none`) → ausgeschlossen!
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      ⟨.wareMitDigitalenElementen (some true), .allgemein, preis, .keinPaket, false, false⟩ = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      ⟨.wareMitDigitalenElementen none, .allgemein, preis, .keinPaket, false, false⟩ = .ausgeschlossen ∧
    -- Getrennt vom Kaufvertrag erworbene App (ErwG 22) → erfasst!
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      ⟨.wareMitDigitalenElementen (some false), .allgemein, preis, .keinPaket, false, false⟩ = .voll ∧
    -- Art. 3 Abs. 6: Allgemeines Paket (voll für digitale Elemente) vs. EECC-Paket (ohne Art. 19)
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      ⟨.digitaleDienstleistung, .allgemein, preis, .paketAllgemein, false, false⟩ = .voll ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      ⟨.digitaleDienstleistung, .allgemein, preis, .paketMitEeecInternetzugangOderNummerngebunden, false, false⟩ =
      .ohneArt19EeecPaket ∧
    -- Art. 3 Abs. 6 UAbs. 3: Folgen für übrige Paketelemente → nationales Recht (.offen)
    paketBeendigungAuswirkungAufUebrigeElemente .keinPaket = .nein ∧
    paketBeendigungAuswirkungAufUebrigeElemente .paketAllgemein = .offen := by
  decide

/-- Art. 3 Abs. 5 Buchst. a–h: Alle acht Bereichsausnahmen, Rückausnahme für OTT-Dienste (Buchst. b)
    sowie FOSS-Ausnahme (Buchst. f) einschließlich Lesartenvergleich bei kombinierter
    Bereitstellungs- und Sicherheits-, Kompatibilitäts- oder Interoperabilitätsdatenverarbeitung. -/
theorem art3_5_alle_acht_bereichsausnahmen_und_foss :
    let mitPreis (b : Sachbereich) : GeltungsKontext :=
      ⟨.digitaleDienstleistung, b, .geldpreis 500, .keinPaket, false, false⟩
    let fossMitDaten (z : Datenverarbeitungszweck) : GeltungsKontext :=
      ⟨.digitaleInhalte, .freieUndQuelloffeneSoftware, .personenbezogeneDaten z, .keinPaket, false, false⟩
    -- Buchst. a, b (Telekom), c, d, e, g, h: ausgeschlossen
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .nichtDigitaleDienstleistung) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .telekomElektronischerKommunikationsdienst) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .gesundheitsdienstleistung) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .gluecksspielMitGeldwertemEinsatz) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .finanzdienstleistung) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .oeffentlicheDarbietungOhneSignaluebermittlung) = .ausgeschlossen ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .oeffentlicheStellenPSI) = .ausgeschlossen ∧
    -- Rückausnahme Buchst. b: OTT (nummernunabhängige interpersonelle Kommunikation) → ERFASST!
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .ottNummernunabhaengigerKommunikationsdienst) = .voll ∧
    -- Buchst. f (FOSS): gegen Preis → ERFASST!
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert (mitPreis .freieUndQuelloffeneSoftware) = .voll ∧
    -- Buchst. f (FOSS): unentgeltlich + nur Sicherheits-/Kompatibilitäts-/Interoperabilitätsdaten → AUSGESCHLOSSEN!
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (fossMitDaten .ausschliesslichFossSicherheitKompatibilitaetInteroperabilitaet) = .ausgeschlossen ∧
    -- Buchst. f (FOSS): unentgeltlich + auch sonstige Zwecke (z. B. Tracking/Werbung) → ERFASST!
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (fossMitDaten .auchSonstigeZwecke) = .voll ∧
    -- Trennfall Buchst. f vs. Art. 3 Abs. 1 UAbs. 2: Kombination aus Bereitstellung + FOSS-Verbesserung
    geltungsModus .unionsrechtlichAusgenommen .wortlautGetrennt
      (fossMitDaten .bereitstellungUndFossVerbesserung) = .voll ∧
    geltungsModus .unionsrechtlichAusgenommen .systematischKombiniert
      (fossMitDaten .bereitstellungUndFossVerbesserung) = .ausgeschlossen := by
  decide

/-- Universeller Satz zu Art. 3 Abs. 4 Satz 2: Bestehen Zweifel, ob in einer Ware enthaltene oder
    mit ihr verbundene digitale Inhalte/Dienstleistungen Bestandteil des Kaufvertrags sind, schließt
    die gesetzliche Vermutung des Art. 3 Abs. 4 Satz 2 die RL (EU) 2019/770 unter allen Lesarten,
    Sachbereichen, Gegenleistungen und Pakettypen aus (zugunsten der Warenkauf-RL (EU) 2019/771). -/
theorem art3_4_zweifelsvermutung_schliesst_rl_immer_aus
    (lm : LesartMetadatenWerbung) (lf : LesartFossDatenKombination)
    (b : Sachbereich) (g : Gegenleistung) (p : PaketTyp) (spez koll : Bool) :
    geltungsModus lm lf ⟨.wareMitDigitalenElementen none, b, g, p, spez, koll⟩ = .ausgeschlossen := rfl

/-- Universeller Satz zu Art. 3 Abs. 7: Kollidiert eine Bestimmung der RL (EU) 2019/770 mit einer
    Bestimmung eines sektorspezifischen Unionsrechtsakts, so wird die Richtlinie **nicht** insgesamt
    ausgeschlossen, sondern nur die konkret kollidierende Bestimmung verdrängt, während die übrigen
    Bestimmungen der Richtlinie im Basis-Anwendungsbereich anwendbar bleiben. -/
theorem art3_7_sektorvorrang_verdraengt_nur_kollidierende_bestimmung
    (lm : LesartMetadatenWerbung) (lf : LesartFossDatenKombination) (k : GeltungsKontext)
    (hVoll : geltungsModus lm lf { k with vorrangigerSektorUnionsrechtsaktKollidiert := false } = .voll) :
    geltungsModus lm lf { k with vorrangigerSektorUnionsrechtsaktKollidiert := true } =
      .mitSektorVorrangFuerKollidierendeBestimmung .voll ∧
    istRichtlinieGrundsaetzlichAnwendbar
      (geltungsModus lm lf { k with vorrangigerSektorUnionsrechtsaktKollidiert := true }) = true ∧
    art5Und13Anwendbar
      (geltungsModus lm lf { k with vorrangigerSektorUnionsrechtsaktKollidiert := true }) = true ∧
    normVorrangArt3Abs7 true = .sektorBestimmungVorrangigUebrigeRLBleibtAnwendbar ∧
    normVorrangArt3Abs7 false = .digitaleInhalteRLBestimmungAnwendbar := by
  have h1 :
      geltungsModus lm lf { k with vorrangigerSektorUnionsrechtsaktKollidiert := true } =
        .mitSektorVorrangFuerKollidierendeBestimmung .voll := by
    unfold geltungsModus at hVoll ⊢
    dsimp only at hVoll ⊢
    cases hg : k.gegenstand with
    | wareMitDigitalenElementen b =>
      cases b with
      | none => simp [hg] at hVoll
      | some v =>
        cases v with
        | true => simp [hg] at hVoll
        | false =>
          cases hb : sachbereichAusgeschlossen lf k.bereich k.gegenleistung <;>
            cases hge : gegenleistungErfasst lm k.gegenleistung <;>
            cases hp : k.paket <;>
            simp [hg, hb, hge, hp] at hVoll ⊢
    | digitaleInhalte | digitaleDienstleistung | koerperlicherDatentraegerAusschliesslich =>
      cases hb : sachbereichAusgeschlossen lf k.bereich k.gegenleistung <;>
        cases hge : gegenleistungErfasst lm k.gegenleistung <;>
        cases hp : k.paket <;>
        simp [hg, hb, hge, hp] at hVoll ⊢
  refine ⟨h1, ?_, ?_, rfl, rfl⟩
  · rw [h1]; rfl
  · rw [h1]; rfl

/-- Universeller Satz zu Art. 3 Abs. 8: Bei jedem Widerspruch zwischen RL (EU) 2019/770 und
    Unionsdatenschutzrecht (DSGVO / RL 2002/58/EG) hat das Datenschutzrecht Vorrang; und ohne
    ausdrückliche Öffnungsklausel verbietet Art. 4 abweichendes nationales Recht. -/
theorem art3_8_dsgvo_vorrang_und_art4_vollharmonisierung :
    normVorrangArt3Abs8 true = .datenschutzrechtVorrangig ∧
    normVorrangArt3Abs8 false = .digitaleInhalteRLAnwendbar ∧
    vertragsfolgenDsgvoEinwilligungswiderruf = .offen ∧
    abweichendeNationaleVorschriftZulaessig false = false ∧
    abweichendeNationaleVorschriftZulaessig true = true := by
  decide

/-- Art. 5 i. V. m. ErwG 41 und Art. 3 Abs. 3: Bereitstellungspflicht (unverzüglich, abweichende
    Vereinbarung, vom Verbraucher bestimmte vs. unternehmerkontrollierte Einrichtung, Ausschluss
    bei körperlichen Datenträgern). -/
theorem art5_bereitstellung_beispiele :
    -- Sofortige direkte Bereitstellung → erfüllt
    bereitstellungErfuelltArt5 ⟨.voll, true, .verbraucherDirekt, true, false, false, some true⟩ = .ja ∧
    -- Unverzüglichkeit ungeklärt → ehrlich offen
    bereitstellungErfuelltArt5 ⟨.voll, true, .verbraucherDirekt, true, false, false, none⟩ = .offen ∧
    -- Vom Verbraucher frei bestimmte Cloud-Einrichtung genügt auch ohne faktischen Abruf
    bereitstellungErfuelltArt5 ⟨.voll, true, .vomVerbraucherBestimmteEinrichtung, false, false, false, some true⟩ = .ja ∧
    -- Unternehmerkontrollierte/einzige Einrichtung (ErwG 41): ohne faktischen Zugriff NICHT erfüllt!
    bereitstellungErfuelltArt5 ⟨.voll, true, .unternehmerKontrollierteOderEinzigeOption, false, false, false, some true⟩ = .nein ∧
    bereitstellungErfuelltArt5 ⟨.voll, true, .unternehmerKontrollierteOderEinzigeOption, true, false, false, some true⟩ = .ja ∧
    -- Vereinbarter Liefertermin verpasst → nicht erfüllt
    bereitstellungErfuelltArt5 ⟨.voll, true, .verbraucherDirekt, true, true, false, some true⟩ = .nein ∧
    -- Körperlicher Datenträger (Art. 3 Abs. 3): Art. 5 nicht anwendbar → offen (Art. 18 VRRL)
    bereitstellungErfuelltArt5 ⟨.ohneArt5Und13KoerperlicherDatentraeger, true, .verbraucherDirekt, true, false, false, some true⟩ = .offen := by
  decide

/-- Art. 6–10: Subjektive/objektive Vertragsmäßigkeit, Exkulpation bei Werbung (Art. 8 Abs. 1
    Buchst. b), Aktualisierungspflicht inkl. Haftungsausschluss (Art. 8 Abs. 2–3), strikt
    merkmalsbezogene gesonderte Abweichung nach Art. 8 Abs. 5 (auch für Sicherheitsupdates, jedoch
    ohne Entlastung nicht abbedungener Merkmale), unsachgemäße Integration (Art. 9) und Rechte
    Dritter (Art. 10). -/
theorem art6_bis_10_vertragsmaessigkeit_und_abweichung :
    let subjOk : SubjektiveAnforderungen := ⟨some true, some true, some true, some true⟩
    let subjDefekt : SubjektiveAnforderungen := ⟨some false, some true, some true, some true⟩
    let nurInfoSicherheit : AbweichungsVereinbarungArt8Abs5 := ⟨.sicherheitsAktualisierungen, true, false⟩
    let abwSicherheit : List AbweichungsVereinbarungArt8Abs5 := [⟨.sicherheitsAktualisierungen, true, true⟩]
    let abwTestversion : List AbweichungsVereinbarungArt8Abs5 := [⟨.testversionOderVoranzeige, true, true⟩]
    let werbungVerletzt : OeffentlicheErklaerungExkulpation := ⟨true, false, false, false⟩
    let werbungBerichtigt : OeffentlicheErklaerungExkulpation := ⟨true, false, true, false⟩
    let sicherheitsUpdateFehlt : AktualisierungsLage := ⟨some true, some false, false, false, true⟩
    let beideUpdatesFehlen : AktualisierungsLage := ⟨some false, some false, false, false, true⟩
    let updateNichtInstalliertMitInfo : AktualisierungsLage := ⟨some true, some true, true, true, true⟩
    let updateNichtInstalliertOhneInfo : AktualisierungsLage := ⟨some true, some false, true, false, true⟩
    let updateOk : AktualisierungsLage := ⟨some true, some true, false, true, true⟩
    let objOk : ObjektiveAnforderungen :=
      ⟨some true, some true, ⟨false, false, false, false⟩, some true, some true, [], updateOk, true⟩
    let objMitWerbeMangel : ObjektiveAnforderungen :=
      { objOk with oeffentlicheErklaerung := werbungVerletzt }
    let objWerbungBerichtigt : ObjektiveAnforderungen :=
      { objOk with oeffentlicheErklaerung := werbungBerichtigt }
    let objSicherheitsUpdateFehlt : ObjektiveAnforderungen :=
      { objOk with aktualisierung := sicherheitsUpdateFehlt }
    let objSicherheitsUpdateAbbedungen : ObjektiveAnforderungen :=
      { objOk with
        abweichungenArt8Abs5 := abwSicherheit
        aktualisierung := sicherheitsUpdateFehlt }
    let objBeideUpdatesFehlenNurSicherheitAbbedungen : ObjektiveAnforderungen :=
      { objOk with
        abweichungenArt8Abs5 := abwSicherheit
        aktualisierung := beideUpdatesFehlen }
    let objTestversionAbbedungenAberGewoehnlichDefekt : ObjektiveAnforderungen :=
      { objOk with
        gewoehnlicheEignungErfuellt := some false
        testversionOderVoranzeigeErfuellt := some false
        abweichungenArt8Abs5 := abwTestversion }
    let objTestversionAbbedungenUndSonstOk : ObjektiveAnforderungen :=
      { objOk with
        testversionOderVoranzeigeErfuellt := some false
        abweichungenArt8Abs5 := abwTestversion }
    let objAlteVersion : ObjektiveAnforderungen := { objOk with neuesteVersionOderAndersVereinbart := false }
    let intOk : IntegrationsLage := ⟨false, false, false⟩
    let intAnleitungMangel : IntegrationsLage := ⟨true, false, true⟩
    let intVerbraucherSelbst : IntegrationsLage := ⟨true, false, false⟩
    -- Alles vertragsgemäß → keine Vertragswidrigkeit
    liegtVertragswidrigkeitVor subjOk objOk intOk = .nein ∧
    -- Subjektiver Mangel → vertragswidrig
    liegtVertragswidrigkeitVor subjDefekt objOk intOk = .ja ∧
    -- Werbung nicht exkulpiert vs. vor Vertragsschluss berichtigt (Art. 8 Abs. 1 Buchst. b Ziff. ii)
    liegtVertragswidrigkeitVor subjOk objMitWerbeMangel intOk = .ja ∧
    liegtVertragswidrigkeitVor subjOk objWerbungBerichtigt intOk = .nein ∧
    -- Merkmalsbezogene Abweichung bei Updates: Sicherheitsupdates abbedungen entlastet NUR diese,
    -- nicht jedoch fehlende Funktionsupdates!
    aktualisierungspflichtVerletzt [] sicherheitsUpdateFehlt = .ja ∧
    aktualisierungspflichtVerletzt abwSicherheit sicherheitsUpdateFehlt = .nein ∧
    aktualisierungspflichtVerletzt abwSicherheit beideUpdatesFehlen = .ja ∧
    liegtVertragswidrigkeitVor subjOk objSicherheitsUpdateFehlt intOk = .ja ∧
    liegtVertragswidrigkeitVor subjOk objSicherheitsUpdateAbbedungen intOk = .nein ∧
    liegtVertragswidrigkeitVor subjOk objBeideUpdatesFehlenNurSicherheitAbbedungen intOk = .ja ∧
    -- Merkmalsbezogene Abweichung bei Art. 8 Abs. 1: Abbedingung der Testversion entlastet NUR
    -- Buchst. d, NICHT Buchst. a (`gewoehnlicheEignung`)!
    liegtVertragswidrigkeitVor subjOk objTestversionAbbedungenUndSonstOk intOk = .nein ∧
    liegtVertragswidrigkeitVor subjOk objTestversionAbbedungenAberGewoehnlichDefekt intOk = .ja ∧
    -- Bloße Information ohne ausdrückliche gesonderte Zustimmung reicht für Art. 8 Abs. 5 NICHT
    abweichungArt8Abs5Wirksam nurInfoSicherheit = false ∧
    -- Nichtinstallation durch Verbraucher: mit Folgeninfo haftungsfrei (Abs. 3), ohne Info nicht
    aktualisierungspflichtVerletzt [] updateNichtInstalliertMitInfo = .nein ∧
    aktualisierungspflichtVerletzt [] updateNichtInstalliertOhneInfo = .ja ∧
    -- Art. 8 Abs. 6: veraltete Version ohne abweichende Vereinbarung → vertragswidrig
    liegtVertragswidrigkeitVor subjOk objAlteVersion intOk = .ja ∧
    -- Art. 9: fehlerhafte Anleitung führt zu Vertragswidrigkeit, eigener Fehler des Verbrauchers nicht
    liegtVertragswidrigkeitVor subjOk objOk intAnleitungMangel = .ja ∧
    liegtVertragswidrigkeitVor subjOk objOk intVerbraucherSelbst = .nein ∧
    -- Art. 10: Rechte Dritter → Art. 14, nationale Nichtigkeit/Aufhebung oder offen
    rechtsmangelArt10 false (some false) = .keineRechtsmangelBeschraenkung ∧
    rechtsmangelArt10 true (some false) = .abhilfenNachArt14 ∧
    rechtsmangelArt10 true (some true) = .nationalesRechtNichtigkeitOderAufhebung ∧
    rechtsmangelArt10 true none = .offenNationaleRechtslage := by
  decide

/-- Universeller Satz zu Art. 8 Abs. 5 (strikt merkmalsbezogene Wirkung und Grenzen gegenüber
    nicht abbedungenen Art.-8-Merkmalen, Art. 7 und Art. 9):
    1. Eine wirksame gesonderte Abweichungsvereinbarung für **Sicherheitsaktualisierungen**
       (`⟨.sicherheitsAktualisierungen, true, true⟩`) entlastet von fehlenden Sicherheitsupdates
       (sofern allgemeine Funktionsaktualisierungen ordnungsgemäß sind).
    2. Dieselbe Abweichungsvereinbarung entlastet **nicht** von einem anderen, nicht abbedungenen
       Art.-8-Abs.-2-Merkmal (fehlende Funktionsaktualisierungen) und **nicht** von einem nicht
       abbedungenen Art.-8-Abs.-1-Merkmal (hier `gewoehnlicheEignungErfuellt = some false`).
    3. Eine Vertragswidrigkeit wegen Verletzung subjektiver Anforderungen (**Art. 7**) bleibt trotz
       beliebiger Art.-8-Abs.-5-Abweichungsvereinbarungen stets eine Vertragswidrigkeit (`.ja`).
    4. Eine Vertragswidrigkeit wegen unsachgemäßer Integration (**Art. 9**) bleibt trotz beliebiger
       Art.-8-Abs.-5-Abweichungsvereinbarungen stets eine Vertragswidrigkeit (`.ja`). -/
theorem art8_5_abweichung_erfasst_updates_aber_nicht_art7_oder_art9
    (uSich uFunkt : AktualisierungsLage)
    (sAny sDefekt : SubjektiveAnforderungen)
    (oAny oGewoehnlichDefekt : ObjektiveAnforderungen)
    (iAny iDefekt : IntegrationsLage)
    (hSichFunktOk : uSich.funktionsUpdatesBereitgestelltUndInformiert = some true)
    (hFunktFehlt : uFunkt.funktionsUpdatesBereitgestelltUndInformiert = some false)
    (hFunktKeinAbs3 : uFunkt.mangelAlleinWegenNichtinstallationDurchVerbraucher = false)
    (hGewDefekt : oGewoehnlichDefekt.gewoehnlicheEignungErfuellt = some false)
    (hGewNurSichAbw : oGewoehnlichDefekt.abweichungenArt8Abs5 = [⟨.sicherheitsAktualisierungen, true, true⟩])
    (hArt7 : subjektivVertragsgemaess sDefekt = .nein)
    (hArt9 : integrationsVertragswidrigkeit iDefekt = true) :
    -- (1) Abbedungenes Update-Merkmal (Sicherheitsupdates) ist entlastet
    aktualisierungspflichtVerletzt [⟨.sicherheitsAktualisierungen, true, true⟩] uSich = .nein ∧
    -- (2a) Nicht abbedungenes Update-Merkmal (Funktionsupdates) bleibt Pflichtverletzung
    aktualisierungspflichtVerletzt [⟨.sicherheitsAktualisierungen, true, true⟩] uFunkt = .ja ∧
    -- (2b) Nicht abbedungenes Art.-8-Abs.-1-Merkmal (gewöhnliche Eignung) bleibt Vertragswidrigkeit
    liegtVertragswidrigkeitVor sAny oGewoehnlichDefekt iAny = .ja ∧
    -- (3) Verletzung subjektiver Anforderungen (Art. 7) bleibt stets Vertragswidrigkeit
    liegtVertragswidrigkeitVor sDefekt oAny iAny = .ja ∧
    -- (4) Verletzung durch unsachgemäße Integration (Art. 9) bleibt stets Vertragswidrigkeit
    liegtVertragswidrigkeitVor sAny oAny iDefekt = .ja := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold aktualisierungspflichtVerletzt
    split
    · rfl
    · simp [merkmalWirksamAbbedungen, abweichungArt8Abs5Wirksam, hSichFunktOk]
  · simp [aktualisierungspflichtVerletzt, merkmalWirksamAbbedungen, abweichungArt8Abs5Wirksam,
      hFunktKeinAbs3, hFunktFehlt]
  · have hObj1 : objektivAbs1Erfuellt oGewoehnlichDefekt = .nein := by
      simp only [objektivAbs1Erfuellt, hGewNurSichAbw, merkmalWirksamAbbedungen,
        abweichungArt8Abs5Wirksam, List.any_cons, List.any_nil, hGewDefekt]
      by_cases hW : oeffentlicheErklaerungVerletzt oGewoehnlichDefekt.oeffentlicheErklaerung = true
      · simp [hW]
      · simp [hW]
    have hObj : objektivVertragsgemaess oGewoehnlichDefekt = .nein := by
      unfold objektivVertragsgemaess
      split
      · rfl
      · simp [hObj1]
    unfold liegtVertragswidrigkeitVor
    split
    · rfl
    · cases subjektivVertragsgemaess sAny <;> simp [hObj]
  · unfold liegtVertragswidrigkeitVor
    split
    · rfl
    · simp [hArt7]
  · simp [liegtVertragswidrigkeitVor, hArt9]

end EuLawLean.DigitaleInhalte
