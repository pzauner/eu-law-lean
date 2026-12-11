import EuLawLean.Geldtransfer.GeldtransfersUndSchwellen

/-!
# Geldtransfer-Verordnung (TFR II): Kryptowerte-Travel-Rule, Selbstverwahrte Adressen und CASP-Pflichten (Art. 2 Abs. 1, Abs. 4, Art. 3 Nr. 10, 13–22, Art. 14–22 VO (EU) 2023/1113)

Rechtsakt: Verordnung (EU) 2023/1113 (TFR II), konsolidierte Fassung vom 9. 6. 2023
(`02023R1113-20230609`, inkl. Berichtigung `32023R1113R(01)` ABl. L 2023/90032 vom 17. 10. 2023);
ergänzend Erstfassung `32023R1113` ausschließlich für Erwägungsgründe (ErwG 21, 22, 24, 25, 27, 30,
38, 39, 41, 43, 45, 48).

Text-, Sprach- und Systembefunde in Art. 14–22 (`02023R1113-20230609`):
* **Null-Bagatellgrenze `0 EUR` (Art. 14 Abs. 1–2, ErwG 27 und 30):**
  Anders als bei Fiat-Geldtransfers (Art. 5–7: `1 000 EUR`-Schwelle für Überprüfung und
  Drittlands-Vollangaben) gilt die Kryptowerte-Travel-Rule für **jeden** über mindestens einen CASP
  laufenden Kryptowertetransfer ab dem ersten Cent (`0 EUR`-Bagatellgrenze), unabhängig davon, ob
  der Transfer innerstaatlich oder grenzüberschreitend erfolgt.
* **Sonderregime für selbst gehostete Adressen (*self-hosted addresses*, Art. 14 Abs. 5 & Art. 16
  Abs. 2) — drei verifizierte Normbefunde in DE, EN und FR:**
  1. **Falscher Binnenverweis auf „Artikel 19b“ statt „Artikel 19a“ RL (EU) 2015/849:**
     Sowohl Art. 14 Abs. 5 UAbs. 2 als auch Art. 16 Abs. 2 UAbs. 2 verweisen in allen drei
     geprüften Amtssprachen (DE „Artikel 19b“, EN „Article 19b“, FR „article 19 ter“) für spezielle
     risikomindernde Maßnahmen bei selbst gehosteten Adressen auf **Art. 19b** RL (EU) 2015/849.
     Durch **Art. 38 Nr. 4** derselben VO (EU) 2023/1113 regelt jedoch **Art. 19a** RL (EU)
     2015/849 die Risikominderungsmaßnahmen für *selbst gehostete Adressen*, während **Art. 19b**
     ausschließlich grenzüberschreitende *Korrespondenzbankbeziehungen* mit Drittlands-CASP
     betrifft. Die Unbeschadet-Klausel begründet keinen eigenen Regelungsgehalt (Art. 19a AMLD4
     gilt eigenständig; ab 10. 7. 2027 ist inhaltlicher Nachfolger Art. 40 AMLR, wobei die
     Entsprechungstabellen in Anhang VI AMLR und im Anhang der AMLD6 keine Zeilen für Art. 19a
     und Art. 19b enthalten).
  2. **Fehlendes Verknüpfungskriterium („Smurfing“-Kante) bei `> 1 000 EUR`:**
     Während die Fiat-Artikel 5 Abs. 2, 6 Abs. 2 und 7 Abs. 3–4 die `1 000 EUR`-Schwelle ausdrücklich
     auf „mehrere Transfers, die verbunden zu sein scheinen“ erstrecken, fehlt dieser Zusatz in
     Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 vollständig („bei einem Transfer ... dessen
     Betrag 1 000 EUR übersteigt“). ErwG 30 adressiert das Aufteilen großer Transaktionen und die
     Volatilität ausdrücklich und ersetzt das Verknüpfungsprinzip durch Angabepflichten ab `0 EUR`;
     Gegenregeln (Art. 19a AMLD4 / Art. 40 AMLR, laufende Überwachung und Verdachtsmeldung nach
     Art. 13 Abs. 1 Buchst. d & Art. 33 AMLD4, EBA/GL/2024/11 Rn. 87–88, Missbrauchsverbot nach
     EuGH C-255/02 *Halifax* / C-251/16 *Cussens*) dämpfen die Umgehung. EBA/GL/2024/11 Abschnitt
     4.2.2 (Rn. 17–20) gilt nur für Fiat-Geldtransfers, nicht verbindlich für CASP (Feedback-Tabelle:
     CASP werden lediglich ermutigt, vergleichbare Erwägungen anzuwenden). Hinweis zum Soft Law:
     EBA/GL/2024/11 Rn. 81 nennt abweichend „amounts to or exceeds EUR 1 000“ (`≥`), während die
     Verordnung in Art. 14 Abs. 5 / Art. 16 Abs. 2 („übersteigt“, `>`) sowie Überschrift 4.8.4 und
     Rn. 82 („above“) streng `> 1 000 EUR` verlangen; maßgeblich bleibt die Verordnung. Modelliert
     über `LesartSmurfingSelfHosted`.
  3. **Asymmetrie der Überprüfungsfiktion (Art. 14 Abs. 7 vs. Art. 16 Abs. 4):**
     Art. 14 Abs. 7 (Originator-CASP) verweist sauber nur auf **Abs. 6** (Identitätsüberprüfung des
     Originators), nicht auf Abs. 5 (Eigentumsprüfung der selbst gehosteten Adresse). Demgegenüber
     erstreckt **Art. 16 Abs. 4** (Begünstigten-CASP) die AMLD4-Überprüfungsfiktion in DE, EN und FR
     wörtlich auf „die in den **Absätzen 2 und 3** dieses Artikels genannte Überprüfung“ — obwohl
     Abs. 2 die Eigentums- und Kontrollprüfung der selbst gehosteten Adresse regelt. Für die
     Wortlautlesart spricht zusätzlich, dass ErwG 39 die Eigentumsprüfung selbst als „überprüfen“
     (EN „verify“) bezeichnet; gegen sie sprechen der Wortlaut des Art. 16 Abs. 2 („geeignete
     Maßnahmen, um festzustellen“, EN „assess“), der *effet utile* (jeder Begünstigte eines CASP
     ist ohnehin Kunde mit Prüfung nach Art. 13 AMLD4, sodass die Fiktion Abs. 2 UAbs. 2 praktisch
     leerlaufen ließe) sowie EBA/GL/2024/11 Rn. 83. Modelliert über `LesartArt16Abs4Fiktion`.
* **Art. 20 & Art. 21 Abs. 1 UAbs. 2 (Zwischengeschaltete CASP — drei verifizierte Normbefunde):**
  1. **Auslassung von Art. 14 Abs. 1 Buchst. d (Anschrift/Ausweis/Geburtsdaten) und LEI:**
     Art. 20 und Art. 21 Abs. 1 UAbs. 2 beschränken die Erkennungspflicht zwischengeschalteter CASP
     auf Art. 14 Abs. 1 **Buchst. a, b und c** sowie Art. 14 Abs. 2 **Buchst. a, b und c** — lassen
     also Originator-Anschrift, Dokumentennummer, Kundennummer bzw. Geburtsdaten (Buchst. d) sowie
     beide LEIs (1 e, 2 d) außen vor.
  2. **Zwei deutschsprachige Abweichungen in Art. 20 („im Anschluss daran“ & „wohin“):**
     (a) Timing: In **Art. 20** lassen EN („previously, simultaneously or concurrently“) und FR
     („avant ..., parallèlement ... ou en même temps“) im Einklang mit Art. 14 Abs. 4 und ErwG 41
     Satz 2 keine nachträgliche Übermittlung zu, während der deutsche Wortlaut des Art. 20 („vor ...,
     während ... oder **im Anschluss daran**“) wörtlich eine nachträgliche Übermittlung akzeptiert
     (Hinweis zur Systematik: **Art. 16 Abs. 1** enthält demgegenüber auch in EN „is included in, or
     follows, the transfer“ und in FR „ou le suivent“). Modelliert über `LesartArt20Timing`.
     (b) Selbst gehostete Adressen: DE Art. 20 lautet „sowie **wohin** der Transfer erfolgt oder ob
     er von einer selbst gehosteten Adresse stammt“ — EN („including where the transfer is made to or
     from a self-hosted address“) und FR („y compris lorsque le transfert est effectué vers ou depuis
     une adresse auto-hébergée“) beziehen beide Richtungen auf eine selbst gehostete Adresse.
  3. **Nichtexistenter Verweis „Artikel 15 Absatz 1“ in Art. 21 Abs. 1 UAbs. 2 (DE, EN und FR):**
     Art. 15 besteht aus einem einzigen unnummerierten Absatz ohne „Absatz 1“.
* **Redaktionelle Versehen (DE, wirkungslos):** Art. 18 und Art. 22 („Anbieter von
  Kryptowertetransfers“ statt „Anbieter von Krypto-Dienstleistungen“), Art. 21 Abs. 1 („im Falles“).

Lesarten:
* `LesartSmurfingSelfHosted`: Kontrastiert den Wortlaut von Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2
  UAbs. 2 (`wortlautOhneVerknuepfung`, Einzeltransfer `> 1 000 EUR`) mit einer teleologischen
  Einbeziehung verbundener Transfers analog Art. 5–7 (`teleologischMitVerknuepfung`; EBA/GL/2024/11
  Abschnitt 4.2.2 gilt ausdrücklich nur für Fiat-Geldtransfers).
* `LesartArt16Abs4Fiktion`: Kontrastiert die systematisch-teleologische Lesart parallel zu Art. 14
  Abs. 7 (`systematischNurAbs3Beguenstigter`) mit dem wörtlichen Verweis auf „Absätze 2 und 3“ in
  Art. 16 Abs. 4 i. V. m. ErwG 39 (`wortlautAbs2Und3`).
* `LesartArt20Timing`: Kontrastiert die verbindliche EN/FR-Lesart des Art. 20 im Einklang mit
  Art. 14 Abs. 4 und ErwG 41 (`enFrGleichzeitigOderVorab`) mit dem abweichenden deutschen Wortlaut
  des Art. 20 (`deWortlautAuchImAnschluss`).

Modelliert:
* **Art. 2 Abs. 1 Satz 2, Abs. 4 UAbs. 3–4, Art. 3 Nr. 10, 13–22:** Räumlicher Anwendungsbereich für
  Kryptowertetransfers einschl. Krypto-Geldautomaten, vollständiger Ausschluss reiner
  Person-zu-Person-Transfers zwischen selbst gehosteten Adressen ohne CASP-Beteiligung (Art. 2 Abs. 4
  UAbs. 3 Buchst. b), Ausschluss von CASP-zu-CASP-Transfers im eigenen Namen (Buchst. a), Behandlung
  von E-Geld-Token als Kryptowerte unter Beachtung der Art.-2-Abs.-3-Ausnahme sowie
  NFT- und Finanzinstrument-Ausschluss nach Art. 3 Nr. 14.
* **Art. 14–15:** Originator- und Begünstigtenangaben inkl. DLT-Adresse, Kryptowertekonto und
  individueller Transaktionskennziffer (Abs. 1–3), Null-Bagatellgrenze `0 EUR`, sichere
  Vorab- oder Parallelübermittlung ohne On-Chain-Pflicht (Abs. 4), Sonderregime selbst gehosteter
  Adressen mit `> 1 000 EUR` Verification Cliff (Abs. 5), Identitätsüberprüfung, AMLD4-Fiktion und
  Ausführungsverbot (Abs. 6–8) sowie Sammeltransfers von Kryptowerten (Art. 15).
* **Art. 16–22:** Begünstigten-CASP (Art. 16–18: Erkennung, Selbstverwahrung `> 1 000 EUR`,
  Überprüfung vor Bereitstellung, Fiktion mit `LesartArt16Abs4Fiktion`, risikobasierte Zurückweisung,
  Rücküberweisung oder Nachforderung, Eskalation & Behördenmeldung, FIU-Faktor) und
  zwischengeschalteter CASP (Art. 19–22: Weitergabe & Aufzeichnung, eingeschränkte Erkennungsliste
  nach Art. 20–21 mit `LesartArt20Timing`, risikobasierte Folgemaßnahmen, Eskalation, FIU-Faktor).

Nicht modelliert:
* Konkrete technische Verifikationsmethoden zur Eigentums- und Kontrollprüfung selbst gehosteter
  Adressen (z. B. Satoshi-Test, kryptografische Nachrichtensignatur nach den EBA-Travel-Rule-Leitlinien
  EBA/GL/2024/11 gemäß Art. 36): als explizite Tatsache/Wertungsparameter modelliert.
* Drittland-Datenschutzprüfung bei Übermittlung an nicht in der Union ansässige CASP nach Art. 25
  Abs. 4 UAbs. 2 (siehe `DatenschutzSanktionenUndBruecken.lean`).
-/

namespace EuLawLean.Geldtransfer

open EuLawLean

/-! ## Wörtliche Zitate (`02023R1113-20230609` & `32023R1113`) -/

def art2_4_krypto : Zitat := zitat "02023R1113-20230609" "Art. 2 Abs. 4"
  "Diese Verordnung gilt nicht für einen Kryptowertetransfer, wenn dabei eine der folgenden \
  Bedingungen erfüllt ist: a) Sowohl der Originator als auch der Begünstigte sind in eigenem Namen \
  handelnde Anbieter von Krypto-Dienstleistungen; b) bei dem Transfer handelt es sich um einen \
  Kryptowertetransfer von Person zu Person, der ohne die Beteiligung eines Anbieters von \
  Krypto-Dienstleistungen abgewickelt wird. E-Geld-Token im Sinne von Artikel 3 Absatz 1 Nummer 7 \
  der Verordnung (EU) 2023/1114, werden für die Zwecke dieser Verordnung als Kryptowerte behandelt."

def art3_nr13 : Zitat := zitat "02023R1113-20230609" "Art. 3 Nr. 13"
  "„Kryptowertetransfer von Person zu Person“ ein Transfer von Kryptowerten ohne Beteiligung \
  etwaiger Anbieter von Krypto-Dienstleistungen;"

def art3_nr14_15 : Zitat := zitat "02023R1113-20230609" "Art. 3 Nr. 14–15"
  "„Kryptowert“ einen Kryptowert im Sinne von Artikel 3 Absatz 1 Nummer 5 der Verordnung (EU) \
  2023/1114 es sei denn, der Kryptowert fällt unter eine in Artikel 2 Absätze 2, 3 und 4 jener \
  Verordnung genannte Kategorie oder gilt anderweitig als Geldbetrag; 15. „Anbieter von \
  Krypto-Dienstleistungen“ einen Anbieter von Krypto-Dienstleistungen im Sinne von Artikel 3 \
  Absatz 1 Nummer 15 der Verordnung (EU) 2023/1114 sofern er eine oder mehrere \
  Krypto-Dienstleistungen im Sinne von Artikel 3 Absatz 1 Nummer 16 jener Verordnung erbringt;"

def art3_nr20 : Zitat := zitat "02023R1113-20230609" "Art. 3 Nr. 20"
  "„selbst gehostete Adresse“ eine Distributed-Ledger-Adresse, die keine Verbindung zu a) einem \
  Anbieter von Krypto-Dienstleistungen oder b) einer außerhalb der Union ansässigen Einrichtung \
  aufweist, die den Dienstleistungen eines Anbieters von Krypto-Dienstleistungen vergleichbare \
  Dienstleistungen erbringt;"

def art14_1 : Zitat := zitat "02023R1113-20230609" "Art. 14 Abs. 1"
  "Der Anbieter von Krypto-Dienstleistungen des Originators stellt sicher, dass bei \
  Kryptowertetransfers folgende Angaben zum Originator übermittelt werden: a) der Name des \
  Originators, b) die Distributed-Ledger-Adresse des Originators, sofern ein Kryptowertetransfer \
  in einem Netz registriert wird, das DLT oder eine vergleichbare Technologie nutzt, und die \
  Kontonummer des Kryptowertekontos des Originators, sofern ein solches Konto vorhanden ist und \
  für die Abwicklung der Transaktion verwendet wird; c) die Kontonummer des Kryptowertekontos des \
  Originators, sofern ein Kryptowertetransfer nicht in einem Netz registriert wird, das DLT oder \
  eine vergleichbare Technologie nutzt; d) die Anschrift des Originators, einschließlich der \
  Angabe des Landes, der Nummer eines amtlichen persönlichen Dokuments des Originators und der \
  Kundennummer oder alternativ hierzu das Geburtsdatum und der Geburtsort des Originators; und e) \
  die aktuelle LEI des Originators oder, in Ermangelung dessen, eine verfügbare gleichwertige \
  amtliche Kennung des Originators, sofern das erforderliche Feld im entsprechenden Format der \
  Nachricht vorhanden ist und sofern der Originator sie seinem Anbieter von Krypto-Dienstleistungen \
  zur Verfügung gestellt hat."

def art14_2 : Zitat := zitat "02023R1113-20230609" "Art. 14 Abs. 2"
  "Der Anbieter von Krypto-Dienstleistungen des Originators stellt sicher, dass bei \
  Kryptowertetransfers folgende Angaben zum Begünstigten übermittelt werden: a) der Name des \
  Begünstigten, b) die Distributed-Ledger-Adresse des Begünstigten, sofern ein Kryptowertetransfer \
  in einem Netz registriert wird, das DLT oder eine vergleichbare Technologie nutzt, und die \
  Kontonummer des Kryptowertekontos des Begünstigten, sofern ein solches Konto vorhanden ist und \
  für die Abwicklung der Transaktion verwendet wird; c) die Kontonummer des Kryptowertekontos des \
  Begünstigten, sofern ein Kryptowertetransfer nicht in einem Netz registriert wird, das DLT oder \
  eine vergleichbare Technologie nutzt; und d) die aktuelle LEI des Begünstigten oder, in \
  Ermangelung dessen, eine verfügbare gleichwertige amtliche Kennung des Begünstigten, sofern das \
  erforderliche Feld im entsprechenden Format der Nachricht vorhanden ist und sofern der Originator \
  sie seinem Anbieter von Krypto-Dienstleistungen zur Verfügung gestellt hat."

def art14_3_bis_5 : Zitat := zitat "02023R1113-20230609" "Art. 14 Abs. 3–5"
  "(3) Abweichend von Absatz 1 Buchstabe c und Absatz 2 Buchstabe c stellt der Anbieter von \
  Krypto-Dienstleistungen des Originators im Falle, dass ein Kryptowertetransfer, der nicht in \
  einem Netz registriert wird, das DLT oder eine vergleichbare Technologie nutzt, und nicht auf \
  ein Kryptowertekonto oder von einem Kryptowertekonto erfolgt, sicher, dass mit dem \
  Kryptowertetransfer eine individuelle Transaktionskennziffer übermittelt wird. (4) Die in den \
  Absätzen 1 und 2 genannten Angaben werden vor dem Kryptowertetransfer, zeitgleich damit oder \
  parallel dazu auf sichere Weise und gemäß der Verordnung (EU) 2016/679 übermittelt. Die in den \
  Absätzen 1 und 2 genannten Angaben müssen dem Kryptowertetransfer nicht direkt beigefügt oder \
  darin enthalten sein. (5) Im Falle eines Kryptowertetransfers an eine selbst gehostete Adresse, \
  holt der Anbieter von Krypto-Dienstleistungen des Originators die in den Absätzen 1 und 2 \
  genannten Informationen ein, bewahrt sie auf und stellt sicher, dass der Kryptowertetransfer \
  individuell identifizierbar ist. Unbeschadet der speziellen gemäß Artikel 19b der Richtlinie \
  (EU) 2015/849 getroffenen risikomindernden Maßnahmen ergreift der Anbieter von \
  Krypto-Dienstleistungen des Originators bei einem Transfer an eine selbst gehostete Adresse, \
  dessen Betrag 1 000 EUR übersteigt, geeignete Maßnahmen, um festzustellen, ob diese Adresse im \
  Eigentum oder unter der Kontrolle des Originators steht."

def art14_6_bis_8 : Zitat := zitat "02023R1113-20230609" "Art. 14 Abs. 6–8"
  "(6) Vor Durchführung eines Kryptowertetransfers überprüft der Anbieter von \
  Krypto-Dienstleistungen des Originators die Richtigkeit der in Absatz 1 genannten Angaben anhand \
  von Dokumenten, Daten oder Informationen aus einer verlässlichen und unabhängigen Quelle. (7) \
  Die in Absatz 6 dieses Artikels genannte Überprüfung gilt als ausgeführt, wenn eine der \
  folgenden Bedingungen erfüllt ist: a) Die Identität des Originators wurde gemäß Artikel 13 der \
  Richtlinie (EU) 2015/849 überprüft, und die bei dieser Überprüfung ermittelten Daten wurden \
  gemäß Artikel 40 jener Richtlinie aufbewahrt, b) Artikel 14 Absatz 5 der Richtlinie (EU) \
  2015/849 findet auf den Originator Anwendung. (8) Der Anbieter von Krypto-Dienstleistungen des \
  Originators gestattet die Einleitung oder Ausführung von Kryptowertetransfers nicht, bevor die \
  uneingeschränkte Einhaltung dieses Artikels sichergestellt wurde."

def art15 : Zitat := zitat "02023R1113-20230609" "Art. 15"
  "Bei einem Sammeltransfer von Kryptowerten eines einzigen Originators findet Artikel 14 Absatz 1 \
  keine Anwendung auf die in diesem Sammeltransfer gebündelten Einzeltransfers, sofern der \
  Sammeltransfer die in Artikel 14 Absätze 1, 2 und 3 enthaltenen Angaben enthält, diese Angaben \
  gemäß Artikel 14 Absätze 6 und 7 überprüft wurden und die Einzeltransfers, wenn Artikel 14 \
  Absatz 2 Buchstabe b zur Anwendung kommt, mit der Distributed-Ledger-Adresse des Originators, \
  wenn Artikel 14 Absatz 2 Buchstabe c zur Anwendung kommt, mit der Kontonummer des \
  Kryptowertekontos des Originators oder, wenn Artikel 14 Absatz 3 zur Anwendung kommt, mit der \
  individuellen Transaktionskennziffer versehen sind."

def art16_1_bis_4 : Zitat := zitat "02023R1113-20230609" "Art. 16 Abs. 1–4"
  "(1) Der Anbieter von Krypto-Dienstleistungen des Begünstigten richtet wirksame Verfahren ein, \
  einschließlich – soweit angebracht – einer Überwachung nach den oder während der Transfers, mit \
  deren Hilfe er feststellen kann, ob die in Artikel 14 Absätze 1 und 2 genannten Angaben zum \
  Originator und zum Begünstigten in dem Transfer bzw. in dem Sammeltransfer von Kryptowerten \
  enthalten sind oder im Anschluss daran übermittelt werden. (2) Im Falle eines \
  Kryptowertetransfers von einer selbst gehosteten Adresse holt der Anbieter von \
  Krypto-Dienstleistungen des Begünstigten die in Artikel 14 Absätze 1 und 2 genannten \
  Informationen ein und bewahrt sie auf, und er stellt sicher, dass der Kryptowertetransfer \
  individuell identifizierbar ist. Unbeschadet der speziellen, gemäß Artikel 19b der Richtlinie \
  (EU) 2015/849 getroffenen risikomindernden Maßnahmen ergreift der Anbieter von \
  Krypto-Dienstleistungen des Begünstigten bei einem Transfer von einer selbst gehosteten Adresse, \
  dessen Betrag 1 000 EUR übersteigt, geeignete Maßnahmen, um festzustellen, ob diese Adresse im \
  Eigentum oder unter der Kontrolle des Begünstigten steht. (3) Bevor der Anbieter von \
  Krypto-Dienstleistungen des Begünstigten dem Begünstigten die Kryptowerte zur Verfügung stellt, \
  überprüft er die Richtigkeit der in Artikel 14 Absatz 2 genannten Angaben zum Begünstigten anhand \
  von Dokumenten, Daten oder Informationen aus einer verlässlichen und unabhängigen Quelle. (4) \
  Die in den Absätzen 2 und 3 dieses Artikels genannte Überprüfung gilt als ausgeführt, wenn eine \
  der folgenden Bedingungen erfüllt ist: a) Die Identität des Begünstigten wurde gemäß Artikel 13 \
  der Richtlinie (EU) 2015/849 überprüft und die bei dieser Überprüfung ermittelten Daten wurden \
  gemäß Artikel 40 jener Richtlinie aufbewahrt, b) Artikel 14 Absatz 5 der Richtlinie (EU) \
  2015/849 findet auf den Begünstigten Anwendung."

def art17_1_uabs2 : Zitat := zitat "02023R1113-20230609" "Art. 17 Abs. 1"
  "Stellt der Anbieter von Krypto-Dienstleistungen des Begünstigten fest, dass die in Artikel 14 \
  Absatz 1 oder Absatz 2 oder Artikel 15 genannten Angaben fehlen oder unvollständig sind, so \
  verfährt dieser Anbieter von Krypto-Dienstleistungen auf risikoorientierter Grundlage und ohne \
  ungebührliche Verzögerung wie folgt: a) Er weist den Transfer zurück oder überweist die \
  transferierten Kryptowerte auf das Kryptowertekonto des Originators zurück, oder b) er fordert \
  die vorgeschriebenen Angaben zum Originator und zum Begünstigten an, bevor er dem Begünstigten \
  die Kryptowerte zur Verfügung stellt."

def art18 : Zitat := zitat "02023R1113-20230609" "Art. 18"
  "Bei der Bewertung, ob ein Kryptowertetransfer oder eine damit verbundene Transaktion \
  verdächtig ist und der zentralen Meldestelle gemäß der Richtlinie (EU) 2015/849 zu melden ist, \
  berücksichtigt der Anbieter von Kryptowertetransfers des Begünstigten als einen Faktor, ob \
  Angaben zum Originator oder zum Begünstigten fehlen oder unvollständig sind."

def art19 : Zitat := zitat "02023R1113-20230609" "Art. 19"
  "Zwischengeschaltete Anbieter von Krypto-Dienstleistungen sorgen dafür, dass die Übermittlung \
  aller bei einem Kryptowertetransfer erhaltenen Angaben zum Originator und zum Begünstigten im \
  Zuge des Transfers erfolgt sowie Aufzeichnungen dieser Angaben aufbewahrt und den zuständigen \
  Behörden auf Anfrage zur Verfügung gestellt werden."

/-- Art. 20 — **Zwei Sprachabweichungen DE vs. EN/FR & Auslassung von Art. 14 Abs. 1 Buchst. d:**
    (1) DE schreibt „vor ..., während ... oder im Anschluss daran“, während EN („previously,
    simultaneously or concurrently“) und FR („avant ..., parallèlement ... ou en même temps“) in
    Art. 20 keine nachträgliche Übermittlung zulassen (im System insgesamt enthält allerdings
    Art. 16 Abs. 1 auch in EN „or follows“ und in FR „ou le suivent“).
    (2) DE schreibt „sowie wohin der Transfer erfolgt oder ob er von einer selbst gehosteten Adresse
    stammt“, während EN („including where the transfer is made to or from a self-hosted address“)
    und FR („y compris lorsque le transfert est effectué vers ou depuis une adresse auto-hébergée“)
    beide Richtungen auf eine selbst gehostete Adresse beziehen.
    (3) Zudem erfasst Art. 20 nur Art. 14 Abs. 1 Buchst. a–c und Abs. 2 Buchst. a–c (ohne Buchst. d/e). -/
def art20_de : Zitat := zitat "02023R1113-20230609" "Art. 20"
  "Der zwischengeschaltete Anbieter von Krypto-Dienstleistungen richtet wirksame Verfahren ein, \
  einschließlich – soweit angebracht – einer Überwachung nach den oder während der Transfers, mit \
  deren Hilfe er feststellen kann, ob die in Artikel 14 Absatz 1 Buchstaben a, b und c sowie in \
  Artikel 14 Absatz 2 Buchstaben a, b und c genannten Angaben zum Originator bzw. zum Begünstigten \
  vor dem Transfer bzw. Sammeltransfer von Kryptowerten, während des Transfers bzw. \
  Sammeltransfers von Kryptowerten oder im Anschluss daran übermittelt wurden, sowie wohin der \
  Transfer erfolgt oder ob er von einer selbst gehosteten Adresse stammt."

/-- Art. 21 Abs. 1 UAbs. 2 — enthält in DE, EN und FR den ins Leere gehenden Verweis auf
    „Artikel 15 Absatz 1“ (Art. 15 besitzt keine nummerierten Absätze) sowie nur Art. 14 Abs. 1
    Buchst. a–c und Abs. 2 Buchst. a–c. -/
def art21_1_uabs2 : Zitat := zitat "02023R1113-20230609" "Art. 21 Abs. 1"
  "Stellt der zwischengeschaltete Anbieter von Krypto-Dienstleistungen bei Erhalt eines \
  Kryptowertetransfers fest, dass die in Artikel 14 Absatz 1 Buchstaben a, b und c und Artikel 14 \
  Absatz 2 Buchstaben a, b und c oder Artikel 15 Absatz 1 genannten Angaben fehlen oder \
  unvollständig sind, so verfährt dieser zwischengeschaltete Anbieter von Krypto-Dienstleistungen \
  auf risikoorientierter Grundlage und ohne ungebührliche Verzögerung wie folgt: a) Er weist den \
  Transfer zurück oder überweist die transferierten Kryptowerte zurück, oder b) er fordert die \
  vorgeschriebenen Angaben zum Originator und zum Begünstigten an, bevor er den \
  Kryptowertetransfer übermittelt."

def art22 : Zitat := zitat "02023R1113-20230609" "Art. 22"
  "Bei der Bewertung, ob ein Kryptowertetransfer oder eine damit verbundene Transaktion \
  verdächtig ist und der zentralen Meldestelle gemäß der Richtlinie (EU) 2015/849 zu melden ist, \
  berücksichtigt der zwischengeschaltete Anbieter von Kryptowertetransfers als einen Faktor, ob \
  Angaben zum Originator oder zum Begünstigten fehlen."

def erwg22_p2p : Zitat := zitat "32023R1113" "ErwG 22"
  "Diese Verordnung sollte nicht für Kryptowertetransfers von Person zu Person gelten, die ohne \
  Beteiligung eines Anbieters von Krypto-Dienstleistungen erfolgen, oder für Fälle, in denen sowohl \
  der Originator als auch der Begünstigte Anbieter von Kryptowertetransfers sind und im eigenen \
  Namen handeln."

def erwg30_null_bagatellgrenze : Zitat := zitat "32023R1113" "ErwG 30"
  "Kryptowertetransfers können im Vergleich zu Geldtransfers aufgrund ihrer globalen Reichweite \
  und technologischen Merkmale länderübergreifend in größerem Umfang und mit höherer \
  Geschwindigkeit durchgeführt werden. Neben der Pseudoanonymität der Kryptowerte sind es diese \
  Merkmale der Kryptowertetransfers, die es Straftätern ermöglichen, mit hoher Geschwindigkeit \
  umfangreiche illegale Transfers durchzuführen und dabei die Rückverfolgbarkeitsauflagen zu \
  umgehen und unentdeckt zu bleiben, indem sie große Transaktionen in kleinere Beträge aufteilen \
  und dabei mehrere scheinbar nicht miteinander verbundene DLT-Adressen – einschließlich Adressen \
  für den einmaligen Gebrauch – und automatisierte Prozesse verwenden. Die meisten Kryptowerte \
  sind zudem hochvolatil, das heißt, ihr Wert kann innerhalb eines sehr kurzen Zeitraums erheblich \
  schwanken, sodass die Berechnung verbundener Transaktionen ungenauer wird. Um diesen \
  Besonderheiten Rechnung zu tragen, sollten für alle Kryptowertetransfers unabhängig von deren \
  Betrag sowie davon, ob es sich um innerstaatliche oder grenzüberschreitende Transfers handelt, \
  dieselben Anforderungen gelten."

def erwg39_self_hosted : Zitat := zitat "32023R1113" "ErwG 39"
  "Bei Transfers, deren Betrag 1 000 EUR übersteigt, die im Auftrag des Kunden eines Anbieters von \
  Krypto-Dienstleistungen an eine selbst gehostete Adresse gesendet oder von einer solchen Adresse \
  empfangen werden, sollte der betreffende Anbieter von Krypto-Dienstleistungen dennoch überprüfen, \
  ob diese selbst gehostete Adresse tatsächlich im Eigentum oder unter der Kontrolle dieses Kunden \
  steht."

def erwg41_keine_nachtraegliche_uebermittlung : Zitat := zitat "32023R1113" "ErwG 41"
  "Eine nachträgliche Übermittlung der vorgeschriebenen Angaben sollte nicht gestattet sein, da \
  die Übermittlung vor oder zeitgleich mit der Durchführung der Transaktion erfolgen muss;"

/-! ## 1. Schwellenkonstanten & Anwendungsbereich für Kryptowerte (Art. 2 Abs. 1, Abs. 4, Art. 3) -/

/-- Null-Bagatellgrenze der Kryptowerte-Travel-Rule nach Art. 14 Abs. 1–2 i. V. m. ErwG 27 und 30:
    **0 EUR** — jeder über mindestens einen CASP laufende Kryptowertetransfer unterliegt unabhängig
    vom Betrag den vollständigen Informationspflichten! -/
def bagatellgrenzeKryptoTravelRuleEuro : Nat := 0

/-- Schwellenwert für die Eigentums- und Kontrollprüfung bei selbst gehosteten Adressen
    (*self-hosted addresses*) nach Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2:
    **1 000 EUR** (Verification Cliff: streng `> 1 000 EUR`). -/
def schwelleSelbstGehosteteAdresseEuro : Nat := 1000

/-- Beteiligungs- und Transferkonstellation eines Kryptowertetransfers (Art. 2 Abs. 1 Satz 2,
    Art. 2 Abs. 4 UAbs. 3, Art. 3 Nr. 10, 13, 17, 20 und ErwG 21–22). -/
inductive KryptoTransferKonstellation where
  /-- Transfer zwischen zwei CASP (bzw. unter Beteiligung eines CASP und eines Drittlands-VASP). -/
  | caspZuCasp
  /-- Transfer von einem CASP-Kunden an eine selbst gehostete Adresse (Art. 14 Abs. 5). -/
  | caspAnSelbstGehosteteAdresse
  /-- Transfer von einer selbst gehosteten Adresse an einen CASP-Kunden (Art. 16 Abs. 2). -/
  | selbstGehosteteAdresseAnCasp
  /-- Kryptowertetransfer über einen Krypto-Geldautomaten mit CASP-Beteiligung (Art. 2 Abs. 1 Satz 2). -/
  | kryptoGeldautomatMitCasp
  /-- Reiner Person-zu-Person-Transfer zwischen selbst gehosteten Adressen ohne jegliche
      CASP-Beteiligung (Art. 2 Abs. 4 UAbs. 3 Buchst. b, Art. 3 Nr. 13) → vollständig ausgenommen! -/
  | reinerP2pOhneCasp
  /-- Sowohl Originator als auch Begünstigter sind im eigenen Namen handelnde CASP
      (Art. 2 Abs. 4 UAbs. 3 Buchst. a) → vollständig ausgenommen! -/
  | caspZuCaspInEigenemNamen
  /-- Bloße ergänzende Infrastruktur (Cloud, Netzwerk, Softwareentwicklung ohne Transferdurchführung,
      ErwG 21) → nicht erfasst! -/
  | nurErgaenzendeInfrastrukturOhneTransfer
deriving DecidableEq, Repr

/-- Art des transferierten digitalen Vermögenswerts im Sinne von Art. 2 Abs. 3, Abs. 4 UAbs. 4
    und Art. 3 Nr. 14 TFR II (mit MiCA-Bezug). -/
inductive KryptoAssetKategorieTfr where
  /-- Regulärer Kryptowert (einschl. ART und anderer fungibler Kryptowerte nach Art. 3 Nr. 14). -/
  | regulaererKryptowert
  /-- E-Geld-Token i. S. d. Art. 3 Abs. 1 Nr. 7 MiCA: nach Art. 2 Abs. 4 UAbs. 4 als Kryptowert
      behandelt, unterliegt jedoch bei Zahlung für Waren oder Dienstleistungen über Karte, E-Geld
      oder Mobilgerät der Ausnahme nach Art. 2 Abs. 3! -/
  | eGeldToken
  /-- Einmaliger und nicht fungibler NFT (Art. 2 Abs. 3 MiCA i. V. m. Art. 3 Nr. 14 & ErwG 24 TFR II) →
      nicht erfasst, sofern nicht doch als Kryptowert oder Geldbetrag eingestuft. -/
  | einmaligerNichtFungiblerNft
  /-- Sonst nach Art. 2 Abs. 2 oder Abs. 4 MiCA ausgeschlossener Wert (z. B. MiFID-II-Finanzinstrument)
      oder regulärer Geldbetrag (Art. 3 Nr. 14) → nicht unter Kapitel III! -/
  | ausgenommenNachArt3Nr14
deriving DecidableEq, Repr

/-- Sachverhalt zur Anwendbarkeit der Kryptowerte-Travel-Rule (Kapitel III, Art. 2 Abs. 1, 3, 4). -/
structure KryptoGeltungsFall where
  /-- Hat der CASP des Originators, der CASP des Begünstigten oder ein zwischengeschalteter CASP
      seinen Sitz in der Union (Art. 2 Abs. 1 Satz 2)? -/
  mindestensEinCaspMitSitzInUnion : Bool
  konstellation : KryptoTransferKonstellation
  assetKategorie : KryptoAssetKategorieTfr
  /-- Nur relevant für E-Geld-Token: greift die Karten-, E-Geld- und Mobilgeräte-Ausnahme nach
      Art. 2 Abs. 3 (mit Verbraucher-P2P-Rückausnahme)? -/
  kartenEGeldAusnahmeFuerEmt : Option KartenEGeldMobilZahlungArt2Abs3
deriving DecidableEq, Repr

/-- Ist Kapitel III (Kryptowerte-Travel-Rule) auf den Sachverhalt anwendbar? -/
def kryptowertetransferImGeltungsbereichArt2 (f : KryptoGeltungsFall) : Bool :=
  if !f.mindestensEinCaspMitSitzInUnion then false
  else
    let konstellationErfasst : Bool :=
      match f.konstellation with
      | .caspZuCasp | .caspAnSelbstGehosteteAdresse
      | .selbstGehosteteAdresseAnCasp | .kryptoGeldautomatMitCasp => true
      | .reinerP2pOhneCasp | .caspZuCaspInEigenemNamen
      | .nurErgaenzendeInfrastrukturOhneTransfer => false
    if !konstellationErfasst then false
    else
      match f.assetKategorie with
      | .regulaererKryptowert => true
      | .eGeldToken =>
          match f.kartenEGeldAusnahmeFuerEmt with
          | some k => !ausgenommenNachArt2Abs3 k
          | none => true
      | .einmaligerNichtFungiblerNft | .ausgenommenNachArt3Nr14 => false

/-- Gilt die Kryptowerte-Travel-Rule für den gegebenen Transferbetrag in Euro?
    Wegen der **Null-Bagatellgrenze (`0 EUR`)** des Art. 14 Abs. 1–2 hängt die Anwendbarkeit
    **nicht** vom Betrag ab (`betragEuro ≥ 0` stets erfüllt), sondern allein vom Anwendungsbereich. -/
def kryptoTravelRuleGiltFuerBetrag (f : KryptoGeltungsFall) (_betragEuro : Nat) : Bool :=
  kryptowertetransferImGeltungsbereichArt2 f

/-! ## 2. Pflichtangaben (Art. 14 Abs. 1–4, 6–8) und Sammeltransfers (Art. 15) -/

/-- Zeitpunkt der Übermittlung der Travel-Rule-Angaben im Verhältnis zum Kryptowertetransfer
    (Art. 14 Abs. 4, ErwG 41 vs. deutscher Wortlaut des Art. 20). -/
inductive UebermittlungsZeitpunktKrypto where
  /-- Vor dem Kryptowertetransfer (Art. 14 Abs. 4: zulässig). -/
  | vorTransfer
  /-- Zeitgleich mit dem Kryptowertetransfer (Art. 14 Abs. 4: zulässig). -/
  | zeitgleichMitTransfer
  /-- Parallel zum Kryptowertetransfer (Art. 14 Abs. 4: zulässig). -/
  | parallelZumTransfer
  /-- Erst nachträglich im Anschluss an den Transfer (nach Art. 14 Abs. 4 & ErwG 41 unzulässig!). -/
  | nachtraeglichImAnschluss
deriving DecidableEq, Repr

/-- Ist der Übermittlungszeitpunkt mit Art. 14 Abs. 4 Satz 1 und ErwG 41 Satz 2 vereinbar? -/
def zeitpunktZulaessigArt14Abs4 : UebermittlungsZeitpunktKrypto → Bool
  | .vorTransfer | .zeitgleichMitTransfer | .parallelZumTransfer => true
  | .nachtraeglichImAnschluss => false

/-- Vollständige Datensatz-Struktur für Kryptowertetransfers nach Art. 14 Abs. 1–3. -/
structure KryptoTransferAngabenArt14 where
  /-- Wird der Kryptowertetransfer in einem DLT-Netz (oder vergleichbarer Technologie) registriert? -/
  inDltNetzRegistriert : Bool
  /-- Existiert ein Kryptowertekonto des Originators und wird es zur Abwicklung verwendet? -/
  originatorKontoVorhandenUndVerwendet : Bool
  /-- Existiert ein Kryptowertekonto des Begünstigten und wird es zur Abwicklung verwendet? -/
  beguenstigterKontoVorhandenUndVerwendet : Bool
  /-- Art. 14 Abs. 1 Buchst. a: Name des Originators. -/
  nameOriginator : Bool
  /-- Art. 14 Abs. 1 Buchst. b: Distributed-Ledger-Adresse des Originators. -/
  dltAdresseOriginator : Bool
  /-- Art. 14 Abs. 1 Buchst. b/c: Kontonummer des Kryptowertekontos des Originators. -/
  kontonummerOriginator : Bool
  /-- Art. 14 Abs. 1 Buchst. d: Anschrift inkl. Land, amtliche persönliche Dokumentennummer und
      Kundennummer ODER alternativ Geburtsdatum und Geburtsort des Originators. -/
  anschriftDokumentKundeOderGeburtOriginator : Bool
  /-- Art. 14 Abs. 1 Buchst. e: LEI-Feld im Nachrichtenformat vorhanden UND vom Originator angegeben? -/
  leiOriginatorImFormatUndBereitgestellt : Bool
  /-- Art. 14 Abs. 1 Buchst. e: Aktuelle LEI oder gleichwertige amtliche Kennung des Originators. -/
  leiOriginatorUebermittelt : Bool
  /-- Art. 14 Abs. 2 Buchst. a: Name des Begünstigten. -/
  nameBeguenstigter : Bool
  /-- Art. 14 Abs. 2 Buchst. b: Distributed-Ledger-Adresse des Begünstigten. -/
  dltAdresseBeguenstigter : Bool
  /-- Art. 14 Abs. 2 Buchst. b/c: Kontonummer des Kryptowertekontos des Begünstigten. -/
  kontonummerBeguenstigter : Bool
  /-- Art. 14 Abs. 2 Buchst. d: LEI-Feld im Nachrichtenformat vorhanden UND vom Originator angegeben? -/
  leiBeguenstigterImFormatUndBereitgestellt : Bool
  /-- Art. 14 Abs. 2 Buchst. d: Aktuelle LEI oder gleichwertige amtliche Kennung des Begünstigten. -/
  leiBeguenstigterUebermittelt : Bool
  /-- Art. 14 Abs. 3: Individuelle Transaktionskennziffer (erforderlich, wenn weder DLT-Netz noch
      Kryptowertekonto verwendet wird). -/
  individuelleTransaktionskennziffer : Bool
deriving DecidableEq, Repr

/-- Erfüllt der Datensatz die Originator-Pflichtangaben nach Art. 14 Abs. 1 (und ggf. Abs. 3)? -/
def originatorAngabenVollstaendigArt14Abs1 (a : KryptoTransferAngabenArt14) : Bool :=
  let adrUndKontoOk : Bool :=
    if a.inDltNetzRegistriert then
      a.dltAdresseOriginator && (!a.originatorKontoVorhandenUndVerwendet || a.kontonummerOriginator)
    else if a.originatorKontoVorhandenUndVerwendet then
      a.kontonummerOriginator
    else
      a.individuelleTransaktionskennziffer
  a.nameOriginator &&
  adrUndKontoOk &&
  a.anschriftDokumentKundeOderGeburtOriginator &&
  (!a.leiOriginatorImFormatUndBereitgestellt || a.leiOriginatorUebermittelt)

/-- Erfüllt der Datensatz die Begünstigten-Pflichtangaben nach Art. 14 Abs. 2 (und ggf. Abs. 3)? -/
def beguenstigtenAngabenVollstaendigArt14Abs2 (a : KryptoTransferAngabenArt14) : Bool :=
  let adrUndKontoOk : Bool :=
    if a.inDltNetzRegistriert then
      a.dltAdresseBeguenstigter &&
      (!a.beguenstigterKontoVorhandenUndVerwendet || a.kontonummerBeguenstigter)
    else if a.beguenstigterKontoVorhandenUndVerwendet then
      a.kontonummerBeguenstigter
    else
      a.individuelleTransaktionskennziffer
  a.nameBeguenstigter &&
  adrUndKontoOk &&
  (!a.leiBeguenstigterImFormatUndBereitgestellt || a.leiBeguenstigterUebermittelt)

/-- Vollständiger Travel-Rule-Datensatz nach Art. 14 Abs. 1–3. -/
def kryptoAngabenVollstaendigArt14 (a : KryptoTransferAngabenArt14) : Bool :=
  originatorAngabenVollstaendigArt14Abs1 a && beguenstigtenAngabenVollstaendigArt14Abs2 a

/-- Prüft die Konformität eines Kryptowerte-Sammeltransfers eines einzigen Originators nach Art. 15:
    Sammeltransfer enthält volle Art.-14-Abs.-1–3-Angaben, Originator-Angaben nach Art. 14 Abs. 6–7
    überprüft, und jeder Einzeltransfer enthält die einschlägige Originator-Kennung (DLT-Adresse,
    Kontonummer oder individuelle Transaktionskennziffer). -/
def sammeltransferKryptoKonformArt15 (sammeldaten : KryptoTransferAngabenArt14)
    (originatorUeberprueftNachArt14Abs6_7 : Bool)
    (einzeltransferEnthaeltOriginatorKennung : Bool) : Bool :=
  kryptoAngabenVollstaendigArt14 sammeldaten &&
  originatorUeberprueftNachArt14Abs6_7 &&
  einzeltransferEnthaeltOriginatorKennung

/-! ## 3. Sonderregime für selbst gehostete Adressen (*self-hosted addresses*, Art. 14 Abs. 5 & Art. 16 Abs. 2) -/

/-- Auslegungslesart zur fehlenden Verknüpfungsklausel („Smurfing“) bei selbst gehosteten Adressen
    in Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2:
    - `wortlautOhneVerknuepfung`: Strenger Normwortlaut („bei einem Transfer ... dessen Betrag
      1 000 EUR übersteigt“) ohne den in Art. 5–7 enthaltenen Zusatz verbundener Transfers (gestützt
      durch ErwG 30, der die Unschärfe verbundener Krypto-Transfers anspricht).
    - `teleologischMitVerknuepfung`: Teleologische Zusammenrechnung verbundener Transfers analog
      Art. 5–7 (Hinweis: EBA/GL/2024/11 Abschnitt 4.2.2 Rn. 17–20 gilt ausdrücklich nur für
      Fiat-Geldtransfers; die EBA ermutigt CASP lediglich zu vergleichbaren Erwägungen). -/
inductive LesartSmurfingSelfHosted where
  | wortlautOhneVerknuepfung
  | teleologischMitVerknuepfung
deriving DecidableEq, Repr

/-- Sachverhalt eines Transfers an eine (Art. 14 Abs. 5) oder von einer (Art. 16 Abs. 2) selbst
    gehosteten Adresse unter Beteiligung eines CASP. -/
structure SelbstGehosteteAdresseFall where
  /-- Betrag des einzelnen Transfers in ganzen Euro. -/
  einzelbetragEuro : Nat
  /-- Gesamtsumme mit etwaigen verbundenen Transfers in Euro. -/
  gesamtbetragVerbundeneEuro : Nat
  /-- Bestehen Anhaltspunkte für verbundene Transfers (`some true` / `some false` / `none`)? -/
  anhaltspunkteVerbindung : Option Bool
  /-- Wurden die Angaben nach Art. 14 Abs. 1–2 eingeholt und aufbewahrt? -/
  angabenEingeholtUndAufbewahrt : Bool
  /-- Ist der Kryptowertetransfer individuell identifizierbar? -/
  transferIndividuellIdentifizierbar : Bool
  /-- Eigenständige AML-Risikoanalyse und -minderung nach Art. 19a RL (EU) 2015/849 i. d. F.
      Art. 38 Nr. 4 (ab 10. 7. 2027 Art. 40 AMLR; in Art. 14 Abs. 5 / 16 Abs. 2 nur über eine
      Unbeschadet-Klausel mit fehlerhaftem Verweis „Art. 19b“ angesprochen → getrennt von der
      Ausführungssperre des Art. 14 Abs. 8 über `selfHostedRisikominderungAmlErfuellt` geprüft). -/
  risikoanalyseUndMinderungErfuellt : Ergebnis
  /-- Wurden geeignete Maßnahmen zur Feststellung von Eigentum oder Kontrolle des eigenen Kunden
      über die selbst gehostete Adresse ergriffen (unbestimmter Rechtsbegriff „geeignete Maßnahmen“ →
      im Zweifel `.offen`)? -/
  eigentumOderKontrolleGeprueft : Ergebnis
deriving DecidableEq, Repr

/-- Löst der Transfer mit einer selbst gehosteten Adresse die zusätzliche Eigentums- und
    Kontrollprüfung (**Verification Cliff `> 1 000 EUR`**) nach Art. 14 Abs. 5 UAbs. 2 bzw.
    Art. 16 Abs. 2 UAbs. 2 aus? -/
def eigentumsPruefungPflichtSelfHosted (lesart : LesartSmurfingSelfHosted)
    (s : SelbstGehosteteAdresseFall) : Ergebnis :=
  match lesart with
  | .wortlautOhneVerknuepfung =>
      vonBool (s.einzelbetragEuro > schwelleSelbstGehosteteAdresseEuro)
  | .teleologischMitVerknuepfung =>
      if s.einzelbetragEuro > schwelleSelbstGehosteteAdresseEuro then .ja
      else if s.gesamtbetragVerbundeneEuro ≤ schwelleSelbstGehosteteAdresseEuro then .nein
      else vonOption s.anhaltspunkteVerbindung

/-- Eigenständige Prüfung der AML-Risikoanalyse und Risikominderung für Transfers mit selbst
    gehosteten Adressen nach **Art. 19a RL (EU) 2015/849** (eingefügt durch Art. 38 Nr. 4 TFR II;
    ab 10. 7. 2027 inhaltlicher Nachfolger **Art. 40 AMLR**). Da Art. 14 Abs. 5 und Art. 16 Abs. 2
    hierauf nur mittels einer Unbeschadet-Klausel verweisen, ist diese Pflicht von der
    Ausführungssperre des Art. 14 Abs. 8 („Einhaltung dieses Artikels“) rechtlich getrennt. -/
def selfHostedRisikominderungAmlErfuellt (s : SelbstGehosteteAdresseFall) : Ergebnis :=
  s.risikoanalyseUndMinderungErfuellt

/-- Erfüllt der Originator-CASP die originären Pflichten aus **Art. 14 Abs. 5** beim Transfer an
    eine selbst gehostete Adresse?
    * Einholung/Aufbewahrung der Art.-14-Abs.-1–2-Angaben und individuelle Identifizierbarkeit
      gelten **immer** (ab `0 EUR`, Art. 14 Abs. 5 UAbs. 1).
    * Die zusätzliche Eigentums- und Kontrollprüfung greift erst ab **`> 1 000 EUR`**
      (Art. 14 Abs. 5 UAbs. 2).
    * Die eigenständige AML-Risikominderung (Art. 19a AMLD4 / Art. 40 AMLR) wird gesondert über
      `selfHostedRisikominderungAmlErfuellt` geprüft. -/
def selfHostedPflichtenErfuelltOriginatorCasp (lesart : LesartSmurfingSelfHosted)
    (s : SelbstGehosteteAdresseFall) : Ergebnis :=
  let basisPflichten : Ergebnis :=
    vonBool (s.angabenEingeholtUndAufbewahrt && s.transferIndividuellIdentifizierbar)
  let eigentumsPflicht : Ergebnis :=
    match eigentumsPruefungPflichtSelfHosted lesart s with
    | .nein => .ja
    | .ja => s.eigentumOderKontrolleGeprueft
    | .offen =>
        match s.eigentumOderKontrolleGeprueft with
        | .ja => .ja
        | _ => .offen
  ergebnisUnd basisPflichten eigentumsPflicht

/-- Art. 14 Abs. 6–8: Darf der Originator-CASP den Kryptowertetransfer einleiten oder ausführen?
    Sperrt ausschließlich bis zur uneingeschränkten Einhaltung **dieses Artikels (Art. 14)**:
    * Bei Transfer an einen Begünstigten-CASP (`selfHostedZiel = none`): vollständige Angaben
      (Abs. 1–3), zulässiger Übermittlungszeitpunkt (Abs. 4 Satz 1: vor, zeitgleich oder parallel),
      sichere DSGVO-konforme Übermittlung (Abs. 4 Satz 1) und Originator-Überprüfung (Abs. 6 bzw.
      Fiktion nach Abs. 7).
    * Bei Transfer an eine **selbst gehostete Zieladresse** (`selfHostedZiel = some sh`):
      vollständige Angaben (Abs. 1–3), Originator-Überprüfung (Abs. 6/7) sowie die Pflichten aus
      Abs. 5 (Einholung/Aufbewahrung, individuelle Identifizierbarkeit, bei `> 1 000 EUR`
      Eigentums- und Kontrollprüfung). Eine Übermittlungszeitpunktprüfung nach Abs. 4 entfällt mangels
      Empfänger-CASP; die richtlinienrechtliche Risikominderung (Art. 19a AMLD4 / Art. 40 AMLR)
      steht außerhalb des Art. 14 und löst die Sperre des Abs. 8 nicht aus. -/
def darfKryptoTransferEinleitenArt14Abs8 (lesartSmurf : LesartSmurfingSelfHosted)
    (angaben : KryptoTransferAngabenArt14) (zeitpunkt : UebermittlungsZeitpunktKrypto)
    (sicherUndDsgvoKonform : Ergebnis) (originatorUeberprueft : Bool)
    (originatorAmlFiktion : AmlUeberpruefungsFiktion)
    (selfHostedZiel : Option SelbstGehosteteAdresseFall) : Ergebnis :=
  let basisArt14Ok : Bool :=
    kryptoAngabenVollstaendigArt14 angaben &&
    (originatorUeberprueft || giltAlsUeberprueftArt4Abs5_7Abs5 originatorAmlFiktion)
  if !basisArt14Ok then .nein
  else
    match selfHostedZiel with
    | none =>
        if !zeitpunktZulaessigArt14Abs4 zeitpunkt then .nein
        else sicherUndDsgvoKonform
    | some sh =>
        selfHostedPflichtenErfuelltOriginatorCasp lesartSmurf sh

/-! ## 4. Begünstigten-CASP (Art. 16–18) & zwischengeschalteter CASP (Art. 19–22) -/

/-- Auslegungslesart zur Asymmetrie in **Art. 16 Abs. 4** („Die in den Absätzen **2 und 3** dieses
    Artikels genannte Überprüfung gilt als ausgeführt...“) gegenüber **Art. 14 Abs. 7** (der sauber
    nur auf Abs. 6 verweist):
    - `systematischNurAbs3Beguenstigter`: Die AMLD4-Überprüfungsfiktion des Art. 16 Abs. 4 erfasst
      systematisch nur die Identitätsüberprüfung des Begünstigten (Abs. 3), ersetzt aber **nicht**
      die Eigentums- und Kontrollprüfung der selbst gehosteten Quelladresse (Abs. 2 UAbs. 2).
      Dafür sprechen: (i) Art. 16 Abs. 2 spricht nur von „geeignete Maßnahmen, um festzustellen“
      (EN „assess“), nicht von „überprüfen“; (ii) *effet utile* (jeder Begünstigte ist ohnehin
      Kunde mit Prüfung nach Art. 13 AMLD4, sodass die Fiktion Abs. 2 UAbs. 2 praktisch leerlaufen
      ließe); (iii) Parallele zu Art. 14 Abs. 7; (iv) EBA/GL/2024/11 Rn. 83 verlangt Prüfmethoden
      auch vom Begünstigten-CASP.
    - `wortlautAbs2Und3`: Wörtliche Anwendung des Art. 16 Abs. 4 (DE „Absätze 2 und 3“, EN
      „paragraphs 2 and 3“, FR „paragraphes 2 et 3“), zusätzlich gestützt durch **ErwG 39**, der
      die Eigentumsprüfung selbst als „überprüfen“ (EN „verify“) bezeichnet; danach fingiert
      bestehendes Standard-KYC nach Art. 13 AMLD4 auch die Self-Hosted-Prüfung des Abs. 2 als
      ausgeführt. -/
inductive LesartArt16Abs4Fiktion where
  | systematischNurAbs3Beguenstigter
  | wortlautAbs2Und3
deriving DecidableEq, Repr

/-- Erfüllt der Begünstigten-CASP vor Bereitstellung der Kryptowerte die Überprüfungspflichten nach
    **Art. 16 Abs. 2, 3 und 4** (unter expliziter Wahl der Lesarten `lesartSmurf` und `lesartFiktion`)?
    Die eigenständige AML-Risikominderungspflicht (Art. 19a AMLD4 / Art. 40 AMLR) wird gesondert
    über `selfHostedRisikominderungAmlErfuellt` geprüft. -/
def beguenstigterCaspUeberpruefungKonformArt16 (lesartSmurf : LesartSmurfingSelfHosted)
    (lesartFiktion : LesartArt16Abs4Fiktion) (beguenstigterUeberprueftAbs3 : Bool)
    (beguenstigterAmlFiktion : AmlUeberpruefungsFiktion)
    (selfHostedQuelle : Option SelbstGehosteteAdresseFall) : Ergebnis :=
  let fiktionAktiv : Bool := giltAlsUeberprueftArt4Abs5_7Abs5 beguenstigterAmlFiktion
  let abs3Ok : Bool := beguenstigterUeberprueftAbs3 || fiktionAktiv
  if !abs3Ok then .nein
  else
    match selfHostedQuelle with
    | none => .ja
    | some sh =>
        let basisOk : Ergebnis :=
          vonBool (sh.angabenEingeholtUndAufbewahrt && sh.transferIndividuellIdentifizierbar)
        let abs2EigentumOk : Ergebnis :=
          match lesartFiktion with
          | .wortlautAbs2Und3 =>
              if fiktionAktiv then .ja
              else
                match eigentumsPruefungPflichtSelfHosted lesartSmurf sh with
                | .nein => .ja
                | .ja => sh.eigentumOderKontrolleGeprueft
                | .offen =>
                    match sh.eigentumOderKontrolleGeprueft with
                    | .ja => .ja
                    | _ => .offen
          | .systematischNurAbs3Beguenstigter =>
              match eigentumsPruefungPflichtSelfHosted lesartSmurf sh with
              | .nein => .ja
              | .ja => sh.eigentumOderKontrolleGeprueft
              | .offen =>
                  match sh.eigentumOderKontrolleGeprueft with
                  | .ja => .ja
                  | _ => .offen
        ergebnisUnd basisOk abs2EigentumOk

/-- Auslegungslesart zur Sprachabweichung in **Art. 20** (zwischengeschalteter CASP):
    - `enFrGleichzeitigOderVorab`: EN „previously, simultaneously or concurrently“ / FR „avant ...,
      parallèlement ... ou en même temps“ in Art. 20 (im Einklang mit Art. 14 Abs. 4 & ErwG 41
      Satz 2: nachträgliche Übermittlung ist nach Art. 20 ein Mangel; systematischer Vorbehalt:
      Art. 16 Abs. 1 enthält auch in EN „or follows“ und in FR „ou le suivent“).
    - `deWortlautAuchImAnschluss`: Abweichender deutscher Wortlaut des Art. 20 („vor ..., während
      ... oder im Anschluss daran“: akzeptiert wörtlich auch nachträgliche Übermittlung; zweite
      DE-Abweichung im selben Satz: „sowie wohin der Transfer erfolgt oder ob er von einer selbst
      gehosteten Adresse stammt“ statt EN „including where the transfer is made to or from a
      self-hosted address“ / FR „y compris lorsque le transfert est effectué vers ou depuis une
      adresse auto-hébergée“). -/
inductive LesartArt20Timing where
  | enFrGleichzeitigOderVorab
  | deWortlautAuchImAnschluss
deriving DecidableEq, Repr

/-- Prüfdatensatz des zwischengeschalteten CASP nach dem Wortlaut von **Art. 20 und Art. 21 Abs. 1
    UAbs. 2**: umfasst ausdrücklich nur Art. 14 Abs. 1 **Buchst. a, b, c** und Art. 14 Abs. 2
    **Buchst. a, b, c** (sowie bei Nicht-DLT-Transfers ohne Kryptowertekonto die abweichende
    individuelle Transaktionskennziffer nach Art. 14 Abs. 3) — prüft also **weder**
    Originator-Anschrift/Ausweis/Geburtsdaten (Art. 14 Abs. 1 Buchst. d) **noch** die LEIs
    (Art. 14 Abs. 1 Buchst. e & Abs. 2 Buchst. d)! -/
def erkennungsDatensatzZwischengeschalteterCaspArt20 (a : KryptoTransferAngabenArt14) : Bool :=
  let origAdrKonto : Bool :=
    if a.inDltNetzRegistriert then
      a.dltAdresseOriginator && (!a.originatorKontoVorhandenUndVerwendet || a.kontonummerOriginator)
    else if a.originatorKontoVorhandenUndVerwendet then
      a.kontonummerOriginator
    else
      a.individuelleTransaktionskennziffer
  let begAdrKonto : Bool :=
    if a.inDltNetzRegistriert then
      a.dltAdresseBeguenstigter &&
      (!a.beguenstigterKontoVorhandenUndVerwendet || a.kontonummerBeguenstigter)
    else if a.beguenstigterKontoVorhandenUndVerwendet then
      a.kontonummerBeguenstigter
    else
      a.individuelleTransaktionskennziffer
  a.nameOriginator && origAdrKonto && a.nameBeguenstigter && begAdrKonto

/-- Stellt der zwischengeschaltete CASP nach Art. 20 einen Mangel (fehlende Angaben nach Art. 14
    Abs. 1 Buchst. a–c / Abs. 2 Buchst. a–c oder unzulässigen Übermittlungszeitpunkt unter `lesart`)
    fest? -/
def mangelErkanntZwischengeschalteterCaspArt20 (lesart : LesartArt20Timing)
    (a : KryptoTransferAngabenArt14) (zeitpunkt : UebermittlungsZeitpunktKrypto) : Bool :=
  let timingOk : Bool :=
    match lesart with
    | .enFrGleichzeitigOderVorab => zeitpunktZulaessigArt14Abs4 zeitpunkt
    | .deWortlautAuchImAnschluss => true
  !erkennungsDatensatzZwischengeschalteterCaspArt20 a || !timingOk

/-- Art. 17 Abs. 1 & Art. 21 Abs. 1: Bei fehlenden oder unvollständigen Angaben muss der
    Begünstigten-CASP bzw. zwischengeschaltete CASP auf risikoorientierter Grundlage und „ohne
    ungebührliche Verzögerung“ zurückweisen/rücküberweisen ODER die fehlenden Angaben **vor**
    Bereitstellung (Art. 17 Abs. 1 b) bzw. **vor** Weiterleitung (Art. 21 Abs. 1 b) anfordern.
    Die konkrete Auswahl zwischen Zurückweisung, Rücküberweisung, Aussetzung und Vorab-Nachforderung
    ist risikobasiertes Ermessen → ehrlich `.offen`; unzulässig ist jedoch die ungeprüfte
    Bereitstellung/Weiterleitung ohne Nachforderung (`.nein`). -/
inductive CaspReaktionAufMangelArt17_21 where
  | zurueckweisenOderRueckueberweisen
  | nachfordernVorBereitstellungOderWeiterleitung
  | sofortFreigebenOhneNachforderung
deriving DecidableEq, Repr

/-- Ist die gewählte Reaktion des Begünstigten-CASP (Art. 17 Abs. 1) bzw. zwischengeschalteten
    CASP (Art. 21 Abs. 1) bei festgestelltem Informationsmangel mit TFR II vereinbar?
    * Sofortige Freigabe ohne Nachforderung ist stets unzulässig (`.nein`).
    * Zurückweisung oder Rücküberweisung ohne ungebührliche Verzögerung (Buchst. a) ist stets
      zulässig (`ohneUngebuehrlicheVerzoegerung`, also `.ja` bei fehlender Verzögerung).
    * Vorab-Nachforderung (Buchst. b) hängt an der risikoorientierten Angemessenheit (`.offen`)
      und fehlender ungebührlicher Verzögerung. -/
def caspReaktionZulaessigArt17_21 (mangelVorliegend : Bool)
    (ohneUngebuehrlicheVerzoegerung : Ergebnis) (reaktion : CaspReaktionAufMangelArt17_21) :
    Ergebnis :=
  if !mangelVorliegend then .ja
  else
    match reaktion with
    | .sofortFreigebenOhneNachforderung => .nein
    | .zurueckweisenOderRueckueberweisen =>
        ohneUngebuehrlicheVerzoegerung
    | .nachfordernVorBereitstellungOderWeiterleitung =>
        -- Risikoorientierte Angemessenheit (Nachforderung statt Zurückweisung) + „ohne ungebührliche Verzögerung“
        ergebnisUnd ohneUngebuehrlicheVerzoegerung .offen

/-- Art. 17 Abs. 2 & Art. 21 Abs. 2: Eskalations- und zwingende Behördenmeldepflicht bei
    wiederholten Versäumnissen eines anderen CASP (strukturell parallel zu Art. 8 Abs. 2 / 12 Abs. 2). -/
def caspEskalationKonformArt17Abs2_21Abs2 (w : WiederholtesVersaeumnisFallArt8_12) : Bool :=
  eskalationKonformArt8Abs2_12Abs2 w

/-- Art. 18 & Art. 22: Fehlende oder unvollständige Originator- oder Begünstigtenangaben sind zwingend
    als Faktor bei der FIU-Verdachtsbewertung zu berücksichtigen. -/
def caspVerdachtsmeldungFiuArt18_22 (angabenFehlenOderUnvollstaendig : Bool)
    (gesamtverdachtBewertung : Option Bool) : Ergebnis :=
  verdachtsmeldungFiuArt9_13 angabenFehlenOderUnvollstaendig gesamtverdachtBewertung

/-! ## 5. Beidseitige Grenzsätze, dreistufiger Schwellenkontrast & Divergenztheoreme -/

/-- Beispiel-Standardfall eines regulären CASP-zu-CASP-Kryptowertetransfers in der Union. -/
def beispielCaspTransferInUnion : KryptoGeltungsFall where
  mindestensEinCaspMitSitzInUnion := true
  konstellation := .caspZuCasp
  assetKategorie := .regulaererKryptowert
  kartenEGeldAusnahmeFuerEmt := none

/-- **Null-Bagatellgrenze `0 EUR` (Art. 14 Abs. 1–2, ErwG 30):**
    Für JEDEN Betrag `b : Nat` — einschließlich `0 EUR`, `1 EUR`, `999 EUR`, `1 000 EUR` und
    `1 001 EUR` — gilt die Kryptowerte-Travel-Rule für reguläre CASP-Kryptowertetransfers. -/
theorem krypto_travel_rule_null_bagatellgrenze (b : Nat) :
    kryptoTravelRuleGiltFuerBetrag beispielCaspTransferInUnion b = true ∧
    kryptoTravelRuleGiltFuerBetrag beispielCaspTransferInUnion 0 = true ∧
    kryptoTravelRuleGiltFuerBetrag beispielCaspTransferInUnion 1 = true := by
  simp [kryptoTravelRuleGiltFuerBetrag, kryptowertetransferImGeltungsbereichArt2,
    beispielCaspTransferInUnion]

/-- **Vollständiger Ausschluss reiner P2P-Transfers (Art. 2 Abs. 4 UAbs. 3 Buchst. b):**
    Ein Kryptowertetransfer direkt zwischen zwei selbst gehosteten Adressen ohne Beteiligung eines
    CASP fällt für JEDEN Betrag `b : Nat` (auch `1 000 000 EUR`!) nicht unter die TFR II. -/
theorem reiner_p2p_ohne_casp_ausgeschlossen (b : Nat) :
    let p2pFall : KryptoGeltungsFall :=
      { mindestensEinCaspMitSitzInUnion := true
      , konstellation := .reinerP2pOhneCasp
      , assetKategorie := .regulaererKryptowert
      , kartenEGeldAusnahmeFuerEmt := none }
    kryptoTravelRuleGiltFuerBetrag p2pFall b = false := by
  simp [kryptoTravelRuleGiltFuerBetrag, kryptowertetransferImGeltungsbereichArt2]

/-- Krypto-Geldautomaten mit CASP-Beteiligung sind nach Art. 2 Abs. 1 Satz 2 stets erfasst,
    während CASP-zu-CASP-Transfers im eigenen Namen (Art. 2 Abs. 4 UAbs. 3 Buchst. a) und einmalige
    nicht fungible NFTs (Art. 3 Nr. 14) ausgenommen sind. -/
theorem krypto_geldautomat_erfasst_vs_ausnahmen :
    kryptowertetransferImGeltungsbereichArt2
      { mindestensEinCaspMitSitzInUnion := true, konstellation := .kryptoGeldautomatMitCasp
      , assetKategorie := .regulaererKryptowert, kartenEGeldAusnahmeFuerEmt := none } = true ∧
    kryptowertetransferImGeltungsbereichArt2
      { mindestensEinCaspMitSitzInUnion := true, konstellation := .caspZuCaspInEigenemNamen
      , assetKategorie := .regulaererKryptowert, kartenEGeldAusnahmeFuerEmt := none } = false ∧
    kryptowertetransferImGeltungsbereichArt2
      { mindestensEinCaspMitSitzInUnion := true, konstellation := .caspZuCasp
      , assetKategorie := .einmaligerNichtFungiblerNft, kartenEGeldAusnahmeFuerEmt := none } = false := by
  decide

/-- Hilfsfunktion für einen Grundfall einer selbst gehosteten Adresse (ohne Smurfing). -/
def basisSelfHostedFall (einzel gesamt : Nat) (verbunden : Option Bool := some false) :
    SelbstGehosteteAdresseFall where
  einzelbetragEuro := einzel
  gesamtbetragVerbundeneEuro := gesamt
  anhaltspunkteVerbindung := verbunden
  angabenEingeholtUndAufbewahrt := true
  transferIndividuellIdentifizierbar := true
  risikoanalyseUndMinderungErfuellt := .ja
  eigentumOderKontrolleGeprueft := .nein

/-- **Beidseitiger Grenzsatz (Verification Cliff `999 / 1 000 / 1 001 EUR`) für selbst gehostete
    Adressen (Art. 14 Abs. 5 UAbs. 2 & Art. 16 Abs. 2 UAbs. 2):**
    Bei `999 EUR` und exakt `1 000 EUR` besteht keine Eigentums- und Kontrollprüfungspflicht
    (`.nein`), ab `1 001 EUR` schnellt sie auf `.ja`! -/
theorem self_hosted_verification_cliff_beidseitig (l : LesartSmurfingSelfHosted) :
    eigentumsPruefungPflichtSelfHosted l (basisSelfHostedFall 999 999) = .nein ∧
    eigentumsPruefungPflichtSelfHosted l (basisSelfHostedFall 1000 1000) = .nein ∧
    eigentumsPruefungPflichtSelfHosted l (basisSelfHostedFall 1001 1001) = .ja := by
  cases l <;> decide

/-- **Dreistufiges Schwellen-Kontrasttheorem (Fiat `1 000` vs. Self-Hosted `1 000` vs. CASP-Krypto
    Travel Rule `0`):**
    Vergleicht an den vier Kanten `0`, `1`, `1 000` und `1 001 EUR`:
    1. Bei `0` und `1 EUR`: CASP-Krypto-Travel-Rule gilt bereits (`true`), während Fiat-Überprüfung
       und Self-Hosted-Eigentumsprüfung noch `.nein` sind.
    2. Bei exakt `1 000 EUR`: CASP-Krypto-Travel-Rule gilt (`true`), Fiat-Überprüfung und
       Self-Hosted-Eigentumsprüfung sind noch `.nein`.
    3. Bei `1 001 EUR`: Alle drei Regime greifen gleichzeitig (`true` / `.ja` / `.ja`). -/
theorem dreistufiger_schwellen_kontrast :
    -- 0 EUR und 1 EUR: nur Krypto-Travel-Rule greift (0-EUR-Bagatellgrenze)
    (kryptoTravelRuleGiltFuerBetrag beispielCaspTransferInUnion 0 = true ∧
     ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 0 0) = .nein ∧
     eigentumsPruefungPflichtSelfHosted .wortlautOhneVerknuepfung (basisSelfHostedFall 0 0) = .nein) ∧
    (kryptoTravelRuleGiltFuerBetrag beispielCaspTransferInUnion 1 = true ∧
     ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 1 1) = .nein ∧
     eigentumsPruefungPflichtSelfHosted .wortlautOhneVerknuepfung (basisSelfHostedFall 1 1) = .nein) ∧
    -- Exakt 1 000 EUR: Krypto-Travel-Rule gilt, beide 1 000-EUR-Grenzen noch nicht überschritten
    (kryptoTravelRuleGiltFuerBetrag beispielCaspTransferInUnion 1000 = true ∧
     ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 1000 1000) = .nein ∧
     eigentumsPruefungPflichtSelfHosted .wortlautOhneVerknuepfung (basisSelfHostedFall 1000 1000) = .nein) ∧
    -- 1 001 EUR: alle drei Pflichtregime greifen gemeinsam
    (kryptoTravelRuleGiltFuerBetrag beispielCaspTransferInUnion 1001 = true ∧
     ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 1001 1001) = .ja ∧
     eigentumsPruefungPflichtSelfHosted .wortlautOhneVerknuepfung (basisSelfHostedFall 1001 1001) = .ja) := by
  decide

/-- **Smurfing-Asymmetrie (Fiat Art. 5–7 vs. Self-Hosted Art. 14 Abs. 5 / Art. 16 Abs. 2):**
    Bei zwei verbundenen Transfers à `600 EUR` (`1 200 EUR` gesamt):
    - Im Fiat-Regime erzwingt der ausdrückliche Verknüpfungstatbestand die Überprüfung (`.ja`).
    - Bei selbst gehosteten Adressen bleibt der bloße Normwortlaut (Art. 14 Abs. 5 / 16 Abs. 2 ohne
      Verknüpfungsklausel) bei `.nein`, während die teleologische Einbeziehung verbundener Transfers
      `.ja` liefert! -/
theorem self_hosted_smurfing_wortlaut_vs_fiat :
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 600 1200 (some true)) = .ja ∧
    eigentumsPruefungPflichtSelfHosted .wortlautOhneVerknuepfung
      (basisSelfHostedFall 600 1200 (some true)) = .nein ∧
    eigentumsPruefungPflichtSelfHosted .teleologischMitVerknuepfung
      (basisSelfHostedFall 600 1200 (some true)) = .ja := by
  decide

/-- **Strukturelle Fiktions-Asymmetrie zwischen Art. 14 Abs. 7 und Art. 16 Abs. 4:**
    Für einen Self-Hosted-Transfer von `1 500 EUR` ohne Eigentumsprüfung (`eigentumOderKontrolleGeprueft = .nein`),
    aber mit bestehendem Standard-KYC nach Art. 13 + 40 RL (EU) 2015/849:
    - Beim Originator-CASP (Art. 14 Abs. 5, 7) sperrt die fehlende Eigentumsprüfung die Ausführung
      stets (`.nein`), weil Art. 14 Abs. 7 nur Abs. 6 (nicht Abs. 5) fingiert.
    - Beim Begünstigten-CASP (Art. 16 Abs. 2, 4) sperrt die systematische Lesart ebenfalls (`.nein`),
      während der wörtliche Verweis „Absätze 2 und 3“ in Art. 16 Abs. 4 die fehlende
      Eigentumsprüfung fälschlich als erfüllt fingiert (`.ja`)! -/
theorem art16_abs4_vs_art14_abs7_asymmetrie :
    let vollDaten : KryptoTransferAngabenArt14 :=
      { inDltNetzRegistriert := true
      , originatorKontoVorhandenUndVerwendet := true
      , beguenstigterKontoVorhandenUndVerwendet := false
      , nameOriginator := true, dltAdresseOriginator := true, kontonummerOriginator := true
      , anschriftDokumentKundeOderGeburtOriginator := true
      , leiOriginatorImFormatUndBereitgestellt := false, leiOriginatorUebermittelt := false
      , nameBeguenstigter := true, dltAdresseBeguenstigter := true, kontonummerBeguenstigter := false
      , leiBeguenstigterImFormatUndBereitgestellt := false, leiBeguenstigterUebermittelt := false
      , individuelleTransaktionskennziffer := false }
    let amlKyc : AmlUeberpruefungsFiktion :=
      { identitaetNachArt13UndArt40Amld4 := true, art14Abs5Amld4Anwendbar := false }
    let sh1500 : SelbstGehosteteAdresseFall := basisSelfHostedFall 1500 1500
    -- Originator-CASP: Art. 14 Abs. 7 erfasst Abs. 5 NICHT -> gesperrt (.nein)
    darfKryptoTransferEinleitenArt14Abs8 .wortlautOhneVerknuepfung vollDaten .vorTransfer .ja
      false amlKyc (some sh1500) = .nein ∧
    -- Begünstigten-CASP (systematische Lesart): ebenfalls gesperrt (.nein)
    beguenstigterCaspUeberpruefungKonformArt16 .wortlautOhneVerknuepfung
      .systematischNurAbs3Beguenstigter false amlKyc (some sh1500) = .nein ∧
    -- Begünstigten-CASP (wörtlicher Verweis „Absätze 2 und 3“ in Art. 16 Abs. 4): fingiert (.ja)!
    beguenstigterCaspUeberpruefungKonformArt16 .wortlautOhneVerknuepfung
      .wortlautAbs2Und3 false amlKyc (some sh1500) = .ja := by
  decide

/-- **Zwischengeschaltete CASP (Art. 20 & Art. 21 Abs. 1 UAbs. 2) — doppelter Textbefund:**
    1. **Buchst.-d-Lücke:** Fehlt die Originator-Anschrift/Ausweis/Geburtsangabe (Art. 14 Abs. 1
       Buchst. d), verletzt der Datensatz Art. 14 Abs. 1 (`false`), löst aber beim zwischengeschalteten
       CASP nach Art. 20 (`Buchst. a, b und c`) keinen erkannten Mangel aus (`false`)!
    2. **Timing-Divergenz DE vs. EN/FR:** Erfolgt die Übermittlung erst nachträglich im Anschluss an
       den Transfer, erkennt die verbindliche EN/FR-Lesart einen Mangel (`true`), während der
       deutsche Wortlaut („oder im Anschluss daran“) keinen Mangel meldet (`false`). -/
theorem art20_de_vs_enFr_timing_und_buchstD_luecke :
    let datenOhneBuchstD : KryptoTransferAngabenArt14 :=
      { inDltNetzRegistriert := true
      , originatorKontoVorhandenUndVerwendet := true
      , beguenstigterKontoVorhandenUndVerwendet := true
      , nameOriginator := true, dltAdresseOriginator := true, kontonummerOriginator := true
      , anschriftDokumentKundeOderGeburtOriginator := false
      , leiOriginatorImFormatUndBereitgestellt := false, leiOriginatorUebermittelt := false
      , nameBeguenstigter := true, dltAdresseBeguenstigter := true, kontonummerBeguenstigter := true
      , leiBeguenstigterImFormatUndBereitgestellt := false, leiBeguenstigterUebermittelt := false
      , individuelleTransaktionskennziffer := false }
    -- 1. Buchst. d fehlt: Art. 14 Abs. 1 verletzt, aber Art. 20 (nur a–c) meldet keinen Mangel!
    (kryptoAngabenVollstaendigArt14 datenOhneBuchstD = false ∧
     mangelErkanntZwischengeschalteterCaspArt20 .enFrGleichzeitigOderVorab datenOhneBuchstD
       .zeitgleichMitTransfer = false) ∧
    -- 2. Nachträgliche Übermittlung: EN/FR meldet Mangel (true), DE-Wortlaut meldet keinen (false)!
    (mangelErkanntZwischengeschalteterCaspArt20 .enFrGleichzeitigOderVorab
       { datenOhneBuchstD with anschriftDokumentKundeOderGeburtOriginator := true }
       .nachtraeglichImAnschluss = true ∧
     mangelErkanntZwischengeschalteterCaspArt20 .deWortlautAuchImAnschluss
       { datenOhneBuchstD with anschriftDokumentKundeOderGeburtOriginator := true }
       .nachtraeglichImAnschluss = false) := by
  decide

/-- Art. 14 Abs. 8 sperrt ausschließlich bis zur Einhaltung von **Art. 14** selbst:
    Bei einem `10 EUR`-Transfer an eine selbst gehostete Zieladresse löst weder eine fehlende
    richtlinienrechtliche Risikominderung nach Art. 19a AMLD4 (ab 10. 7. 2027 Art. 40 AMLR) noch
    ein unpassender Übermittlungszeitpunkt nach Art. 14 Abs. 4 (mangels Empfänger-CASP) die
    Ausführungssperre des Art. 14 Abs. 8 aus (`.ja`); die fehlende AML-Risikominderung wird
    gesondert über `selfHostedRisikominderungAmlErfuellt` als `.nein` ausgewiesen. -/
theorem art14_abs8_sperre_nur_art14_nicht_art19a_oder_abs4_bei_self_hosted :
    let vollDaten : KryptoTransferAngabenArt14 :=
      { inDltNetzRegistriert := true
      , originatorKontoVorhandenUndVerwendet := true
      , beguenstigterKontoVorhandenUndVerwendet := false
      , nameOriginator := true, dltAdresseOriginator := true, kontonummerOriginator := true
      , anschriftDokumentKundeOderGeburtOriginator := true
      , leiOriginatorImFormatUndBereitgestellt := false, leiOriginatorUebermittelt := false
      , nameBeguenstigter := true, dltAdresseBeguenstigter := true, kontonummerBeguenstigter := false
      , leiBeguenstigterImFormatUndBereitgestellt := false, leiBeguenstigterUebermittelt := false
      , individuelleTransaktionskennziffer := false }
    let sh10OhneArt19a : SelbstGehosteteAdresseFall :=
      { basisSelfHostedFall 10 10 with risikoanalyseUndMinderungErfuellt := .nein }
    let keineFiktion : AmlUeberpruefungsFiktion :=
      { identitaetNachArt13UndArt40Amld4 := false, art14Abs5Amld4Anwendbar := false }
    darfKryptoTransferEinleitenArt14Abs8 .wortlautOhneVerknuepfung vollDaten
      .nachtraeglichImAnschluss .ja true keineFiktion (some sh10OhneArt19a) = .ja ∧
    selfHostedRisikominderungAmlErfuellt sh10OhneArt19a = .nein := by
  decide

/-- Art. 20 i. V. m. Art. 14 Abs. 3 (Konsistenz ohne Fehlalarm):
    1. Ein Nicht-DLT-Transfer ohne Kryptowertekonto mit individueller Transaktionskennziffer
       genügt Art. 14 Abs. 1–3 (`true`) und löst bei Art. 20 **keinen** Fehlalarm aus (`false`).
    2. Allgemein gilt für JEDEN Art.-14-vollständigen Datensatz `a`: der zwischengeschaltete
       CASP erkennt nach Art. 20 keinen Datenmangel. -/
theorem art20_kein_fehlalarm_bei_art14_abs3_transaktionskennziffer :
    let nichtDltOhneKonto : KryptoTransferAngabenArt14 :=
      { inDltNetzRegistriert := false
      , originatorKontoVorhandenUndVerwendet := false
      , beguenstigterKontoVorhandenUndVerwendet := false
      , nameOriginator := true, dltAdresseOriginator := false, kontonummerOriginator := false
      , anschriftDokumentKundeOderGeburtOriginator := true
      , leiOriginatorImFormatUndBereitgestellt := false, leiOriginatorUebermittelt := false
      , nameBeguenstigter := true, dltAdresseBeguenstigter := false, kontonummerBeguenstigter := false
      , leiBeguenstigterImFormatUndBereitgestellt := false, leiBeguenstigterUebermittelt := false
      , individuelleTransaktionskennziffer := true }
    kryptoAngabenVollstaendigArt14 nichtDltOhneKonto = true ∧
    mangelErkanntZwischengeschalteterCaspArt20 .enFrGleichzeitigOderVorab nichtDltOhneKonto
      .zeitgleichMitTransfer = false := by
  decide

theorem art14_vollstaendig_impliziert_art20_daten_ok (a : KryptoTransferAngabenArt14)
    (h : kryptoAngabenVollstaendigArt14 a = true) :
    erkennungsDatensatzZwischengeschalteterCaspArt20 a = true := by
  simp only [kryptoAngabenVollstaendigArt14, originatorAngabenVollstaendigArt14Abs1,
    beguenstigtenAngabenVollstaendigArt14Abs2, erkennungsDatensatzZwischengeschalteterCaspArt20,
    Bool.and_eq_true] at h ⊢
  exact ⟨⟨⟨h.1.1.1.1, h.1.1.1.2⟩, h.2.1.1⟩, h.2.1.2⟩

/-- Art. 17 Abs. 1 & Art. 21 Abs. 1: Bei fehlenden Angaben ist eine sofortige Freigabe ohne
    Nachforderung stets unzulässig (`.nein`), eine Zurückweisung/Rücküberweisung ohne ungebührliche
    Verzögerung stets zulässig (`.ja`), bei ungebührlicher Verzögerung unzulässig (`.nein`), und
    die Vorab-Nachforderung wegen des risikoorientierten Ermessens ehrlich `.offen`. -/
theorem art17_21_sofortfreigabe_verboten :
    caspReaktionZulaessigArt17_21 true .ja .sofortFreigebenOhneNachforderung = .nein ∧
    caspReaktionZulaessigArt17_21 true .ja .zurueckweisenOderRueckueberweisen = .ja ∧
    caspReaktionZulaessigArt17_21 true .nein .zurueckweisenOderRueckueberweisen = .nein ∧
    caspReaktionZulaessigArt17_21 true .ja .nachfordernVorBereitstellungOderWeiterleitung = .offen ∧
    caspReaktionZulaessigArt17_21 false .ja .sofortFreigebenOhneNachforderung = .ja := by
  decide

end EuLawLean.Geldtransfer
