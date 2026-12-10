# Register juristisch-formaler Befunde & Loopholes (`eu-law-lean`)

Dieses Register dokumentiert verifizierte Regelungslücken, Normkollisionen, Sprachfassungsabweichungen, Schwellensprünge und rechtlich aufgefangene Verweise über **alle 12 aktuell auf `main` formalisierten EU-Rechtsakte** (inkl. NIS-2-Verknüpfung).

Grundlage sind das 3-Achsen-Klassifizierungssystem und die sechs verbindlichen Abnahmekriterien (`AK-1` bis `AK-6`) in [`docs/BEFUNDE_KRITERIEN.md`](docs/BEFUNDE_KRITERIEN.md). Alle Einträge werden automatisch über `python3 tools/check_befunde.py` gegen `sources/manifest.json`, `sources/extracts/` und die Lean-Beweise unter `EuLawLean/` geprüft.

> **Kurzlegende** ([vollständige Definitionen in `docs/BEFUNDE_KRITERIEN.md`](docs/BEFUNDE_KRITERIEN.md)):
> - **Typ (Ursache):** `L` Regelungs-/Schutzlücke (*Loophole*) · `K` Normkollision/Systembruch · `V` Veralteter/fehlerhafter Verweis · `S` Sprachfassungs-/Berichtigungsabweichung · `G` Schwellensprung/*Cliff* · `U` Unbestimmter Rechtsbegriff / Umsetzungsgefälle / EuGH-Abweichung
> - **Wirkung (Schweregrad):** `W4` Kritisches Loophole ohne Auffangregel · `W3` Erhebliche Lücke/Divergenz für reale Fallgruppe · `W2` Auslegungs-, Umgehungs- oder Übergangsrisiko · `W1` Redaktionell / rechtlich aufgefangen (**kein materielles Loophole**)
> - **Nachweis:** `B1` Im Lean-Kernel bewiesen · `B2` Gegen Primärtext in `sources/extracts/` belegt (`B3`-Prüfkandidaten werden hier nicht aufgenommen)

**Aktueller Stand:** 27 verifizierte Befunde (`W4`: 2 · `W3`: 13 · `W2`: 8 · `W1`: 4 | `B1`: 22 · `B2`: 5).

---

## Übersichtsmatrix

| ID | Rechtsakt / CELEX | Normstelle | Typ | Wirkung | Nachweis | Kurztitel |
| --- | --- | --- | --- | --- | --- | --- |
| [EU-BEF-001](#eu-bef-001) | Bahnfahrgastrechte-VO (`32021R0782`) | Art. 12 Abs. 5 i.V.m. Abs. 1, 3–4 | `L` | `W4` | `B1` | Haftungsbefreiung bei getrennten Fahrkarten durch bloßen Vorab-Hinweis |
| [EU-BEF-002](#eu-bef-002) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 111 Abs. 2 i.V.m. Art. 113 Abs. 3 Buchst. c | `L` | `W4` | `B2` | Unbefristeter Bestandsschutz privater Bestands-Hochrisiko-KI ohne Enddatum |
| [EU-BEF-003](#eu-bef-003) | Bahnfahrgastrechte-VO (`32021R0782`) | Art. 18 Abs. 3 UAbs. 2 | `L` | `W3` | `B1` | 100-Minuten-Selbsthilferecht schließt Taxis und sonstige nichtöffentliche Verkehre aus |
| [EU-BEF-004](#eu-bef-004) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 2 Abs. 1–2 i.V.m. Kap. III & IV | `G` | `W3` | `B1` | Harte 250-km-Wegstreckenschwelle kappt Kapitel IV und zentrale PRM-Hilfe |
| [EU-BEF-005](#eu-bef-005) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 19 Abs. 2, 4 & Art. 21 | `L` | `W3` | `B1` | Bushaltestellen-Lücke bei Betreuung, Überbuchung und 50-%-Entschädigung |
| [EU-BEF-006](#eu-bef-006) | DMA (`32022R1925`) | Art. 2 Nr. 2 Buchst. j i.V.m. Art. 3 Abs. 1–2, 8 | `L` | `W3` | `B1` | Reine AdTech-/Online-Werbedienste sind nie als Torwächter benennbar |
| [EU-BEF-007](#eu-bef-007) | DSA (`32022R2065`) | Art. 33 Abs. 1, 4, 6 UAbs. 2 | `G` | `W3` | `B1` | VLOP-/VLOSE-Pflichten erst nach Benennung und 4-Monats-Verzug; Schwellenabfall strittig |
| [EU-BEF-008](#eu-bef-008) | eIDAS-VO / NIS-2-RL (`02014R0910-20241018`, `32022L2555`) | eIDAS Art. 24 Abs. 2 Buchst. fb vs. Art. 19a Abs. 1 Buchst. b; NIS-2 Art. 23 Abs. 4, Art. 42 | `K` | `W3` | `B1` | Gespaltene 24h-Meldeuhr (Vorfall vs. Kenntnis) nach Streichung von Art. 19 eIDAS |
| [EU-BEF-009](#eu-bef-009) | Fluggastrechte-VO (`32004R0261`) | Art. 5 Abs. 1 Buchst. c Ziff. ii und iii | `S` | `W3` | `B1` | Amtssprachen-Divergenz DE (`≤ 240`/`120` Min.) vs. EN/FR (`< 240`/`120` Min.) |
| [EU-BEF-010](#eu-bef-010) | Fluggastrechte-VO (`32004R0261`) | Art. 6 Abs. 1 i.V.m. Art. 7 | `U` | `W3` | `B1` | Bruch zwischen Verordnungswortlaut (kein Art. 7 bei Verspätung) und EuGH-*Sturgeon* |
| [EU-BEF-011](#eu-bef-011) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 5 Abs. 2 UAbs. 2 i.V.m. Art. 113 Abs. 2–3 | `K` | `W3` | `B1` | Zeitlicher Verweisbruch bei Echtzeit-Biometrie (Art. 5 ab 2025 vs. Art. 49/27 erst 2026/2027) |
| [EU-BEF-012](#eu-bef-012) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b & Art. 19 Abs. 1 | `L` | `W3` | `B1` | Click-through-Herabstufung zur VRL kappt Insolvenzschutz für Drittleister |
| [EU-BEF-013](#eu-bef-013) | Recht auf Reparatur (`32024L1799`) | Art. 1 Abs. 3 i.V.m. Art. 5 Abs. 1, Art. 6 & Anhang II | `L` | `W3` | `B1` | Geschlossener 10-Kategorien-Katalog in Anhang II schließt Gros der Alltagswaren aus |
| [EU-BEF-014](#eu-bef-014) | Schiffs-Fahrgastrechte-VO (`32010R1177`) | Art. 17 Abs. 1–2, Art. 19 Abs. 2 & Art. 3 Buchst. t | `L` | `W3` | `B1` | Hafen-ohne-Terminal-Lücke, fehlender EU-Mindestsatz für Zeitfahrkarten und 1–2-Nächte-Freizeitfahrten |
| [EU-BEF-015](#eu-bef-015) | Umweltinformations-RL (`32003L0004`) | Art. 4 Abs. 2 UAbs. 2 Satz 3 i.V.m. Art. 4 Abs. 1 | `L` | `W3` | `B1` | Emissionsklausel lässt geistiges Eigentum, Rechtspflege und Art.-4-Abs.-1-Gründe ungesperrt |
| [EU-BEF-016](#eu-bef-016) | DMA (`32022R1925`) | Art. 3 Abs. 2 Buchst. a & Art. 18 Abs. 3 | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit bei 3-Mitgliedstaaten-Schwelle und Zählung von 3 Verstößen |
| [EU-BEF-017](#eu-bef-017) | DSA (`32022R2065`) | Art. 15 Abs. 2 i.V.m. Art. 42 Abs. 1 & Art. 19 | `K` | `W2` | `B1` | Redaktionelle KMU-Asymmetrien bei Suchmaschinen (Art. 15, 19, 24 Abs. 2) ohne Übergangsfrist |
| [EU-BEF-018](#eu-bef-018) | DSA (`32022R2065`) | Art. 76 Abs. 1 vs. Art. 52 Abs. 4 | `K` | `W2` | `B1` | Zwangsgeld-Wortlaut „5 % des durchschnittlichen Jahresumsatzes“ pro Tag (Faktor 365) |
| [EU-BEF-019](#eu-bef-019) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 2 Abs. 12 vs. Art. 53 Abs. 2, Art. 54 Abs. 6, Art. 101, Art. 111 Abs. 3 | `K` | `W2` | `B1` | Asymmetrische Open-Source-Spaltung (KI-System vs. GPAI) und 1-jährige Bußgeldlücke |
| [EU-BEF-020](#eu-bef-020) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 99 Abs. 6 & Abs. 6a | `G` | `W2` | `B1` | Null-Umsatz-Paradoxon bei KMU/Start-ups durch Minimum-Deckel (`min(Festbetrag, p% × 0 EUR)`) |
| [EU-BEF-021](#eu-bef-021) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 2 UAbs. 2 Buchst. a, Nr. 5 UAbs. 2 vs. ErwG 18 & Art. 12 Abs. 5 | `U` | `W2` | `B1` | 25-%-Erheblichkeitsschwelle nur im Erwägungsgrund und nationale Widerrufs-Öffnungsklausel |
| [EU-BEF-022](#eu-bef-022) | Verpackungsverordnung / PPWR (`32025R0040`) | Art. 6 Abs. 2–3, Art. 7 Abs. 1, Art. 24 Abs. 1, 5 & Art. 50 Abs. 5, 7 | `G` | `W2` | `B1` | Gleitende Stichtage, E-Commerce-Verkaufsverpackungs-Ausnahme und 3-Jahres-Pfandpuffer |
| [EU-BEF-023](#eu-bef-023) | Recht auf Reparatur (`32024L1799`) | Art. 4 Abs. 1–3, 5 | `L` | `W2` | `B1` | Freiwilligkeit des Europäischen Reparaturformulars umgeht Kostenfreiheit und 30-Tage-Bindung |
| [EU-BEF-024](#eu-bef-024) | eIDAS-VO / NIS-2-RL (`02014R0910-20241018`, `32022L2555`) | eIDAS Art. 52 Abs. 2 Buchst. a i.V.m. NIS-2 Art. 42 | `V` | `W1` | `B2` | Restverweis auf gestrichenen Art. 19 Abs. 4 eIDAS in historischer Inkrafttretensnorm |
| [EU-BEF-025](#eu-bef-025) | Fluggastrechte-VO / Bus / Schiff (`32004R0261`, `32011R0181`, `32010R1177`, `32015L2302`) | VO 261 Art. 3 Abs. 6, Art. 8 Abs. 2; VO 181 Art. 2 Abs. 8, Art. 3 Buchst. i; VO 1177 Art. 3 Buchst. q, Art. 21 | `V` | `W1` | `B2` | Veraltete Verweise auf aufgehobene RL 90/314/EWG — durch Art. 29 RL (EU) 2015/2302 aufgefangen |
| [EU-BEF-026](#eu-bef-026) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 1 Buchst. c | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene Kfz-Rahmenrichtlinie 2007/46/EG — rechtlich umgeleitet |
| [EU-BEF-027](#eu-bef-027) | Umweltinformations-RL (`32003L0004`) | Art. 4 Abs. 2 UAbs. 3 | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene Datenschutz-RL 95/46/EG — durch Art. 94 Abs. 2 DSGVO aufgefangen |

---

## Befundkarten

<a id="eu-bef-001"></a>
### EU-BEF-001 — Haftungsbefreiung bei getrennten Fahrkarten durch bloßen Vorab-Hinweis

- **Rechtsakt / CELEX:** Bahnfahrgastrechte-VO (EU) 2021/782 (`32021R0782`)
- **Normstelle:** Art. 12 Abs. 5 i.V.m. Art. 12 Abs. 1, 3 und 4
- **Klassifizierung:** `L` | `W4` | `B1`
- **Lean-Beweise:** `EuLawLean/Bahn/GeltungUndDurchgang.lean` (`theorem durchgangsfahrkarte_haftung_und_fristen`, `theorem verkaeufer_ohne_eigene_initiative_nie_haftung_art12`)
- **Sachverhalt & Auslösefall (AK-3):** Kauft ein Fahrgast in einem einzigen geschäftlichen Vorgang eine internationale Bahnverbindung über getrennte Eisenbahnunternehmen (ohne Alleinbetrieb nach Abs. 1) und informiert der Fahrkartenverkäufer oder Reiseveranstalter vorab ausdrücklich, dass es sich um getrennte Beförderungsverträge handelt, entfällt sowohl die Durchgangsfahrkarten-Pflicht als auch die Erstattungs- und 75-%-Entschädigungshaftung nach Art. 12 Abs. 3–4 vollständig. Bei verpasstem Anschluss trägt der Fahrgast das volle Neuanschaffungs- und Verspätungsrisiko; dasselbe gilt, wenn getrennte Fahrkarten nicht „auf eigene Initiative“ des Verkäufers kombiniert wurden.
- **Wirkung & Begründung (AK-2):** Ursache ist eine strukturelle Haftungslücke (`L`). Sie erreicht `W4`, weil der Normtext eine systematische Freizeichnung durch standardisierte Checkout-Hinweise zulässt, ohne dass das Unionsrecht für grenzüberschreitende Mehr-Betreiber-Ketten eine Auffanghaftung vorsieht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nur für ein einzelnes Eisenbahnunternehmen (inkl. 100-%-Tochtergesellschaften nach Art. 12 Abs. 1 UAbs. 2) bleibt die Durchgangsfahrkarten-Pflicht zwingend. Bei fehlender Information vor dem Kauf greift die Rückfallhaftung nach Art. 12 Abs. 4 (Erstattung + 75 %). Bei erteiltem Hinweis gibt es hingegen keine Gegenausnahme.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Befund liegt unmittelbar im Unionsrecht (Art. 12 Abs. 5); das Lean-Modell bildet die gesetzliche Beweislastverteilung (`verkaeuferHatInformiert`) exakt ab, ohne nationale AGB- oder Schadensersatzregeln hinzuzuerfinden.

<a id="eu-bef-002"></a>
### EU-BEF-002 — Unbefristeter Bestandsschutz privater Bestands-Hochrisiko-KI ohne Enddatum

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 111 Abs. 2 i.V.m. Art. 113 Abs. 3 Buchst. c
- **Klassifizierung:** `L` | `W4` | `B2`
- **Quellenbeleg:** `sources/extracts/02024R1689-20260727.txt` (Art. 111 Abs. 2, Art. 113 Abs. 3 Buchst. c)
- **Sachverhalt & Auslösefall (AK-3):** Ein privater Anbieter bringt ein Hochrisiko-KI-System (z. B. Kreditscoring oder Bewerberauswahl nach Anhang III) am 1. 12. 2027 — einen Tag vor dem Geltungsbeginn von Kapitel III für Anhang-III-Systeme am 2. 12. 2027 (bzw. vor dem 2. 8. 2028 für Anhang-I-Systeme) — in Verkehr. Nach Art. 111 Abs. 2 Satz 1 gilt der AI Act für dieses System zeitlich unbegrenzt nicht, solange es „in seiner Konzeption“ nicht erheblich verändert wird. Behördliche Hochrisiko-KI-Systeme unterliegen dagegen nach Art. 111 Abs. 2 Satz 2 einer harten Endfrist bis zum 2. 8. 2030.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Übergangs- und Schutzlücke (`L`). Sie erreicht `W4`, weil für private Hochrisiko-KI im Gegensatz zu Behördensystemen (Satz 2), IT-Großsystemen (Abs. 1: 31. 12. 2030) und GPAI-Modellen (Abs. 3: 2. 8. 2027) jedes Enddatum fehlt und die Schwelle der „erheblichen Veränderung in der Konzeption“ strategische Anreize setzt, Bestandsmodelle dauerhaft ohne AI-Act-Konformität weiterzubetreiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unberührt bleiben allein die verbotenen Praktiken nach Art. 5 (ausdrücklicher Vorbehalt „Unbeschadet der Anwendung des Artikels 5“) sowie sektorales Recht (z. B. DSGVO Art. 22). Für die zentralen Hochrisiko-Pflichten (Art. 8–51) besteht für private Bestandsmodelle ohne erhebliche Konzeptionsänderung keine unionsrechtliche Auffangfrist.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell in `EuLawLean/AIAct/HochrisikoUndGPAI.lean` formalisiert bereits Art. 111 Abs. 3 (GPAI), nicht aber Art. 111 Abs. 2; daher ist dieser Befund ehrlich als `B2` (textbelegt aus `sources/extracts/02024R1689-20260727.txt`) und nicht als `B1` eingestuft.

<a id="eu-bef-003"></a>
### EU-BEF-003 — 100-Minuten-Selbsthilferecht schließt Taxis und sonstige nichtöffentliche Verkehre aus

- **Rechtsakt / CELEX:** Bahnfahrgastrechte-VO (EU) 2021/782 (`32021R0782`)
- **Normstelle:** Art. 18 Abs. 3 UAbs. 2 i.V.m. UAbs. 3
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Bahn/VerspaetungUndEntschaedigung.lean` (`theorem art18_60_und_100_minuten_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Erhält ein gestrandeter Bahnfahrgast 100 Minuten nach der planmäßigen Abfahrt keine Weiterbeförderungs-Information, darf er nach Art. 18 Abs. 3 UAbs. 2 zwar eigenständig einen anderen Anbieter „öffentlicher Eisenbahn- oder Busverkehrsdienste“ buchen. Fährt nachts oder im ländlichen Raum kein Zug oder Linienbus mehr, ist ein Taxi oder Mietwagen vom unionsrechtlichen Selbsthilferecht ausdrücklich nicht gedeckt.
- **Wirkung & Begründung (AK-2):** Ursache ist eine materielle Schutzlücke (`L`). Sie hat die Wirkung `W3`, weil sie eine reale Fallgruppe (Nacht- und Randlagenstranding) unionsweit vom Erstattungsanspruch abschneidet und den Schutz auf unharmonisiertes nationales Recht verlagert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 18 Abs. 3 UAbs. 3 lässt günstigere nationale Vorschriften unberührt (z. B. § 11 EVO in Deutschland); unionsrechtlich erzwingbar ist der Taxi-Ersatz jedoch nicht. Art. 20 Abs. 2 Buchst. b (Hotel) hilft nur bei Übernachtung, nicht bei nächtlicher Heimfahrt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Beschränkung auf öffentliche Bahn-/Busverkehrsdienste folgt direkt aus dem Wortlaut von Art. 18 Abs. 3 UAbs. 2; das Modell kennzeichnet günstigere nationale Regeln korrekt als nicht unionsrechtlich determiniert.

<a id="eu-bef-004"></a>
### EU-BEF-004 — Harte 250-km-Wegstreckenschwelle kappt Kapitel IV und zentrale PRM-Hilfe

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 2 Abs. 1–2 i.V.m. Kapitel III (Art. 10 Abs. 5, Art. 12–14) und Kapitel IV (Art. 19–23)
- **Klassifizierung:** `G` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem schutzumfang_grenzen`, `theorem art19_wahlrecht_und_50prozent_grenzen`, `theorem prm_voranmeldung_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Bei einer planmäßigen Linienwegstrecke von `249 km` (statt `250 km`) entfallen schlagartig sämtliche Annullierungs- und Verspätungsrechte des Kapitels IV (Erstattung, Weiterbeförderung, 50-%-Entschädigung, Verpflegung, Hotel) sowie die Hilfeleistungspflichten für Menschen mit Behinderungen an Busbahnhöfen und in Fahrzeugen nach Art. 10 Abs. 5 und Art. 12–14. Bereits 1 km entscheidet über das gesamte Kernregime.
- **Wirkung & Begründung (AK-2):** Ursache ist ein harter Schwellensprung (`G`). Die Wirkung ist `W3`, weil ein großer Teil des grenzüberschreitenden und regionalen Fernbusverkehrs unterhalb von 250 km ohne EU-Verspätungsschutz und ohne verbindliche PRM-Terminalhilfe bleibt (selbst wenn ein Fahrgast auf einer ≥ 250-km-Linie nur eine kurze Teilstrecke nutzt, ist dagegen die Linienstrecke maßgeblich).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unberührt bleiben unter 250 km lediglich die Grundrechte aus Art. 4 Abs. 2, Art. 9, Art. 10 Abs. 1, Art. 16 Abs. 1 Buchst. b, Art. 17 Abs. 1–2 sowie Art. 24–28. Die zeitlich befristeten nationalen Befreiungsmöglichkeiten nach Art. 2 Abs. 4–5 sind inzwischen ausgelaufen; die 250-km-Schwelle selbst gilt dauerhaft.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Sprung bei `249` vs. `250` km ist unmittelbar in Art. 2 Abs. 1–2 kodifiziert und im Lean-Modell exakt an dieser Grenze bewiesen.

<a id="eu-bef-005"></a>
### EU-BEF-005 — Bushaltestellen-Lücke bei Betreuung, Überbuchung und 50-%-Entschädigung

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 19 Abs. 1–2, Abs. 4 und Art. 21
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem art19_wahlrecht_und_50prozent_grenzen`, `theorem art20_21_23_hilfeleistung_grenzen`, `theorem kein_50prozent_anspruch_bei_angebot_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Fährt ein Fernbus (≥ 250 km) von einer normalen Bushaltestelle (kein benannter Busbahnhof) ab, besteht bei Annullierung oder Verspätung > 120 Min. kein Anspruch auf Imbisse, Mahlzeiten oder Hotel nach Art. 21 (gilt nur ab Busbahnhof). Zudem nennt Art. 19 Abs. 4 für Abfahrten von einer Bushaltestelle nur Annullierung und Verspätung — nicht aber Überbuchung. Schließlich löst das bloße Anbieten des Wahlrechts nach Art. 19 Abs. 1 die 50-%-Entschädigung nach Art. 19 Abs. 2 vollständig ab, und ob Art. 19 Abs. 2 überhaupt auf Abfahrten von Bushaltestellen anwendbar ist, ist im Wortlaut unklar (`LesartArt19Abs2`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine kombinierte Tatbestands- und Schutzlücke (`L`). Die Wirkung ist `W3`, weil im europäischen Fernbusnetz ein erheblicher Teil der Zustiege an regulären Haltestellen statt an förmlich benannten Busbahnhöfen stattfindet und selbst bei 6 Stunden Verspätung keine pauschale Verspätungsentschädigung entsteht, solange der Beförderer das Wahlrecht anbietet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei Abfahrt von einer Bushaltestelle bleibt immerhin das Informationsrecht (Art. 20 Abs. 1) und das Wahlrecht bei Annullierung/Verspätung > 120 Min. (Art. 19 Abs. 4). Für Art. 21 und die fehlende Überbuchungsvariante in Art. 19 Abs. 4 existiert keine unionsrechtliche Gegenregel.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell entscheidet die strittige Reichweite von Art. 19 Abs. 2 nicht selbst, sondern führt beide Lesarten (`LesartArt19Abs2`) explizit nebeneinander.

<a id="eu-bef-006"></a>
### EU-BEF-006 — Reine AdTech-/Online-Werbedienste sind nie als Torwächter benennbar

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 2 Nr. 2 Buchst. j i.V.m. Art. 3 Abs. 1, 2 und 8
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Grundbegriffe.lean` (`theorem werbedienst_allein_nicht_zentral`), `EuLawLean/DMA/Schwellenwerte.lean` (`theorem nur_werbedienst`), `EuLawLean/DMA/Benennung.lean` (`theorem beispiel_nur_werbedienst`)
- **Sachverhalt & Auslösefall (AK-3):** Ein marktbeherrschendes reines Online-Werbenetzwerk / AdTech-Unternehmen mit > 7,5 Mrd. EUR Unionsumsatz und > 45 Mio. Nutzern, das keinen weiteren zentralen Plattformdienst nach Art. 2 Nr. 2 Buchst. a bis i anbietet, erfüllt bereits die Definition des „zentralen Plattformdienstes“ nach Art. 2 Nr. 2 Buchst. j nicht („von einem Unternehmen erbracht, das einen der unter den Buchstaben a bis i aufgeführten zentralen Plattformdienste bereitstellt“). Es kann weder über die quantitativen Schwellen (Art. 3 Abs. 2) noch über die qualitative Marktuntersuchung (Art. 3 Abs. 8) als Torwächter benannt werden.
- **Wirkung & Begründung (AK-2):** Ursache ist eine definitorische Durchgriffslücke (`L`). Die Wirkung ist `W3`, weil selbst monopolartige reine AdTech-Intermediäre strukturell vom gesamten ex-ante-Pflichtenkatalog (Art. 5–7, inkl. Werbetransparenz Art. 5 Abs. 9–10 und Art. 6 Abs. 8) ausgenommen sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Das allgemeine EU-Kartellrecht (Art. 102 AEUV) bleibt anwendbar, bietet aber gerade keine ex-ante-DMA-Pflichten. Innerhalb des DMA existiert keine Auffangnorm für isolierte Werbedienste.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das akzessorische Kriterium („ein Unternehmen, das einen der unter den Buchstaben a bis i aufgeführten Dienste bereitstellt“) steht wörtlich in Art. 2 Nr. 2 Buchst. j; es handelt sich nicht um eine Modellannahme.

<a id="eu-bef-007"></a>
### EU-BEF-007 — VLOP-/VLOSE-Pflichten erst nach Benennung und 4-Monats-Verzug; Schwellenabfall strittig

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 33 Abs. 1, 4 und 6 UAbs. 2 i.V.m. Art. 33 Abs. 6 UAbs. 1
- **Klassifizierung:** `G` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Nutzerzahlen.lean` (`theorem ohne_benennung_nie`, `theorem grosse_plattform_ohne_benennung`, `theorem nach_benennung_unter_schwelle_benennung`, `theorem nach_benennung_unter_schwelle_kumulativ`), `EuLawLean/DSA/Pflichten.lean` (`theorem ohne_benennung_keine_risikobewertung`)
- **Sachverhalt & Auslösefall (AK-3):** Eine Plattform mit 60 Mio. monatlich aktiven Nutzern in der Union unterliegt allein wegen der Nutzerzahl noch keinen Pflichten nach Kapitel III Abschnitt 5 (Risikobewertung Art. 34, Audits Art. 37, Krisenprotokolle): Erst nach förmlichem Benennungsbeschluss der Kommission (Art. 33 Abs. 4) und nach Ablauf der 4-Monats-Umsetzungsfrist (Art. 33 Abs. 6 UAbs. 2) greifen diese Pflichten. Fällt die Nutzerzahl nach Benennung unter 45 Mio., widerspricht zudem der wörtliche Tatbestand von Art. 33 Abs. 1 (kumulative Schwelle) dem Fortbestand bis zum Widerruf nach 1 Jahr (Art. 33 Abs. 5) — modelliert als `Lesart33`.
- **Wirkung & Begründung (AK-2):** Ursache ist eine konstitutive Schwellen- und Fristkante (`G`). Sie hat die Wirkung `W3`, weil schnell wachsende Großplattformen über Monate hinweg (Halbjahresmeldung + Prüfverfahren + 4 Monate) ohne Systemrisikopflichten operieren können und bei Schwellenabfall Auslegungsunsicherheit entsteht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Allgemeine Plattformpflichten (Abschnitt 3) gelten bereits vorher; zudem kann die Kommission nach Art. 33 Abs. 4 Satz 2 auch ohne Plattformmeldung benennen. Der 4-Monats-Verzug aus Art. 33 Abs. 6 UAbs. 2 ist jedoch zwingend.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Sowohl die Benennungsbedürftigkeit als auch der Textspannungsbogen zwischen Art. 33 Abs. 1 und Abs. 5 sind im Wortlaut des DSA angelegt; das Modell bildet beide Lesarten (`Lesart33`) transparent ab.

<a id="eu-bef-008"></a>
### EU-BEF-008 — Gespaltene 24h-Meldeuhr (Vorfall vs. Kenntnis) nach Streichung von Art. 19 eIDAS

- **Rechtsakt / CELEX:** eIDAS-VO (EU) Nr. 910/2014 konsolidiert (`02014R0910-20241018`) & NIS-2-RL (EU) 2022/2555 (`32022L2555`)
- **Normstelle:** eIDAS Art. 24 Abs. 2 Buchst. fb vs. eIDAS Art. 19a Abs. 1 Buchst. b sowie NIS-2 Art. 23 Abs. 4 UAbs. 2 und Art. 42
- **Klassifizierung:** `K` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/eIDAS/Sicherheit.lean` (`theorem qualifiziert_strenger`, `theorem rechtzeitig_nie_ja`)
- **Sachverhalt & Auslösefall (AK-3):** Durch NIS-2 Art. 42 wurde Art. 19 eIDAS mit Wirkung zum 18. 10. 2024 gestrichen und die Sicherheits-/Meldepflicht auf nationales NIS-2-Umsetzungsrecht verlagert, während eIDAS 2.0 parallel Art. 19a und Art. 24 Abs. 2 Buchst. fb einfügte. Wird ein Vorfall erst 30 Stunden nach seinem Eintritt bemerkt und 2 Stunden später gemeldet, ist die 24h-Meldung für nichtqualifizierte Vertrauensdiensteanbieter (Art. 19a Abs. 1 Buchst. b: 24h „nach Kenntnisnahme“) und unter NIS-2 Art. 23 Abs. 4 UAbs. 2 („nach Kenntniserlangung“) rechtzeitig — für qualifizierte Vertrauensdiensteanbieter nach Art. 24 Abs. 2 Buchst. fb („innerhalb von 24 Stunden nach der Sicherheitsverletzung oder Störung“) hingegen bereits objektiv verfristet. Zugleich führte die verspätete NIS-2-Umsetzung in Mitgliedstaaten zwischen dem 18. 10. 2024 und dem nationalen Inkrafttreten zu einer temporären Richtlinien-Direktwirkungslücke zulasten Privater.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Normkollision bzw. ein Systembruch zwischen zwei parallel novellierten EU-Rechtsakten (`K`). Die Wirkung ist `W3`, weil die strengere objektive Fristberechnung bei QTSP real unerfüllbare Meldepflichten bei spät entdeckten Angriffen erzeugt und das Zusammenspiel eIDAS/NIS-2 strukturelle Friktionen aufweist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Das Verbot der umgekehrten vertikalen Direktwirkung von Richtlinien (gefestigte EuGH-Rechtsprechung, z. B. *Marshall*, *Faccini Dori*) schließt es aus, verspätet umgesetzte NIS-2-Pflichten unmittelbar gegen private Vertrauensdiensteanbieter durchzusetzen; eIDAS Art. 19a und Art. 24 gelten hingegen als Verordnung unmittelbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `rechtzeitig_nie_ja` zeigt ehrlich, dass die unbestimmte Tatbestandsvoraussetzung „unverzüglich“ selbst bei Einhaltung der 24h-Grenze zu `.offen` führt; die Spaltung zwischen Vorfalls- und Kenntniszeitpunkt (`qualifiziert_strenger`) ist jedoch reiner Unionsrechts-Wortlaut.

<a id="eu-bef-009"></a>
### EU-BEF-009 — Amtssprachen-Divergenz DE (`≤ 240`/`120` Min.) vs. EN/FR (`< 240`/`120` Min.)

- **Rechtsakt / CELEX:** Fluggastrechte-VO (EG) Nr. 261/2004 (`32004R0261`)
- **Normstelle:** Art. 5 Abs. 1 Buchst. c Ziff. ii und iii
- **Klassifizierung:** `S` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Flug/AnnullierungUndVerspaetung.lean` (`theorem sprachfassung_art5_1c_abweichung_genau_an_grenze`, `theorem annullierung_ausgleich_und_umstaende_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Bei einer Flugannullierung 10 Tage vor Abflug mit Ersatzbeförderung, die exakt `120 Minuten` vor der planmäßigen Abflugzeit startet und exakt `240 Minuten` nach der planmäßigen Ankunftszeit ankommt (Ziff. ii; analog exakt `60` / `120 Minuten` bei Unterrichtung < 7 Tage in Ziff. iii), entfällt der Art.-7-Ausgleichsanspruch nach der deutschen Fassung („höchstens vier Stunden“ / „höchstens zwei Stunden“, also `≤`), besteht aber nach der englischen („less than four hours“) und französischen Fassung („moins de quatre heures“, also `<`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine echte Abweichung verbindlicher EU-Amtssprachen (`S`). Anders als bei `V`-Befunden existiert hier keine gesetzliche Auffang- oder Vorrangnorm; weil die Divergenz bei exakten Stunden-Grenzwerten über 250 bis 600 EUR Ausgleichszahlung entscheidet, liegt `W3` vor.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Alle EU-Amtssprachen sind nach Art. 55 EUV / VO Nr. 1/1958 gleichermaßen verbindlich; bei Divergenz entscheidet nach gefestigter EuGH-Rechtsprechung eine systematisch-teleologische Auslegung (hohes Verbraucherschutzniveau spricht eher für EN/FR), eine amtliche Berichtigung der deutschen Fassung ist jedoch nicht erfolgt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bewertet beide Sprachfassungen über den Parameter `SprachfassungArt5_1c` explizit nebeneinander und beweist die Abweichung exakt an der Grenze.

<a id="eu-bef-010"></a>
### EU-BEF-010 — Bruch zwischen Verordnungswortlaut (kein Art. 7 bei Verspätung) und EuGH-*Sturgeon*

- **Rechtsakt / CELEX:** Fluggastrechte-VO (EG) Nr. 261/2004 (`32004R0261`)
- **Normstelle:** Art. 6 Abs. 1 i.V.m. Art. 7
- **Klassifizierung:** `U` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Flug/AnnullierungUndVerspaetung.lean` (`theorem wortlaut_vs_sturgeon_weichen_ab`, `theorem verspaetung_ausgleich_massgeblich_grenzen`, `theorem lesarten_einig_unter_drei_stunden`)
- **Sachverhalt & Auslösefall (AK-3):** Erreicht ein nicht annullierter Flug sein Endziel mit `180 Minuten` (3 Stunden) Ankunftsverspätung (ohne außergewöhnliche Umstände), verweist der kodifizierte Wortlaut von Art. 6 Abs. 1 ausschließlich auf Betreuung (Art. 9) und ab 5 Stunden Abflugverspätung auf Erstattung (Art. 8), niemals jedoch auf die pauschale Ausgleichszahlung nach Art. 7. Nach gefestigter EuGH-Rechtsprechung (*Sturgeon*, C-402/07; *Nelson*, C-581/10) steht Fluggästen ab exakt 180 Min. Ankunftsverspätung dennoch Art. 7 zu.
- **Wirkung & Begründung (AK-2):** Ursache ist eine tiefgreifende Divergenz zwischen geltendem Normtext und richterlicher Rechtsfortbildung (`U`). Die Wirkung ist `W3`, weil jede rein textbasierte Anwendung oder Automatisierung der Verordnung für Millionen realer Verspätungsfälle das gegenteilige Ergebnis (0 EUR statt 250–600 EUR) liefert und die Reform der VO 261/2004 seit über einem Jahrzehnt blockiert ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Gerade die EuGH-Prüfung begründet diesen Befund: Seit *Sturgeon* (2009) und *Nelson* (2012) ist die Gleichstellung ab 3 Stunden Ankunftsverspätung ständige Rechtsprechung; unter 180 Min. sind sich Wortlaut und Rechtsprechung einig (`lesarten_einig_unter_drei_stunden`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt `LesartVerspaetung.wortlaut` und `.eughSturgeon` strikt und beweist die Abweichung ab 180 Minuten.

<a id="eu-bef-011"></a>
### EU-BEF-011 — Zeitlicher Verweisbruch bei Echtzeit-Biometrie (Art. 5 ab 2025 vs. Art. 49/27 erst 2026/2027)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 5 Abs. 2 UAbs. 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. a und c
- **Klassifizierung:** `K` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art5_echtzeit_biometrie_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 5 (Kapitel II) gilt bereits seit dem `2. 2. 2025` (Art. 113 Abs. 3 Buchst. a). Die enge Strafverfolgungs-Ausnahme für biometrische Echtzeit-Fernidentifizierung in Art. 5 Abs. 2 UAbs. 2 setzt jedoch kumulativ voraus, dass das System in der EU-Datenbank nach Art. 49 registriert und eine Grundrechte-Folgenabschätzung nach Art. 27 durchgeführt wurde. Nach der konsolidierten Fassung gilt Art. 49 aber erst ab dem `2. 8. 2026` (Art. 113 Abs. 2) und Art. 27 (Kapitel III Abschnitt 3) erst ab dem `2. 12. 2027` (Art. 113 Abs. 3 Buchst. c Ziff. i).
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Verweisbruch innerhalb derselben Verordnung (`K`). Die Wirkung ist `W3`, weil die gesetzliche Ausnahmevorschrift über fast drei Jahre (2. 2. 2025 bis 2. 12. 2027) tatbestandlich auf noch nicht anwendbare Normen und eine zunächst nicht verfügbare EU-Datenbank verweist — was entweder zu einer faktischen Blockade oder zu unsicherer vorwegnehmender Anwendung führt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 5 Abs. 2 Satz 2 enthält lediglich eine zeitlich begrenzte Notfallausnahme bei Dringlichkeit (nachträgliche Genehmigung innerhalb von 24 Stunden), löst aber den gestaffelten Geltungsbeginn von Art. 27 und Art. 49 in Art. 113 nicht auf.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das zeitliche Auseinanderfallen ergibt sich exakt aus den in Art. 113 (inkl. Änderung durch VO (EU) 2026/1744) kodifizierten Stichtagen und ist im Lean-Theorem direkt an den sieben Stichtagen nachgewiesen.

<a id="eu-bef-012"></a>
### EU-BEF-012 — Click-through-Herabstufung zur VRL kappt Insolvenzschutz für Drittleister

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b und Art. 19 Abs. 1
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Pauschalreise/BegriffeUndGeltung.lean` (`theorem clickThrough_und_vrl_grenzen`), `EuLawLean/Pauschalreise/GewaehrleistungUndInsolvenz.lean` (`theorem insolvenzschutz_vrl_falle_und_art23_definition`, `theorem vrl_ohne_info_loest_pauschalreiseregeln_aus`)
- **Sachverhalt & Auslösefall (AK-3):** Vermittelt ein Flugportal binnen 24 Stunden zielgerichtet ein Hotel (zweiter Vertrag), übermittelt aber gezielt nur 2 statt aller 3 Datenfelder (Name, Zahlungsdaten, E-Mail-Adresse) — z. B. werden die Zahlungsdaten nicht weitergegeben —, greift die Click-through-Pauschalreise nach Art. 3 Nr. 2 Buchst. b Ziff. v nicht mehr. Es entsteht bloß eine verbundene Reiseleistung (VRL, Art. 3 Nr. 5 Buchst. b). Deren Insolvenzschutz (Art. 19 Abs. 1) deckt ausschließlich Zahlungen an den Vermittler selbst ab, nicht aber Zahlungen an den zweiten Leistungserbringer (oder bei direkter Weiterleitung an eine insolvente Fluggesellschaft/Hotelkette).
- **Wirkung & Begründung (AK-2):** Ursache ist eine leicht ausnutzbare Umgehungslücke (`L`). Sie hat die Wirkung `W3`, weil der Wegfall eines einzigen Datenelements im Checkout den vollen Pauschalreise-Insolvenzschutz (Art. 17) und die Gesamtverantwortung (Art. 13) für eine reale Online-Buchungsgruppe ausschaltet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Als Gegenregel ordnet Art. 19 Abs. 3 an, dass bei Verletzung der VRL-Informations- oder eigenen Insolvenzschutzpflichten die Pauschalreiseregeln (Art. 9, 13–14) ersatzweise greifen (`vrl_ohne_info_loest_pauschalreiseregeln_aus`). Erfüllt der Vermittler aber die formale VRL-Hinweispflicht, bleibt die Schutzlücke voll wirksam.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das kumulative 3-Datenfelder-Kriterium und der eingeschränkte VRL-Insolvenzschutz sind direkt in Art. 3 Nr. 2 Buchst. b Ziff. v und Art. 19 Abs. 1 angelegt.

<a id="eu-bef-013"></a>
### EU-BEF-013 — Geschlossener 10-Kategorien-Katalog in Anhang II schließt Gros der Alltagswaren aus

- **Rechtsakt / CELEX:** Richtlinie zur Förderung der Reparatur von Waren (EU) 2024/1799 (`32024L1799`)
- **Normstelle:** Art. 1 Abs. 3 i.V.m. Art. 5 Abs. 1, Art. 6 und Anhang II
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/RechtAufReparatur/Reparaturpflicht.lean` (`theorem anspruch_grenzen`), `EuLawLean/RechtAufReparatur/FormularUndPlattform.lean` (`theorem art6_informationspflicht_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Ein Verbraucher möchte außerhalb der gesetzlichen Verkäufer-Gewährleistung einen Laptop, Drucker, Fernseher oder ein Küchengerät (z. B. Kaffeevollautomat) vom Hersteller reparieren lassen. Da die Reparaturpflicht nach Art. 5 Abs. 1 (und die dazugehörige Hersteller-Informationspflicht nach Art. 6) strikt auf Waren beschränkt ist, die unter die 10 in Anhang II gelisteten Unionsrechtsakte fallen (u. a. Waschmaschinen, Kühlschränke, Smartphones/Tablets, Staubsauger, Fahrradbatterien), besteht für das Gros der Alltagselektronik kein unionsrechtlicher Reparaturanspruch.
- **Wirkung & Begründung (AK-2):** Ursache ist eine sachliche Geltungsbereichslücke (`L`). Sie wird als `W3` (nicht `W4`) eingestuft, weil der Gesetzgeber die Anbindung an Ökodesign-Anforderungen bewusst gewählt und in Art. 5 Abs. 9 eine Erweiterungsermächtigung für die Kommission vorgesehen hat, die Lücke für reale Alltagsgüter jedoch materiell erheblich bleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Innerhalb der Verkäufer-Gewährleistung greift unabhängig von Anhang II die verlängerte Haftungsfrist (+12 Monate bei Wahl der Reparatur, Art. 16 Nr. 2 / Art. 10 Abs. 2a RL 2019/771). Außerhalb der Gewährleistung besteht wegen der Vollharmonisierung (Art. 3) hingegen eine enge Bindung an Anhang II.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der abgeschlossene Katalog aus 10 Produktgruppen stammt wörtlich aus Anhang II der RL (EU) 2024/1799; künftige delegierte Rechtsakte der Kommission nach Art. 5 Abs. 9 sind naturgemäß noch nicht Teil des geltenden Anhangs.

<a id="eu-bef-014"></a>
### EU-BEF-014 — Hafen-ohne-Terminal-Lücke, fehlender EU-Mindestsatz für Zeitfahrkarten und 1–2-Nächte-Freizeitfahrten

- **Rechtsakt / CELEX:** See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 (`32010R1177`)
- **Normstelle:** Art. 17 Abs. 1–2, Art. 19 Abs. 2 und Art. 3 Buchst. t i.V.m. Art. 2 Abs. 2 Buchst. c
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/SchiffFahrgastrechte.lean` (`theorem art16_17_18_hilfeleistung_und_erstattung_grenzen`, `theorem art19_mindestbetrag_und_ausnahmen_grenzen`, `theorem schutzumfang_und_ausschluesse_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Drei strukturelle Lücken treffen reale Schiffsreisende: (1) Bei Annullierung oder > 90 Min. Abfahrtsverspätung gewährt Art. 17 Abs. 1 Imbisse/Mahlzeiten nur, wenn der Hafen ein „Hafenterminal“ besitzt, nicht an einfachen Anlegestellen. (2) Für Inhaber von Zeitfahrkarten/Pendlerpässen legt Art. 19 Abs. 2 keinen unionsweiten Mindest-Entschädigungssatz fest, sondern verweist pauschal auf die eigenen Entschädigungsregelungen des Beförderers. (3) Freizeit- und Besichtigungsfahrten mit 1 oder 2 Übernachtungen fallen weder unter „Ausflugs- und Besichtigungsfahrten“ (ohne Übernachtung) noch unter „Kreuzfahrten“ (Art. 3 Buchst. t verlangt > 2 Übernachtungen).
- **Wirkung & Begründung (AK-2):** Ursache sind tatbestandliche Regelungslücken (`L`). Die Wirkung ist `W3`, weil Fährpendler ohne Mindestentschädigung, Passagiere an kleineren Häfen ohne Verpflegungsanspruch und Kurz-Freizeitfahrten in einer Auslegungsgrauzone stehen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei Zeitfahrkarten besteht zwar dem Grunde nach ein Entschädigungsanspruch nach Art. 19 Abs. 2, die Höhe bleibt aber dem Beförderer überlassen. Die Unterbringungspflicht nach Art. 17 Abs. 2 (80 EUR/Nacht, max. 3 Nächte) entfällt zudem bei wetterbedingter Störung nach Art. 20 Abs. 3 vollständig.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bewertet 1–2-Nächte-Freizeitfahrten ehrlich als `.offen` und bildet die tatbestandliche Unterscheidung zwischen Hafen und Hafenterminal wortgetreu ab.

<a id="eu-bef-015"></a>
### EU-BEF-015 — Emissionsklausel lässt geistiges Eigentum, Rechtspflege und Art.-4-Abs.-1-Gründe ungesperrt

- **Rechtsakt / CELEX:** Umweltinformations-RL 2003/4/EG (`32003L0004`)
- **Normstelle:** Art. 4 Abs. 2 UAbs. 2 Satz 3 i.V.m. Art. 4 Abs. 1 und Abs. 2 Buchst. b, c und e
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Umweltinfo/AblehnungUndKosten.lean` (`theorem emissionsklausel_sperrt_ablehnung_immer`, `theorem emissionsklausel_alle_acht_gruende`, `theorem ablehnung_art4_abs1_abs4_abs5_grenzen`, `theorem oeffentliches_interesse_sperrt_ablehnung`)
- **Sachverhalt & Auslösefall (AK-3):** Beantragt eine Bürgerin oder NGO Zugang zu Daten über Emissionen in die Umwelt, sperrt die Emissionsklausel des Art. 4 Abs. 2 UAbs. 2 Satz 3 ausdrücklich nur fünf der acht Ablehnungsgründe aus Abs. 2 (Buchst. a, d, f, g, h — u. a. Geschäftsgeheimnisse und Datenschutz). Auf geistiges Eigentum (Buchst. e), internationale Beziehungen/Sicherheit (Buchst. b), laufende Gerichtsverfahren (Buchst. c) sowie auf sämtliche Gründe des Art. 4 Abs. 1 (etwa „interne Mitteilungen“ nach Abs. 1 Buchst. e oder „noch nicht abgeschlossenes Material“ nach Abs. 1 Buchst. d) erstreckt sich die Sperrwirkung nach dem Richtlinienwortlaut nicht.
- **Wirkung & Begründung (AK-2):** Ursache ist eine partielle Schutzlücke (`L`). Sie erreicht `W3`, weil Emittenten oder Behörden Emissionsdaten über Urheber-/Schutzrechte (Abs. 2 Buchst. e) oder interne Mitteilungen (Abs. 1 Buchst. e) trotz Emissionsbezugs ablehnen können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Als Gegenregel bleibt die enge Auslegung aller Ablehnungsgründe sowie die einzelfallbezogene Abwägung mit dem öffentlichen Bekanntgabeinteresse nach Art. 4 Abs. 2 UAbs. 2 Satz 1–2 (`oeffentliches_interesse_sperrt_ablehnung`); zudem legt der EuGH den Begriff „Informationen über Emissionen in die Umwelt“ weit aus (z. B. *Bayer CropScience*, C-442/14). Eine automatische Sperre wie bei Buchst. d besteht bei Buchst. e und Abs. 1 aber nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Theorem `emissionsklausel_alle_acht_gruende` beweist für alle acht Buchstaben exakt die vom Richtlinientext getroffene Unterscheidung.

<a id="eu-bef-016"></a>
### EU-BEF-016 — Syntaktische Mehrdeutigkeit bei 3-Mitgliedstaaten-Schwelle und Zählung von 3 Verstößen

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 3 Abs. 2 Buchst. a i.V.m. ErwG 17 sowie Art. 18 Abs. 3 i.V.m. ErwG 75
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Schwellenwerte.lean` (`theorem lesarten_unterscheiden_sich`, `theorem lesartI_impliziert_lesartII`), `EuLawLean/DMA/Sanktionen.lean` (`theorem lesarten18_unterscheiden_sich`, `theorem derselbe_impliziert_beliebige`)
- **Sachverhalt & Auslösefall (AK-3):** Zwei zentrale DMA-Normen sind syntaktisch mehrdeutig: (1) In Art. 3 Abs. 2 Buchst. a ist unklar, ob die Bereitstellung eines zentralen Plattformdienstes in mindestens drei Mitgliedstaaten allein die Marktkapitalisierungs-Alternative (75 Mrd. EUR) oder auch die Umsatz-Alternative (7,5 Mrd. EUR) einschränkt (was bei einem 10-Mrd.-EUR-Dienst in nur 2 Mitgliedstaaten entgegengesetzte Ergebnisse liefert). (2) In Art. 18 Abs. 3 (systematische Nichteinhaltung ab 3 Beschlüssen in 8 Jahren als Voraussetzung struktureller Entflechtung) lässt der Wortlaut offen, ob alle 3 Verstöße denselben zentralen Plattformdienst betreffen müssen oder über verschiedene Dienste desselben Torwächters gezählt werden.
- **Wirkung & Begründung (AK-2):** Ursache ist eine textliche Auslegungsmehrdeutigkeit (`U`). Sie hat die Wirkung `W2`, weil ErwG 17 bzw. ErwG 75 Auslegungshilfen liefern, die jedoch rechtlich nicht bindend sind und bis zu einer Klärung durch den EuGH Prozess- und Umgehungsrisiken erzeugen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für Art. 3 bleibt die qualitative Benennung nach Art. 3 Abs. 8 als Auffanginstrument der Kommission; bei Art. 18 Abs. 3 existiert kein Ersatz für das Entflechtungskriterium, solange keine EuGH-Rechtsprechung vorliegt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Beide Mehrdeutigkeiten stecken im amtlichen Verordnungstext; das Lean-Modell hält beide Lesarten explizit auseinander und beweist ihre Nicht-Äquivalenz.

<a id="eu-bef-017"></a>
### EU-BEF-017 — Redaktionelle KMU-Asymmetrien bei Suchmaschinen (Art. 15, 19, 24 Abs. 2) ohne Übergangsfrist

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 15 Abs. 2 i.V.m. Art. 42 Abs. 1 sowie Art. 19 Abs. 1–2 i.V.m. Art. 24 Abs. 2
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Kleinunternehmen.lean` (`theorem art15_suchmaschine_wortlaut`, `theorem art15_suchmaschine_systematisch`, `theorem art15_ohne_uebergang`, `theorem suchmaschine_nicht_nach_art19`), `EuLawLean/DSA/Pflichten.lean` (`theorem kleine_sehr_grosse_suche_art15`, `theorem kleine_suche_veroeffentlicht`)
- **Sachverhalt & Auslösefall (AK-3):** Ein Kleinunternehmen (< 50 Beschäftigte, ≤ 10 Mio. EUR Umsatz) betreibt eine Suchmaschine: (1) Überschreitet es 45 Mio. Nutzer und wird als VLOSE benannt, nimmt Art. 15 Abs. 2 nach seinem Wortlaut nur „sehr große Online-Plattformen“ von der KMU-Befreiung für Transparenzberichte aus, nicht aber VLOSE (im Widerspruch zu Art. 42 Abs. 1). (2) Verliert ein Unternehmen den KMU-Status, greift bei Art. 15 Abs. 2 anders als in Art. 19 Abs. 2 / Art. 29 Abs. 2 keine 12-Monats-Übergangsfrist. (3) Eine kleine Suchmaschine (< 45 Mio. Nutzer) wird von Art. 19 Abs. 1 nicht von der halbjährlichen Nutzerzahlen-Veröffentlichung nach Art. 24 Abs. 2 befreit, da Art. 19 nur Online-Plattformen nennt, Art. 24 Abs. 2 aber Plattformen *und* Suchmaschinen erfasst.
- **Wirkung & Begründung (AK-2):** Ursache sind redaktionelle Normbrüche innerhalb des DSA (`K`). Die Wirkung ist `W2`, weil sie kleine Suchmaschinen (etwa Nischen- oder datenschutzfreundliche Suchdienste) unerwartet mit Veröffentlichungspflichten belastet bzw. bei VLOSE zu einer systematisch aufzulösenden Auslegungskollision führt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei VLOSE spricht die Systematik von Art. 42 Abs. 1 klar für eine Einbeziehung trotz der Auslassung in Art. 15 Abs. 2; bei kleinen Suchmaschinen unter Art. 24 Abs. 2 und der fehlenden 12-Monats-Frist in Art. 15 Abs. 2 gibt es hingegen keine direkte Gegenausnahme im Text.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt Wortlaut und systematische Lesart für Art. 15 Abs. 2 explizit und beweist die Ungleichbehandlung kleiner Suchmaschinen gegenüber kleinen Plattformen.

<a id="eu-bef-018"></a>
### EU-BEF-018 — Zwangsgeld-Wortlaut „5 % des durchschnittlichen Jahresumsatzes“ pro Tag (Faktor 365)

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 76 Abs. 1 im Vergleich zu Art. 52 Abs. 4
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Sanktionen.lean` (`theorem art76_lesarten_auseinander`, `theorem art76_tagesumsatz_strenger`, `theorem art52_4_gleich_art76_tagesumsatz`)
- **Sachverhalt & Auslösefall (AK-3):** Für nationale Zwangsgelder setzt Art. 52 Abs. 4 die tägliche Obergrenze auf `5 % des durchschnittlichen weltweiten Tagesumsatzes`. Für Zwangsgelder der Kommission gegen VLOP/VLOSE lautet der deutsche Amtsblatt-Text von Art. 76 Abs. 1 hingegen wörtlich `5 % des durchschnittlichen weltweiten Jahresumsatzes` pro Tag — das 365-Fache (bei 1 Mrd. EUR Jahresumsatz: 50 Mio. EUR pro Tag statt ~137.000 EUR pro Tag).
- **Wirkung & Begründung (AK-2):** Ursache ist ein redaktioneller Normbruch bzw. Übersetzungs-/Fassungsfehler (`K`, vgl. englisch „average daily worldwide turnover“). Die Wirkung ist `W2`, weil eine wörtliche Anwendung unverhältnismäßig konfiskatorisch wäre und in der Praxis systematisch/sprachvergleichend auf Tagesumsatz korrigiert werden muss, ohne dass der deutsche Extrakttext korrigiert wäre.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der Verhältnismäßigkeitsgrundsatz (Art. 52 Abs. 1 GRC) und die englische/französische Fassung von Art. 76 Abs. 1 sowie der Vergleich mit Art. 52 Abs. 4 begrenzen das Zwangsgeld in der Rechtsanwendung auf den Tagesumsatz; im unberichtigten deutschen Normtext bleibt der Bruch bestehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell formalisiert beide Lesarten (`Jahresumsatz` vs. `Tagesumsatz`) nebeneinander und beweist die Gleichheit von Art. 52 Abs. 4 mit der Tagesumsatz-Lesart von Art. 76 Abs. 1.

<a id="eu-bef-019"></a>
### EU-BEF-019 — Asymmetrische Open-Source-Spaltung (KI-System vs. GPAI) und 1-jährige Bußgeldlücke

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 2 Abs. 12 vs. Art. 53 Abs. 2, Art. 54 Abs. 6, Art. 101 Abs. 1, Art. 111 Abs. 3 und Art. 113 Abs. 3 Buchst. b
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art2_12_opensource_schliesst_gpai_nicht_aus_definition`, `theorem art2_12_opensource_befreit_nicht_bei_art5_hochrisiko_art50_definition`), `EuLawLean/AIAct/HochrisikoUndGPAI.lean` (`theorem gpai_opensource_ohne_systemisches_risiko_definition`, `theorem gpai_opensource_mit_systemischem_risiko_keine_ausnahme_definition`, `theorem gpai_schwellen_und_widerlegung`), `EuLawLean/AIAct/TransparenzUndSanktionen.lean` (`theorem art101_gpai_bussgeld_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Die Open-Source-Ausnahme ist zweigeteilt: Art. 2 Abs. 12 gilt nur für KI-*Systeme* (und entfällt bei Verboten, Hochrisiko oder Art. 50), nicht für GPAI-*Modelle*. Für Open-Source-GPAI-Modelle ohne systemisches Risiko (< 10^25 FLOPs) entfallen zwar Dokumentation und Bevollmächtigter (Art. 53 Abs. 2, Art. 54 Abs. 6), Urheberrechts-Policy und Trainingsdaten-Zusammenfassung bleiben aber voll verbindlich — bei systemischem Risiko entfällt jede Open-Source-Ausnahme. Zugleich gelten GPAI-Pflichten ab `2. 8. 2025`, Kommissions-Bußgelder nach Art. 101 jedoch erst ein Jahr später ab `2. 8. 2026` (Art. 113 Abs. 3 Buchst. b), und vor dem 2. 8. 2025 veröffentlichte GPAI-Modelle haben Übergangsfrist bis `2. 8. 2027` (Art. 111 Abs. 3).
- **Wirkung & Begründung (AK-2):** Ursache ist eine mehrstufige Systemspaltung mit Übergangslücke (`K`). Sie hat die Wirkung `W2`, weil Open-Source-Entwickler je nach Qualifikation als Modell vs. System und je nach Veröffentlichungsdatum völlig unterschiedlichen Pflichten- und Durchsetzungsregimen unterliegen und GPAI-Pflichten 2025–2026 ohne Art.-101-Bußgeldsanktion bestanden.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Durchsetzungsbefugnisse der Kommission nach Art. 89–94 (Auskunft, Rückruf) gelten ab 2. 8. 2025, sodass kein vollständiges Vollzugsvakuum besteht; die Bußgeldlücke des Art. 101 ist zeitlich auf ein Jahr begrenzt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Alle genannten Ausnahmen, Gegenausnahmen und Stichtage sind direkt aus dem konsolidierten Verordnungstext im Lean-Kernel bewiesen.

<a id="eu-bef-020"></a>
### EU-BEF-020 — Null-Umsatz-Paradoxon bei KMU/Start-ups durch Minimum-Deckel (`min(Festbetrag, p% × 0 EUR)`)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 99 Abs. 6 und Abs. 6a i.V.m. Art. 99 Abs. 3–5
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/TransparenzUndSanktionen.lean` (`theorem art99_stufen_und_kmu_midcap_umkehr`, `theorem art99_kmu_nie_hoeher_als_grossunternehmen`)
- **Sachverhalt & Auslösefall (AK-3):** Während für Großunternehmen bei Verstößen nach Art. 99 Abs. 3–5 jeweils der *höhere* Betrag aus Festbetrag und Umsatzprozentsatz gilt (`max`), dreht Art. 99 Abs. 6 (und Abs. 6a für kleine Midcaps) die Regel für KMU einschließlich Start-ups auf den *niedrigeren* Betrag (`min`). Bei einem neu gegründeten KI-Start-up mit `0 EUR` Vorjahresumsatz ergibt die wörtliche Formel `min(35 Mio. EUR, 7 % × 0 EUR) = 0 EUR` — selbst bei schwersten Verstößen gegen verbotene Praktiken nach Art. 5.
- **Wirkung & Begründung (AK-2):** Ursache ist ein mathematischer Randfall-Cliff (`G`). Die Wirkung ist `W2`, weil nationale Behörden und Gerichte das Ergebnis wohl über den unionsrechtlichen Effektivitätsgrundsatz (Art. 99 Abs. 1: „wirksam, verhältnismäßig und abschreckend“) oder eine Unternehmensgruppen-Betrachtung (wirtschaftliche Einheit) korrigieren müssen, der Wortlaut jedoch erhebliche Rechtsunsicherheit und Umgehungsanreize über umsatzlose Zweckgesellschaften (SPVs) schafft.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der EuGH wendet im Kartell- und Datenschutzrecht regelmäßig den funktionalen Unternehmensbegriff („wirtschaftliche Einheit“ inkl. Muttergesellschaft) an; bei tatsächlich eigenständigen, noch umsatzlosen Start-ups löst aber auch der Konzernbegriff den Wortlaut-Nullwert nicht auf.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Minimum-Prinzip in Art. 99 Abs. 6/6a steht wörtlich in der Verordnung; das Lean-Modell bildet die gesetzliche Formel ohne künstlichen Mindestbetrag ab.

<a id="eu-bef-021"></a>
### EU-BEF-021 — 25-%-Erheblichkeitsschwelle nur im Erwägungsgrund und nationale Widerrufs-Öffnungsklausel

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 3 Nr. 2 UAbs. 2 Buchst. a, Art. 3 Nr. 5 UAbs. 2 i.V.m. ErwG 18 sowie Art. 12 Abs. 5 i.V.m. Art. 4
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Pauschalreise/BegriffeUndGeltung.lean` (`theorem erheblicher_anteil_lesarten_und_grenzen`), `EuLawLean/Pauschalreise/PreisUndRuecktritt.lean` (`theorem ruecktritt_und_widerruf_option_definition`)
- **Sachverhalt & Auslösefall (AK-3):** (1) Kombiniert ein Hotel eine Übernachtung mit einer touristischen Nebenleistung (z. B. Konzertkarte oder Skipass), hängt die Einstufung als Pauschalreise (oder VRL) davon ab, ob die Nebenleistung einen „erheblichen Anteil am Gesamtwert“ ausmacht — der konkrete Schwellenwert von `25 %` steht jedoch nur im rechtlich unverbindlichen Erwägungsgrund 18, nicht im verfügenden Teil des Art. 3. (2) Trotz Vollharmonisierung (Art. 4) erlaubt Art. 12 Abs. 5 den Mitgliedstaaten, bei außerhalb von Geschäftsräumen geschlossenen Pauschalreiseverträgen wahlweise ein 14-tägiges Widerrufsrecht einzuführen oder auszuschließen.
- **Wirkung & Begründung (AK-2):** Ursache sind ein unbestimmter Rechtsbegriff ohne kodifizierte Zahlengrenze sowie eine ausdrückliche Öffnungsklausel (`U`). Die Wirkung ist `W2`, weil identische Reisebündel (z. B. 24 % vs. 25 % Nebenleistung) bzw. Haustür-Reiseverträge je nach Mitgliedstaat unterschiedlich behandelt werden.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 18 dient dem EuGH und nationalen Gerichten als anerkannte Auslegungshilfe, bindet aber nicht starr wie ein Artikeltext. Bei Art. 12 Abs. 5 ist die nationale Divergenz vom Unionsgesetzgeber ausdrücklich gewollt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt ehrlich zwischen der strengen ErwG-18-Lesart (`≥ 25 %`) und der offenen Wortlaut-Lesart (`.offen`) sowie zwischen den mitgliedstaatlichen Optionen nach Art. 12 Abs. 5.

<a id="eu-bef-022"></a>
### EU-BEF-022 — Gleitende Stichtage, E-Commerce-Verkaufsverpackungs-Ausnahme und 3-Jahres-Pfandpuffer

- **Rechtsakt / CELEX:** Verpackungsverordnung / PPWR (EU) 2025/40 (`32025R0040`)
- **Normstelle:** Art. 6 Abs. 2–3, Art. 7 Abs. 1, Art. 24 Abs. 1 und 5 sowie Art. 50 Abs. 5 und 7
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PPWR/RecyclingUndStoffe.lean` (`theorem recycling_stichtage_und_ausnahmen`, `theorem rezyklat_schwellen_2030_und_2040`), `EuLawLean/PPWR/LeerraumUndFormate.lean` (`theorem leerraum_fuellmaterial_und_art10`), `EuLawLean/PPWR/WiederverwendungUndPfand.lean` (`theorem pfand_liter_abs5_und_drei_jahre`)
- **Sachverhalt & Auslösefall (AK-3):** Drei Schwellen- und Fristmechanismen eröffnen Verzögerungs- und Umgehungsspielräume: (1) Die zentralen Recyclingfähigkeits- und Rezyklatpflichten (Art. 6 Abs. 2–3, Art. 7 Abs. 1) gelten ab 2030/2035/2038 „oder 24/36 Monate nach Inkrafttreten der delegierten Rechtsakte/Durchführungsrechtsakte, **je nachdem, welcher Zeitpunkt der spätere ist**“ — Verzögerungen der Kommission verschieben die Pflichten automatisch nach hinten. (2) Vom 50-%-Leerraumlimit (Art. 24 Abs. 1) sind Verkaufsverpackungen ausgenommen, wenn sie selbst als E-Commerce-Verpackung dienen (Art. 24 Abs. 5 — dann greift nur die qualitative Minimierungspflicht des Art. 10). (3) Ein Mitgliedstaat, der die 80-%-Sammelquote für eine Pfand-Ausnahme (Art. 50 Abs. 5) unterschreitet, muss erst nach **drei aufeinanderfolgenden Kalenderjahren** unterhalb der Quote ein Pfandsystem einführen (Art. 50 Abs. 7).
- **Wirkung & Begründung (AK-2):** Ursache sind gestaffelte Frist- und Schwellenmechanismen (`G`). Sie haben die Wirkung `W2`, weil sie Übergangsrisiken, Anreize zur Verpackungs-Umdeklaration im E-Commerce und mehrjährige Verzögerungspuffer schaffen, ohne die Kernpflichten vollständig auszuhebeln.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei Art. 24 Abs. 5 bleibt Art. 10 Abs. 1 (Verpackungsminimierung) anwendbar (`leerraum_fuellmaterial_und_art10`); bei Art. 50 Abs. 7 greift nach dem dritten Fehljahr die zwingende Pfandpflicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die „späterer Zeitpunkt“-Kopplung, die E-Commerce-Ausnahme und die 3-Jahres-Regel unmittelbar aus dem Amtsblatttext ab; künftige Sekundärrechtsakte werden nicht vorweggenommen.

<a id="eu-bef-023"></a>
### EU-BEF-023 — Freiwilligkeit des Europäischen Reparaturformulars umgeht Kostenfreiheit und 30-Tage-Bindung

- **Rechtsakt / CELEX:** Richtlinie zur Förderung der Reparatur von Waren (EU) 2024/1799 (`32024L1799`)
- **Normstelle:** Art. 4 Abs. 1, 2, 3 und 5
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RechtAufReparatur/FormularUndPlattform.lean` (`theorem diagnose_gebuehr_grenzen`, `theorem formular_30_tage_grenze`)
- **Sachverhalt & Auslösefall (AK-3):** Das Europäische Formular für Reparaturinformationen nach Art. 4 ist ausdrücklich **freiwillig** (Art. 4 Abs. 1: „können … bereitstellen“). Nur wenn ein Reparaturbetrieb das Formular tatsächlich ausstellt, gelten die Unentgeltlichkeit des Formulars (Abs. 3, abgesehen von vorab bezifferten Diagnosekosten) sowie die 30-tägige Bindung an Preis und Bedingungen (Abs. 5). Lehnt ein Betrieb die Nutzung des Formulars ab, entfallen beide Schutzwirkungen.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Ausweichlücke durch Opt-in-Design (`L`). Die Wirkung ist `W2`, weil sie die Transparenz- und Preisbindungswirkung des Art. 4 von der freiwilligen Marktteilnahme der Werkstätten abhängig macht, die allgemeine vorvertragliche Informationspflicht aus der Verbraucherrechte-RL 2011/83/EU jedoch bestehen bleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die allgemeine Preisangaben- und Informationspflicht nach RL 2011/83/EU sowie die Hersteller-Reparaturpflicht nach Art. 5 (für Anhang-II-Waren) bleiben unberührt; eine Pflicht zur Ausgabe des Art.-4-Formulars lässt sich auch aus Art. 5 nicht ableiten.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Freiwilligkeit („können“) ist direkt im Wortlaut von Art. 4 Abs. 1 verankert und im Lean-Modell über `formularBereitgestellt` abgebildet.

<a id="eu-bef-024"></a>
### EU-BEF-024 — Restverweis auf gestrichenen Art. 19 Abs. 4 eIDAS in historischer Inkrafttretensnorm

- **Rechtsakt / CELEX:** eIDAS-VO (EU) Nr. 910/2014 konsolidiert (`02014R0910-20241018`) & NIS-2-RL (EU) 2022/2555 (`32022L2555`)
- **Normstelle:** eIDAS Art. 52 Abs. 2 Buchst. a i.V.m. NIS-2 Art. 42
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02014R0910-20241018.txt` (Art. 52 Abs. 2 Buchst. a), `sources/extracts/32022L2555.txt` (Art. 42)
- **Sachverhalt & Auslösefall (AK-3):** Art. 42 NIS-2 hat Art. 19 eIDAS mit Wirkung zum 18. 10. 2024 vollständig gestrichen. In der historischen Inkrafttretensvorschrift des Art. 52 Abs. 2 Buchst. a eIDAS blieb jedoch der Verweis auf „Artikel 19 Absatz 4“ unverändert stehen.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter bzw. ins Leere laufender Normverweis (`V`). Die Wirkung ist klar `W1` (**kein materielles Loophole**), weil Art. 52 Abs. 2 Buchst. a lediglich den historischen Geltungsbeginn (17. 9. 2014) regelte und nach Streichung von Art. 19 keinerlei materielle Rechtsfolge mehr entfaltet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die materiellen Übergangs- und Friktionsfragen der Streichung von Art. 19 betreffen nicht Art. 52, sondern das Verhältnis zu Art. 19a / Art. 24 Abs. 2 Buchst. fb / NIS-2 Art. 23 und sind separat in [`EU-BEF-008`](#eu-bef-008) erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein redaktioneller Befund im konsolidierten Primärtext (`B2`); Art. 52 ist im Lean-Modell bewusst nicht als aktive Pflichtnorm modelliert.

<a id="eu-bef-025"></a>
### EU-BEF-025 — Veraltete Verweise auf aufgehobene RL 90/314/EWG — durch Art. 29 RL (EU) 2015/2302 aufgefangen

- **Rechtsakt / CELEX:** Fluggastrechte-VO (`32004R0261`), Bus-Fahrgastrechte-VO (`32011R0181`), Schiffs-Fahrgastrechte-VO (`32010R1177`) & Pauschalreiserichtlinie (`32015L2302`)
- **Normstelle:** VO 261 Art. 3 Abs. 6, Art. 8 Abs. 2; VO 181 Art. 2 Abs. 8, Art. 3 Buchst. i; VO 1177 Art. 3 Buchst. q, Art. 21 i.V.m. RL (EU) 2015/2302 Art. 29 UAbs. 2
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32004R0261.txt` (Art. 3 Abs. 6, Art. 8 Abs. 2), `sources/extracts/32011R0181.txt` (Art. 2 Abs. 8, Art. 3 Buchst. i), `sources/extracts/32010R1177.txt` (Art. 3 Buchst. q, Art. 21), `sources/extracts/32015L2302.txt` (Art. 29)
- **Sachverhalt & Auslösefall (AK-3):** Alle drei älteren Fahrgastrechte-Verordnungen (Flug, Bus, Schiff) verweisen im unveränderten Amtsblatttext weiterhin auf die seit dem 1. 7. 2018 aufgehobene Pauschalreiserichtlinie `90/314/EWG` (etwa für den Ausschluss doppelter Erstattung bei Pauschalreisen in Art. 8 Abs. 2 VO 261/2004 oder die Reiseveranstalter-Definition in Art. 3 Buchst. i VO 181/2011).
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Richtlinienverweis (`V`). Die Wirkung ist eindeutig `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 29 UAbs. 2 RL (EU) 2015/2302 eine ausdrückliche gesetzliche Umleitungsnorm enthält: „Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der Entsprechungstabelle in Anhang II zu lesen.“ (Ebenso ist der Verweis auf VO (EWG) Nr. 2407/92 in Art. 2 Buchst. c VO 261/2004 durch Art. 27 VO (EG) Nr. 1008/2008 umgeleitet.)
- **Gegenregel- & EuGH-Prüfung (AK-4):** Gerade die Prüfung auf Auffang- und Umleitungsnormen (`AK-2`/`AK-4`) verhindert hier ein Schein-Loophole: Der EuGH wendet Art. 8 Abs. 2 VO 261/2004 nahtlos über die Umleitung auf die RL (EU) 2015/2302 an (vgl. *Aegean Airlines*, C-163/18).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Beispiel demonstriert den Kern der Achsen-Trennung (`V` ≠ automatisch Loophole): Der veraltete Textbefund ist real, wird aber unionsrechtlich vollständig aufgefangen.

<a id="eu-bef-026"></a>
### EU-BEF-026 — Veralteter Verweis auf aufgehobene Kfz-Rahmenrichtlinie 2007/46/EG — rechtlich umgeleitet

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 3 Nr. 1 Buchst. c
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32015L2302.txt` (Art. 3 Nr. 1 Buchst. c)
- **Sachverhalt & Auslösefall (AK-3):** Bei der Definition der „Reiseleistung“ (Autovermietung) verweist Art. 3 Nr. 1 Buchst. c RL (EU) 2015/2302 auf Kraftfahrzeuge im Sinne von Art. 3 Nr. 11 der Richtlinie `2007/46/EG`. Diese Richtlinie wurde mit Wirkung zum 1. 9. 2020 durch die Verordnung (EU) 2018/858 aufgehoben.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Verweis (`V`). Die Wirkung ist `W1` (**kein materielles Loophole**), weil Art. 88 Satz 2 VO (EU) 2018/858 ausdrücklich anordnet, dass Bezugnahmen auf die aufgehobene Richtlinie 2007/46/EG als Bezugnahmen auf die VO (EU) 2018/858 gelten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die gesetzliche Umleitungsnorm in Art. 88 Satz 2 VO (EU) 2018/858 (inkl. Entsprechungstabelle in Anhang XI) neutralisiert den Verweis vollständig; Mietwagen bleiben lückenlos als Reiseleistung erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Reiner Textverweis-Befund im Primärtext (`B2`), im Lean-Modell über den abstrakten Reiseleistungstyp `autovermietung` abgebildet.

<a id="eu-bef-027"></a>
### EU-BEF-027 — Veralteter Verweis auf aufgehobene Datenschutz-RL 95/46/EG — durch Art. 94 Abs. 2 DSGVO aufgefangen

- **Rechtsakt / CELEX:** Umweltinformations-RL 2003/4/EG (`32003L0004`)
- **Normstelle:** Art. 4 Abs. 2 UAbs. 3 (i.V.m. Art. 4 Abs. 2 Buchst. f)
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32003L0004.txt` (Art. 4 Abs. 2 UAbs. 3)
- **Sachverhalt & Auslösefall (AK-3):** Für den Schutz personenbezogener Daten als Ablehnungsgrund bei Umweltinformationsanträgen verweist Art. 4 Abs. 2 UAbs. 3 RL 2003/4/EG weiterhin auf die seit dem 25. 5. 2018 aufgehobene Datenschutzrichtlinie `95/46/EG`.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Richtlinienverweis (`V`). Die Wirkung ist `W1` (**kein materielles Loophole**), weil Art. 94 Abs. 2 DSGVO (VO (EU) 2016/679) ausdrücklich bestimmt, dass Verweise auf die aufgehobene Richtlinie 95/46/EG als Verweise auf die DSGVO gelten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Durch Art. 94 Abs. 2 DSGVO greift nahtlos das aktuelle Datenschutzrecht (inkl. Art. 86 DSGVO für den Ausgleich mit dem amtlichen Zugang zu Dokumenten); ein materieller Schutzverlust tritt nicht ein.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein redaktioneller Verweisbefund im Primärtext (`B2`); im Lean-Modell wird der Ablehnungsgrund `personenbezogeneDaten` unabhängig vom Verweis auf die alte Richtlinie geprüft.
