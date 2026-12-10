# Register juristisch-formaler Befunde & Loopholes (`eu-law-lean`)

Dieses Register dokumentiert verifizierte Regelungslücken, Normkollisionen, Sprachfassungsabweichungen, Schwellensprünge und rechtlich aufgefangene Verweise über **alle 15 aktuell auf `main` formalisierten EU-Rechtsakte** (inkl. NIS-2-Verknüpfung).

Grundlage sind das 3-Achsen-Klassifizierungssystem und die sechs verbindlichen Abnahmekriterien (`AK-1` bis `AK-6`) in [`docs/BEFUNDE_KRITERIEN.md`](docs/BEFUNDE_KRITERIEN.md). Alle Einträge werden automatisch über `python3 tools/check_befunde.py` gegen `sources/manifest.json`, `sources/extracts/`, `README.md` und die Lean-Beweise unter `EuLawLean/` geprüft.

> **Kurzlegende** ([vollständige Definitionen in `docs/BEFUNDE_KRITERIEN.md`](docs/BEFUNDE_KRITERIEN.md)):
> - **Typ (Ursache):** `L` Regelungs-/Schutzlücke (*Loophole*) · `K` Normkollision/Systembruch · `V` Veralteter/fehlerhafter Verweis · `S` Sprachfassungs-/Berichtigungsabweichung · `G` Schwellensprung/*Cliff* · `U` Unbestimmter Rechtsbegriff / Umsetzungsgefälle / EuGH-Abweichung
> - **Wirkung (Schweregrad):** `W4` Planwidrige kritische Lücke ohne Auffangregel, systematisch nutzbar · `W3` Planwidrige Lücke/Divergenz im angewandten Recht oder gezielt durch Adressatengestaltung ausschaltbare Schutzregel · `W2` Bewusste Regelungsentscheidung, Auslegungs-, Abwägungs-, Umsetzungs-, Sekundärrechts- oder Transparenzrisiko · `W1` Durch Auffang-/Umleitungsnorm neutralisiert oder gegenstandslos (**kein materielles Loophole**)
> - **Nachweis:** `B1` Im Lean-Kernel bewiesen · `B2` Gegen Primärtext in `sources/extracts/` belegt (`B3`-Prüfkandidaten werden hier nicht aufgenommen)

**Aktueller Stand:** 49 verifizierte Befunde (`W4`: 0 · `W3`: 3 · `W2`: 39 · `W1`: 7 | `B1`: 42 · `B2`: 7).

---

## Übersichtsmatrix

| ID | Rechtsakt / CELEX | Normstelle | Typ | Wirkung | Nachweis | Kurztitel |
| --- | --- | --- | --- | --- | --- | --- |
| [EU-BEF-001](#eu-bef-001) | Bahnfahrgastrechte-VO (`32021R0782`) | Art. 12 Abs. 5 i.V.m. Abs. 1, 3–4, 6 | `L` | `W3` | `B1` | Einseitige Haftungsbefreiung bei getrennten Fahrkarten durch Vorab-Hinweis |
| [EU-BEF-002](#eu-bef-002) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 111 Abs. 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. c | `L` | `W3` | `B2` | Unbefristeter Bestandsschutz privater Bestands-Hochrisiko-KI ohne Enddatum |
| [EU-BEF-003](#eu-bef-003) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b und Art. 19 Abs. 1, 3 | `L` | `W3` | `B1` | Click-through-Herabstufung zur VRL kappt Insolvenzschutz für Drittleister |
| [EU-BEF-004](#eu-bef-004) | Bahnfahrgastrechte-VO (`32021R0782`) | Art. 18 Abs. 3 UAbs. 2 i.V.m. Abs. 2, Abs. 3 UAbs. 3 und Art. 20 Abs. 2 Buchst. b, Abs. 3 | `L` | `W2` | `B1` | 100-Minuten-Selbsthilferecht erfasst nur öffentliche Bahn-/Busdienste (kein Taxi) und hat Fristgrenz-Lesarten |
| [EU-BEF-005](#eu-bef-005) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 2 Abs. 1–2 i.V.m. Art. 10 Abs. 5, Art. 12–14 und Kap. IV (Art. 19–23) | `G` | `W2` | `B1` | 250-km-Wegstreckenschwelle kappt Kapitel IV, Art. 10 Abs. 5 und PRM-Hilfe nach Art. 12–14 |
| [EU-BEF-006](#eu-bef-006) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 19 Abs. 1 und Abs. 4 | `U` | `W2` | `B1` | Offene Rechtslage bei Überbuchung ab Bushaltestelle (Art. 19 Abs. 1 vs. Abs. 4) |
| [EU-BEF-007](#eu-bef-007) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 19 Abs. 2, 4, Art. 21 und Art. 23 Abs. 1–2 | `L` | `W2` | `B1` | Bushaltestellen-Ausschluss bei Betreuung (Art. 21) und offene Reichweite der 50-%-Sanktion (Art. 19 Abs. 2) |
| [EU-BEF-008](#eu-bef-008) | Data Act (`02023R2854-20231222`) | Art. 7 Abs. 1 UAbs. 2 i.V.m. UAbs. 1 | `U` | `W2` | `B1` | Mehrdeutiges „Das Gleiche gilt“ für mittlere Unternehmen (Verbund-/Unterauftrags-Rückausnahmen und Dienste-Ausschluss) |
| [EU-BEF-009](#eu-bef-009) | Data Act (`02023R2854-20231222`) | Art. 29 Abs. 2 i.V.m. Art. 50 UAbs. 2 | `K` | `W2` | `B1` | 20-monatiger Normkonflikt beim Start der Cloud-Wechselentgelt-Deckelung (11. 1. 2024 vs. 12. 9. 2025) |
| [EU-BEF-010](#eu-bef-010) | Data Act (`02023R2854-20231222`) | Art. 50 UAbs. 4–6 i.V.m. Art. 8 Abs. 1 | `G` | `W2` | `B1` | Gespaltener Geltungsbeginn für Kapitel III (Art. 5 vs. sonstiges Recht) und Altvertrags-Klippen in Kapitel IV |
| [EU-BEF-011](#eu-bef-011) | Data Act (`02023R2854-20231222`, `32023R2854`) | Art. 13 Abs. 5 i.V.m. ErwG 62 | `S` | `W2` | `B1` | Amtssprachen-Divergenz bei der grauen Klauselliste DE („gilt als missbräuchlich“) vs. EN (`presumed to be unfair`) |
| [EU-BEF-012](#eu-bef-012) | DMA (`32022R1925`) | Art. 2 Nr. 2 Buchst. j i.V.m. Art. 3 Abs. 1–2, 8 und Art. 19 | `L` | `W2` | `B1` | Reine AdTech-/Online-Werbedienste sind mangels Kopplungsdienst nicht als Torwächter benennbar |
| [EU-BEF-013](#eu-bef-013) | DMA (`32022R1925`) | Art. 3 Abs. 2 Buchst. a i.V.m. ErwG 17 | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit bei der 3-Mitgliedstaaten-Schwelle in Art. 3 Abs. 2 Buchst. a |
| [EU-BEF-014](#eu-bef-014) | DMA (`32022R1925`) | Art. 7 Abs. 2 Buchst. a i.V.m. Art. 3 Abs. 10 und Art. 7 Abs. 4 | `U` | `W2` | `B1` | Unklarer Fälligkeitsbeginn der Messenger-Interoperabilität (sofort vs. nach 6-Monats-Frist) |
| [EU-BEF-015](#eu-bef-015) | DMA (`32022R1925`) | Art. 18 Abs. 3 i.V.m. ErwG 75 | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit bei Zählung von 3 Nichteinhaltungsbeschlüssen über Dienste hinweg |
| [EU-BEF-016](#eu-bef-016) | DSA (`32022R2065`) | Art. 15 Abs. 2, Art. 19 Abs. 1 UAbs. 2, Art. 24 Abs. 2 und Art. 29 Abs. 1 UAbs. 2 | `K` | `W2` | `B1` | KMU-Asymmetrien bei fehlender 12-Monats-Frist (Art. 15 Abs. 2) und kleinen Suchmaschinen (Art. 24 Abs. 2) |
| [EU-BEF-017](#eu-bef-017) | DSA (`32022R2065`) | Art. 33 Abs. 1, 4, 5 und 6 UAbs. 2 | `G` | `W2` | `B1` | Konstitutive VLOP-/VLOSE-Benennung mit 4-Monats-Verzug und Textspannung bei Schwellenabfall |
| [EU-BEF-018](#eu-bef-018) | DSA (`32022R2065`) | Art. 76 Abs. 1 im Vergleich zu Art. 52 Abs. 4 | `U` | `W2` | `B1` | Doppeldeutige Zwangsgeld-Obergrenze in Art. 76 Abs. 1 (Tages- vs. Jahresumsatz pro Tag) |
| [EU-BEF-019](#eu-bef-019) | DSGVO (`02016R0679-20160504`) | Art. 83 Abs. 3 i.V.m. Abs. 4–6 | `U` | `W2` | `B1` | Mehrdeutiges Konkurrenz-Deckelungsprinzip (Gesamtrahmen vs. konkrete Einzelbuße) in Art. 83 Abs. 3 |
| [EU-BEF-020](#eu-bef-020) | eIDAS-VO / NIS-2-RL (`02014R0910-20241018`, `32022L2555`) | eIDAS Art. 24 Abs. 2 Buchst. fb vs. Art. 19a Abs. 1 Buchst. b; NIS-2 Art. 23 Abs. 4 UAbs. 2, Art. 42 | `K` | `W2` | `B1` | Gespaltene 24h-Meldeuhr (Vorfall vs. Kenntnis) zwischen QTSP, nichtqualifizierten Anbietern und NIS-2 |
| [EU-BEF-021](#eu-bef-021) | Fluggastrechte-VO (`32004R0261`) | Art. 5 Abs. 1 Buchst. c Ziff. ii und iii | `S` | `W2` | `B1` | Amtssprachen-Divergenz DE (`≤ 240`/`120` Min.) vs. EN/FR (`< 240`/`120` Min.) an der Grenzminute |
| [EU-BEF-022](#eu-bef-022) | Fluggastrechte-VO (`32004R0261`) | Art. 6 Abs. 1 i.V.m. Art. 7 | `U` | `W2` | `B1` | Transparenzbruch zwischen Verordnungswortlaut (kein Art. 7 bei Verspätung) und EuGH-*Sturgeon* |
| [EU-BEF-023](#eu-bef-023) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 2 Abs. 12 vs. Art. 53 Abs. 2 und Art. 54 Abs. 6 | `K` | `W2` | `B1` | Asymmetrische Open-Source-Spaltung zwischen KI-Systemen und GPAI-Modellen |
| [EU-BEF-024](#eu-bef-024) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 5 Abs. 2 UAbs. 2, Abs. 3 UAbs. 1 Satz 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. a, c | `K` | `W2` | `B1` | Zeitlicher Verweisbruch bei Echtzeit-Biometrie (Art. 5 ab 2025 vs. Art. 49/27 erst 2026/2027) |
| [EU-BEF-025](#eu-bef-025) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 6 Abs. 3 UAbs. 1–3 und Abs. 4 i.V.m. Anhang III | `U` | `W2` | `B1` | Auslegungsdivergenz bei der Hochrisiko-Selbsteinstufungsausnahme nach Art. 6 Abs. 3 |
| [EU-BEF-026](#eu-bef-026) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 88–94, Art. 101 Abs. 1, Art. 111 Abs. 3 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. b | `K` | `W2` | `B1` | Einjährige Bußgeld- und Vollzugslücke bei GPAI-Pflichten (2025/2026) |
| [EU-BEF-027](#eu-bef-027) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 99 Abs. 6 und Abs. 6a i.V.m. Art. 99 Abs. 3–5 | `U` | `W2` | `B1` | Ungeklärter Null-Umsatz-Grenzfall bei KMU- und Midcap-Bußgelddeckeln (`min(Festbetrag, p % × 0)`) |
| [EU-BEF-028](#eu-bef-028) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 2 UAbs. 2 Buchst. a und Art. 3 Nr. 5 UAbs. 2 i.V.m. ErwG 18 | `U` | `W2` | `B1` | 25-%-Erheblichkeitsschwelle für andere touristische Leistungen steht nur im Erwägungsgrund |
| [EU-BEF-029](#eu-bef-029) | Pauschalreiserichtlinie (`32015L2302`) | Art. 12 Abs. 5 i.V.m. Art. 4 | `U` | `W2` | `B1` | Mitgliedstaatliche Widerrufs-Öffnungsklausel bei Außergeschäftsraumverträgen trotz Vollharmonisierung |
| [EU-BEF-030](#eu-bef-030) | Recht auf Reparatur (`32024L1799`) | Art. 1 Abs. 3 i.V.m. Art. 3, Art. 5 Abs. 1, 9, Art. 6 und Anhang II | `L` | `W2` | `B1` | Ökodesign-gebundener 10-Kategorien-Katalog in Anhang II klammert übrige Alltagswaren aus |
| [EU-BEF-031](#eu-bef-031) | Recht auf Reparatur (`32024L1799`) | Art. 4 Abs. 1, 2, 3 und 5 | `L` | `W2` | `B1` | Opt-in-Ausgestaltung des Europäischen Reparaturformulars macht Kostenfreiheit und 30-Tage-Bindung freiwillig |
| [EU-BEF-032](#eu-bef-032) | Rom-II-VO (`32007R0864`) | Art. 1 Abs. 2 Buchst. g i.V.m. Art. 30 Abs. 2 | `L` | `W2` | `B1` | Persönlichkeitsrechte und Verleumdung bleiben seit 2007 trotz Prüfauftrag vollständig vom Kollisionsrecht ausgeschlossen |
| [EU-BEF-033](#eu-bef-033) | Rom-II-VO (`32007R0864`) | Art. 5 Abs. 1 | `U` | `W2` | `B1` | Dreifach negative Produkthaftungskaskade lässt Auffangstatut im Wortlaut offen |
| [EU-BEF-034](#eu-bef-034) | Rom-II-VO (`32007R0864`) | Art. 6 Abs. 4 i.V.m. Art. 6 Abs. 2 | `U` | `W2` | `B1` | Pauschale Rechtswahlsperre des Art. 6 Abs. 4 kollidiert bei bilateralem unlauterem Wettbewerb mit Art. 6 Abs. 2 |
| [EU-BEF-035](#eu-bef-035) | Rom-II-VO (`32007R0864`) | Art. 14 Abs. 3 i.V.m. Art. 1 Abs. 4 | `K` | `W2` | `B1` | Dänemark-Spaltung in der Unionsrechts-Schranke des Art. 14 Abs. 3 mangels Sonderklausel in Art. 1 Abs. 4 |
| [EU-BEF-036](#eu-bef-036) | Rom-II-VO (`32007R0864`) | Art. 31 i.V.m. Art. 32 | `K` | `W2` | `B1` | Wortlautkonflikt zwischen Inkrafttreten (Art. 31) und Geltungsbeginn (Art. 32) erst durch EuGH-Homawoo aufgelöst |
| [EU-BEF-037](#eu-bef-037) | Schiffs-Fahrgastrechte-VO (`32010R1177`) | Art. 2 Abs. 2 Buchst. c i.V.m. Art. 3 Buchst. f und t | `U` | `W2` | `B1` | Offene Einordnung von Freizeitfahrten mit 1–2 Übernachtungen an Bord |
| [EU-BEF-038](#eu-bef-038) | Schiffs-Fahrgastrechte-VO (`32010R1177`) | Art. 2 Abs. 2 Buchst. d | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit der 36-Fahrgast-Grenze bei Schiffen ohne Maschinenantrieb |
| [EU-BEF-039](#eu-bef-039) | Schiffs-Fahrgastrechte-VO (`32010R1177`) | Art. 17 Abs. 1–2 und Art. 19 Abs. 2 | `L` | `W2` | `B1` | Hafen-ohne-Terminal-Ausschluss bei Hilfeleistung und fehlender EU-Mindestsatz für Zeitfahrkarten |
| [EU-BEF-040](#eu-bef-040) | Umweltinformations-RL (`32003L0004`) | Art. 4 Abs. 2 UAbs. 2 Satz 3 i.V.m. Art. 4 Abs. 1 und Abs. 2 Buchst. b, c, e | `L` | `W2` | `B1` | Emissionsklausel sperrt geistiges Eigentum, Rechtspflege und Abs.-1-Gründe nicht automatisch |
| [EU-BEF-041](#eu-bef-041) | Verpackungsverordnung / PPWR (`32025R0040`) | Art. 6 Abs. 2–3, Art. 7 Abs. 1 und Art. 24 Abs. 1, 5 | `G` | `W2` | `B1` | Gleitende Stichtage über Sekundärrechtsakte und E-Commerce-Ausnahme vom 50-%-Leerraumlimit |
| [EU-BEF-042](#eu-bef-042) | Verpackungsverordnung / PPWR (`32025R0040`) | Art. 50 Abs. 5 und Abs. 7 | `G` | `W2` | `B1` | Mehrjähriger Pfandausnahme-Puffer bei Unterschreiten der 90-%-Sammelquote |
| [EU-BEF-043](#eu-bef-043) | DSA (`32022R2065`) | Art. 15 Abs. 2 i.V.m. Art. 42 Abs. 1 | `K` | `W1` | `B1` | Auslassung von VLOSE in Art. 15 Abs. 2 — durch Art. 42 Abs. 1 rechtlich aufgefangen |
| [EU-BEF-044](#eu-bef-044) | DSGVO (`02016R0679-20160504`) | Art. 2 Abs. 3 | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene VO (EG) Nr. 45/2001 — durch Art. 99 VO (EU) 2018/1725 aufgefangen |
| [EU-BEF-045](#eu-bef-045) | DSGVO (`02016R0679-20160504`, `32016R0679`) | Art. 15 Abs. 4, Art. 20 Abs. 4 und Art. 83 Abs. 1 | `S` | `W1` | `B2` | Verweis- und Redaktionsfehler der Erstfassung ABl. L 119/1 durch Berichtigung ABl. L 127/2 (C2) korrigiert |
| [EU-BEF-046](#eu-bef-046) | eIDAS-VO / NIS-2-RL (`02014R0910-20241018`, `32022L2555`) | eIDAS Art. 52 Abs. 2 Buchst. a i.V.m. NIS-2 Art. 42 | `V` | `W1` | `B2` | Restverweis auf gestrichenen Art. 19 Abs. 4 eIDAS in historischer Inkrafttretensnorm |
| [EU-BEF-047](#eu-bef-047) | Fluggastrechte-VO / Bus / Schiff (`32004R0261`, `32010R1177`, `32011R0181`, `32015L2302`) | VO 261 Art. 2 Buchst. d–e, Art. 3 Abs. 6, Art. 8 Abs. 2; VO 181 Art. 2 Abs. 8, Art. 3 Buchst. i; VO 1177 Art. 3 Buchst. q, Art. 21 i.V.m. RL 2015/2302 Art. 29 | `V` | `W1` | `B2` | Veraltete Verweise auf aufgehobene RL 90/314/EWG — durch Art. 29 RL (EU) 2015/2302 aufgefangen |
| [EU-BEF-048](#eu-bef-048) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 1 Buchst. c | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene Kfz-Rahmenrichtlinie 2007/46/EG — rechtlich umgeleitet |
| [EU-BEF-049](#eu-bef-049) | Umweltinformations-RL / Rom-II-VO / DSGVO (`32003L0004`, `32007R0864`, `02016R0679-20160504`) | RL 2003/4 Art. 4 Abs. 2 UAbs. 3 i.V.m. Buchst. f; Rom II Art. 30 Abs. 2; DSGVO Art. 94 Abs. 2 | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene Datenschutz-RL 95/46/EG — durch Art. 94 Abs. 2 DSGVO aufgefangen |
---

## Befundkarten

<a id="eu-bef-001"></a>
### EU-BEF-001 — Einseitige Haftungsbefreiung bei getrennten Fahrkarten durch Vorab-Hinweis

- **Rechtsakt / CELEX:** Bahnfahrgastrechte-VO (EU) 2021/782 (`32021R0782`)
- **Normstelle:** Art. 12 Abs. 5 i.V.m. Art. 12 Abs. 1, 3, 4 und 6
- **Fassung / Stand:** ABl. L 172 vom 17. 5. 2021 (`32021R0782`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Bahn/GeltungUndDurchgang.lean` (`theorem durchgangsfahrkarte_haftung_und_fristen`, `theorem verkaeufer_ohne_eigene_initiative_nie_haftung_art12`)
- **Sachverhalt & Auslösefall (AK-3):** Kauft ein Fahrgast in einer einzigen geschäftlichen Transaktion eine grenzüberschreitende Bahnverbindung über getrennte Eisenbahnunternehmen und gibt das Eisenbahnunternehmen, der Fahrkartenverkäufer oder der Reiseveranstalter vor dem Kauf auf den Fahrkarten, einer anderen Unterlage oder in einem zur späteren Wiedergabe geeigneten elektronischen Format an, dass die Fahrkarten getrennte Beförderungsverträge darstellen (Art. 12 Abs. 5), entfallen die Durchgangshaftungsansprüche nach Art. 12 Abs. 3 (Haftung des Eisenbahnunternehmens nach Art. 18–20 für die Gesamtreise) und Abs. 4 (Erstattung des Gesamtbetrags zuzüglich 75 % Entschädigung durch Fahrkartenverkäufer oder Reiseveranstalter) vollständig. Dasselbe gilt für Fahrkartenverkäufer und Reiseveranstalter nach Abs. 4 bereits dann, wenn sie die Fahrkarten nicht auf eigene Initiative kombiniert haben (`verkaeufer_ohne_eigene_initiative_nie_haftung_art12`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Haftungslücke bei Mehr-Betreiber-Ketten (`L`). Obwohl der Unionsgesetzgeber das Hinweis-Opt-out in Art. 12 Abs. 5 bewusst eröffnet hat (kein `W4`), erreicht der Befund `W3`, weil Normadressaten die Anschlusshaftung nach Abs. 3–4 durch bloße standardisierte Checkout-Hinweise einseitig und gezielt ausschalten können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Kompromissregelung des Gesetzgebers (Art. 12 Abs. 5 und 6). Wichtige Gegenregeln: (1) Art. 12 Abs. 5 schließt ausschließlich die Haftungsansprüche nach den Absätzen 3 und 4 aus; die Pflicht aus Art. 12 Abs. 1 — wonach ein einzelnes Eisenbahnunternehmen (inkl. 100-%-Tochtergesellschaften nach Abs. 1 UAbs. 2) für Fern- und Regionalverkehr Durchgangsfahrkarten anzubieten hat und andere Unternehmen alle zumutbaren Anstrengungen unternehmen — bleibt unberührt. (2) Die Teilvertragsrechte nach Art. 18 bis 20 für den jeweils verspäteten oder ausgefallenen Einzelbeförderungsvertrag bleiben bestehen. (3) Die Beweislast für die rechtzeitige Information trägt nach Art. 12 Abs. 6 das verkaufende Unternehmen; fehlt der Nachweis, greift die Rückfallhaftung nach Abs. 3–4. (4) Nach Art. 2 Abs. 6 Buchst. a i.V.m. Abs. 8 UAbs. 2–3 können Mitgliedstaaten Stadt- und Vorortverkehr (inkl. Art. 12) sowie bis zum 7. 6. 2028 den Regionalverkehr (von Art. 12 Abs. 1) ausnehmen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Hinweis-Opt-out und die Beschränkung auf eigene Initiative in Abs. 4–5 sind unmittelbar im Unionsrecht angelegt; das Lean-Modell bildet die gesetzliche Beweislast (`verkaeuferHatInformiert`) exakt ab, ohne nationales AGB- oder Schadensersatzrecht (Abs. 4 UAbs. 2) hinzuzufügen.

<a id="eu-bef-002"></a>
### EU-BEF-002 — Unbefristeter Bestandsschutz privater Bestands-Hochrisiko-KI ohne Enddatum

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 111 Abs. 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. c
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W3` | `B2`
- **Quellenbeleg:** `sources/extracts/02024R1689-20260727.txt` (Art. 111 Abs. 2, Art. 113 Abs. 2 und Abs. 3 Buchst. c)
- **Externe Belege:** ErwG 177 der ursprünglichen Amtsblattfassung VO (EU) 2024/1689, ABl. L 2024/1689 vom 12. 7. 2024, ELI `http://data.europa.eu/eli/reg/2024/1689/oj` (in der konsolidierten Fassung `02024R1689-20260727.txt` nicht enthalten; stellt das Konzept der erheblichen Veränderung in der Konzeption der wesentlichen Veränderung i.S.v. Art. 3 Nr. 23 nahe)
- **Sachverhalt & Auslösefall (AK-3):** Art. 111 Abs. 2 Satz 1 knüpft den Bestandsschutz an ein Inverkehrbringen oder eine Inbetriebnahme „vor dem Beginn der Anwendung des Kapitels III gemäß Artikel 113“. Da Art. 113 den Anwendungsbeginn von Kapitel III nach Abschnitten aufspaltet (Kapitel III Abschnitt 4 gilt nach Buchst. b seit 2. 8. 2025, Abschnitt 5 ab 2. 8. 2026 nach Abs. 2, Abschnitte 1 bis 3 erst ab 2. 12. 2027 für Anhang-III-Systeme nach Buchst. c Ziff. i bzw. ab 2. 8. 2028 für Anhang-I-Systeme nach Buchst. c Ziff. ii), ist bereits der genaue Stichtag auslegungsbedürftig. Unter der auf den materiellen Geltungsbeginn der Hochrisiko-Pflichten abstellenden Lesart bringt ein privater Anbieter ein Anhang-III-Hochrisiko-KI-System am 1. 12. 2027 (einen Tag vor dem 2. 12. 2027) in Verkehr und fällt dauerhaft unter den Bestandsschutz, solange das System danach nicht „in ihrer Konzeption erheblich verändert“ wird. Für behördlich verwendete Hochrisiko-KI-Systeme setzt Art. 111 Abs. 2 Satz 2 dagegen eine harte Endfrist bis zum 2. 8. 2030.
- **Wirkung & Begründung (AK-2):** Ursache ist eine unbefristete Übergangs- und Schutzlücke (`L`). Weil der Unionsgesetzgeber den Bestandsschutz privater Altsysteme bewusst gegenüber der 2030-Frist für Behörden (Satz 2), IT-Großsysteme (Abs. 1: 31. 12. 2030) und GPAI-Modelle (Abs. 3: 2. 8. 2027) abgegrenzt hat, liegt kein planwidriges `W4` vor. Der Befund erreicht dennoch `W3`, weil private Anbieter die Hochrisiko-Pflichten durch gezieltes Einfrieren der Systemkonzeption dauerhaft ohne gesetzliches Enddatum ausschalten können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Übergangsentscheidung (Art. 111 Abs. 2 Satz 1 vs. Satz 2). Gegenregeln: (1) Verbotene KI-Praktiken nach Art. 5 gelten nach dem ausdrücklichen Vorbehalt „Unbeschadet der Anwendung des Artikels 5 gemäß Artikel 113 Absatz 3 Buchstabe a“ stets weiter, ebenso sektorales Unionsrecht (z. B. Art. 22 DSGVO). (2) Nach ErwG 177 der ursprünglichen Amtsblattfassung (siehe `Externe Belege`) soll eine erhebliche Veränderung in der Konzeption entsprechend dem Begriff der wesentlichen Veränderung verstanden werden, was tiefgreifende Modell- oder Zweckänderungen erfasst. Ohne solche Konzeptionsänderung besteht für private Bestandsmodelle jedoch keine unionsrechtliche Auffangfrist.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell in `EuLawLean/AIAct/HochrisikoUndGPAI.lean` formalisiert Art. 111 Abs. 3 (GPAI), nicht aber Art. 111 Abs. 2; der Befund ist daher ehrlich als `B2` gegen `sources/extracts/02024R1689-20260727.txt` belegt.

<a id="eu-bef-003"></a>
### EU-BEF-003 — Click-through-Herabstufung zur VRL kappt Insolvenzschutz für Drittleister

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b und Art. 19 Abs. 1, 3
- **Fassung / Stand:** ABl. L 326 vom 11. 12. 2015 (`32015L2302`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Pauschalreise/BegriffeUndGeltung.lean` (`theorem clickThrough_und_vrl_grenzen`), `EuLawLean/Pauschalreise/GewaehrleistungUndInsolvenz.lean` (`theorem insolvenzschutz_vrl_falle_und_art23_definition`, `theorem vrl_ohne_info_loest_pauschalreiseregeln_aus`)
- **Sachverhalt & Auslösefall (AK-3):** Vermittelt ein Flugportal binnen 24 Stunden nach Bestätigung der ersten Buchung gezielt ein Hotel bei einem zweiten Unternehmer, übermittelt aber nur 2 statt aller 3 kumulativ geforderten Datenfelder — Name, Zahlungsdaten und E-Mail-Adresse (z. B. ohne Weiterleitung der Zahlungsdaten) —, entsteht keine Click-through-Pauschalreise nach Art. 3 Nr. 2 Buchst. b Ziff. v, sondern lediglich eine verbundene Reiseleistung (VRL, Art. 3 Nr. 5 Buchst. b). Der VRL-Insolvenzschutz nach Art. 19 Abs. 1 deckt ausschließlich Zahlungen ab, die der Vermittler selbst vom Reisenden erhalten hat — nicht aber Zahlungen an den zweiten Leistungserbringer (oder bei direkter Zahlung an eine insolvente Fluggesellschaft oder Hotelkette).
- **Wirkung & Begründung (AK-2):** Ursache ist eine leicht gestaltbare Abgrenzungs- und Schutzlücke (`L`). Obwohl der Gesetzgeber die Grenzziehung zwischen Click-through-Pauschalreise und VRL bewusst am 3-Datenfelder-Kriterium festgemacht hat, erreicht der Befund `W3`, weil Buchungsportale den vollen Pauschalreise-Insolvenzschutz (Art. 17) und die Gesamtverantwortung (Art. 13) gezielt durch Weglassen eines einzigen Datenfelds im Checkout ausschalten können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abgrenzung (Art. 3 Nr. 2 Buchst. b Ziff. v vs. Nr. 5 Buchst. b). Als ausdrückliche Gegenregel ordnet Art. 19 Abs. 3 an, dass bei Verletzung der VRL-Insolvenzschutz- oder Informationspflichten nach Abs. 1 und 2 die Pauschalreiseregeln der **Art. 9 und 12 sowie des Kapitels IV (Art. 13 bis 16)** ersatzweise gelten (`vrl_ohne_info_loest_pauschalreiseregeln_aus`). Erfüllt der Vermittler aber die formale VRL-Hinweispflicht (Anhang II), bleibt der reduzierte Insolvenzschutz bestehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das kumulative 3-Datenfelder-Kriterium, der beschränkte VRL-Insolvenzschutz und die Rückfallfolge des Art. 19 Abs. 3 sind unmittelbar im Richtlinientext kodifiziert und im Lean-Modell exakt nachgebildet.

<a id="eu-bef-004"></a>
### EU-BEF-004 — 100-Minuten-Selbsthilferecht erfasst nur öffentliche Bahn-/Busdienste (kein Taxi) und hat Fristgrenz-Lesarten

- **Rechtsakt / CELEX:** Bahnfahrgastrechte-VO (EU) 2021/782 (`32021R0782`)
- **Normstelle:** Art. 18 Abs. 3 UAbs. 2 i.V.m. Abs. 2, Abs. 3 UAbs. 3 und Art. 20 Abs. 2 Buchst. b, Abs. 3
- **Fassung / Stand:** ABl. L 172 vom 17. 5. 2021 (`32021R0782`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Bahn/VerspaetungUndEntschaedigung.lean` (`theorem art18_60_und_100_minuten_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Werden einem gestrandeten Bahnfahrgast (erwartete Zielverspätung ≥ 60 Min.) die verfügbaren Optionen für eine Weiterreise „nicht binnen 100 Minuten nach der planmäßigen Abfahrtszeit“ mitgeteilt, berechtigt Art. 18 Abs. 3 UAbs. 2 nur zu einem Vertrag „mit anderen Anbietern öffentlicher Verkehrsdienste mit der Eisenbahn, dem Reisebus oder dem Bus“. Taxis, Mietwagen oder andere nichtöffentliche Verkehre sind dort nicht genannt und ohne Einverständnis nach Abs. 3 UAbs. 1 unionsrechtlich nicht vom Selbsthilferecht gedeckt. Zugleich lässt die Formulierung „nicht binnen 100 Minuten“ offen, ob eine Mitteilung exakt in der 100. Minute bereits verspätet ist oder erst ab der 101. Minute (`Lesart100Minuten`: 99/100 vs. 100/101 Min.).
- **Wirkung & Begründung (AK-2):** Ursache ist eine sachliche Beschränkung des Selbsthilferechts (`L`) samt minimaler Fristgrenz-Mehrdeutigkeit. Die Wirkung ist `W2`, weil der Gesetzgeber die Beschränkung auf öffentliche Bahn-/Busdienste bewusst gewählt hat (vgl. Öffnungsklausel in UAbs. 3) und das Ergebnis für Taxis vom nationalen Recht abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Beschränkung mit mehreren unionsrechtlichen und nationalen Gegenregeln: (1) Nach Art. 18 Abs. 2 kann das Eisenbahnunternehmen selbst alternative Verkehrsmittel für die Weiterreise ohne Zusatzkosten organisieren; (2) bei Unterbrechung ohne Fortsetzungsmöglichkeit innerhalb vertretbarer Frist verpflichtet Art. 20 Abs. 3 das Unternehmen zur raschestmöglichen Bereitstellung eines alternativen Verkehrsdienstes; (3) bei notwendiger Übernachtung greift die Hotelpflicht nach Art. 20 Abs. 2 Buchst. b; (4) Art. 18 Abs. 3 UAbs. 3 lässt günstigere nationale Vorschriften (etwa die Eisenbahn-Verkehrsordnung in Deutschland) ausdrücklich unberührt; (5) nach Art. 2 Abs. 6 Buchst. a i.V.m. Abs. 8 UAbs. 2–3 können Mitgliedstaaten Stadt- und Vorortverkehr sowie bis zum 7. 6. 2028 den Regionalverkehr von Art. 18 Abs. 3 ausnehmen; das Selbsthilferecht entfällt dort ganz.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Sowohl die Begrenzung auf öffentliche Bahn-/Busdienste als auch die beiden Fristgrenz-Lesarten (`Lesart100Minuten`) folgen direkt aus Art. 18 Abs. 3 UAbs. 2; günstigeres nationales Recht nach UAbs. 3 ist im Modell bewusst nicht modelliert.

<a id="eu-bef-005"></a>
### EU-BEF-005 — 250-km-Wegstreckenschwelle kappt Kapitel IV, Art. 10 Abs. 5 und PRM-Hilfe nach Art. 12–14

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 2 Abs. 1–2 i.V.m. Art. 10 Abs. 5, Art. 12–14 und Kap. IV (Art. 19–23)
- **Fassung / Stand:** ABl. L 55 vom 28. 2. 2011 (`32011R0181`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem schutzumfang_grenzen`, `theorem grundregeln_und_unfallgrenzen`, `theorem art19_wahlrecht_und_50prozent_grenzen`, `theorem prm_voranmeldung_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Bei einer planmäßigen Linienwegstrecke von `249 km` statt `250 km` entfallen nach Art. 2 Abs. 1–2 schlagartig sämtliche Annullierungs-, Überbuchungs- und Verspätungsrechte des Kapitels IV (Art. 19–23), die schriftliche Begründungspflicht binnen fünf Arbeitstagen bei PRM-Beförderungsverweigerung nach Art. 10 Abs. 5 sowie die PRM-Hilfeleistungspflichten an benannten Busbahnhöfen und an Bord nach Art. 12–14. Bereits ein Kilometer Unterschied in der planmäßigen Gesamtwegstrecke der Linie entscheidet über diesen Schutzumfang.
- **Wirkung & Begründung (AK-2):** Ursache ist ein harter Schwellensprung (`G`). Die Wirkung ist `W2`, weil es sich um eine bewusste gesetzgeberische Anwendungsbereichs- und Schwellenentscheidung zur Abgrenzung von Fern- und Regionalverkehr handelt, die nicht einseitig durch bloße Formalgestaltung innerhalb einer ≥ 250-km-Linie ausgehebelt werden kann.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Schwellenentscheidung des Unionsgesetzgebers in Art. 2 Abs. 1–2. Unterhalb von 250 km bleiben die in Art. 2 Abs. 2 ausdrücklich aufgezählten Kernrechte anwendbar: Art. 4 Abs. 2, Art. 9, Art. 10 Abs. 1, Art. 16 Abs. 1 Buchst. b und **Art. 16 Abs. 2**, Art. 17 Abs. 1–2 sowie Art. 24–28. Die befristeten nationalen Befreiungsmöglichkeiten nach Art. 2 Abs. 4–5 sind zeitlich ausgelaufen; die 250-km-Schwelle selbst gilt unbefristet.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Sprung zwischen `249 km` und `250 km` sowie die genaue Zuordnung von Art. 10 Abs. 5, Art. 12–14 und Kapitel IV sind unmittelbar in Art. 2 Abs. 1–2 kodifiziert und im Lean-Modell exakt an dieser Kante bewiesen.

<a id="eu-bef-006"></a>
### EU-BEF-006 — Offene Rechtslage bei Überbuchung ab Bushaltestelle (Art. 19 Abs. 1 vs. Abs. 4)

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 19 Abs. 1 und Abs. 4
- **Fassung / Stand:** ABl. L 55 vom 28. 2. 2011 (`32011R0181`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem art19_wahlrecht_und_50prozent_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 19 Abs. 1 gewährt das Wahlrecht zwischen Weiterreise und Fahrpreiserstattung, wenn die Abfahrt „von einem Busbahnhof annulliert wird oder sich um mehr als 120 Minuten verzögert, oder im Fall einer Überbuchung“. Art. 19 Abs. 4 regelt dagegen ausdrücklich Abfahrten „von einer Bushaltestelle“ nur für Annullierung und Abfahrtsverzögerung über 120 Minuten und erwähnt Überbuchung nicht. Da die Alternative „oder im Fall einer Überbuchung“ in Abs. 1 syntaktisch nicht zwingend auf Busbahnhöfe beschränkt ist, bleibt bei Überbuchung an einer regulären Bushaltestelle (Linienverkehr ≥ 250 km) auslegungsbedürftig, ob Abs. 1 unmittelbar greift oder eine Lücke besteht.
- **Wirkung & Begründung (AK-2):** Ursache ist eine syntaktische Auslegungsmehrdeutigkeit im Normtext (`U`). Die Wirkung ist `W2`, weil das Ergebnis von der systematisch-teleologischen Auslegung des Art. 19 Abs. 1 abhängt und ein Überbuchungsschutz ab Bushaltestelle im Text nicht ausgeschlossen, aber auch nicht eindeutig klargestellt ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unklare Redaktion zwischen Abs. 1 und Abs. 4 (planwidrige Unschärfe im Normtext, mangels EuGH-Klärung auslegungsbedürftig). Der Verbraucherschutzzweck der Verordnung und die eigenständige Satzstellung der Überbuchungsalternative in Abs. 1 sprechen für eine Erfassung auch an Bushaltestellen; der enge Wortlaut von Abs. 4 lässt jedoch Streit zu.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell schließt Überbuchung an einer Bushaltestelle ausdrücklich nicht aus, sondern liefert in `wahlrechtArt19` (und unter der Verweisungslesart von Art. 19 Abs. 2) ehrlich `.offen`.

<a id="eu-bef-007"></a>
### EU-BEF-007 — Bushaltestellen-Ausschluss bei Betreuung (Art. 21) und offene Reichweite der 50-%-Sanktion (Art. 19 Abs. 2)

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 19 Abs. 2, 4, Art. 21 und Art. 23 Abs. 1–2
- **Fassung / Stand:** ABl. L 55 vom 28. 2. 2011 (`32011R0181`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem art19_wahlrecht_und_50prozent_grenzen`, `theorem art20_21_23_hilfeleistung_grenzen`, `theorem kein_50prozent_anspruch_bei_angebot_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 21 gewährt kostenlose Verpflegung (Buchst. a) und Unterbringung bis 80 EUR/Nacht für höchstens zwei Nächte (Buchst. b) bei Fahrten über 3 Stunden (`> 180` Min.) und Annullierung oder Abfahrtsverzögerung von mehr als `90 Minuten` ausschließlich bei Abfahrt „von einem Busbahnhof“ (Art. 3 Buchst. m), nicht von einer regulären Bushaltestelle (Art. 3 Buchst. n). Zudem ist die 50-%-Entschädigung des Art. 19 Abs. 2 keine allgemeine Verspätungsentschädigung, sondern eine Sanktion allein für das Nichtanbieten des Wahlrechts nach Art. 19 Abs. 1 (`kein_50prozent_anspruch_bei_angebot_definition`); ob sie über die Verweisung „nach Absatz 1“ in Art. 19 Abs. 4 auch bei Abfahrten von Bushaltestellen greift, ist im Wortlaut strittig (`LesartArt19Abs2`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Infrastruktur-Differenzierung (`L`) kombiniert mit einer Verweisungsunschärfe in Art. 19 Abs. 2/4. Die Wirkung ist `W2`, weil die Unterscheidung zwischen mit Personal besetzten Busbahnhöfen und sonstigen Bushaltestellen eine bewusste gesetzgeberische Entscheidung ist und die Reichweite von Art. 19 Abs. 2 an Bushaltestellen von der Auslegung abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Differenzierung nach Infrastruktur (Art. 3 Buchst. m vs. n). Gegenregeln: Bei Abfahrten von Bushaltestellen bestehen nach Art. 19 Abs. 4 das Wahlrecht (Weiterreise/Erstattung) bei Annullierung oder Verspätung > 120 Min. sowie nach Art. 20 Abs. 4 auf Verlangen mit Kontaktangaben die elektronische Information („sofern machbar“). Für Art. 21 (Betreuung/Hotel) gibt es an Bushaltestellen hingegen keine Auffangnorm; bei Art. 21 Buchst. b greift überdies die Wetter-/Naturkatastrophen-Ausnahme nach Art. 23 Abs. 2 (nicht jedoch für Buchst. a).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt die 90-Minuten-/3-Stunden-Schwelle des Art. 21 sauber von der 120-Minuten-Schwelle des Art. 19, bildet den Sanktionscharakter von Art. 19 Abs. 2 ab und führt beide Auslegungslesarten (`LesartArt19Abs2`) explizit nebeneinander.

<a id="eu-bef-008"></a>
### EU-BEF-008 — Mehrdeutiges „Das Gleiche gilt“ für mittlere Unternehmen (Verbund-/Unterauftrags-Rückausnahmen und Dienste-Ausschluss)

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`)
- **Normstelle:** Art. 7 Abs. 1 UAbs. 2 i.V.m. UAbs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 12. 2023 inkl. Berichtigung ABl. L, 2025/90691 (`02023R2854-20231222`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DataAct/DatenzugangUndKMU.lean` (`theorem art7_1_kmu_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 7 Abs. 1 UAbs. 2 ordnet für mittlere Unternehmen an: „Das Gleiche gilt für Daten, die durch die Nutzung von vernetzten Produkten generiert werden, die von einem Unternehmen hergestellt werden, das seit weniger als einem Jahr als mittleres Unternehmen im Sinne des Artikels 2 des Anhangs der Empfehlung 2003/361/EG eingestuft ist, oder für verbundene Dienste, die von einem solchen Unternehmen erbracht werden, und für vernetzten Produkte für ein Jahr nach dem Zeitpunkt ihres Inverkehrbringens durch ein mittleres Unternehmen.“ Unklar bleibt, ob „Das Gleiche gilt“ die beiden Rückausnahmen des UAbs. 1 (Konzern-/Partnerunternehmen oberhalb der Schwelle sowie Unterauftragnehmerschaft) auf die beiden Ein-Jahres-Übergangsfristen mitüberträgt: Bei einem seit `6` Monaten als mittleres Unternehmen eingestuften Unterauftragnehmer oder konzernverbundenen Hersteller führt `.nurFristen` zu `.ja` (befreit), `.mitBeidenRueckausnahmen` zu `.nein`. Zudem greift die produktbezogene Ein-Jahres-Frist ab Inverkehrbringen (`some 24, some 11` → `.ja`, `some 24, some 12` → `.nein`) ausdrücklich nicht für verbundene Dienste (`some 24, some 3` bei Dienst → `.nein`, `art7_1_kmu_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine auslegungsbedürftige Verweisformel im Gesetzestext (`U`). Die Wirkung ist `W2` (Auslegungsrisiko), weil konzernverflochtene oder als Unterauftragnehmer tätige mittlere Unternehmen im ersten Jahr nach Übergang oder Produktstart je nach Lesart vollständig unter Kapitel II fallen oder befreit bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste KMU-Entlastungsklausel mit zwei gesetzgeberischen Zielrichtungen (Startschutz vs. Umgehungsschutz gegen Auslagerung auf konzernverbundene mittlere Einheiten); die Art.-2-Bezugnahme auf Empfehlung 2003/361/EG erfasst im Übrigen bereits die Verbundberechnung bei der Einstufung als mittleres Unternehmen, entscheidet aber nicht über die gesonderte Unterauftrags-Rückausnahme aus UAbs. 1.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Verweistext-Unbestimmtheit im Data Act selbst. Das Lean-Modell dokumentiert beide Lesarten explizit über `LesartArt7Abs1Uabs2` (`.nurFristen` vs. `.mitBeidenRueckausnahmen`) und grenzt vernetzte Produkte scharf von verbundenen Diensten an der `11`/`12`-Monats-Schwelle ab.

<a id="eu-bef-009"></a>
### EU-BEF-009 — 20-monatiger Normkonflikt beim Start der Cloud-Wechselentgelt-Deckelung (11. 1. 2024 vs. 12. 9. 2025)

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`)
- **Normstelle:** Art. 29 Abs. 2 i.V.m. Art. 50 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`), Stand 10. 12. 2026 (Prüftermin: 12. 1. 2027)
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DataAct/CloudWechsel.lean` (`theorem art29_und_art34_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 29 Abs. 2 Data Act bestimmt ausdrücklich: „Vom 11. Januar 2024 bis zum 12. Januar 2027 dürfen Anbieter von Datenverarbeitungsdiensten bei den Kunden für den Vollzug des Wechsels ermäßigte Wechselentgelte erheben.“ Demgegenüber ordnet Art. 50 UAbs. 2 für die gesamte Verordnung (ohne Art. 29 auszunehmen) an: „Sie gilt ab dem 12. September 2025.“ Für einen Cloud-Wechsel im Zeitraum `20240111` bis `20250911` bei `100` EUR direkten Wechselkosten und `200` EUR Entgelt liefert `wechselentgeltArt29Zulaessig` unter `.wortlautArt29` bereits ab dem 11. 1. 2024 `.nein` (`100` vs. `101` EUR → `.ja`/`.nein`), während `.abGeltungsbeginnArt50` bis einschließlich `20250911` noch `.offen` ergibt und erst ab `20250912` deckelt (`art29_und_art34_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine ausdrückliche zeitliche Normkollision innerhalb des Data Act (`K`). Die Wirkung ist `W2` (Übergangs- und Auslegungsrisiko), da die Bewertung noch unverjährter Cloud-Wechselentgelte zwischen 11. 1. 2024 und 11. 9. 2025 (rund 20 Monate) vom Vorrang der Spezialnorm (Art. 29 Abs. 2) gegenüber der allgemeinen Geltungsnorm (Art. 50 UAbs. 2) abhängt; seit dem 12. 9. 2025 stimmen beide Lesarten überein (ab 12. 1. 2027 gilt beidseitig `0` EUR).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelle Übergangskollision aus dem Gesetzgebungsverfahren (Inkrafttretensdatum 11. 1. 2024 statt allgemeiner Geltungsbeginn 12. 9. 2025 in Art. 29 Abs. 2 übernommen). Flankierend schließt Art. 31 Abs. 1 maßgeschneiderte Dienste von Art. 29 aus, während Art. 31 Abs. 2 Testversionen nur von Kapitel VI befreit und Art. 34 Abs. 2 (Multi-Cloud) unberührt lässt (`art29_und_art34_grenzen`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Norminterne Datierungsspannung im Primärtext. Das Lean-Modell trennt beide Lesarten sauber über `LesartArt29` (`.wortlautArt29` vs. `.abGeltungsbeginnArt50`) und beweist beidseitig die Konvergenz ab `20250912` sowie die Entgeltabschaffung ab `20270112`.

<a id="eu-bef-010"></a>
### EU-BEF-010 — Gespaltener Geltungsbeginn für Kapitel III (Art. 5 vs. sonstiges Recht) und Altvertrags-Klippen in Kapitel IV

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`)
- **Normstelle:** Art. 50 UAbs. 4–6 i.V.m. Art. 8 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DataAct/B2BUndKlauseln.lean` (`theorem art50_kapitel3_und_4_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 50 UAbs. 4 begrenzt Kapitel III: „Kapitel III gilt nur in Bezug auf Datenbereitstellungspflichten nach dem Unionsrecht oder nach im Einklang mit Unionsrecht erlassenen nationalen Rechtsvorschriften, die nach dem 12. September 2025 in Kraft treten.“ Damit gelten Art. 8–12 für Art.-5-Pflichten des Data Act selbst ab `20250912` (`true` ab `12. 9. 2025`), für sonstiges EU- oder nationales Datenbereitstellungsrecht dagegen erst bei Inkrafttreten strikt nach dem `12. 9. 2025` (`20250912` → `false`, `20250913` → `true`). Parallel greift Kapitel IV (Klauselkontrolle) sofort nur für Verträge nach dem `12. 9. 2025` (UAbs. 5: „Kapitel IV gilt für Verträge, die nach dem 12. September 2025 geschlossen wurden.“) und für Altverträge erst ab dem `12. 9. 2027` — und dies nach UAbs. 6 („Kapitel IV gilt ab dem 12. September 2027 für Verträge, die am oder vor dem 12. September 2025 geschlossen wurden, sofern“) nur bei Unbefristetheit oder Laufzeitende frühestens ab `20340111` (`20340110` → `false` vs. `20340111` → `true`, `art50_kapitel3_und_4_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache sind scharfe zeitliche Stichtagsschwellen und Übergangsklippen (`G`). Die Wirkung ist `W2` (bewusst gestaffelte Übergangsregelung mit praktischer Schutzgrenze), da vor dem 13. 9. 2025 in Kraft getretene B2B-Datenzugangsgesetze dauerhaft außerhalb von Kapitel III bleiben und bis zum `10. 1. 2034` befristete Altverträge gänzlich von Art. 13 ausgenommen sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Vertrauensschutz- und Nichtrückwirkungsentscheidung des Unionsgesetzgebers in Art. 50 UAbs. 4–6 (flankiert durch Art. 44 Abs. 1 für bestehende sektorspezifische Unionsrechtsakte); keine planwidrige Lücke.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Exakt im Verordnungstext angelegte Stichtagsgrenzen; das Lean-Modell beweist in `art50_kapitel3_und_4_grenzen` alle vier Übergangskanten beidseitig (`20250911`/`20250912`/`20250913`, `20270911`/`20270912` und `20340110`/`20340111`).

<a id="eu-bef-011"></a>
### EU-BEF-011 — Amtssprachen-Divergenz bei der grauen Klauselliste DE („gilt als missbräuchlich“) vs. EN (`presumed to be unfair`)

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`, `32023R2854`)
- **Normstelle:** Art. 13 Abs. 5 i.V.m. ErwG 62
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`) und Erstfassung ABl. L, 2023/2854 (`32023R2854`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DataAct/B2BUndKlauseln.lean` (`theorem art13_graue_liste_und_ausnahmen`)
- **Externe Belege:** Art. 13 Abs. 5 VO (EU) 2023/2854 in EN (`presumed to be unfair`) und FR (`est présumée abusive`), ABl. L, 2023/2854 vom 22. 12. 2023, ELI `http://data.europa.eu/eli/reg/2023/2854/oj`; EuGH, Urteil vom 7. 12. 1995, Rs. C-449/93 (*Rockfon*)
- **Sachverhalt & Auslösefall (AK-3):** In der deutschen Fassung lautet Art. 13 Abs. 5 (anders als die dort formulierte Vermutung in ErwG 62): „Eine Vertragsklausel gilt als missbräuchlich im Sinne des Absatzes 3, wenn sie Folgendes bezweckt oder bewirkt:“. Dadurch klingt Abs. 5 im Deutschen genauso unwiderleglich wie die schwarze Liste des Abs. 4 („gilt insbesondere dann als missbräuchlich“), obwohl ErwG 62 ausdrücklich klarstellt: „Im letzteren Fall sollte das Unternehmen, das die Vertragsklausel vorschreibt, in der Lage sein, die Vermutung der Missbräuchlichkeit zu widerlegen, indem es nachweist, dass eine in dieser Verordnung aufgeführte Vertragsklausel im konkreten Fall nicht missbräuchlich ist.“ Bei widerlegter Vermutung (`.widerlegt` für eine Klausel der grauen Liste) ergibt die unionsrechtskonforme Standardlesart `.vermutungErwG62` `.nein` (nicht missbräuchlich), während die wörtliche deutsche Lesart `.wortlautDeutsch` weiterhin `.ja` liefert (`art13_graue_liste_und_ausnahmen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Sprachfassungs- und Textabweichung innerhalb der deutschen Fassung (`S`). Die Wirkung ist `W2` (Transparenz- und Auslegungsrisiko im deutschen Rechtsraum), weil der reine Wortlaut des Art. 13 Abs. 5 DE den Gegenbeweis abschneidet, obwohl ErwG 62 sowie EN/FR ihn eindeutig eröffnen; durch ErwG 62 und EuGH-Auslegungsgrundsätze wird das Risiko im Ergebnis eingehegt, verbleibt aber als Textfalle.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte Übersetzungs-/Redaktionsabweichung in DE (auch in Berichtigung ABl. L, 2025/90691 nicht korrigiert). Nach ständiger EuGH-Rechtsprechung bei Sprachfassungsdivergenzen (z. B. *Rockfon*, Rs. C-449/93) ist nach Systematik, Zweck und ErwG 62 einheitlich im Sinne einer widerleglichen Vermutung auszulegen; bei Art. 13 Abs. 5 Buchst. g greift zudem bei unbefristeten Verträgen die Rückausnahme des UAbs. 2 (Übergang zur Generalklausel `.offen`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell setzt `LesartGraueListe.vermutungErwG62` als unionsrechtliche Standardlesart und führt `.wortlautDeutsch` ausschließlich zur Beweisbarkeit der Textabweichung in `art13_graue_liste_und_ausnahmen` mit.

<a id="eu-bef-012"></a>
### EU-BEF-012 — Reine AdTech-/Online-Werbedienste sind mangels Kopplungsdienst nicht als Torwächter benennbar

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 2 Nr. 2 Buchst. j i.V.m. Art. 3 Abs. 1, 2, 8 und Art. 19
- **Fassung / Stand:** ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Grundbegriffe.lean` (`theorem werbedienst_allein_nicht_zentral`), `EuLawLean/DMA/Schwellenwerte.lean` (`theorem nur_werbedienst`), `EuLawLean/DMA/Benennung.lean` (`theorem beispiel_nur_werbedienst`)
- **Sachverhalt & Auslösefall (AK-3):** Ein reiner Online-Werbedienst (AdTech-Anbieter) mit mehr als 7,5 Mrd. EUR Unionsumsatz und mehr als 45 Mio. Nutzern, der keinen weiteren zentralen Plattformdienst nach Art. 2 Nr. 2 Buchst. a bis i erbringt, erfüllt bereits die Begriffsbestimmung des Art. 2 Nr. 2 Buchst. j nicht (Online-Werbedienste zählen nur, wenn sie „von einem Unternehmen, das einen der unter den Buchstaben a bis i genannten zentralen Plattformdienste bereitstellt, bereitgestellt werden“). Das Unternehmen kann weder über die quantitativen Schwellen (Art. 3 Abs. 2) noch über die qualitative Marktuntersuchung (Art. 3 Abs. 8) als Torwächter benannt werden.
- **Wirkung & Begründung (AK-2):** Ursache ist eine definitorische Durchgriffsgrenze (`L`). Die Wirkung ist `W2`, weil der Unionsgesetzgeber die akzessorische Anknüpfung in Art. 2 Nr. 2 Buchst. j bewusst als Anwendungsbereichsabgrenzung gegen nicht integrierte Werbedienste gewählt hat.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abgrenzung in Art. 2 Nr. 2 Buchst. j. Gegenregeln: (1) Das allgemeine EU-Wettbewerbsrecht (Art. 101, 102 AEUV) bleibt unberührt. (2) Art. 19 DMA ermächtigt die Kommission zu einer Marktuntersuchung, um zu prüfen, ob weitere Dienste des digitalen Sektors in die Liste des Art. 2 Nr. 2 aufgenommen werden sollten, und dem Parlament und dem Rat einen Gesetzgebungsvorschlag zur Änderung des DMA vorzulegen (Art. 19 Abs. 3 Buchst. a). Unmittelbar unter dem geltenden Art. 2 Nr. 2 existiert aber keine Auffangnorm.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Kopplungserfordernis steht wörtlich in Art. 2 Nr. 2 Buchst. j und wird im Lean-Modell exakt ohne Zusatzannahmen bewiesen.

<a id="eu-bef-013"></a>
### EU-BEF-013 — Syntaktische Mehrdeutigkeit bei der 3-Mitgliedstaaten-Schwelle in Art. 3 Abs. 2 Buchst. a

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 3 Abs. 2 Buchst. a i.V.m. ErwG 17
- **Fassung / Stand:** ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Schwellenwerte.lean` (`theorem lesarten_unterscheiden_sich`, `theorem lesartI_impliziert_lesartII`)
- **Externe Belege:** ErwG 17 VO (EU) 2022/1925, ABl. L 265 vom 12. 10. 2022, ELI `http://data.europa.eu/eli/reg/2022/1925/oj` (auch im lokalen Extrakt `sources/extracts/32022R1925.txt` enthalten)
- **Sachverhalt & Auslösefall (AK-3):** In Art. 3 Abs. 2 Buchst. a ist syntaktisch mehrdeutig, ob die Voraussetzung, denselben zentralen Plattformdienst in mindestens drei Mitgliedstaaten bereitzustellen, beide Finanzschwellen (7,5 Mrd. EUR Unionsumsatz **und** 75 Mrd. EUR Marktkapitalisierung) oder allein die Marktkapitalisierungs-Alternative einschränkt. Bei einem Unternehmen mit 10 Mrd. EUR Unionsumsatz, das seinen Dienst nur in zwei Mitgliedstaaten anbietet, liefern beide Lesarten entgegengesetzte Vermutungsergebnisse (`lesarten_unterscheiden_sich`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine syntaktische Auslegungsmehrdeutigkeit im Verfügungsteil (`U`). Die Wirkung ist `W2`, weil das Ergebnis von der Auslegung unter Heranziehung des ErwG 17 abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte Satzbau-Mehrdeutigkeit im Verfügungsteil, während ErwG 17 klar erkennen lässt, dass die 3-Mitgliedstaaten-Bedingung für beide Alternativen gelten sollte. Als Auffanginstrument bleibt zudem die qualitative Benennung nach Art. 3 Abs. 8 auch ohne quantitative Vermutung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell entscheidet die syntaktische Frage nicht eigenmächtig, sondern hält beide Lesarten explizit auseinander und beweist ihre Implikationsbeziehung (`lesartI_impliziert_lesartII`).

<a id="eu-bef-014"></a>
### EU-BEF-014 — Unklarer Fälligkeitsbeginn der Messenger-Interoperabilität (sofort vs. nach 6-Monats-Frist)

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 7 Abs. 2 Buchst. a i.V.m. Art. 3 Abs. 10 und Art. 7 Abs. 4
- **Fassung / Stand:** ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Einzelpflichten.lean` (`theorem lesarten_art7a`, `theorem staffelung`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 7 Abs. 2 Buchst. a verlangt für grundlegende Messenger-Interoperabilität (Einzel-Textnachrichten und -Dateifreigabe) die Bereitstellung „im Anschluss an die Aufführung im Benennungsbeschluss nach Artikel 3 Absatz 9“, ohne eine ausdrückliche Monatszahl zu nennen (anders als Buchst. b: 2 Jahre, Buchst. c: 4 Jahre). Dagegen gewährt Art. 3 Abs. 10 Torwächtern allgemein 6 Monate nach Aufführung zur Einhaltung der Art. 5 bis 7, und Art. 7 Abs. 4 knüpft das Referenzangebot an eben diese Frist. Drei Monate nach Benennung (`⟨3, 0⟩`) gehen die Sofort-Lesart (`true`) und die 6-Monats-Lesart (`false`) auseinander (`lesarten_art7a`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine textliche Auslegungsmehrdeutigkeit im Fristbeginn (`U`). Die Wirkung ist `W2`, weil die Abweichung zeitlich auf das 6-Monats-Übergangsfenster nach Benennung begrenzt ist und von der systematischen Auslegung im Verhältnis zu Art. 3 Abs. 10 abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unklare redaktionelle Abstimmung zwischen Art. 7 Abs. 2 Buchst. a und der allgemeinen 6-Monats-Umsetzungsfrist des Art. 3 Abs. 10 (sowie Art. 7 Abs. 4). Zudem kann die Kommission nach Art. 7 Abs. 6 Fristen auf begründeten Antrag ausnahmsweise verlängern, und individuelle Anträge Dritter unterliegen nach Art. 7 Abs. 5 ohnehin einer 3-Monats-Frist.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell führt beide Lesarten über `LesartArt7a` (`sofort` vs. `nachArt3Abs10`) nebeneinander und beweist sowohl ihre Divergenz nach 3 Monaten als auch die allgemeine Friststaffelung (`staffelung`).

<a id="eu-bef-015"></a>
### EU-BEF-015 — Syntaktische Mehrdeutigkeit bei Zählung von 3 Nichteinhaltungsbeschlüssen über Dienste hinweg

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 18 Abs. 3 i.V.m. ErwG 75
- **Fassung / Stand:** ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Sanktionen.lean` (`theorem lesarten18_unterscheiden_sich`, `theorem derselbe_impliziert_beliebige`)
- **Externe Belege:** ErwG 75 VO (EU) 2022/1925, ABl. L 265 vom 12. 10. 2022, ELI `http://data.europa.eu/eli/reg/2022/1925/oj` (auch im lokalen Extrakt `sources/extracts/32022R1925.txt` enthalten)
- **Sachverhalt & Auslösefall (AK-3):** Für strukturelle Abhilfemaßnahmen (bis hin zur Entflechtung) verlangt Art. 18 Abs. 3 eine systematische Nichteinhaltung durch mindestens drei Nichteinhaltungsbeschlüsse innerhalb von acht Jahren. Der Verfügungstext lässt offen, ob alle drei Beschlüsse denselben zentralen Plattformdienst betreffen müssen oder über verschiedene Dienste desselben Torwächters zusammengezählt werden dürfen. Bei drei Verstößen in drei verschiedenen Diensten desselben Torwächters weichen beide Lesarten voneinander ab (`lesarten18_unterscheiden_sich`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine textliche Auslegungsmehrdeutigkeit (`U`). Die Wirkung ist `W2`, weil ErwG 75 ausdrücklich eine dienstübergreifende Zählung nahelegt, Erwägungsgründe jedoch nicht selbst verbindlich sind und erst eine Klärung durch die Unionsgerichte endgültige Sicherheit schafft.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelle Unschärfe im Artikeltext gegenüber der klaren gesetzgeberischen Intention in ErwG 75 („die verschiedene zentrale Plattformdienste und verschiedene in dieser Verordnung festgelegte Verpflichtungen betreffen können“). Für das Entflechtungskriterium des Art. 18 Abs. 3 existiert keine parallele Auffangnorm; Bußgelder nach Art. 30 bleiben davon unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell hält beide Lesarten von Art. 18 Abs. 3 offen und beweist, dass die enge dienstbezogene Lesart die weitere dienstübergreifende Lesart impliziert (`derselbe_impliziert_beliebige`).

<a id="eu-bef-016"></a>
### EU-BEF-016 — KMU-Asymmetrien bei fehlender 12-Monats-Frist (Art. 15 Abs. 2) und kleinen Suchmaschinen (Art. 24 Abs. 2)

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 15 Abs. 2, Art. 19 Abs. 1 UAbs. 2, Art. 24 Abs. 2 und Art. 29 Abs. 1 UAbs. 2
- **Fassung / Stand:** ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Kleinunternehmen.lean` (`theorem art15_ohne_uebergang`, `theorem suchmaschine_nicht_nach_art19`), `EuLawLean/DSA/Pflichten.lean` (`theorem kleine_suche_veroeffentlicht`)
- **Sachverhalt & Auslösefall (AK-3):** Zwei KMU-Asymmetrien treten im DSA unmittelbar auf: (1) Verliert ein Unternehmen seinen Status als Kleinst- oder Kleinunternehmen, gewähren **Art. 19 Abs. 1 UAbs. 2** (Abschnitt 3) und **Art. 29 Abs. 1 UAbs. 2** (Abschnitt 4) eine 12-monatige Übergangsfrist; in Art. 15 Abs. 2 (Transparenzberichte) fehlt eine solche Übergangsfrist vollständig (`art15_ohne_uebergang`). (2) Eine kleine Online-Suchmaschine (< 45 Mio. Nutzer, Kleinst- oder Kleinunternehmen) wird von Art. 19 Abs. 1 nicht erfasst, weil Art. 19 nur „Anbieter von Online-Plattformen“ nennt, während Art. 24 Abs. 2 im selben Abschnitt 3 Plattformen *und* Online-Suchmaschinen zur halbjährlichen Veröffentlichung ihrer Nutzerzahlen verpflichtet (`suchmaschine_nicht_nach_art19`, `kleine_suche_veroeffentlicht`).
- **Wirkung & Begründung (AK-2):** Ursache sind redaktionelle Systembrüche im KMU-Regime (`K`). Die Wirkung ist `W2`, weil sie kleine Suchmaschinen (im Gegensatz zu gleich großen Plattformen) mit Veröffentlichungspflichten nach Art. 24 Abs. 2 belastet und bei Verlust des KMU-Status in Art. 15 Abs. 2 ohne Übergangsfrist wirkt. (Die gesonderte Auslassung von VLOSE in Art. 15 Abs. 2 wird dagegen durch Art. 42 Abs. 1 aufgefangen und ist separat in [`EU-BEF-038`](#eu-bef-038) als `W1` erfasst.)
- **Gegenregel- & EuGH-Prüfung (AK-4):** Teilweise redaktionelle Asymmetrie (insbesondere die Stellung von Art. 24 Abs. 2 für Suchmaschinen innerhalb des auf Online-Plattformen begrenzten Abschnitts 3 ohne Einbeziehung in Art. 19 Abs. 1). Im DSA-Wortlaut findet sich weder für kleine Suchmaschinen unter Art. 24 Abs. 2 noch für die fehlende 12-Monats-Übergangsfrist in Art. 15 Abs. 2 eine Gegenausnahme.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell übernimmt den genauen Adressatenkreis der Art. 15, 19, 24 und 29 wortgetreu; die Bestimmung des KMU-Status selbst nach Empfehlung 2003/361/EG wird als Eingabe übergeben.

<a id="eu-bef-017"></a>
### EU-BEF-017 — Konstitutive VLOP-/VLOSE-Benennung mit 4-Monats-Verzug und Textspannung bei Schwellenabfall

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 33 Abs. 1, 4, 5 und 6 UAbs. 2
- **Fassung / Stand:** ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Nutzerzahlen.lean` (`theorem ohne_benennung_nie`, `theorem grosse_plattform_ohne_benennung`, `theorem nach_benennung_unter_schwelle_benennung`, `theorem nach_benennung_unter_schwelle_kumulativ`), `EuLawLean/DSA/Pflichten.lean` (`theorem ohne_benennung_keine_risikobewertung`)
- **Sachverhalt & Auslösefall (AK-3):** Eine Plattform mit 60 Mio. durchschnittlichen monatlich aktiven Nutzern in der Union unterliegt allein wegen Überschreitens der 45-Mio.-Schwelle noch keinen Pflichten nach Kapitel III Abschnitt 5 (Risikobewertung Art. 34, Audits Art. 37): Erst ein förmlicher Benennungsbeschluss der Kommission (Art. 33 Abs. 4) und der Ablauf von vier Monaten nach Mitteilung (Art. 33 Abs. 6 UAbs. 2) lösen diese Pflichten aus. Fällt die Nutzerzahl nach Benennung unter 45 Mio., steht zudem der kumulative Wortlaut des Art. 33 Abs. 1 („eine durchschnittliche monatliche Zahl von mindestens 45 Millionen aktiven Nutzern in der Union haben und die gemäß Absatz 4 als sehr große Online-Plattformen oder sehr große Online-Suchmaschinen benannt sind“) in Spannung zu Art. 33 Abs. 5 (Aufhebung erst nach einem ununterbrochenen Jahr unterhalb der Schwelle).
- **Wirkung & Begründung (AK-2):** Ursache ist eine konstitutive Schwellen- und Fristkante (`G`). Die Wirkung ist `W2`, weil das förmliche Benennungsverfahren samt 4-Monats-Umsetzungsfrist eine bewusste Verfahrens- und Rechtssicherheitsentscheidung des Gesetzgebers darstellt und die Textspannung bei Schwellenabfall durch Auslegung (`Lesart33`) zu lösen ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusstes Benennungs- und Übergangskonzept des DSA-Gesetzgebers. Gegenregeln: (1) Bis zum Ablauf der 4-Monats-Frist gelten bereits alle allgemeinen Vermittlungs- und Plattformpflichten (Abschnitte 1 bis 3). (2) Nach **Art. 33 Abs. 4 UAbs. 2** kann die Kommission eine Plattform auch dann benennen, wenn der Anbieter seiner Veröffentlichungspflicht nach Art. 24 Abs. 2 oder Auskunftsverlangen nach Art. 24 Abs. 3 nicht nachkommt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Sowohl die Benennungsbedürftigkeit als auch der Textspannungsbogen zwischen Art. 33 Abs. 1 und Abs. 5 stammen unmittelbar aus dem DSA-Wortlaut; das Modell dokumentiert beide Lesarten (`Lesart33`) nebeneinander.

<a id="eu-bef-018"></a>
### EU-BEF-018 — Doppeldeutige Zwangsgeld-Obergrenze in Art. 76 Abs. 1 (Tages- vs. Jahresumsatz pro Tag)

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 76 Abs. 1 im Vergleich zu Art. 52 Abs. 4
- **Fassung / Stand:** ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Sanktionen.lean` (`theorem art76_lesarten_auseinander`, `theorem art76_tagesumsatz_strenger`, `theorem art52_4_gleich_art76_tagesumsatz`)
- **Externe Belege:** Englische Amtsblattfassung von Art. 76 Abs. 1 VO (EU) 2022/2065, ABl. L 277 vom 27. 10. 2022, ELI `http://data.europa.eu/eli/reg/2022/2065/oj` („5 % of the average daily income or worldwide annual turnover“ — syntaktisch ebenfalls doppeldeutig hinsichtlich des Bezugs von „daily“)
- **Sachverhalt & Auslösefall (AK-3):** Während Art. 52 Abs. 4 für nationale Zwangsgelder eindeutig „5 % des durchschnittlichen weltweiten Tagesumsatzes oder der durchschnittlichen weltweiten Tageseinnahmen“ nennt, lautet Art. 76 Abs. 1 für Zwangsgelder der Kommission wörtlich „5 % der im vorangegangenen Geschäftsjahr erzielten durchschnittlichen Tageseinnahmen oder des im vorangegangenen Geschäftsjahr weltweit erzielten durchschnittlichen Jahresumsatzes“ pro Tag. Bei 365 Mio. EUR Jahresumsatz und 365 Tagen liegt die Tagesgrenze je nach Lesart bei 50 000 EUR (`tagesumsatz`) oder 18,25 Mio. EUR (`wortlaut`, Faktor 365).
- **Wirkung & Begründung (AK-2):** Ursache ist eine syntaktische Auslegungsmehrdeutigkeit im Unionsrecht selbst (`U` — kein bloßer deutscher Übersetzungsfehler, da auch die englische Fassung zu *average daily income or worldwide annual turnover* doppeldeutig ist, vgl. `EuLawLean/DSA/Sanktionen.lean` und `Externe Belege`). Die Wirkung ist `W2`, weil systematische Auslegung im Vergleich mit Art. 52 Abs. 4 und der Verhältnismäßigkeitsgrundsatz die Tagesumsatzlesart stützen, der unpräzise Wortlaut aber Auslegungsrisiken birgt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Offenkundig planwidrige redaktionelle Unschärfe (nicht als Faktor-365-Verschärfung gegenüber Art. 52 Abs. 4 gewollt). Art. 52 Abs. 4 DSA und der primärrechtliche Verhältnismäßigkeitsgrundsatz (Art. 52 Abs. 1 GRCh) sprechen klar für die Tagesumsatzlesart; eine amtliche Berichtigung liegt bisher nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet beide Lesarten (`Lesart76.tagesumsatz` vs. `Lesart76.wortlaut`) explizit ab und beweist die Deckungsgleichheit von Art. 52 Abs. 4 mit der Tagesumsatzlesart (`art52_4_gleich_art76_tagesumsatz`).

<a id="eu-bef-019"></a>
### EU-BEF-019 — Mehrdeutiges Konkurrenz-Deckelungsprinzip (Gesamtrahmen vs. konkrete Einzelbuße) in Art. 83 Abs. 3

- **Rechtsakt / CELEX:** DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 83 Abs. 3 i.V.m. Abs. 4–6
- **Fassung / Stand:** Konsolidierte Fassung vom 4. 5. 2016 inkl. Berichtigungen ABl. L 314/72, L 127/2 und L 74/35 (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSGVO/HaftungUndBussgeld.lean` (`theorem art83_3_tateinheit_und_lesarten`)
- **Externe Belege:** EDSA, Leitlinien 04/2022 für die Berechnung von Geldbußen nach der DSGVO (Abschn. 3.1.2, Rn. 39 ff.); EDSA, Bindender Beschluss 1/2021 (*WhatsApp Ireland*); EuG, Beschluss vom 7. 12. 2022, Rs. T-709/21 (*WhatsApp Ireland*), ECLI:EU:T:2022:783
- **Sachverhalt & Auslösefall (AK-3):** Art. 83 Abs. 3 DSGVO bestimmt bei mehreren Verstößen im Rahmen gleicher oder miteinander verbundener Verarbeitungsvorgänge: „so übersteigt der Gesamtbetrag der Geldbuße nicht den Betrag für den schwerwiegendsten Verstoß.“ Der Wortlaut legt nicht eindeutig fest, ob damit nur der gesetzliche Höchstbetrag des schwerwiegendsten Verstoßes (im Beispiel mit `100 Mio. EUR` Jahresumsatz also der `20 Mio. EUR`-Rahmen statt addierter `30 Mio. EUR`) oder die konkret zugemessene Einzelbuße für den schwersten Einzelverstoß gemeint ist. Bei einer konkreten Einzelbuße von `5 Mio. EUR` ist eine Gesamtbuße von `8 Mio. EUR` nach der Rahmen-Lesart `.offen` (im 20-Mio.-EUR-Rahmen zulässig), nach der konkreten Einzelbußen-Lesart dagegen `.nein`, während `5 Mio. EUR` unter beiden Lesarten `.offen` bleibt (`art83_3_tateinheit_und_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine auslegungsbedürftige Konkurrenznorm (`U`). Die Wirkung ist `W2` (Auslegungsrisiko), weil je nach gewähltem Maßstab erheblich unterschiedliche Bußgeldhöchstgrenzen bei verbundenen Verstößen gelten, ohne dass der Gesetzestext selbst zwischen abstraktem Rahmen und konkreter Einzelbuße unterscheidet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine planwidrige Schutzlücke, sondern eine bewusste Konkurrenz- und Deckelungsregelung zur Begrenzung von Gesamtgeldbußen bei einheitlichen Verarbeitungsvorgängen; daneben bleibt die einzelfallbezogene Pflicht nach Art. 83 Abs. 1–2 (wirksam, verhältnismäßig, abschreckend) unberührt. Der EDSA (Leitlinien 04/2022 Abschn. 3.1.2, Bindender Beschluss 1/2021) stellt auf den gesetzlichen Höchstbetrag ab, während u. a. die irische Datenschutzkommission (DPC; Klageabweisung aus Zulässigkeitsgründen in EuG Rs. T-709/21) eine Begrenzung auf die konkrete Einzelbuße vertrat.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Unbestimmtheit im Wortlaut des Art. 83 Abs. 3 DSGVO selbst. Das Lean-Modell bildet beide Auslegungslinien transparent über `LesartArt83Abs3` (`.gesetzlichesHoechstmass` vs. `.konkreteEinzelbusse`) ab; die eigentliche Zumessung innerhalb des zulässigen Rahmens nach Art. 83 Abs. 2 bleibt modellgemäß `.offen`.

<a id="eu-bef-020"></a>
### EU-BEF-020 — Gespaltene 24h-Meldeuhr (Vorfall vs. Kenntnis) zwischen QTSP, nichtqualifizierten Anbietern und NIS-2

- **Rechtsakt / CELEX:** eIDAS-VO (EU) Nr. 910/2014 konsolidiert (`02014R0910-20241018`) & NIS-2-RL (EU) 2022/2555 (`32022L2555`)
- **Normstelle:** eIDAS Art. 24 Abs. 2 Buchst. fb vs. eIDAS Art. 19a Abs. 1 Buchst. b sowie NIS-2 Art. 23 Abs. 4 UAbs. 2 und Art. 42
- **Fassung / Stand:** eIDAS konsolidiert 18. 10. 2024 (`02014R0910-20241018`) & NIS-2 ABl. L 333 vom 27. 12. 2022 (`32022L2555`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/eIDAS/Sicherheit.lean` (`theorem spaltung_meldeuhr_vorfall_vs_kenntnis`, `theorem qualifiziert_strenger`, `theorem rechtzeitig_nie_ja`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Streichung von Art. 19 eIDAS durch NIS-2 Art. 42 zum 18. 10. 2024 divergieren die Fristbeginne der 24-Stunden-Meldepflichten: Während nichtqualifizierte Vertrauensdiensteanbieter nach Art. 19a Abs. 1 Buchst. b eIDAS „unverzüglich, spätestens jedoch 24 Stunden, nachdem sie von etwaigen Sicherheitsverletzungen oder Störungen Kenntnis erlangt haben“ melden müssen (und NIS-2 Art. 23 Abs. 4 UAbs. 2 entsprechend „innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen Sicherheitsvorfalls“ vorsieht), verlangt Art. 24 Abs. 2 Buchst. fb eIDAS für qualifizierte Vertrauensdiensteanbieter (QTSP) eine Meldung „unverzüglich, in jedem Fall innerhalb von 24 Stunden nach dem Vorfall“. Wird ein Angriff erst 30 Stunden nach Eintritt bemerkt und 2 Stunden später gemeldet (`⟨30, 32⟩`), ist die Meldung für QTSP nach dem Wortlaut von Art. 24 Abs. 2 Buchst. fb bereits objektiv verfristet (`.nein`), während sie für nichtqualifizierte Anbieter und unter NIS-2 innerhalb der Höchstfrist liegt — wobei die Unverzüglichkeit offen bleibt (`.offen`, bewiesen in `spaltung_meldeuhr_vorfall_vs_kenntnis`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Normkollision bzw. redaktionelle Spaltung zwischen zwei parallel novellierten EU-Rechtsakten (`K`). Die Wirkung ist `W2`, weil eine teleologische Auslegung (Unmöglichkeit der Meldung vor Kenntnis, *impossibilium nulla obligatio*, sowie Gleichlauf mit Art. 19a eIDAS und Art. 23 Abs. 4 UAbs. 2 NIS-2) in der Praxis korrigierend herangezogen werden kann, der strengere Wortlaut des Art. 24 Abs. 2 Buchst. fb jedoch ein spürbares Auslegungs- und Sanktionsrisiko schafft.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte redaktionelle Inkohärenz aus dem parallelen Gesetzgebungsverfahren von eIDAS 2.0 (VO (EU) 2024/1183) und NIS-2 (RL (EU) 2022/2555). Eine teleologische Reduktion auf Kenntnisnahme (oder zumindest Unverschuldetheit bei fehlender Erkennbarkeit) ist im unionsrechtlichen Verhältnismäßigkeitsgrundsatz angelegt, aber im Normtext des Art. 24 Abs. 2 Buchst. fb nicht kodifiziert.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bewertet eingehaltene Höchstfristen wegen des unbestimmten Rechtsbegriffs unverzüglich ehrlich als `.offen` (`rechtzeitig_nie_ja`), niemals als `.ja`; die Spaltung des Fristbeginns zwischen `.vorfall` und `.kenntnis` (`spaltung_meldeuhr_vorfall_vs_kenntnis`, `qualifiziert_strenger`) folgt exakt dem amtlichen Text.

<a id="eu-bef-021"></a>
### EU-BEF-021 — Amtssprachen-Divergenz DE (`≤ 240`/`120` Min.) vs. EN/FR (`< 240`/`120` Min.) an der Grenzminute

- **Rechtsakt / CELEX:** Fluggastrechte-VO (EG) Nr. 261/2004 (`32004R0261`)
- **Normstelle:** Art. 5 Abs. 1 Buchst. c Ziff. ii und iii
- **Fassung / Stand:** ABl. L 46 vom 17. 2. 2004 (`32004R0261`), Stand 10. 12. 2026; Geltung bis: 22. 10. 2027 (Änderungs-VO (EU) 2026/2202 veröffentlicht 2. 10. 2026, gilt ab 23. 10. 2027; Abgleich ausstehend)
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Flug/AnnullierungUndVerspaetung.lean` (`theorem sprachfassung_art5_1c_abweichung_genau_an_grenze`, `theorem annullierung_ausgleich_und_umstaende_definition`)
- **Externe Belege:** Englische und französische Amtsblattfassung von Art. 5 Abs. 1 Buchst. c Ziff. ii–iii VO (EG) Nr. 261/2004, ABl. L 46 vom 17. 2. 2004, ELI `http://data.europa.eu/eli/reg/2004/261/oj` (EN: „less than four hours“ / „less than two hours“; FR: „moins de quatre heures“ / „moins de deux heures“); Änderungs-VO (EU) 2026/2202, ABl. L 2026/2202 vom 2. 10. 2026, ELI `http://data.europa.eu/eli/reg/2026/2202/oj`
- **Sachverhalt & Auslösefall (AK-3):** Bei einer Flugannullierung 7–13 Tage vor Abflug mit Ersatzbeförderung, die exakt `120 Minuten` früher abfliegt und exakt `240 Minuten` nach der planmäßigen Ankunftszeit landet (Ziff. ii; analog exakt `60` / `120 Minuten` bei Unterrichtung < 7 Tage in Ziff. iii), entfällt der Art.-7-Ausgleichsanspruch nach der deutschen Fassung („höchstens vier Stunden“ / „höchstens zwei Stunden“, also `≤`), besteht aber nach der englischen und französischen Fassung (`<`). Betroffen ist ausschließlich die exakte Grenzminute (240 bzw. 120 Min.).
- **Wirkung & Begründung (AK-2):** Ursache ist eine echte Abweichung verbindlicher EU-Amtssprachen (`S`). Die Wirkung ist `W2`, weil ausschließlich die exakte Grenzminute betroffen ist (marginale Fallgruppe) und das Unionsrecht für Sprachabweichungen feste Auslegungsregeln bereithält.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte Sprachfassungsabweichung. Verbindlichkeit aller EU-Amtssprachen folgt für das Sekundärrecht aus VO Nr. 1/1958 (i.V.m. Art. 55 EUV für die Verträge); nach gefestigter EuGH-Rechtsprechung gibt keine Sprachfassung den Ausschlag, sondern Systematik und Sinn und Zweck der Regelung (Verbraucherschutzziel der VO 261/2004 spricht eher für EN/FR). Eine amtliche Berichtigung der deutschen Fassung von 2004 ist nicht erfolgt; ab 23. 10. 2027 ist die Änderung durch VO (EU) 2026/2202 zu prüfen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet beide Sprachfassungen über den Parameter `SprachfassungArt5` explizit nebeneinander ab und beweist die Divergenz punktgenau an den Grenzminuten 240 und 120.

<a id="eu-bef-022"></a>
### EU-BEF-022 — Transparenzbruch zwischen Verordnungswortlaut (kein Art. 7 bei Verspätung) und EuGH-*Sturgeon*

- **Rechtsakt / CELEX:** Fluggastrechte-VO (EG) Nr. 261/2004 (`32004R0261`)
- **Normstelle:** Art. 6 Abs. 1 i.V.m. Art. 7
- **Fassung / Stand:** ABl. L 46 vom 17. 2. 2004 (`32004R0261`), Stand 10. 12. 2026; Geltung bis: 22. 10. 2027 (Änderungs-VO (EU) 2026/2202 veröffentlicht 2. 10. 2026, gilt ab 23. 10. 2027; Abgleich ausstehend)
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Flug/AnnullierungUndVerspaetung.lean` (`theorem wortlaut_vs_sturgeon_weichen_ab`, `theorem verspaetung_ausgleich_massgeblich_grenzen`, `theorem lesarten_einig_unter_drei_stunden`)
- **Sachverhalt & Auslösefall (AK-3):** Erreicht ein nicht annullierter Flug sein Endziel mit mindestens `180 Minuten` (3 Stunden) Ankunftsverspätung (ohne außergewöhnliche Umstände nach Art. 5 Abs. 3), verweist der kodifizierte Wortlaut von Art. 6 Abs. 1 ausschließlich auf Betreuung (Art. 9) und ab 5 Stunden Abflugverspätung auf Erstattung (Art. 8), niemals aber auf die Ausgleichszahlung nach Art. 7. Nach gefestigter EuGH-Rechtsprechung (*Sturgeon*, C-402/07; *Nelson*, C-581/10) steht Fluggästen ab exakt 180 Min. Ankunftsverspätung gleichwohl Art. 7 zu.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Abweichung zwischen kodifiziertem Verordnungswortlaut und richterlicher Rechtsfortbildung (`U`). Die Wirkung ist `W2`, weil im *angewandten* Unionsrecht seit *Sturgeon* und *Nelson* gerade keine Schutzlücke besteht — es liegt ein reines Transparenz- und Rechtsanwendungsrisiko bei rein wortlautbasierter Lektüre oder Automatisierung der noch bis 22. 10. 2027 geltenden Fassung vor (ab 23. 10. 2027 greift die am 2. 10. 2026 im Amtsblatt veröffentlichte Änderungs-VO (EU) 2026/2202).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ursprünglich wohl bewusste Beschränkung von Art. 7 auf Annullierung/Nichtbeförderung im Text von 2004, vom EuGH jedoch aus Gleichbehandlungsgründen (Art. 20 GRCh) durch ständige Rechtsprechung (*Sturgeon* 2009, *Nelson* 2012) korrigiert. Unter 180 Min. Ankunftsverspätung stimmen Wortlaut und Rechtsprechung überein (`lesarten_einig_unter_drei_stunden`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell kennzeichnet `Lesart.eughSturgeon` klar als allein maßgebliches geltendes Unionsrecht und führt `Lesart.wortlautArt6` ausschließlich zur Dokumentation der Abweichung ab 180 Minuten mit.

<a id="eu-bef-023"></a>
### EU-BEF-023 — Asymmetrische Open-Source-Spaltung zwischen KI-Systemen und GPAI-Modellen

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 2 Abs. 12 vs. Art. 53 Abs. 2 und Art. 54 Abs. 6
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art2_12_opensource_schliesst_gpai_nicht_aus_definition`, `theorem art2_12_opensource_befreit_nicht_bei_art5_hochrisiko_art50_definition`), `EuLawLean/AIAct/HochrisikoUndGPAI.lean` (`theorem gpai_opensource_ohne_systemisches_risiko_definition`, `theorem gpai_opensource_mit_systemischem_risiko_keine_ausnahme_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Die Open-Source-Ausnahmen der KI-Verordnung folgen zwei unterschiedlichen Regimen: Art. 2 Abs. 12 gilt ausschließlich für KI-*Systeme* (und entfällt bei Art. 5, Hochrisiko oder Art. 50), nicht jedoch für GPAI-*Modelle* (`art2_12_opensource_schliesst_gpai_nicht_aus_definition`). Für Open-Source-GPAI-Modelle ohne systemisches Risiko (< 10^25 FLOPs) entfallen über Art. 53 Abs. 2 und Art. 54 Abs. 6 zwar technische Dokumentation, nachgelagerte Informationen und die Benennung eines Bevollmächtigten, nicht aber Urheberrechtsstrategie (Art. 53 Abs. 1 Buchst. c) und Trainingsdaten-Zusammenfassung (Buchst. d); bei systemischem Risiko entfällt jede Open-Source-Befreiung.
- **Wirkung & Begründung (AK-2):** Ursache ist eine mehrstufige Systemspaltung zwischen Modell- und Systemebene (`K`). Die Wirkung ist `W2`, weil es sich um eine bewusste gesetzgeberische Differenzierung handelt, deren praktische Folgen stark von der Abgrenzung zwischen KI-System und GPAI-Modell abhängen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste zweispurige Gesetzgebungsentscheidung des Unionsgesetzgebers (Art. 2 Abs. 12 für Systeme vs. Art. 53 Abs. 2 und Art. 54 Abs. 6 für GPAI-Modelle). Ein pauschales Open-Source-Privileg existiert weder für Hochrisiko-/Art.-5-/Art.-50-Systeme noch für Urheberrechts- und Trainingsdatentransparenz bei GPAI-Modellen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Alle Ausnahmen und Rückausnahmen sind wörtlich in Art. 2 Abs. 12, Art. 53 Abs. 2 und Art. 54 Abs. 6 geregelt und in den genannten Definitionssätzen bewiesen.

<a id="eu-bef-024"></a>
### EU-BEF-024 — Zeitlicher Verweisbruch bei Echtzeit-Biometrie (Art. 5 ab 2025 vs. Art. 49/27 erst 2026/2027)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 5 Abs. 2 UAbs. 2, Abs. 3 UAbs. 1 Satz 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. a, c
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art5_echtzeit_biometrie_grenzen`, `theorem art113_stichtage_beidseitig`)
- **Sachverhalt & Auslösefall (AK-3):** Kapitel II (Art. 5) gilt seit dem `2. 2. 2025` (Art. 113 Abs. 3 Buchst. a). Die enge Strafverfolgungs-Ausnahme für biometrische Echtzeit-Fernidentifizierung in Art. 5 Abs. 2 UAbs. 2 Satz 2 setzt jedoch kumulativ voraus, dass eine Grundrechte-Folgenabschätzung gemäß Art. 27 abgeschlossen und das System gemäß Art. 49 in der EU-Datenbank registriert wurde. Nach der konsolidierten Fassung gilt Art. 49 aber erst ab dem `2. 8. 2026` (Art. 113 Abs. 2) und Art. 27 (Kapitel III Abschnitt 3) erst ab dem `2. 12. 2027` (Art. 113 Abs. 3 Buchst. c Ziff. i).
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Verweisbruch zwischen gestaffelten Anwendungsstichtagen (`K`). Die Wirkung ist `W2`, weil es sich um ein zeitlich befristetes Übergangs- und Auslegungsrisiko handelt (bis 2. 12. 2027), das von einer vorwegnehmenden Anwendung oder behördlichen Übergangsauslegung abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Planwidrige zeitliche Verwerfung, die durch die Verschiebung von Kapitel III Abschnitte 1–3 durch VO (EU) 2026/1744 bis zum 2. 12. 2027 noch verlängert wurde. Die dringlichkeitsbezogene Ausnahmeregelung für die unverzüglich nachzuholende EU-Registrierung steht in **Art. 5 Abs. 2 UAbs. 2 Satz 3**; die davon getrennte 24-Stunden-Eilgenehmigung steht in **Art. 5 Abs. 3 UAbs. 1 Satz 2**. Beide lösen jedoch den fehlenden Geltungsbeginn von Art. 49 bzw. Art. 27 im Übergangszeitraum nicht auf.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das zeitliche Auseinanderfallen folgt exakt aus Art. 5 Abs. 2 UAbs. 2 und Art. 113; das Lean-Modell entscheidet die Übergangsfrage nicht einseitig, sondern liefert bei fehlender Registrierung vor dem 2. 8. 2026 bzw. fehlender Folgenabschätzung vor dem 2. 12. 2027 ehrlich `.offen` (`art5_echtzeit_biometrie_grenzen`).

<a id="eu-bef-025"></a>
### EU-BEF-025 — Auslegungsdivergenz bei der Hochrisiko-Selbsteinstufungsausnahme nach Art. 6 Abs. 3

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 6 Abs. 3 UAbs. 1–3 und Abs. 4 i.V.m. Anhang III
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/HochrisikoUndGPAI.lean` (`theorem art6_anhangIII_grenzen_und_lesarten`, `theorem art6_3_profiling_immer_hochriskant_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 6 Abs. 3 UAbs. 1 gilt ein in Anhang III genanntes KI-System abweichend von Abs. 2 nicht als hochriskant, wenn es kein erhebliches Risiko für Gesundheit, Sicherheit oder Grundrechte birgt; UAbs. 2 bestimmt, dass UAbs. 1 gilt, wenn eine der Bedingungen Buchst. a bis d erfüllt ist (z. B. Buchst. a: „eine eng gefasste Verfahrensaufgabe“). Ist bei einem HR-System (Anhang III Nr. 4) zwar Buchst. a erfüllt, die Risikofreiheit nach UAbs. 1 aber ungeklärt (`.offen`), liefert die kumulative Lesart (`LesartArt6Abs3.kumulativ`) `.offen`, während die Konkretisierungslesart (`LesartArt6Abs3.konkretisierung`) das System bereits als nicht hochriskant (`.nein`) aus dem Hochrisiko-Regime herausnimmt (`art6_anhangIII_grenzen_und_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine strukturelle Auslegungsmehrdeutigkeit an der Schnittstelle von UAbs. 1 und UAbs. 2 (`U`). Die Wirkung ist `W2`, weil die Selbsteinstufungsausnahme bewusst vorgesehen wurde, aber bis zur Klärung durch Leitlinien (Art. 6 Abs. 5) und Gerichte Auslegungs- und Missbrauchsrisiken birgt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusst eingefügter Filter mit zweifacher Gegenregel: (1) Nimmt das System ein Profiling natürlicher Personen vor, ist es nach Art. 6 Abs. 3 UAbs. 3 unter *beiden* Lesarten zwingend hochriskant (`art6_3_profiling_immer_hochriskant_definition`). (2) Jeder Anbieter, der sich auf Art. 6 Abs. 3 beruft, muss seine Bewertung vor Inverkehrbringen dokumentieren und nach Art. 6 Abs. 4 i.V.m. Art. 49 Abs. 2 registrieren.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Spannungsverhältnis zwischen UAbs. 1 und UAbs. 2 ist im Verordnungswortlaut angelegt; das Lean-Modell bildet beide Auslegungen über `LesartArt6Abs3` nebeneinander ab und trennt die objektive Hochrisiko-Einordnung sauber von der an die Anbieterauffassung anknüpfenden Dokumentationspflicht des Abs. 4.

<a id="eu-bef-026"></a>
### EU-BEF-026 — Einjährige Bußgeld- und Vollzugslücke bei GPAI-Pflichten (2025/2026)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 88–94, Art. 101 Abs. 1, Art. 111 Abs. 3 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. b
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026 (Übergangslücke 2. 8. 2025–1. 8. 2026 inzwischen abgelaufen; Art. 111 Abs. 3 gilt bis 2. 8. 2027)
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/TransparenzUndSanktionen.lean` (`theorem art101_gpai_bussgeld_grenzen`), `EuLawLean/AIAct/HochrisikoUndGPAI.lean` (`theorem gpai_schwellen_und_widerlegung`), `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art113_stichtage_beidseitig`)
- **Sachverhalt & Auslösefall (AK-3):** Die materiellen Pflichten für Anbieter neuer GPAI-Modelle (Kapitel V, Art. 51–56) gelten seit dem `2. 8. 2025` (Art. 113 Abs. 3 Buchst. b). Sowohl die Kommissions-Geldbußen nach Art. 101 („mit Ausnahme des Artikels 101“) als auch die ausschließlichen Aufsichts-, Auskunfts-, Bewertungs- und Durchsetzungsbefugnisse der Kommission in **Art. 88 bis 94** (die in **Kapitel IX Abschnitt 5** stehen, der in Art. 113 Buchst. b nicht aufgeführt ist) wurden jedoch erst ein Jahr später zum allgemeinen Geltungsbeginn am `2. 8. 2026` (Art. 113 Abs. 2) anwendbar. Für ein ab dem 2. 8. 2025 in Verkehr gebrachtes GPAI-Modell bestanden daher zwischen 2. 8. 2025 und 1. 8. 2026 materielle Kapitel-V-Pflichten ohne anwendbare Kommissions-Durchsetzungs- und Bußgeldbefugnisse (`art101_gpai_bussgeld_grenzen`). Für vor dem 2. 8. 2025 in Verkehr gebrachte GPAI-Modelle gewährt Art. 111 Abs. 3 zudem eine Übergangsfrist bis zum `2. 8. 2027`.
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Systembruch zwischen Pflichtenbeginn und Durchsetzungs-/Sanktionsbeginn (`K`). Die Wirkung ist `W2`, weil der zeitliche Versatz für Art. 101 bewusst als einjährige Schonfrist angelegt und zeitlich auf das Fenster 2025/2026 begrenzt war (seit 2. 8. 2026 sind Kapitel IX Abschnitt 5 und Art. 101 voll anwendbar).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für Art. 101 war der Aufschub bis 2. 8. 2026 ausdrücklich gewollt („mit Ausnahme des Artikels 101“); die gleichzeitige Nichtaufnahme von Kapitel IX Abschnitt 5 (Art. 88–94) in Art. 113 Buchst. b bewirkte jedoch darüber hinaus, dass auch die Untersuchungs- und Anordnungsbefugnisse der Kommission im ersten Jahr fehlten. Seit dem 2. 8. 2026 ist diese Vollzugslücke geschlossen; nationale Durchsetzung ist wegen Art. 88 Abs. 1 (ausschließliche Kommissionszuständigkeit) nicht vorgesehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist die beidseitigen Stichtage 2. 8. 2025, 2. 8. 2026 und 2. 8. 2027 unmittelbar aus Art. 111 Abs. 3 und Art. 113; die Einzelheiten der Untersuchungsbefugnisse nach Art. 88–94 sind im Lean-Modell nicht separat formalisiert, aber gegen `sources/extracts/02024R1689-20260727.txt` geprüft.

<a id="eu-bef-027"></a>
### EU-BEF-027 — Ungeklärter Null-Umsatz-Grenzfall bei KMU- und Midcap-Bußgelddeckeln (`min(Festbetrag, p % × 0)`)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 99 Abs. 6 und Abs. 6a i.V.m. Art. 99 Abs. 3–5
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/TransparenzUndSanktionen.lean` (`theorem art99_stufen_und_kmu_midcap_umkehr`, `theorem art99_kmu_nie_hoeher_als_grossunternehmen`)
- **Sachverhalt & Auslösefall (AK-3):** Während für Großunternehmen nach Art. 99 Abs. 3–5 der *höhere* Wert aus Festbetrag und Umsatzprozentsatz gilt, ordnet Art. 99 Abs. 6 für KMU einschließlich Start-up-Unternehmen in Abs. 3, 4 und 5 jeweils den *niedrigeren* Betrag an — und Art. 99 Abs. 6a (eingefügt durch VO (EU) 2026/1744 ab 27. 7. 2026) erstreckt dies für kleine Midcaps auf Abs. 4 und 5 (nicht auf Abs. 3). Für ein neu gegründetes Start-up mit `0 EUR` Vorjahresumsatz regelt der Wortlaut nicht, wie der Prozentdeckel zu behandeln ist: In `art99_stufen_und_kmu_midcap_umkehr` weichen bei einem Verstoß gegen Art. 50 (`transparenzArt50Abs4g`) und 1 EUR Bußgeld die strikte Wortlautannahme (`LesartArt99Nullumsatz.wortlaut` → `.nein`, da `min(15 Mio. EUR, 3 % × 0) = 0`) und die offene Auslegung (`ohneVorjahresumsatzOffen` → `.offen`) voneinander ab.
- **Wirkung & Begründung (AK-2):** Ursache ist eine planwidrige Regelungs- und Auslegungsunklarheit im Null-Umsatz-Grenzfall (`U`). Die Wirkung ist `W2`, weil Behörden und Gerichte den Grenzfall über Art. 99 Abs. 1 („wirksam, verhältnismäßig und abschreckend“) oder den funktionalen Unternehmensbegriff lösen dürften, der Wortlaut bis zu einer Klärung aber Rechtsunsicherheit lässt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste KMU-Privilegierung in Art. 99 Abs. 6 und 6a, jedoch ohne ausdrückliche Sonderregel für fehlenden Vorjahresumsatz. Gegenregeln: (1) Art. 99 Abs. 1 verlangt wirksame, verhältnismäßige und abschreckende Sanktionen (einschließlich nichtmonetärer Maßnahmen); (2) der funktionale Unternehmensbegriff des EuGH (wirtschaftliche Einheit) verhindert bei Konzerntöchtern regelmäßig einen 0-EUR-Deckel; (3) für kleine Midcaps bleibt bei Art.-5-Verstößen (Abs. 3) ausdrücklich der höhere Betrag anwendbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell kennzeichnet `LesartArt99Nullumsatz` ausdrücklich als **Modellannahme** für einen im Verordnungswortlaut nicht geregelten Grenzfall; das bewiesene Beispiel betrifft `transparenzArt50Abs4g` (Art. 99 Abs. 4 Buchst. g) und legt keinen Mindestbetrag eigenmächtig fest.

<a id="eu-bef-028"></a>
### EU-BEF-028 — 25-%-Erheblichkeitsschwelle für andere touristische Leistungen steht nur im Erwägungsgrund

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 3 Nr. 2 UAbs. 2 Buchst. a und Art. 3 Nr. 5 UAbs. 2 i.V.m. ErwG 18
- **Fassung / Stand:** ABl. L 326 vom 11. 12. 2015 (`32015L2302`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Pauschalreise/BegriffeUndGeltung.lean` (`theorem erheblicher_anteil_lesarten_und_grenzen`)
- **Externe Belege:** ErwG 18 RL (EU) 2015/2302, ABl. L 326 vom 11. 12. 2015, ELI `http://data.europa.eu/eli/dir/2015/2302/oj` (auch im lokalen Extrakt `sources/extracts/32015L2302.txt` enthalten)
- **Sachverhalt & Auslösefall (AK-3):** Kombiniert ein Hotel eine Übernachtung mit einer anderen touristischen Leistung (z. B. Skipass oder Konzertkarte), hängt die Einstufung als Pauschalreise (Art. 3 Nr. 2 UAbs. 2 Buchst. a) oder VRL (Art. 3 Nr. 5 UAbs. 2) davon ab, ob diese Nebenleistung einen erheblichen Anteil am Gesamtwert ausmacht. Die konkrete Schwelle von `25 %` steht jedoch ausschließlich im rechtlich unverbindlichen ErwG 18 („Machen andere touristische Leistungen 25 % oder mehr des Werts der Kombination aus“), nicht im verfügenden Teil des Art. 3.
- **Wirkung & Begründung (AK-2):** Ursache ist ein unbestimmter Rechtsbegriff ohne kodifizierte Zahlengrenze im Artikeltext (`U`). Die Wirkung ist `W2`, weil die konkrete Grenzziehung (etwa bei 24 % vs. 25 % Wertanteil) von nationaler Umsetzung und richterlicher Auslegung abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Flexibilitätsentscheidung des Richtliniengebers, den Richtwert nur im Erwägungsgrund zu nennen. ErwG 18 dient dem EuGH und nationalen Gerichten als anerkannte Auslegungshilfe; unabhängig vom Wertanteil greift eine Pauschalreise nach Art. 3 Nr. 2 UAbs. 2 Buchst. a zudem dann, wenn die Nebenleistung als wesentliches Merkmal der Kombination beworben wird oder sonst darstellt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt ehrlich zwischen der an ErwG 18 angelehnten 25-%-Lesart und der offenen Wortlaut-Lesart (`.offen`), die keine starre Zahl aus dem Erwägungsgrund in den Artikeltext projiziert.

<a id="eu-bef-029"></a>
### EU-BEF-029 — Mitgliedstaatliche Widerrufs-Öffnungsklausel bei Außergeschäftsraumverträgen trotz Vollharmonisierung

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 12 Abs. 5 i.V.m. Art. 4
- **Fassung / Stand:** ABl. L 326 vom 11. 12. 2015 (`32015L2302`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Pauschalreise/PreisUndRuecktritt.lean` (`theorem ruecktritt_und_widerruf_option_definition`, `theorem erstattung_und_widerruf_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Trotz des Grundsatzes der Vollharmonisierung in Art. 4 („Sofern diese Richtlinie nichts anderes bestimmt“) erlaubt Art. 12 Abs. 5 den Mitgliedstaaten ausdrücklich, bei außerhalb von Geschäftsräumen geschlossenen Pauschalreiseverträgen in ihren nationalen Rechtsvorschriften zu bestimmen, „dass der Reisende das Recht hat, den Pauschalreisevertrag innerhalb einer Frist von 14 Tagen ohne Angabe von Gründen zu widerrufen“. Ob ein 14-tägiges kostenloses Widerrufsrecht bei einem Haustür-Reisevertrag besteht, hängt daher vom jeweiligen Umsetzungsstaat ab.
- **Wirkung & Begründung (AK-2):** Ursache ist eine ausdrückliche nationale Öffnungsklausel mit Umsetzungsgefälle (`U`). Die Wirkung ist `W2`, weil es sich um eine bewusste Regelungsentscheidung des Gesetzgebers handelt, die zu unterschiedlichem Verbraucherschutz zwischen Mitgliedstaaten führt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ausdrücklich gewollte Öffnungsklausel im Rahmen von Art. 4 („Sofern diese Richtlinie nichts anderes bestimmt“). Unabhängig vom Widerrufsrecht bleibt das jederzeitige Rücktrittsrecht des Reisenden vor Reisebeginn nach Art. 12 Abs. 1 (gegen angemessene Rücktrittsgebühr) bzw. Abs. 2 (kostenfrei bei unvermeidbaren, außergewöhnlichen Umständen) unionsweit gewährleistet.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die mitgliedstaatliche Umsetzungsoption explizit als Parameter ab und entscheidet nicht pauschal für ein einheitliches Unions-Widerrufsrecht.

<a id="eu-bef-030"></a>
### EU-BEF-030 — Ökodesign-gebundener 10-Kategorien-Katalog in Anhang II klammert übrige Alltagswaren aus

- **Rechtsakt / CELEX:** Richtlinie zur Förderung der Reparatur von Waren (EU) 2024/1799 (`32024L1799`)
- **Normstelle:** Art. 1 Abs. 3 i.V.m. Art. 3, Art. 5 Abs. 1, 9, Art. 6 und Anhang II
- **Fassung / Stand:** ABl. L 2024/1799 vom 10. 7. 2024 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RechtAufReparatur/Reparaturpflicht.lean` (`theorem anspruch_grenzen`), `EuLawLean/RechtAufReparatur/FormularUndPlattform.lean` (`theorem art6_informationspflicht_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Verlangt ein Verbraucher außerhalb der gesetzlichen Verkäufergewährleistung vom Hersteller die Reparatur einer Ware, die nicht unter die 10 in Anhang II aufgeführten Rechtsakte der Union fällt — etwa eines Laptops, Druckers, einer Kaffeemaschine, von Möbeln oder Textilien (während z. B. Fernseher und Monitore unter Anhang II Nr. 4 „Elektronische Displays: Verordnung (EU) 2019/2021“ fallen) —, besteht nach Art. 1 Abs. 3 i.V.m. Art. 5 Abs. 1 weder eine unionsrechtliche Hersteller-Reparaturpflicht noch eine Hersteller-Informationspflicht nach Art. 6 (`anspruch_grenzen`, `art6_informationspflicht_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine gegenständliche Anwendungsbereichsgrenze (`L`). Die Wirkung ist `W2`, weil der Unionsgesetzgeber die dynamische Anknüpfung an unionsrechtliche Ökodesign-Reparierbarkeitsanforderungen bewusst gewählt hat (ErwG 22) und die künftige Abdeckung von weiteren Produktrechtsakten nach der Ökodesign-VO (EU) 2024/1781 abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Systementscheidung (ErwG 22 und 46): (1) Art. 5 Abs. 9 enthält keine bloße Kann-Ermächtigung, sondern eine **Pflicht** der Kommission („Die Kommission erlässt diese delegierten Rechtsakte unverzüglich nach der Veröffentlichung des betreffenden Rechtsakts der Union, und spätestens zwölf Monate nach dieser Veröffentlichung“), Anhang II bei neuen unionsrechtlichen Reparierbarkeitsanforderungen dynamisch zu erweitern. (2) Innerhalb der Verkäufergewährleistung gilt die 12-monatige Haftungsverlängerung bei Wahl der Reparatur (Art. 16 Nr. 2 / Art. 10 Abs. 2a RL (EU) 2019/771) unabhängig von Anhang II. (3) Außerhalb der Gewährleistung steht Art. 3 (Vollharmonisierung) abweichenden nationalen Reparaturpflichten im harmonisierten Bereich entgegen (vgl. ErwG 46).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Katalog der 10 Produktrechtsakte stammt wörtlich aus Anhang II der RL (EU) 2024/1799 (Fassung 10. 7. 2024); künftige delegierte Rechtsakte der Kommission nach Art. 5 Abs. 9 sind naturgemäß noch nicht Bestandteil des geprüften Texts.

<a id="eu-bef-031"></a>
### EU-BEF-031 — Opt-in-Ausgestaltung des Europäischen Reparaturformulars macht Kostenfreiheit und 30-Tage-Bindung freiwillig

- **Rechtsakt / CELEX:** Richtlinie zur Förderung der Reparatur von Waren (EU) 2024/1799 (`32024L1799`)
- **Normstelle:** Art. 4 Abs. 1, 2, 3 und 5
- **Fassung / Stand:** ABl. L 2024/1799 vom 10. 7. 2024 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RechtAufReparatur/FormularUndPlattform.lean` (`theorem diagnose_gebuehr_grenzen`, `theorem formular_30_tage_grenze`)
- **Sachverhalt & Auslösefall (AK-3):** Die Bereitstellung des Europäischen Formulars für Reparaturinformationen nach Art. 4 Abs. 1 ist ausdrücklich freiwillig („Reparaturbetriebe können dem Verbraucher das Europäische Formular für Reparaturinformationen nach Anhang I zur Verfügung stellen“). Nur wenn der Reparaturbetrieb das Formular tatsächlich ausstellt, greifen die Kostenfreiheit des Formulars nach **Art. 4 Abs. 2** (vorbehaltlich vorab mitgeteilter Diagnosekosten nach Art. 4 Abs. 3) sowie die 30-tägige Bindung an die angegebenen Reparaturbedingungen nach Art. 4 Abs. 5. Nutzt ein Betrieb das Formular nicht, entstehen diese spezifischen Formularwirkungen nicht.
- **Wirkung & Begründung (AK-2):** Ursache ist ein freiwilliges Opt-in-Design (`L`). Die Wirkung ist `W2`, weil es sich um eine bewusste gesetzgeberische Opt-in-Entscheidung handelt (vgl. ErwG 23) und die allgemeinen vorvertraglichen Informationspflichten unberührt bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Opt-in-Entscheidung des Gesetzgebers (ErwG 23; Anreizwirkung über Erfüllungsfiktion für Informationspflichten in Art. 4 Abs. 6). Gegenregeln: Die allgemeinen Informations- und Preisangabenpflichten nach der Verbraucherrechte-RL 2011/83/EU sowie die Hersteller-Reparaturpflicht nach Art. 5 (für Anhang-II-Waren) bleiben unabhängig von Art. 4 bestehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Freiwilligkeit folgt unmittelbar aus Art. 4 Abs. 1 und ist im Lean-Modell über den Parameter `formularBereitgestellt` abgebildet; die allgemeinen Pflichten aus RL 2011/83/EU sind dort nicht mitformalisiert.

<a id="eu-bef-032"></a>
### EU-BEF-032 — Persönlichkeitsrechte und Verleumdung bleiben seit 2007 trotz Prüfauftrag vollständig vom Kollisionsrecht ausgeschlossen

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`)
- **Normstelle:** Art. 1 Abs. 2 Buchst. g i.V.m. Art. 30 Abs. 2
- **Fassung / Stand:** ABl. L 199 vom 31. 7. 2007 (`32007R0864`), Stand 10. 12. 2026; Prüftermin: nach Folgemaßnahmen zu COM(2025) 20 final
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/GeltungUndDelikt.lean` (`theorem art1_2_g_persoenlichkeitsrechte_immer_ausgeschlossen`)
- **Externe Belege:** Bericht der Kommission an das Europäische Parlament, den Rat und den Europäischen Wirtschafts- und Sozialausschuss über die Anwendung der Rom-II-Verordnung, `COM(2025) 20 final` vom 31. 1. 2025 (ohne Legislativvorschlag zu Persönlichkeitsrechten); Art. 7 Nr. 2 VO (EU) Nr. 1215/2012 (Brüssel Ia) sowie EuGH, *eDate Advertising*, verb. Rs. C-509/09 und C-161/10, und *Bolagsupplysningen*, Rs. C-194/16; Art. 82 DSGVO (`02016R0679-20160504`).
- **Sachverhalt & Auslösefall (AK-3):** Art. 1 Abs. 2 Buchst. g nimmt „außervertragliche Schuldverhältnisse aus der Verletzung der Privatsphäre oder der Persönlichkeitsrechte, einschließlich der Verleumdung“ vollständig vom Anwendungsbereich der Rom-II-Verordnung aus (`art1_2_g_persoenlichkeitsrechte_immer_ausgeschlossen`). Obwohl Art. 30 Abs. 2 die Kommission verpflichtet hatte, „bis spätestens 31. Dezember 2008 eine Untersuchung“ samt kollisionsrechtlicher Bewertung (u. a. im Verhältnis zur Pressefreiheit) vorzulegen, besteht die Bereichsausnahme auch nach dem Anwendungsbericht `COM(2025) 20 final` vom 31. 1. 2025 unverändert fort.
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste sachliche Bereichsausnahme (`L`), die mangels unionsrechtlicher Harmonisierung zu Rechtszersplitterung und „Libel Tourism“-Anreizen führt. Die Wirkung ist `W2`, weil der Verordnungsgeber mangels politischer Einigung über Medien- und Meinungsfreiheitsstandards bewusst von einer Regelung absah und stattdessen nur eine Prüf- und Berichtspflicht aufnahm.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Bereichsausnahme des Verordnungsgebers (Art. 1 Abs. 2 Buchst. g) bei gleichzeitiger Revisionsklausel in Art. 30 Abs. 2. Gegenregeln außerhalb von Rom II: (1) Für die internationale Zuständigkeit greift Art. 7 Nr. 2 Brüssel Ia (inkl. Mosaikprinzip bzw. Gesamtschadenszuständigkeit am Mittelpunkt der Interessen nach EuGH *eDate Advertising* und *Bolagsupplysningen*); (2) für datenschutzrechtliche Persönlichkeitsbeeinträchtigungen besteht mit Art. 82 DSGVO eine unmittelbar anwendbare harmonisierte Anspruchsgrundlage; im Übrigen entscheiden die unharmonisierten Kollisionsrechte der Mitgliedstaaten.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art1_2_g_persoenlichkeitsrechte_immer_ausgeschlossen` beweist unmittelbar die zwingende Ausklammerung aus dem Anwendungsbereich; die politischen Folgedokumente und Brüssel-Ia-Zuständigkeitsregeln liegen außerhalb der Verordnung und sind in `Externe Belege` dokumentiert.

<a id="eu-bef-033"></a>
### EU-BEF-033 — Dreifach negative Produkthaftungskaskade lässt Auffangstatut im Wortlaut offen

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`)
- **Normstelle:** Art. 5 Abs. 1
- **Fassung / Stand:** ABl. L 199 vom 31. 7. 2007 (`32007R0864`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/Sonderdelikte.lean` (`theorem art5_1_kaskade_dreifach_negativ_offen`, `theorem art5_produkthaftung_beispiele`)
- **Externe Belege:** Haager Übereinkommen über das auf die Produkthaftpflicht anzuwendende Recht vom 2. 10. 1973 (bleibt nach Art. 28 Abs. 1 Rom-II-VO u. a. in FR, NL, ES, LU, FI, SI und HR vorrangig anwendbar).
- **Sachverhalt & Auslösefall (AK-3):** Haben Haftpflichtiger und Geschädigter keinen gemeinsamen gewöhnlichen Aufenthalt (Art. 4 Abs. 2) und wurde das Produkt weder im Aufenthaltsstaat des Geschädigten (Art. 5 Abs. 1 Buchst. a), noch am Erwerbsort (Buchst. b), noch am Schadenseintrittsstaat (Buchst. c) durch den Hersteller bzw. mit dessen Zustimmung in den Verkehr gebracht (dreifach negative Kaskade — z. B. bei eigenmächtigem Grau-/Reimport oder Mitbringen durch Dritte), liefert die Anknüpfungsleiter der Buchstaben a–c kein Ergebnis. Der Wortlaut des Art. 5 Abs. 1 UAbs. 2 ordnet das Recht des gewöhnlichen Aufenthalts des Haftpflichtigen jedoch ausdrücklich nur für den Fall fehlender Vorhersehbarkeit eines Inverkehrbringens in einem Staat an, „dessen Recht nach den Buchstaben a, b oder c anzuwenden ist“ — nicht ausdrücklich für das Fehlen jeglichen Inverkehrbringens in allen drei Staaten (`art5_1_kaskade_dreifach_negativ_offen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine auslegungsbedürftige Lücke im Wortlaut der Kaskadenanknüpfung (`U`). Die Wirkung ist `W2`, weil die dreifach negative Konstellation in der Praxis als Auslegungs- und Systemfrage zwischen Rückgriff auf die Grundnorm (Art. 4 Abs. 1) und Analogie zu Art. 5 Abs. 1 UAbs. 2 gelöst wird und keine einseitig gestaltbare Umgehung eröffnet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ungeklärte Auslegungsfrage ohne EuGH-Entscheidung (Abgrenzung zwischen planmäßigem Rückfall auf Art. 4 Abs. 1 und Lückenfüllung innerhalb von Art. 5 Abs. 1 UAbs. 2). Gegenregeln: (1) Ein gemeinsamer gewöhnlicher Aufenthalt geht nach Art. 5 Abs. 1 Einleitung i.V.m. Art. 4 Abs. 2 stets vor (`art5_1_art4_abs2_vorrang`); (2) bei offensichtlich engerer Verbindung mit einem anderen Staat greift die Ausweichklausel des Art. 5 Abs. 2; (3) nach Art. 28 Abs. 1 genießt in Vertragsstaaten (FR, NL, ES, LU, FI, SI, HR) ohnehin das Haager Produkthaftungsübereinkommen 1973 Vorrang. Die herrschende Auffassung greift mangels Anwendbarkeit der Sonderregel auf die allgemeine `lex loci damni` (Art. 4 Abs. 1) zurück, während eine Gegenansicht den gewöhnlichen Aufenthalt des Haftpflichtigen (Art. 5 Abs. 1 UAbs. 2) analog anwendet.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet exakt den Wortlaut von Art. 5 Abs. 1 Buchst. a–c und UAbs. 2 ab und gibt bei der dreifach negativen Konstellation ehrlich `.offen` zurück (`art5_1_kaskade_dreifach_negativ_offen`), statt eine der beiden Literaturmeinungen vorzugeben.

<a id="eu-bef-034"></a>
### EU-BEF-034 — Pauschale Rechtswahlsperre des Art. 6 Abs. 4 kollidiert bei bilateralem unlauterem Wettbewerb mit Art. 6 Abs. 2

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`)
- **Normstelle:** Art. 6 Abs. 4 i.V.m. Art. 6 Abs. 2
- **Fassung / Stand:** ABl. L 199 vom 31. 7. 2007 (`32007R0864`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/Sonderdelikte.lean` (`theorem art6_4_rechtswahlsperre_und_abs2_divergenz`), `EuLawLean/RomII/SonstigeUndRechtswahl.lean` (`theorem art14_rechtswahlsperren_wettbewerb_und_ip`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 6 Abs. 4 ordnet pauschal an: „Von dem nach diesem Artikel anzuwendenden Recht kann nicht durch eine Vereinbarung gemäß Artikel 14 abgewichen werden.“ Gleichzeitig erklärt Art. 6 Abs. 2 bei einem unlauteren Wettbewerbsverhalten, das „ausschließlich die Interessen eines bestimmten Wettbewerbers“ beeinträchtigt (bilaterale Verweisungsfälle wie Abwerbung oder Geheimnisverrat zwischen zwei Unternehmen ohne Marktbezug), „Artikel 4 anwendbar“. Im Wortlaut erfasst die Sperre des Art. 6 Abs. 4 („nach diesem Artikel“) auch Art. 6 Abs. 2, obwohl die dort in Bezug genommene allgemeine Regel des Art. 4 gerade einer freien Rechtswahl nach Art. 14 zugänglich ist.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Auslegungs- und Systemspannung (`U`) zwischen weitem Wortlaut und Zweck von Art. 6 Abs. 4. Die Wirkung ist `W2`, weil es sich um ein klassisches Auslegungsproblem ohne Markt- oder Drittschutzverlust (reines Zweiparteienverhältnis) handelt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unentschiedener Auslegungsstreit zwischen Wortlaut- und teleologischer Auslegung (noch ohne EuGH-Entscheidung). Nach ErwG 21 zielt die marktbezogene Wettbewerbsanknüpfung — anders als der bilaterale Sondertatbestand des Abs. 2 — auf den Schutz der Wettbewerber, der Verbraucher und des Funktionierens der Marktwirtschaft, weshalb eine verbreitete teleologische Lesart Art. 6 Abs. 2 (als bloßen Verweis auf Art. 4) von der Rechtswahlsperre des Abs. 4 ausnimmt; Markt- und Kartelldelikte (Abs. 1 und 3) bleiben hingegen unter beiden Lesarten unstreitig gesperrt (`art6_4_rechtswahlsperre_und_abs2_divergenz`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Summentyp `LesartArt6Abs4BeiAbs2` (`.wortlautGesamterArt6` vs. `.teleologischAusnahmeAbs2`) modelliert beide Auslegungen explizit und lässt unter der teleologischen Lesart konsequent die weiteren Voraussetzungen des Art. 14 Abs. 1 prüfen (`art14_rechtswahl_und_schranken_beispiele`).

<a id="eu-bef-035"></a>
### EU-BEF-035 — Dänemark-Spaltung in der Unionsrechts-Schranke des Art. 14 Abs. 3 mangels Sonderklausel in Art. 1 Abs. 4

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`)
- **Normstelle:** Art. 14 Abs. 3 i.V.m. Art. 1 Abs. 4
- **Fassung / Stand:** ABl. L 199 vom 31. 7. 2007 (`32007R0864`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/SonstigeUndRechtswahl.lean` (`theorem art14_daenemark_art1_abs4_proben`), `EuLawLean/RomII/GeltungUndDelikt.lean` (`theorem art1_4_daenemark_forum_immer_ausgeschlossen`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 1 Abs. 4 bezeichnet der Begriff „Mitgliedstaat“ für die gesamte Rom-II-VO „jeden Mitgliedstaat mit Ausnahme Dänemarks“ — ohne eine Gegenausnahme für die Unionsrechts-Schranke (wie sie die spätere Rom-I-VO in deren Art. 1 Abs. 4 Satz 2 für Art. 3 Abs. 4 ergänzt hat). Im wörtlichen Normprogramm entsteht dadurch eine doppelte Anomalie in Art. 14 Abs. 3 (`art14_daenemark_art1_abs4_proben`): (1) Liegen alle Sachverhaltselemente in Deutschland und Dänemark (`[DE, DK]`) und wählen die Parteien Schweizer Recht, liegen die Elemente nach Art. 1 Abs. 4 nicht in „einem oder mehreren Mitgliedstaaten“ — die Unionsrechts-Schranke des Art. 14 Abs. 3 greift wörtlich nicht (`.nein`). (2) Liegen dagegen alle Sachverhaltselemente in Deutschland und Frankreich (`[DE, FR]`) und wählen die Parteien dänisches Recht, behandelt Art. 1 Abs. 4 Dänemark wie einen Drittstaat, sodass die Unionsrechts-Schranke eingreift (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine redaktionell-systematische Inkonsistenz (`K`) bei der Umsetzung des dänischen Protokolls (vgl. ErwG 40). Die Wirkung ist `W2`, weil sie aus der bewussten Nichtbeteiligung Dänemarks am Raum der Freiheit, der Sicherheit und des Rechts (Protokoll Nr. 22) folgt, das dänische Forum die Verordnung ohnehin nie anwendet (`art1_4_daenemark_forum_immer_ausgeschlossen`), und zwingendes Unionsrecht über andere Rechtsakte bzw. Eingriffsnormen (Art. 16) geschützt bleiben kann.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste primärrechtliche Sonderstellung Dänemarks (ErwG 40); in der Kommentarliteratur wird im Unterschied zum späteren Art. 1 Abs. 4 Satz 2 Rom-I-VO teils diskutiert, ob Art. 14 Abs. 3 Rom-II-VO im Wege des Systemvergleichs teleologisch auf EU-Mitgliedstaaten einschließlich Dänemarks zu korrigieren ist (umgekehrt sind bei einem Prozess vor dänischen Gerichten Rom-II-VO und Art. 14 ohnehin unanwendbar). Zudem bleiben Eingriffsnormen des Forums über Art. 16 unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt sauber zwischen der Liste aller 27 EU-Mitgliedstaaten (`.DK`) und `istRomIIMitgliedstaat` (ohne `.DK`), um die sich aus Art. 1 Abs. 4 ergebende Wortlautwirkung von Art. 14 Abs. 3 exakt am Normtext beider Richtungen zu beweisen (`art14_daenemark_art1_abs4_proben`).

<a id="eu-bef-036"></a>
### EU-BEF-036 — Wortlautkonflikt zwischen Inkrafttreten (Art. 31) und Geltungsbeginn (Art. 32) erst durch EuGH-Homawoo aufgelöst

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`)
- **Normstelle:** Art. 31 i.V.m. Art. 32
- **Fassung / Stand:** ABl. L 199 vom 31. 7. 2007 (`32007R0864`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/GeltungUndDelikt.lean` (`theorem art31_32_homawoo_divergenz`, `theorem art31_32_stichtagsgrenzen_beispiele`)
- **Externe Belege:** EuGH, Urteil vom 17. 11. 2011, *Homawoo*, Rs. C-412/10, ECLI:EU:C:2011:747, Tenor und Rn. 37; Art. 4 Abs. 2 VO (EWG, Euratom) Nr. 1182/71, ABl. L 124 vom 8. 6. 1971, S. 1 (Inkrafttreten am 20. Tag nach Veröffentlichung am 31. 7. 2007 um 0:00 Uhr des 20. 8. 2007); englische Sprachfassung des Art. 31 („events giving rise to damage which occur after its entry into force“ vs. deutsche Fassung und EuGH-Tenor „ab dem 11. Januar 2009“ / „which occur from 11 January 2009“).
- **Sachverhalt & Auslösefall (AK-3):** Art. 31 bestimmt im nie berichtigten Amtsblatttext: „Diese Verordnung wird auf schadensbegründende Ereignisse angewandt, die nach ihrem Inkrafttreten eintreten“ (20. Tag nach Veröffentlichung vom 31. 7. 2007, also ab dem 20. 8. 2007 gemäß Art. 254 Abs. 1 EGV i.V.m. Art. 4 Abs. 2 VO (EWG, Euratom) Nr. 1182/71). Demgegenüber ordnet Art. 32 an: „Diese Verordnung gilt ab dem 11. Januar 2009, mit Ausnahme des Artikels 29, der ab dem 11. Juli 2008 gilt.“ Für ein schadensbegründendes Ereignis im rund 17-monatigen Übergangsfenster `20070820 ≤ ereignisDatum < 20090111` (wie im Ausgangsfall *Homawoo*, Unfall am 29. 8. 2007) bei gerichtlicher Entscheidung ab dem 11. 1. 2009 führt die isolierte Wortlautlesart zur Anwendbarkeit (`.ja`), während der EuGH dies verwarf (`.nein`, `art31_32_homawoo_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein gesetzestechnischer Widerspruch zwischen Inkrafttretens-Verweisung (Art. 31) und Anwendungsbeginn (Art. 32) (`K`). Der Befund trägt `W2` (und ausdrücklich nicht `W1`), weil im Amtsblatt `32007R0864` bis heute keine Berichtigung ergangen ist und die Abweichung bei Altfällen mit langen nationalen Verjährungsfristen (etwa 30-jährigen Verjährungsfristen für Personenschäden nach § 197 BGB aus 2007–2008) weiterhin prüfungsrelevant bleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktioneller Systemfehler des Verordnungsgebers, durch den EuGH (*Homawoo*, Rs. C-412/10, Tenor) unionsweit verbindlich dahin geklärt, dass Art. 31 und 32 einheitlich auf schadensbegründende Ereignisse ab dem 11. 1. 2009 abstellen — unabhängig vom Zeitpunkt der gerichtlichen Entscheidung oder Verfahrenseinleitung. Die englische Fassung von Art. 32 lautet parallel *from 11 January 2009* (ohne Eintageslücke; siehe auch `Externe Belege`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell kennzeichnet die bloße Wortlautlesart ausdrücklich als historisch verworfen (`.wortlautArt31Verworfen`), verankert die *Homawoo*-Regel ohne Entscheidungsdatum-Parameter als geltendes Unionsrecht (`.eughHomawoo`) und beweist alle Stichtagsgrenzen (`20070819`/`20070820`, `20070829`, `20090110`/`20090111`, `20080710`/`20080711`) zweiseitig.

<a id="eu-bef-037"></a>
### EU-BEF-037 — Offene Einordnung von Freizeitfahrten mit 1–2 Übernachtungen an Bord

- **Rechtsakt / CELEX:** See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 (`32010R1177`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. c i.V.m. Art. 3 Buchst. f und t
- **Fassung / Stand:** ABl. L 334 vom 17. 12. 2010 (`32010R1177`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/SchiffFahrgastrechte.lean` (`theorem schutzumfang_und_ausschluesse_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Buchst. t definiert eine Kreuzfahrt als Freizeitverkehrsdienst mit Unterbringung, der „einen Aufenthalt von mehr als zwei Übernachtungen an Bord beinhaltet“ (also mindestens 3 Übernachtungen). Gleichzeitig schließt Art. 2 Abs. 2 Buchst. c Fahrgäste aus, die „an Ausflugs- und Besichtigungsfahrten teilnehmen, bei denen es sich nicht um Kreuzfahrten handelt“. Bei einer gewerblichen Freizeitfahrt mit Unterbringung und 1 oder 2 Übernachtungen an Bord greift der Kreuzfahrtbegriff (Art. 3 Buchst. t) nicht; ob die Fahrt stattdessen als regulärer Personenverkehrsdienst nach veröffentlichtem Fahrplan (Art. 3 Buchst. f) geschützt oder nach Art. 2 Abs. 2 Buchst. c als Ausflugs-/Besichtigungsfahrt ausgeschlossen ist, bleibt im Wortlaut auslegungsbedürftig.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Abgrenzungsunschärfe zwischen zwei Legaldefinitionen und einem Ausschlusstatbestand (`U`). Die Wirkung ist `W2`, weil das Ergebnis von der konkreten Einordnung der Fahrt im Einzelfall abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Begrenzung des Kreuzfahrtbegriffs auf mehr als zwei Übernachtungen in Art. 3 Buchst. t, jedoch ohne ausdrückliche Klärung der Behandlung von 1–2-Nächte-Freizeitfahrten im Verhältnis zu Art. 3 Buchst. f und Art. 2 Abs. 2 Buchst. c. Bei einem Linienbetrieb nach veröffentlichtem Fahrplan spricht Art. 3 Buchst. f für vollen Personenverkehrsdienst-Schutz; eine EuGH-Klärung dieser Abgrenzung steht aus.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell behauptet gerade nicht, dass 1–2-Nächte-Freizeitfahrten völlig schutzlos wären, sondern gibt bei fehlenden sonstigen Ausschlussgründen ehrlich `.offenWegenEinordnung` (und entsprechend `.offen` für Art. 16–19) zurück.

<a id="eu-bef-038"></a>
### EU-BEF-038 — Syntaktische Mehrdeutigkeit der 36-Fahrgast-Grenze bei Schiffen ohne Maschinenantrieb

- **Rechtsakt / CELEX:** See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 (`32010R1177`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. d
- **Fassung / Stand:** ABl. L 334 vom 17. 12. 2010 (`32010R1177`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/SchiffFahrgastrechte.lean` (`theorem schutzumfang_und_ausschluesse_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 2 Buchst. d nimmt Fahrgäste aus, die „mit Schiffen ohne Maschinenantrieb oder mit vor 1965 entworfenen und hauptsächlich mit den Originalwerkstoffen gebauten historischen Fahrgastschiffen im Original oder als Einzelnachbildung reisen, die für die Beförderung von maximal 36 Fahrgästen zugelassen sind“. Syntaktisch bleibt offen, ob sich der Relativsatz zur 36-Fahrgast-Grenze nur auf historische Fahrgastschiffe oder auch auf Schiffe ohne Maschinenantrieb bezieht. Für ein großes Segelschiff ohne Maschinenantrieb mit 37 zugelassenen Fahrgästen führt `LesartArt2Abs2d.nurHistorischeBis36` zum Ausschluss (`.nichtAnwendbar`), `auchOhneMaschinenantriebBis36` dagegen zur vollen Anwendung (`.personenverkehrsdienst`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine syntaktische Auslegungsmehrdeutigkeit im Ausschlusstatbestand (`U`). Die Wirkung ist `W2`, weil das Ergebnis für nicht motorisierte Fahrgastschiffe mit mehr als 36 Fahrgästen von der grammatikalisch-systematischen Auslegung abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte Satzbau-Mehrdeutigkeit in der Aufzählung des Art. 2 Abs. 2 Buchst. d. Eine ausdrückliche Gegenregel oder klärende EuGH-Rechtsprechung existiert nicht; im Bereich kleiner Schiffe greift ohnehin bereits Buchst. a (≤ 12 Fahrgäste) bzw. Buchst. b (≤ 3 Besatzungsmitglieder).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell hält beide grammatikalischen Bezüge über `LesartArt2Abs2d` offen und beweist die Divergenz unmittelbar am 37-Fahrgäste-Gegenbeispiel.

<a id="eu-bef-039"></a>
### EU-BEF-039 — Hafen-ohne-Terminal-Ausschluss bei Hilfeleistung und fehlender EU-Mindestsatz für Zeitfahrkarten

- **Rechtsakt / CELEX:** See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 (`32010R1177`)
- **Normstelle:** Art. 17 Abs. 1–2 und Art. 19 Abs. 2
- **Fassung / Stand:** ABl. L 334 vom 17. 12. 2010 (`32010R1177`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/SchiffFahrgastrechte.lean` (`theorem art16_17_18_hilfeleistung_und_erstattung_grenzen`, `theorem art19_mindestbetrag_und_ausnahmen_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** (1) Bei Annullierung oder Abfahrtsverspätung von mehr als 90 Minuten gewährt Art. 17 Abs. 1–2 kostenlose Verpflegung und Unterbringung (bis 80 EUR/Nacht, max. 3 Nächte) ausschließlich „den Fahrgästen in Hafenterminals“ (Art. 3 Buchst. k), nicht an einfachen Häfen ohne Terminal (Art. 3 Buchst. j). (2) Für Inhaber von Zeitfahrkarten mit wiederholten Ankunftsverspätungen legt Art. 19 Abs. 2 keinen unionsweiten Mindestsatz fest (anders als 25 % / 50 % für Einzelfahrscheine in Abs. 1), sondern verweist auf eine angemessene Entschädigung „gemäß den Entschädigungsbedingungen des Beförderers“.
- **Wirkung & Begründung (AK-2):** Ursache sind tatbestandliche Differenzierungen bzw. Delegationslücken (`L`). Die Wirkung ist `W2`, weil beide Abgrenzungen auf bewussten gesetzgeberischen Entscheidungen (Infrastruktur-Differenzierung nach Art. 3 Buchst. j vs. k; Flexibilität bei Zeitfahrkarten-Tarifen) beruhen und die Höhe der Zeitfahrkarten-Entschädigung von den Befördererbedingungen abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Differenzierung in Art. 17 und Art. 19 Abs. 2. Gegenregeln: (1) Das Wahlrecht zwischen Weiterbeförderung und Fahrpreiserstattung nach Art. 18 Abs. 2 gilt ausdrücklich auch bei Abfahrt von einem bloßen Hafen (und Informationspflichten nach Art. 16 Abs. 1 gelten dort „wenn möglich“); (2) Zeitfahrkarteninhaber sind nach Art. 20 Abs. 1 ausdrücklich von der Ausnahme für offene Fahrscheine ausgenommen und besitzen dem Grunde nach einen Anspruch auf angemessene Entschädigung. Die Unterbringungspflicht nach Art. 17 Abs. 2 entfällt bei sicherheitsbeeinträchtigenden Wetterbedingungen zudem nach Art. 20 Abs. 3.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet den Unterschied zwischen `.hafenterminal` und `.hafen` wortgetreu ab und gibt bei Zeitfahrkarten unter Art. 19 Abs. 2 ehrlich `.offen` zurück, weil konkrete Unternehmensbedingungen außerhalb des Unionsrechts liegen.

<a id="eu-bef-040"></a>
### EU-BEF-040 — Emissionsklausel sperrt geistiges Eigentum, Rechtspflege und Abs.-1-Gründe nicht automatisch

- **Rechtsakt / CELEX:** Umweltinformations-RL 2003/4/EG (`32003L0004`)
- **Normstelle:** Art. 4 Abs. 2 UAbs. 2 Satz 3 i.V.m. Art. 4 Abs. 1 und Abs. 2 Buchst. b, c und e
- **Fassung / Stand:** ABl. L 41 vom 14. 2. 2003 (`32003L0004`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Umweltinfo/AblehnungUndKosten.lean` (`theorem emissionsklausel_sperrt_ablehnung_immer`, `theorem emissionsklausel_alle_acht_gruende`, `theorem ablehnung_art4_abs1_abs4_abs5_grenzen`, `theorem oeffentliches_interesse_sperrt_ablehnung`)
- **Sachverhalt & Auslösefall (AK-3):** Bezieht sich ein Antrag auf Informationen über Emissionen in die Umwelt, sperrt die Emissionsklausel des Art. 4 Abs. 2 UAbs. 2 Satz 3 ausdrücklich nur fünf der acht Ablehnungsgründe des Abs. 2 (Buchst. a, d, f, g und h — u. a. Geschäfts- und Betriebsgeheimnisse sowie personenbezogene Daten). Geistiges Eigentum (Abs. 2 Buchst. e), internationale Beziehungen/öffentliche Sicherheit/Landesverteidigung (Buchst. b), laufende Gerichtsverfahren (Buchst. c) sowie die inhaltlich-prozessualen Gründe des Abs. 1 Buchst. d und e (nicht abgeschlossenes Material, interne Mitteilungen) sind von der automatischen Sperrwirkung nicht erfasst; die Gründe in Abs. 1 Buchst. a bis c (nicht vorhandene Information, offensichtlich missbräuchlicher oder zu allgemein formulierter Antrag) sind ohnehin faktische bzw. verfahrensbezogene Gründe und als solche nicht sperrfähig.
- **Wirkung & Begründung (AK-2):** Ursache ist eine nur partielle Reichweite der Emissionsklausel (`L`). Die Wirkung ist `W2`, weil es sich um eine bewusste Abgrenzung (in Umsetzung der Aarhus-Konvention) handelt und behördliche Ablehnungen in jedem Einzelfall der unionsrechtlichen Abwägungsklausel mit dem öffentlichen Bekanntgabeinteresse unterliegen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abgrenzung der Emissionsklausel; über Anträge entscheiden Behörden (nicht private Emittenten). Gegenregeln: (1) Nach Art. 4 Abs. 2 UAbs. 2 Sätze 1–2 sind sämtliche Ablehnungsgründe aus Abs. 1 und 2 eng auszulegen und in jedem Einzelfall gegen das öffentliche Interesse an der Bekanntgabe abzuwägen (`oeffentliches_interesse_sperrt_ablehnung`); (2) der EuGH legt den Begriff der Informationen über Emissionen in die Umwelt weit aus (z. B. *Bayer CropScience*, C-442/14). Eine automatische Sperre besteht bei Abs. 2 Buchst. b, c, e und Abs. 1 Buchst. d–e jedoch nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `emissionsklausel_alle_acht_gruende` beweist exakt die vom Richtlinientext getroffene Unterscheidung der acht Buchstaben und trennt die zwingende Emissionssperre sauber von der einzelfallbezogenen Interessenabwägung (`.offen`).

<a id="eu-bef-041"></a>
### EU-BEF-041 — Gleitende Stichtage über Sekundärrechtsakte und E-Commerce-Ausnahme vom 50-%-Leerraumlimit

- **Rechtsakt / CELEX:** Verpackungsverordnung / PPWR (EU) 2025/40 (`32025R0040`)
- **Normstelle:** Art. 6 Abs. 2–3, Art. 7 Abs. 1 und Art. 24 Abs. 1, 5
- **Fassung / Stand:** ABl. L 2025/40 vom 22. 1. 2025 (`32025R0040`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PPWR/RecyclingUndStoffe.lean` (`theorem recycling_stichtage_und_ausnahmen`, `theorem rezyklat_schwellen_2030_und_2040`), `EuLawLean/PPWR/LeerraumUndFormate.lean` (`theorem leerraum_fuellmaterial_und_art10`)
- **Sachverhalt & Auslösefall (AK-3):** (1) Die zentralen Recyclingfähigkeits- und Mindestrezyklatpflichten (Art. 6 Abs. 2–3, Art. 7 Abs. 1) knüpfen an feste Kalenderdaten (2030/2035/2038) oder an 24 bzw. 36 Monate nach Inkrafttreten der jeweiligen delegierten Rechtsakte oder Durchführungsrechtsakte der Kommission an, je nachdem, welcher Zeitpunkt der spätere ist — Verzögerungen beim Erlass des Sekundärrechts schieben die Geltung automatisch hinaus. (2) Vom quantitativen 50-%-Leerraumlimit (Art. 24 Abs. 1) sind nach Art. 24 Abs. 5 Verkaufsverpackungen ausgenommen, die als E-Commerce-Verpackungen verwendet werden.
- **Wirkung & Begründung (AK-2):** Ursache sind dynamische Stichtags- und Ausnahmemechanismen (`G`). Die Wirkung ist `W2`, weil beide Mechanismen bewusste Regelungsentscheidungen darstellen und ihre praktische Wirkung vom Erlass künftiger Kommissionsrechtsakte bzw. von der Verpackungsgestaltung im E-Commerce abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Gestaltung für technische Umsetzbarkeit. Gegenregel zu Art. 24 Abs. 5: Auch für ausgenommene E-Commerce-Verkaufsverpackungen bleibt die allgemeine qualitative Verpackungsminimierungspflicht des Art. 10 Abs. 1 voll anwendbar (`leerraum_fuellmaterial_und_art10`). Bei den gleitenden Stichtagen fehlen dagegen harte Rückfall-Daten bei verspätetem Sekundärrecht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die Kopplung an den späteren Zeitpunkt und die Art.-24-Abs.-5-Ausnahme unmittelbar aus dem Amtsblatttext ab, ohne künftige Kommissionsrechtsakte vorwegzunehmen.

<a id="eu-bef-042"></a>
### EU-BEF-042 — Mehrjähriger Pfandausnahme-Puffer bei Unterschreiten der 90-%-Sammelquote

- **Rechtsakt / CELEX:** Verpackungsverordnung / PPWR (EU) 2025/40 (`32025R0040`)
- **Normstelle:** Art. 50 Abs. 5 und Abs. 7
- **Fassung / Stand:** ABl. L 2025/40 vom 22. 1. 2025 (`32025R0040`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PPWR/WiederverwendungUndPfand.lean` (`theorem pfand_liter_abs5_und_drei_jahre`)
- **Sachverhalt & Auslösefall (AK-3):** Mitgliedstaaten können nach Art. 50 Abs. 5 von der Pflicht zur Einrichtung von Pfand- und Rücknahmesystemen (ab 1. 1. 2029) ausgenommen werden, wenn sie im Kalenderjahr 2026 eine getrennte Sammelquote von mindestens `80 %` nach Gewicht erreichen (Buchst. a) und bis zum 1. 1. 2028 einen Umsetzungsplan zur Erreichung von `90 %` vorlegen (Buchst. b). Nach Art. 50 Abs. 7 erlischt diese Ausnahme erst dann, wenn die getrennte Sammelquote „in drei aufeinanderfolgenden Kalenderjahren für ein bestimmtes in Verkehr gebrachtes Verpackungsformat unter 90 % nach Gewicht“ liegt (`pfandAusnahmeErlischt 89 89 89 = true`, während ein einzelnes Jahr ≥ 90 % die Serie unterbricht). Selbst danach teilt zunächst die Kommission das Ende der Ausnahme mit, und das Pfandsystem muss erst „bis zum 1. Januar des zweiten Kalenderjahres“ eingerichtet werden, das auf das Jahr dieser Kommissionsmitteilung folgt — faktisch also mit einer mehrjährigen Gesamtverzögerung.
- **Wirkung & Begründung (AK-2):** Ursache ist ein mehrstufiger Quoten- und Fristenpuffer (`G`). Die Wirkung ist `W2`, weil es sich um eine bewusste Übergangs- und Verhältnismäßigkeitsregelung für Mitgliedstaaten mit hoher bestehender Sammelquote handelt, die jedoch einen mehrjährigen Vollzugspuffer eröffnet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Übergangsregelung (Art. 50 Abs. 5 bis 7). Als Kontrollmechanismus prüft die Kommission nach Art. 50 Abs. 6 den Umsetzungsplan und kann binnen drei Monaten eine Überarbeitung verlangen; nach der Mitteilung gemäß Abs. 7 greift schließlich die verbindliche Einrichtungsfrist zum 1. Januar des zweiten Folgejahres.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist sowohl die 80-%-Eingangsschwelle (79 vs. 80 %) aus Art. 50 Abs. 5 Buchst. a als auch die Drei-Jahres-Unter-90-%-Regel (`pfandAusnahmeErlischt`) aus Art. 50 Abs. 7 Satz 1; die anschließende Mitteilungs- und Einrichtungsfrist nach Abs. 7 Satz 2 ist im Text belegt.

<a id="eu-bef-043"></a>
### EU-BEF-043 — Auslassung von VLOSE in Art. 15 Abs. 2 — durch Art. 42 Abs. 1 rechtlich aufgefangen

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 15 Abs. 2 i.V.m. Art. 42 Abs. 1
- **Fassung / Stand:** ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Kleinunternehmen.lean` (`theorem art15_suchmaschine_wortlaut`, `theorem art15_suchmaschine_systematisch`), `EuLawLean/DSA/Pflichten.lean` (`theorem kleine_sehr_grosse_suche_art15`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 15 Abs. 2 nimmt Kleinst- und Kleinunternehmen von der jährlichen Transparenzberichtspflicht nach Art. 15 Abs. 1 aus, soweit sie „nicht als sehr große Online-Plattform im Sinne von Artikel 33 dieser Verordnung gelten“ — sehr große Online-Suchmaschinen (VLOSE) sind in diesem Wortlaut nicht erwähnt. Für eine benannte VLOSE im KMU-Status weichen isolierte Wortlautlesart (`art15_suchmaschine_wortlaut`) und systematische Lesart (`art15_suchmaschine_systematisch`) daher voneinander ab.
- **Wirkung & Begründung (AK-2):** Ursache ist eine redaktionelle Auslassung im Normtext (`K`). Die Wirkung ist klar `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 42 Abs. 1 eine ausdrückliche gesetzliche Auffang- und Spezialnorm enthält: „Anbieter sehr großer Online-Plattformen oder sehr großer Online-Suchmaschinen veröffentlichen spätestens zwei Monate nach dem in Artikel 33 Absatz 6 Unterabsatz 2 genannten Anwendungsbeginn und danach mindestens alle sechs Monate die in Artikel 15 genannten Berichte.“ Eine VLOSE im KMU-Status bleibt über Art. 42 Abs. 1 stets zur Veröffentlichung der Art.-15-Berichte verpflichtet (`kleine_sehr_grosse_suche_art15`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelles Versehen in Art. 15 Abs. 2, das durch Art. 42 Abs. 1 (lex specialis für Abschnitt 5) vollständig aufgefangen wird. Die übrigen, nicht aufgefangenen KMU-Asymmetrien des DSA sind separat in [`EU-BEF-016`](#eu-bef-016) erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell dokumentiert sowohl die Textauslassung in Art. 15 Abs. 2 als auch das zwingende Eingreifen von Art. 42 Abs. 1 (`kleine_sehr_grosse_suche_art15`) direkt aus dem Verordnungswortlaut.

<a id="eu-bef-044"></a>
### EU-BEF-044 — Veralteter Verweis auf aufgehobene VO (EG) Nr. 45/2001 — durch Art. 99 VO (EU) 2018/1725 aufgefangen

- **Rechtsakt / CELEX:** DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 2 Abs. 3
- **Fassung / Stand:** Konsolidierte Fassung vom 4. 5. 2016 (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02016R0679-20160504.txt` (Art. 2 Abs. 3)
- **Externe Belege:** Art. 99 VO (EU) 2018/1725 vom 23. 10. 2018, ABl. L 295 vom 21. 11. 2018, S. 39, ELI `http://data.europa.eu/eli/reg/2018/1725/oj` (Aufhebung der VO (EG) Nr. 45/2001 und gesetzliche Umleitung von Verweisungen auf die VO (EU) 2018/1725)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 3 Satz 1 DSGVO ordnet an: „Für die Verarbeitung personenbezogener Daten durch die Organe, Einrichtungen, Ämter und Agenturen der Union gilt die Verordnung (EG) Nr. 45/2001.“ Diese Verordnung ist jedoch seit dem 11. 12. 2018 aufgehoben und durch die Verordnung (EU) 2018/1725 ersetzt.
- **Wirkung & Begründung (AK-2):** Ursache ist ein überholter Normverweis (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), da Art. 99 VO (EU) 2018/1725 die VO (EG) Nr. 45/2001 aufgehoben und alle Verweisungen auf sie ausdrücklich in Verweisungen auf die VO (EU) 2018/1725 übergeleitet hat.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste sachliche Bereichsabgrenzung zwischen Mitgliedstaaten/Privatverantwortlichen (DSGVO) und Unionsorganen; Art. 2 Abs. 3 Satz 2 DSGVO sah die Anpassung im Einklang mit Art. 98 ausdrücklich vor, die durch VO (EU) 2018/1725 vollzogen wurde.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein textlicher Verweisbefund im konsolidierten Auszug (`B2`); im Lean-Modell bildet `SachlicherFallDSGVO.euOrganeUndEinrichtungen` die Bereichsabgrenzung unabhängig von der alten Verordnungsnummer präzise ab.

<a id="eu-bef-045"></a>
### EU-BEF-045 — Verweis- und Redaktionsfehler der Erstfassung ABl. L 119/1 durch Berichtigung ABl. L 127/2 (C2) korrigiert

- **Rechtsakt / CELEX:** DSGVO (`02016R0679-20160504`, `32016R0679`)
- **Normstelle:** Art. 15 Abs. 4, Art. 20 Abs. 4 und Art. 83 Abs. 1
- **Fassung / Stand:** Erstfassung ABl. L 119/1 vom 4. 5. 2016 (`32016R0679`) im Vergleich zur konsolidierten Fassung inkl. Berichtigung ABl. L 127/2 vom 23. 5. 2018 (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32016R0679.txt` (Art. 15 Abs. 4, Art. 20 Abs. 4, Art. 83 Abs. 1); `sources/extracts/02016R0679-20160504.txt` (Art. 15 Abs. 4, Art. 20 Abs. 4, Art. 83 Abs. 1)
- **Externe Belege:** Berichtigung der Verordnung (EU) 2016/679, ABl. L 127 vom 23. 5. 2018, S. 2 (C2), ELI `http://data.europa.eu/eli/reg/2016/679/corrigendum/2018-05-23/oj`
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Erstfassung vom 4. 5. 2016 (`32016R0679`) enthielt fehlerhafte Binnenverweise: In Art. 15 Abs. 4 lautete sie „Das Recht auf Erhalt einer Kopie gemäß Absatz 1b darf die Rechte und Freiheiten anderer Personen nicht beeinträchtigen.“ (einen Absatz `1b` gibt es nicht; richtig: Absatz 3), in Art. 20 Abs. 4 „Das Recht gemäß Absatz 2 darf die Rechte und Freiheiten anderer Personen nicht beeinträchtigen.“ (richtig: Absatz 1) und in Art. 83 Abs. 1 „für Verstöße gegen diese Verordnung gemäß den Absätzen 5 und 6“ (unter Auslassung von Absatz 4; richtig: „für Verstöße gegen diese Verordnung gemäß den Absätzen 4, 5 und 6“). Die konsolidierte Fassung (`02016R0679-20160504`) gibt in allen drei Normen die korrigierten Verweise („Das Recht auf Erhalt einer Kopie gemäß Absatz 3 darf die Rechte und Freiheiten anderer Personen nicht beeinträchtigen.“, „Das Recht gemäß Absatz 1 darf die Rechte und Freiheiten anderer Personen nicht beeinträchtigen.“ bzw. Absätze `4, 5 und 6`) wieder.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Fassungs- bzw. Berichtigungsabweichung (`S`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), da die Berichtigung ABl. L 127/2 vom 23. 5. 2018 noch vor Geltungsbeginn nach Art. 99 Abs. 2 (25. 5. 2018) alle drei Fehler amtlich beseitigt hat.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelle Übersetzungs-/Übertragungsfehler der Erstveröffentlichung ohne planwidrige Schutzlücke nach Berichtigung; Art. 83 Abs. 4 selbst bleibt zudem als Bußgeldtatbestand eigenständig unmittelbar anwendbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Fassungsvergleich im Primärtext (`B2`); die Lean-Formalisierung bindet gezielt an die bereinigte konsolidierte Fassung (`02016R0679-20160504`) und zitiert `32016R0679` ausschließlich für den dort entfallenen Erwägungsgrund 63.

<a id="eu-bef-046"></a>
### EU-BEF-046 — Restverweis auf gestrichenen Art. 19 Abs. 4 eIDAS in historischer Inkrafttretensnorm

- **Rechtsakt / CELEX:** eIDAS-VO (EU) Nr. 910/2014 konsolidiert (`02014R0910-20241018`) & NIS-2-RL (EU) 2022/2555 (`32022L2555`)
- **Normstelle:** eIDAS Art. 52 Abs. 2 Buchst. a i.V.m. NIS-2 Art. 42
- **Fassung / Stand:** eIDAS konsolidiert 18. 10. 2024 (`02014R0910-20241018`) & NIS-2 ABl. L 333 vom 27. 12. 2022 (`32022L2555`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02014R0910-20241018.txt` (Art. 52 Abs. 2 Buchst. a), `sources/extracts/32022L2555.txt` (Art. 42)
- **Sachverhalt & Auslösefall (AK-3):** Art. 42 der NIS-2-Richtlinie hat Art. 19 eIDAS mit Wirkung zum 18. 10. 2024 vollständig gestrichen. In der historischen Inkrafttretensvorschrift des Art. 52 Abs. 2 Buchst. a eIDAS blieb jedoch der Verweis auf Artikel 19 Absatz 4 unverändert stehen.
- **Wirkung & Begründung (AK-2):** Ursache ist ein ins Leere laufender Normverweis (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 52 Abs. 2 Buchst. a ausschließlich den historischen Geltungsbeginn (17. 9. 2014) regelte und nach Streichung von Art. 19 als gegenstandslose Norm keinerlei verbleibende Rechtsfolge entfaltet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktioneller Restverweis ohne materielle Bedeutung. Die materiellen Meldefrist-Friktionen nach Streichung von Art. 19 betreffen nicht Art. 52, sondern Art. 19a / Art. 24 Abs. 2 Buchst. fb / NIS-2 Art. 23 und sind separat in [`EU-BEF-020`](#eu-bef-020) erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein redaktioneller Befund im konsolidierten Primärtext (`B2`); Art. 52 ist im Lean-Modell bewusst nicht als aktive Pflichtnorm formalisiert.

<a id="eu-bef-047"></a>
### EU-BEF-047 — Veraltete Verweise auf aufgehobene RL 90/314/EWG — durch Art. 29 RL (EU) 2015/2302 aufgefangen

- **Rechtsakt / CELEX:** Fluggastrechte-VO (`32004R0261`), Schiffs-Fahrgastrechte-VO (`32010R1177`), Bus-Fahrgastrechte-VO (`32011R0181`) & Pauschalreiserichtlinie (`32015L2302`)
- **Normstelle:** VO 261 Art. 2 Buchst. d–e, Art. 3 Abs. 6, Art. 8 Abs. 2; VO 181 Art. 2 Abs. 8, Art. 3 Buchst. i; VO 1177 Art. 3 Buchst. q, Art. 21 i.V.m. RL (EU) 2015/2302 Art. 29
- **Fassung / Stand:** ABl. L 46/2004 (`32004R0261`, Geltung bis: 22. 10. 2027 wg. Änderungs-VO (EU) 2026/2202 ab 23. 10. 2027), ABl. L 334/2010 (`32010R1177`), ABl. L 55/2011 (`32011R0181`), ABl. L 326/2015 (`32015L2302`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32004R0261.txt` (Art. 2 Buchst. d–e, Art. 3 Abs. 6, Art. 8 Abs. 2), `sources/extracts/32011R0181.txt` (Art. 2 Abs. 8, Art. 3 Buchst. i), `sources/extracts/32010R1177.txt` (Art. 3 Buchst. q, Art. 21), `sources/extracts/32015L2302.txt` (Art. 29)
- **Externe Belege:** Art. 27 VO (EG) Nr. 1008/2008, ABl. L 293 vom 31. 10. 2008, ELI `http://data.europa.eu/eli/reg/2008/1008/oj` (entsprechende gesetzliche Umleitungsnorm für den Verweis auf VO (EWG) Nr. 2407/92 in Art. 2 Buchst. c VO (EG) Nr. 261/2004); Änderungs-VO (EU) 2026/2202, ABl. L 2026/2202 vom 2. 10. 2026, ELI `http://data.europa.eu/eli/reg/2026/2202/oj`
- **Sachverhalt & Auslösefall (AK-3):** Alle drei älteren Fahrgastrechte-Verordnungen (Flug, Bus, Schiff) verweisen im unveränderten Amtsblatttext weiterhin auf die mit Wirkung zum 1. 7. 2018 aufgehobene Pauschalreiserichtlinie `90/314/EWG` — darunter Art. 2 Buchst. d–e, Art. 3 Abs. 6 und Art. 8 Abs. 2 VO (EG) Nr. 261/2004, Art. 2 Abs. 8 und Art. 3 Buchst. i VO (EU) Nr. 181/2011 sowie Art. 3 Buchst. q und Art. 21 VO (EU) Nr. 1177/2010.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Richtlinienverweis (`V`). Die Wirkung ist eindeutig `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 29 RL (EU) 2015/2302 eine ausdrückliche gesetzliche Umleitungsnorm enthält: „Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der Entsprechungstabelle in Anhang III zu lesen.“ (Entsprechend leitet Art. 27 VO (EG) Nr. 1008/2008 den Verweis auf VO (EWG) Nr. 2407/92 in Art. 2 Buchst. c VO 261/2004 um; siehe `Externe Belege`.)
- **Gegenregel- & EuGH-Prüfung (AK-4):** Gerade die Prüfung auf gesetzliche Umleitungsnormen (`AK-2`/`AK-4`) schließt hier ein Schein-Loophole aus: Durch Art. 29 RL (EU) 2015/2302 i.V.m. Anhang III bleiben sämtliche Verweise funktionsfähig (vgl. zur systematischen Abgrenzung zwischen Art. 8 Abs. 2 VO 261/2004 und der Pauschalreiserichtlinie gegen Doppelerstattung auch EuGH, *Aegean Airlines*, C-163/18). Für VO (EG) Nr. 261/2004 ist zudem die Änderung durch VO (EU) 2026/2202 ab 23. 10. 2027 im Auge zu behalten.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Beispiel verdeutlicht die Trennung von Ursache und Wirkung (`V` ≠ Loophole): Der veraltete Textverweis ist real, wird aber unionsrechtlich lückenlos aufgefangen.

<a id="eu-bef-048"></a>
### EU-BEF-048 — Veralteter Verweis auf aufgehobene Kfz-Rahmenrichtlinie 2007/46/EG — rechtlich umgeleitet

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 3 Nr. 1 Buchst. c
- **Fassung / Stand:** ABl. L 326 vom 11. 12. 2015 (`32015L2302`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32015L2302.txt` (Art. 3 Nr. 1 Buchst. c)
- **Externe Belege:** Art. 88 Satz 2 i.V.m. Anhang XI VO (EU) 2018/858, ABl. L 151 vom 14. 6. 2018, ELI `http://data.europa.eu/eli/reg/2018/858/oj` (gesetzliche Umleitung von Bezugnahmen auf die aufgehobene RL 2007/46/EG)
- **Sachverhalt & Auslösefall (AK-3):** Bei der Definition der Reiseleistung (Autovermietung) verweist Art. 3 Nr. 1 Buchst. c RL (EU) 2015/2302 auf Kraftfahrzeuge im Sinne von Art. 3 Nr. 11 der Richtlinie `2007/46/EG`. Diese Richtlinie wurde mit Wirkung zum 1. 9. 2020 durch die Verordnung (EU) 2018/858 aufgehoben.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Verweis (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 88 Satz 2 VO (EU) 2018/858 ausdrücklich anordnet, dass Bezugnahmen auf die aufgehobene Richtlinie 2007/46/EG als Bezugnahmen auf die VO (EU) 2018/858 gelten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die gesetzliche Umleitungsnorm in Art. 88 Satz 2 VO (EU) 2018/858 (inkl. Entsprechungstabelle in Anhang XI, siehe `Externe Belege`) neutralisiert den veralteten Verweis vollständig; Mietwagen bleiben lückenlos als Reiseleistung erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Reiner Textverweis-Befund im Primärtext (`B2`), im Lean-Modell über den abstrakten Reiseleistungstyp `autovermietung` abgebildet.

<a id="eu-bef-049"></a>
### EU-BEF-049 — Veralteter Verweis auf aufgehobene Datenschutz-RL 95/46/EG — durch Art. 94 Abs. 2 DSGVO aufgefangen

- **Rechtsakt / CELEX:** Umweltinformations-RL / Rom-II-VO / DSGVO (`32003L0004`, `32007R0864`, `02016R0679-20160504`)
- **Normstelle:** RL 2003/4 Art. 4 Abs. 2 UAbs. 3 i.V.m. Buchst. f; Rom II Art. 30 Abs. 2; DSGVO Art. 94 Abs. 2
- **Fassung / Stand:** ABl. L 41 vom 14. 2. 2003 (`32003L0004`) & Rom II ABl. L 199 vom 31. 7. 2007 (`32007R0864`) i.V.m. DSGVO (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32003L0004.txt` (Art. 4 Abs. 2 UAbs. 3); `sources/extracts/32007R0864.txt` (Art. 30 Abs. 2); `sources/extracts/02016R0679-20160504.txt` (Art. 94 Abs. 2)
- **Sachverhalt & Auslösefall (AK-3):** Für den Schutz personenbezogener Daten als Ablehnungsgrund bei Umweltinformationsanträgen verweist Art. 4 Abs. 2 UAbs. 3 RL 2003/4/EG weiterhin auf die seit dem 25. 5. 2018 aufgehobene Datenschutzrichtlinie `95/46/EG`; ebenso nimmt die Revisionsklausel des Art. 30 Abs. 2 Rom-II-VO im unveränderten Amtsblatttext noch auf „Richtlinie 95/46/EG“ Bezug.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Richtlinienverweis (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 94 Abs. 2 DSGVO ausdrücklich anordnet: „Verweise auf die aufgehobene Richtlinie gelten als Verweise auf die vorliegende Verordnung.“
- **Gegenregel- & EuGH-Prüfung (AK-4):** Durch die gesetzliche Umleitungsregel in Art. 94 Abs. 2 DSGVO (`02016R0679-20160504`) greift nahtlos das geltende Datenschutzrecht (inkl. Art. 86 DSGVO für den Ausgleich mit dem amtlichen Zugang zu Dokumenten); ein materieller Schutzverlust tritt nicht ein.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein redaktioneller Verweisbefund im Primärtext (`B2`); im Lean-Modell wird der Ablehnungsgrund `personenbezogeneDaten` unabhängig vom Verweis auf die alte Richtlinie geprüft.
