import EuLawLean.KlauselRL.GeltungUndKontrolle

/-!
# Klauselrichtlinie 93/13/EWG: Missbräuchlichkeit, Transparenz, Unklarheitenregel und Anhang (Art. 3 Abs. 1 & 3, Art. 5, Anhang Nr. 1–2 RL 93/13/EWG)

Fassung: Konsolidierte Fassung vom 28. 5. 2022 (`01993L0013-20220528`, einschließlich RL
2011/83/EU und RL (EU) 2019/2161) der Richtlinie 93/13/EWG des Rates vom 5. April 1993 über
mißbräuchliche Klauseln in Verbraucherverträgen (ABl. L 95 vom 21. 4. 1993, S. 29); ergänzend
Erstfassung ABl. L 95 vom 21. 4. 1993 (`31993L0013`) ausschließlich für Erwägungsgründe (ErwG 16,
ErwG 17 und ErwG 20).

Quellenhinweis zur konsolidierten Textfassung (`01993L0013-20220528`):
In Anhang Nr. 2 Buchst. d enthält die nicht verbindliche konsolidierte DE-Fassung
`01993L0013-20220528` den OCR- bzw. Druckfehler „Buchstabe 1)“ statt „Buchstabe l)“ (die amtliche
Erstfassung im ABl. L 95 vom 21. 4. 1993 hat sowohl auf Deutsch als auch auf Französisch korrekt
„Buchstabe l)“ bzw. „Le point l)“). Das wörtliche Zitat `anhang_2_d` gibt den konsolidierten
Extrakt unverändert wieder; die Modellierung ordnet Buchst. d sachlich zutreffend Anhang Nr. 1
Buchst. l zu.

Modelliert:
* Art. 3 Abs. 1 i. V. m. ErwG 16: Generalklausel der Missbräuchlichkeit (kumulatives
  Zusammenspiel von nicht im Einzelnen ausgehandelter Klausel, Kontrollfähigkeit nach Art. 4
  Abs. 2, Verstoß gegen das Gebot von Treu und Glauben sowie erheblichem und ungerechtfertigtem
  Missverhältnis der vertraglichen Rechte und Pflichten zum Nachteil des Verbrauchers).
* Art. 5 Satz 1 bis 3 i. V. m. ErwG 11 und ErwG 20:
  - Satz 1: Transparenzgebot („stets klar und verständlich abgefaßt“ — nach EuGH Rs. C-26/13
    *Kásler* im Sinne **materieller Transparenz**, also nicht nur formaler und grammatikalischer,
    sondern auch wirtschaftlich nachvollziehbarer Verständlichkeit der Klauselfolgen für einen
    Durchschnittsverbraucher), dessen Wortlaut ausdrücklich an **schriftlich niedergelegte**
    Klauseln anknüpft (im Gegensatz zu Art. 4 Abs. 2 und ErwG 11 / ErwG 20);
  - Satz 2: *in dubio contra proferentem*-Unklarheitenregel („gilt die für den Verbraucher
    günstigste Auslegung“);
  - Satz 3: ausdrückliche Bereichsausnahme der Unklarheitenregel im Verbandsklageverfahren nach
    Art. 7 Abs. 2 (mit Lesarten-Gegenüberstellung zur **objektiven Auslegung** nach EuGH
    Rs. C-70/03 *Kommission/Spanien* Rn. 16–17).
* Art. 3 Abs. 3 i. V. m. ErwG 17 und **Anhang Nr. 1 Buchst. a bis q**: strukturierte Abbildung
  sämtlicher 17 Klauseltypen als **als Hinweis dienende und nicht erschöpfende Liste** — mit
  expliziter Einordnungsregel, dass die Nennung im Anhang auf Unionsebene weder automatisch zur
  Missbräuchlichkeit führt noch ungelistete Klauseln von der Missbräuchlichkeit ausschließt
  (Abgrenzung gegenüber mitgliedstaatlichen schwarzen Listen nach Art. 8 und Art. 8a Abs. 1
  Gedankenstrich 2).
* **Anhang Nr. 2 Buchst. a bis d** (Tragweite der Buchstaben g, j und l):
  - Buchst. a: Ausnahme von Nr. 1 Buchst. g für unbefristete Finanzdienstleistungsverträge bei
    triftigem Grund und alsbaldiger Unterrichtungspflicht;
  - Buchst. b UAbs. 1: Ausnahme von Nr. 1 Buchst. j für Zins- und Kostenänderungen bei
    Finanzdienstleistungen in begründeten Fällen mit unverzüglicher Unterrichtung und alsbaldigem
    Kündigungsrecht;
  - Buchst. b UAbs. 2: Ausnahme von Nr. 1 Buchst. j für einseitige Änderungen unbefristeter
    Verträge bei rechtzeitiger Inkenntnissetzung und Kündigungsrecht des Verbrauchers;
  - Buchst. c: Bereichsausnahme der Buchstaben g, j und l für kapitalmarkt- und börsenkursabhängige
    Wertpapier- und Finanzgeschäfte sowie Fremdwährungsgeschäfte, Reiseschecks und internationale
    Postanweisungen in Fremdwährung;
  - Buchst. d: Ausnahme von Nr. 1 Buchst. l für rechtmäßige Preisindexierungsklauseln mit
    ausdrücklich beschriebenem Preisänderungsmodus (zum OCR-Typo „Buchstabe 1)“ in
    `01993L0013-20220528` siehe oben).

Lesarten:
* `LesartVerbandsklageAuslegung` zur Rechtsfolge des Art. 5 Satz 3 im Verfahren nach Art. 7 Abs. 2:
  - `LesartVerbandsklageAuslegung.wortlautAusschlussSatz2`: gibt rein den Wortlaut des Art. 5
    Satz 3 wieder („gilt nicht“ — keine positive Auslegungsregel im Normtext selbst).
  - `LesartVerbandsklageAuslegung.eughObjektiveAuslegung`: bildet EuGH Rs. C-70/03
    (*Kommission/Spanien*, Rn. 16–17) ab, wonach Art. 5 Satz 3 verbindlich ist (Rn. 17) und eine
    **objektive Auslegung** im abstrakten Unterlassungsverfahren nach Art. 7 Abs. 2 es ermöglicht,
    unverständliche oder mehrdeutige Klauseln häufiger zu untersagen (Rn. 16). Die demgegenüber
    bekannte Formel der „kundenfeindlichsten Auslegung“ ist deutsche BGH-Doktrin, nicht Formulierung
    des EuGH.

Nicht modelliert:
* Einzelfall-Abwägung der materiellen Wertungsbegriffe („Treu und Glauben“, „erhebliches und
  ungerechtfertigtes Missverhältnis“, „klar und verständlich“, „triftiger Grund“, „rechtzeitig“,
  „angemessene Frist“, „ungebührlich“): diese werden ehrlich als `Option Bool` übergeben und führen
  bei `none` zu `Ergebnis.offen`.
* Nationale Klauselkataloge (z. B. §§ 308, 309 BGB oder § 6 KSchG) in ihren Einzeltatbeständen;
  diese werden abstrakt über `NationaleKlauselliste` (Art. 8 / Art. 8a Abs. 1 Gedankenstrich 2)
  berücksichtigt.
* Rechtsfolgen der Unverbindlichkeit, Restvertrag und Sanktionen (siehe
  `EuLawLean.KlauselRL.UnverbindlichkeitUndSanktionen`).
-/

namespace EuLawLean.KlauselRL

open EuLawLean

/-! ## Wörtliche Zitate (`01993L0013-20220528`; Erwägungsgründe aus `31993L0013`) -/

def art3_3 : Zitat := zitat "01993L0013-20220528" "Art. 3 Abs. 3"
  "Der Anhang enthält eine als Hinweis dienende und nicht erschöpfende Liste der Klauseln, die für \
  mißbräuchlich erklärt werden können."

def art5_voll : Zitat := zitat "01993L0013-20220528" "Art. 5"
  "Sind alle dem Verbraucher in Verträgen unterbreiteten Klauseln oder einige dieser Klauseln \
  schriftlich niedergelegt, so müssen sie stets klar und verständlich abgefaßt sein. Bei Zweifeln \
  über die Bedeutung einer Klausel gilt die für den Verbraucher günstigste Auslegung. Diese \
  Auslegungsregel gilt nicht im Rahmen der in Artikel 7 Absatz 2 vorgesehenen Verfahren."

def anhang_1_einl : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1"
  "Klauseln, die darauf abzielen oder zur Folge haben, daß"

def anhang_1_a : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. a"
  "die gesetzliche Haftung des Gewerbetreibenden ausgeschlossen oder eingeschränkt wird, wenn der \
  Verbraucher aufgrund einer Handlung oder Unterlassung des Gewerbetreibenden sein Leben verliert \
  oder einen Körperschaden erleidet;"

def anhang_1_b : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. b"
  "die Ansprüche des Verbrauchers gegenüber dem Gewerbetreibenden oder einer anderen Partei, \
  einschließlich der Möglichkeit, eine Verbindlichkeit gegenüber dem Gewerbetreibenden durch eine \
  etwaige Forderung gegen ihn auszugleichen, ausgeschlossen oder ungebührlich eingeschränkt \
  werden, wenn der Gewerbetreibende eine der vertraglichen Verpflichtungen ganz oder teilweise \
  nicht erfüllt oder mangelhaft erfüllt;"

def anhang_1_c : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. c"
  "der Verbraucher eine verbindliche Verpflichtung eingeht, während der Gewerbetreibende die \
  Erbringung der Leistungen an eine Bedingung knüpft, deren Eintritt nur von ihm abhängt;"

def anhang_1_d : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. d"
  "es dem Gewerbetreibenden gestattet wird, vom Verbraucher gezahlte Beträge einzubehalten, wenn \
  dieser darauf verzichtet, den Vertrag abzuschließen oder zu erfüllen, ohne daß für den \
  Verbraucher ein Anspruch auf eine Entschädigung in entsprechender Höhe seitens des \
  Gewerbetreibenden vorgesehen wird, wenn dieser selbst es unterläßt;"

def anhang_1_e : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. e"
  "dem Verbraucher, der seinen Verpflichtungen nicht nachkommt, ein unverhältmismäßig hoher \
  Entschädigungsbetrag auferlegt wird;"

def anhang_1_f : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. f"
  "es dem Gewerbetreibenden gestattet wird, nach freiem Ermessen den Vertrag zu kündigen, wenn das \
  gleiche Recht nicht auch dem Verbraucher eingeräumt wird, und es dem Gewerbetreibenden für den \
  Fall, daß er selbst den Vertrag kündigt, gestattet wird, die Beträge einzubehalten, die für von \
  ihm noch nicht erbrachte Leistungen gezahlt wurden;"

def anhang_1_g : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. g"
  "es dem Gewerbetreibenden — außer bei Vorliegen schwerwiegender Gründe — gestattet ist, einen \
  unbefristeten Vertrag ohne angemessene Frist zu kündigen;"

def anhang_1_h : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. h"
  "ein befristeter Vertrag automatisch verlängert wird, wenn der Verbraucher sich nicht gegenteilig \
  geäußert hat und als Termin für diese Äußerung des Willens des Verbrauchers, den Vertrag nicht \
  zu verlängern, ein vom Ablaufzeitpunkt des Vertrages ungebührlich weit entferntes Datum \
  festgelegt wurde;"

def anhang_1_i : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. i"
  "die Zustimmung des Verbrauchers zu Klauseln unwiderlegbar festgestellt wird, von denen er vor \
  Vertragsabschluß nicht tatsächlich Kenntnis nehmen konnte;"

def anhang_1_j : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. j"
  "der Gewerbetreibende die Vertragsklauseln einseitig ohne triftigen und im Vertrag aufgeführten \
  Grund ändern kann;"

def anhang_1_k : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. k"
  "der Gewerbetreibende die Merkmale des zu liefernden Erzeugnisses oder der zu erbringenden \
  Dienstleistung einseitig ohne triftigen Grund ändern kann;"

def anhang_1_l : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. l"
  "der Verkäufer einer Ware oder der Erbringer einer Dienstleistung den Preis zum Zeitpunkt der \
  Lieferung festsetzen oder erhöhen kann, ohne daß der Verbraucher in beiden Fällen ein \
  entsprechendes Recht hat, vom Vertrag zurückzutreten, wenn der Endpreis im Verhältnis zu dem \
  Preis, der bei Vertragsabschluß vereinbart wurde, zu hoch ist;"

def anhang_1_m : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. m"
  "dem Gewerbetreibenden das Recht eingeräumt ist zu bestimmen, ob die gelieferte Ware oder \
  erbrachte Dienstleistung den Vertragsbestimmungen entspricht, oder ihm das ausschließliche \
  Recht zugestanden wird, die Auslegung einer Vertragsklausel vorzunehmen;"

def anhang_1_n : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. n"
  "die Verpflichtung des Gewerbetreibenden zur Einhaltung der von seinen Vertretern eingegangenen \
  Verpflichtungen eingeschränkt wird oder diese Verpflichtung von der Einhaltung einer besonderen \
  Formvorschrift abhängig gemacht wird;"

def anhang_1_o : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. o"
  "der Verbraucher allen seinen Verpflichtungen nachkommen muß, obwohl der Gewerbetreibende seine \
  Verpflichtungen nicht erfüllt;"

def anhang_1_p : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. p"
  "die Möglichkeit vorgesehen wird, daß der Vertrag ohne Zustimmung des Verbrauchers vom \
  Gewerbetreibenden abgetreten wird, wenn dies möglicherweise eine Verringerung der Sicherheiten \
  für den Verbraucher bewirkt;"

def anhang_1_q : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 1 Buchst. q"
  "dem Verbraucher die Möglichkeit, Rechtsbehelfe bei Gericht einzulegen oder sonstige \
  Beschwerdemittel zu ergreifen, genommen oder erschwert wird, und zwar insbesondere dadurch, daß \
  er ausschließlich auf ein nicht unter die rechtlichen Bestimmungen fallenden \
  Schiedsgerichtsverfahren verwiesen wird, die ihm zur Verfügung stehenden Beweismittel \
  ungebührlich eingeschränkt werden oder ihm die Beweislast auferlegt wird, die nach dem geltenden \
  Recht einer anderen Vertragspartei obläge."

def anhang_2_a : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 2 Buchst. a"
  "Buchstabe g) steht Klauseln nicht entgegen, durch die sich der Erbringer von \
  Finanzdienstleistungen das Recht vorbehält, einen unbefristeten Vertrag einseitig und — bei \
  Vorliegen eines triftigen Grundes — fristlos zu kündigen, sofern der Gewerbetreibende die \
  Pflicht hat, die andere Vertragspartei oder die anderen Vertragsparteien alsbald davon zu \
  unterrichten."

def anhang_2_b_uabs1 : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 2 Buchst. b UAbs. 1"
  "Buchstabe j) steht Klauseln nicht entgegen, durch die sich der Erbringer von \
  Finanzdienstleistungen das Recht vorbehält, den von dem Verbraucher oder an den Verbraucher zu \
  zahlenden Zinssatz oder die Höhe anderer Kosten für Finanzdienstleistungen in begründeten Fällen \
  ohne Vorankündigung zu ändern, sofern der Gewerbetreibende die Pflicht hat, die andere \
  Vertragspartei oder die anderen Vertragsparteien unverzüglich davon zu unterrichten, und es \
  dieser oder diesen freisteht, den Vertrag alsbald zu kündigen."

def anhang_2_b_uabs2 : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 2 Buchst. b UAbs. 2"
  "Buchstabe j) steht ferner Klauseln nicht entgegen, durch die sich der Gewerbetreibende das Recht \
  vorbehält, einseitig die Bedingungen eines unbefristeten Vertrages zu ändern, sofern es ihm \
  obliegt, den Verbraucher hiervon rechtzeitig in Kenntnis zu setzen, und es diesem freisteht, den \
  Vertrag zu kündigen."

def anhang_2_c : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 2 Buchst. c"
  "Die Buchstaben g), j) und l) finden keine Anwendung auf — Geschäfte mit Wertpapieren, \
  Finanzpapieren und anderen Erzeugnissen oder Dienstleistungen, bei denen der Preis von den \
  Veränderungen einer Notierung oder eines Börsenindex oder von Kursschwankungen auf dem \
  Kapitalmarkt abhängt, auf die der Gewerbetreibende keinen Einfluß hat; — Verträge zum Kauf oder \
  Verkauf von Fremdwährungen, Reiseschecks oder internationalen Postanweisungen in Fremdwährung."

/-- Hinweis: Die konsolidierte deutsche Fassung `01993L0013-20220528` enthält hier den
    redaktionellen Druckfehler „Buchstabe 1)“ statt „Buchstabe l)“ (während die Erstfassung
    `31993L0013` sowie die Überschrift von Anhang Nr. 2 korrekt „Buchstabe l)“ nennen). -/
def anhang_2_d : Zitat := zitat "01993L0013-20220528" "Anhang Nr. 2 Buchst. d"
  "Buchstabe 1) steht Preisindexierungsklauseln nicht entgegen, wenn diese rechtmäßig sind und der \
  Modus der Preisänderung darin ausdrücklich beschrieben wird."

def erwg16_treuUndGlauben : Zitat := zitat "31993L0013" "ErwG 16"
  "Dem Gebot von Treu und Glauben kann durch den Gewerbetreibenden Genüge getan werden, indem er \
  sich gegenüber der anderen Partei, deren berechtigten Interessen er Rechnung tragen muß, loyal \
  und billig verhält."

def erwg17_anhangBeispielhaft : Zitat := zitat "31993L0013" "ErwG 17"
  "Die Liste der Klauseln im Anhang kann für die Zwecke dieser Richtlinie nur Beispiele geben; \
  infolge dieses Minimalcharakters kann sie von den Mitgliedstaaten im Rahmen ihrer \
  einzelstaatlichen Rechtsvorschriften, insbesondere hinsichtlich des Geltungsbereichs dieser \
  Klauseln, ergänzt oder restriktiver formuliert werden."

def erwg20_transparenz : Zitat := zitat "31993L0013" "ErwG 20"
  "Die Verträge müssen in klarer und verständlicher Sprache abgefasst sein. Der Verbraucher muß \
  tatsächlich die Möglichkeit haben, von allen Vertragsklauseln Kenntnis zu nehmen. Im Zweifelsfall \
  ist die für den Verbraucher günstigste Auslegung anzuwenden."

/-! ## 1. Generalklausel der Missbräuchlichkeit (Art. 3 Abs. 1 i. V. m. Art. 4 Abs. 2) -/

/-- Materielle Wertungselemente der Generalklausel in Art. 3 Abs. 1. Alle drei Elemente sind
    wertungsbedürftig und werden daher ehrlich als `Option Bool` ohne Vorbelegung geführt. -/
structure MissbraeuchlichkeitsPruefung where
  /-- Verstößt die Klausel gegen das Gebot von Treu und Glauben (Art. 3 Abs. 1, ErwG 16)? -/
  entgegenTreuUndGlauben : Option Bool
  /-- Verursacht sie ein erhebliches und ungerechtfertigtes Missverhältnis der vertraglichen Rechte
      und Pflichten der Vertragspartner? -/
  erheblichesUngerechtfertigtesMissverhaeltnis : Option Bool
  /-- Wirkt sich dieses Missverhältnis zum Nachteil des Verbrauchers aus? -/
  zumNachteilDesVerbrauchers : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 i. V. m. Art. 4 Abs. 2: Generalklauselprüfung der Missbräuchlichkeit einer
    Vertragsklausel (ohne nationale schwarze Liste).
    * `.nein`, wenn die Klausel einzeln ausgehandelt wurde (und keine nationale Ausdehnung greift),
      wenn sie nach Art. 4 Abs. 2 von der Inhaltskontrolle ausgeschlossen ist oder wenn mindestens
      eines der drei kumulativen Tatbestandsmerkmale des Art. 3 Abs. 1 verneint wird.
    * `.ja`, wenn sämtliche Voraussetzungen positiv feststehen.
    * `.offen`, wenn mindestens eine entscheidungserhebliche Wertung ungeklärt ist. -/
def istMissbraeuchlichGeneralklausel (aushandlungEroeffnet : Ergebnis)
    (kontrollfaehig : Ergebnis) (p : MissbraeuchlichkeitsPruefung) : Ergebnis :=
  if aushandlungEroeffnet == .nein || kontrollfaehig == .nein then
    .nein
  else if p.entgegenTreuUndGlauben == some false ||
          p.erheblichesUngerechtfertigtesMissverhaeltnis == some false ||
          p.zumNachteilDesVerbrauchers == some false then
    .nein
  else if aushandlungEroeffnet == .ja && kontrollfaehig == .ja &&
          p.entgegenTreuUndGlauben == some true &&
          p.erheblichesUngerechtfertigtesMissverhaeltnis == some true &&
          p.zumNachteilDesVerbrauchers == some true then
    .ja
  else
    .offen

/-! ## 2. Transparenzgebot und Unklarheitenregel (Art. 5 Satz 1 bis 3) -/

/-- Niederlegungsform einer Vertragsklausel (relevant für den Wortlaut des Art. 5 Satz 1 im
    Verhältnis zu ErwG 11, ErwG 20 und Art. 4 Abs. 2). -/
inductive Klauselform where
  /-- Klausel ist schriftlich niedergelegt (alle oder einige Klauseln des Vertrags). -/
  | schriftlich
  /-- Klausel ist ausschließlich mündlich vereinbart. -/
  | muendlich
deriving DecidableEq, Repr

/-- Verfahrenskontext für die Unklarheitenregel des Art. 5 Satz 2 und 3. -/
inductive VerfahrensartArt5 where
  /-- Individuelles Rechtsverhältnis / Individualprozess (Art. 5 Satz 2 anwendbar). -/
  | individualverfahren
  /-- Abstraktes Unterlassungs- oder Verbandsklageverfahren nach Art. 7 Abs. 2 (Art. 5 Satz 3
      schließt Satz 2 ausdrücklich aus!). -/
  | verbandsklageArt7Abs2
deriving DecidableEq, Repr

/-- Art. 5 Satz 1 Wortlaut: Gilt das ausdrückliche Transparenzgebot des Art. 5 Satz 1 („Sind alle
    ... oder einige dieser Klauseln schriftlich niedergelegt, so müssen sie stets klar und
    verständlich abgefaßt sein“)?
    Nach dem Wortlaut erfasst Art. 5 Satz 1 ausschließlich schriftlich niedergelegte Klauseln,
    während Art. 4 Abs. 2 (Transparenzbedingung für Hauptgegenstand und Preis) und ErwG 11/20
    keine Schriftlichkeitsbeschränkung enthalten. -/
def transparenzgebotArt5Satz1Gilt : Klauselform → Bool
  | .schriftlich => true
  | .muendlich => false

/-- Prüft, ob das Transparenzgebot des Art. 5 Satz 1 verletzt ist.
    * Bei rein mündlichen Klauseln greift Art. 5 Satz 1 dem Wortlaut nach nicht (`.nein`).
    * Bei schriftlichen Klauseln liegt bei fehlender Klarheit/Verständlichkeit (`some false`) ein
      Verstoß vor (`.ja`), bei Klarheit (`some true`) kein Verstoß (`.nein`), sonst `.offen`.
    * Maßstab der „Klarheit und Verständlichkeit“ ist nach EuGH Rs. C-26/13 (*Kásler*) die
      **materielle Transparenz** (nicht bloß formale/grammatikalische Verständlichkeit, sondern
      wirtschaftliche Erfassbarkeit der Folgen durch einen normal informierten, angemessen
      aufmerksamen und verständigen Durchschnittsverbraucher). -/
def verstossGegenArt5Satz1 (form : Klauselform) (klarUndVerstaendlich : Option Bool) : Ergebnis :=
  match form with
  | .muendlich => .nein
  | .schriftlich =>
    match klarUndVerstaendlich with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Lesart zur Auslegung mehrdeutiger Klauseln im Verbandsklageverfahren nach Art. 7 Abs. 2, in dem
    Art. 5 Satz 3 die Unklarheitenregel des Satzes 2 ausschließt. -/
inductive LesartVerbandsklageAuslegung where
  /-- Bloßer Wortlaut des Art. 5 Satz 3: schließt die verbrauchergünstigste Auslegung aus, nennt
      aber selbst keine positive Gegenregel. -/
  | wortlautAusschlussSatz2
  /-- Gefestigte EuGH-Rechtsprechung (Rs. C-70/03 *Kommission/Spanien*, Rn. 16–17): Art. 5 Satz 3
      ist verbindlich (Rn. 17); im abstrakten Unterlassungsverfahren nach Art. 7 Abs. 2 ermöglicht
      eine **objektive Auslegung**, unverständliche oder mehrdeutige Klauseln häufiger zu
      untersagen (Rn. 16). (Die Formel „kundenfeindlichste Auslegung“ entstammt demgegenüber der
      deutschen BGH-Rechtsprechung, nicht dem EuGH.) -/
  | eughObjektiveAuslegung
deriving DecidableEq, Repr

/-- Ergebnis der Auslegungsregel nach Art. 5 Satz 2 und 3. -/
inductive AuslegungsregelErgebnis where
  /-- Kein Auslegungszweifel: Art. 5 Satz 2 greift nicht ein. -/
  | keineZweifel
  /-- Art. 5 Satz 2: Im Zweifel gilt die für den Verbraucher günstigste Auslegung
      (*in dubio contra proferentem*). -/
  | guenstigsteAuslegungFuerVerbraucher
  /-- Art. 5 Satz 3 (reiner Wortlaut): Unklarheitenregel des Satzes 2 gilt im Verfahren nach
      Art. 7 Abs. 2 nicht. -/
  | satz2AusgeschlossenArt5Satz3
  /-- Art. 5 Satz 3 i. V. m. EuGH Rs. C-70/03 (*Kommission/Spanien*, Rn. 16–17): Im
      Verbandsklageverfahren gilt eine **objektive Auslegung**, die eine häufigere Untersagung
      unverständlicher oder mehrdeutiger Klauseln ermöglicht. -/
  | objektiveAuslegungArt7Abs2
deriving DecidableEq, Repr

/-- Art. 5 Satz 2 und 3: Bestimmung der geltenden Auslegungsregel bei mehrdeutigen Klauseln in
    Abhängigkeit vom Verfahrenskontext (Individualverfahren vs. Verbandsklage nach Art. 7 Abs. 2). -/
def auslegungsregelArt5 (l : LesartVerbandsklageAuslegung) (verfahren : VerfahrensartArt5)
    (zweifelUeberBedeutung : Bool) : AuslegungsregelErgebnis :=
  if !zweifelUeberBedeutung then
    .keineZweifel
  else
    match verfahren with
    | .individualverfahren => .guenstigsteAuslegungFuerVerbraucher
    | .verbandsklageArt7Abs2 =>
      match l with
      | .wortlautAusschlussSatz2 => .satz2AusgeschlossenArt5Satz3
      | .eughObjektiveAuslegung => .objektiveAuslegungArt7Abs2

/-! ## 3. Indikative Klauselliste (Anhang Nr. 1 Buchst. a bis q) und Ausnahmen (Anhang Nr. 2 Buchst. a bis d) -/

/-- Sämtliche 17 Klauseltypen der indikativen und nicht erschöpfenden Liste im Anhang Nr. 1
    Buchst. a bis q (gemäß Art. 3 Abs. 3). -/
inductive AnhangKlauseltyp where
  /-- Nr. 1 Buchst. a: Ausschluss/Einschränkung der gesetzlichen Haftung bei Tod oder
      Körperschaden des Verbrauchers. -/
  | a_haftungTodOderKoerperschaden
  /-- Nr. 1 Buchst. b: Ausschluss/ungebührliche Einschränkung von Ansprüchen (inkl. Aufrechnung)
      bei Nicht- oder Schlechterfüllung durch den Gewerbetreibenden. -/
  | b_einschraenkungAnspruecheNichterfuellung
  /-- Nr. 1 Buchst. c: Verbindliche Verpflichtung des Verbrauchers bei reiner Potestativbedingung
      des Gewerbetreibenden. -/
  | c_potestativbedingungGewerbetreibender
  /-- Nr. 1 Buchst. d: Einbehaltung gezahlter Beträge bei Verzicht des Verbrauchers ohne
      entsprechenden Entschädigungsanspruch im umgekehrten Fall. -/
  | d_einbehaltungOhneGegenentschaedigung
  /-- Nr. 1 Buchst. e: Unverhältnismäßig hoher Entschädigungsbetrag bei Pflichtverletzung des
      Verbrauchers. -/
  | e_unverhaeltnismaessigeVertragsstrafe
  /-- Nr. 1 Buchst. f: Freies Kündigungsrecht des Gewerbetreibenden ohne gleiches Recht des
      Verbrauchers und Einbehaltung von Beträgen für noch nicht erbrachte Leistungen. -/
  | f_einseitigeFreieKuendigungUndEinbehaltung
  /-- Nr. 1 Buchst. g: Kündigung eines unbefristeten Vertrags ohne angemessene Frist außer bei
      schwerwiegenden Gründen (Ausnahmen: Anhang Nr. 2 Buchst. a und c). -/
  | g_kuendigungUnbefristetOhneFrist
  /-- Nr. 1 Buchst. h: Automatische Verlängerung eines befristeten Vertrags mit ungebührlich weit
      entferntem Kündigungstermin. -/
  | h_automatischeVerlaengerungUngebuehrlicheFrist
  /-- Nr. 1 Buchst. i: Unwiderlegbare Zustimmungsfiktion zu Klauseln ohne tatsächliche
      Kenntnisnahmemöglichkeit vor Vertragsschluss. -/
  | i_unwiderlegbareZustimmungOhneKenntnisnahme
  /-- Nr. 1 Buchst. j: Einseitige Änderung von Vertragsklauseln ohne triftigen und im Vertrag
      aufgeführten Grund (Ausnahmen: Anhang Nr. 2 Buchst. b und c). -/
  | j_einseitigeKlauselaenderung
  /-- Nr. 1 Buchst. k: Einseitige Änderung von Produkt- oder Dienstleistungsmerkmalen ohne
      triftigen Grund. -/
  | k_einseitigeLeistungsmerkmalAenderung
  /-- Nr. 1 Buchst. l: Preisfestsetzung oder -erhöhung bei Lieferung ohne entsprechendes
      Rücktrittsrecht des Verbrauchers bei zu hohem Endpreis (Ausnahmen: Anhang Nr. 2 Buchst. c
      und d). -/
  | l_einseitigePreisfestsetzungOderErhoehung
  /-- Nr. 1 Buchst. m: Alleiniges Bestimmungsrecht über Vertragsgemäßheit oder ausschließliches
      Auslegungsrecht des Gewerbetreibenden. -/
  | m_alleinigesBestimmungsOderAuslegungsrecht
  /-- Nr. 1 Buchst. n: Einschränkung der Bindung an Vertretererklärungen oder Bindung an besondere
      Formvorschrift. -/
  | n_einschraenkungVertreterbindung
  /-- Nr. 1 Buchst. o: Vollständige Vorleistungspflicht des Verbrauchers trotz Nichterfüllung des
      Gewerbetreibenden. -/
  | o_erfuellungspflichtTrotzNichterfuellung
  /-- Nr. 1 Buchst. p: Vertragsabtretung ohne Zustimmung des Verbrauchers bei möglicher
      Verringerung seiner Sicherheiten. -/
  | p_vertragsabtretungMitSicherheitsverlust
  /-- Nr. 1 Buchst. q: Ausschluss/Erschwerung gerichtlicher Rechtsbehelfe, Verweisung auf
      nicht-gesetzliche Schiedsgerichte, Beweismittelbeschränkung oder Beweislastumkehr. -/
  | q_rechtsbehelfeSchiedsgerichtBeweislast
deriving DecidableEq, Repr

/-- Alle 17 Klauseltypen des Anhangs Nr. 1 in alphabetischer Reihenfolge a bis q. -/
def alleAnhangKlauseltypen : List AnhangKlauseltyp :=
  [ .a_haftungTodOderKoerperschaden
  , .b_einschraenkungAnspruecheNichterfuellung
  , .c_potestativbedingungGewerbetreibender
  , .d_einbehaltungOhneGegenentschaedigung
  , .e_unverhaeltnismaessigeVertragsstrafe
  , .f_einseitigeFreieKuendigungUndEinbehaltung
  , .g_kuendigungUnbefristetOhneFrist
  , .h_automatischeVerlaengerungUngebuehrlicheFrist
  , .i_unwiderlegbareZustimmungOhneKenntnisnahme
  , .j_einseitigeKlauselaenderung
  , .k_einseitigeLeistungsmerkmalAenderung
  , .l_einseitigePreisfestsetzungOderErhoehung
  , .m_alleinigesBestimmungsOderAuslegungsrecht
  , .n_einschraenkungVertreterbindung
  , .o_erfuellungspflichtTrotzNichterfuellung
  , .p_vertragsabtretungMitSicherheitsverlust
  , .q_rechtsbehelfeSchiedsgerichtBeweislast ]

/-- Sachverhalt zur Prüfung der Bereichsausnahmen in Anhang Nr. 2 Buchst. a bis d (Tragweite der
    Buchstaben g, j und l). Alle wertenden Merkmale werden ehrlich als `Option Bool` geführt. -/
structure Anhang2AusnahmeSachverhalt where
  /-- Handelt es sich um eine Finanzdienstleistung (Anhang Nr. 2 Buchst. a und b UAbs. 1)? -/
  istFinanzdienstleistung : Bool
  /-- Handelt es sich um einen unbefristeten Vertrag (Anhang Nr. 2 Buchst. a und b UAbs. 2)? -/
  istUnbefristeterVertrag : Bool
  /-- Betrifft die Änderung nach Buchst. j den Zinssatz oder die Höhe anderer Kosten für
      Finanzdienstleistungen (Anhang Nr. 2 Buchst. b UAbs. 1)? -/
  betrifftZinsOderFinanzkosten : Bool
  /-- Liegt ein triftiger Grund (Buchst. a) bzw. begründeter Fall (Buchst. b UAbs. 1) vor? -/
  triftigerOderBegruendeterGrund : Option Bool
  /-- Hat der Gewerbetreibende die Pflicht, die andere Vertragspartei alsbald (Buchst. a) bzw.
      unverzüglich (Buchst. b UAbs. 1) zu unterrichten? -/
  unterrichtungspflichtAlsbaldOderUnverzueglich : Option Bool
  /-- Obliegt es dem Gewerbetreibenden, den Verbraucher rechtzeitig von der Vertragsänderung in
      Kenntnis zu setzen (Buchst. b UAbs. 2)? -/
  rechtzeitigeInkenntnissetzung : Option Bool
  /-- Steht es dem Verbraucher frei, den Vertrag (alsbald) zu kündigen (Buchst. b UAbs. 1 und 2)? -/
  kuendigungsrechtVerbraucher : Option Bool
  /-- Handelt es sich um Wertpapier-, Finanzpapier- oder sonstige Geschäfte mit preislicher
      Abhängigkeit von Börsenindex/Notierung/Kapitalmarktschwankungen ohne Einfluss des
      Gewerbetreibenden (Anhang Nr. 2 Buchst. c Gedankenstrich 1)? -/
  istKapitalmarktOderBoersenkursgeschaeft : Bool
  /-- Handelt es sich um Kauf/Verkauf von Fremdwährungen, Reiseschecks oder internationalen
      Postanweisungen in Fremdwährung (Anhang Nr. 2 Buchst. c Gedankenstrich 2)? -/
  istFremdwaehrungsgeschaeft : Bool
  /-- Handelt es sich um eine Preisindexierungsklausel (Anhang Nr. 2 Buchst. d)? -/
  istPreisindexierungsklausel : Bool
  /-- Ist die Preisindexierungsklausel rechtmäßig (Anhang Nr. 2 Buchst. d)? -/
  preisindexierungRechtmaessig : Option Bool
  /-- Ist der Modus der Preisänderung in der Klausel ausdrücklich beschrieben (Anhang Nr. 2
      Buchst. d)? -/
  preisaenderungsmodusAusdruecklichBeschrieben : Option Bool
deriving DecidableEq, Repr

/-- Konjunktion zweier `Ergebnis`-Werte (`.nein` dominiert, dann `.offen`, nur `.ja && .ja = .ja`). -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Disjunktion zweier `Ergebnis`-Werte (`.ja` dominiert, dann `.offen`, nur `.nein || .nein = .nein`). -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Prüft die Kapitalmarkt-, Börsenkurs- oder Fremdwährungsausnahme nach Anhang Nr. 2 Buchst. c. -/
def istAusnahmeAnhang2c (s : Anhang2AusnahmeSachverhalt) : Bool :=
  s.istKapitalmarktOderBoersenkursgeschaeft || s.istFremdwaehrungsgeschaeft

/-- Anhang Nr. 2 Buchst. a bis d: Greift eine der Ausnahmen zur Tragweite von Nr. 1 Buchst. g, j
    oder l ein?
    Für alle übrigen 14 Klauseltypen des Anhangs Nr. 1 (a–f, h–i, k, m–q) greift Anhang Nr. 2
    niemals (`.nein`). -/
def ausnahmeAnhangNr2Greift (typ : AnhangKlauseltyp) (s : Anhang2AusnahmeSachverhalt) : Ergebnis :=
  match typ with
  | .g_kuendigungUnbefristetOhneFrist =>
    if istAusnahmeAnhang2c s then
      .ja
    else if !s.istFinanzdienstleistung || !s.istUnbefristeterVertrag then
      .nein
    else
      -- Anhang Nr. 2 Buchst. a: triftiger Grund UND alsbaldige Unterrichtungspflicht
      ergebnisUnd
        (optionBoolZuErgebnis s.triftigerOderBegruendeterGrund)
        (optionBoolZuErgebnis s.unterrichtungspflichtAlsbaldOderUnverzueglich)
  | .j_einseitigeKlauselaenderung =>
    if istAusnahmeAnhang2c s then
      .ja
    else
      -- Alternative 1: Anhang Nr. 2 Buchst. b UAbs. 1 (Finanzdienstleistungen: Zins/Kosten)
      let altFinanz : Ergebnis :=
        if !s.istFinanzdienstleistung || !s.betrifftZinsOderFinanzkosten then
          .nein
        else
          ergebnisUnd
            (optionBoolZuErgebnis s.triftigerOderBegruendeterGrund)
            (ergebnisUnd
              (optionBoolZuErgebnis s.unterrichtungspflichtAlsbaldOderUnverzueglich)
              (optionBoolZuErgebnis s.kuendigungsrechtVerbraucher))
      -- Alternative 2: Anhang Nr. 2 Buchst. b UAbs. 2 (allgemeiner unbefristeter Vertrag)
      let altUnbefristet : Ergebnis :=
        if !s.istUnbefristeterVertrag then
          .nein
        else
          ergebnisUnd
            (optionBoolZuErgebnis s.rechtzeitigeInkenntnissetzung)
            (optionBoolZuErgebnis s.kuendigungsrechtVerbraucher)
      ergebnisOder altFinanz altUnbefristet
  | .l_einseitigePreisfestsetzungOderErhoehung =>
    if istAusnahmeAnhang2c s then
      .ja
    else if !s.istPreisindexierungsklausel then
      .nein
    else
      -- Anhang Nr. 2 Buchst. d: rechtmäßige Preisindexierung UND ausdrücklicher Preisänderungsmodus
      ergebnisUnd
        (optionBoolZuErgebnis s.preisindexierungRechtmaessig)
        (optionBoolZuErgebnis s.preisaenderungsmodusAusdruecklichBeschrieben)
  | _ => .nein

/-- Einordnung einer Klausel anhand der indikativen Anhang-Liste (Art. 3 Abs. 3, Anhang Nr. 1–2). -/
inductive AnhangIndizwirkung where
  /-- Klausel fällt unter einen Listenpunkt in Anhang Nr. 1 ohne greifende Ausnahme nach Nr. 2:
      starker Hinweis (*Indiz*) für mögliche Missbräuchlichkeit, jedoch nicht per se zwingend. -/
  | indizFuerMissbraeuchlichkeit (typ : AnhangKlauseltyp)
  /-- Klausel fällt unter g, j oder l, wird jedoch durch Anhang Nr. 2 Buchst. a–d ausgenommen
      (kein Anhang-Indiz; Generalklauselprüfung nach Art. 3 Abs. 1 bleibt unberührt!). -/
  | ausnahmeAnhangNr2 (typ : AnhangKlauseltyp)
  /-- Ob die Ausnahme nach Anhang Nr. 2 greift, hängt von ungeklärten Wertungen ab. -/
  | ausnahmeAnhangNr2Unklar (typ : AnhangKlauseltyp)
  /-- Klausel ist im Anhang nicht aufgeführt; wegen des nicht erschöpfenden Charakters (Art. 3
      Abs. 3) bleibt eine Missbräuchlichkeit nach der Generalklausel (Art. 3 Abs. 1) voll möglich. -/
  | nichtGelistetTrotzdemPruefbar
deriving DecidableEq, Repr

/-- Ermittelt die indikative Anhang-Einordnung nach Art. 3 Abs. 3 und Anhang Nr. 1–2. -/
def pruefeAnhangIndiz (typOpt : Option AnhangKlauseltyp) (s : Anhang2AusnahmeSachverhalt) :
    AnhangIndizwirkung :=
  match typOpt with
  | none => .nichtGelistetTrotzdemPruefbar
  | some typ =>
    match ausnahmeAnhangNr2Greift typ s with
    | .ja => .ausnahmeAnhangNr2 typ
    | .nein => .indizFuerMissbraeuchlichkeit typ
    | .offen => .ausnahmeAnhangNr2Unklar typ

/-- Mitgliedstaatliche Klauselliste gemäß Art. 8 und Art. 8a Abs. 1 Gedankenstrich 2:
    Während der Anhang der RL 93/13/EWG selbst nur indikativ ist (Art. 3 Abs. 3), dürfen
    Mitgliedstaaten nationale schwarze Listen („Klauseln, die als missbräuchlich gelten“) erlassen. -/
inductive NationaleKlauselliste where
  /-- Nur der unionsrechtliche Mindeststandard (Anhang bloß indikativ, Art. 3 Abs. 3). -/
  | nurRichtlinienAnhangIndikativ
  /-- Mitgliedstaatliches Klauselverbot ohne Wertungsmöglichkeit (schwarze Liste nach Art. 8 /
      Art. 8a Abs. 1 Gedankenstrich 2) erfasst die konkrete Klausel. -/
  | nationaleSchwarzeListeErfasst
deriving DecidableEq, Repr

/-- Gesamtprüfung der Missbräuchlichkeit unter Einbeziehung von Art. 3 Abs. 1, Art. 3 Abs. 3
    (indikativer Anhang) sowie einer etwaigen nationalen schwarzen Liste (Art. 8 / Art. 8a):
    * Auf Ebene des Richtlinien-Mindeststandards (`nurRichtlinienAnhangIndikativ`) entscheidet
      allein die Generalklausel des Art. 3 Abs. 1 — die Nennung im Anhang ist **weder hinreichend
      noch notwendig**!
    * Greift eine nationale schwarze Liste (`nationaleSchwarzeListeErfasst`) bei eröffnetem
      Anwendungs- und Kontrollbereich (`aushandlungEroeffnet = .ja`, `kontrollfaehig = .ja`), ist
      die Klausel ohne Einzelfallwertung nach Art. 3 Abs. 1 missbräuchlich (`.ja`). -/
def istMissbraeuchlichGesamt (aushandlungEroeffnet : Ergebnis) (kontrollfaehig : Ergebnis)
    (_anhangIndiz : AnhangIndizwirkung) (natListe : NationaleKlauselliste)
    (p : MissbraeuchlichkeitsPruefung) : Ergebnis :=
  if aushandlungEroeffnet == .nein || kontrollfaehig == .nein then
    .nein
  else
    match natListe with
    | .nationaleSchwarzeListeErfasst =>
      if aushandlungEroeffnet == .ja && kontrollfaehig == .ja then .ja else .offen
    | .nurRichtlinienAnhangIndikativ =>
      istMissbraeuchlichGeneralklausel aushandlungEroeffnet kontrollfaehig p

/-! ## Beidseitige Grenzen, Lesartenvergleiche und universelle Sätze -/

/-- Alle 17 Klauseltypen des Anhangs Nr. 1 sind vollständig und ohne Duplikate abgebildet. -/
theorem anhang1_vollstaendig_17_klauseltypen :
    alleAnhangKlauseltypen.length = 17 ∧ alleAnhangKlauseltypen.Nodup := by
  decide

/-- Jeder `AnhangKlauseltyp` ist Element von `alleAnhangKlauseltypen`. -/
theorem mem_alleAnhangKlauseltypen (t : AnhangKlauseltyp) : t ∈ alleAnhangKlauseltypen := by
  cases t <;> decide

/-- Art. 3 Abs. 1: Nicht-Redundanz der drei materiellen Tatbestandsmerkmale der Generalklausel
    (Treu und Glauben, erhebliches Missverhältnis, zum Nachteil des Verbrauchers). -/
theorem art3_1_generalklausel_kumulativ_nicht_redundant :
    istMissbraeuchlichGeneralklausel .ja .ja ⟨some true, some true, some true⟩ = .ja ∧
    istMissbraeuchlichGeneralklausel .ja .ja ⟨some false, some true, some true⟩ = .nein ∧
    istMissbraeuchlichGeneralklausel .ja .ja ⟨some true, some false, some true⟩ = .nein ∧
    istMissbraeuchlichGeneralklausel .ja .ja ⟨some true, some true, some false⟩ = .nein ∧
    istMissbraeuchlichGeneralklausel .ja .ja ⟨none, some true, some true⟩ = .offen ∧
    istMissbraeuchlichGeneralklausel .nein .ja ⟨some true, some true, some true⟩ = .nein ∧
    istMissbraeuchlichGeneralklausel .ja .nein ⟨some true, some true, some true⟩ = .nein := by
  decide

/-- Art. 3 Abs. 3 (Indikativität und Nicht-Erschöpfung des Anhangs):
    1. Eine im Anhang genannte Klausel ist allein wegen der Listenplatzierung auf
       Richtlinienebene noch nicht zwingend missbräuchlich (bei ungeklärtem Art. 3 Abs. 1 bleibt
       das Ergebnis `.offen`, bei verneintem Art. 3 Abs. 1 `.nein`).
    2. Eine im Anhang **nicht** genannte Klausel kann gleichwohl nach Art. 3 Abs. 1 missbräuchlich
       sein (`.ja`).
    3. Erst eine mitgliedstaatliche schwarze Liste (Art. 8 / Art. 8a) begründet eine
       wertungsunabhängige Missbräuchlichkeit (`.ja`). -/
theorem art3_3_anhang_indikativ_nicht_zwingend_und_nicht_abschliessend :
    let indiz : AnhangIndizwirkung := .indizFuerMissbraeuchlichkeit .e_unverhaeltnismaessigeVertragsstrafe
    let offenPruef : MissbraeuchlichkeitsPruefung := ⟨none, none, none⟩
    let verneintPruef : MissbraeuchlichkeitsPruefung := ⟨some false, some false, some false⟩
    let bejahtPruef : MissbraeuchlichkeitsPruefung := ⟨some true, some true, some true⟩
    istMissbraeuchlichGesamt .ja .ja indiz .nurRichtlinienAnhangIndikativ offenPruef = .offen ∧
    istMissbraeuchlichGesamt .ja .ja indiz .nurRichtlinienAnhangIndikativ verneintPruef = .nein ∧
    istMissbraeuchlichGesamt .ja .ja .nichtGelistetTrotzdemPruefbar
      .nurRichtlinienAnhangIndikativ bejahtPruef = .ja ∧
    istMissbraeuchlichGesamt .ja .ja indiz .nationaleSchwarzeListeErfasst offenPruef = .ja := by
  decide

/-- Art. 5 Satz 2 vs. Satz 3: Verfahrensabhängige Umkehr der Auslegungsregel für **dieselbe**
    mehrdeutige Klausel — im Individualverfahren gilt die verbrauchergünstigste Auslegung
    (Satz 2), im Verbandsklageverfahren nach Art. 7 Abs. 2 gilt Satz 2 ausdrücklich **nicht**
    (Satz 3) bzw. nach EuGH Rs. C-70/03 (*Kommission/Spanien*, Rn. 16–17) eine **objektive
    Auslegung**, die es ermöglicht, unverständliche oder mehrdeutige Klauseln häufiger zu
    untersagen. -/
theorem art5_satz2_vs_satz3_verfahrenswechsel :
    auslegungsregelArt5 .eughObjektiveAuslegung .individualverfahren true =
      .guenstigsteAuslegungFuerVerbraucher ∧
    auslegungsregelArt5 .eughObjektiveAuslegung .verbandsklageArt7Abs2 true =
      .objektiveAuslegungArt7Abs2 ∧
    auslegungsregelArt5 .wortlautAusschlussSatz2 .verbandsklageArt7Abs2 true =
      .satz2AusgeschlossenArt5Satz3 ∧
    auslegungsregelArt5 .eughObjektiveAuslegung .individualverfahren false =
      .keineZweifel ∧
    auslegungsregelArt5 .eughObjektiveAuslegung .verbandsklageArt7Abs2 false =
      .keineZweifel := by
  decide

/-- Art. 5 Satz 1 vs. Art. 4 Abs. 2: Asymmetrie der Schriftlichkeitsbindung — nach dem Wortlaut
    des Art. 5 Satz 1 gilt das Transparenzgebot nur für schriftlich niedergelegte Klauseln, während
    Intransparenz einer rein mündlichen Hauptleistungsklausel gleichwohl die Inhaltskontrolle nach
    Art. 4 Abs. 2 eröffnet. -/
theorem art5_satz1_schriftlichkeit_vs_art4_abs2 :
    transparenzgebotArt5Satz1Gilt .schriftlich = true ∧
    transparenzgebotArt5Satz1Gilt .muendlich = false ∧
    verstossGegenArt5Satz1 .schriftlich (some false) = .ja ∧
    verstossGegenArt5Satz1 .muendlich (some false) = .nein ∧
    kontrollfaehigNachArt4Abs2 .hauptgegenstand (some false) ohneNationaleErweiterungArt4 = .ja := by
  decide

/-- Anhang Nr. 2 gilt ausschließlich für die Buchstaben g, j und l; für alle anderen 14 Klauseltypen
    liefert `ausnahmeAnhangNr2Greift` stets `.nein`. -/
theorem anhang2_nur_fuer_g_j_l (t : AnhangKlauseltyp) (s : Anhang2AusnahmeSachverhalt)
    (hg : t ≠ .g_kuendigungUnbefristetOhneFrist)
    (hj : t ≠ .j_einseitigeKlauselaenderung)
    (hl : t ≠ .l_einseitigePreisfestsetzungOderErhoehung) :
    ausnahmeAnhangNr2Greift t s = .nein := by
  cases t <;> first | rfl | exact absurd rfl hg | exact absurd rfl hj | exact absurd rfl hl

/-- Anhang Nr. 2 Buchst. a (Finanzdienstleistung, unbefristet, triftiger Grund, alsbaldige
    Unterrichtungspflicht): alle vier Bedingungen sind nicht redundant. -/
theorem anhang2_a_finanzdienstleistung_nicht_redundant :
    let ok : Anhang2AusnahmeSachverhalt :=
      ⟨true, true, false, some true, some true, none, none, false, false, false, none, none⟩
    ausnahmeAnhangNr2Greift .g_kuendigungUnbefristetOhneFrist ok = .ja ∧
    ausnahmeAnhangNr2Greift .g_kuendigungUnbefristetOhneFrist
      { ok with istFinanzdienstleistung := false } = .nein ∧
    ausnahmeAnhangNr2Greift .g_kuendigungUnbefristetOhneFrist
      { ok with istUnbefristeterVertrag := false } = .nein ∧
    ausnahmeAnhangNr2Greift .g_kuendigungUnbefristetOhneFrist
      { ok with triftigerOderBegruendeterGrund := some false } = .nein ∧
    ausnahmeAnhangNr2Greift .g_kuendigungUnbefristetOhneFrist
      { ok with unterrichtungspflichtAlsbaldOderUnverzueglich := some false } = .nein ∧
    ausnahmeAnhangNr2Greift .g_kuendigungUnbefristetOhneFrist
      { ok with triftigerOderBegruendeterGrund := none } = .offen := by
  decide

/-- Anhang Nr. 2 Buchst. b (beide Alternativen für Nr. 1 Buchst. j: Finanzdienstleistungen
    Zins/Kosten in UAbs. 1 sowie allgemeiner unbefristeter Vertrag in UAbs. 2) — fehlendes
    Kündigungsrecht des Verbrauchers lässt beide Alternativen scheitern. -/
theorem anhang2_b_zwei_alternativen_und_kuendigungsrecht :
    let finanzOk : Anhang2AusnahmeSachverhalt :=
      ⟨true, false, true, some true, some true, none, some true, false, false, false, none, none⟩
    let unbefristetOk : Anhang2AusnahmeSachverhalt :=
      ⟨false, true, false, none, none, some true, some true, false, false, false, none, none⟩
    ausnahmeAnhangNr2Greift .j_einseitigeKlauselaenderung finanzOk = .ja ∧
    ausnahmeAnhangNr2Greift .j_einseitigeKlauselaenderung
      { finanzOk with kuendigungsrechtVerbraucher := some false } = .nein ∧
    ausnahmeAnhangNr2Greift .j_einseitigeKlauselaenderung unbefristetOk = .ja ∧
    ausnahmeAnhangNr2Greift .j_einseitigeKlauselaenderung
      { unbefristetOk with rechtzeitigeInkenntnissetzung := some false } = .nein ∧
    ausnahmeAnhangNr2Greift .j_einseitigeKlauselaenderung
      { unbefristetOk with kuendigungsrechtVerbraucher := some false } = .nein := by
  decide

/-- Anhang Nr. 2 Buchst. c (Kapitalmarkt/Börsenkurs und Fremdwährung): nimmt g, j und l aus, nicht
    jedoch andere Listenpunkte wie a oder k. -/
theorem anhang2_c_boersenkurs_und_fremdwaehrung :
    let boerse : Anhang2AusnahmeSachverhalt :=
      ⟨false, false, false, none, none, none, none, true, false, false, none, none⟩
    let fremdwaehrung : Anhang2AusnahmeSachverhalt :=
      ⟨false, false, false, none, none, none, none, false, true, false, none, none⟩
    ausnahmeAnhangNr2Greift .g_kuendigungUnbefristetOhneFrist boerse = .ja ∧
    ausnahmeAnhangNr2Greift .j_einseitigeKlauselaenderung boerse = .ja ∧
    ausnahmeAnhangNr2Greift .l_einseitigePreisfestsetzungOderErhoehung boerse = .ja ∧
    ausnahmeAnhangNr2Greift .l_einseitigePreisfestsetzungOderErhoehung fremdwaehrung = .ja ∧
    ausnahmeAnhangNr2Greift .k_einseitigeLeistungsmerkmalAenderung boerse = .nein ∧
    ausnahmeAnhangNr2Greift .a_haftungTodOderKoerperschaden fremdwaehrung = .nein := by
  decide

/-- Anhang Nr. 2 Buchst. d (Preisindexierungsklauseln für Buchst. l): erfordert kumulativ
    Rechtmäßigkeit und ausdrückliche Beschreibung des Preisänderungsmodus. -/
theorem anhang2_d_preisindexierung_kumulativ :
    let indexOk : Anhang2AusnahmeSachverhalt :=
      ⟨false, false, false, none, none, none, none, false, false, true, some true, some true⟩
    ausnahmeAnhangNr2Greift .l_einseitigePreisfestsetzungOderErhoehung indexOk = .ja ∧
    ausnahmeAnhangNr2Greift .l_einseitigePreisfestsetzungOderErhoehung
      { indexOk with preisindexierungRechtmaessig := some false } = .nein ∧
    ausnahmeAnhangNr2Greift .l_einseitigePreisfestsetzungOderErhoehung
      { indexOk with preisaenderungsmodusAusdruecklichBeschrieben := some false } = .nein ∧
    ausnahmeAnhangNr2Greift .l_einseitigePreisfestsetzungOderErhoehung
      { indexOk with preisindexierungRechtmaessig := none } = .offen ∧
    ausnahmeAnhangNr2Greift .l_einseitigePreisfestsetzungOderErhoehung
      { indexOk with istPreisindexierungsklausel := false } = .nein := by
  decide

end EuLawLean.KlauselRL
