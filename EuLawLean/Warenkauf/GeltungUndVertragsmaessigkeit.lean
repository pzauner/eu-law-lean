import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Warenkaufrichtlinie: Geltungsbereich, Harmonisierung und Vertragsmäßigkeit (Art. 1–9, Art. 24 RL (EU) 2019/771)

Fassung: Konsolidierte Fassung vom 31. 7. 2026 (`02019L0771-20260731`), Richtlinie (EU) 2019/771
des Europäischen Parlaments und des Rates vom 20. Mai 2019 über bestimmte vertragsrechtliche Aspekte
des Warenkaufs, zur Änderung der Verordnung (EU) 2017/2394 und der Richtlinie 2009/22/EG sowie zur
Aufhebung der Richtlinie 1999/44/EG (ABl. L 136 vom 22. 5. 2019, S. 28), zuletzt geändert durch die
Richtlinie (EU) 2024/1799 vom 13. Juni 2024 (`32024L1799`, anwendbar für Kaufverträge ab dem
31. Juli 2026 gemäß Art. 21 RL (EU) 2024/1799).

Richtliniencharakter (Art. 24 und Art. 27):
Die RL (EU) 2019/771 ist eine an die Mitgliedstaaten gerichtete Richtlinie (Art. 27), deren
Umsetzungsvorschriften ab dem 1. Januar 2022 auf ab diesem Datum geschlossene Kaufverträge
anzuwenden sind (Art. 24 Abs. 1 und 2). Die nachfolgenden Funktionen geben den unionsrechtlich
vorgegebenen Inhalt des umzusetzenden nationalen Rechts wieder; mitgliedstaatliche Öffnungsklauseln
werden ausdrücklich als Parameter oder `Lesart`-Enums modelliert.

Modelliert:
* Art. 1, Art. 2 Nr. 1–7, 13–15, Art. 3 Abs. 1–7 und Art. 24 Abs. 1–2: sachlicher, persönlicher
  und zeitlicher Anwendungsbereich (B2C-Kaufverträge ab 1. Januar 2022 einschließlich noch
  herzustellender Waren nach Abs. 2; Abgrenzung Waren mit digitalen Elementen nach Art. 2 Nr. 5
  Buchst. b und Art. 3 Abs. 3 samt Zweifelsvermutung nach Abs. 3 Satz 3 gegenüber getrennten
  Verträgen über digitale Inhalte/Dienstleistungen nach RL (EU) 2019/770; zwingende
  Bereichsausnahmen in Abs. 4 für bloße körperliche Datenträger und gerichtliche
  Zwangsvollstreckungsverkäufe; optionale mitgliedstaatliche Bereichsausnahmen in Abs. 5 für
  gebrauchte Waren auf öffentlichen Versteigerungen — nur bei klarer, umfassender und leicht
  verfügbarer Verbraucherinformation nach UAbs. 2 — sowie lebende Tiere; Unberührtheit des
  allgemeinen Vertragsrechts und kurzfristiger Abhilferechte von höchstens 30 Tagen nach Abs. 6–7).
* Art. 4: Grad der Vollharmonisierung (Verbot strengerer und weniger strenger nationaler
  Vorschriften vorbehaltlich ausdrücklicher Öffnungsklauseln der Richtlinie).
* Art. 5 und Art. 6 Buchst. a–d: subjektive Anforderungen an die Vertragsmäßigkeit (vertragliche
  Beschaffenheit, vereinbarter besonderer Verwendungszweck mit Verkäuferzustimmung bis
  Vertragsschluss, vertragliches Zubehör/Anleitungen, vertragliche Aktualisierungen).
* Art. 7 Abs. 1–5 (einschließlich R2R-Ergänzung „Reparierbarkeit“ in Abs. 1 Buchst. d ab dem
  31. Juli 2026 gemäß Art. 16 Nr. 1 i. V. m. Art. 21 RL (EU) 2024/1799):
  - Abs. 1 Buchst. a–d: objektive Anforderungen einschließlich Haltbarkeit, Reparierbarkeit und
    Bindung an öffentliche Erklärungen in der Vertragskette;
  - Abs. 2 Buchst. a–c: drei abschließende Ausnahmen von der Bindung an öffentliche Erklärungen;
  - Abs. 3 Buchst. a–b: Aktualisierungspflicht (einschließlich Sicherheitsaktualisierungen) für
    Waren mit digitalen Elementen bei einmaliger Bereitstellung (vernünftigerweise erwartbarer
    Zeitraum) vs. fortlaufender Bereitstellung (mindestens 24 Monate bzw. gesamter vertraglicher
    Bereitstellungszeitraum gemäß Art. 10 Abs. 2 oder 5);
  - Abs. 4 Buchst. a–b: Haftungsbefreiung des Verkäufers bei unterlassener fristgerechter
    Update-Installation durch den Verbraucher nur bei kumulativer Information (Verfügbarkeit und
    Folgen) und mangelfreier Installationsanleitung;
  - Abs. 5: negative Beschaffenheitsvereinbarung (merkmalsbezogene Abweichung von einem konkreten
    Merkmal des Abs. 1 oder Abs. 3) nur bei eigener Inkenntnissetzung über genau dieses bestimmte
    Merkmal sowie ausdrücklicher und gesonderter Zustimmung bei Vertragsschluss; alle übrigen
    Merkmale von Abs. 1 und Abs. 3 sowie Art. 6 und Art. 8 bleiben unberührt.
* Art. 8 Buchst. a–b: Gleichstellung unsachgemäßer Montage oder Installierung mit einer
  Vertragswidrigkeit (Verkäufermontage oder mangelhafte Montage- oder Installationsanleitung des
  Verkäufers oder Drittanbieters digitaler Elemente).
* Art. 9: Rechtsmängel (Verletzung von Rechten Dritter, insbesondere geistigen Eigentums) mit
  Abhilfen nach Art. 13 unter dem Vorbehalt nationaler Nichtigkeits- oder Auflösungsregeln.

Lesarten und mitgliedstaatliche Optionen:
* `LesartRechteDritterArt9`: nationales Recht sieht bei Rechtsmängeln entweder die
  Abhilfen nach Art. 13 vor (`abhilfenArt13`) oder ordnet stattdessen Nichtigkeit bzw. Auflösung
  des Kaufvertrags an (`nichtigkeitOderAufloesungNational`).
* `LesartStichtagR2R`: Maßgeblich und rechtlich verbindlich ist der operative Art. 21 RL (EU)
  2024/1799 (`art21Operativ`: „gilt nicht für Kaufverträge, die vor dem 31. Juli 2026 geschlossen
  wurden“ → ab `20260731` anwendbar); der abweichende Wortlaut in ErwG 44 RL (EU) 2024/1799
  (`erwg44NachStichtag`: „nur für Kaufverträge ..., die nach dem 31. Juli 2026 geschlossen werden“
  → erst ab `20260801`) ist ein **unverbindlicher Erwägungsgrund** ohne eigenen Normrang und wird
  lediglich zur Dokumentation der redaktionellen 1-Tages-Divergenz mitgeführt.
* Unbestimmte Rechtsbegriffe (etwa gewöhnliche Eignung, vernünftigerweise erwartbare Haltbarkeit,
  Reparierbarkeit oder Update-Dauer, angemessene Installationsfrist, Kausalität eines
  Anleitungsmangels) werden ehrlich als `Option Bool` übergeben und liefern bei `none`
  `Ergebnis.offen`.

Nicht modelliert:
* Abgrenzung gemischter Verbraucherverträge im Detail (dual-purpose contracts; vgl. ErwG 22 der
  Erstfassung und EuGH-Rechtsprechung).
* Einzelheiten nationaler Vorschriften über Zustandekommen, Wirksamkeit, Nichtigkeit,
  Schadensersatz oder nicht verbraucherspezifische Regelungen für versteckte Mängel (Art. 3 Abs. 6
  und Abs. 7 Satz 2).
* Öffentlich-rechtliche Produkt- und Cybersicherheitsvorgaben (z. B. Ökodesign, Cyber Resilience
  Act), die über Art. 7 Abs. 1 Buchst. a oder d lediglich als Maßstab einfließen können.
-/

namespace EuLawLean.Warenkauf

open EuLawLean

/-- Richtlinie (EU) 2019/771 über bestimmte vertragsrechtliche Aspekte des Warenkaufs in der ab dem
    31. Juli 2026 geltenden konsolidierten Fassung. -/
def warenkaufRL : Rechtsakt where
  celex := "02019L0771-20260731"
  kurz := "Warenkauf-RL (WKRL)"
  titel := "Richtlinie (EU) 2019/771 über bestimmte vertragsrechtliche Aspekte des Warenkaufs"
  fassung := "Konsolidierte Fassung vom 31. 7. 2026 (inkl. RL (EU) 2024/1799)"

/-- Kalenderdatum als Ganzzahl `JJJJMMTT` (z. B. `20260731` für den 31. Juli 2026). -/
abbrev DatumZahl := Nat

/-- Anwendungsstichtag der RL (EU) 2019/771 nach Art. 24 Abs. 1 UAbs. 2 und Abs. 2:
    1. Januar 2022 (`20220101`). -/
def stichtagWarenkauf : DatumZahl := 20220101

/-- Anwendungsstichtag der Änderungen durch Art. 16 RL (EU) 2024/1799 gemäß Art. 21 RL (EU)
    2024/1799 („gilt nicht für Kaufverträge, die vor dem 31. Juli 2026 geschlossen wurden“):
    31. Juli 2026 (`20260731`). -/
def stichtagR2RAenderung : DatumZahl := 20260731

/-! ## Wörtliche Zitate (`02019L0771-20260731`, ergänzend `32024L1799`) -/

def art1_zweck : Zitat := zitat "02019L0771-20260731" "Art. 1"
  "Zweck dieser Richtlinie ist es, zum ordnungsgemäßen Funktionieren des Binnenmarkts beizutragen \
  und gleichzeitig für ein hohes Verbraucherschutzniveau zu sorgen, indem gemeinsame Vorschriften \
  über bestimmte Anforderungen an Kaufverträge zwischen Verkäufern und Verbrauchern festgelegt \
  werden, insbesondere Vorschriften über die Vertragsmäßigkeit der Waren, die Abhilfen im Falle \
  einer Vertragswidrigkeit, die Modalitäten für die Inanspruchnahme dieser Abhilfen sowie über \
  gewerbliche Garantien."

def art2_1 : Zitat := zitat "02019L0771-20260731" "Art. 2 Nr. 1"
  "„Kaufvertrag“ jeden Vertrag, durch den der Verkäufer das Eigentum an Waren auf einen \
  Verbraucher überträgt oder die Übertragung des Eigentums an dieser Ware auf den Verbraucher \
  zusagt und der Verbraucher hierfür den Preis dafür zahlt oder dessen Zahlung zusagt;"

def art2_2 : Zitat := zitat "02019L0771-20260731" "Art. 2 Nr. 2"
  "„Verbraucher“ jede natürliche Person, die in Bezug auf von dieser Richtlinie erfasste Verträge \
  zu Zwecken handelt, die außerhalb ihrer gewerblichen, geschäftlichen, handwerklichen oder \
  beruflichen Tätigkeit liegen;"

def art2_3 : Zitat := zitat "02019L0771-20260731" "Art. 2 Nr. 3"
  "„Verkäufer“ jede natürliche oder juristische Person, unabhängig davon, ob letztere öffentlicher \
  oder privater Natur ist, die in Bezug auf von dieser Richtlinie erfasste Verträge selbst oder \
  durch eine andere Person, die in ihrem Namen oder Auftrag handelt, zu Zwecken handelt, die \
  innerhalb ihrer gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit liegen;"

def art2_5_a : Zitat := zitat "02019L0771-20260731" "Art. 2 Nr. 5 Buchst. a"
  "bewegliche körperliche Gegenstände; Wasser, Gas und Strom gelten als Waren im Sinne dieser \
  Richtlinie, wenn sie in einem begrenzten Volumen oder in einer bestimmten Menge zum Verkauf \
  angeboten werden;"

def art2_5_b : Zitat := zitat "02019L0771-20260731" "Art. 2 Nr. 5 Buchst. b"
  "bewegliche körperliche Gegenstände, die in einer Weise digitale Inhalte oder digitale \
  Dienstleistungen enthalten oder mit ihnen verbunden sind, dass die Waren ihre Funktionen ohne \
  diese digitalen Inhalte oder digitalen Dienstleistungen nicht erfüllen könnten (im Folgenden \
  „Waren mit digitalen Elementen“);"

def art3_1 : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 1"
  "Diese Richtlinie gilt für Kaufverträge zwischen einem Verbraucher und einem Verkäufer."

def art3_2 : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 2"
  "Verträge zwischen einem Verbraucher und einem Verkäufer zur Bereitstellung von Waren, die noch \
  hergestellt oder erzeugt werden müssen, gelten auch als Kaufverträge im Sinne dieser Richtlinie."

def art3_3 : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 3"
  "Diese Richtlinie gilt nicht für Verträge über die Bereitstellung von digitalen Inhalten oder \
  digitalen Dienstleistungen. Sie gilt jedoch für digitale Inhalte oder digitale Dienstleistungen, \
  die im Sinne von Artikel 2 Nummer 5 Buchstabe b in Waren enthalten oder mit ihnen verbunden sind \
  und gemäß dem Kaufvertrag mit diesen Waren bereitgestellt werden, unabhängig davon, ob diese \
  digitalen Inhalte oder digitalen Dienstleistungen vom Verkäufer oder von einem Dritten \
  bereitgestellt werden. Bestehen Zweifel, ob die Bereitstellung enthaltener oder verbundener \
  digitaler Inhalte oder digitaler Dienstleistungen Bestandteil des Kaufvertrags ist, so wird \
  vermutet, dass die digitalen Inhalte oder digitalen Dienstleistungen vom Kaufvertrag umfasst sind."

def art3_4_a : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 4 Buchst. a"
  "körperliche Datenträger, die lediglich als Träger digitaler Inhalte dienen;"

def art3_4_b : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 4 Buchst. b"
  "Waren, die aufgrund von Zwangsvollstreckungsmaßnahmen oder anderen gerichtlichen Maßnahmen \
  verkauft werden."

def art3_5 : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 5"
  "Die Mitgliedstaaten können Verträge über den Verkauf folgender Waren vom Anwendungsbereich dieser \
  Richtlinie ausschließen: a) gebrauchte Waren, die in einer öffentlichen Versteigerung verkauft \
  werden, und b) lebende Tiere. Im Falle des Buchstabens a müssen klare und umfassende \
  Informationen darüber, dass die aus dieser Richtlinie herrührenden Rechte nicht gelten, für \
  Verbraucher leicht verfügbar gemacht werden."

def art3_6 : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 6"
  "Diese Richtlinie berührt nicht die Freiheit der Mitgliedstaaten zur Regelung von Aspekten des \
  allgemeinen Vertragsrechts, wie der Bestimmungen über das Zustandekommen, die Wirksamkeit, die \
  Nichtigkeit oder die Wirkungen eines Vertrags einschließlich der Folgen der Vertragsbeendigung, \
  soweit diese Aspekte nicht in dieser Richtlinie geregelt werden, oder zur Regelung des Rechts auf \
  Schadensersatz."

def art3_7 : Zitat := zitat "02019L0771-20260731" "Art. 3 Abs. 7"
  "Diese Richtlinie berührt nicht die Freiheit der Mitgliedstaaten, den Verbrauchern zu gestatten, \
  eine spezielle Abhilfemaßnahme zu wählen, wenn die Vertragswidrigkeit der Waren innerhalb eines \
  kurzen Zeitraums nach der Lieferung, der 30 Tage nicht überschreitet, offenbar wird."

def art4_harmonisierung : Zitat := zitat "02019L0771-20260731" "Art. 4"
  "Sofern in dieser Richtlinie nichts anderes bestimmt ist, dürfen die Mitgliedstaaten in ihrem \
  nationalen Recht keine von den Bestimmungen dieser Richtlinie abweichenden Vorschriften \
  aufrechterhalten oder einführen; dies gilt auch für strengere oder weniger strenge Vorschriften \
  zur Gewährleistung eines anderen Verbraucherschutzniveaus."

def art5_vertragsmaessigkeit : Zitat := zitat "02019L0771-20260731" "Art. 5"
  "Unbeschadet des Artikels 9 liefert der Verkäufer dem Verbraucher Waren, die — soweit anwendbar — \
  die Anforderungen der Artikel 6, 7 und 8 erfüllen."

def art6_subjektiv : Zitat := zitat "02019L0771-20260731" "Art. 6"
  "Die Waren entsprechen dem Kaufvertrag, insbesondere wenn sie, soweit dies anwendbar ist, a) \
  hinsichtlich der Beschreibung, der Art, der Menge und der Qualität, der Funktionalität, der \
  Kompatibilität, der Interoperabilität und sonstiger Merkmale den Anforderungen entsprechen, die \
  sich aus dem Kaufvertrag ergeben; b) sich für einen bestimmten vom Verbraucher angestrebten Zweck \
  eignen, den der Verbraucher dem Verkäufer spätestens bei Abschluss des Kaufvertrags zur Kenntnis \
  gebracht und dem der Verkäufer zugestimmt hat, c) wie im Kaufvertrag bestimmt mit sämtlichem \
  Zubehör und Anleitungen, einschließlich Montage- oder Installationsanleitungen, geliefert werden \
  und d) wie im Kaufvertrag bestimmt Aktualisierungen erhalten."

def art7_1_a : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 1 Buchst. a"
  "für die Zwecke geeignet sein, für die Waren derselben Art in der Regel gebraucht werden, \
  gegebenenfalls unter Berücksichtigung des bestehenden Unionsrechts und nationalen Rechts, \
  technischer Normen oder — in Ermangelung solcher technischer Normen — anwendbarer \
  sektorspezifischer Verhaltenskodizes,"

def art7_1_b : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 1 Buchst. b"
  "soweit anwendbar, der Qualität und der Beschreibung einer Probe oder eines Musters entsprechen, \
  das der Verkäufer dem Verbraucher vor Vertragsschluss zur Verfügung gestellt hat,"

def art7_1_c : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 1 Buchst. c"
  "soweit anwendbar, mit solchem Zubehör einschließlich Verpackung, Montage- oder \
  Installationsanleitungen und anderen Anleitungen geliefert werden, deren Erhalt der Verbraucher \
  vernünftigerweise erwarten kann, und"

def art7_1_d : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 1 Buchst. d"
  "hinsichtlich ihrer Menge, Qualität und sonstigen Merkmale — einschließlich ihrer Haltbarkeit, \
  Reparierbarkeit, Funktionalität, Kompatibilität und Sicherheit — dem entsprechen, was bei Waren \
  der gleichen Art üblich ist und was der Verbraucher in Anbetracht der Art der Waren und unter \
  Berücksichtigung öffentlicher Erklärungen, die von dem Verkäufer oder im Auftrag des Verkäufers \
  oder einer anderen Person in vorhergehenden Gliedern der Vertragskette einschließlich des \
  Herstellers, insbesondere in der Werbung oder auf dem Etikett, abgegeben wurden, vernünftigerweise \
  erwarten kann."

def art7_2 : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 2"
  "Der Verkäufer ist durch die in Absatz 1 Buchstabe d genannten öffentlichen Erklärungen nicht \
  gebunden, wenn er nachweisen kann, dass a) er die betreffende öffentliche Erklärung nicht kannte \
  und vernünftigerweise nicht kennen konnte, b) die betreffende öffentliche Erklärung bis zum \
  Zeitpunkt des Vertragsschlusses in derselben oder einer vergleichbaren Weise wie jener, in der \
  sie abgegeben wurde, berichtigt worden ist, oder c) die Kaufentscheidung nicht durch die \
  öffentliche Erklärung beeinflusst worden sein konnte."

def art7_3 : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 3"
  "Im Falle von Waren mit digitalen Elementen sorgt der Verkäufer dafür, dass der Verbraucher über \
  Aktualisierungen, einschließlich Sicherheitsaktualisierungen, die für den Erhalt der \
  Vertragsmäßigkeit dieser Waren erforderlich sind, informiert wird und solche erhält a) während \
  des Zeitraums, den der Verbraucher aufgrund der Art und des Zwecks der Waren und der digitalen \
  Elemente und unter Berücksichtigung der Umstände und der Art des Vertrags vernünftigerweise \
  erwarten kann, wenn im Kaufvertrag die einmalige Bereitstellung des digitalen Inhalts oder der \
  digitalen Dienstleistung vorgesehen ist, oder b) während des gesamten in Artikel 10 Absatz 2 oder \
  Absatz 5 genannten Zeitraums, wenn im Kaufvertrag die fortlaufende Bereitstellung des digitalen \
  Inhalts oder der digitalen Dienstleistung über einen Zeitraum vorgesehen ist."

def art7_4 : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 4"
  "Unterlässt es der Verbraucher Aktualisierungen, die er gemäß Absatz 3 erhalten hat, innerhalb \
  einer angemessenen Frist zu installieren, haftet der Verkäufer nicht für eine etwaige \
  Vertragswidrigkeit, die allein auf das Fehlen der entsprechenden Aktualisierung zurückzuführen \
  ist, sofern a) der Verkäufer den Verbraucher über die Verfügbarkeit der Aktualisierung und \
  darüber, welche Folgen es hat, wenn der Verbraucher diese nicht installiert, informiert hat und \
  b) die Tatsache, dass der Verbraucher die Aktualisierung nicht oder unsachgemäß installiert hat, \
  nicht auf eine mangelhafte dem Verbraucher bereitgestellte Installationsanleitung zurückzuführen \
  ist."

def art7_5 : Zitat := zitat "02019L0771-20260731" "Art. 7 Abs. 5"
  "Es liegt keine Vertragswidrigkeit im Sinne der Absätze 1 oder 3 vor, wenn der Verbraucher zum \
  Zeitpunkt des Abschlusses des Kaufvertrags eigens darüber in Kenntnis gesetzt wurde, dass ein \
  bestimmtes Merkmal der Waren von den in den Absätzen 1 und 3 vorgesehenen objektiven \
  Anforderungen an die Vertragsmäßigkeit abweicht, und er bei Abschluss des Kaufvertrags dieser \
  Abweichung ausdrücklich und gesondert zugestimmt hat."

def art8_montage : Zitat := zitat "02019L0771-20260731" "Art. 8"
  "Jede Vertragswidrigkeit, die durch die unsachgemäße Montage oder Installierung der Waren \
  verursacht wird, ist als Vertragswidrigkeit der Waren anzusehen, wenn a) die Montage oder \
  Installierung Teil des Kaufvertrags ist und vom Verkäufer oder unter seiner Verantwortung \
  vorgenommen wurde oder b) die vom Verbraucher vorzunehmende Montage oder Installierung von diesem \
  getätigt wurde und die unsachgemäße Montage oder Installierung auf einen Mangel in der vom \
  Verkäufer oder, im Falle von Waren mit digitalen Elementen, vom Verkäufer oder vom Anbieter der \
  digitalen Inhalte oder digitalen Dienstleistungen mitgelieferten Anleitung zurückzuführen ist."

def art9_rechteDritter : Zitat := zitat "02019L0771-20260731" "Art. 9"
  "Wenn eine Beschränkung, die sich aus einer Verletzung von Rechten Dritter, insbesondere von \
  Rechten des geistigen Eigentums, ergibt, die Nutzung der Waren im Sinne der Artikel 6 und 7 \
  verhindert oder einschränkt, stellen die Mitgliedstaaten sicher, dass der Verbraucher Anspruch \
  auf die Abhilfen bei Vertragswidrigkeit gemäß Artikel 13 hat, es sei denn, im nationalen Recht \
  ist die Nichtigkeit oder Auflösung des Kaufvertrags für solche Fälle vorgesehen."

def art24_2 : Zitat := zitat "02019L0771-20260731" "Art. 24 Abs. 2"
  "Die Bestimmungen dieser Richtlinie gelten nicht für vor dem 1. Januar 2022 geschlossene \
  Verträge."

def r2r_art21_uebergang : Zitat := zitat "32024L1799" "Art. 21"
  "Artikel 16 dieser Richtlinie gilt nicht für Kaufverträge, die vor dem 31. Juli 2026 geschlossen \
  wurden."

def r2r_erwg44_uebergang : Zitat := zitat "32024L1799" "ErwG 44"
  "Die Änderung der Richtlinie (EU) 2019/771 sollte nur für Kaufverträge gelten, die nach dem \
  31. Juli 2026 geschlossen werden, um Rechtssicherheit zu gewährleisten und den Verkäufern \
  ausreichend Zeit zu geben, sich an die geänderten Abhilfen einer Reparatur und eines Ersatzes \
  anzupassen."

/-! ## Grundtypen und Lesarten -/

/-- Art des Vertragsgegenstands im Sinne der Art. 2 Nr. 5 und Art. 3 Abs. 2–5. -/
inductive VertragsGegenstand where
  /-- Gewöhnliche bewegliche körperliche Sache (auch noch herzustellend nach Art. 3 Abs. 2). -/
  | beweglicheSache (nochHerzustellen : Bool)
  /-- Wasser, Gas oder Strom (Ware nur bei begrenztem Volumen / bestimmter Menge, Art. 2 Nr. 5 a). -/
  | wasserGasStrom (begrenztesVolumenOderMenge : Bool)
  /-- Ware mit digitalen Elementen (Art. 2 Nr. 5 Buchst. b i. V. m. Art. 3 Abs. 3):
      * `imKaufvertragEnthalten = some true`: eindeutig Bestandteil des Kaufvertrags;
      * `some false`: eindeutig separater Vertrag (unterfällt RL (EU) 2019/770 für das digitale Element);
      * `none`: Zweifelsfall → gesetzliche Vermutung des Art. 3 Abs. 3 Satz 3 zugunsten des Kaufvertrags! -/
  | wareMitDigitalenElementen (imKaufvertragEnthalten : Option Bool) (bereitgestelltDurchDritten : Bool)
  /-- Reiner Vertrag über digitale Inhalte oder digitale Dienstleistungen (Art. 3 Abs. 3 Satz 1). -/
  | getrennteDigitaleInhalteOderDienste
  /-- Körperlicher Datenträger, der lediglich als Träger digitaler Inhalte dient (Art. 3 Abs. 4 a). -/
  | blosserKoerperlicherDatentraeger
  /-- Ware aus Zwangsvollstreckungs- oder anderen gerichtlichen Maßnahmen (Art. 3 Abs. 4 b). -/
  | zwangsvollstreckungOderGerichtlich
  /-- Gebrauchte Ware in einer öffentlichen Versteigerung (Art. 3 Abs. 5 Buchst. a und UAbs. 2). -/
  | gebrauchteWareOeffentlicheVersteigerung (klareInfoLeichtVerfuegbar : Bool)
  /-- Lebendes Tier (Art. 3 Abs. 5 Buchst. b). -/
  | lebendesTier
deriving DecidableEq, Repr

/-- Mitgliedstaatliche Ausübung der Bereichsausnahme-Optionen nach Art. 3 Abs. 5. -/
structure OptionenArt3Abs5 where
  schliesstGebrauchteOeffentlicheVersteigerungAus : Bool
  schliesstLebendeTiereAus : Bool
deriving DecidableEq, Repr

/-- Lesart zum Anwendungsstichtag der R2R-Änderungen an der RL (EU) 2019/771 (Art. 16 RL (EU)
    2024/1799):
    * `art21Operativ`: **Rechtlich verbindlicher** operativer Normtext des Art. 21 RL (EU)
      2024/1799 („gilt nicht für Kaufverträge, die vor dem 31. Juli 2026 geschlossen wurden“ → gilt
      ab `20260731`).
    * `erwg44NachStichtag`: **Unverbindlicher Erwägungsgrund** — abweichender Wortlaut von ErwG 44
      RL (EU) 2024/1799 („nur für Kaufverträge ..., die nach dem 31. Juli 2026 geschlossen werden“
      → erst ab `20260801`). Erwägungsgründe entfalten nach ständiger EuGH-Rechtsprechung keine
      eigenständige Bindungswirkung gegenüber dem eindeutigen verfügenden Teil (Art. 21); die
      Variante dient ausschließlich der Dokumentation dieser redaktionellen 1-Tages-Divergenz. -/
inductive LesartStichtagR2R where
  /-- Verbindlicher operativer Normtext (Art. 21 RL (EU) 2024/1799). -/
  | art21Operativ
  /-- Unverbindlicher Erwägungsgrund (ErwG 44 RL (EU) 2024/1799); nachrangig gegenüber Art. 21. -/
  | erwg44NachStichtag
deriving DecidableEq, Repr

/-- Gelten die R2R-Änderungen (Art. 16 RL (EU) 2024/1799) für einen am Datum `vertragsschluss`
    geschlossenen Kaufvertrag? -/
def r2rAenderungAnwendbar (lesart : LesartStichtagR2R) (vertragsschluss : DatumZahl) : Bool :=
  match lesart with
  | .art21Operativ => vertragsschluss ≥ stichtagR2RAenderung
  | .erwg44NachStichtag => vertragsschluss > stichtagR2RAenderung

/-! ## Art. 3 und Art. 24: Anwendungsbereich -/

/-- Sachverhalt zur Prüfung des Anwendungsbereichs nach Art. 2, Art. 3 und Art. 24 Abs. 2. -/
structure GeltungsLage where
  vertragsschluss : DatumZahl
  istVerbraucher : Bool
  istVerkaeufer : Bool
  gegenstand : VertragsGegenstand
  msOptionen : OptionenArt3Abs5
deriving DecidableEq, Repr

/-- Art. 2 Nr. 1–5, Art. 3 Abs. 1–5 und Art. 24 Abs. 2: Fällt der **Kaufvertrag über die Ware**
    in den Anwendungsbereich der RL (EU) 2019/771?
    * Vor dem 1. Januar 2022 (`< 20220101`) unanwendbar (Art. 24 Abs. 2).
    * Nur B2C-Verträge (Art. 3 Abs. 1).
    * Bei `wareMitDigitalenElementen`: Der Kaufvertrag über die Ware selbst fällt stets unter die
      RL (EU) 2019/771 (`.ja`), auch wenn der enthaltene oder verbundene digitale Inhalt/Dienst
      eindeutig Gegenstand eines getrennten Vertrags ist (`imKaufvertragEnthalten = some false`).
      Ob zusätzlich das *digitale Element* selbst von der RL (EU) 2019/771 (statt von RL (EU)
      2019/770) erfasst ist, prüft gesondert `digitalesElementErfasstArt3Abs3`.
    * Bei `gebrauchteWareOeffentlicheVersteigerung`: Selbst wenn der Mitgliedstaat die Ausnahme
      nach Art. 3 Abs. 5 Buchst. a nutzt, greift der Ausschluss nach UAbs. 2 nur, wenn klare und
      umfassende Informationen leicht verfügbar gemacht wurden (`klareInfoLeichtVerfuegbar = true`). -/
def giltWarenkaufRL (lage : GeltungsLage) : Ergebnis :=
  if lage.vertragsschluss < stichtagWarenkauf || !lage.istVerbraucher || !lage.istVerkaeufer then
    .nein
  else match lage.gegenstand with
    | .beweglicheSache _ => .ja
    | .wasserGasStrom begrenzt => if begrenzt then .ja else .nein
    | .wareMitDigitalenElementen _ _ => .ja
    | .getrennteDigitaleInhalteOderDienste => .nein
    | .blosserKoerperlicherDatentraeger => .nein
    | .zwangsvollstreckungOderGerichtlich => .nein
    | .gebrauchteWareOeffentlicheVersteigerung infoVerfuegbar =>
      if lage.msOptionen.schliesstGebrauchteOeffentlicheVersteigerungAus && infoVerfuegbar then
        .nein
      else
        .ja
    | .lebendesTier =>
      if lage.msOptionen.schliesstLebendeTiereAus then .nein else .ja

/-- Art. 3 Abs. 3 Satz 2 und 3: Erstreckt sich der Anwendungsbereich der RL (EU) 2019/771 bei
    einer Ware mit digitalen Elementen (Art. 2 Nr. 5 Buchst. b) auch auf den enthaltenen oder
    verbundenen digitalen Inhalt bzw. die digitale Dienstleistung?
    * `some true`: eindeutig gemäß dem Kaufvertrag bereitgestellt → `.ja`.
    * `none`: Zweifelsfall → gesetzliche Vermutung des Art. 3 Abs. 3 Satz 3 zugunsten des
      Kaufvertrags (`.ja`, unabhängig davon, ob ein Dritter bereitstellt).
    * `some false`: eindeutig getrennt vom Kaufvertrag bereitgestellt → `.nein` (der getrennte
      Vertrag über den digitalen Inhalt/Dienst unterfällt RL (EU) 2019/770; der Kaufvertrag über
      die Ware selbst bleibt über `giltWarenkaufRL` erfasst). -/
def digitalesElementErfasstArt3Abs3 (lage : GeltungsLage) : Ergebnis :=
  if lage.vertragsschluss < stichtagWarenkauf || !lage.istVerbraucher || !lage.istVerkaeufer then
    .nein
  else match lage.gegenstand with
    | .wareMitDigitalenElementen imKaufvertrag _ =>
      match imKaufvertrag with
      | some false => .nein
      | some true => .ja
      | none => .ja  -- Zweifelsvermutung nach Art. 3 Abs. 3 Satz 3
    | _ => .nein

/-- Art. 3 Abs. 7 Satz 1: Ist eine nationale Regelung zulässig, die dem Verbraucher eine spezielle
    Abhilfemaßnahme („short-term right to reject“) gewährt, wenn die Vertragswidrigkeit innerhalb
    von `fristTage` Tagen nach Lieferung offenbar wird?
    Zulässig nur für einen positiven Zeitraum bis höchstens 30 Tage (`0 < fristTage ∧ fristTage ≤ 30`;
    bei `0` Tagen liegt kein Zeitraum nach der Lieferung vor → `.nein`). -/
def kurzfristigesAbhilferechtZulaessig (fristTage : Nat) : Ergebnis :=
  if 0 < fristTage && fristTage ≤ 30 then .ja else .nein

/-! ## Art. 4: Grad der Harmonisierung -/

/-- Regelungsgegenstand einer von der Richtlinie abweichenden nationalen Vorschrift im Rahmen der
    Vollharmonisierung nach Art. 4. -/
inductive NationaleAbweichungArt4 where
  /-- Ausdrückliche Öffnungsklausel der Richtlinie (z. B. Art. 3 Abs. 5/7, Art. 9, Art. 10 Abs. 3–6,
      Art. 11 Abs. 2, Art. 12, Art. 13 Abs. 6–7, Art. 16 Abs. 3 UAbs. 2, Art. 17 Abs. 4). -/
  | durchOeffnungsklauselGedeckt
  /-- Nicht harmonisierter Bereich des allgemeinen Vertragsrechts oder Schadensersatz (Art. 3 Abs. 6). -/
  | allgemeinesVertragsrechtOderSchadensersatz
  /-- Strengere nationale Vorschrift ohne Öffnungsklausel (z. B. Verbot des Art. 7 Abs. 5 oder
      zwingende Verbraucherauswahl zwischen Rücktritt und Nachbesserung über 30 Tage hinaus). -/
  | strengereVorschriftOhneOeffnung
  /-- Weniger strenge nationale Vorschrift ohne Öffnungsklausel (z. B. Verkürzung der
      Mindesthaftung für Neuwaren unter 2 Jahre). -/
  | wenigerStrengeVorschriftOhneOeffnung
deriving DecidableEq, Repr

/-- Art. 4 i. V. m. Art. 3 Abs. 6: Darf ein Mitgliedstaat eine abweichende nationale Vorschrift
    aufrechterhalten oder einführen? -/
def nationaleAbweichungZulaessig (a : NationaleAbweichungArt4) : Ergebnis :=
  match a with
  | .durchOeffnungsklauselGedeckt => .ja
  | .allgemeinesVertragsrechtOderSchadensersatz => .ja
  | .strengereVorschriftOhneOeffnung => .nein
  | .wenigerStrengeVorschriftOhneOeffnung => .nein

/-! ## Art. 5–7: Subjektive und objektive Anforderungen an die Vertragsmäßigkeit -/

/-- Hilfsfunktion: Verknüpfung zweier `Option Bool`-Prüfungen als Konjunktion (ist eine Voraussetzung
    sicher `false`, scheitert das Gesamtergebnis sofort; andernfalls bei Unsicherheit `none`). -/
def optAnd (a b : Option Bool) : Option Bool :=
  match a, b with
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- Art. 6 Buchst. a–d: Subjektive Anforderungen an die Vertragsmäßigkeit. -/
structure SubjektiveLageArt6 where
  /-- Buchst. a: Beschreibung, Art, Menge, Qualität, Funktionalität, Kompatibilität,
      Interoperabilität und sonstige vertragliche Merkmale erfüllt? -/
  vertraglicheMerkmaleErfuellt : Option Bool
  /-- Buchst. b: Vom Verbraucher spätestens bei Vertragsschluss mitgeteilter besonderer Zweck mit
      Zustimmung des Verkäufers? Wenn `false`, ist Buchst. b nicht einschlägig. -/
  besondererZweckVereinbart : Bool
  /-- Buchst. b: Eignung für den vereinbarten besonderen Zweck? -/
  fuerBesonderenZweckGeeignet : Option Bool
  /-- Buchst. c: Vertragliches Zubehör und Anleitungen geliefert? -/
  vertraglichesZubehoerGeliefert : Option Bool
  /-- Buchst. d: Vertraglich bestimmte Aktualisierungen geliefert? -/
  vertraglicheAktualisierungenGeliefert : Option Bool
deriving DecidableEq, Repr

/-- Art. 6: Erfüllt die Ware die subjektiven Anforderungen an die Vertragsmäßigkeit? -/
def subjektivVertragsgemaessArt6 (s : SubjektiveLageArt6) : Ergebnis :=
  let bPruef := if s.besondererZweckVereinbart then s.fuerBesonderenZweckGeeignet else some true
  match optAnd (optAnd s.vertraglicheMerkmaleErfuellt bPruef)
               (optAnd s.vertraglichesZubehoerGeliefert s.vertraglicheAktualisierungenGeliefert) with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Art. 7 Abs. 2 Buchst. a–c: Sachverhalt zur Bindung des Verkäufers an eine öffentliche
    Erklärung (Werbung, Etikett des Herstellers oder eines vorhergehenden Glieds der Vertragskette). -/
structure OeffentlicheErklaerungLage where
  /-- War die öffentliche Erklärung abgegeben und weicht die Ware davon ab? -/
  abweichungVonErklaerung : Bool
  /-- Buchst. a: Verkäufer beweist Unkenntnis und fehlendes Kennenmüssen. -/
  nichtGekanntUndNichtKennenKoennen : Option Bool
  /-- Buchst. b: Verkäufer beweist gleichwertige Berichtigung bis zum Vertragsschluss. -/
  rechtzeitigBerichtigt : Option Bool
  /-- Buchst. c: Verkäufer beweist, dass die Kaufentscheidung nicht beeinflusst worden sein konnte. -/
  kaufentscheidungNichtBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 2: Ist der Verkäufer durch eine öffentliche Erklärung aus der Vertragskette
    gebunden (`.ja` = gebunden; `.nein` = Entlastung nach Buchst. a, b oder c bewiesen;
    `.offen` = Beweis der Entlastungsgründe unklar)? -/
def durchOeffentlicheErklaerungGebunden (e : OeffentlicheErklaerungLage) : Ergebnis :=
  if !e.abweichungVonErklaerung then .nein
  else if e.nichtGekanntUndNichtKennenKoennen == some true ||
          e.rechtzeitigBerichtigt == some true ||
          e.kaufentscheidungNichtBeeinflusst == some true then
    .nein
  else if e.nichtGekanntUndNichtKennenKoennen == some false &&
          e.rechtzeitigBerichtigt == some false &&
          e.kaufentscheidungNichtBeeinflusst == some false then
    .ja
  else
    .offen

/-- Art. 7 Abs. 3: Art der Bereitstellung der digitalen Elemente bei Waren mit digitalen Elementen. -/
inductive DigitaleBereitstellungArt where
  /-- Keine Ware mit digitalen Elementen. -/
  | keineDigitalenElemente
  /-- Buchst. a: Einmalige Bereitstellung — maßgeblich ist der vernünftigerweise erwartbare
      Zeitraum (`imErwartbarenZeitraum`). -/
  | einmalig (imErwartbarenZeitraum : Option Bool)
  /-- Buchst. b: Fortlaufende Bereitstellung über `vertraglicheDauerMonate` Monate —
      Aktualisierungspflicht mindestens während `max 24 vertraglicheDauerMonate` Monaten
      (bzw. national längerer Frist nach Art. 10 Abs. 3/5), hier geprüft am Monat `monatSeitLieferung`. -/
  | fortlaufend (vertraglicheDauerMonate : Nat) (nationaleMindestfristMonate : Nat)
      (monatSeitLieferung : Nat)
deriving DecidableEq, Repr

/-- Art. 7 Abs. 3 Buchst. b i. V. m. Art. 10 Abs. 2 und 5: Mindestdauer der Aktualisierungspflicht
    bei fortlaufender Bereitstellung digitaler Elemente in Monaten (stets mindestens 24 Monate,
    mindestens die vertragliche Bereitstellungsdauer und mindestens eine längere nationale Frist). -/
def aktualisierungsPflichtDauerFortlaufendMonate (vertraglicheDauerMonate nationaleMindestfristMonate : Nat) :
    Nat :=
  Nat.max (Nat.max 24 vertraglicheDauerMonate) nationaleMindestfristMonate

/-- Art. 7 Abs. 3: Besteht im geprüften Zeitpunkt eine objektive Aktualisierungspflicht des
    Verkäufers (einschließlich Sicherheitsaktualisierungen)? -/
def aktualisierungsPflichtBestehtArt7Abs3 (art : DigitaleBereitstellungArt) : Ergebnis :=
  match art with
  | .keineDigitalenElemente => .nein
  | .einmalig imErwartbarenZeitraum =>
    match imErwartbarenZeitraum with
    | some true => .ja
    | some false => .nein
    | none => .offen
  | .fortlaufend vertragsDauer natFrist monat =>
    if monat ≤ aktualisierungsPflichtDauerFortlaufendMonate vertragsDauer natFrist then
      .ja
    else
      .nein

/-- Art. 7 Abs. 4: Haftungsbefreiung des Verkäufers bei unterlassener Update-Installation durch den
    Verbraucher. -/
structure UpdateUnterlassungLageArt7Abs4 where
  /-- Aktualisierung gemäß Abs. 3 bereitgestellt und vom Verbraucher nicht binnen angemessener
      Frist installiert? -/
  nichtBinnenAngemessenerFristInstalliert : Option Bool
  /-- Ist die Vertragswidrigkeit *allein* auf das Fehlen dieser Aktualisierung zurückzuführen? -/
  alleinAufFehlenZurueckzufuehren : Option Bool
  /-- Buchst. a: Verkäufer hat über Verfügbarkeit *und* Folgen der Nichtinstallation informiert? -/
  ueberVerfuegbarkeitUndFolgenInformiert : Bool
  /-- Buchst. b: Nicht- oder Fehlinstallation beruht *nicht* auf mangelhafter Installationsanleitung? -/
  anleitungMangelfrei : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 4: Ist der Verkäufer von der Haftung für eine durch das fehlende Update
    entstandene Vertragswidrigkeit befreit?
    Nur `.ja`, wenn sämtliche kumulativen Schutzvoraussetzungen (angemessene Frist versäumt,
    alleinige Kausalität, Information über Verfügbarkeit und Folgen nach Buchst. a sowie
    mangelfreie Installationsanleitung nach Buchst. b) feststehen. -/
def verkaeuferHaftungsfreiWegenUpdateUnterlassung (u : UpdateUnterlassungLageArt7Abs4) : Ergebnis :=
  if !u.ueberVerfuegbarkeitUndFolgenInformiert then .nein
  else match optAnd (optAnd u.nichtBinnenAngemessenerFristInstalliert u.alleinAufFehlenZurueckzufuehren)
                    u.anleitungMangelfrei with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Bestimmtes objektives Merkmal im Sinne des Art. 7 Abs. 1 und Abs. 3, für das nach Art. 7
    Abs. 5 gesondert eine Abweichung vereinbart werden kann („dass ein bestimmtes Merkmal der
    Waren von den in den Absätzen 1 und 3 vorgesehenen objektiven Anforderungen an die
    Vertragsmäßigkeit abweicht“). Eine wirksame Vereinbarung nach Art. 7 Abs. 5 befreit
    *ausschließlich* hinsichtlich des konkret bezeichneten Merkmals; alle übrigen objektiven
    Anforderungen (Abs. 1 und Abs. 3) sowie Art. 6 (subjektive Anforderungen) und Art. 8 (Montage)
    bleiben vollständig verbindlich. -/
inductive ObjektivesMerkmalArt7 where
  /-- Art. 7 Abs. 1 Buchst. a: Eignung für gewöhnliche Verwendungszwecke. -/
  | gewoehnlicheEignung
  /-- Art. 7 Abs. 1 Buchst. b: Übereinstimmung mit Probe oder Muster. -/
  | probeOderMuster
  /-- Art. 7 Abs. 1 Buchst. c: Erwartbares Zubehör, Verpackung und Anleitungen. -/
  | erwartbaresZubehoer
  /-- Art. 7 Abs. 1 Buchst. d: Übliche Menge, Qualität, Haltbarkeit, Funktionalität, Kompatibilität,
      Sicherheit. -/
  | ueblicheQualitaetUndHaltbarkeit
  /-- Art. 7 Abs. 1 Buchst. d (R2R): Übliche Reparierbarkeit. -/
  | ueblicheReparierbarkeit
  /-- Art. 7 Abs. 1 Buchst. d i. V. m. Abs. 2: Öffentliche Erklärungen in der Vertragskette. -/
  | oeffentlicheErklaerung
  /-- Art. 7 Abs. 3: Objektive Aktualisierungspflicht bei Waren mit digitalen Elementen. -/
  | aktualisierungspflichtAbs3
deriving DecidableEq, Repr

/-- Art. 7 Abs. 5: Wirksamkeit einer **merkmalsbezogenen** Abweichungsvereinbarung von einem
    bestimmten objektiven Merkmal (Abs. 1 oder Abs. 3). -/
structure AbweichungsVereinbarungArt7Abs5 where
  /-- Konkretes objektives Merkmal (Art. 7 Abs. 1 oder Abs. 3), auf das sich die Abweichung
      beschränkt („ein bestimmtes Merkmal“). -/
  merkmal : ObjektivesMerkmalArt7
  /-- Wurde der Verbraucher zum Zeitpunkt des Vertragsschlusses *eigens* darüber in Kenntnis
      gesetzt, dass dieses bestimmte Merkmal von Abs. 1 oder Abs. 3 abweicht? -/
  eigensInKenntnisGesetztBeiVertragsschluss : Bool
  /-- Hat der Verbraucher dieser konkreten Abweichung bei Vertragsschluss *ausdrücklich*
      zugestimmt? -/
  ausdruecklichZugestimmt : Bool
  /-- Hat der Verbraucher dieser Abweichung *gesondert* zugestimmt (nicht bloß über allgemeine
      Vertragsbedingungen / pauschale Zustimmung)? -/
  gesondertZugestimmt : Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 5: Erfüllt die Vereinbarung die drei kumulativen Wirksamkeitshürden (eigene
    Inkenntnissetzung, ausdrückliche und gesonderte Zustimmung bei Vertragsschluss)? -/
def abweichungNachArt7Abs5Wirksam (v : AbweichungsVereinbarungArt7Abs5) : Bool :=
  v.eigensInKenntnisGesetztBeiVertragsschluss &&
  v.ausdruecklichZugestimmt &&
  v.gesondertZugestimmt

/-- Art. 7 Abs. 5: Liegt in `vereinbarungen` eine wirksame Abweichungsvereinbarung vor, die sich
    gezielt auf genau das bestimmte Merkmal `m` bezieht? -/
def merkmalNachArt7Abs5Abbedungen (vereinbarungen : List AbweichungsVereinbarungArt7Abs5)
    (m : ObjektivesMerkmalArt7) : Bool :=
  vereinbarungen.any (fun v => v.merkmal == m && abweichungNachArt7Abs5Wirksam v)

/-- Art. 7 Abs. 1 bis 5: Gesamtlage der objektiven Vertragsmäßigkeit (einschließlich
    R2R-Merkmal „Reparierbarkeit“ in Abs. 1 Buchst. d ab dem 31. Juli 2026 und strikt
    merkmalsbezogener Abweichungsvereinbarungen nach Abs. 5). -/
structure ObjektiveLageArt7 where
  vertragsschluss : DatumZahl
  lesartR2R : LesartStichtagR2R
  /-- Abs. 1 Buchst. a: Eignung für gewöhnliche Verwendungszwecke. -/
  gewoehnlicheEignung : Option Bool
  /-- Abs. 1 Buchst. b: Übereinstimmung mit Probe oder Muster (falls anwendbar; sonst `some true`). -/
  probeOderMusterErfuellt : Option Bool
  /-- Abs. 1 Buchst. c: Erwartbares Zubehör, Verpackung und Anleitungen geliefert. -/
  erwartbaresZubehoerGeliefert : Option Bool
  /-- Abs. 1 Buchst. d: Übliche Menge, Qualität, Haltbarkeit, Funktionalität, Kompatibilität,
      Sicherheit. -/
  ueblicheQualitaetUndHaltbarkeit : Option Bool
  /-- Abs. 1 Buchst. d (i. d. F. Art. 16 Nr. 1 RL (EU) 2024/1799): Übliche Reparierbarkeit
      (ab 31. Juli 2026 ausdrückliches gesetzliches Kriterium; davor im Rahmen der offenen
      Formulierung „sonstigen Merkmale — einschließlich ...“ nicht pauschal ausgeschlossen,
      sondern bei Fehlen `.offen`). -/
  ueblicheReparierbarkeit : Option Bool
  /-- Abs. 1 Buchst. d i. V. m. Abs. 2: Abweichung von bindenden öffentlichen Erklärungen. -/
  oeffentlicheErklaerung : OeffentlicheErklaerungLage
  /-- Abs. 3: Besteht eine Aktualisierungspflicht und wurden erforderliche Updates erbracht? -/
  digitaleBereitstellung : DigitaleBereitstellungArt
  aktualisierungErbracht : Option Bool
  /-- Abs. 4: Hat der Verbraucher ein bereitgestelltes Update schuldhaft nicht installiert? -/
  updateUnterlassung : Option UpdateUnterlassungLageArt7Abs4
  /-- Abs. 5: Merkmalsbezogene Abweichungsvereinbarungen; jede wirksame Vereinbarung schließt
      eine Vertragswidrigkeit *ausschließlich* hinsichtlich ihres jeweiligen `merkmal` aus. -/
  abweichungsVereinbarungen : List AbweichungsVereinbarungArt7Abs5
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1 bis 5: Erfüllt die Ware die objektiven Anforderungen an die Vertragsmäßigkeit?
    * Jedes einzelne objektive Merkmal (Abs. 1 Buchst. a–d, Reparierbarkeit, öffentliche
      Erklärungen, Aktualisierungspflicht nach Abs. 3) wird gesondert geprüft und nur dann wegen
      Art. 7 Abs. 5 freigestellt, wenn eine wirksame Abweichungsvereinbarung *gerade für dieses
      bestimmte Merkmal* vorliegt.
    * Vor dem R2R-Stichtag (31. Juli 2026) führt eine fehlende übliche Reparierbarkeit
      (`ueblicheReparierbarkeit = some false`) mangels ausdrücklicher gesetzlicher Nennung nicht
      zwingend zu `.nein`, wegen der offenen Aufzählung „sonstigen Merkmale — einschließlich ...“
      in Art. 7 Abs. 1 Buchst. d a. F. aber auch nicht pauschal zu `.ja`, sondern zu `.offen`
      (sofern das Merkmal nicht wirksam nach Abs. 5 abbedungen wurde). -/
def objektivVertragsgemaessArt7 (o : ObjektiveLageArt7) : Ergebnis :=
  let abbedungen := merkmalNachArt7Abs5Abbedungen o.abweichungsVereinbarungen
  let eignungOk : Option Bool :=
    if abbedungen .gewoehnlicheEignung then some true else o.gewoehnlicheEignung
  let probeOk : Option Bool :=
    if abbedungen .probeOderMuster then some true else o.probeOderMusterErfuellt
  let zubehoerOk : Option Bool :=
    if abbedungen .erwartbaresZubehoer then some true else o.erwartbaresZubehoerGeliefert
  let qualitaetOk : Option Bool :=
    if abbedungen .ueblicheQualitaetUndHaltbarkeit then some true else o.ueblicheQualitaetUndHaltbarkeit
  let repPruef : Option Bool :=
    if abbedungen .ueblicheReparierbarkeit then some true
    else if r2rAenderungAnwendbar o.lesartR2R o.vertragsschluss then o.ueblicheReparierbarkeit
    else match o.ueblicheReparierbarkeit with
      | some true => some true
      | some false => none
      | none => none
  let erklaerungOk : Option Bool :=
    if abbedungen .oeffentlicheErklaerung then some true
    else match durchOeffentlicheErklaerungGebunden o.oeffentlicheErklaerung with
      | .nein => some true
      | .ja => some false
      | .offen => none
  let updateOk : Option Bool :=
    if abbedungen .aktualisierungspflichtAbs3 then some true
    else match aktualisierungsPflichtBestehtArt7Abs3 o.digitaleBereitstellung with
      | .nein => some true
      | .offen => if o.aktualisierungErbracht == some true then some true else none
      | .ja =>
        match o.aktualisierungErbracht with
        | some true => some true
        | some false =>
          match o.updateUnterlassung with
          | none => some false
          | some u =>
            match verkaeuferHaftungsfreiWegenUpdateUnterlassung u with
            | .ja => some true
            | .nein => some false
            | .offen => none
        | none => none
  let abs1 := optAnd (optAnd eignungOk probeOk)
                     (optAnd zubehoerOk (optAnd qualitaetOk repPruef))
  match optAnd (optAnd abs1 erklaerungOk) updateOk with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Art. 8: Unsachgemäße Montage oder Installierung -/

/-- Art. 8 Buchst. a und b: Sachverhalt zur Montage oder Installierung der Waren. -/
inductive MontageLageArt8 where
  /-- Keine Montage/Installierung oder mangelfreie Montage. -/
  | keineUnsachgemaesseMontage
  /-- Buchst. a: Montage/Installierung ist Teil des Kaufvertrags und erfolgte durch den Verkäufer
      oder unter dessen Verantwortung (mit verursachter Vertragswidrigkeit). -/
  | durchVerkaeuferAlsVertragsteil (verursachtVertragswidrigkeit : Bool)
  /-- Buchst. b: Vom Verbraucher vorgenommene Montage/Installierung; maßgeblich ist, ob der Mangel
      auf eine fehlerhafte Anleitung des Verkäufers oder (bei Waren mit digitalen Elementen) des
      Anbieters digitaler Inhalte/Dienstleistungen zurückzuführen ist. -/
  | durchVerbraucher (fehlerInAnleitungKausal : Option Bool)
deriving DecidableEq, Repr

/-- Art. 8: Ist die unsachgemäße Montage oder Installierung als Vertragswidrigkeit der Waren
    anzusehen (`.ja` = Vertragswidrigkeit liegt vor; `.nein` = kein Montagemangel im Sinne des
    Art. 8; `.offen` = Kausalität der Anleitung ungeklärt)? -/
def montageMangelNachArt8 (m : MontageLageArt8) : Ergebnis :=
  match m with
  | .keineUnsachgemaesseMontage => .nein
  | .durchVerkaeuferAlsVertragsteil verursacht => if verursacht then .ja else .nein
  | .durchVerbraucher kausal =>
    match kausal with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-! ## Art. 9: Rechte Dritter -/

/-- Mitgliedstaatliche Ausgestaltung bei Rechtsmängeln nach Art. 9:
    * `abhilfenArt13`: Regelfall — der Verbraucher hat Anspruch auf die Abhilfen nach Art. 13.
    * `nichtigkeitOderAufloesungNational`: Ausnahmefall nach Art. 9 Halbsatz 2 — das nationale Recht
      sieht Nichtigkeit oder Auflösung des Kaufvertrags vor. -/
inductive LesartRechteDritterArt9 where
  | abhilfenArt13
  | nichtigkeitOderAufloesungNational
deriving DecidableEq, Repr

/-- Art. 9: Hat der Verbraucher wegen einer Beschränkung aus der Verletzung von Rechten Dritter
    (insbesondere geistigen Eigentums) Anspruch auf die Abhilfen gemäß Art. 13? -/
def anspruchArt13BeiRechtenDritter (lesart : LesartRechteDritterArt9)
    (nutzungNachArt6Und7Eingeschraenkt : Option Bool) : Ergebnis :=
  match nutzungNachArt6Und7Eingeschraenkt with
  | some false => .nein
  | none => .offen
  | some true =>
    match lesart with
    | .abhilfenArt13 => .ja
    | .nichtigkeitOderAufloesungNational => .nein

/-! ## Art. 5: Gesamtprüfung Vertragsmäßigkeit (Art. 6, 7 und 8) -/

/-- Art. 5 i. V. m. Art. 6, 7 und 8: Liefert der Verkäufer eine vertragsgemäße Ware (unbeschadet
    Art. 9)? Eine Ware ist nur dann vertragsgemäß (`.ja`), wenn sie sowohl die subjektiven
    Anforderungen (Art. 6) als auch die objektiven Anforderungen (Art. 7) erfüllt und kein
    Montage- oder Installationsmangel nach Art. 8 vorliegt. -/
def wareVertragsgemaessArt5 (s : SubjektiveLageArt6) (o : ObjektiveLageArt7)
    (m : MontageLageArt8) : Ergebnis :=
  let sub := subjektivVertragsgemaessArt6 s
  let obj := objektivVertragsgemaessArt7 o
  let mon := montageMangelNachArt8 m
  if sub == .nein || obj == .nein || mon == .ja then .nein
  else if sub == .ja && obj == .ja && mon == .nein then .ja
  else .offen

/-! ## Grenzsätze und universelle Theoreme -/

/-- Beidseitige Stichtags- und Anwendungsbereichsgrenzen zu Art. 2, Art. 3 Abs. 1–5 und
    Art. 24 Abs. 2:
    * Zeitliche Grenze `20211231` (`.nein`) vs. `20220101` (`.ja`).
    * Waren mit digitalen Elementen: Zweifelsvermutung (`none` → `.ja`) auch bei Drittanbieter,
      hingegen getrennte digitale Inhalte (`.nein`) und bloße körperliche Datenträger (`.nein`).
    * Zwangsvollstreckung (`.nein`); Wasser/Gas/Strom nur bei begrenztem Volumen (`.ja` vs. `.nein`).
    * Öffentliche Versteigerung gebrauchter Waren (Art. 3 Abs. 5 a): Ausschluss greift nur bei
      leicht verfügbarer klarer Information (UAbs. 2). -/
theorem geltungsbereich_grenzen :
    let optAus : OptionenArt3Abs5 := ⟨true, true⟩
    let optKeine : OptionenArt3Abs5 := ⟨false, false⟩
    -- Zeitliche Grenze Art. 24 Abs. 2
    giltWarenkaufRL ⟨20211231, true, true, .beweglicheSache false, optKeine⟩ = .nein ∧
    giltWarenkaufRL ⟨20220101, true, true, .beweglicheSache false, optKeine⟩ = .ja ∧
    -- Werklieferungsvertrag (Art. 3 Abs. 2) und B2B/C2C-Grenze (Art. 3 Abs. 1)
    giltWarenkaufRL ⟨20260731, true, true, .beweglicheSache true, optKeine⟩ = .ja ∧
    giltWarenkaufRL ⟨20260731, false, true, .beweglicheSache false, optKeine⟩ = .nein ∧
    giltWarenkaufRL ⟨20260731, true, false, .beweglicheSache false, optKeine⟩ = .nein ∧
    -- Wasser/Gas/Strom (Art. 2 Nr. 5 Buchst. a)
    giltWarenkaufRL ⟨20260731, true, true, .wasserGasStrom true, optKeine⟩ = .ja ∧
    giltWarenkaufRL ⟨20260731, true, true, .wasserGasStrom false, optKeine⟩ = .nein ∧
    -- Waren mit digitalen Elementen vs. getrennte digitale Inhalte & Datenträger (Art. 3 Abs. 3–4)
    giltWarenkaufRL ⟨20260731, true, true, .wareMitDigitalenElementen none true, optKeine⟩ = .ja ∧
    giltWarenkaufRL ⟨20260731, true, true, .wareMitDigitalenElementen (some false) true, optKeine⟩ = .ja ∧
    digitalesElementErfasstArt3Abs3 ⟨20260731, true, true, .wareMitDigitalenElementen none true, optKeine⟩ = .ja ∧
    digitalesElementErfasstArt3Abs3 ⟨20260731, true, true, .wareMitDigitalenElementen (some true) false, optKeine⟩ = .ja ∧
    digitalesElementErfasstArt3Abs3 ⟨20260731, true, true, .wareMitDigitalenElementen (some false) true, optKeine⟩ = .nein ∧
    giltWarenkaufRL ⟨20260731, true, true, .getrennteDigitaleInhalteOderDienste, optKeine⟩ = .nein ∧
    giltWarenkaufRL ⟨20260731, true, true, .blosserKoerperlicherDatentraeger, optKeine⟩ = .nein ∧
    giltWarenkaufRL ⟨20260731, true, true, .zwangsvollstreckungOderGerichtlich, optKeine⟩ = .nein ∧
    -- Optionale Ausnahmen Art. 3 Abs. 5 inkl. Informationsvorbehalt in UAbs. 2
    giltWarenkaufRL ⟨20260731, true, true, .gebrauchteWareOeffentlicheVersteigerung true, optAus⟩ = .nein ∧
    giltWarenkaufRL ⟨20260731, true, true, .gebrauchteWareOeffentlicheVersteigerung false, optAus⟩ = .ja ∧
    giltWarenkaufRL ⟨20260731, true, true, .gebrauchteWareOeffentlicheVersteigerung true, optKeine⟩ = .ja ∧
    giltWarenkaufRL ⟨20260731, true, true, .lebendesTier, optAus⟩ = .nein ∧
    giltWarenkaufRL ⟨20260731, true, true, .lebendesTier, optKeine⟩ = .ja := by
  decide

/-- Universeller Satz zu Art. 3 Abs. 3 Satz 2 und 3:
    1. Bei Zweifeln (`none`), ob in Waren enthaltene oder verbundene digitale Inhalte/Dienstleistungen
       Bestandteil des Kaufvertrags sind, greift im B2C-Kaufvertrag ab dem 1. Januar 2022 unabhängig
       von Drittanbieterstellung und mitgliedstaatlichen Optionen stets die Vermutung zugunsten der
       Anwendbarkeit der Warenkaufrichtlinie — sowohl für den Kaufvertrag über die Ware als auch für
       das digitale Element selbst.
    2. Ist das digitale Element eindeutig Gegenstand eines getrennten Vertrags (`some false`), so
       ist nur das digitale Element von der Warenkaufrichtlinie ausgeschlossen (`.nein`), während der
       Kaufvertrag über die körperliche Ware selbst von der Warenkaufrichtlinie erfasst bleibt (`.ja`). -/
theorem art3_3_zweifelsvermutung_universell (d : DatumZahl) (drittanbieter : Bool)
    (opt : OptionenArt3Abs5) (hd : d ≥ stichtagWarenkauf) :
    giltWarenkaufRL ⟨d, true, true, .wareMitDigitalenElementen none drittanbieter, opt⟩ = .ja ∧
    digitalesElementErfasstArt3Abs3 ⟨d, true, true, .wareMitDigitalenElementen none drittanbieter, opt⟩ = .ja ∧
    giltWarenkaufRL ⟨d, true, true, .wareMitDigitalenElementen (some false) drittanbieter, opt⟩ = .ja ∧
    digitalesElementErfasstArt3Abs3 ⟨d, true, true, .wareMitDigitalenElementen (some false) drittanbieter, opt⟩ = .nein := by
  have hlt : ¬ d < stichtagWarenkauf := Nat.not_lt.mpr hd
  simp [giltWarenkaufRL, digitalesElementErfasstArt3Abs3, hlt]

/-- Universeller Satz zu Art. 3 Abs. 5 Buchst. a UAbs. 2: Ohne leicht verfügbare klare und
    umfassende Verbraucherinformation schließt selbst ein mitgliedstaatliches Opt-out die
    Warenkaufrichtlinie bei gebrauchten Waren in öffentlichen Versteigerungen nicht aus. -/
theorem art3_5_versteigerung_ohne_info_immer_erfasst (d : DatumZahl) (opt : OptionenArt3Abs5)
    (hd : d ≥ stichtagWarenkauf) :
    giltWarenkaufRL ⟨d, true, true, .gebrauchteWareOeffentlicheVersteigerung false, opt⟩ = .ja := by
  have hlt : ¬ d < stichtagWarenkauf := Nat.not_lt.mpr hd
  simp [giltWarenkaufRL, hlt]

/-- Beidseitige Grenze zu Art. 3 Abs. 7 Satz 1 (kurzfristiges Abhilferecht: `1` bis `30` Tage;
    `0` Tage und `31` Tage unzulässig) und Art. 4 (Vollharmonisierung). -/
theorem art3_7_und_art4_grenzen :
    kurzfristigesAbhilferechtZulaessig 0 = .nein ∧
    kurzfristigesAbhilferechtZulaessig 1 = .ja ∧
    kurzfristigesAbhilferechtZulaessig 30 = .ja ∧
    kurzfristigesAbhilferechtZulaessig 31 = .nein ∧
    nationaleAbweichungZulaessig .durchOeffnungsklauselGedeckt = .ja ∧
    nationaleAbweichungZulaessig .allgemeinesVertragsrechtOderSchadensersatz = .ja ∧
    nationaleAbweichungZulaessig .strengereVorschriftOhneOeffnung = .nein ∧
    nationaleAbweichungZulaessig .wenigerStrengeVorschriftOhneOeffnung = .nein := by
  decide

/-- Redaktionelle Stichtags-Divergenz zwischen dem **verbindlichen** operativen Art. 21 RL (EU)
    2024/1799 („vor dem 31. Juli 2026“ → `20260731` bereits erfasst) und dem **unverbindlichen**
    ErwG 44 RL (EU) 2024/1799 („nach dem 31. Juli 2026“ → `20260731` noch ausgeschlossen):
    exakte 1-Tages-Kollision am 31. Juli 2026 (`20260731`), beidseitig gerahmt durch `20260730`
    und `20260801`; maßgeblich bleibt rechtlich der operative Art. 21. -/
theorem r2r_stichtag_divergenz_20260731 :
    r2rAenderungAnwendbar .art21Operativ 20260730 = false ∧
    r2rAenderungAnwendbar .erwg44NachStichtag 20260730 = false ∧
    r2rAenderungAnwendbar .art21Operativ 20260731 = true ∧
    r2rAenderungAnwendbar .erwg44NachStichtag 20260731 = false ∧
    r2rAenderungAnwendbar .art21Operativ 20260801 = true ∧
    r2rAenderungAnwendbar .erwg44NachStichtag 20260801 = true := by
  decide

/-- Beidseitige Grenzen der Aktualisierungspflicht nach Art. 7 Abs. 3 (fortlaufend mindestens
    24 Monate bzw. längere Vertragsdauer) und der Haftungsbefreiung nach Art. 7 Abs. 4 sowie der
    merkmalsbezogenen Abweichungsvereinbarung nach Art. 7 Abs. 5. -/
theorem art7_updates_und_abweichung_grenzen :
    -- Fortlaufend 12 Monate Vertrag → dennoch 24 Monate gesetzliche Mindestdauer (Art. 7 Abs. 3 b)
    aktualisierungsPflichtBestehtArt7Abs3 (.fortlaufend 12 24 24) = .ja ∧
    aktualisierungsPflichtBestehtArt7Abs3 (.fortlaufend 12 24 25) = .nein ∧
    -- Fortlaufend 48 Monate Vertrag → 48 Monate Pflicht (Art. 10 Abs. 2 Satz 2)
    aktualisierungsPflichtBestehtArt7Abs3 (.fortlaufend 48 24 48) = .ja ∧
    aktualisierungsPflichtBestehtArt7Abs3 (.fortlaufend 48 24 49) = .nein ∧
    -- Einmalige Bereitstellung: von vernünftigerweise erwartbarem Zeitraum abhängig
    aktualisierungsPflichtBestehtArt7Abs3 (.einmalig (some true)) = .ja ∧
    aktualisierungsPflichtBestehtArt7Abs3 (.einmalig (some false)) = .nein ∧
    aktualisierungsPflichtBestehtArt7Abs3 (.einmalig none) = .offen ∧
    -- Art. 7 Abs. 4: ohne Information über Folgen keine Befreiung; mit fehlerhafter Anleitung keine Befreiung
    verkaeuferHaftungsfreiWegenUpdateUnterlassung ⟨some true, some true, true, some true⟩ = .ja ∧
    verkaeuferHaftungsfreiWegenUpdateUnterlassung ⟨some true, some true, false, some true⟩ = .nein ∧
    verkaeuferHaftungsfreiWegenUpdateUnterlassung ⟨some true, some true, true, some false⟩ = .nein ∧
    verkaeuferHaftungsfreiWegenUpdateUnterlassung ⟨some true, some true, true, none⟩ = .offen ∧
    -- Art. 7 Abs. 5: alle drei kumulativen Hürden nötig (AGB allein / nicht gesondert → false)
    abweichungNachArt7Abs5Wirksam ⟨.aktualisierungspflichtAbs3, true, true, true⟩ = true ∧
    abweichungNachArt7Abs5Wirksam ⟨.aktualisierungspflichtAbs3, false, true, true⟩ = false ∧
    abweichungNachArt7Abs5Wirksam ⟨.aktualisierungspflichtAbs3, true, false, true⟩ = false ∧
    abweichungNachArt7Abs5Wirksam ⟨.aktualisierungspflichtAbs3, true, true, false⟩ = false := by
  decide

/-- Universeller Satz zu Art. 7 Abs. 3 Buchst. b: Bei fortlaufender Bereitstellung digitaler
    Elemente besteht die Aktualisierungspflicht stets mindestens 24 Monate lang, unabhängig davon,
    ob der Kaufvertrag eine kürzere Bereitstellungsdauer vorsieht. -/
theorem art7_3_b_mindestens_24_monate (vertragsDauer natFrist monat : Nat) (h : monat ≤ 24) :
    aktualisierungsPflichtBestehtArt7Abs3 (.fortlaufend vertragsDauer natFrist monat) = .ja := by
  have hle : monat ≤ aktualisierungsPflichtDauerFortlaufendMonate vertragsDauer natFrist := by
    unfold aktualisierungsPflichtDauerFortlaufendMonate
    exact Nat.le_trans h (Nat.le_trans (Nat.le_max_left 24 vertragsDauer) (Nat.le_max_left _ natFrist))
  simp [aktualisierungsPflichtBestehtArt7Abs3, hle]

/-- Hilfssatz zu `optAnd`: Ein einzelnes `some false` auf der linken oder rechten Seite führt
    stets zu `some false`. -/
private theorem optAnd_false_left (b : Option Bool) : optAnd (some false) b = some false := by
  cases b <;> rfl

private theorem optAnd_false_right (a : Option Bool) : optAnd a (some false) = some false := by
  cases a with
  | none => rfl
  | some v => cases v <;> rfl

/-- Universeller Satz zur strikten Merkmalsbezogenheit des Art. 7 Abs. 5 (Richtung 1):
    Eine allein auf die Aktualisierungspflicht (Art. 7 Abs. 3) beschränkte wirksame
    Abweichungsvereinbarung schließt *nicht* eine Vertragswidrigkeit wegen fehlender gewöhnlicher
    Eignung nach Art. 7 Abs. 1 Buchst. a aus. -/
theorem art7_5_update_abweichung_heilt_nicht_abs1 (o : ObjektiveLageArt7)
    (hAbw : o.abweichungsVereinbarungen = [⟨.aktualisierungspflichtAbs3, true, true, true⟩])
    (hEignung : o.gewoehnlicheEignung = some false) :
    objektivVertragsgemaessArt7 o = .nein := by
  simp [objektivVertragsgemaessArt7, merkmalNachArt7Abs5Abbedungen, abweichungNachArt7Abs5Wirksam,
    hAbw, hEignung, optAnd_false_left]

/-- Universeller Satz zur strikten Merkmalsbezogenheit des Art. 7 Abs. 5 (Richtung 2):
    Eine allein auf ein Beschaffenheitsmerkmal (Art. 7 Abs. 1 Buchst. d) beschränkte wirksame
    Abweichungsvereinbarung schließt *nicht* die Haftung wegen Verletzung der objektiven
    Aktualisierungspflicht nach Art. 7 Abs. 3 aus. -/
theorem art7_5_beschaffenheitsabweichung_heilt_nicht_updates_abs3 (o : ObjektiveLageArt7)
    (hAbw : o.abweichungsVereinbarungen = [⟨.ueblicheQualitaetUndHaltbarkeit, true, true, true⟩])
    (hPflicht : aktualisierungsPflichtBestehtArt7Abs3 o.digitaleBereitstellung = .ja)
    (hFehlt : o.aktualisierungErbracht = some false)
    (hKeinAbs4 : o.updateUnterlassung = none) :
    objektivVertragsgemaessArt7 o = .nein := by
  simp [objektivVertragsgemaessArt7, merkmalNachArt7Abs5Abbedungen, abweichungNachArt7Abs5Wirksam,
    hAbw, hPflicht, hFehlt, hKeinAbs4, optAnd_false_right]

/-- Universeller Satz zur gezielten Wirkung des Art. 7 Abs. 5 auf Art. 7 Abs. 3:
    Sind sämtliche objektiven Anforderungen des Art. 7 Abs. 1 (einschließlich etwaiger
    öffentlicher Erklärungen nach Abs. 2) erfüllt, so überwindet eine wirksame gesonderte
    Abweichungsvereinbarung gerade für `.aktualisierungspflichtAbs3` jede Abweichung von der
    objektiven Aktualisierungspflicht des Art. 7 Abs. 3. -/
theorem art7_5_wirksame_update_abweichung_ueberwindet_abs3 (o : ObjektiveLageArt7)
    (hAbw : merkmalNachArt7Abs5Abbedungen o.abweichungsVereinbarungen .aktualisierungspflichtAbs3 = true)
    (hA : o.gewoehnlicheEignung = some true)
    (hB : o.probeOderMusterErfuellt = some true)
    (hC : o.erwartbaresZubehoerGeliefert = some true)
    (hD : o.ueblicheQualitaetUndHaltbarkeit = some true)
    (hRep : o.ueblicheReparierbarkeit = some true)
    (hErkl : durchOeffentlicheErklaerungGebunden o.oeffentlicheErklaerung = .nein) :
    objektivVertragsgemaessArt7 o = .ja := by
  simp [objektivVertragsgemaessArt7, hAbw, hA, hB, hC, hD, hRep, hErkl, optAnd]

/-- Universeller Satz zur Unberührtheit von Art. 6 (subjektive Anforderungen) und Art. 8 (Montage):
    Keine noch so weitreichende Abweichungsvereinbarung nach Art. 7 Abs. 5 kann eine Verletzung
    der subjektiven Anforderungen des Art. 6 oder einen Montagemangel nach Art. 8 heilen. -/
theorem art7_5_abweichung_heilt_nicht_art6_oder_art8 (s : SubjektiveLageArt6)
    (o : ObjektiveLageArt7) (m : MontageLageArt8) :
    (subjektivVertragsgemaessArt6 s = .nein → wareVertragsgemaessArt5 s o m = .nein) ∧
    (montageMangelNachArt8 m = .ja → wareVertragsgemaessArt5 s o m = .nein) := by
  constructor
  · intro hSub
    simp [wareVertragsgemaessArt5, hSub]
  · intro hMon
    simp [wareVertragsgemaessArt5, hMon]

/-- Beidseitige Prüfung zu Art. 6, Art. 7 Abs. 1–5 (inkl. R2R-Reparierbarkeit ab 31. 7. 2026 vs.
    `.offen` vor dem 31. 7. 2026 sowie merkmalsbezogener Abweichung nach Abs. 5),
    Art. 8 (Montage/Installierung) und Art. 9 (Rechte Dritter). -/
theorem art5_bis_9_vertragsmaessigkeit_grenzen :
    let subjOk : SubjektiveLageArt6 :=
      ⟨some true, false, some true, some true, some true⟩
    let keineErkl : OeffentlicheErklaerungLage :=
      ⟨false, some false, some false, some false⟩
    let objBasis : ObjektiveLageArt7 :=
      { vertragsschluss := 20260731
        lesartR2R := .art21Operativ
        gewoehnlicheEignung := some true
        probeOderMusterErfuellt := some true
        erwartbaresZubehoerGeliefert := some true
        ueblicheQualitaetUndHaltbarkeit := some true
        ueblicheReparierbarkeit := some false
        oeffentlicheErklaerung := keineErkl
        digitaleBereitstellung := .keineDigitalenElemente
        aktualisierungErbracht := some true
        updateUnterlassung := none
        abweichungsVereinbarungen := [] }
    -- Ab 31. 7. 2026 führt fehlende übliche Reparierbarkeit nach Art. 7 Abs. 1 d (R2R) zu `.nein`;
    -- bei Vertragsschluss am 30. 7. 2026 ist sie unter „sonstigen Merkmale — einschließlich ...“
    -- nicht pauschal unerheblich, sondern `.offen` (bei gegebener Reparierbarkeit `.ja`)
    objektivVertragsgemaessArt7 objBasis = .nein ∧
    objektivVertragsgemaessArt7 { objBasis with vertragsschluss := 20260730 } = .offen ∧
    objektivVertragsgemaessArt7 { objBasis with vertragsschluss := 20260730, ueblicheReparierbarkeit := some true } = .ja ∧
    -- Merkmalsbezogene Art.-7-Abs.-5-Abweichung: gezielte Update-Abweichung überwindet Art. 7 Abs. 3,
    -- aber eine Abweichung für ein anderes Merkmal heilt weder fehlende Updates noch fehlende Reparierbarkeit!
    objektivVertragsgemaessArt7
      { objBasis with
        ueblicheReparierbarkeit := some true
        digitaleBereitstellung := .fortlaufend 24 24 12
        aktualisierungErbracht := some false
        abweichungsVereinbarungen := [] } = .nein ∧
    objektivVertragsgemaessArt7
      { objBasis with
        ueblicheReparierbarkeit := some true
        digitaleBereitstellung := .fortlaufend 24 24 12
        aktualisierungErbracht := some false
        abweichungsVereinbarungen := [⟨.aktualisierungspflichtAbs3, true, true, true⟩] } = .ja ∧
    objektivVertragsgemaessArt7
      { objBasis with
        ueblicheReparierbarkeit := some true
        digitaleBereitstellung := .fortlaufend 24 24 12
        aktualisierungErbracht := some false
        abweichungsVereinbarungen := [⟨.ueblicheQualitaetUndHaltbarkeit, true, true, true⟩] } = .nein ∧
    objektivVertragsgemaessArt7
      { objBasis with
        abweichungsVereinbarungen := [⟨.aktualisierungspflichtAbs3, true, true, true⟩] } = .nein ∧
    objektivVertragsgemaessArt7
      { objBasis with
        abweichungsVereinbarungen := [⟨.ueblicheReparierbarkeit, true, true, true⟩] } = .ja ∧
    -- Art. 7 Abs. 2: Öffentliche Werbung bindet Verkäufer, sofern keine Entlastung bewiesen
    durchOeffentlicheErklaerungGebunden ⟨true, some false, some false, some false⟩ = .ja ∧
    durchOeffentlicheErklaerungGebunden ⟨true, some false, some true, some false⟩ = .nein ∧
    durchOeffentlicheErklaerungGebunden ⟨true, some false, none, some false⟩ = .offen ∧
    -- Art. 8: Verkäufermontage und fehlerhafte Verbraucheranleitung („IKEA-Klausel“)
    montageMangelNachArt8 .keineUnsachgemaesseMontage = .nein ∧
    montageMangelNachArt8 (.durchVerkaeuferAlsVertragsteil true) = .ja ∧
    montageMangelNachArt8 (.durchVerbraucher (some true)) = .ja ∧
    montageMangelNachArt8 (.durchVerbraucher (some false)) = .nein ∧
    montageMangelNachArt8 (.durchVerbraucher none) = .offen ∧
    -- Art. 5 Gesamtprüfung: Montagemangel kippt ansonsten mangelfreie Ware auf `.nein`
    wareVertragsgemaessArt5 subjOk { objBasis with ueblicheReparierbarkeit := some true }
      .keineUnsachgemaesseMontage = .ja ∧
    wareVertragsgemaessArt5 subjOk { objBasis with ueblicheReparierbarkeit := some true }
      (.durchVerbraucher (some true)) = .nein ∧
    -- Art. 9: Rechte Dritter mit Öffnungsklausel für nationale Nichtigkeit/Auflösung
    anspruchArt13BeiRechtenDritter .abhilfenArt13 (some true) = .ja ∧
    anspruchArt13BeiRechtenDritter .nichtigkeitOderAufloesungNational (some true) = .nein ∧
    anspruchArt13BeiRechtenDritter .abhilfenArt13 (some false) = .nein ∧
    anspruchArt13BeiRechtenDritter .abhilfenArt13 none = .offen := by
  decide

end EuLawLean.Warenkauf
