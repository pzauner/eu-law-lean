import EuLawLean.ePrivacy.GeltungUndVertraulichkeit
import EuLawLean.ePrivacy.DatenUndSicherheit
import EuLawLean.ECommerce.InformationUndWerbung
import EuLawLean.UGP.GeltungUndGeneralklausel
import EuLawLean.UGP.IrrefuehrungUndGreenwashing
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# ePrivacy-Richtlinie: Direktwerbung, Durchsetzung, Übergangsrecht und Cross-Act-Brücken (Art. 13, 15a, 16–18 RL 2002/58/EG)

Fassung: Konsolidierte Fassung vom 19. 12. 2009 (`02002L0058-20091219`, Stand `002.007`) der
Richtlinie 2002/58/EG; ergänzend Erstfassung ABl. L 201 vom 31. 7. 2002 (`32002L0058`) für
ursprüngliche Erwägungsgründe (ErwG 40, 42, 43, 45) sowie Änderungs-RL 2009/136/EG (`32009L0136`,
Art. 4 Abs. 1) für die Umsetzungsfrist des 25. Mai 2011. Cross-Act-Zitate und direkte Importe
stützen sich auf `EuLawLean.ECommerce.InformationUndWerbung` (`02000L0031-20240217`, Art. 6 und
Art. 7 sowie UGP Anhang I Nr. 26), `EuLawLean.UGP` (`02005L0029-20260927`) und
`EuLawLean.Verbandsklagen` (`02020L1828-20260802`).

Quellen- und Systemhinweise (streng anhand der lokalen Primärtext-Extrakte):
* **Strukturelle Asymmetrien und Sprachdivergenz (`N1`) in Art. 13:**
  1. **Natürliche vs. juristische Personen (Art. 13 Abs. 5):** Das unionsweite Opt-in-Gebot des
     Art. 13 Abs. 1 (automatische Anrufmaschinen, Fax, elektronische Post inkl. SMS) und das
     Optionsregime des Art. 13 Abs. 3 gelten zwingend nur für Teilnehmer, die **natürliche
     Personen** sind. Für **juristische Personen** (B2B) schreibt die Richtlinie kein unionsweites
     Opt-in vor, sondern überlässt den „ausreichenden Schutz berechtigter Interessen“ dem
     nationalen Recht (einschl. mitgliedstaatlicher Opt-out-Register nach ErwG 45 i. V. m. Art. 7
     RL 2000/31/EG).
  2. **Mitgliedstaatliche Wahlfreiheit und Pflichtentrennung bei sonstiger Direktwerbung (Art. 13
     Abs. 3):** Für menschliche Werbeanrufe (Voice-Telemarketing) spaltet Art. 13 Abs. 3 den
     Binnenmarkt bewusst in ein mitgliedstaatliches Opt-in- oder Opt-out-Regime. Die
     Gebührenfreiheit beider Optionen ist dabei eine **Umsetzungspflicht der Mitgliedstaaten**
     (`mitgliedstaatUmsetzungKonformArt13Abs3`): Ein mitgliedstaatliches Umsetzungsdefizit (z. B.
     gebührenpflichtige Eintragung in ein Opt-out-Register) macht den einzelnen Werbenden, der das
     geltende nationale Opt-out-Regime beachtet, nicht automatisch rechtswidrig.
  3. **Sprachfassungsdivergenz (`N1`) und absolutes Transparenzverbot in Art. 13 Abs. 4:**
     EN (*„electronic mail“*), IT (*„posta elettronica“*), NL (*„e-mail“*) und PL (*„poczty
     elektronicznej“*) verwenden den in **Art. 2 Buchst. h** legaldefinierten Begriff der
     elektronischen Post (jede über ein öffentliches Kommunikationsnetz verschickte Text-, Sprach-,
     Ton- oder Bildnachricht, die im Netz oder im Endgerät des Empfängers gespeichert werden kann;
     **ErwG 40** bestätigt ausdrücklich *„elektronische Post, einschließlich SMS“*). SMS, MMS,
     Messenger- und Sprachboxnachrichten fallen daher in **allen** Sprachfassungen unter Art. 13
     Abs. 4 (ebenso wie unter Abs. 1–2). Die echte Sprachdivergenz (`N1`) betrifft hingegen
     **nicht speicherbare Echtzeit-Kommunikation** — insbesondere **menschliche Live-Anrufe und
     Automatenanrufe mit verschleierter Anrufernummer** (sowie Fax): DE („Versendens
     **elektronischer Nachrichten**“), FR (*„messages électroniques“*) und ES (*„mensajes
     electrónicos“*) — gestützt durch **ErwG 43**, der ausdrücklich auch „Anrufernummern“ nennt —
     erfassen auch diese Echtzeit-Anrufe unter Art. 13 Abs. 4, während EN/IT/NL/PL das absolute
     Verbot auf speicherbare elektronische Post i. S. d. Art. 2 Buchst. h beschränken.
     Das Modell bildet diese Divergenz explizit über `LesartArt13Abs4Medium` ab. Innerhalb seines
     Anwendungsbereichs ist Art. 13 Abs. 4 **„auf jeden Fall verboten“** — unüberwindbar durch
     Einwilligung, Soft-Opt-in oder B2B-Status — und wird hier **unmittelbar an
     `EuLawLean.ECommerce.werbeTransparenzKonformArt6`** (Art. 6 RL 2000/31/EG) gekoppelt!
* **Cross-Act-Brücke zur E-Commerce-RL & UGP-RL (`EuLawLean.ECommerce`, `EuLawLean.UGP`):**
  - Art. 13 Abs. 4 ePrivacy-RL verweist unmittelbar auf **Art. 6 RL 2000/31/EG** (sowohl für die
    Nachricht selbst als auch für verlinkte Websites); die Prüfung erfolgt ohne Duplizierung direkt
    über `EuLawLean.ECommerce.werbeTransparenzKonformArt6`.
  - **Anhang I Nr. 26 UGP-RL** (direkt über `EuLawLean.ECommerce.istPerSeUnlauterUgpAnhangINr26`
    wiederverwendet, um Duplizierung zu vermeiden) verbietet per se erst das **„hartnäckige und
    unerwünschte Ansprechen“** (und gilt ausdrücklich „unbeschadet … der Richtlinien 95/46/EG und
    2002/58/EG“). Demgegenüber untersagt **Art. 13 Abs. 1 ePrivacy-RL** bereits eine **einzelne**
    unerbetene Werbe-E-Mail ohne vorherige Einwilligung (ohne Hartnäckigkeitsschwelle!).
  - Über **Art. 3 Abs. 4 UGP-RL** (EuGH *Wind Tre*, C-54/17) verdrängt Art. 13 ePrivacy-RL die
    UGP-RL nur aspektspezifisch bei unvereinbarer zwingender Pflicht ohne Spielraum, sodass
    UGP-Nr. 26 etwa bei hartnäckigem Voice-Telemarketing in einem Opt-out-Mitgliedstaat (Art. 13
    Abs. 3) ergänzend eingreifen kann.
* **Cross-Act-Brücke zur Verbandsklagen-RL (`EuLawLean.Verbandsklagen`, Anhang I Nr. `(10)`):**
  - **Exakter Primärtextbefund (`02020L1828-20260802`):** Die RL 2002/58/EG steht in **Anhang I
    Nr. `(10)`** (nicht Nr. `(15)`, das betrifft RL 2006/114/EG) und ist ausdrücklich auf
    **„Artikel 4 bis 8 und Artikel 13“** beschränkt!
  - Dadurch sind sowohl **Art. 5 Abs. 3 (Cookies und Endgerätezugriff)** als auch **Art. 13
    (Direktwerbung)** und **Art. 6 (Verkehrsdaten)** im unionsrechtlichen Pflicht-Anwendungsbereich
    der Verbandsklagen-RL erfasst — **ausgeklammert** aus Anhang I Nr. `(10)` bleiben dagegen
    **Art. 9 (andere Standortdaten als Verkehrsdaten)**, **Art. 10**, **Art. 11 (automatische
    Anrufweiterschaltung)** und **Art. 12 (öffentliche Teilnehmerverzeichnisse)**!

Modelliert:
* **Art. 13 Abs. 1–6:** Strenges Opt-in (Abs. 1), enges Bestandskunden-Soft-Opt-in mit allen fünf
  kumulativen Voraussetzungen (Abs. 2), Trennung zwischen mitgliedstaatlicher Umsetzungspflicht
  (Gebührenfreiheit, Abs. 3) und individueller Zulässigkeit der Werbemaßnahme, absolutes
  Transparenzverbot mit expliziter Sprachlesart `LesartArt13Abs4Medium` (`N1`) und direkter
  Kopplung an `EuLawLean.ECommerce.werbeTransparenzKonformArt6` (Abs. 4), B2C- vs. B2B-Asymmetrie
  (Abs. 5) sowie breite gerichtliche Klagebefugnis einschl. Diensteanbieter (Abs. 6).
* **Cross-Act-Brücken:** Import und formale Kopplung an `EuLawLean.ECommerce.InformationUndWerbung`
  (Art. 6 RL 2000/31/EG & UGP Anhang I Nr. 26), `EuLawLean.UGP` (Art. 3 Abs. 4) sowie
  `EuLawLean.Verbandsklagen` (Anhang I Nr. `(10)` & Art. 2 Abs. 1).
* **Art. 15a Abs. 1–4:** Sanktionen (anwendbar für den gesamten Verletzungszeitraum auch nach
  nachträglicher Abstellung), Einstellungsanordnung (Abs. 2), Untersuchungsbefugnisse (Abs. 3) und
  grenzübergreifende NRA-Koordinierung (Abs. 4).
* **Art. 16 Abs. 1–2:** Übergangsregelung für vor Inkrafttreten produzierte Verzeichnisausgaben
  und Alt-Teilnehmerdaten einschl. Umkehrsuchfunktionen unter Opt-out-Vorbehalt.
* **Umsetzungsstichtage:** Beidseitige Grenzen für Art. 17 Abs. 1 (`20031030` vs. `20031031`) sowie
  Art. 15a Abs. 1 / Art. 4 Abs. 1 RL 2009/136/EG (`20110525` vs. `20110526`).

Lesarten:
* `LesartArt13Abs4Medium` (`N1`): `.deFrEsElektronischeNachricht` (DE/FR/ES + ErwG 43
  „Anrufernummern“: erfasst neben elektronischer Post i. S. d. Art. 2 Buchst. h auch nicht
  speicherbare Echtzeit-Anrufe — menschliche Live-Anrufe und Automatenanrufe — sowie Fax) vs.
  `.enItNlPlElectronicMail` (EN *„electronic mail“*, IT *„posta elettronica“*, NL *„e-mail“*,
  PL *„poczty elektronicznej“*: Beschränkung auf speicherbare elektronische Post i. S. d. Art. 2
  Buchst. h inkl. E-Mail, SMS, MMS, Messenger und Sprachbox — ohne nicht speicherbare
  Echtzeit-Anrufe und Fax).

Nicht modelliert:
* Konkrete mitgliedstaatliche B2B-Opt-out-Register (Art. 13 Abs. 5, ErwG 45) sowie nationale
  Bußgeldhöhen und Strafrahmen nach Art. 15a Abs. 1.
-/

namespace EuLawLean.ePrivacy

open EuLawLean

/-! ## Wörtliche Zitate (`02002L0058-20091219`, `32002L0058`, `32009L0136`, `02005L0029-20260927`, `02020L1828-20260802`) -/

def art13_1 : Zitat := zitat "02002L0058-20091219" "Art. 13 Abs. 1"
  "Die Verwendung von automatischen Anruf- und Kommunikationssystemen ohne menschlichen Eingriff \
  (automatische Anrufmaschinen), Faxgeräten oder elektronischer Post für die Zwecke der \
  Direktwerbung darf nur bei vorheriger Einwilligung der Teilnehmer oder Nutzer gestattet werden."

def art13_2 : Zitat := zitat "02002L0058-20091219" "Art. 13 Abs. 2"
  "Ungeachtet des Absatzes 1 kann eine natürliche oder juristische Person, wenn sie von ihren \
  Kunden im Zusammenhang mit dem Verkauf eines Produkts oder einer Dienstleistung gemäß der \
  Richtlinie 95/46/EG deren elektronische Kontaktinformationen für elektronische Post erhalten \
  hat, diese zur Direktwerbung für eigene ähnliche Produkte oder Dienstleistungen verwenden, \
  sofern die Kunden klar und deutlich die Möglichkeit erhalten, eine solche Nutzung ihrer \
  elektronischen Kontaktinformationen zum Zeitpunkt ihrer Erhebung und bei jeder Übertragung \
  gebührenfrei und problemlos abzulehnen, wenn der Kunde diese Nutzung nicht von vornherein \
  abgelehnt hat."

def art13_3 : Zitat := zitat "02002L0058-20091219" "Art. 13 Abs. 3"
  "Die Mitgliedstaaten ergreifen geeignete Maßnahmen, um sicherzustellen, dass außer in den in den \
  Absätzen 1 und 2 genannten Fällen unerbetene Nachrichten zum Zwecke der Direktwerbung, die \
  entweder ohne die Einwilligung der betreffenden Teilnehmer oder Nutzer erfolgen oder an \
  Teilnehmer oder Nutzer gerichtet sind, die keine solchen Nachrichten erhalten möchten, nicht \
  gestattet sind; welche dieser Optionen gewählt wird, wird im innerstaatlichen Recht geregelt, \
  wobei berücksichtigt wird, dass beide Optionen für den Teilnehmer oder Nutzer gebührenfrei sein \
  müssen."

def art13_4 : Zitat := zitat "02002L0058-20091219" "Art. 13 Abs. 4"
  "Auf jeden Fall verboten ist die Praxis des Versendens elektronischer Nachrichten zu Zwecken der \
  Direktwerbung, bei der die Identität des Absenders, in dessen Auftrag die Nachricht übermittelt \
  wird, verschleiert oder verheimlicht wird, bei der gegen Artikel 6 der Richtlinie 2000/31/EG \
  verstoßen wird oder bei der keine gültige Adresse vorhanden ist, an die der Empfänger eine \
  Aufforderung zur Einstellung solcher Nachrichten richten kann, oder in denen der Empfänger \
  aufgefordert wird, Websites zu besuchen, die gegen den genannten Artikel verstoßen."

def art13_5 : Zitat := zitat "02002L0058-20091219" "Art. 13 Abs. 5"
  "Die Absätze 1 und 3 gelten für Teilnehmer, die natürliche Personen sind. Die Mitgliedstaaten \
  stellen im Rahmen des Gemeinschaftsrechts und der geltenden nationalen Rechtsvorschriften \
  außerdem sicher, dass die berechtigten Interessen anderer Teilnehmer als natürlicher Personen \
  in Bezug auf unerbetene Nachrichten ausreichend geschützt werden."

def art13_6 : Zitat := zitat "02002L0058-20091219" "Art. 13 Abs. 6"
  "Unbeschadet etwaiger Verwaltungsvorschriften, die unter anderem gemäß Artikel 15a Absatz 2 \
  erlassen werden können, stellen die Mitgliedstaaten sicher, dass natürliche oder juristische \
  Personen, die durch Verstöße gegen die aufgrund dieses Artikels erlassenen nationalen \
  Vorschriften beeinträchtigt werden und somit ein berechtigtes Interesse an der Einstellung oder \
  dem Verbot solcher Verstöße haben, einschließlich der Anbieter elektronischer \
  Kommunikationsdienste, die ihre berechtigten Geschäftsinteressen schützen wollen, gegen solche \
  Verstöße gerichtlich vorgehen können."

def art15a_1 : Zitat := zitat "02002L0058-20091219" "Art. 15a Abs. 1"
  "Die Mitgliedstaaten legen fest, welche Sanktionen, gegebenenfalls einschließlich strafrechtlicher \
  Sanktionen, bei einem Verstoß gegen die innerstaatlichen Vorschriften zur Umsetzung dieser \
  Richtlinie zu verhängen sind, und treffen die zu deren Durchsetzung erforderlichen Maßnahmen. Die \
  vorgesehenen Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein und können für \
  den gesamten Zeitraum einer Verletzung angewendet werden, auch wenn die Verletzung in der Folge \
  abgestellt wurde. Die Mitgliedstaaten teilen der Kommission diese Vorschriften bis zum 25. Mai \
  2011 mit und melden ihr unverzüglich etwaige spätere Änderungen, die diese Vorschriften \
  betreffen."

def art15a_2_3 : Zitat := zitat "02002L0058-20091219" "Art. 15a Abs. 2–3"
  "Unbeschadet etwaiger gerichtlicher Rechtsbehelfe stellen die Mitgliedstaaten sicher, dass die \
  zuständige nationale Behörde und gegebenenfalls andere nationale Stellen befugt sind, die \
  Einstellung der in Absatz 1 genannten Verstöße anzuordnen. (3) Die Mitgliedstaaten stellen \
  sicher, dass die zuständigen nationalen Regulierungsbehörden und gegebenenfalls andere nationale \
  Stellen über die erforderlichen Untersuchungsbefugnisse und Mittel verfügen, einschließlich der \
  Befugnis, sämtliche zweckdienliche Informationen zu erlangen, die sie benötigen, um die Einhaltung \
  der gemäß dieser Richtlinie erlassenen innerstaatlichen Rechtsvorschriften zu überwachen und \
  durchzusetzen."

def art15a_4 : Zitat := zitat "02002L0058-20091219" "Art. 15a Abs. 4"
  "Die nationalen Regulierungsbehörden übermitteln der Kommission rechtzeitig vor dem Erlass \
  solcher Maßnahmen eine Zusammenfassung der Gründe für ein Tätigwerden, der geplanten Maßnahmen \
  und der vorgeschlagenen Vorgehensweise."

def art16_1_2 : Zitat := zitat "02002L0058-20091219" "Art. 16 Abs. 1–2"
  "Artikel 12 gilt nicht für Ausgaben von Teilnehmerverzeichnissen, die vor dem Inkrafttreten der \
  nach dieser Richtlinie erlassenen innerstaatlichen Vorschriften bereits in gedruckter oder in \
  netzunabhängiger elektronischer Form produziert oder in Verkehr gebracht wurden. (2) Sind die \
  personenbezogenen Daten von Teilnehmern von Festnetz- oder Mobil-Sprachtelefondiensten in ein \
  öffentliches Teilnehmerverzeichnis gemäß der Richtlinie 95/46/EG und gemäß Artikel 11 der \
  Richtlinie 97/66/EG aufgenommen worden, bevor die nach der vorliegenden Richtlinie erlassenen \
  innerstaatlichen Rechtsvorschriften in Kraft treten, so können die personenbezogenen Daten dieser \
  Teilnehmer in der gedruckten oder elektronischen Fassung, einschließlich Fassungen mit \
  Umkehrsuchfunktionen, in diesem öffentlichen Verzeichnis verbleiben, sofern die Teilnehmer nach \
  Erhalt vollständiger Informationen über die Zwecke und Möglichkeiten gemäß Artikel 12 nicht etwas \
  anderes wünschen."

def rl2009_136_art4_1 : Zitat := zitat "32009L0136" "Art. 4 Abs. 1"
  "Die Mitgliedstaaten erlassen und veröffentlichen bis zum 25. Mai 2011 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie teilen der \
  Kommission unverzüglich den Wortlaut dieser Vorschriften mit."

def erwg40_sms : Zitat := zitat "32002L0058" "ErwG 40"
  "Es sollten Vorkehrungen getroffen werden, um die Teilnehmer gegen die Verletzung ihrer \
  Privatsphäre durch unerbetene Nachrichten für Zwecke der Direktwerbung, insbesondere durch \
  automatische Anrufsysteme, Faxgeräte und elektronische Post, einschließlich SMS, zu schützen."

def erwg42_sprachtelefon : Zitat := zitat "32002L0058" "ErwG 42"
  "Sonstige Formen der Direktwerbung, die für den Absender kostspieliger sind und für die \
  Teilnehmer und Nutzer keine finanziellen Kosten mit sich bringen, wie Sprach-Telefonanrufe \
  zwischen Einzelpersonen, können die Beibehaltung eines Systems rechtfertigen, bei dem die \
  Teilnehmer oder Nutzer die Möglichkeit erhalten, zu erklären, dass sie solche Anrufe nicht \
  erhalten möchten."

def erwg43_anrufernummern : Zitat := zitat "32002L0058" "ErwG 43"
  "Zur Erleichterung der wirksamen Durchsetzung der Gemeinschaftsvorschriften für unerbetene \
  Nachrichten zum Zweck der Direktwerbung ist es notwendig, die Verwendung falscher Identitäten \
  oder falscher Absenderadressen oder Anrufernummern beim Versand unerbetener Nachrichten zum \
  Zweck der Direktwerbung zu untersagen."

def erwg45_optOutRegister : Zitat := zitat "32002L0058" "ErwG 45"
  "Errichten die Mitgliedstaaten ein Register der juristischen Personen - großenteils \
  gewerbetreibende Nutzer -, die derartige Nachrichten nicht erhalten möchten (\"opt-out \
  Register\"), so gilt Artikel 7 der Richtlinie 2000/31/EG des Europäischen Parlaments und des \
  Rates vom 8. Juni 2000 über bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, \
  insbesondere des elektronischen Geschäftsverkehrs, im Binnenmarkt (\"Richtlinie über den \
  elektronischen Geschäftsverkehr\")(6) in vollem Umfang."

/-- Ergänzendes Zitat zur Unbeschadet-Klausel des Anhang I Nr. 26 UGP-RL (der Tatbestandssatz 1
    ist bereits in `EuLawLean.ECommerce.ugp_anhangI_nr26` wörtlich zitiert und formalisiert). -/
def ugp_anhangI_nr26_unbeschadet_eprivacy : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 26 Satz 2"
  "Dies gilt unbeschadet des Artikels 10 der Richtlinie 97/7/EG sowie der Richtlinien 95/46/EG ( \
  12 ) und 2002/58/EG."

def verbandsklagen_anhangI_nr10 : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (10)"
  "(10) Richtlinie 2002/58/EG des Europäischen Parlaments und des Rates vom 12. Juli 2002 über die \
  Verarbeitung personenbezogener Daten und den Schutz der Privatsphäre in der elektronischen \
  Kommunikation (Datenschutzrichtlinie für elektronische Kommunikation) (ABl. L 201 vom 31.7.2002, \
  S. 37): Artikel 4 bis 8 und Artikel 13."

/-! ## Art. 13: Unerbetene Nachrichten / Direktwerbung -/

/-- Kommunikationskanal einer Direktwerbungsmaßnahme nach Art. 13 Abs. 1–4. -/
inductive KommunikationskanalArt13 where
  /-- Abs. 1: Automatische Anruf- und Kommunikationssysteme ohne menschlichen Eingriff (nicht
      speicherbare Echtzeit-Automatenanrufe; unterliegt bei Art. 13 Abs. 4 der Sprachdivergenz `N1`). -/
  | automatischeAnrufmaschine
  /-- Abs. 1: Faxgerät (unterliegt bei Art. 13 Abs. 4 der Sprachdivergenz `N1`). -/
  | faxgeraet
  /-- Abs. 1, 2 und 4: Klassische E-Mail als elektronische Post i. S. d. Art. 2 Buchst. h
      (unterliegt in **allen** Sprachfassungen Art. 13 Abs. 4). -/
  | elektronischePost
  /-- Abs. 1, 2 und 4: Speicherbare Kurznachrichten, MMS, Messenger- und Sprachboxnachrichten —
      fallen als Text-, Sprach-, Ton- oder Bildnachrichten nach **Art. 2 Buchst. h** und **ErwG 40**
      (*„e-mails, including SMS messages“*) in **allen** Sprachfassungen unter „elektronische Post“
      (*„electronic mail“*) und damit einheitlich sowohl unter Abs. 1–2 als auch unter **Art. 13
      Abs. 4**! -/
  | smsMmsMessenger
  /-- Abs. 3: Nicht speicherbare sonstige Echtzeit-Direktwerbung, insbesondere menschliche
      Live-Werbeanrufe (ErwG 42, ErwG 43 „Anrufernummern“; unterliegt bei Art. 13 Abs. 4 der
      Sprachdivergenz `N1`). -/
  | sonstigeDirektwerbung
deriving DecidableEq, Repr

/-- **Sprachfassungsdivergenz (`N1`) zu Art. 13 Abs. 4 (Medium):**
    * `.deFrEsElektronischeNachricht`: DE („Versendens **elektronischer Nachrichten**“), FR
      (*„messages électroniques“*) und ES (*„mensajes electrónicos“*) — erfasst neben elektronischer
      Post i. S. d. Art. 2 Buchst. h (E-Mail, SMS, MMS, Messenger, Sprachbox) auch **nicht
      speicherbare Echtzeit-Kommunikation**, insbesondere menschliche Live-Anrufe und
      Automatenanrufe mit verschleierter Anrufernummer (gestützt durch **ErwG 43**, der ausdrücklich
      „Anrufernummern“ nennt) sowie Fax.
    * `.enItNlPlElectronicMail`: EN (*„electronic mail“*), IT (*„posta elettronica“*), NL
      (*„e-mail“*) und PL (*„poczty elektronicznej“*) — beschränkt das absolute Verbot des Art. 13
      Abs. 4 auf den legaldefinierten Begriff der elektronischen Post nach **Art. 2 Buchst. h**
      (E-Mail sowie SMS, MMS, Messenger und Sprachbox nach ErwG 40), klammert aber nicht
      speicherbare Echtzeit-Anrufe (menschliche Live-Anrufe und Automatenanrufe) sowie Fax aus. -/
inductive LesartArt13Abs4Medium where
  | deFrEsElektronischeNachricht
  | enItNlPlElectronicMail
deriving DecidableEq, Repr

/-- Prüft, ob das absolute Verbot des **Art. 13 Abs. 4** unter der gewählten Sprachlesart
    (`LesartArt13Abs4Medium`) auf den jeweiligen Kommunikationskanal anwendbar ist.
    Speicherbare elektronische Post i. S. d. Art. 2 Buchst. h (E-Mail sowie SMS, MMS, Messenger und
    Sprachbox gem. ErwG 40) ist in **beiden** Lesarten erfasst; die Sprachdivergenz (`N1`) greift
    bei nicht speicherbaren Echtzeit-Anrufen (Live- und Automatenanrufe) sowie Fax. -/
def art13Abs4GiltFuerKanal (lesart : LesartArt13Abs4Medium) : KommunikationskanalArt13 → Bool
  | .elektronischePost | .smsMmsMessenger => true
  | .automatischeAnrufmaschine
  | .faxgeraet
  | .sonstigeDirektwerbung =>
    match lesart with
    | .deFrEsElektronischeNachricht => true
    | .enItNlPlElectronicMail => false

/-- Mitgliedstaatliche Regelungsoption nach Art. 13 Abs. 3 für sonstige Direktwerbung (expliziter
    Parameter ohne stillschweigenden Default). -/
inductive MitgliedstaatRegimeArt13Abs3 where
  /-- Strenges Einwilligungsmodell (Opt-in). -/
  | optIn
  /-- Widerspruchsmodell (Opt-out). -/
  | optOut
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3 (Mitgliedstaatspflicht): Prüft die unionsrechtskonforme Umsetzung des Art. 13
    Abs. 3 durch den **Mitgliedstaat** — getrennt von der individuellen Rechtmäßigkeit eines
    einzelnen Werbenden! Beide mitgliedstaatlichen Optionen (Opt-in und Opt-out-Register) müssen
    für den Teilnehmer oder Nutzer zwingend **gebührenfrei** sein. -/
structure MitgliedstaatUmsetzungLageArt13Abs3 where
  regime : MitgliedstaatRegimeArt13Abs3
  /-- Ist die vom Mitgliedstaat gewählte Option (insb. Eintragung in ein Opt-out-Register) für
      den Teilnehmer oder Nutzer gebührenfrei? -/
  optionFuerTeilnehmerGebuehrenfrei : Bool
  /-- Hat der Mitgliedstaat geeignete Maßnahmen zur wirksamen Durchsetzung ergriffen? -/
  geeigneteMassnahmenErgriffen : Option Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3: Hat der **Mitgliedstaat** seine Umsetzungspflicht (einschließlich
    Gebührenfreiheit für Teilnehmer/Nutzer) erfüllt? Ein mitgliedstaatliches Umsetzungsdefizit
    macht den einzelnen Werbenden, der das nationale Opt-out-Register beachtet, nicht automatisch
    rechtswidrig (saubere Trennung zwischen MS-Umsetzungspflicht und Individualpflicht). -/
def mitgliedstaatUmsetzungKonformArt13Abs3 (m : MitgliedstaatUmsetzungLageArt13Abs3) : Ergebnis :=
  if !m.optionFuerTeilnehmerGebuehrenfrei then .nein
  else optionBoolZuErgebnis m.geeigneteMassnahmenErgriffen

/-- Art. 13 Abs. 2: Alle fünf kumulativen Voraussetzungen der Bestandskundenausnahme (Soft-Opt-in)
    für elektronische Post. -/
structure BestandskundenSoftOptInArt13Abs2 where
  /-- Elektronische Kontaktinformationen wurden von eigenem Kunden im Zusammenhang mit dem Verkauf
      eines Produkts oder einer Dienstleistung gemäß Datenschutzrecht (RL 95/46/EG → DSGVO) erhalten. -/
  imZusammenhangMitVerkaufRechtmaessigErhalten : Option Bool
  /-- Direktwerbung betrifft ausschließlich **eigene ähnliche** Produkte oder Dienstleistungen. -/
  eigeneAehnlicheProdukteOderDienste : Option Bool
  /-- Klare, deutliche, gebührenfreie und problemlose Ablehnungsmöglichkeit bei der Erhebung. -/
  ablehnungBeiErhebungKlarUndGebuehrenfrei : Bool
  /-- Klare, deutliche, gebührenfreie und problemlose Ablehnungsmöglichkeit bei jeder Übertragung. -/
  ablehnungBeiJederUebertragungKlarUndGebuehrenfrei : Bool
  /-- Der Kunde hat dieser Nutzung nicht von vornherein (oder später) widersprochen. -/
  kundeHatNichtAbgelehnt : Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 2: Sind sämtliche Voraussetzungen der Bestandskundenausnahme erfüllt?
    (Gilt ausschließlich für elektronische Post i. S. d. Art. 2 Buchst. h, niemals für Fax oder
    automatische Anrufmaschinen!) -/
def softOptInErfuelltArt13Abs2 (s : BestandskundenSoftOptInArt13Abs2) : Ergebnis :=
  if !s.ablehnungBeiErhebungKlarUndGebuehrenfrei ||
     !s.ablehnungBeiJederUebertragungKlarUndGebuehrenfrei ||
     !s.kundeHatNichtAbgelehnt then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis s.imZusammenhangMitVerkaufRechtmaessigErhalten)
      (optionBoolZuErgebnis s.eigeneAehnlicheProdukteOderDienste)

/-- Art. 13 Abs. 4: Absolute Verbotsmerkmale beim Versand elektronischer Direktwerbung („Auf jeden
    Fall verboten“ — unüberwindbar durch Einwilligung, Soft-Opt-in oder B2B-Status!).
    Die beiden Verweise auf **Art. 6 RL 2000/31/EG** sind unmittelbar an
    `EuLawLean.ECommerce.werbeTransparenzKonformArt6` gekoppelt. -/
structure AbsenderTransparenzArt13Abs4 where
  /-- Identität des Absenders, in dessen Auftrag die Nachricht übermittelt wird, wird verschleiert
      oder verheimlicht. -/
  absenderIdentitaetVerschleiertOderVerheimlicht : Bool
  /-- Direkte Cross-Act-Kopplung zu **Art. 6 RL 2000/31/EG** für die Nachricht selbst
      (`none` = keine kommerzielle Kommunikation eines Dienstes der Informationsgesellschaft). -/
  nachrichtArt6ECommerce : Option EuLawLean.ECommerce.WerbeTransparenzLageArt6
  /-- Keine gültige Adresse vorhanden, an die eine Einstellungsaufforderung gerichtet werden kann. -/
  keineGueltigeAbmeldeadresse : Bool
  /-- Direkte Cross-Act-Kopplung zu **Art. 6 RL 2000/31/EG** für eine Website, zu deren Besuch die
      Nachricht auffordert (`none` = keine Website-Aufforderung). -/
  verlinkteWebsiteArt6ECommerce : Option EuLawLean.ECommerce.WerbeTransparenzLageArt6
deriving DecidableEq, Repr

/-- Hilfsfunktion: Prüft über `EuLawLean.ECommerce.werbeTransparenzKonformArt6`, ob ein Verstoß
    gegen Art. 6 RL 2000/31/EG vorliegt (`.ja` = Verstoß, `.nein` = konform/kein Art.-6-Fall,
    `.offen` = ungeklärt). -/
def verstossGegenArt6ECommerce (lage : Option EuLawLean.ECommerce.WerbeTransparenzLageArt6) :
    Ergebnis :=
  match lage with
  | none => .nein
  | some w => ergebnisNicht (EuLawLean.ECommerce.werbeTransparenzKonformArt6 w)

/-- Art. 13 Abs. 4: Liegt ein materieller Verstoß gegen Art. 13 Abs. 4 vor (`.ja` = Verstoß,
    `.nein` = kein Verstoß, `.offen` = Art.-6-E-Commerce-Prüfung offen)? -/
def verstossGegenArt13Abs4 (a : AbsenderTransparenzArt13Abs4) : Ergebnis :=
  if a.absenderIdentitaetVerschleiertOderVerheimlicht || a.keineGueltigeAbmeldeadresse then .ja
  else
    ergebnisOder
      (verstossGegenArt6ECommerce a.nachrichtArt6ECommerce)
      (verstossGegenArt6ECommerce a.verlinkteWebsiteArt6ECommerce)

/-- Art. 13 Abs. 4 unter Berücksichtigung der Sprachfassungsdivergenz (`LesartArt13Abs4Medium`):
    Greift Art. 13 Abs. 4 für den Kanal und liegt ein Verstoß vor? -/
def verstossGegenArt13Abs4MitLesart (lesart : LesartArt13Abs4Medium)
    (kanal : KommunikationskanalArt13) (a : AbsenderTransparenzArt13Abs4) : Ergebnis :=
  if art13Abs4GiltFuerKanal lesart kanal then verstossGegenArt13Abs4 a else .nein

/-- Art. 13 Abs. 1–5: Gesamtsachverhalt einer individuellen Direktwerbungsmaßnahme.
    (Hinweis: Die mitgliedstaatliche Umsetzungspflicht zur Gebührenfreiheit nach Art. 13 Abs. 3
    wird gesondert in `mitgliedstaatUmsetzungKonformArt13Abs3` geprüft.) -/
structure DirektwerbungLageArt13 where
  kanal : KommunikationskanalArt13
  empfaengerArt : TeilnehmerArt
  /-- Vorherige Einwilligung des Teilnehmers oder Nutzers (Abs. 1 und Abs. 3 Opt-in). -/
  vorherigeEinwilligung : Option EinwilligungsLage
  /-- Bestandskunden-Soft-Opt-in nach Abs. 2 (nur relevant für elektronische Post i. S. d. Art. 2
      Buchst. h). -/
  softOptInAbs2 : Option BestandskundenSoftOptInArt13Abs2
  /-- Mitgliedstaatliche Wahl nach Abs. 3 (nur relevant für `sonstigeDirektwerbung`). -/
  msRegimeAbs3 : MitgliedstaatRegimeArt13Abs3
  /-- Hat der Teilnehmer oder Nutzer im Opt-out-System erklärt, keine solchen Nachrichten erhalten
      zu wollen (Abs. 3 Alt. 2)? -/
  empfaengerHatOptOutErklaert : Bool
  /-- Abs.-4-Transparenzprüfung (einschl. direkter Kopplung an Art. 6 RL 2000/31/EG). -/
  transparenzAbs4 : AbsenderTransparenzArt13Abs4
deriving DecidableEq, Repr

/-- Art. 13 Abs. 1–5: Ist die individuelle Direktwerbungsmaßnahme unter der gewählten Sprachlesart
    zu Art. 13 Abs. 4 (`LesartArt13Abs4Medium`) nach den harmonisierten Vorgaben des Art. 13
    zulässig?
    * Bei Verstoß gegen **Art. 13 Abs. 4** (sofern der Kanal unter `lesart` erfasst ist): stets
      `.nein` (unabhängig von Einwilligung, Soft-Opt-in oder juristischer Person!).
    * Bei **juristischen Personen** (Art. 13 Abs. 5): außerhalb eines einschlägigen Abs.-4-Verbots
      kein unionsweites Opt-in — hängt vom mitgliedstaatlichen Schutzregime ab (`.offen`).
    * Bei **natürlichen Personen**:
      - Automatische Anrufmaschinen und Fax: strenges Opt-in nach Abs. 1.
      - Elektronische Post (E-Mail sowie SMS/Messenger nach ErwG 40): Opt-in (Abs. 1) ODER
        kumulatives Soft-Opt-in (Abs. 2).
      - Sonstige Direktwerbung (z. B. menschliche Werbeanrufe): je nach `msRegimeAbs3` Opt-in oder
        Opt-out (ein mitgliedstaatliches Gebührenfreiheitsdefizit wird getrennt in
        `mitgliedstaatUmsetzungKonformArt13Abs3` erfasst und belastet den normtreuen Werbenden
        nicht). -/
def direktwerbungZulaessigArt13 (lesart : LesartArt13Abs4Medium) (d : DirektwerbungLageArt13) :
    Ergebnis :=
  let abs4Verstoss : Ergebnis :=
    verstossGegenArt13Abs4MitLesart lesart d.kanal d.transparenzAbs4
  let abs4Ok : Ergebnis := ergebnisNicht abs4Verstoss
  let basis : Ergebnis :=
    match d.empfaengerArt with
    | .juristischePerson => .offen
    | .natuerlichePerson =>
      let einw : Ergebnis :=
        match d.vorherigeEinwilligung with
        | none => .nein
        | some e => einwilligungWirksam e
      match d.kanal with
      | .automatischeAnrufmaschine | .faxgeraet => einw
      | .elektronischePost | .smsMmsMessenger =>
        let soft : Ergebnis :=
          match d.softOptInAbs2 with
          | none => .nein
          | some s => softOptInErfuelltArt13Abs2 s
        ergebnisOder einw soft
      | .sonstigeDirektwerbung =>
        match d.msRegimeAbs3 with
        | .optIn => einw
        | .optOut => if d.empfaengerHatOptOutErklaert then .nein else .ja
  ergebnisUnd abs4Ok basis

/-- Art. 13 Abs. 6: Gerichtliche Klagebefugnis gegen Verstöße gegen nationale Art.-13-Vorschriften.
    Erfasst jede beeinträchtigte natürliche oder juristische Person mit berechtigtem Interesse an
    Einstellung oder Verbot — ausdrücklich einschließlich Anbietern elektronischer
    Kommunikationsdienste (z. B. E-Mail-Provider gegen Spam-Versender). -/
def klagebefugnisArt13Abs6 (durchArt13VerstossBeeintraechtigt : Option Bool)
    (berechtigtesInteresseAnEinstellungOderVerbot : Option Bool) : Ergebnis :=
  ergebnisUnd
    (optionBoolZuErgebnis durchArt13VerstossBeeintraechtigt)
    (optionBoolZuErgebnis berechtigtesInteresseAnEinstellungOderVerbot)

/-! ## Cross-Act-Brücke 1: E-Commerce-RL Art. 6 & UGP-RL Anhang I Nr. 26 / Art. 3 Abs. 4

Hinweis zur Vermeidung von Duplizierung: Die Tatbestandsprüfung zu **Art. 6 RL 2000/31/EG**
(`EuLawLean.ECommerce.werbeTransparenzKonformArt6`) und zu **Anhang I Nr. 26 UGP-RL**
(`EuLawLean.ECommerce.istPerSeUnlauterUgpAnhangINr26`) wird direkt aus
`EuLawLean.ECommerce.InformationUndWerbung` wiederverwendet und hier ohne Neudefinition mit
Art. 13 ePrivacy-RL sowie `EuLawLean.UGP.ugpAnwendbarArt3` gekoppelt. -/

/-! ## Cross-Act-Brücke 2: Verbandsklagen-RL Anhang I Nr. `(10)` (`EuLawLean.Verbandsklagen`) -/

/-- Einzelne materielle Schutzartikel der ePrivacy-RL zur genauen Abbildung von **Anhang I Nr. `(10)`
    RL (EU) 2020/1828** (`02020L1828-20260802`: „Artikel 4 bis 8 und Artikel 13“). -/
inductive EPrivacyArtikelFuerRAD where
  | art4SicherheitUndMeldung
  | art5VertraulichkeitUndCookies
  | art6Verkehrsdaten
  | art7Einzelgebuehrennachweis
  | art8Rufnummernanzeige
  | art9AndereStandortdaten
  | art10AusnahmenNotrufFangschaltung
  | art11AutomatischeAnrufweiterschaltung
  | art12Teilnehmerverzeichnisse
  | art13UnerbeteneNachrichtenDirektwerbung
deriving DecidableEq, Repr

/-- **Exakte Abbildung von Anhang I Nr. `(10)` RL (EU) 2020/1828 (`02020L1828-20260802`):**
    Erfasst sind ausdrücklich **Artikel 4 bis 8 und Artikel 13** — nicht jedoch **Artikel 9
    (Standortdaten)**, **Artikel 10**, **Artikel 11 (automatische Anrufweiterschaltung)** und
    **Artikel 12 (Teilnehmerverzeichnisse)**! -/
def inVerbandsklagenAnhangINr10 : EPrivacyArtikelFuerRAD → Bool
  | .art4SicherheitUndMeldung => true
  | .art5VertraulichkeitUndCookies => true
  | .art6Verkehrsdaten => true
  | .art7Einzelgebuehrennachweis => true
  | .art8Rufnummernanzeige => true
  | .art13UnerbeteneNachrichtenDirektwerbung => true
  | .art9AndereStandortdaten => false
  | .art10AusnahmenNotrufFangschaltung => false
  | .art11AutomatischeAnrufweiterschaltung => false
  | .art12Teilnehmerverzeichnisse => false

/-- Koppelt einen Verstoß gegen einen bestimmten ePrivacy-Artikel direkt an
    `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2` (Art. 2 Abs. 1 i. V. m. Anhang I
    Nr. `(10)` RL (EU) 2020/1828). -/
def verbandsklageEroeffnetFuerEPrivacyArtikel (art : EPrivacyArtikelFuerRAD)
    (verstossDurchUnternehmer kollektivinteressenVerbraucher : Option Bool)
    (zeitstatus : EuLawLean.Verbandsklagen.VerstossZeitstatus := .fortdauernd) : Ergebnis :=
  EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
    { verstossDurchUnternehmer := verstossDurchUnternehmer,
      normInAnhangI := inVerbandsklagenAnhangINr10 art,
      kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucher,
      zeitstatus := zeitstatus,
      nationaleAusdehnungErwG18 := false }

/-! ## Art. 15a (Durchsetzung/Sanktionen), Art. 16 (Übergangsrecht) und Umsetzungsstichtag 25. 5. 2011 -/

/-- Stichtag für die Umsetzung der Änderungs-RL 2009/136/EG (Art. 4 Abs. 1) und die Mitteilung der
    Sanktionsvorschriften nach Art. 15a Abs. 1 RL 2002/58/EG: **bis zum 25. Mai 2011** (`≤ 20110525`). -/
def stichtagUmsetzungRL2009_136 : DatumZahl := 20110525

/-- Art. 15a Abs. 1 Satz 3 & Art. 4 Abs. 1 RL 2009/136/EG: Fristgerechte Umsetzung bzw. Mitteilung
    bis einschließlich 25. Mai 2011? -/
def umsetzungRL2009_136Fristgerecht (datum : DatumZahl) : Bool :=
  datum ≤ stichtagUmsetzungRL2009_136

/-- Art. 15a Abs. 1 Satz 2: Sanktionen können für den gesamten Zeitraum einer Verletzung verhängt
    werden, **auch wenn die Verletzung in der Folge abgestellt wurde**! -/
structure SanktionsPruefungArt15a where
  verstossGegenNationaleUmsetzung : Option Bool
  verstossNachtraeglichAbgestellt : Bool
  sanktionWirksamVerhaeltnismaessigAbschreckend : Option Bool
deriving DecidableEq, Repr

/-- Art. 15a Abs. 1: Ist eine Sanktionierung nach Art. 15a Abs. 1 unionsrechtlich zulässig?
    Nachträgliches Abstellen des Verstoßes (`verstossNachtraeglichAbgestellt = true`) hindert die
    Sanktionierung für den Verletzungszeitraum ausdrücklich nicht! -/
def sanktionZulaessigArt15a (s : SanktionsPruefungArt15a) : Ergebnis :=
  ergebnisUnd
    (optionBoolZuErgebnis s.verstossGegenNationaleUmsetzung)
    (optionBoolZuErgebnis s.sanktionWirksamVerhaeltnismaessigAbschreckend)

/-- Art. 16 Abs. 1–2: Übergangsregelung für Alt-Teilnehmerverzeichnisse und Alt-Einträge. -/
inductive AltverzeichnisKonstellationArt16 where
  /-- Abs. 1: Bereits vor Inkrafttreten der Umsetzung produzierte oder in Verkehr gebrachte
      gedruckte oder netzunabhängige elektronische Verzeichnisausgaben (vollständig von Art. 12
      ausgenommen). -/
  | vorInkrafttretenProduzierteAusgabeAbs1
  /-- Abs. 2: Alt-Einträge von Festnetz- oder Mobil-Sprachtelefonteilnehmern (nach RL 95/46/EG
      und Art. 11 RL 97/66/EG aufgenommen) inkl. Umkehrsuchfunktionen: Verbleib zulässig, sofern
      vollständig nach Art. 12 informiert und kein Widerspruch (Opt-out). -/
  | altEintragSprachtelefonAbs2 (vollstaendigNachArt12Informiert : Bool)
      (teilnehmerWuenschtAnderesOptOut : Bool)
  /-- Neu-Aufnahme nach Inkrafttreten der Umsetzung (fällt voll unter Art. 12). -/
  | neuaufnahmeNachInkrafttreten
deriving DecidableEq, Repr

/-- Art. 16 Abs. 1–2: Greift die Übergangs-Bestandsschutzregel des Art. 16 zugunsten des
    Verzeichnisverbleibs ohne erneutes Art.-12-Opt-in? -/
def uebergangsBestandsschutzArt16 : AltverzeichnisKonstellationArt16 → Bool
  | .vorInkrafttretenProduzierteAusgabeAbs1 => true
  | .altEintragSprachtelefonAbs2 informiert optOut => informiert && !optOut
  | .neuaufnahmeNachInkrafttreten => false

/-! ## Schwellen-, Grenz-, Sprachdivergenz-, Asymmetrie- und Cross-Act-Sätze -/

/-- Beidseitige Umsetzungsstichtagsgrenzen: **vor dem 31. 10. 2003** (Art. 17 Abs. 1: streng `<`)
    vs. **bis zum 25. 5. 2011** (Art. 15a Abs. 1 / Art. 4 Abs. 1 RL 2009/136/EG: `≤`). -/
theorem umsetzungsstichtage_2003_und_2011_beidseitig :
    umsetzungFristgerechtArt17Abs1 20031030 = true ∧
    umsetzungFristgerechtArt17Abs1 20031031 = false ∧
    umsetzungRL2009_136Fristgerecht 20110525 = true ∧
    umsetzungRL2009_136Fristgerecht 20110526 = false := by
  decide

/-- **Struktursatz zu Art. 13 Abs. 4 („Auf jeden Fall verboten“):**
    Gilt Art. 13 Abs. 4 unter der gewählten Lesart für den Kanal und liegt ein Verstoß gegen
    Art. 13 Abs. 4 vor (z. B. verschleierte Absenderidentität, fehlende Abmeldeadresse oder
    Art.-6-RL-2000/31/EG-Verstoß), ist die Nachricht **ausnahmslos verboten** (`.nein`) — selbst
    bei gültiger Einwilligung, bei erfülltem Soft-Opt-in und sogar gegenüber **juristischen
    Personen**! -/
theorem art13_4_ueberschreibt_einwilligung_softoptin_und_b2b
    (lesart : LesartArt13Abs4Medium) (d : DirektwerbungLageArt13)
    (hGilt : art13Abs4GiltFuerKanal lesart d.kanal = true)
    (hVerstoss : verstossGegenArt13Abs4 d.transparenzAbs4 = .ja) :
    direktwerbungZulaessigArt13 lesart d = .nein := by
  simp [direktwerbungZulaessigArt13, verstossGegenArt13Abs4MitLesart, hGilt, hVerstoss,
        ergebnisNicht, ergebnisUnd]

/-- **Befund `N1` (`B1`-Divergenzsatz zu Art. 13 Abs. 4 — DE/FR/ES „elektronische Nachrichten“ +
    ErwG 43 „Anrufernummern“ vs. EN/IT/NL/PL *„electronic mail“* / *„e-mail“*):**
    Während speicherbare elektronische Post i. S. d. Art. 2 Buchst. h (E-Mail sowie SMS, MMS,
    Messenger und Sprachbox nach ErwG 40) in **allen** Sprachfassungen unter Art. 13 Abs. 4 fällt,
    divergieren beide Sprachfassungen bei **nicht speicherbaren Echtzeit-Anrufen** (menschliche
    Live-Anrufe und Automatenanrufe mit verschleierter Anrufernummer nach ErwG 43) unmittelbar im
    Ergebnis:
    1. **Menschlicher Live-Werbeanruf ohne Einwilligung im Opt-out-MS mit verschleierter
       Anrufernummer:** DE/FR/ES verbieten zwingend über Art. 13 Abs. 4 (`.nein`), während
       EN/IT/NL/PL Art. 13 Abs. 4 nicht anwenden und den Anruf zulassen (`.ja`).
    2. **Menschlicher Live-Werbeanruf an juristische Person (B2B, Art. 13 Abs. 5) mit verschleierter
       Anrufernummer:** DE/FR/ES `.nein` vs. EN/IT/NL/PL `.offen`.
    3. **Automatenanruf (automatische Anrufmaschine) mit vorheriger Einwilligung bzw. im B2B-Verkehr
       mit verschleierter Anrufernummer:** DE/FR/ES `.nein` vs. EN/IT/NL/PL `.ja` (B2C mit
       Einwilligung) bzw. `.offen` (B2B).
    4. **Direkter Art.-13-Abs.-4-Tatbestand (`verstossGegenArt13Abs4MitLesart`) bei Live- und
       Automatenanrufen:** `.ja` unter DE/FR/ES vs. `.nein` unter EN/IT/NL/PL.
    5. **Konsistenzkontrolle für SMS mit Bestandskundenregel (Art. 13 Abs. 2) und verschleiertem
       Absender:** Da SMS nach Art. 2 Buchst. h und ErwG 40 in allen Sprachfassungen „electronic
       mail“ sind, liefern **beide** Lesarten einheitlich `.nein`! -/
theorem art13_4_sprachdivergenz_n1_elektronische_nachricht_vs_email :
    let verschleiertAbs4 : AbsenderTransparenzArt13Abs4 :=
      { absenderIdentitaetVerschleiertOderVerheimlicht := true,
        nachrichtArt6ECommerce := none,
        keineGueltigeAbmeldeadresse := true,
        verlinkteWebsiteArt6ECommerce := none }
    let gueltigeEinw : EinwilligungsLage :=
      { aktiveBestaetigendeHandlung := true, vorangekreuztesKaestchen := false,
        freiwilligFuerBestimmtenFall := some true, klarUndUmfassendInformiert := some true,
        widerrufen := false }
    let vollSoftOptIn : BestandskundenSoftOptInArt13Abs2 :=
      { imZusammenhangMitVerkaufRechtmaessigErhalten := some true,
        eigeneAehnlicheProdukteOderDienste := some true,
        ablehnungBeiErhebungKlarUndGebuehrenfrei := true,
        ablehnungBeiJederUebertragungKlarUndGebuehrenfrei := true,
        kundeHatNichtAbgelehnt := true }
    let voiceOptOutOhneEinw : DirektwerbungLageArt13 :=
      { kanal := .sonstigeDirektwerbung,
        empfaengerArt := .natuerlichePerson,
        vorherigeEinwilligung := none,
        softOptInAbs2 := none,
        msRegimeAbs3 := .optOut,
        empfaengerHatOptOutErklaert := false,
        transparenzAbs4 := verschleiertAbs4 }
    let voiceB2B : DirektwerbungLageArt13 :=
      { voiceOptOutOhneEinw with empfaengerArt := .juristischePerson }
    let automatenAnrufB2CMitEinw : DirektwerbungLageArt13 :=
      { kanal := .automatischeAnrufmaschine,
        empfaengerArt := .natuerlichePerson,
        vorherigeEinwilligung := some gueltigeEinw,
        softOptInAbs2 := none,
        msRegimeAbs3 := .optIn,
        empfaengerHatOptOutErklaert := false,
        transparenzAbs4 := verschleiertAbs4 }
    let automatenAnrufB2B : DirektwerbungLageArt13 :=
      { automatenAnrufB2CMitEinw with
        empfaengerArt := .juristischePerson,
        vorherigeEinwilligung := none }
    let smsSoftOptInVerschleiert : DirektwerbungLageArt13 :=
      { kanal := .smsMmsMessenger,
        empfaengerArt := .natuerlichePerson,
        vorherigeEinwilligung := none,
        softOptInAbs2 := some vollSoftOptIn,
        msRegimeAbs3 := .optIn,
        empfaengerHatOptOutErklaert := false,
        transparenzAbs4 := verschleiertAbs4 }
    -- (1) Menschlicher Live-Werbeanruf ohne Einwilligung im Opt-out-MS mit verschleierter Anrufernummer: DE/FR/ES .nein vs. EN/IT/NL/PL .ja
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht voiceOptOutOhneEinw = .nein ∧
    direktwerbungZulaessigArt13 .enItNlPlElectronicMail voiceOptOutOhneEinw = .ja ∧
    -- (2) Menschlicher Live-Werbeanruf im B2B mit verschleierter Anrufernummer: DE/FR/ES .nein vs. EN/IT/NL/PL .offen
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht voiceB2B = .nein ∧
    direktwerbungZulaessigArt13 .enItNlPlElectronicMail voiceB2B = .offen ∧
    -- (3) Automatenanruf mit Einwilligung (B2C) bzw. im B2B mit verschleierter Anrufernummer: DE/FR/ES .nein vs. EN/IT/NL/PL .ja / .offen
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht automatenAnrufB2CMitEinw = .nein ∧
    direktwerbungZulaessigArt13 .enItNlPlElectronicMail automatenAnrufB2CMitEinw = .ja ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht automatenAnrufB2B = .nein ∧
    direktwerbungZulaessigArt13 .enItNlPlElectronicMail automatenAnrufB2B = .offen ∧
    -- (4) Direkter Art.-13-Abs.-4-Verstoß bei Live- und Automatenanrufen: DE/FR/ES .ja vs. EN/IT/NL/PL .nein
    verstossGegenArt13Abs4MitLesart .deFrEsElektronischeNachricht
      .sonstigeDirektwerbung verschleiertAbs4 = .ja ∧
    verstossGegenArt13Abs4MitLesart .enItNlPlElectronicMail
      .sonstigeDirektwerbung verschleiertAbs4 = .nein ∧
    verstossGegenArt13Abs4MitLesart .deFrEsElektronischeNachricht
      .automatischeAnrufmaschine verschleiertAbs4 = .ja ∧
    verstossGegenArt13Abs4MitLesart .enItNlPlElectronicMail
      .automatischeAnrufmaschine verschleiertAbs4 = .nein ∧
    -- (5) Konsistenz (Art. 2 Buchst. h + ErwG 40): SMS mit Bestandskundenregel (Abs. 2) und
    --     verschleiertem Absender ergibt in BEIDEN Sprachlesarten .nein!
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht smsSoftOptInVerschleiert = .nein ∧
    direktwerbungZulaessigArt13 .enItNlPlElectronicMail smsSoftOptInVerschleiert = .nein := by
  decide

/-- **Cross-Act-Satz (ePrivacy Art. 13 Abs. 4 ↔ E-Commerce-RL Art. 6,
    `EuLawLean.ECommerce.InformationUndWerbung`):**
    Verstößt eine Werbe-E-Mail oder eine darin verlinkte Website gegen die Transparenzpflichten
    des **Art. 6 RL 2000/31/EG** (`EuLawLean.ECommerce.werbeTransparenzKonformArt6 = .nein`, z. B.
    fehlende Erkennbarkeit als kommerzielle Kommunikation oder nicht identifizierbarer
    Auftraggeber), löst dies unmittelbar das absolute Verbot des **Art. 13 Abs. 4 ePrivacy-RL**
    aus (`.nein`), selbst bei wirksamer Einwilligung oder im B2B-Verkehr! -/
theorem art13_4_kopplung_ecommerce_art6 :
    let art6Konform : EuLawLean.ECommerce.WerbeTransparenzLageArt6 :=
      { typ := .absatzOderImageFoerderung,
        klarAlsKommerzielleKommunikationErkennbar := some true,
        auftraggeberKlarIdentifizierbar := some true,
        enthaeltVerkaufsfoerderung := false,
        verkaufsfoerderungTransparenzErfuellt := none,
        enthaeltPreisausschreibenOderGewinnspiel := false,
        gewinnspielTransparenzErfuellt := none }
    let art6Widrig : EuLawLean.ECommerce.WerbeTransparenzLageArt6 :=
      { art6Konform with auftraggeberKlarIdentifizierbar := some false }
    let gueltigeEinw : EinwilligungsLage :=
      { aktiveBestaetigendeHandlung := true, vorangekreuztesKaestchen := false,
        freiwilligFuerBestimmtenFall := some true, klarUndUmfassendInformiert := some true,
        widerrufen := false }
    let basisMail : DirektwerbungLageArt13 :=
      { kanal := .elektronischePost,
        empfaengerArt := .natuerlichePerson,
        vorherigeEinwilligung := some gueltigeEinw,
        softOptInAbs2 := none,
        msRegimeAbs3 := .optIn,
        empfaengerHatOptOutErklaert := false,
        transparenzAbs4 :=
          { absenderIdentitaetVerschleiertOderVerheimlicht := false,
            nachrichtArt6ECommerce := some art6Konform,
            keineGueltigeAbmeldeadresse := false,
            verlinkteWebsiteArt6ECommerce := some art6Konform } }
    -- E-Commerce Art. 6 konform → zulässig (.ja)
    EuLawLean.ECommerce.werbeTransparenzKonformArt6 art6Konform = .ja ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht basisMail = .ja ∧
    -- E-Commerce Art. 6 verletzt (Nachricht selbst) → Art. 13 Abs. 4 verbietet trotz Einwilligung (.nein)
    EuLawLean.ECommerce.werbeTransparenzKonformArt6 art6Widrig = .nein ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht
      { basisMail with
        transparenzAbs4 := { basisMail.transparenzAbs4 with nachrichtArt6ECommerce := some art6Widrig } } = .nein ∧
    -- E-Commerce Art. 6 verletzt (verlinkte Website) → Art. 13 Abs. 4 verbietet auch im B2B (.nein)
    direktwerbungZulaessigArt13 .enItNlPlElectronicMail
      { basisMail with
        empfaengerArt := .juristischePerson,
        transparenzAbs4 := { basisMail.transparenzAbs4 with verlinkteWebsiteArt6ECommerce := some art6Widrig } } = .nein := by
  decide

/-- **Strukturelle Asymmetrien in Art. 13 (Abs. 1, 2, 3 und 5) samt Trennung von MS-Umsetzungspflicht
    und Individualrechtmäßigkeit in Art. 13 Abs. 3:**
    1. **B2C vs. B2B (Art. 13 Abs. 5):** Dieselbe unerbetene Werbe-E-Mail ohne Einwilligung ist
       gegenüber einer **natürlichen Person** unionsrechtlich verboten (`.nein`), gegenüber einer
       **juristischen Person** jedoch unionsrechtlich `.offen` (nationaler Schutzstandard).
    2. **Soft-Opt-in (Art. 13 Abs. 2):** Gilt nur für elektronische Post (nicht für Fax oder
       Anrufmaschinen) und scheitert bereits am Fehlen **einer** der fünf kumulativen Bedingungen.
    3. **Binnenmarktspaltung und Pflichtentrennung bei Voice-Telemarketing (Art. 13 Abs. 3):**
       Derselbe menschliche Werbeanruf ohne Einwilligung und ohne Opt-out ist im Opt-in-MS verboten
       (`.nein`), im Opt-out-MS hingegen zulässig (`.ja`). Versäumt der Mitgliedstaat die
       Gebührenfreiheit des Opt-out-Registers, liegt ein **MS-Umsetzungsdefizit**
       (`mitgliedstaatUmsetzungKonformArt13Abs3 = .nein`) vor, ohne den das nationale Register
       beachtenden einzelnen Anrufer rechtswidrig zu machen (`direktwerbungZulaessigArt13 = .ja`). -/
theorem art13_asymmetrien_b2b_softoptin_und_ms_wahl :
    let sauberAbs4 : AbsenderTransparenzArt13Abs4 :=
      { absenderIdentitaetVerschleiertOderVerheimlicht := false,
        nachrichtArt6ECommerce := none,
        keineGueltigeAbmeldeadresse := false,
        verlinkteWebsiteArt6ECommerce := none }
    let vollSoftOptIn : BestandskundenSoftOptInArt13Abs2 :=
      { imZusammenhangMitVerkaufRechtmaessigErhalten := some true,
        eigeneAehnlicheProdukteOderDienste := some true,
        ablehnungBeiErhebungKlarUndGebuehrenfrei := true,
        ablehnungBeiJederUebertragungKlarUndGebuehrenfrei := true,
        kundeHatNichtAbgelehnt := true }
    let coldMail : DirektwerbungLageArt13 :=
      { kanal := .elektronischePost,
        empfaengerArt := .natuerlichePerson,
        vorherigeEinwilligung := none,
        softOptInAbs2 := none,
        msRegimeAbs3 := .optIn,
        empfaengerHatOptOutErklaert := false,
        transparenzAbs4 := sauberAbs4 }
    let coldCall : DirektwerbungLageArt13 :=
      { coldMail with kanal := .sonstigeDirektwerbung }
    let msOptOutGebuehrenpflichtig : MitgliedstaatUmsetzungLageArt13Abs3 :=
      { regime := .optOut,
        optionFuerTeilnehmerGebuehrenfrei := false,
        geeigneteMassnahmenErgriffen := some true }
    -- 1. B2C vs. B2B Asymmetrie (Art. 13 Abs. 5)
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht coldMail = .nein ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht
      { coldMail with empfaengerArt := .juristischePerson } = .offen ∧
    -- 2. Soft-Opt-in nur für elektronische Post (nicht Fax!) und alle 5 Bedingungen kumulativ
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht
      { coldMail with softOptInAbs2 := some vollSoftOptIn } = .ja ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht
      { coldMail with kanal := .faxgeraet, softOptInAbs2 := some vollSoftOptIn } = .nein ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht
      { coldMail with softOptInAbs2 := some { vollSoftOptIn with ablehnungBeiJederUebertragungKlarUndGebuehrenfrei := false } } = .nein ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht
      { coldMail with softOptInAbs2 := some { vollSoftOptIn with eigeneAehnlicheProdukteOderDienste := some false } } = .nein ∧
    -- 3. Art. 13 Abs. 3: MS-Spaltung (Opt-in vs. Opt-out) + Trennung MS-Defizit vs. Anrufer
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht { coldCall with msRegimeAbs3 := .optIn } = .nein ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht { coldCall with msRegimeAbs3 := .optOut } = .ja ∧
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht
      { coldCall with msRegimeAbs3 := .optOut, empfaengerHatOptOutErklaert := true } = .nein ∧
    mitgliedstaatUmsetzungKonformArt13Abs3 msOptOutGebuehrenpflichtig = .nein ∧
    mitgliedstaatUmsetzungKonformArt13Abs3
      { msOptOutGebuehrenpflichtig with optionFuerTeilnehmerGebuehrenfrei := true } = .ja := by
  decide

/-- **Cross-Act-Satz 1 (ePrivacy Art. 13 Abs. 1 vs. UGP-RL Anhang I Nr. 26 via
    `EuLawLean.ECommerce.istPerSeUnlauterUgpAnhangINr26` & Art. 3 Abs. 4 UGP-RL):**
    1. Eine **einzelne** (nicht hartnäckige) unerbetene Werbe-E-Mail ohne Einwilligung an einen
       Verbraucher ist nach **Art. 13 Abs. 1 ePrivacy-RL** bereits verboten (`.nein`), während
       **Anhang I Nr. 26 UGP-RL** (wiederverwendet aus `EuLawLean.ECommerce`) mangels
       Hartnäckigkeit nicht greift (`.nein`).
    2. Bei **hartnäckigem** unerwünschtem Ansprechen greift Anhang I Nr. 26 UGP-RL (`.ja`), wobei
       Art. 3 Abs. 4 UGP-RL (*Wind Tre* C-54/17) die UGP-RL nur verdrängt, wenn für genau diesen
       besonderen Aspekt eine unvereinbare zwingende Sektorpflicht ohne Spielraum besteht. -/
theorem eprivacy_art13_vs_ugp_nr26_und_art3_abs4 :
    let sauberAbs4 : AbsenderTransparenzArt13Abs4 :=
      { absenderIdentitaetVerschleiertOderVerheimlicht := false,
        nachrichtArt6ECommerce := none,
        keineGueltigeAbmeldeadresse := false,
        verlinkteWebsiteArt6ECommerce := none }
    let einzelMailEPrivacy : DirektwerbungLageArt13 :=
      { kanal := .elektronischePost,
        empfaengerArt := .natuerlichePerson,
        vorherigeEinwilligung := none,
        softOptInAbs2 := none,
        msRegimeAbs3 := .optIn,
        empfaengerHatOptOutErklaert := false,
        transparenzAbs4 := sauberAbs4 }
    let einzelMailECommerceUGP : EuLawLean.ECommerce.UnaufgeforderteEMailLageArt7 :=
      { empfaenger := .natuerlichePerson,
        mitgliedstaatLaesstOhneOptInZu := false,
        einwilligungOderBestandskundeEPrivacy := false,
        beiEingangKlarUndUnzweideutigErkennbar := some true,
        robinsonListenRegelmaessigKonsultiertUndBeachtet := some true,
        hartnaeckigUndUnerwuenschtUgpNr26 := some false,
        gerechtfertigtZurVertragsdurchsetzung := false }
    let ugpBasis : EuLawLean.UGP.AnwendungsbereichLageArt3 :=
      { beziehung := .b2c,
        produkt := .dienstleistung,
        phase := .vorAbschluss,
        unmittelbarerZusammenhangMitAbsatzVerkaufLieferung := some true,
        sektorKollisionArt3Abs4 :=
          { sektorVorschriftBesteht := true,
            pruefungBetrifftDiesenBesonderenAspekt := true,
            unvereinbareZwingendePflichtOhneSpielraum := some false },
        betrifftNurVertragsrechtArt3Abs2 := false,
        istIndividualrechtsbehelfArt11a := false,
        betrifftNurGesundheitSicherheitArt3Abs3 := false,
        betrifftNurGerichtszustaendigkeitArt3Abs7 := false,
        betrifftNurReglementierteBerufeArt3Abs8 := false }
    -- Einzel-E-Mail: ePrivacy verbietet (.nein), UGP Nr. 26 (über ECommerce) greift noch nicht (.nein)
    direktwerbungZulaessigArt13 .deFrEsElektronischeNachricht einzelMailEPrivacy = .nein ∧
    EuLawLean.ECommerce.istPerSeUnlauterUgpAnhangINr26 einzelMailECommerceUGP = .nein ∧
    -- Hartnäckige Ansprache: UGP Nr. 26 greift (.ja)
    EuLawLean.ECommerce.istPerSeUnlauterUgpAnhangINr26
      { einzelMailECommerceUGP with hartnaeckigUndUnerwuenschtUgpNr26 := some true } = .ja ∧
    -- Art. 3 Abs. 4 UGP-RL (Wind Tre): ohne unvereinbare Kollision bleibt UGP anwendbar (.ja);
    -- bei unvereinbarer zwingender Sektorpflicht ohne Spielraum verdrängt ePrivacy die UGP (.nein)
    EuLawLean.UGP.ugpAnwendbarArt3 ugpBasis = .ja ∧
    EuLawLean.UGP.ugpAnwendbarArt3
      { ugpBasis with
        sektorKollisionArt3Abs4 :=
          { ugpBasis.sektorKollisionArt3Abs4 with
            unvereinbareZwingendePflichtOhneSpielraum := some true } } = .nein := by
  decide

/-- **Cross-Act-Satz 2 (Verbandsklagen-RL Anhang I Nr. `(10)` — exakter Normumfang und Schutzlücke):**
    Anhang I Nr. `(10)` der RL (EU) 2020/1828 (`02020L1828-20260802`) erfasst **Artikel 4 bis 8 und
    Artikel 13** der ePrivacy-RL (einschließlich Art. 5 Abs. 3 Cookies, Art. 6 Verkehrsdaten und
    Art. 13 Direktwerbung → `anwendungsbereichEroeffnetArt2 = .ja`), klammert aber **Art. 9
    (andere Standortdaten als Verkehrsdaten)**, **Art. 11 (automatische Anrufweiterschaltung)** und
    **Art. 12 (öffentliche Teilnehmerverzeichnisse)** vollständig aus (`.nein`)! -/
theorem verbandsklagen_anhangI_nr10_eprivacy_asymmetrie :
    -- Erfasst nach Anhang I Nr. (10): Art. 4, 5 (Cookies), 6 (Verkehrsdaten), 7, 8, 13 (Direktwerbung)
    verbandsklageEroeffnetFuerEPrivacyArtikel .art4SicherheitUndMeldung (some true) (some true) = .ja ∧
    verbandsklageEroeffnetFuerEPrivacyArtikel .art5VertraulichkeitUndCookies (some true) (some true) = .ja ∧
    verbandsklageEroeffnetFuerEPrivacyArtikel .art6Verkehrsdaten (some true) (some true) = .ja ∧
    verbandsklageEroeffnetFuerEPrivacyArtikel .art7Einzelgebuehrennachweis (some true) (some true) = .ja ∧
    verbandsklageEroeffnetFuerEPrivacyArtikel .art8Rufnummernanzeige (some true) (some true) = .ja ∧
    verbandsklageEroeffnetFuerEPrivacyArtikel .art13UnerbeteneNachrichtenDirektwerbung (some true) (some true) = .ja ∧
    -- Ausgeklammert aus Anhang I Nr. (10): Art. 9 (Standortdaten!), Art. 11, Art. 12 (Verzeichnisse!)
    verbandsklageEroeffnetFuerEPrivacyArtikel .art9AndereStandortdaten (some true) (some true) = .nein ∧
    verbandsklageEroeffnetFuerEPrivacyArtikel .art11AutomatischeAnrufweiterschaltung (some true) (some true) = .nein ∧
    verbandsklageEroeffnetFuerEPrivacyArtikel .art12Teilnehmerverzeichnisse (some true) (some true) = .nein ∧
    -- Auch bereits vor Klageerhebung eingestellte Art.-13-Verstöße bleiben nach Art. 2 Abs. 1 Satz 3 erfasst
    verbandsklageEroeffnetFuerEPrivacyArtikel .art13UnerbeteneNachrichtenDirektwerbung
      (some true) (some true) .vorKlageerhebungEingestellt = .ja := by
  decide

/-- Art. 15a Abs. 1 Satz 2 (Strukturprüfung per `rfl`, dass nachträgliches Abstellen die
    Sanktionierbarkeit für den Verletzungszeitraum nicht ausschließt — kein eigenständiger
    Rechtsbefund) sowie Art. 16 (Übergangs-Bestandsschutz für Alt-Verzeichnisse und Alt-Einträge). -/
theorem art15a_sanktion_nach_abstellung_und_art16_uebergang :
    -- Strukturprüfung (rfl): Nachträgliches Abstellen sperrt Sanktion nach Art. 15a Abs. 1 Satz 2 nicht
    (∀ s : SanktionsPruefungArt15a,
      sanktionZulaessigArt15a { s with verstossNachtraeglichAbgestellt := true } =
      sanktionZulaessigArt15a { s with verstossNachtraeglichAbgestellt := false }) ∧
    -- Art. 16 Abs. 1–2: Alt-Ausgabe geschützt; Alt-Eintrag nur mit Art.-12-Info und ohne Opt-out
    uebergangsBestandsschutzArt16 .vorInkrafttretenProduzierteAusgabeAbs1 = true ∧
    uebergangsBestandsschutzArt16 (.altEintragSprachtelefonAbs2 true false) = true ∧
    uebergangsBestandsschutzArt16 (.altEintragSprachtelefonAbs2 false false) = false ∧
    uebergangsBestandsschutzArt16 (.altEintragSprachtelefonAbs2 true true) = false ∧
    uebergangsBestandsschutzArt16 .neuaufnahmeNachInkrafttreten = false := by
  refine ⟨fun s => rfl, by decide, by decide, by decide, by decide, by decide⟩

end EuLawLean.ePrivacy
