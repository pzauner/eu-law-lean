import EuLawLean.UGP.IrrefuehrungUndGreenwashing

/-!
# UGP-Richtlinie: Durchsetzung, Individuelle Rechtsbehelfe, Beweislast und Sanktionen (Art. 10–13, Art. 19–20 RL 2005/29/EG)

Fassung: Konsolidierte Fassung vom 27. 9. 2026 (`02005L0029-20260927`, einschließlich der
Änderungen durch Omnibus-RL (EU) 2019/2161 und EmpCo- sowie Greenwashing-RL (EU) 2024/825) der
Richtlinie 2005/29/EG vom 11. Mai 2005 über unlautere Geschäftspraktiken von Unternehmen gegenüber
Verbrauchern im Binnenmarkt; ergänzend Erstfassung ABl. L 149 vom 11. 6. 2005 (`32005L0029`)
ausschließlich für ErwG 21.

Quellen- und Geltungshinweise (streng anhand `02005L0029-20260927`):
* **Normbestand:** Im konsolidierten Normtext `02005L0029-20260927` existiert **kein** Artikel 13a.
  Die Durchsetzungs-, Rechtsschutz-, Beweis- und Sanktionsnormen sind **Art. 10**
  (Verhaltenskodizes), **Art. 11** (gerichtliche und behördliche Durchsetzung), **Art. 11a**
  (individuelle Verbraucherrechtsbehelfe seit Omnibus-RL (EU) 2019/2161), **Art. 12** (Begründung
  von Tatsachenbehauptungen) und **Art. 13** (Sanktionen einschl. CPC-Geldbußenrahmen).
* **Geltungs- und Übergangsdaten:**
  - Ursprüngliche Umsetzungsfrist nach **Art. 19 UAbs. 1**: **12. Juni 2007**; erstmaliger
    Anwendungsbeginn nach **Art. 19 UAbs. 2**: **12. Dezember 2007** (`20071212`).
  - Mitteilungsfrist der Mitgliedstaaten für Sanktionsvorschriften nach **Art. 13 Abs. 5**
    (Omnibus-Änderung): **28. November 2021** (`20211128`).
  - Anwendungsbeginn der Omnibus-Änderungen (u. a. **Art. 11a** und **Art. 13 Abs. 3–4**):
    **28. Mai 2022** (`20220528`) gemäß externem **Art. 7 Abs. 1 UAbs. 2 RL (EU) 2019/2161**
    (Umsetzungsfrist 28. 11. 2021 nach Art. 7 Abs. 1 UAbs. 1 RL (EU) 2019/2161).
  - Anwendungsbeginn der EmpCo-Änderungen (RL (EU) 2024/825 vom 28. 2. 2024, ABl. L 825 vom
    6. 3. 2024) und Konsolidierungsstichtag im Dokumentkopf von `02005L0029-20260927`:
    **27. September 2026** (`20260927`) gemäß externem **Art. 4 Abs. 1 UAbs. 2 RL (EU) 2024/825**
    (Umsetzungsfrist **27. März 2026** nach Art. 4 Abs. 1 UAbs. 1 RL (EU) 2024/825).
    Die Umsetzungs- und Anwendungsartikel der Änderungsrichtlinien (RL (EU) 2019/2161 und
    RL (EU) 2024/825) sind externe Normen und nicht Teil des konsolidierten Art. 19.

Modelliert:
* **Art. 10**: Freiwillige Kontrolle durch Kodex-Urheber schließt Art.-11-Verfahren niemals aus;
  die Inanspruchnahme einer Kontrolleinrichtung bedeutet niemals einen Verzicht auf gerichtlichen
  oder behördlichen Rechtsschutz.
* **Art. 11 Abs. 1–3**: Gerichtliche und behördliche Durchsetzung (auch grenzüberschreitend),
  Einstellungs- und präventive Verbotsanordnungen **ohne Nachweis eines tatsächlichen Schadens
  oder von Vorsatz/Fahrlässigkeit** (Abs. 2), beschleunigtes Verfahren sowie zwingende
  Begründungspflicht und gerichtliche Überprüfbarkeit bei ausschließlicher Behördenzuständigkeit
  (Abs. 3 UAbs. 2).
* **Art. 12**: Gerichtliche oder behördliche Befugnis, vom Gewerbetreibenden den Beweis der
  Richtigkeit von Tatsachenbehauptungen zu verlangen (Buchst. a), und Fiktion der Unrichtigkeit
  bei Nichtantritt oder unzureichendem Beweis (Buchst. b).
* **Art. 11a Abs. 1–2**: Individuelle Verbraucherrechtsbehelfe seit RL (EU) 2019/2161 — Zugang zu
  angemessenen und wirksamen Rechtsbehelfen einschließlich **Schadenersatz** sowie
  **gegebenenfalls Preisminderung oder Vertragsbeendigung**, bei vollständiger Überlassung der
  Anwendungsvoraussetzungen und Folgen an die Mitgliedstaaten (Abs. 1 Satz 2–3) und Unberührtheit
  sonstiger Rechtsbehelfe (Abs. 2); ausdrücklich nicht durch die Vertragsrechts-Unberührtheitsklausel
  des **Art. 3 Abs. 2 UGP-RL** gesperrt.
* **Art. 13 Abs. 1–5**: Wirksame, verhältnismäßige und abschreckende Sanktionen (Abs. 1),
  nicht abschließender Kriterienkatalog (Abs. 2 Buchst. a–f) sowie koordinierte CPC-Geldbußen
  nach Art. 21 VO (EU) 2017/2394:
  - Höchstbetrag mindestens **4 % des Jahresumsatzes in dem (den) betreffenden Mitgliedstaat(en)**
    (Abs. 3, exakt geprüft ohne Division als `100 * hoechstbetrag ≥ 4 * umsatz`, inkl.
    Null-Umsatz-Grenzfall `some 0` ohne `max`-Untergrenze);
  - Ersatz-Höchstbetrag mindestens **2 000 000 EUR** bei nicht verfügbaren Umsatzinformationen
    (Abs. 4) — samt exakter beidseitiger Grenzwerte rund um die kontinuierliche Äquivalenzschwelle
    von **50 000 000 EUR** sowie universellem Satz zur Umsatz-Informations-Asymmetrie (symmetrisch
    zu Art. 8b Abs. 4–5 Klausel-RL 93/13/EWG);
  - **Verfassungsrechtliche Beschränkungsoption (Abs. 3 Satz 2 Buchst. a–b)**: Mitgliedstaatliche
    *Option* (kein unionsrechtliches Verbot nationaler Geldbußen!) „aus verfassungsrechtlichen
    Gründen“ unter dem ausdrücklichen Vorbehalt „Unbeschadet der genannten Verordnung“
    (VO (EU) 2017/2394, insb. Art. 9 Abs. 4 Buchst. h, Abs. 5) — modelliert über
    `VerfassungsoptionLageArt13Abs3` (`ausVerfassungsrechtlichenGruenden : Option Bool := none`,
    `istCpcVerfahren : Bool`, `mitgliedstaatNutztVerfassungsoption : Bool`) und
    `LesartArt13Abs3Satz2`.

Lesarten:
* `LesartArt11aVertragsbehelfe`: Zur Wendung „sowie gegebenenfalls Preisminderung oder
  Beendigung des Vertrags“ in Art. 11a Abs. 1 Satz 1 — `vertragsbehelfeBeiVertragZwingendZugaenglich`
  versteht „gegebenenfalls“ fallbezogen (bei vertragsbezogenen unlauteren Praktiken muss der
  Mitgliedstaat neben Schadenersatz auch Zugang zu Preisminderung oder Vertragsbeendigung
  vorsehen); `mitgliedstaatlicheAuswahlOffen` belässt den Mitgliedstaaten auch bei der
  Bereitstellung der Vertragsbehelfe im Rahmen des Art. 11a Abs. 1 Satz 2 einen eigenen
  Gestaltungsspielraum (`.offen`).
* `LesartArt13Abs3Satz2`: Zwei unabhängige Auslegungsdimensionen zu Art. 13 Abs. 3 Satz 2
  („Unbeschadet der genannten Verordnung können die Mitgliedstaaten die Verhängung von Geldbußen
  aus verfassungsrechtlichen Gründen beschränken auf …“):
  - Dimension (a) `LesartUnbeschadetCpc`: Wahrung der CPC-Bußgeldbefugnisse nach VO (EU) 2017/2394
    (Art. 9 Abs. 4 Buchst. h, Abs. 5) selbst bei Inanspruchnahme der Verfassungsoption
    (`.cpcBussgeldbefugnisseBleibenUnberuehrt`) vs. Entbindung auch von der CPC-Bußgeldpflicht
    für Generalklausel-Erstverstöße (`.verfassungsoptionEntbindetAuchImCpc`).
  - Dimension (b) `LesartReichweiteVerfassungsoption`: Beschränkungsoption greift nur für
    CPC-Geldbußen (`.nurCpcGeldbussen`) vs. für alle Geldbußen auch außerhalb von CPC-Verfahren
    (`.alleGeldbussenAuchAusserhalbCpc`).

Nicht modelliert:
* Nationales Prozess-, Schadenersatz- und Verjährungsrecht (Art. 11a Abs. 1 Satz 2, ErwG 21)
  sowie konkrete Straf- oder Bußgeldzumessung im Einzelfall (innerhalb zulässiger Obergrenzen
  ehrlich `.offen` wegen des nicht abschließenden Katalogs in Art. 13 Abs. 2).
* Änderungen anderer Rechtsakte in Art. 14–16 sowie Informations- und Berichtspflichten der
  Art. 17–18.
-/

namespace EuLawLean.UGP

open EuLawLean

/-! ## Wörtliche Zitate (`02005L0029-20260927`, ErwG 21 aus `32005L0029`) -/

def art10 : Zitat := zitat "02005L0029-20260927" "Art. 10"
  "Diese Richtlinie schließt die Kontrolle — die von den Mitgliedstaaten gefördert werden kann — \
  unlauterer Geschäftspraktiken durch die Urheber von Kodizes und die Inanspruchnahme solcher \
  Einrichtungen durch die in Artikel 11 genannten Personen oder Organisationen nicht aus, wenn \
  entsprechende Verfahren vor solchen Einrichtungen zusätzlich zu den Gerichts- oder \
  Verwaltungsverfahren gemäß dem genannten Artikel zur Verfügung stehen. Die Inanspruchnahme \
  derartiger Kontrolleinrichtungen bedeutet keineswegs einen Verzicht auf einen Rechtsbehelf vor \
  einem Gericht oder einer Verwaltungsbehörde gemäß Artikel 11."

def art11_1 : Zitat := zitat "02005L0029-20260927" "Art. 11 Abs. 1"
  "Die Mitgliedstaaten stellen im Interesse der Verbraucher sicher, dass geeignete und wirksame \
  Mittel zur Bekämpfung unlauterer Geschäftspraktiken vorhanden sind, um die Einhaltung dieser \
  Richtlinie durchzusetzen. Diese Mittel umfassen Rechtsvorschriften, die es Personen oder \
  Organisationen, die nach dem nationalen Recht ein berechtigtes Interesse an der Bekämpfung \
  unlauterer Geschäftspraktiken haben, einschließlich Mitbewerbern, gestatten, a) gerichtlich \
  gegen solche unlauteren Geschäftspraktiken vorzugehen und/oder b) gegen solche unlauteren \
  Geschäftspraktiken ein Verfahren bei einer Verwaltungsbehörde einzuleiten, die für die \
  Entscheidung über Beschwerden oder für die Einleitung eines geeigneten gerichtlichen Verfahrens \
  zuständig ist."

def art11_1_grenzueberschreitend : Zitat := zitat "02005L0029-20260927" "Art. 11 Abs. 1"
  "Diese Rechtsbehelfe stehen unabhängig davon zur Verfügung, ob die Verbraucher sich im \
  Hoheitsgebiet des Mitgliedstaats, in dem der Gewerbetreibende niedergelassen ist, oder in einem \
  anderen Mitgliedstaat befinden."

def art11_2 : Zitat := zitat "02005L0029-20260927" "Art. 11 Abs. 2"
  "Im Rahmen der in Absatz 1 genannten Rechtsvorschriften übertragen die Mitgliedstaaten den \
  Gerichten oder Verwaltungsbehörden Befugnisse, die sie ermächtigen, in Fällen, in denen sie \
  diese Maßnahmen unter Berücksichtigung aller betroffenen Interessen und insbesondere des \
  öffentlichen Interesses für erforderlich halten, a) die Einstellung der unlauteren \
  Geschäftspraktiken anzuordnen oder ein geeignetes gerichtliches Verfahren zur Anordnung der \
  Einstellung der betreffenden unlauteren Geschäftspraxis einzuleiten, oder b) falls die \
  unlautere Geschäftspraxis noch nicht angewandt wurde, ihre Anwendung jedoch bevorsteht, diese \
  Praxis zu verbieten oder ein geeignetes gerichtliches Verfahren zur Anordnung des Verbots \
  dieser Praxis einzuleiten, auch wenn kein tatsächlicher Verlust oder Schaden bzw. Vorsatz oder \
  Fahrlässigkeit seitens des Gewerbetreibenden nachweisbar ist."

def art11_3_uabs2 : Zitat := zitat "02005L0029-20260927" "Art. 11 Abs. 3"
  "Werden die in Absatz 2 genannten Befugnisse ausschließlich von einer Verwaltungsbehörde \
  ausgeübt, so sind die Entscheidungen stets zu begründen. In diesem Fall sind ferner Verfahren \
  vorzusehen, in denen eine fehlerhafte oder unsachgemäße Ausübung der Befugnisse durch die \
  Verwaltungsbehörde oder eine fehlerhafte oder unsachgemäße Nichtausübung dieser Befugnisse von \
  den Gerichten überprüft werden kann."

def art11a_1 : Zitat := zitat "02005L0029-20260927" "Art. 11a Abs. 1"
  "Verbraucher, die durch unlautere Geschäftspraktiken geschädigt wurden, haben Zugang zu \
  angemessenen und wirksamen Rechtsbehelfen, einschließlich Ersatz des dem Verbraucher entstandenen \
  Schadens sowie gegebenenfalls Preisminderung oder Beendigung des Vertrags. Die Mitgliedstaaten \
  können die Voraussetzungen für die Anwendung und die Folgen der Rechtsbehelfe festlegen. Die \
  Mitgliedstaaten können gegebenenfalls die Schwere und Art der unlauteren Geschäftspraktik, den \
  dem Verbraucher entstandenen Schaden sowie weitere relevante Umstände berücksichtigen."

def art11a_2 : Zitat := zitat "02005L0029-20260927" "Art. 11a Abs. 2"
  "Diese Rechtsbehelfe berühren nicht die Anwendung anderer Rechtsbehelfe, die den Verbrauchern \
  nach dem Unionsrecht oder dem nationalen Recht zur Verfügung stehen."

def art12 : Zitat := zitat "02005L0029-20260927" "Art. 12"
  "Die Mitgliedstaaten übertragen den Gerichten oder Verwaltungsbehörden Befugnisse, die sie \
  ermächtigen, in den in Artikel 11 vorgesehenen Verfahren vor den Zivilgerichten oder \
  Verwaltungsbehörden a) vom Gewerbetreibenden den Beweis der Richtigkeit von \
  Tatsachenbehauptungen im Zusammenhang mit einer Geschäftspraxis zu verlangen, wenn ein solches \
  Verlangen unter Berücksichtigung der berechtigten Interessen des Gewerbetreibenden und anderer \
  Verfahrensbeteiligter im Hinblick auf die Umstände des Einzelfalls angemessen erscheint, und b) \
  Tatsachenbehauptungen als unrichtig anzusehen, wenn der gemäß Buchstabe a verlangte Beweis \
  nicht angetreten wird oder wenn er von dem Gericht oder der Verwaltungsbehörde für unzureichend \
  erachtet wird."

def art13_1 : Zitat := zitat "02005L0029-20260927" "Art. 13 Abs. 1"
  "Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen die gemäß \
  dieser Richtlinie erlassenen nationalen Vorschriften zu verhängen sind, und treffen alle für die \
  Anwendung der Sanktionen erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein."

def art13_2_a_d : Zitat := zitat "02005L0029-20260927" "Art. 13 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass bei der Verhängung der Sanktionen folgende als nicht \
  abschließend zu verstehende und beispielhafte Kriterien, sofern zutreffend, berücksichtigt \
  werden: a) die Art, die Schwere, der Umfang und die Dauer des Verstoßes; b) Maßnahmen des \
  Gewerbetreibenden zur Minderung oder Beseitigung des Schadens, der Verbrauchern entstanden ist; \
  c) frühere Verstöße des Gewerbetreibenden; d) vom Gewerbetreibenden aufgrund des Verstoßes \
  erlangte finanzielle Vorteile oder vermiedene Verluste, wenn dazu die entsprechenden Daten \
  verfügbar sind;"

def art13_3 : Zitat := zitat "02005L0029-20260927" "Art. 13 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass im Rahmen der Verhängung von Sanktionen nach Artikel \
  21 der Verordnung (EU) 2017/2394 entweder Geldbußen im Verwaltungsverfahren verhängt werden \
  können oder gerichtliche Verfahren zur Verhängung von Geldbußen eingeleitet werden können oder \
  beides erfolgen kann, wobei sich der Höchstbetrag solcher Geldbußen auf mindestens 4 % des \
  Jahresumsatzes des Gewerbetreibenden in dem (den) betreffenden Mitgliedstaat(en) beläuft. \
  Unbeschadet der genannten Verordnung können die Mitgliedstaaten die Verhängung von Geldbußen \
  aus verfassungsrechtlichen Gründen beschränken auf: a) Verstöße gegen die Artikel 6, 7, 8 und 9 \
  sowie gegen Anhang I dieser Richtlinie und b) die fortgesetzte Anwendung einer Geschäftspraktik \
  durch einen Gewerbetreibenden, die von der zuständigen nationalen Behörde oder dem zuständigen \
  nationalen Gericht als unlauter eingestuft worden ist, wenn diese Geschäftspraktik keinen \
  Verstoß gemäß Buchstaben a darstellt."

def art13_4 : Zitat := zitat "02005L0029-20260927" "Art. 13 Abs. 4"
  "Für den Fall, dass eine Geldbuße gemäß Absatz 3 zu verhängen ist, jedoch keine Informationen \
  über den Jahresumsatz des Gewerbetreibenden verfügbar sind, sehen die Mitgliedstaaten die \
  Möglichkeit der Verhängung von Geldbußen mit einem Höchstbetrag von mindestens 2 Mio. EUR vor."

def art13_5 : Zitat := zitat "02005L0029-20260927" "Art. 13 Abs. 5"
  "Die Mitgliedstaaten teilen der Kommission ihre Vorschriften und Maßnahmen nach Absatz 1 bis \
  zum 28. November 2021 mit und unterrichten sie unverzüglich über etwaige spätere Änderungen \
  dieser Vorschriften und Maßnahmen."

def art19 : Zitat := zitat "02005L0029-20260927" "Art. 19"
  "Die Mitgliedstaaten erlassen und veröffentlichen bis zum 12. Juni 2007 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie setzen \
  die Kommission davon und von allen späteren Änderungen unverzüglich in Kenntnis. Sie wenden \
  diese Vorschriften ab dem 12. Dezember 2007 an."

def art20 : Zitat := zitat "02005L0029-20260927" "Art. 20"
  "Diese Richtlinie tritt am Tag nach ihrer Veröffentlichung im Amtsblatt der Europäischen Union \
  in Kraft."

def erwg21_beweislast : Zitat := zitat "32005L0029" "ErwG 21"
  "Zwar wird die Beweislast vom nationalen Recht bestimmt, die Gerichte und Verwaltungsbehörden \
  sollten aber in die Lage versetzt werden, von Gewerbetreibenden zu verlangen, dass sie den \
  Beweis für die Richtigkeit der von ihnen behaupteten Tatsachen erbringen."

/-! ## Art. 10, Art. 11 und Art. 12: Verhaltenskodizes, Durchsetzung und Tatsachenbeweis -/

/-- Art. 10 Abs. 2: Bedeutet die Inanspruchnahme einer Verhaltenskodex-Kontrolleinrichtung einen
    Verzicht auf einen gerichtlichen oder behördlichen Rechtsbehelf gemäß Art. 11?
    Niemals (`.nein`). -/
def kodexVerfahrenBedeutetVerzichtArt10 (_inanspruchnahmeKodexStelle : Bool) : Ergebnis :=
  .nein

/-- Art. 11 Abs. 1 und 3: National gewählter Durchsetzungsweg. -/
inductive DurchsetzungsStrukturArt11 where
  | nurGerichte
  | gerichteUndVerwaltungsbehoerde
  | ausschliesslichVerwaltungsbehoerde
deriving DecidableEq, Repr

/-- Art. 11 Abs. 3 UAbs. 2: Bei ausschließlicher Ausübung der Befugnisse nach Abs. 2 durch eine
    Verwaltungsbehörde sind stets eine Begründungspflicht und gerichtliche Überprüfung
    vorzusehen. -/
structure BehoerdenGarantienArt11Abs3 where
  struktur : DurchsetzungsStrukturArt11
  entscheidungenStetsBegruendet : Bool
  gerichtlicheUeberpruefungVorgesehen : Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 3 UAbs. 2: Genügt die Behördenausgestaltung den zwingenden Garantien? -/
def behoerdenGarantienKonformArt11Abs3 (b : BehoerdenGarantienArt11Abs3) : Ergebnis :=
  match b.struktur with
  | .ausschliesslichVerwaltungsbehoerde =>
    if b.entscheidungenStetsBegruendet && b.gerichtlicheUeberpruefungVorgesehen then .ja else .nein
  | _ => .ja

/-- Art. 11 Abs. 2: Sachverhalt zur Anordnung der Einstellung oder des präventiven Verbots einer
    unlauteren Geschäftspraxis. -/
structure EinstellungsAnordnungLageArt11Abs2 where
  /-- Steht die Unlauterkeit der Geschäftspraxis (Anhang I, Art. 6–9 oder Art. 5 Abs. 2) fest? -/
  praxisUnlauter : Ergebnis
  /-- Wurde die Praxis bereits angewandt oder steht ihre Anwendung unmittelbar bevor? -/
  angewandtOderBevorstehend : Bool
  /-- Ist ein tatsächlicher Verlust oder Schaden nachweisbar? (Für Art. 11 Abs. 2 NICHT nötig!) -/
  tatsaechlicherSchadenNachweisbar : Bool
  /-- Ist Vorsatz oder Fahrlässigkeit des Gewerbetreibenden nachweisbar? (Für Art. 11 Abs. 2
      NICHT nötig!) -/
  vorsatzOderFahrlaessigkeitNachweisbar : Bool
  /-- Hält das Gericht oder die Behörde die Maßnahme unter Berücksichtigung aller betroffenen
      Interessen und insbesondere des öffentlichen Interesses für erforderlich? -/
  imOeffentlichenInteresseErforderlich : Option Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 2: Ist die Anordnung der Einstellung (Buchst. a) oder des präventiven Verbots
    (Buchst. b) unionsrechtlich zulässig?
    Weder Schaden noch Verschulden (Vorsatz/Fahrlässigkeit) sind Tatbestandsvoraussetzung. -/
def einstellungOderVerbotZulaessigArt11Abs2 (e : EinstellungsAnordnungLageArt11Abs2) : Ergebnis :=
  if !e.angewandtOderBevorstehend then .nein
  else
    ergebnisUnd e.praxisUnlauter (optionBoolZuErgebnis e.imOeffentlichenInteresseErforderlich)

/-- Art. 12: Sachverhalt zur Begründung von Tatsachenbehauptungen durch den Gewerbetreibenden. -/
structure TatsachenbeweisLageArt12 where
  /-- Verlangt Gericht oder Verwaltungsbehörde in einem Art.-11-Verfahren den Beweis der
      Richtigkeit einer Tatsachenbehauptung? -/
  beweisVerlangt : Bool
  /-- Erscheint das Verlangen unter Berücksichtigung der berechtigten Interessen im Einzelfall
      angemessen (Buchst. a)? -/
  verlangenAngemessen : Option Bool
  /-- Wurde der verlangte Beweis angetreten und als zureichend erachtet (Buchst. b)? -/
  beweisAngetretenUndZureichend : Option Bool
deriving DecidableEq, Repr

/-- Art. 12 Buchst. b: Darf das Gericht oder die Verwaltungsbehörde die Tatsachenbehauptung als
    unrichtig ansehen? -/
def tatsachenbehauptungAlsUnrichtigAnzusehenArt12 (t : TatsachenbeweisLageArt12) : Ergebnis :=
  if !t.beweisVerlangt then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis t.verlangenAngemessen)
      (optionBoolNichtZuErgebnis t.beweisAngetretenUndZureichend)

/-! ## Art. 11a: Individuelle Verbraucherrechtsbehelfe (Omnibus-RL (EU) 2019/2161) -/

/-- Art. 11a Abs. 1: Die drei im Normtext ausdrücklich genannten individuellen Rechtsbehelfe. -/
inductive VerbraucherRechtsbehelfArt11a where
  | schadenersatz
  | preisminderung
  | vertragsbeendigung
deriving DecidableEq, Repr

/-- Lesarten zur Wendung „sowie gegebenenfalls Preisminderung oder Beendigung des Vertrags“ in
    Art. 11a Abs. 1 Satz 1. -/
inductive LesartArt11aVertragsbehelfe where
  /-- Fallbezogene Lesart: Bei bestehendem, durch unlautere Praxis beeinflusstem Vertrag muss der
      Mitgliedstaat neben Schadenersatz auch Zugang zu Preisminderung oder Vertragsbeendigung
      bereitstellen. -/
  | vertragsbehelfeBeiVertragZwingendZugaenglich
  /-- Offene Lesart: Auch bei bestehendem Vertrag belässt „gegebenenfalls“ i. V. m. Abs. 1
      Satz 2 den Mitgliedstaaten einen eigenen Ausgestaltungsspielraum für Vertragsbehelfe. -/
  | mitgliedstaatlicheAuswahlOffen
deriving DecidableEq, Repr

/-- Art. 11a Abs. 1: Muss ein Mitgliedstaat dem Grunde nach Zugang zu dem jeweiligen
    Verbraucherrechtsbehelf vorsehen? -/
def mitgliedstaatMussZugangVorsehenArt11a
    (lesart : LesartArt11aVertragsbehelfe)
    (behelf : VerbraucherRechtsbehelfArt11a)
    (vertragBesteht : Bool) : Ergebnis :=
  match behelf with
  | .schadenersatz => .ja
  | .preisminderung | .vertragsbeendigung =>
    if !vertragBesteht then .nein
    else match lesart with
      | .vertragsbehelfeBeiVertragZwingendZugaenglich => .ja
      | .mitgliedstaatlicheAuswahlOffen => .offen

/-- Art. 11a Abs. 1: Sachverhalt zur konkreten Geltendmachung eines individuellen Rechtsbehelfs
    durch einen geschädigten Verbraucher. -/
structure IndividualRechtsbehelfLageArt11a where
  /-- Wurde der Verbraucher durch eine unlautere Geschäftspraxis geschädigt? -/
  durchUnlauterePraxisGeschaedigt : Bool
  /-- Begehrter Rechtsbehelf. -/
  behelf : VerbraucherRechtsbehelfArt11a
  /-- Besteht ein Vertrag zwischen Verbraucher und Gewerbetreibendem? -/
  vertragBesteht : Bool
  /-- Sind die nach Art. 11a Abs. 1 Satz 2–3 vom Mitgliedstaat festgelegten Voraussetzungen
      (einschließlich Schwere, Art der Praxis, Schaden, Kausalität/Verschulden) erfüllt? -/
  nationaleVoraussetzungenErfuellt : Option Bool
deriving DecidableEq, Repr

/-- Art. 11a Abs. 1: Besteht im konkreten Einzelfall ein durchsetzbarer Anspruch auf den
    begehrten Rechtsbehelf?
    Ohne die mitgliedstaatlich festgelegten Voraussetzungen (`none`) bleibt der konkrete Anspruch
    trotz feststehender Schädigung unionsrechtlich ehrlich `.offen`. -/
def konkreterIndividualAnspruchArt11a (l : IndividualRechtsbehelfLageArt11a) : Ergebnis :=
  if !l.durchUnlauterePraxisGeschaedigt then .nein
  else
    match l.behelf with
    | .schadenersatz => optionBoolZuErgebnis l.nationaleVoraussetzungenErfuellt
    | .preisminderung | .vertragsbeendigung =>
      if !l.vertragBesteht then .nein
      else optionBoolZuErgebnis l.nationaleVoraussetzungenErfuellt

/-! ## Art. 13: Sanktionen, 4-%- und 2-Mio.-EUR-CPC-Rahmen sowie Verfassungsoption (Abs. 3 Satz 2) -/

/-- Art. 13 Abs. 2 Buchst. a–f: Nicht abschließender Kriterienkatalog für die
    Sanktionsbemessung. -/
structure SanktionsKriterienArt13Abs2 where
  artSchwereUmfangDauer_a : Bool
  schadensminderungDurchGewerbetreibenden_b : Bool
  fruehereVerstoesse_c : Bool
  finanzielleVorteileOderVermiedeneVerluste_d : Bool
  grenzueberschreitendeSanktionenCPC_e : Bool
  sonstigeErschwerendeOderMilderndeUmstaende_f : Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3 Satz 2 Buchst. a–b: Einordnung der verletzten UGP-Norm für die
    mitgliedstaatliche Beschränkungsoption. -/
inductive VerstossKategorieArt13Abs3 where
  /-- Verstoß gegen Art. 6, 7, 8, 9 oder Anhang I (Buchst. a). -/
  | art6Bis9OderAnhangI
  /-- Erstmaliger Verstoß allein gegen die Generalklausel Art. 5 Abs. 2 (ohne vorherige
      behördliche oder gerichtliche Unlauterkeitsfeststellung). -/
  | generalklauselArt5Abs2Erstverstoss
  /-- Fortgesetzte Anwendung einer allein nach Art. 5 Abs. 2 unlauteren Geschäftspraxis nach
      behördlicher oder gerichtlicher Unlauterkeitsfeststellung (Buchst. b). -/
  | generalklauselArt5Abs2FortgesetztNachFeststellung
deriving DecidableEq, Repr

/-- Dimension (a) zu Art. 13 Abs. 3 Satz 2 („Unbeschadet der genannten Verordnung“):
    Wirkung des Vorbehalts zugunsten der VO (EU) 2017/2394 (insb. Art. 9 Abs. 4 Buchst. h,
    Abs. 5 und Art. 21) im koordinierten CPC-Verfahren. -/
inductive LesartUnbeschadetCpc where
  /-- „Unbeschadet der genannten Verordnung“ wahrt die CPC-Bußgeldbefugnisse nach VO (EU)
      2017/2394 (Art. 9 Abs. 4 Buchst. h, Abs. 5) selbst bei Inanspruchnahme der
      Verfassungsoption (keine Entbindung von der CPC-Bußgeldpflicht). -/
  | cpcBussgeldbefugnisseBleibenUnberuehrt
  /-- Die Verfassungsoption entbindet den Mitgliedstaat auch im koordinierten CPC-Verfahren nach
      Art. 21 VO (EU) 2017/2394 von der Pflicht, Generalklausel-Erstverstöße mit Geldbußen zu
      bewehren („unbeschadet“ wahrt lediglich die übrigen CPC-Verfahrensbefugnisse). -/
  | verfassungsoptionEntbindetAuchImCpc
deriving DecidableEq, Repr

/-- Dimension (b) zu Art. 13 Abs. 3 Satz 2 („die Verhängung von Geldbußen“):
    Sachliche Reichweite der mitgliedstaatlichen Verfassungsoption. -/
inductive LesartReichweiteVerfassungsoption where
  /-- Systematisch-enge Lesart (Stellung in Abs. 3): Option betrifft allein CPC-Geldbußen nach
      Art. 13 Abs. 3 Satz 1. -/
  | nurCpcGeldbussen
  /-- Wortlaut-weite Lesart („die Verhängung von Geldbußen“ statt „solcher Geldbußen“):
      Option betrifft sämtliche Geldbußen sowohl im CPC- als auch im Nicht-CPC-Verfahren. -/
  | alleGeldbussenAuchAusserhalbCpc
deriving DecidableEq, Repr

/-- Kombinierte Lesart zu Art. 13 Abs. 3 Satz 2 aus beiden Auslegungsdimensionen:
    (a) Verhältnis zu VO (EU) 2017/2394 („Unbeschadet der genannten Verordnung“) und
    (b) sachliche Reichweite (nur CPC-Geldbußen vs. alle Geldbußen). -/
structure LesartArt13Abs3Satz2 where
  unbeschadetCpc : LesartUnbeschadetCpc
  reichweite : LesartReichweiteVerfassungsoption
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3 Satz 2: Sachverhalt zur mitgliedstaatlichen Verfassungsoption.
    Wichtig: Art. 13 Abs. 3 Satz 2 ist eine bloße **Mitgliedstaatsoption** („können …
    beschränken“), kein unionsrechtliches Verbot nationaler Geldbußen gegen
    Generalklausel-Erstverstöße; zudem setzt sie ausdrücklich **verfassungsrechtliche Gründe**
    voraus (`ausVerfassungsrechtlichenGruenden : Option Bool := none`). -/
structure VerfassungsoptionLageArt13Abs3 where
  /-- Handelt es sich um ein koordiniertes CPC-Verfahren nach Art. 21 VO (EU) 2017/2394? -/
  istCpcVerfahren : Bool
  /-- Betroffene Verstoßkategorie nach Art. 13 Abs. 3 Satz 2 Buchst. a–b. -/
  verstoss : VerstossKategorieArt13Abs3
  /-- Macht der Mitgliedstaat von der Beschränkungsoption nach Art. 13 Abs. 3 Satz 2 Gebrauch? -/
  mitgliedstaatNutztVerfassungsoption : Bool
  /-- Besteht tatsächlich ein verfassungsrechtlicher Grund („aus verfassungsrechtlichen Gründen“,
      etwa straf- oder bußgeldrechtliches Bestimmtheitsgebot)? `none` = offen. -/
  ausVerfassungsrechtlichenGruenden : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3 Satz 2: Entbindet die mitgliedstaatliche Verfassungsoption den Mitgliedstaat
    unter der gewählten `lesart` von der unionsrechtlichen Bußgeldpflicht für den jeweiligen
    Verstoß?
    * `.nein`, wenn der Mitgliedstaat die Option nicht nutzt, ein Verstoß gegen Buchst. a
      (Art. 6–9/Anhang I) oder Buchst. b (fortgesetzte Praxis nach Feststellung) vorliegt,
      verfassungsrechtliche Gründe fehlen (`some false`) oder die gewählte `lesart` das
      Verfahren nicht erfasst.
    * `.ja` nur bei Generalklausel-Erstverstoß mit genutzter Option, feststehenden
      verfassungsrechtlichen Gründen (`some true`) und Erfassung unter `lesart`.
    * `.offen`, wenn es im erfassten Fall allein an der Klärung von
      `ausVerfassungsrechtlichenGruenden` (`none`) hängt. -/
def verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
    (lesart : LesartArt13Abs3Satz2)
    (v : VerfassungsoptionLageArt13Abs3) : Ergebnis :=
  if !v.mitgliedstaatNutztVerfassungsoption then .nein
  else match v.verstoss with
    | .art6Bis9OderAnhangI => .nein
    | .generalklauselArt5Abs2FortgesetztNachFeststellung => .nein
    | .generalklauselArt5Abs2Erstverstoss =>
      if v.istCpcVerfahren then
        match lesart.unbeschadetCpc with
        | .cpcBussgeldbefugnisseBleibenUnberuehrt => .nein
        | .verfassungsoptionEntbindetAuchImCpc =>
          optionBoolZuErgebnis v.ausVerfassungsrechtlichenGruenden
      else
        match lesart.reichweite with
        | .nurCpcGeldbussen => .nein
        | .alleGeldbussenAuchAusserhalbCpc =>
          optionBoolZuErgebnis v.ausVerfassungsrechtlichenGruenden

/-- Art. 13 Abs. 3 Satz 1 i. V. m. Satz 2: Besteht eine unionsrechtliche **Pflicht** des
    Mitgliedstaats, für diesen Verstoß den 4-%- bzw. 2-Mio.-EUR-CPC-Bußgeldrahmen bereitzustellen?
    * Außerhalb eines CPC-Verfahrens nach Art. 21 VO (EU) 2017/2394 besteht keine
      Art.-13-Abs.-3/4-CPC-Rahmenpflicht (`.nein`; es gilt Art. 13 Abs. 1).
    * Im CPC-Verfahren besteht die Rahmenpflicht (`.ja`), sofern die Verfassungsoption nicht
      wirksam entbindet (`.nein` bei wirksamer Entbindung; `.offen` bei ungeklärten
      verfassungsrechtlichen Gründen).
    * Hinweis: `.nein` bedeutet allein das Fehlen einer unionsrechtlichen *Pflicht* zum
      CPC-Bußgeldrahmen — niemals ein unionsrechtliches *Verbot* nationaler Geldbußen! -/
def unionsrechtlicheCpcBussgeldrahmenPflichtArt13
    (lesart : LesartArt13Abs3Satz2)
    (v : VerfassungsoptionLageArt13Abs3) : Ergebnis :=
  if !v.istCpcVerfahren then .nein
  else ergebnisNicht (verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3 lesart v)

/-- Fester Mindest-Höchstbetrag bei fehlenden Umsatzinformationen (Art. 13 Abs. 4): 2 000 000 EUR. -/
def mindestHoechstbetragFestEUR : Nat := 2000000

/-- Kontinuierliche Äquivalenzschwelle zwischen Art. 13 Abs. 3 (4 % des Jahresumsatzes) und
    Art. 13 Abs. 4 (2 000 000 EUR): exakt `50 000 000 EUR` (`4 % * 50 000 000 = 2 000 000`). -/
def umsatzAequivalenzGrenzeEUR : Nat := 50000000

/-- Art. 13 Abs. 3 und 4: Mindest-Höchstbetrag für Geldbußen bei koordinierten CPC-Verstößen
    nach Art. 21 VO (EU) 2017/2394 (ohne Division in ganzen EUR):
    * Sind Umsatzinformationen verfügbar (`some umsatzEur`), muss der nationale Höchstbetrag
      mindestens `4 %` des Jahresumsatzes im bzw. in den betreffenden Mitgliedstaat(en) erreichen:
      `100 * hoechstbetragEur ≥ 4 * umsatzEur` (beachte den Null-Umsatz-Grenzfall `some 0`, bei
      dem mangels `max`-Untergrenze bereits `0 EUR` der 4-%-Formel genügt).
    * Sind keine Umsatzinformationen verfügbar (`none`), muss der nationale Höchstbetrag
      mindestens `2 000 000 EUR` erreichen (Art. 13 Abs. 4). -/
def mindestHoechstbetragKonformArt13Abs3Und4
    (jahresumsatzBetroffeneMSEur : Option Nat)
    (nationalerHoechstbetragEur : Nat) : Bool :=
  match jahresumsatzBetroffeneMSEur with
  | some u => 100 * nationalerHoechstbetragEur ≥ 4 * u
  | none => nationalerHoechstbetragEur ≥ mindestHoechstbetragFestEUR

/-- Art. 13 Abs. 1–4: Sachverhalt zur Prüfung der Richtlinienkonformität eines nationalen
    Bußgeldrahmens und einer konkreten Geldbuße. -/
structure CPCSanktionsLageArt13 where
  optionLage : VerfassungsoptionLageArt13Abs3
  /-- Jahresumsatz in dem (den) betreffenden Mitgliedstaat(en) in EUR (`none` = nicht verfügbar). -/
  jahresumsatzBetroffeneMSEur : Option Nat
  /-- Gesetzlicher Höchstbetrag des Mitgliedstaats in EUR. -/
  nationalerHoechstbetragEur : Nat
  /-- Konkret verhängte oder beabsichtigte Geldbuße in EUR. -/
  konkreteGeldbusseEur : Nat
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3 und 4: Genügt der nationale gesetzliche Höchstbetrag den unionsrechtlichen
    CPC-Mindestvorgaben (4 % Umsatz bzw. 2 Mio. EUR)?
    * Besteht eine CPC-Rahmenpflicht (`.ja`), wird exakt gegen `mindestHoechstbetragKonformArt13Abs3Und4`
      geprüft (`.ja` / `.nein`).
    * Besteht mangels CPC-Verfahren oder wegen wirksamer Verfassungsoption keine CPC-Rahmenpflicht
      (`.nein`), gelten allein die allgemeinen Grundsätze des Art. 13 Abs. 1 (wirksam,
      verhältnismäßig, abschreckend → `.offen`).
    * Ist das Vorliegen verfassungsrechtlicher Gründe offen (`.offen`), bleibt das Ergebnis bei
      Unterschreitung des 4-%- bzw. 2-Mio.-Rahmens `.offen` und ist bei Einhaltung des Rahmens `.ja`. -/
def cpcHoechstbetragRichtlinienkonformArt13
    (lesart : LesartArt13Abs3Satz2)
    (s : CPCSanktionsLageArt13) : Ergebnis :=
  let rahmenKonform :=
    mindestHoechstbetragKonformArt13Abs3Und4
      s.jahresumsatzBetroffeneMSEur s.nationalerHoechstbetragEur
  match unionsrechtlicheCpcBussgeldrahmenPflichtArt13 lesart s.optionLage with
  | .ja => if rahmenKonform then .ja else .nein
  | .nein => .offen
  | .offen => if rahmenKonform then .ja else .offen

/-- Art. 13 Abs. 1–4: Konkrete Geldbußenbemessung im Verhältnis zum nationalen Höchstbetrag.
    * Überschreitet die konkrete Geldbuße den gesetzlichen Höchstbetrag: `.nein`.
    * Innerhalb des gesetzlichen Rahmens bleibt die konkrete Bemessung wegen des nicht
      abschließenden Kriterienkatalogs des Art. 13 Abs. 2 ehrlich `.offen` — unabhängig davon, ob
      der Mitgliedstaat von der Verfassungsoption des Art. 13 Abs. 3 Satz 2 Gebrauch macht
      (Unionsrecht verbietet nationale Geldbußen gegen Generalklausel-Erstverstöße niemals!). -/
def konkreteGeldbusseImRahmenArt13 (s : CPCSanktionsLageArt13) : Ergebnis :=
  if s.konkreteGeldbusseEur > s.nationalerHoechstbetragEur then .nein
  else .offen

/-! ## Zeitliche Geltung (Art. 19, Art. 13 Abs. 5, Omnibus 2022 und EmpCo 2026) -/

/-- Datum im ganzzahligen Format `JJJJMMTT`. -/
abbrev DatumJMD := Nat

/-- Erstmaliger Anwendungsbeginn der Stammrichtlinie 2005/29/EG nach Art. 19 UAbs. 2:
    12. Dezember 2007 (`20071212`; Umsetzungsfrist 12. Juni 2007 nach Art. 19 UAbs. 1). -/
def stichtagAnwendungArt19 : DatumJMD := 20071212

/-- Mitteilungsfrist der Mitgliedstaaten für Sanktionsvorschriften nach Art. 13 Abs. 5:
    28. November 2021 (`20211128`). -/
def stichtagSanktionsMitteilungArt13Abs5 : DatumJMD := 20211128

/-- Anwendungsbeginn der Omnibus-Änderungen (insb. Art. 11a und Art. 13 Abs. 3–4):
    28. Mai 2022 (`20220528`) gemäß externem **Art. 7 Abs. 1 UAbs. 2 RL (EU) 2019/2161**
    (Umsetzungsfrist 28. November 2021 nach Art. 7 Abs. 1 UAbs. 1 RL (EU) 2019/2161; nicht Teil
    des konsolidierten Art. 19). -/
def stichtagOmnibusAnwendung : DatumJMD := 20220528

/-- Anwendungsbeginn der EmpCo-Änderungen und Konsolidierungsstichtag von `02005L0029-20260927`:
    27. September 2026 (`20260927`) gemäß externem **Art. 4 Abs. 1 UAbs. 2 RL (EU) 2024/825**
    (Umsetzungsfrist **27. März 2026** nach Art. 4 Abs. 1 UAbs. 1 RL (EU) 2024/825; nicht Teil
    des konsolidierten Art. 19). -/
def stichtagEmpCoKonsolidierung : DatumJMD := 20260927

/-- Gilt die Stammrichtlinie 2005/29/EG am Stichtag gemäß Art. 19 UAbs. 2? -/
def stammRichtlinieAnwendbarArt19 (datum : DatumJMD) : Bool :=
  datum ≥ stichtagAnwendungArt19

/-- Gelten die Omnibus-Änderungen (insb. Art. 11a, Art. 13 Abs. 3–4) am Stichtag gemäß externem
    Art. 7 Abs. 1 UAbs. 2 RL (EU) 2019/2161? -/
def omnibusAenderungenAnwendbar (datum : DatumJMD) : Bool :=
  datum ≥ stichtagOmnibusAnwendung

/-- Gilt die konsolidierte Fassung vom 27. 9. 2026 (inkl. EmpCo-Änderungen RL (EU) 2024/825)
    gemäß externem Art. 4 Abs. 1 UAbs. 2 RL (EU) 2024/825? -/
def konsolidierteFassung2026Anwendbar (datum : DatumJMD) : Bool :=
  datum ≥ stichtagEmpCoKonsolidierung

/-! ## Grenzsätze und universelle Theoreme -/

/-- Beidseitige Grenzen zu Art. 10 (kein Verzicht durch Kodexverfahren), Art. 11 (Behördengarantien
    und verschuldens- sowie schadensunabhängige Einstellung) und Art. 12 (Tatsachenbeweis). -/
theorem art10_11_12_durchsetzung_und_beweislast_grenzen :
    -- Art. 10: Inanspruchnahme einer Kodex-Kontrolleinrichtung bedeutet nie einen Verzicht
    kodexVerfahrenBedeutetVerzichtArt10 true = .nein ∧
    kodexVerfahrenBedeutetVerzichtArt10 false = .nein ∧
    -- Art. 11 Abs. 3 UAbs. 2: ausschließliche Behörde braucht stets Begründung & Gerichtskontrolle
    behoerdenGarantienKonformArt11Abs3 ⟨.ausschliesslichVerwaltungsbehoerde, true, true⟩ = .ja ∧
    behoerdenGarantienKonformArt11Abs3 ⟨.ausschliesslichVerwaltungsbehoerde, false, true⟩ = .nein ∧
    behoerdenGarantienKonformArt11Abs3 ⟨.ausschliesslichVerwaltungsbehoerde, true, false⟩ = .nein ∧
    behoerdenGarantienKonformArt11Abs3 ⟨.gerichteUndVerwaltungsbehoerde, false, false⟩ = .ja ∧
    -- Art. 11 Abs. 2: Einstellung/Verbot auch ohne Schaden und ohne Vorsatz/Fahrlässigkeit
    einstellungOderVerbotZulaessigArt11Abs2 ⟨.ja, true, false, false, some true⟩ = .ja ∧
    einstellungOderVerbotZulaessigArt11Abs2 ⟨.ja, false, true, true, some true⟩ = .nein ∧
    einstellungOderVerbotZulaessigArt11Abs2 ⟨.ja, true, false, false, none⟩ = .offen ∧
    -- Art. 12: Unrichtigkeitsfiktion bei fehlendem/unzureichendem Tatsachenbeweis
    tatsachenbehauptungAlsUnrichtigAnzusehenArt12 ⟨true, some true, some false⟩ = .ja ∧
    tatsachenbehauptungAlsUnrichtigAnzusehenArt12 ⟨true, some true, some true⟩ = .nein ∧
    tatsachenbehauptungAlsUnrichtigAnzusehenArt12 ⟨true, some false, some false⟩ = .nein ∧
    tatsachenbehauptungAlsUnrichtigAnzusehenArt12 ⟨false, some true, some false⟩ = .nein ∧
    tatsachenbehauptungAlsUnrichtigAnzusehenArt12 ⟨true, none, some false⟩ = .offen := by
  decide

/-- Universeller Satz zu Art. 11 Abs. 2: Das Fehlen eines nachweisbaren tatsächlichen Schadens
    oder von Vorsatz/Fahrlässigkeit seitens des Gewerbetreibenden hindert eine Einstellungs- oder
    Verbotsanordnung niemals — das Ergebnis hängt nicht von `schaden` oder `verschulden` ab. -/
theorem art11_2_einstellung_ohne_schaden_und_verschulden_universell
    (praxisUnlauter : Ergebnis) (angewandt : Bool) (interesse : Option Bool)
    (schaden1 schaden2 verschulden1 verschulden2 : Bool) :
    einstellungOderVerbotZulaessigArt11Abs2
      ⟨praxisUnlauter, angewandt, schaden1, verschulden1, interesse⟩ =
    einstellungOderVerbotZulaessigArt11Abs2
      ⟨praxisUnlauter, angewandt, schaden2, verschulden2, interesse⟩ := by
  rfl

/-- Beidseitige Grenzen zu Art. 11a (individuelle Verbraucherrechtsbehelfe nach Omnibus-RL
    (EU) 2019/2161). -/
theorem art11a_individuelle_rechtsbehelfe_grenzen :
    -- Zugangspflicht der Mitgliedstaaten nach Art. 11a Abs. 1 Satz 1
    mitgliedstaatMussZugangVorsehenArt11a .vertragsbehelfeBeiVertragZwingendZugaenglich .schadenersatz false = .ja ∧
    mitgliedstaatMussZugangVorsehenArt11a .mitgliedstaatlicheAuswahlOffen .schadenersatz false = .ja ∧
    mitgliedstaatMussZugangVorsehenArt11a .vertragsbehelfeBeiVertragZwingendZugaenglich .preisminderung true = .ja ∧
    mitgliedstaatMussZugangVorsehenArt11a .mitgliedstaatlicheAuswahlOffen .preisminderung true = .offen ∧
    mitgliedstaatMussZugangVorsehenArt11a .vertragsbehelfeBeiVertragZwingendZugaenglich .vertragsbeendigung false = .nein ∧
    -- Konkreter Einzelanspruch nach Art. 11a Abs. 1 Satz 2
    konkreterIndividualAnspruchArt11a ⟨true, .schadenersatz, false, some true⟩ = .ja ∧
    konkreterIndividualAnspruchArt11a ⟨true, .schadenersatz, false, none⟩ = .offen ∧
    konkreterIndividualAnspruchArt11a ⟨false, .schadenersatz, true, some true⟩ = .nein ∧
    konkreterIndividualAnspruchArt11a ⟨true, .vertragsbeendigung, true, some true⟩ = .ja ∧
    konkreterIndividualAnspruchArt11a ⟨true, .vertragsbeendigung, false, some true⟩ = .nein := by
  decide

/-- Verhältnis Art. 3 Abs. 2 zu Art. 11a: Die Vertragsrechts-Unberührtheitsklausel des Art. 3
    Abs. 2 (`betrifftNurVertragsrechtArt3Abs2 = true`) sperrt individuelle Verbraucherrechtsbehelfe
    nach Art. 11a (Schadenersatz, Preisminderung, Vertragsbeendigung) **nicht**
    (`istIndividualrechtsbehelfArt11a = true` → `.ja`), während rein allgemeines Vertragsrecht
    außerhalb von Art. 11a unberührt bleibt (`.nein`). -/
theorem art3_2_sperrt_nicht_art11a_rechtsbehelfe :
    let keineKollision : SektorKollisionArt3Abs4 := ⟨false, false, none⟩
    let vertragsrechtAllgemein : AnwendungsbereichLageArt3 :=
      ⟨.b2c, .ware, .nachAbschluss, some true, keineKollision, true, false, false, false, false⟩
    let art11aVertragsbehelf : AnwendungsbereichLageArt3 :=
      { vertragsrechtAllgemein with istIndividualrechtsbehelfArt11a := true }
    ugpAnwendbarArt3 vertragsrechtAllgemein = .nein ∧
    ugpAnwendbarArt3 art11aVertragsbehelf = .ja ∧
    mitgliedstaatMussZugangVorsehenArt11a .vertragsbehelfeBeiVertragZwingendZugaenglich .vertragsbeendigung true = .ja ∧
    konkreterIndividualAnspruchArt11a ⟨true, .vertragsbeendigung, true, some true⟩ = .ja := by
  decide

/-- Universeller Satz zu Art. 11a Abs. 1 Satz 1 vs. Satz 2: Zwar verpflichtet Art. 11a Abs. 1
    Satz 1 jeden Mitgliedstaat zwingend dazu, geschädigten Verbrauchern Zugang zu Schadenersatz
    zu gewähren (`.ja`), doch bleibt der konkrete Einzelanspruch ohne feststehende nationale
    Anwendungsvoraussetzungen (`none`) wegen Satz 2 unionsrechtlich stets `.offen`. -/
theorem art11a_schadenersatz_ohne_nationale_ausgestaltung_offen
    (lesart : LesartArt11aVertragsbehelfe) (vertragBesteht : Bool) :
    mitgliedstaatMussZugangVorsehenArt11a lesart .schadenersatz vertragBesteht = .ja ∧
    konkreterIndividualAnspruchArt11a ⟨true, .schadenersatz, vertragBesteht, none⟩ = .offen := by
  simp [mitgliedstaatMussZugangVorsehenArt11a, konkreterIndividualAnspruchArt11a,
        optionBoolZuErgebnis]

/-- Beidseitige Grenzen zu Art. 13 (4-%-Jahresumsatz- und 2-Mio.-EUR-Grenze bei CPC-Verstößen
    sowie mitgliedstaatliche Verfassungsoption in Abs. 3 Satz 2). -/
theorem art13_sanktionen_cpc_grenzen :
    let lesartCpcEntbunden : LesartArt13Abs3Satz2 :=
      ⟨.verfassungsoptionEntbindetAuchImCpc, .nurCpcGeldbussen⟩
    let lesartCpcUnberuehrt : LesartArt13Abs3Satz2 :=
      ⟨.cpcBussgeldbefugnisseBleibenUnberuehrt, .alleGeldbussenAuchAusserhalbCpc⟩
    let optCpcStandard : VerfassungsoptionLageArt13Abs3 :=
      ⟨true, .art6Bis9OderAnhangI, false, none⟩
    let optNichtCpc : VerfassungsoptionLageArt13Abs3 :=
      ⟨false, .art6Bis9OderAnhangI, false, none⟩
    let optErstverstoss : VerfassungsoptionLageArt13Abs3 :=
      ⟨true, .generalklauselArt5Abs2Erstverstoss, true, some true⟩
    -- 4-%-Schwelle bei 50 Mio. EUR Umsatz (= exakt 2 000 000 EUR)
    mindestHoechstbetragKonformArt13Abs3Und4 (some 50000000) 2000000 = true ∧
    mindestHoechstbetragKonformArt13Abs3Und4 (some 50000000) 1999999 = false ∧
    -- 2-Mio.-EUR-Ersatzschwelle bei fehlenden Umsatzinformationen (Art. 13 Abs. 4)
    mindestHoechstbetragKonformArt13Abs3Und4 none 2000000 = true ∧
    mindestHoechstbetragKonformArt13Abs3Und4 none 1999999 = false ∧
    -- CPC-Verfahren vs. rein nationales Verfahren
    cpcHoechstbetragRichtlinienkonformArt13 lesartCpcEntbunden ⟨optCpcStandard, some 100000000, 4000000, 1000000⟩ = .ja ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesartCpcEntbunden ⟨optCpcStandard, some 100000000, 3999999, 1000000⟩ = .nein ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesartCpcEntbunden ⟨optNichtCpc, some 100000000, 50000, 10000⟩ = .offen ∧
    -- Verfassungsoption entbindet unter `lesartCpcEntbunden` vom CPC-Rahmen (`.offen`), unter
    -- `lesartCpcUnberuehrt` dagegen nicht (`.nein` bei zu niedrigem Rahmen)
    cpcHoechstbetragRichtlinienkonformArt13 lesartCpcEntbunden ⟨optErstverstoss, none, 0, 0⟩ = .offen ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesartCpcUnberuehrt ⟨optErstverstoss, none, 0, 0⟩ = .nein ∧
    -- Konkrete Geldbuße: EU-Recht verbietet Geldbußen bei Generalklausel-Erstverstoß nicht (`.offen`),
    -- nur Überschreitung des gesetzlichen Höchstbetrags liefert `.nein`
    konkreteGeldbusseImRahmenArt13 ⟨optErstverstoss, none, 2000000, 1⟩ = .offen ∧
    konkreteGeldbusseImRahmenArt13 ⟨optCpcStandard, none, 2000000, 2000001⟩ = .nein ∧
    konkreteGeldbusseImRahmenArt13 ⟨optCpcStandard, none, 2000000, 2000000⟩ = .offen := by
  decide

/-- Divergenz- und Struktursatz zu Art. 13 Abs. 3 Satz 2 („Unbeschadet der genannten Verordnung
    können die Mitgliedstaaten die Verhängung von Geldbußen aus verfassungsrechtlichen Gründen
    beschränken auf …“):
    1. **Dimension (a) — „Unbeschadet der genannten Verordnung“ (VO (EU) 2017/2394, Art. 9 Abs. 4
       Buchst. h, Abs. 5) im CPC-Verfahren (`istCpcVerfahren = true`)**:
       - Unter `.cpcBussgeldbefugnisseBleibenUnberuehrt` entbindet die Option nicht von der
         CPC-Bußgeldpflicht (`.nein`, Rahmenpflicht bleibt `.ja`).
       - Unter `.verfassungsoptionEntbindetAuchImCpc` entbindet die Option bei feststehenden
         verfassungsrechtlichen Gründen (`some true`) von der CPC-Bußgeldpflicht (`.ja`,
         Rahmenpflicht entfällt → `.nein`, was eine bloße Option und kein EU-Bußgeldverbot ist).
    2. **Dimension (b) — Reichweite (nur CPC vs. alle Geldbußen) außerhalb von CPC-Verfahren
       (`istCpcVerfahren = false`)**:
       - Unter `.nurCpcGeldbussen` greift die Option außerhalb von CPC-Verfahren nicht (`.nein`).
       - Unter `.alleGeldbussenAuchAusserhalbCpc` erfasst sie auch Nicht-CPC-Geldbußen (`.ja`).
    3. **Tatbestandsmerkmal „aus verfassungsrechtlichen Gründen“**: Fehlen verfassungsrechtliche
       Gründe (`some false`), entbindet die Option unter **keiner** Lesart (`.nein`); bleiben sie
       offen (`none`), bleibt die Entbindung unter den erfassenden Lesarten ehrlich `.offen`.
    4. **Unbeschränkbarer Kern (Buchst. a und b)**: Für Verstöße gegen Art. 6–9/Anhang I sowie
       fortgesetzte Praktiken nach vorheriger Feststellung entbindet die Option unter **keiner**
       Lesart und unabhängig von verfassungsrechtlichen Gründen jemals (`.nein`; CPC-Pflicht `.ja`). -/
theorem art13_3_satz2_unbeschadet_cpc_lesarten
    (lesart : LesartArt13Abs3Satz2)
    (verfGrund : Option Bool)
    (istCpc : Bool) :
    let cpcErstverstoss : VerfassungsoptionLageArt13Abs3 :=
      ⟨true, .generalklauselArt5Abs2Erstverstoss, true, some true⟩
    let nichtCpcErstverstoss : VerfassungsoptionLageArt13Abs3 :=
      ⟨false, .generalklauselArt5Abs2Erstverstoss, true, some true⟩
    -- Dimension (a): „Unbeschadet der genannten Verordnung“ im CPC-Verfahren
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      ⟨.cpcBussgeldbefugnisseBleibenUnberuehrt, lesart.reichweite⟩ cpcErstverstoss = .nein ∧
    unionsrechtlicheCpcBussgeldrahmenPflichtArt13
      ⟨.cpcBussgeldbefugnisseBleibenUnberuehrt, lesart.reichweite⟩ cpcErstverstoss = .ja ∧
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      ⟨.verfassungsoptionEntbindetAuchImCpc, lesart.reichweite⟩ cpcErstverstoss = .ja ∧
    unionsrechtlicheCpcBussgeldrahmenPflichtArt13
      ⟨.verfassungsoptionEntbindetAuchImCpc, lesart.reichweite⟩ cpcErstverstoss = .nein ∧
    -- Dimension (b): Reichweite außerhalb von CPC-Verfahren
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      ⟨lesart.unbeschadetCpc, .nurCpcGeldbussen⟩ nichtCpcErstverstoss = .nein ∧
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      ⟨lesart.unbeschadetCpc, .alleGeldbussenAuchAusserhalbCpc⟩ nichtCpcErstverstoss = .ja ∧
    -- „aus verfassungsrechtlichen Gründen“: some false sperrt immer; none ergibt .offen
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      lesart ⟨istCpc, .generalklauselArt5Abs2Erstverstoss, true, some false⟩ = .nein ∧
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      ⟨.verfassungsoptionEntbindetAuchImCpc, .alleGeldbussenAuchAusserhalbCpc⟩
      ⟨istCpc, .generalklauselArt5Abs2Erstverstoss, true, none⟩ = .offen ∧
    -- Buchst. a und b bleiben unter jeder Lesart unbeschränkbar
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      lesart ⟨istCpc, .art6Bis9OderAnhangI, true, verfGrund⟩ = .nein ∧
    verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3
      lesart ⟨istCpc, .generalklauselArt5Abs2FortgesetztNachFeststellung, true, verfGrund⟩ = .nein ∧
    unionsrechtlicheCpcBussgeldrahmenPflichtArt13
      lesart ⟨true, .art6Bis9OderAnhangI, true, verfGrund⟩ = .ja ∧
    unionsrechtlicheCpcBussgeldrahmenPflichtArt13
      lesart ⟨true, .generalklauselArt5Abs2FortgesetztNachFeststellung, true, verfGrund⟩ = .ja := by
  cases lesart with
  | mk u r =>
    cases u <;> cases r <;> cases istCpc <;>
      simp [verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3,
            unionsrechtlicheCpcBussgeldrahmenPflichtArt13,
            optionBoolZuErgebnis, ergebnisNicht]

/-- Null-Umsatz-Grenzfall zu Art. 13 Abs. 3 vs. Abs. 4:
    Da Art. 13 Abs. 3 keine `max(2 Mio. EUR, 4 %)`-Untergrenze kennt, genügt bei bekanntem
    Jahresumsatz von `0 EUR` (`some 0`, z. B. Neugründung oder fehlender Umsatz im betroffenen
    Mitgliedstaat) bereits ein Höchstbetrag von `0 EUR` der 4-%-Formel (`true` / `.ja`), während
    bei fehlenden Umsatzinformationen (`none`) nach Art. 13 Abs. 4 mindestens `2 000 000 EUR`
    verlangt werden (`false` / `.nein`). Korrigierend greift bei bekanntem Null-Umsatz allein das
    allgemeine Wirksamkeits- und Abschreckungsgebot des Art. 13 Abs. 1. -/
theorem art13_null_umsatz_grenzfall (lesart : LesartArt13Abs3Satz2) (h : Nat) :
    let optCpc : VerfassungsoptionLageArt13Abs3 := ⟨true, .art6Bis9OderAnhangI, false, none⟩
    mindestHoechstbetragKonformArt13Abs3Und4 (some 0) 0 = true ∧
    mindestHoechstbetragKonformArt13Abs3Und4 (some 0) h = true ∧
    mindestHoechstbetragKonformArt13Abs3Und4 none 0 = false ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, some 0, 0, 0⟩ = .ja ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, none, 0, 0⟩ = .nein := by
  simp [mindestHoechstbetragKonformArt13Abs3Und4, mindestHoechstbetragFestEUR,
        cpcHoechstbetragRichtlinienkonformArt13, unionsrechtlicheCpcBussgeldrahmenPflichtArt13,
        verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3, ergebnisNicht]

/-- Art. 13 Abs. 3 und 4: Exakte beidseitige Grenzwerte rund um die kontinuierliche
    Äquivalenzschwelle von **50 000 000 EUR** Jahresumsatz (`4 % = 2 000 000 EUR`, kein
    Unstetigkeitssprung bei 50 Mio. EUR — symmetrisch zu Art. 8b Abs. 4–5 Klausel-RL 93/13/EWG):
    * Bei bekanntem Jahresumsatz `49 999 975 EUR` genügt ein Höchstbetrag von `1 999 999 EUR`
      (`< 2 Mio. EUR`!), während bei fehlenden Umsatzinformationen `1 999 999 EUR` zu niedrig ist.
    * Exakt bei `50 000 000 EUR` stimmen beide Grenzen bei `2 000 000 EUR` überein.
    * Bei bekanntem Jahresumsatz `50 000 025 EUR` ist ein Höchstbetrag von `2 000 000 EUR` zu
      niedrig (erforderlich: `2 000 001 EUR`), während bei fehlenden Umsatzinformationen
      `2 000 000 EUR` ausreicht. -/
theorem art13_3_und_4_grenzwerte_50mio_beidseitig :
    let lesart : LesartArt13Abs3Satz2 := ⟨.verfassungsoptionEntbindetAuchImCpc, .nurCpcGeldbussen⟩
    let optCpc : VerfassungsoptionLageArt13Abs3 := ⟨true, .art6Bis9OderAnhangI, false, none⟩
    mindestHoechstbetragKonformArt13Abs3Und4 (some 49999975) 1999999 = true ∧
    mindestHoechstbetragKonformArt13Abs3Und4 (some 49999975) 1999998 = false ∧
    mindestHoechstbetragKonformArt13Abs3Und4 none 1999999 = false ∧
    mindestHoechstbetragKonformArt13Abs3Und4 none 2000000 = true ∧
    mindestHoechstbetragKonformArt13Abs3Und4 (some 50000000) 1999999 = false ∧
    mindestHoechstbetragKonformArt13Abs3Und4 (some 50000000) 2000000 = true ∧
    mindestHoechstbetragKonformArt13Abs3Und4 (some 50000025) 2000000 = false ∧
    mindestHoechstbetragKonformArt13Abs3Und4 (some 50000025) 2000001 = true ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, some 49999975, 1999999, 0⟩ = .ja ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, none, 1999999, 0⟩ = .nein ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, some 50000025, 2000000, 0⟩ = .nein ∧
    cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, none, 2000000, 0⟩ = .ja := by
  decide

/-- Universeller Satz zur Umsatz-Informations-Asymmetrie zwischen Art. 13 Abs. 3 und Abs. 4
    (symmetrisch zu Art. 8b Abs. 4–5 Klausel-RL 93/13/EWG):
    Anders als die `max(Festbetrag, x %)`-Regeln etwa im CRA oder der DSGVO sieht Art. 13 keine
    kombinierte Untergrenze vor, sondern eine reine Fallunterscheidung nach Verfügbarkeit von
    Umsatzinformationen:
    1. Für **jeden** Jahresumsatz `u > 50 000 000 EUR` in den betreffenden Mitgliedstaaten genügt
       ein Höchstbetrag von `2 000 000 EUR` bei fehlenden Umsatzinformationen (Abs. 4 → `true` /
       `.ja`), unterschreitet aber den Pflichtrahmen bei bekanntem Umsatz `u` (Abs. 3 → `false` /
       `.nein`).
    2. Für **jeden** Jahresumsatz `u ≤ 49 999 975 EUR` genügt bei bekanntem Umsatz `u` bereits ein
       Höchstbetrag von `1 999 999 EUR` (Abs. 3 → `true` / `.ja`), obwohl bei unbekanntem Umsatz
       mindestens `2 000 000 EUR` verlangt werden (Abs. 4 → `false` / `.nein`). -/
theorem art13_3_und_4_umsatz_informations_asymmetrie_universal
    (lesart : LesartArt13Abs3Satz2) :
    let optCpc : VerfassungsoptionLageArt13Abs3 := ⟨true, .art6Bis9OderAnhangI, false, none⟩
    (∀ u : Nat, u > umsatzAequivalenzGrenzeEUR →
      mindestHoechstbetragKonformArt13Abs3Und4 none mindestHoechstbetragFestEUR = true ∧
      mindestHoechstbetragKonformArt13Abs3Und4 (some u) mindestHoechstbetragFestEUR = false ∧
      cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, none, mindestHoechstbetragFestEUR, 0⟩ = .ja ∧
      cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, some u, mindestHoechstbetragFestEUR, 0⟩ = .nein) ∧
    (∀ u : Nat, u ≤ 49999975 →
      mindestHoechstbetragKonformArt13Abs3Und4 (some u) 1999999 = true ∧
      mindestHoechstbetragKonformArt13Abs3Und4 none 1999999 = false ∧
      cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, some u, 1999999, 0⟩ = .ja ∧
      cpcHoechstbetragRichtlinienkonformArt13 lesart ⟨optCpc, none, 1999999, 0⟩ = .nein) := by
  constructor
  · intro u hu
    simp only [umsatzAequivalenzGrenzeEUR] at hu
    simp [mindestHoechstbetragKonformArt13Abs3Und4, mindestHoechstbetragFestEUR,
          cpcHoechstbetragRichtlinienkonformArt13, unionsrechtlicheCpcBussgeldrahmenPflichtArt13,
          verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3, ergebnisNicht]
    omega
  · intro u hu
    simp [mindestHoechstbetragKonformArt13Abs3Und4, mindestHoechstbetragFestEUR,
          cpcHoechstbetragRichtlinienkonformArt13, unionsrechtlicheCpcBussgeldrahmenPflichtArt13,
          verfassungsoptionEntbindetVonBussgeldpflichtArt13Abs3, ergebnisNicht]
    omega

/-- Beidseitige Stichtagsgrenzen zur zeitlichen Geltung:
    * Art. 19 UAbs. 2 (Stammrichtlinie): 12. 12. 2007 (`20071212`);
    * externer Art. 7 Abs. 1 UAbs. 2 RL (EU) 2019/2161 (Omnibus, Art. 11a & Art. 13 Abs. 3–4):
      28. 5. 2022 (`20220528`);
    * externer Art. 4 Abs. 1 UAbs. 2 RL (EU) 2024/825 (EmpCo-Konsolidierung `02005L0029-20260927`):
      27. 9. 2026 (`20260927`). -/
theorem zeitliche_geltung_grenzen :
    stammRichtlinieAnwendbarArt19 20071211 = false ∧
    stammRichtlinieAnwendbarArt19 20071212 = true ∧
    omnibusAenderungenAnwendbar 20220527 = false ∧
    omnibusAenderungenAnwendbar 20220528 = true ∧
    konsolidierteFassung2026Anwendbar 20260926 = false ∧
    konsolidierteFassung2026Anwendbar 20260927 = true := by
  decide

end EuLawLean.UGP
