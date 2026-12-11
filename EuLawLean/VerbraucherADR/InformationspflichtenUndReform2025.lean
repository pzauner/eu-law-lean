import EuLawLean.VerbraucherADR.GeltungVerfahrenUndQualitaet

/-!
# Verbraucher-ADR-Richtlinie: Informationspflichten, Reform 2025 und ODR-Einstellung (Art. 5 Abs. 8–9, Art. 7, Art. 13–21, 24 RL 2013/11/EU i. d. F. RL (EU) 2025/2647 × VO (EU) 2024/3228)

Rechtsakte und Fassungen:
* **Richtlinie 2013/11/EU** — Erstfassung (`32013L0011`, ABl. L 165 vom 18. 6. 2013, S. 63; geltend
  bis 19. 9. 2028) und konsolidierte Fassung vom 20. 9. 2028 (`02013L0011-20280920`).
* **ADR-Modernisierungsrichtlinie (EU) 2025/2647** vom 16. Dezember 2025 (`32025L2647`, ABl. L,
  2025/2647, 30. 12. 2025; Umsetzung bis 20. 3. 2028, Anwendung ab 20. 9. 2028).
* **ODR-Aufhebungsverordnung (EU) 2024/3228** vom 19. Dezember 2024 (`32024R3228`, ABl. L,
  2024/3228, 30. 12. 2024; Inkrafttreten 19. 1. 2025, Beschwerdeschluss 20. 3. 2025, Aufhebung der
  VO (EU) Nr. 524/2013 und Datenlöschung am 20. 7. 2025).

Quellen-, Sprach- und Strukturhinweise (streng anhand `32013L0011`, `02013L0011-20280920`,
`32025L2647` und `32024R3228`, DE/EN/FR geprüft):
* **Wegfall der Dauerhaften-Datenträger-Pflicht in Art. 13 Abs. 3 n. F. (DE/EN/FR übereinstimmend):**
  In der Erstfassung `32013L0011` verpflichtete Art. 13 Abs. 3 den Unternehmer nach gescheiterter
  direkter Beschwerde, dem Verbraucher (1) die AS-Informationen nach Abs. 1 bereitzustellen, (2)
  anzugeben, ob er die AS-Stelle nutzen wird, und (3) diese Informationen „auf Papier oder einem
  anderen dauerhaften Datenträger“ zu liefern. Art. 1 Nr. 7 Buchst. b RL (EU) 2025/2647 streicht
  in DE, EN und FR **sowohl** die Teilnahmebereitschaftserklärung (erklärt in ErwG 30 durch die
  neue Antwortpflicht nach Art. 5 Abs. 9) **als auch** den gesamten Satz 2 zur Formpflicht
  (Papier / dauerhafter Datenträger) — ohne jegliche Begründung in ErwG 30! Ab 20. 9. 2028 genügt
  unionsrechtlich (vorbehaltlich strengerer nationaler Regeln nach Art. 2 Abs. 3) jede formlose
  Mitteilung.
* **Strukturumbau des Art. 13 Abs. 2 n. F. (DE/EN/FR):** Während Art. 13 Abs. 2 a. F. das Gebot
  „in klarer, verständlicher und leicht zugänglicher Weise“ auf Website *und* AGB erstreckte,
  ordnet Art. 13 Abs. 2 n. F. die verschärfte Qualitätsanforderung („in klarer, hervorgehobener,
  verständlicher und leicht zugänglicher Weise“) grammatikalisch nur noch Buchst. a (Website) zu
  und streicht in Buchst. b das Wort „gegebenenfalls“ (EN „if applicable“, FR „le cas échéant“).
  Nach **EuGH, Urteil vom 25. 6. 2020, Rs. C-380/19** (*Bundesverband der Verbraucherzentralen /
  Deutsche Apotheker- und Ärztebank*, `ECLI:EU:C:2020:498`) muss ein Unternehmer, der AGB auf seiner
  Website zugänglich macht, die Art.-13-Informationen **in diesen AGB selbst** aufführen — selbst
  wenn über die Website keine Verträge geschlossen werden.
* **Antwortpflicht binnen 20 Arbeitstagen (Art. 5 Abs. 8–9 n. F.) — Begrenzung auf EU-Unternehmer
  und fehlende EU-Mindestsanktion:** Art. 5 Abs. 9 UAbs. 1 erfasst ausdrücklich nur „in ihrem
  Hoheitsgebiet niedergelassene Unternehmer“ — nicht die neu einbezogenen Drittlandunternehmer
  (Art. 5 Abs. 1a erfordert ohnehin ein gemeinsames Ersuchen). Die Frist beträgt höchstens **20
  Arbeitstage** (Verlängerung bei komplexen Streitigkeiten oder außergewöhnlichen Umständen bis
  maximal **30 Arbeitstage**). Schweigen berechtigt die AS-Stelle lediglich zur Fallschließung;
  weitere Folgen bleiben rein nationalem Recht überlassen (Art. 5 Abs. 9 UAbs. 2 Satz 3), und
  Art. 21 (`Sanktionen`) wurde nicht um Art. 5 Abs. 9 ergänzt.
* **Zeitparadox des digitalen Kommissionsinstruments (Art. 20 Abs. 8 vs. Art. 24 Abs. 4 n. F.):**
  Art. 20 Abs. 8 verpflichtet die Kommission bis **20. April 2026**, ein interaktives digitales
  Instrument zu entwickeln, das u. a. „die Liste der gemäß Artikel 24 Absatz 4 gemeldeten
  AS-Kontaktstellen“ enthält — obwohl die Mitgliedstaaten diese AS-Kontaktstellen gemäß Art. 24
  Abs. 4 erst bis **20. März 2028** (23 Monate später!) melden müssen und Art. 14 n. F. erst ab
  **20. September 2028** anzuwenden ist. Zwischen der Einstellung der OS-Plattform (**20. Juli
  2025**) und dem Start des Kommissionsinstruments (**20. April 2026**) liegen zudem 9 Monate,
  bis zur Anwendung der Nachfolge-Kontaktstellen nach Art. 14 n. F. (ErwG 35) sogar 38 Monate.

Lesarten:
* `LesartArt13Abs3NichtVerpflichteterUnternehmer`: Zur Reichweite des Art. 13 Abs. 3 bei einem
  Unternehmer, der weder gesetzlich noch vertraglich zur AS-Teilnahme verpflichtet ist:
  - `.wortlautVerweisAufAbs1NurVerpflichtete`: Strenge Anknüpfung an „die Informationen gemäß
    Absatz 1“ (der nach Abs. 1 Satz 1 unter dem Vorbehalt „sofern diese Unternehmer sich
    verpflichten oder verpflichtet sind“ steht) — nach Wegfall der Teilnahmebereitschaftserklärung
    ab 20. 9. 2028 besonders markant!
  - `.teleologischAlleUnternehmerNachStreitentstehung`: Weite Auslegung, wonach jeder in der EU
    niedergelassene Unternehmer nach Scheitern einer direkten Verbraucherbeschwerde die sachlich
    zuständige AS-Stelle nennen muss.

Modelliert:
* **Art. 13 Abs. 1–3 (`32013L0011` vs. `02013L0011-20280920`) & EuGH C-380/19:** Vorvertragliche
  Website- und AGB-Informationspflicht (inkl. C-380/19-Anforderung bei online bereitgestellten AGB
  ohne Online-Vertragsschluss), nachvertragliche Streit-Informationspflicht mit Wegfall der
  Teilnahmebereitschaftserklärung und der Dauerhaften-Datenträger-Pflicht ab `20280920` sowie
  Lesartendivergenz bei nicht verpflichteten Unternehmern.
* **Art. 5 Abs. 8–9 n. F. (`02013L0011-20280920`):** Einladungspflicht der AS-Stelle,
  20- bzw. 30-Arbeitstage-Antwortpflicht für EU-Unternehmer mit den drei Ausnahmen (Abs. 9 UAbs. 3
  Buchst. a–c), Nichterfassung von Drittlandunternehmern und Schweigensfolgen.
* **Art. 7 Abs. 2, Art. 14, Art. 18–20, Art. 24 Abs. 4:** Umstellung von jährlichen auf
  zweijährliche Tätigkeitsberichte (`Art. 7 Abs. 2`), AS-Kontaktstellen für grenzübergreifende
  Streitigkeiten (Wohnsitz- und Niederlassungsprinzip gegen Forum-Shopping, Art. 14 Abs. 3, ErwG 36),
  3-Monats-Streichungsfrist bei Qualitätsmängeln (`Art. 20 Abs. 2 UAbs. 4`), 4-Jahres-Bericht
  (`Art. 20 Abs. 6`) und Terminparadox `20260420` vs. `20280320` (`Art. 20 Abs. 8` vs. `Art. 24 Abs. 4`).
* **VO (EU) 2024/3228 (`32024R3228`):** Dreiphasige Abwicklung der OS-Plattform (`20250119`,
  `20250320`, `20250720`), Ende der ODR-Linkpflicht nach Art. 14 VO (EU) Nr. 524/2013 sowie
  fortbestehende Altverweise in Richtlinien bis `20280919`.

Nicht modelliert:
* Mitgliedstaatliche Sanktionshöhen für Verstöße gegen Art. 13 (Art. 21) oder nationale Folgen
  einer Nichtbeantwortung nach Art. 5 Abs. 9 UAbs. 2 Satz 3.
* Technische Schnittstellen des interaktiven Kommissionsinstruments und der maschinellen
  Übersetzungsfunktion nach Art. 20 Abs. 8.
-/

namespace EuLawLean.VerbraucherADR

open EuLawLean

/-! ## Wörtliche Zitate (`32013L0011`, `02013L0011-20280920`, `32025L2647`, `32024R3228`) -/

def art5_8_9_neu : Zitat := zitat "02013L0011-20280920" "Art. 5 Abs. 8–9"
  "(8) Die Mitgliedstaaten sorgen dafür, dass eine zuständige AS-Stelle, sofern sie beschließt, \
  eine Verbraucherbeschwerde gemäß ihren Verfahrensregeln zu prüfen, Kontakt zu dem betreffenden \
  Unternehmer aufnimmt und ihn zur Teilnahme am AS-Verfahren einlädt, unabhängig davon, ob die \
  Teilnahme dieses Unternehmers verpflichtend ist oder nicht. (9) Die Mitgliedstaaten sorgen dafür, \
  dass in ihrem Hoheitsgebiet niedergelassene Unternehmer, die von einer zuständigen AS-Stelle \
  kontaktiert werden, diese AS-Stelle darüber informieren, ob sie mit der Teilnahme an dem \
  vorgeschlagenen AS-Verfahren einverstanden sind. Der Unternehmer antwortet der AS-Stelle \
  innerhalb einer angemessenen Frist, die 20 Arbeitstage nicht überschreiten darf. Bei komplexen \
  Streitigkeiten oder unter außergewöhnlichen Umständen kann die betreffende AS-Stelle diese \
  Frist verlängern, die in keinem Fall 30 Arbeitstage überschreiten darf. Die AS-Stelle \
  unterrichtet den Verbraucher über die Verlängerung der Frist, sofern anwendbar. Antwortet der \
  Unternehmer nicht innerhalb der in Unterabsatz 1 festgelegten Frist, kann die AS-Stelle davon \
  ausgehen, dass der Unternehmer die Teilnahme am AS-Verfahren abgelehnt hat und den Fall \
  schließen. Die AS-Stelle informiert den Verbraucher entsprechend. Die Folgen der \
  Nichtbeantwortung werden in nationalen Rechtsvorschriften festgelegt."

def art5_9_ausnahmen_neu : Zitat := zitat "02013L0011-20280920" "Art. 5 Abs. 9 UAbs. 3"
  "Die Antwortpflicht gemäß Unterabsatz 1 gilt nicht in folgenden Fällen: a) der Unternehmer ist \
  zur Teilnahme am AS-Verfahren verpflichtet; b) bei der AS können Ergebnissen erzielt werden, \
  ohne dass der Unternehmer der Teilnahme am AS-Verfahren zustimmt; oder c) der Unternehmer hat \
  sich bereits vertraglich verpflichtet, AS-Stellen zur Beilegung von Streitigkeiten mit \
  Verbrauchern einzuschalten."

def art7_2_alt : Zitat := zitat "32013L0011" "Art. 7 Abs. 2"
  "(2) Die Mitgliedstaaten sorgen dafür, dass AS-Stellen auf ihren Websites, auf Anfrage auf \
  einem dauerhaften Datenträger sowie auf jede andere Weise, die sie für geeignet halten, \
  jährliche Tätigkeitsberichte öffentlich zugänglich machen."

def art7_2_neu : Zitat := zitat "02013L0011-20280920" "Art. 7 Abs. 2"
  "(2) Die Mitgliedstaaten sorgen dafür, dass die AS-Stellen mindestens alle zwei Jahre \
  Tätigkeitsberichte auf ihren Websites öffentlich zugänglich machen."

def art13_1_3_alt : Zitat := zitat "32013L0011" "Art. 13 Abs. 1–3"
  "(1) Die Mitgliedstaaten sorgen dafür, dass in ihrem Hoheitsgebiet niedergelassene Unternehmer \
  die Verbraucher über die AS-Stelle oder AS-Stellen in Kenntnis setzen, von der/denen diese \
  Unternehmer erfasst werden, sofern diese Unternehmer sich verpflichten oder verpflichtet sind, \
  diese Stellen zur Beilegung von Streitigkeiten mit Verbrauchern einzuschalten. Zu dieser \
  Information gehört die Website-Adresse der betreffenden AS-Stelle oder AS-Stellen. (2) Die in \
  Absatz 1 genannten Informationen werden auf der Website des Unternehmers — soweit vorhanden — \
  und gegebenenfalls in den allgemeinen Geschäftsbedingungen für Kauf- oder Dienstleistungsverträge \
  zwischen dem Unternehmer und einem Verbraucher in klarer, verständlicher und leicht zugänglicher \
  Weise aufgeführt. (3) Die Mitgliedstaaten sorgen dafür, dass in den Fällen, in denen eine \
  Streitigkeit zwischen einem Verbraucher und einem in ihrem Hoheitsgebiet niedergelassenen \
  Unternehmer im Anschluss an das direkte Einreichen einer Beschwerde durch den Verbraucher beim \
  Unternehmer nicht beigelegt werden konnte, der Unternehmer dem Verbraucher die Informationen \
  gemäß Absatz 1 bereitstellt und dabei angibt, ob er die einschlägigen AS-Stellen zur Beilegung \
  der Streitigkeit nutzen wird. Diese Informationen werden auf Papier oder einem anderen \
  dauerhaften Datenträger bereitgestellt."

def art13_2_3_neu : Zitat := zitat "02013L0011-20280920" "Art. 13 Abs. 2–3"
  "(2) Die in Absatz 1 genannten Informationen werden an folgenden Stellen aufgeführt: a) auf der \
  Website des Unternehmers — soweit vorhanden — in klarer, hervorgehobener, verständlicher und \
  leicht zugänglicher Weise, b) in den allgemeinen Geschäftsbedingungen für Kauf- oder \
  Dienstleistungsverträge zwischen dem Unternehmer und einem Verbraucher. (3) Die Mitgliedstaaten \
  sorgen dafür, dass in den Fällen, in denen eine Streitigkeit zwischen einem Verbraucher und \
  einem in ihren Hoheitsgebieten niedergelassenen Unternehmer im Anschluss an das direkte \
  Einreichen einer Beschwerde durch den Verbraucher beim Unternehmer nicht beigelegt werden \
  konnte, der Unternehmer verpflichtet ist, dem Verbraucher die Informationen gemäß Absatz 1 \
  bereitzustellen."

def erwg30_reform2025_art13Abs3 : Zitat := zitat "32025L2647" "ErwG 30"
  "Die bestehende Verpflichtung des Unternehmers, in Fällen, in denen eine Streitigkeit im \
  Anschluss an eine Beschwerde eines Verbrauchers nicht beigelegt werden konnte, anzugeben, ob \
  der Unternehmer beabsichtigt, die einschlägigen AS-Stellen zur Beilegung dieser Streitigkeit zu \
  nutzen, sollte aufgehoben werden, da dies bereits von der Verpflichtung des Unternehmers \
  abgedeckt wird, die AS-Stelle darüber zu informieren, ob der Unternehmer beabsichtigt, am \
  AS-Verfahren zu teilzunehmen."

def art14_1_3_neu : Zitat := zitat "02013L0011-20280920" "Art. 14 Abs. 1–3"
  "(1) Die Mitgliedstaaten sorgen dafür, dass Verbraucher und Unternehmer bei grenzübergreifenden \
  Streitigkeiten Unterstützung erhalten können, um ihren Zugang zu der bzw. den für ihre \
  grenzübergreifende Streitigkeit zuständigen AS-Stelle(n) zu erleichtern. (2) Jeder \
  Mitgliedstaat benennt eine AS-Kontaktstelle, die für die in Absatz 1 genannte Aufgabe zuständig \
  ist. Die Mitgliedstaaten übertragen die Zuständigkeit für den Betrieb der AS-Kontaktstellen \
  ihrem dem Netzwerk der Europäischen Verbraucherzentren angeschlossenen Zentrum oder, falls dies \
  nicht möglich ist, Verbraucherverbänden oder einer anderen Einrichtung, die im Bereich des \
  Verbraucherschutzes tätig ist. (3) Wenn Verbraucher bei grenzübergreifenden Streitigkeiten um \
  Unterstützung ersuchen, nutzen sie die AS-Kontaktstelle am Ort ihres Wohnsitzes und Unternehmer \
  die AS-Kontaktstelle am Ort ihrer Niederlassung."

def art20_2_uabs4 : Zitat := zitat "32013L0011" "Art. 20 Abs. 2 UAbs. 4"
  "Erfüllt die Streitbeilegungsstelle nach Ablauf einer Frist von drei Monaten immer noch nicht \
  die Anforderungen gemäß Absatz 1 dieses Artikels, so streicht die zuständige Behörde die \
  Streitbeilegungsstelle von der in Unterabsatz 1 dieses Absatzes genannten Liste."

def art20_6_8_neu : Zitat := zitat "02013L0011-20280920" "Art. 20 Abs. 6 und Abs. 8"
  "Bis zum 9. Juli 2018 und danach alle vier Jahre bis zum 1. November veröffentlicht jede \
  zuständige Behörde einen Bericht über die Entwicklung und die Arbeitsweise von AS-Stellen und \
  übermittelt ihn der Kommission."

def art20_8_instrument_neu : Zitat := zitat "02013L0011-20280920" "Art. 20 Abs. 8"
  "Bis zum 20. April 2026 entwickelt die Kommission ein benutzerfreundliches digitales \
  interaktives Instrument, das Informationen über den Rechtsschutz für Verbraucher, einschließlich \
  Informationen über die Nutzung der AS im grenzübergreifenden Kontext, sowie Links zu \
  Informationen über Verbraucherrechte bietet. Dieses Instrument enthält auch die in Absatz 4 des \
  vorliegenden Artikels genannte Liste der AS-Stellen und die Liste der gemäß Artikel 24 Absatz 4 \
  gemeldeten AS-Kontaktstellen und enthält Links zu ihren Websites."

def art21_sanktionen : Zitat := zitat "02013L0011-20280920" "Art. 21"
  "Die Mitgliedstaaten legen fest, welche Sanktionen bei einem Verstoß gegen die insbesondere \
  gemäß Artikel 13 erlassenen nationalen Vorschriften zu verhängen sind, und treffen die zu deren \
  Durchsetzung erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein."

def art24_4_neu : Zitat := zitat "02013L0011-20280920" "Art. 24 Abs. 4"
  "Die Mitgliedstaaten teilen der Kommission bis zum 20. März 2028 die Namen und Kontaktdaten der \
  gemäß Artikel 14 Absatz 2 benannten AS-Kontaktstellen mit."

def odr_aufhebung_art1 : Zitat := zitat "32024R3228" "Art. 1"
  "Die Verordnung (EU) Nr. 524/2013 wird mit Wirkung vom 20. Juli 2025 aufgehoben."

def odr_aufhebung_art2 : Zitat := zitat "32024R3228" "Art. 2 Abs. 1–4"
  "(1) Die Europäische Plattform für Online-Streitbeilegung (im folgenden „OS-Plattform“) wird \
  eingestellt. (2) Die Einreichung von Beschwerden auf der OS-Plattform wird am 20. März 2025 \
  eingestellt. (3) Die Kommission unterrichtet die Nutzer der OS-Plattform mit laufenden Fällen \
  bis zum 20. März 2025 über die Einstellung der OS-Plattform und bietet diesen Nutzern auf Wunsch \
  Unterstützung beim Abruf von Daten zu ihren Fällen an, zu denen sie Zugang haben. (4) Spätestens \
  ab dem 20. Juli 2025 werden alle Informationen, einschließlich personenbezogener Daten im \
  Zusammenhang mit Fällen, auf der OS-Plattform gelöscht."

def odr_aufhebung_erwg8 : Zitat := zitat "32024R3228" "ErwG 8"
  "Die Richtlinien (EU) 2015/2302 (8), (EU) 2019/2161 (9) und (EU) 2020/1828 (10) des Europäischen \
  Parlaments und des Rates enthalten auch Verweise auf die Verordnung (EU) Nr. 524/2013. Es ist \
  beabsichtigt, dass die genannten Richtlinien durch einen getrennten Rechtsakt geändert werden"

/-! ## Unternehmer-Informationspflichten (Art. 13 RL 2013/11/EU & EuGH C-380/19) -/

/-- Niederlassungsort des Unternehmers (relevant für Art. 13 und Art. 5 Abs. 9!). -/
inductive UnternehmerNiederlassung where
  | euMitgliedstaat (ms : Mitgliedstaat)
  | drittstaat
deriving DecidableEq, Repr

/-- Ist der Unternehmer in einem EU-Mitgliedstaat niedergelassen? -/
def istInEuNiedergelassen : UnternehmerNiederlassung → Bool
  | .euMitgliedstaat _ => true
  | .drittstaat => false

/-- Sachverhalt zur vorvertraglichen Unternehmer-Informationspflicht nach Art. 13 Abs. 1–2
    einschließlich EuGH, Urteil vom 25. 6. 2020, Rs. C-380/19 (*Deutsche Apotheker- und
    Ärztebank*, `ECLI:EU:C:2020:498`). -/
structure InfoPflichtArt13Abs1Und2Anfrage where
  niederlassung : UnternehmerNiederlassung
  /-- Art. 13 Abs. 1: Hat sich der Unternehmer verpflichtet oder ist er verpflichtet, AS-Stellen
      einzuschalten? -/
  verpflichtetOderSelbstverpflichtet : Bool
  /-- Unterhält der Unternehmer eine Website? -/
  hatWebsite : Bool
  /-- Stellt der Unternehmer AGB für Verbraucherverträge bereit (einschließlich bloß auf der
      Website abrufbarer AGB ohne Online-Vertragsschluss, EuGH C-380/19!)? -/
  verwendetOderStelltAgbAufWebsiteBereit : Bool
  /-- Ist die AS-Information inkl. Website-Adresse auf der Website klar, verständlich und leicht
      zugänglich aufgeführt (ab 20. 9. 2028 zusätzlich: *hervorgehoben*)? -/
  infoAufWebsiteKlarVerstaendlichZugaenglich : Bool
  /-- Neu ab 20. 9. 2028 (Art. 13 Abs. 2 Buchst. a): Ist die Angabe auf der Website zusätzlich
      *hervorgehoben* (`prominent`)? -/
  infoAufWebsiteHervorgehoben : Bool
  /-- EuGH C-380/19: Ist die AS-Information unmittelbar **in den AGB selbst** enthalten (bloße
      Nennung an anderer Stelle der Website oder in einem separaten Dokument nach Vertragsschluss
      genügt nicht!)? -/
  infoUnmittelbarInAgb : Bool
deriving DecidableEq, Repr

/-- **Art. 13 Abs. 1–2 i. V. m. EuGH C-380/19:** Besteht eine vorvertragliche AS-Informationspflicht
    (Website/AGB)? Gilt nur für in der EU niedergelassene Unternehmer, die sich verpflichten oder
    verpflichtet sind. -/
def hatVorvertraglicheInfoPflichtArt13Abs1 (n : UnternehmerNiederlassung)
    (verpflichtetOderSelbstverpflichtet : Bool) : Bool :=
  istInEuNiedergelassen n && verpflichtetOderSelbstverpflichtet

/-- **Art. 13 Abs. 1–2 i. V. m. EuGH C-380/19:** Erfüllt der Unternehmer seine vorvertragliche
    Informationspflicht unter dem jeweiligen `stand` (`erstfassung2013` vs. `modernisiert2025Ab20280920`)? -/
def vorvertraglicheInfoPflichtErfuelltArt13Abs1Und2 (stand : AdrRechtsstand)
    (a : InfoPflichtArt13Abs1Und2Anfrage) : Bool :=
  if !hatVorvertraglicheInfoPflichtArt13Abs1 a.niederlassung a.verpflichtetOderSelbstverpflichtet then
    true
  else
    let websiteOk :=
      !a.hatWebsite ||
        (a.infoAufWebsiteKlarVerstaendlichZugaenglich &&
          match stand with
          | .erstfassung2013 => true
          | .modernisiert2025Ab20280920 => a.infoAufWebsiteHervorgehoben)
    let agbOk :=
      !a.verwendetOderStelltAgbAufWebsiteBereit || a.infoUnmittelbarInAgb
    websiteOk && agbOk

/-- Lesarten zur persönlichen Reichweite des **Art. 13 Abs. 3** (nachvertragliche
    Informationspflicht nach gescheiterter direkter Verbraucherbeschwerde) bei einem *nicht*
    verpflichteten Unternehmer. -/
inductive LesartArt13Abs3NichtVerpflichteterUnternehmer where
  /-- Strenge Wortlautlesart: „Informationen gemäß Absatz 1“ übernimmt den Vorbehalt aus Abs. 1
      Satz 1 („sofern diese Unternehmer sich verpflichten oder verpflichtet sind“), sodass ein
      nicht verpflichteter Unternehmer jedenfalls ab 20. 9. 2028 (nach Streichung der
      Teilnahmebereitschaftserklärung!) keine Pflicht nach Abs. 3 trägt. -/
  | wortlautVerweisAufAbs1NurVerpflichtete
  /-- Teleologische Lesart: Jeder in der EU niedergelassene Unternehmer muss nach erfolgloser
      direkter Beschwerde über die sachlich zuständige AS-Stelle informieren. -/
  | teleologischAlleUnternehmerNachStreitentstehung
deriving DecidableEq, Repr

/-- Sachverhalt zur nachvertraglichen Informationspflicht nach gescheiterter Beschwerde
    (Art. 13 Abs. 3). -/
structure NachStreitInfoAnfrageArt13Abs3 where
  niederlassung : UnternehmerNiederlassung
  direkteBeschwerdeNichtBeigelegt : Bool
  verpflichtetOderSelbstverpflichtet : Bool
  asStellenInfoMitWebsiteBereitgestellt : Bool
  /-- Nur bis 19. 9. 2028 Pflicht: Angabe, ob der Unternehmer die AS-Stelle nutzen wird. -/
  teilnahmeBereitschaftErklaert : Bool
  /-- Nur bis 19. 9. 2028 unionsrechtliche Pflicht (durch RL (EU) 2025/2647 ohne Begründung in
      ErwG 30 gestrichen!): Bereitstellung auf Papier oder einem anderen dauerhaften Datenträger. -/
  aufPapierOderDauerhaftemDatentraeger : Bool
deriving DecidableEq, Repr

/-- **Art. 13 Abs. 3 (`32013L0011` vs. `02013L0011-20280920`):** Erfüllt der Unternehmer nach
    gescheiterter direkter Beschwerde seine unionsrechtliche Informationspflicht?
    Zeigt exakt den zweifachen Pflichtenabbau durch Art. 1 Nr. 7 Buchst. b RL (EU) 2025/2647:
    1. Wegfall der Teilnahmebereitschaftserklärung (begründet in ErwG 30).
    2. Wegfall der Pflicht zur Textform/dauerhaftem Datenträger (in ErwG 30 unerwähnt!). -/
def nachStreitInfoErfuelltArt13Abs3 (stand : AdrRechtsstand)
    (l : LesartArt13Abs3NichtVerpflichteterUnternehmer)
    (a : NachStreitInfoAnfrageArt13Abs3) : Bool :=
  if !istInEuNiedergelassen a.niederlassung || !a.direkteBeschwerdeNichtBeigelegt then
    true
  else
    let pflichtig : Bool :=
      match l with
      | .wortlautVerweisAufAbs1NurVerpflichtete => a.verpflichtetOderSelbstverpflichtet
      | .teleologischAlleUnternehmerNachStreitentstehung => true
    if !pflichtig then
      true
    else
      match stand with
      | .erstfassung2013 =>
          a.asStellenInfoMitWebsiteBereitgestellt &&
          a.teilnahmeBereitschaftErklaert &&
          a.aufPapierOderDauerhaftemDatentraeger
      | .modernisiert2025Ab20280920 =>
          a.asStellenInfoMitWebsiteBereitgestellt

/-! ## Reform 2025: 20-Arbeitstage-Antwortpflicht (Art. 5 Abs. 8–9 n. F.) -/

/-- Regelantwortfrist des Unternehmers gegenüber der AS-Stelle nach Art. 5 Abs. 9 UAbs. 1 Satz 2:
    **20 Arbeitstage**. -/
def antwortFristRegelArbeitstageArt5Abs9 : Nat := 20

/-- Absolute Höchstfrist bei Verlängerung nach Art. 5 Abs. 9 UAbs. 1 Satz 3: **30 Arbeitstage**. -/
def antwortFristMaxArbeitstageArt5Abs9 : Nat := 30

/-- Ausnahmegründe, die die Antwortpflicht nach Art. 5 Abs. 9 UAbs. 3 Buchst. a–c entfallen lassen. -/
inductive AntwortPflichtAusnahmeArt5Abs9 where
  | keineAusnahme
  /-- Buchst. a: Gesetzliche oder sektorale Teilnahmepflicht des Unternehmers (z. B. PSD2 Art. 102). -/
  | gesetzlichZurTeilnahmeVerpflichtet
  /-- Buchst. b: AS-Stelle kann Ergebnis ohne Zustimmung des Unternehmers erzielen. -/
  | ergebnisOhneUnternehmerZustimmungMoeglich
  /-- Buchst. c: Unternehmer hat sich bereits vertraglich zur AS-Teilnahme verpflichtet. -/
  | vertraglichBereitsVerpflichtet
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Unternehmer-Antwortpflicht nach Art. 5 Abs. 9 n. F. (ab 20. 9. 2028). -/
structure AntwortPflichtAnfrageArt5Abs9 where
  niederlassung : UnternehmerNiederlassung
  vonZustaendigerAsStelleKontaktiert : Bool
  ausnahme : AntwortPflichtAusnahmeArt5Abs9
  hatGeantwortet : Bool
  arbeitstageBisAntwort : Nat
  /-- Hat die AS-Stelle die Frist wegen komplexer Streitigkeit oder außergewöhnlicher Umstände
      verlängert und den Verbraucher unterrichtet? -/
  fristVerlaengertUndVerbraucherInformiert : Bool
  komplexOderAussergewoehnlich : Option Bool
deriving DecidableEq, Repr

/-- **Art. 5 Abs. 9 UAbs. 1 und UAbs. 3:** Besteht überhaupt eine unionsrechtliche Antwortpflicht
    des Unternehmers?
    Wichtig: Drittlandunternehmer (`niederlassung = .drittstaat`) unterfallen Art. 5 Abs. 9 **nicht**
    (Wortlaut: „in ihrem Hoheitsgebiet niedergelassene Unternehmer“)! -/
def antwortPflichtBestehtArt5Abs9 (stand : AdrRechtsstand)
    (n : UnternehmerNiederlassung)
    (vonAsStelleKontaktiert : Bool)
    (ausnahme : AntwortPflichtAusnahmeArt5Abs9) : Bool :=
  match stand with
  | .erstfassung2013 => false
  | .modernisiert2025Ab20280920 =>
      istInEuNiedergelassen n && vonAsStelleKontaktiert && ausnahme == .keineAusnahme

/-- **Art. 5 Abs. 9 UAbs. 1–2:** Hat der antwortpflichtige Unternehmer die 20- bzw. 30-Arbeitstage-Frist
    gewahrt?
    * Keine Antwort oder `> 30` Arbeitstage → `.nein` (AS-Stelle darf Ablehnung annehmen und
      Fall schließen; weitere Sanktionen nur nach nationalem Recht).
    * `≤ 20` Arbeitstage → `.ja`.
    * `21..30` Arbeitstage → nur `.ja`, wenn Frist verlängert + Verbraucher informiert +
      `komplexOderAussergewoehnlich = some true` (bei `none` → `.offen`). -/
def antwortFristgerechtArt5Abs9 (stand : AdrRechtsstand)
    (a : AntwortPflichtAnfrageArt5Abs9) : Ergebnis :=
  if !antwortPflichtBestehtArt5Abs9 stand a.niederlassung a.vonZustaendigerAsStelleKontaktiert a.ausnahme then
    .ja
  else if !a.hatGeantwortet then
    .nein
  else if a.arbeitstageBisAntwort ≤ antwortFristRegelArbeitstageArt5Abs9 then
    .ja
  else if a.arbeitstageBisAntwort > antwortFristMaxArbeitstageArt5Abs9 then
    .nein
  else if !a.fristVerlaengertUndVerbraucherInformiert then
    .nein
  else
    vonOption a.komplexOderAussergewoehnlich

/-- **Art. 5 Abs. 9 UAbs. 2:** Darf die AS-Stelle bei fruchtlosem Fristablauf von einer Ablehnung
    ausgehen und den Fall schließen (unter Information des Verbrauchers)? -/
def fallSchliessungBeiSchweigenZulaessigArt5Abs9 (stand : AdrRechtsstand)
    (a : AntwortPflichtAnfrageArt5Abs9) : Bool :=
  antwortPflichtBestehtArt5Abs9 stand a.niederlassung a.vonZustaendigerAsStelleKontaktiert a.ausnahme &&
  !a.hatGeantwortet

/-! ## Tätigkeitsberichte, Kontaktstellen und Aufsicht (Art. 7 Abs. 2, Art. 14, Art. 20, Art. 24) -/

/-- Höchstintervall der öffentlichen Tätigkeitsberichte von AS-Stellen nach Art. 7 Abs. 2:
    `1` Jahr bis 19. 9. 2028 (`32013L0011`), `2` Jahre ab 20. 9. 2028 (`02013L0011-20280920`). -/
def taetigkeitsberichtIntervallJahreArt7Abs2 : AdrRechtsstand → Nat
  | .erstfassung2013 => 1
  | .modernisiert2025Ab20280920 => 2

/-- Heilungsfrist vor zwingender Streichung einer nicht mehr konformen AS-Stelle von der Liste
    (Art. 20 Abs. 2 UAbs. 4): **3 Monate**. -/
def streichungsFristMonateArt20Abs2 : Nat := 3

/-- Art. 20 Abs. 2 UAbs. 4: Muss die zuständige Behörde die AS-Stelle von der Liste streichen? -/
def streichungVonListeZwingendArt20Abs2 (anforderungenWeiterhinNichterfuellt : Bool)
    (monateSeitAufforderung : Nat) : Bool :=
  anforderungenWeiterhinNichterfuellt && monateSeitAufforderung > streichungsFristMonateArt20Abs2

/-- Art. 14 Abs. 3 n. F. (ErwG 36 RL (EU) 2025/2647): Zuständige AS-Kontaktstelle bei
    grenzübergreifenden Streitigkeiten (Verhinderung von Forum-Shopping). -/
def zustaendigeKontaktstelleArt14Abs3 (istVerbraucher : Bool)
    (verbraucherWohnsitzMS : Mitgliedstaat)
    (unternehmerNiederlassungMS : Mitgliedstaat) : Mitgliedstaat :=
  if istVerbraucher then verbraucherWohnsitzMS else unternehmerNiederlassungMS

/-- Stichtag für die Entwicklung des interaktiven digitalen Kommissionsinstruments mit
    Kontaktstellenliste nach Art. 20 Abs. 8 n. F.: **20. April 2026**. -/
def stichtagKommissionsInstrumentArt20Abs8 : DatumZahl := 20260420

/-- Stichtag für die Mitteilung der AS-Kontaktstellen durch die Mitgliedstaaten an die Kommission
    nach Art. 24 Abs. 4 n. F. (zugleich Umsetzungsfrist nach Art. 5 Abs. 1 UAbs. 1 RL (EU)
    2025/2647): **20. März 2028**. -/
def stichtagUmsetzungUndKontaktstellenMeldung2025 : DatumZahl := 20280320

/-! ## Einstellung der OS-Plattform und Aufhebung der ODR-VO (`VO (EU) 2024/3228`) -/

/-- Inkrafttreten der VO (EU) 2024/3228 (20. Tag nach ABl. 30. 12. 2024, Art. 5) und vorzeitige
    Streichung von CPC-Anhang Nr. 22 (Art. 3): **19. Januar 2025**. -/
def stichtagOdrAufhebungsVOInkrafttreten : DatumZahl := 20250119

/-- Einstellung der Einreichung neuer Beschwerden auf der OS-Plattform und Informationsfrist der
    Kommission für laufende Fälle (Art. 2 Abs. 2–3 VO (EU) 2024/3228): **20. März 2025**. -/
def stichtagOdrBeschwerdeSchluss : DatumZahl := 20250320

/-- Einstellung der OS-Plattform, Löschung aller Falldaten und vollständige Aufhebung der
    VO (EU) Nr. 524/2013 (Art. 1, Art. 2 Abs. 1 und 4 VO (EU) 2024/3228): **20. Juli 2025**. -/
def stichtagOdrAufhebungUndLoeschung : DatumZahl := 20250720

/-- Betriebs- und Abwicklungsphase der Europäischen OS-Plattform (VO (EU) 2024/3228). -/
inductive OdrPlattformPhase where
  /-- Bis 19. 3. 2025: Regulärer Betrieb; neue Beschwerden einreichbar; ODR-Linkpflicht nach
      Art. 14 VO (EU) Nr. 524/2013 gilt. -/
  | vollbetriebBis20250319
  /-- 20. 3. 2025 bis 19. 7. 2025: Keine neuen Beschwerden mehr (Art. 2 Abs. 2); reine
      Abwicklungs- und Datenabrufphase; VO (EU) Nr. 524/2013 formell noch nicht aufgehoben! -/
  | abwicklungsphaseOhneNeueBeschwerden
  /-- Ab 20. 7. 2025: OS-Plattform eingestellt, Falldaten gelöscht, VO (EU) Nr. 524/2013
      vollständig aufgehoben (Art. 1, Art. 2 Abs. 4); ODR-Linkpflicht nach Art. 14 entfällt. -/
  | eingestelltUndAufgehobenAb20250720
deriving DecidableEq, Repr

/-- Bestimmt die rechtliche Phase der OS-Plattform am Kalenderstichtag `stichtag : DatumZahl`. -/
def odrPlattformPhase (stichtag : DatumZahl) : OdrPlattformPhase :=
  if stichtag < stichtagOdrBeschwerdeSchluss then
    .vollbetriebBis20250319
  else if stichtag < stichtagOdrAufhebungUndLoeschung then
    .abwicklungsphaseOhneNeueBeschwerden
  else
    .eingestelltUndAufgehobenAb20250720

/-- Besteht am Kalenderstichtag `stichtag` noch die materielle ODR-Linkpflicht für
    Online-Unternehmer und Online-Marktplätze nach Art. 14 VO (EU) Nr. 524/2013?
    Endet mit Aufhebung der VO (EU) Nr. 524/2013 am **20. Juli 2025** (`stichtag < 20250720`) —
    während die Einreichung neuer Beschwerden bereits vier Monate früher (`20. 3. 2025`) endete! -/
def odrLinkPflichtArt14Vo524NochInKraft (stichtag : DatumZahl) : Bool :=
  stichtag < stichtagOdrAufhebungUndLoeschung

/-- Besteht am `stichtag` eine funktionsfähige Beschwerdeeinreichung auf der OS-Plattform? -/
def odrBeschwerdeEinreichungMoeglich (stichtag : DatumZahl) : Bool :=
  stichtag < stichtagOdrBeschwerdeSchluss

/-! ## Maschinell bewiesene Sätze und beidseitige Kanten -/

/-- **Art. 13 Abs. 1–3 (`32013L0011` vs. `02013L0011-20280920`) & EuGH C-380/19:**
    1. **EuGH C-380/19:** Stellt ein verpflichteter EU-Unternehmer AGB auf seiner Website bereit,
       genügt die bloße Angabe der AS-Stelle auf der Website *ohne* Aufnahme in die AGB selbst
       weder 2013 noch 2028 (`false`).
    2. **Art. 13 Abs. 2 Buchst. a n. F.:** Eine zwar klare/verständliche, aber nicht
       *hervorgehobene* Website-Angabe genügt 2013 (`true`), verstößt aber ab `20280920` (`false`).
    3. **Art. 13 Abs. 3 n. F. (Streichung der Dauerhaften-Datenträger-Pflicht):** Nach gescheiterter
       Beschwerde verstößt eine rein mündliche/flüchtige Mitteilung ohne Teilnahmebereitschafts-
       erklärung unter der Erstfassung 2013 (`false`), erfüllt ab `20280920` jedoch den geänderten
       Wortlaut des Art. 13 Abs. 3 (`true`)!
    4. **Lesartendivergenz bei nicht verpflichteten Unternehmern (Art. 13 Abs. 3):** Bei einem
       nicht verpflichteten Unternehmer ohne jegliche Auskunft nach gescheiterter Beschwerde liefert
       die Wortlautlesart `true` (keine Pflicht), die teleologische Lesart hingegen `false`! -/
theorem art13_informationspflichten_c380_19_und_reform_2025 :
    let fallC380_19 : InfoPflichtArt13Abs1Und2Anfrage :=
      { niederlassung := .euMitgliedstaat .DE
      , verpflichtetOderSelbstverpflichtet := true
      , hatWebsite := true
      , verwendetOderStelltAgbAufWebsiteBereit := true
      , infoAufWebsiteKlarVerstaendlichZugaenglich := true
      , infoAufWebsiteHervorgehoben := true
      , infoUnmittelbarInAgb := false }
    let fallNichtHervorgehoben : InfoPflichtArt13Abs1Und2Anfrage :=
      { fallC380_19 with infoUnmittelbarInAgb := true, infoAufWebsiteHervorgehoben := false }
    let fallNachStreitOhneDatentraeger : NachStreitInfoAnfrageArt13Abs3 :=
      { niederlassung := .euMitgliedstaat .DE
      , direkteBeschwerdeNichtBeigelegt := true
      , verpflichtetOderSelbstverpflichtet := true
      , asStellenInfoMitWebsiteBereitgestellt := true
      , teilnahmeBereitschaftErklaert := false
      , aufPapierOderDauerhaftemDatentraeger := false }
    let fallNichtVerpflichtetKeineAuskunft : NachStreitInfoAnfrageArt13Abs3 :=
      { niederlassung := .euMitgliedstaat .DE
      , direkteBeschwerdeNichtBeigelegt := true
      , verpflichtetOderSelbstverpflichtet := false
      , asStellenInfoMitWebsiteBereitgestellt := false
      , teilnahmeBereitschaftErklaert := false
      , aufPapierOderDauerhaftemDatentraeger := false }
    -- EuGH C-380/19:
    vorvertraglicheInfoPflichtErfuelltArt13Abs1Und2 .erstfassung2013 fallC380_19 = false ∧
    vorvertraglicheInfoPflichtErfuelltArt13Abs1Und2 .modernisiert2025Ab20280920 fallC380_19 = false ∧
    -- Hervorhebungsgebot ab 2028:
    vorvertraglicheInfoPflichtErfuelltArt13Abs1Und2 .erstfassung2013 fallNichtHervorgehoben = true ∧
    vorvertraglicheInfoPflichtErfuelltArt13Abs1Und2 .modernisiert2025Ab20280920 fallNichtHervorgehoben = false ∧
    -- Art. 13 Abs. 3 Wegfall von Teilnahmebereitschaftserklärung & dauerhaftem Datenträger:
    nachStreitInfoErfuelltArt13Abs3 .erstfassung2013 .wortlautVerweisAufAbs1NurVerpflichtete
      fallNachStreitOhneDatentraeger = false ∧
    nachStreitInfoErfuelltArt13Abs3 .modernisiert2025Ab20280920 .wortlautVerweisAufAbs1NurVerpflichtete
      fallNachStreitOhneDatentraeger = true ∧
    -- Lesartendivergenz bei nicht verpflichteten Unternehmern:
    nachStreitInfoErfuelltArt13Abs3 .modernisiert2025Ab20280920 .wortlautVerweisAufAbs1NurVerpflichtete
      fallNichtVerpflichtetKeineAuskunft = true ∧
    nachStreitInfoErfuelltArt13Abs3 .modernisiert2025Ab20280920 .teleologischAlleUnternehmerNachStreitentstehung
      fallNichtVerpflichtetKeineAuskunft = false := by
  decide

/-- **Art. 5 Abs. 9 n. F. (20- und 30-Arbeitstage-Kante, Ausnahmen & Drittland-Asymmetrie):**
    * Beidseitige Kanten: `20` vs. `21` Arbeitstage (Regelfrist) und `30` vs. `31` Arbeitstage
      (absolute Höchstgrenze auch bei Verlängerung!).
    * **Drittland-Asymmetrie:** Ein außerhalb der EU niedergelassener Unternehmer unterliegt
      Art. 5 Abs. 9 nicht (`antwortPflichtBestehtArt5Abs9 = false`), selbst wenn die AS-Stelle ihn
      kontaktiert.
    * **Ausnahmen Buchst. a–c:** Bei gesetzlicher Teilnahmepflicht (z. B. PSD2 Art. 102) entfällt
      die Antwortpflicht (`false`).
    * **Schweigen:** Führt zu `.nein` und eröffnet der AS-Stelle die Fallschließung (`true`). -/
theorem art5_abs9_antwortpflicht_kanten_und_drittland_asymmetrie :
    let euBasis : AntwortPflichtAnfrageArt5Abs9 :=
      { niederlassung := .euMitgliedstaat .AT
      , vonZustaendigerAsStelleKontaktiert := true
      , ausnahme := .keineAusnahme
      , hatGeantwortet := true
      , arbeitstageBisAntwort := 20
      , fristVerlaengertUndVerbraucherInformiert := false
      , komplexOderAussergewoehnlich := some false }
    -- 20 vs. 21 Arbeitstage (ohne Verlängerung):
    antwortFristgerechtArt5Abs9 .modernisiert2025Ab20280920 euBasis = .ja ∧
    antwortFristgerechtArt5Abs9 .modernisiert2025Ab20280920 { euBasis with arbeitstageBisAntwort := 21 } = .nein ∧
    -- 30 vs. 31 Arbeitstage (mit Verlängerung und Hochkomplexität):
    antwortFristgerechtArt5Abs9 .modernisiert2025Ab20280920
      { euBasis with arbeitstageBisAntwort := 30, fristVerlaengertUndVerbraucherInformiert := true,
                     komplexOderAussergewoehnlich := some true } = .ja ∧
    antwortFristgerechtArt5Abs9 .modernisiert2025Ab20280920
      { euBasis with arbeitstageBisAntwort := 31, fristVerlaengertUndVerbraucherInformiert := true,
                     komplexOderAussergewoehnlich := some true } = .nein ∧
    antwortFristgerechtArt5Abs9 .modernisiert2025Ab20280920
      { euBasis with arbeitstageBisAntwort := 25, fristVerlaengertUndVerbraucherInformiert := true,
                     komplexOderAussergewoehnlich := none } = .offen ∧
    -- Schweigen → `.nein` und Fallschließungsbefugnis:
    antwortFristgerechtArt5Abs9 .modernisiert2025Ab20280920 { euBasis with hatGeantwortet := false } = .nein ∧
    fallSchliessungBeiSchweigenZulaessigArt5Abs9 .modernisiert2025Ab20280920
      { euBasis with hatGeantwortet := false } = true ∧
    -- Drittlandunternehmer und gesetzliche Teilnahmepflicht ausgenommen:
    antwortPflichtBestehtArt5Abs9 .modernisiert2025Ab20280920 .drittstaat true .keineAusnahme = false ∧
    antwortPflichtBestehtArt5Abs9 .modernisiert2025Ab20280920 (.euMitgliedstaat .DE) true
      .gesetzlichZurTeilnahmeVerpflichtet = false ∧
    -- Vor 20. 9. 2028 besteht noch keine Art.-5-Abs.-9-Antwortpflicht:
    antwortPflichtBestehtArt5Abs9 .erstfassung2013 (.euMitgliedstaat .DE) true .keineAusnahme = false := by
  decide

/-- **ODR-Abwicklung (VO (EU) 2024/3228) & Zeitparadox Kommissionsinstrument vs. Kontaktstellen:**
    1. Beidseitige Stichtagskanten der ODR-Einstellung (`20250319`/`20250320` und
       `20250719`/`20250720`): Zwischen dem 20. 3. 2025 und dem 19. 7. 2025 gilt die
       ODR-Linkpflicht des Art. 14 VO 524/2013 formell noch fort (`true`), obwohl keine neuen
       Beschwerden mehr auf der Plattform eingereicht werden können (`false`)!
    2. Zeitparadox in `RL (EU) 2025/2647`: Das digitale Instrument mit Liste der nach Art. 24
       Abs. 4 gemeldeten AS-Kontaktstellen soll bis `20. 4. 2026` (`20260420`) fertig sein — fast
       zwei Jahre **vor** der Meldefrist der Mitgliedstaaten am `20. 3. 2028` (`20280320`)!
    3. Tätigkeitsberichts-Intervall steigt von `1` auf `2` Jahre; 3-Monats-Streichungskante
       (`3` vs. `4` Monate) und Forum-Shopping-Schutz bei AS-Kontaktstellen (`Art. 14 Abs. 3`). -/
theorem odr_abwicklung_und_reform2025_governance :
    -- 1. Viermonatiges ODR-Übergangsparadox (Linkpflicht aktiv trotz Beschwerdeschluss!):
    odrPlattformPhase 20250319 = .vollbetriebBis20250319 ∧
    odrPlattformPhase 20250320 = .abwicklungsphaseOhneNeueBeschwerden ∧
    odrBeschwerdeEinreichungMoeglich 20250319 = true ∧
    odrBeschwerdeEinreichungMoeglich 20250320 = false ∧
    odrLinkPflichtArt14Vo524NochInKraft 20250320 = true ∧
    odrLinkPflichtArt14Vo524NochInKraft 20250719 = true ∧
    odrPlattformPhase 20250720 = .eingestelltUndAufgehobenAb20250720 ∧
    odrLinkPflichtArt14Vo524NochInKraft 20250720 = false ∧
    -- 2. Zeitparadox Art. 20 Abs. 8 (`20260420`) < Art. 24 Abs. 4 (`20280320`) < Art. 5 Abs. 1 (`20280920`):
    stichtagOdrAufhebungUndLoeschung < stichtagKommissionsInstrumentArt20Abs8 ∧
    stichtagKommissionsInstrumentArt20Abs8 < stichtagUmsetzungUndKontaktstellenMeldung2025 ∧
    stichtagUmsetzungUndKontaktstellenMeldung2025 < stichtagAnwendungReform2025 ∧
    -- 3. Governance-Kanten (Art. 7 Abs. 2, Art. 14 Abs. 3, Art. 20 Abs. 2 UAbs. 4):
    taetigkeitsberichtIntervallJahreArt7Abs2 .erstfassung2013 = 1 ∧
    taetigkeitsberichtIntervallJahreArt7Abs2 .modernisiert2025Ab20280920 = 2 ∧
    streichungVonListeZwingendArt20Abs2 true 3 = false ∧
    streichungVonListeZwingendArt20Abs2 true 4 = true ∧
    zustaendigeKontaktstelleArt14Abs3 true .AT .DE = .AT ∧
    zustaendigeKontaktstelleArt14Abs3 false .AT .DE = .DE := by
  decide

end EuLawLean.VerbraucherADR
