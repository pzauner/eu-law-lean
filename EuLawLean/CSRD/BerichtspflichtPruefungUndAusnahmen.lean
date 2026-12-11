import EuLawLean.CSRD.GeltungSchwellenUndOmnibusStaffelung

/-!
# CSRD: Doppelte Wesentlichkeit, ESRS-Architektur, ESEF-Auszeichnung, Auslassungs- und Konzernbefreiungsrechte, Bestätigungsprüfung und Sanktionen (Art. 19a, 29a–29f, 30, 33, 33a, 34, 48i, 51 RL 2013/34/EU; Art. 26a, 45 RL 2006/43/EG)

Rechtsakte und Fassungen:
* **Bilanzrichtlinie (kons. 18. 3. 2026):** `02013L0034-20260318`.
* **CSRD (Erstfassung 2022 & kons. 18. 3. 2026):** `32022L2464`, `02022L2464-20260318`.
* **Omnibus-I-Richtlinie:** `32026L0470` (Art. 1 zur Abschlussprüfer-RL 2006/43/EG; Art. 2 zur
  RL 2013/34/EU).

Wesentliche Omnibus-I-Umbauten im materiellen Berichts- und Prüfungsrecht:
* **ESRS & freiwillige Standards (`Art. 29b`, Streichung `Art. 29c`, neuer `Art. 29ca`):**
  Streichung der Befugnis zu sektorspezifischen ESRS (`Art. 29b Abs. 1 UAbs. 3`), Streichung der
  börsennotierten KMU-Standards (`Art. 29c`), Einführung delegierter **freiwilliger Standards**
  (`Art. 29ca`, bis `19. 7. 2026` auf Basis der Empfehlung (EU) 2025/1710 / VSME, 4-Jahres-Review).
* **ESEF-Auszeichnung und Organhaftung (`Art. 29d`, `Art. 33 Abs. 1 UAbs. 2`):**
  Aussetzung der Auszeichnungspflicht (`Tagging`) bis zum Erlass einschlägiger Vorschriften in
  DelVO (EU) 2019/815 sowie neues mitgliedstaatliches Opt-out von der gemeinsamen Organverantwortung
  für die Einhaltung von Art. 29d.
* **Konzernbefreiung auch für kapitalmarktorientierte PIE-Töchter (`Art. 19a Abs. 10`, `Art. 29a Abs. 9`):**
  Vollständige Kehrtwende gegenüber CSRD 2022: Auch große börsennotierte Unternehmen von öffentlichem
  Interesse (Art. 2 Nr. 1 Buchst. a) können ab Omnibus I durch Einbeziehung in den Konzernbericht
  eines EU- oder gleichwertigen Drittlands-Mutterunternehmens befreit werden.
* **Erweiterung und Unmittelbarkeit der Auslassungsrechte (`Art. 19a Abs. 3`, `Art. 29a Abs. 3`):**
  Übergang von einer mitgliedstaatlichen Öffnungsklausel für laufende Verhandlungen zu einem
  unmittelbaren Unternehmenswahlrecht über vier Tatbestände (a: erheblicher Geschäftslagenachteil;
  b: Geschäftsgeheimnisse i. S. d. RL (EU) 2016/943; c: Verschlusssachen nach VO (EU) 2023/2418;
  d: sonstige gesetzliche Geheimhaltungs-, Privatsphäre- und Sicherheitsgründe), wobei der Vorbehalt
  des „ausgewogenen Verständnisses“ nur für Buchstabe a gilt!
* **M&A- und Entkonsolidierungs-Wahlrecht (`Art. 29a Abs. 4a`):**
  Aufschub für im Geschäftsjahr erworbene/verschmolzene Unternehmen und Auslassung ausgeschiedener
  Tochterunternehmen (vorbehaltlich der Angabe bedeutender Nachhaltigkeitsereignisse).
* **Dauerhafte begrenzte Prüfungssicherheit (`Art. 34 Abs. 1 UAbs. 2 Buchst. aa`, `Art. 26a Abs. 3 RL 2006/43/EG`):**
  Streichung des Übergangs zur hinreichenden Prüfungssicherheit (`1. 10. 2028`), Verschiebung der
  EU-Prüfungsstandards für begrenzte Prüfungssicherheit vom `1. 10. 2026` auf den `1. 7. 2027`,
  neue Prüfungsbindung an die Wertschöpfungsketten-Obergrenze (`Art. 34 Abs. 2a`) und vereinfachte
  Drittlandsprüfer-Übergangsregistrierung (`Art. 45 Abs. 5b RL 2006/43/EG` für `2025–2030`).
* **Veralteter Verweis (`Art. 19a Abs. 8`):** Trotz Streichung von Art. 19a Abs. 6 durch Omnibus I
  verweist Art. 19a Abs. 8 in DE, EN und FR weiterhin auf „Absatz 6 des vorliegenden Artikels“.

Nicht modelliert:
* Einzelne Datenpunkte der delegierten ESRS-Verordnung (VO (EU) 2023/2772) und der künftigen
  vereinfachten ESRS bzw. VSME-Standards (Art. 29ca).
* Konkrete nationale Bußgeld- und Strafrahmen im Rahmen von Art. 51 RL 2013/34/EU (bleiben bei
  `none` ehrlich `.offen`).
-/

namespace EuLawLean.CSRD

open EuLawLean

/-! ## Wörtliche Zitate (`02013L0034-20260318`, `32022L2464`, `32026L0470`) -/

def zitat_art19a_2_uebergangsplan : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 2"
  "zu der Art und Weise, einschließlich Durchführungsmaßnahmen und zugehörigen Finanz- und \
  Investitionsplänen, wie das Unternehmen beabsichtigt sicherzustellen, dass sein Geschäftsmodell \
  und seine Strategie mit dem Übergang zu einer nachhaltigen Wirtschaft und der Begrenzung der \
  Erderwärmung auf 1,5 °C im Einklang mit dem am 12. Dezember 2015 angenommenen Übereinkommen von \
  Paris im Rahmen des Rahmenübereinkommens der Vereinten Nationen über Klimaänderungen"

def zitat_art19a_3_auslassung_alt : Zitat :=
  zitat "32022L2464" "Art. 1 Nr. 4"
  "Die Mitgliedstaaten können gestatten, dass Informationen über künftige Entwicklungen oder \
  Belange, über die Verhandlungen geführt werden, in Ausnahmefällen weggelassen werden, wenn eine \
  solche Angabe nach der ordnungsgemäß begründeten Einschätzung der Mitglieder der Verwaltungs-, \
  Leitungs- und Aufsichtsorgane, die im Rahmen der ihnen durch einzelstaatliche Rechtsvorschriften \
  übertragenen Zuständigkeiten handeln und gemeinsam für diese Einschätzung zuständig sind, der \
  Geschäftslage des Unternehmens ernsthaft schaden würde"

def zitat_art19a_3_auslassung_omnibusI : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 3"
  "Den Unternehmen steht es frei, bei der Berichterstattung über die in den Absätzen 1 und 2 \
  genannten Informationen folgende Informationen auszulassen: a) in Ausnahmefällen Informationen, \
  deren Offenlegung der Geschäftslage des Unternehmens ernsthaft schaden würde, sofern die \
  folgenden Voraussetzungen erfüllt sind:"

def zitat_art19a_3_geschaeftsgeheimnis : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 3"
  "Informationen wie geistiges Kapital, geistiges Eigentum, Know-how, technische Informationen oder \
  Innovationsergebnisse, die als Geschäftsgeheimnis im Sinne des Artikels 2 Nummer 1 der Richtlinie \
  (EU) 2016/943 des Europäischen Parlaments und des Rates"

def zitat_art19a_8_toter_verweis : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 8"
  "Bei Unternehmen, die die Anforderungen der Absätze 1 bis 4 des vorliegenden Artikels erfüllen, \
  und Unternehmen, die von der Ausnahmeregelung nach Absatz 6 des vorliegenden Artikels Gebrauch \
  machen, wird davon ausgegangen, dass sie die Anforderung von Artikel 19 Absatz 1 Unterabsatz 3 \
  erfüllen."

def zitat_art19a_10_alt : Zitat :=
  zitat "32022L2464" "Art. 1 Nr. 4"
  "(10) Die Befreiung nach Absatz 9 gilt auch für Unternehmen von öffentlichem Interesse, die den \
  Anforderungen dieses Artikels unterliegen, mit Ausnahme großer Unternehmen, bei denen es sich um \
  Unternehmen von öffentlichem Interesse im Sinne von Artikel 2 Nummer 1 Buchstabe a dieser \
  Richtlinie handelt."

def zitat_art19a_10_omnibusI : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 10"
  "Die Befreiung nach Absatz 9 gilt auch für Unternehmen von öffentlichem Interesse, die den \
  Anforderungen dieses Artikels unterliegen."

def zitat_art29a_4a_ma : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 29a Abs. 4a"
  "Ein Mutterunternehmen, das die in den Unterabsätzen 1 oder 2 genannten Optionen ausübt, gibt jedes \
  bedeutende Ereignis an, das sich während des Geschäftsjahres auf das Tochterunternehmen ausgewirkt \
  hat und das sich auf die Auswirkungen, Risiken oder Chancen der Gruppe im Zusammenhang mit \
  Nachhaltigkeitsaspekten auswirkt."

def zitat_art29b_4_wertschoepfungskette : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 29b Abs. 4"
  "In den Standards für die Nachhaltigkeitsberichterstattung werden keine Angaben festgelegt, die \
  Unternehmen verpflichten würden, von Unternehmen in ihrer Wertschöpfungskette, bei denen am \
  Bilanzstichtag die Grenze von durchschnittlich 1 000 Beschäftigten während des Geschäftsjahres \
  nicht überschritten wird, Informationen einzuholen, die über die Informationen hinausgehen, die in \
  den in Artikel 29ca genannten freiwillig anwendbaren Standards festgelegt sind."

def zitat_art29ca_1_freiwillige_standards : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 29ca Abs. 1"
  "Um die freiwillige Nachhaltigkeitsberichterstattung durch Unternehmen, bei denen am Bilanzstichtag \
  die Grenze von durchschnittlich 1 000 Beschäftigten während des vorangegangenen Geschäftsjahres \
  nicht überschritten wird, zu erleichtern und die Informationen zu begrenzen, die für die Zwecke \
  dieser Richtlinie von Unternehmen in der Wertschöpfungskette verlangt werden können, wird der \
  Kommission die Befugnis übertragen, bis zum 19. Juli 2026 mittels delegierter Rechtsakte gemäß \
  Artikel 49, freiwillig anwendbare Standards für die Nachhaltigkeitsberichterstattung festzulegen."

def zitat_art29d_1_aussetzung_tagging : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 29d Abs. 1"
  "Bis solche Vorschriften über die Auszeichnung im Wege der genannten delegierten Verordnung \
  erlassen wurden, sind Unternehmen nicht verpflichtet, ihre Nachhaltigkeitsberichterstattung \
  auszuzeichnen."

def zitat_art30_1_zwoelfmonatsfrist : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 30 Abs. 1 UAbs. 1"
  "Die Mitgliedstaaten sorgen dafür, dass Unternehmen innerhalb einer angemessenen Frist, die zwölf \
  Monate nach dem Bilanzstichtag nicht überschreiten darf, den ordnungsgemäß gebilligten \
  Jahresabschluss und den Lagebericht gegebenenfalls in dem in Artikel 29d dieser Richtlinie \
  genannten elektronischen Berichtsformat zusammen mit den Urteilen und der Erklärung des \
  Abschlussprüfers oder der Prüfungsgesellschaft gemäß Artikel 34 dieser Richtlinie"

def zitat_art30_1_offenlegung : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 30 Abs. 1"
  "Die Befreiung nach Unterabsatz 4 findet keine Anwendung auf Unternehmen, die den Anforderungen an \
  die Nachhaltigkeitsberichterstattung nach den Artikeln 19a und 29a unterliegen."

def zitat_art33_1_uabs2_organhaftung : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 33 Abs. 1"
  "Abweichend von Unterabsatz 1 dieses Absatzes können die Mitgliedstaaten vorsehen, dass die \
  Mitglieder der Verwaltungs-, Leitungs- und Aufsichtsorgane eines Unternehmens im Rahmen der ihnen \
  durch einzelstaatliche Rechtsvorschriften übertragenen Zuständigkeiten nicht die gemeinsame \
  Verantwortung dafür tragen, sicherzustellen, dass der Lagebericht bzw. der konsolidierte \
  Lagebericht gemäß Artikel 29d erstellt wird."

def zitat_art34_1_aa_begrenzte_pruefung : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 34 Abs. 1"
  "gegebenenfalls ein Urteil auf der Grundlage eines Auftrags zur Erlangung begrenzter \
  Prüfungssicherheit darüber abzugeben, ob die Nachhaltigkeitsberichterstattung mit den \
  Anforderungen dieser Richtlinie übereinstimmt"

def zitat_art34_2a_pruefer_schutz : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 34 Abs. 2a"
  "Die Mitgliedstaaten stellen sicher, dass das in Absatz 1 Unterabsatz 2 Buchstabe aa genannte \
  Urteil unter uneingeschränkter Einhaltung des Rechts von Unternehmen in der Wertschöpfungskette, \
  bei denen am Bilanzstichtag die Grenze von durchschnittlich 1 000 Beschäftigten während des \
  vorangegangenen Geschäftsjahres nicht überschritten wird, die Bereitstellung von Informationen an \
  das berichtspflichtige Unternehmen über die Informationen hinaus, die in den in Artikel 29ca \
  genannten freiwillig anwendbaren Standards festgelegt sind, zu verweigern, erstellt wird."

def zitat_art34_5_iasp_passport : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 34 Abs. 5"
  "Ab dem 6. Januar 2027 gestattet ein Mitgliedstaat, der von der Möglichkeit nach Absatz 4 Gebrauch \
  gemacht hat (im Folgenden „Aufnahmemitgliedstaat“), es unabhängigen Erbringern von \
  Bestätigungsleistungen, die in einem anderen Mitgliedstaat (im Folgenden „Herkunftsmitgliedstaat“) \
  niedergelassen sind, die Bestätigung der Nachhaltigkeitsberichterstattung vorzunehmen."

def zitat_art26a_3_omnibusI : Zitat :=
  zitat "32026L0470" "Art. 1 Nr. 3"
  "Die Kommission erlässt gemäß Artikel 48a spätestens am 1. Juli 2027 delegierte Rechtsakte, um \
  diese Richtlinie durch Standards für die Bestätigung zu ergänzen"

def zitat_art26a_3_alt_hinreichend : Zitat :=
  zitat "32022L2464" "RL (EU) 2022/2464 Art. 3 Nr. 15 (Art. 26a Abs. 3 RL 2006/43/EG)"
  "Die Kommission nimmt spätestens am 1. Oktober 2028 delegierte Rechtsakte gemäß Artikel 48a zur \
  Ergänzung dieser Richtlinie an, um nach einer Bewertung, mit der festgestellt werden soll, ob \
  hinreichende Prüfungssicherheit für die Prüfer und für die Unternehmen machbar ist, diese \
  Richtlinie so zu ändern, dass sie Standards für die Erlangung hinreichender Prüfungssicherheit \
  enthält."

def zitat_art40b_erstfassung : Zitat :=
  zitat "32022L2464" "Art. 40b a. F. (eingefügt durch Art. 1 Nr. 14)"
  "Die Kommission erlässt bis spätestens 30. Juni 2024 einen delegierten Rechtsakt gemäß Artikel 49 \
  zur Ergänzung dieser Richtlinie, um Standards für die Nachhaltigkeitsberichterstattung für \
  Drittlandsunternehmen festzulegen, durch die präzisiert wird, welche Angaben die in Artikel 40a \
  genannten Nachhaltigkeitsberichte enthalten müssen."

def zitat_art48i_1_uebergang : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 48i Abs. 1"
  "Bis zum 6. Januar 2030 gestatten die Mitgliedstaaten es einem Unions-Tochterunternehmen, das \
  Artikel 19a oder 29a unterliegt und dessen Mutterunternehmen nicht den Rechtsvorschriften eines \
  Mitgliedstaats unterliegt, eine konsolidierte Nachhaltigkeitsberichterstattung gemäß den \
  Anforderungen des Artikels 29a zu erstellen, der alle Unions-Tochterunternehmen dieses \
  Mutterunternehmens einschließt, die Artikel 19a oder 29a unterliegen."

def zitat_art48i_2_umsatzrang : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 48i Abs. 2"
  "Bei dem in Absatz 1 genannten Unions-Tochterunternehmen muss es sich um eines der \
  Unions-Tochterunternehmen der Gruppe handeln, die – gegebenenfalls auf konsolidierter Basis – \
  in mindestens einem der fünf vorangegangenen Geschäftsjahre in der Union die größten \
  Umsatzerlöse erzielt hat."

def zitat_art45_5b_drittlandpruefer : Zitat :=
  zitat "32026L0470" "Art. 1 Nr. 4 (Art. 45 Abs. 5b RL 2006/43/EG)"
  "Die Mitgliedstaaten wenden die Absätze 1 bis 5a nicht auf Prüfungsvermerke zur jährlichen oder \
  konsolidierten Nachhaltigkeitsberichterstattung an, die für Geschäftsjahre ausgestellt werden, die \
  zwischen dem 1. Januar 2025 und dem 31. Dezember 2030 beginnen, wenn der betreffende Prüfer oder \
  das betreffende Prüfungsunternehmen aus einem Drittland den zuständigen Behörden des Mitgliedstaats \
  Folgendes vorlegt:"

def zitat_art51_sanktionen : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 51"
  "Die Mitgliedstaaten legen Sanktionen für Verstöße gegen die aufgrund dieser Richtlinie erlassenen \
  einzelstaatlichen Vorschriften fest und treffen alle erforderlichen Maßnahmen, um sicherzustellen, \
  dass die Sanktionen durchgesetzt werden. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein."

/-! ## Doppelte Wesentlichkeit, Zeithorizonte und Wertschöpfungsketten-Übergang (Art. 19a Abs. 1–3) -/

/-- Zeithorizont-Kategorien nach Art. 19a Abs. 2 UAbs. 2 / Art. 29a Abs. 2 UAbs. 2. -/
inductive ZeithorizontCSRD where
  | kurzfristig
  | mittelfristig
  | langfristig
deriving DecidableEq, Repr

/-- Bewertung der **doppelten Wesentlichkeit** nach Art. 19a Abs. 1 / Art. 29a Abs. 1:
    Ein Nachhaltigkeitsaspekt ist berichtspflichtig, sobald *entweder* die
    Auswirkungswesentlichkeit (Inside-out: Auswirkungen des Unternehmens auf Nachhaltigkeitsaspekte)
    *oder* die finanzielle Wesentlichkeit (Outside-in: Auswirkungen auf Geschäftsverlauf,
    Geschäftsergebnis und Lage) bejaht wird. -/
structure DoppelteWesentlichkeit where
  auswirkungsWesentlichkeit : Option Bool := none
  finanzielleWesentlichkeit : Option Bool := none
deriving DecidableEq, Repr

def doppelteWesentlichkeitVerfeinert (a b : DoppelteWesentlichkeit) : Prop :=
  optionVerfeinert a.auswirkungsWesentlichkeit b.auswirkungsWesentlichkeit ∧
  optionVerfeinert a.finanzielleWesentlichkeit b.finanzielleWesentlichkeit

/-- Art. 19a Abs. 1 / Art. 29a Abs. 1: Ist ein Nachhaltigkeitsaspekt nach dem Grundsatz der
    doppelten Wesentlichkeit offenlegungspflichtig? -/
def istDoppeltWesentlich (dw : DoppelteWesentlichkeit) : Ergebnis :=
  ergebnisOder
    (optionBoolZuErgebnis dw.auswirkungsWesentlichkeit)
    (optionBoolZuErgebnis dw.finanzielleWesentlichkeit)

theorem istDoppeltWesentlich_monoton {a b : DoppelteWesentlichkeit}
    (h : doppelteWesentlichkeitVerfeinert a b) :
    verfeinert (istDoppeltWesentlich a) (istDoppeltWesentlich b) :=
  ergebnisOder_monoton (optionBoolZuErgebnis_monoton h.1) (optionBoolZuErgebnis_monoton h.2)

/-- Art. 19a Abs. 3 UAbs. 6 / Art. 29a Abs. 3 UAbs. 6 (`SR-10`): Dreijährige Übergangsregelung für
    unvollständige Wertschöpfungskettendaten:
    * `anwendungsjahr = 0`: noch kein Anwendungsjahr (`.vorPflichtbeginn`).
    * `anwendungsjahr ∈ {1, 2, 3}`: dreijährige Übergangsphase (`.uebergangsphaseErlaeuterungUndPlan`).
    * `anwendungsjahr ≥ 4`: Regelphase mit Direktdaten oder Schätzungen (`.regelphaseDirektdatenOderSchaetzungen`). -/
inductive WertschoepfungskettenRegime where
  | vorPflichtbeginn
  | uebergangsphaseErlaeuterungUndPlan
  | regelphaseDirektdatenOderSchaetzungen
deriving DecidableEq, Repr

def wertschoepfungskettenRegimeNachAnwendungsjahr (anwendungsjahr : Nat) : WertschoepfungskettenRegime :=
  if anwendungsjahr == 0 then .vorPflichtbeginn
  else if anwendungsjahr ≤ 3 then .uebergangsphaseErlaeuterungUndPlan
  else .regelphaseDirektdatenOderSchaetzungen

/-- Art. 19a Abs. 3 UAbs. 6 / Art. 29a Abs. 3 UAbs. 6 (`SR-10`): Besteht die dreijährige
    Erläuterungs- und Planungspflicht?
    Sie greift ausschließlich in den **Anwendungsjahren `1` bis `3`** **und** nur dann, wenn
    **nicht alle erforderlichen Informationen** über die Wertschöpfungskette verfügbar sind
    (`alleInfosVerfuegbar = some false`; bei `some true` → `.nein`, bei `none` → `.offen`). -/
def erlaeuterungspflichtUebergangArt19aAbs3Uabs6 (anwendungsjahr : Nat)
    (alleInfosVerfuegbar : Option Bool := none) : Ergebnis :=
  if anwendungsjahr == 0 || anwendungsjahr > 3 then .nein
  else optionBoolNichtZuErgebnis alleInfosVerfuegbar

theorem erlaeuterungspflichtUebergangArt19aAbs3Uabs6_monoton (anwendungsjahr : Nat)
    {a b : Option Bool} (h : optionVerfeinert a b) :
    verfeinert (erlaeuterungspflichtUebergangArt19aAbs3Uabs6 anwendungsjahr a)
      (erlaeuterungspflichtUebergangArt19aAbs3Uabs6 anwendungsjahr b) := by
  unfold erlaeuterungspflichtUebergangArt19aAbs3Uabs6
  split
  · exact verfeinert_refl .nein
  · exact optionBoolNichtZuErgebnis_monoton h

/-- Art. 29a Abs. 4a (Omnibus I): M&A- und Entkonsolidierungs-Wahlrecht im Konzernlagebericht.
    * `erworbenOderVerschmolzenImJahr`: Darf für dieses Geschäftsjahr weggelassen werden,
      sofern jedes bedeutende Nachhaltigkeitsereignis angegeben wird.
    * `ausgeschiedenImJahr`: Darf weggelassen werden, sofern jedes bedeutende Ereignis angegeben wird. -/
structure MaWahlrechtArt29aAbs4a where
  erworbenOderVerschmolzenImJahr : Option Bool := none
  ausgeschiedenImJahr : Option Bool := none
  bedeutendeEreignisseAngegeben : Option Bool := none
deriving DecidableEq, Repr

def maWahlrechtZulaessigArt29aAbs4a (f : FassungCSRD) (m : MaWahlrechtArt29aAbs4a) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 => .nein
  | .omnibusI2026 =>
    ergebnisUnd
      (ergebnisOder
        (optionBoolZuErgebnis m.erworbenOderVerschmolzenImJahr)
        (optionBoolZuErgebnis m.ausgeschiedenImJahr))
      (optionBoolZuErgebnis m.bedeutendeEreignisseAngegeben)

/-! ## ESRS-Architektur (`Art. 29b`, `Art. 29c`, `Art. 29ca`, `Art. 40b`) -/

/-- Standardkategorien der EU-Nachhaltigkeitsberichterstattung. -/
inductive EsrsStandardKategorie where
  /-- Sektorübergreifende verbindliche ESRS (Art. 29b Abs. 1 UAbs. 2; 3-Jahres-Überprüfung). -/
  | allgemeineEsrsArt29b
  /-- Sektorspezifische verbindliche ESRS (Art. 29b Abs. 1 UAbs. 3 a. F. — durch Omnibus I gestrichen!). -/
  | sektorspezifischeEsrsArt29bAlt
  /-- Verbindliche vereinfachte KMU-Standards für börsennotierte KMU (Art. 29c a. F. — durch Omnibus I gestrichen!). -/
  | boersenKmuStandardsArt29cAlt
  /-- Freiwillig anwendbare Standards für Unternehmen `≤ 1 000` Beschäftigte (Art. 29ca n. F., VSME-basiert; 4-Jahres-Überprüfung). -/
  | freiwilligeStandardsArt29ca
  /-- Drittlands-Nachhaltigkeitsberichtsstandards (Art. 40b; Frist `30. 6. 2026`). -/
  | drittlandStandardsArt40b
deriving DecidableEq, Repr

/-- Besteht für die jeweilige ESRS-Standardkategorie in der Rechtsfassung `f` eine
    Kommissions-Ermächtigung zum Erlass delegierter Rechtsakte? -/
def esrsErmaechtigungBesteht (f : FassungCSRD) (k : EsrsStandardKategorie) : Bool :=
  match f, k with
  | _, .allgemeineEsrsArt29b => true
  | .omnibusI2026, .sektorspezifischeEsrsArt29bAlt => false
  | _, .sektorspezifischeEsrsArt29bAlt => true
  | .omnibusI2026, .boersenKmuStandardsArt29cAlt => false
  | _, .boersenKmuStandardsArt29cAlt => true
  | .omnibusI2026, .freiwilligeStandardsArt29ca => true
  | _, .freiwilligeStandardsArt29ca => false
  | _, .drittlandStandardsArt40b => true

/-- Überprüfungszyklus in Jahren (`Art. 29b Abs. 1`: 3 Jahre; `Art. 29ca Abs. 3`: 4 Jahre). -/
def esrsUeberpruefungsZyklusJahre : EsrsStandardKategorie → Option Nat
  | .allgemeineEsrsArt29b => some 3
  | .freiwilligeStandardsArt29ca => some 4
  | _ => none

/-- Mindesteintrittssperrfrist in Monaten zwischen Erlass und Inkrafttreten eines
    ESRS-delegierten Rechtsakts (`Art. 29b Abs. 1`: frühestens 4 Monate). -/
def esrsMindestVorlaufMonate : Nat := 4

/-- Stichtage der Standardsetzung (`Art. 29b`, `Art. 29ca`, `Art. 40b`).
    Hinweis zu Art. 40b: Die CSRD-Erstfassung (`32022L2464`) nannte den `30. 6. 2024`; die
    Richtlinie (EU) 2024/1306 verschob diese Frist um zwei Jahre auf den `30. 6. 2026`. -/
def stichtagEsrsErstpaket : DatumZahl := 20230630
def stichtagDrittlandEsrsAlt : DatumZahl := 20240630
def stichtagDrittlandEsrs : DatumZahl := 20260630
def stichtagFreiwilligeStandardsArt29ca : DatumZahl := 20260719
def stichtagEsrsUeberarbeitungOmnibusErwG18 : DatumZahl := 20260918

/-! ## Einheitliches elektronisches Berichtsformat (`Art. 29d`), Organhaftung (`Art. 33`) & ESAP (`Art. 33a`) -/

/-- Stichtag ESAP-Sammelstellenbenennung (`9. 1. 2028`, Art. 33a Abs. 4) und ESAP-Übermittlung
    (`10. 1. 2028`, Art. 33a Abs. 1). -/
def stichtagEsapSammelstelleRL2013_34 : DatumZahl := 20280109
def stichtagEsapUebermittlungRL2013_34 : DatumZahl := 20280110

/-- Auslegungslesart zur **XHTML-Pflicht aus Art. 29d RL 2013/34/EU** vor Erlass der digitalen
    Auszeichnungsvorschriften in DelVO (EU) 2019/815 (`SR-5`):
    * `kommissionsMitteilung2024Faq36Bis38`: Historischer Auslegungsstand der Kommissionsmitteilung
      `C/2024/6792` (FAQ 36–38) — bis zum Erlass der digitalen Taxonomie in DelVO (EU) 2019/815
      sind **aus Art. 29d** weder das Tagging noch das XHTML-Format geschuldet.
    * `wortlautOmnibusISatz2NurTaggingAusgesetzt`: Wortlaut des durch Omnibus I angefügten Satzes 2
      in Art. 29d Abs. 1–2 („nicht verpflichtet, ihre Nachhaltigkeitsberichterstattung
      **auszuzeichnen**“) — setzt ausdrücklich nur das Tagging aus, während der XHTML-Satz 1
      unverändert steht.
    (Unabhängig von beiden Lesarten bleibt eine eigenständige ESEF-Pflicht für Emittenten aus
    Art. 4 Abs. 7 Transparenz-RL 2004/109/EG gesondert zu prüfen!) -/
inductive LesartXhtmlArt29d where
  | kommissionsMitteilung2024Faq36Bis38
  | wortlautOmnibusISatz2NurTaggingAusgesetzt
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der ESEF-Format- und Auszeichnungspflicht nach Art. 29d RL 2013/34/EU,
    der eigenständigen Emittentenpflicht nach Art. 4 Abs. 7 Transparenz-RL 2004/109/EG sowie der
    Organverantwortung nach Art. 33 Abs. 1 UAbs. 2 RL 2013/34/EU. -/
structure EsefFormatFallArt29d where
  /-- Unterliegt das Unternehmen einer aktiven Berichtspflicht nach Art. 19a oder Art. 29a? -/
  berichtspflichtAktiv : Ergebnis := .offen
  /-- Wurden Vorschriften über die Auszeichnung (digitale Taxonomie) der
      Nachhaltigkeitsberichterstattung in DelVO (EU) 2019/815 bereits erlassen
      (relevant in **allen** Fassungen: faktische/FAQ-36–38-Voraussetzung in `erstfassung2022` /
      `stopTheClock2025` sowie ausdrückliche gesetzliche Aussetzung in Omnibus I Art. 29d Satz 2)? -/
  auszeichnungsVorschriftenInVO2019_815Erlassen : Option Bool := none
  /-- Eigenständige Emittenten-ESEF-Pflicht nach Art. 4 Abs. 7 Transparenz-RL 2004/109/EG
      i. V. m. Art. 3 DelVO (EU) 2019/815 (besteht für Emittenten am geregelten Markt
      unabhängig von Art. 29d RL 2013/34/EU!). -/
  istEmittentMitTransparenzRlArt4Abs7Pflicht : Option Bool := none
  /-- Nutzt der Mitgliedstaat das neue Opt-out nach Art. 33 Abs. 1 UAbs. 2 (Ausschluss der
      gemeinsamen Organverantwortung für Art. 29d)? -/
  msNutztOrganhaftungOptOutArt33Abs1Uabs2 : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `EsefFormatFallArt29d`. -/
def esefFormatFallVerfeinert (a b : EsefFormatFallArt29d) : Prop :=
  verfeinert a.berichtspflichtAktiv b.berichtspflichtAktiv ∧
  optionVerfeinert a.auszeichnungsVorschriftenInVO2019_815Erlassen
    b.auszeichnungsVorschriftenInVO2019_815Erlassen ∧
  optionVerfeinert a.istEmittentMitTransparenzRlArt4Abs7Pflicht
    b.istEmittentMitTransparenzRlArt4Abs7Pflicht ∧
  optionVerfeinert a.msNutztOrganhaftungOptOutArt33Abs1Uabs2
    b.msNutztOrganhaftungOptOutArt33Abs1Uabs2

/-- Art. 29d Abs. 1–2 (`SR-5`): Besteht die Pflicht zur Erstellung des Lageberichts im XHTML-Format
    **aus Art. 29d RL 2013/34/EU** unter expliziter Unterscheidung zwischen dem historischen
    Auslegungsstand (`C/2024/6792` FAQ 36–38: ohne Auszeichnungsvorschriften auch kein XHTML aus
    Art. 29d) und dem engen Omnibus-I-Wortlaut (Satz 2 setzt nur Tagging aus)? -/
def xhtmlFormatPflichtArt29d (lesart : LesartXhtmlArt29d) (fall : EsefFormatFallArt29d) : Ergebnis :=
  match lesart with
  | .kommissionsMitteilung2024Faq36Bis38 =>
    ergebnisUnd fall.berichtspflichtAktiv
      (optionBoolZuErgebnis fall.auszeichnungsVorschriftenInVO2019_815Erlassen)
  | .wortlautOmnibusISatz2NurTaggingAusgesetzt =>
    fall.berichtspflichtAktiv

/-- **Eigenständige Emittenten-ESEF-Pflicht (`SR-5`):** Pflicht zur Erstellung des
    Jahresfinanzberichts im XHTML-Format aus **Art. 4 Abs. 7 Transparenz-RL 2004/109/EG**
    (unabhängig davon, ob Art. 29d RL 2013/34/EU mangels digitaler Nachhaltigkeitstaxonomie greift). -/
def xhtmlFormatPflichtTransparenzRLArt4Abs7 (fall : EsefFormatFallArt29d) : Ergebnis :=
  optionBoolZuErgebnis fall.istEmittentMitTransparenzRlArt4Abs7Pflicht

/-- Art. 29d Abs. 1–2 (`SR-5`): Besteht die Pflicht zur **Auszeichnung (Tagging)** der
    Nachhaltigkeitsberichterstattung (einschl. Art. 8 Taxonomie-VO)?
    In **allen** Rechtsfassungen setzt die Auszeichnungspflicht den Erlass der einschlägigen
    digitalen Auszeichnungsvorschriften in DelVO (EU) 2019/815 voraus (in `erstfassung2022` /
    `stopTheClock2025` gemäß Kommissionsmitteilung `C/2024/6792` FAQ 36–38; in `omnibusI2026`
    ausdrücklich in Art. 29d Abs. 1–2 Satz 2 kodifiziert). -/
def auszeichnungsPflichtArt29d (_f : FassungCSRD) (fall : EsefFormatFallArt29d) : Ergebnis :=
  ergebnisUnd fall.berichtspflichtAktiv
    (optionBoolZuErgebnis fall.auszeichnungsVorschriftenInVO2019_815Erlassen)

/-- Art. 33 Abs. 1 UAbs. 1–2 (`SR-5`): Eigenständige Prüfung der **gemeinsamen Organverantwortung**
    für die Einhaltung von Art. 29d (mit nationalem Opt-out nach Art. 33 Abs. 1 UAbs. 2 ab Omnibus I). -/
def gemeinsameOrganVerantwortungFuerArt29d (f : FassungCSRD) (fall : EsefFormatFallArt29d) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 => fall.berichtspflichtAktiv
  | .omnibusI2026 =>
    ergebnisUnd fall.berichtspflichtAktiv
      (optionBoolNichtZuErgebnis fall.msNutztOrganhaftungOptOutArt33Abs1Uabs2)

theorem xhtmlFormatPflichtArt29d_monoton (lesart : LesartXhtmlArt29d)
    {a b : EsefFormatFallArt29d} (h : esefFormatFallVerfeinert a b) :
    verfeinert (xhtmlFormatPflichtArt29d lesart a) (xhtmlFormatPflichtArt29d lesart b) := by
  cases lesart
  · exact ergebnisUnd_monoton h.1 (optionBoolZuErgebnis_monoton h.2.1)
  · exact h.1

theorem auszeichnungsPflichtArt29d_monoton (f : FassungCSRD)
    {a b : EsefFormatFallArt29d} (h : esefFormatFallVerfeinert a b) :
    verfeinert (auszeichnungsPflichtArt29d f a) (auszeichnungsPflichtArt29d f b) :=
  ergebnisUnd_monoton h.1 (optionBoolZuErgebnis_monoton h.2.1)

theorem gemeinsameOrganVerantwortungFuerArt29d_monoton (f : FassungCSRD)
    {a b : EsefFormatFallArt29d} (h : esefFormatFallVerfeinert a b) :
    verfeinert (gemeinsameOrganVerantwortungFuerArt29d f a)
      (gemeinsameOrganVerantwortungFuerArt29d f b) := by
  cases f
  · exact h.1
  · exact h.1
  · exact ergebnisUnd_monoton h.1 (optionBoolNichtZuErgebnis_monoton h.2.2.2)

/-! ## Tochter- und Teilkonzernbefreiung (`Art. 19a Abs. 9–10`, `Art. 29a Abs. 8–9`, `Art. 48i`) -/

/-- Sitz des übergeordneten berichterstattenden Mutterunternehmens (Art. 19a Abs. 9 / Art. 29a Abs. 8). -/
inductive MutterSitzArt19aAbs9 where
  | euMitgliedstaat
  | drittland
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Tochter- bzw. Zwischenmutterbefreiung nach Art. 19a Abs. 9–10
    und Art. 29a Abs. 8–9 RL 2013/34/EU. -/
structure KonzernBefreiungFall where
  /-- Handelt es sich um ein großes kapitalmarktorientiertes PIE (Art. 2 Nr. 1 Buchst. a)?
      * Vor Omnibus I (`erstfassung2022` / `stopTheClock2025`): sperrt Befreiung (Art. 19a Abs. 10 a. F.)!
      * Nach Omnibus I (`omnibusI2026`): Befreiung gilt **auch** für diese PIEs (Art. 19a Abs. 10 n. F.)! -/
  istGrossesBoersennotiertesPieArt2Nr1a : Option Bool := none
  /-- Ist das Tochterunternehmen (samt eigener Töchter) im Konzernbericht des Mutterunternehmens
      einbezogen? -/
  inKonzernberichtEinbezogen : Option Bool := none
  mutterSitz : Option MutterSitzArt19aAbs9 := none
  /-- Bei EU-Mutter: Konzernlagebericht nach Art. 29 und Art. 29a erstellt?
      Bei Drittlands-Mutter: nach ESRS (Art. 29b) oder mittels Gleichwertigkeitsbeschluss
      (Art. 23 Abs. 4 UAbs. 3 RL 2004/109/EG) erstellt? -/
  konzernberichtNormkonformOderGleichwertig : Option Bool := none
  /-- Sind alle Pflichtangaben im Lagebericht des befreiten Tochterunternehmens enthalten
      (Name/Sitz Mutter, Weblinks auf Bericht & Bestätigungsurteil, Befreiungshinweis — oder
      Art.-37-Befreiung erfüllt)? -/
  lageberichtAngabenBuchstAErfuellt : Option Bool := none
  /-- Bei Drittlands-Mutter: Offenlegung des Konzernberichts + Bestätigungsurteils nach Art. 30
      (Buchst. b) und Art.-8-Taxonomie-Angaben für das EU-Tochterunternehmen (Buchst. c)? -/
  drittlandOffenlegungUndTaxonomieErfuellt : Option Bool := none
  /-- Verlangt der Mitgliedstaat der Tochter eine Übersetzung in eine akzeptierte Sprache (UAbs. 3)
      und ist diese Bedingung erfüllt (`some true` = erfüllt / nicht verlangt; `some false` = verletzt;
      `none` = unklar)? -/
  sprachAnforderungMitgliedstaatErfuellt : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `KonzernBefreiungFall`. -/
def konzernBefreiungFallVerfeinert (a b : KonzernBefreiungFall) : Prop :=
  optionVerfeinert a.istGrossesBoersennotiertesPieArt2Nr1a b.istGrossesBoersennotiertesPieArt2Nr1a ∧
  optionVerfeinert a.inKonzernberichtEinbezogen b.inKonzernberichtEinbezogen ∧
  optionVerfeinert a.mutterSitz b.mutterSitz ∧
  optionVerfeinert a.konzernberichtNormkonformOderGleichwertig b.konzernberichtNormkonformOderGleichwertig ∧
  optionVerfeinert a.lageberichtAngabenBuchstAErfuellt b.lageberichtAngabenBuchstAErfuellt ∧
  optionVerfeinert a.drittlandOffenlegungUndTaxonomieErfuellt b.drittlandOffenlegungUndTaxonomieErfuellt ∧
  optionVerfeinert a.sprachAnforderungMitgliedstaatErfuellt b.sprachAnforderungMitgliedstaatErfuellt

/-- Art. 19a Abs. 9–10 / Art. 29a Abs. 8–9 RL 2013/34/EU: Ist das Tochter- bzw.
    Zwischenmutterunternehmen von der eigenen Nachhaltigkeitsberichterstattung befreit? -/
def tochterBefreiungWirksam (f : FassungCSRD) (k : KonzernBefreiungFall) : Ergebnis :=
  let pieZulaessig :=
    match f with
    | .erstfassung2022 | .stopTheClock2025 =>
      optionBoolNichtZuErgebnis k.istGrossesBoersennotiertesPieArt2Nr1a
    | .omnibusI2026 => .ja
  let drittlandZusatzOk :=
    match k.mutterSitz with
    | none => .offen
    | some .euMitgliedstaat => .ja
    | some .drittland => optionBoolZuErgebnis k.drittlandOffenlegungUndTaxonomieErfuellt
  ergebnisUnd pieZulaessig
    (ergebnisUnd (optionBoolZuErgebnis k.inKonzernberichtEinbezogen)
      (ergebnisUnd (optionBoolZuErgebnis k.konzernberichtNormkonformOderGleichwertig)
        (ergebnisUnd (optionBoolZuErgebnis k.lageberichtAngabenBuchstAErfuellt)
          (ergebnisUnd drittlandZusatzOk
            (optionBoolZuErgebnis k.sprachAnforderungMitgliedstaatErfuellt)))))

theorem tochterBefreiungWirksam_monoton (f : FassungCSRD)
    {a b : KonzernBefreiungFall} (h : konzernBefreiungFallVerfeinert a b) :
    verfeinert (tochterBefreiungWirksam f a) (tochterBefreiungWirksam f b) := by
  rcases h with ⟨hpie, hein, hsitz, hnorm, hbuchA, hdl, hspr⟩
  unfold tochterBefreiungWirksam
  apply ergebnisUnd_monoton
  · cases f
    · exact optionBoolNichtZuErgebnis_monoton hpie
    · exact optionBoolNichtZuErgebnis_monoton hpie
    · exact verfeinert_refl .ja
  · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hein)
    apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hnorm)
    apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hbuchA)
    apply ergebnisUnd_monoton
    · rcases hsitz with hnone | heq
      · rw [hnone]; exact Or.inl rfl
      · rw [heq]
        cases b.mutterSitz with
        | none => exact Or.inl rfl
        | some s =>
          cases s
          · exact verfeinert_refl .ja
          · exact optionBoolZuErgebnis_monoton hdl
    · exact optionBoolZuErgebnis_monoton hspr

/-- Art. 48i RL 2013/34/EU (`SR-7`): Übergangsweise konsolidierte EU-Berichterstattung durch das
    umsatzstärkste EU-Tochterunternehmen einer Drittlandsgruppe (befristet bis `6. 1. 2030`). -/
def stichtagArt48iUebergangEnde : DatumZahl := 20300106

/-- Sachverhalt zur Prüfung der übergangsweisen EU-Konsolidierung nach Art. 48i Abs. 1–2 RL 2013/34/EU.
    Alle materiellen Tatbestandsmerkmale des Abs. 1 und Abs. 2 sind explizite `Option Bool := none`-
    Eingaben, sodass fehlende Voraussetzungen ehrlich `.offen` liefern. -/
structure UebergangsKonsolidierungFallArt48i where
  datum : DatumZahl
  /-- Unterliegt das berichtende Unions-Tochterunternehmen Art. 19a oder Art. 29a (Art. 48i Abs. 1)? -/
  tochterUnterliegtArt19aOder29a : Option Bool := none
  /-- Unterliegt das Mutterunternehmen nicht dem Recht eines Mitgliedstaats (Drittland, Art. 48i Abs. 1)? -/
  mutterInDrittland : Option Bool := none
  /-- Schließt der konsolidierte Bericht alle Unions-Tochterunternehmen dieses Mutterunternehmens
      ein, die Art. 19a oder Art. 29a unterliegen (Art. 48i Abs. 1)? -/
  berichtUmfasstAlleErfasstenEuToechter : Option Bool := none
  /-- Gehört das Unions-Tochterunternehmen zu den EU-Töchtern der Gruppe, die in mindestens einem
      der fünf vorangegangenen Geschäftsjahre in der Union die größten Umsatzerlöse erzielt haben
      (Art. 48i Abs. 2)? -/
  einesDerGroesstenEuToechterIn5Jahren : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `UebergangsKonsolidierungFallArt48i`. -/
def uebergangsKonsolidierungFallArt48iVerfeinert (a b : UebergangsKonsolidierungFallArt48i) : Prop :=
  a.datum = b.datum ∧
  optionVerfeinert a.tochterUnterliegtArt19aOder29a b.tochterUnterliegtArt19aOder29a ∧
  optionVerfeinert a.mutterInDrittland b.mutterInDrittland ∧
  optionVerfeinert a.berichtUmfasstAlleErfasstenEuToechter b.berichtUmfasstAlleErfasstenEuToechter ∧
  optionVerfeinert a.einesDerGroesstenEuToechterIn5Jahren b.einesDerGroesstenEuToechterIn5Jahren

/-- Art. 48i Abs. 1–2 RL 2013/34/EU (`SR-7`): Prüft Stichtag (`≤ 6. 1. 2030`), alle Voraussetzungen
    des Abs. 1 (erfasste EU-Tochter, Drittlandsmutter, Einbeziehung aller erfassten EU-Töchter)
    sowie den Fünf-Jahres-Umsatzrang des Abs. 2 streng dreiwertig monoton. -/
def art48iUebergangsKonsolidierungZulaessig (fall : UebergangsKonsolidierungFallArt48i) : Ergebnis :=
  if fall.datum > stichtagArt48iUebergangEnde then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis fall.tochterUnterliegtArt19aOder29a)
      (ergebnisUnd (optionBoolZuErgebnis fall.mutterInDrittland)
        (ergebnisUnd (optionBoolZuErgebnis fall.berichtUmfasstAlleErfasstenEuToechter)
          (optionBoolZuErgebnis fall.einesDerGroesstenEuToechterIn5Jahren)))

theorem art48iUebergangsKonsolidierungZulaessig_monoton
    {a b : UebergangsKonsolidierungFallArt48i}
    (h : uebergangsKonsolidierungFallArt48iVerfeinert a b) :
    verfeinert (art48iUebergangsKonsolidierungZulaessig a)
      (art48iUebergangsKonsolidierungZulaessig b) := by
  rcases h with ⟨hd, ht, hm, ha, hr⟩
  unfold art48iUebergangsKonsolidierungZulaessig
  rw [hd]
  split
  · exact verfeinert_refl .nein
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ht)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hm)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha)
          (optionBoolZuErgebnis_monoton hr)))

/-! ## Auslassungsrechte bei Geschäftslagenachteil, Geschäftsgeheimnissen, Verschlusssachen & Sicherheit (Art. 19a Abs. 3 / Art. 29a Abs. 3) -/

/-- Auslassungsgrund nach Art. 19a Abs. 3 UAbs. 8 / Art. 29a Abs. 3 UAbs. 8 RL 2013/34/EU (Omnibus I). -/
inductive AuslassungsgrundArt19aAbs3 where
  /-- Buchst. a: Ausnahmefall eines ernsthaften Schadens für die Geschäftslage (einziger Grund,
      der zusätzlich ein ausgewogenes Gesamtverständnis und die Unmöglichkeit einer schonenden
      Offenlegung, etwa aggregiert, verlangt!). -/
  | geschaeftslageSchadenBuchstA
  /-- Buchst. b: Geistiges Kapital, IP, Know-how, technische Informationen oder Innovationsergebnisse,
      die Geschäftsgeheimnisse i. S. d. Art. 2 Nr. 1 RL (EU) 2016/943 sind. -/
  | geschaeftsgeheimnisBuchstB
  /-- Buchst. c: Verschlusssachen i. S. d. Art. 2 Nr. 7 VO (EU) 2023/2418 (EDIRPA). -/
  | verschlusssacheBuchstC
  /-- Buchst. d: Sonstige durch EU- oder nationales Recht, Privatsphäre oder Sicherheit (z. B. Verteidigung)
      geschützte Informationen. -/
  | sonstigeGeheimhaltungOderSicherheitBuchstD
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung eines Auslassungsrechts nach Art. 19a Abs. 3 / Art. 29a Abs. 3
    im Vergleich Vor-Omnibus (`32022L2464`) vs. Omnibus I (`02013L0034-20260318`). -/
structure AuslassungsFallArt19aAbs3 where
  grund : AuslassungsgrundArt19aAbs3
  /-- Vor Omnibus I: Hat der Mitgliedstaat die Öffnungsklausel umgesetzt (ab Omnibus I entbehrlich!)? -/
  msGestattetAuslassungAlt : Option Bool := none
  /-- Vor Omnibus I: Betrifft die Angabe künftige Entwicklungen oder laufende Verhandlungen? -/
  betrifftLaufendeVerhandlungenAlt : Option Bool := none
  /-- Vor Omnibus I: Liegt eine ordnungsgemäß begründete gemeinsame Einschätzung der Organe vor? -/
  begruendeteOrganEinschaetzungAlt : Option Bool := none
  /-- Materieller Auslassungstatbestand des jeweiligen Buchstabens (a–d) erfüllt? -/
  tatbestandGrundErfuellt : Option Bool := none
  /-- Nur Buchst. a (und Vor-Omnibus): Wird ein den tatsächlichen Verhältnissen entsprechendes und
      ausgewogenes Verständnis *nicht* verhindert? -/
  ausgewogenesVerstaendnisGewahrt : Option Bool := none
  /-- Nur Buchst. a (Omnibus I): Unmöglichkeit einer unschädlichen (z. B. aggregierten) Offenlegung? -/
  unschadlicheOffenlegungUnmoeglich : Option Bool := none
  /-- Omnibus I (Buchst. a–d): Offenlegung, dass von der Befreiung Gebrauch gemacht wurde? -/
  gebrauchOffengelegt : Option Bool := none
  /-- Omnibus I (Buchst. a–d): Erneute Überprüfung zu jedem Berichtsstichtag? -/
  erneuteUeberpruefungJederStichtag : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `AuslassungsFallArt19aAbs3`. -/
def auslassungsFallVerfeinert (a b : AuslassungsFallArt19aAbs3) : Prop :=
  a.grund = b.grund ∧
  optionVerfeinert a.msGestattetAuslassungAlt b.msGestattetAuslassungAlt ∧
  optionVerfeinert a.betrifftLaufendeVerhandlungenAlt b.betrifftLaufendeVerhandlungenAlt ∧
  optionVerfeinert a.begruendeteOrganEinschaetzungAlt b.begruendeteOrganEinschaetzungAlt ∧
  optionVerfeinert a.tatbestandGrundErfuellt b.tatbestandGrundErfuellt ∧
  optionVerfeinert a.ausgewogenesVerstaendnisGewahrt b.ausgewogenesVerstaendnisGewahrt ∧
  optionVerfeinert a.unschadlicheOffenlegungUnmoeglich b.unschadlicheOffenlegungUnmoeglich ∧
  optionVerfeinert a.gebrauchOffengelegt b.gebrauchOffengelegt ∧
  optionVerfeinert a.erneuteUeberpruefungJederStichtag b.erneuteUeberpruefungJederStichtag

/-- Art. 19a Abs. 3 / Art. 29a Abs. 3: Ist die Auslassung der Information zulässig? -/
def auslassungZulaessigArt19aAbs3 (f : FassungCSRD) (a : AuslassungsFallArt19aAbs3) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 =>
    -- Vor Omnibus I: nur MS-Wahlrecht für laufende Verhandlungen / künftige Entwicklungen
    match a.grund with
    | .geschaeftslageSchadenBuchstA =>
      ergebnisUnd (optionBoolZuErgebnis a.msGestattetAuslassungAlt)
        (ergebnisUnd (optionBoolZuErgebnis a.betrifftLaufendeVerhandlungenAlt)
          (ergebnisUnd (optionBoolZuErgebnis a.begruendeteOrganEinschaetzungAlt)
            (ergebnisUnd (optionBoolZuErgebnis a.tatbestandGrundErfuellt)
              (optionBoolZuErgebnis a.ausgewogenesVerstaendnisGewahrt))))
    | _ => .nein
  | .omnibusI2026 =>
    -- Omnibus I: unmittelbares Unternehmenswahlrecht („Den Unternehmen steht es frei“)
    let prozedurOk :=
      ergebnisUnd (optionBoolZuErgebnis a.gebrauchOffengelegt)
        (optionBoolZuErgebnis a.erneuteUeberpruefungJederStichtag)
    match a.grund with
    | .geschaeftslageSchadenBuchstA =>
      ergebnisUnd (optionBoolZuErgebnis a.tatbestandGrundErfuellt)
        (ergebnisUnd (optionBoolZuErgebnis a.ausgewogenesVerstaendnisGewahrt)
          (ergebnisUnd (optionBoolZuErgebnis a.unschadlicheOffenlegungUnmoeglich) prozedurOk))
    | .geschaeftsgeheimnisBuchstB | .verschlusssacheBuchstC
    | .sonstigeGeheimhaltungOderSicherheitBuchstD =>
      ergebnisUnd (optionBoolZuErgebnis a.tatbestandGrundErfuellt) prozedurOk

theorem auslassungZulaessigArt19aAbs3_monoton (f : FassungCSRD)
    {a b : AuslassungsFallArt19aAbs3} (h : auslassungsFallVerfeinert a b) :
    verfeinert (auslassungZulaessigArt19aAbs3 f a) (auslassungZulaessigArt19aAbs3 f b) := by
  rcases h with ⟨hg, hms, hverh, horg, htat, hausg, hunm, hoff, hueb⟩
  unfold auslassungZulaessigArt19aAbs3
  rw [hg]
  cases f
  · cases b.grund
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hms)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hverh)
          (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton horg)
            (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton htat)
              (optionBoolZuErgebnis_monoton hausg))))
    all_goals exact verfeinert_refl .nein
  · cases b.grund
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hms)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hverh)
          (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton horg)
            (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton htat)
              (optionBoolZuErgebnis_monoton hausg))))
    all_goals exact verfeinert_refl .nein
  · have hproz := ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hoff) (optionBoolZuErgebnis_monoton hueb)
    cases b.grund
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton htat)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hausg)
          (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hunm) hproz))
    all_goals exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton htat) hproz

/-! ## Bestätigungsprüfung (`Art. 34 RL 2013/34/EU`, `Art. 26a` & `Art. 45 Abs. 5b RL 2006/43/EG`) und Sanktionen (`Art. 51`) -/

/-- Prüfungssicherheitsstufe nach Art. 34 Abs. 1 UAbs. 2 Buchst. aa RL 2013/34/EU &
    Art. 26a Abs. 3 RL 2006/43/EG. -/
inductive PruefungssicherheitStufe where
  | begrenztePruefungssicherheit
  | hinreichendePruefungssicherheit
deriving DecidableEq, Repr

/-- Stichtage der Prüfungsstandards und der grenzüberschreitenden IASP-Dienstleistungsfreiheit. -/
def stichtagPruefungsstandardsAltBegrenzt : DatumZahl := 20261001
def stichtagIaspGrenzueberschreitend : DatumZahl := 20270106
def stichtagPruefungsstandardsOmnibusIBegrenzt : DatumZahl := 20270701
def stichtagPruefungsstandardsAltHinreichend : DatumZahl := 20281001
def stichtagDrittlandPrueferUebergangBeginn : DatumZahl := 20250101
def stichtagDrittlandPrueferUebergangEnde : DatumZahl := 20301231

/-- Frist für die Annahme von EU-Standards für **begrenzte Prüfungssicherheit**
    (`Art. 26a Abs. 3 RL 2006/43/EG`: `1. 10. 2026` a. F. → `1. 7. 2027` unter Omnibus I). -/
def fristStandardsBegrenztePruefung : FassungCSRD → DatumZahl
  | .erstfassung2022 | .stopTheClock2025 => stichtagPruefungsstandardsAltBegrenzt
  | .omnibusI2026 => stichtagPruefungsstandardsOmnibusIBegrenzt

/-- Besteht noch eine unionsrechtliche Ermächtigung/Frist zum Übergang auf
    **hinreichende Prüfungssicherheit** (`Art. 26a Abs. 3 UAbs. 2 RL 2006/43/EG` — durch Omnibus I
    gestrichen)? -/
def uebergangHinreichendePruefungVorgesehen : FassungCSRD → Option DatumZahl
  | .erstfassung2022 | .stopTheClock2025 => some stichtagPruefungsstandardsAltHinreichend
  | .omnibusI2026 => none

/-- Kategorie des Bestätigungsprüfers nach Art. 34 Abs. 1, 3, 4 und 5 RL 2013/34/EU. -/
inductive PrueferTypArt34 where
  /-- Abschlussprüfer des Jahresabschlusses (Art. 34 Abs. 1 UAbs. 2 Buchst. aa). -/
  | abschlussprueferDesJahresabschlusses
  /-- Anderer Abschlussprüfer / andere Prüfungsgesellschaft (MS-Option Art. 34 Abs. 3). -/
  | andererAbschlussprueferArt34Abs3
  /-- Inländischer unabhängiger Erbringer von Bestätigungsleistungen — IASP (MS-Option Art. 34 Abs. 4). -/
  | inlaendischerIaspArt34Abs4
  /-- Grenzüberschreitender EU-IASP aus einem Herkunftsmitgliedstaat (Art. 34 Abs. 5 ab `6. 1. 2027`). -/
  | grenzueberschreitenderEuIaspArt34Abs5
deriving DecidableEq, Repr

/-- Sachverhalt zur Zulässigkeit eines Bestätigungsprüfers nach Art. 34 Abs. 1–5. -/
structure PrueferZulaessigkeitFallArt34 where
  datum : DatumZahl
  prueferTyp : PrueferTypArt34
  /-- Gestattet der Mitgliedstaat nach Art. 34 Abs. 3 einen anderen Abschlussprüfer? -/
  msGestattetAnderenPrueferArt34Abs3 : Option Bool := none
  /-- Gestattet der Mitgliedstaat nach Art. 34 Abs. 4 unabhängige Erbringer (IASP)?
      Beachte Kopplung in Art. 34 Abs. 4 UAbs. 6: Gestattet der MS einen IASP, **muss** er
      zwingend auch einen anderen Abschlussprüfer nach Abs. 3 gestatten! -/
  msGestattetIaspArt34Abs4 : Option Bool := none
  /-- Erfüllt der IASP gleichwertige Anforderungen i. S. d. Art. 34 Abs. 4 Buchst. a–h? -/
  iaspGleichwertigeAnforderungenErfuellt : Option Bool := none
  /-- Achtet der Prüfer bei der Urteilserstellung das Wertschöpfungsketten-Verweigerungsrecht
      nach Art. 34 Abs. 2a (ab Omnibus I)? -/
  achtetWertschoepfungskettenSchutzArt34Abs2a : Option Bool := none
deriving DecidableEq, Repr

/-- Ergebnis der getrennten Prüfung nach Art. 34 Abs. 1, 2a, 3, 4 und 5 RL 2013/34/EU (`SR-6`):
    * `prueferBefugtArt34Abs1Bis5`: formelle Befugnis / Zulassung des Prüfers bzw. IASP
      (einschl. `6. 1. 2027`-Stichtag und MS-Kopplung nach Abs. 4 UAbs. 6).
    * `urteilKonformMitWertschoepfungskettenSchutzArt34Abs2a`: materielle Rechtmäßigkeit der
      Urteilserstellung im Hinblick auf den Wertschöpfungskettenschutz nach Art. 34 Abs. 2a
      (unabhängig von der formellen Prüferbefugnis!). -/
structure PruefungsErgebnisArt34 where
  prueferBefugtArt34Abs1Bis5 : Ergebnis
  urteilKonformMitWertschoepfungskettenSchutzArt34Abs2a : Ergebnis
deriving DecidableEq, Repr

/-- Art. 34 Abs. 1, 3, 4, 5 RL 2013/34/EU (`SR-6`): Prüft ausschließlich die **Befugnis /
    Zulassung** des gewählten Prüfertyps im betreffenden Mitgliedstaat am `datum` (unter
    Beibehaltung des `6. 1. 2027`-IASP-Stichtags und der MS-Kopplung nach Abs. 4 UAbs. 6).
    Die Beachtung von Art. 34 Abs. 2a ist keine Zulassungsvoraussetzung des Prüfers und wird
    gesondert in `urteilKonformArt34Abs2a` bzw. `pruefeBestaetigungArt34` geprüft. -/
def prueferBefugtArt34 (p : PrueferZulaessigkeitFallArt34) : Ergebnis :=
  match p.prueferTyp with
  | .abschlussprueferDesJahresabschlusses => .ja
  | .andererAbschlussprueferArt34Abs3 =>
    -- Kopplungsregel Art. 34 Abs. 4 UAbs. 6: IASP-Zulassung impliziert zwingend Abs.-3-Zulassung!
    ergebnisOder
      (optionBoolZuErgebnis p.msGestattetAnderenPrueferArt34Abs3)
      (optionBoolZuErgebnis p.msGestattetIaspArt34Abs4)
  | .inlaendischerIaspArt34Abs4 =>
    ergebnisUnd (optionBoolZuErgebnis p.msGestattetIaspArt34Abs4)
      (optionBoolZuErgebnis p.iaspGleichwertigeAnforderungenErfuellt)
  | .grenzueberschreitenderEuIaspArt34Abs5 =>
    if p.datum < stichtagIaspGrenzueberschreitend then .nein
    else ergebnisUnd (optionBoolZuErgebnis p.msGestattetIaspArt34Abs4)
           (optionBoolZuErgebnis p.iaspGleichwertigeAnforderungenErfuellt)

/-- Art. 34 Abs. 2a RL 2013/34/EU (`SR-6`): Prüft gesondert die **materielle Rechtmäßigkeit des
    Bestätigungsurteils** im Hinblick auf das Wertschöpfungsketten-Verweigerungsrecht (ab Omnibus I;
    vor Omnibus I bestand Art. 34 Abs. 2a noch nicht). -/
def urteilKonformArt34Abs2a (f : FassungCSRD) (p : PrueferZulaessigkeitFallArt34) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 => .ja
  | .omnibusI2026 => optionBoolZuErgebnis p.achtetWertschoepfungskettenSchutzArt34Abs2a

/-- Kombinierte Prüfung nach Art. 34 Abs. 1, 2a und 3–5 RL 2013/34/EU (`SR-6`) mit getrennter
    Ausgabe von Prüferbefugnis und Urteilskonformität. -/
def pruefeBestaetigungArt34 (f : FassungCSRD) (p : PrueferZulaessigkeitFallArt34) :
    PruefungsErgebnisArt34 :=
  { prueferBefugtArt34Abs1Bis5 := prueferBefugtArt34 p
    urteilKonformMitWertschoepfungskettenSchutzArt34Abs2a := urteilKonformArt34Abs2a f p }

/-- Art. 45 Abs. 5b RL 2006/43/EG (Omnibus I): Vereinfachte Übergangsregistrierung für
    Drittlandsprüfer für Geschäftsjahre `20250101 .. 20301231`. -/
def drittlandPrueferVereinfachteRegistrierungArt45Abs5b (f : FassungCSRD)
    (geschaeftsjahrBeginn : DatumZahl) (alleSechsAngabenVollstaendig : Option Bool) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 => .nein
  | .omnibusI2026 =>
    if geschaeftsjahrBeginn < stichtagDrittlandPrueferUebergangBeginn ||
       geschaeftsjahrBeginn > stichtagDrittlandPrueferUebergangEnde then .nein
    else optionBoolZuErgebnis alleSechsAngabenVollstaendig

/-- Unionsrechtliche **Höchstfrist** für die Offenlegung nach Art. 30 Abs. 1 UAbs. 1 und
    Art. 40d Abs. 1 RL 2013/34/EU: höchstens **12 Monate** nach dem Bilanzstichtag (`SR-11`).
    **Hinweis:** Nationale Vorschriften oder Spezialgesetze können kürzere Fristen vorsehen —
    insbesondere gilt für Emittenten am geregelten Markt die **4-Monats-Frist** für den
    Jahresfinanzbericht nach Art. 4 Abs. 1 Transparenz-RL 2004/109/EG
    (`offenlegungsfristEmittentenTransparenzRLMonate`). -/
def offenlegungsfristEuHoechstgrenzeMonateArt30 : Nat := 12

/-- Emittenten-Offenlegungsfrist für den Jahresfinanzbericht nach Art. 4 Abs. 1 Transparenz-RL 2004/109/EG (`4` Monate). -/
def offenlegungsfristEmittentenTransparenzRLMonate : Nat := 4

/-- Prüft ausschließlich die Einhaltung der **unionsrechtlichen 12-Monats-Höchstgrenze** des
    Art. 30 Abs. 1 UAbs. 1 / Art. 40d Abs. 1 RL 2013/34/EU (vorbehaltlich kürzerer nationaler
    Fristen und der 4-Monats-Frist für Emittenten nach Art. 4 Abs. 1 RL 2004/109/EG). -/
def offenlegungInnerhalbEuHoechstfristArt30 (monateNachBilanzstichtag : Nat) : Bool :=
  monateNachBilanzstichtag ≤ offenlegungsfristEuHoechstgrenzeMonateArt30

/-- Art. 51 RL 2013/34/EU: Unionsrechtlicher Sanktionsrahmen (wirksam, verhältnismäßig,
    abschreckend). Die konkrete Sanktionshöhe richtet sich nach nationalem Recht (`none` → `.offen`). -/
def sanktionArt51Unionsrechtskonform (wirksam verhaeltnismaessig abschreckend : Option Bool) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis wirksam)
    (ergebnisUnd (optionBoolZuErgebnis verhaeltnismaessig)
      (optionBoolZuErgebnis abschreckend))

/-- Informationsordnung auf `PrueferZulaessigkeitFallArt34`. -/
def prueferFallVerfeinert (a b : PrueferZulaessigkeitFallArt34) : Prop :=
  a.datum = b.datum ∧
  a.prueferTyp = b.prueferTyp ∧
  optionVerfeinert a.msGestattetAnderenPrueferArt34Abs3 b.msGestattetAnderenPrueferArt34Abs3 ∧
  optionVerfeinert a.msGestattetIaspArt34Abs4 b.msGestattetIaspArt34Abs4 ∧
  optionVerfeinert a.iaspGleichwertigeAnforderungenErfuellt b.iaspGleichwertigeAnforderungenErfuellt ∧
  optionVerfeinert a.achtetWertschoepfungskettenSchutzArt34Abs2a b.achtetWertschoepfungskettenSchutzArt34Abs2a

theorem prueferBefugtArt34_monoton
    {a b : PrueferZulaessigkeitFallArt34} (h : prueferFallVerfeinert a b) :
    verfeinert (prueferBefugtArt34 a) (prueferBefugtArt34 b) := by
  rcases h with ⟨hd, ht, hand, hiasp, hgl, _⟩
  unfold prueferBefugtArt34
  rw [ht, hd]
  cases b.prueferTyp <;> dsimp only
  · exact verfeinert_refl .ja
  · exact ergebnisOder_monoton (optionBoolZuErgebnis_monoton hand) (optionBoolZuErgebnis_monoton hiasp)
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hiasp) (optionBoolZuErgebnis_monoton hgl)
  · split
    · exact verfeinert_refl .nein
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hiasp) (optionBoolZuErgebnis_monoton hgl)

theorem urteilKonformArt34Abs2a_monoton (f : FassungCSRD)
    {a b : PrueferZulaessigkeitFallArt34} (h : prueferFallVerfeinert a b) :
    verfeinert (urteilKonformArt34Abs2a f a) (urteilKonformArt34Abs2a f b) := by
  rcases h with ⟨_, _, _, _, _, hws⟩
  cases f
  · exact verfeinert_refl .ja
  · exact verfeinert_refl .ja
  · exact optionBoolZuErgebnis_monoton hws

theorem sanktionArt51Unionsrechtskonform_monoton
    {w₁ w₂ v₁ v₂ a₁ a₂ : Option Bool}
    (hw : optionVerfeinert w₁ w₂) (hv : optionVerfeinert v₁ v₂) (ha : optionVerfeinert a₁ a₂) :
    verfeinert (sanktionArt51Unionsrechtskonform w₁ v₁ a₁)
      (sanktionArt51Unionsrechtskonform w₂ v₂ a₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hw)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hv) (optionBoolZuErgebnis_monoton ha))

/-! ## Sätze, Grenzbeweise und Rechtsvergleich Vor- vs. Nach-Omnibus I -/

/-- Beidseitige Grenzbeweise für Wertschöpfungsketten-Übergang (Index `0` & Jahre `1–3` + fehlende
    Daten), Art. 48i (`6. 1. 2030` + Abs.-1-Voraussetzungen), IASP-Passport (`6. 1. 2027` + Trennung
    von Art. 34 Abs. 2a), Drittlandsprüfer-Übergang (`2025–2030`) und Art.-30-Höchstgrenze (`12` Monate). -/
theorem pruefung_und_fristen_grenzen :
    wertschoepfungskettenRegimeNachAnwendungsjahr 0 = .vorPflichtbeginn ∧
    wertschoepfungskettenRegimeNachAnwendungsjahr 1 = .uebergangsphaseErlaeuterungUndPlan ∧
    wertschoepfungskettenRegimeNachAnwendungsjahr 3 = .uebergangsphaseErlaeuterungUndPlan ∧
    wertschoepfungskettenRegimeNachAnwendungsjahr 4 = .regelphaseDirektdatenOderSchaetzungen ∧
    erlaeuterungspflichtUebergangArt19aAbs3Uabs6 0 (some false) = .nein ∧
    erlaeuterungspflichtUebergangArt19aAbs3Uabs6 1 (some false) = .ja ∧
    erlaeuterungspflichtUebergangArt19aAbs3Uabs6 1 (some true) = .nein ∧
    erlaeuterungspflichtUebergangArt19aAbs3Uabs6 1 none = .offen ∧
    erlaeuterungspflichtUebergangArt19aAbs3Uabs6 4 (some false) = .nein ∧
    -- Art. 48i (SR-7): Alle Abs.-1/2-Voraussetzungen erforderlich; fehlende → `.offen`
    art48iUebergangsKonsolidierungZulaessig
      { datum := 20300106, einesDerGroesstenEuToechterIn5Jahren := some true } = .offen ∧
    art48iUebergangsKonsolidierungZulaessig
      { datum := 20300106,
        tochterUnterliegtArt19aOder29a := some true,
        mutterInDrittland := some false,
        berichtUmfasstAlleErfasstenEuToechter := some true,
        einesDerGroesstenEuToechterIn5Jahren := some true } = .nein ∧
    art48iUebergangsKonsolidierungZulaessig
      { datum := 20300106,
        tochterUnterliegtArt19aOder29a := some true,
        mutterInDrittland := some true,
        berichtUmfasstAlleErfasstenEuToechter := some true,
        einesDerGroesstenEuToechterIn5Jahren := some true } = .ja ∧
    art48iUebergangsKonsolidierungZulaessig
      { datum := 20300107,
        tochterUnterliegtArt19aOder29a := some true,
        mutterInDrittland := some true,
        berichtUmfasstAlleErfasstenEuToechter := some true,
        einesDerGroesstenEuToechterIn5Jahren := some true } = .nein ∧
    -- Art. 34 (SR-6): Befugnis (Abs. 1, 3–5) und Urteilskonformität (Abs. 2a) strikt getrennt!
    prueferBefugtArt34
      { datum := 20270105, prueferTyp := .grenzueberschreitenderEuIaspArt34Abs5,
        msGestattetIaspArt34Abs4 := some true,
        iaspGleichwertigeAnforderungenErfuellt := some true } = .nein ∧
    (let iaspAb2027Offen2a := pruefeBestaetigungArt34 .omnibusI2026
       { datum := 20270106, prueferTyp := .grenzueberschreitenderEuIaspArt34Abs5,
         msGestattetIaspArt34Abs4 := some true,
         iaspGleichwertigeAnforderungenErfuellt := some true,
         achtetWertschoepfungskettenSchutzArt34Abs2a := none }
     iaspAb2027Offen2a.prueferBefugtArt34Abs1Bis5 = .ja ∧
     iaspAb2027Offen2a.urteilKonformMitWertschoepfungskettenSchutzArt34Abs2a = .offen) ∧
    (let apVerstoss2a := pruefeBestaetigungArt34 .omnibusI2026
       { datum := 20270701, prueferTyp := .abschlussprueferDesJahresabschlusses,
         achtetWertschoepfungskettenSchutzArt34Abs2a := some false }
     apVerstoss2a.prueferBefugtArt34Abs1Bis5 = .ja ∧
     apVerstoss2a.urteilKonformMitWertschoepfungskettenSchutzArt34Abs2a = .nein) ∧
    drittlandPrueferVereinfachteRegistrierungArt45Abs5b .omnibusI2026 20241231 (some true) = .nein ∧
    drittlandPrueferVereinfachteRegistrierungArt45Abs5b .omnibusI2026 20250101 (some true) = .ja ∧
    drittlandPrueferVereinfachteRegistrierungArt45Abs5b .omnibusI2026 20301231 (some true) = .ja ∧
    drittlandPrueferVereinfachteRegistrierungArt45Abs5b .omnibusI2026 20310101 (some true) = .nein ∧
    offenlegungInnerhalbEuHoechstfristArt30 12 = true ∧
    offenlegungInnerhalbEuHoechstfristArt30 13 = false := by
  decide

/-- **Kehrtwende bei der PIE-Tochterbefreiung (`Art. 19a Abs. 10` / `Art. 29a Abs. 9`):**
    Ein großes börsennotiertes PIE-Tochterunternehmen (Art. 2 Nr. 1 Buchst. a) war unter
    `erstfassung2022` von der Konzernbefreiung ausgeschlossen (`.nein`), ist aber ab `omnibusI2026`
    bei Vorliegen der Abs.-9-Voraussetzungen vollständig befreit (`.ja`). -/
theorem pie_tochterbefreiung_kehrtwende_omnibusI :
    let fall : KonzernBefreiungFall :=
      { istGrossesBoersennotiertesPieArt2Nr1a := some true,
        inKonzernberichtEinbezogen := some true,
        mutterSitz := some .euMitgliedstaat,
        konzernberichtNormkonformOderGleichwertig := some true,
        lageberichtAngabenBuchstAErfuellt := some true,
        sprachAnforderungMitgliedstaatErfuellt := some true }
    tochterBefreiungWirksam .erstfassung2022 fall = .nein ∧
    tochterBefreiungWirksam .omnibusI2026 fall = .ja := by
  decide

/-- **Strukturwandel der Auslassungsrechte (`Art. 19a Abs. 3`) durch Omnibus I:**
    Ein Geschäftsgeheimnis nach Art. 2 Nr. 1 RL (EU) 2016/943 (Buchst. b) war vor Omnibus I nicht
    als eigenständiger Auslassungsgrund anerkannt (`.nein`) und ist ab Omnibus I — ohne
    Mitgliedstaats-Opt-in und ohne Prüfung des „ausgewogenen Verständnisses“ — unmittelbar durch
    das Unternehmen auslassungsfähig (`.ja`), sofern Offenlegung des Gebrauchs und periodische
    Überprüfung erfolgen. -/
theorem auslassung_geschaeftsgeheimnis_vor_vs_nach_omnibusI :
    let geheimnisFall : AuslassungsFallArt19aAbs3 :=
      { grund := .geschaeftsgeheimnisBuchstB,
        msGestattetAuslassungAlt := some false,
        tatbestandGrundErfuellt := some true,
        ausgewogenesVerstaendnisGewahrt := some false,
        gebrauchOffengelegt := some true,
        erneuteUeberpruefungJederStichtag := some true }
    auslassungZulaessigArt19aAbs3 .erstfassung2022 geheimnisFall = .nein ∧
    auslassungZulaessigArt19aAbs3 .omnibusI2026 geheimnisFall = .ja := by
  decide

/-- **ESRS-Umbau, ESEF-Auszeichnungsaussetzung (in allen Fassungen, `SR-5`), XHTML-Lesarten,
    eigenständige Emittenten-ESEF-Pflicht und Wegfall der hinreichenden Prüfungssicherheit:** -/
theorem omnibusI_esrs_esef_und_pruefung_umbau :
    let esefOhneTaxonomie : EsefFormatFallArt29d :=
      { berichtspflichtAktiv := .ja,
        auszeichnungsVorschriftenInVO2019_815Erlassen := some false,
        istEmittentMitTransparenzRlArt4Abs7Pflicht := some true,
        msNutztOrganhaftungOptOutArt33Abs1Uabs2 := some true }
    esrsErmaechtigungBesteht .erstfassung2022 .sektorspezifischeEsrsArt29bAlt = true ∧
    esrsErmaechtigungBesteht .omnibusI2026 .sektorspezifischeEsrsArt29bAlt = false ∧
    esrsErmaechtigungBesteht .erstfassung2022 .boersenKmuStandardsArt29cAlt = true ∧
    esrsErmaechtigungBesteht .omnibusI2026 .boersenKmuStandardsArt29cAlt = false ∧
    esrsErmaechtigungBesteht .erstfassung2022 .freiwilligeStandardsArt29ca = false ∧
    esrsErmaechtigungBesteht .omnibusI2026 .freiwilligeStandardsArt29ca = true ∧
    -- SR-5: Ohne erlassene Tagging-Vorschriften in VO 2019/815 keine Auszeichnungspflicht — auch historisch!
    auszeichnungsPflichtArt29d .erstfassung2022 esefOhneTaxonomie = .nein ∧
    auszeichnungsPflichtArt29d .stopTheClock2025 esefOhneTaxonomie = .nein ∧
    auszeichnungsPflichtArt29d .omnibusI2026 esefOhneTaxonomie = .nein ∧
    auszeichnungsPflichtArt29d .omnibusI2026
      { esefOhneTaxonomie with auszeichnungsVorschriftenInVO2019_815Erlassen := some true } = .ja ∧
    -- SR-5: XHTML getrennt nach FAQ 36–38, Omnibus-Wortlaut, Transparenz-RL Art. 4 Abs. 7 und Art. 33 Opt-out
    xhtmlFormatPflichtArt29d .kommissionsMitteilung2024Faq36Bis38 esefOhneTaxonomie = .nein ∧
    xhtmlFormatPflichtArt29d .wortlautOmnibusISatz2NurTaggingAusgesetzt esefOhneTaxonomie = .ja ∧
    xhtmlFormatPflichtTransparenzRLArt4Abs7 esefOhneTaxonomie = .ja ∧
    gemeinsameOrganVerantwortungFuerArt29d .omnibusI2026 esefOhneTaxonomie = .nein ∧
    fristStandardsBegrenztePruefung .erstfassung2022 = 20261001 ∧
    fristStandardsBegrenztePruefung .omnibusI2026 = 20270701 ∧
    uebergangHinreichendePruefungVorgesehen .erstfassung2022 = some 20281001 ∧
    uebergangHinreichendePruefungVorgesehen .omnibusI2026 = none := by
  decide

/-- **Kopplungsregel Art. 34 Abs. 4 UAbs. 6:** Gestattet ein Mitgliedstaat IASP nach Abs. 4,
    ist zwingend auch ein anderer Abschlussprüfer nach Abs. 3 zulässig, selbst wenn Abs. 3 nicht
    gesondert bejaht wurde (unabhängig von Art. 34 Abs. 2a). -/
theorem art34_iasp_koppelt_anderen_pruefer :
    prueferBefugtArt34
      { datum := 20270701,
        prueferTyp := .andererAbschlussprueferArt34Abs3,
        msGestattetAnderenPrueferArt34Abs3 := some false,
        msGestattetIaspArt34Abs4 := some true } = .ja := by
  decide

end EuLawLean.CSRD
