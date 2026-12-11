import EuLawLean.OffenesInternet.GeltungUndNetzneutralitaet

/-!
# Offenes Internet (VO (EU) 2015/2120): Transparenz, Nichtvertragskonformität, Aufsicht, Sanktionen, Überprüfung und regulierte Intra-EU-Kommunikation (Art. 4, 5, 5a, 5b, 6, 9 & DVO (EU) 2025/2592)

Rechtsakt: Verordnung (EU) 2015/2120 in der konsolidierten Fassung vom 15. 5. 2024
(`02015R2120-20240515`), einschließlich der Änderungen durch VO (EU) 2018/1971 (Art. 50) und
VO (EU) 2024/1309 (Art. 17 GIA, `32024R1309`); ergänzend Durchführungsverordnung (EU) 2025/2592
der Kommission vom 17. Dezember 2025 (`32025R2592`, ABl. L 2025/2592 vom 18. 12. 2025, in Kraft ab
19. 12. 2025 bis 31. 12. 2028) zur angemessenen Nutzung und Betrugsbekämpfung nach Art. 5a Abs. 8.

Quellen- und Sprachbefunde (DE vs. EN vs. FR in `02015R2120-20240515`):
* **Art. 4 Abs. 4 UAbs. 2 — Stichtagskante `29. November 2015` (DE vs. EN/FR):**
  - **DE:** „Verträge, die **nach dem** 29. November 2015 geschlossen oder erneuert werden“ (`> 20151129`,
    schließt Verträge vom 29. 11. 2015 aus!).
  - **EN:** „contracts concluded or renewed **from** 29 November 2015“ (`≥ 20151129`).
  - **FR:** „contrats conclus ou reconduits **à partir du** 29 novembre 2015“ (`≥ 20151129`).
  Modelliert über `LesartArt4Abs4Stichtag`.
* **Art. 4 Abs. 4 UAbs. 1 — Unberichtigter deutscher Textfehler („Auslösung Bestimmung“):**
  Die deutsche Fassung enthält den redaktionellen Doppeldruck „für die **Auslösung Bestimmung** der
  Rechtsbehelfe“ (EN: „for the purposes of triggering the remedies“; FR: „aux fins du déclenchement
  des voies de recours“; keine DE-Berichtigung ergangen).
* **Art. 4 Abs. 1 Buchst. e vs. Art. 4 Abs. 4 UAbs. 1 — Asymmetrie bei „erheblich“ und bei
  Endnutzer vs. Verbraucher:** Art. 4 Abs. 1 Buchst. e verlangt (einheitlich in DE/EN/FR) die
  Erläuterung von Verbraucherrechtsbehelfen bereits bei „einer kontinuierlichen oder regelmäßig
  wiederkehrenden Abweichung“ (ohne das Merkmal „erhebliche“), während Art. 4 Abs. 4 die
  gesetzliche Fiktion der nicht vertragskonformen Leistung erst bei einer **„erheblichen“**
  Abweichung und nach Feststellung durch einen NRB-zertifizierten Überwachungsmechanismus auslöst —
  und sowohl Abs. 1 Buchst. e als auch Abs. 4 gelten ausschließlich für **Verbraucher** (nicht für
  Geschäftskunden!).
* **Art. 5 Abs. 1 Satz 1 — Fehlerhafter deutscher Binnenverweis:** Die deutsche Fassung lautet
  unberichtigt „dass Artikel 3 und 4 **des vorliegenden Artikels** eingehalten werden“ statt „dieser
  Verordnung“ (EN: „Articles 3 and 4“; FR: „des articles 3 et 4“).
* **Art. 9 — Fehlender 4-Jahres-Überprüfungszyklus in der deutschen Fassung (DE vs. EN/FR):**
  - **DE:** „Die Kommission überprüft bis zum 30. April 2019 die Artikel 3, 4, 5 und 6 dieser
    Verordnung und erstattet … Bericht darüber“ — der wiederkehrende 4-Jahres-Zyklus fehlt im
    deutschen Normtext vollständig!
  - **EN:** „By 30 April 2019, **and every four years thereafter**, the Commission shall review …“
  - **FR:** „Au plus tard le 30 avril 2019 **et, par la suite, tous les quatre ans**, la Commission
    réexamine …“
  Modelliert über `LesartArt9Pruefzyklus`.
* **Art. 5a Abs. 8 i. V. m. DVO (EU) 2025/2592 — Verspätete DVO 2025 (351 / 352 Tage) & fehlende
  bezifferte Aufschlagsobergrenze:**
  - Art. 5a Abs. 8 gestattet die freiwillige Gleichpreis-Befreiung von den `0,19`/`0,06`-EUR-Deckeln
    ab dem **1. Januar 2025** und verpflichtete die Kommission zum Erlass des Durchführungsrechtsakts
    bis zum **31. Dezember 2024**. Tatsächlich erging die DVO (EU) 2025/2592 erst am **17. Dezember
    2025** (**351 Tage** nach der Frist), wurde am **18. Dezember 2025** (**352 Tage** nach der
    Frist) veröffentlicht und trat am **19. Dezember 2025** in Kraft (**352 Tage** vom `1. 1.` bis
    einschließlich `18. 12. 2025` ohne anwendbare DVO). Während dieses Übergangszeitraums bestanden
    die Preisobergrenzen des Art. 5a Abs. 1 fort; auslegungsbedürftig war die Reichweite der
    freiwilligen Befreiung nach Art. 5a Abs. 8.
  - Zugleich befreit Art. 5a Abs. 8 freiwillig teilnehmende Anbieter vorbehaltlich einer
    regelkonformen Fair-Use-Regelung (DVO (EU) 2025/2592 Art. 1–3) von **Art. 5a Abs. 1**. Weder
    Art. 5a Abs. 8 noch Art. 1 Abs. 4 DVO (EU) 2025/2592 legen eine bezifferte Euro-Obergrenze für
    „zusätzliche Entgelte“ nach Überschreitung des typischen Nutzungsvolumens fest (anders als
    Art. 5 Abs. 2 i. V. m. Art. 8 Abs. 1 Roaming-VO). Das Fehlen einer bezifferten Obergrenze trägt
    jedoch für sich kein positives Gesamturteil über beliebige Aufschlagshöhen (Verbraucherrechte
    nach ErwG 9 DVO / RL 2011/83/EU und NRB-Aufsicht nach Art. 1 Abs. 6 DVO bleiben offen).

Modelliert:
* **Art. 4 Abs. 1–4:** Vertrags- und Veröffentlichungstransparenz (einschl. der Asymmetrie zwischen
  Festnetz [4 Geschwindigkeitswerte: minimal, normalerweise verfügbar, maximal, beworben] und
  Mobilfunknetz [nur 2 Werte: geschätzt maximal und beworben]), Endnutzer-Beschwerdeverfahren
  (Abs. 2), Verhältnis zu RL 2002/22/EG / EECC (Abs. 3) sowie Fiktion der nicht vertragskonformen
  Leistung bei NRB-zertifizierter Messung (Abs. 4 samt Stichtagslesart `29. 11. 2015`).
* **Art. 5, 5b, 6, 9:** Aufsichts- und Anordnungsbefugnisse der NRB (Art. 5 Abs. 1), Auskunftspflicht
  der Anbieter (Abs. 2), GEREK-Leitlinien bis `30. 8. 2016` (Abs. 3), Kommunikationsausschuss-Prüfverfahren
  (Art. 5b Abs. 1–2 i. V. m. Art. 5 VO (EU) Nr. 182/2011), zweigeteilte Sanktions- und Meldepflichten
  (Art. 6 UAbs. 1: Art. 3–5 bis `30. 4. 2016`; UAbs. 2: Art. 5a bis `15. 5. 2019`) sowie
  Überprüfungszyklus (Art. 9).
* **Art. 5a & DVO (EU) 2025/2592:** Endkundenpreisobergrenzen (`0,19 EUR/Min` Anrufe, `0,06 EUR/SMS`
  ohne MwSt. ab `15. 5. 2019`), ausdrückliche Alternativtarifwahl mit Verlusthinweis (Abs. 2),
  2-Monats-Bestätigungsfrist bis `15. 7. 2019` mit automatischem Tarifwechsel auf Abs. 1 bei
  fehlender Bestätigung (Abs. 3), kostenfreier Wechsel binnen `1` Arbeitstag ohne Nebenbedingungen
  (Abs. 4), Nicht-Euro-Wechselkurs-Jahresanpassung (`15. 1.`/`15. 2.`/`15. 3.` → `15. 5.`, Abs. 5),
  NRB-Tragfähigkeitsausnahme für jeweils `1` Jahr (Abs. 6), bedingte Gleichpreispflicht ab
  `1. 1. 2029` unter getrennter Prüfung von Gleichpreis, fortgeltendem Abs.-1-Deckel und künftigen
  Schutzvorkehrungen (Abs. 7, Durchführungsrechtsakt bis `30. 6. 2028`), freiwillige
  Gleichpreis-Befreiung ab `1. 1. 2025` (Abs. 8) inkl. DVO (EU) 2025/2592 (einheitliche FUP,
  GEREK-Benchmark, getrennte Anruf- und SMS-Prüfung, Beschränkung auf betroffene Einheiten bis
  Periodenende nach Art. 1 Abs. 2–5, Vertragsangaben und `80-%`-Warnung nach Art. 3 Abs. 1,
  `5`-Arbeitstage-Betrugsmeldung nach Art. 2, GEREK-Benchmark-Übergang bis `1. 1. 2027` nach Art. 4,
  Auslaufen `31. 12. 2028` nach Art. 5) sowie gemeinsames Auslaufen des Art. 5a am `30. 6. 2032`
  (Art. 10 Abs. 5).

Nicht modelliert:
* Nationale Rechtsbehelfe nach Art. 4 Abs. 4 (z. B. Minderung oder Sonderkündigung nach § 57 Abs. 4
  TKG in Deutschland) und konkrete Bußgeldrahmen nach Art. 6.
* Einzelne EZB-Referenzwechselkurse für Nicht-Euro-Mitgliedstaaten (Art. 5a Abs. 5) sowie konkrete
  GEREK-Benchmark-Minuten- und SMS-Werte pro Mitgliedstaat nach Art. 1 Abs. 3 DVO (EU) 2025/2592.
-/

namespace EuLawLean.OffenesInternet

open EuLawLean

/-! ## Wörtliche Zitate (`02015R2120-20240515`, `32024R1309` und `32025R2592`) -/

def art4_1_einl : Zitat := zitat "02015R2120-20240515" "Art. 4 Abs. 1 UAbs. 1 Einl."
  "Die Anbieter von Internetzugangsdiensten stellen sicher, dass ein Vertrag, der Internetzugangsdienste umfasst, mindestens folgende Angaben enthält:"

def art4_1_d : Zitat := zitat "02015R2120-20240515" "Art. 4 Abs. 1 Buchst. d"
  "eine klare und verständliche Erläuterung, wie hoch die minimale, die normalerweise zur Verfügung stehende, die maximale und die beworbene Download- und Upload-Geschwindigkeit von Internetzugangsdiensten bei Festnetzen oder die geschätzte maximale und die beworbene Download- und Upload-Geschwindigkeit von Internetzugangsdiensten bei Mobilfunknetzen ist und wie sich erhebliche Abweichungen von der jeweiligen beworbenen Download- und Upload-Geschwindigkeit auf die Ausübung der Rechte der Endnutzer gemäß Artikel 3 Absatz 1 auswirken könnten;"

def art4_1_e : Zitat := zitat "02015R2120-20240515" "Art. 4 Abs. 1 Buchst. e"
  "eine klare und verständliche Erläuterung der Rechtsbehelfe, die dem Verbraucher nach nationalem Recht im Falle einer kontinuierlichen oder regelmäßig wiederkehrenden Abweichung bei der Geschwindigkeit oder bei anderen Dienstqualitätsparametern zwischen der tatsächlichen Leistung des Internetzugangsdienstes und der gemäß den Buchstaben a bis d angegebenen Leistung zustehen."

def art4_2 : Zitat := zitat "02015R2120-20240515" "Art. 4 Abs. 2"
  "Die Anbieter von Internetzugangsdiensten richten transparente, einfache und effiziente Verfahren zum Umgang mit Beschwerden von Endnutzern im Zusammenhang mit Rechten und Pflichten aus Artikel 3 und Absatz 1 des vorliegenden Artikels ein."

def art4_4_uabs1 : Zitat := zitat "02015R2120-20240515" "Art. 4 Abs. 4 UAbs. 1"
  "Jede erhebliche, kontinuierliche oder regelmäßig wiederkehrende Abweichung bei der Geschwindigkeit oder bei anderen Dienstqualitätsparametern zwischen der tatsächlichen Leistung der Internetzugangsdienste und der vom Anbieter der Internetzugangsdienste gemäß Absatz 1 Buchstabe a bis d angegebenen Leistung gilt — sofern die rechtserheblichen Tatsachen durch einen von der nationalen Regulierungsbehörde zertifizierten Überwachungsmechanismus festgestellt wurden — für die Auslösung Bestimmung der Rechtsbehelfe, die dem Verbraucher nach nationalem Recht zustehen, als nicht vertragskonforme Leistung."

def art4_4_uabs2 : Zitat := zitat "02015R2120-20240515" "Art. 4 Abs. 4 UAbs. 2"
  "Dieser Absatz gilt nur für Verträge, die nach dem 29. November 2015 geschlossen oder erneuert werden."

def art5_1 : Zitat := zitat "02015R2120-20240515" "Art. 5 Abs. 1"
  "Die nationalen Regulierungsbehörden überwachen genau und stellen sicher, dass Artikel 3 und 4 des vorliegenden Artikels eingehalten werden, und fördern die kontinuierliche Verfügbarkeit von nichtdiskriminierenden Internetzugangsdiensten auf einem Qualitätsniveau, das den Fortschritt der Technik widerspiegelt."

def art5_3 : Zitat := zitat "02015R2120-20240515" "Art. 5 Abs. 3"
  "Um einen Beitrag zur einheitlichen Anwendung dieser Verordnung zu leisten, gibt das GEREK spätestens bis zum 30. August 2016, nach Anhörung der Interessenträger und in enger Zusammenarbeit mit der Kommission, Leitlinien für die Umsetzung der Verpflichtungen der nationalen Regulierungsbehörden nach diesem Artikel heraus."

def art5a_1 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 1"
  "Ab dem 15. Mai 2019 dürfen Endkundenpreise (ohne MwSt.), die Verbrauchern für regulierte intra-EU-Kommunikation berechnet werden, 0,19 EUR pro Minute für Anrufe und 0,06 EUR je SMS nicht überschreiten."

def art5a_2 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 2"
  "Bevor Verbraucher einen solchen anderen Tarif wählen, unterrichtet der Anbieter regulierter intra-EU-Kommunikation diese darüber, welcher Art die Vorteile sind, die sie dadurch verlieren würden."

def art5a_3 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 3"
  "Überschreitet ein Tarif für regulierte intra-EU-Kommunikation gemäß Absatz 2 die in Absatz 1 festgelegten Obergrenzen, so erhalten Verbraucher, die nicht innerhalb von zwei Monaten ab dem 15. Mai 2019 ihre Entscheidung für einen Tarif gemäß Absatz 2 bestätigt oder sich entsprechend geäußert haben, automatisch die in Absatz 1 vorgesehenen Tarife."

def art5a_4 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 4"
  "Verbraucher können innerhalb eines Arbeitstages nach Eingang des Antrags beim Anbieter aus einem oder in einen Tarif gemäß Absatz 1 kostenfrei wechseln, wobei die Anbieter sicherstellen, dass ein solcher Wechsel keine Bedingungen oder Einschränkungen in Bezug auf andere Bestandteile des Vertrags als die regulierte intra-EU-Kommunikation nach sich zieht."

def art5a_5 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 5"
  "Die jährlich überprüften Obergrenzen gelten ab 15. Mai, wobei die am 15. Januar, 15. Februar und 15. März desselben Jahres veröffentlichten Referenzwechselkurse angewendet werden."

def art5a_6 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 6"
  "kann eine nationale Regulierungsbehörde auf Antrag des Anbieters eine Ausnahme von Absatz 1 gewähren; dies ist auf das erforderliche Maß begrenzt und erfolgt für einen erneuerbaren Zeitraum von einem Jahr."

def art5a_7 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 7"
  "Ab dem 1. Januar 2029 berechnen Anbieter für inländische Kommunikation und Intra-EU-Kommunikation keine unterschiedlichen Endkundenpreise für Verbraucher, sofern technische Vorschriften über Schutzvorkehrungen wie etwa Nachhaltigkeit, angemessene Nutzung und Betrugsbekämpfungsmaßnahmen erlassen werden. Bis zum 30. Juni 2028 erlässt die Kommission nach Anhörung des GEREK einen Durchführungsrechtsakt, in dem diese technischen Vorschriften gemäß dem in Artikel 5b genannten Prüfverfahren festgelegt werden."

def art5a_8 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 8"
  "Ab dem 1. Januar 2025 können Anbieter freiwillig der Verpflichtung gemäß Absatz 7 nachkommen, keine unterschiedlichen Endkundenpreise anzuwenden. Vorbehaltlich einer Regelung der angemessenen Nutzung sind diese Anbieter von den in Absatz 1 festgelegten Verpflichtungen ausgenommen, damit Verbraucher früher von den Vorteilen gleicher Endkundenpreise für inländische Kommunikation und Intra-EU-Kommunikation profitieren können. Zu diesem Zweck erlässt die Kommission nach Anhörung des GEREK bis zum 31. Dezember 2024 einen Durchführungsrechtsakt über die angemessene Nutzung auf der Grundlage typischer Nutzungsmuster und Betrugsbekämpfungsmaßnahmen."

def art5a_9 : Zitat := zitat "02015R2120-20240515" "Art. 5a Abs. 9"
  "Bis zum 30. Juni 2027 überprüft die Kommission nach Anhörung des GEREK den vorliegenden Artikel, und auf der Grundlage der Bewertung seiner Auswirkungen kann die Kommission gegebenenfalls beschließen, einen Gesetzgebungsvorschlag zu seiner Änderung vorzulegen."

def art5b_1 : Zitat := zitat "02015R2120-20240515" "Art. 5b Abs. 1"
  "Zwecks Erfüllung ihrer Verpflichtungen nach Artikel 5a der vorliegenden Verordnung wird die Kommission von dem durch Artikel 118 Absatz 1 der Richtlinie (EU) 2018/1972 eingesetzten Kommunikationsausschuss unterstützt."

def art5b_2 : Zitat := zitat "02015R2120-20240515" "Art. 5b Abs. 2"
  "Wird auf diesen Artikel Bezug genommen, so gilt Artikel 5 der Verordnung (EU) Nr. 182/2011."

def art6_uabs1 : Zitat := zitat "02015R2120-20240515" "Art. 6"
  "Die Mitgliedstaaten erlassen für Verstöße gegen die Artikel 3, 4 und 5 Vorschriften über Sanktionen und treffen alle zu deren Anwendung erforderlichen Maßnahmen. Die Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein. Die Mitgliedstaaten teilen der Kommission diese Vorschriften und Maßnahmen bis zum 30. April 2016 mit und melden ihr spätere Änderungen unverzüglich."

def art6_uabs2 : Zitat := zitat "02015R2120-20240515" "Art. 6"
  "Die Mitgliedstaaten erlassen für Verstöße gegen Artikel 5a Vorschriften über Sanktionen und treffen alle zu deren Anwendung erforderlichen Maßnahmen. Die Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein. Die Mitgliedstaaten melden der Kommission die zur Gewährleistung der Anwendung des Artikels 5a erlassenen Vorschriften und Maßnahmen bis zum 15. Mai 2019 und melden ihr spätere Änderungen unverzüglich."

def art9_de : Zitat := zitat "02015R2120-20240515" "Art. 9"
  "Die Kommission überprüft bis zum 30. April 2019 die Artikel 3, 4, 5 und 6 dieser Verordnung und erstattet dem Europäischen Parlament und dem Rat Bericht darüber, dem erforderlichenfalls geeignete Vorschläge zur Änderung dieser Verordnung beigefügt werden."

def dvo2025_2592_art1_3_4 : Zitat := zitat "32025R2592" "Art. 1 Abs. 3–4"
  "Die Bedingungen für eine typische Nutzung von intra-EU-Kommunikation werden ausgehend von Volumina der intra-EU-Kommunikation festgelegt, die deutlich höher sind als die durchschnittliche Anzahl von Gesprächsminuten oder SMS innerhalb der EU, die pro Monat und Verbraucher in einem Mitgliedstaat verbraucht wird"

def dvo2025_2592_art1_4 : Zitat := zitat "32025R2592" "Art. 1 Abs. 4"
  "Weicht die Nutzung von intra-EU-Kommunikation durch einen Verbraucher in einem bestimmten Zeitraum von den Bedingungen für eine typischen Nutzung ab, so dürfen Anbieter nur bis zum Ende des festgelegten Zeitraums, in dem eine solche Abweichung eintritt, für die betreffenden Einheiten der intra-EU-Kommunikation zusätzliche Entgelte erheben."

def dvo2025_2592_art1_5 : Zitat := zitat "32025R2592" "Art. 1 Abs. 5"
  "Diese Regelung der angemessenen Nutzung gilt getrennt für Anrufe innerhalb der EU — sowohl Festnetz- als auch Mobilfunkanrufe — und für SMS-Nachrichten innerhalb der EU."

def dvo2025_2592_art2 : Zitat := zitat "32025R2592" "Art. 2"
  "Stellt der Anbieter betrügerische Tätigkeiten fest und beschließt er, dass Maßnahmen erforderlich sind, um den mutmaßlichen Betrug rasch zu bekämpfen, so unterrichtet er die nationale Regulierungsbehörde oder eine andere zuständige Behörde so bald wie möglich, in jedem Fall aber innerhalb von fünf Arbeitstagen nach Erlass der Maßnahmen."

def dvo2025_2592_art3_1 : Zitat := zitat "32025R2592" "Art. 3 Abs. 1"
  "Hat ein Verbraucher 80 % des Volumens einer typischen Nutzung erreicht, weist der Anbieter den Verbraucher zudem unverzüglich darauf hin, dass unter Umständen Aufschläge anfallen und wie hoch diese ausfallen würden."

def dvo2025_2592_art5 : Zitat := zitat "32025R2592" "Art. 5"
  "Diese Verordnung tritt am Tag nach ihrer Veröffentlichung im Amtsblatt der Europäischen Union in Kraft. Sie gilt bis zum 31. Dezember 2028."

def gia_erwg86_auslaufen : Zitat := zitat "32024R1309" "ErwG 86"
  "Im Einklang mit dem Grundsatz der Verhältnismäßigkeit sollten die mit dieser Verordnung im Hinblick auf Intra-EU-Kommunikation eingeführten Maßnahmen befristet sein und am 30. Juni 2032 auslaufen."

/-! ## 1. Transparenzmaßnahmen und Nichtvertragskonformität (Art. 4) -/

/-- Stichtag des Inkrafttretens der VO (EU) 2015/2120 (3. Tag nach Veröffentlichung am 26. 11. 2015):
    `29. November 2015` (Art. 10 Abs. 1, Art. 4 Abs. 4 UAbs. 2). -/
def stichtagInkrafttreten : DatumZahl := 20151129

/-- Netztyp für die asymmetrischen Geschwindigkeitsangaben nach Art. 4 Abs. 1 Buchst. d. -/
inductive NetzTypArt4 where
  /-- Festnetz: **4** Download- und Upload-Werte (minimal, normalerweise verfügbar, maximal, beworben). -/
  | festnetz
  /-- Mobilfunknetz: nur **2** Download- und Upload-Werte (geschätzt maximal, beworben). -/
  | mobilfunknetz
deriving DecidableEq, Repr

/-- Vertrags- und Veröffentlichungsangaben eines Internetzugangsanbieters nach Art. 4 Abs. 1. -/
structure VertragsTransparenzArt4Abs1 where
  netztyp : NetzTypArt4
  endnutzer : EndnutzerKategorie
  /-- Buchst. a: Auswirkungen des Verkehrsmanagements auf Dienstqualität, Privatsphäre und Datenschutz. -/
  angabeVerkehrsmanagementUndDatenschutz_a : Bool
  /-- Buchst. b: Praktische Auswirkungen von Volumenbeschränkungen, Geschwindigkeit und QoS-Parametern. -/
  angabeVolumenUndQosAuswirkungen_b : Bool
  /-- Buchst. c: Praktische Auswirkungen gebuchter Spezialdienste (Art. 3 Abs. 5). -/
  spezialdienstImVertragGebucht : Bool
  angabeSpezialdienstAuswirkungen_c : Bool
  -- Buchst. d: Geschwindigkeitsangaben (Download & Upload):
  angabeMinimalGeschwindigkeit : Bool
  angabeNormalerweiseVerfuegbarGeschwindigkeit : Bool
  angabeMaximalGeschwindigkeit : Bool
  angabeGeschaetztMaximalGeschwindigkeit : Bool
  angabeBeworbeneGeschwindigkeit : Bool
  angabeAuswirkungErheblicherAbweichungAufArt3Abs1 : Bool
  /-- Buchst. e: Rechtsbehelfe für **Verbraucher** bei kontinuierlicher/regelmäßig wiederkehrender
      Abweichung nach nationalem Recht. -/
  angabeVerbraucherRechtsbehelfe_e : Bool
  /-- UAbs. 2: Veröffentlichung der Informationen nach UAbs. 1. -/
  informationenVeroeffentlichtUabs2 : Bool
  /-- Qualität der Erläuterungen („klar und verständlich“, Buchst. b–e). -/
  erlaeuterungenKlarUndVerstaendlich : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1 Buchst. d: Sind die netztypspezifischen Geschwindigkeitsangaben vollständig?
    * Festnetz: minimal + normalerweise verfügbar + maximal + beworben (alle 4!).
    * Mobilfunknetz: geschätzt maximal + beworben (nur 2; weder minimal noch normalerweise verfügbar!). -/
def geschwindigkeitsAngabenVollstaendigArt4Abs1d (t : VertragsTransparenzArt4Abs1) : Bool :=
  t.angabeBeworbeneGeschwindigkeit &&
  t.angabeAuswirkungErheblicherAbweichungAufArt3Abs1 &&
  match t.netztyp with
  | .festnetz =>
    t.angabeMinimalGeschwindigkeit &&
    t.angabeNormalerweiseVerfuegbarGeschwindigkeit &&
    t.angabeMaximalGeschwindigkeit
  | .mobilfunknetz =>
    t.angabeGeschaetztMaximalGeschwindigkeit

/-- Art. 4 Abs. 1 UAbs. 1–2: Erfüllt der Internetzugangsanbieter die vertraglichen und
    öffentlichen Transparenzpflichten? -/
def transparenzPflichtErfuelltArt4Abs1 (t : VertragsTransparenzArt4Abs1) : Ergebnis :=
  let cOk := !t.spezialdienstImVertragGebucht || t.angabeSpezialdienstAuswirkungen_c
  let eOk :=
    match t.endnutzer with
    | .verbraucher => t.angabeVerbraucherRechtsbehelfe_e
    | .geschaeftskunde => true
  if !t.angabeVerkehrsmanagementUndDatenschutz_a ||
     !t.angabeVolumenUndQosAuswirkungen_b ||
     !cOk ||
     !geschwindigkeitsAngabenVollstaendigArt4Abs1d t ||
     !eOk ||
     !t.informationenVeroeffentlichtUabs2 then
    .nein
  else
    vonOption t.erlaeuterungenKlarUndVerstaendlich

/-- Art. 4 Abs. 2: Erfüllt der Anbieter die Pflicht zur Einrichtung transparenter, einfacher und
    effizienter Endnutzer-Beschwerdeverfahren? -/
def beschwerdeverfahrenKonformArt4Abs2
    (verfahrenEingerichtet : Bool)
    (transparentEinfachEffizient : Option Bool) : Ergebnis :=
  if !verfahrenEingerichtet then .nein
  else vonOption transparentEinfachEffizient

/-- Lesart zur Sprachfassungsabweichung in Art. 4 Abs. 4 UAbs. 2 am Stichtag `29. November 2015`:
    * `.deNachDem29Nov2015`: DE „nach dem 29. November 2015“ (`vertragsDatum > 20151129`).
    * `.enFrAbDem29Nov2015`: EN „from 29 November 2015“ / FR „à partir du 29 novembre 2015“
      (`vertragsDatum ≥ 20151129`). -/
inductive LesartArt4Abs4Stichtag where
  | deNachDem29Nov2015
  | enFrAbDem29Nov2015
deriving DecidableEq, Repr

/-- Sachverhalt zur Auslösung der Fiktion nicht vertragskonformer Leistung nach Art. 4 Abs. 4. -/
structure AbweichungsLageArt4Abs4 where
  endnutzer : EndnutzerKategorie
  vertragsAbschlussOderErneuerungDatum : DatumZahl
  /-- Ist die Abweichung zwischen tatsächlicher und nach Art. 4 Abs. 1 Buchst. a–d angegebener
      Leistung **erheblich** (in Art. 4 Abs. 4 gefordert, in Art. 4 Abs. 1 Buchst. e hingegen nicht
      genannt!)? -/
  abweichungErheblich : Option Bool
  /-- Tritt die Abweichung kontinuierlich oder regelmäßig wiederkehrend auf? -/
  kontinuierlichOderRegelmaessigWiederkehrend : Option Bool
  /-- Wurden die rechtserheblichen Tatsachen durch einen von der nationalen Regulierungsbehörde
      **zertifizierten Überwachungsmechanismus** festgestellt? -/
  durchNrbZertifiziertenUeberwachungsmechanismusFestgestellt : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 4 UAbs. 2: Fällt das Vertragsdatum zeitlich in den Anwendungsbereich des Art. 4 Abs. 4? -/
def art4Abs4ZeitlichErfasst (lesart : LesartArt4Abs4Stichtag) (vertragsDatum : DatumZahl) : Bool :=
  match lesart with
  | .deNachDem29Nov2015 => vertragsDatum > stichtagInkrafttreten
  | .enFrAbDem29Nov2015 => vertragsDatum ≥ stichtagInkrafttreten

/-- Art. 4 Abs. 4 UAbs. 1–2: Gilt die Abweichung kraft Unionsrechts als **nicht vertragskonforme
    Leistung** zur Auslösung der nationalen Verbraucherrechtsbehelfe?
    * Nur für **Verbraucher** (Geschäftskunden → `.nein`).
    * Nur bei zeitlicher Erfassung ab/nach `29. 11. 2015` (Stichtagslesart).
    * Zwingend nur bei Feststellung durch einen **NRB-zertifizierten Überwachungsmechanismus**
      (Privatmessung ohne NRB-Zertifizierung löst die unionsrechtliche Fiktion nicht aus → `.nein`).
    * Erfordert sowohl **Erheblichkeit** als auch **kontinuierliches/regelmäßig wiederkehrendes**
      Auftreten (`Option Bool` → ehrlich `.offen` bei Unklarheit). -/
def nichtVertragskonformeLeistungArt4Abs4
    (lesart : LesartArt4Abs4Stichtag)
    (l : AbweichungsLageArt4Abs4) : Ergebnis :=
  if l.endnutzer != .verbraucher ||
     !art4Abs4ZeitlichErfasst lesart l.vertragsAbschlussOderErneuerungDatum ||
     !l.durchNrbZertifiziertenUeberwachungsmechanismusFestgestellt then
    .nein
  else
    ergebnisUnd (vonOption l.abweichungErheblich)
                (vonOption l.kontinuierlichOderRegelmaessigWiederkehrend)

/-! ## 2. Aufsicht, Sanktionen und Überprüfungszyklus (Art. 5, 6, 9) -/

/-- Art. 5 Abs. 1–2: Darf die nationale Regulierungsbehörde technische Merkmale,
    Mindestqualitätsanforderungen oder sonstige Maßnahmen zur Sicherstellung der Art. 3–4
    vorschreiben? (Bei `erforderlichUndGeeignet = none` ehrlich `.offen`.) -/
def nrbAnordnungZulaessigArt5Abs1
    (betrifftArt3OderArt4 : Bool)
    (erforderlichUndGeeignet : Option Bool) : Ergebnis :=
  if !betrifftArt3OderArt4 then .nein
  else vonOption erforderlichUndGeeignet

/-- Art. 6 UAbs. 1–2: Bewertung nationaler Sanktionsvorschriften für Verstöße gegen Art. 3–5
    (Mitteilungsfrist `30. 4. 2016`) bzw. Art. 5a (Mitteilungsfrist `15. 5. 2019`). -/
def sanktionsRegimeKonformArt6
    (nationaleVorschriftenErlassen : Bool)
    (kommissionMitgeteilt : Bool)
    (wirksamVerhaeltnismaessigAbschreckend : Option Bool) : Ergebnis :=
  if !nationaleVorschriftenErlassen || !kommissionMitgeteilt then .nein
  else vonOption wirksamVerhaeltnismaessigAbschreckend

/-- Lesart zur Sprachfassungsabweichung in **Art. 9** (Überprüfungsklausel):
    * `.enFrAlleVierJahre`: EN „By 30 April 2019, **and every four years thereafter**“ / FR „Au plus
      tard le 30 avril 2019 **et, par la suite, tous les quatre ans**“ (`2019`, `2023`, `2027`, …).
    * `.deEinmalig2019`: Unberichtigter deutscher Wortlaut nennt allein den `30. April 2019` und
      lässt den wiederkehrenden 4-Jahres-Zyklus vollständig weg! -/
inductive LesartArt9Pruefzyklus where
  | enFrAlleVierJahre
  | deEinmalig2019
deriving DecidableEq, Repr

/-- Art. 9: Ist im Kalenderjahr `jahr` (Stichtag jeweils `30. April`) ein Kommissionsbericht zu
    Art. 3–6 fällig? -/
def art9BerichtFaelligImJahr (lesart : LesartArt9Pruefzyklus) (jahr : Nat) : Bool :=
  match lesart with
  | .deEinmalig2019 => jahr == 2019
  | .enFrAlleVierJahre => jahr ≥ 2019 && (jahr - 2019) % 4 == 0

/-- Ausschussverfahren nach Art. 5b Abs. 1–2 VO (EU) 2015/2120 i. V. m. Art. 5 VO (EU) Nr. 182/2011
    (Prüfverfahren vor dem Kommunikationsausschuss nach Art. 118 Abs. 1 RL (EU) 2018/1972). -/
inductive AusschussVerfahrenArt5b where
  /-- Prüfverfahren gemäß Art. 5 VO (EU) Nr. 182/2011 (zwingend bei Bezugnahme auf Art. 5b,
      insb. Durchführungsrechtsakte nach Art. 5a Abs. 7 und Abs. 8). -/
  | pruefverfahrenArt5Vo182_2011
  /-- Beratungsverfahren nach Art. 4 VO (EU) Nr. 182/2011 (genügt Art. 5b Abs. 2 nicht!). -/
  | beratungsverfahrenArt4Vo182_2011
deriving DecidableEq, Repr

/-- Stellungnahme des Kommunikationsausschusses im Prüfverfahren nach Art. 5 VO (EU) Nr. 182/2011
    (vgl. ErwG 13 DVO (EU) 2025/2592). -/
inductive AusschussStellungnahmeArt5Vo182 where
  | befuerwortend
  | keineStellungnahmeInnerhalbFrist
  | ablehnend
deriving DecidableEq, Repr

/-- Art. 5b Abs. 1–2 i. V. m. Art. 5 VO (EU) Nr. 182/2011: Darf die Kommission einen
    Durchführungsrechtsakt nach Art. 5a Abs. 7 oder Abs. 8 im Prüfverfahren erlassen?
    * Bei `keineStellungnahmeInnerhalbFrist` greift ausdrücklich die Sperrklausel des
      **Art. 5 Abs. 4 UAbs. 2 Buchst. c VO (EU) Nr. 182/2011**: Lehnt eine **einfache Mehrheit**
      der Ausschussmitglieder den Entwurf ab (`einfacheMehrheitLehntAb = some true`), darf die
      Kommission den Durchführungsrechtsakt **nicht** erlassen (`.nein`), obwohl die für eine
      ablehnende Stellungnahme nötige qualifizierte Mehrheit fehlt!
    * Nur wenn keine ablehnende einfache Mehrheit vorliegt (`some false`, wie im Fall der
      DVO (EU) 2025/2592, ErwG 13), ist der Erlass zulässig (`.ja`); bei ungeklärter einfacher
      Mehrheit (`none`) bleibt das Ergebnis ehrlich `.offen`. -/
def durchfuehrungsrechtsaktVerfahrenKonformArt5b
    (gerekAngehoert : Bool)
    (verfahren : AusschussVerfahrenArt5b)
    (stellungnahme : AusschussStellungnahmeArt5Vo182)
    (einfacheMehrheitLehntAb : Option Bool := none) : Ergebnis :=
  if !gerekAngehoert then .nein
  else
    match verfahren with
    | .beratungsverfahrenArt4Vo182_2011 => .nein
    | .pruefverfahrenArt5Vo182_2011 =>
      match stellungnahme with
      | .befuerwortend => .ja
      | .keineStellungnahmeInnerhalbFrist =>
        -- Art. 5 Abs. 4 UAbs. 1 & UAbs. 2 Buchst. c VO (EU) Nr. 182/2011:
        match einfacheMehrheitLehntAb with
        | some true => .nein
        | some false => .ja
        | none => .offen
      | .ablehnend => .nein

/-! ## 3. Regulierte Intra-EU-Kommunikation (Art. 5a, Art. 5b, Art. 10 Abs. 5 & DVO (EU) 2025/2592) -/

/-- Art. 5a Abs. 1: Endkunden-Höchstpreis (ohne MwSt.) für regulierte intra-EU-Anrufe in Cent
    (`0,19 EUR/Min` = `19` Cent). -/
def hoechstpreisAnrufCentArt5aAbs1 : Nat := 19

/-- Art. 5a Abs. 1: Endkunden-Höchstpreis (ohne MwSt.) für regulierte intra-EU-SMS in Cent
    (`0,06 EUR/SMS` = `6` Cent). -/
def hoechstpreisSmsCentArt5aAbs1 : Nat := 6

/-- Art. 5a Abs. 3: Bestätigungsfrist für abweichende Alt-Tarife ab dem `15. Mai 2019` (`2` Monate). -/
def bestaetigungsFristMonateArt5aAbs3 : Nat := 2

/-- Art. 5a Abs. 4: Höchstfrist für den kostenfreien Tarifwechsel in oder aus dem Art.-5a-Abs.-1-Tarif
    (`1` Arbeitstag). -/
def tarifwechselFristArbeitstageArt5aAbs4 : Nat := 1

/-- Art. 5a Abs. 6: Erneuerbare Laufzeit einer NRB-Tragfähigkeitsausnahme (`1` Jahr). -/
def tragfaehigkeitsAusnahmeJahreArt5aAbs6 : Nat := 1

/-- Art. 3 Abs. 1 Satz 2 DVO (EU) 2025/2592: Warnschwelle für typisches Nutzungsvolumen (`80 %`). -/
def fupWarnSchwelleProzentDvo2025_2592 : Nat := 80

/-- Art. 2 Satz 2 DVO (EU) 2025/2592: Meldefrist an die NRB bei raschen Betrugsbekämpfungsmaßnahmen
    (`5` Arbeitstage). -/
def betrugsMeldungFristArbeitstageDvo2025_2592 : Nat := 5

/-- Maßgebliche Stichtage des Art. 5a (VO 2018/1971, VO 2024/1309 GIA und DVO 2025/2592). -/
def stichtagArt5aBeginn : DatumZahl := 20190515
def stichtagArt5aBestaetigungEnde : DatumZahl := 20190715
def stichtagArt5aAltAuslaufen : DatumZahl := 20240514
def stichtagGiaArt17Beginn : DatumZahl := 20240515
def stichtagArt5aAbs8DvoFrist : DatumZahl := 20241231
def stichtagArt5aAbs8FreiwilligBeginn : DatumZahl := 20250101
def stichtagDvo2025_2592Inkrafttreten : DatumZahl := 20251219
def stichtagDvo2025_2592BenchmarkUebergang : DatumZahl := 20270101
def stichtagArt5aUeberpruefung : DatumZahl := 20270630
def stichtagArt5aAbs7DvoFrist : DatumZahl := 20280630
def stichtagDvo2025_2592Auslaufen : DatumZahl := 20281231
def stichtagArt5aAbs7GleichpreisBeginn : DatumZahl := 20290101
def stichtagArt5aAuslaufen : DatumZahl := 20320630

/-- Art der Intra-EU-Kommunikationsleistung (Anruf pro Minute oder SMS). -/
inductive IntraEuDienstArt where
  | anrufProMinute
  | smsNachricht
deriving DecidableEq, Repr

/-- Gesetzliche Preisobergrenze nach Art. 5a Abs. 1 (in Cent ohne MwSt.). -/
def art5aAbs1DeckelCent : IntraEuDienstArt → Nat
  | .anrufProMinute => hoechstpreisAnrufCentArt5aAbs1
  | .smsNachricht => hoechstpreisSmsCentArt5aAbs1

/-- Zeitliche Regelungsphase des Art. 5a (unter Einbeziehung von GIA 2024/1309 und DVO 2025/2592). -/
inductive IntraEuRegimePhase where
  /-- Vor dem `15. Mai 2019`: Art. 5a noch nicht anwendbar. -/
  | vorGeltung
  /-- `15. 5. 2019`–`31. 12. 2024` (am `15. 5. 2024` nahtlos durch GIA Art. 17 verlängert):
      reine Preisdeckelphase (`0,19 EUR/Min`, `0,06 EUR/SMS`). -/
  | preisdeckelPhase2019Bis2024
  /-- `1. 1. 2025`–`18. 12. 2025` (**352 Tage ohne anwendbare DVO**, nach Erlass der DVO 2025/2592
      am `17. 12. 2025` [351 Tage nach Frist `31. 12. 2024`] und Veröffentlichung am `18. 12. 2025`
      [352 Tage nach Frist], Inkrafttreten am `19. 12. 2025`): Preisobergrenzen des Abs. 1 bestanden
      fort; Reichweite der freiwilligen Befreiung nach Abs. 8 auslegungsbedürftig! -/
  | uebergangVakuumOhneDvo2025
  /-- `19. 12. 2025`–`31. 12. 2028`: Preisdeckel + freiwillige Gleichpreis-Befreiung unter der
      geltenden DVO (EU) 2025/2592. -/
  | uebergangFreiwilligMitDvo2025_2592
  /-- `1. 1. 2029`–`30. 6. 2032`: Bedingte verpflichtende Gleichpreispflicht nach Art. 5a Abs. 7
      (sofern technischer Durchführungsrechtsakt bis `30. 6. 2028` erlassen), bei fortbestehendem
      Art. 5a Abs. 1 bis `30. 6. 2032`. -/
  | gleichpreisPhaseAb2029
  /-- Nach dem `30. Juni 2032`: Art. 5a ausgelaufen (Art. 10 Abs. 5, synchron zur Roaming-VO). -/
  | ausgelaufenNach2032
deriving DecidableEq, Repr

/-- Bestimmt die zeitliche Regelungsphase des Art. 5a am Kalenderdatum `datum`. -/
def intraEuPhaseAmDatum (datum : DatumZahl) : IntraEuRegimePhase :=
  if datum < stichtagArt5aBeginn then .vorGeltung
  else if datum < stichtagArt5aAbs8FreiwilligBeginn then .preisdeckelPhase2019Bis2024
  else if datum < stichtagDvo2025_2592Inkrafttreten then .uebergangVakuumOhneDvo2025
  else if datum < stichtagArt5aAbs7GleichpreisBeginn then .uebergangFreiwilligMitDvo2025_2592
  else if datum ≤ stichtagArt5aAuslaufen then .gleichpreisPhaseAb2029
  else .ausgelaufenNach2032

/-- Lesart zum **352-Tage-Übergangszeitraum ohne anwendbare DVO (`1. 1. 2025` bis `18. 12. 2025`)**
    (Erlass der DVO (EU) 2025/2592 am `17. 12. 2025`: 351 Tage nach Frist `31. 12. 2024`;
    Veröffentlichung am `18. 12. 2025`: 352 Tage nach Frist; Inkrafttreten am `19. 12. 2025`):
    Die Preisobergrenzen des Art. 5a Abs. 1 bestanden fort; auslegungsbedürftig ist die Reichweite
    der freiwilligen Befreiung nach Art. 5a Abs. 8:
    * `.befreiungGesperrtOhneDvo`: Ohne den nach Art. 5a Abs. 8 Satz 3 vorgeschriebenen
      Durchführungsrechtsakt konnte sich ein Anbieter nicht rechtssicher von Art. 5a Abs. 1 befreien
      (Art. 5a Abs. 1 blieb zwingend).
    * `.freiwilligeGleichpreisOptionTrotzFehlenderDvo`: Art. 5a Abs. 8 Satz 1–2 verlieh die
      Befreiung bereits ab `1. 1. 2025` unmittelbar bei strikter Gleichpreisanwendung (`==`). -/
inductive LesartArt5aAbs8Vakuum2025 where
  | befreiungGesperrtOhneDvo
  | freiwilligeGleichpreisOptionTrotzFehlenderDvo
deriving DecidableEq, Repr

/-- Art. 5a Abs. 7–8: Strikte Gleichpreisprüfung („keine unterschiedlichen Endkundenpreise“).
    Unterschiedliche Preise — auch ein niedrigerer Intra-EU-Preis (z. B. 8 Cent vs. 9 Cent Inland)
    — genügen der Gleichpreisregel NICHT (`false`)! -/
def gleichpreisErfuelltArt5a (berechneterPreisCent inlaendischerPreisCent : Nat) : Bool :=
  berechneterPreisCent == inlaendischerPreisCent

/-- Art. 5a Abs. 3: Automatischer Tarifwechsel eines am `15. 5. 2019` bestehenden, die
    Obergrenzen des Abs. 1 überschreitenden Alternativtarifs (Abs. 2) auf die regulierten Tarife
    des Abs. 1, wenn der Verbraucher seine Entscheidung nicht innerhalb von zwei Monaten ab dem
    `15. Mai 2019` (Fristende: Ablauf des `15. Juli 2019`, `20190715`) bestätigt oder sich
    entsprechend geäußert hat. -/
def automatischerTarifwechselAufAbs1Art5aAbs3
    (datum : DatumZahl)
    (dienstArt : IntraEuDienstArt)
    (berechneterPreisCent : Nat)
    (altTarifVor15Mai2019 : Bool)
    (bestaetigungBis15Juli2019Erfolgt : Bool) : Bool :=
  altTarifVor15Mai2019 &&
  datum > stichtagArt5aBestaetigungEnde &&
  berechneterPreisCent > art5aAbs1DeckelCent dienstArt &&
  !bestaetigungBis15Juli2019Erfolgt

/-- Sachverhalt zur Fair-Use-Regelung (FUP) nach DVO (EU) 2025/2592 Art. 1–3. -/
structure FairUseLageDvo2025_2592 where
  /-- Art. 1 Abs. 2 DVO: Einheitliche FUP-Bedingungen für alle Tarife des Anbieters im Mitgliedstaat
      für mindestens einen Abrechnungszeitraum festgelegt. -/
  einheitlichFuerAlleTarifeUndMindestlaufzeitArt1Abs2 : Bool
  /-- Art. 1 Abs. 3 & Art. 4 DVO: Typische Nutzungsvolumina deutlich über dem GEREK-Benchmark
      (bzw. EU-Durchschnitt) regelkonform festgelegt (`some false` → `.nein`, `none` → `.offen`). -/
  volumenUeberGerekBenchmarkKonformArt1Abs3 : Option Bool
  /-- Art. 3 Abs. 1 Satz 2 i. V. m. Art. 1 Abs. 5 DVO: Hat der Verbraucher mindestens `80 %` des
      typischen Nutzungsvolumens für **Anrufe** erreicht (berechenbar über
      `fupWarnung80ProzentFaelligDvo2025_2592`)? Bei `volumenUeberschrittenAnrufe = true` gilt
      die 80-%-Schwelle erst recht als erreicht. -/
  schwelle80ProzentErreichtAnrufe : Bool := false
  /-- Art. 3 Abs. 1 Satz 2 i. V. m. Art. 1 Abs. 5 DVO: Hat der Verbraucher mindestens `80 %` des
      typischen Nutzungsvolumens für **SMS** erreicht? Bei `volumenUeberschrittenSms = true` gilt
      die 80-%-Schwelle erst recht als erreicht. -/
  schwelle80ProzentErreichtSms : Bool := false
  /-- Art. 1 Abs. 5 DVO: FUP gilt **getrennt** für Intra-EU-Anrufe (Festnetz + Mobilfunk) und
      Intra-EU-SMS. Wurde das typische Nutzungsvolumen für **Anrufe** überschritten? -/
  volumenUeberschrittenAnrufe : Bool
  /-- Art. 1 Abs. 5 DVO: Wurde das typische Nutzungsvolumen für **SMS** überschritten? -/
  volumenUeberschrittenSms : Bool
  /-- Art. 1 Abs. 4 DVO: Beschränkung der zusätzlichen Entgelte auf die **betroffenen Einheiten**
      und **nur bis zum Ende des festgelegten Zeitraums**? -/
  nurBetroffeneEinheitenBisPeriodenendeArt1Abs4 : Bool
  /-- Art. 3 Abs. 1 Satz 1 DVO: FUP-Geschäftsbedingungen einschließlich möglicher Aufschläge nach
      Art. 102 RL (EU) 2018/1972 im Verbrauchervertrag aufgenommen. -/
  vertraglicheAngabeInklAufschlaegeArt3Abs1 : Bool
  /-- Art. 3 Abs. 1 Satz 2 DVO: Unverzügliche Warnung bei Erreichen von `80 %` des Volumens einer
      typischen Nutzung einschließlich Hinweis auf mögliche Aufschläge und deren Höhe erfolgt
      (`some true` = erfolgt, `some false` = unterblieben → `.nein`, `none` = ungeklärt → `.offen`). -/
  warnungBei80ProzentMitAufschlagshoeheArt3Abs1 : Option Bool
  /-- Vertraglich vereinbarter und in der 80-%-Warnung mitgeteilter maximaler Aufschlag (in Cent
      ohne MwSt.) über den Inlandspreis hinaus. -/
  vertraglichVereinbarterAufschlagCent : Nat
deriving DecidableEq, Repr

/-- Art. 1 Abs. 5 DVO (EU) 2025/2592: Getrennte Prüfung der Volumenüberschreitung für Anrufe vs. SMS. -/
def fupUeberschrittenFuerDienstArt (f : FairUseLageDvo2025_2592) : IntraEuDienstArt → Bool
  | .anrufProMinute => f.volumenUeberschrittenAnrufe
  | .smsNachricht => f.volumenUeberschrittenSms

/-- Art. 3 Abs. 1 Satz 2 i. V. m. Art. 1 Abs. 5 DVO (EU) 2025/2592: Ist die **80-%-Warnschwelle**
    für die jeweilige Dienstart erreicht? Eine Überschreitung des typischen Nutzungsvolumens
    (`volumenUeberschritten* = true`) schließt das Erreichen von 80 % stets ein. -/
def fup80ProzentErreichtFuerDienstArt (f : FairUseLageDvo2025_2592) : IntraEuDienstArt → Bool
  | .anrufProMinute => f.schwelle80ProzentErreichtAnrufe || f.volumenUeberschrittenAnrufe
  | .smsNachricht => f.schwelle80ProzentErreichtSms || f.volumenUeberschrittenSms

/-- Art. 3 Abs. 1 Satz 2 DVO (EU) 2025/2592: **Eigenständige Prüfung der 80-%-Warnpflicht**,
    unabhängig davon, ob tatsächlich ein Aufschlag erhoben oder weiterhin nur der Inlandspreis
    berechnet wird:
    * Unterhalb von `80 %` (und ohne Volumenüberschreitung): Warnpflicht noch nicht ausgelöst (`.ja`).
    * Ab Erreichen von `80 %` oder nach Überschreitung des typischen Volumens: unverzügliche
      Warnung samt Höhe möglicher Aufschläge zwingend (`some true → .ja`, `some false → .nein`,
      `none → .offen`). -/
def fupWarnpflichtErfuelltArt3Abs1Satz2
    (f : FairUseLageDvo2025_2592) (dienstArt : IntraEuDienstArt) : Ergebnis :=
  if !fup80ProzentErreichtFuerDienstArt f dienstArt then
    .ja
  else
    vonOption f.warnungBei80ProzentMitAufschlagshoeheArt3Abs1

/-- Art. 1 Abs. 2–3 und Art. 3 Abs. 1 Satz 1 DVO (EU) 2025/2592: Sind die Grundvoraussetzungen
    einer wirksamen Fair-Use-Regelung erfüllt? -/
def fupGrundKonformDvo2025_2592 (f : FairUseLageDvo2025_2592) : Ergebnis :=
  if !f.einheitlichFuerAlleTarifeUndMindestlaufzeitArt1Abs2 ||
     !f.vertraglicheAngabeInklAufschlaegeArt3Abs1 then
    .nein
  else
    vonOption f.volumenUeberGerekBenchmarkKonformArt1Abs3

/-- Sachverhalt zur Prüfung eines Endkundenpreises für Intra-EU-Kommunikation nach Art. 5a und
    DVO (EU) 2025/2592. -/
structure IntraEuPreisLageArt5a where
  datum : DatumZahl
  verbindung : KommunikationsVerbindungArt2
  dienstArt : IntraEuDienstArt
  /-- Berechneter Endkundenpreis (ohne MwSt.) je Minute bzw. SMS in Cent. -/
  berechneterPreisCentOhneMwst : Nat
  /-- Geltender inländischer Endkundenpreis (ohne MwSt.) je Minute bzw. SMS in Cent. -/
  inlaendischerPreisCentOhneMwst : Nat
  /-- Art. 5a Abs. 2–3: Hat der Verbraucher ausdrücklich einen alternativen internationalen Tarif
      gewählt? -/
  ausdruecklicherAlternativTarifGewaehltArt5aAbs2 : Bool
  /-- Art. 5a Abs. 2 Satz 2: Wurde der Verbraucher vor der Wahl über die Art der verlorenen
      Vorteile unterrichtet? -/
  vorherUeberVerlustVorteileInformiert : Bool
  /-- Art. 5a Abs. 3: Handelt es sich um einen bereits vor/am `15. 5. 2019` bestehenden
      Alternativtarif, für den die 2-Monats-Bestätigungsfrist bis `15. 7. 2019` gilt? -/
  altTarifVor15Mai2019 : Bool := false
  /-- Art. 5a Abs. 3: Hat der Verbraucher seine Entscheidung für den Alt-Alternativtarif binnen
      2 Monaten ab dem `15. 5. 2019` (bis `15. 7. 2019`) bestätigt oder sich entsprechend geäußert? -/
  bestaetigungBis15Juli2019ErfolgtArt5aAbs3 : Bool := true
  /-- Art. 5a Abs. 6: Besteht eine gültige (1-jährige, erneuerbare) NRB-Ausnahmegenehmigung? -/
  nrbTragfaehigkeitsAusnahmeAktiv : Bool
  /-- Von der NRB nach Art. 5a Abs. 6 UAbs. 3 festgesetztes maximales Preisniveau in Cent. -/
  nrbGenehmigterHoechstpreisCent : Nat
  /-- Art. 5a Abs. 8: Hat der Anbieter freiwillig beschlossen, für inländische und
      Intra-EU-Kommunikation keine unterschiedlichen Endkundenpreise anzuwenden? -/
  anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 : Bool
  /-- DVO (EU) 2025/2592 Art. 1–3: Konkrete Ausgestaltung und Einhaltung der Fair-Use-Regelung. -/
  fupLageDvo2025_2592 : FairUseLageDvo2025_2592
  /-- Art. 5a Abs. 7 Satz 1–2: Wurde der Durchführungsrechtsakt über technische Schutzvorkehrungen
      (Frist `30. 6. 2028`) rechtzeitig erlassen? -/
  durchfuehrungsrechtsaktArt5aAbs7Erlassen : Bool
  /-- Art. 5a Abs. 7 Satz 1: Erfüllt der Tarif bzw. die Anwendung die künftigen technischen
      Schutzvorkehrungen (Nachhaltigkeit, angemessene Nutzung, Betrugsbekämpfung) des noch zu
      erlassenden Durchführungsrechtsakts (`none` solange noch nicht erlassen/geprüft → `.offen`)? -/
  schutzvorkehrungenArt5aAbs7Konform : Option Bool := none
deriving DecidableEq, Repr

/-- Getrennte Teilprüfung des **2029-Zweigs (Art. 5a Abs. 7)**:
    Abs. 7 enthält im Wortlaut **keine** ausdrückliche Befreiung von Art. 5a Abs. 1 (anders als
    Abs. 8 für die freiwillige Übergangsoption). Deshalb werden Gleichpreis (`==`), fortgeltender
    Abs.-1-Deckel (für regulierte intra-EU-Kommunikation nach Art. 2 Nr. 3) und die künftigen
    Schutzvorkehrungen des noch zu erlassenden Durchführungsrechtsakts (Frist `30. 6. 2028`)
    strikt getrennt ausgewiesen und verknüpft! -/
structure PruefungArt5aAbs7Ab2029 where
  dvo2028Erlassen : Bool
  gleichpreisArt5aAbs7 : Ergebnis
  fortgeltenderDeckelArt5aAbs1 : Ergebnis
  schutzvorkehrungenDvo2028 : Ergebnis
  gesamtergebnis : Ergebnis
deriving DecidableEq, Repr

/-- Hilfsprüfung des fortgeltenden Art. 5a Abs. 1–6 (einschließlich automatischem Tarifwechsel
    nach Art. 5a Abs. 3 bei fehlender Bestätigung nach dem `15. 7. 2019`). -/
def pruefeArt5aAbs1Bis6Deckel (l : IntraEuPreisLageArt5a) : Ergebnis :=
  if !istRegulierteIntraEuKommunikationArt2Nr3 l.verbindung then
    -- Art. 2 Nr. 3 erfasst nur ganz oder teilweise nutzungsabhängig abgerechnete Dienste!
    .offen
  else if l.ausdruecklicherAlternativTarifGewaehltArt5aAbs2 then
    if automatischerTarifwechselAufAbs1Art5aAbs3 l.datum l.dienstArt
         l.berechneterPreisCentOhneMwst l.altTarifVor15Mai2019
         l.bestaetigungBis15Juli2019ErfolgtArt5aAbs3 then
      -- Art. 5a Abs. 3: Automatischer Wechsel auf den Abs.-1-Tarif mangels Bestätigung bis 15. 7. 2019!
      vonBool (l.berechneterPreisCentOhneMwst ≤ art5aAbs1DeckelCent l.dienstArt)
    else
      vonBool l.vorherUeberVerlustVorteileInformiert
  else if l.nrbTragfaehigkeitsAusnahmeAktiv then
    vonBool (l.berechneterPreisCentOhneMwst ≤ l.nrbGenehmigterHoechstpreisCent)
  else
    vonBool (l.berechneterPreisCentOhneMwst ≤ art5aAbs1DeckelCent l.dienstArt)

/-- Getrennte Prüfung der drei Prüfungsstränge ab dem `1. 1. 2029` (Art. 5a Abs. 7 i. V. m. Abs. 1):
    1. Gleichpreis (`berechneterPreis == inlaendischerPreis`, gilt für alle Intra-EU-Kommunikation
       nach Art. 2 Nr. 7 einschl. Pauschaltarife);
    2. Fortgeltender Deckel des Art. 5a Abs. 1 (da Abs. 7 keine ausdrückliche Befreiung von Abs. 1
       enthält; für reine Pauschaltarife außerhalb von Art. 2 Nr. 3 greift Abs. 1 nicht → `.ja`);
    3. Künftige Schutzvorkehrungen des bis `30. 6. 2028` zu erlassenden Durchführungsrechtsakts
       (`none` → ehrlich `.offen`). -/
def pruefeArt5aAbs7Ab2029 (l : IntraEuPreisLageArt5a) : PruefungArt5aAbs7Ab2029 :=
  if !l.durchfuehrungsrechtsaktArt5aAbs7Erlassen then
    let deckel := pruefeArt5aAbs1Bis6Deckel l
    { dvo2028Erlassen := false
      gleichpreisArt5aAbs7 := .offen
      fortgeltenderDeckelArt5aAbs1 := deckel
      schutzvorkehrungenDvo2028 := .offen
      gesamtergebnis := deckel }
  else
    let gleichpreis :=
      vonBool (gleichpreisErfuelltArt5a l.berechneterPreisCentOhneMwst l.inlaendischerPreisCentOhneMwst)
    let abs1Deckel :=
      if istRegulierteIntraEuKommunikationArt2Nr3 l.verbindung then
        pruefeArt5aAbs1Bis6Deckel l
      else
        .ja
    let schutz := vonOption l.schutzvorkehrungenArt5aAbs7Konform
    { dvo2028Erlassen := true
      gleichpreisArt5aAbs7 := gleichpreis
      fortgeltenderDeckelArt5aAbs1 := abs1Deckel
      schutzvorkehrungenDvo2028 := schutz
      gesamtergebnis := ergebnisUnd gleichpreis (ergebnisUnd abs1Deckel schutz) }

/-- Art. 5a Abs. 1–8 i. V. m. Art. 10 Abs. 5 und DVO (EU) 2025/2592: Ist der berechnete
    Endkundenpreis (ohne MwSt.) für die Intra-EU-Kommunikation unionsrechtlich zulässig?
    * Außerhalb der Geltungsdauer (`< 20190515` oder `> 20320630`) oder außerhalb der
      `Intra-EU-Kommunikation` (z. B. Geschäftskunden, OTT/nummernunabhängig, Inlandsanruf): Art. 5a
      greift nicht (`.offen`).
    * Strikte Gleichpreisprüfung (`==`) in allen Gleichpreiszweigen: unterschiedliche Preise
      (z. B. 9 Cent Inland vs. 8 Cent intra-EU) verstoßen gegen Art. 5a Abs. 7–8 (`.nein`).
    * **Art. 5a Abs. 8 + DVO (EU) 2025/2592:**
      - Innerhalb des Volumens: erfordert wirksame, regelkonforme FUP (`fupGrundKonformDvo2025_2592`,
        Art. 1 Abs. 2–3 & Art. 3 Abs. 1 Satz 1 DVO) **und** exakte Preisgleichheit (`==`).
      - Bei Überschreitung des dienstspezifischen Volumens (Anrufe vs. SMS getrennt nach Art. 1
        Abs. 5 DVO): zusätzliche Entgelte sind nur bis Periodenende für die betroffenen Einheiten
        (Art. 1 Abs. 4), nach vertraglicher Vereinbarung und unverzüglicher 80-%-Warnung (Art. 3
        Abs. 1) sowie im Rahmen des vertraglich vereinbarten Aufschlags zulässig; selbst dann trägt
        das Fehlen einer bezifferten Euro-Obergrenze in der DVO für sich kein positives Urteil
        `.ja` über einen beliebigen Gesamtpreis (ehrlich `.offen` hinsichtlich allgemeiner
        Verbraucherschutz- und Aufsichtsgrenzen nach ErwG 9 / Art. 1 Abs. 6 DVO!).
    * **Art. 5a Abs. 7 (ab `1. 1. 2029`):** Getrennte Prüfung von Gleichpreis, fortgeltendem
      Abs.-1-Deckel und künftigen Schutzvorkehrungen via `pruefeArt5aAbs7Ab2029`. -/
def intraEuPreisZulaessigArt5a
    (lesartVakuum : LesartArt5aAbs8Vakuum2025)
    (l : IntraEuPreisLageArt5a) : Ergebnis :=
  if !istIntraEuKommunikationArt2Nr7 l.verbindung then
    .offen
  else
    let pruefeAbs1Deckel := pruefeArt5aAbs1Bis6Deckel l
    match intraEuPhaseAmDatum l.datum with
    | .vorGeltung | .ausgelaufenNach2032 => .offen
    | .preisdeckelPhase2019Bis2024 => pruefeAbs1Deckel
    | .uebergangVakuumOhneDvo2025 =>
      if !l.anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 then
        pruefeAbs1Deckel
      else
        match lesartVakuum with
        | .befreiungGesperrtOhneDvo => pruefeAbs1Deckel
        | .freiwilligeGleichpreisOptionTrotzFehlenderDvo =>
          vonBool (gleichpreisErfuelltArt5a l.berechneterPreisCentOhneMwst l.inlaendischerPreisCentOhneMwst)
    | .uebergangFreiwilligMitDvo2025_2592 =>
      if !l.anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 then
        pruefeAbs1Deckel
      else
        let f := l.fupLageDvo2025_2592
        -- Eigenständige Prüfung der FUP-Grundbedingungen (Art. 1 Abs. 2–3, Art. 3 Abs. 1 Satz 1)
        -- UND der 80-%-Warnpflicht (Art. 3 Abs. 1 Satz 2 DVO), unabhängig davon, ob tatsächlich
        -- ein Aufschlag erhoben oder weiterhin nur der Inlandspreis berechnet wird!
        let fupKonform :=
          ergebnisUnd (fupGrundKonformDvo2025_2592 f)
            (fupWarnpflichtErfuelltArt3Abs1Satz2 f l.dienstArt)
        if !fupUeberschrittenFuerDienstArt f l.dienstArt then
          -- Innerhalb des dienstspezifischen FUP-Volumens: erfordert regelkonforme FUP (einschl.
          -- unverzüglicher 80-%-Warnung ab Erreichen von 80 %) und strikte Gleichpreisanwendung (`==`)!
          ergebnisUnd fupKonform
            (vonBool (gleichpreisErfuelltArt5a l.berechneterPreisCentOhneMwst l.inlaendischerPreisCentOhneMwst))
        else if l.berechneterPreisCentOhneMwst < l.inlaendischerPreisCentOhneMwst then
          -- Unterschiedlicher Preis unterhalb des Inlandspreises: kein „zusätzliches Entgelt“
          -- nach Art. 1 Abs. 4 DVO, verstößt gegen die Gleichpreisregel.
          .nein
        else if l.berechneterPreisCentOhneMwst == l.inlaendischerPreisCentOhneMwst then
          -- Kein Aufschlag trotz FUP-Überschreitung: erfordert dennoch Einhaltung der
          -- FUP-Grundbedingungen und der eigenständigen 80-%-Warnpflicht (Art. 3 Abs. 1 Satz 2 DVO).
          fupKonform
        else
          -- Zusätzliches Entgelt nach FUP-Überschreitung (Art. 1 Abs. 4–5, Art. 3 Abs. 1 DVO):
          if !f.nurBetroffeneEinheitenBisPeriodenendeArt1Abs4 ||
             l.berechneterPreisCentOhneMwst >
               l.inlaendischerPreisCentOhneMwst + f.vertraglichVereinbarterAufschlagCent then
            .nein
          else
            -- DVO (EU) 2025/2592 enthält keine bezifferte Euro-Obergrenze für zusätzliche Entgelte;
            -- das Fehlen einer bezifferten Obergrenze trägt jedoch für sich kein positives
            -- Gesamturteil `.ja` über die Preishöhe (ErwG 9 / Art. 1 Abs. 6 DVO bleiben `.offen`).
            -- Eine verletzte FUP-Grundbedingung oder unterbliebene 80-%-Warnung (`.nein`) schlägt
            -- über `ergebnisUnd` streng durch!
            ergebnisUnd fupKonform .offen
    | .gleichpreisPhaseAb2029 =>
      (pruefeArt5aAbs7Ab2029 l).gesamtergebnis

/-- Art. 5a Abs. 4: Erfüllt der Anbieter das kostenfreie Tarifwechselrecht binnen `1` Arbeitstag
    ohne Nebenbedingungen? -/
def tarifwechselKonformArt5aAbs4
    (arbeitstageBisWechsel : Nat)
    (kostenfrei : Bool)
    (bedingungenFuerAndereVertragsbestandteile : Bool) : Bool :=
  arbeitstageBisWechsel ≤ tarifwechselFristArbeitstageArt5aAbs4 &&
  kostenfrei &&
  !bedingungenFuerAndereVertragsbestandteile

/-- Art. 3 Abs. 1 Satz 2 DVO (EU) 2025/2592: Ist die unverzügliche **80-%-Warnung** beim
    typischen Nutzungsvolumen fällig? Exakte Ganzzahlprüfung ohne Rundungsverlust:
    `verbrauchEinheiten * 100 ≥ 80 * typischesVolumenEinheiten` (bei `typischesVolumenEinheiten > 0`). -/
def fupWarnung80ProzentFaelligDvo2025_2592
    (verbrauchEinheiten typischesVolumenEinheiten : Nat) : Bool :=
  typischesVolumenEinheiten > 0 &&
  verbrauchEinheiten * 100 ≥ fupWarnSchwelleProzentDvo2025_2592 * typischesVolumenEinheiten

/-- Art. 3 Abs. 1 Satz 2 DVO (EU) 2025/2592: Eigenständige Prüfung der 80-%-Warnpflicht unmittelbar
    anhand von verbrauchten Einheiten, typischem Nutzungsvolumen und Warnstatus — unabhängig davon,
    ob der Anbieter anschließend einen Aufschlag erhebt oder weiterhin den Inlandspreis berechnet. -/
def fupWarnpflichtNachVerbrauchArt3Abs1Satz2
    (verbrauchEinheiten typischesVolumenEinheiten : Nat)
    (warnungErfolgt : Option Bool) : Ergebnis :=
  if !fupWarnung80ProzentFaelligDvo2025_2592 verbrauchEinheiten typischesVolumenEinheiten then
    .ja
  else
    vonOption warnungErfolgt

/-- Art. 2 Satz 2 DVO (EU) 2025/2592: Erfolgt die Unterrichtung der NRB über rasche
    Betrugsbekämpfungsmaßnahmen innerhalb der Höchstfrist von `5` Arbeitstagen? -/
def betrugsMeldungFristgerechtDvo2025_2592 (arbeitstageNachMassnahme : Nat) : Bool :=
  arbeitstageNachMassnahme ≤ betrugsMeldungFristArbeitstageDvo2025_2592

/-- Art. 5a Abs. 6 UAbs. 2–3: Sind die materiellen Voraussetzungen für eine 1-jährige
    NRB-Tragfähigkeitsausnahme von den Preisobergrenzen des Abs. 1 erfüllt? -/
def tragfaehigkeitsAusnahmeZulaessigArt5aAbs6
    (beweislastDurchAnbieterErfuellt : Option Bool)
    (besondereAussergewoehnlicheUmstaende : Option Bool)
    (erheblicheAuswirkungAufInlandspreise : Option Bool)
    (beantragteLaufzeitJahre : Nat) : Ergebnis :=
  if beantragteLaufzeitJahre == 0 || beantragteLaufzeitJahre > tragfaehigkeitsAusnahmeJahreArt5aAbs6 then
    .nein
  else
    ergebnisUnd (vonOption beweislastDurchAnbieterErfuellt)
      (ergebnisUnd (vonOption besondereAussergewoehnlicheUmstaende)
                   (vonOption erheblicheAuswirkungAufInlandspreise))

/-! ## 4. Musterfälle, Grenzfälle und Struktursätze -/

/-- Muster-Festnetz-Transparenz (alle 4 Geschwindigkeitswerte angegeben). -/
def musterFestnetzTransparenz : VertragsTransparenzArt4Abs1 where
  netztyp := .festnetz
  endnutzer := .verbraucher
  angabeVerkehrsmanagementUndDatenschutz_a := true
  angabeVolumenUndQosAuswirkungen_b := true
  spezialdienstImVertragGebucht := false
  angabeSpezialdienstAuswirkungen_c := false
  angabeMinimalGeschwindigkeit := true
  angabeNormalerweiseVerfuegbarGeschwindigkeit := true
  angabeMaximalGeschwindigkeit := true
  angabeGeschaetztMaximalGeschwindigkeit := false
  angabeBeworbeneGeschwindigkeit := true
  angabeAuswirkungErheblicherAbweichungAufArt3Abs1 := true
  angabeVerbraucherRechtsbehelfe_e := true
  informationenVeroeffentlichtUabs2 := true
  erlaeuterungenKlarUndVerstaendlich := some true

theorem art4_1_festnetz_vollstaendig :
    transparenzPflichtErfuelltArt4Abs1 musterFestnetzTransparenz = .ja := rfl

/-- Art. 4 Abs. 1 Buchst. d Asymmetrie: Im Festnetz führt das Weglassen der Minimal- oder
    normalerweise verfügbaren Geschwindigkeit zu `.nein`; im Mobilfunknetz genügen geschätzte
    Maximal- und beworbene Geschwindigkeit (`.ja`)! -/
theorem art4_1d_festnetz_ohne_minimal_unzulässig :
    transparenzPflichtErfuelltArt4Abs1
      { musterFestnetzTransparenz with angabeMinimalGeschwindigkeit := false } = .nein := rfl

theorem art4_1d_mobilfunk_ohne_minimal_zulaessig :
    transparenzPflichtErfuelltArt4Abs1
      { musterFestnetzTransparenz with
        netztyp := .mobilfunknetz
        angabeMinimalGeschwindigkeit := false
        angabeNormalerweiseVerfuegbarGeschwindigkeit := false
        angabeMaximalGeschwindigkeit := false
        angabeGeschaetztMaximalGeschwindigkeit := true } = .ja := rfl

/-- **Sprachfassungsabweichung Art. 4 Abs. 4 UAbs. 2 am Stichtag `29. November 2015`:**
    Ein am exakt `29. 11. 2015` geschlossener Verbrauchervertrag wird nach DE („nach dem 29. 11. 2015“)
    **nicht** erfasst (`.nein`), nach EN („from 29 November 2015“) und FR („à partir du 29 novembre
    2015“) hingegen **erfasst** (`.ja`)! -/
def musterAbweichung29Nov2015 : AbweichungsLageArt4Abs4 where
  endnutzer := .verbraucher
  vertragsAbschlussOderErneuerungDatum := 20151129
  abweichungErheblich := some true
  kontinuierlichOderRegelmaessigWiederkehrend := some true
  durchNrbZertifiziertenUeberwachungsmechanismusFestgestellt := true

theorem art4_4_stichtagskante_20151129_de_vs_enfr :
    nichtVertragskonformeLeistungArt4Abs4 .deNachDem29Nov2015 musterAbweichung29Nov2015 = .nein ∧
    nichtVertragskonformeLeistungArt4Abs4 .enFrAbDem29Nov2015 musterAbweichung29Nov2015 = .ja :=
  ⟨rfl, rfl⟩

/-- Art. 4 Abs. 4: Ab dem `30. 11. 2015` stimmen DE und EN/FR überein; ohne NRB-zertifizierten
    Überwachungsmechanismus oder bei Geschäftskunden greift die Fiktion nie. -/
theorem art4_4_ohne_zertifizierten_mechanismus_nein (lesart : LesartArt4Abs4Stichtag) :
    nichtVertragskonformeLeistungArt4Abs4 lesart
      { musterAbweichung29Nov2015 with
        vertragsAbschlussOderErneuerungDatum := 20250101
        durchNrbZertifiziertenUeberwachungsmechanismusFestgestellt := false } = .nein := by
  cases lesart <;> rfl

theorem art4_4_geschaeftskunde_ausgeschlossen (lesart : LesartArt4Abs4Stichtag) :
    nichtVertragskonformeLeistungArt4Abs4 lesart
      { musterAbweichung29Nov2015 with
        endnutzer := .geschaeftskunde
        vertragsAbschlussOderErneuerungDatum := 20250101 } = .nein := by
  cases lesart <;> rfl

/-- **Sprachfassungsabweichung Art. 9 (Überprüfungszyklus):**
    Im Jahr `2023` (und `2027`) ist nach EN/FR ein 4-Jahres-Kommissionsbericht fällig (`true`),
    während der unberichtigte deutsche Normtext nur `2019` nennt (`false`)! -/
theorem art9_vierjahreszyklus_de_vs_enfr :
    art9BerichtFaelligImJahr .enFrAlleVierJahre 2019 = true ∧
    art9BerichtFaelligImJahr .deEinmalig2019 2019 = true ∧
    art9BerichtFaelligImJahr .enFrAlleVierJahre 2023 = true ∧
    art9BerichtFaelligImJahr .deEinmalig2019 2023 = false ∧
    art9BerichtFaelligImJahr .enFrAlleVierJahre 2027 = true ∧
    art9BerichtFaelligImJahr .deEinmalig2019 2027 = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Muster-Intra-EU-Verbindung (Verbraucher in DE ruft Mobilfunk- oder Festnetznummer in FR an,
    nutzungsabhängig abgerechnet). -/
def musterIntraEuAnrufDeNachFr : KommunikationsVerbindungArt2 where
  endnutzer := .verbraucher
  nummerngebunden := true
  ursprungImMitgliedstaatInlaendischerAnbieter := .DE
  zielMitgliedstaat := .FR
  zielImNationalenNummerierungsplan := true
  ganzOderTeilweiseNutzungsbasiert := true

/-- Regelkonforme Muster-Fair-Use-Regelung nach DVO (EU) 2025/2592 Art. 1–3. -/
def musterFairUseKonformDvo2025_2592 : FairUseLageDvo2025_2592 where
  einheitlichFuerAlleTarifeUndMindestlaufzeitArt1Abs2 := true
  volumenUeberGerekBenchmarkKonformArt1Abs3 := some true
  schwelle80ProzentErreichtAnrufe := false
  schwelle80ProzentErreichtSms := false
  volumenUeberschrittenAnrufe := false
  volumenUeberschrittenSms := false
  nurBetroffeneEinheitenBisPeriodenendeArt1Abs4 := true
  vertraglicheAngabeInklAufschlaegeArt3Abs1 := true
  warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := some true
  vertraglichVereinbarterAufschlagCent := 91

def musterIntraEuPreisBasis : IntraEuPreisLageArt5a where
  datum := 20260601
  verbindung := musterIntraEuAnrufDeNachFr
  dienstArt := .anrufProMinute
  berechneterPreisCentOhneMwst := 19
  inlaendischerPreisCentOhneMwst := 9
  ausdruecklicherAlternativTarifGewaehltArt5aAbs2 := false
  vorherUeberVerlustVorteileInformiert := false
  altTarifVor15Mai2019 := false
  bestaetigungBis15Juli2019ErfolgtArt5aAbs3 := true
  nrbTragfaehigkeitsAusnahmeAktiv := false
  nrbGenehmigterHoechstpreisCent := 0
  anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := false
  fupLageDvo2025_2592 := musterFairUseKonformDvo2025_2592
  durchfuehrungsrechtsaktArt5aAbs7Erlassen := true
  schutzvorkehrungenArt5aAbs7Konform := none

/-- Exakte Preisdeckel-Grenzen nach Art. 5a Abs. 1 (`19` vs. `20` Cent/Min; `6` vs. `7` Cent/SMS). -/
theorem art5a_1_anruf_grenze_19_vs_20 :
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo musterIntraEuPreisBasis = .ja ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with berechneterPreisCentOhneMwst := 20 } = .nein :=
  ⟨rfl, rfl⟩

theorem art5a_1_sms_grenze_6_vs_7 :
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with dienstArt := .smsNachricht, berechneterPreisCentOhneMwst := 6 } = .ja ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with dienstArt := .smsNachricht, berechneterPreisCentOhneMwst := 7 } = .nein :=
  ⟨rfl, rfl⟩

/-- **Gleichpreisprüfung (Art. 5a Abs. 7–8):** Unterschiedliche Preise — auch ein niedrigerer
    Intra-EU-Preis (`8` Cent vs. `9` Cent Inland) — werden in **allen drei** Gleichpreiszweigen
    abgelehnt (`.nein`)! -/
theorem art5a_7_8_unterschiedliche_preise_stets_nein :
    intraEuPreisZulaessigArt5a .freiwilligeGleichpreisOptionTrotzFehlenderDvo
      { musterIntraEuPreisBasis with
        datum := 20250701
        berechneterPreisCentOhneMwst := 8
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 8
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20290101
        berechneterPreisCentOhneMwst := 8
        inlaendischerPreisCentOhneMwst := 9
        durchfuehrungsrechtsaktArt5aAbs7Erlassen := true
        schutzvorkehrungenArt5aAbs7Konform := some true } = .nein :=
  ⟨rfl, rfl, rfl⟩

/-- **Fair-Use-Prüfung (DVO (EU) 2025/2592 Art. 1–3):**
    * Innerhalb des Volumens bei `29/29` Cent: Ist die FUP nicht regelkonform (`some false`), ergibt
      sich `.nein` (nicht `.ja`!).
    * Getrennte Prüfung von Anrufen vs. SMS (Art. 1 Abs. 5): Eine Volumenüberschreitung bei Anrufen
      berechtigt **nicht** zu einem Aufschlag auf SMS (`.nein`).
    * Nach Überschreitung (Art. 1 Abs. 4, Art. 3 Abs. 1):
      - `0` Cent bei `9` Cent Inland → `.nein` (unterschiedlicher Preis unterhalb Inlandspreis);
      - `1.000.000` Cent bei vereinbartem Aufschlag von `91` Cent → `.nein`;
      - `1.000.000` Cent selbst bei hypothetischer Vereinbarung oder `100` Cent bei `91` Cent
        vereinbartem Aufschlag → ehrlich `.offen` (keine bezifferte Obergrenze in DVO 2025/2592,
        aber auch kein blindes `.ja` ohne Prüfung allgemeiner Verbraucherschutz- und Aufsichtsgrenzen);
      - fehlende Beschränkung auf betroffene Einheiten / Periodenende oder fehlende 80-%-Warnung → `.nein`. -/
theorem art5a_8_dvo2025_2592_fup_voraussetzungen_und_gegenproben :
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberGerekBenchmarkKonformArt1Abs3 := some false } } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        dienstArt := .smsNachricht
        berechneterPreisCentOhneMwst := 20
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberschrittenAnrufe := true
            volumenUeberschrittenSms := false } } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 0
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with volumenUeberschrittenAnrufe := true } } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 1000000
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with volumenUeberschrittenAnrufe := true } } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 1000000
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberschrittenAnrufe := true
            vertraglichVereinbarterAufschlagCent := 999991 } } = .offen ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 100
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberschrittenAnrufe := true
            nurBetroffeneEinheitenBisPeriodenendeArt1Abs4 := false } } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 100
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with volumenUeberschrittenAnrufe := true } } = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Inländischer Einheitstarif oberhalb von `0,19 EUR/Min` unter Art. 5a Abs. 8:**
    Liegt der inländische Tarif eines Prepaid-Kunden bei `29 Cent/Min`, darf ein Anbieter mit
    freiwilliger Gleichpreis-Option nach Art. 5a Abs. 8 und regelkonformer FUP innerhalb des
    FUP-Volumens `29 Cent/Min` verlangen (Befreiung von Abs. 1!), während er ohne Abs.-8-Option auf
    `19 Cent/Min` gedeckelt wäre. -/
theorem art5a_8_hoher_inlandstarif_ueber_19_cent_zulaessig :
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := false } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true } = .ja :=
  ⟨rfl, rfl⟩

/-- **352-Tage-Übergangszeitraum ohne anwendbare DVO (`1. 1. 2025`–`18. 12. 2025`, Erlass der DVO
    am `17. 12. 2025` = 351 Tage nach Frist `31. 12. 2024`, Veröffentlichung am `18. 12. 2025` =
    352 Tage nach Frist):**
    Am `1. Juli 2025` bestehen die Preisobergrenzen des Art. 5a Abs. 1 fort; die Reichweite der
    freiwilligen Befreiung nach Art. 5a Abs. 8 hängt von der Lesart ab! -/
theorem art5a_8_vakuum_2025_divergenz :
    intraEuPhaseAmDatum 20250701 = .uebergangVakuumOhneDvo2025 ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20250701
        berechneterPreisCentOhneMwst := 25
        inlaendischerPreisCentOhneMwst := 25
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true } = .nein ∧
    intraEuPreisZulaessigArt5a .freiwilligeGleichpreisOptionTrotzFehlenderDvo
      { musterIntraEuPreisBasis with
        datum := 20250701
        berechneterPreisCentOhneMwst := 25
        inlaendischerPreisCentOhneMwst := 25
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true } = .ja :=
  ⟨rfl, rfl, rfl⟩

/-- **Art. 5a Abs. 7 (2029-Zweig) — Getrennte Prüfung von Gleichpreis, fortgeltendem Abs.-1-Deckel
    und künftigen Schutzvorkehrungen:**
    * Bei `19/9` Cent ab `1. 1. 2029` mit Durchführungsrechtsakt: `.nein` (ungleiche Preise),
      ohne Durchführungsrechtsakt: Rückfall auf Abs. 1 (`.ja`).
    * Bei `29/29` Cent ab `1. 1. 2029` ohne NRB-Ausnahme oder Alternativtarif: **`.nein`** (nicht
      `.ja`!), weil Abs. 7 keine ausdrückliche Befreiung von Abs. 1 enthält!
    * Bei `9/9` Cent ab `1. 1. 2029` mit Durchführungsrechtsakt und noch ungeprüften künftigen
      Schutzvorkehrungen (`none`): ehrlich `.offen`; bei geprüften Schutzvorkehrungen (`some true`): `.ja`. -/
theorem art5a_7_2029_bedingt_und_abs1_deckel_getrennt :
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20290101
        berechneterPreisCentOhneMwst := 19
        inlaendischerPreisCentOhneMwst := 9
        durchfuehrungsrechtsaktArt5aAbs7Erlassen := true } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20290101
        berechneterPreisCentOhneMwst := 19
        inlaendischerPreisCentOhneMwst := 9
        durchfuehrungsrechtsaktArt5aAbs7Erlassen := false } = .ja ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20290101
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := false
        nrbTragfaehigkeitsAusnahmeAktiv := false
        durchfuehrungsrechtsaktArt5aAbs7Erlassen := true
        schutzvorkehrungenArt5aAbs7Konform := some true } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20290101
        berechneterPreisCentOhneMwst := 9
        inlaendischerPreisCentOhneMwst := 9
        durchfuehrungsrechtsaktArt5aAbs7Erlassen := true
        schutzvorkehrungenArt5aAbs7Konform := none } = .offen ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20290101
        berechneterPreisCentOhneMwst := 9
        inlaendischerPreisCentOhneMwst := 9
        durchfuehrungsrechtsaktArt5aAbs7Erlassen := true
        schutzvorkehrungenArt5aAbs7Konform := some true } = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Art. 5a Abs. 3 (Automatischer Tarifwechsel bei fehlender Bestätigung nach dem `15. 7. 2019`):**
    Überschreitet ein am `15. 5. 2019` bestehender Alternativtarif die Abs.-1-Obergrenzen (`25` Cent/Min)
    und bestätigt der Verbraucher diesen nicht binnen zwei Monaten bis zum `15. 7. 2019`, tritt ab
    Ablauf der Frist (`16. 7. 2019`) automatisch der Abs.-1-Tarif ein (`25` Cent → `.nein`); bei
    fristgerechter Bestätigung bleibt der Alternativtarif zulässig (`.ja`). -/
theorem art5a_3_automatischer_tarifwechsel_nach_15_juli_2019 :
    automatischerTarifwechselAufAbs1Art5aAbs3 20190715 .anrufProMinute 25 true false = false ∧
    automatischerTarifwechselAufAbs1Art5aAbs3 20190716 .anrufProMinute 25 true false = true ∧
    automatischerTarifwechselAufAbs1Art5aAbs3 20190716 .anrufProMinute 25 true true = false ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20190716
        berechneterPreisCentOhneMwst := 25
        ausdruecklicherAlternativTarifGewaehltArt5aAbs2 := true
        vorherUeberVerlustVorteileInformiert := true
        altTarifVor15Mai2019 := true
        bestaetigungBis15Juli2019ErfolgtArt5aAbs3 := false } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20190716
        berechneterPreisCentOhneMwst := 25
        ausdruecklicherAlternativTarifGewaehltArt5aAbs2 := true
        vorherUeberVerlustVorteileInformiert := true
        altTarifVor15Mai2019 := true
        bestaetigungBis15Juli2019ErfolgtArt5aAbs3 := true } = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Art. 5b Abs. 1–2 i. V. m. Art. 5 Abs. 4 UAbs. 2 Buchst. c VO (EU) Nr. 182/2011:**
    Durchführungsrechtsakte nach Art. 5a erfordern GEREK-Anhörung und das Prüfverfahren nach
    Art. 5 VO (EU) Nr. 182/2011 (Beratungsverfahren genügt nicht). Bei fehlender Stellungnahme
    innerhalb der Frist sperrt eine ablehnende **einfache Mehrheit** der Ausschussmitglieder den
    Erlass (`.nein`, Art. 5 Abs. 4 UAbs. 2 Buchst. c VO 182/2011); ohne ablehnende einfache Mehrheit
    ist der Erlass zulässig (`.ja`, wie bei DVO (EU) 2025/2592 ErwG 13); bei ungeklärter Mehrheit
    (`none`, Standard) bleibt das Ergebnis ehrlich `.offen`! -/
theorem art5b_2_pruefverfahren_vo182_2011 :
    durchfuehrungsrechtsaktVerfahrenKonformArt5b true .pruefverfahrenArt5Vo182_2011 .befuerwortend = .ja ∧
    durchfuehrungsrechtsaktVerfahrenKonformArt5b true .pruefverfahrenArt5Vo182_2011
      .keineStellungnahmeInnerhalbFrist (some true) = .nein ∧
    durchfuehrungsrechtsaktVerfahrenKonformArt5b true .pruefverfahrenArt5Vo182_2011
      .keineStellungnahmeInnerhalbFrist (some false) = .ja ∧
    durchfuehrungsrechtsaktVerfahrenKonformArt5b true .pruefverfahrenArt5Vo182_2011
      .keineStellungnahmeInnerhalbFrist none = .offen ∧
    durchfuehrungsrechtsaktVerfahrenKonformArt5b true .pruefverfahrenArt5Vo182_2011
      .keineStellungnahmeInnerhalbFrist = .offen ∧
    durchfuehrungsrechtsaktVerfahrenKonformArt5b true .pruefverfahrenArt5Vo182_2011 .ablehnend = .nein ∧
    durchfuehrungsrechtsaktVerfahrenKonformArt5b true .beratungsverfahrenArt4Vo182_2011 .befuerwortend = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Eigenständige 80-%-Warnpflicht nach Art. 3 Abs. 1 Satz 2 DVO (EU) 2025/2592:**
    Die Warnpflicht greift unabhängig davon, ob ein Aufschlag erhoben wird oder weiterhin nur der
    Inlandspreis (`29/29` Cent) berechnet wird!
    * Unterhalb von `80 %` (`79/100`): Warnung noch nicht fällig (`.ja`).
    * Ab Erreichen von `80 %` (`80/100`, noch innerhalb des Volumens) oder nach Überschreitung
      ohne Aufschlag (`29/29` Cent): fehlende Warnung (`some false`) → `.nein`, ungeklärte Warnung
      (`none`) → `.offen`, erfolgte Warnung (`some true`) → `.ja`.
    * Auch im Aufschlagszweig (`100/9` Cent) erzwingt fehlende Warnung (`some false`) `.nein`. -/
theorem dvo2025_2592_warnpflicht_eigenstaendig_ohne_aufschlag :
    fupWarnpflichtNachVerbrauchArt3Abs1Satz2 79 100 (some false) = .ja ∧
    fupWarnpflichtNachVerbrauchArt3Abs1Satz2 80 100 (some false) = .nein ∧
    fupWarnpflichtNachVerbrauchArt3Abs1Satz2 80 100 none = .offen ∧
    fupWarnpflichtNachVerbrauchArt3Abs1Satz2 100 100 (some false) = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            schwelle80ProzentErreichtAnrufe := false
            volumenUeberschrittenAnrufe := false
            warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := some false } } = .ja ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            schwelle80ProzentErreichtAnrufe := true
            volumenUeberschrittenAnrufe := false
            warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := some false } } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            schwelle80ProzentErreichtAnrufe := true
            volumenUeberschrittenAnrufe := false
            warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := none } } = .offen ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberschrittenAnrufe := true
            warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := some false } } = .nein ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberschrittenAnrufe := true
            warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := none } } = .offen ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 29
        inlaendischerPreisCentOhneMwst := 29
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberschrittenAnrufe := true
            warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := some true } } = .ja ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 100
        inlaendischerPreisCentOhneMwst := 9
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with
            volumenUeberschrittenAnrufe := true
            warnungBei80ProzentMitAufschlagshoeheArt3Abs1 := some false } } = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Grenzfälle zu Art. 5a Abs. 4 (1-Arbeitstag-Wechsel), Art. 3 Abs. 1 DVO (EU) 2025/2592 (80 %)
    und Art. 2 DVO (EU) 2025/2592 (5 Arbeitstage):** -/
theorem art5a_4_wechselfrist_grenze :
    tarifwechselKonformArt5aAbs4 1 true false = true ∧
    tarifwechselKonformArt5aAbs4 2 true false = false ∧
    tarifwechselKonformArt5aAbs4 1 false false = false ∧
    tarifwechselKonformArt5aAbs4 1 true true = false :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem dvo2025_2592_80prozent_grenze :
    fupWarnung80ProzentFaelligDvo2025_2592 79 100 = false ∧
    fupWarnung80ProzentFaelligDvo2025_2592 80 100 = true ∧
    fupWarnung80ProzentFaelligDvo2025_2592 80 0 = false :=
  ⟨rfl, rfl, rfl⟩

theorem dvo2025_2592_betrugsmeldung_grenze :
    betrugsMeldungFristgerechtDvo2025_2592 5 = true ∧
    betrugsMeldungFristgerechtDvo2025_2592 6 = false :=
  ⟨rfl, rfl⟩

theorem art5a_6_ausnahme_laufzeit_grenze :
    tragfaehigkeitsAusnahmeZulaessigArt5aAbs6 (some true) (some true) (some true) 1 = .ja ∧
    tragfaehigkeitsAusnahmeZulaessigArt5aAbs6 (some true) (some true) (some true) 2 = .nein ∧
    tragfaehigkeitsAusnahmeZulaessigArt5aAbs6 none (some true) (some true) 1 = .offen :=
  ⟨rfl, rfl, rfl⟩

end EuLawLean.OffenesInternet
