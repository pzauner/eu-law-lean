import EuLawLean.DSA.Kleinunternehmen
import EuLawLean.DSA.Nutzerzahlen

/-!
# Gestuftes Pflichtensystem (Kapitel III DSA)

Rechtsakt: Verordnung (EU) 2022/2065 (DSA), Amtsblattfassung ABl. L 277 vom 27. 10. 2022
(CELEX `32022R2065`). Art. 32 Abs. 1 UAbs. 2 und Art. 35 Abs. 1 Buchst. i sind in der deutschen
Fassung berichtigt (ABl. L 2026/90910 und L 2026/90210); zitiert werden hier nur unberichtigte
Sätze dieser Artikel.

Modelliert: Für jede Pflicht der Abschnitte 1 bis 5 von Kapitel III der Adressatenkreis:
* Abschnitt 1 (alle Vermittlungsdienste): Art. 11, 12, 13, 14 Abs. 1 bis 4, 15.
* Art. 14 Abs. 5 (sehr große Plattformen und Suchmaschinen), obwohl in Abschnitt 1.
* Abschnitt 2 (Hostingdienste einschließlich Online-Plattformen): Art. 16, 17, 18.
* Abschnitt 3 (Online-Plattformen): Art. 20, 21, 22, 23, 24 Abs. 1, 2, 3 und 5, 25, 26, 27, 28.
  Art. 24 Abs. 2 und 3 richten sich auch an Online-Suchmaschinen.
* Abschnitt 4 (Plattformen, die Verbrauchern Fernabsatzverträge mit Unternehmern ermöglichen):
  Art. 30, 31, 32.
* Abschnitt 5 (sehr große Plattformen und Suchmaschinen): Art. 34, 35, 37, 38, 39, 40, 41, 42, 43.
* Ausnahmen: Art. 13 nur ohne Niederlassung in der Union; Art. 15 Abs. 2, Art. 19 und Art. 29 aus
  `EuLawLean.DSA.Kleinunternehmen`.

Ergebnis je Pflicht: `nein`, wenn der Anbieter nicht Adressat ist oder ausgenommen ist; `ja`, wenn
er Adressat ist; `offen`, wenn die Pflicht zusätzlich an eine nicht modellierte Tatsache anknüpft
(Art. 26 und 39: Werbung; Art. 27 und 38: Empfehlungssysteme; Art. 28: für Minderjährige
zugänglich).

Satz: Die Pflichten sind monoton in der Stufe (`erfasst_monoton`): Wer in der Halbordnung der
Stufen höher steht, hat bei gleichen übrigen Merkmalen jede Pflicht der niedrigeren Stufe auch.

Nicht modelliert: Inhalt und Erfüllung der Pflichten, Art. 36 (Krisenreaktion, nur auf Beschluss
der Kommission), Art. 44 bis 48 (Normen, Verhaltenskodizes), anlassbezogene Auslöser (Art. 17
setzt eine Beschränkung voraus, Art. 18 einen Verdacht) und der zeitliche Anwendungsbeginn nach
Art. 93.
-/

namespace EuLawLean.DSA

open EuLawLean

/-- Abschnitte von Kapitel III. -/
inductive Abschnitt where
  | eins | zwei | drei | vier | fuenf
deriving DecidableEq, Repr

/-- Modellierte Pflichten. -/
inductive Pflicht where
  /-- Art. 11: Kontaktstelle für Behörden. -/
  | kontaktstelleBehoerden
  /-- Art. 12: Kontaktstelle für Nutzer. -/
  | kontaktstelleNutzer
  /-- Art. 13: gesetzlicher Vertreter. -/
  | gesetzlicherVertreter
  /-- Art. 14 Abs. 1 bis 4: allgemeine Geschäftsbedingungen. -/
  | agb
  /-- Art. 14 Abs. 5: Zusammenfassung der AGB. -/
  | agbZusammenfassung
  /-- Art. 15: Transparenzbericht. -/
  | transparenzbericht
  /-- Art. 16: Melde- und Abhilfeverfahren. -/
  | meldeverfahren
  /-- Art. 17: Begründung von Beschränkungen. -/
  | begruendung
  /-- Art. 18: Meldung des Verdachts auf Straftaten. -/
  | straftatenmeldung
  /-- Art. 20: internes Beschwerdemanagementsystem. -/
  | beschwerdesystem
  /-- Art. 21 Abs. 1 UAbs. 2: Information über außergerichtliche Streitbeilegung. -/
  | streitbeilegung
  /-- Art. 22: vertrauenswürdige Hinweisgeber. -/
  | hinweisgeber
  /-- Art. 23: Maßnahmen gegen missbräuchliche Verwendung. -/
  | missbrauch
  /-- Art. 24 Abs. 1: zusätzliche Berichtsangaben. -/
  | berichtPlattform
  /-- Art. 24 Abs. 2: Veröffentlichung der Nutzerzahlen. -/
  | nutzerzahlVeroeffentlichen
  /-- Art. 24 Abs. 3: Übermittlung der Nutzerzahlen auf Verlangen. -/
  | nutzerzahlAufVerlangen
  /-- Art. 24 Abs. 5: Übermittlung von Begründungen an die Datenbank. -/
  | begruendungsdatenbank
  /-- Art. 25: Gestaltung der Online-Schnittstelle. -/
  | schnittstelle
  /-- Art. 26: Werbung. -/
  | werbung
  /-- Art. 27: Empfehlungssysteme. -/
  | empfehlungssysteme
  /-- Art. 28: Online-Schutz Minderjähriger. -/
  | minderjaehrige
  /-- Art. 30: Nachverfolgbarkeit von Unternehmern. -/
  | nachverfolgbarkeit
  /-- Art. 31: konforme Gestaltung. -/
  | konformeGestaltung
  /-- Art. 32: Recht auf Information. -/
  | verbraucherinformation
  /-- Art. 34: Risikobewertung. -/
  | risikobewertung
  /-- Art. 35: Risikominderung. -/
  | risikominderung
  /-- Art. 37: unabhängige Prüfung. -/
  | pruefung
  /-- Art. 38: Empfehlungssystem ohne Profiling. -/
  | ohneProfiling
  /-- Art. 39: Werbearchiv. -/
  | werbearchiv
  /-- Art. 40: Datenzugang. -/
  | datenzugang
  /-- Art. 41: Compliance-Abteilung. -/
  | compliance
  /-- Art. 42: erweiterte Transparenzberichte. -/
  | transparenzSehrGross
  /-- Art. 43: Aufsichtsgebühr. -/
  | aufsichtsgebuehr
deriving DecidableEq, Repr

/-- Adressatenkreise. -/
inductive Adressat where
  | alle
  | hosting
  | plattform
  | plattformOderSuchmaschine
  | marktplatz
  | sehrGross
deriving DecidableEq, Repr

namespace Pflicht

/-- Alle modellierten Pflichten. -/
def alle : List Pflicht :=
  [kontaktstelleBehoerden, kontaktstelleNutzer, gesetzlicherVertreter, agb, agbZusammenfassung,
   transparenzbericht, meldeverfahren, begruendung, straftatenmeldung, beschwerdesystem,
   streitbeilegung, hinweisgeber, missbrauch, berichtPlattform, nutzerzahlVeroeffentlichen,
   nutzerzahlAufVerlangen, begruendungsdatenbank, schnittstelle, werbung, empfehlungssysteme,
   minderjaehrige, nachverfolgbarkeit, konformeGestaltung, verbraucherinformation,
   risikobewertung, risikominderung, pruefung, ohneProfiling, werbearchiv, datenzugang,
   compliance, transparenzSehrGross, aufsichtsgebuehr]

theorem alle_laenge : alle.length = 33 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (p : Pflicht) : p ∈ alle := by cases p <;> decide

/-- Abschnitt von Kapitel III, in dem die Pflicht steht. -/
def abschnitt : Pflicht → Abschnitt
  | kontaktstelleBehoerden | kontaktstelleNutzer | gesetzlicherVertreter | agb
  | agbZusammenfassung | transparenzbericht => .eins
  | meldeverfahren | begruendung | straftatenmeldung => .zwei
  | beschwerdesystem | streitbeilegung | hinweisgeber | missbrauch | berichtPlattform
  | nutzerzahlVeroeffentlichen | nutzerzahlAufVerlangen | begruendungsdatenbank | schnittstelle
  | werbung | empfehlungssysteme | minderjaehrige => .drei
  | nachverfolgbarkeit | konformeGestaltung | verbraucherinformation => .vier
  | _ => .fuenf

/-- Adressatenkreis nach dem Wortlaut der jeweiligen Vorschrift. -/
def adressat : Pflicht → Adressat
  | kontaktstelleBehoerden | kontaktstelleNutzer | gesetzlicherVertreter | agb
  | transparenzbericht => .alle
  | agbZusammenfassung => .sehrGross
  | meldeverfahren | begruendung | straftatenmeldung => .hosting
  | nutzerzahlVeroeffentlichen | nutzerzahlAufVerlangen => .plattformOderSuchmaschine
  | beschwerdesystem | streitbeilegung | hinweisgeber | missbrauch | berichtPlattform
  | begruendungsdatenbank | schnittstelle | werbung | empfehlungssysteme
  | minderjaehrige => .plattform
  | nachverfolgbarkeit | konformeGestaltung | verbraucherinformation => .marktplatz
  | _ => .sehrGross

/-- Die Pflicht knüpft zusätzlich an eine nicht modellierte Tatsache an. -/
def bedingt : Pflicht → Bool
  | werbung | empfehlungssysteme | minderjaehrige | ohneProfiling | werbearchiv => true
  | _ => false

/-- Wörtliches Zitat zur Pflicht. -/
def zitat : Pflicht → Zitat
  | kontaktstelleBehoerden => EuLawLean.zitat "32022R2065" "Art. 11 Abs. 1"
      "Die Anbieter von Vermittlungsdiensten benennen eine zentrale Kontaktstelle, damit sie auf \
      elektronischem Wege unmittelbar mit den Behörden der Mitgliedstaaten, der Kommission und dem \
      in Artikel 61 genannten Gremium in Bezug auf die Anwendung dieser Verordnung kommunizieren \
      können."
  | kontaktstelleNutzer => EuLawLean.zitat "32022R2065" "Art. 12 Abs. 1"
      "Die Anbieter von Vermittlungsdiensten benennen eine zentrale Kontaktstelle, die es den \
      Nutzern ermöglicht, direkt und schnell mit ihnen zu kommunizieren"
  | gesetzlicherVertreter => EuLawLean.zitat "32022R2065" "Art. 13 Abs. 1"
      "Die Anbieter von Vermittlungsdiensten, die keine Niederlassung in der Union haben, aber \
      Dienstleistungen in der Union anbieten, benennen schriftlich eine juristische oder \
      natürliche Person, die in einem der Mitgliedstaaten, in denen sie ihre Dienste anbieten, als \
      ihr gesetzlicher Vertreter fungiert."
  | agb => EuLawLean.zitat "32022R2065" "Art. 14 Abs. 1"
      "Die Anbieter von Vermittlungsdiensten machen in ihren allgemeinen Geschäftsbedingungen \
      Angaben zu etwaigen Beschränkungen in Bezug auf die von den Nutzern bereitgestellten \
      Informationen, die sie im Zusammenhang mit der Nutzung ihres Dienstes auferlegen."
  | agbZusammenfassung => EuLawLean.zitat "32022R2065" "Art. 14 Abs. 5"
      "Die Anbieter sehr großer Online-Plattformen und sehr großer Suchmaschinen stellen den Nutzern \
      eine kompakte, leicht zugängliche und maschinenlesbare Zusammenfassung der allgemeinen \
      Geschäftsbedingungen"
  | transparenzbericht => EuLawLean.zitat "32022R2065" "Art. 15 Abs. 1"
      "Die Anbieter von Vermittlungsdiensten stellen mindestens einmal jährlich in einem \
      maschinenlesbaren Format und auf leicht zugängliche Art und Weise klare, leicht verständliche \
      Berichte"
  | meldeverfahren => EuLawLean.zitat "32022R2065" "Art. 16 Abs. 1"
      "Die Hostingdiensteanbieter richten Verfahren ein, nach denen Personen oder Einrichtungen \
      ihnen das Vorhandensein von Einzelinformationen in ihren Diensten melden können, die die \
      betreffende Person oder Einrichtung als rechtswidrige Inhalte ansieht."
  | begruendung => EuLawLean.zitat "32022R2065" "Art. 17 Abs. 1"
      "Die Hostingdiensteanbieter legen allen betroffenen Nutzern eine klare und spezifische \
      Begründung für alle folgenden Beschränkungen vor"
  | straftatenmeldung => EuLawLean.zitat "32022R2065" "Art. 18 Abs. 1"
      "Erhält ein Hostingdiensteanbieter Kenntnis von Informationen, die den Verdacht begründen, \
      dass eine Straftat, die eine Gefahr für das Leben oder die Sicherheit einer Person oder von \
      Personen darstellt, begangen wurde, begangen wird oder begangen werden könnte, so teilt er \
      seinen Verdacht unverzüglich den Strafverfolgungs- oder Justizbehörden des betreffenden \
      Mitgliedstaats oder der betreffenden Mitgliedstaaten mit"
  | beschwerdesystem => EuLawLean.zitat "32022R2065" "Art. 20 Abs. 1"
      "Die Anbieter von Online-Plattformen gewähren den Nutzern einschließlich meldenden Personen \
      oder Einrichtungen während eines Zeitraums von mindestens sechs Monaten nach einer \
      Entscheidung gemäß diesem Absatz Zugang zu einem wirksamen internen \
      Beschwerdemanagementsystem"
  | streitbeilegung => EuLawLean.zitat "32022R2065" "Art. 21 Abs. 1 UAbs. 2"
      "Die Anbieter von Online-Plattformen stellen sicher, dass die Informationen über die in \
      Unterabsatz 1 genannte Möglichkeit der Nutzer hinsichtlich des Zugangs zu einer \
      außergerichtlichen Streitbeilegung in klarer und benutzerfreundlicher Form auf ihrer \
      Online-Schnittstelle leicht zugänglich sind."
  | hinweisgeber => EuLawLean.zitat "32022R2065" "Art. 22 Abs. 1"
      "Die Anbieter von Online-Plattformen ergreifen die erforderlichen technischen und \
      organisatorischen Maßnahmen, damit Meldungen, die von in ihrem ausgewiesenen Fachgebiet \
      tätigen vertrauenswürdigen Hinweisgebern über die in Artikel 16 genannten Mechanismen \
      übermittelt werden, vorrangig behandelt und unverzüglich bearbeitet und einer Entscheidung \
      zugeführt werden."
  | missbrauch => EuLawLean.zitat "32022R2065" "Art. 23 Abs. 1"
      "Die Anbieter von Online-Plattformen setzen die Erbringung ihrer Dienste für Nutzer, die \
      häufig und offensichtlich rechtswidrige Inhalte bereitstellen, für einen angemessenen \
      Zeitraum nach vorheriger Warnung aus."
  | berichtPlattform => EuLawLean.zitat "32022R2065" "Art. 24 Abs. 1"
      "Zusätzlich zu den in Artikel 15 genannten Informationen nehmen die Anbieter von \
      Online-Plattformen in die in jenem Artikel genannten Berichte folgende Informationen auf:"
  | nutzerzahlVeroeffentlichen => EuLawLean.zitat "32022R2065" "Art. 24 Abs. 2"
      "veröffentlichen Anbieter für jede Online-Plattform oder Online-Suchmaschine in einem \
      öffentlich zugänglichen Bereich ihrer Online-Schnittstelle Informationen über die \
      durchschnittliche monatliche Zahl ihrer aktiven Nutzer in der Union"
  | nutzerzahlAufVerlangen => EuLawLean.zitat "32022R2065" "Art. 24 Abs. 3"
      "Die Anbieter von Online-Plattformen oder Online-Suchmaschinen übermitteln dem Koordinator für \
      digitale Dienste am Niederlassungsort und der Kommission auf deren Verlangen und unverzüglich \
      die in Absatz 2 genannten Informationen, die zum Zeitpunkt dieses Verlangens aktualisiert \
      werden."
  | begruendungsdatenbank => EuLawLean.zitat "32022R2065" "Art. 24 Abs. 5"
      "Die Anbieter von Online-Plattformen übermitteln der Kommission unverzüglich die in Artikel 17 \
      Absatz 1 genannten Entscheidungen und Begründungen für die Aufnahme in eine öffentlich \
      zugängliche, von der Kommission verwaltete maschinenlesbare Datenbank."
  | schnittstelle => EuLawLean.zitat "32022R2065" "Art. 25 Abs. 1"
      "Anbieter von Online-Plattformen dürfen ihre Online-Schnittstellen nicht so konzipieren, \
      organisieren oder betreiben, dass Nutzer getäuscht, manipuliert oder anderweitig in ihrer \
      Fähigkeit, freie und informierte Entscheidungen zu treffen, maßgeblich beeinträchtigt oder \
      behindert werden."
  | werbung => EuLawLean.zitat "32022R2065" "Art. 26 Abs. 1"
      "Die Anbieter von Online-Plattformen, die Werbung auf ihren Online-Schnittstellen darstellen, \
      stellen sicher, dass Nutzer für jede einzelne Werbung, die jedem einzelnen Nutzer dargestellt \
      wird, in der Lage sind, in klarer, präziser und eindeutiger Weise und in Echtzeit Folgendes zu \
      erkennen:"
  | empfehlungssysteme => EuLawLean.zitat "32022R2065" "Art. 27 Abs. 1"
      "Anbieter von Online-Plattformen, die Empfehlungssysteme verwenden, müssen in ihren \
      allgemeinen Geschäftsbedingungen in klarer und verständlicher Sprache die wichtigsten \
      Parameter, die in ihren Empfehlungssystemen verwendet werden, sowie alle Möglichkeiten für \
      die Nutzer, diese wichtigen Parameter zu ändern oder zu beeinflussen, darlegen."
  | minderjaehrige => EuLawLean.zitat "32022R2065" "Art. 28 Abs. 1"
      "Anbieter von Online-Plattformen, die für Minderjährige zugänglich sind, müssen geeignete und \
      verhältnismäßige Maßnahmen ergreifen, um für ein hohes Maß an Privatsphäre, Sicherheit und \
      Schutz von Minderjährigen innerhalb ihres Dienstes zu sorgen."
  | nachverfolgbarkeit => EuLawLean.zitat "32022R2065" "Art. 30 Abs. 1"
      "Anbieter von Online-Plattformen, die Verbrauchern den Abschluss von Fernabsatzverträgen mit \
      Unternehmern ermöglichen, stellen sicher, dass Unternehmer diese Online-Plattformen nur dann \
      benutzen können, um bei Verbrauchern in der Union für ihre Produkte oder Dienstleistungen zu \
      werben und ihnen diese anzubieten, wenn sie vor der Benutzung ihrer Dienste zu diesen Zwecken \
      folgende Informationen erhalten haben"
  | konformeGestaltung => EuLawLean.zitat "32022R2065" "Art. 31 Abs. 1"
      "Anbieter von Online-Plattformen, die Verbrauchern den Abschluss von Fernabsatzverträgen mit \
      Unternehmern ermöglichen, stellen sicher, dass ihre Online-Schnittstelle so konzipiert und \
      organisiert ist, dass die Unternehmer ihren Verpflichtungen in Bezug auf vorvertragliche \
      Informationen, Konformität und Produktsicherheitsinformationen nach geltendem Unionsrecht \
      nachkommen können."
  | verbraucherinformation => EuLawLean.zitat "32022R2065" "Art. 32 Abs. 1 UAbs. 1"
      "Erhält ein Anbieter einer Online-Plattform, die Verbrauchern den Abschluss von \
      Fernabsatzverträgen mit Unternehmern ermöglicht, unabhängig von den verwendeten Mitteln \
      Kenntnis, dass ein rechtswidriges Produkt oder eine rechtswidrige Dienstleistung von einem \
      Unternehmer über seine Dienste Verbrauchern in der Union angeboten wurde, so informiert er"
  | risikobewertung => EuLawLean.zitat "32022R2065" "Art. 34 Abs. 1"
      "Die Anbieter sehr großer Online-Plattformen und sehr großer Online-Suchmaschinen ermitteln, \
      analysieren und bewerten sorgfältig alle systemischen Risiken in der Union"
  | risikominderung => EuLawLean.zitat "32022R2065" "Art. 35 Abs. 1"
      "Die Anbieter sehr großer Online-Plattformen und sehr großer Online-Suchmaschinen ergreifen \
      angemessene, verhältnismäßige und wirksame Risikominderungsmaßnahmen, die auf die gemäß \
      Artikel 34 ermittelten besonderen systemischen Risiken zugeschnitten sind"
  | pruefung => EuLawLean.zitat "32022R2065" "Art. 37 Abs. 1"
      "Die Anbieter sehr großer Online-Plattformen und sehr großer Online-Suchmaschinen werden \
      mindestens einmal jährlich auf eigene Kosten einer unabhängigen Prüfung unterzogen"
  | ohneProfiling => EuLawLean.zitat "32022R2065" "Art. 38"
      "Zusätzlich zu den in Artikel 27 festgelegten Anforderungen legen die Anbieter sehr großer \
      Online-Plattformen und sehr großer Online-Suchmaschinen, die Empfehlungssysteme verwenden, \
      mindestens eine Option für jedes ihrer Empfehlungssysteme vor, die nicht auf Profiling gemäß \
      Artikel 4 Absatz 4 der Verordnung (EU) 2016/679 beruht."
  | werbearchiv => EuLawLean.zitat "32022R2065" "Art. 39 Abs. 1"
      "Die Anbieter sehr großer Online-Plattformen oder sehr großer Online-Suchmaschinen, die \
      Werbung auf ihren Online-Schnittstellen anzeigen, stellen die in Absatz 2 genannten Angaben \
      in einem spezifischen Bereich ihrer Online-Schnittstelle zusammen"
  | datenzugang => EuLawLean.zitat "32022R2065" "Art. 40 Abs. 1"
      "Die Anbieter sehr großer Online-Plattformen oder sehr großer Online-Suchmaschinen gewähren \
      dem Koordinator für digitale Dienste am Niederlassungsort oder der Kommission auf deren \
      begründetes Verlangen innerhalb einer darin genannten angemessenen Frist Zugang zu den Daten, \
      die für die Überwachung und Bewertung der Einhaltung dieser Verordnung erforderlich sind."
  | compliance => EuLawLean.zitat "32022R2065" "Art. 41 Abs. 1"
      "Anbieter sehr großer Online-Plattformen oder sehr großer Online-Suchmaschinen richten eine \
      Compliance-Abteilung ein, die unabhängig von ihren operativen Abteilungen ist"
  | transparenzSehrGross => EuLawLean.zitat "32022R2065" "Art. 42 Abs. 1"
      "Anbieter sehr großer Online-Plattformen oder sehr großer Online-Suchmaschinen veröffentlichen \
      spätestens zwei Monate nach dem in Artikel 33 Absatz 6 Unterabsatz 2 genannten \
      Anwendungsbeginn und danach mindestens alle sechs Monate die in Artikel 15 genannten Berichte."
  | aufsichtsgebuehr => EuLawLean.zitat "32022R2065" "Art. 43 Abs. 1"
      "Die Kommission erhebt von den Anbietern sehr großer Online-Plattformen und sehr großer \
      Online-Suchmaschinen bei ihrer Benennung gemäß Artikel 33 eine jährliche Aufsichtsgebühr."

end Pflicht

/-- Ein Anbieter mit den für Kapitel III erheblichen Merkmalen. -/
structure Anbieter where
  stufe : Stufe
  /-- Die Plattform ermöglicht Verbrauchern Fernabsatzverträge mit Unternehmern (Abschnitt 4). -/
  fernabsatz : Bool := false
  kmu : KmuStatus := .kein
  niederlassungInUnion : Bool := true
deriving Repr

/-- Gehört der Anbieter zum Adressatenkreis? -/
def Adressat.erfasst : Adressat → Anbieter → Bool
  | .alle, _ => true
  | .hosting, a => a.stufe.istHosting
  | .plattform, a => a.stufe.istPlattform
  | .plattformOderSuchmaschine, a => a.stufe.istPlattform || a.stufe.istSuchmaschine
  | .marktplatz, a => a.stufe.istPlattform && a.fernabsatz
  | .sehrGross, a => a.stufe.sehrGross

/-- Ausnahmen: Art. 13 (Niederlassung in der Union), Art. 15 Abs. 2, Art. 19 (Abschnitt 3 außer
    Art. 24 Abs. 3), Art. 29 (Abschnitt 4). -/
def ausgenommen (l : Lesart15) (a : Anbieter) : Pflicht → Bool
  | .gesetzlicherVertreter => a.niederlassungInUnion
  | .transparenzbericht => art15Ausgenommen l a.kmu a.stufe
  | .nutzerzahlAufVerlangen => false
  | p => (p.abschnitt == .drei && abschnitt3Ausgenommen a.kmu a.stufe) ||
      (p.abschnitt == .vier && abschnitt4Ausgenommen a.kmu a.stufe)

/-- Trifft die Pflicht den Anbieter dem Grunde nach? -/
def erfasst (l : Lesart15) (a : Anbieter) (p : Pflicht) : Bool :=
  p.adressat.erfasst a && !ausgenommen l a p

/-- Ergebnis je Pflicht (siehe Dateikopf). -/
def gilt (l : Lesart15) (a : Anbieter) (p : Pflicht) : Ergebnis :=
  if erfasst l a p then (if p.bedingt then .offen else .ja) else .nein

/-- Liste der Pflichten, die den Anbieter dem Grunde nach treffen. -/
def pflichtenVon (l : Lesart15) (a : Anbieter) : List Pflicht := Pflicht.alle.filter (erfasst l a)

/-! ## Monotonie in der Stufe -/

/-- Höhere Stufe, gleiche übrige Merkmale: jede Pflicht der niedrigeren Stufe gilt auch dort. -/
theorem erfasst_monoton (l : Lesart15) (a b : Anbieter) (hs : Stufe.unter a.stufe b.stufe = true)
    (hf : a.fernabsatz = b.fernabsatz) (hk : a.kmu = b.kmu)
    (hn : a.niederlassungInUnion = b.niederlassungInUnion) (p : Pflicht)
    (h : erfasst l a p = true) : erfasst l b p = true := by
  obtain ⟨sa, f, k, n⟩ := a
  obtain ⟨sb, f', k', n'⟩ := b
  simp only at hs hf hk hn
  subst hf hk hn
  cases sa <;> cases sb <;> simp [Stufe.unter] at hs <;> cases p <;> cases l <;>
    simp_all [erfasst, ausgenommen, Adressat.erfasst, Pflicht.adressat, Pflicht.abschnitt,
      Stufe.istHosting, Stufe.istPlattform, Stufe.istSuchmaschine, Stufe.sehrGross,
      art15Ausgenommen, abschnitt3Ausgenommen, abschnitt4Ausgenommen]

/-- Folgerung für die Pflichtenlisten. -/
theorem pflichtenVon_monoton (l : Lesart15) (a b : Anbieter)
    (hs : Stufe.unter a.stufe b.stufe = true) (hf : a.fernabsatz = b.fernabsatz)
    (hk : a.kmu = b.kmu) (hn : a.niederlassungInUnion = b.niederlassungInUnion) (p : Pflicht)
    (h : p ∈ pflichtenVon l a) : p ∈ pflichtenVon l b := by
  simp only [pflichtenVon, List.mem_filter] at *
  exact ⟨h.1, erfasst_monoton l a b hs hf hk hn p h.2⟩

/-- Ohne KMU-Status hat ein Anbieter jede Pflicht, die er mit KMU-Status hätte. -/
theorem kmu_entlastet_nur (l : Lesart15) (a : Anbieter) (p : Pflicht)
    (h : erfasst l a p = true) : erfasst l { a with kmu := .kein } p = true := by
  obtain ⟨s, f, k, n⟩ := a
  cases s <;> cases p <;> cases l <;>
    simp_all [erfasst, ausgenommen, Adressat.erfasst, Pflicht.adressat, Pflicht.abschnitt,
      Stufe.istHosting, Stufe.istPlattform, Stufe.istSuchmaschine, Stufe.sehrGross,
      art15Ausgenommen, abschnitt3Ausgenommen, abschnitt4Ausgenommen, inUebergangszeit]

/-- Abschnitt 5 trifft nur sehr große Plattformen und Suchmaschinen. -/
theorem abschnitt5_nur_sehr_gross (l : Lesart15) (a : Anbieter) (p : Pflicht)
    (hp : p.abschnitt = .fuenf) (h : erfasst l a p = true) : a.stufe.sehrGross = true := by
  cases p <;> simp_all [erfasst, Pflicht.abschnitt, Pflicht.adressat, Adressat.erfasst]

/-- Abschnitt 2 trifft nur Hostingdienste. -/
theorem abschnitt2_nur_hosting (l : Lesart15) (a : Anbieter) (p : Pflicht)
    (hp : p.abschnitt = .zwei) (h : erfasst l a p = true) : a.stufe.istHosting = true := by
  cases p <;> simp_all [erfasst, Pflicht.abschnitt, Pflicht.adressat, Adressat.erfasst]

/-! ## Beispiele -/

/-- Zugangsanbieter mit Niederlassung in der Union. -/
def zugang : Anbieter := { stufe := .vermittlung }
/-- Cloudspeicher (Hosting ohne Plattform). -/
def cloud : Anbieter := { stufe := .hosting }
/-- Online-Forum. -/
def forum : Anbieter := { stufe := .plattform }
/-- Online-Marktplatz. -/
def marktplatz : Anbieter := { stufe := .plattform, fernabsatz := true }
/-- Sehr großer Online-Marktplatz. -/
def sehrGrosserMarktplatz : Anbieter := { stufe := .sehrGrossePlattform, fernabsatz := true }
/-- Kleines Forum (Kleinunternehmen). -/
def kleinesForum : Anbieter := { stufe := .plattform, kmu := .kleinOderKleinst }
/-- Online-Suchmaschine. -/
def suche : Anbieter := { stufe := .suchmaschine }
/-- Sehr große Online-Suchmaschine. -/
def sehrGrosseSuche : Anbieter := { stufe := .sehrGrosseSuchmaschine }
/-- Hostinganbieter ohne Niederlassung in der Union. -/
def drittstaatHosting : Anbieter := { stufe := .hosting, niederlassungInUnion := false }

theorem zugang_pflichten (l : Lesart15) :
    pflichtenVon l zugang = [.kontaktstelleBehoerden, .kontaktstelleNutzer, .agb,
      .transparenzbericht] := by cases l <;> rfl

theorem cloud_pflichten (l : Lesart15) : (pflichtenVon l cloud).length = 7 := by cases l <;> rfl
theorem forum_pflichten (l : Lesart15) : (pflichtenVon l forum).length = 19 := by cases l <;> rfl
theorem marktplatz_pflichten (l : Lesart15) : (pflichtenVon l marktplatz).length = 22 := by
  cases l <;> rfl
theorem sehrGrosserMarktplatz_pflichten (l : Lesart15) :
    (pflichtenVon l sehrGrosserMarktplatz).length = 32 := by cases l <;> rfl
theorem suche_pflichten (l : Lesart15) :
    pflichtenVon l suche = [.kontaktstelleBehoerden, .kontaktstelleNutzer, .agb,
      .transparenzbericht, .nutzerzahlVeroeffentlichen, .nutzerzahlAufVerlangen] := by
  cases l <;> rfl
theorem sehrGrosseSuche_pflichten (l : Lesart15) :
    (pflichtenVon l sehrGrosseSuche).length = 16 := by cases l <;> rfl

/-- Ein kleines Forum: Abschnitte 1 (ohne Art. 15) und 2 sowie Art. 24 Abs. 3. -/
theorem kleinesForum_pflichten (l : Lesart15) :
    pflichtenVon l kleinesForum = [.kontaktstelleBehoerden, .kontaktstelleNutzer, .agb,
      .meldeverfahren, .begruendung, .straftatenmeldung, .nutzerzahlAufVerlangen] := by
  cases l <;> rfl

theorem art13_drittstaat (l : Lesart15) : gilt l drittstaatHosting .gesetzlicherVertreter = .ja := by
  cases l <;> rfl
theorem art13_niederlassung (l : Lesart15) : gilt l cloud .gesetzlicherVertreter = .nein := by
  cases l <;> rfl

theorem forum_beschwerdesystem (l : Lesart15) : gilt l forum .beschwerdesystem = .ja := by
  cases l <;> rfl
theorem cloud_kein_beschwerdesystem (l : Lesart15) : gilt l cloud .beschwerdesystem = .nein := by
  cases l <;> rfl
theorem forum_werbung_offen (l : Lesart15) : gilt l forum .werbung = .offen := by
  cases l <;> rfl
theorem forum_keine_risikobewertung (l : Lesart15) : gilt l forum .risikobewertung = .nein := by
  cases l <;> rfl
theorem sehrGrosseSuche_risikobewertung (l : Lesart15) :
    gilt l sehrGrosseSuche .risikobewertung = .ja := by cases l <;> rfl
/-- Suchmaschinen sind keine Hostingdienste: kein Melde- und Abhilfeverfahren nach Art. 16. -/
theorem sehrGrosseSuche_kein_meldeverfahren (l : Lesart15) :
    gilt l sehrGrosseSuche .meldeverfahren = .nein := by cases l <;> rfl
/-- Art. 24 Abs. 2 trifft auch kleine Suchmaschinen; Art. 19 gilt nur für Plattformen. -/
theorem kleine_suche_veroeffentlicht (l : Lesart15) :
    gilt l { stufe := .suchmaschine, kmu := .kleinOderKleinst } .nutzerzahlVeroeffentlichen =
      .ja := by cases l <;> rfl
/-- Ein kleines Forum muss seine Nutzerzahlen nicht veröffentlichen, aber auf Verlangen übermitteln. -/
theorem kleinesForum_art24 (l : Lesart15) :
    gilt l kleinesForum .nutzerzahlVeroeffentlichen = .nein ∧
      gilt l kleinesForum .nutzerzahlAufVerlangen = .ja := by cases l <;> exact ⟨rfl, rfl⟩
/-- Ein kleiner Marktplatz ist von Abschnitt 4 ausgenommen, ein sehr großer nicht. -/
theorem kleiner_marktplatz (l : Lesart15) :
    gilt l { marktplatz with kmu := .kleinOderKleinst } .nachverfolgbarkeit = .nein ∧
      gilt l { sehrGrosserMarktplatz with kmu := .kleinOderKleinst } .nachverfolgbarkeit = .ja := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- Lesarten zu Art. 15 Abs. 2 bei einer sehr großen Suchmaschine, die Kleinunternehmen ist. -/
theorem kleine_sehr_grosse_suche_art15 :
    gilt .wortlaut { sehrGrosseSuche with kmu := .kleinOderKleinst } .transparenzbericht = .nein ∧
      gilt .systematisch { sehrGrosseSuche with kmu := .kleinOderKleinst } .transparenzbericht =
        .ja := ⟨rfl, rfl⟩

/-- Zusammenspiel mit der Benennung: Eine Plattform mit 100 Millionen Nutzern ohne Benennung hat
    keine Pflicht zur Risikobewertung. -/
theorem ohne_benennung_keine_risikobewertung (l : Lesart15) (l33 : Lesart33) (lf : Fristlesart)
    (t : Datum) :
    gilt l { stufe := stufeAm l33 lf .plattform none 100000000 t } .risikobewertung = .nein := by
  cases l <;> rfl

/-- Nach Benennung und Fristablauf trifft sie die Risikobewertung. -/
theorem nach_benennung_risikobewertung (l : Lesart15) :
    gilt l { stufe := stufeAm .benennung .abDatum .plattform (some benennungApril2023) 50000000
                (Datum.mk 2023 9 1) } .risikobewertung = .ja := by
  cases l <;> rfl

end EuLawLean.DSA
