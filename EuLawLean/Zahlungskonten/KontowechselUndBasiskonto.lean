import EuLawLean.Zahlungskonten.GeltungUndEntgelttransparenz

/-!
# Zahlungskonten-Richtlinie (PAD): Kontowechsel, Nichtdiskriminierung und Basiskonto (Art. 9–20 RL 2014/92/EU)

Rechtsakt: Richtlinie 2014/92/EU (Zahlungskonten-Richtlinie / PAD), Amtsblatt ABl. L 257 vom
28. 8. 2014, S. 214 (`32014L0092`, einzige amtliche deutsche Fassung; Berichtigungen
`32014L0092R(01)`–`R(03)` — zuletzt `R(03)` vom 10. 12. 2026 — betreffen ausschließlich
nicht-deutsche Sprachfassungen).

Text-, System-, Sprach- und Rechtsprechungsbefunde in Kapitel III–IV (`32014L0092`, abgeglichen
gegen EN und FR):
* **Art. 11 Abs. 2 (Frist & Reichweite ausstehender Verpflichtungen):**
  - Die Mindestfrist bei der grenzüberschreitenden Kontoeröffnung beträgt in DE, EN und FR
    übereinstimmend **sechs Geschäftstage** (`mindestens sechs Geschäftstage` / `at least six
    business days` / `au moins six jours ouvrables`).
  - Anders als Art. 10 Abs. 4 Buchst. e (wo offene Verpflichtungen ausschließlich die
    Kontoschließung hindern) stellt der Wortlaut des Art. 11 Abs. 2 Satz 1 in DE, EN und FR die
    Bedingung fehlender ausstehender Verpflichtungen vor sämtliche Schritte des Abs. 1 Buchst. a,
    b und c (obwohl Satz 2 nur von der Schließung spricht). Sprachhinweis zu FR: FR verwendet
    „obligations de paiement en suspens“ sowohl in Art. 10 Abs. 4 Buchst. e als auch in Art. 11
    Abs. 2 Satz 1 (gegenüber DE „ausstehende Verpflichtungen“ / EN „outstanding obligations“),
    während Art. 11 Abs. 2 Satz 2 FR von „obligations en cours“ spricht. Modelliert über
    `LesartArt11Abs2AusstehendeVerpflichtungen`.
* **Systematische Personenkreis-Asymmetrie bei Geduldeten ohne Aufenthaltstitel (Art. 2 Nr. 2,
  Art. 15 Satz 1 vs. Satz 2, Art. 16 Abs. 2 und Art. 19 Abs. 2 Buchst. d):**
  - Art. 2 Nr. 2 definiert „mit rechtmäßigem Aufenthalt in der Union“ unter Einschluss von
    Verbrauchern ohne festen Wohnsitz und Asylsuchenden, nennt jedoch **nicht** Verbraucher ohne
    Aufenthaltstitel, die aus rechtlichen oder tatsächlichen Gründen nicht abgeschoben werden
    können (Geduldete).
  - Art. 16 Abs. 2 erweitert den Anspruchskreis für das Basiskonto ausdrücklich um diese
    Geduldeten (FR und ES zählen sie innerhalb der Einschlussaufzählung auf, EN setzt sie mit
    „, and“ ab, DE verwendet „sowie“).
  - **Art. 15 Satz 1** (Antrag auf / Zugang zu einem Zahlungskonto) knüpft an „Verbraucher mit
    rechtmäßigem Aufenthalt in der Union“ (Art. 2 Nr. 2) an — hier divergieren enge und
    systematische Lesart. **Art. 15 Satz 2** („Die Bedingungen für das Unterhalten eines
    Zahlungskontos mit grundlegenden Funktionen dürfen keinesfalls diskriminierend sein“) enthält
    hingegen in DE, EN und FR **keine personelle Beschränkung** auf Art. 2 Nr. 2 und schützt
    geduldete Basiskontoinhaber unter beiden Lesarten.
  - **Art. 19 Abs. 2 Buchst. d** erlaubt die Kündigung nur, wenn der Verbraucher „keinen
    rechtmäßigen Aufenthalt **mehr**“ (EN „no longer“, FR „n’est plus“) hat — es kommt daher auf
    einen **Statuswechsel** (Vorher → Aktuell) an! Beim Wechsel Asyl → Duldung erlaubt die enge
    Lesart eine zirkuläre Kündigung (trotz fortbestehendem Art.-16-Abs.-2-Neuanspruch), während
    bei unveränderter Duldung (Duldung → Duldung) keine der beiden Lesarten eine Kündigung nach
    Buchst. d trägt; beim Wegfall der Duldung (Duldung → abschiebbar) kehrt sich das Ergebnis um.
    Modelliert über `LesartGeduldeteArt15Und19` und `aufenthaltsStatusAbs2d (vorher aktuell)`.
* **Sprachfassungsabweichung bei Art. 16 Abs. 2 UAbs. 2 & ErwG 37 (Echtes-Interesse-Vorbehalt):**
  DE nennt als Schranke für das Erfordernis eines echten Interesses die „durch die Verträge
  garantierten **Grundrechte**“ (ebenso ErwG 37 DE), während EN („fundamental freedoms“), FR
  („libertés fondamentales“), IT („libertà fondamentali“), NL („fundamentele vrijheden“) und ES
  („libertades fundamentales“) übereinstimmend die **Grundfreiheiten** der Verträge nennen
  (einheitliche Auslegung nach EuGH C-29/69 *Stauder* und C-449/93 *Rockfon*, Rn. 28).
* **EuGH-Rechtsprechung zu Kapitel III und IV:**
  - **EuGH, Urt. v. 11. 6. 2026, C-81/24, *Jenec*, ECLI:EU:C:2026:470:** Die bloße Aufnahme eines
    Verbrauchers auf die Sanktionsliste eines Drittstaats (z. B. OFAC) rechtfertigt ohne
    individuelle Risikobewertung keine Ablehnung des Basiskontos nach Art. 16 Abs. 4 PAD; zugleich
    bestätigt der EuGH die gesetzliche Umleitung von Art. 16 Abs. 4 PAD auf RL (EU) 2015/849
    (AMLD4). Modelliert über `nurDrittstaatsSanktionslisteOhneEinzelbewertung` in
    `BasiskontoAntragArt16` und `theorem art16Abs4_jenec_drittstaats_sanktionsliste`.
  - **EuGH, Urt. v. 15. 10. 2020, C-778/18, *AFUB*, ECLI:EU:C:2020:831:** Der Verlust eines
    individuellen Vorteils (z. B. Zinsnachlass bei einem Wohnimmobilienkredit nach Art. 12 Abs. 2
    Buchst. a RL 2014/17/EU) infolge der Auflösung des Zahlungskontos ist kein „Entgelt“ im Sinne
    des Art. 12 Abs. 3 PAD (und des Art. 55 Abs. 2 PSD2).
* **Art. 19 Abs. 1 (redaktionelle Auslassung von Absatz 3):**
  Art. 19 Abs. 1 unterwirft Basiskonto-Rahmenverträge der PSD1/PSD2, „sofern in den Absätzen 2
  und 4 dieses Artikels nichts anderes vorgesehen ist“, lässt aber **Absatz 3** (mitgliedstaatliche
  Missbrauchskündigungsfälle) unerwähnt — obwohl Art. 19 Abs. 4 selbst ausdrücklich auf Absatz 3
  verweist (in DE, EN und FR identisch).
* **Art. 19 Abs. 2 Buchst. b (strikte 24-Monats-Grenze):**
  DE („in mehr als 24 aufeinanderfolgenden Monaten“), EN („for more than 24 consecutive months“)
  und FR („pendant plus de vingt-quatre mois consécutifs“) verlangen übereinstimmend **streng mehr
  als 24** Monate (`> 24`, also erst ab dem 25. Monat Inaktivität).
* **Veraltete Rechtsaktsverweise (`V`):**
  Art. 10 Abs. 4 Buchst. e, Art. 10 Abs. 6, Art. 11 Abs. 2, Art. 12 Abs. 3 und Art. 19 Abs. 1
  verweisen auf die aufgehobene **RL 2007/64/EG** (aufgefangen über Art. 114 PSD2); Art. 16 Abs. 4,
  7 und 8 verweisen auf die aufgehobene **RL 2005/60/EG** (aufgefangen über Art. 66 AMLD4,
  bestätigt durch EuGH C-81/24 *Jenec*); Art. 17 Abs. 8 verweist auf **RL 2008/48/EG**
  (aufgefangen über Art. 47 CCD2 ab 20. 11. 2026).
* **Wirkungsloser deutschsprachiger Amtsblatt-Tippfehler:** Art. 9 enthält eine Wortdoppelung
  („in im Hoheitsgebiet“).

Lesarten:
* `LesartArt11Abs2AusstehendeVerpflichtungen`:
  - `wortlautBlockiertAlleSchritteABC`: Wörtliche Lesart des Art. 11 Abs. 2 Satz 1 — ausstehende
    Verpflichtungen hindern auch Schritt (a) (unentgeltliches 13-Monats-Verzeichnis) und (b).
  - `teleologischAnalogArt10Abs4eNurSchliessung`: Systematisch-teleologische Lesart im Lichte von
    Art. 11 Abs. 2 Satz 2 und Art. 10 Abs. 4 Buchst. e — ausstehende Verpflichtungen hindern nur
    die Kontoschließung (c), nicht die unentgeltliche Übermittlung des 13-Monats-Verzeichnisses (a).
* `LesartGeduldeteArt15Und19`:
  - `wortlautArt2Nr2Eng`: Enge Anknüpfung an die Legaldefinition des Art. 2 Nr. 2 — Geduldete ohne
    Aufenthaltstitel sind von Art. 16 Abs. 2 und Art. 15 Satz 2 erfasst, nicht aber vom Wortlaut
    des Art. 15 Satz 1; bei einem Statuswechsel Asyl → Duldung greift Art. 19 Abs. 2 Buchst. d
    („keinen rechtmäßigen Aufenthalt mehr“), nicht hingegen bei unveränderter Duldung oder
    Wegfall einer Duldung.
  - `systematischArt16Abs2Erweitert`: Systematische Erstreckung des erweiterten Anspruchskreises
    des Art. 16 Abs. 2 auf Art. 15 Satz 1 und Art. 19 Abs. 2 Buchst. d — bei Asyl → Duldung bleibt
    die Kündigung ausgeschlossen, während der Wegfall der Duldung (Duldung → abschiebbar)
    Buchst. d auslöst.

Modelliert:
* **Art. 9–10:** Innerstaatlicher Kontowechselservice zwischen Konten derselben Währung,
  gestaffelte Geschäftstage-Kaskade (`2` + `5` + `5` Geschäftstage, `13`-Monats-Historie, mind.
  `6` Geschäftstage Übergabepuffer nach Abs. 2 UAbs. 4, gesamter Zeitrahmen bis zum frühesten
  Ausführungsdatum `2 + 5 + 6 = 13` Geschäftstage für alternative nationale Maßnahmen nach Abs. 1
  UAbs. 2 Buchst. c, Verbot vorzeitiger Sperrung nach Abs. 6, Gemeinschaftskonto-Ermächtigung).
* **Art. 11:** Grenzüberschreitende Kontoeröffnung (`13`-Monats-Verzeichnis, Restsaldo, Schließung;
  `6` Geschäftstage Mindestfrist nach Abs. 2; Lesartendivergenz bei ausstehenden Verpflichtungen).
* **Art. 12–14:** Unentgeltlichkeit von Datenauskunft und Datenübermittlung, angemessene und
  kostenorientierte sonstige Entgelte (`Option Bool` → `.offen`; *AFUB* C-778/18 im Docstring),
  Haftung für unmittelbare finanzielle Verluste samt Ausschlussgründen (Art. 13) und
  Informationspflichten (Art. 14).
* **Art. 15–16:** Getrennte Prüfung von Art. 15 Satz 1 (Antrag/Zugang mit Personenkreis-Lesart)
  und Art. 15 Satz 2 (Bedingungen beim Unterhalten eines Basiskontos ohne personelle Beschränkung);
  Anspruch auf Zugang zum Basiskonto einschl. Wohnsitzloser, Asylsuchender und Geduldeter
  (Art. 16 Abs. 2); fakultatives „echtes Interesse“ (`Option Bool`); **10-Geschäftstage-Frist**
  (Abs. 3); enge Ablehnungsgründe (Abs. 4–6 einschl. *Jenec* C-81/24); Ablehnungsmitteilung
  (Abs. 7); Kopplungsverbot (Abs. 9).
* **Art. 17–18:** Mindestfunktionen des Basiskontos einschl. Gleichbehandlungsgebot für den
  Online-Zugang nach **Art. 17 Abs. 1 UAbs. 2** (`onlineFuerAndereVerbraucherkonten` vs.
  `basiskontoOnlineZugaenglich`), unbeschränkter Vorgangszahl (Art. 17 Abs. 4) und Abs. 7;
  unentgeltliche bzw. angemessene Entgelte (Art. 18 Abs. 1–3, ehrlich `.offen` bei Entgelt > 0).
* **Art. 19–20:** Abschließende Kündigungsgründe (sofort bei Buchst. a/c; mindestens **2 Monate**
  Vorankündigung bei Buchst. b `> 24` Monate Inaktivität, Buchst. d als Statuswechsel `vorher` →
  `aktuell`, Buchst. e und Abs. 3; Prüfung der Unionsrechtskonformität vorbehaltlich nationaler
  Zivilrechtsfolgen nach Art. 26) sowie allgemeine Informationspflichten (Art. 20 Abs. 2).

Nicht modelliert:
* Einzelne nationale Verfahren zur Überprüfung eines bestehenden Zweitkontos (Art. 16 Abs. 5
  UAbs. 2: ehrenwörtliche Erklärung als Option) sowie nationale Finanzbildungsmaßnahmen (ErwG 49).
* Optionale nationale Zusatzdienste für Basiskonten (**Art. 17 Abs. 2**), differenzierte
  Entgeltobergrenzen und Mindestzahlen von Vorgängen (**Art. 17 Abs. 5 und Abs. 6**), variierte
  Preisgestaltung für kontolose schutzbedürftige Verbraucher (**Art. 18 Abs. 4**) sowie staatliche
  Sensibilisierungsmaßnahmen (**Art. 20 Abs. 1**).
* Einzelne nationale Kriterien zur Berechnung der „angemessenen Entgelte“ nach Art. 18 Abs. 3
  und konkrete nationale Missbrauchskataloge nach Art. 16 Abs. 6 und Art. 19 Abs. 3 (ehrlich über
  `Option Bool` offen gehalten).
-/

namespace EuLawLean.Zahlungskonten

open EuLawLean

/-! ## Wörtliche Zitate (`32014L0092`, ErwG 26–48 und Art. 9–20) -/

def erwg26_keine_vertragsuebertragung : Zitat := zitat "32014L0092" "ErwG 26"
  "Der Kontowechsel sollte jedoch keine Übertragung des Vertrags vom übertragenden \
  Zahlungsdienstleister auf den empfangenden Zahlungsdienstleister umfassen."

def erwg37_echtes_interesse_ohne_anwesenheit : Zitat := zitat "32014L0092" "ErwG 37"
  "Unbeschadet der gemäß der Richtlinie 2005/60/EG erlassenen Anforderungen zur Bekämpfung von \
  Geldwäsche sollte die persönliche Anwesenheit in den Räumlichkeiten der Kreditinstitute nicht \
  erforderlich sein, um ein derartiges echtes Interesse nachzuweisen."

def erwg44_nicht_nur_online : Zitat := zitat "32014L0092" "ErwG 44"
  "Ein Zahlungskonto mit grundlegenden Funktionen sollte jedoch nicht auf die Möglichkeit der \
  Online-Nutzung beschränkt sein, da dies ein Hindernis für Verbraucher ohne Internetzugang \
  darstellen würde."

def erwg47_pruefaufwand_kein_ablehnungsgrund : Zitat := zitat "32014L0092" "ErwG 47"
  "Selbst in diesen Fällen lässt sich eine Ablehnung nur dann rechtfertigen, wenn der Verbraucher \
  die einschlägigen Rechtsvorschriften nicht einhält; sie lässt sich aber nicht deswegen \
  rechtfertigen, weil das Verfahren zur Überprüfung der Einhaltung der Rechtsvorschriften zu \
  aufwendig oder kostspielig ist."

def art9_kontowechsel : Zitat := zitat "32014L0092" "Art. 9"
  "Die Mitgliedstaaten stellen sicher, dass Zahlungsdienstleister jedem Verbraucher, der bei einem \
  in im Hoheitsgebiet des betreffenden Mitgliedstaats ansässigen Zahlungsdienstleister ein \
  Zahlungskonto eröffnet oder Inhaber eines solchen Kontos ist, einen Kontowechsel-Service gemäß \
  Artikel 10 zwischen Zahlungskonten, die in derselben Währung geführt werden, zur Verfügung \
  stellen."

def art10_1_2 : Zitat := zitat "32014L0092" "Art. 10 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass der Kontowechsel auf Wunsch des Verbrauchers vom \
  empfangenden Zahlungsdienstleister eingeleitet wird. Der Kontowechsel-Service muss mindestens \
  den Absätzen 2 bis 6 entsprechen. Die Mitgliedstaaten können alternative Maßnahmen zu den \
  Maßnahmen gemäß den Absätzen 2 bis 6 festlegen oder beibehalten, sofern dies a) klar im \
  Interesse des Verbrauchers liegt; b) dem Verbraucher keine zusätzlichen Lasten entstehen; und \
  c) der Kontowechsel höchstens denselben gesamten Zeitrahmen erfordert wie jener gemäß den \
  Absätzen 2 bis 6. (2) Der empfangende Zahlungsdienstleister nimmt den Kontowechsel vor, sobald \
  er die Ermächtigung des Verbrauchers erhalten hat. Bei zwei oder mehr Kontoinhabern ist die \
  Ermächtigung jedes Kontoinhabers einzuholen."

def art10_2_sechs_tage : Zitat := zitat "32014L0092" "Art. 10 Abs. 2"
  "Dieses Datum muss mindestens sechs Geschäftstage nach dem Tag liegen, an dem der empfangende \
  Zahlungsdienstleister die Unterlagen, die gemäß Absatz 4 vom übertragenden Zahlungsdienstleister \
  weitergegeben wurden, erhalten hat."

def art10_3_zwei_tage_13_monate : Zitat := zitat "32014L0092" "Art. 10 Abs. 3"
  "(3) Innerhalb von zwei Geschäftstagen nach Erhalt der Ermächtigung nach Absatz 2 fordert der \
  empfangende Zahlungsdienstleister den übertragenden Zahlungsdienstleister auf, folgende Schritte \
  zu unternehmen, sofern die Ermächtigung des Verbrauchers dies vorsieht: a) dem empfangenden \
  Zahlungsdienstleister und — wenn vom Verbraucher ausdrücklich gewünscht — dem Verbraucher eine \
  Liste der bestehenden Daueraufträge und die verfügbaren Informationen zu Lastschriftmandaten, \
  die bei dem Kontowechsel transferiert werden, zu übermitteln; b) dem empfangenden \
  Zahlungsdienstleister und — wenn vom Verbraucher ausdrücklich gewünscht — dem Verbraucher die \
  verfügbaren Informationen über wiederkehrende eingehende Überweisungen und vom \
  Zahlungsempfänger veranlasste Lastschriften auf dem Zahlungskonto des Verbrauchers in den \
  vorangegangenen 13 Monaten zu übermitteln;"

def art10_4_fuenf_tage : Zitat := zitat "32014L0092" "Art. 10 Abs. 4"
  "(4) Nach Erhalt einer entsprechenden Aufforderung des empfangenden Zahlungsdienstleisters \
  unternimmt der übertragende Zahlungsdienstleister folgende Schritte, sofern die Ermächtigung des \
  Verbrauchers dies vorsieht: a) er schickt innerhalb von fünf Geschäftstagen die Angaben gemäß \
  Absatz 3 Buchstaben a und b an den empfangenden Zahlungsdienstleister ab;"

def art10_4_e_schliessung : Zitat := zitat "32014L0092" "Art. 10 Abs. 4 Buchst. e"
  "e) er schließt unbeschadet des Artikels 45 Absätze 1 und 6 der Richtlinie 2007/64/EG das \
  Zahlungskonto zu dem in der Ermächtigung angegebenen Datum, sofern der Verbraucher keine \
  ausstehenden Verpflichtungen auf diesem Zahlungskonto mehr hat und die Schritte nach den \
  Buchstaben a, b und d dieses Absatzes vollzogen wurden. Der Zahlungsdienstleister setzt den \
  Verbraucher umgehend in Kenntnis, wenn das Zahlungskonto des Verbrauchers aufgrund solcher noch \
  offenen Verpflichtungen nicht geschlossen werden kann."

def art10_5_fuenf_tage : Zitat := zitat "32014L0092" "Art. 10 Abs. 5"
  "(5) Innerhalb von fünf Geschäftstagen nach Erhalt der vom übertragenden Zahlungsdienstleister \
  im Sinne des Absatzes 3 angeforderten Angaben unternimmt der empfangende Zahlungsdienstleister, \
  wie und sofern die Ermächtigung dies vorsieht, und in dem Umfang, in dem die vom übertragenden \
  Zahlungsdienstleister oder dem Verbraucher übermittelten Angaben dies dem empfangenden \
  Zahlungsdienstleister erlauben, folgende Schritte: a) er richtet die vom Verbraucher gewünschten \
  Daueraufträge ein und führt diese mit Wirkung ab dem in der Ermächtigung genannten Datum aus; \
  b) er trifft die notwendigen Vorkehrungen, um Lastschriften zu akzeptieren, und akzeptiert diese \
  mit Wirkung ab dem in der Ermächtigung angegebenen Datum; c) er informiert Verbraucher \
  gegebenenfalls über ihre gemäß Artikel 5 Absatz 3 Buchstabe d der Verordnung (EU) Nr. 260/2012 \
  geltenden Rechte;"

def art10_6_keine_sperrung : Zitat := zitat "32014L0092" "Art. 10 Abs. 6"
  "(6) Unbeschadet des Artikels 55 Absatz 2 der Richtlinie 2007/64/EG blockiert der übertragende \
  Zahlungsdienstleister Zahlungsinstrumente nicht vor dem in der Ermächtigung des Verbrauchers \
  angegebenen Datum, damit die Bereitstellung von Zahlungsdiensten für den Verbraucher im Rahmen \
  der Abwicklung des Kontowechsel-Services nicht unterbrochen wird."

def art11_1_2 : Zitat := zitat "32014L0092" "Art. 11 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass ein Zahlungsdienstleister, bei dem ein Verbraucher \
  ein Zahlungskonto unterhält, diesen nach Erhalt einer entsprechenden Aufforderung in folgender \
  Weise unterstützt, wenn ihm der Verbraucher seinen Wunsch mitteilt, bei einem in einem anderen \
  Mitgliedstaat ansässigen Zahlungsdienstleister ein Zahlungskonto zu eröffnen: a) er stellt dem \
  Verbraucher unentgeltlich ein Verzeichnis aller laufenden Daueraufträge und vom Zahler \
  veranlasste Lastschriftmandate, sofern verfügbar, und mit den verfügbaren Informationen über \
  wiederkehrende eingehende Überweisungen und vom Zahlungsempfänger veranlasste Lastschriften auf \
  dem Zahlungskonto des Verbrauchers in den vorangegangenen 13 Monaten zur Verfügung. Dieses \
  Verzeichnis verpflichtet den neuen Zahlungsdienstleister nicht, Dienstleistungen vorzusehen, die \
  er ansonsten nicht erbringt; b) er überweist jeglichen verbleibenden positiven Saldo auf dem \
  Zahlungskonto des Verbrauchers auf das bei dem neuen Zahlungsdienstleister eröffnete oder \
  geführte Zahlungskonto, vorausgesetzt die Aufforderung enthält vollständige Angaben, die die \
  Identifizierung des neuen Zahlungsdienstleisters und des Zahlungskontos des Verbrauchers \
  ermöglichen; c) er schließt das Zahlungskonto des Verbrauchers. (2) Unbeschadet des Artikels 45 \
  Absätze 1 und 6 der Richtlinie 2007/64/EG und sofern der Verbraucher auf diesem Zahlungskonto \
  keine ausstehenden Verpflichtungen mehr hat, vollzieht der Zahlungsdienstleister, bei dem der \
  Verbraucher dieses Zahlungskonto unterhält, die Schritte nach Absatz 1 Buchstaben a, b und c \
  dieses Artikels zu dem von dem Verbraucher genannten Datum, welches — sofern von den Parteien \
  nicht anders vereinbart — mindestens sechs Geschäftstage nach dem Eingang des Verbraucherwunschs \
  bei diesem Zahlungsdienstleister liegen muss. Der Zahlungsdienstleister setzt den Verbraucher \
  umgehend in Kenntnis, wenn sein Zahlungskonto aufgrund noch offener Verpflichtungen nicht \
  geschlossen werden kann."

def art12_1_4 : Zitat := zitat "32014L0092" "Art. 12 Abs. 1–4"
  "(1) Die Mitgliedstaaten stellen sicher, dass Verbraucher unentgeltlich Zugang zu ihren \
  personenbezogenen Daten im Zusammenhang mit bestehenden Daueraufträgen und Lastschriften haben, \
  die entweder vom übertragenden oder vom empfangenden Zahlungsdienstleister vorhanden sind. (2) \
  Die Mitgliedstaaten stellen sicher, dass der übertragende Zahlungsdienstleister die vom \
  empfangenden Zahlungsdienstleister angeforderten Informationen gemäß Artikel 10 Absatz 4 \
  Buchstabe a übermittelt, ohne von diesem oder von dem Verbraucher ein Entgelt dafür zu \
  verlangen. (3) Die Mitgliedstaaten stellen sicher, dass etwaige Entgelte, die der übertragende \
  Zahlungsdienstleister dem Verbraucher für die Auflösung des bei ihm geführten Zahlungskontos in \
  Rechnung stellt, gemäß Artikel 45 Absätze 2, 4 und 6 der Richtlinie 2007/64/EG festgesetzt \
  werden. (4) Die Mitgliedstaaten stellen sicher, dass etwaige Entgelte, die der übertragende oder \
  der empfangende Zahlungsdienstleister dem Verbraucher für gemäß Artikel 10 erbrachte Dienste — \
  mit Ausnahme der in den Absätzen 1 bis 3 dieses Artikels genannten Dienste — in Rechnung stellt, \
  angemessen sind und an den tatsächlichen Kosten des betreffenden Zahlungsdienstleisters \
  ausgerichtet sind."

def art13_1_2 : Zitat := zitat "32014L0092" "Art. 13 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass etwaige finanzielle Verluste, einschließlich \
  Entgelte und Zinsen, die dem Verbraucher unmittelbar dadurch entstehen, dass ein am \
  Kontowechselverfahren beteiligter Zahlungsdienstleister seinen Verpflichtungen nach Artikel 10 \
  nicht nachkommt, von diesem Zahlungsdienstleister unverzüglich ersetzt werden. (2) Die Haftung \
  nach Absatz 1 erstreckt sich nicht auf ungewöhnliche und unvorhersehbare Ereignisse, auf die der \
  Zahlungsdienstleister, der sich auf diese Ereignisse beruft, keinen Einfluss hat und deren \
  Folgen trotz allen gegenteiligen Bemühens nicht hätten vermieden werden können, oder auf Fälle, \
  in denen ein Zahlungsdienstleister durch andere rechtliche Pflichten nach Gesetzgebungsakten \
  der Union oder der Mitgliedstaaten gebunden ist."

def art14_2 : Zitat := zitat "32014L0092" "Art. 14 Abs. 2"
  "(2) Die Informationen gemäß Absatz 1 werden unentgeltlich in Papierform oder auf einem \
  dauerhaften Datenträger in allen für Verbraucher zugänglichen Geschäftsräumen des \
  Zahlungsdienstleisters bereitgestellt und außerdem jederzeit in elektronischer Form auf seiner \
  Website verfügbar gehalten und Verbrauchern auf Wunsch zur Verfügung gestellt."

def art15_nichtdiskriminierung : Zitat := zitat "32014L0092" "Art. 15"
  "Die Mitgliedstaaten stellen sicher, dass Verbraucher mit rechtmäßigem Aufenthalt in der Union, \
  wenn diese Verbraucher ein Zahlungskonto oder den Zugang zu einem solchen Konto innerhalb der \
  Union beantragen, nicht von Kreditinstituten aufgrund ihrer Staatsangehörigkeit oder ihres \
  Wohnsitzes oder aus anderen in Artikel 21 der Charta genannten Gründen diskriminiert werden. \
  Die Bedingungen für das Unterhalten eines Zahlungskontos mit grundlegenden Funktionen dürfen \
  keinesfalls diskriminierend sein."

def art16_1_3 : Zitat := zitat "32014L0092" "Art. 16 Abs. 1–3"
  "(1) Die Mitgliedstaaten stellen sicher, dass in ihrem Hoheitsgebiet Verbrauchern Zahlungskonten \
  mit grundlegenden Funktionen von allen oder einer ausreichend großen Zahl von Kreditinstituten \
  angeboten werden, damit alle Verbraucher garantierten Zugang zu einem solchen Konto haben und \
  Wettbewerbsverzerrungen vermieden werden. Die Mitgliedstaaten stellen sicher, dass \
  Zahlungskonten mit grundlegenden Funktionen nicht nur von Kreditinstituten angeboten werden, die \
  Zahlungskonten ausschließlich für eine Online-Nutzung zur Verfügung stellen. (2) Die \
  Mitgliedstaaten stellen sicher, dass Verbraucher mit rechtmäßigem Aufenthalt in der Union, \
  einschließlich Verbraucher ohne festen Wohnsitz und Asylsuchende sowie Verbraucher ohne \
  Aufenthaltstitel, die aber aus rechtlichen oder tatsächlichen Gründen nicht abgeschoben werden \
  können, das Recht haben, ein Zahlungskonto mit grundlegenden Funktionen bei in ihrem \
  Hoheitsgebiet ansässigen Kreditinstituten zu eröffnen und zu nutzen. Dieses Recht gilt \
  unabhängig vom Wohnort des Verbrauchers. Die Mitgliedstaaten dürfen unter uneingeschränkter \
  Wahrung der durch die Verträge garantierten Grundrechte vorschreiben, dass Verbraucher, die in \
  ihrem Hoheitsgebiet ein Zahlungskonto mit grundlegenden Funktionen eröffnen möchten, ihr echtes \
  Interesse daran nachweisen müssen. Die Mitgliedstaaten stellen sicher, dass die Ausübung dieses \
  Rechts für die Verbraucher nicht mit zu großen Schwierigkeiten oder Belastungen verbunden ist. \
  (3) Die Mitgliedstaaten stellen sicher, dass Kreditinstitute, die Zahlungskonten mit \
  grundlegenden Funktionen anbieten, jeweils unverzüglich und spätestens zehn Geschäftstage nach \
  Eingang eines vollständigen Antrags eines Verbrauchers auf ein Zahlungskonto mit grundlegenden \
  Funktionen das Zahlungskonto mit grundlegenden Funktionen eröffnen oder diesen Antrag ablehnen."

def art16_4_5 : Zitat := zitat "32014L0092" "Art. 16 Abs. 4–5"
  "(4) Die Mitgliedstaaten stellen sicher, dass Kreditinstitute einen Antrag auf ein Zahlungskonto \
  mit grundlegenden Funktionen ablehnen, wenn die Eröffnung eines solchen Kontos zu einer \
  Verletzung der Bestimmung über die Verhinderung der Geldwäsche und die Bekämpfung der \
  Terrorismusfinanzierung gemäß der Richtlinie 2005/60/EG führen würde. (5) Die Mitgliedstaaten \
  können Kreditinstituten, die Zahlungskonten mit grundlegenden Funktionen anbieten, erlauben, \
  einen Antrag auf ein solches Konto abzulehnen, wenn der Verbraucher bereits Inhaber eines \
  Zahlungskontos bei einem in ihrem Hoheitsgebiet ansässigen Kreditinstitut ist und er dadurch die \
  in Artikel 17 Absatz 1 genannten Dienste nutzen kann, es sei denn, der Verbraucher erklärt, dass \
  er benachrichtigt wurde, dass das Zahlungskonto geschlossen wird."

def art16_6_missbrauch : Zitat := zitat "32014L0092" "Art. 16 Abs. 6"
  "(6) Die Mitgliedstaaten dürfen weitere eng begrenzte und konkrete Fälle festlegen, in denen \
  Kreditinstitute den Antrag auf ein Zahlungskonto mit grundlegenden Funktionen ablehnen müssen \
  oder diesen ablehnen dürfen. Diese Fälle müssen sich auf in ihrem Hoheitsgebiet geltende \
  nationale Rechtsvorschriften stützen und darauf abzielen, entweder dem Verbraucher den Zugang zu \
  einem unentgeltlichen Zahlungskonto mit grundlegenden Funktionen gemäß dem Mechanismus nach \
  Artikel 25 zu erleichtern oder den Missbrauch des Rechts auf Zugang zu einem Zahlungskonto mit \
  grundlegenden Funktionen durch Verbraucher zu verhindern."

def art16_7 : Zitat := zitat "32014L0092" "Art. 16 Abs. 7"
  "(7) Die Mitgliedstaaten stellen sicher, dass das Kreditinstitut in den Fällen nach den \
  Absätzen 4, 5 und 6, nachdem es seine Entscheidung gefasst hat, den Verbraucher unmittelbar \
  schriftlich und unentgeltlich über die Ablehnung und die genauen Gründe für die Ablehnung \
  informiert, es sei denn, eine solche Mitteilung würde den Zielen der nationalen Sicherheit, der \
  öffentlichen Ordnung oder der Richtlinie 2005/60/EG zuwiderlaufen. Im Falle einer Ablehnung \
  informiert das Kreditinstitut den Verbraucher über das Verfahren zum Einlegen einer Beschwerde \
  gegen die Ablehnung und über sein Recht, sich an die einschlägige zuständige Behörde und an die \
  benannte Stelle zur alternativen Streitbeilegung zu wenden, und teilt die einschlägigen \
  Kontaktdaten mit."

def art16_9_kopplungsverbot : Zitat := zitat "32014L0092" "Art. 16 Abs. 9"
  "(9) Die Mitgliedstaaten stellen sicher, dass der Zugang zu einem Zahlungskonto mit grundlegenden \
  Funktionen nicht vom Erwerb zusätzlicher Dienste oder von Geschäftsanteilen an dem \
  Kreditinstitut abhängig gemacht wird, außer wenn Letzteres von allen Kunden des Kreditinstituts \
  verlangt wird."

def art17_1 : Zitat := zitat "32014L0092" "Art. 17 Abs. 1"
  "(1) Die Mitgliedstaaten stellen sicher, dass ein Zahlungskonto mit grundlegenden Funktionen \
  folgende Dienste umfasst: a) Dienste, die sämtliche zur Eröffnung, Führung und Schließung eines \
  Zahlungskontos erforderlichen Vorgänge ermöglichen; b) Dienste, die die Einzahlung eines \
  Geldbetrags auf ein Zahlungskonto ermöglichen; c) Dienste, die innerhalb der Union Barabhebungen \
  von einem Zahlungskonto an einem Schalter sowie während und außerhalb der Öffnungszeiten des \
  Kreditinstituts an Geldautomaten ermöglichen; d) Ausführung folgender Zahlungsvorgänge innerhalb \
  der Union: i) Lastschriften; ii) Zahlungsvorgänge mit Zahlungskarten, einschließlich \
  Online-Zahlungen; iii) Überweisungen einschließlich Daueraufträgen an, soweit vorhanden, \
  Terminals und Schaltern oder über das Online-System des Kreditinstituts. Kreditinstitute bieten \
  die in Unterabsatz 1 Buchstaben a bis d genannten Dienste in dem Umfang an, in dem sie sie \
  bereits für Verbraucher anbieten, die Inhaber anderer Zahlungskonten als jener mit grundlegenden \
  Funktionen sind."

def art17_4 : Zitat := zitat "32014L0092" "Art. 17 Abs. 4"
  "(4) Die Mitgliedstaaten stellen sicher, dass Verbraucher über ein Zahlungskonto mit \
  grundlegenden Funktionen Vorgänge in Bezug auf die Dienste nach Absatz 1 in unbeschränkter Zahl \
  ausführen können."

def art17_7_8 : Zitat := zitat "32014L0092" "Art. 17 Abs. 7–8"
  "(7) Die Mitgliedstaaten stellen sicher, dass der Verbraucher über sein Zahlungskonto mit \
  grundlegenden Funktionen Zahlungsvorgänge in den Geschäftsräumen des Kreditinstituts und/oder — \
  sofern verfügbar — über das Online-System des Kreditinstituts abwickeln und in Auftrag geben \
  kann. (8) Unbeschadet der Anforderungen der Richtlinie 2008/48/EG können die Mitgliedstaaten \
  Kreditinstituten erlauben, auf Wunsch des Verbrauchers im Zusammenhang mit einem Zahlungskonto \
  mit grundlegenden Funktionen eine Überziehungsmöglichkeit bereitzustellen. Die Mitgliedstaaten \
  können den Höchstbetrag und die maximale Dauer einer solchen Überziehung festlegen. Der Zugang \
  zu dem Zahlungskonto mit grundlegenden Funktionen oder dessen Nutzung darf nicht durch den \
  Erwerb solcher Kreditprodukte beschränkt oder an den Erwerb solcher Produkte gebunden sein."

def art18_1_3 : Zitat := zitat "32014L0092" "Art. 18 Abs. 1–3"
  "(1) Die Mitgliedstaaten stellen sicher, dass Kreditinstitute die Dienste nach Artikel 17 \
  unentgeltlich oder gegen ein angemessenes Entgelt anbieten. (2) Die Mitgliedstaaten stellen \
  sicher, dass die Entgelte, die dem Verbraucher aufgrund der Nichteinhaltung seiner \
  Verpflichtungen aus dem Rahmenvertrag in Rechnung gestellt werden, angemessen sind. (3) Die \
  Mitgliedstaaten stellen sicher, dass bei der Festlegung der angemessenen Entgelte gemäß den \
  Absätzen 1 und 2 mindestens die folgenden Kriterien berücksichtigt werden: a) die nationalen \
  Einkommensniveaus; b) die durchschnittlichen Entgelte, die von Kreditinstituten in dem \
  betreffenden Mitgliedstaat für Dienste im Zusammenhang mit Zahlungskonten verlangt werden."

def art19_1_5 : Zitat := zitat "32014L0092" "Art. 19 Abs. 1–5"
  "(1) Rahmenverträge über den Zugang zu einem Zahlungskonto mit grundlegenden Funktionen \
  unterliegen der Richtlinie 2007/64/EG, sofern in den Absätzen 2 und 4 dieses Artikels nichts \
  anderes vorgesehen ist. (2) Das Kreditinstitut darf einen Rahmenvertrag nur dann einseitig \
  kündigen, wenn mindestens eine der folgenden Bedingungen erfüllt ist: a) der Verbraucher hat das \
  Zahlungskonto absichtlich für illegale Zwecke genutzt; b) über das Zahlungskonto wurde in mehr \
  als 24 aufeinanderfolgenden Monaten kein Zahlungsvorgang abgewickelt; c) der Verbraucher hat \
  unrichtige Angaben gemacht, um das Zahlungskonto mit grundlegenden Funktionen eröffnen zu \
  können, wobei ihm dieses Recht bei Vorlage der richtigen Angaben verwehrt worden wäre; d) der \
  Verbraucher hat in der Union keinen rechtmäßigen Aufenthalt mehr; e) der Verbraucher hat in der \
  Folge ein zweites Zahlungskonto, das ihm die Nutzung der in Artikel 17 Absatz 1 genannten \
  Dienste ermöglicht, in dem Mitgliedstaat eröffnet, in dem er bereits Inhaber eines \
  Zahlungskontos mit grundlegenden Funktionen ist. (3) Die Mitgliedstaaten dürfen weitere eng \
  begrenzte und konkrete Fälle festlegen, in denen ein Rahmenvertrag über ein Zahlungskonto mit \
  grundlegenden Funktionen einseitig vom Kreditinstitut gekündigt werden darf. Diese Fälle müssen \
  sich auf in ihrem Hoheitsgebiet geltende nationale Rechtsvorschriften stützen und darauf \
  abzielen, den Missbrauch des Rechts auf Zugang zu einem Zahlungskonto mit grundlegenden \
  Funktionen durch Verbraucher zu verhindern. (4) Die Mitgliedstaaten stellen sicher, dass ein \
  Kreditinstitut bei Kündigung des Vertrags über die Führung eines Zahlungskontos mit \
  grundlegenden Funktionen aus einem oder mehreren der in Absatz 2 Buchstaben b, d und e sowie \
  Absatz 3 genannten Gründen den Verbraucher mindestens zwei Monate vor Inkrafttreten der \
  Kündigung schriftlich und unentgeltlich über die Gründe und die Rechtfertigung der Kündigung \
  unterrichtet, es sei denn, eine solche Mitteilung würde den Zielen der nationalen Sicherheit \
  oder der öffentlichen Ordnung zuwiderlaufen. Kündigt das Kreditinstitut den Vertrag gemäß \
  Absatz 2 Buchstaben a oder c, so ist die Kündigung sofort wirksam. (5) In der \
  Kündigungsmitteilung wird der Verbraucher gegebenenfalls über das Verfahren zum Einlegen einer \
  Beschwerde gegen die Kündigung und über sein Recht, sich an die einschlägige zuständige Behörde \
  und an die benannte Stelle zur alternativen Streitbeilegung zu wenden, informiert; ferner werden \
  ihm darin die einschlägigen Kontaktdaten mitgeteilt."

def art20_2_info : Zitat := zitat "32014L0092" "Art. 20 Abs. 2"
  "(2) Die Mitgliedstaaten stellen sicher, dass Kreditinstitute Verbrauchern zugängliche \
  Informationen und Unterstützung in Bezug auf die spezifischen Merkmale der angebotenen \
  Zahlungskonten mit grundlegenden Funktionen sowie die damit verbundenen Entgelte und \
  Nutzungsbedingungen unentgeltlich zur Verfügung stellen. Die Mitgliedstaaten stellen ferner \
  sicher, dass in den Informationen deutlich gemacht wird, dass der Zugang zu einem Zahlungskonto \
  mit grundlegenden Funktionen nicht an den obligatorischen Erwerb zusätzlicher Dienste gebunden \
  ist."

/-! ## Innerstaatlicher Kontowechsel und Geschäftstage-Kaskade (Art. 9–10) -/

/-- Art. 10 Abs. 3: Höchstfrist für die Aufforderung des empfangenden an den übertragenden ZDL
    nach Erhalt der Ermächtigung — **2 Geschäftstage**. -/
def fristAnfrageEmpfangenderZdlTageArt10Abs3 : Nat := 2

/-- Art. 10 Abs. 4 Buchst. a: Höchstfrist für die Übermittlung der Informationen durch den
    übertragenden ZDL — **5 Geschäftstage**. -/
def fristUebermittlungUebertragenderZdlTageArt10Abs4 : Nat := 5

/-- Art. 10 Abs. 3 Buchst. b und Art. 11 Abs. 1 Buchst. a: Mindestzeitraum für die Übersicht
    wiederkehrender eingehender Überweisungen und Lastschriften — **13 Monate**. -/
def rueckblickHistorieMonateArt10Und11 : Nat := 13

/-- Art. 10 Abs. 5: Höchstfrist für die Einrichtung von Daueraufträgen, Lastschriften und
    Benachrichtigungen beim empfangenden ZDL nach Eingang der Angaben — **5 Geschäftstage**. -/
def fristEinrichtungEmpfangenderZdlTageArt10Abs5 : Nat := 5

/-- Art. 10 Abs. 2 UAbs. 4: Mindestabstand zwischen Eingang der Unterlagen aus Abs. 4 beim
    empfangenden ZDL und dem vom Verbraucher bestimmten Ausführungsdatum — **6 Geschäftstage**. -/
def mindestPufferAusfuehrungsdatumTageArt10Abs2 : Nat := 6

/-- Gesamter gesetzlicher Einrichtungs-Zeitrahmen der Art.-10-Kaskade (`2 + 5 + 5 = 12`
    Geschäftstage; bis zum frühesten Ausführungsdatum nach Abs. 2 UAbs. 4 `2 + 5 + 6 = 13`
    Geschäftstage). -/
def gesamtEinrichtungsTageArt10 : Nat :=
  fristAnfrageEmpfangenderZdlTageArt10Abs3 +
  fristUebermittlungUebertragenderZdlTageArt10Abs4 +
  fristEinrichtungEmpfangenderZdlTageArt10Abs5

/-- Frühester gesetzlicher Ausführungszeitpunkt der Art.-10-Kaskade (`2 + 5 + 6 = 13`
    Geschäftstage ab Erhalt der Ermächtigung bei vollständiger Fristausschöpfung). -/
def fruehestesAusfuehrungsdatumTageArt10 : Nat :=
  fristAnfrageEmpfangenderZdlTageArt10Abs3 +
  fristUebermittlungUebertragenderZdlTageArt10Abs4 +
  mindestPufferAusfuehrungsdatumTageArt10Abs2

/-- Art. 11 Abs. 2: Mindestabstand zwischen Eingang des Verbraucherwunschs und Ausführungsdatum
    bei der grenzüberschreitenden Kontoeröffnung (sofern nicht anders vereinbart) —
    **6 Geschäftstage** (in DE, EN und FR übereinstimmend!). -/
def mindestFristGrenzueberschreitendTageArt11Abs2 : Nat := 6

/-- Art. 9: Besteht ein Anspruch auf den innerstaatlichen Kontowechsel-Service nach Art. 10?
    Erfordert Verbrauchereigenschaft, ein von Art. 1 Abs. 6 erfasstes Konto, Ansässigkeit *beider*
    ZDL in *demselben* Mitgliedstaat sowie Führung *beider* Konten in *derselben* Währung. -/
def anspruchInnerstaatlicherWechselArt9 (verbraucher : Bool) (kontoErfasst : Bool)
    (mitgliedstaatUebertragend mitgliedstaatEmpfangend : Mitgliedstaat)
    (selbeWaehrung : Bool) : Bool :=
  verbraucher && kontoErfasst && (mitgliedstaatUebertragend == mitgliedstaatEmpfangend) && selbeWaehrung

/-- Sachverhalt zur Prüfung des Ablaufs eines innerstaatlichen Kontowechsels nach Art. 10 Abs. 2–6. -/
structure KontowechselKaskadeAnfrageArt10 where
  /-- Art. 10 Abs. 2 Satz 2: Liegt die Ermächtigung *jedes* Kontoinhabers (bei Gemeinschaftskonten
      aller Inhaber) in zulässiger Sprache vor? -/
  ermaechtigungAllerKontoinhaber : Bool
  /-- Art. 10 Abs. 3: Geschäftstage bis zur Aufforderung des empfangenden an den übertragenden ZDL
      (`≤ 2`). -/
  tageAnfrageEmpfangenderZdl : Nat
  /-- Art. 10 Abs. 4 Buchst. a: Geschäftstage bis zur Absendung der Angaben durch den
      übertragenden ZDL (`≤ 5`). -/
  tageUebermittlungUebertragenderZdl : Nat
  /-- Art. 10 Abs. 3 Buchst. b: Zeitraum (in Monaten) der übermittelten Übersicht wiederkehrender
      eingehender Überweisungen und Lastschriften (`≥ 13`). -/
  uebermittelteHistorieMonate : Nat
  /-- Art. 10 Abs. 5: Geschäftstage bis zur Einrichtung / Benachrichtigung (bzw. Musterschreiben)
      beim empfangenden ZDL nach Erhalt der Unterlagen (`≤ 5`). -/
  tageEinrichtungEmpfangenderZdl : Nat
  /-- Art. 10 Abs. 2 UAbs. 4: Abstand (in Geschäftstagen) des Ausführungsdatums vom Tag des
      Eingangs der Unterlagen nach Abs. 4 beim empfangenden ZDL (`≥ 6`). -/
  pufferAusfuehrungsdatumTage : Nat
  /-- Art. 10 Abs. 6: Hat der übertragende ZDL Zahlungsinstrumente *vor* dem in der Ermächtigung
      angegebenen Datum gesperrt (ohne Rechtfertigung nach Art. 55 Abs. 2 PSD1 / Art. 68 Abs. 2
      PSD2)? -/
  unberechtigteVorzeitigeSperrung : Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 2–6: Wurden die gesetzliche Geschäftstage-Kaskade, die 13-Monats-Historie, der
    6-Geschäftstage-Puffer und das Sperrverbot eingehalten? -/
def kontowechselKaskadeFristgerechtArt10 (k : KontowechselKaskadeAnfrageArt10) : Bool :=
  k.ermaechtigungAllerKontoinhaber &&
  k.tageAnfrageEmpfangenderZdl ≤ fristAnfrageEmpfangenderZdlTageArt10Abs3 &&
  k.tageUebermittlungUebertragenderZdl ≤ fristUebermittlungUebertragenderZdlTageArt10Abs4 &&
  k.uebermittelteHistorieMonate ≥ rueckblickHistorieMonateArt10Und11 &&
  k.tageEinrichtungEmpfangenderZdl ≤ fristEinrichtungEmpfangenderZdlTageArt10Abs5 &&
  k.pufferAusfuehrungsdatumTage ≥ mindestPufferAusfuehrungsdatumTageArt10Abs2 &&
  !k.unberechtigteVorzeitigeSperrung

/-- Art. 10 Abs. 4 Buchst. e: Ist die Schließung des Altkontos durch den übertragenden ZDL
    zulässig und pflichtgemäß erfolgt? Offene Verpflichtungen hindern die Kontoschließung, lösen
    aber die Pflicht zur umgehenden Information des Verbrauchers aus (hindern jedoch *nicht* die
    Datenübermittlung nach Buchst. a!). -/
def altekontoSchliessungZulaessigArt10Abs4e (schritteABDVollzogen : Bool)
    (ausstehendeVerpflichtungen : Bool) : Bool :=
  schritteABDVollzogen && !ausstehendeVerpflichtungen

/-- Art. 10 Abs. 1 UAbs. 2: Sind alternative nationale Kontowechselmaßnahmen zulässig?
    Erforderlich sind (a) klares Verbraucherinteresse (`Option Bool`), (b) keine zusätzlichen Lasten
    (`Option Bool`) und (c) höchstens derselbe gesamte Zeitrahmen wie nach Abs. 2–6
    (EN: „switching is completed within, at the most, the same overall time-frame“, d. h. bis zum
    frühesten Ausführungsdatum nach Abs. 2 UAbs. 4 `2 + 5 + 6 = 13` Geschäftstage —
    `fruehestesAusfuehrungsdatumTageArt10`; die bloße Einrichtungssumme nach Abs. 3–5 beträgt
    `2 + 5 + 5 = 12` Geschäftstage). -/
def alternativeMassnahmeZulaessigArt10Abs1 (klarImVerbraucherinteresse : Option Bool)
    (keineZusaetzlichenLasten : Option Bool) (gesamtZeitrahmenTage : Nat) : Ergebnis :=
  if gesamtZeitrahmenTage > fruehestesAusfuehrungsdatumTageArt10 then
    .nein
  else
    ergebnisUnd (vonOption klarImVerbraucherinteresse) (vonOption keineZusaetzlichenLasten)

/-! ## Grenzüberschreitende Kontoeröffnung (Art. 11) und Entgelte / Haftung (Art. 12–14) -/

/-- Explizite Lesarten zur Reichweite der Klausel „sofern der Verbraucher auf diesem Zahlungskonto
    keine ausstehenden Verpflichtungen mehr hat“ in **Art. 11 Abs. 2 Satz 1** (im Vergleich zu
    Art. 11 Abs. 2 Satz 2 und Art. 10 Abs. 4 Buchst. e). -/
inductive LesartArt11Abs2AusstehendeVerpflichtungen where
  /-- **Wörtliche Lesart (Art. 11 Abs. 2 Satz 1):** Da der Vorbehalt vor sämtlichen „Schritten nach
      Absatz 1 Buchstaben a, b und c“ steht, blockieren ausstehende Verpflichtungen selbst die
      unentgeltliche Übermittlung des 13-Monats-Verzeichnisses nach Buchst. a. -/
  | wortlautBlockiertAlleSchritteABC
  /-- **Systematisch-teleologische Lesart (Satz 2 & Analogie zu Art. 10 Abs. 4 Buchst. e):**
      Ausstehende Verpflichtungen hindern nur die Kontoschließung (c), nicht aber die
      unentgeltliche Bereitstellung des 13-Monats-Verzeichnisses (a). -/
  | teleologischAnalogArt10Abs4eNurSchliessung
deriving DecidableEq, Repr

/-- Sachverhalt zur grenzüberschreitenden Kontoeröffnungs-Unterstützung nach Art. 11 Abs. 1–2. -/
structure GrenzueberschreitendeUnterstuetzungArt11 where
  /-- Mitgliedstaat des bisherigen Zahlungsdienstleisters. -/
  bisherigerMS : Mitgliedstaat
  /-- Mitgliedstaat des neuen Zahlungsdienstleisters (muss ein *anderer* MS sein, Abs. 1). -/
  neuerMS : Mitgliedstaat
  /-- Abstand des vom Verbraucher genannten Datums nach Eingang des Wunschs in Geschäftstagen
      (`≥ 6`, sofern nichts anderes vereinbart). -/
  abstandGeschTage : Nat
  /-- Haben die Parteien eine kürzere Frist ausdrücklich vereinbart („sofern von den Parteien
      nicht anders vereinbart“)? -/
  kuerzereFristVereinbart : Bool
  /-- Hat der Verbraucher auf dem bisherigen Konto noch ausstehende Verpflichtungen? -/
  ausstehendeVerpflichtungen : Bool
  /-- Enthält die Aufforderung vollständige Angaben zur Identifizierung des neuen ZDL und Kontos
      (erforderlich für Restsaldo-Überweisung nach Buchst. b)? -/
  vollstaendigeIdentifizierungsangaben : Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 1–2: Besteht Anspruch auf das unentgeltliche 13-Monats-Verzeichnis nach Abs. 1
    Buchst. a zum genannten Datum (unter der gewählten Lesart zu ausstehenden Verpflichtungen)? -/
def anspruchGrenzueberschreitendesVerzeichnisArt11a
    (l : LesartArt11Abs2AusstehendeVerpflichtungen)
    (a : GrenzueberschreitendeUnterstuetzungArt11) : Bool :=
  let grenzueberschreitend := a.bisherigerMS != a.neuerMS
  let fristOk :=
    a.kuerzereFristVereinbart || a.abstandGeschTage ≥ mindestFristGrenzueberschreitendTageArt11Abs2
  if !grenzueberschreitend || !fristOk then
    false
  else
    match l with
    | .wortlautBlockiertAlleSchritteABC => !a.ausstehendeVerpflichtungen
    | .teleologischAnalogArt10Abs4eNurSchliessung => true

/-- Art. 11 Abs. 1 Buchst. c und Abs. 2: Besteht Anspruch auf Schließung des Altkontos?
    Bei ausstehenden Verpflichtungen unter *beiden* Lesarten ausgeschlossen (mit Pflicht zur
    umgehenden Information des Verbrauchers). -/
def anspruchGrenzueberschreitendeSchliessungArt11c
    (a : GrenzueberschreitendeUnterstuetzungArt11) : Bool :=
  (a.bisherigerMS != a.neuerMS) &&
  (a.kuerzereFristVereinbart || a.abstandGeschTage ≥ mindestFristGrenzueberschreitendTageArt11Abs2) &&
  !a.ausstehendeVerpflichtungen

/-- Leistungskategorie für die Entgeltprüfung beim Kontowechsel nach Art. 12 Abs. 1–4. -/
inductive KontowechselEntgeltArt12 where
  /-- Art. 12 Abs. 1: Zugang des Verbrauchers zu personenbezogenen Daten bzgl. Daueraufträgen und
      Lastschriften — **zwingend unentgeltlich**. -/
  | datenzugangVerbraucherAbs1
  /-- Art. 12 Abs. 2: Übermittlung der Informationen nach Art. 10 Abs. 4 Buchst. a an den
      empfangenden ZDL — **zwingend unentgeltlich**. -/
  | datenuebermittlungUebertragenderZdlAbs2
  /-- Art. 12 Abs. 3: Auflösung des Zahlungskontos — maßgeblich Art. 45 Abs. 2, 4, 6 RL 2007/64/EG
      (umgeleitet auf Art. 55 PSD2). -/
  | kontoaufloesungAbs3
  /-- Art. 12 Abs. 4: Sonstige gemäß Art. 10 erbrachte Kontowechseldienste — Entgelt muss
      **angemessen und an tatsächlichen Kosten ausgerichtet** sein. -/
  | sonstigerKontowechseldienstAbs4
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1–4: Ist das für den Kontowechseldienst verlangte Entgelt (`entgeltCent`) zulässig?
    * Abs. 1 und 2: nur bei `0` Cent zulässig (`.ja`), jedes Entgelt `> 0` ist verboten (`.nein`).
    * Abs. 3: richtet sich nach PSD2 Art. 55 (vormals PSD1 Art. 45) → `psd2KonformAbs3`.
      Rechtsprechungshinweis (**EuGH, Urt. v. 15. 10. 2020, C-778/18, *AFUB*,
      ECLI:EU:C:2020:831**, Tenor Nr. 2): Der Verlust eines individuellen Vorteils (z. B. eines
      Zinsnachlasses bei einem Wohnimmobilienkredit nach Art. 12 Abs. 2 Buchst. a RL 2014/17/EU)
      infolge der Kontoauflösung stellt **kein „Entgelt“** im Sinne des Art. 12 Abs. 3 PAD (und
      Art. 55 Abs. 2 PSD2) dar; dieses Modell erfasst ausschließlich Geldentgelte (`entgeltCent`).
    * Abs. 4: `0` Cent stets `.ja`; bei `> 0` Cent hängt die Zulässigkeit an der unbestimmten
      Wertung „angemessen und an den tatsächlichen Kosten ausgerichtet“ → ehrlich `.offen` bei
      `none`! -/
def kontowechselEntgeltZulaessigArt12 (art : KontowechselEntgeltArt12) (entgeltCent : Cent)
    (psd2KonformAbs3 : Option Bool := none)
    (angemessenUndKostenorientiertAbs4 : Option Bool := none) : Ergebnis :=
  match art with
  | .datenzugangVerbraucherAbs1 | .datenuebermittlungUebertragenderZdlAbs2 =>
    vonBool (entgeltCent == 0)
  | .kontoaufloesungAbs3 =>
    if entgeltCent == 0 then .ja else vonOption psd2KonformAbs3
  | .sonstigerKontowechseldienstAbs4 =>
    if entgeltCent == 0 then .ja else vonOption angemessenUndKostenorientiertAbs4

/-- Art. 13 Abs. 1–2: Besteht ein Anspruch auf unverzüglichen Ersatz unmittelbarer finanzieller
    Verluste (einschl. Entgelte und Zinsen) wegen einer Pflichtverletzung nach Art. 10? -/
def ersatzanspruchKontowechselArt13 (pflichtverletzungArt10 : Bool)
    (unmittelbarerFinanziellerVerlust : Bool)
    (hoehereGewaltUngewoehnlichUnvorhersehbar : Option Bool)
    (entgegenstehendeGesetzlichePflicht : Option Bool) : Ergebnis :=
  if !pflichtverletzungArt10 || !unmittelbarerFinanziellerVerlust then
    .nein
  else
    let ausnahme :=
      ergebnisOder (vonOption hoehereGewaltUngewoehnlichUnvorhersehbar)
        (vonOption entgegenstehendeGesetzlichePflicht)
    ergebnisNicht ausnahme

/-! ## Nichtdiskriminierung (Art. 15) und Basiskonto (Art. 16–20) -/

/-- Aufenthaltsstatus des Verbrauchers für Art. 2 Nr. 2, Art. 15, Art. 16 Abs. 2 und Art. 19 Abs. 2
    Buchst. d. -/
inductive AufenthaltsStatusUnion where
  /-- Unionsbürger mit Aufenthaltsrecht in einem Mitgliedstaat (z. B. RL 2004/38/EG). -/
  | unionsbuergerMitAufenthaltsrecht
  /-- Drittstaatsangehöriger mit unions- oder nationalrechtlichem Aufenthaltsrecht. -/
  | drittstaatsangehoerigerMitAufenthaltsrecht
  /-- Verbraucher ohne festen Wohnsitz mit Aufenthaltsrecht (Art. 2 Nr. 2 & Art. 16 Abs. 2). -/
  | ohneFestenWohnsitz
  /-- Asylsuchender i. S. d. Genfer Flüchtlingskonvention (Art. 2 Nr. 2 & Art. 16 Abs. 2). -/
  | asylsuchender
  /-- Verbraucher ohne Aufenthaltstitel, dessen Abschiebung aus rechtlichen oder tatsächlichen
      Gründen unmöglich ist (**Geduldeter**): ausdrücklich in **Art. 16 Abs. 2** genannt, aber
      **nicht** in der Legaldefinition des **Art. 2 Nr. 2**! -/
  | geduldetOhneAufenthaltstitelNichtAbschiebbar
  /-- Kein rechtmäßiger Aufenthalt in der Union und keine Duldung / Abschiebungshindernis. -/
  | keinRechtmaessigerAufenthalt
  /-- Aufenthaltsstatus ungeklärt (`→ .offen`). -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Explizite Lesarten zur systematischen Asymmetrie bei **Geduldeten ohne Aufenthaltstitel**
    zwischen Art. 2 Nr. 2, Art. 15 Satz 1, Art. 16 Abs. 2 und Art. 19 Abs. 2 Buchst. d. -/
inductive LesartGeduldeteArt15Und19 where
  /-- **Enge Wortlautlesart (Legaldefinition Art. 2 Nr. 2):** Geduldete ohne Aufenthaltstitel sind
      von Art. 16 Abs. 2 und Art. 15 Satz 2 (keine personelle Beschränkung), nicht aber vom Wortlaut
      des Art. 15 Satz 1 („rechtmäßiger Aufenthalt“) erfasst; bei Art. 19 Abs. 2 Buchst. d löst ein
      Statuswechsel aus dem Art.-2-Nr.-2-Kreis in die Duldung (z. B. Asyl → Duldung) den
      Kündigungsgrund („keinen rechtmäßigen Aufenthalt **mehr**“) aus, nicht aber eine
      unveränderte Duldung. -/
  | wortlautArt2Nr2Eng
  /-- **Systematisch-teleologische Lesart (Einheit mit Art. 16 Abs. 2):** Der erweiterte
      Anspruchskreis des Art. 16 Abs. 2 erstreckt sich auf Art. 15 Satz 1 und auf Art. 19 Abs. 2
      Buchst. d: Solange der Verbraucher unter Art. 16 Abs. 2 fällt (auch beim Wechsel Asyl →
      Duldung), greift Art. 19 Abs. 2 Buchst. d nicht; erst beim Wegfall des Art.-16-Abs.-2-Status
      (z. B. Duldung → abschiebbar) ist die Kündigung zulässig. -/
  | systematischArt16Abs2Erweitert
deriving DecidableEq, Repr

/-- Art. 2 Nr. 2: Liegt „rechtmäßiger Aufenthalt in der Union“ nach der strengen Legaldefinition
    des Art. 2 Nr. 2 vor? -/
def hatRechtmaessigenAufenthaltArt2Nr2 : AufenthaltsStatusUnion → Ergebnis
  | .unionsbuergerMitAufenthaltsrecht
  | .drittstaatsangehoerigerMitAufenthaltsrecht
  | .ohneFestenWohnsitz
  | .asylsuchender => .ja
  | .geduldetOhneAufenthaltstitelNichtAbschiebbar
  | .keinRechtmaessigerAufenthalt => .nein
  | .ungeklaert => .offen

/-- Art. 16 Abs. 2: Gehört der Verbraucher zum erweiterten Anspruchskreis für ein Zahlungskonto
    mit grundlegenden Funktionen (inkl. Geduldete ohne Aufenthaltstitel, die aus rechtlichen oder
    tatsächlichen Gründen nicht abgeschoben werden können)? -/
def imAnspruchskreisBasiskontoArt16Abs2 : AufenthaltsStatusUnion → Ergebnis
  | .geduldetOhneAufenthaltstitelNichtAbschiebbar => .ja
  | s => hatRechtmaessigenAufenthaltArt2Nr2 s

/-- Diskriminierungsgrund nach Art. 15 (Staatsangehörigkeit, Wohnsitz oder anderer Grund nach
    Art. 21 der Grundrechtecharta). -/
inductive DiskriminierungsgrundArt15 where
  | staatsangehoerigkeit
  | wohnsitz
  | andererGrundArt21Charta
  | keinVerbotenerGrund
deriving DecidableEq, Repr

/-- Regelungsgegenstand innerhalb des Art. 15 PAD (Trennung von Satz 1 und Satz 2):
    * `antragOderZugangSatz1`: Art. 15 Satz 1 — Antrag auf ein Zahlungskonto oder Zugang zu einem
      solchen Konto (knüpft an „Verbraucher mit rechtmäßigem Aufenthalt in der Union“ an →
      Lesartendivergenz bei Geduldeten!).
    * `bedingungenUnterhaltenBasiskontoSatz2`: Art. 15 Satz 2 („Die Bedingungen für das Unterhalten
      eines Zahlungskontos mit grundlegenden Funktionen dürfen keinesfalls diskriminierend sein“) —
      enthält in DE, EN und FR **keine** personelle Beschränkung auf Art. 2 Nr. 2 und schützt
      geduldete Basiskontoinhaber daher unter *beiden* Lesarten! -/
inductive GegenstandArt15 where
  | antragOderZugangSatz1
  | bedingungenUnterhaltenBasiskontoSatz2
deriving DecidableEq, Repr

/-- Art. 15: Ist eine Ungleichbehandlung durch den Anbieter beim Antrag/Zugang (Satz 1) oder bei
    den Bedingungen für das Unterhalten eines Basiskontos (Satz 2) verboten?
    * Gilt zwingend für Kreditinstitute (Art. 1 Abs. 4 Satz 1), für CRD-Art.-2-Abs.-5-Unternehmen
      vorbehaltlich nationaler Ausnahme (`nationaleAusnahmeCrdArt2Abs5`, Default `none` → `.offen`)
      sowie für sonstige ZDL nur bei nationaler Ausweitung nach Art. 1 Abs. 4 UAbs. 2
      (`nationaleAusweitungKapIV`, Default `none` → `.offen`).
    * Bei **Art. 15 Satz 1** (`antragOderZugangSatz1`) hängt der Schutz von Geduldeten an
      `LesartGeduldeteArt15Und19`; bei **Art. 15 Satz 2**
      (`bedingungenUnterhaltenBasiskontoSatz2`) besteht kein personeller Vorbehalt (stets `.ja`
      für Verbraucher). -/
def diskriminierungVerbotenArt15 (l : LesartGeduldeteArt15Und19)
    (anbieter : AnbieterKategorieArt1) (istVerbraucher : Bool)
    (gegenstand : GegenstandArt15)
    (aufenthalt : AufenthaltsStatusUnion) (ungleichbehandlung : Bool)
    (grund : DiskriminierungsgrundArt15)
    (nationaleAusnahmeCrdArt2Abs5 : Option Bool := none)
    (nationaleAusweitungKapIV : Option Bool := none) : Ergebnis :=
  if !istVerbraucher || !ungleichbehandlung || grund == .keinVerbotenerGrund then
    .nein
  else
    let anbieterOk :=
      anbieterErfasstArt1 anbieter .kapitelIVBasiskonto
        nationaleAusnahmeCrdArt2Abs5 nationaleAusweitungKapIV
    let personOk :=
      match gegenstand with
      | .bedingungenUnterhaltenBasiskontoSatz2 => .ja
      | .antragOderZugangSatz1 =>
        match l with
        | .wortlautArt2Nr2Eng => hatRechtmaessigenAufenthaltArt2Nr2 aufenthalt
        | .systematischArt16Abs2Erweitert => imAnspruchskreisBasiskontoArt16Abs2 aufenthalt
    ergebnisUnd anbieterOk personOk

/-- Art. 16 Abs. 3: Höchstfrist für die Eröffnung eines Basiskontos oder die Ablehnung des
    vollständigen Antrags — **10 Geschäftstage**. -/
def bearbeitungsFristBasiskontoTageArt16Abs3 : Nat := 10

/-- Art. 16 Abs. 3: Wurde der vollständige Antrag auf ein Basiskonto innerhalb der 10-Geschäftstage-
    Frist beschieden (vorbehaltlich des unbestimmten Merkmals „unverzüglich“ — Default `none` →
    `.offen`, kein versteckter Default!)? -/
def basiskontoBearbeitungFristgerechtArt16Abs3 (antragVollstaendig : Bool)
    (verstricheneGeschTage : Nat) (unverzueglichErfuellt : Option Bool := none) : Ergebnis :=
  if !antragVollstaendig then
    .offen
  else if verstricheneGeschTage > bearbeitungsFristBasiskontoTageArt16Abs3 then
    .nein
  else
    vonOption unverzueglichErfuellt

/-- Sachverhalt zur Prüfung von Anspruch und Ablehnung eines Basiskontos nach Art. 16 Abs. 2–9. -/
structure BasiskontoAntragArt16 where
  /-- Verbraucher i. S. d. Art. 2 Nr. 1? -/
  istVerbraucher : Bool
  /-- Aufenthaltsstatus in der Union (inkl. Wohnsitzlose, Asylsuchende, Geduldete). -/
  aufenthalt : AufenthaltsStatusUnion
  /-- Mitgliedstaat des Wohnsitzes des Verbrauchers (nach Art. 16 Abs. 2 Satz 2 unerheblich:
      „Dieses Recht gilt unabhängig vom Wohnort des Verbrauchers“). -/
  wohnsitzStaat : Option Mitgliedstaat
  /-- Mitgliedstaat, in dem das Kreditinstitut ansässig ist. -/
  kreditinstitutMS : Mitgliedstaat
  /-- Art. 16 Abs. 2 UAbs. 2: Verlangt der Mitgliedstaat den Nachweis eines „echten Interesses“? -/
  msVerlangtEchtesInteresse : Bool
  /-- Hat der Verbraucher dieses echte Interesse nachgewiesen? (`none` → `.offen`; persönliche
      Anwesenheit ist nach ErwG 37 hierfür nicht erforderlich!) -/
  echtesInteresseNachgewiesen : Option Bool
  /-- Art. 16 Abs. 4: Würde die Eröffnung zu einer Verletzung der Vorschriften zur Verhinderung
      von Geldwäsche und Terrorismusfinanzierung (RL (EU) 2015/849 / AMLD4 via Art. 66 Umleitung)
      führen? (Achtung ErwG 47: bloßer hoher Prüfaufwand oder hohe Kosten sind KEIN
      Verletzungsgrund!) -/
  verstossGeldwaescheVorschriftenArt16Abs4 : Option Bool
  /-- **EuGH, Urt. v. 11. 6. 2026, C-81/24, *Jenec* (ECLI:EU:C:2026:470):** Stützt das
      Kreditinstitut die Ablehnung nach Art. 16 Abs. 4 *ausschließlich* auf die Listung des
      Verbrauchers auf der Sanktionsliste eines Drittstaats (z. B. OFAC) ohne individuelle
      Risikobewertung? Nach *Jenec* rechtfertigt dies allein **keine** Ablehnung nach Art. 16
      Abs. 4 PAD (i. V. m. RL (EU) 2015/849). -/
  nurDrittstaatsSanktionslisteOhneEinzelbewertung : Bool
  /-- Art. 16 Abs. 5: Hat der Mitgliedstaat die Zweitkonto-Ablehnungsbefugnis umgesetzt? -/
  msErlaubtZweitkontoAblehnungArt16Abs5 : Bool
  /-- Hält der Verbraucher bereits ein Zahlungskonto mit Art.-17-Abs.-1-Diensten bei einem
      Kreditinstitut in *demselben* Mitgliedstaat (`kreditinstitutMS`)? (Ein Konto in einem *anderen*
      Mitgliedstaat zählt nach Art. 16 Abs. 5 NICHT!) -/
  bereitsGleichwertigesKontoImSelbenMS : Bool
  /-- Art. 16 Abs. 5 a. E.: Hat der Verbraucher erklärt, dass er benachrichtigt wurde, dass dieses
      bestehende Konto geschlossen wird? -/
  bestehendesKontoWirdGeschlossenErklaert : Bool
  /-- Art. 16 Abs. 6: Greift ein eng begrenzter, konkreter nationaler Ablehnungsgrund zur
      Zugangserleichterung zu einem unentgeltlichen Art.-25-Basiskonto oder zur
      Missbrauchsverhinderung? -/
  nationalerAblehnungsgrundArt16Abs6 : Option Bool
deriving DecidableEq, Repr

/-- Art. 16 Abs. 4–6: Ist die Ablehnung des Basiskontoantrags rechtmäßig?
    * Zwingende Ablehnung bei AMLD4-Verstoß (Abs. 4), jedoch nach **EuGH C-81/24 *Jenec***
      (11. 6. 2026) **nicht** allein wegen der Listung auf einer Drittstaats-Sanktionsliste ohne
      individuelle Risikobewertung (`nurDrittstaatsSanktionslisteOhneEinzelbewertung = true` →
      Abs.-4-Grund greift nicht).
    * Zulässige Ablehnung bei national umgesetzter Zweitkonto-Regel (Abs. 5), wenn bereits ein
      gleichwertiges Konto **in demselben Mitgliedstaat** besteht und keine Schließungserklärung
      vorliegt.
    * Zulässige/zwingende Ablehnung bei eng begrenztem nationalem Grund nach Abs. 6 (Art.-25-
      Mechanismus oder Missbrauchsverhinderung).
    * In keinem Fall genügt ein ausländischer Wohnsitz (Abs. 2 Satz 2) oder ein bloßes Konto in
      einem *anderen* Mitgliedstaat! -/
def basiskontoAblehnungZulaessigArt16 (a : BasiskontoAntragArt16) : Ergebnis :=
  if !a.istVerbraucher then
    .ja
  else
    let nichtBerechtigtNachAbs2 : Ergebnis :=
      ergebnisNicht (imAnspruchskreisBasiskontoArt16Abs2 a.aufenthalt)
    let fehlendesEchtesInteresse : Ergebnis :=
      if a.msVerlangtEchtesInteresse then
        ergebnisNicht (vonOption a.echtesInteresseNachgewiesen)
      else
        .nein
    let amlVerstossGrund : Ergebnis :=
      if a.nurDrittstaatsSanktionslisteOhneEinzelbewertung then
        .nein
      else
        vonOption a.verstossGeldwaescheVorschriftenArt16Abs4
    let zweitkontoGrund : Ergebnis :=
      vonBool
        (a.msErlaubtZweitkontoAblehnungArt16Abs5 &&
         a.bereitsGleichwertigesKontoImSelbenMS &&
         !a.bestehendesKontoWirdGeschlossenErklaert)
    ergebnisOder nichtBerechtigtNachAbs2
      (ergebnisOder fehlendesEchtesInteresse
        (ergebnisOder amlVerstossGrund
          (ergebnisOder zweitkontoGrund (vonOption a.nationalerAblehnungsgrundArt16Abs6))))

/-- Art. 16 Abs. 2–6: Besteht ein durchsetzbarer Anspruch auf Eröffnung des Basiskontos? -/
def basiskontoAnspruchArt16 (a : BasiskontoAntragArt16) : Ergebnis :=
  ergebnisNicht (basiskontoAblehnungZulaessigArt16 a)

/-- Art. 16 Abs. 7: Genügt die Ablehnungsmitteilung den gesetzlichen Vorgaben (unmittelbar,
    schriftlich, unentgeltlich, mit genauen Gründen — außer nationale Sicherheit / öffentliche
    Ordnung / AMLD-Tipping-Off — sowie Hinweis auf Beschwerdeverfahren, zuständige Behörde und
    ADR-Stelle samt Kontaktdaten)? -/
def ablehnungsMitteilungKonformArt16Abs7 (unmittelbarSchriftlichUnentgeltlich : Bool)
    (genaueGruendeMitgeteilt : Bool)
    (mitteilungGefaehrdetSicherheitOrdnungOderAml : Option Bool)
    (beschwerdeBehoerdeAdrUndKontaktdatenMitgeteilt : Bool) : Ergebnis :=
  if !unmittelbarSchriftlichUnentgeltlich || !beschwerdeBehoerdeAdrUndKontaktdatenMitgeteilt then
    .nein
  else if genaueGruendeMitgeteilt then
    .ja
  else
    vonOption mitteilungGefaehrdetSicherheitOrdnungOderAml

/-- Art. 16 Abs. 9 und Art. 17 Abs. 8 Satz 3: Ist eine Bedingung beim Zugang zum Basiskonto
    (Kopplung an zusätzliche Dienste, Überziehungskredit oder Geschäftsanteile) zulässig?
    * Bindung an zusätzliche Dienste oder Überziehungskredite → stets verboten (`false`).
    * Bindung an Geschäftsanteile → nur zulässig, wenn dies von **allen** Kunden des
      Kreditinstituts verlangt wird (z. B. Genossenschaftsbanken). -/
def zugangsBedingungBasiskontoZulaessigArt16Abs9 (erfordertZusaetzlicheDiensteOderKredit : Bool)
    (erfordertGeschaeftsanteile : Bool)
    (geschaeftsanteileVonAllenKundenVerlangt : Bool) : Bool :=
  !erfordertZusaetzlicheDiensteOderKredit &&
  (!erfordertGeschaeftsanteile || geschaeftsanteileVonAllenKundenVerlangt)

/-- Mindestfunktionen eines Basiskontos nach Art. 17 Abs. 1 (einschl. UAbs. 2), Abs. 3, 4 und 7. -/
structure BasiskontoMerkmaleArt17 where
  /-- Art. 17 Abs. 1 Buchst. a: Eröffnung, Führung und Schließung. -/
  eroeffnungFuehrungSchliessung : Bool
  /-- Art. 17 Abs. 1 Buchst. b: Einzahlung eines Geldbetrags. -/
  einzahlungGeldbetrag : Bool
  /-- Art. 17 Abs. 1 Buchst. c: Barabhebung innerhalb der Union am Schalter und an Geldautomaten
      während und außerhalb der Öffnungszeiten. -/
  barabhebungSchalterUndAutomatInEU : Bool
  /-- Art. 17 Abs. 1 Buchst. d Ziff. i: Lastschriften innerhalb der Union. -/
  lastschriftenInEU : Bool
  /-- Art. 17 Abs. 1 Buchst. d Ziff. ii: Zahlungsvorgänge mit Zahlungskarten einschl.
      Online-Zahlungen innerhalb der Union. -/
  zahlungskartenInklOnlineZahlungenInEU : Bool
  /-- Art. 17 Abs. 1 Buchst. d Ziff. iii: Überweisungen einschl. Daueraufträgen an Terminals,
      Schaltern oder über das Online-System (sofern vorhanden). -/
  ueberweisungenUndDauerauftraegeInEU : Bool
  /-- Art. 17 Abs. 3: Zumindest in der Landeswährung des Mitgliedstaats angeboten? -/
  inLandeswaehrungAngeboten : Bool
  /-- Art. 17 Abs. 4: Unbeschränkte Zahl von Vorgängen über die Dienste nach Abs. 1? -/
  unbeschraenkteVorgangszahl : Bool
  /-- Art. 17 Abs. 7: Abwicklung/Auftragserteilung in Geschäftsräumen und/oder (sofern verfügbar)
      über das Online-System möglich? -/
  zugangGeschaeftsraeumeOderOnlineSystem : Bool
  /-- Art. 17 Abs. 1 UAbs. 2: Bietet das Kreditinstitut anderen Verbrauchern (Inhabern regulärer
      Zahlungskonten) Online-Banking über ein Online-System an? -/
  onlineFuerAndereVerbraucherkonten : Bool
  /-- Art. 17 Abs. 1 UAbs. 2 und Abs. 7: Ist das Basiskonto selbst über das Online-System
      zugänglich? Nach Art. 17 Abs. 1 UAbs. 2 muss das Basiskonto online zugänglich sein, sobald
      das Kreditinstitut Online-Banking für andere Verbraucherkonten anbietet
      (`!onlineFuerAndereVerbraucherkonten || basiskontoOnlineZugaenglich`); zugleich maßgeblich
      für die Open-Banking-Brücke zu Art. 66–67 PSD2. -/
  basiskontoOnlineZugaenglich : Bool
deriving DecidableEq, Repr

/-- Art. 17 Abs. 1 (einschl. UAbs. 2), Abs. 3, 4 und 7: Erfüllt das Basiskonto alle
    unionsrechtlichen Mindestfunktionen einschließlich der Gleichbehandlung beim Online-Zugang? -/
def basiskontoMindestfunktionenErfuelltArt17 (m : BasiskontoMerkmaleArt17) : Bool :=
  m.eroeffnungFuehrungSchliessung &&
  m.einzahlungGeldbetrag &&
  m.barabhebungSchalterUndAutomatInEU &&
  m.lastschriftenInEU &&
  m.zahlungskartenInklOnlineZahlungenInEU &&
  m.ueberweisungenUndDauerauftraegeInEU &&
  m.inLandeswaehrungAngeboten &&
  m.unbeschraenkteVorgangszahl &&
  m.zugangGeschaeftsraeumeOderOnlineSystem &&
  (!m.onlineFuerAndereVerbraucherkonten || m.basiskontoOnlineZugaenglich)

/-- Art. 18 Abs. 1–3: Ist das für ein Basiskonto (oder wegen Vertragsverletzung nach Abs. 2)
    verlangte Entgelt zulässig?
    * Unentgeltlichkeit (`entgeltCent = 0`) ist stets zulässig (`.ja`).
    * Jedes positive Entgelt (`entgeltCent > 0`) muss „angemessen“ sein unter Berücksichtigung
      nationaler Einkommensniveaus (Abs. 3 Buchst. a) und durchschnittlicher nationaler Entgelte
      (Abs. 3 Buchst. b): ohne geklärte nationale Angemessenheitswertung bleibt das Ergebnis
      ehrlich `.offen`! -/
def basiskontoEntgeltZulaessigArt18 (entgeltCent : Cent)
    (angemessenNachNationalemEinkommenUndDurchschnitt : Option Bool) : Ergebnis :=
  if entgeltCent == 0 then
    .ja
  else
    vonOption angemessenNachNationalemEinkommenUndDurchschnitt

/-- Art. 19 Abs. 2 Buchst. b: Inaktivitätsschwelle — **mehr als 24 aufeinanderfolgende Monate**
    ohne Zahlungsvorgang (streng `> 24`!). -/
def inaktivitaetSchwelleMonateArt19Abs2b : Nat := 24

/-- Art. 19 Abs. 4 Satz 1: Mindest-Vorankündigungsfrist bei ordentlicher Kündigung eines
    Basiskontos — **2 Monate** (`≥ 2`). -/
def kuendigungsFristMonateArt19Abs4 : Nat := 2

/-- Einseitiger Kündigungsgrund des Kreditinstituts beim Basiskonto nach Art. 19 Abs. 2–3. -/
inductive KuendigungsGrundBasiskontoArt19 where
  /-- Art. 19 Abs. 2 Buchst. a: Absichtliche Nutzung des Zahlungskontos für illegale Zwecke
      (sofort wirksam nach Abs. 4 Satz 2!). -/
  | absichtlicheIllegaleNutzungAbs2a
  /-- Art. 19 Abs. 2 Buchst. b: Über das Konto wurde in **mehr als 24** aufeinanderfolgenden
      Monaten (`monateOhneVorgang > 24`) kein Zahlungsvorgang abgewickelt (2-Monats-Frist). -/
  | inaktivitaetAbs2b (monateOhneVorgang : Nat)
  /-- Art. 19 Abs. 2 Buchst. c: Unrichtige Angaben zur Kontoeröffnung, bei deren Richtigkeit das
      Recht verwehrt worden wäre (sofort wirksam nach Abs. 4 Satz 2!). -/
  | unrichtigeAngabenKausalAbs2c
  /-- Art. 19 Abs. 2 Buchst. d: Verbraucher hat in der Union keinen rechtmäßigen Aufenthalt
      **mehr** (EN „no longer“, FR „n’est plus“ — Statuswechsel `vorher` → `aktuell`;
      2-Monats-Frist; Lesartendivergenz bei Geduldeten!). -/
  | aufenthaltsStatusAbs2d (vorher aktuell : AufenthaltsStatusUnion)
  /-- Art. 19 Abs. 2 Buchst. e: Nachträgliche Eröffnung eines zweiten gleichwertigen Zahlungskontos
      in *demselben* Mitgliedstaat (`imSelbenMitgliedstaat = true`; 2-Monats-Frist). -/
  | zweitesKontoAbs2e (imSelbenMitgliedstaat : Bool) (bietetArt17Abs1Dienste : Bool)
  /-- Art. 19 Abs. 3: Eng begrenzter, konkreter nationaler Missbrauchsfall (2-Monats-Frist;
      unbestimmte nationale Wertung → `Option Bool`). -/
  | nationalerMissbrauchsfallAbs3 (tatbestandErfuellt : Option Bool)
  /-- Kein gesetzlicher Kündigungsgrund (z. B. bloße Unwirtschaftlichkeit oder Privatinsolvenz —
      stets unzulässig!). -/
  | keinGesetzlicherGrund
deriving DecidableEq, Repr

/-- Art. 19 Abs. 4: Ist die Kündigung sofort wirksam (Abs. 2 Buchst. a oder c) oder erfordert sie
    die schriftliche, unentgeltliche 2-Monats-Vorankündigung (Abs. 2 Buchst. b, d, e und Abs. 3)? -/
def istSofortigeKuendigungArt19Abs4 : KuendigungsGrundBasiskontoArt19 → Bool
  | .absichtlicheIllegaleNutzungAbs2a | .unrichtigeAngabenKausalAbs2c => true
  | _ => false

/-- Sachverhalt zur Prüfung einer einseitigen Kündigung eines Basiskontos nach Art. 19 Abs. 2–5. -/
structure BasiskontoKuendigungAnfrageArt19 where
  grund : KuendigungsGrundBasiskontoArt19
  /-- Vorankündigungsfrist vor Inkrafttreten der Kündigung in Monaten (für sofortige Kündigungen
      nach Buchst. a/c unbeachtlich; sonst `≥ 2`). -/
  vorankuendigungMonate : Nat
  /-- Schriftliche und unentgeltliche Mitteilung mit Gründen (Ausnahme: nationale Sicherheit /
      öffentliche Ordnung) sowie Hinweis auf Beschwerde, zuständige Behörde und ADR samt
      Kontaktdaten (Abs. 4–5). -/
  formUndRechtsbehelfsMitteilungErfuellt : Bool
deriving DecidableEq, Repr

/-- Art. 19 Abs. 2–5: Ist die einseitige Kündigung des Basiskonto-Rahmenvertrags durch das
    Kreditinstitut **unionsrechtskonform** (materieller Kündigungsgrund nach Abs. 2–3,
    Vorankündigungsfrist nach Abs. 4 sowie Mitteilungs- und Rechtsbehelfspflichten nach Abs. 4–5)?
    Hinweis zur zivilrechtlichen Wirksamkeit: Die PAD regelt die zivilrechtliche Rechtsfolge einer
    unterlassenen Mitteilung nach Abs. 4–5 nicht selbst, sondern überlässt Sanktionen und
    Rechtsfolgen dem nationalen Recht (Art. 26). Ein Verstoß gegen Abs. 4–5 macht die Kündigung
    daher unionsrechtswidrig (`.nein`), ohne eine zivilrechtliche Unwirksamkeitsfolge im
    nationalen Recht vorwegzunehmen. -/
def basiskontoKuendigungZulaessigArt19 (l : LesartGeduldeteArt15Und19)
    (k : BasiskontoKuendigungAnfrageArt19) : Ergebnis :=
  let materiellerGrund : Ergebnis :=
    match k.grund with
    | .absichtlicheIllegaleNutzungAbs2a => .ja
    | .unrichtigeAngabenKausalAbs2c => .ja
    | .inaktivitaetAbs2b monate => vonBool (monate > inaktivitaetSchwelleMonateArt19Abs2b)
    | .aufenthaltsStatusAbs2d vorher aktuell =>
      match l with
      | .wortlautArt2Nr2Eng =>
        ergebnisUnd (hatRechtmaessigenAufenthaltArt2Nr2 vorher)
          (ergebnisNicht (hatRechtmaessigenAufenthaltArt2Nr2 aktuell))
      | .systematischArt16Abs2Erweitert =>
        ergebnisUnd (imAnspruchskreisBasiskontoArt16Abs2 vorher)
          (ergebnisNicht (imAnspruchskreisBasiskontoArt16Abs2 aktuell))
    | .zweitesKontoAbs2e imSelbenMS art17Dienste => vonBool (imSelbenMS && art17Dienste)
    | .nationalerMissbrauchsfallAbs3 erfuellt => vonOption erfuellt
    | .keinGesetzlicherGrund => .nein
  if materiellerGrund == .nein then
    .nein
  else if !k.formUndRechtsbehelfsMitteilungErfuellt then
    .nein
  else if !istSofortigeKuendigungArt19Abs4 k.grund &&
          k.vorankuendigungMonate < kuendigungsFristMonateArt19Abs4 then
    .nein
  else
    materiellerGrund

/-! ## Beweise, beidseitige Grenzsätze und Lesartendivergenzen (Art. 9–20) -/

/-- Art. 10: Vollständige beidseitige Grenzsätze für **sämtliche** Fristen und Schwellen der
    Kontowechsel-Kaskade:
    * Anfrage empfangender ZDL (`1`/`2` zulässig vs. `3` verspätet — Art. 10 Abs. 3),
    * Übermittlung übertragender ZDL (`4`/`5` zulässig vs. `6` verspätet — Art. 10 Abs. 4 Buchst. a),
    * Zahlungshistorie (`12` unzureichend vs. `13` Monate — Art. 10 Abs. 3 Buchst. b),
    * Einrichtung empfangender ZDL (`4`/`5` zulässig vs. `6` verspätet — Art. 10 Abs. 5),
    * Übergabepuffer Ausführungsdatum (`5` unzureichend vs. `6` Geschäftstage — Art. 10 Abs. 2 UAbs. 4),
    * Gesamtkaskade: `2 + 5 + 5 = 12` (Einrichtung) bzw. `2 + 5 + 6 = 13` (frühestes Ausführungsdatum). -/
theorem art10_kaskade_beidseitige_grenzen :
    let ok : KontowechselKaskadeAnfrageArt10 := ⟨true, 2, 5, 13, 5, 6, false⟩
    -- 1 vs. 2 vs. 3 Geschäftstage (Abs. 3):
    kontowechselKaskadeFristgerechtArt10 { ok with tageAnfrageEmpfangenderZdl := 1 } = true ∧
    kontowechselKaskadeFristgerechtArt10 ok = true ∧
    kontowechselKaskadeFristgerechtArt10 { ok with tageAnfrageEmpfangenderZdl := 3 } = false ∧
    -- 4 vs. 5 vs. 6 Geschäftstage (Abs. 4 Buchst. a):
    kontowechselKaskadeFristgerechtArt10 { ok with tageUebermittlungUebertragenderZdl := 4 } = true ∧
    kontowechselKaskadeFristgerechtArt10 { ok with tageUebermittlungUebertragenderZdl := 6 } = false ∧
    -- 12 vs. 13 Monate (Abs. 3 Buchst. b):
    kontowechselKaskadeFristgerechtArt10 { ok with uebermittelteHistorieMonate := 12 } = false ∧
    -- 4 vs. 5 vs. 6 Geschäftstage (Abs. 5):
    kontowechselKaskadeFristgerechtArt10 { ok with tageEinrichtungEmpfangenderZdl := 4 } = true ∧
    kontowechselKaskadeFristgerechtArt10 { ok with tageEinrichtungEmpfangenderZdl := 6 } = false ∧
    -- 5 vs. 6 Geschäftstage Puffer (Abs. 2 UAbs. 4):
    kontowechselKaskadeFristgerechtArt10 { ok with pufferAusfuehrungsdatumTage := 5 } = false ∧
    -- Gesamtkaskade:
    gesamtEinrichtungsTageArt10 = 12 ∧
    fruehestesAusfuehrungsdatumTageArt10 = 13 ∧
    -- Alternative nationale Maßnahmen (Art. 10 Abs. 1 UAbs. 2 Buchst. c): beidseitige Grenze 13 vs. 14 Tage:
    alternativeMassnahmeZulaessigArt10Abs1 (some true) (some true) 13 = .ja ∧
    alternativeMassnahmeZulaessigArt10Abs1 (some true) (some true) 14 = .nein ∧
    alternativeMassnahmeZulaessigArt10Abs1 none (some true) 13 = .offen := by
  decide

/-- Art. 9 vs. Art. 11: Innerstaatlicher Wechsel erfordert denselben Mitgliedstaat und dieselbe
    Währung; grenzüberschreitende Unterstützung nach Art. 11 erfordert verschiedene Mitgliedstaaten
    und wahrt die beidseitige **5 vs. 6 Geschäftstage**-Grenze (Art. 11 Abs. 2) samt echter
    Lesartendivergenz bei ausstehenden Verpflichtungen! -/
theorem art9_art11_grenzen_und_lesarten :
    anspruchInnerstaatlicherWechselArt9 true true .DE .DE true = true ∧
    anspruchInnerstaatlicherWechselArt9 true true .DE .AT true = false ∧
    anspruchInnerstaatlicherWechselArt9 true true .DE .DE false = false ∧
    let grenz5 : GrenzueberschreitendeUnterstuetzungArt11 := ⟨.DE, .AT, 5, false, false, true⟩
    let grenz6 : GrenzueberschreitendeUnterstuetzungArt11 := ⟨.DE, .AT, 6, false, false, true⟩
    let grenzOffen : GrenzueberschreitendeUnterstuetzungArt11 := ⟨.DE, .AT, 6, false, true, true⟩
    -- 5 vs. 6 Geschäftstage (Art. 11 Abs. 2):
    anspruchGrenzueberschreitendesVerzeichnisArt11a .wortlautBlockiertAlleSchritteABC grenz5 = false ∧
    anspruchGrenzueberschreitendesVerzeichnisArt11a .wortlautBlockiertAlleSchritteABC grenz6 = true ∧
    -- Echte Lesartendivergenz bei offenen Verpflichtungen für das 13-Monats-Verzeichnis (Abs. 1 Buchst. a):
    anspruchGrenzueberschreitendesVerzeichnisArt11a .wortlautBlockiertAlleSchritteABC grenzOffen = false ∧
    anspruchGrenzueberschreitendesVerzeichnisArt11a .teleologischAnalogArt10Abs4eNurSchliessung grenzOffen = true ∧
    -- Schließung (Abs. 1 Buchst. c) ist bei offenen Verpflichtungen immer blockiert:
    anspruchGrenzueberschreitendeSchliessungArt11c grenzOffen = false := by
  decide

/-- Art. 12: Zwingende Unentgeltlichkeit für Datenauskunft (Abs. 1) und Datenübermittlung (Abs. 2),
    ehrlich `.offen` für sonstige positive Kontowechselentgelte nach Abs. 4 bei ungeklärter
    Angemessenheit und Kostenorientierung. -/
theorem art12_entgelte_kontowechsel :
    kontowechselEntgeltZulaessigArt12 .datenzugangVerbraucherAbs1 0 = .ja ∧
    kontowechselEntgeltZulaessigArt12 .datenzugangVerbraucherAbs1 1 = .nein ∧
    kontowechselEntgeltZulaessigArt12 .datenuebermittlungUebertragenderZdlAbs2 0 = .ja ∧
    kontowechselEntgeltZulaessigArt12 .datenuebermittlungUebertragenderZdlAbs2 1 = .nein ∧
    kontowechselEntgeltZulaessigArt12 .sonstigerKontowechseldienstAbs4 0 = .ja ∧
    kontowechselEntgeltZulaessigArt12 .sonstigerKontowechseldienstAbs4 500 none none = .offen ∧
    kontowechselEntgeltZulaessigArt12 .sonstigerKontowechseldienstAbs4 500 none (some true) = .ja ∧
    kontowechselEntgeltZulaessigArt12 .sonstigerKontowechseldienstAbs4 500 none (some false) = .nein := by
  decide

/-- Art. 16 Abs. 3: Beidseitige Grenzsätze für die **10-Geschäftstage-Bearbeitungsfrist**
    (`9` und `10` Geschäftstage fristgerecht vs. `11` Geschäftstage verspätet; Standardwert
    `unverzueglichErfuellt = none` führt ehrlich zu `.offen`; bei unvollständigem Antrag läuft
    die Frist nicht an → `.offen`). -/
theorem art16Abs3_bearbeitungsfrist_beidseitige_grenzen :
    basiskontoBearbeitungFristgerechtArt16Abs3 true 9 (some true) = .ja ∧
    basiskontoBearbeitungFristgerechtArt16Abs3 true 10 (some true) = .ja ∧
    basiskontoBearbeitungFristgerechtArt16Abs3 true 11 (some true) = .nein ∧
    basiskontoBearbeitungFristgerechtArt16Abs3 true 10 = .offen ∧
    basiskontoBearbeitungFristgerechtArt16Abs3 false 15 (some true) = .offen := by
  decide

/-- Art. 16 Abs. 2, 4, 5, 6 und 9:
    1. Ausländischer Wohnsitz innerhalb der EU begründet keinen Ablehnungsgrund (Anspruch besteht
       für Wohnsitzlose, Asylsuchende und Geduldete gleichermaßen).
    2. Bereits vorhandenes Konto im *selben* MS erlaubt Ablehnung nach Abs. 5, **außer** der
       Verbraucher erklärt eine Schließungsbenachrichtigung!
    3. AMLD4-Verstoß (Abs. 4) führt zwingend zur Ablehnung.
    4. Kopplungsverbot (Abs. 9): Zusätzliche Dienste sind stets verboten; Geschäftsanteile nur
       zulässig, wenn von *allen* Kunden verlangt. -/
theorem art16_basiskonto_anspruch_ablehnung_kopplung :
    let antragGeduldet : BasiskontoAntragArt16 :=
      ⟨true, .geduldetOhneAufenthaltstitelNichtAbschiebbar, none, .DE,
       false, none, some false, false, true, false, false, some false⟩
    let antragZweitkonto : BasiskontoAntragArt16 :=
      { antragGeduldet with
        aufenthalt := .unionsbuergerMitAufenthaltsrecht,
        wohnsitzStaat := some .AT,
        bereitsGleichwertigesKontoImSelbenMS := true }
    let antragZweitkontoMitSchliessung : BasiskontoAntragArt16 :=
      { antragZweitkonto with bestehendesKontoWirdGeschlossenErklaert := true }
    let antragAmlVerstoss : BasiskontoAntragArt16 :=
      { antragGeduldet with verstossGeldwaescheVorschriftenArt16Abs4 := some true }
    let antragMissbrauchUngeklaert : BasiskontoAntragArt16 :=
      { antragGeduldet with nationalerAblehnungsgrundArt16Abs6 := none }
    basiskontoAnspruchArt16 antragGeduldet = .ja ∧
    basiskontoAnspruchArt16 antragZweitkonto = .nein ∧
    basiskontoAnspruchArt16 antragZweitkontoMitSchliessung = .ja ∧
    basiskontoAnspruchArt16 antragAmlVerstoss = .nein ∧
    basiskontoAnspruchArt16 antragMissbrauchUngeklaert = .offen ∧
    zugangsBedingungBasiskontoZulaessigArt16Abs9 true false false = false ∧
    zugangsBedingungBasiskontoZulaessigArt16Abs9 false true false = false ∧
    zugangsBedingungBasiskontoZulaessigArt16Abs9 false true true = true := by
  decide

/-- **EuGH, Urt. v. 11. 6. 2026, C-81/24, *Jenec* (ECLI:EU:C:2026:470) zu Art. 16 Abs. 4 PAD:**
    Die bloße Aufnahme eines Verbrauchers auf die Sanktionsliste eines Drittstaats (z. B. OFAC)
    ohne individuelle Risikobewertung rechtfertigt **keine** Ablehnung nach Art. 16 Abs. 4 PAD
    (i. V. m. RL (EU) 2015/849); erst ein individuell festgestellter Verstoß gegen die
    Geldwäsche- oder Terrorismusfinanzierungsvorschriften zwingt zur Ablehnung. -/
theorem art16Abs4_jenec_drittstaats_sanktionsliste :
    let antragNurDrittstaatsListe : BasiskontoAntragArt16 :=
      ⟨true, .unionsbuergerMitAufenthaltsrecht, some .DE, .DE,
       false, none, some true, true, false, false, false, some false⟩
    let antragIndividuellerAmlVerstoss : BasiskontoAntragArt16 :=
      { antragNurDrittstaatsListe with nurDrittstaatsSanktionslisteOhneEinzelbewertung := false }
    basiskontoAblehnungZulaessigArt16 antragNurDrittstaatsListe = .nein ∧
    basiskontoAnspruchArt16 antragNurDrittstaatsListe = .ja ∧
    basiskontoAblehnungZulaessigArt16 antragIndividuellerAmlVerstoss = .ja ∧
    basiskontoAnspruchArt16 antragIndividuellerAmlVerstoss = .nein := by
  decide

/-- **Art. 17 Abs. 1 UAbs. 2 (Gleichbehandlung beim Online-Zugang):**
    Bietet ein Kreditinstitut anderen Verbrauchern Online-Banking an, verstößt ein rein offline
    geführtes Basiskonto gegen Art. 17 Abs. 1 UAbs. 2 (`false`). Nur eine reine Filialbank ohne
    Online-System für sämtliche Verbraucherkonten darf ein Offline-Basiskonto führen (`true`). -/
theorem art17Abs1Uabs2_online_gleichbehandlung :
    let filialbankOffline : BasiskontoMerkmaleArt17 :=
      ⟨true, true, true, true, true, true, true, true, true, false, false⟩
    let onlineBankOhneBasiskontoOnline : BasiskontoMerkmaleArt17 :=
      { filialbankOffline with onlineFuerAndereVerbraucherkonten := true }
    let onlineBankMitBasiskontoOnline : BasiskontoMerkmaleArt17 :=
      { onlineBankOhneBasiskontoOnline with basiskontoOnlineZugaenglich := true }
    basiskontoMindestfunktionenErfuelltArt17 filialbankOffline = true ∧
    basiskontoMindestfunktionenErfuelltArt17 onlineBankOhneBasiskontoOnline = false ∧
    basiskontoMindestfunktionenErfuelltArt17 onlineBankMitBasiskontoOnline = true := by
  decide

/-- Art. 18 Abs. 1–3: Unentgeltlichkeit (`0` Cent) ist stets zulässig (`.ja`); jedes positive
    Entgelt bleibt bei ungeklärter nationaler Angemessenheit ehrlich `.offen`. -/
theorem art18_angemessene_entgelte_ehrlich_offen :
    basiskontoEntgeltZulaessigArt18 0 none = .ja ∧
    basiskontoEntgeltZulaessigArt18 1 none = .offen ∧
    basiskontoEntgeltZulaessigArt18 500 (some true) = .ja ∧
    basiskontoEntgeltZulaessigArt18 500 (some false) = .nein := by
  decide

/-- Art. 19 Abs. 2 und Abs. 4: Beidseitige Grenzsätze für die Inaktivitätsschwelle
    (**streng mehr als 24 Monate**: `23` und `24` → `.nein`, `25` → `.ja`!) sowie für die
    **2-Monats-Vorankündigungsfrist** (`1` Monat → `.nein` vs. `2` Monate → `.ja`), im Kontrast zur
    sofortigen Kündigung bei absichtlicher illegaler Nutzung (`0` Monate → `.ja`). -/
theorem art19_kuendigung_beidseitige_grenzen (l : LesartGeduldeteArt15Und19) :
    -- Inaktivität: 23, 24 (noch NICHT > 24!) vs. 25 Monate:
    basiskontoKuendigungZulaessigArt19 l ⟨.inaktivitaetAbs2b 23, 2, true⟩ = .nein ∧
    basiskontoKuendigungZulaessigArt19 l ⟨.inaktivitaetAbs2b 24, 2, true⟩ = .nein ∧
    basiskontoKuendigungZulaessigArt19 l ⟨.inaktivitaetAbs2b 25, 2, true⟩ = .ja ∧
    -- Vorankündigungsfrist: 1 vs. 2 Monate:
    basiskontoKuendigungZulaessigArt19 l ⟨.inaktivitaetAbs2b 25, 1, true⟩ = .nein ∧
    -- Sofortige Kündigung nach Abs. 2 Buchst. a (0 Monate Vorankündigung):
    basiskontoKuendigungZulaessigArt19 l ⟨.absichtlicheIllegaleNutzungAbs2a, 0, true⟩ = .ja ∧
    -- Zweites Konto in anderem Mitgliedstaat (imSelbenMitgliedstaat = false) rechtfertigt KEINE Kündigung:
    basiskontoKuendigungZulaessigArt19 l ⟨.zweitesKontoAbs2e false true, 2, true⟩ = .nein ∧
    basiskontoKuendigungZulaessigArt19 l ⟨.zweitesKontoAbs2e true true, 2, true⟩ = .ja ∧
    -- Ungeklärter nationaler Missbrauchsfall (Abs. 3) bleibt ehrlich .offen:
    basiskontoKuendigungZulaessigArt19 l ⟨.nationalerMissbrauchsfallAbs3 none, 2, true⟩ = .offen := by
  cases l <;> decide

/-- **Systematische Asymmetrie bei Geduldeten ohne Aufenthaltstitel (Art. 2 Nr. 2 × Art. 15 Satz 1
    vs. Satz 2 × Art. 16 Abs. 2 × Art. 19 Abs. 2 Buchst. d):**
    1. Ein Geduldeter ohne Aufenthaltstitel besitzt kraft Art. 16 Abs. 2 einen unbedingten
       Basiskonto-Anspruch (`.ja`), fällt aber nicht unter die enge Legaldefinition des Art. 2 Nr. 2
       (`.nein`).
    2. **Art. 15 Satz 1** (Antrag auf ein Zahlungskonto) divergiert zwischen enger Wortlaut- (`.nein`)
       und systematischer Lesart (`.ja`); **Art. 15 Satz 2** (Bedingungen für das Unterhalten eines
       Basiskontos) enthält keine personelle Beschränkung und schützt Geduldete unter *beiden*
       Lesarten (`.ja`)! Zudem bleibt für CRD-Art.-2-Abs.-5-Unternehmen ohne geklärte nationale
       Ausnahme das Ergebnis ehrlich `.offen`.
    3. **Art. 19 Abs. 2 Buchst. d** („keinen rechtmäßigen Aufenthalt **mehr**“ — Statuswechsel):
       - **Asyl → Duldung:** enge Lesart `.ja` (zirkuläre Kündigung trotz Neuanspruch!),
         systematische Lesart `.nein`.
       - **Duldung → Duldung (kein Statuswechsel):** unter **beiden** Lesarten `.nein`!
       - **Duldung → abschiebbar (`keinRechtmaessigerAufenthalt`):** enge Lesart `.nein` (bestand
         vorher nie nach Art. 2 Nr. 2), systematische Lesart `.ja`! -/
theorem art2_art15_art16_art19_geduldete_asymmetrie :
    let asyl := AufenthaltsStatusUnion.asylsuchender
    let geduldet := AufenthaltsStatusUnion.geduldetOhneAufenthaltstitelNichtAbschiebbar
    let abschiebbar := AufenthaltsStatusUnion.keinRechtmaessigerAufenthalt
    hatRechtmaessigenAufenthaltArt2Nr2 geduldet = .nein ∧
    imAnspruchskreisBasiskontoArt16Abs2 geduldet = .ja ∧
    -- Art. 15 Satz 1 (Antrag / Zugang): Divergenz zwischen enger und systematischer Lesart:
    diskriminierungVerbotenArt15 .wortlautArt2Nr2Eng .kreditinstitut true
      .antragOderZugangSatz1 geduldet true .wohnsitz = .nein ∧
    diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert .kreditinstitut true
      .antragOderZugangSatz1 geduldet true .wohnsitz = .ja ∧
    -- Art. 15 Satz 2 (Bedingungen für das Unterhalten eines Basiskontos): Schutz unter BEIDEN Lesarten!
    diskriminierungVerbotenArt15 .wortlautArt2Nr2Eng .kreditinstitut true
      .bedingungenUnterhaltenBasiskontoSatz2 geduldet true .staatsangehoerigkeit = .ja ∧
    diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert .kreditinstitut true
      .bedingungenUnterhaltenBasiskontoSatz2 geduldet true .staatsangehoerigkeit = .ja ∧
    -- Art. 1 Abs. 5 (CRD-Ausnahme): ohne geklärte nationale Ausnahme ehrlich .offen:
    diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert .crdArt2Abs5Unternehmen true
      .antragOderZugangSatz1 asyl true .wohnsitz = .offen ∧
    -- Art. 19 Abs. 2 Buchst. d Fall 1 (Asyl -> Duldung):
    basiskontoKuendigungZulaessigArt19 .wortlautArt2Nr2Eng
      ⟨.aufenthaltsStatusAbs2d asyl geduldet, 2, true⟩ = .ja ∧
    basiskontoKuendigungZulaessigArt19 .systematischArt16Abs2Erweitert
      ⟨.aufenthaltsStatusAbs2d asyl geduldet, 2, true⟩ = .nein ∧
    -- Art. 19 Abs. 2 Buchst. d Fall 2 (Duldung -> Duldung): unter BEIDEN Lesarten NICHT kündbar!
    basiskontoKuendigungZulaessigArt19 .wortlautArt2Nr2Eng
      ⟨.aufenthaltsStatusAbs2d geduldet geduldet, 2, true⟩ = .nein ∧
    basiskontoKuendigungZulaessigArt19 .systematischArt16Abs2Erweitert
      ⟨.aufenthaltsStatusAbs2d geduldet geduldet, 2, true⟩ = .nein ∧
    -- Art. 19 Abs. 2 Buchst. d Fall 3 (Duldung -> abschiebbar): Umkehrung!
    basiskontoKuendigungZulaessigArt19 .wortlautArt2Nr2Eng
      ⟨.aufenthaltsStatusAbs2d geduldet abschiebbar, 2, true⟩ = .nein ∧
    basiskontoKuendigungZulaessigArt19 .systematischArt16Abs2Erweitert
      ⟨.aufenthaltsStatusAbs2d geduldet abschiebbar, 2, true⟩ = .ja := by
  decide

/-- Art. 19 Abs. 2 Buchst. b (universeller Schwellensatz): Für beliebige Inaktivitätsdauer `n`
    (in aufeinanderfolgenden Monaten) ist die form- und fristgerechte Kündigung genau dann zulässig
    (`.ja`), wenn `n` streng größer als `24` ist (`24 < n`). -/
theorem art19_inaktivitaet_streng_groesser_24 (l : LesartGeduldeteArt15Und19) (n : Nat) :
    basiskontoKuendigungZulaessigArt19 l ⟨.inaktivitaetAbs2b n, 2, true⟩ = .ja ↔ 24 < n := by
  unfold basiskontoKuendigungZulaessigArt19 inaktivitaetSchwelleMonateArt19Abs2b
    istSofortigeKuendigungArt19Abs4 kuendigungsFristMonateArt19Abs4 vonBool
  by_cases h : n > 24
  · simp [h]
  · simp [h]

/-- Art. 16 Abs. 2–6 (universelle Dualität): Ein durchsetzbarer Basiskontoanspruch (`.ja`) besteht
    genau dann, wenn sämtliche Ablehnungsgründe der Absätze 2 und 4–6 verneint sind (`.nein`). -/
theorem art16_anspruch_iff_keine_ablehnung (a : BasiskontoAntragArt16) :
    basiskontoAnspruchArt16 a = .ja ↔ basiskontoAblehnungZulaessigArt16 a = .nein := by
  unfold basiskontoAnspruchArt16
  cases basiskontoAblehnungZulaessigArt16 a <;> decide

/-- Art. 10 Abs. 2–6 (universeller Struktursatz): Ist die gesamte Kontowechsel-Kaskade fristgerecht,
    so sind sämtliche fünf numerischen Frist- und Schwellenvorgaben zugleich eingehalten. -/
theorem art10_kaskade_erzwingt_alle_fristen (k : KontowechselKaskadeAnfrageArt10) :
    kontowechselKaskadeFristgerechtArt10 k = true →
    k.tageAnfrageEmpfangenderZdl ≤ 2 ∧
    k.tageUebermittlungUebertragenderZdl ≤ 5 ∧
    13 ≤ k.uebermittelteHistorieMonate ∧
    k.tageEinrichtungEmpfangenderZdl ≤ 5 ∧
    6 ≤ k.pufferAusfuehrungsdatumTage := by
  unfold kontowechselKaskadeFristgerechtArt10
    fristAnfrageEmpfangenderZdlTageArt10Abs3
    fristUebermittlungUebertragenderZdlTageArt10Abs4
    rueckblickHistorieMonateArt10Und11
    fristEinrichtungEmpfangenderZdlTageArt10Abs5
    mindestPufferAusfuehrungsdatumTageArt10Abs2
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  intro h
  exact ⟨h.1.1.1.1.1.2, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2, h.1.2⟩

end EuLawLean.Zahlungskonten
