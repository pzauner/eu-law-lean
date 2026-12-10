import EuLawLean.Geoblocking.GeltungUndZugang

/-!
# Geoblocking-Verordnung: Zugang zu Waren oder Dienstleistungen (Art. 2 Nr. 1 & 14, Art. 4, Art. 9 Abs. 2 VO (EU) 2018/302)

Fassung: Erstfassung im Amtsblatt ABl. L 60 I vom 2. 3. 2018, S. 1 (`32018R0302`, nicht geändert)
der Verordnung (EU) 2018/302 (Geoblocking-Verordnung).

Modelliert:
* Art. 2 Nr. 1 und Nr. 14 sowie ErwG 14–15:
  - Begriff der elektronisch erbrachten Dienstleistungen (im Wesentlichen automatisiert, minimale
    menschliche Beteiligung, nicht ohne Informationstechnologie) und Abgrenzung der „allgemeinen
    Geschäftsbedingungen für den Zugang“ von im Einzelfall ausgehandelten Individualvereinbarungen
    (letztere unterfallen nicht Art. 4 Abs. 1).
* Art. 4 Abs. 1 Buchst. a bis c und ErwG 22–25, 28 („Shop-like-a-local“-Fallgruppen):
  - **Buchst. a (Waren i. S. d. Art. 2 Nr. 15):** Lieferung an einen Ort in einem Mitgliedstaat, in
    den der Anbieter in seinen AGB Lieferung anbietet, oder Abholung an einem vereinbarten Ort in
    einem Mitgliedstaat, für den der Anbieter in seinen AGB eine Abholmöglichkeit anbietet — ohne
    Pflicht zur grenzüberschreitenden Lieferung außerhalb des Liefergebiets; Zwangsvollstreckungs-
    und gerichtliche Verkäufe sind gezielt vom Warenbegriff (Art. 2 Nr. 15) und damit von Buchst. a
    ausgenommen (nicht global von Art. 3 oder Art. 5).
  - **Buchst. b (Elektronisch erbrachte Dienstleistungen):** Cloud-Dienste, Webhosting,
    Data-Warehousing usw., mit der zentralen Ausnahme für Dienste, deren **Hauptmerkmal** die
    Bereitstellung des Zugangs zu urheberrechtlich geschützten Werken oder sonstigen
    Schutzgegenständen und deren Nutzung ist (einschließlich Verkaufs immaterieller
    Schutzgegenstände; Überprüfungsklausel Art. 9 Abs. 2).
  - **Buchst. c (Nicht-elektronisch erbrachte Dienstleistungen am physischen Standort):** Erbringung
    an einem physischen Standort im Hoheitsgebiet eines Mitgliedstaats, in dem der Anbieter tätig
    ist (z. B. Hotelunterbringung, Autovermietung, Eintrittskarten für Sportveranstaltungen,
    Musikfestivals oder Freizeitparks).
* Art. 4 Abs. 2 und ErwG 27:
  - Freiheit unterschiedlicher allgemeiner Geschäftsbedingungen einschließlich unterschiedlicher
    Nettoverkaufspreise zwischen Mitgliedstaaten, innerhalb eines Mitgliedstaats oder für bestimmte
    Kundengruppen — keine grenzüberschreitende Preisgleichheitspflicht, solange Kunden ungeachtet
    ihrer Herkunft in nichtdiskriminierender Weise Zugang zu den jeweiligen Angeboten haben.
* Art. 4 Abs. 3 und ErwG 29:
  - Keine aus der bloßen Einhaltung des Art. 4 Abs. 1 folgende Pflicht zur Erfüllung
    außervertraglicher gesetzlicher Anforderungen des Mitgliedstaats des Kunden (z. B.
    Kennzeichnungsvorschriften) oder zur Information darüber.
* Art. 4 Abs. 4 und ErwG 30:
  - Mehrwertsteuer-Kleinunternehmerausnahme nach Titel XII Kapitel 1 der RL 2006/112/EG — gilt
    ausschließlich für Art. 4 Abs. 1 **Buchst. b** (nicht für Buchst. a oder c!).
* Art. 4 Abs. 5 und ErwG 31:
  - Ausnahme bei gesetzlichen Verkaufsverboten im Unionsrecht oder unionsrechtskonformen
    mitgliedstaatlichen Recht (UAbs. 1) sowie Sonderregelung für gesetzlich verpflichtende
    Buchpreisbindung (UAbs. 2).
* System-Wechselwirkung mit Art. 3 Abs. 1, Art. 5 und Art. 1 Abs. 7 (`GeltungUndZugang.lean`,
  `ZahlungUndPassivverkauf.lean`):
  - Beweis der gespaltenen Rechtslage bei nicht-audiovisuellen urheberrechtlichen
    Elektronikdiensten (z. B. E-Books, Online-Spiele): Zugangssperrung zur Website ist nach Art. 3
    Abs. 1 verboten, während das spezielle AGB-Verbot des Art. 4 Abs. 1 Buchst. b nicht greift —
    **ohne** dass daraus eine unbedingte Verweigerungsfreiheit folgte: Art. 5 (Nichtdiskriminierung
    bei Zahlungsvorgängen) gilt fort, und über Art. 1 Abs. 7 bleibt Art. 20 Abs. 2 RL 2006/123/EG
    als Auffangmaßstab anwendbar (objektive Rechtfertigung erforderlich → `.offen`).

Lesarten:
* `LesartHauptmerkmalUrheberrecht` zum gesetzlich nicht definierten Begriff „Hauptmerkmal“ in
  Art. 4 Abs. 1 Buchst. b bei gemischten elektronisch erbrachten Dienstleistungen (z. B.
  Cloud-Plattform oder Kommunikationsdienst mit integrierten urheberrechtlich geschützten Inhalten):
  - `strengSchwerpunktUrheberrecht`: Die Ausnahme des Art. 4 Abs. 1 Buchst. b greift nur, wenn die
    Bereitstellung und Nutzung urheberrechtlich geschützter Werke eindeutig den wirtschaftlich-
    funktionalen Schwerpunkt (Hauptmerkmal) bildet; bei einem wesentlichen, aber nicht
    schwerpunktbildenden Inhaltsbestandteil bleibt das Diskriminierungsverbot des Art. 4 Abs. 1
    Buchst. b anwendbar.
  - `weitPraegenderInhaltsbestandteil`: Unter Betonung von Art. 1 Abs. 5 (Unberührtheit des
    Urheberrechts) löst bereits ein wesentlicher, für das Angebot prägender urheberrechtlich
    geschützter Inhaltsbestandteil die Ausnahme des Art. 4 Abs. 1 Buchst. b aus.

Nicht modelliert:
* Einzelfallabgrenzung der elektronisch erbrachten Dienstleistungen nach Anhang II der MwSt-RL
  2006/112/EG und Art. 7 Abs. 2–3 sowie Anhang I der DVO (EU) Nr. 282/2011 (ErwG 14).
* Unionsrechtskonformität einzelner nationaler Buchpreisbindungsgesetze oder gesetzlicher
  Verkaufsverbote (Art. 4 Abs. 5): wird explizit über `Option Bool` übergeben (`none` → `.offen`).
* Einzelne Kundendienst- und Gewährleistungsfragen nach RL (EU) 2019/771 (Nachfolgerin der in
  ErwG 28 genannten RL 1999/44/EG) und RL 2011/83/EU (ErwG 28).
-/

namespace EuLawLean.Geoblocking

open EuLawLean

/-! ## Wörtliche Zitate (`32018R0302`) -/

def erwg15 : Zitat := zitat "32018R0302" "ErwG 15"
  "Geschäftsbedingungen, die im Einzelfall zwischen Anbieter und Kunden ausgehandelt werden, \
  sollten für die Zwecke dieser Verordnung nicht als allgemeine Geschäftsbedingungen für den Zugang \
  gelten."

def erwg23 : Zitat := zitat "32018R0302" "ErwG 23"
  "Das kann bedeuten, dass ausländische Kunden die Ware in dem betreffenden Mitgliedstaat oder in \
  einem anderen Mitgliedstaat, in den der Anbieter liefert, abholen oder die grenzüberschreitende \
  Lieferung der Waren auf eigene Kosten selbst organisieren müssen."

def erwg27 : Zitat := zitat "32018R0302" "ErwG 27"
  "Das Verbot sollte auch nicht so verstanden werden, dass es Anbietern untersagt ist, in \
  nichtdiskriminierender Weise unterschiedliche Bedingungen, einschließlich unterschiedlicher \
  Preise, an verschiedenen Verkaufsstellen wie Ladengeschäften oder Internetseiten anzubieten oder \
  bestimmte Angebote nur für ein bestimmtes Gebiet in einem Mitgliedstaat zu machen."

def erwg28 : Zitat := zitat "32018R0302" "ErwG 28"
  "Diese Verordnung sollte daher nicht dahingehend verstanden werden, dass sie eine Verpflichtung \
  auferlegt, Waren grenzüberschreitend in einen anderen Mitgliedstaat zu liefern, wenn der Anbieter \
  seinen Kunden die Möglichkeit einer solchen Lieferung ansonsten nicht anbieten würde."

def erwg30 : Zitat := zitat "32018R0302" "ErwG 30"
  "Anbieter, die unter die Sonderregelung des Titels XII Kapitel 1 der Richtlinie 2006/112/EG \
  fallen, müssen in dem Mitgliedstaat, in dem sie ansässig sind, keine Mehrwertsteuer entrichten."

def erwg31 : Zitat := zitat "32018R0302" "ErwG 31"
  "Nach den Rechtsvorschriften der Mitgliedstaaten können Anbieter nach dem Unionsrecht auch \
  verpflichtet sein, bestimmte Regeln zur Preisbindung bei Büchern einzuhalten. Anbieter sollten \
  nicht daran gehindert werden, solche Rechtsvorschriften soweit erforderlich einzuhalten."

def art2_1 : Zitat := zitat "32018R0302" "Art. 2 Nr. 1"
  "„elektronisch erbrachte Dienstleistungen“ Dienstleistungen, die über das Internet oder ein \
  elektronisches Netz erbracht werden, deren Erbringung aufgrund ihres Charakters im Wesentlichen \
  automatisiert und nur mit minimaler menschlicher Beteiligung erfolgt und die ohne \
  Informationstechnologie nicht erbracht werden können;"

def art4_1_einleitung : Zitat := zitat "32018R0302" "Art. 4 Abs. 1"
  "Ein Anbieter darf für den Zugang zu Waren oder Dienstleistungen keine unterschiedlichen \
  allgemeinen Geschäftsbedingungen für den Zugang aus Gründen der Staatsangehörigkeit, des \
  Wohnsitzes oder des Ortes der Niederlassung des Kunden anwenden, wenn der Kunde anstrebt,"

def art4_1_a : Zitat := zitat "32018R0302" "Art. 4 Abs. 1 Buchst. a"
  "Waren von einem Anbieter zu kaufen, und diese Waren entweder an einen Ort in einem Mitgliedstaat \
  geliefert werden, an den der Anbieter in den allgemeinen Geschäftsbedingungen für den Zugang die \
  Lieferung anbietet, oder wenn die Waren an einem zwischen dem Anbieter und dem Kunden \
  vereinbarten Ort in einem Mitgliedstaat, für den der Anbieter in den allgemeinen \
  Geschäftsbedingungen für den Zugang eine solche Möglichkeit anbietet, abgeholt werden;"

def art4_1_b : Zitat := zitat "32018R0302" "Art. 4 Abs. 1 Buchst. b"
  "von dem Anbieter elektronisch erbrachte Dienstleistungen zu beziehen, deren Hauptmerkmal nicht \
  die Bereitstellung des Zugangs zu urheberrechtlich geschützten Werken oder sonstigen \
  Schutzgegenständen und deren Nutzung ist, einschließlich des Verkaufs von urheberrechtlich \
  geschützten Werken oder immateriellen Schutzgegenständen;"

def art4_1_c : Zitat := zitat "32018R0302" "Art. 4 Abs. 1 Buchst. c"
  "andere als elektronisch erbrachte Dienstleistungen von einem Anbieter an einem physischen \
  Standort im Hoheitsgebiet eines Mitgliedstaats, in dem der Anbieter tätig ist, zu erhalten."

def art4_2 : Zitat := zitat "32018R0302" "Art. 4 Abs. 2"
  "Das Verbot nach Absatz 1 hindert Anbieter nicht daran, allgemeine Geschäftsbedingungen für den \
  Zugang, einschließlich Nettoverkaufspreisen, anzubieten, die sich von einem Mitgliedstaat zum \
  anderen oder innerhalb eines Mitgliedstaats unterscheiden und die Kunden in einem bestimmten \
  Gebiet oder bestimmten Kundengruppen in nichtdiskriminierender Weise angeboten werden."

def art4_3 : Zitat := zitat "32018R0302" "Art. 4 Abs. 3"
  "Die bloße Einhaltung des Verbots gemäß Absatz 1 an sich bedeutet nicht, dass ein Anbieter \
  verpflichtet ist, außervertragliche gesetzliche Anforderungen des Mitgliedstaats des Kunden für \
  die jeweiligen Waren und Dienstleistungen zu erfüllen oder die Kunden über diese Anforderungen zu \
  informieren."

def art4_4 : Zitat := zitat "32018R0302" "Art. 4 Abs. 4"
  "Das Verbot nach Absatz 1 Buchstabe b gilt nicht für Anbieter, die nach Titel XII Kapitel 1 der \
  Richtlinie 2006/112/EG von der Mehrwertsteuer befreit sind."

def art4_5 : Zitat := zitat "32018R0302" "Art. 4 Abs. 5"
  "Das Verbot nach Absatz 1 gilt nicht, sofern es dem Anbieter durch eine bestimmte Vorschrift im \
  Unionsrecht oder in dem Unionsrecht entsprechendem mitgliedstaatlichem Recht untersagt ist, \
  bestimmten Kunden oder Kunden in bestimmten Hoheitsgebieten Waren zu verkaufen oder \
  Dienstleistungen für sie zu erbringen. Beim Verkauf von Büchern ist es den Anbietern durch das \
  Verbot nach Absatz 1 nicht untersagt, unterschiedliche Preise für Kunden in bestimmten Gebieten \
  anzuwenden, sofern sie hierzu durch dem Unionsrecht entsprechendes Recht der Mitgliedstaaten \
  verpflichtet sind."

def art9_2 : Zitat := zitat "32018R0302" "Art. 9 Abs. 2"
  "Bei der ersten Bewertung nach Absatz 1 werden insbesondere der Anwendungsbereich dieser \
  Verordnung und der Umfang des Verbots nach Artikel 4 Absatz 1 Buchstabe b bewertet, und es wird \
  geprüft, ob diese Verordnung auch für elektronisch erbrachte Dienstleistungen gelten sollte, deren \
  Hauptmerkmal die Bereitstellung des Zugangs zu urheberrechtlich geschützten Werken oder sonstigen \
  Schutzgegenständen und deren Nutzung ist, einschließlich des Verkaufs von urheberrechtlich \
  geschützten Werken oder immateriellen Schutzgegenständen, sofern der Anbieter über die \
  erforderlichen Rechte für die betreffenden Hoheitsgebiete verfügt."

/-! ## Fallgruppen des Art. 4 Abs. 1 und Lesarten zum urheberrechtlichen Hauptmerkmal -/

/-- Anteil urheberrechtlich geschützter Werke oder sonstiger Schutzgegenstände bei einer
    nicht-audiovisuellen elektronisch erbrachten Dienstleistung (Art. 4 Abs. 1 Buchst. b). -/
inductive UrheberrechtsAnteilElektronisch where
  /-- Keine Bereitstellung des Zugangs zu urheberrechtlich geschützten Werken (z. B. reines
      Cloud-Storage, Webhosting, Data-Warehousing, Firewall — ErwG 24). -/
  | keineUrheberrechtsinhalte
  /-- Lediglich untergeordnete Nebenfunktion (z. B. urheberrechtlich geschützte Hilfedokumentation
      oder Standard-Icons innerhalb eines Cloud-Dienstes). -/
  | untergeordneteNebenfunktion
  /-- Gemischter elektronischer Dienst mit wesentlichem, prägendem Inhaltsbestandteil, der aber
      wirtschaftlich-funktional nicht eindeutig der alleinige Schwerpunkt ist (Auslegungszone!). -/
  | wesentlicherBestandteilNichtSchwerpunkt
  /-- Eindeutiges Hauptmerkmal ist Zugang zu und Nutzung von urheberrechtlich geschützten Werken
      oder deren immaterieller Verkauf (z. B. E-Books, Musik-Streaming, Online-Spiele). -/
  | eindeutigesHauptmerkmal
  /-- Gewicht des urheberrechtlichen Bestandteils ist tatrichterlich ungeklärt (`→ .offen`). -/
  | schwerpunktUngeklaert
deriving DecidableEq, Repr

/-- Explizite Lesarten zum Begriff „Hauptmerkmal“ in Art. 4 Abs. 1 Buchst. b bei gemischten
    nicht-audiovisuellen elektronisch erbrachten Dienstleistungen. -/
inductive LesartHauptmerkmalUrheberrecht where
  /-- Enge Schwerpunktlesart: Die Ausnahme des Art. 4 Abs. 1 Buchst. b greift nur, wenn die
      Bereitstellung urheberrechtlich geschützter Inhalte eindeutig das Hauptmerkmal (Schwerpunkt)
      bildet. Ein wesentlicher, aber nicht schwerpunktbildender Bestandteil bleibt von Art. 4
      Abs. 1 Buchst. b erfasst. -/
  | strengSchwerpunktUrheberrecht
  /-- Weitere, auf Art. 1 Abs. 5 gestützte Lesart: Bereits ein wesentlicher, für das Angebot
      prägender urheberrechtlich geschützter Inhaltsbestandteil löst die Ausnahme des Art. 4 Abs. 1
      Buchst. b aus. -/
  | weitPraegenderInhaltsbestandteil
deriving DecidableEq, Repr

/-- Prüft für eine elektronisch erbrachte Dienstleistung, ob die urheberrechtliche Ausnahme des
    Art. 4 Abs. 1 Buchst. b greift (`.ja` = ausgenommen, `.nein` = von Buchst. b erfasst,
    `.offen` = Schwerpunkt ungeklärt). -/
def istUrheberrechtHauptmerkmalArt4Abs1b (l : LesartHauptmerkmalUrheberrecht)
    (anteil : UrheberrechtsAnteilElektronisch) : Ergebnis :=
  match anteil with
  | .keineUrheberrechtsinhalte => .nein
  | .untergeordneteNebenfunktion => .nein
  | .eindeutigesHauptmerkmal => .ja
  | .schwerpunktUngeklaert => .offen
  | .wesentlicherBestandteilNichtSchwerpunkt =>
    match l with
    | .strengSchwerpunktUrheberrecht => .nein
    | .weitPraegenderInhaltsbestandteil => .ja

/-- Die drei „Shop-like-a-local“-Fallgruppen des Art. 4 Abs. 1 Buchst. a bis c (sowie nicht
    erfasste Konstellationen). -/
inductive LeistungsFallgruppeArt4 where
  /-- Art. 4 Abs. 1 Buchst. a (Warenkauf i. S. d. Art. 2 Nr. 15):
      * `lieferortInAngebotenemLieferMS`: Ware wird an einen Ort in einem Mitgliedstaat geliefert,
        in den der Anbieter in seinen AGB Lieferung anbietet;
      * `abholungAnVereinbartemOrtInAngebotenemMS`: Ware wird an einem zwischen Anbieter und Kunde
        vereinbarten Ort in einem Mitgliedstaat abgeholt, für den die AGB Abholung vorsehen;
      * `istBuchverkauf`: relevant für die Buchpreisbindungsausnahme in Art. 4 Abs. 5 UAbs. 2;
      * `istZwangsvollstreckungsware`: Art. 2 Nr. 15 — Gegenstände, die aufgrund von
        Zwangsvollstreckungsmaßnahmen oder anderen gerichtlichen Maßnahmen verkauft werden, sind
        keine „Waren“ i. S. d. Art. 4 Abs. 1 Buchst. a (während Art. 3 und Art. 5 davon nicht global
        ausgenommen sind). -/
  | warenkauf
      (lieferortInAngebotenemLieferMS : Bool)
      (abholungAnVereinbartemOrtInAngebotenemMS : Bool)
      (istBuchverkauf : Bool)
      (istZwangsvollstreckungsware : Bool)
  /-- Art. 4 Abs. 1 Buchst. b (Elektronisch erbrachte Dienstleistung nach Art. 2 Nr. 1):
      * `urheberrechtsAnteil`: Prüfung der Urheberrechtsausnahme;
      * `anbieterMwstKleinunternehmerBefreit`: Art. 4 Abs. 4 (Titel XII Kapitel 1 RL 2006/112/EG). -/
  | elektronischeDienstleistung
      (urheberrechtsAnteil : UrheberrechtsAnteilElektronisch)
      (anbieterMwstKleinunternehmerBefreit : Bool)
  /-- Art. 4 Abs. 1 Buchst. c (Nicht-elektronisch erbrachte Dienstleistung am physischen Standort):
      * `physischerStandortInMS`: Erbringung an einem physischen Standort im Hoheitsgebiet eines
        Mitgliedstaats;
      * `anbieterInDiesemMSTaetig`: Anbieter ist in diesem Mitgliedstaat tätig. -/
  | physischeDienstleistung
      (physischerStandortInMS : Bool)
      (anbieterInDiesemMSTaetig : Bool)
deriving DecidableEq, Repr

/-- Vollständige Eingaben zur Prüfung des Zugangs zu Waren oder Dienstleistungen nach Art. 4. -/
structure WarenUndDiensteAnfrage where
  /-- Allgemeiner Anwendungsbereich der Verordnung (Art. 1–2, Art. 11 Abs. 1). -/
  geltung : GeltungsAnfrage
  /-- Fallgruppe nach Art. 4 Abs. 1 Buchst. a, b oder c. -/
  fallgruppe : LeistungsFallgruppeArt4
  /-- Art. 2 Nr. 14 i. V. m. ErwG 15: Handelt es sich um allgemeine Geschäftsbedingungen für den
      Zugang (`true`) oder um im Einzelfall direkt zwischen Anbieter und Kunde ausgehandelte
      Individualbedingungen (`false`)? -/
  allgemeineGeschaeftsbedingungen : Bool
  /-- Wendet der Anbieter unterschiedliche Bedingungen für den Zugang (einschließlich
      Verkaufsverweigerung oder abweichender Nettoverkaufspreise auf derselben Angebotsstelle) an? -/
  unterschiedlicheBedingungenAngewendet : Bool
  /-- Beruht die unterschiedliche Behandlung direkt oder indirekt auf Staatsangehörigkeit, Wohnsitz
      oder Ort der Niederlassung des Kunden (und nicht etwa auf bloßer Wahl einer anderen
      Verkaufsstelle i. S. d. Art. 4 Abs. 2)? -/
  grundIstKundenherkunft : Bool
  /-- Art. 4 Abs. 5 UAbs. 1: Untersagt eine bestimmte Vorschrift im Unionsrecht oder im mit dem
      Unionsrecht übereinstimmenden mitgliedstaatlichen Recht dem Anbieter den Verkauf bzw. die
      Leistungserbringung an diese Kunden oder in diesen Hoheitsgebieten? `none` → `.offen`. -/
  gesetzlichesVerkaufsverbot : Option Bool
  /-- Art. 4 Abs. 5 UAbs. 2 (nur relevant bei Buchverkauf): Ist der Anbieter durch unionsrechts-
      konformes mitgliedstaatliches Recht zu unterschiedlichen Preisen in bestimmten Gebieten
      (Buchpreisbindung) verpflichtet und beschränkt sich die Abweichung auf den Buchpreis?
      `none` → `.offen`. -/
  verpflichtendeBuchpreisbindung : Option Bool
deriving DecidableEq, Repr

/-- Prüft, ob die spezifischen Voraussetzungen einer der drei Fallgruppen des Art. 4 Abs. 1
    Buchst. a bis c (einschließlich Art. 2 Nr. 15 für Buchst. a sowie der MwSt-Ausnahme des
    Art. 4 Abs. 4 für Buchst. b) erfüllt sind. -/
def fallgruppeErfasstArt4Abs1 (lUrh : LesartHauptmerkmalUrheberrecht)
    (fg : LeistungsFallgruppeArt4) : Ergebnis :=
  match fg with
  | .warenkauf lieferung abholung _ istZwangsvollstreckung =>
    if istZwangsvollstreckung then .nein
    else if lieferung || abholung then .ja else .nein
  | .elektronischeDienstleistung anteil mwstBefreit =>
    if mwstBefreit then
      .nein
    else
      match istUrheberrechtHauptmerkmalArt4Abs1b lUrh anteil with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen
  | .physischeDienstleistung imMS taetig =>
    if imMS && taetig then .ja else .nein

/-- Art. 4 Abs. 1, 4 und 5: Verstößt die Anwendung unterschiedlicher allgemeiner
    Geschäftsbedingungen für den Zugang gegen das Diskriminierungsverbot des Art. 4 Abs. 1?
    Auch bei `.offen`-Anwendbarkeit der Verordnung werden definitive Ausschlüsse (Individual-AGB,
    nicht erfasste Fallgruppe, gesetzliches Verkaufsverbot nach Abs. 5 UAbs. 1 oder verpflichtende
    Buchpreisbindung nach Abs. 5 UAbs. 2) vorrangig mit `.nein` entschieden. -/
def ungleichbehandlungVerbotenArt4 (lB2B : LesartB2BDualPurpose)
    (lUrh : LesartHauptmerkmalUrheberrecht) (a : WarenUndDiensteAnfrage) : Ergebnis :=
  let materiell : Ergebnis :=
    if !a.allgemeineGeschaeftsbedingungen || !a.unterschiedlicheBedingungenAngewendet ||
       !a.grundIstKundenherkunft then
      .nein
    else
      let verbotErgebnis : Ergebnis :=
        match a.gesetzlichesVerkaufsverbot with
        | some true => .nein
        | some false => .ja
        | none => .offen
      let buchpreisAusnahme : Ergebnis :=
        match a.fallgruppe with
        | .warenkauf _ _ true false =>
          match a.verpflichtendeBuchpreisbindung with
          | some true => .nein
          | some false => .ja
          | none => .offen
        | _ => .ja
      ergebnisUnd (fallgruppeErfasstArt4Abs1 lUrh a.fallgruppe)
        (ergebnisUnd verbotErgebnis buchpreisAusnahme)
  ergebnisUnd (verordnungAnwendbar lB2B a.geltung) materiell

/-! ## Freiheit differenzierter Angebote und fehlende Compliance-Pflicht im Kundenstaat (Art. 4 Abs. 2–3) -/

/-- Art. 4 Abs. 2 i. V. m. ErwG 27 (**definitionales/strukturelles Modell-Prädikat**):
    Darf ein Anbieter auf zwei verschiedenen Verkaufsstellen bzw. länderspezifischen Websites
    unterschiedliche Nettoverkaufspreise (`preisA` vs. `preisB` in Cent) anbieten?
    Ja, auch wenn `preisA ≠ preisB`, **sofern** beide Angebote Kunden aus allen Mitgliedstaaten in
    nichtdiskriminierender Weise offenstehen (`beideAngeboteDiskriminierungsfreiZugaenglich = true`).
    Methodischer Hinweis: Die Funktion kodiert definitional die gesetzliche Prämisse fehlender
    Preisgleichheitspflicht; die materielle Prüfung des diskriminierungsfreien Zugangs selbst
    erfolgt über `zugangsmassnahmeVerbotenArt3`, `ungleichbehandlungVerbotenArt4` und
    `zahlungsdiskriminierungVerbotenArt5Abs1`. -/
def preisDifferenzierungZulaessigArt4Abs2 (_preisACent _preisBCent : Nat)
    (beideAngeboteDiskriminierungsfreiZugaenglich : Bool) : Bool :=
  beideAngeboteDiskriminierungsfreiZugaenglich

/-- Art. 4 Abs. 3 i. V. m. ErwG 29 (**definitionale Safe-Harbor-Projektion**):
    Ergibt sich allein aus der Einhaltung des Verbots nach Art. 4 Abs. 1 eine Pflicht des Anbieters,
    außervertragliche gesetzliche Anforderungen des **Mitgliedstaats des Kunden** (z. B.
    Kennzeichnung, branchenspezifische Normen im Kundenstaat) zu erfüllen oder den Kunden darüber
    zu informieren?
    Nur dann (`.ja`), wenn eine eigenständige Rechtsgrundlage außerhalb der bloßen Einhaltung von
    Art. 4 Abs. 1 eingreift (`eigenstaendigeRechtsgrundlageAusserhalbArt4`). -/
def kundenstaatCompliancePflichtDurchArt4Abs1
    (_einhaltungArt4Abs1 : Bool)
    (eigenstaendigeRechtsgrundlageAusserhalbArt4 : Option Bool) : Ergebnis :=
  match eigenstaendigeRechtsgrundlageAusserhalbArt4 with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Sätze, Auslegungsdivergenzen, Systembrüche und Nicht-Leerheit -/

/-- Art. 2 Nr. 14 i. V. m. ErwG 15: Im Einzelfall ausgehandelte Individualvereinbarungen fallen
    niemals unter das Verbot des Art. 4 Abs. 1. -/
theorem individualvereinbarung_nicht_von_art4_erfasst
    (lB2B : LesartB2BDualPurpose) (lUrh : LesartHauptmerkmalUrheberrecht)
    (a : WarenUndDiensteAnfrage)
    (hInd : a.allgemeineGeschaeftsbedingungen = false) :
    ungleichbehandlungVerbotenArt4 lB2B lUrh a = .nein := by
  unfold ungleichbehandlungVerbotenArt4
  cases verordnungAnwendbar lB2B a.geltung <;> simp [ergebnisUnd, hInd]

/-- Art. 4 Abs. 1 Buchst. a i. V. m. ErwG 23 & 28: Keine grenzüberschreitende Lieferpflicht!
    Wünscht der Kunde Lieferung in einen Mitgliedstaat, in den der Anbieter nicht liefert, und
    keine Abholung in einem angebotenen Abhol-Mitgliedstaat, greift Art. 4 Abs. 1 Buchst. a nicht
    (`.nein`); bei Lieferung in einen angebotenen Liefer-MS oder Abholung im angebotenen Abhol-MS
    hingegen schon (`.ja`). -/
theorem art4_abs1a_keine_lieferpflicht_aber_shop_like_a_local
    (lUrh : LesartHauptmerkmalUrheberrecht) (istBuch : Bool) :
    fallgruppeErfasstArt4Abs1 lUrh (.warenkauf false false istBuch false) = .nein ∧
    fallgruppeErfasstArt4Abs1 lUrh (.warenkauf true false istBuch false) = .ja ∧
    fallgruppeErfasstArt4Abs1 lUrh (.warenkauf false true istBuch false) = .ja := by
  simp [fallgruppeErfasstArt4Abs1]

/-- Art. 2 Nr. 15 (Warenbegriff — Zwangsvollstreckungsverkäufe nur aus Art. 4 Abs. 1 Buchst. a
    ausgeschlossen, nicht global aus der Verordnung):
    Werden Gegenstände aufgrund von Zwangsvollstreckungsmaßnahmen verkauft, greift das spezielle
    Warenkauf-Verbot nach Art. 4 Abs. 1 Buchst. a nicht (`.nein`), während die Verordnung als
    solche (`verordnungAnwendbar`) und damit insbesondere Art. 3 (Online-Zugang) nicht global
    durch Art. 2 Nr. 15 ausgeschlossen sind (`.ja`). -/
theorem art2_nr15_zwangsvollstreckungsware_nur_art4_abs1a_ausgeschlossen
    (lB2B : LesartB2BDualPurpose) (lUrh : LesartHauptmerkmalUrheberrecht) (mKunde : Mitgliedstaat) :
    let g : GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat mKunde) (.mitgliedstaat mKunde)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let zugang : OnlineZugangAnfrage :=
      { geltung := g
        massnahme := .sperrungOderBeschraenkung
        grundIstKundenherkunft := true
        abweichendeVersionLayoutSpracheOderZuschnitt := false
        ausdruecklicheZustimmungKunde := false
        urspruenglicheVersionWeiterhinLeichtZugaenglich := false
        erforderlichZurErfuellungRechtlicherAnforderung := some false
        klareErlaeuterungInUrspruenglicherSprache := false }
    let zwangskauf : WarenUndDiensteAnfrage :=
      { geltung := g
        fallgruppe := .warenkauf true false false true
        allgemeineGeschaeftsbedingungen := true
        unterschiedlicheBedingungenAngewendet := true
        grundIstKundenherkunft := true
        gesetzlichesVerkaufsverbot := some false
        verpflichtendeBuchpreisbindung := some false }
    verordnungAnwendbar lB2B g = .ja ∧
    zugangsmassnahmeVerbotenArt3 lB2B zugang = .ja ∧
    ungleichbehandlungVerbotenArt4 lB2B lUrh zwangskauf = .nein := by
  simp [verordnungAnwendbar, zugangsmassnahmeVerbotenArt3, ungleichbehandlungVerbotenArt4,
    ergebnisUnd, stichtagGeltungArt11Abs1, taetigkeitAusgeschlossen, istKundeArt2Nr13,
    kundeTerritorialBerechtigt, Staat.istEU, fallgruppeErfasstArt4Abs1]

/-- Art. 4 Abs. 1 Buchst. b (Lesartendivergenz „Hauptmerkmal“): Bei einem gemischten
    nicht-audiovisuellen elektronischen Dienst (wesentlicher urheberrechtlicher Inhaltsbestandteil,
    aber nicht wirtschaftlich-funktionaler Schwerpunkt) und ohne MwSt-Befreiung divergieren
    `strengSchwerpunktUrheberrecht` (`.ja` — Verbot gilt) und `weitPraegenderInhaltsbestandteil`
    (`.nein` — Ausnahme greift)! -/
theorem divergenz_hauptmerkmal_gemischter_elektronischer_dienst :
    fallgruppeErfasstArt4Abs1 .strengSchwerpunktUrheberrecht
      (.elektronischeDienstleistung .wesentlicherBestandteilNichtSchwerpunkt false) = .ja ∧
    fallgruppeErfasstArt4Abs1 .weitPraegenderInhaltsbestandteil
      (.elektronischeDienstleistung .wesentlicherBestandteilNichtSchwerpunkt false) = .nein := by
  decide

/-- Art. 4 Abs. 4 (Asymmetrie der MwSt-Kleinunternehmerausnahme): Die Befreiung nach Titel XII
    Kapitel 1 RL 2006/112/EG schließt ausschließlich Art. 4 Abs. 1 **Buchst. b** aus (`.nein`),
    während Warenkäufe (Buchst. a) und physische Dienstleistungen (Buchst. c) auch für
    MwSt-befreite Kleinunternehmer voll vom Verbot des Art. 4 Abs. 1 erfasst bleiben (`.ja`). -/
theorem art4_abs4_mwst_befreiung_nur_fuer_buchst_b
    (lUrh : LesartHauptmerkmalUrheberrecht) :
    fallgruppeErfasstArt4Abs1 lUrh (.elektronischeDienstleistung .keineUrheberrechtsinhalte true) = .nein ∧
    fallgruppeErfasstArt4Abs1 lUrh (.elektronischeDienstleistung .keineUrheberrechtsinhalte false) = .ja ∧
    fallgruppeErfasstArt4Abs1 lUrh (.warenkauf true false false false) = .ja ∧
    fallgruppeErfasstArt4Abs1 lUrh (.physischeDienstleistung true true) = .ja := by
  simp [fallgruppeErfasstArt4Abs1, istUrheberrechtHauptmerkmalArt4Abs1b]

/-- **System-Spaltung Art. 3 Abs. 1 vs. Art. 4 Abs. 1 Buchst. b vs. Art. 1 Abs. 7 bei
    nicht-audiovisuellen Urheberrechtsdiensten (z. B. E-Book-Shop oder Online-Spiele-Store):**
    Der Anbieter darf den Zugang eines Kunden aus einem anderen Mitgliedstaat zu seiner Website
    nach **Art. 3 Abs. 1 nicht sperren** (`.ja`), während das spezielle AGB-Verbot des **Art. 4
    Abs. 1 Buchst. b** für den urheberrechtlich geprägten elektronischen Dienst nicht greift
    (`.nein`). Dies begründet **keine** unbedingte Verweigerungsfreiheit: Art. 5
    (Zahlungsdiskriminierungsverbot, vgl. `ZahlungUndPassivverkauf.lean`) gilt fort, und über
    **Art. 1 Abs. 7** bleibt **Art. 20 Abs. 2 RL 2006/123/EG** als Auffangmaßstab anwendbar
    (objektive Rechtfertigung erforderlich → `.offen`). -/
theorem spaltung_art3_vs_art4_urheberrecht_elektronisch
    (lB2B : LesartB2BDualPurpose) (lUrh : LesartHauptmerkmalUrheberrecht)
    (mKunde : Mitgliedstaat) (sitzAnbieter : Staat) :
    let g : GeltungsAnfrage :=
      { taetigkeit := .nichtAudiovisuellerElektronischerDienstUrheberrecht
        kundenKategorie := .verbraucher (.mitgliedstaat mKunde) (.mitgliedstaat mKunde)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := sitzAnbieter
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let zugang : OnlineZugangAnfrage :=
      { geltung := g
        massnahme := .sperrungOderBeschraenkung
        grundIstKundenherkunft := true
        abweichendeVersionLayoutSpracheOderZuschnitt := false
        ausdruecklicheZustimmungKunde := false
        urspruenglicheVersionWeiterhinLeichtZugaenglich := false
        erforderlichZurErfuellungRechtlicherAnforderung := some false
        klareErlaeuterungInUrspruenglicherSprache := false }
    let kauf : WarenUndDiensteAnfrage :=
      { geltung := g
        fallgruppe := .elektronischeDienstleistung .eindeutigesHauptmerkmal false
        allgemeineGeschaeftsbedingungen := true
        unterschiedlicheBedingungenAngewendet := true
        grundIstKundenherkunft := true
        gesetzlichesVerkaufsverbot := some false
        verpflichtendeBuchpreisbindung := some false }
    zugangsmassnahmeVerbotenArt3 lB2B zugang = .ja ∧
    ungleichbehandlungVerbotenArt4 lB2B lUrh kauf = .nein ∧
    auffangpruefungArt1Abs7DienstleistungsRL g (ungleichbehandlungVerbotenArt4 lB2B lUrh kauf) = .offen := by
  simp [zugangsmassnahmeVerbotenArt3, ungleichbehandlungVerbotenArt4,
    auffangpruefungArt1Abs7DienstleistungsRL, ergebnisUnd, verordnungAnwendbar,
    stichtagGeltungArt11Abs1, taetigkeitAusgeschlossen, istKundeArt2Nr13,
    kundeTerritorialBerechtigt, Staat.istEU, fallgruppeErfasstArt4Abs1,
    istUrheberrechtHauptmerkmalArt4Abs1b]

/-- Art. 4 Abs. 2 (**definitional-strukturelles Modell-Lemma**): Unterschiedliche
    Nettoverkaufspreise auf länderspezifischen Websites (z. B. 100,00 EUR auf `.de` vs. 129,00 EUR
    auf `.fr`) schließen die Zulässigkeit nach `preisDifferenzierungZulaessigArt4Abs2` nicht aus,
    solange beide Angebote jedem EU-Kunden diskriminierungsfrei offenstehen; ohne
    diskriminierungsfreien Zugang ist die Differenzierung unzulässig. -/
theorem art4_abs2_preisdifferenzierung_ohne_preisgleichheitspflicht
    (preisA preisB : Nat) :
    preisDifferenzierungZulaessigArt4Abs2 preisA preisB true = true ∧
    preisDifferenzierungZulaessigArt4Abs2 preisA preisB false = false := by
  simp [preisDifferenzierungZulaessigArt4Abs2]

/-- Art. 4 Abs. 3 (**definitional-strukturelles Modell-Lemma**): Die bloße Einhaltung des Verbots
    aus Art. 4 Abs. 1 löst ohne eigenständige Rechtsgrundlage niemals eine Compliance- oder
    Informationspflicht im Mitgliedstaat des Kunden aus. -/
theorem art4_abs3_keine_compliance_pflicht_allein_durch_art4 (einhaltung : Bool) :
    kundenstaatCompliancePflichtDurchArt4Abs1 einhaltung (some false) = .nein := by
  rfl

/-- Art. 4 Abs. 5 UAbs. 2 (Buchpreisbindung): Nur eine gesetzliche *Verpflichtung* aus
    unionsrechtskonformem mitgliedstaatlichem Recht rechtfertigt unterschiedliche Buchpreise für
    Kunden in bestimmten Gebieten (`.nein`); ohne solche Verpflichtung greift Art. 4 Abs. 1
    (`.ja`). -/
theorem art4_abs5_buchpreisbindung_nur_bei_gesetzlicher_verpflichtung
    (lB2B : LesartB2BDualPurpose) (lUrh : LesartHauptmerkmalUrheberrecht) :
    let g : GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat .FR) (.mitgliedstaat .FR)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let buchOhnePflicht : WarenUndDiensteAnfrage :=
      { geltung := g
        fallgruppe := .warenkauf true false true false
        allgemeineGeschaeftsbedingungen := true
        unterschiedlicheBedingungenAngewendet := true
        grundIstKundenherkunft := true
        gesetzlichesVerkaufsverbot := some false
        verpflichtendeBuchpreisbindung := some false }
    let buchMitPflicht : WarenUndDiensteAnfrage :=
      { buchOhnePflicht with verpflichtendeBuchpreisbindung := some true }
    ungleichbehandlungVerbotenArt4 lB2B lUrh buchOhnePflicht = .ja ∧
    ungleichbehandlungVerbotenArt4 lB2B lUrh buchMitPflicht = .nein := by
  simp [ungleichbehandlungVerbotenArt4, ergebnisUnd, verordnungAnwendbar, stichtagGeltungArt11Abs1,
    taetigkeitAusgeschlossen, istKundeArt2Nr13, kundeTerritorialBerechtigt, Staat.istEU,
    fallgruppeErfasstArt4Abs1]

/-- Art. 4 Abs. 5 bei `.offen`-Anwendbarkeit: Selbst wenn die Verordnungsgeltung ungeklärt
    (`.offen`) ist, führen ein gesetzliches Verkaufsverbot (Abs. 5 UAbs. 1) oder eine
    verpflichtende Buchpreisbindung (Abs. 5 UAbs. 2) vorrangig zu `.nein` statt `.offen`. -/
theorem art4_offen_geltung_definitive_ausschluesse_bleiben_nein
    (lB2B : LesartB2BDualPurpose) (lUrh : LesartHauptmerkmalUrheberrecht)
    (g : GeltungsAnfrage) (hOffen : verordnungAnwendbar lB2B g = .offen) :
    let verkaufsverbot : WarenUndDiensteAnfrage :=
      { geltung := g
        fallgruppe := .warenkauf true false false false
        allgemeineGeschaeftsbedingungen := true
        unterschiedlicheBedingungenAngewendet := true
        grundIstKundenherkunft := true
        gesetzlichesVerkaufsverbot := some true
        verpflichtendeBuchpreisbindung := some false }
    let buchpreisbindung : WarenUndDiensteAnfrage :=
      { geltung := g
        fallgruppe := .warenkauf true false true false
        allgemeineGeschaeftsbedingungen := true
        unterschiedlicheBedingungenAngewendet := true
        grundIstKundenherkunft := true
        gesetzlichesVerkaufsverbot := none
        verpflichtendeBuchpreisbindung := some true }
    ungleichbehandlungVerbotenArt4 lB2B lUrh verkaufsverbot = .nein ∧
    ungleichbehandlungVerbotenArt4 lB2B lUrh buchpreisbindung = .nein := by
  simp [ungleichbehandlungVerbotenArt4, ergebnisUnd, fallgruppeErfasstArt4Abs1, hOffen]

/-- Nicht-Leerheit: Physische Dienstleistung nach Art. 4 Abs. 1 Buchst. c (Freizeitpark in FR
    verlangt Aufpreis von belgischem Kunden) ist verboten (`.ja`); Dienstleistung an einem
    physischen Standort außerhalb der EU nicht erfasst (`.nein`). -/
theorem beispiel_art4_abs1c_freizeitpark :
    let g : GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat .BE) (.mitgliedstaat .BE)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .FR
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let parkEU : WarenUndDiensteAnfrage :=
      { geltung := g
        fallgruppe := .physischeDienstleistung true true
        allgemeineGeschaeftsbedingungen := true
        unterschiedlicheBedingungenAngewendet := true
        grundIstKundenherkunft := true
        gesetzlichesVerkaufsverbot := some false
        verpflichtendeBuchpreisbindung := some false }
    let parkDrittstaat : WarenUndDiensteAnfrage :=
      { parkEU with fallgruppe := .physischeDienstleistung false true }
    ungleichbehandlungVerbotenArt4 .wortlautAusschliesslich .strengSchwerpunktUrheberrecht parkEU = .ja ∧
    ungleichbehandlungVerbotenArt4 .wortlautAusschliesslich .strengSchwerpunktUrheberrecht parkDrittstaat = .nein := by
  decide

end EuLawLean.Geoblocking
