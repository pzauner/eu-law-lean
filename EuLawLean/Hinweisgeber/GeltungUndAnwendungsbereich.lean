import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Hinweisgeber-Richtlinie: Geltung, Anwendungsbereich und Schutzvoraussetzungen (Art. 1–6 & Anhang Teil I–II RL (EU) 2019/1937)

Rechtsakt: Richtlinie (EU) 2019/1937 des Europäischen Parlaments und des Rates vom 23. Oktober 2019
zum Schutz von Personen, die Verstöße gegen das Unionsrecht melden (ABl. L 305 vom 26. 11. 2019,
S. 17).

Fassung: Konsolidierte (nicht amtliche) deutsche Fassung vom **30. 12. 2024**
(`02019L1937-20241230`) — per CELLAR-SPARQL als aktuellste deutsche Konsolidierung verifiziert —
nach sechs bereits konsolidierten Änderungsakten sowie einem siebten, künftig anwendbaren
Änderungsakt (**Prüftermin: 14. 12. 2027**):
1. Verordnung (EU) 2020/1503 (Schwarmfinanzierungsdienstleister / ECSP, ABl. L 347 vom 20. 10. 2020,
   S. 1 → Anhang Teil I.B Ziff. xxi);
2. Verordnung (EU) 2022/1925 (Gesetz über digitale Märkte / DMA, ABl. L 265 vom 12. 10. 2022,
   S. 1 → Anhang Teil I.J Ziff. iv);
3. Verordnung (EU) 2023/1114 (Märkte für Kryptowerte / MiCAR, ABl. L 150 vom 9. 6. 2023, S. 40 →
   Anhang Teil I.B Ziff. xxii via Art. 147 MiCA);
4. Verordnung (EU) 2024/573 (Fluorierte Treibhausgase / F-Gase-VO, ABl. L, 2024/573 vom
   20. 2. 2024 → Anhang Teil I.E.2 Ziff. vi);
5. Richtlinie (EU) 2024/1640 (6. Geldwäsche-RL / AMLD6, ABl. L, 2024/1640 vom 19. 6. 2024 →
   Anhang Teil II.A.2 Ziff. iii: VO (EU) 2024/1624 / AMLR);
6. Richtlinie (EU) 2024/1760 (Sorgfaltspflichten von Unternehmen im Hinblick auf Nachhaltigkeit /
   CSDDD, ABl. L, 2024/1760 vom 5. 7. 2024 → Anhang Teil I.E.2 Ziff. vii);
7. **Künftiger 7. Änderungsakt (Prüftermin 14. 12. 2027):** Verordnung (EU) 2024/3015 über ein
   Verbot von in Zwangsarbeit hergestellten Produkten (ABl. L, 2024/3015 vom 12. 12. 2024): fügt
   nach Art. 36 VO (EU) 2024/3015 eine **Ziff. iv in Anhang Teil I.C.1** an, gilt jedoch gemäß
   Art. 39 VO (EU) 2024/3015 erst ab dem **14. 12. 2027** und ist deshalb in `02019L1937-20241230`
   noch nicht konsolidiert.

Berichtigungsprüfung (CELLAR-SPARQL): Die Amtsblatt-Berichtigungen `32019L1937R(01)` (20. 8. 2020,
nur `SWE`), `32019L1937R(02)` (25. 3. 2021, nur `ITA`/`LAV`) und `32019L1937R(03)` (ABl. L,
2025/90132 vom 7. 2. 2025, nur `DAN`) betreffen nicht die deutsche Fassung. Bemerkenswert für die
Auslegung der Beweislastumkehr des Art. 21 Abs. 5 i. V. m. ErwG 93 ist gleichwohl
`32019L1937R(03)`: Sie streicht in ErwG 93 DA ausdrücklich das Kausalitätselement *„som følge
deraf“* und bestätigt damit die nicht-kausale prima-facie-Lesart des ErwG 93 (EN *„demonstrates
prima facie“*, FR *„démontre à première vue“*, DE „darlegt“). Sämtliche operativen Artikel und
Anhänge werden wörtlich gegen `02019L1937-20241230`, sämtliche Erwägungsgründe gegen die
Amtsblatt-Erstfassung `32019L1937` zitiert.

Modelliert:
* **Art. 1 und Art. 2 sowie Anhang Teil I–II (Sachlicher Anwendungsbereich):**
  - Alle **10 sachlichen Teilbereiche** des Art. 2 Abs. 1 Buchst. a Ziff. i–x (Anhang Teil I.A–J),
    ergänzt um Art. 2 Abs. 1 Buchst. b (finanzielle Interessen der Union nach Art. 325 AEUV) und
    Art. 2 Abs. 1 Buchst. c (Binnenmarkt nach Art. 26 Abs. 2 AEUV, Wettbewerb, staatliche Beihilfen
    und Körperschaftsteuer-Gestaltungen);
  - Konsolidierte Anhang-Rechtsakte bis `02019L1937-20241230` (alle sechs konsolidierten
    Änderungsakte sowie DSGVO, ePrivacy, PSD2, Verbraucherrechte, **Warenkauf-RL (EU) 2019/771
    unmittelbar in Anhang Teil I.I Ziff. iii**, Digitale Inhalte, UGP, Verbraucherkredit-RL
    2008/48/EG in Teil I.I Ziff. vii), dynamische Bezugnahme nach **ErwG 19** für aufgehobene, im
    Anhang noch wörtlich genannte Vorgängerakte (RL 2001/95/EG → GPSR VO (EU) 2023/988 ab
    13. 12. 2024; RL (EU) 2016/1148 → NIS-2 RL (EU) 2022/2555 ab 18. 10. 2024; RL 2008/48/EG →
    Verbraucherkredit-RL (EU) 2023/2225 / CCD2 ab **20. 11. 2026** gemäß Art. 47 UAbs. 4 CCD2 bei
    Altvertragsfortgeltung nach Art. 47 UAbs. 2 CCD2), **Erstreckung durch unionsrechtlichen
    Anwendungsbefehl außerhalb des Anhangs** (insb. **Art. 87 KI-VO / VO (EU) 2024/1689**, ohne
    Anhangsänderung) sowie Abgrenzung zu nicht im Anhang aufgeführten Sektorakten (insb. DORA
    VO (EU) 2022/2554);
  - Öffnungsklausel für mitgliedstaatliche Erweiterungen nach Art. 2 Abs. 2 (ehrlich `.offen` ohne
    nationale Ausdehnungsentscheidung).
* **Art. 3 Abs. 1–4 (Sektorspezifischer Vorrang, Ausschluss und Unberührtheitsklauseln):**
  - *Lex-specialis*-Vorrang der sektorspezifischen Rechtsakte in **Anhang Teil II** (Art. 3 Abs. 1
    Satz 1) bei gleichzeitiger subsidiärer Auffanggeltung der RL (EU) 2019/1937 für nicht
    verbindlich geregelte Fragen (Art. 3 Abs. 1 Satz 2);
  - Echter **Ausschluss** (`.nein`) ausschließlich nach **Art. 3 Abs. 2 Satz 2** (Meldungen zu
    Verteidigungs- oder Sicherheitsvergaben ohne Unionsrechtsbindung);
  - **Unberührtheitsklauseln** (`.offen` statt Totalausschluss) nach **Art. 3 Abs. 2 Satz 1**
    (nationale Sicherheit / wesentliche Sicherheitsinteressen) und **Art. 3 Abs. 3 Buchst. a–d**
    (Verschlusssachen, anwaltliche und ärztliche Verschwiegenheit, richterliches
    Beratungsgeheimnis, Strafprozessrecht): Das Sonderrecht geht für die konkret betroffenen
    Informationen vor, ohne den Richtlinienschutz für nicht betroffene Teile insgesamt
    auszuschließen;
  - Unberührtheit kollektivarbeitsrechtlicher Konsultationsrechte und Tarifautonomie bei vollem
    Erhalt des Richtlinien-Schutzniveaus (Art. 3 Abs. 4).
* **Art. 4 Abs. 1–4 und Art. 5 (Persönlicher Anwendungsbereich und Grundbegriffe):**
  - Sämtliche geschützten Personenkategorien: Arbeitnehmer i. S. d. Art. 45 Abs. 1 AEUV einschl.
    Beamte (Abs. 1 Buchst. a), Selbstständige i. S. d. Art. 49 AEUV (Buchst. b), Anteilseigner,
    Verwaltungs-, Leitungs- oder Aufsichtsorgane einschl. nicht geschäftsführender Mitglieder sowie
    Freiwillige und bezahlte/unbezahlte Praktikanten (Buchst. c), Beschäftigte von Auftragnehmern,
    Unterauftragnehmern und Lieferanten (Buchst. d), ehemalige Beschäftigte (Abs. 2), Bewerber und
    vorvertragliche Verhandlungen (Abs. 3) sowie mittelbar nach Kapitel VI geschützte Mittler,
    verbundene Dritte (Kollegen, Verwandte) und verbundene juristische Personen (Abs. 4);
  - Weite Definition des Verstoßbegriffs nach Art. 5 Nr. 1 (rechtswidrige Handlungen/Unterlassungen
    oder Ziel- bzw. Zweckumgehung nach ErwG 42) und des beruflichen Kontextes (Art. 5 Nr. 9).
* **Art. 6 Abs. 1–4 (Schutzvoraussetzungen, anonyme Meldungen und EU-Organe):**
  - Doppelter subjektiv-objektiver Maßstab („hinreichender Grund zu der Annahme“ der Wahrheit und
    des Anwendungsbereichs zum Zeitpunkt der Meldung, einschl. Schutz gutgläubiger Irrtümer nach
    ErwG 32) sowie ordnungsgemäßer Meldeweg (intern Art. 7, extern Art. 10, EU-Organ Art. 6 Abs. 4
    oder Offenlegung Art. 15);
  - Mitgliedstaatliches Ermessen zur Bearbeitung anonymer Meldungen (Art. 6 Abs. 2 → ehrlich
    `.offen` ohne nationale Pflicht) bei zwingendem Schutz anonym Meldender nach späterer
    Identifizierung und Repressalien (Art. 6 Abs. 3);
  - Gleichstellung von Meldungen an zuständige Organe, Einrichtungen oder sonstige Stellen der Union
    mit externen Meldungen (Art. 6 Abs. 4).

Nicht modelliert:
* Sämtliche Einzelrechtsakte der Anhänge Teil I.A–J (über 100 Rechtsakte); abgebildet werden die
  10 Sachbereiche, sämtliche 6 konsolidierten Änderungsakte bis `02019L1937-20241230` sowie die
  systematisch und für Cross-Act-Brücken relevanten Referenzrechtsakte aus Teil I und Teil II.
* Sonderstatut der Beamten und sonstigen Bediensteten der Union nach Art. 22a–22c Beamtenstatut
  (ErwG 23) und bezahlte staatliche Informanten der Strafverfolgungsbehörden (ErwG 30).
* Einzelfallwertung unbestimmter Begriffe („hinreichender Grund zu der Annahme“, „beruflicher
  Kontext“, „verbindlich geregelt“, „nationale Sicherheit“): diese werden ehrlich als `Option Bool`
  übergeben und liefern bei `none` stets `Ergebnis.offen`.
-/

namespace EuLawLean.Hinweisgeber

open EuLawLean

/-- Richtlinie (EU) 2019/1937 (Hinweisgeber-Richtlinie / Whistleblower-RL). -/
def hinweisgeberRL : Rechtsakt where
  celex := "02019L1937-20241230"
  kurz := "Hinweisgeber-RL"
  titel := "Richtlinie (EU) 2019/1937 zum Schutz von Personen, die Verstöße gegen das Unionsrecht melden"
  fassung := "konsolidierte (nicht amtliche) Fassung vom 30. 12. 2024 (nach 6 Änderungsakten bis RL (EU) 2024/1760; 7. Änderungsakt VO (EU) 2024/3015 Art. 36 → Anhang Teil I.C.1 Ziff. iv ab 14. 12. 2027; Erwägungsgründe aus Amtsblatt-Erstfassung 32019L1937)"

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20211217` = 17. Dezember 2021). -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines geklärten Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Umwandlung einer optionalen Sachverhaltsklärung in `Ergebnis` (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisUnd]

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisOder]

/-! ## Wörtliche Zitate (`02019L1937-20241230` & `32019L1937`) -/

def art1 : Zitat := zitat "02019L1937-20241230" "Art. 1"
  "Ziel dieser Richtlinie ist eine bessere Durchsetzung des Unionsrechts und der Unionspolitik in \
  bestimmten Bereichen durch die Festlegung gemeinsamer Mindeststandards, die ein hohes \
  Schutzniveau für Personen sicherstellen, die Verstöße gegen das Unionsrecht melden."

def art2_1_a : Zitat := zitat "02019L1937-20241230" "Art. 2 Abs. 1 Buchst. a"
  "Verstöße, die in den Anwendungsbereich der im Anhang aufgeführten Rechtsakte der Union fallen \
  und folgende Bereiche betreffen: i) öffentliches Auftragswesen, ii) Finanzdienstleistungen, \
  Finanzprodukte und Finanzmärkte sowie Verhinderung von Geldwäsche und Terrorismusfinanzierung, \
  iii) Produktsicherheit und -konformität, iv) Verkehrssicherheit, v) Umweltschutz, vi) \
  Strahlenschutz und kerntechnische Sicherheit, vii) Lebensmittel- und Futtermittelsicherheit, \
  Tiergesundheit und Tierschutz, viii) öffentliche Gesundheit, ix) Verbraucherschutz, x) Schutz \
  der Privatsphäre und personenbezogener Daten sowie Sicherheit von Netz- und Informationssystemen;"

def art2_1_b : Zitat := zitat "02019L1937-20241230" "Art. 2 Abs. 1 Buchst. b"
  "Verstöße gegen die finanziellen Interessen der Union im Sinne von Artikel 325 AEUV sowie gemäß \
  den genaueren Definitionen in einschlägigen Unionsmaßnahmen;"

def art2_1_c : Zitat := zitat "02019L1937-20241230" "Art. 2 Abs. 1 Buchst. c"
  "Verstöße gegen die Binnenmarktvorschriften im Sinne von Artikel 26 Absatz 2 AEUV, einschließlich \
  Verstöße gegen Unionsvorschriften über Wettbewerb und staatliche Beihilfen, sowie Verstöße gegen \
  die Binnenmarktvorschriften in Bezug auf Handlungen, die die Körperschaftsteuer-Vorschriften \
  verletzen oder in Bezug auf Vereinbarungen, die darauf abzielen, sich einen steuerlichen Vorteil \
  zu verschaffen, der dem Ziel oder dem Zweck des geltenden Körperschaftsteuerrechts zuwiderläuft."

def art2_2 : Zitat := zitat "02019L1937-20241230" "Art. 2 Abs. 2"
  "Diese Richtlinie lässt die Befugnis der Mitgliedstaaten unberührt, den Schutz nach nationalem \
  Recht in Bezug auf Bereiche oder Rechtsakte auszudehnen, die nicht unter Absatz 1 fallen."

def art3_1 : Zitat := zitat "02019L1937-20241230" "Art. 3 Abs. 1"
  "Falls die in Teil II des Anhangs aufgeführten sektorspezifischen Rechtsakte der Union \
  spezifische Regeln über die Meldung von Verstößen enthalten, gelten diese Regeln. Die \
  Bestimmungen dieser Richtlinie gelten insoweit, als die betreffende Frage durch diese \
  sektorspezifischen Rechtsakte der Union nicht verbindlich geregelt ist."

def art3_2 : Zitat := zitat "02019L1937-20241230" "Art. 3 Abs. 2"
  "Diese Richtlinie berührt nicht die Verantwortung der Mitgliedstaaten, die nationale Sicherheit \
  zu gewährleisten, oder ihre Befugnis zum Schutz ihrer wesentlichen Sicherheitsinteressen. Diese \
  Richtlinie gilt insbesondere nicht für Meldungen von Verstößen gegen die Vorschriften für die \
  Vergabe öffentlicher Aufträge, die Verteidigungs- oder Sicherheitsaspekte betreffen, es sei \
  denn, diese fallen unter das einschlägige Unionsrecht."

def art3_3 : Zitat := zitat "02019L1937-20241230" "Art. 3 Abs. 3"
  "Diese Richtlinie berührt nicht die Anwendung von Unionsrecht oder nationalem Recht in Bezug auf \
  alle folgenden Punkte: a) den Schutz von Verschlusssachen; b) den Schutz der anwaltlichen und \
  ärztlichen Verschwiegenheitspflichten; c) das richterliche Beratungsgeheimnis; d) das \
  Strafprozessrecht."

def art3_4 : Zitat := zitat "02019L1937-20241230" "Art. 3 Abs. 4"
  "Diese Richtlinie berührt nicht die nationalen Vorschriften über die Wahrnehmung des Rechts von \
  Arbeitnehmern, ihre Vertreter oder Gewerkschaften zu konsultieren, und über den Schutz vor \
  ungerechtfertigten nachteiligen Maßnahmen aufgrund einer solchen Konsultation sowie über die \
  Autonomie der Sozialpartner und deren Recht, Tarifverträge einzugehen. Dies gilt unbeschadet des \
  durch diese Richtlinie garantierten Schutzniveaus."

def art4_1 : Zitat := zitat "02019L1937-20241230" "Art. 4 Abs. 1"
  "Diese Richtlinie gilt für Hinweisgeber, die im privaten oder im öffentlichen Sektor tätig sind \
  und im beruflichen Kontext Informationen über Verstöße erlangt haben, und schließt mindestens \
  folgende Personen ein: a) Arbeitnehmer im Sinne von Artikel 45 Absatz 1 AEUV, einschließlich \
  Beamte; b) Selbstständige im Sinne von Artikel 49 AEUV; c) Anteilseigner und Personen, die dem \
  Verwaltungs-, Leitungs- oder Aufsichtsorgan eines Unternehmens angehören, einschließlich der \
  nicht geschäftsführenden Mitglieder, sowie Freiwillige und bezahlte oder unbezahlte Praktikanten; \
  d) Personen, die unter der Aufsicht und Leitung von Auftragnehmern, Unterauftragnehmern und \
  Lieferanten arbeiten."

def art4_2_bis_3 : Zitat := zitat "02019L1937-20241230" "Art. 4 Abs. 2–3"
  "(2) Diese Richtlinie gilt auch für Hinweisgeber, die Informationen über Verstöße melden oder \
  offenlegen, von denen sie im Rahmen eines inzwischen beendeten Arbeitsverhältnisses Kenntnis \
  erlangt haben. (3) Diese Richtlinie gilt auch für Hinweisgeber, deren Arbeitsverhältnis noch \
  nicht begonnen hat und die während des Einstellungsverfahrens oder anderer vorvertraglicher \
  Verhandlungen Informationen über Verstöße erlangt haben."

def art4_4 : Zitat := zitat "02019L1937-20241230" "Art. 4 Abs. 4"
  "Die Maßnahmen zum Schutz von Hinweisgebern gemäß Kapitel VI gelten, soweit einschlägig, auch \
  für a) Mittler, b) Dritte, die mit den Hinweisgebern in Verbindung stehen und in einem \
  beruflichen Kontext Repressalien erleiden könnten, wie z. B. Kollegen oder Verwandte des \
  Hinweisgebers, und c) juristische Personen, die im Eigentum des Hinweisgebers stehen oder für \
  die der Hinweisgeber arbeitet oder mit denen er in einem beruflichen Kontext anderweitig in \
  Verbindung steht."

def art5_1 : Zitat := zitat "02019L1937-20241230" "Art. 5 Nr. 1"
  "„Verstöße“ Handlungen oder Unterlassungen, die i) rechtswidrig sind und mit den Rechtsakten \
  der Union und den Bereichen in Zusammenhang stehen, die in den sachlichen Anwendungsbereich \
  gemäß Artikel 2 fallen, oder ii) dem Ziel oder dem Zweck der Vorschriften der Rechtsakte der \
  Union und der Bereiche, die in den sachlichen Anwendungsbereich gemäß Artikel 2 fallen, \
  zuwiderlaufen;"

def art5_9 : Zitat := zitat "02019L1937-20241230" "Art. 5 Nr. 9"
  "„beruflicher Kontext“ laufende oder frühere Arbeitstätigkeiten im öffentlichen oder im privaten \
  Sektor, durch die Personen unabhängig von der Art der Tätigkeiten Informationen über Verstöße \
  erlangen und bei denen sich diese Personen Repressalien ausgesetzt sehen könnten, wenn sie diese \
  Informationen melden würden;"

def art6_1 : Zitat := zitat "02019L1937-20241230" "Art. 6 Abs. 1"
  "Hinweisgeber haben Anspruch auf Schutz nach dieser Richtlinie, sofern a) sie hinreichenden \
  Grund zu der Annahme hatten, dass die gemeldeten Informationen über Verstöße zum Zeitpunkt der \
  Meldung der Wahrheit entsprachen und dass diese Informationen in den Anwendungsbereich dieser \
  Richtlinie fielen, und b) sie intern gemäß Artikel 7 oder extern gemäß Artikel 10 Meldung \
  erstattet haben oder eine Offenlegung gemäß Artikel 15 vorgenommen haben."

def art6_2 : Zitat := zitat "02019L1937-20241230" "Art. 6 Abs. 2"
  "Unbeschadet der nach Unionsrecht bestehenden Verpflichtungen in Bezug auf anonyme Meldungen \
  berührt diese Richtlinie nicht die Befugnis der Mitgliedstaaten zu entscheiden, ob juristische \
  Personen des privaten oder öffentlichen Sektors und zuständige Behörden zur Entgegennahme und \
  Weiterverfolgung anonymer Meldungen von Verstößen verpflichtet sind."

def art6_3 : Zitat := zitat "02019L1937-20241230" "Art. 6 Abs. 3"
  "Personen, die Informationen über Verstöße anonym gemeldet oder offengelegt haben, anschließend \
  jedoch identifiziert wurden und Repressalien erleiden, haben dennoch Anspruch auf Schutz gemäß \
  Kapitel VI, sofern sie die Voraussetzungen gemäß Absatz 1 erfüllen."

def art6_4 : Zitat := zitat "02019L1937-20241230" "Art. 6 Abs. 4"
  "Personen, die den zuständigen Organen, Einrichtungen oder sonstigen Stellen der Union in den \
  Anwendungsbereich dieser Richtlinie fallende Verstöße melden, haben unter den gleichen \
  Bedingungen Anspruch auf Schutz im Rahmen dieser Richtlinie wie Personen, die extern Meldung \
  erstatten."

def anhang_teilIB_xxi_xxii : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.B Ziff. xxi–xxii"
  "xxi) Verordnung (EU) 2020/1503 des Europäischen Parlaments und des Rates vom 7. Oktober 2020 \
  über Europäische Schwarmfinanzierungsdienstleister für Unternehmen und zur Änderung der \
  Verordnung (EU) 2017/1129 und der Richtlinie (EU) 2019/1937 (ABl. L 347 vom 20.10.2020, S. 1); \
  xxii) Verordnung (EU) 2023/1114 des Europäischen Parlaments und des Rates vom 31. Mai 2023 über \
  Märkte für Kryptowerte und zur Änderung der Verordnungen (EU) Nr. 1093/2010 und (EU) \
  Nr. 1095/2010 sowie der Richtlinien 2013/36/EU und (EU) 2019/1937 (ABl. L 150 vom 9.6.2023, \
  S. 40)."

def anhang_teilIE2_vi_vii : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.E.2 Ziff. vi–vii"
  "vi) Verordnung (EU) 2024/573 des Europäischen Parlaments und des Rates vom 7. Februar 2024 über \
  fluorierte Treibhausgase, zur Änderung der Richtlinie (EU) 2019/1937 und zur Aufhebung der \
  Verordnung (EU) Nr. 517/2014 (ABl. L, 2024/573, 20.2.2024, ELI: \
  http://data.europa.eu/eli/reg/2024/573/oj.); vii) Richtlinie (EU) 2024/1760 des Europäischen \
  Parlaments und des Rates vom 13. Mai 2024 über die Sorgfaltspflichten von Unternehmen im \
  Hinblick auf Nachhaltigkeit und zur Änderung der Richtlinie (EU) 2019/1937 und Verordnung (EU) \
  2023/2859 (ABl. L, 2024/1760, 5.7.2024, ELI: http://data.europa.eu/eli/dir/2024/1760/oj)."

def anhang_teilII_iii_iv : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.I Ziff. iii–iv"
  "iii) Richtlinie (EU) 2019/771 des Europäischen Parlaments und des Rates vom 20. Mai 2019 über \
  bestimmte vertragsrechtliche Aspekte des Warenkaufs, zur Änderung der Verordnung (EU) 2017/2394 \
  und der Richtlinie 2009/22/EG sowie zur Aufhebung der Richtlinie 1999/44/EG (ABl. L 136 vom \
  22.5.2019, S. 28); iv) Richtlinie 1999/44/EG des Europäischen Parlaments und des Rates vom \
  25. Mai 1999 zu bestimmten Aspekten des Verbrauchsgüterkaufs und der Garantien für \
  Verbrauchsgüter (ABl. L 171 vom 7.7.1999, S. 12);"

def anhang_teilII_vii : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.I Ziff. vii"
  "vii) Richtlinie 2008/48/EG des Europäischen Parlaments und des Rates vom 23. April 2008 über \
  Verbraucherkreditverträge und zur Aufhebung der Richtlinie 87/102/EWG des Rates (ABl. L 133 \
  vom 22.5.2008, S. 66);"

def anhang_teilIJ_i_iv : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.J Ziff. i–iv"
  "i) Richtlinie 2002/58/EG des Europäischen Parlaments und des Rates vom 12. Juli 2002 über die \
  Verarbeitung personenbezogener Daten und den Schutz der Privatsphäre in der elektronischen \
  Kommunikation (Datenschutzrichtlinie für elektronische Kommunikation) (ABl. L 201 vom \
  31.7.2002, S. 37); ii) Verordnung (EU) 2016/679 des Europäischen Parlaments und des Rates vom \
  27. April 2016 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum \
  freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung) \
  (ABl. L 119 vom 4.5.2016, S. 1); iii) Richtlinie (EU) 2016/1148 des Europäischen Parlaments und \
  des Rates vom 6. Juli 2016 über Maßnahmen zur Gewährleistung eines hohen gemeinsamen \
  Sicherheitsniveaus von Netz- und Informationssystemen in der Union (ABl. L 194 vom 19.7.2016, \
  S. 1); iv) Verordnung (EU) 2022/1925 des Europäischen Parlaments und des Rates vom 14. September \
  2022 über bestreitbare und faire Märkte im digitalen Sektor und zur Änderung der Richtlinien \
  (EU) 2019/1937 und (EU) 2020/1828 (Gesetz über digitale Märkte) (ABl. L 265 vom 21.9.2022, \
  S. 1)."

def anhang_teilIIA2_iii : Zitat := zitat "02019L1937-20241230" "Anhang Teil II.A.2 Ziff. iii"
  "iii) Verordnung (EU) 2024/1624 des Europäischen Parlaments und des Rates vom 31. Mai 2024 zur \
  Verhinderung der Nutzung des Finanzsystems für Zwecke der Geldwäsche oder der \
  Terrorismusfinanzierung (ABl. L, 2024/1624, 19.6.2024, ELI: \
  http://data.europa.eu/eli/reg/2024/1624/oj)."

def kiVO_art87 : Zitat := zitat "02024R1689-20260727" "Art. 87 KI-VO"
  "Für die Meldung von Verstößen gegen diese Verordnung und den Schutz von Personen, die solche \
  Verstöße melden, gilt die Richtlinie (EU) 2019/1937."

def erwg19 : Zitat := zitat "32019L1937" "ErwG 19"
  "Darüber hinaus ist die Bezugnahme auf die Unionsrechtsakte im Anhang als dynamische Bezugnahme \
  im Sinne des üblichen Systems für Bezugnahmen in Unionsrechtsakten zu verstehen. Demzufolge \
  bezieht sich die Bezugnahme, wenn der Unionsrechtsakt im Anhang geändert wird, auf die geänderte \
  Fassung des Rechtsakts, und wenn der Unionsrechtsakt im Anhang ersetzt wird, bezieht sich die \
  Bezugnahme auf den neuen Rechtsakt."

def erwg32 : Zitat := zitat "32019L1937" "ErwG 32"
  "Gleichzeitig wird mit dieser Anforderung gewährleistet, dass der Schutz auch dann gilt, wenn \
  ein Hinweisgeber in gutem Glauben ungenaue Informationen über Verstöße gemeldet hat. In \
  ähnlicher Weise sollten Hinweisgeber Schutz im Rahmen dieser Richtlinie erhalten, wenn sie \
  hinreichenden Grund zu der Annahme haben, dass die gemeldeten Informationen in den \
  Anwendungsbereich der Richtlinie fallen. Aus welchen Gründen der Hinweisgeber Informationen \
  meldet, sollte bei der Entscheidung, ob die Person Schutz erhalten sollte, keine Rolle spielen."

def erwg43 : Zitat := zitat "32019L1937" "ErwG 43"
  "Demgegenüber sollte Personen, die Informationen melden, die bereits öffentlich in vollem Umfang \
  verfügbar sind oder bei denen es sich um unbegründete Spekulationen oder Gerüchte handelt, kein \
  Schutz gewährt werden."

/-! ## Sachlicher Anwendungsbereich (Art. 2 & Anhang Teil I–II) -/

/-- Die 10 sachlichen Teilbereiche des Art. 2 Abs. 1 Buchst. a Ziff. i–x (Anhang Teil I.A–J). -/
inductive SachbereichAnhangTeilI where
  /-- Ziff. i (Teil I.A): Öffentliches Auftragswesen. -/
  | oeffentlichesAuftragswesen
  /-- Ziff. ii (Teil I.B): Finanzdienstleistungen, Finanzprodukte, Finanzmärkte, AML/CFT. -/
  | finanzdienstleistungenUndGeldwaesche
  /-- Ziff. iii (Teil I.C): Produktsicherheit und -konformität. -/
  | produktsicherheitUndKonformitaet
  /-- Ziff. iv (Teil I.D): Verkehrssicherheit. -/
  | verkehrssicherheit
  /-- Ziff. v (Teil I.E): Umweltschutz. -/
  | umweltschutz
  /-- Ziff. vi (Teil I.F): Strahlenschutz und kerntechnische Sicherheit. -/
  | strahlenschutzUndKerntechnik
  /-- Ziff. vii (Teil I.G): Lebensmittel- und Futtermittelsicherheit, Tiergesundheit und Tierschutz. -/
  | lebensmittelUndTierschutz
  /-- Ziff. viii (Teil I.H): Öffentliche Gesundheit. -/
  | oeffentlicheGesundheit
  /-- Ziff. ix (Teil I.I): Verbraucherschutz. -/
  | verbraucherschutz
  /-- Ziff. x (Teil I.J): Privatsphäre, Datenschutz sowie Sicherheit von Netz- und Informationssystemen. -/
  | datenschutzUndNetzsicherheit
deriving DecidableEq, Repr

namespace SachbereichAnhangTeilI

def alle : List SachbereichAnhangTeilI :=
  [ oeffentlichesAuftragswesen, finanzdienstleistungenUndGeldwaesche,
    produktsicherheitUndKonformitaet, verkehrssicherheit, umweltschutz,
    strahlenschutzUndKerntechnik, lebensmittelUndTierschutz,
    oeffentlicheGesundheit, verbraucherschutz, datenschutzUndNetzsicherheit ]

theorem alle_laenge : alle.length = 10 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (s : SachbereichAnhangTeilI) : s ∈ alle := by
  cases s <;> decide

end SachbereichAnhangTeilI

/-- Einordnung eines Verstoßes in den sachlichen Anwendungsbereich des Art. 2 (einschließlich
    unionsrechtlicher Anwendungsbefehle außerhalb des Anhangs, insb. Art. 87 KI-VO). -/
inductive SachbereichArt2 where
  /-- Art. 2 Abs. 1 Buchst. a: Verstoß im Bereich eines im Anhang gelisteten Unionsrechtsakts. -/
  | anhangRechtsakt (bereich : SachbereichAnhangTeilI)
  /-- Art. 2 Abs. 1 Buchst. b: Finanzielle Interessen der Union i. S. d. Art. 325 AEUV. -/
  | finanzielleInteressenArt325
  /-- Art. 2 Abs. 1 Buchst. c: Binnenmarkt (Art. 26 Abs. 2 AEUV), Wettbewerb, Beihilfen, KSt. -/
  | binnenmarktWettbewerbBeihilfenKSt
  /-- Unionsrechtlicher Anwendungsbefehl außerhalb des Anhangs (z. B. Art. 87 KI-VO /
      VO (EU) 2024/1689 ab 2. 8. 2026 nach Art. 113 KI-VO): erstreckt die RL (EU) 2019/1937
      unmittelbar durch den späteren Sektorrechtsakt, ohne den Anhang zu ändern. -/
  | erstreckungDurchAnwendungsbefehlAusserhalbAnhang
  /-- Nicht in Art. 2 Abs. 1 erfasster Bereich (z. B. nationales Straf- oder Arbeitsrecht). -/
  | nichtInArt2Abs1
deriving DecidableEq, Repr

/-- Stellung eines Rechtsakts im Anhang der konsolidierten Fassung `02019L1937-20241230`
    (einschließlich Erstreckung durch unionsrechtlichen Anwendungsbefehl außerhalb des Anhangs). -/
inductive AnhangStellung where
  /-- Anhang Teil I.B (Finanzdienstleistungen → 0-Schwelle nach Art. 8 Abs. 4!). -/
  | teilIB
  /-- Anhang Teil I außerhalb I.B (reguläre 50-Arbeitnehmer-Schwelle nach Art. 8 Abs. 3). -/
  | teilIAusserhalbIB
  /-- Anhang Teil II (sektorspezifischer Vorrang nach Art. 3 Abs. 1 UND 0-Schwelle nach Art. 8 Abs. 4!). -/
  | teilII
  /-- Nicht im Anhang von `02019L1937-20241230` gelistet, aber durch einen eigenständigen
      unionsrechtlichen Anwendungsbefehl auf die RL (EU) 2019/1937 erstreckt (z. B. Art. 87 KI-VO). -/
  | erstreckungDurchAnwendungsbefehlAusserhalbAnhang
  /-- Nicht im Anhang von `02019L1937-20241230` genannt und ohne Anwendungsbefehl. -/
  | nichtImAnhang
deriving DecidableEq, Repr

/-- Zentrale Referenzrechtsakte des Anhangs (Stand `02019L1937-20241230`, einschl. aller sechs
    konsolidierten Änderungsakte, des 7. Änderungsakts VO (EU) 2024/3015 ab 14. 12. 2027,
    dynamischer Nachfolgeakte nach ErwG 19 sowie Art. 87 KI-VO). -/
inductive ReferenzRechtsaktAnhang where
  -- Die 6 konsolidierten Änderungsakte bis 30. 12. 2024:
  | ecsp_2020_1503
  | dma_2022_1925
  | micar_2023_1114
  | fgase_2024_573
  | amlr_2024_1624
  | csddd_2024_1760
  -- 7. Änderungsakt (Art. 36 VO (EU) 2024/3015 → Anhang Teil I.C.1 Ziff. iv ab 14. 12. 2027):
  | zwangsarbeit_2024_3015
  -- Weitere zentrale Anhang-I/II-Rechtsakte (u. a. für Cross-Act-Brücken):
  | dsgvo_2016_679
  | eprivacy_2002_58
  | psd2_2015_2366
  | verbraucherrechte_2011_83
  | ugp_2005_29
  /-- Direkt in Anhang Teil I.I Ziff. iii genannt (nicht erst über dynamische Nachfolge!). -/
  | warenkauf_2019_771
  | digitaleInhalte_2019_770
  /-- In Anhang Teil I.I Ziff. vii genannt; gilt für Altverträge fort (Art. 47 UAbs. 2 CCD2). -/
  | verbraucherkredit_2008_48
  | crd_2013_36
  | mar_596_2014
  | zivilluftfahrt_376_2014
  | offshore_2013_30
  -- Nachfolgeakte über dynamische Bezugnahme (ErwG 19) statt ausdrücklicher Anhangsänderung:
  | gpsr_2023_988_via_2001_95
  | nis2_2022_2555_via_2016_1148
  /-- Dynamische Nachfolge RL 2008/48/EG → RL (EU) 2023/2225 (CCD2) ab 20. 11. 2026
      (Art. 47 UAbs. 4 CCD2; für am 20. 11. 2026 bestehende Verträge gilt Art. 47 UAbs. 2 CCD2). -/
  | ccd2_2023_2225_via_2008_48
  -- Eigenständiger unionsrechtlicher Anwendungsbefehl ohne Anhangsänderung (Art. 87 KI-VO):
  | kiVO_2024_1689
  -- Eigenständiger Sektorakt ohne Eintrag im Anhang von 02019L1937-20241230:
  | dora_2022_2554
deriving DecidableEq, Repr

/-- Stichtag für die Anwendbarkeit des 7. Änderungsakts VO (EU) 2024/3015 (Art. 36, Art. 39:
    `14. Dezember 2027`). -/
def stichtagZwangsarbeitsVO : DatumZahl := 20271214

/-- Stichtag für die dynamische Nachfolge RL 2008/48/EG → RL (EU) 2023/2225 / CCD2
    (Art. 47 UAbs. 1 und 4 CCD2: `20. November 2026`). -/
def stichtagCCD2Nachfolge : DatumZahl := 20261120

/-- Zuordnung zur Anhangsstellung in `02019L1937-20241230` (unter Einbeziehung dynamischer
    Nachfolgeakte gemäß ErwG 19 sowie von Art. 87 KI-VO als Erstreckung außerhalb des Anhangs).
    Hinweis: VO (EU) 2024/3015 (Zwangsarbeit) ändert Anhang Teil I.C.1 Ziff. iv erst ab dem
    `14. 12. 2027` und ist in der Konsolidierung `02019L1937-20241230` daher noch `.nichtImAnhang`
    (vgl. die zeitbezogene Funktion `anhangStellungAmDatum`). -/
def anhangStellung : ReferenzRechtsaktAnhang → AnhangStellung
  | .ecsp_2020_1503 => .teilIB
  | .micar_2023_1114 => .teilIB
  | .psd2_2015_2366 => .teilIB
  | .amlr_2024_1624 => .teilII
  | .crd_2013_36 => .teilII
  | .mar_596_2014 => .teilII
  | .zivilluftfahrt_376_2014 => .teilII
  | .offshore_2013_30 => .teilII
  | .dma_2022_1925 => .teilIAusserhalbIB
  | .fgase_2024_573 => .teilIAusserhalbIB
  | .csddd_2024_1760 => .teilIAusserhalbIB
  | .dsgvo_2016_679 => .teilIAusserhalbIB
  | .eprivacy_2002_58 => .teilIAusserhalbIB
  | .verbraucherrechte_2011_83 => .teilIAusserhalbIB
  | .ugp_2005_29 => .teilIAusserhalbIB
  | .warenkauf_2019_771 => .teilIAusserhalbIB
  | .digitaleInhalte_2019_770 => .teilIAusserhalbIB
  | .verbraucherkredit_2008_48 => .teilIAusserhalbIB
  | .gpsr_2023_988_via_2001_95 => .teilIAusserhalbIB
  | .nis2_2022_2555_via_2016_1148 => .teilIAusserhalbIB
  | .ccd2_2023_2225_via_2008_48 => .teilIAusserhalbIB
  | .kiVO_2024_1689 => .erstreckungDurchAnwendungsbefehlAusserhalbAnhang
  | .zwangsarbeit_2024_3015 => .nichtImAnhang
  | .dora_2022_2554 => .nichtImAnhang

/-- Zeitbezogene Anhangsstellung unter Berücksichtigung des 7. Änderungsakts VO (EU) 2024/3015
    (Art. 36, Art. 39: Aufnahme in Anhang Teil I.C.1 Ziff. iv ab `14. 12. 2027`) und der
    dynamischen CCD2-Nachfolge ab `20. 11. 2026` (Art. 47 UAbs. 4 CCD2). -/
def anhangStellungAmDatum (a : ReferenzRechtsaktAnhang) (datum : DatumZahl) : AnhangStellung :=
  match a with
  | .zwangsarbeit_2024_3015 =>
    if datum ≥ stichtagZwangsarbeitsVO then .teilIAusserhalbIB else .nichtImAnhang
  | .ccd2_2023_2225_via_2008_48 =>
    if datum ≥ stichtagCCD2Nachfolge then .teilIAusserhalbIB else .nichtImAnhang
  | _ => anhangStellung a

/-- Zeigt an, ob der Rechtsakt erst über die dynamische Bezugnahme des ErwG 19 (und die
    Aufhebungs- und Umleitungsnorm des Nachfolgeakts) statt wörtlich im Anhang `02019L1937-20241230`
    erfasst wird.
    Beachte: RL (EU) 2019/771 (Warenkauf-RL) steht unmittelbar in Anhang Teil I.I Ziff. iii und
    liefert daher `false`; CCD2 (RL (EU) 2023/2225) löst RL 2008/48/EG ab `20. 11. 2026` über
    Art. 47 UAbs. 4 CCD2 dynamisch ab und liefert daher `true`. -/
def nurUeberDynamischeBezugnahmeErwG19 : ReferenzRechtsaktAnhang → Bool
  | .gpsr_2023_988_via_2001_95 => true
  | .nis2_2022_2555_via_2016_1148 => true
  | .ccd2_2023_2225_via_2008_48 => true
  | _ => false

/-- Löst die Anhangsstellung die 0-Arbeitnehmer-Schwelle des Art. 8 Abs. 4 aus (Teil I.B oder
    Teil II)?
    Hinweis: Reine Primärtext-Einordnung anhand der Anhangsstellung (Wortlaut des Art. 8 Abs. 4);
    die Auslegungsspannung zu ErwG 50 wird in `MeldekanaeleUndFristen.lean` über
    `LesartArt8Abs4Nullschwelle` gesondert abgebildet. -/
def unterliegtNullSchwelleArt8Abs4 (a : ReferenzRechtsaktAnhang) : Bool :=
  match anhangStellung a with
  | .teilIB | .teilII => true
  | .teilIAusserhalbIB | .erstreckungDurchAnwendungsbefehlAusserhalbAnhang | .nichtImAnhang => false

/-- Prüfung des sachlichen Anwendungsbereichs nach Art. 2 Abs. 1 und Abs. 2 (einschließlich
    unmittelbarer unionsrechtlicher Anwendungsbefehle außerhalb des Anhangs, z. B. Art. 87 KI-VO).
    * Unionsrechtliche Kernbereiche (Art. 2 Abs. 1 Buchst. a–c) sowie unmittelbare
      Anwendungsbefehle anderer Unionsrechtsakte (wie Art. 87 KI-VO) liefern unionsrechtlich `.ja`
      (beachte bei fehlender Anhangsänderung gleichwohl das Umsetzungs- und Transparenzrisiko im
      nationalen Recht).
    * Außerhalb des Art. 2 Abs. 1 und ohne unionsrechtlichen Anwendungsbefehl bleibt das Ergebnis
      ohne nationale Ausdehnungsentscheidung nach Art. 2 Abs. 2 ehrlich `.offen`. -/
def sachlichErfasstArt2 (bereich : SachbereichArt2)
    (nationaleAusdehnungArt2Abs2 : Option Bool := none) : Ergebnis :=
  match bereich with
  | .anhangRechtsakt _ => .ja
  | .finanzielleInteressenArt325 => .ja
  | .binnenmarktWettbewerbBeihilfenKSt => .ja
  | .erstreckungDurchAnwendungsbefehlAusserhalbAnhang => .ja
  | .nichtInArt2Abs1 => vonOption nationaleAusdehnungArt2Abs2

/-! ## Sektorspezifischer Vorrang und Ausschlüsse (Art. 3 Abs. 1–4) -/

/-- Sachverhaltsangaben zur Vorrang- und Ausschlussprüfung nach Art. 3 Abs. 1–3. -/
structure VorrangUndAusschlussLageArt3 where
  /-- Fällt die Meldung in einen sektorspezifischen Rechtsakt des Anhangs Teil II (Art. 3 Abs. 1)? -/
  sektoraktTeilII : Bool
  /-- Ist die konkrete Frage durch diesen Teil-II-Rechtsakt verbindlich geregelt (Art. 3 Abs. 1)? -/
  frageDurchSektoraktVerbindlichGeregelt : Option Bool
  /-- Betrifft die Meldung nationale Sicherheit / wesentliche Sicherheitsinteressen (Art. 3 Abs. 2 Satz 1)? -/
  nationaleSicherheit : Option Bool
  /-- Betrifft die Meldung Verteidigungs- oder Sicherheitsvergabe ohne Unionsrechtsbindung (Art. 3 Abs. 2 Satz 2)? -/
  verteidigungsvergabeOhneUnionsrecht : Option Bool
  /-- Betrifft die Meldung Verschlusssachen (Art. 3 Abs. 3 Buchst. a)? -/
  verschlusssachen : Option Bool
  /-- Betrifft die Meldung anwaltliche oder ärztliche Verschwiegenheitspflichten (Art. 3 Abs. 3 Buchst. b)? -/
  anwaltlicheOderAerztlicheVerschwiegenheit : Option Bool
  /-- Betrifft die Meldung das richterliche Beratungsgeheimnis (Art. 3 Abs. 3 Buchst. c)? -/
  richterlichesBeratungsgeheimnis : Option Bool
  /-- Betrifft die Meldung das Strafprozessrecht (Art. 3 Abs. 3 Buchst. d)? -/
  strafprozessrecht : Option Bool
deriving DecidableEq, Repr

/-- Standardlage ohne Vorrang- oder Ausschlussgründe nach Art. 3 Abs. 1–3. -/
def keineAusschluesseArt3 : VorrangUndAusschlussLageArt3 where
  sektoraktTeilII := false
  frageDurchSektoraktVerbindlichGeregelt := some false
  nationaleSicherheit := some false
  verteidigungsvergabeOhneUnionsrecht := some false
  verschlusssachen := some false
  anwaltlicheOderAerztlicheVerschwiegenheit := some false
  richterlichesBeratungsgeheimnis := some false
  strafprozessrecht := some false

/-- Hilfsfunktion für die Unberührtheitsklauseln in Art. 3 Abs. 2 Satz 1 (nationale Sicherheit)
    und Art. 3 Abs. 3 Buchst. a–d (Verschlusssachen, anwaltliche/ärztliche Verschwiegenheit,
    richterliches Beratungsgeheimnis, Strafprozessrecht):
    * `some false`: Das Sonderregime ist nicht berührt → die RL (EU) 2019/1937 gilt (`.ja`).
    * `some true` oder `none`: Es liegt kein Totalausschluss der Richtlinie vor, sondern ein
      Vorrang des Sonderrechts für die konkret betroffenen Informationen; der allgemeine
      Richtlinienschutz für nicht privilegierte Teile bleibt offen (`.offen`). -/
def unberuehrtheitArt3 : Option Bool → Ergebnis
  | some false => .ja
  | some true => .offen
  | none => .offen

/-- Prüft nach Art. 3 Abs. 1–3, ob die Bestimmungen der RL (EU) 2019/1937 zur Anwendung gelangen:
    * `.nein` ausschließlich bei verbindlicher Sektorregelung in einem Teil-II-Rechtsakt
      (Art. 3 Abs. 1 Satz 1) oder beim echten Ausschluss des **Art. 3 Abs. 2 Satz 2**
      (Verteidigungs- oder Sicherheitsvergaben ohne Unionsrechtsbindung).
    * `.offen` bei den **Unberührtheitsklauseln** des **Art. 3 Abs. 2 Satz 1** (nationale
      Sicherheit / wesentliche Sicherheitsinteressen) und **Art. 3 Abs. 3 Buchst. a–d**
      (Verschlusssachen, anwaltliche/ärztliche Verschwiegenheit, richterliches Beratungsgeheimnis,
      Strafprozessrecht), weil diese keinen Totalausschluss der Richtlinie anordnen, sondern den
      Vorrang der Sonderregeln für die jeweils betroffene Information wahren.
    * `.ja`, wenn weder ein Vorrang- oder Ausschlussgrund noch eine berührte Unberührtheitsklausel
      vorliegt. -/
def anwendbarNachArt3 (l : VorrangUndAusschlussLageArt3) : Ergebnis :=
  let sektorGiltNicht :=
    if l.sektoraktTeilII then ergebnisNicht (vonOption l.frageDurchSektoraktVerbindlichGeregelt)
    else .ja
  let keinAbs2Satz2Ausschluss := ergebnisNicht (vonOption l.verteidigungsvergabeOhneUnionsrecht)
  let unberuehrtAbs2Satz1 := unberuehrtheitArt3 l.nationaleSicherheit
  let unberuehrtAbs3 := ergebnisUnd
    (ergebnisUnd
      (unberuehrtheitArt3 l.verschlusssachen)
      (unberuehrtheitArt3 l.anwaltlicheOderAerztlicheVerschwiegenheit))
    (ergebnisUnd
      (unberuehrtheitArt3 l.richterlichesBeratungsgeheimnis)
      (unberuehrtheitArt3 l.strafprozessrecht))
  ergebnisUnd sektorGiltNicht
    (ergebnisUnd keinAbs2Satz2Ausschluss (ergebnisUnd unberuehrtAbs2Satz1 unberuehrtAbs3))

/-! ## Persönlicher Anwendungsbereich und Verstoßbegriff (Art. 4 & Art. 5) -/

/-- Personenkategorien nach Art. 4 Abs. 1–4 (einschließlich der Negativabgrenzung nach ErwG 36). -/
inductive PersonenKategorieArt4 where
  /-- Art. 4 Abs. 1 Buchst. a: Arbeitnehmer i. S. d. Art. 45 Abs. 1 AEUV einschl. Beamte. -/
  | arbeitnehmerArt45AEUV
  /-- Art. 4 Abs. 1 Buchst. b: Selbstständige i. S. d. Art. 49 AEUV. -/
  | selbststaendigerArt49AEUV
  /-- Art. 4 Abs. 1 Buchst. c Var. 1: Anteilseigner und Mitglieder von Verwaltungs-, Leitungs- oder Aufsichtsorganen. -/
  | anteilseignerOderLeitungsorgan
  /-- Art. 4 Abs. 1 Buchst. c Var. 2: Freiwillige sowie bezahlte oder unbezahlte Praktikanten. -/
  | freiwilligerOderPraktikant
  /-- Art. 4 Abs. 1 Buchst. d: Beschäftigte von Auftragnehmern, Unterauftragnehmern und Lieferanten. -/
  | auftragnehmerOderLieferantPersonal
  /-- Art. 4 Abs. 2: Ehemaliges Arbeitsverhältnis (inzwischen beendet). -/
  | ehemaligesArbeitsverhaeltnis
  /-- Art. 4 Abs. 3: Einstellungsverfahren oder sonstige vorvertragliche Verhandlungen (Bewerber). -/
  | bewerberVorvertraglich
  /-- Art. 4 Abs. 4 Buchst. a: Mittler (Art. 5 Nr. 8). -/
  | mittler
  /-- Art. 4 Abs. 4 Buchst. b: Verbundene Dritte (z. B. Kollegen oder Verwandte im beruflichen Kontext). -/
  | verbundenerDritter
  /-- Art. 4 Abs. 4 Buchst. c: Juristische Personen im Eigentum oder beruflichen Zusammenhang des Hinweisgebers. -/
  | verbundeneJuristischePerson
  /-- ErwG 36: Unbeteiligter Dritter oder gewöhnlicher Beschwerdeträger ohne beruflichen Kontext. -/
  | unbeteiligterDritter
deriving DecidableEq, Repr

namespace PersonenKategorieArt4

def alle : List PersonenKategorieArt4 :=
  [ arbeitnehmerArt45AEUV, selbststaendigerArt49AEUV, anteilseignerOderLeitungsorgan,
    freiwilligerOderPraktikant, auftragnehmerOderLieferantPersonal,
    ehemaligesArbeitsverhaeltnis, bewerberVorvertraglich,
    mittler, verbundenerDritter, verbundeneJuristischePerson, unbeteiligterDritter ]

theorem alle_laenge : alle.length = 11 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (p : PersonenKategorieArt4) : p ∈ alle := by
  cases p <;> decide

end PersonenKategorieArt4

/-- Ist die Person eine primäre Hinweisgeberkategorie nach Art. 4 Abs. 1–3? -/
def istPrimaererHinweisgeberArt4 : PersonenKategorieArt4 → Bool
  | .arbeitnehmerArt45AEUV => true
  | .selbststaendigerArt49AEUV => true
  | .anteilseignerOderLeitungsorgan => true
  | .freiwilligerOderPraktikant => true
  | .auftragnehmerOderLieferantPersonal => true
  | .ehemaligesArbeitsverhaeltnis => true
  | .bewerberVorvertraglich => true
  | .mittler | .verbundenerDritter | .verbundeneJuristischePerson | .unbeteiligterDritter => false

/-- Ist die Person eine mittelbar nach Kapitel VI geschützte Person im Sinne von Art. 4 Abs. 4? -/
def istMittelbarGeschuetztArt4Abs4 : PersonenKategorieArt4 → Bool
  | .mittler | .verbundenerDritter | .verbundeneJuristischePerson => true
  | _ => false

/-- Prüfung des persönlichen Anwendungsbereichs nach Art. 4 Abs. 1–4 unter Einbeziehung des
    beruflichen Kontexts (Art. 4 Abs. 1, Art. 5 Nr. 9). -/
def persoenlichErfasstArt4 (kat : PersonenKategorieArt4)
    (informationenImBeruflichenKontext : Option Bool) : Ergebnis :=
  match kat with
  | .unbeteiligterDritter => .nein
  | _ =>
    if istPrimaererHinweisgeberArt4 kat || istMittelbarGeschuetztArt4Abs4 kat then
      vonOption informationenImBeruflichenKontext
    else
      .nein

/-- Prüfung des Verstoßbegriffs nach Art. 5 Nr. 1 i. V. m. ErwG 42–43. -/
structure VerstossLageArt5 where
  /-- Handlung oder Unterlassung ist rechtswidrig im sachlichen Bereich des Art. 2 (Art. 5 Nr. 1 Ziff. i). -/
  rechtswidrigInArt2 : Option Bool
  /-- Handlung oder Unterlassung läuft Ziel oder Zweck der Vorschriften zuwider (Art. 5 Nr. 1 Ziff. ii, ErwG 42). -/
  zielOderZweckZuwider : Option Bool
  /-- Informationen bereits öffentlich in vollem Umfang verfügbar oder bloße unbegründete Gerüchte (ErwG 43)? -/
  bereitsVollOeffentlichOderBlossesGeruecht : Bool
deriving DecidableEq, Repr

/-- Vorliegen einer meldefähigen Information über einen Verstoß nach Art. 5 Nr. 1–2 i. V. m. ErwG 43. -/
def istMeldefaehigerVerstossArt5 (v : VerstossLageArt5) : Ergebnis :=
  if v.bereitsVollOeffentlichOderBlossesGeruecht then .nein
  else ergebnisOder (vonOption v.rechtswidrigInArt2) (vonOption v.zielOderZweckZuwider)

/-! ## Schutzvoraussetzungen und anonyme Meldungen (Art. 6 Abs. 1–4) -/

/-- Gewählter Melde- oder Offenlegungsweg nach Art. 6 Abs. 1 Buchst. b und Abs. 4. -/
inductive MeldeWegArt6 where
  /-- Interne Meldung gemäß Art. 7 (Kapitel II). -/
  | internArt7
  /-- Externe Meldung an eine zuständige nationale Behörde gemäß Art. 10 (Kapitel III). -/
  | externArt10
  /-- Meldung an zuständige Organe, Einrichtungen oder sonstige Stellen der Union (Art. 6 Abs. 4). -/
  | euOrganArt6Abs4
  /-- Offenlegung gegenüber der Öffentlichkeit gemäß Art. 15 (Kapitel IV). -/
  | offenlegungArt15
  /-- Keine Meldung und keine Offenlegung. -/
  | keineMeldung
deriving DecidableEq, Repr

/-- Sachverhaltslage für die Schutzvoraussetzungen des Art. 6 Abs. 1–4. -/
structure SchutzLageArt6 where
  /-- Art. 6 Abs. 1 Buchst. a Var. 1: Hinreichender Grund zur Annahme der Wahrheit im Meldezeitpunkt
      (gutgläubiger Irrtum genügt nach ErwG 32; wissentliche Falschmeldung → `some false`). -/
  hinreichenderGrundWahrheit : Option Bool
  /-- Art. 6 Abs. 1 Buchst. a Var. 2: Hinreichender Grund zur Annahme, dass der Anwendungsbereich
      der Richtlinie eröffnet war. -/
  hinreichenderGrundAnwendungsbereich : Option Bool
  /-- Art. 6 Abs. 1 Buchst. b / Abs. 4: Genutzter Meldeweg. -/
  meldeweg : MeldeWegArt6
  /-- Erfüllung der spezifischen Voraussetzungen des gewählten Weges (bei `offenlegungArt15` das
      Ergebnis der Prüfung nach Art. 15; bei intern/extern/EU-Organ regelmäßig `.ja`). -/
  wegVoraussetzungenErfuellt : Ergebnis
deriving DecidableEq, Repr

/-- Schutzanspruch nach Art. 6 Abs. 1 i. V. m. Art. 6 Abs. 4 (Gleichstellung von EU-Organ-Meldungen
    mit externen Meldungen). -/
def schutzAnspruchArt6Abs1 (s : SchutzLageArt6) : Ergebnis :=
  let wegOk :=
    match s.meldeweg with
    | .keineMeldung => .nein
    | .internArt7 | .externArt10 | .euOrganArt6Abs4 | .offenlegungArt15 =>
      s.wegVoraussetzungenErfuellt
  ergebnisUnd
    (ergebnisUnd (vonOption s.hinreichenderGrundWahrheit)
                 (vonOption s.hinreichenderGrundAnwendungsbereich))
    wegOk

/-- Art. 6 Abs. 2: Pflicht zur Entgegennahme und Weiterverfolgung anonymer Meldungen.
    Unbeschadet bestehender unionsrechtlicher Sonderpflichten (z. B. Sektorrecht) liegt die
    Entscheidung bei den Mitgliedstaaten (`none` → `.offen`). -/
def pflichtAnonymeMeldungBearbeitenArt6Abs2
    (unionsrechtlicheSonderpflicht : Bool)
    (nationaleAnnahmePflicht : Option Bool) : Ergebnis :=
  if unionsrechtlicheSonderpflicht then .ja
  else vonOption nationaleAnnahmePflicht

/-- Art. 6 Abs. 3: Anonymer Hinweisgeber, der später identifiziert wird und Repressalien erleidet,
    hat Anspruch auf Schutz nach Kapitel VI, sofern die Voraussetzungen des Art. 6 Abs. 1 erfüllt sind.
    Ohne spätere Identifizierung ist der Tatbestand des Art. 6 Abs. 3 selbst nicht erfüllt (`.nein`;
    das mitgliedstaatliche Ermessen zur Entgegennahme und Weiterverfolgung anonymer Meldungen wird
    davon getrennt über Art. 6 Abs. 2 in `pflichtAnonymeMeldungBearbeitenArt6Abs2` abgebildet). -/
def schutzAnonymerHinweisgeberArt6Abs3
    (s : SchutzLageArt6)
    (spaeterIdentifiziert : Bool)
    (repressalienErlitten : Option Bool) : Ergebnis :=
  if !spaeterIdentifiziert then .nein
  else ergebnisUnd (schutzAnspruchArt6Abs1 s) (vonOption repressalienErlitten)

/-! ## Sätze, Beispiele und Abgrenzungen -/

/-- Primärtext-Tabelle der konsolidierten Änderungsakte (`02019L1937-20241230`), des künftigen
    7. Änderungsakts VO (EU) 2024/3015 (ab `14. 12. 2027`), der dynamischen Nachfolgeakte
    (GPSR, NIS-2, CCD2 ab `20. 11. 2026`), des unmittelbar gelisteten Warenkaufrechts
    (RL (EU) 2019/771 in Teil I.I Ziff. iii), der Erstreckung durch Art. 87 KI-VO außerhalb des
    Anhangs sowie des fehlenden DORA-Anhangseintrags.
    Hinweis: Dieser Satz dokumentiert und verifiziert unmittelbar die im Primärtext vorgefundene
    Zuordnungstabelle (quellentextbelegte Abbildung, keine eigenständige dynamische Ableitung über
    den Normtext hinaus). -/
theorem konsolidierte_aenderungsakte_und_dora :
    anhangStellung .ecsp_2020_1503 = .teilIB ∧
    anhangStellung .dma_2022_1925 = .teilIAusserhalbIB ∧
    anhangStellung .micar_2023_1114 = .teilIB ∧
    anhangStellung .fgase_2024_573 = .teilIAusserhalbIB ∧
    anhangStellung .amlr_2024_1624 = .teilII ∧
    anhangStellung .csddd_2024_1760 = .teilIAusserhalbIB ∧
    anhangStellung .kiVO_2024_1689 = .erstreckungDurchAnwendungsbefehlAusserhalbAnhang ∧
    anhangStellung .dora_2022_2554 = .nichtImAnhang ∧
    anhangStellungAmDatum .zwangsarbeit_2024_3015 20271213 = .nichtImAnhang ∧
    anhangStellungAmDatum .zwangsarbeit_2024_3015 20271214 = .teilIAusserhalbIB ∧
    anhangStellungAmDatum .ccd2_2023_2225_via_2008_48 20261119 = .nichtImAnhang ∧
    anhangStellungAmDatum .ccd2_2023_2225_via_2008_48 20261120 = .teilIAusserhalbIB ∧
    nurUeberDynamischeBezugnahmeErwG19 .warenkauf_2019_771 = false ∧
    nurUeberDynamischeBezugnahmeErwG19 .ccd2_2023_2225_via_2008_48 = true := by
  decide

/-- Art. 8 Abs. 4 (Primärtext-Zuordnungstabelle nach dem Wortlaut): Finanzdienstleistungs- und
    Geldwäscherechtsakte in Anhang Teil I.B und Teil II lösen die 0-Schwelle aus, während DSGVO,
    DMA, GPSR, NIS-2, CCD2, KI-VO und Verbraucherrechte nicht unter Teil I.B / II fallen.
    Hinweis: Dieser Satz verifiziert unmittelbar die im Primärtext vorgefundene Anhangstabelle
    (quellentextbelegte Einordnung); die strukturelle Divergenz zwischen Art. 8 Abs. 4 (Wortlaut)
    und ErwG 50 wird gesondert in `MeldekanaeleUndFristen.lean` bewiesen. -/
theorem nullschwelle_teilIB_und_teilII_vs_sonstige :
    unterliegtNullSchwelleArt8Abs4 .psd2_2015_2366 = true ∧
    unterliegtNullSchwelleArt8Abs4 .ecsp_2020_1503 = true ∧
    unterliegtNullSchwelleArt8Abs4 .micar_2023_1114 = true ∧
    unterliegtNullSchwelleArt8Abs4 .amlr_2024_1624 = true ∧
    unterliegtNullSchwelleArt8Abs4 .mar_596_2014 = true ∧
    unterliegtNullSchwelleArt8Abs4 .dsgvo_2016_679 = false ∧
    unterliegtNullSchwelleArt8Abs4 .dma_2022_1925 = false ∧
    unterliegtNullSchwelleArt8Abs4 .gpsr_2023_988_via_2001_95 = false ∧
    unterliegtNullSchwelleArt8Abs4 .nis2_2022_2555_via_2016_1148 = false ∧
    unterliegtNullSchwelleArt8Abs4 .ccd2_2023_2225_via_2008_48 = false ∧
    unterliegtNullSchwelleArt8Abs4 .kiVO_2024_1689 = false := by
  decide

/-- Art. 2 Abs. 1 vs. Abs. 2 und Erstreckung außerhalb des Anhangs (Art. 87 KI-VO):
    Unionsrechtliche Kernbereiche sowie unmittelbare Anwendungsbefehle außerhalb des Anhangs
    liefern unionsrechtlich `.ja`; außerhalb des Art. 2 Abs. 1 bleibt das Ergebnis ohne nationale
    Ausdehnungsnorm ehrlich `.offen`. -/
theorem art2_sachlicher_bereich_und_oeffnungsklausel :
    sachlichErfasstArt2 (.anhangRechtsakt .datenschutzUndNetzsicherheit) = .ja ∧
    sachlichErfasstArt2 .finanzielleInteressenArt325 = .ja ∧
    sachlichErfasstArt2 .binnenmarktWettbewerbBeihilfenKSt = .ja ∧
    sachlichErfasstArt2 .erstreckungDurchAnwendungsbefehlAusserhalbAnhang = .ja ∧
    sachlichErfasstArt2 .nichtInArt2Abs1 none = .offen ∧
    sachlichErfasstArt2 .nichtInArt2Abs1 (some true) = .ja ∧
    sachlichErfasstArt2 .nichtInArt2Abs1 (some false) = .nein := by
  decide

/-- Art. 3 Abs. 1: Bei sektorspezifischen Rechtsakten aus Anhang Teil II verdrängt eine verbindliche
    Sektorregelung die RL (EU) 2019/1937 (`.nein`); ist die konkrete Frage im Sektorakt nicht
    verbindlich geregelt, greift die RL (EU) 2019/1937 subsidiär (`.ja`). -/
theorem art3_abs1_sektorvorrang_und_auffang :
    anwendbarNachArt3 { keineAusschluesseArt3 with
      sektoraktTeilII := true, frageDurchSektoraktVerbindlichGeregelt := some true } = .nein ∧
    anwendbarNachArt3 { keineAusschluesseArt3 with
      sektoraktTeilII := true, frageDurchSektoraktVerbindlichGeregelt := some false } = .ja ∧
    anwendbarNachArt3 { keineAusschluesseArt3 with
      sektoraktTeilII := true, frageDurchSektoraktVerbindlichGeregelt := none } = .offen := by
  decide

/-- Art. 3 Abs. 2 und Abs. 3: Ausschluss vs. Unberührtheitsklauseln.
    * Nur **Art. 3 Abs. 2 Satz 2** (Verteidigungs- oder Sicherheitsvergaben ohne Unionsrechtsbindung)
      ist ein echter Anwendungsausschluss (`.nein`).
    * **Art. 3 Abs. 2 Satz 1** (nationale Sicherheit) sowie **Art. 3 Abs. 3 Buchst. a–d**
      (Verschlusssachen, anwaltliche/ärztliche Verschwiegenheit, richterliches Beratungsgeheimnis,
      Strafprozessrecht) sind Unberührtheitsklauseln („berührt nicht …“): Sie wahren den Vorrang
      der Sonderregeln für die konkret betroffene Information, ohne die Richtlinie insgesamt
      auszuschließen (`.offen`). -/
theorem art3_abs2_ausschluss_und_abs3_unberuehrtheit :
    anwendbarNachArt3 { keineAusschluesseArt3 with verteidigungsvergabeOhneUnionsrecht := some true } = .nein ∧
    anwendbarNachArt3 { keineAusschluesseArt3 with nationaleSicherheit := some true } = .offen ∧
    anwendbarNachArt3 { keineAusschluesseArt3 with verschlusssachen := some true } = .offen ∧
    anwendbarNachArt3 { keineAusschluesseArt3 with anwaltlicheOderAerztlicheVerschwiegenheit := some true } = .offen ∧
    anwendbarNachArt3 { keineAusschluesseArt3 with richterlichesBeratungsgeheimnis := some true } = .offen ∧
    anwendbarNachArt3 { keineAusschluesseArt3 with strafprozessrecht := some true } = .offen ∧
    anwendbarNachArt3 keineAusschluesseArt3 = .ja := by
  decide

/-- Art. 4 Abs. 1–4: Arbeitnehmer, Selbstständige, Praktikanten, Bewerber, ehemalige Beschäftigte
    und Mittler/verbundene Dritte sind im beruflichen Kontext geschützt; unbeteiligte Dritte
    (ErwG 36) nicht; bei ungeklärtem Berufskontext ehrlich `.offen`. -/
theorem art4_persoenlicher_bereich_beispiele :
    persoenlichErfasstArt4 .arbeitnehmerArt45AEUV (some true) = .ja ∧
    persoenlichErfasstArt4 .selbststaendigerArt49AEUV (some true) = .ja ∧
    persoenlichErfasstArt4 .freiwilligerOderPraktikant (some true) = .ja ∧
    persoenlichErfasstArt4 .bewerberVorvertraglich (some true) = .ja ∧
    persoenlichErfasstArt4 .ehemaligesArbeitsverhaeltnis (some true) = .ja ∧
    persoenlichErfasstArt4 .mittler (some true) = .ja ∧
    persoenlichErfasstArt4 .verbundenerDritter (some true) = .ja ∧
    persoenlichErfasstArt4 .arbeitnehmerArt45AEUV none = .offen ∧
    persoenlichErfasstArt4 .unbeteiligterDritter (some true) = .nein := by
  decide

/-- Art. 5 Nr. 1 i. V. m. ErwG 42–43: Auch formal legale Ziel- und Zweckumgehungen sind meldefähige
    Verstöße, nicht aber bloße Gerüchte oder bereits voll öffentlich bekannte Informationen. -/
theorem art5_verstossbegriff_beispiele :
    istMeldefaehigerVerstossArt5 ⟨some false, some true, false⟩ = .ja ∧
    istMeldefaehigerVerstossArt5 ⟨some true, some false, false⟩ = .ja ∧
    istMeldefaehigerVerstossArt5 ⟨some true, some true, true⟩ = .nein ∧
    istMeldefaehigerVerstossArt5 ⟨none, some false, false⟩ = .offen := by
  decide

/-- Art. 6 Abs. 1 und Abs. 4: Meldungen an EU-Organe (z. B. OLAF, EUStA) sind externen Meldungen
    vollständig gleichgestellt; wissentliche Falschmeldungen (`some false`) sind ausgeschlossen. -/
theorem art6_abs1_und_abs4_schutz_und_eu_organ :
    schutzAnspruchArt6Abs1 ⟨some true, some true, .externArt10, .ja⟩ = .ja ∧
    schutzAnspruchArt6Abs1 ⟨some true, some true, .euOrganArt6Abs4, .ja⟩ = .ja ∧
    schutzAnspruchArt6Abs1 ⟨some false, some true, .externArt10, .ja⟩ = .nein ∧
    schutzAnspruchArt6Abs1 ⟨none, some true, .externArt10, .ja⟩ = .offen ∧
    schutzAnspruchArt6Abs1 ⟨some true, some true, .keineMeldung, .ja⟩ = .nein := by
  decide

/-- Art. 6 Abs. 2 und Abs. 3: Ohne unionsrechtliche Sonderpflicht und ohne nationale Regelung ist
    die Annahmepflicht für anonyme Meldungen `.offen`; wird ein anonymer Hinweisgeber später
    identifiziert und erleidet Repressalien, greift der Schutz nach Kapitel VI zwingend (`.ja`),
    während ohne spätere Identifizierung der Tatbestand des Art. 6 Abs. 3 nicht erfüllt ist (`.nein`). -/
theorem art6_abs2_abs3_anonyme_meldungen :
    pflichtAnonymeMeldungBearbeitenArt6Abs2 false none = .offen ∧
    pflichtAnonymeMeldungBearbeitenArt6Abs2 false (some false) = .nein ∧
    pflichtAnonymeMeldungBearbeitenArt6Abs2 true none = .ja ∧
    schutzAnonymerHinweisgeberArt6Abs3 ⟨some true, some true, .externArt10, .ja⟩ true (some true) = .ja ∧
    schutzAnonymerHinweisgeberArt6Abs3 ⟨some false, some true, .externArt10, .ja⟩ true (some true) = .nein ∧
    schutzAnonymerHinweisgeberArt6Abs3 ⟨some true, some true, .externArt10, .ja⟩ false (some true) = .nein := by
  decide

/-- Unabhängigkeit des anonymen Identifizierungsschutzes (Art. 6 Abs. 3) von der nationalen
    Entscheidung über die Bearbeitungspflicht nach Art. 6 Abs. 2: Selbst wenn ein Mitgliedstaat
    keine Pflicht zur Bearbeitung anonymer Meldungen vorsieht, bleibt der Schutz nach späterer
    Identifizierung erhalten, sofern Art. 6 Abs. 1 erfüllt ist. -/
theorem art6_abs3_greift_trotz_verneinter_art6_abs2_pflicht
    (s : SchutzLageArt6) (h1 : schutzAnspruchArt6Abs1 s = .ja) :
    pflichtAnonymeMeldungBearbeitenArt6Abs2 false (some false) = .nein ∧
    schutzAnonymerHinweisgeberArt6Abs3 s true (some true) = .ja := by
  refine ⟨rfl, ?_⟩
  simp [schutzAnonymerHinweisgeberArt6Abs3, h1, ergebnisUnd, vonOption]

end EuLawLean.Hinweisgeber
