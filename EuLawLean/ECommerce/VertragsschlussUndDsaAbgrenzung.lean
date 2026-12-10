import EuLawLean.ECommerce.InformationUndWerbung
import EuLawLean.DSA.Haftung

/-!
# E-Commerce-Richtlinie: Elektronischer Vertragsschluss, Umsetzung und DSA-Abgrenzung (Art. 9–11, 16–22 RL 2000/31/EG; Art. 89, 93 DSA)

Rechtsakt: Richtlinie 2000/31/EG des Europäischen Parlaments und des Rates vom 8. Juni 2000
über bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des
elektronischen Geschäftsverkehrs, im Binnenmarkt („Richtlinie über den elektronischen
Geschäftsverkehr“).

Fassungen und Zitierkonvention:
* **Alle operativen Artikel der RL 2000/31/EG** (Art. 9–11, 16–22) werden streng nach der
  konsolidierten Post-DSA-Fassung vom **17. 2. 2024** (`02000L0031-20240217`) zitiert.
* **Erwägungsgründe (`ErwG`) sowie der durch Art. 89 Abs. 1 DSA gestrichene Art. 15 Abs. 2**
  werden ausschließlich nach der Amtsblatt-Erstfassung ABl. L 178 vom 17. 7. 2000, S. 1
  (`32000L0031`) zitiert.
* **Streichungs-, Umleitungs- und Stichtagsnormen des DSA** (Art. 89 Abs. 1–2, Art. 93 Abs. 2)
  werden streng nach der Amtsblattfassung der Verordnung (EU) 2022/2065 (`32022R2065`) zitiert
  und direkt mit `EuLawLean.DSA.Haftung` verknüpft.

Modelliert:
* **Art. 9 Abs. 1–3 und ErwG 37:** Grundsatz der rechtlichen Wirksamkeit und Gültigkeit
  elektronischer Verträge (Abs. 1; nur rechtliche, keine praktischen Hindernisse nach ErwG 37),
  die vier abschließenden mitgliedstaatlichen Ausnahmekategorien nach Abs. 2 Buchst. a–d
  (Immobilienrechte **mit Gegenausnahme für Mietrechte**, gerichtliche/behördliche/notarielle
  Mitwirkung, **private** Bürgschaften und Sicherheiten außerhalb gewerblicher/beruflicher
  Tätigkeit, Familien- und Erbrecht) sowie die **5-Jahres-Berichtspflicht** nach Abs. 3 (mit
  beidseitigem Grenzbeweis `4` vs. `5` Jahre).
* **Art. 10 Abs. 1–4 und ErwG 39:** Vorvertragliche Informationspflichten (Abs. 1 Buchst. a–d:
  technische Schritte, Speicherung und Zugänglichkeit des Vertragstexts, Eingabefehler-Mittel,
  Vertragssprachen), Angabe einschlägiger Verhaltenskodizes (Abs. 2), Speicher- und
  Reproduzierbarkeit von Vertragsbestimmungen und AGB (Abs. 3) — samt **doppelter Asymmetrie**:
  (1) B2B-Abdingbarkeit gilt nur für Abs. 1 und 2, **nicht** für Abs. 3; (2) die **reine
  E-Mail- und Individualkommunikationsausnahme** des Abs. 4 schließt Abs. 1 und 2 **sogar für
  Verbraucher (B2C)** aus, lässt aber Abs. 3 unberührt!
* **Art. 11 Abs. 1–3 und ErwG 34, 39:** Bestellvorgang — unverzügliche elektronische
  Eingangsbestätigung (Abs. 1 erster Gedankenstrich), **Zugangsvermutung bei Abrufbarkeit**
  (Abs. 1 zweiter Gedankenstrich) und technische Eingabefehler-Korrekturmittel (Abs. 2), jeweils
  B2B-abdingbar — samt der präzisen **Textasymmetrie des Art. 11 Abs. 3**: Bei reiner
  E-Mail- oder Individualkommunikation entfallen **nur Abs. 1 erster Gedankenstrich und Abs. 2**,
  während **Abs. 1 zweiter Gedankenstrich (Zugangsvermutung)** anwendbar bleibt!
* **Art. 16–22 und ErwG 54:** Verhaltenskodizes (Art. 16, einschl. fortbestehendem
  Altverweis „Artikel 5 bis 15“ in Art. 16 Abs. 1 Buchst. a), außergerichtliche Streitbeilegung
  (Art. 17), rasche und vorläufige gerichtliche Klagemöglichkeiten (Art. 18 Abs. 1; sowie
  historische Unterlassungsklagen-Ergänzung RL 98/27/EG in Art. 18 Abs. 2 im Vergleich zur
  verengten Übernahme in Anhang I Nr. `(6)` RL (EU) 2020/1828), Aufsicht und Verbindungsstellen
  (Art. 19), wirksame, verhältnismäßige und abschreckende Sanktionen (Art. 20, ohne
  Strafrechtspflicht nach ErwG 54) sowie beidseitige Stichtags- und Periodenbeweise für
  **Art. 21 Abs. 1** (`20030716` vs. `20030717`, `1` vs. `2` Jahre) und **Art. 22 Abs. 1**
  (`20020116` vs. `20020117`, striktes „vor dem 17. januar 2002“).
* **DSA-Übergang und Streichung der Art. 12–15 (`EuLawLean.DSA.Haftung`-Brücke):**
  Stichtagsgrenze **17. 2. 2024** (`20240216` vs. `20240217` nach Art. 89 und Art. 93 Abs. 2
  VO (EU) 2022/2065), 1:1-Umleitungstabelle nach Art. 89 Abs. 2 DSA (`umleitungArt89Abs2Dsa`:
  Art. 12 → Art. 4 DSA, Art. 13 → Art. 5 DSA, Art. 14 → Art. 6 DSA, Art. 15 → Art. 8 DSA),
  formaler Nachweis des konkreten Rechtsfolgenumschlags am Stichtag für die neu kodifizierte
  verbraucherschutzrechtliche Plattform-Anscheinshaftung nach Art. 6 Abs. 3 DSA
  (`historischesHostingPrivilegArt14Alt` vs. `DSA.haftungsausschlussArt6`) sowie Stichtags-Flag
  (`art15Abs2ErmaechtigungBestehtFort`) für den Wegfall der allgemeinen mitgliedstaatlichen
  Ermächtigung des Art. 15 Abs. 2 RL 2000/31/EG (Art. 8 DSA übernimmt nur Art. 15 Abs. 1;
  selektive unionsrechtliche Einzelregeln des DSA wie Art. 10 und Art. 18 DSA werden hier nicht
  gesondert modelliert).

Lesarten (offene Auslegungsfragen im Normtext):
* `LesartUmgehungErwg39`: Da ErwG 39 bestimmt, dass die Ausnahmen für reine E-Mail- und
  Individualkommunikation (Art. 10 Abs. 4, Art. 11 Abs. 3) nicht zur Umgehung der Pflichten
  führen dürfen, im operativen Artikeltext aber kein ausdrücklicher Umgehungsvorbehalt steht,
  werden `.teleologischMitErwg39Sperre` (Umgehung versperrt die Ausnahme) und
  `.wortlautOhneUmgehungssperre` (reiner Wortlaut ohne Umgehungsprüfung) nebeneinander geführt.

Nicht modelliert:
* **EuGH-Rechtsprechung zur „aktiven Rolle“ beim Hosting-Privileg (Art. 14 alt / Art. 6 DSA):**
  Das vor dem 17. 2. 2024 zu Art. 14 RL 2000/31/EG entwickelte Ausschlusskriterium einer „aktiven
  Rolle“ des Hosting-Anbieters (EuGH Rs. C-324/09 *L'Oréal/eBay*, verb. Rs. C-682/18 & C-683/18
  *YouTube/Cyando*; vgl. auch ErwG 18 und ErwG 24 DSA) ist hier — ebenso wie in
  `EuLawLean.DSA.Haftung` — bewusst nicht formalisiert.
* **Eigenständige DSA-Neuregelungen außerhalb der 1:1-Umleitung:** Art. 7 DSA (Good-Samaritan-
  Klausel, bereits in `EuLawLean.DSA.Haftung` modelliert) sowie selektive Auskunfts- und
  Meldepflichten nach Art. 10 und Art. 18 DSA sind hier nicht gesondert nachgewiesen.
* Nationales Vertragsabschlussrecht (Angebot, Annahme, Dissens, Anfechtung, BGB § 312i) sowie
  die kumulativen Fernabsatz-Informationspflichten und Button-Lösung der Verbraucherrechte-RL
  (RL 2011/83/EU, modelliert in `EuLawLean.Verbraucherrechte`).
* Einzelfallwertungen zu „unverzüglich“ (Art. 11 Abs. 1), „klar, verständlich und unzweideutig“
  (Art. 10 Abs. 1), „angemessene, wirksame und zugängliche technische Mittel“ (Art. 11 Abs. 2),
  „wirksam, verhältnismäßig und abschreckend“ (Art. 20) und Umgehungsabsicht (ErwG 39): diese
  gehen über `Option Bool` ein und liefern bei `none` ehrlich `.offen`.
-/

namespace EuLawLean.ECommerce

open EuLawLean

/-! ## Wörtliche Zitate — Operative Artikel (`02000L0031-20240217`) -/

def art9_1 : Zitat := zitat "02000L0031-20240217" "Art. 9 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, daß ihr Rechtssystem den Abschluß von Verträgen auf \
  elektronischem Wege ermöglicht. Die Mitgliedstaaten stellen insbesondere sicher, daß ihre für \
  den Vertragsabschluß geltenden Rechtsvorschriften weder Hindernisse für die Verwendung \
  elektronischer Verträge bilden noch dazu führen, daß diese Verträge aufgrund des Umstandes, daß \
  sie auf elektronischem Wege zustande gekommen sind, keine rechtliche Wirksamkeit oder Gültigkeit \
  haben."

def art9_2 : Zitat := zitat "02000L0031-20240217" "Art. 9 Abs. 2"
  "Die Mitgliedstaaten können vorsehen, daß Absatz 1 auf alle oder bestimmte Verträge einer der \
  folgenden Kategorien keine Anwendung findet: a) Verträge, die Rechte an Immobilien mit Ausnahme \
  von Mietrechten begründen oder übertragen; b) Verträge, bei denen die Mitwirkung von Gerichten, \
  Behörden oder öffentliche Befugnisse ausübenden Berufen gesetzlich vorgeschrieben ist; c) \
  Bürgschaftsverträge und Verträge über Sicherheiten, die von Personen außerhalb ihrer \
  gewerblichen, geschäftlichen oder beruflichen Tätigkeit eingegangen werden; d) Verträge im \
  Bereich des Familienrechts oder des Erbrechts."

def art9_3 : Zitat := zitat "02000L0031-20240217" "Art. 9 Abs. 3"
  "Die Mitgliedstaaten teilen der Kommission mit, für welche der in Absatz 2 genannten Kategorien \
  sie Absatz 1 nicht anwenden. Die Mitgliedstaaten übermitteln der Kommission alle fünf Jahre \
  einen Bericht über die Anwendung des Absatzes 2, aus dem hervorgeht, aus welchen Gründen es \
  ihres Erachtens weiterhin gerechtfertigt ist, auf die unter Absatz 2 Buchstabe b) fallende \
  Kategorie Absatz 1 nicht anzuwenden."

def art10_1 : Zitat := zitat "02000L0031-20240217" "Art. 10 Abs. 1"
  "Zusätzlich zu den sonstigen Informationspflichten aufgrund des Gemeinschaftsrechts stellen die \
  Mitgliedstaaten sicher, daß — außer im Fall abweichender Vereinbarungen zwischen Parteien, die \
  nicht Verbraucher sind — vom Diensteanbieter zumindest folgende Informationen klar, verständlich \
  und unzweideutig erteilt werden, bevor des Nutzer des Dienstes die Bestellung abgibt: a) die \
  einzelnen technischen Schritte, die zu einem Vertragsabschluß führen; b) Angaben dazu, ob der \
  Vertragstext nach Vertragsabschluß vom Diensteanbieter gespeichert wird und ob er zugänglich sein \
  wird; c) die technischen Mittel zur Erkennung und Korrektur von Eingabefehlern vor Abgabe der \
  Bestellung; d) die für den Vertragsabschluß zur Verfügung stehenden Sprachen."

def art10_2 : Zitat := zitat "02000L0031-20240217" "Art. 10 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, daß — außer im Fall abweichender Vereinbarungen zwischen \
  Parteien, die nicht Verbraucher sind — der Diensteanbieter alle einschlägigen Verhaltenskodizes \
  angibt, denen er sich unterwirft, einschließlich Informationen darüber, wie diese Kodizes auf \
  elektronischem Wege zugänglich sind."

def art10_3 : Zitat := zitat "02000L0031-20240217" "Art. 10 Abs. 3"
  "Die Vertragsbestimmungen und die allgemeinen Geschäftsbedingungen müssen dem Nutzer so zur \
  Verfügung gestellt werden, daß er sie speichern und reproduzieren kann."

def art10_4 : Zitat := zitat "02000L0031-20240217" "Art. 10 Abs. 4"
  "Die Absätze 1 und 2 gelten nicht für Verträge, die ausschließlich durch den Austausch von \
  elektronischer Post oder durch damit vergleichbare individuelle Kommunikation geschlossen werden."

def art11_1 : Zitat := zitat "02000L0031-20240217" "Art. 11 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, daß — außer im Fall abweichender Vereinbarungen zwischen \
  Parteien, die nicht Verbraucher sind — im Fall einer Bestellung durch einen Nutzer auf \
  elektronischem Wege folgende Grundsätze gelten: — Der Diensteanbieter hat den Eingang der \
  Bestellung des Nutzers unverzüglich auf elektronischem Wege zu bestätigen; — Bestellung und \
  Empfangsbestätigung gelten als eingegangen, wenn die Parteien, für die sie bestimmt sind, sie \
  abrufen können."

def art11_2 : Zitat := zitat "02000L0031-20240217" "Art. 11 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, daß — außer im Fall abweichender Vereinbarungen zwischen \
  Parteien, die nicht Verbraucher sind — der Diensteanbieter dem Nutzer angemessene, wirksame und \
  zugängliche technische Mittel zur Verfügung stellt, mit denen er Eingabefehler vor Abgabe der \
  Bestellung erkennen und korrigieren kann."

def art11_3 : Zitat := zitat "02000L0031-20240217" "Art. 11 Abs. 3"
  "Absatz 1 erster Gedankenstrich und Absatz 2 gelten nicht für Verträge, die ausschließlich durch \
  den Austausch von elektronischer Post oder durch vergleichbare individuelle Kommunikation \
  geschlossen werden."

def art16_1_a : Zitat := zitat "02000L0031-20240217" "Art. 16 Abs. 1 Buchst. a"
  "die Handels-, Berufs- und Verbraucherverbände und -organisationen, auf Gemeinschaftsebene \
  Verhaltenkodizes aufzustellen, die zur sachgemäßen Anwendung der Artikel 5 bis 15 beitragen;"

def art17_1 : Zitat := zitat "02000L0031-20240217" "Art. 17 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, daß ihre Rechtsvorschriften bei Streitigkeiten zwischen \
  einem Anbieter eines Dienstes der Informationsgesellschaft und einem Nutzer des Dienstes die \
  Inanspruchnahme der nach innerstaatlichem Recht verfügbaren Verfahren zur außergerichtlichen \
  Beilegung, auch auf geeignetem elektronischem Wege, nicht erschweren."

def art18_1 : Zitat := zitat "02000L0031-20240217" "Art. 18 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, daß die nach innerstaatlichem Recht verfügbaren \
  Klagemöglichkeiten im Zusammenhang mit Diensten der Informationsgesellschaft es ermöglichen, \
  daß rasch Maßnahmen, einschließlich vorläufiger Maßnahmen, getroffen werden können, um eine \
  mutmaßliche Rechtsverletzung abzustellen und zu verhindern, daß den Betroffenen weiterer Schaden \
  entsteht."

def art18_2 : Zitat := zitat "02000L0031-20240217" "Art. 18 Abs. 2"
  "Der Anhang der Richtlinie 98/27/EG wird durch folgende Nummer ergänzt: „11. Richtlinie \
  2000/31/EG des Europäischen Parlaments und des Rates vom 8. Juni 2000 über bestimmte rechtliche \
  Aspekte der Dienste der Informationsgesellschaft, insbesondere des elektronischen \
  Geschäftsverkehrs, im Binnenmarkt (‚Richtlinie über den elektronischen Geschäftsverkehr‘) (ABl. \
  L 178 vom 17.7.2000, S. 1).“"

def art19_1_und_4 : Zitat := zitat "02000L0031-20240217" "Art. 19 Abs. 1"
  "Die Mitgliedstaaten müssen geeignete Aufsichts- und Untersuchungsinstrumente für die wirksame \
  Umsetzung dieser Richtlinie besitzen und stellen sicher, daß die Diensteanbieter ihnen die \
  erforderlichen Informationen zur Verfügung stellen."

def art19_4 : Zitat := zitat "02000L0031-20240217" "Art. 19 Abs. 4"
  "Die Mitgliedstaaten richten Verbindungsstellen ein, die zumindest auf elektronischem Wege \
  zugänglich sind und bei denen Nutzer von Diensten und Diensteanbieter a) allgemeine \
  Informationen über ihre vertraglichen Rechte und Pflichten sowie über die bei Streitfällen zur \
  Verfügung stehenden Beschwerde- und Rechtsbehelfsmechanismen, einschließlich der praktischen \
  Aspekte der Inanspruchnahme dieser Mechanismen, erhalten können; b) Anschriften von Behörden, \
  Vereinigungen und Organisationen erhalten können, von denen sie weitere Informationen oder \
  praktische Unterstützung bekommen können."

def art20 : Zitat := zitat "02000L0031-20240217" "Art. 20"
  "Die Mitgliedstaaten legen die Sanktionen fest, die bei Verstößen gegen die einzelstaatlichen \
  Vorschriften zur Umsetzung dieser Richtlinie anzuwenden sind, und treffen alle geeigneten \
  Maßnahmen, um ihre Durchsetzung sicherzustellen. Die Sanktionen müssen wirksam, verhältnismäßig \
  und abschreckend sein."

def art21_1 : Zitat := zitat "02000L0031-20240217" "Art. 21 Abs. 1"
  "Die Kommission legt dem Europäischen Parlament, dem Rat und dem Wirtschfts- und \
  Sozialausschuß vor dem 17. juli 2003 und danach alle zwei Jahre einen Bericht über die \
  Anwendung dieser Richtlinie vor"

def art21_2_altverweis : Zitat := zitat "02000L0031-20240217" "Art. 21 Abs. 2"
  "In dem Bericht ist auch zu untersuchen, ob angesichts der technischen Entwicklungen zusätzliche \
  Bedingungen für die in den Artikeln 12 und 13 vorgesehene Haftungsfreistellung erforderlich \
  sind und ob die Grundsätze des Binnenmarkts auf nicht angeforderte kommerziellen Kommunikationen \
  mittels elektronischer Post angewendet werden können."

def art22_1 : Zitat := zitat "02000L0031-20240217" "Art. 22 Abs. 1"
  "Die Mitgliedstaaten setzen die erforderlichen Rechts- und Verwaltungsvorschriften in Kraft, um \
  dieser Richtlinie vor dem 17. januar 2002 nachzukommen. Sie setzen die Kommission unverzüglich \
  davon in Kenntnis."

/-! ## Wörtliche Zitate — Erwägungsgründe & gestrichener Art. 15 Abs. 2 (`32000L0031`) sowie DSA (`32022R2065`) -/

def erwg34_empfangsbestaetigung : Zitat := zitat "32000L0031" "ErwG 34"
  "Die Empfangsbestätigung durch den Diensteanbieter kann darin bestehen, daß dieser die bezahlte \
  Dienstleistung online erbringt."

def erwg37_rechtliche_hindernisse : Zitat := zitat "32000L0031" "ErwG 37"
  "Die Verpflichtung der Mitgliedstaaten, Hindernisse für die Verwendung elektronisch geschlossener \
  Verträge zu beseitigen, betrifft nur Hindernisse, die sich aus rechtlichen Anforderungen \
  ergeben, nicht jedoch praktische Hindernisse, die dadurch entstehen, daß in bestimmten Fällen \
  elektronische Mittel nicht genutzt werden können."

def erwg39_keine_umgehung : Zitat := zitat "32000L0031" "ErwG 39"
  "Die in dieser Richtlinie in bezug auf die bereitzustellenden Informationen und die Abgabe von \
  Bestellungen vorgesehenen Ausnahmen von den Vorschriften für Verträge, die ausschließlich durch \
  den Austausch von elektronischer Post oder durch damit vergleichbare individuelle Kommunikation \
  geschlossen werden, sollten nicht dazu führen, daß Anbieter von Diensten der \
  Informationsgesellschaft diese Vorschriften umgehen können."

def erwg54_keine_strafrechtspflicht : Zitat := zitat "32000L0031" "ErwG 54"
  "Die Mitgliedstaaten sind nicht verpflichtet, strafrechtliche Sanktionen für Zuwiderhandlungen \
  gegen innerstaatliche Rechtsvorschriften, die aufgrund dieser Richtlinie erlassen wurden, \
  vorzusehen."

def historisch_art15_2_gestrichen : Zitat := zitat "32000L0031" "Art. 15 Abs. 2"
  "Die Mitgliedstaaten können Anbieter von Diensten der Informationsgesellschaft dazu \
  verpflichten, die zuständigen Behörden unverzüglich über mutmaßliche rechtswidrige Tätigkeiten \
  oder Informationen der Nutzer ihres Dienstes zu unterrichten, oder dazu verpflichten, den \
  zuständigen Behörden auf Verlangen Informationen zu übermitteln, anhand deren die Nutzer ihres \
  Dienstes, mit denen sie Vereinbarungen über die Speicherung geschlossen haben, ermittelt werden \
  können."

def dsa_art89_1 : Zitat := zitat "32022R2065" "Art. 89 Abs. 1"
  "Die Artikel 12 bis 15 der Richtlinie 2000/31/EG werden gestrichen."

def dsa_art89_2 : Zitat := zitat "32022R2065" "Art. 89 Abs. 2"
  "Bezugnahmen auf die Artikel 12 bis 15 der Richtlinie 2000/31/EG gelten jeweils als Bezugnahmen \
  auf die Artikel 4, 5, 6 und 8 dieser Verordnung."

def dsa_art93_2 : Zitat := zitat "32022R2065" "Art. 93 Abs. 2"
  "Diese Verordnung gilt ab dem 17. Februar 2024."

/-! ## Art. 9: Behandlung elektronischer Verträge und 5-Jahres-Berichtspflicht -/

/-- Vertragskategorie im Hinblick auf den Grundsatz des Art. 9 Abs. 1 und den abschließenden
    Ausnahmenkatalog des Art. 9 Abs. 2 Buchst. a–d. -/
inductive VertragsKategorieArt9 where
  /-- Regulärer Vertrag (nicht in Abs. 2 genannt). -/
  | allgemein
  /-- Buchst. a: Vertrag, der Rechte an Immobilien begründet oder überträgt (ohne Mietrechte). -/
  | immobilienRechteOhneMiete
  /-- Buchst. a Gegenausnahme: Immobilien-Mietvertrag („mit Ausnahme von Mietrechten“) — darf
      NICHT vom Grundsatz der elektronischen Wirksamkeit ausgenommen werden! -/
  | immobilienMietrecht
  /-- Buchst. b: Vertrag mit gesetzlich vorgeschriebener Mitwirkung von Gerichten, Behörden oder
      öffentliche Befugnisse ausübenden Berufen (z. B. Notare, ErwG 36). -/
  | mitwirkungGerichtBehoerdeNotar
  /-- Buchst. c: Bürgschafts- oder Sicherheitenvertrag einer Person außerhalb ihrer gewerblichen,
      geschäftlichen oder beruflichen Tätigkeit. -/
  | buergschaftOderSicherheitPrivat
  /-- Buchst. c Gegenausnahme: Bürgschafts- oder Sicherheitenvertrag innerhalb gewerblicher,
      geschäftlicher oder beruflicher Tätigkeit — darf NICHT ausgenommen werden! -/
  | buergschaftOderSicherheitGewerblich
  /-- Buchst. d: Familienrechtlicher oder erbrechtlicher Vertrag. -/
  | familienOderErbrecht
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2: Darf ein Mitgliedstaat diese Vertragskategorie vom Grundsatz des Art. 9 Abs. 1
    ausnehmen? -/
def mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 : VertragsKategorieArt9 → Bool
  | .immobilienRechteOhneMiete => true
  | .mitwirkungGerichtBehoerdeNotar => true
  | .buergschaftOderSicherheitPrivat => true
  | .familienOderErbrecht => true
  | .allgemein => false
  | .immobilienMietrecht => false
  | .buergschaftOderSicherheitGewerblich => false

/-- Art. 9 Abs. 1 und Abs. 2: Muss der Mitgliedstaat den elektronischen Vertragsschluss ermöglichen
    (ohne rechtliche Wirksamkeitshindernisse)?
    * Ist eine Ausnahme nach Abs. 2 nicht zulässig → stets `.ja`.
    * Ist eine Ausnahme nach Abs. 2 zulässig, hängt das Ergebnis davon ab, ob der Mitgliedstaat
      von der Öffnungsklausel Gebrauch gemacht hat (`mitgliedstaatNutztAusnahme`: `some true` →
      `.nein`, `some false` → `.ja`, `none` → ehrlich `.offen`). -/
def elektronischerVertragMussErmoeglichtWerdenArt9
    (kat : VertragsKategorieArt9) (mitgliedstaatNutztAusnahme : Option Bool) : Ergebnis :=
  if !mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 kat then .ja
  else optionBoolNichtZuErgebnis mitgliedstaatNutztAusnahme

/-- Art. 9 Abs. 3 Satz 2: Berichtsintervall von 5 Jahren für fortbestehende Ausnahmen nach
    Art. 9 Abs. 2 Buchst. b. -/
def berichtsintervallJahreArt9Abs3 : Nat := 5

/-- Art. 9 Abs. 3 Satz 2: Ist der periodische Rechtfertigungsbericht zur Ausnahme nach Art. 9
    Abs. 2 Buchst. b nach `jahreSeitLetztemBericht` Jahren fällig? -/
def berichtFaelligArt9Abs3 (jahreSeitLetztemBericht : Nat) : Bool :=
  jahreSeitLetztemBericht ≥ berichtsintervallJahreArt9Abs3

/-! ## Art. 10 und Art. 11: Vorvertragliche Pflichten, Bestellvorgang, B2B-Opt-out & E-Mail-Ausnahme -/

/-- Lesart zur Umgehungsgrenze des ErwG 39 bei reinen E-Mail- und Individualkommunikationsverträgen
    (Art. 10 Abs. 4 und Art. 11 Abs. 3). -/
inductive LesartUmgehungErwg39 where
  /-- Teleologische Lesart nach ErwG 39: Wird die Individualkommunikation gezielt zur Umgehung
      der Art. 10/11 eingesetzt, greift die Ausnahme nicht. -/
  | teleologischMitErwg39Sperre
  /-- Isolierter operativer Wortlaut: Art. 10 Abs. 4 und Art. 11 Abs. 3 enthalten im Artikeltext
      selbst keine Umgehungsklausel. -/
  | wortlautOhneUmgehungssperre
deriving DecidableEq, Repr

/-- Vertragsabschlusskontext für die Anwendbarkeit der Pflichten aus Art. 10 und Art. 11. -/
structure VertragsAbschlussKontextArt10Art11 where
  /-- Ist der Nutzer Verbraucher i. S. d. Art. 2 Buchst. e? (`some true` = B2C, `some false` =
      B2B, `none` = Dual-Use/Status ungeklärt → `.offen`). -/
  nutzerIstVerbraucher : Option Bool
  /-- Haben die Parteien eine abweichende Vereinbarung (Opt-out) getroffen?
      Nach Art. 10 Abs. 1–2 und Art. 11 Abs. 1–2 nur wirksam, wenn keine Partei Verbraucher ist! -/
  abweichendeVereinbarungGetroffen : Bool
  /-- Wird der Vertrag ausschließlich durch den Austausch von elektronischer Post oder durch damit
      vergleichbare individuelle Kommunikation geschlossen (Art. 10 Abs. 4, Art. 11 Abs. 3)? -/
  ausschliesslichIndividuelleEMailKommunikation : Bool
  /-- ErwG 39: Dient der Einsatz individueller Kommunikation der gezielten Umgehung der Art. 10
      oder Art. 11? -/
  umgehungNachErwg39 : Option Bool
deriving DecidableEq, Repr

/-- Hilfsfunktion: Greift die B2B-Abdingbarkeit („außer im Fall abweichender Vereinbarungen
    zwischen Parteien, die nicht Verbraucher sind“)? -/
def b2bOptOutWirksam (k : VertragsAbschlussKontextArt10Art11) : Ergebnis :=
  if !k.abweichendeVereinbarungGetroffen then .nein
  else optionBoolNichtZuErgebnis k.nutzerIstVerbraucher

/-- Hilfsfunktion: Greift die reine E-Mail- und Individualkommunikationsausnahme (Art. 10 Abs. 4,
    Art. 11 Abs. 3) unter Berücksichtigung der gewählten ErwG-39-Lesart?
    Wichtig: Sie hängt **nicht** von der Verbrauchereigenschaft ab — sie trifft auch B2C! -/
def reineEMailAusnahmeGreift (l : LesartUmgehungErwg39)
    (k : VertragsAbschlussKontextArt10Art11) : Ergebnis :=
  if !k.ausschliesslichIndividuelleEMailKommunikation then .nein
  else
    match l with
    | .wortlautOhneUmgehungssperre => .ja
    | .teleologischMitErwg39Sperre => optionBoolNichtZuErgebnis k.umgehungNachErwg39

/-- Art. 10 Abs. 1 und Abs. 2 (vorvertragliche Infos Buchst. a–d und Verhaltenskodizes):
    Gelten diese Pflichten im konkreten Abschlusskontext?
    Sie entfallen sowohl bei wirksamem B2B-Opt-out als auch bei reiner E-Mail-Kommunikation
    (selbst gegenüber Verbrauchern!). -/
def art10Abs1Und2PflichtGilt (l : LesartUmgehungErwg39)
    (k : VertragsAbschlussKontextArt10Art11) : Ergebnis :=
  ergebnisUnd (ergebnisNicht (b2bOptOutWirksam k))
    (ergebnisNicht (reineEMailAusnahmeGreift l k))

/-- Art. 10 Abs. 3 (Speicher- und Reproduzierbarkeit von Vertragsbestimmungen und AGB):
    **Weder B2B-abdingbar noch durch Art. 10 Abs. 4 bei reiner E-Mail-Kommunikation ausgeschlossen!**
    Gilt stets (`.ja`) im Anwendungsbereich elektronischer Verträge.
    Hinweis: Das zugehörige Lemma `art10_3_stets_zwingend` hält diese strukturelle Invarianz im
    Modell fest und ergänzt den materiellen Vergleichsnachweis
    `art10_und_art11_b2b_optout_und_reine_email_asymmetrie` (sowie `art10_eingehalten_beispiele`). -/
def art10Abs3AgbSpeicherbarkeitGilt (_k : VertragsAbschlussKontextArt10Art11) : Ergebnis := .ja

/-- Art. 11 Abs. 1 erster Gedankenstrich (unverzügliche elektronische Eingangsbestätigung) und
    Art. 11 Abs. 2 (Eingabefehler-Korrekturmittel):
    Entfallen bei wirksamem B2B-Opt-out UND (nach Art. 11 Abs. 3) bei reinem E-Mail-Vertrag
    (auch gegenüber Verbrauchern!). -/
def art11BestaetigungUndKorrekturPflichtGilt (l : LesartUmgehungErwg39)
    (k : VertragsAbschlussKontextArt10Art11) : Ergebnis :=
  ergebnisUnd (ergebnisNicht (b2bOptOutWirksam k))
    (ergebnisNicht (reineEMailAusnahmeGreift l k))

/-- Art. 11 Abs. 1 zweiter Gedankenstrich (**Zugangsvermutung bei Abrufbarkeit**):
    „Bestellung und Empfangsbestätigung gelten als eingegangen, wenn die Parteien, für die sie
    bestimmt sind, sie abrufen können.“
    **Kritische Textasymmetrie:** Art. 11 Abs. 3 schließt ausdrücklich **nur** Abs. 1 erster
    Gedankenstrich und Abs. 2 aus — die Zugangsvermutung des Abs. 1 zweiter Gedankenstrich bleibt
    daher auch bei reinen E-Mail-Verträgen anwendbar (nur B2B-Opt-out nach Abs. 1 Einleitung
    kann sie abbedingen)! -/
def art11Abs1ZugangsvermutungGilt (k : VertragsAbschlussKontextArt10Art11) : Ergebnis :=
  ergebnisNicht (b2bOptOutWirksam k)

/-- Materielle Erfüllungsprüfung für Art. 10 Abs. 1–3 (sofern die jeweilige Pflicht gilt). -/
structure ErfuellungArt10 where
  kontext : VertragsAbschlussKontextArt10Art11
  /-- Abs. 1 Einleitung: Klar, verständlich und unzweideutig vor Abgabe der Bestellung? -/
  vorBestellungKlarVerstaendlich : Option Bool
  /-- Abs. 1 Buchst. a–d: Technische Schritte, Vertragstextspeicherung und -zugang,
      Eingabefehler-Mittel und verfügbare Sprachen mitgeteilt? -/
  abs1BuchstADVollstaendig : Bool
  /-- Abs. 2: Einschlägige Verhaltenskodizes und elektronischer Zugang angegeben (falls sich der
      Anbieter Kodizes unterwirft)? -/
  abs2KodizesAngegeben : Bool
  /-- Abs. 3: Vertragsbestimmungen und AGB speicher- und reproduzierbar bereitgestellt? -/
  abs3AgbSpeicherUndReproduzierbar : Option Bool
deriving DecidableEq, Repr

/-- Gesamtprüfung der Einhaltung von Art. 10 Abs. 1–3. -/
def art10Eingehalten (l : LesartUmgehungErwg39) (e : ErfuellungArt10) : Ergebnis :=
  let teil12 : Ergebnis :=
    match art10Abs1Und2PflichtGilt l e.kontext with
    | .nein => .ja
    | .offen =>
      -- Wenn Abs. 1–2 sicher verletzt wären, bleibt bei offener Pflichtgeltung alles offen;
      -- wenn Abs. 1–2 sicher erfüllt sind, schadet offene Pflichtgeltung nicht.
      if e.abs1BuchstADVollstaendig && e.abs2KodizesAngegeben &&
          e.vorBestellungKlarVerstaendlich == some true then .ja
      else .offen
    | .ja =>
      if !e.abs1BuchstADVollstaendig || !e.abs2KodizesAngegeben then .nein
      else optionBoolZuErgebnis e.vorBestellungKlarVerstaendlich
  ergebnisUnd teil12 (optionBoolZuErgebnis e.abs3AgbSpeicherUndReproduzierbar)

/-- Prüfung des Zugangs nach Art. 11 Abs. 1 zweiter Gedankenstrich (Abrufbarkeitsregel). -/
def giltAlsEingegangenArt11Abs1 (k : VertragsAbschlussKontextArt10Art11)
    (fuerEmpfaengerAbrufbar : Option Bool) : Ergebnis :=
  ergebnisUnd (art11Abs1ZugangsvermutungGilt k) (optionBoolZuErgebnis fuerEmpfaengerAbrufbar)

/-! ## Art. 16–22: Umsetzung, Durchsetzung und gesetzliche Stichtage/Perioden -/

/-- Sachverhalt zur mitgliedstaatlichen Durchsetzungs- und Umsetzungsarchitektur (Art. 17–20). -/
structure DurchsetzungMitgliedstaatArt17Bis20 where
  /-- Art. 17 Abs. 1: Erschweren nationale Vorschriften die außergerichtliche Streitbeilegung
      (einschließlich auf elektronischem Wege) nicht? -/
  adrNichtErschwert : Option Bool
  /-- Art. 18 Abs. 1: Ermöglichen Klagemöglichkeiten rasche und vorläufige Maßnahmen zur
      Abstellung mutmaßlicher Rechtsverletzungen und Schadensverhinderung? -/
  rascheVorlaeufigeKlageMoeglich : Option Bool
  /-- Art. 19 Abs. 1 und 4: Bestehen geeignete Aufsichts- und Untersuchungsinstrumente sowie
      zumindest elektronisch zugängliche Verbindungsstellen? -/
  aufsichtUndElektronischeVerbindungsstelle : Option Bool
  /-- Art. 20: Sind die nationalen Sanktionen wirksam, verhältnismäßig und abschreckend
      (ErwG 54: Strafrecht nicht zwingend erforderlich)? -/
  sanktionenWirksamVerhaeltnismaessigAbschreckend : Option Bool
deriving DecidableEq, Repr

/-- Art. 17–20: Erfüllt der Mitgliedstaat die Durchsetzungsanforderungen? -/
def durchsetzungKonformArt17Bis20 (d : DurchsetzungMitgliedstaatArt17Bis20) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis d.adrNichtErschwert)
    (ergebnisUnd (optionBoolZuErgebnis d.rascheVorlaeufigeKlageMoeglich)
      (ergebnisUnd (optionBoolZuErgebnis d.aufsichtUndElektronischeVerbindungsstelle)
        (optionBoolZuErgebnis d.sanktionenWirksamVerhaeltnismaessigAbschreckend)))

/-- Art. 22 Abs. 1: Umsetzungsstichtag „vor dem 17. januar 2002“ (`20020117`, streng `<`). -/
def umsetzungsStichtagArt22Abs1 : DatumZahl := 20020117

/-- Art. 22 Abs. 1: Wurde die Richtlinie rechtzeitig „vor dem 17. januar 2002“ umgesetzt? -/
def umsetzungFristgerechtArt22Abs1 (inkrafttreten : DatumZahl) : Bool :=
  inkrafttreten < umsetzungsStichtagArt22Abs1

/-- Art. 21 Abs. 1: Stichtag für den ersten Anwendungsbericht der Kommission „vor dem
    17. juli 2003“ (`20030717`, streng `<`) sowie 2-Jahres-Folgeintervall. -/
def erstberichtStichtagArt21Abs1 : DatumZahl := 20030717

def folgeberichtIntervallJahreArt21Abs1 : Nat := 2

def erstberichtFristgerechtArt21Abs1 (vorlageDatum : DatumZahl) : Bool :=
  vorlageDatum < erstberichtStichtagArt21Abs1

def folgeberichtFaelligArt21Abs1 (jahreSeitLetztemBericht : Nat) : Bool :=
  jahreSeitLetztemBericht ≥ folgeberichtIntervallJahreArt21Abs1

/-! ## DSA-Übergang und Streichung der Art. 12–15 (`EuLawLean.DSA.Haftung`-Brücke) -/

/-- Stichtag der Streichung von Art. 12–15 RL 2000/31/EG und Geltungsbeginn der Art. 4–8 DSA:
    **17. Februar 2024** (`20240217`, Art. 89 i. V. m. Art. 93 Abs. 2 VO (EU) 2022/2065). -/
def stichtagDsaStreichungArt12Bis15 : DatumZahl := 20240217

/-- Anwendbares Haftungsregime für Vermittlungsdienste vor und ab dem 17. 2. 2024. -/
inductive VermittlerHaftungsRegime where
  /-- Vor dem 17. 2. 2024 (`datum < 20240217`): Art. 12–15 RL 2000/31/EG (über nationale
      Umsetzung). -/
  | altECommerceArt12Bis15
  /-- Ab dem 17. 2. 2024 (`datum ≥ 20240217`): Art. 12–15 RL 2000/31/EG sind gestrichen
      (Art. 89 Abs. 1 DSA); es gelten unmittelbar Art. 4–8 VO (EU) 2022/2065 (DSA). -/
  | neuDsaArt4Bis8Unmittelbar
deriving DecidableEq, Repr

/-- Bestimmt das geltende Vermittler-Haftungsregime anhand des Stichtags 17. 2. 2024
    (Art. 89 Abs. 1 und Art. 93 Abs. 2 DSA). -/
def massgeblichesVermittlerRegime (datum : DatumZahl) : VermittlerHaftungsRegime :=
  if datum < stichtagDsaStreichungArt12Bis15 then .altECommerceArt12Bis15
  else .neuDsaArt4Bis8Unmittelbar

/-- Die vier durch Art. 89 Abs. 1 DSA gestrichenen Artikel der RL 2000/31/EG. -/
inductive GestrichenerArtikelArt12Bis15 where
  | art12ReineDurchleitung
  | art13Caching
  | art14Hosting
  | art15KeineAllgemeineUeberwachung
deriving DecidableEq, Repr

/-- Korrespondierende Zielartikel im DSA gemäß der Umleitungsnorm des Art. 89 Abs. 2 DSA. -/
inductive ZielArtikelDsaArt89Abs2 where
  | art4DsaReineDurchleitung
  | art5DsaCaching
  | art6DsaHosting
  | art8DsaKeineAllgemeineUeberwachung
deriving DecidableEq, Repr

/-- Art. 89 Abs. 2 DSA: Verbindliche 1:1-Umleitung von Bezugnahmen auf Art. 12–15 RL 2000/31/EG
    (einschließlich der im Konsolidierungstext verbliebenen Altverweise in Art. 16 Abs. 1
    Buchst. a und Art. 21 Abs. 2 RL 2000/31/EG!). -/
def umleitungArt89Abs2Dsa : GestrichenerArtikelArt12Bis15 → ZielArtikelDsaArt89Abs2
  | .art12ReineDurchleitung => .art4DsaReineDurchleitung
  | .art13Caching => .art5DsaCaching
  | .art14Hosting => .art6DsaHosting
  | .art15KeineAllgemeineUeberwachung => .art8DsaKeineAllgemeineUeberwachung

/-- Historisches Hosting-Privileg nach dem **gestrichenen Art. 14 RL 2000/31/EG** (vor dem
    17. 2. 2024): kannte — anders als Art. 6 Abs. 3 DSA — keine kodifizierte
    verbraucherschutzrechtliche Plattform-Anscheinshaftung.
    **Abgrenzung (bewusst nicht modelliert):** Das bereits unter Art. 14 RL 2000/31/EG geltende
    EuGH-Ausschlusskriterium der „aktiven Rolle“ (EuGH Rs. C-324/09 *L'Oréal/eBay*, verb.
    Rs. C-682/18 & C-683/18 *YouTube/Cyando*; vgl. auch ErwG 18 und ErwG 24 DSA) ist hier —
    ebenso wie in `EuLawLean.DSA.Haftung` — bewusst nicht formalisiert; der Vergleich isoliert
    damit bei einem ansonsten neutralen Hosting-Anbieter die neue Kodifizierung des Art. 6 Abs. 3
    DSA. -/
def historischesHostingPrivilegArt14Alt (h : DSA.Hosting) (a : DSA.Anspruch) : Ergebnis :=
  if h.nutzerUntersteht then .nein
  else
    let kenntnis := h.tatsaechlicheKenntnis || (a.schadenersatz && h.bewusstsein)
    if kenntnis && !h.zuegigGehandelt then .nein
    else .ja

/-- Zeitabhängige Brücke zwischen historischem Art. 14 RL 2000/31/EG (`datum < 20240217`) und
    geltendem `EuLawLean.DSA.haftungsausschlussArt6` (`datum ≥ 20240217`). -/
def hostingHaftungsausschlussNachDatum (datum : DatumZahl) (h : DSA.Hosting) (a : DSA.Anspruch) :
    Ergebnis :=
  match massgeblichesVermittlerRegime datum with
  | .altECommerceArt12Bis15 => historischesHostingPrivilegArt14Alt h a
  | .neuDsaArt4Bis8Unmittelbar => DSA.haftungsausschlussArt6 h a

/-- Prüft, ob die frühere allgemeine nationale Ermächtigung des **Art. 15 Abs. 2 RL 2000/31/EG**
    (allgemeine nationale Melde- und Nutzeridentifikationspflichten) am Stichtag `datum` noch
    über RL 2000/31/EG besteht.
    Ab `20240217` ersatzlos gestrichen (Art. 8 DSA übernimmt nur Art. 15 Abs. 1; selektive
    Ersatzregeln im DSA sind Art. 10 und Art. 18 DSA). -/
def art15Abs2ErmaechtigungBestehtFort (datum : DatumZahl) : Bool :=
  datum < stichtagDsaStreichungArt12Bis15

/-! ## Beispiele, beidseitige Grenzbeweise und Theoreme -/

/-- Art. 9 Abs. 1–3:
    * Mietrechte (Gegenausnahme Buchst. a) und gewerbliche Bürgschaften (Gegenausnahme Buchst. c)
      dürfen von Mitgliedstaaten **niemals** vom elektronischen Vertragsschluss ausgenommen werden.
    * Immobilienübertragung ohne Miete, Behörden- und Notarmitwirkung, private Bürgschaften und
      Familien- und Erbrecht dürfen ausgenommen werden (offene nationale Nutzung → `.offen`).
    * **Beidseitiger Grenzbeweis** zur 5-Jahres-Berichtspflicht (Art. 9 Abs. 3): `4` Jahre →
      `false` vs. `5` Jahre → `true`. -/
theorem art9_elektronische_vertraege_ausnahmen_und_5_jahres_grenze :
    mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 .immobilienRechteOhneMiete = true ∧
    mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 .immobilienMietrecht = false ∧
    mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 .mitwirkungGerichtBehoerdeNotar = true ∧
    mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 .buergschaftOderSicherheitPrivat = true ∧
    mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 .buergschaftOderSicherheitGewerblich = false ∧
    mitgliedstaatlicheAusnahmeZulaessigArt9Abs2 .familienOderErbrecht = true ∧
    -- Gegenausnahmen sind auch bei `some true` stets zwingend zu ermöglichen:
    elektronischerVertragMussErmoeglichtWerdenArt9 .immobilienMietrecht (some true) = .ja ∧
    elektronischerVertragMussErmoeglichtWerdenArt9 .buergschaftOderSicherheitGewerblich (some true) = .ja ∧
    -- Zulässige Ausnahme bei offener nationaler Umsetzung -> ehrlich .offen:
    elektronischerVertragMussErmoeglichtWerdenArt9 .immobilienRechteOhneMiete none = .offen ∧
    elektronischerVertragMussErmoeglichtWerdenArt9 .immobilienRechteOhneMiete (some true) = .nein ∧
    -- Beidseitige Grenze Art. 9 Abs. 3 (alle 5 Jahre):
    berichtFaelligArt9Abs3 4 = false ∧
    berichtFaelligArt9Abs3 5 = true := by
  decide

/-- Art. 10 und Art. 11 (B2C vs. B2B-Opt-out und die präzise Textasymmetrie bei reinen
    E-Mail-Verträgen):
    * **B2C-Vertrag im Webshop:** Art. 10 Abs. 1–2, Art. 10 Abs. 3, Art. 11 Abs. 1 (beide
      Gedankenstriche) und Art. 11 Abs. 2 gelten selbst bei versuchtem Opt-out (`.ja`)!
    * **B2B-Vertrag mit Opt-out:** Art. 10 Abs. 1–2 und Art. 11 Abs. 1–2 sind wirksam abbedungen
      (`.nein`), **Art. 10 Abs. 3 (AGB speichern/reproduzieren) bleibt jedoch zwingend (`.ja`)!**
    * **Reiner E-Mail-Vertrag mit Verbraucher (B2C, ohne Umgehung):**
      - Art. 10 Abs. 1–2 entfallen **sogar für Verbraucher** (`.nein`)!
      - Art. 10 Abs. 3 (AGB speichern/reproduzieren) **bleibt anwendbar** (`.ja`)!
      - Art. 11 Abs. 1 erster Gedankenstrich (Eingangsbestätigung) und Art. 11 Abs. 2
        (Korrekturmittel) entfallen **sogar für Verbraucher** (`.nein`)!
      - **Art. 11 Abs. 1 zweiter Gedankenstrich (Zugangsvermutung bei Abrufbarkeit) bleibt
        hingegen anwendbar (`.ja`)**, weil Art. 11 Abs. 3 ihn ausdrücklich nicht ausnimmt!
    * **ErwG-39-Umgehungslesart:** Bei gezielter Umgehung trennt `.teleologischMitErwg39Sperre`
      (`.ja`) von `.wortlautOhneUmgehungssperre` (`.nein`). -/
theorem art10_und_art11_b2b_optout_und_reine_email_asymmetrie :
    let webshopB2CMitOptOutVersuch : VertragsAbschlussKontextArt10Art11 := {
      nutzerIstVerbraucher := some true
      abweichendeVereinbarungGetroffen := true
      ausschliesslichIndividuelleEMailKommunikation := false
      umgehungNachErwg39 := some false
    }
    let webshopB2BMitOptOut : VertragsAbschlussKontextArt10Art11 := {
      nutzerIstVerbraucher := some false
      abweichendeVereinbarungGetroffen := true
      ausschliesslichIndividuelleEMailKommunikation := false
      umgehungNachErwg39 := some false
    }
    let reineEMailB2C : VertragsAbschlussKontextArt10Art11 := {
      nutzerIstVerbraucher := some true
      abweichendeVereinbarungGetroffen := false
      ausschliesslichIndividuelleEMailKommunikation := true
      umgehungNachErwg39 := some false
    }
    let reineEMailB2CUmgehung : VertragsAbschlussKontextArt10Art11 :=
      { reineEMailB2C with umgehungNachErwg39 := some true }
    -- 1. B2C-Opt-out-Versuch ist unwirksam:
    art10Abs1Und2PflichtGilt .teleologischMitErwg39Sperre webshopB2CMitOptOutVersuch = .ja ∧
    art11BestaetigungUndKorrekturPflichtGilt .teleologischMitErwg39Sperre webshopB2CMitOptOutVersuch = .ja ∧
    art11Abs1ZugangsvermutungGilt webshopB2CMitOptOutVersuch = .ja ∧
    -- 2. B2B-Opt-out schaltet Art. 10 Abs. 1–2 und Art. 11 Abs. 1–2 ab, NICHT Art. 10 Abs. 3:
    art10Abs1Und2PflichtGilt .teleologischMitErwg39Sperre webshopB2BMitOptOut = .nein ∧
    art10Abs3AgbSpeicherbarkeitGilt webshopB2BMitOptOut = .ja ∧
    art11BestaetigungUndKorrekturPflichtGilt .teleologischMitErwg39Sperre webshopB2BMitOptOut = .nein ∧
    art11Abs1ZugangsvermutungGilt webshopB2BMitOptOut = .nein ∧
    -- 3. Reiner E-Mail-Vertrag mit Verbraucher (B2C): Art. 10 Abs. 1–2 & Art. 11 Abs. 1 Str. 1 & Abs. 2
    --    entfallen, ABER Art. 10 Abs. 3 UND Art. 11 Abs. 1 Str. 2 (Zugangsvermutung) bleiben bestehen!
    art10Abs1Und2PflichtGilt .teleologischMitErwg39Sperre reineEMailB2C = .nein ∧
    art10Abs3AgbSpeicherbarkeitGilt reineEMailB2C = .ja ∧
    art11BestaetigungUndKorrekturPflichtGilt .teleologischMitErwg39Sperre reineEMailB2C = .nein ∧
    art11Abs1ZugangsvermutungGilt reineEMailB2C = .ja ∧
    giltAlsEingegangenArt11Abs1 reineEMailB2C (some true) = .ja ∧
    -- 4. ErwG-39-Lesartentrennung bei gezielter Umgehung:
    art10Abs1Und2PflichtGilt .teleologischMitErwg39Sperre reineEMailB2CUmgehung = .ja ∧
    art10Abs1Und2PflichtGilt .wortlautOhneUmgehungssperre reineEMailB2CUmgehung = .nein := by
  decide

/-- Strukturelles Invarianzlemma zu Art. 10 Abs. 3 (ergänzend zum materiellen Vergleichsnachweis
    `art10_und_art11_b2b_optout_und_reine_email_asymmetrie` und zu `art10_eingehalten_beispiele`):
    Die modellierte Pflicht zur speicher- und reproduzierbaren Bereitstellung der AGB hängt weder
    von einem B2B-Opt-out noch von reiner E-Mail-Kommunikation ab und liefert stets `.ja`. -/
theorem art10_3_stets_zwingend (k : VertragsAbschlussKontextArt10Art11) :
    art10Abs3AgbSpeicherbarkeitGilt k = .ja := rfl

/-- Art. 10 Abs. 1–3 Gesamteinhaltung (`art10Eingehalten`):
    * Vollständig erfüllt → `.ja`.
    * Fehlende AGB-Speicherbarkeit nach Abs. 3 führt **selbst bei reinem E-Mail-Vertrag** oder
      **B2B-Opt-out** zu `.nein`!
    * Offene Verständlichkeit vor Bestellung bei B2C-Webshop → ehrlich `.offen`. -/
theorem art10_eingehalten_beispiele :
    let b2cWebshop : VertragsAbschlussKontextArt10Art11 :=
      ⟨some true, false, false, some false⟩
    let b2cReineEMail : VertragsAbschlussKontextArt10Art11 :=
      ⟨some true, false, true, some false⟩
    art10Eingehalten .teleologischMitErwg39Sperre
      ⟨b2cWebshop, some true, true, true, some true⟩ = .ja ∧
    art10Eingehalten .teleologischMitErwg39Sperre
      ⟨b2cWebshop, none, true, true, some true⟩ = .offen ∧
    -- Reiner E-Mail-Vertrag ohne Abs. 1–2-Infos, aber mit Abs. 3 AGB-Speicherbarkeit -> .ja:
    art10Eingehalten .teleologischMitErwg39Sperre
      ⟨b2cReineEMail, some false, false, false, some true⟩ = .ja ∧
    -- Reiner E-Mail-Vertrag ohne Abs. 3 AGB-Speicherbarkeit -> .nein!
    art10Eingehalten .teleologischMitErwg39Sperre
      ⟨b2cReineEMail, some true, true, true, some false⟩ = .nein := by
  decide

/-- Strukturelles Invarianzlemma zu Art. 11 Abs. 3 (ergänzend zum materiellen Vergleichsnachweis
    `art10_und_art11_b2b_optout_und_reine_email_asymmetrie`): Die modellierte Zugangsvermutung nach
    Art. 11 Abs. 1 zweiter Gedankenstrich ist gegenüber dem Wechsel auf reine E-Mail-Kommunikation
    invariant und hängt allein von einer wirksamen B2B-Abbedingung ab. -/
theorem art11_1_zugangsvermutung_invariant_gegenueber_reiner_email
    (k : VertragsAbschlussKontextArt10Art11) (emailFlag : Bool) :
    art11Abs1ZugangsvermutungGilt
      { k with ausschliesslichIndividuelleEMailKommunikation := emailFlag } =
      art11Abs1ZugangsvermutungGilt k := rfl

/-- Art. 17–22: Durchsetzungsprüfung und beidseitige Stichtags- und Periodengrenzen für
    * Art. 22 Abs. 1 („vor dem 17. januar 2002“: `20020116` vs. `20020117`),
    * Art. 21 Abs. 1 („vor dem 17. juli 2003“: `20030716` vs. `20030717`, sowie `1` vs. `2` Jahre). -/
theorem art17_bis_22_durchsetzung_und_beidseitige_fristgrenzen :
    durchsetzungKonformArt17Bis20 ⟨some true, some true, some true, some true⟩ = .ja ∧
    durchsetzungKonformArt17Bis20 ⟨some true, some false, some true, some true⟩ = .nein ∧
    durchsetzungKonformArt17Bis20 ⟨some true, some true, some true, none⟩ = .offen ∧
    -- Art. 22 Abs. 1 (strikt < 20020117):
    umsetzungFristgerechtArt22Abs1 20020116 = true ∧
    umsetzungFristgerechtArt22Abs1 20020117 = false ∧
    -- Art. 21 Abs. 1 (strikt < 20030717 und alle 2 Jahre):
    erstberichtFristgerechtArt21Abs1 20030716 = true ∧
    erstberichtFristgerechtArt21Abs1 20030717 = false ∧
    folgeberichtFaelligArt21Abs1 1 = false ∧
    folgeberichtFaelligArt21Abs1 2 = true := by
  decide

/-- **DSA-Übergangs- und Abgrenzungsbrücke (Art. 89 & Art. 93 Abs. 2 VO (EU) 2022/2065 ↔
    `EuLawLean.DSA.Haftung`):**
    * **Beidseitiger Stichtagsbeweis `20240216` vs. `20240217`:**
      - Am `20240216` galten Art. 12–15 RL 2000/31/EG noch (einschl. Art. 15 Abs. 2).
      - Ab `20240217` sind Art. 12–15 RL 2000/31/EG gestrichen und Art. 4–8 DSA unmittelbar
        anwendbar; die 1:1-Umleitung des Art. 89 Abs. 2 DSA lenkt Bezugnahmen (wie Art. 16
        Abs. 1 Buchst. a RL 2000/31/EG) auf Art. 4, 5, 6 und 8 DSA um.
    * **Konkreter Haftungsumschlag am Stichtag `20240216` → `20240217`:**
      Eine ahnungslose, im Übrigen neutrale Fernabsatz-Online-Plattform, die beim
      Durchschnittsverbraucher den Eindruck eines eigenen Angebots erweckt
      (`eindruckEigenesAngebot := .ja`), war bei verbraucherschutzrechtlicher Haftung unter dem
      gestrichenen Art. 14 RL 2000/31/EG am `20240216` noch privilegiert (`.ja`), verliert das
      Privileg jedoch ab `20240217` über **Art. 6 Abs. 3 DSA**
      (`EuLawLean.DSA.haftungsausschlussArt6` → `.nein`).
      **Hinweis zur aktiven Rolle:** Das schon vor dem `20240217` unter Art. 14 RL 2000/31/EG
      geltende EuGH-Ausschlusskriterium der „aktiven Rolle“ (*L'Oréal/eBay* Rs. C-324/09,
      *YouTube/Cyando* verb. Rs. C-682/18 & C-683/18; vgl. ErwG 18 und ErwG 24 DSA) ist hier —
      wie in `EuLawLean.DSA.Haftung` — bewusst nicht modelliert; das Theorem setzt daher einen
      neutralen Hosting-Dienst (`DSA.ahnungslos`) voraus und isoliert präzise die neu kodifizierte
      Anscheinshaftung des Art. 6 Abs. 3 DSA.
    * Zudem verknüpft die Brücke direkt `DSA.haftungsausschlussArt4` und
      `DSA.haftungsausschlussArt5` für die umgeleiteten Durchleitungs- und Caching-Tatbestände. -/
theorem dsa_art89_stichtag_20240216_vs_20240217_und_haftungsumschlag :
    let plattformMitAnschein : DSA.Hosting := {
      DSA.ahnungslos with
        fernabsatzPlattform := true
        eindruckEigenesAngebot := .ja
    }
    -- Beidseitiger Stichtagsbeweis 16. 2. 2024 vs. 17. 2. 2024:
    massgeblichesVermittlerRegime 20240216 = .altECommerceArt12Bis15 ∧
    massgeblichesVermittlerRegime 20240217 = .neuDsaArt4Bis8Unmittelbar ∧
    art15Abs2ErmaechtigungBestehtFort 20240216 = true ∧
    art15Abs2ErmaechtigungBestehtFort 20240217 = false ∧
    -- 1:1-Umleitung nach Art. 89 Abs. 2 DSA:
    umleitungArt89Abs2Dsa .art12ReineDurchleitung = .art4DsaReineDurchleitung ∧
    umleitungArt89Abs2Dsa .art13Caching = .art5DsaCaching ∧
    umleitungArt89Abs2Dsa .art14Hosting = .art6DsaHosting ∧
    umleitungArt89Abs2Dsa .art15KeineAllgemeineUeberwachung = .art8DsaKeineAllgemeineUeberwachung ∧
    -- Konkreter Rechtsfolgenumschlag am Stichtag (Art. 14 alt vs. Art. 6 Abs. 3 DSA):
    hostingHaftungsausschlussNachDatum 20240216 plattformMitAnschein
      DSA.verbraucherschutzrechtlich = .ja ∧
    hostingHaftungsausschlussNachDatum 20240217 plattformMitAnschein
      DSA.verbraucherschutzrechtlich = .nein ∧
    -- Direkte Übereinstimmung mit EuLawLean.DSA.Haftung ab 17. 2. 2024:
    DSA.haftungsausschlussArt4 DSA.neutralerZugang = .ja ∧
    DSA.haftungsausschlussArt5 DSA.ordentlicherCache = .ja := by
  decide

/-- Allgemeinsatz zum DSA-Übergang: Für jedes Datum `d ≥ 20240217` stimmt die
    Vermittler-Hostingprüfung identisch mit `EuLawLean.DSA.haftungsausschlussArt6` überein, und
    Art. 15 Abs. 2 RL 2000/31/EG besteht nicht mehr fort. -/
theorem dsa_ab_20240217_identisch_mit_dsa_art6 (d : DatumZahl) (hd : 20240217 ≤ d)
    (h : DSA.Hosting) (a : DSA.Anspruch) :
    hostingHaftungsausschlussNachDatum d h a = DSA.haftungsausschlussArt6 h a ∧
    art15Abs2ErmaechtigungBestehtFort d = false := by
  have hlt : ¬ d < stichtagDsaStreichungArt12Bis15 := Nat.not_lt.mpr hd
  simp [hostingHaftungsausschlussNachDatum, massgeblichesVermittlerRegime,
    art15Abs2ErmaechtigungBestehtFort, hlt]

end EuLawLean.ECommerce
