import EuLawLean.Geschaeftsgeheimnisse.VerfahrenUndAbhilfen
import EuLawLean.DataAct.DatenzugangUndKMU
import EuLawLean.DataAct.B2BUndKlauseln
import EuLawLean.DGA.OeffentlicheDaten
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# Geschäftsgeheimnis-Richtlinie: Schnittstellen zu Data Act, Data Governance Act und Verbandsklagen-Richtlinie

Rechtsakte und Fassungen:
* Richtlinie (EU) 2016/943 (Geschäftsgeheimnis-RL), Amtsblatt-Erstfassung ABl. L 157 vom
  15. 6. 2016, S. 1 (`32016L0943`; einzige deutsche Fassung, da `02016L0943-20160615` und
  `32016L0943R(01)` ausschließlich auf Slowakisch existieren).
  **Prüftermin:** Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (CELEX `52026PC1186`,
  Verfahren `2026/0388(COD)`): ergänzt Art. 2 Nr. 5–7, benennt Kapitel IV um und fügt ein neues
  Kapitel V (Art. 16a–16f) für behördliche Verfahren bei Auslandsinvestitionen ein; Art. 1, 3–5,
  9 und 13–16 bleiben unberührt.
* Verordnung (EU) 2023/2854 (Data Act), konsolidierte Fassung vom 22. 12. 2023 inkl. Berichtigung
  ABl. L, 2025/90691 (`02023R2854-20231222`).
* Verordnung (EU) 2022/868 (Data Governance Act / DGA), konsolidierte Fassung vom 3. 6. 2022 inkl.
  Berichtigung ABl. L 90204 (`02022R0868-20220603`; Erwägungsgründe aus `32022R0868`).
* Richtlinie (EU) 2020/1828 (Verbandsklagen-RL), konsolidierte Fassung vom 2. 8. 2026
  (`02020L1828-20260802`).

Modellierte Cross-Act-Brücken:
* **Brücke 1 — Data Act Geschäftsgeheimnis-Handbremse (`Art. 2 Nr. 18–19`, `Art. 4 Abs. 6–8, 10`,
  `Art. 5 Abs. 9–11`, `Art. 6 Abs. 2 Buchst. e, g`, `Art. 7 Abs. 2`, `Art. 8 Abs. 6` VO (EU)
  2023/2854 vs. RL (EU) 2016/943):**
  - Direkte Verknüpfung über die Begriffsübernahme in Art. 2 Nr. 18–19 Data Act (Art. 2 Nr. 1–2
    RL (EU) 2016/943).
  - Art. 8 Abs. 6 Data Act als Grundsatz-Ausnahme-Gefüge: Allgemeine B2B-Datenbereitstellungs-
    pflichten verpflichten *nicht* zur Offenlegung von Geschäftsgeheimnissen, es sei denn,
    Unionsrecht (insb. Art. 4 Abs. 6 und Art. 5 Abs. 9 Data Act) sieht dies ausdrücklich vor.
  - Systemwechsel gegenüber der RL (EU) 2016/943: Während RL (EU) 2016/943 grundsätzlich auf
    freiwilliger Zustimmung des Inhabers beruht, begründen Art. 4 Abs. 6 und Art. 5 Abs. 9 Data
    Act eine *gesetzliche Offenlegungspflicht* (die über Art. 3 Abs. 2 RL (EU) 2016/943 den
    Erwerb rechtmäßig macht und vertraglich nach Art. 7 Abs. 2 Data Act unabdingbar ist!),
    begrenzt allein durch Vertraulichkeitsmaßnahmen (Regelfall) oder die enge Notbremse bei
    außergewöhnlichem schwerem wirtschaftlichem Schaden (Art. 4 Abs. 8 / Art. 5 Abs. 11).
  - Dokumentierte Personenidentitäts-Spannung (`LesartHandbremseDrittinhaberArt4Abs8`): Art. 4
    Abs. 6 Satz 2 und Art. 5 Abs. 9 Satz 2 unterscheiden ausdrücklich zwischen „Dateninhaber“ und
    „Inhaber des Geschäftsgeheimnisses“, während die Notbremse in Art. 4 Abs. 8 Satz 1 und Art. 5
    Abs. 11 Satz 1 dem Wortlaut nach nur „der Dateninhaber, der Inhaber eines Geschäftsgeheimnisses
    ist“ nennt.
  - Kontrast zum Reverse Engineering (Art. 3 Abs. 1 Buchst. b RL (EU) 2016/943 vs. Art. 4 Abs. 10
    und Art. 6 Abs. 2 Buchst. e Data Act): Data-Act-Zugang kann vertraglich nicht abbedungen werden,
    unterliegt aber dem gesetzlichen Verbot der Entwicklung eines konkurrierenden vernetzten
    Produkts (nicht jedoch der Nutzung für Reparatur- oder Nachmarktdienste).
* **Brücke 2 — DGA Weiterverwendung geschützter öffentlicher Daten (`Art. 1 Abs. 2`,
  `Art. 3 Abs. 1 Buchst. a`, `Art. 5 Abs. 3, 5, 6, 7, 8`, `ErwG 18` VO (EU) 2022/868 vs.
  `Art. 1 Abs. 2 Buchst. b–c`, `Art. 3 Abs. 2`, `ErwG 18` RL (EU) 2016/943):**
  - Verknüpfung mit `EuLawLean.DGA.kapitelIIAnwendbar` und
    `EuLawLean.DGA.weiterverwendungsBedingungenArt5Konform`.
  - Kontrast zum Data Act: Der DGA schafft keine Pflicht zur Weiterverwendung (`Art. 1 Abs. 2`)
    und untersagt öffentlichen Stellen in Art. 5 Abs. 8 die Offenlegung geschäftlich vertraulicher
    Daten einschließlich Geschäftsgeheimnissen, sofern nicht Offenlegungskontrolle/sichere Umgebung
    (Art. 5 Abs. 3) die Offenlegung verhindert oder eine Erlaubnis nach Art. 5 Abs. 6 vorliegt.
  - Präzise Trennung von Art. 5 Abs. 7 Satz 2 (Ausschluss des Datenbankherstellerrechts
    öffentlicher Stellen nach Art. 7 Abs. 1 RL 96/9/EG) und Art. 5 Abs. 8 (Fortbestand des
    Geschäftsgeheimnisschutzes Dritter).
* **Brücke 3 — Verbandsklagen-RL Anhang I (`02020L1828-20260802`) vs. RL (EU) 2016/943 und
  Data Act Nr. `(69)`:**
  - Modellabgleich über `EuLawLean.Verbandsklagen.anhangIStatusFormalisiert` und
    `anwendungsbereichEroeffnetArt2` (mit textgeprüfter Konstante
    `geschaeftsgeheimnisRLInAnhangIVerbandsklagen := false`): Die RL (EU) 2016/943 ist *nicht* in
    Anhang I der Verbandsklagen-RL aufgeführt, wohl aber der Data Act als Nr. `(69)` (ab
    Geltungsbeginn `20250912`) — wodurch eine Durchsetzungsasymmetrie entsteht (keine
    unionsrechtliche Verbandsklage unmittelbar wegen RL (EU) 2016/943, aber mittelbare kollektive
    Überprüfung missbräuchlicher Geschäftsgeheimnis-Verweigerungen gegenüber Verbrauchern über
    Data Act Nr. `(69)`).

Lesarten:
* `LesartHandbremseDrittinhaberArt4Abs8` zu Art. 4 Abs. 8 / Art. 5 Abs. 11 Data Act bei
  Auseinanderfallen von Dateninhaber und Dritt-Geschäftsgeheimnisinhaber:
  - `.wortlautNurBeiPersonenidentitaet`: Nur der Dateninhaber, der selbst Inhaber des
    Geschäftsgeheimnisses ist, kann die Ausnahmenotbremse ziehen.
  - `.teleologischAuchFuerDrittinhaber`: Im Licht von Art. 4 Abs. 6 Satz 2 / Art. 5 Abs. 9 Satz 2
    und RL (EU) 2016/943 steht die Notbremse auch zum Schutz eines vom Dateninhaber verschiedenen
    Geschäftsgeheimnisinhabers offen.

Nicht modelliert:
* Behördliche Streitbeilegungs- und Beschwerdeverfahren nach Art. 4 Abs. 9, Art. 10 und Art. 37
  Data Act, Kapitel V Data Act (öffentliche Stellen bei außergewöhnlicher Notwendigkeit, Art. 19
  Abs. 3) sowie Drittlandsübermittlungen nach Art. 5 Abs. 9–14 DGA.
* Nationale Erweiterungen des Verbandsklagekatalogs über Anhang I hinaus (ErwG 18 RL (EU)
  2020/1828).
-/

namespace EuLawLean.Geschaeftsgeheimnisse

open EuLawLean

/-! ## Wörtliche Zitate aus Data Act (`02023R2854-20231222`) und DGA (`02022R0868-20220603` / `32022R0868`) -/

def dataAct_art2_18_19 : Zitat := zitat "02023R2854-20231222" "Art. 2 Nr. 18–19"
  "„Geschäftsgeheimnis“ ein Geschäftsgeheimnis im Sinne von Artikel 2 Nummer 1 der Richtlinie \
  (EU) 2016/943; 19. „Inhaber eines Geschäftsgeheimnisses“ den Inhaber eines Geschäftsgeheimnisses \
  im Sinne von Artikel 2 Nummer 2 der Richtlinie (EU) 2016/943;"

def dataAct_art4_10 : Zitat := zitat "02023R2854-20231222" "Art. 4 Abs. 10"
  "Der Nutzer darf die aufgrund eines Verlangens nach Absatz 1 erlangten Daten weder zur \
  Entwicklung eines vernetzten Produkts nutzen, das mit dem vernetzten Produkt, von dem die Daten \
  stammen, im Wettbewerb steht, noch darf er diese Daten mit dieser Absicht an einen Dritten \
  weitergeben oder nutzen, um Einblicke in die wirtschaftliche Lage, die Vermögenswerte und die \
  Produktionsmethoden des Herstellers oder gegebenenfalls des Dateninhabers zu erlangen."

def dataAct_art6_2_e : Zitat := zitat "02023R2854-20231222" "Art. 6 Abs. 2 Buchst. e"
  "die erhaltenen Daten zu nutzen, um ein Produkt zu entwickeln, das mit dem vernetzten Produkt, \
  von dem die Daten stammen, im Wettbewerb steht, oder die Daten zu diesem Zweck an einen anderen \
  Dritten weiterzugeben."

def dataAct_art8_6 : Zitat := zitat "02023R2854-20231222" "Art. 8 Abs. 6"
  "Eine Pflicht, einem Datenempfänger Daten bereitzustellen, verpflichtet nicht zur Offenlegung \
  von Geschäftsgeheimnissen, es sei denn, im Unionsrecht, einschließlich des Artikels 4 Absatz 6 \
  und des Artikels 5 Absatz 9 der vorliegenden Verordnung, oder in im Einklang mit Unionsrecht \
  erlassenen nationalen Rechtsvorschriften ist etwas anderes vorgesehen."

def dga_art5_6 : Zitat := zitat "02022R0868-20220603" "Art. 5 Abs. 6"
  "Kann die Weiterverwendung von Daten gemäß den in den Absätzen 3 und 4 des vorliegenden Artikels \
  festgelegten Verpflichtungen nicht erlaubt werden und es keine andere Rechtsgrundlage für die \
  Übermittlung der Daten gemäß der Verordnung (EU) 2016/679 gibt, bemüht sich die öffentliche \
  Stelle, gemäß dem Unionsrecht und dem nationalen Recht, nach besten Kräften, mögliche \
  Weiterverwender dabei zu unterstützen, die Einwilligung der betroffenen Personen oder die \
  Erlaubnis der Dateninhaber einzuholen, deren Rechte und Interessen durch eine solche \
  Weiterverwendung beeinträchtigt werden könnten, sofern dies ohne einen unverhältnismäßig hohen \
  Aufwand für die öffentliche Stelle machbar ist."

def dga_art5_8 : Zitat := zitat "02022R0868-20220603" "Art. 5 Abs. 8"
  "Werden angeforderte Daten nach den Bestimmungen des Unionsrechts oder des nationalen Rechts \
  über die geschäftliche oder die statistische Geheimhaltung als vertraulich angesehen, so stellen \
  die öffentlichen Stellen sicher, dass die vertraulichen Daten infolge der Erlaubnis einer \
  solchen Weiterverwendung nicht offengelegt werden, es sei denn, die Weiterverwendung ist gemäß \
  Absatz 6 zulässig."

def dga_erwg18_geschaeftsgeheimnis : Zitat := zitat "32022R0868" "ErwG 18"
  "Daten, für die Rechte des geistigen Eigentums gelten, sowie Geschäftsgeheimnisse sollten nur \
  dann an Dritte übermittelt werden, wenn diese Übermittlung nach Unionsrecht oder nationalem \
  Recht rechtmäßig ist oder die Zustimmung des Rechteinhabers vorliegt."

/-! ## Brücke 1: Data Act (VO (EU) 2023/2854) vs. RL (EU) 2016/943 -/

/-- Art. 2 Nr. 18 Data Act: Der Geschäftsgeheimnisbegriff des Data Act ist exakt identisch mit
    Art. 2 Nr. 1 RL (EU) 2016/943. -/
def istGeschaeftsgeheimnisNachDataAct (k : GeschaeftsgeheimnisKriterien) : Ergebnis :=
  istGeschaeftsgeheimnis k

/-- Art. 8 Abs. 6 Data Act: Rechtsgrundlage einer B2B-Datenbereitstellungspflicht im Hinblick auf
    die Offenlegung von Geschäftsgeheimnissen. -/
inductive B2BOffenlegungsGrundlageArt8Abs6 where
  /-- Art. 4 Abs. 6 oder Art. 5 Abs. 9 Data Act (gesetzliche Offenlegungspflicht mit
      Vertraulichkeitsmaßnahmen und enger Handbremse). -/
  | dataActKapitelII
  /-- Sonstiges Unionsrecht oder unionsrechtskonformes nationales Recht, das ausdrücklich die
      Offenlegung von Geschäftsgeheimnissen vorsieht. -/
  | sonstigesRechtMitGeheimnisOffenlegung
  /-- Allgemeine B2B-Datenbereitstellungspflicht ohne besondere gesetzliche Anordnung zur
      Offenlegung von Geschäftsgeheimnissen. -/
  | allgemeinePflichtOhneGeheimnisAnordnung
deriving DecidableEq, Repr

/-- Art. 8 Abs. 6 Data Act i. V. m. Art. 50 UAbs. 2 und 4: Verpflichtet eine B2B-Datenbereitstellungs-
    pflicht (sofern Kapitel III gilt) zur Offenlegung von Geschäftsgeheimnissen?
    Ohne ausdrückliche gesetzliche Anordnung (wie Art. 4 Abs. 6 oder Art. 5 Abs. 9 Data Act)
    lautet die Antwort zwingend `.nein`. -/
def b2bPflichtErfasstGeschaeftsgeheimnisArt8Abs6 (stichtag : DataAct.DatumZahl)
    (quelle : DataAct.BereitstellungspflichtQuelle)
    (grundlage : B2BOffenlegungsGrundlageArt8Abs6) : Ergebnis :=
  if !DataAct.kapitelIIIZeitlichAnwendbar stichtag quelle then .offen
  else
    match grundlage with
    | .dataActKapitelII => .ja
    | .sonstigesRechtMitGeheimnisOffenlegung => .ja
    | .allgemeinePflichtOhneGeheimnisAnordnung => .nein

/-- Auslegungslesart zur Personenidentitäts-Klausel in Art. 4 Abs. 8 Satz 1 und Art. 5 Abs. 11
    Satz 1 Data Act („der Dateninhaber, der Inhaber eines Geschäftsgeheimnisses ist“ vs.
    Art. 4 Abs. 6 Satz 2 / Art. 5 Abs. 9 Satz 2). -/
inductive LesartHandbremseDrittinhaberArt4Abs8 where
  /-- Strenge Wortlautlesart: Nur wenn der Dateninhaber zugleich selbst Inhaber des
      Geschäftsgeheimnisses i. S. d. Art. 2 Nr. 2 RL (EU) 2016/943 ist, darf er das Verlangen
      nach Art. 4 Abs. 8 / Art. 5 Abs. 11 wegen drohenden schweren wirtschaftlichen Schadens
      ablehnen. -/
  | wortlautNurBeiPersonenidentitaet
  /-- Teleologische Lesart: Auch wenn ein vom Dateninhaber verschiedener Dritter Inhaber des
      Geschäftsgeheimnisses ist (vgl. Art. 4 Abs. 6 Satz 2, Art. 5 Abs. 9 Satz 2), kann die
      Handbremse des Art. 4 Abs. 8 / Art. 5 Abs. 11 zum Schutz dieses Geschäftsgeheimnisses
      ausgelöst werden. -/
  | teleologischAuchFuerDrittinhaber
deriving DecidableEq, Repr

/-- Prüfung der Data-Act-Notbremse (Art. 4 Abs. 8 / Art. 5 Abs. 11) unter Berücksichtigung der
    Personenidentität zwischen Dateninhaber und Geschäftsgeheimnisinhaber (Art. 2 Nr. 2 RL (EU)
    2016/943). -/
def handbremseAussergewoehnlicherSchadenAnwendbar (l : LesartHandbremseDrittinhaberArt4Abs8)
    (dateninhaberIstGeheimnisinhaber : Bool)
    (schwererSchadenNachgewiesen : Option Bool)
    (begruendetSchriftlichMitgeteilt : Option Bool) : Ergebnis :=
  let berechtigt : Bool :=
    match l with
    | .wortlautNurBeiPersonenidentitaet => dateninhaberIstGeheimnisinhaber
    | .teleologischAuchFuerDrittinhaber => true
  if !berechtigt then .nein
  else
    undErgebnis (optionZuErgebnis schwererSchadenNachgewiesen)
      (optionZuErgebnis begruendetSchriftlichMitgeteilt)

/-- Passt eine Data-Act-`GeschaeftsgeheimnisLage` an die Personenidentitäts-Lesart der
    Ausnahmenotbremse (Art. 4 Abs. 8 / Art. 5 Abs. 11 Data Act) an:
    Ergibt `handbremseAussergewoehnlicherSchadenAnwendbar lh dateninhaberIstGeheimnisinhaber n b`
    aufgrund fehlender Berechtigung (`lh = .wortlautNurBeiPersonenidentitaet` und
    `dateninhaberIstGeheimnisinhaber = false`) den Wert `.nein`, steht die Data-Act-Notbremse
    nicht offen; `geheimnisLage` wird vor dem Aufruf der Data-Act-Zugangsprüfung auf
    `.massnahmenVereinbartUndEingehalten` zurückgesetzt. Bei bestehender Berechtigung bleibt die
    Differenzierung des Data-Act-Modells (insbesondere `.offen` bei fehlender schriftlicher
    Begründung nach Art. 4 Abs. 8 Satz 3 / Art. 5 Abs. 11 Satz 3) unverändert erhalten. -/
private def bereinigeGeheimnisLageArt4Abs8 (lh : LesartHandbremseDrittinhaberArt4Abs8)
    (dateninhaberIstGeheimnisinhaber : Bool) :
    DataAct.GeschaeftsgeheimnisLage → DataAct.GeschaeftsgeheimnisLage
  | .aussergewoehnlicherSchaden n b =>
    if handbremseAussergewoehnlicherSchadenAnwendbar lh dateninhaberIstGeheimnisinhaber
         (some true) (some true) == .nein then
      .massnahmenVereinbartUndEingehalten
    else
      .aussergewoehnlicherSchaden n b
  | sonst => sonst

/-- Brücke Data Act Art. 4 Abs. 1, 6–8 ↔ RL (EU) 2016/943 Art. 3 Abs. 2:
    Begründet der Data Act unter Berücksichtigung der Personenidentitäts-Lesart
    (`lh`, `dateninhaberIstGeheimnisinhaber`) einen zwingenden Nutzerzugangsanspruch (`.ja`), so
    ist der Erwerb der darin enthaltenen Geschäftsgeheimnisse durch Unionsrecht vorgeschrieben und
    damit gemäß Art. 3 Abs. 2 RL (EU) 2016/943 rechtmäßig (`.ja`), sodass eine auf fehlende
    Zustimmung gestützte Rechtswidrigkeit nach Art. 4 Abs. 2 RL (EU) 2016/943 ausscheidet.
    Greift die Data-Act-Notbremse mangels Personenidentität nicht
    (`handbremseAussergewoehnlicherSchadenAnwendbar lh dateninhaberIstGeheimnisinhaber n b = .nein`
    unter `.wortlautNurBeiPersonenidentitaet`), wird `geheimnisLage` auf
    `.massnahmenVereinbartUndEingehalten` angepasst.
    Hinweis: Ein Ergebnis `.nein` bedeutet hier ausschließlich „keine Erlaubnis aus dem Data Act“
    (Art. 4 Data Act vermittelt keinen Erwerbsgrund i. S. d. Art. 3 Abs. 2 RL (EU) 2016/943),
    **nicht** automatisch, dass ein anderweitiger Erwerb rechtswidrig wäre (die Rechtswidrigkeit
    richtet sich allein nach Art. 4 RL (EU) 2016/943). -/
def dataActNutzerzugangRechtmaessigNachArt3Abs2 (l : DataAct.LesartArt7Abs1Uabs2)
    (lh : LesartHandbremseDrittinhaberArt4Abs8) (dateninhaberIstGeheimnisinhaber : Bool)
    (a : DataAct.IndirekterZugangAnfrage) : Ergebnis :=
  let aBereinigt : DataAct.IndirekterZugangAnfrage :=
    { a with
      geheimnisLage :=
        bereinigeGeheimnisLageArt4Abs8 lh dateninhaberIstGeheimnisinhaber a.geheimnisLage }
  DataAct.indirekterZugangAnspruch l aBereinigt

/-- Brücke Data Act Art. 5 Abs. 1, 9–11 ↔ RL (EU) 2016/943 Art. 3 Abs. 2:
    Entsprechend für die gesetzliche Datenweitergabe an einen vom Nutzer benannten Dritten unter
    Berücksichtigung der Personenidentitäts-Lesart zu Art. 5 Abs. 11 Data Act.
    Auch hier bedeutet `.nein` ausschließlich „keine Erlaubnis aus dem Data Act“, nicht
    automatisch „rechtswidrig“. -/
def dataActDrittzugangRechtmaessigNachArt3Abs2 (l : DataAct.LesartArt7Abs1Uabs2)
    (lh : LesartHandbremseDrittinhaberArt4Abs8) (dateninhaberIstGeheimnisinhaber : Bool)
    (a : DataAct.DrittweitergabeAnfrage) : Ergebnis :=
  let aBereinigt : DataAct.DrittweitergabeAnfrage :=
    { a with
      geheimnisLage :=
        bereinigeGeheimnisLageArt4Abs8 lh dateninhaberIstGeheimnisinhaber a.geheimnisLage }
  DataAct.drittweitergabePflicht l aBereinigt

/-- Verwendungszweck erlangter technischer Daten zum Vergleich zwischen Reverse Engineering nach
    Art. 3 Abs. 1 Buchst. b RL (EU) 2016/943 und Datenzugang nach Art. 4 Abs. 10 / Art. 6 Abs. 2
    Buchst. e Data Act. -/
inductive DatenNutzungszweck where
  /-- Entwicklung eines mit dem Ursprungsprodukt im Wettbewerb stehenden vernetzten Produkts. -/
  | entwicklungKonkurrierendesVernetztesProdukt
  /-- Einblicke in wirtschaftliche Lage, Vermögenswerte oder Produktionsmethoden des Herstellers
      oder Dateninhabers. -/
  | einblickProduktionsmethodenHersteller
  /-- Wartung, Reparatur, Nachmarktdienste oder sonstige zulässige Nutzung (kein konkurrierendes
      vernetztes Produkt und keine Ausforschung der Produktionsmethoden). -/
  | reparaturOderNachmarktdienst
deriving DecidableEq, Repr

/-- Art. 4 Abs. 10 und Art. 6 Abs. 2 Buchst. e Data Act: Ist die jeweilige Weiterverwendung von
    über Art. 4/5 Data Act erlangten Daten (unter Wahrung vereinbarter Geheimhaltungsmaßnahmen)
    nach dem Data Act zulässig? -/
def nutzungDataActDatenZulaessig (vertraulichkeitsMassnahmenEingehalten : Bool)
    (zweck : DatenNutzungszweck) : Ergebnis :=
  if !vertraulichkeitsMassnahmenEingehalten then .nein
  else
    match zweck with
    | .entwicklungKonkurrierendesVernetztesProdukt => .nein
    | .einblickProduktionsmethodenHersteller => .nein
    | .reparaturOderNachmarktdienst => .ja

/-! ## Brücke 2: Data Governance Act (VO (EU) 2022/868) vs. RL (EU) 2016/943 -/

/-- Sachverhalt zur Weiterverwendung von Geschäftsgeheimnissen im Besitz öffentlicher Stellen
    nach Kapitel II DGA (Art. 1 Abs. 2, Art. 3 Abs. 1 Buchst. a, Art. 5 Abs. 3, 6, 7, 8, ErwG 18)
    in Verbindung mit Art. 1 Abs. 2 Buchst. b–c und Art. 3 Abs. 2 RL (EU) 2016/943. -/
structure DgaGeschaeftsgeheimnisWeiterverwendungFall where
  /-- Kapitel-II-Anwendungsfall nach `EuLawLean.DGA`. -/
  kapitelIIFall : DGA.KapitelIIAnwendungsfall
  /-- Weiterverwendungsbedingungen nach Art. 5 Abs. 2–7 DGA (inkl. Art. 5 Abs. 7 IP-Wahrung und
      Ausschluss des Datenbankherstellerrechts nach RL 96/9/EG). -/
  bedingungenArt5 : DGA.WeiterverwendungsBedingungenArt5
  /-- Verhindern die getroffenen Schutzmaßnahmen (Art. 5 Abs. 3 Buchst. a Ziff. ii
      Offenlegungskontrolle oder sichere Verarbeitungsumgebung nach Buchst. b/c) zuverlässig eine
      Offenlegung des Geschäftsgeheimnisses (Art. 5 Abs. 8 DGA)? -/
  offenlegungDurchSchutzmassnahmenVerhindert : Option Bool
  /-- Liegt hilfsweise die Erlaubnis/Zustimmung des Daten- bzw. Geschäftsgeheimnisinhabers nach
      Art. 5 Abs. 6 i. V. m. Art. 5 Abs. 8 und ErwG 18 DGA vor? -/
  erlaubnisInhaberArt5Abs6 : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3, 6, 7 und 8 DGA i. V. m. Art. 3 Abs. 2 RL (EU) 2016/943:
    Ist die Weiterverwendung geschäftsgeheimnisbehafteter öffentlicher Daten DGA-konform und damit
    von Art. 3 Abs. 2 RL (EU) 2016/943 gedeckt?
    * Voraussetzung sind Anwendbarkeit von Kapitel II DGA, Konformität mit Art. 5 Abs. 2–7 DGA
      (einschl. IP-Wahrung nach Art. 5 Abs. 7 Satz 1 und Verzicht auf das Datenbankherstellerrecht
      nach Art. 5 Abs. 7 Satz 2) sowie zwingend die Wahrung des Art. 5 Abs. 8 DGA: Entweder wird
      die Offenlegung des Geschäftsgeheimnisses durch Schutzmaßnahmen nach Abs. 3 verhindert ODER
      es liegt eine Erlaubnis des Inhabers nach Art. 5 Abs. 6 vor.
    * Wichtiger Unterschied zum Data Act: Auch bei `.ja` begründet der DGA nach Art. 1 Abs. 2
      niemals eine *Pflicht* der öffentlichen Stelle zur Erlaubnis der Weiterverwendung. -/
def dgaWeiterverwendungGeschaeftsgeheimnisZulaessig
    (f : DgaGeschaeftsgeheimnisWeiterverwendungFall) : Ergebnis :=
  let geheimnisSchutzArt5Abs8 : Ergebnis :=
    oderErgebnis (optionZuErgebnis f.offenlegungDurchSchutzmassnahmenVerhindert)
      (optionZuErgebnis f.erlaubnisInhaberArt5Abs6)
  undErgebnis (DGA.kapitelIIAnwendbar f.kapitelIIFall)
    (undErgebnis (DGA.weiterverwendungsBedingungenArt5Konform f.bedingungenArt5)
      geheimnisSchutzArt5Abs8)

/-! ## Brücke 3: Verbandsklagen-RL (RL (EU) 2020/1828, Anhang I) vs. RL (EU) 2016/943 und Data Act -/

/-- Textgeprüfte Modellkonstante aus der Volltextprüfung von `sources/extracts/02020L1828-20260802.txt`
    (Anhang I der Verbandsklagen-RL in der konsolidierten Fassung vom 2. 8. 2026): Die Richtlinie
    (EU) 2016/943 ist **nicht** in Anhang I aufgeführt (als Konstante kodiert, nicht aus einer
    vollständigen Formalisierung sämtlicher Anhang-I-Einträge abgeleitet). -/
def geschaeftsgeheimnisRLInAnhangIVerbandsklagen : Bool := false

/-- Vergleich des unionsrechtlichen Verbandsklage-Zugangs (Art. 2 Abs. 1 RL (EU) 2020/1828) für
    eine Klage unmittelbar wegen Verletzung der RL (EU) 2016/943 gegenüber einer Klage wegen
    Verletzung des Data Act (Anhang I Nr. `(69)`, erst ab Geltungsbeginn `20250912`), z. B. bei
    missbräuchlicher Berufung auf die Geschäftsgeheimnis-Handbremse gegenüber Verbrauchern. -/
def verbandsklageDirektGeschaeftsgeheimnisRL
    (unternehmerVerstoss kollektivVerbraucher : Option Bool)
    (zeitstatus : Verbandsklagen.VerstossZeitstatus)
    (nationaleAusdehnung : Bool) : Ergebnis :=
  Verbandsklagen.anwendungsbereichEroeffnetArt2
    ⟨unternehmerVerstoss, geschaeftsgeheimnisRLInAnhangIVerbandsklagen,
     kollektivVerbraucher, zeitstatus, nationaleAusdehnung⟩

def verbandsklageUeberDataActAnhangI (stichtag : Verbandsklagen.DatumZahl)
    (unternehmerVerstoss kollektivVerbraucher : Option Bool)
    (zeitstatus : Verbandsklagen.VerstossZeitstatus)
    (nationaleAusdehnung : Bool) : Ergebnis :=
  if !DataAct.dataActAllgemeinGeltend stichtag then .nein
  else
    Verbandsklagen.anwendungsbereichEroeffnetArt2
      ⟨unternehmerVerstoss, Verbandsklagen.vonAnhangIErfasst stichtag .dataAct_2023_2854,
       kollektivVerbraucher, zeitstatus, nationaleAusdehnung⟩

/-! ## Beweise und Cross-Act-Struktursätze -/

/-- Beispielprofil eines großen, nicht KMU-befreiten Dateninhabers für Data-Act-Brückenbeweise. -/
private def beispielGrossDateninhaber : DataAct.KmuProfilKapitelII where
  groesse := .gross
  hatVerbundOberhalbSchwelle := false
  alsUnterauftragnehmerBeauftragt := false
  istVernetztesProdukt := true
  monateAlsMittleres := none
  monateSeitInverkehrbringen := none

/-- Brücke 1 (Data Act Art. 2 Nr. 18, Art. 4 Abs. 6–8, Art. 8 Abs. 6 ↔ RL (EU) 2016/943 Art. 3
    Abs. 2):
    * Art. 8 Abs. 6 schließt Geschäftsgeheimnisse bei allgemeinen B2B-Pflichten aus, öffnet sie
      aber ausdrücklich für Kapitel II (Art. 4 Abs. 6 / Art. 5 Abs. 9).
    * Sobald im Data Act Vertraulichkeitsmaßnahmen vereinbart und eingehalten sind, greift eine
      zwingende Offenlegungspflicht (`.ja`) — rechtmäßig über Art. 3 Abs. 2 RL (EU) 2016/943.
    * Bei Personenidentität (`dateninhaberIstGeheimnisinhaber = true`) führt eine wirksame
      begründete schriftliche Verweigerung nach Art. 4 Abs. 8 zu `.nein` (keine Erlaubnis aus dem
      Data Act — nicht automatisch „rechtswidrig“); bei Auseinanderfallen von Dateninhaber und
      Geschäftsgeheimnisinhaber (`false`) greift die Notbremse unter der Wortlautlesart nicht
      (`.ja`), wohl aber unter der teleologischen Lesart (`.nein`). Fehlt bei bestehender
      Berechtigung die schriftliche Begründung, bleibt es ehrlich `.offen`. -/
theorem bruecke1_dataAct_handbremse_und_art8Abs6 :
    let anfrageVereinbart : DataAct.IndirekterZugangAnfrage :=
      ⟨20250912, true, beispielGrossDateninhaber, false, some true, false, none,
       .massnahmenVereinbartUndEingehalten, false, none⟩
    let anfrageVerweigertArt4_8 : DataAct.IndirekterZugangAnfrage :=
      ⟨20250912, true, beispielGrossDateninhaber, false, some true, false, none,
       .aussergewoehnlicherSchaden (some true) (some true), false, none⟩
    let anfrageOhneBegruendung : DataAct.IndirekterZugangAnfrage :=
      ⟨20250912, true, beispielGrossDateninhaber, false, some true, false, none,
       .aussergewoehnlicherSchaden (some true) (some false), false, none⟩
    -- Art. 8 Abs. 6 Data Act: Grundsatz (`.nein`) vs. Kapitel-II-Ausnahme (`.ja`)
    -- Stichtag `20251001` liegt nach dem Inkrafttreten der Vergleichsnorm (`20250913`)
    b2bPflichtErfasstGeschaeftsgeheimnisArt8Abs6 20251001 (.sonstigesRecht 20250913)
      .allgemeinePflichtOhneGeheimnisAnordnung = .nein ∧
    b2bPflichtErfasstGeschaeftsgeheimnisArt8Abs6 20250912 .art5DataAct
      .dataActKapitelII = .ja ∧
    -- Beidseitige Stichtagsgrenze 20250911 / 20250912 für Art. 8 Abs. 6
    b2bPflichtErfasstGeschaeftsgeheimnisArt8Abs6 20250911 .art5DataAct
      .dataActKapitelII = .offen ∧
    -- Art. 4 Abs. 6 vs. Art. 4 Abs. 8 über Art. 3 Abs. 2 RL (EU) 2016/943 (mit Personenidentitäts-Lesart)
    dataActNutzerzugangRechtmaessigNachArt3Abs2 .mitBeidenRueckausnahmen
      .wortlautNurBeiPersonenidentitaet true anfrageVereinbart = .ja ∧
    dataActNutzerzugangRechtmaessigNachArt3Abs2 .mitBeidenRueckausnahmen
      .wortlautNurBeiPersonenidentitaet true anfrageVerweigertArt4_8 = .nein ∧
    dataActNutzerzugangRechtmaessigNachArt3Abs2 .mitBeidenRueckausnahmen
      .wortlautNurBeiPersonenidentitaet false anfrageVerweigertArt4_8 = .ja ∧
    dataActNutzerzugangRechtmaessigNachArt3Abs2 .mitBeidenRueckausnahmen
      .teleologischAuchFuerDrittinhaber false anfrageVerweigertArt4_8 = .nein ∧
    dataActNutzerzugangRechtmaessigNachArt3Abs2 .mitBeidenRueckausnahmen
      .wortlautNurBeiPersonenidentitaet true anfrageOhneBegruendung = .offen := by
  decide

/-- Brücke 1 (Personenidentitäts-Spannung in Art. 4 Abs. 8 / Art. 5 Abs. 11 Data Act sowie
    Weiterverwendungszwecke nach Art. 4 Abs. 10 und Art. 6 Abs. 2 Buchst. e, g Data Act):
    * Fallen Dateninhaber und Geschäftsgeheimnisinhaber auseinander (`false`), divergieren
      Wortlautlesart (`.nein`) und teleologische Lesart (`.ja`) bei der Ausnahmenotbremse.
    * Data-Act-Daten dürfen trotz gesetzlicher Offenlegungspflicht nicht zur Entwicklung eines
      konkurrierenden vernetzten Produkts genutzt werden (Art. 4 Abs. 10), wohl aber für
      Reparatur- und Nachmarktdienste. -/
theorem bruecke1_drittinhaber_lesarten_und_nutzungskontrast :
    -- Divergenz bei Dritt-Geschäftsgeheimnisinhaber (Dateninhaber ≠ Geheimnisinhaber)
    handbremseAussergewoehnlicherSchadenAnwendbar .wortlautNurBeiPersonenidentitaet
      false (some true) (some true) = .nein ∧
    handbremseAussergewoehnlicherSchadenAnwendbar .teleologischAuchFuerDrittinhaber
      false (some true) (some true) = .ja ∧
    -- Bei Personenidentität deckungsgleich (und ehrlich `.offen` bei ungeklärtem Nachweis)
    handbremseAussergewoehnlicherSchadenAnwendbar .wortlautNurBeiPersonenidentitaet
      true (some true) (some true) = .ja ∧
    handbremseAussergewoehnlicherSchadenAnwendbar .wortlautNurBeiPersonenidentitaet
      true none (some true) = .offen ∧
    -- Nutzungskontrast Art. 4 Abs. 10 Data Act vs. Reparatur/Nachmarkt
    nutzungDataActDatenZulaessig true .entwicklungKonkurrierendesVernetztesProdukt = .nein ∧
    nutzungDataActDatenZulaessig true .einblickProduktionsmethodenHersteller = .nein ∧
    nutzungDataActDatenZulaessig true .reparaturOderNachmarktdienst = .ja ∧
    -- Bruch der vereinbarten Vertraulichkeitsmaßnahmen (Art. 6 Abs. 2 Buchst. g) macht Nutzung unzulässig
    nutzungDataActDatenZulaessig false .reparaturOderNachmarktdienst = .nein := by
  decide

/-- Brücke 2 (DGA Art. 1 Abs. 2, Art. 3 Abs. 1 Buchst. a, Art. 5 Abs. 3, 6, 7 und 8 ↔
    RL (EU) 2016/943):
    * DGA schafft niemals eine Weiterverwendungspflicht (`dgaBegruendetWeiterverwendungspflicht = false`).
    * Weiterverwendung mit Offenlegungskontrolle oder Inhabererlaubnis (Art. 5 Abs. 6) unter
      Wahrung von Art. 5 Abs. 7 ist zulässig (`.ja`).
    * Ohne Verhinderung der Offenlegung und ohne Inhabererlaubnis schließt Art. 5 Abs. 8 DGA eine
      zulässige Weiterverwendung aus (`.nein`); nach Art. 5 Abs. 7 Satz 2 DGA ist zudem schon die
      Berufung der öffentlichen Stelle auf das Datenbankherstellerrecht (Art. 7 Abs. 1 RL 96/9/EG)
      unzulässig (`.nein`). -/
theorem bruecke2_dga_geschaeftsgeheimnis_und_art5Abs7_8 :
    let kapII : DGA.KapitelIIAnwendungsfall :=
      ⟨20230924, .oeffentlicheStelle, false, .geschaeftlicheGeheimhaltung, none, false, some true, false⟩
    let kapIIVorGeltung : DGA.KapitelIIAnwendungsfall :=
      ⟨20230923, .oeffentlicheStelle, false, .geschaeftlicheGeheimhaltung, none, false, some true, false⟩
    let bedKonform : DGA.WeiterverwendungsBedingungenArt5 :=
      ⟨some true, .offenlegungskontrolleGeschaeftOderIP, none, none, true, some true, false⟩
    let bedMitDatenbankrecht : DGA.WeiterverwendungsBedingungenArt5 :=
      ⟨some true, .offenlegungskontrolleGeschaeftOderIP, none, none, true, some true, true⟩
    -- Keine Weiterverwendungspflicht nach Art. 1 Abs. 2 DGA
    DGA.dgaBegruendetWeiterverwendungspflicht = false ∧
    -- Beidseitige DGA-Geltungsgrenze 20230923 / 20230924
    dgaWeiterverwendungGeschaeftsgeheimnisZulaessig ⟨kapIIVorGeltung, bedKonform, some true, some false⟩ = .nein ∧
    dgaWeiterverwendungGeschaeftsgeheimnisZulaessig ⟨kapII, bedKonform, some true, some false⟩ = .ja ∧
    -- Ohne Offenlegungskontrolle, aber mit Erlaubnis nach Art. 5 Abs. 6 → zulässig
    dgaWeiterverwendungGeschaeftsgeheimnisZulaessig ⟨kapII, bedKonform, some false, some true⟩ = .ja ∧
    -- Weder Offenlegungskontrolle noch Erlaubnis → Art. 5 Abs. 8 sperrt (`.nein`)
    dgaWeiterverwendungGeschaeftsgeheimnisZulaessig ⟨kapII, bedKonform, some false, some false⟩ = .nein ∧
    -- Ungeklärte Wirksamkeit der Offenlegungskontrolle ohne Erlaubnis → ehrlich `.offen`
    dgaWeiterverwendungGeschaeftsgeheimnisZulaessig ⟨kapII, bedKonform, none, some false⟩ = .offen ∧
    -- Art. 5 Abs. 7 Satz 2: Schon die Berufung der öffentlichen Stelle auf das Datenbankherstellerrecht ist unzulässig (`.nein`)
    dgaWeiterverwendungGeschaeftsgeheimnisZulaessig ⟨kapII, bedMitDatenbankrecht, some true, some true⟩ = .nein := by
  decide

/-- Brücke 3 (Verbandsklagen-RL Anhang I `02020L1828-20260802`):
    Modellabgleich zur Durchsetzungsasymmetrie zwischen RL (EU) 2016/943 (als textgeprüfte
    Konstante `geschaeftsgeheimnisRLInAnhangIVerbandsklagen = false` nicht in Anhang I → `.nein`)
    und Data Act VO (EU) 2023/2854 (ab Geltungsbeginn `stichtag ≥ 20250912` direkt in Anhang I als
    Nr. `(69)` → `.ja` bei Unternehmerverstoß gegen Kollektivinteressen der Verbraucher; vor
    Geltungsbeginn `20250911` → `.nein`). -/
theorem bruecke3_verbandsklagen_anhangI_asymmetrie (stichtag : Verbandsklagen.DatumZahl)
    (hGeltung : stichtag ≥ 20250912) :
    Verbandsklagen.anhangIStatusFormalisiert stichtag .dataAct_2023_2854 = .direktInAnhangI 69 ∧
    Verbandsklagen.vonAnhangIErfasst stichtag .dataAct_2023_2854 = true ∧
    geschaeftsgeheimnisRLInAnhangIVerbandsklagen = false ∧
    verbandsklageDirektGeschaeftsgeheimnisRL (some true) (some true) .fortdauernd false = .nein ∧
    verbandsklageDirektGeschaeftsgeheimnisRL (some true) (some true) .fortdauernd true = .nein ∧
    verbandsklageUeberDataActAnhangI 20250911 (some true) (some true) .fortdauernd false = .nein ∧
    verbandsklageUeberDataActAnhangI stichtag (some true) (some true) .fortdauernd false = .ja ∧
    verbandsklageUeberDataActAnhangI stichtag (some true) none .fortdauernd false = .offen := by
  have hDataAct : DataAct.dataActAllgemeinGeltend stichtag = true := by
    simp [DataAct.dataActAllgemeinGeltend, DataAct.geltungAllgemein, hGeltung]
  have hDataActAnhangI : stichtag ≥ Verbandsklagen.stichtagDataActAnhangI := hGeltung
  refine ⟨?_, ?_, rfl, rfl, rfl, rfl, ?_, ?_⟩
  · unfold Verbandsklagen.anhangIStatusFormalisiert
    simp [hDataActAnhangI]
  · unfold Verbandsklagen.vonAnhangIErfasst Verbandsklagen.anhangIStatusFormalisiert
    simp [hDataActAnhangI]
  · simp [verbandsklageUeberDataActAnhangI, hDataAct,
      Verbandsklagen.anwendungsbereichEroeffnetArt2, Verbandsklagen.vonAnhangIErfasst,
      Verbandsklagen.anhangIStatusFormalisiert, hDataActAnhangI]
    rfl
  · simp [verbandsklageUeberDataActAnhangI, hDataAct,
      Verbandsklagen.anwendungsbereichEroeffnetArt2, Verbandsklagen.vonAnhangIErfasst,
      Verbandsklagen.anhangIStatusFormalisiert, hDataActAnhangI]
    rfl

/-- Brücke 3: Modell-Folgerung aus der textgeprüften Konstante
    `geschaeftsgeheimnisRLInAnhangIVerbandsklagen = false` — eine unmittelbar auf RL (EU) 2016/943
    gestützte Klage fällt im Modell nicht in den unionsrechtlichen Pflicht-Anwendungsbereich des
    Art. 2 Abs. 1 RL (EU) 2020/1828 (selbst bei nationaler Erweiterung nach ErwG 18). -/
theorem bruecke3_rl2016_943_nie_im_anhangI_pflichtbereich
    (u v : Option Bool) (z : Verbandsklagen.VerstossZeitstatus) (natErw : Bool) :
    verbandsklageDirektGeschaeftsgeheimnisRL u v z natErw = .nein := by
  rfl

end EuLawLean.Geschaeftsgeheimnisse
