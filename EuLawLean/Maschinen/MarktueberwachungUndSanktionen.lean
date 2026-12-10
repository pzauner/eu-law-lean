import EuLawLean.Maschinen.GeltungUndHochrisiko
import EuLawLean.Maschinen.AkteureUndKonformitaet
import EuLawLean.GPSR.GeltungUndSicherheit
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# Maschinenverordnung (VO (EU) 2023/1230): Marktüberwachung, Schutzklauselverfahren, formale Nichtkonformität, Sanktionen und Cross-Act-Koordinierung (Art. 43–46, 48–50 VO (EU) 2023/1230)

Rechtsakt: Verordnung (EU) 2023/1230 über Maschinen (Maschinenverordnung), konsolidierte Fassung
vom 27. 7. 2026 (`02023R1230-20260727`, inkl. VO (EU) 2024/2748 IMERA-Notfallverfahren Kapitel IVa,
VO (EU) 2026/1744 Digital-Omnibus zur KI — die DE-Berichtigung `32026R1744R(01)` ABl. L, 2026/90810
betrifft nur AI Act Art. 6 Abs. 1b und ist im AI-Act-Extrakt bereits enthalten — sowie Berichtigungen
`32023R1230R(01)` ABl. L 169/35 vom 4. 7. 2023 und `32023R1230R(03)` ABl. L, 2025/90297 vom
1. 4. 2025; die noch nicht konsolidierte Berichtigung `32023R1230R(05)` ABl. L, 2026/90989 vom
18. 11. 2026 zu Anhang V Teil A Nr. 1 / Teil B Nr. 1 hat keine Modellwirkung; Erwägungsgründe
ausschließlich aus der Amtsblatt-Erstfassung `32023R1230`). Ergänzend werden für die
Cross-Act-Brücken wörtlich zitiert:
* GPSR (`02023R0988-20260529`) über `EuLawLean.GPSR`,
* Verbandsklagen-RL (`02020L1828-20260802`, Anhang I Nr. `(8)` GPSR) über `EuLawLean.Verbandsklagen`.

Modelliert:
* **Art. 43–44 (Marktüberwachung auf nationaler Ebene & Unionsschutzklauselverfahren):**
  - Beurteilung risikobehafteter Produkte (Schutzgüter: Gesundheit und Sicherheit von Personen,
    gegebenenfalls Haustiere und Sachen sowie, soweit anwendbar, Umwelt), Aufforderung zu
    Korrekturmaßnahmen nach Art. 16 Abs. 3 VO (EU) 2019/1020 und Unterrichtung der notifizierten
    Stelle (Art. 43 Abs. 1) sowie Erledigung bei fristgerechter, wirksamer Korrektur (`.erledigt`);
  - Grenzüberschreitende Mitteilungspflicht (Art. 43 Abs. 2), zwingende Rücknahme, Rückruf,
    Untersagung oder Einschränkung bei Untätigkeit oder fortbestehendem Risiko (Art. 43 Abs. 4)
    samt Ursachenangabe nach Art. 43 Abs. 5 Buchst. a–c (Anhang-III-Mangel, Normenmangel,
    Spezifikationsmangel);
  - **3-Monats-Einwandsfrist** nach Art. 43 Abs. 7 (beidseitige Grenze `2` vs. `3` verstrichene
    volle Monate): Erhebt weder ein Mitgliedstaat noch die Kommission innerhalb von drei Monaten
    einen Einwand, gilt die vorläufige nationale Maßnahme als gerechtfertigt;
  - Unionsschutzklauselverfahren nach Art. 44 Abs. 1–3 bei Einwänden oder Unionsrechtsbedenken
    der Kommission (Durchführungsbeschluss: gerechtfertigt → unionsweite Beschränkungen aller
    Mitgliedstaaten; ungerechtfertigt → Aufhebungspflicht; bei Normen- oder Spezifikationsmängeln
    Einleitung Art. 11 VO (EU) Nr. 1025/2012 bzw. Art. 20 Abs. 8).
* **Art. 45 (Konforme Produkte, die dennoch ein Risiko darstellen) & Sprachfassungsfehler DE in
  Art. 45 Abs. 4 UAbs. 4:**
  - Eingriffsbefugnis trotz Einhaltung von Anhang III (Art. 45 Abs. 1–3), unionsweite
    Korrekturpflicht des Wirtschaftsakteurs (Abs. 2), Kommissionsprüfung im Prüfverfahren nach
    Art. 48 Abs. 3 (Abs. 4 UAbs. 3) sowie Dringlichkeitsverfahren in äußerster Dringlichkeit
    (Abs. 4 UAbs. 4);
  - **Deutschsprachiger Fehlverweis (`S`/`V`) in Art. 45 Abs. 4 UAbs. 4**: Die deutsche Fassung
    verweist auf „Artikel 48 Absatz 5“ (bloße Sachverständigenkonsultation — Verfahrensverweis ins
    Leere, kein Verweis auf Art. 8 VO (EU) Nr. 182/2011; die sachliche Befugnis steht in Art. 45
    Abs. 4 UAbs. 4 selbst), während EN („Article 48(4)“) und FR („l’article 48, paragraphe 4“) —
    wie auch Art. 25c Abs. 3 DE — korrekt auf **Art. 48 Abs. 4** (Art. 8 i. V. m. Art. 5
    VO (EU) Nr. 182/2011) verweisen. Modelliert über `LesartArt45Dringlichkeit`.
* **Art. 46 (Formale Nichtkonformität):**
  - Alle sieben Fallgruppen für Maschinen und dazugehörige Produkte (Abs. 1 Buchst. a–g) und alle
    vier Fallgruppen für unvollständige Maschinen (Abs. 2 Buchst. a–d), einschließlich der
    redaktionellen Verweisasymmetrie zwischen Abs. 1 Buchst. f (`Art. 10 Abs. 6` Kontaktdaten) und
    Abs. 2 Buchst. c (`Art. 11 Abs. 5` Identifikationsangaben statt `Art. 11 Abs. 6` Kontaktdaten,
    rechtlich aufgefangen durch Auffangtatbestand Abs. 2 Buchst. d);
  - Eskalationspflicht zu Beschränkung, Untersagung, Rückruf oder Rücknahme bei Fortbestehen
    (Art. 46 Abs. 3).
* **Art. 49–50 (Vertraulichkeit & Sanktionen):**
  - Vertraulichkeitsschutz (Art. 49 Abs. 1 Buchst. a–b) mit Gemeinwohlvorbehalt und gesetzlichem
    Durchbruch für Behördenaustausch, Warnungen und strafrechtliche Informationspflichten (Abs. 3);
  - Saubere Trennung von materieller Sanktionskonformität (Art. 50 Abs. 1: wirksam,
    verhältnismäßig, abschreckend; **fakultative** strafrechtliche Sanktionen bei schweren
    Verstößen — kein EU-weit harmonisierter Bußgeldrahmen wie in AI Act, CRA oder DORA; konkrete
    nationale Sanktionshöhe daher ehrlich `.offen`!) und Mitteilungspflicht bis **`20. Oktober
    2026`** (Art. 50 Abs. 2, unter ausdrücklicher Berücksichtigung von `LesartArt54Auslassungen`
    und Prüfdatum, da Art. 50 Abs. 2 in Art. 54 Abs. 3 Buchst. b fehlt; eine verspätete Mitteilung
    macht das materielle Sanktionsregime nach Abs. 1 nicht unionsrechtswidrig).
* **Cross-Act-Koordinierung (`GPSR` & `Verbandsklagen-RL`):**
  - **Maschinen-VO ↔ GPSR (`EuLawLean.GPSR.kapitelAnwendbarArt2`):** Für Verbraucher-Maschinen
    (z. B. E-Bike ohne Typgenehmigung, 3D-Drucker, elektrisch betriebenes Möbel, Heimwerker-Säge)
    gilt die Maschinen-VO als Harmonisierungsrechtsvorschrift i. S. v. Art. 3 Nr. 27 GPSR
    (Anhang I VO (EU) 2019/1020 i. V. m. Art. 51 Abs. 2 Maschinen-VO): GPSR Kapitel IIa, III
    Abschnitt 1, V, VII, IX, X sind ausgeschlossen, während GPSR Kapitel III Abschnitt 2
    (Fernabsatzangaben/Unfallmeldung), IV (Online-Marktplätze Art. 22), VI (Safety Gate) und
    VIII (Verbraucher-Rückrufabhilfen Art. 37) als Sicherheitsnetz eingreifen, und bei rein
    gewerblichen Industriemaschinen die GPSR vollständig ausscheidet;
  - **Maschinen-VO ↔ Verbandsklagen-RL (`EuLawLean.Verbandsklagen.vonAnhangIErfasst`):**
    Dass weder die Maschinenverordnung (EU) 2023/1230 noch ihre Vorgängerin RL 2006/42/EG in
    Anhang I der Verbandsklagen-RL (EU) 2020/1828 (`02020L1828-20260802`) aufgeführt ist, ist
    anhand des amtlichen Extrakts `sources/extracts/02020L1828-20260802.txt` textbelegt und im
    Modell als Annahme hinterlegt (nicht direkt aus `EuLawLean.Verbandsklagen` abgeleitet, `B2`);
    EU-Verbandsklagen bei Verbraucher-Maschinen setzen daher (mangels nationaler Ausdehnung nach
    ErwG 18 Verbandsklagen-RL) einen parallelen Verstoß gegen einen Anhang-I-Rechtsakt voraus
    (insb. GPSR Nr. `(8)`, ProdHaftRL Nr. `(1)`, AI Act zweite Nr. `(68)` oder CRA Nr. `(72)`).

Lesarten:
* `LesartArt45Dringlichkeit`: Zum deutschsprachigen Fehlverweis in Art. 45 Abs. 4 UAbs. 4
  („Artikel 48 Absatz 5“ statt „Artikel 48 Absatz 4“ in EN/FR): `.deWortlautArt48Abs5` bildet den
  unberichtigten deutschen Wortlaut ab (Verfahrensverweis ins Leere, kein Verweis auf Art. 8
  VO (EU) Nr. 182/2011; die sachliche Befugnis steht in Art. 45 Abs. 4 UAbs. 4 selbst),
  `.enFrSystematischArt48Abs4` legt nach einheitlicher Unionsauslegung (EN/FR, ErwG 77, Art. 25c
  Abs. 3) Art. 48 Abs. 4 (Art. 8 i. V. m. Art. 5 VO (EU) Nr. 182/2011) zugrunde.

Nicht modelliert:
* Allgemeine Marktüberwachungsbefugnisse der VO (EU) 2019/1020 außerhalb des Verweises in Art. 43
  Abs. 1 UAbs. 2 sowie bilaterale Drittlands-Vertraulichkeitsabkommen nach Art. 49 Abs. 4.
* Materielle Bemessung nationaler Bußgelder, Straftatbestände und der „vertretbaren Frist“ bzw.
  „geeigneten Maßnahmen“: sie werden ehrlich als `Option Bool` übergeben bzw. als `.offen`
  ausgewiesen.
-/

namespace EuLawLean.Maschinen

open EuLawLean

/-! ## Wörtliche Zitate (`02023R1230-20260727`, `32023R1230`, `02020L1828-20260802`) -/

def art43_1 : Zitat := zitat "02023R1230-20260727" "Art. 43 Abs. 1"
  "Haben die Marktüberwachungsbehörden eines Mitgliedstaats hinreichenden Grund zu der Annahme, \
  dass ein in den Anwendungsbereich dieser Verordnung fallendes Produkt ein Risiko für die \
  Gesundheit oder Sicherheit von Personen und gegebenenfalls von Haustieren oder Sachen sowie, \
  soweit anwendbar, für die Umwelt darstellt, so beurteilen sie, ob das betreffende Produkt alle in \
  dieser Verordnung festgelegten einschlägigen Anforderungen erfüllt."

def art43_4_und_7 : Zitat := zitat "02023R1230-20260727" "Art. 43 Abs. 4"
  "Ergreift der betreffende Wirtschaftsakteur innerhalb der festgelegten Frist nicht die in Absatz 1 \
  Unterabsatz 2 genannten Korrekturmaßnahmen oder besteht die in Absatz 1 Unterabsatz 2 genannte \
  Nichtkonformität oder das in Absatz 1 Unterabsatz 1 genannte Risiko fort, so stellen die \
  Marktüberwachungsbehörden sicher, dass das betreffende Produkt zurückgenommen oder zurückgerufen \
  wird oder dass seine Bereitstellung auf dem Markt untersagt oder eingeschränkt wird."

def art43_7_dreiMonate : Zitat := zitat "02023R1230-20260727" "Art. 43 Abs. 7"
  "Erhebt weder ein Mitgliedstaat noch die Kommission innerhalb von drei Monaten nach Erhalt der in \
  Absatz 4 genannten Informationen einen Einwand gegen eine vorläufige Maßnahme eines \
  Mitgliedstaats, so gilt diese Maßnahme als gerechtfertigt."

def art44_1_2 : Zitat := zitat "02023R1230-20260727" "Art. 44 Abs. 1–2"
  "Wird die nationale Maßnahme für gerechtfertigt erachtet, stellen alle Mitgliedstaaten sicher, \
  dass hinsichtlich des in den Anwendungsbereich dieser Verordnung fallenden nichtkonformen \
  Produkts geeignete beschränkende Maßnahmen, wie eine Rücknahme vom Markt, ergriffen werden, und \
  unterrichten die Kommission darüber. Wird die nationale Maßnahme als nicht gerechtfertigt \
  erachtet, so muss der betreffende Mitgliedstaat sie aufheben."

def art45_1 : Zitat := zitat "02023R1230-20260727" "Art. 45 Abs. 1"
  "Stellt ein Mitgliedstaat nach einer Beurteilung gemäß Artikel 43 Absatz 1 fest, dass ein in den \
  Anwendungsbereich dieser Verordnung fallendes Produkt zwar die grundlegenden Sicherheits- und \
  Gesundheitsschutzanforderungen gemäß Anhang III erfüllt, aber ein Risiko für die Sicherheit und \
  Gesundheit von Personen und gegebenenfalls von Haustieren oder Sachen sowie, soweit anwendbar, \
  für die Umwelt darstellt, so fordert er den betreffenden Wirtschaftsakteur auf, alle geeigneten \
  Maßnahmen zu ergreifen, um sicherzustellen, dass das betreffende Produkt dieses Risiko beim \
  Inverkehrbringen nicht mehr aufweist, das Produkt vom Markt zu nehmen oder es innerhalb einer der \
  Art des Risikos angemessenen Frist zurückzurufen."

/-- **Deutschsprachige Sprachabweichung / Fehlverweis (`S`/`V`)**: Verweist in DE auf „Artikel 48
    Absatz 5“ (Sachverständigenkonsultation — Verfahrensverweis ins Leere, kein Verweis auf Art. 8
    VO (EU) Nr. 182/2011; die sachliche Befugnis steht in Art. 45 Abs. 4 UAbs. 4 selbst), während
    EN („Article 48(4)“) und FR („l’article 48, paragraphe 4“) auf Art. 48 Abs. 4 verweisen! -/
def art45_4_uabs4_fehlverweisDE : Zitat := zitat "02023R1230-20260727" "Art. 45 Abs. 4 UAbs. 4"
  "In hinreichend begründeten Fällen äußerster Dringlichkeit im Zusammenhang mit dem Schutz der \
  Sicherheit und Gesundheit von Personen erlässt die Kommission gemäß dem in Artikel 48 Absatz 5 \
  genannten Verfahren einen sofort geltenden Durchführungsrechtsakt."

def art46_1_f_und_2_c : Zitat := zitat "02023R1230-20260727" "Art. 46 Abs. 1–2"
  "f) die in Artikel 10 Absatz 6 bzw. Artikel 13 Absatz 3 genannten Angaben fehlen, sind falsch oder \
  unvollständig; g) eine andere Verwaltungsanforderung nach Artikel 10 oder Artikel 13 ist nicht \
  erfüllt."

def art46_2_c_asymmetrie : Zitat := zitat "02023R1230-20260727" "Art. 46 Abs. 2"
  "c) die in Artikel 11 Absatz 5 bzw. Artikel 14 Absatz 3 genannten Angaben fehlen, sind falsch oder \
  unvollständig; d) eine andere Verwaltungsanforderung nach Artikel 11 oder Artikel 14 ist nicht \
  erfüllt."

def art46_3 : Zitat := zitat "02023R1230-20260727" "Art. 46 Abs. 3"
  "Besteht die Nichtkonformität gemäß Absatz 1 und Absatz 2 weiter, trifft der betroffene \
  Mitgliedstaat alle geeigneten Maßnahmen, um die Bereitstellung des betreffenden in den \
  Anwendungsbereich dieser Verordnung fallenden Produkts auf dem Markt zu beschränken oder zu \
  untersagen oder um dafür zu sorgen, dass es zurückgerufen oder vom Markt genommen wird."

def art48_4_und_5 : Zitat := zitat "02023R1230-20260727" "Art. 48 Abs. 4–5"
  "(4) Wird auf diesen Absatz Bezug genommen, so gilt Artikel 8 der Verordnung (EU) Nr. 182/2011 in \
  Verbindung mit deren Artikel 5. (5) Der Ausschuss wird von der Kommission zu allen Angelegenheiten \
  konsultiert, für die die Konsultation von Experten des jeweiligen Sektors gemäß der Verordnung \
  (EU) Nr. 1025/2012 oder einem anderen Rechtsakt der Union vorgeschrieben ist."

def art49_1_und_3 : Zitat := zitat "02023R1230-20260727" "Art. 49 Abs. 1"
  "Alle Beteiligten wahren die Vertraulichkeit der folgenden Informationen und Daten, die sie bei \
  der Wahrnehmung ihrer Tätigkeiten im Einklang mit dieser Verordnung erhalten: a) personenbezogene \
  Daten; b) Betriebs- und Geschäftsgeheimnisse einer natürlichen oder juristischen Person, \
  einschließlich der Rechte des geistigen Eigentums, sofern die Offenlegung nicht im öffentlichen \
  Interesse liegt."

def art50_sanktionen : Zitat := zitat "02023R1230-20260727" "Art. 50 Abs. 1–2"
  "(1) Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen der \
  Wirtschaftsakteure gegen diese Verordnung zu verhängen sind, und treffen alle für die Anwendung \
  der Vorschriften erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein und können bei schweren Verstößen strafrechtliche \
  Sanktionen vorsehen. (2) Die Mitgliedstaaten teilen der Kommission diese Vorschriften und \
  Maßnahmen bis zum 20. Oktober 2026 mit und melden ihr unverzüglich alle späteren diesbezüglichen \
  Änderungen."

def erwg77_dringlichkeit : Zitat := zitat "32023R1230" "ErwG 77"
  "Die Kommission sollte in hinreichend begründeten Fällen äußerster Dringlichkeit im Zusammenhang \
  mit dem Schutz der Gesundheit oder der Sicherheit von Personen sofort geltende \
  Durchführungsrechtsakte erlassen, mit denen ermittelt wird, ob eine nationale Maßnahme, die in \
  Bezug auf konforme, ein Risiko darstellende Produkte, die in den Anwendungsbereich dieser \
  Verordnung fallen, getroffen wurde, gerechtfertigt ist oder nicht."

def verbandsklagen_anhangI_nr8_gpsr : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (8)"
  "(8) Verordnung (EU) 2023/988 des Europäischen Parlaments und des Rates vom 10. Mai 2023 über die \
  allgemeine Produktsicherheit"

/-! ## 1. Marktüberwachung und Unionsschutzklauselverfahren (Art. 43–46) -/

/-- Schutzgüter der Marktüberwachung nach Art. 43 Abs. 1 und Art. 45 Abs. 1. -/
inductive SchutzgutMaschinen where
  | gesundheitUndSicherheitPersonen
  | haustiereOderNutztiere
  | sachen
  | umweltSoweitAnwendbar
deriving DecidableEq, Repr

/-- Ursache der Nichtkonformität nach Art. 43 Abs. 5 Buchst. a–c. -/
inductive NichtkonformitaetsUrsacheArt43Abs5 where
  /-- Buchst. a: Nichterfüllung der grundlegenden Anforderungen nach Anhang III. -/
  | nichterfuellungAnhangIII
  /-- Buchst. b: Mängel der harmonisierten Normen (Art. 20 Abs. 1) → Art. 11 VO 1025/2012. -/
  | mangelHarmonisierteNorm
  /-- Buchst. c: Mängel der gemeinsamen Spezifikationen (Art. 20 Abs. 6) → Art. 20 Abs. 8. -/
  | mangelGemeinsameSpezifikation
deriving DecidableEq, Repr

/-- Art. 43 Abs. 7: Einwandsfrist in Monaten gegen eine vorläufige nationale Maßnahme (`3` Monate). -/
def einwandsfristArt43Abs7Monate : Nat := 3

/-- Verfahrensstand im Marktüberwachungs- und Unionsschutzklauselverfahren (Art. 43–44). -/
inductive SchutzmassnahmeStatusArt43_44 where
  /-- Kein Risiko festgestellt: kein Eingriff nach Art. 43. -/
  | keinEingriff
  /-- Art. 43 Abs. 1 UAbs. 2: Aufforderung an den Wirtschaftsakteur zu Korrekturmaßnahmen
      (Korrektur steht noch aus oder Frist läuft noch). -/
  | korrekturAufforderungAnAkteur
  /-- Art. 43 Abs. 1 UAbs. 2 / Abs. 4 e contrario: Der Wirtschaftsakteur hat fristgerecht wirksame
      Korrekturmaßnahmen ergriffen und Risiko/Nichtkonformität beseitigt; das Verfahren ist erledigt. -/
  | erledigt
  /-- Art. 43 Abs. 4: Zwingende Rücknahme, Rückruf, Untersagung oder Einschränkung (vorläufig). -/
  | vorlaeufigeNationaleMassnahme
  /-- Art. 43 Abs. 7: Fristablauf (≥ 3 verstrichene volle Monate) ohne Einwand → Maßnahme gilt als
      gerechtfertigt. -/
  | giltAlsGerechtfertigtOhneEinwand
  /-- Art. 44 Abs. 1–2: Unionsschutzklauselverfahren der Kommission (Einwand oder Bedenken). -/
  | unionsschutzklauselPruefung
  /-- Art. 45: Konformes Produkt, das dennoch ein Risiko darstellt. -/
  | eingriffTrotzKonformitaetArt45
  /-- Ungeklärte Risikobeurteilung oder Verfahrenslage. -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt für die nationale Marktüberwachungsprüfung nach Art. 43–45. -/
structure MarktueberwachungsLageArt43 where
  /-- Stellt das Produkt ein Risiko für ein Schutzgut nach Art. 43 Abs. 1 dar? -/
  risikoFuerSchutzgut : Option Bool
  /-- Erfüllt das Produkt die einschlägigen Anforderungen dieser Verordnung (Anhang III)? -/
  produktKonformMitAnhangIII : Option Bool
  /-- Hat der Wirtschaftsakteur innerhalb der gesetzten Frist wirksame Korrekturmaßnahmen
      ergriffen und Risiko/Nichtkonformität beseitigt? -/
  wirksameKorrekturFristgerecht : Option Bool
  /-- Verstrichene volle Monate seit Zugang der Mitteilung nach Art. 43 Abs. 4 bei Kommission
      und Mitgliedstaaten (bei `≥ 3` ist die Dreimonatsfrist des Art. 43 Abs. 7 abgelaufen). -/
  monateSeitMitteilungArt43Abs4 : Nat
  /-- Wurde von einem Mitgliedstaat oder der Kommission ein Einwand erhoben oder bestehen
      Unionsrechtsbedenken der Kommission (Art. 44 Abs. 1)? -/
  einwandOderKommissionsbedenken : Bool
deriving DecidableEq, Repr

/-- Bewertet den Verfahrensstand nach Art. 43–45. -/
def bewerteMarktueberwachungArt43_45 (m : MarktueberwachungsLageArt43) :
    SchutzmassnahmeStatusArt43_44 :=
  match m.risikoFuerSchutzgut with
  | some false => .keinEingriff
  | none => .offen
  | some true =>
      match m.produktKonformMitAnhangIII with
      | none => .offen
      | some true => .eingriffTrotzKonformitaetArt45
      | some false =>
          match m.wirksameKorrekturFristgerecht with
          | none => .korrekturAufforderungAnAkteur
          | some true => .erledigt
          | some false =>
              if m.einwandOderKommissionsbedenken then
                .unionsschutzklauselPruefung
              else if m.monateSeitMitteilungArt43Abs4 ≥ einwandsfristArt43Abs7Monate then
                .giltAlsGerechtfertigtOhneEinwand
              else
                .vorlaeufigeNationaleMassnahme

/-- Rechtsfolge eines Durchführungsbeschlusses der Kommission im Unionsschutzklauselverfahren
    (Art. 44 Abs. 2–3). -/
inductive BeschlussFolgeArt44 where
  /-- Alle Mitgliedstaaten ergreifen beschränkende Maßnahmen; kein Normenmangel. -/
  | unionsweiteBeschraenkung
  /-- Alle Mitgliedstaaten ergreifen beschränkende Maßnahmen + Normenprüfung nach Art. 11 VO 1025/2012. -/
  | unionsweiteBeschraenkungMitNormenverfahren
  /-- Alle Mitgliedstaaten ergreifen beschränkende Maßnahmen + Überprüfung nach Art. 20 Abs. 8. -/
  | unionsweiteBeschraenkungMitSpezifikationspruefung
  /-- Betroffener Mitgliedstaat muss nationale Maßnahme aufheben. -/
  | aufhebungspflichtMitgliedstaat
deriving DecidableEq, Repr

def folgeKommissionsbeschlussArt44
    (massnahmeGerechtfertigt : Bool)
    (ursache : NichtkonformitaetsUrsacheArt43Abs5) : BeschlussFolgeArt44 :=
  if !massnahmeGerechtfertigt then
    .aufhebungspflichtMitgliedstaat
  else
    match ursache with
    | .nichterfuellungAnhangIII => .unionsweiteBeschraenkung
    | .mangelHarmonisierteNorm => .unionsweiteBeschraenkungMitNormenverfahren
    | .mangelGemeinsameSpezifikation => .unionsweiteBeschraenkungMitSpezifikationspruefung

/-- Sprachfassungslesart zum deutschsprachigen Fehlverweis in **Art. 45 Abs. 4 UAbs. 4**:
    * `deWortlautArt48Abs5`: Der deutsche Wortlaut verweist auf Art. 48 Abs. 5
      (Sachverständigenkonsultation) — Verfahrensverweis ins Leere, kein Verweis auf Art. 8
      VO (EU) Nr. 182/2011 (die sachliche Befugnis steht in Art. 45 Abs. 4 UAbs. 4 selbst).
    * `enFrSystematischArt48Abs4`: Englische („Article 48(4)“) und französische („l’article 48,
      paragraphe 4“) Fassung sowie Systematik (ErwG 77, Art. 25c Abs. 3) verweisen korrekt auf
      Art. 48 Abs. 4 (Art. 8 i. V. m. Art. 5 VO (EU) Nr. 182/2011). -/
inductive LesartArt45Dringlichkeit where
  | deWortlautArt48Abs5
  | enFrSystematischArt48Abs4
deriving DecidableEq, Repr

/-- Verweist der in Art. 45 Abs. 4 UAbs. 4 in Bezug genommene Absatz des Art. 48 auf das
    Dringlichkeitsverfahren nach Art. 8 VO (EU) Nr. 182/2011 (unbeschadet der in Art. 45 Abs. 4
    UAbs. 4 selbst normierten sachlichen Erlassbefugnis)? -/
def art45DringlichkeitsverfahrenGedeckt
    (lesart : LesartArt45Dringlichkeit)
    (aeussersteDringlichkeitGesundheitSicherheit : Option Bool) : Ergebnis :=
  match lesart with
  | .deWortlautArt48Abs5 => .nein
  | .enFrSystematischArt48Abs4 => vonOption aeussersteDringlichkeitGesundheitSicherheit

/-- Tatbestände formaler Nichtkonformität nach Art. 46 Abs. 1 (Maschinen und dazugehörige Produkte)
    und Art. 46 Abs. 2 (unvollständige Maschinen). -/
inductive FormaleNichtkonformitaetArt46 where
  | keine
  /-- Abs. 1 Buchst. a: CE-Kennzeichnung unter Verstoß gegen Art. 30 VO 765/2008 oder Art. 24 angebracht. -/
  | abs1a_ceFehlerhaft
  /-- Abs. 1 Buchst. b: CE-Kennzeichnung nicht angebracht. -/
  | abs1b_ceFehlt
  /-- Abs. 1 Buchst. c: Kennnummer der notifizierten Stelle fehlerhaft oder fehlend (Art. 24 Abs. 3). -/
  | abs1c_kennnummerFehlerhaftOderFehlt
  /-- Abs. 1 Buchst. d: EU-Konformitätserklärung fehlt oder nicht ordnungsgemäß. -/
  | abs1d_docFehltOderFehlerhaft
  /-- Abs. 1 Buchst. e: Technische Unterlagen nicht verfügbar oder unvollständig. -/
  | abs1e_techDokuFehltOderUnvollstaendig
  /-- Abs. 1 Buchst. f: Angaben nach Art. 10 Abs. 6 oder Art. 13 Abs. 3 fehlen/falsch/unvollständig. -/
  | abs1f_kontaktdatenFehlenOderFalsch
  /-- Abs. 1 Buchst. g: Sonstige Verwaltungsanforderung nach Art. 10 oder Art. 13 (fängt auch
      Art. 10 Abs. 5 Identifikationsangaben auf!). -/
  | abs1g_sonstigeVerwaltungsanforderungArt10_13
  /-- Abs. 2 Buchst. a: EU-Einbauerklärung fehlt oder nicht ordnungsgemäß. -/
  | abs2a_einbauerklFehltOderFehlerhaft
  /-- Abs. 2 Buchst. b: Technische Unterlagen (Anhang IV Teil B) fehlen oder unvollständig. -/
  | abs2b_techDokuUnvollstaendig
  /-- Abs. 2 Buchst. c: Angaben nach Art. 11 Abs. 5 (Identifikation!) oder Art. 14 Abs. 3 fehlen. -/
  | abs2c_angabenArt11Abs5OderArt14Abs3
  /-- Abs. 2 Buchst. d: Sonstige Verwaltungsanforderung nach Art. 11 oder Art. 14 (fängt die in
      Buchst. c ausgelassenen Kontaktdaten nach Art. 11 Abs. 6 auf!). -/
  | abs2d_sonstigeVerwaltungsanforderungArt11_14
deriving DecidableEq, Repr

/-- Rechtsfolge nach Art. 46 Abs. 1–3. -/
inductive MassnahmeArt46 where
  | keineMassnahme
  | beseitigungsaufforderung
  | beschraenkungUntersagungRueckrufOderRuecknahme
deriving DecidableEq, Repr

def massnahmeFormaleNichtkonformitaetArt46
    (mangel : FormaleNichtkonformitaetArt46)
    (bestehtWeiter : Bool) : MassnahmeArt46 :=
  match mangel with
  | .keine => .keineMassnahme
  | _ =>
      if bestehtWeiter then .beschraenkungUntersagungRueckrufOderRuecknahme
      else .beseitigungsaufforderung

/-! ## 2. Vertraulichkeit (Art. 49) und Sanktionen (Art. 50) -/

/-- Offenlegungsanfrage für geschützte Geschäftsgeheimnisse oder personenbezogene Daten (Art. 49). -/
def offenlegungZulaessigArt49
    (istGesetzlicherBehoerdenaustauschWarnungOderStrafrechtAbs3 : Bool)
    (istPersonenbezogenesDatum : Bool)
    (offenlegungImOeffentlichenInteresse : Option Bool) : Ergebnis :=
  if istGesetzlicherBehoerdenaustauschWarnungOderStrafrechtAbs3 then
    .ja
  else if istPersonenbezogenesDatum then
    -- Art. 49 Abs. 1 Buchst. a enthält im Gegensatz zu Buchst. b keinen Gemeinwohlvorbehalt;
    -- eine etwaige DSGVO-Rechtsgrundlage liegt außerhalb des Art. 49 Abs. 1 Buchst. a.
    .offen
  else
    vonOption offenlegungImOeffentlichenInteresse

/-- Art. 50 Abs. 1–2: Sachverhalt des mitgliedstaatlichen Sanktionsregimes.
    * **Kein EU-weiter Bußgeldrahmen:** Anders als AI Act (Art. 99), CRA (Art. 64) oder DSGVO
      (Art. 83) legt Art. 50 keine unionsweiten Prozentsätze oder Euro-Obergrenzen fest.
    * **Fakultative Kriminalisierung:** Strafrechtliche Sanktionen für schwere Verstöße *können*
      vorgesehen werden („können ... vorsehen“), sind aber unionsrechtlich nicht zwingend.
    * **Trennung von Abs. 1 und Abs. 2:** Eine verspätete oder unterbliebene Mitteilung an die
      Kommission (Art. 50 Abs. 2) macht das materielle Sanktionsregime (Art. 50 Abs. 1) nicht
      unionsrechtswidrig; zudem hängt die zeitliche Anwendbarkeit des Art. 50 Abs. 2 von
      `LesartArt54Auslassungen` ab, da Art. 54 Abs. 3 Buchst. b nur Art. 50 Abs. 1 nennt. -/
structure SanktionsRegimeArt50 where
  /-- Sind die nationalen Sanktionen wirksam, verhältnismäßig und abschreckend (Art. 50 Abs. 1)? -/
  wirksamVerhaeltnismaessigAbschreckend : Option Bool
  /-- Sieht der Mitgliedstaat bei schweren Verstößen strafrechtliche Sanktionen vor (fakultativ)? -/
  strafrechtBeiSchwerenVerstoessen : Bool
  /-- Datum der Mitteilung an die Kommission nach Art. 50 Abs. 2 (`none` = noch nicht mitgeteilt;
      fristgerecht bei `some d` mit `d ≤ 20261020`). -/
  mitteilungsdatum : Option DatumZahl
deriving DecidableEq, Repr

/-- Status der Mitteilungspflicht nach Art. 50 Abs. 2 am `pruefdatum` unter der gewählten
    Auslegungslesart zu Art. 54 Abs. 3 (`LesartArt54Auslassungen`). -/
inductive MitteilungsStatusArt50Abs2 where
  /-- Art. 50 Abs. 2 ist am `pruefdatum` nach der gewählten Art.-54-Lesart noch nicht anwendbar
      (unter `.strengerWortlautArt54` bis einschl. `19. Januar 2027`, unter
      `.systematischTerminVorziehend` bis einschl. `19. Oktober 2026`). -/
  | nochNichtAnwendbar
  /-- Mitteilung bis spätestens `20. Oktober 2026` fristgerecht erfolgt. -/
  | fristgerechtErfuellt
  /-- Art. 50 Abs. 2 ist anwendbar, die Frist (`20. Oktober 2026`) läuft am `pruefdatum` aber
      noch und eine Mitteilung steht noch aus. -/
  | fristLaeuftNoch
  /-- Art. 50 Abs. 2 ist anwendbar und die Frist (`20. Oktober 2026`) wurde versäumt. -/
  | fristVersaeumt
deriving DecidableEq, Repr

/-- Art. 50 Abs. 1: Materielle Unionsrechtskonformität der mitgliedstaatlichen
    Sanktionsvorschriften (unabhängig von der Mitteilungspflicht nach Abs. 2 und unabhängig von
    der fakultativen Kriminalisierung). -/
def sanktionsRegimeMateriellKonformArt50Abs1 (s : SanktionsRegimeArt50) : Ergebnis :=
  vonOption s.wirksamVerhaeltnismaessigAbschreckend

/-- Art. 50 Abs. 2 i. V. m. Art. 54 Abs. 2–3: Prüft die Mitteilungspflicht am `pruefdatum` unter
    ausdrücklicher Berücksichtigung von `lesart54`. Am `21. Oktober 2026` greift Abs. 2 unter
    `.strengerWortlautArt54` noch nicht (`.nochNichtAnwendbar`), unter
    `.systematischTerminVorziehend` hingegen schon. -/
def pruefeSanktionsMitteilungArt50Abs2
    (lesart54 : LesartArt54Auslassungen)
    (pruefdatum : DatumZahl)
    (s : SanktionsRegimeArt50) : MitteilungsStatusArt50Abs2 :=
  match regelungsblockAnwendbar lesart54 .deWortlautAbStichtag none pruefdatum
      .sanktionenMitteilungArt50Abs2 with
  | .ja =>
      match s.mitteilungsdatum with
      | some d =>
          if d ≤ stichtagSanktionen then .fristgerechtErfuellt
          else if pruefdatum ≤ stichtagSanktionen then .fristLaeuftNoch
          else .fristVersaeumt
      | none =>
          if pruefdatum ≤ stichtagSanktionen then .fristLaeuftNoch
          else .fristVersaeumt
  | _ => .nochNichtAnwendbar

/-- Konkrete Sanktionshöhe im Einzelfall nach Art. 50 Maschinen-VO: Da Art. 50 die Ausgestaltung
    vollständig dem nationalen Recht überlässt, bleibt die konkrete Sanktion unionsrechtlich
    stets ehrlich `.offen` (Kontrast zu harmonisierten EU-Bußgeldobergrenzen in AI Act / CRA). -/
def konkreteNationaleSanktionBestimmtDurchArt50 (_ms : Mitgliedstaat) : Ergebnis :=
  .offen

/-! ## 3. Cross-Act-Koordinierung: GPSR (VO 2023/988) und Verbandsklagen-RL (RL 2020/1828) -/

/-- Bildet eine Maschine (im Anwendungsbereich der Maschinen-VO als Harmonisierungsrechtsvorschrift
    i. S. v. Art. 3 Nr. 27 GPSR via Anhang I VO 2019/1020 und Art. 51 Abs. 2 Maschinen-VO) auf einen
    `EuLawLean.GPSR.GeltungsSachverhaltGPSR` ab.
    Fest gesetzt sind ausschließlich die normativen Strukturmerkmale einer Maschine im
    Anwendungsbereich der Maschinen-VO (`istGegenstand := true`,
    `unterliegtHarmonisierungArt3Nr27 := true`); alle fallabhängigen Sachverhaltsmerkmale
    (`verbraucherbezug`, `aufUnionsmarktBereitgestelltOderAusgerichtet`, `ausschlussAbs2`,
    `zustandAbs3`, `risikoDurchMaschinenVOAbgedeckt` und
    `spezifischeBestimmungMitSelbemZielInMaschinenVO`) werden explizit parametrisiert. -/
def maschineAlsGpsrSachverhalt
    (verbraucherbezug : EuLawLean.GPSR.VerbraucherbezugArt3Nr1)
    (aufUnionsmarktBereitgestelltOderAusgerichtet : Option Bool)
    (ausschlussAbs2 : EuLawLean.GPSR.AusschlussArt2Abs2)
    (zustandAbs3 : EuLawLean.GPSR.ProduktZustandArt2Abs3)
    (risikoDurchMaschinenVOAbgedeckt : Option Bool)
    (spezifischeBestimmungMitSelbemZielInMaschinenVO : Option Bool) :
    EuLawLean.GPSR.GeltungsSachverhaltGPSR where
  istGegenstand := true
  verbraucherbezug := verbraucherbezug
  aufUnionsmarktBereitgestelltOderAusgerichtet := aufUnionsmarktBereitgestelltOderAusgerichtet
  ausschlussAbs2 := ausschlussAbs2
  zustandAbs3 := zustandAbs3
  unterliegtHarmonisierungArt3Nr27 := true
  risikoDurchHarmonisierungAbgedeckt := risikoDurchMaschinenVOAbgedeckt
  spezifischeBestimmungMitSelbemZiel := spezifischeBestimmungMitSelbemZielInMaschinenVO

/-- Status eines Rechtsakts im Anhang I der Verbandsklagen-RL (EU) 2020/1828 (`02020L1828-20260802`)
    im Vergleich zur Maschinenverordnung (EU) 2023/1230.
    Hinweis (`B2`): Dass weder VO (EU) 2023/1230 noch RL 2006/42/EG in Anhang I der
    Verbandsklagen-RL stehen, ist anhand des amtlichen Extrakts
    `sources/extracts/02020L1828-20260802.txt` textbelegt und wird hier als ausdrückliche Annahme
    modelliert (nicht direkt aus `EuLawLean.Verbandsklagen` abgeleitet). -/
inductive VerbandsklageWegVerbraucherMaschine where
  /-- Direkte Verbandsklage wegen eines reinen Verstoßes gegen VO (EU) 2023/1230:
      Textbelegte Annahme auf Basis von Anhang I RL (EU) 2020/1828 (`02020L1828-20260802`) —
      weder VO (EU) 2023/1230 noch RL 2006/42/EG ist gelistet (etwaige nationale Ausdehnung nach
      ErwG 18 bleibt außerhalb des Unionsrechtsmodells). -/
  | nichtDirektInAnhangI
  /-- Indirekte Verbandsklage eröffnet, weil derselbe Lebenssachverhalt zugleich einen in Anhang I
      RL (EU) 2020/1828 gelisteten Rechtsakt verletzt (z. B. GPSR Nr. `(8)`, ProdHaftRL Nr. `(1)`,
      AI Act zweite Nr. `(68)` oder CRA Nr. `(72)`). -/
  | indirektUeberFlankierendenAnhangIAkt
deriving DecidableEq, Repr

/-- Bestimmt für eine Verbraucher-Maschine, ob ein Verstoß am `stichtag` eine EU-Verbandsklage
    nach RL (EU) 2020/1828 eröffnet.
    Transparenzhinweis (`B2`): Das Fehlen der Maschinen-VO (und der RL 2006/42/EG) in Anhang I
    RL (EU) 2020/1828 ist textbelegt (`sources/extracts/02020L1828-20260802.txt`) als Annahme
    modelliert und nicht direkt aus `EuLawLean.Verbandsklagen` abgeleitet; über
    `EuLawLean.Verbandsklagen.vonAnhangIErfasst` werden hingegen die flankierenden dort
    formalisierten Anhang-I-Rechtsakte geprüft (ergänzt um die textbelegte GPSR Nr. `(8)`). -/
def verbandsklageFuerVerbraucherMaschine
    (stichtag : DatumZahl)
    (flankierenderGpsrVerstoss : Bool)
    (flankierenderFormalisierterAkt : Option EuLawLean.Verbandsklagen.FormalisierterRechtsakt) :
    VerbandsklageWegVerbraucherMaschine :=
  if flankierenderGpsrVerstoss then
    .indirektUeberFlankierendenAnhangIAkt
  else
    match flankierenderFormalisierterAkt with
    | some akt =>
        if EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag akt then
          .indirektUeberFlankierendenAnhangIAkt
        else
          .nichtDirektInAnhangI
    | none => .nichtDirektInAnhangI

/-! ## 4. Beidseitige Grenztheoreme, Nicht-Leerheits-Zeugen und Cross-Act-Beweise -/

/-! ### 4.1 Marktüberwachung (Art. 43–46) und deutschsprachiger Fehlverweis Art. 45 Abs. 4 UAbs. 4 -/

/-- **Beidseitige 3-Monats-Einwandsgrenze nach Art. 43 Abs. 7** (`2` vs. `3` verstrichene volle
    Monate) sowie Erledigung nach wirksamer Korrektur (`.erledigt`):
    Bei `2` verstrichenen vollen Monaten läuft die Dreimonatsfrist noch (vorläufige Maßnahme); mit
    Ablauf von `3` vollen Monaten ohne Einwand gilt die Maßnahme als gerechtfertigt; ein
    rechtzeitiger Einwand löst das Unionsschutzklauselverfahren nach Art. 44 aus; bei fristgerechter
    wirksamer Korrektur ist das Verfahren `.erledigt`. -/
theorem grenze_art43_abs7_dreiMonate :
    bewerteMarktueberwachungArt43_45 ⟨some true, some false, some false, 2, false⟩ =
      .vorlaeufigeNationaleMassnahme ∧
    bewerteMarktueberwachungArt43_45 ⟨some true, some false, some false, 3, false⟩ =
      .giltAlsGerechtfertigtOhneEinwand ∧
    bewerteMarktueberwachungArt43_45 ⟨some true, some false, some false, 2, true⟩ =
      .unionsschutzklauselPruefung ∧
    bewerteMarktueberwachungArt43_45 ⟨some true, some false, some true, 0, false⟩ =
      .erledigt ∧
    bewerteMarktueberwachungArt43_45 ⟨some true, some false, none, 0, false⟩ =
      .korrekturAufforderungAnAkteur ∧
    bewerteMarktueberwachungArt43_45 ⟨some true, some true, none, 0, false⟩ =
      .eingriffTrotzKonformitaetArt45 ∧
    bewerteMarktueberwachungArt43_45 ⟨none, some false, some false, 0, false⟩ = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem art44_kommissionsbeschluss_zeugen :
    folgeKommissionsbeschlussArt44 true .mangelHarmonisierteNorm =
      .unionsweiteBeschraenkungMitNormenverfahren ∧
    folgeKommissionsbeschlussArt44 true .mangelGemeinsameSpezifikation =
      .unionsweiteBeschraenkungMitSpezifikationspruefung ∧
    folgeKommissionsbeschlussArt44 false .nichterfuellungAnhangIII =
      .aufhebungspflichtMitgliedstaat :=
  ⟨rfl, rfl, rfl⟩

/-- **Deutschsprachiger Fehlverweis (`S`/`V`) in Art. 45 Abs. 4 UAbs. 4**:
    Nach dem deutschen Wortlaut („Artikel 48 Absatz 5“) geht der Verfahrensverweis ins Leere —
    es fehlt der Verweis auf Art. 8 VO (EU) Nr. 182/2011 (die sachliche Befugnis steht in Art. 45
    Abs. 4 UAbs. 4 selbst), sodass das Dringlichkeitsverfahren über die verwiesene Norm nicht
    gedeckt ist (`.nein`), während die englische und französische Fassung („Article 48(4)“ /
    „article 48, paragraphe 4“) bei äußerster Dringlichkeit das Dringlichkeitsverfahren des Art. 8
    VO (EU) Nr. 182/2011 eröffnen (`.ja`). -/
theorem art45_abs4_fehlverweis_de_vs_enFr :
    art45DringlichkeitsverfahrenGedeckt .deWortlautArt48Abs5 (some true) = .nein ∧
    art45DringlichkeitsverfahrenGedeckt .enFrSystematischArt48Abs4 (some true) = .ja ∧
    art45DringlichkeitsverfahrenGedeckt .enFrSystematischArt48Abs4 none = .offen :=
  ⟨rfl, rfl, rfl⟩

theorem art46_formaleNichtkonformitaet_zeugen :
    massnahmeFormaleNichtkonformitaetArt46 .keine false = .keineMassnahme ∧
    massnahmeFormaleNichtkonformitaetArt46 .abs1b_ceFehlt false = .beseitigungsaufforderung ∧
    massnahmeFormaleNichtkonformitaetArt46 .abs1b_ceFehlt true =
      .beschraenkungUntersagungRueckrufOderRuecknahme ∧
    massnahmeFormaleNichtkonformitaetArt46 .abs2d_sonstigeVerwaltungsanforderungArt11_14 true =
      .beschraenkungUntersagungRueckrufOderRuecknahme :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ### 4.2 Sanktionen (Art. 50) & Vertraulichkeit (Art. 49) -/

/-- **Trennung von materieller Sanktionskonformität (Art. 50 Abs. 1) und Mitteilungspflicht
    (Art. 50 Abs. 2) samt `LesartArt54Auslassungen`:**
    1. Eine verspätete Mitteilung (`20261021`) macht das materielle Sanktionsregime nach Abs. 1
       **nicht** unionsrechtswidrig (`.ja`), und strafrechtliche Sanktionen bleiben fakultativ;
    2. Am `21. Oktober 2026` greift Art. 50 Abs. 2 unter `.strengerWortlautArt54` noch nicht
       (`.nochNichtAnwendbar`), unter `.systematischTerminVorziehend` hingegen schon
       (`.fristgerechtErfuellt` bei `20261020`, `.fristVersaeumt` bei `20261021`);
    3. Unter `.strengerWortlautArt54` kippt Art. 50 Abs. 2 erst an der Vollanwendungsgrenze
       `20270119` vs. `20270120`;
    4. Konkrete nationale Sanktionshöhen bleiben unionsrechtlich ehrlich `.offen`. -/
theorem grenze_art50_sanktionen :
    let regimeFristgerecht : SanktionsRegimeArt50 := ⟨some true, false, some 20261020⟩
    let regimeVerspaetet : SanktionsRegimeArt50 := ⟨some true, true, some 20261021⟩
    sanktionsRegimeMateriellKonformArt50Abs1 regimeFristgerecht = .ja ∧
    sanktionsRegimeMateriellKonformArt50Abs1 regimeVerspaetet = .ja ∧
    sanktionsRegimeMateriellKonformArt50Abs1 ⟨none, false, some 20261020⟩ = .offen ∧
    pruefeSanktionsMitteilungArt50Abs2 .systematischTerminVorziehend 20261021 regimeFristgerecht =
      .fristgerechtErfuellt ∧
    pruefeSanktionsMitteilungArt50Abs2 .systematischTerminVorziehend 20261021 regimeVerspaetet =
      .fristVersaeumt ∧
    pruefeSanktionsMitteilungArt50Abs2 .strengerWortlautArt54 20261021 regimeVerspaetet =
      .nochNichtAnwendbar ∧
    pruefeSanktionsMitteilungArt50Abs2 .strengerWortlautArt54 20270119 regimeVerspaetet =
      .nochNichtAnwendbar ∧
    pruefeSanktionsMitteilungArt50Abs2 .strengerWortlautArt54 20270120 regimeVerspaetet =
      .fristVersaeumt ∧
    pruefeSanktionsMitteilungArt50Abs2 .systematischTerminVorziehend 20261020 ⟨some true, false, none⟩ =
      .fristLaeuftNoch ∧
    konkreteNationaleSanktionBestimmtDurchArt50 .DE = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem art49_vertraulichkeit_zeugen :
    offenlegungZulaessigArt49 true true (some false) = .ja ∧
    offenlegungZulaessigArt49 false false (some true) = .ja ∧
    offenlegungZulaessigArt49 false false (some false) = .nein ∧
    offenlegungZulaessigArt49 false true (some true) = .offen :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ### 4.3 Cross-Act-Beweise zu GPSR (VO 2023/988) und Verbandsklagen-RL (RL 2020/1828) -/

/-- **Cross-Act-Theorem Maschinen-VO ↔ GPSR (Sicherheitsnetz für Verbraucher-Maschinen):**
    Für eine neue, auf dem Unionsmarkt bereitgestellte Verbraucher-Maschine ohne GPSR-Bereichsausnahme
    (z. B. E-Bike ohne Typgenehmigung, 3D-Drucker oder elektrisch betriebenes Möbel) im
    Anwendungsbereich der Maschinen-VO:
    1. GPSR Kapitel IIa (Notfallverfahren), III Abschnitt 1 (Herstellerpflichten, einschl. Art. 13)
       und V (Marktüberwachung) sind durch Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR verdrängt (`.nein`);
    2. GPSR Kapitel II greift nur für nicht von der Maschinen-VO abgedeckte Restrisiken;
    3. GPSR Kapitel IV (Online-Marktplätze Art. 22) und Kapitel VIII (Verbraucher-Rückrufabhilfen
       Art. 37) greifen mangels entsprechender Vorschriften in der Maschinen-VO als Sicherheitsnetz
       ein (`.ja`);
    4. Für eine rein gewerbliche Industriemaschine greift die GPSR überhaupt nicht (`.nein`). -/
theorem cross_act_maschinen_und_gpsr_sicherheitsnetz :
    let verbraucherMaschine :=
      maschineAlsGpsrSachverhalt .fuerVerbraucherBestimmt (some true) .keiner .neu
        (some true) (some false)
    let gewerbeMaschine :=
      maschineAlsGpsrSachverhalt .reinGewerblichOhneVerbrauchernutzung (some true) .keiner .neu
        (some true) (some false)
    EuLawLean.GPSR.kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelIIa verbraucherMaschine = .nein ∧
    EuLawLean.GPSR.kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelIIIAbschnitt1 verbraucherMaschine = .nein ∧
    EuLawLean.GPSR.kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelV verbraucherMaschine = .nein ∧
    EuLawLean.GPSR.kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelII verbraucherMaschine = .nein ∧
    EuLawLean.GPSR.kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelIV verbraucherMaschine = .ja ∧
    EuLawLean.GPSR.kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelVIII verbraucherMaschine = .ja ∧
    EuLawLean.GPSR.kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelVIII gewerbeMaschine = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Cross-Act-Theorem Maschinen-VO ↔ Verbandsklagen-RL (`02020L1828-20260802`):**
    Ein isolierter Verstoß gegen die Maschinenverordnung (EU) 2023/1230 eröffnet unionsrechtlich
    **keine** Verbandsklage nach RL (EU) 2020/1828 (textbelegte Annahme auf Basis von
    `sources/extracts/02020L1828-20260802.txt`, nicht direkt aus `EuLawLean.Verbandsklagen`
    abgeleitet, `B2`: weder VO 2023/1230 noch RL 2006/42/EG stehen in Anhang I); kollektiver
    Rechtsschutz greift erst indirekt über flankierende Anhang-I-Rechtsakte wie **GPSR Nr. `(8)`**,
    **ProdHaftRL Nr. `(1)`** (ab `20261209`), **AI Act zweite Nr. `(68)`** (ab `20260802`) oder
    **CRA Nr. `(72)`** (ab `20271211`, Grenze `20271210` vs. `20271211`). -/
theorem cross_act_maschinen_und_verbandsklagen :
    verbandsklageFuerVerbraucherMaschine 20270120 false none = .nichtDirektInAnhangI ∧
    verbandsklageFuerVerbraucherMaschine 20270120 true none = .indirektUeberFlankierendenAnhangIAkt ∧
    verbandsklageFuerVerbraucherMaschine 20270120 false (some .produkthaftung2024_2853) =
      .indirektUeberFlankierendenAnhangIAkt ∧
    verbandsklageFuerVerbraucherMaschine 20270120 false (some .aiAct_2024_1689) =
      .indirektUeberFlankierendenAnhangIAkt ∧
    verbandsklageFuerVerbraucherMaschine 20271210 false (some .cra_2024_2847) =
      .nichtDirektInAnhangI ∧
    verbandsklageFuerVerbraucherMaschine 20271211 false (some .cra_2024_2847) =
      .indirektUeberFlankierendenAnhangIAkt :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end EuLawLean.Maschinen
