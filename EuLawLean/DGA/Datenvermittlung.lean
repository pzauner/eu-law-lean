import EuLawLean.DGA.OeffentlicheDaten

/-!
# Data Governance Act: Datenvermittlungsdienste, Anmeldung, Neutralität und Aufsicht (Art. 2 Nr. 11 & 15, Art. 10–12, 14–15, 37 VO (EU) 2022/868)

Rechtsakt: Verordnung (EU) 2022/868 des Europäischen Parlaments und des Rates vom 30. Mai 2022
über europäische Daten-Governance (Daten-Governance-Rechtsakt / DGA), konsolidierte Fassung vom
3. 6. 2022 inkl. Berichtigung ABl. L 90204 vom 21. 12. 2023 (`02022R0868-20220603`;
Erwägungsgründe aus Erstfassung `32022R0868`).

Modelliert:
* **Art. 2 Nr. 11 & 15, Art. 10, Art. 15 und Art. 37**:
  - Die drei regulierten Kategorien von Datenvermittlungsdiensten (Art. 10 Buchst. a–c):
    Vermittlung zwischen Dateninhabern und potenziellen Datennutzern, Vermittlung zwischen
    betroffenen bzw. natürlichen Personen und potenziellen Datennutzern (PIMS / persönliche
    Datenräume, ErwG 30) sowie Dienste von Datengenossenschaften (Art. 2 Nr. 15).
  - Gesetzliche Abgrenzungen und Bereichsausnahmen (Art. 2 Nr. 11 Buchst. a–d & ErwG 28):
    Mehrwert- und Aggregationsdienste mit erheblicher Wertsteigerung ohne Geschäftsbeziehung
    zwischen Dateninhabern und Datennutzern (Buchst. a), Urheberrechtsinhalte-Plattformen
    (Buchst. b), Ein-Dateninhaber- oder geschlossene Gruppendienste inkl. IoT-Ökosystemen
    (Buchst. c), öffentliche Stellen ohne Geschäftsbeziehungsabsicht (Buchst. d) sowie reine
    Cloud-Speicher und technische Werkzeuge ohne Vermittlungsabsicht (ErwG 28).
  - Ausnahme für anerkannte datenaltruistische Organisationen und gemeinnützige Einrichtungen
    mit scharfer Rückausnahme bei Anbahnung von Geschäftsbeziehungen (Art. 15).
  - Übergangsregelung nach Art. 37: Am **23. Juni 2022** bereits tätige Dienste müssen Kapitel III
    erst ab dem **24. September 2025** (`20250924`) einhalten; später gestartete Dienste bereits
    ab dem **24. September 2023** (`20230924`).
* **Art. 11 Abs. 1–13**:
  - Anmeldepflicht (Abs. 1), Zuständigkeit der Hauptniederlassung bzw. Pflicht zur Benennung
    eines gesetzlichen Vertreters bei Drittlandsanbietern (Abs. 2–3), **sofortige
    Tätigkeitsaufnahme** ab Anmeldung mit unionsweiter Berechtigung ohne Vorabgenehmigung
    (Abs. 4–5), Vollständigkeit der sieben Pflichtangaben (Abs. 6).
  - Standardisierte Eingangs- und Vollständigkeitsbestätigung auf Antrag **innerhalb einer Woche**
    (`≤ 7` Tage, Abs. 8) im Kontrast zur **EU-Gütesiegel-Bestätigung** („in der Union anerkannter
    Anbieter von Datenvermittlungsdiensten“ + gemeinsames Logo, Abs. 9), die eine inhaltliche
    Bestätigung der Einhaltung von Art. 11 und 12 voraussetzt und für die Art. 11 Abs. 9 keine
    gesetzliche Behördenfrist nennt.
  - Änderungsmeldung binnen **14 Tagen** (Abs. 12) und Einstellungsmeldung binnen **15 Tagen**
    (Abs. 13).
* **Art. 12 Buchst. a–o**:
  - Strenge Neutralitäts- und Betriebspflichten, insbesondere **Zweckbindung** der vermittelten
    Daten und **strukturelle Trennung über eine gesonderte juristische Person** (Buchst. a,
    mit expliziter Modellierung der Spannung zu ErwG 33 Satz 7), **Koppelungsverbot** für
    Konditionen und Preisgestaltung (Buchst. b), **Metadaten-Zweckbindung** auf die
    Dienstentwicklung inkl. Betrugserkennung/Cybersicherheit samt Herausgabepflicht an
    Dateninhaber (Buchst. c), Formatneutralität mit Opt-out (Buchst. d), Zusatzwerkzeuge nur auf
    Antrag oder mit Zustimmung (Buchst. e), fairer/transparenter/nichtdiskriminierender Zugang
    (Buchst. f), Betrugs- und Missbrauchsprävention (Buchst. g), **Insolvenz-Fortführung** und
    Datenzugangssicherung (Buchst. h), Interoperabilität (Buchst. i), Schutz und Meldung bei
    nicht-personenbezogenen Daten sowie Sicherheitsniveau (Buchst. j–l), Treuhandpflicht im besten
    Interesse betroffener Personen bei Art.-10-Buchst.-b-Diensten (Buchst. m),
    Einwilligungs- und Erlaubniswerkzeuge samt Drittlandsangabe (Buchst. n) sowie
    **Protokollführung** (Buchst. o).
* **Art. 14 Abs. 3–6**:
  - Überwachung und Aufsicht: **30-Tage-Stellungnahmefrist** (Abs. 3), gestufte Abhilfemaßnahmen
    nach Abs. 4 Buchst. a–c (Geldstrafen/Zwangsgelder, Verschiebung/Aussetzung, Untersagung samt
    Registerstreichung — Letztere nur bei schweren oder wiederholten Verstößen trotz vorheriger
    Abs.-3-Mitteilung), Aussetzung bei fehlendem Drittlands-Vertreter oder verweigerter Auskunft
    (Abs. 5) sowie Umsetzungsfrist von **höchstens 30 Tagen** (Abs. 6).

Nicht modelliert:
* Behördenanforderungen im Detail (Art. 13 und Art. 26), grenzüberschreitende Amtshilfe
  (Art. 14 Abs. 7), Gebührenbemessung für Anmeldungen (Art. 11 Abs. 11) und die Ausgestaltung
  des gemeinsamen Logos im Durchführungsrechtsakt nach Art. 11 Abs. 9.
* Unbestimmte Rechtsbegriffe („Wert erheblich steigern“, „angemessene Weiterführung“,
  „angemessenes Sicherheitsniveau“, „schwerer Verstoß“) werden als explizite `Option Bool`-Felder
  ohne versteckte Standardwerte modelliert und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.DGA

open EuLawLean

/-! ## Wörtliche Zitate (`02022R0868-20220603` und `32022R0868`) -/

def art2_11 : Zitat := zitat "02022R0868-20220603" "Art. 2 Nr. 11"
  "„Datenvermittlungsdienst“ einen Dienst, mit dem durch technische, rechtliche oder sonstige \
  Mittel Geschäftsbeziehungen zwischen einer unbestimmten Anzahl von betroffenen Personen oder \
  Dateninhabern einerseits und Datennutzern andererseits hergestellt werden sollen, um die \
  gemeinsame Datennutzung, auch für die Zwecke der Ausübung der Rechte betroffener Personen in \
  Bezug auf personenbezogene Daten, zu ermöglichen, und die zumindest folgendes nicht umfassen: \
  a) Dienste, in deren Rahmen Daten von Dateninhabern eingeholt und aggregiert, angereichert oder \
  umgewandelt werden, um deren Wert erheblich zu steigern, und Lizenzen für die Nutzung der \
  resultierenden Daten an die Datennutzer vergeben werden, ohne eine Geschäftsbeziehung zwischen \
  Dateninhabern und Datennutzern herzustellen; b) Dienste, deren Schwerpunkt auf der Vermittlung \
  urheberrechtlich geschützter Inhalte liegt; c) Dienste, die ausschließlich von einem \
  Dateninhaber genutzt werden, um die Verwendung von im Besitz dieses Dateninhabers befindlichen \
  Daten zu ermöglichen, oder die von mehreren juristischen Personen in einer geschlossenen Gruppe, \
  einschließlich Lieferanten- oder Kundenbeziehungen oder vertraglich festgelegter Kooperationen, \
  genutzt werden, insbesondere wenn deren Hauptziel darin besteht, Funktionen von Gegenständen und \
  Geräten im Zusammenhang mit dem Internet der Dinge sicherzustellen; d) Datenvermittlungsdienste, \
  die von öffentlichen Stellen ohne die Absicht der Herstellung von Geschäftsbeziehungen angeboten \
  werden;"

def art2_15 : Zitat := zitat "02022R0868-20220603" "Art. 2 Nr. 15"
  "„Dienste von Datengenossenschaften“ Datenvermittlungsdienste, die von einer \
  Organisationsstruktur angeboten werden, welche sich aus betroffenen Personen, \
  Ein-Personen-Unternehmen oder KMU, die in dieser Struktur Mitglied sind, zusammensetzt, und deren \
  Hauptzwecke in der Unterstützung ihrer Mitglieder bei der Ausübung ihrer Rechte in Bezug auf \
  bestimmte Daten bestehen, unter anderem beim Treffen einer sachkundigen Entscheidung vor der \
  Einwilligung zur Datenverarbeitung, beim Meinungsaustausch über die den Interessen ihrer \
  Mitglieder im Zusammenhang mit ihren Daten am besten entsprechenden Zwecke und Bedingungen der \
  Datenverarbeitung und beim Aushandeln der Bedingungen der Datenverarbeitung im Namen der \
  Mitglieder, bevor die Erlaubnis zur Verarbeitung nicht personenbezogener Daten erteilt oder in \
  die Verarbeitung personenbezogener Daten eingewilligt wird;"

def art10_kategorien : Zitat := zitat "02022R0868-20220603" "Art. 10"
  "Die Erbringung der folgenden Datenvermittlungsdienste erfolgt gemäß Artikel 12 und unterliegt \
  einem Anmeldeverfahren: a) Vermittlungsdienste zwischen Dateninhabern und potenziellen \
  Datennutzern, einschließlich Bereitstellung der technischen oder sonstigen Mittel als \
  Voraussetzung solcher Dienste; zu diesen Diensten können auch der zwei- oder mehrseitige \
  Austausch von Daten oder die Einrichtung von Plattformen oder Datenbanken, die den Austausch \
  oder die gemeinsame Nutzung von Daten ermöglichen, sowie die Einrichtung anderer spezieller \
  Infrastrukturen für die Vernetzung von Dateninhabern mit Datennutzern gehören; \
  b) Vermittlungsdienste zwischen betroffenen Personen, die ihre personenbezogenen Daten \
  zugänglich machen wollen, oder natürlichen Personen, die nicht personenbezogene Daten zugänglich \
  machen wollen, und potenziellen Datennutzern, einschließlich Bereitstellung der technischen oder \
  sonstigen Mittel als Voraussetzung dieser Dienste, sowie insbesondere Ermöglichung der Ausübung \
  der in der Verordnung (EU) 2016/679 verankerten Rechte betroffener Personen; c) Dienste von \
  Datengenossenschaften."

def art11_1_4_5 : Zitat := zitat "02022R0868-20220603" "Art. 11 Abs. 1, 4–5"
  "Jeder Anbieter von Datenvermittlungsdiensten, der beabsichtigt, die in Artikel 10 genannten \
  Datenvermittlungsdienste zu erbringen, muss sich bei der für Datenvermittlungsdienste \
  zuständigen Behörde anmelden."

def art11_4 : Zitat := zitat "02022R0868-20220603" "Art. 11 Abs. 4"
  "Sobald er die Anmeldung vorgenommen hat, kann der Anbieter von Datenvermittlungsdiensten gemäß \
  Absatz 1 die Tätigkeit unter den in diesem Kapitel festgelegten Bedingungen aufnehmen."

def art11_5 : Zitat := zitat "02022R0868-20220603" "Art. 11 Abs. 5"
  "Die in Absatz 1 genannte Anmeldung berechtigt den Anbieter von Datenvermittlungsdiensten zur \
  Erbringung von Datenvermittlungsdiensten in allen Mitgliedstaaten."

def art11_8 : Zitat := zitat "02022R0868-20220603" "Art. 11 Abs. 8"
  "Auf Antrag des Anbieters von Datenvermittlungsdiensten gibt die für Datenvermittlungsdienste \
  zuständige Behörde innerhalb einer Woche nach einer ordnungsgemäß und vollständig abgeschlossenen \
  Anmeldung eine standardisierte Erklärung ab, in der sie bestätigt, dass der Anbieter von \
  Datenvermittlungsdiensten die in Absatz 1 genannte Anmeldung vorgenommen hat und dass die \
  Anmeldung die in Absatz 6 genannten Informationen enthält."

def art11_9 : Zitat := zitat "02022R0868-20220603" "Art. 11 Abs. 9"
  "Auf Antrag des Anbieters von Datenvermittlungsdiensten bestätigt die für \
  Datenvermittlungsdienste zuständige Behörde, dass der Anbieter von Datenvermittlungsdiensten die \
  Anforderungen dieses Artikels und des Artikels 12 erfüllt. Nach Erhalt einer solchen Bestätigung \
  kann der Anbieter von Datenvermittlungsdiensten bei der schriftlichen und mündlichen \
  Kommunikation den das Label „in der Union anerkannter Anbieter von Datenvermittlungsdiensten“ \
  führen und ein gemeinsames Logo verwenden."

def art11_12_13 : Zitat := zitat "02022R0868-20220603" "Art. 11 Abs. 12–13"
  "Anbieter von Datenvermittlungsdiensten teilen der für Datenvermittlungsdienste zuständigen \
  Behörde jede Änderung der gemäß Absatz 6 übermittelten Angaben innerhalb von 14 Tagen ab dem Tag \
  der Änderung mit. (13) Stellt ein Anbieter von Datenvermittlungsdiensten seine Tätigkeiten ein, \
  so meldet er dies der nach den Absätzen 1, 2 und 3 bestimmten für Datenvermittlungsdienste \
  zuständigen Behörde innerhalb von 15 Tagen."

def art12_a_b_c : Zitat := zitat "02022R0868-20220603" "Art. 12 Buchst. a–c"
  "a) Der Anbieter von Datenvermittlungsdiensten verwendet die Daten, für die er \
  Datenvermittlungsdienste erbringt, für keine anderen Zwecke, als sie den Datennutzern zur \
  Verfügung zu stellen, und stellt die Datenvermittlungsdienste über eine gesonderte juristische \
  Person bereit; b) die kommerziellen Bedingungen, einschließlich der Preisgestaltung, für die \
  Erbringung von Datenvermittlungsdiensten für einen Dateninhaber oder Datennutzer sind nicht \
  davon abhängig, ob der Dateninhaber oder Datennutzer andere Dienste desselben Anbieters von \
  Datenvermittlungsdiensten oder eines verbundenen Unternehmens nutzt, und wenn dies der Fall ist, \
  in welchem Umfang der Dateninhaber oder Datennutzer diese anderen Dienste nutzt; c) die Daten, \
  die in Bezug auf Tätigkeiten einer natürlichen oder juristischen Person zur Erbringung des \
  Datenvermittlungsdienstes erhoben werden, einschließlich Datum, Uhrzeit und \
  Geolokalisierungsdaten, Dauer der Tätigkeit sowie Verbindungen zu anderen natürlichen oder \
  juristischen Personen, die von der den Datenvermittlungsdienst nutzenden Person hergestellt \
  werden, werden nur für die Entwicklung dieses Datenvermittlungsdienstes verwendet, was die \
  Nutzung von Daten für die Aufdeckung von Betrug oder im Interesse der Cybersicherheit umfassen \
  kann, und sie sind den Dateninhabern auf Anfrage zur Verfügung zu stellen;"

def art12_g_h_i : Zitat := zitat "02022R0868-20220603" "Art. 12 Buchst. g–i"
  "g) der Anbieter von Datenvermittlungsdiensten verfügt über Verfahren, um betrügerische oder \
  missbräuchliche Praktiken in Bezug auf Parteien zu verhindern, die über seine \
  Datenvermittlungsdienste Zugang zu erlangen suchen; h) der Anbieter von Datenvermittlungsdiensten \
  gewährleistet im Falle seiner Insolvenz eine angemessene Weiterführung der Erbringung seiner \
  Datenvermittlungsdienste und richtet, sofern dieser Datenvermittlungsdienst die Speicherung von \
  Daten sicherstellt, Mechanismen ein, die es Dateninhabern und Datennutzern ermöglichen, Zugang \
  zu ihren Daten zu erhalten, diese zu übertragen oder abzurufen und im Fall der Erbringung von \
  Datenvermittlungsdiensten zwischen betroffenen Personen und Datennutzern, ihre Rechte auszuüben; \
  i) der Anbieter von Datenvermittlungsdiensten trifft geeignete Maßnahmen, um unter anderem \
  mithilfe von allgemein verwendeten offenen Standards in dem Sektor, in dem der Anbieter von \
  Datenvermittlungsdiensten tätig ist, die Interoperabilität mit anderen Datenvermittlungsdiensten \
  zu gewährleisten;"

def art12_m_o : Zitat := zitat "02022R0868-20220603" "Art. 12 Buchst. m und o"
  "der Anbieter von Datenvermittlungsdiensten, der Dienste für betroffene Personen anbietet, \
  handelt bei der Erleichterung der Rechteausausübung durch die betroffenen Personen im besten \
  Interesse der betroffenen Personen;"

def art12_o : Zitat := zitat "02022R0868-20220603" "Art. 12 Buchst. o"
  "der Anbieter von Datenvermittlungsdiensten führt ein Protokoll über die \
  Datenvermittlungstätigkeit."

def art14_3_4 : Zitat := zitat "02022R0868-20220603" "Art. 14 Abs. 3–4"
  "Stellt die für Datenvermittlungsdienste zuständige Behörde fest, dass ein Anbieter von \
  Datenvermittlungsdiensten gegen eine oder mehrere Anforderungen dieses Kapitels verstößt, teilt \
  sie dies dem betreffenden Anbieter von Datenvermittlungsdiensten mit und gibt ihm Gelegenheit, \
  innerhalb von 30 Tagen nach Erhalt der Mitteilung dazu Stellung zu nehmen. (4) Die für \
  Datenvermittlungsdienste zuständige Behörde ist befugt, die Beendigung des in Absatz 3 \
  genannten Verstoßes innerhalb einer angemessenen Frist oder im Fall eines schwerwiegenden \
  Verstoßes unverzüglich zu verlangen, und ergreift angemessene und verhältnismäßige Maßnahmen, \
  um die Einhaltung sicherzustellen. In dieser Hinsicht müssen die für Datenvermittlungsdienste \
  zuständigen Behörden gegebenenfalls dazu befugt sein, a) im Rahmen von Verwaltungsverfahren \
  abschreckende Geldstrafen, die Zwangsgelder und Zwangsgelder mit Rückwirkung umfassen können, \
  zu verhängen gerichtliche Verfahren zur Verhängung von Geldbußen einzuleiten, oder beides zu \
  tun; b) eine Verschiebung des Beginns oder eine Aussetzung der Erbringung des \
  Datenvermittlungsdienstes bis zu den von der für Datenvermittlungsdienste zuständigen Behörde \
  geforderten Änderungen seiner Bedingungen anzuordnen oder c) die Einstellung der Bereitstellung \
  des Datenvermittlungsdienstes anzuordnen, falls schwere oder wiederholte Verstöße trotz der \
  vorherigen Mitteilung gemäß Absatz 3 nicht behoben wurden."

def art14_6 : Zitat := zitat "02022R0868-20220603" "Art. 14 Abs. 6"
  "Die für Datenvermittlungsdienste zuständigen Behörden teilen dem betreffenden Anbieter der \
  Datenvermittlungsdienste unverzüglich die gemäß den Absätzen 4 und 5 auferlegten Maßnahmen, die \
  Gründe dafür sowie die notwendigen Schritte zur Behebung der entsprechenden Mängel mit und \
  setzen dem Anbieter von Datenvermittlungsdiensten eine angemessene Frist von höchstens 30 Tagen \
  damit der Anbieter von Datenvermittlungsdiensten diesen Maßnahmen nachkommen kann."

def art15_ausnahme : Zitat := zitat "02022R0868-20220603" "Art. 15"
  "Dieses Kapitel gilt nicht für anerkannte datenaltruistische Organisationen und andere \
  Einrichtungen ohne Erwerbszweck, soweit deren Tätigkeit darin besteht, für Ziele von \
  allgemeinem Interesse Daten zu erheben, die von natürlichen oder juristischen Personen auf der \
  Grundlage des Datenaltruismus zur Verfügung gestellt werden, es sei denn, diese Organisationen \
  und Einrichtungen sind bestrebt, Geschäftsbeziehungen zwischen einer unbestimmten Zahl von \
  betroffenen Personen und Dateninhabern einerseits und Datennutzern andererseits herzustellen."

def art37_uebergang : Zitat := zitat "02022R0868-20220603" "Art. 37"
  "Einrichtungen, die am 23. Juni 2022 die in Artikel 10 genannten Datenvermittlungsdienste bereits \
  erbringen, müssen den in Kapitel III festgelegten Verpflichtungen ab dem 24. September 2025 \
  nachkommen."

def erwg28_cloud : Zitat := zitat "32022R0868" "ErwG 28"
  "Die Bereitstellung von Cloud-Speicher, Analysediensten, Software zur gemeinsamen Datennutzung, \
  von Internetbrowsern oder Browser-Plug-ins oder von E-Mail-Diensten sollte nicht als \
  Datenvermittlungsdienst im Sinne dieser Verordnung gelten, sofern mit diesen Diensten \
  betroffenen Personen oder Dateninhabern ausschließlich technische Werkzeuge zur gemeinsamen \
  Datennutzung mit anderen bereitgestellt werden, die Bereitstellung dieser Werkzeuge aber weder \
  darauf abzielt, zwischen Dateninhabern und Datennutzern eine geschäftliche Beziehung \
  herzustellen, noch dem Anbieter von Datenvermittlungsdiensten ermöglicht, Informationen über die \
  Herstellung geschäftlicher Beziehungen zum Zwecke der gemeinsamen Datennutzung zu erlangen."

def erwg33_spannung : Zitat := zitat "32022R0868" "ErwG 33"
  "Dies bedeutet, dass der Datenvermittlungsdienst von einer juristischen Person erbracht werden \
  sollte, die von den anderen Tätigkeiten dieses Anbieters von Datenvermittlungsdiensten getrennt \
  ist. Jedoch sollten die Anbieter von Datenvermittlungsdiensten die von den Dateninhabern \
  bereitgestellten Daten zur Verbesserung ihrer Datenvermittlungsdienste verwenden können."

/-! ## Kategorien, Abgrenzung zu Cloud- und Mehrwertdiensten und Ausnahmen (Art. 2 Nr. 11, Art. 10, Art. 15, Art. 37) -/

/-- Die drei regulierten Arten von Datenvermittlungsdiensten nach Art. 10 Buchst. a–c. -/
inductive VermittlungsdienstTyp where
  /-- Art. 10 Buchst. a: Vermittlungsdienst zwischen Dateninhabern und potenziellen Datennutzern. -/
  | dateninhaberZuDatennutzer
  /-- Art. 10 Buchst. b: Vermittlungsdienst zwischen betroffenen bzw. natürlichen Personen und
      potenziellen Datennutzern (einschließlich PIMS / persönliche Datenräume, ErwG 30). -/
  | betroffeneOderNatuerlichePersonZuDatennutzer
  /-- Art. 10 Buchst. c i. V. m. Art. 2 Nr. 15: Dienste von Datengenossenschaften. -/
  | datengenossenschaft
deriving DecidableEq, Repr

/-- Einordnung eines datenbezogenen Dienstes nach Art. 2 Nr. 11 Buchst. a–d und ErwG 28. -/
inductive DienstEinordnungArt2Nr11 where
  /-- Regulärer Vermittlungsdienst mit dem Ziel, Geschäftsbeziehungen zwischen einer unbestimmten
      Anzahl von betroffenen Personen oder Dateninhabern einerseits und Datennutzern andererseits
      herzustellen. -/
  | vermittlungsdienst (typ : VermittlungsdienstTyp)
  /-- Art. 2 Nr. 11 Buchst. a & Chapeau: Mehrwert- und Aggregationsdienst (Aggregation,
      Anreicherung oder Umwandlung von Daten mit Lizenzierung der resultierenden Daten); die
      Einordnung richtet sich nach den gesonderten Feldern `stelltGeschaeftsbeziehungHer` und
      `wertErheblichGesteigert`. -/
  | mehrwertOderAggregationsdienst
  /-- Art. 2 Nr. 11 Buchst. b: Schwerpunkt Vermittlung urheberrechtlich geschützter Inhalte. -/
  | urheberrechtInhalteDienst
  /-- Art. 2 Nr. 11 Buchst. c: Ein-Dateninhaber-Dienst oder geschlossene Gruppe (einschließlich
      Lieferanten- und Kundenbeziehungen sowie IoT-Ökosysteme). -/
  | geschlosseneGruppeOderEinzelinhaber
  /-- Art. 2 Nr. 11 Buchst. d: Öffentliche Stelle ohne Absicht zur Herstellung von
      Geschäftsbeziehungen. -/
  | oeffentlicheStelleOhneGeschaeftsbeziehung
  /-- ErwG 28: Reiner Cloud-Speicher, Analysedienst, Browser, E-Mail oder technisches Werkzeug
      ohne Absicht zur Herstellung von Geschäftsbeziehungen. -/
  | reinerCloudOderTechnischesWerkzeug
deriving DecidableEq, Repr

/-- Sachverhalt zur Anwendbarkeit von Kapitel III (Art. 2 Nr. 11, Art. 10, Art. 15, Art. 37, Art. 38). -/
structure KapitelIIIAnwendungsfall where
  stichtag : DatumZahl
  einordnung : DienstEinordnungArt2Nr11
  /-- Art. 2 Nr. 11 Chapeau & Buchst. a: Stellt der Mehrwert- bzw. Aggregationsdienst
      Geschäftsbeziehungen zwischen einer unbestimmten Anzahl von Dateninhabern/betroffenen
      Personen einerseits und Datennutzern andererseits her? (Bei anderen Einordnungen
      unmaßgeblich.) -/
  stelltGeschaeftsbeziehungHer : Option Bool
  /-- Art. 2 Nr. 11 Buchst. a: Steigert die Aggregation, Anreicherung oder Umwandlung den Wert
      der Daten erheblich? (Merkmal der ausdrücklichen Bereichsausnahme nach Buchst. a; fehlende
      erhebliche Wertsteigerung ohne Geschäftsbeziehung macht einen Dienst wegen des Chapeaus
      des Art. 2 Nr. 11 **nicht** zum Datenvermittlungsdienst.) -/
  wertErheblichGesteigert : Option Bool
  /-- Art. 15: Handelt es sich um eine anerkannte datenaltruistische Organisation oder sonstige
      Einrichtung ohne Erwerbszweck, die Daten auf Grundlage des Datenaltruismus erhebt? -/
  gemeinnuetzigeDatenaltruismusEinrichtung : Bool
  /-- Art. 15 Rückausnahme: Ist die Einrichtung nach Art. 15 dennoch bestrebt, Geschäftsbeziehungen
      zwischen einer unbestimmten Zahl von betroffenen Personen und Dateninhabern einerseits und
      Datennutzern andererseits herzustellen? -/
  altruismusStelltGeschaeftsbeziehungenHer : Bool
  /-- Art. 37: Erbrachte die Einrichtung die in Art. 10 genannten Dienste bereits am 23. Juni 2022? -/
  erbrachteDienstBereitsAm23Juni2022 : Bool
deriving DecidableEq, Repr

/-- Art. 37 & Art. 38: Ist Kapitel III am `stichtag` zeitlich auf diesen Anbieter anwendbar?
    Bestandsanbieter vom 23. Juni 2022 unterliegen Kapitel III erst ab dem 24. September 2025;
    alle übrigen Anbieter ab dem 24. September 2023. -/
def kapitelIIIZeitlichAnwendbar (stichtag : DatumZahl) (bestandAm23Juni2022 : Bool) : Bool :=
  if bestandAm23Juni2022 then
    decide (stichtag ≥ endeUebergangVermittlung)
  else
    dgaZeitlichAnwendbar stichtag

/-- Art. 2 Nr. 11 Buchst. a: Prüft, ob die ausdrückliche Bereichsausnahme für Mehrwert- und
    Aggregationsdienste kumulativ erfüllt ist (keine Herstellung von Geschäftsbeziehungen **und**
    erhebliche Wertsteigerung). -/
def ausnahmeArt2Nr11BuchstAErfuellt (f : KapitelIIIAnwendungsfall) : Ergebnis :=
  undErgebnis (nichtErgebnis (optionZuErgebnis f.stelltGeschaeftsbeziehungHer))
    (optionZuErgebnis f.wertErheblichGesteigert)

/-- Prüft, ob ein Dienst am `stichtag` der Anmeldepflicht und den Bedingungen des Kapitels III
    (Art. 10–14) unterliegt (inkl. Art. 2 Nr. 11, Art. 15 und Art. 37).
    Bei `mehrwertOderAggregationsdienst` verlangt bereits der Chapeau des Art. 2 Nr. 11 zwingend
    die Herstellung von Geschäftsbeziehungen: Ohne Geschäftsbeziehung (`some false`) liegt —
    unabhängig vom Grad der Wertsteigerung — kein Datenvermittlungsdienst vor (`.nein`); mit
    Geschäftsbeziehung (`some true`) greift umgekehrt auch Buchst. a nicht (`.ja`). -/
def kapitelIIIAnwendbar (f : KapitelIIIAnwendungsfall) : Ergebnis :=
  if !kapitelIIIZeitlichAnwendbar f.stichtag f.erbrachteDienstBereitsAm23Juni2022 then
    .nein
  else if f.gemeinnuetzigeDatenaltruismusEinrichtung && !f.altruismusStelltGeschaeftsbeziehungenHer then
    .nein
  else
    match f.einordnung with
    | .vermittlungsdienst _ => .ja
    | .mehrwertOderAggregationsdienst =>
      match f.stelltGeschaeftsbeziehungHer with
      | some false => .nein
      | some true => .ja
      | none => .offen
    | .urheberrechtInhalteDienst
    | .geschlosseneGruppeOderEinzelinhaber
    | .oeffentlicheStelleOhneGeschaeftsbeziehung
    | .reinerCloudOderTechnischesWerkzeug => .nein

/-! ## Anmeldeverfahren, 1-Wochen-Bestätigung und EU-Gütesiegel (Art. 11) -/

/-- Höchstfrist der Behörde für die standardisierte Eingangs- und Vollständigkeitsbestätigung
    in Tagen (Art. 11 Abs. 8: „innerhalb einer Woche“ = 7 Tage). -/
def fristEingangsbestaetigungArt11Abs8Tage : Nat := 7

/-- Meldefrist für Änderungen der Anmeldeangaben in Tagen (Art. 11 Abs. 12). -/
def fristAenderungsmeldungArt11Abs12Tage : Nat := 14

/-- Meldefrist für die Einstellung der Tätigkeit in Tagen (Art. 11 Abs. 13). -/
def fristEinstellungsmeldungArt11Abs13Tage : Nat := 15

/-- Niederlassungsstatus des Anbieters von Datenvermittlungsdiensten (Art. 11 Abs. 2 und 3). -/
inductive NiederlassungStatus where
  /-- Hauptniederlassung in einem Mitgliedstaat der Union (Art. 11 Abs. 2). -/
  | hauptniederlassungInUnion (mitgliedstaat : Mitgliedstaat)
  /-- Nicht in der Union niedergelassen, benennt aber gesetzlichen Vertreter in einem
      Mitgliedstaat (Art. 11 Abs. 3). -/
  | drittlandMitGesetzlichemVertreter (vertreterStaat : Mitgliedstaat)
  /-- Nicht in der Union niedergelassen und ohne gesetzlichen Vertreter (Verstoß gegen Art. 11
      Abs. 3; löst Aussetzungsbefugnis nach Art. 14 Abs. 5 aus). -/
  | drittlandOhneVertreter
deriving DecidableEq, Repr

/-- Status einer Anmeldung nach Art. 11 Abs. 1–9. -/
structure AnmeldeStatusArt11 where
  niederlassung : NiederlassungStatus
  /-- Wurde die Anmeldung bei der zuständigen Behörde vorgenommen (Art. 11 Abs. 1)? -/
  anmeldungEingereicht : Bool
  /-- Enthält die Anmeldung sämtliche sieben Pflichtangaben nach Art. 11 Abs. 6 Buchst. a–g? -/
  alleSiebenAngabenAbs6Vollstaendig : Bool
  /-- Hat die Behörde auf Antrag die inhaltliche Bestätigung der Erfüllung von Art. 11 und 12
      erteilt (Art. 11 Abs. 9)? -/
  behoerdlicheKonformitaetsbestaetigungAbs9Erhalten : Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 1, 3, 4 und 5: Darf der Anbieter die Datenvermittlungstätigkeit in allen
    Mitgliedstaaten aufnehmen?
    Entscheidend ist allein die ordnungsgemäße Anmeldung samt Niederlassung bzw. gesetzlichem
    Vertreter — eine vorherige Behördenbestätigung nach Abs. 8 oder Abs. 9 ist NICHT erforderlich! -/
def taetigkeitsaufnahmeZulaessigArt11Abs4 (s : AnmeldeStatusArt11) : Bool :=
  match s.niederlassung with
  | .drittlandOhneVertreter => false
  | .hauptniederlassungInUnion _ | .drittlandMitGesetzlichemVertreter _ =>
    s.anmeldungEingereicht && s.alleSiebenAngabenAbs6Vollstaendig

/-- Art. 11 Abs. 9: Darf der Anbieter das EU-Gütesiegel („in der Union anerkannter Anbieter von
    Datenvermittlungsdiensten“) und das gemeinsame Logo führen?
    Im Gegensatz zur Tätigkeitsaufnahme (Abs. 4) zwingend erst NACH ausdrücklicher
    Konformitätsbestätigung der Behörde. -/
def euGuetesiegelZulaessigArt11Abs9 (s : AnmeldeStatusArt11) : Bool :=
  taetigkeitsaufnahmeZulaessigArt11Abs4 s && s.behoerdlicheKonformitaetsbestaetigungAbs9Erhalten

/-- Art. 11 Abs. 8: Hat die zuständige Behörde die auf Antrag geschuldete standardisierte
    Eingangs- und Vollständigkeitsbestätigung fristgerecht innerhalb einer Woche (`≤ 7` Tage)
    abgegeben? -/
def eingangsbestaetigungArt11Abs8Fristgerecht (antragGestellt anmeldungVollstaendig : Bool)
    (tageSeitAnmeldung : Nat) : Ergebnis :=
  if !antragGestellt || !anmeldungVollstaendig then
    .nein
  else if tageSeitAnmeldung ≤ fristEingangsbestaetigungArt11Abs8Tage then
    .ja
  else
    .nein

/-- Art. 11 Abs. 12: Wurde eine Änderung der Anmeldeangaben fristgerecht innerhalb von 14 Tagen
    mitgeteilt? -/
def aenderungsmeldungArt11Abs12Fristgerecht (tageSeitAenderung : Nat) : Bool :=
  decide (tageSeitAenderung ≤ fristAenderungsmeldungArt11Abs12Tage)

/-- Art. 11 Abs. 13: Wurde die Einstellung der Tätigkeit fristgerecht innerhalb von 15 Tagen
    gemeldet? -/
def einstellungsmeldungArt11Abs13Fristgerecht (tageSeitEinstellung : Nat) : Bool :=
  decide (tageSeitEinstellung ≤ fristEinstellungsmeldungArt11Abs13Tage)

/-! ## Strenge Neutralitätsbedingungen (Art. 12 Buchst. a–o) -/

/-- Zweck, zu dem ein Anbieter von Datenvermittlungsdiensten vermittelte Nutzdaten verwendet
    (zur scharfen Trennung zwischen Art. 12 Buchst. a, Buchst. c und ErwG 33 Satz 7). -/
inductive NutzdatenVerwendungArt12 where
  /-- Ausschließlich Bereitstellung für die Datennutzer (einzig zulässig nach Art. 12 Buchst. a). -/
  | nurBereitstellungAnDatennutzer
  /-- Verwendung der vermittelten Nutzdaten zur Verbesserung des eigenen Datenvermittlungsdienstes
      (in ErwG 33 Satz 7 erwogen, aber mit dem strengen Wortlaut des Art. 12 Buchst. a unvereinbar). -/
  | verbesserungEigenerVermittlungsdienst
  /-- Sonstige eigene kommerzielle Nutzung (z. B. eigenes KI-Training, Werbung, Datenhandel). -/
  | sonstigeEigennutzung
deriving DecidableEq, Repr

/-- Sachverhalt zur vollständigen Prüfung der Neutralitäts- und Betriebspflichten nach Art. 12.
    Alle Felder sind explizit ohne versteckte Standardwerte. -/
structure NeutralitaetsPruefungArt12 where
  dienstart : VermittlungsdienstTyp
  /-- Art. 12 Buchst. a Alt. 1: Zweckbindung der vermittelten Nutzdaten. -/
  nutzdatenVerwendung : NutzdatenVerwendungArt12
  /-- Art. 12 Buchst. a Alt. 2: **Strukturelle Trennung** — Bereitstellung der
      Datenvermittlungsdienste über eine **gesonderte juristische Person**. -/
  gesonderteJuristischePerson : Bool
  /-- Art. 12 Buchst. b: **Koppelungsverbot** — kommerzielle Bedingungen inkl. Preisgestaltung
      völlig unabhängig davon, ob und in welchem Umfang andere Dienste desselben Anbieters oder
      eines verbundenen Unternehmens genutzt werden. -/
  keineKoppelungKonditionen : Bool
  /-- Art. 12 Buchst. c Alt. 1: Tätigkeits-Metadaten (Datum, Uhrzeit, Geolokalisierung, Dauer,
      Verbindungen) werden ausschließlich für die Entwicklung dieses Datenvermittlungsdienstes
      (inkl. Betrugserkennung/Cybersicherheit) verwendet. -/
  metadatenNurFuerDienstentwicklung : Bool
  /-- Art. 12 Buchst. c Alt. 2: Metadaten werden Dateninhabern auf Anfrage zur Verfügung gestellt. -/
  metadatenAufAnfrageBereitgestellt : Bool
  /-- Art. 12 Buchst. d: Austausch im Ausgangsformat; Umwandlung nur aus zulässigen Gründen mit
      Opt-out-Möglichkeit (sofern nicht unionsrechtlich vorgeschrieben). -/
  formatneutralitaetUndOptOut : Option Bool
  /-- Art. 12 Buchst. e: Zusatzwerkzeuge (Speicherung, Pflege, Konvertierung, Anonymisierung,
      Pseudonymisierung) nur auf ausdrücklichen Antrag oder mit Zustimmung; Drittwerkzeuge ohne
      Zweckentfremdung. -/
  zusatzwerkzeugeNurMitZustimmung : Option Bool
  /-- Art. 12 Buchst. f: Fairer, transparenter und nichtdiskriminierender Zugang inkl. Preise und
      Geschäftsbedingungen. -/
  zugangFairTransparentNichtdiskriminierend : Option Bool
  /-- Art. 12 Buchst. g: Verfahren zur Verhinderung betrügerischer oder missbräuchlicher
      Praktiken. -/
  verfahrenGegenBetrugUndMissbrauch : Bool
  /-- Art. 12 Buchst. h: Angemessene Weiterführung im Insolvenzfall sowie (bei Speicherung)
      Mechanismen für Zugang, Übertragung, Abruf und Rechteausübung. -/
  insolvenzFortfuehrungUndZugangGesichert : Option Bool
  /-- Art. 12 Buchst. i: Geeignete Maßnahmen zur Interoperabilität mit anderen
      Datenvermittlungsdiensten (u. a. über offene Standards). -/
  interoperabilitaetGewaehrleistet : Option Bool
  /-- Art. 12 Buchst. j–l: Maßnahmen gegen rechtswidrige Übertragung/Zugang, unverzügliche
      Meldung unbefugter Nutzung sowie angemessenes bzw. höchstes Sicherheitsniveau. -/
  sicherheitUndSchutzNichtPersonenbezogen : Option Bool
  /-- Art. 12 Buchst. m (nur einschlägig bei Diensten für betroffene Personen nach Art. 10
      Buchst. b): Handeln im besten Interesse der betroffenen Personen samt prägnanter,
      transparenter Information und Beratung vor Einwilligung. -/
  bestesInteresseBetroffener : Option Bool
  /-- Art. 12 Buchst. n: Bei Bereitstellung von Einwilligungs- oder Erlaubniswerkzeugen Angabe
      des Drittlands-Hoheitsgebiets sowie Werkzeuge zur Erteilung und zum Widerruf. -/
  einwilligungsWerkzeugeKonform : Option Bool
  /-- Art. 12 Buchst. o: Protokollführung über die Datenvermittlungstätigkeit. -/
  fuehrtProtokoll : Bool
deriving DecidableEq, Repr

/-- Lesart zur Spannung zwischen dem operativen Text des Art. 12 Buchst. a (striktes Verbot jeder
    Eigennutzung der vermittelten Nutzdaten) und ErwG 33 Satz 7 (Nutzung zur Verbesserung des
    Datenvermittlungsdienstes). -/
inductive LesartArt12BuchstA where
  /-- Verbindlicher operativer Wortlaut des Art. 12 Buchst. a: keinerlei Eigennutzung der
      vermittelten Nutzdaten (nur Metadaten nach Buchst. c dürfen zur Dienstentwicklung genutzt
      werden; Erwägungsgründe können eindeutigen Normtext nicht verdrängen). -/
  | wortlautOperativStrikt
  /-- Großzügige Lesart im Lichte von ErwG 33 Satz 7: Nutzung bereitgestellter Nutzdaten zur
      Verbesserung des Datenvermittlungsdienstes zulässig (sonstige Eigennutzung bleibt verboten). -/
  | erwg33DienstverbesserungZulaessig
deriving DecidableEq, Repr

/-- Prüft die Konformität eines Datenvermittlungsdienstes mit sämtlichen Neutralitätsbedingungen
    des Art. 12 Buchst. a–o unter der gewählten Lesart zu Buchst. a / ErwG 33. -/
def neutralitaetArt12Konform (lesart : LesartArt12BuchstA) (p : NeutralitaetsPruefungArt12) :
    Ergebnis :=
  let zweckbindungOk : Bool :=
    match p.nutzdatenVerwendung, lesart with
    | .nurBereitstellungAnDatennutzer, _ => true
    | .verbesserungEigenerVermittlungsdienst, .erwg33DienstverbesserungZulaessig => true
    | .verbesserungEigenerVermittlungsdienst, .wortlautOperativStrikt => false
    | .sonstigeEigennutzung, _ => false
  if !zweckbindungOk ||
     !p.gesonderteJuristischePerson ||
     !p.keineKoppelungKonditionen ||
     !p.metadatenNurFuerDienstentwicklung ||
     !p.metadatenAufAnfrageBereitgestellt ||
     !p.verfahrenGegenBetrugUndMissbrauch ||
     !p.fuehrtProtokoll then
    .nein
  else
    let treuhandM : Ergebnis :=
      match p.dienstart with
      | .betroffeneOderNatuerlichePersonZuDatennutzer =>
        optionZuErgebnis p.bestesInteresseBetroffener
      | .dateninhaberZuDatennutzer | .datengenossenschaft => .ja
    undErgebnis (optionZuErgebnis p.formatneutralitaetUndOptOut)
      (undErgebnis (optionZuErgebnis p.zusatzwerkzeugeNurMitZustimmung)
        (undErgebnis (optionZuErgebnis p.zugangFairTransparentNichtdiskriminierend)
          (undErgebnis (optionZuErgebnis p.insolvenzFortfuehrungUndZugangGesichert)
            (undErgebnis (optionZuErgebnis p.interoperabilitaetGewaehrleistet)
              (undErgebnis (optionZuErgebnis p.sicherheitUndSchutzNichtPersonenbezogen)
                (undErgebnis treuhandM (optionZuErgebnis p.einwilligungsWerkzeugeKonform)))))))

/-! ## Überwachung, Abhilfemaßnahmen und Untersagung (Art. 14) -/

/-- Stellungnahmefrist für den Anbieter nach Mitteilung eines Verstoßes (Art. 14 Abs. 3): 30 Tage. -/
def stellungnahmeFristArt14Abs3Tage : Nat := 30

/-- Höchstfrist zur Umsetzung auferlegter Abhilfemaßnahmen (Art. 14 Abs. 6): 30 Tage. -/
def maxUmsetzungsFristArt14Abs6Tage : Nat := 30

/-- Katalog der behördlichen Durchsetzungsmaßnahmen nach Art. 14 Abs. 4 Buchst. a–c und Abs. 5. -/
inductive AufsichtsmassnahmeArt14 where
  /-- Art. 14 Abs. 4 Buchst. a: Geldstrafen, Zwangsgelder (ggf. rückwirkend) oder gerichtliche
      Geldbußenverfahren. -/
  | geldstrafenOderZwangsgelder
  /-- Art. 14 Abs. 4 Buchst. b: Verschiebung des Beginns oder Aussetzung bis zur Änderung der
      Bedingungen. -/
  | verschiebungOderAussetzung
  /-- Art. 14 Abs. 4 Buchst. c: Einstellung der Bereitstellung (Untersagung) + Aufforderung an die
      Kommission zur Streichung aus dem Unionsregister. -/
  | einstellungUndRegisterstreichung
  /-- Art. 14 Abs. 5: Verschiebung oder Aussetzung wegen fehlenden gesetzlichen Vertreters eines
      Drittlandsanbieters oder verweigerter Auskunft. -/
  | aussetzungWegenDrittlandsVertreter
deriving DecidableEq, Repr

/-- Sachverhalt zur Rechtmäßigkeit einer behördlichen Durchsetzungsmaßnahme nach Art. 14. -/
structure AufsichtsMassnahmeFallArt14 where
  massnahme : AufsichtsmassnahmeArt14
  /-- Liegt ein festgestellter Verstoß gegen Kapitel III vor? -/
  verstossFestgestellt : Bool
  /-- Wurde dem Anbieter vorher nach Art. 14 Abs. 3 Mitteilung mit 30-Tage-Stellungnahmefrist
      gemacht? -/
  anhoerungAbs3Erfolgt : Bool
  /-- Bei `einstellungUndRegisterstreichung` (Abs. 4 Buchst. c): Liegt ein schwerer oder
      wiederholter Verstoß vor, der trotz vorheriger Mitteilung nach Abs. 3 nicht behoben wurde? -/
  schwererOderWiederholterUnbehobenerVerstoss : Option Bool
  /-- Bei `aussetzungWegenDrittlandsVertreter` (Abs. 5): Fehlt der gesetzliche Vertreter eines
      Drittlandsanbieters oder hat dieser erforderliche Auskünfte verweigert? -/
  drittlandsVertreterMangelAbs5 : Bool
  /-- Ist die Maßnahme angemessen und verhältnismäßig (Art. 14 Abs. 4 Satz 1)? -/
  verhaeltnismaessig : Option Bool
  /-- Nach Art. 14 Abs. 6 gesetzte Umsetzungsfrist in Tagen (höchstens 30 Tage). -/
  gesetzteUmsetzungsFristTage : Nat
  /-- Unverzügliche Mitteilung mit Gründen und erforderlichen Behebungsschritten (Art. 14 Abs. 6)? -/
  begruendetUndUnverzueglichMitgeteilt : Bool
deriving DecidableEq, Repr

/-- Art. 14 Abs. 3–6: Prüft die Rechtmäßigkeit der angeordneten Aufsichtsmaßnahme. -/
def aufsichtsmassnahmeArt14Zulaessig (f : AufsichtsMassnahmeFallArt14) : Ergebnis :=
  if !f.begruendetUndUnverzueglichMitgeteilt ||
     f.gesetzteUmsetzungsFristTage > maxUmsetzungsFristArt14Abs6Tage then
    .nein
  else
    match f.massnahme with
    | .aussetzungWegenDrittlandsVertreter =>
      if f.drittlandsVertreterMangelAbs5 then .ja else .nein
    | .geldstrafenOderZwangsgelder | .verschiebungOderAussetzung =>
      if !f.verstossFestgestellt || !f.anhoerungAbs3Erfolgt then
        .nein
      else
        optionZuErgebnis f.verhaeltnismaessig
    | .einstellungUndRegisterstreichung =>
      if !f.verstossFestgestellt || !f.anhoerungAbs3Erfolgt then
        .nein
      else
        undErgebnis (optionZuErgebnis f.schwererOderWiederholterUnbehobenerVerstoss)
          (optionZuErgebnis f.verhaeltnismaessig)

/-! ## Sätze, Grenzwert- und Divergenzbeweise -/

/-- Art. 37 i. V. m. Art. 38: Beidseitige Stichtagsgrenzen und zweijährige Divergenz zwischen
    Bestandsanbietern (tätig am 23. Juni 2022 → Pflicht ab `20250924`) und Neuanbietern
    (gestartet ab 24. Juni 2022 → Pflicht bereits ab `20230924`). -/
theorem art37_uebergangsfrist_grenzen_und_divergenz :
    kapitelIIIZeitlichAnwendbar 20230923 false = false ∧
    kapitelIIIZeitlichAnwendbar 20230924 false = true ∧
    kapitelIIIZeitlichAnwendbar 20250923 true = false ∧
    kapitelIIIZeitlichAnwendbar 20250924 true = true ∧
    kapitelIIIZeitlichAnwendbar 20250925 true = true := by
  decide

/-- Art. 2 Nr. 11 & ErwG 28: Reine Cloud-Speicher, geschlossene Gruppen (z. B. IoT),
    Urheberrechtsinhalte-Dienste und Mehrwertdienste mit erheblicher Wertsteigerung ohne
    Geschäftsbeziehung fallen nicht unter Kapitel III. -/
theorem art2_11_ausgenommene_dienste (f : KapitelIIIAnwendungsfall)
    (h : f.einordnung = .reinerCloudOderTechnischesWerkzeug ∨
         f.einordnung = .geschlosseneGruppeOderEinzelinhaber ∨
         f.einordnung = .urheberrechtInhalteDienst ∨
         f.einordnung = .oeffentlicheStelleOhneGeschaeftsbeziehung) :
    kapitelIIIAnwendbar f = .nein := by
  unfold kapitelIIIAnwendbar
  by_cases h1 : kapitelIIIZeitlichAnwendbar f.stichtag f.erbrachteDienstBereitsAm23Juni2022 = true <;>
  by_cases h2 : (f.gemeinnuetzigeDatenaltruismusEinrichtung &&
      !f.altruismusStelltGeschaeftsbeziehungenHer) = true <;>
  rcases h with h | h | h | h <;> simp [h1, h2, h]

/-- Art. 2 Nr. 11 Chapeau & Buchst. a: Getrennte Prüfung von Geschäftsbeziehung und erheblicher
    Wertsteigerung bei Mehrwert- und Aggregationsdiensten:
    * Ohne Geschäftsbeziehung (`some false`) liegt selbst bei bloß unerheblicher Wertsteigerung
      (`some false`) **kein** Datenvermittlungsdienst vor (`.nein`), obwohl die ausdrückliche
      Buchst.-a-Ausnahme nicht erfüllt ist (`ausnahmeArt2Nr11BuchstAErfuellt = .nein`).
    * Mit Geschäftsbeziehung (`some true`) greift Kapitel III (`.ja`), auch bei erheblicher
      Wertsteigerung.
    * Bei offener Geschäftsbeziehungsfrage (`none`) bleibt die Einordnung ehrlich `.offen`. -/
theorem art2_11_a_mehrwertdienst_fallunterscheidung :
    let basis : KapitelIIIAnwendungsfall := {
      stichtag := 20260101
      einordnung := .mehrwertOderAggregationsdienst
      stelltGeschaeftsbeziehungHer := none
      wertErheblichGesteigert := none
      gemeinnuetzigeDatenaltruismusEinrichtung := false
      altruismusStelltGeschaeftsbeziehungenHer := false
      erbrachteDienstBereitsAm23Juni2022 := false
    }
    let ohneBeziehungErheblich := {
      basis with
        stelltGeschaeftsbeziehungHer := some false
        wertErheblichGesteigert := some true
    }
    let ohneBeziehungUnerheblich := {
      basis with
        stelltGeschaeftsbeziehungHer := some false
        wertErheblichGesteigert := some false
    }
    let mitBeziehungUnerheblich := {
      basis with
        stelltGeschaeftsbeziehungHer := some true
        wertErheblichGesteigert := some false
    }
    let mitBeziehungErheblich := {
      basis with
        stelltGeschaeftsbeziehungHer := some true
        wertErheblichGesteigert := some true
    }
    kapitelIIIAnwendbar ohneBeziehungErheblich = .nein ∧
    ausnahmeArt2Nr11BuchstAErfuellt ohneBeziehungErheblich = .ja ∧
    kapitelIIIAnwendbar ohneBeziehungUnerheblich = .nein ∧
    ausnahmeArt2Nr11BuchstAErfuellt ohneBeziehungUnerheblich = .nein ∧
    kapitelIIIAnwendbar mitBeziehungUnerheblich = .ja ∧
    kapitelIIIAnwendbar mitBeziehungErheblich = .ja ∧
    kapitelIIIAnwendbar { basis with wertErheblichGesteigert := some true } = .offen := by
  decide

/-- Art. 15: Eine anerkannte datenaltruistische Organisation ist von Kapitel III befreit,
    solange sie keine Geschäftsbeziehungen herstellt — sobald sie aber Geschäftsbeziehungen
    zwischen einer unbestimmten Zahl von Dateninhabern/Betroffenen und Datennutzern anbahnt,
    greift Kapitel III voll ein. -/
theorem art15_altruismus_ausnahme_und_rueckausnahme :
    let reinAltruistisch : KapitelIIIAnwendungsfall := {
      stichtag := 20260101
      einordnung := .vermittlungsdienst .dateninhaberZuDatennutzer
      stelltGeschaeftsbeziehungHer := none
      wertErheblichGesteigert := none
      gemeinnuetzigeDatenaltruismusEinrichtung := true
      altruismusStelltGeschaeftsbeziehungenHer := false
      erbrachteDienstBereitsAm23Juni2022 := false
    }
    let mitGeschaeftsbeziehung : KapitelIIIAnwendungsfall := {
      reinAltruistisch with altruismusStelltGeschaeftsbeziehungenHer := true
    }
    kapitelIIIAnwendbar reinAltruistisch = .nein ∧
    kapitelIIIAnwendbar mitGeschaeftsbeziehung = .ja := by
  decide

/-- Art. 11 Abs. 8: Beidseitiger Grenzwertbeweis zur 1-Wochen-Frist (7 Tage) für die
    standardisierte Eingangs- und Vollständigkeitsbestätigung (`< 7`, `= 7`, `> 7`). -/
theorem art11_8_eine_woche_bestaetigung_grenzen (t : Nat) :
    (t ≤ 7 → eingangsbestaetigungArt11Abs8Fristgerecht true true t = .ja) ∧
    (t > 7 → eingangsbestaetigungArt11Abs8Fristgerecht true true t = .nein) := by
  constructor <;> intro h
  · have hLe : t ≤ fristEingangsbestaetigungArt11Abs8Tage := h
    simp [eingangsbestaetigungArt11Abs8Fristgerecht, hLe]
  · have hNotLe : ¬ (t ≤ fristEingangsbestaetigungArt11Abs8Tage) := by
      unfold fristEingangsbestaetigungArt11Abs8Tage; omega
    simp [eingangsbestaetigungArt11Abs8Fristgerecht, hNotLe]

/-- Art. 11 Abs. 8, 12 und 13 konkret an den jeweiligen Tagesgrenzen (`6/7/8`, `13/14/15`,
    `14/15/16`). -/
theorem art11_fristen_konkrete_grenzwerte :
    eingangsbestaetigungArt11Abs8Fristgerecht true true 6 = .ja ∧
    eingangsbestaetigungArt11Abs8Fristgerecht true true 7 = .ja ∧
    eingangsbestaetigungArt11Abs8Fristgerecht true true 8 = .nein ∧
    aenderungsmeldungArt11Abs12Fristgerecht 14 = true ∧
    aenderungsmeldungArt11Abs12Fristgerecht 15 = false ∧
    einstellungsmeldungArt11Abs13Fristgerecht 15 = true ∧
    einstellungsmeldungArt11Abs13Fristgerecht 16 = false := by
  decide

/-- Art. 11 Abs. 4 vs. Abs. 9: Unmittelbar nach vollständiger Anmeldung darf der Anbieter die
    Tätigkeit unionsweit aufnehmen (`true`), das EU-Gütesiegel („in der Union anerkannter Anbieter
    von Datenvermittlungsdiensten“) aber erst nach behördlicher Konformitätsbestätigung führen. -/
theorem art11_4_vs_abs9_taetigkeitsaufnahme_ohne_guetesiegel :
    let nachAnmeldung : AnmeldeStatusArt11 := {
      niederlassung := .hauptniederlassungInUnion .DE
      anmeldungEingereicht := true
      alleSiebenAngabenAbs6Vollstaendig := true
      behoerdlicheKonformitaetsbestaetigungAbs9Erhalten := false
    }
    let nachBestaetigung : AnmeldeStatusArt11 := {
      nachAnmeldung with behoerdlicheKonformitaetsbestaetigungAbs9Erhalten := true
    }
    taetigkeitsaufnahmeZulaessigArt11Abs4 nachAnmeldung = true ∧
    euGuetesiegelZulaessigArt11Abs9 nachAnmeldung = false ∧
    euGuetesiegelZulaessigArt11Abs9 nachBestaetigung = true := by
  decide

/-- Art. 12 Buchst. a: Fehlende strukturelle Trennung (keine gesonderte juristische Person) führt
    unter jeder Lesart zwingend zur Rechtswidrigkeit (`.nein`). -/
theorem art12_a_strukturelle_trennung_zwingend (l : LesartArt12BuchstA)
    (p : NeutralitaetsPruefungArt12) (h : p.gesonderteJuristischePerson = false) :
    neutralitaetArt12Konform l p = .nein := by
  simp [neutralitaetArt12Konform, h]

/-- Art. 12 Buchst. b, c, g und o: Jeder Verstoß gegen das Koppelungsverbot, die
    Metadaten-Zweckbindung oder -Herausgabepflicht, die Betrugsprävention oder die Protokollpflicht
    führt zwingend zu `.nein`. -/
theorem art12_harte_neutralitaetspflichten (l : LesartArt12BuchstA)
    (p : NeutralitaetsPruefungArt12)
    (h : p.keineKoppelungKonditionen = false ∨
         p.metadatenNurFuerDienstentwicklung = false ∨
         p.metadatenAufAnfrageBereitgestellt = false ∨
         p.verfahrenGegenBetrugUndMissbrauch = false ∨
         p.fuehrtProtokoll = false) :
    neutralitaetArt12Konform l p = .nein := by
  rcases h with h | h | h | h | h <;> simp [neutralitaetArt12Konform, h]

/-- **Spannung zwischen Art. 12 Buchst. a (operativer Wortlaut) und ErwG 33 Satz 7:**
    Verwendet ein Anbieter die vermittelten *Nutzdaten* (nicht bloß Metadaten nach Buchst. c)
    zur Verbesserung seines eigenen Datenvermittlungsdienstes, verneint der strikte operative Text
    des Art. 12 Buchst. a die Zulässigkeit (`.nein`), während die ErwG-33-Lesart sie bejaht
    (`.ja`). Sonstige Eigennutzung scheitert unter beiden Lesarten (`.nein`). -/
theorem art12_a_vs_erwg33_divergenz :
    let basis : NeutralitaetsPruefungArt12 := {
      dienstart := .dateninhaberZuDatennutzer
      nutzdatenVerwendung := .verbesserungEigenerVermittlungsdienst
      gesonderteJuristischePerson := true
      keineKoppelungKonditionen := true
      metadatenNurFuerDienstentwicklung := true
      metadatenAufAnfrageBereitgestellt := true
      formatneutralitaetUndOptOut := some true
      zusatzwerkzeugeNurMitZustimmung := some true
      zugangFairTransparentNichtdiskriminierend := some true
      verfahrenGegenBetrugUndMissbrauch := true
      insolvenzFortfuehrungUndZugangGesichert := some true
      interoperabilitaetGewaehrleistet := some true
      sicherheitUndSchutzNichtPersonenbezogen := some true
      bestesInteresseBetroffener := none
      einwilligungsWerkzeugeKonform := some true
      fuehrtProtokoll := true
    }
    neutralitaetArt12Konform .wortlautOperativStrikt basis = .nein ∧
    neutralitaetArt12Konform .erwg33DienstverbesserungZulaessig basis = .ja ∧
    neutralitaetArt12Konform .erwg33DienstverbesserungZulaessig
      { basis with nutzdatenVerwendung := .sonstigeEigennutzung } = .nein := by
  decide

/-- Art. 12 Buchst. m: Die Treuhandpflicht im besten Interesse betroffener Personen greift bei
    Art.-10-Buchst.-b-Diensten (PIMS), nicht aber bei reinen B2B-Diensten nach Art. 10 Buchst. a. -/
theorem art12_m_treuhandpflicht_nur_bei_betroffenen_personen :
    let basis : NeutralitaetsPruefungArt12 := {
      dienstart := .dateninhaberZuDatennutzer
      nutzdatenVerwendung := .nurBereitstellungAnDatennutzer
      gesonderteJuristischePerson := true
      keineKoppelungKonditionen := true
      metadatenNurFuerDienstentwicklung := true
      metadatenAufAnfrageBereitgestellt := true
      formatneutralitaetUndOptOut := some true
      zusatzwerkzeugeNurMitZustimmung := some true
      zugangFairTransparentNichtdiskriminierend := some true
      verfahrenGegenBetrugUndMissbrauch := true
      insolvenzFortfuehrungUndZugangGesichert := some true
      interoperabilitaetGewaehrleistet := some true
      sicherheitUndSchutzNichtPersonenbezogen := some true
      bestesInteresseBetroffener := some false
      einwilligungsWerkzeugeKonform := some true
      fuehrtProtokoll := true
    }
    neutralitaetArt12Konform .wortlautOperativStrikt basis = .ja ∧
    neutralitaetArt12Konform .wortlautOperativStrikt
      { basis with dienstart := .betroffeneOderNatuerlichePersonZuDatennutzer } = .nein := by
  decide

/-- Art. 14 Abs. 4 Buchst. c und Abs. 6: Untersagung samt Registerstreichung erfordert zwingend
    einen schweren oder wiederholten, trotz vorheriger Abs.-3-Mitteilung unbehobenen Verstoß sowie
    eine Umsetzungsfrist von höchstens 30 Tagen (`29`, `30` zulässig; `31` unzulässig). -/
theorem art14_untersagung_und_30_tage_grenze :
    let basis : AufsichtsMassnahmeFallArt14 := {
      massnahme := .einstellungUndRegisterstreichung
      verstossFestgestellt := true
      anhoerungAbs3Erfolgt := true
      schwererOderWiederholterUnbehobenerVerstoss := some true
      drittlandsVertreterMangelAbs5 := false
      verhaeltnismaessig := some true
      gesetzteUmsetzungsFristTage := 30
      begruendetUndUnverzueglichMitgeteilt := true
    }
    aufsichtsmassnahmeArt14Zulaessig { basis with gesetzteUmsetzungsFristTage := 29 } = .ja ∧
    aufsichtsmassnahmeArt14Zulaessig { basis with gesetzteUmsetzungsFristTage := 30 } = .ja ∧
    aufsichtsmassnahmeArt14Zulaessig { basis with gesetzteUmsetzungsFristTage := 31 } = .nein ∧
    aufsichtsmassnahmeArt14Zulaessig { basis with anhoerungAbs3Erfolgt := false } = .nein ∧
    aufsichtsmassnahmeArt14Zulaessig
      { basis with schwererOderWiederholterUnbehobenerVerstoss := some false } = .nein := by
  decide

end EuLawLean.DGA
