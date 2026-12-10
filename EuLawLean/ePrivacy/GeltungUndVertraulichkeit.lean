import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.DSGVO.FristenUndAuskunft

/-!
# ePrivacy-Richtlinie: Geltungsbereich, Begriffe, Vertraulichkeit, Cookies und Beschränkungen (Art. 1–3, 5, 15, 17–20 RL 2002/58/EG)

Fassung: Konsolidierte Fassung vom 19. 12. 2009 (`02002L0058-20091219`, Stand `002.007`,
einschließlich der Änderungen durch RL 2006/24/EG und RL 2009/136/EG sowie der deutschen
Berichtigungen ABl. L 241 vom 10. 9. 2013, S. 9 und ABl. L 162 vom 23. 6. 2017, S. 56) der
Richtlinie 2002/58/EG des Europäischen Parlaments und des Rates vom 12. Juli 2002 über die
Verarbeitung personenbezogener Daten und den Schutz der Privatsphäre in der elektronischen
Kommunikation (Datenschutzrichtlinie für elektronische Kommunikation); ergänzend Erstfassung
ABl. L 201 vom 31. 7. 2002, S. 37 (`32002L0058`) ausschließlich für ursprüngliche Erwägungsgründe
(ErwG 10, 11, 12, 17, 22, 23, 24, 25) sowie Änderungs-RL 2009/136/EG (`32009L0136`) für ErwG 66.
Querverweise zur DSGVO stützen sich auf `02016R0679-20160504` (`EuLawLean.DSGVO.FristenUndAuskunft`).

Quellen- und Geltungshinweise (streng anhand `02002L0058-20091219`):
* **Keine neueren deutschen Berichtigungen:** Die vier in CELLAR verzeichneten Berichtigungen
  `32002L0058R(01)` bis `R(04)` betreffen ausschließlich Slowakisch, Tschechisch, Bulgarisch und
  Lettisch; die beiden deutschen Berichtigungen zu RL 2009/136/EG (2013 und 2017) sind bereits in
  `02002L0058-20091219` (`002.007`) eingearbeitet.
* **Fortgeltende Verweise auf aufgehobene Vorgängerakte:**
  - Sämtliche Verweise auf die zum **25. 5. 2018** aufgehobene **RL 95/46/EG** (Art. 1 Abs. 2,
    Art. 2 Einl. und Buchst. f, Art. 4 Abs. 1a, Art. 5 Abs. 3, Art. 13 Abs. 2, Art. 15 Abs. 1–3)
    werden über **Art. 94 Abs. 2 DSGVO** verbindlich auf die DSGVO (VO (EU) 2016/679) bzw. auf den
    Europäischen Datenschutzausschuss (EDSA) umgeleitet (insbesondere Einwilligungsbegriff
    Art. 2 Buchst. f → Art. 4 Nr. 11 und Art. 7 DSGVO).
  - Der Verweis in Art. 2 Einl. auf die **Rahmenrichtlinie 2002/21/EG** wurde zum **21. 12. 2020**
    durch **Art. 125 RL (EU) 2018/1972 (EECC)** auf den Europäischen Kodex für die elektronische
    Kommunikation umgeleitet; dessen **Art. 2 Nr. 4** erweiterte den Begriff „elektronischer
    Kommunikationsdienst“ ausdrücklich auf **nummernunabhängige interpersonelle
    Kommunikationsdienste (OTT-Dienste wie Messenger/Webmail)** (externe Norm, hier explizit über
    `OTTRegime` abgebildet).
  - **Art. 15 Abs. 1a** verweist im konsolidierten Normtext `02002L0058-20091219` weiterhin auf die
    **Vorratsdatenspeicherungs-RL 2006/24/EG**, obwohl der EuGH diese in verb. Rs. C-293/12 und
    C-594/12 (*Digital Rights Ireland*, Urteil vom 8. 4. 2014) **rückwirkend für ungültig** erklärt
    hat. Art. 15 Abs. 1a ist damit **gegenstandslos** (er nahm ursprünglich Daten aus Art. 15 Abs. 1
    heraus, deren Vorratsspeicherung die RL 2006/24/EG zwingend vorschrieb; nach deren
    Nichtigerklärung entsteht aus Art. 15 Abs. 1a keine Ausschlusswirkung mehr, und es besteht
    insoweit keine offene Lesartwahl).
* **Art. 1 Abs. 3 vs. Art. 15 Abs. 1 (EuGH *Tele2 Sverige* C-203/15, *Privacy International*
  C-623/17, *La Quadrature du Net* C-511/18):**
  Unmittelbare Tätigkeiten staatlicher Stellen (Nachrichtendienste, Polizei, Strafverfolgung)
  *ohne* Auferlegung von Verarbeitungs-, Speicherungs- oder Übermittlungspflichten an Anbieter
  elektronischer Kommunikationsdienste fallen nach **Art. 1 Abs. 3** aus dem Anwendungsbereich
  heraus (`.nein`). Nationale Rechtsvorschriften, die hingegen **Anbietern elektronischer
  Kommunikationsdienste** Verarbeitungs-, Speicherungs- oder Übermittlungspflichten auferlegen
  (auch zu Zwecken der nationalen Sicherheit oder Strafverfolgung), fallen **in** den
  Anwendungsbereich der Richtlinie (`.ja`) und sind am Maßstab des **Art. 15 Abs. 1** zu prüfen.
* **Endgeräteschutz jenseits personenbezogener Daten (Art. 5 Abs. 3 vs. Art. 1 Abs. 1 / Art. 3):**
  Nach gefestigter EuGH-Rechtsprechung (Rs. C-673/17 *Planet49*, Urteil vom 1. 10. 2019, Rn. 68–71)
  erfasst Art. 5 Abs. 3 jede Speicherung von oder jeden Zugriff auf Informationen im Endgerät eines
  Teilnehmers oder Nutzers — **unabhängig davon, ob es sich um personenbezogene Daten handelt**, und
  unabhängig davon, ob der Zugreifende ein Telekommunikationsbetreiber i. S. d. Art. 3 ist. Eine
  **vorangekreuzte Checkbox** stellt nach *Planet49* (Rn. 52–65) niemals eine wirksame Einwilligung
  dar.

Modelliert:
* **Art. 1 Abs. 1–3 & Art. 3:** Sachlicher Anwendungsbereich (Verarbeitung personenbezogener Daten
  in Verbindung mit der Bereitstellung öffentlich zugänglicher elektronischer Kommunikationsdienste
  in öffentlichen Kommunikationsnetzen in der Union, einschließlich Netzen mit Datenerfassungs- und
  Identifizierungsgeräten), Differenzierung der Bereichsausschlüsse nach Art. 1 Abs. 3 zwischen
  unmittelbarer Staatstätigkeit und anbieterbezogenen gesetzlichen Pflichten (*Privacy International*
  C-623/17) sowie stichtagsgebundene OTT-Einbeziehung über `ottRegimeAmDatum` (EECC ab 21. 12. 2020).
* **Art. 2 Einl. und Buchst. a–d, f–i:** Begriffsbestimmungen (Nutzer, Teilnehmer als natürliche
  oder juristische Person, Verkehrsdaten, Standortdaten, Nachricht mit Rundfunkausnahme und
  Rückausnahme bei Identifizierbarkeit, Dienst mit Zusatznutzen, elektronische Post, Verletzung des
  Schutzes personenbezogener Daten) sowie die gesetzliche **Einwilligungs-Umleitung** (Art. 2
  Buchst. f i. V. m. Art. 94 Abs. 2, Art. 4 Nr. 11 und Art. 7 DSGVO) mit direkter Verknüpfung zu
  `EuLawLean.DSGVO.zeitlichAnwendbar`.
* **Art. 5 Abs. 1–2:** Kommunikationsvertraulichkeit (Verbot des Mithörens, Abhörens, Speicherns,
  Abfangens oder Überwachens ohne Einwilligung der betroffenen Nutzer; Ausnahmen: gesetzliche
  Ermächtigung nach Art. 15 Abs. 1, übertragungstechnische Speicherung nach Abs. 1 Satz 3,
  rechtmäßige geschäftliche Aufzeichnung zum Transaktionsnachweis nach Abs. 2).
* **Art. 5 Abs. 3 (Cookie- und Endgeräteregel) & EuGH *Planet49* (C-673/17):** Einwilligungsvorbehalt
  nach klaren und umfassenden Informationen, zwingende Unwirksamkeit vorangekreuzter Kästchen,
  Personenbezugs- und Art.-3-Unabhängigkeit (Cross-Act-Sätze gegen `DSGVO.sachlichAnwendbar` und
  `allgemeinerAnwendungsbereichArt1Art3`) sowie genau zwei enge Ausnahmen (alleiniger Zweck
  Nachrichtenübertragung ODER unbedingt erforderlich für einen vom Teilnehmer/Nutzer ausdrücklich
  gewünschten Dienst der Informationsgesellschaft).
* **Art. 15 Abs. 1, 1a und 1b:** Mitgliedstaatliche Beschränkungsbefugnis (streng begrenzt auf
  Art. 5, Art. 6, Art. 8 Abs. 1–4 und Art. 9; Notwendigkeit, Angemessenheit und
  Verhältnismäßigkeit in einer demokratischen Gesellschaft), Gegenstandslosigkeit des Art. 15
  Abs. 1a nach *Digital Rights Ireland* (C-293/12), differenzierte Vorratsspeicherung für
  Verkehrs- und Standortdaten vs. Quellen-IP-Adressen (*La Quadrature du Net* C-511/18 Rn. 155 f.,
  *La Quadrature du Net II* C-470/21) sowie zivil- und urheberrechtliche Durchsetzung von Rechten
  Dritter über Art. 15 Abs. 1 i. V. m. Art. 13 Abs. 1 Buchst. g RL 95/46/EG (*Promusicae* C-275/06,
  *Mircom* C-597/19).
* **Cross-Act-Brücke zu `EuLawLean.DSGVO` (Art. 95 DSGVO *lex specialis* & Art. 94 Abs. 2):**
  Spezialitätsvorrang besonderer ePrivacy-Pflichten mit demselben Ziel und fortgeltende parallele
  DSGVO-Anwendung außerhalb dieser besonderen Pflichten, mit stichtagsgebundener Ableitung des
  EECC-OTT-Regimes aus `datum`.
* **Art. 17–20:** Inkrafttreten (`20020731`), Umsetzungsfrist („vor dem 31. Oktober 2003“),
  Aufhebung der RL 97/66/EG (`20031031`) und Kommissions-Überprüfungsfrist (`20061031`) mit
  beidseitigen Stichtagsgrenzen.

Zeitliche Regime-Abgrenzung (stichtagsgebunden, keine freie Lesartwahl):
* `OTTRegime` wird stets deterministisch über `ottRegimeAmDatum` aus dem Kalenderdatum abgeleitet:
  `.vorEECC_RL2002_21` bis 20. 12. 2020 vs. `.nachEECC_RL2018_1972` ab 21. 12. 2020 (Art. 2 Nr. 4
  i. V. m. Art. 125 RL (EU) 2018/1972).

Nicht modelliert:
* Einzelne nationale Umsetzungsgesetze (z. B. TDDDG in Deutschland, TKG 2021 in Österreich) und
  technische Normungsmaßnahmen nach Art. 14 sowie Ausschussverfahren nach Art. 14a.
* Konkrete Abwägung unbestimmter Rechtsbegriffe („unbedingt erforderlich“, „notwendig, angemessen
  und verhältnismäßig in einer demokratischen Gesellschaft“, „rechtmäßige Geschäftspraxis“):
  diese werden über `Option Bool` ehrlich als `.offen` geführt.
* Sicherheit/Datenschutzverletzungen, Verkehrs-, Standort- und Verzeichnisdaten (Art. 4, 6–12)
  folgen in `EuLawLean.ePrivacy.DatenUndSicherheit`; Direktwerbung und Durchsetzung (Art. 13, 15a,
  16–18) in `EuLawLean.ePrivacy.DirektwerbungUndDurchsetzung`.
-/

namespace EuLawLean.ePrivacy

open EuLawLean

/-- Richtlinie 2002/58/EG (ePrivacy-Richtlinie) in der konsolidierten Fassung vom 19. 12. 2009. -/
def ePrivacyRL : Rechtsakt where
  celex := "02002L0058-20091219"
  kurz := "ePrivacy-RL"
  titel := "Richtlinie 2002/58/EG über die Verarbeitung personenbezogener Daten und den Schutz der \
    Privatsphäre in der elektronischen Kommunikation (Datenschutzrichtlinie für elektronische \
    Kommunikation)"
  fassung := "Konsolidierte Fassung vom 19. 12. 2009 (002.007) inkl. RL 2006/24/EG, RL 2009/136/EG \
    und deutscher Berichtigungen ABl. L 241/9 (2013) sowie L 162/56 (2017); ursprüngliche \
    Erwägungsgründe aus Erstfassung 32002L0058, Änderungs-ErwG 66 aus 32009L0136"

/-! ## Wörtliche Zitate (`02002L0058-20091219`, `32002L0058`, `32009L0136`, `02016R0679-20160504`) -/

def art1_1 : Zitat := zitat "02002L0058-20091219" "Art. 1 Abs. 1"
  "Diese Richtlinie sieht die Harmonisierung der Vorschriften der Mitgliedstaaten vor, die \
  erforderlich sind, um einen gleichwertigen Schutz der Grundrechte und Grundfreiheiten, \
  insbesondere des Rechts auf Privatsphäre und Vertraulichkeit, in Bezug auf die Verarbeitung \
  personenbezogener Daten im Bereich der elektronischen Kommunikation sowie den freien Verkehr \
  dieser Daten und von elektronischen Kommunikationsgeräten und -diensten in der Gemeinschaft zu \
  gewährleisten."

def art1_2 : Zitat := zitat "02002L0058-20091219" "Art. 1 Abs. 2"
  "Die Bestimmungen dieser Richtlinie stellen eine Detaillierung und Ergänzung der Richtlinie \
  95/46/EG im Hinblick auf die in Absatz 1 genannten Zwecke dar. Darüber hinaus regeln sie den \
  Schutz der berechtigten Interessen von Teilnehmern, bei denen es sich um juristische Personen \
  handelt."

def art1_3 : Zitat := zitat "02002L0058-20091219" "Art. 1 Abs. 3"
  "Diese Richtlinie gilt nicht für Tätigkeiten, die nicht in den Anwendungsbereich des Vertrags \
  zur Gründung der Europäischen Gemeinschaft fallen, beispielsweise Tätigkeiten gemäß den Titeln V \
  und VI des Vertrags über die Europäische Union, und auf keinen Fall für Tätigkeiten betreffend \
  die öffentliche Sicherheit, die Landesverteidigung, die Sicherheit des Staates (einschließlich \
  seines wirtschaftlichen Wohls, wenn die Tätigkeit die Sicherheit des Staates berührt) und die \
  Tätigkeiten des Staates im strafrechtlichen Bereich."

def art2_einl : Zitat := zitat "02002L0058-20091219" "Art. 2"
  "Sofern nicht anders angegeben, gelten die Begriffsbestimmungen der Richtlinie 95/46/EG und der \
  Richtlinie 2002/21/EG des Europäischen Parlaments und des Rates vom 7. März 2002 über einen \
  gemeinsamen Rechtsrahmen für elektronische Kommunikationsnetze und -dienste („Rahmenrichtlinie“)"

def art2_a : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. a"
  "„Nutzer“ eine natürliche Person, die einen öffentlich zugänglichen elektronischen \
  Kommunikationsdienst für private oder geschäftliche Zwecke nutzt, ohne diesen Dienst \
  notwendigerweise abonniert zu haben;"

def art2_b : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. b"
  "„Verkehrsdaten“ Daten, die zum Zwecke der Weiterleitung einer Nachricht an ein elektronisches \
  Kommunikationsnetz oder zum Zwecke der Fakturierung dieses Vorgangs verarbeitet werden;"

def art2_c : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. c"
  "„Standortdaten“ Daten, die in einem elektronischen Kommunikationsnetz oder von einem \
  elektronischen Kommunikationsdienst verarbeitet werden und die den geografischen Standort des \
  Endgeräts eines Nutzers eines öffentlich zugänglichen elektronischen Kommunikationsdienstes \
  angeben;"

def art2_d : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. d"
  "„Nachricht“ jede Information, die zwischen einer endlichen Zahl von Beteiligten über einen \
  öffentlich zugänglichen elektronischen Kommunikationsdienst ausgetauscht oder weitergeleitet \
  wird. Dies schließt nicht Informationen ein, die als Teil eines Rundfunkdienstes über ein \
  elektronisches Kommunikationsnetz an die Öffentlichkeit weitergeleitet werden, soweit die \
  Informationen nicht mit dem identifizierbaren Teilnehmer oder Nutzer, der sie erhält, in \
  Verbindung gebracht werden können;"

def art2_f : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. f"
  "„Einwilligung“ eines Nutzers oder Teilnehmers die Einwilligung der betroffenen Person im Sinne \
  von Richtlinie 95/46/EG;"

def art2_g : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. g"
  "„Dienst mit Zusatznutzen“ jeden Dienst, der die Bearbeitung von Verkehrsdaten oder anderen \
  Standortdaten als Verkehrsdaten in einem Maße erfordert, das über das für die Übermittlung einer \
  Nachricht oder die Fakturierung dieses Vorgangs erforderliche Maß hinausgeht;"

def art2_h : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. h"
  "„elektronische Post“ jede über ein öffentliches Kommunikationsnetz verschickte Text-, Sprach-, \
  Ton- oder Bildnachricht, die im Netz oder im Endgerät des Empfängers gespeichert werden kann, \
  bis sie von diesem abgerufen wird;"

def art2_i : Zitat := zitat "02002L0058-20091219" "Art. 2 Buchst. i"
  "„Verletzung des Schutzes personenbezogener Daten“ eine Verletzung der Sicherheit, die auf \
  unbeabsichtigte oder unrechtmäßige Weise zur Vernichtung, zum Verlust, zur Veränderung und zur \
  unbefugten Weitergabe von bzw. zum unbefugten Zugang zu personenbezogenen Daten führt, die \
  übertragen, gespeichert oder auf andere Weise im Zusammenhang mit der Bereitstellung öffentlich \
  zugänglicher elektronischer Kommunikationsdienste in der Gemeinschaft verarbeitet werden."

def art3 : Zitat := zitat "02002L0058-20091219" "Art. 3"
  "Diese Richtlinie gilt für die Verarbeitung personenbezogener Daten in Verbindung mit der \
  Bereitstellung öffentlich zugänglicher elektronischer Kommunikationsdienste in öffentlichen \
  Kommunikationsnetzen in der Gemeinschaft, einschließlich öffentlicher Kommunikationsnetze, die \
  Datenerfassungs- und Identifizierungsgeräte unterstützen."

def art5_1 : Zitat := zitat "02002L0058-20091219" "Art. 5 Abs. 1"
  "Die Mitgliedstaaten stellen die Vertraulichkeit der mit öffentlichen Kommunikationsnetzen und \
  öffentlich zugänglichen Kommunikationsdiensten übertragenen Nachrichten und der damit \
  verbundenen Verkehrsdaten durch innerstaatliche Vorschriften sicher. Insbesondere untersagen sie \
  das Mithören, Abhören und Speichern sowie andere Arten des Abfangens oder Überwachens von \
  Nachrichten und der damit verbundenen Verkehrsdaten durch andere Personen als die Nutzer, wenn \
  keine Einwilligung der betroffenen Nutzer vorliegt, es sei denn, dass diese Personen gemäß \
  Artikel 15 Absatz 1 gesetzlich dazu ermächtigt sind. Diese Bestimmung steht — unbeschadet des \
  Grundsatzes der Vertraulichkeit — der für die Weiterleitung einer Nachricht erforderlichen \
  technischen Speicherung nicht entgegen."

def art5_2 : Zitat := zitat "02002L0058-20091219" "Art. 5 Abs. 2"
  "Absatz 1 betrifft nicht das rechtlich zulässige Aufzeichnen von Nachrichten und der damit \
  verbundenen Verkehrsdaten, wenn dies im Rahmen einer rechtmäßigen Geschäftspraxis zum Nachweis \
  einer kommerziellen Transaktion oder einer sonstigen geschäftlichen Nachricht geschieht."

def art5_3 : Zitat := zitat "02002L0058-20091219" "Art. 5 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass die Speicherung von Informationen oder der Zugriff auf \
  Informationen, die bereits im Endgerät eines Teilnehmers oder Nutzers gespeichert sind, nur \
  gestattet ist, wenn der betreffende Teilnehmer oder Nutzer auf der Grundlage von klaren und \
  umfassenden Informationen, die er gemäß der Richtlinie 95/46/EG u. a. über die Zwecke der \
  Verarbeitung erhält, seine Einwilligung gegeben hat. Dies steht einer technischen Speicherung oder \
  dem Zugang nicht entgegen, wenn der alleinige Zweck die Durchführung der Übertragung einer \
  Nachricht über ein elektronisches Kommunikationsnetz ist oder wenn dies unbedingt erforderlich \
  ist, damit der Anbieter eines Dienstes der Informationsgesellschaft, der vom Teilnehmer oder \
  Nutzer ausdrücklich gewünscht wurde, diesen Dienst zur Verfügung stellen kann."

def art15_1 : Zitat := zitat "02002L0058-20091219" "Art. 15 Abs. 1"
  "Die Mitgliedstaaten können Rechtsvorschriften erlassen, die die Rechte und Pflichten gemäß \
  Artikel 5, Artikel 6, Artikel 8 Absätze 1, 2, 3 und 4 sowie Artikel 9 dieser Richtlinie \
  beschränken, sofern eine solche Beschränkung gemäß Artikel 13 Absatz 1 der Richtlinie 95/46/EG \
  für die nationale Sicherheit, (d. h. die Sicherheit des Staates), die Landesverteidigung, die \
  öffentliche Sicherheit sowie die Verhütung, Ermittlung, Feststellung und Verfolgung von Straftaten \
  oder des unzulässigen Gebrauchs von elektronischen Kommunikationssystemen in einer demokratischen \
  Gesellschaft notwendig, angemessen und verhältnismäßig ist. Zu diesem Zweck können die \
  Mitgliedstaaten unter anderem durch Rechtsvorschriften vorsehen, dass Daten aus den in diesem \
  Absatz aufgeführten Gründen während einer begrenzten Zeit aufbewahrt werden. Alle in diesem \
  Absatz genannten Maßnahmen müssen den allgemeinen Grundsätzen des Gemeinschaftsrechts \
  einschließlich den in Artikel 6 Absätze 1 und 2 des Vertrags über die Europäische Union \
  niedergelegten Grundsätzen entsprechen."

def art15_1a : Zitat := zitat "02002L0058-20091219" "Art. 15 Abs. 1a"
  "Absatz 1 gilt nicht für Daten, für die in der Richtlinie 2006/24/EG des Europäischen Parlaments \
  und des Rates vom 15. März 2006 über die Vorratsspeicherung von Daten, die bei der Bereitstellung \
  öffentlich zugänglicher elektronischer Kommunikationsdienste oder öffentlicher \
  Kommunikationsnetze erzeugt oder verarbeitet werden"

def art15_1b : Zitat := zitat "02002L0058-20091219" "Art. 15 Abs. 1b"
  "Die Anbieter richten nach den gemäß Absatz 1 eingeführten nationalen Vorschriften interne \
  Verfahren zur Beantwortung von Anfragen über den Zugang zu den personenbezogenen Daten der Nutzer \
  ein. Sie stellen den zuständigen nationalen Behörden auf Anfrage Informationen über diese \
  Verfahren, die Zahl der eingegangenen Anfragen, die vorgebrachten rechtlichen Begründungen und \
  ihrer Antworten zur Verfügung."

def art15_2_3 : Zitat := zitat "02002L0058-20091219" "Art. 15 Abs. 2–3"
  "Die Bestimmungen des Kapitels III der Richtlinie 95/46/EG über Rechtsbehelfe, Haftung und \
  Sanktionen gelten im Hinblick auf innerstaatliche Vorschriften, die nach der vorliegenden \
  Richtlinie erlassen werden, und im Hinblick auf die aus dieser Richtlinie resultierenden \
  individuellen Rechte. (3) Die gemäß Artikel 29 der Richtlinie 95/46/EG eingesetzte \
  Datenschutzgruppe nimmt auch die in Artikel 30 jener Richtlinie festgelegten Aufgaben im Hinblick \
  auf die von der vorliegenden Richtlinie abgedeckten Aspekte, nämlich den Schutz der Grundrechte \
  und der Grundfreiheiten und der berechtigten Interessen im Bereich der elektronischen \
  Kommunikation wahr."

def art17_1 : Zitat := zitat "02002L0058-20091219" "Art. 17 Abs. 1"
  "Die Mitgliedstaaten setzen vor dem 31. Oktober 2003 die Rechtsvorschriften in Kraft, die \
  erforderlich sind, um dieser Richtlinie nachzukommen. Sie setzen die Kommission unverzüglich davon \
  in Kenntnis."

def art18 : Zitat := zitat "02002L0058-20091219" "Art. 18"
  "Die Kommission unterbreitet dem Europäischen Parlament und dem Rat spätestens drei Jahre nach \
  dem in Artikel 17 Absatz 1 genannten Zeitpunkt einen Bericht über die Durchführung dieser \
  Richtlinie und ihre Auswirkungen auf die Wirtschaftsteilnehmer und Verbraucher, insbesondere in \
  Bezug auf die Bestimmungen über unerbetene Nachrichten, unter Berücksichtigung des internationalen \
  Umfelds."

def art19 : Zitat := zitat "02002L0058-20091219" "Art. 19"
  "Die Richtlinie 97/66/EG wird mit Wirkung ab dem in Artikel 17 Absatz 1 genannten Zeitpunkt \
  aufgehoben. Verweisungen auf die aufgehobene Richtlinie gelten als Verweisungen auf die \
  vorliegende Richtlinie."

def art20 : Zitat := zitat "02002L0058-20091219" "Art. 20"
  "Diese Richtlinie tritt am Tag ihrer Veröffentlichung im Amtsblatt der Europäischen \
  Gemeinschaften in Kraft."

def erwg10_nichtOeffentlich : Zitat := zitat "32002L0058" "ErwG 10"
  "Im Bereich der elektronischen Kommunikation gilt die Richtlinie 95/46/EG vor allem für alle \
  Fragen des Schutzes der Grundrechte und Grundfreiheiten, die von der vorliegenden Richtlinie \
  nicht spezifisch erfasst werden, einschließlich der Pflichten des für die Verarbeitung \
  Verantwortlichen und der Rechte des Einzelnen. Die Richtlinie 95/46/EG gilt für nicht öffentliche \
  Kommunikationsdienste."

def erwg12_juristischePersonen : Zitat := zitat "32002L0058" "ErwG 12"
  "Bei den Teilnehmern eines öffentlich zugänglichen elektronischen Kommunikationsdienstes kann es \
  sich um natürliche oder juristische Personen handeln. Diese Richtlinie zielt durch Ergänzung der \
  Richtlinie 95/46/EG darauf ab, die Grundrechte natürlicher Personen, insbesondere ihr Recht auf \
  Privatsphäre, sowie die berechtigten Interessen juristischer Personen zu schützen."

def erwg17_einwilligung : Zitat := zitat "32002L0058" "ErwG 17"
  "Die Einwilligung kann in jeder geeigneten Weise gegeben werden, wodurch der Wunsch des Nutzers \
  in einer spezifischen Angabe zum Ausdruck kommt, die sachkundig und in freier Entscheidung \
  erfolgt; hierzu zählt auch das Markieren eines Feldes auf einer Internet-Website."

def erwg24_endgeraete : Zitat := zitat "32002L0058" "ErwG 24"
  "Die Endgeräte von Nutzern elektronischer Kommunikationsnetze und in diesen Geräten gespeicherte \
  Informationen sind Teil der Privatsphäre der Nutzer, die dem Schutz aufgrund der Europäischen \
  Konvention zum Schutze der Menschenrechte und Grundfreiheiten unterliegt."

def erwg66_rl2009_136_browser : Zitat := zitat "32009L0136" "ErwG 66"
  "Wenn es technisch durchführbar und wirksam ist, kann die Einwilligung des Nutzers zur \
  Verarbeitung im Einklang mit den entsprechenden Bestimmungen der Richtlinie 95/46/EG über die \
  Handhabung der entsprechenden Einstellungen eines Browsers oder einer anderen Anwendung \
  ausgedrückt werden."

def dsgvo_art4_nr11 : Zitat := zitat "02016R0679-20160504" "Art. 4 Nr. 11"
  "„Einwilligung“ der betroffenen Person jede freiwillig für den bestimmten Fall, in informierter \
  Weise und unmissverständlich abgegebene Willensbekundung in Form einer Erklärung oder einer \
  sonstigen eindeutigen bestätigenden Handlung, mit der die betroffene Person zu verstehen gibt, \
  dass sie mit der Verarbeitung der sie betreffenden personenbezogenen Daten einverstanden ist;"

def dsgvo_art7_3 : Zitat := zitat "02016R0679-20160504" "Art. 7 Abs. 3"
  "Die betroffene Person hat das Recht, ihre Einwilligung jederzeit zu widerrufen. Durch den \
  Widerruf der Einwilligung wird die Rechtmäßigkeit der aufgrund der Einwilligung bis zum Widerruf \
  erfolgten Verarbeitung nicht berührt. Die betroffene Person wird vor Abgabe der Einwilligung \
  hiervon in Kenntnis gesetzt. Der Widerruf der Einwilligung muss so einfach wie die Erteilung der \
  Einwilligung sein."

def dsgvo_art94_1_2 : Zitat := zitat "02016R0679-20160504" "Art. 94 Abs. 1–2"
  "Die Richtlinie 95/46/EG wird mit Wirkung vom 25. Mai 2018 aufgehoben. (2) Verweise auf die \
  aufgehobene Richtlinie gelten als Verweise auf die vorliegende Verordnung. Verweise auf die \
  durch Artikel 29 der Richtlinie 95/46/EG eingesetzte Gruppe für den Schutz von Personen bei der \
  Verarbeitung personenbezogener Daten gelten als Verweise auf den kraft dieser Verordnung \
  errichteten Europäischen Datenschutzausschuss."

def dsgvo_art95 : Zitat := zitat "02016R0679-20160504" "Art. 95"
  "Diese Verordnung erlegt natürlichen oder juristischen Personen in Bezug auf die Verarbeitung in \
  Verbindung mit der Bereitstellung öffentlich zugänglicher elektronischer Kommunikationsdienste in \
  öffentlichen Kommunikationsnetzen in der Union keine zusätzlichen Pflichten auf, soweit sie \
  besonderen in der Richtlinie 2002/58/EG festgelegten Pflichten unterliegen, die dasselbe Ziel \
  verfolgen."

/-! ## Hilfsoperationen für ehrliche dreiwertige Logik -/

/-- Dreiwertige Konjunktion (`Ergebnis`): `.nein` dominiert, nur zwei `.ja` ergeben `.ja`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (`Ergebnis`): `.ja` dominiert, nur zwei `.nein` ergeben `.nein`. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation (`Ergebnis`). -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Wandelt `Option Bool` ehrlich in `Ergebnis` um (`none` → `.offen`). -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Dreiwertige Negation von `Option Bool` nach `Ergebnis`. -/
def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem optionBoolZuErgebnis_eq_ja (o : Option Bool) :
    optionBoolZuErgebnis o = .ja ↔ o = some true := by
  cases o with
  | none => decide
  | some b => cases b <;> decide

/-! ## Zeitliche Stichtage (Art. 17–20 RL 2002/58/EG, Art. 94 DSGVO, EECC) -/

/-- Kalenderdatum im ISO-Format `YYYYMMDD`. -/
abbrev DatumZahl := Nat

/-- Art. 20: Inkrafttreten am Tag der Veröffentlichung im Amtsblatt (ABl. L 201 vom 31. 7. 2002). -/
def stichtagInkrafttreten : DatumZahl := 20020731

/-- Art. 17 Abs. 1 & Art. 19: Mitgliedstaaten setzen die Vorschriften **vor dem** 31. Oktober 2003
    in Kraft (`datum < 20031031`); am 31. Oktober 2003 wird RL 97/66/EG aufgehoben. -/
def stichtagUmsetzungUndAufhebung97_66 : DatumZahl := 20031031

/-- Art. 18: Kommissionsbericht spätestens drei Jahre nach dem Zeitpunkt des Art. 17 Abs. 1
    (31. Oktober 2006). -/
def stichtagUeberpruefungsberichtArt18 : DatumZahl := 20061031

/-- Art. 124–125 RL (EU) 2018/1972 (EECC, externe Norm): Aufhebung der Rahmen-RL 2002/21/EG und
    Einbeziehung nummernunabhängiger interpersoneller Kommunikationsdienste (OTT) ab 21. 12. 2020. -/
def stichtagEECCUmleitung : DatumZahl := 20201221

/-- Art. 20: Ist die ePrivacy-RL am angegebenen Datum in Kraft getreten? -/
def istInKraftArt20 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagInkrafttreten

/-- Art. 17 Abs. 1: Erfolgte das Inkraftsetzen nationaler Umsetzungsvorschriften fristgerecht
    **vor dem** 31. Oktober 2003 (streng `< 20031031`)? -/
def umsetzungFristgerechtArt17Abs1 (datum : DatumZahl) : Bool :=
  datum < stichtagUmsetzungUndAufhebung97_66

/-- Art. 19: Ist die Vorgänger-RL 97/66/EG am angegebenen Datum bereits aufgehoben? -/
def vorgaengerRL97_66AufgehobenArt19 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagUmsetzungUndAufhebung97_66

/-- Art. 18: Erfolgte der Kommissionsbericht fristgerecht spätestens bis zum 31. Oktober 2006? -/
def ueberpruefungsberichtFristgerechtArt18 (datum : DatumZahl) : Bool :=
  datum ≤ stichtagUeberpruefungsberichtArt18

/-! ## Art. 1–3: Sachlicher Anwendungsbereich, Ausschlüsse und OTT-Regime -/

/-- Art. 1 Abs. 2 & ErwG 12: Rechtsform des Teilnehmers. -/
inductive TeilnehmerArt where
  | natuerlichePerson
  | juristischePerson
deriving DecidableEq, Repr

/-- Art. 2 Einl. i. V. m. RL 2002/21/EG vs. RL (EU) 2018/1972 (EECC Art. 2 Nr. 4, Art. 125):
    Einordnung eines Kommunikationsdienstes. -/
inductive KommunikationsdienstArt where
  /-- Klassischer öffentlich zugänglicher elektronischer Kommunikationsdienst (Signalübertragung,
      z. B. Internetzugang, Telefonie, SMS sowie VoIP-zu-PSTN-Dienste wie **SkypeOut**, die der
      EuGH in Rs. C-142/18 *Skype Communications* bereits unter RL 2002/21/EG ausdrücklich als
      elektronische Kommunikationsdienste **bejaht** hat). -/
  | klassischElektronischerKommunikationsdienst
  /-- Nummernunabhängiger interpersoneller Kommunikationsdienst (OTT ohne PSTN-Signalübertragung,
      z. B. Webmail wie **Gmail** oder reine OTT-Messenger): vor dem EECC (`20201221`) nicht
      erfasst (EuGH *Google/Bundesrepublik Deutschland [Gmail]*, Rs. C-193/18), seit dem EECC ab
      `20201221` über Art. 2 Nr. 4 i. V. m. Art. 125 RL (EU) 2018/1972 erfasst. -/
  | nummernunabhaengigerOTT
  /-- Nicht öffentlicher Kommunikationsdienst (z. B. rein unternehmensinternes Intranet, ErwG 10). -/
  | nichtOeffentlicherDienst
  /-- Reiner Dienst der Informationsgesellschaft ohne Kommunikationsdienst-Funktion
      (fällt nicht unter Art. 3, wohl aber ggf. unter Art. 5 Abs. 3 bei Endgerätezugriff!). -/
  | reinerDienstInformationsgesellschaft
deriving DecidableEq, Repr

/-- Zeitliches Regime für die Einbeziehung nummernunabhängiger OTT-Dienste über den Verweis in
    Art. 2 Einl. auf die Rahmenrichtlinie 2002/21/EG (aufgehoben und ersetzt durch EECC
    RL (EU) 2018/1972 zum 21. 12. 2020). Wird stets deterministisch aus `datum` über
    `ottRegimeAmDatum` abgeleitet. -/
inductive OTTRegime where
  /-- Rechtslage unter Rahmen-RL 2002/21/EG (vor 21. 12. 2020; EuGH *Gmail* C-193/18). -/
  | vorEECC_RL2002_21
  /-- Rechtslage unter EECC RL (EU) 2018/1972 Art. 2 Nr. 4 i. V. m. Art. 125 (ab 21. 12. 2020). -/
  | nachEECC_RL2018_1972
deriving DecidableEq, Repr

/-- Bestimmt das einschlägige OTT-Regime deterministisch anhand des Kalenderdatums
    (Stichtag 21. 12. 2020, Art. 124–125 RL (EU) 2018/1972). -/
def ottRegimeAmDatum (datum : DatumZahl) : OTTRegime :=
  if datum ≥ stichtagEECCUmleitung then .nachEECC_RL2018_1972 else .vorEECC_RL2002_21

/-- Art. 1 Abs. 3 im Lichte von EuGH *Tele2 Sverige* (C-203/15), *Privacy International*
    (C-623/17) und *La Quadrature du Net* (C-511/18):
    * **Unmittelbare staatliche Tätigkeiten** (Nachrichtendienste, Polizei, Strafverfolgung) *ohne*
      Auferlegung von Verarbeitungs-, Speicherungs- oder Übermittlungspflichten an Anbieter
      elektronischer Kommunikationsdienste fallen nach Art. 1 Abs. 3 aus dem Anwendungsbereich
      heraus (`erlegtAnbieternVerarbeitungspflichtAuf = false` → `.nein`).
    * **Nationale Rechtsvorschriften, die Anbietern elektronischer Kommunikationsdienste
      Verarbeitungs-, Speicherungs- oder Übermittlungspflichten auferlegen** (selbst zu Zwecken der
      Staatssicherheit, öffentlichen Sicherheit, Landesverteidigung oder Strafverfolgung), fallen
      hingegen **in** den Anwendungsbereich der ePrivacy-RL (`erlegtAnbieternVerarbeitungspflichtAuf
      = true` → kein Ausschluss nach Art. 1 Abs. 3, sondern volle Prüfung nach Art. 15 Abs. 1!). -/
structure AusschlussArt1Abs3 where
  /-- Tätigkeit außerhalb des Anwendungsbereichs des Unionsrechts (z. B. Titel V/VI EUV).
      Wichtiger Hinweis nach EuGH *Privacy International* (Rs. C-623/17): Ein Staatssicherheitszweck
      allein rechtfertigt noch keine Einordnung `ausserhalbUnionsrecht = true`, insbesondere nicht,
      wenn Anbietern elektronischer Kommunikationsdienste gesetzliche Verarbeitungs- oder
      Übermittlungspflichten auferlegt werden. -/
  ausserhalbUnionsrecht : Bool
  /-- Öffentliche Sicherheit. -/
  oeffentlicheSicherheit : Bool
  /-- Landesverteidigung. -/
  landesverteidigung : Bool
  /-- Sicherheit des Staates (einschl. wirtschaftlichen Wohls mit Staatssicherheitsbezug). -/
  staatssicherheit : Bool
  /-- Tätigkeiten des Staates im strafrechtlichen Bereich. -/
  staatlicheStrafverfolgung : Bool
  /-- Erlegt eine nationale Rechtsvorschrift Anbietern elektronischer Kommunikationsdienste
      Verarbeitungs-, Speicherungs- oder Übermittlungspflichten auf (*Tele2 Sverige* C-203/15,
      *Privacy International* C-623/17, *La Quadrature du Net* C-511/18)? -/
  erlegtAnbieternVerarbeitungspflichtAuf : Bool
deriving DecidableEq, Repr

/-- Art. 1 Abs. 3 i. V. m. EuGH *Privacy International* (C-623/17): Greift ein Bereichsausschluss?
    Bei `erlegtAnbieternVerarbeitungspflichtAuf = true` (und Unionsrechtsbezug) greift Art. 1
    Abs. 3 **nicht** — die Maßnahme unterliegt vielmehr der Richtlinie und Art. 15 Abs. 1!
    Nach *Privacy International* (Rs. C-623/17) rechtfertigt ein bloßer Staatssicherheitszweck
    allein noch keine Einordnung als `ausserhalbUnionsrecht = true`. -/
def istAusgeschlossenArt1Abs3 (a : AusschlussArt1Abs3) : Bool :=
  if a.ausserhalbUnionsrecht then true
  else if a.erlegtAnbieternVerarbeitungspflichtAuf then false
  else
    a.oeffentlicheSicherheit || a.landesverteidigung ||
    a.staatssicherheit || a.staatlicheStrafverfolgung

/-- Art. 1 und Art. 3: Sachverhalt zum allgemeinen Anwendungsbereich der ePrivacy-RL.
    Das einschlägige OTT-Regime wird nicht frei gewählt, sondern über `datum` mittels
    `ottRegimeAmDatum` erzwungen (kein unmöglicher Vor-EECC- oder Post-EECC-Widerspruch möglich).
    (Hinweis: Für den Endgeräteschutz nach Art. 5 Abs. 3 gilt nach EuGH *Planet49* C-673/17 ein
    eigenständiger, vom Personenbezug und von Art. 3 unabhängiger Schutzbereich; siehe
    `endgeraeteZugriffZulaessigArt5Abs3`.) -/
structure AnwendungsbereichLageArt1Art3 where
  dienstArt : KommunikationsdienstArt
  /-- Öffentliches Kommunikationsnetz in der Union (einschl. Netzen mit Datenerfassungs- und
      Identifizierungsgeräten, Art. 3). -/
  oeffentlichesNetzInUnion : Bool
  /-- Verarbeitung personenbezogener Daten ODER Schutz berechtigter Interessen eines Teilnehmers,
      der juristische Person ist (Art. 1 Abs. 1–2, Art. 3). -/
  personenbezogeneDatenOderJuristischePersonTeilnehmer : Option Bool
  /-- Ausschlussgründe nach Art. 1 Abs. 3 (inkl. Abgrenzung nach *Privacy International* C-623/17). -/
  ausschlussArt1Abs3 : AusschlussArt1Abs3
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1–3 und Art. 3: Fällt der Dienst am Kalenderdatum `datum` in den allgemeinen
    Anwendungsbereich der ePrivacy-RL? Das EECC-OTT-Regime wird verbindlich aus `datum` abgeleitet.
    Beachte zu `a.ausschlussArt1Abs3.ausserhalbUnionsrecht`: Nach EuGH *Privacy International*
    (Rs. C-623/17) rechtfertigt ein Staatssicherheitszweck allein noch keine Einordnung als
    `ausserhalbUnionsrecht = true`. -/
def allgemeinerAnwendungsbereichArt1Art3 (datum : DatumZahl)
    (a : AnwendungsbereichLageArt1Art3) : Ergebnis :=
  if istAusgeschlossenArt1Abs3 a.ausschlussArt1Abs3 then .nein
  else if !a.oeffentlichesNetzInUnion then .nein
  else
    let dienstErfasst : Bool :=
      match a.dienstArt with
      | .klassischElektronischerKommunikationsdienst => true
      | .nummernunabhaengigerOTT =>
        match ottRegimeAmDatum datum with
        | .vorEECC_RL2002_21 => false
        | .nachEECC_RL2018_1972 => true
      | .nichtOeffentlicherDienst => false
      | .reinerDienstInformationsgesellschaft => false
    if !dienstErfasst then .nein
    else optionBoolZuErgebnis a.personenbezogeneDatenOderJuristischePersonTeilnehmer

/-! ## Art. 2: Kernbegriffe und Einwilligungs-Umleitung auf die DSGVO (Art. 94 Abs. 2 DSGVO) -/

/-- Art. 2 Buchst. d: Prüft, ob eine Information eine „Nachricht“ im Sinne der ePrivacy-RL ist.
    Rundfunkinhalte an die Öffentlichkeit sind ausgeschlossen, **es sei denn**, sie können mit dem
    identifizierbaren Teilnehmer oder Nutzer in Verbindung gebracht werden (z. B. Videoabruf, ErwG 16). -/
structure NachrichtLageArt2d where
  ueberOeffentlichZugaenglichenEKD : Bool
  endlicheZahlBeteiligter : Bool
  teilEinesRundfunkdienstesAnOeffentlichkeit : Bool
  mitIdentifizierbaremEmpfaengerVerbindbar : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. d: Ist die übermittelte Information eine „Nachricht“? -/
def istNachrichtArt2d (n : NachrichtLageArt2d) : Ergebnis :=
  if !n.ueberOeffentlichZugaenglichenEKD then .nein
  else if n.teilEinesRundfunkdienstesAnOeffentlichkeit then
    optionBoolZuErgebnis n.mitIdentifizierbaremEmpfaengerVerbindbar
  else if n.endlicheZahlBeteiligter then .ja
  else .nein

/-- Art. 2 Buchst. f i. V. m. Art. 94 Abs. 2 DSGVO: Maßgeblicher gesetzlicher Einwilligungsmaßstab
    in Abhängigkeit vom Stichtag des 25. Mai 2018. -/
inductive EinwilligungsRechtsregime where
  /-- Bis 24. Mai 2018: RL 95/46/EG (Art. 2 Buchst. h RL 95/46/EG). -/
  | rl95_46_EG
  /-- Ab 25. Mai 2018: DSGVO Art. 4 Nr. 11 und Art. 7 über die Umleitungsnorm Art. 94 Abs. 2 DSGVO. -/
  | dsgvoArt4Nr11Art7
deriving DecidableEq, Repr

/-- Bestimmt den für Art. 2 Buchst. f ePrivacy-RL maßgeblichen Einwilligungsmaßstab über
    `EuLawLean.DSGVO.zeitlichAnwendbar` (Art. 99 Abs. 2 i. V. m. Art. 94 Abs. 1–2 DSGVO). -/
def einwilligungsRegimeArt2f (datum : DatumZahl) : EinwilligungsRechtsregime :=
  if EuLawLean.DSGVO.zeitlichAnwendbar datum then .dsgvoArt4Nr11Art7 else .rl95_46_EG

/-- Art. 2 Buchst. f ePrivacy-RL i. V. m. Art. 94 Abs. 2, Art. 4 Nr. 11, Art. 7 DSGVO und EuGH
    *Planet49* (C-673/17): Sachverhalt zur Wirksamkeit einer Einwilligung.
    Beachte: Ein **vorangekreuztes Kästchen** oder bloßes Schweigen/Untätigkeit begründet niemals
    eine eindeutige bestätigende Handlung und führt zwingend zu `.nein`. -/
structure EinwilligungsLage where
  /-- Erfolgte eine aktive, eindeutige bestätigende Handlung (kein bloßes Schweigen/Weitersurfen)? -/
  aktiveBestaetigendeHandlung : Bool
  /-- War das Kästchen bereits vorangekreuzt (EuGH *Planet49* C-673/17 Rn. 52–65: stets unwirksam)? -/
  vorangekreuztesKaestchen : Bool
  /-- Freiwillig für den bestimmten Fall (Art. 4 Nr. 11, Art. 7 Abs. 4 DSGVO; bei Kopplung ggf. `none`)? -/
  freiwilligFuerBestimmtenFall : Option Bool
  /-- Klare und umfassende Vorabinformation (u. a. Zwecke, Speicherdauer, Drittzugriff,
      Widerrufsrecht nach Art. 7 Abs. 3 DSGVO)? -/
  klarUndUmfassendInformiert : Option Bool
  /-- Wurde die Einwilligung bereits widerrufen (Art. 7 Abs. 3 DSGVO)? -/
  widerrufen : Bool
deriving DecidableEq, Repr

/-- Prüft die Wirksamkeit der Einwilligung nach Art. 2 Buchst. f ePrivacy-RL i. V. m. Art. 4 Nr. 11
    und Art. 7 DSGVO sowie EuGH *Planet49* (C-673/17). -/
def einwilligungWirksam (e : EinwilligungsLage) : Ergebnis :=
  if e.vorangekreuztesKaestchen || !e.aktiveBestaetigendeHandlung || e.widerrufen then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis e.freiwilligFuerBestimmtenFall)
      (optionBoolZuErgebnis e.klarUndUmfassendInformiert)

/-! ## Art. 5 Abs. 1–2: Vertraulichkeit der Kommunikation -/

/-- Art. 5 Abs. 1–2: Sachverhalt eines Zugriffs (Mithören, Abhören, Speichern, Abfangen oder
    Überwachen) auf über öffentliche Netze/Dienste übertragene Nachrichten oder zugehörige
    Verkehrsdaten. -/
structure VertraulichkeitLageArt5Abs1 where
  /-- Erfolgt der Zugriff durch eine andere Person als die an der Kommunikation beteiligten Nutzer? -/
  zugriffDurchAnderePersonAlsNutzer : Bool
  /-- Liegt eine wirksame Einwilligung der betroffenen Nutzer vor? -/
  einwilligungBetroffenerNutzer : Option EinwilligungsLage
  /-- Besteht eine wirksame gesetzliche Ermächtigung gemäß Art. 15 Abs. 1? -/
  gesetzlicheErmaechtigungArt15Abs1 : Option Bool
  /-- Handelt es sich ausschließlich um eine für die Weiterleitung der Nachricht erforderliche
      technische Speicherung (Art. 5 Abs. 1 Satz 3, ErwG 22)? -/
  nurTechnischeSpeicherungFuerWeiterleitung : Bool
  /-- Art. 5 Abs. 2: Rechtlich zulässiges Aufzeichnen im Rahmen einer rechtmäßigen Geschäftspraxis
      zum Nachweis einer kommerziellen Transaktion oder sonstigen geschäftlichen Nachricht? -/
  geschaeftlicheNachweisaufzeichnungArt5Abs2 : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1–2: Ist der Eingriff in Nachrichten oder zugehörige Verkehrsdaten zulässig? -/
def kommunikationsZugriffZulaessigArt5Abs1 (v : VertraulichkeitLageArt5Abs1) : Ergebnis :=
  if !v.zugriffDurchAnderePersonAlsNutzer then .ja
  else if v.nurTechnischeSpeicherungFuerWeiterleitung then .ja
  else
    let einw : Ergebnis :=
      match v.einwilligungBetroffenerNutzer with
      | none => .nein
      | some e => einwilligungWirksam e
    let art15 : Ergebnis := optionBoolZuErgebnis v.gesetzlicheErmaechtigungArt15Abs1
    let abs2 : Ergebnis := optionBoolZuErgebnis v.geschaeftlicheNachweisaufzeichnungArt5Abs2
    ergebnisOder einw (ergebnisOder art15 abs2)

/-! ## Art. 5 Abs. 3: Endgeräteschutz / Cookie-Regel (inkl. EuGH *Planet49* C-673/17) -/

/-- Art. 5 Abs. 3 & ErwG 66 RL 2009/136/EG: Form der Einwilligung beim Endgerätezugriff. -/
inductive EndgeraeteEinwilligungsWeg where
  /-- Keine Einwilligung eingeholt. -/
  | keine
  /-- Unmittelbare Einwilligung (z. B. Cookie-Banner / Dialog). -/
  | direkt (lage : EinwilligungsLage)
  /-- Browser- oder Anwendungseinstellung (ErwG 66 RL 2009/136/EG): nur wirksam, wenn technisch
      durchführbar, wirksam und den Anforderungen der Einwilligung entsprechend (keine passive
      Standardvoreinstellung!). -/
  | browserEinstellung (technischDurchfuehrbarUndWirksam : Option Bool) (lage : EinwilligungsLage)
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3: Sachverhalt einer Speicherung von Informationen oder eines Zugriffs auf bereits
    im Endgerät eines Teilnehmers oder Nutzers gespeicherte Informationen (Cookies, Local Storage,
    Device Fingerprinting, SDK-Auslesen usw.).
    Wichtig (EuGH *Planet49* C-673/17, Rn. 68–71): Das Feld `datenSindPersonenbezogen` ist bewusst
    vorhanden, um im Beweis zu zeigen, dass die Zulässigkeit nach Art. 5 Abs. 3 **vollständig
    unabhängig** vom Personenbezug ist! -/
structure EndgeraeteZugriffLageArt5Abs3 where
  /-- Erfolgt eine Speicherung auf dem Endgerät oder ein Zugriff auf dort gespeicherte Daten? -/
  speicherungOderZugriffAufEndgeraet : Bool
  /-- Handelt es sich um personenbezogene Daten i. S. d. Art. 4 Nr. 1 DSGVO?
      (Irrelevant für Art. 5 Abs. 3 nach EuGH *Planet49*, aber maßgeblich für parallele DSGVO!) -/
  datenSindPersonenbezogen : Option Bool
  /-- Ausnahme 1 (Art. 5 Abs. 3 Satz 2 Alt. 1): Alleiniger Zweck ist die Durchführung der
      Übertragung einer Nachricht über ein elektronisches Kommunikationsnetz. -/
  alleinigerZweckNachrichtenuebertragung : Option Bool
  /-- Ausnahme 2 (Art. 5 Abs. 3 Satz 2 Alt. 2): Unbedingt erforderlich, damit der Anbieter eines
      vom Teilnehmer oder Nutzer ausdrücklich gewünschten Dienstes der Informationsgesellschaft
      diesen Dienst zur Verfügung stellen kann (z. B. Warenkorb- oder Session-Cookie). -/
  unbedingtErforderlichFuerAusdruecklichGewuenschtenISS : Option Bool
  /-- Vorherige klare und umfassende Information (Art. 5 Abs. 3 Satz 1, einschl. Funktionsdauer
      und etwaiger Zugriffsmöglichkeit Dritter nach EuGH *Planet49* Rn. 74–81). -/
  klareUmfassendeInfoInklDauerUndDritte : Option Bool
  /-- Erteilte Einwilligung (direkt oder über Browser-Einstellung nach ErwG 66 RL 2009/136/EG). -/
  einwilligungsWeg : EndgeraeteEinwilligungsWeg
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3 Satz 2: Greift eine der beiden engen gesetzlichen Ausnahmen vom
    Einwilligungsvorbehalt? -/
def ausnahmeEndgeraeteZugriffArt5Abs3 (l : EndgeraeteZugriffLageArt5Abs3) : Ergebnis :=
  ergebnisOder
    (optionBoolZuErgebnis l.alleinigerZweckNachrichtenuebertragung)
    (optionBoolZuErgebnis l.unbedingtErforderlichFuerAusdruecklichGewuenschtenISS)

/-- Art. 5 Abs. 3 Satz 1: Liegt eine wirksame informierte Einwilligung für den Endgerätezugriff vor? -/
def einwilligungEndgeraeteZugriffArt5Abs3 (l : EndgeraeteZugriffLageArt5Abs3) : Ergebnis :=
  let wegStatus : Ergebnis :=
    match l.einwilligungsWeg with
    | .keine => .nein
    | .direkt e => einwilligungWirksam e
    | .browserEinstellung wirksam e =>
      ergebnisUnd (optionBoolZuErgebnis wirksam) (einwilligungWirksam e)
  ergebnisUnd (optionBoolZuErgebnis l.klareUmfassendeInfoInklDauerUndDritte) wegStatus

/-- Art. 5 Abs. 3: Ist die Speicherung von oder der Zugriff auf Informationen im Endgerät
    zulässig? -/
def endgeraeteZugriffZulaessigArt5Abs3 (l : EndgeraeteZugriffLageArt5Abs3) : Ergebnis :=
  if !l.speicherungOderZugriffAufEndgeraet then .ja
  else ergebnisOder (ausnahmeEndgeraeteZugriffArt5Abs3 l) (einwilligungEndgeraeteZugriffArt5Abs3 l)

/-! ## Art. 15: Mitgliedstaatliche Beschränkungen und Vorratsdatenspeicherung -/

/-- Einzelne Bestimmungen der ePrivacy-RL zur Prüfung der Beschränkbarkeit nach Art. 15 Abs. 1. -/
inductive EPrivacyBestimmungFuerArt15 where
  | art4SicherheitUndMeldung
  | art5VertraulichkeitUndEndgeraete
  | art6Verkehrsdaten
  | art7Einzelgebuehrennachweis
  | art8Abs1bis4Rufnummernanzeige
  | art9Standortdaten
  | art11Anrufweiterschaltung
  | art12Teilnehmerverzeichnisse
  | art13Direktwerbung
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1 Satz 1 nennt abschließend **Artikel 5, Artikel 6, Artikel 8 Absätze 1, 2, 3 und 4
    sowie Artikel 9** als beschränkbar. Art. 4, 7, 11, 12 und 13 unterfallen Art. 15 Abs. 1 nicht! -/
def beschraenkbarNachArt15Abs1 : EPrivacyBestimmungFuerArt15 → Bool
  | .art5VertraulichkeitUndEndgeraete => true
  | .art6Verkehrsdaten => true
  | .art8Abs1bis4Rufnummernanzeige => true
  | .art9Standortdaten => true
  | _ => false

/-- Legitime Zwecke nach Art. 15 Abs. 1 Satz 1 (einschließlich des Verweises auf Art. 13 Abs. 1
    RL 95/46/EG — heute Art. 23 DSGVO —, der nach EuGH *Promusicae* C-275/06 und *Mircom* C-597/19
    auch den Schutz der Rechte und Freiheiten anderer Personen, insbesondere die zivil- und
    urheberrechtliche Rechtsdurchsetzung Dritter, unter verhältnismäßigen gesetzlichen Regeln
    umfassen kann). -/
inductive BeschraenkungsZweckArt15 where
  | nationaleSicherheit
  | landesverteidigung
  | oeffentlicheSicherheit
  | straftatenVerhuetungErmittlungVerfolgung
  | unzulaessigerGebrauchKommunikationssystem
  /-- Sonstiger Zweck (insb. Durchsetzung zivil- oder urheberrechtlicher Ansprüche Dritter über
      den Verweis des Art. 15 Abs. 1 auf Art. 13 Abs. 1 Buchst. g RL 95/46/EG / Art. 23 Abs. 1
      Buchst. i DSGVO; EuGH *Promusicae* C-275/06, *Mircom* C-597/19). -/
  | sonstigerZweck
deriving DecidableEq, Repr

/-- Geltungsstatus des **Art. 15 Abs. 1a**:
    Die dort in Bezug genommene Vorratsdatenspeicherungs-RL 2006/24/EG wurde vom EuGH in verb. Rs.
    C-293/12 und C-594/12 (*Digital Rights Ireland*, Urteil vom 8. 4. 2014) **ex tunc für ungültig**
    erklärt. Art. 15 Abs. 1a nahm ursprünglich Daten aus Art. 15 Abs. 1 heraus, deren
    Vorratsspeicherung die RL 2006/24/EG zwingend anordnete (er verbot sie nicht); nach deren
    Nichtigerklärung ist Art. 15 Abs. 1a **gegenstandslos** und entfaltet keine Ausschlusswirkung
    mehr. Eine offene „Lesartwahl“ existiert nicht. -/
inductive StatusArt15Abs1a where
  | gegenstandslosNachDigitalRightsIreland
deriving DecidableEq, Repr

/-- Aktueller Rechtsstatus des Art. 15 Abs. 1a seit EuGH *Digital Rights Ireland* (8. 4. 2014). -/
def statusArt15Abs1a : StatusArt15Abs1a := .gegenstandslosNachDigitalRightsIreland

/-- Art. 15 Abs. 1a entfaltet nach Nichtigerklärung der RL 2006/24/EG keinerlei Ausschlusswirkung
    gegenüber Art. 15 Abs. 1 mehr (`false`). -/
def ausschlussWirkungArt15Abs1a : StatusArt15Abs1a → Bool
  | .gegenstandslosNachDigitalRightsIreland => false

/-- Art der in Art. 15 Abs. 1 Satz 2 geregelten Datenspeicherung im Lichte von EuGH
    *Tele2 Sverige* (C-203/15), *La Quadrature du Net* (C-511/18) und
    *La Quadrature du Net II* (C-470/21). -/
inductive VorratsspeicherungsArtArt15 where
  /-- Keine allgemeine und unterschiedslose Vorratsspeicherung (z. B. gezielte Speicherung,
      umgehende Sicherung / Quick-Freeze oder anlassbezogener Einzelzugriff). -/
  | keineAllgemeineVorratsspeicherung
  /-- Allgemeine und unterschiedslose Vorratsspeicherung von **Verkehrs- und Standortdaten**:
      nur bei ernster, realer und aktueller oder absehbarer Bedrohung der nationalen Sicherheit
      zulässig (*La Quadrature du Net* C-511/18, Rn. 134–139). -/
  | allgemeinVerkehrsUndStandortdaten
  /-- Allgemeine und unterschiedslose Vorratsspeicherung von **IP-Adressen**, die der Quelle einer
      Internetverbindung zugewiesen sind: nach *La Quadrature du Net* (C-511/18, Rn. 155–156) und
      *La Quadrature du Net II* (C-470/21) unter strikten zeitlichen, verfahrensrechtlichen und
      strukturellen Garantien (u. a. wirksame Trennung der Datensätze) für nationale Sicherheit,
      schwere Kriminalität, schwere Bedrohungen der öffentlichen Sicherheit und bestimmte online
      begangene Straftaten zulässig; für eine allgemeine Quell-IP-Speicherung allein zu rein
      zivilrechtlicher Drittrechtsdurchsetzung (`.sonstigerZweck`) bleibt die Zulässigkeit offen
      (`.offen`), da *Promusicae* (C-275/06) und *Mircom* (C-597/19) die Herausgabe bereits
      rechtmäßig gespeicherter Daten betreffen. -/
  | allgemeinIPAdressenQuelle
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1 Satz 1–2: Sachverhalt einer mitgliedstaatlichen Beschränkungsmaßnahme. -/
structure BeschraenkungsLageArt15 where
  betroffeneBestimmung : EPrivacyBestimmungFuerArt15
  durchRechtsvorschrift : Bool
  zweck : BeschraenkungsZweckArt15
  /-- Notwendig, angemessen und verhältnismäßig in einer demokratischen Gesellschaft. -/
  notwendigAngemessenVerhaeltnismaessig : Option Bool
  /-- Wahrung der allgemeinen Grundsätze des Unionsrechts (einschl. Grundrechtecharta). -/
  wahrungGrundrechteUndUnionsgrundsaetze : Option Bool
  /-- Differenzierung zwischen gezielter Einzel-Speicherung, allgemeiner Verkehrs- und Standortdaten-
      Vorratsspeicherung sowie allgemeiner Quellen-IP-Adress-Vorratsspeicherung. -/
  speicherungsArt : VorratsspeicherungsArtArt15
  /-- Ernste, reale und aktuelle oder absehbare Bedrohung der nationalen Sicherheit
      (EuGH *La Quadrature du Net* C-511/18, Rn. 134–139). -/
  ernsteBedrohungNationaleSicherheit : Option Bool
  /-- Bei allgemeiner Quellen-IP-Vorratsspeicherung: Bekämpfung schwerer Kriminalität / schwerer
      Bedrohungen der öffentlichen Sicherheit bzw. online begangener Schutzrechtsverstöße unter
      strikten zeitlichen, verfahrensrechtlichen und strukturellen Garantien (*La Quadrature du Net*
      C-511/18, Rn. 155–156; *La Quadrature du Net II* C-470/21). -/
  strengeZeitlicheUndVerfahrensgarantienIP : Option Bool
  /-- Bei `.sonstigerZweck`: Gesetzlicher verhältnismäßiger Ausgleich zum Schutz der Rechte und
      Freiheiten anderer Personen (Art. 15 Abs. 1 i. V. m. Art. 13 Abs. 1 Buchst. g RL 95/46/EG /
      Art. 23 Abs. 1 Buchst. i DSGVO; z. B. zivil- oder urheberrechtliche Durchsetzung Dritter nach
      EuGH *Promusicae* C-275/06 und *Mircom* C-597/19). -/
  schutzRechteAndererVerhaeltnismaessig : Option Bool
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1 Satz 1–2 (unter Berücksichtigung der Gegenstandslosigkeit von Art. 15 Abs. 1a
    nach *Digital Rights Ireland* sowie der differenzierten EuGH-Rechtsprechung *La Quadrature du
    Net* C-511/18, *La Quadrature du Net II* C-470/21, *Promusicae* C-275/06 und *Mircom* C-597/19):
    Prüft die unionsrechtliche Zulässigkeit einer nationalen Beschränkung. -/
def beschraenkungZulaessigArt15 (b : BeschraenkungsLageArt15) : Ergebnis :=
  if !beschraenkbarNachArt15Abs1 b.betroffeneBestimmung || !b.durchRechtsvorschrift then .nein
  else
    let basis : Ergebnis :=
      ergebnisUnd
        (optionBoolZuErgebnis b.notwendigAngemessenVerhaeltnismaessig)
        (optionBoolZuErgebnis b.wahrungGrundrechteUndUnionsgrundsaetze)
    let zweckZulaessig : Ergebnis :=
      match b.zweck with
      | .nationaleSicherheit
      | .landesverteidigung
      | .oeffentlicheSicherheit
      | .straftatenVerhuetungErmittlungVerfolgung
      | .unzulaessigerGebrauchKommunikationssystem => .ja
      | .sonstigerZweck =>
        optionBoolZuErgebnis b.schutzRechteAndererVerhaeltnismaessig
    let speicherungZulaessig : Ergebnis :=
      match b.speicherungsArt with
      | .keineAllgemeineVorratsspeicherung => .ja
      | .allgemeinVerkehrsUndStandortdaten =>
        match b.zweck with
        | .nationaleSicherheit => optionBoolZuErgebnis b.ernsteBedrohungNationaleSicherheit
        | _ => .nein
      | .allgemeinIPAdressenQuelle =>
        match b.zweck with
        | .nationaleSicherheit =>
          ergebnisOder
            (optionBoolZuErgebnis b.ernsteBedrohungNationaleSicherheit)
            (optionBoolZuErgebnis b.strengeZeitlicheUndVerfahrensgarantienIP)
        | .straftatenVerhuetungErmittlungVerfolgung
        | .oeffentlicheSicherheit =>
          optionBoolZuErgebnis b.strengeZeitlicheUndVerfahrensgarantienIP
        | .sonstigerZweck =>
          match b.strengeZeitlicheUndVerfahrensgarantienIP with
          | some false => .nein
          | _ => .offen
        | _ => .nein
    ergebnisUnd basis (ergebnisUnd zweckZulaessig speicherungZulaessig)

/-! ## Cross-Act-Brücke zur DSGVO (Art. 95 DSGVO *lex specialis* & Art. 94 Abs. 2) -/

/-- Art. 95 DSGVO (*lex specialis*): Sachverhalt zur Frage, ob die DSGVO einem Akteur neben der
    ePrivacy-RL zusätzliche Pflichten auferlegen darf.
    Importiert und verknüpft direkt `EuLawLean.DSGVO.dsgvoAnwendbar` und bindet das EECC-OTT-Regime
    über `allgemeinerAnwendungsbereichArt1Art3 l.datum` zwingend an `datum`. -/
structure LexSpecialisLageArt95DSGVO where
  datum : DatumZahl
  dsgvoSachlich : EuLawLean.DSGVO.SachlicherBereich
  dsgvoRaeumlich : EuLawLean.DSGVO.RaeumlicherBereich
  ePrivacyBereich : AnwendungsbereichLageArt1Art3
  /-- Unterliegt die Person bereits einer besonderen in der RL 2002/58/EG festgelegten Pflicht,
      die **dasselbe Ziel** verfolgt (Art. 95 DSGVO, vgl. EDSA-Stellungnahme 5/2019)? -/
  besondereEPrivacyPflichtMitSelbemZiel : Option Bool
deriving DecidableEq, Repr

/-- Art. 95 DSGVO: Sperrt Art. 95 DSGVO zusätzliche Pflichten aus der DSGVO für den geprüften
    Verarbeitungsvorgang?
    * Ist die DSGVO gar nicht anwendbar (`DSGVO.dsgvoAnwendbar = .nein`), greift Art. 95 mangels
      Kollision nicht (`.nein`).
    * Fällt die Verarbeitung am Datum `l.datum` (einschließlich stichtagsgebundener EECC-OTT-
      Einbeziehung ab `20201221`) nicht in den allgemeinen ePrivacy-Bereich nach Art. 3 (`.nein`),
      greift die Sperre des Art. 95 DSGVO nicht (`.nein`).
    * Sind beide anwendbar und besteht eine besondere ePrivacy-Pflicht mit demselben Ziel,
      sperrt Art. 95 DSGVO zusätzliche DSGVO-Pflichten (`.ja`). -/
def dsgvoZusatzpflichtGesperrtArt95 (l : LexSpecialisLageArt95DSGVO) : Ergebnis :=
  let dsgvoGilt := EuLawLean.DSGVO.dsgvoAnwendbar l.datum l.dsgvoSachlich l.dsgvoRaeumlich
  let ePrivGilt := allgemeinerAnwendungsbereichArt1Art3 l.datum l.ePrivacyBereich
  ergebnisUnd dsgvoGilt
    (ergebnisUnd ePrivGilt (optionBoolZuErgebnis l.besondereEPrivacyPflichtMitSelbemZiel))

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Beidseitige Stichtagsgrenzen für Inkrafttreten (Art. 20), Umsetzung „vor dem 31. 10. 2003“
    (Art. 17 Abs. 1), Aufhebung RL 97/66/EG (Art. 19), Überprüfungsbericht (Art. 18),
    DSGVO-Umleitung (Art. 94 Abs. 2 DSGVO) und EECC-OTT-Umleitung (21. 12. 2020). -/
theorem stichtagsgrenzen_beidseitig :
    -- Art. 20: Inkrafttreten 31. 7. 2002
    istInKraftArt20 20020730 = false ∧
    istInKraftArt20 20020731 = true ∧
    -- Art. 17 Abs. 1: streng „vor dem 31. Oktober 2003“
    umsetzungFristgerechtArt17Abs1 20031030 = true ∧
    umsetzungFristgerechtArt17Abs1 20031031 = false ∧
    -- Art. 19: Aufhebung RL 97/66/EG ab 31. Oktober 2003
    vorgaengerRL97_66AufgehobenArt19 20031030 = false ∧
    vorgaengerRL97_66AufgehobenArt19 20031031 = true ∧
    -- Art. 18: Kommissionsbericht spätestens 31. Oktober 2006
    ueberpruefungsberichtFristgerechtArt18 20061031 = true ∧
    ueberpruefungsberichtFristgerechtArt18 20061101 = false ∧
    -- Art. 2 Buchst. f i. V. m. Art. 94 Abs. 2 DSGVO: 24. vs. 25. Mai 2018
    einwilligungsRegimeArt2f 20180524 = .rl95_46_EG ∧
    einwilligungsRegimeArt2f 20180525 = .dsgvoArt4Nr11Art7 ∧
    -- EECC OTT-Einbeziehung: 20. vs. 21. Dezember 2020
    ottRegimeAmDatum 20201220 = .vorEECC_RL2002_21 ∧
    ottRegimeAmDatum 20201221 = .nachEECC_RL2018_1972 := by
  decide

/-- Cross-Act-Satz (Art. 2 Buchst. f ePrivacy-RL ↔ Art. 94 Abs. 2 & Art. 99 Abs. 2 DSGVO):
    Der Einwilligungsmaßstab der ePrivacy-RL springt exakt an dem Tag auf die DSGVO um, an dem
    `EuLawLean.DSGVO.zeitlichAnwendbar` gilt (`datum ≥ 20180525`). -/
theorem einwilligung_umleitung_deckt_dsgvo_geltungsbeginn (datum : DatumZahl) :
    einwilligungsRegimeArt2f datum = .dsgvoArt4Nr11Art7 ↔
      EuLawLean.DSGVO.zeitlichAnwendbar datum = true := by
  unfold einwilligungsRegimeArt2f
  cases h : EuLawLean.DSGVO.zeitlichAnwendbar datum <;> simp

/-- Art. 1 Abs. 3 & Art. 3: Nicht-Leerheit (klassischer EKD, OTT vor vs. nach EECC-Stichtag
    `20201221`, nicht öffentlicher Dienst, unmittelbare staatliche Strafverfolgung, offener
    Personenbezug). -/
theorem art1_art3_geltungsbereich_beispiele :
    let keinAusschluss : AusschlussArt1Abs3 :=
      { ausserhalbUnionsrecht := false, oeffentlicheSicherheit := false,
        landesverteidigung := false, staatssicherheit := false,
        staatlicheStrafverfolgung := false, erlegtAnbieternVerarbeitungspflichtAuf := false }
    let basis : AnwendungsbereichLageArt1Art3 :=
      { dienstArt := .klassischElektronischerKommunikationsdienst,
        oeffentlichesNetzInUnion := true,
        personenbezogeneDatenOderJuristischePersonTeilnehmer := some true,
        ausschlussArt1Abs3 := keinAusschluss }
    allgemeinerAnwendungsbereichArt1Art3 20250101 basis = .ja ∧
    -- OTT vor EECC (20. 12. 2020): .nein; OTT ab EECC (21. 12. 2020): .ja
    allgemeinerAnwendungsbereichArt1Art3 20201220
      { basis with dienstArt := .nummernunabhaengigerOTT } = .nein ∧
    allgemeinerAnwendungsbereichArt1Art3 20201221
      { basis with dienstArt := .nummernunabhaengigerOTT } = .ja ∧
    -- Nicht öffentlicher Dienst (z. B. Firmen-Intranet, ErwG 10): .nein
    allgemeinerAnwendungsbereichArt1Art3 20250101
      { basis with dienstArt := .nichtOeffentlicherDienst } = .nein ∧
    -- Unmittelbare staatliche Strafverfolgung ohne Anbieterpflicht (Art. 1 Abs. 3): .nein
    allgemeinerAnwendungsbereichArt1Art3 20250101
      { basis with ausschlussArt1Abs3 := { keinAusschluss with staatlicheStrafverfolgung := true } } = .nein ∧
    -- Offener Personenbezug / Teilnehmerbezug → .offen
    allgemeinerAnwendungsbereichArt1Art3 20250101
      { basis with personenbezogeneDatenOderJuristischePersonTeilnehmer := none } = .offen := by
  decide

/-- **Abgrenzung Art. 1 Abs. 3 vs. Art. 15 Abs. 1 (EuGH *Tele2 Sverige* C-203/15, *Privacy
    International* C-623/17, *La Quadrature du Net* C-511/18):**
    1. Unmittelbare Tätigkeiten staatlicher Stellen (Nachrichtendienste / Strafverfolgung) *ohne*
       Inpflichtnahme von Kommunikationsdiensteanbietern fallen nach Art. 1 Abs. 3 aus dem
       Anwendungsbereich der ePrivacy-RL heraus (`.nein`).
    2. Nationale Rechtsvorschriften, die **Anbietern elektronischer Kommunikationsdienste**
       Verarbeitungs-, Speicherungs- oder Übermittlungspflichten auferlegen, fallen selbst bei
       Staatssicherheits- oder Strafverfolgungszweck **in** den Anwendungsbereich der Richtlinie
       (`.ja`) und unterliegen der Rechtmäßigkeitsprüfung am Maßstab des Art. 15 Abs. 1. -/
theorem art1_abs3_vs_art15_privacy_international :
    let keinAusschluss : AusschlussArt1Abs3 :=
      { ausserhalbUnionsrecht := false, oeffentlicheSicherheit := false,
        landesverteidigung := false, staatssicherheit := false,
        staatlicheStrafverfolgung := false, erlegtAnbieternVerarbeitungspflichtAuf := false }
    let direktStaatssicherheit : AnwendungsbereichLageArt1Art3 :=
      { dienstArt := .klassischElektronischerKommunikationsdienst,
        oeffentlichesNetzInUnion := true,
        personenbezogeneDatenOderJuristischePersonTeilnehmer := some true,
        ausschlussArt1Abs3 :=
          { keinAusschluss with
            staatssicherheit := true,
            erlegtAnbieternVerarbeitungspflichtAuf := false } }
    let gesetzlicheAnbieterPflichtNatSich : AnwendungsbereichLageArt1Art3 :=
      { direktStaatssicherheit with
        ausschlussArt1Abs3 :=
          { direktStaatssicherheit.ausschlussArt1Abs3 with
            erlegtAnbieternVerarbeitungspflichtAuf := true } }
    let gesetzlicheAnbieterPflichtStrafverfolgung : AnwendungsbereichLageArt1Art3 :=
      { direktStaatssicherheit with
        ausschlussArt1Abs3 :=
          { keinAusschluss with
            staatlicheStrafverfolgung := true,
            erlegtAnbieternVerarbeitungspflichtAuf := true } }
    -- Unmittelbare staatliche Nachrichtendienst-Tätigkeit: Art. 1 Abs. 3 schließt aus (.nein)
    allgemeinerAnwendungsbereichArt1Art3 20250101 direktStaatssicherheit = .nein ∧
    -- Gesetzliche Verarbeitungs-/Übermittlungspflicht für Anbieter (Staatssicherheit / Strafverfolgung):
    -- Richtlinie ist voll anwendbar (.ja), Prüfung erfolgt am Maßstab des Art. 15 Abs. 1!
    allgemeinerAnwendungsbereichArt1Art3 20250101 gesetzlicheAnbieterPflichtNatSich = .ja ∧
    allgemeinerAnwendungsbereichArt1Art3 20250101 gesetzlicheAnbieterPflichtStrafverfolgung = .ja ∧
    -- Allgemeiner Struktursatz: Anbieter-Inpflichtnahme im Unionsrechtsbereich sperrt Art. 1 Abs. 3
    (∀ a : AusschlussArt1Abs3,
      a.ausserhalbUnionsrecht = false →
      a.erlegtAnbieternVerarbeitungspflichtAuf = true →
      istAusgeschlossenArt1Abs3 a = false) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro a hUnion hPflicht
  simp [istAusgeschlossenArt1Abs3, hUnion, hPflicht]

/-- **EuGH *Planet49* (Rs. C-673/17) — Vorangekreuztes Kästchen:** Eine auf einem vorangekreuzten
    Kästchen beruhende Einwilligung ist ausnahmslos unwirksam, selbst wenn alle übrigen Merkmale
    (Information, Freiwilligkeit, fehlender Widerruf) erfüllt sind. -/
theorem planet49_vorangekreuzt_nie_wirksam (e : EinwilligungsLage)
    (h : e.vorangekreuztesKaestchen = true) :
    einwilligungWirksam e = .nein := by
  simp [einwilligungWirksam, h]

/-- **Strukturprüfung (kein eigenständiger Rechtsbefund):** Bestätigt modellintern per `rfl`, dass
    das Hilfsfeld `datenSindPersonenbezogen` nicht in `endgeraeteZugriffZulaessigArt5Abs3` eingeht.
    Für den inhaltlichen Befund zur Reichweite des Art. 5 Abs. 3 jenseits von Art. 3 ePrivacy-RL
    und Art. 2 Abs. 1 DSGVO siehe `art5_3_greift_jenseits_art3_bei_reinem_iss_ohne_personenbezug`
    sowie `art5_3_greift_auch_ohne_dsgvo_personenbezug`. -/
theorem planet49_art5_3_unabhaengig_von_personenbezug (l : EndgeraeteZugriffLageArt5Abs3)
    (p₁ p₂ : Option Bool) :
    endgeraeteZugriffZulaessigArt5Abs3 { l with datenSindPersonenbezogen := p₁ } =
    endgeraeteZugriffZulaessigArt5Abs3 { l with datenSindPersonenbezogen := p₂ } := by
  rfl

/-- **Inhaltlicher Befund (Art. 5 Abs. 3 vs. Art. 3 ePrivacy-RL & Art. 2 Abs. 1 DSGVO; EuGH
    *Planet49* C-673/17):**
    1. Ein reiner Dienst der Informationsgesellschaft (z. B. Website/Webshop ohne Telekommunikations-
       dienst) fällt für jedes Datum aus dem allgemeinen Anwendungsbereich des Art. 3 ePrivacy-RL
       heraus (`allgemeinerAnwendungsbereichArt1Art3 = .nein`).
    2. Verarbeitet ein solcher Dienst ausschließlich **nicht-personenbezogene** Endgerätedaten,
       fällt der Vorgang zudem aus der DSGVO heraus (`DSGVO.sachlichAnwendbar = .nein`).
    3. Gleichwohl greift **Art. 5 Abs. 3 ePrivacy-RL** voll durch: ohne vorherige informierte aktive
       Einwilligung (sowohl bei `.keine` als auch bei vorangekreuztem Kästchen nach *Planet49*) ist
       der Endgerätezugriff verboten (`.nein`), und erst bei aktiver informierter Einwilligung
       zulässig (`.ja`). -/
theorem art5_3_greift_jenseits_art3_bei_reinem_iss_ohne_personenbezug :
    let keinAusschluss : AusschlussArt1Abs3 :=
      { ausserhalbUnionsrecht := false, oeffentlicheSicherheit := false,
        landesverteidigung := false, staatssicherheit := false,
        staatlicheStrafverfolgung := false, erlegtAnbieternVerarbeitungspflichtAuf := false }
    let issOhnePersonenbezug : AnwendungsbereichLageArt1Art3 :=
      { dienstArt := .reinerDienstInformationsgesellschaft,
        oeffentlichesNetzInUnion := true,
        personenbezogeneDatenOderJuristischePersonTeilnehmer := some false,
        ausschlussArt1Abs3 := keinAusschluss }
    let dsgvoNichtPersonenbezogen : EuLawLean.DSGVO.SachlicherBereich :=
      { personenbezogen := .nein, verarbeitungsart := .automatisiert }
    let vorangekreuzt : EinwilligungsLage :=
      { aktiveBestaetigendeHandlung := true, vorangekreuztesKaestchen := true,
        freiwilligFuerBestimmtenFall := some true, klarUndUmfassendInformiert := some true,
        widerrufen := false }
    let aktiveEinw : EinwilligungsLage :=
      { vorangekreuzt with vorangekreuztesKaestchen := false }
    let endgeraeteZugriffBasis : EndgeraeteZugriffLageArt5Abs3 :=
      { speicherungOderZugriffAufEndgeraet := true,
        datenSindPersonenbezogen := some false,
        alleinigerZweckNachrichtenuebertragung := some false,
        unbedingtErforderlichFuerAusdruecklichGewuenschtenISS := some false,
        klareUmfassendeInfoInklDauerUndDritte := some true,
        einwilligungsWeg := .keine }
    -- (1) Universell: Reiner Dienst der Informationsgesellschaft liegt stets außerhalb von Art. 3
    (∀ (datum : DatumZahl) (a : AnwendungsbereichLageArt1Art3),
      a.dienstArt = .reinerDienstInformationsgesellschaft →
      allgemeinerAnwendungsbereichArt1Art3 datum a = .nein) ∧
    -- (2) Konkreter ISS ohne Personenbezug: außerhalb Art. 3 UND außerhalb DSGVO Art. 2 Abs. 1
    allgemeinerAnwendungsbereichArt1Art3 20250101 issOhnePersonenbezug = .nein ∧
    EuLawLean.DSGVO.sachlichAnwendbar dsgvoNichtPersonenbezogen = .nein ∧
    -- (3) Dennoch greift Art. 5 Abs. 3: ohne Einwilligung (.keine) und mit vorangekreuztem
    --     Kästchen (Planet49) jeweils .nein; erst mit aktiver informierter Einwilligung .ja
    endgeraeteZugriffZulaessigArt5Abs3 endgeraeteZugriffBasis = .nein ∧
    endgeraeteZugriffZulaessigArt5Abs3
      { endgeraeteZugriffBasis with einwilligungsWeg := .direkt vorangekreuzt } = .nein ∧
    endgeraeteZugriffZulaessigArt5Abs3
      { endgeraeteZugriffBasis with einwilligungsWeg := .direkt aktiveEinw } = .ja := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  intro datum a hIss
  unfold allgemeinerAnwendungsbereichArt1Art3
  by_cases h1 : istAusgeschlossenArt1Abs3 a.ausschlussArt1Abs3
  · simp [h1]
  · by_cases h2 : !a.oeffentlichesNetzInUnion
    · simp [h1, h2]
    · simp [h1, h2, hIss]

/-- **Cross-Act-Satz (Art. 5 Abs. 3 ePrivacy-RL vs. Art. 2 Abs. 1 DSGVO):**
    Ein nicht-technisches Cookie, das ausschließlich **nicht-personenbezogene** Informationen im
    Endgerät speichert, fällt sachlich aus der DSGVO heraus (`DSGVO.sachlichAnwendbar = .nein`),
    ist aber nach Art. 5 Abs. 3 ePrivacy-RL sowohl ganz **ohne Einwilligung** (`.keine`) als auch
    bei **vorangekreuztem Kästchen** (EuGH *Planet49*, C-673/17) verboten (`.nein`). -/
theorem art5_3_greift_auch_ohne_dsgvo_personenbezug :
    let dsgvoNichtPersonenbezogen : EuLawLean.DSGVO.SachlicherBereich :=
      { personenbezogen := .nein, verarbeitungsart := .automatisiert }
    let vorangekreuzt : EinwilligungsLage :=
      { aktiveBestaetigendeHandlung := true, vorangekreuztesKaestchen := true,
        freiwilligFuerBestimmtenFall := some true, klarUndUmfassendInformiert := some true,
        widerrufen := false }
    let trackingCookieOhneEinwilligung : EndgeraeteZugriffLageArt5Abs3 :=
      { speicherungOderZugriffAufEndgeraet := true,
        datenSindPersonenbezogen := some false,
        alleinigerZweckNachrichtenuebertragung := some false,
        unbedingtErforderlichFuerAusdruecklichGewuenschtenISS := some false,
        klareUmfassendeInfoInklDauerUndDritte := some true,
        einwilligungsWeg := .keine }
    let trackingCookieVorangekreuzt : EndgeraeteZugriffLageArt5Abs3 :=
      { trackingCookieOhneEinwilligung with einwilligungsWeg := .direkt vorangekreuzt }
    EuLawLean.DSGVO.sachlichAnwendbar dsgvoNichtPersonenbezogen = .nein ∧
    endgeraeteZugriffZulaessigArt5Abs3 trackingCookieOhneEinwilligung = .nein ∧
    endgeraeteZugriffZulaessigArt5Abs3 trackingCookieVorangekreuzt = .nein := by
  decide

/-- Art. 5 Abs. 3: Positiv-, Negativ- und Grenzfälle (unbedingt erforderliches Warenkorb-Cookie,
    Nachrichtenübertragung, echte aktive Einwilligung, fehlende Info, offene Erforderlichkeit). -/
theorem art5_3_cookies_beispiele :
    let aktiveEinw : EinwilligungsLage :=
      { aktiveBestaetigendeHandlung := true, vorangekreuztesKaestchen := false,
        freiwilligFuerBestimmtenFall := some true, klarUndUmfassendInformiert := some true,
        widerrufen := false }
    let basis : EndgeraeteZugriffLageArt5Abs3 :=
      { speicherungOderZugriffAufEndgeraet := true,
        datenSindPersonenbezogen := some true,
        alleinigerZweckNachrichtenuebertragung := some false,
        unbedingtErforderlichFuerAusdruecklichGewuenschtenISS := some false,
        klareUmfassendeInfoInklDauerUndDritte := some true,
        einwilligungsWeg := .keine }
    -- Ohne Ausnahme und ohne Einwilligung: verboten (.nein)
    endgeraeteZugriffZulaessigArt5Abs3 basis = .nein ∧
    -- Ausnahme 1: Alleiniger Zweck Nachrichtenübertragung → .ja
    endgeraeteZugriffZulaessigArt5Abs3
      { basis with alleinigerZweckNachrichtenuebertragung := some true } = .ja ∧
    -- Ausnahme 2: Unbedingt erforderlich für ausdrücklich gewünschten ISS (Warenkorb) → .ja
    endgeraeteZugriffZulaessigArt5Abs3
      { basis with unbedingtErforderlichFuerAusdruecklichGewuenschtenISS := some true } = .ja ∧
    -- Ungeklärte „unbedingte Erforderlichkeit“ ohne Einwilligung → .offen
    endgeraeteZugriffZulaessigArt5Abs3
      { basis with unbedingtErforderlichFuerAusdruecklichGewuenschtenISS := none } = .offen ∧
    -- Aktive informierte Einwilligung → .ja
    endgeraeteZugriffZulaessigArt5Abs3
      { basis with einwilligungsWeg := .direkt aktiveEinw } = .ja ∧
    -- Aktive Handlung, aber fehlende Vorabinfo (Dauer/Dritte) → .nein
    endgeraeteZugriffZulaessigArt5Abs3
      { basis with klareUmfassendeInfoInklDauerUndDritte := some false,
                   einwilligungsWeg := .direkt aktiveEinw } = .nein ∧
    -- Browser-Einstellung nach ErwG 66 RL 2009/136/EG: wirksam → .ja; ungeklärt → .offen
    endgeraeteZugriffZulaessigArt5Abs3
      { basis with einwilligungsWeg := .browserEinstellung (some true) aktiveEinw } = .ja ∧
    endgeraeteZugriffZulaessigArt5Abs3
      { basis with einwilligungsWeg := .browserEinstellung none aktiveEinw } = .offen := by
  decide

/-- Art. 5 Abs. 1–2: Vertraulichkeit der Kommunikation und Ausnahmen. -/
theorem art5_1_2_vertraulichkeit_beispiele :
    let basis : VertraulichkeitLageArt5Abs1 :=
      { zugriffDurchAnderePersonAlsNutzer := true,
        einwilligungBetroffenerNutzer := none,
        gesetzlicheErmaechtigungArt15Abs1 := some false,
        nurTechnischeSpeicherungFuerWeiterleitung := false,
        geschaeftlicheNachweisaufzeichnungArt5Abs2 := some false }
    kommunikationsZugriffZulaessigArt5Abs1 basis = .nein ∧
    kommunikationsZugriffZulaessigArt5Abs1
      { basis with zugriffDurchAnderePersonAlsNutzer := false } = .ja ∧
    kommunikationsZugriffZulaessigArt5Abs1
      { basis with nurTechnischeSpeicherungFuerWeiterleitung := true } = .ja ∧
    kommunikationsZugriffZulaessigArt5Abs1
      { basis with gesetzlicheErmaechtigungArt15Abs1 := some true } = .ja ∧
    kommunikationsZugriffZulaessigArt5Abs1
      { basis with geschaeftlicheNachweisaufzeichnungArt5Abs2 := some true } = .ja ∧
    kommunikationsZugriffZulaessigArt5Abs1
      { basis with geschaeftlicheNachweisaufzeichnungArt5Abs2 := none } = .offen := by
  decide

/-- Art. 15 Abs. 1–1a: Abschließender Katalog der beschränkbaren Bestimmungen, Gegenstandslosigkeit
    des Art. 15 Abs. 1a nach *Digital Rights Ireland* (C-293/12), differenzierte Vorratsspeicherung
    (Verkehrs- und Standortdaten vs. Quellen-IP-Adressen nach *La Quadrature du Net* C-511/18 Rn. 155 f.
    und *La Quadrature du Net II* C-470/21) sowie Drittrechtsdurchsetzung (*Promusicae* C-275/06,
    *Mircom* C-597/19). -/
theorem art15_katalog_und_vorratsdatenspeicherung :
    let natSichVerkehrsdatenVorrat : BeschraenkungsLageArt15 :=
      { betroffeneBestimmung := .art6Verkehrsdaten,
        durchRechtsvorschrift := true,
        zweck := .nationaleSicherheit,
        notwendigAngemessenVerhaeltnismaessig := some true,
        wahrungGrundrechteUndUnionsgrundsaetze := some true,
        speicherungsArt := .allgemeinVerkehrsUndStandortdaten,
        ernsteBedrohungNationaleSicherheit := some true,
        strengeZeitlicheUndVerfahrensgarantienIP := none,
        schutzRechteAndererVerhaeltnismaessig := none }
    let ipVorratSchwereKriminalitaet : BeschraenkungsLageArt15 :=
      { natSichVerkehrsdatenVorrat with
        zweck := .straftatenVerhuetungErmittlungVerfolgung,
        speicherungsArt := .allgemeinIPAdressenQuelle,
        ernsteBedrohungNationaleSicherheit := some false,
        strengeZeitlicheUndVerfahrensgarantienIP := some true }
    let zivilrechtlicheAuskunft : BeschraenkungsLageArt15 :=
      { natSichVerkehrsdatenVorrat with
        zweck := .sonstigerZweck,
        speicherungsArt := .keineAllgemeineVorratsspeicherung,
        schutzRechteAndererVerhaeltnismaessig := none }
    -- Art. 15 Abs. 1a ist seit Digital Rights Ireland gegenstandslos (keine Ausschlusswirkung)
    ausschlussWirkungArt15Abs1a statusArt15Abs1a = false ∧
    -- Abschließender Katalog des Art. 15 Abs. 1 Satz 1 (Art. 4 und Art. 13 nicht beschränkbar)
    beschraenkbarNachArt15Abs1 .art13Direktwerbung = false ∧
    beschraenkbarNachArt15Abs1 .art4SicherheitUndMeldung = false ∧
    beschraenkbarNachArt15Abs1 .art6Verkehrsdaten = true ∧
    -- Allgemeine Verkehrs-/Standortdaten-Vorratsspeicherung: nationale Sicherheit bei ernster
    -- Bedrohung (.ja), bloße Strafverfolgung strikt verboten (.nein)
    beschraenkungZulaessigArt15 natSichVerkehrsdatenVorrat = .ja ∧
    beschraenkungZulaessigArt15
      { natSichVerkehrsdatenVorrat with zweck := .straftatenVerhuetungErmittlungVerfolgung } = .nein ∧
    -- Allgemeine Quellen-IP-Vorratsspeicherung bei schwerer Kriminalität (La Quadrature du Net
    -- C-511/18 Rn. 155 f., C-470/21): mit strengen Garantien .ja, offen bei none, ohne Garantien .nein
    beschraenkungZulaessigArt15 ipVorratSchwereKriminalitaet = .ja ∧
    beschraenkungZulaessigArt15
      { ipVorratSchwereKriminalitaet with strengeZeitlicheUndVerfahrensgarantienIP := none } = .offen ∧
    beschraenkungZulaessigArt15
      { ipVorratSchwereKriminalitaet with strengeZeitlicheUndVerfahrensgarantienIP := some false } = .nein ∧
    -- Sonstiger Zweck / zivil- & urheberrechtliche Durchsetzung (Promusicae C-275/06, Mircom C-597/19):
    -- bei Herausgabe ohne allgemeine Vorratsspeicherung .offen bei ungeklärter Verhältnismäßigkeit,
    -- .ja bei gesetzlichem verhältnismäßigem Ausgleich und .nein bei fehlender Verhältnismäßigkeit;
    -- eine allgemeine Quell-IP-Vorratsspeicherung allein zu zivilrechtlichem Drittzweck bleibt
    -- hingegen selbst bei erfüllten IP-Garantien .offen (La Quadrature du Net I/II billigte
    -- allgemeine Quell-IP-Speicherung nur für nationale Sicherheit, schwere Kriminalität und Straftaten)
    beschraenkungZulaessigArt15 zivilrechtlicheAuskunft = .offen ∧
    beschraenkungZulaessigArt15
      { zivilrechtlicheAuskunft with schutzRechteAndererVerhaeltnismaessig := some true } = .ja ∧
    beschraenkungZulaessigArt15
      { zivilrechtlicheAuskunft with schutzRechteAndererVerhaeltnismaessig := some false } = .nein ∧
    beschraenkungZulaessigArt15
      { zivilrechtlicheAuskunft with
        speicherungsArt := .allgemeinIPAdressenQuelle,
        strengeZeitlicheUndVerfahrensgarantienIP := some true,
        schutzRechteAndererVerhaeltnismaessig := some true } = .offen ∧
    beschraenkungZulaessigArt15
      { zivilrechtlicheAuskunft with
        speicherungsArt := .allgemeinIPAdressenQuelle,
        strengeZeitlicheUndVerfahrensgarantienIP := some false,
        schutzRechteAndererVerhaeltnismaessig := some true } = .nein := by
  decide

/-- **Cross-Act-Satz (Art. 95 DSGVO *lex specialis* & stichtagsgebundene EECC-OTT-Bindung):**
    Verfolgt eine besondere Pflicht der ePrivacy-RL (z. B. Art. 4 Abs. 3 oder Art. 6) im Rahmen
    öffentlich zugänglicher elektronischer Kommunikationsdienste dasselbe Ziel wie die DSGVO,
    sperrt Art. 95 DSGVO zusätzliche DSGVO-Pflichten (`.ja`); fehlt eine solche besondere Pflicht
    oder liegt ein reiner Dienst der Informationsgesellschaft vor, sperrt Art. 95 nicht (`.nein`).
    Zudem erzwingt `datum` verbindlich das EECC-OTT-Regime: am `20190101` (vor dem 21. 12. 2020)
    gilt für OTT-Dienste zwingend `.vorEECC_RL2002_21` (`→ .nein`), erst ab `20201221` `.ja`! -/
theorem art95_dsgvo_lex_specialis_bruecke :
    let keinAusschluss : AusschlussArt1Abs3 :=
      { ausserhalbUnionsrecht := false, oeffentlicheSicherheit := false,
        landesverteidigung := false, staatssicherheit := false,
        staatlicheStrafverfolgung := false, erlegtAnbieternVerarbeitungspflichtAuf := false }
    let dsgvoSachl : EuLawLean.DSGVO.SachlicherBereich :=
      { personenbezogen := .ja, verarbeitungsart := .automatisiert }
    let dsgvoRaeuml : EuLawLean.DSGVO.RaeumlicherBereich :=
      { niederlassungInUnion := .ja }
    let telcoEPriv : AnwendungsbereichLageArt1Art3 :=
      { dienstArt := .klassischElektronischerKommunikationsdienst,
        oeffentlichesNetzInUnion := true,
        personenbezogeneDatenOderJuristischePersonTeilnehmer := some true,
        ausschlussArt1Abs3 := keinAusschluss }
    let ottEPriv : AnwendungsbereichLageArt1Art3 :=
      { telcoEPriv with dienstArt := .nummernunabhaengigerOTT }
    let basis : LexSpecialisLageArt95DSGVO :=
      { datum := 20250101,
        dsgvoSachlich := dsgvoSachl,
        dsgvoRaeumlich := dsgvoRaeuml,
        ePrivacyBereich := telcoEPriv,
        besondereEPrivacyPflichtMitSelbemZiel := some true }
    -- Besondere ePrivacy-Pflicht mit demselben Ziel → Art. 95 sperrt Zusatzpflichten (.ja)
    dsgvoZusatzpflichtGesperrtArt95 basis = .ja ∧
    -- Keine besondere ePrivacy-Pflicht mit demselben Ziel → DSGVO bleibt voll anwendbar (.nein)
    dsgvoZusatzpflichtGesperrtArt95
      { basis with besondereEPrivacyPflichtMitSelbemZiel := some false } = .nein ∧
    -- Reiner Dienst der Informationsgesellschaft (kein EKD) → Art. 95 greift nicht (.nein)
    dsgvoZusatzpflichtGesperrtArt95
      { basis with ePrivacyBereich := { telcoEPriv with dienstArt := .reinerDienstInformationsgesellschaft } } = .nein ∧
    -- Vor DSGVO-Geltungsbeginn (24. 5. 2018) → keine DSGVO-Kollision (.nein)
    dsgvoZusatzpflichtGesperrtArt95 { basis with datum := 20180524 } = .nein ∧
    -- Stichtagsgebundene OTT-Bindung: am 1. 1. 2019 (vor EECC 21. 12. 2020) fällt OTT noch nicht
    -- unter Art. 3 (ottRegimeAmDatum = .vorEECC_RL2002_21 → Art. 95 greift nicht: .nein); ab 21. 12. 2020 .ja
    ottRegimeAmDatum 20190101 = .vorEECC_RL2002_21 ∧
    dsgvoZusatzpflichtGesperrtArt95 { basis with datum := 20190101, ePrivacyBereich := ottEPriv } = .nein ∧
    dsgvoZusatzpflichtGesperrtArt95 { basis with datum := 20201221, ePrivacyBereich := ottEPriv } = .ja := by
  decide

end EuLawLean.ePrivacy
