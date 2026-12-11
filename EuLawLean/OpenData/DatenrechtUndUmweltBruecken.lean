import EuLawLean.OpenData.GeltungVerfahrenUndAusnahmen
import EuLawLean.OpenData.EntgelteDynamischeDatenUndExklusivitaet
import EuLawLean.DGA.OeffentlicheDaten
import EuLawLean.DataAct.DatenzugangUndKMU
import EuLawLean.Umweltinfo.BegriffeUndStellen
import EuLawLean.Umweltinfo.FristenUndZugang
import EuLawLean.Umweltinfo.AblehnungUndKosten
import EuLawLean.DSGVO.FristenUndAuskunft
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken

/-!
# Open-Data-RL & HVD-DVO: Cross-Act-Brücken zu DGA, Data Act, Umweltinfo-RL, DSGVO und Geschäftsgeheimnis-RL

Rechtsakte und Fassungen:
* Richtlinie (EU) 2019/1024 (Open-Data-RL), Amtsblatt-Erstfassung ABl. L 172 vom 26. 6. 2019,
  S. 56 (`32019L1024`).
* Durchführungsverordnung (EU) 2023/138 (HVD-DVO), Amtsblatt-Erstfassung ABl. L 19 vom 20. 1. 2023,
  S. 43 (`32023R0138`).
* Verordnung (EU) 2022/868 (Data Governance Act / DGA), konsolidierte Fassung vom 3. 6. 2022
  (`02022R0868-20220603`; Erwägungsgründe `32022R0868`).
* Verordnung (EU) 2023/2854 (Data Act), konsolidierte Fassung vom 22. 12. 2023
  (`02023R2854-20231222`).
* Richtlinie 2003/4/EG (Umweltinformations-RL), Amtsblatt Nr. L 041 vom 14. 2. 2003, S. 26
  (`32003L0004`).
* Verordnung (EU) 2016/679 (DSGVO), konsolidierte Fassung vom 4. 5. 2016 (`02016R0679-20160504`).
* Richtlinie (EU) 2016/943 (Geschäftsgeheimnis-RL), Amtsblatt-Erstfassung ABl. L 157 vom
  15. 6. 2016, S. 1 (`32016L0943`).

Modellierte Cross-Act-Brücken:
* **Brücke 1 — Data Governance Act (`EuLawLean.DGA.OeffentlicheDaten`):**
  - Komplementarität der Anwendungsbereiche: Geschützte Daten öffentlicher Stellen (Geschäftsgeheimnisse,
    statistische Geheimhaltung, geistiges Eigentum Dritter, nicht von RL (EU) 2019/1024 erfasste
    personenbezogene Daten) werden durch Art. 1 Abs. 2 Buchst. c, d, h Open-Data-RL ausgeschlossen,
    eröffnen aber spiegelbildlich Kapitel II DGA (Art. 3 Abs. 1 Buchst. a–d DGA) — allerdings ohne
    Weiterverwendungspflicht (`DGA.dgaBegruendetWeiterverwendungspflicht = false` vs. Art. 3 Abs. 1
    Open-Data-RL). Dabei übergibt die Brücke den frisch berechneten **objektiven** Datensatzstatus
    (`dokumentImAnwendungsbereichArt1`, unabhängig von der konkreten Antragsart und vom nationalen
    Umsetzungsstand der Richtlinie) unmittelbar an die DGA-Prüfung (Art. 3 Abs. 1 Buchst. d DGA),
    statt ein separates Boolean-Feld blind zu übernehmen. Umgekehrt unterliegen öffentliche
    Unternehmen sowie Bibliotheken/Museen/Archive der Open-Data-RL, sind aber nach Art. 3 Abs. 2
    Buchst. a, c DGA aus Kapitel II DGA ausgeschlossen.
  - Scharfer Fristen- und Deckelkontrast bei ausschließlichen Vereinbarungen: Art. 12 Open-Data-RL
    (Überprüfung alle 3 Jahre ohne absolute Höchstdauer; Kulturdigitalisierung im Allgemeinen ≤ 10
    Jahre; Altverträge bis `18. 7. 2043` bzw. `17. 7. 2049`) vs. Art. 4 DGA (harter Deckel von
    höchstens **12 Monaten** nach Abs. 4; Altverträge vor dem `23. 6. 2022` nach Abs. 6 spätestens
    am **`24. 12. 2024`** beendet!).
* **Brücke 2 — Data Act Kapitel V B2G (`EuLawLean.DataAct.DatenzugangUndKMU`):**
  - Kernvoraussetzungen des B2G-Datenverlangens nach Art. 15 Abs. 1–2 i. V. m. Art. 17 Abs. 2
    Buchst. e Data Act: Bei öffentlichen Notständen (Abs. 1 Buchst. a) unter Einbeziehung
    personenbezogener Daten greift zwingend die Subsidiaritäts-, Pseudonymisierungs- und TOM-Schranke
    des Art. 17 Abs. 2 Buchst. e; bei sonstigen Aufgaben (Abs. 1 Buchst. b) sind personenbezogene
    Daten sowie Kleinst- und Kleinunternehmen (Art. 15 Abs. 2) ausgenommen.
  - Art. 17 Abs. 3 Data Act statuiert eine strikte **Weiterverwendungssperre**: Daten, die eine
    öffentliche Stelle wegen außergewöhnlicher Notwendigkeit nach Kapitel V Data Act (Art. 14–15)
    von privaten Unternehmen erlangt hat, dürfen **nicht** nach RL (EU) 2019/1024 (oder DGA) zur
    Weiterverwendung bereitgestellt werden; beide Rechtsakte finden ausdrücklich keine Anwendung.
  - Abgrenzung zu den engen gesetzlichen Ausnahmen in Art. 17 Abs. 4 (Behördenaustausch / delegierte
    technische Inspektion) und Art. 21 Abs. 1, 2 und 4 Data Act: ausdrückliche Differenzierung
    zwischen wissenschaftlicher Forschung/Analyse (Abs. 1 Buchst. a) und der unmittelbaren
    Weitergabe zur Erstellung amtlicher Statistiken ausschließlich an **nationale statistische
    Ämter oder Eurostat** (Abs. 1 Buchst. b — nicht an private Statistikauftragnehmer!),
    gemeinnützige Tätigkeit oder gesetzlich anerkannte Aufgabe im öffentlichen Interesse, Ausschluss
    bei erheblichem gewerblichem Einfluss nur bei möglichem bevorzugtem Zugang zu
    Forschungsergebnissen sowie 6-Monats-Aufbewahrungsgrenze nach Behördenlöschung.
* **Brücke 3 — Umweltinformations-RL (`EuLawLean.Umweltinfo.*`):**
  - Fristen- und Verlängerungskontrast: Umweltinfo-RL Art. 3 Abs. 2 Buchst. a–b (1 Monat,
    Verlängerung auf 2 Monate nur bei **kumulativ** umfangreich **und** komplex) vs. Open-Data-RL
    Art. 4 Abs. 1–2 (vorrangige Zugangsfrist, subsidiär 20 Arbeitstage + 20 Arbeitstage bei
    **disjunktiv** umfangreich **oder** komplex mit Mitteilung so bald wie möglich und binnen
    3 Wochen).
  - HVD-Umweltbrücke (Anhang Nr. 2.1 UAbs. 2 & Art. 1 Abs. 1 DVO (EU) 2023/138 ↔ Art. 2 Nr. 1
    RL 2003/4/EG): Alle „Umweltinformationen“ im Sinne des Art. 2 RL 2003/4/EG gehören — soweit eine
    öffentliche Stelle im objektiven Datensatz-Anwendungsbereich der RL (EU) 2019/1024
    (`dokumentImAnwendungsbereichArt1`, unabhängig von Einzelantragsart und Umsetzungsstand) handelt
    und unbeschadet der Zugangsregelungen der RL 2003/4/EG (einschließlich der Emissionsklausel des
    Art. 4 Abs. 2 UAbs. 2 Satz 3) — zur HVD-Kategorie „Erdbeobachtung und Umwelt“ und sind ab
    `9. 6. 2024` über APIs (und ggf. Massen-Download) grundsätzlich kostenlos bereitzustellen,
    **vorbehaltlich der Entgeltausnahmen nach Art. 14 Abs. 4–5 RL (EU) 2019/1024 i. V. m. Art. 4
    Abs. 1 DVO (EU) 2023/138** (Bibliotheken, Museen und Archive im Rahmen des Art. 6 Abs. 5 sowie
    befristet befreite einnahmenabhängige öffentliche Stellen im Rahmen des Art. 6 Abs. 4 bis
    höchstens `9. 2. 2025`).
* **Brücke 4 — DSGVO (`EuLawLean.DSGVO.FristenUndAuskunft`) & Geschäftsgeheimnis-RL
  (`EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken`):**
  - Direkte Verknüpfung mit `DSGVO.dsgvoAnwendbar` (Art. 1 Abs. 2 Buchst. h, Abs. 4 Open-Data-RL;
    ErwG 52; EuGH Große Kammer Rs. C-439/19 *Latvijas Republikas Saeima*, ECLI:EU:C:2021:504):
    Nationale/sektorale datenschutzrechtliche Zugangssperren greifen unabhängig von der
    DSGVO-Anwendbarkeit (`zugangDatenschutzrechtlichFrei = some false` → `.nein`); bei zusätzlich
    anwendbarer DSGVO erfordert die Weiterverwendung außerdem eine eigenständige
    DSGVO-Rechtsgrundlage.
  - Direkte Verknüpfung mit `Geschaeftsgeheimnisse.istGeschaeftsgeheimnis` (Art. 1 Abs. 2 Buchst. d
    Ziff. iii Open-Data-RL ↔ Art. 2 Nr. 1 RL (EU) 2016/943): Geschützte Geschäftsgeheimnisse, deren
    Zugang national ausgeschlossen ist, sperren die Open-Data-RL und verweisen — bei einer regulären
    öffentlichen Stelle — allein auf das freiwillige Schutzregime des DGA Kapitel II.

Nicht modelliert:
* Sektorale Schnittstellen zur INSPIRE-RL 2007/2/EG, zur IVS-RL 2010/40/EU und zur RIS-RL
  2005/44/EG (noch nicht eigenständig im Repository formalisiert).
* Übrige formelle Anforderungen an B2G-Datenverlangen nach Art. 17 Abs. 1–2 Data Act außerhalb von
  Art. 17 Abs. 2 Buchst. e (z. B. Schriftform, Datenkoordinator-Veröffentlichung, Aufsichtsbehörden-
  Meldung nach Buchst. i), behördliche Streitbeilegung nach Art. 18 Abs. 5, Art. 20 Abs. 5 und
  Art. 22 Data Act sowie Detailprüfung der DSGVO-Rechtsgrundlagen (Art. 6, 9, 10 DSGVO).
-/

namespace EuLawLean.OpenData

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02023R2854-20231222`, `32023R0138`, `32019L1024`) -/

def dataAct_art14 : Zitat := zitat "02023R2854-20231222" "Art. 14"
  "Wenn eine öffentliche Stelle, die Kommission, die Europäische Zentralbank oder eine Einrichtung \
  der Union den Nachweis dafür erbringt, dass im Hinblick auf die Erfüllung ihrer rechtlichen \
  Aufgaben im öffentlichen Interesse die außergewöhnliche Notwendigkeit der Nutzung bestimmter \
  Daten – einschließlich der für die Auslegung und Nutzung dieser Daten erforderlichen betreffenden \
  Metadaten – gemäß Artikel 15 besteht, stellen die Dateninhaber, bei denen sich diese Daten \
  befinden und bei denen es sich um andere juristische Personen als öffentliche Stellen handelt, \
  diese Daten auf ordnungsgemäß begründeten Antrag bereit."

def dataAct_art15_2 : Zitat := zitat "02023R2854-20231222" "Art. 15 Abs. 2"
  "Absatz 1 Buchstabe b dieses Artikels gilt nicht für Kleinstunternehmen und Kleinunternehmen."

def dataAct_art17_2_e : Zitat := zitat "02023R2854-20231222" "Art. 17 Abs. 2 Buchst. e"
  "nicht-personenbezogene Daten betreffen, und nur dann, wenn sich erweist, dass dies nicht \
  ausreicht, um auf die außergewöhnliche Notwendigkeit der Nutzung von Daten gemäß Artikel 15 \
  Absatz 1 Buchstabe a zu reagieren, personenbezogene Daten in pseudonymisierter Form verlangen und \
  die technischen und organisatorischen Maßnahmen festlegen, die zum Schutz der Daten ergriffen \
  werden;"

def dataAct_art17_3 : Zitat := zitat "02023R2854-20231222" "Art. 17 Abs. 3"
  "Eine öffentliche Stelle, die Kommission, die Europäische Zentralbank oder eine Einrichtung der \
  Union dürfen nach diesem Kapitel erlangte Daten nicht zur Weiterverwendung im Sinne des Artikels \
  2 Nummer 2 der Verordnung (EU) 2022/868 oder Artikel 2 Nummer 11 der Richtlinie (EU) 2019/1024 \
  bereitstellen. Die Verordnung (EU) 2022/868 und die Richtlinie (EU) 2019/1024 finden keine \
  Anwendung auf nach diesem Kapitel erlangte von öffentlichen Stellen gehaltene Daten."

def dataAct_art21_1 : Zitat := zitat "02023R2854-20231222" "Art. 21 Abs. 1"
  "Eine öffentliche Stelle, die Kommission, die Europäische Zentralbank oder eine Einrichtung der \
  Union ist berechtigt, die nach diesem Kapitel erhaltenen Daten weiterzugeben a) an Einzelpersonen \
  oder Organisationen im Hinblick auf die Durchführung wissenschaftlicher Forschungstätigkeiten oder \
  Analysen, die mit dem Zweck des Datenverlangens vereinbar sind, oder b) an nationale statistische \
  Ämter oder an Eurostat zur Erstellung amtlicher Statistiken."

def dataAct_art21_2 : Zitat := zitat "02023R2854-20231222" "Art. 21 Abs. 2"
  "Personen oder Organisationen, die Daten nach Absatz 1 erhalten, müssen gemeinnützig oder im \
  Rahmen einer nach Unionsrecht oder nach nationalem Recht anerkannten Aufgabe von öffentlichem \
  Interesse handeln. Dies umfasst keine Organisationen, die in erheblichem Maße dem Einfluss \
  gewerblicher Unternehmen unterliegen, wodurch diese einen bevorzugten Zugang zu den \
  Forschungsergebnissen erhalten könnten."

def hvd_anhang2_umweltinfo : Zitat := zitat "32023R0138" "Anhang"
  "Darüber hinaus umfasst die thematische Kategorie Erdbeobachtung und Umwelt im Einklang mit den \
  und unbeschadet der einschlägigen Zugangsregelungen der Richtlinie 2003/4/EG alle \
  „Umweltinformationen“ im Sinne des Artikels 2 der Richtlinie 2003/4/EG des Europäischen \
  Parlaments und des Rates (14) sowie die Umweltinformationen, die in Artikel 7 „Verbreitung von \
  Umweltinformationen“ der Richtlinie 2003/4/EG aufgeführt sind."

def openData_erwg52_dsgvo : Zitat := zitat "32019L1024" "ErwG 52"
  "Dies bedeutet unter anderem, dass die Weiterverwendung personenbezogener Daten nur zulässig ist, \
  wenn der Grundsatz der Zweckbindung nach Artikel 5 Absatz 1 Buchstabe b und Artikel 6 der \
  Verordnung (EU) 2016/679 eingehalten wird."

/-! ## Brücke 1: Komplementarität und Exklusivitätskontrast mit dem DGA (`EuLawLean.DGA`) -/

/-- Einordnung eines Datensatzes einer öffentlichen Stelle im Verhältnis zwischen Open-Data-RL
    (RL (EU) 2019/1024) und DGA Kapitel II (VO (EU) 2022/868). -/
inductive RegimeZuordnungOpenDataVsDGA where
  /-- Von RL (EU) 2019/1024 erfasst (zwingende Weiterverwendbarkeit nach Art. 3 Abs. 1, bzw.
      Art. 3 Abs. 2 bei öffentlichen Unternehmen oder Bibliotheken mit eigenen IP-Rechten). -/
  | nurOpenDataRL
  /-- Aus RL (EU) 2019/1024 wegen Drittrechten/Geheimhaltung/Datenschutz ausgeschlossen, aber von
      DGA Kapitel II (Art. 3 Abs. 1 Buchst. a–d) erfasst (fakultative Weiterverwendung ohne
      Bereitstellungspflicht nach Art. 1 Abs. 2 DGA). -/
  | nurDgaKapitelII
  /-- Weder von RL (EU) 2019/1024 noch von DGA Kapitel II erfasst (z. B. nationale Sicherheit,
      außerhalb öffentlichen Auftrags, nicht umgesetzte / vorzeitige Rechtslage). -/
  | keinesBeiderRegime
  /-- Zuordnung im Modell offen (ungeklärte Tatbestandsmerkmale in mindestens einem Rechtsakt). -/
  | offen
deriving DecidableEq, Repr

/-- Konvertiert ein berechnetes `Ergebnis` für Cross-Act-Schnittstellenfelder in `Option Bool`. -/
def ergebnisZuOption : Ergebnis → Option Bool
  | .ja => some true
  | .nein => some false
  | .offen => none

/-- Bestimmt anhand beider Live-Modelle (`dokumentImAnwendungsbereichArt1` und
    `DGA.kapitelIIAnwendbar`), welches Weiterverwendungsregime für die **Daten** eingreift.
    * Art. 3 Abs. 1 Buchst. d DGA knüpft an die Zugehörigkeit der **Daten** zum Anwendungsbereich
      der RL (EU) 2019/1024 an — nicht an die konkrete Antragsart (Zugang vs. Weiterverwendung)
      oder an den nationalen Umsetzungsstand der Richtlinie.
    * Der frisch berechnete objektive Datensatzstatus (`dokumentImAnwendungsbereichArt1`, ab
      Inkrafttreten der RL (EU) 2019/1024 am `20190716`) wird unmittelbar in
      `dgaFall.inAnwendungsbereichOpenDataRL` eingespeist, sodass Art. 3 Abs. 1 Buchst. d DGA stets
      konsistent auf dem aktuellen Datensatzstatus (und nicht auf einem veralteten Boolean) prüft. -/
def regimeZuordnungOpenDataVsDga (lesartRundfunk : LesartRundfunkSendeauftrag)
    (odFall : AnwendungsbereichFall) (dgaFall : DGA.KapitelIIAnwendungsfall) :
    RegimeZuordnungOpenDataVsDGA :=
  let odStatus :=
    if odFall.stichtag < inkrafttretenOpenDataRL then
      .nein
    else
      dokumentImAnwendungsbereichArt1 lesartRundfunk odFall
  let dgaFallSynchronisiert : DGA.KapitelIIAnwendungsfall :=
    { dgaFall with inAnwendungsbereichOpenDataRL := ergebnisZuOption odStatus }
  match odStatus, DGA.kapitelIIAnwendbar dgaFallSynchronisiert with
  | .ja, .nein => .nurOpenDataRL
  | .nein, .ja => .nurDgaKapitelII
  | .nein, .nein => .keinesBeiderRegime
  | _, _ => .offen

/-- Vergleich der Exklusivitäts-Höchstgrenzen und Altvertrags-Enddaten zwischen Art. 12 Open-Data-RL
    und Art. 4 DGA anhand der Live-Funktionen `ausschliesslichkeitZulaessigArt12` und
    `DGA.ausschliesslichkeitArt4Zulaessig`. -/
structure ExklusivitaetsVergleichErgebnis where
  openDataArt12 : Ergebnis
  dgaArt4 : Ergebnis
deriving DecidableEq, Repr

def vergleicheExklusivitaetOpenDataVsDga
    (lesartOd : LesartAltvertragArt12Abs5Sprache)
    (lesartDga : DGA.LesartAltvertragArt4Abs2Bis3)
    (odFall : AusschliesslichkeitsFallArt12)
    (dgaFall : DGA.AusschliesslichkeitsFall) : ExklusivitaetsVergleichErgebnis where
  openDataArt12 := ausschliesslichkeitZulaessigArt12 lesartOd odFall
  dgaArt4 := DGA.ausschliesslichkeitArt4Zulaessig lesartDga dgaFall

/-! ## Brücke 2: Data Act Kapitel V B2G-Daten vs. Open-Data-Weiterverwendung (`EuLawLean.DataAct`) -/

/-- Rechtsgrund der außergewöhnlichen Notwendigkeit nach Art. 15 Abs. 1 Data Act. -/
inductive B2GAussergewoehnlicheNotwendigkeitArt15 where
  /-- Art. 15 Abs. 1 Buchst. a: Bewältigung eines öffentlichen Notstands (gilt auch für Kleinst-
      und Kleinunternehmen). -/
  | oeffentlicherNotstandAbs1a
  /-- Art. 15 Abs. 1 Buchst. b: Andere gesetzlich vorgesehene Aufgabe im öffentlichen Interesse,
      nur für nicht-personenbezogene Daten; gilt gemäß Art. 15 Abs. 2 NICHT für Kleinst- und
      Kleinunternehmen! -/
  | sonstigeOeffentlicheAufgabeAbs1b
deriving DecidableEq, Repr

/-- Kumulative Voraussetzungen nach Art. 17 Abs. 2 Buchst. e Data Act, wenn ein
    Notstandsverlangen nach Art. 15 Abs. 1 Buchst. a ausnahmsweise personenbezogene Daten
    betrifft. -/
structure NotstandPersonenbezugArt17Abs2e where
  /-- Erweist sich, dass nicht-personenbezogene Daten nicht ausreichen, um auf den öffentlichen
      Notstand nach Art. 15 Abs. 1 Buchst. a zu reagieren? -/
  nichtPersonenbezogeneDatenUnzureichend : Option Bool
  /-- Werden die personenbezogenen Daten in pseudonymisierter Form verlangt und die technischen
      und organisatorischen Maßnahmen zu ihrem Schutz festgelegt? -/
  pseudonymisiertUndSchutzmassnahmenFestgelegt : Option Bool
deriving DecidableEq, Repr

/-- Weitergabezweck nach Art. 21 Abs. 1 Buchst. a oder Buchst. b Data Act. -/
inductive WeitergabeZweckArt21 where
  /-- Art. 21 Abs. 1 Buchst. a: Durchführung wissenschaftlicher Forschungstätigkeiten oder Analysen,
      die mit dem Zweck des Datenverlangens vereinbar sind. -/
  | wissenschaftlicheForschungOderAnalyseAbs1a
  /-- Art. 21 Abs. 1 Buchst. b: Erstellung amtlicher Statistiken (ausschließlich bei unmittelbarer
      Weitergabe an nationale statistische Ämter oder an Eurostat!). -/
  | amtlicheStatistikAbs1b
deriving DecidableEq, Repr

/-- Empfängerstatus zur Abgrenzung in Art. 21 Abs. 1 Buchst. a–b Data Act. -/
inductive EmpfaengerStatusArt21 where
  /-- Einzelperson oder Forschungsorganisation (für Art. 21 Abs. 1 Buchst. a). -/
  | einzelpersonOderOrganisation
  /-- Nationales statistisches Amt (NSI) oder Eurostat (erforderlich für die unmittelbare
      Weitergabe zur Erstellung amtlicher Statistiken nach Art. 21 Abs. 1 Buchst. b). -/
  | nationalesStatistikamtOderEurostat
  /-- Privater Statistikauftragnehmer (selbst bei nach Unions- oder nationalem Recht anerkanntem
      öffentlichem Auftrag NICHT von der unmittelbaren Weitergabe nach Art. 21 Abs. 1 Buchst. b
      erfasst!). -/
  | privaterStatistikauftragnehmer
deriving DecidableEq, Repr

/-- Voraussetzungen für Forschungs- oder Statistikempfänger nach Art. 21 Abs. 1, 2 und 4 Data Act. -/
structure EmpfaengerProfilArt21 where
  /-- Art. 21 Abs. 1 Buchst. a vs. Buchst. b: Weitergabezweck (wissenschaftliche Forschung/Analyse
      oder Erstellung amtlicher Statistiken). -/
  zweck : WeitergabeZweckArt21
  /-- Art. 21 Abs. 1 Buchst. b: Institutioneller Empfängerstatus (NSI/Eurostat vs. privater
      Statistikauftragnehmer / sonstige Organisation). -/
  empfaengerStatus : EmpfaengerStatusArt21
  /-- Art. 21 Abs. 2 Satz 1 Alt. 1: Handelt der Empfänger gemeinnützig? -/
  handeltGemeinnuetzig : Option Bool
  /-- Art. 21 Abs. 2 Satz 1 Alt. 2: Handelt der Empfänger im Rahmen einer nach Unionsrecht oder
      nach nationalem Recht anerkannten Aufgabe von öffentlichem Interesse? -/
  anerkannteAufgabeOeffentlichesInteresse : Option Bool
  /-- Art. 21 Abs. 2 Satz 2 Halbs. 1: Unterliegt die Organisation in erheblichem Maße dem Einfluss
      gewerblicher Unternehmen? -/
  erheblicherEinflussGewerblicherUnternehmen : Option Bool
  /-- Art. 21 Abs. 2 Satz 2 Halbs. 2: Könnten diese gewerblichen Unternehmen dadurch einen
      bevorzugten Zugang zu den Forschungsergebnissen erhalten? (Sperrt nur kumulativ mit
      `erheblicherEinflussGewerblicherUnternehmen = some true`!) -/
  bevorzugterZugangZuForschungsergebnissenMoeglich : Option Bool
  /-- Art. 21 Abs. 4: Aufbewahrungsdauer in Monaten nach Löschung durch die öffentliche Stelle
      (Höchstgrenze: `6` Monate). -/
  monateNachBehoerdenLoeschung : Nat
deriving DecidableEq, Repr

/-- Beabsichtigte Weiterverwendung oder Weitergabe von über Kapitel V Data Act erlangten Daten
    (Art. 17 Abs. 3–4, Art. 21 Data Act). -/
inductive B2GDatenNutzungNachErlangung where
  /-- Bereitstellung zur Weiterverwendung nach RL (EU) 2019/1024 (Art. 2 Nr. 11) oder DGA
      (Art. 2 Nr. 2) — durch Art. 17 Abs. 3 Data Act strikt verboten! -/
  | weiterverwendungOpenDataOderDga
  /-- Austausch mit anderer öffentlicher Stelle / Unionsstelle für Aufgaben nach Art. 15 oder
      delegierte technische Inspektion (Art. 17 Abs. 4 Data Act). -/
  | behoerdenAustauschOderInspektionArt17Abs4
  /-- Weitergabe an Forschungs- oder Statistikempfänger gemäß Art. 21 Abs. 1, 2 und 4 Data Act. -/
  | forschungOderStatistikArt21 (empfaenger : EmpfaengerProfilArt21)
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1–2 i. V. m. Art. 17 Abs. 2 Buchst. e und Art. 50 UAbs. 2 Data Act:
    Prüft die materiellen Kernvoraussetzungen eines B2G-Datenverlangens (zeitliche Geltung,
    außergewöhnliche Notwendigkeit, KMU-Befreiung nach Art. 15 Abs. 2 sowie Personenbezugsschranke
    nach Art. 15 Abs. 1 Buchst. b bzw. Art. 17 Abs. 2 Buchst. e; sonstige formelle Merkmale des
    Art. 17 Abs. 1–2 wie Schriftform oder Aufsichtsmeldung nach Buchst. i werden nicht gesondert
    entschieden):
    * Vor dem `12. 9. 2025` (`DataAct.geltungAllgemein`) gilt der Data Act nicht (`.nein`).
    * Bei `oeffentlicherNotstandAbs1a` und `betrifftPersonenbezogeneDaten = true` erfordert `.ja`
      zwingend die kumulativen Voraussetzungen des Art. 17 Abs. 2 Buchst. e (nicht-personenbezogene
      Daten unzureichend + Pseudonymisierung/TOMs); fehlen Angaben dazu (`none`), liefert die
      Prüfung ehrlich `.offen`.
    * Bei `sonstigeOeffentlicheAufgabeAbs1b` sind Kleinst- und Kleinunternehmen nach Art. 15 Abs. 2
      befreit (`.nein`), ebenso personenbezogene Daten (Art. 15 Abs. 1 Buchst. b). -/
def b2gDatenverlangenZulaessigArt15 (stichtag : DataAct.DatumZahl)
    (grund : B2GAussergewoehnlicheNotwendigkeitArt15)
    (groesseDateninhaber : DataAct.Unternehmensgroesse)
    (betrifftPersonenbezogeneDaten : Bool)
    (notwendigkeitNachgewiesen : Option Bool)
    (personenbezugArt17Abs2e : Option NotstandPersonenbezugArt17Abs2e) : Ergebnis :=
  if !DataAct.dataActAllgemeinGeltend stichtag then
    .nein
  else
    match grund with
    | .oeffentlicherNotstandAbs1a =>
      if !betrifftPersonenbezogeneDaten then
        optionZuErgebnis notwendigkeitNachgewiesen
      else
        match personenbezugArt17Abs2e with
        | none =>
          match notwendigkeitNachgewiesen with
          | some false => .nein
          | _ => .offen
        | some p =>
          undErgebnis (optionZuErgebnis notwendigkeitNachgewiesen)
            (undErgebnis (optionZuErgebnis p.nichtPersonenbezogeneDatenUnzureichend)
              (optionZuErgebnis p.pseudonymisiertUndSchutzmassnahmenFestgelegt))
    | .sonstigeOeffentlicheAufgabeAbs1b =>
      if betrifftPersonenbezogeneDaten then
        .nein
      else
        match groesseDateninhaber with
        | .kleinst | .klein => .nein
        | .mittel | .gross => optionZuErgebnis notwendigkeitNachgewiesen

/-- Höchstdauer der weiteren Aufbewahrung durch Forschungs- oder Statistikempfänger nach Löschung
    bei der öffentlichen Stelle gemäß Art. 21 Abs. 4 Data Act: 6 Monate. -/
def maxAufbewahrungForschungNachLoeschungMonate : Nat := 6

/-- Art. 17 Abs. 3–4 und Art. 21 Abs. 1, 2 und 4 Data Act ↔ RL (EU) 2019/1024:
    Dürfen Daten, die eine öffentliche Stelle nach Kapitel V Data Act erlangt hat, für den
    angegebenen Zweck weitergegeben oder nach Open-Data-RL / DGA weiterverwendet werden?
    * `weiterverwendungOpenDataOderDga` ist nach Art. 17 Abs. 3 Data Act ausnahmslos verboten (`.nein`).
    * Bei `forschungOderStatistikArt21` differenziert Art. 21 Abs. 1 ausdrücklich:
      - Buchst. b (Erstellung amtlicher Statistiken) erlaubt die unmittelbare Weitergabe
        **ausschließlich** an nationale statistische Ämter (NSI) oder an Eurostat (`.ja`),
        nicht aber an private Statistikauftragnehmer — selbst bei anerkanntem öffentlichem Auftrag
        (`.nein`)!
      - Buchst. a (wissenschaftliche Forschung oder Analyse) und Abs. 2 verlangen gemeinnütziges
        Handeln ODER eine nach Unions- oder nationalem Recht anerkannte Aufgabe von öffentlichem
        Interesse; ein erheblicher gewerblicher Einfluss sperrt nach Art. 21 Abs. 2 Satz 2 nur dann,
        wenn dadurch ein bevorzugter Zugang zu Forschungsergebnissen möglich wird; nach Art. 21
        Abs. 4 gilt zudem die 6-Monats-Höchstgrenze nach Behördenlöschung. -/
def b2gDatenWeiterverwendungZulaessigArt17Abs3 (stichtag : DataAct.DatumZahl)
    (nutzung : B2GDatenNutzungNachErlangung)
    (zweckVereinbarUndMitteilungErfolgt : Option Bool) : Ergebnis :=
  if !DataAct.dataActAllgemeinGeltend stichtag then
    .offen
  else
    match nutzung with
    | .weiterverwendungOpenDataOderDga => .nein
    | .behoerdenAustauschOderInspektionArt17Abs4 =>
      optionZuErgebnis zweckVereinbarUndMitteilungErfolgt
    | .forschungOderStatistikArt21 p =>
      let art21Abs1EmpfaengerOk : Bool :=
        match p.zweck with
        | .wissenschaftlicheForschungOderAnalyseAbs1a => true
        | .amtlicheStatistikAbs1b =>
          match p.empfaengerStatus with
          | .nationalesStatistikamtOderEurostat => true
          | .einzelpersonOderOrganisation | .privaterStatistikauftragnehmer => false
      if !art21Abs1EmpfaengerOk ||
         p.monateNachBehoerdenLoeschung > maxAufbewahrungForschungNachLoeschungMonate then
        .nein
      else
        let statusOk :=
          oderErgebnis (optionZuErgebnis p.handeltGemeinnuetzig)
            (optionZuErgebnis p.anerkannteAufgabeOeffentlichesInteresse)
        let keinGewerblicherAusschluss :=
          nichtErgebnis
            (undErgebnis (optionZuErgebnis p.erheblicherEinflussGewerblicherUnternehmen)
              (optionZuErgebnis p.bevorzugterZugangZuForschungsergebnissenMoeglich))
        undErgebnis statusOk
          (undErgebnis keinGewerblicherAusschluss
            (optionZuErgebnis zweckVereinbarUndMitteilungErfolgt))

/-! ## Brücke 3: Umweltinformations-RL (`EuLawLean.Umweltinfo.*`) vs. Open-Data-RL & HVD-DVO -/

/-- Vergleich der Verlängerungsvoraussetzungen bei einem umfangreichen, aber nicht komplexen
    (oder umgekehrt komplexen, aber nicht umfangreichen) Antrag:
    * Umweltinfo-RL Art. 3 Abs. 2 Buchst. b verlangt **kumulativ** `umfangreich ∧ komplex`.
    * Open-Data-RL Art. 4 Abs. 2 Satz 2 lässt **disjunktiv** `umfangreich ∨ komplex` genügen. -/
structure FristVerlaengerungVergleichUmweltVsOpenData where
  umweltinfoMateriellZulaessig : Bool
  openDataVerlaengerungsgrund : Ergebnis
deriving DecidableEq, Repr

def vergleicheFristverlaengerungUmweltVsOpenData (umfangreich komplex : Bool) :
    FristVerlaengerungVergleichUmweltVsOpenData where
  umweltinfoMateriellZulaessig :=
    Umweltinfo.verlaengerungMateriellZulaessig ⟨umfangreich, komplex, true, true, some ⟨1, 0⟩⟩
  openDataVerlaengerungsgrund :=
    verlaengerungsGrundArt4Abs2
      ⟨.oeffentlicheStelle, none, 30, some true, some umfangreich, some komplex,
       some 14, some true, true⟩

/-- Brücke Anhang Nr. 2.1 UAbs. 2 & Art. 1 Abs. 1, Art. 3 Abs. 1 DVO (EU) 2023/138 ↔ Art. 2 Nr. 1 &
    Art. 4 RL 2003/4/EG:
    Fällt eine maschinenlesbar vorhandene Information über Umweltbestandteile oder Emissionen ab
    dem `9. 6. 2024` in die HVD-Kategorie „Erdbeobachtung und Umwelt“ (und damit unter die
    HVD-API-Bereitstellungspflicht, grundsätzlich kostenlos vorbehaltlich der Entgeltausnahmen nach
    Art. 14 Abs. 4–5 RL (EU) 2019/1024 i. V. m. Art. 4 Abs. 1 DVO (EU) 2023/138 für Bibliotheken,
    Museen, Archive sowie befristet ausgenommene einnahmenabhängige öffentliche Stellen)?
    * Voraussetzung sind kumulativ der HVD-Geltungsbeginn (`stichtag ≥ 20240609`), die
      Maschinenlesbarkeit (Art. 4 Abs. 2 DVO), die Eigenschaft als von der DVO erfasste
      **öffentliche Stelle** (Art. 1 Abs. 1, ErwG 7 DVO — keine öffentlichen Unternehmen oder
      Private!), die **objektive Datensatz-Anwendbarkeit** der Open-Data-RL
      (`dokumentImAnwendungsbereichArt1`, unabhängig von der konkreten Einzelantragsart und vom
      erfassten Richtlinien-Umsetzungsstatus, da DVO (EU) 2023/138 unmittelbar gilt!), die
      Umweltinformations-Qualität nach `Umweltinfo.istUmweltinformation` sowie das Fehlen einer
      wirksamen Zugangsausnahme nach Art. 4 RL 2003/4/EG (wobei die **Emissionsklausel** des Art. 4
      Abs. 2 UAbs. 2 Satz 3 RL 2003/4/EG Geschäftsgeheimnisse nach Buchst. d bei Informationen über
      Emissionen in die Umwelt sperrt!). -/
def umweltinfoAlsHvdBereitzustellen (lesartRundfunk : LesartRundfunkSendeauftrag)
    (odFall : AnwendungsbereichFall)
    (kategorie : Umweltinfo.UmweltinfoKategorie) (form : Umweltinfo.Informationsform)
    (umweltbezugBuchstF : Option Bool) (maschinenlesbarVorhanden : Bool)
    (zugangNachUmweltinfoArt4Frei : Option Bool) : Ergebnis :=
  if !hvdDvoZeitlichAnwendbar odFall.stichtag || !maschinenlesbarVorhanden then
    .nein
  else
    let inhaberHvdOk : Bool :=
      match odFall.inhaber with
      | .oeffentlicheStelle | .bibliothekMuseumArchiv => true
      | _ => false
    if !inhaberHvdOk then
      .nein
    else
      undErgebnis (dokumentImAnwendungsbereichArt1 lesartRundfunk odFall)
        (undErgebnis (Umweltinfo.istUmweltinformation kategorie form umweltbezugBuchstF)
          (optionZuErgebnis zugangNachUmweltinfoArt4Frei))

/-! ## Brücke 4: DSGVO-Vorrang (`EuLawLean.DSGVO`) & Geschäftsgeheimnisse (`EuLawLean.Geschaeftsgeheimnisse`) -/

/-- Brücke Art. 1 Abs. 2 Buchst. h & Abs. 4 RL (EU) 2019/1024 (i. V. m. ErwG 52 & EuGH Große Kammer
    Rs. C-439/19 *Latvijas Republikas Saeima*) ↔ `DSGVO.dsgvoAnwendbar`:
    * `zugangDatenschutzrechtlichFrei` (nationale und sektorale Zugangs- und Datenschutzsperren nach
      Art. 1 Abs. 2 Buchst. h und Abs. 4) wirkt **unabhängig** davon, ob die DSGVO selbst anwendbar
      ist: bei `some false` liefert die Brücke stets `.nein`, bei `none` höchstens `.offen`.
    * Ist die DSGVO unanwendbar (`.nein`, z. B. bei wirksam anonymisierten Daten nach Art. 2 Nr. 7),
      bedarf es keiner zusätzlichen DSGVO-Rechtsgrundlage — maßgeblich bleibt allein der freie
      datenschutzrechtliche Zugang (`zugangDatenschutzrechtlichFrei`).
    * Ist die DSGVO anwendbar (`.ja`), erfordert die Weiterverwendung kumulativ sowohl den freien
      datenschutzrechtlichen Zugang als auch eine eigenständige DSGVO-Rechtsgrundlage
      (Art. 5 Abs. 1 Buchst. b, Art. 6/9/10 DSGVO). -/
def openDataDatenschutzrechtlichZulaessig (stichtag : DSGVO.DatumZahl)
    (dsgvoSachlich : DSGVO.SachlicherBereich) (dsgvoRaeumlich : DSGVO.RaeumlicherBereich)
    (zugangDatenschutzrechtlichFrei : Option Bool)
    (eigenstaendigeDsgvoRechtsgrundlage : Option Bool) : Ergebnis :=
  let dsgvoKonform : Ergebnis :=
    match DSGVO.dsgvoAnwendbar stichtag dsgvoSachlich dsgvoRaeumlich with
    | .nein => .ja
    | .ja => optionZuErgebnis eigenstaendigeDsgvoRechtsgrundlage
    | .offen =>
      match eigenstaendigeDsgvoRechtsgrundlage with
      | some true => .ja
      | _ => .offen
  undErgebnis (optionZuErgebnis zugangDatenschutzrechtlichFrei) dsgvoKonform

/-- Brücke Art. 1 Abs. 2 Buchst. d Ziff. iii RL (EU) 2019/1024 ↔ Art. 2 Nr. 1 RL (EU) 2016/943
    (`Geschaeftsgeheimnisse.istGeschaeftsgeheimnis`) ↔ Art. 3 Abs. 1 Buchst. a DGA:
    * Liegt ein Geschäftsgeheimnis nach `Geschaeftsgeheimnisse.istGeschaeftsgeheimnis` vor (`.ja`)
      und ist der Zugang deshalb nach nationalem Recht ausgeschlossen (`some true`), schließt
      Art. 1 Abs. 2 Buchst. d Ziff. iii die Open-Data-RL aus (`.nein`); eine reguläre öffentliche
      Stelle kann die Weiterverwendung dann allenfalls im freiwilligen Schutzrahmen des DGA
      Kapitel II (Art. 3 Abs. 1 Buchst. a, Art. 5 Abs. 3/6/8) prüfen.
    * Liegt kein Geschäftsgeheimnis vor (`.nein`), greift die Geschäftsgeheimnis-Sperre des
      Art. 1 Abs. 2 Buchst. d Ziff. iii nicht (`.ja`). -/
def openDataFreiVonGeschaeftsgeheimnisSperre
    (geheimnisKriterien : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien)
    (zugangWegenGeschaeftsgeheimnisAusgeschlossen : Option Bool) : Ergebnis :=
  match Geschaeftsgeheimnisse.istGeschaeftsgeheimnis geheimnisKriterien with
  | .nein => .ja
  | .ja => optionNichtZuErgebnis zugangWegenGeschaeftsgeheimnisAusgeschlossen
  | .offen =>
    match zugangWegenGeschaeftsgeheimnisAusgeschlossen with
    | some false => .ja
    | _ => .offen

/-! ## Beweise und Cross-Act-Struktursätze -/

/-- Standard-Beispielfall einer öffentlichen Stelle ab dem `24. 9. 2023` (DGA-Geltungsbeginn) für
    Cross-Act-Beweise. -/
private def brueckenBasisOpenData : AnwendungsbereichFall where
  stichtag := 20250115
  umgesetzt := some true
  inhaber := .oeffentlicheStelle
  vorhandenesDokument := true
  istWeiterverwendungNichtBlossZugang := true
  behoerdenAustauschImAuftrag := false
  forschungsdatenNachArt10Abs2 := none
  imOeffentlichenAuftrag := some true
  imRahmenDienstleistungAllgemeinesInteresse := none
  unmittelbarWettbewerbArt34 := none
  geistigesEigentumDritter := some false
  zugangAusgeschlossenOderEingeschraenkt := some false
  kritischeInfrastrukturVertraulich := some false
  istLogoWappenInsignie := false
  datenschutzSperreArt1Abs2h := some false
  dientOeffentlichemSendeauftrag := some false

/-- Brücke 1 (Komplementarität Open-Data-RL ↔ DGA Kapitel II, einschl. Synchronisation Art. 3
    Abs. 1 Buchst. d DGA und Trennung von Datensatzstatus vs. Antragsart):
    * Ungeschützte offene Daten öffentlicher Stellen: `.nurOpenDataRL` (Pflicht aus Art. 3 Abs. 1).
    * Personenbezogene Daten einer öffentlichen Stelle, die objektiv der Open-Data-RL unterfallen
      (`datenschutzSperreArt1Abs2h := some false`), bleiben auch bei einem bloßen Zugangsantrag
      (`istWeiterverwendungNichtBlossZugang := false`) oder `umgesetzt := none` konsistent
      `.nurOpenDataRL` — sie kippen **nicht** in das DGA-Regime!
    * Durch Dritt-IP oder Geschäftsgeheimnis geschützte Daten öffentlicher Stellen: `.nurDgaKapitelII`
      (Art. 1 Abs. 2 Buchst. c/d sperrt Open-Data-RL, Art. 3 Abs. 1 DGA öffnet Kapitel II — aber
      ohne Weiterverwendungspflicht: `DGA.dgaBegruendetWeiterverwendungspflicht = false`).
    * Personenbezogene Daten einer öffentlichen Stelle mit Datenschutzsperre nach Art. 1 Abs. 2
      Buchst. h Open-Data-RL: selbst wenn im DGA-Eingabedatensatz ein veraltetes
      `inAnwendungsbereichOpenDataRL := some true` oder `none` steht, überschreibt die Brücke dieses
      Feld mit dem frisch berechneten objektiven Datensatzstatus (`.nein` → `some false`) und
      liefert konsistent `.nurDgaKapitelII`!
    * Öffentliche Unternehmen (ohne Wettbewerbsausnahme): `.nurOpenDataRL` (Art. 3 Abs. 2 Buchst. a
      DGA schließt öffentliche Unternehmen aus dem DGA aus). -/
theorem bruecke1_dga_komplementaritaet :
    let odDrittIp : AnwendungsbereichFall :=
      { brueckenBasisOpenData with geistigesEigentumDritter := some true }
    let odDatenschutzSperre : AnwendungsbereichFall :=
      { brueckenBasisOpenData with datenschutzSperreArt1Abs2h := some true }
    let odBlossZugang : AnwendungsbereichFall :=
      { brueckenBasisOpenData with istWeiterverwendungNichtBlossZugang := false }
    let odUmgesetztNone : AnwendungsbereichFall :=
      { brueckenBasisOpenData with umgesetzt := none }
    let odOeffUnt : AnwendungsbereichFall :=
      { brueckenBasisOpenData with
        inhaber := .oeffentlichesUnternehmen (some .sektorenRL2014_25)
        imRahmenDienstleistungAllgemeinesInteresse := some true
        unmittelbarWettbewerbArt34 := some false }
    let dgaOffen : DGA.KapitelIIAnwendungsfall :=
      ⟨20250115, .oeffentlicheStelle, false, .keinSchutzgrundArt3Abs1, none, false, some true, false⟩
    let dgaDrittIp : DGA.KapitelIIAnwendungsfall :=
      ⟨20250115, .oeffentlicheStelle, false, .geistigesEigentumDritter, none, false, some true, false⟩
    let dgaPersonenVeraltetTrue : DGA.KapitelIIAnwendungsfall :=
      ⟨20250115, .oeffentlicheStelle, false, .personenbezogeneDaten, some true, false, some true, false⟩
    let dgaPersonenFalse : DGA.KapitelIIAnwendungsfall :=
      { dgaPersonenVeraltetTrue with inAnwendungsbereichOpenDataRL := some false }
    let dgaPersonenNone : DGA.KapitelIIAnwendungsfall :=
      { dgaPersonenVeraltetTrue with inAnwendungsbereichOpenDataRL := none }
    let dgaOeffUnt : DGA.KapitelIIAnwendungsfall :=
      ⟨20250115, .oeffentlichesUnternehmen, false, .geistigesEigentumDritter, none, false, some true, false⟩
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle brueckenBasisOpenData dgaOffen =
      .nurOpenDataRL ∧
    -- OD-5: Personenbezogene Daten unter Open-Data-RL bleiben auch bei bloßem Zugangsantrag / `umgesetzt := none` `.nurOpenDataRL`!
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle brueckenBasisOpenData dgaPersonenFalse =
      .nurOpenDataRL ∧
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle odBlossZugang dgaPersonenFalse =
      .nurOpenDataRL ∧
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle odUmgesetztNone dgaPersonenFalse =
      .nurOpenDataRL ∧
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle odDrittIp dgaDrittIp =
      .nurDgaKapitelII ∧
    -- Art. 3 Abs. 1 Buchst. d DGA: trotz veraltetem `some true` / `some false` / `none` konsistent `.nurDgaKapitelII`!
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle odDatenschutzSperre dgaPersonenVeraltetTrue =
      .nurDgaKapitelII ∧
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle odDatenschutzSperre dgaPersonenFalse =
      .nurDgaKapitelII ∧
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle odDatenschutzSperre dgaPersonenNone =
      .nurDgaKapitelII ∧
    regimeZuordnungOpenDataVsDga .funktionsgebundenFuerAlle odOeffUnt dgaOeffUnt =
      .nurOpenDataRL ∧
    DGA.dgaBegruendetWeiterverwendungspflicht = false := by
  decide

/-- Struktursatz zur DGA-Synchronisation (Art. 3 Abs. 1 Buchst. d DGA): Das Ergebnis von
    `regimeZuordnungOpenDataVsDga` ist vollständig invariant gegenüber einem etwaig veralteten
    Eingabewert in `dgaFall.inAnwendungsbereichOpenDataRL`, weil stets der frisch berechnete
    objektive Datensatzstatus aus `dokumentImAnwendungsbereichArt1` übergeben wird. -/
theorem bruecke1_dga_status_invarianz (lesart : LesartRundfunkSendeauftrag)
    (odFall : AnwendungsbereichFall) (dgaFall : DGA.KapitelIIAnwendungsfall)
    (v1 v2 : Option Bool) :
    regimeZuordnungOpenDataVsDga lesart odFall { dgaFall with inAnwendungsbereichOpenDataRL := v1 } =
    regimeZuordnungOpenDataVsDga lesart odFall { dgaFall with inAnwendungsbereichOpenDataRL := v2 } := by
  rfl

/-- Brücke 1 (Exklusivitätskontrast Art. 12 Open-Data-RL ↔ Art. 4 DGA):
    * 24-monatiges ausschließliches Recht im öffentlichen Interesse (mit 3-Jahres-Überprüfung und
      Vorabveröffentlichung): nach Open-Data-RL Art. 12 Abs. 2 zulässig (`.ja`), nach DGA Art. 4
      Abs. 4 wegen des harten 12-Monats-Deckels strikt verboten (`.nein`)!
    * Altvertrag einer öffentlichen Stelle vom `1. 1. 2012` bis `2035` ohne Ausnahmegründe, geprüft
      am `1. 1. 2025`: nach Open-Data-RL Art. 12 Abs. 5 UAbs. 1 noch bis `18. 7. 2043` zulässig
      (`.ja`), nach DGA Art. 4 Abs. 6 seit dem `24. 12. 2024` (30 Monate ab `23. 6. 2022`) beendet
      (`.nein`)! -/
theorem bruecke1_dga_exklusivitaet_kontrast :
    let od24Monate : AusschliesslichkeitsFallArt12 :=
      ⟨20250115, 20240601, 20260601, false, .oeffentlichesInteresseAbs2, some true, 3, 2, true, 0, false, false, false⟩
    let dga24Monate : DGA.AusschliesslichkeitsFall :=
      ⟨20250115, 20240601, 20260601, true, some true, some true, 24, true, some true⟩
    let odAlt2012 : AusschliesslichkeitsFallArt12 :=
      ⟨20250101, 20120101, 20350101, false, .sonstigesAusschliesslichesRecht, none, 0, 0, false, 0, false, false, false⟩
    let dgaAlt2012 : DGA.AusschliesslichkeitsFall :=
      ⟨20250101, 20120101, 20350101, true, some false, some false, 240, true, some false⟩
    -- 24-Monats-Vereinbarung im öffentlichen Interesse: Open Data ja, DGA nein!
    vergleicheExklusivitaetOpenDataVsDga .deEnOeffentlicheUnternehmen .abs4KappungAbGeltungsbeginn
      od24Monate dga24Monate = ⟨.ja, .nein⟩ ∧
    -- Altvertrag 2012 am 1. 1. 2025: Open Data bis 2043 ja, DGA seit 24. 12. 2024 nein!
    vergleicheExklusivitaetOpenDataVsDga .deEnOeffentlicheUnternehmen .abs4KappungAbGeltungsbeginn
      odAlt2012 dgaAlt2012 = ⟨.ja, .nein⟩ ∧
    -- Beidseitige DGA-Altvertragsgrenze 23. 12. 2024 vs. 24. 12. 2024
    DGA.ausschliesslichkeitArt4Zulaessig .abs4KappungAbGeltungsbeginn
      { dgaAlt2012 with stichtag := 20241223 } = .ja ∧
    DGA.ausschliesslichkeitArt4Zulaessig .abs4KappungAbGeltungsbeginn
      { dgaAlt2012 with stichtag := 20241224 } = .nein := by
  decide

/-- Brücke 2 (Data Act Kapitel V B2G ↔ Open-Data-Weiterverwendung):
    * Beidseitiger Geltungsbeginn `20250911` / `20250912` (`DataAct.geltungAllgemein`).
    * Art. 15 Abs. 1 Buchst. a & Art. 17 Abs. 2 Buchst. e Data Act: Bei einem öffentlichen Notstand
      sind nicht-personenbezogene Daten auch von Kleinunternehmen zugänglich (`.ja`); personenbezogene
      Daten im Notstand erfordern zwingend die kumulativen Garantien des Art. 17 Abs. 2 Buchst. e
      (ohne Angaben `.offen`, bei ausreichenden nicht-personenbezogenen Daten oder fehlender
      Pseudonymisierung/TOMs `.nein`, nur bei vollständiger Erfüllung `.ja`).
    * Art. 15 Abs. 2 Data Act: Kleinst- und Kleinunternehmen sind bei sonstigen öffentlichen
      Aufgaben (Abs. 1 Buchst. b) befreit (`.nein`).
    * Art. 17 Abs. 3 Data Act: Erlangte B2G-Daten dürfen ab Geltungsbeginn ausnahmslos **nicht**
      zur Open-Data- oder DGA-Weiterverwendung bereitgestellt werden (`.nein`).
    * Art. 21 Abs. 1 Buchst. a–b, Abs. 2 und Abs. 4 Data Act:
      - Unmittelbare Weitergabe zur Erstellung amtlicher Statistiken (Art. 21 Abs. 1 Buchst. b):
        **Eurostat / NSI** liefert `.ja`, ein **privater Statistikauftragnehmer** (selbst mit
        gesetzlich anerkanntem öffentlichem Auftrag!) dagegen `.nein`!
      - Forschung/Analyse (Buchst. a) & Abs. 2: erfordert gemeinnütziges Handeln ODER anerkannte
        Aufgabe im öffentlichen Interesse (`some false` / `some false` → `.nein`); erheblicher
        gewerblicher Einfluss sperrt NUR bei möglicher Bevorzugung beim Zugang zu
        Forschungsergebnissen (`some true` + `some false` → `.ja`, `some true` + `some true` → `.nein`);
        Aufbewahrungsgrenze `6` vs. `7` Monate nach Behördenlöschung. -/
theorem bruecke2_dataAct_b2g_weiterverwendungssperre :
    let pbArt17Ok : NotstandPersonenbezugArt17Abs2e := ⟨some true, some true⟩
    let pbArt17NichtAusreichendFalsch : NotstandPersonenbezugArt17Abs2e := ⟨some false, some true⟩
    let pbArt17KeineToms : NotstandPersonenbezugArt17Abs2e := ⟨some true, some false⟩
    let forschungGemeinnuetzigOhneEinfluss : EmpfaengerProfilArt21 :=
      ⟨.wissenschaftlicheForschungOderAnalyseAbs1a, .einzelpersonOderOrganisation,
       some true, some false, some false, some false, 6⟩
    let forschungOeffInteresseEinflussOhneBevorzugung : EmpfaengerProfilArt21 :=
      ⟨.wissenschaftlicheForschungOderAnalyseAbs1a, .einzelpersonOderOrganisation,
       some false, some true, some true, some false, 6⟩
    let forschungEinflussMitBevorzugung : EmpfaengerProfilArt21 :=
      ⟨.wissenschaftlicheForschungOderAnalyseAbs1a, .einzelpersonOderOrganisation,
       some true, some false, some true, some true, 1⟩
    let forschungWederGemeinnuetzigNochOeffInteresse : EmpfaengerProfilArt21 :=
      ⟨.wissenschaftlicheForschungOderAnalyseAbs1a, .einzelpersonOderOrganisation,
       some false, some false, some false, some false, 1⟩
    let amtlicheStatistikEurostat : EmpfaengerProfilArt21 :=
      ⟨.amtlicheStatistikAbs1b, .nationalesStatistikamtOderEurostat,
       some false, some true, some false, some false, 6⟩
    let amtlicheStatistikPrivaterAuftragnehmer : EmpfaengerProfilArt21 :=
      { amtlicheStatistikEurostat with empfaengerStatus := .privaterStatistikauftragnehmer }
    -- Stichtagsgrenze 20250911 / 20250912
    b2gDatenverlangenZulaessigArt15 20250911 .oeffentlicherNotstandAbs1a .gross false (some true) none = .nein ∧
    b2gDatenverlangenZulaessigArt15 20250912 .oeffentlicherNotstandAbs1a .klein false (some true) none = .ja ∧
    -- Notstand mit personenbezogenen Daten: zwingende Prüfung nach Art. 17 Abs. 2 Buchst. e!
    b2gDatenverlangenZulaessigArt15 20250912 .oeffentlicherNotstandAbs1a .gross true (some true) none = .offen ∧
    b2gDatenverlangenZulaessigArt15 20250912 .oeffentlicherNotstandAbs1a .gross true (some true) (some pbArt17NichtAusreichendFalsch) = .nein ∧
    b2gDatenverlangenZulaessigArt15 20250912 .oeffentlicherNotstandAbs1a .gross true (some true) (some pbArt17KeineToms) = .nein ∧
    b2gDatenverlangenZulaessigArt15 20250912 .oeffentlicherNotstandAbs1a .gross true (some true) (some pbArt17Ok) = .ja ∧
    -- Art. 15 Abs. 2 KMU-Schutz bei Buchst. b (klein nein, mittel ja, personenbezogen nein)
    b2gDatenverlangenZulaessigArt15 20250912 .sonstigeOeffentlicheAufgabeAbs1b .klein false (some true) none = .nein ∧
    b2gDatenverlangenZulaessigArt15 20250912 .sonstigeOeffentlicheAufgabeAbs1b .mittel false (some true) none = .ja ∧
    b2gDatenverlangenZulaessigArt15 20250912 .sonstigeOeffentlicheAufgabeAbs1b .gross true (some true) (some pbArt17Ok) = .nein ∧
    -- Art. 17 Abs. 3 strikte Sperre für Open Data & DGA
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 .weiterverwendungOpenDataOderDga (some true) = .nein ∧
    -- Art. 17 Abs. 4 Behördenaustausch zulässig
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 .behoerdenAustauschOderInspektionArt17Abs4 (some true) = .ja ∧
    -- Art. 21 Abs. 1 Buchst. b (OD-4): Amtliche Statistik — Eurostat/NSI `.ja`, privater Statistikauftragnehmer `.nein`!
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 amtlicheStatistikEurostat) (some true) = .ja ∧
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 amtlicheStatistikPrivaterAuftragnehmer) (some true) = .nein ∧
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 { amtlicheStatistikEurostat with monateNachBehoerdenLoeschung := 7 }) (some true) = .nein ∧
    -- Art. 21 Abs. 1 Buchst. a, Abs. 2 & 4 Forschung: gemeinnützig/öff. Interesse, qualifizierter gewerbl. Einfluss, 6 vs. 7 Monate
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 forschungGemeinnuetzigOhneEinfluss) (some true) = .ja ∧
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 { forschungGemeinnuetzigOhneEinfluss with monateNachBehoerdenLoeschung := 7 }) (some true) = .nein ∧
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 forschungWederGemeinnuetzigNochOeffInteresse) (some true) = .nein ∧
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 forschungOeffInteresseEinflussOhneBevorzugung) (some true) = .ja ∧
    b2gDatenWeiterverwendungZulaessigArt17Abs3 20250912 (.forschungOderStatistikArt21 forschungEinflussMitBevorzugung) (some true) = .nein := by
  decide

/-- Brücke 3 (Umweltinformations-RL 2003/4/EG ↔ Open-Data-RL Art. 4 & HVD-DVO Art. 1 Abs. 1,
    Art. 3 Abs. 1, Anhang Nr. 2.1):
    * Fristverlängerungs-Divergenz: Ein umfangreicher, aber nicht komplexer Antrag erlaubt unter
      Umweltinfo-RL Art. 3 Abs. 2 Buchst. b KEINE Verlängerung (`false`), unter Open-Data-RL
      Art. 4 Abs. 2 Satz 2 jedoch schon (`.ja`)!
    * HVD-Umweltbrücke (gebunden an `dokumentImAnwendungsbereichArt1` & öffentliche Stelle nach
      Art. 1 Abs. 1 DVO 2023/138):
      - Eine maschinenlesbare Umweltinformation einer öffentlichen Stelle im objektiven
        Anwendungsbereich der RL (EU) 2019/1024 ist ab `20240609` (nicht `20240608`) als HVD
        bereitzustellen — auch bei einem bloßen Zugangsantrag (`istWeiterverwendungNichtBlossZugang
        := false`) oder `umgesetzt := none` (OD-1: unmittelbar geltende DVO)!
      - Bei gesetzlichem Zugangsausschluss oder bei einem öffentlichen Unternehmen (außerhalb der
        DVO!) liefert die Brücke zwingend `.nein`, bei offenem Art.-4-Status ehrlich `.offen`. -/
theorem bruecke3_umweltinfo_fristen_und_hvd :
    let odHvdGueltig : AnwendungsbereichFall :=
      { brueckenBasisOpenData with stichtag := 20240609 }
    let odHvdVorGeltung : AnwendungsbereichFall :=
      { brueckenBasisOpenData with stichtag := 20240608 }
    let odHvdBlossZugang : AnwendungsbereichFall :=
      { odHvdGueltig with istWeiterverwendungNichtBlossZugang := false }
    let odHvdUmgesetztNone : AnwendungsbereichFall :=
      { odHvdGueltig with umgesetzt := none }
    let odHvdZugangsgesperrt : AnwendungsbereichFall :=
      { odHvdGueltig with zugangAusgeschlossenOderEingeschraenkt := some true }
    let odHvdOeffUnt : AnwendungsbereichFall :=
      { odHvdGueltig with
        inhaber := .oeffentlichesUnternehmen (some .sektorenRL2014_25)
        imRahmenDienstleistungAllgemeinesInteresse := some true
        unmittelbarWettbewerbArt34 := some false }
    -- Konjunktion (Umweltinfo) vs. Disjunktion (Open Data)
    vergleicheFristverlaengerungUmweltVsOpenData true false = ⟨false, .ja⟩ ∧
    vergleicheFristverlaengerungUmweltVsOpenData false true = ⟨false, .ja⟩ ∧
    vergleicheFristverlaengerungUmweltVsOpenData true true = ⟨true, .ja⟩ ∧
    vergleicheFristverlaengerungUmweltVsOpenData false false = ⟨false, .nein⟩ ∧
    -- HVD-Umweltbrücke an der Geltungsgrenze `20240608` / `20240609`
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdVorGeltung .faktoren .elektronisch none true (some true) = .nein ∧
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdGueltig .faktoren .elektronisch none true (some true) = .ja ∧
    -- OD-1: Unmittelbare HVD-Publikationspflicht auch bei bloßem Zugangsantrag oder `umgesetzt := none`!
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdBlossZugang .faktoren .elektronisch none true (some true) = .ja ∧
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdUmgesetztNone .faktoren .elektronisch none true (some true) = .ja ∧
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdGueltig .faktoren .elektronisch none false (some true) = .nein ∧
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdGueltig .faktoren .elektronisch none true (some false) = .nein ∧
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdGueltig .faktoren .elektronisch none true none = .offen ∧
    -- Gegenbeispiele (Art. 1 Abs. 1 DVO): gesetzlicher Zugangsausschluss oder öffentliches Unternehmen → .nein!
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdZugangsgesperrt .faktoren .elektronisch none true (some true) = .nein ∧
    umweltinfoAlsHvdBereitzustellen .funktionsgebundenFuerAlle odHvdOeffUnt .faktoren .elektronisch none true (some true) = .nein := by
  decide

/-- Brücke 4 (DSGVO-Vorrang nach Art. 1 Abs. 2 Buchst. h & Abs. 4 sowie Geschäftsgeheimnisschutz
    nach Art. 1 Abs. 2 Buchst. d Ziff. iii ↔ RL (EU) 2016/943):
    * Personenbezogene Daten unter anwendbarer DSGVO ohne eigenständige DSGVO-Rechtsgrundlage
      (vgl. EuGH Große Kammer Rs. C-439/19 *Latvijas Republikas Saeima*) sind von der
      Open-Data-Weiterverwendung gesperrt (`.nein`).
    * Nationale/sektorale datenschutzrechtliche Zugangssperren (`zugangDatenschutzrechtlichFrei =
      some false`) sperren die Weiterverwendung auch dann (`.nein`), wenn die DSGVO selbst nicht
      anwendbar ist (Art. 1 Abs. 2 Buchst. h & Abs. 4); erst bei freiem Zugang (`some true`) und
      unanwendbarer DSGVO (z. B. wirksam anonymisierte Daten) ergibt sich `.ja`.
    * Ein voll erfülltes Geschäftsgeheimnis nach Art. 2 Nr. 1 RL (EU) 2016/943 mit nationalem
      Zugangsausschluss sperrt die Open-Data-RL (`.nein`); fehlt bereits eines der drei
      Geschäftsgeheimnis-Merkmale (z. B. fehlende Geheimhaltungsmaßnahmen), greift die Sperre nicht
      (`.ja`). -/
theorem bruecke4_dsgvo_und_geschaeftsgeheimnisse :
    let dsgvoPersonenbezogen : DSGVO.SachlicherBereich :=
      ⟨.ja, .automatisiert, some false, false⟩
    let dsgvoAnonymisiert : DSGVO.SachlicherBereich :=
      ⟨.nein, .automatisiert, some false, false⟩
    let euNiederlassung : DSGVO.RaeumlicherBereich :=
      ⟨.ja, false, .nein, .nein, false⟩
    let echtesGeheimnis : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien :=
      ⟨some true, some true, some true, some true, some false⟩
    let keinGeheimnis : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien :=
      ⟨some true, some true, some false, some true, some false⟩
    -- DSGVO-Vorrang (EuGH C-439/19): ohne DSGVO-Rechtsgrundlage nein, offen bei none
    openDataDatenschutzrechtlichZulaessig 20250115 dsgvoPersonenbezogen euNiederlassung
      (some true) (some false) = .nein ∧
    openDataDatenschutzrechtlichZulaessig 20250115 dsgvoPersonenbezogen euNiederlassung
      (some true) (some true) = .ja ∧
    openDataDatenschutzrechtlichZulaessig 20250115 dsgvoPersonenbezogen euNiederlassung
      (some true) none = .offen ∧
    -- Unanwendbare DSGVO: eigenständige nationale Zugangssperre liefert dennoch `.nein`, freier Zugang `.ja`, ungeklärt `.offen`!
    openDataDatenschutzrechtlichZulaessig 20250115 dsgvoAnonymisiert euNiederlassung
      (some false) (some false) = .nein ∧
    openDataDatenschutzrechtlichZulaessig 20250115 dsgvoAnonymisiert euNiederlassung
      (some true) (some false) = .ja ∧
    openDataDatenschutzrechtlichZulaessig 20250115 dsgvoAnonymisiert euNiederlassung
      none (some false) = .offen ∧
    -- Geschäftsgeheimnisschutz (Art. 1 Abs. 2 Buchst. d Ziff. iii ↔ Art. 2 Nr. 1 RL 2016/943)
    openDataFreiVonGeschaeftsgeheimnisSperre echtesGeheimnis (some true) = .nein ∧
    openDataFreiVonGeschaeftsgeheimnisSperre echtesGeheimnis (some false) = .ja ∧
    openDataFreiVonGeschaeftsgeheimnisSperre echtesGeheimnis none = .offen ∧
    openDataFreiVonGeschaeftsgeheimnisSperre keinGeheimnis (some true) = .ja := by
  decide

end EuLawLean.OpenData
