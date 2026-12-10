import EuLawLean.P2B.GeltungUndAGB
import EuLawLean.DMA.Einzelpflichten
import EuLawLean.DataAct.DatenzugangUndKMU

/-!
# P2B-VO: Ranking, Nebenwaren, differenzierte Behandlung, besondere Klauseln, Datenzugang und Meistbegünstigung (Art. 5–10 VO (EU) 2019/1150)

Rechtsakt: Verordnung (EU) 2019/1150 des Europäischen Parlaments und des Rates vom 20. Juni 2019
(P2B-VO), Amtsblattfassung ABl. L 186 vom 11. 7. 2019, S. 57–79 (CELEX `32019R1150`).
Schnittstellen ohne Änderung der Bestandsmodule zu DMA (`32022R1925`, über
`EuLawLean.DMA.Einzelpflichten` / `EuLawLean.DMA.Pflichten`) und Data Act (`02023R2854-20231222`,
über `EuLawLean.DataAct.DatenzugangUndKMU`).

Modelliert:
* **Art. 5 Abs. 1–6 (Ranking-Transparenz)**:
  - Online-Vermittlungsdienste (Abs. 1): Hauptparameter und Gründe für relative Gewichtung in den
    AGB;
  - Online-Suchmaschinen (Abs. 2): klar und verständlich formulierte, öffentlich und leicht
    verfügbare (ohne Login, ErwG 26), stets aktuelle Erläuterung der Hauptparameter und relativen
    Gewichtung;
  - Entgeltliche Beeinflussung (Abs. 3): Erläuterung direkter und indirekter Entgeltmöglichkeiten
    und ihrer Auswirkung auf das Ranking (für beide Dienstarten);
  - Drittmitteilungs-Einsicht bei Online-Suchmaschinen (Abs. 4): Einsichtsrecht des Nutzers mit
    Unternehmenswebsite bei Ranking-Änderung oder Auslistung infolge Mitteilung eines Dritten;
  - Verständlichkeitsmaßstab (Abs. 5 Buchst. a–c: Merkmale, Verbraucherrelevanz und bei
    Suchmaschinen Website-Gestaltungsmerkmale);
  - Schranke und Geschäftsgeheimnisschutz (Abs. 6, ErwG 27): keine Pflicht zur Offenlegung von
    Algorithmen oder manipulationsfördernden Informationen; Unberührtheit der RL (EU) 2016/943,
    jedoch ohne Totalverweigerung der entscheidenden Hauptparameter.
* **Art. 6 (Nebenwaren und -dienstleistungen)**: Transparenzpflicht in den AGB zu Art der durch
  Anbieter oder Dritte angebotenen Nebenwaren und -dienstleistungen (inkl. Finanzprodukten) sowie zum
  Ob und den Bedingungen eigener Nebenangebote des gewerblichen Nutzers — ohne materielles Recht
  auf eigene Nebenangebote.
* **Art. 7 Abs. 1–3 (Differenzierte Behandlung / Self-Preferencing)**: Transparenz- und
  Erläuterungspflicht (einschließlich der vier Regelbereiche in Abs. 3 Buchst. a–d: Datenzugang,
  Ranking/Einstellungen, Entgelte, verbundene Dienste/Funktionen/Schnittstellen) für
  Online-Vermittlungsdienste (in den AGB, Abs. 1) und Online-Suchmaschinen (Abs. 2 — ohne
  ausdrückliche Ortsangabe im Normtext). **Cross-act-Brücke zu DMA Art. 6 Abs. 5**
  (`EuLawLean.DMA.Pflicht.keineSelbstbevorzugung`): Art. 7 P2B verbietet Self-Preferencing nicht,
  sondern verlangt bloße Offenlegung; für DMA-Torwächter hingegen ist bevorzugendes Ranking trotz
  vollständiger P2B-Transparenz verboten.
* **Art. 8 Buchst. a–c (Besondere Vertragsbestimmungen)**:
  - Buchst. a: Rückwirkungsverbot für AGB-Änderungen (Ausnahmen: gesetzliche/behördliche Pflicht
    oder Vorteil für gewerbliche Nutzer);
  - Buchst. b: Informationen über Beendigungsbedingungen in den AGB (mit Lesart zum Verhältnis zu
    ErwG 32 „verhältnismäßig und ohne unangemessene Schwierigkeiten“ vs. materieller Kündigungspflicht
    erst in Art. 6 Abs. 13 DMA, `EuLawLean.DMA.Pflicht.kuendigung`);
  - Buchst. c: Beschreibung des technischen und vertraglichen Zugangs, den der *Anbieter* nach
    Vertragsablauf zu bereitgestellten oder generierten Informationen behält.
  - Systematische Abgrenzung zu Art. 3 Abs. 3: Art. 3 Abs. 3 ordnet unmittelbare Unions-Nichtigkeit
    nur bei Verstößen gegen Art. 3 Abs. 1–2 an, nicht pauschal bei Verstößen gegen Art. 5–10.
* **Art. 9 Abs. 1–3 (Datenzugang)**: Rein transparenzbezogene Pflicht zur Erläuterung von
  vorhandenem *oder fehlendem* Datenzugang in den AGB (Abs. 2 Buchst. a–d: Anbieterzugang,
  Nutzerzugang zu eigenen/transaktionsbezogenen Daten, Nutzerzugang zu aggregierten Daten,
  Drittweitergabe samt Zweck und Ablehnungsmöglichkeiten bei Nichterforderlichkeit; Unberührtheit
  von DSGVO, RL (EU) 2016/680 und RL 2002/58/EG). **ErwG 35 + Cross-act-Brücke zu DMA Art. 6
  Abs. 10 (`EuLawLean.DMA.Pflicht.datenzugangGewerblich`) und Data Act Art. 4
  (`EuLawLean.DataAct.indirekterZugangAnspruch`)**: Art. 9 P2B begründet *keinen* materiellen
  Datenzugangs- oder Portabilitätsanspruch.
* **Art. 10 Abs. 1–2 (Meistbegünstigungsklauseln / Preisparität)**: Transparenz- und
  Begründungspflicht in den AGB sowie öffentliche leichte Verfügbarkeit bei Beschränkungen
  abweichender Bedingungen über andere Vertriebskanäle; Unberührtheit sonstiger Verbote (Abs. 2).
  **Cross-act-Brücke zu DMA Art. 5 Abs. 3 (`EuLawLean.DMA.art5_3_verboten`)**: Enge und weite
  Online-Paritätsklauseln sind unter Art. 10 P2B bei Begründung zulässig, für DMA-Torwächter
  hingegen strikt verboten.

Lesarten:
* `LesartArt8BuchstB`: Beschränkt sich Art. 8 Buchst. b auf eine reine Informationspflicht über
  Beendigungsbedingungen (Wortlaut) oder enthält er im Lichte von ErwG 32 zugleich eine materielle
  Verhältnismäßigkeitsschranke für Beendigungsbedingungen?

Nicht modelliert:
* Kommissionsleitlinien nach Art. 5 Abs. 7 (ABl. C 424 vom 8. 12. 2020) als unverbindliche
  Auslegungshilfe.
* Verbraucherbezogene Ranking-Transparenz nach Art. 7 Abs. 4a / Anhang I Nr. 11a UGP-RL und
  Empfehlungssystem-Transparenz nach Art. 27 DSA (diese schützen Verbraucher/Nutzer, nicht
  spezifisch B2B-Gewerbetreibende; Hinweis in Kommentaren).
* Wettbewerbsrechtliche Bewertung von Self-Preferencing (Art. 102 AEUV) oder Bestpreisklauseln
  (Art. 101 AEUV, nationale Hotel-MFN-Verbote).
-/

namespace EuLawLean.P2B

open EuLawLean

/-! ## Wörtliche Zitate (`32019R1150`) -/

def art5_1 : Zitat := zitat "32019R1150" "Art. 5 Abs. 1"
  "Anbieter von Online-Vermittlungsdiensten stellen in ihren allgemeinen Geschäftsbedingungen die \
  das Ranking bestimmenden Hauptparameter und die Gründe für die relative Gewichtung dieser \
  Hauptparametergegenüber anderen Parametern dar."

def art5_2 : Zitat := zitat "32019R1150" "Art. 5 Abs. 2"
  "Die Anbieter von Online-Suchmaschinen stellen die Hauptparameter, die einzeln oder gemeinsam für \
  die Festlegung des Rankings am wichtigsten sind, und die relative Gewichtung dieser \
  Hauptparameter dar, indem sie in ihren Online-Suchmaschinen klar und verständlich formulierte \
  Erläuterungen bereitstellen, die öffentlich und leicht verfügbar sind. Sie sorgen dafür, dass \
  diese Beschreibungen stets aktuell sind."

def art5_3 : Zitat := zitat "32019R1150" "Art. 5 Abs. 3"
  "Enthalten die Hauptparameter die Möglichkeit, dass die gewerblichen Nutzer oder die Nutzer mit \
  Unternehmenswebsite das Ranking beeinflussen können, indem sie dem jeweiligen Anbieter direkt \
  oder indirekt ein Entgelt entrichten, so erläutert der Anbieter diese Möglichkeit und legt gemäß \
  den in Absatz 1 und 2 genannten Anforderungen dar, wie sich derartige Entgelte auf das Ranking \
  auswirken."

def art5_4 : Zitat := zitat "32019R1150" "Art. 5 Abs. 4"
  "Hat der Anbieter einer Online-Suchmaschine die Reihenfolge des Rankings in einem konkreten Fall \
  geändert oder eine bestimmte Website infolge der Mitteilung eines Dritten ausgelistet, bietet der \
  Anbieter dem Nutzer mit Unternehmenswebsite die Möglichkeit, den Inhalt der Mitteilung einzusehen."

def art5_5 : Zitat := zitat "32019R1150" "Art. 5 Abs. 5"
  "Die in den Absätzen 1, 2 und 3 genannten Erläuterungen müssen den gewerblichen Nutzern oder den \
  Nutzern mit Unternehmenswebsite ein angemessenes Verständnis der Frage ermöglichen, ob und \
  gegebenenfalls wie und in welchem Umfang der Rankingmechanismus Folgendes berücksichtigt: a) die \
  Merkmale der Waren und Dienstleistungen, die Verbrauchern über Online-Vermittlungsdienste oder \
  Online-Suchmaschinen angeboten werden; b) die Relevanz dieser Merkmale für diese Verbraucher; \
  c) im Falle von Online-Suchmaschinen die Gestaltungsmerkmale der Website, die von Nutzern mit \
  Unternehmenswebsite verwendet werden."

def art5_6 : Zitat := zitat "32019R1150" "Art. 5 Abs. 6"
  "Die Anbieter von Online-Vermittlungsdiensten und Anbieter von Online-Suchmaschinen sind zur \
  Einhaltung der Anforderungen dieses Artikels nicht verpflichtet, Algorithmen oder Informationen \
  offenzulegen, die mit hinreichender Sicherheit dazu führen würden, dass eine Täuschung oder \
  Schädigung von Verbrauchern durch die Manipulation von Suchergebnissen möglich wird. Dieser \
  Artikel gilt unbeschadet der Richtlinie (EU) 2016/943."

def erwg27 : Zitat := zitat "32019R1150" "ErwG 27"
  "Damit das Ziel dieser Verordnung verwirklicht wird, darf daher die Berücksichtigung der \
  geschäftlichen Interessen der Anbieter von Online-Vermittlungsdiensten oder Online-Suchmaschinen \
  niemals dazu führen, dass die Offenlegung der für das Ranking entscheidenden Hauptparameter \
  verweigert wird."

def art6 : Zitat := zitat "32019R1150" "Art. 6"
  "Wenn Verbrauchern über die Online-Vermittlungsdienste entweder durch den Anbieter von \
  Online-Vermittlungsdiensten oder durch Dritte Nebenwaren und -dienstleistungen, einschließlich \
  Finanzprodukten, angeboten werden, nimmt der Anbieter von Online-Vermittlungsdiensten in seine \
  allgemeinen Geschäftsbedingungen eine Beschreibung der Art der angebotenen Nebenwaren und \
  -dienstleistungen und eine Angabe dazu auf, ob und unter welchen Bedingungen der gewerbliche \
  Nutzer ebenfalls berechtigt ist, seine eigenen Nebenwaren und -dienstleistungen über die \
  Online-Vermittlungsdienste anzubieten."

def art7_1 : Zitat := zitat "32019R1150" "Art. 7 Abs. 1"
  "Die Anbieter von Online-Vermittlungsdiensten erläutern in ihren allgemeinen \
  Geschäftsbedingungen jegliche etwaige differenzierte Behandlung von Waren und Dienstleistungen, \
  die Verbrauchern über diese Online-Vermittlungsdienste einerseits entweder von diesem Anbieter \
  selbst oder von gewerblichen Nutzern, die von diesem Anbieter kontrolliert werden, und \
  andererseits von sonstigen gewerblichen Nutzern angeboten werden. Diese Erläuterung bezieht sich \
  auf die wichtigsten wirtschaftlichen, geschäftlichen oder rechtlichen Erwägungen, die einer \
  solchen differenzierten Behandlung zugrunde liegen."

def art7_2 : Zitat := zitat "32019R1150" "Art. 7 Abs. 2"
  "Die Anbieter von Online-Suchmaschinen erläutern jegliche etwaige differenzierte Behandlung von \
  Waren und Dienstleistungen, die Verbrauchern über diese Online-Suchmaschinen einerseits entweder \
  von diesem Anbieter selbst oder von Nutzern mit Unternehmenswebsite, die von diesem Anbieter \
  kontrolliert werden, und andererseits von sonstigen Nutzern mit Unternehmenswebsite angeboten \
  werden."

def art7_3 : Zitat := zitat "32019R1150" "Art. 7 Abs. 3"
  "Die in den Absätzen 1 und 2 genannte Erläuterung umfasst gegebenenfalls insbesondere Angaben zu \
  jeglicher differenzierten Behandlung durch konkrete Maßnahmen oder durch das Verhalten des \
  Anbieters von Online-Vermittlungsdiensten oder des Anbieters von Online-Suchmaschinen in Bezug \
  auf Folgendes:"

def art8 : Zitat := zitat "32019R1150" "Art. 8"
  "Um sicherzustellen, dass die Vertragsbeziehungen zwischen den Anbietern von \
  Online-Vermittlungsdiensten und den gewerblichen Nutzern nach Treu und Glauben und auf der \
  Grundlage des redlichen Geschäftsverkehrs gestaltet werden, sind die Anbieter von \
  Online-Vermittlungsdiensten zu Folgendem verpflichtet: a) Sie erlegen keine rückwirkenden \
  Änderungen an den allgemeinen Geschäftsbedingungen auf, es sei denn, dies geschieht in Erfüllung \
  einer gesetzlichen oder behördlich angeordneten Verpflichtung oder die rückwirkenden Änderungen \
  sind für die gewerblichen Nutzer von Vorteil; b) Sie sorgen dafür, dass ihre allgemeinen \
  Geschäftsbedingungen Informationen über die Bedingungen enthalten, unter denen die gewerblichen \
  Nutzer die Vertragsbeziehung mit dem Anbieter von Online-Vermittlungsdiensten beenden können; \
  und c) Sie nehmen in ihre allgemeinen Geschäftsbedingungen eine Beschreibung des vorhandenen oder \
  nicht vorhandenen technischen und vertraglichen Zugangs zu den von dem gewerblichen Nutzer \
  bereitgestellten oder generierten Informationen auf, den sie behalten, nachdem der Vertrag \
  zwischen dem Anbieter von Online-Vermittlungsdiensten und dem gewerblichen Nutzer abgelaufen ist."

def erwg32_beendigung : Zitat := zitat "32019R1150" "ErwG 32"
  "Die Anbieter von Online-Vermittlungsdiensten sollten sicherstellen, dass die Voraussetzungen für \
  die Beendigung von Online-Vermittlungsdiensten stets verhältnismäßig sind und ohne unangemessene \
  Schwierigkeiten erfüllt werden können."

def art9_1 : Zitat := zitat "32019R1150" "Art. 9 Abs. 1"
  "Die Anbieter von Online-Vermittlungsdiensten erläutern in ihren allgemeinen \
  Geschäftsbedingungen den technischen und vertraglichen Zugang oder das Fehlen eines solchen \
  Zugangs für gewerbliche Nutzer zu personenbezogenen oder sonstigen Daten oder beidem, die \
  gewerbliche Nutzer oder Verbraucher für die Nutzung der betreffenden Online-Vermittlungsdienste \
  zur Verfügung stellen oder die im Zuge der Bereitstellung dieser Dienste generiert werden."

def art9_2_d : Zitat := zitat "32019R1150" "Art. 9 Abs. 2 Buchst. d"
  "ob die unter Buchstabe a genannten Daten Dritten zur Verfügung gestellt werden, einschließlich, \
  wenn die Bereitstellung dieser Daten für Dritte für das ordnungsgemäße Funktionieren der \
  Online-Vermittlungsdienste nicht erforderlich ist, Informationen zur Konkretisierung des Zwecks \
  einer solchen Datenweitergabe sowie Möglichkeiten, die gewerblichen Nutzern für eine Ablehnung \
  dieser Datenweitergabe offenstehen."

def art9_3 : Zitat := zitat "32019R1150" "Art. 9 Abs. 3"
  "Dieser Artikel lässt die Anwendung der Verordnung (EU) 2016/679, der Richtlinie (EU) 2016/680 \
  und der Richtlinie 2002/58/EC unberührt."

def erwg35 : Zitat := zitat "32019R1150" "ErwG 35"
  "Diese Anforderungen sind nicht als Pflicht für die Anbieter von Online-Vermittlungsdiensten zu \
  verstehen, ihren gewerblichen Nutzern personenbezogene oder nicht personenbezogene Daten entweder \
  mitzuteilen oder darauf zu verzichten."

def art10_1 : Zitat := zitat "32019R1150" "Art. 10 Abs. 1"
  "Schränken die Anbieter von Online-Vermittlungsdiensten bei der Bereitstellung ihrer Dienste \
  gewerbliche Nutzer in ihrer Möglichkeit ein, Verbrauchern dieselben Waren und Dienstleistungen zu \
  anderen Bedingungen auf anderem Wege als über ihre Dienste anzubieten, müssen sie in ihren \
  allgemeinen Geschäftsbedingungen die Gründe für diese Einschränkung angeben und diese öffentlich \
  leicht verfügbar machen. Hierbei sind die wichtigsten wirtschaftlichen, geschäftlichen oder \
  rechtlichen Gründe für die Einschränkungen anzugeben."

def art10_2 : Zitat := zitat "32019R1150" "Art. 10 Abs. 2"
  "Die in Absatz 1 genannte Verpflichtung berührt nicht etwaige Verbote oder Beschränkungen in \
  Bezug auf die Auferlegung solcher Einschränkungen, die sich für Anbieter von \
  Online-Vermittlungsdiensten aus der Anwendung anderer Unionsrechtsakte oder von nationalem Recht \
  ergeben, das im Einklang mit dem Unionsrecht steht, denen der Anbieter von \
  Online-Vermittlungsdiensten unterliegt."

/-! ## Art. 5: Ranking-Transparenz und Geschäftsgeheimnis-Schranke -/

/-- Ranking-Transparenzprüfung für einen Anbieter von Online-Vermittlungsdiensten
    (Art. 5 Abs. 1, 3, 5 und 6). -/
structure RankingVermittlungFall where
  /-- Art. 5 Abs. 1: Hauptparameter in den AGB dargestellt. -/
  hauptparameterInAGB : Bool
  /-- Art. 5 Abs. 1: Gründe für die relative Gewichtung gegenüber anderen Parametern in den AGB. -/
  gruendeRelativeGewichtungInAGB : Bool
  /-- Art. 5 Abs. 3: Besteht Möglichkeit zur direkten oder indirekten entgeltlichen Beeinflussung? -/
  entgeltlicheBeeinflussungMoeglich : Bool
  /-- Art. 5 Abs. 3: Sind Entgeltmöglichkeit und Auswirkung auf das Ranking in den AGB erläutert? -/
  entgeltUndAuswirkungErlaeutert : Bool
  /-- Art. 5 Abs. 5 Buchst. a–b: Ermöglicht die Erläuterung ein angemessenes Verständnis von
      Produktmerkmalen und Verbraucherrelevanz (Wertung)? -/
  angemessenesVerstaendnisAbs5 : Option Bool
  /-- Art. 5 Abs. 6: Werden Algorithmen offengelegt? (Nicht verpflichtend.) -/
  algorithmenOffengelegt : Bool
  /-- Art. 5 Abs. 6: Werden Informationen zurückgehalten, die Manipulation/Verbrauchertäuschung
      ermöglichen würden oder Geschäftsgeheimnisse nach RL (EU) 2016/943 darstellen? -/
  manipulationsOderGeheimnisInfoZurueckgehalten : Bool
deriving DecidableEq, Repr

/-- Erfüllt ein Online-Vermittlungsdienst die Ranking-Transparenz nach Art. 5 Abs. 1, 3, 5, 6?
    Algorithmus-Offenlegung ist nicht geschuldet; die Berufung auf Geschäftsgeheimnisse (RL (EU)
    2016/943) befreit aber nach Art. 5 Abs. 1 i. V. m. ErwG 27 nicht von den Hauptparametern. -/
def rankingKonformVermittlung (f : RankingVermittlungFall) : Ergebnis :=
  if !f.hauptparameterInAGB || !f.gruendeRelativeGewichtungInAGB then
    .nein
  else if f.entgeltlicheBeeinflussungMoeglich && !f.entgeltUndAuswirkungErlaeutert then
    .nein
  else
    optionZuErgebnis f.angemessenesVerstaendnisAbs5

/-- Art. 5 Abs. 6: Die Offenlegung von Algorithmen oder manipulationsanfälligen Details ist für die
    Konformität nach Art. 5 vollständig unerheblich. -/
theorem art5_vermittlung_algorithmus_irrelevant (f : RankingVermittlungFall) (alg manip : Bool) :
    rankingKonformVermittlung
      { f with
        algorithmenOffengelegt := alg
        manipulationsOderGeheimnisInfoZurueckgehalten := manip } =
    rankingKonformVermittlung f := rfl

/-- Art. 5 Abs. 1 und 6 i. V. m. ErwG 27: Auch bei Berufung auf Geschäftsgeheimnisse (RL (EU)
    2016/943) verletzt das Verschweigen der Hauptparameter zwingend Art. 5. -/
theorem art5_geschaeftsgeheimnis_rechtfertigt_kein_verschweigen_der_hauptparameter
    (gr ent erlaeut alg : Bool) (v : Option Bool) :
    rankingKonformVermittlung
      { hauptparameterInAGB := false
        gruendeRelativeGewichtungInAGB := gr
        entgeltlicheBeeinflussungMoeglich := ent
        entgeltUndAuswirkungErlaeutert := erlaeut
        angemessenesVerstaendnisAbs5 := v
        algorithmenOffengelegt := alg
        manipulationsOderGeheimnisInfoZurueckgehalten := true } = .nein := rfl

/-- Art. 5 Abs. 3: Wird entgeltliche Ranking-Beeinflussung angeboten, ohne sie zu erläutern,
    liegt ein Verstoß vor; ohne entgeltliche Beeinflussung ist die Erläuterung entbehrlich. -/
theorem art5_entgelt_beeinflussung_wechselwirkung :
    let basis : RankingVermittlungFall :=
      { hauptparameterInAGB := true
        gruendeRelativeGewichtungInAGB := true
        entgeltlicheBeeinflussungMoeglich := true
        entgeltUndAuswirkungErlaeutert := false
        angemessenesVerstaendnisAbs5 := some true
        algorithmenOffengelegt := false
        manipulationsOderGeheimnisInfoZurueckgehalten := true }
    rankingKonformVermittlung basis = .nein ∧
    rankingKonformVermittlung { basis with entgeltUndAuswirkungErlaeutert := true } = .ja ∧
    rankingKonformVermittlung { basis with entgeltlicheBeeinflussungMoeglich := false } = .ja :=
  ⟨rfl, rfl, rfl⟩

/-- Ranking-Transparenzprüfung für einen Anbieter einer Online-Suchmaschine
    (Art. 5 Abs. 2, 3, 4, 5 und 6). -/
structure RankingSuchmaschineFall where
  /-- Art. 5 Abs. 2: Hauptparameter und relative Gewichtung klar und verständlich dargestellt. -/
  hauptparameterUndGewichtungKlar : Option Bool
  /-- Art. 5 Abs. 2 + ErwG 26: öffentlich und leicht verfügbar (ohne Login/Registrierung). -/
  oeffentlichLeichtVerfuegbarOhneLogin : Bool
  /-- Art. 5 Abs. 2 Satz 2: Beschreibungen stets aktuell gehalten. -/
  stetsAktuell : Bool
  /-- Art. 5 Abs. 3: Entgeltliche Beeinflussung möglich? -/
  entgeltlicheBeeinflussungMoeglich : Bool
  /-- Art. 5 Abs. 3: Entgeltmöglichkeit und Auswirkung erläutert? -/
  entgeltUndAuswirkungErlaeutert : Bool
  /-- Art. 5 Abs. 5 Buchst. a–c: Angemessenes Verständnis inkl. Website-Gestaltungsmerkmalen. -/
  angemessenesVerstaendnisInklWebsiteGestaltung : Option Bool
  /-- Art. 5 Abs. 4: Ranking-Änderung oder Auslistung einer Website infolge Drittmitteilung? -/
  massnahmeWegenDrittmitteilung : Bool
  /-- Art. 5 Abs. 4: Möglichkeit zur Einsichtnahme in den Inhalt der Drittmitteilung gewährt? -/
  einsichtInDrittmitteilungGewaehrt : Bool
deriving DecidableEq, Repr

/-- Erfüllt eine Online-Suchmaschine Art. 5 Abs. 2–6? -/
def rankingKonformSuchmaschine (f : RankingSuchmaschineFall) : Ergebnis :=
  if !f.oeffentlichLeichtVerfuegbarOhneLogin || !f.stetsAktuell then
    .nein
  else if f.entgeltlicheBeeinflussungMoeglich && !f.entgeltUndAuswirkungErlaeutert then
    .nein
  else if f.massnahmeWegenDrittmitteilung && !f.einsichtInDrittmitteilungGewaehrt then
    .nein
  else
    optionZuErgebnis
      (konjOption f.hauptparameterUndGewichtungKlar f.angemessenesVerstaendnisInklWebsiteGestaltung)

/-- Art. 5 Abs. 2 i. V. m. ErwG 26: Eine Ranking-Erläuterung hinter einer Login-Schranke genügt
    für Online-Suchmaschinen nicht. -/
theorem art5_suchmaschine_login_schranke_verstoss (akt ent erlaeut dritt ein : Bool)
    (k v : Option Bool) :
    rankingKonformSuchmaschine
      { hauptparameterUndGewichtungKlar := k
        oeffentlichLeichtVerfuegbarOhneLogin := false
        stetsAktuell := akt
        entgeltlicheBeeinflussungMoeglich := ent
        entgeltUndAuswirkungErlaeutert := erlaeut
        angemessenesVerstaendnisInklWebsiteGestaltung := v
        massnahmeWegenDrittmitteilung := dritt
        einsichtInDrittmitteilungGewaehrt := ein } = .nein := rfl

/-- Art. 5 Abs. 4: Bei Auslistung infolge Mitteilung eines Dritten muss die Suchmaschine
    Einsicht in den Inhalt der Mitteilung gewähren. -/
theorem art5_suchmaschine_drittmitteilung_einsicht_pflicht :
    let basis : RankingSuchmaschineFall :=
      { hauptparameterUndGewichtungKlar := some true
        oeffentlichLeichtVerfuegbarOhneLogin := true
        stetsAktuell := true
        entgeltlicheBeeinflussungMoeglich := false
        entgeltUndAuswirkungErlaeutert := false
        angemessenesVerstaendnisInklWebsiteGestaltung := some true
        massnahmeWegenDrittmitteilung := true
        einsichtInDrittmitteilungGewaehrt := false }
    rankingKonformSuchmaschine basis = .nein ∧
    rankingKonformSuchmaschine { basis with einsichtInDrittmitteilungGewaehrt := true } = .ja :=
  ⟨rfl, rfl⟩

/-! ## Art. 6: Nebenwaren und -dienstleistungen -/

/-- Sachverhalt zur Prüfung von Art. 6 (Nebenwaren und -dienstleistungen). -/
structure NebenwarenFall where
  /-- Werden Verbrauchern durch Anbieter oder Dritte Nebenwaren und -dienstleistungen angeboten? -/
  nebenwarenAngeboten : Bool
  /-- Beschreibung der Art der angebotenen Nebenwaren und -dienstleistungen in den AGB. -/
  beschreibungArtInAGB : Bool
  /-- Angabe in den AGB, ob und unter welchen Bedingungen der gewerbliche Nutzer eigene
      Nebenwaren und -dienstleistungen anbieten darf. -/
  angabeEigeneNebenwarenInAGB : Bool
  /-- Darf der gewerbliche Nutzer tatsächlich eigene Nebenwaren anbieten? (Für Art. 6 unerheblich.) -/
  nutzerDarfEigeneAnbieten : Bool
deriving DecidableEq, Repr

/-- Erfüllt der Anbieter von Online-Vermittlungsdiensten Art. 6? -/
def nebenwarenKonformArt6 (f : NebenwarenFall) : Bool :=
  if !f.nebenwarenAngeboten then true
  else f.beschreibungArtInAGB && f.angabeEigeneNebenwarenInAGB

/-- Art. 6 begründet ein reines Transparenzgebot: Ein vollständiges Verbot eigener Nebenwaren
    des gewerblichen Nutzers ist mit Art. 6 vereinbar, solange es in den AGB offengelegt wird. -/
theorem art6_verbot_eigener_nebenwaren_zulaessig_wenn_transparent (f : NebenwarenFall) (darf : Bool) :
    nebenwarenKonformArt6 { f with nutzerDarfEigeneAnbieten := darf } =
    nebenwarenKonformArt6 f := rfl

theorem art6_fehlende_angabe_verstoss :
    nebenwarenKonformArt6
      { nebenwarenAngeboten := true
        beschreibungArtInAGB := true
        angabeEigeneNebenwarenInAGB := false
        nutzerDarfEigeneAnbieten := false } = false := rfl

/-! ## Art. 7: Differenzierte Behandlung (Self-Preferencing) und Cross-Act-Brücke zu DMA Art. 6 Abs. 5 -/

/-- Die vier in Art. 7 Abs. 3 Buchst. a–d ausdrücklich benannten Bereiche differenzierter
    Behandlung. -/
inductive Differenzierungsbereich where
  /-- Buchst. a: Zugang zu personenbezogenen oder sonstigen Daten. -/
  | datenzugang
  /-- Buchst. b: Ranking oder andere Einstellungen mit Einfluss auf Verbraucherzugang. -/
  | rankingUndEinstellungen
  /-- Buchst. c: direkte oder indirekte Entgelte für die Dienstenutzung. -/
  | entgelte
  /-- Buchst. d: Zugang zu unmittelbar zusammenhängenden/ergänzenden Diensten, Funktionen oder
      technischen Schnittstellen samt Bedingungen und Vergütung. -/
  | schnittstellenUndNebendienste
deriving DecidableEq, Repr

def Differenzierungsbereich.alle : List Differenzierungsbereich :=
  [.datenzugang, .rankingUndEinstellungen, .entgelte, .schnittstellenUndNebendienste]

theorem differenzierungsbereich_vollstaendig (b : Differenzierungsbereich) :
    b ∈ Differenzierungsbereich.alle := by
  cases b <;> decide

/-- Sachverhalt zur Prüfung von Art. 7 (differenzierte Behandlung eigener oder nach Art. 2 Nr. 9
    kontrollierter Angebote gegenüber sonstigen gewerblichen Nutzern / Nutzern mit
    Unternehmenswebsite). -/
structure DifferenzierungFall where
  adressat : P2BAdressat
  /-- Findet eine differenzierte Behandlung zugunsten eigener oder kontrollierter Angebote statt? -/
  differenzierteBehandlungAktiv : Bool
  bereich : Differenzierungsbereich
  /-- Bei Online-Vermittlungsdiensten: Erläuterung in den AGB; bei Online-Suchmaschinen:
      Erläuterung vorhanden (Art. 7 Abs. 2 nennt keinen verbindlichen Veröffentlichungsort). -/
  erlaeuterungVorhanden : Bool
  /-- Angabe der wichtigsten wirtschaftlichen, geschäftlichen oder rechtlichen Erwägungen
      (ausdrücklich in Art. 7 Abs. 1 Satz 2 für Vermittlungsdienste; in Abs. 2 nicht wiederholt). -/
  wichtigsteErwaegungenAngegeben : Bool
  /-- Konkrete Angaben zu den Maßnahmen/Verhaltensweisen nach Art. 7 Abs. 3 (Wertung). -/
  konkreteAngabenAbs3 : Option Bool
deriving DecidableEq, Repr

/-- Erfüllt der Anbieter die Transparenzpflicht des Art. 7?
    Auffällige textliche Asymmetrie zwischen Art. 7 Abs. 1 Satz 2 (Online-Vermittlungsdienste
    müssen die wichtigsten wirtschaftlichen, geschäftlichen oder rechtlichen Erwägungen darlegen)
    und Art. 7 Abs. 2 (Online-Suchmaschinen: Satz 2 fehlt im Wortlaut). -/
def differenzierungKonformArt7 (f : DifferenzierungFall) : Ergebnis :=
  if !f.differenzierteBehandlungAktiv then
    .ja
  else if !f.erlaeuterungVorhanden then
    .nein
  else
    match f.adressat with
    | .onlineVermittlungsdienst =>
        if !f.wichtigsteErwaegungenAngegeben then .nein
        else optionZuErgebnis f.konkreteAngabenAbs3
    | .onlineSuchmaschine =>
        optionZuErgebnis f.konkreteAngabenAbs3

/-- Textliche Asymmetrie Art. 7 Abs. 1 Satz 2 vs. Art. 7 Abs. 2: Ohne Angabe der wichtigsten
    wirtschaftlichen/geschäftlichen/rechtlichen Erwägungen verstößt ein Online-Vermittlungsdienst
    gegen Art. 7 Abs. 1 Satz 2, während Art. 7 Abs. 2 für Online-Suchmaschinen diese
    Erwägungsangabe im Wortlaut nicht ausdrücklich verlangt. -/
theorem art7_asymmetrie_vermittlung_vs_suchmaschine :
    let vermittlung : DifferenzierungFall :=
      { adressat := .onlineVermittlungsdienst
        differenzierteBehandlungAktiv := true
        bereich := .rankingUndEinstellungen
        erlaeuterungVorhanden := true
        wichtigsteErwaegungenAngegeben := false
        konkreteAngabenAbs3 := some true }
    let suchmaschine : DifferenzierungFall :=
      { vermittlung with adressat := .onlineSuchmaschine }
    differenzierungKonformArt7 vermittlung = .nein ∧
    differenzierungKonformArt7 suchmaschine = .ja :=
  ⟨rfl, rfl⟩

/-- **Cross-Act-Brücke P2B Art. 7 vs. DMA Art. 6 Abs. 5 (`EuLawLean.DMA.Pflicht.keineSelbstbevorzugung`):**
    Prüft die Zulässigkeit einer Selbstbevorzugung beim Ranking im Zusammenspiel von P2B-VO und DMA.
    - Für einen Nicht-Torwächter erlaubt Art. 7 P2B Self-Preferencing, sobald es transparent
      erläutert ist (vorbehaltlich Art. 102 AEUV).
    - Für einen benannten DMA-Torwächter (zentraler Plattformdienst im Benennungsbeschluss) verbietet
      Art. 6 Abs. 5 DMA (`DMA.Pflicht.keineSelbstbevorzugung`) jede Selbstbevorzugung beim Ranking
      materiell — auch bei vollständiger P2B-Transparenz! -/
def selbstbevorzugungRankingZulaessig (istDMATorwaechter : Bool)
    (f : DifferenzierungFall) : Ergebnis :=
  if istDMATorwaechter && f.differenzierteBehandlungAktiv &&
     f.bereich == .rankingUndEinstellungen then
    .nein
  else
    differenzierungKonformArt7 f

/-- Kernel-geprüftes Cross-Act-Divergenztheorem: Transparente Selbstbevorzugung beim Ranking
    erfüllt Art. 7 P2B (`.ja`), verstößt aber für einen DMA-Torwächter gegen Art. 6 Abs. 5 DMA
    (`DMA.Pflicht.keineSelbstbevorzugung`, Artikel 6 Absatz 5). -/
theorem p2b_art7_vs_dma_art6_abs5_divergenz :
    let fall : DifferenzierungFall :=
      { adressat := .onlineVermittlungsdienst
        differenzierteBehandlungAktiv := true
        bereich := .rankingUndEinstellungen
        erlaeuterungVorhanden := true
        wichtigsteErwaegungenAngegeben := true
        konkreteAngabenAbs3 := some true }
    differenzierungKonformArt7 fall = .ja ∧
    selbstbevorzugungRankingZulaessig false fall = .ja ∧
    selbstbevorzugungRankingZulaessig true fall = .nein ∧
    DMA.Pflicht.keineSelbstbevorzugung.artikel = 6 ∧
    DMA.Pflicht.keineSelbstbevorzugung.absatz = 5 :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-! ## Art. 8: Besondere Vertragsbestimmungen -/

/-- Ausnahme vom Rückwirkungsverbot für AGB-Änderungen nach Art. 8 Buchst. a. -/
inductive RueckwirkungAusnahme where
  | keine
  /-- Erfüllung einer gesetzlichen oder behördlich angeordneten Verpflichtung. -/
  | gesetzlichOderBehoerdlich
  /-- Rückwirkende Änderungen sind für die gewerblichen Nutzer von Vorteil. -/
  | vorteilFuerGewerblicheNutzer
deriving DecidableEq, Repr

/-- Lesarten zu Art. 8 Buchst. b im Verhältnis zu ErwG 32 (Verhältnismäßigkeit von
    Beendigungsbedingungen). -/
inductive LesartArt8BuchstB where
  /-- Strenger Wortlaut von Art. 8 Buchst. b: reine Informationspflicht in den AGB; erst Art. 6
      Abs. 13 DMA (`DMA.Pflicht.kuendigung`) statuiert für Torwächter ein materielles
      Verhältnismäßigkeitsgebot. -/
  | wortlautNurInformation
  /-- ErwG-32-gestützte Lesart: Beendigungsbedingungen müssen materiell verhältnismäßig und ohne
      unangemessene Schwierigkeiten erfüllbar sein. -/
  | erwg32Verhaeltnismaessig
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung von Art. 8 Buchst. a–c. -/
structure BesondereKlauselnFall where
  /-- Art. 8 Buchst. a: Wird eine rückwirkende AGB-Änderung auferlegt? -/
  rueckwirkendeAenderung : Bool
  /-- Art. 8 Buchst. a: Greift eine der beiden Ausnahmen? -/
  rueckwirkungAusnahme : RueckwirkungAusnahme
  /-- Art. 8 Buchst. b: Enthalten die AGB Informationen über Beendigungsbedingungen? -/
  infoBeendigungInAGB : Bool
  /-- ErwG 32: Sind die Beendigungsbedingungen verhältnismäßig (nur relevant unter
      `LesartArt8BuchstB.erwg32Verhaeltnismaessig`)? -/
  beendigungVerhaeltnismaessig : Option Bool
  /-- Art. 8 Buchst. c: Beschreiben die AGB den technischen und vertraglichen Zugang, den der
      *Anbieter* nach Vertragsablauf zu Nutzerinformationen behält (oder dessen Fehlen)? -/
  infoAnbieterDatenzugangNachEndeInAGB : Bool
deriving DecidableEq, Repr

/-- Prüft die Konformität mit Art. 8 Buchst. a–c. -/
def besondereKlauselnKonformArt8 (l : LesartArt8BuchstB) (f : BesondereKlauselnFall) : Ergebnis :=
  let aOk := !f.rueckwirkendeAenderung || f.rueckwirkungAusnahme != .keine
  if !aOk || !f.infoBeendigungInAGB || !f.infoAnbieterDatenzugangNachEndeInAGB then
    .nein
  else
    match l with
    | .wortlautNurInformation => .ja
    | .erwg32Verhaeltnismaessig => optionZuErgebnis f.beendigungVerhaeltnismaessig

/-- Art. 8 Buchst. a: Rückwirkende Änderungen sind ohne gesetzliche Pflicht und ohne Vorteil für
    gewerbliche Nutzer verboten; vorteilhafte Rückwirkung ist dagegen zulässig. -/
theorem art8_a_rueckwirkung_und_ausnahme (l : LesartArt8BuchstB) :
    let basis : BesondereKlauselnFall :=
      { rueckwirkendeAenderung := true
        rueckwirkungAusnahme := .keine
        infoBeendigungInAGB := true
        beendigungVerhaeltnismaessig := some true
        infoAnbieterDatenzugangNachEndeInAGB := true }
    besondereKlauselnKonformArt8 l basis = .nein ∧
    besondereKlauselnKonformArt8 l
      { basis with rueckwirkungAusnahme := .vorteilFuerGewerblicheNutzer } = .ja ∧
    besondereKlauselnKonformArt8 l
      { basis with rueckwirkungAusnahme := .gesetzlichOderBehoerdlich } = .ja := by
  cases l <;> exact ⟨rfl, rfl, rfl⟩

/-- Lesarten-Divergenz Art. 8 Buchst. b vs. ErwG 32 (und Vergleich zu `DMA.Pflicht.kuendigung`,
    Art. 6 Abs. 13 DMA): Offengelegte, aber unverhältnismäßige Kündigungsbedingungen erfüllen den
    Wortlaut von Art. 8 Buchst. b (`.ja`), verstoßen aber gegen die ErwG-32-Lesart (`.nein`). -/
theorem art8_b_lesarten_divergenz_und_dma_bruecke :
    let fall : BesondereKlauselnFall :=
      { rueckwirkendeAenderung := false
        rueckwirkungAusnahme := .keine
        infoBeendigungInAGB := true
        beendigungVerhaeltnismaessig := some false
        infoAnbieterDatenzugangNachEndeInAGB := true }
    besondereKlauselnKonformArt8 .wortlautNurInformation fall = .ja ∧
    besondereKlauselnKonformArt8 .erwg32Verhaeltnismaessig fall = .nein ∧
    DMA.Pflicht.kuendigung.artikel = 6 ∧
    DMA.Pflicht.kuendigung.absatz = 13 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ## Art. 9: Datenzugangs-Transparenz ohne materiellen Anspruch & Cross-Act-Brücke zu DMA/Data Act -/

/-- Sachverhalt zur Prüfung der Datenzugangstransparenz nach Art. 9 Abs. 1–2. -/
structure DatenzugangAGBFall where
  /-- Abs. 2 Buchst. a: Erläuterung des Anbieterzugangs (Kategorien & Bedingungen). -/
  anbieterZugangErlaeutert : Bool
  /-- Abs. 2 Buchst. b: Erläuterung des Nutzerzugangs zu eigenen/transaktionsbezogenen Daten. -/
  nutzerZugangEigeneDatenErlaeutert : Bool
  /-- Abs. 2 Buchst. c: Erläuterung des Nutzerzugangs zu aggregierten Daten der gesamten Plattform. -/
  nutzerZugangAggregierteDatenErlaeutert : Bool
  /-- Abs. 2 Buchst. d: Werden Daten an Dritte weitergegeben? -/
  drittweitergabeVorhanden : Bool
  /-- Abs. 2 Buchst. d: Ist die Drittweitergabe für das ordnungsgemäße Funktionieren des Dienstes
      erforderlich? -/
  drittweitergabeFuerFunktionErforderlich : Bool
  /-- Abs. 2 Buchst. d: Ist die Tatsache der Drittweitergabe in den AGB erläutert? -/
  drittweitergabeObErlaeutert : Bool
  /-- Abs. 2 Buchst. d: Sind bei Nichterforderlichkeit Zweck und etwaige Ablehnungsmöglichkeiten
      (Opt-out) erläutert? -/
  zweckUndAblehnungErlaeutert : Bool
  /-- Materieller Sachverhalt: Gewährt der Anbieter dem gewerblichen Nutzer tatsächlich Datenzugang
      oder Datenportabilität? (Für Art. 9 nach Abs. 1 „oder das Fehlen eines solchen Zugangs“ und
      ErwG 35 vollständig unerheblich!) -/
  tatsaechlicherDatenzugangGewaehrt : Bool
deriving DecidableEq, Repr

/-- Erfüllt der Anbieter von Online-Vermittlungsdiensten Art. 9 Abs. 1 und 2? -/
def datenzugangTransparenzKonformArt9 (f : DatenzugangAGBFall) : Bool :=
  f.anbieterZugangErlaeutert &&
  f.nutzerZugangEigeneDatenErlaeutert &&
  f.nutzerZugangAggregierteDatenErlaeutert &&
  f.drittweitergabeObErlaeutert &&
  (!f.drittweitergabeVorhanden ||
   f.drittweitergabeFuerFunktionErforderlich ||
   f.zweckUndAblehnungErlaeutert)

/-- Kerntheorem zu Art. 9 i. V. m. ErwG 35: Art. 9 begründet KEINEN materiellen Datenzugangs- oder
    Portabilitätsanspruch — das Ergebnis von `datenzugangTransparenzKonformArt9` ist vollständig
    invariant gegenüber `tatsaechlicherDatenzugangGewaehrt`. -/
theorem art9_kein_materieller_datenzugangsanspruch (f : DatenzugangAGBFall) (zugang : Bool) :
    datenzugangTransparenzKonformArt9 { f with tatsaechlicherDatenzugangGewaehrt := zugang } =
    datenzugangTransparenzKonformArt9 f := rfl

/-- Art. 9 Abs. 2 Buchst. d: Werden Daten zu nicht funktionsnotwendigen Zwecken (z. B.
    Monetarisierung, ErwG 34) an Dritte weitergegeben, müssen Zweck und Ablehnungsmöglichkeiten
    erläutert werden. -/
theorem art9_abs2_d_nicht_erforderliche_drittweitergabe :
    let basis : DatenzugangAGBFall :=
      { anbieterZugangErlaeutert := true
        nutzerZugangEigeneDatenErlaeutert := true
        nutzerZugangAggregierteDatenErlaeutert := true
        drittweitergabeVorhanden := true
        drittweitergabeFuerFunktionErforderlich := false
        drittweitergabeObErlaeutert := true
        zweckUndAblehnungErlaeutert := false
        tatsaechlicherDatenzugangGewaehrt := false }
    datenzugangTransparenzKonformArt9 basis = false ∧
    datenzugangTransparenzKonformArt9 { basis with zweckUndAblehnungErlaeutert := true } = true :=
  ⟨rfl, rfl⟩

/-- **Cross-Act-Brücke P2B Art. 9 vs. DMA Art. 6 Abs. 10 & Data Act Art. 4:**
    Ein Anbieter, der seinen gewerblichen Nutzern *keinerlei* Datenzugang gewährt, erfüllt Art. 9
    P2B vollständig, sobald er dieses Fehlen in den AGB offenlegt — während DMA Art. 6 Abs. 10
    (`DMA.Pflicht.datenzugangGewerblich`) für Torwächter-Plattformen und Data Act Art. 4 Abs. 1
    (`DataAct.indirekterZugangAnspruch`) für vernetzte Produkte und verbundene Dienste echte
    materielle Datenzugangsansprüche gewähren. -/
theorem p2b_art9_vs_dma_und_dataact_datenzugang
    (lDA : DataAct.LesartArt7Abs1Uabs2) :
    let p2bOhneZugang : DatenzugangAGBFall :=
      { anbieterZugangErlaeutert := true
        nutzerZugangEigeneDatenErlaeutert := true
        nutzerZugangAggregierteDatenErlaeutert := true
        drittweitergabeVorhanden := false
        drittweitergabeFuerFunktionErforderlich := false
        drittweitergabeObErlaeutert := true
        zweckUndAblehnungErlaeutert := false
        tatsaechlicherDatenzugangGewaehrt := false }
    let dataActAnfrage : DataAct.IndirekterZugangAnfrage :=
      { stichtag := 20260101
        imAnwendungsbereich := true
        kmu :=
          { groesse := .gross
            hatVerbundOberhalbSchwelle := false
            alsUnterauftragnehmerBeauftragt := false
            istVernetztesProdukt := false
            monateAlsMittleres := none
            monateSeitInverkehrbringen := none }
        direkterZugangMoeglich := false
        ohneWeiteresVerfuegbar := some true
        sicherheitsbeschraenkungVereinbart := false
        sicherheitsRisikoErheblich := some false
        geheimnisLage := .nichtBetroffen
        personenbezogenFremdePerson := false
        dsgvoRechtsgrundlage := none }
    datenzugangTransparenzKonformArt9 p2bOhneZugang = true ∧
    DMA.Pflicht.datenzugangGewerblich.artikel = 6 ∧
    DMA.Pflicht.datenzugangGewerblich.absatz = 10 ∧
    DataAct.indirekterZugangAnspruch lDA dataActAnfrage = .ja := by
  cases lDA <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-! ## Art. 10: Meistbegünstigungsklauseln (MFN / Preisparität) und Cross-Act-Brücke zu DMA Art. 5 Abs. 3 -/

/-- Sachverhalt zur Prüfung einer Beschränkung günstigerer Bedingungen über andere Kanäle
    (Art. 10 Abs. 1–2). -/
structure MeistbeguenstigungFall where
  /-- Beschränkt der Anbieter andere Vertriebskanäle des gewerblichen Nutzers? -/
  beschraenktAndereKanaele : Bool
  /-- Betroffene Vertriebskanäle (für die Brücke zu Art. 5 Abs. 3 DMA). -/
  betroffeneKanaele : List DMA.Kanal
  /-- Sind die wichtigsten wirtschaftlichen, geschäftlichen oder rechtlichen Gründe in den AGB
      angegeben? -/
  wichtigsteGruendeInAGB : Bool
  /-- Sind diese Gründe zusätzlich öffentlich leicht verfügbar gemacht? -/
  oeffentlichLeichtVerfuegbar : Bool
deriving DecidableEq, Repr

/-- Erfüllt der Anbieter die Transparenzpflicht des Art. 10 Abs. 1 P2B-VO? -/
def meistbeguenstigungKonformArt10 (f : MeistbeguenstigungFall) : Bool :=
  if !f.beschraenktAndereKanaele then true
  else f.wichtigsteGruendeInAGB && f.oeffentlichLeichtVerfuegbar

/-- Art. 10 Abs. 1 erfordert kumulativ Angabe in den AGB UND öffentliche leichte Verfügbarkeit. -/
theorem art10_nur_in_agb_ohne_oeffentlichkeit_verstoss :
    meistbeguenstigungKonformArt10
      { beschraenktAndereKanaele := true
        betroffeneKanaele := [.eigenerOnlineVertrieb]
        wichtigsteGruendeInAGB := true
        oeffentlichLeichtVerfuegbar := false } = false := rfl

/-- **Cross-Act-Brücke P2B Art. 10 vs. DMA Art. 5 Abs. 3 (`EuLawLean.DMA.art5_3_verboten`):**
    Eine enge oder weite Online-Preisparitätsklausel, deren wichtigste Gründe in den AGB angegeben
    und öffentlich leicht verfügbar sind, erfüllt Art. 10 Abs. 1 P2B (`true`), ist aber für einen
    DMA-Torwächter nach Art. 5 Abs. 3 DMA (`DMA.art5_3_verboten`) strikt verboten (`.ja`) — ein
    Verbot, das Art. 10 Abs. 2 P2B ausdrücklich unberührt lässt! -/
theorem p2b_art10_vs_dma_art5_abs3_divergenz :
    let weiteMfn : MeistbeguenstigungFall :=
      { beschraenktAndereKanaele := true
        betroffeneKanaele := [.vermittlungDritter, .eigenerOnlineVertrieb]
        wichtigsteGruendeInAGB := true
        oeffentlichLeichtVerfuegbar := true }
    let engeMfn : MeistbeguenstigungFall :=
      { weiteMfn with betroffeneKanaele := [.eigenerOnlineVertrieb] }
    meistbeguenstigungKonformArt10 weiteMfn = true ∧
    DMA.art5_3_verboten weiteMfn.betroffeneKanaele = .ja ∧
    meistbeguenstigungKonformArt10 engeMfn = true ∧
    DMA.art5_3_verboten engeMfn.betroffeneKanaele = .ja :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ## Systematische Reichweite der Nichtigkeitsfolge (Art. 3 Abs. 3 vs. Art. 5–10) -/

/-- Übersicht über die materielle P2B-Normengruppe einer AGB-Pflichtverletzung zur Prüfung, ob die
    unmittelbare Unions-Nichtigkeitsfolge des Art. 3 Abs. 3 eingreift. -/
inductive AgbPflichtNorm where
  | art3Abs1
  | art3Abs2
  | art5Ranking
  | art6Nebenwaren
  | art7Differenzierung
  | art8BesondereKlauseln
  | art9Datenzugang
  | art10Meistbeguenstigung
deriving DecidableEq, Repr

/-- Ordnet Art. 3 Abs. 3 P2B-VO unmittelbar die unionsrechtliche Nichtigkeit (*erga omnes* /
    *ex tunc*) an? Der Wortlaut von Art. 3 Abs. 3 erfasst ausschließlich Verstöße gegen
    Art. 3 Abs. 1 und Art. 3 Abs. 2 — für Art. 5–10 verbleibt es bei Art. 14/15 und nationalem
    Zivilrecht (vorbehaltlich mittelbarer Verletzung von Art. 3 Abs. 2 bei rückwirkender Änderung
    nach Art. 8 Buchst. a). -/
def unmittelbareArt3Abs3Nichtigkeit : AgbPflichtNorm → Bool
  | .art3Abs1 | .art3Abs2 => true
  | .art5Ranking | .art6Nebenwaren | .art7Differenzierung
  | .art8BesondereKlauseln | .art9Datenzugang | .art10Meistbeguenstigung => false

theorem art3_abs3_nichtigkeit_nur_fuer_art3 (n : AgbPflichtNorm) :
    unmittelbareArt3Abs3Nichtigkeit n = true ↔ (n = .art3Abs1 ∨ n = .art3Abs2) := by
  cases n <;> simp [unmittelbareArt3Abs3Nichtigkeit]

end EuLawLean.P2B
