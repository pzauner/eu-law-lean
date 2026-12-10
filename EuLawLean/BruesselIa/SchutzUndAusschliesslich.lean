import EuLawLean.BruesselIa.GeltungUndGerichtsstaende

/-!
# Brüssel-Ia-Verordnung: Schutzgerichtsstände, ausschließliche Zuständigkeiten, Prorogation und Einlassung (Art. 17–26 VO (EU) Nr. 1215/2012)

Fassung: Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`, inkl. VO (EU) Nr. 542/2014,
DelVO (EU) 2015/281 und Berichtigung ABl. L 264 vom 30. 9. 2016, S. 43) der Verordnung (EU)
Nr. 1215/2012; Erstfassung im Amtsblatt ABl. L 351 vom 20. 12. 2012, S. 1 (`32012R1215`)
ausschließlich für wörtliche Zitate aus den Erwägungsgründen (ErwG 18, 20).

Modelliert:
* Art. 17 bis 19 (Verbrauchersachen):
  - Persönlicher und sachlicher Anwendungsbereich (Teilzahlungskauf, Finanzierungskredit sowie
    Ausüben oder Ausrichten gewerblicher oder beruflicher Tätigkeit nach *Pammer/Alpenhof*,
    verb. Rs. C-585/08 und C-144/09 — bloße Abrufbarkeit einer Website genügt nicht).
  - Verträge mit doppeltem Zweck (Dual-Use): Im Rahmen von Art. 17 Brüssel-Ia-VO gilt fest die
    **geltende EuGH-Linie** nach *Gruber* (Rs. C-464/01, ausdrücklich bestätigt durch *Schrems*,
    Rs. C-498/16, und *Milivojević*, Rs. C-630/17: gewerblicher Zweck muss ganz untergeordnet bzw.
    geringfügig sein). Als davon sauber getrennter **rechtsaktübergreifender Vergleichsmaßstab**
    (`DualUseMassstab`) wird der Maßstab des ErwG 17 VRRL 2011/83/EU / EuGH *YYY* (Rs. C-570/21
    zur Klausel-RL 93/13/EWG: gewerblicher Zweck nicht überwiegend) gegenübergestellt.
  - Ausschluss reiner Beförderungsverträge mit Gegenausnahme für Pauschalreiseverträge
    (Art. 17 Abs. 3) — bewusst ohne Ausnahme für reine Auslandsdienstleistungen (im Unterschied zu
    Art. 6 Abs. 4 Buchst. a Rom-I-VO!).
  - Drittstaats-Unternehmer über Art. 18 Abs. 1 (vorbehalten in Art. 6 Abs. 1: Verbraucherklage am
    Verbraucherwohnsitz „ohne Rücksicht auf den Wohnsitz des anderen Vertragspartners“) sowie
    Zweigniederlassungsfiktion nach Art. 17 Abs. 2; Klage des Unternehmers nur am
    Verbraucherwohnsitz (Art. 18 Abs. 2) nebst Widerklage (Art. 18 Abs. 3).
  - Gerichtsstandsvereinbarungs-Schranken nach Art. 19 Nr. 1 bis 3 (einschließlich der
    Gemeinsamer-Wohnsitz-Ausnahme nach Nr. 3 mit Vorbehalt der Zulässigkeit nach dem Recht des
    Mitgliedstaats).
* Art. 20 bis 23 (Individuelle Arbeitsverträge):
  - Arbeitnehmerklage gegen mitgliedstaatliche Arbeitgeber (Art. 21 Abs. 1 Buchst. a und Buchst. b
    Ziff. i und ii) sowie gegen Drittstaats-Arbeitgeber über die Zweigniederlassungsfiktion
    (Art. 20 Abs. 2) und unmittelbar nach Art. 21 Abs. 2 (vorbehalten in Art. 6 Abs. 1).
  - Asymmetrische Öffnung von Art. 8 Nr. 1 (Streitgenossenschaft) in Art. 20 Abs. 1 ausschließlich
    für Klagen des Arbeitnehmers gegen den Arbeitgeber.
  - Arbeitgeberklage nur am Arbeitnehmerwohnsitz (Art. 22 Abs. 1) nebst Widerklage (Abs. 2).
  - Prorogationsschranken nach Art. 23 Nr. 1 und 2 — bewusst strenger als Art. 19 Nr. 3 und
    Art. 15 Nr. 3, da eine Gemeinsamer-Wohnsitz-Ausnahme bei Vertragsschluss fehlt.
* Art. 24 Nr. 1 bis 5 (Ausschließliche Zuständigkeiten unabhängig vom Wohnsitz der Parteien):
  - Nr. 1: dingliche Rechte sowie Miete und Pacht unbeweglicher Sachen (Belegenheits-MS) nebst
    6-Monats-Ferienwohnungs-Ausnahme (UAbs. 2: exakte Kante über `MietdauerArt24` — `6` Monate `0`
    Tage vs. `6` Monate `1` Tag, natürliche Person als Mieter, gemeinsamer MS-Wohnsitz → doppelte
    Zuständigkeit von Belegenheits-MS und Beklagtenwohnsitz-MS) sowie expliziter Sprachfassungs-
    Lesart `LesartVermieterArt24` (Deutsch „der Eigentümer sowie der Mieter oder Pächter“ vs.
    Englisch „the landlord and the tenant“).
  - Nr. 2: Gesellschaften und juristische Personen (Sitz nach dem IPR des angerufenen Gerichts).
  - Nr. 3: Gültigkeit von Eintragungen in öffentliche Register.
  - Nr. 4: Eintragung und Gültigkeit von Patenten, Marken, Mustern, Modellen und ähnlichen
    Registerrechten — sowohl im Wege der Klage als auch der Einrede (*GAT/LuK*) — einschließlich
    des Europäischen Patents für den jeweiligen Mitgliedstaat (UAbs. 2).
  - Nr. 5: Zwangsvollstreckung aus Entscheidungen.
* Art. 25 und Art. 26 (Gerichtsstandsvereinbarung und rügelose Einlassung):
  - Art. 25 Abs. 1, 2, 4 und 5 i. V. m. ErwG 20: wohnsitzunabhängige Gerichtsstandsvereinbarung
    (auch zwischen zwei Drittstaatsparteien!), Ausschließlichkeitsvermutung, materielle Gültigkeit
    nach dem Recht einschließlich IPR des vereinbarten Mitgliedstaats, Form (Schriftform,
    elektronische Übermittlung mit dauerhafter Aufzeichnung nach Abs. 2, Gepflogenheiten,
    internationaler Handelsbrauch), Schranken nach Abs. 4 (Art. 15, 19, 23 und 24) und
    Abtrennbarkeit nach Abs. 5.
  - Art. 26 Abs. 1 und 2: rügelose Einlassung im **Erstverfahren** (ausgeschlossen bei bloßer
    Zuständigkeitsrüge oder entgegenstehendem Art. 24, aber vorrangig gegenüber Art. 25) samt
    zwingender Belehrungspflicht des Erstgerichts zugunsten geschützter Beklagter aus den
    Abschnitten 3, 4 und 5 nach Abs. 2. Die (strittige) Frage der Anwendbarkeit von Art. 26 auf
    Drittstaatsbeklagte behandelt `LesartArt26Drittstaat` in `GeltungUndGerichtsstaende.lean`;
    die umstrittene Wirkung einer Missachtung von Art. 26 Abs. 2 auf der **Anerkennungsstufe**
    (Art. 45 Abs. 1 Buchst. e Ziff. i vs. Art. 45 Abs. 3) modelliert explizit
    `LesartBelehrungsverstossArt45` in `RechtshaengigkeitUndAnerkennung.lean`.

Lesarten:
* `LesartVermieterArt24` zu Art. 24 Nr. 1 UAbs. 2 (Sprachfassungsdivergenz Deutsch vs. Englisch):
  - `wortlautEigentuemer`: deutscher Wortlaut („der Eigentümer sowie der Mieter oder Pächter“ —
    ein bloßer Untervermieter/Verwalter mit Wohnsitz im Mieterstaat genügt nicht, wenn der
    Eigentümer anderswo wohnt).
  - `vermieterUntervermieter_en`: englischer Wortlaut („the landlord and the tenant“ — maßgeblich
    ist der Wohnsitz des Vermieters/Vertragspartners, auch bei Untervermietung oder Vermietung im
    eigenen Namen durch einen Verwalter).

Hinweis zu ErwG 20: `erwg20` ist aus der Erstfassung `32012R1215` wörtlich mit „materiell nichtig“
zitiert; anhand des lokalen Extrakts der konsolidierten Fassung `02012R1215-20150226` (ohne
Erwägungsgründe) lässt sich nicht prüfen, ob die Berichtigung ABl. L 264 vom 30. 9. 2016, S. 43
(die Art. 25 Abs. 1 auf „materiell ungültig“ berichtigte) auch die Erwägungsgründe erfasste.

Nicht modelliert:
* Einzelne Indizienkataloge für das „Ausrichten“ im Sinne von *Pammer/Alpenhof* (z. B.
  Top-Level-Domain, internationale Vorwahl, Währungs- und Sprachwahl) — das Wertungsergebnis wird
  über `AusrichtenBewertung` übergeben (`ungeklaert` → `.offen`).
* Detailregeln für Versicherungssachen (Art. 10 bis 16); der Verstoß gegen Art. 15 wird in
  Art. 25 Abs. 4 und der geschützte Personenkreis aus Abschnitt 3 in Art. 26 Abs. 2 abgebildet.
* Schriftlich niedergelegte Trust-Bedingungen nach Art. 25 Abs. 3.
* Einzelfragen der Beurteilung des gewöhnlichen Arbeitsorts bei mobilen Beschäftigten (z. B.
  Flugpersonal nach EuGH *Nogueira*, verb. Rs. C-168/16 und C-169/16) — der gewöhnliche Arbeitsort
  wird als `Option Staat` übergeben (`none` → subsidiäre Anknüpfung nach Buchst. b Ziff. ii).
-/

namespace EuLawLean.BruesselIa

open EuLawLean

/-! ## Wörtliche Zitate (`02012R1215-20150226` für Artikel, `32012R1215` für Erwägungsgründe) -/

def erwg18 : Zitat := zitat "32012R1215" "ErwG 18"
  "Bei Versicherungs-, Verbraucher- und Arbeitsverträgen sollte die schwächere Partei durch \
  Zuständigkeitsvorschriften geschützt werden, die für sie günstiger sind als die allgemeine \
  Regelung."

def erwg20 : Zitat := zitat "32012R1215" "ErwG 20"
  "Stellt sich die Frage, ob eine Gerichtsstandsvereinbarung zugunsten eines Gerichts oder der \
  Gerichte eines Mitgliedstaats materiell nichtig ist, so sollte sie nach dem Recht einschließlich \
  des Kollisionsrechts des Mitgliedstaats des Gerichts oder der Gerichte entschieden werden, die \
  in der Vereinbarung bezeichnet sind."

def art17_1 : Zitat := zitat "02012R1215-20150226" "Art. 17 Abs. 1"
  "Bilden ein Vertrag oder Ansprüche aus einem Vertrag, den eine Person, der Verbraucher, zu einem \
  Zweck geschlossen hat, der nicht der beruflichen oder gewerblichen Tätigkeit dieser Person \
  zugerechnet werden kann, den Gegenstand des Verfahrens, so bestimmt sich die Zuständigkeit \
  unbeschadet des Artikels 6 und des Artikels 7 Nummer 5 nach diesem Abschnitt,"

def art17_1_a : Zitat := zitat "02012R1215-20150226" "Art. 17 Abs. 1 Buchst. a"
  "wenn es sich um den Kauf beweglicher Sachen auf Teilzahlung handelt,"

def art17_1_b : Zitat := zitat "02012R1215-20150226" "Art. 17 Abs. 1 Buchst. b"
  "wenn es sich um ein in Raten zurückzuzahlendes Darlehen oder ein anderes Kreditgeschäft \
  handelt, das zur Finanzierung eines Kaufs derartiger Sachen bestimmt ist, oder"

def art17_1_c : Zitat := zitat "02012R1215-20150226" "Art. 17 Abs. 1 Buchst. c"
  "in allen anderen Fällen, wenn der andere Vertragspartner in dem Mitgliedstaat, in dessen \
  Hoheitsgebiet der Verbraucher seinen Wohnsitz hat, eine berufliche oder gewerbliche Tätigkeit \
  ausübt oder eine solche auf irgendeinem Wege auf diesen Mitgliedstaat oder auf mehrere Staaten, \
  einschließlich dieses Mitgliedstaats, ausrichtet und der Vertrag in den Bereich dieser Tätigkeit \
  fällt."

def art17_2 : Zitat := zitat "02012R1215-20150226" "Art. 17 Abs. 2"
  "Hat der Vertragspartner des Verbrauchers im Hoheitsgebiet eines Mitgliedstaats keinen Wohnsitz, \
  besitzt er aber in einem Mitgliedstaat eine Zweigniederlassung, Agentur oder sonstige \
  Niederlassung, so wird er für Streitigkeiten aus ihrem Betrieb so behandelt, wie wenn er seinen \
  Wohnsitz im Hoheitsgebiet dieses Mitgliedstaats hätte."

def art17_3 : Zitat := zitat "02012R1215-20150226" "Art. 17 Abs. 3"
  "Dieser Abschnitt ist nicht auf Beförderungsverträge mit Ausnahme von Reiseverträgen, die für \
  einen Pauschalpreis kombinierte Beförderungs- und Unterbringungsleistungen vorsehen, anzuwenden."

def art18_1 : Zitat := zitat "02012R1215-20150226" "Art. 18 Abs. 1"
  "Die Klage eines Verbrauchers gegen den anderen Vertragspartner kann entweder vor den Gerichten \
  des Mitgliedstaats erhoben werden, in dessen Hoheitsgebiet dieser Vertragspartner seinen Wohnsitz \
  hat, oder ohne Rücksicht auf den Wohnsitz des anderen Vertragspartners vor dem Gericht des \
  Ortes, an dem der Verbraucher seinen Wohnsitz hat."

def art18_2 : Zitat := zitat "02012R1215-20150226" "Art. 18 Abs. 2"
  "Die Klage des anderen Vertragspartners gegen den Verbraucher kann nur vor den Gerichten des \
  Mitgliedstaats erhoben werden, in dessen Hoheitsgebiet der Verbraucher seinen Wohnsitz hat."

def art18_3 : Zitat := zitat "02012R1215-20150226" "Art. 18 Abs. 3"
  "Die Vorschriften dieses Artikels lassen das Recht unberührt, eine Widerklage vor dem Gericht zu \
  erheben, bei dem die Klage selbst gemäß den Bestimmungen dieses Abschnitts anhängig ist."

def art19_1 : Zitat := zitat "02012R1215-20150226" "Art. 19 Nr. 1"
  "wenn die Vereinbarung nach der Entstehung der Streitigkeit getroffen wird,"

def art19_2 : Zitat := zitat "02012R1215-20150226" "Art. 19 Nr. 2"
  "wenn sie dem Verbraucher die Befugnis einräumt, andere als die in diesem Abschnitt angeführten \
  Gerichte anzurufen, oder"

def art19_3 : Zitat := zitat "02012R1215-20150226" "Art. 19 Nr. 3"
  "wenn sie zwischen einem Verbraucher und seinem Vertragspartner, die zum Zeitpunkt des \
  Vertragsabschlusses ihren Wohnsitz oder gewöhnlichen Aufenthalt in demselben Mitgliedstaat \
  haben, getroffen ist und die Zuständigkeit der Gerichte dieses Mitgliedstaats begründet, es sei \
  denn, dass eine solche Vereinbarung nach dem Recht dieses Mitgliedstaats nicht zulässig ist."

def art20_1 : Zitat := zitat "02012R1215-20150226" "Art. 20 Abs. 1"
  "Bilden ein individueller Arbeitsvertrag oder Ansprüche aus einem individuellen Arbeitsvertrag \
  den Gegenstand des Verfahrens, so bestimmt sich die Zuständigkeit unbeschadet des Artikels 6, \
  des Artikels 7 Nummer 5 und, wenn die Klage gegen den Arbeitgeber erhoben wurde, des Artikels 8 \
  Nummer 1 nach diesem Abschnitt."

def art20_2 : Zitat := zitat "02012R1215-20150226" "Art. 20 Abs. 2"
  "Hat der Arbeitgeber, mit dem der Arbeitnehmer einen individuellen Arbeitsvertrag geschlossen \
  hat, im Hoheitsgebiet eines Mitgliedstaats keinen Wohnsitz, besitzt er aber in einem \
  Mitgliedstaat eine Zweigniederlassung, Agentur oder sonstige Niederlassung, so wird er für \
  Streitigkeiten aus ihrem Betrieb so behandelt, wie wenn er seinen Wohnsitz im Hoheitsgebiet \
  dieses Mitgliedstaats hätte."

def art21_1 : Zitat := zitat "02012R1215-20150226" "Art. 21 Abs. 1"
  "Ein Arbeitgeber, der seinen Wohnsitz im Hoheitsgebiet eines Mitgliedstaats hat, kann verklagt \
  werden: a) vor den Gerichten des Mitgliedstaats, in dem er seinen Wohnsitz hat, oder b) in einem \
  anderen Mitgliedstaat i) vor dem Gericht des Ortes, an dem oder von dem aus der Arbeitnehmer \
  gewöhnlich seine Arbeit verrichtet oder zuletzt gewöhnlich verrichtet hat, oder ii) wenn der \
  Arbeitnehmer seine Arbeit gewöhnlich nicht in ein und demselben Staat verrichtet oder verrichtet \
  hat, vor dem Gericht des Ortes, an dem sich die Niederlassung, die den Arbeitnehmer eingestellt \
  hat, befindet oder befand."

def art21_2 : Zitat := zitat "02012R1215-20150226" "Art. 21 Abs. 2"
  "Ein Arbeitgeber, der seinen Wohnsitz nicht im Hoheitsgebiet eines Mitgliedstaats hat, kann vor \
  dem Gericht eines Mitgliedstaats gemäß Absatz 1 Buchstabe b verklagt werden."

def art22_1 : Zitat := zitat "02012R1215-20150226" "Art. 22 Abs. 1"
  "Die Klage des Arbeitgebers kann nur vor den Gerichten des Mitgliedstaats erhoben werden, in \
  dessen Hoheitsgebiet der Arbeitnehmer seinen Wohnsitz hat."

def art22_2 : Zitat := zitat "02012R1215-20150226" "Art. 22 Abs. 2"
  "Die Vorschriften dieses Abschnitts lassen das Recht unberührt, eine Widerklage vor dem Gericht \
  zu erheben, bei dem die Klage selbst gemäß den Bestimmungen dieses Abschnitts anhängig ist."

def art23 : Zitat := zitat "02012R1215-20150226" "Art. 23"
  "Von den Vorschriften dieses Abschnitts kann im Wege der Vereinbarung nur abgewichen werden, \
  1. wenn die Vereinbarung nach der Entstehung der Streitigkeit getroffen wird oder \
  2. wenn sie dem Arbeitnehmer die Befugnis einräumt, andere als die in diesem Abschnitt \
  angeführten Gerichte anzurufen."

def art24_einleitung : Zitat := zitat "02012R1215-20150226" "Art. 24"
  "Ohne Rücksicht auf den Wohnsitz der Parteien sind folgende Gerichte eines Mitgliedstaats \
  ausschließlich zuständig:"

def art24_1_uabs1 : Zitat := zitat "02012R1215-20150226" "Art. 24 Nr. 1 UAbs. 1"
  "für Verfahren, welche dingliche Rechte an unbeweglichen Sachen sowie die Miete oder Pacht von \
  unbeweglichen Sachen zum Gegenstand haben, die Gerichte des Mitgliedstaats, in dem die \
  unbewegliche Sache belegen ist."

def art24_1_uabs2 : Zitat := zitat "02012R1215-20150226" "Art. 24 Nr. 1 UAbs. 2"
  "Jedoch sind für Verfahren betreffend die Miete oder Pacht unbeweglicher Sachen zum \
  vorübergehenden privaten Gebrauch für höchstens sechs aufeinander folgende Monate auch die \
  Gerichte des Mitgliedstaats zuständig, in dem der Beklagte seinen Wohnsitz hat, sofern es sich \
  bei dem Mieter oder Pächter um eine natürliche Person handelt und der Eigentümer sowie der \
  Mieter oder Pächter ihren Wohnsitz in demselben Mitgliedstaat haben;"

def art24_2 : Zitat := zitat "02012R1215-20150226" "Art. 24 Nr. 2"
  "für Verfahren, welche die Gültigkeit, die Nichtigkeit oder die Auflösung einer Gesellschaft \
  oder juristischen Person oder die Gültigkeit der Beschlüsse ihrer Organe zum Gegenstand haben, \
  die Gerichte des Mitgliedstaats, in dessen Hoheitsgebiet die Gesellschaft oder juristische \
  Person ihren Sitz hat. Bei der Entscheidung darüber, wo der Sitz sich befindet, wendet das \
  Gericht die Vorschriften seines Internationalen Privatrechts an;"

def art24_3 : Zitat := zitat "02012R1215-20150226" "Art. 24 Nr. 3"
  "für Verfahren, welche die Gültigkeit von Eintragungen in öffentliche Register zum Gegenstand \
  haben, die Gerichte des Mitgliedstaats, in dessen Hoheitsgebiet die Register geführt werden;"

def art24_4_uabs1 : Zitat := zitat "02012R1215-20150226" "Art. 24 Nr. 4 UAbs. 1"
  "für Verfahren, welche die Eintragung oder die Gültigkeit von Patenten, Marken, Mustern und \
  Modellen sowie ähnlicher Rechte, die einer Hinterlegung oder Registrierung bedürfen, zum \
  Gegenstand haben, unabhängig davon, ob die Frage im Wege der Klage oder der Einrede \
  aufgeworfen wird, die Gerichte des Mitgliedstaats, in dessen Hoheitsgebiet die Hinterlegung oder \
  Registrierung beantragt oder vorgenommen worden ist oder aufgrund eines Unionsrechtsakts oder \
  eines zwischenstaatlichen Übereinkommens als vorgenommen gilt."

def art24_4_uabs2 : Zitat := zitat "02012R1215-20150226" "Art. 24 Nr. 4 UAbs. 2"
  "Unbeschadet der Zuständigkeit des Europäischen Patentamts nach dem am 5. Oktober 1973 in \
  München unterzeichneten Übereinkommen über die Erteilung europäischer Patente sind die Gerichte \
  eines jeden Mitgliedstaats für alle Verfahren ausschließlich zuständig, welche die Erteilung \
  oder die Gültigkeit eines europäischen Patents zum Gegenstand haben, das für diesen \
  Mitgliedstaat erteilt wurde;"

def art24_5 : Zitat := zitat "02012R1215-20150226" "Art. 24 Nr. 5"
  "für Verfahren, welche die Zwangsvollstreckung aus Entscheidungen zum Gegenstand haben, die \
  Gerichte des Mitgliedstaats, in dessen Hoheitsgebiet die Zwangsvollstreckung durchgeführt \
  werden soll oder durchgeführt worden ist."

def art25_1 : Zitat := zitat "02012R1215-20150226" "Art. 25 Abs. 1"
  "Haben die Parteien unabhängig von ihrem Wohnsitz vereinbart, dass ein Gericht oder die Gerichte \
  eines Mitgliedstaats über eine bereits entstandene Rechtsstreitigkeit oder über eine künftige \
  aus einem bestimmten Rechtsverhältnis entspringende Rechtsstreitigkeit entscheiden sollen, so \
  sind dieses Gericht oder die Gerichte dieses Mitgliedstaats zuständig, es sei denn, die \
  Vereinbarung ist nach dem Recht dieses Mitgliedstaats materiell ungültig. Dieses Gericht oder \
  die Gerichte dieses Mitgliedstaats sind ausschließlich zuständig, sofern die Parteien nichts \
  anderes vereinbart haben."

def art25_1_formen : Zitat := zitat "02012R1215-20150226" "Art. 25 Abs. 1 Buchst. a bis c"
  "Die Gerichtsstandsvereinbarung muss geschlossen werden: a) schriftlich oder mündlich mit \
  schriftlicher Bestätigung, b) in einer Form, welche den Gepflogenheiten entspricht, die zwischen \
  den Parteien entstanden sind, oder c) im internationalen Handel in einer Form, die einem \
  Handelsbrauch entspricht, den die Parteien kannten oder kennen mussten und den Parteien von \
  Verträgen dieser Art in dem betreffenden Geschäftszweig allgemein kennen und regelmäßig beachten."

def art25_2 : Zitat := zitat "02012R1215-20150226" "Art. 25 Abs. 2"
  "Elektronische Übermittlungen, die eine dauerhafte Aufzeichnung der Vereinbarung ermöglichen, \
  sind der Schriftform gleichgestellt."

def art25_4 : Zitat := zitat "02012R1215-20150226" "Art. 25 Abs. 4"
  "Gerichtsstandsvereinbarungen und entsprechende Bestimmungen in Trust-Bedingungen haben keine \
  rechtliche Wirkung, wenn sie den Vorschriften der Artikel 15, 19 oder 23 zuwiderlaufen oder wenn \
  die Gerichte, deren Zuständigkeit abbedungen wird, aufgrund des Artikels 24 ausschließlich \
  zuständig sind."

def art25_5 : Zitat := zitat "02012R1215-20150226" "Art. 25 Abs. 5"
  "Eine Gerichtsstandsvereinbarung, die Teil eines Vertrags ist, ist als eine von den übrigen \
  Vertragsbestimmungen unabhängige Vereinbarung zu behandeln. Die Gültigkeit der \
  Gerichtsstandsvereinbarung kann nicht allein mit der Begründung in Frage gestellt werden, dass \
  der Vertrag nicht gültig ist."

def art26_1 : Zitat := zitat "02012R1215-20150226" "Art. 26 Abs. 1"
  "Sofern das Gericht eines Mitgliedstaats nicht bereits nach anderen Vorschriften dieser \
  Verordnung zuständig ist, wird es zuständig, wenn sich der Beklagte vor ihm auf das Verfahren \
  einlässt. Dies gilt nicht, wenn der Beklagte sich einlässt, um den Mangel der Zuständigkeit \
  geltend zu machen oder wenn ein anderes Gericht aufgrund des Artikels 24 ausschließlich zuständig \
  ist."

def art26_2 : Zitat := zitat "02012R1215-20150226" "Art. 26 Abs. 2"
  "In Streitigkeiten nach den Abschnitten 3, 4 oder 5, in denen der Beklagte Versicherungsnehmer, \
  Versicherter, Begünstigter eines Versicherungsvertrags, Geschädigter, Verbraucher oder \
  Arbeitnehmer ist, stellt das Gericht, bevor es sich nach Absatz 1 für zuständig erklärt, sicher, \
  dass der Beklagte über sein Recht, die Unzuständigkeit des Gerichts geltend zu machen, und über \
  die Folgen der Einlassung oder Nichteinlassung auf das Verfahren belehrt wird."

/-! ## Verbrauchersachen (Art. 17 bis 19) -/

/-- Zweck eines Vertrags bei natürlicher Person zur Abgrenzung von Dual-Use-Verträgen
    (EuGH *Gruber*, Rs. C-464/01, vs. ErwG 17 VRRL / EuGH *YYY*, Rs. C-570/21). -/
inductive NutzungsZweckArt17 where
  /-- Rein privater (nicht beruflicher oder gewerblicher) Zweck. -/
  | reinPrivat
  /-- Gemischter Zweck mit nur ganz untergeordnetem bzw. geringfügigem beruflichem Anteil
      (auch unter strengem *Gruber*-Maßstab noch Verbraucher). -/
  | gemischtGeringfuegigBeruflich
  /-- Gemischter Zweck mit spürbarem, aber im Gesamtzusammenhang nicht überwiegendem beruflichem
      Anteil (Divergenzzone zwischen *Gruber* und ErwG 17 VRRL / *YYY*!). -/
  | gemischtNichtUeberwiegendBeruflich
  /-- Gemischter Zweck mit überwiegend beruflichem Anteil. -/
  | gemischtUeberwiegendBeruflich
  /-- Rein beruflicher oder gewerblicher Zweck. -/
  | reinBeruflich
deriving DecidableEq, Repr

/-- Rechtsaktübergreifender Vergleichsmaßstab für Verträge mit doppeltem Zweck (Dual-Use):
    Innerhalb von Art. 17 Abs. 1 Brüssel-Ia-VO gilt einheitlich die **geltende EuGH-Linie** nach
    *Gruber* (Rs. C-464/01), ausdrücklich bestätigt durch *Schrems* (Rs. C-498/16) und
    *Milivojević* (Rs. C-630/17). ErwG 17 Verbraucherrechte-RL (2011/83/EU) / EuGH *YYY*
    (Rs. C-570/21 zur Klausel-RL 93/13/EWG) ist **kein** alternativer Auslegungszweig innerhalb von
    Art. 17 Brüssel-Ia-VO, sondern ein davon getrennter **rechtsaktübergreifender
    Vergleichsmaßstab**. -/
inductive DualUseMassstab where
  /-- **Geltende EuGH-Linie zu Art. 17 Brüssel-Ia-VO** (*Gruber*, Rs. C-464/01, bestätigt durch
      *Schrems*, Rs. C-498/16, und *Milivojević*, Rs. C-630/17): Bei gemischter Nutzung besteht die
      Verbrauchereigenschaft nur, wenn der berufliche Zweck derart untergeordnet ist, dass er im
      Gesamtzusammenhang eine ganz untergeordnete (geringfügige) Rolle spielt. -/
  | bruesselIaGruberGeltend
  /-- **Rechtsaktübergreifender Vergleichsmaßstab** (ErwG 17 Verbraucherrechte-RL 2011/83/EU und
      EuGH *YYY*, Rs. C-570/21 zur Klausel-RL 93/13/EWG — nicht auf Art. 17 Brüssel-Ia-VO
      übertragen): Verbrauchereigenschaft bleibt erhalten, solange der berufliche Zweck im
      Gesamtzusammenhang nicht überwiegt. -/
  | vergleichErwg17VrrlYyy
deriving DecidableEq, Repr

/-- Bewertet die Verbrauchereigenschaft einer natürlichen Person bei gegebenem Nutzungszweck
    unter einem der beiden rechtsaktübergreifenden Vergleichsmaßstäbe (`DualUseMassstab`). -/
def istVerbraucherNachMassstab (m : DualUseMassstab) (natuerlichePerson : Bool)
    (zweck : NutzungsZweckArt17) : Bool :=
  if !natuerlichePerson then false
  else
    match m, zweck with
    | _, .reinPrivat => true
    | _, .gemischtGeringfuegigBeruflich => true
    | .bruesselIaGruberGeltend, .gemischtNichtUeberwiegendBeruflich => false
    | .vergleichErwg17VrrlYyy, .gemischtNichtUeberwiegendBeruflich => true
    | _, .gemischtUeberwiegendBeruflich => false
    | _, .reinBeruflich => false

/-- Art. 17 Abs. 1 Brüssel-Ia-VO (**geltende EuGH-Linie** nach *Gruber* / *Schrems* /
    *Milivojević*): Ist eine natürliche Person bei gegebenem Nutzungszweck Verbraucher im Sinne
    des Abschnitts 4? -/
def istVerbraucherArt17 (natuerlichePerson : Bool) (zweck : NutzungsZweckArt17) : Bool :=
  istVerbraucherNachMassstab .bruesselIaGruberGeltend natuerlichePerson zweck

/-- Rechtsaktübergreifender Vergleichsmaßstab (ErwG 17 VRRL / EuGH *YYY*, Rs. C-570/21):
    Verbrauchereigenschaft bei gemischtem, nicht überwiegend beruflichem Zweck im materiellen
    EU-Verbraucherrecht (nicht Teil von Art. 17 Brüssel-Ia-VO). -/
def istVerbraucherVergleichVrrlYyy (natuerlichePerson : Bool) (zweck : NutzungsZweckArt17) : Bool :=
  istVerbraucherNachMassstab .vergleichErwg17VrrlYyy natuerlichePerson zweck

/-- Bewertung der Marktausrichtung nach Art. 17 Abs. 1 Buchst. c i. V. m. EuGH *Pammer/Alpenhof*
    (verb. Rs. C-585/08 und C-144/09). -/
inductive AusrichtenBewertung where
  /-- Der Unternehmer übt seine Tätigkeit im Wohnsitz-Mitgliedstaat des Verbrauchers aus. -/
  | ausuebungImVerbraucherstaat
  /-- Der Unternehmer richtet seine Tätigkeit auf den Wohnsitz-Mitgliedstaat des Verbrauchers aus
      (z. B. konkrete *Alpenhof*-Indizien: ausländische Sprache/Währung, Anfahrtsbeschreibung aus
      dem Ausland, internationale Vorwahl) und der Vertrag fällt in diesen Bereich. -/
  | ausgerichtetAufVerbraucherstaat
  /-- Bloße Abrufbarkeit einer Website im Wohnsitz-Mitgliedstaat ohne Ausrichten
      (nach EuGH *Pammer/Alpenhof* unzureichend). -/
  | nurWebsiteAbrufbar
  /-- Vertrag fällt nicht in den Bereich der ausgeübten oder ausgerichteten Tätigkeit. -/
  | ausserhalbTaetigkeitsbereich
  /-- Indizienbewertung des Ausrichtens ist tatrichterlich noch ungeklärt (`→ .offen`). -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Vertragstyp für Art. 17 Abs. 1 Buchst. a bis c und Abs. 3. -/
inductive VerbraucherVertragstypArt17 where
  /-- Art. 17 Abs. 1 Buchst. a: Kauf beweglicher Sachen auf Teilzahlung. -/
  | teilzahlungskauf
  /-- Art. 17 Abs. 1 Buchst. b: Ratenkredit zur Finanzierung eines Teilzahlungskaufs. -/
  | finanzierungskreditTeilzahlung
  /-- Art. 17 Abs. 1 Buchst. c: Sonstiger Vertrag (einschließlich reiner Auslandsdienstleistungen
      wie Hotelaufenthalt — anders als Art. 6 Abs. 4 Buchst. a Rom-I-VO!). -/
  | sonstigerVertragMitAusrichten (ausrichten : AusrichtenBewertung)
  /-- Art. 17 Abs. 3 Gegenausnahme: Pauschalreisevertrag (kombinierte Beförderungs- und
      Unterbringungsleistungen für einen Pauschalpreis) — erfordert Buchst. c. -/
  | pauschalreise (ausrichten : AusrichtenBewertung)
  /-- Art. 17 Abs. 3 Ausnahme: Reiner Beförderungsvertrag ohne Pauschalreise-Kombination
      (vom Abschnitt 4 ausgeschlossen!). -/
  | reinerBefoerderungsvertrag
deriving DecidableEq, Repr

/-- Klagerichtung in Verbrauchersachen (Art. 18 Abs. 1 bis 3). -/
inductive VerbraucherKlagerichtung where
  | verbraucherGegenUnternehmer
  | unternehmerGegenVerbraucher
  | widerklageAmAnhaengigenGericht
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Zuständigkeit in Verbrauchersachen nach Art. 17 und Art. 18. -/
structure VerbraucherFallArt17Bis18 where
  forum : Staat
  natuerlichePerson : Bool
  nutzungszweck : NutzungsZweckArt17
  verbraucherWohnsitz : Staat
  unternehmerWohnsitz : Staat
  /-- Art. 17 Abs. 2: Besitzt ein Drittstaats-Unternehmer eine Zweigniederlassung, Agentur oder
      sonstige Niederlassung in einem Mitgliedstaat und rührt der Streit aus ihrem Betrieb her? -/
  euNiederlassungFuerStreit : Option Staat := none
  vertragstyp : VerbraucherVertragstypArt17
  klagerichtung : VerbraucherKlagerichtung
  /-- Nur relevant bei `widerklageAmAnhaengigenGericht`: Ist die Hauptklage bereits gemäß
      Abschnitt 4 vor dem `forum` anhängig? -/
  hauptklageNachAbschnitt4ImForum : Bool := false
deriving DecidableEq, Repr

/-- Art. 17 Abs. 1 und 3 (geltende EuGH-Linie nach *Gruber* / *Schrems* / *Milivojević*): Fällt
    der Vertrag unter Abschnitt 4 (Verbrauchersachen)? -/
def verbrauchersacheErfasstArt17 (f : VerbraucherFallArt17Bis18) : Ergebnis :=
  if !istVerbraucherArt17 f.natuerlichePerson f.nutzungszweck ||
     !istMitgliedstaatBruesselIa f.verbraucherWohnsitz then
    .nein
  else
    match f.vertragstyp with
    | .teilzahlungskauf | .finanzierungskreditTeilzahlung => .ja
    | .reinerBefoerderungsvertrag => .nein
    | .sonstigerVertragMitAusrichten bew | .pauschalreise bew =>
      match bew with
      | .ausuebungImVerbraucherstaat | .ausgerichtetAufVerbraucherstaat => .ja
      | .nurWebsiteAbrufbar | .ausserhalbTaetigkeitsbereich => .nein
      | .ungeklaert => .offen

/-- Art. 17 und Art. 18: Ist das `forum` nach Abschnitt 4 (Verbrauchersachen) zuständig?
    * Bei Klage des Verbrauchers (Art. 18 Abs. 1, vorbehalten in Art. 6 Abs. 1):
      - Stets zuständig am Wohnsitz des Verbrauchers — **ohne Rücksicht auf den Wohnsitz des
        Unternehmers** (also auch gegen einen Drittstaats-Unternehmer ohne EU-Niederlassung!).
      - Außerdem zuständig am Wohnsitz-MS des Unternehmers oder am Sitz seiner EU-Niederlassung
        gemäß Art. 17 Abs. 2 (bei Drittstaats-Unternehmer und betriebsbezogener Streitigkeit).
    * Bei Klage des Unternehmers (Art. 18 Abs. 2): ausschließlich am Wohnsitz-MS des Verbrauchers.
    * Bei Widerklage (Art. 18 Abs. 3): am Gericht der nach Abschnitt 4 anhängigen Hauptklage. -/
def gerichtsstandVerbraucherArt18 (f : VerbraucherFallArt17Bis18) : Ergebnis :=
  if !istMitgliedstaatBruesselIa f.forum then .nein
  else
    match verbrauchersacheErfasstArt17 f with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      match f.klagerichtung with
      | .verbraucherGegenUnternehmer =>
        let effektiverUnternehmerMS : Option Staat :=
          if istMitgliedstaatBruesselIa f.unternehmerWohnsitz then
            some f.unternehmerWohnsitz
          else
            match f.euNiederlassungFuerStreit with
            | some nl => if istMitgliedstaatBruesselIa nl then some nl else none
            | none => none
        if f.forum == f.verbraucherWohnsitz then
          .ja
        else if effektiverUnternehmerMS == some f.forum then
          .ja
        else
          .nein
      | .unternehmerGegenVerbraucher =>
        if f.forum == f.verbraucherWohnsitz then .ja else .nein
      | .widerklageAmAnhaengigenGericht =>
        if f.hauptklageNachAbschnitt4ImForum then .ja else .nein

/-- Sachverhalt zur Prüfung einer abweichenden Gerichtsstandsvereinbarung in Verbrauchersachen
    nach Art. 19 Nr. 1 bis 3. -/
structure ProrogationVerbraucherArt19 where
  /-- Art. 19 Nr. 1: Wurde die Vereinbarung erst nach Entstehung der Streitigkeit getroffen? -/
  nachEntstehungDerStreitigkeit : Bool
  /-- Art. 19 Nr. 2: Räumt die Vereinbarung dem Verbraucher lediglich die Befugnis ein, weitere
      Gerichte anzurufen (ohne seine Schutzgerichtsstände nach Art. 18 abzubedingen)? -/
  raeumtVerbraucherWeitereGerichteEin : Bool
  /-- Art. 19 Nr. 3: Hatten Verbraucher und Vertragspartner zum Zeitpunkt des Vertragsschlusses
      ihren Wohnsitz oder gewöhnlichen Aufenthalt in demselben Mitgliedstaat und begründet die
      Vereinbarung die Zuständigkeit der Gerichte dieses Mitgliedstaats? -/
  gleicherMSBeiVertragsschlussUndVereinbart : Bool
  /-- Art. 19 Nr. 3 Halbsatz 2: Ist eine solche Vereinbarung nach dem Recht dieses Mitgliedstaats
      zulässig? (Nur relevant bei Nr. 3; `none` → ehrlich `.offen`). -/
  zulaessigNachRechtDiesesMS : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 19 Nr. 1 bis 3: Ist eine von Abschnitt 4 abweichende Gerichtsstandsvereinbarung wirksam? -/
def prorogationZulaessigArt19 (p : ProrogationVerbraucherArt19) : Ergebnis :=
  if p.nachEntstehungDerStreitigkeit || p.raeumtVerbraucherWeitereGerichteEin then
    .ja
  else if p.gleicherMSBeiVertragsschlussUndVereinbart then
    match p.zulaessigNachRechtDiesesMS with
    | some true => .ja
    | some false => .nein
    | none => .offen
  else
    .nein

/-! ## Individuelle Arbeitsverträge (Art. 20 bis 23) -/

/-- Klagerichtung bei individuellen Arbeitsverträgen (Art. 21 und Art. 22). -/
inductive ArbeitKlagerichtung where
  | arbeitnehmerGegenArbeitgeber
  | arbeitgeberGegenArbeitnehmer
  | widerklageAmAnhaengigenGericht
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Zuständigkeit bei individuellen Arbeitsverträgen nach Art. 20–22. -/
structure ArbeitsvertragFallArt20Bis22 where
  forum : Staat
  arbeitnehmerWohnsitz : Staat
  arbeitgeberWohnsitz : Staat
  /-- Art. 20 Abs. 2: Zweigniederlassung, Agentur oder sonstige Niederlassung eines
      Drittstaats-Arbeitgebers in einem Mitgliedstaat bei Streitigkeit aus ihrem Betrieb. -/
  euNiederlassungFuerStreit : Option Staat := none
  /-- Art. 21 Abs. 1 Buchst. b Ziff. i: Staat, in dem oder von dem aus der Arbeitnehmer gewöhnlich
      seine Arbeit verrichtet oder zuletzt gewöhnlich verrichtet hat (`none`, wenn kein einheitlicher
      gewöhnlicher Arbeitsstaat vorliegt → subsidiär Ziff. ii). -/
  gewoehnlicherArbeitsstaat : Option Staat
  /-- Art. 21 Abs. 1 Buchst. b Ziff. ii: Staat der einstellenden Niederlassung (nur subsidiär,
      falls `gewoehnlicherArbeitsstaat = none`). -/
  einstellendeNiederlassung : Option Staat
  klagerichtung : ArbeitKlagerichtung
  hauptklageNachAbschnitt5ImForum : Bool := false
deriving DecidableEq, Repr

/-- Art. 20 bis 22: Ist das `forum` für eine Klage aus einem individuellen Arbeitsvertrag
    zuständig?
    * Arbeitnehmerklage gegen Arbeitgeber (Art. 21 Abs. 1 und Abs. 2, Art. 20 Abs. 2):
      - Gegen Arbeitgeber mit Wohnsitz in einem MS (oder über Zweigniederlassungsfiktion nach
        Art. 20 Abs. 2): Wohnsitz-MS des Arbeitgebers (Abs. 1 Buchst. a) ODER gewöhnlicher bzw.
        letzter gewöhnlicher Arbeitsort in einem MS (Abs. 1 Buchst. b Ziff. i) ODER subsidiär
        einstellende Niederlassung in einem MS (Abs. 1 Buchst. b Ziff. ii).
      - Gegen **Drittstaats-Arbeitgeber** ohne einschlägige EU-Niederlassung: über **Art. 21
        Abs. 2** (vorbehalten in Art. 6 Abs. 1!) weiterhin zuständig am gewöhnlichen Arbeitsort
        oder an der einstellenden Niederlassung in einem MS (Abs. 1 Buchst. b)!
    * Arbeitgeberklage gegen Arbeitnehmer (Art. 22 Abs. 1): nur im Wohnsitz-MS des Arbeitnehmers.
    * Widerklage (Art. 22 Abs. 2): am Gericht der nach Abschnitt 5 anhängigen Hauptklage. -/
def gerichtsstandArbeitArt20Bis22 (f : ArbeitsvertragFallArt20Bis22) : Ergebnis :=
  if !istMitgliedstaatBruesselIa f.forum then .nein
  else
    match f.klagerichtung with
    | .arbeitnehmerGegenArbeitgeber =>
      let effektiverArbeitgeberMS : Option Staat :=
        if istMitgliedstaatBruesselIa f.arbeitgeberWohnsitz then
          some f.arbeitgeberWohnsitz
        else
          match f.euNiederlassungFuerStreit with
          | some nl => if istMitgliedstaatBruesselIa nl then some nl else none
          | none => none
      let buchstA : Bool := effektiverArbeitgeberMS == some f.forum
      let buchstB : Bool :=
        match f.gewoehnlicherArbeitsstaat with
        | some aStaat => aStaat == f.forum
        | none => f.einstellendeNiederlassung == some f.forum
      if buchstA || buchstB then .ja else .nein
    | .arbeitgeberGegenArbeitnehmer =>
      if istMitgliedstaatBruesselIa f.arbeitnehmerWohnsitz &&
         f.forum == f.arbeitnehmerWohnsitz then
        .ja
      else
        .nein
    | .widerklageAmAnhaengigenGericht =>
      if f.hauptklageNachAbschnitt5ImForum then .ja else .nein

/-- Art. 20 Abs. 1: Ist der Streitgenossenschafts-Gerichtsstand nach Art. 8 Nr. 1 im
    Arbeitsvertragsrecht zusätzlich anwendbar? Nur bei Klage *gegen den Arbeitgeber*, niemals bei
    Klage des Arbeitgebers gegen mehrere Arbeitnehmer! -/
def streitgenossenschaftImArbeitsrechtZulaessig : ArbeitKlagerichtung → Bool
  | .arbeitnehmerGegenArbeitgeber => true
  | .arbeitgeberGegenArbeitnehmer => false
  | .widerklageAmAnhaengigenGericht => false

/-- Sachverhalt zur Prüfung einer abweichenden Gerichtsstandsvereinbarung bei individuellen
    Arbeitsverträgen nach Art. 23 Nr. 1 und 2.
    Beachte das bewusste Fehlen einer Gemeinsamer-Wohnsitz-Ausnahme (anders als Art. 19 Nr. 3 und
    Art. 15 Nr. 3)! -/
structure ProrogationArbeitArt23 where
  nachEntstehungDerStreitigkeit : Bool
  raeumtArbeitnehmerWeitereGerichteEin : Bool
  /-- Bewusst irrelevantes Vergleichsfeld: Selbst wenn beide Parteien bei Vertragsschluss in
      demselben Mitgliedstaat ansässig waren, lässt Art. 23 keine entsprechende Ausnahme zu! -/
  gleicherMSBeiVertragsschlussUndVereinbart : Bool := false
deriving DecidableEq, Repr

/-- Art. 23 Nr. 1 und 2: Ist eine von Abschnitt 5 abweichende Gerichtsstandsvereinbarung wirksam? -/
def prorogationZulaessigArt23 (p : ProrogationArbeitArt23) : Ergebnis :=
  if p.nachEntstehungDerStreitigkeit || p.raeumtArbeitnehmerWeitereGerichteEin then
    .ja
  else
    .nein

/-! ## Ausschließliche Zuständigkeiten unabhängig vom Wohnsitz (Art. 24 Nr. 1 bis 5) -/

/-- Miet- oder Pachtdauer für die 6-Monats-Grenze des Art. 24 Nr. 1 UAbs. 2
    („höchstens sechs aufeinander folgende Monate“): Ganze aufeinanderfolgende Monate zuzüglich
    angebrochener Zusatztage (`zusatzTage`), damit die exakte Grenze `6` Monate `0` Tage vs.
    `6` Monate `1` Tag abgebildet wird. -/
structure MietdauerArt24 where
  monate : Nat
  zusatzTage : Nat := 0
deriving DecidableEq, Repr

/-- Art. 24 Nr. 1 UAbs. 2: Liegt eine positive Mietdauer von höchstens sechs aufeinander folgenden
    Monaten vor (exakte Kante: `⟨6, 0⟩` → `true`, `⟨6, 1⟩` → `false`, `⟨0, 0⟩` → `false`)? -/
def hoechstensSechsMonateArt24 (d : MietdauerArt24) : Bool :=
  decide ((d.monate > 0 ∨ d.zusatzTage > 0) ∧
          (d.monate < 6 ∨ (d.monate = 6 ∧ d.zusatzTage = 0)))

/-- Explizite Lesart zur Sprachfassungsdivergenz in Art. 24 Nr. 1 UAbs. 2 zwischen der deutschen
    Fassung („der Eigentümer sowie der Mieter oder Pächter“, vgl. `art24_1_uabs2`) und der
    englischen Fassung der VO (EU) Nr. 1215/2012 („the landlord and the tenant“). -/
inductive LesartVermieterArt24 where
  /-- Deutscher Wortlaut („der Eigentümer sowie der Mieter oder Pächter“): Maßgeblich für den
      gemeinsamen Wohnsitz im selben Mitgliedstaat ist der Wohnsitz des **Eigentümers**; ein
      Untervermieter oder im eigenen Namen vermietender Verwalter im Staat des Mieters genügt
      nicht, wenn der Eigentümer in einem anderen Staat wohnt. -/
  | wortlautEigentuemer
  /-- Lesart nach der englischen Fassung („the landlord and the tenant“): Maßgeblich für den
      gemeinsamen Wohnsitz ist der Wohnsitz des **Vermieters** (Vertragspartners des Mietvertrags,
      einschließlich Untervermieter oder im eigenen Namen auftretender Verwalter), auch wenn der
      dingliche Eigentümer anderswo wohnt. -/
  | vermieterUntervermieter_en
deriving DecidableEq, Repr

/-- Streitgegenstand einer ausschließlichen Zuständigkeit nach Art. 24 Nr. 1 bis 5
    (gilt gemäß Art. 24 Einleitung und Art. 6 Abs. 1 unabhängig vom Wohnsitz der Parteien). -/
inductive GegenstandArt24 where
  /-- Art. 24 Nr. 1 UAbs. 1: Dingliches Recht an einer unbeweglichen Sache im `belegenheitsMS`. -/
  | dinglichesRechtUnbeweglich (belegenheitsMS : Mitgliedstaat)
  /-- Art. 24 Nr. 1 UAbs. 1 und UAbs. 2: Miete oder Pacht einer unbeweglichen Sache im
      `belegenheitsMS`, ggf. mit 6-Monats-Ferienwohnungs-Ausnahme (UAbs. 2) samt Trennung von
      `eigentuemerWohnsitz` (DE-Wortlaut) und `vermieterWohnsitz` (EN-Wortlaut „landlord“). -/
  | mieteOderPachtUnbeweglich
      (belegenheitsMS : Mitgliedstaat)
      (voruebergehenderPrivaterGebrauch : Bool)
      (dauer : MietdauerArt24)
      (mieterNatuerlichePerson : Bool)
      (eigentuemerWohnsitz : Staat)
      (vermieterWohnsitz : Staat)
      (mieterWohnsitz : Staat)
      (beklagterWohnsitz : Staat)
  /-- Art. 24 Nr. 2: Gültigkeit, Nichtigkeit oder Auflösung einer Gesellschaft/juristischen Person
      oder Gültigkeit von Organbeschlüssen. Der Sitz bestimmt sich nach dem IPR des angerufenen
      Gerichts (`none` → ehrlich `.offen`). -/
  | gesellschaftOderOrganbeschluss (sitzMSNachForumIPR : Option Mitgliedstaat)
  /-- Art. 24 Nr. 3: Gültigkeit von Eintragungen in öffentliche Register im `registerMS`. -/
  | oeffentlichesRegister (registerMS : Mitgliedstaat)
  /-- Art. 24 Nr. 4 UAbs. 1 und UAbs. 2: Eintragung oder Gültigkeit von Patenten (inkl.
      Europäischem Patent für den jeweiligen Mitgliedstaat), Marken, Mustern, Modellen oder
      ähnlichen Registerrechten — unabhängig davon, ob als Klage oder Einrede aufgeworfen
      (`alsEinredeAufgeworfen` ändert die Ausschließlichkeit nicht!). -/
  | registerSchutzrechtIP (registrierungsMS : Mitgliedstaat) (alsEinredeAufgeworfen : Bool)
  /-- Art. 24 Nr. 5: Zwangsvollstreckung aus Entscheidungen im `vollstreckungsMS`. -/
  | zwangsvollstreckung (vollstreckungsMS : Mitgliedstaat)
deriving DecidableEq, Repr

/-- Art. 24 Nr. 1 UAbs. 2: Greift die 6-Monats-Ferienwohnungs-Ausnahme zugunsten des
    Beklagtenwohnsitz-Mitgliedstaats unter der gewählten `LesartVermieterArt24`?
    Kumulative Voraussetzungen:
    1. vorübergehender privater Gebrauch,
    2. positive Mietdauer von höchstens 6 aufeinander folgenden Monaten (`hoechstensSechsMonateArt24`:
       `⟨6, 0⟩` zulässig, `⟨6, 1⟩` ausgeschlossen),
    3. Mieter oder Pächter ist eine natürliche Person,
    4. Eigentümer (`.wortlautEigentuemer`, DE) bzw. Vermieter (`.vermieterUntervermieter_en`, EN)
       und Mieter/Pächter haben ihren Wohnsitz in demselben Brüssel-Ia-Mitgliedstaat,
    5. Beklagter hat dort seinen Wohnsitz (in diesem Mitgliedstaat). -/
def ferienwohnungAusnahmeArt24Nr1 (l : LesartVermieterArt24)
    (voruebergehendPrivat : Bool) (dauer : MietdauerArt24)
    (mieterNatuerlich : Bool)
    (eigentuemerWohnsitz vermieterWohnsitz mieterWohnsitz beklagterWohnsitz : Staat) : Bool :=
  let relevanteGegenseiteWohnsitz : Staat :=
    match l with
    | .wortlautEigentuemer => eigentuemerWohnsitz
    | .vermieterUntervermieter_en => vermieterWohnsitz
  voruebergehendPrivat &&
  hoechstensSechsMonateArt24 dauer &&
  mieterNatuerlich &&
  istMitgliedstaatBruesselIa relevanteGegenseiteWohnsitz &&
  (relevanteGegenseiteWohnsitz == mieterWohnsitz) &&
  (beklagterWohnsitz == relevanteGegenseiteWohnsitz)

/-- Art. 24 Nr. 1 bis 5: Ist das `forum` aufgrund einer ausschließlichen Zuständigkeit nach
    Art. 24 zuständig? (Völlig unabhängig vom Wohnsitz der Parteien — außer für die zusätzliche
    Wohnsitzzuständigkeit bei der 6-Monats-Ausnahme in Nr. 1 UAbs. 2.) -/
def ausschliesslichZustaendigArt24 (l : LesartVermieterArt24) (forum : Staat)
    (g : GegenstandArt24) : Ergebnis :=
  if !istMitgliedstaatBruesselIa forum then .nein
  else
    match g with
    | .dinglichesRechtUnbeweglich belMS =>
      if forum == .mitgliedstaat belMS then .ja else .nein
    | .mieteOderPachtUnbeweglich belMS priv dauer nat eigW vermW mieterW bekW =>
      if forum == .mitgliedstaat belMS then
        .ja
      else if ferienwohnungAusnahmeArt24Nr1 l priv dauer nat eigW vermW mieterW bekW &&
              forum == bekW then
        .ja
      else
        .nein
    | .gesellschaftOderOrganbeschluss sitzOpt =>
      match sitzOpt with
      | some sitzMS => if forum == .mitgliedstaat sitzMS then .ja else .nein
      | none => .offen
    | .oeffentlichesRegister regMS =>
      if forum == .mitgliedstaat regMS then .ja else .nein
    | .registerSchutzrechtIP ipMS _alsEinrede =>
      if forum == .mitgliedstaat ipMS then .ja else .nein
    | .zwangsvollstreckung vollMS =>
      if forum == .mitgliedstaat vollMS then .ja else .nein

/-! ## Gerichtsstandsvereinbarung (Art. 25) und rügelose Einlassung (Art. 26) -/

/-- Form der Gerichtsstandsvereinbarung nach Art. 25 Abs. 1 Buchst. a bis c und Abs. 2. -/
inductive FormArt25 where
  /-- Art. 25 Abs. 1 Buchst. a: schriftlich. -/
  | schriftlich
  /-- Art. 25 Abs. 1 Buchst. a: mündlich mit schriftlicher Bestätigung. -/
  | muendlichMitSchriftlicherBestaetigung
  /-- Art. 25 Abs. 2: elektronische Übermittlung, die eine dauerhafte Aufzeichnung ermöglicht
      (der Schriftform gleichgestellt). -/
  | elektronischDauerhafteAufzeichnung
  /-- Elektronische Übermittlung ohne Möglichkeit dauerhafter Aufzeichnung (erfüllt Abs. 2 nicht). -/
  | elektronischOhneDauerhafteAufzeichnung
  /-- Art. 25 Abs. 1 Buchst. b: Gepflogenheiten zwischen den Parteien. -/
  | gepflogenheitenZwischenParteien
  /-- Art. 25 Abs. 1 Buchst. c: anerkannter internationaler Handelsbrauch. -/
  | internationalerHandelsbrauch
  /-- Formlose Abrede ohne Bestätigung, Gepflogenheit oder Handelsbrauch. -/
  | formlos
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1 Buchst. a bis c und Abs. 2: Genügt die Form den Anforderungen des Art. 25? -/
def formErfuelltArt25 : FormArt25 → Bool
  | .schriftlich
  | .muendlichMitSchriftlicherBestaetigung
  | .elektronischDauerhafteAufzeichnung
  | .gepflogenheitenZwischenParteien
  | .internationalerHandelsbrauch => true
  | .elektronischOhneDauerhafteAufzeichnung | .formlos => false

/-- Schutz- oder Ausschließlichkeitsschranke nach Art. 25 Abs. 4. -/
inductive SchrankeArt25Abs4 where
  /-- Keine Schranke aus Art. 15, 19, 23 oder 24 berührt. -/
  | keine
  /-- Verstoß gegen Art. 15 (Versicherungssachen). -/
  | verstossArt15Versicherung
  /-- Verstoß gegen Art. 19 (Verbrauchersachen). -/
  | verstossArt19Verbraucher
  /-- Verstoß gegen Art. 23 (individuelle Arbeitsverträge). -/
  | verstossArt23Arbeit
  /-- Abbedingung einer ausschließlichen Zuständigkeit nach Art. 24. -/
  | verstossArt24Ausschliesslich
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Gerichtsstandsvereinbarung nach Art. 25 Abs. 1, 2, 4 und 5. -/
structure GerichtsstandsvereinbarungArt25 where
  /-- Vereinbartes Gericht / vereinbarter Mitgliedstaat (muss ein Brüssel-Ia-MS sein;
      der Wohnsitz der Parteien ist gemäß Art. 25 Abs. 1 Satz 1 ausdrücklich unerheblich!). -/
  vereinbarterStaat : Staat
  /-- Wohnsitz der beiden Parteien (dokumentiert die Wohnsitzunabhängigkeit des Art. 25). -/
  partei1Wohnsitz : Staat
  partei2Wohnsitz : Staat
  /-- Eingehaltene Form nach Art. 25 Abs. 1 Buchst. a bis c / Abs. 2. -/
  form : FormArt25
  /-- Ist die Vereinbarung nach dem Recht (inkl. IPR, ErwG 20) des vereinbarten Mitgliedstaats
      materiell gültig? (`none` → ehrlich `.offen`). -/
  materiellGueltigNachGerichtsstaatRecht : Option Bool
  /-- Art. 25 Abs. 4: Läuft die Vereinbarung Art. 15, 19, 23 oder 24 zuwider? -/
  schranke : SchrankeArt25Abs4 := .keine
  /-- Art. 25 Abs. 5 (Abtrennbarkeit): Ist der zugrunde liegende Hauptvertrag gültig?
      Die bloße Ungültigkeit des Hauptvertrags lässt die Gerichtsstandsvereinbarung unberührt. -/
  hauptvertragGueltig : Bool := true
  /-- Art. 25 Abs. 1 Satz 2: Haben die Parteien ausdrücklich eine bloß nicht-ausschließliche
      (fakultative) Zuständigkeit vereinbart? Bei `false` (Standard) gilt Ausschließlichkeit. -/
  ausdruecklichNichtAusschliesslich : Bool := false
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1, 2, 4 und 5: Begründet die Gerichtsstandsvereinbarung wirksam die Zuständigkeit
    des `forum`? -/
def gerichtsstandsvereinbarungWirksamArt25 (forum : Staat) (v : GerichtsstandsvereinbarungArt25) : Ergebnis :=
  if !istMitgliedstaatBruesselIa v.vereinbarterStaat ||
     forum != v.vereinbarterStaat ||
     !formErfuelltArt25 v.form ||
     v.schranke != .keine then
    .nein
  else
    match v.materiellGueltigNachGerichtsstaatRecht with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 25 Abs. 1 Satz 2: Ist eine wirksame Gerichtsstandsvereinbarung ausschließlich?
    (Zweifelsvermutung zugunsten der Ausschließlichkeit, sofern nicht anders vereinbart.) -/
def istAusschliesslicheProrogationArt25 (v : GerichtsstandsvereinbarungArt25) : Bool :=
  !v.ausdruecklichNichtAusschliesslich

/-- Geschützte Beklagtenrolle im Sinne des Art. 26 Abs. 2 (Abschnitte 3, 4 oder 5). -/
inductive GeschuetzteBeklagtenRolleArt26 where
  /-- Kein geschützter Beklagter nach Abschnitt 3, 4 oder 5 (z. B. B2B-Streit oder Unternehmer,
      Versicherer bzw. Arbeitgeber als Beklagter). -/
  | keine
  | versicherungsnehmerOderVersicherter
  | beguenstigterOderGeschaedigterVersicherung
  | verbraucher
  | arbeitnehmer
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Zuständigkeit kraft rügeloser Einlassung nach Art. 26 Abs. 1–2
    im **Erstverfahren** (zur strittigen Anwendbarkeit auf Drittstaatsbeklagte vgl.
    `LesartArt26Drittstaat` in `GeltungUndGerichtsstaende.lean`; zur umstrittenen Auswirkung eines
    Belehrungsverstoßes auf der Anerkennungsstufe vgl. `LesartBelehrungsverstossArt45` in
    `RechtshaengigkeitUndAnerkennung.lean`). -/
structure EinlassungFallArt26 where
  forum : Staat
  /-- Hat sich der Beklagte vor dem `forum` auf das Verfahren eingelassen? -/
  beklagterEingelassen : Bool
  /-- Erfolgte die Einlassung ausschließlich, um den Mangel der Zuständigkeit geltend zu machen? -/
  nurZustaendigkeitsruege : Bool
  /-- Ist ein anderes Gericht aufgrund des Art. 24 ausschließlich zuständig? -/
  anderesGerichtArt24Ausschliesslich : Bool
  /-- Besteht eine entgegenstehende ausschließliche Gerichtsstandsvereinbarung nach Art. 25?
      (Wird durch rügelose Einlassung nach Art. 26 Abs. 1 überwunden — vgl. Art. 31 Abs. 2:
      „unbeschadet des Artikels 26“!) -/
  entgegenstehendeProrogationArt25 : Bool := false
  /-- Art. 26 Abs. 2: Beklagtenrolle in Streitigkeiten nach den Abschnitten 3, 4 oder 5. -/
  geschuetzteRolle : GeschuetzteBeklagtenRolleArt26 := .keine
  /-- Art. 26 Abs. 2: Wurde der geschützte Beklagte vor der Zuständigkeitserklärung über sein
      Rügerecht und die Folgen der Einlassung oder Nichteinlassung belehrt?
      (`none` → ehrlich `.offen`, wenn `geschuetzteRolle ≠ .keine`). -/
  belehrungErfolgt : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 26 Abs. 1 und Abs. 2 (Prüfung im **Erstverfahren**): Darf sich das `forum` durch
    rügelose Einlassung des Beklagten für zuständig erklären?
    * Nicht zuständig, wenn kein Brüssel-Ia-MS, keine Einlassung, bloße Zuständigkeitsrüge oder
      entgegenstehende ausschließliche Zuständigkeit nach Art. 24.
    * Bei geschützten Beklagten nach Abschnitten 3, 4 oder 5 (Abs. 2): Das Erstgericht hat vor der
      Zuständigkeitserklärung die Belehrung sicherzustellen (`some true` → `.ja`, `some false` →
      `.nein`, `none` → `.offen`). Entscheidet ein Erstgericht gleichwohl unter Verstoß gegen
      Art. 26 Abs. 2, richtet sich die umstrittene Frage einer Anerkennungsversagung im Zweitstaat
      nach `LesartBelehrungsverstossArt45` (Art. 45 Abs. 1 Buchst. e Ziff. i vs. Art. 45 Abs. 3)
      in `RechtshaengigkeitUndAnerkennung.lean`.
    * Eine entgegenstehende Gerichtsstandsvereinbarung nach Art. 25 steht der Heilung durch
      rügelose Einlassung nach Art. 26 nicht entgegen. -/
def zustaendigkeitDurchEinlassungArt26 (f : EinlassungFallArt26) : Ergebnis :=
  if !istMitgliedstaatBruesselIa f.forum ||
     !f.beklagterEingelassen ||
     f.nurZustaendigkeitsruege ||
     f.anderesGerichtArt24Ausschliesslich then
    .nein
  else
    match f.geschuetzteRolle with
    | .keine => .ja
    | _ =>
      match f.belehrungErfolgt with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-! ## Beweise, beidseitige Grenzen und Struktursätze -/

/-- Art. 17 Abs. 1 (rechtsaktübergreifende Dual-Use-Divergenz zwischen Brüssel-Ia-VO und
    VRRL/Klausel-RL): Bei gemischt privat-beruflicher Nutzung mit spürbarem, aber nicht
    überwiegendem beruflichem Anteil verneint die **geltende EuGH-Linie zu Art. 17 Brüssel-Ia-VO**
    (*Gruber*, Rs. C-464/01, bestätigt durch *Schrems*, Rs. C-498/16, und *Milivojević*,
    Rs. C-630/17) die Verbrauchereigenschaft (`false`), während der **rechtsaktübergreifende
    Vergleichsmaßstab** aus ErwG 17 VRRL 2011/83/EU / EuGH *YYY* (Rs. C-570/21 zur Klausel-RL
    93/13/EWG) sie bejaht (`true`). Bei rein privater, geringfügig beruflicher, überwiegend
    beruflicher und rein beruflicher Nutzung stimmen beide Maßstäbe überein. -/
theorem art17_gruber_vs_erwg17_dual_use_divergenz :
    istVerbraucherArt17 true .reinPrivat = true ∧
    istVerbraucherVergleichVrrlYyy true .reinPrivat = true ∧
    istVerbraucherArt17 true .gemischtGeringfuegigBeruflich = true ∧
    istVerbraucherVergleichVrrlYyy true .gemischtGeringfuegigBeruflich = true ∧
    -- Rechtsaktübergreifende Divergenzzone: spürbar, aber nicht überwiegend beruflich
    istVerbraucherArt17 true .gemischtNichtUeberwiegendBeruflich = false ∧
    istVerbraucherVergleichVrrlYyy true .gemischtNichtUeberwiegendBeruflich = true ∧
    -- Überwiegend oder rein beruflich sowie juristische Person: nach beiden Maßstäben false
    istVerbraucherArt17 true .gemischtUeberwiegendBeruflich = false ∧
    istVerbraucherVergleichVrrlYyy true .gemischtUeberwiegendBeruflich = false ∧
    istVerbraucherVergleichVrrlYyy true .reinBeruflich = false ∧
    istVerbraucherVergleichVrrlYyy false .reinPrivat = false := by
  decide

/-- Art. 17 bis 19 (*Alpenhof*-Ausrichten, Drittstaats-Unternehmer über Art. 18 Abs. 1 / Art. 6
    Abs. 1, Beförderungsausnahme vs. Pauschalreise, *Gruber*-Schranke und Art. 19 Schranken):
    * Ein deutscher Verbraucher kann einen US-Unternehmer (Drittstaat, ohne EU-Niederlassung!)
      nach Art. 18 Abs. 1 in DE verklagen, wenn dieser seine Tätigkeit auf DE ausgerichtet hat.
    * Bloße Abrufbarkeit einer Website genügt nicht (*Pammer/Alpenhof*); ungeklärtes Ausrichten
      führt ehrlich zu `.offen`.
    * Reiner Beförderungsvertrag scheidet nach Art. 17 Abs. 3 aus, Pauschalreise bleibt erfasst.
    * Ein Hotelvertrag in AT (*Alpenhof*) fällt anders als in Art. 6 Abs. 4 Buchst. a Rom I in
      den Verbrauchergerichtsstand der Brüssel-Ia-VO.
    * Bei spürbarer, nicht überwiegend beruflicher Mischnutzung verwehrt die geltende
      *Gruber*/*Schrems*/*Milivojević*-Linie den Verbrauchergerichtsstand des Art. 18 (`.nein`),
      während der Vergleichsmaßstab ErwG 17 VRRL / *YYY* Verbrauchereigenschaft bejaht. -/
theorem art17_bis_19_verbraucher_alpenhof_drittstaat_und_prorogation :
    let de := Staat.mitgliedstaat .DE
    let atSt := Staat.mitgliedstaat .AT
    let us := Staat.drittstaat "US"
    let basisUS : VerbraucherFallArt17Bis18 := {
      forum := de
      natuerlichePerson := true
      nutzungszweck := .reinPrivat
      verbraucherWohnsitz := de
      unternehmerWohnsitz := us
      vertragstyp := .sonstigerVertragMitAusrichten .ausgerichtetAufVerbraucherstaat
      klagerichtung := .verbraucherGegenUnternehmer
    }
    -- Drittstaats-Unternehmer (US) ohne EU-Niederlassung in DE verklagbar (Art. 18 Abs. 1)
    gerichtsstandVerbraucherArt18 basisUS = .ja ∧
    -- Bloße Website-Abrufbarkeit genügt nicht; ungeklärtes Ausrichten → `.offen`
    gerichtsstandVerbraucherArt18
      { basisUS with vertragstyp := .sonstigerVertragMitAusrichten .nurWebsiteAbrufbar } = .nein ∧
    gerichtsstandVerbraucherArt18
      { basisUS with vertragstyp := .sonstigerVertragMitAusrichten .ungeklaert } = .offen ∧
    -- Hotel Alpenhof (AT-Unternehmer, reine Auslandsdienstleistung): in DE verklagbar!
    gerichtsstandVerbraucherArt18
      { basisUS with unternehmerWohnsitz := atSt } = .ja ∧
    -- Unternehmerklage gegen Verbraucher: nur in DE, nicht in AT (Art. 18 Abs. 2)
    gerichtsstandVerbraucherArt18
      { basisUS with
        unternehmerWohnsitz := atSt
        forum := atSt
        klagerichtung := .unternehmerGegenVerbraucher } = .nein ∧
    gerichtsstandVerbraucherArt18
      { basisUS with
        unternehmerWohnsitz := atSt
        forum := de
        klagerichtung := .unternehmerGegenVerbraucher } = .ja ∧
    -- Art. 17 Abs. 3: reiner Beförderungsvertrag ausgeschlossen, Pauschalreise erfasst
    gerichtsstandVerbraucherArt18
      { basisUS with vertragstyp := .reinerBefoerderungsvertrag } = .nein ∧
    gerichtsstandVerbraucherArt18
      { basisUS with vertragstyp := .pauschalreise .ausgerichtetAufVerbraucherstaat } = .ja ∧
    -- Geltende Gruber/Schrems/Milivojević-Linie sperrt Art. 18 bei nicht bloß geringfügiger Mischnutzung
    gerichtsstandVerbraucherArt18
      { basisUS with nutzungszweck := .gemischtNichtUeberwiegendBeruflich } = .nein ∧
    gerichtsstandVerbraucherArt18
      { basisUS with nutzungszweck := .gemischtGeringfuegigBeruflich } = .ja ∧
    -- Art. 19 Prorogationsschranken (Nr. 1, Nr. 2, Nr. 3 inkl. nationaler Zulässigkeit)
    prorogationZulaessigArt19
      { nachEntstehungDerStreitigkeit := false, raeumtVerbraucherWeitereGerichteEin := false,
        gleicherMSBeiVertragsschlussUndVereinbart := false } = .nein ∧
    prorogationZulaessigArt19
      { nachEntstehungDerStreitigkeit := true, raeumtVerbraucherWeitereGerichteEin := false,
        gleicherMSBeiVertragsschlussUndVereinbart := false } = .ja ∧
    prorogationZulaessigArt19
      { nachEntstehungDerStreitigkeit := false, raeumtVerbraucherWeitereGerichteEin := true,
        gleicherMSBeiVertragsschlussUndVereinbart := false } = .ja ∧
    prorogationZulaessigArt19
      { nachEntstehungDerStreitigkeit := false, raeumtVerbraucherWeitereGerichteEin := false,
        gleicherMSBeiVertragsschlussUndVereinbart := true,
        zulaessigNachRechtDiesesMS := some true } = .ja ∧
    prorogationZulaessigArt19
      { nachEntstehungDerStreitigkeit := false, raeumtVerbraucherWeitereGerichteEin := false,
        gleicherMSBeiVertragsschlussUndVereinbart := true,
        zulaessigNachRechtDiesesMS := none } = .offen := by
  decide

/-- Art. 20 bis 23 (Arbeitsverträge, Drittstaats-Arbeitgeber Art. 20 Abs. 2 / Art. 21 Abs. 2 und
    Asymmetrie der Prorogationsschranken Art. 23 vs. Art. 19 Nr. 3):
    * Ein Arbeitnehmer kann einen US-Arbeitgeber ohne EU-Niederlassung über Art. 21 Abs. 2 am
      gewöhnlichen Arbeitsort in DE (oder subsidiär an der einstellenden Niederlassung) verklagen;
      besitzt der US-Arbeitgeber eine betriebsbezogene Niederlassung in NL, ist zusätzlich NL nach
      Art. 20 Abs. 2 i. V. m. Art. 21 Abs. 1 Buchst. a zuständig.
    * Eine Vorab-Gerichtsstandsvereinbarung zugunsten des gemeinsamen Vertragsschluss-MS ist bei
      Verbrauchern unter Art. 19 Nr. 3 zulässig (`.ja`), bei Arbeitnehmern nach Art. 23 dagegen
      stets unwirksam (`.nein`)! -/
theorem art20_bis_23_arbeit_drittstaat_und_asymmetrie_zu_art19 :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let nl := Staat.mitgliedstaat .NL
    let us := Staat.drittstaat "US"
    let arbeitUS : ArbeitsvertragFallArt20Bis22 := {
      forum := de
      arbeitnehmerWohnsitz := fr
      arbeitgeberWohnsitz := us
      euNiederlassungFuerStreit := none
      gewoehnlicherArbeitsstaat := some de
      einstellendeNiederlassung := some nl
      klagerichtung := .arbeitnehmerGegenArbeitgeber
    }
    -- Drittstaats-Arbeitgeber über Art. 21 Abs. 2 am gewöhnlichen Arbeitsort DE verklagbar,
    -- nicht aber an der subsidiären einstellenden Niederlassung NL (da gewöhnlicher Arbeitsort existiert)
    gerichtsstandArbeitArt20Bis22 arbeitUS = .ja ∧
    gerichtsstandArbeitArt20Bis22 { arbeitUS with forum := nl } = .nein ∧
    -- Fehlt ein einheitlicher gewöhnlicher Arbeitsstaat → subsidiär einstellende Niederlassung NL
    gerichtsstandArbeitArt20Bis22
      { arbeitUS with forum := nl, gewoehnlicherArbeitsstaat := none } = .ja ∧
    -- Über Zweigniederlassungsfiktion Art. 20 Abs. 2 wird NL auch bei bestehendem Arbeitsort DE zuständig
    gerichtsstandArbeitArt20Bis22
      { arbeitUS with forum := nl, euNiederlassungFuerStreit := some nl } = .ja ∧
    -- Arbeitgeberklage nur am Arbeitnehmerwohnsitz FR (Art. 22 Abs. 1)
    gerichtsstandArbeitArt20Bis22
      { arbeitUS with forum := fr, klagerichtung := .arbeitgeberGegenArbeitnehmer } = .ja ∧
    gerichtsstandArbeitArt20Bis22
      { arbeitUS with forum := de, klagerichtung := .arbeitgeberGegenArbeitnehmer } = .nein ∧
    -- Asymmetrie Art. 20 Abs. 1: Art. 8 Nr. 1 nur gegen den Arbeitgeber
    streitgenossenschaftImArbeitsrechtZulaessig .arbeitnehmerGegenArbeitgeber = true ∧
    streitgenossenschaftImArbeitsrechtZulaessig .arbeitgeberGegenArbeitnehmer = false ∧
    -- Systemasymmetrie Art. 19 Nr. 3 vs. Art. 23: Gemeinsamer MS bei Vertragsschluss hilft Art. 23 nicht!
    prorogationZulaessigArt19
      { nachEntstehungDerStreitigkeit := false, raeumtVerbraucherWeitereGerichteEin := false,
        gleicherMSBeiVertragsschlussUndVereinbart := true,
        zulaessigNachRechtDiesesMS := some true } = .ja ∧
    prorogationZulaessigArt23
      { nachEntstehungDerStreitigkeit := false, raeumtArbeitnehmerWeitereGerichteEin := false,
        gleicherMSBeiVertragsschlussUndVereinbart := true } = .nein ∧
    prorogationZulaessigArt23
      { nachEntstehungDerStreitigkeit := false, raeumtArbeitnehmerWeitereGerichteEin := true } = .ja := by
  decide

/-- Struktursatz zu Art. 23: Der gemeinsame Wohnsitz bei Vertragsschluss beeinflusst die
    Prorogationsschranke des Art. 23 niemals (anders als Art. 19 Nr. 3). -/
theorem art23_gemeinsamer_wohnsitz_irrelevant (n r g1 g2 : Bool) :
    prorogationZulaessigArt23 ⟨n, r, g1⟩ = prorogationZulaessigArt23 ⟨n, r, g2⟩ := by
  rfl

/-- Art. 24 Nr. 1 bis 5 (ausschließliche Zuständigkeiten und exakte 6-Monats-Grenze):
    * Nr. 1 UAbs. 2 Ferienwohnung in ES (Eigentümer = Vermieter und Mieter in DE): bei **genau
      6 Monaten 0 Tagen** (`⟨6, 0⟩`) ist sowohl ES als auch DE zuständig; bereits bei **6 Monaten
      und 1 Tag** (`⟨6, 1⟩` — exakte Kante von „höchstens sechs aufeinander folgende Monate“!),
      bei `⟨0, 0⟩`, bei juristischer Person als Mieter oder bei abweichendem Eigentümer- und
      Vermieterwohnsitz (z. B. AT) bleibt ausschließlich ES zuständig!
    * Nr. 2 Gesellschaftssitz nach Forum-IPR (`none` → `.offen`).
    * Nr. 4 IP-Gültigkeit auch als Einrede (*GAT/LuK*) ausschließlich im Registrierungs-MS.
    * Nr. 5 Zwangsvollstreckung ausschließlich im Vollstreckungs-MS. -/
theorem art24_ausschliesslich_und_sechs_monats_grenze :
    let de := Staat.mitgliedstaat .DE
    let es := Staat.mitgliedstaat .ES
    let atSt := Staat.mitgliedstaat .AT
    let fr := Staat.mitgliedstaat .FR
    -- Nr. 1: Ferienwohnung in ES, Eigentümer = Vermieter DE, Mieter DE, Beklagter DE
    let ferien6m0d : GegenstandArt24 :=
      .mieteOderPachtUnbeweglich .ES true ⟨6, 0⟩ true de de de de
    let ferien6m1d : GegenstandArt24 :=
      .mieteOderPachtUnbeweglich .ES true ⟨6, 1⟩ true de de de de
    -- Genau 6 Monate 0 Tage (und 14 Tage): ES UND DE zuständig!
    ausschliesslichZustaendigArt24 .wortlautEigentuemer es ferien6m0d = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de ferien6m0d = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer fr ferien6m0d = .nein ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de
      (.mieteOderPachtUnbeweglich .ES true ⟨0, 14⟩ true de de de de) = .ja ∧
    -- Exakte Kante 6 Monate + 1 Tag (und 0 Tage): nur noch ES, nicht mehr DE!
    ausschliesslichZustaendigArt24 .wortlautEigentuemer es ferien6m1d = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de ferien6m1d = .nein ∧
    ausschliesslichZustaendigArt24 .vermieterUntervermieter_en de ferien6m1d = .nein ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de
      (.mieteOderPachtUnbeweglich .ES true ⟨0, 0⟩ true de de de de) = .nein ∧
    -- Juristische Person als Mieter (trotz ≤ 6 Monate): nur ES
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de
      (.mieteOderPachtUnbeweglich .ES true ⟨6, 0⟩ false de de de de) = .nein ∧
    -- Eigentümer und Vermieter in AT (≠ Mieter DE, trotz ≤ 6 Monate): nur ES
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de
      (.mieteOderPachtUnbeweglich .ES true ⟨6, 0⟩ true atSt atSt de de) = .nein ∧
    -- Dingliches Recht: keine 6-Monats-Ausnahme
    ausschliesslichZustaendigArt24 .wortlautEigentuemer es (.dinglichesRechtUnbeweglich .ES) = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de (.dinglichesRechtUnbeweglich .ES) = .nein ∧
    -- Nr. 2: Gesellschaftssitz nach Forum-IPR
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de (.gesellschaftOderOrganbeschluss (some .DE)) = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer fr (.gesellschaftOderOrganbeschluss (some .DE)) = .nein ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de (.gesellschaftOderOrganbeschluss none) = .offen ∧
    -- Nr. 3, Nr. 4 (Klage UND Einrede!) und Nr. 5
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de (.oeffentlichesRegister .DE) = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de (.registerSchutzrechtIP .DE true) = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer fr (.registerSchutzrechtIP .DE true) = .nein ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer fr (.zwangsvollstreckung .FR) = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de (.zwangsvollstreckung .FR) = .nein := by
  decide

/-- Art. 24 Nr. 1 UAbs. 2 (Sprachfassungsdivergenz Deutsch vs. Englisch — „der Eigentümer sowie
    der Mieter oder Pächter“ vs. englisch „the landlord and the tenant“):
    * **Auslösefall:** Eine Ferienwohnung in ES wird für vorübergehenden privaten Gebrauch
      (höchstens 6 Monate, hier `⟨2, 0⟩` und an der Kante `⟨6, 0⟩`) von einem Untervermieter bzw.
      im eigenen Namen auftretenden Verwalter mit Wohnsitz in DE an eine natürliche Person mit
      Wohnsitz in DE vermietet, während der dingliche **Eigentümer** seinen Wohnsitz in AT hat
      (Beklagter in DE).
      - Nach der deutschen Fassung (`.wortlautEigentuemer`) fehlt der gemeinsame Wohnsitz von
        *Eigentümer* (AT) und Mieter (DE) → DE ist **nicht** zuständig (`.nein`), nur ES!
      - Nach der englischen Fassung (`.vermieterUntervermieter_en`, „the landlord and the tenant“)
        haben *Vermieter* (DE) und Mieter (DE) denselben Wohnsitzstaat → auch DE ist zuständig
        (`.ja`)!
    * **Übereinstimmung:** Wohnt der Eigentümer selbst in DE (= Vermieter), liefern beide Lesarten
      bei `⟨6, 0⟩` übereinstimmend `.ja` und bei `⟨6, 1⟩` übereinstimmend `.nein`. -/
theorem art24_1_uabs2_eigentuemer_vs_landlord_divergenz :
    let de := Staat.mitgliedstaat .DE
    let es := Staat.mitgliedstaat .ES
    let atSt := Staat.mitgliedstaat .AT
    -- Auslösefall: Untervermieter/Verwalter in DE, Mieter in DE, dinglicher Eigentümer in AT
    let untervermietung2m : GegenstandArt24 :=
      .mieteOderPachtUnbeweglich .ES true ⟨2, 0⟩ true atSt de de de
    let untervermietung6m0d : GegenstandArt24 :=
      .mieteOderPachtUnbeweglich .ES true ⟨6, 0⟩ true atSt de de de
    let untervermietung6m1d : GegenstandArt24 :=
      .mieteOderPachtUnbeweglich .ES true ⟨6, 1⟩ true atSt de de de
    -- Belegenheitsstaat ES ist nach beiden Sprachfassungen stets zuständig
    ausschliesslichZustaendigArt24 .wortlautEigentuemer es untervermietung2m = .ja ∧
    ausschliesslichZustaendigArt24 .vermieterUntervermieter_en es untervermietung2m = .ja ∧
    -- Divergenz am Beklagtenwohnsitz DE (sowohl bei 2 Monaten als auch an der 6-Monats-Kante):
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de untervermietung2m = .nein ∧
    ausschliesslichZustaendigArt24 .vermieterUntervermieter_en de untervermietung2m = .ja ∧
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de untervermietung6m0d = .nein ∧
    ausschliesslichZustaendigArt24 .vermieterUntervermieter_en de untervermietung6m0d = .ja ∧
    -- Überschreitung um 1 Tag (6 Monate + 1 Tag): beide Lesarten `.nein` für DE
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de untervermietung6m1d = .nein ∧
    ausschliesslichZustaendigArt24 .vermieterUntervermieter_en de untervermietung6m1d = .nein ∧
    -- Eigentümer = Vermieter in DE: beide Lesarten stimmen überein
    ausschliesslichZustaendigArt24 .wortlautEigentuemer de
      (.mieteOderPachtUnbeweglich .ES true ⟨6, 0⟩ true de de de de) = .ja ∧
    ausschliesslichZustaendigArt24 .vermieterUntervermieter_en de
      (.mieteOderPachtUnbeweglich .ES true ⟨6, 0⟩ true de de de de) = .ja := by
  decide

/-- Struktursatz zu Art. 24 Nr. 4 (Kodifizierung von EuGH *GAT/LuK*, Rs. C-4/03): Ob die
    Ungültigkeit eines eingetragenen Schutzrechts als Klage oder bloß als Einrede aufgeworfen wird,
    ändert an der ausschließlichen Zuständigkeit des Registrierungs-Mitgliedstaats nichts. -/
theorem art24_4_einrede_wie_klage_ausschliesslich (l : LesartVermieterArt24) (forum : Staat)
    (ipMS : Mitgliedstaat) :
    ausschliesslichZustaendigArt24 l forum (.registerSchutzrechtIP ipMS true) =
    ausschliesslichZustaendigArt24 l forum (.registerSchutzrechtIP ipMS false) := by
  rfl

/-- Struktursatz zu Art. 25 Abs. 1 und Abs. 5 (Wohnsitzunabhängigkeit und Abtrennbarkeit):
    Weder der Wohnsitz der Parteien (selbst zwei Drittstaatsparteien!) noch die Ungültigkeit des
    zugrunde liegenden Hauptvertrags stehen einer form- und schrankenkonformen, nach dem Recht des
    vereinbarten Mitgliedstaats materiell gültigen Gerichtsstandsvereinbarung entgegen. -/
theorem art25_wohnsitzunabhaengig_und_abtrennbar (ms : Mitgliedstaat)
    (p1 p2 : Staat) (hauptvertragGueltig : Bool) (form : FormArt25)
    (hForm : formErfuelltArt25 form = true) :
    gerichtsstandsvereinbarungWirksamArt25 (.mitgliedstaat ms) {
      vereinbarterStaat := .mitgliedstaat ms
      partei1Wohnsitz := p1
      partei2Wohnsitz := p2
      form := form
      materiellGueltigNachGerichtsstaatRecht := some true
      schranke := .keine
      hauptvertragGueltig := hauptvertragGueltig
    } = .ja := by
  simp [gerichtsstandsvereinbarungWirksamArt25, istMitgliedstaatBruesselIa, hForm]

/-- Art. 25 (Formen, elektronische Übermittlung Abs. 2, materielle Gültigkeit, Schranken Abs. 4)
    und Art. 26 (rügelose Einlassung, Art.-24-Sperre, Heilung von Art. 25 sowie Belehrungspflicht
    Abs. 2 zugunsten geschützter Personen): beidseitige Grenzen. -/
theorem art25_und_art26_grenzen_und_belehrungspflicht :
    let de := Staat.mitgliedstaat .DE
    let us := Staat.drittstaat "US"
    let ch := Staat.drittstaat "CH"
    let basisV : GerichtsstandsvereinbarungArt25 := {
      vereinbarterStaat := de
      partei1Wohnsitz := us
      partei2Wohnsitz := ch
      form := .elektronischDauerhafteAufzeichnung
      materiellGueltigNachGerichtsstaatRecht := some true
    }
    -- Art. 25: Zwei Drittstaatsparteien (US, CH) mit elektronischer dauerhafter Aufzeichnung → wirksam!
    gerichtsstandsvereinbarungWirksamArt25 de basisV = .ja ∧
    istAusschliesslicheProrogationArt25 basisV = true ∧
    -- Elektronisch ohne dauerhafte Aufzeichnung oder formlos → unwirksam
    gerichtsstandsvereinbarungWirksamArt25 de
      { basisV with form := .elektronischOhneDauerhafteAufzeichnung } = .nein ∧
    gerichtsstandsvereinbarungWirksamArt25 de { basisV with form := .formlos } = .nein ∧
    -- Ungeklärte materielle Gültigkeit nach Recht des Gerichtsstaats → `.offen`
    gerichtsstandsvereinbarungWirksamArt25 de
      { basisV with materiellGueltigNachGerichtsstaatRecht := none } = .offen ∧
    -- Schranken des Art. 25 Abs. 4 (Art. 15, 19, 23, 24) machen Vereinbarung wirkungslos
    gerichtsstandsvereinbarungWirksamArt25 de { basisV with schranke := .verstossArt15Versicherung } = .nein ∧
    gerichtsstandsvereinbarungWirksamArt25 de { basisV with schranke := .verstossArt19Verbraucher } = .nein ∧
    gerichtsstandsvereinbarungWirksamArt25 de { basisV with schranke := .verstossArt23Arbeit } = .nein ∧
    gerichtsstandsvereinbarungWirksamArt25 de { basisV with schranke := .verstossArt24Ausschliesslich } = .nein ∧
    -- Art. 26 Abs. 1: B2B-Einlassung heilt auch entgegenstehende Art.-25-Prorogation,
    -- aber niemals bloße Zuständigkeitsrüge oder Art. 24!
    zustaendigkeitDurchEinlassungArt26
      { forum := de, beklagterEingelassen := true, nurZustaendigkeitsruege := false,
        anderesGerichtArt24Ausschliesslich := false,
        entgegenstehendeProrogationArt25 := true } = .ja ∧
    zustaendigkeitDurchEinlassungArt26
      { forum := de, beklagterEingelassen := true, nurZustaendigkeitsruege := true,
        anderesGerichtArt24Ausschliesslich := false } = .nein ∧
    zustaendigkeitDurchEinlassungArt26
      { forum := de, beklagterEingelassen := true, nurZustaendigkeitsruege := false,
        anderesGerichtArt24Ausschliesslich := true } = .nein ∧
    -- Art. 26 Abs. 2: Geschützter Verbraucher/Arbeitnehmer/Versicherungsnehmer braucht Belehrung!
    zustaendigkeitDurchEinlassungArt26
      { forum := de, beklagterEingelassen := true, nurZustaendigkeitsruege := false,
        anderesGerichtArt24Ausschliesslich := false,
        geschuetzteRolle := .verbraucher, belehrungErfolgt := some false } = .nein ∧
    zustaendigkeitDurchEinlassungArt26
      { forum := de, beklagterEingelassen := true, nurZustaendigkeitsruege := false,
        anderesGerichtArt24Ausschliesslich := false,
        geschuetzteRolle := .verbraucher, belehrungErfolgt := none } = .offen ∧
    zustaendigkeitDurchEinlassungArt26
      { forum := de, beklagterEingelassen := true, nurZustaendigkeitsruege := false,
        anderesGerichtArt24Ausschliesslich := false,
        geschuetzteRolle := .verbraucher, belehrungErfolgt := some true } = .ja ∧
    zustaendigkeitDurchEinlassungArt26
      { forum := de, beklagterEingelassen := true, nurZustaendigkeitsruege := false,
        anderesGerichtArt24Ausschliesslich := false,
        geschuetzteRolle := .arbeitnehmer, belehrungErfolgt := some false } = .nein := by
  decide

/-- Struktursatz zu Art. 26 Abs. 2 (Prüfung im Erstverfahren): Ohne erfolgte gerichtliche
    Belehrung (`some false`) darf sich das Erstgericht gegenüber keiner der geschützten
    Personengruppen der Abschnitte 3, 4 oder 5 nach Art. 26 Abs. 1 für zuständig erklären.
    (Zur umstrittenen Anerkennungsversagung bei gleichwohl ergangenem Urteil vgl.
    `LesartBelehrungsverstossArt45` und `art26_2_art45_1_e_belehrungsverstoss_divergenz` in
    `RechtshaengigkeitUndAnerkennung.lean`.) -/
theorem art26_2_ohne_belehrung_nie_zustaendig (f : EinlassungFallArt26)
    (hGeschuetzt : f.geschuetzteRolle ≠ .keine)
    (hKeineBelehrung : f.belehrungErfolgt = some false) :
    zustaendigkeitDurchEinlassungArt26 f = .nein := by
  unfold zustaendigkeitDurchEinlassungArt26
  split
  · rfl
  · cases hRolle : f.geschuetzteRolle with
    | keine => exact absurd hRolle hGeschuetzt
    | versicherungsnehmerOderVersicherter
    | beguenstigterOderGeschaedigterVersicherung
    | verbraucher
    | arbeitnehmer =>
      simp [hKeineBelehrung]

end EuLawLean.BruesselIa
