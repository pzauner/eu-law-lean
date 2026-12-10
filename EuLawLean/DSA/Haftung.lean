import EuLawLean.DSA.Begriffe

/-!
# Haftungsprivilegien (Art. 4 bis 8 und Art. 16 Abs. 3 DSA)

Rechtsakt: Verordnung (EU) 2022/2065 (DSA), Amtsblattfassung ABl. L 277 vom 27. 10. 2022
(CELEX `32022R2065`).

Modelliert:
* Art. 4 Abs. 1 und 2: reine Durchleitung, drei kumulative Voraussetzungen; kurzzeitige
  Zwischenspeicherung nur im für die Übermittlung üblichen Umfang.
* Art. 5 Abs. 1: Caching, fünf kumulative Voraussetzungen.
* Art. 6 Abs. 1 bis 3: Hosting. Buchst. a (keine Kenntnis; bei Schadenersatz auch kein
  Bewusstsein offensichtlicher Umstände) *oder* Buchst. b (zügiges Handeln nach Kenntnis);
  Abs. 2 (Nutzer untersteht dem Anbieter); Abs. 3 (verbraucherschutzrechtliche Haftung von
  Plattformen für Fernabsatzverträge, wenn ein durchschnittlicher Verbraucher das Angebot der
  Plattform selbst zurechnet).
* Art. 4 Abs. 3, Art. 5 Abs. 2, Art. 6 Abs. 4: Anordnungen von Behörden und Gerichten bleiben
  möglich; die Privilegien betreffen nur die Haftung.
* Art. 7: Freiwillige Untersuchungen nach Treu und Glauben lassen die Privilegien unberührt.
* Art. 8: keine allgemeine Überwachungspflicht.
* Art. 16 Abs. 3: Eine vollständige Meldung, aus der ein sorgfältiger Anbieter die
  Rechtswidrigkeit ohne eingehende rechtliche Prüfung erkennen kann, begründet Kenntnis im Sinne
  von Art. 6.

Ergebnis „Haftungsausschluss greift“: `ja` oder `nein`. `nein` heißt nur, dass das Privileg nicht
eingreift; ob und wie der Anbieter haftet, bestimmt sich nach anderem Unionsrecht oder nationalem
Recht und ist nicht modelliert.

Nicht modelliert: Wertungen wie „zügig“, „offensichtlich“ oder „durchschnittlicher Verbraucher“;
sie gehen als Tatsachen (`Bool`) oder, wo die Wertung typischerweise offen ist, als `Ergebnis`
ein. Die Rechtsprechung des EuGH zur „aktiven Rolle“ (zur Vorgängerregelung in der Richtlinie
2000/31/EG) ist nicht abgebildet. Art. 9 und 10 (Anordnungen) sind nicht modelliert.
-/

namespace EuLawLean.DSA

open EuLawLean

def art4_1 : Zitat := zitat "32022R2065" "Art. 4 Abs. 1"
  "haftet der Diensteanbieter nicht für die übermittelten oder abgerufenen Informationen, sofern er \
  a) die Übermittlung nicht veranlasst, b) den Adressaten der übermittelten Informationen nicht \
  auswählt und c) die übermittelten Informationen nicht auswählt oder verändert."

def art4_2 : Zitat := zitat "32022R2065" "Art. 4 Abs. 2"
  "umfassen auch die automatische kurzzeitige Zwischenspeicherung der übermittelten Informationen, \
  soweit dies nur zur Durchführung der Übermittlung im Kommunikationsnetz geschieht und die \
  Informationen nicht länger gespeichert werden, als es für die Übermittlung üblicherweise \
  erforderlich ist."

def art4_3 : Zitat := zitat "32022R2065" "Art. 4 Abs. 3"
  "Dieser Artikel lässt die Möglichkeit unberührt, dass eine Justiz- oder Verwaltungsbehörde nach \
  dem Rechtssystem eines Mitgliedstaats vom Diensteanbieter verlangt, eine Zuwiderhandlung \
  abzustellen oder zu verhindern."

def art5_1 : Zitat := zitat "32022R2065" "Art. 5 Abs. 1"
  "haftet der Diensteanbieter nicht für die automatische, zeitlich begrenzte Zwischenspeicherung, \
  die dem alleinigen Zweck dient, die Übermittlung der Information an andere Nutzer auf deren \
  Anfrage effizienter oder sicherer zu gestalten, sofern seitens des Anbieters folgende \
  Voraussetzungen erfüllt sind: a) er verändert die Informationen nicht,"

def art5_1_e : Zitat := zitat "32022R2065" "Art. 5 Abs. 1 Buchst. e"
  "er handelt zügig, um von ihm gespeicherte Informationen zu entfernen oder den Zugang zu ihnen zu \
  sperren, sobald er tatsächliche Kenntnis davon erhält, dass die Informationen am ursprünglichen \
  Ausgangsort der Übermittlung aus dem Netz entfernt wurden oder der Zugang zu ihnen gesperrt wurde \
  oder eine Justiz- oder Verwaltungsbehörde die Entfernung oder Sperrung angeordnet hat."

def art6_1 : Zitat := zitat "32022R2065" "Art. 6 Abs. 1"
  "haftet der Diensteanbieter nicht für die im Auftrag eines Nutzers gespeicherten Informationen, \
  sofern er a) keine tatsächliche Kenntnis von einer rechtswidrigen Tätigkeit oder rechtswidrigen \
  Inhalten hat und sich in Bezug auf Schadenersatzansprüche auch keiner Tatsachen oder Umstände \
  bewusst ist, aus denen eine rechtswidrige Tätigkeit oder rechtswidrige Inhalte offensichtlich \
  hervorgeht, oder b) sobald er diese Kenntnis oder dieses Bewusstsein erlangt, zügig tätig wird, \
  um den Zugang zu den rechtswidrigen Inhalten zu sperren oder diese zu entfernen."

def art6_2 : Zitat := zitat "32022R2065" "Art. 6 Abs. 2"
  "Absatz 1 findet keine Anwendung, wenn der Nutzer dem Diensteanbieter untersteht oder von ihm \
  beaufsichtigt wird."

def art6_3 : Zitat := zitat "32022R2065" "Art. 6 Abs. 3"
  "Absatz 1 findet keine Anwendung auf die verbraucherschutzrechtliche Haftung von \
  Online-Plattformen, die Verbrauchern das Abschließen von Fernabsatzverträgen mit Unternehmern \
  ermöglichen, wenn die Online-Plattform die spezifischen Einzelinformationen dazu darstellt oder \
  die betreffende Einzeltransaktion anderweitig in einer Weise ermöglicht, bei der ein \
  durchschnittlicher Verbraucher davon ausgehen kann, dass die Information oder das Produkt oder \
  die Dienstleistung, die bzw. das Gegenstand der Transaktion ist, entweder von der \
  Online-Plattform selbst oder von einem ihrer Aufsicht unterstehenden Nutzer bereitgestellt wird."

def art7 : Zitat := zitat "32022R2065" "Art. 7"
  "Die Anbieter von Vermittlungsdiensten kommen für die in den Artikeln 4, 5 und 6 genannten \
  Haftungsausschlüsse auch dann in Betracht, wenn sie auf Eigeninitiative nach Treu und Glauben und \
  sorgfältig freiwillige Untersuchungen durchführen"

def art8 : Zitat := zitat "32022R2065" "Art. 8"
  "Anbietern von Vermittlungsdiensten wird keine allgemeine Verpflichtung auferlegt, die von ihnen \
  übermittelten oder gespeicherten Informationen zu überwachen oder aktiv nach Umständen zu \
  forschen, die auf eine rechtswidrige Tätigkeit hindeuten."

def art16_3 : Zitat := zitat "32022R2065" "Art. 16 Abs. 3"
  "Die im vorliegenden Artikel genannten Meldungen bewirken, dass für die Zwecke des Artikels 6 von \
  einer tatsächlichen Kenntnis oder einem Bewusstsein in Bezug auf die betreffende Einzelinformation \
  ausgegangen wird, wenn sie es einem sorgfältig handelnden Anbieter von Hostingdiensten \
  ermöglichen, ohne eingehende rechtliche Prüfung festzustellen, dass die einschlägige Tätigkeit \
  oder Information rechtswidrig ist."

def art16_2_c : Zitat := zitat "32022R2065" "Art. 16 Abs. 2 Buchst. c"
  "den Namen und die E-Mail-Adresse der meldenden Person oder Einrichtung, es sei denn, es handelt \
  sich um Informationen, bei denen davon ausgegangen wird, dass sie eine in den Artikeln 3 bis 7 \
  der Richtlinie 2011/93/EU genannte Straftat betreffen;"

/-! ## Art. 4: reine Durchleitung -/

/-- Sachverhalt bei reiner Durchleitung. -/
structure Durchleitung where
  veranlasstUebermittlung : Bool
  waehltAdressat : Bool
  waehltOderVeraendertInformation : Bool
  /-- Art. 4 Abs. 2: Zwischenspeicherung über das für die Übermittlung übliche Maß hinaus. -/
  speichertLaengerAlsUeblich : Bool := false
  /-- Art. 7: freiwillige Untersuchungen nach Treu und Glauben. -/
  freiwilligeUntersuchungen : Bool := false
deriving Repr

/-- Art. 4 Abs. 1 und 2: Greift der Haftungsausschluss? -/
def haftungsausschlussArt4 (d : Durchleitung) : Ergebnis :=
  ausBool (!d.veranlasstUebermittlung && !d.waehltAdressat &&
    !d.waehltOderVeraendertInformation && !d.speichertLaengerAlsUeblich)

/-- Zugangsanbieter, der nur weiterleitet. -/
def neutralerZugang : Durchleitung := ⟨false, false, false, false, false⟩

theorem art4_neutral : haftungsausschlussArt4 neutralerZugang = .ja := rfl
/-- Wer Inhalte verändert, etwa Werbung einfügt, verliert das Privileg. -/
theorem art4_veraendert :
    haftungsausschlussArt4 { neutralerZugang with waehltOderVeraendertInformation := true } =
      .nein := rfl
theorem art4_veranlasst :
    haftungsausschlussArt4 { neutralerZugang with veranlasstUebermittlung := true } = .nein := rfl
theorem art4_adressat :
    haftungsausschlussArt4 { neutralerZugang with waehltAdressat := true } = .nein := rfl
theorem art4_speicher :
    haftungsausschlussArt4 { neutralerZugang with speichertLaengerAlsUeblich := true } = .nein :=
  rfl

/-- Art. 4 Abs. 1: Die Voraussetzungen sind kumulativ. -/
theorem art4_kumulativ (d : Durchleitung) :
    haftungsausschlussArt4 d = .ja ↔
      d.veranlasstUebermittlung = false ∧ d.waehltAdressat = false ∧
        d.waehltOderVeraendertInformation = false ∧ d.speichertLaengerAlsUeblich = false := by
  obtain ⟨a, b, c, e, f⟩ := d
  cases a <;> cases b <;> cases c <;> cases e <;> simp [haftungsausschlussArt4, ausBool]

/-! ## Art. 5: Caching -/

/-- Sachverhalt beim Caching, Art. 5 Abs. 1 Buchst. a bis e. -/
structure Caching where
  veraendertInformation : Bool
  beachtetZugangsbedingungen : Bool
  beachtetAktualisierungsregeln : Bool
  beeintraechtigtDatensammlung : Bool
  /-- Buchst. e: zügige Entfernung nach Kenntnis von Entfernung am Ausgangsort oder Anordnung. -/
  entferntZuegigNachKenntnis : Bool
  freiwilligeUntersuchungen : Bool := false
deriving Repr

/-- Art. 5 Abs. 1: Greift der Haftungsausschluss? -/
def haftungsausschlussArt5 (c : Caching) : Ergebnis :=
  ausBool (!c.veraendertInformation && c.beachtetZugangsbedingungen &&
    c.beachtetAktualisierungsregeln && !c.beeintraechtigtDatensammlung &&
    c.entferntZuegigNachKenntnis)

def ordentlicherCache : Caching := ⟨false, true, true, false, true, false⟩

theorem art5_ordentlich : haftungsausschlussArt5 ordentlicherCache = .ja := rfl
theorem art5_veraltet :
    haftungsausschlussArt5 { ordentlicherCache with beachtetAktualisierungsregeln := false } =
      .nein := rfl
theorem art5_saeumig :
    haftungsausschlussArt5 { ordentlicherCache with entferntZuegigNachKenntnis := false } = .nein :=
  rfl

/-! ## Art. 6: Hosting -/

/-- Sachverhalt beim Hosting. -/
structure Hosting where
  /-- Tatsächliche Kenntnis von der rechtswidrigen Tätigkeit oder dem Inhalt. -/
  tatsaechlicheKenntnis : Bool
  /-- Bewusstsein von Tatsachen oder Umständen, aus denen die Rechtswidrigkeit offensichtlich
      hervorgeht. -/
  bewusstsein : Bool
  /-- Nach Kenntnis oder Bewusstsein zügig gesperrt oder entfernt. -/
  zuegigGehandelt : Bool
  /-- Art. 6 Abs. 2: Der Nutzer untersteht dem Anbieter oder wird von ihm beaufsichtigt. -/
  nutzerUntersteht : Bool := false
  /-- Art. 6 Abs. 3: Online-Plattform, die Verbrauchern Fernabsatzverträge mit Unternehmern
      ermöglicht. -/
  fernabsatzPlattform : Bool := false
  /-- Art. 6 Abs. 3, Wertung: Ein durchschnittlicher Verbraucher kann davon ausgehen, dass die
      Plattform selbst oder ein ihr unterstehender Nutzer das Angebot bereitstellt. -/
  eindruckEigenesAngebot : Ergebnis := .nein
  freiwilligeUntersuchungen : Bool := false
deriving Repr

/-- Art der geltend gemachten Haftung. -/
structure Anspruch where
  /-- Schadenersatzanspruch (Art. 6 Abs. 1 Buchst. a, zweiter Halbsatz). -/
  schadenersatz : Bool
  /-- Verbraucherschutzrechtliche Haftung (Art. 6 Abs. 3). -/
  verbraucherschutz : Bool
deriving Repr

/-- Art. 6 Abs. 1 bis 3: Greift der Haftungsausschluss? -/
def haftungsausschlussArt6 (h : Hosting) (a : Anspruch) : Ergebnis :=
  if h.nutzerUntersteht then .nein
  else
    let kenntnis := h.tatsaechlicheKenntnis || (a.schadenersatz && h.bewusstsein)
    if kenntnis && !h.zuegigGehandelt then .nein
    else if a.verbraucherschutz && h.fernabsatzPlattform then nichtE h.eindruckEigenesAngebot
    else .ja

def strafrechtlich : Anspruch := ⟨false, false⟩
def schadenersatz : Anspruch := ⟨true, false⟩
def verbraucherschutzrechtlich : Anspruch := ⟨false, true⟩

/-- Gutgläubiger Hoster ohne Kenntnis. -/
def ahnungslos : Hosting :=
  { tatsaechlicheKenntnis := false, bewusstsein := false, zuegigGehandelt := false }

theorem art6_ohne_kenntnis (a : Anspruch) (ha : a.verbraucherschutz = false) :
    haftungsausschlussArt6 ahnungslos a = .ja := by
  simp [haftungsausschlussArt6, ahnungslos, ha]

/-- Kenntnis, aber zügig entfernt: Buchst. b. -/
theorem art6_zuegig :
    haftungsausschlussArt6
      { ahnungslos with tatsaechlicheKenntnis := true, zuegigGehandelt := true }
      schadenersatz = .ja := rfl

/-- Kenntnis und untätig: kein Privileg. -/
theorem art6_untaetig :
    haftungsausschlussArt6 { ahnungslos with tatsaechlicheKenntnis := true } strafrechtlich =
      .nein := rfl

/-- Bloßes Bewusstsein offensichtlicher Umstände schadet nur bei Schadenersatzansprüchen. -/
theorem art6_bewusstsein_schadenersatz :
    haftungsausschlussArt6 { ahnungslos with bewusstsein := true } schadenersatz = .nein := rfl
theorem art6_bewusstsein_sonst :
    haftungsausschlussArt6 { ahnungslos with bewusstsein := true } strafrechtlich = .ja := rfl

/-- Art. 6 Abs. 2: Inhalte eines beaufsichtigten Nutzers sind nicht privilegiert. -/
theorem art6_aufsicht (a : Anspruch) :
    haftungsausschlussArt6 { ahnungslos with nutzerUntersteht := true } a = .nein := rfl

/-- Art. 6 Abs. 3: Marktplatz, der das Angebot als eigenes erscheinen lässt. -/
def marktplatzEigenerEindruck : Hosting :=
  { ahnungslos with fernabsatzPlattform := true, eindruckEigenesAngebot := .ja }

theorem art6_3_verbraucherschutz :
    haftungsausschlussArt6 marktplatzEigenerEindruck verbraucherschutzrechtlich = .nein := rfl
/-- Für andere Ansprüche bleibt das Privileg. -/
theorem art6_3_nur_verbraucherschutz :
    haftungsausschlussArt6 marktplatzEigenerEindruck schadenersatz = .ja := rfl
/-- Klar als Fremdangebot erkennbar: Privileg bleibt. -/
theorem art6_3_fremdangebot :
    haftungsausschlussArt6 { marktplatzEigenerEindruck with eindruckEigenesAngebot := .nein }
      verbraucherschutzrechtlich = .ja := rfl
/-- Ungewertet: offen. -/
theorem art6_3_offen :
    haftungsausschlussArt6 { marktplatzEigenerEindruck with eindruckEigenesAngebot := .offen }
      verbraucherschutzrechtlich = .offen := rfl

/-- Art. 6 Abs. 1 Buchst. a oder b: Ohne einschlägige Kenntnis entscheidet zügiges Handeln nicht. -/
theorem art6_zuegig_irrelevant_ohne_kenntnis (h : Hosting) (a : Anspruch)
    (hk : h.tatsaechlicheKenntnis = false) (hb : h.bewusstsein = false) :
    haftungsausschlussArt6 { h with zuegigGehandelt := true } a = haftungsausschlussArt6 h a := by
  simp [haftungsausschlussArt6, hk, hb]

/-! ## Art. 4 Abs. 3, Art. 5 Abs. 2, Art. 6 Abs. 4: Anordnungen bleiben möglich -/

/-- Ob eine Behörde oder ein Gericht das Abstellen einer Zuwiderhandlung verlangen darf, regelt
    das nationale Recht; das Privileg ändert daran nichts. -/
def anordnungZulaessig (_privileg : Ergebnis) : Ergebnis := .offen

theorem anordnung_trotz_privileg : anordnungZulaessig (haftungsausschlussArt4 neutralerZugang) =
    anordnungZulaessig .nein := rfl

/-! ## Art. 7: freiwillige Untersuchungen -/

theorem art7_durchleitung (d : Durchleitung) :
    haftungsausschlussArt4 { d with freiwilligeUntersuchungen := true } =
      haftungsausschlussArt4 { d with freiwilligeUntersuchungen := false } := rfl

theorem art7_caching (c : Caching) :
    haftungsausschlussArt5 { c with freiwilligeUntersuchungen := true } =
      haftungsausschlussArt5 { c with freiwilligeUntersuchungen := false } := rfl

/-- Die Untersuchung selbst schadet nicht. Erlangt der Anbieter dabei Kenntnis, gilt weiter
    Art. 6 Abs. 1: Er muss zügig handeln (siehe `art6_untaetig`). -/
theorem art7_hosting (h : Hosting) (a : Anspruch) :
    haftungsausschlussArt6 { h with freiwilligeUntersuchungen := true } a =
      haftungsausschlussArt6 { h with freiwilligeUntersuchungen := false } a := rfl

/-! ## Art. 8: keine allgemeine Überwachungspflicht -/

/-- Art einer auferlegten Überwachungspflicht. -/
inductive Ueberwachungspflicht where
  /-- Allgemeine Überwachung aller übermittelten oder gespeicherten Informationen. -/
  | allgemein
  /-- Pflicht in einem spezifischen Fall (etwa Anordnung nach Art. 9 oder nationalem Recht). -/
  | spezifisch
deriving DecidableEq, Repr

/-- Art. 8: Eine allgemeine Überwachungspflicht ist ausgeschlossen; ob eine spezifische Pflicht
    zulässig ist, entscheidet Art. 8 nicht. -/
def art8Zulaessig : Ueberwachungspflicht → Ergebnis
  | .allgemein => .nein
  | .spezifisch => .offen

theorem art8_allgemein : art8Zulaessig .allgemein = .nein := rfl
theorem art8_spezifisch_offen : art8Zulaessig .spezifisch = .offen := rfl
theorem art8_nie_ja (u : Ueberwachungspflicht) : art8Zulaessig u ≠ .ja := by cases u <;> decide

/-! ## Art. 16 Abs. 3: Kenntnis durch Meldung -/

/-- Eine Meldung nach Art. 16 Abs. 2. -/
structure Meldung where
  /-- Buchst. a: begründete Erläuterung. -/
  begruendung : Bool
  /-- Buchst. b: genauer elektronischer Speicherort. -/
  speicherort : Bool
  /-- Buchst. c: Name und E-Mail-Adresse der meldenden Person. -/
  nameUndEmail : Bool
  /-- Buchst. c, Ausnahme: Straftat nach Art. 3 bis 7 der Richtlinie 2011/93/EU. -/
  kindesmissbrauch : Bool := false
  /-- Buchst. d: Erklärung des guten Glaubens. -/
  gutglaubenserklaerung : Bool
  /-- Wertung: Ein sorgfältiger Anbieter kann die Rechtswidrigkeit ohne eingehende rechtliche
      Prüfung feststellen. -/
  ohneEingehendePruefungErkennbar : Ergebnis
deriving Repr

/-- Enthält die Meldung alle Elemente nach Art. 16 Abs. 2? -/
def Meldung.vollstaendig (m : Meldung) : Bool :=
  m.begruendung && m.speicherort && (m.nameUndEmail || m.kindesmissbrauch) &&
    m.gutglaubenserklaerung

/-- Art. 16 Abs. 3: Begründet die Meldung Kenntnis im Sinne von Art. 6? `ja`, wenn sie vollständig
    ist und die Rechtswidrigkeit ohne eingehende Prüfung erkennen lässt. Sonst `offen`: Kenntnis
    kann auch auf anderem Weg entstehen. -/
def kenntnisDurchMeldung (m : Meldung) : Ergebnis :=
  if m.vollstaendig && m.ohneEingehendePruefungErkennbar == .ja then .ja else .offen

/-- Hostinglage nach Eingang einer Meldung. -/
def nachMeldung (h : Hosting) (m : Meldung) : Hosting :=
  { h with tatsaechlicheKenntnis := h.tatsaechlicheKenntnis || kenntnisDurchMeldung m == .ja }

def klareMeldung : Meldung := ⟨true, true, true, false, true, .ja⟩

theorem klare_meldung_kenntnis : kenntnisDurchMeldung klareMeldung = .ja := rfl

/-- Anonyme Meldung: ohne Namen nicht vollständig, außer bei Kindesmissbrauch. -/
theorem anonyme_meldung_offen :
    kenntnisDurchMeldung { klareMeldung with nameUndEmail := false } = .offen := rfl
theorem anonyme_meldung_kindesmissbrauch :
    kenntnisDurchMeldung { klareMeldung with nameUndEmail := false, kindesmissbrauch := true } =
      .ja := rfl
/-- Komplexe Rechtsfrage (etwa Schmähkritik oder Urheberrechtsschranke): offen. -/
theorem schwierige_meldung_offen :
    kenntnisDurchMeldung { klareMeldung with ohneEingehendePruefungErkennbar := .offen } = .offen :=
  rfl

/-- Zusammenspiel Art. 16 Abs. 3 und Art. 6: Wer nach einer klaren Meldung nicht zügig handelt,
    verliert das Hostingprivileg. -/
theorem meldung_ignoriert (a : Anspruch) :
    haftungsausschlussArt6 (nachMeldung ahnungslos klareMeldung) a = .nein := rfl

theorem meldung_befolgt :
    haftungsausschlussArt6 (nachMeldung { ahnungslos with zuegigGehandelt := true } klareMeldung)
      strafrechtlich = .ja := rfl

end EuLawLean.DSA
