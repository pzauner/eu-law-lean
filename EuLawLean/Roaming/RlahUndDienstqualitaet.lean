import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# EU-Roaming-Verordnung (VO (EU) 2022/612): Anwendungsbereich, Vorleistungszugang, RLAH, Dienstequalität, Fair Use, Tragfähigkeit und Endkundenaufschläge (Art. 1–8)

Rechtsakt: Verordnung (EU) 2022/612 des Europäischen Parlaments und des Rates vom 6. April 2022
über das Roaming in öffentlichen Mobilfunknetzen in der Union (Neufassung).

Fassung: Amtliche Amtsblatt-Erstfassung ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`).
Ein CELLAR-SPARQL-Abgleich (Stand 2026) bestätigt, dass keine Änderungsakte (2022–2026) und keine
deutschen Berichtigungen vorliegen; die im CELLAR geführte konsolidierte Fassung
`02022R0612-20220413` sowie die Berichtigungen `32022R0612R(01)` und `32022R0612R(02)` betreffen
ausschließlich die dänische Sprachfassung (`DAN`). `32022R0612` ist damit die einzige maßgebliche
deutsche Fassung.

Modelliert:
* **Art. 1–2 (Geltungsbereich und Begriffsbestimmungen):**
  - Abgrenzung regulierter Endkunden-Roamingdienste in terrestrischen öffentlichen Mobilfunknetzen
    eines anderen Mitgliedstaats (`besuchtes Netz`, Art. 2 Abs. 2 Buchst. d) gegenüber inländischer
    Nutzung, nicht-terrestrischen Netzen (Schiffe/Flugzeuge, ErwG 46) und Drittstaaten;
  - Einbeziehung sowohl von Verbrauchern als auch von Geschäftskunden in den Begriff des
    `Roamingkunden` (Art. 2 Abs. 2 Buchst. f, ErwG 61);
  - Einbeziehung der Maschine-zu-Maschine-Kommunikation (M2M) in die Verordnung vorbehaltlich der
    Regeln zum dauerhaften Roaming (ErwG 21).
* **Art. 3 (Roamingvorleistungszugang):**
  - Zugangsgewährungspflicht zu allen Netzkomponenten, Netztechnologien und Netzgenerationen
    (Art. 3 Abs. 1–3), Verbot der Ablehnung aus kommerziellen Erwägungen (Art. 3 Abs. 2 Satz 2);
  - Fristen des Standardangebots und der Zugangsgewährung (`1` Monat Vertragsentwurf, `3` Monate
    Zugangsgewährung nach Art. 3 Abs. 5; `2` Monate Geschäftsverhandlungen für Zusatzkomponenten
    nach Art. 3 Abs. 7);
  - Kündigung einer Roamingvorleistungsvereinbarung wegen dauerhaften Roamings oder zweckwidriger/
    missbräuchlicher Nutzung nur als letztes Mittel nach weniger strengen Maßnahmen und nur nach
    vorheriger Genehmigung der nationalen Regulierungsbehörde (Art. 3 Abs. 6 UAbs. 5–9;
    `3`-Monats-Entscheidungsfrist, `1`-Monats-Frist für GEREK-Stellungnahme).
* **Art. 4 (Roam-Like-at-Home — RLAH — und Verbot künstlicher Herabstufung der Dienstequalität):**
  - Entgeltgleichheitsgebot (Art. 4 Abs. 1: weder Aufschläge noch allgemeine Auslandsnutzungsentgelte,
    vorbehaltlich Art. 5 i. V. m. den Aufschlagsdeckeln des Art. 8 Abs. 1, Art. 6 Abs. 1 Satz 2
    sowie bewusster alternativer Tarifwahl nach Art. 8 Abs. 2);
  - Verbot weniger vorteilhafter Bedingungen bzw. künstlicher Herabstufung der Dienstequalität
    (z. B. 4G/5G-Generation und Datengeschwindigkeit), sofern im besuchten Netz Netze und
    Technologien derselben Generation verfügbar sind (Art. 4 Abs. 2 UAbs. 1, ErwG 27), einschließlich
    Verbot kommerzieller Bandbreitendrosselung;
  - Vermeidung unangemessener Verzögerungen beim Netzwechsel an Binnengrenzen (Art. 4 Abs. 2 UAbs. 2).
* **Art. 5–7 (Regelung der angemessenen Nutzung / Fair Use Policy und Tragfähigkeitsmechanismus):**
  - Voraussetzungen einer Fair-Use-Politik zur Vermeidung zweckwidriger oder missbräuchlicher
    Nutzung (Art. 5 Abs. 1 als Zweck- und Wirksamkeitsvoraussetzung der FUP; Aufschlagsauslöser
    nach Art. 5 Abs. 2 ist die Überschreitung der FUP-Grenzen, auch ohne individuellen Missbrauch)
    einschließlich Verlängerung bei höherer Gewalt auf begründeten Antrag (ErwG 28);
  - Ausnahmegenehmigung zur Sicherung der Tragfähigkeit des inländischen Entgeltmodells (Art. 6):
    Kostendeckungsdefizit, Deckelung auf das zur Kostendeckung Erforderliche, `1`-Monats-Frist der
    Regulierungsbehörde (Genehmigung, sofern nicht offensichtlich unbegründet oder ungenügende
    Informationen) bzw. weitere `2` Monate (gesamt `3` Monate) nach Anhörung (Art. 6 Abs. 4) sowie
    Aktualisierungspflicht alle `12` Monate (Art. 6 Abs. 2);
  - Fortgeltung der Durchführungsverordnung (EU) 2016/2286 bis zum Erlass neuer
    Durchführungsrechtsakte (Art. 7 Abs. 5).
* **Art. 8 (Deckelung zulässiger Endkundenaufschläge, Taktung und alternative Tarife):**
  - Deckelung der Aufschläge bei Überschreitung der Fair-Use-Grenzen an den
    Vorleistungsobergrenzen (Art. 8 Abs. 1 UAbs. 1 Buchst. a) bzw. am unionsweit einheitlichen
    maximalen Mobilfunkzustellungsentgelt nach Art. 75 Abs. 1 RL (EU) 2018/1972 / Delegierte VO
    (EU) 2021/654 (`0,55` Cent 2022, `0,4` Cent 2023, `0,2` Cent ab 2024; Art. 8 Abs. 1 UAbs. 1
    Buchst. b, ErwG 33);
  - Absolutes Aufschlagsverbot für eingehende regulierte SMS- und Voice-Mail-Roamingnachrichten
    (Art. 8 Abs. 1 UAbs. 3);
  - Sekundengenaue Abrechnung mit höchstens `30` Sekunden anfänglicher Mindestabrechnungsdauer nur
    bei *abgehenden* Anrufen sowie kilobytegenaue Datenabrechnung (Art. 8 Abs. 1 UAbs. 4);
  - Automatische Anwendung des RLAH-Tarifs, bewusste Wahl eines Alternativtarifs mit Hinweis auf
    verlorene Roamingvorteile, entgeltfreier Tarifwechsel binnen `1` Arbeitstag und höchstens
    `2` Monate Mindestlaufzeit-Aufschub (Art. 8 Abs. 2).

Lesarten:
* `LesartArt8VerweisArt9`: Art. 8 Abs. 1 UAbs. 1 Buchst. a verweist in DE, EN und FR einheitlich auf
  „Artikel 9 Absatz 2, Artikel 10 Absatz 1 beziehungsweise Artikel 11 Absatz 1“, obwohl die
  Vorleistungsobergrenzen für Sprachanrufe (`0,022` / `0,019 EUR/Min`) in **Artikel 9 Absatz 1**
  stehen und Absatz 2 lediglich den 12-Monats-Berechnungszeitraum „gemäß Absatz 1“ regelt.
  `.teleologischUeberRueckverweisArt9Abs1` leitet über den ausdrücklichen Rückverweis „gemäß
  Absatz 1“ in Art. 9 Abs. 2 auf die Obergrenzen des Art. 9 Abs. 1 um; `.strengerWortlautOhneBetrag`
  stellt fest, dass Art. 9 Abs. 2 selbst keinen Euro-Betrag nennt.
* `LesartArt8MmsEinheitsdeckel`: Art. 8 Abs. 1 UAbs. 4 Satz 5 begrenzt das Endkundenentgelt für pro
  Einheit abgerechnete MMS-Roamingnachrichten auf „das Endkunden-Roaminghöchstentgelt für regulierte
  Datenroamingdienste gemäß Unterabsatz 1“, obwohl Unterabsatz 1 (anders als noch Art. 6e Abs. 1
  Buchst. b der aufgehobenen VO (EU) Nr. 531/2012, vgl. ErwG 32) kein absolutes
  Endkunden-Höchstentgelt mehr festsetzt, sondern nur noch einen Aufschlagsdeckel pro Gigabyte.
  `.wortlautLueckeNachStreichung` bildet diese Verweisungs- und Dimensionslücke ehrlich als `.offen`
  ab; `.analogVorleistungsDeckelProGb` prüft hilfsweise gegen den Daten-Vorleistungsaufschlagsdeckel.

Nicht modelliert:
* Quantitative Einzelformeln der nach Art. 7 Abs. 5 fortgeltenden Durchführungsverordnung (EU)
  2016/2286 (etwa die 4-Monats-Beobachtungsregel für stabile Bindungen in Art. 4, die
  Datenvolumen-Formel `2 × Endkundenpreis / Vorleistungsobergrenze` in Art. 4 Abs. 2 oder die
  3-%-Nettoroamingmarge in Art. 10 DVO (EU) 2016/2286 — die VO (EU) 2022/612 selbst enthält keinen
  Prozentsatz für die Tragfähigkeitsprüfung).
* Konkrete GEREK-Leitlinien für den Vorleistungs- und Endkundenzugang (Art. 3 Abs. 8, Art. 4 Abs. 3,
  Art. 8 Abs. 6) sowie die Einzelheiten des Endkundenvertragsrechts nach Teil III Titel III RL (EU)
  2018/1972.
* Unbestimmte Rechtsbegriffe („technisch machbar“, „angemessene Nutzung“, „außergewöhnliche
  Umstände“, „unangemessene Verzögerungen“, „objektive Kriterien“, „erheblicher Anteil“) werden
  ehrlich als `Option Bool` übergeben und liefern bei `none` `Ergebnis.offen`.
-/

namespace EuLawLean.Roaming

open EuLawLean

/-- Kalenderdatum als Ganzzahl im Format `YYYYMMDD` (z. B. `20220701` für den 1. Juli 2022). -/
abbrev DatumZahl := Nat

/-- Inkrafttreten der VO (EU) 2022/612: `1. Juli 2022` (Art. 24 UAbs. 1). -/
def stichtagInkrafttreten : DatumZahl := 20220701

/-- Letzter Geltungstag der VO (EU) 2022/612: `30. Juni 2032` (Art. 24 UAbs. 3). -/
def stichtagAuslaufen : DatumZahl := 20320630

/-- Prüft, ob ein Kalenderdatum (`YYYYMMDD`) innerhalb der zehnjährigen Geltungsdauer der
    VO (EU) 2022/612 liegt (`20220701 ≤ datum ≤ 20320630`). -/
def verordnungInKraft (datum : DatumZahl) : Bool :=
  stichtagInkrafttreten ≤ datum && datum ≤ stichtagAuslaufen

/-- Verordnung (EU) 2022/612 über das Roaming in öffentlichen Mobilfunknetzen in der Union. -/
def roamingVO : Rechtsakt where
  celex := "32022R0612"
  kurz := "Roaming-VO"
  titel := "Verordnung (EU) 2022/612 des Europäischen Parlaments und des Rates vom 6. April 2022 über das Roaming in öffentlichen Mobilfunknetzen in der Union (Neufassung)"
  fassung := "Amtsblatt-Erstfassung vom 13. 4. 2022 (ABl. L 115, S. 1; einzige maßgebliche DE-Fassung)"

/-! ## Dreiwertige Ergebnis-Verknüpfungen -/

/-- Konjunktion für dreiwertige Prüfergebnisse (`nein` dominiert, dann `offen`, sonst `ja`). -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ | _, .nein => .nein
  | .offen, _ | _, .offen => .offen
  | .ja, .ja => .ja

/-- Disjunktion für dreiwertige Prüfergebnisse (`ja` dominiert, dann `offen`, sonst `nein`). -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ | _, .ja => .ja
  | .offen, _ | _, .offen => .offen
  | .nein, .nein => .nein

/-- Negation eines dreiwertigen Prüfergebnisses. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein entschiedenes `Bool` in ein bestimmtes `Ergebnis`. -/
def vonBool : Bool → Ergebnis
  | true => .ja
  | false => .nein

/-- Konvertiert ein optionales Tatsachen- oder Wertungsmerkmal ehrlich in ein `Ergebnis`. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate aus VO (EU) 2022/612 (`32022R0612`) -/

def art1_1 : Zitat := zitat "32022R0612" "Art. 1 Abs. 1"
  "In dieser Verordnung wird ein gemeinsamer Ansatz festgelegt, der sicherstellen soll, dass den Nutzern öffentlicher Mobilfunknetze auf Reisen innerhalb der Union im Rahmen von Diensten für unionsweites Roaming — verglichen mit den unter Wettbewerbsbedingungen gebildeten Preisen in den einzelnen Mitgliedstaaten — für abgehende und ankommende Anrufe, das Senden und Empfangen von SMS-Nachrichten und das Benutzen paketvermittelter Datenkommunikationsdienste keine überhöhten Preise in Rechnung gestellt werden."

def art1_2 : Zitat := zitat "32022R0612" "Art. 1 Abs. 2"
  "Mit dieser Verordnung werden außerdem Vorschriften über mehr Transparenz und die Bereitstellung besserer Tarifinformationen für die Nutzer von Roamingdiensten, einschließlich der Nutzer nichtregulierter Roamingdienste in Drittstaaten, festgelegt. Außerdem wird damit die Transparenz für Nutzer nichtregulierter Roamingdienste bei der Verbindung mit einem nicht-terrestrischen öffentlichen Mobilfunknetz erhöht, etwa, sofern anwendbar, an Bord von Schiffen oder Flugzeugen."

def art2_2_d : Zitat := zitat "32022R0612" "Art. 2 Abs. 2 Buchst. d"
  "„besuchtes Netz“ ist ein terrestrisches öffentliches Mobilfunknetz in einem anderen Mitgliedstaat als dem, in dem sich der inländische Anbieter des Roamingkunden befindet, das einem Roamingkunden aufgrund einer Vereinbarung mit dessen Heimatnetzbetreiber gestattet, Anrufe zu tätigen oder anzunehmen, SMS-Nachrichten zu senden oder zu empfangen oder paketvermittelte Datenkommunikationsdienste zu nutzen;"

def art2_2_f : Zitat := zitat "32022R0612" "Art. 2 Abs. 2 Buchst. f"
  "„Roamingkunde“ ist ein Kunde eines Roaminganbieters von regulierten Roamingdiensten in einem terrestrischen öffentlichen Mobilfunknetz in der Union, dessen Endkundenvertrag oder -vereinbarung mit diesem Roaminganbieter unionsweites Roaming ermöglicht;"

def art2_2_g : Zitat := zitat "32022R0612" "Art. 2 Abs. 2 Buchst. g"
  "„regulierter Roaminganruf“ ist ein mobiler Sprachtelefonanruf, der von einem Roamingkunden aus einem besuchten Netz heraus getätigt und in ein öffentliches Kommunikationsnetz innerhalb der Union zugestellt wird oder der von einem Roamingkunden in einem besuchten Netz angenommen und aus einem öffentlichen Kommunikationsnetz innerhalb der Union zugestellt wird;"

def art2_2_j : Zitat := zitat "32022R0612" "Art. 2 Abs. 2 Buchst. j"
  "„regulierter Datenroamingdienst“ ist ein Roamingdienst, der einem Roamingkunden mit seinem mobilen Gerät die Nutzung paketvermittelter Datenkommunikation ermöglicht, während er mit einem besuchten Netz verbunden ist, wobei abgehende oder ankommende regulierte Roaminganrufe oder SMS-Nachrichten ausgenommen sind, jedoch nicht das Senden und Empfangen von MMS-Nachrichten;"

def art3_2 : Zitat := zitat "32022R0612" "Art. 3 Abs. 2"
  "Mobilfunknetzbetreiber dürfen Anträge auf Roamingvorleistungszugang nur auf der Grundlage objektiver Kriterien wie der technischen Machbarkeit und der Netzintegrität ablehnen. Anträge auf Roamingvorleistungszugang dürfen nicht aufgrund kommerzieller Erwägungen abgelehnt werden, um die Bereitstellung konkurrierender Roamingdienste einzuschränken."

def art3_3 : Zitat := zitat "32022R0612" "Art. 3 Abs. 3"
  "Roamingvorleistungszugang umfasst den Zugang zu allen für die Erbringung von regulierten Roamingdiensten für Endkunden erforderlichen Netzkomponenten und zugehörigen Einrichtungen, einschlägigen Diensten, Software- und Informationssystemen und deckt alle verfügbaren Netztechnologien und alle verfügbaren Netzgenerationen ab."

def art3_5 : Zitat := zitat "32022R0612" "Art. 3 Abs. 5"
  "Mobilfunknetzbetreiber legen dem Unternehmen, das Zugang beantragt, innerhalb spätestens eines Monats nach Antragseingang beim Mobilfunknetzbetreiber einen Entwurf einer Roamingvorleistungsvereinbarung über den Zugang gemäß diesem Artikel vor. Der Roamingvorleistungszugang wird innerhalb einer angemessenen Frist von höchstens drei Monaten ab der Roamingvorleistungsvereinbarung gewährt."

def art3_6_kuendigung : Zitat := zitat "32022R0612" "Art. 3 Abs. 6"
  "Der Betreiber des besuchten Netzes darf die Roamingvorleistungsvereinbarung wegen dauerhaften Roamings oder der zweckwidrigen und missbräuchlichen Nutzung des Roamingvorleistungszugangs nur dann einseitig beenden, wenn die nationale Regulierungsbehörde des Betreibers des besuchten Netzes diese Beendigung zuvor genehmigt hat."

def art3_7 : Zitat := zitat "32022R0612" "Art. 3 Abs. 7"
  "Möchte das den Zugang beantragende Unternehmen Geschäftsverhandlungen im Hinblick darauf aufnehmen, dass Komponenten einbezogen werden, die nicht vom Standardangebot erfasst sind, so kommen die Mobilfunknetzbetreiber diesem Wunsch innerhalb einer angemessenen Frist von höchstens zwei Monaten ab dem Antragseingang nach."

def art4_1 : Zitat := zitat "32022R0612" "Art. 4 Abs. 1"
  "Vorbehaltlich der Artikel 5 und 6 dürfen Roaminganbieter ihren Roamingkunden für die Abwicklung abgehender oder ankommender regulierter Roaminganrufe, für die Abwicklung versendeter regulierter SMS-Roamingnachrichten oder für die Nutzung regulierter Datenroamingdienste im Vergleich mit dem inländischen Endkundenpreis in einem Mitgliedstaat weder zusätzliche Entgelte noch allgemeine Entgelte für die Nutzung von Endgeräten oder von Dienstleistungen im Ausland berechnen."

def art4_2 : Zitat := zitat "32022R0612" "Art. 4 Abs. 2"
  "Die Roaminganbieter bieten regulierte Endkunden-Roamingdienste nicht unter weniger vorteilhaften Bedingungen als im Inland an, insbesondere was die in dem Endkundenvertrag vorgesehene Dienstqualität anbelangt, wenn in dem besuchten Netz Mobilfunknetze und Technologien derselben Generation verfügbar sind."

def art4_2_uabs2 : Zitat := zitat "32022R0612" "Art. 4 Abs. 2 UAbs. 2"
  "Mobilfunkbetreiber vermeiden unangemessene Verzögerungen beim Übergang zwischen Netzen an Grenzübergängen innerhalb der Union."

def art5_1 : Zitat := zitat "32022R0612" "Art. 5 Abs. 1"
  "Roaminganbieter können gemäß diesem Artikel und den gemäß Artikel 7 angenommenen Durchführungsrechtsakten eine Regelung der angemessenen Nutzung („Fair Use Policy“) für die Inanspruchnahme regulierter Endkunden-Roamingdienste, die zu dem geltenden inländischen Endkundenpreis bereitgestellt werden, anwenden, um eine zweckwidrige oder missbräuchliche Nutzung regulierter Endkunden-Roamingdienste durch Roamingkunden zu vermeiden, wie etwa die Nutzung solcher Dienste durch Roamingkunden in einem Mitgliedstaat, der nicht der ihres inländischen Anbieters ist, für andere Zwecke als vorübergehende Reisen."

def art5_2 : Zitat := zitat "32022R0612" "Art. 5 Abs. 2"
  "Artikel 8 gilt für regulierte Endkunden-Roamingdienste, die über die Beschränkungen im Rahmen einer Regelung der angemessenen Nutzung hinausgehen."

def art6_1 : Zitat := zitat "32022R0612" "Art. 6 Abs. 1"
  "Dieser Aufschlag darf nur in dem Umfang angewandt werden, der erforderlich ist, um die Kosten der Erbringung regulierter Endkunden-Roamingdienste unter Beachtung der für Vorleistungsentgelte zulässigen Höchstbeträge zu decken."

def art6_2_zwolf : Zitat := zitat "32022R0612" "Art. 6 Abs. 2"
  "Danach aktualisiert der Roaminganbieter alle 12 Monate diese Informationen und legt sie der nationalen Regulierungsbehörde vor."

def art6_4 : Zitat := zitat "32022R0612" "Art. 6 Abs. 4"
  "Innerhalb eines Monats nach Eingang eines Antrags gemäß Absatz 2 genehmigt die nationale Regulierungsbehörde den Aufschlag, sofern der Antrag nicht offensichtlich unbegründet ist oder ungenügende Informationen enthält. Wenn die nationale Regulierungsbehörde den Antrag für offensichtlich unbegründet hält oder der Auffassung ist, dass keine ausreichenden Informationen bereitgestellt wurden, trifft sie innerhalb einer Frist von weiteren zwei Monaten, nachdem sie dem Roaminganbieter Gehör gewährt hat, eine endgültige Entscheidung über die Genehmigung, Änderung oder Ablehnung des Aufschlags."

def art7_5 : Zitat := zitat "32022R0612" "Art. 7 Abs. 5"
  "Die Durchführungsverordnung (EU) 2016/2286 gilt weiterhin bis zum Beginn der Anwendung eines neuen gemäß Absatz 1 des vorliegenden Artikels erlassenen Durchführungsrechtsakts."

def art8_1_a : Zitat := zitat "32022R0612" "Art. 8 Abs. 1 Buchst. a"
  "Der Aufschlag, der für abgehende regulierte Roaminganrufe, versendete regulierte SMS-Roamingnachrichten oder regulierte Datenroamingdienste erhoben wird, darf die zulässigen Höchstbeträge für Vorleistungsentgelte gemäß Artikel 9 Absatz 2, Artikel 10 Absatz 1 beziehungsweise Artikel 11 Absatz 1 nicht überschreiten."

def art8_1_b : Zitat := zitat "32022R0612" "Art. 8 Abs. 1 Buchst. b"
  "Der Aufschlag, der für eingehende regulierte Roaminganrufe erhoben wird, darf das gemäß Artikel 75 Absatz 1 der Richtlinie (EU) 2018/1972 für das entsprechende Jahr festgelegte unionsweit einheitliche maximale Mobilfunkzustellungsentgelt nicht überschreiten."

def art8_1_uabs3 : Zitat := zitat "32022R0612" "Art. 8 Abs. 1 UAbs. 3"
  "Die Roaminganbieter dürfen keinen Aufschlag auf eingehende regulierte SMS-Roamingnachrichten oder auf eingehende Voice-Mail-Roamingnachrichten erheben."

def art8_1_uabs4 : Zitat := zitat "32022R0612" "Art. 8 Abs. 1 UAbs. 4"
  "Die Roaminganbieter rechnen die Entgelte für abgehende und eingehende Roaminganrufe sekundengenau ab. Die Roaminganbieter dürfen bei abgehenden Anrufen eine anfängliche Mindestabrechnungsdauer von höchstens 30 Sekunden zugrunde legen. Die Roaminganbieter rechnen die Entgelte für die Bereitstellung regulierter Datenroamingdienste kilobytegenau ab, mit Ausnahme von MMS-Nachrichten, die pro Einheit abgerechnet werden können. In einem solchen Fall darf das Endkundenentgelt, das ein Roaminganbieter seinem Roamingkunden für das Senden oder Empfangen einer MMS-Roamingnachricht berechnen kann, das Endkunden-Roaminghöchstentgelt für regulierte Datenroamingdienste gemäß Unterabsatz 1 nicht überschreiten."

def art8_2 : Zitat := zitat "32022R0612" "Art. 8 Abs. 2"
  "Wenn sich ein Roamingkunde bewusst dafür entscheidet, von dem nach den Artikeln 4, 5 und 6 oder Absatz 1 des vorliegenden Artikels festgelegten Tarif zu einem anderen Tarif zu wechseln oder dorthin zurückzuwechseln, so erfolgt der Tarifwechsel binnen eines Arbeitstags ab dem Eingang des entsprechenden Antrags entgeltfrei und darf keine Bedingungen oder Einschränkungen nach sich ziehen, die sich auf andere Elemente des Vertrags als das Roaming beziehen. Die Roaminganbieter können den Tarifwechsel aufschieben, bis der zuvor geltende Roamingtarif während eines festgelegten Mindestzeitraums von höchstens zwei Monaten wirksam gewesen ist."

def erwg21_m2m : Zitat := zitat "32022R0612" "ErwG 21"
  "Vorbehaltlich der in dieser Verordnung vorgesehenen Beschränkungen des dauerhaften Roamings ist die Maschine-zu-Maschine-Kommunikation — d. h. Dienste, bei denen eine automatische Übermittlung von Daten und Informationen zwischen Geräten oder Softwareanwendungen ohne menschliche Beteiligung oder nur mit geringfügiger menschlicher Beteiligung stattfindet — nicht aus dem Anwendungsbereich dieser Verordnung und den betreffenden Verpflichtungen zur Gewährung des Roamingvorleistungszugangs gemäß dieser Verordnung ausgeschlossen"

def erwg27_dienstqualitaet : Zitat := zitat "32022R0612" "ErwG 27"
  "Kommerzielle Erwägungen, die zu einer Verschlechterung der Qualität regulierter Endkunden-Roamingdienste führen, wie etwa die Verringerung der Bandbreite zur Verringerung des Roamingvolumens, sollten verboten werden."

def erwg28_hoehereGewalt : Zitat := zitat "32022R0612" "ErwG 28"
  "In Fällen höherer Gewalt aufgrund von Umständen wie Pandemien, vorübergehenden Grenzschließungen oder Naturkatastrophen, durch die sich die Dauer eines vorübergehenden Aufenthalts des Roamingkunden in einem anderen Mitgliedstaat unfreiwillig verlängert, sollten Roaminganbieter auf begründeten Antrag des Roamingkunden die im Rahmen der angemessenen Nutzung zugestandenen Mengen bzw. Pauschalen um einen angemessenen Zeitraum verlängern."

def erwg32_altdeckel : Zitat := zitat "32022R0612" "ErwG 32"
  "Angesichts des wirksamen Funktionierens der Vorschriften über das Roaming zu Inlandspreisen seit dem 15. Juni 2017 ist diese Bestimmung nicht mehr erforderlich."

def erwg33_zustellungsentgelt : Zitat := zitat "32022R0612" "ErwG 33"
  "Die Delegierte Verordnung (EU) 2021/654 sieht einen dreijährigen Gleitpfad vor: die unionsweit einheitlichen maximalen Mobilfunkzustellungsentgelte betragen demnach 0,7 Cent im Jahr 2021, 0,55 Cent im Jahr 2022, 0,4 Cent im Jahr 2023 und erreichen im Jahr 2024 das fortan geltende unionsweit einheitliche maximale Mobilfunkzustellungsentgelt von 0,2 Cent."

/-! ## 1. Geltungsbereich und Begriffsbestimmungen (Art. 1–2, ErwG 21, 61) -/

/-- Art des genutzten Mobilfunknetzes (Art. 1 Abs. 2, Art. 2 Abs. 2 Buchst. d). -/
inductive MobilfunkNetzTyp where
  /-- Terrestrisches öffentliches Mobilfunknetz in einem EU-Mitgliedstaat. -/
  | terrestrischEU (staat : Mitgliedstaat)
  /-- Nicht-terrestrisches öffentliches Mobilfunknetz (z. B. MCV an Bord von Schiffen oder MCA an
      Bord von Flugzeugen, Art. 1 Abs. 2, ErwG 46). -/
  | nichtTerrestrischSchiffOderFlugzeug
  /-- Mobilfunknetz in einem Drittstaat außerhalb der Union (Art. 1 Abs. 2). -/
  | drittstaatAusserhalbEU
deriving DecidableEq, Repr

/-- Art des Endkunden-Roamingdienstes (Art. 2 Abs. 2 Buchst. g–j, Art. 8 Abs. 1). -/
inductive RoamingDienstArt where
  | sprachAnrufAbgehend
  | sprachAnrufAnkommend
  | smsAbgehend
  | smsAnkommend
  | daten
  | mms
  | voicemailEingehend
deriving DecidableEq, Repr

/-- Kundenkategorie: Sowohl Verbraucher als auch Geschäftskunden sind `Roamingkunden`
    (Art. 2 Abs. 2 Buchst. f, ErwG 61). -/
inductive KundenKategorie where
  | verbraucher
  | geschaeftskunde
deriving DecidableEq, Repr

/-- Nutzungskontext eines Mobilfunkanschlusses (Art. 1 Abs. 1, Art. 5 Abs. 1, ErwG 21, 48). -/
inductive NutzungsKontext where
  /-- Vorübergehende Reise in einem anderen Mitgliedstaat (Regelfall für RLAH). -/
  | voruebergehendeReise
  /-- Dauerhaftes Roaming außerhalb vorübergehender Reisen. -/
  | dauerhaftesRoaming
  /-- Maschine-zu-Maschine-Kommunikation (M2M / IoT, ErwG 21). -/
  | maschineZuMaschine
  /-- Unbeabsichtigtes Roaming trotz physischen Aufenthalts im Heimatmitgliedstaat (Art. 13 Abs. 5,
      Art. 14 Abs. 6). -/
  | unbeabsichtigtImHeimatstaat
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung, ob ein regulierter Endkunden-Roamingdienst vorliegt (Art. 2 Abs. 2). -/
structure EndkundenRoamingFall where
  heimatMitgliedstaat : Mitgliedstaat
  genutztesNetz : MobilfunkNetzTyp
  vertragErmoeglichtUnionsweitesRoaming : Bool
  dienst : RoamingDienstArt
  /-- Für Anrufe und SMS: Erfolgt Zustellung bzw. Ursprung in einem öffentlichen Kommunikationsnetz
      innerhalb der Union (Art. 2 Abs. 2 Buchst. g, i)? Bei Datendiensten/MMS irrelevant. -/
  gegenstelleInDerUnion : Bool
  kunde : KundenKategorie
  kontext : NutzungsKontext
deriving DecidableEq, Repr

/-- Art. 2 Abs. 2 Buchst. d: Handelt es sich um ein „besuchtes Netz“ im Sinne der Verordnung?
    Nur ein *terrestrisches* öffentliches Mobilfunknetz in einem *anderen* EU-Mitgliedstaat!
    Nicht-terrestrische Netze (Schiffe/Flugzeuge) und Drittstaatsnetze sind kein besuchtes Netz. -/
def istBesuchtesNetzArt2Abs2d (heimat : Mitgliedstaat) : MobilfunkNetzTyp → Bool
  | .terrestrischEU besucht => besucht != heimat
  | .nichtTerrestrischSchiffOderFlugzeug => false
  | .drittstaatAusserhalbEU => false

/-- Art. 2 Abs. 2 Buchst. d, f, g, i, j: Liegt ein regulierter Endkunden-Roamingdienst vor?
    * Unabhängig davon, ob Verbraucher oder Geschäftskunde (Art. 2 Abs. 2 Buchst. f, ErwG 61).
    * M2M ist vom Anwendungsbereich nicht ausgeschlossen (ErwG 21).
    * Anrufe und SMS erfordern eine Gegenstelle in einem öffentlichen Kommunikationsnetz innerhalb
      der Union; Daten- und MMS-Dienste erfordern lediglich die Verbindung mit einem besuchten Netz. -/
def istRegulierterEndkundenRoamingdienst (f : EndkundenRoamingFall) : Bool :=
  f.vertragErmoeglichtUnionsweitesRoaming &&
  istBesuchtesNetzArt2Abs2d f.heimatMitgliedstaat f.genutztesNetz &&
  match f.dienst with
  | .daten | .mms | .voicemailEingehend => true
  | .sprachAnrufAbgehend | .sprachAnrufAnkommend | .smsAbgehend | .smsAnkommend =>
    f.gegenstelleInDerUnion

/-- ErwG 21: Ist Maschine-zu-Maschine-Kommunikation (M2M) vom Anwendungsbereich der Verordnung
    erfasst? Ja, vorbehaltlich der Beschränkungen des dauerhaften Roamings bzw. kommerzieller
    Vereinbarung dauerhaften Roamings. -/
def m2mVorleistungsZugangErfasst (dauerhaftesRoamingBeabsichtigt : Bool)
    (dauerhaftesRoamingVereinbart : Bool) : Bool :=
  !dauerhaftesRoamingBeabsichtigt || dauerhaftesRoamingVereinbart

/-! ## 2. Roamingvorleistungszugang (Art. 3) -/

/-- Art. 3 Abs. 5 Satz 2: Frist zur Vorlage eines Entwurfs der Roamingvorleistungsvereinbarung
    (spätestens `1` Monat nach Antragseingang). -/
def fristEntwurfVorleistungsvereinbarungMonateArt3Abs5 : Nat := 1

/-- Art. 3 Abs. 5 Satz 3: Höchstfrist zur Gewährung des Roamingvorleistungszugangs
    (`3` Monate ab Abschluss der Roamingvorleistungsvereinbarung). -/
def fristZugangsgewaehrungMonateArt3Abs5 : Nat := 3

/-- Art. 3 Abs. 7 Satz 1: Höchstfrist für die Aufnahme von Geschäftsverhandlungen über Komponenten
    außerhalb des Standardangebots (`2` Monate ab Antragseingang). -/
def fristGeschaeftsverhandlungMonateArt3Abs7 : Nat := 2

/-- Art. 3 Abs. 6 UAbs. 6: Entscheidungsfrist der nationalen Regulierungsbehörde über einen Antrag
    auf Genehmigung der Kündigung einer Roamingvorleistungsvereinbarung (`3` Monate). -/
def fristNrbKuendigungsentscheidungMonateArt3Abs6 : Nat := 3

/-- Art. 3 Abs. 6 UAbs. 7: Frist des GEREK für eine angeforderte Stellungnahme (`1` Monat). -/
def fristGerekStellungnahmeMonateArt3Abs6 : Nat := 1

/-- Sachverhalt eines Antrags auf Roamingvorleistungszugang (Art. 3 Abs. 1–3, ErwG 21). -/
structure VorleistungsZugangsAntragArt3 where
  angemessenerAntrag : Option Bool
  technischMachbarImBesuchtenNetz : Option Bool
  netzintegritaetGewaehrleistet : Option Bool
  ablehnungAusKommerziellenGruenden : Bool
  dauerhaftesM2mRoamingOhneVereinbarung : Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1–3 i. V. m. ErwG 21: Besteht eine Pflicht des Mobilfunknetzbetreibers, dem
    Antrag auf Roamingvorleistungszugang (einschließlich aller verfügbaren Netztechnologien und
    -generationen) nachzukommen?
    * Eine Ablehnung allein aus kommerziellen Erwägungen ist unzulässig (Art. 3 Abs. 2 Satz 2).
    * Technische Undurchführbarkeit, Gefährdung der Netzintegrität oder nicht vereinbartes
      dauerhaftes M2M-Roaming schließen die Pflicht aus (`.nein`).
    * Unbestimmte Rechtsbegriffe („angemessen“, „technisch machbar“, „Netzintegrität“) liefern bei
      `none` ehrlich `.offen`. -/
def vorleistungszugangPflichtArt3 (a : VorleistungsZugangsAntragArt3) : Ergebnis :=
  if a.dauerhaftesM2mRoamingOhneVereinbarung then
    .nein
  else
    -- Kommerzielle Erwägungen schließen die Zugangspflicht nicht aus (Art. 3 Abs. 2 Satz 2);
    -- maßgeblich bleiben allein die objektiven Kriterien (Art. 3 Abs. 1–2 Satz 1).
    ergebnisUnd (vonOption a.angemessenerAntrag)
      (ergebnisUnd (vonOption a.technischMachbarImBesuchtenNetz)
                   (vonOption a.netzintegritaetGewaehrleistet))

/-- Art. 3 Abs. 2 Satz 2: Ist eine Ablehnung des Antrags auf Roamingvorleistungszugang rechtmäßig? -/
def vorleistungsAblehnungRechtmaessigArt3Abs2 (a : VorleistungsZugangsAntragArt3) : Ergebnis :=
  if a.ablehnungAusKommerziellenGruenden then
    .nein
  else
    ergebnisNicht (vorleistungszugangPflichtArt3 a)

/-- Sachverhalt zur einseitigen Beendigung einer Roamingvorleistungsvereinbarung wegen dauerhaften
    Roamings oder zweckwidriger/missbräuchlicher Nutzung (Art. 3 Abs. 6 UAbs. 5–8). -/
structure VorleistungsKuendigungLageArt3Abs6 where
  imStandardangebotVorgesehen : Bool
  objektiveKriterienDauerhaftOderMissbraeuchlich : Option Bool
  heimatnetzbetreiberBenachrichtigt : Bool
  wenigerStrengeMassnahmenAusgeschoepft : Option Bool
  nrbVorabGenehmigungErteilt : Bool
  gerekKonsultiert : Bool
  gerekStellungnahmeAbgewartet : Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 6 UAbs. 5–8: Darf der Betreiber des besuchten Netzes die
    Roamingvorleistungsvereinbarung einseitig beenden? -/
def vorleistungsKuendigungZulaessigArt3Abs6 (k : VorleistungsKuendigungLageArt3Abs6) : Ergebnis :=
  if !k.imStandardangebotVorgesehen || !k.heimatnetzbetreiberBenachrichtigt ||
     !k.nrbVorabGenehmigungErteilt then
    .nein
  else if k.gerekKonsultiert && !k.gerekStellungnahmeAbgewartet then
    .nein
  else
    ergebnisUnd (vonOption k.objektiveKriterienDauerhaftOderMissbraeuchlich)
                (vonOption k.wenigerStrengeMassnahmenAusgeschoepft)

/-! ## 3. RLAH-Entgeltgleichheit und Verbot künstlicher Herabstufung der Dienstequalität (Art. 4) -/

/-- Mobilfunk-Netzgeneration (Art. 4 Abs. 2, ErwG 10, 27). -/
inductive NetzGeneration where
  | g2
  | g3
  | g4
  | g5
deriving DecidableEq, Repr

/-- Numerischer Rang einer Mobilfunk-Netzgeneration zum Vergleich. -/
def NetzGeneration.rang : NetzGeneration → Nat
  | .g2 => 2
  | .g3 => 3
  | .g4 => 4
  | .g5 => 5

/-- Sachverhalt zur Prüfung des RLAH-Aufschlagsverbots (Art. 4 Abs. 1 i. V. m. Art. 5, 6 und 8). -/
structure RlahEntgeltLageArt4Abs1 where
  roamingFall : EndkundenRoamingFall
  /-- Erhobener Endkundenaufschlag (ohne MwSt.) je gesetzlicher Bezugseinheit:
      * `sprachAnrufAbgehend`: Milli-EUR (`0,001 EUR`) pro Minute (Art. 8 Abs. 1 Buchst. a i. V. m. Art. 9 Abs. 1)
      * `sprachAnrufAnkommend`: Hundertstel-Cent (`0,0001 EUR`) pro Minute (Art. 8 Abs. 1 Buchst. b)
      * `smsAbgehend`: Milli-EUR (`0,001 EUR`) pro SMS (Art. 8 Abs. 1 Buchst. a i. V. m. Art. 10 Abs. 1)
      * `daten`: Cent (`0,01 EUR`) pro Gigabyte (Art. 8 Abs. 1 Buchst. a i. V. m. Art. 11 Abs. 1)
      * `mms`: Cent (`0,01 EUR`) pro MMS-Einheit (Art. 8 Abs. 1 UAbs. 4 Satz 5)
      * `smsAnkommend` / `voicemailEingehend`: jeder Aufschlag `> 0` ist verboten (Art. 8 Abs. 1 UAbs. 3). -/
  aufgeschlagenesEntgeltJeEinheit : Nat
  allgemeinesAuslandsEntgeltMilliEur : Nat
  fairUseGrenzeUeberschritten : Option Bool
  tragfaehigkeitsGenehmigungAktiv : Bool
  /-- Art. 6 Abs. 1 Satz 2: Bleibt der Tragfähigkeitsaufschlag im zur Kostendeckung erforderlichen
      Umfang unter Beachtung der Vorleistungsobergrenzen? Bei `none` ehrlich `.offen`. -/
  tragfaehigkeitsAufschlagErforderlichArt6Abs1 : Option Bool
  bewusstAlternativTarifGewaehltArt8Abs2 : Bool
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Dienstequalität beim Roaming (Art. 4 Abs. 2, ErwG 27, 35). -/
structure DienstqualitaetLageArt4Abs2 where
  roamingFall : EndkundenRoamingFall
  heimatGeneration : NetzGeneration
  besuchtesNetzVerfuegbareGeneration : NetzGeneration
  angeboteneRoamingGeneration : NetzGeneration
  heimatMaxGeschwindigkeitMbps : Nat
  besuchtesNetzMaxGeschwindigkeitMbps : Nat
  angeboteneRoamingGeschwindigkeitMbps : Nat
  /-- Kommerzielle Drosselung zur Verringerung des Roamingvolumens (ErwG 27 Satz 7: verboten). -/
  kommerzielleDrosselung : Bool
  /-- ErwG 27 Satz 6: Nicht vergleichbarer Ausbau neuer Netzgenerationen während Übergangsphase. -/
  ausbauUebergangsAusnahme : Option Bool
  /-- ErwG 35: Externe Faktoren außerhalb der Kontrolle des Roaminganbieters (z. B. Topografie). -/
  externeTechnischeFaktoren : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2 UAbs. 1 i. V. m. ErwG 27: Entspricht die angebotene Dienstequalität beim Roaming
    dem Verbot weniger vorteilhafter Bedingungen?
    * Die geschuldete Mindest-Netzgeneration ist `min(Heimat, besuchtes Netz)`.
    * Die geschuldete Mindest-Höchstgeschwindigkeit ist `min(Heimat, besuchtes Netz)` (ErwG 27).
    * Kommerzielle Drosselung (z. B. künstliche Herabstufung von 5G auf 4G oder Bandbreitenbremse)
      verstößt stets gegen Art. 4 Abs. 2 (`.nein`). -/
def dienstqualitaetKonformArt4Abs2 (d : DienstqualitaetLageArt4Abs2) : Ergebnis :=
  if !istRegulierterEndkundenRoamingdienst d.roamingFall then
    .offen
  else if d.kommerzielleDrosselung then
    .nein
  else
    let erwarteteGen := min d.heimatGeneration.rang d.besuchtesNetzVerfuegbareGeneration.rang
    let erwarteteSpeed := min d.heimatMaxGeschwindigkeitMbps d.besuchtesNetzMaxGeschwindigkeitMbps
    let genPruefung : Ergebnis :=
      if d.angeboteneRoamingGeneration.rang ≥ erwarteteGen then
        .ja
      else
        vonOption d.ausbauUebergangsAusnahme
    let speedPruefung : Ergebnis :=
      if d.angeboteneRoamingGeschwindigkeitMbps ≥ erwarteteSpeed then
        .ja
      else
        vonOption d.externeTechnischeFaktoren
    ergebnisUnd genPruefung speedPruefung

/-- Art. 4 Abs. 2 UAbs. 2: Vermeidung unangemessener Verzögerungen beim Netzwechsel an
    Binnengrenzen innerhalb der Union (`unangemesseneVerzoegerung = none` → `.offen`). -/
def grenzuebergangNetzwechselKonformArt4Abs2 (unangemesseneVerzoegerung : Option Bool) : Ergebnis :=
  ergebnisNicht (vonOption unangemesseneVerzoegerung)

/-! ## 4. Fair-Use-Politik (Art. 5) und Tragfähigkeitsmechanismus (Art. 6–7) -/

/-- Sachverhalt zur Prüfung der Zulässigkeit eines Fair-Use-Aufschlags (Art. 5, ErwG 28). -/
structure FairUseLageArt5 where
  fupImVertragVereinbart : Bool
  /-- Dient die Fair-Use-Regelung dem gesetzlichen Zweck der Vermeidung zweckwidriger oder
      missbräuchlicher Nutzung (Art. 5 Abs. 1 UAbs. 1, ErwG 28 — Wirksamkeitsvoraussetzung der
      FUP, nicht individueller Missbrauchsnachweis im Einzelfall)? -/
  fupDientMissbrauchsvermeidung : Option Bool
  /-- Entspricht das zugestandene Nutzungsvolumen den Inlandstarifen des Kunden (Art. 5 Abs. 1 UAbs. 2)? -/
  umfangEntsprichtInlandstarif : Option Bool
  /-- Hat der Roamingkunde die Grenzen einer wirksamen Fair-Use-Regelung überschritten
      (Art. 5 Abs. 2 — z. B. Volumengrenze bei offenen Datenpaketen, auch ohne individuellen Missbrauch)? -/
  fupGrenzeUeberschritten : Option Bool
  /-- ErwG 28: Hat der Kunde wegen höherer Gewalt (z. B. Pandemie, Grenzschließung,
      Naturkatastrophe) eine angemessene Verlängerung beantragt? -/
  antragVerlaengerungHoehereGewalt : Bool
  hoehereGewaltBegruendet : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1–2 i. V. m. ErwG 28: Darf der Roaminganbieter wegen Überschreitung einer
    wirksamen Fair-Use-Politik einen Aufschlag nach Art. 8 erheben?
    * Die Vermeidung zweckwidriger oder missbräuchlicher Nutzung (Art. 5 Abs. 1 UAbs. 1) ist
      Zweck- und Wirksamkeitsvoraussetzung der FUP selbst; den Aufschlag nach Art. 5 Abs. 2
      löst bereits die Überschreitung der Fair-Use-Grenze (`fupGrenzeUeberschritten`) aus. -/
def fairUseAufschlagZulaessigArt5 (f : FairUseLageArt5) : Ergebnis :=
  if !f.fupImVertragVereinbart then
    .nein
  else
    let fupWirksam :=
      ergebnisUnd (vonOption f.fupDientMissbrauchsvermeidung)
                  (vonOption f.umfangEntsprichtInlandstarif)
    let basis := ergebnisUnd fupWirksam (vonOption f.fupGrenzeUeberschritten)
    if !f.antragVerlaengerungHoehereGewalt then
      basis
    else
      -- Begründeter Antrag wegen höherer Gewalt sperrt den Fair-Use-Aufschlag (ErwG 28).
      ergebnisUnd basis (ergebnisNicht (vonOption f.hoehereGewaltBegruendet))

/-- Art. 6 Abs. 4 Satz 1: Regelfrist für die Genehmigung durch die nationale Regulierungsbehörde
    (`1` Monat ab Antragseingang). -/
def fristNrbTragfaehigkeitRegelMonateArt6Abs4 : Nat := 1

/-- Art. 6 Abs. 4 Satz 2: Verlängerungsfrist bei offensichtlich unbegründetem Antrag oder
    ungenügenden Informationen (weitere `2` Monate). -/
def fristNrbTragfaehigkeitZusatzMonateArt6Abs4 : Nat := 2

/-- Art. 6 Abs. 4: Gesamthöchstfrist für die endgültige Entscheidung (`1 + 2 = 3` Monate). -/
def fristNrbTragfaehigkeitGesamtMonateArt6Abs4 : Nat :=
  fristNrbTragfaehigkeitRegelMonateArt6Abs4 + fristNrbTragfaehigkeitZusatzMonateArt6Abs4

/-- Art. 6 Abs. 2 Satz 2: Aktualisierungs- und Vorlageintervall des Roaminganbieters (`12` Monate). -/
def aktualisierungsIntervallMonateArt6Abs2 : Nat := 12

/-- Sachverhalt eines Antrags auf Tragfähigkeits-Ausnahmegenehmigung (Art. 6 Abs. 1–4). -/
structure TragfaehigkeitsAntragArt6 where
  /-- Gesamte tatsächliche und veranschlagte Kosten der Bereitstellung regulierter Roamingdienste
      (in Euro). -/
  gesamtkostenEuro : Nat
  /-- Gesamte tatsächliche und veranschlagte Einnahmen aus regulierten Roamingdiensten (in Euro). -/
  gesamteinnahmenEuro : Nat
  /-- Bestimmte und außergewöhnliche Umstände mit Gefährdung der Tragfähigkeit des inländischen
      Entgeltmodells auf Grundlage objektiver anbieterspezifischer Faktoren (Art. 6 Abs. 1, 3). -/
  aussergewoehnlicheUmstaendeUndGefaehrdung : Option Bool
  /-- Ist der beantragte Aufschlag auf das zur Kostendeckung erforderliche Maß begrenzt (Art. 6 Abs. 1 Satz 2)? -/
  aufschlagNurZurKostendeckungErforderlich : Option Bool
  /-- Antrag offensichtlich unbegründet oder mit ungenügenden Informationen (Art. 6 Abs. 4)? -/
  offensichtlichUnbegruendetOderUngenuegend : Bool
  /-- Wurde dem Roaminganbieter im verlängerten Verfahren Gehör gewährt (Art. 6 Abs. 4 Satz 2)? -/
  gehoerGewaehrt : Bool
  /-- Monate seit der letzten Informationsvorlage (Art. 6 Abs. 2 Satz 2: Aktualisierung alle 12 Monate). -/
  monateSeitLetzterVorlage : Nat
deriving DecidableEq, Repr

/-- Art. 6 Abs. 4: Maßgebliche Entscheidungsfrist der nationalen Regulierungsbehörde in Monaten
    (`1` Monat im Regelfall, `3` Monate bei offensichtlicher Unbegründetheit oder ungenügenden
    Informationen). -/
def tragfaehigkeitsPrueffristMonateArt6Abs4 (a : TragfaehigkeitsAntragArt6) : Nat :=
  if a.offensichtlichUnbegruendetOderUngenuegend then
    fristNrbTragfaehigkeitGesamtMonateArt6Abs4
  else
    fristNrbTragfaehigkeitRegelMonateArt6Abs4

/-- Art. 6 Abs. 2 Satz 2: Liegt die Aktualisierung noch innerhalb des `12`-Monats-Intervalls? -/
def tragfaehigkeitsAktualisierungFristgerechtArt6Abs2 (monateSeitVorlage : Nat) : Bool :=
  monateSeitVorlage ≤ aktualisierungsIntervallMonateArt6Abs2

/-- Art. 6 Abs. 1–4: Sind die materiellen und verfahrensrechtlichen Voraussetzungen für eine
    Genehmigung des Tragfähigkeitsaufschlags erfüllt?
    * Ohne Kostendeckungsdefizit (`gesamtkostenEuro ≤ gesamteinnahmenEuro`) liegt kein
      Tragfähigkeitsfall vor (`.nein`).
    * Bei Überschreitung des 12-Monats-Aktualisierungsintervalls (`.nein`).
    * Bei offensichtlich unbegründetem/ungenügendem Antrag ohne Gewährung rechtlichen Gehörs
      darf keine abschließende Ablehnung/Änderung ergehen; eine Genehmigung ist jedenfalls ausgeschlossen. -/
def tragfaehigkeitsGenehmigungVoraussetzungenArt6 (a : TragfaehigkeitsAntragArt6) : Ergebnis :=
  if a.gesamtkostenEuro ≤ a.gesamteinnahmenEuro then
    .nein
  else if !tragfaehigkeitsAktualisierungFristgerechtArt6Abs2 a.monateSeitLetzterVorlage then
    .nein
  else if a.offensichtlichUnbegruendetOderUngenuegend && !a.gehoerGewaehrt then
    .offen
  else
    ergebnisUnd (vonOption a.aussergewoehnlicheUmstaendeUndGefaehrdung)
                (vonOption a.aufschlagNurZurKostendeckungErforderlich)

/-! ## 5. Deckelung zulässiger Endkundenaufschläge, Taktung und alternative Tarife (Art. 8) -/

/-- Lesart zum fehlerhaften Binnenverweis in Art. 8 Abs. 1 UAbs. 1 Buchst. a auf „Artikel 9 Absatz 2“
    (statt Artikel 9 Absatz 1) — einheitlich in DE, EN und FR. -/
inductive LesartArt8VerweisArt9 where
  /-- Teleologische Auslegung über den ausdrücklichen Rückverweis „gemäß Absatz 1“ in Art. 9 Abs. 2:
      Maßgeblich ist der Höchstbetrag des Art. 9 Abs. 1 (`0,022` / `0,019 EUR/Min`). -/
  | teleologischUeberRueckverweisArt9Abs1
  /-- Strenger isolierter Wortlaut des Art. 9 Abs. 2, der selbst keinen Euro-Betrag enthält. -/
  | strengerWortlautOhneBetrag
deriving DecidableEq, Repr

/-- Lesart zum Verweis in Art. 8 Abs. 1 UAbs. 4 Satz 5 für pro Einheit abgerechnete MMS auf das
    (in VO (EU) 2022/612 abgeschaffte, vgl. ErwG 32) „Endkunden-Roaminghöchstentgelt für regulierte
    Datenroamingdienste gemäß Unterabsatz 1“. -/
inductive LesartArt8MmsEinheitsdeckel where
  /-- Ehrliche Abbildung der Verweisungs- und Dimensionslücke (Einheit vs. Gigabyte-Aufschlag):
      Ergebnis `.offen`. -/
  | wortlautLueckeNachStreichung
  /-- Hilfsweise Prüfung gegen den numerischen Daten-Vorleistungsaufschlagsdeckel (in Cent pro GB
      als Obergrenze je MMS-Einheit). -/
  | analogVorleistungsDeckelProGb
deriving DecidableEq, Repr

/-- Delegierte VO (EU) 2021/654 i. V. m. Art. 8 Abs. 1 UAbs. 1 Buchst. b und ErwG 33:
    Unionsweit einheitliches maximales Mobilfunkzustellungsentgelt in **Hundertstel-Cent**
    (`0,0001 EUR/Min`) für die Deckelung zulässiger Aufschläge auf **eingehende** regulierte
    Roaminganrufe:
    * 2022 (`20220701`–`20221231`): `0,55 Cent` = `55` Hundertstel-Cent (`0,0055 EUR/Min`)
    * 2023 (`20230101`–`20231231`): `0,40 Cent` = `40` Hundertstel-Cent (`0,0040 EUR/Min`)
    * ab 2024 (`20240101`–`20320630`): `0,20 Cent` = `20` Hundertstel-Cent (`0,0020 EUR/Min`) -/
def maxAufschlagEingehenderAnrufHundertstelCentArt8Abs1b (datum : DatumZahl) : Option Nat :=
  if !verordnungInKraft datum then
    none
  else if datum ≤ 20221231 then
    some 55
  else if datum ≤ 20231231 then
    some 40
  else
    some 20

/-- Art. 8 Abs. 1 UAbs. 1 Buchst. a: Prüfung eines Endkundenaufschlags (ohne MwSt.) für abgehende
    Sprachanrufe (in Milli-EUR/Min = `0,001 EUR/Min`) gegen die Vorleistungsobergrenze (`22` bis
    Ende 2024, `19` ab 1. 1. 2025). -/
def sprachAufschlagZulaessigArt8Abs1a
    (lesart : LesartArt8VerweisArt9) (datum : DatumZahl) (aufschlagMilliEurProMin : Nat) : Ergebnis :=
  if !verordnungInKraft datum then
    .offen
  else
    match lesart with
    | .strengerWortlautOhneBetrag => .offen
    | .teleologischUeberRueckverweisArt9Abs1 =>
      let obergrenze := if datum ≤ 20241231 then 22 else 19
      vonBool (aufschlagMilliEurProMin ≤ obergrenze)

/-- Art. 8 Abs. 1 UAbs. 1 Buchst. a i. V. m. Art. 10 Abs. 1: Prüfung eines Endkundenaufschlags
    (ohne MwSt.) für abgehende regulierte SMS-Roamingnachrichten (in Milli-EUR/SMS = `0,001 EUR`):
    `4` bis Ende 2024, `3` ab 1. 1. 2025. -/
def smsAufschlagZulaessigArt8Abs1a
    (datum : DatumZahl) (aufschlagMilliEurProSms : Nat) : Ergebnis :=
  if !verordnungInKraft datum then
    .offen
  else
    let obergrenze := if datum ≤ 20241231 then 4 else 3
    vonBool (aufschlagMilliEurProSms ≤ obergrenze)

/-- Art. 8 Abs. 1 UAbs. 1 Buchst. a i. V. m. Art. 11 Abs. 1: Prüfung eines Endkundenaufschlags
    (ohne MwSt.) für regulierte Datenroamingdienste (in Cent/GB = `0,01 EUR/GB`):
    `200` (2022), `180` (2023), `155` (2024), `130` (2025), `110` (2026), `100` (ab 2027). -/
def datenAufschlagZulaessigArt8Abs1a
    (datum : DatumZahl) (aufschlagCentProGb : Nat) : Ergebnis :=
  if !verordnungInKraft datum then
    .offen
  else
    let obergrenze :=
      if datum ≤ 20221231 then 200
      else if datum ≤ 20231231 then 180
      else if datum ≤ 20241231 then 155
      else if datum ≤ 20251231 then 130
      else if datum ≤ 20261231 then 110
      else 100
    vonBool (aufschlagCentProGb ≤ obergrenze)

/-- Art. 8 Abs. 1 UAbs. 1 Buchst. b: Prüfung eines Endkundenaufschlags (ohne MwSt.) für eingehende
    regulierte Roaminganrufe (in Hundertstel-Cent/Min = `0,0001 EUR/Min`). -/
def eingehenderAnrufAufschlagZulaessigArt8Abs1b
    (datum : DatumZahl) (aufschlagHundertstelCentProMin : Nat) : Ergebnis :=
  match maxAufschlagEingehenderAnrufHundertstelCentArt8Abs1b datum with
  | none => .offen
  | some obergrenze => vonBool (aufschlagHundertstelCentProMin ≤ obergrenze)

/-- Art. 8 Abs. 1 UAbs. 4 Satz 5: Prüfung eines Endkundenentgelts pro MMS-Einheit (in Cent) unter
    den beiden Lesarten der Verweisungslücke. -/
def mmsEinheitsentgeltZulaessigArt8Abs1Uabs4
    (lesart : LesartArt8MmsEinheitsdeckel) (datum : DatumZahl) (entgeltCentProMms : Nat) : Ergebnis :=
  if !verordnungInKraft datum then
    .offen
  else
    match lesart with
    | .wortlautLueckeNachStreichung => .offen
    | .analogVorleistungsDeckelProGb =>
      datenAufschlagZulaessigArt8Abs1a datum entgeltCentProMms

/-- Art. 8 Abs. 1 UAbs. 1 Buchst. a–b, UAbs. 3–4: Dienstspezifische Deckelprüfung eines
    Endkundenaufschlags (ohne MwSt.) in der jeweiligen gesetzlichen Bezugseinheit. -/
def aufschlagDeckelKonformArt8
    (lesartArt9 : LesartArt8VerweisArt9)
    (lesartMms : LesartArt8MmsEinheitsdeckel)
    (datum : DatumZahl)
    (dienst : RoamingDienstArt)
    (aufschlagJeEinheit : Nat) : Ergebnis :=
  match dienst with
  | .sprachAnrufAbgehend => sprachAufschlagZulaessigArt8Abs1a lesartArt9 datum aufschlagJeEinheit
  | .sprachAnrufAnkommend => eingehenderAnrufAufschlagZulaessigArt8Abs1b datum aufschlagJeEinheit
  | .smsAbgehend => smsAufschlagZulaessigArt8Abs1a datum aufschlagJeEinheit
  | .daten => datenAufschlagZulaessigArt8Abs1a datum aufschlagJeEinheit
  | .mms => mmsEinheitsentgeltZulaessigArt8Abs1Uabs4 lesartMms datum aufschlagJeEinheit
  | .smsAnkommend | .voicemailEingehend => vonBool (aufschlagJeEinheit == 0)

/-- Art. 4 Abs. 1 i. V. m. Art. 5 Abs. 2, Art. 6 Abs. 1 Satz 2 und Art. 8 Abs. 1–2:
    Gesamtprüfung, ob das erhobene Endkunden-Zusatzentgelt bzw. allgemeine Auslandsnutzungsentgelt
    nach RLAH zulässig ist.
    * Außerhalb der Geltungsdauer (`20220701`–`20320630`) oder außerhalb regulierter
      Endkunden-Roamingdienste (z. B. Schiff/Flugzeug oder Drittstaat) greift Art. 4 Abs. 1 nicht
      (`.offen`).
    * Eingehende regulierte SMS- und Voice-Mail-Nachrichten dürfen nach Art. 8 Abs. 1 UAbs. 3
      **niemals** mit einem Aufschlag belegt werden (außerhalb bewusster Alternativtarifwahl).
    * Ein allgemeines Entgelt für die Nutzung von Endgeräten oder Diensten im Ausland ist ohne
      bewusste Alternativtarifwahl stets unzulässig (Art. 4 Abs. 1).
    * Bei Überschreitung der Fair-Use-Grenze (Art. 5 Abs. 2) ist ein Aufschlag nur zulässig, wenn
      er zugleich den dienstspezifischen Höchstbetrag des Art. 8 Abs. 1 (`aufschlagDeckelKonformArt8`)
      einhält!
    * Bei aktiver Tragfähigkeitsgenehmigung (Art. 6 Abs. 1 Satz 2) ist ein Aufschlag nur in dem
      zur Kostendeckung erforderlichen Umfang zulässig (`tragfaehigkeitsAufschlagErforderlichArt6Abs1`,
      als `Option Bool` ehrlich `.offen` bei `none`). -/
def rlahEntgeltZulaessigArt4Abs1
    (lesartArt9 : LesartArt8VerweisArt9)
    (lesartMms : LesartArt8MmsEinheitsdeckel)
    (datum : DatumZahl)
    (l : RlahEntgeltLageArt4Abs1) : Ergebnis :=
  if !verordnungInKraft datum || !istRegulierterEndkundenRoamingdienst l.roamingFall then
    .offen
  else if l.bewusstAlternativTarifGewaehltArt8Abs2 then
    .ja
  else if l.allgemeinesAuslandsEntgeltMilliEur > 0 then
    .nein
  else if l.aufgeschlagenesEntgeltJeEinheit == 0 then
    .ja
  else
    match l.roamingFall.dienst with
    | .smsAnkommend | .voicemailEingehend => .nein
    | dienst =>
      let fairUseZulaessig :=
        ergebnisUnd (vonOption l.fairUseGrenzeUeberschritten)
          (aufschlagDeckelKonformArt8 lesartArt9 lesartMms datum dienst
            l.aufgeschlagenesEntgeltJeEinheit)
      let tragfaehigkeitZulaessig :=
        if l.tragfaehigkeitsGenehmigungAktiv then
          vonOption l.tragfaehigkeitsAufschlagErforderlichArt6Abs1
        else
          .nein
      ergebnisOder fairUseZulaessig tragfaehigkeitZulaessig

/-- Art. 8 Abs. 1 UAbs. 4 Satz 2: Höchstzulässige anfängliche Mindestabrechnungsdauer auf der
    Endkundenebene für **abgehende** Roaminganrufe (`30` Sekunden). -/
def maxMindestabrechnungEndkundenSekundenArt8 : Nat := 30

/-- Art. 8 Abs. 1 UAbs. 4 Satz 1–2: Ist eine Endkunden-Taktungsregel für regulierte Roaminganrufe
    zulässig?
    * **Abgehende Anrufe:** sekundengenau nach einer anfänglichen Mindestabrechnungsdauer von
      höchstens `30` Sekunden (`≤ 30`).
    * **Eingehende Anrufe:** zwingend ab der 1. Sekunde sekundengenau (Mindestabrechnungsdauer `≤ 1`
      bzw. `0`; eine 30-Sekunden-Mindestabrechnung ist für eingehende Anrufe unzulässig!). -/
def endkundenAnrufTaktungZulaessigArt8Abs1
    (abgehend : Bool) (sekundengenauDanach : Bool) (mindestabrechnungSekunden : Nat) : Bool :=
  if !sekundengenauDanach then
    false
  else if abgehend then
    mindestabrechnungSekunden ≤ maxMindestabrechnungEndkundenSekundenArt8
  else
    mindestabrechnungSekunden ≤ 1

/-- Art. 8 Abs. 2 UAbs. 3 Satz 2: Frist für den entgeltfreien Tarifwechsel (`1` Arbeitstag). -/
def fristTarifwechselArbeitstageArt8Abs2 : Nat := 1

/-- Art. 8 Abs. 2 UAbs. 3 Satz 3: Zulässige Höchstdauer einer Mindestwirksamkeitsfrist vor einem
    Tarifwechsel (`2` Monate). -/
def maxAufschubTarifwechselMonateArt8Abs2 : Nat := 2

/-- Sachverhalt eines Wechsels zu oder von einem alternativen Roamingtarif (Art. 8 Abs. 2). -/
structure AlternativTarifWechselArt8Abs2 where
  bewussteWahlDesKunden : Bool
  hinweisAufVerloreneRoamingvorteileErfolgt : Bool
  wechselEntgeltfrei : Bool
  wechselDauerArbeitstage : Nat
  keineEinschraenkungSonstigerVertragselemente : Bool
  geforderteMindestlaufzeitVorTarifMonate : Nat
deriving DecidableEq, Repr

/-- Art. 8 Abs. 2: Ist die Gestaltung eines alternativen Roamingtarifs bzw. Tarifwechsels konform? -/
def alternativTarifWechselKonformArt8Abs2 (w : AlternativTarifWechselArt8Abs2) : Bool :=
  w.bewussteWahlDesKunden &&
  w.hinweisAufVerloreneRoamingvorteileErfolgt &&
  w.wechselEntgeltfrei &&
  w.wechselDauerArbeitstage ≤ fristTarifwechselArbeitstageArt8Abs2 &&
  w.keineEinschraenkungSonstigerVertragselemente &&
  w.geforderteMindestlaufzeitVorTarifMonate ≤ maxAufschubTarifwechselMonateArt8Abs2

/-! ## Beweise, Grenzfälle und Struktursätze (Art. 1–8) -/

/-- Art. 2 Abs. 2 Buchst. d, f, g, j: Abgrenzung regulierter Endkunden-Roamingdienste —
    terrestrisches EU-Nachbarnetz vs. Inlandsnetz, Schiff/Flugzeug, Drittstaat, Drittstaats-
    Gegenstelle sowie Gleichstellung von Verbrauchern und Geschäftskunden. -/
theorem art2_regulierter_roamingdienst_abgrenzung :
    let basis : EndkundenRoamingFall :=
      { heimatMitgliedstaat := .DE
        genutztesNetz := .terrestrischEU .FR
        vertragErmoeglichtUnionsweitesRoaming := true
        dienst := .daten
        gegenstelleInDerUnion := true
        kunde := .verbraucher
        kontext := .voruebergehendeReise }
    -- Reguläres EU-terrestrisches Roaming (Verbraucher und Geschäftskunden gleichgestellt)
    istRegulierterEndkundenRoamingdienst basis = true ∧
    istRegulierterEndkundenRoamingdienst { basis with kunde := .geschaeftskunde } = true ∧
    istRegulierterEndkundenRoamingdienst { basis with kontext := .maschineZuMaschine } = true ∧
    -- Inlandsnetz (selber Mitgliedstaat): kein Roaming
    istRegulierterEndkundenRoamingdienst { basis with genutztesNetz := .terrestrischEU .DE } = false ∧
    -- Nicht-terrestrisches Netz (Schiff/Flugzeug): kein besuchtes Netz, kein RLAH!
    istRegulierterEndkundenRoamingdienst { basis with genutztesNetz := .nichtTerrestrischSchiffOderFlugzeug } = false ∧
    -- Drittstaat außerhalb der EU: kein regulierter Roamingdienst
    istRegulierterEndkundenRoamingdienst { basis with genutztesNetz := .drittstaatAusserhalbEU } = false ∧
    -- Anruf aus EU-Besuchsnetz in Drittstaat: kein regulierter Roaminganruf (Art. 2 Abs. 2 Buchst. g)
    istRegulierterEndkundenRoamingdienst
      { basis with dienst := .sprachAnrufAbgehend, gegenstelleInDerUnion := false } = false ∧
    -- Datenroaming im EU-Besuchsnetz unabhängig von gegenstelleInDerUnion reguliert
    istRegulierterEndkundenRoamingdienst
      { basis with dienst := .daten, gegenstelleInDerUnion := false } = true := by
  decide

/-- Art. 3 Abs. 1–3, 6: Vorleistungszugang — Verbot kommerzieller Ablehnung, technische
    Machbarkeit / Netzintegrität, M2M-Regel sowie NRB-Vorabgenehmigungspflicht bei Kündigung. -/
theorem art3_vorleistungszugang_und_kuendigung :
    let okAntrag : VorleistungsZugangsAntragArt3 :=
      { angemessenerAntrag := some true
        technischMachbarImBesuchtenNetz := some true
        netzintegritaetGewaehrleistet := some true
        ablehnungAusKommerziellenGruenden := false
        dauerhaftesM2mRoamingOhneVereinbarung := false }
    vorleistungszugangPflichtArt3 okAntrag = .ja ∧
    -- Kommerzielle Ablehnung stets rechtswidrig (Art. 3 Abs. 2 Satz 2)
    vorleistungsAblehnungRechtmaessigArt3Abs2
      { okAntrag with ablehnungAusKommerziellenGruenden := true } = .nein ∧
    -- Technische Unmachbarkeit schließt Pflicht aus und rechtfertigt Ablehnung
    vorleistungszugangPflichtArt3
      { okAntrag with technischMachbarImBesuchtenNetz := some false } = .nein ∧
    vorleistungsAblehnungRechtmaessigArt3Abs2
      { okAntrag with technischMachbarImBesuchtenNetz := some false } = .ja ∧
    -- Ungeklärte technische Machbarkeit → ehrlich .offen
    vorleistungszugangPflichtArt3
      { okAntrag with technischMachbarImBesuchtenNetz := none } = .offen ∧
    -- Dauerhaftes M2M-Roaming ohne kommerzielle Vereinbarung nicht erzwingbar (ErwG 21)
    vorleistungszugangPflichtArt3
      { okAntrag with dauerhaftesM2mRoamingOhneVereinbarung := true } = .nein ∧
    -- Kündigung ohne vorherige NRB-Genehmigung unzulässig (Art. 3 Abs. 6 UAbs. 5)
    vorleistungsKuendigungZulaessigArt3Abs6
      { imStandardangebotVorgesehen := true
        objektiveKriterienDauerhaftOderMissbraeuchlich := some true
        heimatnetzbetreiberBenachrichtigt := true
        wenigerStrengeMassnahmenAusgeschoepft := some true
        nrbVorabGenehmigungErteilt := false
        gerekKonsultiert := false
        gerekStellungnahmeAbgewartet := false } = .nein ∧
    -- Kündigung mit NRB-Genehmigung und GEREK-Abwarten zulässig
    vorleistungsKuendigungZulaessigArt3Abs6
      { imStandardangebotVorgesehen := true
        objektiveKriterienDauerhaftOderMissbraeuchlich := some true
        heimatnetzbetreiberBenachrichtigt := true
        wenigerStrengeMassnahmenAusgeschoepft := some true
        nrbVorabGenehmigungErteilt := true
        gerekKonsultiert := true
        gerekStellungnahmeAbgewartet := true } = .ja ∧
    -- Konsultiertes GEREK nicht abgewartet → .nein (Art. 3 Abs. 6 UAbs. 8)
    vorleistungsKuendigungZulaessigArt3Abs6
      { imStandardangebotVorgesehen := true
        objektiveKriterienDauerhaftOderMissbraeuchlich := some true
        heimatnetzbetreiberBenachrichtigt := true
        wenigerStrengeMassnahmenAusgeschoepft := some true
        nrbVorabGenehmigungErteilt := true
        gerekKonsultiert := true
        gerekStellungnahmeAbgewartet := false } = .nein := by
  decide

/-- Art. 4 Abs. 1–2 i. V. m. Art. 5, 6 und 8: RLAH-Entgeltgleichheit, Deckelung zulässiger
    Fair-Use-Aufschläge gegen die Art.-8-Höchstbeträge (alle Dienste beidseitig, einschl.
    1 000 EUR Überhöhung), Art.-6-Kostendeckungsgrenze (`Option Bool`), absolutes Aufschlagsverbot
    für eingehende SMS/Voicemail sowie Verbot künstlicher Herabstufung von 5G auf 4G. -/
theorem art4_rlah_und_dienstqualitaet_4g_5g :
    let fall : EndkundenRoamingFall :=
      { heimatMitgliedstaat := .DE
        genutztesNetz := .terrestrischEU .IT
        vertragErmoeglichtUnionsweitesRoaming := true
        dienst := .daten
        gegenstelleInDerUnion := true
        kunde := .verbraucher
        kontext := .voruebergehendeReise }
    let rlahPruefe :=
      rlahEntgeltZulaessigArt4Abs1
        .teleologischUeberRueckverweisArt9Abs1 .wortlautLueckeNachStreichung 20260601
    -- RLAH: ohne Aufschlag zulässig, mit Aufschlag ohne FUP/Art. 6 unzulässig
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 0
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .ja ∧
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 10
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    -- Fair Use überschritten, aber Aufschlag über Art.-8-Deckel (z. B. 1 000 EUR/GB = 100 000 Cent/GB) → .nein!
    -- Beidseitiger Datendeckel 2026 (110 vs. 111 Cent/GB)
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 100000
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 110
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .ja ∧
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 111
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    -- Beidseitiger Sprach-, Eingehend- und SMS-Deckel 2026 in rlahEntgeltZulaessigArt4Abs1:
    rlahPruefe
      { roamingFall := { fall with dienst := .sprachAnrufAbgehend }
        aufgeschlagenesEntgeltJeEinheit := 19
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .ja ∧
    rlahPruefe
      { roamingFall := { fall with dienst := .sprachAnrufAbgehend }
        aufgeschlagenesEntgeltJeEinheit := 20
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    rlahPruefe
      { roamingFall := { fall with dienst := .sprachAnrufAnkommend }
        aufgeschlagenesEntgeltJeEinheit := 20
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .ja ∧
    rlahPruefe
      { roamingFall := { fall with dienst := .sprachAnrufAnkommend }
        aufgeschlagenesEntgeltJeEinheit := 21
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    rlahPruefe
      { roamingFall := { fall with dienst := .smsAbgehend }
        aufgeschlagenesEntgeltJeEinheit := 3
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .ja ∧
    rlahPruefe
      { roamingFall := { fall with dienst := .smsAbgehend }
        aufgeschlagenesEntgeltJeEinheit := 4
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    -- Art. 6 Abs. 1 Satz 2: Tragfähigkeitsaufschlag ehrlich dreiwertig (some true / some false / none)
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 50
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := true
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := some true
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .ja ∧
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 100000
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := true
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := some false
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    rlahPruefe
      { roamingFall := fall, aufgeschlagenesEntgeltJeEinheit := 50
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := true
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .offen ∧
    -- Eingehende SMS: Aufschlag auch bei Tragfähigkeitsgenehmigung verboten (Art. 8 Abs. 1 UAbs. 3)
    rlahPruefe
      { roamingFall := { fall with dienst := .smsAnkommend }
        aufgeschlagenesEntgeltJeEinheit := 1
        allgemeinesAuslandsEntgeltMilliEur := 0, fairUseGrenzeUeberschritten := some true
        tragfaehigkeitsGenehmigungAktiv := true
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := some true
        bewusstAlternativTarifGewaehltArt8Abs2 := false } = .nein ∧
    -- 5G-Heimat + 5G-Besuchsnetz + 5G bereitgestellt (300 Mbps) → konform (.ja)
    dienstqualitaetKonformArt4Abs2
      { roamingFall := fall, heimatGeneration := .g5, besuchtesNetzVerfuegbareGeneration := .g5
        angeboteneRoamingGeneration := .g5, heimatMaxGeschwindigkeitMbps := 300
        besuchtesNetzMaxGeschwindigkeitMbps := 300, angeboteneRoamingGeschwindigkeitMbps := 300
        kommerzielleDrosselung := false, ausbauUebergangsAusnahme := some false
        externeTechnischeFaktoren := some false } = .ja ∧
    -- 5G-Heimat + 5G-Besuchsnetz → künstliche Herabstufung auf 4G ohne Ausnahme verboten (.nein)!
    dienstqualitaetKonformArt4Abs2
      { roamingFall := fall, heimatGeneration := .g5, besuchtesNetzVerfuegbareGeneration := .g5
        angeboteneRoamingGeneration := .g4, heimatMaxGeschwindigkeitMbps := 300
        besuchtesNetzMaxGeschwindigkeitMbps := 300, angeboteneRoamingGeschwindigkeitMbps := 100
        kommerzielleDrosselung := false, ausbauUebergangsAusnahme := some false
        externeTechnischeFaktoren := some false } = .nein ∧
    -- 5G-Heimat + nur 4G im Besuchsnetz verfügbar → 4G im Besuchsnetz konform (.ja)!
    dienstqualitaetKonformArt4Abs2
      { roamingFall := fall, heimatGeneration := .g5, besuchtesNetzVerfuegbareGeneration := .g4
        angeboteneRoamingGeneration := .g4, heimatMaxGeschwindigkeitMbps := 300
        besuchtesNetzMaxGeschwindigkeitMbps := 100, angeboteneRoamingGeschwindigkeitMbps := 100
        kommerzielleDrosselung := false, ausbauUebergangsAusnahme := some false
        externeTechnischeFaktoren := some false } = .ja ∧
    -- Kommerzielle Bandbreitendrosselung (ErwG 27) stets verboten (.nein)
    dienstqualitaetKonformArt4Abs2
      { roamingFall := fall, heimatGeneration := .g4, besuchtesNetzVerfuegbareGeneration := .g4
        angeboteneRoamingGeneration := .g4, heimatMaxGeschwindigkeitMbps := 100
        besuchtesNetzMaxGeschwindigkeitMbps := 100, angeboteneRoamingGeschwindigkeitMbps := 100
        kommerzielleDrosselung := true, ausbauUebergangsAusnahme := some true
        externeTechnischeFaktoren := some true } = .nein ∧
    -- Ungeklärte externe Faktoren bei geringerer Geschwindigkeit → ehrlich .offen
    dienstqualitaetKonformArt4Abs2
      { roamingFall := fall, heimatGeneration := .g4, besuchtesNetzVerfuegbareGeneration := .g4
        angeboteneRoamingGeneration := .g4, heimatMaxGeschwindigkeitMbps := 100
        besuchtesNetzMaxGeschwindigkeitMbps := 100, angeboteneRoamingGeschwindigkeitMbps := 50
        kommerzielleDrosselung := false, ausbauUebergangsAusnahme := some false
        externeTechnischeFaktoren := none } = .offen := by
  decide

/-- Art. 5–6: Fair-Use-Politik (Aufschlagsauslöser ist FUP-Grenzüberschreitung nach Art. 5 Abs. 2
    bei zweckkonformer FUP, ohne individuellen Missbrauchsnachweis; Sperre bei höherer Gewalt nach
    ErwG 28) und Tragfähigkeitsmechanismus (1-Monat-Regelfrist vs. 3-Monate-Verlängerung,
    12-Monats-Grenze). -/
theorem art5_art6_fair_use_und_tragfaehigkeit :
    -- Fair Use: ohne vertragliche FUP unzulässig
    fairUseAufschlagZulaessigArt5
      { fupImVertragVereinbart := false, fupDientMissbrauchsvermeidung := some true
        umfangEntsprichtInlandstarif := some true, fupGrenzeUeberschritten := some true
        antragVerlaengerungHoehereGewalt := false, hoehereGewaltBegruendet := none } = .nein ∧
    -- Wirksame FUP + Volumengrenze überschritten (auch ohne individuellen Missbrauch!) → .ja
    fairUseAufschlagZulaessigArt5
      { fupImVertragVereinbart := true, fupDientMissbrauchsvermeidung := some true
        umfangEntsprichtInlandstarif := some true, fupGrenzeUeberschritten := some true
        antragVerlaengerungHoehereGewalt := false, hoehereGewaltBegruendet := none } = .ja ∧
    -- FUP-Grenze nicht überschritten → .nein
    fairUseAufschlagZulaessigArt5
      { fupImVertragVereinbart := true, fupDientMissbrauchsvermeidung := some true
        umfangEntsprichtInlandstarif := some true, fupGrenzeUeberschritten := some false
        antragVerlaengerungHoehereGewalt := false, hoehereGewaltBegruendet := none } = .nein ∧
    -- Zweckwidrige FUP (dient nicht der Missbrauchsvermeidung, Art. 5 Abs. 1 / ErwG 28) → .nein
    fairUseAufschlagZulaessigArt5
      { fupImVertragVereinbart := true, fupDientMissbrauchsvermeidung := some false
        umfangEntsprichtInlandstarif := some true, fupGrenzeUeberschritten := some true
        antragVerlaengerungHoehereGewalt := false, hoehereGewaltBegruendet := none } = .nein ∧
    -- Begründeter Antrag wegen höherer Gewalt (ErwG 28) sperrt Aufschlag → .nein
    fairUseAufschlagZulaessigArt5
      { fupImVertragVereinbart := true, fupDientMissbrauchsvermeidung := some true
        umfangEntsprichtInlandstarif := some true, fupGrenzeUeberschritten := some true
        antragVerlaengerungHoehereGewalt := true, hoehereGewaltBegruendet := some true } = .nein ∧
    -- Ungeklärte FUP-Grenzüberschreitung → ehrlich .offen
    fairUseAufschlagZulaessigArt5
      { fupImVertragVereinbart := true, fupDientMissbrauchsvermeidung := some true
        umfangEntsprichtInlandstarif := some true, fupGrenzeUeberschritten := none
        antragVerlaengerungHoehereGewalt := false, hoehereGewaltBegruendet := none } = .offen ∧
    -- Tragfähigkeits-Fristen (Art. 6 Abs. 4: 1 Monat vs. 3 Monate; Art. 6 Abs. 2: beidseitig 12 vs. 13 Monate)
    let antragBasis : TragfaehigkeitsAntragArt6 :=
      { gesamtkostenEuro := 1500000, gesamteinnahmenEuro := 1000000
        aussergewoehnlicheUmstaendeUndGefaehrdung := some true
        aufschlagNurZurKostendeckungErforderlich := some true
        offensichtlichUnbegruendetOderUngenuegend := false
        gehoerGewaehrt := false, monateSeitLetzterVorlage := 12 }
    tragfaehigkeitsPrueffristMonateArt6Abs4 antragBasis = 1 ∧
    tragfaehigkeitsPrueffristMonateArt6Abs4
      { antragBasis with offensichtlichUnbegruendetOderUngenuegend := true } = 3 ∧
    tragfaehigkeitsAktualisierungFristgerechtArt6Abs2 12 = true ∧
    tragfaehigkeitsAktualisierungFristgerechtArt6Abs2 13 = false ∧
    tragfaehigkeitsGenehmigungVoraussetzungenArt6 antragBasis = .ja ∧
    tragfaehigkeitsGenehmigungVoraussetzungenArt6 { antragBasis with monateSeitLetzterVorlage := 13 } = .nein ∧
    -- Kostendeckung bereits erreicht (Kosten = Einnahmen) → keine Genehmigung
    tragfaehigkeitsGenehmigungVoraussetzungenArt6
      { antragBasis with gesamtkostenEuro := 1000000, gesamteinnahmenEuro := 1000000 } = .nein := by
  decide

/-- Art. 8 Abs. 1–2: Beidseitige Grenzfälle für Sprach- und Zustellungsaufschläge, Lesartentrennung
    beim Binnenverweis „Artikel 9 Absatz 2“ und der MMS-Verweisungslücke, 30-Sekunden-Taktung
    (abgehend vs. eingehend) sowie 1-Arbeitstag- und 2-Monate-Grenzen beim Alternativtarifwechsel. -/
theorem art8_aufschlaege_taktung_und_tarifwechsel :
    -- Art. 8 Abs. 1 Buchst. a: 22/23 Milli-EUR in 2024, 19/20 Milli-EUR ab 2025, vs. Wortlaut-Lesart
    sprachAufschlagZulaessigArt8Abs1a .teleologischUeberRueckverweisArt9Abs1 20241231 22 = .ja ∧
    sprachAufschlagZulaessigArt8Abs1a .teleologischUeberRueckverweisArt9Abs1 20241231 23 = .nein ∧
    sprachAufschlagZulaessigArt8Abs1a .teleologischUeberRueckverweisArt9Abs1 20250101 19 = .ja ∧
    sprachAufschlagZulaessigArt8Abs1a .teleologischUeberRueckverweisArt9Abs1 20250101 20 = .nein ∧
    sprachAufschlagZulaessigArt8Abs1a .strengerWortlautOhneBetrag 20250101 19 = .offen ∧
    -- Art. 8 Abs. 1 Buchst. b (ErwG 33 / Delegierte VO 2021/654): 55 / 40 / 20 Hundertstel-Cent
    eingehenderAnrufAufschlagZulaessigArt8Abs1b 20221231 55 = .ja ∧
    eingehenderAnrufAufschlagZulaessigArt8Abs1b 20221231 56 = .nein ∧
    eingehenderAnrufAufschlagZulaessigArt8Abs1b 20230101 40 = .ja ∧
    eingehenderAnrufAufschlagZulaessigArt8Abs1b 20230101 41 = .nein ∧
    eingehenderAnrufAufschlagZulaessigArt8Abs1b 20240101 20 = .ja ∧
    eingehenderAnrufAufschlagZulaessigArt8Abs1b 20240101 21 = .nein ∧
    -- Art. 8 Abs. 1 UAbs. 4 Satz 5: MMS-Verweisungslücke (.offen) vs. Analogie
    mmsEinheitsentgeltZulaessigArt8Abs1Uabs4 .wortlautLueckeNachStreichung 20270101 50 = .offen ∧
    mmsEinheitsentgeltZulaessigArt8Abs1Uabs4 .analogVorleistungsDeckelProGb 20270101 100 = .ja ∧
    mmsEinheitsentgeltZulaessigArt8Abs1Uabs4 .analogVorleistungsDeckelProGb 20270101 101 = .nein ∧
    -- Taktung (Art. 8 Abs. 1 UAbs. 4): abgehend ≤ 30s erlaubt, 31s verboten; eingehend 30s verboten!
    endkundenAnrufTaktungZulaessigArt8Abs1 true true 30 = true ∧
    endkundenAnrufTaktungZulaessigArt8Abs1 true true 31 = false ∧
    endkundenAnrufTaktungZulaessigArt8Abs1 false true 1 = true ∧
    endkundenAnrufTaktungZulaessigArt8Abs1 false true 30 = false ∧
    -- Alternativtarifwechsel (Art. 8 Abs. 2): 1 Arbeitstag & 2 Monate Grenzen
    alternativTarifWechselKonformArt8Abs2
      { bewussteWahlDesKunden := true, hinweisAufVerloreneRoamingvorteileErfolgt := true
        wechselEntgeltfrei := true, wechselDauerArbeitstage := 1
        keineEinschraenkungSonstigerVertragselemente := true
        geforderteMindestlaufzeitVorTarifMonate := 2 } = true ∧
    alternativTarifWechselKonformArt8Abs2
      { bewussteWahlDesKunden := true, hinweisAufVerloreneRoamingvorteileErfolgt := true
        wechselEntgeltfrei := true, wechselDauerArbeitstage := 2
        keineEinschraenkungSonstigerVertragselemente := true
        geforderteMindestlaufzeitVorTarifMonate := 2 } = false ∧
    alternativTarifWechselKonformArt8Abs2
      { bewussteWahlDesKunden := true, hinweisAufVerloreneRoamingvorteileErfolgt := true
        wechselEntgeltfrei := true, wechselDauerArbeitstage := 1
        keineEinschraenkungSonstigerVertragselemente := true
        geforderteMindestlaufzeitVorTarifMonate := 3 } = false := by
  decide

end EuLawLean.Roaming
