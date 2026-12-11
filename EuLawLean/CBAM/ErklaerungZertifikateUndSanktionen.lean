import EuLawLean.CBAM.GeltungSchwellenUndAnmelder

/-!
# CBAM-Verordnung (VO (EU) 2023/956 i. d. F. Omnibus-I VO (EU) 2025/2083): Zeitleiste, CBAM-Erklärung, Emissionen, Zertifikate, Rückkauf, Löschung und Sanktionen (Art. 6–10a, 18–24, 26, 30–36, Anhänge IV–VI)

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/956** in der konsolidierten Omnibus-I-Fassung vom 20. Oktober 2025
  (`02023R0956-20251020`, i. d. F. `VO (EU) 2025/2083` und Berichtigungen ABl. L 163/2023 sowie
  ABl. L, 2025/90902).
* **Amtsblatt-Erstfassung `32023R0956`** (16. 5. 2023) zum Vergleich der vor Omnibus-I geltenden
  Fristen (`31. Mai`, `30. Juni`, `1. Juli`), der früheren `80 %`-Quartalsquote (Art. 22 Abs. 2
  a. F.) und der früheren `1/3`-Rückkaufgrenze (Art. 23 Abs. 2 a. F.).
* **Omnibus-I-Änderungsverordnung `32025R2083`** (ABl. L, 2025/2083 vom 17. 10. 2025, in Kraft
  seit `20. 10. 2025`).

CELLAR- und Mehrsprachenprüfung (DE/EN/FR, Stand Dezember 2026):
* **`02023R0956-20251020` Art. 21 Abs. 2 (sprachübergreifender Redaktionsverweis in DE, EN, FR,
  `V`/`W1`):** Alle drei Sprachfassungen verpflichten die Kommission (bereits seit `32023R0956`)
  zur wöchentlichen Veröffentlichung des *„gemäß **Absatz 1 Unterabsatz 2** berechneten
  Durchschnittspreises“* (EN: *„as referred to in the second subparagraph of paragraph 1“*; FR:
  *„visé au paragraphe 1, deuxième alinéa“*). Absatz 1 Unterabsatz 2 regelt im Wortlaut die
  Ersatzberechnung für auktionsfreie Wochen; die Veröffentlichung der 2026-Quartalsdurchschnitte
  nach Absatz 1a ist indes über **Art. 21 Abs. 3** und **Durchführungsverordnung (EU) 2025/2548**
  (Art. 1 und 4 für die Quartalspreise 2026 bzw. Art. 5 und 8 für die Wochenpreise ab 2027)
  rechtsverbindlich abgedeckt.
* **`02023R0956-20251020` Art. 22 Abs. 1 (redaktioneller Rechtsgrundverweis auf Art. 8 nach
  Omnibus-I, `V`/`W1`):** Der Verweis in Art. 22 Abs. 1 auf **Art. 6 Abs. 2 Buchst. c** ist
  sachlich zutreffend und beabsichtigt (identisch schon in `32023R0956`), da Art. 6 Abs. 2
  Buchst. c die abzugebende Netto-Zertifikatszahl nach Abzug gemäß Art. 9 und Anpassung gemäß
  Art. 31 bezeichnet. Lediglich der nicht nachgeführte Halbsatz *„und gemäß Artikel 8 geprüften“*
  ist nach Omnibus-I als bloßer Rechtsgrundverweis zu lesen, da Art. 8 Abs. 1 (i. V. m. Art. 6
  Abs. 2 Buchst. b) ausschließlich tatsächliche Emissionen erfasst und keine Prüfung von
  Standardwerten kennt.
* **`02023R0956-20251020` Art. 23 Abs. 2 UAbs. 1 (FR-Sprachdivergenz gegenüber DE/EN, `S`/`W2`):**
  Die Rückkauf-Obergrenze richtet sich nach DE (*„im Kalenderjahr **des Erwerbs**“*) und EN
  (*„during the calendar year **of the purchase**“*) nach der Art.-22-Abs.-2-Kaufpflicht im
  Erwerbsjahr; **FR** verschiebt die Bezugsgröße (auch im Änderungsrechtsakt `32025R2083`) um ein
  Jahr nach hinten (*„au cours de l’année civile **précédant l’achat**“*), was bei im Jahr 2027
  gekauften Zertifikaten auf das Jahr 2026 verweist, in dem Art. 22 Abs. 2 noch nicht galt
  (Rückkaufgrenze `0` im Jahr 2028!).
* **`02023R0956-20251020` Art. 23 Abs. 2a (einheitliche Befristung auf 2027):** Obwohl im DE-Text
  das Wort *„nur“* gegenüber EN (*„may only be repurchased in 2027“*) und FR (*„ne peuvent être
  rachetés qu’en 2027“*) fehlt, nennt auch DE ausdrücklich das Jahr 2027 (*„2027 zurückgekauft
  werden“*); zusammen mit der Frist bis `31. Oktober` (Art. 23 Abs. 1) und der Total-Löschung aller
  2026er Zertifikate am `1. November 2027` (Art. 24 Abs. 2) ist der Rückkauf in allen Sprachfassungen
  eindeutig auf 2027 beschränkt (keine abweichende DE-Lesart).
* **`02023R0956-20251020` Art. 19 Abs. 4 (DE-Zeichensetzungsversehen seit `32023R0956`):**
  *„Informationen. und die Kommission“* (ohne Auswirkung auf den Normgehalt); die 1- vs. 4-Jahres-
  Frist betrifft zudem allein die vorläufige Orientierungsberechnung der Kommission (*„for
  indicative purposes“*, `G`/`W1`), während Art. 19 Abs. 5 und Art. 26 Abs. 4 keine solche Frist
  enthalten.
* **`02023R0956-20251020` Art. 18 Abs. 1:** Durch Omnibus-I gestrichen (`—————`), sodass Art. 18
  mit Absatz `(2)` beginnt.

Modelliert:
* **Gesamtzeitleiste (Art. 32, Art. 36, Art. 6, 10a, 20, 22–24, 30 & Art. 2 VO 2025/2083):**
  Alle Stichtage `20230517` bis `20280101` inkl. Übergangszeitraum (`20231001`–`20251231`),
  Omnibus-I-Inkrafttreten (`20251020`), Regelphasenbeginn (`20260101`), Prüfer-Registrierungsstart
  (`20260901`), Beginn der 50-%-Quartalsquote (`20270101`), Zertifikatsverkaufsstart (`20270201`),
  Ersterklärung & Abgabe (`20270930`), Rückkauffrist (`20271031`) und Löschung (`20271101`) sowie
  das 1-Tages-Fenster zwischen Rückkauffrist und entschädigungsloser Löschung.
* **Graue Emissionen, Prüfung, CO2-Preisabzug und kostenlose EU-EHS-Zuteilung (Art. 6–10a, 18,
  19, 31, Anhänge IV–VI):** Tatsächliche Emissionen vs. Standardwerte (mit Aufschlag), Prüfpflicht
  nach Art. 6 Abs. 2 Buchst. b & Art. 8 Abs. 1 (ausschließlich für tatsächliche Emissionen),
  5 kumulative Strom-Kriterien für tatsächliche Emissionen (Anhang IV Nr. 5 inkl. `550 g CO2/kWh`),
  Drittlands-CO2-Preisabzug (tatsächlich gezahlt nur bei tatsächlichen Emissionen vs. jährliche
  Standard-CO2-Preise ab 2027 nach Art. 9 Abs. 4), Anpassung für kostenlose EU-EHS-Zuteilung
  (Art. 31), 4-Jahres-Aufbewahrung (Art. 7 Abs. 6, Art. 9 Abs. 3) und 1- vs. 4-Jahres-
  Orientierungsfrist der Kommission (Art. 19 Abs. 4).
* **Zertifikate (Art. 20–24):** Wöchentlicher vs. 2026-quartalsweiser Preis (Art. 21 Abs. 1 & 1a,
  DurchfVO (EU) 2025/2548), 50-%-Quartalsquote ab 2027 (vs. 80 % a. F.) samt Q+1-Frist bei
  unterjähriger 50-t-Überschreitung (Art. 22 Abs. 2a), Rückkauf-Obergrenzen (Omnibus-I
  Art.-22-Abs.-2-Pflicht bzw. 100 % bei Unterschreitung von 50 t vs. `1/3` a. F. vs.
  FR-Vorjahreslesart), einheitliche 2027-Beschränkung nach Art. 23 Abs. 2a und Löschung am
  `1. November` samt Rechtsstreit-Aussetzung (Art. 24 Abs. 3).
* **Sanktionen (Art. 26):** 1× EU-EHS-Überschreitungssanktion + fortbestehende Abgabepflicht
  (Art. 26 Abs. 1, 1a & 3), 3×–5× Sanktion bei unzulässiger Einfuhr (Art. 26 Abs. 2),
  Omnibus-I-Minderung bis auf 1× bei ≤ 10 % Schwellenüberschreitung (`≤ 55 000 kg`) oder
  Art.-17-Abs.-7a-Ablehnung (Art. 26 Abs. 2a UAbs. 2) mit ehrlicher dreiwertiger Modellierung
  (`LesartMinderungUmgehungArt26` / `.offen`) für das Verhältnis zu Art. 25a Abs. 4 UAbs. 3 —
  samt Vergleich der Abgabepflicht-Rechtsfolge (Art. 26 Abs. 2a UAbs. 1–2 befreit den nicht
  zugelassenen Einführer ohne Registerkonto bei Bemessung nach Abs. 4a auf Standardwertbasis;
  Art. 26 Abs. 3 hält die Abgabepflicht des zugelassenen Anmelders aufrecht, `K`/`W2`).

Nicht modelliert:
* Jährliche Euro-Fortschreibung der EU-EHS-Überschreitungssanktion nach Art. 16 Abs. 4
  RL 2003/87/EG (HVPI-Indexierung) sowie konkrete wöchentliche/quartalsweise EU-EHS-Auktionspreise
  (werden als exakte `Nat`-Beträge in vollen EUR übergeben).
* Sekundärrechtliche Durchführungsrechtsakte zu Standardwerten, Aufschlägen, kostenlosen
  Zuteilungs-Benchmarks und Prüfungs-Wesentlichkeitsschwellen (Art. 7 Abs. 7, Art. 8 Abs. 3,
  Art. 9 Abs. 5, Art. 31 Abs. 2).
-/

namespace EuLawLean.CBAM

open EuLawLean

/-! ## Wörtliche Zitate (`02023R0956-20251020`, `32023R0956`, `32025R2083`) -/

def zitat_art6_1_2 : Zitat := zitat "02023R0956-20251020" "Art. 6 Abs. 1–2"
  "Jeder zugelassene CBAM-Anmelder nutzt das in Artikel 14 genannte CBAM-Register, um bis zum \
  30. September jedes Jahres, und zum ersten Mal im Jahr 2027 für das Jahr 2026, eine \
  CBAM-Erklärung für das vorangegangene Kalenderjahr vorzulegen."

def zitat_art6_2_b : Zitat := zitat "02023R0956-20251020" "Art. 6 Abs. 2 Buchst. b"
  "die gesamten grauen Emissionen der unter Buchstabe a genannten Waren in Tonnen CO2e-Emissionen \
  pro Megawattstunde Strom oder, bei anderen Waren, in Tonnen CO2e-Emissionen pro Tonne der \
  jeweiligen Warenart, berechnet gemäß Artikel 7 und — bei Ermittlung der grauen Emissionen auf \
  Grundlage der tatsächlichen Emissionen — überprüft gemäß Artikel 8;"

def zitat_art6_5 : Zitat := zitat "02023R0956-20251020" "Art. 6 Abs. 5"
  "Handelt es sich bei den eingeführten Waren um Rückwaren gemäß Artikel 203 der Verordnung (EU) \
  Nr. 952/2013, gibt der zugelassene CBAM-Anmelder in der CBAM-Erklärung separat „Null“ für die \
  gesamten grauen Emissionen an, die diesen Waren entsprechen."

def zitat_art7_6 : Zitat := zitat "02023R0956-20251020" "Art. 7 Abs. 6"
  "Der zugelassene CBAM-Anmelder bewahrt die in Absatz 5 genannten Aufzeichnungen der Informationen, \
  einschließlich des Berichts des Prüfers, bis zum Ende des vierten Jahres nach dem Jahr auf, in \
  dem die CBAM-Erklärung vorgelegt wurde oder hätte vorgelegt werden müssen."

def zitat_art8_1 : Zitat := zitat "02023R0956-20251020" "Art. 8 Abs. 1"
  "Werden die grauen Emissionen auf der Grundlage der tatsächlichen Emissionen ermittelt, so sorgt \
  der zugelassene CBAM-Anmelder dafür, dass die in der CBAM-Erklärung gemäß Artikel 6 angegebenen \
  gesamten grauen Emissionen von einem gemäß Artikel 18 akkreditierten Prüfer auf der Grundlage \
  der in Anhang VI angegebenen Prüfungsgrundsätze geprüft werden."

def zitat_art9_1_4 : Zitat := zitat "02023R0956-20251020" "Art. 9 Abs. 1"
  "Wenn die grauen Emissionen auf der Grundlage der tatsächlichen Emissionen ermittelt werden, kann \
  ein zugelassener CBAM-Anmelder in der CBAM-Erklärung eine Verringerung der Anzahl der abzugebenden \
  CBAM-Zertifikate geltend machen, sodass dem in einem Drittland für die angegebenen grauen \
  Emissionen gezahlten CO2-Preis Rechnung getragen wird."

def zitat_art9_4 : Zitat := zitat "02023R0956-20251020" "Art. 9 Abs. 4"
  "Werden die grauen Emissionen auf der Grundlage von Standardwerten ermittelt, so kann eine \
  Verringerung nur unter Bezugnahme auf die jährlichen Standard-CO2-Preise in Anspruch genommen \
  werden."

def zitat_art10a_1 : Zitat := zitat "02023R0956-20251020" "Art. 10a Abs. 1"
  "Der Prüfer stellt einen Antrag auf Registrierung innerhalb von zwei Monaten nach dem Tag, an dem \
  die Akkreditierung erteilt wurde, allerdings nicht vor dem 1. September 2026."

def zitat_art19_4 : Zitat := zitat "02023R0956-20251020" "Art. 19 Abs. 4"
  "und die Kommission nimmt eine vorläufige Berechnung der Gesamtzahl der CBAM-Zertifikate vor, die \
  spätestens bis zum 31. Dezember des Jahres hätten abgegeben werden müssen, das auf das Jahr folgt, \
  in dem die CBAM-Erklärung hätte vorgelegt werden müssen, oder bis spätestens zum 31. Dezember des \
  vierten Jahres, das auf das Jahr folgt, in dem die falsche CBAM-Erklärung abgegeben wurde."

def zitat_art20_1 : Zitat := zitat "02023R0956-20251020" "Art. 20 Abs. 1"
  "Ab dem 1. Februar 2027 verkaufen die Mitgliedstaaten über eine zentrale gemeinsame Plattform \
  CBAM-Zertifikate an zugelassene CBAM-Anmelder, die in dem jeweiligen Mitgliedstaat niedergelassen \
  sind."

def zitat_art21_1a_2 : Zitat := zitat "02023R0956-20251020" "Art. 21 Abs. 2"
  "Die Kommission veröffentlicht den gemäß Absatz 1 Unterabsatz 2 berechneten Durchschnittspreis am \
  ersten Arbeitstag der folgenden Kalenderwoche auf ihrer Website oder auf eine andere geeignete Art \
  und Weise."

def zitat_art22_1 : Zitat := zitat "02023R0956-20251020" "Art. 22 Abs. 1"
  "Der zugelassene CBAM-Anmelder gibt bis zum 30. September jedes Jahres, und zum ersten Mal im Jahr \
  2027 für das Jahr 2026, über das CBAM-Register eine Anzahl von CBAM-Zertifikaten ab, die den für \
  das Kalenderjahr vor der Abgabe gemäß Artikel 6 Absatz 2 Buchstabe c angegebenen und gemäß \
  Artikel 8 geprüften grauen Emissionen entspricht."

def zitat_art22_2_2a : Zitat := zitat "02023R0956-20251020" "Art. 22 Abs. 2–2a"
  "Ab 2027 stellt der zugelassene CBAM-Anmelder sicher, dass die Anzahl der CBAM-Zertifikate auf \
  seinem Konto im CBAM-Register am Ende eines jeden Quartals mindestens 50 % der grauen Emissionen \
  aller Waren entspricht, die er seit Beginn des Kalenderjahres eingeführt hat;"

def zitat_art22_2_erstfassung : Zitat := zitat "32023R0956" "Art. 22 Abs. 2"
  "Der zugelassene CBAM-Anmelder stellt sicher, dass die Anzahl an CBAM-Zertifikaten auf seinem \
  Konto im CBAM-Register am Ende jedes Quartals mindestens 80 % der anhand von Standardwerten nach \
  den in Anhang IV beschriebenen Verfahren ermittelten grauen Emissionen entspricht, die mit allen \
  Waren verbunden sind, die er seit Beginn des Kalenderjahrs eingeführt hat."

def zitat_art23_1_2 : Zitat := zitat "02023R0956-20251020" "Art. 23 Abs. 1–2"
  "Der zugelassene CBAM-Anmelder reicht das Ersuchen um Rückkauf jeweils bis zum 31. Oktober des \
  Jahres ein, in dem die CBAM-Zertifikate abgegeben wurden. (2) Die Anzahl der CBAM-Zertifikate, die \
  nach Maßgabe von Absatz 1 zurückgekauft werden können, ist auf die Gesamtzahl der CBAM-Zertifikate \
  begrenzt, zu deren Ankauf der zugelassene CBAM-Anmelder gemäß Artikel 22 Absatz 2 im Kalenderjahr \
  des Erwerbs der CBAM-Zertifikate verpflichtet war."

def zitat_art23_2a_de : Zitat := zitat "02023R0956-20251020" "Art. 23 Abs. 2a"
  "Abweichend von Absatz 2 können CBAM-Zertifikate, die im Jahr 2027 in Bezug auf die grauen \
  Emissionen für das Jahr 2026 erworben wurden, 2027 zurückgekauft werden."

def zitat_art23_2_erstfassung : Zitat := zitat "32023R0956" "Art. 23 Abs. 2"
  "Die Anzahl der Zertifikate, die nach Maßgabe von Absatz 1 zurückgekauft werden können, ist auf \
  ein Drittel der Gesamtzahl der CBAM-Zertifikate begrenzt, die der zugelassene CBAM-Anmelder im \
  vorangegangenen Kalenderjahr gekauft hat."

def zitat_art24_1_2 : Zitat := zitat "02023R0956-20251020" "Art. 24 Abs. 1–2"
  "Die Kommission löscht am 1. November jedes Jahres alle CBAM-Zertifikate, die in dem Jahr vor dem \
  vorangegangenen Kalenderjahr gekauft wurden und auf dem Konto eines zugelassenen CBAM-Anmelders im \
  CBAM-Register verblieben sind. Diese CBAM-Zertifikate werden ohne Ausgleich gelöscht. (2) \
  Abweichend von Absatz 1 löscht die Kommission am 1. November 2027 alle CBAM-Zertifikate, die in \
  Bezug auf die grauen Emissionen für das Jahr 2026 gekauft wurden. Diese CBAM-Zertifikate werden \
  ohne Ausgleich gelöscht."

def zitat_art24_erstfassung : Zitat := zitat "32023R0956" "Art. 24"
  "Die Kommission löscht am 1. Juli jedes Jahres alle CBAM-Zertifikate, die in dem Jahr vor dem \
  vorangegangenen Kalenderjahr gekauft wurden und auf dem Konto eines zugelassenen CBAM-Anmelders im \
  CBAM-Register verblieben sind."

def zitat_art26_1_1a : Zitat := zitat "02023R0956-20251020" "Art. 26 Abs. 1"
  "Diese Sanktion entspricht der Sanktion wegen Emissionsüberschreitung gemäß Artikel 16 Absatz 3 \
  der Richtlinie 2003/87/EG, erhöht gemäß Artikel 16 Absatz 4 der genannten Richtlinie, für das Jahr \
  der Einfuhr der Waren. Die Sanktion gilt für jedes CBAM-Zertifikat, das der zugelassene \
  CBAM-Anmelder nicht abgegeben hat."

def zitat_art26_2_2a : Zitat := zitat "02023R0956-20251020" "Art. 26 Abs. 2a"
  "Abweichend von Unterabsatz 1 des vorliegenden Absatzes kann die zuständige Behörde die in \
  Absatz 2 des vorliegenden Artikels vorgesehene Sanktion mindern, wenn ein Einführer den \
  massenbasierten Schwellenwert um höchstens 10 % dieses Schwellenwerts überschritten hat, oder in \
  den in Artikel 17 Absatz 7a genannten Fällen. Diese Sanktion muss wirksam, verhältnismäßig und \
  abschreckend sein und darf nicht niedriger sein als die in Absatz 1 vorgesehene Sanktion. Die \
  Zahlung der Sanktion befreit den Einführer von der Verpflichtung zur Vorlage einer CBAM-Erklärung \
  und zur Abgabe von CBAM-Zertifikaten im Zusammenhang mit diesen Einfuhren."

def zitat_art26_3 : Zitat := zitat "02023R0956-20251020" "Art. 26 Abs. 3"
  "Die Zahlung der Sanktion gemäß den Absätzen 1 und 1a entbindet den zugelassenen CBAM-Anmelder \
  nicht von der Verpflichtung, die für ein bestimmtes Jahr ausstehende Anzahl an CBAM-Zertifikaten \
  abzugeben."

def zitat_art31_1 : Zitat := zitat "02023R0956-20251020" "Art. 31 Abs. 1"
  "Die gemäß Artikel 22 der vorliegenden Verordnung abzugebende Anzahl von CBAM-Zertifikaten wird \
  entsprechend angepasst, um dem Umfang Rechnung zu tragen, in dem EU-EHS-Zertifikate nach Maßgabe \
  von Artikel 10a der Richtlinie 2003/87/EG Anlagen kostenlos zugeteilt werden, die innerhalb der \
  Union die in Anhang I der vorliegenden Verordnung aufgelisteten Waren herstellen."

def zitat_art32 : Zitat := zitat "02023R0956-20251020" "Art. 32"
  "Während des Übergangszeitraums vom 1. Oktober 2023 bis zum 31. Dezember 2025 beschränken sich die \
  nach der vorliegenden Verordnung geltenden Pflichten des Einführers auf die Berichtspflichten \
  gemäß den Artikeln 33, 34 und 35 der vorliegenden Verordnung."

def zitat_art36_2 : Zitat := zitat "02023R0956-20251020" "Art. 36 Abs. 2"
  "Sie gilt ab dem 1. Oktober 2023. Abweichend davon gilt: a) Die Artikel 5, 10, 14, 16 und 17 \
  gelten ab dem 31. Dezember 2024; b) Artikel 2 Absatz 2 und Artikel 2a, 4, 6 bis 9, 10a, 15, 19 und \
  21, die Artikel 22 Absatz 1 und Absatz 3 sowie die Artikel 23 bis 27 und 31 gelten ab dem 1. Januar \
  2026; c) Artikel 22 Absatz 2 gilt ab dem 1. Januar 2027; d) Artikel 20 Absätze 1, 3, 4 und 5 gelten \
  ab dem 1. Februar 2027."

def zitat_omnibusI_art2 : Zitat := zitat "32025R2083" "Art. 2"
  "Diese Verordnung tritt am dritten Tag nach ihrer Veröffentlichung im Amtsblatt der Europäischen \
  Union in Kraft."

def zitat_anhang_iv_5_c : Zitat := zitat "02023R0956-20251020" "Anhang IV Nr. 5"
  "die Stromerzeugungsanlage stößt Emissionen von nicht mehr als 550 g CO2 aus fossilen Brennstoffen \
  je Kilowattstunde Strom aus;"

/-! ## 1. Vollständige Stichtagschronologie (Art. 32, Art. 36, Art. 2 VO 2025/2083) -/

/-- Inkrafttreten der Erstfassung VO (EU) 2023/956 (Tag nach ABl. 16. 5. 2023): `17. Mai 2023`. -/
def stichtagInkrafttretenErstfassung : DatumZahl := 20230517
/-- Ende des Übergangszeitraums (Art. 32): `31. Dezember 2025`. -/
def stichtagUebergangEnde : DatumZahl := 20251231
/-- Geltung von Art. 5, 10, 14, 16, 17 (Register & Zulassungsanträge, Art. 36 Abs. 2 Buchst. a): `31. Dezember 2024`. -/
def stichtagRegisterUndZulassung : DatumZahl := 20241231
/-- Inkrafttreten Omnibus-I VO (EU) 2025/2083 (3. Tag nach ABl. 17. 10. 2025): `20. Oktober 2025`. -/
def stichtagOmnibusIInkrafttreten : DatumZahl := 20251020
/-- Frühester Tag für Registrierungsanträge akkreditierter Prüfer (Art. 10a Abs. 1): `1. September 2026`. -/
def stichtagPrueferRegistrierungStart : DatumZahl := 20260901
/-- Geltung von Art. 22 Abs. 2 (50-%-Quartalsquote, Art. 36 Abs. 2 Buchst. c): `1. Januar 2027`. -/
def stichtagQuartalsquote50Start : DatumZahl := 20270101
/-- Geltung von Art. 20 Abs. 1, 3, 4, 5 (Start Zertifikatsverkauf, Art. 36 Abs. 2 Buchst. d): `1. Februar 2027`. -/
def stichtagZertifikatsVerkaufStart : DatumZahl := 20270201
/-- Erste jährliche CBAM-Erklärung und Zertifikatsabgabe für 2026 (Art. 6 Abs. 1, Art. 22 Abs. 1): `30. September 2027`. -/
def stichtagErsteErklaerungUndAbgabe : DatumZahl := 20270930
/-- Erste Rückkauf-Antragsfrist für 2026-Zertifikate (Art. 23 Abs. 1 & 2a): `31. Oktober 2027`. -/
def stichtagErsterRueckkauf : DatumZahl := 20271031
/-- Entschädigungslose Löschung aller für 2026-Emissionen gekauften Zertifikate (Art. 24 Abs. 2): `1. November 2027`. -/
def stichtagErsteLoeschung2026 : DatumZahl := 20271101
/-- Erster Zweijahresbericht der Kommission (Art. 30 Abs. 6): `1. Januar 2028`. -/
def stichtagKommissionsberichtArt30Abs6 : DatumZahl := 20280101

/-- Zeitliche Regelungsphasen der CBAM-Verordnung (Art. 32, Art. 36). -/
inductive CbamRegimePhase where
  /-- Vor dem `1. 10. 2023`: noch nicht anwendbar. -/
  | vorGeltungsbeginn
  /-- `1. 10. 2023` bis `31. 12. 2025`: Übergangszeitraum — ausschließlich Quartalsberichtspflichten
      nach Art. 32–35 (ohne finanzielle Ausgleichspflicht). -/
  | uebergangszeitraumNurBerichtArt32
  /-- `1. 1. 2026` bis `31. 1. 2027`: Regelphase (Zulassung, 50-t-Schwelle, Emissionsaufzeichnung),
      aber Zertifikatsverkauf nach Art. 20 Abs. 1 noch **nicht** eröffnet! -/
  | regelphaseVorZertifikatsverkauf
  /-- Ab `1. 2. 2027`: Vollbetrieb einschließlich Zertifikatskauf (Art. 20), 50-%-Quartalsquote
      (Art. 22 Abs. 2), Abgabe (`30. 9.`), Rückkauf (`31. 10.`) und Löschung (`1. 11.`). -/
  | regelphaseVollbetriebMitZertifikatsverkauf
deriving DecidableEq, Repr

/-- Bestimmt die maßgebliche CBAM-Phase zu einem Kalenderdatum (`JJJJMMTT`). -/
def cbamPhaseAmDatum (datum : DatumZahl) : CbamRegimePhase :=
  if datum < stichtagUebergangBeginn then
    .vorGeltungsbeginn
  else if datum ≤ stichtagUebergangEnde then
    .uebergangszeitraumNurBerichtArt32
  else if datum < stichtagZertifikatsVerkaufStart then
    .regelphaseVorZertifikatsverkauf
  else
    .regelphaseVollbetriebMitZertifikatsverkauf

/-- Normgruppen mit unterschiedlichem Geltungsbeginn nach Art. 36 Abs. 2 (`02023R0956-20251020`). -/
inductive CbamNormGruppeArt36 where
  | uebergangsBerichtspflichtArt32Bis35
  | zulassungUndRegisterArt5_10_14_16_17
  | regelphaseKernArt2a_4_6Bis9_23Bis27_31
  | prueferRegistrierungArt10aAbs1
  | quartalsquote50ProzentArt22Abs2
  | zertifikatsVerkaufArt20Abs1_3_4_5
deriving DecidableEq, Repr

/-- Gesetzlicher Geltungsbeginn je Normgruppe gemäß Art. 36 Abs. 2 und Art. 10a Abs. 1. -/
def geltungsbeginnNormGruppe : CbamNormGruppeArt36 → DatumZahl
  | .uebergangsBerichtspflichtArt32Bis35 => stichtagUebergangBeginn
  | .zulassungUndRegisterArt5_10_14_16_17 => stichtagRegisterUndZulassung
  | .regelphaseKernArt2a_4_6Bis9_23Bis27_31 => stichtagRegelphaseBeginn
  | .prueferRegistrierungArt10aAbs1 => stichtagPrueferRegistrierungStart
  | .quartalsquote50ProzentArt22Abs2 => stichtagQuartalsquote50Start
  | .zertifikatsVerkaufArt20Abs1_3_4_5 => stichtagZertifikatsVerkaufStart

/-- Prüft, ob die jeweilige Normgruppe am Stichtag bereits gilt (bei Übergangsberichten zeitlich
    begrenzt auf den Übergangszeitraum `20231001`–`20251231`). -/
def normGruppeAktivAmDatum (n : CbamNormGruppeArt36) (datum : DatumZahl) : Bool :=
  match n with
  | .uebergangsBerichtspflichtArt32Bis35 =>
    datum ≥ stichtagUebergangBeginn && datum ≤ stichtagUebergangEnde
  | _ => datum ≥ geltungsbeginnNormGruppe n

/-! ## 2. Graue Emissionen, Prüfung, CO2-Preisabzug und Aufbewahrung (Art. 6–10a, 18, 19, 31) -/

/-- Methode zur Ermittlung der grauen Emissionen nach Art. 7 Abs. 2–4 und Anhang IV. -/
inductive EmissionsErmittlungsMethode where
  /-- Tatsächliche Emissionen auf Grundlage von Primärdaten (Anhang IV Nr. 2–3 bzw. Nr. 5–6). -/
  | tatsaechlicheEmissionen
  /-- Standardwerte inkl. proportionalem Aufschlag (Anhang IV Nr. 4.1) bzw. Strom-Standardwerte
      (Anhang IV Nr. 4.2). -/
  | standardwerte
deriving DecidableEq, Repr

/-- Ist eine Prüfung der grauen Emissionen durch einen nach Art. 18 akkreditierten Prüfer
    erforderlich (**Art. 6 Abs. 2 Buchst. b** & **Art. 8 Abs. 1**)?
    * `true` ausschließlich bei Ermittlung auf Grundlage **tatsächlicher Emissionen**.
    * `false` bei Verwendung von **Standardwerten** (Art. 8 kennt keine Prüfung von Standardwerten;
      der nach Omnibus-I nicht nachgeführte Halbsatz *„und gemäß Artikel 8 geprüften“* in Art. 22
      Abs. 1 ist ein bloßer Rechtsgrundverweis, während der Verweis auf Art. 6 Abs. 2 Buchst. c
      zutreffend die abzugebende Netto-Zertifikatszahl bezeichnet). -/
def pruefungDurchAkkreditiertenPrueferErforderlich : EmissionsErmittlungsMethode → Bool
  | .tatsaechlicheEmissionen => true
  | .standardwerte => false

/-- Sachverhalt zur Prüfung der fünf kumulativen Voraussetzungen für tatsächliche graue Emissionen
    bei **eingeführtem Strom** nach **Art. 7 Abs. 3 i. V. m. Anhang IV Nr. 5 Buchst. a–e**. -/
structure StromTatsaechlicheEmissionenLage where
  /-- Buchst. a: Strombezugsvertrag (PPA) mit Drittlands-Stromerzeuger vorhanden? -/
  strombezugsvertragVorhanden : Option Bool
  /-- Buchst. b: Direkter Anschluss ans EU-Übertragungsnetz oder nachweislich kein physischer
      Netzwerkengpass zum Zeitpunkt der Ausfuhr? -/
  direktanschlussOderKeinEngpass : Option Bool
  /-- Buchst. c: Emissionen der Erzeugungsanlage aus fossilen Brennstoffen in `g CO2/kWh`
      (Grenzwert: **höchstens `550 g CO2/kWh`**). -/
  anlagenEmissionenGrammCo2JeKwh : Option Nat
  /-- Buchst. d: Feste Zuweisung an Übertragungsnetzbetreiber im selben Zeitraum von höchstens
      einer Stunde? -/
  festeKapazitaetszuweisungMaxEineStunde : Option Bool
  /-- Buchst. e: Zertifizierung durch zugelassenen Prüfer mit mindestens monatlichen
      Zwischenberichten? -/
  prueferZertifiziertMindestensMonatlich : Option Bool
deriving DecidableEq, Repr

/-- Grenzwert nach Anhang IV Nr. 5 Buchst. c (`550 g CO2/kWh` inklusiv: „nicht mehr als 550 g“). -/
def grenzeStromTatsaechlicheEmissionenGrammCo2JeKwh : Nat := 550

/-- Art. 7 Abs. 3 i. V. m. Anhang IV Nr. 5: Darf der zugelassene CBAM-Anmelder bei eingeführtem
    Strom tatsächliche graue Emissionen statt Standardwerten ansetzen? -/
def stromTatsaechlicheEmissionenZulaessig (s : StromTatsaechlicheEmissionenLage) : Ergebnis :=
  let cOk : Ergebnis :=
    match s.anlagenEmissionenGrammCo2JeKwh with
    | none => .offen
    | some g => boolZuErgebnis (g ≤ grenzeStromTatsaechlicheEmissionenGrammCo2JeKwh)
  ergebnisUnd (optionBoolZuErgebnis s.strombezugsvertragVorhanden)
    (ergebnisUnd (optionBoolZuErgebnis s.direktanschlussOderKeinEngpass)
      (ergebnisUnd cOk
        (ergebnisUnd (optionBoolZuErgebnis s.festeKapazitaetszuweisungMaxEineStunde)
          (optionBoolZuErgebnis s.prueferZertifiziertMindestensMonatlich))))

theorem stromTatsaechlicheEmissionenZulaessig_monoton
    (s₁ s₂ : StromTatsaechlicheEmissionenLage)
    (ha : optionBoolInfoLe s₁.strombezugsvertragVorhanden s₂.strombezugsvertragVorhanden)
    (hb : optionBoolInfoLe s₁.direktanschlussOderKeinEngpass s₂.direktanschlussOderKeinEngpass)
    (hc : optionNatInfoLe s₁.anlagenEmissionenGrammCo2JeKwh s₂.anlagenEmissionenGrammCo2JeKwh)
    (hd : optionBoolInfoLe s₁.festeKapazitaetszuweisungMaxEineStunde
          s₂.festeKapazitaetszuweisungMaxEineStunde)
    (he : optionBoolInfoLe s₁.prueferZertifiziertMindestensMonatlich
          s₂.prueferZertifiziertMindestensMonatlich) :
    ergebnisInfoLe
      (stromTatsaechlicheEmissionenZulaessig s₁)
      (stromTatsaechlicheEmissionenZulaessig s₂) := by
  unfold stromTatsaechlicheEmissionenZulaessig
  refine ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hb)
      (ergebnisUnd_monoton ?_
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hd)
          (optionBoolZuErgebnis_monoton he))))
  rcases hc with hNone | hEq
  · rw [hNone]; exact ergebnisInfoLe_offen _
  · rw [hEq]; exact ergebnisInfoLe_refl _

/-- Art der geltend gemachten CO2-Preis-Minderung nach **Art. 9 Abs. 1–4** (i. d. F. Omnibus-I). -/
inductive Co2PreisAbzugsWegArt9 where
  /-- Art. 9 Abs. 1–2: Tatsächlich gezahlter CO2-Preis (netto nach Erstattungen/Ausgleich),
      bescheinigt durch eine unabhängige Person — **nur** zulässig bei tatsächlichen Emissionen! -/
  | tatsaechlichGezahlterCo2Preis
  /-- Art. 9 Abs. 4 (neu durch Omnibus-I, Bestimmung durch Kommission ab 2027): jährliche
      Standard-CO2-Preise — bei Verwendung von Standardwerten der **einzig** zulässige Abzugsweg! -/
  | jaehrlicherStandardCo2Preis
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Abzugsfähigkeit eines im Drittland gezahlten CO2-Preises
    nach **Art. 9 Abs. 1–4**. -/
structure Co2PreisAbzugLageArt9 where
  emissionsMethode : EmissionsErmittlungsMethode
  abzugsWeg : Co2PreisAbzugsWegArt9
  /-- Bei `.tatsaechlichGezahlterCo2Preis`: Tatsächlich gezahlt (abzüglich Erstattungen) und durch
      unabhängige Person nach Art. 9 Abs. 2 bescheinigt? -/
  tatsaechlichGezahltUndUnabhaengigBescheinigt : Option Bool := none
  /-- Bei `.jaehrlicherStandardCo2Preis`: Besteht im Drittland eine CO2-Bepreisungsvorschrift und
      ist ein jährlicher Standard-CO2-Preis bestimmbar (Art. 9 Abs. 4)? -/
  standardCo2PreisBestimmbar : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1–4: Ist die gewählte CO2-Preis-Minderung der abzugebenden CBAM-Zertifikate
    rechtlich zulässig? -/
def co2PreisAbzugZulaessigArt9 (c : Co2PreisAbzugLageArt9) : Ergebnis :=
  match c.emissionsMethode, c.abzugsWeg with
  | .standardwerte, .tatsaechlichGezahlterCo2Preis => .nein
  | .tatsaechlicheEmissionen, .tatsaechlichGezahlterCo2Preis =>
    optionBoolZuErgebnis c.tatsaechlichGezahltUndUnabhaengigBescheinigt
  | _, .jaehrlicherStandardCo2Preis =>
    optionBoolZuErgebnis c.standardCo2PreisBestimmbar

theorem co2PreisAbzugZulaessigArt9_monoton (c₁ c₂ : Co2PreisAbzugLageArt9)
    (hm : c₁.emissionsMethode = c₂.emissionsMethode)
    (hw : c₁.abzugsWeg = c₂.abzugsWeg)
    (ht : optionBoolInfoLe c₁.tatsaechlichGezahltUndUnabhaengigBescheinigt
          c₂.tatsaechlichGezahltUndUnabhaengigBescheinigt)
    (hs : optionBoolInfoLe c₁.standardCo2PreisBestimmbar c₂.standardCo2PreisBestimmbar) :
    ergebnisInfoLe (co2PreisAbzugZulaessigArt9 c₁) (co2PreisAbzugZulaessigArt9 c₂) := by
  cases c₁ with | mk m₁ w₁ t₁ s₁ =>
  cases c₂ with | mk m₂ w₂ t₂ s₂ =>
  simp only at hm hw ht hs
  subst hm; subst hw
  unfold co2PreisAbzugZulaessigArt9
  cases m₁ <;> cases w₁
  · exact optionBoolZuErgebnis_monoton ht
  · exact optionBoolZuErgebnis_monoton hs
  · exact ergebnisInfoLe_refl _
  · exact optionBoolZuErgebnis_monoton hs

/-- Netto-Anzahl abzugebender CBAM-Zertifikate (in vollen Tonnen CO2e) gemäß Art. 6 Abs. 2
    Buchst. c, Art. 6 Abs. 5, Art. 9 und Art. 31:
    * Bei Rückwaren nach Art. 203 UZK sind gemäß **Art. 6 Abs. 5** stets `0` („Null“) graue
      Emissionen anzugeben.
    * Andernfalls werden die Anpassung für kostenlose EU-EHS-Zuteilung (Art. 31) und ein
      zulässiger Drittlands-CO2-Preisabzug (Art. 9) abgezogen (mit Untergrenze `0`). -/
def nettoAbzugebendeZertifikate (verfahren : ZollVerfahrenCBAM)
    (bruttoGraueEmissionenTonnen : Nat)
    (kostenloseZuteilungAbzugTonnen : Nat)
    (co2PreisAbzugTonnen : Nat) : Nat :=
  match verfahren with
  | .rueckwareArt203 => 0
  | _ => bruttoGraueEmissionenTonnen - kostenloseZuteilungAbzugTonnen - co2PreisAbzugTonnen

/-- Art. 7 Abs. 6 & Art. 9 Abs. 3: Gesetzliche Aufbewahrungsfrist von Aufzeichnungen, Prüfberichten
    und CO2-Preis-Nachweisen bis zum **Ende des vierten Jahres** nach dem Erklärungsjahr
    (z. B. für die 2027 vorgelegte Erklärung für 2026 bis zum `31. Dezember 2031`). -/
def aufbewahrungsEndeJahrArt7Abs6 (erklaerungsJahr : Nat) : Nat :=
  erklaerungsJahr + 4

/-- Art. 19 Abs. 4 (`G`/`W1`): Asymmetrische Endfrist für die **vorläufige Orientierungsberechnung**
    der Kommission (*„zur Orientierung“* / *„for indicative purposes“*; Art. 19 Abs. 5 und Art. 26
    Abs. 4 enthalten keine solche Frist):
    * Bei **unterlassener** CBAM-Erklärung: `31. Dezember` des **1. Folgejahres** (`+ 1` Jahr).
    * Bei **unrichtiger** CBAM-Erklärung: `31. Dezember` des **4. Folgejahres** (`+ 4` Jahre). -/
def pruefungsEndJahrArt19Abs4 (erklaerungVorgelegt : Bool) (erklaerungsJahr : Nat) : Nat :=
  if erklaerungVorgelegt then erklaerungsJahr + 4 else erklaerungsJahr + 1

/-! ## 3. Zertifikatspreis, 50-%-Quartalsquote, Rückkauf und Löschung (Art. 20–24) -/

/-- Normenfassung für die Zertifikatsregeln (Art. 21–24). -/
inductive ZertifikatsFassung where
  /-- Erstfassung `32023R0956`: Abgabe `31. Mai`, Quartalsquote `80 %`, Rückkauf bis `30. Juni`
      begrenzt auf `1/3` des Vorjahreskaufs, Löschung `1. Juli`. -/
  | erstfassung2023
  /-- Geltende Omnibus-I-Fassung `02023R0956-20251020`: Abgabe `30. September`, Quartalsquote
      `50 %` ab 2027, Rückkauf bis `31. Oktober` begrenzt auf Art.-22-Abs.-2-Kaufpflicht (bzw. 100 %
      bei Unterschreitung von 50 t), Löschung `1. November`. -/
  | omnibusI2025
deriving DecidableEq, Repr

/-- Jährliche Abgabefrist als `MMTT` (`531` = 31. Mai a. F. vs. `930` = 30. September n. F.). -/
def abgabeFristMonatTag : ZertifikatsFassung → Nat
  | .erstfassung2023 => 531
  | .omnibusI2025 => 930

/-- Jährliche Rückkauf-Antragsfrist als `MMTT` (`630` = 30. Juni a. F. vs. `1031` = 31. Oktober n. F.). -/
def rueckkaufFristMonatTag : ZertifikatsFassung → Nat
  | .erstfassung2023 => 630
  | .omnibusI2025 => 1031

/-- Jährlicher Löschungsstichtag als `MMTT` (`701` = 1. Juli a. F. vs. `1101` = 1. November n. F.). -/
def loeschungStichtagMonatTag : ZertifikatsFassung → Nat
  | .erstfassung2023 => 701
  | .omnibusI2025 => 1101

/-- Mindest-Quartalsquote in Prozent (Art. 22 Abs. 2): `80 %` a. F. vs. `50 %` n. F. (ab 2027). -/
def quartalsQuoteProzent : ZertifikatsFassung → Nat
  | .erstfassung2023 => 80
  | .omnibusI2025 => 50

/-- Art. 21 Abs. 1 & 1a: Maßgebliche Preisberechnungsbasis für CBAM-Zertifikate. -/
inductive ZertifikatsPreisBasisArt21 where
  /-- Art. 21 Abs. 1a: Quartalsdurchschnitt der EU-EHS-Schlusspreise im Einfuhrquartal (für 2026). -/
  | quartalsDurchschnitt2026Art21Abs1a
  /-- Art. 21 Abs. 1 UAbs. 1: Wöchentlicher Durchschnitt der EU-EHS-Schlusspreise (ab 2027). -/
  | wochenDurchschnittArt21Abs1
  /-- Art. 21 Abs. 1 UAbs. 2: Letzte Auktionswoche bei auktionsfreier Kalenderwoche. -/
  | letzteAuktionswocheFallbackArt21Abs1UAbs2
deriving DecidableEq, Repr

/-- Bestimmt die maßgebliche Preisbasis nach Art. 21 Abs. 1 und 1a. -/
def preisBasisArt21 (einfuhrJahr : Nat) (auktionInKalenderwocheAngesetzt : Bool) :
    ZertifikatsPreisBasisArt21 :=
  if einfuhrJahr == 2026 then
    .quartalsDurchschnitt2026Art21Abs1a
  else if auktionInKalenderwocheAngesetzt then
    .wochenDurchschnittArt21Abs1
  else
    .letzteAuktionswocheFallbackArt21Abs1UAbs2

/-- Dokumentiert den redaktionellen Verweis in **Art. 21 Abs. 2** (DE/EN/FR, bereits seit
    `32023R0956`, `V`/`W1`): Wörtlich nennt Abs. 2 nur `Absatz 1 Unterabsatz 2` (die auktionsfreie
    Ersatzwoche); die Veröffentlichung der 2026-Quartalspreise nach Abs. 1a ist über **Art. 21
    Abs. 3** und **DurchfVO (EU) 2025/2548** (Art. 1 und 4 für 2026 bzw. Art. 5 und 8 ab 2027)
    geregelt. -/
def art21Abs2WortlautErfasstBasis : ZertifikatsPreisBasisArt21 → Bool
  | .letzteAuktionswocheFallbackArt21Abs1UAbs2 => true
  | .wochenDurchschnittArt21Abs1 => false
  | .quartalsDurchschnitt2026Art21Abs1a => false

/-- Art. 22 Abs. 2: Prüft mit exakter Ganzzahlarithmetik (ohne Divisions-Rundungsfehler), ob der
    Zertifikatsbestand am Quartalsende die gesetzliche Mindestquote erreicht:
    `100 * bestandZertifikate ≥ quoteProzent * massgeblicheYtdEmissionen`. -/
def quartalsBestandAusreichendArt22Abs2 (fassung : ZertifikatsFassung)
    (bestandZertifikate massgeblicheYtdEmissionen : Nat) : Bool :=
  100 * bestandZertifikate ≥ quartalsQuoteProzent fassung * massgeblicheYtdEmissionen

/-- Art. 22 Abs. 2a: Bei unterjähriger Überschreitung des 50-t-Schwellenwerts im Quartal `q`
    (`1..4`) muss der zugelassene CBAM-Anmelder die 50-%-Quote erst am Ende des **Folgequartals**
    erfüllen (`q + 1`, bei Q4 erst im darauffolgenden Jahr / über die reguläre Jahresabgabe). -/
def quartalsQuoteFaelligImQuartalArt22Abs2a (ueberschreitungsQuartal pruefQuartal : Nat) : Bool :=
  pruefQuartal ≥ ueberschreitungsQuartal + 1

/-- Sprachlesart zur Rückkauf-Obergrenze in **Art. 23 Abs. 2 UAbs. 1** (`02023R0956-20251020`,
    DE/EN vs. FR):
    * `.deEnErwerbsjahr`: Pflichtkauf nach Art. 22 Abs. 2 **im Kalenderjahr des Erwerbs** (`jahr`).
    * `.frVorjahrDesErwerbs`: FR-Wortlaut (*„au cours de l’année civile précédant l’achat“*), also
      Pflichtkauf im **Vorjahr** (`jahr - 1`) — führt für 2027 gekaufte Zertifikate über 2026 zu `0`! -/
inductive LesartArt23Abs2Bezugsjahr where
  | deEnErwerbsjahr
  | frVorjahrDesErwerbs
deriving DecidableEq, Repr

/-- Berechnet die maximal rückkaufsfähige Anzahl überzähliger CBAM-Zertifikate nach **Art. 23
    Abs. 2** im Fassungs- und Sprachvergleich:
    * `erstfassung2023`: `vorjahresKaufGesamt / 3` (ein Drittel der im Vorjahr gekauften Zertifikate).
    * `omnibusI2025`:
      - Hat der Anmelder Zertifikate in Erwartung einer Schwellenüberschreitung gekauft, bleibt
        aber unter 50 t (`schwelleNichtUeberschritten = true`): **alle** (`erworbeneZertifikate`,
        Art. 23 Abs. 2 UAbs. 2)!
      - Sonst: gemäß `deEnErwerbsjahr` die `art22Abs2PflichtImErwerbsjahr`, gemäß `frVorjahrDesErwerbs`
        die `art22Abs2PflichtImVorjahr` (für 2027-Erwerb = `0`, da Art. 22 Abs. 2 2026 nicht galt!). -/
def maxRueckkaufZertifikateArt23Abs2
    (fassung : ZertifikatsFassung)
    (lesart : LesartArt23Abs2Bezugsjahr := .deEnErwerbsjahr)
    (erworbeneZertifikate : Nat)
    (vorjahresKaufGesamt : Nat)
    (art22Abs2PflichtImErwerbsjahr : Nat)
    (art22Abs2PflichtImVorjahr : Nat)
    (schwelleNichtUeberschritten : Bool := false) : Nat :=
  match fassung with
  | .erstfassung2023 => vorjahresKaufGesamt / 3
  | .omnibusI2025 =>
    if schwelleNichtUeberschritten then
      erworbeneZertifikate
    else
      match lesart with
      | .deEnErwerbsjahr => art22Abs2PflichtImErwerbsjahr
      | .frVorjahrDesErwerbs => art22Abs2PflichtImVorjahr

/-- Art. 23 Abs. 2a i. V. m. Art. 23 Abs. 1 und Art. 24 Abs. 2: Ist ein Rückkauf von 2027 für
    2026-Emissionen gekauften Zertifikaten im betreffenden Kalenderjahr zulässig?
    Einheitlich in DE (*„2027 zurückgekauft werden“*), EN (*„may only be repurchased in 2027“*)
    und FR (*„ne peuvent être rachetés qu’en 2027“*) ausschließlich im Jahr **`2027`** zulässig
    (spätestens bis `31. Oktober 2027`, danach entschädigungslose Löschung am `1. November 2027`). -/
def rueckkauf2026ZertifikateZulaessigImJahr (rueckkaufJahr : Nat) : Bool :=
  rueckkaufJahr == 2027

/-- Art. 24 Abs. 1–3: Berechnet die am `1. November` (Omnibus-I) entschädigungslos zu löschende
    Anzahl verbliebener CBAM-Zertifikate.
    * Bei anhängigem Rechtsstreit in einem Mitgliedstaat (Art. 24 Abs. 3) wird die strittige Anzahl
      von der Löschung ausgenommen (`verbleibend - strittigeAnzahl`).
    * Regelmechanismus (Abs. 1): Löschung aller Zertifikate aus `loeschJahr - 2`.
    * Sonderregel 2027 (Abs. 2): Am `1. November 2027` Löschung aller Zertifikate, die für
      2026-Emissionen erworben wurden (obwohl sie erst 2027 gekauft wurden!). -/
def zuLoeschendeZertifikateArt24
    (loeschJahr kaufJahr : Nat)
    (fuer2026EmissionenGekauft : Bool)
    (verbleibendeZertifikate strittigeAnzahlArt24Abs3 : Nat) : Nat :=
  let faelltUnterLoeschung : Bool :=
    (loeschJahr == 2027 && fuer2026EmissionenGekauft) ||
    (loeschJahr ≥ kaufJahr + 2)
  if faelltUnterLoeschung then
    verbleibendeZertifikate - strittigeAnzahlArt24Abs3
  else
    0

/-! ## 4. Sanktionen und Befreiungs-Asymmetrie (Art. 26 Abs. 1–6) -/

/-- Basisbetrag der EU-EHS-Emissionsüberschreitungssanktion nach Art. 16 Abs. 3 RL 2003/87/EG
    vor HVPI-Anpassung nach Art. 16 Abs. 4: `100 EUR` je nicht abgegebenem Zertifikat. -/
def ehsBasisSanktionEur : Nat := 100

/-- 10-%-Geringfügigkeits-Überschreitungsgrenze nach **Art. 26 Abs. 2a UAbs. 2**:
    `50 000 kg + 10 % = 55 000 kg` (`55 t` Eigenmasse). -/
def grenzeMinderung10ProzentArt26Abs2aKg : Nat := 55_000

/-- Sanktionskonstellation nach Art. 26 Abs. 1, 1a, 2 und 2a. -/
inductive SanktionsFallArt26 where
  /-- Art. 26 Abs. 1: Zugelassener CBAM-Anmelder gibt nicht bis 30. September ausreichend
      Zertifikate ab (Regelfall ohne Drittverschulden). -/
  | zugelassenerAnmelderVerzugArt26Abs1
  /-- Art. 26 Abs. 1a (Omnibus-I): Zugelassener CBAM-Anmelder gibt wegen falscher Angaben eines
      Dritten (Betreiber, Prüfer oder unabhängiger CO2-Preis-Bescheiniger) zu wenig ab. -/
  | zugelassenerAnmelderDrittverschuldenArt26Abs1a
  /-- Art. 26 Abs. 2: Nicht zugelassene Person verbringt Waren ohne Erfüllung der CBAM-Pflichten
      in das Zollgebiet (allgemeiner Fall außerhalb der Minderungsgründe des Abs. 2a UAbs. 2). -/
  | nichtZugelassenAllgemeinArt26Abs2
  /-- Art. 26 Abs. 2a (Omnibus-I): Nicht zugelassener Einführer überschreitet den 50-t-Schwellenwert
      (mit Prüfung der ≤-10-%-Minderung oder des Art.-17-Abs.-7a-Ablehnungsfalls; Umgehung nach
      Art. 25a Abs. 4 UAbs. 3 als `Option Bool`, Standard `none` → `.offen`). -/
  | nichtZugelassenSchwelleUeberschrittenArt26Abs2a
      (jahresEigenmasseKg : Nat) (warArt17Abs7aAblehnung : Bool)
      (warUnangemesseneUmgehungArt25aAbs4 : Option Bool := none)
deriving DecidableEq, Repr

/-- Auslegungslesarten zum Zusammenspiel von **Art. 25a Abs. 4 UAbs. 3** (Fiktion eines
    *„schwerwiegenden Verstoßes“* für Zwecke des Art. 26 Abs. 2a) und **Art. 26 Abs. 2a UAbs. 2**
    (behördliches Minderungsermessen bis auf mindestens `1 ×` der Abs.-1-Sanktion):
    * `.offenErmessen` (Standard): Art. 25a Abs. 4 UAbs. 3 ordnet keinen zwingenden gesetzlichen
      Minderungsausschluss an; Art. 26 Abs. 2a UAbs. 2 knüpft an den „schwerwiegenden Verstoß“
      keine automatische Sperre, sodass die Minderungszulässigkeit bei Umgehung ehrlich `.offen`
      bleibt (auch im Art.-17-Abs.-7a-Fall!).
    * `.strengeAuslegungAusschluss`: Auslegung (nicht gesetzlicher Wortlaut!), wonach der nach
      Art. 25a Abs. 4 UAbs. 3 fingierte schwerwiegende Verstoß das Minderungsermessen sperrt (`.nein`).
    * `.ermessenTrotzUmgehungOffen`: Auslegung, wonach der schwerwiegende Verstoß lediglich in der
      Ermessensabwägung („Schwere des Verstoßes“, Art. 26 Abs. 2) gewichtet wird, die formale
      Minderungsmöglichkeit nach Art. 26 Abs. 2a UAbs. 2 aber eröffnet bleibt (`.ja`). -/
inductive LesartMinderungUmgehungArt26 where
  | offenErmessen
  | strengeAuslegungAusschluss
  | ermessenTrotzUmgehungOffen
deriving DecidableEq, Repr

/-- Gesetzlicher Sanktionsrahmen und Abgabepflicht-Rechtsfolge nach **Art. 26 Abs. 1–3**. -/
structure SanktionsRahmenArt26 where
  /-- Mindest-Sanktion je fehlendem Zertifikat in EUR (`none`, wenn die Minderungszulässigkeit
      wegen ungeklärter oder auslegungsbedürftiger Umgehung `.offen` ist; bei Art. 26 Abs. 1a
      ohne starre gesetzliche Untergrenze `some 0`; bei Art. 26 Abs. 2a UAbs. 2 ausdrücklich
      `some (1 ×)` der Abs.-1-Sanktion!). -/
  minJeZertifikatEur : Option Nat
  /-- Höchst-Sanktion je fehlendem Zertifikat in EUR (`1 ×` bei Abs. 1/1a, `5 ×` bei Abs. 2/2a). -/
  maxJeZertifikatEur : Nat
  /-- Kann die zuständige Behörde die Regel-Sanktion mindern (Art. 26 Abs. 1a oder Abs. 2a UAbs. 2)?
      Dreiwertig (`Ergebnis`), damit Umgehungsfälle nach Art. 25a Abs. 4 UAbs. 3 ohne
      Auslegungsfestlegung ehrlich `.offen` bleiben! -/
  minderungMoeglich : Ergebnis
  /-- **Rechtsfolgen-Vergleich (Art. 26 Abs. 3 vs. Art. 26 Abs. 2a UAbs. 1–2, `K`/`W2`):**
      Bleibt die Pflicht zur Abgabe der ausstehenden CBAM-Zertifikate nach Zahlung der Sanktion
      bestehen? (`true` für zugelassene Anmelder nach Abs. 1/1a; `false` für nicht zugelassene
      Einführer nach Abs. 2a UAbs. 1 und 2, die kein CBAM-Registerkonto besitzen und nach Abs. 4a
      auf Standardwertbasis sanktioniert werden). -/
  abgabepflichtBleibtBestehen : Bool
deriving DecidableEq, Repr

/-- Prüft nach **Art. 26 Abs. 2a UAbs. 2** i. V. m. **Art. 25a Abs. 4 UAbs. 3**, ob die Behörde
    die 3×–5×-Sanktion bis auf mindestens `1 ×` der Abs.-1-Sanktion mindern darf:
    * Tatbestandlich eröffnet bei Überschreitung um **höchstens 10 %** (`50 000 < masseKg ≤ 55 000`)
      **oder** im Ablehnungsfall nach Art. 17 Abs. 7a (sonst `.nein`).
    * Liegt eine festgestellte unangemessene Umgehung (`some true`) vor, fingiert Art. 25a Abs. 4
      UAbs. 3 lediglich einen *„schwerwiegenden Verstoß“*, ohne einen automatischen gesetzlichen
      Minderungsausschluss anzuordnen: Im Standard `.offenErmessen` liefert die Prüfung daher
      ehrlich `.offen` (erst unter der ausdrücklichen Auslegung `.strengeAuslegungAusschluss`
      `.nein`, unter `.ermessenTrotzUmgehungOffen` `.ja`). -/
def minderungArt26Abs2aMoeglich (jahresEigenmasseKg : Nat)
    (warArt17Abs7aAblehnung : Bool)
    (warUnangemesseneUmgehung : Option Bool := none)
    (lesart : LesartMinderungUmgehungArt26 := .offenErmessen) : Ergebnis :=
  let tatbestandErfuellt : Bool :=
    warArt17Abs7aAblehnung ||
    (jahresEigenmasseKg > schwelleMasseKgOmnibusI &&
     jahresEigenmasseKg ≤ grenzeMinderung10ProzentArt26Abs2aKg)
  if !tatbestandErfuellt then
    .nein
  else
    match lesart with
    | .ermessenTrotzUmgehungOffen => .ja
    | .offenErmessen =>
      match warUnangemesseneUmgehung with
      | some false => .ja
      | some true => .offen
      | none => .offen
    | .strengeAuslegungAusschluss =>
      optionBoolNichtZuErgebnis warUnangemesseneUmgehung

theorem minderungArt26Abs2aMoeglich_monoton (masseKg : Nat) (war7a : Bool)
    (lesart : LesartMinderungUmgehungArt26)
    {u₁ u₂ : Option Bool} (hu : optionBoolInfoLe u₁ u₂) :
    ergebnisInfoLe
      (minderungArt26Abs2aMoeglich masseKg war7a u₁ lesart)
      (minderungArt26Abs2aMoeglich masseKg war7a u₂ lesart) := by
  unfold minderungArt26Abs2aMoeglich
  dsimp only
  split
  · exact ergebnisInfoLe_refl _
  · cases lesart
    · rcases hu with rfl | rfl
      · exact ergebnisInfoLe_offen _
      · exact ergebnisInfoLe_refl _
    · exact optionBoolNichtZuErgebnis_monoton hu
    · exact ergebnisInfoLe_refl _

/-- Berechnet den gesetzlichen Sanktionsrahmen je fehlendem CBAM-Zertifikat sowie die Fortdauer
    der Abgabepflicht gemäß **Art. 26 Abs. 1, 1a, 2, 2a und 3** bei gegebener indexierter
    EU-EHS-Überschreitungssanktion `ehsSanktionEur` (Basis `≥ 100 EUR`). -/
def bestimmeSanktionsRahmenArt26 (ehsSanktionEur : Nat)
    (fall : SanktionsFallArt26)
    (lesart : LesartMinderungUmgehungArt26 := .offenErmessen) : SanktionsRahmenArt26 :=
  match fall with
  | .zugelassenerAnmelderVerzugArt26Abs1 =>
    { minJeZertifikatEur := some ehsSanktionEur
      maxJeZertifikatEur := ehsSanktionEur
      minderungMoeglich := .nein
      abgabepflichtBleibtBestehen := true }
  | .zugelassenerAnmelderDrittverschuldenArt26Abs1a =>
    { minJeZertifikatEur := some 0
      maxJeZertifikatEur := ehsSanktionEur
      minderungMoeglich := .ja
      abgabepflichtBleibtBestehen := true }
  | .nichtZugelassenAllgemeinArt26Abs2 =>
    { minJeZertifikatEur := some (3 * ehsSanktionEur)
      maxJeZertifikatEur := 5 * ehsSanktionEur
      minderungMoeglich := .nein
      abgabepflichtBleibtBestehen := false }
  | .nichtZugelassenSchwelleUeberschrittenArt26Abs2a masseKg war7a umgehung =>
    let gemindert := minderungArt26Abs2aMoeglich masseKg war7a umgehung lesart
    let minEur : Option Nat :=
      match gemindert with
      | .ja => some ehsSanktionEur
      | .nein => some (3 * ehsSanktionEur)
      | .offen => none
    { minJeZertifikatEur := minEur
      maxJeZertifikatEur := 5 * ehsSanktionEur
      minderungMoeglich := gemindert
      abgabepflichtBleibtBestehen := false }

/-- Gesamtmindest- und Gesamthöchstsanktion (in EUR) für `fehlendeZertifikate` gemäß Art. 26
    (`min = none`, wenn die Minderungsmöglichkeit `.offen` ist). -/
def gesamtSanktionsSpanneArt26 (ehsSanktionEur fehlendeZertifikate : Nat)
    (fall : SanktionsFallArt26)
    (lesart : LesartMinderungUmgehungArt26 := .offenErmessen) : Option Nat × Nat :=
  let r := bestimmeSanktionsRahmenArt26 ehsSanktionEur fall lesart
  (r.minJeZertifikatEur.map (· * fehlendeZertifikate), r.maxJeZertifikatEur * fehlendeZertifikate)

/-! ## 5. Formale Stichtags-, Grenzwert- und Strukturtheoreme -/

/-- **Vollständige chronologische Ordnung aller CBAM-Stichtage (`2023`–`2028`) und beidseitige
    Phasenübergänge:**
    Beweist streng monotone Abfolge sämtlicher 12 Stichtage sowie die exakten Tageswechsel am
    `1. 10. 2023`, `1. 1. 2026`, `1. 1. 2027` und `1. 2. 2027` — einschließlich des 1-Monats-
    Fensters im Januar 2027, in dem Art. 22 Abs. 2 formal bereits gilt, Zertifikate aber erst ab
    `1. 2. 2027` käuflich sind! -/
theorem zeitleiste_streng_geordnet_und_januar_2027_fenster :
    stichtagInkrafttretenErstfassung < stichtagUebergangBeginn ∧
    stichtagUebergangBeginn < stichtagRegisterUndZulassung ∧
    stichtagRegisterUndZulassung < stichtagOmnibusIInkrafttreten ∧
    stichtagOmnibusIInkrafttreten < stichtagUebergangEnde ∧
    stichtagUebergangEnde < stichtagRegelphaseBeginn ∧
    stichtagRegelphaseBeginn < stichtagVorlaeufigerAntragArt17Abs7a ∧
    stichtagVorlaeufigerAntragArt17Abs7a < stichtagPrueferRegistrierungStart ∧
    stichtagPrueferRegistrierungStart < stichtagQuartalsquote50Start ∧
    stichtagQuartalsquote50Start < stichtagZertifikatsVerkaufStart ∧
    stichtagZertifikatsVerkaufStart < stichtagErsteErklaerungUndAbgabe ∧
    stichtagErsteErklaerungUndAbgabe < stichtagErsterRueckkauf ∧
    stichtagErsterRueckkauf < stichtagErsteLoeschung2026 ∧
    stichtagErsteLoeschung2026 < stichtagKommissionsberichtArt30Abs6 ∧
    cbamPhaseAmDatum 20230930 = .vorGeltungsbeginn ∧
    cbamPhaseAmDatum 20231001 = .uebergangszeitraumNurBerichtArt32 ∧
    cbamPhaseAmDatum 20251231 = .uebergangszeitraumNurBerichtArt32 ∧
    cbamPhaseAmDatum 20260101 = .regelphaseVorZertifikatsverkauf ∧
    cbamPhaseAmDatum 20270131 = .regelphaseVorZertifikatsverkauf ∧
    cbamPhaseAmDatum 20270201 = .regelphaseVollbetriebMitZertifikatsverkauf ∧
    normGruppeAktivAmDatum .quartalsquote50ProzentArt22Abs2 20270115 = true ∧
    normGruppeAktivAmDatum .zertifikatsVerkaufArt20Abs1_3_4_5 20270115 = false := by
  decide

/-- **Beidseitige Grenzwertbeweise der 50-%-Quartalsquote (Omnibus-I) vs. 80-%-Quote (Erstfassung):**
    Bei `100 t CO2e` kumulierten Jahreseinfuhren reichen ab 2027 exakt `50` Zertifikate (`49` nicht),
    während nach der Erstfassung `32023R0956` exakt `80` erforderlich waren (`79` nicht); bei
    unterjähriger Schwellenüberschreitung in Q2 greift die Quote nach Art. 22 Abs. 2a erst ab Q3. -/
theorem grenzwert_quartalsquote_50_vs_80_und_q_plus_1 :
    quartalsBestandAusreichendArt22Abs2 .omnibusI2025 49 100 = false ∧
    quartalsBestandAusreichendArt22Abs2 .omnibusI2025 50 100 = true ∧
    quartalsBestandAusreichendArt22Abs2 .erstfassung2023 79 100 = false ∧
    quartalsBestandAusreichendArt22Abs2 .erstfassung2023 80 100 = true ∧
    quartalsQuoteFaelligImQuartalArt22Abs2a 2 2 = false ∧
    quartalsQuoteFaelligImQuartalArt22Abs2a 2 3 = true := by
  decide

/-- **Redaktionsverweis in Art. 21 Abs. 2 (`V`/`W1`), Prüfpflicht nur bei tatsächlichen Emissionen
    (Art. 6 Abs. 2 Buchst. b, Art. 8 Abs. 1) sowie CO2-Preisabzug bei Standardwerten (Art. 9):**
    * Art. 21 Abs. 2 nennt im Wortlaut nur `Absatz 1 Unterabsatz 2` (Veröffentlichung der
      2026-Quartalspreise über Art. 21 Abs. 3 & DurchfVO (EU) 2025/2548 Art. 1 und 4 (2026) bzw.
      Art. 5 und 8 (ab 2027) abgedeckt).
    * Nach Art. 6 Abs. 2 Buchst. b & Art. 8 Abs. 1 sind ausschließlich tatsächliche Emissionen
      prüfpflichtig (`true`), Standardwerte nicht (`false`); Art. 22 Abs. 1 verweist zutreffend
      auf Art. 6 Abs. 2 Buchst. c (Netto-Zertifikate).
    * Bei Standardwerten ist der Abzug eines tatsächlich gezahlten CO2-Preises nach Art. 9 Abs. 1
      ausgeschlossen (`.nein`); zulässig sind ausschließlich jährliche Standard-CO2-Preise (Art. 9
      Abs. 4). -/
theorem art21_verweis_pruefpflicht_und_art9_standardwerte :
    art21Abs2WortlautErfasstBasis (preisBasisArt21 2026 true) = false ∧
    art21Abs2WortlautErfasstBasis (preisBasisArt21 2027 true) = false ∧
    art21Abs2WortlautErfasstBasis (preisBasisArt21 2027 false) = true ∧
    pruefungDurchAkkreditiertenPrueferErforderlich .tatsaechlicheEmissionen = true ∧
    pruefungDurchAkkreditiertenPrueferErforderlich .standardwerte = false ∧
    co2PreisAbzugZulaessigArt9
      { emissionsMethode := .standardwerte
        abzugsWeg := .tatsaechlichGezahlterCo2Preis
        tatsaechlichGezahltUndUnabhaengigBescheinigt := some true } = .nein ∧
    co2PreisAbzugZulaessigArt9
      { emissionsMethode := .standardwerte
        abzugsWeg := .jaehrlicherStandardCo2Preis
        standardCo2PreisBestimmbar := some true } = .ja := by
  decide

/-- **Beidseitige Grenzwertbeweise für Strom-Tatsachemissionen (Anhang IV Nr. 5 Buchst. c: `550`
    vs. `551 g CO2/kWh`) sowie Rückwaren-Nullstellung (Art. 6 Abs. 5) und 1- vs. 4-Jahres-
    Orientierungsfrist (Art. 19 Abs. 4, `G`/`W1`):** -/
theorem strom_550g_grenze_rueckwaren_null_und_art19_asymmetrie :
    let stromBasis : StromTatsaechlicheEmissionenLage :=
      { strombezugsvertragVorhanden := some true
        direktanschlussOderKeinEngpass := some true
        anlagenEmissionenGrammCo2JeKwh := some 550
        festeKapazitaetszuweisungMaxEineStunde := some true
        prueferZertifiziertMindestensMonatlich := some true }
    stromTatsaechlicheEmissionenZulaessig stromBasis = .ja ∧
    stromTatsaechlicheEmissionenZulaessig
      { stromBasis with anlagenEmissionenGrammCo2JeKwh := some 551 } = .nein ∧
    nettoAbzugebendeZertifikate .rueckwareArt203 200 0 0 = 0 ∧
    nettoAbzugebendeZertifikate .ueberlassungFreierVerkehrArt201 200 40 20 = 140 ∧
    aufbewahrungsEndeJahrArt7Abs6 2027 = 2031 ∧
    pruefungsEndJahrArt19Abs4 false 2027 = 2028 ∧
    pruefungsEndJahrArt19Abs4 true 2027 = 2031 := by
  decide

/-- **Rückkauf-Divergenz (Art. 23 Abs. 2 DE/EN vs. FR, `S`/`W2`; Omnibus-I vs. 1/3-Altfassung),
    einheitliche 2027-Befristung (Art. 23 Abs. 2a) und Löschungs-Rechtsstreitschutz (Art. 24):**
    * Bei 2027 gekauften Zertifikaten (Art.-22-Abs.-2-Pflicht 2027 = `60`, Vorjahr 2026 = `0`)
      erlaubt DE/EN den Rückkauf von bis zu `60` Zertifikaten, während der FR-Wortlaut
      (*„l’année civile précédant l’achat“*) auf `0` kappt!
    * 2026-Zertifikate können nach Art. 23 Abs. 2a i. V. m. Art. 23 Abs. 1 & Art. 24 Abs. 2
      einheitlich ausschließlich im Jahr `2027` zurückgekauft werden (`2028`/`2030` = `false`).
    * Bleibt ein vorsorglich kaufender Anmelder unter 50 t, werden nach Art. 23 Abs. 2 UAbs. 2
      alle `40` gekauften Zertifikate zurückgekauft.
    * Am `1. November 2027` werden alle 2026-Zertifikate gelöscht — ausgenommen strittige Mengen
      in einem anhängigen Rechtsstreit (Art. 24 Abs. 3). -/
theorem rueckkauf_divergenzen_art23_und_loeschung_art24 :
    maxRueckkaufZertifikateArt23Abs2 .omnibusI2025 .deEnErwerbsjahr 100 0 60 0 false = 60 ∧
    maxRueckkaufZertifikateArt23Abs2 .omnibusI2025 .frVorjahrDesErwerbs 100 0 60 0 false = 0 ∧
    maxRueckkaufZertifikateArt23Abs2 .omnibusI2025 .deEnErwerbsjahr 40 0 0 0 true = 40 ∧
    maxRueckkaufZertifikateArt23Abs2 .erstfassung2023 .deEnErwerbsjahr 90 90 0 0 false = 30 ∧
    rueckkauf2026ZertifikateZulaessigImJahr 2027 = true ∧
    rueckkauf2026ZertifikateZulaessigImJahr 2028 = false ∧
    rueckkauf2026ZertifikateZulaessigImJahr 2030 = false ∧
    zuLoeschendeZertifikateArt24 2027 2027 true 50 0 = 50 ∧
    zuLoeschendeZertifikateArt24 2027 2027 true 50 30 = 20 ∧
    zuLoeschendeZertifikateArt24 2028 2027 false 50 0 = 0 ∧
    zuLoeschendeZertifikateArt24 2029 2027 false 50 0 = 50 := by
  decide

/-- **Sanktions-Grenzen, Umgehungs-Ermessen (Art. 26 Abs. 2a i. V. m. Art. 25a Abs. 4 UAbs. 3)
    und Abgabepflicht-Vergleich (Art. 26 Abs. 2a vs. Abs. 3, `K`/`W2`):**
    * Beidseitige 10-%-Grenze für die Minderung nach Art. 26 Abs. 2a UAbs. 2 (ohne Umgehung):
      `55 000 kg` erlaubt Minderung bis auf `1 ×`, `55 001 kg` erzwingt die volle `3 ×`–`5 ×`-Spanne.
    * Bei festgestellter Umgehung (`some true`) — einschließlich des Art.-17-Abs.-7a-Falls — bleibt
      die Minderungszulässigkeit im Standard `.offenErmessen` ehrlich `.offen` (erst unter der
      ausdrücklichen Auslegung `.strengeAuslegungAusschluss` `.nein`, unter
      `.ermessenTrotzUmgehungOffen` `.ja`), weil Art. 25a Abs. 4 UAbs. 3 keinen zwingenden
      gesetzlichen Minderungsausschluss ausspricht.
    * Nach Art. 26 Abs. 3 behält der zugelassene CBAM-Anmelder seine Zertifikatsabgabepflicht
      (`true`), während der nicht zugelassene Einführer (ohne Registerkonto; Bemessung nach Abs. 4a
      auf Standardwertbasis) gemäß Art. 26 Abs. 2a UAbs. 1 und 2 durch Zahlung der Sanktion
      befreit wird (`false`). -/
theorem sanktionen_10prozent_grenze_und_befreiungs_asymmetrie_art26 (ehsSanktionEur : Nat) :
    minderungArt26Abs2aMoeglich 55_000 false (some false) = .ja ∧
    minderungArt26Abs2aMoeglich 55_001 false (some false) = .nein ∧
    minderungArt26Abs2aMoeglich 52_000 true (some true) = .offen ∧
    minderungArt26Abs2aMoeglich 52_000 true (some true) .strengeAuslegungAusschluss = .nein ∧
    minderungArt26Abs2aMoeglich 52_000 true (some true) .ermessenTrotzUmgehungOffen = .ja ∧
    minderungArt26Abs2aMoeglich 90_000 true (some false) = .ja ∧
    (bestimmeSanktionsRahmenArt26 ehsSanktionEur .zugelassenerAnmelderVerzugArt26Abs1).abgabepflichtBleibtBestehen = true ∧
    (bestimmeSanktionsRahmenArt26 ehsSanktionEur .zugelassenerAnmelderDrittverschuldenArt26Abs1a).abgabepflichtBleibtBestehen = true ∧
    (bestimmeSanktionsRahmenArt26 ehsSanktionEur
      (.nichtZugelassenSchwelleUeberschrittenArt26Abs2a 55_000 false (some false))).minJeZertifikatEur = some ehsSanktionEur ∧
    (bestimmeSanktionsRahmenArt26 ehsSanktionEur
      (.nichtZugelassenSchwelleUeberschrittenArt26Abs2a 55_000 false (some false))).abgabepflichtBleibtBestehen = false ∧
    (bestimmeSanktionsRahmenArt26 ehsSanktionEur
      (.nichtZugelassenSchwelleUeberschrittenArt26Abs2a 55_001 false (some false))).minJeZertifikatEur = some (3 * ehsSanktionEur) ∧
    (bestimmeSanktionsRahmenArt26 ehsSanktionEur
      (.nichtZugelassenSchwelleUeberschrittenArt26Abs2a 52_000 true (some true))).minJeZertifikatEur = none := by
  simp [minderungArt26Abs2aMoeglich, bestimmeSanktionsRahmenArt26,
    schwelleMasseKgOmnibusI, grenzeMinderung10ProzentArt26Abs2aKg,
    optionBoolNichtZuErgebnis]

/-- Konkretes Zahlenbeispiel der Gesamtsanktionsspanne (Basis `100 EUR` für `10` fehlende Zertifikate). -/
theorem beispiel_sanktionsspanne_10_zertifikate :
    gesamtSanktionsSpanneArt26 ehsBasisSanktionEur 10 .zugelassenerAnmelderVerzugArt26Abs1 = (some 1000, 1000) ∧
    gesamtSanktionsSpanneArt26 ehsBasisSanktionEur 10 .nichtZugelassenAllgemeinArt26Abs2 = (some 3000, 5000) ∧
    gesamtSanktionsSpanneArt26 ehsBasisSanktionEur 10
      (.nichtZugelassenSchwelleUeberschrittenArt26Abs2a 54_000 false (some false)) = (some 1000, 5000) ∧
    gesamtSanktionsSpanneArt26 ehsBasisSanktionEur 10
      (.nichtZugelassenSchwelleUeberschrittenArt26Abs2a 55_001 false (some false)) = (some 3000, 5000) ∧
    gesamtSanktionsSpanneArt26 ehsBasisSanktionEur 10
      (.nichtZugelassenSchwelleUeberschrittenArt26Abs2a 52_000 true (some true)) = (none, 5000) := by
  decide

end EuLawLean.CBAM
