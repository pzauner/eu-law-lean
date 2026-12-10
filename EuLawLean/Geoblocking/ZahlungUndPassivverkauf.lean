import EuLawLean.Geoblocking.WarenUndDienste

/-!
# Geoblocking-Verordnung: Zahlungen, Passivverkauf, Durchsetzung und Stichtage (Art. 5–8, Art. 10–11 VO (EU) 2018/302)

Fassung: Erstfassung im Amtsblatt ABl. L 60 I vom 2. 3. 2018, S. 1 (`32018R0302`, nicht geändert)
der Verordnung (EU) 2018/302 (Geoblocking-Verordnung).

Modelliert:
* Art. 5 Abs. 1 bis 3 und ErwG 32–33 (Nichtdiskriminierung bei Zahlungsvorgängen):
  - **Abs. 1:** Verbot unterschiedlicher Zahlungsbedingungen innerhalb der vom Anbieter akzeptierten
    Zahlungsmethoden wegen Kundenherkunft, Standort des Zahlungskontos, Niederlassungsort des
    Zahlungsdienstleisters oder Ausstellungsort des Zahlungsinstruments innerhalb der Union, sofern
    kumulativ (a) eine elektronische Transaktion durch Überweisung, Lastschrift oder
    kartengebundenes Zahlungsinstrument innerhalb derselben Zahlungsmarke und Zahlungskategorie
    vorliegt, (b) die Authentifizierungsanforderungen der PSD2 (RL (EU) 2015/2366 — starke
    Kundenauthentifizierung) erfüllt sind und (c) in einer vom Anbieter akzeptierten Währung
    gezahlt wird.
  - **Abs. 2:** Objektiv gerechtfertigtes Zurückbehaltungsrecht an Waren oder Dienstleistungen bis
    zum Erhalt der Bestätigung, dass der Zahlungsvorgang ordnungsgemäß eingeleitet wurde.
  - **Abs. 3:** Das grundsätzliche Surcharging-Verbot für durch Kapitel II der VO (EU) 2015/751
    regulierte Karten sowie für Zahlungsdienste im Anwendungsbereich der SEPA-VO (EU) Nr. 260/2012
    folgt aus **Art. 62 Abs. 4 PSD2 (RL (EU) 2015/2366)**; Art. 5 Abs. 3 Geoblocking-VO stellt klar,
    dass Art. 5 Abs. 1 keine darüber hinausgehenden Beschränkungen für nicht regulierte Karten oder
    außerhalb der SEPA-VO liegende Zahlungsdienste begründet — vorbehaltlich nationaler Verbote
    oder Einschränkungen nach **Art. 62 Abs. 5 PSD2** und der Deckelung auf die unmittelbaren
    Kosten des Anbieters (exakte Cent-Kante, Art. 5 Abs. 3 Satz 2).
* Art. 6 Abs. 1 und 2, Art. 11 Abs. 1 und 2 sowie ErwG 34 (Vereinbarungen über den passiven
  Verkauf und zeitliche Geltung):
  - **Art. 6 Abs. 1:** Unberührtheit von Vereinbarungen über Beschränkungen des aktiven Verkaufs
    sowie von Beschränkungen des passiven Verkaufs bei Transaktionen außerhalb der Verbote der
    Art. 3, 4 und 5.
  - **Art. 6 Abs. 2:** Automatische Nichtigkeit von Vertragsbestimmungen, die Anbietern
    Verpflichtungen im Zusammenhang mit passiven Verkaufsgeschäften auferlegen, die gegen die
    Verbote der Art. 3, 4 oder 5 verstoßen.
  - **Art. 11 Abs. 1 und 2:** Allgemeiner Geltungsbeginn ab 3. Dezember 2018 (`20181203`; exakte
    zweiseitige Untergrenze `20181202` vs. `20181203`); Übergangsfrist für vor dem 2. März 2018
    (`20180302`) geschlossene, Art. 101 AEUV und gleichwertigem nationalen Wettbewerbsrecht
    entsprechende Altverträge erst ab dem 23. März 2020 (`20200323`).
  - **Veralteter Verweis auf VO (EU) Nr. 330/2010:** Explizite Modellierung des Auslaufens der
    Vertikal-GVO (EU) Nr. 330/2010 am 31. Mai 2022 und ihrer Ablösung durch VO (EU) 2022/720 ab
    1. Juni 2022 (ohne gesetzliche Verweisumleitungsnorm!) anhand von `LesartPassivverkaufVerweis`.
* Art. 7, Art. 8 und Art. 10 sowie ErwG 35–36, 38–39 (Durchsetzung und Unterstützungsstellen):
  - Nationale Durchsetzungsstellen und wirksame, verhältnismäßige und abschreckende Maßnahmen
    (Art. 7) für alle geschützten Kunden (B2C und B2B-Endnutzer),
  - Praktische Unterstützungsstellen (Art. 8), grenzüberschreitende behördliche Durchsetzung nach
    CPC-VO (EU) 2017/2394 (Art. 10 Abs. 2) sowie kollektiver Rechtsschutz (Art. 10 Abs. 3 i. V. m.
    RL 2009/22/EG, aufgehoben und fortgeführt in **Anhang I Nr. 63** Verbandsklagen-RL (EU)
    2020/1828 — dort spezifisch für „Artikel 3 bis 5“; beachte: Art. 10 Abs. 3 selbst enthält im
    Gegensatz zu Art. 10 Abs. 1 und 2 keine ausdrückliche Verbraucherbeschränkung im Wortlaut,
    sondern diese folgt aus dem Anwendungsbereich der RL 2009/22/EG bzw. RL (EU) 2020/1828)
    hingegen ausschließlich für **Verbraucher** (Art. 2 Nr. 12) — formale Darstellung der
    Durchsetzungsasymmetrie zwischen B2C und B2B-Endnutzern.

Lesarten:
* `LesartPassivverkaufVerweis` zum statischen Verweis des Art. 6 Abs. 1 und 2 auf „im Sinne der
  Verordnung (EU) Nr. 330/2010“ nach deren Auslaufen zum 31. Mai 2022 und Ablösung durch die
  Vertikal-GVO (EU) 2022/720 (ohne gesetzliche Verweisumleitungsnorm):
  - `statischVo330_2010`: historisch-statischer Verweismaßstab (keine „Wortlautlesart“ des
    Verordnungstexts selbst, da die VO (EU) Nr. 330/2010 die Begriffe „aktiver/passiver Verkauf“
    nicht selbst definierte, sondern diese im Soft Law der Vertikal-Leitlinien 2010/C 130/01,
    **Rn. 51** [Definitionen] und **Rn. 52** [Sprachoptionen auf einer Website], standen): Verkäufe
    über eine Website mit fremder Sprachoption oder ccTLD an gebietsfremde Kunden galten als
    **passiver** Verkauf, sodass vertragliche Absatz- oder Zugangsbeschränkungen bei Verstoß gegen
    Art. 3–5 nach Art. 6 Abs. 2 automatisch nichtig sind.
  - `dynamischVo2022_720`: dynamisch-teleologische Auslegung anhand von Art. 1 Abs. 1 Buchst. l
    und m der VO (EU) 2022/720 i. V. m. den Vertikal-Leitlinien 2022 (ABl. C 248 vom 30. 6. 2022),
    **Rn. 206 lit. a/b (Fn. 125/126)** und **Rn. 222** (die Art. 6 Abs. 2 VO (EU) 2018/302
    ausdrücklich in die Systematik der VO (EU) 2022/720 einbinden): Das Betreiben einer
    länderspezifischen Top-Level-Domain oder das Anbieten einer im Gebiet des Händlers nicht
    allgemein verwendeten Sprachoption gilt ausdrücklich als **aktiver** Verkauf — sodass
    vertragliche Beschränkungen solcher Verkäufe an gebietsfremde Kunden nicht der automatischen
    Nichtigkeit nach Art. 6 Abs. 2 unterfallen (Art. 6 Abs. 1, vorbehaltlich Art. 101 AEUV).

Nicht modelliert:
* Materielle kartellrechtliche Freistellungsprüfung nach Art. 101 Abs. 1 und 3 AEUV bzw. VO (EU)
  2022/720 (Marktanteilsschwellen, Kernbeschränkungen außerhalb der Geoblocking-Verbote): die
  Art.-101-Konformität von Altverträgen für Art. 11 Abs. 2 wird explizit als Parameter übergeben.
* Einzelne technische Anforderungen an die starke Kundenauthentifizierung nach Art. 97 PSD2 und
  DelVO (EU) 2018/389 (`authentifizierungPsd2Erfuellt : Option Bool`).
* Besonderheiten der ODR-Plattform nach der in ErwG 36 und 39 genannten VO (EU) Nr. 524/2013
  (inzwischen aufgehoben durch VO (EU) 2024/3228 mit Wirkung vom 20. Juli 2025).
-/

namespace EuLawLean.Geoblocking

open EuLawLean

/-- Altvertrags-Stichtag nach Art. 11 Abs. 2: Vereinbarungen geschlossen vor dem 2. März 2018. -/
def stichtagAltvertragArt11Abs2 : DatumZahl := 20180302

/-- Ende der Übergangsfrist für Art.-101-konforme Altverträge nach Art. 11 Abs. 2: 23. März 2020. -/
def stichtagArt6AltvertragGeltung : DatumZahl := 20200323

/-! ## Wörtliche Zitate (`32018R0302`) -/

def erwg32 : Zitat := zitat "32018R0302" "ErwG 32"
  "Somit sind Anbieter, die eine Debitkarte einer bestimmten Marke akzeptieren, nicht verpflichtet, \
  Kreditkarten dieser Marke zu akzeptieren, oder, wenn sie Verbraucherkreditkarten einer bestimmten \
  Marke akzeptieren, auch Firmenkreditkarten dieser Marke zu akzeptieren."

def erwg33 : Zitat := zitat "32018R0302" "ErwG 33"
  "Hat der Anbieter jedoch keine andere Möglichkeit, das Risiko der Nichterfüllung durch den Kunden \
  zu verringern, insbesondere auch bei Schwierigkeiten bei der Beurteilung der Kreditwürdigkeit des \
  Kunden, sollte es den Anbietern gestattet sein, die Lieferung der Waren oder die Erbringung der \
  Dienstleistung zurückzuhalten, bis sie eine Bestätigung erhalten haben, dass der Zahlungsvorgang \
  ordnungsgemäß eingeleitet wurde."

def erwg34 : Zitat := zitat "32018R0302" "ErwG 34"
  "Insbesondere sollte die vorliegende Verordnung, und insbesondere ihre Bestimmungen über den \
  Zugang zu Waren und Dienstleistungen, Vereinbarungen über Beschränkungen des aktiven Verkaufs im \
  Sinne der Verordnung (EU) Nr. 330/2010 der Kommission (17) unberührt lassen."

def erwg38 : Zitat := zitat "32018R0302" "ErwG 38"
  "Da jedoch die Verordnung (EG) Nr. 2006/2004 nur für die Gesetze zum Schutz der \
  Verbraucherinteressen gilt, sollten diese Mechanismen nur dann in Anspruch genommen werden können, \
  wenn der Kunde ein Verbraucher ist."

def art5_1 : Zitat := zitat "32018R0302" "Art. 5 Abs. 1"
  "Einem Anbieter ist es untersagt, im Rahmen der von ihm akzeptierten Zahlungsmethoden aufgrund \
  der Staatsangehörigkeit, des Wohnsitzes oder des Ortes der Niederlassung des Kunden, des \
  Standorts des Zahlungskontos, des Ortes der Niederlassung des Zahlungsdienstleisters oder des \
  Ausstellungsorts des Zahlungsinstruments innerhalb der Union unterschiedliche Bedingungen für \
  einen Zahlungsvorgang anzuwenden, sofern:"

def art5_1_a : Zitat := zitat "32018R0302" "Art. 5 Abs. 1 Buchst. a"
  "der Zahlungsvorgang über eine elektronische Transaktion durch Überweisung, Lastschrift oder ein \
  kartengebundenes Zahlungsinstrument innerhalb derselben Zahlungsmarke und Zahlungskategorie \
  erfolgt;"

def art5_1_b : Zitat := zitat "32018R0302" "Art. 5 Abs. 1 Buchst. b"
  "die Authentifizierungsanforderungen gemäß der Richtlinie (EU) 2015/2366 erfüllt sind, und"

def art5_1_c : Zitat := zitat "32018R0302" "Art. 5 Abs. 1 Buchst. c"
  "die Zahlungsvorgänge in einer Währung erfolgen, die der Anbieter akzeptiert."

def art5_2 : Zitat := zitat "32018R0302" "Art. 5 Abs. 2"
  "Soweit durch objektive Gründe gerechtfertigt, ist es dem Anbieter durch das Verbot nach Absatz 1 \
  nicht untersagt, die Waren oder die Dienstleistung zurückzuhalten, bis er eine Bestätigung \
  erhalten hat, dass der Zahlungsvorgang ordnungsgemäß eingeleitet wurde."

def art5_3 : Zitat := zitat "32018R0302" "Art. 5 Abs. 3"
  "Dem Anbieter ist es durch das Verbot nach Absatz 1 nicht untersagt, Entgelte für die Nutzung von \
  kartengebundenen Zahlungsinstrumenten zu erheben, deren Interbankenentgelte nicht durch Kapitel II \
  der Verordnung (EU) 2015/751 festgelegt werden, sowie für Zahlungsdienste, auf die die Verordnung \
  (EU) Nr. 260/2012 nicht anwendbar ist, es sei denn, das Verbot oder die Einschränkung des Rechts, \
  Entgelte für die Verwendung von Zahlungsinstrumenten gemäß Artikel 62 Absatz 5 der Richtlinie \
  (EU) 2015/2366 zu erheben, wurde in das Recht des Mitgliedstaats eingeführt, dem die Tätigkeit \
  des Anbieters unterliegt. Diese Entgelte dürfen nicht höher sein als die unmittelbaren Kosten, \
  die dem Anbieter für die Nutzung des betreffenden Zahlungsinstruments entstehen."

def art6_1 : Zitat := zitat "32018R0302" "Art. 6 Abs. 1"
  "Unbeschadet der Verordnung (EU) Nr. 330/2010 und des Artikels 101 AEUV lässt die vorliegende \
  Verordnung Vereinbarungen über Beschränkungen des aktiven Verkaufs im Sinne der Verordnung (EU) \
  Nr. 330/2010 oder Vereinbarungen über Beschränkungen des passiven Verkaufs im Sinne der \
  Verordnung (EU) Nr. 330/2010, die Transaktionen betreffen, die nicht unter die Verbote der \
  Artikel 3, 4 und 5 der vorliegenden Verordnung fallen, unberührt."

def art6_2 : Zitat := zitat "32018R0302" "Art. 6 Abs. 2"
  "Bestimmungen in Vereinbarungen, durch die Anbietern Verpflichtungen im Zusammenhang mit passiven \
  Verkaufsgeschäften im Sinne der Verordnung (EU) Nr. 330/2010 auferlegt werden, die gegen die \
  Verbote der Artikel 3, 4 und 5 der vorliegenden Verordnung verstoßen, sind automatisch nichtig."

def art7_1_2 : Zitat := zitat "32018R0302" "Art. 7 Abs. 1 und 2"
  "Jeder Mitgliedstaat benennt eine oder mehrere für eine angemessene und wirksame Durchsetzung \
  dieser Verordnung zuständige Stelle bzw. Stellen. (2) Die Mitgliedstaaten erlassen Vorschriften \
  über die Maßnahmen, die bei Verstößen gegen diese Verordnung anwendbar sind, und gewährleisten \
  deren Umsetzung. Die Maßnahmen müssen wirksam, verhältnismäßig und abschreckend sein."

def art8 : Zitat := zitat "32018R0302" "Art. 8"
  "Jeder Mitgliedstaat benennt eine Stelle oder mehrere Stellen, die für die Bereitstellung \
  praktischer Unterstützung für Verbraucher im Falle von Streitigkeiten zwischen Verbrauchern und \
  Anbietern, die sich aus der Anwendung dieser Verordnung ergeben, zuständig ist bzw. sind."

def art10_2 : Zitat := zitat "32018R0302" "Art. 10 Abs. 2"
  "nur wenn der Kunde ein Verbraucher im Sinne des Artikels 2 Ziffer 12 der Verordnung Nr. (EU) \
  2018/302 ist."

def art11_2 : Zitat := zitat "32018R0302" "Art. 11 Abs. 2"
  "Artikel 6 gilt jedoch für Bestimmungen von Vereinbarungen, die vor dem 2. März 2018 geschlossen \
  wurden und Artikel 101 AEUV und gleichwertigen Vorschriften des nationalen Wettbewerbsrechts \
  entsprechen, ab dem 23. März 2020."

/-! ## Nichtdiskriminierung bei Zahlungsvorgängen (Art. 5 Abs. 1 bis 3) -/

/-- Art des elektronischen Zahlungsvorgangs nach Art. 5 Abs. 1 Buchst. a. -/
inductive ZahlungsartArt5 where
  /-- Elektronische Überweisung (SEPA oder sonstige akzeptierte elektronische Überweisung). -/
  | ueberweisung
  /-- Elektronische Lastschrift. -/
  | lastschrift
  /-- Kartengebundenes Zahlungsinstrument (Debit-, Kredit-, Firmenkarte). -/
  | kartengebunden
  /-- Sonstige, nicht von Buchst. a erfasste Zahlungsart (z. B. Barzahlung, Scheck, reine
      Rechnungszahlung ohne elektronische Transaktion). -/
  | sonstigeNichtErfasst
deriving DecidableEq, Repr

/-- Anknüpfungspunkt einer abweichenden Zahlungsbedingung nach Art. 5 Abs. 1. -/
inductive ZahlungsDiskriminierungsgrund where
  /-- Kein herkunftsbezogener Grund (sachliche, nichtdiskriminierende Differenzierung). -/
  | keinHerkunftsbezug
  /-- Staatsangehörigkeit, Wohnsitz oder Ort der Niederlassung des Kunden. -/
  | kundenHerkunft
  /-- Standort des Zahlungskontos (z. B. IBAN-Präfix eines anderen Mitgliedstaats). -/
  | standortZahlungskonto (kontoStaat : Staat)
  /-- Ort der Niederlassung des Zahlungsdienstleisters. -/
  | niederlassungZahlungsdienstleister (zdlStaat : Staat)
  /-- Ausstellungsort des Zahlungsinstruments (z. B. ausländische Bankkarte). -/
  | ausstellungsortZahlungsinstrument (ausstellungsStaat : Staat)
deriving DecidableEq, Repr

/-- Prüft, ob ein verbotener Anknüpfungspunkt nach Art. 5 Abs. 1 vorliegt (Standort des
    Zahlungskontos, Niederlassung des Zahlungsdienstleisters oder Ausstellungsort des
    Zahlungsinstruments müssen „innerhalb der Union“ liegen!). -/
def istVerbotenerZahlungsgrundArt5 : ZahlungsDiskriminierungsgrund → Bool
  | .keinHerkunftsbezug => false
  | .kundenHerkunft => true
  | .standortZahlungskonto s => s.istEU
  | .niederlassungZahlungsdienstleister s => s.istEU
  | .ausstellungsortZahlungsinstrument s => s.istEU

/-- Vollständige Eingaben zur Prüfung einer Zahlungsdiskriminierung nach Art. 5 Abs. 1. -/
structure ZahlungsAnfrageArt5 where
  /-- Allgemeiner Anwendungsbereich der Verordnung (Art. 1–2, Art. 11 Abs. 1). -/
  geltung : GeltungsAnfrage
  /-- Art des Zahlungsvorgangs (Buchst. a). -/
  zahlungsart : ZahlungsartArt5
  /-- Liegt der Zahlungsvorgang im Rahmen der vom Anbieter akzeptierten Zahlungsmethoden sowie
      (bei Karten) innerhalb derselben Zahlungsmarke und Zahlungskategorie (Art. 5 Abs. 1
      Einleitung und Buchst. a, ErwG 32)? -/
  akzeptierteMethodeMarkeUndKategorie : Bool
  /-- Art. 5 Abs. 1 Buchst. b: Sind die Authentifizierungsanforderungen gemäß RL (EU) 2015/2366
      (starke Kundenauthentifizierung / SCA) erfüllt? `none` → `.offen`. -/
  authentifizierungPsd2Erfuellt : Option Bool
  /-- Art. 5 Abs. 1 Buchst. c: Erfolgt der Zahlungsvorgang in einer vom Anbieter akzeptierten
      Währung? -/
  akzeptierteWaehrung : Bool
  /-- Wendet der Anbieter unterschiedliche Bedingungen (oder Ablehnung) für den Zahlungsvorgang
      an? -/
  unterschiedlicheZahlungsbedingungen : Bool
  /-- Grund der Ungleichbehandlung (inkl. Unionsbezug bei Konto, ZDL und Ausstellungsort). -/
  grund : ZahlungsDiskriminierungsgrund
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1: Ist die Anwendung unterschiedlicher Bedingungen für den Zahlungsvorgang
    verboten?
    Auch bei `.offen`-Anwendbarkeit der Verordnung werden definitive Ausschlüsse (einschließlich
    fehlender PSD2-Authentifizierung `authentifizierungPsd2Erfuellt = some false`, nicht
    akzeptierter Währung/Marke/Kategorie oder fehlenden Unionsbezugs) vorrangig mit `.nein`
    entschieden. -/
def zahlungsdiskriminierungVerbotenArt5Abs1 (l : LesartB2BDualPurpose) (a : ZahlungsAnfrageArt5) :
    Ergebnis :=
  let materiell : Ergebnis :=
    if !a.unterschiedlicheZahlungsbedingungen || !istVerbotenerZahlungsgrundArt5 a.grund ||
       !a.akzeptierteMethodeMarkeUndKategorie || !a.akzeptierteWaehrung ||
       a.zahlungsart == .sonstigeNichtErfasst then
      .nein
    else
      match a.authentifizierungPsd2Erfuellt with
      | some true => .ja
      | some false => .nein
      | none => .offen
  ergebnisUnd (verordnungAnwendbar l a.geltung) materiell

/-- Eingaben zur Prüfung des Zurückbehaltungsrechts nach Art. 5 Abs. 2. -/
structure ZurueckbehaltungAnfrageArt5Abs2 where
  /-- Ist das Zurückbehaltungsrecht durch objektive Gründe gerechtfertigt (z. B. fehlende
      Möglichkeit zur Bonitätsprüfung im Ausland, ErwG 33)? `none` → `.offen`. -/
  objektiveGruendeGerechtfertigt : Option Bool
  /-- Hat der Anbieter bereits eine Bestätigung erhalten, dass der Zahlungsvorgang ordnungsgemäß
      eingeleitet wurde? -/
  zahlungsEinleitungBestaetigt : Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2: Darf der Anbieter die Waren oder Dienstleistungen zurückhalten?
    Nur solange keine Bestätigung über die ordnungsgemäße Einleitung des Zahlungsvorgangs vorliegt
    UND objektive Gründe das Zurückhalten rechtfertigen. -/
def zurueckbehaltungZulaessigArt5Abs2 (z : ZurueckbehaltungAnfrageArt5Abs2) : Ergebnis :=
  if z.zahlungsEinleitungBestaetigt then
    .nein
  else
    match z.objektiveGruendeGerechtfertigt with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Eingaben zur Prüfung eines Zahlungsentgelts (Surcharging) im Zusammenspiel von
    **Art. 62 Abs. 4–5 PSD2 (RL (EU) 2015/2366)** und **Art. 5 Abs. 3 Geoblocking-VO**.
    Rechtsgrundlage des grundsätzlichen Surcharging-Verbots für nach Kapitel II VO (EU) 2015/751
    regulierte Karten sowie für SEPA-Zahlungsdienste (VO (EU) Nr. 260/2012) ist **Art. 62 Abs. 4
    PSD2**; Art. 5 Abs. 3 Geoblocking-VO verbietet selbst keine weitergehende Entgelterhebung für
    nicht regulierte Instrumente, sondern deckelt diese auf die unmittelbaren Kosten und lässt
    strengere mitgliedstaatliche Verbote nach Art. 62 Abs. 5 PSD2 unberührt. -/
structure ZahlungsEntgeltAnfrageArt5Abs3 where
  /-- Handelt es sich um eine Karte, deren Interbankenentgelte NICHT durch Kapitel II VO (EU)
      2015/751 reguliert werden (z. B. Firmenkarte, Drei-Parteien-System)? Bei regulierten Karten
      greift das Surcharging-Verbot nach Art. 62 Abs. 4 PSD2. -/
  karteAusserhalbInterbankenDeckel2015_751 : Bool
  /-- Handelt es sich um einen Zahlungsdienst, auf den die SEPA-VO (EU) Nr. 260/2012 nicht
      anwendbar ist? Für SEPA-Zahlungsdienste greift das Surcharging-Verbot nach Art. 62 Abs. 4
      PSD2. -/
  zahlungsdienstAusserhalbSepa260_2012 : Bool
  /-- Hat der Mitgliedstaat, dem die Tätigkeit des Anbieters unterliegt, ein Verbot oder eine
      Einschränkung des Rechts zur Erhebung von Zahlungsentgelten nach Art. 62 Abs. 5 PSD2
      eingeführt? `none` → `.offen`. -/
  mitgliedstaatlichesSurchargingVerbotArt62Abs5 : Option Bool
  /-- Erhobenes Zahlungsentgelt in Cent. -/
  entgeltCent : Nat
  /-- Unmittelbare Kosten des Anbieters für die Nutzung des betreffenden Zahlungsinstruments in
      Cent (Art. 5 Abs. 3 Satz 2). -/
  unmittelbareKostenCent : Nat
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3 Geoblocking-VO i. V. m. Art. 62 Abs. 4–5 PSD2 (RL (EU) 2015/2366): Ist die
    Erhebung des Entgelts für die Nutzung des Zahlungsinstruments zulässig (`.ja` = zulässig,
    `.nein` = unzulässig nach Art. 62 Abs. 4/5 PSD2 bzw. Überschreitung der unmittelbaren Kosten
    nach Art. 5 Abs. 3 Satz 2, `.offen` = nationales Recht nach Art. 62 Abs. 5 PSD2 ungeklärt)? -/
def zahlungsEntgeltZulaessigArt5Abs3 (e : ZahlungsEntgeltAnfrageArt5Abs3) : Ergebnis :=
  if !(e.karteAusserhalbInterbankenDeckel2015_751 || e.zahlungsdienstAusserhalbSepa260_2012) then
    .nein
  else if e.entgeltCent > e.unmittelbareKostenCent then
    .nein
  else
    match e.mitgliedstaatlichesSurchargingVerbotArt62Abs5 with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-! ## Vereinbarungen über den passiven Verkauf und Verweis auf VO (EU) Nr. 330/2010 (Art. 6, Art. 11 Abs. 2) -/

/-- Art der vertraglichen Verkaufsbeschränkung im Rahmen des Art. 6 Abs. 1 und 2. -/
inductive VerkaufsBeschraenkungsArt where
  /-- Klassische Beschränkung des passiven Verkaufs (Verbot, auf unaufgeforderte Anfragen
      individueller Kunden aus einem anderen Gebiet einzugehen). -/
  | klassischerPassivverkauf
  /-- Vertragliche Beschränkung von Verkäufen an gebietsfremde Kunden über eine Website mit
      fremder Sprachoption oder länderspezifischer Top-Level-Domain (z. B. vertragliche Pflicht,
      gebietsfremde Kunden auf einer fremdsprachigen/ccTLD-Website zu sperren, umzuleiten oder
      ihre Bestellungen abzulehnen — was im Unterschied zum bloßen Verbot, überhaupt eine fremde
      Sprachoption vorzuhalten, kohärent gegen Art. 3–5 verstoßen kann!).
      Divergenzfall zwischen historisch-statischem Verweis auf VO (EU) Nr. 330/2010 i. V. m.
      Vertikal-Leitlinien 2010 (2010/C 130/01, Rn. 51–52) und dynamischer Einbindung über Art. 1
      Abs. 1 Buchst. l VO (EU) 2022/720 i. V. m. Vertikal-Leitlinien 2022 (ABl. C 248, Rn. 206
      lit. a/b [Fn. 125/126] und Rn. 222). -/
  | verkaufUeberFremdsprachigeWebsiteOderLaenderTLD
  /-- Klassische Beschränkung des aktiven Verkaufs (gezielte Kundenansprache oder gezielte
      Werbung in einem zugewiesenen Exklusivgebiet). -/
  | klassischerAktivverkauf
  /-- Qualifikation als aktiver oder passiver Verkauf ist tatsächlich ungeklärt (`→ .offen`). -/
  | abgrenzungUngeklaert
deriving DecidableEq, Repr

/-- Explizite Lesarten zum veralteten Verweis des Art. 6 Abs. 1 und 2 auf „im Sinne der
    Verordnung (EU) Nr. 330/2010“ nach deren Auslaufen zum 31. Mai 2022 und Ablösung durch
    VO (EU) 2022/720 (ohne gesetzliche Umleitungsnorm). -/
inductive LesartPassivverkaufVerweis where
  /-- Historisch-statische Verweislesart (VO (EU) Nr. 330/2010 i. V. m. dem Soft Law der
      Vertikal-Leitlinien 2010/C 130/01, **Rn. 51** [Definitionen aktiver/passiver Verkauf; im
      Verordnungstext der VO 330/2010 selbst nicht kodifiziert] und **Rn. 52** [Sprachoptionen auf
      einer Website begründen für sich genommen keinen aktiven Verkauf]): Verkäufe über eine
      Website mit fremder Sprachoption oder ccTLD gelten als **passiver** Verkauf. -/
  | statischVo330_2010
  /-- Dynamisch-teleologische Lesart anhand der geltenden Vertikal-GVO (EU) 2022/720 (Art. 1
      Abs. 1 Buchst. l und m) i. V. m. den Vertikal-Leitlinien 2022 (ABl. C 248 vom 30. 6. 2022),
      **Rn. 206 lit. a/b (Fn. 125/126)** und **Rn. 222** (welche Art. 6 Abs. 2 VO (EU) 2018/302
      ausdrücklich in das Regime der VO (EU) 2022/720 integrieren): Eine länderspezifische
      Top-Level-Domain oder eine im Niederlassungsgebiet nicht allgemein gebräuchliche
      Sprachoption gilt als **aktiver** Verkauf. -/
  | dynamischVo2022_720
deriving DecidableEq, Repr

/-- Qualifiziert eine Verkaufsbeschränkung als Beschränkung des passiven Verkaufs unter der
    gewählten `LesartPassivverkaufVerweis`. -/
def istPassivverkaufsBeschraenkung (l : LesartPassivverkaufVerweis)
    (art : VerkaufsBeschraenkungsArt) : Ergebnis :=
  match art with
  | .klassischerPassivverkauf => .ja
  | .klassischerAktivverkauf => .nein
  | .abgrenzungUngeklaert => .offen
  | .verkaufUeberFremdsprachigeWebsiteOderLaenderTLD =>
    match l with
    | .statischVo330_2010 => .ja
    | .dynamischVo2022_720 => .nein

/-- Vollständige Eingaben zur Prüfung der automatischen Nichtigkeit nach Art. 6 Abs. 1–2 und der
    zeitlichen Übergangsregelung nach Art. 11 Abs. 1–2. -/
structure PassivverkaufVereinbarungAnfrage where
  /-- Art der vertraglichen Beschränkung (passiv, aktiv oder Verkauf über fremdsprachige Website
      bzw. ccTLD an gebietsfremde Kunden). -/
  beschraenkungsArt : VerkaufsBeschraenkungsArt
  /-- Verpflichtet die Klausel den Anbieter zu einem Verhalten, das gegen eines der Verbote der
      Art. 3, 4 oder 5 verstößt? `none` → `.offen`. -/
  verstoesstGegenArt3Bis5 : Option Bool
  /-- Abschlussdatum der Vereinbarung als JJJJMMTT-Zahl (relevant für Art. 11 Abs. 2: vor dem
      2. März 2018 = `< 20180302`). -/
  vertragsabschlussDatum : DatumZahl
  /-- Entspricht die Altvereinbarung Art. 101 AEUV und gleichwertigen Vorschriften des nationalen
      Wettbewerbsrechts (nur relevant für Altverträge vor dem 2. März 2018 zwischen dem
      3. Dezember 2018 und dem 22. März 2020)? `none` → `.offen`. -/
  entsprichtArt101UndNationalemWettbewerbsrecht : Option Bool
  /-- Prüfdatum als JJJJMMTT-Zahl (Art. 11 Abs. 1 Satz 2: ab `20181203`; Art. 11 Abs. 2: ab
      `20200323`). -/
  pruefDatum : DatumZahl
deriving DecidableEq, Repr

/-- Prüft zeitlich nach Art. 11 Abs. 1 Satz 2 und Art. 11 Abs. 2, ob Art. 6 am `pruefDatum` auf
    die Vereinbarung anwendbar ist. -/
def art6ZeitlichAnwendbar (vertragsabschlussDatum pruefDatum : DatumZahl)
    (entsprichtArt101 : Option Bool) : Ergebnis :=
  if pruefDatum < stichtagGeltungArt11Abs1 then
    .nein
  else if pruefDatum ≥ stichtagArt6AltvertragGeltung then
    .ja
  else if vertragsabschlussDatum ≥ stichtagAltvertragArt11Abs2 then
    .ja
  else
    -- Altvertrag vor dem 2. März 2018 im Übergangszeitraum 3. 12. 2018 bis 22. 3. 2020
    match entsprichtArt101 with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Art. 6 Abs. 1–2 i. V. m. Art. 11 Abs. 1–2: Ist die Vertragsbestimmung nach Art. 6 Abs. 2
    **automatisch nichtig**?
    * Außerhalb der zeitlichen Geltung des Art. 6: `.nein` (bzw. `.offen`).
    * Bei aktivem Verkauf (Art. 6 Abs. 1) oder Transaktionen, die nicht gegen Art. 3, 4 oder 5
      verstoßen: `.nein` (Vereinbarung bleibt nach Art. 6 Abs. 1 unberührt, vorbehaltlich Art. 101
      AEUV).
    * Bei passivem Verkauf mit Verstoß gegen Art. 3, 4 oder 5 im zeitlichen Anwendungsbereich:
      `.ja` (automatisch nichtig). -/
def klauselAutomatischNichtigArt6 (l : LesartPassivverkaufVerweis)
    (a : PassivverkaufVereinbarungAnfrage) : Ergebnis :=
  let verstossErgebnis : Ergebnis :=
    match a.verstoesstGegenArt3Bis5 with
    | some true => .ja
    | some false => .nein
    | none => .offen
  ergebnisUnd
    (art6ZeitlichAnwendbar a.vertragsabschlussDatum a.pruefDatum
      a.entsprichtArt101UndNationalemWettbewerbsrecht)
    (ergebnisUnd (istPassivverkaufsBeschraenkung l a.beschraenkungsArt) verstossErgebnis)

/-! ## Durchsetzung, Unterstützungsstellen und B2C-vs.-B2B-Asymmetrie (Art. 7, Art. 8, Art. 10) -/

/-- Durchsetzungs- und Unterstützungsmechanismen der Geoblocking-VO (Art. 7, 8, 10). -/
inductive DurchsetzungsMechanismus where
  /-- Art. 7: Nationale Durchsetzungsstelle und wirksame, verhältnismäßige und abschreckende
      Maßnahmen (gilt für alle geschützten Kunden, B2C und B2B-Endnutzer). -/
  | nationaleDurchsetzungArt7
  /-- Art. 8: Nationale Stelle für praktische Unterstützung bei Streitigkeiten (gilt nur für
      Verbraucher nach Art. 2 Nr. 12!). -/
  | praktischeUnterstuetzungArt8
  /-- Art. 10 Abs. 2: Grenzüberschreitende behördliche Zusammenarbeit nach CPC-VO (EU) 2017/2394
      (ausdrücklich nur für Verbraucher nach Art. 2 Nr. 12!). -/
  | cpcZusammenarbeitArt10Abs2
  /-- Art. 10 Abs. 3: Kollektiver Unterlassungsschutz nach RL 2009/22/EG (aufgehoben und
      fortgeführt in **Anhang I Nr. 63** der Verbandsklagen-RL (EU) 2020/1828 — dort spezifisch für
      **„Artikel 3 bis 5“** der VO (EU) 2018/302). Beachte: Art. 10 Abs. 3 selbst enthält im
      Gegensatz zu Art. 10 Abs. 1 und 2 keine ausdrückliche Verbraucherbeschränkung im Wortlaut;
      die Beschränkung auf Verbraucherinteressen ergibt sich aus dem Anwendungsbereich der
      RL 2009/22/EG bzw. RL (EU) 2020/1828. -/
  | kollektiverVerbraucherschutzArt10Abs3
deriving DecidableEq, Repr

/-- Prüft für einen geschützten Kunden (`verordnungAnwendbar l g`), ob ihm der jeweilige
    Durchsetzungs- oder Unterstützungsmechanismus nach Art. 7, 8 oder 10 offensteht. -/
def durchsetzungVerfuegbar (l : LesartB2BDualPurpose) (g : GeltungsAnfrage)
    (mech : DurchsetzungsMechanismus) : Ergebnis :=
  let berechtigt : Ergebnis :=
    match mech with
    | .nationaleDurchsetzungArt7 => .ja
    | .praktischeUnterstuetzungArt8
    | .cpcZusammenarbeitArt10Abs2
    | .kollektiverVerbraucherschutzArt10Abs3 =>
      if istVerbraucherArt2Nr12 g.kundenKategorie then .ja else .nein
  ergebnisUnd (verordnungAnwendbar l g) berechtigt

/-! ## Sätze, Grenzkanten, Lesartendivergenzen und Nicht-Leerheit -/

/-- Art. 5 Abs. 1 (Unionsgrenze beim Standort von Zahlungskonto, ZDL und Ausstellungsort):
    Die Ablehnung einer in einem anderen Mitgliedstaat ausgegebenen Karte derselben Marke und
    Kategorie ist verboten (`.ja`); die Ablehnung einer in einem Drittstaat ausgegebenen Karte
    hingegen fällt nicht unter den Ausstellungsort-Tatbestand des Art. 5 Abs. 1 (`.nein`)! -/
theorem art5_abs1_eu_vs_drittstaat_ausstellungsort
    (l : LesartB2BDualPurpose) (mKunde mKarte : Mitgliedstaat) (drittstaat : String) :
    let g : GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat mKunde) (.mitgliedstaat mKunde)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let euKarte : ZahlungsAnfrageArt5 :=
      { geltung := g
        zahlungsart := .kartengebunden
        akzeptierteMethodeMarkeUndKategorie := true
        authentifizierungPsd2Erfuellt := some true
        akzeptierteWaehrung := true
        unterschiedlicheZahlungsbedingungen := true
        grund := .ausstellungsortZahlungsinstrument (.mitgliedstaat mKarte) }
    let drittstaatsKarte : ZahlungsAnfrageArt5 :=
      { euKarte with grund := .ausstellungsortZahlungsinstrument (.drittstaat drittstaat) }
    zahlungsdiskriminierungVerbotenArt5Abs1 l euKarte = .ja ∧
    zahlungsdiskriminierungVerbotenArt5Abs1 l drittstaatsKarte = .nein := by
  simp [zahlungsdiskriminierungVerbotenArt5Abs1, ergebnisUnd, verordnungAnwendbar,
    stichtagGeltungArt11Abs1, taetigkeitAusgeschlossen, istKundeArt2Nr13,
    kundeTerritorialBerechtigt, Staat.istEU, istVerbotenerZahlungsgrundArt5]

/-- Art. 5 Abs. 1 Buchst. a–c: Fehlt eine der drei kumulativen Voraussetzungen (andere
    Marke/Kategorie, fehlende PSD2-Authentifizierung oder nicht akzeptierte Währung), greift das
    Zahlungsdiskriminierungsverbot des Art. 5 Abs. 1 nicht — auch dann nicht, wenn die
    Anwendbarkeit der Verordnung im Übrigen `.offen` wäre. -/
theorem art5_abs1_kumulative_voraussetzungen
    (l : LesartB2BDualPurpose) (a : ZahlungsAnfrageArt5) :
    (a.akzeptierteMethodeMarkeUndKategorie = false →
      zahlungsdiskriminierungVerbotenArt5Abs1 l a = .nein) ∧
    (a.authentifizierungPsd2Erfuellt = some false →
      zahlungsdiskriminierungVerbotenArt5Abs1 l a = .nein) ∧
    (a.akzeptierteWaehrung = false →
      zahlungsdiskriminierungVerbotenArt5Abs1 l a = .nein) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    unfold zahlungsdiskriminierungVerbotenArt5Abs1
    cases verordnungAnwendbar l a.geltung <;> simp [ergebnisUnd, h]
  · intro h
    unfold zahlungsdiskriminierungVerbotenArt5Abs1
    by_cases hVor : (!a.unterschiedlicheZahlungsbedingungen ||
        !istVerbotenerZahlungsgrundArt5 a.grund ||
        !a.akzeptierteMethodeMarkeUndKategorie || !a.akzeptierteWaehrung ||
        a.zahlungsart == .sonstigeNichtErfasst) = true
    · cases verordnungAnwendbar l a.geltung <;> simp [ergebnisUnd, hVor]
    · cases verordnungAnwendbar l a.geltung <;> simp [ergebnisUnd, hVor, h]
  · intro h
    unfold zahlungsdiskriminierungVerbotenArt5Abs1
    cases verordnungAnwendbar l a.geltung <;> simp [ergebnisUnd, h]

/-- Art. 5 Abs. 1 bei nicht-audiovisuellen elektronischen Urheberrechtsdiensten (z. B. E-Books):
    Obwohl Art. 4 Abs. 1 Buchst. b solche Dienste vom AGB-Zugangsverbot ausnimmt, gilt das
    Zahlungsdiskriminierungsverbot des **Art. 5 Abs. 1** uneingeschränkt fort (`.ja`)! -/
theorem art5_gilt_auch_fuer_urheberrecht_elektronisch
    (lB2B : LesartB2BDualPurpose) (lUrh : LesartHauptmerkmalUrheberrecht)
    (mKunde mKonto : Mitgliedstaat) :
    let g : GeltungsAnfrage :=
      { taetigkeit := .nichtAudiovisuellerElektronischerDienstUrheberrecht
        kundenKategorie := .verbraucher (.mitgliedstaat mKunde) (.mitgliedstaat mKunde)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let kaufArt4 : WarenUndDiensteAnfrage :=
      { geltung := g
        fallgruppe := .elektronischeDienstleistung .eindeutigesHauptmerkmal false
        allgemeineGeschaeftsbedingungen := true
        unterschiedlicheBedingungenAngewendet := true
        grundIstKundenherkunft := true
        gesetzlichesVerkaufsverbot := some false
        verpflichtendeBuchpreisbindung := some false }
    let zahlungArt5 : ZahlungsAnfrageArt5 :=
      { geltung := g
        zahlungsart := .lastschrift
        akzeptierteMethodeMarkeUndKategorie := true
        authentifizierungPsd2Erfuellt := some true
        akzeptierteWaehrung := true
        unterschiedlicheZahlungsbedingungen := true
        grund := .standortZahlungskonto (.mitgliedstaat mKonto) }
    ungleichbehandlungVerbotenArt4 lB2B lUrh kaufArt4 = .nein ∧
    zahlungsdiskriminierungVerbotenArt5Abs1 lB2B zahlungArt5 = .ja := by
  simp [ungleichbehandlungVerbotenArt4, zahlungsdiskriminierungVerbotenArt5Abs1, ergebnisUnd,
    verordnungAnwendbar, stichtagGeltungArt11Abs1, taetigkeitAusgeschlossen, istKundeArt2Nr13,
    kundeTerritorialBerechtigt, Staat.istEU, fallgruppeErfasstArt4Abs1,
    istUrheberrechtHauptmerkmalArt4Abs1b, istVerbotenerZahlungsgrundArt5]

/-- Art. 5 Abs. 2: Nach Eingang der Bestätigung der ordnungsgemäßen Zahlungseinleitung endet das
    Zurückbehaltungsrecht zwingend — selbst wenn zuvor objektive Gründe vorlagen. -/
theorem art5_abs2_zurueckbehaltung_endet_mit_bestaetigung (obj : Option Bool) :
    zurueckbehaltungZulaessigArt5Abs2
      { objektiveGruendeGerechtfertigt := obj, zahlungsEinleitungBestaetigt := true } = .nein ∧
    zurueckbehaltungZulaessigArt5Abs2
      { objektiveGruendeGerechtfertigt := some true, zahlungsEinleitungBestaetigt := false } = .ja := by
  simp [zurueckbehaltungZulaessigArt5Abs2]

/-- Art. 5 Abs. 3 Satz 2 i. V. m. Art. 62 Abs. 4–5 PSD2 (Exakte Cent-Kante beim Surcharging):
    Für eine nicht durch Kapitel II VO (EU) 2015/751 regulierte Karte (z. B. Firmenkarte) ist ein
    Entgelt in Höhe der unmittelbaren Kosten (`k`) bei fehlendem nationalem Verbot nach Art. 62
    Abs. 5 PSD2 zulässig (`.ja`), bereits `k + 1` Cent hingegen unzulässig (`.nein`); für eine
    durch Kapitel II VO (EU) 2015/751 regulierte Karte im SEPA-Raum greift bereits das
    Surcharging-Verbot des Art. 62 Abs. 4 PSD2 (`.nein`). -/
theorem art5_abs3_surcharging_exakte_kostenkante (k : Nat) :
    let basis : Nat → ZahlungsEntgeltAnfrageArt5Abs3 := fun e =>
      { karteAusserhalbInterbankenDeckel2015_751 := true
        zahlungsdienstAusserhalbSepa260_2012 := false
        mitgliedstaatlichesSurchargingVerbotArt62Abs5 := some false
        entgeltCent := e
        unmittelbareKostenCent := k }
    let regulierteKarte : ZahlungsEntgeltAnfrageArt5Abs3 :=
      { basis k with karteAusserhalbInterbankenDeckel2015_751 := false }
    zahlungsEntgeltZulaessigArt5Abs3 (basis k) = .ja ∧
    zahlungsEntgeltZulaessigArt5Abs3 (basis (k + 1)) = .nein ∧
    zahlungsEntgeltZulaessigArt5Abs3 regulierteKarte = .nein := by
  simp [zahlungsEntgeltZulaessigArt5Abs3]

/-- **Verweis-Divergenz Art. 6 Abs. 1–2 (ausgelaufene VO (EU) Nr. 330/2010 vs. geltende
    VO (EU) 2022/720):**
    Verpflichtet ein Vertriebsvertrag einen Händler, Verkäufe an gebietsfremde Kunden über eine
    Website mit fremder Sprachoption oder länderspezifischer Top-Level-Domain zu unterbinden
    (z. B. Zugangs- oder Bestellsperre entgegen Art. 3–5), ist die Klausel unter dem
    historisch-statischen Verweis auf VO (EU) Nr. 330/2010 i. V. m. den Vertikal-Leitlinien 2010
    (2010/C 130/01, Rn. 51–52) automatisch nichtig (`.ja`), unter dynamischer Auslegung anhand von
    Art. 1 Abs. 1 Buchst. l VO (EU) 2022/720 i. V. m. den Vertikal-Leitlinien 2022 (ABl. C 248,
    Rn. 206 lit. a/b [Fn. 125/126] und Rn. 222) hingegen eine von Art. 6 Abs. 1 unberührte
    Aktivverkaufsbeschränkung (`.nein`, vorbehaltlich Art. 101 AEUV)! -/
theorem divergenz_art6_verweis_vo330_vs_vo2022_720 :
    let v : PassivverkaufVereinbarungAnfrage :=
      { beschraenkungsArt := .verkaufUeberFremdsprachigeWebsiteOderLaenderTLD
        verstoesstGegenArt3Bis5 := some true
        vertragsabschlussDatum := 20230115
        entsprichtArt101UndNationalemWettbewerbsrecht := some true
        pruefDatum := 20260501 }
    klauselAutomatischNichtigArt6 .statischVo330_2010 v = .ja ∧
    klauselAutomatischNichtigArt6 .dynamischVo2022_720 v = .nein := by
  decide

/-- Art. 11 Abs. 1 Satz 2 (Exakte zweiseitige Untergrenze des allgemeinen Geltungsbeginns):
    Am 2. Dezember 2018 (`20181202`) sind weder die Verordnung insgesamt (`verordnungAnwendbar`)
    noch Art. 6 Abs. 2 für Neuverträge (`klauselAutomatischNichtigArt6`) anwendbar (`.nein`);
    ab dem 3. Dezember 2018 (`20181203`) greifen beide unmittelbar (`.ja`). -/
theorem art11_abs1_geltungsbeginn_stichtagskante
    (lB2B : LesartB2BDualPurpose) (lPassiv : LesartPassivverkaufVerweis) (mKunde : Mitgliedstaat) :
    let geltung : DatumZahl → GeltungsAnfrage := fun d =>
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat mKunde) (.mitgliedstaat mKunde)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := d }
    let neuvertrag : DatumZahl → PassivverkaufVereinbarungAnfrage := fun d =>
      { beschraenkungsArt := .klassischerPassivverkauf
        verstoesstGegenArt3Bis5 := some true
        vertragsabschlussDatum := 20180601
        entsprichtArt101UndNationalemWettbewerbsrecht := some true
        pruefDatum := d }
    verordnungAnwendbar lB2B (geltung 20181202) = .nein ∧
    verordnungAnwendbar lB2B (geltung 20181203) = .ja ∧
    klauselAutomatischNichtigArt6 lPassiv (neuvertrag 20181202) = .nein ∧
    klauselAutomatischNichtigArt6 lPassiv (neuvertrag 20181203) = .ja := by
  simp [verordnungAnwendbar, klauselAutomatischNichtigArt6, art6ZeitlichAnwendbar,
    istPassivverkaufsBeschraenkung, ergebnisUnd, stichtagGeltungArt11Abs1,
    stichtagAltvertragArt11Abs2, stichtagArt6AltvertragGeltung, taetigkeitAusgeschlossen,
    istKundeArt2Nr13, kundeTerritorialBerechtigt, Staat.istEU]

/-- Art. 6 Abs. 2 i. V. m. Art. 11 Abs. 1–2 (Exakte Stichtags-Kanten für Altverträge):
    1. Ein am 1. März 2018 (`20180301`) geschlossener, Art.-101-konformer Altvertrag ist am
       22. März 2020 (`20200322`) noch nicht nichtig (`.nein`), ab dem 23. März 2020 (`20200323`)
       hingegen automatisch nichtig (`.ja`).
    2. Ein erst am 2. März 2018 (`20180302` — nicht *vor* dem 2. März 2018!) geschlossener Vertrag
       oder ein nicht Art.-101-konformer Altvertrag ist bereits ab dem 3. Dezember 2018 (`20181203`)
       automatisch nichtig (`.ja`). -/
theorem art11_abs2_altvertrag_stichtagskanten (l : LesartPassivverkaufVerweis) :
    let altVor2Maerz : DatumZahl → PassivverkaufVereinbarungAnfrage := fun d =>
      { beschraenkungsArt := .klassischerPassivverkauf
        verstoesstGegenArt3Bis5 := some true
        vertragsabschlussDatum := 20180301
        entsprichtArt101UndNationalemWettbewerbsrecht := some true
        pruefDatum := d }
    let neuAm2Maerz : PassivverkaufVereinbarungAnfrage :=
      { beschraenkungsArt := .klassischerPassivverkauf
        verstoesstGegenArt3Bis5 := some true
        vertragsabschlussDatum := 20180302
        entsprichtArt101UndNationalemWettbewerbsrecht := some true
        pruefDatum := 20181203 }
    let altKartellwidrig : PassivverkaufVereinbarungAnfrage :=
      { beschraenkungsArt := .klassischerPassivverkauf
        verstoesstGegenArt3Bis5 := some true
        vertragsabschlussDatum := 20180301
        entsprichtArt101UndNationalemWettbewerbsrecht := some false
        pruefDatum := 20181203 }
    klauselAutomatischNichtigArt6 l (altVor2Maerz 20200322) = .nein ∧
    klauselAutomatischNichtigArt6 l (altVor2Maerz 20200323) = .ja ∧
    klauselAutomatischNichtigArt6 l neuAm2Maerz = .ja ∧
    klauselAutomatischNichtigArt6 l altKartellwidrig = .ja := by
  simp [klauselAutomatischNichtigArt6, ergebnisUnd, art6ZeitlichAnwendbar,
    istPassivverkaufsBeschraenkung, stichtagGeltungArt11Abs1, stichtagAltvertragArt11Abs2,
    stichtagArt6AltvertragGeltung]

/-- Art. 6 Abs. 1: Aktivverkaufsbeschränkungen sowie Passivverkaufsbeschränkungen außerhalb der
    Verbote der Art. 3–5 (z. B. vertragliche Verkaufsbeschränkung bei E-Books nach Art. 4 Abs. 1
    Buchst. b) bleiben nach Art. 6 Abs. 1 unberührt (keine automatische Nichtigkeit nach Art. 6
    Abs. 2). -/
theorem art6_abs1_aktivverkauf_und_ausserhalb_art3_bis_5_unberuehrt
    (l : LesartPassivverkaufVerweis) (v : PassivverkaufVereinbarungAnfrage) :
    (v.beschraenkungsArt = .klassischerAktivverkauf →
      klauselAutomatischNichtigArt6 l v = .nein) ∧
    (v.verstoesstGegenArt3Bis5 = some false →
      klauselAutomatischNichtigArt6 l v = .nein) := by
  constructor
  · intro h
    unfold klauselAutomatischNichtigArt6
    cases art6ZeitlichAnwendbar v.vertragsabschlussDatum v.pruefDatum
        v.entsprichtArt101UndNationalemWettbewerbsrecht <;>
    simp [ergebnisUnd, h, istPassivverkaufsBeschraenkung]
  · intro h
    unfold klauselAutomatischNichtigArt6
    cases art6ZeitlichAnwendbar v.vertragsabschlussDatum v.pruefDatum
        v.entsprichtArt101UndNationalemWettbewerbsrecht <;>
    cases istPassivverkaufsBeschraenkung l v.beschraenkungsArt <;>
    simp [ergebnisUnd, h]

/-- **Durchsetzungsasymmetrie B2C vs. B2B-Endnutzer (Art. 7 vs. Art. 8 & Art. 10 Abs. 2–3):**
    Ein in einem Mitgliedstaat niedergelassenes Unternehmen, das Waren ausschließlich zur Endnutzung
    erwirbt (Art. 2 Nr. 13), ist zwar materiell geschützt und genießt nationale Durchsetzung nach
    Art. 7 (`.ja`), ist aber von praktischer Unterstützung nach Art. 8 (`.nein`), dem
    grenzüberschreitenden CPC-Netzwerk nach Art. 10 Abs. 2 (`.nein`) und dem kollektiven
    Verbraucherschutz nach Art. 10 Abs. 3 (`.nein`; Verbraucherbeschränkung über RL 2009/22/EG bzw.
    Anhang I Nr. 63 RL (EU) 2020/1828 für Art. 3 bis 5) ausgeschlossen — während ein Verbraucher
    alle vier Mechanismen erhält (`.ja`)! -/
theorem durchsetzungs_asymmetrie_b2c_vs_b2b
    (l : LesartB2BDualPurpose) (mKunde : Mitgliedstaat) :
    let gB2C : GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat mKunde) (.mitgliedstaat mKunde)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let gB2B : GeltungsAnfrage :=
      { gB2C with kundenKategorie := .unternehmen (.mitgliedstaat mKunde) }
    durchsetzungVerfuegbar l gB2C .nationaleDurchsetzungArt7 = .ja ∧
    durchsetzungVerfuegbar l gB2C .praktischeUnterstuetzungArt8 = .ja ∧
    durchsetzungVerfuegbar l gB2C .cpcZusammenarbeitArt10Abs2 = .ja ∧
    durchsetzungVerfuegbar l gB2C .kollektiverVerbraucherschutzArt10Abs3 = .ja ∧
    durchsetzungVerfuegbar l gB2B .nationaleDurchsetzungArt7 = .ja ∧
    durchsetzungVerfuegbar l gB2B .praktischeUnterstuetzungArt8 = .nein ∧
    durchsetzungVerfuegbar l gB2B .cpcZusammenarbeitArt10Abs2 = .nein ∧
    durchsetzungVerfuegbar l gB2B .kollektiverVerbraucherschutzArt10Abs3 = .nein := by
  simp [durchsetzungVerfuegbar, ergebnisUnd, verordnungAnwendbar, stichtagGeltungArt11Abs1,
    taetigkeitAusgeschlossen, istKundeArt2Nr13, kundeTerritorialBerechtigt, Staat.istEU,
    istVerbraucherArt2Nr12]

/-- Nicht-Leerheit: Konkreter Fall einer verbotenen IBAN-Diskriminierung bei SEPA-Lastschrift
    (`.ja`) gegenüber einer zulässigen Ablehnung einer nicht akzeptierten Währung (`.nein`). -/
theorem beispiel_iban_diskriminierung_vs_waehrung :
    let g : GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat .NL) (.mitgliedstaat .NL)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let ibanBlock : ZahlungsAnfrageArt5 :=
      { geltung := g
        zahlungsart := .lastschrift
        akzeptierteMethodeMarkeUndKategorie := true
        authentifizierungPsd2Erfuellt := some true
        akzeptierteWaehrung := true
        unterschiedlicheZahlungsbedingungen := true
        grund := .standortZahlungskonto (.mitgliedstaat .NL) }
    let fremdeWaehrung : ZahlungsAnfrageArt5 :=
      { ibanBlock with akzeptierteWaehrung := false }
    zahlungsdiskriminierungVerbotenArt5Abs1 .wortlautAusschliesslich ibanBlock = .ja ∧
    zahlungsdiskriminierungVerbotenArt5Abs1 .wortlautAusschliesslich fremdeWaehrung = .nein := by
  decide

end EuLawLean.Geoblocking
