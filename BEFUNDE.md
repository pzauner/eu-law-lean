# Register juristisch-formaler Befunde & Loopholes (`eu-law-lean`)

Dieses Register dokumentiert verifizierte Regelungslücken, Normkollisionen, Sprachfassungsabweichungen, Schwellensprünge und rechtlich aufgefangene Verweise über **alle 47 aktuell auf `main` formalisierten EU-Rechtsakte**.

Grundlage sind das 3-Achsen-Klassifizierungssystem und die sechs verbindlichen Abnahmekriterien (`AK-1` bis `AK-6`) in [`docs/BEFUNDE_KRITERIEN.md`](docs/BEFUNDE_KRITERIEN.md). Alle Einträge werden automatisch über `python3 tools/check_befunde.py` gegen `sources/manifest.json`, `sources/extracts/`, `README.md` und die Lean-Beweise unter `EuLawLean/` geprüft.

> **Kurzlegende** ([vollständige Definitionen in `docs/BEFUNDE_KRITERIEN.md`](docs/BEFUNDE_KRITERIEN.md)):
> - **Typ (Ursache):** `L` Regelungs-/Schutzlücke (*Loophole*) · `K` Normkollision/Systembruch · `V` Veralteter/fehlerhafter Verweis · `S` Sprachfassungs-/Berichtigungsabweichung · `G` Schwellensprung/*Cliff* · `U` Unbestimmter Rechtsbegriff / Umsetzungsgefälle / EuGH-Abweichung
> - **Wirkung (Schweregrad):** `W4` Planwidrige kritische Lücke ohne Auffangregel, systematisch nutzbar · `W3` Planwidrige Lücke/Divergenz im angewandten Recht oder gezielt durch Adressatengestaltung ausschaltbare Schutzregel · `W2` Bewusste Regelungsentscheidung, Auslegungs-, Abwägungs-, Umsetzungs-, Sekundärrechts- oder Transparenzrisiko · `W1` Durch Auffang-/Umleitungsnorm neutralisiert oder gegenstandslos (**kein materielles Loophole**)
> - **Nachweis:** `B1` Im Lean-Kernel bewiesen · `B2` Gegen Primärtext in `sources/extracts/` belegt (`B3`-Prüfkandidaten werden hier nicht aufgenommen)

**Aktueller Stand:** 296 verifizierte Befunde (`W4`: 0 · `W3`: 4 · `W2`: 214 · `W1`: 78 | `B1`: 226 · `B2`: 70).

---

## Übersichtsmatrix

| ID | Rechtsakt / CELEX | Normstelle | Typ | Wirkung | Nachweis | Kurztitel |
| --- | --- | --- | --- | --- | --- | --- |
| [EU-BEF-001](#eu-bef-001) | Bahnfahrgastrechte-VO (`32021R0782`) | Art. 12 Abs. 5 i.V.m. Abs. 1, 3–4, 6 | `L` | `W3` | `B1` | Einseitige Haftungsbefreiung bei getrennten Fahrkarten durch Vorab-Hinweis |
| [EU-BEF-002](#eu-bef-002) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 111 Abs. 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. c | `L` | `W3` | `B2` | Unbefristeter Bestandsschutz privater Bestands-Hochrisiko-KI ohne Enddatum |
| [EU-BEF-003](#eu-bef-003) | MiCA (`02023R1114-20240109`, `32023R1114`) | Art. 13 Abs. 4–5 i.V.m. Art. 10 Abs. 1 und ErwG 37 | `L` | `W3` | `B1` | Anbietergesteuerte Kappung des 14-Tage-Widerrufsrechts durch frei wählbare Zeichnungsfrist (Art. 13 Abs. 5) oder vorgezogene Handelszulassung (Abs. 4) |
| [EU-BEF-004](#eu-bef-004) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b und Art. 19 Abs. 1, 3 | `L` | `W3` | `B1` | Click-through-Herabstufung zur VRL kappt Insolvenzschutz für Drittleister |
| [EU-BEF-005](#eu-bef-005) | Bahnfahrgastrechte-VO (`32021R0782`) | Art. 18 Abs. 3 UAbs. 2 i.V.m. Abs. 2, Abs. 3 UAbs. 3 und Art. 20 Abs. 2 Buchst. b, Abs. 3 | `L` | `W2` | `B1` | 100-Minuten-Selbsthilferecht erfasst nur öffentliche Bahn-/Busdienste (kein Taxi) und hat Fristgrenz-Lesarten |
| [EU-BEF-006](#eu-bef-006) | Bahnfahrgastrechte-VO (`32021R0782`, `32004R0261`, `32010R1177`, `32011R0181`) | Art. 20 Abs. 2 Einleitung i.V.m. Abs. 1 und Art. 3 Nr. 17 vs. Art. 18 Abs. 1 | `U` | `W2` | `B1` | Ungeklärter Auslösezeitpunkt der Bahn-Hilfeleistung (Ist- vs. Prognoseverspätung) zwischen Art. 18 Abs. 1, Art. 20 Abs. 2 und Art. 3 Nr. 17 |
| [EU-BEF-007](#eu-bef-007) | Barrierefreiheits-RL / EAA (`32019L0882`) | Art. 2 Abs. 1–2 vs. Art. 31 Abs. 2 und Art. 32 Abs. 1 UAbs. 2 | `K` | `W2` | `B1` | Eintägige Stichtagsspannung am 28. Juni 2025 zwischen Art. 2 Abs. 1–2 („nach dem“) und Art. 31 Abs. 2 („ab dem“) |
| [EU-BEF-008](#eu-bef-008) | Barrierefreiheits-RL / EAA (`32019L0882`) | Art. 2 Abs. 2 Buchst. c und f, Art. 3 Nr. 30 und 35–36, Art. 4 Abs. 3 UAbs. 1 i.V.m. ErwG 35 und 43 | `U` | `W2` | `B1` | Stadt-, Vorort- und Regionalverkehrsausnahme (Art. 2 Abs. 2 Buchst. c) vs. Erfassung des Online-Ticketverkaufs als Dienstleistung im elektronischen Geschäftsverkehr (Buchst. f, ErwG 35 und 43) |
| [EU-BEF-009](#eu-bef-009) | Barrierefreiheits-RL / EAA (`32019L0882`) | Art. 3 Nr. 23 und Art. 4 Abs. 5 i.V.m. ErwG 53 und 70 | `U` | `W2` | `B1` | Kleinstunternehmen-Definition des Art. 3 Nr. 23 (eigene Kennzahlen) vs. ErwG 53 (Empfehlung 2003/361/EG samt Umgehungsrechtsprechung) |
| [EU-BEF-010](#eu-bef-010) | Barrierefreiheits-RL / EAA (`32019L0882`) | Art. 3 Nr. 23–24, Art. 4 Abs. 5 vs. Art. 14 Abs. 4 und 8 | `G` | `W2` | `B1` | Kleinstunternehmen-Klippe und Asymmetrie: Vollbefreiung nur bei Dienstleistungen (Art. 4 Abs. 5), bei Produkten nur Dokumentations- und Anzeigeerleichterung (Art. 14 Abs. 4, 8) |
| [EU-BEF-011](#eu-bef-011) | Barrierefreiheits-RL / EAA (`32019L0882`) | Art. 3 Nr. 31 i.V.m. Art. 2 Abs. 2 Buchst. c und ErwG 37 | `U` | `W2` | `B1` | Luftverkehrsbegriff des Art. 3 Nr. 31: allgemeine Ankunftsklausel vs. „einschließlich“-Klausel nur für Luftfahrtunternehmen der Union (ErwG 37, VO (EG) Nr. 1107/2006) |
| [EU-BEF-012](#eu-bef-012) | Barrierefreiheits-RL / EAA (`32019L0882`) | Art. 32 Abs. 1 UAbs. 1 i.V.m. ErwG 101 | `U` | `W2` | `B1` | Redaktioneller Rückbezug „vor diesem Datum“ in Art. 32 Abs. 1 UAbs. 1 (28. 6. 2030 grammatisch vs. 28. 6. 2025 nach ErwG 101) |
| [EU-BEF-013](#eu-bef-013) | Barrierefreiheits-RL / EAA (`32019L0882`) & Verbandsklagen-RL (`02020L1828-20260802`) | Art. 29 Abs. 1–2 EAA i.V.m. Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828 | `L` | `W2` | `B2` | EAA fehlt in Anhang I der Verbandsklagen-RL: kollektive Durchsetzung nur mit Einverständnis des Beschwerdeführers (Art. 29 Abs. 2 Buchst. b) |
| [EU-BEF-014](#eu-bef-014) | Brüssel-Ia-VO (`02012R1215-20150226`) | Art. 6 Abs. 1 i.V.m. Art. 11 Abs. 2, Art. 18 Abs. 1, Art. 21 Abs. 2, Art. 24 und Art. 25 | `L` | `W2` | `B1` | Drittstaats-Wohnsitzlücke bei Versicherungssachen in Art. 6 Abs. 1 (anders als Verbraucher- und Arbeitnehmersachen) |
| [EU-BEF-015](#eu-bef-015) | Brüssel-Ia-VO (`02012R1215-20150226`) | Art. 7 Nr. 2 | `U` | `W2` | `B1` | Richterrechtliche Ausdifferenzierung des Art. 7 Nr. 2 bei Streudelikten und Online-Persönlichkeitsrechten (eDate / Bolagsupplysningen vs. Shevill / Pinckney) |
| [EU-BEF-016](#eu-bef-016) | Brüssel-Ia-VO (`02012R1215-20150226`) | Art. 24 Nr. 1 UAbs. 2 | `S` | `W2` | `B1` | Sprachfassungsdivergenz bei der Ferienhaus-Ausnahme: deutsch „Eigentümer“ vs. englisch „landlord“ (Untervermieter/Verwalter) |
| [EU-BEF-017](#eu-bef-017) | Brüssel-Ia-VO (`02012R1215-20150226`) | Art. 26 Abs. 2 i.V.m. Art. 45 Abs. 1 Buchst. e Ziff. i und Abs. 3 | `U` | `W2` | `B1` | Offene Anerkennungsfolge bei Verletzung der Belehrungspflicht des Art. 26 Abs. 2 zulasten schwächerer Parteien (Art. 45 Abs. 1 Buchst. e Ziff. i) |
| [EU-BEF-018](#eu-bef-018) | Brüssel-Ia-VO (`02012R1215-20150226`, `32012R1215`) | Art. 45 Abs. 1 Buchst. e und Abs. 3 i.V.m. Art. 25 Abs. 1, Art. 31 Abs. 2–3 | `L` | `W2` | `B1` | Keine Versagung der Urteilsanerkennung bei Verstoß gegen Gerichtsstandsvereinbarungen (Art. 25) oder die Anti-Torpedo-Priorität (Art. 31 Abs. 2–3) |
| [EU-BEF-019](#eu-bef-019) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 2 Abs. 1–2 i.V.m. Art. 10 Abs. 5, Art. 12–14 und Kap. IV (Art. 19–23) | `G` | `W2` | `B1` | 250-km-Wegstreckenschwelle kappt Kapitel IV, Art. 10 Abs. 5 und PRM-Hilfe nach Art. 12–14 |
| [EU-BEF-020](#eu-bef-020) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 19 Abs. 1 und Abs. 4 | `U` | `W2` | `B1` | Offene Rechtslage bei Überbuchung ab Bushaltestelle (Art. 19 Abs. 1 vs. Abs. 4) |
| [EU-BEF-021](#eu-bef-021) | Bus-Fahrgastrechte-VO (`32011R0181`) | Art. 19 Abs. 2, 4, Art. 21 und Art. 23 Abs. 1–2 | `L` | `W2` | `B1` | Bushaltestellen-Ausschluss bei Betreuung (Art. 21) und offene Reichweite der 50-%-Sanktion (Art. 19 Abs. 2) |
| [EU-BEF-022](#eu-bef-022) | CPC-VO (`02017R2394-20260912`) | Art. 4 i.V.m. Art. 2 Abs. 1, Art. 9 Abs. 4 und Art. 21 Abs. 1 | `U` | `W2` | `B2` | Keine unionsrechtliche Verjährungsfrist für CPC-Durchsetzungsmaßnahmen — Art. 4 begründet nur eine Mitteilungspflicht |
| [EU-BEF-023](#eu-bef-023) | CPC-VO (`02017R2394-20260912`), ePrivacy-RL (`02002L0058-20091219`) & Verbandsklagen-RL (`02020L1828-20260802`) | Anhang Nr. 6 i.V.m. Art. 3 Nr. 1; RL 2002/58/EG Art. 5 Abs. 3 und Art. 15a Abs. 4; RL (EU) 2020/1828 Anhang I Nr. (10) | `L` | `W2` | `B1` | CPC-Anhang Nr. 6 erfasst nur Art. 13 ePrivacy-RL — Endgerätezugriff (Art. 5 Abs. 3) ohne CPC-Behördenkooperation, aber verbandsklagefähig |
| [EU-BEF-024](#eu-bef-024) | CPC-VO (`02017R2394-20260912`, `32017R2394`) | Art. 18 Abs. 1 Buchst. b i.V.m. Art. 16 Abs. 1, Art. 17 Abs. 1 und 3 sowie ErwG 27 | `U` | `W2` | `B1` | Ablehnungsgrund des Art. 18 Abs. 1 Buchst. b knüpft nur an die Warnmeldung nach Art. 17 Abs. 3 an — Lesartendivergenz bei gewöhnlichen weitverbreiteten Verstößen |
| [EU-BEF-025](#eu-bef-025) | CPC-VO (`02017R2394-20260912`, `32017R2394`) & ODR-Aufhebungs-VO (`32024R3228`) | Anhang Nr. 22 (gestrichen) i.V.m. VO (EU) 2024/3228 Art. 1, Art. 3 und Art. 5 | `K` | `W2` | `B1` | Streichung der ODR-VO (Art. 14) aus dem CPC-Anhang ab 19. 1. 2025 — sechs Monate vor ihrer Aufhebung am 20. 7. 2025 und ohne Übergangsregel |
| [EU-BEF-026](#eu-bef-026) | CPC-VO (`02017R2394-20260912`, `32017R2394`), Digitale-Inhalte-RL (`02019L0770-20190522`) & Warenkauf-RL (`02019L0771-20260731`) | Art. 9 Abs. 4 Buchst. h und Abs. 5 i.V.m. Anhang Nr. 3 und 28 sowie ErwG 16; DIRL Art. 21 Abs. 1; WKRL Art. 19 Abs. 1 | `U` | `W2` | `B1` | Keine unionsrechtliche CPC-Sanktionsbefugnis bei Verstößen gegen DIRL und WKRL (Anhang-Akte ohne Sanktionsnorm) |
| [EU-BEF-027](#eu-bef-027) | CRA (`02024R2847-20241120`) | Art. 21 vs. Art. 22 Abs. 2 i.V.m. Art. 13 und Art. 14 | `K` | `W2` | `B1` | Produktweite Herstellerhaftung von Einführern und Händlern bei wesentlicher Änderung (Art. 21) vs. Teilbeschränkung sonstiger Dritter (Art. 22 Abs. 2) |
| [EU-BEF-028](#eu-bef-028) | CRA (`02024R2847-20241120`) | Art. 32 Abs. 5 und Art. 12 Abs. 3 i.V.m. Anhang III und IV | `K` | `W2` | `B1` | FOSS-Selbstbewertungsprivileg greift für wichtige Produkte (Anhang III Klassen I und II) samt Durchgriff auf Art. 12 Abs. 3 Hochrisiko-KI, nicht aber für kritische Produkte (Anhang IV) |
| [EU-BEF-029](#eu-bef-029) | CRA (`02024R2847-20241120`) | Art. 64 Abs. 2 vs. Art. 64 Abs. 3 i.V.m. Art. 13 Abs. 12 UAbs. 2 und Art. 32 Abs. 4–5 | `K` | `W2` | `B1` | Normkonkurrenz zwischen Art. 64 Abs. 2 (Art. 13) und Art. 64 Abs. 3 bei Konformitätsbewertungen nach Art. 32 (Auslassung von Art. 32 Abs. 4–5 in Abs. 3) |
| [EU-BEF-030](#eu-bef-030) | CRA (`02024R2847-20241120`) | Art. 64 Abs. 10 Buchst. a i.V.m. Art. 14 Abs. 2 Buchst. a, Abs. 4 Buchst. a und Art. 64 Abs. 5 Buchst. c | `G` | `W2` | `B1` | KMU-Schwellenklippe bei der 24h-Frühwarn-Bußgeldfreiheit nach Art. 64 Abs. 10 Buchst. a (< 50 JAE vs. ≥ 50 JAE) |
| [EU-BEF-031](#eu-bef-031) | CRA (`02024R2847-20241120`) | Art. 71 Abs. 2 i.V.m. Art. 14 Abs. 1, 3, Art. 16, Art. 52 und Art. 64 | `K` | `W2` | `B1` | 15-Monats-Übergangslücke zwischen Meldepflicht (ab 11. 9. 2026), einheitlicher Plattform (Art. 16) und Bußgeldern (Art. 52, 64 erst ab 11. 12. 2027) |
| [EU-BEF-032](#eu-bef-032) | CRA (`02024R2847-20241120`, `32024R2847`) | Art. 13 Abs. 8 UAbs. 2–4 | `U` | `W2` | `B1` | Unbestimmte Ausgestaltung des Unterstützungszeitraums nach Art. 13 Abs. 8 UAbs. 2–3 (Absenkung unter 5 Jahre und Verhältnismäßigkeitsmaßstab darüber) |
| [EU-BEF-033](#eu-bef-033) | CRA (`02024R2847-20241120`, `32024R2847`) | Art. 64 Abs. 10 Buchst. b i.V.m. Art. 24, Art. 52 Abs. 3 und ErwG 120 Satz 7 | `L` | `W2` | `B1` | Vollständige Bußgeldimmunität für Verwalter quelloffener Software bei jedem Verstoß gegen den CRA (Art. 64 Abs. 10 Buchst. b) |
| [EU-BEF-034](#eu-bef-034) | CRA (`02024R2847-20241120`, `32024R2847`) & NIS-2-RL (`02022L2555-20221227`, `32022L2555`) | CRA Art. 3 Nr. 2 i.V.m. ErwG 12; NIS-2 Art. 2 Abs. 1–2 | `L` | `W2` | `B1` | Kleine reine SaaS-/Cloud-Anbieter ohne Produktbindung unterliegen weder dem CRA (Art. 3 Nr. 2, ErwG 12) noch der NIS-2-Richtlinie (Art. 2 Abs. 1) |
| [EU-BEF-035](#eu-bef-035) | Data Act (`02023R2854-20231222`) | Art. 7 Abs. 1 UAbs. 2 i.V.m. UAbs. 1 | `U` | `W2` | `B1` | Mehrdeutiges „Das Gleiche gilt“ für mittlere Unternehmen (Verbund-/Unterauftrags-Rückausnahmen und Dienste-Ausschluss) |
| [EU-BEF-036](#eu-bef-036) | Data Act (`02023R2854-20231222`) | Art. 29 Abs. 2 i.V.m. Art. 50 UAbs. 2 | `K` | `W2` | `B1` | 20-monatiger Normkonflikt beim Start der Cloud-Wechselentgelt-Deckelung (11. 1. 2024 vs. 12. 9. 2025) |
| [EU-BEF-037](#eu-bef-037) | Data Act (`02023R2854-20231222`) | Art. 50 UAbs. 4–6 i.V.m. Art. 8 Abs. 1 | `G` | `W2` | `B1` | Gespaltener Geltungsbeginn für Kapitel III (Art. 5 vs. sonstiges Recht) und Altvertrags-Klippen in Kapitel IV |
| [EU-BEF-038](#eu-bef-038) | Data Act (`02023R2854-20231222`, `32023R2854`) | Art. 13 Abs. 5 i.V.m. ErwG 62 | `S` | `W2` | `B1` | Amtssprachen-Divergenz bei der grauen Klauselliste DE („gilt als missbräuchlich“) vs. EN (`presumed to be unfair`) |
| [EU-BEF-039](#eu-bef-039) | Data Act (`02023R2854-20231222`, `32023R2854`) & Geschäftsgeheimnis-RL (`32016L0943`) | Art. 4 Abs. 8 und Art. 5 Abs. 11 vs. Art. 4 Abs. 6 Satz 2 und Art. 5 Abs. 9 Satz 2 i.V.m. ErwG 31; RL (EU) 2016/943 Art. 2 Nr. 2 | `U` | `W2` | `B1` | Data-Act-Notbremse bei schwerem wirtschaftlichem Schaden nur für den Dateninhaber, der selbst Geschäftsgeheimnisinhaber ist |
| [EU-BEF-040](#eu-bef-040) | DGA (`02022R0868-20220603`) | Art. 2 Nr. 11 Buchst. a i.V.m. Art. 15 | `U` | `W2` | `B1` | Unbestimmte Mehrwertschwelle („erheblich zu steigern“) und Geschäftsbeziehungs-Kriterium in Art. 2 Nr. 11 Buchst. a |
| [EU-BEF-041](#eu-bef-041) | DGA (`02022R0868-20220603`) | Art. 4 Abs. 4 und 6 | `K` | `W2` | `B1` | Altverträge nach Art. 4 Abs. 2–3 über 12 Monate Laufzeit fallen aus Übergangsregelung Art. 4 Abs. 6 heraus |
| [EU-BEF-042](#eu-bef-042) | DGA (`02022R0868-20220603`) | Art. 11 Abs. 4, 8 und 9 i.V.m. Art. 28 Abs. 1 | `L` | `W2` | `B1` | Keine Behördenfrist für das EU-Gütesiegel (Art. 11 Abs. 9 vs. Abs. 8) und enger Katalog des Art. 28 Abs. 1 |
| [EU-BEF-043](#eu-bef-043) | DGA (`02022R0868-20220603`) | Art. 12 Buchst. a | `U` | `W2` | `B1` | Norm-Erwägungsgrund-Widerspruch zur Zweckbindung von Datenvermittlungsdiensten (Art. 12 Buchst. a vs. ErwG 33) |
| [EU-BEF-044](#eu-bef-044) | DGA (`02022R0868-20220603`) | Art. 31 Abs. 4 | `S` | `W2` | `B1` | Sinnverkehrte deutsche Negation in Art. 31 Abs. 4 („nicht erfüllt“) vs. EN/FR („are met“ / „sont réunies“) |
| [EU-BEF-045](#eu-bef-045) | DGA (`02022R0868-20220603`) | Art. 34 Abs. 1 i.V.m. Art. 4, 5, 6, 9 und 31 | `L` | `W2` | `B1` | Sanktionskatalog des Art. 34 Abs. 1 erfasst Kapitel-II-Pflichten öffentlicher Stellen (Art. 4–6, 9) nicht |
| [EU-BEF-046](#eu-bef-046) | DGA (`02022R0868-20220603`) & Data Act (`02023R2854-20231222`) | DGA Art. 31 Abs. 3 und 5; Data Act Art. 32 Abs. 3 UAbs. 2–3, Abs. 5 | `K` | `W2` | `B1` | Asymmetrie bei Drittlandszugriffen zwischen DGA Art. 31 und Data Act Art. 32 (Konsultation, 1-Monats-Frist, Unterrichtung) |
| [EU-BEF-047](#eu-bef-047) | DGA (`02022R0868-20220603`) & Data Act (`02023R2854-20231222`) | DGA Art. 31 Abs. 3; Data Act Art. 32 Abs. 3 | `S` | `W2` | `B2` | Sprachfassungsabweichung bei Drittlandszugriffen: DE verlangt sichere Kollision, EN/FR bereits ein Kollisionsrisiko |
| [EU-BEF-048](#eu-bef-048) | Digitale-Inhalte-RL (`02019L0770-20190522`) | Art. 19 Abs. 2 i.V.m. Art. 14 Abs. 6 Satz 2 | `U` | `W2` | `B1` | Fehlende ausdrückliche Beweislastregelung für die „nur geringfügige“ Beeinträchtigung bei einseitigen Vertragsänderungen (Art. 19 Abs. 2) |
| [EU-BEF-049](#eu-bef-049) | Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) | Art. 3 Abs. 1 UAbs. 2 vs. Art. 3 Abs. 5 Buchst. f i.V.m. ErwG 32 | `U` | `W2` | `B1` | Gespaltene „ausschließlich“-Ausnahme für personenbezogene Daten zwischen allgemeiner Dienstleistung (Art. 3 Abs. 1 UAbs. 2) und FOSS (Art. 3 Abs. 5 Buchst. f) |
| [EU-BEF-050](#eu-bef-050) | Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) | Art. 14 Abs. 4–6 i.V.m. ErwG 67 | `G` | `W2` | `B1` | 1-Cent-Schwellenklippe zwischen reiner Datenhingabe (Beendigung auch bei geringfügiger Vertragswidrigkeit) und Hybridverträgen |
| [EU-BEF-051](#eu-bef-051) | Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) & Verbraucherrechte-RL (`32011L0083`) | Art. 2 Nr. 6 i.V.m. ErwG 17 (DIRL) vs. Art. 2 Nr. 1 i.V.m. ErwG 17 (VRRL) | `U` | `W2` | `B1` | Dual-Use-Verbraucheröffnung in DIRL ErwG 17 („freistehen“) vs. VRRL ErwG 17 („sollte … betrachtet werden“) |
| [EU-BEF-052](#eu-bef-052) | Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) & Warenkauf-RL (`02019L0771-20260731`) | Art. 8 Abs. 2, 5 i.V.m. Art. 22 Abs. 1 (DIRL); Art. 7 Abs. 3, 5 i.V.m. Art. 21 Abs. 1 (WKRL) | `L` | `W2` | `B1` | Merkmalsbezogenes Opt-out von objektiven Sicherheits- und Funktionsaktualisierungen in DIRL (Art. 8 Abs. 5) und WKRL (Art. 7 Abs. 5) |
| [EU-BEF-053](#eu-bef-053) | Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) & Warenkauf-RL (`02019L0771-20260731`) | Art. 12 Abs. 2 i.V.m. Art. 11 Abs. 2, Art. 8 Abs. 2 Buchst. b und ErwG 59 (DIRL); Art. 10 Abs. 1, Art. 11 Abs. 1–2 (WKRL) | `U` | `W2` | `B1` | Offene Beweislastverteilung bei unterlassener Aktualisierung nach einmaliger Bereitstellung (DIRL Art. 12 Abs. 2 vs. Art. 11 Abs. 2; parallel WKRL Art. 11) |
| [EU-BEF-054](#eu-bef-054) | DMA (`32022R1925`) | Art. 2 Nr. 2 Buchst. j i.V.m. Art. 3 Abs. 1–2, 8 und Art. 19 | `L` | `W2` | `B1` | Reine AdTech-/Online-Werbedienste sind mangels Kopplungsdienst nicht als Torwächter benennbar |
| [EU-BEF-055](#eu-bef-055) | DMA (`32022R1925`) | Art. 3 Abs. 2 Buchst. a i.V.m. ErwG 17 | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit bei der 3-Mitgliedstaaten-Schwelle in Art. 3 Abs. 2 Buchst. a |
| [EU-BEF-056](#eu-bef-056) | DMA (`32022R1925`) | Art. 7 Abs. 2 Buchst. a i.V.m. Art. 3 Abs. 10 und Art. 7 Abs. 4 | `U` | `W2` | `B1` | Unklarer Fälligkeitsbeginn der Messenger-Interoperabilität (sofort vs. nach 6-Monats-Frist) |
| [EU-BEF-057](#eu-bef-057) | DMA (`32022R1925`) | Art. 18 Abs. 3 i.V.m. ErwG 75 | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit bei Zählung von 3 Nichteinhaltungsbeschlüssen über Dienste hinweg |
| [EU-BEF-058](#eu-bef-058) | DORA (`02022R2554-20221227`) | Art. 50 Abs. 3–4 i.V.m. Art. 52 Abs. 1 und Art. 35 Abs. 8 | `U` | `W2` | `B2` | Kein harmonisierter EU-Bußgelddeckel für Finanzunternehmen in Art. 50 Abs. 3–4 (im Gegensatz zu Art. 35 Abs. 8) |
| [EU-BEF-059](#eu-bef-059) | DORA (`02022R2554-20221227`, `32022R2554`) | Art. 2 Abs. 3 Buchst. c i.V.m. ErwG 39 | `S` | `W2` | `B1` | Sprachfassungsdivergenz bei kleiner EbAV-Ausnahme (DE „weniger als 15“ vs. EN/FR/ErwG 39 „nicht mehr als 15“) |
| [EU-BEF-060](#eu-bef-060) | DORA (`02022R2554-20221227`, `32022R2554`) | Art. 35 Abs. 6–8 i.V.m. Art. 35 Abs. 1 Buchst. d und Art. 42 Abs. 2, 6 | `L` | `W2` | `B1` | CTPP-Zwangsgelder deckeln rechnerisch bei ≤ 0,504 % Jahresumsatz und erfassen keine inhaltlichen Empfehlungen (Buchst. d) |
| [EU-BEF-061](#eu-bef-061) | DSA (`32022R2065`) | Art. 15 Abs. 2, Art. 19 Abs. 1 UAbs. 2, Art. 24 Abs. 2 und Art. 29 Abs. 1 UAbs. 2 | `K` | `W2` | `B1` | KMU-Asymmetrien bei fehlender 12-Monats-Frist (Art. 15 Abs. 2) und kleinen Suchmaschinen (Art. 24 Abs. 2) |
| [EU-BEF-062](#eu-bef-062) | DSA (`32022R2065`) | Art. 33 Abs. 1, 4, 5 und 6 UAbs. 2 | `G` | `W2` | `B1` | Konstitutive VLOP-/VLOSE-Benennung mit 4-Monats-Verzug und Textspannung bei Schwellenabfall |
| [EU-BEF-063](#eu-bef-063) | DSA (`32022R2065`) | Art. 76 Abs. 1 im Vergleich zu Art. 52 Abs. 4 | `U` | `W2` | `B1` | Doppeldeutige Zwangsgeld-Obergrenze in Art. 76 Abs. 1 (Tages- vs. Jahresumsatz pro Tag) |
| [EU-BEF-064](#eu-bef-064) | DSGVO (`02016R0679-20160504`) | Art. 83 Abs. 3 i.V.m. Abs. 4–6 | `U` | `W2` | `B1` | Mehrdeutiges Konkurrenz-Deckelungsprinzip (Gesamtrahmen vs. konkrete Einzelbuße) in Art. 83 Abs. 3 |
| [EU-BEF-065](#eu-bef-065) | DSM-Urheberrechts-RL (`02019L0790-20190517`) | Art. 3 Abs. 1 vs. Art. 4 Abs. 1, 3 und 4 i.V.m. Art. 6 und Art. 7 Abs. 1 | `K` | `W2` | `B1` | Computerprogramme fehlen im opt-out-festen Forschungs-TDM (Art. 3 Abs. 1), nicht aber im allgemeinen TDM (Art. 4 Abs. 1) |
| [EU-BEF-066](#eu-bef-066) | DSM-Urheberrechts-RL (`02019L0790-20190517`) | Art. 23 Abs. 2 i.V.m. Art. 18–22 | `L` | `W2` | `B1` | Vollausschluss der Urheber von Computerprogrammen von den unionsrechtlichen Mindestrechten der Art. 18–22 |
| [EU-BEF-067](#eu-bef-067) | DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`) | Art. 4 Abs. 3 i.V.m. ErwG 18 | `S` | `W2` | `B1` | ErwG 18 ohne „nur“ in DE und LT: Online-TDM-Vorbehalt in 22 von 24 Fassungen nur maschinenlesbar angemessen |
| [EU-BEF-068](#eu-bef-068) | DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`) | Art. 17 Abs. 6 UAbs. 1 und Art. 30 Abs. 1 UAbs. 2 i.V.m. ErwG 66 | `S` | `W2` | `B1` | 10-Mio.-EUR-Schwelle für neue OCSSP: DE/PL „nicht übersteigt“ (≤) vs. 21 Fassungen und DE-ErwG 66 strikt (<) |
| [EU-BEF-069](#eu-bef-069) | DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`) & Rom-I-VO (`02008R0593-20080724`) | Art. 23 Abs. 1 i.V.m. Art. 18, Art. 22 Abs. 5 und ErwG 81; Art. 3 Abs. 4 Rom-I-VO | `K` | `W2` | `B1` | Unabdingbarkeit nur für Art. 19–21: Art. 22 ohne nationale Option abdingbar, Art. 18 gegenüber Drittstaatsrechtswahl offen |
| [EU-BEF-070](#eu-bef-070) | E-Commerce-RL (`02000L0031-20240217`) | Art. 3 Abs. 4 Buchst. a Ziff. ii | `U` | `W2` | `B1` | Transparenzrisiko zwischen Normtext und EuGH-Sperre gegen generell-abstrakte Plattformgesetze (C-376/22 u. a.) |
| [EU-BEF-071](#eu-bef-071) | E-Commerce-RL (`02000L0031-20240217`) | Art. 5 Abs. 1 Buchst. c | `U` | `W2` | `B1` | Unbestimmte Mehrzahl „Angaben“ und fehlende Telefonpflicht vs. EuGH C-298/07 (zweiter schneller Weg + analoger Rückfallweg) |
| [EU-BEF-072](#eu-bef-072) | E-Commerce-RL (`02000L0031-20240217`, `32000L0031`) | Art. 10 Abs. 1–4 i.V.m. Art. 11 Abs. 1–3 und ErwG 39 | `L` | `W2` | `B1` | Reine E-Mail-Ausnahme entzieht auch Verbrauchern vorvertragliche Pflichten, Eingangsbestätigung und Korrekturmittel |
| [EU-BEF-073](#eu-bef-073) | E-Commerce-RL (`32000L0031`) i.V.m. DSA (`32022R2065`) | Art. 14 (gestrichen) i.V.m. Art. 6 Abs. 3, Art. 89 Abs. 1–2 und Art. 93 Abs. 2 DSA | `K` | `W2` | `B1` | Stichtags-Haftungsumschlag vom 16./17. 2. 2024 zwischen Art. 14 alt und Anscheinshaftung nach Art. 6 Abs. 3 DSA |
| [EU-BEF-074](#eu-bef-074) | eIDAS-VO (`02014R0910-20241018`) & NIS-2-RL (`02022L2555-20221227`, `32022L2555`) | eIDAS Art. 24 Abs. 2 Buchst. fb vs. Art. 19a Abs. 1 Buchst. b; NIS-2 Art. 23 Abs. 4 UAbs. 2, Art. 42 | `K` | `W2` | `B1` | Gespaltene 24h-Meldeuhr (Vorfall vs. Kenntnis) zwischen QTSP, nichtqualifizierten Anbietern und NIS-2 |
| [EU-BEF-075](#eu-bef-075) | ePrivacy-RL (`02002L0058-20091219`) | Art. 1 Abs. 3 vs. Art. 15 Abs. 1 | `U` | `W2` | `B1` | Kategorischer Staatssicherheits-Ausschluss in Art. 1 Abs. 3 vs. EuGH-Einbeziehung anbieterbezogener Pflichten (Privacy International) |
| [EU-BEF-076](#eu-bef-076) | ePrivacy-RL (`02002L0058-20091219`) | Art. 2 Einl. und Art. 3 | `G` | `W2` | `B1` | Stichtagsgebundene Einbeziehung nummernunabhängiger interpersoneller Kommunikationsdienste über die EECC-Verweisumleitung zum 21. 12. 2020 ohne Textänderung |
| [EU-BEF-077](#eu-bef-077) | ePrivacy-RL (`02002L0058-20091219`) | Art. 13 Abs. 3 und 5 i.V.m. Abs. 1 | `U` | `W2` | `B1` | Kein unionsweites Opt-in für juristische Personen (Art. 13 Abs. 5) und Opt-in/Opt-out-Spaltung bei sonstiger Direktwerbung (Art. 13 Abs. 3) |
| [EU-BEF-078](#eu-bef-078) | ePrivacy-RL (`02002L0058-20091219`) | Art. 15 Abs. 1 Satz 1–2 | `U` | `W2` | `B1` | Weite Aufbewahrungsbefugnis in Art. 15 Abs. 1 Satz 2 vs. EuGH-Verbot allgemeiner Vorratsdatenspeicherung (Tele2, La Quadrature du Net) |
| [EU-BEF-079](#eu-bef-079) | ePrivacy-RL (`02002L0058-20091219`) & DSGVO (`02016R0679-20160504`) | Art. 5 Abs. 3 vs. Art. 1 Abs. 1 und Art. 3; DSGVO Art. 2 Abs. 1 | `U` | `W2` | `B1` | Endgeräteschutz des Art. 5 Abs. 3 reicht über Art. 3 und den Personenbezug hinaus (Planet49) |
| [EU-BEF-080](#eu-bef-080) | ePrivacy-RL (`02002L0058-20091219`) & VO (EU) Nr. 611/2013 (`32013R0611`) & DSGVO (`02016R0679-20160504`) | Art. 4 Abs. 3 UAbs. 1–3 i.V.m. VO 611/2013 Art. 2 Abs. 1–3, Art. 3 Abs. 1, 5 und 7, Art. 4 Abs. 1–2 vs. DSGVO Art. 33 Abs. 1, Art. 34 Abs. 1 und 3, Art. 95 | `K` | `W2` | `B1` | Strengeres Datenpannen-Sonderregime für Kommunikationsdienste (keine Risikoschwelle, 24 h, behördliche Zufriedenheit) gegenüber Art. 33–34 DSGVO |
| [EU-BEF-081](#eu-bef-081) | ePrivacy-RL (`02002L0058-20091219`) i.V.m. Verbandsklagen-RL (`02020L1828-20260802`) | RL (EU) 2020/1828 Anhang I Nr. (10) i.V.m. Art. 2 Abs. 1; RL 2002/58/EG Art. 9 bis 12 und Art. 15 Abs. 2 | `L` | `W2` | `B1` | Verbandsklagen-RL Anhang I Nr. (10) erfasst nur Art. 4–8 und 13 — Standortdaten (Art. 9), Anrufweiterschaltung (Art. 11) und Teilnehmerverzeichnisse (Art. 12) ausgeklammert |
| [EU-BEF-082](#eu-bef-082) | ePrivacy-RL (`02002L0058-20091219`, `32002L0058`) | Art. 13 Abs. 4 i.V.m. Art. 2 Buchst. d und h, ErwG 40 und 43 | `S` | `W2` | `B1` | Sprachfassungsdivergenz in Art. 13 Abs. 4: DE/FR/ES „elektronische Nachrichten“ vs. EN/IT/NL/PL „electronic mail“ bei Live- und Automatenanrufen mit verschleierter Anrufernummer |
| [EU-BEF-083](#eu-bef-083) | Fluggastrechte-VO (`32004R0261`) | Art. 5 Abs. 1 Buchst. c Ziff. ii und iii | `S` | `W2` | `B1` | Amtssprachen-Divergenz DE (`≤ 240`/`120` Min.) vs. EN/FR (`< 240`/`120` Min.) an der Grenzminute |
| [EU-BEF-084](#eu-bef-084) | Fluggastrechte-VO (`32004R0261`) | Art. 6 Abs. 1 i.V.m. Art. 7 | `U` | `W2` | `B1` | Transparenzbruch zwischen Verordnungswortlaut (kein Art. 7 bei Verspätung) und EuGH-*Sturgeon* |
| [EU-BEF-085](#eu-bef-085) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 4 Abs. 2 Buchst. c i.V.m. Art. 4 Abs. 1 Buchst. d | `S` | `W2` | `B1` | Art. 4 Abs. 2 Buchst. c DE verlangt unter den Empfängerangaben die LEI des Zahlers statt des Zahlungsempfängers (EN »payee«, FR »bénéficiaire de fonds«) |
| [EU-BEF-086](#eu-bef-086) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 7 Abs. 2 Buchst. b–c, Art. 8 Abs. 1 UAbs. 2, Art. 11 Abs. 2 Buchst. b–c und Art. 12 Abs. 1 UAbs. 2 i.V.m. Art. 4 Abs. 1 Buchst. d und Abs. 2 Buchst. c | `K` | `W2` | `B1` | Erkennungs- und Reaktionspflichten von Empfänger- und zwischengeschalteten ZDL (Art. 7, 8, 11, 12) erfassen die LEI nach Art. 4 Abs. 1 Buchst. d und Abs. 2 Buchst. c nicht |
| [EU-BEF-087](#eu-bef-087) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 20 und Art. 21 Abs. 1 UAbs. 2 i.V.m. Art. 14 Abs. 1 Buchst. d–e und Abs. 2 Buchst. d | `K` | `W2` | `B1` | Zwischengeschaltete CASP prüfen nach Art. 20 und Art. 21 Abs. 1 UAbs. 2 nur Art. 14 Abs. 1 Buchst. a–c: Anschrift, Ausweis- oder Geburtsdaten (Buchst. d) und LEI fallen heraus |
| [EU-BEF-088](#eu-bef-088) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 29 Buchst. c und d i.V.m. Art. 12, Art. 17 und Art. 21 | `K` | `W2` | `B1` | Art. 29 Buchst. c knüpft Mindestsanktionen an fehlende risikobasierte Verfahren zwischengeschalteter ZDL (Art. 12), nicht zwischengeschalteter CASP (Art. 21) |
| [EU-BEF-089](#eu-bef-089) | Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`) | Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 vs. Art. 5 Abs. 2, Art. 6 Abs. 2 und Art. 7 Abs. 3–4 i.V.m. ErwG 30 und 39 | `G` | `W2` | `B1` | Eigentums- und Kontrollprüfung selbst gehosteter Adressen erst bei Einzeltransfer > 1 000 EUR, ohne Zusammenrechnung verbundener Transfers (anders als Art. 5–7) |
| [EU-BEF-090](#eu-bef-090) | Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`) | Art. 16 Abs. 4 i.V.m. Abs. 2 UAbs. 2 und Abs. 3 vs. Art. 14 Abs. 5 UAbs. 2, Abs. 6 und 7 und ErwG 39 | `K` | `W2` | `B1` | Art. 16 Abs. 4 erstreckt die AMLD4-Überprüfungsfiktion wörtlich auf die Eigentumsprüfung selbst gehosteter Adressen (Abs. 2), Art. 14 Abs. 7 nur auf Abs. 6 |
| [EU-BEF-091](#eu-bef-091) | Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`) | Art. 20 i.V.m. Art. 14 Abs. 4, Art. 16 Abs. 1, Art. 19 und ErwG 41 | `S` | `W2` | `B1` | Zwei DE-Abweichungen in Art. 20: nachträgliche Übermittlung („im Anschluss daran“) und „wohin“ statt »including where … to or from« bei selbst gehosteten Adressen |
| [EU-BEF-092](#eu-bef-092) | Geoblocking-VO (`32018R0302`) | Art. 2 Nr. 13 i.V.m. Art. 2 Nr. 12 und ErwG 16 | `U` | `W2` | `B1` | Divergenz bei B2B-Dual-Purpose-Erwerben zwischen Art. 2 Nr. 13 („ausschließlich“) und ErwG 16 (Eigenbedarf) |
| [EU-BEF-093](#eu-bef-093) | Geoblocking-VO (`32018R0302`) | Art. 3 Abs. 1 und 2 vs. Art. 4 Abs. 1 Buchst. b, Art. 5 Abs. 1, Art. 1 Abs. 7, Art. 9 Abs. 2 | `K` | `W2` | `B1` | Spaltung bei elektronischen Urheberrechtsdiensten (Art. 3 und 5 voll anwendbar vs. Art. 4 Abs. 1 Buchst. b ausgenommen) |
| [EU-BEF-094](#eu-bef-094) | Geoblocking-VO (`32018R0302`) | Art. 6 Abs. 1 und 2, Art. 11 Abs. 2 | `V` | `W2` | `B1` | Statischer Verweis in Art. 6 auf aufgehobene Vertikal-GVO 330/2010 ohne Überleitungsklausel in VO 2022/720 |
| [EU-BEF-095](#eu-bef-095) | Geoblocking-VO (`32018R0302`) & CPC-VO (`02017R2394-20260912`) | Art. 7, Art. 8, Art. 10 Abs. 1–3 i.V.m. ErwG 38; CPC-VO Anhang Nr. 27 | `L` | `W2` | `B1` | Durchsetzungsasymmetrie zwischen B2C und geschützten B2B-Endnutzern (CPC-VO, Verbandsklage und Art. 8 nur B2C) |
| [EU-BEF-096](#eu-bef-096) | Geschäftsgeheimnis-RL (`32016L0943`) | Art. 1 Abs. 1 UAbs. 2 i.V.m. Art. 7 Abs. 2 und Art. 9 Abs. 2 UAbs. 3 | `K` | `W2` | `B1` | Obergrenzenkatalog ohne Art. 7 Abs. 2 und Art. 9 Abs. 2 — Mindestbesetzung des Vertraulichkeitskreises nicht ausdrücklich gegen weitergehenden nationalen Schutz gesichert |
| [EU-BEF-097](#eu-bef-097) | Geschäftsgeheimnis-RL (`32016L0943`) | Art. 3 Abs. 1 Buchst. b i.V.m. ErwG 16 | `U` | `W2` | `B1` | Vertragliches Reverse-Engineering-Verbot bei öffentlich verfügbar gemachten Produkten — Satzbau (nur Besitzalternative) vs. ErwG 16 |
| [EU-BEF-098](#eu-bef-098) | Geschäftsgeheimnis-RL (`32016L0943`) | Art. 5 Buchst. b und Art. 3 Abs. 2 i.V.m. ErwG 20 | `K` | `W2` | `B1` | Subjektive Gemeinwohlabsicht beim Whistleblowing — nur im Anwendungsbereich der Hinweisgeber-RL (EU) 2019/1937 über Art. 3 Abs. 2 aufgefangen |
| [EU-BEF-099](#eu-bef-099) | Geschäftsgeheimnis-RL (`32016L0943`) | Art. 13 Abs. 3 Buchst. a i.V.m. Art. 4 Abs. 4, Art. 12 Abs. 1 und ErwG 6, 29 | `U` | `W2` | `B1` | Bezugszeitpunkt der Gutgläubigkeit bei der Abfindung — Wortlaut „zum Zeitpunkt der Nutzung“ schließt den ErwG-29-Fall nach Mitteilung des Inhabers aus |
| [EU-BEF-100](#eu-bef-100) | Hinweisgeber-RL (`02019L1937-20241230`) & KI-Verordnung / AI Act (`02024R1689-20260727`), DMA (`32022R1925`) | Art. 87 KI-VO vs. Art. 2 Abs. 1 Buchst. a i.V.m. Anhang Teil I RL (EU) 2019/1937; Art. 43, Art. 51 und ErwG 103 DMA | `K` | `W2` | `B2` | KI-VO erstreckt die Hinweisgeber-RL ohne Anhangsänderung (anders als DMA, CSDDD und Zwangsarbeits-VO) |
| [EU-BEF-101](#eu-bef-101) | Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`) | Art. 8 Abs. 3–4 i.V.m. Anhang Teil I.B Ziff. xi–xiii und Teil II, ErwG 50 | `U` | `W2` | `B1` | Null-Schwelle des Art. 8 Abs. 4 knüpft an jede Erfassung durch Anhang-I.B/II-Rechtsakte an, ErwG 50 nur an eigene Kanalpflichten |
| [EU-BEF-102](#eu-bef-102) | Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`) | Art. 11 Abs. 2 Buchst. b und d i.V.m. Art. 9 Abs. 1 Buchst. f, Art. 15 Abs. 1 Buchst. a und ErwG 67 | `U` | `W2` | `B2` | Ungeregelter Fristbeginn der externen Rückmeldefrist als Auslöser des Offenlegungsschutzes nach Art. 15 Abs. 1 Buchst. a |
| [EU-BEF-103](#eu-bef-103) | Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`) | Art. 21 Abs. 5 i.V.m. ErwG 93 | `S` | `W2` | `B1` | Beweislastumkehr: deutsches „geltend macht … infolge“ statt Nachweis von Meldung und Benachteiligung (EN/FR/IT/NL/ES) |
| [EU-BEF-104](#eu-bef-104) | Interbankenentgelte-VO / IFReg (`32015R0751`) | Art. 3 Abs. 2 Buchst. a i.V.m. ErwG 22 | `S` | `W2` | `B1` | Niedrigere Debitkartenquote ohne Festbetragsdeckel: EN/FR ausdrücklich optional, DE kumulativ lesbar |
| [EU-BEF-105](#eu-bef-105) | Interbankenentgelte-VO / IFReg (`32015R0751`) | Art. 4 und 5 i.V.m. Art. 2 Nr. 10–12 | `U` | `W2` | `B1` | Co-Branding-Nettovergütung auch ohne Emittenteneigenschaft, mit getrennten Abzugsregeln nach C-549/23 |
| [EU-BEF-106](#eu-bef-106) | Interbankenentgelte-VO / IFReg (`32015R0751`) | Art. 8 Abs. 6 UAbs. 1 und 2 | `S` | `W2` | `B1` | Co-Badging am Terminal: DE lässt kumulative Lesart zu, EN/FR erfassen schon die Einschränkung einer Seite |
| [EU-BEF-107](#eu-bef-107) | Interbankenentgelte-VO / IFReg (`32015R0751`) & PSD2 (`02015L2366-20250117`) | Art. 1 Abs. 5 und Art. 2 Nr. 18 IFReg; Art. 35 Abs. 2 und Art. 62 Abs. 4 PSD2 | `K` | `W2` | `B1` | Co-Branding kann IFReg-Obergrenzen auslösen und die PSD2-Gruppenausnahme unberührt lassen |
| [EU-BEF-108](#eu-bef-108) | Interbankenentgelte-VO / IFReg (`32015R0751`) & Verbandsklagen-RL (`02020L1828-20260802`) | Art. 8 Abs. 2 und 6, Art. 10 Abs. 4 und Art. 15 Abs. 1 IFReg; Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828 | `L` | `W2` | `B2` | IFReg fehlt in Anhang I der Verbandsklagen-RL: unmittelbarer Anknüpfungspunkt für kollektive Durchsetzung fehlt |
| [EU-BEF-109](#eu-bef-109) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 2 Abs. 12 vs. Art. 53 Abs. 2 und Art. 54 Abs. 6 | `K` | `W2` | `B1` | Asymmetrische Open-Source-Spaltung zwischen KI-Systemen und GPAI-Modellen |
| [EU-BEF-110](#eu-bef-110) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 5 Abs. 2 UAbs. 2, Abs. 3 UAbs. 1 Satz 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. a, c | `K` | `W2` | `B1` | Zeitlicher Verweisbruch bei Echtzeit-Biometrie (Art. 5 ab 2025 vs. Art. 49/27 erst 2026/2027) |
| [EU-BEF-111](#eu-bef-111) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 6 Abs. 3 UAbs. 1–3 und Abs. 4 i.V.m. Anhang III | `U` | `W2` | `B1` | Auslegungsdivergenz bei der Hochrisiko-Selbsteinstufungsausnahme nach Art. 6 Abs. 3 |
| [EU-BEF-112](#eu-bef-112) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 88–94, Art. 101 Abs. 1, Art. 111 Abs. 3 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. b | `K` | `W2` | `B1` | Einjährige Bußgeld- und Vollzugslücke bei GPAI-Pflichten (2025/2026) |
| [EU-BEF-113](#eu-bef-113) | KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 99 Abs. 6 und Abs. 6a i.V.m. Art. 99 Abs. 3–5 | `U` | `W2` | `B1` | Ungeklärter Null-Umsatz-Grenzfall bei KMU- und Midcap-Bußgelddeckeln (`min(Festbetrag, p % × 0)`) |
| [EU-BEF-114](#eu-bef-114) | Klauselrichtlinie (`01993L0013-20220528`), UGP-RL (`02005L0029-20260927`) & Verbraucherrechte-RL (`02011L0083-20260927`) | RL 93/13 Art. 8b Abs. 2 i.V.m. Abs. 4; RL 2005/29 Art. 13 Abs. 3 Satz 2 Buchst. a–b (Kontrast RL 2011/83 Art. 24) | `K` | `W2` | `B1` | Gegenläufige Vorbehalte nationaler Bußgeldbeschränkungen in den Omnibus-Richtlinien (Klausel-RL vs. UGP-RL vs. VRRL) |
| [EU-BEF-115](#eu-bef-115) | Klauselrichtlinie (`01993L0013-20220528`), UGP-RL (`02005L0029-20260927`) & Verbraucherrechte-RL (`02011L0083-20260927`) | RL 93/13 Art. 8b Abs. 4–5; RL 2005/29 Art. 13 Abs. 3 Satz 1 und Abs. 4; RL 2011/83 Art. 24 Abs. 3–4 (Kontrast Abs. 6) | `L` | `W2` | `B1` | Omnibus-Bußgeldrahmen abhängig von Umsatzinformation ohne Höher-von-beiden-Regel (4 % vs. 2 Mio. EUR) |
| [EU-BEF-116](#eu-bef-116) | Klauselrichtlinie 93/13/EWG (`01993L0013-20220528`) | Art. 6 Abs. 1 i.V.m. Art. 7 Abs. 1 | `U` | `W2` | `B1` | Richterrechtliche Überformung der Rechtsfolgen missbräuchlicher Klauseln in Art. 6 Abs. 1 und Art. 7 Abs. 1 |
| [EU-BEF-117](#eu-bef-117) | Klauselrichtlinie 93/13/EWG (`01993L0013-20220528`, `31993L0013`) | Art. 1 Abs. 2 i.V.m. ErwG 13 | `U` | `W2` | `B1` | Bereichsausnahme für dispositives nationales Recht ergibt sich erst aus ErwG 13 (nicht aus Art. 1 Abs. 2) |
| [EU-BEF-118](#eu-bef-118) | Maschinen-VO (`02023R1230-20260727`) | Anhang I Teil B Nr. 9 und 14 i.V.m. Art. 25 Abs. 3–4 | `G` | `W2` | `B1` | Schwellenklippen in Anhang I Teil B: kumulative Doppelschwelle bei Metallpressen (Hub > 6 mm und > 30 mm/s) und 3-m-Absturzgrenze bei Personenhebegeräten |
| [EU-BEF-119](#eu-bef-119) | Maschinen-VO (`02023R1230-20260727`) | Art. 8 Abs. 4 Satz 2 i.V.m. Art. 47 Abs. 2 Satz 2 | `S` | `W2` | `B1` | Geltung delegierter KI-Rechtsakte: DE/PL „ab dem 2. August 2028“ vs. EN/FR/IT/ES/NL Höchstfrist („by“, „au plus tard“) |
| [EU-BEF-120](#eu-bef-120) | Maschinen-VO (`02023R1230-20260727`) | Art. 17 vs. Art. 18 Abs. 1 i.V.m. Art. 3 Nr. 16 | `K` | `W2` | `B1` | Herstellerfiktion bei jeder konformitätsrelevanten Veränderung für Einführer/Händler (Art. 17), für sonstige Personen nur bei wesentlicher Veränderung (Art. 18) |
| [EU-BEF-121](#eu-bef-121) | Maschinen-VO (`02023R1230-20260727`) | Art. 47 Abs. 6 i.d.F. VO (EU) 2026/1744 | `S` | `W2` | `B2` | FR-Einwandsfrist gegen delegierte Rechtsakte drei statt zwei Monate (Verlängerung drei statt zwei Monate) |
| [EU-BEF-122](#eu-bef-122) | Maschinen-VO (`02023R1230-20260727`) | Art. 54 Abs. 3 Buchst. b und d i.V.m. Art. 6 Abs. 9, Abs. 10 UAbs. 4 und Art. 50 Abs. 2 | `K` | `W2` | `B1` | Fristnormen vor dem allgemeinen Geltungsbeginn ohne vorgezogene Anwendbarkeit in Art. 54 Abs. 3 (Art. 6 Abs. 9–10, Art. 50 Abs. 2) |
| [EU-BEF-123](#eu-bef-123) | Maschinen-VO (`02023R1230-20260727`) & KI-Verordnung / AI Act (`02024R1689-20260727`) | Art. 8 Abs. 3–4, Art. 54 Abs. 2 MVO i.V.m. Art. 2 Abs. 2, Art. 6 Abs. 1, Art. 113 und Anhang I Abschnitt B Nr. 21 AI Act | `K` | `W2` | `B1` | 18-monatiges Fenster 20. 1. 2027–1. 8. 2028: ML-Sicherheitsbauteile mit Drittprüfung nach Maschinen-VO, aber ohne AI-Act-Hochrisikoeinstufung und nach DE-Wortlaut ohne KI-spezifische Anforderungen |
| [EU-BEF-124](#eu-bef-124) | Maschinen-VO (`02023R1230-20260727`) & Produkthaftungs-RL (`02024L2853-20241118`), CRA (`02024R2847-20241120`) & GPSR (`02023R0988-20260529`) | Art. 18 Abs. 1 MVO; Art. 8 Abs. 2 ProdHaftRL; Art. 22 Abs. 1 CRA; Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR | `K` | `W2` | `B1` | Wesentliche Veränderung für den gewerblichen Eigengebrauch: Herstellerfiktion nach Maschinen-VO und ProdHaftRL, nicht nach CRA |
| [EU-BEF-125](#eu-bef-125) | Maschinen-VO (`02023R1230-20260727`) & Verbandsklagen-RL (`02020L1828-20260802`) | Art. 1 und Art. 2 Abs. 1 MVO i.V.m. Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828 | `L` | `W2` | `B2` | Maschinen-VO fehlt in Anhang I der Verbandsklagen-RL: kollektive Durchsetzung nur über flankierende Anhang-I-Rechtsakte |
| [EU-BEF-126](#eu-bef-126) | Maschinen-VO (`02023R1230-20260727`, `32023R1230`) | Art. 45 Abs. 4 UAbs. 4 i.V.m. Art. 48 Abs. 4–5, Art. 25c Abs. 3 und ErwG 77 | `S` | `W2` | `B1` | DE-Fehlverweis auf Art. 48 Abs. 5 statt Abs. 4 (EN/FR) beim Dringlichkeitsverfahren für konforme Risikoprodukte |
| [EU-BEF-127](#eu-bef-127) | MiCA (`02023R1114-20240109`) | Art. 23 Abs. 1 und 5 i.V.m. Art. 58 Abs. 3 | `G` | `W2` | `B1` | Kumulative Stopp- und Wiederaufnahmeschwellen (Art. 23 Abs. 1 und 5): Hysterese-Band bei nur einer überschrittenen Schwelle und FR-Abweichung in Abs. 1 Buchst. b |
| [EU-BEF-128](#eu-bef-128) | MiCA (`02023R1114-20240109`) | Art. 60 Abs. 3 i.V.m. Art. 3 Abs. 1 Nr. 16 Buchst. j und Art. 60 Abs. 1, 4 | `K` | `W2` | `B1` | Kein Notifizierungsweg für Transferdienstleistungen bei Wertpapierfirmen (Art. 60 Abs. 3 Buchst. a–h), anders als bei Kredit- und E-Geld-Instituten |
| [EU-BEF-129](#eu-bef-129) | MiCA (`02023R1114-20240109`) | Art. 67 Abs. 2 | `S` | `W2` | `B1` | Sinnverkehrtes Neugründungsprivileg für CASP in DE/FR („ein Jahr lang nicht tätig“) gegenüber dem ersten Tätigkeitsjahr in EN/ES/NL |
| [EU-BEF-130](#eu-bef-130) | MiCA (`02023R1114-20240109`) | Art. 143 Abs. 4–5 i.V.m. Art. 48 Abs. 1 und Art. 149 Abs. 3 | `G` | `W2` | `B1` | Bestandsschutz nur für ART-Emittenten, nicht für vor dem 30. 6. 2024 tätige EMT-Emittenten ohne Zulassung als Kredit- oder E-Geld-Institut |
| [EU-BEF-131](#eu-bef-131) | MiCA (`02023R1114-20240109`) i.V.m. Verbandsklagen-RL (`02020L1828-20260802`) | Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828 i.V.m. Art. 13 MiCA | `L` | `W2` | `B2` | MiCA fehlt in Anhang I der Verbandsklagen-RL (anders als MiFID II, PSD2 und Prospekt-VO) |
| [EU-BEF-132](#eu-bef-132) | MiCA (`02023R1114-20240109`, `32023R1114`) | Art. 2 Abs. 1 i.V.m. Art. 5 Abs. 2, Art. 143 Abs. 2 Buchst. b und ErwG 22 | `U` | `W2` | `B1` | Ausschluss emittentenloser Kryptowerte aus Titel II–IV nur in ErwG 22; Art. 5 Abs. 2 läuft nach ESMA-Q&A 2552 leer |
| [EU-BEF-133](#eu-bef-133) | MiCA (`02023R1114-20240109`, `32023R1114`) | Art. 86 Abs. 1–3 i.V.m. ErwG 95 | `L` | `W2` | `B1` | Marktmissbrauchsregime nur für zum Handel zugelassene oder beantragte Kryptowerte (Primärangebot ohne Zulassungsantrag ungeschützt) |
| [EU-BEF-134](#eu-bef-134) | MiCA (`02023R1114-20240109`, `32023R1114`) & PSD2 (`02015L2366-20250117`) | Art. 48 Abs. 2, Art. 60 Abs. 4, Art. 70 Abs. 4 und ErwG 93 MiCA i.V.m. Art. 4 Nr. 25 PSD2 | `U` | `W2` | `B2` | Doppelzulassung MiCA/PSD2 für EMT-Transfers nur über ErwG 93 und EBA-No-Action-Letter (Übergang bis 2. 3. 2026) |
| [EU-BEF-135](#eu-bef-135) | MiCA (`02023R1114-20240109`, `32023R1114`) & Verbraucherrechte-RL (`02011L0083-20260927`) | Art. 13 Abs. 1, 3 und ErwG 37 MiCA vs. Art. 16b Abs. 1 UAbs. 3 und Abs. 6 VRRL | `K` | `W2` | `B1` | Belehrungsmangel ohne Fristfolge: MiCA (14 Tage) verdrängt das unbefristete Widerrufsrecht des Art. 16b VRRL |
| [EU-BEF-136](#eu-bef-136) | NIS-2-RL (`02022L2555-20221227`) | Art. 2 Abs. 4 i.V.m. Art. 3 Abs. 1–3, Art. 21 Abs. 1, Art. 23 Abs. 1 und Anhang I Nr. 8 | `L` | `W2` | `B1` | Eigenständige Drittkategorie der Domänennamen-Registrierungsdienste ohne Kapitel-IV-Pflichten |
| [EU-BEF-137](#eu-bef-137) | NIS-2-RL (`02022L2555-20221227`) | Art. 20 Abs. 1 UAbs. 1 | `S` | `W2` | `B1` | Mehrdeutiger deutscher Verweis in Art. 20 Abs. 1 („für Verstöße gegen diesen Artikel“ statt auf Art. 21) |
| [EU-BEF-138](#eu-bef-138) | NIS-2-RL (`02022L2555-20221227`) i.V.m. DORA (`02022R2554-20221227`) | Art. 2 Abs. 10 NIS-2 i.V.m. Art. 2 Abs. 4 DORA | `L` | `W2` | `B1` | Doppelbefreiung nach Art. 2 Abs. 10 NIS-2 bei nationaler DORA-Ausnahme nach Art. 2 Abs. 4 DORA |
| [EU-BEF-139](#eu-bef-139) | NIS-2-RL (`02022L2555-20221227`) i.V.m. DSGVO (`02016R0679-20160504`) | Art. 35 Abs. 1–2 NIS-2 i.V.m. Art. 58 Abs. 2 Buchst. i und Art. 83 DSGVO | `K` | `W2` | `B1` | Einseitige Ne-bis-in-idem-Sperre in Art. 35 Abs. 2 NIS-2 gegenüber Art. 83 DSGVO |
| [EU-BEF-140](#eu-bef-140) | P2B-VO (`32019R1150`) | Art. 3 Abs. 2 UAbs. 1–3 | `K` | `W2` | `B1` | Kündigungswirkung „innerhalb von 15 Tagen nach Eingang der Mitteilung“ bei längeren Änderungsfristen (> 15 Tage) |
| [EU-BEF-141](#eu-bef-141) | P2B-VO (`32019R1150`) | Art. 3 Abs. 2 UAbs. 5 | `K` | `W2` | `B1` | Art. 3 Abs. 2 UAbs. 5 begrenzt Verzichtsschutz auf „technische Anpassungen“, ErwG 19 nennt „technische oder geschäftliche“ |
| [EU-BEF-142](#eu-bef-142) | P2B-VO (`32019R1150`) | Art. 3 Abs. 3 i.V.m. Art. 5–10 | `L` | `W2` | `B1` | Nichtigkeitsfolge des Art. 3 Abs. 3 greift nur bei Art. 3 Abs. 1–2, nicht bei Verstößen gegen Art. 5–10 |
| [EU-BEF-143](#eu-bef-143) | P2B-VO (`32019R1150`) | Art. 4 Abs. 1–2 i.V.m. Art. 3 Abs. 1 Buchst. c | `U` | `W2` | `B1` | Vorübergehende vollständige Kontoaussetzung in Art. 4 Abs. 1 („einzelne Waren“) vs. Abs. 2 („vollständig zu beenden“) ungeregelt |
| [EU-BEF-144](#eu-bef-144) | P2B-VO (`32019R1150`) | Art. 4 Abs. 3 i.V.m. Art. 11 Abs. 5 | `K` | `W2` | `B1` | Rückverweisung in Art. 4 Abs. 3 („gemäß Artikel 11“) läuft bei kleinen Unternehmen (Art. 11 Abs. 5) ins Leere |
| [EU-BEF-145](#eu-bef-145) | P2B-VO (`32019R1150`) | Art. 12 Abs. 7 i.V.m. Abs. 1 und 3 | `K` | `W2` | `B1` | KMU-Ausnahme in Art. 12 Abs. 7 erfasst dem Wortlaut nach nur Abs. 1 („Die in Absatz 1 genannte Verpflichtung“), anders als Art. 11 Abs. 5 |
| [EU-BEF-146](#eu-bef-146) | P2B-VO (`32019R1150`) & DSA (`32022R2065`) | P2B Art. 4 Abs. 4 Buchst. c, Abs. 5 UAbs. 2; DSA Art. 17 Abs. 1–2, Art. 2 Abs. 4 Buchst. e | `K` | `W2` | `B1` | Wiederholter AGB-Verstoß nach Art. 4 Abs. 4 Buchst. c P2B (keine Begründung, zirkulär) vs. Art. 17 DSA |
| [EU-BEF-147](#eu-bef-147) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 2 UAbs. 2 Buchst. a und Art. 3 Nr. 5 UAbs. 2 i.V.m. ErwG 18 | `U` | `W2` | `B1` | 25-%-Erheblichkeitsschwelle für andere touristische Leistungen steht nur im Erwägungsgrund |
| [EU-BEF-148](#eu-bef-148) | Pauschalreiserichtlinie (`32015L2302`) | Art. 12 Abs. 5 i.V.m. Art. 4 | `U` | `W2` | `B1` | Mitgliedstaatliche Widerrufs-Öffnungsklausel bei Außergeschäftsraumverträgen trotz Vollharmonisierung |
| [EU-BEF-149](#eu-bef-149) | Produkthaftungs-RL (`02024L2853-20241118`) | Art. 6 Abs. 1 Buchst. b vs. Buchst. c | `K` | `W2` | `B1` | Asymmetrie bei gemischter Nutzung: reine Berufsnutzung schließt Sachen (Buchst. b) vs. jegliche Berufsnutzung Daten (Buchst. c) aus |
| [EU-BEF-150](#eu-bef-150) | Produkthaftungs-RL (`02024L2853-20241118`) | Art. 11 Abs. 1 Buchst. e und Abs. 2 i.V.m. Art. 18 | `U` | `W2` | `B1` | Entwicklungsrisiko-Einwand und mitgliedstaatliche Abweichungsmöglichkeit nach Art. 18 erzeugen Rechtsfragmentierung |
| [EU-BEF-151](#eu-bef-151) | Produkthaftungs-RL (`02024L2853-20241118`) | Art. 17 Abs. 2 | `U` | `W2` | `B1` | Latenz-Ausschlussfrist (10 vs. 25 Jahre): Wortlautlesart vs. teleologische ErwG-57-Lesart bei späten Symptomen |
| [EU-BEF-152](#eu-bef-152) | Produkthaftungs-RL (`02024L2853-20241118`) & Produktsicherheits-VO / GPSR (`02023R0988-20260529`) | Art. 8 Abs. 1–4 ProdHaftRL i.V.m. Art. 16 Abs. 1 GPSR | `L` | `W2` | `B1` | Drittlands-Direktversand lässt Geschädigte ohne in der Union ansässigen Haftungsschuldner |
| [EU-BEF-153](#eu-bef-153) | Produkthaftungs-RL (`02024L2853-20241118`, `31985L0374`, `32024L2853`) | Art. 2 Abs. 1 und Art. 21 i.V.m. RL 85/374/EWG Art. 11 | `G` | `W2` | `B1` | Stichtagsklippe für Altprodukte vor dem 9. 12. 2026: nicht-wesentliche Updates lassen Altregime (inkl. 500-ECU-Selbstbehalt) bis Ende 2036 fortgelten |
| [EU-BEF-154](#eu-bef-154) | Produktsicherheits-VO / GPSR (`02023R0988-20260529`) | Art. 2 Abs. 1 UAbs. 3 Buchst. b i.V.m. Art. 19–22, 35–39, 43–52 | `K` | `W2` | `B1` | Auslassung von Kapitel XI (Sanktionen Art. 44) in Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR |
| [EU-BEF-155](#eu-bef-155) | Produktsicherheits-VO / GPSR (`02023R0988-20260529`) & Cyber Resilience Act (`02024R2847-20241120`) | Art. 11 CRA i.V.m. Art. 2 Abs. 1 UAbs. 3 Buchst. b und Art. 8a–8c GPSR | `K` | `W2` | `B1` | Art. 11 CRA reaktiviert GPSR-Kapitel für CRA-Produkte, übersieht aber Kapitel IIa (Notfallverfahren Art. 8a–8c) |
| [EU-BEF-156](#eu-bef-156) | Produktsicherheits-VO / GPSR (`02023R0988-20260529`) & DSA (`32022R2065`) | Art. 22 Abs. 7, 9, 10 Buchst. b, 11 GPSR i.V.m. Art. 19, 23, 29–31 DSA | `U` | `W2` | `B1` | Keine KMU-Ausnahme in Art. 22 GPSR trotz Anknüpfung an DSA Art. 23, 30 und 31 |
| [EU-BEF-157](#eu-bef-157) | Produktsicherheits-VO / GPSR (`02023R0988-20260529`, `32023R0988`) | Art. 13 Abs. 2–3, ErwG 35 | `S` | `W2` | `B2` | Syntaktische Verschiebung in Art. 13 Abs. 2 DE („Auswirkung auf die Sicherheit“) zwischen Teil- und Gesamtprodukthaftung |
| [EU-BEF-158](#eu-bef-158) | Produktsicherheits-VO / GPSR (`02023R0988-20260529`, `32023R0988`) & Warenkauf-RL (`02019L0771-20260731`) | Art. 37 Abs. 1–2, ErwG 88, 90 GPSR i.V.m. Art. 10, 13 RL (EU) 2019/771 | `U` | `W2` | `B1` | Sofortige Rückruferstattung ohne Gewährleistungshierarchie (Art. 37 GPSR vs. RL 2019/771) und ErwG-90-Doppelabhilfesperre |
| [EU-BEF-159](#eu-bef-159) | PSD2 (`02015L2366-20250117`) | Art. 2 Abs. 4 i.V.m. Art. 76–77 und Art. 89 | `L` | `W2` | `B1` | One-Leg-Ausnahmen in Art. 2 Abs. 4 kappen Erstattungsrecht (Art. 76–77) und Ausführungshaftung (Art. 89) für den Unionsbestandteil |
| [EU-BEF-160](#eu-bef-160) | PSD2 (`02015L2366-20250117`) | Art. 73 Abs. 1 i.V.m. Art. 74 Abs. 1–2 | `K` | `W2` | `B1` | Vollständige Zahler-Haftungsfreiheit bei fehlender SCA trotz Vorsatz/grober Fahrlässigkeit (Art. 74 Abs. 2) & strikte Soforterstattung (Art. 73 Abs. 1) |
| [EU-BEF-161](#eu-bef-161) | PSD2 (`02015L2366-20250117`) & DORA (`02022R2554-20221227`) | Art. 96 Abs. 1 UAbs. 2 und Abs. 7 PSD2 i.V.m. Art. 19 Abs. 3 UAbs. 1 DORA | `K` | `W2` | `B1` | Post-DORA-Kundenbenachrichtigungsasymmetrie ab 17. 1. 2025 (potenzielle Auswirkung in PSD2 vs. tatsächliche Auswirkung in DORA Art. 19 Abs. 3) |
| [EU-BEF-162](#eu-bef-162) | PSD2 (`02015L2366-20250117`) & DSGVO (`02016R0679-20160504`) | Art. 94 Abs. 1–2 PSD2 i.V.m. Art. 6 Abs. 1 Buchst. a–b und Art. 7 DSGVO | `U` | `W2` | `B1` | Auslegungskonflikt zwischen „ausdrücklicher Zustimmung“ nach Art. 94 Abs. 2 PSD2 und DSGVO-Vertrags-/Einwilligungsbegriff (EDSA-Leitlinien 06/2020) |
| [EU-BEF-163](#eu-bef-163) | PSD2 (`02015L2366-20250117`, `32015L2366`) | Art. 3 Buchst. b i.V.m. ErwG 11 | `U` | `W2` | `B1` | Handelsagentenausnahme in Art. 3 Buchst. b („nur im Namen“ einer Seite) vs. ErwG 11 Satz 6 (zweiseitige Plattform ohne Geldverfügung) |
| [EU-BEF-164](#eu-bef-164) | Recht auf Reparatur (`32024L1799`) | Art. 1 Abs. 3 i.V.m. Art. 3, Art. 5 Abs. 1, 9, Art. 6 und Anhang II | `L` | `W2` | `B1` | Ökodesign-gebundener 10-Kategorien-Katalog in Anhang II klammert übrige Alltagswaren aus |
| [EU-BEF-165](#eu-bef-165) | Recht auf Reparatur (`32024L1799`) | Art. 4 Abs. 1, 2, 3 und 5 | `L` | `W2` | `B1` | Opt-in-Ausgestaltung des Europäischen Reparaturformulars macht Kostenfreiheit und 30-Tage-Bindung freiwillig |
| [EU-BEF-166](#eu-bef-166) | Roaming-VO (`32022R0612`) | Art. 2 Abs. 2 Buchst. d i.V.m. Art. 13 Abs. 1 UAbs. 3, 4 und 7 sowie Art. 14 Abs. 8 UAbs. 1 | `L` | `W2` | `B1` | Nicht-terrestrische Netze und Drittstaaten: kein RLAH, keine Mehrwertdienste-Warnung und keine Info-Nummer — nur Basis-Preisinformation und Kostenairbag |
| [EU-BEF-167](#eu-bef-167) | Roaming-VO (`32022R0612`) | Art. 8 Abs. 1 UAbs. 4 Satz 4–5 i.V.m. Art. 2 Abs. 2 Buchst. j und ErwG 32 | `V` | `W2` | `B1` | MMS-Einheitsdeckel verweist auf ein Endkunden-Roaminghöchstentgelt, das die Neufassung gestrichen hat |
| [EU-BEF-168](#eu-bef-168) | Roaming-VO (`32022R0612`) | Art. 10 Abs. 3 i.V.m. Abs. 1 und 4 | `S` | `W2` | `B1` | SMS-Vorleistungsdurchschnitt: DE rechnet unentgeltliche ankommende SMS in den Nenner ein, EN/FR/ES nur abgehende und übermittelte SMS |
| [EU-BEF-169](#eu-bef-169) | Roaming-VO (`32022R0612`) | Art. 11 Abs. 1 und 3 | `U` | `W2` | `B1` | Daten-Vorleistungsdeckel pro Gigabyte, Durchschnitt pro Megabyte und offenes Dezimal- vs. Binärverständnis des Gigabyte (Spreizung ≈ 7,37 %) |
| [EU-BEF-170](#eu-bef-170) | Roaming-VO (`32022R0612`) | Art. 14 Abs. 4 UAbs. 7 Satz 2 i.V.m. UAbs. 4–5 | `L` | `W2` | `B1` | Zusätzliche 100-EUR-Meldung und erneute Abschaltung nur bei Standardobergrenze — nicht bei selbst gewählter höherer oder niedrigerer Obergrenze |
| [EU-BEF-171](#eu-bef-171) | Roaming-VO (`32022R0612`) | Art. 14 Abs. 4 UAbs. 7 Satz 3–4 i.V.m. ErwG 50 | `S` | `W2` | `B1` | Fortsetzungs- und Kostenhinweis: DE »In dieser Meldung« (nur 100-EUR-Meldung) vs. EN/FR Plural (Obergrenzen- und 100-EUR-Meldung) |
| [EU-BEF-172](#eu-bef-172) | Rom-I-VO (`02008R0593-20080724`) | Art. 3 Abs. 3–4 | `U` | `W2` | `B1` | Unbestimmtes Drittstaatselement schaltet Binnenfall- und Unionsrechts-Schranken ab (samt Dänemark-Gegensatz zu Rom II) |
| [EU-BEF-173](#eu-bef-173) | Rom-I-VO (`02008R0593-20080724`) | Art. 5 Abs. 2 UAbs. 2 i.V.m. Art. 6 Abs. 4 Buchst. b | `L` | `W2` | `B1` | Schutzgefälle zwischen Einzelbeförderung (kein Günstigkeitsvergleich, Befördererrecht wählbar) und Pauschalreise |
| [EU-BEF-174](#eu-bef-174) | Rom-I-VO (`02008R0593-20080724`) | Art. 7 Abs. 1 i.V.m. ErwG 32 | `K` | `W2` | `B1` | Spannung zwischen Drittstaats-Massenrisiko-Ausschluss in Art. 7 Abs. 1 und ErwG 32 (Rückfall auf Art. 6) |
| [EU-BEF-175](#eu-bef-175) | Rom-I-VO (`02008R0593-20080724`), Brüssel-Ia-VO (`02012R1215-20150226`) & Geoblocking-VO (`32018R0302`) | Rom I Art. 6 Abs. 4 Buchst. a; Brüssel Ia Art. 17 Abs. 1 Buchst. c, Art. 18 Abs. 1; Geoblocking-VO Art. 1 Abs. 6 | `K` | `W2` | `B1` | Kohärenzbruch bei reinen Auslandsdienstleistungen zwischen Art. 6 Abs. 4 Buchst. a und Brüssel Ia Art. 17–18 |
| [EU-BEF-176](#eu-bef-176) | Rom-I-VO / Rom-II-VO (`02008R0593-20080724`, `32007R0864`) | Rom I Art. 9 Abs. 3 vs. Rom II Art. 16 | `K` | `W2` | `B1` | Asymmetrie bei drittstaatlichen Eingriffsnormen zwischen Vertragsrecht (Art. 9 Abs. 3 Rom I) und Deliktsrecht (Art. 16 Rom II) |
| [EU-BEF-177](#eu-bef-177) | Rom-II-VO (`32007R0864`) | Art. 5 Abs. 1 | `U` | `W2` | `B1` | Dreifach negative Produkthaftungskaskade lässt Auffangstatut im Wortlaut offen |
| [EU-BEF-178](#eu-bef-178) | Rom-II-VO (`32007R0864`) | Art. 6 Abs. 4 i.V.m. Art. 6 Abs. 2 | `U` | `W2` | `B1` | Pauschale Rechtswahlsperre des Art. 6 Abs. 4 kollidiert bei bilateralem unlauterem Wettbewerb mit Art. 6 Abs. 2 |
| [EU-BEF-179](#eu-bef-179) | Rom-II-VO (`32007R0864`) | Art. 14 Abs. 3 i.V.m. Art. 1 Abs. 4 | `K` | `W2` | `B1` | Dänemark-Spaltung in der Unionsrechts-Schranke des Art. 14 Abs. 3 mangels Sonderklausel in Art. 1 Abs. 4 |
| [EU-BEF-180](#eu-bef-180) | Rom-II-VO (`32007R0864`) | Art. 31 i.V.m. Art. 32 | `K` | `W2` | `B1` | Wortlautkonflikt zwischen Inkrafttreten (Art. 31) und Geltungsbeginn (Art. 32) erst durch EuGH-Homawoo aufgelöst |
| [EU-BEF-181](#eu-bef-181) | Rom-II-VO (`32007R0864`) & Brüssel-Ia-VO (`02012R1215-20150226`) | Rom II Art. 1 Abs. 2 Buchst. g, Art. 30 Abs. 2; Brüssel Ia Art. 7 Nr. 2 | `L` | `W2` | `B1` | Persönlichkeitsrechte und Verleumdung bleiben seit 2007 trotz Prüfauftrag vollständig vom Kollisionsrecht ausgeschlossen |
| [EU-BEF-182](#eu-bef-182) | Schiffs-Fahrgastrechte-VO (`32010R1177`) | Art. 2 Abs. 2 Buchst. c i.V.m. Art. 3 Buchst. f und t | `U` | `W2` | `B1` | Offene Einordnung von Freizeitfahrten mit 1–2 Übernachtungen an Bord |
| [EU-BEF-183](#eu-bef-183) | Schiffs-Fahrgastrechte-VO (`32010R1177`) | Art. 2 Abs. 2 Buchst. d | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit der 36-Fahrgast-Grenze bei Schiffen ohne Maschinenantrieb |
| [EU-BEF-184](#eu-bef-184) | Schiffs-Fahrgastrechte-VO (`32010R1177`) | Art. 17 Abs. 1–2 und Art. 19 Abs. 2 | `L` | `W2` | `B1` | Hafen-ohne-Terminal-Ausschluss bei Hilfeleistung und fehlender EU-Mindestsatz für Zeitfahrkarten |
| [EU-BEF-185](#eu-bef-185) | SEPA-VO (`02012R0260-20240408`) | Art. 9 Abs. 2 | `U` | `W2` | `B1` | Art. 9 Abs. 2 erfasst nach dem Wortlaut nur die ausdrückliche Vorgabe des Kontomitgliedstaats, nach EuGH C-28/18 (VKI / Deutsche Bahn) auch das mittelbare Wohnsitzerfordernis |
| [EU-BEF-186](#eu-bef-186) | SEPA-VO (`02012R0260-20240408`) | Art. 9 Abs. 2 i.V.m. Art. 3 Abs. 2–3 | `U` | `W2` | `B1` | Art. 9 Abs. 2 bei reinen B2B-Lastschriften: „gemäß Artikel 3 erreichbar“ als Pflicht- oder Tatsachenmerkmal (Art. 3 Abs. 3) |
| [EU-BEF-187](#eu-bef-187) | SEPA-VO (`02012R0260-20240408`, `32024R0886`) | Art. 5a Abs. 4 Buchst. c i.V.m. Abs. 3 UAbs. 1, Abs. 4 Buchst. e und Abs. 5 | `S` | `W2` | `B1` | Divergenz beim Fristbeginn der 10-Sekunden-Gutschriftspflicht des Empfänger-ZDL (DE „von dem“ vs. EN/FR „by/par“ dem Zahler-ZDL) |
| [EU-BEF-188](#eu-bef-188) | UGP-RL (`02005L0029-20260927`) | Anhang I Nr. 2a | `U` | `W2` | `B1` | Syntaktische Mehrdeutigkeit („nicht … oder nicht …“) bei Nachhaltigkeitssiegeln in Anhang I Nr. 2a |
| [EU-BEF-189](#eu-bef-189) | UGP-RL (`02005L0029-20260927`) | Anhang I Nr. 4c i.V.m. Nr. 4a, 4b und Art. 2 Buchst. c, o | `L` | `W2` | `B1` | Per-se-Verbot kompensationsbasierter Klimaneutralitätsaussagen in Anhang I Nr. 4c erfasst nur „ein Produkt“ |
| [EU-BEF-190](#eu-bef-190) | Umweltinformations-RL (`32003L0004`) | Art. 4 Abs. 2 UAbs. 2 Satz 3 i.V.m. Art. 4 Abs. 1 und Abs. 2 Buchst. b, c, e | `L` | `W2` | `B1` | Emissionsklausel sperrt geistiges Eigentum, Rechtspflege und Abs.-1-Gründe nicht automatisch |
| [EU-BEF-191](#eu-bef-191) | Verbandsklagen-RL (`02020L1828-20260802`) | Art. 9 Abs. 1 | `U` | `W2` | `B1` | Ausschluss von Strafschadenersatz steht nur in ErwG 10/42, nicht im verfügenden Text des Art. 9 Abs. 1 |
| [EU-BEF-192](#eu-bef-192) | Verbandsklagen-RL (`02020L1828-20260802`) | Art. 10 Abs. 1–4 | `L` | `W2` | `B1` | Keine unionsrechtliche Drittfinanzierungskontrolle nach Art. 10 bei innerstaatlichen Unterlassungsklagen |
| [EU-BEF-193](#eu-bef-193) | Verbandsklagen-RL (`02020L1828-20260802`) | Art. 11 Abs. 2 und 4 i.V.m. Art. 9 Abs. 2 | `U` | `W2` | `B1` | Bindung schweigender Verbraucher im Opt-out-System an einen unfairen Vergleich bei bloß fakultativen Schutzoptionen |
| [EU-BEF-194](#eu-bef-194) | Verbandsklagen-RL (`02020L1828-20260802`) | Art. 22 Abs. 1 und 3 i.V.m. Art. 16 | `G` | `W2` | `B1` | Zeitliche Übergangsspaltung am 25. 6. 2023 zwischen Klageerhebung (Art. 22 Abs. 1) und Verstoßdatum (Art. 22 Abs. 3) |
| [EU-BEF-195](#eu-bef-195) | Verbraucherkredit-RL (`02023L2225-20231030`) | Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 2 vs. Art. 48 Abs. 1 UAbs. 2 | `K` | `W2` | `B1` | Eintägige Stichtags-Überschneidung am 20. November 2026 („bestehen am“ vs. „ab dem“) |
| [EU-BEF-196](#eu-bef-196) | Verbraucherkredit-RL (`02023L2225-20231030`) | Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 3 i.V.m. Art. 24 Abs. 3–4 vs. Art. 25 Abs. 4–5 | `K` | `W2` | `B1` | Asymmetrische Teilgeltung für unbefristete Altverträge (Art. 24 Abs. 3–4 vs. fehlender Verweis auf Art. 25 Abs. 4–5) |
| [EU-BEF-197](#eu-bef-197) | Verbraucherkredit-RL (`02023L2225-20231030`, `32023L2225`) | Art. 2 Abs. 2 Buchst. h UAbs. 1 vs. UAbs. 2 i.V.m. Art. 43 Abs. 2 | `L` | `W2` | `B1` | BNPL- und Forderungskauf-Asymmetrie zwischen 50-Tage- (UAbs. 1) und 14-Tage-Ausnahme (UAbs. 2) |
| [EU-BEF-198](#eu-bef-198) | Verbraucherkredit-RL (`02023L2225-20231030`, `32023L2225`) | Art. 14 Abs. 4 i.V.m. Art. 18 Abs. 3 Satz 3, Art. 19 Abs. 5 und ErwG 48 | `L` | `W2` | `B1` | „Recht auf Vergessenwerden“ in Art. 14 Abs. 4 auf onkologische Erkrankungen beschränkt mit 0–15-Jahres-Umsetzungsspanne (ohne horizontale Direktwirkung) |
| [EU-BEF-199](#eu-bef-199) | Verbraucherkredit-RL (`02023L2225-20231030`, `32023L2225`) & Verbraucherrechte-RL (`02011L0083-20260927`) | CCD2 Art. 44 Abs. 2 vs. VRRL Art. 24 Abs. 3–4 | `U` | `W2` | `B2` | Fehlende 4-%-/2-Mio.-EUR-Mindesthöchstgrenze für CPC-Geldbußen in Art. 44 Abs. 2 CCD2 gegenüber der Omnibus-Regel (VRRL Art. 24 Abs. 3–4) |
| [EU-BEF-200](#eu-bef-200) | Verbraucherkredit-RL (`02023L2225-20231030`, `32023L2225`), DSGVO (`02016R0679-20160504`) & AI Act (`02024R1689-20260727`) | CCD2 Art. 18 Abs. 8 vs. DSGVO Art. 22 Abs. 1 und AI Act Art. 86 Abs. 3, Art. 113 Buchst. c Ziff. i, Anhang III Nr. 5 Buchst. b | `K` | `W2` | `B1` | Abgesenkte Automatisierungsschwelle in Art. 18 Abs. 8 CCD2 gegenüber Art. 22 DSGVO (schützendere Sonderregel) & Stichtagsvorrang vor AI Act |
| [EU-BEF-201](#eu-bef-201) | Verbraucherrechte-RL (`02011L0083-20260927`) | Art. 3 Abs. 1b i.V.m. Art. 8 Abs. 2 | `K` | `W2` | `B1` | Fernabsatz-Finanzdienstleistungen unterliegen ab 19. 6. 2026 nicht der Button-Lösung des Art. 8 Abs. 2 |
| [EU-BEF-202](#eu-bef-202) | Verbraucherrechte-RL (`02011L0083-20260927`) | Art. 11a i.V.m. Art. 6 Abs. 1 Buchst. h, Art. 10, Art. 16a Abs. 1 Buchst. s und Art. 16b Abs. 1 | `U` | `W2` | `B1` | Fehlende Widerrufsfunktion (Art. 11a) ohne zivilrechtliche Fristhemmung im allgemeinen Regime vs. Art. 16a/16b bei Finanzdienstleistungen |
| [EU-BEF-203](#eu-bef-203) | Verbraucherrechte-RL (`02011L0083-20260927`) | Art. 16 Abs. 1 Buchst. a und m i.V.m. Art. 3 Abs. 1a | `K` | `W2` | `B1` | Datenbezahlte digitale Inhalte und Dienste erlöschen beim Widerrufsrecht ohne Verbrauchereinwilligung und Bestätigung |
| [EU-BEF-204](#eu-bef-204) | Verbraucherrechte-RL (`02011L0083-20260927`) & Verbraucherkredit-RL (`02023L2225-20231030`) | Art. 16b Abs. 1 UAbs. 1 und UAbs. 3 i.V.m. Art. 10 Abs. 1; CCD2 Art. 26 Abs. 2 | `K` | `W2` | `B1` | Ewiges Widerrufsrecht ohne Belehrung (VRRL Art. 16b Abs. 1; CCD2 Art. 26 Abs. 2) sowie 12-Monate-plus-14-Tage-Kappung und fehlende Erfüllungsschranke in CCD2 |
| [EU-BEF-205](#eu-bef-205) | Verbraucherrechte-RL (`02011L0083-20260927`, `32011L0083`) & Brüssel-Ia-VO (`02012R1215-20150226`) & Klauselrichtlinie (`01993L0013-20220528`) | VRRL Art. 2 Nr. 1 i.V.m. ErwG 17; Brüssel Ia Art. 17 Abs. 1; RL 93/13 Art. 2 Buchst. b | `U` | `W2` | `B1` | Divergenz der Dual-Use-Verbraucherdefinition zwischen EuGH-Gruber (geringfügig) und ErwG 17 / YYY (nicht überwiegend) |
| [EU-BEF-206](#eu-bef-206) | Verpackungsverordnung / PPWR (`32025R0040`) | Art. 6 Abs. 2–3, Art. 7 Abs. 1 und Art. 24 Abs. 1, 5 | `G` | `W2` | `B1` | Gleitende Stichtage über Sekundärrechtsakte und E-Commerce-Ausnahme vom 50-%-Leerraumlimit |
| [EU-BEF-207](#eu-bef-207) | Verpackungsverordnung / PPWR (`32025R0040`) | Art. 50 Abs. 5 und Abs. 7 | `G` | `W2` | `B1` | Mehrjähriger Pfandausnahme-Puffer bei Unterschreiten der 90-%-Sammelquote |
| [EU-BEF-208](#eu-bef-208) | Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`) | Art. 10 Abs. 2a RL (EU) 2019/771 vs. ErwG 40 RL (EU) 2024/1799 | `K` | `W2` | `B1` | Auslöse-Divergenz für die +12-Monats-Haftungsverlängerung: tatsächliche Nachbesserung (Art. 10 Abs. 2a) vs. Verbraucherwahl (ErwG 40 R2R) |
| [EU-BEF-209](#eu-bef-209) | Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`) | Art. 10 Abs. 4, Abs. 5 Satz 2 und Art. 11 Abs. 3 i.V.m. Art. 10 Abs. 2a und Abs. 3 | `K` | `W2` | `B1` | Unterbliebene Folgeanpassung von Art. 10 Abs. 4, Abs. 5 Satz 2 und Art. 11 Abs. 3 an die +12-Monats-R2R-Verlängerung (Art. 10 Abs. 2a) |
| [EU-BEF-210](#eu-bef-210) | Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`) | Art. 10 Abs. 5a i.V.m. Art. 10 Abs. 2a, 3 und 5 | `U` | `W2` | `B1` | Umsetzungsgefälle durch Art. 10 Abs. 5a: 48 Monate bei fester 3-Jahres-Haftung (Abs. 3) vs. 36-Monats-Untergrenze bei reiner Verjährungsfrist (Abs. 5) |
| [EU-BEF-211](#eu-bef-211) | Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`) | Art. 13 Abs. 2a i.V.m. Art. 13 Abs. 4 RL (EU) 2019/771 und Art. 15 RL (EU) 2024/1799 | `U` | `W2` | `B1` | Offene individuelle Zivilrechtsfolge bei unterlassener Vorabinformation über Abhilfewahl und +12-Monats-Verlängerung (Art. 13 Abs. 2a) |
| [EU-BEF-212](#eu-bef-212) | Warenkauf-RL (`02019L0771-20260731`), Digitale-Inhalte-RL (`02019L0770-20190522`) & Verbraucherrechte-RL (`02011L0083-20260927`) | Art. 16 Abs. 3 Buchst. b UAbs. 2 (WKRL) vs. Art. 18 Abs. 1 (DIRL) und Art. 13 Abs. 1 (VRRL) | `K` | `W2` | `B1` | Fehlende EU-weite 14-Tage-Rückerstattungsfrist bei Vertragsbeendigung in der Warenkauf-RL (Art. 16 Abs. 3 UAbs. 2) vs. DIRL (Art. 18 Abs. 1) und VRRL (Art. 13 Abs. 1) |
| [EU-BEF-213](#eu-bef-213) | Zahlungskonten-RL / PAD (`32014L0092`) | Art. 1 Abs. 6 UAbs. 1 i.V.m. Art. 2 Nr. 3 vs. ErwG 12 | `U` | `W2` | `B1` | Funktionaler Zahlungskontobegriff (Art. 1 Abs. 6) vs. zusätzliches Kriterium täglicher Nutzung für Spar-, Kreditkarten- und E-Geld-Konten (ErwG 12) |
| [EU-BEF-214](#eu-bef-214) | Zahlungskonten-RL / PAD (`32014L0092`) | Art. 2 Nr. 2, Art. 15 Satz 1, Art. 16 Abs. 2 UAbs. 1 und Art. 19 Abs. 2 Buchst. d | `K` | `W2` | `B1` | Geduldete ohne Aufenthaltstitel: Basiskontoanspruch nach Art. 16 Abs. 2 außerhalb der Legaldefinition des Art. 2 Nr. 2 — Kündigung nach Art. 19 Abs. 2 Buchst. d beim Wechsel von Asyl zu Duldung |
| [EU-BEF-215](#eu-bef-215) | Zahlungskonten-RL / PAD (`32014L0092`) | Art. 8 vs. Art. 4 Abs. 3 und Art. 16 Abs. 9 | `L` | `W2` | `B1` | Paketkonten: Kostenaufschlüsselung der übrigen Paketbestandteile nur bei separat erwerbbarem Zahlungskonto — kein Entbündelungsgebot außerhalb des Basiskontos |
| [EU-BEF-216](#eu-bef-216) | Zahlungskonten-RL / PAD (`32014L0092`) | Art. 11 Abs. 2 Satz 1 vs. Satz 2 und Art. 10 Abs. 4 Buchst. e | `U` | `W2` | `B1` | Grenzüberschreitende Kontoeröffnung: Vorbehalt ausstehender Verpflichtungen sperrt dem Wortlaut nach auch das unentgeltliche 13-Monats-Verzeichnis und die Saldoübertragung |
| [EU-BEF-217](#eu-bef-217) | Zahlungskonten-RL / PAD (`32014L0092`) & PSD2 (`02015L2366-20250117`) | Art. 12 Abs. 3–4 und Art. 13 Abs. 1 i.V.m. Art. 2 Nr. 15; Art. 55 Abs. 2 PSD2 | `L` | `W2` | `B2` | Kontobindung über Kreditvorteile: Verlust eines individuellen Vorteils bei Auflösung des Zahlungskontos ist kein Entgelt i. S. d. Art. 12 Abs. 3 (EuGH C-778/18) |
| [EU-BEF-218](#eu-bef-218) | Zahlungskonten-RL / PAD (`32014L0092`) i.V.m. Geoblocking-VO (`32018R0302`) | Art. 1 Abs. 4 und Art. 15 Satz 1 PAD i.V.m. Art. 1 Abs. 3 Geoblocking-VO | `L` | `W2` | `B1` | Wohnsitzdiskriminierung bei der Kontoeröffnung durch E-Geld- und Zahlungsinstitute weder von Art. 15 PAD (nur Kreditinstitute) noch von der Geoblocking-VO (Finanzdienstleistungsausnahme) erfasst |
| [EU-BEF-219](#eu-bef-219) | Barrierefreiheits-RL / EAA (`32019L0882`) | Art. 2 Abs. 2 Buchst. c und Abs. 3, Art. 3 Nr. 34, Art. 4 Abs. 8, Art. 23 Abs. 2, Anhang I Abschnitt IV Buchst. c und Abschnitt V | `S` | `W1` | `B2` | FR-Berichtigung R(04) vom 19. 10. 2026: Seeverkehr („par mer“), Notruf-„réponse“ und „formats accessibles“ fehlten in der französischen Erstfassung |
| [EU-BEF-220](#eu-bef-220) | Barrierefreiheits-RL / EAA (`32019L0882`) i.V.m. Bahnfahrgastrechte-VO (`32021R0782`) | EAA Art. 3 Nr. 33, Art. 5, Art. 19 Abs. 1 und Art. 20 Abs. 1 UAbs. 4 i.V.m. Art. 2 Abs. 1 und Art. 40 VO (EU) 2021/782 | `V` | `W1` | `B2` | Verweise der EAA auf aufgehobene VO (EG) Nr. 1371/2007, Art. 15–29 VO (EG) Nr. 765/2008 und RL 2008/57/EG — gesetzlich umgeleitet |
| [EU-BEF-221](#eu-bef-221) | Brüssel-Ia-VO (`02012R1215-20150226`) | Art. 7 Nr. 4, Art. 28 Abs. 3–4, Art. 51 Abs. 2 und Art. 63 Abs. 2 | `V` | `W1` | `B2` | Veraltete Verweise auf RL 93/7/EWG, VO (EG) Nr. 1393/2007 sowie Übergangsvorschriften zum Vereinigten Königreich — gesetzlich umgeleitet |
| [EU-BEF-222](#eu-bef-222) | Brüssel-Ia-VO (`02012R1215-20150226`, `32012R1215`) | Art. 45 Abs. 1 Buchst. b, Art. 58 Abs. 1 UAbs. 2 und Art. 65 Abs. 2 Satz 2 | `S` | `W1` | `B2` | Deutsche Amtsblatt-Redaktionsfehler („Rechtsbehelfeingelegt“, „auf öffentlichen Urkunden“, „in den allen Mitgliedstaaten“) |
| [EU-BEF-223](#eu-bef-223) | CPC-VO (`02017R2394-20260912`) | Art. 9 Abs. 3 Buchst. a, Art. 27 Abs. 1 Satz 2 und Anhang Nr. 29 | `S` | `W1` | `B2` | Redaktionelle Fehler der deutschen Fassung (Kasus, Numerus, Reihenfolge der Organe) |
| [EU-BEF-224](#eu-bef-224) | CPC-VO (`02017R2394-20260912`), Data Act (`32023R2854`) & Recht auf Reparatur (`32024L1799`) | Anhang Nr. 29 und 30 i.V.m. Data Act Art. 47 und RL (EU) 2024/1799 Art. 18 | `K` | `W1` | `B2` | Doppelte Anfügung einer Nr. 29 im CPC-Anhang (Data Act und Recht auf Reparatur) — durch Berichtigung ABl. L 90848/2026 zu Nr. 30 bereinigt |
| [EU-BEF-225](#eu-bef-225) | CPC-VO (`02017R2394-20260912`), Verbandsklagen-RL (`02020L1828-20260802`), Bahnfahrgastrechte-VO (`32021R0782`) & Verbraucherkredit-RL (`02023L2225-20231030`) | Art. 2 Abs. 5 und Anhang Nr. 7, 13 und 14 i.V.m. RL (EU) 2020/1828 Art. 21, VO (EU) 2021/782 Art. 40 und RL (EU) 2023/2225 Art. 47 | `V` | `W1` | `B2` | Statische Altverweise der CPC-VO auf aufgehobene Rechtsakte (RL 2009/22/EG; Anhang Nr. 7, 13 und 14) — gesetzlich umgeleitet |
| [EU-BEF-226](#eu-bef-226) | CRA (`02024R2847-20241120`) | Art. 16 Abs. 2 UAbs. 2–3 i.V.m. Art. 14 Abs. 2 Buchst. a–b | `V` | `W1` | `B1` | Redaktionsfehlverweis in Art. 16 Abs. 2 UAbs. 2 („Artikel 14 Absatz 2 Buchstabe a“ statt „Buchstabe b“) — durch UAbs. 3 und Auslegungszusammenhang aufgefangen |
| [EU-BEF-227](#eu-bef-227) | CRA (`02024R2847-20241120`, `32024R2847`) | Art. 64 Abs. 10 | `S` | `W1` | `B2` | Berichtigungsgeschichte zu Art. 64 Abs. 10 („Absätzen 3 bis 9“ → „Absätzen 2 bis 9“) samt Satzfehler „nicht für.“ |
| [EU-BEF-228](#eu-bef-228) | DGA (`02022R0868-20220603`) | Art. 4 Abs. 6 | `G` | `W1` | `B1` | Ausgelaufene 15-Monats-Übergangsgrenze (24. 12. 2024) und Lücke vor Geltungsbeginn in Art. 4 Abs. 6 |
| [EU-BEF-229](#eu-bef-229) | Digitale-Inhalte-RL (`02019L0770-20190522`) | Art. 24 Abs. 2 i.V.m. Art. 24 Abs. 1 UAbs. 2 | `S` | `W1` | `B2` | Ausgelassene Jahreszahl „2022“ in Art. 24 Abs. 2 der deutschen Fassung — durch Art. 24 Abs. 1 UAbs. 2 aufgefangen |
| [EU-BEF-230](#eu-bef-230) | Digitale-Inhalte-RL (`02019L0770-20190522`) & Verbraucherrechte-RL (`02011L0083-20260927`) | Art. 3 Abs. 5 Buchst. e und Buchst. h | `V` | `W1` | `B2` | Veraltete Verweise auf aufgehobene RL 2002/65/EG und RL 2003/98/EG in Art. 3 Abs. 5 DIRL — gesetzlich umgeleitet |
| [EU-BEF-231](#eu-bef-231) | DORA (`02022R2554-20221227`) | Art. 26 Abs. 11 Buchst. a i.V.m. Art. 26 Abs. 8 | `V` | `W1` | `B2` | Redaktionsfehlverweis in Art. 26 Abs. 11 Buchst. a (DE/EN: „Absatz 8 Unterabsatz 2“ statt „Unterabsatz 3“) — durch Del. VO 2025/1190 aufgelöst |
| [EU-BEF-232](#eu-bef-232) | DORA (`02022R2554-20221227`, `32022R2554`) | Art. 3 Nr. 53 i.V.m. Art. 16 Abs. 1 und ErwG 42 | `K` | `W1` | `B1` | Grenzabweichung bei kleiner EbAV: Art. 3 Nr. 53 (< 100 in DE/EN/FR) vs. ErwG 42 („nicht mehr als 100“) |
| [EU-BEF-233](#eu-bef-233) | DORA (`02022R2554-20221227`, `32022R2554`) | Art. 6 Abs. 8 Buchst. h, Art. 16 Abs. 3 Buchst. a, Art. 28 Abs. 2 und Art. 28 Abs. 9 UAbs. 1 Satz 2 | `S` | `W1` | `B2` | Nur-deutsche Übersetzungsfehler (Art. 16 Abs. 3, Art. 28 Abs. 2 und Abs. 9) sowie Berichtigung zu Art. 6 Abs. 8 Buchst. h (ABl. L 90822/2024) |
| [EU-BEF-234](#eu-bef-234) | DSA (`32022R2065`) | Art. 15 Abs. 2 i.V.m. Art. 42 Abs. 1 | `K` | `W1` | `B1` | Auslassung von VLOSE in Art. 15 Abs. 2 — durch Art. 42 Abs. 1 rechtlich aufgefangen |
| [EU-BEF-235](#eu-bef-235) | DSGVO (`02016R0679-20160504`) | Art. 2 Abs. 3 | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene VO (EG) Nr. 45/2001 — durch Art. 99 VO (EU) 2018/1725 aufgefangen |
| [EU-BEF-236](#eu-bef-236) | DSGVO (`02016R0679-20160504`, `32016R0679`) | Art. 15 Abs. 4, Art. 20 Abs. 4 und Art. 83 Abs. 1 | `S` | `W1` | `B2` | Verweis- und Redaktionsfehler der Erstfassung ABl. L 119/1 durch Berichtigung ABl. L 127/2 (C2) korrigiert |
| [EU-BEF-237](#eu-bef-237) | DSM-Urheberrechts-RL (`02019L0790-20190517`) i.V.m. DSA (`32022R2065`) | Art. 17 Abs. 3 UAbs. 1–2 i.V.m. Art. 2 Abs. 4 Buchst. b und Art. 89 Abs. 1–2 DSA | `V` | `W1` | `B1` | Art. 17 Abs. 3 verweist auf gestrichenen Art. 14 Abs. 1 RL 2000/31/EG — aufgefangen durch Art. 89 Abs. 2 DSA |
| [EU-BEF-238](#eu-bef-238) | DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`) | Art. 1 Abs. 2 vs. Art. 17 Abs. 3 UAbs. 1 i.V.m. ErwG 65 | `K` | `W1` | `B1` | Unberührtheitsklausel des Art. 1 Abs. 2 nennt nur Art. 24, obwohl Art. 17 Abs. 3 das Hosting-Privileg verdrängt |
| [EU-BEF-239](#eu-bef-239) | DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`) | Art. 17 Abs. 3 UAbs. 1 i.V.m. ErwG 65 | `S` | `W1` | `B2` | Art. 17 Abs. 3 UAbs. 1 „in diesem Artikel“ (DE, DA, FI) vs. „dieser Richtlinie“ (21 Fassungen und DE-ErwG 65) |
| [EU-BEF-240](#eu-bef-240) | E-Commerce-RL (`02000L0031-20240217`) i.V.m. DSA (`32022R2065`) | Art. 16 Abs. 1 Buchst. a und Art. 21 Abs. 2 i.V.m. Art. 89 Abs. 2 DSA | `V` | `W1` | `B1` | Altverweise auf gestrichene Art. 12–15 in Art. 16 Abs. 1a und Art. 21 Abs. 2 — aufgefangen durch Art. 89 Abs. 2 DSA |
| [EU-BEF-241](#eu-bef-241) | E-Commerce-RL (`02000L0031-20240217`) i.V.m. Verbandsklagen-RL (`02020L1828-20260802`) | Art. 1 Abs. 5 Buchst. b, Art. 2 Buchst. a und g, Art. 5 Abs. 1 Buchst. g, Art. 7 Abs. 2, Art. 18 Abs. 2, Anhang | `V` | `W1` | `B2` | Altverweise in der konsolidierten Fassung auf aufgehobene Richtlinien (95/46/EG, 97/66/EG, 97/7/EG, 98/34/EG, 89/48/EWG, 98/27/EG u. a.) — gesetzlich aufgefangen |
| [EU-BEF-242](#eu-bef-242) | E-Commerce-RL (`02000L0031-20240217`, `32000L0031`) | Anhang, 6. Gedankenstrich | `S` | `W1` | `B2` | Englischer Druckfehler im Anhang („consumer contacts“ statt „consumer contracts“) — einheitlich aufgefangen |
| [EU-BEF-243](#eu-bef-243) | eIDAS-VO / NIS-2-RL (`02014R0910-20241018`, `32022L2555`) | eIDAS Art. 52 Abs. 2 Buchst. a i.V.m. NIS-2 Art. 42 | `V` | `W1` | `B2` | Restverweis auf gestrichenen Art. 19 Abs. 4 eIDAS in historischer Inkrafttretensnorm |
| [EU-BEF-244](#eu-bef-244) | ePrivacy-RL (`02002L0058-20091219`) | Art. 15 Abs. 1a | `V` | `W1` | `B2` | Gegenstandsloser Art. 15 Abs. 1a nach Ungültigerklärung der Vorratsdatenspeicherungs-RL 2006/24/EG (Digital Rights Ireland) |
| [EU-BEF-245](#eu-bef-245) | ePrivacy-RL (`02002L0058-20091219`) & DSGVO (`02016R0679-20160504`) | Art. 1 Abs. 2, Art. 2 Einl. und Buchst. f, Art. 4 Abs. 1a, Art. 5 Abs. 3, Art. 13 Abs. 2, Art. 15 Abs. 1–3 i.V.m. DSGVO Art. 94 Abs. 2 | `V` | `W1` | `B1` | Veraltete Verweise auf aufgehobene Datenschutz-RL 95/46/EG und die Art.-29-Datenschutzgruppe — durch Art. 94 Abs. 2 DSGVO aufgefangen |
| [EU-BEF-246](#eu-bef-246) | ePrivacy-RL (`02002L0058-20091219`) & VO (EU) Nr. 611/2013 (`32013R0611`) | Art. 4 Abs. 3 UAbs. 3 Satz 2 i.V.m. VO 611/2013 Art. 4 Abs. 1–2 | `S` | `W1` | `B1` | Deutsche Fassung „verschlüsseln“ in Art. 4 Abs. 3 UAbs. 3 vs. EN/FR/IT/ES „unverständlich“ — durch Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013 aufgefangen |
| [EU-BEF-247](#eu-bef-247) | Fluggastrechte-VO / Bus / Schiff / Rom I (`32004R0261`, `32010R1177`, `32011R0181`, `32015L2302`, `02008R0593-20080724`) | VO 261 Art. 2 Buchst. d–e, Art. 3 Abs. 6, Art. 8 Abs. 2; VO 181 Art. 2 Abs. 8, Art. 3 Buchst. i; VO 1177 Art. 3 Buchst. q, Art. 21; Rom I Art. 6 Abs. 4 Buchst. b i.V.m. RL 2015/2302 Art. 29 | `V` | `W1` | `B2` | Veraltete Verweise auf aufgehobene RL 90/314/EWG — durch Art. 29 RL (EU) 2015/2302 aufgefangen |
| [EU-BEF-248](#eu-bef-248) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 4 Abs. 5, Art. 7 Abs. 5, Art. 14 Abs. 7, Art. 16 Abs. 4, Art. 24, Art. 29, Art. 30 und Art. 38 (Bezugnahmen auf RL (EU) 2015/849) | `V` | `W1` | `B1` | Verweise auf RL (EU) 2015/849 ab 10. 7. 2027 über Art. 77 AMLD6 und Art. 89 AMLR umgeleitet – ohne Tabellenzeilen für Art. 18 Abs. 5–6, 19a und 19b AMLD4 |
| [EU-BEF-249](#eu-bef-249) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 i.V.m. Art. 38 Nr. 4 | `V` | `W1` | `B2` | Unbeschadet-Klausel in Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 verweist auf Art. 19b (Korrespondenzbeziehungen) statt Art. 19a (selbst gehostete Adressen) RL (EU) 2015/849 |
| [EU-BEF-250](#eu-bef-250) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 21 Abs. 1 UAbs. 2 i.V.m. Art. 15 und Art. 17 Abs. 1 UAbs. 2 | `V` | `W1` | `B2` | Art. 21 Abs. 1 UAbs. 2 verweist auf „Artikel 15 Absatz 1“, obwohl Art. 15 keine Absätze hat (DE, EN, FR) |
| [EU-BEF-251](#eu-bef-251) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) | Art. 26 Abs. 3 Satz 1–2 i.V.m. Art. 40 UAbs. 2 | `K` | `W1` | `B2` | Aus VO (EU) 2015/847 übernommene Altverfahrens-Aufbewahrung ab 25. 6. 2015 (Art. 26 Abs. 3): Höchstfrist endete am 25. 6. 2025, sechs Monate nach Geltungsbeginn |
| [EU-BEF-252](#eu-bef-252) | Geldtransfer-VO / TFR II (`02023R1113-20230609`) & MiCA (`02023R1114-20240109`) | Art. 3 Nr. 15, Art. 38 Nr. 1 und Art. 40 TFR II i.V.m. Art. 3 Abs. 1 Nr. 15, Art. 143 Abs. 3 und Art. 149 Abs. 2 MiCA | `U` | `W1` | `B1` | Adressatenstellung von Alt-CASP im MiCA-Übergang (Art. 143 Abs. 3) unter Art. 3 Nr. 15 TFR II („gemäß Artikel 59“) offen – erledigt seit 1. 7. 2026 |
| [EU-BEF-253](#eu-bef-253) | Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`) | Art. 5 Abs. 1, Art. 6 Abs. 2 UAbs. 2 Buchst. b, Art. 18, Art. 21 Abs. 1 UAbs. 1, Art. 22, Art. 28 Abs. 3, Art. 38 Nr. 2 Buchst. c und ErwG 55 | `S` | `W1` | `B2` | Deutsche Redaktionsversehen in Art. 5 Abs. 1, Art. 6 Abs. 2, Art. 18, Art. 21 Abs. 1, Art. 22, Art. 28 Abs. 3, Art. 38 Nr. 2 und ErwG 55 (ohne Rechtsfolge) |
| [EU-BEF-254](#eu-bef-254) | Geoblocking-VO (`32018R0302`) | Art. 1 Abs. 6, Art. 2 Nr. 7 und 16, Art. 10 Abs. 1–2 | `S` | `W1` | `B2` | Redaktionelle Fehler in der deutschen Fassung („Zahlungsdienstleiter“, „Verordnung Nr. (EU)“, „Online-Schnittstelle“) |
| [EU-BEF-255](#eu-bef-255) | Geoblocking-VO (`32018R0302`) | Art. 10 Abs. 1 und 3 | `V` | `W1` | `B2` | Erledigte Änderungsnormen in Art. 10 Abs. 1 und 3 auf aufgehobene Durchsetzungsakte (VO 2006/2004, RL 2009/22/EG) |
| [EU-BEF-256](#eu-bef-256) | Geschäftsgeheimnis-RL (`32016L0943`) | Art. 16 UAbs. 2 i.V.m. UAbs. 1, Art. 9 Abs. 1 und Art. 4 Abs. 3 Buchst. b–c | `K` | `W1` | `B1` | Zwangsgeldpflicht nur für Maßnahmen nach Art. 10 und 12, nicht nach Art. 9 — über Art. 4 Abs. 3 Buchst. b–c und Art. 10/12 aufgefangen |
| [EU-BEF-257](#eu-bef-257) | Geschäftsgeheimnis-RL (`32016L0943`) & DSGVO (`02016R0679-20160504`) | Art. 9 Abs. 4 und ErwG 35 i.V.m. DSGVO Art. 94 Abs. 2 | `V` | `W1` | `B2` | Veralteter Verweis auf die aufgehobene Datenschutz-RL 95/46/EG in Art. 9 Abs. 4 — durch Art. 94 Abs. 2 DSGVO aufgefangen |
| [EU-BEF-258](#eu-bef-258) | Hinweisgeber-RL (`02019L1937-20241230`) | Art. 26 Abs. 2 i.V.m. Art. 8 Abs. 3 und 6 | `S` | `W1` | `B1` | Übergangsfrist Art. 26 Abs. 2: Sprachfassungsanomalien in DE, IT und NL durch Fristablauf erledigt |
| [EU-BEF-259](#eu-bef-259) | Hinweisgeber-RL (`02019L1937-20241230`) & DMA (`32022R1925`) | Anhang Teil I.E.2 Ziff. vii und Teil I.J Ziff. iv i.V.m. Art. 51 DMA | `V` | `W1` | `B2` | Falsche Datumsangaben in den Anhangseinträgen zum DMA (Amtsblattdatum) und zur CSDDD (Erlassdatum) |
| [EU-BEF-260](#eu-bef-260) | Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`) | Art. 20 Abs. 1 Buchst. c samt Fußnote i.V.m. ErwG 99 | `V` | `W1` | `B2` | Prozesskostenhilfe in grenzüberschreitenden Zivilverfahren mit Verweis auf die Mediations-RL 2008/52/EG statt auf die PKH-RL 2003/8/EG |
| [EU-BEF-261](#eu-bef-261) | Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`) & GPSR (`02023R0988-20260529`), NIS-2-RL (`02022L2555-20221227`), Warenkauf-RL (`02019L0771-20260731`), Verbraucherkredit-RL (`02023L2225-20231030`) | Anhang Teil I.C.1 Ziff. i, Teil I.I Ziff. iv und vii, Teil I.J Ziff. iii i.V.m. ErwG 19; Art. 50 GPSR, Art. 44 NIS-2-RL, Art. 23 WKRL, Art. 47 CCD2 | `V` | `W1` | `B2` | Anhang nennt aufgehobene Rechtsakte (RL 2001/95/EG, 1999/44/EG, 2008/48/EG, (EU) 2016/1148), aufgefangen durch Umleitungsnormen der Nachfolgeakte |
| [EU-BEF-262](#eu-bef-262) | Interbankenentgelte-VO / IFReg (`32015R0751`) & PSD2 (`02015L2366-20250117`) | Art. 2 Nr. 24 und Art. 11 Abs. 3 IFReg; Art. 114 UAbs. 1 und 2 sowie Anhang II PSD2 | `V` | `W1` | `B2` | PSD1-Altverweise in der IFReg werden seit 13. Januar 2018 gesetzlich auf die PSD2 umgeleitet |
| [EU-BEF-263](#eu-bef-263) | Maschinen-VO (`02023R1230-20260727`) | Art. 46 Abs. 2 Buchst. c und d i.V.m. Art. 11 Abs. 5–6 und Art. 16 Abs. 2 Buchst. c | `V` | `W1` | `B2` | Art. 46 Abs. 2 Buchst. c verweist auf Identifikations- statt Kontaktangaben (Art. 11 Abs. 5 statt 6) — durch Auffangtatbestand Buchst. d aufgefangen |
| [EU-BEF-264](#eu-bef-264) | MiCA (`02023R1114-20240109`) | Art. 43 Abs. 4, Art. 49 Abs. 5, Art. 59 Abs. 1 Buchst. b, Art. 61 Abs. 1 UAbs. 1, Art. 70 Abs. 2, Art. 111 Abs. 5 Buchst. h | `S` | `W1` | `B2` | Nur-deutsche Verweis- und Übersetzungsfehler (u. a. „Absatz 22“, „Marktteilnehmer“), von Berichtigung R(04) nicht erfasst |
| [EU-BEF-265](#eu-bef-265) | MiCA (`02023R1114-20240109`) | Art. 143 Abs. 2 Buchst. a i.V.m. Art. 149 Abs. 2 | `G` | `W1` | `B1` | Eintägige Stichtagslücke am 30. 12. 2024 für Marketingmitteilungen zu Alt-Token (DE/EN/FR „nach dem“/„after“/„après“) |
| [EU-BEF-266](#eu-bef-266) | MiCA (`02023R1114-20240109`) & DORA (`02022R2554-20221227`) | Art. 34 Abs. 10–11, Art. 68 Abs. 7 und Art. 149 Abs. 2–3 MiCA vs. Art. 2 Abs. 1 Buchst. f und Art. 64 DORA | `K` | `W1` | `B1` | Erledigter Verweisungsvorlauf auf DORA vor dem 17. 1. 2025 (ART-Emittenten ab 30. 6. 2024, CASP ab 30. 12. 2024) |
| [EU-BEF-267](#eu-bef-267) | NIS-2-RL (`02022L2555-20221227`, `32022L2555`) | Art. 10 Abs. 9 und Art. 27 Abs. 1 | `S` | `W1` | `B2` | Deutsche Redaktionsfehler in Art. 27 Abs. 1 („Artikel 4“) und Art. 10 Abs. 9 („Absatz 12 Absatz 1“) |
| [EU-BEF-268](#eu-bef-268) | NIS-2-RL (`02022L2555-20221227`, `32022L2555`) | Art. 33 Abs. 4 Einleitungssatz | `S` | `W1` | `B2` | Berichtigung R(04) zu Art. 33 Abs. 4 („wesentliche“ → „wichtige Einrichtungen“) |
| [EU-BEF-269](#eu-bef-269) | Pauschalreiserichtlinie (`32015L2302`) | Art. 3 Nr. 1 Buchst. c | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene Kfz-Rahmenrichtlinie 2007/46/EG — rechtlich umgeleitet |
| [EU-BEF-270](#eu-bef-270) | Produkthaftungs-RL (`02024L2853-20241118`) | Art. 21 UAbs. 2 i.V.m. Anhang | `V` | `W1` | `B2` | Verweis auf nicht existierenden „Artikel 2 Absatz 5“ in der Anhangs-Entsprechungstabelle |
| [EU-BEF-271](#eu-bef-271) | Produktsicherheits-VO / GPSR (`02023R0988-20260529`) & Produkthaftungs-RL (`02024L2853-20241118`) | Art. 43 Abs. 2 GPSR i.V.m. Art. 21 RL (EU) 2024/2853 | `V` | `W1` | `B1` | Veralteter Verweis auf RL 85/374/EWG in Art. 43 Abs. 2 GPSR — ab 9. 12. 2026 durch Art. 21 RL (EU) 2024/2853 umgeleitet |
| [EU-BEF-272](#eu-bef-272) | Produktsicherheits-VO / GPSR (`02023R0988-20260529`, `32023R0988`) | Art. 9 Abs. 6, 11; Art. 11 Abs. 3; Art. 16 Abs. 3; Art. 19 Buchst. a–b; Art. 22 Abs. 9 | `S` | `W1` | `B2` | Verbindliche Amtsblatt-Berichtigung L 2023/90192 ersetzt „E-Mail-Adresse“ zehnmal durch „elekronische Adresse“ |
| [EU-BEF-273](#eu-bef-273) | PSD2 (`02015L2366-20250117`) | Art. 4 Nr. 41–42; Art. 18 Abs. 6; Art. 38 Abs. 3; Art. 61 Abs. 4; Art. 65 Abs. 3; Art. 94 Abs. 1 | `V` | `W1` | `B2` | Veraltete Verweise auf aufgehobene RL 95/46/EG, VO 45/2001, RL 2008/48/EG (inkl. Art. 18 Abs. 6) und RL 2002/21/EG — gesetzlich umgeleitet |
| [EU-BEF-274](#eu-bef-274) | PSD2 (`02015L2366-20250117`) | Art. 62 Abs. 4; Art. 65 Abs. 6; Art. 67 Abs. 3 Buchst. a; Art. 89 Abs. 2; Art. 103 Abs. 1; Art. 108 Buchst. d; Art. 112 | `S` | `W1` | `B2` | Deutsche Amtsblatt-Redaktionsfehler in Art. 67 Abs. 3, Art. 89 Abs. 2, Art. 108 Buchst. d sowie vier Tippfehler (ABl. L 337, unverändert konsolidiert) |
| [EU-BEF-275](#eu-bef-275) | PSD2 (`02015L2366-20250117`) | Art. 107 Abs. 1 i.V.m. Art. 76 Abs. 4 und Art. 101 Abs. 2 UAbs. 2 | `K` | `W1` | `B1` | Redaktionelle Auslassung von Art. 76 Abs. 4 und Art. 101 Abs. 2 UAbs. 2 in der Vorbehaltsliste des Art. 107 Abs. 1 — durch Richtlinientext selbst aufgefangen |
| [EU-BEF-276](#eu-bef-276) | R2R-RL (`32024L1799`) & Warenkauf-RL (`02019L0771-20260731`) | Art. 21 und Art. 22 Abs. 1 UAbs. 3 vs. ErwG 44 RL (EU) 2024/1799 | `K` | `W1` | `B1` | Eintägige Stichtagskollision am 31. Juli 2026 zwischen Art. 21/Art. 22 („ab dem 31. Juli 2026“) und ErwG 44 („nach dem 31. Juli 2026“) |
| [EU-BEF-277](#eu-bef-277) | Roaming-VO (`32022R0612`) | Art. 8 Abs. 1 UAbs. 1 Buchst. a i.V.m. Art. 9 Abs. 1–2 | `V` | `W1` | `B1` | Aufschlagsdeckel für abgehende Anrufe verweist auf Art. 9 Abs. 2 (Berechnungszeitraum) statt auf Art. 9 Abs. 1 (Obergrenze) |
| [EU-BEF-278](#eu-bef-278) | Rom-I-VO (`02008R0593-20080724`) | Art. 1 Abs. 2 Buchst. j, Art. 4 Abs. 1 Buchst. h, Art. 6 Abs. 4 Buchst. c und Art. 7 Abs. 2, 6 | `V` | `W1` | `B2` | Veraltete Richtlinienverweise (Solvency I, MiFID I, RL 94/47/EG) — durch Nachfolgerechtsakte gesetzlich umgeleitet |
| [EU-BEF-279](#eu-bef-279) | Rom-I-VO (`02008R0593-20080724`, `32008R0593`) | Art. 28 i.V.m. Art. 29 UAbs. 2 | `S` | `W1` | `B1` | Eintages-Divergenz der Erstfassung („nach dem“ vs. „ab dem 17. Dezember 2009“) durch Berichtigung ABl. L 309/87 behoben |
| [EU-BEF-280](#eu-bef-280) | SEPA-VO (`02012R0260-20240408`) & PSD2 (`02015L2366-20250117`) | Art. 5c Abs. 8 UAbs. 1–2 und Abs. 9 SEPA-VO vs. Art. 88 Abs. 1, 2 und 5 PSD2 | `K` | `W1` | `B1` | VoP-Erstattungspflicht nach Art. 5c Abs. 8 SEPA-VO verdrängt die Haftungsfreistellung nach Art. 88 Abs. 2 und 5 PSD2 für Euro-Überweisungen ab 9. 10. 2025 |
| [EU-BEF-281](#eu-bef-281) | SEPA-VO (`02012R0260-20240408`) i.V.m. PSD2 (`02015L2366-20250117`) und DSGVO (`02016R0679-20160504`) | Art. 1 Abs. 2 Buchst. e, Art. 2 Nr. 8, Art. 5 Abs. 2–3 und Art. 10 Abs. 4 SEPA-VO i.V.m. Art. 114 PSD2 und Art. 94 Abs. 2 DSGVO | `V` | `W1` | `B2` | Veraltete Verweise der SEPA-VO auf RL 2007/64/EG, RL 2006/48/EG und RL 95/46/EG — gesetzlich umgeleitet |
| [EU-BEF-282](#eu-bef-282) | SEPA-VO (`02012R0260-20240408`, `32024R0886`) | Art. 2 Nr. 7, Art. 5a Abs. 1 UAbs. 2 und Abs. 3 UAbs. 1 | `S` | `W1` | `B2` | Deutsche Redaktionsfehler in Art. 2 Nr. 7 und Art. 5a Abs. 1, 3 („Zahlungvorgängen“, „erreichbar sind,“, „dem welchem Kalendertag“) — von der Berichtigung R(03) nicht erfasst |
| [EU-BEF-283](#eu-bef-283) | SEPA-VO (`02012R0260-20240408`, `32024R0886`) | Art. 5d Abs. 2 UAbs. 1 und Abs. 3 i.V.m. ErwG 25 VO (EU) 2024/886 | `S` | `W1` | `B1` | Berichtigung R(03) zu Art. 5d Abs. 2 UAbs. 1: DE-Erstfassung „müssen … nicht … überprüfen“ (Pflichtbefreiung) vs. berichtigtes Verbot transaktionsbasierter Sanktionsprüfung |
| [EU-BEF-284](#eu-bef-284) | UGP-RL (`02005L0029-20260927`), Verbraucherrechte-RL (`02011L0083-20260927`), Warenkauf-RL (`02019L0771-20260731`), Pauschalreise-RL (`32015L2302`) & DSGVO (`02016R0679-20160504`) | UGP Art. 3 Abs. 9, Art. 6 Abs. 1 Buchst. g, Anhang I Nr. 26, 29, Anhang II; VRRL Art. 31; WKRL Art. 23; PRRL Art. 29; DSGVO Art. 94 Abs. 2 | `V` | `W1` | `B2` | Veraltete Richtlinienverweise der UGP-RL (2002/65, 1999/44, 97/7, 90/314, 95/46) — gesetzlich umgeleitet |
| [EU-BEF-285](#eu-bef-285) | Umweltinformations-RL / Rom-II-VO / DSGVO (`32003L0004`, `32007R0864`, `02016R0679-20160504`) | RL 2003/4 Art. 4 Abs. 2 UAbs. 3 i.V.m. Buchst. f; Rom II Art. 30 Abs. 2; DSGVO Art. 94 Abs. 2 | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene Datenschutz-RL 95/46/EG — durch Art. 94 Abs. 2 DSGVO aufgefangen |
| [EU-BEF-286](#eu-bef-286) | Verbandsklagen-RL (`02020L1828-20260802`) | Anhang I Nr. (1), (5), (11), (18), (19), (42), (44) | `V` | `W1` | `B2` | Statische Altverweise in Anhang I auf aufgehobene Rechtsakte (Nr. 1, 5, 11, 18, 19, 42, 44 u. a.) — umgeleitet bzw. erledigt |
| [EU-BEF-287](#eu-bef-287) | Verbandsklagen-RL (`02020L1828-20260802`) | Art. 2 Abs. 2 | `S` | `W1` | `B2` | Deutscher Verweisungs- und Textfehler in Art. 2 Abs. 2 („gemäß Artikel 1“ statt „Absatz 1“ / „in Anhang I in Bezug genommenen“) |
| [EU-BEF-288](#eu-bef-288) | Verbandsklagen-RL (`02020L1828-20260802`) i.V.m. DSA (`32022R2065`), Data Act (`02023R2854-20231222`), AI Act (`02024R1689-20260727`), Recht auf Reparatur (`32024L1799`) & CRA (`02024R2847-20241120`) | Anhang I Nr. (67)–(72); DSA Art. 90; Data Act Art. 48; AI Act Art. 110; RL (EU) 2024/1799 Art. 17; CRA Art. 67 | `K` | `W1` | `B2` | Dreifache Änderungsbefehls-Kollision („Nummer (68)“ in DSA, Data Act, AI Act & „(69)“ in R2R/CRA) in Anhang I |
| [EU-BEF-289](#eu-bef-289) | Verbraucherkredit-RL (`02023L2225-20231030`) | Art. 10 Abs. 5 Buchst. d i.V.m. Anhang I | `V` | `W1` | `B2` | Unberichtigt gebliebener „Buchstabe b“-Verweis in Anhang I trotz Berichtigung ABl. L 90798/2026 in Art. 10 Abs. 5 Buchst. d |
| [EU-BEF-290](#eu-bef-290) | Verbraucherkredit-RL (`02023L2225-20231030`) & Verbraucherrechte-RL (`02011L0083-20260927`) | CCD2 Art. 10 Abs. 7, Art. 11 Abs. 6 und Art. 26 Abs. 7 i.V.m. VRRL Art. 16b Abs. 6 | `V` | `W1` | `B2` | Veraltete Verweise auf aufgehobene RL 2002/65/EG in Art. 10 Abs. 7, Art. 11 Abs. 6 und Art. 26 Abs. 7 — gesetzlich umgeleitet |
| [EU-BEF-291](#eu-bef-291) | Verbraucherrechte-RL (`02011L0083-20260927`) | Art. 16 Abs. 1 Buchst. a, Abs. 3 und Art. 16b Abs. 7 Buchst. b | `S` | `W1` | `B2` | Deutsche Amtsblatt-Redaktionsfehler in RL (EU) 2019/2161 („ist ab, sofern“ / „vorstehen“) und RL (EU) 2023/2673 (Fußnote „Wohnimmobilienkreditverträge“) |
| [EU-BEF-292](#eu-bef-292) | Verbraucherrechte-RL (`02011L0083-20260927`) & Verbraucherkredit-RL (`02023L2225-20231030`) | VRRL Art. 15 Abs. 1 i.V.m. CCD2 Art. 47 UAbs. 2, 4 und Anhang IV | `V` | `W1` | `B2` | Veralteter Verweis auf aufgehobene Verbraucherkredit-RL 2008/48/EG — durch Art. 47 RL (EU) 2023/2225 umgeleitet |
| [EU-BEF-293](#eu-bef-293) | Zahlungskonten-RL / PAD (`32014L0092`) | Art. 9, Art. 28 Abs. 1 UAbs. 2 Buchst. a und ErwG 17 | `S` | `W1` | `B2` | Deutsche Amtsblatt-Redaktionsfehler in ErwG 17, Art. 9 und Art. 28 Abs. 1 UAbs. 2 Buchst. a (unberichtigt; R(01)–R(03) ohne DEU) |
| [EU-BEF-294](#eu-bef-294) | Zahlungskonten-RL / PAD (`32014L0092`) | Art. 16 Abs. 2 UAbs. 2 i.V.m. ErwG 37 | `S` | `W1` | `B2` | Echtes-Interesse-Vorbehalt: DE Grundrechte vs. EN/FR/IT/NL/ES Grundfreiheiten der Verträge als Schranke |
| [EU-BEF-295](#eu-bef-295) | Zahlungskonten-RL / PAD (`32014L0092`) & PSD2 (`02015L2366-20250117`) | Art. 19 Abs. 1 vs. Abs. 3–4; Art. 55 Abs. 3 PSD2 | `K` | `W1` | `B2` | PSD-Unterstellung der Basiskonto-Rahmenverträge nennt Abs. 3 (nationale Missbrauchskündigung) nicht als Ausnahme, obwohl Abs. 4 ihn einbezieht |
| [EU-BEF-296](#eu-bef-296) | Zahlungskonten-RL / PAD (`32014L0092`) i.V.m. PSD2 (`02015L2366-20250117`), Verbraucherkredit-RL (`02023L2225-20231030`) & DSGVO (`02016R0679-20160504`) | Art. 1 Abs. 7; Art. 2 Nr. 4, 6, 7, 9; Art. 4 Abs. 1; Art. 5 Abs. 1; Art. 10 Abs. 4 Buchst. e und Abs. 6; Art. 11 Abs. 2; Art. 12 Abs. 3; Art. 16 Abs. 4, 7, 8; Art. 17 Abs. 8; Art. 19 Abs. 1; ErwG 52 | `V` | `W1` | `B1` | Veraltete Verweise auf RL 2007/64/EG (11 Stellen), RL 2005/60/EG, RL 2008/48/EG und RL 95/46/EG — gesetzlich umgeleitet |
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

---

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

---

<a id="eu-bef-003"></a>
### EU-BEF-003 — Anbietergesteuerte Kappung des 14-Tage-Widerrufsrechts durch frei wählbare Zeichnungsfrist (Art. 13 Abs. 5) oder vorgezogene Handelszulassung (Abs. 4)

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 über Märkte für Kryptowerte (MiCA) (`02023R1114-20240109`, `32023R1114`)
- **Normstelle:** Art. 13 Abs. 4–5 i.V.m. Art. 10 Abs. 1 und ErwG 37
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 und der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 und ABl. L 2024/90658 vom 30. 10. 2024 (`02023R1114-20240109`); Erstfassung ABl. L 150 vom 9. 6. 2023, S. 40, für Erwägungsgründe (`32023R1114`); Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/GeltungUndTokenKategorien.lean` (`theorem art13_widerrufsrecht_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Kleinanleger, die andere Kryptowerte direkt vom Anbieter oder über einen platzierenden CASP erwerben, haben nach Art. 13 Abs. 1 ein Widerrufsrecht: „Kleinanleger haben eine Frist von 14 Kalendertagen“. Zwei Umstände, die der Anbieter selbst steuert, beseitigen es. (1) Setzt der Anbieter nach Art. 10 Abs. 1 eine Zeichnungsfrist, „so kann das Widerrufsrecht nach Ablauf der Zeichnungsfrist nicht mehr ausgeübt werden“ (Art. 13 Abs. 5). Eine Mindestdauer der Zeichnungsfrist sieht Art. 10 Abs. 1 nicht vor; er regelt für Anbieter, „die für ihr öffentliches Angebot dieser Kryptowerte eine Frist setzen“, nur die Veröffentlichung des Ergebnisses. Kauft ein Kleinanleger am letzten Zeichnungstag, kann er nur noch am Kauftag widerrufen (Lean: verbleibende Zeichnungsfrist `0`, Tag `0` → `.ja`, Tag `1` → `.nein`; bei `3` verbleibenden Tagen ist Tag `4` ausgeschlossen). (2) Das Widerrufsrecht „gilt nicht, wenn die Kryptowerte bereits vor ihrem Kauf durch den Kleinanleger zum Handel zugelassen waren“ (Art. 13 Abs. 4). Führt der Anbieter die Handelszulassung vor Verkaufsbeginn herbei, entfällt das Widerrufsrecht für alle Käufer (Lean: `.nein`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Schutzlücke (`L`): Bestand und Dauer des Widerrufsrechts hängen an Umständen, die der verpflichtete Anbieter gestaltet. Die Kappung ist nach ErwG 37 gewollt. Der Befund erreicht dennoch `W3`, weil Anbieter die 14-tägige Schutzwirkung durch eine kurze Zeichnungsfrist auf den Kauftag verkürzen oder durch eine vorgezogene Handelszulassung vollständig ausschalten können (gezielte Ausschaltung durch Adressatengestaltung, vgl. EU-BEF-001 und EU-BEF-004).
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 37 belegt die bewusste Entscheidung: Um zeitlich begrenzte Angebote abzuschließen, „sollte das Widerrufsrecht vom Kleinanleger nach Ablauf der Zeichnungsfrist nicht mehr ausgeübt werden“; der Ausschluss bei Handelszulassung wird damit begründet, „da der Preis der betreffenden Kryptowerte in diesem Falle von den Schwankungen der Märkte für Kryptowerte abhängig wäre“. Eine Mindestzeichnungsfrist, eine Fristhemmung bei fehlender Belehrung (Art. 13 Abs. 3 verlangt nur die Information im Whitepaper) oder ein Umgehungsverbot enthält die Verordnung nicht. Das Widerrufsrecht für Fernabsatz-Finanzdienstleistungen ist nach ErwG 37 verdrängt (EU-BEF-135). Die Wohlverhaltenspflichten des Art. 14 erlauben allenfalls ein aufsichtsrechtliches Vorgehen gegen missbräuchliche Gestaltungen, begründen aber kein Widerrufsrecht. EuGH-Rechtsprechung zu Art. 13 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Kappung nach Abs. 5, der Ausschluss nach Abs. 4 und die fehlende Mindestzeichnungsfrist stehen im Verordnungstext. Das Modell zählt die verbleibende Zeichnungsfrist in ganzen Kalendertagen ab dem Kauftag und übergibt die Kleinanlegereigenschaft als Parameter; eine aufsichtsrechtliche Beanstandung extrem kurzer Zeichnungsfristen nach Art. 14 ist nicht modelliert.

---

<a id="eu-bef-004"></a>
### EU-BEF-004 — Click-through-Herabstufung zur VRL kappt Insolvenzschutz für Drittleister

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b und Art. 19 Abs. 1, 3
- **Fassung / Stand:** ABl. L 326 vom 11. 12. 2015 (`32015L2302`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W3` | `B1`
- **Lean-Beweise:** `EuLawLean/Pauschalreise/BegriffeUndGeltung.lean` (`theorem clickThrough_und_vrl_grenzen`), `EuLawLean/Pauschalreise/GewaehrleistungUndInsolvenz.lean` (`theorem insolvenzschutz_vrl_falle_und_art23_definition`, `theorem vrl_ohne_info_loest_pauschalreiseregeln_aus`)
- **Sachverhalt & Auslösefall (AK-3):** Vermittelt ein Flugportal binnen 24 Stunden nach Bestätigung der ersten Buchung gezielt ein Hotel bei einem zweiten Unternehmer, übermittelt aber nur 2 statt aller 3 kumulativ geforderten Datenfelder — Name, Zahlungsdaten und E-Mail-Adresse (z. B. ohne Weiterleitung der Zahlungsdaten) —, entsteht keine Click-through-Pauschalreise nach Art. 3 Nr. 2 Buchst. b Ziff. v, sondern lediglich eine verbundene Reiseleistung (VRL, Art. 3 Nr. 5 Buchst. b). Der VRL-Insolvenzschutz nach Art. 19 Abs. 1 deckt ausschließlich Zahlungen ab, die der Vermittler selbst vom Reisenden erhalten hat — nicht aber Zahlungen an den zweiten Leistungserbringer (oder bei direkter Zahlung an eine insolvente Fluggesellschaft oder Hotelkette).
- **Wirkung & Begründung (AK-2):** Ursache ist eine leicht gestaltbare Abgrenzungs- und Schutzlücke (`L`). Obwohl der Gesetzgeber die Grenzziehung zwischen Click-through-Pauschalreise und VRL bewusst am 3-Datenfelder-Kriterium festgemacht hat, erreicht der Befund `W3`, weil Buchungsportale den vollen Pauschalreise-Insolvenzschutz (Art. 17) und die Gesamtverantwortung (Art. 13) gezielt durch Weglassen eines einzigen Datenfelds im Checkout ausschalten können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abgrenzung (Art. 3 Nr. 2 Buchst. b Ziff. v vs. Nr. 5 Buchst. b). Als ausdrückliche Gegenregel ordnet Art. 19 Abs. 3 an, dass bei Verletzung der VRL-Insolvenzschutz- oder Informationspflichten nach Abs. 1 und 2 die Pauschalreiseregeln der **Art. 9 und 12 sowie des Kapitels IV (Art. 13 bis 16)** ersatzweise gelten (`vrl_ohne_info_loest_pauschalreiseregeln_aus`). Erfüllt der Vermittler aber die formale VRL-Hinweispflicht (Anhang II), bleibt der reduzierte Insolvenzschutz bestehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das kumulative 3-Datenfelder-Kriterium, der beschränkte VRL-Insolvenzschutz und die Rückfallfolge des Art. 19 Abs. 3 sind unmittelbar im Richtlinientext kodifiziert und im Lean-Modell exakt nachgebildet.

---

<a id="eu-bef-005"></a>
### EU-BEF-005 — 100-Minuten-Selbsthilferecht erfasst nur öffentliche Bahn-/Busdienste (kein Taxi) und hat Fristgrenz-Lesarten

- **Rechtsakt / CELEX:** Bahnfahrgastrechte-VO (EU) 2021/782 (`32021R0782`)
- **Normstelle:** Art. 18 Abs. 3 UAbs. 2 i.V.m. Abs. 2, Abs. 3 UAbs. 3 und Art. 20 Abs. 2 Buchst. b, Abs. 3
- **Fassung / Stand:** ABl. L 172 vom 17. 5. 2021 (`32021R0782`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Bahn/VerspaetungUndEntschaedigung.lean` (`theorem art18_60_und_100_minuten_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Werden einem gestrandeten Bahnfahrgast (erwartete Zielverspätung ≥ 60 Min.) die verfügbaren Optionen für eine Weiterreise „nicht binnen 100 Minuten nach der planmäßigen Abfahrtszeit“ mitgeteilt, berechtigt Art. 18 Abs. 3 UAbs. 2 nur zu einem Vertrag „mit anderen Anbietern öffentlicher Verkehrsdienste mit der Eisenbahn, dem Reisebus oder dem Bus“. Taxis, Mietwagen oder andere nichtöffentliche Verkehre sind dort nicht genannt und ohne Einverständnis nach Abs. 3 UAbs. 1 unionsrechtlich nicht vom Selbsthilferecht gedeckt. Zugleich lässt die Formulierung „nicht binnen 100 Minuten“ offen, ob eine Mitteilung exakt in der 100. Minute bereits verspätet ist oder erst ab der 101. Minute (`Lesart100Minuten`: 99/100 vs. 100/101 Min.).
- **Wirkung & Begründung (AK-2):** Ursache ist eine sachliche Beschränkung des Selbsthilferechts (`L`) samt minimaler Fristgrenz-Mehrdeutigkeit. Die Wirkung ist `W2`, weil der Gesetzgeber die Beschränkung auf öffentliche Bahn-/Busdienste bewusst gewählt hat (vgl. Öffnungsklausel in UAbs. 3) und das Ergebnis für Taxis vom nationalen Recht abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Beschränkung mit mehreren unionsrechtlichen und nationalen Gegenregeln: (1) Nach Art. 18 Abs. 2 kann das Eisenbahnunternehmen selbst alternative Verkehrsmittel für die Weiterreise ohne Zusatzkosten organisieren; (2) bei Unterbrechung ohne Fortsetzungsmöglichkeit innerhalb vertretbarer Frist verpflichtet Art. 20 Abs. 3 das Unternehmen zur raschestmöglichen Bereitstellung eines alternativen Verkehrsdienstes; (3) bei notwendiger Übernachtung greift die Hotelpflicht nach Art. 20 Abs. 2 Buchst. b; (4) Art. 18 Abs. 3 UAbs. 3 lässt günstigere nationale Vorschriften (etwa die Eisenbahn-Verkehrsordnung in Deutschland) ausdrücklich unberührt; (5) nach Art. 2 Abs. 6 Buchst. a i.V.m. Abs. 8 UAbs. 2–3 können Mitgliedstaaten Stadt- und Vorortverkehr sowie bis zum 7. 6. 2028 den Regionalverkehr von Art. 18 Abs. 3 ausnehmen; das Selbsthilferecht entfällt dort ganz.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Sowohl die Begrenzung auf öffentliche Bahn-/Busdienste als auch die beiden Fristgrenz-Lesarten (`Lesart100Minuten`) folgen direkt aus Art. 18 Abs. 3 UAbs. 2; günstigeres nationales Recht nach UAbs. 3 ist im Modell bewusst nicht modelliert.

---

<a id="eu-bef-006"></a>
### EU-BEF-006 — Ungeklärter Auslösezeitpunkt der Bahn-Hilfeleistung (Ist- vs. Prognoseverspätung) zwischen Art. 18 Abs. 1, Art. 20 Abs. 2 und Art. 3 Nr. 17

- **Rechtsakt / CELEX:** Bahnfahrgastrechte-VO (EU) 2021/782 (`32021R0782`) i.V.m. Fluggastrechte-VO (`32004R0261`), See- und Binnenschiffs-Fahrgastrechte-VO (`32010R1177`) und Kraftomnibus-Fahrgastrechte-VO (`32011R0181`)
- **Normstelle:** Art. 20 Abs. 2 Einleitung i.V.m. Abs. 1 und Art. 3 Nr. 17 vs. Art. 18 Abs. 1
- **Fassung / Stand:** ABl. L 172 vom 17. 5. 2021 (`32021R0782`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Bahn/HilfeUndBeschwerde.lean` (`theorem art20_2_vs_art18_1_prognose_asymmetrie`, `theorem art20_2_prognose_180min_zeitverlauf_und_lesarten_divergenz`, `theorem art20_2_unterwegs_blockierter_zug_und_unterbringung`, `theorem art20_2_lesarten_monotonie`)
- **Externe Belege:** Vorgängerverordnung (EG) Nr. 1371/2007 Art. 3 Nr. 12, Art. 16 und Art. 18 Abs. 2 (ELI `http://data.europa.eu/eli/reg/2007/1371/oj`); Auslegungsleitlinien der Kommission 2015 zu VO (EG) Nr. 1371/2007 (`52015XC0704(01)`, ABl. C 220 vom 4. 7. 2015, Ziff. 4.3 und 4.4.1); englische und französische Fassungen von Art. 3 Nr. 17 (`actual or expected arrival`, `arrivée réelle ou prévue`) und Art. 20 Abs. 2 (`Where the delay referred to in paragraph 1 amounts to 60 minutes or more`, `Lorsque le retard visé au paragraphe 1 est de 60 minutes ou plus`) aus CELLAR `32021R0782`; EuGH, Urteil vom 26. 9. 2013, *ÖBB-Personenverkehr*, Rs. C-509/11, ECLI:EU:C:2013:613 (betrifft Fahrpreisentschädigung).
- **Sachverhalt & Auslösefall (AK-3):** Steht bereits vor planmäßiger Abfahrt (`t = 0`) oder auf der Strecke bei zunächst noch `< 60` tatsächlich aufgelaufenen Verspätungsminuten (`t = 0…59`) objektiv fest, dass ein Zug eine 180-minütige Verspätung erreichen wird, löst Art. 18 Abs. 1 das Weiterreise-/Erstattungswahlrecht „unverzüglich“ aus („Muss entweder bei der Abfahrt oder im Falle eines verpassten Anschlusses oder eines Zugausfalls vernünftigerweise davon ausgegangen werden, dass bei Ankunft am Zielort gemäß Beförderungsvertrag die Verspätung 60 Minuten oder mehr betragen wird“). Demgegenüber formuliert Art. 20 Abs. 2 Einleitung ohne ausdrückliche Prognoseformel: „Beläuft sich die Verspätung nach Absatz 1 auf 60 Minuten oder mehr oder im Falle eines Zugausfalls bietet das Eisenbahnunternehmen, das den verspäteten oder ausgefallenen Dienst durchführt, den Fahrgästen Folgendes kostenlos an:“. Unter einer reinen Ist-Lesart bleibt Art. 20 Abs. 2 in `t = 0…59` auf `.nein` — einschließlich beim auf der Strecke blockierten Zug nach Buchst. c (`art20_2_unterwegs_blockierter_zug_und_unterbringung`), während bei Zugausfall sofort `.ja` greift (`art20_2_prognose_180min_zeitverlauf_und_lesarten_divergenz`). Unter der an der Legaldefinition des Art. 3 Nr. 17 („die Zeitdifferenz zwischen der planmäßigen Ankunftszeit des Fahrgasts gemäß dem veröffentlichten Fahrplan und dem Zeitpunkt seiner tatsächlichen oder erwarteten Ankunft am Zielbahnhof“) ansetzenden Prognose-Lesart greift Art. 20 Abs. 2 bereits bei `t = 0` (`art20_2_vs_art18_1_prognose_asymmetrie`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine auslegungsbedürftige Spannung zwischen Wortlaut des Art. 20 Abs. 1–2 und Legaldefinition (`U`, ohne Normkollision zu Art. 18 Abs. 1). Die Wirkung ist `W2`: Eine planwidrige Lücke ist nicht belegt, da einerseits der Verzicht auf die Prognoseformel in Art. 20 Abs. 2 schon aus Art. 18 Abs. 2 VO (EG) Nr. 1371/2007 übernommen wurde (und Art. 20 Abs. 1 neben der Ankunft auch die Abfahrtsverspätung nennt), andererseits Art. 3 Nr. 17 die „erwartete“ Ankunft einbezieht; Eisenbahnunternehmen können die Pflicht nicht durch einseitige Gestaltung ausschalten, das Ergebnis im Zeitfenster `t = 0…59` hängt aber von der Auslegung ab.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Umfassende Gegenregeln und Auslegungsfaktoren: (1) Art. 3 Nr. 17 schließt „erwartete“ Ankunftsverspätungen ausdrücklich ein (ebenso EN/FR); (2) Art. 20 Abs. 1 nennt „die geschätzte Abfahrts- und Ankunftszeit des Verkehrsdienstes oder Ersatzverkehrsdienstes zu unterrichten, sobald diese Informationen zur Verfügung stehen“; (3) die Wendung „in angemessenem Verhältnis zur Wartezeit“ betrifft nur den Leistungsumfang, nicht den Auslösezeitpunkt; (4) der Lieferbarkeitsvorbehalt in Art. 20 Abs. 2 Buchst. a („der Entfernung vom Lieferanten, der erforderlichen Lieferzeit und der Kosten vernünftigerweise lieferbar“) begünstigt praktisch frühe Bereitstellungsvorbereitung; (5) Buchst. b („notwendig wird“) ist vorausschauend gefasst, Buchst. c betrifft blockierte Züge unterwegs; (6) der schwellenlose Sofortanspruch bei Zugausfall stützt teleologisch auch frühe Betreuung bei großer Verspätung; (7) nach Art. 2 Abs. 4 können Mitgliedstaaten Inlandsdienste bis zu fünf Jahre von Buchst. a und b ausnehmen; (8) Entstehungsgeschichte seit VO (EG) Nr. 1371/2007 (Schwelle von „mehr als 60“ auf „60 Minuten oder mehr“ verschärft und Zugausfall ergänzt, ohne Prognoseformel einzufügen); (9) Kommissionsleitlinien 2015 (unverbindlich, Ziff. 4.3/4.4.1: vorausschauende Bemessung beim Zugausfall); (10) Verkehrsträger-Querschnitt: Luftverkehr („Ist für ein ausführendes Luftfahrtunternehmen nach vernünftigem Ermessen absehbar, dass sich der Abflug“, Art. 6 Abs. 1 VO 261/2004, zu *Sturgeon* vgl. [EU-BEF-084](#eu-bef-084)) und See-/Binnenschifffahrt („Muss ein Beförderer vernünftigerweise davon ausgehen“, Art. 17 Abs. 1 VO 1177/2010, vgl. [EU-BEF-184](#eu-bef-184)) ordnen die Prognose im Betreuungstatbestand selbst an, während die Bus-VO (Art. 3 Buchst. q VO 181/2011) den Begriff „Verspätung“ umgekehrt streng auf die „tatsächlichen Abfahrt“ verengt und in Art. 19 Abs. 1 von Art. 21 abhebt (vgl. [EU-BEF-019](#eu-bef-019), [EU-BEF-021](#eu-bef-021)); (11) eine unmittelbar zu Art. 20 Abs. 2 VO (EU) 2021/782 bzw. Art. 18 Abs. 2 VO (EG) Nr. 1371/2007 ergangene EuGH-Entscheidung zum Auslösezeitpunkt wurde nicht ermittelt (C-509/11 betrifft Art. 17/19-Entschädigung). Ergänzend zum Selbsthilferecht vgl. [EU-BEF-005](#eu-bef-005).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Reine Modellkonstrukte (keine Unionsrechtslücke) sind die Minuten-Diskretisierung, die vermittelnde Eintrittsschwelle `tats ≥ 1` in `.abEintrittBeiPrognose60Min`, die Übergabe der objektiv erwarteten Verspätung als fester Sachverhaltsparameter sowie die Momentaufnahme ohne zustandsbehaftete Fortschreibung bei späterer Prognosekorrektur nach unten (`HilfeleistungsZeitpunktFall`). Dem Unionsrecht zuzurechnen ist allein die begründete Divergenz zwischen Ist-Lesart und Art.-3-Nr.-17-Prognoselesart im Fenster `t = 0…59` (`art20_2_prognose_180min_zeitverlauf_und_lesarten_divergenz`, `art20_2_vs_art18_1_prognose_asymmetrie`).

---

<a id="eu-bef-007"></a>
### EU-BEF-007 — Eintägige Stichtagsspannung am 28. Juni 2025 zwischen Art. 2 Abs. 1–2 („nach dem“) und Art. 31 Abs. 2 („ab dem“)

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`)
- **Normstelle:** Art. 2 Abs. 1–2 vs. Art. 31 Abs. 2 und Art. 32 Abs. 1 UAbs. 2
- **Fassung / Stand:** ABl. L 151 vom 7. 6. 2019 (`32019L0882`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/EAA/GeltungUndAusnahmen.lean` (`theorem stichtag20250628_grenzen_und_divergenz`)
- **Externe Belege:** EN (`32019L0882`) „placed on the market after 28 June 2025“ / „from 28 June 2025“; FR (konsolidiert `02019L0882-20190607`, Rev. 000.003) „après le 28 juin 2025“ / „à partir du 28 juin 2025“.
- **Sachverhalt & Auslösefall (AK-3):** „Diese Richtlinie gilt für folgende Produkte, die nach dem 28. Juni 2025 in Verkehr gebracht werden“, während die Mitgliedstaaten nach Art. 31 Abs. 2 „ab dem 28. Juni 2025“ anwenden und Art. 32 Abs. 1 UAbs. 2 nur „Vor dem 28. Juni 2025 vereinbarte Dienstleistungsverträge“ schützt. Auslösefall: Ein Geldautomat wird am 28. 6. 2025 in Verkehr gebracht.
- **Wirkung & Begründung (AK-2):** Redaktioneller Systembruch (`K`) in DE, EN und FR; Produkte, die genau am 28. 6. 2025 in Verkehr gebracht wurden, bleiben nach dem Wortlaut dauerhaft außerhalb des Art. 2 Abs. 1 (`W2`, marginale Fallgruppe; anders als EU-BEF-276 keine bloße Erwägungsgrund-Abweichung).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Auffangnorm; Art. 31 Abs. 2 regelt die Anwendung der Umsetzungsmaßnahmen, nicht den Anwendungsbereich. Teleologisch spricht ErwG 101 für einen lückenlosen Übergang.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartStichtag20250628` bildet beide Lesarten ab; der Befund betrifft den Normtext.

---

<a id="eu-bef-008"></a>
### EU-BEF-008 — Stadt-, Vorort- und Regionalverkehrsausnahme (Art. 2 Abs. 2 Buchst. c) vs. Erfassung des Online-Ticketverkaufs als Dienstleistung im elektronischen Geschäftsverkehr (Buchst. f, ErwG 35 und 43)

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. c und f, Art. 3 Nr. 30 und 35–36, Art. 4 Abs. 3 UAbs. 1 i.V.m. ErwG 35 und 43
- **Fassung / Stand:** ABl. L 151 vom 7. 6. 2019 (`32019L0882`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/EAA/GeltungUndAusnahmen.lean` (`theorem nahverkehr_ticketShop_ecommerce_divergenz`, `theorem anhangI_zuordnung_beispiele`), `EuLawLean/EAA/MarktueberwachungUndRechtsbehelfe.lean` (`theorem bruecke_eaa_vs_bahn_nahverkehr_kernbestand`, `theorem bruecke_eaa_vs_bus_linien_vs_gelegenheitsverkehr`, `theorem bruecke_eaa_vs_schiff_keine_nahverkehrsausnahme`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 2 Buchst. c erfasst Personenverkehrsdienste „mit Ausnahme von Stadt-, Vorort- und Regionalverkehrsdiensten, für die nur die Elemente unter Ziffer v gelten“; Buchst. f erfasst daneben Dienstleistungen im elektronischen Geschäftsverkehr, die nach Art. 3 Nr. 30 „im Hinblick auf den Abschluss eines Verbrauchervertrags erbracht werden“. ErwG 35 begründet die Ausnahme damit, dass die Richtlinie die meisten privaten Verkehrserbringer „verpflichten wird, ihre Websites für den Online-Ticketverkauf barrierefrei zu gestalten“; nach ErwG 43 sollen die E-Commerce-Anforderungen „für den Online-Verkauf von jeglichen Produkten oder Dienstleistungen gelten“. Auslösefall: Ticket-Shop-App eines privaten Regionalbusunternehmens mit 300 Beschäftigten.
- **Wirkung & Begründung (AK-2):** Konkurrenzfrage (`U`): Der Wortlaut von Buchst. c spricht für Spezialität (nur Ziff. v), die Erwägungsgründe für die kumulative Erfassung des Ticketverkaufs über Buchst. f samt Anhang I Abschnitte III und IV; Auslegungsrisiko (`W2`). Reine Fahrplan- und Informationsangebote ohne Vertragsschluss bleiben nach beiden Lesarten ausgenommen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für öffentliche Stellen gilt ergänzend RL (EU) 2016/2102 (ErwG 35 Satz 1); keine EuGH-Rechtsprechung. Kleinstunternehmen bleiben nach Art. 4 Abs. 5 befreit (ErwG 35 Satz 2).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartNahverkehrVsECommerce` bildet Spezialität (`.spezialitaetArt2Abs2c`) und kumulative Überlagerung (`.kumulativECommerceErwg35_43`) ab; `elementIstECommerceArt3Nr30` trennt Ticket-Shops von reinen Informationsangeboten. Die Überlagerung läuft im Modell über die Kategorie `personenbefoerderung` statt über eine zweite Kategorie nach Buchst. f; die Rechtsfolge (Anhang I Abschnitte III und IV) ist dieselbe.

---

<a id="eu-bef-009"></a>
### EU-BEF-009 — Kleinstunternehmen-Definition des Art. 3 Nr. 23 (eigene Kennzahlen) vs. ErwG 53 (Empfehlung 2003/361/EG samt Umgehungsrechtsprechung)

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`)
- **Normstelle:** Art. 3 Nr. 23 und Art. 4 Abs. 5 i.V.m. ErwG 53 und 70
- **Fassung / Stand:** ABl. L 151 vom 7. 6. 2019 (`32019L0882`, DE-Berichtigung R(01) nur ErwG 47), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/EAA/GeltungUndAusnahmen.lean` (`theorem kleinstunternehmen_konzernTochter_erwg53_divergenz`), `EuLawLean/EAA/AkteureUndKonformitaet.lean` (`theorem art13_kleinstunternehmen_und_angebotsdauer`)
- **Externe Belege:** Empfehlung 2003/361/EG, Anhang Art. 3 und 6 (Partner- und verbundene Unternehmen, Zurechnung der Kennzahlen); EuGH C-110/13 (*HaTeFo*) zur Umgehungsabwehr beim KMU-Status.
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Nr. 23 definiert das Kleinstunternehmen als „ein Unternehmen, das weniger als zehn Personen beschäftigt und das entweder einen Jahresumsatz von höchstens 2 Mio. EUR erzielt“ — ohne Zurechnung verbundener Unternehmen. ErwG 53 verlangt dagegen, dass Kleinstunternehmen und KMU die Empfehlung 2003/361/EG „und der einschlägigen Rechtsprechung, die darauf ausgerichtet ist, eine Umgehung der Bestimmungen der Empfehlung zu unterbinden, wirklich erfüllen“. Auslösefall: Ein Konzern (500 Beschäftigte, 120 Mio. EUR Umsatz) lagert seinen Online-Shop in eine Tochter mit acht Beschäftigten, 1,9 Mio. EUR Umsatz und 1,5 Mio. EUR Bilanzsumme aus; nach Art. 4 Abs. 5 sind „Kleinstunternehmen, die Dienstleistungen anbieten,“ von den Barrierefreiheitsanforderungen und allen damit zusammenhängenden Verpflichtungen ausgenommen.
- **Wirkung & Begründung (AK-2):** Unbestimmter Rechtsbegriff mit Spannung zwischen Norm und Erwägungsgrund (`U`); ob die Konzernzurechnung nach ErwG 53 greift, ist auslegungsabhängig (`W2`). Nach dem Wortlaut ist die Tochter befreit, nach ErwG 53 ist sie Großunternehmen und an Anhang I Abschnitte III und IV gebunden.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 53 und die Umgehungsrechtsprechung zur Empfehlung 2003/361/EG sprechen für eine Konzernbetrachtung; der operative Text enthält sie nicht. Die Befreiung selbst ist eine bewusste Regelungsentscheidung (ErwG 70), die Konzernfrage nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartKleinstunternehmenArt3Nr23` bildet beide Lesarten ab (`.wortlautArt3Nr23EigeneKennzahlen` vs. `.erwg53Empfehlung2003_361Zurechnung`); die Verbundkennzahlen werden als Eingabe `zugerechneteGesamtKennzahlen` übergeben, ihre Berechnung nach Art. 6 des Anhangs der Empfehlung (anteilige Zurechnung bei Partnerunternehmen) ist nicht modelliert.

---

<a id="eu-bef-010"></a>
### EU-BEF-010 — Kleinstunternehmen-Klippe und Asymmetrie: Vollbefreiung nur bei Dienstleistungen (Art. 4 Abs. 5), bei Produkten nur Dokumentations- und Anzeigeerleichterung (Art. 14 Abs. 4, 8)

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`)
- **Normstelle:** Art. 3 Nr. 23–24, Art. 4 Abs. 5 vs. Art. 14 Abs. 4 und 8
- **Fassung / Stand:** ABl. L 151 vom 7. 6. 2019 (`32019L0882`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/EAA/GeltungUndAusnahmen.lean` (`theorem kleinstunternehmen_asymmetrie_dienstleistung_vs_produkt`, `theorem unternehmensgroesse_schwellen_und_disjunktheit`)
- **Sachverhalt & Auslösefall (AK-3):** „Kleinstunternehmen, die Dienstleistungen anbieten, sind von der Erfüllung der Barrierefreiheitsanforderungen nach Absatz 3 dieses Artikels und von allen Verpflichtungen im Zusammenhang mit der Erfüllung dieser Anforderungen ausgenommen.“ Für Produkte gilt nur: „In Abweichung von Absatz 3 sind Kleinstunternehmen, die mit Produkten befasst sind, von der Anforderung, ihre Beurteilung zu dokumentieren, ausgenommen.“ Auslösefall: Online-Händler mit 9 Beschäftigten befreit, mit 10 Beschäftigten voll verpflichtet; ein E-Book-Reader-Hersteller mit 3 Beschäftigten bleibt voll an Anhang I gebunden.
- **Wirkung & Begründung (AK-2):** Harte Schwellenkante (`G`) als bewusste Regelungsentscheidung (`W2`, ErwG 70–71).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 14 Abs. 1 (unverhältnismäßige Belastung) steht auch Produkt-Kleinstunternehmen offen; Art. 4 Abs. 6 verpflichtet die Mitgliedstaaten zu Leitlinien. Zur Konzernzurechnung siehe EU-BEF-009.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Theoreme bilden Schwellen und Asymmetrie unter beiden Kleinstunternehmen-Lesarten ab; die Konzernzurechnung behandelt EU-BEF-009.

---

<a id="eu-bef-011"></a>
### EU-BEF-011 — Luftverkehrsbegriff des Art. 3 Nr. 31: allgemeine Ankunftsklausel vs. „einschließlich“-Klausel nur für Luftfahrtunternehmen der Union (ErwG 37, VO (EG) Nr. 1107/2006)

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`)
- **Normstelle:** Art. 3 Nr. 31 i.V.m. Art. 2 Abs. 2 Buchst. c und ErwG 37
- **Fassung / Stand:** ABl. L 151 vom 7. 6. 2019 (`32019L0882`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/EAA/MarktueberwachungUndRechtsbehelfe.lean` (`theorem art3Nr31_luftverkehr_istanbul_frankfurt_divergenz`, `theorem bruecke_eaa_vs_flug_territorial_und_art5`)
- **Externe Belege:** Art. 1 Abs. 2 und 3 VO (EG) Nr. 1107/2006 (CELEX 32006R1107): Abs. 2 knüpft an Abflug, Ankunft oder Transit an einem Unionsflughafen an, Abs. 3 erstreckt die Luftfahrtunternehmenspflichten der Art. 3, 4 und 10 auf Drittlandsabflüge nur bei Luftfahrtunternehmen der Gemeinschaft.
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Nr. 31 erfasst Flugdienste, wenn ein Unionsflughafen „abgeflogen, auf einem solchen angekommen oder ein solcher im Transit benutzt wird“, und fügt hinzu: „einschließlich Flüge ab einem in einem Drittland gelegenen Flughafen zu einem im Hoheitsgebiet eines Mitgliedstaats gelegenen Flughafen, wenn diese Dienste von einem Luftfahrtunternehmen der Union betrieben werden“. ErwG 37 Satz 3 verlangt: „Im Fall des Luftverkehrs sollten Luftfahrtunternehmen in der Union hingegen sicherstellen, dass die geltenden Anforderungen dieser Richtlinie auch bei Flügen erfüllt sind, die von einem Flughafen in einem Drittland abgehen“; Satz 4 erstreckt die Pflicht auf sämtliche Luftfahrtunternehmen nur für Flüge aus der Union in Drittländer. Auslösefall: Elektronische Tickets und Echtzeit-Reiseinformationen (Art. 2 Abs. 2 Buchst. c Ziff. iii–iv) eines Drittstaats-Luftfahrtunternehmens für den Flug Istanbul–Frankfurt; der Online-Ticketverkauf an Verbraucher ist daneben nach Art. 2 Abs. 2 Buchst. f zu beurteilen (vgl. EU-BEF-008).
- **Wirkung & Begründung (AK-2):** Nach der Ankunftsklausel wäre der Flug erfasst, wodurch die „einschließlich“-Klausel leerliefe; nach ErwG 37 und dem Vorbild des Art. 1 Abs. 3 VO (EG) Nr. 1107/2006 sind Einwärtsflüge von Drittstaats-Luftfahrtunternehmen ausgenommen (`U`, Auslegungsrisiko `W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine EuGH-Rechtsprechung; Elemente, die im Unionsgebiet angeboten werden, bleiben nach ErwG 37 Satz 2 erfasst. Art. 3 Abs. 1 Buchst. b VO (EG) Nr. 261/2004 folgt derselben Luftfahrtunternehmens-Logik.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartLuftverkehrArt3Nr31` bildet die weite Ankunftslesart und die systematische Lesart nach ErwG 37 ab; unter der systematischen Lesart ist der Luftfahrtunternehmens-Zweig erreichbar (Union `.ja`, Drittstaat `.nein`, EWR/Schweiz `.offen`). Transit über einen Unionsflughafen auf Drittland–Drittland-Strecken wird lesartunabhängig als erfasst modelliert.

---

<a id="eu-bef-012"></a>
### EU-BEF-012 — Redaktioneller Rückbezug „vor diesem Datum“ in Art. 32 Abs. 1 UAbs. 1 (28. 6. 2030 grammatisch vs. 28. 6. 2025 nach ErwG 101)

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`)
- **Normstelle:** Art. 32 Abs. 1 UAbs. 1 i.V.m. ErwG 101
- **Fassung / Stand:** ABl. L 151 vom 7. 6. 2019 (`32019L0882`), Stand 10. 12. 2026; Geltung bis: 28. 6. 2030
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/EAA/GeltungUndAusnahmen.lean` (`theorem art32Abs1_vorDiesemDatum_divergenz`)
- **Externe Belege:** EN (`32019L0882`) „products which were lawfully used by them to provide similar services before that date“; FR (konsolidiert `02019L0882-20190607`) „qu’ils utilisaient légalement pour fournir des services similaires avant cette date“.
- **Sachverhalt & Auslösefall (AK-3):** Der Übergangszeitraum endet am 28. 6. 2030 und erfasst Produkte, „die von ihnen bereits vor diesem Datum zur Erbringung ähnlicher Dienstleistungen rechtmäßig eingesetzt wurden“; das einzige Datum im Satz ist der 28. 6. 2030. ErwG 101 spricht dagegen von einem Übergangszeitraum „von fünf Jahren ab dem Geltungsbeginn dieser Richtlinie“. Auslösefall: Eine Bank stellt am 15. 1. 2026 neue, nicht barrierefreie Terminals auf.
- **Wirkung & Begründung (AK-2):** Mehrdeutiger Rückbezug (`U`) in DE, EN und FR; systematisch-teleologisch (ErwG 101, Art. 32 Abs. 1 UAbs. 2, Abs. 2) ist der 28. 6. 2025 gemeint (`W2`, Auslegungsrisiko bis 2030).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine EuGH-Rechtsprechung; ErwG 101 knüpft zudem an das Inverkehrbringen vor dem Geltungsbeginn an und lässt den Schutz bei Ersetzung entfallen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartArt32Abs1VorDiesemDatum` vergleicht beide Lesarten; die ErwG-101-Bedingungen (Inverkehrbringen vor dem 28. 6. 2025, Wegfall bei Ersetzung während des Übergangszeitraums) sind in `produktUebergangFuerDienstleistungArt32Abs1` abgebildet.

---

<a id="eu-bef-013"></a>
### EU-BEF-013 — EAA fehlt in Anhang I der Verbandsklagen-RL: kollektive Durchsetzung nur mit Einverständnis des Beschwerdeführers (Art. 29 Abs. 2 Buchst. b)

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`) & Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 29 Abs. 1–2 EAA i.V.m. Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828
- **Fassung / Stand:** EAA ABl. L 151 vom 7. 6. 2019 (`32019L0882`), Verbandsklagen-RL konsolidiert 2. 8. 2026 (`02020L1828-20260802`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/32019L0882.txt` (Art. 29), `sources/extracts/02020L1828-20260802.txt` (Art. 2 Abs. 1, Anhang I Nr. 1–72)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 1 RL (EU) 2020/1828 gilt nur für Verbandsklagen gegen Verstöße „gegen die in Anhang I enthaltenen Vorschriften des Unionsrechts“; Anhang I nennt die RL (EU) 2019/770 und 2019/771, nicht aber die RL (EU) 2019/882. Art. 29 Abs. 2 Buchst. b EAA verlangt für Verbände ein Handeln „entweder im Namen oder im Interesse des Beschwerdeführers mit dessen Einverständnis“. Auslösefall: Ein Behindertenverband will gegen einen nicht barrierefreien Online-Shop ohne konkreten Beschwerdeführer auf Unterlassung klagen.
- **Wirkung & Begründung (AK-2):** Lücke im kollektiven Rechtsschutz (`L`); ob die Nichtaufnahme planwidrig ist, ist offen (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 29 Abs. 1 EAA ist Mindeststandard; ErwG 18 RL (EU) 2020/1828 erlaubt nationale Ausdehnung. Parallele Verstöße gegen gelistete Rechtsakte (Fahrgastrechte, Verbraucherrechte) bleiben verbandsklagefähig.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `bruecke_eaa_art29_vs_verbandsklagen_anhangI` setzt das Fehlen in Anhang I als offengelegte Eingabe (`normInAnhangI := false`); belegt ist es durch den Extrakt, nicht durch Lean.

---

<a id="eu-bef-014"></a>
### EU-BEF-014 — Drittstaats-Wohnsitzlücke bei Versicherungssachen in Art. 6 Abs. 1 (anders als Verbraucher- und Arbeitnehmersachen)

- **Rechtsakt / CELEX:** Brüssel-Ia-VO (`02012R1215-20150226`)
- **Normstelle:** Art. 6 Abs. 1 i.V.m. Art. 11 Abs. 2, Art. 18 Abs. 1, Art. 21 Abs. 2, Art. 24 und Art. 25
- **Fassung / Stand:** Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BruesselIa/GeltungUndGerichtsstaende.lean` (`theorem art4_bis_6_drittstaatsbeklagter_vorbehalte_und_asymmetrie`, `theorem art6_1_vorbehalte_universell`)
- **Externe Belege:** Kommissionsvorschlag `KOM(2010) 748 endg.` (nicht umgesetzte allgemeine Erstreckung des Kapitels II auf Drittstaatsbeklagte); RL 2009/138/EG (Solvency II), Art. 162 (Erfordernis einer Unions-Zweigniederlassung für Direktversicherer aus Drittstaaten).
- **Sachverhalt & Auslösefall (AK-3):** Erweitert die Reform von 2012 den unionsweiten Schutz gegen Drittstaatsbeklagte durch Art. 6 Abs. 1 ausdrücklich auf Verbraucher- (Art. 18 Abs. 1) und Arbeitnehmerklagen (Art. 21 Abs. 2), nennt der Vorbehaltskatalog „vorbehaltlich des Artikels 18 Absatz 1, des Artikels 21 Absatz 2 und der Artikel 24 und 25“ den Abschnitt 3 über **Versicherungssachen** gerade nicht (`art4_bis_6_drittstaatsbeklagter_vorbehalte_und_asymmetrie`, `art6_1_vorbehalte_universell`). Verklagt ein Versicherungsnehmer oder Geschädigter einen Versicherer ohne Wohnsitz und ohne Zweigniederlassung/Agentur/Niederlassung (Art. 11 Abs. 2) in einem Mitgliedstaat, richtet sich die Zuständigkeit nach nationalem Recht des jeweiligen Forums (z. B. exorbitant oder lückenhaft) statt nach Abschnitt 3.
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Regelungsbeschränkung in Art. 6 Abs. 1 auf Verbraucher- und Arbeitsverträge (`L`), nachdem die allgemeine Drittstaats-Erweiterung aus `KOM(2010) 748 endg.` im Gesetzgebungsverfahren verworfen wurde. Die Wirkung ist `W2`, weil die praktisch verbleibende Fallgruppe durch Aufsichtsrecht und Niederlassungsfiktion stark verengt ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Wichtige Gegenregeln: (1) Unterhält der Drittstaatsversicherer eine Zweigniederlassung, Agentur oder sonstige Niederlassung in einem Mitgliedstaat, behandelt ihn Art. 11 Abs. 2 für Streitigkeiten aus deren Betrieb als in diesem Mitgliedstaat wohnhaft; (2) aufsichtsrechtlich bedürfen Drittstaatsversicherer für das Direktgeschäft in der Union gemäß Art. 162 RL 2009/138/EG einer zugelassenen Zweigniederlassung; (3) über Art. 6 Abs. 2 stehen dem Kläger am eigenen Wohnsitz jedenfalls alle nationalen Zuständigkeitsgründe wie einem Inländer offen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt exakt den Vorbehaltskatalog des Art. 6 Abs. 1 (`art4_bis_6_drittstaatsbeklagter_vorbehalte_und_asymmetrie`, `art6_1_vorbehalte_universell`) ohne Ausblendung des unberührten Verbraucherschutzes (Art. 18 Abs. 1) und ohne Ausdehnung auf eigenständige Spezialregimes wie Art. 71b Nr. 2 (Unabhängigkeit vom Wohnsitz).

---

<a id="eu-bef-015"></a>
### EU-BEF-015 — Richterrechtliche Ausdifferenzierung des Art. 7 Nr. 2 bei Streudelikten und Online-Persönlichkeitsrechten (eDate / Bolagsupplysningen vs. Shevill / Pinckney)

- **Rechtsakt / CELEX:** Brüssel-Ia-VO (`02012R1215-20150226`)
- **Normstelle:** Art. 7 Nr. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BruesselIa/GeltungUndGerichtsstaende.lean` (`theorem art7_2_delikt_lesarten_bier_edate_bolagsupplysningen`, `theorem art7_2_shevill_pinckney_mosaik_kein_gesamtschaden_am_erfolgsort`, `theorem art7_2_bolagsupplysningen_keine_loeschung_am_blossen_abrufort`)
- **Externe Belege:** EuGH, Urteil vom 7. 3. 1995, *Shevill*, Rs. C-68/93, ECLI:EU:C:1995:61 (Print-Ehrverletzung: Mosaikprinzip am Erfolgsort); EuGH, Urteil vom 25. 10. 2011, *eDate Advertising*, verb. Rs. C-509/09 und C-161/10, ECLI:EU:C:2011:685 (Interessenschwerpunkt bei Online-Persönlichkeitsverletzungen); EuGH, Urteil vom 3. 10. 2013, *Pinckney*, Rs. C-170/12, ECLI:EU:C:2013:635 (IP-Mosaik); EuGH, Urteil vom 17. 10. 2017, *Bolagsupplysningen*, Rs. C-194/16, ECLI:EU:C:2017:766 (Unteilbarkeit von Berichtigung/Löschung); EuGH, Urteil vom 17. 6. 2021, *Mittelbayerischer Verlag*, Rs. C-800/19, ECLI:EU:C:2021:489; EuGH, Urteil vom 21. 12. 2021, *Gtflix Tv*, Rs. C-251/20, ECLI:EU:C:2021:1036; kollisionsrechtliche Parallelkarte: [EU-BEF-181](#eu-bef-181).
- **Sachverhalt & Auslösefall (AK-3):** Der Verordnungstext nennt für unerlaubte Handlungen in Art. 7 Nr. 2 lediglich das Gericht des Ortes, „an dem das schädigende Ereignis eingetreten ist oder einzutreten droht;“ Während für Print-Ehrverletzungen (*Shevill*) und Immaterialgüterrechtsverletzungen (*Pinckney*) am bloßen Erfolgsort lediglich der örtliche Teilschaden verfolgbar ist (Mosaikprinzip, `art7_2_shevill_pinckney_mosaik_kein_gesamtschaden_am_erfolgsort`), eröffnet die Rechtsprechung zu Online-Persönlichkeitsrechtsverletzungen seit *eDate Advertising* und *Bolagsupplysningen* am Mittelpunkt der Interessen des Verletzten die Gesamtschadenszuständigkeit — und beschränkt umgekehrt das unteilbare Begehren auf Richtigstellung und Löschung ausschließlich auf den Handlungsort oder den Interessenschwerpunkt, während am bloßen Abrufort selbst kein Mosaikanspruch auf Löschung besteht (`art7_2_bolagsupplysningen_keine_loeschung_am_blossen_abrufort`, `art7_2_delikt_lesarten_bier_edate_bolagsupplysningen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine hochgradig ausdifferenzierte richterrechtliche Fallgruppenbildung unter einer knappen Generalklausel (`U`). Die Wirkung ist `W2`: Weder die Mosaikgrenze bei Print-/IP-Streudelikten noch die Abgrenzung von Interessenschwerpunkt (*Mittelbayerischer Verlag*: auch bei nicht namentlich genannten mittelbar identifizierbaren Personen) gegenüber teilbarem Schadensersatz (*Gtflix Tv*: Schadensersatz am Erfolgsort bleibt neben unteilbarer Löschungskonzentration möglich) lässt sich aus dem bloßen Normwortlaut des Art. 7 Nr. 2 ablesen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Konsolidierte EuGH-Rechtsprechung seit *Bier* (`30. 11. 1976, Rs. 21/76` — Ubiquitätsprinzip innerhalb des Wortlauts), *Shevill*, *eDate*, *Pinckney*, *Bolagsupplysningen*, *Mittelbayerischer Verlag* und *Gtflix Tv*. Während das Zuständigkeitsrecht hier den Kläger am Interessenschwerpunkt bündelt, fehlt kollisionsrechtlich nach Art. 1 Abs. 2 Buchst. g Rom II weiterhin ein harmonisiertes Statut (siehe [EU-BEF-181](#eu-bef-181)).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt klassische Distanzdelikte, Print-/IP-Streudelikte (`Mosaikprinzip` zwingend am bloßen Erfolgsort unter allen Rechtsprechungslesarten) und Online-Persönlichkeitsrechte (`eDate` / `Bolagsupplysningen`) sowie reinen Wortlaut ohne richterrechtliche Differenzierung.

---

<a id="eu-bef-016"></a>
### EU-BEF-016 — Sprachfassungsdivergenz bei der Ferienhaus-Ausnahme: deutsch „Eigentümer“ vs. englisch „landlord“ (Untervermieter/Verwalter)

- **Rechtsakt / CELEX:** Brüssel-Ia-VO (`02012R1215-20150226`)
- **Normstelle:** Art. 24 Nr. 1 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BruesselIa/SchutzUndAusschliesslich.lean` (`theorem art24_1_uabs2_eigentuemer_vs_landlord_divergenz`)
- **Externe Belege:** Englische Fassung der VO (EU) Nr. 1215/2012 Art. 24(1) subpara. 2 (CELLAR `02012R1215-20150226` EN: „provided that the tenant is a natural person and the landlord and the tenant are domiciled in the same Member State“).
- **Sachverhalt & Auslösefall (AK-3):** Für kurzfristige Ferienmietverträge bis sechs aufeinander folgende Monate verlangt die deutsche Fassung des Art. 24 Nr. 1 UAbs. 2 als Bedingung für den konkurrierenden Wohnsitzgerichtsstand des Beklagten, dass „der Eigentümer sowie der Mieter oder Pächter ihren Wohnsitz in demselben Mitgliedstaat haben“. Demgegenüber stellt die englische Fassung auf Vermieter und Mieter ab (`the landlord and the tenant are domiciled in the same Member State`). Vermietet etwa ein in Deutschland wohnender Untervermieter oder gewerblicher Ferienhausverwalter eine spanische Ferienwohnung (deren Grundstückseigentümer in Spanien wohnt) für maximal sechs Monate an einen in Deutschland wohnenden Feriengast, greift der konkurrierende Wohnsitzgerichtsstand unter `.vermieterUntervermieter_en`, entfällt jedoch unter `.wortlautEigentuemer` zugunsten der ausschließlichen Belegenheitszuständigkeit in Spanien (`art24_1_uabs2_eigentuemer_vs_landlord_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine echte Abweichung zwischen der deutschen und der englischen Amtssprachfassung (`S`). Die Wirkung ist `W2`: Wegen der historischen Kontinuität des EuGVÜ (Art. 16 Nr. 1 Buchst. b a.F.) und des Schutzzwecks für Vertragspartner mit gemeinsamem Heimatwohnsitz besteht ein Auslegungsrisiko bei Untermiet- und Verwalterkonstellationen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei divergierenden Sprachfassungen ist die Bestimmung nach einheitlicher EuGH-Rechtsprechung anhand der allgemeinen Systematik und des Zwecks der Regelung (Vermeidung eines fremden Belegenheitsprozesses bei identischem Wohnsitzstaat der Vertragsparteien) auszulegen — bei ausschließlichen Zuständigkeiten des Art. 24 gilt aber zugleich der Grundsatz enger Auslegung von Ausnahmen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt `LesartVermieterArt24` (`.wortlautEigentuemer` vs. `.vermieterUntervermieter_en`) explizit ab (`art24_1_uabs2_eigentuemer_vs_landlord_divergenz`) und prüft zudem beidseitig genau sechs Monate (`MietdauerArt24`: `⟨6, 0⟩` vs. `⟨6, 1⟩`).

---

<a id="eu-bef-017"></a>
### EU-BEF-017 — Offene Anerkennungsfolge bei Verletzung der Belehrungspflicht des Art. 26 Abs. 2 zulasten schwächerer Parteien (Art. 45 Abs. 1 Buchst. e Ziff. i)

- **Rechtsakt / CELEX:** Brüssel-Ia-VO (`02012R1215-20150226`)
- **Normstelle:** Art. 26 Abs. 2 i.V.m. Art. 45 Abs. 1 Buchst. e Ziff. i und Abs. 3
- **Fassung / Stand:** Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BruesselIa/RechtshaengigkeitUndAnerkennung.lean` (`theorem art26_2_art45_1_e_belehrungsverstoss_divergenz`, `theorem art36_und_art45_anerkennung_und_versagungsgruende`), `EuLawLean/BruesselIa/SchutzUndAusschliesslich.lean` (`theorem art26_2_ohne_belehrung_nie_zustaendig`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 26 Abs. 2 stellt das Gericht bei rügeloser Einlassung einer geschützten Partei (Versicherungsnehmer, Versicherter, Begünstigter, Geschädigter, Verbraucher oder Arbeitnehmer), „bevor es sich nach Absatz 1 für zuständig erklärt, sicher, dass der Beklagte über sein Recht, die Unzuständigkeit des Gerichts geltend zu machen, und über die Folgen der Einlassung oder Nichteinlassung auf das Verfahren belehrt wird.“ Unterbleibt diese Belehrung, darf sich das Erstgericht nicht für zuständig erklären (`art26_2_ohne_belehrung_nie_zustaendig`). Systematisch steht Art. 26 jedoch in Kapitel II Abschnitt 7, während Art. 45 Abs. 1 Buchst. e Ziff. i i.V.m. Abs. 3 die Anerkennungskontrolle wörtlich nur für „Kapitel II Abschnitte 3, 4 oder 5“ anordnet (`art26_2_art45_1_e_belehrungsverstoss_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine planoffene Verweisungs- und Sanktionsspannung (`U`) zwischen Schutzbelehrung (Art. 26 Abs. 2) und dem Katalog des Art. 45 Abs. 1 Buchst. e Ziff. i. Die Wirkung ist `W2`: Im Schrifttum ist umstritten, ob ein Verstoß gegen Art. 26 Abs. 2 im Zweitstaat zur Versagung nach Art. 45 Abs. 1 Buchst. e Ziff. i führt (weil die Zuständigkeit der Abschnitte 3–5 unberührt bleibt und nicht wirksam überwunden wurde) oder ob Abschnitt 7 nach dem Wortlaut von Art. 45 Abs. 3 Satz 1 ausgeschlossen bleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Im Erstverfahren schützt Art. 26 Abs. 2 bereits unmittelbar zwingend durch die Amtsprüfungspflicht des Gerichts; lediglich für den Kontrollumfang im Vollstreckungs-/Anerkennungsstaat fehlt eine ausdrückliche Einbeziehung von Art. 26 Abs. 2 in Art. 45 Abs. 1 Buchst. e Ziff. i.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Erst- und Anerkennungsverfahren sind in zwei getrennten Modulen sauber auseinandergehalten: `zustaendigkeitDurchEinlassungArt26` verneint ohne Belehrung stets `.nein` (`art26_2_ohne_belehrung_nie_zustaendig`), während `anerkennungErteiltArt36Und45` beide Lesarten (`LesartBelehrungsverstossArt45` ohne Default) explizit vergleicht (`art26_2_art45_1_e_belehrungsverstoss_divergenz`).

---

<a id="eu-bef-018"></a>
### EU-BEF-018 — Keine Versagung der Urteilsanerkennung bei Verstoß gegen Gerichtsstandsvereinbarungen (Art. 25) oder die Anti-Torpedo-Priorität (Art. 31 Abs. 2–3)

- **Rechtsakt / CELEX:** Brüssel-Ia-VO (`02012R1215-20150226`, `32012R1215`)
- **Normstelle:** Art. 45 Abs. 1 Buchst. e und Abs. 3 i.V.m. Art. 25 Abs. 1, Art. 31 Abs. 2–3
- **Fassung / Stand:** Konsolidierte Fassung 26. 2. 2015 (`02012R1215-20150226`) & Erstfassung (`32012R1215` für ErwG 22), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BruesselIa/RechtshaengigkeitUndAnerkennung.lean` (`theorem art45_3_verstoss_gegen_art25_oder_art31_nie_versagungsgrund`, `theorem art31_2_asymmetrie_keine_wechselseitige_aussetzung`, `theorem art29_31_nie_wechselseitige_aussetzung`)
- **Externe Belege:** EuGH, Urteil vom 28. 3. 2000, *Krombach*, Rs. C-7/98, ECLI:EU:C:2000:164 (eng begrenzter *ordre public* nach Art. 45 Abs. 1 Buchst. a bei Verbot der Zuständigkeitsnachprüfung); EuGH, Urteil vom 15. 11. 2012, *Gothaer Allgemeine Versicherung* u. a., Rs. C-456/11, ECLI:EU:C:2012:719 (Bindung an Gerichtsstandsentscheidungen im Urteilsstaat).
- **Sachverhalt & Auslösefall (AK-3):** Setzt sich ein nicht vereinbartes Erstgericht entgegen Art. 25 Abs. 1 und der Anti-Torpedo-Vorrangregel des Art. 31 Abs. 2–3 (ohne Aussetzung zugunsten des vereinbarten Gerichts) über eine wirksame ausschließliche Gerichtsstandsvereinbarung hinweg und erlässt ein Sachurteil, scheitert die Versagung der Anerkennung im Zielstaat vollständig: Art. 45 Abs. 1 Buchst. e eröffnet die Zuständigkeitskontrolle nur „mit Kapitel II Abschnitte 3, 4 oder 5“ bzw. Abschnitt 6 (Art. 24), während Art. 45 Abs. 3 ausdrücklich anordnet: „Die Zuständigkeit des Ursprungsgerichts darf, unbeschadet des Absatzes 1 Buchstabe e, nicht nachgeprüft werden. Die Vorschriften über die Zuständigkeit gehören nicht zur öffentlichen Ordnung (ordre public) im Sinne des Absatzes 1 Buchstabe a.“ (`art45_3_verstoss_gegen_art25_oder_art31_nie_versagungsgrund`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein bewusster Verzicht auf eine Anerkennungskontrolle jenseits der Schutz- und ausschließlichen Zuständigkeiten (`L`), obwohl Art. 31 Abs. 2–3 im Erststadium gerade missbräuchliche Torpedoklagen abwehren soll. Die Wirkung ist `W2`: Es handelt sich um einen gesetzessystematisch angelegten Vertrauensgrundsatz; erwirkt das vereinbarte Gericht seinerseits rechtzeitig eine Entscheidung, greift im Zielstaat jedoch der Unvereinbarkeitsgrund des Art. 45 Abs. 1 Buchst. c bzw. d.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Systementscheidung des Verordnungsgebers (Art. 45 Abs. 3 Satz 2 und EuGH *Krombach*, Rs. C-7/98); Korrektiv im Erstverfahren ist ausschließlich Art. 31 Abs. 2–3 i.V.m. ErwG 22 (`art31_2_asymmetrie_keine_wechselseitige_aussetzung`, `art29_31_nie_wechselseitige_aussetzung`) sowie bei kollidierenden Sachurteilen die Versagung nach Art. 45 Abs. 1 Buchst. c/d.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet einerseits die asymmetrische Aussetzungspflicht nach Art. 31 Abs. 2–3 im Erkenntnisverfahren und andererseits das strikte Zuständigkeitsprüfungsverbot bei Art. 25/31 im Anerkennungsstadium nach Art. 45 Abs. 3 scharf getrennt ab.

---

<a id="eu-bef-019"></a>
### EU-BEF-019 — 250-km-Wegstreckenschwelle kappt Kapitel IV, Art. 10 Abs. 5 und PRM-Hilfe nach Art. 12–14

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 2 Abs. 1–2 i.V.m. Art. 10 Abs. 5, Art. 12–14 und Kap. IV (Art. 19–23)
- **Fassung / Stand:** ABl. L 55 vom 28. 2. 2011 (`32011R0181`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem schutzumfang_grenzen`, `theorem grundregeln_und_unfallgrenzen`, `theorem art19_wahlrecht_und_50prozent_grenzen`, `theorem prm_voranmeldung_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Bei einer planmäßigen Linienwegstrecke von `249 km` statt `250 km` entfallen nach Art. 2 Abs. 1–2 schlagartig sämtliche Annullierungs-, Überbuchungs- und Verspätungsrechte des Kapitels IV (Art. 19–23), die schriftliche Begründungspflicht binnen fünf Arbeitstagen bei PRM-Beförderungsverweigerung nach Art. 10 Abs. 5 sowie die PRM-Hilfeleistungspflichten an benannten Busbahnhöfen und an Bord nach Art. 12–14. Bereits ein Kilometer Unterschied in der planmäßigen Gesamtwegstrecke der Linie entscheidet über diesen Schutzumfang.
- **Wirkung & Begründung (AK-2):** Ursache ist ein harter Schwellensprung (`G`). Die Wirkung ist `W2`, weil es sich um eine bewusste gesetzgeberische Anwendungsbereichs- und Schwellenentscheidung zur Abgrenzung von Fern- und Regionalverkehr handelt, die nicht einseitig durch bloße Formalgestaltung innerhalb einer ≥ 250-km-Linie ausgehebelt werden kann.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Schwellenentscheidung des Unionsgesetzgebers in Art. 2 Abs. 1–2. Unterhalb von 250 km bleiben die in Art. 2 Abs. 2 ausdrücklich aufgezählten Kernrechte anwendbar: Art. 4 Abs. 2, Art. 9, Art. 10 Abs. 1, Art. 16 Abs. 1 Buchst. b und **Art. 16 Abs. 2**, Art. 17 Abs. 1–2 sowie Art. 24–28. Die befristeten nationalen Befreiungsmöglichkeiten nach Art. 2 Abs. 4–5 sind zeitlich ausgelaufen; die 250-km-Schwelle selbst gilt unbefristet.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Sprung zwischen `249 km` und `250 km` sowie die genaue Zuordnung von Art. 10 Abs. 5, Art. 12–14 und Kapitel IV sind unmittelbar in Art. 2 Abs. 1–2 kodifiziert und im Lean-Modell exakt an dieser Kante bewiesen.

---

<a id="eu-bef-020"></a>
### EU-BEF-020 — Offene Rechtslage bei Überbuchung ab Bushaltestelle (Art. 19 Abs. 1 vs. Abs. 4)

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 19 Abs. 1 und Abs. 4
- **Fassung / Stand:** ABl. L 55 vom 28. 2. 2011 (`32011R0181`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem art19_wahlrecht_und_50prozent_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 19 Abs. 1 gewährt das Wahlrecht zwischen Weiterreise und Fahrpreiserstattung, wenn die Abfahrt „von einem Busbahnhof annulliert wird oder sich um mehr als 120 Minuten verzögert, oder im Fall einer Überbuchung“. Art. 19 Abs. 4 regelt dagegen ausdrücklich Abfahrten „von einer Bushaltestelle“ nur für Annullierung und Abfahrtsverzögerung über 120 Minuten und erwähnt Überbuchung nicht. Da die Alternative „oder im Fall einer Überbuchung“ in Abs. 1 syntaktisch nicht zwingend auf Busbahnhöfe beschränkt ist, bleibt bei Überbuchung an einer regulären Bushaltestelle (Linienverkehr ≥ 250 km) auslegungsbedürftig, ob Abs. 1 unmittelbar greift oder eine Lücke besteht.
- **Wirkung & Begründung (AK-2):** Ursache ist eine syntaktische Auslegungsmehrdeutigkeit im Normtext (`U`). Die Wirkung ist `W2`, weil das Ergebnis von der systematisch-teleologischen Auslegung des Art. 19 Abs. 1 abhängt und ein Überbuchungsschutz ab Bushaltestelle im Text nicht ausgeschlossen, aber auch nicht eindeutig klargestellt ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unklare Redaktion zwischen Abs. 1 und Abs. 4 (planwidrige Unschärfe im Normtext, mangels EuGH-Klärung auslegungsbedürftig). Der Verbraucherschutzzweck der Verordnung und die eigenständige Satzstellung der Überbuchungsalternative in Abs. 1 sprechen für eine Erfassung auch an Bushaltestellen; der enge Wortlaut von Abs. 4 lässt jedoch Streit zu.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell schließt Überbuchung an einer Bushaltestelle ausdrücklich nicht aus, sondern liefert in `wahlrechtArt19` (und unter der Verweisungslesart von Art. 19 Abs. 2) ehrlich `.offen`.

---

<a id="eu-bef-021"></a>
### EU-BEF-021 — Bushaltestellen-Ausschluss bei Betreuung (Art. 21) und offene Reichweite der 50-%-Sanktion (Art. 19 Abs. 2)

- **Rechtsakt / CELEX:** Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 (`32011R0181`)
- **Normstelle:** Art. 19 Abs. 2, 4, Art. 21 und Art. 23 Abs. 1–2
- **Fassung / Stand:** ABl. L 55 vom 28. 2. 2011 (`32011R0181`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/BusFahrgastrechte.lean` (`theorem art19_wahlrecht_und_50prozent_grenzen`, `theorem art20_21_23_hilfeleistung_grenzen`, `theorem kein_50prozent_anspruch_bei_angebot_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 21 gewährt kostenlose Verpflegung (Buchst. a) und Unterbringung bis 80 EUR/Nacht für höchstens zwei Nächte (Buchst. b) bei Fahrten über 3 Stunden (`> 180` Min.) und Annullierung oder Abfahrtsverzögerung von mehr als `90 Minuten` ausschließlich bei Abfahrt „von einem Busbahnhof“ (Art. 3 Buchst. m), nicht von einer regulären Bushaltestelle (Art. 3 Buchst. n). Zudem ist die 50-%-Entschädigung des Art. 19 Abs. 2 keine allgemeine Verspätungsentschädigung, sondern eine Sanktion allein für das Nichtanbieten des Wahlrechts nach Art. 19 Abs. 1 (`kein_50prozent_anspruch_bei_angebot_definition`); ob sie über die Verweisung „nach Absatz 1“ in Art. 19 Abs. 4 auch bei Abfahrten von Bushaltestellen greift, ist im Wortlaut strittig (`LesartArt19Abs2`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Infrastruktur-Differenzierung (`L`) kombiniert mit einer Verweisungsunschärfe in Art. 19 Abs. 2/4. Die Wirkung ist `W2`, weil die Unterscheidung zwischen mit Personal besetzten Busbahnhöfen und sonstigen Bushaltestellen eine bewusste gesetzgeberische Entscheidung ist und die Reichweite von Art. 19 Abs. 2 an Bushaltestellen von der Auslegung abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Differenzierung nach Infrastruktur (Art. 3 Buchst. m vs. n). Gegenregeln: Bei Abfahrten von Bushaltestellen bestehen nach Art. 19 Abs. 4 das Wahlrecht (Weiterreise/Erstattung) bei Annullierung oder Verspätung > 120 Min. sowie nach Art. 20 Abs. 4 auf Verlangen mit Kontaktangaben die elektronische Information („sofern machbar“). Für Art. 21 (Betreuung/Hotel) gibt es an Bushaltestellen hingegen keine Auffangnorm; bei Art. 21 Buchst. b greift überdies die Wetter-/Naturkatastrophen-Ausnahme nach Art. 23 Abs. 2 (nicht jedoch für Buchst. a).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt die 90-Minuten-/3-Stunden-Schwelle des Art. 21 sauber von der 120-Minuten-Schwelle des Art. 19, bildet den Sanktionscharakter von Art. 19 Abs. 2 ab und führt beide Auslegungslesarten (`LesartArt19Abs2`) explizit nebeneinander.

---

<a id="eu-bef-022"></a>
### EU-BEF-022 — Keine unionsrechtliche Verjährungsfrist für CPC-Durchsetzungsmaßnahmen — Art. 4 begründet nur eine Mitteilungspflicht

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`)
- **Normstelle:** Art. 4 i.V.m. Art. 2 Abs. 1, Art. 9 Abs. 4 und Art. 21 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 12. 9. 2026 (`02017R2394-20260912`), Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02017R2394-20260912.txt` (Art. 2 Abs. 1, Art. 4, Art. 9 Abs. 4 Buchst. h, Art. 21 Abs. 1 und 2)
- **Externe Belege:** Kommissionsvorschlag COM(2016) 283 final vom 25. 5. 2016 (`52016PC0283`), Art. 4 Abs. 1 Satz 2: „Die zuständigen Behörden dürfen Sanktionen für diese Verstöße bis fünf Jahre nach der Einstellung des Verstoßes verhängen.“; Abs. 2–3 regelten Fristbeginn und Unterbrechung.
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 bestimmt lediglich: „Jede zentrale Verbindungsstelle benachrichtigt die Kommission über die in ihrem eigenen Mitgliedstaat geltenden Verjährungsfristen für die Ergreifung von Durchsetzungsmaßnahmen nach Artikel 9 Absatz 4.“ Zugleich erfasst die Verordnung Verstöße, „selbst wenn diese Verstöße vor Beginn oder Abschluss der Durchsetzung eingestellt wurden“ (Art. 2 Abs. 1), und sieht für koordinierte Aktionen vor: „Gegebenenfalls verhängen sie Sanktionen, wie beispielsweise Geldbußen oder Zwangsgelder“ (Art. 21 Abs. 1 UAbs. 2). Auslösefall: Eine koordinierte Aktion betrifft einen 2022 eingestellten weitverbreiteten Verstoß. Im Mitgliedstaat X ist die Sanktionsverhängung nach nationalem Recht verjährt, im Mitgliedstaat Y nicht; gegen denselben Unternehmer und wegen desselben Verstoßes ist die Geldbuße in Y möglich und in X ausgeschlossen.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Umsetzungsgefälle durch fehlende Harmonisierung der Verjährung (`U`). Die Wirkung ist `W2`: Der Gesetzgeber hat die Frage bewusst dem nationalen Recht überlassen; Folge ist eine nach Mitgliedstaaten gespaltene Sanktionsfähigkeit innerhalb derselben koordinierten Aktion.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Entscheidung: Der Kommissionsvorschlag COM(2016) 283 sah in Art. 4 eine einheitliche fünfjährige Verjährung für Sanktionen vor; der verabschiedete Art. 4 ersetzt sie durch die Mitteilungspflicht und eine Übersicht („Die Kommission erstellt eine Übersicht der übermittelten Verjährungsfristen und stellt sie den zuständigen Behörden zur Verfügung.“). Art. 21 Abs. 2 verpflichtet die Behörden nur, sich um gleichzeitige Durchsetzung zu bemühen. Rechtsprechung des EuGH zu Art. 4 ist nicht ersichtlich. Die harte Fünfjahresfrist des Art. 35 Abs. 3 UAbs. 2 betrifft allein die Speicherdauer in der Datenbank.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Fehlen einer unionsrechtlichen Frist ist im Normtext angelegt. `art4_verjaehrung_fragmentierung_und_offen` in `GeltungUndBefugnisse.lean` ist ein Definitionssatz mit frei gewählter Verjährungsfunktion je Mitgliedstaat und trägt deshalb keinen `B1`-Nachweis; konkrete nationale Fristen sind nicht modelliert.

---

<a id="eu-bef-023"></a>
### EU-BEF-023 — CPC-Anhang Nr. 6 erfasst nur Art. 13 ePrivacy-RL — Endgerätezugriff (Art. 5 Abs. 3) ohne CPC-Behördenkooperation, aber verbandsklagefähig

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`), ePrivacy-RL (`02002L0058-20091219`) & Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Anhang Nr. 6 i.V.m. Art. 3 Nr. 1; RL 2002/58/EG Art. 5 Abs. 3 und Art. 15a Abs. 4; RL (EU) 2020/1828 Anhang I Nr. (10)
- **Fassung / Stand:** CPC-VO konsolidiert 12. 9. 2026 (`02017R2394-20260912`), ePrivacy-RL konsolidiert 19. 12. 2009 (`02002L0058-20091219`) & Verbandsklagen-RL konsolidiert 2. 8. 2026 (`02020L1828-20260802`), Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CPC/AnhangUndDurchsetzungsbruecken.lean` (`theorem bruecke_eprivacy_cookies_und_art2_abs10`), `EuLawLean/ePrivacy/DirektwerbungUndDurchsetzung.lean` (`theorem verbandsklagen_anhangI_nr10_eprivacy_asymmetrie`)
- **Externe Belege:** EDSA, Stellungnahme 5/2019 zum Zusammenspiel zwischen der ePrivacy-Richtlinie und der DSGVO vom 12. 3. 2019 (kein One-Stop-Shop nach Art. 56 und 60 DSGVO für Verarbeitungen, die unter die ePrivacy-RL fallen); EuGH, Urteil vom 1. 10. 2019, Rs. C-673/17 (*Planet49*), ECLI:EU:C:2019:801.
- **Sachverhalt & Auslösefall (AK-3):** Der CPC-Anhang führt die ePrivacy-RL nur mit „(Datenschutzrichtlinie für elektronische Kommunikation) (ABl. L 201 vom 31.7.2002, S. 37): Artikel 13.“, Anhang I Nr. (10) der Verbandsklagen-RL dagegen mit „(Datenschutzrichtlinie für elektronische Kommunikation) (ABl. L 201 vom 31.7.2002, S. 37): Artikel 4 bis 8 und Artikel 13.“ Art. 5 Abs. 3 ePrivacy-RL verlangt, dass „die Speicherung von Informationen oder der Zugriff auf Informationen, die bereits im Endgerät eines Teilnehmers oder Nutzers gespeichert sind, nur gestattet ist, wenn“ der Nutzer eingewilligt hat. Auslösefall: Ein Online-Händler setzt in allen 27 Mitgliedstaaten ohne Einwilligung Tracking-Cookies. Eine CPC-Amtshilfe oder koordinierte Aktion ist für Art. 5 Abs. 3 nicht eröffnet (`ePrivacyVonCpcAnhangNr6Erfasst .art5VertraulichkeitUndCookies = false`), eine Verbandsklage nach Anhang I Nr. (10) dagegen schon (`true`). Ein grenzüberschreitender Direktwerbungsverstoß desselben Händlers nach Art. 13 fällt unter beide Instrumente.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Durchsetzungslücke durch artikelgenaue Anhangsaufnahme (`L`): Für den praktisch wichtigsten grenzüberschreitenden ePrivacy-Tatbestand fehlen Amtshilfe und Koordinierung nach der CPC-VO. Die Wirkung ist `W2`, weil die Auswahl auf einer bewussten Entscheidung des Gesetzgebers beruht und nationale Aufsichtsbehörden sowie Verbandsklagen den Verstoß weiterhin erfassen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 15a Abs. 4 ePrivacy-RL eröffnet nur fakultative Koordinierung: „Zur Gewährleistung einer wirksamen grenzübergreifenden Koordinierung der Durchsetzung der gemäß dieser Richtlinie erlassenen innerstaatlichen Rechtsvorschriften“ … „können die zuständigen nationalen Regulierungsbehörden Maßnahmen erlassen“. Der One-Stop-Shop der DSGVO greift nach Auffassung des EDSA für ePrivacy-Verarbeitungen nicht. Irreführend gestaltete Einwilligungsabfragen kann die CPC-VO teilweise über die UGP-RL (Anhang Nr. 9) erfassen; die Einwilligungsanforderung selbst (*Planet49*) bleibt außerhalb der CPC-Kooperation. Die Verbandsklageseite der ePrivacy-RL ist in [EU-BEF-081](#eu-bef-081) erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Teilabdeckung ist im Wortlaut beider Anhänge angelegt. Das Modell definiert `ePrivacyVonCpcAnhangNr6Erfasst` unmittelbar über die artikelgenaue Aufzählung `EPrivacyArtikelFuerRAD` des ePrivacy-Pakets und prüft sie gegen `inVerbandsklagenAnhangINr10`; Art. 15a Abs. 4, Art. 56 und 60 DSGVO sowie nationale Durchsetzungsbefugnisse sind nicht modelliert.

---

<a id="eu-bef-024"></a>
### EU-BEF-024 — Ablehnungsgrund des Art. 18 Abs. 1 Buchst. b knüpft nur an die Warnmeldung nach Art. 17 Abs. 3 an — Lesartendivergenz bei gewöhnlichen weitverbreiteten Verstößen

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`, `32017R2394`)
- **Normstelle:** Art. 18 Abs. 1 Buchst. b i.V.m. Art. 16 Abs. 1, Art. 17 Abs. 1 und 3 sowie ErwG 27
- **Fassung / Stand:** Konsolidierte Fassung vom 12. 9. 2026 (`02017R2394-20260912`) und Erstfassung ABl. L 345 vom 27. 12. 2017 (`32017R2394`, ErwG 27), Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CPC/KoordinationUndAlarme.lean` (`theorem art18_lesartendivergenz_und_ressourcenmangel`)
- **Externe Belege:** Englische und französische konsolidierte Fassung der VO (EU) 2017/2394 (Stand 12. 9. 2026): Art. 18 Abs. 1 Buchst. b verweist gleichlautend auf *an alert referred to in Article 17(3)* bzw. *une alerte visée à l’article 17, paragraphe 3*.
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 18 Abs. 1 Buchst. b kann eine Behörde die Teilnahme an einer koordinierten Aktion aus folgendem Grund ablehnen: „die Ausübung der erforderlichen Durchsetzungsbefugnisse wurde bereits vor der Abgabe einer Warnmeldung gemäß Artikel 17 Absatz 3 eingeleitet“. Art. 17 Abs. 3 betrifft nur die Kommissionsunterrichtung bei Unions-Dimension („Hat die Kommission den begründeten Verdacht auf einen weitverbreiteten Verstoß mit Unions-Dimension, so unterrichtet sie unverzüglich gemäß Artikel 26“); gewöhnliche weitverbreitete Verstöße lösen Warnmeldungen nach Art. 16 Abs. 1 aus („unverzüglich durch die Abgabe von Warnmeldungen gemäß Artikel 26“). Auslösefall: Weitverbreiteter Verstoß in vier Mitgliedstaaten ohne Unions-Dimension; die Behörde in DE hat ihr Verfahren vor der Warnmeldung nach Art. 16 Abs. 1 eingeleitet, eine Verwaltungsentscheidung (Buchst. b Alt. 2) liegt noch nicht vor. Nach der Wortlautlesart besteht kein Ablehnungsrecht (`.nein`), nach der systematischen Lesart besteht es (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein mehrdeutiger Binnenverweis (`U`), kein Verweis auf aufgehobenes Recht. Die Wirkung ist `W2`, weil die Teilnahmepflicht nach Art. 17 Abs. 1 bei gewöhnlichen weitverbreiteten Verstößen von der Auslegung des Art. 18 Abs. 1 Buchst. b abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 27 stützt die systematische Lesart: Die Behörde bleibt zur Koordinierung verpflichtet, „es sei denn, dass auf nationaler Ebene außerhalb des Rahmens der koordinierten Aktion erlassene Durchsetzungsmaßnahmen und Verwaltungsentscheidungen voraussichtlich für die rasche und wirksame Einstellung oder Untersagung“ des weitverbreiteten Verstoßes oder des Verstoßes mit Unions-Dimension sorgen; „In diesen Ausnahmefällen sollten die zuständigen Behörden berechtigt sein, die Teilnahme an der koordinierten Aktion abzulehnen.“ Für die Wortlautlesart spricht, dass Buchst. b ausdrücklich nur Art. 17 Abs. 3 nennt und Alt. 2 (ergangene Verwaltungsentscheidung) für alle Aktionen offensteht. Rechtsprechung des EuGH zu Art. 18 ist nicht ersichtlich; die englische und die französische Fassung lauten gleich, eine Sprachfassungsabweichung (`S`) scheidet aus.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Beide Lesarten sind als `LesartArt18Abs1BuchstB` nebeneinander modelliert; der Satz zeigt ihre Divergenz am selben Sachverhalt. Die Erheblichkeit der Auswirkungen nach Buchst. c bleibt ein Parameter (`Option Bool`); die Unbeachtlichkeit fehlender Ressourcen nach ErwG 26 ist ein Definitionssatz (`art18_ressourcenmangel_invarianz`) und nicht Teil des Befunds.

---

<a id="eu-bef-025"></a>
### EU-BEF-025 — Streichung der ODR-VO (Art. 14) aus dem CPC-Anhang ab 19. 1. 2025 — sechs Monate vor ihrer Aufhebung am 20. 7. 2025 und ohne Übergangsregel

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`, `32017R2394`) & ODR-Aufhebungs-VO (`32024R3228`)
- **Normstelle:** Anhang Nr. 22 (gestrichen) i.V.m. VO (EU) 2024/3228 Art. 1, Art. 3 und Art. 5
- **Fassung / Stand:** CPC-VO konsolidiert 12. 9. 2026 (`02017R2394-20260912`), Erstfassung ABl. L 345 vom 27. 12. 2017 (`32017R2394`, Anhang Nr. 22) und VO (EU) 2024/3228, ABl. L, 2024/3228 vom 30. 12. 2024 (`32024R3228`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CPC/AnhangUndDurchsetzungsbruecken.lean` (`theorem bruecke_odr_zeitbruch_cpc_vs_verbandsklagen`)
- **Externe Belege:** Verbandsklagen-RL (EU) 2020/1828, Anhang I Nr. (44): ODR-VO bis 19. 9. 2028 gelistet, Streichung durch Art. 4 RL (EU) 2025/2647 (siehe [EU-BEF-286](#eu-bef-286)).
- **Sachverhalt & Auslösefall (AK-3):** Die Erstfassung erfasste die ODR-VO nur mit „(Verordnung über Online-Streitbeilegung in Verbraucherangelegenheiten) (ABl. L 165 vom 18.6.2013, S. 1): Artikel 14.“, also die Informationspflichten der Online-Unternehmer („Gemäß der Verordnung (EU) Nr. 524/2013 müssen Online-Unternehmer und Online-Marktplätze auf ihrer Website einen leicht zugänglichen Link zur OS-Plattform bereitstellen.“, ErwG 3 VO (EU) 2024/3228). Art. 3 VO (EU) 2024/3228 ordnet an: „Im Anhang der Verordnung (EU) 2017/2394 wird Nummer 22 gestrichen.“ Die Streichung wirkt ab Inkrafttreten nach Art. 5 („Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der Europäischen Union in Kraft.“), bei Veröffentlichung am 30. 12. 2024 also ab dem 19. 1. 2025. Die ODR-VO selbst galt fort: „Die Verordnung (EU) Nr. 524/2013 wird mit Wirkung vom 20. Juli 2025 aufgehoben.“ (Art. 1). Auslösefall: Ein Online-Händler verletzt zwischen dem 19. 1. und dem 19. 7. 2025 in mehreren Mitgliedstaaten die noch geltende Linkpflicht des Art. 14 ODR-VO. CPC-Amtshilfe und koordinierte Aktion sind nicht mehr eröffnet (`vonCpcAnhangErfasst 20250119 .odrVO_524_2013 = false`), obwohl die Pflicht materiell besteht und Verbandsklagen nach Anhang I Nr. (44) der Verbandsklagen-RL weiter möglich sind.
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Bruch zwischen Anhangstreichung und materieller Aufhebung (`K`). Die Wirkung ist `W2`: Sechs Monate lang bestand eine Unionspflicht ohne CPC-Behördenkooperation, und mangels Übergangsregel ist offen, ob laufende CPC-Verfahren wegen früherer Verstöße gegen Art. 14 nach dem 19. 1. 2025 fortgeführt werden können. Nationale Durchsetzung und Verbandsklage blieben möglich.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eine Übergangszeit hat der Gesetzgeber nur für die Plattform vorgesehen: „Dabei sollte ein ausreichender Zeitraum für die angemessene Beendigung laufender Fälle vorgesehen werden.“ (ErwG 6) und „Die Einreichung von Beschwerden auf der OS-Plattform wird am 20. März 2025 eingestellt.“ (Art. 2 Abs. 2). Für den CPC-Anhang fehlt eine entsprechende Staffelung; die Anpassung der Verbandsklagen-RL hat der Gesetzgeber bewusst einem eigenen Rechtsakt überlassen („Es ist beabsichtigt, dass die genannten Richtlinien durch einen getrennten Rechtsakt geändert werden“, ErwG 8). Ob die vorzeitige Streichung planwidrig ist, lässt sich den Erwägungsgründen nicht entnehmen; der Befund bleibt daher bei `W2`. Rechtsprechung des EuGH ist nicht ersichtlich. Für Verstöße nach dem 20. 7. 2025 ist die Lücke gegenstandslos.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Stichtage und Anhangstatus sind quellengebunden (`stichtagOdrStreichungCpc = 20250119`, `stichtagOdrMaterielleAufhebung = 20250720`, Zitate zu Art. 1, Art. 2 Abs. 2, Art. 3 und Art. 5 VO (EU) 2024/3228); den Anhang-I-Status der Verbandsklagen-RL übernimmt das Modell aus dem Verbandsklagen-Paket. Die Fortführung laufender Verfahren und nationale Sanktionen nach der ODR-VO sind nicht modelliert.

---

<a id="eu-bef-026"></a>
### EU-BEF-026 — Keine unionsrechtliche CPC-Sanktionsbefugnis bei Verstößen gegen DIRL und WKRL (Anhang-Akte ohne Sanktionsnorm)

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`, `32017R2394`), Digitale-Inhalte-RL (`02019L0770-20190522`) & Warenkauf-RL (`02019L0771-20260731`)
- **Normstelle:** Art. 9 Abs. 4 Buchst. h und Abs. 5 i.V.m. Anhang Nr. 3 und 28 sowie ErwG 16; DIRL Art. 21 Abs. 1; WKRL Art. 19 Abs. 1
- **Fassung / Stand:** CPC-VO konsolidiert 12. 9. 2026 (`02017R2394-20260912`, ErwG 16 aus `32017R2394`), DIRL konsolidiert 22. 5. 2019 (`02019L0770-20190522`) & WKRL konsolidiert ab 31. 7. 2026 (`02019L0771-20260731`), Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CPC/AnhangUndDurchsetzungsbruecken.lean` (`theorem bruecke_sanktionsbefugnis_dirl_wkrl`), `EuLawLean/CPC/GeltungUndBefugnisse.lean` (`theorem art9_abs5_sanktionsbindung_an_anhang`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 9 Abs. 5 beschränkt die unionsrechtliche Sanktionsbefugnis auf Anhang-Akte, „sofern in dem einschlägigen im Anhang genannten Unionsrechtsakt Sanktionen vorgesehen sind“. DIRL und WKRL stehen vollständig im Anhang (Nr. 28 und Nr. 3), enthalten aber nur die allgemeine Durchsetzungsklausel „Die Mitgliedstaaten sorgen dafür, dass angemessene und wirksame Mittel vorhanden sind, mit denen die Einhaltung dieser Richtlinie sichergestellt wird.“ (Art. 21 Abs. 1 DIRL, Art. 19 Abs. 1 WKRL). Auslösefall: Ein Verkäufer unterlässt in fünf Mitgliedstaaten die Vorabinformation nach Art. 13 Abs. 2a WKRL (vgl. [EU-BEF-211](#eu-bef-211)). Eine Einstellungsanordnung nach Art. 9 Abs. 4 Buchst. e ist unionsrechtlich gesichert, eine Geldbuße nach Art. 9 Abs. 4 Buchst. h nicht (`.nein`). Sie hängt nach Art. 9 Abs. 5 Satz 2 („Dies berührt nicht die Befugnis der nationalen Behörden, nach nationalem Recht Sanktionen“) allein vom nationalen Recht ab (`.ja`, `.nein` oder `.offen`), während derselbe Prüfrahmen bei UGP-RL und VRRL eine unionsrechtliche Sanktionsbefugnis ergibt (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein Umsetzungsgefälle (`U`): Ob Verstöße gegen DIRL und WKRL in einer koordinierten Aktion mit Geldbußen geahndet werden können, entscheidet das nationale Recht jedes betroffenen Mitgliedstaats. Die Wirkung ist `W2`, weil der Gesetzgeber kein neues Sanktionssystem verlangen wollte und die übrigen Mindestbefugnisse des Art. 9 Abs. 4 unberührt bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Entscheidung nach ErwG 16: „Die Mitgliedstaaten sollten nicht verpflichtet sein, ein neues Sanktionssystem für Verstöße nach dieser Verordnung vorzusehen.“ Die Omnibus-RL (EU) 2019/2161 hat Sanktionsnormen nur in Klausel-RL, Preisangaben-RL, UGP-RL und VRRL eingefügt (vgl. [EU-BEF-115](#eu-bef-115)), nicht in DIRL und WKRL; Art. 15 RL (EU) 2024/1799 erfasst nur deren Art. 4 bis 6. Gegenregel: Unterlassene oder falsche Angaben über Gewährleistungsrechte können zugleich unlautere Geschäftspraktiken sein (CPC-Anhang Nr. 9, etwa Art. 7 UGP-RL) und fallen dann unter deren Sanktionsrahmen. Rechtsprechung des EuGH zu Art. 9 Abs. 5 ist nicht ersichtlich.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Im Unionsrecht angelegt ist die Bindung an Sanktionsnormen des Anhang-Akts (Art. 9 Abs. 5 Satz 1). Die Einordnung von DIRL und WKRL als `.keineUnionsSanktionImAnhangAkt` ist eine Tabelle des Modells; sie ist gegen die Extrakte `02019L0770-20190522` und `02019L0771-20260731` belegt, die keine Sanktionsvorschrift und kein Vorkommen des Wortes Sanktion enthalten. Der Lean-Satz koppelt diese Einordnung mit dem Anhangstatus und Art. 9 Abs. 5 Satz 1 und zeigt den Kontrast zu UGP-RL und VRRL; nationale Sanktionsregime sind Parameter (`Option Bool`).

---

<a id="eu-bef-027"></a>
### EU-BEF-027 — Produktweite Herstellerhaftung von Einführern und Händlern bei wesentlicher Änderung (Art. 21) vs. Teilbeschränkung sonstiger Dritter (Art. 22 Abs. 2)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`)
- **Normstelle:** Art. 21 vs. Art. 22 Abs. 2 i.V.m. Art. 13 und Art. 14
- **Fassung / Stand:** Konsolidierte Fassung vom 20. 11. 2024 (`02024R2847-20241120`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/HerstellerUndMeldepflichten.lean` (`theorem art21_vs_art22_asymmetrie_teilbeschraenkung`)
- **Externe Belege:** Beschluss Nr. 768/2008/EG Anhang I Art. R6 (ABl. L 218/82 — klassisches NLF-Regelungsmodell für Einführer und Händler); Produkthaftungs-RL (EU) 2024/2853 (`02024L2853-20241118`) Art. 8 Abs. 2 (Haftung des Wesentlich-Ändernden als Hersteller) und Art. 11 Abs. 1 Buchst. g (Entlastung, sofern die Fehlerhaftigkeit auf einen nicht durch die Änderung betroffenen Teil oder das unveränderte Produkt zurückgeht).
- **Sachverhalt & Auslösefall (AK-3):** Nimmt eine natürliche oder juristische Person außerhalb von Hersteller, Einführer und Händler eine wesentliche Änderung an einem Produkt mit digitalen Elementen vor, begrenzt Art. 22 Abs. 2 ihre Herstellerpflichten (Art. 13 und 14) ausdrücklich „für den Teil des Produkts mit digitalen Elementen, der von der wesentlichen Änderung betroffen ist“, sofern sich die Änderung nicht auf das gesamte Produkt auswirkt. Nimmt dagegen ein Einführer oder Händler eine identische räumlich/funktional isolierte wesentliche Änderung vor, ordnet Art. 21 pauschal ohne entsprechende Teilbeschränkung an: „Ein Einführer oder Händler gilt für die Zwecke dieser Verordnung als Hersteller und unterliegt den in den Artikeln 13 und 14 genannten Pflichten“ (`art21_vs_art22_asymmetrie_teilbeschraenkung`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Systemasymmetrie (`K`) zwischen der pauschalen Übernahme von Art. R6 Beschluss 768/2008/EG (Art. 21) und der differenzierten Teilbeschränkungs-Neuregelung des Art. 22 Abs. 2. Die Wirkung ist `W2`: Einführer und Händler tragen bei bloßen Teilmodifikationen strengere Gesamtproduktpflichten (und Bußgeldrisiken nach Art. 64 Abs. 2) als jeder sonstige Dritte unter Art. 22 Abs. 2 — und strenger als das parallel in der Produkthaftungs-RL Art. 8 Abs. 2 / Art. 11 Abs. 1 Buchst. g niedergelegte Entlastungsprinzip.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Anlehnung des Art. 21 an die allgemeine Marktüberwachungs-Systematik des New Legislative Framework (Art. R6 Beschluss Nr. 768/2008/EG), während Art. 22 Abs. 2 gezielt sonstige Akteure (etwa Integratoren oder Betreiber im Sekundärmarkt) erfasst; in der Produkthaftung korrigiert Art. 11 Abs. 1 Buchst. g RL (EU) 2024/2853 das Ergebnis über eine Entlastung für unveränderte Produktteile.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt `art21_vs_art22_asymmetrie_teilbeschraenkung` exakt zwischen `.gesamtesProdukt` (Art. 21 bei wortlauttreuer Lesart) und `.nurGeaenderterTeil` (Art. 22 Abs. 2 bei isolierter Teiländerung).

---

<a id="eu-bef-028"></a>
### EU-BEF-028 — FOSS-Selbstbewertungsprivileg greift für wichtige Produkte (Anhang III Klassen I und II) samt Durchgriff auf Art. 12 Abs. 3 Hochrisiko-KI, nicht aber für kritische Produkte (Anhang IV)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`)
- **Normstelle:** Art. 32 Abs. 5 und Art. 12 Abs. 3 i.V.m. Anhang III und IV
- **Fassung / Stand:** Konsolidierte Fassung vom 20. 11. 2024 (`02024R2847-20241120`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/GeltungUndFOSS.lean` (`theorem art32_5_foss_privileg_nur_anhangIII_nicht_anhangIV`, `theorem art32_5_foss_privileg_und_art12_3_hochrisikoKI`)
- **Externe Belege:** KI-Verordnung / AI Act (`02024R1689-20260727`) Art. 43 (Konformitätsbewertung für Hochrisiko-KI-Systeme) und Art. 2 Abs. 12 (zur Open-Source-Spaltung im AI Act vgl. [EU-BEF-109](#eu-bef-109)).
- **Sachverhalt & Auslösefall (AK-3):** Art. 32 Abs. 5 gestattet Herstellern von Produkten mit digitalen Elementen, die „als freie und quelloffene Software gelten und in die in Anhang III aufgeführten Kategorien fallen“, bei öffentlicher technischer Dokumentation nach Art. 31 die interne Konformitätsbewertung nach Art. 32 Abs. 1 (einschließlich Modul A) — und zwar ausdrücklich sowohl für Klasse I als auch für **Klasse II** des Anhangs III, während kritische Produkte des **Anhangs IV** mangels Verweis auf Anhang III ausgeschlossen bleiben (`art32_5_foss_privileg_nur_anhangIII_nicht_anhangIV`). Diese Weichenstellung strahlt unmittelbar auf die Schnittstelle zur KI-Verordnung in Art. 12 Abs. 3 CRA aus: Fällt ein Hochrisiko-KI-Produkt in Anhang III Klasse II und erfüllt als FOSS die Bedingungen des Art. 32 Abs. 5, findet nicht Art. 32 Abs. 3 Anwendung, sodass es bei dem KI-VO-Verfahren nach Art. 43 bleibt, während Anhang-IV-Produkte auch als FOSS stets unter Art. 12 Abs. 3 CRA fallen (`art32_5_foss_privileg_und_art12_3_hochrisikoKI`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste, aber schwer überschaubare Verweisungsstaffelung zwischen Art. 32 Abs. 3, Abs. 4, Abs. 5 und Art. 12 Abs. 3 CRA (`K`). Die Wirkung ist `W2`: Das Zusammenspiel erzeugt ein spürbares Prüf- und Klassifizierungsgefälle zwischen Klasse-II-FOSS (Selbstbewertung + Verbleib bei Art. 43 KI-VO) und kritischen Anhang-IV-Produkten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Erleichterung für öffentliche Open-Source-Entwicklung in Art. 32 Abs. 5 mit Transparenzbedingung (öffentliche Dokumentation ab Inverkehrbringen) und strikter Schutzgrenze bei Anhang-IV-Produkten bzw. vorrangigem Sektorrecht. Gegenstück zur AI-Act-Open-Source-Spaltung in [EU-BEF-109](#eu-bef-109).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist sowohl die scharfe Grenze zwischen Anhang III (Klassen I/II) und Anhang IV in Art. 32 Abs. 5 als auch deren exakte Auswirkung auf `konformitaetsRegimeFuerHochrisikoKI` in Art. 12 Abs. 3.

---

<a id="eu-bef-029"></a>
### EU-BEF-029 — Normkonkurrenz zwischen Art. 64 Abs. 2 (Art. 13) und Art. 64 Abs. 3 bei Konformitätsbewertungen nach Art. 32 (Auslassung von Art. 32 Abs. 4–5 in Abs. 3)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`)
- **Normstelle:** Art. 64 Abs. 2 vs. Art. 64 Abs. 3 i.V.m. Art. 13 Abs. 12 UAbs. 2 und Art. 32 Abs. 4–5
- **Fassung / Stand:** Konsolidierte Fassung vom 20. 11. 2024 (`02024R2847-20241120`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/MarktueberwachungUndSanktionen.lean` (`theorem art32_4_und_5_nie_bussgeldfrei_stets_stufe1`, `theorem art64_2_vs_art64_3_normkonkurrenz_art32`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 13 Abs. 12 UAbs. 2 verpflichtet alle Hersteller pauschal: „Sie führen die gewählten Konformitätsbewertungsverfahren gemäß Artikel 32 durch oder lassen sie durchführen.“ Jeder Verstoß gegen Art. 32 erfüllt damit tatbestandlich Art. 64 Abs. 2 (Verstöße gegen Art. 13: bis 15 Mio. EUR / 2,5 % Jahresumsatz). Zugleich erfasst der Katalog des Art. 64 Abs. 3 (Stufe 2: bis 10 Mio. EUR / 2 %) ausdrücklich „Artikel 32 Absätze 1, 2 und 3“, lässt Art. 32 Abs. 4 (kritische Produkte nach Anhang IV) und Abs. 5 (FOSS-Selbstbewertung unter Offenlegungspflicht) jedoch aus (`art64_2_vs_art64_3_normkonkurrenz_art32`). Bei Spezialitätslesart fallen Art. 32 Abs. 1–3 auf Stufe 2 (10 Mio. EUR), Art. 32 Abs. 4–5 mangels Aufnahme in Abs. 3 über Art. 13 Abs. 12 UAbs. 2 aber stets auf Stufe 1 (15 Mio. EUR, `art32_4_und_5_nie_bussgeldfrei_stets_stufe1`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Doppelverweisung bzw. unvollständige Spezialregelung zwischen Art. 64 Abs. 2 und Abs. 3 (`K`). Die Wirkung ist `W2`: Es entsteht **keine** Bußgeldlücke für kritische Produkte des Anhangs IV (sie fallen stets unter Stufe 1), wohl aber ein Konkurrenzproblem für Art. 32 Abs. 1–3 (15 Mio. EUR nach Abs. 2 vs. 10 Mio. EUR nach Abs. 3 als *lex specialis*) sowie eine strengere Einstufung von Abs. 4/5 gegenüber Abs. 1–3 unter *lex specialis*.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei Überschneidung von Bußgeldkatalogen in derselben Vorschrift ist regelmäßig entweder Art. 64 Abs. 3 für die dort ausdrücklich aufgezählten Absätze 1–3 als speziellere Sonderregel heranzuziehen (wobei Art. 32 Abs. 4 — kritische Produkte — dem Risiko entsprechend in Abs. 2 bleibt) oder innerhalb von Art. 64 Abs. 5 im Einzelfall Verhältnismäßigkeit zu wahren.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt `LesartNormkonkurrenzArt32` (`lexSpecialisArt64Abs3` vs. `vorrangArt64Abs2Stufe1`) über disjunkte Verstoßkonstruktoren und beweist sowohl die ausnahmslose Stufe-1-Erfassung von Art. 32 Abs. 4–5 als auch die Konkurrenz bei Abs. 1–3.

---

<a id="eu-bef-030"></a>
### EU-BEF-030 — KMU-Schwellenklippe bei der 24h-Frühwarn-Bußgeldfreiheit nach Art. 64 Abs. 10 Buchst. a (< 50 JAE vs. ≥ 50 JAE)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`)
- **Normstelle:** Art. 64 Abs. 10 Buchst. a i.V.m. Art. 14 Abs. 2 Buchst. a, Abs. 4 Buchst. a und Art. 64 Abs. 5 Buchst. c
- **Fassung / Stand:** Konsolidierte Fassung vom 20. 11. 2024 (`02024R2847-20241120`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/MarktueberwachungUndSanktionen.lean` (`theorem art64_10_a_kleinunternehmen_cliff`, `theorem art64_10_a_kleinst_klein_24h_immer_bussgeldfrei`), `EuLawLean/CRA/GeltungUndFOSS.lean` (`theorem art4_2_empfehlung_einmalige_ueberschreitung_kein_statusverlust`, `theorem art4_2_empfehlung_zwei_aufeinanderfolgende_jahre_statuswechsel`)
- **Externe Belege:** Empfehlung 2003/361/EG Anhang Art. 2 Abs. 2 (Schwellenwert für Kleinunternehmen: `< 50` Beschäftigte und Jahresumsatz/Bilanzsumme `≤ 10 Mio. EUR`), Art. 4 Abs. 2 (Zweijahres-Stabilitätsregel beim Statuswechsel) und Art. 5 (Berechnung in Jahresarbeitseinheiten — JAE); Berichtigungsgeschichte in Art. 64 Abs. 10 CRA (Erstfassung `32024R2847` verwies fehlerhaft auf „Absätzen 3 bis 9“, konsolidiert `02024R2847-20241120` auf „Absätzen 2 bis 9“ berichtigt, sodass Buchst. a nun Art. 64 Abs. 2 wirksam ausnimmt); Kontrast zur KMU-Deckelung „des jeweils niedrigeren Betrags“ in Art. 99 Abs. 6 AI Act ([EU-BEF-113](#eu-bef-113)).
- **Sachverhalt & Auslösefall (AK-3):** Art. 64 Abs. 10 Buchst. a nimmt „Hersteller, die als Kleinst- oder Kleinunternehmen gelten, und zwar in Bezug auf die Nichteinhaltung der in Artikel 14 Absatz 2 Buchstabe a oder Artikel 14 Absatz 4 Buchstabe a genannten Frist“ vollständig von allen Geldbußen nach den Absätzen 2 bis 9 aus. Überschreitet ein Unternehmen nach der Zweijahresregel des Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG die Kleinunternehmensschwelle (`≥ 50` JAE in zwei aufeinanderfolgenden Geschäftsjahren oder Umsatz und Bilanzsumme über 10 Mio. EUR), entfällt die Bußgeldimmunität abrupt zugunsten des vollen Stufe-1-Rahmens nach Art. 64 Abs. 2 (bis 15 Mio. EUR / 2,5 % Jahresumsatz) ohne Zwischenstufe für mittlere Unternehmen (`art64_10_a_kleinunternehmen_cliff`, `art4_2_empfehlung_zwei_aufeinanderfolgende_jahre_statuswechsel`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein binärer Schwellensprung ohne Übergangs- oder KMU-Deckelung (`G`), anders als etwa Art. 99 Abs. 6 KI-Verordnung ([EU-BEF-113](#eu-bef-113): geringerer Betrag für KMU). Die Wirkung ist `W2`, weil der Gesetzgeber Kleinst- und Kleinunternehmen gezielt bei der 24h-Frist entlasten wollte und Gegenregeln den Sprung abmildern.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Wichtige Gegenregeln: (1) Gezählt wird nach Jahresarbeitseinheiten (JAE, Art. 5 Anhang Empf. 2003/361/EG), und ein einmaliges Überschreiten in nur einem Jahr löst dank der Zweijahresregel (Art. 4 Abs. 2 Anhang) noch keinen Statusverlust aus (`art4_2_empfehlung_einmalige_ueberschreitung_kein_statusverlust`); (2) bei der Bußgeldbemessung jenseits der Schwelle ist die „Größe, insbesondere im Hinblick auf Kleinstunternehmen sowie kleine und mittlere Unternehmen, einschließlich Start-up-Unternehmen“ gemäß Art. 64 Abs. 5 Buchst. c zwingend mildernd zu berücksichtigen; (3) zudem blieben die 72h- und Abschlussberichts-Fristen (Art. 14 Abs. 2 Buchst. b/c, Abs. 4 Buchst. b/c) auch für Kleinunternehmen bußgeldbewehrt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet JAE-Berechnung und Zweijahresregel nach Art. 4 Abs. 2 Anhang explizit nach (`kmuStatusNachZweijahresregel`) und dokumentiert den Bereinigungsstand von „Absätzen 3 bis 9“ zu „Absätzen 2 bis 9“ in `02024R2847-20241120`.

---

<a id="eu-bef-031"></a>
### EU-BEF-031 — 15-Monats-Übergangslücke zwischen Meldepflicht (ab 11. 9. 2026), einheitlicher Plattform (Art. 16) und Bußgeldern (Art. 52, 64 erst ab 11. 12. 2027)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`)
- **Normstelle:** Art. 71 Abs. 2 i.V.m. Art. 14 Abs. 1, 3, Art. 16, Art. 52 und Art. 64
- **Fassung / Stand:** Konsolidierte Fassung vom 20. 11. 2024 (`02024R2847-20241120`), Stand 10. 12. 2026; Geltung bis: 10. 12. 2027
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/MarktueberwachungUndSanktionen.lean` (`theorem art71_2_fuenfzehn_monats_plattform_und_sanktionsluecke`), `EuLawLean/CRA/GeltungUndFOSS.lean` (`theorem fuenfzehnMonatsFenster_plattform_und_sanktionsluecke`, `theorem fuenfzehnMonatsFenster_art14_ohne_art13`)
- **Externe Belege:** Art. 49 Abs. 1 GRC (Grundsatz *nulla poena sine lege*: kein Vorziehen unionsrechtlicher Bußgeldobergrenzen nach Art. 64 vor dem 11. 12. 2027); Art. 4 Abs. 3 EUV i.V.m. EuGH, Urteil vom 21. 9. 1989, *Kommission/Griechenland*, Rs. 68/88 (loyale Durchsetzung über allgemeines nationales Sanktions-/Verwaltungsrecht soweit mitgliedstaatlich angeordnet); Parallelstruktur im AI Act: [EU-BEF-112](#eu-bef-112).
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 71 Abs. 2 gilt der CRA grundsätzlich „ab dem 11. Dezember 2027. Artikel 14 gilt jedoch ab dem 11. September 2026, und Kapitel IV (Artikel 35 bis 51) gilt ab dem 11. Juni 2026.“ Damit besteht im 15-Monats-Fenster vom **11. 9. 2026 bis 10. 12. 2027** bereits für alle auf dem Markt befindlichen Produkte eine voll verbindliche Meldepflicht nach Art. 14 Abs. 1 und 3 — die dort zwingend vorgeschriebene „gemäß Artikel 16 eingerichtete einheitliche Meldeplattform“ (Kapitel III) sowie die Marktüberwachung (Art. 52, Kapitel V) und die CRA-Geldbußen (Art. 64, Kapitel VII) werden jedoch erst am 11. 12. 2027 anwendbar (`art71_2_fuenfzehn_monats_plattform_und_sanktionsluecke`, `fuenfzehnMonatsFenster_plattform_und_sanktionsluecke`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine gestaffelte Inkraftsetzungs- und Verweisungskollision (`K`): Art. 71 Abs. 2 S. 2 zieht Art. 14 auf den 11. 9. 2026 vor, ohne den referenzierten Meldekanal (Art. 16) und das zugehörige Durchsetzungs-/Bußgeldregime (Art. 52, 64) einzubeziehen. Die Wirkung ist `W2`: Wegen Art. 49 Abs. 1 GRC scheidet ein teleologisches Vorziehen der CRA-Geldbußen nach Art. 64 aus (anders als eine ggf. akzessorische Bereitstellung der Plattform nach Art. 16 bzw. nationales Vollzugsrecht gemäß Art. 4 Abs. 3 EUV); die Lücke endet automatisch am 10. 12. 2027.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste stufenweise Anlaufregelung des Verordnungsgebers (keine Altproduktlücke in der Sache: im Fenster greift Art. 14 mangels Anwendbarkeit des Art. 69 Abs. 2 für bereits in Verkehr gebrachte Produkte uneingeschränkt). Für die Plattform nach Art. 16 ist eine teleologische Bereitstellungsakzessorietät ab 11. 9. 2026 diskutabel, während Geldbußen strikt an Art. 49 Abs. 1 GRC scheitern und allenfalls über allgemeines nationales Recht (Art. 4 Abs. 3 EUV / EuGH Rs. 68/88) verfolgbar sind. Parallelbefund zur einjährigen GPAI-Vollzugslücke: [EU-BEF-112](#eu-bef-112).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt sauber zwischen `strengerWortlautArt71` und `teleologischPlattformArt16` (beide ohne Geldbußen vor dem 11. 12. 2027) sowie zwischen vorverlegter Meldepflicht für bereits in Verkehr gebrachte Produkte und zukünftigen Inverkehrbringungsdaten (`noch_nicht_inverkehrgebracht_keine_meldepflicht`).

---

<a id="eu-bef-032"></a>
### EU-BEF-032 — Unbestimmte Ausgestaltung des Unterstützungszeitraums nach Art. 13 Abs. 8 UAbs. 2–3 (Absenkung unter 5 Jahre und Verhältnismäßigkeitsmaßstab darüber)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`, `32024R2847`)
- **Normstelle:** Art. 13 Abs. 8 UAbs. 2–4
- **Fassung / Stand:** Konsolidierte Fassung 20. 11. 2024 (`02024R2847-20241120`) & Erstfassung (`32024R2847`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/HerstellerUndMeldepflichten.lean` (`theorem art13_8_unter_fuenf_jahre_absenkbar`, `theorem art13_8_oberhalb_fuenf_jahre_verhaeltnismaessig_offen`, `theorem unterstuetzung_5jahre_grenzen`)
- **Externe Belege:** Produkthaftungs-RL (EU) 2024/2853 (`02024L2853-20241118`) Art. 11 Abs. 2 Buchst. c (zivilrechtliche Haftung für fehlende Sicherheitsupdates gilt unabhängig von einem vertraglich/CRA-seitig verkürzten Unterstützungszeitraum fort); zudem ErwG 60 CRA (kurzlebige Produkte unter 5 Jahren); Berichtigungshistorie in Art. 13 Abs. 8 UAbs. 1 (Erstfassung `32024R2847`: „während der erwarteten Produktlebensdauer und des Unterstützungszeitraums“ → konsolidiert `02024R2847-20241120`: „während des Unterstützungszeitraums“).
- **Sachverhalt & Auslösefall (AK-3):** Zwar legt Art. 13 Abs. 8 UAbs. 3 Satz 1 als Grundregel fest: „Unbeschadet Unterabsatz 2 beträgt der Unterstützungszeitraum mindestens fünf Jahre.“ Satz 2 eröffnet dem Hersteller jedoch unmittelbar: „Wird davon ausgegangen, dass das Produkt mit digitalen Elementen weniger als fünf Jahre im Betrieb ist, muss der Unterstützungszeitraum der voraussichtlichen Nutzungsdauer entsprechen.“ Damit ist ohne delegierten Rechtsakt nach UAbs. 4 eine beliebige Absenkung unter 60 Monate möglich (`art13_8_unter_fuenf_jahre_absenkbar`), und umgekehrt bildet bei längerer voraussichtlicher Nutzungsdauer (> 5 Jahre) das Widerspiegelungsgebot des UAbs. 2 keine starre Untergrenze, sondern einen offenen Abwägungsmaßstab („in einer Weise berücksichtigt, die die Verhältnismäßigkeit gewährleistet“, `art13_8_oberhalb_fuenf_jahre_verhaeltnismaessig_offen`).
- **Wirkung & Begründung (AK-2):** Ursache sind unbestimmte Prognose- und Verhältnismäßigkeitsbegriffe bei der Selbstfestlegung durch den Hersteller (`U`). Die Wirkung ist `W2`, weil durch Gegenregeln (ADCO-Leitlinien, delegierte Mindestzeiträume nach UAbs. 4, Begründungspflicht Art. 13 Abs. 9 sowie zivilrechtliche Produkthaftung) erhebliche Missbrauchsschranken eingezogen sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Mehrere institutionelle Gegengewichte: (1) ADCO-Empfehlungen und Kommissionsleitlinien nach Art. 13 Abs. 8 UAbs. 2 i.V.m. Art. 52 Abs. 15–16; (2) Ermächtigung der Kommission nach Art. 13 Abs. 8 UAbs. 4 zum Erlass delegierter Rechtsakte mit verbindlichen Mindestunterstützungszeiträumen für spezifische Produktkategorien bei Marktfehlentwicklungen; (3) Dokumentations- und Begründungspflicht des Herstellers nach Art. 13 Abs. 9; (4) zivilrechtliche Produktfehlerhaftung nach Art. 11 Abs. 2 Buchst. c RL (EU) 2024/2853 unabhängig vom CRA-Unterstützungsende.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt scharf zwischen der nachweislich möglichen Absenkung unter 60 Monate ohne delegierten Rechtsakt (`art13_8_unter_fuenf_jahre_absenkbar`) und dem oberhalb von 60 Monaten offen bleibenden Verhältnismäßigkeitsmaßstab (`art13_8_oberhalb_fuenf_jahre_verhaeltnismaessig_offen`, `.offen` statt falscher starrer Sperre).

---

<a id="eu-bef-033"></a>
### EU-BEF-033 — Vollständige Bußgeldimmunität für Verwalter quelloffener Software bei jedem Verstoß gegen den CRA (Art. 64 Abs. 10 Buchst. b)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`, `32024R2847`)
- **Normstelle:** Art. 64 Abs. 10 Buchst. b i.V.m. Art. 24, Art. 52 Abs. 3 und ErwG 120 Satz 7
- **Fassung / Stand:** Konsolidierte Fassung 20. 11. 2024 (`02024R2847-20241120`) & Erstfassung (`32024R2847` für ErwG 120 Satz 7), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/MarktueberwachungUndSanktionen.lean` (`theorem art64_10_b_verwalter_vollstaendige_bussgeldimmunitaet`), `EuLawLean/CRA/HerstellerUndMeldepflichten.lean` (`theorem art24_verwalter_nie_art13`, `theorem art24_3_bedingte_meldepflicht`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 64 Abs. 10 Buchst. b schließt Geldbußen nach Art. 64 Abs. 2 bis 9 für „Verwalter quelloffener Software bei jedem Verstoß gegen diese Verordnung“ vollständig aus (bestätigt durch ErwG 120 Satz 7). Selbst bei beharrlicher Nichterfüllung von Sicherheitskonzept-, Kooperations- oder Meldepflichten nach Art. 24 oder fehlender Befolgung marktüberwachungsrechtlicher Korrekturaufforderungen nach Art. 52 Abs. 3 greifen **keine** CRA-Geldbußen (`art64_10_b_verwalter_vollstaendige_bussgeldimmunitaet`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Durchsetzungs- und Sanktionsausnahme zugunsten gemeinnütziger Open-Source-Stiftungen/Verwalter (`L`), um die Open-Source-Pflege nicht durch Bußgeldrisiken abzuschrecken. Die Wirkung ist `W2`: Anstelle von Geldbußen bestehen gezielte nicht-monetäre Korrekturbefugnisse nach Art. 52 Abs. 3 fort.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Wichtige Gegenregel in Art. 52 Abs. 3: „Stellt eine Marktüberwachungsbehörde fest, dass ein Verwalter quelloffener Software die in dem genannten Artikel festgelegten Verpflichtungen nicht erfüllt, so fordert sie den Verwalter quelloffener Software auf, sicherzustellen, dass alle geeigneten Korrekturmaßnahmen ergriffen werden.“ Zudem schützt Art. 64 Abs. 10 Buchst. b ausschließlich Open-Source-*Verwalter* nach Art. 3 Nr. 14 („nicht im Rahmen einer Geschäftstätigkeit“, wohl aber Unterstützung für Produkte mit digitalem Element für kommerzielle Aktivitäten) — gewerbliche FOSS-Hersteller unterliegen Art. 13/14/64 regulär.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist sowohl die vollständige Bußgeldimmunität über alle Stufen (`art64_10_b_verwalter_vollstaendige_bussgeldimmunitaet`) als auch die scharfe Disjunktion zwischen `hersteller` und `verwalter` (`hersteller_und_verwalter_disjunkt`).

---

<a id="eu-bef-034"></a>
### EU-BEF-034 — Kleine reine SaaS-/Cloud-Anbieter ohne Produktbindung unterliegen weder dem CRA (Art. 3 Nr. 2, ErwG 12) noch der NIS-2-Richtlinie (Art. 2 Abs. 1)

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`, `32024R2847`) & NIS-2-RL (`02022L2555-20221227`, `32022L2555`)
- **Normstelle:** CRA Art. 3 Nr. 2 i.V.m. ErwG 12; NIS-2 Art. 2 Abs. 1–2
- **Fassung / Stand:** CRA konsolidiert 20. 11. 2024 (`02024R2847-20241120`, ErwG 12 `32024R2847`) & NIS-2 konsolidiert 27. 12. 2022 (`02022L2555-20221227`, `32022L2555`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/HerstellerUndMeldepflichten.lean` (`theorem kleiner_saas_anbieter_ohne_produktbindung_weder_cra_noch_nis2`, `theorem cra_nis2_abgrenzung_saas_groesse_und_produktbindung`), `EuLawLean/CRA/GeltungUndFOSS.lean` (`theorem reines_saas_nicht_im_cra`), `EuLawLean/NIS2/GeltungUndEinrichtungen.lean` (`theorem anhangI_vs_anhangII_klassifikation`)
- **Quellenbeleg:** `sources/extracts/32022L2555.txt` (Art. 2 Abs. 1–2 NIS-2-RL)
- **Externe Belege:** Empfehlung 2003/361/EG Anhang Art. 2 Abs. 1–2 und Art. 4 Abs. 2 (Schwellenwerte für mittlere Unternehmen: `< 50` JAE bzw. Umsatz/Bilanz `≤ 10 Mio. EUR` unterschreiten auch die mittlere Unternehmensgröße i.S.v. Art. 2 Abs. 1 NIS-2).
- **Sachverhalt & Auslösefall (AK-3):** Bietet ein kleines Unternehmen (`< 50` Beschäftigte/JAE und Umsatz oder Bilanzsumme `≤ 10 Mio. EUR`) einen eigenständigen Software-as-a-Service-(SaaS-) oder Cloud-Dienst ohne funktionale Bindung an ein vom selben Hersteller verantwortetes Produkt mit digitalen Elementen an (keine „Datenfernverarbeitung“ nach Art. 3 Nr. 2 CRA i.V.m. ErwG 12: „Cloud-Dienste, die außerhalb der Verantwortung eines Herstellers eines Produkts mit digitalen Elementen entworfen und entwickelt wurden, nicht in den Anwendungsbereich dieser Verordnung“), greift mangels Produktbezug der CRA nicht — und mangels Schwellenwertüberschreitung nach Art. 2 Abs. 1 NIS-2 grundsätzlich auch nicht die NIS-2-Richtlinie, sofern kein größenunabhängiger Sonderfall nach Art. 2 Abs. 2 NIS-2 vorliegt (`kleiner_saas_anbieter_ohne_produktbindung_weder_cra_noch_nis2`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Zuständigkeitsaufteilung zwischen Produktregulierung (CRA) und unternehmensgrößenabhängiger Dienste-/Entitätenregulierung (NIS-2, `L`). Die Wirkung ist `W2`, weil das Entstehen einer regulatorischen Lücke unterhalb der KMU-Schwelle für eigenständige SaaS-Anbieter auf einer ausdrücklichen gesetzgeberischen Entscheidung beruht (ErwG 12 CRA).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Abgrenzung in ErwG 12 CRA und Art. 2 Abs. 1 NIS-2; wichtige Gegenregeln sind die größenunabhängigen Ausnahmetatbestände des **Art. 2 Abs. 2 Buchst. b bis e NIS-2** (etwa einziger kritischer Dienstleister im Mitgliedstaat, erhebliche Störungsauswirkung auf öffentliche Sicherheit/Gesundheit, systemisches Risiko oder kritische Infrastruktur/öffentliche Verwaltung) sowie spezialgesetzliche Pflichten (etwa DSGVO Art. 32 sowie im Finanzsektor mittelbar DORA Art. 28–30 über verpflichtende Vertrags- und Auslagerungsregeln der Finanzunternehmen bzw. unmittelbare Überwachung bei CTPP-Einstufung nach Art. 31 DORA).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt sowohl die Nichtanwendbarkeit auf reine SaaS-Dienste im CRA (`reines_saas_nicht_im_cra`) als auch die scharfe zweidimensionale Matrix über Größe und Produktbindung einschließlich aller Art.-2-Abs.-2-NIS-2-Ausnahmen (`cra_nis2_abgrenzung_saas_groesse_und_produktbindung`, `kleiner_saas_anbieter_ohne_produktbindung_weder_cra_noch_nis2`).

---

<a id="eu-bef-035"></a>
### EU-BEF-035 — Mehrdeutiges „Das Gleiche gilt“ für mittlere Unternehmen (Verbund-/Unterauftrags-Rückausnahmen und Dienste-Ausschluss)

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`)
- **Normstelle:** Art. 7 Abs. 1 UAbs. 2 i.V.m. UAbs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 12. 2023 inkl. Berichtigung ABl. L, 2025/90691 (`02023R2854-20231222`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DataAct/DatenzugangUndKMU.lean` (`theorem art7_1_kmu_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 7 Abs. 1 UAbs. 2 ordnet für mittlere Unternehmen an: „Das Gleiche gilt für Daten, die durch die Nutzung von vernetzten Produkten generiert werden, die von einem Unternehmen hergestellt werden, das seit weniger als einem Jahr als mittleres Unternehmen im Sinne des Artikels 2 des Anhangs der Empfehlung 2003/361/EG eingestuft ist, oder für verbundene Dienste, die von einem solchen Unternehmen erbracht werden, und für vernetzten Produkte für ein Jahr nach dem Zeitpunkt ihres Inverkehrbringens durch ein mittleres Unternehmen.“ Unklar bleibt, ob „Das Gleiche gilt“ die beiden Rückausnahmen des UAbs. 1 (Konzern-/Partnerunternehmen oberhalb der Schwelle sowie Unterauftragnehmerschaft) auf die beiden Ein-Jahres-Übergangsfristen mitüberträgt: Bei einem seit `6` Monaten als mittleres Unternehmen eingestuften Unterauftragnehmer oder konzernverbundenen Hersteller führt `.nurFristen` zu `.ja` (befreit), `.mitBeidenRueckausnahmen` zu `.nein`. Zudem greift die produktbezogene Ein-Jahres-Frist ab Inverkehrbringen (`some 24, some 11` → `.ja`, `some 24, some 12` → `.nein`) ausdrücklich nicht für verbundene Dienste (`some 24, some 3` bei Dienst → `.nein`, `art7_1_kmu_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine auslegungsbedürftige Verweisformel im Gesetzestext (`U`). Die Wirkung ist `W2` (Auslegungsrisiko), weil konzernverflochtene oder als Unterauftragnehmer tätige mittlere Unternehmen im ersten Jahr nach Übergang oder Produktstart je nach Lesart vollständig unter Kapitel II fallen oder befreit bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste KMU-Entlastungsklausel mit zwei gesetzgeberischen Zielrichtungen (Startschutz vs. Umgehungsschutz gegen Auslagerung auf konzernverbundene mittlere Einheiten); die Art.-2-Bezugnahme auf Empfehlung 2003/361/EG erfasst im Übrigen bereits die Verbundberechnung bei der Einstufung als mittleres Unternehmen, entscheidet aber nicht über die gesonderte Unterauftrags-Rückausnahme aus UAbs. 1.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Verweistext-Unbestimmtheit im Data Act selbst. Das Lean-Modell dokumentiert beide Lesarten explizit über `LesartArt7Abs1Uabs2` (`.nurFristen` vs. `.mitBeidenRueckausnahmen`) und grenzt vernetzte Produkte scharf von verbundenen Diensten an der `11`/`12`-Monats-Schwelle ab.

---

<a id="eu-bef-036"></a>
### EU-BEF-036 — 20-monatiger Normkonflikt beim Start der Cloud-Wechselentgelt-Deckelung (11. 1. 2024 vs. 12. 9. 2025)

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`)
- **Normstelle:** Art. 29 Abs. 2 i.V.m. Art. 50 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`), Stand 10. 12. 2026 (Prüftermin: 12. 1. 2027)
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DataAct/CloudWechsel.lean` (`theorem art29_und_art34_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 29 Abs. 2 Data Act bestimmt ausdrücklich: „Vom 11. Januar 2024 bis zum 12. Januar 2027 dürfen Anbieter von Datenverarbeitungsdiensten bei den Kunden für den Vollzug des Wechsels ermäßigte Wechselentgelte erheben.“ Demgegenüber ordnet Art. 50 UAbs. 2 für die gesamte Verordnung (ohne Art. 29 auszunehmen) an: „Sie gilt ab dem 12. September 2025.“ Für einen Cloud-Wechsel im Zeitraum `20240111` bis `20250911` bei `100` EUR direkten Wechselkosten und `200` EUR Entgelt liefert `wechselentgeltArt29Zulaessig` unter `.wortlautArt29` bereits ab dem 11. 1. 2024 `.nein` (`100` vs. `101` EUR → `.ja`/`.nein`), während `.abGeltungsbeginnArt50` bis einschließlich `20250911` noch `.offen` ergibt und erst ab `20250912` deckelt (`art29_und_art34_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine ausdrückliche zeitliche Normkollision innerhalb des Data Act (`K`). Die Wirkung ist `W2` (Übergangs- und Auslegungsrisiko), da die Bewertung noch unverjährter Cloud-Wechselentgelte zwischen 11. 1. 2024 und 11. 9. 2025 (rund 20 Monate) vom Vorrang der Spezialnorm (Art. 29 Abs. 2) gegenüber der allgemeinen Geltungsnorm (Art. 50 UAbs. 2) abhängt; seit dem 12. 9. 2025 stimmen beide Lesarten überein (ab 12. 1. 2027 gilt beidseitig `0` EUR).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelle Übergangskollision aus dem Gesetzgebungsverfahren (Inkrafttretensdatum 11. 1. 2024 statt allgemeiner Geltungsbeginn 12. 9. 2025 in Art. 29 Abs. 2 übernommen). Flankierend schließt Art. 31 Abs. 1 maßgeschneiderte Dienste von Art. 29 aus, während Art. 31 Abs. 2 Testversionen nur von Kapitel VI befreit und Art. 34 Abs. 2 (Multi-Cloud) unberührt lässt (`art29_und_art34_grenzen`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Norminterne Datierungsspannung im Primärtext. Das Lean-Modell trennt beide Lesarten sauber über `LesartArt29` (`.wortlautArt29` vs. `.abGeltungsbeginnArt50`) und beweist beidseitig die Konvergenz ab `20250912` sowie die Entgeltabschaffung ab `20270112`.

---

<a id="eu-bef-037"></a>
### EU-BEF-037 — Gespaltener Geltungsbeginn für Kapitel III (Art. 5 vs. sonstiges Recht) und Altvertrags-Klippen in Kapitel IV

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`)
- **Normstelle:** Art. 50 UAbs. 4–6 i.V.m. Art. 8 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DataAct/B2BUndKlauseln.lean` (`theorem art50_kapitel3_und_4_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 50 UAbs. 4 begrenzt Kapitel III: „Kapitel III gilt nur in Bezug auf Datenbereitstellungspflichten nach dem Unionsrecht oder nach im Einklang mit Unionsrecht erlassenen nationalen Rechtsvorschriften, die nach dem 12. September 2025 in Kraft treten.“ Damit gelten Art. 8–12 für Art.-5-Pflichten des Data Act selbst ab `20250912` (`true` ab `12. 9. 2025`), für sonstiges EU- oder nationales Datenbereitstellungsrecht dagegen erst bei Inkrafttreten strikt nach dem `12. 9. 2025` (`20250912` → `false`, `20250913` → `true`). Parallel greift Kapitel IV (Klauselkontrolle) sofort nur für Verträge nach dem `12. 9. 2025` (UAbs. 5: „Kapitel IV gilt für Verträge, die nach dem 12. September 2025 geschlossen wurden.“) und für Altverträge erst ab dem `12. 9. 2027` — und dies nach UAbs. 6 („Kapitel IV gilt ab dem 12. September 2027 für Verträge, die am oder vor dem 12. September 2025 geschlossen wurden, sofern“) nur bei Unbefristetheit oder Laufzeitende frühestens ab `20340111` (`20340110` → `false` vs. `20340111` → `true`, `art50_kapitel3_und_4_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache sind scharfe zeitliche Stichtagsschwellen und Übergangsklippen (`G`). Die Wirkung ist `W2` (bewusst gestaffelte Übergangsregelung mit praktischer Schutzgrenze), da vor dem 13. 9. 2025 in Kraft getretene B2B-Datenzugangsgesetze dauerhaft außerhalb von Kapitel III bleiben und bis zum `10. 1. 2034` befristete Altverträge gänzlich von Art. 13 ausgenommen sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Vertrauensschutz- und Nichtrückwirkungsentscheidung des Unionsgesetzgebers in Art. 50 UAbs. 4–6 (flankiert durch Art. 44 Abs. 1 für bestehende sektorspezifische Unionsrechtsakte); keine planwidrige Lücke.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Exakt im Verordnungstext angelegte Stichtagsgrenzen; das Lean-Modell beweist in `art50_kapitel3_und_4_grenzen` alle vier Übergangskanten beidseitig (`20250911`/`20250912`/`20250913`, `20270911`/`20270912` und `20340110`/`20340111`).

---

<a id="eu-bef-038"></a>
### EU-BEF-038 — Amtssprachen-Divergenz bei der grauen Klauselliste DE („gilt als missbräuchlich“) vs. EN (`presumed to be unfair`)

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

---

<a id="eu-bef-039"></a>
### EU-BEF-039 — Data-Act-Notbremse bei schwerem wirtschaftlichem Schaden nur für den Dateninhaber, der selbst Geschäftsgeheimnisinhaber ist

- **Rechtsakt / CELEX:** Data Act (`02023R2854-20231222`, `32023R2854`) & Geschäftsgeheimnis-RL (`32016L0943`)
- **Normstelle:** Art. 4 Abs. 8 und Art. 5 Abs. 11 vs. Art. 4 Abs. 6 Satz 2 und Art. 5 Abs. 9 Satz 2 i.V.m. ErwG 31; RL (EU) 2016/943 Art. 2 Nr. 2
- **Fassung / Stand:** Data Act konsolidiert 22. 12. 2023 inkl. Berichtigung ABl. L, 2025/90691 (`02023R2854-20231222`; ErwG aus `32023R2854`) & RL (EU) 2016/943 ABl. L 157 vom 15. 6. 2016 (`32016L0943`), Stand 11. 12. 2026; Prüftermin: Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (2026/0388(COD)), der Art. 2 nur um Nr. 5–7 ergänzt
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geschaeftsgeheimnisse/DatenrechtBruecken.lean` (`theorem bruecke1_drittinhaber_lesarten_und_nutzungskontrast`, `theorem bruecke1_dataAct_handbremse_und_art8Abs6`)
- **Externe Belege:** Englische und französische Fassung der VO (EU) 2023/2854 (ELI `http://data.europa.eu/eli/reg/2023/2854/oj`), Art. 4 Abs. 8 und Art. 5 Abs. 11: *„where the data holder who is a trade secret holder is able to demonstrate“* … *„that data holder may refuse“* bzw. *„lorsque le détenteur de données qui est un détenteur de secret d'affaires peut démontrer“* … *„ce détenteur de données peut refuser“*; Art. 4 Abs. 6 Satz 2 EN *„The data holder or, where they are not the same person, the trade secret holder shall identify“*.
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 6 Satz 2 und Art. 5 Abs. 9 Satz 2 unterscheiden ausdrücklich beide Rollen: „Der Dateninhaber oder, wenn sie nicht dieselbe Person sind, der Inhaber des Geschäftsgeheimnisses ermittelt“ die geschützten Daten. Die Ausnahmenotbremse greift dagegen nur, „Wenn unter außergewöhnlichen Umständen der Dateninhaber, der Inhaber eines Geschäftsgeheimnisses ist, nachweisen kann“, dass ihm trotz der Maßnahmen ein schwerer wirtschaftlicher Schaden droht. Auslösefall: Ein Hersteller ist Dateninhaber, die verlangten Produktdaten enthalten Kalibrierdaten eines Zulieferers, der allein Inhaber des Geschäftsgeheimnisses i. S. d. Art. 2 Nr. 2 RL (EU) 2016/943 ist (Begriffsübernahme in Art. 2 Nr. 19 Data Act). Nach dem Wortlaut kann niemand das Verlangen nach Art. 4 Abs. 8 ablehnen; es bleiben Vertraulichkeitsmaßnahmen (Abs. 6) und Verweigerung oder Aussetzung bei fehlender Einigung oder Verletzung (Abs. 7). `bruecke1_drittinhaber_lesarten_und_nutzungskontrast` beweist die Divergenz der Notbremse (`.nein` unter `.wortlautNurBeiPersonenidentitaet`, `.ja` unter `.teleologischAuchFuerDrittinhaber`) und ihre Verfügbarkeit bei Personenidentität (`.ja`, bei ungeklärtem Schadensnachweis `.offen`); `bruecke1_dataAct_handbremse_und_art8Abs6` zeigt dieselbe Divergenz in der Zugangsbrücke (Zugang `.ja` unter der Wortlautlesart, `.nein` unter der teleologischen Lesart).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Personenidentitätsklausel, die neben der ausdrücklichen Rollentrennung in Abs. 6 Satz 2 und Art. 5 Abs. 9 Satz 2 steht (`U`). Die Wirkung ist `W2`: Ob die Notbremse auch zum Schutz eines vom Dateninhaber verschiedenen Geschäftsgeheimnisinhabers gezogen werden kann, hängt von der Auslegung ab; der Grundschutz nach Art. 4 Abs. 6–7, Art. 5 Abs. 9–10, Art. 4 Abs. 10 und Art. 6 Abs. 2 Buchst. e und g bleibt in jedem Fall bestehen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 31 wiederholt die Identitätsformel („Dateninhaber, der Inhaber eines Geschäftsgeheimnisses ist, jedoch möglich sein, im Einzelfall ein Datenzugangsverlangen für die betreffenden spezifischen Daten abzulehnen“) und spricht damit für eine bewusste Begrenzung; zugleich verlangt er, die Offenlegungspflichten „so ausgelegt werden, dass der Schutz von Geschäftsgeheimnissen nach Maßgabe der Richtlinie (EU) 2016/943 gewahrt wird“. EN und FR stimmen mit DE überein (Externe Belege). Der Erwerb bleibt über Art. 3 Abs. 2 RL (EU) 2016/943 rechtmäßig; Verstöße des Empfängers gegen vereinbarte Maßnahmen sind nach Art. 4 Abs. 3 Buchst. b–c RL (EU) 2016/943 rechtswidrig. EuGH-Rechtsprechung fehlt; keine planwidrige Lücke, aber offene Auslegungsfrage.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Lesarten sind in `handbremseAussergewoehnlicherSchadenAnwendbar` abgebildet und über die Bereinigung der Geschäftsgeheimnislage (`bereinigeGeheimnisLageArt4Abs8`) in die Brücken `dataActNutzerzugangRechtmaessigNachArt3Abs2` und `dataActDrittzugangRechtmaessigNachArt3Abs2` verdrahtet; der Nachweis des schweren Schadens und die schriftliche Begründung bleiben `Option Bool`-Parameter. `DataAct.indirekterZugangAnspruch` selbst bildet die Personenidentität nicht ab. Ein `.nein` der Brücke bedeutet nur, dass der Data Act keinen Erwerbsgrund nach Art. 3 Abs. 2 RL (EU) 2016/943 vermittelt; das Modell entscheidet nicht zwischen den Lesarten.

---

<a id="eu-bef-040"></a>
### EU-BEF-040 — Unbestimmte Mehrwertschwelle („erheblich zu steigern“) und Geschäftsbeziehungs-Kriterium in Art. 2 Nr. 11 Buchst. a

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`)
- **Normstelle:** Art. 2 Nr. 11 Buchst. a i.V.m. Art. 15
- **Fassung / Stand:** Konsolidierte Fassung vom 3. 6. 2022 (`02022R0868-20220603`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/Datenvermittlung.lean` (`theorem art2_11_a_mehrwertdienst_fallunterscheidung`, `theorem art15_altruismus_ausnahme_und_rueckausnahme`)
- **Externe Belege:** DGA ErwG 28 (`32022R0868`, Beispiele für ausgenommene Mehrwertdienste ohne Vermittlungsbeziehung); ergänzender Sprachfassungs-Hinweis (ohne materielle Rechtsfolge, `S`/`W1`/`B2`): Art. 2 Nr. 11 DE nennt im Einleitungssatz „betroffenen Personen oder Dateninhabern“ (systematisch entsprechend Art. 10 Buchst. a–b) gegen EN/FR (*and*/*et*), wird aber von Art. 15 DE („betroffenen Personen und Dateninhabern“) selbst durchbrochen.
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Nr. 11 Buchst. a nimmt aus dem Begriff des Datenvermittlungsdienstes „Dienste, in deren Rahmen Daten von Dateninhabern eingeholt und aggregiert, angereichert oder umgewandelt werden, um deren Wert erheblich zu steigern, und Lizenzen für die Nutzung der resultierenden Daten an die Datennutzer vergeben werden, ohne eine Geschäftsbeziehung zwischen Dateninhabern und Datennutzern herzustellen;“ aus. Werden Daten aggregiert und lizenziert, *ohne* eine Geschäftsbeziehung herzustellen, scheidet ein Datenvermittlungsdienst schon tatbestandlich mangels Vermittlungsziel aus (sowohl bei erheblicher als auch bei unerheblicher Wertsteigerung: `.nein`); stellt der Dienst hingegen *eine Geschäftsbeziehung* her und steigert den Wert *erheblich*, hängt die Einordnung unbestimmt davon ab, wann der Hauptzweck Vermittlung oder eigenständiges Datenprodukt ist (`.offen`, `art2_11_a_mehrwertdienst_fallunterscheidung`).
- **Wirkung & Begründung (AK-2):** Ursache ist die Abgrenzungsunschärfe zwischen eigenständiger Datenveredelung (*„erheblich zu steigern“*, `U`) und anmelde- sowie trennungspflichtiger Datenvermittlung nach Art. 10–12 (bei Verstoß sanktioniert über Art. 34 Abs. 1). Die Wirkung ist `W2`, da bei fehlender Geschäftsbeziehung bereits die Grunddefinition greift und nur der hybride Grenzfall offenbleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste wirtschaftliche Abgrenzung (ErwG 28): Reine Datenbroker und Aggregatoren ohne Vermittlungsbeziehung sollen nicht den strengen Neutralitäts- und Entflechtungspflichten (Art. 12 Buchst. a) unterfallen. Für gemeinnützige Einrichtungen greift daneben die parallele Rückausnahme nach **Art. 15**, sobald Geschäftsbeziehungen hergestellt werden (`art15_altruismus_ausnahme_und_rueckausnahme`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art2_11_a_mehrwertdienst_fallunterscheidung` trennt exakt die drei geprüften Konstellationen (`ohneBeziehungErheblich = .nein`, `ohneBeziehungUnerheblich = .nein`, `mitBeziehungErheblich = .offen`) durch zwei getrennte Tatsachenfelder (`stelltGeschaeftsbeziehungHer` und `wertErheblichGesteigert`).

---

<a id="eu-bef-041"></a>
### EU-BEF-041 — Altverträge nach Art. 4 Abs. 2–3 über 12 Monate Laufzeit fallen aus Übergangsregelung Art. 4 Abs. 6 heraus

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`)
- **Normstelle:** Art. 4 Abs. 4 und 6
- **Fassung / Stand:** Konsolidierte Fassung vom 3. 6. 2022 (`02022R0868-20220603`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/OeffentlicheDaten.lean` (`theorem art4_6_altvertrag_abs2_3_ueber_12_monate_divergenz`)
- **Externe Belege:** DGA ErwG 14 (`32022R0868`: unbefristete oder langfristige Vereinbarungen sollten innerhalb von 30 Monaten nach Inkrafttreten beendet werden); vgl. zu der ausgelaufenen Frist für rechtswidrige Altverträge [EU-BEF-228](#eu-bef-228).
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 4 begrenzt berechtigte Ausschließlichkeitsrechte streng: „Die Dauer des ausschließlichen Rechts auf Weiterverwendung von Daten darf 12 Monate nicht überschreiten.“ Demgegenüber erfasst die Übergangsvorschrift des Art. 4 Abs. 6 ausdrücklich nur: „Vereinbarungen oder andere Praktiken, die unter das in Absatz 1 genannte Verbot fallen und die in den Absätzen 2 und 3 festgelegten Bedingungen nicht erfüllen, die aber vor dem 23. Juni 2022 bereits bestanden haben, werden zum Ende des anwendbaren Vertrags, auf jeden Fall aber zum 24. Dezember 2024 beendet.“ Erfüllt ein Altvertrag (Abschluss vor 23. 6. 2022, z. B. 36 Monate Laufzeit bis 2026+) zwar die materiellen Ausnahmebedingungen der Absätze 2 und 3 (allgemeines Interesse, Transparenz/Gleichbehandlung), verstößt aber gegen die neue 12-Monats-Grenze des Absatzes 4, greift Art. 4 Abs. 6 tatbestandlich **nicht** — und nach dessen Ablauf (ab 25. 12. 2024) bleibt offen, ob Art. 4 Abs. 4 diesen Altvertrag kappt oder im Umkehrschluss zu Abs. 6 Bestandsschutz gilt (`art4_6_altvertrag_abs2_3_ueber_12_monate_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine planwidrige Regelungs- und Übergangslücke zwischen dem strengen 12-Monats-Deckel des Abs. 4 und der auf Verstöße gegen Abs. 2–3 verengten Übergangsbestimmung des Abs. 6 (`K`). Anders als die zum 24. 12. 2024 ausgelaufene Beendigungspflicht in [EU-BEF-228](#eu-bef-228) bleibt diese Frage für langfristige Altverträge weiterhin rechtserheblich (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ungeregelter Grenzfall im Übergangsrecht; ErwG 14 spricht generell davon, unbefristete oder langfristige Vereinbarungen innerhalb von 30 Monaten nach Inkrafttreten zu beenden, erfasst dem Text nach aber primär verbotene Verträge. Für Neuverträge (ab 24. 9. 2023) gilt demgegenüber ausnahmslos die 12-Monats-Grenze (`art4_4_zwoelf_monate_grenze`), und betroffene Wettbewerber können nach Art. 9 Abs. 2 Rechtsbehelf einlegen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art4_6_altvertrag_abs2_3_ueber_12_monate_divergenz` modelliert explizit `LesartAltvertragArt4Abs2Bis3` (`.abs4KappungAbGeltungsbeginn` vs. `.abs6UmkehrschlussBestandsschutz`) und beweist sowohl das Auseinanderfallen bei einem 36-monatigen Altvertrag (Abschluss 22. 6. 2022, Abs. 2–3 erfüllt) als auch die fehlende Anwendbarkeit von Art. 4 Abs. 6.

---

<a id="eu-bef-042"></a>
### EU-BEF-042 — Keine Behördenfrist für das EU-Gütesiegel (Art. 11 Abs. 9 vs. Abs. 8) und enger Katalog des Art. 28 Abs. 1

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`)
- **Normstelle:** Art. 11 Abs. 4, 8 und 9 i.V.m. Art. 28 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 3. 6. 2022 (`02022R0868-20220603`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/Datenvermittlung.lean` (`theorem art11_4_vs_abs9_taetigkeitsaufnahme_ohne_guetesiegel`, `theorem art11_8_eine_woche_bestaetigung_grenzen`), `EuLawLean/DGA/DatenaltruismusUndDrittlaender.lean` (`theorem art27_28_rechtsschutz_abstufung`)
- **Externe Belege:** Art. 47 GRC (Recht auf einen wirksamen Rechtsbehelf) und allgemeines mitgliedstaatliches Verwaltungsverfahrensrecht (Untätigkeits- bzw. Bescheidungsklage); Art. 28 Abs. 3 DGA greift nur nach einer Beschwerde gemäß Art. 27.
- **Sachverhalt & Auslösefall (AK-3):** Während **Art. 11 Abs. 8** die Behörde verpflichtet, auf Antrag „innerhalb einer Woche nach einer ordnungsgemäß und vollständig abgeschlossenen Anmeldung eine standardisierte Erklärung“ über die formale Anmeldung abzugeben, verlangt **Art. 11 Abs. 9** für die Führung des Labels „in der Union anerkannter Anbieter von Datenvermittlungsdiensten“: „Auf Antrag des Anbieters von Datenvermittlungsdiensten bestätigt die für Datenvermittlungsdienste zuständige Behörde, dass der Anbieter von Datenvermittlungsdiensten die Anforderungen dieses Artikels und des Artikels 12 erfüllt.“ — ohne jede behördliche Entscheidungs- oder Bearbeitungsfrist. Zugleich erfasst der gerichtliche Rechtsbehelf des **Art. 28 Abs. 1** für Datenvermittlungsdienste nach seinem Wortlaut ausdrücklich nur „rechtsverbindliche Entscheidungen gemäß Artikel 14“, nicht aber die Verweigerung oder Verzögerung der Bestätigung nach Art. 11 Abs. 9 (`art27_28_rechtsschutz_abstufung`), während der Anbieter die Tätigkeit selbst bereits ab Anmeldung ohne Label aufnehmen darf (`art11_4_vs_abs9_taetigkeitsaufnahme_ohne_guetesiegel`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine planwidrige bzw. unharmonisierte Verfahrens- und Rechtsschutzlücke zwischen der 1-Wochen-Frist in Abs. 8 und der unbefristeten Gütesiegel-Bestätigung in Abs. 9 sowie dem auf Art. 14 verengten Art. 28 Abs. 1 (`L`). Die Wirkung bleibt `W2`, weil die Marktöffnung bereits mit Anmeldung erfolgt (Abs. 4) und bei behördlicher Untätigkeit nationales Verwaltungsverfahrensrecht sowie Art. 47 GRC eingreifen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Das Fehlen einer speziellen Unionsfrist und die Beschränkung des Art. 28 Abs. 1 auf Art. 14 führen nicht zur Rechtsschutzlosigkeit: Mitgliedstaatliche Untätigkeits- und Verpflichtungsrechtsbehelfe sowie das Grundrecht auf effektiven gerichtlichen Rechtsschutz nach **Art. 47 GRC** schließen die Lücke (und ergänzend Art. 28 Abs. 3 bei vorausgegangener Beschwerde).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Fehlen einer Entscheidungsfrist in Art. 11 Abs. 9 ergibt sich unmittelbar aus dem Normtext (`02022R0868-20220603.txt`); die Lean-Beweise zeigen exakt die Entkopplung zwischen Tätigkeitsaufnahme nach Abs. 4 und Gütesiegel nach Abs. 9 (`art11_4_vs_abs9_taetigkeitsaufnahme_ohne_guetesiegel`), die 7-Tage-Grenze des Abs. 8 (`art11_8_eine_woche_bestaetigung_grenzen`) sowie die Begrenzung des Art. 28 Abs. 1 auf Art. 14 (`art27_28_rechtsschutz_abstufung`).

---

<a id="eu-bef-043"></a>
### EU-BEF-043 — Norm-Erwägungsgrund-Widerspruch zur Zweckbindung von Datenvermittlungsdiensten (Art. 12 Buchst. a vs. ErwG 33)

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`)
- **Normstelle:** Art. 12 Buchst. a
- **Fassung / Stand:** Konsolidierte Fassung vom 3. 6. 2022 (`02022R0868-20220603`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/Datenvermittlung.lean` (`theorem art12_a_vs_erwg33_divergenz`, `theorem art12_a_strukturelle_trennung_zwingend`)
- **Externe Belege:** DGA ErwG 33 (`32022R0868`: *„Jedoch sollten die Anbieter von Datenvermittlungsdiensten die von den Dateninhabern bereitgestellten Daten zur Verbesserung ihrer Datenvermittlungsdienste verwenden können.“*, ebenso EN); EuGH, Urteil vom 19. 11. 1998, *Nilsson u. a.*, Rs. C-162/97, ECLI:EU:C:1998:554, Rn. 54 (Erwägungsgründe können nicht vom klaren Wortlaut des verfügenden Teils abweichen).
- **Sachverhalt & Auslösefall (AK-3):** Art. 12 Buchst. a bestimmt im verfügenden Text streng und ausnahmslos: „Der Anbieter von Datenvermittlungsdiensten verwendet die Daten, für die er Datenvermittlungsdienste erbringt, für keine anderen Zwecke, als sie den Datennutzern zur Verfügung zu stellen, und stellt die Datenvermittlungsdienste über eine gesonderte juristische Person bereit;“. Demgegenüber eröffnet ErwG 33 (`32022R0868`) den Anbietern ausdrücklich, die bereitgestellten Daten *zur Verbesserung ihrer Datenvermittlungsdienste* nutzen zu dürfen (während Art. 12 Buchst. c lediglich Metadaten für die Dienstentwicklung zulässt). Nutzt ein Vermittlungsdienst die Inhaltsdaten ausschließlich zur Verbesserung seines Vermittlungsdienstes, untersagt dies der strenge Normwortlaut (`.nein`), während ErwG 33 dies zulässt (`.ja`, `art12_a_vs_erwg33_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein direkter Spannungs- und Auslegungskonflikt zwischen dem strengen Verbot im Artikeltext und der Ausnahme in ErwG 33 (`U`). Die Wirkung ist `W2`, weil nach gefestigter EuGH-Rechtsprechung der eindeutige Wortlaut des verfügenden Teils Vorrang behält und strukturelle Trennung nach Satz 2 zwingend bleibt (`art12_a_strukturelle_trennung_zwingend`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach EuGH *Nilsson u. a.* (Rs. C-162/97, Rn. 54) entfalten Erwägungsgründe keine eigene Rechtsverbindlichkeit gegen den Wortlaut des verfügenden Teils — die strenge Lesart (`wortlautOperativStrikt`) ist daher der unionsrechtliche Standard, während Metadaten (Art. 12 Buchst. c) sowie eingewilligte Hilfswerkzeuge (Art. 12 Buchst. e) ausdrücklich geregelte gesetzliche Öffnungen darstellen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell bildet beide Lesarten über `LesartArt12BuchstA` explizit ab (`.wortlautOperativStrikt` als Standard vs. `.erwg33DienstverbesserungErlaubt`) und beweist exakt das Auseinanderfallen bei Eigenverwendung von Inhaltsdaten zur Dienstverbesserung (`art12_a_vs_erwg33_divergenz`).

---

<a id="eu-bef-044"></a>
### EU-BEF-044 — Sinnverkehrte deutsche Negation in Art. 31 Abs. 4 („nicht erfüllt“) vs. EN/FR („are met“ / „sont réunies“)

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`)
- **Normstelle:** Art. 31 Abs. 4
- **Fassung / Stand:** Konsolidierte Fassung vom 3. 6. 2022 (`02022R0868-20220603`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/DatenaltruismusUndDrittlaender.lean` (`theorem art31_4_de_vs_enfr_negationsumkehr`, `theorem art31_4_wortlaut_de_widerspruch_zu_abs3`)
- **Externe Belege:** Englische und französische Fassung der VO (EU) 2022/868 (`32022R0868` EN: *„If the conditions laid down in paragraph 2 or 3 are met“*, FR: *„Si les conditions énoncées au paragraphe 2 ou 3 sont réunies“*); Data Act VO (EU) 2023/2854 Art. 32 Abs. 4 DE („Sind die Voraussetzungen nach Absatz 2 oder Absatz 3 erfüllt“); EuGH, Urteil vom 7. 12. 1995, *Rockfon*, Rs. C-449/93, ECLI:EU:C:1995:420, Rn. 28 (einheitliche Auslegung aller Sprachfassungen); Berichtigung ABl. L 90204 vom 21. 12. 2023 hat Art. 31 Abs. 4 nicht korrigiert.
- **Sachverhalt & Auslösefall (AK-3):** Art. 31 Abs. 4 Satz 1 lautet im konsolidierten deutschen Text wörtlich: „Sind die in Absatz 2 oder 3 festgelegten Bedingungen nicht erfüllt, so überträgt die öffentliche Stelle, die natürliche oder juristische Person, der das Recht auf Weiterverwendung von Daten nach Kapitel II gewährt wurde, der Anbieter von Datenvermittlungsdiensten oder die anerkannte datenaltruistische Organisation aufgrund einer vertretbaren Auslegung des Ersuchens nur die auf das Ersuchen hin zulässige Mindestmenge an Daten.“ Das eingefügte *„nicht“* kehrt die Rechtsfolge gegenüber den englischen (*„are met“*) und französischen (*„sont réunies“*) Sprachfassungen sowie dem parallel formulierten Art. 32 Abs. 4 Data Act ins Gegenteil um (`art31_4_de_vs_enfr_negationsumkehr`): Werden die Schutzbedingungen des Art. 31 Abs. 2–3 nicht erfüllt, ordnet der isolierte deutsche Satz eine Mindestübertragung an und widerspricht zugleich Art. 31 Abs. 3 DE (`„nur dann“`, `art31_4_wortlaut_de_widerspruch_zu_abs3`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein sinnverkehrender deutscher Übersetzungsfehler im konsolidierten Rechtstext (`S`), den auch die Berichtigung L 90204/2023 nicht behoben hat. Die Wirkung ist `W2`: Nach gefestigter EuGH-Rechtsprechung zur einheitlichen Auslegung divergierender Sprachfassungen (*Rockfon*) ist die Norm unionsrechtlich wie EN/FR („erfüllt“) anzuwenden, sodass die bloß deutsche Textverwirrung keine `W3`-Schutzlücke öffnet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigter Übersetzungsfehler; Gegenregel sind das unionsrechtliche Gebot einheitlicher Auslegung aller gleichverbindlichen Sprachfassungen (EuGH C-449/93 *Rockfon*, Rn. 28), Art. 31 Abs. 3 („nur dann, wenn“) sowie der gleichlaufende Wortlaut von Art. 32 Abs. 4 Data Act.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell kennzeichnet den deutschen Textwortlaut über `LesartArt31Abs4.wortlautDE_Textbefund` ausdrücklich als bloßen *Textbefund* (nicht als gleichwertige vertretbare Rechtsauslegung neben `.geltendesUnionsrechtEnFr`), beweist die Umkehrung (`art31_4_de_vs_enfr_negationsumkehr`) sowie ausdrücklich den Normwiderspruch zu Art. 31 Abs. 3 bei fehlenden Kriterien a–c (`art31_4_wortlaut_de_widerspruch_zu_abs3`).

---

<a id="eu-bef-045"></a>
### EU-BEF-045 — Sanktionskatalog des Art. 34 Abs. 1 erfasst Kapitel-II-Pflichten öffentlicher Stellen (Art. 4–6, 9) nicht

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`)
- **Normstelle:** Art. 34 Abs. 1 i.V.m. Art. 4, 5, 6, 9 und 31
- **Fassung / Stand:** Konsolidierte Fassung vom 3. 6. 2022 (`02022R0868-20220603`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/DatenaltruismusUndDrittlaender.lean` (`theorem art34_1_sanktionskatalog_luecke`), `EuLawLean/DGA/OeffentlicheDaten.lean` (`theorem art9_2_rechtsbehelf_bindende_entscheidung`)
- **Externe Belege:** DGA ErwG 55 (`32022R0868`); ergänzend zu Art. 19 Abs. 7: Art. 24 Abs. 3–5 DGA (Widerruf der Eintragung/Label-Entzug bei Verstoß gegen Art. 19 Abs. 7 über allgemeine Verweis- bzw. Überwachungsregeln).
- **Sachverhalt & Auslösefall (AK-3):** Art. 34 Abs. 1 benennt abschließend fünf unionsrechtlich zu sanktionierende Pflichtenkreise: „bei Verstößen gegen die für die Übertragung nicht personenbezogener Daten in Drittländer gemäß Artikel 5 Absatz 14 und Artikel 31 geltenden Verpflichtungen, die nach Artikel 11 für Anbieter von Datenvermittlungsdiensten geltende Mitteilungspflicht, die gemäß Artikel 12 für die Erbringung von Datenvermittlungsdiensten geltenden Bedingungen und die gemäß den Artikeln 18, 20, 21 und 22 für die Eintragung als anerkannte datenaltruistische Organisation geltenden Bedingungen“. Die Pflichten öffentlicher Stellen aus Kapitel II — Verbot von Ausschließlichkeitsvereinbarungen (Art. 4), Bedingungen der Weiterverwendung (Art. 5 Abs. 1–10), Gebührenobergrenzen (Art. 6) sowie Bearbeitungsfristen (Art. 9 Abs. 1) — fallen aus diesem Sanktionskatalog heraus (`art34_1_sanktionskatalog_luecke`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Ausklammerung innerstaatlicher Behördenpflichten aus dem Sanktionszwang des Art. 34 Abs. 1 (`L`). Die Wirkung bleibt `W2`, weil Drittlandsverstöße auch öffentlicher Stellen über Art. 31 sanktioniert sind und Art. 9 Abs. 2 einen bindenden verwaltungs- oder gerichtsförmigen Rechtsbehelf eröffnet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gesetzgebungsentscheidung (Behördenpflichten werden verwaltungsrechtlich über Rechtsbehelfe statt durch Bußgelder gegen den Staat durchgesetzt). Wichtige Gegenregeln: (1) **Art. 9 Abs. 2** sichert jeder direkt betroffenen Person einen bindenden Rechtsbehelf gegen Entscheidungen nach Abs. 1 (`art9_2_rechtsbehelf_bindende_entscheidung`); (2) Verstöße gegen **Art. 31** (Drittlandsübertragung) erfassen auch öffentliche Stellen ausdrücklich über Art. 34 Abs. 1; (3) die im Text von Art. 34 Abs. 1 nicht einzeln aufgezählte Transparenzpflicht des Art. 19 Abs. 7 ist ausdrücklich *keine* Lücke, weil **Art. 24 Abs. 3–5** Entzug und Registerstreichung regeln.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art34_1_sanktionskatalog_luecke` grenzt im gesamten Katalog des Art. 34 Abs. 1 exakt die 5 sanktionspflichtigen Normgruppen (`true`) von den 4 ausgeklammerten Kapitel-II-Tatbeständen (`false`: Art. 4, Art. 5 Abs. 1–10, Art. 6, Art. 9) ab; ergänzend belegt `art9_2_rechtsbehelf_bindende_entscheidung` den Gegenmechanismus.

---

<a id="eu-bef-046"></a>
### EU-BEF-046 — Asymmetrie bei Drittlandszugriffen zwischen DGA Art. 31 und Data Act Art. 32 (Konsultation, 1-Monats-Frist, Unterrichtung)

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`) & Data Act (`02023R2854-20231222`)
- **Normstelle:** DGA Art. 31 Abs. 3 und 5; Data Act Art. 32 Abs. 3 UAbs. 2–3, Abs. 5
- **Fassung / Stand:** DGA (`02022R0868-20220603`) & Data Act (`02023R2854-20231222`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/DatenaltruismusUndDrittlaender.lean` (`theorem art31_5_asymmetrie_verwaltungsbehoerde_vs_gericht`, `theorem bruecke_art31_dga_vs_art32_data_act_konsultation_und_1_monat`, `theorem data_act_art32_ablehnungsrecht_erfordert_kollisionsrisiko`)
- **Externe Belege:** VO (EU) 2023/2854 (Data Act) Art. 32 Abs. 3 UAbs. 2–3 (fakultative Konsultation nationaler Stellen mit Ablehnungsrecht bei ausbleibender Stellungnahme innerhalb eines Monats; Leitlinien des Europäischen Dateninnovationsrats) sowie Abs. 5 (Unterrichtungspflicht auch bei Gerichtsentscheidungen); ergänzend [EU-BEF-047](#eu-bef-047).
- **Sachverhalt & Auslösefall (AK-3):** Gegenüber dem jüngeren Parallelregime des Art. 32 Data Act weist Art. 31 DGA zwei materielle und verfahrensrechtliche Brüche auf: (1) Bei Drittlandsersuchen ohne völkerrechtliches Abkommen kennt **Art. 32 Abs. 3 UAbs. 2 Data Act** ausdrücklich eine fakultative Konsultation der zuständigen nationalen Behörde samt eigenem Ablehnungsrecht des Anbieters nach ergebnislosem Ablauf von **1 Monat**, während **Art. 31 Abs. 3 DGA** weder Behördenkonsultation noch Monatsfrist vorsieht (`bruecke_art31_dga_vs_art32_data_act_konsultation_und_1_monat`); (2) **Art. 31 Abs. 5 DGA** verpflichtet zur Vorab-Unterrichtung des Dateninhabers ausschließlich bei Ersuchen einer *Verwaltungsbehörde eines Drittlands*, klammert Drittlands*gerichte* nach Abs. 2–3 also aus, während **Art. 32 Abs. 5 Data Act** generell Anfragen von „einer Behörde eines Drittlands“ gegenüber dem *Kunden* erfasst (`art31_5_asymmetrie_verwaltungsbehoerde_vs_gericht`).
- **Wirkung & Begründung (AK-2):** Ursache ist die inkohärente Fortentwicklung zwischen DGA (2022) und Data Act (2023) im Bereich internationaler Datenherausgabe (`K`). Die Wirkung ist `W2`, da die Schutzmechanismen der Art. 31 Abs. 2–3 DGA gleichwohl greifen und bei kumulativer Eröffnung beider Verordnungen die strengeren bzw. weitergehenden Data-Act-Instrumente hinzutreten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste sektoral-zeitliche Weiterentwicklung im Data Act. Ist ein DGA-Adressat (etwa ein Datenvermittlungsdienst oder eine weiterverwendende Stelle) zugleich Anbieter von Datenverarbeitungsdiensten im Sinne des Data Act, gilt **Art. 32 Data Act kumulativ** (die strengeren Anforderungen gehen faktisch vor). Zudem erfordert das Ablehnungsrecht nach Art. 32 Abs. 3 UAbs. 2 Data Act selbst ein vorliegendes Kollisionsrisiko (`data_act_art32_ablehnungsrecht_erfordert_kollisionsrisiko`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt gezielt die verfahrensrechtliche Lücke bei Gerichtsentscheidungen unter Art. 31 Abs. 5 (`art31_5_asymmetrie_verwaltungsbehoerde_vs_gericht`), den Mechanismus der 1-Monats-Konsultation unter Data Act Art. 32 (`bruecke_art31_dga_vs_art32_data_act_konsultation_und_1_monat`) sowie die Kollisionsvoraussetzung für das Ablehnungsrecht (`data_act_art32_ablehnungsrecht_erfordert_kollisionsrisiko`).

---

<a id="eu-bef-047"></a>
### EU-BEF-047 — Sprachfassungsabweichung bei Drittlandszugriffen: DE verlangt sichere Kollision, EN/FR bereits ein Kollisionsrisiko

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`) & Data Act (`02023R2854-20231222`)
- **Normstelle:** DGA Art. 31 Abs. 3; Data Act Art. 32 Abs. 3
- **Fassung / Stand:** DGA (`02022R0868-20220603`) & Data Act (`02023R2854-20231222`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02022R0868-20220603.txt` (Art. 31 Abs. 3), `sources/extracts/02023R2854-20231222.txt` (Art. 32 Abs. 3)
- **Externe Belege:** Englische und französische Fassung der VO (EU) 2022/868 (`32022R0868` EN Art. 31 Abs. 3: *„would risk putting the addressee in conflict“*, FR: *„risque de mettre le destinataire en conflit“*; sowie Art. 31 Abs. 1 FR *„risque d'être en conflit“*) sowie englische Fassung des Data Act VO (EU) 2023/2854 (`32023R2854` EN Art. 32 Abs. 3: *„would risk putting the addressee in conflict“*); zur weiteren Asymmetrie vgl. [EU-BEF-046](#eu-bef-046).
- **Sachverhalt & Auslösefall (AK-3):** Sowohl **DGA Art. 31 Abs. 3** („und die Befolgung einer solchen Entscheidung den Adressaten in Widerspruch zum Unionsrecht oder zum nationalen Recht des betreffenden Mitgliedstaats bringen würde,“) als auch **Data Act Art. 32 Abs. 3** („und der Adressat eines solchen Urteils oder einer solchen Entscheidung im Falle der Folgeleistung gegen das Unionsrecht oder das nationale Recht des betreffenden Mitgliedstaats verstoßen würde,“) lösen die dreistufige gerichtliche Drittlands-Schutzprüfung (`Buchst. a–c`) in der deutschen Fassung erst bei einem sicher feststehenden Rechtsverstoß bzw. Widerspruch (*„bringen würde“* / *„verstoßen würde“*) aus. Demgegenüber lassen die englischen und französischen Fassungen in beiden Verordnungen bereits das **Risiko** eines solchen Konflikts (*„would risk putting“* / *„risque de mettre“*) genügen. Bei typischen unklaren extraterritorialen Herausgabeverlangen (etwa US-CLOUD-Act-Fällen mit bloßem Kollisionsrisiko) greift der Schutz nach dem engen deutschen Textwortlaut nicht, nach EN/FR hingegen voll.
- **Wirkung & Begründung (AK-2):** Ursache ist eine gleichgerichtete mehrsprachige Übersetzungsabweichung in beiden europäischen Datenrechtsakten (`S`). Die Wirkung ist `W2`, da bei unionsrechtlich gebotener einheitlicher Auslegung aller Amtssprachen das Risiko-Kriterium nach EN/FR maßgeblich bleibt, der bloße deutsche Normtext aber eine gefährliche Textfalle für Adressaten ohne Sprachvergleich bildet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte deutsche Verengung; nach ständiger EuGH-Rechtsprechung zur einheitlichen Auslegung (z. B. *Rockfon*, Rs. C-449/93, Rn. 28) sprechen Systematik, Schutzzweck (Effektivität des Drittlandsschutzschirms gegen Umgehungen) sowie EN/FR eindeutig für das Eingreifen von Art. 31 Abs. 3 DGA und Art. 32 Abs. 3 Data Act bereits bei einem Kollisionsrisiko (vgl. zudem Abs. 2 beider Vorschriften, der fehlende völkerrechtliche Abkommen grundsätzlich sperrt).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter rechtsaktübergreifender Sprachbefund (`B2`) aus beiden deutschen Extrakten gegen die EN-/FR-Fassungen; in der DGA-Formalisierung ist die Schwellenspaltung bereits als `LesartKollisionsschwelle` durch `EuLawLean/DGA/DatenaltruismusUndDrittlaender.lean` (`theorem art31_3_kollisionsrisiko_divergenz`) formal bewiesen.

---

<a id="eu-bef-048"></a>
### EU-BEF-048 — Fehlende ausdrückliche Beweislastregelung für die „nur geringfügige“ Beeinträchtigung bei einseitigen Vertragsänderungen (Art. 19 Abs. 2)

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`)
- **Normstelle:** Art. 19 Abs. 2 i.V.m. Art. 14 Abs. 6 Satz 2
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 5. 2019 (`02019L0770-20190522`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DigitaleInhalte/BeendigungUndAenderung.lean` (`theorem art19_aenderung_30_tage_und_beibehaltung`)
- **Externe Belege:** Warenkauf-RL (EU) 2019/771 Art. 13 Abs. 5 Satz 2 (`02019L0771-20260731`); für EECC-Paketverträge nach Art. 3 Abs. 6 UAbs. 2 greift statt Art. 19 DIRL der Änderungsschutz nach Art. 105 Abs. 4 i.V.m. Art. 107 Abs. 1 RL (EU) 2018/1972.
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 19 Abs. 2 Satz 1 DIRL gilt: „Der Verbraucher ist berechtigt, den Vertrag zu beenden, falls durch die Änderung der Zugang des Verbrauchers zu den digitalen Inhalten oder digitalen Dienstleistungen oder deren Nutzung durch den Verbraucher beeinträchtigt wird, es sei denn, diese Beeinträchtigung ist nur geringfügig.“ Anders als bei vertragswidrigen digitalen Inhalten in Art. 14 Abs. 6 Satz 2 („Der Unternehmer trägt die Beweislast dafür, dass die Vertragswidrigkeit geringfügig ist.“) enthält Art. 19 Abs. 2 jedoch keine ausdrückliche Zuweisung der Beweislast für das Negativmerkmal der nur geringfügigen Beeinträchtigung (`art19_aenderung_30_tage_und_beibehaltung`: bei ungeklärter Geringfügigkeit weichen Wortlautlesart `.offen` und Analogie zu Art. 14 Abs. 6 `.ja` auseinander).
- **Wirkung & Begründung (AK-2):** Ursache ist eine punktuelle Regelungsoffenheit im Beweisrecht des Änderungsregimes (`U`). Die Wirkung ist `W2`, weil Struktur und Formulierung („es sei denn, diese Beeinträchtigung ist nur geringfügig“) zwar deutlich für eine Beweislast des Unternehmers sprechen, ohne ausdrückliche Anordnung im Richtlinientext aber ein Rest an Umsetzungs- und Auslegungsrisiko im nationalen Prozessrecht verbleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ausnahmen („es sei denn, …“) belasten im Unionsprivatrecht regelmäßig denjenigen, der sich auf die Ausnahmeregelung beruft — gestützt durch die ausdrücklichen Parallelvorschriften in Art. 14 Abs. 6 Satz 2 DIRL und Art. 13 Abs. 5 Satz 2 WKRL sowie die Informations- und Schutzsystematik des Art. 19 Abs. 1 und 4 (unveränderte Beibehaltungsmöglichkeit ohne Zusatzkosten).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt den Unterschied zwischen `.wortlautOhneBeweislastregelOffen` (`offen` bei `beeintraechtigungNurGeringfuegig := none`) und `.analogArt14Abs6UnternehmerBeweislast` (`ja`), ohne außerhalb der Änderungsbeendigung stehende Wertungen hineinzulesen (`art19_aenderung_30_tage_und_beibehaltung`).

---

<a id="eu-bef-049"></a>
### EU-BEF-049 — Gespaltene „ausschließlich“-Ausnahme für personenbezogene Daten zwischen allgemeiner Dienstleistung (Art. 3 Abs. 1 UAbs. 2) und FOSS (Art. 3 Abs. 5 Buchst. f)

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`)
- **Normstelle:** Art. 3 Abs. 1 UAbs. 2 vs. Art. 3 Abs. 5 Buchst. f i.V.m. ErwG 32
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 5. 2019 (`02019L0770-20190522`) & Erstfassung (`32019L0770` für ErwG 32 Satz 1), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DigitaleInhalte/GeltungUndBereitstellung.lean` (`theorem art3_1_gegenleistung_und_datenausnahmen`, `theorem art3_5_alle_acht_bereichsausnahmen_und_foss`)
- **Sachverhalt & Auslösefall (AK-3):** Beide Daten-Rückausnahmen verlangen strenge Zweckbindung („ausschließlich“), ziehen den zulässigen Zweckkatalog aber verschieden weit: Während Art. 3 Abs. 1 UAbs. 2 Verträge erfasst, außer „in Fällen, in denen die vom Verbraucher bereitgestellten personenbezogenen Daten durch den Unternehmer ausschließlich zur Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen im Einklang mit dieser Richtlinie oder zur Erfüllung von vom Unternehmer einzuhaltenden rechtlichen Anforderungen verarbeitet werden“, stellt Art. 3 Abs. 5 Buchst. f für „Software, die der Unternehmer im Rahmen einer freien und quelloffenen Lizenz anbietet“, zusätzlich auf die Verarbeitung „ausschließlich zur Verbesserung der Sicherheit, der Kompatibilität oder der Interoperabilität dieser speziellen Software“ ab (`art3_5_alle_acht_bereichsausnahmen_und_foss`, `art3_1_gegenleistung_und_datenausnahmen`). Erhebt der Open-Source-Anbieter Daten zugleich zur Erfüllung der eigenen Vertragserfüllungspflicht (oder rechtlicher Anforderungen nach Art. 3 Abs. 1 UAbs. 2) außerhalb von Sicherheit/Kompatibilität/Interoperabilität — bzw. betreibt ein FOSS-Anbieter Sicherheitsverarbeitung neben den Art.-3-Abs.-1-Zwecken — greifen die beiden Ausnahmeregime unterschiedlich ineinander.
- **Wirkung & Begründung (AK-2):** Ursache ist eine uneinheitliche Fassung der strikten „ausschließlich“-Zweckbindung (`U`) zwischen allgemeiner Datenbezahlungs-Ausnahme und FOSS-Bereichsausnahme. Die Wirkung ist `W2`: Wegen „ausschließlich“ genügt jede Zweckbeimischung (z. B. Profilbildung oder allgemeine Produktanalyse), um den Anwendungsbereich vollständig zu eröffnen; offen ist lediglich die Behandlung zulässiger Sicherheits- und Rechtskonformitätsverarbeitung an der Schnittstelle beider Ausnahmen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Privilegierung von „Freie und quelloffene Software“ (ErwG 32 nach Berichtigung L 305/62); zugleich greift eine Sicherheitsverarbeitung bei FOSS-Aktualisierungen nach Art. 8 Abs. 2 funktional auch als Bereitstellung „im Einklang mit dieser Richtlinie“ i.S.v. Art. 3 Abs. 1 UAbs. 2. In jedem Fall bleiben die datenschutzrechtlichen Anforderungen der DSGVO (Art. 3 Abs. 8) unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt sowohl die strenge „ausschließlich“-Schwelle in Art. 3 Abs. 1 UAbs. 2 (`art3_1_gegenleistung_und_datenausnahmen`) als auch die eigenständige FOSS-Ausnahme nach Art. 3 Abs. 5 Buchst. f (`art3_5_alle_acht_bereichsausnahmen_und_foss`) sauber getrennt auf Basis des berichtigten Normtexts (`02019L0770-20190522`).

---

<a id="eu-bef-050"></a>
### EU-BEF-050 — 1-Cent-Schwellenklippe zwischen reiner Datenhingabe (Beendigung auch bei geringfügiger Vertragswidrigkeit) und Hybridverträgen

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`)
- **Normstelle:** Art. 14 Abs. 4–6 i.V.m. ErwG 67
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 5. 2019 (`02019L0770-20190522`) & Erstfassung ABl. L 136/1 (`32019L0770` für ErwG 67), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DigitaleInhalte/HaftungUndAbhilfen.lean` (`theorem art14_5_keine_preisminderung_bei_reiner_datenbezahlung`, `theorem art14_6_beendigung_trotz_geringfuegigkeit_bei_reiner_datenbezahlung`, `theorem art14_6_hybrid_geringfuegigkeitssperre_ab_1_cent`, `theorem art14_stufensystem_daten_und_hybrid_asymmetrie`)
- **Sachverhalt & Auslösefall (AK-3):** Bei digitalen Inhalten oder Dienstleistungen ohne Preiszahlung (reine Bereitstellung personenbezogener Daten nach Art. 3 Abs. 1 UAbs. 2) steht dem Verbraucher nach Art. 14 Abs. 4–5 keine Preisminderung zu, dafür aber ausdrücklich auch bei geringfügiger Vertragswidrigkeit ein sofortiges Vertragsbeendigungsrecht nach Art. 14 Abs. 6 (`art14_6_beendigung_trotz_geringfuegigkeit_bei_reiner_datenbezahlung`). Sobald neben der Datenbereitstellung ein beliebiger Geldpreis ab `1 Cent` vereinbart ist (Hybridvertrag nach ErwG 67 Satz 3–4), greift sowohl Preisminderung als auch umgekehrt die volle Geringfügigkeitssperre des Art. 14 Abs. 6 Satz 1: „Wurden die digitalen Inhalte oder digitalen Dienstleistungen gegen Zahlung eines Preises bereitgestellt, so ist der Verbraucher nur dann berechtigt, den Vertrag zu beenden, wenn die Vertragswidrigkeit nicht geringfügig ist.“ (`art14_6_hybrid_geringfuegigkeitssperre_ab_1_cent`, `art14_stufensystem_daten_und_hybrid_asymmetrie`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste binäre Preiszahlungs-Schwelle ohne Geringfügigkeitsabstufung (`G`). Die Wirkung ist `W2` (kein `W3`): Wie ErwG 67 Satz 2 begründet, dient der Wegfall der Geringfügigkeitssperre bei reiner Datenbezahlung als Ausgleich für die fehlende Preisminderung; bei Hybridverträgen bleiben dem Verbraucher Herstellung des vertragsgemäßen Zustands, Preisminderung sowie die datenschutzrechtlichen Widerrufs- und Widerspruchsrechte (Art. 7 Abs. 3, Art. 21 DSGVO), und nach Art. 14 Abs. 6 Satz 2 gilt: „Der Unternehmer trägt die Beweislast dafür, dass die Vertragswidrigkeit geringfügig ist.“
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abgrenzung in Art. 14 Abs. 5–6 und ErwG 67 Satz 2–4 („Insbesondere sollte der Verbraucher, sofern alle anderen Bedingungen erfüllt sind, Anspruch auf Herstellung des vertragsgemäßen Zustands der digitalen Inhalte oder digitalen Dienstleistungen, eine Minderung des für die digitalen Inhalte oder digitalen Dienstleistungen gezahlten Preises oder die Beendigung des Vertrags haben“). Die 1-Cent-Kante erzeugt rechtssystematisch ein scharfes Umschalten der Beendigungshürde, wird materiell aber durch Preisminderung, DSGVO-Rechte und die Unternehmer-Beweislast abgefedert.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die exakte `0`-Cent-vs.-`≥ 1`-Cent-Grenze in Art. 14 Abs. 5–6 und ErwG 67 Satz 4 ohne nichttextliche Billigkeitslesarten ab (`art14_6_hybrid_geringfuegigkeitssperre_ab_1_cent`).

---

<a id="eu-bef-051"></a>
### EU-BEF-051 — Dual-Use-Verbraucheröffnung in DIRL ErwG 17 („freistehen“) vs. VRRL ErwG 17 („sollte … betrachtet werden“)

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) & Verbraucherrechte-RL (`32011L0083`)
- **Normstelle:** Art. 2 Nr. 6 i.V.m. ErwG 17 (DIRL) vs. Art. 2 Nr. 1 i.V.m. ErwG 17 (VRRL)
- **Fassung / Stand:** DIRL konsolidiert 22. 5. 2019 (`02019L0770-20190522`, `32019L0770` ErwG 17) & VRRL (`32011L0083` ErwG 17), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DigitaleInhalte/GeltungUndBereitstellung.lean` (`theorem art2_verbraucher_dual_use_und_unternehmer`), `EuLawLean/Verbraucherrechte/GeltungUndInformation.lean` (`theorem art2_verbraucher_und_dual_use_lesarten`)
- **Externe Belege:** Warenkauf-RL (EU) 2019/771 ErwG 22 (`32019L0771`, ABl. L 136/28 — wortgleiche mitgliedstaatliche Öffnungsformel wie DIRL ErwG 17); EuGH, Urteil vom 8. 6. 2023, *YYY.*, Rs. C-570/21, ECLI:EU:C:2023:456; Abgrenzung zur Zuständigkeitslinie (*Gruber*): [EU-BEF-205](#eu-bef-205).
- **Sachverhalt & Auslösefall (AK-3):** Bei Verträgen mit doppeltem Zweck („Dual Use“), bei denen der gewerbliche Zweck nicht überwiegt, eröffnet ErwG 17 der Digitale-Inhalte-RL den Mitgliedstaaten ausdrücklich ein Regelungsermessen: „Jedoch sollte es den Mitgliedstaaten in dem Fall, dass der Vertrag teilweise für gewerbliche und teilweise für nichtgewerbliche Zwecke geschlossen wird (Verträge mit doppeltem Zweck) und der gewerbliche Zweck im Gesamtzusammenhang des Vertrags nicht überwiegend ist, nach wie vor freistehen, festzulegen, ob und unter welchen Bedingungen diese Person auch als Verbraucher betrachtet werden sollte.“ Dagegen formuliert ErwG 17 der Verbraucherrechte-RL eine unmittelbare Anwendungsleitlinie („so sollte diese Person auch als Verbraucher betrachtet werden“; vgl. [EU-BEF-205](#eu-bef-205)). Für einen identischen Vertrag mit nicht-überwiegendem beruflichem Nebenzweck hängt der DIRL-Schutz daher vom nationalen Umsetzungsrecht ab (`art2_verbraucher_dual_use_und_unternehmer`, `art2_verbraucher_und_dual_use_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Umsetzungsöffnung trotz allgemeiner Vollharmonisierung in Art. 4 DIRL (`U`), die innerhalb des Unionsverbraucherrechts zu einem gespaltenen Schutzniveau zwischen VRRL (ErwG 17 / *YYY*) und DIRL/WKRL (ErwG 17 DIRL bzw. ErwG 22 WKRL) führt. Die Wirkung ist `W2`, weil diese Regelungsspanne mitgliedstaatlicher Ausgestaltung bewusst überlassen wurde.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Erwägungsgrund-Differenzierung zwischen VRRL-Regelmaßstab (ErwG 17 VRRL) und fakultativer Erstreckung auf Verträge mit doppeltem Zweck in DIRL (ErwG 17) und WKRL (ErwG 22). Die prozessuale Parallelspannung zwischen *Gruber* (Brüssel Ia) und *YYY* (VRRL) dokumentiert gesondert [EU-BEF-205](#eu-bef-205).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das DIRL-Modell trennt rein private, rein gewerbliche und nicht überwiegend gewerbliche Verträge anhand mitgliedstaatlicher Erstreckung (`DualUseRegime`), ohne das ErwG-17-Ermessen stillschweigend in eine unionsweite Pflicht umzudeuten (`art2_verbraucher_dual_use_und_unternehmer`).

---

<a id="eu-bef-052"></a>
### EU-BEF-052 — Merkmalsbezogenes Opt-out von objektiven Sicherheits- und Funktionsaktualisierungen in DIRL (Art. 8 Abs. 5) und WKRL (Art. 7 Abs. 5)

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) & Warenkauf-RL (`02019L0771-20260731`)
- **Normstelle:** Art. 8 Abs. 2, 5 i.V.m. Art. 22 Abs. 1 (DIRL); Art. 7 Abs. 3, 5 i.V.m. Art. 21 Abs. 1 (WKRL)
- **Fassung / Stand:** DIRL konsolidiert 22. 5. 2019 (`02019L0770-20190522`, `32019L0770` ErwG 49) & WKRL konsolidiert 31. 7. 2026 (`02019L0771-20260731`), Stand 10. 12. 2026; Prüftermin: 11. 12. 2027 (Geltungsbeginn CRA VO (EU) 2024/2847)
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DigitaleInhalte/GeltungUndBereitstellung.lean` (`theorem art8_5_abweichung_erfasst_updates_aber_nicht_art7_oder_art9`, `theorem art6_bis_10_vertragsmaessigkeit_und_abweichung`), `EuLawLean/Warenkauf/GeltungUndVertragsmaessigkeit.lean` (`theorem art7_updates_und_abweichung_grenzen`, `theorem art7_5_wirksame_update_abweichung_ueberwindet_abs3`)
- **Externe Belege:** VO (EU) 2024/2847 (Cyber Resilience Act), Art. 13 Abs. 8 und Art. 71 Abs. 2 (öffentlich-rechtliche Herstellerpflicht zur Bereitstellung von Sicherheitsupdates ab dem 11. 12. 2027 für Produkte mit digitalen Elementen; nicht auf reine SaaS-Verträge ohne Produktanbindung anwendbar und kein individueller Verbraucher-Gewährleistungsanspruch).
- **Sachverhalt & Auslösefall (AK-3):** Sowohl Art. 8 Abs. 5 DIRL („Es liegt keine Vertragswidrigkeit im Sinne der Absätze 1 oder 2 vor, wenn der Verbraucher zum Zeitpunkt des Vertragsschlusses eigens darüber in Kenntnis gesetzt wurde, dass ein bestimmtes Merkmal der digitalen Inhalte oder digitalen Dienstleistungen von den in den Absätzen 1 und 2 vorgesehenen objektiven Anforderungen an die Vertragsmäßigkeit abweicht, und er bei Vertragsschluss diese Abweichung ausdrücklich und gesondert akzeptiert hat.“) als auch Art. 7 Abs. 5 WKRL („Es liegt keine Vertragswidrigkeit im Sinne der Absätze 1 oder 3 vor“) beziehen das vertragliche Abweichungsrecht ausdrücklich auf die objektiven Aktualisierungspflichten einschließlich Sicherheitsaktualisierungen (Art. 8 Abs. 2 DIRL bzw. Art. 7 Abs. 3 WKRL). Bei wirksamer merkmalsbezogener Vereinbarung überwindet das Opt-out die objektive Update-Pflicht trotz zwingenden Charakters (Art. 22 Abs. 1 DIRL / Art. 21 Abs. 1 WKRL; `art8_5_abweichung_erfasst_updates_aber_nicht_art7_oder_art9`, `art7_5_wirksame_update_abweichung_ueberwindet_abs3`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste vertragliche Öffnungsklausel gegen zwingende Update-Standards (`L`). Die Wirkung bleibt **`W2`** (kein `W3`), weil das Opt-out nicht einseitig durch bloße Klausel oder Datenfeld-Weglassung ausgelöst werden kann, sondern kumulativ voraussetzt: (1) Beschränkung auf „ein bestimmtes Merkmal“ (keine Pauschalbefreiung), (2) eigens erteilte Vorabinformation und (3) ausdrückliche, gesonderte Verbraucherzustimmung bei Vertragsschluss (ErwG 49 DIRL: „aktives und eindeutiges Verhalten“).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Flexibilitätsklausel beider Richtlinien (ErwG 49 DIRL). Gegenregeln: (1) Subjektive Vertragsmäßigkeitsabreden (Art. 7 DIRL / Art. 6 WKRL) und Integrations-/Montagepflichten (Art. 9 DIRL / Art. 8 WKRL) sowie andere nicht abbedungene objektive Merkmale bleiben voll geschuldet (`art8_5_abweichung_erfasst_updates_aber_nicht_art7_oder_art9`); (2) ab dem **11. 12. 2027** flankiert der CRA für Produkte mit digitalen Elementen öffentlich-rechtlich zwingende Sicherheitsupdates (allerdings nicht für reine SaaS-Dienste ohne Produktanbindung).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Beide Lean-Module modellieren Art. 8 Abs. 5 DIRL und Art. 7 Abs. 5 WKRL strikt merkmalsbezogen (`ObjektivesMerkmalArt8`, `ObjektivesMerkmalArt7`), sodass eine Update-Abweichung andere objektive Merkmale und Art. 7/9 DIRL bzw. Art. 6/8 WKRL unberührt lässt.

---

<a id="eu-bef-053"></a>
### EU-BEF-053 — Offene Beweislastverteilung bei unterlassener Aktualisierung nach einmaliger Bereitstellung (DIRL Art. 12 Abs. 2 vs. Art. 11 Abs. 2; parallel WKRL Art. 11)

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`, `32019L0770`) & Warenkauf-RL (`02019L0771-20260731`)
- **Normstelle:** Art. 12 Abs. 2 i.V.m. Art. 11 Abs. 2, Art. 8 Abs. 2 Buchst. b und ErwG 59 (DIRL); Art. 10 Abs. 1, Art. 11 Abs. 1–2 (WKRL)
- **Fassung / Stand:** DIRL konsolidiert 22. 5. 2019 (`02019L0770-20190522`, `32019L0770` ErwG 59) & WKRL konsolidiert 31. 7. 2026 (`02019L0771-20260731`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DigitaleInhalte/HaftungUndAbhilfen.lean` (`theorem art12_beweislast_grenzen_und_ausnahmen`), `EuLawLean/Warenkauf/HaftungUndBeweislast.lean` (`theorem art10_1_satz2_update_haftung_ueber_24_monate`, `theorem art11_beweislast_und_art12_ruege_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Bei einmaliger Bereitstellung haftet der Unternehmer nach Art. 11 Abs. 2 Satz 1 DIRL „unbeschadet des Artikels 8 Absatz 2 Buchstabe b für jede Vertragswidrigkeit im Sinne der Artikel 7, 8 und 9, die zum Zeitpunkt der Bereitstellung besteht“, sodass die Update-Pflicht über zwei Jahre hinaus fortgilt. Die korrespondierende Beweislastumkehr des Art. 12 Abs. 2 betrifft dagegen wörtlich nur den Zustand zum Bereitstellungszeitpunkt innerhalb eines Jahres: „trägt der Unternehmer bei einer Vertragswidrigkeit, die innerhalb eines Jahres nach Bereitstellung der digitalen Inhalte oder digitalen Dienstleistungen offenbar wird, die Beweislast dafür, dass die digitalen Inhalte oder digitalen Dienstleistungen zu dem Zeitpunkt der Bereitstellung in vertragsgemäßem Zustand waren.“ Wer bei einer späteren Update-Verletzung (insb. nach Monat 12 oder zur ordnungsgemäßen Bereitstellung/Information des Updates selbst) die Beweislast trägt, ist im verfügenden Text nicht ausdrücklich geregelt (`art12_beweislast_grenzen_und_ausnahmen`). Parallel strukturiert ist Art. 10 Abs. 1 Satz 2 i.V.m. Art. 11 Abs. 1–2 WKRL bei Waren mit digitalen Elementen (`art10_1_satz2_update_haftung_ueber_24_monate`, `art11_beweislast_und_art12_ruege_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine planoffene Regelungslücke bei zeitlich gestreckten Update-Pflichten im Einmalbereitschafts-Regime (`U`), kein textlicher Widerspruch zu Art. 12 Abs. 2. Die Wirkung ist `W2`, weil je nach Lesart (strikter Wortlaut ab Monat 13 vs. auf ErwG 59 gestützte Beweisnähe-Analogie analog Art. 12 Abs. 1 für die eigene Update-Erfüllungspflicht) unterschiedliche Beweisrisiken entstehen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 59 DIRL betont die überlegene technische Beurteilungsfähigkeit des Unternehmers („kann der Unternehmer wahrscheinlich besser als der Verbraucher beurteilen, warum digitale Inhalte oder digitale Dienstleistungen nicht bereitgestellt werden oder vertragswidrig sind“), was für eine Unternehmer-Beweislast hinsichtlich ordnungsgemäßer Update-Bereitstellung analog Art. 12 Abs. 1 spricht; andererseits knüpft Art. 12 Abs. 2/3 bei der einjährigen Vermutung bewusst nicht an ein fortlaufendes Leistungszeitfenster an.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt drei explizite Auslegungslesarten (`LesartUpdateBeweislast`: Rückfall Verbraucher ab Monat 13, Fortwirkung innerhalb der erwartbaren Update-Dauer, sowie eigenständige Unternehmer-Beweislast analog Art. 12 Abs. 1 für die Update-Erfüllung selbst) und stellt die Parallelstruktur zu WKRL Art. 10 Abs. 1 / Art. 11 heraus (`art12_beweislast_grenzen_und_ausnahmen`, `art10_1_satz2_update_haftung_ueber_24_monate`, `art11_beweislast_und_art12_ruege_grenzen`).

---

<a id="eu-bef-054"></a>
### EU-BEF-054 — Reine AdTech-/Online-Werbedienste sind mangels Kopplungsdienst nicht als Torwächter benennbar

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 2 Nr. 2 Buchst. j i.V.m. Art. 3 Abs. 1, 2, 8 und Art. 19
- **Fassung / Stand:** ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Grundbegriffe.lean` (`theorem werbedienst_allein_nicht_zentral`), `EuLawLean/DMA/Schwellenwerte.lean` (`theorem nur_werbedienst`), `EuLawLean/DMA/Benennung.lean` (`theorem beispiel_nur_werbedienst`)
- **Sachverhalt & Auslösefall (AK-3):** Ein reiner Online-Werbedienst (AdTech-Anbieter) mit mehr als 7,5 Mrd. EUR Unionsumsatz und mehr als 45 Mio. Nutzern, der keinen weiteren zentralen Plattformdienst nach Art. 2 Nr. 2 Buchst. a bis i erbringt, erfüllt bereits die Begriffsbestimmung des Art. 2 Nr. 2 Buchst. j nicht (Online-Werbedienste zählen nur, wenn sie „von einem Unternehmen, das einen der unter den Buchstaben a bis i genannten zentralen Plattformdienste bereitstellt, bereitgestellt werden“). Das Unternehmen kann weder über die quantitativen Schwellen (Art. 3 Abs. 2) noch über die qualitative Marktuntersuchung (Art. 3 Abs. 8) als Torwächter benannt werden.
- **Wirkung & Begründung (AK-2):** Ursache ist eine definitorische Durchgriffsgrenze (`L`). Die Wirkung ist `W2`, weil der Unionsgesetzgeber die akzessorische Anknüpfung in Art. 2 Nr. 2 Buchst. j bewusst als Anwendungsbereichsabgrenzung gegen nicht integrierte Werbedienste gewählt hat.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abgrenzung in Art. 2 Nr. 2 Buchst. j. Gegenregeln: (1) Das allgemeine EU-Wettbewerbsrecht (Art. 101, 102 AEUV) bleibt unberührt. (2) Art. 19 DMA ermächtigt die Kommission zu einer Marktuntersuchung, um zu prüfen, ob weitere Dienste des digitalen Sektors in die Liste des Art. 2 Nr. 2 aufgenommen werden sollten, und dem Parlament und dem Rat einen Gesetzgebungsvorschlag zur Änderung des DMA vorzulegen (Art. 19 Abs. 3 Buchst. a). Unmittelbar unter dem geltenden Art. 2 Nr. 2 existiert aber keine Auffangnorm.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Kopplungserfordernis steht wörtlich in Art. 2 Nr. 2 Buchst. j und wird im Lean-Modell exakt ohne Zusatzannahmen bewiesen.

---

<a id="eu-bef-055"></a>
### EU-BEF-055 — Syntaktische Mehrdeutigkeit bei der 3-Mitgliedstaaten-Schwelle in Art. 3 Abs. 2 Buchst. a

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

---

<a id="eu-bef-056"></a>
### EU-BEF-056 — Unklarer Fälligkeitsbeginn der Messenger-Interoperabilität (sofort vs. nach 6-Monats-Frist)

- **Rechtsakt / CELEX:** Gesetz über digitale Märkte / DMA (EU) 2022/1925 (`32022R1925`)
- **Normstelle:** Art. 7 Abs. 2 Buchst. a i.V.m. Art. 3 Abs. 10 und Art. 7 Abs. 4
- **Fassung / Stand:** ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DMA/Einzelpflichten.lean` (`theorem lesarten_art7a`, `theorem staffelung`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 7 Abs. 2 Buchst. a verlangt für grundlegende Messenger-Interoperabilität (Einzel-Textnachrichten und -Dateifreigabe) die Bereitstellung „im Anschluss an die Aufführung im Benennungsbeschluss nach Artikel 3 Absatz 9“, ohne eine ausdrückliche Monatszahl zu nennen (anders als Buchst. b: 2 Jahre, Buchst. c: 4 Jahre). Dagegen gewährt Art. 3 Abs. 10 Torwächtern allgemein 6 Monate nach Aufführung zur Einhaltung der Art. 5 bis 7, und Art. 7 Abs. 4 knüpft das Referenzangebot an eben diese Frist. Drei Monate nach Benennung (`⟨3, 0⟩`) gehen die Sofort-Lesart (`true`) und die 6-Monats-Lesart (`false`) auseinander (`lesarten_art7a`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine textliche Auslegungsmehrdeutigkeit im Fristbeginn (`U`). Die Wirkung ist `W2`, weil die Abweichung zeitlich auf das 6-Monats-Übergangsfenster nach Benennung begrenzt ist und von der systematischen Auslegung im Verhältnis zu Art. 3 Abs. 10 abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unklare redaktionelle Abstimmung zwischen Art. 7 Abs. 2 Buchst. a und der allgemeinen 6-Monats-Umsetzungsfrist des Art. 3 Abs. 10 (sowie Art. 7 Abs. 4). Zudem kann die Kommission nach Art. 7 Abs. 6 Fristen auf begründeten Antrag ausnahmsweise verlängern, und individuelle Anträge Dritter unterliegen nach Art. 7 Abs. 5 ohnehin einer 3-Monats-Frist.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell führt beide Lesarten über `LesartArt7a` (`sofort` vs. `nachArt3Abs10`) nebeneinander und beweist sowohl ihre Divergenz nach 3 Monaten als auch die allgemeine Friststaffelung (`staffelung`).

---

<a id="eu-bef-057"></a>
### EU-BEF-057 — Syntaktische Mehrdeutigkeit bei Zählung von 3 Nichteinhaltungsbeschlüssen über Dienste hinweg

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

---

<a id="eu-bef-058"></a>
### EU-BEF-058 — Kein harmonisierter EU-Bußgelddeckel für Finanzunternehmen in Art. 50 Abs. 3–4 (im Gegensatz zu Art. 35 Abs. 8)

- **Rechtsakt / CELEX:** DORA (`02022R2554-20221227`)
- **Normstelle:** Art. 50 Abs. 3–4 i.V.m. Art. 52 Abs. 1 und Art. 35 Abs. 8
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 12. 2022 (`02022R2554-20221227`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02022R2554-20221227.txt` (Art. 50 Abs. 3–4, Art. 52 Abs. 1 und Art. 35 Abs. 8)
- **Externe Belege:** Begleitrichtlinie (EU) 2022/2556 des Europäischen Parlaments und des Rates vom 14. Dezember 2022 zur Anpassung sektoraler Finanzmarktrichtlinien an DORA, ABl. L 333 vom 27. 12. 2022, S. 153, ELI `http://data.europa.eu/eli/dir/2022/2556/oj`; vergleichend DSGVO Art. 83, AI Act Art. 99 und CRA Art. 64.
- **Sachverhalt & Auslösefall (AK-3):** Während Art. 35 Abs. 8 für kritische IKT-Drittdienstleister eine unmittelbar bezifferte Tageszwangsgeldgrenze („bis zu 1 % des durchschnittlichen weltweiten Tagesumsatzes“) unmittelbar im Verordnungstext festlegt, enthalten Art. 50 und 51 für Finanzunternehmen weder einen unionsweit harmonisierten Euro-Bußgeldrahmen noch einen Umsatzprozentsatz. Art. 50 Abs. 3 Satz 1–2 überlässt die konkrete Ausgestaltung den Mitgliedstaaten („legen die Mitgliedstaaten angemessene verwaltungsrechtliche Sanktionen und Abhilfemaßnahmen für Verstöße gegen diese Verordnung fest“; „Diese Sanktionen und Maßnahmen müssen wirksam, verhältnismäßig und abschreckend sein.“), ergänzt um den Mindestkatalog in Art. 50 Abs. 4 Buchst. a–e (einschließlich „das Ergreifen jeder Art von Maßnahme, auch finanzieller Art“) und die Öffnung zugunsten nationaler Strafsanktionen in Art. 52 Abs. 1.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Verzicht auf unionsweite Bezifferung zugunsten nationaler Sanktionsumsetzung (`U`), obwohl DORA im Übrigen unmittelbar geltende Verordnung ist. Die Wirkung ist `W2`, weil dadurch Umsetzungsgefälle zwischen den Mitgliedstaaten möglich bleiben, ohne dass jedoch eine sanktionsfreie Lücke entsteht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Wichtige Gegenregeln verhindern jeden sanktionsfreien Raum: (1) **Art. 52 Abs. 1 ist kein allgemeiner „Sanktions-Opt-out“**, sondern gestattet den Verzicht auf verwaltungsrechtliche Sanktionen ausschließlich „für Verstöße, die nach ihrem nationalen Recht strafrechtlichen Sanktionen unterliegen“ (Doppelbestrafungsvermeidung); für nicht strafbewehrte Verstöße bleibt die volle Umsetzungspflicht nach Art. 50 Abs. 3 zwingend (`art50_abs3_und_art52_abs1_keine_sanktionsluecke` in `DrittparteienUndCTPP.lean`). (2) Die Vorgabe „wirksam, verhältnismäßig und abschreckend“ unterliegt der unionsrechtlichen Kontrolle durch Kommission und EuGH. (3) Flankierend koordiniert die DORA-Begleitrichtlinie (EU) 2022/2556 das sektorale Aufsichts- und Sanktionsrecht der Finanzmarktrichtlinien.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Register stützt diesen Systemvergleich auf `B2` gegen den amtlichen Text von Art. 50, 52 und 35 Abs. 8; da die konkrete Bußgeldhöhe aus nationalem Recht stammt, gibt das Lean-Modell hier bewusst keinen unionsweiten Deckel vor (`DrittparteienUndCTPP.lean`).

---

<a id="eu-bef-059"></a>
### EU-BEF-059 — Sprachfassungsdivergenz bei kleiner EbAV-Ausnahme (DE „weniger als 15“ vs. EN/FR/ErwG 39 „nicht mehr als 15“)

- **Rechtsakt / CELEX:** DORA (`02022R2554-20221227`, `32022R2554`)
- **Normstelle:** Art. 2 Abs. 3 Buchst. c i.V.m. ErwG 39
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 12. 2022 (`02022R2554-20221227`) & Erstfassung (`32022R2554`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DORA/GeltungUndVerhaeltnismaessigkeit.lean` (`theorem ebav_15_sprachfassungsdivergenz_art2_3_c`)
- **Externe Belege:** Englische Fassung von Art. 2 Abs. 3 Buchst. c VO (EU) 2022/2554 (*„not more than 15 members“*) und französische Fassung (*„ne comptent pas plus de quinze“*) aus CELLAR `32022R2554` (ELI `http://data.europa.eu/eli/reg/2022/2554/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Nach der deutschen Fassung des Art. 2 Abs. 3 Buchst. c gilt DORA nicht für „Einrichtungen der betrieblichen Altersversorgung, die Altersversorgungssysteme mit insgesamt weniger als 15 Versorgungsanwärtern betreiben“. Demgegenüber stellt der deutsche ErwG 39 (`32022R2554`) auf „Einrichtungen der betrieblichen Altersversorgung, die Altersversorgungssysteme mit insgesamt nicht mehr als 15 Versorgungsanwärtern betreiben“ ab — übereinstimmend mit den englischen und französischen Artikelfassungen. Bei exakt 15 Versorgungsanwärtern greift DORA nach dem deutschen Wortlaut (`.ja`), während EN, FR und ErwG 39 die Einrichtung noch ausnehmen (`.nein`) (`ebav_15_sprachfassungsdivergenz_art2_3_c`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine echte mehrsprachige Sprachfassungsabweichung im verbindlichen Artikeltext (`S`). Die Wirkung ist `W2`, weil ausschließlich der punktuelle Grenzfall von exakt 15 Versorgungsanwärtern betroffen ist und die einheitliche Unionsrechtsauslegung alle Sprachfassungen heranzieht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei Sprachdivergenzen gilt nach ständiger EuGH-Rechtsprechung die Notwendigkeit einer einheitlichen Auslegung anhand von Systematik und Zweck aller Sprachfassungen; hier stützen ErwG 39 sowie EN und FR den Einschluss des 15. Anwärters in die Bereichsausnahme (`≤ 15`). Ab 16 Versorgungsanwärtern greift DORA einheitlich (und bis 99 unter dem vereinfachten Rahmen nach Art. 16).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt beide Lesarten explizit über `LesartEbavSchwelle15` (`.wortlautDeWenigerAls15` vs. `.enFrUndErwg39NichtMehrAls15`) ohne verdeckte Voreinstellung und beweist die Punktdivergenz genau bei `15` sowie die Übereinstimmung bei `14` und `16` (`ebav_15_sprachfassungsdivergenz_art2_3_c`).

---

<a id="eu-bef-060"></a>
### EU-BEF-060 — CTPP-Zwangsgelder deckeln rechnerisch bei ≤ 0,504 % Jahresumsatz und erfassen keine inhaltlichen Empfehlungen (Buchst. d)

- **Rechtsakt / CELEX:** DORA (`02022R2554-20221227`, `32022R2554`)
- **Normstelle:** Art. 35 Abs. 6–8 i.V.m. Art. 35 Abs. 1 Buchst. d und Art. 42 Abs. 2, 6
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 12. 2022 (`02022R2554-20221227`) & Erstfassung (`32022R2554`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DORA/DrittparteienUndCTPP.lean` (`theorem ctpp_kein_zwangsgeld_fuer_inhaltliche_empfehlung_art35_abs1_d`, `theorem ctpp_zwangsgeld_grenzen_art35_abs6_bis_8`, `theorem ctpp_zwangsgeld_6_monate_hoechstens_184_36500_jahresumsatz`, `theorem art42_abs6_indirekte_kuendigung_voraussetzungen`)
- **Sachverhalt & Auslösefall (AK-3):** Gemäß Art. 35 Abs. 6 erlässt die federführende Überwachungsbehörde ein tägliches Zwangsgeld ausdrücklich nur „Bei vollständiger oder teilweiser Nichteinhaltung der Maßnahmen, die infolge der Ausübung der Befugnisse gemäß Absatz 1 Buchstaben a, b oder c zu ergreifen sind“ (Auskunft, Untersuchung/Inspektion, Abhilfebericht) — inhaltliche Empfehlungen nach **Art. 35 Abs. 1 Buchst. d** sind vom unmittelbaren Zwangsgeld ausgenommen (`ctpp_kein_zwangsgeld_fuer_inhaltliche_empfehlung_art35_abs1_d`). Zudem gilt das Zwangsgeld nach Art. 35 Abs. 7 „für höchstens sechs Monate nach Mitteilung der Entscheidung über die Verhängung eines Zwangsgelds an den kritischen IKT-Drittdienstleister“ und „beträgt bis zu 1 % des durchschnittlichen weltweiten Tagesumsatzes, den der kritische IKT-Drittdienstleister im vorangegangenen Geschäftsjahr erzielt hat“ (Art. 35 Abs. 8), was bei maximal 184 Kalendertagen eines regulären 365-Tage-Vorjahres rechnerisch höchstens `184/36500` (`≈ 0,504 %`) des weltweiten Vorjahresumsatzes ergibt (`ctpp_zwangsgeld_6_monate_hoechstens_184_36500_jahresumsatz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Durchsetzungsasymmetrie zwischen unmittelbaren Verfahrenszwangsmitteln gegen CTPP und mittelbarer Aufsicht über die Finanzunternehmen (`L`). Die Wirkung ist `W2`, weil ErwG 81 diese Beschränkung als bewusste gesetzgeberische Entscheidung bestätigt und Art. 42 Abs. 2, 4 und 6 einen abgestuften mittelbaren Durchsetzungsmechanismus bereithalten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gestaltung laut ErwG 81 (`32022R2554`): Die Zwangsgeldbefugnis soll CTPP gezielt „zur Einhaltung der in dieser Verordnung festgelegten Transparenz- und Zugangsverpflichtungen zu zwingen“. Bei Nichtbefolgung inhaltlicher Empfehlungen nach Art. 35 Abs. 1 Buchst. d greifen stattdessen die Begründungs- und Unterrichtungspflicht (Art. 42 Abs. 1), die öffentliche Bekanntmachung nach Art. 42 Abs. 2 sowie nach 60-Tage-Vorankündigung die Befugnis nationaler Behörden, den beaufsichtigten **Finanzunternehmen** als letztes Mittel die Aussetzung oder Kündigung der CTPP-Verträge anzuordnen (Art. 42 Abs. 4, 6; `art42_abs6_indirekte_kuendigung_voraussetzungen`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `ctpp_zwangsgeld_6_monate_hoechstens_184_36500_jahresumsatz` macht die beiden Rechenannahmen explizit: nicht-inklusive Zählung von höchstens 184 Tagen in sechs Kalendermonaten (`185` Tage bei Einschluss von Anfangs- und Endtag ergäbe `185/36500 ≈ 0,507 %`) sowie ein reguläres 365-Tage-Geschäftsjahr (`365 * tagesumsatz ≤ jahresumsatz`, anders beim Rumpfgeschäftsjahr).

---

<a id="eu-bef-061"></a>
### EU-BEF-061 — KMU-Asymmetrien bei fehlender 12-Monats-Frist (Art. 15 Abs. 2) und kleinen Suchmaschinen (Art. 24 Abs. 2)

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 15 Abs. 2, Art. 19 Abs. 1 UAbs. 2, Art. 24 Abs. 2 und Art. 29 Abs. 1 UAbs. 2
- **Fassung / Stand:** ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Kleinunternehmen.lean` (`theorem art15_ohne_uebergang`, `theorem suchmaschine_nicht_nach_art19`), `EuLawLean/DSA/Pflichten.lean` (`theorem kleine_suche_veroeffentlicht`)
- **Sachverhalt & Auslösefall (AK-3):** Zwei KMU-Asymmetrien treten im DSA unmittelbar auf: (1) Verliert ein Unternehmen seinen Status als Kleinst- oder Kleinunternehmen, gewähren **Art. 19 Abs. 1 UAbs. 2** (Abschnitt 3) und **Art. 29 Abs. 1 UAbs. 2** (Abschnitt 4) eine 12-monatige Übergangsfrist; in Art. 15 Abs. 2 (Transparenzberichte) fehlt eine solche Übergangsfrist vollständig (`art15_ohne_uebergang`). (2) Eine kleine Online-Suchmaschine (< 45 Mio. Nutzer, Kleinst- oder Kleinunternehmen) wird von Art. 19 Abs. 1 nicht erfasst, weil Art. 19 nur „Anbieter von Online-Plattformen“ nennt, während Art. 24 Abs. 2 im selben Abschnitt 3 Plattformen *und* Online-Suchmaschinen zur halbjährlichen Veröffentlichung ihrer Nutzerzahlen verpflichtet (`suchmaschine_nicht_nach_art19`, `kleine_suche_veroeffentlicht`).
- **Wirkung & Begründung (AK-2):** Ursache sind redaktionelle Systembrüche im KMU-Regime (`K`). Die Wirkung ist `W2`, weil sie kleine Suchmaschinen (im Gegensatz zu gleich großen Plattformen) mit Veröffentlichungspflichten nach Art. 24 Abs. 2 belastet und bei Verlust des KMU-Status in Art. 15 Abs. 2 ohne Übergangsfrist wirkt. (Die gesonderte Auslassung von VLOSE in Art. 15 Abs. 2 wird dagegen durch Art. 42 Abs. 1 aufgefangen und ist separat in [`EU-BEF-177`](#eu-bef-177) als `W1` erfasst.)
- **Gegenregel- & EuGH-Prüfung (AK-4):** Teilweise redaktionelle Asymmetrie (insbesondere die Stellung von Art. 24 Abs. 2 für Suchmaschinen innerhalb des auf Online-Plattformen begrenzten Abschnitts 3 ohne Einbeziehung in Art. 19 Abs. 1). Im DSA-Wortlaut findet sich weder für kleine Suchmaschinen unter Art. 24 Abs. 2 noch für die fehlende 12-Monats-Übergangsfrist in Art. 15 Abs. 2 eine Gegenausnahme.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell übernimmt den genauen Adressatenkreis der Art. 15, 19, 24 und 29 wortgetreu; die Bestimmung des KMU-Status selbst nach Empfehlung 2003/361/EG wird als Eingabe übergeben.

---

<a id="eu-bef-062"></a>
### EU-BEF-062 — Konstitutive VLOP-/VLOSE-Benennung mit 4-Monats-Verzug und Textspannung bei Schwellenabfall

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 33 Abs. 1, 4, 5 und 6 UAbs. 2
- **Fassung / Stand:** ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Nutzerzahlen.lean` (`theorem ohne_benennung_nie`, `theorem grosse_plattform_ohne_benennung`, `theorem nach_benennung_unter_schwelle_benennung`, `theorem nach_benennung_unter_schwelle_kumulativ`), `EuLawLean/DSA/Pflichten.lean` (`theorem ohne_benennung_keine_risikobewertung`)
- **Sachverhalt & Auslösefall (AK-3):** Eine Plattform mit 60 Mio. durchschnittlichen monatlich aktiven Nutzern in der Union unterliegt allein wegen Überschreitens der 45-Mio.-Schwelle noch keinen Pflichten nach Kapitel III Abschnitt 5 (Risikobewertung Art. 34, Audits Art. 37): Erst ein förmlicher Benennungsbeschluss der Kommission (Art. 33 Abs. 4) und der Ablauf von vier Monaten nach Mitteilung (Art. 33 Abs. 6 UAbs. 2) lösen diese Pflichten aus. Fällt die Nutzerzahl nach Benennung unter 45 Mio., steht zudem der kumulative Wortlaut des Art. 33 Abs. 1 („eine durchschnittliche monatliche Zahl von mindestens 45 Millionen aktiven Nutzern in der Union haben und die gemäß Absatz 4 als sehr große Online-Plattformen oder sehr große Online-Suchmaschinen benannt sind“) in Spannung zu Art. 33 Abs. 5 (Aufhebung erst nach einem ununterbrochenen Jahr unterhalb der Schwelle).
- **Wirkung & Begründung (AK-2):** Ursache ist eine konstitutive Schwellen- und Fristkante (`G`). Die Wirkung ist `W2`, weil das förmliche Benennungsverfahren samt 4-Monats-Umsetzungsfrist eine bewusste Verfahrens- und Rechtssicherheitsentscheidung des Gesetzgebers darstellt und die Textspannung bei Schwellenabfall durch Auslegung (`Lesart33`) zu lösen ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusstes Benennungs- und Übergangskonzept des DSA-Gesetzgebers. Gegenregeln: (1) Bis zum Ablauf der 4-Monats-Frist gelten bereits alle allgemeinen Vermittlungs- und Plattformpflichten (Abschnitte 1 bis 3). (2) Nach **Art. 33 Abs. 4 UAbs. 2** kann die Kommission eine Plattform auch dann benennen, wenn der Anbieter seiner Veröffentlichungspflicht nach Art. 24 Abs. 2 oder Auskunftsverlangen nach Art. 24 Abs. 3 nicht nachkommt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Sowohl die Benennungsbedürftigkeit als auch der Textspannungsbogen zwischen Art. 33 Abs. 1 und Abs. 5 stammen unmittelbar aus dem DSA-Wortlaut; das Modell dokumentiert beide Lesarten (`Lesart33`) nebeneinander.

---

<a id="eu-bef-063"></a>
### EU-BEF-063 — Doppeldeutige Zwangsgeld-Obergrenze in Art. 76 Abs. 1 (Tages- vs. Jahresumsatz pro Tag)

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

---

<a id="eu-bef-064"></a>
### EU-BEF-064 — Mehrdeutiges Konkurrenz-Deckelungsprinzip (Gesamtrahmen vs. konkrete Einzelbuße) in Art. 83 Abs. 3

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

---

<a id="eu-bef-065"></a>
### EU-BEF-065 — Computerprogramme fehlen im opt-out-festen Forschungs-TDM (Art. 3 Abs. 1), nicht aber im allgemeinen TDM (Art. 4 Abs. 1)

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`)
- **Normstelle:** Art. 3 Abs. 1 vs. Art. 4 Abs. 1, 3 und 4 i.V.m. Art. 6 und Art. 7 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 inkl. Berichtigung ABl. L 259 vom 10. 10. 2019, S. 86 zu Art. 3 Abs. 1 (`02019L0790-20190517`; keine Änderungsrechtsakte), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSM/GeltungUndTdmAusnahmen.lean` (`theorem art3_vs_art4_computerprogramm_asymmetrie_zeuge`, `theorem art3_vs_art4_software_vs_infosoc_forschungs_tdm`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 1 erfasst ausdrücklich „Artikel 4 Absatz 1 Buchstaben a und b der Richtlinie 2009/24/EG“, Art. 6 immerhin „Artikel 4 Absatz 1 Buchstabe a der Richtlinie 2009/24/EG“; der Rechtekatalog des Art. 3 Abs. 1 (Forschungs-TDM) nennt die RL 2009/24/EG dagegen nicht. Eine Universität mit rechtmäßigem Zugang, die zu Forschungszwecken Text und Data Mining an Software betreibt, kann sich deshalb nicht auf Art. 3 stützen (`.nein`) und fällt auf Art. 4 zurück; ein maschinenlesbarer Nutzungsvorbehalt nach Art. 4 Abs. 3 sperrt das Mining dann vollständig (`.nein`). Bei einem Text unter Art. 2 RL 2001/29/EG bleibt dieselbe Forschung trotz Vorbehalt zulässig (`.ja`), weil „Dieser Artikel lässt die Anwendung von Artikel 3 unberührt“ (Art. 4 Abs. 4) (`art3_vs_art4_software_vs_infosoc_forschungs_tdm`, Existenzzeuge `art3_vs_art4_computerprogramm_asymmetrie_zeuge`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Asymmetrie der Rechtekataloge zwischen zwei Schranken desselben Titels (`K`). Die Wirkung ist `W2`: Für Forschungsorganisationen und Einrichtungen des Kulturerbes entfällt bei Computerprogrammen der opt-out-feste und nach Art. 7 Abs. 1 („Vertragsbestimmungen, die den in den Artikeln 3, 5 und 6 festgelegten Ausnahmen zuwiderlaufen, sind nicht durchsetzbar“) vertragsfeste Schutz; sie hängen vom Vorbehalt der Rechteinhaber ab.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 5 Abs. 3 RL 2009/24/EG (Beobachten, Untersuchen, Testen) und Art. 6 RL 2009/24/EG (Dekompilierung zur Interoperabilität), beide nach Art. 8 UAbs. 2 RL 2009/24/EG vertragsfest, fangen Teile der Forschung an Software auf, nicht aber das Vervielfältigen ganzer Programmbestände für Mining-Zwecke. Die Erwägungsgründe erklären die Auslassung nicht; ob die Lücke planwidrig ist, bleibt offen. EuGH-Rechtsprechung zu dieser Asymmetrie fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Asymmetrie folgt allein aus den wörtlich zitierten Rechtekatalogen (`rechtErfasstVonArt3`, `rechtErfasstVonArt4`). Ob Software im konkreten Fall „rechtmäßig zugänglich“ ist oder ein Vorbehalt angemessen erklärt wurde, geht als Parameter ein; nationale Umsetzungen (§§ 44b, 60d, 69d UrhG) sind nicht modelliert.

---

<a id="eu-bef-066"></a>
### EU-BEF-066 — Vollausschluss der Urheber von Computerprogrammen von den unionsrechtlichen Mindestrechten der Art. 18–22

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`)
- **Normstelle:** Art. 23 Abs. 2 i.V.m. Art. 18–22
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 inkl. Berichtigung ABl. L 259 vom 10. 10. 2019, S. 86 (`02019L0790-20190517`; keine Änderungsrechtsakte), Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSM/UrhebervertragsrechtUndFristen.lean` (`theorem art23_2_software_urheber_vollstaendig_ausgeschlossen`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 23 Abs. 2 finden „die Artikel 18 bis 22 der vorliegenden Richtlinie keine Anwendung auf Urheber eines Computerprogramms“ im Sinne von Art. 2 RL 2009/24/EG. Für jede Urheberin eines Computerprogramms entfallen damit gleichzeitig der Vergütungsgrundsatz (Art. 18), die Transparenzpflicht (Art. 19), der Vertragsanpassungsanspruch (Art. 20), das alternative Streitbeilegungsverfahren (Art. 21) und das Widerrufsrecht (Art. 22) — unabhängig von Vertragshöhe, späteren Einnahmen, Nichtauswertung oder Stichtag (`art23_2_software_urheber_vollstaendig_ausgeschlossen`, Allgemeinsatz über beliebige Sachverhalte).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bereichsweise Herausnahme einer Urhebergruppe aus dem unionsrechtlichen Urhebervertragsrecht (`L`). Die Wirkung ist `W2`, weil es sich um eine bewusste Regelungsentscheidung handelt: Auch bei außergewöhnlich erfolgreicher Software besteht unionsrechtlich weder ein Bestseller- noch ein Auskunftsanspruch.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der Ausschluss ist ausdrücklich und ohne Gegenausnahme formuliert; die Erwägungsgründe begründen ihn nicht. Weitergehendes nationales Recht bleibt möglich: So schließt § 69a Abs. 5 UrhG die §§ 32 und 32a UrhG für Computerprogramme gerade nicht aus. EuGH-Rechtsprechung zu Art. 23 Abs. 2 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Satz betrifft nur die unionsrechtlichen Mindestrechte aus Art. 18–22; nationale Vergütungs- und Auskunftsansprüche sind nicht modelliert und werden durch den Befund nicht verneint.

---

<a id="eu-bef-067"></a>
### EU-BEF-067 — ErwG 18 ohne „nur“ in DE und LT: Online-TDM-Vorbehalt in 22 von 24 Fassungen nur maschinenlesbar angemessen

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`)
- **Normstelle:** Art. 4 Abs. 3 i.V.m. ErwG 18
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 (`02019L0790-20190517`) und Amtsblatt-Erstfassung ABl. L 130 vom 17. 5. 2019, S. 92 (`32019L0790`, Erwägungsgründe), Stand 11. 12. 2026; Prüftermin: Revisionsentscheidung BGH I ZR 281/25 (verhandelt am 3. 9. 2026) und Urteil des EuGH in Rs. C-250/25 *Like Company*
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSM/GeltungUndTdmAusnahmen.lean` (`theorem art4_3_online_optout_lesart_divergenz`)
- **Externe Belege:** ErwG 18 RL (EU) 2019/790 in allen 24 Amtssprachen aus CELLAR `32019L0790` (ELI `http://data.europa.eu/eli/dir/2019/790/oj`), u. a. EN *„it should only be considered appropriate to reserve those rights by the use of machine-readable means, including metadata and terms and conditions of a website or a service“*, FR *„ne devrait être jugée appropriée que si“*, IT *„solo“*, NL *„enkel“*, PL *„wyłącznie“*; LT *„jis turėtų būti laikomas tinkamu siekiant išlaikyti tas teises naudojantis kompiuteriu skaitomomis priemonėmis“* (ohne Beschränkungswort). LG Hamburg, Urt. v. 27. 9. 2024, 310 O 227/23; OLG Hamburg, Urt. v. 10. 12. 2025, 5 U 104/24 (*LAION*); BGH I ZR 281/25; Schlussanträge GA Szpunar v. 3. 11. 2026 in Rs. C-250/25.
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 3 lässt einen Nutzungsvorbehalt „in angemessener Weise, etwa mit maschinenlesbaren Mitteln im Fall von online veröffentlichten Inhalten“ genügen. Der deutsche ErwG 18 formuliert: „so sollte es als angemessen erachtet werden, einen Rechtsvorbehalt mit maschinenlesbaren Mitteln auszusprechen“, und ergänzt: „Das gilt auch für Metadaten und Geschäftsbedingungen einer Website oder eines Dienstes“. In 22 von 24 Fassungen ist die maschinenlesbare Form für online öffentlich zugängliche Inhalte dagegen die einzig angemessene; allein DE und LT lassen das Beschränkungswort weg. Für ein online veröffentlichtes Werk mit bloßem Fließtext-Vorbehalt ist TDM nach der an den 22 Fassungen ausgerichteten Lesart zulässig (`.ja`), nach der am offenen Artikelwortlaut ausgerichteten Lesart offen (`.offen`); ein maschinenlesbarer Vorbehalt sperrt unter beiden (`.nein`) (`art4_3_online_optout_lesart_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Sprachfassungsabweichung in einem für die Auslegung zentralen Erwägungsgrund (`S`). Die Wirkung ist `W2` (Auslegungsrisiko): Der verbindliche Artikeltext („etwa“) bleibt in allen Fassungen offen, die DE-Fassung des ErwG 18 stützt aber eine weitere Lesart als die Mehrheit. Streitig bleibt zusätzlich, ob ein Vorbehalt in natürlicher Sprache in Website-Geschäftsbedingungen selbst als maschinenlesbar gilt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach ständiger Rechtsprechung sind alle Sprachfassungen gleichermaßen verbindlich und einheitlich auszulegen (EuGH, Rs. 283/81, *CILFIT*); Erwägungsgründe sind nicht rechtsverbindlich und können vom Artikeltext nicht abweichen (EuGH, Rs. C-162/97, *Nilsson*). Das LG Hamburg hielt einen Vorbehalt in natürlicher Sprache für möglicherweise ausreichend; das OLG Hamburg ließ den Fließtext-Vorbehalt in den Nutzungsbedingungen der Bildagentur nicht genügen. Die Revision ist beim BGH (I ZR 281/25) anhängig, eine Vorlage an den EuGH ist möglich. Die Schlussanträge in Rs. C-250/25 empfehlen, die Fragen zum LLM-Training als unzulässig zu behandeln, und ordnen das Training nur hilfsweise grundsätzlich Art. 4 zu; zur Form des Vorbehalts gibt es keine EuGH-Entscheidung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Sprachabweichung liegt im Unionsrecht selbst. Das Modell bildet sie über `LesartOnlineOptOutArt4Abs3` (`.erwg18MaschinenlesbarErforderlich` vs. `.wortlautEtwaMaschinenlesbarOffen`) ab; ob ein konkreter Vorbehalt als maschinenlesbar gilt, wird über `OptOutLageArt4Abs3` als Sachverhaltsannahme übergeben und nicht entschieden.

---

<a id="eu-bef-068"></a>
### EU-BEF-068 — 10-Mio.-EUR-Schwelle für neue OCSSP: DE/PL „nicht übersteigt“ (≤) vs. 21 Fassungen und DE-ErwG 66 strikt (<)

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`)
- **Normstelle:** Art. 17 Abs. 6 UAbs. 1 und Art. 30 Abs. 1 UAbs. 2 i.V.m. ErwG 66
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 (`02019L0790-20190517`) und Amtsblatt-Erstfassung ABl. L 130 vom 17. 5. 2019, S. 92 (`32019L0790`, Erwägungsgründe); die Berichtigungen R(01) bis R(03) betreffen die Schwelle in keiner Sprachfassung, Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSM/PresseverlegerUndOcssp.lean` (`theorem art17_6_sprachabweichung_10_mio_eur_und_beidseitige_grenzen`, `theorem art17_6_sprachabweichung_existenzzeuge`)
- **Externe Belege:** Art. 17 Abs. 6 UAbs. 1, Art. 30 Abs. 1 UAbs. 2 und ErwG 66 RL (EU) 2019/790 in allen 24 Amtssprachen aus CELLAR `32019L0790` (ELI `http://data.europa.eu/eli/dir/2019/790/oj`): strikt in BG, CS, DA, EL, EN (*„below EUR 10 million“* / *„less than EUR 10 million“*), ES, ET, FI, FR (*„inférieur à 10 millions d'euros“*), GA, HR, HU, IT, LT, LV, MT, NL, PT, RO, SL, SV; inklusiv in PL (*„nie przekracza“* / *„nie przekraczają“*, auch ErwG 66); SK strikt in Art. 17 Abs. 6 und ErwG 66 (*„nižší ako“*), inklusiv in Art. 30 Abs. 1 UAbs. 2 (*„nepresahuje“*). Empfehlung 2003/361/EG, Anhang Art. 2 Abs. 2 (ELI `http://data.europa.eu/eli/reco/2003/361/oj`): EN *„does not exceed EUR 10 million“*, DE *„10 Mio. EUR nicht übersteigt“*.
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung beschränkt die Verantwortung neuer Diensteanbieter, deren Jahresumsatz „10 Mio. EUR nicht übersteigt, darauf beschränkt ist, Absatz 4 Buchstabe a einzuhalten“, und Art. 30 Abs. 1 UAbs. 2 nennt Anbieter, „deren Jahresumsatz 10 Mio. EUR nicht übersteigt und deren Dienste der Öffentlichkeit in der Union seit weniger als drei Jahren zur Verfügung stehen“. Der deutsche ErwG 66 spricht dagegen von Diensteanbietern „mit einem Jahresumsatz von weniger als 10 Mio. EUR“. Ein OCSSP mit exakt `10_000_000` EUR Jahresumsatz, 24 Monaten Präsenz und 2 Mio. monatlichen Besuchern, der Buchst. a und das Notice-and-Takedown erfüllt, aber weder vorab filtert noch Staydown betreibt, ist nach DE/PL haftungsfrei (`.ja`) und nach den 21 strikten Fassungen voll nach Art. 17 Abs. 4 verantwortlich (`.nein`); die Nachbarkanten `9_999_999` EUR (strikt: `.ja`) und `10_000_001` EUR (inklusiv: `.nein`) sind mitbewiesen (`art17_6_sprachabweichung_10_mio_eur_und_beidseitige_grenzen`, `art17_6_sprachabweichung_existenzzeuge`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Sprachfassungsabweichung im verbindlichen Artikeltext (`S`), die an der Grenzzahl einen Haftungssprung auslöst. Die Wirkung ist `W2`, weil nur der punktuelle Grenzfall betroffen ist und die einheitliche Auslegung alle Fassungen heranzieht; DE widerspricht zudem dem eigenen ErwG 66.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für die strikte Lesart sprechen 21 von 24 Fassungen und alle ErwG-66-Fassungen außer PL; für die inklusive Lesart spricht die in Art. 17 Abs. 6 in Bezug genommene Empfehlung 2003/361/EG, die das kleine Unternehmen selbst inklusiv definiert (Anhang Art. 2 Abs. 2). Nach ständiger Rechtsprechung sind Sprachfassungen einheitlich nach Systematik und Zweck auszulegen (EuGH, Rs. 283/81, *CILFIT*); eine Entscheidung zur 10-Mio.-EUR-Grenze fehlt. Vergleichbare Grenzzahl-Divergenzen: [EU-BEF-059](#eu-bef-059) und [EU-BEF-083](#eu-bef-083).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Abweichung liegt im Unionsrecht selbst. Das Modell trennt die Lesarten über `LesartUmsatzschwelleArt17Abs6` (`.deWortlautNichtUebersteigt` vs. `.enFrUnter10Mio`) ohne Voreinstellung; die Umsatzberechnung nach der Empfehlung 2003/361/EG sowie die Wertungen „alle Anstrengungen“ und „unverzüglich“ gehen als Parameter ein.

---

<a id="eu-bef-069"></a>
### EU-BEF-069 — Unabdingbarkeit nur für Art. 19–21: Art. 22 ohne nationale Option abdingbar, Art. 18 gegenüber Drittstaatsrechtswahl offen

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`) & Rom-I-VO (`02008R0593-20080724`)
- **Normstelle:** Art. 23 Abs. 1 i.V.m. Art. 18, Art. 22 Abs. 5 und ErwG 81; Art. 3 Abs. 4 Rom-I-VO
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 (`02019L0790-20190517`), Amtsblatt-Erstfassung ABl. L 130 vom 17. 5. 2019, S. 92 (`32019L0790`, ErwG 81) und Rom-I-VO in der berichtigten konsolidierten Fassung vom 24. 7. 2008 (`02008R0593-20080724`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/DSM/UrhebervertragsrechtUndFristen.lean` (`theorem art23_1_unabdingbarkeits_asymmetrie_und_romI_art3_4_bruecke`, `theorem art23_1_asymmetrie_existenzzeuge`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 23 Abs. 1 erklärt nur „Vertragsbestimmungen, durch die die Einhaltung der Artikel 19, 20 und 21 verhindert wird“, für nicht durchsetzbar. Für Art. 22 können die Mitgliedstaaten lediglich vorsehen, dass abweichende Klauseln „nur durchsetzbar sind, wenn sie auf einer Kollektivvereinbarung beruhen“ (Art. 22 Abs. 5). Art. 18 Abs. 1 gewährt „das Recht auf eine angemessene und verhältnismäßige Vergütung“, fehlt aber in Art. 23 Abs. 1 ebenso wie in ErwG 81, wonach nur die „Bestimmungen über Transparenz, Vertragsanpassungsmechanismen und alternative Streitbeilegungsverfahren sollten bindend sein“. Bei einem Vertrag mit allen Sachverhaltselementen in DE (und FR) und Wahl US-amerikanischen Rechts bleiben Art. 19–21 über Art. 3 Abs. 4 Rom-I-VO geschützt (`.ja`), Art. 22 ohne nationale Option ist abdingbar (`.nein`, mit Option `.ja`), der Schutz des Art. 18 bleibt offen (`.offen`) (`art23_1_unabdingbarkeits_asymmetrie_und_romI_art3_4_bruecke`; dreigliedriger Existenzzeuge `art23_1_asymmetrie_existenzzeuge`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Asymmetrie des Unabdingbarkeitskatalogs innerhalb des Kapitels 3 (`K`). Die Wirkung ist `W2`: Für Art. 22 ist die Abdingbarkeit eine bewusste Entscheidung mit nationaler Option; für Art. 18 hängt das Ergebnis von der Auslegung und vom nationalen Recht ab.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 3 Abs. 4 Rom-I-VO erfasst alle Bestimmungen des Unionsrechts, „von denen nicht durch Vereinbarung abgewichen werden kann“; ErwG 81 bestätigt dies nur für Art. 19–21. Gegen die Unabdingbarkeit des Art. 18 spricht der Umkehrschluss aus Art. 23 Abs. 1 und ErwG 81, für sie die Ausgestaltung als Recht in Art. 18 Abs. 1. Nationale Eingriffsnormen nach Art. 9 Rom-I-VO können weiter reichen (etwa § 32b UrhG für die §§ 32 und 32a UrhG). EuGH-Rechtsprechung zu Art. 18 und Art. 23 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Asymmetrie steht im Normtext. Das Modell verknüpft `klauselUnwirksamArt23Abs1` direkt mit `RomI.unionsfallSchrankeArt3Abs4`, gibt die Ausübung der Option nach Art. 22 Abs. 5 als Parameter vor und legt Art. 18 bewusst nicht fest (`.offen`); Art. 9 Rom-I-VO und nationale Eingriffsnormen sind nicht modelliert.

---

<a id="eu-bef-070"></a>
### EU-BEF-070 — Transparenzrisiko zwischen Normtext und EuGH-Sperre gegen generell-abstrakte Plattformgesetze (C-376/22 u. a.)

- **Rechtsakt / CELEX:** E-Commerce-RL (`02000L0031-20240217`)
- **Normstelle:** Art. 3 Abs. 4 Buchst. a Ziff. ii
- **Fassung / Stand:** Konsolidierte Fassung ab 17. 2. 2024 (`02000L0031-20240217`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ECommerce/GeltungUndHerkunftsland.lean` (`theorem art3_4_eugh_c376_22_text_vs_eugh_divergenz`, `theorem art3_4_eugh_c376_22_generell_abstrakt_stets_unzulaessig`)
- **Externe Belege:** EuGH Große Kammer, Rs. C-376/22 (*Google Ireland, Meta Platforms Ireland, TikTok*), Urteil vom 9. 11. 2023; bestätigt durch verb. Rs. C-662/22 und C-667/22 (*Airbnb Ireland / Amazon*), Urteil vom 30. 5. 2024; RL 2000/31/EG (ELI `http://data.europa.eu/eli/dir/2000/31/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 4 Einleitungssatz („Die Mitgliedstaaten können Maßnahmen ergreifen, die im Hinblick auf einen bestimmten Dienst der Informationsgesellschaft von Absatz 2 abweichen, wenn die folgenden Bedingungen erfuellt sind:“) und Buchst. a Ziff. ii („betreffen einen bestimmten Dienst der Informationsgesellschaft, der die unter Ziffer i) genannten Schutzziele beeinträchtigt oder eine ernsthafte und schwerwiegende Gefahr einer Beeinträchtigung dieser Ziele darstellt;“) verbieten im bloßen Wortlaut allgemein formulierte gesetzliche Pflichten für Diensteanbieterkategorien nicht mit explizitem Einzelfallbegriff. Die Große Kammer des EuGH hat jedoch in *Google Ireland* (C-376/22) — fortgeführt durch C-662/22 & C-667/22 — entschieden, dass generell-abstrakte Maßnahmen eines Bestimmungsstaates generell unzulässig sind (`art3_4_eugh_c376_22_text_vs_eugh_divergenz`).
- **Wirkung & Begründung (AK-2):** Normtext-Rechtsprechungs-Spannung und Transparenzrisiko für nationale Gesetzgeber (`U`). Die Wirkung ist `W2`, weil das Unionsrecht durch die bindende Rechtsprechung des EuGH eindeutig geklärt ist, der bloße Wortlaut der Richtlinie diese Sperre aber nicht ohne Weiteres erkennen lässt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Verbindliche EuGH-Auslegung nach Art. 3 Abs. 4 (Einzelfallmaßnahmen bleiben bei Einhaltung von Art. 3 Abs. 4 Buchst. a–b möglich; auf sektoral harmonisierter Ebene greift für Vermittlungsdienste nun zusätzlich der DSA als Verordnung).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art3_4_eugh_c376_22_text_vs_eugh_divergenz` belegt unmittelbar am identischen generell-abstrakten Gesetz den Gegensatz zwischen bindendem EuGH-Ergebnis (`.nein` bei `pruefeAbweichungArt3Abs4`) und dem verworfenen Wortlautmaßstab (`.ja` bei `pruefeAbweichungArt3Abs4VerworfenAuchGenerellAbstrakt`).

---

<a id="eu-bef-071"></a>
### EU-BEF-071 — Unbestimmte Mehrzahl „Angaben“ und fehlende Telefonpflicht vs. EuGH C-298/07 (zweiter schneller Weg + analoger Rückfallweg)

- **Rechtsakt / CELEX:** E-Commerce-RL (`02000L0031-20240217`)
- **Normstelle:** Art. 5 Abs. 1 Buchst. c
- **Fassung / Stand:** Konsolidierte Fassung ab 17. 2. 2024 (`02000L0031-20240217`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ECommerce/InformationUndWerbung.lean` (`theorem art5_1c_eugh_c298_07_text_vs_eugh_abgrenzung`)
- **Externe Belege:** EuGH Rs. C-298/07 (*Bundesverband der Verbraucherzentralen und Verbraucherverbände / deutsche internet versicherung AG*), Urteil vom 16. 10. 2008; RL 2000/31/EG (ELI `http://data.europa.eu/eli/dir/2000/31/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Art. 5 Abs. 1 Buchst. c verlangt „Angaben, die es ermöglichen, schnell mit dem Diensteanbieter Kontakt aufzunehmen und unmittelbar und effizient mit ihm zu kommunizieren, einschließlich seiner Adresse der elektronischen Post;“, ohne ausdrücklich zu bestimmen, welche konkreten Zusatzkanäle neben der E-Mail-Adresse genügen. Nach EuGH *deutsche internet versicherung* (C-298/07) genügt die bloße E-Mail-Adresse *nicht* (ein zweiter schneller und direkter Kommunikationsweg ist erforderlich, etwa eine elektronische Anfragemaske, ohne Pflicht zu einer Telefonnummer), und auf Verlangen eines Nutzers ohne Internetzugang muss zudem ein nicht-elektronischer Kontaktweg zur Verfügung gestellt werden (`art5_1c_eugh_c298_07_text_vs_eugh_abgrenzung`).
- **Wirkung & Begründung (AK-2):** Offene Mehrzahlformulierung im Richtlinientext mit Richterrechtspräzisierung (`U`), bewertet als `W2` (Auslegungs- und Umsetzungsrisiko, nachdem C-298/07 die Anforderungen geklärt hat).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Verbindliche Klärung durch EuGH Rs. C-298/07: kein Zwang zu einer Telefon-Hotline, aber stets E-Mail plus ein zweiter unmittelbarer Weg sowie ein nicht-elektronischer Weg bei fehlendem Internetzugang.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem trennt operativ das verbindliche EuGH-Modell `kontaktAngabenKonformArt5Abs1c` sauber von beiden verworfenen Vergleichsmaßstäben (`...VerworfenNurEMail` und `...VerworfenZwingendTelefon`).

---

<a id="eu-bef-072"></a>
### EU-BEF-072 — Reine E-Mail-Ausnahme entzieht auch Verbrauchern vorvertragliche Pflichten, Eingangsbestätigung und Korrekturmittel

- **Rechtsakt / CELEX:** E-Commerce-RL (`02000L0031-20240217`, `32000L0031`)
- **Normstelle:** Art. 10 Abs. 1–4 i.V.m. Art. 11 Abs. 1–3 und ErwG 39
- **Fassung / Stand:** Konsolidierte Fassung ab 17. 2. 2024 (`02000L0031-20240217`) sowie Erstfassung ABl. L 178/1 (`32000L0031` für ErwG 39), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ECommerce/VertragsschlussUndDsaAbgrenzung.lean` (`theorem art10_und_art11_b2b_optout_und_reine_email_asymmetrie`; ergänzende strukturelle Invarianzlemmata `theorem art10_3_stets_zwingend`, `theorem art11_1_zugangsvermutung_invariant_gegenueber_reiner_email`)
- **Externe Belege:** RL 2000/31/EG (ELI `http://data.europa.eu/eli/dir/2000/31/oj`); RL 2011/83/EU (Art. 6 und Art. 8); EuGH Rs. C-251/16 (*Cussens u. a.*, allgemeines unionsrechtliches Missbrauchsverbot).
- **Sachverhalt & Auslösefall (AK-3):** Anders als die Abdingbarkeitsklauseln in Art. 10 Abs. 1–2 und Art. 11 Abs. 1–2 („außer im Fall abweichender Vereinbarungen zwischen Parteien, die nicht Verbraucher sind“) greifen Art. 10 Abs. 4 („Die Absätze 1 und 2 gelten nicht für Verträge, die ausschließlich durch den Austausch von elektronischer Post oder durch damit vergleichbare individuelle Kommunikation geschlossen werden.“) und Art. 11 Abs. 3 („Absatz 1 erster Gedankenstrich und Absatz 2 gelten nicht für Verträge, die ausschließlich durch den Austausch von elektronischer Post oder durch vergleichbare individuelle Kommunikation geschlossen werden.“) tatbestandlich **auch gegenüber Verbrauchern (B2C)** ohne kodifiziertes Umgehungsverbot im Artikeltext (dieses steht lediglich im ErwG 39). Zugleich zeigt der Normtext eine präzise Teilasymmetrie: Art. 10 Abs. 3 (AGB-Speicher- und Reproduzierbarkeit — auch im B2B-Bereich zwingend) sowie Art. 11 Abs. 1 zweiter Gedankenstrich (Zugangsvermutung bei Abrufbarkeit) bleiben unberührt (`art10_und_art11_b2b_optout_und_reine_email_asymmetrie`).
- **Wirkung & Begründung (AK-2):** Bewusste Ausnahme für individuelle elektronische Kommunikation im Artikeltext ohne eigene operative Missbrauchsschranke (`L`). Die Wirkung wird mit `W2` bewertet, weil gewichtige externe Auffang- und Gegenregeln den Verbraucher vor Umgehungs- und Überraschungsgefahren schützen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Regelungsentscheidung des Richtliniengebers (ErwG 39 Satz 1 warnt ausdrücklich vor Missbrauch). Entscheidende Gegenregeln: (1) Im B2C-Fernabsatz greifen zwingend **Art. 6 und Art. 8 Verbraucherrechte-RL 2011/83/EU** unabhängig vom E-Mail-Vertragsschluss; (2) das allgemeine unionsrechtliche Verbot missbräuchlicher Praktiken (EuGH *Cussens*, C-251/16) hindert eine künstliche Aufspaltung oder Vortäuschung individueller Kommunikation. Deshalb kein `W3`.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Kerntheorem `art10_und_art11_b2b_optout_und_reine_email_asymmetrie` beweist exakt die B2C/B2B-Spaltung sowie das Entfallen von Art. 10 Abs. 1–2, Art. 11 Abs. 1 erster Gedankenstrich und Art. 11 Abs. 2 bei reiner E-Mail-Kommunikation gegenüber Erhalt von Art. 10 Abs. 3 und Art. 11 Abs. 1 zweiter Gedankenstrich.

---

<a id="eu-bef-073"></a>
### EU-BEF-073 — Stichtags-Haftungsumschlag vom 16./17. 2. 2024 zwischen Art. 14 alt und Anscheinshaftung nach Art. 6 Abs. 3 DSA

- **Rechtsakt / CELEX:** E-Commerce-RL (`32000L0031`) i.V.m. DSA (`32022R2065`)
- **Normstelle:** Art. 14 (gestrichen) i.V.m. Art. 6 Abs. 3, Art. 89 Abs. 1–2 und Art. 93 Abs. 2 DSA
- **Fassung / Stand:** E-Commerce-RL Erstfassung ABl. L 178/1 (`32000L0031` für gestrichenen Art. 14) i.V.m. DSA (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ECommerce/VertragsschlussUndDsaAbgrenzung.lean` (`theorem dsa_art89_stichtag_20240216_vs_20240217_und_haftungsumschlag`, `theorem dsa_ab_20240217_identisch_mit_dsa_art6`)
- **Externe Belege:** RL 2000/31/EG (ELI `http://data.europa.eu/eli/dir/2000/31/oj`) und VO (EU) 2022/2065 (ELI `http://data.europa.eu/eli/reg/2022/2065/oj`); EuGH verb. Rs. C-236/08 bis C-238/08 (*Google France*), Rs. C-324/09 (*L'Oréal/eBay*, Rn. 113–116), ErwG 18 und ErwG 24 DSA (`32022R2065`).
- **Sachverhalt & Auslösefall (AK-3):** Bis einschließlich `16. 2. 2024` (`20240216`) richtete sich das Hosting-Haftungsprivileg nach Art. 14 RL 2000/31/EG ohne ausdrückliche verbraucherschutzrechtliche Anscheinshaftungsklausel; am `17. 2. 2024` (`20240217`) streicht Art. 89 Abs. 1 DSA („Die Artikel 12 bis 15 der Richtlinie 2000/31/EG werden gestrichen.“) diese Vorschriften und lässt Art. 6 Abs. 3 DSA wirksam werden („Absatz 1 findet keine Anwendung auf die verbraucherschutzrechtliche Haftung von Online-Plattformen, die Verbrauchern das Abschließen von Fernabsatzverträgen mit Unternehmern ermöglichen, wenn die Online-Plattform die spezifischen Einzelinformationen dazu darstellt oder die betreffende Einzeltransaktion anderweitig in einer Weise ermöglicht, bei der ein durchschnittlicher Verbraucher davon ausgehen kann, dass die Information oder das Produkt oder die Dienstleistung, die bzw. das Gegenstand der Transaktion ist, entweder von der Online-Plattform selbst oder von einem ihrer Aufsicht unterstehenden Nutzer bereitgestellt wird.“). Im Modell schlägt identischer Sachverhalt einer Online-Plattform mit Verbraucheranschein exakt an der Datumskante von `.privilegiert` auf `.nichtPrivilegiert` um (`dsa_art89_stichtag_20240216_vs_20240217_und_haftungsumschlag`, `dsa_ab_20240217_identisch_mit_dsa_art6`).
- **Wirkung & Begründung (AK-2):** Normativer Regime- und Stichtagsbruch zwischen alter Richtlinie und DSA (`K`). Die Wirkung ist `W2`, weil es sich um eine planmäßige Neuregelung des Unionsgesetzgebers mit klarer Übergangskante handelt und auch bereits vor dem `17. 2. 2024` eine aktive Plattformrolle den Schutz entfallen ließ.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusster Systemwechsel des DSA. Bereits unter Art. 14 alt verneinte der EuGH (*L'Oréal/eBay*, C-324/09 Rn. 113–116) die Privilegierung bei aktiver Rolle der Plattform; ErwG 24 DSA bestätigt die Kontinuität und Präzisierung im Verbraucherschutz. Zudem wurde die frühere nationale Ermächtigung des Art. 15 Abs. 2 RL 2000/31/EG mit Wirkung ab `17. 2. 2024` ersatzlos gestrichen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem beweist die präzise Stichtagskante `20240216` vs. `20240217` sowie die Deckungsgleichheit ab `20240217` mit `EuLawLean.DSA.Haftung`. Wie im DSA-Modul selbst ist die vorgelagerte EuGH-Grenze zur „aktiven Rolle“ unter Art. 14 alt im Modell bewusst ausgeklammert, und der eigenständige Art. 7 DSA (*Good Samaritan*) ist in diesem Theorem nicht Gegenstand eines Beweises.

---

<a id="eu-bef-074"></a>
### EU-BEF-074 — Gespaltene 24h-Meldeuhr (Vorfall vs. Kenntnis) zwischen QTSP, nichtqualifizierten Anbietern und NIS-2

- **Rechtsakt / CELEX:** eIDAS-VO (EU) Nr. 910/2014 konsolidiert (`02014R0910-20241018`) & NIS-2-RL (EU) 2022/2555 (`02022L2555-20221227`, `32022L2555`)
- **Normstelle:** eIDAS Art. 24 Abs. 2 Buchst. fb vs. eIDAS Art. 19a Abs. 1 Buchst. b sowie NIS-2 Art. 23 Abs. 4 UAbs. 2 und Art. 42
- **Fassung / Stand:** eIDAS konsolidiert 18. 10. 2024 (`02014R0910-20241018`) & NIS-2 konsolidiert 27. 12. 2022 (`02022L2555-20221227`, `32022L2555`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/eIDAS/Sicherheit.lean` (`theorem spaltung_meldeuhr_vorfall_vs_kenntnis`, `theorem qualifiziert_strenger`, `theorem rechtzeitig_nie_ja`), `EuLawLean/NIS2/RisikoUndMeldepflichten.lean` (`theorem vda_vorfallmeldung_kollabiert_auf_24h_und_eidas_konsistenz`, `theorem vergleich_nis2_vs_dora_und_eidas`)
- **Externe Belege:** Ergänzender Meldeuhr-Vergleich mit DORA: Art. 19 Abs. 4 VO (EU) 2022/2554 (`02022R2554-20221227`) sieht selbst keine Stundenfrist vor; die Delegierte Verordnung (EU) 2025/301 (ABl. L 2025/301, RTS zu Meldefristen) verlangt die Erstmeldung binnen 4 Stunden nach Einstufung des Vorfalls als schwerwiegend, spätestens jedoch 24 Stunden nach Kenntnisnahme (Zwischenbericht binnen 72 Stunden, Abschlussbericht binnen eines Monats).
- **Sachverhalt & Auslösefall (AK-3):** Nach Streichung von Art. 19 eIDAS durch NIS-2 Art. 42 zum 18. 10. 2024 divergieren die Fristbeginne der 24-Stunden-Meldepflichten: Während nichtqualifizierte Vertrauensdiensteanbieter nach Art. 19a Abs. 1 Buchst. b eIDAS „unverzüglich, spätestens jedoch 24 Stunden, nachdem sie von etwaigen Sicherheitsverletzungen oder Störungen Kenntnis erlangt haben“ melden müssen (und NIS-2 Art. 23 Abs. 4 UAbs. 2 entsprechend „innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen Sicherheitsvorfalls“ vorsieht), verlangt Art. 24 Abs. 2 Buchst. fb eIDAS für qualifizierte Vertrauensdiensteanbieter (QTSP) eine Meldung „unverzüglich, in jedem Fall innerhalb von 24 Stunden nach dem Vorfall“. Wird ein Angriff erst 30 Stunden nach Eintritt bemerkt und 2 Stunden später gemeldet (`⟨30, 32⟩`), ist die Meldung für QTSP nach dem Wortlaut von Art. 24 Abs. 2 Buchst. fb bereits objektiv verfristet (`.nein`), während sie für nichtqualifizierte Anbieter und unter NIS-2 innerhalb der Höchstfrist liegt — wobei die Unverzüglichkeit offen bleibt (`.offen`, bewiesen in `spaltung_meldeuhr_vorfall_vs_kenntnis`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Normkollision bzw. redaktionelle Spaltung zwischen zwei parallel novellierten EU-Rechtsakten (`K`). Die Wirkung ist `W2`, weil eine teleologische Auslegung (Unmöglichkeit der Meldung vor Kenntnis, *impossibilium nulla obligatio*, sowie Gleichlauf mit Art. 19a eIDAS und Art. 23 Abs. 4 UAbs. 2 NIS-2) in der Praxis korrigierend herangezogen werden kann, der strengere Wortlaut des Art. 24 Abs. 2 Buchst. fb jedoch ein spürbares Auslegungs- und Sanktionsrisiko schafft.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte redaktionelle Inkohärenz aus dem parallelen Gesetzgebungsverfahren von eIDAS 2.0 (VO (EU) 2024/1183) und NIS-2 (RL (EU) 2022/2555). Eine teleologische Reduktion auf Kenntnisnahme (oder zumindest Unverschuldetheit bei fehlender Erkennbarkeit) ist im unionsrechtlichen Verhältnismäßigkeitsgrundsatz angelegt, aber im Normtext des Art. 24 Abs. 2 Buchst. fb nicht kodifiziert. Für den Finanzsektor ordnet das DORA-RTS (VO (EU) 2025/301 zu Art. 19 Abs. 4 DORA) eine doppelte Uhr (4h ab Einstufung, spätestens 24h ab Kenntnisnahme) ausdrücklich auf Kenntnis und Einstufung bezogen an.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bewertet eingehaltene Höchstfristen wegen des unbestimmten Rechtsbegriffs unverzüglich ehrlich als `.offen` (`rechtzeitig_nie_ja`), niemals als `.ja`; die Spaltung des Fristbeginns zwischen `.vorfall` und `.kenntnis` (`spaltung_meldeuhr_vorfall_vs_kenntnis`, `qualifiziert_strenger`) folgt exakt dem amtlichen Text.

---

<a id="eu-bef-075"></a>
### EU-BEF-075 — Kategorischer Staatssicherheits-Ausschluss in Art. 1 Abs. 3 vs. EuGH-Einbeziehung anbieterbezogener Pflichten (Privacy International)

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`)
- **Normstelle:** Art. 1 Abs. 3 vs. Art. 15 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 19. 12. 2009 (Stand `002.007`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/GeltungUndVertraulichkeit.lean` (`theorem art1_abs3_vs_art15_privacy_international`, `theorem art1_art3_geltungsbereich_beispiele`)
- **Externe Belege:** EuGH, Urteil vom 21. 12. 2016, verb. Rs. C-203/15 und C-698/15 (*Tele2 Sverige*), ECLI:EU:C:2016:970; EuGH, Urteil vom 6. 10. 2020, Rs. C-623/17 (*Privacy International*), ECLI:EU:C:2020:790; EuGH, Urteil vom 6. 10. 2020, verb. Rs. C-511/18, C-512/18 und C-520/18 (*La Quadrature du Net*), ECLI:EU:C:2020:791.
- **Sachverhalt & Auslösefall (AK-3):** Art. 1 Abs. 3 nimmt die Richtlinie „auf keinen Fall für Tätigkeiten betreffend die öffentliche Sicherheit, die Landesverteidigung, die Sicherheit des Staates“ und „die Tätigkeiten des Staates im strafrechtlichen Bereich“ aus. Auslösefall: Ein nationales Gesetz verpflichtet Anbieter elektronischer Kommunikationsdienste, Verkehrs- und Standortdaten an einen Nachrichtendienst zu übermitteln. Nach dem Wortlaut fiele die Maßnahme wegen ihres Staatssicherheitszwecks aus der Richtlinie; nach EuGH *Privacy International* fällt sie in den Anwendungsbereich und ist an Art. 15 Abs. 1 zu messen (`.ja`), während die eigene Überwachungstätigkeit des Dienstes ohne Inpflichtnahme von Anbietern ausgeschlossen bleibt (`.nein`), bewiesen in `art1_abs3_vs_art15_privacy_international`.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Abweichung zwischen kodifiziertem Normtext und gefestigter EuGH-Rechtsprechung (`U`). Im angewandten Recht besteht keine Lücke, weil der EuGH den Ausschluss auf unmittelbare Staatstätigkeit beschränkt; der unverändert kategorische Wortlaut schafft jedoch ein Transparenz- und Auslegungsrisiko für Gesetzgeber und Anbieter (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Systematisch trägt Art. 15 Abs. 1 selbst, der Beschränkungen gerade „für die nationale Sicherheit, (d. h. die Sicherheit des Staates), die Landesverteidigung, die öffentliche Sicherheit“ zulässt und ohne Einbeziehung solcher Maßnahmen leerliefe. Der EuGH hat diese Lesart in *Tele2 Sverige* begründet und in *Privacy International* sowie *La Quadrature du Net* auch für Zwecke der nationalen Sicherheit bestätigt; Art. 4 Abs. 2 EUV ändert daran nichts. Eine bewusste Entscheidung des Gesetzgebers für den weiten Ausschluss lässt sich angesichts von Art. 15 Abs. 1 nicht annehmen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell bildet die Rechtsprechung über das Feld `erlegtAnbieternVerarbeitungspflichtAuf` ab; der allgemeine Struktursatz setzt `ausserhalbUnionsrecht = false` voraus. Ob eine Tätigkeit außerhalb des Unionsrechts liegt (etwa GASP), bleibt Modelleingabe; die Abwägung nach Art. 15 Abs. 1 erfolgt in `beschraenkungZulaessigArt15`.

---

<a id="eu-bef-076"></a>
### EU-BEF-076 — Stichtagsgebundene Einbeziehung nummernunabhängiger interpersoneller Kommunikationsdienste über die EECC-Verweisumleitung zum 21. 12. 2020 ohne Textänderung

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`)
- **Normstelle:** Art. 2 Einl. und Art. 3
- **Fassung / Stand:** Konsolidierte Fassung vom 19. 12. 2009 (Stand `002.007`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/GeltungUndVertraulichkeit.lean` (`theorem art1_art3_geltungsbereich_beispiele`, `theorem stichtagsgrenzen_beidseitig`, `theorem art95_dsgvo_lex_specialis_bruecke`)
- **Externe Belege:** Art. 2 Nr. 4 bis 7, Art. 124, Art. 125 und Anhang XIII RL (EU) 2018/1972 (EECC), ELI `http://data.europa.eu/eli/dir/2018/1972/oj`; EuGH, Urteil vom 13. 6. 2019, Rs. C-193/18 (*Google/Bundesrepublik Deutschland, Gmail*), ECLI:EU:C:2019:498; EuGH, Urteil vom 5. 6. 2019, Rs. C-142/18 (*Skype Communications*), ECLI:EU:C:2019:460; VO (EU) 2021/1232 (Übergangsausnahme von Art. 5 Abs. 1 und Art. 6 RL 2002/58/EG für nummernunabhängige interpersonelle Kommunikationsdienste), ELI `http://data.europa.eu/eli/reg/2021/1232/oj`.
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Einl. bestimmt: „Sofern nicht anders angegeben, gelten die Begriffsbestimmungen der Richtlinie 95/46/EG und der Richtlinie 2002/21/EG“; Art. 3 knüpft an „öffentlich zugänglicher elektronischer Kommunikationsdienste in öffentlichen Kommunikationsnetzen“ an. Auslösefall: Ein webbasierter E-Mail-Dienst ohne eigene Signalübertragung war nach EuGH *Gmail* kein elektronischer Kommunikationsdienst und fiel am 20. 12. 2020 nicht unter Art. 3 (`.nein`); ab dem 21. 12. 2020 erfasst die Umleitung des Verweises auf den EECC (Art. 2 Nr. 4 i.V.m. Art. 125 RL (EU) 2018/1972) denselben Dienst (`.ja`). Mit dem Stichtag wechseln auch die Sperrwirkung des Art. 95 DSGVO (`art95_dsgvo_lex_specialis_bruecke`) sowie die Geltung von Art. 4 Abs. 3, Art. 5 Abs. 1, Art. 6 und Art. 9 für solche Dienste.
- **Wirkung & Begründung (AK-2):** Ursache ist eine harte Stichtagskante, die nicht durch Änderung der ePrivacy-RL, sondern durch eine dynamische Verweisumleitung in einem anderen Rechtsakt entsteht (`G`). Die Einbeziehung ist gewollt, der Text der RL 2002/58/EG bildet sie aber nicht ab; die Reichweite hängt von der Einordnung eines Dienstes als nummernunabhängiger interpersoneller Kommunikationsdienst ab (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 125 RL (EU) 2018/1972 ordnet an, dass Verweise auf die aufgehobene Rahmenrichtlinie als Verweise auf den EECC gelten (Entsprechungstabelle Anhang XIII); der Unionsgesetzgeber hat die Folge mit der Übergangsausnahme der VO (EU) 2021/1232 ausdrücklich vorausgesetzt. VoIP-Dienste mit Anbindung an das öffentliche Telefonnetz (SkypeOut) waren nach EuGH C-142/18 bereits vorher erfasst, sodass die Kante nur reine OTT-Dienste ohne Signalübertragung trifft. EuGH-Rechtsprechung zur Anwendung der ePrivacy-RL auf solche Dienste nach dem Stichtag liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das externe EECC-Regime ist über `ottRegimeAmDatum` deterministisch aus dem Datum abgeleitet; die Dienstkategorie (`KommunikationsdienstArt`) ist Modelleingabe. Die Merkmale „öffentlich zugänglich“ und Personenbezug werden nicht weiter aufgefächert.

---

<a id="eu-bef-077"></a>
### EU-BEF-077 — Kein unionsweites Opt-in für juristische Personen (Art. 13 Abs. 5) und Opt-in/Opt-out-Spaltung bei sonstiger Direktwerbung (Art. 13 Abs. 3)

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`)
- **Normstelle:** Art. 13 Abs. 3 und 5 i.V.m. Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 19. 12. 2009 (Stand `002.007`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/DirektwerbungUndDurchsetzung.lean` (`theorem art13_asymmetrien_b2b_softoptin_und_ms_wahl`, `theorem art13_4_ueberschreibt_einwilligung_softoptin_und_b2b`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 13 Abs. 5 bestimmt: „Die Absätze 1 und 3 gelten für Teilnehmer, die natürliche Personen sind.“ Für sonstige Direktwerbung gilt nach Abs. 3: „welche dieser Optionen gewählt wird, wird im innerstaatlichen Recht geregelt“. Auslösefall: Dieselbe Werbe-E-Mail ohne Einwilligung ist gegenüber einer natürlichen Person unionsrechtlich unzulässig (`.nein`), gegenüber einer juristischen Person als Teilnehmer hängt sie vom nationalen Schutzregime ab (`.offen`); derselbe menschliche Werbeanruf ohne Einwilligung ist in einem Opt-in-Mitgliedstaat unzulässig (`.nein`), in einem Opt-out-Mitgliedstaat ohne Widerspruch zulässig (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache sind zwei ausdrückliche Öffnungen zugunsten nationalen Rechts (`U`). Es handelt sich um bewusste Regelungsentscheidungen mit Binnenmarktgefälle, die Normadressaten nicht selbst gestalten können (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 13 Abs. 5 Satz 2 verpflichtet die Mitgliedstaaten, die berechtigten Interessen juristischer Personen „ausreichend“ zu schützen; das absolute Verbot des Art. 13 Abs. 4 und die Bestandskundenregel des Abs. 2 gelten auch im B2B-Verkehr (`art13_4_ueberschreibt_einwilligung_softoptin_und_b2b`). Beide Optionen des Abs. 3 müssen für Teilnehmer gebührenfrei sein; ein Verstoß ist ein Umsetzungsdefizit des Mitgliedstaats (`mitgliedstaatUmsetzungKonformArt13Abs3`). Flankierend greifen Anhang I Nr. 26 UGP-RL (hartnäckiges Ansprechen von Verbrauchern) und Art. 7 Abs. 2 RL 2000/31/EG (Robinsonlisten). Parallel lässt Art. 12 Abs. 4 den Schutz juristischer Personen in Teilnehmerverzeichnissen dem nationalen Recht. Ob Beschäftigte als Nutzer eines Unternehmensanschlusses über Abs. 1 geschützt sind, hat der EuGH nicht entschieden.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell gibt für juristische Personen außerhalb von Abs. 4 ehrlich `.offen` aus und bildet nationale B2B-Regime, Opt-out-Register und Sanktionen nicht ab. Die Mitgliedstaatswahl nach Abs. 3 ist expliziter Parameter ohne Vorgabewert.

---

<a id="eu-bef-078"></a>
### EU-BEF-078 — Weite Aufbewahrungsbefugnis in Art. 15 Abs. 1 Satz 2 vs. EuGH-Verbot allgemeiner Vorratsdatenspeicherung (Tele2, La Quadrature du Net)

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`)
- **Normstelle:** Art. 15 Abs. 1 Satz 1–2
- **Fassung / Stand:** Konsolidierte Fassung vom 19. 12. 2009 (Stand `002.007`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/GeltungUndVertraulichkeit.lean` (`theorem art15_katalog_und_vorratsdatenspeicherung`)
- **Externe Belege:** EuGH, Urteil vom 21. 12. 2016, verb. Rs. C-203/15 und C-698/15 (*Tele2 Sverige*), ECLI:EU:C:2016:970; EuGH, Urteil vom 6. 10. 2020, verb. Rs. C-511/18, C-512/18 und C-520/18 (*La Quadrature du Net*), ECLI:EU:C:2020:791; EuGH, Urteil vom 20. 9. 2022, verb. Rs. C-793/19 und C-794/19 (*SpaceNet*), ECLI:EU:C:2022:702; EuGH, Urteil vom 30. 4. 2024, Rs. C-470/21 (*La Quadrature du Net II*), ECLI:EU:C:2024:370; EuGH, Urteil vom 29. 1. 2008, Rs. C-275/06 (*Promusicae*), ECLI:EU:C:2008:54; EuGH, Urteil vom 17. 6. 2021, Rs. C-597/19 (*Mircom*), ECLI:EU:C:2021:492.
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 15 Abs. 1 Satz 2 können die Mitgliedstaaten vorsehen, „dass Daten aus den in diesem Absatz aufgeführten Gründen während einer begrenzten Zeit aufbewahrt werden“; zu diesen Gründen gehört auch die „Verhütung, Ermittlung, Feststellung und Verfolgung von Straftaten“. Auslösefall: Ein Gesetz ordnet die allgemeine und unterschiedslose Speicherung aller Verkehrs- und Standortdaten für zehn Wochen zur Strafverfolgung an. Der Wortlaut deckt Zweck und Befristung, nach EuGH ist die Maßnahme unzulässig (`.nein`); zulässig sind dieselbe Speicherung nur bei ernster Bedrohung der nationalen Sicherheit (`.ja`) und die allgemeine Speicherung der Quell-IP-Adressen unter strengen Garantien (`.ja`, ohne Garantien `.nein`).
- **Wirkung & Begründung (AK-2):** Ursache ist die Abweichung zwischen weitem Normtext und gefestigter EuGH-Rechtsprechung (`U`). Das angewandte Recht ist durch den EuGH geklärt, der Normtext lässt die Grenzen aber nicht erkennen (`W2`, Transparenzrisiko).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der EuGH legt Art. 15 Abs. 1 im Licht der Art. 7, 8, 11 und 52 Abs. 1 GRCh als eng auszulegende Ausnahme aus (*Tele2 Sverige*, *La Quadrature du Net*, bestätigt in *SpaceNet*) und lässt allgemeine Quell-IP-Speicherung unter strikter Datentrennung zu (*La Quadrature du Net II*). Der Katalog des Art. 15 Abs. 1 Satz 1 ist abschließend (Art. 4, 7, 11, 12 und 13 sind nicht beschränkbar). Die Durchsetzung von Rechten Dritter über den Verweis auf Art. 13 Abs. 1 RL 95/46/EG (heute Art. 23 DSGVO) betrifft nach *Promusicae* und *Mircom* die Offenlegung rechtmäßig vorhandener Daten, keine eigene Grundlage für eine allgemeine Speicherung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Verhältnismäßigkeit, Grundrechtswahrung, Bedrohungslage und Garantien sind `Option Bool`-Eingaben. Gezielte Speicherung, umgehende Sicherung und Identitätsdaten sind nur grob über `keineAllgemeineVorratsspeicherung` erfasst.

---

<a id="eu-bef-079"></a>
### EU-BEF-079 — Endgeräteschutz des Art. 5 Abs. 3 reicht über Art. 3 und den Personenbezug hinaus (Planet49)

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`) & DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 5 Abs. 3 vs. Art. 1 Abs. 1 und Art. 3; DSGVO Art. 2 Abs. 1
- **Fassung / Stand:** ePrivacy-RL konsolidiert 19. 12. 2009 (Stand `002.007`) & DSGVO konsolidiert 4. 5. 2016, Stand 10. 12. 2026; Prüftermin: Abschluss des Digital-Omnibus-Verfahrens (Kommissionsvorschlag vom 19. 11. 2025 zur Neuregelung des Endgerätezugriffs in Art. 5 Abs. 3 bzw. einem neuen Art. 88a DSGVO)
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/GeltungUndVertraulichkeit.lean` (`theorem art5_3_greift_jenseits_art3_bei_reinem_iss_ohne_personenbezug`, `theorem art5_3_greift_auch_ohne_dsgvo_personenbezug`, `theorem planet49_vorangekreuzt_nie_wirksam`)
- **Externe Belege:** EuGH, Urteil vom 1. 10. 2019, Rs. C-673/17 (*Planet49*), ECLI:EU:C:2019:801, Rn. 68–71 (Personenbezug unerheblich) und Rn. 52–65 (vorangekreuztes Kästchen); Vorschlag der Kommission zum Digital-Omnibus vom 19. 11. 2025 (Verfahrensstand Dezember 2026: nicht verabschiedet).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 beschränkt den Anwendungsbereich auf „die Verarbeitung personenbezogener Daten in Verbindung mit der Bereitstellung öffentlich zugänglicher elektronischer Kommunikationsdienste“, während Art. 5 Abs. 3 jede „Speicherung von Informationen oder der Zugriff auf Informationen, die bereits im Endgerät eines Teilnehmers oder Nutzers gespeichert sind“ erfasst. Auslösefall: Ein Webshop ohne Kommunikationsdienst setzt ein Analyse-Cookie mit nicht personenbezogener Kennung. Der Vorgang liegt außerhalb von Art. 3 und außerhalb der DSGVO (`.nein`), ist nach Art. 5 Abs. 3 aber ohne Einwilligung oder mit vorangekreuztem Kästchen unzulässig (`.nein`) und erst mit aktiver informierter Einwilligung zulässig (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache ist die Spannung zwischen der allgemeinen Geltungsnorm und dem eigenständigen Schutzbereich des Art. 5 Abs. 3, die erst die EuGH-Rechtsprechung auflöst (`U`). Das angewandte Recht ist geklärt; aus dem Normtext allein ist die Reichweite nicht ablesbar (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 5 Abs. 3 richtet sich nicht an Anbieter elektronischer Kommunikationsdienste, sondern an jede speichernde oder zugreifende Stelle. Nach *Planet49* schützt die Vorschrift die Privatsphäre unabhängig davon, ob personenbezogene Daten betroffen sind; dieselbe Entscheidung schließt vorangekreuzte Kästchen als Einwilligung aus. Die Ausnahmen des Art. 5 Abs. 3 Satz 2 (alleinige Nachrichtenübertragung, unbedingte Erforderlichkeit für einen ausdrücklich gewünschten Dienst) bleiben eng. Der Digital-Omnibus-Vorschlag kann die Rechtslage ändern.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `planet49_art5_3_unabhaengig_von_personenbezug` ist nur eine Strukturprüfung per `rfl`; der Befund stützt sich auf die nicht trivialen Sätze mit universellem Art.-3-Ausschluss für reine Dienste der Informationsgesellschaft. Das Merkmal „unbedingt erforderlich“ und der Informationsumfang bleiben `Option Bool`.

---

<a id="eu-bef-080"></a>
### EU-BEF-080 — Strengeres Datenpannen-Sonderregime für Kommunikationsdienste (keine Risikoschwelle, 24 h, behördliche Zufriedenheit) gegenüber Art. 33–34 DSGVO

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG (`02002L0058-20091219`) & Durchführungsverordnung (EU) Nr. 611/2013 (`32013R0611`) & DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 4 Abs. 3 UAbs. 1–3 i.V.m. VO 611/2013 Art. 2 Abs. 1–3, Art. 3 Abs. 1, 5 und 7, Art. 4 Abs. 1–2 vs. DSGVO Art. 33 Abs. 1, Art. 34 Abs. 1 und 3, Art. 95
- **Fassung / Stand:** ePrivacy-RL konsolidiert 19. 12. 2009, VO (EU) Nr. 611/2013 (ABl. L 173 vom 26. 6. 2013, in Kraft seit 25. 8. 2013), DSGVO konsolidiert 4. 5. 2016, Stand 10. 12. 2026; Prüftermin: Abschluss des Digital-Omnibus-Verfahrens (Kommissionsvorschlag vom 19. 11. 2025 u. a. zu Art. 33 DSGVO und einer einheitlichen Meldestelle)
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/DatenUndSicherheit.lean` (`theorem art4_3_strenger_als_dsgvo_art33_ohne_risikoschwelle`, `theorem art4_3_vo611_schutzmassnahmen_und_dsgvo_art34_vergleich`, `theorem meldefrist_grenzen_24h_vs_72h`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 2 Abs. 1 VO (EU) Nr. 611/2013 gilt: „Der Betreiber benachrichtigt die zuständige nationale Behörde von allen Verletzungen des Schutzes personenbezogener Daten.“ Die Frist beträgt „binnen 24 Stunden nach Feststellung der Verletzung, soweit dies möglich ist“. Art. 33 Abs. 1 DSGVO befreit dagegen, wenn „die Verletzung des Schutzes personenbezogener Daten voraussichtlich nicht zu einem Risiko für die Rechte und Freiheiten natürlicher Personen führt“, und verlangt die Meldung möglichst binnen 72 Stunden. Auslösefall: (1) Eine Panne ohne Risiko ist für den Kommunikationsdienst meldepflichtig (`.ja`), nach DSGVO nicht (`.nein`); (2) eine mögliche, aber erst nach 25 Stunden erstattete Meldung ist nach VO 611/2013 verspätet (`.nein`), nach DSGVO noch innerhalb der Regelfrist; (3) eine Panne mit wahrscheinlicher Beeinträchtigung, aber ohne hohes Risiko löst die Teilnehmerbenachrichtigung aus (`.ja`), nach Art. 34 Abs. 1 DSGVO nicht (`.nein`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein Systembruch zwischen zwei parallelen Datenpannenregimen desselben Unionsrechts (`K`). Die Asymmetrie ist eine bewusste Sonderregel, deren Anwendungsbereich Art. 95 DSGVO bestimmt (`W2`); ein und derselbe Anbieter unterliegt je nach Verarbeitungsvorgang (Kommunikationsdienst oder sonstige Verarbeitung) unterschiedlichen Schwellen und Fristen, seit dem 21. 12. 2020 auch nummernunabhängige interpersonelle Kommunikationsdienste (vgl. [EU-BEF-076](#eu-bef-076)).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 95 DSGVO erlegt keine zusätzlichen Pflichten auf, „soweit sie besonderen in der Richtlinie 2002/58/EG festgelegten Pflichten unterliegen, die dasselbe Ziel verfolgen“. Die Befreiung von der Teilnehmerbenachrichtigung setzt voraus, dass der Betreiber „zur Zufriedenheit der zuständigen nationalen Behörde nachgewiesen hat“, dass die Daten unverständlich gemacht wurden (Art. 4 Abs. 1–2 VO 611/2013); eine Entsprechung zu Art. 34 Abs. 3 Buchst. b DSGVO fehlt. Art. 3 Abs. 7 VO 611/2013 erlaubt nur übergangsweise „Bekanntmachungen in großen nationalen oder regionalen Medien“ bei nicht ermittelbaren Betroffenen und lässt die Pflicht zur Einzelbenachrichtigung bestehen; Art. 3 Abs. 5 erlaubt den Aufschub mit Zustimmung der Behörde. EuGH-Rechtsprechung zum Verhältnis liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Inhalte der Anhänge I und II VO 611/2013 sowie Art. 3 Abs. 5 und 7 sind nicht modelliert. Die Fristprüfung über 24 Stunden hinaus bei Unmöglichkeit ist im Modell keine Grundlage dieses Befunds.

---

<a id="eu-bef-081"></a>
### EU-BEF-081 — Verbandsklagen-RL Anhang I Nr. (10) erfasst nur Art. 4–8 und 13 — Standortdaten (Art. 9), Anrufweiterschaltung (Art. 11) und Teilnehmerverzeichnisse (Art. 12) ausgeklammert

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG (`02002L0058-20091219`) i.V.m. Verbandsklagen-RL (EU) 2020/1828 (`02020L1828-20260802`)
- **Normstelle:** RL (EU) 2020/1828 Anhang I Nr. (10) i.V.m. Art. 2 Abs. 1; RL 2002/58/EG Art. 9 bis 12 und Art. 15 Abs. 2
- **Fassung / Stand:** ePrivacy-RL konsolidiert 19. 12. 2009 & Verbandsklagen-RL konsolidiert 2. 8. 2026, Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/DirektwerbungUndDurchsetzung.lean` (`theorem verbandsklagen_anhangI_nr10_eprivacy_asymmetrie`)
- **Externe Belege:** Art. 80 Abs. 2 und Art. 94 Abs. 2 DSGVO; EuGH, Urteil vom 28. 4. 2022, Rs. C-319/20 (*Meta Platforms Ireland*), ECLI:EU:C:2022:322.
- **Sachverhalt & Auslösefall (AK-3):** Anhang I Nr. (10) der Verbandsklagen-RL nennt die RL 2002/58/EG nur mit „Artikel 4 bis 8 und Artikel 13“. Auslösefall: Ein Kommunikationsanbieter verkauft Standortdaten ohne Einwilligung (Art. 9) oder nimmt Teilnehmer ohne Vorabinformation in ein Verzeichnis mit Umkehrsuche auf (Art. 12). Eine unionsrechtlich gebotene Verbandsklage nach Art. 2 Abs. 1 ist nicht eröffnet (`.nein`), während Verstöße desselben Anbieters gegen Art. 5 Abs. 3, Art. 6 oder Art. 13 erfasst sind (`.ja`, auch bei vor Klageerhebung eingestellten Verstößen).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Schutzlücke durch selektive Anhangsaufnahme (`L`). Die Auswahl ist eine bewusste Entscheidung des Gesetzgebers und lässt nationale Erweiterungen zu; sie trifft aber mit den Standortdaten eine besonders eingriffsintensive Datenkategorie (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Mitgliedstaaten können den Anwendungsbereich nach ErwG 18 RL (EU) 2020/1828 auf weitere Vorschriften erstrecken. Über Art. 15 Abs. 2 RL 2002/58/EG, der „Die Bestimmungen des Kapitels III der Richtlinie 95/46/EG über Rechtsbehelfe, Haftung und Sanktionen“ für anwendbar erklärt, i.V.m. Art. 94 Abs. 2 DSGVO kommt ein Rückgriff auf die Rechtsbehelfe der DSGVO einschließlich der Verbandsvertretung nach Art. 80 DSGVO in Betracht (vgl. EuGH *Meta Platforms Ireland* zur Klagebefugnis von Verbraucherverbänden); ob dieser Weg Verstöße gegen Art. 9 bis 12 trotz Art. 95 DSGVO erfasst, ist ungeklärt. Art. 10 regelt Durchbrechungen und ist als eigene Schutznorm nicht betroffen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell bildet die Anhangsaufnahme artikelgenau ab (`inVerbandsklagenAnhangINr10`) und koppelt sie an `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2` ohne nationale Erweiterung; Art. 80 DSGVO und Art. 15 Abs. 2 sind nicht modelliert.

---

<a id="eu-bef-082"></a>
### EU-BEF-082 — Sprachfassungsdivergenz in Art. 13 Abs. 4: DE/FR/ES „elektronische Nachrichten“ vs. EN/IT/NL/PL „electronic mail“ bei Live- und Automatenanrufen mit verschleierter Anrufernummer

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`) und Erstfassung (`32002L0058`)
- **Normstelle:** Art. 13 Abs. 4 i.V.m. Art. 2 Buchst. d und h, ErwG 40 und 43
- **Fassung / Stand:** Konsolidierte Fassung vom 19. 12. 2009 (Stand `002.007`) & Erstfassung ABl. L 201 vom 31. 7. 2002 (Erwägungsgründe), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/DirektwerbungUndDurchsetzung.lean` (`theorem art13_4_sprachdivergenz_n1_elektronische_nachricht_vs_email`)
- **Externe Belege:** Konsolidierte Fassung `02002L0058-20091219` in EN, FR, ES, IT, NL und PL (EUR-Lex `https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219`, Abruf über CELLAR am 10. 12. 2026): Art. 13 Abs. 4 EN „the practice of sending electronic mail for the purposes of direct marketing“, IT „inviare messaggi di posta elettronica“, NL „verboden e-mail te verzenden“, PL „wysyłania poczty elektronicznej“ (jeweils der in Art. 2 Buchst. h definierte Begriff) gegenüber FR „émettre des messages électroniques“ und ES „enviar mensajes electrónicos“ (Art. 2 Buchst. h dort: „courrier électronique“ bzw. „correo electrónico“); Erstfassung EN ErwG 40 „e-mails, including SMS messages“ und ErwG 43 „false return addresses or numbers“.
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung lautet: „Auf jeden Fall verboten ist die Praxis des Versendens elektronischer Nachrichten zu Zwecken der Direktwerbung“ mit verschleierter Absenderidentität; „Nachricht“ ist nach Art. 2 Buchst. d jede über einen öffentlich zugänglichen Kommunikationsdienst ausgetauschte Information. EN, IT, NL und PL verwenden dagegen den in Art. 2 Buchst. h definierten Begriff der elektronischen Post, also „jede über ein öffentliches Kommunikationsnetz verschickte Text-, Sprach-, Ton- oder Bildnachricht, die im Netz oder im Endgerät des Empfängers gespeichert werden kann, bis sie von diesem abgerufen wird“. Auslösefall: Ein menschlicher oder automatischer Werbeanruf mit gefälschter oder unterdrückter Anrufernummer an einen Verbraucher in einem Opt-out-Mitgliedstaat oder an ein Unternehmen ist nach DE/FR/ES absolut verboten, nach EN/IT/NL/PL von Art. 13 Abs. 4 nicht erfasst. SMS, MMS, Messenger- und Sprachboxnachrichten sind dagegen in allen Fassungen elektronische Post (ErwG 40: „elektronische Post, einschließlich SMS“), sodass dort keine Divergenz besteht.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Sprachfassungsabweichung im Tatbestand (`S`). Eine Umleitungs- oder Auffangnorm fehlt; die einheitliche Auslegung ist offen. ErwG 43 nennt in allen Fassungen ausdrücklich „falscher Absenderadressen oder Anrufernummern“ (EN *numbers*) und stützt die weite Lesart; die engen Fassungen verwenden im verfügenden Teil jedoch einen definierten Begriff (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der EuGH hat die Frage nicht entschieden; bei abweichenden Sprachfassungen legt er nach Systematik und Zweck aus. Für die weite Lesart sprechen ErwG 43 und der Zweck, Identitätsverschleierung bei unerbetener Werbung umfassend zu unterbinden; für die enge Lesart spricht, dass auch FR und ES in Art. 13 Abs. 1 und 2 sowie in Art. 2 Buchst. h den engeren Begriff der elektronischen Post verwenden und in Abs. 4 bewusst davon abweichen könnten. Art. 8 Abs. 1 gibt dem Anrufer ein Recht zur Rufnummernunterdrückung; Anhang I Nr. 26 UGP-RL erfasst nur hartnäckiges Ansprechen von Verbrauchern, nationales Recht kann weitergehende Verbote vorsehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell (`LesartArt13Abs4Medium`, `art13_4_sprachdivergenz_n1_elektronische_nachricht_vs_email`) ordnet speicherbare Nachrichten (E-Mail, SMS, MMS, Messenger, Sprachbox gem. Art. 2 Buchst. h und ErwG 40) in beiden Lesarten Art. 13 Abs. 4 zu und grenzt die Sprachdivergenz exakt auf nicht speicherbare menschliche Live-Anrufe und Automatenanrufe mit verschleierter Anrufernummer ein.

---

<a id="eu-bef-083"></a>
### EU-BEF-083 — Amtssprachen-Divergenz DE (`≤ 240`/`120` Min.) vs. EN/FR (`< 240`/`120` Min.) an der Grenzminute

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

---

<a id="eu-bef-084"></a>
### EU-BEF-084 — Transparenzbruch zwischen Verordnungswortlaut (kein Art. 7 bei Verspätung) und EuGH-*Sturgeon*

- **Rechtsakt / CELEX:** Fluggastrechte-VO (EG) Nr. 261/2004 (`32004R0261`)
- **Normstelle:** Art. 6 Abs. 1 i.V.m. Art. 7
- **Fassung / Stand:** ABl. L 46 vom 17. 2. 2004 (`32004R0261`), Stand 10. 12. 2026; Geltung bis: 22. 10. 2027 (Änderungs-VO (EU) 2026/2202 veröffentlicht 2. 10. 2026, gilt ab 23. 10. 2027; Abgleich ausstehend)
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Flug/AnnullierungUndVerspaetung.lean` (`theorem wortlaut_vs_sturgeon_weichen_ab`, `theorem verspaetung_ausgleich_massgeblich_grenzen`, `theorem lesarten_einig_unter_drei_stunden`)
- **Sachverhalt & Auslösefall (AK-3):** Erreicht ein nicht annullierter Flug sein Endziel mit mindestens `180 Minuten` (3 Stunden) Ankunftsverspätung (ohne außergewöhnliche Umstände nach Art. 5 Abs. 3), verweist der kodifizierte Wortlaut von Art. 6 Abs. 1 ausschließlich auf Betreuung (Art. 9) und ab 5 Stunden Abflugverspätung auf Erstattung (Art. 8), niemals aber auf die Ausgleichszahlung nach Art. 7. Nach gefestigter EuGH-Rechtsprechung (*Sturgeon*, C-402/07; *Nelson*, C-581/10) steht Fluggästen ab exakt 180 Min. Ankunftsverspätung gleichwohl Art. 7 zu.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Abweichung zwischen kodifiziertem Verordnungswortlaut und richterlicher Rechtsfortbildung (`U`). Die Wirkung ist `W2`, weil im *angewandten* Unionsrecht seit *Sturgeon* und *Nelson* gerade keine Schutzlücke besteht — es liegt ein reines Transparenz- und Rechtsanwendungsrisiko bei rein wortlautbasierter Lektüre oder Automatisierung der noch bis 22. 10. 2027 geltenden Fassung vor (ab 23. 10. 2027 greift die am 2. 10. 2026 im Amtsblatt veröffentlichte Änderungs-VO (EU) 2026/2202).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ursprünglich wohl bewusste Beschränkung von Art. 7 auf Annullierung/Nichtbeförderung im Text von 2004, vom EuGH jedoch aus Gleichbehandlungsgründen (Art. 20 GRCh) durch ständige Rechtsprechung (*Sturgeon* 2009, *Nelson* 2012) korrigiert. Unter 180 Min. Ankunftsverspätung stimmen Wortlaut und Rechtsprechung überein (`lesarten_einig_unter_drei_stunden`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell kennzeichnet `Lesart.eughSturgeon` klar als allein maßgebliches geltendes Unionsrecht und führt `Lesart.wortlautArt6` ausschließlich zur Dokumentation der Abweichung ab 180 Minuten mit.

---

<a id="eu-bef-085"></a>
### EU-BEF-085 — Art. 4 Abs. 2 Buchst. c DE verlangt unter den Empfängerangaben die LEI des Zahlers statt des Zahlungsempfängers (EN »payee«, FR »bénéficiaire de fonds«)

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 4 Abs. 2 Buchst. c i.V.m. Art. 4 Abs. 1 Buchst. d
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`; Berichtigung R(02) vom 3. 12. 2025 nur SPA), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/GeldtransfersUndSchwellen.lean` (`theorem art4_abs2c_de_vs_enFr_lei_divergenz`)
- **Externe Belege:** EN- und FR-Fassung der VO (EU) 2023/1113 (ELI http://data.europa.eu/eli/reg/2023/1113/oj), Art. 4 Abs. 2 Buchst. c: »the current LEI of the payee or, in its absence, any available equivalent official identifier« bzw. »l’IEJ actuel du bénéficiaire de fonds ou, en son absence, tout identifiant officiel équivalent disponible«; Art. 4 Abs. 1 Buchst. d: »the current LEI of the payer« bzw. »l’IEJ actuel du donneur d’ordre«. Berichtigung 32023R1113R(01) (nur DEU) korrigiert allein den Titel („Richtlinie“ → „Verordnung“), R(02) nur SPA.
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 2 regelt, welche Angaben „zum Zahlungsempfänger“ zu übermitteln sind. Die deutsche Fassung verlangt unter Buchst. c jedoch „die aktuelle LEI des Zahlers oder, in Ermangelung dessen, eine verfügbare gleichwertige amtliche Kennung“ und wiederholt damit Art. 4 Abs. 1 Buchst. d, während EN und FR die LEI des Zahlungsempfängers verlangen. Auslösefall: Das Nachrichtenformat hat das Feld, der Zahler stellt seinem ZDL die LEI des empfangenden Unternehmens bereit, übermittelt wird nur die Zahler-LEI. Nach dem deutschen Wortlaut ist Abs. 2 erfüllt (`true`), nach EN/FR nicht (`false`). Umgekehrt verfehlt ein Datensatz ohne die bereitgestellte Zahler-LEI nach dem deutschen Wortlaut auch Abs. 2 (`false`), nach EN/FR nur Abs. 1 Buchst. d (`true`); beide Richtungen beweist `art4_abs2c_de_vs_enFr_lei_divergenz`.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Übersetzungsfehler der deutschen Fassung (`S`). Eine Umleitungs- oder Auffangnorm besteht nicht; die einzige deutsche Berichtigung betrifft nur den Titel. Die Wirkung ist `W2`: Das Ergebnis hängt an der einheitlichen Auslegung der Sprachfassungen. Überschrift von Abs. 2, die Doppelung mit Abs. 1 Buchst. d und EN/FR führen klar zur Empfänger-LEI, bis zu einer Berichtigung bleibt aber ein Transparenzrisiko für Verpflichtete, die nur die deutsche Fassung anwenden (vergleichbar EU-BEF-044).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Gleichrangigkeit der Sprachfassungen und einheitliche Auslegung nach Systematik und Zweck (EuGH C-283/81 *CILFIT*, Rn. 18; C-30/77 *Bouchereau*, Rn. 13–14). Die Zahler-LEI ist nach Art. 4 Abs. 1 Buchst. d ohnehin geschuldet; die Empfänger-LEI steht unter zwei Bedingungen (Feld im Nachrichtenformat vorhanden, vom Zahler bereitgestellt). Der Empfänger- und der zwischengeschaltete ZDL prüfen LEIs ohnehin nicht (EU-BEF-086), sodass der Fehler nachgelagert nicht auffällt; sanktionsrechtlich bleibt Art. 29 Buchst. a (wiederholte oder systematische Nichtübermittlung nach Art. 4). EuGH-Rechtsprechung zu dieser Stelle fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Beide Lesarten sind in `LesartArt4Abs2BuchstC` abgebildet; das Modell entscheidet nicht zwischen ihnen. Feldexistenz und Bereitstellung durch den Zahler sind `Bool`-Parameter. Der Fehler steht im Amtsblatttext, nicht im Modell.

---

<a id="eu-bef-086"></a>
### EU-BEF-086 — Erkennungs- und Reaktionspflichten von Empfänger- und zwischengeschalteten ZDL (Art. 7, 8, 11, 12) erfassen die LEI nach Art. 4 Abs. 1 Buchst. d und Abs. 2 Buchst. c nicht

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 7 Abs. 2 Buchst. b–c, Art. 8 Abs. 1 UAbs. 2, Art. 11 Abs. 2 Buchst. b–c und Art. 12 Abs. 1 UAbs. 2 i.V.m. Art. 4 Abs. 1 Buchst. d und Abs. 2 Buchst. c
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/GeldtransfersUndSchwellen.lean` (`theorem art7_11_lei_nicht_in_erkennungspflicht`)
- **Externe Belege:** EN Art. 7 Abs. 2 Buchst. b und Art. 11 Abs. 2 Buchst. b »the information referred to in Article 4(1), points (a), (b) and (c), and Article 4(2), points (a) and (b)« (ELI http://data.europa.eu/eli/reg/2023/1113/oj); EBA/GL/2024/11 (Leitlinien nach Art. 36 zu Art. 7, 8, 11 und 12) als Soft Law.
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 1 Buchst. d und Abs. 2 Buchst. c verpflichten den Zahler-ZDL, die LEI (oder eine gleichwertige amtliche Kennung) mitzuschicken, wenn das Feld vorhanden ist und der Zahler sie bereitgestellt hat. Die Erkennungspflicht des Empfänger-ZDL bei Drittlandsbezug erfasst dagegen nur „die in Artikel 4 Absatz 1 Buchstaben a, b und c und in Artikel 4 Absatz 2 Buchstaben a und b genannten Angaben“ (Art. 7 Abs. 2 Buchst. b–c); Art. 8 Abs. 1 UAbs. 2, Art. 11 Abs. 2 und Art. 12 Abs. 1 UAbs. 2 verwenden dieselbe Liste. Auslösefall: Ein Zahler-ZDL in der Union sendet über einen zwischengeschalteten ZDL in der Union 5 000 EUR an einen Empfänger-ZDL im Drittland; Feld vorhanden, beide LEIs bereitgestellt, beide fehlen. Der Zahler-ZDL verletzt Art. 4, der zwischengeschaltete ZDL muss den Mangel nach Art. 11 Abs. 2 Buchst. b weder erkennen noch nach Art. 12 darauf reagieren. `art7_11_lei_nicht_in_erkennungspflicht` beweist für diesen Datensatz Art.-4-Vollständigkeit `false` und Mangelerkennung `false`.
- **Wirkung & Begründung (AK-2):** Ursache ist die Asymmetrie zwischen Übermittlungs- und Erkennungspflicht (`K`). Die Wirkung ist `W2`: Die Auslassung zieht sich einheitlich durch Art. 7, 8, 11 und 12 und spricht für eine bewusste Entscheidung, weil die LEI-Pflicht an Bedingungen hängt, die der nachgelagerte ZDL nicht sehen kann (Feld im Format, Bereitstellung durch den Zahler). Die Übermittlungspflicht und das Ausführungsverbot des Zahler-ZDL (Art. 4 Abs. 6) bleiben unberührt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Gegenbild bei Kryptowerten: Der Begünstigten-CASP prüft nach Art. 16 Abs. 1 „die in Artikel 14 Absätze 1 und 2 genannten Angaben“, also einschließlich der LEI (Art. 14 Abs. 1 Buchst. e, Abs. 2 Buchst. d). Art. 29 Buchst. a sanktioniert die wiederholte oder systematische Nichtübermittlung durch den Zahler-ZDL; Art. 9 und 13 machen fehlende Angaben allgemein zum Faktor der Verdachtsbewertung. Gesetzgebungsmaterialien zu einer anderen Absicht liegen nicht vor; EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `erkennungsPflichtDatensatzDrittlandArt7_11` bildet genau die verwiesenen Buchstaben ab. Dass Art. 4–6 Zahler-ZDL außerhalb der Union nicht binden, ist gesondert modelliert (`.keineZahlerZdlPflichtAusserhalbUnion`). Die Auslassung steht im Normtext.

---

<a id="eu-bef-087"></a>
### EU-BEF-087 — Zwischengeschaltete CASP prüfen nach Art. 20 und Art. 21 Abs. 1 UAbs. 2 nur Art. 14 Abs. 1 Buchst. a–c: Anschrift, Ausweis- oder Geburtsdaten (Buchst. d) und LEI fallen heraus

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 20 und Art. 21 Abs. 1 UAbs. 2 i.V.m. Art. 14 Abs. 1 Buchst. d–e und Abs. 2 Buchst. d
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/KryptowerteTravelRule.lean` (`theorem art20_de_vs_enFr_timing_und_buchstD_luecke`, `theorem art14_vollstaendig_impliziert_art20_daten_ok`)
- **Externe Belege:** EN Art. 20 und Art. 21 Abs. 1 UAbs. 2 »Article 14(1), points (a), (b) and (c), and Article 14(2), points (a), (b) and (c)«, FR »article 14, paragraphe 1, points a), b) et c), et … article 14, paragraphe 2, points a), b) et c)« (ELI http://data.europa.eu/eli/reg/2023/1113/oj).
- **Sachverhalt & Auslösefall (AK-3):** Art. 20 verpflichtet den zwischengeschalteten CASP zu Verfahren, mit denen er feststellen kann, ob „die in Artikel 14 Absatz 1 Buchstaben a, b und c sowie in Artikel 14 Absatz 2 Buchstaben a, b und c genannten Angaben“ übermittelt wurden; Art. 21 Abs. 1 UAbs. 2 knüpft die Reaktionspflicht an dieselbe Liste. Anschrift, Dokumenten- und Kundennummer oder Geburtsdaten des Originators (Art. 14 Abs. 1 Buchst. d) sowie beide LEIs (Abs. 1 Buchst. e, Abs. 2 Buchst. d) fallen heraus. Auslösefall: Ein CASP in der Union leitet einen Transfer zwischen zwei Drittlands-Anbietern weiter; Name, DLT-Adressen und Kontonummern sind vorhanden, Anschrift und Ausweis- bzw. Geburtsdaten fehlen. Der Datensatz verfehlt Art. 14 Abs. 1 (`false`), Art. 20 meldet keinen Mangel (`false`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Asymmetrie zwischen Art. 14 Abs. 1 (Buchst. a–e) und Art. 20/21 (Buchst. a–c) (`K`). Die Wirkung ist `W2`: Echt ungeprüft bleibt der Mangel nur, wenn Originator- und Begünstigtenseite außerhalb der Union liegen. Ist der Begünstigten-CASP in der Union, prüft er nach Art. 16 Abs. 1 und Art. 17 Abs. 1 die vollständigen Angaben; ein Originator-CASP in der Union darf nach Art. 14 Abs. 8 nicht ausführen; Art. 19 verpflichtet den zwischengeschalteten CASP, alle erhaltenen Angaben weiterzugeben und aufzubewahren.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für eine planwidrige Verschiebung spricht die Fiat-Parallele: Art. 11 Abs. 2 Buchst. b erfasst „Artikel 4 Absatz 1 Buchstaben a, b und c“ und damit die Anschrift (Art. 4 Abs. 1 Buchst. c); in Art. 14 Abs. 1 steht die Anschrift wegen der zusätzlichen DLT-Buchstaben erst unter Buchst. d, bei Abs. 2 wurde die Liste dagegen auf a–c erweitert. Gegen eine bloß redaktionelle Lösung spricht, dass DE, EN und FR übereinstimmen und eine Auffangnorm im Wortlaut fehlt. EuGH-Rechtsprechung fehlt; die Fallgruppe ist schmal, deshalb kein `W3`.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `erkennungsDatensatzZwischengeschalteterCaspArt20` bildet Buchst. a–c einschließlich der Transaktionskennziffer nach Art. 14 Abs. 3 ab; `art14_vollstaendig_impliziert_art20_daten_ok` zeigt, dass ein Art.-14-vollständiger Datensatz keinen Fehlalarm auslöst. Ob Drittlands-Anbieter Art. 14 einhalten müssen, ist nicht Gegenstand des Modells.

---

<a id="eu-bef-088"></a>
### EU-BEF-088 — Art. 29 Buchst. c knüpft Mindestsanktionen an fehlende risikobasierte Verfahren zwischengeschalteter ZDL (Art. 12), nicht zwischengeschalteter CASP (Art. 21)

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 29 Buchst. c und d i.V.m. Art. 12, Art. 17 und Art. 21
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/DatenschutzSanktionenUndBruecken.lean` (`theorem art29_buchst_c_asymmetrie_zwischengeschalteter_casp_vs_zdl`)
- **Externe Belege:** EN Art. 29 Buchst. c TFR II »in breach of Article 8 or 12, or by a crypto-asset service provider to implement effective risk-based procedures, in breach of Article 17« (ELI http://data.europa.eu/eli/reg/2023/1113/oj); Vorgänger VO (EU) 2015/847 (aufgehoben durch Art. 39 TFR II), ELI http://data.europa.eu/eli/reg/2015/847/oj, Art. 18 Buchst. c »in breach of Articles 8 or 12« und Buchst. d »serious failure by an intermediary payment service provider to comply with Article 11 or 12«.
- **Sachverhalt & Auslösefall (AK-3):** Art. 29 Buchst. c verlangt Mindestsanktionen nach Art. 59 Abs. 2–3 RL (EU) 2015/849 beim „Versäumnis eines Zahlungsdienstleisters, wirksame risikobasierte Verfahren einzuführen, unter Verstoß gegen Artikel 8 oder 12“, bei CASP aber nur „unter Verstoß gegen Artikel 17“. Zwischengeschaltete CASP erfasst erst Buchst. d bei schwerwiegendem Verstoß „eines zwischengeschalteten Anbieters von Krypto-Dienstleistungen gegen Artikel 19, 20 oder 21“. Auslösefall: Ein zwischengeschalteter CASP richtet keine wirksamen risikobasierten Verfahren nach Art. 21 Abs. 1 ein, der Verstoß ist nicht schwerwiegend: Mindestkatalog nicht zwingend (`false`); derselbe Verstoß eines zwischengeschalteten ZDL gegen Art. 12 fällt unter Buchst. c (`true`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine redaktionelle Asymmetrie im Sanktionskatalog (`K`). Die Wirkung ist `W2`: Art. 28 Abs. 1 verpflichtet die Mitgliedstaaten, für Verstöße gegen die Verordnung überhaupt Sanktionen vorzusehen; offen ist nur, ob das Mindestniveau des Art. 59 Abs. 2–3 RL (EU) 2015/849 erreicht wird. Das hängt an der nationalen Umsetzung.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der Fiat-Teil übernimmt das Muster des Art. 18 Buchst. c–d VO (EU) 2015/847 unverändert (Art. 8 und 12 in Buchst. c); für CASP wurde nur Art. 17 ergänzt, die Parallele zu Art. 12 (Art. 21) fehlt. Das spricht für ein Versehen, belegt es aber nicht; eine bewusste Abstufung ist den Erwägungsgründen nicht zu entnehmen. Schwerwiegende Verstöße bleiben über Buchst. d erfasst. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `VerstossKategorieArt29` und `loestMindestsanktionArt29Aus` bilden den Katalog des Art. 29 ab; nationale Sanktionsvorschriften und Strafrechts-Opt-outs (Art. 28 Abs. 1 UAbs. 2) sind nicht modelliert.

---

<a id="eu-bef-089"></a>
### EU-BEF-089 — Eigentums- und Kontrollprüfung selbst gehosteter Adressen erst bei Einzeltransfer > 1 000 EUR, ohne Zusammenrechnung verbundener Transfers (anders als Art. 5–7)

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`)
- **Normstelle:** Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 vs. Art. 5 Abs. 2, Art. 6 Abs. 2 und Art. 7 Abs. 3–4 i.V.m. ErwG 30 und 39
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`; ErwG aus `32023R1113`), Stand 11. 12. 2026; Prüftermin: Bericht der Kommission nach Art. 37 Abs. 2 (fällig 1. 7. 2026)
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/KryptowerteTravelRule.lean` (`theorem self_hosted_verification_cliff_beidseitig`, `theorem self_hosted_smurfing_wortlaut_vs_fiat`, `theorem dreistufiger_schwellen_kontrast`)
- **Externe Belege:** EN Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 »in the case of a transfer of an amount exceeding EUR 1 000 to [from] a self-hosted address«, FR »dans le cas d’un transfert d’un montant supérieur à 1 000 EUR vers [depuis] une adresse auto-hébergée« (ELI http://data.europa.eu/eli/reg/2023/1113/oj). EBA/GL/2024/11 (Final Report, https://www.eba.europa.eu/sites/default/files/2024-07/6de6e9b9-0ed9-49cd-985d-c0834b5b4356/Travel%20Rule%20Guidelines.pdf): Abschnitt 4.2.2 (Rn. 17–20) zu verbundenen Transfers nur unter »Transfer of funds« für Art. 2 Abs. 5 Buchst. c, Art. 5 Abs. 2, Art. 6 Abs. 2 und Art. 7 Abs. 3; Feedback-Tabelle: »there is no equivalent provision for CASPs because Recital 30 of Regulation (EU) 2023/1113 is clear that all crypto-asset transfers are subject to the same requirements regardless of their amount«, CASP »are encouraged to apply the same considerations«; Rn. 81 »amounts to or exceeds EUR 1 000« gegenüber Überschrift 4.8.4 und Rn. 82 »above EUR 1 000«.
- **Sachverhalt & Auslösefall (AK-3):** Der Originator-CASP muss nur „bei einem Transfer an eine selbst gehostete Adresse, dessen Betrag 1 000 EUR übersteigt“, geeignete Maßnahmen zur Feststellung von Eigentum oder Kontrolle ergreifen (Art. 14 Abs. 5 UAbs. 2); Art. 16 Abs. 2 UAbs. 2 regelt die Gegenrichtung gleich. Die Fiat-Vorschriften erstrecken ihre Schwelle dagegen ausdrücklich auf Transfers, die in „mehreren Transfers, die verbunden zu sein scheinen“, erfolgen (Art. 5 Abs. 2 Buchst. a, Art. 7 Abs. 3; ähnlich Art. 6 Abs. 2, Art. 7 Abs. 4). Auslösefall: zwei verbundene Transfers à 600 EUR an dieselbe selbst gehostete Adresse. Fiat-Überprüfung `.ja`; Eigentumsprüfung nach Wortlaut `.nein`, nach teleologischer Zusammenrechnung `.ja`. Kante: 1 000 EUR `.nein`, 1 001 EUR `.ja`.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Schwellensprung ohne Verknüpfungsklausel (`G`). Die Wirkung ist `W2`, nicht `W3`: Der Gesetzgeber hat das Verknüpfungsprinzip für Kryptowerte bewusst durch Angabepflichten ab 0 EUR ersetzt; Einholen, Aufbewahren und individuelle Identifizierbarkeit gelten nach Art. 14 Abs. 5 UAbs. 1 und Art. 16 Abs. 2 UAbs. 1 für jeden Betrag. Aufteilen kann der Kunde, nicht der verpflichtete CASP; eine vom CASP selbst organisierte Aufteilung wäre missbräuchlich. Eine gezielte Ausschaltung durch den Normadressaten (Maßstab der `W3`-Fälle EU-BEF-001 bis EU-BEF-004) liegt daher nicht vor.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 30 nennt die Umgehung, „indem sie große Transaktionen in kleinere Beträge aufteilen“, und die Volatilität, „sodass die Berechnung verbundener Transaktionen ungenauer wird“, und folgert gleiche Anforderungen „für alle Kryptowertetransfers unabhängig von deren Betrag“; ErwG 39 und der Berichtsauftrag in Art. 37 Abs. 2 zeigen einen bewusst vorläufigen Kompromiss (keine planwidrige Lücke). Gegenregeln: betragsunabhängige Risikobewertung und -minderung nach Art. 19a RL (EU) 2015/849 (ab 10. 7. 2027 Art. 40 VO (EU) 2024/1624), laufende Überwachung und Verdachtsmeldung (Art. 13 Abs. 1 Buchst. d, Art. 33 RL (EU) 2015/849), EBA/GL/2024/11 Rn. 87–88 und das unionsrechtliche Missbrauchsverbot (EuGH C-255/02 *Halifax*; C-251/16 *Cussens*). Eine verbindliche Zusammenrechnung für CASP enthalten die EBA-Leitlinien nicht; als Soft Law könnten sie den Verordnungstext auch nicht erweitern. Die Abweichung in Rn. 81 (»amounts to or exceeds«) ändert die Schwelle der Verordnung („übersteigt“) nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartSmurfingSelfHosted` stellt Wortlaut und teleologische Zusammenrechnung nebeneinander; „geeignete Maßnahmen“ ist ein `Ergebnis`-Parameter, die Risikominderung nach Art. 19a RL (EU) 2015/849 eine eigene Prüfung (`selfHostedRisikominderungAmlErfuellt`). Die Euro-Umrechnung nach EBA/GL Rn. 82 ist nicht modelliert; Beträge sind ganze Euro.

---

<a id="eu-bef-090"></a>
### EU-BEF-090 — Art. 16 Abs. 4 erstreckt die AMLD4-Überprüfungsfiktion wörtlich auf die Eigentumsprüfung selbst gehosteter Adressen (Abs. 2), Art. 14 Abs. 7 nur auf Abs. 6

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`)
- **Normstelle:** Art. 16 Abs. 4 i.V.m. Abs. 2 UAbs. 2 und Abs. 3 vs. Art. 14 Abs. 5 UAbs. 2, Abs. 6 und 7 und ErwG 39
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`; ErwG aus `32023R1113`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/KryptowerteTravelRule.lean` (`theorem art16_abs4_vs_art14_abs7_asymmetrie`)
- **Externe Belege:** EN Art. 16 Abs. 4 »Verification as referred to in paragraphs 2 and 3 of this Article shall be deemed to have taken place«, FR »La vérification visée aux paragraphes 2 et 3 du présent article est réputée avoir eu lieu«; EN Art. 16 Abs. 2 UAbs. 2 »take adequate measures to assess whether that address is owned or controlled by the beneficiary«; EN ErwG 39 »should verify whether that self-hosted address is effectively owned or controlled by that client« (ELI http://data.europa.eu/eli/reg/2023/1113/oj); EBA/GL/2024/11 Rn. 83 (Prüfmethoden für den Originator- und den Begünstigten-CASP).
- **Sachverhalt & Auslösefall (AK-3):** Art. 14 Abs. 7 fingiert nur die Identitätsprüfung des Abs. 6: „Die in Absatz 6 dieses Artikels genannte Überprüfung gilt als ausgeführt“. Art. 16 Abs. 4 lautet dagegen in DE, EN und FR: „Die in den Absätzen 2 und 3 dieses Artikels genannte Überprüfung gilt als ausgeführt“ – und Abs. 2 UAbs. 2 enthält die Eigentums- und Kontrollprüfung der selbst gehosteten Quelladresse. Auslösefall: 1 500 EUR von einer selbst gehosteten Adresse an einen Bestandskunden mit Identitätsprüfung nach Art. 13 und Aufbewahrung nach Art. 40 RL (EU) 2015/849, ohne Eigentumsprüfung. Spiegelbildlich beim Originator-CASP gesperrt (`.nein`); beim Begünstigten-CASP nach systematischer Lesart `.nein`, nach Wortlaut fingiert (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Asymmetrie der beiden Fiktionsnormen (`K`). Die Wirkung ist `W2`: Ob Standard-KYC die Eigentumsprüfung beim Begünstigten-CASP ersetzt, hängt an der Auslegung; eine Auffangnorm fehlt, die Risikominderung nach Art. 19a RL (EU) 2015/849 besteht unabhängig davon.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für den Wortlaut spricht ErwG 39, der die Eigentumsprüfung selbst als Pflicht zu „überprüfen“ beschreibt (EN »verify«). Dagegen sprechen: Abs. 2 UAbs. 2 verlangt nur „geeignete Maßnahmen, um festzustellen“ (EN »assess«); jeder Begünstigte ist ohnehin Kunde mit Prüfung nach Art. 13 RL (EU) 2015/849, die Fiktion ließe Abs. 2 UAbs. 2 deshalb praktisch leerlaufen (*effet utile*); Art. 14 Abs. 7 regelt die Gegenrichtung ohne Erstreckung; EBA/GL/2024/11 Rn. 83 verlangt Prüfmethoden auch vom Begünstigten-CASP. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Beide Lesarten sind in `LesartArt16Abs4Fiktion` abgebildet; das Modell entscheidet nicht zwischen ihnen. Konkrete Prüfmethoden (z. B. Signaturnachweis) sind nicht modelliert, sondern ein `Ergebnis`-Parameter.

---

<a id="eu-bef-091"></a>
### EU-BEF-091 — Zwei DE-Abweichungen in Art. 20: nachträgliche Übermittlung („im Anschluss daran“) und „wohin“ statt »including where … to or from« bei selbst gehosteten Adressen

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`)
- **Normstelle:** Art. 20 i.V.m. Art. 14 Abs. 4, Art. 16 Abs. 1, Art. 19 und ErwG 41
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`; ErwG aus `32023R1113`), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/KryptowerteTravelRule.lean` (`theorem art20_de_vs_enFr_timing_und_buchstD_luecke`)
- **Externe Belege:** EN Art. 20 »has been submitted previously, simultaneously or concurrently with the transfer or batch file transfer of crypto-assets, including where the transfer is made to or from a self-hosted address«; FR »ont été fournies avant le transfert ou le transfert par lots de crypto-actifs, parallèlement à celui-ci ou en même temps que celui-ci, y compris lorsque le transfert est effectué vers ou depuis une adresse auto-hébergée«. Systematik: EN Art. 16 Abs. 1 »is included in, or follows, the transfer«, FR »sont incluses dans le transfert ou le transfert par lots de crypto-actifs, ou le suivent« (ELI http://data.europa.eu/eli/reg/2023/1113/oj).
- **Sachverhalt & Auslösefall (AK-3):** Nach der deutschen Fassung prüft der zwischengeschaltete CASP, ob die Angaben „vor dem Transfer bzw. Sammeltransfer von Kryptowerten, während des Transfers bzw. Sammeltransfers von Kryptowerten oder im Anschluss daran übermittelt wurden, sowie wohin der Transfer erfolgt oder ob er von einer selbst gehosteten Adresse stammt“. EN und FR kennen keine nachträgliche Übermittlung und beziehen die Schlussformel auf Transfers an oder von einer selbst gehosteten Adresse; die deutsche Fassung hat »including where« als „wohin“ übersetzt und die Richtung „an“ verloren. Auslösefall: Die Angaben folgen dem Transfer erst nach: Nach EN/FR liegt ein Mangel vor (`true`), nach dem deutschen Wortlaut nicht (`false`).
- **Wirkung & Begründung (AK-2):** Ursache sind zwei Übersetzungsabweichungen (`S`). Die Wirkung ist `W2`: Die Übermittlungspflicht selbst regeln Art. 14 Abs. 4 („vor dem Kryptowertetransfer, zeitgleich damit oder parallel dazu“) und Art. 19 („im Zuge des Transfers“); Art. 20 betrifft nur die Erkennung. Die deutsche Fassung kann aber so gelesen werden, dass der zwischengeschaltete CASP verspätete Angaben nicht als Mangel erkennen muss; zugleich erweitert sie die Erkennung auf das Ziel jedes Transfers und verengt die Self-Hosted-Formel auf die Herkunft.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 41: „Eine nachträgliche Übermittlung der vorgeschriebenen Angaben sollte nicht gestattet sein“; einheitliche Auslegung der Sprachfassungen (EuGH C-283/81 *CILFIT*, Rn. 18; C-30/77 *Bouchereau*, Rn. 13–14). Gegen eine eindeutige Auflösung spricht die Systematik: Art. 16 Abs. 1 lässt beim Begünstigten-CASP in allen drei Fassungen Angaben genügen, die dem Transfer folgen (DE „im Anschluss daran“, EN »or follows«, FR »ou le suivent«). Für den Originator-CASP sichern Art. 14 Abs. 4 und Abs. 8 den Zeitpunkt. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Zeitpunktabweichung ist in `LesartArt20Timing` abgebildet und bewiesen; die Richtungsformel („wohin“) ist nur im Dateikopf und in der Zitat-Dokumentation vermerkt und nicht modelliert.

---

<a id="eu-bef-092"></a>
### EU-BEF-092 — Divergenz bei B2B-Dual-Purpose-Erwerben zwischen Art. 2 Nr. 13 („ausschließlich“) und ErwG 16 (Eigenbedarf)

- **Rechtsakt / CELEX:** Geoblocking-VO (`32018R0302`)
- **Normstelle:** Art. 2 Nr. 13 i.V.m. Art. 2 Nr. 12 und ErwG 16
- **Fassung / Stand:** ABl. L 60 I vom 2. 3. 2018 (`32018R0302`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geoblocking/GeltungUndZugang.lean` (`theorem divergenz_b2b_dual_purpose`, `theorem verbraucher_dual_purpose_unabhaengig_von_erwg16_b2b_lesart`)
- **Externe Belege:** EuGH, Urteil vom 20. 1. 2005, *Gruber*, Rs. C-464/01, ECLI:EU:C:2005:32; EuGH, Urteil vom 8. 6. 2023, *YYY.*, Rs. C-570/21, ECLI:EU:C:2023:456; VRRL 2011/83/EU ErwG 17; zur verbraucherrechtlichen Dual-Use-Divergenz vgl. [EU-BEF-205](#eu-bef-205).
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Nr. 13 verlangt für den Kundenbegriff neben einem Verbraucher (Art. 2 Nr. 12) oder einem in der Union niedergelassenen Unternehmen, dass dieses „innerhalb der Union und ausschließlich zur Endnutzung Dienstleistungen in Anspruch nimmt oder Waren erwirbt oder dies anstrebt“. ErwG 16 stellt dem jedoch nur die Weiterveräußerung, Umwandlung, Verarbeitung, Vermietung oder Subunternehmer-Weitergabe gegenüber („Dieser Schutz sollte jedoch nicht für Kunden gelten, die Waren oder Dienstleistungen erwerben, um sie anschließend weiterzuverkaufen, umzuwandeln, zu verarbeiten, zu vermieten oder an Subunternehmer weiterzugeben“) und schützt zugleich Praktiken gegen Aufkäufe oberhalb des unternehmensgrößenabhängigen Eigenbedarfs („um feststellen zu können, ob der Kauf nur für die Endnutzung bestimmt ist.“). Bei einem Unternehmen, das Güter oder Dienste gemischt (überwiegend zum Eigenbedarf, mit gewissem Weiterverkaufs- oder Verarbeitungsanteil) erwirbt, führt der strenge Wortlaut („ausschließlich“) zur Ablehnung (`.nein`), während die Eigenbedarfsprüfung des ErwG 16 tatbestandsoffen bleibt (`.offen`, `divergenz_b2b_dual_purpose`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Auslegungsunschärfe zwischen strengem Ausschließlichkeitswortlaut im verfügenden Text und funktioneller Eigenbedarfsabgrenzung im Erwägungsgrund (`U`). Die Wirkung bleibt `W2`, weil es sich um ein klassisches Abgrenzungsproblem bei gemischten B2B-Beschaffungen handelt, nicht um einen einseitig manipulierbaren Gestaltungshebel.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für **Unternehmen** fehlt bislang ausdrückliche EuGH-Rechtsprechung zur Schärfe des Worts *ausschließlich* in Art. 2 Nr. 13 im Verhältnis zu ErwG 16. Für **natürliche Personen als Verbraucher** (Art. 2 Nr. 12) gilt diese B2B-Eigenbedarfsprüfung demgegenüber nicht: Selbst nach der strengen *Gruber*-Linie schadet ein völlig untergeordneter beruflicher Nebenzweck nicht, während spürbare gemischte Nutzung zwischen *Gruber* (geringfügig) und *YYY.* / ErwG 17 VRRL (nicht überwiegend) unabhängig von `LesartB2BDualPurpose` offenbleibt (`verbraucher_dual_purpose_unabhaengig_von_erwg16_b2b_lesart`, vgl. [EU-BEF-205](#eu-bef-205)).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt sauber zwischen `LesartB2BDualPurpose` (`.wortlautAusschliesslich` vs. `.erwg16EigenbedarfPruefung`, nur für B2B-Kunden nach Art. 2 Nr. 13 wirksam) und dem verbraucherbezogenen Dual-Use-Maßstab nach Art. 2 Nr. 12 (`divergenz_b2b_dual_purpose`, `verbraucher_dual_purpose_unabhaengig_von_erwg16_b2b_lesart`).

---

<a id="eu-bef-093"></a>
### EU-BEF-093 — Spaltung bei elektronischen Urheberrechtsdiensten (Art. 3 und 5 voll anwendbar vs. Art. 4 Abs. 1 Buchst. b ausgenommen)

- **Rechtsakt / CELEX:** Geoblocking-VO (`32018R0302`)
- **Normstelle:** Art. 3 Abs. 1 und 2 vs. Art. 4 Abs. 1 Buchst. b, Art. 5 Abs. 1, Art. 1 Abs. 7, Art. 9 Abs. 2
- **Fassung / Stand:** ABl. L 60 I vom 2. 3. 2018 (`32018R0302`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geoblocking/WarenUndDienste.lean` (`theorem spaltung_art3_vs_art4_urheberrecht_elektronisch`, `theorem divergenz_hauptmerkmal_gemischter_elektronischer_dienst`), `EuLawLean/Geoblocking/ZahlungUndPassivverkauf.lean` (`theorem art5_gilt_auch_fuer_urheberrecht_elektronisch`), `EuLawLean/Geoblocking/GeltungUndZugang.lean` (`theorem art3_sperrung_nicht_audiovisuell_urheberrecht_vs_audiovisuell`)
- **Externe Belege:** RL 2006/123/EG (Dienstleistungsrichtlinie), Art. 20 Abs. 2; Europäische Kommission, Erster Kurzbericht über die Bewertung der Geoblocking-Verordnung, COM(2020) 766 final (Überprüfung gemäß Art. 9 Abs. 2).
- **Sachverhalt & Auslösefall (AK-3):** Elektronisch erbrachte nicht-audiovisuelle Dienste, deren Hauptmerkmal der Zugang zu urheberrechtlich geschützten Werken ist (z. B. E-Books, Musik-Streaming, Online-Videospiele oder Software), fallen gemäß ErwG 8 grundsätzlich in den Anwendungsbereich der Verordnung („Diese Verordnung sollte daher unter anderem für elektronisch erbrachte nicht audiovisuelle Dienstleistungen gelten, deren Hauptmerkmal die Bereitstellung des Zugangs zu urheberrechtlich geschützten Werken oder sonstigen Schutzgegenständen und deren Nutzung ist, vorbehaltlich jedoch der besonderen Ausnahme und der späteren Überprüfung dieser Ausnahme nach Maßgabe dieser Verordnung.“). Zugleich schließt Art. 4 Abs. 1 Buchst. b genau solche Dienste („deren Hauptmerkmal nicht die Bereitstellung des Zugangs zu urheberrechtlich geschützten Werken oder sonstigen Schutzgegenständen und deren Nutzung ist, einschließlich des Verkaufs von urheberrechtlich geschützten Werken oder immateriellen Schutzgegenständen“) vom Kontrahierungs-/Zugangsverbot aus, während Art. 3 (Verbot der Schnittstellensperrung/-weiterleitung) und Art. 5 (Nichtdiskriminierung bei der Zahlung) uneingeschränkt anwendbar bleiben (`spaltung_art3_vs_art4_urheberrecht_elektronisch`, `art5_gilt_auch_fuer_urheberrecht_elektronisch`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein norminterner Kohärenzbruch (`K`) zwischen allgemeinem Geltungsbereich (ErwG 8, Art. 3, Art. 5) und sektoraler Zugangsschranke in Art. 4 Abs. 1 Buchst. b — flankiert durch die Auslegungsunschärfe des unbestimmten Merkmals *Hauptmerkmal* bei gemischten Diensten (`divergenz_hauptmerkmal_gemischter_elektronischer_dienst`). Die Wirkung ist `W2`, weil diese Spaltung ausdrücklich im politischen Kompromiss angelegt und in Art. 9 Abs. 2 zur Evaluierung gestellt wurde.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Übergangsregelung nach ErwG 8, Art. 1 Abs. 5 (Unberührtheit des Urheberrechts / RL 2001/29/EG) und Art. 9 Abs. 2. Wichtige Gegenregeln: (1) Soweit Art. 4 Abs. 1 Buchst. b nicht greift, findet nach **Art. 1 Abs. 7** weiterhin **Art. 20 Abs. 2 RL 2006/123/EG** Anwendung (verbotene Ungleichbehandlung, sofern nicht durch objektive Gründe wie territoriale Lizenzschranken gerechtfertigt); (2) schließt der Anbieter dennoch einen Vertrag oder bietet ein Zahlungsmittel an, greift **Art. 5 Abs. 1** voll; (3) anders als nicht-audiovisuelle Urheberrechtsdienste fallen audiovisuelle Dienste schon über Art. 1 Abs. 3 i.V.m. Art. 2 Abs. 2 Buchst. g RL 2006/123/EG vollständig aus der gesamten Verordnung heraus (`art3_sperrung_nicht_audiovisuell_urheberrecht_vs_audiovisuell`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell beweist formal für denselben elektronischen nicht-audiovisuellen Urheberrechtsdienst, dass das Schnittstellenverbot (Art. 3) und das Zahlungsdiskriminierungsverbot (Art. 5) eingreifen, während Art. 4 Abs. 1 Buchst. b ihn von der AGB-Gleichbehandlung ausnimmt (`spaltung_art3_vs_art4_urheberrecht_elektronisch`, `art5_gilt_auch_fuer_urheberrecht_elektronisch`), und trennt bei gemischten Diensten exakt über `LesartHauptmerkmalUrheberrecht` (`divergenz_hauptmerkmal_gemischter_elektronischer_dienst`).

---

<a id="eu-bef-094"></a>
### EU-BEF-094 — Statischer Verweis in Art. 6 auf aufgehobene Vertikal-GVO 330/2010 ohne Überleitungsklausel in VO 2022/720

- **Rechtsakt / CELEX:** Geoblocking-VO (`32018R0302`)
- **Normstelle:** Art. 6 Abs. 1 und 2, Art. 11 Abs. 2
- **Fassung / Stand:** ABl. L 60 I vom 2. 3. 2018 (`32018R0302`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geoblocking/ZahlungUndPassivverkauf.lean` (`theorem divergenz_art6_verweis_vo330_vs_vo2022_720`, `theorem art11_abs2_altvertrag_stichtagskanten`)
- **Externe Belege:** VO (EU) Nr. 330/2010 (Vertikal-GVO, ABl. L 102/1 vom 23. 4. 2010, außer Kraft seit 31. 5. 2022); VO (EU) 2022/720 (neue Vertikal-GVO, ABl. L 134/4 vom 11. 5. 2022), Art. 1 Abs. 1 Buchst. l, Art. 10 und Art. 11 (keine allgemeine Verweisungs-Überleitungsklausel auf VO 330/2010); Vertikal-Leitlinien 2010 (ABl. C 130/1 vom 19. 5. 2010), Rn. 51–52; Vertikal-Leitlinien 2022 (ABl. C 248/1 vom 30. 6. 2022), Rn. 206 Buchst. a–b (Fn. 125–126) und Rn. 222.
- **Sachverhalt & Auslösefall (AK-3):** Art. 6 Abs. 2 ordnet wörtlich an: „Bestimmungen in Vereinbarungen, durch die Anbietern Verpflichtungen im Zusammenhang mit passiven Verkaufsgeschäften im Sinne der Verordnung (EU) Nr. 330/2010 auferlegt werden, die gegen die Verbote der Artikel 3, 4 und 5 der vorliegenden Verordnung verstoßen, sind automatisch nichtig.“ Die in Art. 6 Abs. 1 und 2 dreifach statisch referenzierte Verordnung (EU) Nr. 330/2010 ist jedoch mit Ablauf des 31. Mai 2022 außer Kraft getreten und durch die VO (EU) 2022/720 abgelöst worden — deren Art. 10–11 anders als etwa VRRL Art. 31 oder WKRL Art. 23 keine allgemeine Überleitungsklausel für Verweise in anderen Rechtsakten enthalten. Nach der statischen Normtextlesart würde die automatische Nichtigkeitsfolge nach Art. 6 Abs. 2 ab Geltung der VO (EU) 2022/720 ins Leere laufen, während eine dynamische Weiterleitung auf VO (EU) 2022/720 sie fortführt (`divergenz_art6_verweis_vo330_vs_vo2022_720`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter, durch das Nachfolgerecht nicht förmlich umgeleiteter statischer Rechtsaktverweis (`V`). Die Wirkung wird als `W2` eingestuft: Vertragsklauseln lassen Art. 3–5 ohnehin unberührt und unterfallen bei Binnenmarktspürbarkeit Art. 101 Abs. 2 AEUV, doch für vertragliche Nebenabreden unterhalb kartellrechtlicher Spürbarkeit (vgl. ErwG 34 sowie Art. 11 Abs. 2) entsteht eine echte Auslegungsdivergenz.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte gesetzgeberische Verweislücke bei der Ablösung der VO (EU) Nr. 330/2010 (Art. 11 VO 2022/720 ordnet lediglich das Auslaufen zum 31. 5. 2022 an). Wichtige Gegenregeln: (1) Eine teleologisch-systematische Auslegung im Licht von ErwG 34, Vertikal-Leitlinien 2022 Rn. 206 Buchst. a–b (Fn. 125–126) und Rn. 222 sowie Art. 1 Abs. 1 Buchst. l VO 2022/720 überträgt den Bezug auf Passive-Sales-Beschränkungen; (2) bei Spürbarkeit und Zwischenstaatlichkeit greift zudem die unmittelbare Nichtigkeit nach Art. 101 Abs. 2 AEUV i.V.m. der Kernbeschränkung des Art. 4 Buchst. b–c VO 2022/720, sodass die Geoblocking-Verbote vertraglich nicht umgangen werden können (Art. 11 Abs. 2 regelt daneben lediglich vor dem 2. 3. 2018 geschlossene Altverträge bis 22. 3. 2020, `art11_abs2_altvertrag_stichtagskanten`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die Lesarten offen über `LesartPassivverkaufVerweis` (`.statischVo330_2010` vs. `.dynamischVo2022_720`) ab und beweist exakt, dass Art. 6 Abs. 2 bei nach dem 31. 5. 2022 zu prüfenden Verträgen (wie einer Beschränkung von Verkäufen über fremdsprachige Websites oder ccTLDs unter Verstoß gegen Art. 3–5) zwischen beiden Lesarten divergiert (`divergenz_art6_verweis_vo330_vs_vo2022_720`).

---

<a id="eu-bef-095"></a>
### EU-BEF-095 — Durchsetzungsasymmetrie zwischen B2C und geschützten B2B-Endnutzern (CPC-VO, Verbandsklage und Art. 8 nur B2C)

- **Rechtsakt / CELEX:** Geoblocking-VO (`32018R0302`) & CPC-VO (`02017R2394-20260912`)
- **Normstelle:** Art. 7, Art. 8, Art. 10 Abs. 1–3 i.V.m. ErwG 38; CPC-VO Anhang Nr. 27
- **Fassung / Stand:** ABl. L 60 I vom 2. 3. 2018 (`32018R0302`) und CPC-VO konsolidiert 12. 9. 2026 (`02017R2394-20260912`), Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geoblocking/ZahlungUndPassivverkauf.lean` (`theorem durchsetzungs_asymmetrie_b2c_vs_b2b`), `EuLawLean/CPC/AnhangUndDurchsetzungsbruecken.lean` (`theorem bruecke_geoblocking_b2c_vs_b2b_endnutzer`)
- **Externe Belege:** RL (EU) 2020/1828 (Verbandsklagen-RL), Art. 2 Abs. 1 und Anhang I Nr. 63 (Ablösung der RL 2009/22/EG mit Erstreckung auf Verbraucherinteressen bei Verstößen gegen Art. 3–5, nicht Art. 6).
- **Sachverhalt & Auslösefall (AK-3):** Materiell schützt Art. 2 Nr. 13 i.V.m. Art. 3–5 neben Verbrauchern ausdrücklich auch in Mitgliedstaaten niedergelassene **Unternehmen als Endnutzer** (B2B). Verfahrensrechtlich schneiden Art. 8 (praktische Unterstützung), Art. 10 Abs. 1–2 (CPC-Behördenkooperation nach ErwG 38: „Da jedoch die Verordnung (EG) Nr. 2006/2004 nur für die Gesetze zum Schutz der Verbraucherinteressen gilt, sollten diese Mechanismen nur dann in Anspruch genommen werden können, wenn der Kunde ein Verbraucher ist.“) sowie Art. 10 Abs. 3 i.V.m. RL 2009/22/EG bzw. nunmehr RL (EU) 2020/1828 (Verbandsklagen ausschließlich zum Schutz kollektiver Verbraucherinteressen und nach deren Anhang I Nr. 63 zudem nur für Art. 3–5) B2B-Kunden jedoch vollständig von sämtlichen unionseinheitlichen Unterstützungs-, CPC- und Verbandsklageinstrumenten ab (`durchsetzungs_asymmetrie_b2c_vs_b2b`). Der CPC-Anhang führt die Verordnung entsprechend „nur wenn der Kunde ein Verbraucher im Sinne des Artikels 2 Ziffer 12 der Verordnung Nr. (EU) 2018/302 ist“ (Anhang Nr. 27).
- **Wirkung & Begründung (AK-2):** Ursache ist eine strukturelle Durchsetzungslücke zwischen materiellem Schutzumfang und unionseinheitlichen Rechtsbehelfen (`L`). Die Wirkung wird mit `W2` bewertet, weil ErwG 38 diese Abgrenzung bewusst aus dem Geltungsbereich des Verbraucher-CPC- und Verbandsklagenregimes herleitet und nationale Durchsetzungsstellen (Art. 7) auch für B2B-Verstöße bestehen bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Systementscheidung (ErwG 38 und ErwG 39). Gegenregeln: B2B-Endnutzer bleiben nach Art. 7 (pflichtige nationale Durchsetzungsstelle mit wirksamen, verhältnismäßigen und abschreckenden Maßnahmen), unmittelbarer Verordnungswirkung vor Zivilgerichten sowie ggf. Art. 101/102 AEUV und Art. 6 Abs. 2 geschützt; das unionsweite grenzüberschreitende Amtshilfe- und Sammelklageinstrumentarium greift gleichwohl nur bei B2C-Fällen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `durchsetzungs_asymmetrie_b2c_vs_b2b` beweist für ein identisches Grundgeschäft nach Art. 3–5 (`.allgemeineWareOderDienstleistung`), dass sowohl der Verbraucher als auch das Endnutzer-Unternehmen materiell unter die Verordnung fallen, ausschließlich der Verbraucher jedoch in den Genuss von Art. 8, CPC-Amtshilfe und Verbandsklage kommt. `bruecke_geoblocking_b2c_vs_b2b_endnutzer` prüft dieselbe Asymmetrie aus Sicht der CPC-VO unmittelbar gegen `Geoblocking.durchsetzungVerfuegbar` (Verbraucher `.ja`, Unternehmer-Endnutzer `.nein` bei CPC-Zusammenarbeit und Verbandsklage, beide `.ja` bei nationaler Durchsetzung nach Art. 7).

---

<a id="eu-bef-096"></a>
### EU-BEF-096 — Obergrenzenkatalog ohne Art. 7 Abs. 2 und Art. 9 Abs. 2 — Mindestbesetzung des Vertraulichkeitskreises nicht ausdrücklich gegen weitergehenden nationalen Schutz gesichert

- **Rechtsakt / CELEX:** Geschäftsgeheimnis-RL (`32016L0943`)
- **Normstelle:** Art. 1 Abs. 1 UAbs. 2 i.V.m. Art. 7 Abs. 2 und Art. 9 Abs. 2 UAbs. 3
- **Fassung / Stand:** Amtsblatt-Erstfassung ABl. L 157 vom 15. 6. 2016, S. 1 (`32016L0943`; einzige deutsche Fassung, `02016L0943-20160615` und Berichtigung `32016L0943R(01)` nur SLK), Stand 11. 12. 2026; Prüftermin: Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (2026/0388(COD)), der Art. 1 und Art. 9 nicht ändert
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geschaeftsgeheimnisse/BegriffUndSchranken.lean` (`theorem art1_1_uabs2_obergrenzen_katalog`, `theorem art1_1_uabs2_sperrwirkung`), `EuLawLean/Geschaeftsgeheimnisse/VerfahrenUndAbhilfen.lean` (`theorem art9_vertraulichkeitsclub_grenze`)
- **Externe Belege:** EN Art. 1 Abs. 1 UAbs. 2: *„provided that compliance with Articles 3, 5, 6, Article 7(1), Article 8, the second subparagraph of Article 9(1), Article 9(3) and (4), Article 10(2), Articles 11, 13 and Article 15(3) is ensured“*; FR: *„sous réserve du respect des articles 3, 5 et 6, de l'article 7, paragraphe 1, de l'article 8, de l'article 9, paragraphe 1, deuxième alinéa, de l'article 9, paragraphes 3 et 4, de l'article 10, paragraphe 2, des articles 11 et 13 et de l'article 15, paragraphe 3“* (ELI `http://data.europa.eu/eli/dir/2016/943/oj`); Art. 47 GRC; COM(2026) 1186 final (CELEX `52026PC1186`).
- **Sachverhalt & Auslösefall (AK-3):** Art. 1 Abs. 1 UAbs. 2 erlaubt weitergehenden Schutz, „sofern gewährleistet ist, dass Artikel 3, Artikel 5, Artikel 6, Artikel 7 Absatz 1, Artikel 8, Artikel 9 Absatz 1 Unterabsatz 2, Artikel 9 Absätze 3 und 4, Artikel 10 Absatz 2, Artikel 11, Artikel 13 und Artikel 15 Absatz 3 eingehalten werden“. Nicht genannt sind Art. 7 Abs. 2 (Missbrauchsmaßnahmen) und Art. 9 Abs. 2, nach dessen UAbs. 3 der beschränkte Kreis „mindestens eine natürliche Person jeder Partei und ihre jeweiligen Rechtsanwälte oder sonstigen Vertreter dieser Gerichtsverfahrensparteien umfassen“ muss. Auslösefall: Ein Mitgliedstaat führt als weitergehenden Schutz ein reines Attorneys-Eyes-Only-Verfahren ohne natürliche Person der Gegenpartei ein. `art9_vertraulichkeitsclub_grenze` beweist die Grenze (0 Personen `.nein`, 1 Person `.ja`), `art1_1_uabs2_obergrenzen_katalog` den Katalog allquantifiziert über alle Konstruktoren von `NormInRichtlinie` samt Auslassung von Art. 7 Abs. 2 und Art. 9 Abs. 2, `art1_1_uabs2_sperrwirkung` die zwingende Sperre für Katalognormen (`.nein`) und das ehrliche `.offen` für Art. 9 Abs. 2.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Asymmetrie im Obergrenzenkatalog: Art. 9 Abs. 1 UAbs. 2, Abs. 3 und Abs. 4 sind aufgenommen, die Mindestbesetzung nach Abs. 2 UAbs. 3 nicht (`K`). Die Wirkung ist `W2`: Ob ein Mitgliedstaat die Untergrenze unterschreiten darf, ist eine Auslegungsfrage; die Verfahrensgarantie bleibt über die Katalognorm Art. 9 Abs. 3 und Art. 47 GRC mittelbar gesichert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 9 Abs. 3 ist Katalognorm und verpflichtet die Gerichte, „die Notwendigkeit, das Recht auf einen wirksamen Rechtsbehelf und ein faires Verfahren zu gewährleisten“ zu berücksichtigen; ErwG 25 hält einen Kreis „aus mindestens einer natürlichen Person jeder Partei“ für geboten, und ErwG 10 knüpft weitergehenden Schutz daran, dass „die in dieser Richtlinie ausdrücklich festgelegten Regelungen zum Schutz der Interessen anderer Parteien eingehalten werden“. Hinzu treten der AEUV-Vorbehalt in Art. 1 Abs. 1 UAbs. 2 und Art. 47 GRC. Art. 7 Abs. 2 bleibt als Mindestpflicht („Die Mitgliedstaaten stellen sicher“) bestehen. EN und FR enthalten denselben Katalog (Externe Belege); EuGH-Rechtsprechung zur Reichweite fehlt. Der Vorschlag COM(2026) 1186 ändert weder Art. 1 Abs. 1 UAbs. 2 noch Art. 9.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell liefert für nicht katalogisierte Normen `.offen` und stuft eine nationale Attorneys-Eyes-Only-Regel nicht als unionsrechtswidrig ein; die Abwägung nach Art. 9 Abs. 3 und Art. 47 GRC bleibt außerhalb des Modells.

---

<a id="eu-bef-097"></a>
### EU-BEF-097 — Vertragliches Reverse-Engineering-Verbot bei öffentlich verfügbar gemachten Produkten — Satzbau (nur Besitzalternative) vs. ErwG 16

- **Rechtsakt / CELEX:** Geschäftsgeheimnis-RL (`32016L0943`)
- **Normstelle:** Art. 3 Abs. 1 Buchst. b i.V.m. ErwG 16
- **Fassung / Stand:** Amtsblatt-Erstfassung ABl. L 157 vom 15. 6. 2016, S. 1 (`32016L0943`; einzige deutsche Fassung, `02016L0943-20160615` und Berichtigung `32016L0943R(01)` nur SLK), Stand 11. 12. 2026; Prüftermin: Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (2026/0388(COD)), der Art. 3 nicht ändert
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geschaeftsgeheimnisse/BegriffUndSchranken.lean` (`theorem art3_1_b_reverse_engineering_lesarten`)
- **Externe Belege:** EN Art. 3 Abs. 1 Buchst. b: *„a product or object that has been made available to the public or that is lawfully in the possession of the acquirer of the information who is free from any legally valid duty to limit the acquisition of the trade secret“*; FR: *„qui a été mis à la disposition du public ou qui est de façon licite en possession de la personne qui obtient l'information et qui n'est pas liée par une obligation juridiquement valide de limiter l'obtention du secret d'affaires“*; ErwG 16 EN *„except when otherwise contractually agreed“*. RL 2009/24/EG Art. 5 Abs. 3 und Art. 8 UAbs. 2 (*„Vertragliche Bestimmungen, die im Widerspruch zu Artikel 6 oder zu den Ausnahmen nach Artikel 5 Absätze 2 und 3 stehen, sind unwirksam.“*; ELI `http://data.europa.eu/eli/dir/2009/24/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 1 Buchst. b erfasst Beobachtung, Untersuchung, Rückbau oder Testen eines Produkts, „das bzw. der öffentlich verfügbar gemacht wurde oder sich im rechtmäßigen Besitz des Erwerbers der Information befindet, der keiner rechtsgültigen Pflicht zur Beschränkung des Erwerbs des Geschäftsgeheimnisses unterliegt“. Der Relativsatz bezieht sich auf den „Erwerber“, der nur in der Besitzalternative vorkommt; ErwG 16 erklärt Reverse Engineering dagegen allgemein für zulässig, „es sei denn, dass vertraglich etwas anderes vereinbart wurde“. Auslösefall: Der Käufer eines frei erhältlichen Messgeräts hat Geschäftsbedingungen mit Rückbauverbot akzeptiert und ermittelt durch Zerlegen ein Fertigungsgeheimnis. `art3_1_b_reverse_engineering_lesarten` beweist die Divergenz (`.ja` unter `.nurBeiNichtOeffentlichemBesitz`, `.nein` unter `.auchBeiOeffentlichVerfuegbaremProdukt`), die Einigkeit bei unwirksamem Verbot und bei nicht öffentlichen Gegenständen sowie das ehrliche `.offen` bei ungeklärter Rechtsgültigkeit.
- **Wirkung & Begründung (AK-2):** Ursache ist die Spannung zwischen Satzbau und Erwägungsgrund (`U`). Die Wirkung ist `W2`: Ob Inhaber die Reverse-Engineering-Freiheit bei öffentlich verfügbar gemachten Produkten vertraglich ausschließen können, hängt von der Auslegung und vom nationalen Vertragsrecht ab. Weil Art. 3 Katalognorm des Art. 1 Abs. 1 UAbs. 2 ist, entscheidet die Lesart zugleich, ob nationales Recht vertragliche Verbote bei öffentlich verfügbaren Produkten schutzbegründend wirken lassen darf.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 16 Satz 4 („Die Freiheit zum Abschluss derartiger vertraglicher Vereinbarungen kann jedoch rechtlich beschränkt werden.“) und für Computerprogramme Art. 5 Abs. 3 i.V.m. Art. 8 UAbs. 2 RL 2009/24/EG (Externe Belege) entschärfen die Divergenz, weil dort Verbote des Beobachtens, Untersuchens oder Testens unwirksam sind; Art. 3 Abs. 1 Buchst. d bleibt als Auffangtatbestand. EN und FR haben denselben Satzbau; im FR bezieht sich der Relativsatz ebenfalls auf die Person, die die Information erlangt (Externe Belege). EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Rechtsgültigkeit eines Verbots ist `Option Bool`-Parameter; Vertrags-, AGB- und Kartellrecht sowie die RL 2009/24/EG sind nicht modelliert. `.nein` bedeutet nur, dass Art. 3 Abs. 1 Buchst. b nicht greift; die Rechtswidrigkeit richtet sich nach Art. 4.

---

<a id="eu-bef-098"></a>
### EU-BEF-098 — Subjektive Gemeinwohlabsicht beim Whistleblowing — nur im Anwendungsbereich der Hinweisgeber-RL (EU) 2019/1937 über Art. 3 Abs. 2 aufgefangen

- **Rechtsakt / CELEX:** Geschäftsgeheimnis-RL (`32016L0943`)
- **Normstelle:** Art. 5 Buchst. b und Art. 3 Abs. 2 i.V.m. ErwG 20
- **Fassung / Stand:** Amtsblatt-Erstfassung ABl. L 157 vom 15. 6. 2016, S. 1 (`32016L0943`; einzige deutsche Fassung, `02016L0943-20160615` und Berichtigung `32016L0943R(01)` nur SLK), Stand 11. 12. 2026; Prüftermin: Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (2026/0388(COD)), der Art. 3 und Art. 5 nicht ändert
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geschaeftsgeheimnisse/BegriffUndSchranken.lean` (`theorem art5_zwingende_ablehnung_und_whistleblowing_absicht`, `theorem art5_sperrt_schutzanspruch`), `EuLawLean/Hinweisgeber/SchutzUndCrossActBruecken.lean` (`theorem cross_act_geschaeftsgeheimnisse_art21_abs7_vs_art5b`)
- **Externe Belege:** RL (EU) 2019/1937, ABl. L 305 vom 26. 11. 2019, S. 17 (ELI `http://data.europa.eu/eli/dir/2019/1937/oj`; Art. 21 Abs. 7 auch in `02019L1937-20241230` unverändert): Art. 21 Abs. 7 UAbs. 2 (*„gilt diese Meldung oder Offenlegung als rechtmäßig im Sinne von Artikel 3 Absatz 2 der Richtlinie (EU) 2016/943“*), ErwG 32 Satz 5 (*„Aus welchen Gründen der Hinweisgeber Informationen meldet, sollte bei der Entscheidung, ob die Person Schutz erhalten sollte, keine Rolle spielen.“*), ErwG 98 Satz 5 (Rechtsbehelfe und Ausnahmen der RL (EU) 2016/943 *„sollten weiterhin immer dann gelten, wenn eine Offenlegung von Geschäftsgeheimnissen nicht in den Anwendungsbereich der vorliegenden Richtlinie fällt“*). EN Art. 5 Buchst. b RL (EU) 2016/943: *„provided that the respondent acted for the purpose of protecting the general public interest“*; FR: *„à condition que le défendeur ait agi dans le but de protéger l'intérêt public général“*. EGMR (GK), *Halet ./. Luxemburg*, Nr. 21884/18, Urteil vom 14. 2. 2023 (Gutgläubigkeit als Abwägungskriterium nach Art. 10 EMRK).
- **Sachverhalt & Auslösefall (AK-3):** Art. 5 Buchst. b verlangt die Ablehnung eines Antrags bei Handeln „zur Aufdeckung eines beruflichen oder sonstigen Fehlverhaltens oder einer illegalen Tätigkeit, sofern der Antragsgegner in der Absicht gehandelt hat, das allgemeine öffentliche Interesse zu schützen“. Auslösefall: Eine Beschäftigte legt Unterlagen über einen Verstoß gegen nationales Arbeitszeitrecht offen (außerhalb des sachlichen Anwendungsbereichs der RL (EU) 2019/1937), vorrangig aus persönlichem Groll. `art5_zwingende_ablehnung_und_whistleblowing_absicht` beweist: ohne Gemeinwohlabsicht keine Ablehnung nach Buchst. b (`.nein`) und Schutzanspruch dem Grunde nach `.ja`, bei ungeklärter Absicht `.offen`. Bei einem gemeldeten Verstoß im Anwendungsbereich der RL (EU) 2019/1937 wäre dieselbe Offenlegung nach deren Art. 21 Abs. 7 UAbs. 2 über Art. 3 Abs. 2 rechtmäßig, unabhängig vom Motiv.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Kollision zwischen dem Absichtserfordernis der RL (EU) 2016/943 und der Motivneutralität der späteren RL (EU) 2019/1937 (`K`). Die Wirkung ist `W2`: Im Anwendungsbereich der RL (EU) 2019/1937 löst deren Art. 21 Abs. 7 UAbs. 2 die Kollision über Art. 3 Abs. 2, weil der Erwerb, die Nutzung oder die Offenlegung als rechtmäßig gilt, soweit sie „durch Unionsrecht oder nationales Recht vorgeschrieben oder erlaubt ist“; außerhalb bleibt das Absichtserfordernis nach ErwG 98 RL (EU) 2019/1937 bewusst bestehen. Die Reichweite hängt von nationalen Erweiterungen des Hinweisgeberschutzes ab.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 20 erlaubt den Gerichten Ausnahmen, wenn der Antragsgegner „allen Grund hatte, in gutem Glauben davon auszugehen, dass sein Verhalten den in dieser Richtlinie festgelegten angemessenen Kriterien entspricht“; Art. 5 Buchst. a (Medienfreiheit) und Buchst. d (anerkanntes legitimes Interesse) wirken als weitere Auffangtatbestände. EN und FR enthalten dasselbe subjektive Element (Externe Belege). EuGH-Rechtsprechung zu Art. 5 Buchst. b fehlt; der EGMR berücksichtigt die Gutgläubigkeit im Rahmen von Art. 10 EMRK (*Halet*).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Im Geschäftsgeheimnis-Modul ist die Rechtmäßigkeit nach Art. 3 Abs. 2 über den Parameter `verhaltenRechtswidrig` (`.nein`) einzuspeisen; das Modell bewertet Motive nicht, sondern führt die Absicht als `Option Bool`. Das Hinweisgeber-Paket verbindet beide Richtlinien live (`geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943`): `cross_act_geschaeftsgeheimnisse_art21_abs7_vs_art5b` beweist, dass im Anwendungsbereich des Art. 2 RL (EU) 2019/1937 für alle vier modellierten Motive Rechtmäßigkeit nach Art. 3 Abs. 2 (`.ja`) und keine Rechtswidrigkeit nach Art. 4 Abs. 3 (`.nein`) folgen, während Art. 5 Buchst. b je nach Motiv `.ja`, `.nein` oder `.offen` liefert. Außerhalb des Art. 2 setzt die Brücke die Erlaubnis nach Art. 3 Abs. 2 auf `some false`; nationale Erweiterungen nach Art. 2 Abs. 2 RL (EU) 2019/1937 bildet sie nicht ab.

---

<a id="eu-bef-099"></a>
### EU-BEF-099 — Bezugszeitpunkt der Gutgläubigkeit bei der Abfindung — Wortlaut „zum Zeitpunkt der Nutzung“ schließt den ErwG-29-Fall nach Mitteilung des Inhabers aus

- **Rechtsakt / CELEX:** Geschäftsgeheimnis-RL (`32016L0943`)
- **Normstelle:** Art. 13 Abs. 3 Buchst. a i.V.m. Art. 4 Abs. 4, Art. 12 Abs. 1 und ErwG 6, 29
- **Fassung / Stand:** Amtsblatt-Erstfassung ABl. L 157 vom 15. 6. 2016, S. 1 (`32016L0943`; einzige deutsche Fassung, `02016L0943-20160615` und Berichtigung `32016L0943R(01)` nur SLK), Stand 11. 12. 2026; Prüftermin: Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (2026/0388(COD)), der Art. 4, 12 und 13 nicht ändert
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Geschaeftsgeheimnisse/VerfahrenUndAbhilfen.lean` (`theorem art13_3_abfindung_lesarten_und_lizenzgrenze`)
- **Externe Belege:** EN Art. 13 Abs. 3 Buchst. a: *„the person concerned at the time of use or disclosure neither knew nor ought, under the circumstances, to have known“*; FR: *„la personne concernée au moment de l'utilisation ou de la divulgation du secret d'affaires ne savait pas ni, eu égard aux circonstances, n'aurait dû savoir“*; ErwG 6 EN *„subsequently learns, at the time of use“*, FR *„apprend par la suite, lors de son utilisation“* (ohne Entsprechung zu „erstmaligen“).
- **Sachverhalt & Auslösefall (AK-3):** Art. 12 setzt eine festgestellte rechtswidrige Nutzung voraus; für Dritte ist die Nutzung nach Art. 4 Abs. 4 rechtswidrig, wenn die Person „zum Zeitpunkt des Erwerbs, der Nutzung oder der Offenlegung wusste oder unter den gegebenen Umständen hätte wissen müssen“. Die Abfindung nach Art. 13 Abs. 3 verlangt dagegen: „Zum Zeitpunkt der Nutzung oder Offenlegung wusste die betreffende Person nicht und hätte unter den gegebenen Umständen nicht wissen müssen“. Auslösefall nach ErwG 29: Ein Unternehmen erwirbt gutgläubig, erhält später eine Mitteilung des ursprünglichen Inhabers und nutzt weiter; gegen diese nun bösgläubige Weiternutzung ergeht eine Unterlassungsanordnung. Bezieht man Buchst. a auf die zu untersagende Nutzung, scheidet die Abfindung aus. `art13_3_abfindung_lesarten_und_lizenzgrenze` beweist die Divergenz (`.nein` unter `.wortlautNutzungOderOffenlegung`, `.ja` unter `.teleologischErwG29UrspruenglicherErwerb`) und die Lizenzgebühren-Obergrenze (`1000` zulässig, `1001` unzulässig).
- **Wirkung & Begründung (AK-2):** Ursache ist ein mehrdeutiger Bezugszeitpunkt (`U`): Für dieselbe Nutzung schließen sich Rechtswidrigkeit nach Art. 4 Abs. 4 und Gutgläubigkeit nach Art. 13 Abs. 3 Buchst. a aus, sodass Buchst. a nur über einen früheren Bezugszeitpunkt (ursprünglicher Erwerb oder Nutzung vor Kenntnis) anwendbar bleibt. Die Wirkung ist `W2` (Auslegungs- und Umsetzungsrisiko ohne EuGH-Klärung).
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 29 beschreibt gerade eine Person, die ein Geschäftsgeheimnis „ursprünglich in gutem Glauben erworben haben, aber erst zu einem späteren Zeitpunkt“ von der rechtswidrigen Herkunft erfahren hat, und stützt damit die teleologische Lesart. ErwG 6 stützt sie nur in der deutschen Fassung („bei der erstmaligen Nutzung“); EN und FR sprechen allgemein vom Zeitpunkt der Nutzung (Externe Belege). Art. 13 Abs. 3 UAbs. 2 deckelt die Abfindung auf hypothetische Lizenzgebühren; Art. 13 ist Katalognorm des Art. 1 Abs. 1 UAbs. 2. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell führt die Gutgläubigkeit zu beiden Bezugszeitpunkten als getrennte `Option Bool`-Parameter und entscheidet nicht zwischen den Lesarten. Die Lizenzgebühren-Obergrenze greift normtextgetreu nur bei Ersetzung von Maßnahmen nach Art. 12 Abs. 1 Buchst. a und b (`ersetztMassnahmeArt12Abs1ab`); ErwG 29 Satz 4 (keine Gestattung bei Verstoß gegen andere Vorschriften oder Verbrauchergefahr) ist nicht modelliert.

---

<a id="eu-bef-100"></a>
### EU-BEF-100 — KI-VO erstreckt die Hinweisgeber-RL ohne Anhangsänderung (anders als DMA, CSDDD und Zwangsarbeits-VO)

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`) & KI-Verordnung / AI Act (`02024R1689-20260727`), DMA (`32022R1925`)
- **Normstelle:** Art. 87 KI-VO vs. Art. 2 Abs. 1 Buchst. a i.V.m. Anhang Teil I RL (EU) 2019/1937; Art. 43, Art. 51 und ErwG 103 DMA
- **Fassung / Stand:** Hinweisgeber-RL konsolidiert 30. 12. 2024 (`02019L1937-20241230`, laut CELLAR jüngste deutsche Konsolidierung), KI-VO konsolidiert 27. 7. 2026 (`02024R1689-20260727`), DMA ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 11. 12. 2026; Prüftermin: 14. 12. 2027 (Anhangsänderung durch VO (EU) 2024/3015)
- **Klassifizierung:** `K` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02024R1689-20260727.txt` (Art. 87, Art. 113), `sources/extracts/02019L1937-20241230.txt` (Art. 2 Abs. 1 Buchst. a, Anhang Teil I), `sources/extracts/32022R1925.txt` (Art. 43, Art. 51, ErwG 103)
- **Externe Belege:** CELLAR-SPARQL vom 11. 12. 2026 (`cdm:resource_legal_amends_resource_legal` auf `32019L1937`): Änderungsakte sind ausschließlich VO (EU) 2020/1503, 2022/1925, 2023/1114, 2024/573, RL (EU) 2024/1640, 2024/1760 und VO (EU) 2024/3015, keine Änderung durch VO (EU) 2024/1689. ErwG 172 KI-VO (ABl. L, 2024/1689, ELI http://data.europa.eu/eli/reg/2024/1689/oj) begründet nur die Geltung der RL (EU) 2019/1937, ohne Anhangsänderung und ohne Umsetzungshinweis. Gegenmodell mit Anhangsänderung: Art. 32 RL (EU) 2024/1760 (Anhang Teil I.E.2 Ziff. vii) sowie Art. 36 VO (EU) 2024/3015 (Anhang Teil I.C.1 Ziff. iv, nach Art. 39 ab 14. 12. 2027), jeweils mit ErwG, nach dem die Änderung in die Umsetzungsmaßnahmen zu übernehmen ist.
- **Sachverhalt & Auslösefall (AK-3):** Art. 87 KI-VO ordnet an: „Für die Meldung von Verstößen gegen diese Verordnung und den Schutz von Personen, die solche Verstöße melden, gilt die Richtlinie (EU) 2019/1937.“ Der sachliche Anwendungsbereich der RL (EU) 2019/1937 knüpft in Art. 2 Abs. 1 Buchst. a aber an „Verstöße, die in den Anwendungsbereich der im Anhang aufgeführten Rechtsakte der Union fallen“, und der Anhang nennt die KI-VO nicht. Der DMA verwendet in Art. 43 denselben Anwendungsbefehl, ändert aber zugleich den Anhang (Art. 51, Teil I.J Ziff. iv) und begründet das in ErwG 103: „Der Anhang der Richtlinie (EU) 2019/1937 sollte daher entsprechend geändert werden.“ Auslösefall: Eine Beschäftigte eines KI-Anbieters meldet nach dem 2. 8. 2026 (Geltungsbeginn nach Art. 113) einen Verstoß gegen die KI-VO. Nach Art. 87 KI-VO gilt die Hinweisgeber-RL; nach Art. 2 Abs. 1 Buchst. a i.V.m. Anhang und nach Umsetzungsgesetzen, die den Anhang nachbilden, ist der Bereich nicht gelistet.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Systembruch (`K`) zwischen zwei Gesetzgebungstechniken für dieselbe Rechtsfolge. Die Wirkung ist `W2`: Art. 87 KI-VO ist ein späterer, unmittelbar geltender Anwendungsbefehl, sodass im Unionsrecht selbst keine planwidrige Lücke besteht. Es bleibt ein Umsetzungs- und Transparenzrisiko, weil die RL (EU) 2019/1937 als Richtlinie national umzusetzen ist und gegenüber privaten Arbeitgebern keine horizontale unmittelbare Wirkung entfaltet, während der Anhang als Referenz für die Umsetzung nicht nachgeführt wurde.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der DMA stellt in ErwG 103 klar, dass „der Erlass nationaler Umsetzungsmaßnahmen keine Bedingung dafür ist, dass die genannte Richtlinie ab dem Geltungsbeginn dieser Verordnung für die Meldung von Verstößen gegen diese Verordnung und für den Schutz der Personen, die solche Verstöße melden, gilt“. Eine solche Klarstellung und die Anhangsänderung fehlen in der KI-VO. Art. 2 Abs. 2 RL (EU) 2019/1937 erlaubt eine nationale Ausdehnung; Art. 27 Abs. 3 sieht die Prüfung einer Ausweitung auf weitere Unionsrechtsakte vor. Zu Art. 87 KI-VO gibt es keine EuGH-Rechtsprechung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Paket `EuLawLean/Hinweisgeber/` führt Art. 87 KI-VO als eigene Kategorie `.erstreckungDurchAnwendungsbefehlAusserhalbAnhang` (`anhangStellung .kiVO_2024_1689`, `sachlichErfasstArt2` liefert `.ja`, Zitat `kiVO_art87`) und stellt sie in `cross_act_mica_art116_art147_und_nullschwelle` der Anhangsänderung bei MiCA (Teil I.B) und DMA (Teil I.J) gegenüber. Diese Zuordnung ist eine gesetzte Tabelle, und `sachlichErfasstArt2` liefert `.ja` unabhängig vom Geltungsbeginn nach Art. 113 KI-VO. Der Befund beruht deshalb auf den Primärtexten (`B2`).

---

<a id="eu-bef-101"></a>
### EU-BEF-101 — Null-Schwelle des Art. 8 Abs. 4 knüpft an jede Erfassung durch Anhang-I.B/II-Rechtsakte an, ErwG 50 nur an eigene Kanalpflichten

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`)
- **Normstelle:** Art. 8 Abs. 3–4 i.V.m. Anhang Teil I.B Ziff. xi–xiii und Teil II, ErwG 50
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 12. 2024 (`02019L1937-20241230`) und Amtsblatt-Erstfassung ABl. L 305 vom 26. 11. 2019 (`32019L1937`), Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Hinweisgeber/MeldekanaeleUndFristen.lean` (`theorem art8_abs4_vs_erwg50_nullschwelle_divergenz`, `theorem art8_abs4_nullschwelle_universell`), `EuLawLean/Hinweisgeber/SchutzUndCrossActBruecken.lean` (`theorem cross_act_mica_art116_art147_und_nullschwelle`)
- **Externe Belege:** Englische Fassung `32019L1937`: Art. 8(4) *„entities falling within the scope of Union acts referred to in Parts I.B and II of the Annex“* vs. Recital 50 *„private enterprises which are obliged to establish internal reporting channels by virtue of Union acts referred to in Parts I.B and II of the Annex“*; französische Fassung, considérant 50: *„entreprises privées qui sont tenues d’établir des canaux de signalement interne en vertu d’actes de l’Union“*. VO (EU) Nr. 648/2012 (EMIR), ELI http://data.europa.eu/eli/reg/2012/648/oj, ohne Pflicht nichtfinanzieller Gegenparteien zur Einrichtung interner Meldekanäle. EuGH, Urteil vom 19. 11. 1998, *Nilsson u. a.*, C-162/97, Rn. 54 (Erwägungsgründe sind nicht verbindlich und tragen keine Auslegung, die dem Wortlaut offensichtlich widerspricht).
- **Sachverhalt & Auslösefall (AK-3):** Art. 8 Abs. 4 lautet: „Der in Absatz 3 festgelegte Schwellenwert gilt nicht für juristische Personen, die unter die im Anhang in den Teilen I.B und II genannten Unionsrechtsakte fallen.“ ErwG 50 begrenzt die Ausnahme dagegen auf Privatunternehmen, „die gemäß den in Teilen I.B und II des Anhangs genannten Rechtsakten der Union zur Einrichtung interner Meldekanäle verpflichtet sind“. Teil I.B nennt auch Rechtsakte, die den erfassten Unternehmen keine Meldekanalpflicht auferlegen, etwa die Aktionärsrechte-RL 2007/36/EG (Ziff. xi), die Transparenz-RL 2004/109/EG (Ziff. xii) und die EMIR-VO (EU) Nr. 648/2012 (Ziff. xiii). Auslösefall: Ein Industrieunternehmen mit 12 Arbeitnehmern sichert Währungsrisiken mit OTC-Derivaten ab und ist damit nichtfinanzielle Gegenpartei im Anwendungsbereich der EMIR. Nach dem Wortlaut des Art. 8 Abs. 4 muss es interne Meldekanäle einrichten; nach ErwG 50 greift die Regelschwelle des Art. 8 Abs. 3 („mit 50 oder mehr Arbeitnehmern“), sodass keine Pflicht besteht. `art8_abs4_vs_erwg50_nullschwelle_divergenz` belegt diese Divergenz (`.ja` vs. `.nein`) für jede Arbeitnehmerzahl unter 50 und den Gleichlauf beider Lesarten, sobald der Sektorrechtsakt selbst zur Kanaleinrichtung verpflichtet.
- **Wirkung & Begründung (AK-2):** Ursache ist ein auslegungsbedürftiger Anknüpfungsbegriff (`U`), der in DE, EN und FR übereinstimmt (keine Sprachdivergenz). Die Wirkung ist `W2`: Ob Kleinst- und Kleinunternehmen außerhalb des Finanzsektors allein wegen ihrer Erfassung durch einen Teil-I.B-Rechtsakt kanalpflichtig sind, hängt von Auslegung und nationaler Umsetzung ab.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erwägungsgründe sind nach ständiger Rechtsprechung nicht verbindlich und tragen keine Auslegung gegen den klaren Wortlaut (*Nilsson*, siehe `Externe Belege`); eine teleologische Reduktion nach dem Zweck der Null-Schwelle (Gleichlauf mit sektoralen Kanalpflichten) bleibt vertretbar. Art. 3 Abs. 1 verdrängt die RL nur, soweit Teil-II-Rechtsakte die Frage verbindlich regeln; für Teil I.B fehlt ein solcher Vorrang. Zu Art. 8 Abs. 4 gibt es keine EuGH-Rechtsprechung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet beide Lesarten als `LesartArt8Abs4Nullschwelle` ab (`.wortlautArt8Abs4JedeErfassung` vs. `.teleologischNachErwG50NurBeiSektorKanalpflicht`) und entscheidet die Auslegung nicht; die Standardfunktion `pflichtInternerKanalArt8` folgt der Wortlautlesart. Ob der Teil-I.B/II-Rechtsakt selbst eine Kanalpflicht begründet, wird als Bool `sektoraktVerpflichtetZuInternemKanal` übergeben; die EMIR ist nicht modelliert. `cross_act_mica_art116_art147_und_nullschwelle` zeigt dieselbe Divergenz für einen MiCA-Krypto-Dienstleister mit 5 Arbeitnehmern und wertet dabei Art. 116 MiCA, der nur auf die RL (EU) 2019/1937 verweist, nicht als eigene sektorale Kanalpflicht.

---

<a id="eu-bef-102"></a>
### EU-BEF-102 — Ungeregelter Fristbeginn der externen Rückmeldefrist als Auslöser des Offenlegungsschutzes nach Art. 15 Abs. 1 Buchst. a

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`)
- **Normstelle:** Art. 11 Abs. 2 Buchst. b und d i.V.m. Art. 9 Abs. 1 Buchst. f, Art. 15 Abs. 1 Buchst. a und ErwG 67
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 12. 2024 (`02019L1937-20241230`) und Amtsblatt-Erstfassung ABl. L 305 vom 26. 11. 2019 (`32019L1937`), Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02019L1937-20241230.txt` (Art. 9 Abs. 1 Buchst. f, Art. 11 Abs. 2 Buchst. b und d, Art. 13 Buchst. c, Art. 15 Abs. 1 Buchst. a), `sources/extracts/32019L1937.txt` (ErwG 67)
- **Externe Belege:** Englische Fassung `32019L1937`: Art. 11(2)(d) *„within a reasonable timeframe not exceeding three months, or six months in duly justified cases“* vs. Art. 9(1)(f) *„not exceeding three months from the acknowledgment of receipt or, if no acknowledgement was sent to the reporting person, three months from the expiry of the seven-day period after the report was made“*; französische Fassung, Art. 11 par. 2 point d: *„dans un délai raisonnable n’excédant pas trois mois, ou six mois dans des cas dûment justifiés“*.
- **Sachverhalt & Auslösefall (AK-3):** Für interne Meldungen bestimmt Art. 9 Abs. 1 Buchst. f den Fristbeginn ausdrücklich: „von maximal drei Monaten ab der Bestätigung des Eingangs der Meldung bzw. — wenn der Eingang dem Hinweisgeber nicht bestätigt wurde — drei Monate nach Ablauf der Frist von sieben Tagen nach Eingang der Meldung“. Für externe Meldungen verlangt Art. 11 Abs. 2 Buchst. d nur Rückmeldung „binnen eines angemessenen Zeitrahmens von maximal drei Monaten, bzw. sechs Monaten in hinreichend begründeten Fällen“, ohne Anknüpfungspunkt; auch ErwG 67 nennt nur die Dauer. Art. 15 Abs. 1 Buchst. a knüpft den Offenlegungsschutz an den fruchtlosen Ablauf gerade dieses Zeitrahmens. Auslösefall: Eine externe Meldung geht am 1. 3. ein, die Behörde bestätigt den Eingang am 8. 3. (fristgerecht nach Art. 11 Abs. 2 Buchst. b); ohne geeignete Maßnahmen legt der Hinweisgeber am 3. 6. offen. Läuft die Frist ab Eingang, ist Art. 15 Abs. 1 Buchst. a erfüllt; läuft sie entsprechend Art. 9 Abs. 1 Buchst. f ab der Bestätigung, endet sie erst am 8. 6., und die Offenlegung ist nur unter den Voraussetzungen des Buchst. b geschützt.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Regelungslücke beim Fristbeginn (`U`), die in DE, EN und FR gleich ist. Die Wirkung ist `W2`: Der Schutzstatus einer Offenlegung hängt in einem Fenster von bis zu sieben Tagen (bei der Sechs-Monats-Verlängerung zusätzlich vom ungeregelten Zeitpunkt ihrer Mitteilung) von Auslegung und nationaler Umsetzung ab.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 5 Nr. 13 („Rückmeldung“) enthält keinen Fristbeginn. Art. 13 Buchst. c verpflichtet die Behörden nur, den „Zeitrahmen für die Rückmeldung“ zu veröffentlichen. Art. 15 Abs. 1 Buchst. b bleibt als Auffangtatbestand, weshalb keine `W3`-Schutzlücke vorliegt. Planwidrigkeit liegt nahe, weil derselbe Gesetzgeber den Fristbeginn intern geregelt hat, ist aber nicht belegt. Es gibt keine EuGH-Rechtsprechung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `externeRueckmeldungFristgerechtArt11` erhält nur die Dauer als `MonatsFrist` und überlässt den Fristbeginn dem Aufrufer; das ist eine Modellvereinfachung und kein Unionsrechtsbefund. Der Befund beruht auf dem Primärtext.

---

<a id="eu-bef-103"></a>
### EU-BEF-103 — Beweislastumkehr: deutsches „geltend macht … infolge“ statt Nachweis von Meldung und Benachteiligung (EN/FR/IT/NL/ES)

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`)
- **Normstelle:** Art. 21 Abs. 5 i.V.m. ErwG 93
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 12. 2024 (`02019L1937-20241230`) und Amtsblatt-Erstfassung ABl. L 305 vom 26. 11. 2019 (`32019L1937`), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Hinweisgeber/SchutzUndCrossActBruecken.lean` (`theorem art21_abs5_sprachfassungen_divergenz`)
- **Externe Belege:** CELLAR `32019L1937`, Art. 21 Abs. 5: EN *„subject to that person establishing that he or she reported or made a public disclosure and suffered a detriment“*; FR *„sous réserve que celui-ci établisse qu’il a effectué un signalement ou fait une divulgation publique et qu’il a subi un préjudice“*; IT *„a condizione che tale persona dimostri di aver effettuato una segnalazione“*; NL *„mits de melder aantoont dat hij een melding of openbaarmaking heeft gemaakt“*; ES *„a reserva de que dicha persona establezca que ha denunciado“*. ErwG 93: EN *„demonstrates prima facie“*, FR *„démontre à première vue“*. Berichtigung `32019L1937R(03)` (ABl. L, 2025/90132 vom 7. 2. 2025, nur DA, ELI http://data.europa.eu/eli/dir/2019/1937/corrigendum/2025-02-07/oj) streicht in ErwG 93 DA das Kausalitätselement *„som følge deraf“*. EuGH, Urteil vom 6. 10. 1982, *CILFIT*, 283/81, Rn. 18.
- **Sachverhalt & Auslösefall (AK-3):** Nach der deutschen Fassung greift die Vermutung in Verfahren, „in denen der Hinweisgeber geltend macht, diese Benachteiligung infolge seiner Meldung oder der Offenlegung erlitten zu haben“. Alle geprüften anderen Fassungen verlangen, dass der Hinweisgeber Meldung oder Offenlegung und Benachteiligung nachweist, aber keine Kausalitätsbehauptung. Auch der deutsche ErwG 93 stellt darauf ab, dass der Hinweisgeber „darlegt, dass er Verstöße im Einklang mit dieser Richtlinie gemeldet oder offengelegt und eine Benachteiligung erfahren hat“. Auslösefall: Eine Arbeitnehmerin führt ihre Nichtbeförderung auf eine Meldung zurück, kann die Meldung selbst aber (noch) nicht belegen. Nach dem deutschen Wortlaut ist die Vermutung ausgelöst (`.ja` ohne Gegenbeweis), nach EN/FR noch nicht (`.offen`); das Theorem `art21_abs5_sprachfassungen_divergenz` belegt beide Richtungen sowie den Gleichlauf bei geglücktem Gegenbeweis.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Abweichung der deutschen Fassung vom übereinstimmenden Wortlaut der übrigen geprüften Fassungen (`S`). Die Wirkung ist `W2`: Nach den Grundsätzen einheitlicher Auslegung setzt sich die Nachweislesart durch, nationale Umsetzungen nach dem deutschen Wortlaut verschieben aber Auslöseschwelle und Beweisthema.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Sprachfassung ist allein maßgeblich; bei Abweichungen entscheiden Systematik und Zweck (*CILFIT*). ErwG 93 (prima-facie-Nachweis von Meldung und Benachteiligung) und die dänische Berichtigung des ErwG 93, die gerade das Kausalitätselement streicht, stützen die nicht-kausale Lesart. Art. 21 Abs. 5 DE wurde nicht berichtigt (CELLAR: R(01) nur SV, R(02) nur IT/LV, R(03) nur DA). Zu Art. 21 Abs. 5 gibt es keine EuGH-Rechtsprechung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem modelliert beide Fassungen als `LesartArt21Abs5Beweislast` mit Sachverhaltsparametern und entscheidet die Auslegung nicht. Die Docstrings geben den prima-facie-Maßstab des ErwG 93 und die dänische Berichtigung `32019L1937R(03)` wieder.

---

<a id="eu-bef-104"></a>
### EU-BEF-104 — Niedrigere Debitkartenquote ohne Festbetragsdeckel: EN/FR ausdrücklich optional, DE kumulativ lesbar

- **Rechtsakt / CELEX:** Interbankenentgelte-VO / IFReg (`32015R0751`)
- **Normstelle:** Art. 3 Abs. 2 Buchst. a i.V.m. ErwG 22
- **Fassung / Stand:** ABl. L 123 vom 19. 5. 2015, S. 1, Stand 11. 12. 2026.
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Interbankenentgelte/GeltungUndObergrenzen.lean` (`theorem divergenz_art3_abs2a_de_vs_en_fr`)
- **Externe Belege:** [EN-Amtsblattfassung](https://eur-lex.europa.eu/eli/reg/2015/751/oj/eng) und [FR-Konsolidierung vom 19. 5. 2015](https://eur-lex.europa.eu/eli/reg/2015/751/2015-05-19/fra), jeweils Art. 3 Abs. 2 Buchst. a und ErwG 22. Zur mehrsprachigen Auslegung EuGH, [C-283/81, CILFIT, Rn. 18–20](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:61981CJ0283).
- **Sachverhalt & Auslösefall (AK-3):** Ein Mitgliedstaat begrenzt das Entgelt für inländische Verbraucher-Debitkartentransaktionen auf 0,1 % und schreibt keinen zusätzlichen Festbetragsdeckel vor. Die EN/FR-Lesart erkennt die Wahl an und untersagt bei 100 EUR Umsatz ein Entgelt von 0,15 EUR. Bei streng kumulativer DE-Lesart fällt die nationale Option im Modell weg und 0,15 EUR liegen unter der allgemeinen Obergrenze von 0,20 EUR.
- **Wirkung & Begründung (AK-2):** `S`, weil EN und FR durch ein zweites Modalverb die zusätzliche feste Obergrenze ausdrücklich freistellen und der DE-Satzbau eine kumulative Deutung zulässt. `W2`, weil die Sprachabweichung die Reichweite der nationalen Öffnungsklausel berührt und keine ausdrückliche Umleitungs- oder Auffangnorm sie neutralisiert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 21–22 bestätigen den Spielraum für niedrigere Entgelte. ErwG 22 Satz 4 ist in DE, EN und FR parallel formuliert und entscheidet die Optionalität des Festbetrags für sich genommen nicht. Art. 3 Abs. 1 enthält die allgemeine Obergrenze und löst die Auslegung von Abs. 2 nicht. Die mehrsprachige Auslegung und der Zweck der Öffnungsklausel sprechen für die EN/FR-Lesart. Eine EuGH-Entscheidung zu diesem Tatbestand wurde nicht ermittelt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Abweichung steht im Normtext. Lean vergleicht die beiden Lesarten für eine hypothetische nationale Regelung und bildet den Rückgriff auf Art. 3 Abs. 1 ab. Die Prüfung einzelner nationaler Vorschriften bleibt außerhalb des Modells.

---

<a id="eu-bef-105"></a>
### EU-BEF-105 — Co-Branding-Nettovergütung auch ohne Emittenteneigenschaft, mit getrennten Abzugsregeln nach C-549/23

- **Rechtsakt / CELEX:** Interbankenentgelte-VO / IFReg (`32015R0751`)
- **Normstelle:** Art. 4 und 5 i.V.m. Art. 2 Nr. 10–12
- **Fassung / Stand:** ABl. L 123 vom 19. 5. 2015, S. 1, Stand 11. 12. 2026.
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Interbankenentgelte/GeltungUndObergrenzen.lean` (`theorem art5_c549_23_divergenz_und_abzugskante`)
- **Externe Belege:** EuGH, [C-549/23, American Express Europe u. a., Urteil vom 16. 4. 2026](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:62023CJ0549), Tenor Nr. 1–5 und Rn. 40–85.
- **Sachverhalt & Auslösefall (AK-3):** Bei einer Verbraucher-Kreditkartenzahlung von 100 EUR ohne ausdrückliches Interbankenentgelt erhält ein nicht emittierender Co-Branding-Partner 0,45 EUR als entgeltgleichen Anreiz für die Kartennutzung und zahlt 0,05 EUR anrechenbare Geldleistung. Die Nettovergütung von 0,40 EUR überschreitet die Grenze von 0,30 EUR. Eine nicht-monetäre Gegenleistung im tatsächlichen Wert von 0,099 EUR lässt 0,301 EUR übrig. Bei 0,100 EUR Gegenwert ist die Grenze exakt eingehalten. Ein gleich hohes Händlerentgelt in seiner Rolle als Zahlungsempfänger verändert die Nettovergütung nicht.
- **Wirkung & Begründung (AK-2):** `U` wegen der Auslegung über die ausdrückliche Bezugnahme auf den Emittenten in Art. 2 Nr. 11 und Art. 5 hinaus. `W2`, weil der enge Wortlaut eine falsche Preisprüfung nahelegt, während das Urteil die Einbeziehung und die Abzugsregeln klärt. Ob Zweck oder Wirkung im konkreten Fall gleichwertig sind, bleibt eine Tatsachenwertung.
- **Gegenregel- & EuGH-Prüfung (AK-4):** C-549/23, Tenor Nr. 1–3, lässt die Einbeziehung auch ohne Emittenteneigenschaft zu, wenn die Vergütung einen einem Interbankenentgelt gleichwertigen Zweck oder Effekt hat. Dafür kommt es auf den Anreiz an, den die Vergütung für die Kartennutzung durch Verbraucher bezweckt oder bewirkt. Art. 5 ordnet die Einbeziehung zur Anwendung der Obergrenzen an. Tenor Nr. 4 schließt den Abzug des an die Händlerrolle geknüpften Händlerentgelts aus. Tenor Nr. 5 erlaubt den Abzug nicht-monetärer Gegenleistungen nach ihrem tatsächlichen wirtschaftlichen Wert. ErwG 31–32 stützen die Erfassung mittelbarer Zahlungen und Anreize.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Lean rechnet für eine Einzeltransaktion. Es übernimmt die festgestellte Zweck- oder Wirkungsäquivalenz und den tatsächlichen Gegenleistungswert als Eingaben. Die Aggregation volumenabhängiger Zahlungen, die Zuordnung zu einzelnen Transaktionen und die gerichtliche Bewertung der Gegenleistungen sind gesondert vorzunehmen.

---

<a id="eu-bef-106"></a>
### EU-BEF-106 — Co-Badging am Terminal: DE lässt kumulative Lesart zu, EN/FR erfassen schon die Einschränkung einer Seite

- **Rechtsakt / CELEX:** Interbankenentgelte-VO / IFReg (`32015R0751`)
- **Normstelle:** Art. 8 Abs. 6 UAbs. 1 und 2
- **Fassung / Stand:** ABl. L 123 vom 19. 5. 2015, S. 1, Stand 11. 12. 2026.
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Interbankenentgelte/GeschaeftsregelnUndTrennung.lean` (`theorem art8_cobadging_divergenzen_und_pos_ueberschreibung`)
- **Externe Belege:** [EN-Amtsblattfassung](https://eur-lex.europa.eu/eli/reg/2015/751/oj/eng) und [FR-Konsolidierung vom 19. 5. 2015](https://eur-lex.europa.eu/eli/reg/2015/751/2015-05-19/fra), jeweils Art. 8 Abs. 6.
- **Sachverhalt & Auslösefall (AK-3):** Bei einer Karte mit zwei Zahlungsmarken setzt ein Acquirer eine Terminalregel, die allein die Auswahl des Händlers einschränkt. Das EN- und FR-Verbot greift bereits bei diesem einseitigen Eingriff. Eine streng kumulative Lesart des DE-Wortlauts würde erst bei einer gleichzeitigen Einschränkung des Zahlers zum Verbot führen.
- **Wirkung & Begründung (AK-2):** `S` wegen des DE-Bindeworts »und« gegenüber »or« und »ou«. `W2`, weil eine kumulative Lesart die Einsatzgrenzen des Terminals verschiebt und keine ausdrückliche Auffang- oder Überleitungsnorm die Abweichung neutralisiert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die systematische und mehrsprachige Auslegung spricht für den eigenständigen Schutz beider Wahlrechte. UAbs. 2 erlaubt dem Händler eine eigene Vorauswahl für sein Terminal, belässt dem Zahler aber die Überschreibung innerhalb der akzeptierten Kategorien. Diese Erlaubnis gilt für den Händler und erfasst keine fremde technische Sperre des Acquirers. Art. 10 Abs. 1 begrenzt den Kreis akzeptierter Karten. Eine unmittelbar einschlägige EuGH-Entscheidung wurde nicht ermittelt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Lean isoliert den Sprachvergleich und trennt den Mechanismus eines technischen Anbieters von der Vorauswahl des Händlers. Ob eine konkrete Benutzerführung die Wahl tatsächlich einschränkt, wird als Sachverhalt vorausgesetzt.

---

<a id="eu-bef-107"></a>
### EU-BEF-107 — Co-Branding kann IFReg-Obergrenzen auslösen und die PSD2-Gruppenausnahme unberührt lassen

- **Rechtsakt / CELEX:** Interbankenentgelte-VO / IFReg (`32015R0751`) & PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 1 Abs. 5 und Art. 2 Nr. 18 IFReg; Art. 35 Abs. 2 und Art. 62 Abs. 4 PSD2
- **Fassung / Stand:** IFReg ABl. L 123 vom 19. 5. 2015, S. 1. PSD2 konsolidiert am 17. 1. 2025, Stand 11. 12. 2026.
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Interbankenentgelte/DurchsetzungUndBruecken.lean` (`theorem cross_act_ifreg_psd2_surcharging_und_amex_asymmetrie`, `theorem cross_act_psd2_art35_c643_16_vollstaendige_fallgruppen`)
- **Externe Belege:** EuGH, [C-304/16, American Express, Tenor Nr. 1–2](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:62016CJ0304), und [C-643/16, American Express, Tenor Nr. 1–2 und Rn. 52–69](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:62016CJ0643), beide vom 7. 2. 2018.
- **Sachverhalt & Auslösefall (AK-3):** Ein Drei-Parteien-System einer einheitlichen ZDL-Gruppe gibt eine Verbraucherkarte mit der Marke einer externen Fluggesellschaft aus. Die Fluggesellschaft hat keinen ZDL-Status und erbringt für das Co-Branding keine Zahlungsdienste im System. Nach Ende der IFReg-Übergangsausnahme greift für den erfassten EU-Zahlungsvorgang Kapitel II und damit Art. 62 Abs. 4 PSD2. Die Ausnahme vom Systemzugang nach Art. 35 Abs. 2 bleibt bestehen. Sie entfällt, wenn der externe Co-Branding-Partner selbst ZDL ist, auch ohne Zahlungsdienste für die Co-Branding-Produkte.
- **Wirkung & Begründung (AK-2):** `K`, weil dieselbe Zusammenarbeit je nach Rechtsakt unterschiedliche Einstufungsfolgen auslöst. `W2`, weil die unterschiedlichen Zwecke und Tatbestände die Abweichung tragen. Die Pflichten sind jeweils eigenständig zu prüfen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** C-304/16 stellt für die Gleichstellung auf die gemeinsame Ausgabe ab, auch wenn der Partner kein Emittent ist. C-643/16, Rn. 64–69, verwirft den Gleichlauf mit der IFReg für den Systemzugang. Beim Einsatz eines Agenten zur Erbringung von Zahlungsdiensten greift der Ausschluss nach Nr. 1 des Tenors und Rn. 65. Die Ausnahme stand bei Erlass des Urteils in Art. 35 Abs. 2 UAbs. 1 Buchst. b und wird in Art. 35 Abs. 2 der geprüften Konsolidierung inhaltlich fortgeführt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell vergleicht die Pflichten für eine Verbraucherkarte mit beiden Zahlungsdienstleistern in der Union. Gruppenzugehörigkeit, ZDL-Status und Tätigkeit im System sind Tatsachenparameter. Für die Gleichstellung nach der IFReg ist die Emittenteneigenschaft ein getrenntes Merkmal.

---

<a id="eu-bef-108"></a>
### EU-BEF-108 — IFReg fehlt in Anhang I der Verbandsklagen-RL: unmittelbarer Anknüpfungspunkt für kollektive Durchsetzung fehlt

- **Rechtsakt / CELEX:** Interbankenentgelte-VO / IFReg (`32015R0751`) & Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 8 Abs. 2 und 6, Art. 10 Abs. 4 und Art. 15 Abs. 1 IFReg; Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828
- **Fassung / Stand:** IFReg ABl. L 123 vom 19. 5. 2015, S. 1. Verbandsklagen-RL konsolidiert am 2. 8. 2026, Stand 11. 12. 2026.
- **Klassifizierung:** `L` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02020L1828-20260802.txt` (Art. 2 Abs. 1 und vollständiger Anhang I, insbesondere Nr. 14, 41, 43, 51, 54 und 63), `sources/extracts/32015R0751.txt` (Art. 8, 10 und 13–15).
- **Externe Belege:** [RL 2020/1828 in der Amtsblattfassung](https://eur-lex.europa.eu/eli/dir/2020/1828/oj/de), ErwG 18. [RL 2013/11/EU](https://eur-lex.europa.eu/eli/dir/2013/11/oj/de), Art. 2 und 13. [RL 2005/29/EG](https://eur-lex.europa.eu/eli/dir/2005/29/oj/de), Art. 7.
- **Sachverhalt & Auslösefall (AK-3):** Ein Acquirer lässt an zahlreichen Terminals die Wahl einer akzeptierten Zahlungsmarke technisch blockieren. Eine qualifizierte Einrichtung kann eine unionsrechtlich harmonisierte Verbandsklage nicht allein auf den Verstoß gegen Art. 8 Abs. 6 IFReg stützen. Bei einem Verstoß gegen eine erfasste Vorschrift wie Art. 9 SEPA-VO ist die Anknüpfung über Anhang I Nr. 41 dem Grunde nach möglich, sofern die übrigen Voraussetzungen erfüllt sind.
- **Wirkung & Begründung (AK-2):** `L` wegen fehlender unmittelbarer Kollektivdurchsetzung im Anwendungsbereich der Richtlinie. `W2`, weil Art. 2 Abs. 1 auf einen abgegrenzten Katalog abstellt und das Fehlen nur den direkten unionsrechtlichen Anknüpfungspunkt betrifft. Unter Nr. 51 steht die ELTIF-VO (EU) 2015/760, unter Nr. 54 die PSD2.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 18 lässt nationale Erweiterungen zu. Art. 13–14 IFReg sichern Behördenaufsicht und Sanktionen. Art. 15 Abs. 1 IFReg betrifft Streitigkeiten der Zahlungsempfänger mit ihren Zahlungsdienstleistern. Daneben kann die ADR-RL für vertragliche Verbraucherstreitigkeiten greifen. Anhang I Nr. 43 erfasst deren Art. 13 zur Information über ADR-Stellen. Ein Verstoß gegen die Kartenakzeptanz-Hinweispflicht nach Art. 10 Abs. 4 IFReg kann bei Vorliegen der Voraussetzungen zugleich eine irreführende Unterlassung nach Art. 7 UGP-RL sein (Anhang I Nr. 14). Diese Vorschriften schaffen je eigene Anknüpfungspunkte. Eine EuGH-Entscheidung zur Aufnahme der IFReg in den Katalog wurde nicht ermittelt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der B2-Nachweis beruht auf dem Vergleich mit dem vollständigen Anhang I. Die Lean-Konstante dokumentiert den gelesenen Status. Die Zulässigkeit einer konkreten Verbandsklage, insbesondere nach erweitertem nationalen Recht, wird daraus nicht berechnet.

---

<a id="eu-bef-109"></a>
### EU-BEF-109 — Asymmetrische Open-Source-Spaltung zwischen KI-Systemen und GPAI-Modellen

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 2 Abs. 12 vs. Art. 53 Abs. 2 und Art. 54 Abs. 6
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art2_12_opensource_schliesst_gpai_nicht_aus_definition`, `theorem art2_12_opensource_befreit_nicht_bei_art5_hochrisiko_art50_definition`), `EuLawLean/AIAct/HochrisikoUndGPAI.lean` (`theorem gpai_opensource_ohne_systemisches_risiko_definition`, `theorem gpai_opensource_mit_systemischem_risiko_keine_ausnahme_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Die Open-Source-Ausnahmen der KI-Verordnung folgen zwei unterschiedlichen Regimen: Art. 2 Abs. 12 gilt ausschließlich für KI-*Systeme* (und entfällt bei Art. 5, Hochrisiko oder Art. 50), nicht jedoch für GPAI-*Modelle* (`art2_12_opensource_schliesst_gpai_nicht_aus_definition`). Für Open-Source-GPAI-Modelle ohne systemisches Risiko (< 10^25 FLOPs) entfallen über Art. 53 Abs. 2 und Art. 54 Abs. 6 zwar technische Dokumentation, nachgelagerte Informationen und die Benennung eines Bevollmächtigten, nicht aber Urheberrechtsstrategie (Art. 53 Abs. 1 Buchst. c) und Trainingsdaten-Zusammenfassung (Buchst. d); bei systemischem Risiko entfällt jede Open-Source-Befreiung.
- **Wirkung & Begründung (AK-2):** Ursache ist eine mehrstufige Systemspaltung zwischen Modell- und Systemebene (`K`). Die Wirkung ist `W2`, weil es sich um eine bewusste gesetzgeberische Differenzierung handelt, deren praktische Folgen stark von der Abgrenzung zwischen KI-System und GPAI-Modell abhängen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste zweispurige Gesetzgebungsentscheidung des Unionsgesetzgebers (Art. 2 Abs. 12 für Systeme vs. Art. 53 Abs. 2 und Art. 54 Abs. 6 für GPAI-Modelle). Ein pauschales Open-Source-Privileg existiert weder für Hochrisiko-/Art.-5-/Art.-50-Systeme noch für Urheberrechts- und Trainingsdatentransparenz bei GPAI-Modellen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Alle Ausnahmen und Rückausnahmen sind wörtlich in Art. 2 Abs. 12, Art. 53 Abs. 2 und Art. 54 Abs. 6 geregelt und in den genannten Definitionssätzen bewiesen.

---

<a id="eu-bef-110"></a>
### EU-BEF-110 — Zeitlicher Verweisbruch bei Echtzeit-Biometrie (Art. 5 ab 2025 vs. Art. 49/27 erst 2026/2027)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 5 Abs. 2 UAbs. 2, Abs. 3 UAbs. 1 Satz 2 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. a, c
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art5_echtzeit_biometrie_grenzen`, `theorem art113_stichtage_beidseitig`)
- **Sachverhalt & Auslösefall (AK-3):** Kapitel II (Art. 5) gilt seit dem `2. 2. 2025` (Art. 113 Abs. 3 Buchst. a). Die enge Strafverfolgungs-Ausnahme für biometrische Echtzeit-Fernidentifizierung in Art. 5 Abs. 2 UAbs. 2 Satz 2 setzt jedoch kumulativ voraus, dass eine Grundrechte-Folgenabschätzung gemäß Art. 27 abgeschlossen und das System gemäß Art. 49 in der EU-Datenbank registriert wurde. Nach der konsolidierten Fassung gilt Art. 49 aber erst ab dem `2. 8. 2026` (Art. 113 Abs. 2) und Art. 27 (Kapitel III Abschnitt 3) erst ab dem `2. 12. 2027` (Art. 113 Abs. 3 Buchst. c Ziff. i).
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Verweisbruch zwischen gestaffelten Anwendungsstichtagen (`K`). Die Wirkung ist `W2`, weil es sich um ein zeitlich befristetes Übergangs- und Auslegungsrisiko handelt (bis 2. 12. 2027), das von einer vorwegnehmenden Anwendung oder behördlichen Übergangsauslegung abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Planwidrige zeitliche Verwerfung, die durch die Verschiebung von Kapitel III Abschnitte 1–3 durch VO (EU) 2026/1744 bis zum 2. 12. 2027 noch verlängert wurde. Die dringlichkeitsbezogene Ausnahmeregelung für die unverzüglich nachzuholende EU-Registrierung steht in **Art. 5 Abs. 2 UAbs. 2 Satz 3**; die davon getrennte 24-Stunden-Eilgenehmigung steht in **Art. 5 Abs. 3 UAbs. 1 Satz 2**. Beide lösen jedoch den fehlenden Geltungsbeginn von Art. 49 bzw. Art. 27 im Übergangszeitraum nicht auf.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das zeitliche Auseinanderfallen folgt exakt aus Art. 5 Abs. 2 UAbs. 2 und Art. 113; das Lean-Modell entscheidet die Übergangsfrage nicht einseitig, sondern liefert bei fehlender Registrierung vor dem 2. 8. 2026 bzw. fehlender Folgenabschätzung vor dem 2. 12. 2027 ehrlich `.offen` (`art5_echtzeit_biometrie_grenzen`).

---

<a id="eu-bef-111"></a>
### EU-BEF-111 — Auslegungsdivergenz bei der Hochrisiko-Selbsteinstufungsausnahme nach Art. 6 Abs. 3

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 6 Abs. 3 UAbs. 1–3 und Abs. 4 i.V.m. Anhang III
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/HochrisikoUndGPAI.lean` (`theorem art6_anhangIII_grenzen_und_lesarten`, `theorem art6_3_profiling_immer_hochriskant_definition`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 6 Abs. 3 UAbs. 1 gilt ein in Anhang III genanntes KI-System abweichend von Abs. 2 nicht als hochriskant, wenn es kein erhebliches Risiko für Gesundheit, Sicherheit oder Grundrechte birgt; UAbs. 2 bestimmt, dass UAbs. 1 gilt, wenn eine der Bedingungen Buchst. a bis d erfüllt ist (z. B. Buchst. a: „eine eng gefasste Verfahrensaufgabe“). Ist bei einem HR-System (Anhang III Nr. 4) zwar Buchst. a erfüllt, die Risikofreiheit nach UAbs. 1 aber ungeklärt (`.offen`), liefert die kumulative Lesart (`LesartArt6Abs3.kumulativ`) `.offen`, während die Konkretisierungslesart (`LesartArt6Abs3.konkretisierung`) das System bereits als nicht hochriskant (`.nein`) aus dem Hochrisiko-Regime herausnimmt (`art6_anhangIII_grenzen_und_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine strukturelle Auslegungsmehrdeutigkeit an der Schnittstelle von UAbs. 1 und UAbs. 2 (`U`). Die Wirkung ist `W2`, weil die Selbsteinstufungsausnahme bewusst vorgesehen wurde, aber bis zur Klärung durch Leitlinien (Art. 6 Abs. 5) und Gerichte Auslegungs- und Missbrauchsrisiken birgt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusst eingefügter Filter mit zweifacher Gegenregel: (1) Nimmt das System ein Profiling natürlicher Personen vor, ist es nach Art. 6 Abs. 3 UAbs. 3 unter *beiden* Lesarten zwingend hochriskant (`art6_3_profiling_immer_hochriskant_definition`). (2) Jeder Anbieter, der sich auf Art. 6 Abs. 3 beruft, muss seine Bewertung vor Inverkehrbringen dokumentieren und nach Art. 6 Abs. 4 i.V.m. Art. 49 Abs. 2 registrieren.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Spannungsverhältnis zwischen UAbs. 1 und UAbs. 2 ist im Verordnungswortlaut angelegt; das Lean-Modell bildet beide Auslegungen über `LesartArt6Abs3` nebeneinander ab und trennt die objektive Hochrisiko-Einordnung sauber von der an die Anbieterauffassung anknüpfenden Dokumentationspflicht des Abs. 4.

---

<a id="eu-bef-112"></a>
### EU-BEF-112 — Einjährige Bußgeld- und Vollzugslücke bei GPAI-Pflichten (2025/2026)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 88–94, Art. 101 Abs. 1, Art. 111 Abs. 3 i.V.m. Art. 113 Abs. 2 und Abs. 3 Buchst. b
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026 (Übergangslücke 2. 8. 2025–1. 8. 2026 inzwischen abgelaufen; Art. 111 Abs. 3 gilt bis 2. 8. 2027)
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/TransparenzUndSanktionen.lean` (`theorem art101_gpai_bussgeld_grenzen`), `EuLawLean/AIAct/HochrisikoUndGPAI.lean` (`theorem gpai_schwellen_und_widerlegung`), `EuLawLean/AIAct/GeltungUndVerbote.lean` (`theorem art113_stichtage_beidseitig`)
- **Sachverhalt & Auslösefall (AK-3):** Die materiellen Pflichten für Anbieter neuer GPAI-Modelle (Kapitel V, Art. 51–56) gelten seit dem `2. 8. 2025` (Art. 113 Abs. 3 Buchst. b). Sowohl die Kommissions-Geldbußen nach Art. 101 („mit Ausnahme des Artikels 101“) als auch die ausschließlichen Aufsichts-, Auskunfts-, Bewertungs- und Durchsetzungsbefugnisse der Kommission in **Art. 88 bis 94** (die in **Kapitel IX Abschnitt 5** stehen, der in Art. 113 Buchst. b nicht aufgeführt ist) wurden jedoch erst ein Jahr später zum allgemeinen Geltungsbeginn am `2. 8. 2026` (Art. 113 Abs. 2) anwendbar. Für ein ab dem 2. 8. 2025 in Verkehr gebrachtes GPAI-Modell bestanden daher zwischen 2. 8. 2025 und 1. 8. 2026 materielle Kapitel-V-Pflichten ohne anwendbare Kommissions-Durchsetzungs- und Bußgeldbefugnisse (`art101_gpai_bussgeld_grenzen`). Für vor dem 2. 8. 2025 in Verkehr gebrachte GPAI-Modelle gewährt Art. 111 Abs. 3 zudem eine Übergangsfrist bis zum `2. 8. 2027`.
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Systembruch zwischen Pflichtenbeginn und Durchsetzungs-/Sanktionsbeginn (`K`). Die Wirkung ist `W2`, weil der zeitliche Versatz für Art. 101 bewusst als einjährige Schonfrist angelegt und zeitlich auf das Fenster 2025/2026 begrenzt war (seit 2. 8. 2026 sind Kapitel IX Abschnitt 5 und Art. 101 voll anwendbar).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für Art. 101 war der Aufschub bis 2. 8. 2026 ausdrücklich gewollt („mit Ausnahme des Artikels 101“); die gleichzeitige Nichtaufnahme von Kapitel IX Abschnitt 5 (Art. 88–94) in Art. 113 Buchst. b bewirkte jedoch darüber hinaus, dass auch die Untersuchungs- und Anordnungsbefugnisse der Kommission im ersten Jahr fehlten. Seit dem 2. 8. 2026 ist diese Vollzugslücke geschlossen; nationale Durchsetzung ist wegen Art. 88 Abs. 1 (ausschließliche Kommissionszuständigkeit) nicht vorgesehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist die beidseitigen Stichtage 2. 8. 2025, 2. 8. 2026 und 2. 8. 2027 unmittelbar aus Art. 111 Abs. 3 und Art. 113; die Einzelheiten der Untersuchungsbefugnisse nach Art. 88–94 sind im Lean-Modell nicht separat formalisiert, aber gegen `sources/extracts/02024R1689-20260727.txt` geprüft.

---

<a id="eu-bef-113"></a>
### EU-BEF-113 — Ungeklärter Null-Umsatz-Grenzfall bei KMU- und Midcap-Bußgelddeckeln (`min(Festbetrag, p % × 0)`)

- **Rechtsakt / CELEX:** KI-Verordnung / AI Act (EU) 2024/1689, konsolidiert 27. 7. 2026 (`02024R1689-20260727`)
- **Normstelle:** Art. 99 Abs. 6 und Abs. 6a i.V.m. Art. 99 Abs. 3–5
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 inkl. VO (EU) 2026/1744 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/AIAct/TransparenzUndSanktionen.lean` (`theorem art99_stufen_und_kmu_midcap_umkehr`, `theorem art99_kmu_nie_hoeher_als_grossunternehmen`)
- **Sachverhalt & Auslösefall (AK-3):** Während für Großunternehmen nach Art. 99 Abs. 3–5 der *höhere* Wert aus Festbetrag und Umsatzprozentsatz gilt, ordnet Art. 99 Abs. 6 für KMU einschließlich Start-up-Unternehmen in Abs. 3, 4 und 5 jeweils den *niedrigeren* Betrag an — und Art. 99 Abs. 6a (eingefügt durch VO (EU) 2026/1744 ab 27. 7. 2026) erstreckt dies für kleine Midcaps auf Abs. 4 und 5 (nicht auf Abs. 3). Für ein neu gegründetes Start-up mit `0 EUR` Vorjahresumsatz regelt der Wortlaut nicht, wie der Prozentdeckel zu behandeln ist: In `art99_stufen_und_kmu_midcap_umkehr` weichen bei einem Verstoß gegen Art. 50 (`transparenzArt50Abs4g`) und 1 EUR Bußgeld die strikte Wortlautannahme (`LesartArt99Nullumsatz.wortlaut` → `.nein`, da `min(15 Mio. EUR, 3 % × 0) = 0`) und die offene Auslegung (`ohneVorjahresumsatzOffen` → `.offen`) voneinander ab.
- **Wirkung & Begründung (AK-2):** Ursache ist eine planwidrige Regelungs- und Auslegungsunklarheit im Null-Umsatz-Grenzfall (`U`). Die Wirkung ist `W2`, weil Behörden und Gerichte den Grenzfall über Art. 99 Abs. 1 („wirksam, verhältnismäßig und abschreckend“) oder den funktionalen Unternehmensbegriff lösen dürften, der Wortlaut bis zu einer Klärung aber Rechtsunsicherheit lässt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste KMU-Privilegierung in Art. 99 Abs. 6 und 6a, jedoch ohne ausdrückliche Sonderregel für fehlenden Vorjahresumsatz. Gegenregeln: (1) Art. 99 Abs. 1 verlangt wirksame, verhältnismäßige und abschreckende Sanktionen (einschließlich nichtmonetärer Maßnahmen); (2) der funktionale Unternehmensbegriff des EuGH (wirtschaftliche Einheit) verhindert bei Konzerntöchtern regelmäßig einen 0-EUR-Deckel; (3) für kleine Midcaps bleibt bei Art.-5-Verstößen (Abs. 3) ausdrücklich der höhere Betrag anwendbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell kennzeichnet `LesartArt99Nullumsatz` ausdrücklich als **Modellannahme** für einen im Verordnungswortlaut nicht geregelten Grenzfall; das bewiesene Beispiel betrifft `transparenzArt50Abs4g` (Art. 99 Abs. 4 Buchst. g) und legt keinen Mindestbetrag eigenmächtig fest.

---

<a id="eu-bef-114"></a>
### EU-BEF-114 — Gegenläufige Vorbehalte nationaler Bußgeldbeschränkungen in den Omnibus-Richtlinien (Klausel-RL vs. UGP-RL vs. VRRL)

- **Rechtsakt / CELEX:** Klauselrichtlinie (`01993L0013-20220528`), UGP-RL (`02005L0029-20260927`) & Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** RL 93/13 Art. 8b Abs. 2 i.V.m. Abs. 4; RL 2005/29 Art. 13 Abs. 3 Satz 2 Buchst. a–b (Kontrast RL 2011/83 Art. 24)
- **Fassung / Stand:** RL 93/13 (`01993L0013-20220528`), RL 2005/29 (`02005L0029-20260927`), RL 2011/83 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/KlauselRL/UnverbindlichkeitUndSanktionen.lean` (`theorem art8b_2_beschraenkt_auch_cpc_art8b_4`), `EuLawLean/UGP/RechtsbehelfeUndSanktionen.lean` (`theorem art13_3_satz2_unbeschadet_cpc_lesarten`)
- **Externe Belege:** Omnibus-Richtlinie (EU) 2019/2161 ErwG 14; VO (EU) 2017/2394 (CPC-VO) Art. 9 Abs. 4 Buchst. h und Abs. 5.
- **Sachverhalt & Auslösefall (AK-3):** Die drei durch die Omnibus-RL (EU) 2019/2161 geänderten Verbraucher-Richtlinien regeln mitgliedstaatliche Sanktionsbeschränkungen gegenläufig: (1) Nach **Art. 8b Abs. 2 RL 93/13** können Mitgliedstaaten *alle* Sanktionen ohne verfassungsrechtliche Begründung auf Listen- oder Wiederholungsverstöße beschränken — und nach Abs. 4 („Unbeschadet des Absatzes 2 dieses Artikels“) geht diese Beschränkung sogar der 4-%-CPC-Pflicht vor (`art8b_2_beschraenkt_auch_cpc_art8b_4`). (2) Nach **Art. 13 Abs. 3 Satz 2 UGP-RL** dürfen Mitgliedstaaten dagegen lediglich „die Verhängung von Geldbußen aus verfassungsrechtlichen Gründen beschränken“ (nur auf Art. 6–9/Anhang I sowie Wiederholungsverstöße gegen die Generalklausel), und zwar ausdrücklich „Unbeschadet der genannten Verordnung“ (VO (EU) 2017/2394; `art13_3_satz2_unbeschadet_cpc_lesarten`). (3) **Art. 24 VRRL** sieht überhaupt keine vergleichbare Beschränkungsoption vor.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Systembruch zwischen drei parallel reformierten Richtlinien sowie die mehrdeutige „Unbeschadet“-Formel in Art. 13 Abs. 3 Satz 2 UGP-RL (`K`). Die Wirkung ist `W2`, weil es sich um eng begrenzte nationale Verfassungs- bzw. Bestimmtheitsvorbehalte handelt (ErwG 14 RL 2019/2161), über die kein Unternehmer selbst verfügen kann.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Differenzierung in ErwG 14 RL (EU) 2019/2161 (Rechnungtragung verfassungsrechtlicher Bestimmtheitsgebote *nulla poena sine lege certa* bei offenen Generalklauseln). In der UGP-RL bleiben nach dem Verweis „Unbeschadet der genannten Verordnung“ die sonstigen CPC-Befugnisse (VO 2017/2394 Art. 9 Abs. 4 Buchst. h, Abs. 5) unberührt, und die Option steht allein dem Mitgliedstaat (nicht dem Gewerbetreibenden) zu.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Klausel-RL-Modell beweist den Vorrang von Art. 8b Abs. 2 auch im CPC-Verfahren (`art8b_2_beschraenkt_auch_cpc_art8b_4`), während `RechtsbehelfeUndSanktionen.lean` für Art. 13 Abs. 3 Satz 2 explizit beide „Unbeschadet“-Lesarten (`.cpcBussgeldbefugnisseBleibenUnberuehrt` vs. `.verfassungsoptionEntbindetAuchImCpc`) sowie enge vs. weite nationale Reichweite abbildet (`art13_3_satz2_unbeschadet_cpc_lesarten`), ohne national erlaubte Geldbußen jemals als unionsrechtswidrig (`.nein`) einzustufen.

---

<a id="eu-bef-115"></a>
### EU-BEF-115 — Omnibus-Bußgeldrahmen abhängig von Umsatzinformation ohne Höher-von-beiden-Regel (4 % vs. 2 Mio. EUR)

- **Rechtsakt / CELEX:** Klauselrichtlinie (`01993L0013-20220528`), UGP-RL (`02005L0029-20260927`) & Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** RL 93/13 Art. 8b Abs. 4–5; RL 2005/29 Art. 13 Abs. 3 Satz 1 und Abs. 4; RL 2011/83 Art. 24 Abs. 3–4 (Kontrast Abs. 6)
- **Fassung / Stand:** RL 93/13 (`01993L0013-20220528`), RL 2005/29 (`02005L0029-20260927`), RL 2011/83 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/KlauselRL/UnverbindlichkeitUndSanktionen.lean` (`theorem art8b_4_und_5_grenzwerte_50mio_beidseitig`, `theorem art8b_4_und_5_umsatz_informations_asymmetrie_universal`, `theorem art8b_null_umsatz_grenzfall`), `EuLawLean/UGP/RechtsbehelfeUndSanktionen.lean` (`theorem art13_3_und_4_grenzwerte_50mio_beidseitig`, `theorem art13_3_und_4_umsatz_informations_asymmetrie_universal`, `theorem art13_null_umsatz_grenzfall`)
- **Externe Belege:** Omnibus-Richtlinie (EU) 2019/2161 vom 27. 11. 2019, ABl. L 328/7, ErwG 13; VO (EU) 2017/2394 (CPC-VO) Art. 9 Abs. 3 und Art. 21; vergleichend DSGVO Art. 83 Abs. 4–6 („je nachdem, welcher Betrag der höhere ist“) sowie [EU-BEF-113](#eu-bef-113).
- **Sachverhalt & Auslösefall (AK-3):** Alle drei durch die Omnibus-Richtlinie (EU) 2019/2161 harmonisierten CPC-Sanktionsvorschriften (RL 93/13 Art. 8b Abs. 4–5, UGP-RL Art. 13 Abs. 3 Satz 1 & Abs. 4, VRRL Art. 24 Abs. 3–4) knüpfen den unionsrechtlichen Mindest-Höchstbetrag von 2 Mio. EUR ausdrücklich als bloßen Auffangtatbestand daran, dass „keine Informationen über den Jahresumsatz“ des Unternehmers verfügbar sind. Sind Informationen über den Jahresumsatz im betreffenden Mitgliedstaat verfügbar, verlangt das Unionsrecht lediglich „mindestens 4 % des Jahresumsatzes“ ohne Höher-von-beiden-Regel (`art8b_4_und_5_umsatz_informations_asymmetrie_universal`, `art13_3_und_4_umsatz_informations_asymmetrie_universal`). Bei einem bekannt gewordenen Jahresumsatz unter 50 Mio. EUR (etwa 49 999 975 EUR in ganzen Euro) genügt unionsrechtlich bereits ein Höchstbetrag unter 2 Mio. EUR (1 999 999 EUR), bei bekanntem Nullumsatz (`0 EUR`) sogar `0 EUR` (`art8b_4_und_5_grenzwerte_50mio_beidseitig`, `art8b_null_umsatz_grenzfall`, `art13_3_und_4_grenzwerte_50mio_beidseitig`, `art13_null_umsatz_grenzfall`), während fehlende Informationen zu einem Großunternehmen (1 Mrd. EUR) mit mindestens 2 Mio. EUR statt 40 Mio. EUR deckeln. Demgegenüber enthält Art. 24 Abs. 6 VRRL für Finanzdienstleistungs-Fernabsatzverträge überhaupt keinen 4-%-/2-Mio.-EUR-Mindestrahmen.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Systemlücke durch den Verzicht auf eine *Max*-Kombination zugunsten eines reinen Informationsschalters (`L` statt `G`, da bei 50 Mio. EUR kein Sprung durch Umsatzänderung, sondern durch Verfügbarkeit von Umsatzdaten eintritt). Die Wirkung ist `W2`, weil es sich um harmonisierte **Mindest**vorgaben handelt („mindestens“), die Mitgliedstaaten nach oben verschärfen können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gestaltung in ErwG 13 RL (EU) 2019/2161: „mindestens“ erlaubt strengere nationale Bußgelddeckel bis hin zum weltweiten Umsatz oder eine nationale Höher-von-beiden-Regel wie in DSGVO Art. 83 (vgl. [EU-BEF-064](#eu-bef-064)). Gegenregeln gegen Informationsverweigerung sind die Ermittlungs- und Auskunftsbefugnisse nach Art. 9 Abs. 3 VO (EU) 2017/2394 sowie die Zumessung nach dem erlangten finanziellen Vorteil (Art. 8b Abs. 3 Buchst. d RL 93/13, Art. 13 Abs. 2 Buchst. d UGP-RL, Art. 24 Abs. 2 Buchst. d VRRL).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Beide Lean-Module beweisen symmetrisch sowohl die exakten zweiseitigen Grenzen rund um 50 Mio. EUR (in ganzen Euro `49_999_975` vs. `50_000_000`) als auch den universellen Satz über die Informationsasymmetrie und den Nullumsatz-Grenzfall (`some 0` vs. `none`).

---

<a id="eu-bef-116"></a>
### EU-BEF-116 — Richterrechtliche Überformung der Rechtsfolgen missbräuchlicher Klauseln in Art. 6 Abs. 1 und Art. 7 Abs. 1

- **Rechtsakt / CELEX:** Klauselrichtlinie 93/13/EWG (`01993L0013-20220528`)
- **Normstelle:** Art. 6 Abs. 1 i.V.m. Art. 7 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 28. 5. 2022 (`01993L0013-20220528`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/KlauselRL/UnverbindlichkeitUndSanktionen.lean` (`theorem art6_1_wortlaut_vs_eugh_rechtsfolge`, `theorem art6_1_eugh_nie_geltungserhaltende_reduktion`, `theorem art6_1_kasler_grenzen_und_verbraucherwiderspruch`, `theorem art6_1_bankM_asymmetrie_bank_vs_verbraucher`, `theorem art7_amtspruefung_lesarten`)
- **Externe Belege:** EuGH, Urteil vom 14. 6. 2012, *Banco Español de Crédito*, Rs. C-618/10, ECLI:EU:C:2012:349; Urteil vom 30. 4. 2014, *Kásler und Káslerné Rábai*, Rs. C-26/13, ECLI:EU:C:2014:282; Urteil vom 21. 12. 2016, *Gutiérrez Naranjo u. a.*, verb. Rs. C-154/15, C-307/15 und C-308/15, ECLI:EU:C:2016:980; Urteil vom 15. 6. 2023, *Bank M.*, Rs. C-520/21, ECLI:EU:C:2023:478; Urteil vom 4. 6. 2009, *Pannon GSM*, Rs. C-243/08, ECLI:EU:C:2009:350; vgl. strukturell ähnlich zu *Sturgeon* [EU-BEF-084](#eu-bef-084).
- **Sachverhalt & Auslösefall (AK-3):** Dem Wortlaut nach verpflichtet Art. 6 Abs. 1 die Mitgliedstaaten lediglich vorzusehen, „daß mißbräuchliche Klauseln in Verträgen, die ein Gewerbetreibender mit einem Verbraucher geschlossen hat, für den Verbraucher unverbindlich sind, und legen die Bedingungen hierfür in ihren innerstaatlichen Rechtsvorschriften fest“, sowie dass der Vertrag im Übrigen bindend bleibt, „wenn er ohne die mißbräuchlichen Klauseln bestehen kann“. Ob und wie Gerichte eine Klausel geltungserhaltend umgestalten dürfen, welche Rückabwicklungsansprüche bei Gesamtnichtigkeit bestehen und ob Gerichte von Amts wegen prüfen müssen, lässt der Text von Art. 6 Abs. 1 und Art. 7 Abs. 1 offen (`art6_1_wortlaut_vs_eugh_rechtsfolge`, `art7_amtspruefung_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist richterrechtliche Ausfüllung weit gefasster Richtlinienvorgaben (`U`). Die Wirkung ist `W2`, weil keine planwidrige Schutzlücke zulasten der Verbraucher vorliegt, sondern der EuGH im Gegenteil eine gefestigte abschreckende Rechtsfolgen-Dogmatik entwickelt hat; für die Normadressaten ist die konkrete Rechtsfolge gleichwohl erst aus der Rechtsprechung und nicht allein aus dem Richtlinientext ablesbar.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der EuGH schließt eine richterliche geltungserhaltende Reduktion ausnahmslos aus (*Banco Español*; `art6_1_eugh_nie_geltungserhaltende_reduktion`), lässt eine Ersetzung durch dispositives Recht nur ausnahmsweise bei sonst drohender besonders nachteiliger Gesamtnichtigkeit und fehlendem Widerspruch des Verbrauchers zu (*Kásler*; `art6_1_kasler_grenzen_und_verbraucherwiderspruch`), versagt der Bank bei Gesamtnichtigkeit jede über die Kapitalrückgewähr hinausgehende Nutzungsentschädigung (*Bank M.*, Tenor, im Gegensatz zu weitergehenden Verbraucheransprüchen; `art6_1_bankM_asymmetrie_bank_vs_verbraucher`) und verpflichtet nationale Gerichte ab Vorliegen der rechtlichen und tatsächlichen Grundlagen zur Amtsprüfung (*Pannon GSM*; `art7_amtspruefung_lesarten`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt sauber zwischen dem offenen Normwortlaut (`.wortlautNationalOffen` / `.wortlautOhneAmtspruefung`) und der unionsrechtlich verbindlichen EuGH-Rechtslage (`.eughRechtsprechung` / `.eughAmtspruefungPflicht`), einschließlich der Ablehnungsbefugnis des belehrten Verbrauchers (`.offen` ohne Aufklärung).

---

<a id="eu-bef-117"></a>
### EU-BEF-117 — Bereichsausnahme für dispositives nationales Recht ergibt sich erst aus ErwG 13 (nicht aus Art. 1 Abs. 2)

- **Rechtsakt / CELEX:** Klauselrichtlinie 93/13/EWG (`01993L0013-20220528`, `31993L0013`)
- **Normstelle:** Art. 1 Abs. 2 i.V.m. ErwG 13
- **Fassung / Stand:** Konsolidierte Fassung vom 28. 5. 2022 (`01993L0013-20220528`) & Erstfassung ABl. L 95/29 (`31993L0013`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/KlauselRL/GeltungUndKontrolle.lean` (`theorem art1_2_dispositives_recht_lesarten_divergenz`, `theorem richtlinieAnwendbar_beispiele_und_grenzen`)
- **Externe Belege:** EuGH, Urteil vom 21. 3. 2013, *RWE Vertrieb*, Rs. C-92/11, ECLI:EU:C:2013:180, Rn. 26 und Tenor 1.
- **Sachverhalt & Auslösefall (AK-3):** Art. 1 Abs. 2 nimmt dem Wortlaut nach nur „Vertragsklauseln, die auf bindenden Rechtsvorschriften oder auf Bestimmungen oder Grundsätzen internationaler Übereinkommen beruhen“, von der Richtlinie aus. Erst ErwG 13 (`31993L0013`) stellt klar, dass diese Wendung über zwingendes Recht hinaus auch „Regeln, die nach dem Gesetz zwischen den Vertragsparteien gelten, wenn nichts anderes vereinbart wurde“ (dispositives Gesetzesrecht) erfasst (`art1_2_dispositives_recht_lesarten_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Begriffsdivergenz zwischen verfügendem Artikeltext („bindend“) und Erwägungsgrund (`U`). Die Wirkung ist `W2`, weil ErwG 13 gemeinsam mit der ständigen EuGH-Rechtsprechung eine bewusste Bereichsausnahme für gesetzliche Leitbilder der jeweiligen Vertragskategorie begründet, ohne dem Verwender eine Umgehung über dispositive Vorschriften anderer Vertragstypen zu eröffnen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** In *RWE Vertrieb* (Rs. C-92/11, Rn. 26) bestätigt der EuGH einerseits die Einbeziehung dispositiven Gesetzesrechts gemäß ErwG 13 („auf bindenden Rechtsvorschriften“), begrenzt diese Ausnahme jedoch strikt in Tenor 1 darauf, dass die übernommene Vorschrift gesetzlich gerade für die **betreffende Vertragskategorie** gilt; überträgt ein Gewerbetreibender eine dispositive Vorschrift einer **anderen** Vertragskategorie in seine AGB, greift Art. 1 Abs. 2 nicht (`richtlinieAnwendbar_beispiele_und_grenzen`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell bildet sowohl die enge Wortlautlesart (`.nurZwingendWortlaut`) als auch die verbindliche ErwG-13-/EuGH-Lesart (`.inklDispositivErwG13EuGH`) explizit gegeneinander ab und trennt in `RechtsgrundlageKlausel` sauber zwischen `.dispositiveRechtsvorschrift` und `.dispositiveRechtsvorschriftAndererVertragstyp` (`art1_2_dispositives_recht_lesarten_divergenz`).

---

<a id="eu-bef-118"></a>
### EU-BEF-118 — Schwellenklippen in Anhang I Teil B: kumulative Doppelschwelle bei Metallpressen (Hub > 6 mm und > 30 mm/s) und 3-m-Absturzgrenze bei Personenhebegeräten

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`)
- **Normstelle:** Anhang I Teil B Nr. 9 und 14 i.V.m. Art. 25 Abs. 3–4
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Berichtigung ABl. L, 2026/90989 (Anhang V) noch nicht konsolidiert und ohne Auswirkung; Stand 11. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Maschinen/GeltungUndHochrisiko.lean` (`theorem grenze_anhangI_teilB_nr9_pressen`, `theorem grenze_anhangI_teilB_nr14_personenheben`), `EuLawLean/Maschinen/AkteureUndKonformitaet.lean` (`theorem art25_modulmatrix_zeugen`)
- **Sachverhalt & Auslösefall (AK-3):** Anhang I Teil B Nr. 9 erfasst handbeschickte Metallkaltbearbeitungspressen nur, wenn ihre beweglichen Teile „einen Hub von mehr als 6 mm und eine Geschwindigkeit von mehr als 30 mm/s haben können“; Nr. 14 erfasst Personenhebegeräte nur, wenn die Gefährdung „durch einen Absturz aus einer vertikalen Höhe von mehr als 3 m besteht“. Auslösefall: Pressen mit (6 mm, 31 mm/s) oder (7 mm, 30 mm/s) und ein Hebegerät mit genau 300 cm Absturzhöhe fallen nicht unter Anhang I, sondern unter Art. 25 Abs. 4; erst (7 mm, 31 mm/s) bzw. 301 cm lösen Teil B und damit Art. 25 Abs. 3 aus (`grenze_anhangI_teilB_nr9_pressen`, `grenze_anhangI_teilB_nr14_personenheben`).
- **Wirkung & Begründung (AK-2):** Harte Schwellenkante an quantitativen Kriterien (`G`), bei Nr. 9 mit zwei kumulativen Schwellen. Unterhalb entfällt die Normbindung des Art. 25 Abs. 3 UAbs. 2, und der Hersteller wendet nach Art. 25 Abs. 4 „das in Anhang VI beschriebene Verfahren der internen Fertigungskontrolle (Modul A) an“ (`art25_modulmatrix_zeugen`). Die Schwellen sind bewusste Kategoriebildung des Gesetzgebers, daher `W2`. Folgewirkung: Ohne Pflicht zur Drittprüfung fehlt für nicht selbstentwickelnde KI-Sicherheitsfunktionen solcher Maschinen auch die Voraussetzung der Hochrisikoeinstufung nach Art. 6 Abs. 1 Buchst. b AI Act.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Anhang III gilt unterhalb der Schwellen unverändert, und die Marktüberwachung nach Art. 43 ff. bleibt anwendbar. Die Kommission kann Anhang I nach Art. 6 Abs. 2 und 7 durch delegierte Rechtsakte anpassen. EuGH-Rechtsprechung zu den Schwellen liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Schwellen sind im Unionsrecht angelegt. Das Modell rechnet in ganzen Millimetern, mm/s und Zentimetern; die vollständige Normanwendung nach Art. 25 Abs. 3 ist Parameter (`vollstaendigNachNormenOderGemeinsamenSpez`).

---

<a id="eu-bef-119"></a>
### EU-BEF-119 — Geltung delegierter KI-Rechtsakte: DE/PL „ab dem 2. August 2028“ vs. EN/FR/IT/ES/NL Höchstfrist („by“, „au plus tard“)

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`)
- **Normstelle:** Art. 8 Abs. 4 Satz 2 i.V.m. Art. 47 Abs. 2 Satz 2
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Berichtigung ABl. L, 2026/90989 (Anhang V) noch nicht konsolidiert und ohne Auswirkung; Stand 11. 12. 2026; Geltung bis: 1. 8. 2028
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Maschinen/GeltungUndHochrisiko.lean` (`theorem art8_uabs4_sprachabweichung_20280801_vs_20280802`, `theorem grenze_art8_abs4_vollanwendung_20270119_vs_20270120`)
- **Externe Belege:** VO (EU) 2026/1744, Art. 3 Nr. 1 (ELI http://data.europa.eu/eli/reg/2026/1744/oj), und konsolidierte Sprachfassungen `02023R1230-20260727`, Art. 8 Abs. 4 Satz 2: EN „Those delegated acts shall apply by 2 August 2028.“; FR „Ces actes délégués sont applicables le 2 août 2028 au plus tard.“; IT „si applicano entro il 2 agosto 2028“; ES „se aplicarán a más tardar el 2 de agosto de 2028“; NL „worden uiterlijk op 2 augustus 2028“; PL „stosuje się od dnia 2 sierpnia 2028 r.“ (wie DE). Keine Berichtigung zu dieser Stelle; `32026R1744R(01)` (ABl. L, 2026/90810) betrifft nur Art. 6 Abs. 1b AI Act. EuGH, Urteil vom 7. 12. 1995, *Rockfon*, Rs. C-449/93, Rn. 28.
- **Sachverhalt & Auslösefall (AK-3):** Art. 8 Abs. 4 Satz 2 (eingefügt durch VO (EU) 2026/1744) lautet in DE „Diese delegierten Rechtsakte gelten ab dem 2. August 2028“; EN, FR, IT, ES und NL formulieren eine Höchstfrist, PL deckt sich mit DE. Die Befugnis zum Erlass besteht seit dem 27. 7. 2026: „Die Befugnis zum Erlass delegierter Rechtsakte gemäß Artikel 8 Absatz 3 wird der Kommission für einen Zeitraum von fünf Jahren ab dem 27. Juli 2026 übertragen“ (Art. 47 Abs. 2 Satz 2). Auslösefall: Die Kommission erlässt 2027 einen delegierten Rechtsakt mit KI-Anforderungen an Anhang III, der vor dem 2. 8. 2028 gelten soll. Nach DE/PL gilt er erst ab 2. 8. 2028, nach EN/FR ab seinem eigenen Geltungsbeginn, frühestens aber ab 20. 1. 2027, weil Art. 8 und Anhang III erst mit der Vollanwendung nach Art. 54 Abs. 2 gelten (`grenze_art8_abs4_vollanwendung_20270119_vs_20270120`). Am 1. 8. 2028 divergieren die Fassungen, ab 2. 8. 2028 decken sie sich (`art8_uabs4_sprachabweichung_20280801_vs_20280802`).
- **Wirkung & Begründung (AK-2):** Abweichung zwischen verbindlichen Sprachfassungen im verfügenden Teil (`S`). Eine Auffang- oder Umleitungsnorm fehlt, daher kein `W1`. Das Ergebnis hängt von der einheitlichen Auslegung ab (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei divergierenden Sprachfassungen ist die Vorschrift nach Systematik und Zweck einheitlich auszulegen (st. Rspr., etwa *Rockfon*). Für die Höchstfrist-Lesart spricht, dass die KI-Anforderungen spätestens mit der Hochrisikoeinstufung nach Art. 6 Abs. 1 i.V.m. Art. 113 AI Act am 2. 8. 2028 vorliegen sollen; die DE/PL-Lesart schließt nur eine frühere Geltung aus. Eine Berichtigung liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Abweichung ist im Unionsrecht angelegt. Das Modell bildet beide Lesarten (`LesartArt8KIDatum`) und den Erlass als Parameter (`erlassen : Option Bool`) ab; ob die Kommission bereits einen delegierten Rechtsakt erlassen hat, setzt es nicht voraus.

---

<a id="eu-bef-120"></a>
### EU-BEF-120 — Herstellerfiktion bei jeder konformitätsrelevanten Veränderung für Einführer/Händler (Art. 17), für sonstige Personen nur bei wesentlicher Veränderung (Art. 18)

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`)
- **Normstelle:** Art. 17 vs. Art. 18 Abs. 1 i.V.m. Art. 3 Nr. 16
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Berichtigung ABl. L, 2026/90989 (Anhang V) noch nicht konsolidiert und ohne Auswirkung; Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Maschinen/AkteureUndKonformitaet.lean` (`theorem art17_vs_art18_schwellenasymmetrie`)
- **Externe Belege:** RL 2009/104/EG über Mindestvorschriften für Sicherheit und Gesundheitsschutz bei Benutzung von Arbeitsmitteln durch Arbeitnehmer (ELI http://data.europa.eu/eli/dir/2009/104/oj).
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 17 gilt ein Einführer oder Händler als Hersteller, wenn er ein bereits in Verkehr gebrachtes Produkt „so verändert, dass sich dies auf die Konformität mit den geltenden Anforderungen auswirken kann“. Für alle übrigen Personen verlangt Art. 18 eine wesentliche Veränderung: „Eine natürliche oder juristische Person, die eine wesentliche Veränderung an einer Maschine oder einem dazugehörigen Produkt vornimmt, gilt für die Zwecke dieser Verordnung als Hersteller“. Art. 3 Nr. 16 setzt dafür zusätzlich voraus, dass Schutzeinrichtungen mit Anpassung der Sicherheitssteuerung (Buchst. a) oder Maßnahmen zur Stabilität oder Festigkeit (Buchst. b) erforderlich werden. Auslösefall: Eine vom Hersteller nicht vorgesehene Parameteränderung erhöht ein bestehendes Risiko, erfordert aber keine Maßnahme nach Buchst. a oder b. Ein Händler, der so ändert, wird Hersteller, ein Betreiber nicht (`art17_vs_art18_schwellenasymmetrie`).
- **Wirkung & Begründung (AK-2):** Unterschiedliche Tatbestandsschwellen für dieselbe Rechtsfolge innerhalb eines Rechtsakts (`K`). Die Abstufung nach Marktrolle ist bewusst gewählt, daher `W2`; Art. 17 erfasst zudem unvollständige Maschinen, Art. 18 nicht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der CRA stuft ebenso nach Rolle ab (Art. 21 vs. Art. 22, vgl. EU-BEF-027). Unterhalb der Schwelle des Art. 3 Nr. 16 treffen den Betreiber keine Herstellerpflichten; die Arbeitgeberpflichten aus der RL 2009/104/EG bleiben unberührt. EuGH-Rechtsprechung liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Ergebnis hängt von keiner Lesart ab. Das Modell übergibt die Konformitätsrelevanz nach Art. 17 als `Option Bool` und die Merkmale des Art. 3 Nr. 16 einzeln.

---

<a id="eu-bef-121"></a>
### EU-BEF-121 — FR-Einwandsfrist gegen delegierte Rechtsakte drei statt zwei Monate (Verlängerung drei statt zwei Monate)

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`)
- **Normstelle:** Art. 47 Abs. 6 i.d.F. VO (EU) 2026/1744
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Berichtigung ABl. L, 2026/90989 (Anhang V) noch nicht konsolidiert und ohne Auswirkung; Stand 11. 12. 2026; Geltung bis: Berichtigung der FR-Fassung; Prüftermin: 30. 6. 2027
- **Klassifizierung:** `S` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1230-20260727.txt` (Art. 47 Abs. 6)
- **Externe Belege:** FR-Fassung der VO (EU) 2026/1744, Art. 3 Nr. 3 Buchst. b (ELI http://data.europa.eu/eli/reg/2026/1744/oj), und konsolidierte FR-Fassung `02023R1230-20260727`, Art. 47 Abs. 6: „dans un délai de trois mois à compter de la notification de cet acte“ und „Ce délai est prolongé de trois mois“. EN: „within a period of two months“ und „extended by two months“; IT „entro il termine di due mesi“; ES „en un plazo de dos meses“ und „se prorrogará dos meses“; PL „w terminie dwóch miesięcy“. FR-Erstfassung `32023R1230`, Art. 47 Abs. 6: „dans un délai de deux mois à compter de la notification“ und „prolongé de deux mois“. Keine FR-Berichtigung zu Art. 47 Abs. 6.
- **Sachverhalt & Auslösefall (AK-3):** In der DE-Fassung tritt ein delegierter Rechtsakt nur in Kraft, wenn weder Parlament noch Rat „innerhalb einer Frist von zwei Monaten nach Übermittlung dieses Rechtsakts an das Europäische Parlament und den Rat Einwände erhoben haben“; „Auf Initiative des Europäischen Parlaments oder des Rates wird diese Frist um zwei Monate verlängert“. Die FR-Fassung nennt in beiden Sätzen drei Monate. Auslösefall: Das Parlament erhebt zweieinhalb Monate nach Übermittlung eines delegierten Rechtsakts nach Art. 8 Abs. 3 ohne vorherige Fristverlängerung Einwand. Nach DE, EN, IT, ES und PL ist der Einwand verspätet, nach FR fristgerecht.
- **Wirkung & Begründung (AK-2):** Sprachfassungsabweichung (`S`) in der Verfahrensnorm für das Inkrafttreten aller delegierten Rechtsakte nach Art. 6 Abs. 2 und 11, Art. 7 Abs. 2 und Art. 8 Abs. 3. Eine Auffangnorm fehlt, daher kein `W1`. Die Abweichung ist planwidrig: Die FR-Erstfassung nannte zwei Monate, und die Neufassung des Abs. 6 durch die VO (EU) 2026/1744 diente der Aufnahme des Art. 8 Abs. 3; drei Monate entsprechen der Einwandsfrist in Art. 97 Abs. 6 AI Act. Das Ergebnis hängt von der einheitlichen Auslegung ab (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei divergierenden Sprachfassungen ist nach Systematik und Zweck einheitlich auszulegen (st. Rspr., etwa EuGH, Rs. C-449/93, *Rockfon*); alle übrigen geprüften Fassungen und die FR-Erstfassung tragen zwei Monate. Bis zu einer Berichtigung bleibt ein Restrisiko für Einwände zwischen zwei und drei Monaten nach Übermittlung. EuGH-Rechtsprechung zu dieser Stelle liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Art. 47 Abs. 3–6 sind im Lean-Modell nicht formalisiert (Dateikopf von `GeltungUndHochrisiko`); der Befund ist durch Extrakt und externe Sprachfassungen belegt (`B2`).

---

<a id="eu-bef-122"></a>
### EU-BEF-122 — Fristnormen vor dem allgemeinen Geltungsbeginn ohne vorgezogene Anwendbarkeit in Art. 54 Abs. 3 (Art. 6 Abs. 9–10, Art. 50 Abs. 2)

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`)
- **Normstelle:** Art. 54 Abs. 3 Buchst. b und d i.V.m. Art. 6 Abs. 9, Abs. 10 UAbs. 4 und Art. 50 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Berichtigung ABl. L, 2026/90989 (Anhang V) noch nicht konsolidiert und ohne Auswirkung; Stand 11. 12. 2026; Geltung bis: 19. 1. 2027; Prüftermin: 20. 1. 2027 (Herabstufung auf `W1` prüfen)
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Maschinen/GeltungUndHochrisiko.lean` (`theorem art54_auslassungen_divergenz_an_fristtagen`), `EuLawLean/Maschinen/MarktueberwachungUndSanktionen.lean` (`theorem grenze_art50_sanktionen`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 54 Abs. 2 gilt die Verordnung „ab dem 20. Januar 2027“; Abs. 3 zieht einzelne Normen vor, nach Buchst. d etwa „Artikel 6 Absätze 2 bis 6, 8 und 11 sowie Artikel 47 und Artikel 53 Absatz 3 ab dem 20. Juli 2024“, nach Buchst. b nur Art. 50 Abs. 1. Nicht vorgezogen sind drei Normen mit früheren eigenen Fristen: Art. 6 Abs. 9 („20. Juli 2025 und danach alle fünf Jahre legen die Mitgliedstaaten die in Absatz 5 genannten Daten und Informationen vor“), Art. 6 Abs. 10 UAbs. 4 („Der erste entsprechende Durchführungsrechtsakt wird spätestens am“ 20. Juli 2024 erlassen) und Art. 50 Abs. 2 („Die Mitgliedstaaten teilen der Kommission diese Vorschriften und Maßnahmen bis zum“ 20. Oktober 2026 mit). Auslösefall: Ein Mitgliedstaat teilt seine Sanktionsvorschriften am 21. 10. 2026 mit. Am selben Tag ist Art. 50 Abs. 2 nach dem strengen Wortlaut noch nicht anwendbar, nach der systematischen Lesart ist die Frist versäumt; unter dem strengen Wortlaut kippt das Ergebnis erst am 20. 1. 2027. Das materielle Sanktionsregime nach Art. 50 Abs. 1 bleibt in beiden Lesarten unberührt (`art54_auslassungen_divergenz_an_fristtagen`, `grenze_art50_sanktionen`).
- **Wirkung & Begründung (AK-2):** Zeitlicher Systembruch (`K`): Die Fristen laufen ab, bevor die fristsetzenden Normen nach Art. 54 Abs. 2 gelten. Die englische Fassung ist gleich aufgebaut; die Berichtigung R(01) korrigierte nur Daten, R(03) ergänzte in der DE-Fassung von Buchst. d nur die Zahl 8. Ob die Fristen wortgetreu erst ab 20. 1. 2027 oder systematisch vorgezogen gelten, ist eine Auslegungsfrage (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 54 Abs. 3 zählt abschließend auf; eine Auffangnorm fehlt. Für die Vorziehung spricht der *effet utile* der gesetzlichen Fristen; EuGH-Rechtsprechung zu dieser Stelle liegt nicht vor. Dasselbe Muster zeigt Art. 8 Abs. 3, den die VO (EU) 2026/1744 nicht in Art. 54 Abs. 3 aufgenommen hat (vgl. EU-BEF-119). Mit der Vollanwendung am 20. 1. 2027 entfällt die Divergenz für die Zukunft; offen bleibt die rückblickende Bewertung verspäteter Datenvorlagen und Mitteilungen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Auslassung ist im Unionsrecht angelegt. Das Modell bildet beide Lesarten ab (`LesartArt54Auslassungen`) und trennt bei Art. 50 die materielle Konformität (Abs. 1) von der Mitteilungspflicht (Abs. 2).

---

<a id="eu-bef-123"></a>
### EU-BEF-123 — 18-monatiges Fenster 20. 1. 2027–1. 8. 2028: ML-Sicherheitsbauteile mit Drittprüfung nach Maschinen-VO, aber ohne AI-Act-Hochrisikoeinstufung und nach DE-Wortlaut ohne KI-spezifische Anforderungen

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`) & KI-Verordnung / AI Act (`02024R1689-20260727`)
- **Normstelle:** Art. 8 Abs. 3–4, Art. 54 Abs. 2 MVO i.V.m. Art. 2 Abs. 2, Art. 6 Abs. 1, Art. 113 und Anhang I Abschnitt B Nr. 21 AI Act
- **Fassung / Stand:** Maschinen-VO konsolidiert 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; AI Act konsolidiert 27. 7. 2026 (`02024R1689-20260727`) inkl. VO (EU) 2026/1744; Stand 11. 12. 2026; Geltung bis: 1. 8. 2028
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Maschinen/AkteureUndKonformitaet.lean` (`theorem cross_act_maschinen_aiAct_omnibus_grenze`), `EuLawLean/Maschinen/GeltungUndHochrisiko.lean` (`theorem grenze_vollanwendung_ab`, `theorem grenze_art8_abs4_vollanwendung_20270119_vs_20270120`)
- **Sachverhalt & Auslösefall (AK-3):** Seit der VO (EU) 2026/1744 steht die Maschinen-VO in Anhang I Abschnitt B Nr. 21 AI Act. Für solche Produkte „gelten nur Artikel 6 Absatz 1, Artikel 60a und Artikel 102 bis 112“ des AI Act (Art. 2 Abs. 2), und die Hochrisikoeinstufung gilt erst ab dem „2. August 2028 in Bezug auf KI-Systeme, die gemäß Artikel 6 Absatz 1 und Anhang I als hochriskant eingestuft sind“ (Art. 113). Die Maschinen-VO gilt dagegen ab dem 20. 1. 2027 („Sie gilt ab dem 20. Januar 2027“). Auslösefall: Ein ML-Sicherheitsbauteil nach Anhang I Teil A Nr. 5 wird am 1. 3. 2027 in Verkehr gebracht. Es unterliegt der Drittprüfung nach Art. 25 Abs. 2 MVO, ist aber bis 1. 8. 2028 kein Hochrisiko-KI-System (`cross_act_maschinen_aiAct_omnibus_grenze`). KI-spezifische Anforderungen nach Art. 8 Abs. 3 gelten nach dem DE-Wortlaut erst ab 2. 8. 2028, nach EN/FR frühestens ab 20. 1. 2027 und nur, wenn ein delegierter Rechtsakt erlassen ist (`grenze_vollanwendung_ab`, `grenze_art8_abs4_vollanwendung_20270119_vs_20270120`; vgl. EU-BEF-119).
- **Wirkung & Begründung (AK-2):** Zeitliche Asymmetrie zwischen zwei Rechtsakten (`K`). Der Omnibus-Gesetzgeber hat den Übergang bewusst so gestaffelt, daher `W2`.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Teilaspekte decken Anhang III Abschnitte 1.1.9 und 1.2.1 (Schutz gegen Korrumpierung, Sicherheit und Zuverlässigkeit der Steuerung) und die Drittprüfung nach Anhang I Teil A Nr. 5–6 schon ab 20. 1. 2027 ab. Nach der EN/FR-Höchstfrist-Lesart kann die Kommission das Fenster durch früher geltende delegierte Rechtsakte schließen. EuGH-Rechtsprechung liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Fenster folgt aus den Stichtagen beider Rechtsakte. Das Modell parametrisiert die Merkmale des Art. 6 Abs. 1, 1a, 1b und 1c AI Act; fest gesetzt sind nur die Einordnung in Anhang I Abschnitt B Nr. 21 und die Drittprüfungspflicht aus Art. 25 MVO. Den Erlass delegierter Rechtsakte übergibt es als Parameter.

---

<a id="eu-bef-124"></a>
### EU-BEF-124 — Wesentliche Veränderung für den gewerblichen Eigengebrauch: Herstellerfiktion nach Maschinen-VO und ProdHaftRL, nicht nach CRA

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`) & Produkthaftungs-RL (`02024L2853-20241118`), CRA (`02024R2847-20241120`) & GPSR (`02023R0988-20260529`)
- **Normstelle:** Art. 18 Abs. 1 MVO; Art. 8 Abs. 2 ProdHaftRL; Art. 22 Abs. 1 CRA; Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR
- **Fassung / Stand:** Maschinen-VO konsolidiert 27. 7. 2026 (`02023R1230-20260727`); Produkthaftungs-RL konsolidiert 18. 11. 2024 (`02024L2853-20241118`); CRA konsolidiert 20. 11. 2024 (`02024R2847-20241120`); GPSR konsolidiert 29. 5. 2026 (`02023R0988-20260529`); Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Maschinen/AkteureUndKonformitaet.lean` (`theorem vierfach_cross_act_gewerblicher_eigengebrauch`, `theorem art18_einzelmaschine_und_gesamtheit`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 18 MVO gilt als Hersteller, wer „eine wesentliche Veränderung an einer Maschine oder einem dazugehörigen Produkt vornimmt“; eine Bereitstellung auf dem Markt verlangt die Vorschrift nicht, ausgenommen sind nur nichtprofessionelle Nutzer im Eigengebrauch. Art. 8 Abs. 2 ProdHaftRL erfasst, wer ein Produkt „wesentlich verändert und es anschließend auf dem Markt bereitstellt oder in Betrieb nimmt“. Art. 22 Abs. 1 CRA erfasst nur eine Person, „die eine wesentliche Änderung an dem Produkt mit digitalen Elementen vornimmt und dieses Produkt auf dem Markt bereitstellt“. Auslösefall: Ein Fertigungsbetrieb ergänzt an seiner vernetzten Presse eine Schutzeinrichtung, die eine Anpassung der Sicherheitssteuerung erfordert, und nutzt die Presse selbst weiter. Nach MVO und ProdHaftRL gilt er als Hersteller, nach dem CRA nicht (`vierfach_cross_act_gewerblicher_eigengebrauch`).
- **Wirkung & Begründung (AK-2):** Divergierende Tatbestände derselben Rechtsfigur in drei Produktrechtsakten (`K`), jeweils bewusst gewählt, daher `W2`. Folge: Den umbauenden Betrieb treffen die Herstellerpflichten der MVO einschließlich Anhang III 1.1.9 und 1.2.1, nicht aber die Herstellerpflichten des CRA für das veränderte Produkt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die GPSR scheidet für Maschinen schon nach Art. 2 Abs. 1 UAbs. 3 Buchst. b aus: Harmonisierte Produkte „sind von Kapitel IIa, Kapitel III Abschnitt 1, den Kapiteln V und VII und den Kapiteln IX bis XI ausgenommen“, sodass Art. 13 GPSR nicht gilt. Der GPSR-Konjunkt im Theorem zeigt nur die allgemeine Regel für nicht harmonisierte Produkte. Zur rollenabhängigen Abstufung im CRA vgl. EU-BEF-027. EuGH-Rechtsprechung liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Fiktion hängt von keiner Lesart ab. Bei einer Gesamtheit von Maschinen kann sie nach Art. 18 auf die betroffene Maschine beschränkt sein (`art18_einzelmaschine_und_gesamtheit`). Die Merkmale von ProdHaftRL und CRA übernimmt das Modell aus `EuLawLean.Produkthaftung` und `EuLawLean.CRA`.

---

<a id="eu-bef-125"></a>
### EU-BEF-125 — Maschinen-VO fehlt in Anhang I der Verbandsklagen-RL: kollektive Durchsetzung nur über flankierende Anhang-I-Rechtsakte

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`) & Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 1 und Art. 2 Abs. 1 MVO i.V.m. Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828
- **Fassung / Stand:** Maschinen-VO konsolidiert 27. 7. 2026 (`02023R1230-20260727`); Verbandsklagen-RL konsolidiert 2. 8. 2026 (`02020L1828-20260802`); Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02020L1828-20260802.txt` (Art. 2 Abs. 1, Anhang I), `sources/extracts/02023R1230-20260727.txt` (Art. 1, Art. 2 Abs. 1)
- **Sachverhalt & Auslösefall (AK-3):** Die Maschinen-VO schützt die Sicherheit und Gesundheit von Personen, „insbesondere von Verbrauchern und professionellen Nutzern“ (Art. 1). Anhang I RL (EU) 2020/1828 nennt weder die VO (EU) 2023/1230 noch die RL 2006/42/EG, wohl aber die „Verordnung (EU) 2023/988 des Europäischen Parlaments und des Rates vom 10. Mai 2023 über die allgemeine Produktsicherheit“. Auslösefall: Ein Verbraucherverband will den Vertrieb einer Heimwerker-Tischsäge ohne vorgeschriebene Schutzeinrichtung untersagen lassen. Allein auf die Maschinen-VO gestützt steht ihm die Verbandsklage nach der RL (EU) 2020/1828 nicht offen.
- **Wirkung & Begründung (AK-2):** Lücke im kollektiven Rechtsschutz (`L`). Anhang I ist eine bewusste Listenentscheidung, auch die Vorgänger-RL 2006/42/EG ist nicht gelistet; daher `W2`, analog EU-BEF-013 zur EAA.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 18 RL (EU) 2020/1828 erlaubt den Mitgliedstaaten eine Ausdehnung. Kollektiver Rechtsschutz bleibt über parallel verletzte Anhang-I-Rechtsakte möglich, etwa GPSR (Nr. 8), Produkthaftungs-RL, AI Act oder CRA ab ihrer jeweiligen Aufnahme (`cross_act_maschinen_und_verbandsklagen`). EuGH-Rechtsprechung liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Fehlen in Anhang I ist durch den Extrakt belegt. Im Lean-Modell (`verbandsklageFuerVerbraucherMaschine`) ist es als offengelegte Annahme hinterlegt und nicht aus `EuLawLean.Verbandsklagen` abgeleitet, daher `B2`.

---

<a id="eu-bef-126"></a>
### EU-BEF-126 — DE-Fehlverweis auf Art. 48 Abs. 5 statt Abs. 4 (EN/FR) beim Dringlichkeitsverfahren für konforme Risikoprodukte

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`, `32023R1230`)
- **Normstelle:** Art. 45 Abs. 4 UAbs. 4 i.V.m. Art. 48 Abs. 4–5, Art. 25c Abs. 3 und ErwG 77
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Erwägungsgründe aus der Erstfassung ABl. L 165 vom 29. 6. 2023 (`32023R1230`); Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Maschinen/MarktueberwachungUndSanktionen.lean` (`theorem art45_abs4_fehlverweis_de_vs_enFr`)
- **Externe Belege:** Konsolidierte EN-Fassung `02023R1230-20260727`, Art. 45 Abs. 4 UAbs. 4: „in accordance with the procedure referred to in Article 48(4)“; FR: „en conformité avec la procédure visée à l’article 48, paragraphe 4“ (ELI http://data.europa.eu/eli/reg/2023/1230/oj). Keine der Berichtigungen R(01) bis R(06) ändert die Stelle. EuGH, Urteil vom 7. 12. 1995, *Rockfon*, Rs. C-449/93, Rn. 28.
- **Sachverhalt & Auslösefall (AK-3):** Nach der DE-Fassung des Art. 45 Abs. 4 UAbs. 4 „erlässt die Kommission gemäß dem in Artikel 48 Absatz 5 genannten Verfahren einen sofort geltenden Durchführungsrechtsakt“. Art. 48 Abs. 5 regelt aber nur die Konsultation des Ausschusses; das Dringlichkeitsverfahren steht in Abs. 4: „Wird auf diesen Absatz Bezug genommen, so gilt Artikel 8 der Verordnung (EU) Nr. 182/2011 in Verbindung mit deren Artikel 5“. Das DE-Gegenstück in Art. 25c Abs. 3 verweist richtig: „erlässt die Kommission gemäß dem in Artikel 48 Absatz 4 genannten Verfahren unmittelbar geltende Durchführungsrechtsakte“. Auslösefall: Ein Mitgliedstaat untersagt eine konforme Maschine wegen akuter Personengefahr, und die Kommission will sofort über die Rechtfertigung entscheiden (`art45_abs4_fehlverweis_de_vs_enFr`).
- **Wirkung & Begründung (AK-2):** Fehlverweis nur in der DE-Fassung (`S`); EN und FR verweisen auf Art. 48 Abs. 4. Eine Auffang- oder Umleitungsnorm fehlt, daher kein `W1`. Die Befugnis selbst steht in Art. 45 Abs. 4 UAbs. 4; nach dem DE-Wortlaut geht nur der Verfahrensverweis ins Leere (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die einheitliche Auslegung nach EN/FR, ErwG 77 („sofort geltende Durchführungsrechtsakte erlassen“) und der Parallele in Art. 25c Abs. 3 löst den Fehler auf (*Rockfon*). Eine Berichtigung liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell bildet den DE-Wortlaut als ins Leere gehenden Verfahrensverweis (`.nein`) und die EN/FR-Lesart mit Dringlichkeitsvorbehalt als `Option Bool` ab (`LesartArt45Dringlichkeit`); die Befugnis selbst stellt es nicht in Frage.

---

<a id="eu-bef-127"></a>
### EU-BEF-127 — Kumulative Stopp- und Wiederaufnahmeschwellen (Art. 23 Abs. 1 und 5): Hysterese-Band bei nur einer überschrittenen Schwelle und FR-Abweichung in Abs. 1 Buchst. b

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`)
- **Normstelle:** Art. 23 Abs. 1 und 5 i.V.m. Art. 58 Abs. 3
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 und der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 und ABl. L 2024/90658 vom 30. 10. 2024 (`02023R1114-20240109`), Stand 11. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/ArtEmtUndReserven.lean` (`theorem art23_kumulativ_hysterese_und_sprachdivergenz`, `theorem art23_hysterese_band`)
- **Externe Belege:** Sprachfassungen der VO (EU) 2023/1114, ELI `http://data.europa.eu/eli/reg/2023/1114/oj`: Art. 23 Abs. 1 kumulativ in EN (`higher than 1 million transactions and EUR 200 000 000, respectively`), FR, IT, ES und NL; Abs. 1 Buchst. b FR `ne dépassent pas` gegenüber EN `below`, IT `al di sotto`, ES `por debajo`, NL `onder`; Abs. 5 in allen sechs geprüften Fassungen strikt unterhalb beider Schwellen.
- **Sachverhalt & Auslösefall (AK-3):** Übersteigen die geschätzte durchschnittliche Zahl und der geschätzte durchschnittliche Wert der Tauschmittel-Transaktionen pro Tag „eine Million Transaktionen bzw. 200 000 000 EUR, so muss der Emittent“ die Ausgabe einstellen (Abs. 1 Buchst. a); beide Werte müssen überschritten sein. Die Wiederaufnahme darf die Behörde nur gestatten, wenn beide Werte „weniger als eine Million Transaktionen bzw. 200 000 000 EUR betragen“ (Abs. 5). Ein Stablecoin mit `500 000` Transaktionen zu je `1 000 EUR` (`500 000 000 EUR` pro Tag) löst keinen Stopp aus, sperrt nach einem früheren Stopp aber die Wiederaufnahme. Allgemein gilt für jeden Wert mit genau einer überschrittenen Schwelle und auf der Gleichheitskante (`1 000 000` bzw. `200 000 000 EUR`): kein Stopp, keine Wiederaufnahme (`art23_hysterese_band`); erst `(999 999, 199 999 999)` erlaubt die Wiederaufnahme. Für den Begrenzungsplan nach Abs. 1 Buchst. b („unter einer Million Transaktionen bzw. 200 000 000 EUR gehalten werden“) genügt nach FR schon `≤`, nach DE/EN/IT/ES/NL nur `<`. Über Art. 58 Abs. 3 gilt dies auch für E-Geld-Token auf Nicht-EU-Währungen, nicht für Euro-EMT.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Schwellenkante mit asymmetrischen Ein- und Austrittsbedingungen (`G`). Die Wirkung ist `W2`: Kumulative Auslöseschwelle und strenge Wiederaufnahmeschwelle sind bewusste Regelungsentscheidungen; nach einem Stopp kann ein Token im Band zwischen beiden Bedingungen dauerhaft gesperrt bleiben, obwohl er mit denselben Werten keinen Stopp ausgelöst hätte. Die FR-Abweichung betrifft nur das Planziel an der Gleichheitskante.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eine Gegenregel fehlt; Art. 23 Abs. 4 erlaubt der Behörde nur Änderungen am Plan. Die Schätzmethodik richtet sich nach den Durchführungsvorschriften zu Art. 22 Abs. 6; sie verschiebt Messwerte, nicht die Schwellenlogik. Kein Deadlock: Fallen beide Werte unter die Schwellen, ist die Wiederaufnahme möglich. Bei der FR-Abweichung gilt die Gleichrangigkeit der Sprachfassungen (EuGH C-283/81 *CILFIT*, Rn. 18); fünf Fassungen stützen `<`. EuGH-Rechtsprechung zu Art. 23 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Kumulative Verknüpfung, strikte Vergleichsoperatoren und Sprachabweichung stammen aus dem Normtext. Das Modell rechnet mit ganzzahligen Tagesdurchschnitten und übergibt die geschätzten Werte als Eingaben; Schätzmethodik, Quartalsbezug und behördliche Planänderungen sind nicht modelliert.

---

<a id="eu-bef-128"></a>
### EU-BEF-128 — Kein Notifizierungsweg für Transferdienstleistungen bei Wertpapierfirmen (Art. 60 Abs. 3 Buchst. a–h), anders als bei Kredit- und E-Geld-Instituten

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`)
- **Normstelle:** Art. 60 Abs. 3 i.V.m. Art. 3 Abs. 1 Nr. 16 Buchst. j und Art. 60 Abs. 1, 4
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 und der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 und ABl. L 2024/90658 vom 30. 10. 2024 (`02023R1114-20240109`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/CaspMarktmissbrauchUndDora.lean` (`theorem art60_notifizierungsprivileg_grenzen`)
- **Externe Belege:** Antwort der Europäischen Kommission in ESMA-Q&A 2071 vom 20. 6. 2024 (`https://www.esma.europa.eu/publications-data/questions-answers/2071`): `A crypto-asset service of providing transfer services as defined in Article 3(1), point (26), is a self-standing crypto-asset service referred to in Article 3(1), point (16)(j)`.
- **Sachverhalt & Auslösefall (AK-3):** Eine Wertpapierfirma darf Kryptowerte-Dienstleistungen nach Art. 60 Abs. 3 nur notifizieren, soweit sie den Wertpapierdienstleistungen gleichwertig sind, „für die sie nach der Richtlinie 2014/65/EU eigens zugelassen ist“. Der Gleichwertigkeitskatalog in Buchst. a–h endet damit, dass „gilt die Portfolioverwaltung von Kryptowerten als der in Anhang I Abschnitt A Nummer 4“ der MiFID II gleichwertig; die „Erbringung von Transferdienstleistungen für Kryptowerte für Kunden“ (Art. 3 Abs. 1 Nr. 16 Buchst. j) fehlt. Ein Kreditinstitut deckt dagegen nach 40 Arbeitstagen Vorabmitteilung alle zehn Dienste ab (Art. 60 Abs. 1), ein E-Geld-Institut Verwahrung und Transfer „im Hinblick auf die von ihm ausgegebenen E-Geld-Token“ (Abs. 4). Lean: Für jede Erlaubnisfunktion und jede Vorlauffrist ist Transfer bei Wertpapierfirmen `false`; Verwahrung mit MiFID-II-Erlaubnis `true`, Handelsplattform ohne Erlaubnis `false`; Kreditinstitut `39` → `false`, `40` → `true`.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Asymmetrie zwischen den Notifizierungswegen des Art. 60 (`K`). Die Wirkung ist `W2`: Der Katalog knüpft bewusst an die MiFID-II-Dienstleistungen an, und Transfer hat dort keine Entsprechung. Wertpapierfirmen, die Kryptowerte verwahren, müssen für selbständige Transferdienste eine Vollzulassung nach Art. 59 und 63 beantragen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eine Gegenausnahme für Wertpapierfirmen fehlt. Art. 59 Abs. 1 Buchst. b lässt regulierte Finanzunternehmen nur zu, „dem bzw. der es gemäß Artikel 60 gestattet ist“. Die Kommissionsantwort in ESMA-Q&A 2071 (siehe `Externe Belege`) behandelt Transfer als eigenständige Dienstleistung. EuGH-Rechtsprechung zu Art. 60 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Ausschluss folgt aus dem abschließenden Katalog in Art. 60 Abs. 3. Den konkreten MiFID-II-Erlaubnisumfang übergibt das Modell als Parameter `erlaubnis`; ob ein Transfer im Einzelfall unselbständiger Teil der Verwahrung ist, ist eine nicht modellierte Tatfrage.

---

<a id="eu-bef-129"></a>
### EU-BEF-129 — Sinnverkehrtes Neugründungsprivileg für CASP in DE/FR („ein Jahr lang nicht tätig“) gegenüber dem ersten Tätigkeitsjahr in EN/ES/NL

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`)
- **Normstelle:** Art. 67 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 und der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 und ABl. L 2024/90658 vom 30. 10. 2024 (`02023R1114-20240109`; keine Berichtigung zu Art. 67), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/CaspMarktmissbrauchUndDora.lean` (`theorem art67_abs2_sprachdivergenz_neugruendung`)
- **Externe Belege:** Sprachfassungen der VO (EU) 2023/1114, ELI `http://data.europa.eu/eli/reg/2023/1114/oj`: FR `sont restés sans activité pendant un an`; ES `durante un período inferior a un año`; NL `nog geen jaar actief`; EN `have not been in business for one year`; EuGH, Urteil vom 6. 10. 1982, *CILFIT*, C-283/81, ECLI:EU:C:1982:335, Rn. 18; Urteil vom 17. 7. 1997, *Ferriere Nord / Kommission*, C-219/95 P, ECLI:EU:C:1997:375, Rn. 15.
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 67 Abs. 1 Buchst. b muss ein CASP Sicherheitsvorkehrungen von mindestens „einem Viertel der jährlich neu berechneten fixen Gemeinkosten des Vorjahres“ halten. Abs. 2 soll Neugründern ohne Vorjahr die Prognose aus dem Zulassungsantrag erlauben („die projizierten fixen Gemeinkosten aus ihren Prognosen für die ersten zwölf Monate“). Die deutsche Fassung beschränkt das auf Anbieter, die „ein Jahr lang nicht tätig gewesen sind“, die französische ebenso. Ein CASP, der seit sechs Monaten aktiv Dienste erbringt, kann sich nach der systematischen Lesart (ES/NL eindeutig, EN sinngemäß) auf die Prognose stützen, nach dem DE/FR-Wortlaut nicht (Lean: `(6, 0)` → `true` bzw. `false`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Sprachfassungsabweichung (`S`). Eine Umleitungs- oder Auffangnorm fehlt; der Wortlaut von DE/FR verkehrt die Regel und ergibt für einen tätigen Neugründer keinen Bezugswert. Die Wirkung ist `W2`, weil das Ergebnis von der einheitlichen Auslegung abhängt (vgl. EU-BEF-016 und EU-BEF-044).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Sprachfassung ist für sich maßgeblich; bei Divergenzen ist nach Systematik und Zweck auszulegen (EuGH *CILFIT*, Rn. 18; *Ferriere Nord*, Rn. 15). Systematisch spricht der Bezug auf Vorjahreskosten in Abs. 1 Buchst. b und auf die ersten zwölf Monate laut Zulassungsantrag für die Neugründer-Lesart. Weder R(03) noch R(04) berichtigen Art. 67. EuGH-Rechtsprechung zu Art. 67 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Divergenz liegt in den amtlichen Sprachfassungen. Das Modell bildet beide Lesarten über Monatszähler ab (`LesartArt67Abs2`) und entscheidet nicht zwischen ihnen.

---

<a id="eu-bef-130"></a>
### EU-BEF-130 — Bestandsschutz nur für ART-Emittenten, nicht für vor dem 30. 6. 2024 tätige EMT-Emittenten ohne Zulassung als Kredit- oder E-Geld-Institut

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`)
- **Normstelle:** Art. 143 Abs. 4–5 i.V.m. Art. 48 Abs. 1 und Art. 149 Abs. 3
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 und der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 und ABl. L 2024/90658 vom 30. 10. 2024 (`02023R1114-20240109`), Stand 11. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/ArtEmtUndReserven.lean` (`theorem art143_emt_ohne_bestandsschutz`), `EuLawLean/MiCA/GeltungUndTokenKategorien.lean` (`theorem art143_art_grandfathering_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Titel III und IV gelten gemeinsam ab dem 30. 6. 2024: „Abweichend von Absatz 2 gelten die Titel III und IV ab 30. Juni 2024“ (Art. 149 Abs. 3). Ein ART-Emittent, der zuvor nach geltendem Recht ausgegeben hat, darf fortfahren, „sofern sie vor dem 30. Juli 2024 eine Zulassung beantragen“ (Art. 143 Abs. 4; Antrag am 29. 7. 2024 → `true`, am 30. 7. 2024 → `false`). Ein Unternehmen, das vor dem 30. 6. 2024 einen Euro-Stablecoin ausgegeben hat, ohne Kredit- oder E-Geld-Institut zu sein, darf ihn ab diesem Tag nicht mehr öffentlich anbieten, weil Art. 48 Abs. 1 verlangt, dass der Emittent „als Kreditinstitut oder als E-Geld-Institut zugelassen ist“. Der Lean-Satz zeigt das für jede Kombination aus Whitepaper, Vorabmitteilung und Währungsbezug.
- **Wirkung & Begründung (AK-2):** Ursache ist eine harte Stichtagskante ohne Übergang (`G`). Die Wirkung ist `W2`: Art. 143 regelt Übergänge für Titel-II-Angebote (Abs. 1–2), CASP (Abs. 3, 6) und ART-Emittenten (Abs. 4–5), für EMT bewusst keinen; EMT-Emittenten müssen eine Zulassung nach den Verfahren der RL 2013/36/EU oder 2009/110/EG haben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 48 Abs. 4–5 entlasten nur Emittenten, die nach Art. 9 Abs. 1 bzw. Art. 1 Abs. 4–5 RL 2009/110/EG ausgenommen sind; auch sie bleiben an das Whitepaper nach Art. 48 Abs. 7 gebunden. Eine unionsrechtliche Übergangsduldung für sonstige EMT-Emittenten besteht nicht. EuGH-Rechtsprechung zu Art. 143 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Fehlen der EMT-Übergangsregel steht im Normtext. Das Modell zeigt es als Kontrast zwischen ART-Bestandsschutz und der für `.sonstigesUnternehmen` stets unzulässigen EMT-Ausgabe; Vorausgabedatum und nationale Aufsichtspraxis sind nicht modelliert.

---

<a id="eu-bef-131"></a>
### EU-BEF-131 — MiCA fehlt in Anhang I der Verbandsklagen-RL (anders als MiFID II, PSD2 und Prospekt-VO)

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`) i.V.m. Verbandsklagen-RL (EU) 2020/1828 (`02020L1828-20260802`)
- **Normstelle:** Art. 2 Abs. 1 und Anhang I RL (EU) 2020/1828 i.V.m. Art. 13 MiCA
- **Fassung / Stand:** MiCA konsolidiert vom 9. 1. 2024 (`02023R1114-20240109`); Verbandsklagen-RL konsolidiert ab 2. 8. 2026 (`02020L1828-20260802`); Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02020L1828-20260802.txt` (Art. 2 Abs. 1, Anhang I Nr. (48), (54), (60); keine Nennung der VO (EU) 2023/1114), `sources/extracts/02023R1114-20240109.txt` (Art. 13 Abs. 1)
- **Sachverhalt & Auslösefall (AK-3):** Ein Anbieter verweigert systematisch die Erstattung nach Widerruf gemäß Art. 13 MiCA („Kleinanleger haben eine Frist von 14 Kalendertagen“). Qualifizierte Einrichtungen können nach Art. 2 Abs. 1 RL (EU) 2020/1828 nur Verstöße gegen die in Anhang I genannten Bestimmungen verfolgen. Anhang I nennt die „Richtlinie 2014/65/EU des Europäischen Parlaments und des Rates vom 15. Mai 2014 über Märkte für Finanzinstrumente“ (Nr. (48)), die „Richtlinie (EU) 2015/2366 des Europäischen Parlaments und des Rates vom 25. November 2015 über Zahlungsdienste im Binnenmarkt“ (Nr. (54)) und die „Verordnung (EU) 2017/1129 des Europäischen Parlaments und des Rates vom 14. Juni 2017 über den Prospekt“ (Nr. (60)), nicht aber die VO (EU) 2023/1114.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Lücke im kollektiven Rechtsschutz (`L`). Die Wirkung ist `W2`: Die Aufnahme in Anhang I ist eine Regelungsentscheidung des Gesetzgebers; MiCA hat die RL 2013/36/EU und (EU) 2019/1937 geändert, Anhang I der RL (EU) 2020/1828 aber nicht ergänzt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Flankierend greifen Anhang-I-Rechtsakte wie UGP-RL (Nr. (14)) und VRRL (Nr. (37)), soweit ein Verstoß zugleich deren Tatbestände erfüllt; MiCA-spezifische Ansprüche wie Art. 13 erfassen sie nicht. Die Mitgliedstaaten können Verbandsklagen nach ErwG 18 RL (EU) 2020/1828 auf weitere Rechtsakte erstrecken. Gleich gelagert: EU-BEF-013 (EAA). EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellen- und Textbefund (`B2`); der Dateikopf von `CaspMarktmissbrauchUndDora.lean` weist ihn aus. Die Anhang-I-Zuordnung ist zusätzlich als Modellkonstante in `EuLawLean/Verbandsklagen/GeltungUndEinrichtungen.lean` (`anhangI_wave9_bis_11_abdeckung`: MiCA `.nichtInAnhangI`, PSD2 Nr. `(54)`) hinterlegt, dort aber nicht aus dem Primärtext abgeleitet. Nationale Erweiterungen sind nicht modelliert.

---

<a id="eu-bef-132"></a>
### EU-BEF-132 — Ausschluss emittentenloser Kryptowerte aus Titel II–IV nur in ErwG 22; Art. 5 Abs. 2 läuft nach ESMA-Q&A 2552 leer

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`, `32023R1114`)
- **Normstelle:** Art. 2 Abs. 1 i.V.m. Art. 5 Abs. 2, Art. 143 Abs. 2 Buchst. b und ErwG 22
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 (`02023R1114-20240109`); Erstfassung ABl. L 150 vom 9. 6. 2023, S. 40, für ErwG 22 (`32023R1114`); Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/GeltungUndTokenKategorien.lean` (`theorem art2_und_erwg22_defi_und_ohne_emittent`)
- **Externe Belege:** Antwort der Europäischen Kommission in ESMA-Q&A 2552 vom 18. 2. 2026 (`https://www.esma.europa.eu/publications-data/questions-answers/2552`): `Article 5(2) MiCA is not conceptualized to cover cases where crypto-assets have no identifiable issuer`; EuGH, Urteil vom 19. 11. 1998, *Nilsson u. a.*, C-162/97, ECLI:EU:C:1998:554, Rn. 54 (Erwägungsgründe ohne rechtliche Bindungswirkung).
- **Sachverhalt & Auslösefall (AK-3):** Ein Handelsplattformbetreiber lässt auf eigene Initiative einen Kryptowert ohne identifizierbaren Emittenten (z. B. Bitcoin) zum Handel zu. Nach dem Wortlaut von Art. 5 Abs. 2 („Wird ein Kryptowert auf Initiative des Betreibers der Handelsplattform zugelassen“ und wurde „in den in dieser Verordnung vorgeschriebenen Fällen“ kein Whitepaper veröffentlicht) müsste der Betreiber die Anforderungen des Art. 5 Abs. 1 erfüllen. Nach ErwG 22 („Kryptowerte ohne identifizierbaren Emittenten sollten nicht in den Anwendungsbereich der Titel II, III oder IV dieser Verordnung fallen“) und der Kommissionsantwort in Q&A 2552 entfällt Titel II. Lean: Lesart ErwG 22/Q&A 2552 → `.nein`, Wortlautlesart → `.ja`; Titel V und VI in beiden Lesarten `.ja`, vollständig dezentrales DeFi `.nein`.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Auslegungsfrage am Anwendungsbereich (`U`): Der Ausschluss steht nur in einem Erwägungsgrund, der verfügende Text enthält ihn nicht. Die Wirkung ist `W2` (Auslegungs- und Transparenzrisiko): Die Kommission hat sich in Q&A 2552 festgelegt, ihre Antwort bindet Gerichte aber nicht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erwägungsgründe haben keine eigene Bindungswirkung und erlauben keine Abweichung vom verfügenden Text (EuGH *Nilsson*, Rn. 54). Q&A 2552 stützt den Ausschluss auf die Wendung zu den vorgeschriebenen Fällen, die sich auch in Art. 76 und Art. 143 Abs. 2 Buchst. b findet. CASP-Zulassung und -Pflichten (Titel V) sowie Marktmissbrauchsregeln (Titel VI) bleiben anwendbar; Plattformbetreiber müssen nach Q&A 2552 prüfen, ob ein identifizierbarer Emittent existiert. EuGH-Rechtsprechung zu ErwG 22 MiCA fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Spannung zwischen ErwG 22 und Art. 5 Abs. 2 liegt im Unionsrecht. Das Modell stellt beide Lesarten nebeneinander (`LesartEmittentenloseToken`); ob ein Emittent identifizierbar ist, wird als Eingabe übergeben.

---

<a id="eu-bef-133"></a>
### EU-BEF-133 — Marktmissbrauchsregime nur für zum Handel zugelassene oder beantragte Kryptowerte (Primärangebot ohne Zulassungsantrag ungeschützt)

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`, `32023R1114`)
- **Normstelle:** Art. 86 Abs. 1–3 i.V.m. ErwG 95
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 (`02023R1114-20240109`); Erstfassung ABl. L 150 vom 9. 6. 2023, S. 40, für ErwG 95 (`32023R1114`); Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/CaspMarktmissbrauchUndDora.lean` (`theorem art86_marktmissbrauch_primarmarkt_luecke_und_otc`)
- **Externe Belege:** VO (EU) Nr. 596/2014 (MAR), Art. 2 Abs. 1, ELI `http://data.europa.eu/eli/reg/2014/596/oj` (weiterer Anwendungsbereich für Finanzinstrumente).
- **Sachverhalt & Auslösefall (AK-3):** Titel VI gilt nach Art. 86 Abs. 1 nur für Handlungen im Zusammenhang mit Kryptowerten, „die zum Handel zugelassen sind oder deren Zulassung zum Handel beantragt wurde“. Bei einem öffentlichen Titel-II-Angebot ohne Zulassungsantrag fallen Insidergeschäfte, unrechtmäßige Offenlegung und Marktmanipulation im Primärmarkt und im außerbörslichen Handel nicht unter Art. 89–91 (Lean: nicht zugelassen, kein Antrag, OTC → `false`). Ist der Kryptowert zugelassen oder beantragt, erfasst Titel VI auch Geschäfte außerhalb der Handelsplattform und Handlungen in Drittländern (Abs. 2–3; Lean: `true`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Schutzlücke im Anwendungsbereich (`L`). Die Wirkung ist `W2`, weil der Zuschnitt bewusst gewählt ist: ErwG 95 will Vorschriften festlegen, „um von Marktmissbrauch bei Kryptowerten, die zum Handel zugelassen sind, abzuschrecken“.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für Primärangebote greifen die Whitepaper-Haftung (Art. 15) und die Wohlverhaltenspflichten der Anbieter (Art. 14) sowie nationales Straf- und Lauterkeitsrecht; ein unionsrechtliches Insider- oder Manipulationsverbot fehlt. MAR Art. 2 Abs. 1 (siehe `Externe Belege`) reicht für Finanzinstrumente weiter. EuGH-Rechtsprechung zu Art. 86 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Beschränkung steht in Art. 86 Abs. 1. Das Modell reduziert die Anwendbarkeit auf zwei Wahrheitswerte (Zulassung, Antrag); die einzelnen Verbotstatbestände der Art. 89 und 91 sind nur zitiert, nicht als Prüffunktionen modelliert.

---

<a id="eu-bef-134"></a>
### EU-BEF-134 — Doppelzulassung MiCA/PSD2 für EMT-Transfers nur über ErwG 93 und EBA-No-Action-Letter (Übergang bis 2. 3. 2026)

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`, `32023R1114`) & PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 48 Abs. 2, Art. 60 Abs. 4, Art. 70 Abs. 4 und ErwG 93 MiCA i.V.m. Art. 4 Nr. 25 PSD2
- **Fassung / Stand:** MiCA konsolidiert vom 9. 1. 2024 (`02023R1114-20240109`) und Erstfassung für ErwG 93 (`32023R1114`); PSD2 konsolidiert vom 17. 1. 2025 (`02015L2366-20250117`); Stand 11. 12. 2026; Prüftermin: Veröffentlichung der PSD3/PSR im Amtsblatt
- **Klassifizierung:** `U` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1114-20240109.txt` (Art. 48 Abs. 2, Art. 60 Abs. 4, Art. 70 Abs. 4), `sources/extracts/32023R1114.txt` (ErwG 93), `sources/extracts/02015L2366-20250117.txt` (Art. 4 Nr. 25)
- **Externe Belege:** EBA/Op/2025/08, No-Action-Letter zum Zusammenspiel von PSD2 und MiCA vom 10. 6. 2025 (`https://eba.europa.eu/sites/default/files/2025-07/bde8c438-bb3f-4343-a158-f42b7afc9650/EBA%20Op%202025%2008%20%28No-Action%20letter%20on%20PSD2-MICA%20interplay%29.pdf`); EBA/OP/2026/01 vom 12. 2. 2026 zum Ende der Übergangsfrist am 2. 3. 2026 (`https://eba.europa.eu/publications-and-media/press-releases/eba-advises-national-authorities-actions-take-end-transition-period-under-its-no-action-letter`).
- **Sachverhalt & Auslösefall (AK-3):** Ein CASP überträgt für Kunden E-Geld-Token. Da „E-Geld-Token gelten als E-Geld“ (Art. 48 Abs. 2) und Geldbeträge nach Art. 4 Nr. 25 PSD2 „Banknoten und Münzen, Giralgeld oder E-Geld“ sind, kann der Transfer zugleich ein Zahlungsdienst sein; nach ErwG 93 „könnten diese Dienstleistungen unter die Begriffsbestimmung von Zahlungsdiensten gemäß der Richtlinie (EU) 2015/2366 fallen“. Art. 70 Abs. 4 erlaubt Zahlungsdienste nur, „sofern der Anbieter von Kryptowerte-Dienstleistungen selbst oder der Dritte im Einklang mit der Richtlinie (EU) 2015/2366“ zugelassen ist. Ein E-Geld-Institut kann Verwahrung und Transfer nach Art. 60 Abs. 4 nur „im Hinblick auf die von ihm ausgegebenen E-Geld-Token“ notifizieren.
- **Wirkung & Begründung (AK-2):** Ursache ist eine ungeklärte Abgrenzung zwischen Kryptowerte-Transfer und Zahlungsdienst (`U`). Die Wirkung ist `W2`: Ob eine zweite Zulassung nach PSD2 nötig ist, folgt nur aus einem Erwägungsgrund und aus EBA-Stellungnahmen; der verfügende Text der MiCA regelt das Verhältnis nicht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eine Kollisionsnorm fehlt. Die EBA hat mit dem No-Action-Letter eine Übergangsfrist bis zum 2. 3. 2026 empfohlen und mit EBA/OP/2026/01 das Vorgehen danach beschrieben (siehe `Externe Belege`); diese Stellungnahmen binden Gerichte nicht. PSD3/PSR sollen das Verhältnis neu ordnen. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellen- und Textbefund ohne eigenen Lean-Satz; `ArtEmtUndReserven.lean` beweist nur die PSD2-Einordnung des E-Geld-Instituts. Die Merkmale eines Zahlungsdienstes im Einzelfall sind nicht modelliert.

---

<a id="eu-bef-135"></a>
### EU-BEF-135 — Belehrungsmangel ohne Fristfolge: MiCA (14 Tage) verdrängt das unbefristete Widerrufsrecht des Art. 16b VRRL

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`, `32023R1114`) & Verbraucherrechte-RL 2011/83/EU (`02011L0083-20260927`)
- **Normstelle:** Art. 13 Abs. 1, 3 und ErwG 37 MiCA vs. Art. 16b Abs. 1 UAbs. 3 und Abs. 6 VRRL
- **Fassung / Stand:** MiCA konsolidiert vom 9. 1. 2024 (`02023R1114-20240109`) und Erstfassung für ErwG 37 (`32023R1114`); VRRL konsolidiert ab 27. 9. 2026 inkl. RL (EU) 2023/2673 (`02011L0083-20260927`); Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/GeltungUndTokenKategorien.lean` (`theorem art13_cross_act_vrrl_divergenz`)
- **Externe Belege:** RL (EU) 2023/2673, Art. 3 (Aufhebung der RL 2002/65/EG mit Wirkung vom 19. 6. 2026; Verweise gelten als Verweise auf die RL 2011/83/EU), ELI `http://data.europa.eu/eli/dir/2023/2673/oj`.
- **Sachverhalt & Auslösefall (AK-3):** Ein Kleinanleger erwirbt im Fernabsatz Kryptowerte aus einem öffentlichen Angebot, die noch nicht zum Handel zugelassen sind. Der Anbieter informiert entgegen Art. 13 Abs. 3 („Die Anbieter von Kryptowerten informieren in ihrem Kryptowerte-Whitepaper über das in Absatz 1 genannte Widerrufsrecht“) nicht. Nach MiCA erlischt das Recht trotzdem nach 14 Kalendertagen (Lean: `effektiveWiderrufsfristMicaTage none = 14`). Nach Art. 16b Abs. 1 UAbs. 3 VRRL wäre es unbefristet: „Dies gilt nicht, wenn der Verbraucher nicht über sein Widerrufsrecht gemäß Artikel 16a Absatz 1 Buchstabe p belehrt wurde“ (Lean: nach `400` Tagen noch `.ja`). Der Sektorvorrang nach Art. 16b Abs. 6 („Enthält ein anderer Unionsrechtsakt, der spezifische Finanzdienstleistungen regelt, Vorschriften über das Widerrufsrecht“) verdrängt Art. 16b (Lean: `.offen`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein Wertungswiderspruch zwischen zwei Widerrufsregimen (`K`): Die VRRL sanktioniert den Belehrungsmangel mit einem unbefristeten Widerrufsrecht, die MiCA nicht. Die Wirkung ist `W2`, weil ErwG 37 die Verdrängung anordnet: „Hat der Kleinanleger ein Widerrufsrecht gemäß dieser Verordnung“, soll das Widerrufsrecht der RL 2002/65/EG nicht gelten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der Verweis auf die RL 2002/65/EG führt über Art. 3 RL (EU) 2023/2673 zu Art. 16a–16e VRRL (siehe `Externe Belege`). Art. 16b Abs. 2 Buchst. a VRRL schließt das Widerrufsrecht bei Finanzdienstleistungen mit Marktpreisschwankungen aus; der Vergleich betrifft daher nur Primärangebote noch nicht gehandelter Kryptowerte (vgl. Art. 13 Abs. 4 MiCA). Ob der Erwerb von Kryptowerten eine Finanzdienstleistung im Sinne der VRRL ist, ist ungeklärt. Der Belehrungsmangel bleibt nach Art. 111 Abs. 1 Buchst. a MiCA aufsichtsrechtlich sanktionierbar. Verwandt: EU-BEF-204 (unbefristetes Widerrufsrecht ohne Belehrung in VRRL und CCD2). EuGH-Rechtsprechung zu Art. 13 MiCA fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Lean-Satz vergleicht die modellierten Fristfunktionen beider Rechtsakte. Fernabsatz, Finanzdienstleistungseigenschaft und die Ausnahmen des Art. 16b Abs. 2 VRRL sind Eingaben oder nicht modelliert.

---

<a id="eu-bef-136"></a>
### EU-BEF-136 — Eigenständige Drittkategorie der Domänennamen-Registrierungsdienste ohne Kapitel-IV-Pflichten

- **Rechtsakt / CELEX:** NIS-2-RL (`02022L2555-20221227`)
- **Normstelle:** Art. 2 Abs. 4 i.V.m. Art. 3 Abs. 1–3, Art. 21 Abs. 1, Art. 23 Abs. 1 und Anhang I Nr. 8
- **Fassung / Stand:** Konsolidierte Fassung 27. 12. 2022 (`02022L2555-20221227`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/NIS2/GeltungUndEinrichtungen.lean` (`theorem domaenenregistrar_drittkategorie_weder_wesentlich_noch_wichtig`), `EuLawLean/NIS2/RisikoUndMeldepflichten.lean` (`theorem kapitelIV_nicht_fuer_domaenenregistrare`)
- **Externe Belege:** RL (EU) 2022/2555 (ELI `http://data.europa.eu/eli/dir/2022/2555/oj`), Art. 28 (Datenbank für Domänennamen-Registrierungsdaten), Art. 31 Abs. 1 (allgemeine Aufsichtspflicht) und Art. 36 (Sanktionen).
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 4 („Unabhängig von der Größe der Einrichtungen gilt diese Richtlinie auch für Einrichtungen, die Domänennamenregistrierungsdienste erbringen.“) unterwirft Registrare ausdrücklich der Richtlinie, doch Anhang I Nr. 8 („8. Digitale Infrastruktur — Betreiber von Internet-Knoten — DNS-Diensteanbieter, ausgenommen Betreiber von Root-Namenservern — TLD-Namenregister — Anbieter von Cloud-Computing-Diensten — Anbieter von Rechenzentrumsdiensten — Betreiber von Inhaltszustellnetzen — Vertrauensdiensteanbieter — Anbieter öffentlicher elektronischer Kommunikationsnetze oder — Anbieter öffentlich zugänglicher elektronischer Kommunikationsdienste“) und Anhang II nennen Domänennamen-Registrierungsdienste **nicht**, und Art. 3 Abs. 3 („Bis zum 17. April 2025 erstellen die Mitgliedstaaten eine Liste von wesentlichen und wichtigen Einrichtungen und von Einrichtungen, die Domänennamen-Registrierungsdienste erbringen.“) grenzt sie als eigenständige dritte Kategorie ab. Folglich gelten für reine Registrare zwar Art. 27–28, nicht jedoch die Kapitel-IV-Pflichten nach Art. 20, Art. 21 Abs. 1 und Art. 23 Abs. 1 (`domaenenregistrar_drittkategorie_weder_wesentlich_noch_wichtig`, `kapitelIV_nicht_fuer_domaenenregistrare`).
- **Wirkung & Begründung (AK-2):** Bewusste Abgrenzung einer dritten Pflichtenkategorie (`L`) mit Wirkung `W2`, weil das Unionsrecht diese Einrichtungen gezielt auf WHOIS-/Registerdaten statt voller Cybersicherheits-Compliance beschränkt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erbringt ein Registrar zugleich eigene DNS-Dienste oder verwaltet ein TLD-Namenregister, greift Art. 3 Abs. 1 Buchst. b (wesentliche Einrichtung). Zudem unterliegen auch reine Domänennamen-Registrierungsdienste den eigenständigen Pflichten des Art. 27 und Art. 28 sowie allgemeiner Aufsicht und Sanktionierung nach Art. 31 Abs. 1 und Art. 36 (lediglich außerhalb der Art.-32/33-Kataloge und der Art.-34-Mindesthöchstbußen).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorempaar belegt exakt die Einordnung als dritte Kategorie `.domaenenregistrarDrittkategorie` und das Nichtgreifen von Art. 20, Art. 21 und Art. 23 (ohne Art.-34-Aussage).

---

<a id="eu-bef-137"></a>
### EU-BEF-137 — Mehrdeutiger deutscher Verweis in Art. 20 Abs. 1 („für Verstöße gegen diesen Artikel“ statt auf Art. 21)

- **Rechtsakt / CELEX:** NIS-2-RL (`02022L2555-20221227`)
- **Normstelle:** Art. 20 Abs. 1 UAbs. 1
- **Fassung / Stand:** Konsolidierte Fassung 27. 12. 2022 (`02022L2555-20221227`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/NIS2/RisikoUndMeldepflichten.lean` (`theorem art20_abs1_lesarten_divergenz`)
- **Externe Belege:** RL (EU) 2022/2555 englische Fassung (Art. 20(1): *„infringements by the entities concerned of that Article“*, also Rückbezug auf Article 21) und französische Fassung (*„manquements dudit article“*, également Artikel 21).
- **Sachverhalt & Auslösefall (AK-3):** Art. 20 Abs. 1 UAbs. 1 verpflichtet zur Leitungsorgan-Verantwortlichkeit („Die Mitgliedstaaten stellen sicher, dass die Leitungsorgane wesentlicher und wichtiger Einrichtungen die von diesen Einrichtungen zur Einhaltung von Artikel 21 ergriffenen Risikomanagementmaßnahmen im Bereich der Cybersicherheit billigen, ihre Umsetzung überwachen und für Verstöße gegen diesen Artikel durch die betreffenden Einrichtungen verantwortlich gemacht werden können.“). Während die englische und französische Fassung mit *„that Article“* / *„dudit article“* eindeutig an Verstöße gegen **Artikel 21** anknüpfen, verweist das deutsche „gegen diesen Artikel“ grammatikalisch auf Artikel 20 selbst zurück und spaltet bei isoliertem Art.-21-Verstoß trotz formal ordnungsgemäßer Billigung/Überwachung zwischen persönlicher Verantwortlichkeit (`.ja`) und Entlastung (`.nein`, bewiesen in `art20_abs1_lesarten_divergenz`).
- **Wirkung & Begründung (AK-2):** Sprachfassungs- und Verweismehrdeutigkeit mit materieller Auswirkung auf den Haftungsumfang der Leitungsorgane (`S`). Bewertung `W2` (keine `W1`-Auffangnorm im Wortlaut, aber durch vergleichende Unionsrechtsauslegung nach EN/FR auflösbar).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei einheitlicher Auslegung aller Sprachfassungen spricht die Erwähnung von Artikel 21 im selben Satz sowie der klare Demonstrativbezug in EN (*„that Article“*) und FR (*„dudit article“*) für den Bezug auf Art. 21; eine amtliche deutsche Berichtigung liegt indessen bislang nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art20_abs1_lesarten_divergenz` trennt beide Lesarten (`verweisAufArt21EnFr` vs. `verweisAufArt20WortlautDe`) sauber an einem konkreten Leitungsorgans-Fall mit Billigung/Überwachung, aber Verstoß der Einrichtung gegen Art. 21.

---

<a id="eu-bef-138"></a>
### EU-BEF-138 — Doppelbefreiung nach Art. 2 Abs. 10 NIS-2 bei nationaler DORA-Ausnahme nach Art. 2 Abs. 4 DORA

- **Rechtsakt / CELEX:** NIS-2-RL (`02022L2555-20221227`) i.V.m. DORA (`02022R2554-20221227`)
- **Normstelle:** Art. 2 Abs. 10 NIS-2 i.V.m. Art. 2 Abs. 4 DORA
- **Fassung / Stand:** NIS-2 konsolidiert 27. 12. 2022 (`02022L2555-20221227`) & DORA konsolidiert 27. 12. 2022 (`02022R2554-20221227`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/NIS2/GeltungUndEinrichtungen.lean` (`theorem art2_abs10_schliesst_nis2_bei_eu_taetigkeit_aus`, `theorem dora_art2_abs4_doppelbefreiung_gegenbeispiel`), `EuLawLean/DORA/GeltungUndVerhaeltnismaessigkeit.lean` (`theorem art2_abs4_opt_out_doppelbefreiung_nach_nis2_art2_abs10`)
- **Externe Belege:** RL (EU) 2022/2555 (ELI `http://data.europa.eu/eli/dir/2022/2555/oj`); VO (EU) 2022/2554 (ELI `http://data.europa.eu/eli/reg/2022/2554/oj`); Art. 2 Abs. 5 Nr. 4–23 CRD (RL 2013/36/EU).
- **Sachverhalt & Auslösefall (AK-3):** Macht ein Mitgliedstaat von der nationalen Ausnahme des Art. 2 Abs. 4 DORA („Die Mitgliedstaaten können die in Artikel 2 Absatz 5 Nummern 4 bis 23 der Richtlinie 2013/36/EU aufgeführten Stellen, die sich in ihrem jeweiligen Hoheitsgebiet befinden, vom Geltungsbereich dieser Verordnung ausnehmen.“) Gebrauch, greift anders als bei unionsunmittelbaren DORA-Ausnahmen wie dem Postgiroamt nach Art. 2 Abs. 3 Buchst. f gerade kein Auffangen durch Art. 4 Abs. 1 Satz 2 NIS-2: Vielmehr schließt Art. 2 Abs. 10 NIS-2 („Diese Richtlinie gilt nicht für Einrichtungen, die die Mitgliedstaaten gemäß Artikel 2 Absatz 4 der Verordnung (EU) 2022/2554 vom Anwendungsbereich der genannten Verordnung ausgenommen haben.“) genau diese Stellen zugleich vollständig von NIS-2 aus, sodass weder DORA noch NIS-2 Anwendung finden (`dora_art2_abs4_doppelbefreiung_gegenbeispiel`, `art2_abs4_opt_out_doppelbefreiung_nach_nis2_art2_abs10`).
- **Wirkung & Begründung (AK-2):** Bewusste Doppelausnahme im Finanz- und Cybersicherheitsrecht (`L`), eingestuft als `W2`, weil sie zwingend von einer mitgliedstaatlichen Entscheidung abhängt und von den Instituten nicht einseitig durch Vertragsgestaltung ausgelöst werden kann (deshalb kein `W3`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ausdrücklich geregeltes mitgliedstaatliches Opt-out für privilegierte Förderbanken und verwandte Stellen nach Art. 2 Abs. 5 Nr. 4–23 CRD (inkl. Mitteilungspflicht an die Kommission gemäß Art. 2 Abs. 4 Satz 2 DORA); nationales Banken- bzw. IT-Aufsichtsrecht bleibt unberührt, und bei anderen DORA-Ausnahmen (Art. 2 Abs. 3 Buchst. f Postgiroamt) greift weiterhin NIS-2 (`dora_lex_specialis_vs_art2_abs3_fortgeltung`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Theoreme beweisen exakt die Doppelbefreiung (`.doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10`) aus einheitlicher DORA-Quelle im Kontrast zur Fortgeltung der NIS-2 bei Art.-2-Abs.-3-DORA-Ausnahmen.

---

<a id="eu-bef-139"></a>
### EU-BEF-139 — Einseitige Ne-bis-in-idem-Sperre in Art. 35 Abs. 2 NIS-2 gegenüber Art. 83 DSGVO

- **Rechtsakt / CELEX:** NIS-2-RL (`02022L2555-20221227`) i.V.m. DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 35 Abs. 1–2 NIS-2 i.V.m. Art. 58 Abs. 2 Buchst. i und Art. 83 DSGVO
- **Fassung / Stand:** NIS-2 konsolidiert 27. 12. 2022 (`02022L2555-20221227`) & DSGVO konsolidiert 4. 5. 2016 (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/NIS2/AufsichtUndSanktionen.lean` (`theorem art35_ne_bis_in_idem_und_asymmetrie`)
- **Externe Belege:** Art. 50 Charta der Grundrechte der EU (GRC); EuGH Große Kammer, Rs. C-117/20 (*bpost*), Urteil vom 22. 3. 2022, und Rs. C-151/20 (*Nordzucker*), Urteil vom 22. 3. 2022; Art. 83 Abs. 2 Buchst. k DSGVO (`02016R0679-20160504`).
- **Sachverhalt & Auslösefall (AK-3):** Hat eine Datenschutzaufsichtsbehörde wegen eines Datenschutzverstoßes bereits eine Geldbuße nach Art. 58 Abs. 2 Buchst. i DSGVO verhängt, sperrt Art. 35 Abs. 2 Satz 1 NIS-2 („Verhängen die in Artikel 55 oder 56 der Verordnung (EU) 2016/679 genannten Aufsichtsbehörden gemäß Artikel 58 Absatz 2 Buchstabe i der genannten Verordnung eine Geldbuße, so dürfen die zuständigen Behörden für einen Verstoß im Sinne von Absatz 1 des vorliegenden Artikels, der sich aus demselben Verhalten ergibt wie jener Verstoß, der Gegenstand der Geldbuße nach Artikel 58 Absatz 2 Buchstabe i der Verordnung (EU) 2016/679 war, keine Geldbuße nach Artikel 34 der vorliegenden Richtlinie verhängen.“) eine zusätzliche NIS-2-Geldbuße (sonstige Durchsetzungsmaßnahmen bleiben nach Satz 2 zulässig). Für den umgekehrten zeitlichen Ablauf — erst NIS-2-Geldbuße nach Art. 34, dann DSGVO-Geldbuße nach Art. 83 — enthält weder Art. 35 NIS-2 noch Art. 83 DSGVO eine ausdrückliche gesetzliche Sperre (`art35_ne_bis_in_idem_und_asymmetrie`).
- **Wirkung & Begründung (AK-2):** Normtextasymmetrie zwischen Richtlinie und Verordnung (`K`), bewertet als `W2`, weil primärrechtlicher Doppelbestrafungsschutz eingreift, aber nur außerhalb des Wortlauts von Art. 35 Abs. 2 / Art. 83 DSGVO.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Im umgekehrten Fall gilt unmittelbar Art. 50 GRC unter den Voraussetzungen der Großen-Kammer-Rechtsprechung *bpost* (C-117/20) und *Nordzucker* (C-151/20) sowie das Verhältnismäßigkeitsgebot nach Art. 83 Abs. 2 Buchst. k DSGVO (Berücksichtigung anderweitiger Sanktionen als erschwerender oder mildernder Umstand, sofern unterschiedliche Schutzgüter im Sinne von *bpost* eine Kumulierung nicht bereits ausschließen).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell bildet die gesetzliche Einbahnstraße des Art. 35 Abs. 2 Satz 1 exakt als `.gesperrtDurchArt35Abs2` ab und markiert die umgekehrte Reihenfolge mangels ausdrücklicher Sekundärrechtsnorm als `.offen` (`art35_ne_bis_in_idem_und_asymmetrie`).

---

<a id="eu-bef-140"></a>
### EU-BEF-140 — Kündigungswirkung „innerhalb von 15 Tagen nach Eingang der Mitteilung“ bei längeren Änderungsfristen (> 15 Tage)

- **Rechtsakt / CELEX:** P2B-VO (`32019R1150`)
- **Normstelle:** Art. 3 Abs. 2 UAbs. 1–3
- **Fassung / Stand:** ABl. L 186 vom 11. 7. 2019 (`32019R1150`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/P2B/GeltungUndAGB.lean` (`theorem art3_abs2_kuendigungs_paradoxon`, `theorem art3_abs2_kein_kuendigungs_paradoxon_bis_16`, `theorem art3_abs2_kuendigungs_paradoxon_iff`)
- **Externe Belege:** VO (EU) 2019/1150 (ELI `http://data.europa.eu/eli/reg/2019/1150/oj`); englische Fassung von Art. 3 Abs. 2 UAbs. 3 gleichlautend (*„within 15 days from the receipt of the notice pursuant to the first subparagraph“*, also kein deutscher Übersetzungsfehler); ErwG 18 („innerhalb von 15 Tagen nach Erhalt der Mitteilung über eine Änderung zu kündigen“).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 2 UAbs. 2 verpflichtet Plattformanbieter bei erheblichen Vertragsänderungen zu angemessenen längeren Vorlauffristen über die Mindestfrist von 15 Tagen hinaus. Zugleich bestimmt Art. 3 Abs. 2 UAbs. 3 Satz 2 jedoch: „Eine entsprechende Kündigung entfaltet innerhalb von 15 Tagen nach Eingang der Mitteilung gemäß Unterabsatz 1 Wirkung, sofern für den Vertrag keine kürzere Frist gilt.“ (wörtlicher Gleichlauf in EN). Kündigt der gewerbliche Nutzer vor Ablauf einer verlängerten Vorlauffrist — etwa erst nach dem 16. Tag innerhalb einer 30-Tage-Frist —, liegt der gesetzliche Wirkungszeitpunkt „innerhalb von 15 Tagen nach Eingang der Mitteilung“ kalendarisch bereits vor der Kündigungserklärung (`art3_abs2_kuendigungs_paradoxon`, genau ab `frist > 16`: `art3_abs2_kuendigungs_paradoxon_iff`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine handwerkliche Verwechslung von Kündigungs*ausübungs*frist (wie in ErwG 18 angelegt) und Kündigungs*wirkungs*frist im normativen Satzbau (`K`). Die Wirkung ist `W2`: Das Kündigungsrecht vor Inkrafttreten der neuen AGB bleibt dem Sinn nach geschützt, der exakte Wirksamkeitszeitpunkt später Kündigungen ist jedoch Auslegungsfrage.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktioneller Systemfehler beim Übergang von der 15-tägigen Regel-Ankündigungsfrist (UAbs. 2 Satz 2) zur Kündigungsfolge (UAbs. 3 Satz 2); teleologisch wird man bei Vorlauffristen `> 15` Tagen entweder rückwirkend auf den Ablauf der 15 Tage oder auf den Zugang der Kündigung bzw. das Wirksamwerden der Änderung abstellen müssen. Gegenprobe: Bis `frist ≤ 16` tritt kein Paradox-Tag auf (`art3_abs2_kein_kuendigungs_paradoxon_bis_16`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell charakterisiert die exakte mathematische Äquivalenz (`16 < frist ↔ ∃ t, 15 < t ∧ t < frist`: `art3_abs2_kuendigungs_paradoxon_iff`), beweist für jeden solchen Tag die Entstehung eines rückwärts datierenden Wirksamkeitsfensters (`art3_abs2_kuendigungs_paradoxon`) und liefert die vollständige Gegenprobe für Fristen bis 16 Tage (`art3_abs2_kein_kuendigungs_paradoxon_bis_16`).

---

<a id="eu-bef-141"></a>
### EU-BEF-141 — Art. 3 Abs. 2 UAbs. 5 begrenzt Verzichtsschutz auf „technische Anpassungen“, ErwG 19 nennt „technische oder geschäftliche“

- **Rechtsakt / CELEX:** P2B-VO (`32019R1150`)
- **Normstelle:** Art. 3 Abs. 2 UAbs. 5
- **Fassung / Stand:** ABl. L 186 vom 11. 7. 2019 (`32019R1150`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/P2B/GeltungUndAGB.lean` (`theorem art3_verzicht_geschaeftlich_lesarten_divergenz`, `theorem art3_neueinstellen_kein_verzicht_bei_technischer_anpassung`)
- **Externe Belege:** VO (EU) 2019/1150 (ELI `http://data.europa.eu/eli/reg/2019/1150/oj`), englische Fassung von Art. 3 Abs. 2 UAbs. 5 gleichlautend (*„significant technical adjustments“*, kein deutscher Übersetzungsfehler); EuGH, Urteil vom 19. 11. 1998, *Nilsson u. a.*, Rs. C-162/97, ECLI:EU:C:1998:554, Rn. 54.
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 2 UAbs. 2 verpflichtet zu längeren Fristen (`> 15` Tage) ausdrücklich für *technische oder geschäftliche* Anpassungen. In UAbs. 5 Satz 1 schließt die Rückausnahme gegen einen konkludenten Fristverzicht durch Einstellen neuer Waren vor Fristablauf jedoch wörtlich nur für Fälle aus, in denen „der gewerbliche Nutzer aufgrund der Änderungen der allgemeinen Geschäftsbedingungen erhebliche technische Anpassungen an seinen Waren oder Dienstleistungen vornehmen muss.“ Demgegenüber erstreckt ErwG 19 Satz 2 diese Schutzschranke auch auf rein *geschäftliche* Anpassungen (*erhebliche technische oder geschäftliche Anpassungen ... vornehmen muss*). Bei bloß geschäftlichen Anpassungen führt der Normwortlaut von UAbs. 5 zum Verzicht durch Waren-Einstellen, ErwG 19 dagegen zum Ausschluss des Verzichts (`art3_verzicht_geschaeftlich_lesarten_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein interner Systemwiderspruch zwischen UAbs. 2 / ErwG 19 einerseits und der engeren Ausnahmeklausel in UAbs. 5 andererseits (`K`). Die Wirkung ist `W2`: Nach EuGH *Nilsson* (Rs. C-162/97, Rn. 54) geht der eindeutige Wortlaut von UAbs. 5 (ebenso in EN) ErwG 19 im Zweifel vor, und UAbs. 5 Satz 2 stellt ausdrücklich darauf ab, dass das Einstellen neuer Waren nicht *automatisch* als Verzicht gilt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der Wortlaut von Art. 3 Abs. 2 UAbs. 5 deckt sich in DE und EN, sodass nach *Nilsson* (C-162/97) keine Korrektur durch ErwG 19 gegen den Text erfolgt; gleichwohl schützt Art. 3 Abs. 2 UAbs. 4 eine „eindeutige bestätigende Handlung“, und bei erheblichen technischen Anpassungen greift die Schutzschranke uneingeschränkt (`art3_neueinstellen_kein_verzicht_bei_technischer_anpassung`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt explizit `LesartVerzichtGeschaeftlich` (`.wortlautNurTechnisch` vs. `.erwg19TechnischOderGeschaeftlich`) und beweist das exakte Auseinanderfallen der AGB-Wirksamkeit bei Einstellen neuer Waren innerhalb einer wegen rein geschäftlicher Anpassungen verlängerten 30-Tage-Frist (`art3_verzicht_geschaeftlich_lesarten_divergenz`).

---

<a id="eu-bef-142"></a>
### EU-BEF-142 — Nichtigkeitsfolge des Art. 3 Abs. 3 greift nur bei Art. 3 Abs. 1–2, nicht bei Verstößen gegen Art. 5–10

- **Rechtsakt / CELEX:** P2B-VO (`32019R1150`)
- **Normstelle:** Art. 3 Abs. 3 i.V.m. Art. 5–10
- **Fassung / Stand:** ABl. L 186 vom 11. 7. 2019 (`32019R1150`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/P2B/GeltungUndAGB.lean` (`theorem art3_abs3_nichtigkeit_invariant_gegen_art5_bis_10`, `theorem art3_abs3_nichtigkeit_kontrast_art3_vs_art5_bis_10`), `EuLawLean/P2B/RankingUndDatenzugang.lean` (`theorem art3_abs3_keine_nichtigkeit_bei_art5_bis_10_verstoessen`, `theorem art3_abs3_nichtigkeit_nur_fuer_art3`)
- **Externe Belege:** VO (EU) 2019/1150 (ELI `http://data.europa.eu/eli/reg/2019/1150/oj`), ErwG 20 (erga-omnes-/ex-tunc-Nichtigkeit nur für Verstöße gegen die AGB-Anforderungen) sowie ErwG 46.
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 3 ordnet unionsrechtliche Nichtigkeit ausdrücklich eng an: „Allgemeine Geschäftsbedingungen oder darin enthaltene Einzelbestimmungen, die den Anforderungen des Absatzes 1 nicht genügen, sowie vom Anbieter von Online-Vermittlungsdiensten vorgenommene Änderungen der allgemeinen Geschäftsbedingungen, die den Bestimmungen von Absatz 2 zuwiderlaufen, sind nichtig.“ Verstöße gegen die anschließenden materiellen Plattformpflichten — Intransparenz bei Ranking-Hauptparametern (Art. 5), fehlende Nebenwarenangaben (Art. 6), intransparente Selbstbevorzugung (Art. 7), fehlende Begründung zu Datenzugang (Art. 9) oder Meistbegünstigungsklauseln (Art. 10) sowie Art. 8 Buchst. b–c — führen unionsrechtlich *nicht* zur Nichtigkeit der Klausel (`art3_abs3_nichtigkeit_invariant_gegen_art5_bis_10`, `art3_abs3_keine_nichtigkeit_bei_art5_bis_10_verstoessen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Begrenzung der unmittelbaren Unwirksamkeitssanktion auf AGB-Transparenz- und Änderungsfristen (`L`). Die Wirkung bleibt `W2`, da bei Missachtung dieser Pflichten die Verbands- und Unterlassungsklage nach Art. 14 sowie nationale Sanktions-, Zivilrechts- und Wettbewerbsregeln (Art. 15; sowie bei Gatekeepern DMA) greifen; Art. 3 Abs. 4 enthält selbst keine Lücke (wer zu Unrecht eine Ausnahme beansprucht, verstößt gegen Abs. 2), und Art. 8 Buchst. a ist weitgehend über Art. 3 Abs. 2–3 erfasst.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abstufung zwischen *ex-tunc*-Nichtigkeit in Art. 3 Abs. 3 (ErwG 20) und öffentlicher/privater Rechtsdurchsetzung über Verbände (Art. 14) bzw. Mitgliedstaaten (Art. 15) sowie nationales Zivilrecht (z. B. AGB-Kontrolle).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Neben der Normzuordnung (`art3_abs3_nichtigkeit_nur_fuer_art3`) beweist `art3_abs3_nichtigkeit_invariant_gegen_art5_bis_10` universell über beliebige Verletzungsflaggen für Art. 5–10 sowie konkrete Bewertungen (`art3_abs3_nichtigkeit_kontrast_art3_vs_art5_bis_10`, `art3_abs3_keine_nichtigkeit_bei_art5_bis_10_verstoessen`), dass selbst kumulative Verstöße gegen alle Pflichten der Art. 5–10 bei formgültigen Art.-3-AGB keine Nichtigkeit nach Art. 3 Abs. 3 auslösen.

---

<a id="eu-bef-143"></a>
### EU-BEF-143 — Vorübergehende vollständige Kontoaussetzung in Art. 4 Abs. 1 („einzelne Waren“) vs. Abs. 2 („vollständig zu beenden“) ungeregelt

- **Rechtsakt / CELEX:** P2B-VO (`32019R1150`)
- **Normstelle:** Art. 4 Abs. 1–2 i.V.m. Art. 3 Abs. 1 Buchst. c
- **Fassung / Stand:** ABl. L 186 vom 11. 7. 2019 (`32019R1150`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/P2B/GeltungUndAGB.lean` (`theorem art4_vollaussetzung_lesarten_divergenz`)
- **Externe Belege:** VO (EU) 2019/1150 (ELI `http://data.europa.eu/eli/reg/2019/1150/oj`), ErwG 22 („Abgesehen von der Aussetzung können Anbieter … auch einschränken“, sowie Bezugnahme auf vollständige oder teilweise Aussetzung).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 1 Buchst. c verlangt ausdrücklich die Nennung von Gründen für die Entscheidung, Vermittlungsdienste „vollständig oder teilweise auszusetzen oder zu beenden“. Art. 4 Abs. 1 regelt sodann jedoch nur die Maßnahme „in Bezug auf einzelne von diesem gewerblichen Nutzer angebotene Waren oder Dienstleistungen einzuschränken oder auszusetzen“ (Begründung vor oder gleichzeitig), während Art. 4 Abs. 2 allein den Fall regelt, „die Bereitstellung seiner Online-Vermittlungsdienste für einen bestimmten gewerblichen Nutzer vollständig zu beenden“ (30-Tage-Vorlauffrist). Die **vorübergehende vollständige Kontoaussetzung** ohne Kündigung fällt zwischen beide Tatbestände: Nach engem Wortlaut greift weder Abs. 1 noch Abs. 2, während Analogien zu Abs. 1 (Begründung vor/gleichzeitig) oder Abs. 2 (30 Tage bei faktisch beendigungsgleicher Dauer) zu abweichenden Pflichten führen (`art4_vollaussetzung_lesarten_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine planwidrige bzw. unbestimmte Tatbestandsfassung beim Übergang von Art. 3 Abs. 1 Buchst. c zu Art. 4 Abs. 1–2 (`U`). Die Wirkung ist `W2`, weil ErwG 22 Satz 1 und Art. 3 Abs. 1 Buchst. c den Gleichlauf der Schutzpflichten erkennen lassen und zudem (bei Hosting-Inhalten) Art. 17 Abs. 1 Buchst. c–d DSA jede vorübergehende Dienst- und Kontoaussetzung ausdrücklich erfasst.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Teleologische Auslegung unter Art. 4 Abs. 1 (Erst-recht-Schluss: wenn schon Einzellisting-Aussetzung Begründungspflichten auslöst, dann erst recht die Vollaussetzung des Kontos) oder Art. 4 Abs. 2 bei längerfristiger Aussperrung, flankiert durch Art. 4 Abs. 3 (Beschwerdemöglichkeit nach Art. 11 und Wiedereinsetzung nach Abs. 3 Satz 2) sowie Art. 17 Abs. 1 DSA.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art4_vollaussetzung_lesarten_divergenz` beweist exakt die dreiseitige Spaltung zwischen `.wortlautLuecke`, `.wieAbsatz1Begruendung` und `.wieAbsatz2Vorlauf30Tage` bei sofortiger vorübergehender Vollaussetzung mit gleichzeitiger Begründung.

---

<a id="eu-bef-144"></a>
### EU-BEF-144 — Rückverweisung in Art. 4 Abs. 3 („gemäß Artikel 11“) läuft bei kleinen Unternehmen (Art. 11 Abs. 5) ins Leere

- **Rechtsakt / CELEX:** P2B-VO (`32019R1150`)
- **Normstelle:** Art. 4 Abs. 3 i.V.m. Art. 11 Abs. 5
- **Fassung / Stand:** ABl. L 186 vom 11. 7. 2019 (`32019R1150`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/P2B/BeschwerdeMediationDurchsetzung.lean` (`theorem art4_abs3_bei_kmu_lesarten_divergenz`, `theorem art4_abs3_nicht_kmu_beide_lesarten_ja`)
- **Externe Belege:** VO (EU) 2019/1150 (ELI `http://data.europa.eu/eli/reg/2019/1150/oj`), ErwG 22 Satz 3 und ErwG 37; Empfehlung 2003/361/EG der Kommission vom 6. 5. 2003.
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 3 Satz 1 verpflichtet Anbieter von Online-Vermittlungsdiensten ohne eigene KMU-Ausnahme: „Im Falle einer Einschränkung, Aussetzung oder Beendigung bietet der Anbieter von Online-Vermittlungsdiensten dem gewerblichen Nutzer die Möglichkeit, die Tatsachen und Umstände im Rahmen des internen Beschwerdemanagementverfahrens gemäß Artikel 11 zu klären.“ Zugleich stellt Art. 11 Abs. 5 kleine Unternehmen vollständig von der Pflicht zur Einrichtung eines internen Beschwerdesystems frei („Die Bestimmungen dieses Artikels gelten nicht für Anbieter von Online-Vermittlungsdiensten, bei denen es sich um kleine Unternehmen im Sinne des Anhangs zur Empfehlung 2003/361/EG der Kommission handelt.“). Bei einer Einschränkung oder Sperrung durch ein kleines Unternehmen fehlt daher das in Bezug genommene Verfahren gemäß Art. 11, sodass offen bleibt, ob eine formlose Klärungsmöglichkeit dennoch geschuldet bleibt oder die Pflicht nach Art. 4 Abs. 3 Satz 1 mangels Art.-11-System entfällt (`art4_abs3_bei_kmu_lesarten_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein nicht abgestimmter Regelungsbruch zwischen unbeschränkter Klärungspflicht in Art. 4 Abs. 3 und KMU-Befreiung in Art. 11 Abs. 5 (`K`). Die Wirkung bleibt `W2`, weil Begründungspflicht (Art. 4 Abs. 1–2), unmittelbare Wiedereinsetzungspflicht bei Aufhebung (Art. 4 Abs. 3 Satz 2) und Zivilrechtsweg unberührt bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unabgestimmte Verweisung bei Kombination von Art. 4 Abs. 3 und Art. 11 Abs. 5. Selbst wenn kleine Plattformanbieter kein standardisiertes Art.-11-System betreiben müssen, bleibt die materielle Begründungspflicht (Art. 4 Abs. 1–2), die Wiedereinsetzung samt Datenzugang nach Art. 4 Abs. 3 Satz 2 sowie bei Nicht-KMU-Plattformen oberhalb der Empfehlung 2003/361/EG die unstreitige Art.-4-Abs.-3-Pflicht (`art4_abs3_nicht_kmu_beide_lesarten_ja`) und ggf. Art. 17/20 DSA unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt `LesartArt4Abs3BeiKmu` (`.formfreieKlaerungBleibtGeschuldet` vs. `.pflichtEntfaelltMangelsArt11System`), beweist exakt die Spaltung bei einem KMU-Anbieter (`art4_abs3_bei_kmu_lesarten_divergenz`) sowie die vollständige Pflichtengleichheit bei Nicht-KMU (`art4_abs3_nicht_kmu_beide_lesarten_ja`).

---

<a id="eu-bef-145"></a>
### EU-BEF-145 — KMU-Ausnahme in Art. 12 Abs. 7 erfasst dem Wortlaut nach nur Abs. 1 („Die in Absatz 1 genannte Verpflichtung“), anders als Art. 11 Abs. 5

- **Rechtsakt / CELEX:** P2B-VO (`32019R1150`)
- **Normstelle:** Art. 12 Abs. 7 i.V.m. Abs. 1 und 3
- **Fassung / Stand:** ABl. L 186 vom 11. 7. 2019 (`32019R1150`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/P2B/BeschwerdeMediationDurchsetzung.lean` (`theorem art12_abs7_vs_art11_abs5_kmu_asymmetrie`, `theorem art12_missbrauch_lesarten_divergenz`)
- **Externe Belege:** VO (EU) 2019/1150 (ELI `http://data.europa.eu/eli/reg/2019/1150/oj`); Empfehlung 2003/361/EG der Kommission vom 6. 5. 2003, Anhang Art. 2 Abs. 2 und Art. 4 Abs. 2 (`< 50` Beschäftigte und Jahresumsatz oder -bilanzsumme `≤ 10 Mio. EUR`).
- **Sachverhalt & Auslösefall (AK-3):** Während Art. 11 Abs. 5 pauschal den ganzen Beschwerde-Artikel ausnimmt („Die Bestimmungen dieses Artikels gelten nicht für Anbieter von Online-Vermittlungsdiensten, bei denen es sich um kleine Unternehmen im Sinne des Anhangs zur Empfehlung 2003/361/EG der Kommission handelt.“), beschränkt Art. 12 Abs. 7 die KMU-Befreiung bei Mediationen wörtlich auf Absatz 1: „Die in Absatz 1 genannte Verpflichtung gilt nicht für Anbieter von Online-Vermittlungsdiensten, bei denen es sich um kleine Unternehmen im Sinne des Anhangs zur Empfehlung 2003/361/EG handelt.“ Damit unterliegen kleine Unternehmen dem Wortlaut nach zwar keiner Pflicht zur Mediatoren-Benennung in ihren AGB (Abs. 1), wohl aber den Folgepflichten in Abs. 3–6 (Treu-und-Glauben-Beteiligung, Kostenanteil, Auskunft über Funktionsweise) — abhängig davon, ob sich „gemäß diesem Artikel“ in Abs. 3 auch auf freiwillige Mediationen eines KMU bezieht oder systematisch wie Art. 11 Abs. 5 der gesamte Art. 12 ausgenommen ist (`art12_abs7_vs_art11_abs5_kmu_asymmetrie`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine asymmetrische Verweisungstechnik zwischen Art. 11 Abs. 5 („dieses Artikels“) und Art. 12 Abs. 7 („in Absatz 1“, `K`). Die Wirkung ist `W2`, weil für einen Missbrauchsschutz bei freiwilligen KMU-Mediationen zwar ein Anwendungsfall besteht, im Alltag ohne benannte Mediatoren nach Abs. 1 aber der freiwillige Charakter (Abs. 3) überwiegt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeschadet von Abs. 7 gilt nach Art. 12 Abs. 5 der freie Zugang zu den ordentlichen Gerichten fort, und Abs. 3 betont selbst den *freiwilligen Charakter der Mediation*; bei Überschreiten der Schwellen greift die zweijährige Schonfrist (Anhang Art. 4 Abs. 2 Empfehlung 2003/361/EG, `kmu_zweijahresregel_erhaelt_vorjahresstatus`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt `LesartArt12Abs7Kmu` (`.wortlautNurAbs1` vs. `.systematischGesamterArt12Ausgenommen`) und `LesartArt12Missbrauch` und beweist exakt, dass unter `.wortlautNurAbs1` kleine Unternehmen zwar von Abs. 1 befreit sind, bei Teilnahme nach Abs. 3–6 aber anders als nach Art. 11 Abs. 5 gebunden bleiben (`art12_abs7_vs_art11_abs5_kmu_asymmetrie`, `art12_missbrauch_lesarten_divergenz`).

---

<a id="eu-bef-146"></a>
### EU-BEF-146 — Wiederholter AGB-Verstoß nach Art. 4 Abs. 4 Buchst. c P2B (keine Begründung, zirkulär) vs. Art. 17 DSA

- **Rechtsakt / CELEX:** P2B-VO (`32019R1150`) & DSA (`32022R2065`)
- **Normstelle:** P2B Art. 4 Abs. 4 Buchst. c, Abs. 5 UAbs. 2; DSA Art. 17 Abs. 1–2, Art. 2 Abs. 4 Buchst. e
- **Fassung / Stand:** P2B (`32019R1150`) & DSA (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/P2B/GeltungUndAGB.lean` (`theorem art4_wiederholter_verstoss_weder_frist_noch_begruendung`, `theorem art4_p2b_vs_art17_dsa_lesarten_divergenz`, `theorem art17_dsa_ausnahme_irrefuehrender_kommerzieller_inhalt`, `theorem art17_dsa_nur_bereitgestellte_informationen`)
- **Externe Belege:** VO (EU) 2019/1150 (ELI `http://data.europa.eu/eli/reg/2019/1150/oj`), ErwG 22 Satz 6; VO (EU) 2022/2065 (DSA, ELI `http://data.europa.eu/eli/reg/2022/2065/oj`), Art. 2 Abs. 4 Buchst. e, ErwG 10, Art. 17 Abs. 1–2 und Art. 30 Abs. 4.
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 4 Buchst. c i.V.m. Abs. 5 UAbs. 2 P2B nimmt die vollständige Beendigung bei wiederholtem AGB-Verstoß sowohl von der 30-Tage-Frist als auch von der gesamten Begründungspflicht aus (`art4_wiederholter_verstoss_weder_frist_noch_begruendung`) — zudem zirkulär formuliert („nachweisen kann, dass der betroffene gewerbliche Nutzer wiederholt gegen die geltenden allgemeinen Geschäftsbedingungen verstoßen hat, was zur vollständigen Beendigung der betreffenden Online-Vermittlungsdienste geführt hat.“). Demgegenüber verlangt **Art. 17 Abs. 1 DSA** bei Hostingdiensten eine klare, spezifische Begründung auch für jede Kontokündigung wegen AGB-Unvereinbarkeit *vom Nutzer bereitgestellter Informationen*, sofern es sich nicht nach Art. 17 Abs. 2 UAbs. 2 um „einen irreführenden, umfangreichen kommerziellen Inhalt“ handelt (`art17_dsa_ausnahme_irrefuehrender_kommerzieller_inhalt`). Da Art. 2 Abs. 4 Buchst. e i.V.m. ErwG 10 DSA die P2B-VO ausdrücklich „unberührt“ lässt, hängt bei Online-Marktplätzen die Begründungspflicht maßgeblich davon ab, ob Art. 17 DSA kumulativ eingreift oder Art. 4 Abs. 5 UAbs. 2 P2B als *lex specialis* vorgeht (`art4_p2b_vs_art17_dsa_lesarten_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine echte Normkollision und Reichweitenverzahnung zweier zeitlich versetzter Binnenmarktverordnungen (`K`). Die Wirkung ist `W2`: Soweit die Beendigung auf bereitgestellten Inhalten beruht, streitet die Systematik stark für kumulative Anwendung von Art. 17 DSA; für Beendigungen wegen sonstigen Verhaltens *außerhalb* bereitgestellter Informationen (etwa Zahlungs- oder Logistikverstöße) greift Art. 17 DSA dagegen schon tatbestandlich nicht (`art17_dsa_nur_bereitgestellte_informationen`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ungeklärte Schnittstelle durch Art. 2 Abs. 4 Buchst. e DSA („unberührt“) und ErwG 10 DSA (Ergänzungs- vs. Spezialitätsverhältnis). Auffangregeln bleiben Art. 4 Abs. 3 P2B (Klärung im internen Beschwerdesystem gemäß Art. 11) sowie Art. 20 DSA für Online-Plattformen oberhalb der KMU-Schwelle.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt sauber `LesartVerhaeltnisP2bDsa` (`.kumulativ` vs. `.p2bLexSpecialis`), knüpft direkt an `DSA.gilt` (`EuLawLean.DSA.Pflichten`) an und beweist sowohl das Kollisionsdreieck bei Inhalts-AGB-Verstößen (`art4_p2b_vs_art17_dsa_lesarten_divergenz`) als auch die tatbestandliche Grenze des Art. 17 DSA bei Nicht-Inhaltsverstößen (`art17_dsa_nur_bereitgestellte_informationen`) und umfangreichem irreführendem Kommerzinhalt (`art17_dsa_ausnahme_irrefuehrender_kommerzieller_inhalt`).

---

<a id="eu-bef-147"></a>
### EU-BEF-147 — 25-%-Erheblichkeitsschwelle für andere touristische Leistungen steht nur im Erwägungsgrund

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

---

<a id="eu-bef-148"></a>
### EU-BEF-148 — Mitgliedstaatliche Widerrufs-Öffnungsklausel bei Außergeschäftsraumverträgen trotz Vollharmonisierung

- **Rechtsakt / CELEX:** Pauschalreiserichtlinie (EU) 2015/2302 (`32015L2302`)
- **Normstelle:** Art. 12 Abs. 5 i.V.m. Art. 4
- **Fassung / Stand:** ABl. L 326 vom 11. 12. 2015 (`32015L2302`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Pauschalreise/PreisUndRuecktritt.lean` (`theorem ruecktritt_und_widerruf_option_definition`, `theorem erstattung_und_widerruf_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Trotz des Grundsatzes der Vollharmonisierung in Art. 4 („Sofern diese Richtlinie nichts anderes bestimmt“) erlaubt Art. 12 Abs. 5 den Mitgliedstaaten ausdrücklich, bei außerhalb von Geschäftsräumen geschlossenen Pauschalreiseverträgen in ihren nationalen Rechtsvorschriften zu bestimmen, „dass der Reisende das Recht hat, den Pauschalreisevertrag innerhalb einer Frist von 14 Tagen ohne Angabe von Gründen zu widerrufen“. Ob ein 14-tägiges kostenloses Widerrufsrecht bei einem Haustür-Reisevertrag besteht, hängt daher vom jeweiligen Umsetzungsstaat ab.
- **Wirkung & Begründung (AK-2):** Ursache ist eine ausdrückliche nationale Öffnungsklausel mit Umsetzungsgefälle (`U`). Die Wirkung ist `W2`, weil es sich um eine bewusste Regelungsentscheidung des Gesetzgebers handelt, die zu unterschiedlichem Verbraucherschutz zwischen Mitgliedstaaten führt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ausdrücklich gewollte Öffnungsklausel im Rahmen von Art. 4 („Sofern diese Richtlinie nichts anderes bestimmt“). Unabhängig vom Widerrufsrecht bleibt das jederzeitige Rücktrittsrecht des Reisenden vor Reisebeginn nach Art. 12 Abs. 1 (gegen angemessene Rücktrittsgebühr) bzw. Abs. 2 (kostenfrei bei unvermeidbaren, außergewöhnlichen Umständen) unionsweit gewährleistet.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die mitgliedstaatliche Umsetzungsoption explizit als Parameter ab und entscheidet nicht pauschal für ein einheitliches Unions-Widerrufsrecht.

---

<a id="eu-bef-149"></a>
### EU-BEF-149 — Asymmetrie bei gemischter Nutzung: reine Berufsnutzung schließt Sachen (Buchst. b) vs. jegliche Berufsnutzung Daten (Buchst. c) aus

- **Rechtsakt / CELEX:** Produkthaftungs-RL (`02024L2853-20241118`)
- **Normstelle:** Art. 6 Abs. 1 Buchst. b vs. Buchst. c
- **Fassung / Stand:** Konsolidierte Fassung vom 18. 11. 2024 inkl. Berichtigung C1 (`02024L2853-20241118`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Produkthaftung/GeltungUndFehler.lean` (`theorem art6_1_b_vs_c_asymmetrie_gemischte_nutzung`)
- **Externe Belege:** ErwG 22 und ErwG 23 RL (EU) 2024/2853 (ABl. L 2024/2853 vom 18. 11. 2024 — gemischt genutzte Gegenstände bleiben unter Buchst. b ersatzfähig; immaterielle Datenschäden können gemäß Art. 6 Abs. 2 Satz 2 nach nationalem Recht ersetzt werden).
- **Sachverhalt & Auslösefall (AK-3):** Wird ein Gerät (etwa ein privat und teils freiberuflich genutztes Smartphone oder Laptop) durch ein fehlerhaftes Produkt beschädigt, ist der Sachschaden nach Art. 6 Abs. 1 Buchst. b Ziff. iii erst dann ausgeschlossen, wenn die Sache „ausschließlich für berufliche Zwecke verwendet“ wird — gemischt genutzte Sachen bleiben voll ersatzfähig. Für die „Vernichtung oder Beschädigung von Daten, die nicht für berufliche Zwecke verwendet werden“ nach Art. 6 Abs. 1 Buchst. c gilt diese Schwelle spiegelbildlich strenger: Sobald die betroffenen *Daten* selbst gemischt privat und beruflich verwendet werden, greift der Ausschluss des Buchst. c unabhängig davon, auf welchem Gerät sie gespeichert sind (`art6_1_b_vs_c_asymmetrie_gemischte_nutzung`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine asymmetrische Grenzziehung in Art. 6 Abs. 1 Buchst. b Ziff. iii vs. Buchst. c (`K`). Die Wirkung ist `W2`, weil der Richtliniengeber gemischt genutzte Geräte bewusst geschützt, den verschuldensunabhängigen Datenersatz aber eng auf rein private Daten begrenzt hat (Art. 6 Abs. 3 belässt zudem nationale Haftungsregelungen unberührt).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Abgrenzung zwischen Sach- und Datenhaftung (ErwG 22 vs. ErwG 23). Gegenregeln: (1) Eine frühere 500-ECU-/500-EUR-Selbstbeteiligung wie in Art. 9 Buchst. b RL 85/374/EWG entfällt vollständig (`art6_1_keine_500_euro_selbstbeteiligung`); (2) gemäß Art. 6 Abs. 2 Satz 2 erstreckt sich der Anspruch auf immaterielle Schäden (einschließlich rein immaterieller Datenfolgeschäden), soweit das nationale Recht dafür eine Entschädigung vorsieht; (3) nach Art. 6 Abs. 3 bleiben nationale Verschuldens- oder Vertragsansprüche für beruflich genutzte Daten unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art6_1_b_vs_c_asymmetrie_gemischte_nutzung` beweist exakt die unterschiedliche Behandlung von `.gemischtPrivatUndBeruflich` bei Sachschäden (`.ja`) gegenüber Datenschäden (`.nein`) entlang der Datenverwendung.

---

<a id="eu-bef-150"></a>
### EU-BEF-150 — Entwicklungsrisiko-Einwand und mitgliedstaatliche Abweichungsmöglichkeit nach Art. 18 erzeugen Rechtsfragmentierung

- **Rechtsakt / CELEX:** Produkthaftungs-RL (`02024L2853-20241118`)
- **Normstelle:** Art. 11 Abs. 1 Buchst. e und Abs. 2 i.V.m. Art. 18
- **Fassung / Stand:** Konsolidierte Fassung vom 18. 11. 2024 (`02024L2853-20241118`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Produkthaftung/AusschlussUndFristen.lean` (`theorem art11_2_vs_buchst_e_und_art18_divergenz`, `theorem art11_2_rueckausnahme_sperrt_buchst_c`)
- **Externe Belege:** RL (EU) 2024/2853 Art. 3 (Harmonisierungsgrundsatz „Sofern diese Richtlinie nichts anderes bestimmt“); ErwG 52 (Erstreckung von Art. 11 Abs. 1 Buchst. e auf den Kontrollzeitraum bei fortbestehender Herstellerkontrolle).
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 11 Abs. 1 Buchst. e haftet ein Wirtschaftsakteur grundsätzlich nicht, wenn er beweist, „dass die Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und Technik zum Zeitpunkt des Inverkehrbringens oder der Inbetriebnahme des Produkts oder in dem Zeitraum, in dem sich das Produkt unter der Kontrolle des Herstellers befand, nicht erkannt werden konnte.“ Während die Rückausnahme des Art. 11 Abs. 2 (verbundene Dienste, Software/Updates, Sicherheits-Update-Unterlassen, wesentliche Änderung) gezielt nur Absatz 1 Buchstabe c — nicht jedoch das Entwicklungsrisiko in Buchstabe e — verdrängt, ermächtigt Art. 18 Abs. 1–2 die Mitgliedstaaten ausdrücklich zur Beibehaltung oder unter strengen Bedingungen Einführung einer Haftung auch für Entwicklungsrisiken (`art11_2_vs_buchst_e_und_art18_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine unionsrechtlich angelegte Binnenmarktdifferenzierung durch Optionsrechte und unterschiedliche Reichweite von Art. 11 Abs. 2 (`U`). Die Wirkung ist `W2`, weil diese Fragmentierung bewusst fortgeschrieben und prozedural stark eingehegt wurde.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Öffnungsklausel in Art. 18 (in Fortführung von Art. 15 Abs. 1 Buchst. b RL 85/374/EWG) trotz Vollharmonisierungs-Grundsatzes (Art. 3). Wichtige Gegenregeln: (1) Für beizubehaltende Bestandsmaßnahmen nach Art. 18 Abs. 1 endete die Mitteilungsfrist bereits am 9. 12. 2026; (2) neue Maßnahmen nach Art. 18 Abs. 2 erfordern eine sektorale Begrenzung (bestimmte Produktkategorien) sowie Notifizierung und Stillhaltefrist: Der Mitgliedstaat „stellt sie für sechs Monate nach ihrer Bekanntgabe an die Kommission zurück“ (Art. 18 Abs. 5); (3) bei fortdauernder Herstellerkontrolle (etwa über Software-Updates) misst ErwG 52 Buchst. e am jeweiligen Kontrollzeitraum statt bloß am Erstinverkehrbringen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art11_2_vs_buchst_e_und_art18_divergenz` beweist exakt sowohl die fehlende Sperrwirkung von Art. 11 Abs. 2 auf Buchst. e als auch das Auseinanderfallen von mitgliedstaatlichen Art.-18-Abweichungen und Standard-Entlastung unter der Beibehaltungs- und Stillhalteprüfung.

---

<a id="eu-bef-151"></a>
### EU-BEF-151 — Latenz-Ausschlussfrist (10 vs. 25 Jahre): Wortlautlesart vs. teleologische ErwG-57-Lesart bei späten Symptomen

- **Rechtsakt / CELEX:** Produkthaftungs-RL (`02024L2853-20241118`)
- **Normstelle:** Art. 17 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 18. 11. 2024 (`02024L2853-20241118`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Produkthaftung/AusschlussUndFristen.lean` (`theorem art17_2_latenz_lesarten_und_grenzen`)
- **Externe Belege:** ErwG 57 RL (EU) 2024/2853 (ABl. L 2024/2853 vom 18. 11. 2024 — Zweck der Verlängerung auf 25 Jahre bei langsam auftretenden Körperverletzungen und kurzer Restzeit zur Klageerhebung vor Ablauf der zehn Jahre).
- **Sachverhalt & Auslösefall (AK-3):** Art. 17 Abs. 2 verlängert die reguläre zehnjährige Ausschlussfrist (Abs. 1) auf 25 Jahre: „Wenn eine geschädigte Person aufgrund der Latenzzeit einer Körperverletzung nicht in der Lage war, innerhalb von zehn Jahren nach den Daten in Absatz 1 ein Verfahren einzuleiten, so hat die geschädigte Person abweichend von Absatz 1 nach Ablauf von 25 Jahren keinen Anspruch mehr auf Schadensersatz gemäß dieser Richtlinie“. Tritt die Erkrankung jedoch bereits kurz vor Ablauf der zehn Jahre zutage (z. B. bei einer Restzeit von lediglich 30 Tagen oder 60 Tagen vor der Zehnjahresgrenze nach 9 Jahren und 335 Tagen), lässt der Wortlaut offen, ob das rein faktisch noch laufende Zeitfenster von z. B. 30 Tagen die 25-Jahres-Frist sperrt (strenge Wortlautlesart) oder eine unzumutbar knappe Restfrist nach ErwG 57 die Verlängerung eröffnet (`art17_2_latenz_lesarten_und_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist der unbestimmte Rechtsbegriff „aufgrund der Latenzzeit einer Körperverletzung nicht in der Lage war“ im Zusammenspiel mit ErwG 57 (`U`). Die Wirkung ist `W2`, weil es sich um ein reines Auslegungs- und Subsumtionsproblem im Randbereich kurz vor Ablauf der Zehnjahresfrist handelt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unentschiedener Auslegungsraum zwischen Art. 17 Abs. 2 und ErwG 57 (noch ohne EuGH-Rechtsprechung zur neuen Richtlinie). Als Gegenregeln gelten: (1) Eine rechtzeitige Verfahrenseinleitung vor Ablauf der jeweiligen Ausschlussfrist (innerhalb von 10 bzw. 25 Jahren) wahrt den Anspruch ebenso wie ein Fristenlauf nach Art. 17 Abs. 1 a–b erst ab wesentlicher Änderung; (2) die dreijährige subjektive Verjährungsfrist nach Art. 16 läuft erst ab Kenntnis (oder Kennenmüssen) von Schaden, Fehlerhaftigkeit und haftbarem Akteur.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt explizit `.streng` und `.teleologischErwG57` in `LesartLatenz` und beweist am konkreten Schwellenfall (`Restzeit = 30 Tage`, verstrichen insgesamt `10 Jahre 30 Tage`) die entgegengesetzten Ergebnisse beider Lesarten (`art17_2_latenz_lesarten_und_grenzen`).

---

<a id="eu-bef-152"></a>
### EU-BEF-152 — Drittlands-Direktversand lässt Geschädigte ohne in der Union ansässigen Haftungsschuldner

- **Rechtsakt / CELEX:** Produkthaftungs-RL (`02024L2853-20241118`) & Produktsicherheits-VO / GPSR (`02023R0988-20260529`)
- **Normstelle:** Art. 8 Abs. 1–4 ProdHaftRL i.V.m. Art. 16 Abs. 1 GPSR
- **Fassung / Stand:** Produkthaftungs-RL konsolidiert 18. 11. 2024 (`02024L2853-20241118`) & GPSR konsolidiert 29. 5. 2026 (`02023R0988-20260529`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Produkthaftung/HaftungUndBeweislast.lean` (`theorem art8_direktversand_drittland_kein_eu_haftender`, `theorem art8_kaskade_und_monatsfrist_grenzen`), `EuLawLean/GPSR/GeltungUndSicherheit.lean` (`theorem cross_act_gpsr_art16_vs_produkthaftung_art8`)
- **Externe Belege:** GPSR Art. 19 und 22 (`EuLawLean/GPSR/AkteureUndMarktplaetze.lean` — Fernabsatz- und Marktplatzpflichten); DSA Art. 30 (ABl. L 277 vom 27. 10. 2022 — KYBC-Rückverfolgbarkeit von Unternehmern auf Online-Marktplätzen, vgl. auch `EuLawLean/DSA/Haftung.lean` zu Art. 6 Abs. 3 DSA).
- **Sachverhalt & Auslösefall (AK-3):** Bestellt ein Verbraucher ein fehlerhaftes Produkt unmittelbar bei einem außerhalb der Union ansässigen Hersteller (reiner Drittlands-Direktversand) und fehlen sowohl ein in der Union niedergelassener Importeur, ein Bevollmächtigter und ein Fulfilment-Dienstleister als auch eine Täuschung durch eine Online-Plattform im Sinne von Art. 8 Abs. 4 i.V.m. Art. 6 Abs. 3 DSA, benennt die gestufte Akteurskaskade des Art. 8 Abs. 1–4 keinen in der Union greifbaren Haftungsschuldner: Über das gesamte Modell gilt für jede Akteursrolle ungleich Hersteller `akteurHaftbarArt8 r direktversand ≠ .ja` (`art8_direktversand_drittland_kein_eu_haftender`). Ergänzend beweist `cross_act_gpsr_art16_vs_produkthaftung_art8`, dass das Inverkehrbringen ohne in der Union ansässige verantwortliche Person nach Art. 16 Abs. 1 GPSR zwar öffentlich-rechtlich untersagt ist (`.nein`), zivilrechtlich aber weder der beteiligte Post-/Paketdienst noch ein neutraler Online-Marktplatz mangels Art. 6 Abs. 3 DSA in die Haftungskaskade einrückt (`.nein`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine strukturelle Durchsetzungslücke bei reinen Direktimporten aus Drittstaaten ohne EU-Knotenpunkt (`L`). Die Wirkung ist `W2`, weil das Marktüberwachungs- und Sicherheitsrecht (GPSR/DSA) das Fehlen eines EU-Wirtschaftsakteurs öffentlich-rechtlich unterbindet (Art. 16 GPSR) und ein außerhalb der EU sitzender Hersteller rechtlich weiterhin nach Art. 8 Abs. 1 Buchst. a haftbar bleibt (nur ohne EU-Ersatzschuldner bei Direktbestellung außerhalb von Marktplätzen).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Grenze der zivilrechtlichen Kaskadenhaftung (Art. 8 Abs. 1–4), abgefedert durch mehrere Gegenregeln: (1) Nach Art. 16 Abs. 1 GPSR dürfen Verbraucherprodukte in der Union grundsätzlich nicht ohne einen in der EU niedergelassenen verantwortlichen Wirtschaftsakteur (Hersteller, Importeur, Bevollmächtigter oder Fulfilment-Dienstleister) in Verkehr gebracht werden (flankiert durch Fernabsatzpflichten in Art. 19, 22 GPSR und Rückverfolgbarkeit nach Art. 30 DSA); (2) bei Verkauf über eine B2C-Online-Plattform, die den Eindruck erweckt, selbst oder unter ihrer Kontrolle zu handeln (Art. 6 Abs. 3 DSA), haftet die Plattform subsidiär nach Art. 8 Abs. 3–4, wenn sie binnen eines Monats keinen EU-Wirtschaftsakteur oder Vorlieferanten benennt (`art8_kaskade_und_monatsfrist_grenzen`); (3) Art. 8 Abs. 5 erlaubt den Mitgliedstaaten ergänzende Entschädigungssysteme bei Ausfall aller Haftpflichtigen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art8_direktversand_drittland_kein_eu_haftender` beweist quantifiziert über alle Rollen des Art. 8 das Fehlen eines EU-Haftungsschuldners beim reinen Drittlands-Direktversand, und `cross_act_gpsr_art16_vs_produkthaftung_art8` verknüpft dies unmittelbar mit dem öffentlich-rechtlichen Verbot nach Art. 16 Abs. 1 GPSR.

---

<a id="eu-bef-153"></a>
### EU-BEF-153 — Stichtagsklippe für Altprodukte vor dem 9. 12. 2026: nicht-wesentliche Updates lassen Altregime (inkl. 500-ECU-Selbstbehalt) bis Ende 2036 fortgelten

- **Rechtsakt / CELEX:** Produkthaftungs-RL (`02024L2853-20241118`, `32024L2853`) & RL 85/374/EWG (`31985L0374`)
- **Normstelle:** RL 2024/2853 Art. 2 Abs. 1 und Art. 21; RL 85/374/EWG Art. 11
- **Fassung / Stand:** Konsolidierte Fassung 18. 11. 2024 inkl. C1 (`02024L2853-20241118`), ABl. L 2024/2853 (`32024L2853` für ErwG 39, 40, 58, 63) & RL 85/374/EWG (`31985L0374`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Produkthaftung/GeltungUndFehler.lean` (`theorem art2_1_art21_altprodukt_updates_uebergang`, `theorem art2_1_art21_stichtag_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Seit der Berichtigung C1 (ABl. L 2026/90364 vom 7. 5. 2026, in `02024L2853-20241118` eingearbeitet) schließen Art. 2 Abs. 1 („Diese Richtlinie gilt für Produkte, die nach dem 8. Dezember 2026 in Verkehr gebracht oder in Betrieb genommen werden.“) und Art. 21 Satz 1–2 („Die Richtlinie 85/374/EWG wird mit Wirkung vom 9. Dezember 2026 aufgehoben. Sie gilt jedoch weiterhin für Produkte, die vor diesem Zeitpunkt in Verkehr gebracht oder in Betrieb genommen wurden.“) lückenlos aneinander an. Dadurch entsteht aber eine langjährige zweispurige Rechtsklippe (`art2_1_art21_altprodukt_updates_uebergang`): Wurde ein Produkt bis zum 8. 12. 2026 in Verkehr gebracht und erhält nach dem Stichtag lediglich Sicherheits- oder Wartungsupdates ohne *wesentliche Änderung* (ErwG 39, 40, 58), bleibt es bis zum Ablauf der Zehnjahresfrist des Art. 11 RL 85/374/EWG („nach Ablauf einer Frist von zehn Jahren“) — potenziell bis Ende 2036 — vollständig dem Altregime unterworfen (ohne eigenständiges Software-/Datenregime, mit „Selbstbeteiligung von 500 ECU“ nach Art. 9 Buchst. b RL 85/374/EWG und ohne Beweiserleichterungen nach Art. 9–10 der neuen Richtlinie). Erst eine wesentliche Veränderung ab dem 9. 12. 2026 überführt das Produkt ins neue Regime.
- **Wirkung & Begründung (AK-2):** Ursache ist eine zeitliche Schwellenscheide (`G`) zwischen Alt- und Neuregime mit einer bis zu zehnjährigen Nachlaufzeit des Rechts von 1985. Die Wirkung ist `W2`, weil diese Übergangsregelung dem allgemeinen Vertrauens- und Rückwirkungsverbot entspricht und in Art. 21 i.V.m. ErwG 39, 40, 58 und 63 bewusst geregelt wurde.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste zeitliche Abgrenzung (keine Rückwirkung für bereits in Verkehr gebrachte Altprodukte, ErwG 63). Gegenregeln: (1) Sobald eine Änderung außerhalb der Kontrolle des Herstellers oder durch ein Software-Update/Upgrade bzw. KI-Weiterlernen das Produkt *wesentlich verändert* (Art. 8 Abs. 2, Art. 17 Abs. 1 Buchst. b, ErwG 39–40, 58), greift ab diesem Zeitpunkt die neue RL (EU) 2024/2853; (2) die ursprüngliche Stichtags-Eintageslücke („nach dem 9. Dezember 2026“ in ABl. L 2024/2853 vs. 9. 12. 2026 in Art. 21) ist durch Berichtigung C1 (ABl. L 2026/90364 vom 7. 5. 2026) bereits vor dem Stichtag behoben (`art2_1_art21_eindeutiges_regime`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist sowohl den lückenlosen Stichtagsübergang (`20261208` vs. `20261209`, `art2_1_art21_stichtag_grenzen`) als auch die exakte Umschaltung zwischen nicht-wesentlichem Update (Verbleib unter `31985L0374`) und wesentlicher Änderung ab dem 9. 12. 2026 (`art2_1_art21_altprodukt_updates_uebergang`).

---

<a id="eu-bef-154"></a>
### EU-BEF-154 — Auslassung von Kapitel XI (Sanktionen Art. 44) in Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR

- **Rechtsakt / CELEX:** Produktsicherheits-VO / GPSR (`02023R0988-20260529`)
- **Normstelle:** Art. 2 Abs. 1 UAbs. 3 Buchst. b i.V.m. Art. 19–22, 35–39, 43–52
- **Fassung / Stand:** Konsolidierte Fassung 29. 5. 2026 (`02023R0988-20260529`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/GPSR/GeltungUndSicherheit.lean` (`theorem kapitelXI_harmonisierte_lesartendivergenz`)
- **Externe Belege:** VO (EU) 2023/988 (ELI `http://data.europa.eu/eli/reg/2023/988/oj`); VO (EU) 2024/2748; Art. 4 Abs. 3 EUV und EuGH Rs. 68/88 (*Kommission/Griechenland*, wirksame, verhältnismäßige und abschreckende Sanktionen).
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR gilt für Produkte, die Harmonisierungsrechtsvorschriften der Union im Sinne von Art. 3 Nr. 27 unterliegen: Diese „sind von Kapitel IIa, Kapitel III Abschnitt 1, den Kapiteln V und VII und den Kapiteln IX bis XI ausgenommen.“ Damit nimmt der Wortlaut neben den Pflichtkapiteln III Abschn. 1, V, VII, IX und X auch **Kapitel XI (Schlussbestimmungen, Art. 43–52)** vollständig aus — einschließlich der Sanktionspflicht der Mitgliedstaaten in Art. 44 sowie der Anhang-I-Änderungen (Art. 49) und Schluss-/Inkrafttretensnormen (Art. 52) —, obwohl Kapitel IV (Art. 19–22, u. a. Fernabsatz- und Online-Marktplatzpflichten), Kapitel VI (Safety-Gate-Portal) und Kapitel VIII (Art. 35–39, Rückrufanzeigen und Abhilfemaßnahmen) für harmonisierte Produkte mit Rest- oder ungedeckten Risiken anwendbar bleiben (`kapitelXI_harmonisierte_lesartendivergenz`).
- **Wirkung & Begründung (AK-2):** Normtextüberschießende Verweisungskollision (`K`) zwischen Kapitelausnahme und fortgeltenden Pflichtenkapiteln IV/VI/VIII. Bewertung als `W2` (nicht `W3`): Keine sanktionsfreie Privatisierung von Schutzlücken, da sektorspezifische Sanktionen und das Unionsprimärrecht eingreifen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erstens stehen Änderungs- und Übergangsbestimmungen (Art. 49, Art. 52) selbst in Kapitel XI, was bereits eine teleologische Reduktion erzwingt (`.teleologischKapitelXIAnwendbar` als akzessorische Geltung von Kapitel XI, solange mindestens ein materielles Pflichtenkapitel wie Kapitel IV, VI oder VIII eingreift). Zweitens verpflichtet das Loyalitäts- und Effektivitätsgebot aus Art. 4 Abs. 3 EUV (EuGH Rs. 68/88 *Kommission/Griechenland*) die Mitgliedstaaten auch ohne ausdrücklichen Buchstabenverweis auf Art. 44 zur Sanktionierung von Verstößen gegen die fortgeltenden Art. 19–22 und 35–39.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `kapitelXI_harmonisierte_lesartendivergenz` stellt beide Lesarten (`LesartArt2Soweit.strengerWortlaut` vs. `.teleologischKapitelXIAnwendbar`) formal gegenüber und beweist zugleich, dass Kapitel XI bei vollständiger Verdrängung aller materiellen Kapitel auch teleologisch nicht greift (`.nein`).

---

<a id="eu-bef-155"></a>
### EU-BEF-155 — Art. 11 CRA reaktiviert GPSR-Kapitel für CRA-Produkte, übersieht aber Kapitel IIa (Notfallverfahren Art. 8a–8c)

- **Rechtsakt / CELEX:** Produktsicherheits-VO / GPSR (`02023R0988-20260529`) & Cyber Resilience Act (`02024R2847-20241120`)
- **Normstelle:** Art. 11 CRA i.V.m. Art. 2 Abs. 1 UAbs. 3 Buchst. b und Art. 8a–8c GPSR
- **Fassung / Stand:** GPSR konsolidiert 29. 5. 2026 (`02023R0988-20260529`) & CRA konsolidiert 20. 11. 2024 (`02024R2847-20241120`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/GPSR/GeltungUndSicherheit.lean` (`theorem cross_act_cra_art11_reaktivierung_und_kapitelIIa_luecke`)
- **Externe Belege:** VO (EU) 2024/2748 (IMERA-Omnibusverordnung, erlassen am 9. 10. 2024, ABl. L vom 8. 11. 2024 — fügte Art. 8a–8c / Kapitel IIa ab 29. 5. 2026 in die GPSR ein und ergänzte „Kapitel IIa“ in Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR); VO (EU) 2024/2847 (CRA, erlassen am 23. 10. 2024, ABl. L vom 20. 11. 2024); VO (EU) 2024/2747 (IMERA).
- **Sachverhalt & Auslösefall (AK-3):** Art. 11 CRA bestimmt zur allgemeinen Produktsicherheit („Abweichend von Artikel 2 Absatz 1 Unterabsatz 3 Buchstabe b der Verordnung (EU) 2023/988 finden Kapitel III Abschnitt 1, Kapitel V und VII sowie die Kapitel IX bis XI der genannten Verordnung Anwendung auf Produkte mit digitalen Elementen in Bezug auf Aspekte und Risiken oder Risikokategorien, die nicht unter die vorliegende Verordnung fallen“). Da die IMERA-Omnibusverordnung (EU) 2024/2748 bereits am 9. 10. 2024 erlassen (ABl. L vom 8. 11. 2024; Kapitel IIa anwendbar ab 29. 5. 2026), der CRA zwei Wochen später am 23. 10. 2024 (ABl. L vom 20. 11. 2024) erlassen wurde, bilden beide Kataloge die Fassung *vor* bzw. *nach* Einfügung von Kapitel IIa ab: Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR nimmt seitdem „Kapitel IIa, Kapitel III Abschnitt 1, den Kapiteln V und VII und den Kapiteln IX bis XI“ aus, während Art. 11 CRA nur Kapitel III Abschn. 1, V, VII und IX–XI reaktiviert und **Kapitel IIa (Art. 8a–8c Notfallverfahren)** nicht mit aufnimmt (`cross_act_cra_art11_reaktivierung_und_kapitelIIa_luecke`).
- **Wirkung & Begründung (AK-2):** Normtext-Koordinationskollision aus parallelen Gesetzgebungsverfahren (`K`), Bewertung `W2`: Das Notfallverfahren für krisenrelevante Waren (Art. 8a–8c) hängt ohnehin von der Aktivierung des Binnenmarkt-Notfallmodus nach Art. 18 und Durchführungsrechtsakten nach Art. 28 VO (EU) 2024/2747 ab, sodass keine von Normadressaten ausnutzbare Schutzlücke im Normalbetrieb entsteht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unmittelbare Maßnahmen bei ernstem Risiko nach Kapitel VII Art. 28 GPSR werden durch Art. 11 CRA reaktiviert; im aktivierten Krisenfall greift zudem die IMERA-Verordnung (EU) 2024/2747 unmittelbar und sektorspezifische Notfallvorschriften des CRA/der jeweiligen Harmonisierungsakte bleiben anwendbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `cross_act_cra_art11_reaktivierung_und_kapitelIIa_luecke` verknüpft direkt `EuLawLean.CRA.faelltInAnwendungsbereich` mit `kapitelAnwendbarMitArt11CRA` und beweist die Reaktivierung von Kapitel III Abschn. 1 und XI (`.ja`) bei gleichzeitiger Nichterfassung von `.kapitelIIa` (`.nein`).

---

<a id="eu-bef-156"></a>
### EU-BEF-156 — Keine KMU-Ausnahme in Art. 22 GPSR trotz Anknüpfung an DSA Art. 23, 30 und 31

- **Rechtsakt / CELEX:** Produktsicherheits-VO / GPSR (`02023R0988-20260529`) & DSA (`32022R2065`)
- **Normstelle:** Art. 22 Abs. 7, 9, 10 Buchst. b, 11 GPSR i.V.m. Art. 19, 23, 29–31 DSA
- **Fassung / Stand:** GPSR konsolidiert 29. 5. 2026 (`02023R0988-20260529`) & DSA ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/GPSR/AkteureUndMarktplaetze.lean` (`theorem cross_act_gpsr_art22_vs_dsa_kmu_asymmetrie`)
- **Externe Belege:** VO (EU) 2023/988 ErwG 53–55; Empfehlung 2003/361/EG (KMU-Definition); Art. 19 und Art. 29 DSA (Freistellung von Kleinst- und Kleinunternehmen von Kapitel III Abschnitt 3 und Abschnitt 4 DSA).
- **Sachverhalt & Auslösefall (AK-3):** Während Art. 19 und Art. 29 DSA Kleinst- und Kleinunternehmen (sofern keine VLOPs) von Art. 23, 30, 31 und 32 DSA vollständig freistellen (`EuLawLean.DSA.erfasst ... = false`), enthält Art. 22 GPSR keine KMU-Ausnahme. Dabei knüpfen Abs. 7 („Um hinsichtlich der Produktsicherheit Artikel 31 Absatz 3 der Verordnung (EU) 2022/2065 nachzukommen, verwenden Anbieter von Online-Marktplätzen mindestens das Safety-Gate-Portal.“), Abs. 9 („Um den Anforderungen des Artikels 31 Absätze 1 und 2 der Verordnung (EU) 2022/2065 hinsichtlich Informationen über die Produktsicherheit nachzukommen“), Abs. 10 Buchst. b (Art. 30 DSA) und Abs. 11 (Art. 23 DSA) ausdrücklich an DSA-Normen an (`cross_act_gpsr_art22_vs_dsa_kmu_asymmetrie`).
- **Wirkung & Begründung (AK-2):** Normzweck- und Regelungsasymmetrie zwischen bereichsspezifischer Produktsicherheit und allgemeinem Plattformrecht (`U`), eingestuft als `W2`: Bei den akzessorisch formulierten Absätzen 7, 9, 10 Buchst. b und 11 divergieren eine eigenständige GPSR-Verpflichtung aller Marktplätze (`.eigenstaendigeGpsrPflichtAuchFuerKMU`) und eine bloß konkretisierende Ausfüllung der DSA-Pflicht (`.akzessorischZurDsaPflicht`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eigenständige GPSR-Marktplatzpflichten ohne DSA-Bezug (Kontaktstellen/Safety-Gate-Registrierung Abs. 1–2, 2-Arbeitstage-Anordnungen Abs. 4, 3-Arbeitstage-Meldungsbearbeitung Abs. 8, Kooperation Abs. 12) binden KMU-Marktplätze unzweifelhaft in beiden Lesarten; zudem bleibt Art. 22 GPSR als sektorspezifisches Produktsicherheitsrecht gemäß Art. 2 Abs. 4 Buchst. f DSA ausdrücklich unberührt, was gegen eine pauschale Übernahme der DSA-KMU-Freistellung spricht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `cross_act_gpsr_art22_vs_dsa_kmu_asymmetrie` beweist anhand von `EuLawLean.DSA.erfasst` und `marktplatzPflichtArt22Gilt` exakt den Geltungsgegensatz bei eigenständigen GPSR-Pflichten (`true`/`true`) und die Lesartendivergenz bei Abs. 9 und Abs. 11 (`true` vs. `false`).

---

<a id="eu-bef-157"></a>
### EU-BEF-157 — Syntaktische Verschiebung in Art. 13 Abs. 2 DE („Auswirkung auf die Sicherheit“) zwischen Teil- und Gesamtprodukthaftung

- **Rechtsakt / CELEX:** Produktsicherheits-VO / GPSR (`02023R0988-20260529`, `32023R0988`)
- **Normstelle:** Art. 13 Abs. 2–3, ErwG 35
- **Fassung / Stand:** Konsolidierte Fassung 29. 5. 2026 (`02023R0988-20260529`) und Erstfassung ABl. L 135/1 (`32023R0988` für ErwG 35), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R0988-20260529.txt` (Art. 13 Abs. 2–3) und `sources/extracts/32023R0988.txt` (ErwG 35)
- **Externe Belege:** Englische Fassung Art. 13(2) GPSR (*»for the part of the product affected by the modification or for the entire product if the substantial modification has an impact on its safety«*); französische Fassung (*»pour la partie du produit concernée par la modification ou pour l'ensemble du produit si la modification substantielle a un impact sur sa sécurité«*).
- **Sachverhalt & Auslösefall (AK-3):** Art. 13 Abs. 2 DE lautet: „Wenn eine natürliche oder juristische Person, bei der es sich nicht um den Hersteller handelt, das Produkt wesentlich verändert, gilt sie, sofern sich die wesentliche Änderung auf die Sicherheit des Produkts auswirkt, für die Zwecke dieser Verordnung als Hersteller und unterliegt für den von der Änderung betroffenen Teil des Produkts oder für das gesamte Produkt den Pflichten des Herstellers nach Artikel 9.“ Da jede *wesentliche* Änderung nach Art. 13 Abs. 3 DE definitionsgemäß bereits voraussetzt, „wenn sie sich auf die Sicherheit des Produkts auswirkt“, ist der vorangestellte „sofern“-Nebensatz im Deutschen redundant und hinterlässt im Nachsatz „für den von der Änderung betroffenen Teil des Produkts oder für das gesamte Produkt“ kein tatbestandliches Abgrenzungskriterium mehr — anders als die englische und französische Fassung, in denen der Bedingungssatz die **Gesamtprodukt-Alternative** (*»for the entire product if the substantial modification has an impact on its safety«*) steuert.
- **Wirkung & Begründung (AK-2):** Syntaktische Übersetzungs- und Strukturverschiebung mit Auslegungsrisiko über die Reichweite der Herstellerpflichten (`S` | `W2`), weil ohne Heranziehung von ErwG 35 und EN/FR unklar bliebe, wann die Pflichten auf den geänderten Teil begrenzbar sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erwägungsgrund 35 Satz 4 GPSR löst die Abgrenzung unionsrechtskonform auf: „Diese Anforderung sollte nur für den veränderten Teil des Produkts gelten, sofern sich die Änderung nicht auf das Produkt als Ganzes auswirkt.“ Zudem weist ErwG 35 Satz 6 ausdrücklich die Nachweislast dafür, dass keine Auswirkung auf das Gesamtprodukt vorliegt, der ändernden Person zu („Es sollte der Person, die die wesentliche Änderung vornimmt, obliegen, nachzuweisen, dass die Änderung keine Auswirkungen auf das Produkt als Ganzes hat.“).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) aus den lokalen Extrakten; `EuLawLean/GPSR/AkteureUndMarktplaetze.lean` folgt im Modell ausdrücklich der Auflösung über ErwG 35 (`auswirkungAufGesamtprodukt`) und beweist dies im Cross-Act-Vergleich zu Art. 21 CRA (`cross_act_wesentliche_aenderung_gpsr_cra_pld`).

---

<a id="eu-bef-158"></a>
### EU-BEF-158 — Sofortige Rückruferstattung ohne Gewährleistungshierarchie (Art. 37 GPSR vs. RL 2019/771) und ErwG-90-Doppelabhilfesperre

- **Rechtsakt / CELEX:** Produktsicherheits-VO / GPSR (`02023R0988-20260529`, `32023R0988`) & Warenkauf-RL (`02019L0771-20260731`)
- **Normstelle:** Art. 37 Abs. 1–2, ErwG 88, 90 GPSR i.V.m. Art. 10, 13 RL (EU) 2019/771
- **Fassung / Stand:** GPSR konsolidiert 29. 5. 2026 (`02023R0988-20260529`, ErwG 88/90 `32023R0988`) & WKRL konsolidiert ab 31. 7. 2026 (`02019L0771-20260731`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/GPSR/RueckrufUndRechtsbehelfe.lean` (`theorem cross_act_gpsr_art37_vs_warenkauf_art10_13`)
- **Externe Belege:** RL (EU) 2019/770 Art. 16 Abs. 1 (Erstattung bei körperlichen Datenträgern, vgl. ErwG 91 GPSR); Art. 2 Abs. 4 GPSR (Verbraucherschutzrecht bleibt unberührt).
- **Sachverhalt & Auslösefall (AK-3):** Während Art. 13 Warenkauf-RL dem Verbraucher die Vertragsbeendigung erst nach erfolgloser Nachbesserung/Ersatzlieferung eröffnet (`EuLawLean.Warenkauf.anspruchVertragsbeendigungArt13Abs4Und5 = .nein`), bietet Art. 37 Abs. 2 GPSR bei einem Produktsicherheitsrückruf („bietet der Wirtschaftsakteur dem Verbraucher die Wahl zwischen mindestens zwei der folgenden Abhilfemaßnahmen“) Reparatur, Ersatz oder angemessene Erstattung regelmäßig zur freien Sofortwahl ohne vorgelagerte Nacherfüllungsstufe und ohne die 24-Monats-Gewährleistungsfrist des Art. 10 Abs. 1 WKRL. Zugleich steht das Verbot der Doppelabhilfe für dasselbe Sicherheitsproblem nur in Erwägungsgrund 90 Satz 2 („Auch haben Verbraucher, wenn sie ihr Recht auf Abhilfe gemäß der Richtlinie (EU) 2019/770 oder der Richtlinie (EU) 2019/771 geltend machen, keinen Anspruch auf Abhilfe gemäß dieser Verordnung wegen desselben Sicherheitsproblems.“), nicht jedoch als ausdrücklicher Ausschlusstatbestand im operativen Art. 37 Abs. 1 („Unbeschadet der Richtlinien (EU) 2019/770 und (EU) 2019/771“; `cross_act_gpsr_art37_vs_warenkauf_art10_13`).
- **Wirkung & Begründung (AK-2):** Systematische Rechtsspur-Divergenz (`U`, `W2`): Der Wortlaut „Unbeschadet“ in Art. 37 Abs. 1 steht in Spannung zur in ErwG 90 Satz 2 angelegten Doppelabhilfesperre bei Überschneidung von Produktsicherheitsmangel und vertraglicher Vertragswidrigkeit.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Entkopplung zweier Schutzregime: ErwG 90 Satz 2 verhindert doppelte Abhilfe wegen *desselben* Sicherheitsproblems, stellt im Satz 3 aber ausdrücklich klar, dass der Verkäufer bei *anderen* Vertragswidrigkeiten derselben Ware haftbar bleibt; zudem greift zugunsten des Rückrufverantwortlichen nach Art. 37 Abs. 2 UAbs. 2 eine Unmöglichkeits- und Unverhältnismäßigkeitsausnahme, sodass unter bestimmten Umständen nur eine Abhilfemaßnahme angeboten werden muss.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `cross_act_gpsr_art37_vs_warenkauf_art10_13` kontrastiert unmittelbar die Warenkauf-RL-Funktionen mit Art. 37 GPSR und trennt die beiden Doppelabhilfe-Lesarten (`erwg90KeinDoppelanspruchFuerSelbesRisiko` vs. `wortlautUnbeschadetOhneSperre`); die Zeitunabhängigkeitsprüfung nach Monat 30/120 ist lediglich eine strukturelle Gegenüberstellung zu Art. 10 Abs. 1 WKRL.

---

<a id="eu-bef-159"></a>
### EU-BEF-159 — One-Leg-Ausnahmen in Art. 2 Abs. 4 kappen Erstattungsrecht (Art. 76–77) und Ausführungshaftung (Art. 89) für den Unionsbestandteil

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 2 Abs. 4 i.V.m. Art. 76–77 und Art. 89
- **Fassung / Stand:** Konsolidierte Fassung 17. 1. 2025 (`02015L2366-20250117`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PSD2/GeltungUndZugang.lean` (`theorem art2_one_leg_ausnahmen`), `EuLawLean/PSD2/AutorisierungUndHaftung.lean` (`theorem art76_77_lastschrift_fristen_und_one_leg`)
- **Externe Belege:** Art. 1 Abs. 1 VO (EU) Nr. 260/2012 (SEPA-VO setzt ZDL beider Parteien in der Union voraus); Art. 1 Abs. 1 VO (EU) 2015/751 (IFReg); Art. 62 Abs. 3 Satz 2 und Abs. 5 PSD2 (`02015L2366-20250117`); Art. 19 RL 2011/83/EU (`02011L0083-20260927`); Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Sachverhalt & Auslösefall (AK-3):** Ist bei einem Zahlungsvorgang lediglich einer der beteiligten Zahlungsdienstleister in der Union ansässig (One-Leg-Vorgang), gilt die PSD2 nach Art. 2 Abs. 4 zwar „für die Bestandteile der Zahlungsvorgänge, die in der Union getätigt werden“, doch nimmt Art. 2 Abs. 4 ausdrücklich „mit Ausnahme des Artikels 62 Absätze 2 und 4 und der Artikel 76, 77 und 81, des Artikels 83 Absatz 1 und der Artikel 89 und 92“ wichtige Haftungs- und Schutzregeln aus.Während die Ausklammerung von Art. 62 Abs. 4 (Surcharging-Verbot für IFReg Kap. II / SEPA) rein deklaratorisch wirkt — weil beide Verordnungen ohnehin Zwei-Bein-EU-Sachverhalte voraussetzen —, streicht Art. 2 Abs. 4 materiell sowohl die objektive Ausführungshaftung nach **Art. 89** als auch das **8-Wochen-/10-Geschäftstage-Erstattungsrecht nach Art. 76–77** bei nicht der SEPA-VO unterfallenden vom Zahlungsempfänger ausgelösten Zahlungsvorgängen im Drittlandsverkehr (etwa Drittlands-Kartenabbuchungen ohne vorher feststehenden Endbetrag, `art2_one_leg_ausnahmen`, `art76_77_lastschrift_fristen_und_one_leg`).
- **Wirkung & Begründung (AK-2):** Bewusste territoriale Schutzgrenze des Unionsgesetzgebers bei grenzüberschreitenden Drittlandszahlungen (`L` | `W2`): Der unionsansässige Zahler verliert das verschuldensunabhängige Erstattungs- und Ausführungsregime für den EU-Streckenabschnitt, kann die Auslösung aber nicht einseitig durch vertragliche Umgehung steuern.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unberührt bleiben die Autorisierungs- und Soforterstattungsvorschriften (Art. 64, 73–74 für *unautorisierte* Zahlungsvorgänge) sowie im Entgeltrecht die Direktkostendeckelung nach Art. 62 Abs. 3 Satz 2, nationale Surcharging-Verbotsoptionen nach Art. 62 Abs. 5 und Art. 19 Verbraucherrechte-RL (`cross_act_surcharging_psd2_geoblocking_vrrl`); daneben bleibt nationales Zivil- und Vertragsrecht außerhalb der PSD2-Vollharmonisierung (Art. 107 Abs. 1 „Unbeschadet des Artikels 2“) anwendbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell schließt inkohärente One-Leg-Eingaben mit SEPA- oder IFReg-Kap.-II-Bindung ausdrücklich über `istKoharenteSurchargingKonstellation` als `.offen` aus und beweist den realen Ausschluss gezielt für Nicht-SEPA-Vorgänge unter `.oneLegArt2Abs4` (`.nein` vs. `.ja` unter `.vollArt2Abs2` und `.drittwaehrungTwoLegArt2Abs3`).

---

<a id="eu-bef-160"></a>
### EU-BEF-160 — Vollständige Zahler-Haftungsfreiheit bei fehlender SCA trotz Vorsatz/grober Fahrlässigkeit (Art. 74 Abs. 2) & strikte Soforterstattung (Art. 73 Abs. 1)

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 73 Abs. 1 i.V.m. Art. 74 Abs. 1–2
- **Fassung / Stand:** Konsolidierte Fassung 17. 1. 2025 (`02015L2366-20250117`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PSD2/AutorisierungUndHaftung.lean` (`theorem art74_2_keine_sca_null_haftung_trotz_grober_fahrlaessigkeit_oder_vorsatz`, `theorem art73_erstattung_frist_wertstellung_und_behoerdenmitteilung`)
- **Externe Belege:** EuGH Rs. C-70/25 (*Tukowiecka*, Urteil vom 15. 10. 2026, CELEX `62025CJ0070`, Tenor und Rn. 33 — *refund first, argue later* unter Art. 73 Abs. 1 PSD2); Art. 97 PSD2 i.V.m. DelVO (EU) 2018/389 (RTS zu SCA & Ausnahmen); Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Sachverhalt & Auslösefall (AK-3):** Art. 74 Abs. 2 Satz 1 durchbricht die unbegrenzte Zahlerhaftung nach Art. 74 Abs. 1 UAbs. 3 gezielt als Anreiznorm zugunsten starker Kundenauthentifizierung (SCA): „Verlangt der Zahlungsdienstleister des Zahlers keine starke Kundenauthentifizierung, so trägt der Zahler einen finanziellen Verlust nur, wenn der Zahler in betrügerischer Absicht gehandelt hat.“ Damit entfällt jede Zahlerhaftung (`0` Cent) selbst bei *vorsätzlicher* oder *grob fahrlässiger* Verletzung der Sorgfaltspflichten aus Art. 69, solange kein eigener Betrug des Zahlers vorliegt (`art74_2_keine_sca_null_haftung_trotz_grober_fahrlaessigkeit_oder_vorsatz`). Flankiert wird dies prozessual durch Art. 73 Abs. 1: Bei einem nicht autorisierten Zahlungsvorgang muss der ZDL unverzüglich bis spätestens Ende des folgenden Geschäftstags erstatten, „es sei denn, er hat berechtigte Gründe für den Verdacht, dass Betrug vorliegt, und teilt der zuständigen nationalen Behörde diese Gründe schriftlich mit.“ Wie der EuGH in *Tukowiecka* (C-70/25) klargestellt hat, darf der ZDL die Soforterstattung nach Art. 73 Abs. 1 nicht unter Berufung auf angeblich grobe Fahrlässigkeit nach Art. 74 Abs. 1 verweigern (`art73_erstattung_frist_wertstellung_und_behoerdenmitteilung`).
- **Wirkung & Begründung (AK-2):** Bewusste Sanktions- und Risikoverteilungsasymmetrie zulasten des auf SCA verzichtenden ZDL (`K` | `W2`): Der ZDL trägt das volle Insolvenz- und Durchsetzungsrisiko des vorläufigen Erstattungsanspruchs sowie — mangels Betrug des Zahlers — selbst vorsätzliche Sorgfaltsverstöße ohne SCA.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Sicherheitsarchitektur der PSD2 zugunsten zweistufiger Authentifizierung: (1) Handelt der Zahler selbst in betrügerischer Absicht, greift weder Art. 74 Abs. 2 (unbegrenzte Haftung) noch — bei schriftlicher Behördenmitteilung — die sofortige Erstattungspflicht nach Art. 73 Abs. 1; (2) lehnt der Zahlungsempfänger oder dessen Acquirer die SCA ab, gewährt Art. 74 Abs. 2 Satz 2 dem ZDL des Zahlers vollen Schadensersatzregress; (3) nach erfolgter Soforterstattung unter Art. 73 Abs. 1 bleibt bei tatsächlich eingehaltener SCA der nachträgliche Regress gegen den grob fahrlässigen Zahler nach Art. 74 Abs. 1 unberührt (C-70/25 *Tukowiecka*).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorempaar beweist exakt einerseits `berechneZahlerHaftungArt74 = 0` für fehlende SCA bei vorsätzlicher/grob fahrlässiger Pflichtverletzung ohne Betrug und andererseits die Trennung zwischen Soforterstattung nach Art. 73 Abs. 1 (nur ausgeschlossen bei begründetem Betrugsverdacht + schriftlicher Behördenmeldung) und nachgelagerter Haftungszuweisung nach Art. 74.

---

<a id="eu-bef-161"></a>
### EU-BEF-161 — Post-DORA-Kundenbenachrichtigungsasymmetrie ab 17. 1. 2025 (potenzielle Auswirkung in PSD2 vs. tatsächliche Auswirkung in DORA Art. 19 Abs. 3)

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`) & DORA (`02022R2554-20221227`)
- **Normstelle:** Art. 96 Abs. 1 UAbs. 2 und Abs. 7 PSD2 i.V.m. Art. 19 Abs. 3 UAbs. 1 DORA
- **Fassung / Stand:** PSD2 konsolidiert 17. 1. 2025 (`02015L2366-20250117`) & DORA konsolidiert 27. 12. 2022 (`02022R2554-20221227`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PSD2/SicherheitUndDurchsetzung.lean` (`theorem cross_act_dora_uebergang_20250117_und_kundenbenachrichtigung`, `theorem art96_6_betrugsstatistik_fuer_alle_zdl_unabhaengig_von_dora`)
- **Externe Belege:** RL (EU) 2022/2556 (DORA-Änderungsrichtlinie, die Art. 96 Abs. 7 PSD2 ab 17. 1. 2025 eingefügt hat); Art. 2 Abs. 3 Buchst. f DORA (Postscheckämter von DORA ausgenommen).
- **Sachverhalt & Auslösefall (AK-3):** Ab dem 17. 1. 2025 klammert der durch RL (EU) 2022/2556 eingefügte Art. 96 Abs. 7 PSD2 Kredit-, Zahlungs-, E-Geld- und Kontoinformationsinstitute aus Art. 96 Abs. 1–5 PSD2 aus und verweist sie für die Vorfallmeldung in Kapitel III DORA (während nur Art. 96 Abs. 6 — jährliche Betrugsstatistiken — weiter für alle ZDL gilt). Zugleich bleiben Postscheckämter (nach Art. 2 Abs. 3 Buchst. f DORA ausgenommen), Zentralbanken und Gebietskörperschaften unter Art. 96 Abs. 1–5 PSD2. Damit divergieren die Schwellen der Kundenbenachrichtigung bei potenziell schädlichen Vorfällen: Art. 96 Abs. 1 UAbs. 2 PSD2 verpflichtet bereits, „Wenn sich der Vorfall auf die finanziellen Interessen seiner Zahlungsdienstnutzer auswirkt oder auswirken könnte“, während Art. 19 Abs. 3 UAbs. 1 DORA („Wenn ein schwerwiegender IKT-bezogener Vorfall auftritt und Auswirkungen auf die finanziellen Interessen von Kunden hat“) eine tatsächliche Auswirkung voraussetzt und für erhebliche Cyberbedrohungen nach UAbs. 2 lediglich „gegebenenfalls“ greift (`cross_act_dora_uebergang_20250117_und_kundenbenachrichtigung`).
- **Wirkung & Begründung (AK-2):** Sektorspezifische Regimekollision ab DORA-Geltungsbeginn (`K` | `W2`): Postscheckämter unterliegen bei bloß *möglicher* Auswirkung auf finanzielle Nutzerinteressen strengerer Sofortbenachrichtigung als Kredit- und Zahlungsinstitute unter Art. 19 Abs. 3 UAbs. 1 DORA.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Harmonisierung des Finanz-IKT-Meldewesens durch RL (EU) 2022/2556; bei erheblichen Cyberbedrohungen ergänzt Art. 19 Abs. 3 UAbs. 2 DORA eine Warnmöglichkeit („gegebenenfalls“), und die Behördenmeldung bleibt für Finanzunternehmen über Art. 19 Abs. 1 und Abs. 4 DORA lückenlos gewährleistet (`EuLawLean/DORA/RisikoUndVorfallmeldung.lean`). Zudem belässt Art. 96 Abs. 6 PSD2 die jährliche Betrugsstatistik ausdrücklich bei *allen* ZDL (`art96_6_betrugsstatistik_fuer_alle_zdl_unabhaengig_von_dora`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `cross_act_dora_uebergang_20250117_und_kundenbenachrichtigung` beweist direkt gegen `EuLawLean.DORA.doraVorfallRegimeAnwendbar` exakt die Stichtagskante `20250116` vs. `20250117` und die Gegenläufigkeit bei bloß potenzieller Kundenauswirkung (Postscheckamt `.ja` vs. Zahlungsinstitut unter DORA Art. 19 Abs. 3 UAbs. 1 `.nein` bzw. bei erheblicher Cyberbedrohung `.gegebenenfalls`).

---

<a id="eu-bef-162"></a>
### EU-BEF-162 — Auslegungskonflikt zwischen „ausdrücklicher Zustimmung“ nach Art. 94 Abs. 2 PSD2 und DSGVO-Vertrags-/Einwilligungsbegriff (EDSA-Leitlinien 06/2020)

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`) & DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 94 Abs. 1–2 PSD2 i.V.m. Art. 6 Abs. 1 Buchst. a–b und Art. 7 DSGVO
- **Fassung / Stand:** PSD2 konsolidiert 17. 1. 2025 (`02015L2366-20250117`) & DSGVO konsolidiert 4. 5. 2016 (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PSD2/SicherheitUndDurchsetzung.lean` (`theorem cross_act_art94_psd2_vs_dsgvo`)
- **Externe Belege:** EDSA (EDPB), Guidelines 06/2020 on the interplay of the Second Payment Services Directive and the GDPR (angenommen am 15. 12. 2020 — Einordnung von Art. 94 Abs. 2 PSD2 als *vertragliche* Zusatzeinwilligung im Rahmen von Art. 6 Abs. 1 Buchst. b DSGVO statt jederzeit frei widerruflicher DSGVO-Einwilligung nach Art. 6 Abs. 1 Buchst. a / Art. 7 DSGVO); ErwG 89 PSD2 (`32015L2366`); Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Sachverhalt & Auslösefall (AK-3):** Art. 94 Abs. 1 Satz 2 PSD2 bindet jede Datenverarbeitung unter der PSD2 (auch die Betrugsbekämpfung nach Abs. 1 Satz 1) an das allgemeine Datenschutzrecht (DSGVO nach Umleitung aus Art. 94 Abs. 2 DSGVO). Gleichzeitig bestimmt Art. 94 Abs. 2 PSD2: „Zahlungsdienstleister dürfen die für das Erbringen ihrer Zahlungsdienste notwendigen personenbezogenen Daten nur mit der ausdrücklichen Zustimmung des Zahlungsdienstnutzers abrufen, verarbeiten und speichern.“ Versteht man diese „ausdrückliche Zustimmung“ (EN *»explicit consent«*) als vollwertige DSGVO-Einwilligung im Sinne von Art. 6 Abs. 1 Buchst. a i.V.m. Art. 7 DSGVO (`.alsDsgvoEinwilligungNachArt7`), müssten deren strenge Freiwilligkeits- und Widerrufsbedingungen vorliegen (mit Kopplungsverbot bei Erforderlichkeit für die Vertragserfüllung); deutet man sie mit den EDSA-Leitlinien 06/2020 als spezifische PSD2-Vertragserklärungsanforderung neben Art. 6 Abs. 1 Buchst. b DSGVO (`.alsVertraglichePsd2Zustimmung`), genügt eine wirksame vertragliche ausdrückliche Zustimmung ohne eigenständige DSGVO-Einwilligung nach Art. 7 (`cross_act_art94_psd2_vs_dsgvo`).
- **Wirkung & Begründung (AK-2):** Normtext- und Terminologiekollision an der Schnittstelle zweier Vollregulierungen (`U` | `W2`): Je nach Auslegung führen identische Zahlungsdienstverträge ohne separate Art.-7-DSGVO-Einwilligung zu Zulässigkeit (`.ja`) oder Unzulässigkeit (`.nein`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unabhängig von Abs. 2 stellt das Modell für die Betrugsprävention nach Art. 94 Abs. 1 klar, dass Art. 94 Abs. 1 PSD2 für sich allein keinen Freibrief bildet, sondern stets das Vorliegen einer DSGVO-Rechtsgrundlage nach Art. 6 Abs. 1 voraussetzt (`dsgvoRechtsgrundlageArt6FuerAbs1` liefert `none → .offen`, `some false → .nein`, `some true → .ja` unter beiden Lesarten). Zudem begrenzt Art. 94 Abs. 2 die Zulässigkeit ausdrücklich auf für die Erbringung der Zahlungsdienste *notwendige* Daten („silent party data“ außerhalb der Vertragsnotwendigkeit fällt ggf. auf Art. 6 Abs. 1 Buchst. f DSGVO).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `cross_act_art94_psd2_vs_dsgvo` beweist sowohl die vollständige Dreiwertigkeit der DSGVO-Bindung in Art. 94 Abs. 1 (`none → .offen`, `some false → .nein`, `some true → .ja`) als auch die exakte Lesartendivergenz in Art. 94 Abs. 2 zwischen `.alsDsgvoEinwilligungNachArt7` und `.alsVertraglichePsd2Zustimmung`.

---

<a id="eu-bef-163"></a>
### EU-BEF-163 — Handelsagentenausnahme in Art. 3 Buchst. b („nur im Namen“ einer Seite) vs. ErwG 11 Satz 6 (zweiseitige Plattform ohne Geldverfügung)

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`, `32015L2366`)
- **Normstelle:** Art. 3 Buchst. b i.V.m. ErwG 11
- **Fassung / Stand:** Konsolidierte Fassung 17. 1. 2025 (`02015L2366-20250117`) und Erstfassung ABl. L 337/35 (`32015L2366` für ErwG 11), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PSD2/GeltungUndZugang.lean` (`theorem art3_b_handelsagent_vs_erwg11_divergenz`)
- **Externe Belege:** EBA-Leitlinien / Stellungnahmen zum Anwendungsbereich der PSD2-Handelsagentenausnahme (Abgrenzung zu RL 86/653/EWG); Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Buchst. b nimmt Zahlungsvorgänge über einen Handelsagenten nur dann von der PSD2 aus, wenn dieser befugt ist, „den Verkauf oder Kauf von Waren oder Dienstleistungen nur im Namen des Zahlers oder nur im Namen des Zahlungsempfängers auszuhandeln oder abzuschließen“. Im Gegensatz zu diesem streng einseitigen Wortlaut bestimmt **Erwägungsgrund 11 Satz 6** (`32015L2366`) für E-Commerce-Marktplätze und zweiseitige Plattformen: „Sind Agenten im Namen sowohl des Zahlers als auch des Zahlungsempfängers tätig (wie etwa bestimmte Plattformen des elektronischen Geschäftsverkehrs), sollte die Ausnahme für sie nur dann gelten, wenn sie zu keinem Zeitpunkt im Besitz von Kundengeldern sind oder diese kontrollieren.“ Handelt eine E-Commerce-Plattform für beide Seiten, kommt aber zu keinem Zeitpunkt in den Besitz von Kundengeldern und kontrolliert sie nicht (`.fuerBeideOhneGeldverfuegung`), greift die Ausnahme unter der Wortlautlesart `.wortlautArt3bNurEineSeite` nicht (`false`), wohl aber unter der ErwG-11-Lesart `.erwg11BeideOhneGeldverfuegung` (`true`, `art3_b_handelsagent_vs_erwg11_divergenz`).
- **Wirkung & Begründung (AK-2):** Spannung zwischen restriktiv gefasstem operativem Artikelwortlaut und erweiterndem Erwägungsgrund (`U` | `W2`), mit erheblicher praktischer Bedeutung für das Erfordernis einer Zahlungsinstitutslizenz bei zweiseitigen Plattformen (sofern kein reiner technischer Dienstleister ohne Besitz nach Art. 3 Buchst. j vorliegt).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erwägungsgrund 11 Satz 5 und Satz 6 bilden die zentrale teleologische Rechtfertigung für die gegenüber der PSD1 verschärfte Neufassung des Art. 3 Buchst. b; allerdings genießen Erwägungsgründe nach ständiger EuGH-Rechtsprechung keinen Vorrang gegen einen eindeutigen entgegenstehenden Wortlaut des operativen Artikels, während umgekehrt bloße technische Dienste ohne Geldbesitz ohnehin nach Art. 3 Buchst. j ausgenommen sind. Sobald der zweiseitige Agent Kundengeld besitzt oder kontrolliert (`.fuerBeideMitGeldverfuegung`), greift die Ausnahme in **beiden** Lesarten nicht (`false`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art3_b_handelsagent_vs_erwg11_divergenz` beweist exakt die Divergenz zwischen `.wortlautArt3bNurEineSeite` (`false`) und `.erwg11BeideOhneGeldverfuegung` (`true`) sowohl isoliert als auch über `ausnahmeArt3Anwendbar` ausschließlich für `.fuerBeideOhneGeldverfuegung`, bei übereinstimmendem Ausschluss in allen übrigen vier Konstellationen.

---

<a id="eu-bef-164"></a>
### EU-BEF-164 — Ökodesign-gebundener 10-Kategorien-Katalog in Anhang II klammert übrige Alltagswaren aus

- **Rechtsakt / CELEX:** Richtlinie zur Förderung der Reparatur von Waren (EU) 2024/1799 (`32024L1799`)
- **Normstelle:** Art. 1 Abs. 3 i.V.m. Art. 3, Art. 5 Abs. 1, 9, Art. 6 und Anhang II
- **Fassung / Stand:** ABl. L 2024/1799 vom 10. 7. 2024 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RechtAufReparatur/Reparaturpflicht.lean` (`theorem anspruch_grenzen`), `EuLawLean/RechtAufReparatur/FormularUndPlattform.lean` (`theorem art6_informationspflicht_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Verlangt ein Verbraucher außerhalb der gesetzlichen Verkäufergewährleistung vom Hersteller die Reparatur einer Ware, die nicht unter die 10 in Anhang II aufgeführten Rechtsakte der Union fällt — etwa eines Laptops, Druckers, einer Kaffeemaschine, von Möbeln oder Textilien (während z. B. Fernseher und Monitore unter Anhang II Nr. 4 „Elektronische Displays: Verordnung (EU) 2019/2021“ fallen) —, besteht nach Art. 1 Abs. 3 i.V.m. Art. 5 Abs. 1 weder eine unionsrechtliche Hersteller-Reparaturpflicht noch eine Hersteller-Informationspflicht nach Art. 6 (`anspruch_grenzen`, `art6_informationspflicht_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine gegenständliche Anwendungsbereichsgrenze (`L`). Die Wirkung ist `W2`, weil der Unionsgesetzgeber die dynamische Anknüpfung an unionsrechtliche Ökodesign-Reparierbarkeitsanforderungen bewusst gewählt hat (ErwG 22) und die künftige Abdeckung von weiteren Produktrechtsakten nach der Ökodesign-VO (EU) 2024/1781 abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Systementscheidung (ErwG 22 und 46): (1) Art. 5 Abs. 9 enthält keine bloße Kann-Ermächtigung, sondern eine **Pflicht** der Kommission („Die Kommission erlässt diese delegierten Rechtsakte unverzüglich nach der Veröffentlichung des betreffenden Rechtsakts der Union, und spätestens zwölf Monate nach dieser Veröffentlichung“), Anhang II bei neuen unionsrechtlichen Reparierbarkeitsanforderungen dynamisch zu erweitern. (2) Innerhalb der Verkäufergewährleistung gilt die 12-monatige Haftungsverlängerung bei Wahl der Reparatur (Art. 16 Nr. 2 / Art. 10 Abs. 2a RL (EU) 2019/771) unabhängig von Anhang II. (3) Außerhalb der Gewährleistung steht Art. 3 (Vollharmonisierung) abweichenden nationalen Reparaturpflichten im harmonisierten Bereich entgegen (vgl. ErwG 46).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Katalog der 10 Produktrechtsakte stammt wörtlich aus Anhang II der RL (EU) 2024/1799 (Fassung 10. 7. 2024); künftige delegierte Rechtsakte der Kommission nach Art. 5 Abs. 9 sind naturgemäß noch nicht Bestandteil des geprüften Texts.

---

<a id="eu-bef-165"></a>
### EU-BEF-165 — Opt-in-Ausgestaltung des Europäischen Reparaturformulars macht Kostenfreiheit und 30-Tage-Bindung freiwillig

- **Rechtsakt / CELEX:** Richtlinie zur Förderung der Reparatur von Waren (EU) 2024/1799 (`32024L1799`)
- **Normstelle:** Art. 4 Abs. 1, 2, 3 und 5
- **Fassung / Stand:** ABl. L 2024/1799 vom 10. 7. 2024 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RechtAufReparatur/FormularUndPlattform.lean` (`theorem diagnose_gebuehr_grenzen`, `theorem formular_30_tage_grenze`)
- **Sachverhalt & Auslösefall (AK-3):** Die Bereitstellung des Europäischen Formulars für Reparaturinformationen nach Art. 4 Abs. 1 ist ausdrücklich freiwillig („Reparaturbetriebe können dem Verbraucher das Europäische Formular für Reparaturinformationen nach Anhang I zur Verfügung stellen“). Nur wenn der Reparaturbetrieb das Formular tatsächlich ausstellt, greifen die Kostenfreiheit des Formulars nach **Art. 4 Abs. 2** (vorbehaltlich vorab mitgeteilter Diagnosekosten nach Art. 4 Abs. 3) sowie die 30-tägige Bindung an die angegebenen Reparaturbedingungen nach Art. 4 Abs. 5. Nutzt ein Betrieb das Formular nicht, entstehen diese spezifischen Formularwirkungen nicht.
- **Wirkung & Begründung (AK-2):** Ursache ist ein freiwilliges Opt-in-Design (`L`). Die Wirkung ist `W2`, weil es sich um eine bewusste gesetzgeberische Opt-in-Entscheidung handelt (vgl. ErwG 23) und die allgemeinen vorvertraglichen Informationspflichten unberührt bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Opt-in-Entscheidung des Gesetzgebers (ErwG 23; Anreizwirkung über Erfüllungsfiktion für Informationspflichten in Art. 4 Abs. 6). Gegenregeln: Die allgemeinen Informations- und Preisangabenpflichten nach der Verbraucherrechte-RL 2011/83/EU sowie die Hersteller-Reparaturpflicht nach Art. 5 (für Anhang-II-Waren) bleiben unabhängig von Art. 4 bestehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Freiwilligkeit folgt unmittelbar aus Art. 4 Abs. 1 und ist im Lean-Modell über den Parameter `formularBereitgestellt` abgebildet; die allgemeinen Pflichten aus RL 2011/83/EU sind dort nicht mitformalisiert.

---

<a id="eu-bef-166"></a>
### EU-BEF-166 — Nicht-terrestrische Netze und Drittstaaten: kein RLAH, keine Mehrwertdienste-Warnung und keine Info-Nummer — nur Basis-Preisinformation und Kostenairbag

- **Rechtsakt / CELEX:** Roaming-VO (`32022R0612`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. d i.V.m. Art. 13 Abs. 1 UAbs. 3, 4 und 7 sowie Art. 14 Abs. 8 UAbs. 1
- **Fassung / Stand:** ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`; einzige maßgebliche DE-Fassung, keine Änderungsrechtsakte; konsolidierte Fassung 02022R0612-20220413 und Berichtigungen R(01)/R(02) nur DAN), Stand 11. 12. 2026; Geltung bis: 30. 6. 2032 (Art. 24 UAbs. 3)
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Roaming/RlahUndDienstqualitaet.lean` (`theorem art2_regulierter_roamingdienst_abgrenzung`), `EuLawLean/Roaming/TransparenzNotrufUndBruecken.lean` (`theorem art13_transparenz_und_nicht_terrestrische_abgrenzung`, `theorem art14_kostenairbag_grenzfaelle_und_lesarten`)
- **Sachverhalt & Auslösefall (AK-3):** Das besuchte Netz ist nach Art. 2 Abs. 2 Buchst. d nur ein Netz, das „ist ein terrestrisches öffentliches Mobilfunknetz in einem anderen Mitgliedstaat als dem, in dem sich der inländische Anbieter des Roamingkunden befindet“. Verbindungen über Schiffsnetze (MCV), Flugzeugnetze (MCA) oder Netze in Drittstaaten sind deshalb keine regulierten Roamingdienste; RLAH (Art. 4) und die Aufschlagsdeckel (Art. 8) greifen nicht. Art. 13 Abs. 1 UAbs. 7 bestimmt für diese Verbindungen nur, dass „gelten die Unterabsätze 1, 2, 5 und 6 des vorliegenden Absatzes auch für Sprach- und SMS-Roamingdienste“; die Mehrwertdienste-Warnung (UAbs. 3) und der Hinweis auf die entgeltfreie Info-Nummer (UAbs. 4) bleiben ausgespart. Auslösefall: Eine Kundin mit deutschem Vertrag bucht sich auf einer Fähre in internationalen Gewässern in das bordeigene MCV-Netz ein. Sie erhält die Basis-Preisinformation, aber weder RLAH noch einen Aufschlagsdeckel noch eine Warnung vor Mehrwertdiensten; für Datenroaming gilt der Kostenairbag nach Art. 14 Abs. 8 UAbs. 1.
- **Wirkung & Begründung (AK-2):** Ursache ist die bewusste Beschränkung der Preisregulierung auf terrestrische Unionsnetze (`L`). Die Wirkung ist `W2`: ErwG 46 benennt das Kostenrisiko selbst (die Entgelte „sind deutlich höher als die für regulierte Roamingdienste geltenden Tarife“) und antwortet mit Transparenz und Schutzvorkehrungen statt mit Preisregulierung (Art. 13 Abs. 6, Art. 14 Abs. 7 und 8). Der Anbieter kann die Ausgrenzung nicht gestalten; sie folgt aus der Netzart.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Unionsnorm erstreckt RLAH oder die Aufschlagsdeckel auf nicht-terrestrische Netze oder Drittstaaten; ErwG 46 und 49 bestätigen den Transparenzansatz. Gegenregeln sind die Deaktivierungsmöglichkeit (Art. 13 Abs. 6, Art. 14 Abs. 7) und der Kostenairbag (Art. 14 Abs. 8 UAbs. 1). Offen bleibt als Randfrage, ob die Echtzeit-Ausnahme des Art. 14 Abs. 8 UAbs. 2, die nur greift, wenn der Betreiber „in dem besuchten Land außerhalb der Union“ keine Echtzeitüberwachung zulässt, auf MCV/MCA-Betreiber übertragbar ist; der Wortlaut schützt hier mehr. Eine EuGH-Entscheidung zur Abgrenzung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Abgrenzung beruht auf `istBesuchtesNetzArt2Abs2d` und `mehrwertdiensteWarnungPflichtArt13Abs1Uabs3`; die Bordtarife selbst sind nicht modelliert. Die Echtzeit-Randfrage ist als `LesartArt14Abs8NichtTerrestrischEchtzeit` getrennt modelliert und nicht Gegenstand dieses Befunds.

---

<a id="eu-bef-167"></a>
### EU-BEF-167 — MMS-Einheitsdeckel verweist auf ein Endkunden-Roaminghöchstentgelt, das die Neufassung gestrichen hat

- **Rechtsakt / CELEX:** Roaming-VO (`32022R0612`)
- **Normstelle:** Art. 8 Abs. 1 UAbs. 4 Satz 4–5 i.V.m. Art. 2 Abs. 2 Buchst. j und ErwG 32
- **Fassung / Stand:** ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`; einzige maßgebliche DE-Fassung, keine Änderungsrechtsakte; konsolidierte Fassung 02022R0612-20220413 und Berichtigungen R(01)/R(02) nur DAN), Stand 11. 12. 2026; Geltung bis: 30. 6. 2032 (Art. 24 UAbs. 3)
- **Klassifizierung:** `V` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Roaming/RlahUndDienstqualitaet.lean` (`theorem art8_aufschlaege_taktung_und_tarifwechsel`)
- **Externe Belege:** Vorgängernorm Art. 6e Abs. 1 UAbs. 1 Buchst. b VO (EU) Nr. 531/2012 i. d. F. VO (EU) 2015/2120: Summe aus Inlandspreis und Aufschlag höchstens »0,20 EUR pro genutztem Megabyte«; Art. 6e Abs. 1 UAbs. 3 verwies für MMS auf diesen Endkundenhöchstbetrag (konsolidierte Fassungen 02012R0531-20160430 und 02012R0531-20170615 über CELLAR geprüft). Anhang II VO (EU) 2022/612 führt Art. 6e Abs. 1 Buchst. b ohne Entsprechung. EN Art. 8(1) UAbs. 4 »shall not exceed the maximum retail charge for regulated data roaming services set out in the first subparagraph« (gleicher Befund).
- **Sachverhalt & Auslösefall (AK-3):** Art. 8 Abs. 1 UAbs. 4 lässt die Abrechnung von MMS pro Einheit zu; das Entgelt darf dann „das Endkunden-Roaminghöchstentgelt für regulierte Datenroamingdienste gemäß Unterabsatz 1 nicht überschreiten“. Unterabsatz 1 enthält aber kein Endkunden-Höchstentgelt mehr, sondern nur Aufschlagsdeckel (Buchst. a: Aufschlag höchstens in Höhe der Vorleistungsobergrenze pro Gigabyte). Den früheren Endkundendeckel hat die Neufassung gestrichen; ErwG 32 begründet das so: „Angesichts des wirksamen Funktionierens der Vorschriften über das Roaming zu Inlandspreisen seit dem 15. Juni 2017 ist diese Bestimmung nicht mehr erforderlich.“ Auslösefall: Ein Anbieter rechnet nach Überschreiten der Fair-Use-Grenze 0,50 EUR je MMS ab. Ein Maßstab pro Einheit fehlt; unter der Wortlautlesart ist das Ergebnis `.offen`. Hilfsweise mit dem Gigabyte-Deckel als Einheitsdeckel ergibt sich 2027: 1,00 EUR je MMS `.ja`, 1,01 EUR `.nein`.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Binnenverweis auf eine gestrichene Regelung (`V`). Die Wirkung ist `W2`: Für pro Einheit abgerechnete MMS jenseits der Fair-Use-Grenze lässt sich der Höchstbetrag nur durch Auslegung bestimmen. Die Fallgruppe ist schmal, weil MMS nach Art. 2 Abs. 2 Buchst. j zu den Datenroamingdiensten zählen („jedoch nicht das Senden und Empfangen von MMS-Nachrichten“), innerhalb der Fair-Use-Grenzen RLAH gilt und bei kilobytegenauer Abrechnung der Gigabyte-Deckel unmittelbar greift; deshalb kein `W3`.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 23 UAbs. 2 leitet nur Bezugnahmen auf die aufgehobene VO (EU) Nr. 531/2012 um, keinen Binnenverweis der Neufassung. Naheliegend ist, das Einheitsentgelt am Daten-Aufschlagsdeckel des Art. 8 Abs. 1 UAbs. 1 Buchst. a zu messen; eine Rechtsprechung dazu fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `mmsEinheitsentgeltZulaessigArt8Abs1Uabs4` führt beide Lesarten (`LesartArt8MmsEinheitsdeckel`). Die hilfsweise Lesart vergleicht Cent je MMS mit Cent je Gigabyte als Ersatzmaßstab; eine unionsrechtliche Gleichsetzung der Einheiten behauptet das Modell nicht.

---

<a id="eu-bef-168"></a>
### EU-BEF-168 — SMS-Vorleistungsdurchschnitt: DE rechnet unentgeltliche ankommende SMS in den Nenner ein, EN/FR/ES nur abgehende und übermittelte SMS

- **Rechtsakt / CELEX:** Roaming-VO (`32022R0612`)
- **Normstelle:** Art. 10 Abs. 3 i.V.m. Abs. 1 und 4
- **Fassung / Stand:** ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`; einzige maßgebliche DE-Fassung, keine Änderungsrechtsakte; konsolidierte Fassung 02022R0612-20220413 und Berichtigungen R(01)/R(02) nur DAN), Stand 11. 12. 2026; Geltung bis: 30. 6. 2032 (Art. 24 UAbs. 3)
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Roaming/VorleistungsobergrenzenUndSchwellen.lean` (`theorem art10_sprachfassungsabweichung_sms_nenner`)
- **Externe Belege:** EN Art. 10(3) »for the origination and transmission of regulated roaming SMS messages … by the total number of such SMS messages originated and transmitted«; FR »pour le départ et la transmission de SMS en itinérance réglementés … par le nombre total de SMS de ce type émis et transmis«; ES »por la originación y transmisión de mensajes SMS en itinerancia regulados … entre el número total de tales mensajes SMS originados y transmitidos« (alle über CELLAR geprüft). Dieselbe DE-Abweichung stand schon in Art. 10 Abs. 3 VO (EU) Nr. 531/2012 (DE »abgehender und ankommender«, EN »origination and transmission«; 02012R0531-20170615) und wurde in die Neufassung übernommen. EuGH, Urt. v. 7. 12. 1995, C-449/93, *Rockfon*, ECLI:EU:C:1995:420, Rn. 28; Urt. v. 3. 9. 2009, C-482/07, *AHP Manufacturing*, Rn. 27 (einheitliche Auslegung aller Sprachfassungen).
- **Sachverhalt & Auslösefall (AK-3):** Art. 10 Abs. 1 deckelt das Entgelt für die „Abwicklung einer aus dem besuchten Netz abgehenden regulierten SMS-Roamingnachricht“; Abs. 4 verbietet für die Zustellung ankommender SMS jedes sonstige Entgelt. Die deutsche Fassung von Abs. 3 ermittelt den Durchschnitt dennoch aus den Einnahmen für die Abwicklung „abgehender und ankommender regulierter SMS-Roamingnachrichten“, geteilt durch die Zahl der „abgewickelten abgehenden und ankommenden SMS-Nachrichten“. Unentgeltliche ankommende SMS vergrößern den Nenner um den Faktor (abgehend + ankommend) / abgehend. Auslösefall 2025 (Deckel 0,003 EUR je SMS): Für 1 000 abgehende und 9 000 ankommende SMS werden 30 EUR berechnet, also das Zehnfache des Deckels je abgehender SMS. Nach der DE-Lesart hält das Entgelt den Deckel ein (`.ja`), nach EN/FR nicht (`.nein`); bei 1 000 zu 1 000 SMS halbiert sich der Durchschnitt.
- **Wirkung & Begründung (AK-2):** Sprachfassungsabweichung (`S`). Die Wirkung ist `W2`, nicht `W3`: Im angewandten Recht gilt die einheitliche Auslegung, und schon der DE-Text bezieht Abs. 3 auf „Das durchschnittliche Vorleistungsentgelt gemäß Absatz 1 wird durch Teilung“, also auf ein Entgelt nur für abgehende SMS; Abs. 4 schließt Entgelte für ankommende SMS aus. Der Betreiber des besuchten Netzes kann den Schutz nicht gezielt ausschalten, weil er die Zahl ankommender SMS nicht steuert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach ständiger Rechtsprechung darf eine Sprachfassung nicht isoliert ausgelegt werden (*Rockfon*, *AHP Manufacturing*); EN, FR und ES sowie die Systematik von Abs. 1 und 4 tragen die Lesart »nur abgehende SMS«. Eine DE-Berichtigung gibt es nicht; eine EuGH-Entscheidung zu Art. 10 Abs. 3 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `smsVorleistungsentgeltKonformArt10` führt beide Lesarten (`LesartArt10SmsNenner`) und rechnet ohne Rundung über Kreuzmultiplikation. Der Faktor ist eine Rechenfolge des DE-Wortlauts, keine Aussage über tatsächliche Verkehrsverhältnisse.

---

<a id="eu-bef-169"></a>
### EU-BEF-169 — Daten-Vorleistungsdeckel pro Gigabyte, Durchschnitt pro Megabyte und offenes Dezimal- vs. Binärverständnis des Gigabyte (Spreizung ≈ 7,37 %)

- **Rechtsakt / CELEX:** Roaming-VO (`32022R0612`)
- **Normstelle:** Art. 11 Abs. 1 und 3
- **Fassung / Stand:** ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`; einzige maßgebliche DE-Fassung, keine Änderungsrechtsakte; konsolidierte Fassung 02022R0612-20220413 und Berichtigungen R(01)/R(02) nur DAN), Stand 11. 12. 2026; Geltung bis: 30. 6. 2032 (Art. 24 UAbs. 3)
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Roaming/VorleistungsobergrenzenUndSchwellen.lean` (`theorem art11_einheitenbruch_gb_mb_und_dezimal_binaer`)
- **Externe Belege:** Vorgängernorm Art. 12 Abs. 1 und 3 VO (EU) Nr. 531/2012 i. d. F. VO (EU) 2017/920 (Abs. 1 »pro Gigabyte übertragener Daten«, Abs. 3 »Gesamtzahl der Megabyte«; 02012R0531-20170615 über CELLAR geprüft). EN Art. 11(3) »the total number of megabytes of data actually consumed … aggregated on a per-kilobyte basis«. RL 80/181/EWG (SI-Vorsatz Giga = 10⁹; das Byte ist dort keine Einheit); IEC 80000-13 (Gibi = 2³⁰).
- **Sachverhalt & Auslösefall (AK-3):** Art. 11 Abs. 1 deckelt das Vorleistungsentgelt auf „2,00 EUR pro Gigabyte übertragener Daten“ (ab 1. 1. 2027: 1,00 EUR). Abs. 3 ermittelt den Durchschnitt „durch die Gesamtzahl der Megabyte der Daten“ auf „kilobytegenau aggregierter Grundlage“. Gigabyte und Megabyte lassen sich umrechnen; das Megabyte ist ein Relikt der Umstellung durch VO (EU) 2017/920. Offen bleibt, ob 1 Gigabyte dezimal (10⁹ Byte) oder binär (2³⁰ = 1 073 741 824 Byte) zu verstehen ist. Auslösefall 2027 (Deckel 1,00 EUR): 1,07 EUR für 1 073 741 824 Byte hält den Deckel dezimal ein (`.ja`), binär nicht (`.nein`); für 10⁹ Byte sind binär 0,93 EUR zulässig, 0,94 EUR nicht.
- **Wirkung & Begründung (AK-2):** Unbestimmter Einheitenbegriff (`U`). Die Wirkung ist `W2`: Die Spreizung von rund 7,37 % entscheidet über die Einhaltung des Deckels, und die Verordnung legt die Konvention nicht fest. Der Megabyte-Divisor allein hat keine Rechtsfolge.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die SI-Vorsätze der RL 80/181/EWG sprechen für das dezimale Verständnis, regeln das Byte aber nicht. Eine EuGH-Entscheidung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `datenVorleistungsentgeltKonformArt11` rechnet bytegenau mit `bytesProGigabyte` (`LesartArt11DatenEinheit`). Eine Lücke aus dem Megabyte-Divisor behauptet das Modell nicht. Die getrennt modellierte Frage, ob die kilobytegenaue Aggregation ein eigenständiges Verbot ist (`LesartArt11Abs3Aggregation`), ist nicht Gegenstand dieses Befunds.

---

<a id="eu-bef-170"></a>
### EU-BEF-170 — Zusätzliche 100-EUR-Meldung und erneute Abschaltung nur bei Standardobergrenze — nicht bei selbst gewählter höherer oder niedrigerer Obergrenze

- **Rechtsakt / CELEX:** Roaming-VO (`32022R0612`)
- **Normstelle:** Art. 14 Abs. 4 UAbs. 7 Satz 2 i.V.m. UAbs. 4–5
- **Fassung / Stand:** ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`; einzige maßgebliche DE-Fassung, keine Änderungsrechtsakte; konsolidierte Fassung 02022R0612-20220413 und Berichtigungen R(01)/R(02) nur DAN), Stand 11. 12. 2026; Geltung bis: 30. 6. 2032 (Art. 24 UAbs. 3)
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Roaming/TransparenzNotrufUndBruecken.lean` (`theorem art14_kostenairbag_grenzfaelle_und_lesarten`)
- **Externe Belege:** EN Art. 14(4) UAbs. 7 »Where a roaming customer subject to a default financial limit or default volume limit as referred to in the fifth subparagraph consumes more than EUR 100 in a monthly billing period«; FR »Lorsqu’un client en itinérance soumis à un plafond financier par défaut ou à un plafond en volume par défaut conformément au cinquième alinéa consomme plus de 100 EUR« (beide über CELLAR geprüft).
- **Sachverhalt & Auslösefall (AK-3):** UAbs. 7 Satz 2 lautet: „Verbraucht ein Roamingkunde, für den ein Standardhöchstbetrag oder eine Standardobergrenze für das Datenvolumen gemäß Unterabsatz 5 gilt, in einem monatlichen Abrechnungszeitraum mehr als 100 EUR ohne Mehrwertsteuer, so wird eine zusätzliche Meldung an das mobile Gerät des Roamingkunden gesandt.“ Wer nach UAbs. 4 eine andere Obergrenze wählt (mit „höheren oder niedrigeren monatlichen Höchstbeträgen“), fällt aus UAbs. 5 heraus. Auslösefall: Ein Kunde mit selbst gewählter Obergrenze von 150 EUR verbraucht 105 EUR und erhält keine Zusatzmeldung (`.nein`). Ein Standardkunde, der nach der 50-EUR-Meldung fortsetzt, erhält bei 100,01 EUR die Zusatzmeldung und wird erneut gesperrt, bis er auch auf sie hin fortsetzt (`.ja`, nach erneuter Fortsetzung `.nein`). Im Modell gilt dasselbe für jede gewählte Grenze, auch eine niedrigere wie 20 EUR: Nach der Fortsetzung entfallen 100-EUR-Meldung und erneute Abschaltung.
- **Wirkung & Begründung (AK-2):** Ursache ist die ausdrückliche Beschränkung auf die Standardobergrenze (`L`). Die Wirkung ist `W2`: DE, EN und FR knüpfen übereinstimmend an UAbs. 5 an; wer eine eigene Grenze wählt, bestimmt den Schutzumfang selbst, und die Grundpflichten (80-%-Warnung, Obergrenzen-Meldung, Abschaltung) gelten auch für ihn. Der Anbieter kann den Kunden nicht einseitig aus UAbs. 5 herausnehmen, weil die Abweichung eine Wahl des Kunden voraussetzt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 50 bestätigt die Standardlösung als Auffangregel („Sofern die Kunden nicht etwas anderes angeben, sollte auf sie eine Regelung mit pauschaler Obergrenze angewandt werden.“). Eine Gegenregel für gewählte Obergrenzen fehlt; eine EuGH-Entscheidung ebenfalls.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `zusatzmeldung100EurFaelligArt14Abs4` liefert für `individuellGewaehlteObergrenze` stets `.nein`; `diensteEinstellungPflichtArt14Abs4` sieht die erneute Abschaltung nur bei der Standardobergrenze vor und trennt die Fortsetzung nach der Obergrenzen-Meldung von der Fortsetzung nach der 100-EUR-Meldung. Unzulässige oder hinsichtlich »nahe bei 50 EUR« ungeklärte Standardobergrenzen führen zu `.offen`.

---

<a id="eu-bef-171"></a>
### EU-BEF-171 — Fortsetzungs- und Kostenhinweis: DE »In dieser Meldung« (nur 100-EUR-Meldung) vs. EN/FR Plural (Obergrenzen- und 100-EUR-Meldung)

- **Rechtsakt / CELEX:** Roaming-VO (`32022R0612`)
- **Normstelle:** Art. 14 Abs. 4 UAbs. 7 Satz 3–4 i.V.m. ErwG 50
- **Fassung / Stand:** ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`; einzige maßgebliche DE-Fassung, keine Änderungsrechtsakte; konsolidierte Fassung 02022R0612-20220413 und Berichtigungen R(01)/R(02) nur DAN), Stand 11. 12. 2026; Geltung bis: 30. 6. 2032 (Art. 24 UAbs. 3)
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Roaming/TransparenzNotrufUndBruecken.lean` (`theorem art14_kostenairbag_grenzfaelle_und_lesarten`)
- **Externe Belege:** EN Art. 14(4) UAbs. 7 »Those notifications shall indicate the procedure to be followed if the customer wishes to continue provision of those services and the cost associated with each additional unit to be consumed. If the roaming customer does not respond as prompted in the notification received …«; FR »Ces notifications indiquent la procédure à suivre si le client souhaite continuer à bénéficier de ces services, ainsi que le coût de chaque unité supplémentaire consommée« (beide über CELLAR geprüft). Vorgängernorm Art. 15 Abs. 3 VO (EU) Nr. 531/2012 kannte nur eine Meldung (DE »In der Meldung«, EN »That notification«; 02012R0531-20170615). EuGH C-449/93, *Rockfon*, Rn. 28; C-482/07, *AHP Manufacturing*, Rn. 27.
- **Sachverhalt & Auslösefall (AK-3):** Satz 3 folgt unmittelbar auf die 100-EUR-Zusatzmeldung: „In dieser Meldung ist der Roamingkunde darüber zu informieren, wie er die weitere Erbringung der Datenroamingdienste veranlassen kann“. Isoliert gelesen muss die Meldung beim Erreichen der Obergrenze (50 EUR oder gewählte Grenze) weder das Fortsetzungsverfahren noch die Kosten je weiterer Einheit nennen. EN und FR beziehen Satz 3 im Plural auf beide Meldungen. Die Neufassung hat in DE das frühere »In der Meldung« sogar zu »In dieser Meldung« verengt, während EN beim Einschub der 100-EUR-Meldung von »That notification« zu »Those notifications« wechselte und FR ebenfalls den Plural verwendet. Auslösefall: Ein Standardkunde erreicht 50 EUR; die Meldung nennt die Kosten je weiterer Einheit nicht. Nach dem DE-Wortlaut ist das zulässig, nach EN/FR nicht.
- **Wirkung & Begründung (AK-2):** Sprachfassungsabweichung (`S`). Die Wirkung ist `W2`: Im angewandten Recht gilt die einheitliche Auslegung. ErwG 50 lässt die Fortsetzung beim Erreichen der Obergrenze nur „zu den in der Meldung angezeigten Geschäftsbedingungen“ zu und setzt damit Angaben schon in der Obergrenzen-Meldung voraus. Die Abschaltung nach Satz 4 knüpft in allen Fassungen an jede Meldung an („auf die eingegangene Meldung“), auch an die 100-EUR-Meldung.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Einheitliche Auslegung nach *Rockfon* und *AHP Manufacturing*; ErwG 50 stützt die EN/FR-Lesart. Eine DE-Berichtigung und eine EuGH-Entscheidung fehlen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `fortsetzungsHinweisIn50EurMeldungPflicht` bildet beide Lesarten ab (`LesartArt14MeldungSatz3`). Die erneute Abschaltpflicht bei mehr als 100 EUR ist lesartunabhängig über getrennte Fortsetzungsflags modelliert.

---

<a id="eu-bef-172"></a>
### EU-BEF-172 — Unbestimmtes Drittstaatselement schaltet Binnenfall- und Unionsrechts-Schranken ab (samt Dänemark-Gegensatz zu Rom II)

- **Rechtsakt / CELEX:** Rom-I-VO (`02008R0593-20080724`)
- **Normstelle:** Art. 3 Abs. 3–4
- **Fassung / Stand:** Konsolidierte Fassung vom 24. 7. 2008 inkl. Berichtigung ABl. L 309/87 (`02008R0593-20080724`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomI/GeltungUndRechtswahl.lean` (`theorem art3_3_4_schranken_und_drittstaatselement`, `theorem art3_3_4_kein_schutz_bei_drittstaatselement`, `theorem art3_4_daenemark_unionsfall_schweizer_recht`)
- **Externe Belege:** EuGH, Urteil vom 9. 11. 2000, *Ingmar GB Ltd*, Rs. C-381/98, ECLI:EU:C:2000:605, und Urteil vom 17. 10. 2013, *Unamar*, Rs. C-184/12, ECLI:EU:C:2013:663 (Durchsetzung zwingenden Unionsrechts und mitgliedstaatlicher Eingriffsnormen trotz Drittstaatsrechtswahl); vgl. zum Dänemark-Gegensatz unter Art. 14 Abs. 3 Rom-II-VO auch [`EU-BEF-179`](#eu-bef-179).
- **Sachverhalt & Auslösefall (AK-3):** Sowohl die nationale Binnenfall-Schranke des Art. 3 Abs. 3 („Sind alle anderen Elemente des Sachverhalts zum Zeitpunkt der Rechtswahl in einem anderen als demjenigen Staat belegen“) als auch die Unionsrechts-Schranke des Art. 3 Abs. 4 („in einem oder mehreren Mitgliedstaaten“) greifen nicht mehr, sobald auch nur ein einziges wesentliches oder unwesentliches Sachverhaltselement in einem weiteren bzw. in einem Drittstaat belegen ist (`art3_3_4_kein_schutz_bei_drittstaatselement`). Der Verordnungstext enthält keinen gesetzlichen Maßstab dafür, ab welcher wirtschaftlichen oder tatsächlichen Erheblichkeit ein Drittstaatselement beachtlich wird. Zugleich tritt im Unionsrechtsfall (Art. 3 Abs. 4) die Systemabweichung zur Rom-II-VO hervor: Nach Art. 1 Abs. 4 Satz 2 Rom-I-VO gilt: „In Artikel 3 Absatz 4 und Artikel 7 bezeichnet der Begriff jedoch alle Mitgliedstaaten.“ Damit löst ein rein deutsch-dänischer Vertrag mit Wahl Schweizer Rechts Art. 3 Abs. 4 Rom I aus (`art3_4_daenemark_unionsfall_schweizer_recht`), während derselbe Sachverhalt im Deliktsrecht unter Art. 14 Abs. 3 Rom II mangels Parallelklausel wörtlich unberührt bleibt ([`EU-BEF-179`](#eu-bef-179)).
- **Wirkung & Begründung (AK-2):** Ursache ist ein unbestimmter Tatbestandsbegriff („alle anderen Elemente“) im Zusammenspiel mit der besonderen Dänemark-Systematik (`U`). Die Wirkung ist `W2`, weil der Gesetzgeber bewusst eine einheitliche Schwelle gewählt hat (ErwG 15) und Schutzlücken durch Sonderanknüpfungen, Eingriffsnormen und EuGH-Rechtsprechung begrenzt werden.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gestaltung zur Abgrenzung von Inlands-/Unionsfällen zu echten Drittstaatsfällen, flankiert durch vier wesentliche Gegenregeln: (1) Nach ErwG 15 reicht die bloße Wahl eines fremden Gerichtsstands allein ausdrücklich **nicht**, um die übrigen Elemente des Sachverhalts als auslandsbezogen erscheinen zu lassen; (2) die Schutzvorschriften für Verbraucherverträge (Art. 6) und Individualarbeitsverträge (Art. 8) sichern unabhängig von der Alle-Elemente-Voraussetzung den Günstigkeitsvergleich; (3) über Art. 9 Abs. 2 bleiben Eingriffsnormen des Forums (einschließlich zwingender Unionsnormen im Sinne von EuGH *Ingmar* und *Unamar*) durchsetzbar; (4) die ausdrückliche Einschließung Dänemarks in Art. 1 Abs. 4 Satz 2 schließt im Vertragsrecht das Rom-II-Dänemark-Gefälle gezielt aus.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Im Lean-Modell wird das Kriterium über `binnenfallSchrankeArt3Abs3` und `unionsfallSchrankeArt3Abs4` direkt an `sachverhaltsStaaten` mit `istMitgliedstaatAlle` abgebildet; die Frage, wann ein bloß vorgeschobenes Drittstaatselement rechtsmissbräuchlich bleibt, liegt in der Einzelfallwürdigung außerhalb des statischen Modells.

---

<a id="eu-bef-173"></a>
### EU-BEF-173 — Schutzgefälle zwischen Einzelbeförderung (kein Günstigkeitsvergleich, Befördererrecht wählbar) und Pauschalreise

- **Rechtsakt / CELEX:** Rom-I-VO (`02008R0593-20080724`)
- **Normstelle:** Art. 5 Abs. 2 UAbs. 2 i.V.m. Art. 6 Abs. 4 Buchst. b
- **Fassung / Stand:** Konsolidierte Fassung vom 24. 7. 2008 (`02008R0593-20080724`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomI/SchutzvertraegeUndEingriff.lean` (`theorem art5_2_vs_art6_4_b_pauschalreise_schutzgefaelle`), `EuLawLean/RomI/ObjektiveAnknuepfung.lean` (`theorem art5_2_befoerdererrecht_stets_waehlbar`, `theorem art5_2_personenbefoerderung_beispiele`)
- **Externe Belege:** Übereinkommen von Montreal vom 28. 5. 1999 zur Vereinheitlichung bestimmter Vorschriften über die Beförderung im internationalen Luftverkehr, Art. 25; EU-Fahrgastrechte-Verordnungen VO (EG) Nr. 261/2004, VO (EU) Nr. 1177/2010, VO (EU) Nr. 181/2011 und VO (EU) 2021/782.
- **Sachverhalt & Auslösefall (AK-3):** Bucht ein Verbraucher eine Pauschalreise (RL 90/314/EWG bzw. RL (EU) 2015/2302, vgl. [`EU-BEF-247`](#eu-bef-247)), genießt er bei ausgerichteter Tätigkeit vollen kollisionsrechtlichen Verbraucherschutz nach Art. 6 Abs. 1–2 einschließlich Günstigkeitsvergleich zugunsten des zwingenden Rechts seines Wohnsitzstaats. Bucht er hingegen eine einzelne grenzüberschreitende Personenbeförderung (z. B. Flug oder Bahn-Einzelfahrkarte), schließt Art. 6 Abs. 4 Buchst. b Art. 6 Abs. 1–2 vollständig aus; nach Art. 5 Abs. 2 UAbs. 2 Buchst. b darf der Beförderer stets die Rechtswahl seines eigenen gewöhnlichen Aufenthaltsstaats vereinbaren, ohne dass zugunsten des Fahrgasts ein Günstigkeitsvergleich nach Art. 6 Abs. 2 stattfindet (`art5_2_vs_art6_4_b_pauschalreise_schutzgefaelle`, `art5_2_befoerdererrecht_stets_waehlbar`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine gezielte Ausklammerung aus dem Verbraucherstatut (`L`). Die Wirkung ist `W2`, weil der Gesetzgeber Beförderungsverträge ausweislich ErwG 32 bewusst dem abgeschlossenen Katalog des Art. 5 Abs. 2 unterstellt hat und sektorspezifisches EU- und Konventionsrecht einen materiellen Basisschutz sichert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Differenzierung des Verordnungsgebers (ErwG 32). Wichtige Gegenregeln: (1) Der Katalog wählbarer Rechtsordnungen in Art. 5 Abs. 2 UAbs. 2 Buchst. a–e ist abschließend, sodass die Wahl eines völlig unbeteiligten Drittstaatsrechts unwirksam ist; (2) die EU-Fahrgastrechte-Verordnungen (Flug, Bahn, Bus, Schiff) sowie zwingende internationale Haftungsübereinkommen (etwa Montrealer Übereinkommen für den Luftverkehr) beanspruchen als unmittelbar geltendes Unionsrecht bzw. völkerrechtlicher Vorrang (Art. 25 Rom I) Geltung unabhängig vom Vertragsstatut; (3) im Übrigen greifen Art. 3 Abs. 3–4 (z. B. zwingendes AGB-Recht bei reinem Binnen- oder Unionsbezug) sowie Art. 9.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art5_2_vs_art6_4_b_pauschalreise_schutzgefaelle` beweist am identischen Verbraucher-Sachverhalt exakt die Aufspaltung zwischen `.einzelbefoerderung` (Verweis auf Art. 5) und `.pauschalreise` (Schutz über Art. 6 Abs. 1–2).

---

<a id="eu-bef-174"></a>
### EU-BEF-174 — Spannung zwischen Drittstaats-Massenrisiko-Ausschluss in Art. 7 Abs. 1 und ErwG 32 (Rückfall auf Art. 6)

- **Rechtsakt / CELEX:** Rom-I-VO (`02008R0593-20080724`)
- **Normstelle:** Art. 7 Abs. 1 i.V.m. ErwG 32
- **Fassung / Stand:** Konsolidierte Fassung vom 24. 7. 2008 (`02008R0593-20080724`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomI/SchutzvertraegeUndEingriff.lean` (`theorem art7_versicherungsvertraege_beispiele`, `theorem art6_1_abgrenzung_versicherung_art7`)
- **Externe Belege:** EuGH, Urteil vom 19. 11. 1998, *Nilsson u. a.*, Rs. C-162/97, ECLI:EU:C:1998:554, Rn. 54, und Urteil vom 2. 4. 2009, *Tyson Parketthandel*, Rs. C-134/08, ECLI:EU:C:2009:229, Rn. 16 (Erwägungsgründe haben keine eigene rechtliche Verbindlichkeit und können keine Abweichung von klaren Vertrags- bzw. Verordnungsbestimmungen begründen).
- **Sachverhalt & Auslösefall (AK-3):** Erwägungsgrund 32 begründet den Ausschluss von Art. 6 damit, dass „besondere Vorschriften ein angemessenes Schutzniveau für zu befördernde Personen und Versicherungsnehmer gewährleisten“ sollten — „Deshalb sollte Artikel 6 nicht im Zusammenhang mit diesen besonderen Verträgen gelten.“ Demgegenüber beschränkt der verfügende Text des Art. 7 Abs. 1 Massenrisiko-Versicherungsverträge (Nicht-Großrisiken) strikt auf „Risiken gedeckt werden, die im Gebiet der Mitgliedstaaten belegen sind“. Bei einem Nicht-Großrisiko mit Risikobelegenheit in einem Drittstaat (z. B. Schweiz) ist Art. 7 unanwendbar (`art7_versicherungsvertraege_beispiele`), sodass im Umkehrschluss der Vorbehalt „Unbeschadet der Artikel 5 und 7“ in Art. 6 Abs. 1 bei Verbrauchern doch zum allgemeinen Verbraucherstatut des Art. 6 zurückführt (`art6_1_abgrenzung_versicherung_art7`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine textinterne Spannung zwischen dem pauschal formulierten ErwG 32 und der engeren Risikobelegenheits-Voraussetzung in Art. 7 Abs. 1 (`K`). Die Wirkung ist `W2`, weil Erwägungsgründe den klaren Wortlaut des verfügenden Teils rechtlich nicht verdrängen können und verbleibende Verbraucherverträge über Art. 6 bzw. gewerbliche Verträge über Art. 3 und 4 geordnet angeknüpft werden.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelle Verallgemeinerung in ErwG 32 (klarstellend ergänzt durch ErwG 33 für gemischte Verträge mit MS- und Drittstaatsrisiken). Nach ständiger EuGH-Rechtsprechung (*Nilsson*, Rn. 54; *Tyson Parketthandel*, Rn. 16) besitzt ein Erwägungsgrund keine eigenständige Rechtsverbindlichkeit gegenüber dem klaren Wortlaut der Artikel 6 und 7. Gegenregel: Handelt der Versicherungsnehmer zu privaten Zwecken gegenüber einem auf seinen Wohnsitzstaat ausgerichteten Versicherer, greift mangels Anwendbarkeit von Art. 7 unmittelbar der Schutz des Art. 6 (`art6_1_abgrenzung_versicherung_art7`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet sowohl den Drittstaats-Massenrisiko-Ausschluss in Art. 7 Abs. 1 als auch die genaue Verdrängungsgrenze zu Art. 6 (`art6VerdraengtDurchArt7`) exakt entlang des Art. 7 Abs. 1 ab und beweist beide Richtungen in `art6_1_abgrenzung_versicherung_art7`.

---

<a id="eu-bef-175"></a>
### EU-BEF-175 — Kohärenzbruch bei reinen Auslandsdienstleistungen zwischen Art. 6 Abs. 4 Buchst. a und Brüssel Ia Art. 17–18

- **Rechtsakt / CELEX:** Rom-I-VO (`02008R0593-20080724`), Brüssel-Ia-VO (`02012R1215-20150226`) & Geoblocking-VO (`32018R0302`)
- **Normstelle:** Rom I Art. 6 Abs. 4 Buchst. a; Brüssel Ia Art. 17 Abs. 1 Buchst. c, Art. 18 Abs. 1; Geoblocking-VO Art. 1 Abs. 6
- **Fassung / Stand:** Rom I (`02008R0593-20080724`), Brüssel Ia (`02012R1215-20150226`) & Geoblocking-VO (`32018R0302`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomI/SchutzvertraegeUndEingriff.lean` (`theorem art6_4_a_alpenhof_auslandsdienstleistung_beispiel`, `theorem art6_4_a_reine_auslandsdienstleistung_kein_schutz`), `EuLawLean/BruesselIa/SchutzUndAusschliesslich.lean` (`theorem art17_bis_19_verbraucher_alpenhof_drittstaat_und_prorogation`), `EuLawLean/Geoblocking/GeltungUndZugang.lean` (`theorem spaltung_physische_auslandsdienstleistung_romI_vs_bruesselIa`, `theorem art1_abs6_geoblocking_einhaltung_begruendet_kein_ausrichten_romI`, `theorem art1_abs6_geoblocking_einhaltung_begruendet_kein_ausrichten_bruesselIa`)
- **Externe Belege:** VO (EU) Nr. 1215/2012 (Brüssel Ia), Art. 17 Abs. 1 Buchst. c und Art. 18 Abs. 1 (vormals Art. 15–16 VO (EG) Nr. 44/2001); EuGH, Urteil vom 7. 12. 2010, *Pammer und Hotel Alpenhof*, verb. Rs. C-585/08 und C-144/09, ECLI:EU:C:2010:740.
- **Sachverhalt & Auslösefall (AK-3):** Richtet ein Unternehmer im Ausland (etwa ein österreichisches Hotel wie im Fall *Alpenhof*, Rs. C-144/09) seine Website gezielt auf Verbraucher im Nachbarstaat (z. B. Deutschland) aus und wird die geschuldete Hoteldienstleistung ausschließlich am Betriebsstandort außerhalb des Verbraucherstaats erbracht, genießt der Verbraucher nach Art. 17 Abs. 1 Buchst. c i.V.m. Art. 18 Abs. 1 Brüssel Ia zwar seinen Verbrauchergerichtsstand am eigenen Wohnsitz — kollisionsrechtlich schließt Art. 6 Abs. 4 Buchst. a Rom-I-VO jedoch die Schutzanknüpfung der Absätze 1 und 2 ausdrücklich aus (`art6_4_a_alpenhof_auslandsdienstleistung_beispiel`, `art6_4_a_reine_auslandsdienstleistung_kein_schutz`). Auch **Art. 1 Abs. 6 VO (EU) 2018/302** lässt diese Spaltung bei reinen Auslandsdienstleistungen nach Art. 4 Abs. 1 Buchst. c unberührt, sobald neben bloßer Geoblocking-Compliance ein eigenständiges Ausrichten auf den Verbraucherstaat vorliegt (`spaltung_physische_auslandsdienstleistung_romI_vs_bruesselIa`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein System- und Kohärenzbruch (`K`) zwischen dem in ErwG 7 und ErwG 24 ausdrücklich angestrebten Gleichlauf von Brüssel I / Brüssel Ia und Rom I einerseits und der tatbestandlichen Rückausnahme des Art. 6 Abs. 4 Buchst. a andererseits. Die Wirkung ist `W2`, weil der Gesetzgeber reine Auslandsdienstleistungen bewusst dem Recht des Leistungsortes unterstellen wollte und kein planwidriges Schutzvakuum entsteht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Bereichsausnahme in Art. 6 Abs. 4 Buchst. a zugunsten örtlicher Dienstleister (z. B. Beherbergungs- und Restaurantbetriebe vor Ort). Gegenregeln: (1) Sobald ein einziger Leistungsteil auch im Verbraucherstaat zu erbringen ist („ausschließlich“ fehlt) oder eine Pauschalreise vorliegt (Buchst. b), bleibt Art. 6 Abs. 1–2 voll anwendbar; (2) bei ausgerichteter Tätigkeit greifen zudem zwingendes Unionsrecht nach Art. 3 Abs. 4 (etwa Klauselrichtlinie 93/13/EWG), ggf. Art. 9 (Eingriffsnormen) sowie die prozessuale Verbrauchergerichtsstandsregel nach Brüssel Ia Art. 17–18 fort.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt sowohl den allgemeinen Ausschluss bei `dienstleistungAusschliesslichAusland = true` (`art6_4_a_reine_auslandsdienstleistung_kein_schutz`) als auch das konkrete *Alpenhof*-Szenario (`art6_4_a_alpenhof_auslandsdienstleistung_beispiel`); beide Seiten der Spaltung (kollisionsrechtlicher Ausschluss nach Rom I Art. 6 Abs. 4 Buchst. a sowie zivilprozessualer Verbrauchergerichtsstand nach Brüssel Ia Art. 17 Abs. 1 Buchst. c, Art. 18 Abs. 1 im *Alpenhof*-Fall) sowie deren Fortbestand unter der Unberührtheitsklausel des Art. 1 Abs. 6 Geoblocking-VO (`spaltung_physische_auslandsdienstleistung_romI_vs_bruesselIa`; reine Geoblocking-Compliance allein begründet nach `art1_abs6_geoblocking_einhaltung_begruendet_kein_ausrichten_romI` und `art1_abs6_geoblocking_einhaltung_begruendet_kein_ausrichten_bruesselIa` noch kein Ausrichten) sind unmittelbar als `B1` im Lean-Kernel bewiesen.

---

<a id="eu-bef-176"></a>
### EU-BEF-176 — Asymmetrie bei drittstaatlichen Eingriffsnormen zwischen Vertragsrecht (Art. 9 Abs. 3 Rom I) und Deliktsrecht (Art. 16 Rom II)

- **Rechtsakt / CELEX:** Rom-I-VO (`02008R0593-20080724`) & Rom-II-VO (`32007R0864`)
- **Normstelle:** Rom I Art. 9 Abs. 3 vs. Rom II Art. 16
- **Fassung / Stand:** Rom I konsolidiert 24. 7. 2008 (`02008R0593-20080724`) & Rom II ABl. L 199/40 (`32007R0864`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomI/SchutzvertraegeUndEingriff.lean` (`theorem art9_3_sonstiger_staat_nie_wirkung`, `theorem art9_3_erfuellungsort_ohne_unrechtmaessigkeit_nie_wirkung`), `EuLawLean/RomII/SonstigeUndRechtswahl.lean` (`theorem art16_keine_drittstaats_eingriffsnormen`)
- **Externe Belege:** EuGH, Urteil vom 18. 10. 2016, *Nikiforidis*, Rs. C-135/15, ECLI:EU:C:2016:774, Tenor 2 (abschließende Aufzählung in Art. 9 Abs. 3 Rom I; andere ausländische Eingriffsnormen dürfen nicht als Rechtsnorm, sondern allenfalls als tatsächlicher Umstand innerhalb der *lex causae* berücksichtigt werden).
- **Sachverhalt & Auslösefall (AK-3):** Beide EU-Kollisionsrechtsverordnungen regeln die Durchsetzung drittstaatlicher (ausländischer) Eingriffsnormen unterschiedlich: Im Vertragsrecht erlaubt Art. 9 Abs. 3 Rom-I-VO unter engem Katalog: „Den Eingriffsnormen des Staates, in dem die durch den Vertrag begründeten Verpflichtungen erfüllt werden sollen oder erfüllt worden sind, kann Wirkung verliehen werden, soweit diese Eingriffsnormen die Erfüllung des Vertrags unrechtmäßig werden lassen.“ Im Übrigen schließt er nach *Nikiforidis* jeden sonstigen Staat sowie bloße Beschränkungen ohne Unrechtmäßigkeit vollständig aus (`art9_3_sonstiger_staat_nie_wirkung`, `art9_3_erfuellungsort_ohne_unrechtmaessigkeit_nie_wirkung`). Im Delikts- und übrigen außervertraglichen Schuldrecht beschränkt Art. 16 Rom-II-VO Eingriffsnormen dagegen noch strenger ausschließlich auf die „Anwendung der nach dem Recht des Staates des angerufenen Gerichts geltenden Vorschriften“ und kennt gar keinen Tatbestand für ausländische Eingriffsnormen (`art16_keine_drittstaats_eingriffsnormen`). Bei Anspruchskonkurrenz zwischen Vertrag und Delikt (etwa *Culpa in contrahendo* nach Art. 12 Rom II oder deliktischem Schutzgesetzbruch neben Vertragspflichten) unterliegen identische zwingende Drittstaatsverbote somit asymmetrischen Prüfungsmaßstäben.
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Systemdivergenz (`K`) zwischen Vertrags- und Deliktskollisionsrecht bei der Reichweite fremdstaatlicher Eingriffsnormen. Die Wirkung ist `W2`, weil es sich um eine abschließende gesetzgeberische Stufung handelt und Rechtsschutz- wie Verkehrsinteressen über Begrenzungsschranken des materiellen Rechts und Sicherheitsregeln gewahrt bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Beschränkung in beiden Verordnungen (bei Art. 9 Abs. 3 Rom I als Kompromiss gegenüber dem weiteren Art. 7 Abs. 1 EVÜ). Gegenregeln: (1) Nach EuGH *Nikiforidis* (Tenor 2) darf eine vom Katalog nicht erfasste ausländische Eingriffsnorm im Rahmen des anwendbaren materiellen Rechts als **tatsächlicher Umstand** berücksichtigt werden, soweit dieses Recht sie etwa bei Unmöglichkeit oder Sittenwidrigkeit beachtet; (2) im Deliktsrecht bietet Art. 17 Rom-II-VO einen partiellen Ausgleich über die faktische Berücksichtigung der Sicherheits- und Verhaltensregeln am Handlungsort (`art17_sicherheitsregeln_beispiele`); (3) Eingriffsnormen des *Forumstaats* gelten nach Art. 9 Abs. 2 Rom I bzw. Art. 16 Rom II in beiden Regimen unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt sowohl die strenge Abschottung der Rom-I-Drittstaaten außerhalb des Erfüllungsorts (`art9_3_sonstiger_staat_nie_wirkung`) als auch den vollständigen Ausschluss ausländischer Eingriffsnormen unter Art. 16 Rom II (`art16_keine_drittstaats_eingriffsnormen`); die rein tatsächliche Berücksichtigung im materiellen Statut (*Nikiforidis* Tenor 2) liegt außerhalb des Kollisionsmodells.

---

<a id="eu-bef-177"></a>
### EU-BEF-177 — Dreifach negative Produkthaftungskaskade lässt Auffangstatut im Wortlaut offen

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

---

<a id="eu-bef-178"></a>
### EU-BEF-178 — Pauschale Rechtswahlsperre des Art. 6 Abs. 4 kollidiert bei bilateralem unlauterem Wettbewerb mit Art. 6 Abs. 2

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`)
- **Normstelle:** Art. 6 Abs. 4 i.V.m. Art. 6 Abs. 2
- **Fassung / Stand:** ABl. L 199 vom 31. 7. 2007 (`32007R0864`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/Sonderdelikte.lean` (`theorem art6_4_rechtswahlsperre_und_abs2_divergenz`), `EuLawLean/RomII/SonstigeUndRechtswahl.lean` (`theorem art14_rechtswahlsperren_wettbewerb_und_ip`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 6 Abs. 4 ordnet pauschal an: „Von dem nach diesem Artikel anzuwendenden Recht kann nicht durch eine Vereinbarung gemäß Artikel 14 abgewichen werden.“ Gleichzeitig erklärt Art. 6 Abs. 2 bei einem unlauteren Wettbewerbsverhalten, das „ausschließlich die Interessen eines bestimmten Wettbewerbers“ beeinträchtigt (bilaterale Verweisungsfälle wie Abwerbung oder Geheimnisverrat zwischen zwei Unternehmen ohne Marktbezug), „Artikel 4 anwendbar“. Im Wortlaut erfasst die Sperre des Art. 6 Abs. 4 („nach diesem Artikel“) auch Art. 6 Abs. 2, obwohl die dort in Bezug genommene allgemeine Regel des Art. 4 gerade einer freien Rechtswahl nach Art. 14 zugänglich ist.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Auslegungs- und Systemspannung (`U`) zwischen weitem Wortlaut und Zweck von Art. 6 Abs. 4. Die Wirkung ist `W2`, weil es sich um ein klassisches Auslegungsproblem ohne Markt- oder Drittschutzverlust (reines Zweiparteienverhältnis) handelt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unentschiedener Auslegungsstreit zwischen Wortlaut- und teleologischer Auslegung (noch ohne EuGH-Entscheidung). Nach ErwG 21 zielt die marktbezogene Wettbewerbsanknüpfung — anders als der bilaterale Sondertatbestand des Abs. 2 — auf den Schutz der Wettbewerber, der Verbraucher und des Funktionierens der Marktwirtschaft, weshalb eine verbreitete teleologische Lesart Art. 6 Abs. 2 (als bloßen Verweis auf Art. 4) von der Rechtswahlsperre des Abs. 4 ausnimmt; Markt- und Kartelldelikte (Abs. 1 und 3) bleiben hingegen unter beiden Lesarten unstreitig gesperrt (`art6_4_rechtswahlsperre_und_abs2_divergenz`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Summentyp `LesartArt6Abs4BeiAbs2` (`.wortlautGesamterArt6` vs. `.teleologischAusnahmeAbs2`) modelliert beide Auslegungen explizit und lässt unter der teleologischen Lesart konsequent die weiteren Voraussetzungen des Art. 14 Abs. 1 prüfen (`art14_rechtswahl_und_schranken_beispiele`).

---

<a id="eu-bef-179"></a>
### EU-BEF-179 — Dänemark-Spaltung in der Unionsrechts-Schranke des Art. 14 Abs. 3 mangels Sonderklausel in Art. 1 Abs. 4

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`)
- **Normstelle:** Art. 14 Abs. 3 i.V.m. Art. 1 Abs. 4
- **Fassung / Stand:** ABl. L 199 vom 31. 7. 2007 (`32007R0864`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/SonstigeUndRechtswahl.lean` (`theorem art14_daenemark_art1_abs4_proben`), `EuLawLean/RomII/GeltungUndDelikt.lean` (`theorem art1_4_daenemark_forum_immer_ausgeschlossen`)
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 1 Abs. 4 bezeichnet der Begriff „Mitgliedstaat“ für die gesamte Rom-II-VO „jeden Mitgliedstaat mit Ausnahme Dänemarks“ — ohne eine Gegenausnahme für die Unionsrechts-Schranke (wie sie die spätere Rom-I-VO in deren Art. 1 Abs. 4 Satz 2 für Art. 3 Abs. 4 ergänzt hat). Im wörtlichen Normprogramm entsteht dadurch eine doppelte Anomalie in Art. 14 Abs. 3 (`art14_daenemark_art1_abs4_proben`): (1) Liegen alle Sachverhaltselemente in Deutschland und Dänemark (`[DE, DK]`) und wählen die Parteien Schweizer Recht, liegen die Elemente nach Art. 1 Abs. 4 nicht in „einem oder mehreren Mitgliedstaaten“ — die Unionsrechts-Schranke des Art. 14 Abs. 3 greift wörtlich nicht (`.nein`). (2) Liegen dagegen alle Sachverhaltselemente in Deutschland und Frankreich (`[DE, FR]`) und wählen die Parteien dänisches Recht, behandelt Art. 1 Abs. 4 Dänemark wie einen Drittstaat, sodass die Unionsrechts-Schranke eingreift (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine redaktionell-systematische Inkonsistenz (`K`) bei der Umsetzung des dänischen Protokolls (vgl. ErwG 40). Die Wirkung ist `W2`, weil sie aus der bewussten Nichtbeteiligung Dänemarks am Raum der Freiheit, der Sicherheit und des Rechts (Protokoll Nr. 22) folgt, das dänische Forum die Verordnung ohnehin nie anwendet (`art1_4_daenemark_forum_immer_ausgeschlossen`), und zwingendes Unionsrecht über andere Rechtsakte bzw. Eingriffsnormen (Art. 16) geschützt bleiben kann.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste primärrechtliche Sonderstellung Dänemarks (ErwG 40); in der Kommentarliteratur wird im Unterschied zum späteren Art. 1 Abs. 4 Satz 2 Rom-I-VO teils diskutiert, ob Art. 14 Abs. 3 Rom-II-VO im Wege des Systemvergleichs teleologisch auf EU-Mitgliedstaaten einschließlich Dänemarks zu korrigieren ist (umgekehrt sind bei einem Prozess vor dänischen Gerichten Rom-II-VO und Art. 14 ohnehin unanwendbar). Zudem bleiben Eingriffsnormen des Forums über Art. 16 unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt sauber zwischen der Liste aller 27 EU-Mitgliedstaaten (`.DK`) und `istRomIIMitgliedstaat` (ohne `.DK`), um die sich aus Art. 1 Abs. 4 ergebende Wortlautwirkung von Art. 14 Abs. 3 exakt am Normtext beider Richtungen zu beweisen (`art14_daenemark_art1_abs4_proben`).

---

<a id="eu-bef-180"></a>
### EU-BEF-180 — Wortlautkonflikt zwischen Inkrafttreten (Art. 31) und Geltungsbeginn (Art. 32) erst durch EuGH-Homawoo aufgelöst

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

---

<a id="eu-bef-181"></a>
### EU-BEF-181 — Persönlichkeitsrechte und Verleumdung bleiben seit 2007 trotz Prüfauftrag vollständig vom Kollisionsrecht ausgeschlossen

- **Rechtsakt / CELEX:** Rom-II-VO (`32007R0864`) & Brüssel-Ia-VO (`02012R1215-20150226`)
- **Normstelle:** Rom II Art. 1 Abs. 2 Buchst. g, Art. 30 Abs. 2; Brüssel Ia Art. 7 Nr. 2
- **Fassung / Stand:** Rom II (`32007R0864`) & Brüssel Ia (`02012R1215-20150226`), Stand 10. 12. 2026; Prüftermin: nach Folgemaßnahmen zu COM(2025) 20 final
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/RomII/GeltungUndDelikt.lean` (`theorem art1_2_g_persoenlichkeitsrechte_immer_ausgeschlossen`), `EuLawLean/BruesselIa/GeltungUndGerichtsstaende.lean` (`theorem art7_2_delikt_lesarten_bier_edate_bolagsupplysningen`, `theorem art7_2_bolagsupplysningen_keine_loeschung_am_blossen_abrufort`)
- **Externe Belege:** Bericht der Kommission an das Europäische Parlament, den Rat und den Europäischen Wirtschafts- und Sozialausschuss über die Anwendung der Rom-II-Verordnung, `COM(2025) 20 final` vom 31. 1. 2025 (ohne Legislativvorschlag zu Persönlichkeitsrechten); Art. 7 Nr. 2 VO (EU) Nr. 1215/2012 (Brüssel Ia) sowie EuGH, *eDate Advertising*, verb. Rs. C-509/09 und C-161/10, und *Bolagsupplysningen*, Rs. C-194/16; Art. 82 DSGVO (`02016R0679-20160504`).
- **Sachverhalt & Auslösefall (AK-3):** Art. 1 Abs. 2 Buchst. g nimmt „außervertragliche Schuldverhältnisse aus der Verletzung der Privatsphäre oder der Persönlichkeitsrechte, einschließlich der Verleumdung“ vollständig vom Anwendungsbereich der Rom-II-Verordnung aus (`art1_2_g_persoenlichkeitsrechte_immer_ausgeschlossen`). Obwohl Art. 30 Abs. 2 die Kommission verpflichtet hatte, „bis spätestens 31. Dezember 2008 eine Untersuchung“ samt kollisionsrechtlicher Bewertung (u. a. im Verhältnis zur Pressefreiheit) vorzulegen, besteht die Bereichsausnahme auch nach dem Anwendungsbericht `COM(2025) 20 final` vom 31. 1. 2025 unverändert fort.
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste sachliche Bereichsausnahme (`L`), die mangels unionsrechtlicher Harmonisierung zu Rechtszersplitterung und „Libel Tourism“-Anreizen führt. Die Wirkung ist `W2`, weil der Verordnungsgeber mangels politischer Einigung über Medien- und Meinungsfreiheitsstandards bewusst von einer Regelung absah und stattdessen nur eine Prüf- und Berichtspflicht aufnahm.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Bereichsausnahme des Verordnungsgebers (Art. 1 Abs. 2 Buchst. g) bei gleichzeitiger Revisionsklausel in Art. 30 Abs. 2. Gegenregeln außerhalb von Rom II: (1) Für die internationale Zuständigkeit greift Art. 7 Nr. 2 Brüssel Ia (inkl. Mosaikprinzip bzw. Gesamtschadenszuständigkeit am Mittelpunkt der Interessen nach EuGH *eDate Advertising* und *Bolagsupplysningen*); (2) für datenschutzrechtliche Persönlichkeitsbeeinträchtigungen besteht mit Art. 82 DSGVO eine unmittelbar anwendbare harmonisierte Anspruchsgrundlage; im Übrigen entscheiden die unharmonisierten Kollisionsrechte der Mitgliedstaaten.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art1_2_g_persoenlichkeitsrechte_immer_ausgeschlossen` beweist unmittelbar die zwingende Ausklammerung aus dem Anwendungsbereich; die politischen Folgedokumente liegen in `Externe Belege`; die zuständigkeitsrechtliche Gegenregelung zu Art. 7 Nr. 2 Brüssel Ia (*eDate* / *Bolagsupplysningen*) ist nun direkt im Lean-Kernel als `B1` bewiesen (vgl. auch [EU-BEF-015](#eu-bef-015)).

---

<a id="eu-bef-182"></a>
### EU-BEF-182 — Offene Einordnung von Freizeitfahrten mit 1–2 Übernachtungen an Bord

- **Rechtsakt / CELEX:** See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 (`32010R1177`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. c i.V.m. Art. 3 Buchst. f und t
- **Fassung / Stand:** ABl. L 334 vom 17. 12. 2010 (`32010R1177`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/SchiffFahrgastrechte.lean` (`theorem schutzumfang_und_ausschluesse_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Buchst. t definiert eine Kreuzfahrt als Freizeitverkehrsdienst mit Unterbringung, der „einen Aufenthalt von mehr als zwei Übernachtungen an Bord beinhaltet“ (also mindestens 3 Übernachtungen). Gleichzeitig schließt Art. 2 Abs. 2 Buchst. c Fahrgäste aus, die „an Ausflugs- und Besichtigungsfahrten teilnehmen, bei denen es sich nicht um Kreuzfahrten handelt“. Bei einer gewerblichen Freizeitfahrt mit Unterbringung und 1 oder 2 Übernachtungen an Bord greift der Kreuzfahrtbegriff (Art. 3 Buchst. t) nicht; ob die Fahrt stattdessen als regulärer Personenverkehrsdienst nach veröffentlichtem Fahrplan (Art. 3 Buchst. f) geschützt oder nach Art. 2 Abs. 2 Buchst. c als Ausflugs-/Besichtigungsfahrt ausgeschlossen ist, bleibt im Wortlaut auslegungsbedürftig.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Abgrenzungsunschärfe zwischen zwei Legaldefinitionen und einem Ausschlusstatbestand (`U`). Die Wirkung ist `W2`, weil das Ergebnis von der konkreten Einordnung der Fahrt im Einzelfall abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Begrenzung des Kreuzfahrtbegriffs auf mehr als zwei Übernachtungen in Art. 3 Buchst. t, jedoch ohne ausdrückliche Klärung der Behandlung von 1–2-Nächte-Freizeitfahrten im Verhältnis zu Art. 3 Buchst. f und Art. 2 Abs. 2 Buchst. c. Bei einem Linienbetrieb nach veröffentlichtem Fahrplan spricht Art. 3 Buchst. f für vollen Personenverkehrsdienst-Schutz; eine EuGH-Klärung dieser Abgrenzung steht aus.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell behauptet gerade nicht, dass 1–2-Nächte-Freizeitfahrten völlig schutzlos wären, sondern gibt bei fehlenden sonstigen Ausschlussgründen ehrlich `.offenWegenEinordnung` (und entsprechend `.offen` für Art. 16–19) zurück.

---

<a id="eu-bef-183"></a>
### EU-BEF-183 — Syntaktische Mehrdeutigkeit der 36-Fahrgast-Grenze bei Schiffen ohne Maschinenantrieb

- **Rechtsakt / CELEX:** See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 (`32010R1177`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. d
- **Fassung / Stand:** ABl. L 334 vom 17. 12. 2010 (`32010R1177`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/SchiffFahrgastrechte.lean` (`theorem schutzumfang_und_ausschluesse_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 2 Buchst. d nimmt Fahrgäste aus, die „mit Schiffen ohne Maschinenantrieb oder mit vor 1965 entworfenen und hauptsächlich mit den Originalwerkstoffen gebauten historischen Fahrgastschiffen im Original oder als Einzelnachbildung reisen, die für die Beförderung von maximal 36 Fahrgästen zugelassen sind“. Syntaktisch bleibt offen, ob sich der Relativsatz zur 36-Fahrgast-Grenze nur auf historische Fahrgastschiffe oder auch auf Schiffe ohne Maschinenantrieb bezieht. Für ein großes Segelschiff ohne Maschinenantrieb mit 37 zugelassenen Fahrgästen führt `LesartArt2Abs2d.nurHistorischeBis36` zum Ausschluss (`.nichtAnwendbar`), `auchOhneMaschinenantriebBis36` dagegen zur vollen Anwendung (`.personenverkehrsdienst`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine syntaktische Auslegungsmehrdeutigkeit im Ausschlusstatbestand (`U`). Die Wirkung ist `W2`, weil das Ergebnis für nicht motorisierte Fahrgastschiffe mit mehr als 36 Fahrgästen von der grammatikalisch-systematischen Auslegung abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unbeabsichtigte Satzbau-Mehrdeutigkeit in der Aufzählung des Art. 2 Abs. 2 Buchst. d. Eine ausdrückliche Gegenregel oder klärende EuGH-Rechtsprechung existiert nicht; im Bereich kleiner Schiffe greift ohnehin bereits Buchst. a (≤ 12 Fahrgäste) bzw. Buchst. b (≤ 3 Besatzungsmitglieder).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell hält beide grammatikalischen Bezüge über `LesartArt2Abs2d` offen und beweist die Divergenz unmittelbar am 37-Fahrgäste-Gegenbeispiel.

---

<a id="eu-bef-184"></a>
### EU-BEF-184 — Hafen-ohne-Terminal-Ausschluss bei Hilfeleistung und fehlender EU-Mindestsatz für Zeitfahrkarten

- **Rechtsakt / CELEX:** See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 (`32010R1177`)
- **Normstelle:** Art. 17 Abs. 1–2 und Art. 19 Abs. 2
- **Fassung / Stand:** ABl. L 334 vom 17. 12. 2010 (`32010R1177`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/BusSchiff/SchiffFahrgastrechte.lean` (`theorem art16_17_18_hilfeleistung_und_erstattung_grenzen`, `theorem art19_mindestbetrag_und_ausnahmen_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** (1) Bei Annullierung oder Abfahrtsverspätung von mehr als 90 Minuten gewährt Art. 17 Abs. 1–2 kostenlose Verpflegung und Unterbringung (bis 80 EUR/Nacht, max. 3 Nächte) ausschließlich „den Fahrgästen in Hafenterminals“ (Art. 3 Buchst. k), nicht an einfachen Häfen ohne Terminal (Art. 3 Buchst. j). (2) Für Inhaber von Zeitfahrkarten mit wiederholten Ankunftsverspätungen legt Art. 19 Abs. 2 keinen unionsweiten Mindestsatz fest (anders als 25 % / 50 % für Einzelfahrscheine in Abs. 1), sondern verweist auf eine angemessene Entschädigung „gemäß den Entschädigungsbedingungen des Beförderers“.
- **Wirkung & Begründung (AK-2):** Ursache sind tatbestandliche Differenzierungen bzw. Delegationslücken (`L`). Die Wirkung ist `W2`, weil beide Abgrenzungen auf bewussten gesetzgeberischen Entscheidungen (Infrastruktur-Differenzierung nach Art. 3 Buchst. j vs. k; Flexibilität bei Zeitfahrkarten-Tarifen) beruhen und die Höhe der Zeitfahrkarten-Entschädigung von den Befördererbedingungen abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Differenzierung in Art. 17 und Art. 19 Abs. 2. Gegenregeln: (1) Das Wahlrecht zwischen Weiterbeförderung und Fahrpreiserstattung nach Art. 18 Abs. 2 gilt ausdrücklich auch bei Abfahrt von einem bloßen Hafen (und Informationspflichten nach Art. 16 Abs. 1 gelten dort „wenn möglich“); (2) Zeitfahrkarteninhaber sind nach Art. 20 Abs. 1 ausdrücklich von der Ausnahme für offene Fahrscheine ausgenommen und besitzen dem Grunde nach einen Anspruch auf angemessene Entschädigung. Die Unterbringungspflicht nach Art. 17 Abs. 2 entfällt bei sicherheitsbeeinträchtigenden Wetterbedingungen zudem nach Art. 20 Abs. 3.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet den Unterschied zwischen `.hafenterminal` und `.hafen` wortgetreu ab und gibt bei Zeitfahrkarten unter Art. 19 Abs. 2 ehrlich `.offen` zurück, weil konkrete Unternehmensbedingungen außerhalb des Unionsrechts liegen.

---

<a id="eu-bef-185"></a>
### EU-BEF-185 — Art. 9 Abs. 2 erfasst nach dem Wortlaut nur die ausdrückliche Vorgabe des Kontomitgliedstaats, nach EuGH C-28/18 (VKI / Deutsche Bahn) auch das mittelbare Wohnsitzerfordernis

- **Rechtsakt / CELEX:** SEPA-VO (`02012R0260-20240408`)
- **Normstelle:** Art. 9 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung 8. 4. 2024 (`02012R0260-20240408`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/SEPA/GeltungUndIbanDiskriminierung.lean` (`theorem art9Abs2_eughC28_18_wohnsitzklausel_divergenz`, `theorem art9Abs2_eughC28_18_wohnsitzklausel_allgemein`)
- **Externe Belege:** EuGH, Urteil vom 5. 9. 2019, C-28/18, *Verein für Konsumenteninformation / Deutsche Bahn AG* (CELEX 62018CJ0028, ECLI:EU:C:2019:673).
- **Sachverhalt & Auslösefall (AK-3):** „Ein Zahlungsempfänger, der eine Überweisung annimmt oder eine Lastschrift verwendet, um Geldbeträge von einem Zahler einzuziehen“, „gibt nicht vor, in welchem Mitgliedstaat dieses Zahlungskonto zu führen ist“. Der Wortlaut erfasst nur die ausdrückliche Vorgabe des Kontostaats. Nach EuGH C-28/18 verstößt auch eine Klausel gegen Art. 9 Abs. 2, die die SEPA-Lastschrift nur Zahlern mit Wohnsitz im Mitgliedstaat des Zahlungsempfängers eröffnet. Auslösefall: Ein Online-Ticketshop lässt die SEPA-Lastschrift nur bei Wohnsitz in Deutschland zu; ein Kunde mit Wohnsitz und Konto in Österreich wird abgewiesen.
- **Wirkung & Begründung (AK-2):** Abweichung zwischen kodifiziertem Normtext und EuGH-Rechtsprechung (`U`); Transparenzrisiko für Zahlungsempfänger, die nur den Wortlaut prüfen (`W2`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** C-28/18 klärt die mittelbare Vorgabe für die SEPA-Lastschrift; ob dasselbe für die Annahme von Überweisungen (Art. 9 Abs. 2 Alt. 1) gilt, ist nicht entschieden. Im Geoblocking-Anwendungsbereich greift ergänzend Art. 5 Abs. 1 VO (EU) 2018/302; Personenverkehrsdienste wie im Ausgangsfall sind davon nach Art. 1 Abs. 3 VO (EU) 2018/302 i.V.m. Art. 2 Abs. 2 Buchst. d RL 2006/123/EG ausgenommen, sodass dort allein Art. 9 Abs. 2 SEPA-VO schützt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartArt9Wohnsitzklausel` stellt den Wortlaut (`strengerWortlautNurKontostaat`, `.nein`) der EuGH-Auslegung (`eughC28_18InklMittelbareWohnsitzvorgabe`, `.ja`) gegenüber; maßgeblich ist die EuGH-Lesart, die Wortlaut-Lesart belegt nur das Transparenzrisiko. Das Merkmal `mittelbareVorgabeWohnsitz` wirkt im Modell nur bei SEPA-Lastschriften (`empfaengerBeiLastschrift`).

---

<a id="eu-bef-186"></a>
### EU-BEF-186 — Art. 9 Abs. 2 bei reinen B2B-Lastschriften: „gemäß Artikel 3 erreichbar“ als Pflicht- oder Tatsachenmerkmal (Art. 3 Abs. 3)

- **Rechtsakt / CELEX:** SEPA-VO (`02012R0260-20240408`)
- **Normstelle:** Art. 9 Abs. 2 i.V.m. Art. 3 Abs. 2–3
- **Fassung / Stand:** Konsolidierte Fassung 8. 4. 2024 (`02012R0260-20240408`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/SEPA/GeltungUndIbanDiskriminierung.lean` (`theorem art9Abs2_b2b_lastschrift_erreichbarkeitsgrenze`, `theorem art9Abs2_b2b_lastschrift_erreichbarkeitsgrenze_allgemein`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 9 Abs. 2 verbietet dem Zahlungsempfänger, den Kontomitgliedstaat vorzugeben, „sofern das Zahlungskonto gemäß Artikel 3 erreichbar ist“. Art. 3 Abs. 3 bestimmt: „Absatz 2 gilt nur für Lastschriften, die für die Verbraucher als Zahler nach dem Zahlverfahren verfügbar sind.“ Auslösefall: Ein deutscher Großhändler zieht von Geschäftskunden per SEPA-Firmenlastschrift ein und lehnt eine spanische IBAN ab, obwohl die spanische Bank am B2B-Verfahren teilnimmt.
- **Wirkung & Begründung (AK-2):** Unbestimmter Tatbestand (`U`): Nach der normativen Lesart erfasst „gemäß Artikel 3 erreichbar“ nur pflichtig erreichbare Konten (B2B-Lastschriften nie), nach der tatsächlichen Lesart jedes über ein unionsweites Verfahren erreichbare Konto. Auslegungsrisiko (`W2`) für den Geschäftsverkehr.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine EuGH-Klärung zu Art. 9 Abs. 2 bei B2B-Lastschriften; EuGH C-28/18 (*Verein für Konsumenteninformation / Deutsche Bahn*) betrifft Verbraucher-Lastschriften. Erwirbt das zahlende Unternehmen ausschließlich zur Endnutzung, greift ergänzend Art. 5 Abs. 1 VO (EU) 2018/302 (Kundenbegriff des Art. 2 Nr. 13), beim Erwerb zum Weiterverkauf nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartArt9ErreichbarkeitB2B` bildet beide Lesarten ab: `normativePflichtArt3Abs3` ergibt `.nein`; `tatsaechlicheB2bErreichbarkeit` ergibt `.ja` bei tatsächlicher Teilnahme des Zahler-ZDL am B2B-Verfahren, `.nein` ohne Teilnahme und `.offen` bei ungeklärter Teilnahme (`tatsaechlichUeberB2bVerfahrenErreichbar := none`). Der Befund betrifft den Normtext.

---

<a id="eu-bef-187"></a>
### EU-BEF-187 — Divergenz beim Fristbeginn der 10-Sekunden-Gutschriftspflicht des Empfänger-ZDL (DE „von dem“ vs. EN/FR „by/par“ dem Zahler-ZDL)

- **Rechtsakt / CELEX:** SEPA-VO (`02012R0260-20240408`, `32024R0886`)
- **Normstelle:** Art. 5a Abs. 4 Buchst. c i.V.m. Abs. 3 UAbs. 1, Abs. 4 Buchst. e und Abs. 5
- **Fassung / Stand:** Konsolidierte Fassung 8. 4. 2024 Rev. 002.004 (`02012R0260-20240408`, inkl. Berichtigung ABl. L 2025/90579), Änderungs-VO (`32024R0886`), Stand 10. 12. 2026; Prüftermin: weitere DE-Berichtigung zu VO (EU) 2024/886
- **Klassifizierung:** `S` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/SEPA/EchtzeitueberweisungenUndVoP.lean` (`theorem art5a_abs4c_de_vs_enFr_fristbeginn_divergenz`, `theorem art5a_abs4c_de_vs_enFr_fristbeginn_allgemein`)
- **Externe Belege:** EN Art. 5a Abs. 4 Buchst. c „within 10 seconds of the time of receipt of the payment order for an instant credit transfer by the payer’s PSP“; FR „à compter du moment de réception de l’ordre de paiement pour un virement instantané par le prestataire de services de paiement du payeur“ (jeweils konsolidiert 02012R0260-20240408, Rev. 002.001, CELLAR).
- **Sachverhalt & Auslösefall (AK-3):** Art. 5a Abs. 3 UAbs. 1 legt fest, dass „gilt als Zeitpunkt des Eingangs eines Zahlungsauftrags für eine Echtzeitüberweisung der Zeitpunkt, zu dem er beim Zahlungsdienstleister des Zahlers eingegangen ist“. Nach der deutschen Fassung des Art. 5a Abs. 4 Buchst. c „macht der Zahlungsdienstleister des Zahlungsempfängers innerhalb von zehn Sekunden nach Eingang des Zahlungsauftrags für eine Echtzeitüberweisung von dem Zahlungsdienstleister des Zahlers“ den Betrag verfügbar, was sprachlich den Eingang beim Empfänger-ZDL („Eingang … von dem“) als Fristbeginn nahelegt. EN und FR knüpfen dagegen an den Eingang beim Zahler-ZDL an. Auslösefall: Eingang beim Zahler-ZDL um 12:00:00, Weiterleitung an den Empfänger-ZDL um 12:00:04, Gutschrift um 12:00:12 — nach DE-Wortlaut fristgerecht (8 s ab Eingang beim Empfänger-ZDL), nach EN/FR verspätet (12 s); zugleich muss der Zahler-ZDL nach Abs. 5 das Zahlerkonto wiederherstellen, weil keine Bestätigung vorliegt, dass die Gelder „innerhalb von zehn Sekunden nach Eingang des Zahlungsauftrags verfügbar gemacht wurden“.
- **Wirkung & Begründung (AK-2):** Sprachfassungsabweichung (`S`) ohne Berichtigung (die DE-Berichtigung ABl. L 2025/90579 betrifft nur Art. 5d Abs. 2), deren Auflösung von der einheitlichen Auslegung abhängt (`W2`); nach DE-Wortlaut laufen zwei verschiedene 10-Sekunden-Uhren (Empfänger-ZDL ab eigenem Eingang, Zahler-ZDL ab Abs. 3), sodass Gutschrift beim Empfänger und Kontowiederherstellung beim Zahler zusammentreffen können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Auffang- oder Berichtigungsnorm. Nach ständiger Rechtsprechung darf keine Sprachfassung isoliert maßgeblich sein; bei Abweichungen ist nach Systematik und Zweck auszulegen. Systematik (einheitlicher Eingangsbegriff des Abs. 3, Buchst. e und Abs. 5) und Zweck (Ende-zu-Ende-Ausführung binnen 10 Sekunden, ErwG 6–7 VO (EU) 2024/886) sprechen für die EN/FR-Lesart; das Transparenzrisiko der DE-Fassung bleibt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartArt5aAbs4cFristbeginn` stellt die EN/FR-Lesart (`enFrSystematischAbEingangBeiZahlerZdl`) dem deutschen Wortlaut (`deWortlautAbEingangVomZahlerZdl`) gegenüber; am Zeugen `beispielArt5aAbs4cSprachdivergenz` (Eingang 0 s, Weiterleitung 4 s, Gutschrift und Bestätigung 12 s) ist die Gutschrift nach DE fristgerecht, nach EN/FR verspätet, und Abs. 5 verlangt zugleich die Wiederherstellung. Der Befund betrifft den Normtext.

---

<a id="eu-bef-188"></a>
### EU-BEF-188 — Syntaktische Mehrdeutigkeit („nicht … oder nicht …“) bei Nachhaltigkeitssiegeln in Anhang I Nr. 2a

- **Rechtsakt / CELEX:** UGP-RL (`02005L0029-20260927`)
- **Normstelle:** Anhang I Nr. 2a
- **Fassung / Stand:** Konsolidierte Fassung ab 27. 9. 2026 (`02005L0029-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/UGP/IrrefuehrungUndGreenwashing.lean` (`theorem anhangI_2a_oder_mehrdeutigkeit_lesarten`, `theorem anhangI_2a_ohne_zertifizierung_und_ohne_staat_stets_unlauter`)
- **Externe Belege:** EmpCo-Richtlinie (EU) 2024/825 ErwG 7 (klarstellend konjunktive Auslegung: verboten sind Siegel, die weder auf einem Zertifizierungssystem beruhen noch von staatlichen Stellen festgesetzt wurden); englische (*„not based on a certification scheme or not established by public authorities“*) und französische Fassung der RL (EU) 2024/825 zeigen dieselbe syntaktische „not … or not …“-Struktur (kein Sprachfassungsfehler).
- **Sachverhalt & Auslösefall (AK-3):** Anhang I Nr. 2a verbietet pauschal das „Anbringen eines Nachhaltigkeitssiegels, das nicht auf einem Zertifizierungssystem beruht oder nicht von staatlichen Stellen festgesetzt wurde.“ Bei wörtlich-disjunktiver Verknüpfung von „oder“ (`¬Zertifizierung ∨ ¬Staatlich`) wäre auch jedes echte private Zertifizierungssiegel unzulässig, solange es nicht zugleich staatlich festgesetzt wurde — und umgekehrt jedes staatliche Siegel ohne externes Zertifizierungssystem (`anhangI_2a_oder_mehrdeutigkeit_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine mehrsprachig identische syntaktische Mehrdeutigkeit (`nicht A oder nicht B`, `U`, strukturell vergleichbar mit anderen „oder“-Mehrdeutigkeiten im Register). Die Wirkung bleibt `W2`, weil ErwG 7 RL (EU) 2024/825 das gesetzgeberische Regelungsziel eindeutig zugunsten einer alternativen Zulässigkeit beider Siegelarten („weder … noch“) auflöst.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 7 RL (EU) 2024/825 schließt ein Verbot privater Zertifizierungssiegel bzw. rein staatlicher Siegel aus; beide Bedingungen müssen kumulativ fehlen (`¬Zertifizierung ∧ ¬Staatlich`), damit das per-se-Verbot greift (`anhangI_2a_ohne_zertifizierung_und_ohne_staat_stets_unlauter`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt über `LesartAnhangINr2a` ausdrücklich zwischen der historischen/konjunktiven ErwG-7-Auslegung (`.erwg7Konjunktiv`) und der wörtlich-disjunktiven Lesart (`.wortlautDisjunktivOder`) und beweist sowohl die Spaltung in Mischfällen als auch die Übereinstimmung bei völligem Fehlen beider Grundlagen (`anhangI_2a_oder_mehrdeutigkeit_lesarten`, `anhangI_2a_ohne_zertifizierung_und_ohne_staat_stets_unlauter`).

---

<a id="eu-bef-189"></a>
### EU-BEF-189 — Per-se-Verbot kompensationsbasierter Klimaneutralitätsaussagen in Anhang I Nr. 4c erfasst nur „ein Produkt“

- **Rechtsakt / CELEX:** UGP-RL (`02005L0029-20260927`)
- **Normstelle:** Anhang I Nr. 4c i.V.m. Nr. 4a, 4b und Art. 2 Buchst. c, o
- **Fassung / Stand:** Konsolidierte Fassung ab 27. 9. 2026 (`02005L0029-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/UGP/IrrefuehrungUndGreenwashing.lean` (`theorem anhangI_4c_produkt_vs_unternehmen_kompensationsluecke`, `theorem anhangI_blacklist_ohne_spuerbarkeitspruefung_gesamt`)
- **Externe Belege:** EmpCo-/Greenwashing-Richtlinie (EU) 2024/825 vom 28. 2. 2024, ABl. L 2024/825, ErwG 12 letzter Satz (Werbung für unternehmensbezogene Investitionen in „carbon credit projects“ bleibt zulässig, solange sie nicht über Produkteigenschaften irreführt; ELI `http://data.europa.eu/eli/dir/2024/825/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Während Anhang I Nr. 4b ausdrücklich Aussagen „zum gesamten Produkt oder der gesamten Geschäftstätigkeit des Gewerbetreibenden“ erfasst, beschränkt Anhang I Nr. 4c das per-se-Blacklist-Verbot kompensationsbasierter Klimaneutralitätsbehauptungen ausdrücklich auf Aussagen, „wonach ein Produkt hinsichtlich der Treibhausgasemissionen neutrale, verringerte oder positive Auswirkungen auf die Umwelt hat.“ („Produkt“ i.S.v. Art. 2 Buchst. c erfasst Waren und Dienstleistungen, nicht aber das Unternehmen selbst). Bezieht sich eine rein auf Treibhausgaskompensation gestützte Aussage (etwa Werbung für ein *klimaneutrales Unternehmen* oder Investitionen in CO₂-Gutschriften) auf die gesamte Geschäftstätigkeit des Gewerbetreibenden statt auf ein bestimmtes Produkt, greift das automatische Blacklist-Verbot des Anhangs I Nr. 4c nicht (`.nein`, `anhangI_4c_produkt_vs_unternehmen_kompensationsluecke`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Tatbestandsbegrenzung in Anhang I Nr. 4c (`L`). Die Wirkung ist `W2`, weil ErwG 12 RL (EU) 2024/825 die Ausklammerung unternehmensbezogener Investitionskommunikation bewusst trägt und Art. 6–7 eine einzelfallbezogene Irreführungskontrolle sicherstellen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Abgrenzung laut ErwG 12 RL (EU) 2024/825 (Investitionen in CO₂-Zertifikateprojekte sollen unternehmensbezogen bewerbbar bleiben). Wichtige Gegenregeln: Bei unternehmensbezogenen Umweltaussagen ohne belastbare Grundlage bzw. ohne klare Abgrenzung können weiterhin die schwarze Liste (Nr. 4a allgemeine Umweltaussage ohne Nachweis; Nr. 4b Teilaussage als Gesamtaussage) sowie die Einzelfall-Irreführungstatbestände in Art. 6 Abs. 1 Buchst. b (ökologische Merkmale), Art. 6 Abs. 2 Buchst. d (Zukunftsaussagen ohne Überprüfungsplan und unabhängigen Dritten) und Art. 7 greifen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `anhangI_4c_produkt_vs_unternehmen_kompensationsluecke` beweist die exakte Aufspaltung nach `UmweltaussageBezug` (`.produkt` → `.ja`, `.gesamteGeschaeftstaetigkeitGewerbetreibender` → `.nein`, Produktkategorie/Marke wegen Art.-2-Buchst.-c-Zuordnung ehrlich `.offen`).

---

<a id="eu-bef-190"></a>
### EU-BEF-190 — Emissionsklausel sperrt geistiges Eigentum, Rechtspflege und Abs.-1-Gründe nicht automatisch

- **Rechtsakt / CELEX:** Umweltinformations-RL 2003/4/EG (`32003L0004`)
- **Normstelle:** Art. 4 Abs. 2 UAbs. 2 Satz 3 i.V.m. Art. 4 Abs. 1 und Abs. 2 Buchst. b, c und e
- **Fassung / Stand:** ABl. L 41 vom 14. 2. 2003 (`32003L0004`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Umweltinfo/AblehnungUndKosten.lean` (`theorem emissionsklausel_sperrt_ablehnung_immer`, `theorem emissionsklausel_alle_acht_gruende`, `theorem ablehnung_art4_abs1_abs4_abs5_grenzen`, `theorem oeffentliches_interesse_sperrt_ablehnung`)
- **Sachverhalt & Auslösefall (AK-3):** Bezieht sich ein Antrag auf Informationen über Emissionen in die Umwelt, sperrt die Emissionsklausel des Art. 4 Abs. 2 UAbs. 2 Satz 3 ausdrücklich nur fünf der acht Ablehnungsgründe des Abs. 2 (Buchst. a, d, f, g und h — u. a. Geschäfts- und Betriebsgeheimnisse sowie personenbezogene Daten). Geistiges Eigentum (Abs. 2 Buchst. e), internationale Beziehungen/öffentliche Sicherheit/Landesverteidigung (Buchst. b), laufende Gerichtsverfahren (Buchst. c) sowie die inhaltlich-prozessualen Gründe des Abs. 1 Buchst. d und e (nicht abgeschlossenes Material, interne Mitteilungen) sind von der automatischen Sperrwirkung nicht erfasst; die Gründe in Abs. 1 Buchst. a bis c (nicht vorhandene Information, offensichtlich missbräuchlicher oder zu allgemein formulierter Antrag) sind ohnehin faktische bzw. verfahrensbezogene Gründe und als solche nicht sperrfähig.
- **Wirkung & Begründung (AK-2):** Ursache ist eine nur partielle Reichweite der Emissionsklausel (`L`). Die Wirkung ist `W2`, weil es sich um eine bewusste Abgrenzung (in Umsetzung der Aarhus-Konvention) handelt und behördliche Ablehnungen in jedem Einzelfall der unionsrechtlichen Abwägungsklausel mit dem öffentlichen Bekanntgabeinteresse unterliegen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Abgrenzung der Emissionsklausel; über Anträge entscheiden Behörden (nicht private Emittenten). Gegenregeln: (1) Nach Art. 4 Abs. 2 UAbs. 2 Sätze 1–2 sind sämtliche Ablehnungsgründe aus Abs. 1 und 2 eng auszulegen und in jedem Einzelfall gegen das öffentliche Interesse an der Bekanntgabe abzuwägen (`oeffentliches_interesse_sperrt_ablehnung`); (2) der EuGH legt den Begriff der Informationen über Emissionen in die Umwelt weit aus (z. B. *Bayer CropScience*, C-442/14). Eine automatische Sperre besteht bei Abs. 2 Buchst. b, c, e und Abs. 1 Buchst. d–e jedoch nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `emissionsklausel_alle_acht_gruende` beweist exakt die vom Richtlinientext getroffene Unterscheidung der acht Buchstaben und trennt die zwingende Emissionssperre sauber von der einzelfallbezogenen Interessenabwägung (`.offen`).

---

<a id="eu-bef-191"></a>
### EU-BEF-191 — Ausschluss von Strafschadenersatz steht nur in ErwG 10/42, nicht im verfügenden Text des Art. 9 Abs. 1

- **Rechtsakt / CELEX:** Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 9 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung ab 2. 8. 2026 (`02020L1828-20260802`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbandsklagen/UnterlassungUndAbhilfe.lean` (`theorem art9_strafschadenersatz_lesartenDivergenz`)
- **Externe Belege:** RL (EU) 2020/1828 ErwG 10 (*„sollte die Gewährung von Strafschadenersatz vermieden werden“*) und ErwG 42 (*„sollte es nicht ermöglichen, dem zuwiderhandelnden Unternehmer nach nationalem Recht Strafschadenersatz aufzuerlegen“*, `32020L1828`, ELI `http://data.europa.eu/eli/dir/2020/1828/oj`); EN Art. 9 Abs. 1 *„such as compensation“* und FR *„tels que“* (offene Beispielliste im Gegensatz zum engeren DE *„in Form von“*); EuGH, Urteil vom 19. 11. 1998, *Nilsson u. a.*, Rs. C-162/97, ECLI:EU:C:1998:554, Rn. 54; EuGH, Urteil vom 13. 7. 2006, *Manfredi*, verb. Rs. C-295/04 bis C-298/04, ECLI:EU:C:2006:461, Rn. 92 f.
- **Sachverhalt & Auslösefall (AK-3):** Im verfügenden Text verpflichtet Art. 9 Abs. 1 den Unternehmer lediglich zu „Abhilfe in Form von Schadenersatz, Reparatur, Ersatzleistung, Preisminderung, Vertragsauflösung oder Erstattung des gezahlten Preises zu leisten.“ Ein Verbot von **Strafschadenersatz** (*punitive damages*) findet sich ausschließlich in den rechtlich nicht selbständig verbindlichen ErwG 10 und 42. Zugleich deutet der verfügende Wortlaut von Art. 9 Abs. 1 in den englischen (*„such as“*) und französischen (*„tels que“*) Fassungen im Gegensatz zu Deutsch (*„in Form von“*) sogar auf eine nicht abschließende Liste hin. Je nachdem, ob der Ausschluss aus ErwG 10/42 herangezogen wird oder nicht (und wie der Begriff *Schadenersatz* nationalrechtlich ausgefüllt wird), weicht das Ergebnis ab (`art9_strafschadenersatz_lesartenDivergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist die Verlagerung einer materiellen Schutzschranke in nicht-verbindliche Erwägungsgründe plus eine offene Beispielsliste im Artikeltext (`U`). Die Wirkung ist `W2`: In den meisten Mitgliedstaaten kennt das Zivilrecht ohnehin keinen Strafschadenersatz (geringe praktische Relevanz), während nach *Manfredi* bei national bestehenden Strafschadenersatzansprüchen das Äquivalenzprinzip zu beachten bleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach EuGH *Nilsson u. a.* (Rs. C-162/97, Rn. 54) entfalten Erwägungsgründe keine vom verfügenden Text losgelöste Bindungswirkung; gleichwohl verweist Art. 9 Abs. 1 selbst zurück auf das materielle nationale/unionsrechtliche Haftungsrecht (*„soweit dies im Unionsrecht oder im nationalen Recht vorgesehen ist“*), sodass nach EuGH *Manfredi* (Rs. C-295/04, Rn. 92 f.) national vorgesehener Strafschadenersatz unter dem Äquivalenzgrundsatz zugänglich bleiben kann, sofern nationales Umsetzungsrecht ihn nicht wie in ErwG 42 vorgesehen ausschließt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art9_strafschadenersatz_lesartenDivergenz` modelliert beide Lesarten explizit über `LesartStrafschadenersatz` (`.erwg10Und42Ausgeschlossen` vs. `.offenerWortlautArt9Abs1`) neben den weiteren im Artikel genannten Abhilfetypen.

---

<a id="eu-bef-192"></a>
### EU-BEF-192 — Keine unionsrechtliche Drittfinanzierungskontrolle nach Art. 10 bei innerstaatlichen Unterlassungsklagen

- **Rechtsakt / CELEX:** Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 10 Abs. 1–4
- **Fassung / Stand:** Konsolidierte Fassung ab 2. 8. 2026 (`02020L1828-20260802`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbandsklagen/FinanzierungVerjaehrungVergleich.lean` (`theorem art10_lueckeBeiInnerstaatlicherUnterlassungsklage`, `theorem art10Abs3_unterlassung_offen_konsistentMitArt10Abs1`)
- **Externe Belege:** RL (EU) 2020/1828 (ELI `http://data.europa.eu/eli/dir/2020/1828/oj`), ErwG 52 (`32020L1828` — Bezugnahme in Satz 1 und 3 auf *Verbandsklage auf Abhilfe*, während Satz 2 zu Interessenkonflikten und Wettbewerberfinanzierung allgemeiner formuliert ist).
- **Sachverhalt & Auslösefall (AK-3):** Überschrift sowie Art. 10 Abs. 1 („Die Mitgliedstaaten stellen sicher, dass bei einer von einem Dritten finanzierten Verbandsklage auf Abhilfeentscheidungen, soweit eine Drittfinanzierung nach dem nationalen Recht zulässig ist, Interessenkonflikte vermieden werden“) und Abs. 3 („im Rahmen einer Verbandsklage auf Abhilfeentscheidungen“) beschränken die spezielle Drittfinanzierungsaufsicht samt Finanzierungsübersicht und Abweisungsbefugnis ausdrücklich auf *Verbandsklagen auf Abhilfeentscheidungen*. Bei einer **innerstaatlichen Unterlassungsklage** einer qualifizierten Einrichtung — oder einer Einrichtung als öffentlicher Stelle nach Art. 4 Abs. 7 — greifen weder Art. 10 Abs. 1–4 noch die Benennungskriterien des Art. 4 Abs. 3 zwingend ein (`art10_lueckeBeiInnerstaatlicherUnterlassungsklage`, `art10Abs3_unterlassung_offen_konsistentMitArt10Abs1`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Tatbestandsbegrenzung der Drittfinanzierungskontrolle auf vermögenswirksame Abhilfeverfahren (`L`). Die Wirkung wird mit `W2` bewertet, weil die Schutzwirkung zugunsten der Verbraucher nicht ausgeschaltet wird (Unterlassungsklagen unterliegen zudem keinem Erwerb für den Drittfinanzierer) und grenzüberschreitende Einrichtungen über Art. 4 Abs. 3 Buchst. e erfasst sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gestaltung (Überschrift des Art. 10 sowie ErwG 52 Satz 1/3). Wichtige Auffangregeln: (1) Für *grenzüberschreitende* Verbandsklagen verpflichtet **Art. 4 Abs. 3 Buchst. e** unabhängig von der Klageart zur Unabhängigkeit von Geldgebern und Veröffentlichung der Finanzierungsquellen; (2) bei innerstaatlichen Einrichtungen (Art. 4 Abs. 4) und Ad-hoc-Einrichtungen (Art. 4 Abs. 5) sowie über **Art. 7 Abs. 7** (Offenlegung der allgemeinen Finanzierungsquellen auf der Website / Unabhängigkeitsprüfung im nationalen Recht) bleiben mitgliedstaatliche Kontrollmechanismen anwendbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art10_lueckeBeiInnerstaatlicherUnterlassungsklage` beweist exakt, dass bei einer innerstaatlichen Unterlassungsklage trotz offenbarem Finanziererverstoß (Wettbewerber als Geldgeber) keine unionsrechtliche zwingende Finanzierungskontrolle über Art. 10 oder Art. 4 Abs. 3 greift (`= false`), während `art10Abs3_unterlassung_offen_konsistentMitArt10Abs1` die konsistente `.offen`-Behandlung nach Art. 10 Abs. 3 bei reinen Unterlassungsklagen belegt.

---

<a id="eu-bef-193"></a>
### EU-BEF-193 — Bindung schweigender Verbraucher im Opt-out-System an einen unfairen Vergleich bei bloß fakultativen Schutzoptionen

- **Rechtsakt / CELEX:** Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 11 Abs. 2 und 4 i.V.m. Art. 9 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung ab 2. 8. 2026 (`02020L1828-20260802`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbandsklagen/FinanzierungVerjaehrungVergleich.lean` (`theorem art11_optOutBindungAnUnfairenVergleich_ohneOptionen`, `theorem art11Abs2_zwingendeAblehnung_fuehrtZuFortsetzung`)
- **Externe Belege:** RL (EU) 2020/1828 (ELI `http://data.europa.eu/eli/dir/2020/1828/oj`), ErwG 43 und 53 (`32020L1828`).
- **Sachverhalt & Auslösefall (AK-3):** Während **Art. 11 Abs. 2 Satz 2** dem Gericht lediglich zwingend die Prüfung aufgibt, ob ein Vergleich *zwingendem nationalen Recht widerspricht oder nicht vollstreckbar ist* („Das Gericht oder die Verwaltungsbehörde prüft, ob es bzw. sie die Bestätigung eines Vergleichs ablehnen muss, der im Widerspruch zu zwingenden Bestimmungen des nationalen Rechts steht oder Bedingungen enthält, die nicht vollstreckbar sind, wobei die Rechte und Interessen aller Parteien, insbesondere die der betroffenen Verbraucher, berücksichtigt werden.“), gestaltet Art. 11 Abs. 2 Satz 3 die weitergehende inhaltliche **Unfairness-Kontrolle** bloß fakultativ („Die Mitgliedstaaten können Vorschriften erlassen, die es den Gerichten oder den Verwaltungsbehörden ermöglichen, die Bestätigung eines Vergleichs mit der Begründung abzulehnen, dass der Vergleich unfair ist.“). Ebenfalls bloß fakultativ ist das nachträgliche individuelle Ablehnungsrecht der Verbraucher nach Art. 11 Abs. 4 UAbs. 2 („Die Mitgliedstaaten können Vorschriften erlassen, durch die einzelne Verbraucher, die von der Verbandsklage und dem anschließenden Vergleich betroffen sind, die Möglichkeit erhalten, den Vergleich nach Absatz 1 anzunehmen oder abzulehnen.“). Kombiniert ein Mitgliedstaat diese Optionstrilogie — Opt-out nach Art. 9 Abs. 2 ohne Unfairness-Prüfung und ohne individuelles Vergleichs-Ablehnungsrecht —, wird ein untätig gebliebener inländischer Verbraucher an einen rechtmäßigen/vollstreckbaren, aber materiell *unfairen* Vergleich gebunden (`art11_optOutBindungAnUnfairenVergleich_ohneOptionen`).
- **Wirkung & Begründung (AK-2):** Ursache ist das ungesteuerte Zusammenspiel dreier nationaler Gestaltungsspielräume in Art. 9 Abs. 2, Art. 11 Abs. 2 Satz 3 und Art. 11 Abs. 4 UAbs. 2 (`U`). Die Wirkung ist `W2`, weil diese Lücke nur beim gleichzeitigen Fehlen beider Schutzoptionen in einem Opt-out-Regime entsteht und zwingendes Verbraucherschutzrecht sowie Rechtsmissbrauchskontrolle unberührt bleiben.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Öffnung gegenüber unterschiedlichen nationalen Zivilprozess- und Vergleichstraditionen (ErwG 43, 53). Wichtige Gegenregeln: (1) Bereits **Art. 11 Abs. 2 Satz 2** zwingt das Gericht zur Rechtmäßigkeits- und Vollstreckbarkeitsprüfung unter ausdrücklicher Berücksichtigung der Rechte und Interessen der betroffenen Verbraucher (bei zwingender Ablehnung läuft das Verfahren nach Art. 11 Abs. 3 fort, `art11Abs2_zwingendeAblehnung_fuehrtZuFortsetzung`); (2) ausländische Verbraucher benötigen stets ein ausdrückliches Opt-in nach **Art. 9 Abs. 3**; (3) **Art. 10 Abs. 2 Buchst. a** verbietet ungebührliche Drittfinanzierer-Einflussnahme auf Vergleiche, und **Art. 11 Abs. 5** lässt anderweitige nicht vom Vergleich umfasste Verbraucheransprüche unberührt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art11_optOutBindungAnUnfairenVergleich_ohneOptionen` beweist exakt die drei kumulativen Voraussetzungen der Bindungslücke (`unfairnessAblehnungAktiviert = false`, `optOutVerfuegbarArt11Abs4 = false`, Opt-out nach Art. 9 Abs. 2, während das Gericht unter Art. 11 Abs. 2 Satz 2 keinen Verstoß gegen zwingendes Recht feststellt) und kontrastiert den Gegenfall mit aktiviertem Unfairness-Schutz (`istBestaetigt = false`).

---

<a id="eu-bef-194"></a>
### EU-BEF-194 — Zeitliche Übergangsspaltung am 25. 6. 2023 zwischen Klageerhebung (Art. 22 Abs. 1) und Verstoßdatum (Art. 22 Abs. 3)

- **Rechtsakt / CELEX:** Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 22 Abs. 1 und 3 i.V.m. Art. 16
- **Fassung / Stand:** Konsolidierte Fassung ab 2. 8. 2026 (`02020L1828-20260802`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbandsklagen/FinanzierungVerjaehrungVergleich.lean` (`theorem uebergangsSpaltung_art22Abs1_vs_abs3`, `theorem art22Abs3_verstossDatum_grenzeAllgemein`, `theorem art22Abs3_dauerverstoss_lesartenDivergenz`, `theorem art22_stichtag_beidseitigeGrenzwerte`)
- **Externe Belege:** RL (EU) 2020/1828 ErwG 65–66 (`32020L1828`: *„Damit Rechtssicherheit gewährleistet ist“*; ELI `http://data.europa.eu/eli/dir/2020/1828/oj`). Prüftermin richtet sich nach dem Ablauf der jeweiligen mitgliedstaatlichen Verjährungsfristen für vor dem 25. 6. 2023 begonnene Verstöße.
- **Sachverhalt & Auslösefall (AK-3):** Art. 22 Abs. 1 ordnet die Anwendung der neuen Verbandsklageregeln prozessual für alle Klagen an, „die am 25. Juni 2023 oder danach erhoben werden.“ Demgegenüber bindet Art. 22 Abs. 3 Satz 1 die Verjährungshemmung des Art. 16 („lediglich auf Abhilfeansprüche aufgrund von Verstößen gemäß Artikel 2 Absatz 1 angewendet werden, die am 25. Juni 2023 oder danach erfolgt sind.“) an den materiellen **Verstoßzeitpunkt**. Wird ab dem 25. 6. 2023 zulässig eine Verbandsklage wegen eines vor diesem Stichtag abgeschlossenen Verstoßes (etwa am 24. 6. 2023) erhoben, greift das Verbandsklageverfahren nach Abs. 1, die unionsrechtliche Verjährungshemmung nach Art. 16 greift jedoch **nicht** (`uebergangsSpaltung_art22Abs1_vs_abs3`). Bei Dauerverstößen über den Stichtag hinweg spaltet sich zusätzlich die Einordnung zwischen abschnittsweiser Erfassung ab 25. 6. 2023 und einheitlichem Erstbeginn nach ErwG 66 (`art22Abs3_dauerverstoss_lesartenDivergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste zweispurige Stichtagskante (`24. 6. 2023` vs. `25. 6. 2023`, `G`) zwischen Verfahrensöffnung (Abs. 1) und Rückwirkungsverbot bei Verjährungsfristen (Abs. 3). Die Wirkung ist `W2`, da ErwG 66 diese Spaltung aus Gründen der Rechtssicherheit ausdrücklich trägt und Abs. 3 Satz 2 fortbestehende nationale Hemmungsregeln schützt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Entscheidung nach Art. 22 Abs. 3 Satz 2 i.V.m. ErwG 66 (*Damit Rechtssicherheit gewährleistet ist*): bereits vor dem 25. 6. 2023 geltende nationale Hemmungs- oder Unterbrechungsvorschriften bleiben unberührt anwendbar, und die exakte Klagedatums- sowie Verstoßdatumsgrenze gilt beidseitig (`art22_stichtag_beidseitigeGrenzwerte`, `art22Abs3_verstossDatum_grenzeAllgemein`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist sowohl die beidseitige Kante am `20230624`/`20230625` (`art22_stichtag_beidseitigeGrenzwerte`, `art22Abs3_verstossDatum_grenzeAllgemein`) als auch die konkrete Spaltung für einheitliche Altverstöße (`uebergangsSpaltung_art22Abs1_vs_abs3`) und das offene Auseinanderfallen bei Dauerverstößen über `LesartDauerverstossArt22Abs3` (`art22Abs3_dauerverstoss_lesartenDivergenz`).

---

<a id="eu-bef-195"></a>
### EU-BEF-195 — Eintägige Stichtags-Überschneidung am 20. November 2026 („bestehen am“ vs. „ab dem“)

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (EU) 2023/2225 (`02023L2225-20231030`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 2 vs. Art. 48 Abs. 1 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 10. 2023 (`02023L2225-20231030`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherkredit/GeltungUndAusnahmen.lean` (`theorem stichtag_20261120_und_altvertrag_asymmetrie_art47`)
- **Externe Belege:** Englische Fassung von Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 2 (*„existing on 20 November 2026“*) sowie französische Fassung (*„en cours le 20 novembre 2026“*) aus ELI `http://data.europa.eu/eli/dir/2023/2225/oj` (alle drei Sprachfassungen identisch).
- **Sachverhalt & Auslösefall (AK-3):** Gemäß Art. 48 Abs. 1 UAbs. 2 wenden die Mitgliedstaaten die neuen Umsetzungsgesetze „ab dem 20. November 2026 an.“ Zugleich nimmt Art. 2 Abs. 2 Buchst. l „Kreditverträge, die am 20. November 2026 bestehen“ (abgesehen von unbefristeten Altverträgen) aus, und Art. 47 UAbs. 2 lässt für „Kreditverträge, die am 20. November 2026 bestehen“ weiter die RL 2008/48/EG gelten — während Art. 47 UAbs. 1 die RL 2008/48/EG bereits „mit Wirkung vom 20. November 2026“ aufhebt. Bei Neuabschlüssen exakt im Tagesverlauf des 20. 11. 2026 kollidieren beide Zeitangaben (`stichtag_20261120_und_altvertrag_asymmetrie_art47`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine punktuelle Übergangsüberlappung am Stichtag selbst (`K`, nicht sprachfassungsbedingt, da DE, EN und FR übereinstimmen). Die Wirkung bleibt `W2`, weil systematisch-teleologisch ein nahtloser Übergang beabsichtigt ist („bestehen am“ im Sinne von bestehend zu Tagesbeginn/vor dem 20. 11. 2026) und nationale Umsetzungsgesetze den genauen Zeitpunkt typischerweise klarstellen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei Auslegung von Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 2 i.V.m. Art. 47 UAbs. 1 und Art. 48 Abs. 1 UAbs. 2 spricht der systematische Zusammenhang dafür, nur bereits vor dem 20. 11. 2026 geschlossene („bereits bestehende“) Verträge unter die Altvertragsausnahme zu fassen, sodass am 20. 11. 2026 geschlossene Verträge ab dem ersten Geltungstag einheitlich dem Neurecht unterliegen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt beide Lesarten explizit über `LesartStichtag20261120` (`.bestehendVorTagesbeginn` vs. `.bestehendEinschliesslichStichtag`) ohne stilles Abschneiden am `20261120` (`stichtag_20261120_und_altvertrag_asymmetrie_art47`).

---

<a id="eu-bef-196"></a>
### EU-BEF-196 — Asymmetrische Teilgeltung für unbefristete Altverträge (Art. 24 Abs. 3–4 vs. fehlender Verweis auf Art. 25 Abs. 4–5)

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (EU) 2023/2225 (`02023L2225-20231030`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 3 i.V.m. Art. 24 Abs. 3–4 vs. Art. 25 Abs. 4–5
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 10. 2023 (`02023L2225-20231030`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherkredit/GeltungUndAusnahmen.lean` (`theorem stichtag_20261120_und_altvertrag_asymmetrie_art47`, `theorem altvertrag_ausnahmen_vorrang_und_rl2008_48_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Gemäß Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 3 gilt für bestehende unbefristete Kreditverträge ein selektiver Auszug der CCD2 („gelten jedoch die Artikel 23 und 24, Artikel 25 Absatz 1 Satz 2 und Absatz 2 sowie die Artikel 28 und 39“). Dadurch werden die Nachinformations- und Schwellenpflichten für Sollzinssatzänderungen nach Art. 24 **gesamt** (einschließlich Abs. 3–4) sofort auf unbefristete Altverträge übertragen, während von Art. 25 (Überziehungsmöglichkeiten) gezielt nur Absatz 1 Satz 2 und Absatz 2 übergeleitet werden — nicht aber die neuen Schutzvorschriften in Art. 25 Abs. 4–5 (`stichtag_20261120_und_altvertrag_asymmetrie_art47`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine ungleichmäßige Rückwirkung im Übergangskatalog des Art. 47 UAbs. 3 (`K`). Die Wirkung ist `W2`, weil diese Auswahl abschließend im Gesetzestext angelegt ist und sachliche Bereichsausnahmen (wie grundpfandrechtliche Kredite oder Über-100-000-EUR-Altverträge) vorgehen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Stichtags- und Übergangsauswahl. Wichtigste Gegenregel: Nach der Vorrangstruktur des Art. 2 Abs. 2 Buchst. a–k greift Art. 47 UAbs. 3 nur bei Altverträgen, die **nicht** schon sachlich von der CCD2 ausgenommen sind — ein unbefristeter Hypothekenkredit oder Altvertrag > 100 000 EUR wird durch Art. 47 UAbs. 3 also nicht plötzlich den Art. 23, 24, 28, 39 unterworfen (`altvertrag_ausnahmen_vorrang_und_rl2008_48_grenzen`). Für übrige Altverträge gilt im Übrigen RL 2008/48/EG weiter (Art. 47 UAbs. 2).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell leitet die unbefristet fortgeltenden Artikel direkt aus dem zitierten Katalog `katalogArt47UAbs3` ab (mit bewiesener Duplikatfreiheit) und prüft sachliche Bereichsausnahmen strikt vor den Übergangsregeln (`altvertrag_ausnahmen_vorrang_und_rl2008_48_grenzen`).

---

<a id="eu-bef-197"></a>
### EU-BEF-197 — BNPL- und Forderungskauf-Asymmetrie zwischen 50-Tage- (UAbs. 1) und 14-Tage-Ausnahme (UAbs. 2)

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (EU) 2023/2225 (`02023L2225-20231030`, `32023L2225`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. h UAbs. 1 vs. UAbs. 2 i.V.m. Art. 43 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 10. 2023 (`02023L2225-20231030`) & Erstfassung (`32023L2225`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherkredit/GeltungUndAusnahmen.lean` (`theorem bnpl_grenzen_14_15_50_51_tage`, `theorem bnpl_forderungskauf_asymmetrie_abs2h`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 2 Buchst. h UAbs. 1 nimmt zins- und gebührenfreie Lieferanten-Zahlungsaufschübe bis 50 Tage grundsätzlich aus, sofern „ohne dass ein Dritter einen Kredit anbietet“. Demgegenüber verengt UAbs. 2 die Ausnahme für Nicht-KMU-Anbieter, die Dienste der Informationsgesellschaft im Fernabsatz anbieten (und zwar anbieterbezogen auch für deren stationäre Zahlungsaufschübe!), auf 14 Tage und verschärft Ziff. i ausdrücklich auf „ein Dritter bietet weder einen Kredit an noch erwirbt ein Dritter ein Zahlungsanspruch“. Verkauft ein KMU oder ein rein stationärer Händler eine 50-Tage-Kaufpreisforderung nach Vertragsschluss an einen Factoring-/BNPL-Dritten (ohne eigenes Kreditangebot des Dritten vorab), greift nach dem Wortlaut von UAbs. 1 die Bereichsausnahme weiterhin, während identische Modelle bei Online-Nicht-KMU bereits ab Tag 1 unter CCD2 fallen (`bnpl_grenzen_14_15_50_51_tage`, `bnpl_forderungskauf_asymmetrie_abs2h`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine asymmetrische Fassung der Drittbeteiligungsklausel (`L`). Die Wirkung bleibt `W2`, weil ErwG 16 und 17 (`32023L2225`) die gezielte Begrenzung auf große Online-Anbieter belegen und Art. 43 Abs. 2 Umgehungsgestaltungen entgegentritt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Differenzierung laut ErwG 16–17 (`32023L2225`). Zentraler Schutzmechanismus ist das **Umgehungsverbot** in Art. 43 Abs. 2 („Die Mitgliedstaaten stellen sicher, dass die zur Umsetzung dieser Richtlinie erlassenen Bestimmungen nicht durch eine besondere Gestaltung der Verträge umgangen werden können.“): Ist der Forderungskauf von vornherein als wirtschaftliches BNPL-Dreiecksgeschäft angelegt, bleibt das Ergebnis offen und gerichtlich als Umgehung angreifbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die exakten Schwellen `14` vs. `15` Tage und `50` vs. `51` Tage (`bnpl_grenzen_14_15_50_51_tage`) sowie beide Auslegungslesarten zum Forderungskauf unter UAbs. 1 explizit über `LesartForderungskaufAbs2h` ab (`.wortlautOhneForderungskaufKlausel` → `.nein` vs. `.umgehungsverbotArt43Abs2` → `.offen`, `bnpl_forderungskauf_asymmetrie_abs2h`).

---

<a id="eu-bef-198"></a>
### EU-BEF-198 — „Recht auf Vergessenwerden“ in Art. 14 Abs. 4 auf onkologische Erkrankungen beschränkt mit 0–15-Jahres-Umsetzungsspanne (ohne horizontale Direktwirkung)

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (EU) 2023/2225 (`02023L2225-20231030`, `32023L2225`)
- **Normstelle:** Art. 14 Abs. 4 i.V.m. Art. 18 Abs. 3 Satz 3, Art. 19 Abs. 5 und ErwG 48
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 10. 2023 (`02023L2225-20231030`) & Erstfassung (`32023L2225`), Stand 10. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherkredit/KreditwuerdigkeitUndWerbung.lean` (`theorem krebs_vergessen_grenze_15_jahre_und_systemkontrast`)
- **Externe Belege:** EuGH, Urteil vom 14. 7. 1994, *Faccini Dori*, Rs. C-91/92, ECLI:EU:C:1994:292 (keine horizontale unmittelbare Wirkung von Richtlinien zwischen Privaten).
- **Sachverhalt & Auslösefall (AK-3):** Art. 14 Abs. 4 verbietet die Verwendung personenbezogener Daten bei kreditbezogenen Versicherungspolicen gezielt nur für „die Diagnose onkologischer Erkrankungen der Verbraucher nach einem von den Mitgliedstaaten festzulegenden Zeitraum, der 15 Jahre nach Beendigung der medizinischen Behandlung der Verbraucher nicht überschreitet“ (`ErwG 48`). Andere ausgeheilte schwere Vorerkrankungen (z. B. Herz-Kreislauf-, Autoimmun- oder psychische Erkrankungen) fallen nicht unter Art. 14 Abs. 4, während nationale Versicherungs-Gesetzgeber den Zeitraum frei zwischen 0 und 15 Jahren festlegen können (`krebs_vergessen_grenze_15_jahre_und_systemkontrast`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine enge sachliche Grenzziehung im Richtlinientext (`L`). Die Wirkung ist `W2`, weil ErwG 48 (`32023L2225`) die gezielte Begrenzung auf Krebsüberlebende als bewusste politische Kompromissentscheidung belegt und ergänzende Datenschutzschranken bei der Kreditwürdigkeitsprüfung greifen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste sektorspezifische Kompromissregelung (ErwG 48 `32023L2225`). Wichtige Gegenregeln: (1) Für die **Kreditwürdigkeitsprüfung selbst** (Art. 18 Abs. 3 Satz 1, Art. 19 Abs. 5) sind besondere Kategorien personenbezogener Daten im Sinne von Art. 9 Abs. 1 DSGVO (also sämtliche Gesundheitsdaten, nicht nur onkologische Diagnosen) strikt ausgeschlossen (`krebs_vergessen_grenze_15_jahre_und_systemkontrast`); (2) bei vertragswidrigem nationalem Überschreiten der 15-Jahres-Höchstgrenze wirkt die Richtlinie zwischen Verbraucher und privatem Versicherer mangels horizontaler Direktwirkung (*Faccini Dori*) nicht unmittelbar (`.offen`: Staatshaftung / richtlinienkonforme Auslegung nationalen Rechts).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `krebs_vergessen_grenze_15_jahre_und_systemkontrast` trennt exakt zwischen zulässiger Fristsetzung (`≤ 15`), nicht-onkologischen Vorerkrankungen, fehlender horizontaler Direktwirkung bei nationaler Frist `> 15` (`.offen`) sowie dem strikten Art.-9-DSGVO-Verbot in Art. 18/19.

---

<a id="eu-bef-199"></a>
### EU-BEF-199 — Fehlende 4-%-/2-Mio.-EUR-Mindesthöchstgrenze für CPC-Geldbußen in Art. 44 Abs. 2 CCD2 gegenüber der Omnibus-Regel (VRRL Art. 24 Abs. 3–4)

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (`02023L2225-20231030`, `32023L2225`) & Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** CCD2 Art. 44 Abs. 2 vs. VRRL Art. 24 Abs. 3–4
- **Fassung / Stand:** CCD2 (`02023L2225-20231030`, ErwG 91 `32023L2225`) & VRRL konsolidiert 27. 9. 2026 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/02023L2225-20231030.txt` (Art. 44 Abs. 1–2 CCD2), `sources/extracts/32023L2225.txt` (ErwG 91 CCD2), `sources/extracts/02011L0083-20260927.txt` (Art. 24 Abs. 3–4 VRRL)
- **Externe Belege:** Kommissionsvorschlag COM(2021) 347 final vom 30. 6. 2021 (`52021PC0347`, Art. 44 Abs. 2 des Vorschlags sah noch eine 4-%-Jahresumsatz-Untergrenze vor, die im Gesetzgebungsverfahren entfiel); Omnibus-Richtlinie (EU) 2019/2161.
- **Sachverhalt & Auslösefall (AK-3):** Für weitverbreitete CPC-Verstöße nach Art. 21 VO (EU) 2017/2394 übernimmt Art. 44 Abs. 2 CCD2 zwar die verfahrensrechtliche Grundstruktur („entweder Geldbußen im Verwaltungsverfahren verhängt werden können oder gerichtliche Verfahren zur Verhängung von Geldbußen eingeleitet werden können oder beides erfolgen kann.“), streicht jedoch anders als der ursprüngliche Kommissionsvorschlag COM(2021) 347 final und anders als Art. 24 Abs. 3–4 VRRL („wobei sich der Höchstbetrag solcher Geldbußen auf mindestens 4 % des Jahresumsatzes des Unternehmers in dem (den) betreffenden Mitgliedstaat(en) beläuft.“) jede bezifferte Umsatz- oder Euro-Mindesthöchstgrenze (4 % / 2 Mio. EUR).
- **Wirkung & Begründung (AK-2):** Ursache ist der gesetzgeberische Verzicht auf harmonisierte Geldbußenbeträge bei fortbestehendem nationalem Spielraum (`U`). Die Wirkung bleibt `W2`, weil mitgliedstaatliche Umsetzungen unterschiedliche Höchstbeträge vorsehen können, Art. 44 Abs. 1 jedoch ausdrücklich Sanktionen verlangt, die „wirksam, verhältnismäßig und abschreckend sein“ müssen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gesetzgebungsentscheidung zwischen Kommissionsvorschlag (COM(2021) 347) und endgültigem Text des Art. 44 Abs. 2 / ErwG 91 (`32023L2225`). Gegenregel ist Art. 44 Abs. 1 (Pflicht zu wirksamen, verhältnismäßigen und abschreckenden Sanktionen) sowie die Möglichkeit nationaler Behörden, auch im Rahmen von Art. 21 VO (EU) 2017/2394 empfindliche Geldbußen nach nationalem Recht zu verhängen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Systemvergleich (`B2`) zwischen den offiziellen Extrakten von CCD2 und VRRL; `WiderrufUndRueckzahlung.lean` (`sanktionsrahmenKonformArt44` vs. `sanktionsrahmenKonformVrrlArt24Abs3_4`) bildet diese Divergenz strukturell ab.

---

<a id="eu-bef-200"></a>
### EU-BEF-200 — Abgesenkte Automatisierungsschwelle in Art. 18 Abs. 8 CCD2 gegenüber Art. 22 DSGVO (schützendere Sonderregel) & Stichtagsvorrang vor AI Act

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (`02023L2225-20231030`, `32023L2225`), DSGVO (`02016R0679-20160504`) & AI Act (`02024R1689-20260727`)
- **Normstelle:** CCD2 Art. 18 Abs. 8 vs. DSGVO Art. 22 Abs. 1 und AI Act Art. 86 Abs. 3, Art. 113 Buchst. c Ziff. i, Anhang III Nr. 5 Buchst. b
- **Fassung / Stand:** CCD2 (`02023L2225-20231030`, `32023L2225`), DSGVO (`02016R0679-20160504`) & AI Act konsolidiert 27. 7. 2026 (`02024R1689-20260727`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherkredit/KreditwuerdigkeitUndWerbung.lean` (`theorem art18_abs8_vs_dsgvo_art22_teilautomatisierung`, `theorem ai_act_hochrisiko_unabhaengig_und_stichtag_20271202`), `EuLawLean/DSGVO/Betroffenenrechte.lean` (`theorem art22_automatisierte_entscheidungen_beispiele`)
- **Externe Belege:** EuGH, Urteil vom 7. 12. 2023, *SCHUFA Holding (Scoring)*, Rs. C-634/21, ECLI:EU:C:2023:957.
- **Sachverhalt & Auslösefall (AK-3):** Während das Verbot und die Schutzrechte des **Art. 22 Abs. 1–3 DSGVO** tatbestandlich eine „ausschließlich auf einer automatisierten Verarbeitung“ beruhende Entscheidung voraussetzen (bei bloßer menschlicher Endkontrolle nicht ausgelöst; im Fall des bloßen Abnickens ohne inhaltlichen Spielraum offen, `art22_automatisierte_entscheidungen_beispiele`), greift **Art. 18 Abs. 8 CCD2** bereits, „Für den Fall, dass die Kreditwürdigkeitsprüfung eine automatisierte Verarbeitung personenbezogener Daten beinhaltet“. Bei teilautomatisierter Kreditwürdigkeitsprüfung mit substanzieller menschlicher Zwischenentscheidung greift Art. 22 Abs. 1 DSGVO nicht, wohl aber bereits das Recht auf menschliches Eingreifen, Erläuterungen, Darlegung und Überprüfung nach Art. 18 Abs. 8 CCD2 (`art18_abs8_vs_dsgvo_art22_teilautomatisierung`). Zugleich tritt die Hochrisiko-Regulierung des AI Act für Bonitätssysteme (Anhang III Nr. 5 Buchst. b) gemäß Art. 113 Buchst. c Ziff. i idF VO (EU) 2026/1744 erst am 2. 12. 2027 (über ein Jahr nach CCD2 am 20. 11. 2026) in Geltung (`ai_act_hochrisiko_unabhaengig_und_stichtag_20271202`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Schutzabstufung zwischen sektoralem Verbraucherkreditrecht und horizontalem Datenschutz-/KI-Recht (`K`). Die Wirkung ist `W2`, weil hierdurch zugunsten der Verbraucher eine **schützendere Sonderregel** (kein Nachteil/Schutzdefizit) entsteht, Normadressaten aber drei unterschiedliche Schwellen und Stichtage nebeneinander beachten müssen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gestaltung (ErwG 56 `32023L2225`); zwei Systemgrenzen klären das Verhältnis: (1) Für reine externe Scoring-Auskunfteien ohne Kreditentscheidung gilt weiterhin EuGH *SCHUFA* zu Art. 22 DSGVO; (2) innerhalb des Anwendungsbereichs von Art. 18 Abs. 8 Buchst. a CCD2 tritt das Erläuterungsrecht aus **Art. 86 Abs. 3 AI Act** nach eigener Subsidiaritätsklausel („Dieser Artikel gilt nur insoweit, als das Recht gemäß Absatz 1 nicht anderweitig im Unionsrecht festgelegt ist.“) zurück (`ai_act_hochrisiko_unabhaengig_und_stichtag_20271202`). ErwG 56 CCD2 verweist dabei historisch noch auf den AI-Act-Kommissionsvorschlag.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das CCD2-Modell importiert unmittelbar `EuLawLean.DSGVO.Betroffenenrechte` (`art22EntscheidungZulaessig`) ohne duplizierte Tabelle (`art18_abs8_vs_dsgvo_art22_teilautomatisierung`) und prüft AI Act Anhang III Nr. 5 Buchst. b (einschließlich Betrugserkennungsausnahme) unabhängig von der CCD2-Anwendbarkeit (`ai_act_hochrisiko_unabhaengig_und_stichtag_20271202`).

---

<a id="eu-bef-201"></a>
### EU-BEF-201 — Fernabsatz-Finanzdienstleistungen unterliegen ab 19. 6. 2026 nicht der Button-Lösung des Art. 8 Abs. 2

- **Rechtsakt / CELEX:** Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** Art. 3 Abs. 1b i.V.m. Art. 8 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 9. 2026 inkl. RL (EU) 2023/2673 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherrechte/GeltungUndInformation.lean` (`theorem art3_1b_finanzdienstleistung_ohne_button_loesung`)
- **Externe Belege:** Richtlinie (EU) 2023/2673 des Europäischen Parlaments und des Rates vom 22. 11. 2023, ABl. L 2023/2673 vom 28. 11. 2023 (Einfügung von Art. 3 Abs. 1b und Art. 16a–16e mit Geltungsbeginn 19. 6. 2026).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 1b UAbs. 1 zählt für Fernabsatzverträge über die Erbringung von Finanzdienstleistungen (ab 19. 6. 2026) die anwendbaren Vorschriften abschließend auf („gelten nur die Artikel 1 und 2, Artikel 3 Absätze 2, 5 und 6, Artikel 4, Artikel 6a, Artikel 8 Absatz 6, Artikel 11a, die Artikel 16a bis 16e“ und einzelne Schlussbestimmungen). Während aus Artikel 8 ausdrücklich nur Absatz 6 für anwendbar erklärt wird, bleibt Art. 8 Abs. 2 — die allgemeine Button-Lösung mit gesetzlicher Nichtbindung bei fehlender Beschriftung „zahlungspflichtig bestellen“ — bei Online-Finanzdienstleistungsverträgen unanwendbar (`art3_1b_finanzdienstleistung_ohne_button_loesung`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine asymmetrische sektorale Verweisliste (`K`). Die Wirkung ist `W2`, weil der Richtliniengeber bewusst ein gesondertes vorvertragliches Schutz- und Interface-Regime (Art. 16a–16e) für Finanzdienstleistungen geschaffen hat statt Art. 8 Abs. 2 UAbs. 2 zu übernehmen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Systementscheidung der Richtlinie (EU) 2023/2673. Gegenregeln: Finanzdienstleister unterliegen den detaillierten Informationspflichten des Art. 16a, der Pflicht zu angemessenen Erläuterungen (Art. 16d) sowie dem Schutz vor irreführenden Online-Benutzeroberflächen/Dark Patterns (Art. 16e); eine zivilrechtliche Nichtbindungsfolge vergleichbar Art. 8 Abs. 2 UAbs. 2 fehlt dort aber unionsrechtlich.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art3_1b_finanzdienstleistung_ohne_button_loesung` beweist exakt die abgeschlossene Verweisliste des Art. 3 Abs. 1b UAbs. 1 gegenüber der allgemeinen Button-Pflicht des Art. 8 Abs. 2.

---

<a id="eu-bef-202"></a>
### EU-BEF-202 — Fehlende Widerrufsfunktion (Art. 11a) ohne zivilrechtliche Fristhemmung im allgemeinen Regime vs. Art. 16a/16b bei Finanzdienstleistungen

- **Rechtsakt / CELEX:** Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** Art. 11a i.V.m. Art. 6 Abs. 1 Buchst. h, Art. 10, Art. 16a Abs. 1 Buchst. s und Art. 16b Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 9. 2026 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherrechte/Widerrufsrecht.lean` (`theorem art11a_widerrufsfunktion_und_lesarten`, `theorem art11a_finanzdienstleistung_unabhaengig_von_lesart`)
- **Externe Belege:** Richtlinie (EU) 2023/2673, ABl. L 2023/2673 vom 28. 11. 2023 (Einführung des Art. 11a zum 19. 6. 2026 für Online-Benutzeroberflächen).
- **Sachverhalt & Auslösefall (AK-3):** Art. 11a verpflichtet Unternehmer bei Fernabsatzverträgen über eine Online-Benutzeroberfläche zur Bereitstellung einer leicht zugänglichen elektronischen Widerrufsfunktion. Im allgemeinen Regime verlängert Art. 10 die Widerrufsfrist jedoch ausdrücklich nur bei fehlender Information über das Widerrufsrecht „gemäß Artikel 6 Absatz 1 Buchstabe h“ — das bloße Fehlen der Widerrufsfunktion nach Art. 11a löst nach dem reinen Wortlaut keine automatische Fristhemmung aus (`art11a_widerrufsfunktion_und_lesarten`). Im Finanzdienstleistungs-Fernabsatz dagegen verpflichtet Art. 16a Abs. 1 Buchst. s ausdrücklich auch auf „Informationen über das Bestehen und die Platzierung der Widerrufsfunktion nach Artikel 11a“, sodass ein Informationsmangel hier über Art. 16b Abs. 1 UAbs. 2 Buchst. b und UAbs. 3 unmittelbar den Fristbeginn hemmt (`art11a_finanzdienstleistung_unabhaengig_von_lesart`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine ungleiche zivilrechtliche Verzahnung der neuen Widerrufsfunktion (`U`). Die Wirkung ist `W2`, weil Verstöße gegen Art. 11a jedenfalls mitgliedstaatliche Sanktionen nach Art. 24 auslösen und im allgemeinen Regime eine Einordnung als Informationsmangel nach Art. 6 Abs. 1 Buchst. h im Rahmen der Umsetzung/Auslegung möglich bleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Sanktionierungsstruktur der RL (EU) 2023/2673 ohne ausdrückliche Zivilrechtsfolge in Art. 10/11a für Standardverträge. Gegenregeln: (1) Bei Nichtbereitstellung der Funktion nach Art. 11a greifen behördliche/wettbewerbsrechtliche Sanktionen nach Art. 24; (2) die vorvertragliche Pflicht in Art. 6 Abs. 1 Buchst. h verlangt bei Vorliegen einer Widerrufsfunktion ebenfalls die Angabe von Bedingungen und Verfahren, sodass ein fehlender Hinweis darauf eine Fristverlängerung nach Art. 10 tragen kann (alternative Lesart in `LesartArt11aOhneFunktion`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt sauber zwischen beiden Regimen und beweist sowohl die lesartenabhängige Behandlung im allgemeinen Fernabsatz (`art11a_widerrufsfunktion_und_lesarten`) als auch die eindeutige Kopplung bei Finanzdienstleistungen über Art. 16a Abs. 1 Buchst. s / Art. 16b Abs. 1 (`art11a_finanzdienstleistung_unabhaengig_von_lesart`).

---

<a id="eu-bef-203"></a>
### EU-BEF-203 — Datenbezahlte digitale Inhalte und Dienste erlöschen beim Widerrufsrecht ohne Verbrauchereinwilligung und Bestätigung

- **Rechtsakt / CELEX:** Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** Art. 16 Abs. 1 Buchst. a und m i.V.m. Art. 3 Abs. 1a
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 9. 2026 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherrechte/FolgenUndAusnahmen.lean` (`theorem art16_m_und_a_entgelt_vs_datenbezahlung`)
- **Externe Belege:** RL (EU) 2019/2161 vom 27. 11. 2019, ABl. L 328 vom 18. 12. 2019, S. 7 (Einfügung von Art. 3 Abs. 1a); Gegenregel/Flankierung über DSGVO (`02016R0679-20160504`) Art. 7 Abs. 3 (jederzeitiger Widerruf der Einwilligung) und Art. 17 Abs. 1 Buchst. b (Löschungsanspruch, vgl. `EuLawLean/DSGVO/Betroffenenrechte.lean`).
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 3 Abs. 1a gilt die Verbraucherrechte-RL für digitale Dienste und nicht auf körperlichem Datenträger gelieferte digitale Inhalte auch dann, wenn der Verbraucher statt eines Preises personenbezogene Daten bereitstellt oder sich hierzu verpflichtet. Die Schutzvoraussetzungen für den vorzeitigen Verlust des Widerrufsrechts in Art. 16 Abs. 1 Buchst. a (vorherige ausdrückliche Zustimmung, Kenntnisnahme des Verlusts bei Dienstleistungen) und Buchst. m (Zustimmung, Kenntnisnahme und Bestätigung gemäß Art. 7 Abs. 2 / Art. 8 Abs. 7 bei digitalen Inhalten) gelten jedoch ausdrücklich nur, „sofern der Vertrag den Verbraucher zur Zahlung verpflichtet“ — nicht bei bloßer Datenbezahlung (`art16_m_und_a_entgelt_vs_datenbezahlung`).
- **Wirkung & Begründung (AK-2):** Ursache ist die Kopplung der formellen Verlustschranken an eine Geldzahlungsverpflichtung trotz Erstreckung des Anwendungsbereichs in Art. 3 Abs. 1a (`K`). Die Wirkung ist `W2`, weil diese Differenzierung von RL (EU) 2019/2161 bewusst getroffen wurde und das Datenschutzrecht die wesentliche Gegensteuerung übernimmt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Differenzierung durch RL (EU) 2019/2161 (weil bei bloßer Datenbezahlung kein Zahlungs-Wertersatz nach Art. 14 Abs. 4 droht). Als zentrale Gegenregel außerhalb der VRRL sichert die DSGVO über Art. 7 Abs. 3 den jederzeitigen kostenfreien Widerruf der datenschutzrechtlichen Einwilligung und über Art. 17 Abs. 1 Buchst. b die Löschung der bereitgestellten personenbezogenen Daten (`art17LoeschungAnspruch` in `EuLawLean/DSGVO/Betroffenenrechte.lean`); bei dennoch bestehendem VRRL-Widerruf greifen zudem die Daten-Nutzungsverbote des Art. 13 Abs. 4–8.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art16_m_und_a_entgelt_vs_datenbezahlung` beweist unmittelbar den Gegensatz zwischen entgeltpflichtigen Verträgen (mit Einwilligungs-, Kenntnisnahme- und Bestätigungspflicht) und rein datenbezahlten Verträgen nach Art. 16 Abs. 1 Buchst. a und m; die parallele DSGVO-Gegenregel ist im DSGVO-Modul separat formalisiert.

---

<a id="eu-bef-204"></a>
### EU-BEF-204 — Ewiges Widerrufsrecht ohne Belehrung (VRRL Art. 16b Abs. 1; CCD2 Art. 26 Abs. 2) sowie 12-Monate-plus-14-Tage-Kappung und fehlende Erfüllungsschranke in CCD2

- **Rechtsakt / CELEX:** Verbraucherrechte-RL (`02011L0083-20260927`) & Verbraucherkredit-RL (`02023L2225-20231030`)
- **Normstelle:** Art. 16b Abs. 1 UAbs. 1 und UAbs. 3 i.V.m. Art. 10 Abs. 1; CCD2 Art. 26 Abs. 2
- **Fassung / Stand:** VRRL konsolidiert 27. 9. 2026 (`02011L0083-20260927`) & CCD2 konsolidiert 30. 10. 2023 (`02023L2225-20231030`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherrechte/Widerrufsrecht.lean` (`theorem art10_vs_art16b_systembruch_und_altersversorgung`, `theorem art16b_abs2c_und_abs6_grenzen`), `EuLawLean/Verbraucherkredit/WiderrufUndRueckzahlung.lean` (`theorem widerruf_12m_plus_14d_hart_vs_unbelehrt_ewig`)
- **Externe Belege:** EuGH, Urteil vom 9. 9. 2021, *Volkswagen Bank u. a.*, verb. Rs. C-33/20, C-155/20 und C-187/20, ECLI:EU:C:2021:736, sowie Urteil vom 21. 12. 2023, *BMW Bank u. a.*, verb. Rs. C-38/21, C-47/21 und C-232/21, ECLI:EU:C:2023:1010; sektorale Spezialregeln in Art. 186 RL 2009/138/EG und Art. 14 RL 2014/17/EU.
- **Sachverhalt & Auslösefall (AK-3):** Im allgemeinen Fernabsatzrecht endet das Widerrufsrecht bei unterlassener Widerrufsbelehrung nach Art. 10 Abs. 1 spätestens zwölf Monate nach Ablauf der regulären Widerrufsfrist (d. h. nach insgesamt 12 Monaten + 14 Tagen bzw. + 30 Tagen bei Haustür-/Ausflugs-Verlängerung). Für Fernabsatz-Finanzdienstleistungen bestimmt Art. 16b Abs. 1 UAbs. 3 Satz 2 dagegen bei fehlender Belehrung gemäß Art. 16a Abs. 1 Buchst. p ausdrücklich ein **unbefristetes** („ewiges“) Widerrufsrecht. Zugleich deckelt Art. 16b Abs. 1 UAbs. 3 Satz 1 die Frist bei sonstigen Informationsmängeln auf „zwölf Monate und 14 Tage nach Abschluss des Fernabsatzvertrags“, obwohl die reguläre Frist für Verträge über die Altersversorgung von Einzelpersonen nach UAbs. 1 Satz 2 „30 Kalendertage“ beträgt — ein Verstoß führt rechnerisch zu einer geringeren Gesamtdauer (12 Mon. + 14 T. statt 12 Mon. + 30 T.) (`art10_vs_art16b_systembruch_und_altersversorgung`). Parallel führt die Verbraucherkreditrichtlinie (EU) 2023/2225 (CCD2) in Art. 26 Abs. 2 erstmals ebenfalls eine Höchstfrist von „12 Monate und 14 Tage nach Abschluss des Kreditvertrags“ bei fehlenden Vertragsbedingungen/Informationen ein, nimmt die fehlende Belehrung nach Art. 21 Abs. 1 UAbs. 1 Buchst. p („Dies gilt nicht, wenn der Verbraucher nicht gemäß Artikel 21 Absatz 1 Unterabsatz 1 Buchstabe p über sein Widerrufsrecht belehrt wurde.“) hiervon jedoch wieder aus — und verzichtet im Gegensatz zu VRRL Art. 16b Abs. 2 Buchst. c („Verträge, die auf ausdrückliches Verlangen des Verbrauchers von beiden Seiten bereits voll erfüllt sind, bevor der Verbraucher sein Widerrufsrecht ausübt.“) auf eine ausdrückliche gesetzliche Ausnahme nach vollständiger Vertragserfüllung (`widerruf_12m_plus_14d_hart_vs_unbelehrt_ewig`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein doppelter Systembruch (`K`) zwischen allgemeinem Widerrufsregime (Art. 10) und dem Finanzdienstleistungs-Sonderregime des Art. 16b Abs. 1. Die Wirkung ist `W2`, weil beide Abweichungen im Text der RL (EU) 2023/2673 angelegt sind und durch Erfüllungs-, Sektor- und Missbrauchsschranken begrenzt werden.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Gestaltung in RL (EU) 2023/2673 mit drei wichtigen Gegenregeln: (1) Nach Art. 16b Abs. 2 Buchst. c gilt das Widerrufsrecht nicht bei Verträgen, die auf ausdrücklichen Wunsch des Verbrauchers von beiden Seiten bereits voll erfüllt wurden (`art16b_abs2c_und_abs6_grenzen`); (2) gemäß Art. 16b Abs. 6 haben sektorale Widerrufsvorschriften (u. a. Verbraucherkredit-, Solvency-II-Lebensversicherungs- und Wohnimmobilienkredit-RL) Vorrang; (3) in EuGH *BMW Bank* (verb. Rs. C-38/21 u. a., zu RL 2008/48/EG) hat der Gerichtshof den Einwand **rechtsmissbräuchlicher** Ausübung bzw. Verwirkung vor vollständiger Erfüllung ausdrücklich **ausgeschlossen**, jedoch entschieden, dass das Widerrufsrecht nach **vollständiger Erfüllung des Kreditvertrags durch beide Parteien** erlischt (während für Altverträge bis zu ihrer Beendigung gemäß Art. 47 UAbs. 2 CCD2 weiterhin RL 2008/48/EG ohne die 12-Monats-Kappung gilt).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Theoreme `art10_vs_art16b_systembruch_und_altersversorgung` und `art16b_abs2c_und_abs6_grenzen` bilden alle drei Mechanismen (Unbefristetheit bei Buchst. p, 12 Mon. + 14 T. bei 30-Tage-Altersversorgung, Ausschluss nach Abs. 2 Buchst. c und Sektorvorrang nach Abs. 6) exakt ab; `EuLawLean/Verbraucherkredit/WiderrufUndRueckzahlung.lean` (`widerruf_12m_plus_14d_hart_vs_unbelehrt_ewig`) trennt für die Vollerfüllung explizit zwischen `.bmwBankUebertragung` (`.nein`) und wortlauttreuem `.wortlautOhneAusnahmeWieVrrl16b2c` (`.offen`).

---

<a id="eu-bef-205"></a>
### EU-BEF-205 — Divergenz der Dual-Use-Verbraucherdefinition zwischen EuGH-Gruber (geringfügig) und ErwG 17 / YYY (nicht überwiegend)

- **Rechtsakt / CELEX:** Verbraucherrechte-RL (`02011L0083-20260927`, `32011L0083`) & Brüssel-Ia-VO (`02012R1215-20150226`) & Klauselrichtlinie (`01993L0013-20220528`)
- **Normstelle:** VRRL Art. 2 Nr. 1 i.V.m. ErwG 17; Brüssel Ia Art. 17 Abs. 1; RL 93/13 Art. 2 Buchst. b
- **Fassung / Stand:** VRRL (`02011L0083-20260927`, `32011L0083`), Brüssel Ia (`02012R1215-20150226`) & Klausel-RL (`01993L0013-20220528`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Verbraucherrechte/GeltungUndInformation.lean` (`theorem art2_verbraucher_und_dual_use_lesarten`), `EuLawLean/BruesselIa/SchutzUndAusschliesslich.lean` (`theorem art17_gruber_vs_erwg17_dual_use_divergenz`), `EuLawLean/KlauselRL/GeltungUndKontrolle.lean` (`theorem art2_b_dualUse_yyy_vs_bruesselIa_gruber`)
- **Externe Belege:** EuGH, Urteil vom 20. 1. 2005, *Gruber*, Rs. C-464/01, ECLI:EU:C:2005:32 (enger Maßstab im Zuständigkeitsrecht: beruflicher Zweck muss so untergeordnet sein, dass er völlig unbedeutend ist), vs. EuGH, Urteil vom 8. 6. 2023, *YYY.*, Rs. C-570/21, ECLI:EU:C:2023:456 (weiterer Schutzmaßstab im materiellen Verbraucherrecht: gewerblicher Zweck darf im Gesamtzusammenhang nicht überwiegen, wie in ErwG 17 der RL 2011/83/EU niedergelegt).
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Nr. 1 definiert im verfügenden Text „Verbraucher“ als natürliche Person, die „zu Zwecken handelt, die außerhalb ihrer gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit liegen“. Die Öffnung für gemischt genutzte Verträge („Dual Use“) steht ausschließlich in ErwG 17 (`32011L0083`): „ist der gewerbliche Zweck im Gesamtzusammenhang des Vertrags nicht überwiegend, so sollte diese Person auch als Verbraucher betrachtet werden.“ Zwischen der engeren Zuständigkeitslinie (*Gruber*: gewerblicher Zweck muss völlig untergeordnet/geringfügig sein) und der weiteren ErwG-17-Linie (*YYY.*) divergieren gemischte Fälle mit nicht-geringfügigem, aber unter 50 % liegendem beruflichem Zweck (`art2_verbraucher_und_dual_use_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist das Fehlen einer gesetzlichen Dual-Use-Regel im verfügenden Artikeltext bei divergierenden EuGH-Linien zwischen Prozess- und Sachrecht (`U`). Die Wirkung ist `W2`, weil der EuGH die materielle ErwG-17-Linie bereits bestätigt hat, im Zusammenspiel mit dem Zuständigkeitsrecht (Brüssel Ia) aber eine Abgrenzungsspannung fortbesteht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** In EuGH *YYY.* (Rs. C-570/21, Rn. 44 und 51) legt der Gerichtshof unmittelbar Art. 2 Buchst. b RL 93/13/EWG (Klauselrichtlinie) im Licht von ErwG 17 der RL 2011/83/EU aus und wendet den Maßstab des nicht überwiegenden gewerblichen Zwecks verbindlich für das materielle Verbrauchervertragsrecht an; im europäischen Zivilprozessrecht (Brüssel Ia Art. 17) gilt demgegenüber weiterhin der strengere *Gruber*-Maßstab, sodass ein Verbraucher unter RL 93/13/EWG und VRRL geschützt sein kann, ohne den Verbrauchergerichtsstand am Wohnsitz zu genießen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell der VRRL bildet beide Maßstäbe über `LesartDualUse` ab (`art2_verbraucher_und_dual_use_lesarten`), während die Formalisierung der Klausel-RL (`EuLawLean/KlauselRL/GeltungUndKontrolle.lean`, `art2_b_dualUse_yyy_vs_bruesselIa_gruber`) in `istVerbraucher` unmittelbar den verbindlichen *YYY*-Maßstab festlegt und *Gruber* ausschließlich als externen Prozessrechtsvergleich (`istVerbraucherBruesselIaGruberVergleich`) danebenstellt.

---

<a id="eu-bef-206"></a>
### EU-BEF-206 — Gleitende Stichtage über Sekundärrechtsakte und E-Commerce-Ausnahme vom 50-%-Leerraumlimit

- **Rechtsakt / CELEX:** Verpackungsverordnung / PPWR (EU) 2025/40 (`32025R0040`)
- **Normstelle:** Art. 6 Abs. 2–3, Art. 7 Abs. 1 und Art. 24 Abs. 1, 5
- **Fassung / Stand:** ABl. L 2025/40 vom 22. 1. 2025 (`32025R0040`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PPWR/RecyclingUndStoffe.lean` (`theorem recycling_stichtage_und_ausnahmen`, `theorem rezyklat_schwellen_2030_und_2040`), `EuLawLean/PPWR/LeerraumUndFormate.lean` (`theorem leerraum_fuellmaterial_und_art10`)
- **Sachverhalt & Auslösefall (AK-3):** (1) Die zentralen Recyclingfähigkeits- und Mindestrezyklatpflichten (Art. 6 Abs. 2–3, Art. 7 Abs. 1) knüpfen an feste Kalenderdaten (2030/2035/2038) oder an 24 bzw. 36 Monate nach Inkrafttreten der jeweiligen delegierten Rechtsakte oder Durchführungsrechtsakte der Kommission an, je nachdem, welcher Zeitpunkt der spätere ist — Verzögerungen beim Erlass des Sekundärrechts schieben die Geltung automatisch hinaus. (2) Vom quantitativen 50-%-Leerraumlimit (Art. 24 Abs. 1) sind nach Art. 24 Abs. 5 Verkaufsverpackungen ausgenommen, die als E-Commerce-Verpackungen verwendet werden.
- **Wirkung & Begründung (AK-2):** Ursache sind dynamische Stichtags- und Ausnahmemechanismen (`G`). Die Wirkung ist `W2`, weil beide Mechanismen bewusste Regelungsentscheidungen darstellen und ihre praktische Wirkung vom Erlass künftiger Kommissionsrechtsakte bzw. von der Verpackungsgestaltung im E-Commerce abhängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Gestaltung für technische Umsetzbarkeit. Gegenregel zu Art. 24 Abs. 5: Auch für ausgenommene E-Commerce-Verkaufsverpackungen bleibt die allgemeine qualitative Verpackungsminimierungspflicht des Art. 10 Abs. 1 voll anwendbar (`leerraum_fuellmaterial_und_art10`). Bei den gleitenden Stichtagen fehlen dagegen harte Rückfall-Daten bei verspätetem Sekundärrecht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bildet die Kopplung an den späteren Zeitpunkt und die Art.-24-Abs.-5-Ausnahme unmittelbar aus dem Amtsblatttext ab, ohne künftige Kommissionsrechtsakte vorwegzunehmen.

---

<a id="eu-bef-207"></a>
### EU-BEF-207 — Mehrjähriger Pfandausnahme-Puffer bei Unterschreiten der 90-%-Sammelquote

- **Rechtsakt / CELEX:** Verpackungsverordnung / PPWR (EU) 2025/40 (`32025R0040`)
- **Normstelle:** Art. 50 Abs. 5 und Abs. 7
- **Fassung / Stand:** ABl. L 2025/40 vom 22. 1. 2025 (`32025R0040`), Stand 10. 12. 2026
- **Klassifizierung:** `G` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/PPWR/WiederverwendungUndPfand.lean` (`theorem pfand_liter_abs5_und_drei_jahre`)
- **Sachverhalt & Auslösefall (AK-3):** Mitgliedstaaten können nach Art. 50 Abs. 5 von der Pflicht zur Einrichtung von Pfand- und Rücknahmesystemen (ab 1. 1. 2029) ausgenommen werden, wenn sie im Kalenderjahr 2026 eine getrennte Sammelquote von mindestens `80 %` nach Gewicht erreichen (Buchst. a) und bis zum 1. 1. 2028 einen Umsetzungsplan zur Erreichung von `90 %` vorlegen (Buchst. b). Nach Art. 50 Abs. 7 erlischt diese Ausnahme erst dann, wenn die getrennte Sammelquote „in drei aufeinanderfolgenden Kalenderjahren für ein bestimmtes in Verkehr gebrachtes Verpackungsformat unter 90 % nach Gewicht“ liegt (`pfandAusnahmeErlischt 89 89 89 = true`, während ein einzelnes Jahr ≥ 90 % die Serie unterbricht). Selbst danach teilt zunächst die Kommission das Ende der Ausnahme mit, und das Pfandsystem muss erst „bis zum 1. Januar des zweiten Kalenderjahres“ eingerichtet werden, das auf das Jahr dieser Kommissionsmitteilung folgt — faktisch also mit einer mehrjährigen Gesamtverzögerung.
- **Wirkung & Begründung (AK-2):** Ursache ist ein mehrstufiger Quoten- und Fristenpuffer (`G`). Die Wirkung ist `W2`, weil es sich um eine bewusste Übergangs- und Verhältnismäßigkeitsregelung für Mitgliedstaaten mit hoher bestehender Sammelquote handelt, die jedoch einen mehrjährigen Vollzugspuffer eröffnet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste gesetzgeberische Übergangsregelung (Art. 50 Abs. 5 bis 7). Als Kontrollmechanismus prüft die Kommission nach Art. 50 Abs. 6 den Umsetzungsplan und kann binnen drei Monaten eine Überarbeitung verlangen; nach der Mitteilung gemäß Abs. 7 greift schließlich die verbindliche Einrichtungsfrist zum 1. Januar des zweiten Folgejahres.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist sowohl die 80-%-Eingangsschwelle (79 vs. 80 %) aus Art. 50 Abs. 5 Buchst. a als auch die Drei-Jahres-Unter-90-%-Regel (`pfandAusnahmeErlischt`) aus Art. 50 Abs. 7 Satz 1; die anschließende Mitteilungs- und Einrichtungsfrist nach Abs. 7 Satz 2 ist im Text belegt.

---

<a id="eu-bef-208"></a>
### EU-BEF-208 — Auslöse-Divergenz für die +12-Monats-Haftungsverlängerung: tatsächliche Nachbesserung (Art. 10 Abs. 2a) vs. Verbraucherwahl (ErwG 40 R2R)

- **Rechtsakt / CELEX:** Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`)
- **Normstelle:** Art. 10 Abs. 2a RL (EU) 2019/771 vs. ErwG 40 RL (EU) 2024/1799
- **Fassung / Stand:** Konsolidierte Fassung ab 31. 7. 2026 (`02019L0771-20260731`) und ABl. L 2024/1799 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Warenkauf/HaftungUndBeweislast.lean` (`theorem art10_r2r_haftungsverlaengerung_grenzen`)
- **Sachverhalt & Auslösefall (AK-3):** Verweigert der Verkäufer die vom Verbraucher ursprünglich gewählte Ersatzlieferung wegen unverhältnismäßiger Kosten nach Art. 13 Abs. 2–3 und leistet daraufhin zulässigerweise Nachbesserung, knüpft der verbindliche Art. 10 Abs. 2a die einmalige Verlängerung um zwölf Monate schlicht an die durchgeführte Abhilfe: „Erfolgt gemäß Artikel 13 Absatz 2 eine Nachbesserung als Abhilfe, um den vertragsgemäßen Zustand der Waren herzustellen, so wird der Haftungszeitraum einmal um zwölf Monate verlängert.“ Demgegenüber beschränkt ErwG 40 Satz 1 der R2R-RL (`32024L1799`) die Begründung auf den Wahlfall: „sofern der Verbraucher die Reparatur als Abhilfe zur Herstellung des vertragsgemäßen Zustands wählt“ (`art10_r2r_haftungsverlaengerung_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Spannungsdivergenz zwischen verfügendem Richtlinientext und Erwägungsgrund (`K`). Die Wirkung bleibt `W2` (Auslegungsrisiko bei der nationalen Umsetzung), da nach ständiger EuGH-Rechtsprechung Erwägungsgründe den verbindlichen Normwortlaut nicht zuungunsten des im Wortlaut („Erfolgt …“) geschützten Verbrauchers einschränken können.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Vorrang des verfügenden Richtlinientexts vor nicht eigenständig bindenden Erwägungsgründen; zudem wäre es wertungswidersprüchlich, dem Verbraucher die Verlängerung gerade dann vorzuenthalten, wenn der Verkäufer eine Ersatzlieferung wegen Unverhältnismäßigkeit abwehrt und der Verbraucher die Reparatur tatsächlich hinnehmen muss. Als bewusste Abgrenzung greift Art. 10 Abs. 2a allerdings nicht bei Bereitstellung einer (ggf. auf ausdrücklichen Verbraucherwunsch überholten) Ersatzware nach Art. 14 Abs. 1 UAbs. 3.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt `LesartVerlaengerungAusloeser` (`wortlautNachbesserungErfolgt` vs. `erwg40NurBeiWahlDesVerbrauchers`) und beweist bei Ersatzlieferungsverweigerung zugunsten der Nachbesserung die entgegengesetzten Ergebnisse (36 vs. 24 Monate).

---

<a id="eu-bef-209"></a>
### EU-BEF-209 — Unterbliebene Folgeanpassung von Art. 10 Abs. 4, Abs. 5 Satz 2 und Art. 11 Abs. 3 an die +12-Monats-R2R-Verlängerung (Art. 10 Abs. 2a)

- **Rechtsakt / CELEX:** Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`)
- **Normstelle:** Art. 10 Abs. 4, Abs. 5 Satz 2 und Art. 11 Abs. 3 i.V.m. Art. 10 Abs. 2a und Abs. 3
- **Fassung / Stand:** Konsolidierte Fassung ab 31. 7. 2026 (`02019L0771-20260731`) i.V.m. RL (EU) 2024/1799 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Warenkauf/HaftungUndBeweislast.lean` (`theorem art10_abs4_und_abs5_satz2_divergenz_zu_abs2a`, `theorem art11_keine_beweislastumkehr_im_verlaengerten_r2r_jahr`)
- **Externe Belege:** RL (EU) 2024/1799 ErwG 40 Satz 5 (ABl. L 2024/1799 vom 10. 7. 2024 — „wobei die Verlängerung in diesem Zeitraum enthalten ist“ als Stütze für eine erweiternde nationale Einbeziehung bei ohnehin längeren Verjährungsfristen).
- **Sachverhalt & Auslösefall (AK-3):** Durch Art. 16 Nr. 2 Buchst. b–c RL (EU) 2024/1799 wurde Art. 10 Abs. 3 RL (EU) 2019/771 ausdrücklich auf die neue +12-Monats-Haftungsverlängerung nach Nachbesserung erstreckt („als in den Absätzen 1, 2 und 2a vorgesehen“). Dagegen blieben Art. 10 Abs. 4 (zusätzliche Verjährungsfrist) und Art. 10 Abs. 5 Satz 2 (Mindestanforderungen an eine reine Verjährungsfrist) wörtlich unverändert bei dem Verweis „für die der Verkäufer gemäß den Absätzen 1 und 2 des vorliegenden Artikels haftet und die innerhalb des in diesen Absätzen genannten Zeitraums offenbar wird“. Ebenso verweist die Beweislastumkehr bei fortlaufenden digitalen Elementen in Art. 11 Abs. 3 unverändert auf die Beweislast „bei einer Vertragswidrigkeit, die innerhalb des in Artikel 10 Absatz 2 genannten Zeitraums offenbar wird“ — ohne Erstreckung auf das nach Art. 10 Abs. 2a verlängerte Jahr (`art10_abs4_und_abs5_satz2_divergenz_zu_abs2a`, `art11_keine_beweislastumkehr_im_verlaengerten_r2r_jahr`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine punktuelle Verweisungskollision im Änderungsgesetz (`K`), weil R2R zwar Art. 10 Abs. 3 erweiterte, die Parallelverweise in Art. 10 Abs. 4, Abs. 5 Satz 2 und Art. 11 Abs. 3 aber stehen ließ (Umkehrschluss gegen Art. 10 Abs. 3). Die Wirkung ist `W2`: Bei wortlautstrenger Lesart endet die Verjährungsabsicherung der Absätze 4 und 5 Satz 2 bereits bei den Fristen aus Abs. 1–2, und die fortlaufende Beweislastumkehr nach Art. 11 Abs. 3 greift im verlängerten Jahr (Monate 25–36) nicht; umsetzende Mitgliedstaaten müssen dies teleologisch harmonisieren.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unentschiedenes Auslegungsgefälle zwischen Umkehrschluss aus Art. 10 Abs. 3 und Zweck des Art. 10 Abs. 2a. Gegenregeln: (1) Für einjährige (oder zweijährige) allgemeine Beweislastfristen nach Art. 11 Abs. 1–2 bestand schon vor R2R keine automatische Kopplung an die Haftungsdauer (nur Abs. 3 koppelt an Art. 10 Abs. 2); (2) Art. 10 Abs. 5a sichert im Fall der Nachbesserung jedenfalls eine Mindestdauer von drei Jahren, und ErwG 40 Satz 5 RL (EU) 2024/1799 stützt für Mitgliedstaaten mit längeren Fristen eine Einbeziehung der Verlängerung („wobei die Verlängerung in diesem Zeitraum enthalten ist“).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell trennt `LesartVerjaehrungMitAbs2a` (`wortlautOhneAbs2a` vs. `teleologischMitAbs2a`) für Abs. 4 und Abs. 5 Satz 2 und beweist die Divergenz beider Lesarten sowie die Beschränkung von Art. 11 Abs. 3 auf den Art.-10-Abs.-2-Zeitraum ohne pauschale Fehldeutung der starren Fristen in Art. 11 Abs. 1–2.

---

<a id="eu-bef-210"></a>
### EU-BEF-210 — Umsetzungsgefälle durch Art. 10 Abs. 5a: 48 Monate bei fester 3-Jahres-Haftung (Abs. 3) vs. 36-Monats-Untergrenze bei reiner Verjährungsfrist (Abs. 5)

- **Rechtsakt / CELEX:** Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`)
- **Normstelle:** Art. 10 Abs. 5a i.V.m. Art. 10 Abs. 2a, 3 und 5
- **Fassung / Stand:** Konsolidierte Fassung ab 31. 7. 2026 (`02019L0771-20260731`) i.V.m. RL (EU) 2024/1799 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Warenkauf/HaftungUndBeweislast.lean` (`theorem art10_2a_feste_frist_immer_additiv`, `theorem art10_konsistenz_mit_r2r_reparaturpflicht`), `EuLawLean/RechtAufReparatur/Reparaturpflicht.lean` (`theorem haftungsverlaengerung_formel`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 10 Abs. 5a erlaubt ein Abweichen von der additiven +12-Monats-Verlängerung (Abs. 2a) ausdrücklich nur Mitgliedstaaten, „die entweder keine festen Fristen für die Haftung des Verkäufers nach Absatz 3 festlegen oder lediglich eine Verjährungsfrist für die Abhilfen nach Absatz 5 vorsehen“, und verpflichtet sie auf eine **Mindest**dauer: „unter der Voraussetzung abweichen, dass sie gewährleisten, dass die Haftung des Verkäufers oder die Verjährungsfrist für die Abhilfen im Falle einer Nachbesserung mindestens drei Jahre beträgt.“ Ein Mitgliedstaat mit fester dreijähriger Haftungsfrist nach Art. 10 Abs. 3 darf danach **nicht** von Abs. 2a abweichen und kommt bei Nachbesserung auf zwingend **48 Monate**, während ein Staat mit reiner Verjährungsfrist nach Abs. 5 (z. B. drei Jahre) abweichen und bei **36 Monaten** als Untergrenze bleiben darf (`art10_2a_feste_frist_immer_additiv`, `art10_konsistenz_mit_r2r_reparaturpflicht`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bewusste Umsetzungsdifferenzierung im harmonisierten Fristenmodell (`U`), gestützt durch die Erweiterung von Art. 10 Abs. 3 um „und 2a“. Die Wirkung ist `W2`, weil Art. 10 Abs. 5a den Verbrauchern im Nachbesserungsfall überall eine Untergrenze von mindestens 36 Monaten garantiert (kein Obergrenzen-Deckel), zugleich aber ein Binnenmarktgefälle zwischen 36 und 48+ Monaten erzeugt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Rücksichtnahme auf unterschiedliche nationale Verjährungs- und Haftungsfristsysteme (ErwG 40 Satz 5 RL (EU) 2024/1799); Mitgliedstaaten mit reiner Verjährungsfrist können selbstverständlich über das 36-Monats-Minimum hinaus ebenfalls additiv verlängern.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Sowohl `EuLawLean/Warenkauf/HaftungUndBeweislast.lean` als auch das angeglichene `EuLawLean/RechtAufReparatur/Reparaturpflicht.lean` begrenzen die Abs.-5a-Abweichung konsistent auf Systeme ohne feste Haftungsfrist bzw. mit reiner Verjährungsfrist (`art10_konsistenz_mit_r2r_reparaturpflicht`).

---

<a id="eu-bef-211"></a>
### EU-BEF-211 — Offene individuelle Zivilrechtsfolge bei unterlassener Vorabinformation über Abhilfewahl und +12-Monats-Verlängerung (Art. 13 Abs. 2a)

- **Rechtsakt / CELEX:** Warenkauf-RL (`02019L0771-20260731`) & R2R-RL (`32024L1799`)
- **Normstelle:** Art. 13 Abs. 2a i.V.m. Art. 13 Abs. 4 RL (EU) 2019/771 und Art. 15 RL (EU) 2024/1799
- **Fassung / Stand:** Konsolidierte Fassung ab 31. 7. 2026 (`02019L0771-20260731`) und ABl. L 2024/1799 (`32024L1799`), Stand 10. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Warenkauf/AbhilfenUndGarantien.lean` (`theorem art13_abhilfen_und_beweislast_grenzen`)
- **Externe Belege:** Verbandsklagen-RL (EU) 2020/1828 Anhang I Nr. 65 (ABl. L 409 vom 4. 12. 2020) und CPC-VO (EU) 2017/2394 Anhang Nr. 28 (ABl. L 345 vom 27. 12. 2017 — kollektive und behördliche Rechtsdurchsetzung der Warenkauf-RL); Parallelbefund zur unbezifferten Rechtsfolge in der VRRL: [EU-BEF-202](#eu-bef-202).
- **Sachverhalt & Auslösefall (AK-3):** Seit dem 31. 7. 2026 verpflichtet der neue Art. 13 Abs. 2a den Verkäufer ausdrücklich: „Bevor der Verkäufer die Abhilfe erbringt, um den vertragsgemäßen Zustand der Ware herzustellen, informiert er den Verbraucher über das Recht des Verbrauchers, zwischen Nachbesserung und Ersatzlieferung zu wählen, sowie über die mögliche Verlängerung des Haftungszeitraums nach Artikel 10 Absatz 2a.“ Der abschließende Katalog des Art. 13 Abs. 4 nennt einen Verstoß gegen diese Vorabinformationspflicht jedoch nicht als eigenständigen Übergangstatbestand zu Preisminderung oder Vertragsbeendigung, und auch die Sanktionsvorschrift des Art. 15 R2R-RL („Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen die gemäß Artikel 4, 5 und 6 erlassenen nationalen Vorschriften zu verhängen sind“) klammert Art. 16 R2R-RL (Änderungen der Warenkauf-RL) aus (`art13_abhilfen_und_beweislast_grenzen`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine offene Regelung der individuellen Vertragsrechtsfolge im Verhältnis zu mitgliedstaatlicher Durchsetzung und allgemeinem Rechtsbehelfsrecht (`U`). Die Wirkung ist `W2`: Anders als eine völlig „sanktionslose“ Norm bleibt der Verstoß über Art. 19 WKRL sowie Verbands- und Behördendurchsetzung (RL (EU) 2020/1828, VO (EU) 2017/2394) angreifbar; offen bleibt allein, ob nationales Zivilrecht dem nicht belehrten Verbraucher ein Umwahl- oder Sekundärrecht eröffnet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Belassung der Rechtsfolgendurchsetzung bei den Mitgliedstaaten (Art. 19 WKRL verpflichtet die Mitgliedstaaten zur Gewährleistung angemessener und wirksamer Mittel zur Einhaltung dieser Richtlinie, flankiert durch Anhang I RL (EU) 2020/1828 und den Anhang der VO (EU) 2017/2394). Parallel zu [EU-BEF-202](#eu-bef-202) (Art. 11a VRRL) kennt das Primär-Abhilferecht (Art. 13 Abs. 4) keinen automatischen zivilrechtlichen Tatbestandssprung bei Informationsverstoß.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell beweist in `art13_abhilfen_und_beweislast_grenzen` konkret den Unterschied zwischen Art.-13-Abs.-4-Tatbeständen (Übergang zu Minderung/Beendigung) und isoliert unterlassener Art.-13-Abs.-2a-Information (kein unmittelbarer Unions-Übergang; offene individuelle Zivilrechtsfolge bei fortbestehendem Primärwahlrecht).

---

<a id="eu-bef-212"></a>
### EU-BEF-212 — Fehlende EU-weite 14-Tage-Rückerstattungsfrist bei Vertragsbeendigung in der Warenkauf-RL (Art. 16 Abs. 3 UAbs. 2) vs. DIRL (Art. 18 Abs. 1) und VRRL (Art. 13 Abs. 1)

- **Rechtsakt / CELEX:** Warenkauf-RL (`02019L0771-20260731`), Digitale-Inhalte-RL (`02019L0770-20190522`) & Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** Art. 16 Abs. 3 Buchst. b UAbs. 2 (WKRL) vs. Art. 18 Abs. 1 (DIRL) und Art. 13 Abs. 1 (VRRL)
- **Fassung / Stand:** WKRL konsolidiert 31. 7. 2026 (`02019L0771-20260731`), DIRL konsolidiert 22. 5. 2019 (`02019L0770-20190522`), VRRL konsolidiert 27. 9. 2026 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Warenkauf/AbhilfenUndGarantien.lean` (`theorem art14_bis_16_grenzen`, `theorem art16_3_keine_eu_tagesfrist_universell`), `EuLawLean/DigitaleInhalte/BeendigungUndAenderung.lean` (`theorem art15_17_18_fristen_14_tage_und_nutzungsgebuehr`), `EuLawLean/Verbraucherrechte/FolgenUndAusnahmen.lean` (`theorem art13_rueckzahlung_und_zurueckbehaltung`)
- **Sachverhalt & Auslösefall (AK-3):** Während die am selben Tag erlassene Digitale-Inhalte-RL in Art. 18 Abs. 1 vorschreibt, dass jede Erstattung „unverzüglich und in jedem Fall innerhalb von 14 Tagen ab dem Tag, an dem der Unternehmer über den Entschluss des Verbrauchers, sein Recht auf eine Preisminderung oder auf Beendigung des Vertrags in Anspruch zu nehmen, in Kenntnis gesetzt wurde, zu erfolgen“ hat (parallel VRRL Art. 13 Abs. 1: „unverzüglich und in jedem Fall spätestens binnen 14 Tagen“), nennt Art. 16 Abs. 3 Buchst. b WKRL nach Warenerhalt bzw. Rücksendenachweis **keine** EU-Tagesfrist und verweist in UAbs. 2 ausdrücklich auf das nationale Recht: „Für die Zwecke dieses Absatzes können die Mitgliedstaaten die Modalitäten der Rückgabe und Erstattung festlegen.“ Selbst bei beliebiger Wartezeit begründet das Unionsrecht ohne mitgliedstaatliche Fristsetzung keinen bezifferten EU-Verzugstermin (`art16_3_keine_eu_tagesfrist_universell`, Kontrast zu `art15_17_18_fristen_14_tage_und_nutzungsgebuehr` und `art13_rueckzahlung_und_zurueckbehaltung`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein System- und Fristenbruch (`K`) zwischen den beiden Zwillingsrichtlinien (EU) 2019/770 und (EU) 2019/771 bzw. zur VRRL. Die Wirkung ist `W2`, weil Art. 16 Abs. 3 UAbs. 2 eine bewusste mitgliedstaatliche Öffnungsklausel darstellt, im Binnenmarkt aber zu unterschiedlichen Rückzahlungsfristen (und fehlender 14-Tage-Vereinheitlichung bei Kaufvertragsrückabwicklung gegenüber Widerruf und Digitalvertrag) führt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Öffnung zugunsten nationalen Leistungsstörungs- und Rücktrittsrechts nach Art. 16 Abs. 3 UAbs. 2 WKRL (flankiert durch nationales Verzugsrecht); die Auszahlungspflicht dem Grunde nach entsteht unionsrechtlich unmittelbar, sobald der Verkäufer „die Waren erhält oder der Verbraucher einen Nachweis erbringt, dass er die Waren zurückgesandt hat“ (Buchst. b). Zudem untersagt Art. 16 Abs. 3 (parallel zu Art. 18 Abs. 3 DIRL und Art. 13 Abs. 1 VRRL) eine Nutzungsentschädigung (`art14_4_keine_nutzungsentschaedigung_universell`).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das WKRL-Modell trennt sauber zwischen dem Fälligkeitsereignis (Warenerhalt / Versandnachweis) und `nationaleFristTage : Option Nat`, bleibt bei `none` ehrlich `.offen` (`art16_3_keine_eu_tagesfrist_universell`) und dokumentiert den ausdrücklichen Vergleich zu Art. 18 Abs. 1 DIRL und Art. 13 Abs. 1 VRRL.

---

<a id="eu-bef-213"></a>
### EU-BEF-213 — Funktionaler Zahlungskontobegriff (Art. 1 Abs. 6) vs. zusätzliches Kriterium täglicher Nutzung für Spar-, Kreditkarten- und E-Geld-Konten (ErwG 12)

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`)
- **Normstelle:** Art. 1 Abs. 6 UAbs. 1 i.V.m. Art. 2 Nr. 3 vs. ErwG 12
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Zahlungskonten/GeltungUndEntgelttransparenz.lean` (`theorem art1Abs6_drei_funktionen_kumulativ`, `theorem art1Abs6_erwg12_beispiele`)
- **Externe Belege:** EN ErwG 12 »should those accounts be used for day-to-day payment transactions and should they comprise all of the functions listed above, they will fall within the scope of this Directive«; FR ErwG 12 »si ces comptes devaient être utilisés pour exécuter des opérations de paiement quotidiennes« (ELI http://data.europa.eu/eli/dir/2014/92/oj); EuGH, Urt. v. 4. 10. 2018, C-191/17, *ING-DiBa*, ECLI:EU:C:2018:809 (Zahlungskontobegriff: unmittelbare Zahlungsvorgänge an und von Dritten, unter Bezugnahme auf die RL 2014/92/EU); EuGH C-162/97, *Nilsson*, Rn. 54, und C-136/04, *Deutsches Milch-Kontor*, Rn. 32 (Erwägungsgründe ohne verbindliche Rechtswirkung, keine Abweichung vom verfügenden Teil)
- **Sachverhalt & Auslösefall (AK-3):** Art. 1 Abs. 6 UAbs. 1 erfasst Zahlungskonten, „die dem Verbraucher mindestens Folgendes ermöglichen“: Einzahlung, Bargeldabhebung sowie Ausführung und Empfang von Zahlungsvorgängen an und von Dritten. ErwG 12 will Sparkonten, Kreditkartenkonten, Hypotheken-Girokonten und E-Geld-Konten „grundsätzlich aus dem Anwendungsbereich dieser Richtlinie ausgenommen sein“ lassen und holt sie nur zurück: „Sollten diese Konten jedoch auf täglicher Basis für Zahlungsvorgänge genutzt werden und sollten sie sämtliche der vorstehend genannten Funktionen umfassen, so fallen sie in den Anwendungsbereich dieser Richtlinie“. Auslösefall: Ein E-Geld-Konto mit IBAN, Karte, Bargeldabhebung und SEPA-Überweisungen an und von Dritten, das der Verbraucher nur einige Male im Monat (Miete, Gehaltseingang) nutzt. Nach Art. 1 Abs. 6 ist es erfasst (alle drei Funktionen); nach dem deutschen ErwG 12 (Nutzungsfrequenz täglich) fiele es heraus; nach EN und FR (Alltagszahlungen) kommt es auf die Art der Nutzung an, nicht auf die Frequenz. Lean (`art1Abs6_erwg12_beispiele`): Unter `funktionalArt1Abs6` ist das nur monatlich genutzte Konto erfasst (`.ja`), unter `erwg12Alltagsnutzung` nicht (`.nein`); ohne festgestellte Nutzung bleibt es dort `.offen`.
- **Wirkung & Begründung (AK-2):** Unbestimmter Abgrenzungsbegriff (`U`): Der verfügende Teil enthält kein Nutzungskriterium; ErwG 12 fügt eines hinzu, die deutsche Fassung zudem als Frequenzkriterium. Wirkung `W2`: Ob ein voll funktionsfähiges Sonderkonto der Richtlinie unterliegt, hängt von der Auslegung ab. Eine Auffangnorm fehlt; Art. 1 Abs. 6 UAbs. 2 erlaubt nur die nationale Ausweitung, keine Einschränkung. `W3` scheidet aus, weil die Ausnahme der Sonderkonten bewusst angelegt ist und der Anbieter die Erfassung nicht durch eine bloße Formalie steuert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach ständiger Rechtsprechung haben Erwägungsgründe keine verbindliche Rechtswirkung und rechtfertigen keine Abweichung vom verfügenden Teil (*Nilsson*, *Deutsches Milch-Kontor*). *ING-DiBa* stellt für den Zahlungskontobegriff auf die unmittelbare Möglichkeit von Zahlungsvorgängen an und von Dritten ab; das stützt die funktionale Lesart. Eine EuGH-Entscheidung zum Nutzungskriterium des ErwG 12 fehlt. Planwidrigkeit ist nicht belegt: ErwG 12 ist eine bewusste Konkretisierung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Befund liegt im Verhältnis von verfügendem Teil und Erwägungsgrund. `zahlungskontoErfasstArt1Abs6` weist beide Lesarten über `LesartArt1Abs6Erwg12` aus; Nutzung und nationale Ausweitung stehen ohne Feststellung auf `none` und führen unter der ErwG-12-Lesart zu `.offen`. Modellgrenze: Die ErwG-12-Lesart verlangt die Alltagsnutzung im Modell für jedes Konto, nicht nur für die in ErwG 12 genannten Sonderkonten; bei regulären Girokonten ist die Nutzung deshalb als Sachverhalt anzugeben.

---

<a id="eu-bef-214"></a>
### EU-BEF-214 — Geduldete ohne Aufenthaltstitel: Basiskontoanspruch nach Art. 16 Abs. 2 außerhalb der Legaldefinition des Art. 2 Nr. 2 — Kündigung nach Art. 19 Abs. 2 Buchst. d beim Wechsel von Asyl zu Duldung

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`)
- **Normstelle:** Art. 2 Nr. 2, Art. 15 Satz 1, Art. 16 Abs. 2 UAbs. 1 und Art. 19 Abs. 2 Buchst. d
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Zahlungskonten/KontowechselUndBasiskonto.lean` (`theorem art2_art15_art16_art19_geduldete_asymmetrie`, `theorem art16_basiskonto_anspruch_ablehnung_kopplung`)
- **Externe Belege:** EN Art. 16(2) »consumers legally resident in the Union, including consumers with no fixed address and asylum seekers, and consumers who are not granted a residence permit but whose expulsion is impossible for legal or factual reasons«; FR »en ce compris les consommateurs qui n’ont pas d’adresse fixe, les demandeurs d’asile et les consommateurs qui n’ont pas de permis de séjour mais dont l’expulsion est impossible pour des raisons légales ou pratiques«; ES »incluidos los consumidores que no tengan domicilio fijo, los solicitantes de asilo y los consumidores a los que no se haya concedido un permiso de residencia pero cuya expulsión sea imposible«; Art. 19(2)(d) EN »the consumer is no longer legally resident in the Union«, FR »le consommateur n’est plus une personne résidant légalement dans l’Union« (ELI http://data.europa.eu/eli/dir/2014/92/oj); EuGH C-449/93, *Rockfon*, Rn. 28 (einheitliche Auslegung der Sprachfassungen)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Nr. 2 knüpft den rechtmäßigen Aufenthalt an ein Aufenthaltsrecht „einschließlich Verbraucher ohne festen Wohnsitz und Asylsuchende im Sinne des Genfer Abkommens“; Geduldete fehlen. Art. 16 Abs. 2 gewährt das Recht auf Eröffnung und Nutzung dagegen Verbrauchern mit rechtmäßigem Aufenthalt „einschließlich Verbraucher ohne festen Wohnsitz und Asylsuchende sowie Verbraucher ohne Aufenthaltstitel, die aber aus rechtlichen oder tatsächlichen Gründen nicht abgeschoben werden können“. Art. 19 Abs. 2 Buchst. d erlaubt die Kündigung, wenn „der Verbraucher hat in der Union keinen rechtmäßigen Aufenthalt mehr“. Auslösefall: Ein Asylsuchender eröffnet ein Basiskonto; der Asylantrag wird abgelehnt, die Abschiebung ist tatsächlich unmöglich (Duldung). Nach der engen Lesart (Art. 2 Nr. 2) hat er den rechtmäßigen Aufenthalt verloren, die Kündigung mit Zwei-Monats-Frist (Art. 19 Abs. 4) ist zulässig, obwohl er nach Art. 16 Abs. 2 sofort einen neuen Basiskontoanspruch hat; nach der systematischen Lesart bleibt er im Anspruchskreis, die Kündigung ist unzulässig. Bleibt der Verbraucher durchgehend geduldet, trägt Buchst. d nach keiner Lesart eine Kündigung. Endet die Duldung, kehrt sich das Ergebnis um: Eng gelesen greift Buchst. d nie, weil kein rechtmäßiger Aufenthalt bestand; systematisch gelesen ist die Kündigung zulässig. Beim Antrag auf ein reguläres Zahlungskonto schützt Art. 15 Satz 1 Geduldete nur nach der systematischen Lesart; Art. 15 Satz 2 („Die Bedingungen für das Unterhalten eines Zahlungskontos mit grundlegenden Funktionen dürfen keinesfalls diskriminierend sein“) ist personell nicht beschränkt.
- **Wirkung & Begründung (AK-2):** Systembruch (`K`) zwischen Legaldefinition und erweitertem Anspruchskreis des Art. 16 Abs. 2. Wirkung `W2`: Das Ergebnis hängt von der Auslegung ab. Ein vollständiger Schutzverlust tritt nicht ein, weil der Neuantrag nach Art. 16 Abs. 2 möglich bleibt; die enge Lesart erzeugt aber eine zirkuläre Abfolge aus Kündigung und Neueröffnung mit Kontounterbrechung.
- **Gegenregel- & EuGH-Prüfung (AK-4):** ErwG 39 nennt die Gruppe ausdrücklich („Verbrauchern ohne festen Wohnsitz, Asylsuchenden und Verbrauchern ohne Aufenthaltstitel, die aber aus rechtlichen oder tatsächlichen Gründen nicht abgeschoben werden können“), Art. 2 Nr. 2 und Art. 19 Abs. 2 Buchst. d nicht — ein Anhaltspunkt für eine planwidrige Abstimmungslücke. FR und ES zählen die Geduldeten innerhalb der Einschlussaufzählung auf (fingierter rechtmäßiger Aufenthalt); EN setzt sie mit »and« eher als eigene Gruppe ab, DE („sowie“) bleibt offen. Nach *Rockfon* ist einheitlich nach Zweck und Systematik auszulegen, was die systematische Lesart stützt. EuGH-Rechtsprechung zu Art. 16 Abs. 2 und Art. 19 Abs. 2 Buchst. d fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Befund liegt im Normtext. `basiskontoKuendigungZulaessigArt19` bildet Buchst. d als Statuswechsel ab (`aufenthaltsStatusAbs2d vorher aktuell`); `art2_art15_art16_art19_geduldete_asymmetrie` beweist alle drei Fälle: Asyl → Duldung (eng `.ja`, systematisch `.nein`), Duldung → Duldung (beide `.nein`) und Duldung → abschiebbar (eng `.nein`, systematisch `.ja`). Art. 15 Satz 1 und Satz 2 werden über `GegenstandArt15` getrennt geprüft; Satz 2 schützt Geduldete unter beiden Lesarten.

---

<a id="eu-bef-215"></a>
### EU-BEF-215 — Paketkonten: Kostenaufschlüsselung der übrigen Paketbestandteile nur bei separat erwerbbarem Zahlungskonto — kein Entbündelungsgebot außerhalb des Basiskontos

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`)
- **Normstelle:** Art. 8 vs. Art. 4 Abs. 3 und Art. 16 Abs. 9
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Zahlungskonten/GeltungUndEntgelttransparenz.lean` (`theorem art8_paketkonto_aufklaerungsgrenze`); `EuLawLean/Zahlungskonten/KontowechselUndBasiskonto.lean` (`theorem art16_basiskonto_anspruch_ablehnung_kopplung`)
- **Externe Belege:** Art. 24 Abs. 3 RL (EU) 2016/97 (IDD, ELI http://data.europa.eu/eli/dir/2016/97/oj): Das Angebot des gesonderten Erwerbs gilt »nicht, wenn das Versicherungsprodukt ergänzend ist zu […] einem Zahlungskonto im Sinne des Artikels 2 Nummer 3 der Richtlinie 2014/92/EU«; EN Art. 8 »and, if so, provides separate information regarding the costs and fees associated with each of the other products and services offered in that package that can be purchased separately«, FR »et, si tel est le cas, leur fournit des informations distinctes sur les coûts et frais« (ELI http://data.europa.eu/eli/dir/2014/92/oj); EuGH C-261/07 und C-299/07, *VTB-VAB und Galatea* (Kopplungsangebote nach der UGP-RL nicht per se unlauter)
- **Sachverhalt & Auslösefall (AK-3):** Eine Bank bietet ein Girokonto nur im Paket mit einer Hausratversicherung an (Beispiel aus ErwG 24). Art. 8 verlangt, dass sie den Verbraucher aufklärt, „ob es auch möglich ist, das Zahlungskonto separat zu erwerben, und, falls ja, gesondert Auskunft über die Kosten und Entgelte erteilt“. Verneint sie die separate Erwerbbarkeit, entfällt die gesonderte Kostenauskunft für die Versicherung (Lean: `paketNichtSeparatOhneKostenauskunft` ist konform); ist das Konto separat erwerbbar, verstößt dieselbe Auskunftslücke gegen Art. 8. Beim Basiskonto darf der Zugang dagegen „nicht vom Erwerb zusätzlicher Dienste oder von Geschäftsanteilen an dem Kreditinstitut abhängig gemacht“ werden (Art. 16 Abs. 9).
- **Wirkung & Begründung (AK-2):** Schutzlücke (`L`): Durch die Produktgestaltung (keine separate Erwerbbarkeit) bestimmt der Anbieter, ob die zweite Pflicht des Art. 8 greift. Wirkung `W2` statt `W3`, weil der Paketpreis transparent bleibt: Die Entgeltinformation muss offenlegen, „welche Entgelte für das Gesamtpaket zu zahlen sind“ (Art. 4 Abs. 3), die Entgeltaufstellung weist das Paketentgelt aus (Art. 5 Abs. 2 Buchst. a), und das Basiskonto steht als ungebündelte Alternative offen. Die Entscheidung ist bewusst: ErwG 24 beschreibt genau diese Zweistufigkeit, und Art. 28 Abs. 3 verlangt zu prüfen, ob „zusätzliche Maßnahmen in Bezug auf Vergleichswebsites und Paketangebote erforderlich sind“.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ein Entbündelungsgebot besteht nur beim Basiskonto (Art. 16 Abs. 9; für Überziehungen Art. 17 Abs. 8 Satz 3). Die IDD schließt Zahlungskonten ausdrücklich vom Angebot des gesonderten Erwerbs aus (Art. 24 Abs. 3 Satz 2 RL (EU) 2016/97) und bestätigt damit die bewusste Entscheidung. Kopplungsangebote sind nach der UGP-RL nicht per se unlauter (*VTB-VAB und Galatea*); missbräuchliche Gestaltungen bleiben der Einzelfallkontrolle nach UGP- und Klausel-RL überlassen. Eine EuGH-Entscheidung zu Art. 8 PAD fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `paketkontoKonformArt8` bildet den Wortlaut des Art. 8 ab. Art. 4 Abs. 3 (Paketpreis) und die IDD sind nicht modelliert; der Befund liegt im Unionsrecht, nicht in einer Modellvereinfachung.

---

<a id="eu-bef-216"></a>
### EU-BEF-216 — Grenzüberschreitende Kontoeröffnung: Vorbehalt ausstehender Verpflichtungen sperrt dem Wortlaut nach auch das unentgeltliche 13-Monats-Verzeichnis und die Saldoübertragung

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`)
- **Normstelle:** Art. 11 Abs. 2 Satz 1 vs. Satz 2 und Art. 10 Abs. 4 Buchst. e
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026
- **Klassifizierung:** `U` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Zahlungskonten/KontowechselUndBasiskonto.lean` (`theorem art9_art11_grenzen_und_lesarten`)
- **Externe Belege:** EN Art. 11(2) »if the consumer has no outstanding obligations on a payment account, the payment service provider with which the consumer holds that payment account shall conclude the steps set out in points (a), (b) and (c) of paragraph 1«; FR »si le consommateur n’a pas d’obligations de paiement en suspens liées à un compte de paiement« (gleichlautend Art. 10 Abs. 4 Buchst. e FR; Art. 11 Abs. 2 Satz 2 FR »obligations en cours«) (ELI http://data.europa.eu/eli/dir/2014/92/oj)
- **Sachverhalt & Auslösefall (AK-3):** Ein Verbraucher mit offener Überziehung teilt seiner Bank mit, dass er in einem anderen Mitgliedstaat ein Zahlungskonto eröffnen will. Art. 11 Abs. 2 Satz 1 lässt die Bank die Schritte nach Abs. 1 Buchst. a, b und c nur vollziehen, „sofern der Verbraucher auf diesem Zahlungskonto keine ausstehenden Verpflichtungen mehr hat“ — also auch das Verzeichnis, das sie nach Abs. 1 Buchst. a unentgeltlich bereitstellt („er stellt dem Verbraucher unentgeltlich ein Verzeichnis aller laufenden Daueraufträge“). Satz 2 spricht dagegen nur von der Schließung („wenn sein Zahlungskonto aufgrund noch offener Verpflichtungen nicht geschlossen werden kann“), und beim innerstaatlichen Wechsel hindern offene Verpflichtungen allein die Schließung (Art. 10 Abs. 4 Buchst. e: „sofern der Verbraucher keine ausstehenden Verpflichtungen auf diesem Zahlungskonto mehr hat und die Schritte nach den Buchstaben a, b und d dieses Absatzes vollzogen wurden“). Lean: wörtliche Lesart `false`, teleologische Lesart `true` für das Verzeichnis.
- **Wirkung & Begründung (AK-2):** Auslegungsabhängige Reichweite eines Vorbehalts (`U`). Wirkung `W2`: Nach der wörtlichen Lesart verliert ein Verbraucher mit offenen Verpflichtungen vorübergehend die PAD-spezifischen Unterstützungsrechte, nach der systematischen Lesart nur die Schließung. Der Verlust ist nicht endgültig (Tilgung beseitigt die Sperre) und wird durch das allgemeine Auskunftsrecht (Art. 15 DSGVO) teilweise aufgefangen, das aber kein strukturiertes 13-Monats-Verzeichnis zu einem bestimmten Datum liefert.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Systematisch spricht Art. 10 Abs. 4 Buchst. e (Sperre nur der Schließung) zusammen mit Art. 11 Abs. 2 Satz 2 für die enge Reichweite; DE, EN und FR stellen den Vorbehalt übereinstimmend vor alle drei Schritte (FR sprachlich enger: Zahlungsverpflichtungen). EuGH C-778/18 (*AFUB*) betrifft Art. 9–14 PAD, nicht diese Frage; einschlägige Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartArt11Abs2AusstehendeVerpflichtungen` bildet beide Lesarten ab; der Befund liegt im Normtext.

---

<a id="eu-bef-217"></a>
### EU-BEF-217 — Kontobindung über Kreditvorteile: Verlust eines individuellen Vorteils bei Auflösung des Zahlungskontos ist kein Entgelt i. S. d. Art. 12 Abs. 3 (EuGH C-778/18)

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`) & PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 12 Abs. 3–4 und Art. 13 Abs. 1 i.V.m. Art. 2 Nr. 15; Art. 55 Abs. 2 PSD2
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026; PSD2 konsolidiert 17. 1. 2025 (`02015L2366-20250117`)
- **Klassifizierung:** `L` | `W2` | `B2`
- **Quellenbeleg:** `sources/extracts/32014L0092.txt` (Art. 2 Nr. 15, Art. 12 Abs. 3–4, Art. 13 Abs. 1); `sources/extracts/02015L2366-20250117.txt` (Art. 55 Abs. 2)
- **Externe Belege:** EuGH, Urt. v. 15. 10. 2020, C-778/18, *AFUB*, ECLI:EU:C:2020:831, Tenor Nr. 1 (Art. 12 Abs. 2 Buchst. a RL 2014/17/EU: Pflicht zur Einzahlung von Einkommen auf ein Konto beim Kreditgeber als Gegenleistung für einen individuellen Vorteil zulässig, sofern sie nicht das gesamte Erwerbseinkommen erfasst, für bis zu 10 Jahre bzw. die kürzere Kreditlaufzeit) und Tenor Nr. 2 (der Verlust dieses Vorteils durch Kontoauflösung ist kein Entgelt i. S. v. Art. 45 Abs. 2 RL 2007/64/EG, Art. 55 Abs. 2 RL (EU) 2015/2366 und Art. 12 Abs. 3 RL 2014/92/EU); RL 2014/17/EU (ELI http://data.europa.eu/eli/dir/2014/17/oj)
- **Sachverhalt & Auslösefall (AK-3):** Ein Wohnimmobilienkredit gewährt einen Zinsnachlass gegen die Pflicht, einen Teil des Einkommens bis zu 10 Jahre auf ein Zahlungskonto beim Kreditgeber einzuzahlen. Will der Verbraucher das Zahlungskonto wechseln (Art. 10), entfällt der Nachlass. Art. 12 Abs. 3 verweist für Auflösungsentgelte auf Art. 45 PSD1, heute Art. 55 Abs. 2 PSD2 („Sofern Entgelte für die Kündigung des Rahmenvertrags anfallen, müssen sie angemessen und an den Kosten ausgerichtet sein“); Art. 12 Abs. 4 verlangt für sonstige Wechselentgelte, dass sie „angemessen sind und an den tatsächlichen Kosten des betreffenden Zahlungsdienstleisters ausgerichtet sind“. Nach *AFUB* ist der Vorteilsverlust kein Entgelt; Art. 13 Abs. 1 erfasst nur Verluste, die entstehen, weil „ein am Kontowechselverfahren beteiligter Zahlungsdienstleister seinen Verpflichtungen nach Artikel 10 nicht nachkommt“.
- **Wirkung & Begründung (AK-2):** Schutzlücke (`L`): Faktische Wechselkosten liegen außerhalb des Entgeltbegriffs („alle etwaigen Kosten und eventuelle Vertragsstrafen, die der Verbraucher für oder in Bezug auf die Erbringung von mit einem Zahlungskonto verbundenen Diensten an den Zahlungsdienstleister zu entrichten hat“, Art. 2 Nr. 15) und damit außerhalb der Kostenbremsen des Art. 12. Wirkung `W2`: bewusste Regelungsentscheidung, weil Art. 12 Abs. 2 Buchst. a RL 2014/17/EU die Bündelung erlaubt und der EuGH die Abgrenzung bestätigt hat; Umfang und Dauer der Bindung sind begrenzt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** *AFUB* Tenor Nr. 1 begrenzt die Bindung (nicht das gesamte Erwerbseinkommen, höchstens 10 Jahre bzw. Kreditlaufzeit). Weitere Grenzen ziehen nur die allgemeine Transparenz- und Missbrauchskontrolle (Klausel-RL, UGP-RL). Eine Gegenregel in der PAD fehlt; Art. 13 setzt eine Pflichtverletzung nach Art. 10 voraus.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `kontowechselEntgeltZulaessigArt12` modelliert nur Geldentgelte (`entgeltCent`) und die PSD2-Konformität als `Option Bool`; Vorteilsverluste sind nicht modelliert, der Docstring verweist auf *AFUB*. Quellentextbelegter Befund (`B2`) mit externem EuGH-Beleg.

---

<a id="eu-bef-218"></a>
### EU-BEF-218 — Wohnsitzdiskriminierung bei der Kontoeröffnung durch E-Geld- und Zahlungsinstitute weder von Art. 15 PAD (nur Kreditinstitute) noch von der Geoblocking-VO (Finanzdienstleistungsausnahme) erfasst

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`) i.V.m. Geoblocking-VO (`32018R0302`)
- **Normstelle:** Art. 1 Abs. 4 und Art. 15 Satz 1 PAD i.V.m. Art. 1 Abs. 3 Geoblocking-VO
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026; Geoblocking-VO ABl. L 60 I vom 2. 3. 2018 (`32018R0302`)
- **Klassifizierung:** `L` | `W2` | `B1`
- **Lean-Beweise:** `EuLawLean/Zahlungskonten/DurchsetzungUndZahlungsverkehrBruecken.lean` (`theorem cross_act_pad_vs_geoblocking`)
- **Externe Belege:** Art. 2 Abs. 2 Buchst. b RL 2006/123/EG (ELI http://data.europa.eu/eli/dir/2006/123/oj): Finanzdienstleistungen einschließlich Zahlungsdiensten sind vom Anwendungsbereich ausgenommen, damit greift auch das Diskriminierungsverbot des Art. 20 Abs. 2 RL 2006/123/EG nicht
- **Sachverhalt & Auslösefall (AK-3):** Ein Verbraucher mit Wohnsitz in Österreich beantragt bei einem E-Geld-Institut mit Sitz in Deutschland ein IBAN-Konto mit allen drei Funktionen des Art. 1 Abs. 6, das er für Alltagszahlungen nutzen will; der Antrag wird allein wegen des österreichischen Wohnsitzes abgelehnt. Art. 15 schützt nur davor, „nicht von Kreditinstituten aufgrund ihrer Staatsangehörigkeit oder ihres Wohnsitzes oder aus anderen in Artikel 21 der Charta genannten Gründen diskriminiert“ zu werden; nach Art. 1 Abs. 4 gilt Kapitel IV nur für Kreditinstitute, sofern der Mitgliedstaat nicht beschließt, „Kapitel IV auf Zahlungsdienstleister, die keine Kreditinstitute sind, anzuwenden“. Die Geoblocking-VO „gilt nicht für die in Artikel 2 Absatz 2 der Richtlinie 2006/123/EG genannten Tätigkeiten“ (Art. 1 Abs. 3). Lean (`cross_act_pad_vs_geoblocking`): Für `.sonstigerZahlungsdienstleister` ohne nationale Ausweitung (`nationaleAusweitungKapIV = some false`) liefern sowohl die Anwendbarkeit der Geoblocking-VO als auch `diskriminierungVerbotenArt15` `.nein`; für `.kreditinstitut` liefert Art. 15 `.ja`.
- **Wirkung & Begründung (AK-2):** Schutzlücke (`L`) im Zusammenspiel zweier Rechtsakte. Wirkung `W2`: bewusste Beschränkung auf Kreditinstitute (ErwG 12: „Die Bestimmungen dieser Richtlinie über den Zugang zu Zahlungskonten mit grundlegenden Funktionen sollten nur für Kreditinstitute gelten“) mit Öffnungsklausel für die Mitgliedstaaten (Art. 1 Abs. 4 UAbs. 2). Kontowechsel und Entgelttransparenz (Kapitel II und III) gelten dagegen für alle Zahlungsdienstleister.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 9 SEPA-VO erfasst nur Zahler und Zahlungsempfänger bei Euro-Überweisungen und -Lastschriften, nicht die Kontoeröffnung. Art. 36 PSD2 betrifft den Zugang von Zahlungsinstituten zu Bankkonten, nicht von Verbrauchern. Eine unmittelbare Drittwirkung von Art. 18 AEUV oder Art. 21 Abs. 2 GRCh gegenüber privaten Anbietern ist für diese Konstellation nicht geklärt. EuGH-Rechtsprechung zu Art. 15 PAD fehlt. Die Lücke ist national schließbar (Art. 1 Abs. 4 UAbs. 2).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `cross_act_pad_vs_geoblocking` beweist beide Seiten der Lücke im Kernel (`B1`): die Finanzdienstleistungsausnahme der Geoblocking-VO und die Beschränkung des Art. 15 PAD auf Kreditinstitute. Ohne Angabe zur nationalen Ausweitung bleibt das Ergebnis für sonstige Zahlungsdienstleister `.offen`. Die Drittwirkungsfrage (Art. 18 AEUV, Art. 21 GRCh) ist nicht modelliert.

---

<a id="eu-bef-219"></a>
### EU-BEF-219 — FR-Berichtigung R(04) vom 19. 10. 2026: Seeverkehr („par mer“), Notruf-„réponse“ und „formats accessibles“ fehlten in der französischen Erstfassung

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`)
- **Normstelle:** Art. 2 Abs. 2 Buchst. c und Abs. 3, Art. 3 Nr. 34, Art. 4 Abs. 8, Art. 23 Abs. 2, Anhang I Abschnitt IV Buchst. c und Abschnitt V
- **Fassung / Stand:** ABl. L 151 vom 7. 6. 2019 (`32019L0882`, DE unberichtigt außer ErwG 47), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32019L0882.txt` (Art. 2 Abs. 2–3, Art. 3 Nr. 34, Art. 4 Abs. 8, Art. 23 Abs. 2)
- **Externe Belege:** Berichtigung CELEX 32019L0882R(04), ABl. L 2026/90897 vom 19. 10. 2026 (FR, Nr. 1–11; Nr. 3, 5 und 10 „par mer“, Nr. 1–2, 4, 6 und 11 „réponse“ einschließlich ErwG 44–45, Nr. 8 „formats accessibles“); konsolidierte FR-Fassung 02019L0882-20190607 (Rev. 000.003); EN „waterborne passenger transport services“, „answering of emergency communications“, „accessible formats“.
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung erfasst „Personenverkehrsdiensten im Luft-, Bus-, Schienen- und Schiffsverkehr“ und gilt „für die Beantwortung von an die einheitliche europäische Notrufnummer 112 gerichteten Notrufen“; Art. 23 Abs. 2 verlangt: „Diese Behörden stellen diese Informationen auf Antrag in barrierefreien Formaten zur Verfügung.“ Die französische Erstfassung nannte nur die Binnenschifffahrt (*par voie de navigation intérieure*), die *réception* statt der Beantwortung von 112-Notrufen und *formats appropriés* statt barrierefreier Formate. Auslösefall: Website einer Seefähre Marseille–Ajaccio vor dem 19. 10. 2026 nach FR-Erstfassung außerhalb des Art. 2 Abs. 2 Buchst. c.
- **Wirkung & Begründung (AK-2):** Sprachfassungsabweichung (`S`), durch die Berichtigung R(04) mit Wirkung ex tunc beseitigt (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** DE und EN waren stets vollständig; einheitliche Auslegung hätte die Seeschifffahrt auch vor der Berichtigung erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell stützt sich auf die vollständige DE-Fassung; der Dateikopf von `EuLawLean/EAA/GeltungUndAusnahmen.lean` dokumentiert die drei Berichtigungsgegenstände der R(04) inhaltlich.

---

<a id="eu-bef-220"></a>
### EU-BEF-220 — Verweise der EAA auf aufgehobene VO (EG) Nr. 1371/2007, Art. 15–29 VO (EG) Nr. 765/2008 und RL 2008/57/EG — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** Barrierefreiheits-RL / EAA (`32019L0882`) i.V.m. Bahnfahrgastrechte-VO (`32021R0782`)
- **Normstelle:** EAA Art. 3 Nr. 33, Art. 5, Art. 19 Abs. 1 und Art. 20 Abs. 1 UAbs. 4 i.V.m. Art. 2 Abs. 1 und Art. 40 VO (EU) 2021/782
- **Fassung / Stand:** EAA ABl. L 151 vom 7. 6. 2019 (`32019L0882`), VO (EU) 2021/782 (`32021R0782`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32019L0882.txt` (Art. 3 Nr. 33, Art. 5, Art. 19 Abs. 1, Art. 20 Abs. 1), `sources/extracts/32021R0782.txt` (Art. 2 Abs. 1, Art. 40, Anhang IV)
- **Externe Belege:** Art. 39 Abs. 2 VO (EU) 2019/1020 (CELEX 32019R1020; Umleitung der aufgehobenen Art. 15–29 VO (EG) Nr. 765/2008 nach Anhang III); Art. 58 UAbs. 2 RL (EU) 2016/797 (CELEX 32016L0797; Umleitung der RL 2008/57/EG nach Anhang VI); Art. 2 Abs. 2 VO (EG) Nr. 1371/2007 (CELEX 32007R1371: Ausschluss nicht genehmigter Eisenbahnunternehmen).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Nr. 33 EAA definiert Schienenpersonenverkehrsdienste „im Sinne von Artikel 2 Absatz 1 der Verordnung (EG) Nr. 1371/2007 mit Ausnahme der in Artikel 2 Absatz 2 der genannten Verordnung genannten Dienstleistungen“; Art. 19 Abs. 1 und Art. 20 Abs. 1 UAbs. 4 verweisen auf die Marktüberwachungsartikel der VO (EG) Nr. 765/2008. Die VO (EG) Nr. 1371/2007 ist seit 7. 6. 2023 aufgehoben; Art. 40 UAbs. 2 VO (EU) 2021/782 bestimmt: „Bezugnahmen auf die aufgehobene Verordnung gelten als Bezugnahmen auf die vorliegende Verordnung und sind nach Maßgabe der Entsprechungstabelle in Anhang IV zu lesen.“ Anhang IV ordnet Art. 2 Abs. 2 alt keine Entsprechung zu.
- **Wirkung & Begründung (AK-2):** Veraltete Verweise (`V`), durch ausdrückliche Umleitungsnormen aufgefangen (`W1`): Der Ausschluss nicht genehmigter Unternehmen ist in Art. 2 Abs. 1 VO (EU) 2021/782 („nach der Richtlinie 2012/34/EU des Europäischen Parlaments und des Rates“ genehmigte Eisenbahnunternehmen) bereits enthalten; die mitgliedstaatliche Ausnahmeoption für Dienste zu historischen oder touristischen Zwecken nach Art. 2 Abs. 2 neu wird nicht in die EAA übertragen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Alle drei Umleitungen sind ausdrücklich; Art. 30 VO (EG) Nr. 765/2008 (CE-Kennzeichnung, Art. 17 und 22 Abs. 1 Buchst. a EAA) gilt fort.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Bahn-Brücke nutzt `EuLawLean.Bahn` (VO (EU) 2021/782) und dokumentiert die Umleitung samt fehlender Anhang-IV-Entsprechung zu Art. 2 Abs. 2 alt in den Dateiköpfen; der Befund betrifft nur den Normtext.

---

<a id="eu-bef-221"></a>
### EU-BEF-221 — Veraltete Verweise auf RL 93/7/EWG, VO (EG) Nr. 1393/2007 sowie Übergangsvorschriften zum Vereinigten Königreich — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** Brüssel-Ia-VO (`02012R1215-20150226`)
- **Normstelle:** Art. 7 Nr. 4, Art. 28 Abs. 3–4, Art. 51 Abs. 2 und Art. 63 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02012R1215-20150226.txt` (Art. 7 Nr. 4, Art. 28 Abs. 3–4, Art. 51 Abs. 2, Art. 63 Abs. 2)
- **Externe Belege:** RL 2014/60/EU vom 15. 5. 2014 (ABl. L 159/1), **Art. 19** i.V.m. Anhang II (Aufhebung der RL 93/7/EWG und Verweisumleitung); EU-Zustellungsverordnung (EU) 2020/1784 vom 25. 11. 2020 (ABl. L 405/40), **Art. 37 Abs. 2** (Aufhebung der VO (EG) Nr. 1393/2007 und Verweisumleitung auf Art. 22 VO (EU) 2020/1784); Abkommen über den Austritt des Vereinigten Königreichs aus der EU und der EAG (ABl. L 29 vom 31. 1. 2020), **Art. 67 Abs. 2** (Fortgeltung für vor Ende des Übergangszeitraums am 31. 12. 2020 eingeleitete Verfahren).
- **Sachverhalt & Auslösefall (AK-3):** Die Brüssel-Ia-VO verweist in Art. 7 Nr. 4 unverändert auf die „Richtlinie 93/7/EWG“, in Art. 28 Abs. 3–4 auf „Artikel 19 der Verordnung (EG) Nr. 1393/2007“ und nennt in Art. 51 Abs. 2 sowie Art. 63 Abs. 2 weiterhin „im Vereinigten Königreich“ bzw. „des Vereinigten Königreichs“. Alle drei Normbezüge sind seit dem Inkrafttreten der Nachfolgerechtsakte bzw. seit dem Austritt überholt.
- **Wirkung & Begründung (AK-2):** Ursache sind statische Verweisungen auf nachträglich abgelöste Rechtsakte bzw. historische Mitgliedschaftsregeln (`V`). Die Wirkung ist **`W1`** (**kein materielles Loophole**), da jedes der drei Bezugsfelder durch ausdrückliche Nachfolge- und Übergangsbestimmungen aufgefangen ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Verweisungsumleitungen durch **Art. 19** i.V.m. Anhang II RL 2014/60/EU (Kulturgüter) und **Art. 37 Abs. 2** VO (EU) 2020/1784 (Zustellung); für das Vereinigte Königreich greift für Altfälle (Verfahrenseinleitung vor dem 1. 1. 2021) **Art. 67 Abs. 2** des Austrittsabkommens und für Neuverfahren autonomes/völkerrechtliches Zuständigkeitsrecht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell kennzeichnet für das Vereinigte Königreich (vorbehaltlich Altfällen nach Art. 67 Austrittsabkommen) den Nicht-Mitgliedstaat-Status und vermengt keine aufgehobenen Verweisziele.

---

<a id="eu-bef-222"></a>
### EU-BEF-222 — Deutsche Amtsblatt-Redaktionsfehler („Rechtsbehelfeingelegt“, „auf öffentlichen Urkunden“, „in den allen Mitgliedstaaten“)

- **Rechtsakt / CELEX:** Brüssel-Ia-VO (`02012R1215-20150226`, `32012R1215`)
- **Normstelle:** Art. 45 Abs. 1 Buchst. b, Art. 58 Abs. 1 UAbs. 2 und Art. 65 Abs. 2 Satz 2
- **Fassung / Stand:** Konsolidierte Fassung 26. 2. 2015 (`02012R1215-20150226`) & Erstfassung ABl. L 351/1 (`32012R1215`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02012R1215-20150226.txt`, `sources/extracts/32012R1215.txt` (Art. 45 Abs. 1 Buchst. b, Art. 58 Abs. 1 UAbs. 2 und Art. 65 Abs. 2 Satz 2)
- **Sachverhalt & Auslösefall (AK-3):** Sowohl in der Erstfassung (`32012R1215`) als auch in der konsolidierten Fassung (`02012R1215-20150226`) finden sich drei rein sprachliche Satz- und Schreibfehler des deutschen Amtsblatttexts: in Art. 45 Abs. 1 Buchst. b fehlt ein Leerzeichen („keinen Rechtsbehelfeingelegt, obwohl er die Möglichkeit dazu hatte“), Art. 58 Abs. 1 UAbs. 2 weist einen Kasusfehler auf („sind auf öffentlichen Urkunden sinngemäß anzuwenden“ statt „öffentliche Urkunden“), und Art. 65 Abs. 2 Satz 2 verdoppelt den Artikel („werden in den allen Mitgliedstaaten anerkannt“).
- **Wirkung & Begründung (AK-2):** Ursache sind rein redaktionelle Satz-/Tippfehler im deutschen Amtsblatt ohne Normverschiebung (`S`). Die Wirkung ist **`W1`** (**kein materielles Loophole**), da der normative Gehalt in allen drei Fällen völlig eindeutig ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eindeutige Auslegung nach Wortlautzusammenhang und einheitlicher Systematik der übrigen Sprachfassungen; alle drei Vorschriften gelten unmittelbar mit ihrem eindeutigen Sinngehalt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell übernimmt in `RechtshaengigkeitUndAnerkennung.lean` die wörtlichen Zitate unverfälscht (sodass `tools/check_quotes.py` die Originalfassung exakt verifiziert), wendet Art. 45 Abs. 1 Buchst. b aber inhaltlich zutreffend auf die Nichteinlegung des Rechtsbehelfs an.

---

<a id="eu-bef-223"></a>
### EU-BEF-223 — Redaktionelle Fehler der deutschen Fassung (Kasus, Numerus, Reihenfolge der Organe)

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`)
- **Normstelle:** Art. 9 Abs. 3 Buchst. a, Art. 27 Abs. 1 Satz 2 und Anhang Nr. 29
- **Fassung / Stand:** Konsolidierte Fassung vom 12. 9. 2026 (`02017R2394-20260912`), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02017R2394-20260912.txt` (Art. 9 Abs. 3 Buchst. a, Art. 27 Abs. 1 Satz 2, Anhang Nr. 29)
- **Externe Belege:** Englische konsolidierte Fassung der VO (EU) 2017/2394 (Stand 12. 9. 2026): Art. 9 Abs. 3 Buchst. a *related to an infringement covered by this Regulation*, Art. 27 Abs. 1 Satz 2 *Each Member State shall without delay notify the Commission of the list of those entities*, Anhang Nr. 29 *Regulation (EU) 2023/2854 of the European Parliament and of the Council*.
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung enthält drei redaktionelle Fehler: (1) Art. 9 Abs. 3 Buchst. a gewährt Zugang zu Unterlagen „in Bezug auf einem Verstoß nach dieser Verordnung“ (Dativ statt Akkusativ); (2) Art. 27 Abs. 1 Satz 2 lautet „Jeder Mitgliedstaat übermitteln der Kommission unverzüglich die Liste dieser Einrichtungen“ (Plural statt Singular); (3) Anhang Nr. 29 nennt die „Verordnung (EU) 2023/2854 des Rates und des Europäischen Parlaments vom 13. Dezember 2023“ in vertauschter Organreihenfolge. Der dritte Fehler stammt bereits aus dem Änderungsbefehl in Art. 47 Data Act.
- **Wirkung & Begründung (AK-2):** Rein sprachlich-redaktionelle Mängel (`S`) ohne Abweichung in Tatbestand oder Rechtsfolge (`W1`, kein materielles Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bedeutung und Verweisungsziel sind in allen drei Fällen eindeutig, wie der Vergleich mit der englischen Fassung bestätigt; die Verordnung (EU) 2023/2854 ist über Nummer, Datum und Titel zweifelsfrei bestimmt. Den Zitierfehler „Verordnung Nr. (EU)“ in Anhang Nr. 27 erfasst bereits [EU-BEF-254](#eu-bef-254) über Art. 10 Abs. 2 Geoblocking-VO.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Sammelbefund (`B2`); die Lean-Zitate geben den amtlichen Wortlaut unverändert wieder, das Modell verwendet die Normen in ihrer eindeutigen Bedeutung.

---

<a id="eu-bef-224"></a>
### EU-BEF-224 — Doppelte Anfügung einer Nr. 29 im CPC-Anhang (Data Act und Recht auf Reparatur) — durch Berichtigung ABl. L 90848/2026 zu Nr. 30 bereinigt

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`), Data Act (`32023R2854`) & Recht auf Reparatur (`32024L1799`)
- **Normstelle:** Anhang Nr. 29 und 30 i.V.m. Data Act Art. 47 und RL (EU) 2024/1799 Art. 18
- **Fassung / Stand:** CPC-VO konsolidiert 12. 9. 2026 nach Berichtigung ABl. L 90848 vom 7. 10. 2026 (`02017R2394-20260912`), Data Act ABl. L, 2023/2854 vom 22. 12. 2023 (`32023R2854`) und RL (EU) 2024/1799, ABl. L, 2024/1799 vom 10. 7. 2024 (`32024L1799`), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02017R2394-20260912.txt` (Anhang Nr. 29 und 30, Berichtigungsvermerk), `sources/extracts/32023R2854.txt` (Art. 47), `sources/extracts/32024L1799.txt` (Art. 18)
- **Sachverhalt & Auslösefall (AK-3):** Art. 47 Data Act und Art. 18 RL (EU) 2024/1799 ordnen jeweils an: „Im Anhang der Verordnung (EU) 2017/2394 wird folgende Nummer angefügt:“, und beide vergeben die Nummer 29. Die konsolidierte Fassung führt die Reparatur-RL nach der „Berichtigung, ABl. L 90848 vom 7.10.2026, S. 1 (2024/1799)“ als „30. Richtlinie (EU) 2024/1799 des Europäischen Parlaments und des Rates vom 13. Juni 2024“. Auslösefall: Zwischen der Anwendung des R2R-Eintrags am 31. 7. 2026 und der Berichtigung vom 7. 10. 2026 bezeichnete Anhang Nr. 29 zwei verschiedene Rechtsakte.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Nummernkollision paralleler Änderungsbefehle (`K`). Die Wirkung ist `W1`, weil beide Rechtsakte über ihre Bezeichnung eindeutig erfasst sind und die Berichtigung die Nummerierung bereinigt hat (kein materielles Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Berichtigung ABl. L 90848 vom 7. 10. 2026 beseitigt die Kollision; der Schutzumfang des Anhangs war zu keinem Zeitpunkt berührt. Dieselbe Kollisionslage besteht in Anhang I der Verbandsklagen-RL (vgl. [EU-BEF-288](#eu-bef-288)).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`). `cpc_nr29_kollision_und_berichtigung_c1` in `AnhangUndDurchsetzungsbruecken.lean` dokumentiert die Erstfassungsnummern und die bereinigte Zuordnung als Tabellensatz und ist deshalb kein eigener `B1`-Nachweis.

---

<a id="eu-bef-225"></a>
### EU-BEF-225 — Statische Altverweise der CPC-VO auf aufgehobene Rechtsakte (RL 2009/22/EG; Anhang Nr. 7, 13 und 14) — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** CPC-VO (`02017R2394-20260912`), Verbandsklagen-RL (`02020L1828-20260802`), Bahnfahrgastrechte-VO (`32021R0782`) & Verbraucherkredit-RL (`02023L2225-20231030`)
- **Normstelle:** Art. 2 Abs. 5 und Anhang Nr. 7, 13 und 14 i.V.m. RL (EU) 2020/1828 Art. 21, VO (EU) 2021/782 Art. 40 und RL (EU) 2023/2225 Art. 47
- **Fassung / Stand:** CPC-VO konsolidiert 12. 9. 2026 (`02017R2394-20260912`), Verbandsklagen-RL konsolidiert 2. 8. 2026 (`02020L1828-20260802`), VO (EU) 2021/782, ABl. L 172 vom 17. 5. 2021 (`32021R0782`) und CCD2 konsolidiert 30. 10. 2023 (`02023L2225-20231030`), Stand 11. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02017R2394-20260912.txt` (Art. 2 Abs. 5, Anhang Nr. 7, 13 und 14), `sources/extracts/02020L1828-20260802.txt` (Art. 21), `sources/extracts/32021R0782.txt` (Art. 40), `sources/extracts/02023L2225-20231030.txt` (Art. 47)
- **Externe Belege:** RL (EU) 2023/2673 vom 22. 11. 2023, ABl. L, 2023/2673, Art. 3 (Aufhebung der RL 2002/65/EG mit Wirkung vom 19. 6. 2026; Bezugnahmen gelten als Bezugnahmen auf die RL 2011/83/EU).
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 5 lautet weiterhin: „Diese Verordnung berührt nicht die Richtlinie 2009/22/EG des Europäischen Parlaments und des Rates“. Der Anhang führt unverändert die „Richtlinie 2002/65/EG des Europäischen Parlaments und des Rates vom 23. September 2002 über den Fernabsatz von Finanzdienstleistungen an Verbraucher“ (Nr. 7), die VO (EG) Nr. 1371/2007 (Nr. 13) und die RL 2008/48/EG (Nr. 14). Diese Akte sind aufgehoben: „Die Richtlinie 2009/22/EG wird mit Wirkung vom 25. Juni 2023 unbeschadet des Artikels 22 Absatz 2 der vorliegenden Richtlinie aufgehoben.“ (Art. 21 RL (EU) 2020/1828), „Die Verordnung (EG) Nr. 1371/2007 wird mit Wirkung vom 7. Juni 2023 aufgehoben.“ (Art. 40 VO (EU) 2021/782) und „Die Richtlinie 2008/48/EG wird mit Wirkung vom 20. November 2026 aufgehoben.“ (Art. 47 RL (EU) 2023/2225); die RL 2002/65/EG ist seit dem 19. 6. 2026 aufgehoben. Auslösefall: Eine koordinierte Aktion wegen Verstößen gegen die VO (EU) 2021/782 stützt sich auf Anhang Nr. 13, der nur die Vorgängerverordnung nennt.
- **Wirkung & Begründung (AK-2):** Ursache sind statische Verweise auf aufgehobene Rechtsakte (`V`). Die Wirkung ist `W1` (kein materielles Loophole), weil alle vier Nachfolgeakte ausdrückliche Umleitungsnormen enthalten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 21 RL (EU) 2020/1828 und Art. 47 RL (EU) 2023/2225 bestimmen: „Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie“; Art. 40 VO (EU) 2021/782: „Bezugnahmen auf die aufgehobene Verordnung gelten als Bezugnahmen auf die vorliegende Verordnung“; für Nr. 7 leitet Art. 3 RL (EU) 2023/2673 auf die VRRL um. Für Kreditverträge, die am 20. 11. 2026 bestehen, bleibt Nr. 14 unmittelbar maßgeblich: „Ungeachtet des Unterabsatzes 1 gilt für Kreditverträge, die am 20. November 2026 bestehen, bis zu deren Beendigung weiter die Richtlinie 2008/48/EG.“ Gleichlaufende Altverweise in Anhang I der Verbandsklagen-RL erfasst [EU-BEF-286](#eu-bef-286), den Parallelfall in der VRRL [EU-BEF-292](#eu-bef-292).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`). `cpcAnhangStatus` bildet die Umleitungsstichtage (`20230607`, `20260619`, `20261120`) als `.ueberUmleitungsnormInAnhang` ab und prüft sie in `cpc_anhang_zweiseitige_stichtagskanten`; die Fortgeltung für Altkreditverträge ist nicht gesondert modelliert.

---

<a id="eu-bef-226"></a>
### EU-BEF-226 — Redaktionsfehlverweis in Art. 16 Abs. 2 UAbs. 2 („Artikel 14 Absatz 2 Buchstabe a“ statt „Buchstabe b“) — durch UAbs. 3 und Auslegungszusammenhang aufgefangen

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`)
- **Normstelle:** Art. 16 Abs. 2 UAbs. 2–3 i.V.m. Art. 14 Abs. 2 Buchst. a–b
- **Fassung / Stand:** Konsolidierte Fassung vom 20. 11. 2024 (`02024R2847-20241120`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/CRA/HerstellerUndMeldepflichten.lean` (`theorem art16_2_fehlverweis_lesarten`)
- **Externe Belege:** Englische Fassung Art. 16 Abs. 2 UAbs. 2 VO (EU) 2024/2847 (CELLAR `02024R2847-20241120` EN: „Article 14(2), point (a)“ — gleichlautender Redaktionsfehler über Sprachfassungen hinweg).
- **Sachverhalt & Auslösefall (AK-3):** Art. 16 Abs. 2 UAbs. 2 erlaubt einem CSIRT das Hinausschieben der Weiterleitung einer Schwachstellenmeldung ausdrücklich „angesichts des vom Hersteller gemäß Artikel 14 Absatz 2 Buchstabe a der vorliegenden Verordnung angegebenen Grades der Sensibilität der gemeldeten Informationen“. Art. 14 Abs. 2 Buchst. a betrifft jedoch ausschließlich die 24h-Frühwarnung („Angabe der Mitgliedstaaten“), während der Sensibilitätsgrad systematisch in Art. 14 Abs. 2 Buchst. b (72h-Schwachstellenmeldung) geregelt ist — worauf Art. 16 Abs. 2 UAbs. 3 direkt im Anschluss zutreffend mit Buchst. b verweist (`art16_2_fehlverweis_lesarten`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein übergreifender Redaktionsfehlverweis innerhalb des Gesetzestextes (`V`, in gleicher Weise im englischen Originaltext vorhanden, daher kein Sprachfassungsfehler `S`). Die Wirkung ist **`W1`** (**kein materielles Loophole**), weil der Sensibilitätsgrad unter „insbesondere“ ohnehin nur einen Beispielsgesichtspunkt für das Tatbestandsmerkmal „Unter außergewöhnlichen Umständen“ bildet und das Hinausschieben in UAbs. 2–3 selbständig an berechtigte Cybersicherheitsgründe geknüpft bleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Teleologische Verweisberichtigung auf Art. 14 Abs. 2 Buchst. b anhand von Art. 16 Abs. 2 UAbs. 3 sowie selbständiger Auffangtatbestand über „Unter außergewöhnlichen Umständen“ (Aufschub „aus berechtigten Gründen im Zusammenhang mit der Cybersicherheit so lange, wie unbedingt erforderlich“).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell belegt sowohl die Abweichung zwischen wörtlicher Lesart (Aufschub-Erwägung scheitert mangels Buchst.-a-Sensibilität) und teleologischer Lesart nach Buchst. b als auch die Unabhängigkeit des Aufschubs bei „insbesondere“-Umständen (`art16_2_fehlverweis_lesarten`).

---

<a id="eu-bef-227"></a>
### EU-BEF-227 — Berichtigungsgeschichte zu Art. 64 Abs. 10 („Absätzen 3 bis 9“ → „Absätzen 2 bis 9“) samt Satzfehler „nicht für.“

- **Rechtsakt / CELEX:** CRA (`02024R2847-20241120`, `32024R2847`)
- **Normstelle:** Art. 64 Abs. 10
- **Fassung / Stand:** Konsolidierte Fassung 20. 11. 2024 (`02024R2847-20241120`) vs. Erstfassung ABl. L 2024/2847 (`32024R2847`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02024R2847-20241120.txt`, `sources/extracts/32024R2847.txt` (Art. 64 Abs. 10)
- **Sachverhalt & Auslösefall (AK-3):** Die Erstfassung (`32024R2847`) verwies in Art. 64 Abs. 10 fehlerhaft nur auf „Abweichend von den Absätzen 3 bis 9 gelten die in diesen Absätzen genannten Geldbußen nicht für“, wodurch Verstöße gegen die in **Absatz 2** verorteten Art.-14-Meldepflichten für Kleinunternehmen dem Wortlaut nach unprivilegiert geblieben wären. In der konsolidierten Fassung (`02024R2847-20241120`) ist dieser Verweis bereits auf „Abweichend von den Absätzen 2 bis 9 gelten die in diesen Absätzen genannten Geldbußen nicht für.“ berichtigt (unter Entstehung eines rein typografischen Punkts nach „nicht für.“).
- **Wirkung & Begründung (AK-2):** Ursache ist eine bereits behobene Berichtigungs- und Satzabweichung (`S`). Die Wirkung ist **`W1`** (**kein materielles Loophole**), weil die Korrektur auf „Absätzen 2 bis 9“ den offenkundigen Verweisungsfehler der Erstfassung (bestätigt durch ErwG 120 Satz 7) noch vor Geltungsbeginn bereinigt hat und der Satzzeichenfehler „nicht für.“ sinnneutral ist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erledigter Berichtigungsbefund; Maßgeblichkeit der berichtigten Fassung („Absätzen 2 bis 9“ im Einklang mit Art. 14 und ErwG 120 Satz 7).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Alle Modulköpfe und Vergleichszitate in `EuLawLean/CRA/*` arbeiten wörtlich mit der berichtigten Fassung `02024R2847-20241120` und dokumentieren das frühere Erstfassungszitat `art64_10_erstfassung` als historischen Beleg.

---

<a id="eu-bef-228"></a>
### EU-BEF-228 — Ausgelaufene 15-Monats-Übergangsgrenze (24. 12. 2024) und Lücke vor Geltungsbeginn in Art. 4 Abs. 6

- **Rechtsakt / CELEX:** DGA (`02022R0868-20220603`)
- **Normstelle:** Art. 4 Abs. 6
- **Fassung / Stand:** Konsolidierte Fassung vom 3. 6. 2022 (`02022R0868-20220603`), Stand 10. 12. 2026; Geltung bis: 24. 12. 2024
- **Klassifizierung:** `G` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/DGA/OeffentlicheDaten.lean` (`theorem art4_6_uebergangsfrist_grenzen`, `theorem art4_6_luecke_zwischen_inkrafttreten_und_geltungsbeginn`)
- **Externe Belege:** DGA ErwG 14 (`32022R0868`: Beendigung langfristiger Vereinbarungen innerhalb von 30 Monaten nach Inkrafttreten); vgl. zu den Altverträgen unter Erfüllung von Abs. 2–3 [EU-BEF-041](#eu-bef-041).
- **Sachverhalt & Auslösefall (AK-3):** Art. 4 Abs. 6 ordnet für vor dem 23. Juni 2022 geschlossene, die Absätze 2 und 3 nicht erfüllende Ausschließlichkeitsvereinbarungen die Beendigung „zum Ende des anwendbaren Vertrags, auf jeden Fall aber zum 24. Dezember 2024“ an — das sind rechnerisch 30 Monate ab Inkrafttreten (23. 6. 2022), aber nur 15 Monate ab Geltungsbeginn am 24. September 2023 nach Art. 38 (`art4_6_uebergangsfrist_grenzen`), sodass zwischen Inkrafttreten und Geltungsbeginn keine DGA-Durchsetzung griff (`art4_6_luecke_zwischen_inkrafttreten_und_geltungsbeginn`). Am Stichtag 24. Dezember 2024 tritt der harte Ablauf-Cliff ein (`20241224` noch erfasst, `20241225` beendet).
- **Wirkung & Begründung (AK-2):** Zeitlicher Schwellensprung (`G`), der allerdings zum aktuellen Stand (10. 12. 2026) mit Ablauf des **24. 12. 2024** ohne verbleibende zukünftige Rechtsfolge ausgelaufen ist (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bewusste Stichtagsregelung in Art. 4 Abs. 6 i.V.m. ErwG 14 (30 Monate Übergangszeit ab Inkrafttreten am 23. 6. 2022), die bestehende Altverträge benachteiligt bzw. beendet und keine Schutzlücke für Neuverträge eröffnet. Für Altverträge, die Abs. 2–3 *erfüllen* aber länger als 12 Monate laufen, besteht allerdings das gesonderte Übergangsproblem nach [EU-BEF-041](#eu-bef-041) fort.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell beweist beidseitig die Stichtagsgrenzen rund um den 24. 12. 2024 (`20241224` vs. `20241225`, `art4_6_uebergangsfrist_grenzen`) sowie die zeitliche Lücke vor dem 24. 9. 2023 (`art4_6_luecke_zwischen_inkrafttreten_und_geltungsbeginn`).

---

<a id="eu-bef-229"></a>
### EU-BEF-229 — Ausgelassene Jahreszahl „2022“ in Art. 24 Abs. 2 der deutschen Fassung — durch Art. 24 Abs. 1 UAbs. 2 aufgefangen

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`)
- **Normstelle:** Art. 24 Abs. 2 i.V.m. Art. 24 Abs. 1 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 22. 5. 2019 (`02019L0770-20190522`, nicht durch Berichtigung L 305/62 behoben), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02019L0770-20190522.txt` (Art. 24 Abs. 1 UAbs. 2 und Abs. 2)
- **Externe Belege:** Englische Amtsblattfassung der RL (EU) 2019/770 Art. 24 Abs. 2 (CELLAR `32019L0770` EN: „The provisions of this Directive shall apply to the supply of digital content or digital services which occurs from 1 January 2022 with the exception of Articles 19 and 20 of this Directive which shall apply only to contracts concluded from that date“).
- **Sachverhalt & Auslösefall (AK-3):** In der deutschen Fassung des Art. 24 Abs. 2 fehlt die Jahreszahl `2022`: „Die Bestimmungen dieser Richtlinie gelten für die Bereitstellung digitaler Inhalte oder digitaler Dienstleistungen, die ab dem 1. Januar erfolgt mit Ausnahme der Artikel 19 und 20 dieser Richtlinie, die nur auf Verträge Anwendung finden, die ab diesem Tag geschlossen werden.“ Auch die Berichtigung ABl. L 305/62 (`02019L0770-20190522`) hat diese Auslassung nicht korrigiert.
- **Wirkung & Begründung (AK-2):** Ursache ist ein eindeutiger deutscher Redaktions-/Sprachfassungsfehler (`S`). Die Wirkung ist **`W1`** (**kein materielles Loophole**), weil unmittelbar darüber in Art. 24 Abs. 1 UAbs. 2 verbindlich geregelt ist: „Sie wenden diese Vorschriften ab dem 1. Januar 2022 an.“ (und „ab diesem Tag“ in Abs. 2 selbst an den 1. 1. 2022 anschließt, ebenso bestätigt durch die englische Fassung `from 1 January 2022`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eindeutige systematische Ergänzung aus Art. 24 Abs. 1 UAbs. 2 sowie sprachvergleichende Auslegung nach ständiger EuGH-Rechtsprechung (einheitliche Auslegung nach dem wirklichen Willen des Gesetzgebers anhand aller Sprachfassungen); keinerlei zeitliche Schutzlücke entsteht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell in `GeltungUndBereitstellung.lean` verwendet durchgängig das eindeutige gesetzliche Anwendungsdatum `20220101` (1. Januar 2022).

---

<a id="eu-bef-230"></a>
### EU-BEF-230 — Veraltete Verweise auf aufgehobene RL 2002/65/EG und RL 2003/98/EG in Art. 3 Abs. 5 DIRL — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** Digitale-Inhalte-RL (`02019L0770-20190522`) & Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** Art. 3 Abs. 5 Buchst. e und Buchst. h
- **Fassung / Stand:** DIRL konsolidiert 22. 5. 2019 (`02019L0770-20190522`) & VRRL konsolidiert 27. 9. 2026 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02019L0770-20190522.txt` (Art. 3 Abs. 5 Buchst. e und h), `sources/extracts/02011L0083-20260927.txt` (Art. 2 Nr. 12 VRRL)
- **Externe Belege:** RL (EU) 2023/2673 vom 22. 11. 2023 (ABl. L 2023/2673), **Art. 3** (Aufhebung der RL 2002/65/EG mit Wirkung zum 19. 6. 2026 und Umleitung von Verweisen auf die neue Finanzdienstleistungsdefinition, die in `02011L0083-20260927.txt` Art. 2 Nr. 12 wörtlich vorliegt); Open-Data-RL (EU) 2019/1024 vom 20. 6. 2019 (ABl. L 172/56), **Art. 19** i.V.m. Anhang III (Aufhebung der RL 2003/98/EG und Verweis-Entsprechungstabelle). (Ergänzend: Art. 23 Abs. 2 DIRL als erledigte Änderungsnorm zur inzwischen durch RL (EU) 2020/1828 aufgehobenen Unterlassungsklagen-RL 2009/22/EG.)
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Abs. 5 Buchst. e DIRL klammert „Finanzdienstleistungen im Sinne des Artikels 2 Buchstabe b der Richtlinie 2002/65/EG“ und Art. 3 Abs. 5 Buchst. h DIRL „digitale Inhalte, die gemäß der Richtlinie 2003/98/EG des Europäischen Parlaments und des Rates“ (von öffentlichen Stellen der Mitgliedstaaten bereitgestellt werden) aus dem Anwendungsbereich aus. Beide in Bezug genommenen Richtlinien sind inzwischen aufgehoben und ersetzt.
- **Wirkung & Begründung (AK-2):** Ursache sind formale statische Verweise auf zwischenzeitlich aufgehobene Richtlinien (`V`). Die Wirkung ist **`W1`** (**kein materielles Loophole**), da beide Verweise ausdrücklich durch Umleitungsklauseln der Nachfolgerechtsakte aufgefangen werden: **Art. 3** RL (EU) 2023/2673 für Finanzdienstleistungen (Art. 2 Nr. 12 VRRL, in Kraft ab 19. 6. 2026) und **Art. 19** RL (EU) 2019/1024 i.V.m. Anhang III für PSI-/Open-Data-Inhalte öffentlicher Stellen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Ausdrückliche dynamische Verweisungsumleitungen in **Art. 3** RL (EU) 2023/2673 sowie **Art. 19** i.V.m. Anhang III RL (EU) 2019/1024 schließen jedes Regelungsvakuum.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell in `GeltungUndBereitstellung.lean` bildet beide Bereichsausnahmen (`.finanzdienstleistung` und `.oeffentlicheStelle2003_98`) sachlich ohne Verweislücke ab.

---

<a id="eu-bef-231"></a>
### EU-BEF-231 — Redaktionsfehlverweis in Art. 26 Abs. 11 Buchst. a (DE/EN: „Absatz 8 Unterabsatz 2“ statt „Unterabsatz 3“) — durch Del. VO 2025/1190 aufgelöst

- **Rechtsakt / CELEX:** DORA (`02022R2554-20221227`)
- **Normstelle:** Art. 26 Abs. 11 Buchst. a i.V.m. Art. 26 Abs. 8
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 12. 2022 (`02022R2554-20221227`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02022R2554-20221227.txt` (Art. 26 Abs. 1, Abs. 8 UAbs. 2–3 und Abs. 11 Buchst. a)
- **Externe Belege:** Delegierte Verordnung (EU) 2025/1190 (TLPT-RTS), ELI `https://eur-lex.europa.eu/eli/reg_del/2025/1190/oj`; englische Fassung von Art. 26 Abs. 11 Buchst. a aus CELLAR `32022R2554` (*„paragraph 8, second subparagraph“*); vgl. strukturell ähnlich zum CRA [EU-BEF-226](#eu-bef-226).
- **Sachverhalt & Auslösefall (AK-3):** Für den Erlass technischer Regulierungsstandards zur Ermittlung der TLPT-pflichtigen Finanzunternehmen verweist Art. 26 Abs. 11 Buchst. a sowohl in der deutschen Fassung („die für die Zwecke der Anwendung von Absatz 8 Unterabsatz 2 herangezogenen Kriterien;“) als auch in der englischen Fassung auf Absatz 8 **Unterabsatz 2**. Absatz 8 Unterabsatz 2 regelt jedoch ausschließlich den Einsatz interner bzw. externer Prüfer, während die Kriterien zur Ermittlung der TLPT-pflichtigen Finanzunternehmen — auf die Art. 26 Abs. 1 Satz 1 zutreffend mit „Gemäß Absatz 8 Unterabsatz 3 des vorliegenden Artikels ermittelte Finanzunternehmen“ abstellt — in **Unterabsatz 3** stehen.
- **Wirkung & Begründung (AK-2):** Ursache ist ein offensichtlicher interner Binnenverweisfehler (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Systematik, Normzweck (Art. 26 Abs. 1 Satz 1 und Abs. 8 UAbs. 3) sowie die inzwischen erlassene Delegierte Verordnung (EU) 2025/1190 den Auftrag eindeutig auf Unterabsatz 3 beziehen und rechtlich auflösen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Systematische Auslegung über Art. 26 Abs. 1 Satz 1 i.V.m. Abs. 8 UAbs. 3 sowie faktische Erledigung der RTS-Ermächtigungsgrundlage durch Erlass des TLPT-RTS (Delegierte VO (EU) 2025/1190).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Redaktionsbefund (`B2`); im Lean-Modell `DrittparteienUndCTPP.lean` wird die TLPT-Pflicht an die Ermittlung nach Art. 26 Abs. 8 UAbs. 3 geknüpft und der Fehlverweis lediglich dokumentiert.

---

<a id="eu-bef-232"></a>
### EU-BEF-232 — Grenzabweichung bei kleiner EbAV: Art. 3 Nr. 53 (< 100 in DE/EN/FR) vs. ErwG 42 („nicht mehr als 100“)

- **Rechtsakt / CELEX:** DORA (`02022R2554-20221227`, `32022R2554`)
- **Normstelle:** Art. 3 Nr. 53 i.V.m. Art. 16 Abs. 1 und ErwG 42
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 12. 2022 (`02022R2554-20221227`) & Erstfassung (`32022R2554`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/DORA/GeltungUndVerhaeltnismaessigkeit.lean` (`theorem ebav_100_vollrahmen_nach_art3_nr53`, `theorem ebav_100_divergenz_art3_nr53_vs_erwg42`)
- **Externe Belege:** Art. 5 RL (EU) 2016/2341 (EbAV-II, Schwellenwert unter 100); englische (*„fewer than 100“*) und französische (*„moins de 100“*) Sprachfassung von Art. 3 Nr. 53 aus CELLAR `32022R2554`.
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Nr. 53 definiert „kleine Einrichtung der betrieblichen Altersversorgung“ für den Zugang zum vereinfachten IKT-Risikomanagementrahmen (Art. 16 Abs. 1) als Einrichtung, „die Altersversorgungssysteme mit insgesamt weniger als 100 Versorgungsanwärtern betreibt“ (streng `< 100`). Demgegenüber spricht ErwG 42 (`32022R2554`) bei der Bezugnahme auf Art. 5 der RL (EU) 2016/2341 ungenau von Einrichtungen, „die zusammen nicht mehr als 100 Mitglieder haben“ (`≤ 100`). Bei exakt 100 Versorgungsanwärtern fiele die EbAV nach Art. 3 Nr. 53 in den Vollrahmen (Art. 5–15), nach dem Wortlaut von ErwG 42 noch unter Art. 16 (`ebav_100_divergenz_art3_nr53_vs_erwg42`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Unstimmigkeit zwischen Legaldefinition und Erwägungsgrund (`K`). Die Wirkung ist jedoch `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 3 Nr. 53 in allen geprüften Sprachfassungen (DE, EN und FR) eindeutig `< 100` anordnet (im Einklang mit Art. 5 RL (EU) 2016/2341) und ein unverbindlicher Erwägungsgrund den klaren verfügenden Text nicht verdrängen kann.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach ständiger EuGH-Rechtsprechung können Erwägungsgründe den verbindlichen verfügenden Teil eines Unionsrechtsakts auslegen, aber keine von seinem eindeutigen Wortlaut abweichende Ausnahme begründen; anders als bei Art. 2 Abs. 3 Buchst. c (exakt 15) liegt hier keine gleichrangige Sprachfassungsdivergenz vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell dokumentiert in `LesartEbavSchwelle100` ausdrücklich die Verbindlichkeit von `.wortlautArt3Nr53Streng` (`< 100`) gegenüber dem strikt nachrangigen `.erwg42NichtMehrAls100` (`ebav_100_vollrahmen_nach_art3_nr53`, `ebav_100_divergenz_art3_nr53_vs_erwg42`).

---

<a id="eu-bef-233"></a>
### EU-BEF-233 — Nur-deutsche Übersetzungsfehler (Art. 16 Abs. 3, Art. 28 Abs. 2 und Abs. 9) sowie Berichtigung zu Art. 6 Abs. 8 Buchst. h (ABl. L 90822/2024)

- **Rechtsakt / CELEX:** DORA (`02022R2554-20221227`, `32022R2554`)
- **Normstelle:** Art. 6 Abs. 8 Buchst. h, Art. 16 Abs. 3 Buchst. a, Art. 28 Abs. 2 und Art. 28 Abs. 9 UAbs. 1 Satz 2
- **Fassung / Stand:** Konsolidierte Fassung inkl. Berichtigung ABl. L 90822 vom 19. 12. 2024 (`02022R2554-20221227`) & Erstfassung (`32022R2554`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02022R2554-20221227.txt` (Art. 6 Abs. 8 Buchst. h, Art. 16 Abs. 3 Buchst. a, Art. 28 Abs. 2 Satz 1, Art. 28 Abs. 9 UAbs. 1), `sources/extracts/32022R2554.txt` (Erstfassung Art. 6 Abs. 8 Buchst. h)
- **Externe Belege:** Berichtigung ABl. L 90822 vom 19. 12. 2024; englische Sprachfassung aus CELLAR `32022R2554` (*„paragraph 1, second subparagraph, point (a)“* in Art. 16 Abs. 3 Buchst. a; *„Financial entities“* in Art. 28 Abs. 2; *„draft implementing technical standards“* in Art. 28 Abs. 9); Delegierte VO (EU) 2024/1774 (zu Art. 16 Abs. 3); Durchführungsverordnung (EU) 2024/2956 (zu Art. 28 Abs. 9); vgl. ähnlich zu Redaktionsfehlern [EU-BEF-222](#eu-bef-222).
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Sprachfassung der DORA weist vier punktuelle Übersetzungs- und Redaktionsfehler auf: (1) In Art. 16 Abs. 3 Buchst. a verweist nur der deutsche Text auf „in Absatz 1 Unterabsatz 1 Buchstabe a“ (Unterabsatz 1 besitzt keine Buchstaben; englisch korrekt *„second subparagraph“*). (2) Art. 28 Abs. 2 Satz 1 beginnt deutsch mit „Finanzinstitute, bei denen es sich weder um die in Artikel 16 Absatz 1 Unterabsatz 1 genannten Unternehmen noch um Kleinstunternehmen handelt“, obwohl der definierte Oberbegriff nach Art. 2 Abs. 2 „Finanzunternehmen“ lautet (englisch *„Financial entities“*). (3) Art. 28 Abs. 9 UAbs. 1 verlangt in Satz 1 „Entwürfe technischer Durchführungsstandards“, in Satz 2 jedoch versehentlich „diese Entwürfe technischer Regulierungsstandards“ (englisch einheitlich ITS). (4) In der Erstfassung (`32022R2554`) bezog Art. 6 Abs. 8 Buchst. h („für IKT-bezogene Vorfälle eine Kommunikationsstrategie dargelegt wird, die gemäß Artikel 14 offengelegt werden muss“) die Offenlegungspflicht sprachlich schief auf die Strategie statt auf die Vorfälle (durch Berichtigung ABl. L 90822/2024 behoben: „für den Fall von IKT-bezogenen Vorfällen, die gemäß Artikel 14 offengelegt werden müssen, eine Kommunikationsstrategie dargelegt wird“).
- **Wirkung & Begründung (AK-2):** Ursache sind isolierte Übersetzungsfehler bzw. bereits berichtigte Redaktionsversehen (`S`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), da eindeutige Kontextverweise, übereinstimmende sonstige Sprachfassungen und bereits erlassene Ausführungsrechtsakte (Del. VO (EU) 2024/1774 bzw. DVO (EU) 2024/2956) bzw. die Berichtigung ABl. L 90822/2024 jede Fehlsteuerung ausschließen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 6 Abs. 8 Buchst. h wurde förmlich berichtigt; Art. 16 Abs. 3 und Art. 28 Abs. 9 sind durch die erlassenen delegierten/Durchführungsrechtsakte konkretisiert; Art. 28 Abs. 2 folgt aus der Legaldefinition des Art. 2 Abs. 2 i.V.m. dem Verweis auf Art. 16 Abs. 1 und Kleinstunternehmen (Art. 3 Nr. 60).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein textlicher Quellennachweis (`B2`) über Erstfassung und konsolidierte Berichtigungsfassung; im Lean-Modell `DrittparteienUndCTPP.lean` gilt Art. 28 Abs. 2 einheitlich für Finanzunternehmen (nur unter Ausklammerung von Art.-16- und Kleinstunternehmen).

---

<a id="eu-bef-234"></a>
### EU-BEF-234 — Auslassung von VLOSE in Art. 15 Abs. 2 — durch Art. 42 Abs. 1 rechtlich aufgefangen

- **Rechtsakt / CELEX:** Gesetz über digitale Dienste / DSA (EU) 2022/2065 (`32022R2065`)
- **Normstelle:** Art. 15 Abs. 2 i.V.m. Art. 42 Abs. 1
- **Fassung / Stand:** ABl. L 277 vom 27. 10. 2022 (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/DSA/Kleinunternehmen.lean` (`theorem art15_suchmaschine_wortlaut`, `theorem art15_suchmaschine_systematisch`), `EuLawLean/DSA/Pflichten.lean` (`theorem kleine_sehr_grosse_suche_art15`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 15 Abs. 2 nimmt Kleinst- und Kleinunternehmen von der jährlichen Transparenzberichtspflicht nach Art. 15 Abs. 1 aus, soweit sie „nicht als sehr große Online-Plattform im Sinne von Artikel 33 dieser Verordnung gelten“ — sehr große Online-Suchmaschinen (VLOSE) sind in diesem Wortlaut nicht erwähnt. Für eine benannte VLOSE im KMU-Status weichen isolierte Wortlautlesart (`art15_suchmaschine_wortlaut`) und systematische Lesart (`art15_suchmaschine_systematisch`) daher voneinander ab.
- **Wirkung & Begründung (AK-2):** Ursache ist eine redaktionelle Auslassung im Normtext (`K`). Die Wirkung ist klar `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 42 Abs. 1 eine ausdrückliche gesetzliche Auffang- und Spezialnorm enthält: „Anbieter sehr großer Online-Plattformen oder sehr großer Online-Suchmaschinen veröffentlichen spätestens zwei Monate nach dem in Artikel 33 Absatz 6 Unterabsatz 2 genannten Anwendungsbeginn und danach mindestens alle sechs Monate die in Artikel 15 genannten Berichte.“ Eine VLOSE im KMU-Status bleibt über Art. 42 Abs. 1 stets zur Veröffentlichung der Art.-15-Berichte verpflichtet (`kleine_sehr_grosse_suche_art15`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelles Versehen in Art. 15 Abs. 2, das durch Art. 42 Abs. 1 (lex specialis für Abschnitt 5) vollständig aufgefangen wird. Die übrigen, nicht aufgefangenen KMU-Asymmetrien des DSA sind separat in [`EU-BEF-061`](#eu-bef-061) erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell dokumentiert sowohl die Textauslassung in Art. 15 Abs. 2 als auch das zwingende Eingreifen von Art. 42 Abs. 1 (`kleine_sehr_grosse_suche_art15`) direkt aus dem Verordnungswortlaut.

---

<a id="eu-bef-235"></a>
### EU-BEF-235 — Veralteter Verweis auf aufgehobene VO (EG) Nr. 45/2001 — durch Art. 99 VO (EU) 2018/1725 aufgefangen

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

---

<a id="eu-bef-236"></a>
### EU-BEF-236 — Verweis- und Redaktionsfehler der Erstfassung ABl. L 119/1 durch Berichtigung ABl. L 127/2 (C2) korrigiert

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

---

<a id="eu-bef-237"></a>
### EU-BEF-237 — Art. 17 Abs. 3 verweist auf gestrichenen Art. 14 Abs. 1 RL 2000/31/EG — aufgefangen durch Art. 89 Abs. 2 DSA

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`) i.V.m. DSA (`32022R2065`)
- **Normstelle:** Art. 17 Abs. 3 UAbs. 1–2 i.V.m. Art. 2 Abs. 4 Buchst. b und Art. 89 Abs. 1–2 DSA
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 (`02019L0790-20190517`) i.V.m. VO (EU) 2022/2065 (`32022R2065`, Art. 89 anwendbar ab 17. 2. 2024), Stand 11. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/DSM/PresseverlegerUndOcssp.lean` (`theorem cross_act_art17_3_ausschluss_vs_dsa_art6`, `theorem art17_3_uabs2_ab_20240217_identisch_mit_dsa_art6`)
- **Quellenbeleg:** `sources/extracts/02019L0790-20190517.txt` (Art. 17 Abs. 3), `sources/extracts/32022R2065.txt` (Art. 2 Abs. 4 Buchst. b, Art. 89 Abs. 1–2).
- **Externe Belege:** RL (EU) 2019/790 (ELI `http://data.europa.eu/eli/dir/2019/790/oj`) und VO (EU) 2022/2065 (ELI `http://data.europa.eu/eli/reg/2022/2065/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 17 Abs. 3 UAbs. 1 „so findet die Beschränkung der Verantwortlichkeit nach Artikel 14 Absatz 1 der Richtlinie 2000/31/EG auf die in diesem Artikel beschriebenen Situationen keine Anwendung“. Seit dem 17. 2. 2024 gilt jedoch: „Die Artikel 12 bis 15 der Richtlinie 2000/31/EG werden gestrichen“ (Art. 89 Abs. 1 DSA). Ein ahnungsloser Hosting-Anbieter, der als OCSSP öffentlich wiedergibt, verliert das Haftungsprivileg im Anwendungsbereich des Art. 17 vor und ab dem Stichtag (`.nein`) und behält es für Zwecke außerhalb der DSM-RL (`.ja`), ab dem 17. 2. 2024 deckungsgleich mit Art. 6 DSA (`cross_act_art17_3_ausschluss_vs_dsa_art6`, Allgemeinsatz `art17_3_uabs2_ab_20240217_identisch_mit_dsa_art6`).
- **Wirkung & Begründung (AK-2):** Ursache ist ein stehengebliebener Verweis auf eine gestrichene Norm (`V`). Die Wirkung ist `W1`, weil Art. 89 Abs. 2 DSA anordnet: „Bezugnahmen auf die Artikel 12 bis 15 der Richtlinie 2000/31/EG gelten jeweils als Bezugnahmen auf die Artikel 4, 5, 6 und 8 dieser Verordnung“; der Ausschluss richtet sich seither gegen Art. 6 Abs. 1 DSA (kein materielles Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Zusätzlich lässt der DSA nach Art. 2 Abs. 4 Buchst. b „die Unionsvorschriften auf dem Gebiet des Urheberrechts und der verwandten Schutzrechte“ unberührt (ebenso ErwG 11 DSA mit ausdrücklicher Nennung der RL (EU) 2019/790). Art. 17 Abs. 3 UAbs. 2 erhält das Privileg für Zwecke außerhalb der Richtlinie. Gleichartige, durch Art. 89 Abs. 2 DSA aufgefangene Altverweise in der E-Commerce-RL: [EU-BEF-240](#eu-bef-240).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `hostingPrivilegFuerOcsspArt17Abs3` delegiert außerhalb des Art. 17 unmittelbar an `ECommerce.hostingHaftungsausschlussNachDatum` und damit ab dem 17. 2. 2024 an `DSA.haftungsausschlussArt6`; die Abgrenzung des Anwendungsbereichs des Art. 17 im Einzelfall geht als Parameter ein.

---

<a id="eu-bef-238"></a>
### EU-BEF-238 — Unberührtheitsklausel des Art. 1 Abs. 2 nennt nur Art. 24, obwohl Art. 17 Abs. 3 das Hosting-Privileg verdrängt

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`)
- **Normstelle:** Art. 1 Abs. 2 vs. Art. 17 Abs. 3 UAbs. 1 i.V.m. ErwG 65
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 (`02019L0790-20190517`) und Amtsblatt-Erstfassung ABl. L 130 vom 17. 5. 2019, S. 92 (`32019L0790`, ErwG 65), Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/DSM/GeltungUndTdmAusnahmen.lean` (`theorem art1_2_vs_art17_3_lesart_divergenz`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 1 Abs. 2 bestimmt: „Mit Ausnahme der in Artikel 24 genannten Fälle lässt diese Richtlinie die bereits bestehenden Vorschriften“ unter anderem der Richtlinie 2000/31/EG unberührt. Art. 24 ändert aber nur die Richtlinien 96/9/EG und 2001/29/EG, während Art. 17 Abs. 3 UAbs. 1 das Hosting-Privileg des Art. 14 Abs. 1 RL 2000/31/EG für OCSSP-Wiedergaben ausschließt. Für die RL 2000/31/EG im OCSSP-Kontext ergibt der isolierte Wortlaut des Art. 1 Abs. 2 „unberührt“ (`.ja`), die maßgebliche systematische Auslegung dagegen `.nein`; für alle übrigen Richtlinien und außerhalb des Art. 17 stimmen beide überein (`art1_2_vs_art17_3_lesart_divergenz`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine redaktionelle Asymmetrie zwischen allgemeiner Unberührtheitsklausel und spezieller Ausschlussnorm (`K`). Die Wirkung ist `W1`, weil Art. 17 Abs. 3 selbst die ausdrückliche Sonderregel enthält und ErwG 65 sie bestätigt: „so sollte Artikel 14 Absatz 1 der Richtlinie 2000/31/EG auf die Verantwortlichkeit gemäß der Bestimmung der vorliegenden Richtlinie über die Nutzung geschützter Inhalte durch Diensteanbieter für das Teilen von Online-Inhalten keine Anwendung finden“; eine Rechtsfolge des Art. 1 Abs. 2 bleibt nicht übrig.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 17 Abs. 3 geht als speziellere Norm vor; eine ernsthaft vertretene Gegenauffassung, die OCSSP unter Berufung auf Art. 1 Abs. 2 das Hosting-Privileg erhält, ist nicht ersichtlich. Art. 17 Abs. 3 UAbs. 2 begrenzt den Ausschluss auf den Anwendungsbereich der Richtlinie. EuGH, Urt. v. 26. 4. 2022, Rs. C-401/19 (*Polen / Parlament und Rat*), behandelt Art. 17 als eigenständiges Haftungsregime.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell führt die Wortlautseite `wortlautArt1Abs2NurArt24` ausdrücklich als verworfenen Gegenstand zur Dokumentation des Textbefunds, nicht als offene Auslegungslesart; maßgeblich ist `lexSpecialisArt17Abs3VerdrangtArt14`.

---

<a id="eu-bef-239"></a>
### EU-BEF-239 — Art. 17 Abs. 3 UAbs. 1 „in diesem Artikel“ (DE, DA, FI) vs. „dieser Richtlinie“ (21 Fassungen und DE-ErwG 65)

- **Rechtsakt / CELEX:** DSM-Urheberrechts-RL (`02019L0790-20190517`, `32019L0790`)
- **Normstelle:** Art. 17 Abs. 3 UAbs. 1 i.V.m. ErwG 65
- **Fassung / Stand:** Konsolidierte Fassung vom 17. 5. 2019 (`02019L0790-20190517`) und Amtsblatt-Erstfassung ABl. L 130 vom 17. 5. 2019, S. 92 (`32019L0790`, ErwG 65), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02019L0790-20190517.txt` (Art. 17 Abs. 3 UAbs. 1), `sources/extracts/32019L0790.txt` (ErwG 65).
- **Externe Belege:** Art. 17 Abs. 3 UAbs. 1 RL (EU) 2019/790 in allen 24 Amtssprachen aus CELLAR `32019L0790` (ELI `http://data.europa.eu/eli/dir/2019/790/oj`): Bezug auf den Artikel in DE, DA (*„på de betingelser, der er fastsat i nærværende artikel“*) und FI (*„tässä artiklassa säädetyin edellytyksin“*); Bezug auf die Richtlinie in den übrigen 21 Fassungen, u. a. EN *„under the conditions laid down in this Directive“*, FR *„dans les conditions fixées par la présente directive“*, IT *„alle condizioni stabilite dalla presente direttiva“*.
- **Sachverhalt & Auslösefall (AK-3):** Der deutsche Art. 17 Abs. 3 UAbs. 1 knüpft den Ausschluss des Hosting-Privilegs an Wiedergaben „unter den in diesem Artikel festgelegten Bedingungen“, der deutsche ErwG 65 dagegen an Verantwortlichkeit „unter den in der vorliegenden Richtlinie festgelegten Bedingungen“. Ebenso wie DE verweisen DA und FI auf den Artikel, die übrigen 21 Fassungen auf die Richtlinie.
- **Wirkung & Begründung (AK-2):** Ursache ist eine Sprachfassungsabweichung im Bezugsobjekt (`S`). Die Wirkung ist `W1`, weil die Bedingungen der Haftung eines OCSSP für öffentliche Wiedergaben ausschließlich in Art. 17 (mit der Begriffsbestimmung in Art. 2 Nr. 6) geregelt sind; Artikel- und Richtlinienbezug führen zum selben Ergebnis, eine Rechtsfolge hängt an der Abweichung nicht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die einheitliche Auslegung aller Sprachfassungen (EuGH, Rs. 283/81, *CILFIT*) und ErwG 65 in DE selbst führen zum Richtlinienbezug; Art. 17 Abs. 3 UAbs. 2 („für Zwecke außerhalb des Geltungsbereichs dieser Richtlinie“) bestätigt, dass der Ausschluss auf den Geltungsbereich der Richtlinie abstellt. Keine EuGH-Rechtsprechung zur Abweichung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Textbefund ohne eigenes Lean-Theorem; das Modell (`hostingPrivilegFuerOcsspArt17Abs3`) knüpft den Ausschluss an den Anwendungsbereich des Art. 17 und ist von der Abweichung nicht betroffen.

---

<a id="eu-bef-240"></a>
### EU-BEF-240 — Altverweise auf gestrichene Art. 12–15 in Art. 16 Abs. 1a und Art. 21 Abs. 2 — aufgefangen durch Art. 89 Abs. 2 DSA

- **Rechtsakt / CELEX:** E-Commerce-RL (`02000L0031-20240217`) i.V.m. DSA (`32022R2065`)
- **Normstelle:** Art. 16 Abs. 1 Buchst. a und Art. 21 Abs. 2 i.V.m. Art. 89 Abs. 2 DSA
- **Fassung / Stand:** Konsolidierte Fassung ab 17. 2. 2024 (`02000L0031-20240217`) i.V.m. DSA (`32022R2065`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/ECommerce/VertragsschlussUndDsaAbgrenzung.lean` (`theorem dsa_art89_stichtag_20240216_vs_20240217_und_haftungsumschlag`)
- **Quellenbeleg:** `sources/extracts/02000L0031-20240217.txt` (Art. 16 Abs. 1 Buchst. a und Art. 21 Abs. 2), `sources/extracts/32022R2065.txt` (Art. 89 Abs. 2).
- **Externe Belege:** RL 2000/31/EG (ELI `http://data.europa.eu/eli/dir/2000/31/oj`) und VO (EU) 2022/2065 (ELI `http://data.europa.eu/eli/reg/2022/2065/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Trotz Streichung der Art. 12 bis 15 durch den DSA verweist Art. 16 Abs. 1 Buchst. a in `02000L0031-20240217` weiterhin auf die „sachgemäßen Anwendung der Artikel 5 bis 15“ und Art. 21 Abs. 2 auf den Anwendungsbereich der Art. 12 bis 15. Art. 89 Abs. 2 DSA ordnet jedoch ausdrücklich an: „Bezugnahmen auf die Artikel 12 bis 15 der Richtlinie 2000/31/EG gelten jeweils als Bezugnahmen auf die Artikel 4, 5, 6 und 8 dieser Verordnung.“
- **Wirkung & Begründung (AK-2):** Redaktionell stehengelassener Binnenverweis nach Streichung (`V`), durch gesetzliche Umleitungsnorm jedoch vollständig aufgefangen (`W1`, kein materielles Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Unmittelbare gesetzliche Bezugnahme-Umleitung in Art. 89 Abs. 2 DSA ab dem `17. 2. 2024` (Art. 93 Abs. 2 DSA); Art. 7 DSA (*Good Samaritan*) ist zwar nicht Bestandteil dieser 1:1-Umleitungstabelle, begründet bei Art. 16 Abs. 1a / Art. 21 Abs. 2 aber keine Schutzlücke.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Umleitungsschema auf Art. 4, 5, 6 und 8 DSA ist in `VertragsschlussUndDsaAbgrenzung.lean` formalisiert und gegen beide Primärtexte belegt.

---

<a id="eu-bef-241"></a>
### EU-BEF-241 — Altverweise in der konsolidierten Fassung auf aufgehobene Richtlinien (95/46/EG, 97/66/EG, 97/7/EG, 98/34/EG, 89/48/EWG, 98/27/EG u. a.) — gesetzlich aufgefangen

- **Rechtsakt / CELEX:** E-Commerce-RL (`02000L0031-20240217`) i.V.m. Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 1 Abs. 5 Buchst. b, Art. 2 Buchst. a und g, Art. 5 Abs. 1 Buchst. g, Art. 7 Abs. 2, Art. 18 Abs. 2, Anhang
- **Fassung / Stand:** Konsolidierte Fassung ab 17. 2. 2024 (`02000L0031-20240217`) i.V.m. Verbandsklagen-RL (`02020L1828-20260802`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02000L0031-20240217.txt` (Art. 1 Abs. 5 Buchst. b, Art. 2 Buchst. a und g, Art. 5 Abs. 1 Buchst. g, Art. 7 Abs. 2, Art. 18 Abs. 2, Anhang Gedankenstriche 2–4), `sources/extracts/02020L1828-20260802.txt` (Art. 21 und Anhang I Nr. (6)).
- **Externe Belege:** RL 2000/31/EG (ELI `http://data.europa.eu/eli/dir/2000/31/oj`); Art. 94 Abs. 2 DSGVO (VO (EU) 2016/679 → RL 95/46/EG); Art. 19 RL 2002/58/EG (→ RL 97/66/EG); Art. 31 RL 2011/83/EU (→ RL 97/7/EG); Art. 11 RL (EU) 2015/1535 (→ RL 98/34/EG); Art. 62 RL 2005/36/EG (→ RL 89/48/EWG & RL 92/51/EWG); Art. 411 RL 2006/112/EG (→ RL 77/388/EWG); Art. 10 RL 2009/22/EG (→ RL 98/27/EG); RL 2009/110/EG (→ RL 2000/46/EG); RL 2009/65/EG (→ RL 85/611/EWG); Art. 310 RL 2009/138/EG (→ RL 92/49/EWG, 92/96/EWG, 88/357/EWG, 90/619/EWG).
- **Sachverhalt & Auslösefall (AK-3):** Auch in der Post-DSA-Konsolidierung `02000L0031-20240217` behält die Richtlinie überholte Verweise bei: Art. 1 Abs. 5 Buchst. b nennt RL 95/46/EG und RL 97/66/EG; Art. 2 Buchst. a nennt RL 98/34/EG; Art. 2 Buchst. g verweist auf RL 89/48/EWG und RL 92/51/EWG; Art. 5 Abs. 1 Buchst. g auf Art. 22 Abs. 1 der Sechsten MwSt-RL 77/388/EWG; Art. 7 Abs. 2 auf RL 97/7/EG und RL 97/66/EG; der Anhang (Gedankenstriche 2–4) auf RL 2000/46/EG, RL 85/611/EWG und die alten Versicherungsrichtlinien; zudem enthält Art. 18 Abs. 2 einen erledigten Änderungsbefehl zugunsten des Anhangs der aufgehobenen Unterlassungsklagen-RL 98/27/EG (für die gesamte Richtlinie), während Anhang I Nr. (6) RL (EU) 2020/1828 kollektiv auf die Art. 5–7, 10 und 11 abstellt (die von Art. 18 Abs. 2 nicht erfasste Eingrenzung betrifft nur die an Mitgliedstaaten gerichteten Art. 3, 4, 8 und 9 ohne Ausfall von Verbraucherrechtsfolgen).
- **Wirkung & Begründung (AK-2):** Redaktionell veraltete Verweise und ein erledigter Änderungsbefehl (`V`), durchweg `W1` ohne materielles Schutzdefizit.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Sämtliche Bezugnahmen werden durch die Umleitungsnormen der Nachfolgeakte (insbesondere Art. 94 Abs. 2 DSGVO, Art. 19 ePrivacy-RL, Art. 31 VRRL, Art. 10 RL 2009/22/EG i.V.m. Art. 21 Satz 2 RL (EU) 2020/1828) rechtlich eindeutig fortgeführt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) unmittelbar aus den beiden lokalen Primärextrakten; für den Anhang-I-Ausschnitt der RL (EU) 2020/1828 steht ergänzend das Theorem `verbandsklagen_anhangI_nr6_art5_bis_7_und_10_11` in `InformationUndWerbung.lean`.

---

<a id="eu-bef-242"></a>
### EU-BEF-242 — Englischer Druckfehler im Anhang („consumer contacts“ statt „consumer contracts“) — einheitlich aufgefangen

- **Rechtsakt / CELEX:** E-Commerce-RL (`02000L0031-20240217`, `32000L0031`)
- **Normstelle:** Anhang, 6. Gedankenstrich
- **Fassung / Stand:** Konsolidierte Fassung ab 17. 2. 2024 (`02000L0031-20240217`) sowie Erstfassung ABl. L 178/1 (`32000L0031`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02000L0031-20240217.txt` (Anhang, 6. Gedankenstrich), `sources/extracts/32000L0031.txt` (ErwG 55).
- **Externe Belege:** Englische Fassung der RL 2000/31/EG (ABl. L 178 vom 17. 7. 2000, S. 1 — Annex: *„contractual obligations concerning consumer contacts“* vs. Recital 55: *„contractual obligations resulting from consumer contracts“*); französische Fassung (*„les obligations contractuelles concernant les contrats conclus par les consommateurs“*); Unionsrechtsgrundsatz der einheitlichen Auslegung aller Sprachfassungen.
- **Sachverhalt & Auslösefall (AK-3):** Im Anhang (Bereiche nach Art. 3 Abs. 3, in denen Art. 3 Abs. 1 und 2 keine Anwendung finden) lautet der 6. Gedankenstrich im Deutschen eindeutig „vertragliche Schuldverhältnisse in bezug auf Verbraucherverträge;“ (entsprechend ErwG 55: „Diese Richtlinie läßt das Recht unberührt, das für die sich aus Verbraucherverträgen ergebenden vertraglichen Schuldverhältnisse gilt.“), während sowohl die englische Amtsblatt-Erstfassung als auch die englische Konsolidierung wörtlich *»contractual obligations concerning consumer contacts«* (ohne „r“) abdrucken.
- **Wirkung & Begründung (AK-2):** Offenkundiger Schreib-/Satzfehler in einer einzigen Sprachfassung (`S`), vollständig neutralisiert (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der englische ErwG 55 (*„consumer contracts“*) sowie die deutsche, französische und übrigen Sprachfassungen ergeben im Wege systematischer und mehrsprachiger Auslegung zweifelsfrei „Verbraucherverträge“.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) aus dem lokalen Primärauszug; ergänzend ist der Befund bei `LesartVerbraucherVertragAnhang` in `EuLawLean/ECommerce/GeltungUndHerkunftsland.lean` dokumentiert.

---

<a id="eu-bef-243"></a>
### EU-BEF-243 — Restverweis auf gestrichenen Art. 19 Abs. 4 eIDAS in historischer Inkrafttretensnorm

- **Rechtsakt / CELEX:** eIDAS-VO (EU) Nr. 910/2014 konsolidiert (`02014R0910-20241018`) & NIS-2-RL (EU) 2022/2555 (`32022L2555`)
- **Normstelle:** eIDAS Art. 52 Abs. 2 Buchst. a i.V.m. NIS-2 Art. 42
- **Fassung / Stand:** eIDAS konsolidiert 18. 10. 2024 (`02014R0910-20241018`) & NIS-2 ABl. L 333 vom 27. 12. 2022 (`32022L2555`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02014R0910-20241018.txt` (Art. 52 Abs. 2 Buchst. a), `sources/extracts/32022L2555.txt` (Art. 42)
- **Sachverhalt & Auslösefall (AK-3):** Art. 42 der NIS-2-Richtlinie hat Art. 19 eIDAS mit Wirkung zum 18. 10. 2024 vollständig gestrichen. In der historischen Inkrafttretensvorschrift des Art. 52 Abs. 2 Buchst. a eIDAS blieb jedoch der Verweis auf Artikel 19 Absatz 4 unverändert stehen.
- **Wirkung & Begründung (AK-2):** Ursache ist ein ins Leere laufender Normverweis (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 52 Abs. 2 Buchst. a ausschließlich den historischen Geltungsbeginn (17. 9. 2014) regelte und nach Streichung von Art. 19 als gegenstandslose Norm keinerlei verbleibende Rechtsfolge entfaltet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktioneller Restverweis ohne materielle Bedeutung. Die materiellen Meldefrist-Friktionen nach Streichung von Art. 19 betreffen nicht Art. 52, sondern Art. 19a / Art. 24 Abs. 2 Buchst. fb / NIS-2 Art. 23 und sind separat in [`EU-BEF-074`](#eu-bef-074) erfasst.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein redaktioneller Befund im konsolidierten Primärtext (`B2`); Art. 52 ist im Lean-Modell bewusst nicht als aktive Pflichtnorm formalisiert.

---

<a id="eu-bef-244"></a>
### EU-BEF-244 — Gegenstandsloser Art. 15 Abs. 1a nach Ungültigerklärung der Vorratsdatenspeicherungs-RL 2006/24/EG (Digital Rights Ireland)

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`)
- **Normstelle:** Art. 15 Abs. 1a
- **Fassung / Stand:** Konsolidierte Fassung vom 19. 12. 2009 (Stand `002.007`, Einfügung durch RL 2006/24/EG), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02002L0058-20091219.txt` (Art. 15 Abs. 1 und 1a)
- **Externe Belege:** EuGH, Urteil vom 8. 4. 2014, verb. Rs. C-293/12 und C-594/12 (*Digital Rights Ireland*), ECLI:EU:C:2014:238; EuGH, Urteil vom 21. 12. 2016, verb. Rs. C-203/15 und C-698/15 (*Tele2 Sverige*), ECLI:EU:C:2016:970.
- **Sachverhalt & Auslösefall (AK-3):** Art. 15 Abs. 1a lautet: „Absatz 1 gilt nicht für Daten, für die in der Richtlinie 2006/24/EG“ eine Vorratsspeicherung vorgeschrieben ist. Auslösefall: Eine nationale Speicherpflicht für die früher in RL 2006/24/EG genannten Datenkategorien wird nach dem 8. 4. 2014 geprüft. Weil die RL 2006/24/EG ungültig ist, schreibt sie nichts mehr vor; Art. 15 Abs. 1a schließt deshalb keine Daten mehr aus, und die Maßnahme ist vollständig an Art. 15 Abs. 1 zu messen.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Verweis auf einen vom EuGH für ungültig erklärten Rechtsakt, der im konsolidierten Text fortbesteht (`V`). Die Norm ist gegenstandslos und hat keine verbleibende Rechtsfolge (`W1`, kein materielles Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** *Digital Rights Ireland* hat die RL 2006/24/EG ohne zeitliche Begrenzung der Urteilswirkung für ungültig erklärt; *Tele2 Sverige* misst nationale Vorratsspeicherung seither unmittelbar an Art. 15 Abs. 1 im Licht der GRCh. Eine förmliche Streichung von Art. 15 Abs. 1a ist nicht erfolgt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell führt den Status als Konstante (`statusArt15Abs1a`, `ausschlussWirkungArt15Abs1a`); weil dies eine Festlegung und kein Beweis ist, wird der Befund als `B2` geführt.

---

<a id="eu-bef-245"></a>
### EU-BEF-245 — Veraltete Verweise auf aufgehobene Datenschutz-RL 95/46/EG und die Art.-29-Datenschutzgruppe — durch Art. 94 Abs. 2 DSGVO aufgefangen

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG, konsolidierte Fassung (`02002L0058-20091219`) & DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 1 Abs. 2, Art. 2 Einl. und Buchst. f, Art. 4 Abs. 1a, Art. 5 Abs. 3, Art. 13 Abs. 2, Art. 15 Abs. 1–3 i.V.m. DSGVO Art. 94 Abs. 2
- **Fassung / Stand:** ePrivacy-RL konsolidiert 19. 12. 2009 & DSGVO konsolidiert 4. 5. 2016, Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/GeltungUndVertraulichkeit.lean` (`theorem einwilligung_umleitung_deckt_dsgvo_geltungsbeginn`, `theorem stichtagsgrenzen_beidseitig`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Buchst. f definiert die Einwilligung als „die Einwilligung der betroffenen Person im Sinne von Richtlinie 95/46/EG“; Art. 15 Abs. 3 verweist auf die „gemäß Artikel 29 der Richtlinie 95/46/EG eingesetzte Datenschutzgruppe“. Auslösefall: Eine Cookie-Einwilligung am 24. 5. 2018 richtet sich nach RL 95/46/EG, dieselbe Einwilligung am 25. 5. 2018 nach Art. 4 Nr. 11 und Art. 7 DSGVO (bewiesen in `einwilligung_umleitung_deckt_dsgvo_geltungsbeginn` und `stichtagsgrenzen_beidseitig`).
- **Wirkung & Begründung (AK-2):** Ursache sind statische Verweise auf einen aufgehobenen Rechtsakt (`V`). Art. 94 Abs. 2 DSGVO leitet sie verbindlich um: „Verweise auf die aufgehobene Richtlinie gelten als Verweise auf die vorliegende Verordnung.“ Verweise auf die Art.-29-Gruppe gelten als Verweise auf den Europäischen Datenschutzausschuss (`W1`, kein materielles Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der EuGH wendet den Einwilligungsbegriff der DSGVO über diese Umleitung auf Art. 5 Abs. 3 an (*Planet49*, C-673/17). Für Art. 15 Abs. 2 (Kapitel III RL 95/46/EG) ist die Zuordnung zu Kapitel VIII DSGVO im Einzelnen Auslegungsfrage (vgl. [EU-BEF-081](#eu-bef-081)); parallel zu anderen Rechtsakten vgl. [EU-BEF-285](#eu-bef-285).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell leitet den Einwilligungsmaßstab über `EuLawLean.DSGVO.zeitlichAnwendbar` ab; die übrigen Verweisumleitungen sind dokumentiert, aber nicht einzeln formalisiert. Die Umleitung des Verweises auf RL 2002/21/EG behandelt [EU-BEF-076](#eu-bef-076).

---

<a id="eu-bef-246"></a>
### EU-BEF-246 — Deutsche Fassung „verschlüsseln“ in Art. 4 Abs. 3 UAbs. 3 vs. EN/FR/IT/ES „unverständlich“ — durch Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013 aufgefangen

- **Rechtsakt / CELEX:** ePrivacy-RL 2002/58/EG (`02002L0058-20091219`) & Durchführungsverordnung (EU) Nr. 611/2013 (`32013R0611`)
- **Normstelle:** Art. 4 Abs. 3 UAbs. 3 Satz 2 i.V.m. VO 611/2013 Art. 4 Abs. 1–2
- **Fassung / Stand:** ePrivacy-RL konsolidiert 19. 12. 2009 & VO (EU) Nr. 611/2013 (ABl. L 173 vom 26. 6. 2013, in Kraft seit 25. 8. 2013), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/ePrivacy/DatenUndSicherheit.lean` (`theorem art4_3_vo611_schutzmassnahmen_und_dsgvo_art34_vergleich`)
- **Externe Belege:** Konsolidierte Fassung `02002L0058-20091219` (EUR-Lex `https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0058-20091219`): EN „Such technological protection measures shall render the data unintelligible to any person who is not authorised to access it.“; FR „rendent les données incompréhensibles“; IT „rendono i dati incomprensibili“; ES „convierten los datos en incomprensibles“; VO (EU) Nr. 611/2013 EN Art. 4 Abs. 2 Buchst. b „standardised cryptographic keyed hash function“ (ELI `http://data.europa.eu/eli/reg/2013/611/oj`).
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung lautet: „Diese technischen Schutzmaßnahmen verschlüsseln die Daten für alle Personen, die nicht befugt sind, Zugang zu den Daten zu haben.“ Die übrigen geprüften Fassungen verlangen, die Daten unverständlich zu machen. Auslösefall: Aus einer Kundentabelle werden Rufnummern entwendet, die durch einen mit geheimem, unkompromittiertem Schlüssel berechneten Hash-Wert ersetzt waren. Nach dem deutschen Richtlinienwortlaut läge keine Verschlüsselung vor; nach Art. 4 Abs. 2 Buchst. b VO 611/2013 gelten Daten als unverständlich, wenn sie „durch ihren mit einer kryptografischen verschlüsselten Standard-Hash-Funktion berechneten Hash-Wert ersetzt worden sind“, sodass bei Nachweis gegenüber der Behörde keine Teilnehmerbenachrichtigung nötig ist (`.nein`); ein bloßer oder nur gesalzener Hash ohne geheimen Schlüssel genügt nicht (`.ja`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Sprachfassungsabweichung im Tatbestand der Ausnahme (`S`). Die unmittelbar geltende VO 611/2013 fängt sie auch in der deutschen Fassung auf: „Durch diese technischen Schutzmaßnahmen müssen die Daten für alle Personen, die nicht zum Zugriff auf die Daten befugt sind, unverständlich gemacht werden.“ (`W1`, kein materielles Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die VO 611/2013 beruht auf der Ermächtigung in Art. 4 Abs. 5 RL 2002/58/EG und konkretisiert die Ausnahme abschließend für Verschlüsselung (Buchst. a) und Schlüssel-Hashing (Buchst. b). Unabhängig davon gebietet die einheitliche Auslegung aller Sprachfassungen den weiteren Begriff. Die deutsche Wendung „verschlüsselten Standard-Hash-Funktion“ in der VO übersetzt *keyed* sprachlich ungenau, ohne den Inhalt zu verändern.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell setzt den Maßstab der VO 611/2013 um (`datenUnverstaendlichNachVO611Art4Abs2`) und modelliert den engeren deutschen Richtlinienwortlaut nicht als eigene Lesart, weil die Verordnung verbindlich ist.

---

<a id="eu-bef-247"></a>
### EU-BEF-247 — Veraltete Verweise auf aufgehobene RL 90/314/EWG — durch Art. 29 RL (EU) 2015/2302 aufgefangen

- **Rechtsakt / CELEX:** Fluggastrechte-VO (`32004R0261`), Schiffs-Fahrgastrechte-VO (`32010R1177`), Bus-Fahrgastrechte-VO (`32011R0181`), Pauschalreiserichtlinie (`32015L2302`) & Rom-I-VO (`02008R0593-20080724`)
- **Normstelle:** VO 261 Art. 2 Buchst. d–e, Art. 3 Abs. 6, Art. 8 Abs. 2; VO 181 Art. 2 Abs. 8, Art. 3 Buchst. i; VO 1177 Art. 3 Buchst. q, Art. 21; Rom I Art. 6 Abs. 4 Buchst. b i.V.m. RL (EU) 2015/2302 Art. 29
- **Fassung / Stand:** ABl. L 46/2004 (`32004R0261`, Geltung bis: 22. 10. 2027 wg. Änderungs-VO (EU) 2026/2202 ab 23. 10. 2027), ABl. L 334/2010 (`32010R1177`), ABl. L 55/2011 (`32011R0181`), ABl. L 326/2015 (`32015L2302`), Rom I konsolidiert 24. 7. 2008 (`02008R0593-20080724`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32004R0261.txt` (Art. 2 Buchst. d–e, Art. 3 Abs. 6, Art. 8 Abs. 2), `sources/extracts/32011R0181.txt` (Art. 2 Abs. 8, Art. 3 Buchst. i), `sources/extracts/32010R1177.txt` (Art. 3 Buchst. q, Art. 21), `sources/extracts/32015L2302.txt` (Art. 29), `sources/extracts/02008R0593-20080724.txt` (Art. 6 Abs. 4 Buchst. b)
- **Externe Belege:** Art. 27 VO (EG) Nr. 1008/2008, ABl. L 293 vom 31. 10. 2008, ELI `http://data.europa.eu/eli/reg/2008/1008/oj` (entsprechende gesetzliche Umleitungsnorm für den Verweis auf VO (EWG) Nr. 2407/92 in Art. 2 Buchst. c VO (EG) Nr. 261/2004); Änderungs-VO (EU) 2026/2202, ABl. L 2026/2202 vom 2. 10. 2026, ELI `http://data.europa.eu/eli/reg/2026/2202/oj`
- **Sachverhalt & Auslösefall (AK-3):** Alle drei älteren Fahrgastrechte-Verordnungen (Flug, Bus, Schiff) verweisen im unveränderten Amtsblatttext weiterhin auf die mit Wirkung zum 1. 7. 2018 aufgehobene Pauschalreiserichtlinie `90/314/EWG` — darunter Art. 2 Buchst. d–e, Art. 3 Abs. 6 und Art. 8 Abs. 2 VO (EG) Nr. 261/2004, Art. 2 Abs. 8 und Art. 3 Buchst. i VO (EU) Nr. 181/2011 sowie Art. 3 Buchst. q und Art. 21 VO (EU) Nr. 1177/2010; ebenso nimmt Art. 6 Abs. 4 Buchst. b Rom-I-VO weiterhin ausdrücklich auf „Pauschalreiseverträgen im Sinne der Richtlinie 90/314/EWG“ Bezug.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Richtlinienverweis (`V`). Die Wirkung ist eindeutig `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 29 RL (EU) 2015/2302 eine ausdrückliche gesetzliche Umleitungsnorm enthält: „Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der Entsprechungstabelle in Anhang III zu lesen.“ (Entsprechend leitet Art. 27 VO (EG) Nr. 1008/2008 den Verweis auf VO (EWG) Nr. 2407/92 in Art. 2 Buchst. c VO 261/2004 um; siehe `Externe Belege`.)
- **Gegenregel- & EuGH-Prüfung (AK-4):** Gerade die Prüfung auf gesetzliche Umleitungsnormen (`AK-2`/`AK-4`) schließt hier ein Schein-Loophole aus: Durch Art. 29 RL (EU) 2015/2302 i.V.m. Anhang III bleiben sämtliche Verweise funktionsfähig (vgl. zur systematischen Abgrenzung zwischen Art. 8 Abs. 2 VO 261/2004 und der Pauschalreiserichtlinie gegen Doppelerstattung auch EuGH, *Aegean Airlines*, C-163/18). Für VO (EG) Nr. 261/2004 ist zudem die Änderung durch VO (EU) 2026/2202 ab 23. 10. 2027 im Auge zu behalten.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Beispiel verdeutlicht die Trennung von Ursache und Wirkung (`V` ≠ Loophole): Der veraltete Textverweis ist real, wird aber unionsrechtlich lückenlos aufgefangen.

---

<a id="eu-bef-248"></a>
### EU-BEF-248 — Verweise auf RL (EU) 2015/849 ab 10. 7. 2027 über Art. 77 AMLD6 und Art. 89 AMLR umgeleitet – ohne Tabellenzeilen für Art. 18 Abs. 5–6, 19a und 19b AMLD4

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 4 Abs. 5, Art. 7 Abs. 5, Art. 14 Abs. 7, Art. 16 Abs. 4, Art. 24, Art. 29, Art. 30 und Art. 38 (Bezugnahmen auf RL (EU) 2015/849)
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`), Stand 11. 12. 2026; Prüftermin: 10. 7. 2027 (Aufhebung der RL (EU) 2015/849)
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/DatenschutzSanktionenUndBruecken.lean` (`theorem amld4_verweis_umleitung_20270710_kante`)
- **Externe Belege:** RL (EU) 2024/1640 (AMLD6), ELI http://data.europa.eu/eli/dir/2024/1640/oj, Art. 77 UAbs. 1 »Directive (EU) 2015/849 is repealed with effect from 10 July 2027.«, UAbs. 2 »References to the repealed Directive shall be construed as references to this Directive and to Regulation (EU) 2024/1624 and shall be read in accordance with the correlation table in the Annex to this Directive.«; VO (EU) 2024/1624 (AMLR), ELI http://data.europa.eu/eli/reg/2024/1624/oj, Art. 89 »References to Directive (EU) 2015/849 shall be construed as references to this Regulation and to Directive (EU) 2024/1640 and read in accordance with the correlation table set out in Annex VI to this Regulation.«, Art. 90 UAbs. 2 (Geltung ab 10. 7. 2027); Entsprechungstabellen Anhang VI AMLR und Anhang AMLD6: Zeilen zu Art. 18 Abs. 1–4, Art. 18a Abs. 1–5, »Article 19 – Article 36«, dann Art. 20 – keine Zeilen zu Art. 18 Abs. 5–6, 19a und 19b (CELLAR-Abruf vom 11. 12. 2026); inhaltlicher Nachfolger von Art. 19a ist Art. 40 AMLR (»Measures to mitigate risks in relation to transactions with a self-hosted address«).
- **Sachverhalt & Auslösefall (AK-3):** Die TFR II verweist vielfach auf die RL (EU) 2015/849: Überprüfungsfiktionen (Art. 4 Abs. 5, Art. 7 Abs. 5, Art. 14 Abs. 7, Art. 16 Abs. 4 auf Art. 13, 14 Abs. 5 und 40), zentrale Kontaktstelle (Art. 24 auf Art. 45 Abs. 9), Mindestsanktionen (Art. 29 auf Art. 59) und Bekanntmachung (Art. 30 auf Art. 60); Art. 38 fügt Art. 18 Abs. 5–6, 19a und 19b in die Richtlinie ein. Die Richtlinie gilt bis 9. 7. 2027 (`20270709` → noch in Kraft). Ab `20270710` wird ein Verweis auf Art. 13 über die Entsprechungstabellen umgeleitet, ein Verweis auf Art. 19a oder 19b findet keine Tabellenzeile (Lean: `.umgeleitetUeberEntsprechungstabelle` gegenüber `.umleitungOhneTabellenzeileLuecke`).
- **Wirkung & Begründung (AK-2):** Ursache sind Verweise auf eine ab 10. 7. 2027 aufgehobene Richtlinie (`V`). Die Wirkung ist `W1`: Art. 77 UAbs. 2 AMLD6 und Art. 89 AMLR leiten alle Bezugnahmen um. Für die durch Art. 38 eingefügten Artikel fehlen zwar Tabellenzeilen, die TFR II nennt sie aber nur in den Unbeschadet-Klauseln der Art. 14 Abs. 5 und Art. 16 Abs. 2 (EU-BEF-249) und in der Änderungsvorschrift selbst; die allgemeine Umleitungsregel greift auch ohne Tabellenzeile, und Art. 40 AMLR gilt unmittelbar. Eine materielle Rechtsfolge verbleibt nicht (gleich gelagert EU-BEF-247).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 37 Abs. 1 TFR II verpflichtet die Kommission, die Verordnung binnen 12 Monaten nach Inkrafttreten der AMLR (9. 7. 2024) zu überprüfen und gegebenenfalls Änderungen vorzuschlagen; eine Änderung der TFR II ist bis 11. 12. 2026 nicht erlassen (einzige Konsolidierung `02023R1113-20230609`). EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `Amld4NormKategorie` und `bestimmeAmld4VerweisStatus` unterscheiden Normen mit und ohne Tabellenzeile; die Tabellen selbst sind nicht zeilenweise formalisiert.

---

<a id="eu-bef-249"></a>
### EU-BEF-249 — Unbeschadet-Klausel in Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 verweist auf Art. 19b (Korrespondenzbeziehungen) statt Art. 19a (selbst gehostete Adressen) RL (EU) 2015/849

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 i.V.m. Art. 38 Nr. 4
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`; R(02) nur SPA), Stand 11. 12. 2026; Prüftermin: 10. 7. 2027 (Art. 40 VO (EU) 2024/1624)
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1113-20230609.txt` (Art. 14 Abs. 5, Art. 16 Abs. 2, Art. 38 Nr. 4 mit Art. 19a und 19b RL (EU) 2015/849)
- **Externe Belege:** EN Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 »in accordance with Article 19b of Directive (EU) 2015/849«, FR »conformément à l’article 19 ter de la directive (UE) 2015/849« (ELI http://data.europa.eu/eli/reg/2023/1113/oj); EBA/GL/2024/11 Rn. 88 knüpft die Risikominderung bei selbst gehosteten Adressen an »Article 19a(1)«.
- **Sachverhalt & Auslösefall (AK-3):** Beide Klauseln lauten „Unbeschadet der speziellen gemäß Artikel 19b der Richtlinie (EU) 2015/849 getroffenen risikomindernden Maßnahmen“ (Art. 16 Abs. 2 mit Komma). Art. 38 Nr. 4 fügt aber zwei Artikel ein: Art. 19a verpflichtet, das Risiko zu bewerten, „das mit an eine selbst gehostete Adresse gerichteten oder von dort stammenden Kryptowertetransfers verbunden ist“; Art. 19b betrifft „grenzüberschreitenden Korrespondenzbankbeziehungen“ mit Respondenzeinrichtungen außerhalb der Union. Auslösefall: Ein CASP sucht für einen Transfer an eine selbst gehostete Adresse die in Bezug genommenen risikomindernden Maßnahmen in Art. 19b und findet nur Korrespondenzpflichten.
- **Wirkung & Begründung (AK-2):** Ursache ist ein fehlerhafter Binnenverweis in allen drei geprüften Sprachen (`V`). Die Wirkung ist `W1`: Die Unbeschadet-Klausel hat keinen eigenen Regelungsgehalt; Art. 19a gilt über die nationale Umsetzung eigenständig (bis 9. 7. 2027), danach Art. 40 VO (EU) 2024/1624. Die Eigentumsprüfung nach Art. 14 Abs. 5 UAbs. 2 und Art. 16 Abs. 2 UAbs. 2 ist vom Fehlverweis nicht berührt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Berichtigung (R(01) nur Titel, R(02) nur SPA). Die Entsprechungstabellen von AMLR und AMLD6 enthalten für Art. 19a und 19b keine Zeilen (EU-BEF-248). EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell zitiert „Artikel 19b“ wörtlich und prüft die Risikominderung nach Art. 19a getrennt von der Ausführungssperre des Art. 14 Abs. 8 (`selfHostedRisikominderungAmlErfuellt`); der Fehler steht im Normtext.

---

<a id="eu-bef-250"></a>
### EU-BEF-250 — Art. 21 Abs. 1 UAbs. 2 verweist auf „Artikel 15 Absatz 1“, obwohl Art. 15 keine Absätze hat (DE, EN, FR)

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 21 Abs. 1 UAbs. 2 i.V.m. Art. 15 und Art. 17 Abs. 1 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`), Stand 11. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1113-20230609.txt` (Art. 15, Art. 17 Abs. 1, Art. 21 Abs. 1)
- **Externe Belege:** EN Art. 21 Abs. 1 UAbs. 2 »or Article 15(1), is missing or incomplete«, FR »ou à l’article 15, paragraphe 1, sont manquantes ou incomplètes« (ELI http://data.europa.eu/eli/reg/2023/1113/oj).
- **Sachverhalt & Auslösefall (AK-3):** Der zwischengeschaltete CASP muss reagieren, wenn die in Art. 14 Abs. 1 und 2 Buchst. a–c „oder Artikel 15 Absatz 1 genannten Angaben fehlen oder unvollständig sind“. Art. 15 (Sammeltransfer von Kryptowerten) besteht aus einem einzigen, nicht nummerierten Absatz. Auslösefall: Ein zwischengeschalteter CASP erhält einen Sammeltransfer, dessen Einzeltransfers die Originator-Kennung nach Art. 15 fehlt.
- **Wirkung & Begründung (AK-2):** Ursache ist ein Verweis auf einen nicht existierenden Absatz (`V`). Die Wirkung ist `W1`: Der Verweis lässt sich eindeutig auf Art. 15 auflösen; die Parallelnorm für den Begünstigten-CASP verweist richtig auf die „oder Artikel 15 genannten Angaben fehlen oder unvollständig sind“ (Art. 17 Abs. 1 UAbs. 2). Eine Rechtsfolge verbleibt nicht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** DE, EN und FR enthalten denselben Fehler; eine Berichtigung fehlt. Eine Auffangnorm ist nicht erforderlich, EuGH-Rechtsprechung nicht einschlägig.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell zitiert den Verweis wörtlich (`art21_1_uabs2`) und vermerkt ihn im Dateikopf; kein Modellfehler.

---

<a id="eu-bef-251"></a>
### EU-BEF-251 — Aus VO (EU) 2015/847 übernommene Altverfahrens-Aufbewahrung ab 25. 6. 2015 (Art. 26 Abs. 3): Höchstfrist endete am 25. 6. 2025, sechs Monate nach Geltungsbeginn

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`)
- **Normstelle:** Art. 26 Abs. 3 Satz 1–2 i.V.m. Art. 40 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`), Stand 11. 12. 2026; Geltung bis: 25. 6. 2025
- **Klassifizierung:** `K` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1113-20230609.txt` (Art. 26 Abs. 3, Art. 40)
- **Externe Belege:** VO (EU) 2015/847, ELI http://data.europa.eu/eli/reg/2015/847/oj, Art. 16 Abs. 3 mit demselben Stichtag (»Where, on 25 June 2015, legal proceedings … are pending in a Member State«).
- **Sachverhalt & Auslösefall (AK-3):** Art. 26 Abs. 3 erlaubt Zahlungsdienstleistern, Unterlagen zu einem am 25. 6. 2015 anhängigen Geldwäscheverfahren „ab dem 25. Juni 2015 fünf Jahre lang aufbewahren“; die Mitgliedstaaten können die Aufbewahrung „für weitere fünf Jahre gestatten oder vorschreiben“. Die TFR II gilt erst ab dem 30. 12. 2024 („Sie gilt ab dem 30 Dezember 2024“). Die erste Frist endete am 25. 6. 2020, die Verlängerung spätestens am 25. 6. 2025, also rund sechs Monate nach Geltungsbeginn. CASP erfasst die Vorschrift nicht.
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Bruch durch unveränderte Übernahme einer Altfrist in die Neufassung (`K`). Die Wirkung ist `W1`: Die Vorschrift ist seit spätestens 25. 6. 2025 erledigt und hat keine verbleibende Rechtsfolge.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Übernahme folgt der Neufassungstechnik; für die Zeit bis 29. 12. 2024 galt Art. 16 Abs. 3 VO (EU) 2015/847. Für Aufbewahrung im Übrigen gelten Art. 26 Abs. 1–2. Eine Auffangnorm ist nicht erforderlich; EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `art35_18_monate_kante_und_art26_abs3_altfrist` vergleicht nur die Stichtagskonstanten; der Befund ist deshalb quellentextbelegt (`B2`), nicht Lean-bewiesen.

---

<a id="eu-bef-252"></a>
### EU-BEF-252 — Adressatenstellung von Alt-CASP im MiCA-Übergang (Art. 143 Abs. 3) unter Art. 3 Nr. 15 TFR II („gemäß Artikel 59“) offen – erledigt seit 1. 7. 2026

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`) & MiCA (`02023R1114-20240109`)
- **Normstelle:** Art. 3 Nr. 15, Art. 38 Nr. 1 und Art. 40 TFR II i.V.m. Art. 3 Abs. 1 Nr. 15, Art. 143 Abs. 3 und Art. 149 Abs. 2 MiCA
- **Fassung / Stand:** TFR II konsolidiert 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`) & MiCA konsolidiert 9. 1. 2024 (`02023R1114-20240109`), Stand 11. 12. 2026; Geltung bis: 1. 7. 2026
- **Klassifizierung:** `U` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/Geldtransfer/DatenschutzSanktionenUndBruecken.lean` (`theorem tfrII_vs_mica_art143_altcasp_auslegungsdivergenz`, `theorem tfrII_vs_mica_geltungsbeginn_gleich_20241230`)
- **Externe Belege:** EN Art. 3 Abs. 1 Nr. 15 VO (EU) 2023/1114 »and that is allowed to provide crypto-asset services in accordance with Article 59« (ELI http://data.europa.eu/eli/reg/2023/1114/oj); EN Art. 3 Nr. 15 VO (EU) 2023/1113 »as defined in Article 3(1), point (15), of Regulation (EU) 2023/1114« (ELI http://data.europa.eu/eli/reg/2023/1113/oj).
- **Sachverhalt & Auslösefall (AK-3):** Art. 3 Nr. 15 TFR II definiert den Anbieter von Krypto-Dienstleistungen „im Sinne von Artikel 3 Absatz 1 Nummer 15 der Verordnung (EU) 2023/1114“; dort ist Anbieter nur, wer Dienste erbringt „und der bzw. dem es gestattet ist, gemäß Artikel 59 Kryptowerte-Dienstleistungen zu erbringen“. Alt-Anbieter durften nach Art. 143 Abs. 3 MiCA ohne solche Zulassung „damit bis zum 1. Juli 2026 oder bis zu dem Zeitpunkt fortfahren, zu dem sie eine Zulassung oder Verweigerung nach Artikel 63 erhalten“. Zugleich bestimmt Art. 38 Nr. 1 TFR II: „Artikel 2 Absatz 1 Nummer 3 Buchstaben g und h werden gestrichen.“ (bisherige VASP-Tatbestände der RL (EU) 2015/849). Auslösefall: Alt-Anbieter mit nationaler Registrierung, Transfer am 1. 6. 2025: ohne festgelegte Lesart `.offen`, nach Wortlaut `.nein`, teleologisch `.ja`; ab 2. 7. 2026 entfällt der Bestandsschutz (`.nein`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine Auslegungsfrage zur Adressatenstellung (`U`). Die Wirkung ist `W1`: Die Übergangszeit endete spätestens am 1. 7. 2026 (bei nationaler Verkürzung früher); seither braucht jeder Anbieter eine Zulassung nach Art. 59 und 63 MiCA oder eine Notifizierung nach Art. 60 MiCA und ist damit unstreitig Adressat. Relevant bleibt die Frage nur noch für die Beurteilung von Altverhalten zwischen dem 30. 12. 2024 und dem Ende der jeweiligen Übergangsfrist.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für die Einbeziehung sprechen die Kohärenz beider Verordnungen (gleicher Geltungsbeginn 30. 12. 2024, Art. 40 TFR II, Art. 149 Abs. 2 MiCA, ErwG 64 TFR II), die Bezeichnung der Alt-Anbieter in Art. 143 Abs. 3 MiCA selbst als „Anbieter von Kryptowerte-Dienstleistungen“ und die Vermeidung eines AML-Vakuums nach Streichung der VASP-Tatbestände. Für den Wortlaut spricht der ausdrückliche Bezug auf Art. 59. EuGH-Rechtsprechung fehlt; die Frage ist zeitlich erledigt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell setzt die CASP-Eigenschaft nicht voraus: `istAltCaspAdressatArt3Nr15` liefert ohne Lesart `.offen`; `LesartAltCaspDefinition` stellt Wortlaut und teleologische Einbeziehung nebeneinander. Nationale Verkürzungen der Übergangsfrist sind Parameter (`NationaleUebergangsfristArt143Abs3`).

---

<a id="eu-bef-253"></a>
### EU-BEF-253 — Deutsche Redaktionsversehen in Art. 5 Abs. 1, Art. 6 Abs. 2, Art. 18, Art. 21 Abs. 1, Art. 22, Art. 28 Abs. 3, Art. 38 Nr. 2 und ErwG 55 (ohne Rechtsfolge)

- **Rechtsakt / CELEX:** Geldtransfer-VO / TFR II (`02023R1113-20230609`, `32023R1113`)
- **Normstelle:** Art. 5 Abs. 1, Art. 6 Abs. 2 UAbs. 2 Buchst. b, Art. 18, Art. 21 Abs. 1 UAbs. 1, Art. 22, Art. 28 Abs. 3, Art. 38 Nr. 2 Buchst. c und ErwG 55
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung ABl. L 2023/90032 vom 17. 10. 2023 (`02023R1113-20230609`; ErwG aus `32023R1113`; R(02) vom 3. 12. 2025 nur SPA), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1113-20230609.txt` (Art. 5 Abs. 1, Art. 6 Abs. 2, Art. 18, Art. 21 Abs. 1, Art. 22, Art. 28 Abs. 3, Art. 38 Nr. 2), `sources/extracts/32023R1113.txt` (ErwG 55)
- **Externe Belege:** EN Art. 28 Abs. 3 und ErwG 55 »Article 9a(7) of Regulation (EU) No 1093/2010«, FR »article 9 bis, paragraphe 7«; EN Art. 5 Abs. 1 »where all payment service providers involved in the payment chain are established in the Union«; EN Art. 18 und 22 »crypto-asset service provider«; EN Art. 38 Nr. 2 Buchst. c (Art. 3 Nr. 18 RL (EU) 2015/849) »except where falling within the categories listed in Article 2(2), (3) and (4) of that Regulation« (ELI http://data.europa.eu/eli/reg/2023/1113/oj). Berichtigung 32023R1113R(01) vom 17. 10. 2023 (nur DEU) korrigierte allein den Titel der Erstfassung („Richtlinie“ → „Verordnung“) und ist eingearbeitet.
- **Sachverhalt & Auslösefall (AK-3):** Art. 5 Abs. 1: alle beteiligten „Zahlungsdienstleisterin der Union“ ansässig; Art. 6 Abs. 2 UAbs. 2 doppeltes Verb („Zahlungsdienstleister des Zahlers hat“ … „b) hat hinreichende Gründe“); Art. 18 und 22: „Anbieter von Kryptowertetransfers“ statt Anbieter von Krypto-Dienstleistungen; Art. 21 Abs. 1 UAbs. 1: „ob im Falles eines Kryptowertetransfers“; Art. 28 Abs. 3 und ErwG 55: „Artikel 9a Buchstabe 7“ statt Absatz 7; Art. 38 Nr. 2 Buchst. c: „es sei denn, der Kryptowert der Kryptowert fällt“.
- **Wirkung & Begründung (AK-2):** Redaktionsversehen der deutschen Fassung (`S`) ohne Rechtsfolge (`W1`): Der Sinn ergibt sich jeweils eindeutig aus dem Zusammenhang und wird durch EN und FR bestätigt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Außer der Titelberichtigung R(01) keine deutsche Berichtigung; die Sprachfassungen sind einheitlich auszulegen. Eine Auffang- oder Gegenregel ist nicht erforderlich, EuGH-Rechtsprechung nicht einschlägig.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell zitiert die Stellen wörtlich einschließlich der Fehler (`art5_1_bis_3`, `art6_1_2`, `art18`, `art22`, `art28_3_de_tippfehler`) und vermerkt sie in den Dateiköpfen; kein Modellfehler.

---

<a id="eu-bef-254"></a>
### EU-BEF-254 — Redaktionelle Fehler in der deutschen Fassung („Zahlungsdienstleiter“, „Verordnung Nr. (EU)“, „Online-Schnittstelle“)

- **Rechtsakt / CELEX:** Geoblocking-VO (`32018R0302`)
- **Normstelle:** Art. 1 Abs. 6, Art. 2 Nr. 7 und 16, Art. 10 Abs. 1–2
- **Fassung / Stand:** ABl. L 60 I vom 2. 3. 2018 (`32018R0302`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32018R0302.txt` (Art. 1 Abs. 6 Satz 3, Art. 2 Nr. 7 und 16, Art. 10 Abs. 1–2)
- **Externe Belege:** Englische Amtsblattfassung der VO (EU) 2018/302 (OJ L 60I, 2.3.2018, p. 1): Art. 1 Abs. 6 und Art. 2 Nr. 16 jeweils einheitlich *online interface*, Art. 2 Nr. 7 *payment service provider*, Art. 10 Abs. 2 *Regulation (EU) 2018/302*.
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung (`32018R0302.txt`) weist drei punktuelle redaktionelle bzw. terminologische Unebenheiten ohne normative Bedeutungsänderung auf: (1) **Art. 2 Nr. 7** definiert den *Zahlungsdienstleister* versehentlich als „einen Zahlungsdienstleiter im Sinne von Artikel 4 Nummer 11 der Richtlinie (EU) 2015/2366“ (Tippfehler *Zahlungsdienstleiter* statt *Zahlungsdienstleister*); (2) **Art. 10 Abs. 2** zitiert in der eingefügten Nr. 27 „im Sinne des Artikels 2 Ziffer 12 der Verordnung Nr. (EU) 2018/302“ (fehlerhafte Positionierung von *Nr.* sowie *Ziffer* statt „im Sinne des Artikels 2 Nummer 12 der Verordnung (EU) 2018/302“ in Art. 10 Abs. 1); (3) **Art. 1 Abs. 6 Satz 3** verwendet dreimal *Online-Schnittstelle* statt der in Art. 2 Nr. 16, Art. 3 und den Erwägungsgründen durchgehend definierten Bezeichnung „Online-Benutzeroberfläche“ (englisch durchgehend *online interface*).
- **Wirkung & Begründung (AK-2):** Rein sprachlich-redaktionelle Mängel (`S`) ohne eigenständige Rechtsfolgenabweichung (`W1`, kein Loophole).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei allen drei Stellen sind Sinn und Verweisungsziel über die Definitionen (Art. 2 Nr. 7 und 16, PSD2 Art. 4 Nr. 11) sowie den Sprachvergleich (u. a. englisch *online interface*, *payment service provider*) eindeutig bestimmt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Sammelbefund (`B2`) direkt auf Basis von `32018R0302.txt`; das Lean-Modell normalisiert alle Verwendungen einheitlich auf die Legaldefinitionen.

---

<a id="eu-bef-255"></a>
### EU-BEF-255 — Erledigte Änderungsnormen in Art. 10 Abs. 1 und 3 auf aufgehobene Durchsetzungsakte (VO 2006/2004, RL 2009/22/EG)

- **Rechtsakt / CELEX:** Geoblocking-VO (`32018R0302`)
- **Normstelle:** Art. 10 Abs. 1 und 3
- **Fassung / Stand:** ABl. L 60 I vom 2. 3. 2018 (`32018R0302`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32018R0302.txt` (Art. 10 Abs. 1–3, ErwG 38 und 39)
- **Externe Belege:** VO (EU) 2017/2394 (CPC-VO), Art. 40–41 (Aufhebung der VO (EG) Nr. 2006/2004 mit Wirkung vom 17. 1. 2020) und Anhang Nr. 27 (durch Art. 10 Abs. 2 VO (EU) 2018/302 eingefügt); RL (EU) 2020/1828 (Verbandsklagen-RL), Art. 21 (Aufhebung der RL 2009/22/EG ab 25. 6. 2023) und Anhang I Nr. 63 (Erstreckung auf Art. 3–5 VO (EU) 2018/302).
- **Sachverhalt & Auslösefall (AK-3):** Art. 10 Abs. 1 („Im Anhang der Verordnung (EG) Nr. 2006/2004 wird folgende Nummer angefügt:“) und Art. 10 Abs. 3 („In Anhang I der Richtlinie 2009/22/EG wird folgende Nummer angefügt:“) ordnen Anhangsänderungen in zwei inzwischen aufgehobenen Durchsetzungsrechtsakten an: Die VO (EG) Nr. 2006/2004 ist seit dem 17. Januar 2020 durch die VO (EU) 2017/2394 aufgehoben (Art. 40–41 VO 2017/2394; diese enthält in Art. 41 zwar keine allgemeine Verweisungs-Überleitungsklausel auf Anhang-Einträge anderer Rechtsakte), und die RL 2009/22/EG wurde mit Wirkung vom 25. Juni 2023 durch Art. 21 RL (EU) 2020/1828 abgelöst.
- **Wirkung & Begründung (AK-2):** Ursache sind zeitlich überholte Änderungsnormen in der Stammverordnung (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 10 Abs. 1 und 3 lediglich punktuelle Übergangsänderungen bis zum Inkrafttreten der Nachfolgeakte vollzogen haben und beide Nachfolgeakte eigenständig lückenlos anschließen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Vollständig abgefangen durch ausdrückliche Nachfolgevorschriften: (1) Für die CPC-Zusammenarbeit hatte der Unionsgesetzgeber das Auslaufen der VO 2006/2004 bereits in ErwG 38 erkannt und über **Art. 10 Abs. 2 VO (EU) 2018/302** unmittelbar Nr. 27 im Anhang der VO (EU) 2017/2394 ergänzt; (2) für Verbandsklagen führt **Anhang I Nr. 63 RL (EU) 2020/1828** (mit Art. 21) die Geoblocking-Verordnung (bezogen auf Art. 3–5) unmittelbar fort.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) unmittelbar aus der Erstfassung `32018R0302.txt`; eine materielle Auswirkung auf geltende Pflichten besteht nicht.

---

<a id="eu-bef-256"></a>
### EU-BEF-256 — Zwangsgeldpflicht nur für Maßnahmen nach Art. 10 und 12, nicht nach Art. 9 — über Art. 4 Abs. 3 Buchst. b–c und Art. 10/12 aufgefangen

- **Rechtsakt / CELEX:** Geschäftsgeheimnis-RL (`32016L0943`)
- **Normstelle:** Art. 16 UAbs. 2 i.V.m. UAbs. 1, Art. 9 Abs. 1 und Art. 4 Abs. 3 Buchst. b–c
- **Fassung / Stand:** Amtsblatt-Erstfassung ABl. L 157 vom 15. 6. 2016, S. 1 (`32016L0943`; einzige deutsche Fassung, `02016L0943-20160615` und Berichtigung `32016L0943R(01)` nur SLK), Stand 11. 12. 2026; Prüftermin: Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (2026/0388(COD)), der Art. 16 unverändert lässt und in Kapitel V ein gesondertes behördliches Zwangsgeld (Art. 16e) vorschlägt
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/Geschaeftsgeheimnisse/VerfahrenUndAbhilfen.lean` (`theorem art7_11_15_16_19_beispiele_und_grenzen`)
- **Externe Belege:** EN Art. 16 UAbs. 2: *„The sanctions provided for shall include the possibility of imposing recurring penalty payments in the event of non-compliance with a measure adopted pursuant to Articles 10 and 12.“*; FR: *„Les sanctions prévues incluent la possibilité d'imposer des astreintes en cas de non-respect d'une mesure adoptée en vertu des articles 10 et 12.“*; COM(2026) 1186 final (CELEX `52026PC1186`), vorgeschlagener Art. 16e.
- **Sachverhalt & Auslösefall (AK-3):** Art. 16 UAbs. 1 verlangt Sanktionen gegen Personen, die es versäumen oder ablehnen, „einer der gemäß den Artikeln 9, 10 und 12 erlassenen Maßnahme nachzukommen“; UAbs. 2 schreibt „wiederholt zu zahlende Zwangsgelder“ nur „im Falle einer Nichtbefolgung einer der gemäß den Artikeln 10 und 12 erlassenen Maßnahme“ vor. Auslösefall: Ein Sachverständiger nutzt ein im Vertraulichkeitskreis erfahrenes Geschäftsgeheimnis fortlaufend weiter; für den Verstoß gegen die Anordnung nach Art. 9 selbst ist unionsrechtlich kein Zwangsgeld vorgeschrieben (`art7_11_15_16_19_beispiele_und_grenzen`: `.vertraulichkeitArt9` `false`, Art. 10 und 12 `true`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine redaktionelle Asymmetrie zwischen UAbs. 1 und UAbs. 2 (`K`). Die Wirkung ist `W1`: Die fortgesetzte Nutzung verletzt zugleich „eine sonstige Verpflichtung, das Geschäftsgeheimnis nicht offenzulegen“ bzw. eine Nutzungsbeschränkung (Art. 4 Abs. 3 Buchst. b–c), sodass der Inhaber Maßnahmen nach Art. 10 oder 12 erwirken kann, deren Nichtbefolgung nach UAbs. 2 zwingend zwangsgeldbewehrt ist. UAbs. 1 sichert für Art. 9 allgemeine Sanktionen, und „unter anderem“ lässt nationale Zwangsgelder auch dort zu. Kein materielles Loophole.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Differenzierung ist sachlich begründet: Art. 9 bindet auch Nichtparteien (Gerichtsbedienstete, Zeugen, Sachverständige) und erfasst angebliche Geschäftsgeheimnisse, während Zwangsgelder auf fortdauernde Anordnungen nach Art. 10 und 12 zugeschnitten sind. EN und FR stimmen überein (Externe Belege); EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell bildet UAbs. 2 als Tabelle `wiederholtesZwangsgeldZwingendVorgesehenArt16` ab; die Auffangroute über Art. 4 Abs. 3 Buchst. b–c und Art. 10/12 ist nicht als eigener Satz formalisiert.

---

<a id="eu-bef-257"></a>
### EU-BEF-257 — Veralteter Verweis auf die aufgehobene Datenschutz-RL 95/46/EG in Art. 9 Abs. 4 — durch Art. 94 Abs. 2 DSGVO aufgefangen

- **Rechtsakt / CELEX:** Geschäftsgeheimnis-RL (`32016L0943`) & DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 9 Abs. 4 und ErwG 35 i.V.m. DSGVO Art. 94 Abs. 2
- **Fassung / Stand:** RL (EU) 2016/943 ABl. L 157 vom 15. 6. 2016 (`32016L0943`) & DSGVO konsolidiert 4. 5. 2016 (`02016R0679-20160504`), Stand 11. 12. 2026; Prüftermin: COM(2026) 1186 vom 9. 12. 2026 (lässt Art. 9 Abs. 4 unverändert)
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32016L0943.txt` (Art. 9 Abs. 4, ErwG 35), `sources/extracts/02016R0679-20160504.txt` (Art. 94 Abs. 1–2)
- **Externe Belege:** EN Art. 9 Abs. 4: *„shall be carried out in accordance with Directive 95/46/EC“*; FR: *„est effectué conformément à la directive 95/46/CE“*; COM(2026) 1186 final (CELEX `52026PC1186`).
- **Sachverhalt & Auslösefall (AK-3):** Art. 9 Abs. 4 bestimmt: „Jede Verarbeitung personenbezogener Daten gemäß den Absätzen 1, 2 oder 3 erfolgt gemäß der Richtlinie 95/46/EG.“ ErwG 35 verweist zusätzlich auf Art. 8 Abs. 5 der RL 95/46/EG. Auslösefall: Ein Gericht schwärzt in der nicht vertraulichen Fassung einer Entscheidung (Art. 9 Abs. 2 UAbs. 2 Buchst. c) Zeugendaten; die RL 95/46/EG ist aufgehoben („Die Richtlinie 95/46/EG wird mit Wirkung vom 25. Mai 2018 aufgehoben.“).
- **Wirkung & Begründung (AK-2):** Ursache ist ein statischer Verweis auf einen aufgehobenen Rechtsakt (`V`). Art. 94 Abs. 2 DSGVO leitet ihn verbindlich um: „Verweise auf die aufgehobene Richtlinie gelten als Verweise auf die vorliegende Verordnung.“ Der Verweis in ErwG 35 auf Art. 8 Abs. 5 RL 95/46/EG entspricht heute Art. 10 DSGVO. Wirkung `W1`, kein materielles Loophole.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 94 Abs. 2 DSGVO ist eine ausdrückliche Umleitungsnorm; Art. 9 Abs. 4 ist zudem Katalognorm des Art. 1 Abs. 1 UAbs. 2 und bindet damit auch weitergehenden nationalen Schutz an die DSGVO. EN und FR verweisen ebenso auf RL 95/46/EG (Externe Belege). Parallele Umleitungen nach Art. 94 Abs. 2 DSGVO: [EU-BEF-245](#eu-bef-245) und [EU-BEF-285](#eu-bef-285); entsprechend für RL 90/314/EWG: [EU-BEF-247](#eu-bef-247).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell zitiert Art. 9 Abs. 4 (`art9_4`) und führt ihn im Obergrenzenkatalog (`art9_4_datenschutz`), formalisiert die Umleitung aber nicht; deshalb `B2`.

---

<a id="eu-bef-258"></a>
### EU-BEF-258 — Übergangsfrist Art. 26 Abs. 2: Sprachfassungsanomalien in DE, IT und NL durch Fristablauf erledigt

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`)
- **Normstelle:** Art. 26 Abs. 2 i.V.m. Art. 8 Abs. 3 und 6
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 12. 2024 (`02019L1937-20241230`), Stand 11. 12. 2026; Übergangsfrist abgelaufen am 17. 12. 2023
- **Klassifizierung:** `S` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/Hinweisgeber/SchutzUndCrossActBruecken.lean` (`theorem art26_abs2_de_sprachauslassung_erledigt`, `theorem art26_umsetzungsfristen_beidseitige_grenzen`)
- **Externe Belege:** CELLAR `32019L1937` und `02019L1937-20241230`: EN *„as regards legal entities in the private sector with 50 to 249 workers, Member States shall by 17 December 2023“*; FR *„entités juridiques du secteur privé comptant 50 à 249 travailleurs“*; IT *„soggetti giuridici del settore privato con più di 50 e meno di 250 lavoratori“* (Art. 8 Abs. 6 IT dagegen *„da 50 a 249 lavoratori“*), bei der Neufassung des Art. 26 Abs. 2 durch die Berichtigung `32019L1937R(02)` (ABl. L 104 vom 25. 3. 2021, S. 55, Nr. 8) unverändert beibehalten; NL *„uiterlijk op … [vier jaar na de datum van inwerkingtreding van deze richtlijn]“* (Amtsblatt und NL-Konsolidierung, nicht berichtigt).
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung verpflichtet die Mitgliedstaaten „hinsichtlich juristischer Personen mit 50 bis 249 Arbeitnehmern bis zum 17. Dezember 2023“, ohne den privaten Sektor zu nennen. Die italienische Fassung erfasst nur Rechtsträger mit mehr als 50 Arbeitnehmern, die niederländische nennt statt eines Datums einen unausgefüllten Platzhalter. Auslösefall: Für eine juristische Person des privaten Sektors mit genau 50 Arbeitnehmern galt nach DE, EN und FR der Aufschub bis 17. 12. 2023, nach IT dagegen die allgemeine Umsetzungsfrist des Art. 26 Abs. 1 (17. 12. 2021). Nach dem isolierten deutschen Wortlaut hätte auch eine öffentliche Stelle mit 100 Arbeitnehmern den Aufschub genossen.
- **Wirkung & Begründung (AK-2):** Ursache sind Abweichungen einzelner Sprachfassungen (`S`). Die Wirkung ist `W1`: Die deutsche Auslassung wird durch den Bezug „um der Verpflichtung nach Artikel 8 Absatz 3, interne Meldekanäle einzurichten, nachzukommen“ aufgefangen, weil Art. 8 Abs. 3 nur „für juristische Personen des privaten Sektors mit 50 oder mehr Arbeitnehmern“ gilt. IT und NL werden durch einheitliche Auslegung mit den übrigen Fassungen korrigiert. Vor allem ist die Übergangsfrist abgelaufen, sodass keine Rechtsfolge mehr verbleibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Bei Sprachabweichungen entscheiden Systematik und Zweck (EuGH, *CILFIT*, 283/81, Rn. 18). Die NL-Platzhalterformel (vier Jahre nach Inkrafttreten am zwanzigsten Tag nach der Veröffentlichung vom 26. 11. 2019, Art. 28) führt rechnerisch auf Mitte Dezember 2023 und damit auf denselben Zeitraum.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartArt26Abs2Wortlaut` bildet nur die deutsche Auslassung ab; IT und NL sind nicht modelliert und nur extern belegt. `art26_abs2_de_sprachauslassung_erledigt` beweist die historische Divergenz für eine öffentliche Stelle mit 100 Arbeitnehmern am 1. 6. 2022 und für jedes Datum ab dem 17. 12. 2023 den Gleichlauf aller Lesarten, einschließlich der getrennt als `LesartArt26Abs2Art8Abs4` modellierten Streitfrage zu Art. 8 Abs. 4. Damit ist die `W1`-Einordnung für die deutsche Fassung im Modell bewiesen.

---

<a id="eu-bef-259"></a>
### EU-BEF-259 — Falsche Datumsangaben in den Anhangseinträgen zum DMA (Amtsblattdatum) und zur CSDDD (Erlassdatum)

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`) & DMA (`32022R1925`)
- **Normstelle:** Anhang Teil I.E.2 Ziff. vii und Teil I.J Ziff. iv i.V.m. Art. 51 DMA
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 12. 2024 (`02019L1937-20241230`), DMA ABl. L 265 vom 12. 10. 2022 (`32022R1925`), Stand 11. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02019L1937-20241230.txt` (Änderungsübersicht, Anhang Teil I.E.2 Ziff. vii, Teil I.J Ziff. iv), `sources/extracts/32022R1925.txt` (Amtsblattkopf, Art. 51)
- **Externe Belege:** RL (EU) 2024/1760 (ABl. L, 2024/1760 vom 5. 7. 2024, ELI http://data.europa.eu/eli/dir/2024/1760/oj): Titel und Schlussformel „13. Juni 2024“, Art. 32 (und gleichlautend Art. 33) fügt jedoch *„vom 13. Mai 2024“* ein (EN ebenso *„of 13 May 2024“*); die Berichtigung `32024L1760R(02)` vom 10. 11. 2025 (alle Sprachen) lässt Art. 32 unverändert. EN-Konsolidierung `02019L1937-20241230`, Annex Part I.J (iv): *„(OJ L 265, 21.9.2022, p. 1)“*; die DMA-Berichtigungen R(01) (DE/FR) und R(02) betreffen andere Stellen.
- **Sachverhalt & Auslösefall (AK-3):** Die Änderungsübersicht derselben Konsolidierung weist den DMA mit Amtsblatt L 265 vom 12.10.2022 und die CSDDD mit Erlassdatum 13. Juni 2024 aus. Der Anhang nennt dagegen „Richtlinie (EU) 2024/1760 des Europäischen Parlaments und des Rates vom 13. Mai 2024“ sowie für den DMA „(Gesetz über digitale Märkte) (ABl. L 265 vom 21.9.2022, S. 1)“; der Amtsblattkopf des DMA lautet auf den 12.10.2022 (L 265/1). Auslösefall: Wer den Anhangseintrag nachschlägt, findet am 13. 5. 2024 keine CSDDD und am 21. 9. 2022 keine Ausgabe L 265.
- **Wirkung & Begründung (AK-2):** Ursache sind fehlerhafte Datumsangaben in Verweisen (`V`). Die Wirkung ist `W1`: Nummer des Rechtsakts, Amtsblattnummer und ELI identifizieren beide Rechtsakte eindeutig; eine Rechtsfolge knüpft nicht an das Datum.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Berichtigung in der deutschen Fassung (CELLAR, Stand 11. 12. 2026). Der DMA übernimmt dieselbe Fehlangabe in seine Änderung der RL (EU) 2020/1828 (Art. 52 DMA), was die Herkunft aus dem Änderungsrechtsakt bestätigt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Lean-Zitate `anhang_teilIE2_vi_vii` und `anhang_teilIJ_i_iv` geben den Wortlaut korrekt wieder, ohne die Datumsabweichung zu kennzeichnen. Der Befund ist rein quellentextbelegt.

---

<a id="eu-bef-260"></a>
### EU-BEF-260 — Prozesskostenhilfe in grenzüberschreitenden Zivilverfahren mit Verweis auf die Mediations-RL 2008/52/EG statt auf die PKH-RL 2003/8/EG

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`)
- **Normstelle:** Art. 20 Abs. 1 Buchst. c samt Fußnote i.V.m. ErwG 99
- **Fassung / Stand:** Konsolidierte Fassung vom 30. 12. 2024 (`02019L1937-20241230`) und Amtsblatt-Erstfassung ABl. L 305 vom 26. 11. 2019 (`32019L1937`), Stand 11. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02019L1937-20241230.txt` (Art. 20 Abs. 1 Buchst. c, Fußnote 1), `sources/extracts/32019L1937.txt` (Art. 20 Abs. 1 Buchst. c, Fußnote 48, ErwG 99)
- **Externe Belege:** CELLAR `32019L1937` EN, FR, IT, NL und ES: Art. 20(1)(c) verweist jeweils auf die RL 2008/52/EG, Fußnote 48 jeweils *„on certain aspects of mediation in civil and commercial matters“* bzw. Entsprechung; keine Berichtigung (R(01) SV, R(02) IT/LV, R(03) DA betreffen andere Stellen). RL 2003/8/EG des Rates vom 27. 1. 2003 zur Verbesserung des Zugangs zum Recht bei Streitsachen mit grenzüberschreitendem Bezug durch Festlegung gemeinsamer Mindestvorschriften für die Prozesskostenhilfe in derartigen Streitsachen (ABl. L 26 vom 31. 1. 2003, S. 41, ELI http://data.europa.eu/eli/dir/2003/8/oj), Art. 1 Abs. 3 (nicht für Dänemark).
- **Sachverhalt & Auslösefall (AK-3):** Art. 20 Abs. 1 Buchst. c verlangt „Prozesskostenhilfe in Strafverfahren und in grenzüberschreitenden Zivilverfahren gemäß der Richtlinie (EU) 2016/1919 und der Richtlinie 2008/52/EG“; die Fußnote nennt die „Richtlinie 2008/52/EG des Europäischen Parlaments und des Rates vom 21. Mai 2008 über bestimmte Aspekte der Mediation in Zivil- und Handelssachen“. Die Mediations-RL enthält keine Regeln zur Prozesskostenhilfe; einschlägig wäre die RL 2003/8/EG. ErwG 99 erwähnt nur die Prozesskostenhilfe in Strafverfahren nach der RL (EU) 2016/1919. Auslösefall: Ein Hinweisgeber klagt gegen eine Repressalie vor Gerichten eines anderen Mitgliedstaats und beruft sich für die Prozesskostenhilfe auf Art. 20 Abs. 1 Buchst. c; der Verweis auf die Mediations-RL läuft ins Leere.
- **Wirkung & Begründung (AK-2):** Ursache ist ein fehlerhafter Verweis in allen geprüften Sprachfassungen (`V`). Die Wirkung ist `W1`: Die RL 2003/8/EG gilt für grenzüberschreitende Zivilstreitigkeiten eigenständig, und Art. 20 Abs. 1 Buchst. c verlangt zusätzlich „gemäß dem nationalen Recht Prozesskostenhilfe in weiteren Verfahren“. Ein Schutzdefizit verbleibt nicht; der Fehlverweis ist gegenstandslos.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Der Fehler ist in allen geprüften Fassungen identisch und nicht berichtigt; die teleologische Korrektur auf die RL 2003/8/EG ist unstreitig möglich. Für Dänemark gelten weder die RL 2003/8/EG noch die RL 2008/52/EG (jeweils Art. 1 Abs. 3); dort trägt allein die nationale Prozesskostenhilfe. Es gibt keine EuGH-Rechtsprechung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Wortlaut ist über das Zitat `art20_1_c` gegen den Extrakt geprüft. `art20Abs1cWortlautVerweis` ist eine gesetzte Konstante, und `art20_unterstuetzung_und_fehlverweis` beweist insoweit nur eine Definitionsgleichheit; die Docstrings legen das offen. Der Befund wird deshalb als quellentextbelegt (`B2`) geführt.

---

<a id="eu-bef-261"></a>
### EU-BEF-261 — Anhang nennt aufgehobene Rechtsakte (RL 2001/95/EG, 1999/44/EG, 2008/48/EG, (EU) 2016/1148), aufgefangen durch Umleitungsnormen der Nachfolgeakte

- **Rechtsakt / CELEX:** Hinweisgeber-RL (`02019L1937-20241230`, `32019L1937`) & GPSR (`02023R0988-20260529`), NIS-2-RL (`02022L2555-20221227`), Warenkauf-RL (`02019L0771-20260731`), Verbraucherkredit-RL (`02023L2225-20231030`)
- **Normstelle:** Anhang Teil I.C.1 Ziff. i, Teil I.I Ziff. iv und vii, Teil I.J Ziff. iii i.V.m. ErwG 19; Art. 50 GPSR, Art. 44 NIS-2-RL, Art. 23 WKRL, Art. 47 CCD2
- **Fassung / Stand:** Hinweisgeber-RL konsolidiert 30. 12. 2024 (`02019L1937-20241230`) und ABl. L 305/2019 (`32019L1937`), GPSR konsolidiert 29. 5. 2026, NIS-2-RL konsolidiert 27. 12. 2022, WKRL konsolidiert 31. 7. 2026, CCD2 konsolidiert 30. 10. 2023, Stand 11. 12. 2026; Prüftermin: 30. 12. 2026 (VO (EU) Nr. 995/2010 → VO (EU) 2023/1115), 10. 7. 2027 (RL (EU) 2015/849 → RL (EU) 2024/1640 und VO (EU) 2024/1624), 14. 12. 2027 (Anhangsänderung durch VO (EU) 2024/3015)
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02019L1937-20241230.txt` (Anhang Teil I.C.1 Ziff. i, Teil I.I Ziff. iii, iv und vii, Teil I.J Ziff. iii), `sources/extracts/32019L1937.txt` (ErwG 19), `sources/extracts/02023R0988-20260529.txt` (Art. 50), `sources/extracts/02022L2555-20221227.txt` (Art. 44), `sources/extracts/02019L0771-20260731.txt` (Art. 23), `sources/extracts/02023L2225-20231030.txt` (Art. 47)
- **Externe Belege:** CELLAR-SPARQL vom 11. 12. 2026 (`cdm:resource_legal_repeals_resource_legal`, `cdm:resource_legal_date_end-of-validity`) zu weiteren im Anhang genannten aufgehobenen Rechtsakten, deren Umleitungsnormen nicht lokal geprüft sind: RL 2007/46/EG → VO (EU) 2018/858, RL 91/477/EWG → RL (EU) 2021/555, VO (EU) Nr. 98/2013 → VO (EU) 2019/1148, RL 2009/28/EG → RL (EU) 2018/2001, VO (EU) Nr. 525/2013 → VO (EU) 2018/1999, RL 2012/27/EU → RL (EU) 2023/1791, VO (EG) Nr. 1005/2009 → VO (EU) 2024/590, RL 2014/94/EU → VO (EU) 2023/1804, VO (EU) 2015/847 → VO (EU) 2023/1113 (gültig bis 29. 12. 2024), RL 2002/65/EG → RL (EU) 2023/2673 (gültig bis 18. 6. 2026) sowie VO (EG) Nr. 812/2004 → VO (EU) 2019/1241 (gültig bis 13. 8. 2019, also schon vor Erlass der RL (EU) 2019/1937 aufgehoben).
- **Sachverhalt & Auslösefall (AK-3):** Der Anhang nennt weiterhin die „Richtlinie 2001/95/EG des Europäischen Parlaments und des Rates vom 3. Dezember 2001 über die allgemeine Produktsicherheit“ (Teil I.C.1 Ziff. i), die RL (EU) 2016/1148 (Teil I.J Ziff. iii), die RL 1999/44/EG (Teil I.I Ziff. iv, neben der Nachfolgerin RL (EU) 2019/771 in Ziff. iii) und die RL 2008/48/EG (Teil I.I Ziff. vii). Die Nachfolgeakte heben sie auf: „Die Richtlinien 87/357/EWG und 2001/95/EG werden mit Wirkung vom 13. Dezember 2024 aufgehoben.“ (Art. 50 Abs. 1 GPSR); „Die Richtlinie (EU) 2016/1148 wird mit Wirkung vom 18. Oktober 2024 aufgehoben.“ (Art. 44 NIS-2-RL); „Die Richtlinie 1999/44/EG wird ab dem 1. Januar 2022 aufgehoben.“ (Art. 23 WKRL); „Die Richtlinie 2008/48/EG wird mit Wirkung vom 20. November 2026 aufgehoben.“ (Art. 47 CCD2). Auslösefall: Ein Beschäftigter meldet nach dem 13. 12. 2024 einen Verstoß gegen Art. 16 GPSR (Inverkehrbringen ohne verantwortlichen Wirtschaftsakteur in der Union); sachlich erfasst ist er nur über die Umleitung des im Anhang genannten aufgehobenen Rechtsakts.
- **Wirkung & Begründung (AK-2):** Ursache sind veraltete Verweise (`V`). Die Wirkung ist `W1`, weil jeder Nachfolgeakt eine ausdrückliche Umleitungsnorm enthält, etwa „Bezugnahmen auf die aufgehobenen Richtlinien gelten als Bezugnahmen auf die vorliegende Verordnung“ (Art. 50 Abs. 2 GPSR) und „Bezugnahmen auf die durch die vorliegende Richtlinie aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie“ (Art. 44 NIS-2-RL); entsprechend Art. 23 WKRL und Art. 47 UAbs. 4 CCD2. ErwG 19 bestätigt das System: „wenn der Unionsrechtsakt im Anhang ersetzt wird, bezieht sich die Bezugnahme auf den neuen Rechtsakt“.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Für am 20. 11. 2026 bestehende Kreditverträge gilt nach Art. 47 UAbs. 2 CCD2 weiter die RL 2008/48/EG; insoweit behält der Anhangsverweis seinen ursprünglichen Gegenstand. Art. 50 Abs. 2 GPSR leitet zusätzlich auf die VO (EU) Nr. 1025/2012 um, was den Anwendungsbereich nicht verengt. Für die nur extern belegten Fälle ist die Umleitung nicht lokal geprüft; sie tragen die Klassifizierung nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `nurUeberDynamischeBezugnahmeErwG19` kennzeichnet GPSR, NIS-2 und CCD2 als dynamische Nachfolger; `anhangStellungAmDatum` setzt die CCD2-Nachfolge ab dem 20. 11. 2026 an, und die RL (EU) 2019/771 ist als unmittelbar in Teil I.I Ziff. iii gelistet modelliert. Die Altvertragsfortgeltung nach Art. 47 UAbs. 2 CCD2 bildet die Brücke `ccd2UndKiVoAnwendungsabgleich` nur unter der Stichtagslesart `.bestehendVorTagesbeginn` ab. Die übrigen aufgehobenen Anhangsrechtsakte sind nicht modelliert. Die Zuordnungen sind gesetzte Tabellen; der Befund ist quellentextbelegt.

---

<a id="eu-bef-262"></a>
### EU-BEF-262 — PSD1-Altverweise in der IFReg werden seit 13. Januar 2018 gesetzlich auf die PSD2 umgeleitet

- **Rechtsakt / CELEX:** Interbankenentgelte-VO / IFReg (`32015R0751`) & PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 2 Nr. 24 und Art. 11 Abs. 3 IFReg; Art. 114 UAbs. 1 und 2 sowie Anhang II PSD2
- **Fassung / Stand:** IFReg ABl. L 123 vom 19. 5. 2015, S. 1. PSD2 konsolidiert am 17. 1. 2025, Stand 11. 12. 2026.
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32015R0751.txt` (Art. 2 Nr. 24, Art. 11 Abs. 3), `sources/extracts/02015L2366-20250117.txt` (Art. 62 Abs. 3–5, Art. 114 und Anhang II).
- **Sachverhalt & Auslösefall (AK-3):** Ein Händler prüft 2018 nach dem 13. Januar, ob er auf eine unter Kapitel II IFReg fallende Verbraucherkarte einen Aufschlag erheben darf. Art. 11 Abs. 3 IFReg nennt noch die PSD1. Über Art. 114 UAbs. 2 und die Entsprechungstabelle ist der Verweis anhand der PSD2 zu lesen. Für die gedeckelte Karte gilt Art. 62 Abs. 4 PSD2. Die entsprechende Umleitung gilt auch für den PSD1-Anhang, auf den Art. 2 Nr. 24 IFReg bei der ZDL-Definition verweist.
- **Wirkung & Begründung (AK-2):** `V`, weil die IFReg weiterhin die aufgehobene Richtlinie 2007/64/EG nennt. `W1`, weil Art. 114 UAbs. 2 PSD2 den Altverweis gesetzlich auffängt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Aufhebung nach Art. 114 UAbs. 1 und die Umleitung nach UAbs. 2 greifen seit dem 13. Januar 2018. Die Entsprechungstabelle führt Art. 52 Abs. 3 PSD1 auf Art. 62 Abs. 3–5 PSD2 und den Zahlungsdienstekatalog vom PSD1-Anhang zu Anhang I PSD2. Art. 11 Abs. 3 IFReg verweist ebenfalls auf die Verbraucherrechte-RL, deren Art. 19 die Zahlungsentgelte in ihrem Anwendungsbereich begrenzt. Die Umleitung folgt unmittelbar aus der Vorschrift. Eine entsprechende gesetzliche Überleitung für andere Altverweise dokumentiert [EU-BEF-247](#eu-bef-247).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Der Befund beruht auf dem gesetzlichen Verweisweg. Die PSD2-Brücke in Lean veranschaulicht einen Teil der Rechtsfolgen nach dem Anwendungsstichtag. Sie entscheidet nicht über Aufschläge nach dem früheren PSD1-Regime.

---

<a id="eu-bef-263"></a>
### EU-BEF-263 — Art. 46 Abs. 2 Buchst. c verweist auf Identifikations- statt Kontaktangaben (Art. 11 Abs. 5 statt 6) — durch Auffangtatbestand Buchst. d aufgefangen

- **Rechtsakt / CELEX:** Maschinen-VO (`02023R1230-20260727`)
- **Normstelle:** Art. 46 Abs. 2 Buchst. c und d i.V.m. Art. 11 Abs. 5–6 und Art. 16 Abs. 2 Buchst. c
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 7. 2026 (`02023R1230-20260727`) inkl. VO (EU) 2024/2748, VO (EU) 2026/1744 und Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297; Berichtigung ABl. L, 2026/90989 (Anhang V) noch nicht konsolidiert und ohne Auswirkung; Stand 11. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1230-20260727.txt` (Art. 11 Abs. 5–6, Art. 16 Abs. 2, Art. 46 Abs. 1–3)
- **Externe Belege:** EN- und FR-Fassung verweisen in Art. 46 Abs. 2 Buchst. c ebenfalls auf Art. 11 Abs. 5: „the information referred to in Article 11(5) or Article 14(3) is absent, false or incomplete“; „les informations visées à l’article 11, paragraphe 5, ou à l’article 14, paragraphe 3, sont absentes, fausses ou incomplètes“ (konsolidierte Fassungen `02023R1230-20260727`, ELI http://data.europa.eu/eli/reg/2023/1230/oj).
- **Sachverhalt & Auslösefall (AK-3):** Für Maschinen knüpft Art. 46 Abs. 1 Buchst. f an fehlende Kontaktangaben an: „die in Artikel 10 Absatz 6 bzw. Artikel 13 Absatz 3 genannten Angaben fehlen, sind falsch oder unvollständig“. Das Gegenstück für unvollständige Maschinen in Abs. 2 Buchst. c verweist dagegen auf Art. 11 Abs. 5 (Bezeichnung, Baujahr, Modell, Serie oder Typ) statt auf Art. 11 Abs. 6 (Name, Handelsname oder Handelsmarke, Anschrift): „die in Artikel 11 Absatz 5 bzw. Artikel 14 Absatz 3 genannten Angaben fehlen, sind falsch oder unvollständig“. Dass beide Absätze unterschiedliche Pflichten enthalten, zeigt Art. 16 Abs. 2 Buchst. c, wonach der Händler prüft, ob „der Hersteller und der Einführer die Anforderungen nach Artikel 11 Absätze 5 und 6 bzw. Artikel 14 Absatz 3 erfüllt haben“. Auslösefall: Eine unvollständige Maschine trägt Typ- und Seriennummer, aber keine Herstelleranschrift.
- **Wirkung & Begründung (AK-2):** Fehlerhafter Binnenverweis (`V`). Abs. 2 Buchst. d fängt die fehlenden Kontaktangaben mit gleicher Rechtsfolge auf („eine andere Verwaltungsanforderung nach Artikel 11 oder Artikel 14 ist nicht erfüllt“), daher `W1`.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Rechtsfolgen nach Art. 46 Abs. 2 und 3 sind für Buchst. c und d identisch; Abs. 1 Buchst. f und g sind spiegelbildlich aufgebaut. EN und FR verweisen gleich, eine Sprachabweichung liegt nicht vor. EuGH-Rechtsprechung liegt nicht vor.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell führt beide Tatbestände getrennt (`abs2c_angabenArt11Abs5OderArt14Abs3`, `abs2d_sonstigeVerwaltungsanforderungArt11_14`) mit derselben Rechtsfolge; die Asymmetrie ist textbelegt und nicht als eigenes Theorem bewiesen (`B2`).

---

<a id="eu-bef-264"></a>
### EU-BEF-264 — Nur-deutsche Verweis- und Übersetzungsfehler (u. a. „Absatz 22“, „Marktteilnehmer“), von Berichtigung R(04) nicht erfasst

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`)
- **Normstelle:** Art. 43 Abs. 4, Art. 49 Abs. 5, Art. 59 Abs. 1 Buchst. b, Art. 61 Abs. 1 UAbs. 1, Art. 70 Abs. 2, Art. 111 Abs. 5 Buchst. h
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 und der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 und ABl. L 2024/90658 vom 30. 10. 2024 (`02023R1114-20240109`), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R1114-20240109.txt` (Art. 43 Abs. 4, Art. 49 Abs. 5, Art. 56 Abs. 3, Art. 59 Abs. 1, Art. 60 Abs. 6, Art. 61 Abs. 1, Art. 70 Abs. 2, Art. 111 Abs. 5)
- **Externe Belege:** EN- und FR-Fassung der VO (EU) 2023/1114, ELI `http://data.europa.eu/eli/reg/2023/1114/oj` (Art. 43 Abs. 4 `Article 22`; Art. 59 Abs. 1 Buchst. b `market operator` / `opérateur de marché`; Art. 61 Abs. 1: der Kunde veranlasst die Erbringung durch das Drittlandsunternehmen); Berichtigung `32023R1114R(04)`, ABl. L 2024/90658 vom 30. 10. 2024 (DE: nur Art. 20 Abs. 3 und der Begriff Krypto-Dienstleistung).
- **Sachverhalt & Auslösefall (AK-3):** (1) Art. 43 Abs. 4 spricht von den „gemäß Absatz 22 eingegangenen Informationen“, obwohl Art. 43 nur elf Absätze hat; Art. 56 Abs. 3 nennt richtig „gegebenenfalls einschließlich der gemäß Artikel 22 eingegangenen Informationen“. (2) Art. 49 Abs. 5 nennt das „in Artikel 51 Unterabsatz 1 Absatz 1 Buchstabe d genannten Kryptowerte-Whitepaper“ statt Art. 51 Abs. 1 UAbs. 1 Buchst. d. (3) Art. 59 Abs. 1 Buchst. b zählt „eine Wertpapierfirma, ein Marktteilnehmer, ein E-Geld-Institut“ auf statt des Marktbetreibers; Art. 60 Abs. 6 spricht richtig von „Ein gemäß der Richtlinie 2014/65/EU zugelassener Marktbetreiber“. (4) Nach Art. 61 Abs. 1 UAbs. 1 beginnt der Kunde grammatisch selbst „auf ausschließlich eigenes Betreiben durch ein Unternehmen aus einem Drittland damit, eine Kryptowerte-Dienstleistung zu erbringen“. (5) Art. 70 Abs. 2: „die Eigentumsechte der Kunden zu schützen“. (6) Art. 111 Abs. 5 Buchst. h: „auch wenn sie — ja nach Fall — über die unter Buchstabe i oder j“.
- **Wirkung & Begründung (AK-2):** Ursache sind Übersetzungs- und Redaktionsfehler der deutschen Fassung (`S`). Die Wirkung ist `W1`, kein materielles Loophole: (1), (2), (5) und (6) sind offenkundig und ohne Auslegungsspielraum; (3) fängt Art. 59 Abs. 1 Buchst. b selbst auf, weil er nur Unternehmen erfasst, „dem bzw. der es gemäß Artikel 60 gestattet ist“, und Art. 60 Abs. 6 den Marktbetreiber nennt; (4) löst die einheitliche Auslegung mit den übrigen Sprachfassungen und ErwG 75.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Alle Sprachfassungen sind gleichrangig (EuGH C-283/81 *CILFIT*, Rn. 18). Die deutsche Berichtigung R(04) hat diese Stellen nicht erfasst. Gleich gelagert: EU-BEF-233 (DORA) und EU-BEF-274 (PSD2).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Reiner Textbefund ohne eigenen Lean-Satz. Die Lean-Module verwenden die richtige Bedeutung (z. B. Konstruktor `marktbetreiber` und Eigeninitiative des Kunden in `reverseSolicitationZulaessigArt61`).

---

<a id="eu-bef-265"></a>
### EU-BEF-265 — Eintägige Stichtagslücke am 30. 12. 2024 für Marketingmitteilungen zu Alt-Token (DE/EN/FR „nach dem“/„after“/„après“)

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`)
- **Normstelle:** Art. 143 Abs. 2 Buchst. a i.V.m. Art. 149 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung vom 9. 1. 2024 inkl. VO (EU) 2023/2869 und der Berichtigungen ABl. L 2024/90275 vom 2. 5. 2024 und ABl. L 2024/90658 vom 30. 10. 2024 (`02023R1114-20240109`), Stand 11. 12. 2026
- **Klassifizierung:** `G` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/GeltungUndTokenKategorien.lean` (`theorem art143_abs2a_stichtagsluecke_20241230`)
- **Externe Belege:** EN- und FR-Fassung der VO (EU) 2023/1114, ELI `http://data.europa.eu/eli/reg/2023/1114/oj`: Art. 143 Abs. 2 Buchst. a `after 30 December 2024` / `après le 30 décembre 2024`.
- **Sachverhalt & Auslösefall (AK-3):** Die Verordnung gilt nach Art. 149 Abs. 2 ab dem 30. 12. 2024 („Diese Verordnung gilt ab 30. Dezember 2024“). Für vor diesem Tag zum Handel zugelassene Kryptowerte gelten nach Art. 143 Abs. 2 aber „nur die folgenden Anforderungen“, darunter: „Die Artikel 7 und 9 gelten für Marketingmitteilungen, die nach dem 30. Dezember 2024 veröffentlicht werden“. Eine am 30. 12. 2024 veröffentlichte Marketingmitteilung zu einem Alt-Token war daher von Art. 7 und 9 nicht erfasst (Lean: `20241230` → `false`, `20241231` → `true`).
- **Wirkung & Begründung (AK-2):** Ursache ist eine eintägige Stichtagskante (`G`), keine Sprachabweichung, weil DE, EN und FR übereinstimmen. Die Wirkung ist `W1`: Die Lücke betraf einen einzigen, abgelaufenen Tag und hat keine verbleibende Rechtsfolge (erledigte Norm).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eine Auffangregel in der MiCA fehlt; für den 30. 12. 2024 galt das allgemeine Lauterkeitsrecht (UGP-RL) weiter. Gleich gelagerte erledigte Stichtagskanten: EU-BEF-276 und EU-BEF-279. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Kante folgt aus dem Wortlaut „nach dem“ gegenüber „ab“. Das Modell rechnet mit Datumszahlen `JJJJMMTT`.

---

<a id="eu-bef-266"></a>
### EU-BEF-266 — Erledigter Verweisungsvorlauf auf DORA vor dem 17. 1. 2025 (ART-Emittenten ab 30. 6. 2024, CASP ab 30. 12. 2024)

- **Rechtsakt / CELEX:** Verordnung (EU) 2023/1114 (MiCA) (`02023R1114-20240109`) & DORA, VO (EU) 2022/2554 (`02022R2554-20221227`)
- **Normstelle:** Art. 34 Abs. 10–11, Art. 68 Abs. 7 und Art. 149 Abs. 2–3 MiCA vs. Art. 2 Abs. 1 Buchst. f und Art. 64 DORA
- **Fassung / Stand:** MiCA konsolidiert vom 9. 1. 2024 (`02023R1114-20240109`); DORA konsolidiert vom 27. 12. 2022 inkl. Berichtigung (`02022R2554-20221227`); Stand 11. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/MiCA/CaspMarktmissbrauchUndDora.lean` (`theorem art68_abs7_cross_act_dora_bruecke`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 34 Abs. 10 verlangt von ART-Emittenten Kontrollvorkehrungen „einschließlich wirksamer Kontroll- und Schutzvorkehrungen für das Management von IKT-Systemen gemäß der Verordnung (EU) 2022/2554“, Art. 68 Abs. 7 von CASP IKT-Systeme „gemäß den Anforderungen der Verordnung (EU) 2022/2554“. Titel III galt ab dem 30. 6. 2024 („Abweichend von Absatz 2 gelten die Titel III und IV ab 30. Juni 2024“), Titel V ab dem 30. 12. 2024, DORA aber erst nach Art. 64: „Sie gilt ab dem 17. Januar 2025“. DORA erfasst nach Art. 2 Abs. 1 Buchst. f zugelassene CASP „und Emittenten wertreferenzierter Token“. Lean: CASP am `20241230` und `20250116` im Vorlauf, am `20250117` nicht mehr; ART-Emittenten ab `20240630`.
- **Wirkung & Begründung (AK-2):** Ursache ist ein zeitlicher Bruch zwischen verweisendem und verwiesenem Rechtsakt (`K`). Die Wirkung ist `W1`: Seit dem 17. 1. 2025 gilt DORA; der Vorlauf ist erledigt und hat keine verbleibende Rechtsfolge.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eine Übergangsregel für den Verweis fehlt. Während des Vorlaufs ließ sich der Verweis nur als Bezug auf die bereits in Kraft getretenen, aber noch nicht geltenden DORA-Maßstäbe lesen; zudem durften CASP nach Art. 143 Abs. 3 und ART-Emittenten nach Art. 143 Abs. 4–5 im Übergang fortfahren. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Die Geltungsdaten stehen in Art. 149 MiCA und Art. 64 DORA. Das Modell ordnet MiCA-Akteure den DORA-Kategorien zu; ob nach Art. 16 Abs. 2 ausgenommene ART-Emittenten Art. 34 unterliegen, ist nicht modelliert.

---

<a id="eu-bef-267"></a>
### EU-BEF-267 — Deutsche Redaktionsfehler in Art. 27 Abs. 1 („Artikel 4“) und Art. 10 Abs. 9 („Absatz 12 Absatz 1“)

- **Rechtsakt / CELEX:** NIS-2-RL (`02022L2555-20221227`, `32022L2555`)
- **Normstelle:** Art. 10 Abs. 9 und Art. 27 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung 27. 12. 2022 (`02022L2555-20221227`) und Erstfassung ABl. L 333/80 (`32022L2555`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02022L2555-20221227.txt` (Art. 10 Abs. 9 und Art. 27 Abs. 1)
- **Externe Belege:** Englische Fassung RL (EU) 2022/2555 (Art. 10(9): *„Article 12(1)“*, Art. 27(1): *„in accordance with paragraph 4“*) und französische Fassung (Art. 10(9): *„l'article 12, paragraphe 1“*, Art. 27(1): *„conformément au paragraphe 4“*).
- **Sachverhalt & Auslösefall (AK-3):** Beide Fassungen (`32022L2555` und `02022L2555-20221227`) enthalten im Deutschen zwei offenkundige interne Verweis-Schreibfehler: Art. 27 Abs. 1 verweist für ENISA-Registermeldungen der zentralen Anlaufstellen auf „im Einklang mit Artikel 4“ (lex specialis!) statt auf **Absatz 4** (EN *»paragraph 4«* / FR *»paragraphe 4«*), und Art. 10 Abs. 9 benennt den gemäß „Absatz 12 Absatz 1“ benannten Koordinator statt **Artikel 12 Absatz 1** (EN *»Article 12(1)«* / FR *»l'article 12, paragraphe 1«*).
- **Wirkung & Begründung (AK-2):** Eindeutig erkennbare Redaktions-/Übersetzungsversehen ohne materielle Auswirkung (`S` | `W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 27 Abs. 4 betrifft exakt die Weiterleitung durch zentrale Anlaufstellen (Art. 4 regelt Sektorakte), und Art. 10 kennt keinen Absatz 12 (die Koordinator-Benennung steht in Art. 12 Abs. 1); durch Systematik sowie die englische und französische Fassung eindeutig geheilt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) unmittelbar aus dem lokalen Extrakt (vgl. Parallelfall `[`EU-BEF-270`](#eu-bef-270)`); ergänzend ist die Nachschlagezuordnung für Art. 27 Abs. 1 in `GeltungUndEinrichtungen.lean` (`art27_abs1_redaktionsfehler_de_vs_en_fr`) dokumentiert.

---

<a id="eu-bef-268"></a>
### EU-BEF-268 — Berichtigung R(04) zu Art. 33 Abs. 4 („wesentliche“ → „wichtige Einrichtungen“)

- **Rechtsakt / CELEX:** NIS-2-RL (`02022L2555-20221227`, `32022L2555`)
- **Normstelle:** Art. 33 Abs. 4 Einleitungssatz
- **Fassung / Stand:** ABl.-Erstfassung (`32022L2555`) vs. Konsolidierte Fassung 27. 12. 2022 inkl. deutscher Berichtigung (`02022L2555-20221227`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32022L2555.txt` (Art. 33 Abs. 4: „Durchsetzungsbefugnisse in Bezug auf wesentliche Einrichtungen“) und `sources/extracts/02022L2555-20221227.txt` (Art. 33 Abs. 4: „Durchsetzungsbefugnisse in Bezug auf wichtige Einrichtungen“).
- **Externe Belege:** Berichtigung der Richtlinie (EU) 2022/2555 (`32022L2555R(04)`, ABl. L vom 22. 12. 2023, S. 1, ELI `http://data.europa.eu/eli/dir/2022/2555/corrigendum/2023-12-22/oj`).
- **Sachverhalt & Auslösefall (AK-3):** In der Erstfassung ABl. L 333 (`32022L2555`) lautete Art. 33 Abs. 4 Einleitungssatz („Aufsichts- und Durchsetzungsmaßnahmen in Bezug auf wichtige Einrichtungen“) fälschlich „Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden bei der Wahrnehmung ihrer Durchsetzungsbefugnisse in Bezug auf wesentliche Einrichtungen mindestens dazu befugt sind,“. Die deutsche Berichtigung ABl. L vom 22. 12. 2023 (`32022L2555R(04)`) korrigierte dies rückwirkend ab Erlass auf „Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden bei der Wahrnehmung ihrer Durchsetzungsbefugnisse in Bezug auf wichtige Einrichtungen mindestens dazu befugt sind,“ (`02022L2555-20221227`).
- **Wirkung & Begründung (AK-2):** Amtlich rückwirkend bereinigtes Redaktionsversehen der Erstfassung (`S` | `W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Amtliche Berichtigung vom 22. 12. 2023 wirkt *ab initio*; Art. 33 Abs. 2 enthielt bereits in `32022L2555` zutreffend „wichtige Einrichtungen“.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Berichtigungsvergleich (`B2`) aus beiden lokalen Extrakten; `EuLawLean/NIS2/AufsichtUndSanktionen.lean` zitiert ausschließlich die berichtigte Fassung `02022L2555-20221227`.

---

<a id="eu-bef-269"></a>
### EU-BEF-269 — Veralteter Verweis auf aufgehobene Kfz-Rahmenrichtlinie 2007/46/EG — rechtlich umgeleitet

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

---

<a id="eu-bef-270"></a>
### EU-BEF-270 — Verweis auf nicht existierenden „Artikel 2 Absatz 5“ in der Anhangs-Entsprechungstabelle

- **Rechtsakt / CELEX:** Produkthaftungs-RL (`02024L2853-20241118`)
- **Normstelle:** Art. 21 UAbs. 2 i.V.m. Anhang
- **Fassung / Stand:** Konsolidierte Fassung vom 18. 11. 2024 (`02024L2853-20241118`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02024L2853-20241118.txt` (Art. 21 und Entsprechungstabelle im Anhang)
- **Sachverhalt & Auslösefall (AK-3):** Die Entsprechungstabelle im Anhang zur RL (EU) 2024/2853 ordnet für Altverweisungen auf die aufgehobene RL 85/374/EWG zweimal einen nicht existierenden Artikel 2 Absatz 5 („Artikel 2 Absatz 5 Buchstabe a“ bzw. „Artikel 2 Absatz 5 Buchstaben b und c“) zu. Tatsächlich endet Artikel 2 der RL (EU) 2024/2853 bereits nach Absatz 4 — der Inhalt (unberührte Vorschriften des Unionsrechts und nationalen Rechts) steht in Artikel 2 Absatz 4.
- **Wirkung & Begründung (AK-2):** Ursache ist ein offensichtliches Redaktions- und Nummerierungsversehen (`V`) bei der späten Einschubkürzung in den Entwurfsfassungen von Art. 2. Die Wirkung ist klar `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 2 Abs. 4 im verfügenden Text eindeutig gilt und sich die Entsprechungstabelle im Anhang erkennbar auf diese Vorschrift bezieht (in `GeltungUndFehler.lean` über `anhang_fehlverweis_art2_5` wörtlich dokumentiert).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Offensichtlicher Zählfehler in einer Hilfstabelle ohne normative Sperrwirkung gegen den klaren Text von Art. 2 Abs. 4 (der die Unberührtheit anderer Haftungs- und Unionsrechtsnormen unmittelbar anordnet).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Reiner Textbefund im Primärtext (`B2`); im Lean-Modell ist `Art. 2 Abs. 4` über alle Buchstaben `a–c` sauber abgebildet und der Fehlverweis im Anhang als wörtliches Zitat `anhang_fehlverweis_art2_5` belegt.

---

<a id="eu-bef-271"></a>
### EU-BEF-271 — Veralteter Verweis auf RL 85/374/EWG in Art. 43 Abs. 2 GPSR — ab 9. 12. 2026 durch Art. 21 RL (EU) 2024/2853 umgeleitet

- **Rechtsakt / CELEX:** Produktsicherheits-VO / GPSR (`02023R0988-20260529`) & Produkthaftungs-RL (`02024L2853-20241118`)
- **Normstelle:** Art. 43 Abs. 2 GPSR i.V.m. Art. 21 RL (EU) 2024/2853
- **Fassung / Stand:** GPSR konsolidiert 29. 5. 2026 (`02023R0988-20260529`) & Produkthaftungs-RL konsolidiert 18. 11. 2024 (`02024L2853-20241118`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/GPSR/RueckrufUndRechtsbehelfe.lean` (`theorem art43_abs2_pld_umleitung_beidseitig`)
- **Externe Belege:** Art. 21 Satz 3 RL (EU) 2024/2853 („Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der Entsprechungstabelle im Anhang zu lesen.“).
- **Sachverhalt & Auslösefall (AK-3):** Art. 43 Abs. 2 GPSR bestimmt weiterhin im Wortlaut: „Diese Verordnung lässt die Richtlinie 85/374/EWG des Rates ( 9 ) unberührt.“ Mit Ablauf des 8. 12. 2026 hebt Art. 21 RL (EU) 2024/2853 („Die Richtlinie 85/374/EWG wird mit Wirkung vom 9. Dezember 2026 aufgehoben.“) diese Altrichtlinie auf (`art43_abs2_pld_umleitung_beidseitig`).
- **Wirkung & Begründung (AK-2):** Klassischer statischer Altverweis infolge späterer Aufhebung (`V`), jedoch rechtlich vollständig neutralisiert (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 21 Satz 3 RL (EU) 2024/2853 ordnet ausdrücklich an, dass Bezugnahmen auf die aufgehobene Richtlinie 85/374/EWG als Bezugnahmen auf die neue Produkthaftungsrichtlinie (EU) 2024/2853 gelten; zudem gilt die Altrichtlinie nach Art. 21 Satz 2 für vor dem 9. 12. 2026 in Verkehr gebrachte Altprodukte fort.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art43_abs2_pld_umleitung_beidseitig` verifiziert exakt den Umschlag zwischen dem `8. 12. 2026` (`.rl85_374_alt`) und dem `9. 12. 2026` (`.rl2024_2853_neuUeberArt21Umleitung`).

---

<a id="eu-bef-272"></a>
### EU-BEF-272 — Verbindliche Amtsblatt-Berichtigung L 2023/90192 ersetzt „E-Mail-Adresse“ zehnmal durch „elekronische Adresse“

- **Rechtsakt / CELEX:** Produktsicherheits-VO / GPSR (`02023R0988-20260529`, `32023R0988`)
- **Normstelle:** Art. 9 Abs. 6, 11; Art. 11 Abs. 3; Art. 16 Abs. 3; Art. 19 Buchst. a–b; Art. 22 Abs. 9
- **Fassung / Stand:** ABl.-Erstfassung (`32023R0988`) vs. Konsolidierte Fassung 29. 5. 2026 inkl. Berichtigung L 2023/90192 (`02023R0988-20260529`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023R0988-20260529.txt` und `sources/extracts/32023R0988.txt` (Art. 9 Abs. 6, 11; Art. 11 Abs. 3; Art. 16 Abs. 3; Art. 19 Buchst. a–b; Art. 22 Abs. 9)
- **Externe Belege:** Berichtigung der Verordnung (EU) 2023/988, ABl. L 2023/90192 vom 19. 12. 2023 (ELI `http://data.europa.eu/eli/reg/2023/988/corrigendum/2023-12-19/oj`); englische Fassung *»electronic address«* (bewusst weiter als E-Mail).
- **Sachverhalt & Auslösefall (AK-3):** In der Erstfassung ABl. L 135 (`32023R0988`) enthielt Art. 9 Abs. 6 („ihre Postanschrift und ihre E-Mail-Adresse sowie, falls abweichend, die Postanschrift oder die E-Mail-Adresse der zentralen Anlaufstelle“) ebenso wie Art. 9 Abs. 11, Art. 11 Abs. 3, Art. 16 Abs. 3, Art. 19 Buchst. a–b und Art. 22 Abs. 9 Buchst. a–b noch die verengende Wendung „E-Mail-Adresse“ bzw. „E-Mail-Adressen“. Die verbindliche Amtsblatt-Berichtigung ABl. L 2023/90192 vom 19. 12. 2023 passte alle zehn Stellen an die englische (*»electronic address«*) und französische Fassung an, ersetzte den Ausdruck in Art. 9 Abs. 6 (2×), Art. 9 Abs. 11 (1×), Art. 11 Abs. 3 (2×), Art. 16 Abs. 3 (1×), Art. 19 Buchst. a–b (2×) und Art. 22 Abs. 9 Buchst. a–b (2×) jedoch durchgehend durch die verschriebene Wortform „elekronische Adresse“ (ohne „t“; zudem in Art. 9 Abs. 11 „Telefonnummern, elekronische Adresse“ im Singular und in Art. 16 Abs. 3 „einschließlich der Postanschrift und der elekronische Adresse“, vgl. `02023R0988-20260529`).
- **Wirkung & Begründung (AK-2):** Eindeutig erkennbares orthografisches und flexionsbezogenes Redaktionsversehen der verbindlichen Berichtigung (`S`) ohne inhaltliche Auswirkung auf den Rechtsnormgehalt (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Materiell ordnet die Berichtigung L 2023/90192 wirksam die technologieneutrale Pflicht zur Angabe einer elektronischen Kontaktadresse (*»electronic address«*, etwa E-Mail, Webformular oder vergleichbarer direkter elektronischer Kanal) statt einer ausschließlichen E-Mail-Pflicht an; der fehlende Buchstabe „t“ in allen zehn Stellen ist im Vergleich zu „elektronischem“/„elektronischen“ im übrigen Verordnungstext sowie EN/FR offensichtlich korrigierbar.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) unmittelbar gegen die beiden lokalen Extrakte; im Lean-Code (`EuLawLean/GPSR/AkteureUndMarktplaetze.lean`) wird in wörtlichen Zitaten exakt der verifizierte Text aus `02023R0988-20260529` zitiert und die Berichtigung ABl. L 2023/90192 explizit dokumentiert.

---

<a id="eu-bef-273"></a>
### EU-BEF-273 — Veraltete Verweise auf aufgehobene RL 95/46/EG, VO 45/2001, RL 2008/48/EG (inkl. Art. 18 Abs. 6) und RL 2002/21/EG — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 4 Nr. 41–42; Art. 18 Abs. 6; Art. 38 Abs. 3; Art. 61 Abs. 4; Art. 65 Abs. 3; Art. 94 Abs. 1
- **Fassung / Stand:** Konsolidierte Fassung 17. 1. 2025 (`02015L2366-20250117`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02015L2366-20250117.txt` (Art. 4 Nr. 41–42; Art. 18 Abs. 6; Art. 38 Abs. 3; Art. 61 Abs. 4; Art. 65 Abs. 3; Art. 94 Abs. 1)
- **Externe Belege:** Art. 94 Abs. 2 DSGVO (`02016R0679-20160504` — Umleitung von RL 95/46/EG); Art. 99 VO (EU) 2018/1725 (Umleitung von VO (EG) Nr. 45/2001); Art. 47 UAbs. 4 RL (EU) 2023/2225 (`02023L2225-20231030` — Umleitung von RL 2008/48/EG ab 20. 11. 2026); Art. 125 RL (EU) 2018/1972 (EECC — Umleitung von RL 2002/21/EG); Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Sachverhalt & Auslösefall (AK-3):** Die konsolidierte PSD2 (`02015L2366-20250117`) verweist unverändert auf zwischenzeitlich aufgehobene Basisrechtsakte: Art. 65 Abs. 3 und Art. 94 Abs. 1 Satz 2 („Die Unterrichtung natürlicher Personen über die Verarbeitung personenbezogener Daten sowie die Verarbeitung solcher personenbezogener Daten und jede andere Verarbeitung personenbezogener Daten für die Zwecke dieser Richtlinie erfolgt gemäß der Richtlinie 95/46/EG“) nennen noch die RL 95/46/EG und Art. 94 Abs. 1 zusätzlich die VO (EG) Nr. 45/2001; Art. 18 Abs. 6, Art. 38 Abs. 3 und Art. 61 Abs. 4 verweisen auf die Verbraucherkreditrichtlinie 2008/48/EG (aufgehoben mit Wirkung ab 20. 11. 2026 durch RL (EU) 2023/2225); Art. 4 Nr. 41–42 knüpfen an die Rahmenrichtlinie 2002/21/EG an.
- **Wirkung & Begründung (AK-2):** Statische Altverweise (`V`), die rechtlich ohne jede Schutzlücke vollständig auf die jeweils gültigen Nachfolgerechtsakte umgeleitet werden (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Jeder der vier Nachfolgeakte enthält eine ausdrückliche gesetzliche Gleichstellungs- bzw. Verweisumleitungsnorm: Art. 94 Abs. 2 DSGVO für RL 95/46/EG, Art. 99 VO (EU) 2018/1725 für VO (EG) Nr. 45/2001, Art. 47 UAbs. 4 RL (EU) 2023/2225 für RL 2008/48/EG (vgl. parallel `[`EU-BEF-285`](#eu-bef-285)`) und Art. 125 RL (EU) 2018/1972 für RL 2002/21/EG.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) aus dem konsolidierten PSD2-Extrakt; alle Verweise sind in den Header-Übersichten zu `GeltungUndZugang.lean` und `SicherheitUndDurchsetzung.lean` dokumentiert.

---

<a id="eu-bef-274"></a>
### EU-BEF-274 — Deutsche Amtsblatt-Redaktionsfehler in Art. 67 Abs. 3, Art. 89 Abs. 2, Art. 108 Buchst. d sowie vier Tippfehler (ABl. L 337, unverändert konsolidiert)

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 62 Abs. 4; Art. 65 Abs. 6; Art. 67 Abs. 3 Buchst. a; Art. 89 Abs. 2; Art. 103 Abs. 1; Art. 108 Buchst. d; Art. 112
- **Fassung / Stand:** Konsolidierte Fassung 17. 1. 2025 (`02015L2366-20250117`; deutsche Fassung ABl. L 337/35, unverändert konsolidiert), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02015L2366-20250117.txt` (Art. 62 Abs. 4; Art. 65 Abs. 6; Art. 67 Abs. 3 Buchst. a; Art. 89 Abs. 2; Art. 103 Abs. 1; Art. 108 Buchst. d; Art. 112 Fn.)
- **Externe Belege:** Englische und französische Fassung der RL (EU) 2015/2366 (ABl. L 337 vom 23. 12. 2015): Art. 67 Abs. 3 Buchst. a (EN *»account information service providers«* / FR *»prestataires de services d'information sur les comptes«*), Art. 89 Abs. 2 UAbs. 1 (EN *»Article 83(3)«* / FR *»l'article 83, paragraphe 3«*), Art. 108 Buchst. d (EN *»point (l) of Article 3«* / FR *»article 3, point l)«*); Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Fassung ABl. L 337 (unverändert in `02015L2366-20250117` übernommen) enthält drei substantivische bzw. Binnenverweis-Redaktionsfehler sowie vier offensichtliche Tippfehler: (1) Im Artikel 67 über *Kontoinformationsdienste* verpflichtet Art. 67 Abs. 3 Buchst. a den kontoführenden ZDL fälschlich, „mit Zahlungsauslösedienstleistern auf sichere Weise kommunizieren“ zu müssen (statt mit Kontoinformationsdienstleistern); (2) Art. 89 Abs. 2 UAbs. 1 verweist bei vom Zahlungsempfänger ausgelösten Aufträgen auf die „ordnungsgemäße Übermittlung des Zahlungsauftrags an den Zahlungsdienstleister des Zahlers gemäß Artikel 88 Absatz 3“ (Wiedererlangung bei fehlerhafter Kundenkennung) statt auf Art. 83 Abs. 3; (3) Art. 108 Buchst. d prüft „die Angemessenheit und die Auswirkungen der Schwellenwerte für die Zahlungsvorgänge nach Artikel 3 Nummer 1“ statt Art. 3 Buchst. l (Telekommunikationsdienste); und (4) enthält der Text doppelt bzw. verschrieben „festgelegt geregelt werden“ (Art. 62 Abs. 4), „im Sinne im Sinne des Artikels 2 Nummer 2“ (Art. 65 Abs. 6), „um deren Anwendung zu sicherzustellen“ (Art. 103 Abs. 1) und in Fußnote `*4` zu Art. 112 „Richtlinie 2003/36/EU“ statt `2013/36/EU`.
- **Wirkung & Begründung (AK-2):** Eindeutige Übersetzungs- und Redaktionsversehen bereits im Amtsblatt L 337 (`S`), die durch Systematik sowie die englische und französische Sprachfassung zweifelsfrei korrigierbar sind (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 67 regelt nach seiner Überschrift und Abs. 1–2 ausschließlich Kontoinformationsdienste; Art. 83 Abs. 3 ist im selben Titel die einzige Vorschrift über die Übermittlungsfrist bei vom Zahlungsempfänger ausgelösten Aufträgen; Art. 3 enthält überhaupt keine Ziffern, sondern Buchstaben, wobei allein Buchst. l Schwellenwerte von 50/300 EUR regelt; EN und FR weisen sämtliche Stellen einheitlich korrekt aus.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) unmittelbar aus `sources/extracts/02015L2366-20250117.txt`; im Lean-Code sind die bereinigten Verweisziele implementiert und alle sieben Textstellen im Modulheader sowie in den zitierten Kommentaren dokumentiert.

---

<a id="eu-bef-275"></a>
### EU-BEF-275 — Redaktionelle Auslassung von Art. 76 Abs. 4 und Art. 101 Abs. 2 UAbs. 2 in der Vorbehaltsliste des Art. 107 Abs. 1 — durch Richtlinientext selbst aufgefangen

- **Rechtsakt / CELEX:** PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 107 Abs. 1 i.V.m. Art. 76 Abs. 4 und Art. 101 Abs. 2 UAbs. 2
- **Fassung / Stand:** Konsolidierte Fassung 17. 1. 2025 (`02015L2366-20250117`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/PSD2/SicherheitUndDurchsetzung.lean` (`theorem art100_107_115_aufsicht_vollharmonisierung_und_stichtag`)
- **Externe Belege:** RL (EU) 2015/2366 Art. 107 Abs. 1 (Vollharmonisierung) sowie die dort nicht aufgezählten Öffnungsklauseln in Art. 76 Abs. 4 (günstigere Erstattungsrechte bei Nicht-Euro-Lastschriften) und Art. 101 Abs. 2 UAbs. 2 (vorteilhaftere Streitbeilegungsverfahren).
- **Sachverhalt & Auslösefall (AK-3):** Art. 107 Abs. 1 zählt in seinem „Unbeschadet“-Vorbehalt 13 nationale Regelungsoptionen abschließend auf und ordnet im Übrigen an: „dürfen die Mitgliedstaaten in den Bereichen, in denen diese Richtlinie harmonisierte Bestimmungen enthält, keine anderen als die in dieser Richtlinie festgelegten Bestimmungen beibehalten oder einführen.“ In dieser Vorbehaltsliste fehlen jedoch die beiden im operativen Text ausdrücklich vorgesehenen mitgliedstaatlichen Öffnungsklauseln aus **Art. 76 Abs. 4** („Für Lastschriften in anderen Währungen als dem Euro können die Mitgliedstaaten ihren Zahlungsdienstleistern vorschreiben, im Rahmen ihrer Lastschriftverfahren günstigere Erstattungsrechte anzubieten, sofern diese für den Zahler vorteilhafter sind.“) und **Art. 101 Abs. 2 UAbs. 2** (`art100_107_115_aufsicht_vollharmonisierung_und_stichtag`).
- **Wirkung & Begründung (AK-2):** Bloße redaktionelle Auslassung im „Unbeschadet“-Katalog (`K`), jedoch ohne materielle Regelungslücke (`W1`), da Art. 107 Abs. 1 ausdrücklich nur Bestimmungen verbietet, die nicht „in dieser Richtlinie festgelegt“ sind, und Art. 101 Abs. 2 UAbs. 2 Satz 2 selbst anordnet: „In diesem Fall gelten jene Vorschriften.“
- **Gegenregel- & EuGH-Prüfung (AK-4):** Sowohl Art. 76 Abs. 4 als auch Art. 101 Abs. 2 UAbs. 2 sind unmittelbar in der PSD2 selbst festgelegt (und die letztgenannte Norm enthält mit „In diesem Fall gelten jene Vorschriften.“ sogar eine explizite Vorrang-/Anwendungsanordnung); sie kollidieren daher nicht mit dem Verbot *anderer als der in dieser Richtlinie festgelegten Bestimmungen* nach Art. 107 Abs. 1 (lediglich die gesonderte Mitteilungspflicht des Art. 107 Abs. 2 knüpft formal an die Liste in Abs. 1 an).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `art100_107_115_aufsicht_vollharmonisierung_und_stichtag` verifiziert, dass sowohl die 13 in Art. 107 Abs. 1 gelisteten Öffnungsklauseln als auch die beiden redaktionell ausgelassenen Optionen in Art. 76 Abs. 4 und Art. 101 Abs. 2 UAbs. 2 rechtlich wirksam zulässig sind (`true`).

---

<a id="eu-bef-276"></a>
### EU-BEF-276 — Eintägige Stichtagskollision am 31. Juli 2026 zwischen Art. 21/Art. 22 („ab dem 31. Juli 2026“) und ErwG 44 („nach dem 31. Juli 2026“)

- **Rechtsakt / CELEX:** R2R-RL (`32024L1799`) & Warenkauf-RL (`02019L0771-20260731`)
- **Normstelle:** Art. 21 und Art. 22 Abs. 1 UAbs. 3 vs. ErwG 44 RL (EU) 2024/1799
- **Fassung / Stand:** ABl. L 2024/1799 (`32024L1799`) und konsolidierte WKRL ab 31. 7. 2026 (`02019L0771-20260731`), Stand 10. 12. 2026
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/Warenkauf/GeltungUndVertragsmaessigkeit.lean` (`theorem r2r_stichtag_divergenz_20260731`)
- **Externe Belege:** EuGH, Urteil vom 19. 11. 1998, Rs. C-162/97 (*Nilsson* u. a.), Rn. 54 (Erwägungsgründe haben keine eigene rechtliche Verbindlichkeit und können nicht als Rechtfertigung dafür dienen, von den Bestimmungen des betreffenden Rechtsakts abzuweichen). Ebenso über CELLAR gegengeprüft: EN („before 31 July 2026“ vs. „after 31 July 2026“) und FR («avant le 31 juillet 2026» vs. «après le 31 juillet 2026») weisen dieselbe interne Abweichung auf.
- **Sachverhalt & Auslösefall (AK-3):** Für alle durch Art. 16 RL (EU) 2024/1799 eingefügten R2R-Änderungen an der Warenkauf-RL (u. a. Art. 7 Abs. 1 Buchst. d, Art. 10 Abs. 2a/3/5a, Art. 13 Abs. 2a, Art. 14 Abs. 1 UAbs. 2–3) schließt Art. 21 RL (EU) 2024/1799 nur Verträge vor dem Stichtag aus („Artikel 16 dieser Richtlinie gilt nicht für Kaufverträge, die vor dem 31. Juli 2026 geschlossen wurden.“), und Art. 22 Abs. 1 UAbs. 3 ordnet an: „Die Mitgliedstaaten wenden diese Vorschriften ab dem 31. Juli 2026 an.“ Dagegen lautet ErwG 44 Satz 1 RL (EU) 2024/1799: „Die Änderung der Richtlinie (EU) 2019/771 sollte nur für Kaufverträge gelten, die nach dem 31. Juli 2026 geschlossen werden“. Exakt für einen am **31. Juli 2026** geschlossenen Kaufvertrag weichen Art. 21 (`true`) und ErwG 44 (`false`) um einen Tag voneinander ab (`r2r_stichtag_divergenz_20260731`).
- **Wirkung & Begründung (AK-2):** Es handelt sich um eine interne Normkollision zwischen verfügendem Artikel und Erwägungsgrund in allen geprüften Sprachfassungen (kein Sprachfassungsfehler `S`, sondern `K`). Die Wirkung ist klar **`W1`** (**kein materielles Loophole**), da verbindliches Übergangs- und Anwendungsrecht in Art. 21 und Art. 22 Abs. 1 UAbs. 3 dem unverbindlichen ErwG 44 zwingend vorgeht.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Eindeutiger Normvorrang des verfügenden Teils (Art. 21 i.V.m. Art. 22 Abs. 1 UAbs. 3; EuGH Rs. C-162/97 *Nilsson*, Rn. 54): Verträge vom 31. 7. 2026 unterfallen bereits der geänderten Fassung.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Theorem `r2r_stichtag_divergenz_20260731` beweist für `20260731` exakt `art21GiltFürVertragsdatum 20260731 = true` gegenüber `erwg44NachStichtag 20260731 = false` bei Kennzeichnung von `erwg44NachStichtag` als unverbindlich.

---

<a id="eu-bef-277"></a>
### EU-BEF-277 — Aufschlagsdeckel für abgehende Anrufe verweist auf Art. 9 Abs. 2 (Berechnungszeitraum) statt auf Art. 9 Abs. 1 (Obergrenze)

- **Rechtsakt / CELEX:** Roaming-VO (`32022R0612`)
- **Normstelle:** Art. 8 Abs. 1 UAbs. 1 Buchst. a i.V.m. Art. 9 Abs. 1–2
- **Fassung / Stand:** ABl. L 115 vom 13. 4. 2022, S. 1 (`32022R0612`; einzige maßgebliche DE-Fassung, keine Änderungsrechtsakte; konsolidierte Fassung 02022R0612-20220413 und Berichtigungen R(01)/R(02) nur DAN), Stand 11. 12. 2026; Geltung bis: 30. 6. 2032 (Art. 24 UAbs. 3)
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/Roaming/RlahUndDienstqualitaet.lean` (`theorem art8_aufschlaege_taktung_und_tarifwechsel`, `theorem art4_rlah_und_dienstqualitaet_4g_5g`)
- **Externe Belege:** EN Art. 8(1)(a) »shall not exceed the maximum wholesale charges provided for in Articles 9(2), 10(1) and 11(1), respectively«; FR »article 9, paragraphe 2, à l’article 10, paragraphe 1, et à l’article 11, paragraphe 1« (beide über CELLAR geprüft). Entstehung: Art. 6e Abs. 1 UAbs. 1 Buchst. a VO (EU) Nr. 531/2012 verwies auf »Artikel 7 Absatz 2«, wo bis zum 14. 6. 2017 die sinkenden Höchstbeträge standen (02012R0531-20160430). VO (EU) 2017/920 verlegte die Obergrenze in Art. 7 Abs. 1 und ließ den Verweis unverändert (02012R0531-20170615); die Neufassung übernahm ihn als Art. 9 Abs. 2.
- **Sachverhalt & Auslösefall (AK-3):** Nach Art. 8 Abs. 1 UAbs. 1 Buchst. a „darf die zulässigen Höchstbeträge für Vorleistungsentgelte gemäß Artikel 9 Absatz 2, Artikel 10 Absatz 1 beziehungsweise Artikel 11 Absatz 1 nicht überschreiten“. Art. 9 Abs. 2 nennt keinen Betrag, sondern regelt den Berechnungszeitraum: „Das durchschnittliche Vorleistungsentgelt gemäß Absatz 1 gilt zwischen zwei beliebigen Betreibern“. Die Obergrenze (0,022 EUR, ab 1. 1. 2025 0,019 EUR pro Minute) steht in Art. 9 Abs. 1. Auslösefall: Ein Aufschlag von 0,020 EUR pro Minute am 1. 1. 2025 lässt sich nur über den Rückverweis auf Abs. 1 als Verstoß einordnen (`.nein`); nach dem isolierten Wortlaut fehlt ein Betrag (`.offen`).
- **Wirkung & Begründung (AK-2):** Veralteter Binnenverweis (`V`). Die Wirkung ist `W1` (**kein materielles Loophole**): Art. 9 Abs. 2 verweist selbst auf das Entgelt „gemäß Absatz 1“, sodass der Höchstbetrag eindeutig bestimmbar bleibt. DE, EN und FR sind gleich.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Systematische Auslegung über den Rückverweis in Art. 9 Abs. 2; Anhang II führt Art. 6e Abs. 1 Buchst. a VO (EU) Nr. 531/2012 als Vorgänger von Art. 8 Abs. 1 Buchst. a. Eine EuGH-Entscheidung ist nicht ersichtlich und wegen der eindeutigen Auflösung nicht erforderlich.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `sprachAufschlagZulaessigArt8Abs1a` führt die Lesarten `LesartArt8VerweisArt9`: `.teleologischUeberRueckverweisArt9Abs1` (22/23 bzw. 19/20 Milli-EUR beidseitig bewiesen) und `.strengerWortlautOhneBetrag` (`.offen`).

---

<a id="eu-bef-278"></a>
### EU-BEF-278 — Veraltete Richtlinienverweise (Solvency I, MiFID I, RL 94/47/EG) — durch Nachfolgerechtsakte gesetzlich umgeleitet

- **Rechtsakt / CELEX:** Rom-I-VO (`02008R0593-20080724`)
- **Normstelle:** Art. 1 Abs. 2 Buchst. j, Art. 4 Abs. 1 Buchst. h, Art. 6 Abs. 4 Buchst. c und Art. 7 Abs. 2, 6
- **Fassung / Stand:** Konsolidierte Fassung vom 24. 7. 2008 (`02008R0593-20080724`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02008R0593-20080724.txt` (Art. 1 Abs. 2 Buchst. j, Art. 4 Abs. 1 Buchst. h, Art. 6 Abs. 4 Buchst. c, Art. 7 Abs. 2 und Abs. 6)
- **Externe Belege:** Art. 310 UAbs. 2 RL 2009/138/EG (Solvency II), ABl. L 335 vom 17. 12. 2009, S. 1, ELI `http://data.europa.eu/eli/dir/2009/138/oj` (Umleitung von Verweisungen auf RL 73/239/EWG, RL 88/357/EWG und RL 2002/83/EG); Art. 94 UAbs. 2 RL 2014/65/EU (MiFID II), ABl. L 173 vom 12. 6. 2014, S. 349, ELI `http://data.europa.eu/eli/dir/2014/65/oj` (Umleitung von RL 2004/39/EG); Art. 18 Abs. 2 RL 2008/122/EG (Timesharing), ABl. L 33 vom 3. 2. 2009, S. 10, ELI `http://data.europa.eu/eli/dir/2008/122/oj` (Umleitung von RL 94/47/EG); Art. 80 VO (EU) Nr. 1215/2012 (Brüssel Ia), ABl. L 351 vom 20. 12. 2012, S. 1 (Umleitung der Erwägungsgründe auf VO (EG) Nr. 44/2001).
- **Sachverhalt & Auslösefall (AK-3):** Die seit 2008 nicht neu konsolidierte Rom-I-VO verweist im geltenden Text auf zahlreiche inzwischen aufgehobene Unionsrechtsakte: (1) im Versicherungsrecht auf die Lebens- und Schadensversicherungsrichtlinien `2002/83/EG` (Art. 1 Abs. 2 Buchst. j, Art. 7 Abs. 6), `73/239/EWG` (Art. 7 Abs. 2) und `88/357/EWG` (Art. 7 Abs. 6); (2) bei multilateralen Finanzsystemen auf `2004/39/EG` (MiFID I, Art. 4 Abs. 1 Buchst. h); (3) bei Teilzeitnutzungsrechten auf `94/47/EG` (Art. 6 Abs. 4 Buchst. c); zudem verweisen die Erwägungsgründe 7, 17, 24 und 39 auf VO (EG) Nr. 44/2001 (Brüssel I). Der Verweis auf RL 90/314/EWG in Art. 6 Abs. 4 Buchst. b ist zusätzlich in der Sammel-Befundkarte [`EU-BEF-247`](#eu-bef-247) erfasst.
- **Wirkung & Begründung (AK-2):** Ursache sind überholte Fremdverweise (`V`). Die Wirkung ist eindeutig `W1` (**ausdrücklich kein materielles Loophole**), weil sämtliche genannten Aufhebungsakte ausdrückliche gesetzliche Entsprechungs- und Umleitungsnormen enthalten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Durch Solvency II (Art. 310 UAbs. 2), MiFID II (Art. 94 UAbs. 2), Timesharing-RL 2008/122/EG (Art. 18 Abs. 2) und Brüssel Ia (Art. 80) gelten alle Bezugnahmen kraft Unionsrechts als Bezugnahmen auf das geltende Nachfolgerecht; eine Schutz- oder Definitionslücke besteht nicht.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein textlicher Verweisbefund im Primärtext (`B2`); im Lean-Modell sind die Begriffe („Großrisiken“, „multilateralen Systemen“, „Teilzeitnutzungsrechte“) über abstrakte Tatbestandsmerkmale abgebildet, sodass Nachfolgedefinitionen nahtlos anschließen.

---

<a id="eu-bef-279"></a>
### EU-BEF-279 — Eintages-Divergenz der Erstfassung („nach dem“ vs. „ab dem 17. Dezember 2009“) durch Berichtigung ABl. L 309/87 behoben

- **Rechtsakt / CELEX:** Rom-I-VO (`02008R0593-20080724`, `32008R0593`)
- **Normstelle:** Art. 28 i.V.m. Art. 29 UAbs. 2
- **Fassung / Stand:** Erstfassung ABl. L 177/6 vom 4. 7. 2008 (`32008R0593`) im Vergleich zur konsolidierten Fassung inkl. Berichtigung ABl. L 309/87 (`02008R0593-20080724`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/RomI/GeltungUndRechtswahl.lean` (`theorem art28_erstfassung_vs_art29_eintagesluecke`, `theorem art28_art29_stichtagsgrenzen_und_berichtigung`)
- **Externe Belege:** Berichtigung der Verordnung (EG) Nr. 593/2008, ABl. L 309 vom 24. 11. 2009, S. 87 (C1), ELI `http://data.europa.eu/eli/reg/2008/593/corrigendum/2009-11-24/oj`; EuGH, Urteil vom 18. 10. 2016, *Nikiforidis*, Rs. C-135/15, ECLI:EU:C:2016:774, Tenor 1.
- **Sachverhalt & Auslösefall (AK-3):** In der Erstfassung vom 4. 7. 2008 (`32008R0593`) ordnete Art. 28 an: „Diese Verordnung wird auf Verträge angewandt, die nach dem 17. Dezember 2009 geschlossen werden“, während Art. 29 UAbs. 2 bestimmte: „Sie gilt ab 17. Dezember 2009“. Für exakt am 17. 12. 2009 geschlossene Verträge entstand dadurch eine eintägige Gesetzeslücke (`art28_erstfassung_vs_art29_eintagesluecke`). Die vor Geltungsbeginn veröffentlichte Berichtigung ABl. L 309/87 vom 24. 11. 2009 änderte Art. 28 in der konsolidierten Fassung (`02008R0593-20080724`) auf „ab dem 17. Dezember 2009“.
- **Wirkung & Begründung (AK-2):** Ursache ist ein redaktioneller Fassungs- und Berichtigungsfehler (`S`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil die Berichtigung noch rechtzeitig vor dem 17. 12. 2009 ergangen ist und der EuGH in *Nikiforidis* (Tenor 1) die berichtigte Fassung zugrunde legt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Noch vor Geltungsbeginn amtlich beseitigter Redaktionsfehler (`ABl. L 309/87`); der EuGH (*Nikiforidis*, Rs. C-135/15, Tenor 1) wendet Art. 28 ausdrücklich ab dem 17. Dezember 2009 an und klärt zudem, dass frühere Arbeitsverträge erst durch eine spätere wesentliche Vertragsänderung mit Neuabschluss ab dem 17. 12. 2009 erfasst werden.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell bindet alle geltenden Prüfungen fest an `02008R0593-20080724` (`≥ 20091217`), modelliert den historischen Wortlautvergleich zu `32008R0593` separat in `art28Erstfassung` (`art28_erstfassung_vs_art29_eintagesluecke`) und deckt auch den *Nikiforidis*-Neuabschluss (`neuabschlussDurchAenderungAbStichtag`) ab.

---

<a id="eu-bef-280"></a>
### EU-BEF-280 — VoP-Erstattungspflicht nach Art. 5c Abs. 8 SEPA-VO verdrängt die Haftungsfreistellung nach Art. 88 Abs. 2 und 5 PSD2 für Euro-Überweisungen ab 9. 10. 2025

- **Rechtsakt / CELEX:** SEPA-VO (`02012R0260-20240408`) & PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 5c Abs. 8 UAbs. 1–2 und Abs. 9 SEPA-VO vs. Art. 88 Abs. 1, 2 und 5 PSD2
- **Fassung / Stand:** SEPA-VO konsolidiert 8. 4. 2024 (`02012R0260-20240408`), PSD2 konsolidiert 17. 1. 2025 (`02015L2366-20250117`), Stand 10. 12. 2026; Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Klassifizierung:** `K` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/SEPA/EchtzeitueberweisungenUndVoP.lean` (`theorem psd2_art88_vs_sepa_vop_erstattung_art5cAbs8`, `theorem vop_haftung_und_erstattung_art5cAbs8`)
- **Sachverhalt & Auslösefall (AK-3):** Art. 88 Abs. 2 PSD2: „Ist der vom Zahlungsdienstnutzer angegebene Kundenidentifikator fehlerhaft, haftet der Zahlungsdienstleister nicht gemäß Artikel 89“; nach Abs. 5 haftet er „nur für die Ausführung von Zahlungsvorgängen in Übereinstimmung mit dem vom Zahlungsdienstnutzer angegebenen Kundenidentifikator“ — der Empfängername ist unbeachtlich. Art. 5c Abs. 8 SEPA-VO stellt die Haftungsfreistellung unter den Vorbehalt „sofern sie die Anforderungen des vorliegenden Artikels erfüllt haben“; bei kausalem VoP-Verstoß gilt: „so erstattet der Zahlungsdienstleister des Zahlers dem Zahler unverzüglich den überwiesenen Betrag zurück“. Auslösefall: Euro-Überweisung im Euroraum am 1. 12. 2025 auf eine vom Betrüger untergeschobene IBAN; die Zahler-Bank führt keine Empfängerüberprüfung durch.
- **Wirkung & Begründung (AK-2):** Normkollision (`K`) zwischen unverändertem PSD2-Text und späterer Spezialregel, durch den ausdrücklichen Vorbehalt in Art. 5c Abs. 8 UAbs. 1 aufgelöst (`W1`).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 5c Abs. 8 nimmt Art. 88 PSD2 ausdrücklich in Bezug; außerhalb des SEPA-Anwendungsbereichs (Nicht-Euro, One-Leg), vor den Stichtagen des Art. 5c Abs. 9 (Nicht-Euro-Mitgliedstaaten: 9. 7. 2027) und bei wirksamem Bündel-Opt-out (Art. 5c Abs. 6) bleibt es bei Art. 88 PSD2.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `pruefePsd2Art88UndSepaVopArt5cAbs8` wertet `EuLawLean.PSD2.bestimmeAusfuehrungsHaftungArt88_90` und `vopErstattungspflichtArt5cAbs8` (nach `vopPflichtBestehtArt5c`) parallel aus; das Brückentheorem zeigt Haftungsausschluss nach PSD2 bei gleichzeitiger SEPA-Erstattungspflicht (kausaler VoP-Verstoß ab 9. 10. 2025), Gleichlauf bei erfüllter VoP-Pflicht und keine SEPA-Pflicht am 8. 10. 2025. Den Vorrang trägt der Docstring, nicht eine eigene Modellausgabe; der Docstring von `kundenidentifikatorFehlerhaft` im PSD2-Modell verweist auf die Brücke.

---

<a id="eu-bef-281"></a>
### EU-BEF-281 — Veraltete Verweise der SEPA-VO auf RL 2007/64/EG, RL 2006/48/EG und RL 95/46/EG — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** SEPA-VO (`02012R0260-20240408`) i.V.m. PSD2 (`02015L2366-20250117`) und DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 1 Abs. 2 Buchst. e, Art. 2 Nr. 8, Art. 5 Abs. 2–3 und Art. 10 Abs. 4 SEPA-VO i.V.m. Art. 114 PSD2 und Art. 94 Abs. 2 DSGVO
- **Fassung / Stand:** SEPA-VO konsolidiert 8. 4. 2024 (`02012R0260-20240408`), PSD2 konsolidiert 17. 1. 2025 (`02015L2366-20250117`), DSGVO (`02016R0679-20160504`), Stand 10. 12. 2026; Prüftermin: Veröffentlichung von PSD3 und PSR im ABl.
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02012R0260-20240408.txt` (Art. 1 Abs. 2 Buchst. e, Art. 2 Nr. 8, Art. 5 Abs. 2–3, Art. 10 Abs. 4), `sources/extracts/02015L2366-20250117.txt` (Art. 114), `sources/extracts/02016R0679-20160504.txt` (Art. 94 Abs. 2)
- **Externe Belege:** Art. 163 UAbs. 2 RL 2013/36/EU (Umleitung der Verweise auf RL 2006/48/EG); Entsprechungstabelle Anhang II RL (EU) 2015/2366.
- **Sachverhalt & Auslösefall (AK-3):** Auch nach der Änderung durch VO (EU) 2024/886 nimmt die SEPA-VO „Finanztransfers gemäß der Definition in Artikel 4 Nummer 13 der Richtlinie 2007/64/EG“ aus, definiert den Zahlungsdienstleister über Art. 1 Abs. 1 und Art. 26 RL 2007/64/EG sowie Art. 2 RL 2006/48/EG, unterwirft die Datenelemente-Pflichten Anforderungen, die „den im nationalen Recht zur Umsetzung der Richtlinie 95/46/EG niedergelegten Verpflichtungen unterliegen“, und lässt die Behörden „gemäß Artikel 24 der Richtlinie 2007/64/EG“ kooperieren.
- **Wirkung & Begründung (AK-2):** Veraltete Verweise (`V`) ohne materielle Lücke (`W1`): Art. 114 PSD2 ordnet an „Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie“; Art. 94 Abs. 2 DSGVO leitet Verweise auf RL 95/46/EG auf die DSGVO um; Art. 163 RL 2013/36/EU leitet Verweise auf RL 2006/48/EG um.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Umleitungen sind ausdrücklich und vollständig; VO (EU) 2024/886 hat die Verweise trotz Novellierung nicht aktualisiert, ohne dass daraus eine Regelungslücke folgt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell zitiert die Altverweise wörtlich und bildet die Umleitung nur im Dateikopf ab; der Befund betrifft ausschließlich den Normtext.

---

<a id="eu-bef-282"></a>
### EU-BEF-282 — Deutsche Redaktionsfehler in Art. 2 Nr. 7 und Art. 5a Abs. 1, 3 („Zahlungvorgängen“, „erreichbar sind,“, „dem welchem Kalendertag“) — von der Berichtigung R(03) nicht erfasst

- **Rechtsakt / CELEX:** SEPA-VO (`02012R0260-20240408`, `32024R0886`)
- **Normstelle:** Art. 2 Nr. 7, Art. 5a Abs. 1 UAbs. 2 und Abs. 3 UAbs. 1
- **Fassung / Stand:** Konsolidierte Fassung 8. 4. 2024 Rev. 002.004 (`02012R0260-20240408`), Änderungs-VO (`32024R0886`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02012R0260-20240408.txt` (Art. 2 Nr. 7, Art. 5a Abs. 1, 3), `sources/extracts/32024R0886.txt` (Art. 1 Nr. 4)
- **Externe Belege:** EN Art. 5a Abs. 1 UAbs. 2 („… 24 hours a day and on any calendar day.“) und Abs. 3 UAbs. 1 („regardless of the hour or calendar day“) (02012R0260-20240408, Rev. 002.001).
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Nr. 7 spricht von „Durchführungsleitlinien für die Ausführung von Zahlungvorgängen in der Union“; Art. 5a Abs. 1 UAbs. 2 endet mit „auch an jedem Kalendertag rund um die Uhr für Echtzeitüberweisungen erreichbar sind,“ ohne Satzschluss; Art. 5a Abs. 3 UAbs. 1 lautet „und zwar unabhängig von der Uhrzeit oder dem welchem Kalendertag“.
- **Wirkung & Begründung (AK-2):** Redaktionelle Fehler der deutschen Fassung (`S`) ohne Bedeutungsänderung (`W1`); der Regelungsgehalt ist aus dem Zusammenhang und EN/FR eindeutig.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine Rechtsfolgendivergenz; die DE-Berichtigung ABl. L 2025/90579 betrifft nur Art. 5d Abs. 2 und lässt diese Fehler stehen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Modell übernimmt die Fehler wortgetreu in seine Zitate; keine Modellierungsentscheidung berührt.

---

<a id="eu-bef-283"></a>
### EU-BEF-283 — Berichtigung R(03) zu Art. 5d Abs. 2 UAbs. 1: DE-Erstfassung „müssen … nicht … überprüfen“ (Pflichtbefreiung) vs. berichtigtes Verbot transaktionsbasierter Sanktionsprüfung

- **Rechtsakt / CELEX:** SEPA-VO (`02012R0260-20240408`, `32024R0886`)
- **Normstelle:** Art. 5d Abs. 2 UAbs. 1 und Abs. 3 i.V.m. ErwG 25 VO (EU) 2024/886
- **Fassung / Stand:** Konsolidierte Fassung 8. 4. 2024 Rev. 002.004 (`02012R0260-20240408`) inkl. Berichtigung ABl. L 2025/90579 vom 7. 7. 2025; Erstfassung ABl. L 2024/886 (`32024R0886`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/SEPA/EchtzeitueberweisungenUndVoP.lean` (`theorem art5d_abs2_berichtigung_divergenz`, `theorem art5d_abs2_unberuehrtheitsklausel`)
- **Externe Belege:** Berichtigung CELEX 32024R0886R(03), ABl. L 2025/90579 vom 7. 7. 2025 (ELI http://data.europa.eu/eli/reg/2024/886/corrigendum/2025-07-07/oj); EN „shall not verify“, FR „ne vérifient pas“ (02012R0260-20240408, Rev. 002.001).
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche Erstfassung bestimmte, dass während der Ausführung einer Echtzeitüberweisung „müssen der beteiligte Zahlungsdienstleister des Zahlers und der beteiligte Zahlungsdienstleister des Zahlungsempfängers nicht zusätzlich zu den in Absatz 1 dieses Artikels genannten Überprüfungen überprüfen“ — wörtlich nur eine Pflichtbefreiung. Die berichtigte Fassung lautet: „überprüft der beteiligte Zahlungsdienstleister des Zahlers und der beteiligte Zahlungsdienstleister des Zahlungsempfängers zusätzlich zu den in Absatz 1 dieses Artikels genannten Überprüfungen nicht“ — ein Verbot. Auslösefall: Eine deutsche Bank führt ab dem 9. 1. 2025 zusätzlich ein transaktionsbezogenes Screening gegen gezielte finanzielle restriktive Maßnahmen durch; nach DE-Erstwortlaut zulässig, nach berichtigtem Wortlaut sowie EN/FR verboten.
- **Wirkung & Begründung (AK-2):** Berichtigungsabweichung (`S`), durch die Amtsblatt-Berichtigung mit Wirkung ex tunc beseitigt (`W1`, kein materielles Loophole); ErwG 25 („keine transaktionsbasierte Überprüfung mehr vornehmen“) trug die Verbotslesart bereits vor der Berichtigung.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Die Unberührtheitsklausel des Art. 5d Abs. 2 UAbs. 2 lässt Prüfungen nach sonstigen Art.-215-Maßnahmen, Nicht-Art.-215-Maßnahmen und Geldwäscherecht unberührt. Bei Verstößen gegen Art. 5d gilt das harmonisierte Sanktionsminimum des Art. 11 Abs. 1b. Einheitliche Auslegung nach EN/FR auch für den Zeitraum 9. 1. bis 6. 7. 2025.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `LesartArt5dAbs2` bildet den vor der ex-tunc-Berichtigung veröffentlichten DE-Wortlaut als historische Lesart (`historischUnberichtigtDe2024`) ab; er war nie geltendes Recht in abweichendem Sinn, sondern ein Transparenzrisiko bis zur Berichtigung.

---

<a id="eu-bef-284"></a>
### EU-BEF-284 — Veraltete Richtlinienverweise der UGP-RL (2002/65, 1999/44, 97/7, 90/314, 95/46) — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** UGP-RL (`02005L0029-20260927`), Verbraucherrechte-RL (`02011L0083-20260927`), Warenkauf-RL (`02019L0771-20260731`), Pauschalreise-RL (`32015L2302`) & DSGVO (`02016R0679-20160504`)
- **Normstelle:** UGP Art. 3 Abs. 9, Art. 6 Abs. 1 Buchst. g, Anhang I Nr. 26, 29, Anhang II; VRRL Art. 31; WKRL Art. 23; PRRL Art. 29; DSGVO Art. 94 Abs. 2
- **Fassung / Stand:** UGP (`02005L0029-20260927`), VRRL (`02011L0083-20260927`), WKRL (`02019L0771-20260731`), PRRL (`32015L2302`) & DSGVO (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02005L0029-20260927.txt` (UGP Art. 3 Abs. 9, Art. 6 Abs. 1 Buchst. g, Anhang I Nr. 26 und 29, Anhang II), `sources/extracts/02011L0083-20260927.txt` (Art. 31 VRRL), `sources/extracts/02019L0771-20260731.txt` (Art. 23 WKRL), `sources/extracts/32015L2302.txt` (Art. 29 PRRL), `sources/extracts/02016R0679-20160504.txt` (Art. 94 Abs. 2 DSGVO)
- **Externe Belege:** Art. 3 RL (EU) 2023/2673 vom 22. 11. 2023, ELI `http://data.europa.eu/eli/dir/2023/2673/oj` (Überleitung von RL 2002/65/EG auf RL 2011/83/EU); vgl. zu denselben Überleitungsketten auch [EU-BEF-230](#eu-bef-230), [EU-BEF-247](#eu-bef-247) und [EU-BEF-285](#eu-bef-285).
- **Sachverhalt & Auslösefall (AK-3):** Die konsolidierte UGP-Richtlinie (`02005L0029-20260927`) enthält fünf geprüfte Verweise auf inzwischen aufgehobene Unionsrichtlinien: (1) **Art. 3 Abs. 9** (und Anhang II) verweist auf „„Finanzdienstleistungen“ im Sinne der Richtlinie 2002/65/EG“; (2) **Art. 6 Abs. 1 Buchst. g** verweist auf „Rechte des Verbrauchers einschließlich des Rechts auf Ersatzlieferung oder Erstattung gemäß der Richtlinie 1999/44/EG“; (3) **Anhang I Nr. 26 Satz 2, Nr. 29** (und Anhang II) verweisen auf Art. 10 bzw. „Artikel 7 Absatz 3 der Richtlinie 97/7/EG“; (4) **Anhang II** verweist auf „Artikel 3 der Richtlinie 90/314/EWG“; (5) **Anhang I Nr. 26** verweist auf „der Richtlinien 95/46/EG ( 12 ) und 2002/58/EG“.
- **Wirkung & Begründung (AK-2):** Ursache sind statische Altverweise nach sektoraler Rechtsbereinigung (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil sämtliche fünf Nachfolgerechtsakte ausdrückliche gesetzliche Umleitungsnormen enthalten.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Alle fünf Verweise werden lückenlos umgeleitet durch: (1) Art. 3 RL (EU) 2023/2673 (RL 2002/65/EG → RL 2011/83/EU), (2) **Art. 23 RL (EU) 2019/771** (RL 1999/44/EG → WKRL ab 1. 1. 2022), (3) **Art. 31 RL 2011/83/EU** (RL 97/7/EG → VRRL ab 13. 6. 2014), (4) **Art. 29 RL (EU) 2015/2302** (RL 90/314/EWG → PRRL), und (5) **Art. 94 Abs. 2 DSGVO** (RL 95/46/EG → DSGVO ab 25. 5. 2018).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) für die fünf einzeln geprüften UGP-Verweise; übrige historische Verweise in Anhang II der UGP-RL (etwa 89/552/EWG, 94/47/EG, 98/7/EG, 2001/107/EG, 2002/92/EG, 2002/83/EG, 2004/39/EG, 92/49/EWG, 2003/71/EG) werden erst aufgenommen, wenn auch die jeweiligen Nachfolgerechtsakte lokal vorliegen und geprüft sind.

---

<a id="eu-bef-285"></a>
### EU-BEF-285 — Veralteter Verweis auf aufgehobene Datenschutz-RL 95/46/EG — durch Art. 94 Abs. 2 DSGVO aufgefangen

- **Rechtsakt / CELEX:** Umweltinformations-RL / Rom-II-VO / DSGVO (`32003L0004`, `32007R0864`, `02016R0679-20160504`)
- **Normstelle:** RL 2003/4 Art. 4 Abs. 2 UAbs. 3 i.V.m. Buchst. f; Rom II Art. 30 Abs. 2; DSGVO Art. 94 Abs. 2
- **Fassung / Stand:** ABl. L 41 vom 14. 2. 2003 (`32003L0004`) & Rom II ABl. L 199 vom 31. 7. 2007 (`32007R0864`) i.V.m. DSGVO (`02016R0679-20160504`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32003L0004.txt` (Art. 4 Abs. 2 UAbs. 3); `sources/extracts/32007R0864.txt` (Art. 30 Abs. 2); `sources/extracts/02016R0679-20160504.txt` (Art. 94 Abs. 2)
- **Sachverhalt & Auslösefall (AK-3):** Für den Schutz personenbezogener Daten als Ablehnungsgrund bei Umweltinformationsanträgen verweist Art. 4 Abs. 2 UAbs. 3 RL 2003/4/EG weiterhin auf die seit dem 25. 5. 2018 aufgehobene Datenschutzrichtlinie `95/46/EG`; ebenso nimmt die Revisionsklausel des Art. 30 Abs. 2 Rom-II-VO im unveränderten Amtsblatttext noch auf „Richtlinie 95/46/EG“ Bezug.
- **Wirkung & Begründung (AK-2):** Ursache ist ein veralteter Richtlinienverweis (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 94 Abs. 2 DSGVO ausdrücklich anordnet: „Verweise auf die aufgehobene Richtlinie gelten als Verweise auf die vorliegende Verordnung.“
- **Gegenregel- & EuGH-Prüfung (AK-4):** Durch die gesetzliche Umleitungsregel in Art. 94 Abs. 2 DSGVO (`02016R0679-20160504`) greift nahtlos das geltende Datenschutzrecht (inkl. Art. 86 DSGVO für den Ausgleich mit dem amtlichen Zugang zu Dokumenten); ein materieller Schutzverlust tritt nicht ein.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein redaktioneller Verweisbefund im Primärtext (`B2`); im Lean-Modell wird der Ablehnungsgrund `personenbezogeneDaten` unabhängig vom Verweis auf die alte Richtlinie geprüft.

---

<a id="eu-bef-286"></a>
### EU-BEF-286 — Statische Altverweise in Anhang I auf aufgehobene Rechtsakte (Nr. 1, 5, 11, 18, 19, 42, 44 u. a.) — umgeleitet bzw. erledigt

- **Rechtsakt / CELEX:** Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Anhang I Nr. (1), (5), (11), (18), (19), (42), (44)
- **Fassung / Stand:** Konsolidierte Fassung ab 2. 8. 2026 (`02020L1828-20260802`), Stand 11. 12. 2026; Geltung bis: 20. 9. 2028 (Nr. (44)) bzw. 30. 6. 2032 (Nr. (42), Art. 24 UAbs. 3 VO (EU) 2022/612); Prüftermin: 30. 6. 2027 (Zwischenbericht nach Art. 21 Abs. 2 VO (EU) 2022/612)
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02020L1828-20260802.txt` (Anhang I Nr. (1), (5), (11), (18), (19), (42) und (44))
- **Externe Belege:** RL (EU) 2020/1828 (ELI `http://data.europa.eu/eli/dir/2020/1828/oj`); Umleitungsnormen der Nachfolgeakte: PLD RL (EU) 2024/2853 Art. 21 UAbs. 2 (ab 9. 12. 2026 für Nr. (1) RL 85/374/EWG), WKRL RL (EU) 2019/771 Art. 23 (für Nr. (5) RL 1999/44/EG), RL (EU) 2023/2673 Art. 3 (für Nr. (11) RL 2002/65/EG auf VRRL 2011/83/EU), Bahn-VO (EU) 2021/782 **Art. 40 UAbs. 2** (für Nr. (18) VO (EG) Nr. 1371/2007), CCD2 RL (EU) 2023/2225 Art. 47 UAbs. 4 (ab 20. 11. 2026 für Nr. (19) RL 2008/48/EG), Roaming-VO (EU) 2022/612 **Art. 23 UAbs. 2** (ab 1. 7. 2022 für Nr. (42) VO (EU) Nr. 531/2012; CELEX 32022R0612, Geltung bis 30. 6. 2032 nach Art. 24 UAbs. 3); für Nr. (44): Aufhebung der ODR-VO (EU) Nr. 524/2013 durch VO (EU) 2024/3228 Art. 1 (ohne Umleitung, gegenstandslos) sowie formelle Streichung ab 20. 9. 2028 durch Art. 4 i.V.m. Art. 5 Abs. 1 UAbs. 2 RL (EU) 2025/2647.
- **Sachverhalt & Auslösefall (AK-3):** Anhang I der konsolidierten Fassung `02020L1828-20260802` führt — u. a. neben den noch nicht einzeln geprüften Nr. (9), (24), (25), (30), (31) und (40) — sieben aufgehobene oder in Ablösung befindliche Rechtsakte statisch fort: (1) Nr. `(1)` RL 85/374/EWG, (2) Nr. `(5)` RL 1999/44/EG, (3) Nr. `(11)` RL 2002/65/EG, (4) Nr. `(18)` VO (EG) Nr. 1371/2007, (5) Nr. `(19)` RL 2008/48/EG, (6) Nr. `(42)` VO (EU) Nr. 531/2012 (Roaming, aufgehoben durch Art. 23 UAbs. 1 VO (EU) 2022/612) und (7) Nr. `(44)` VO (EU) Nr. 524/2013 (ODR-VO).
- **Wirkung & Begründung (AK-2):** Ursache sind fehlende unmittelbare Anhang-I-Textbereinigungen bei sektoralen Neufassungen (`V`). Die Wirkung ist `W1` (**kein materielles Loophole**), weil sämtliche sechs materiell fortgeführten Regelungsbereiche gesetzliche Verweisumleitungen im Nachfolgerecht besitzen und die ODR-Plattform vollständig abgeschafft ist (Nr. `(44)` wird am 20. 9. 2028 auch formal gestrichen).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Vollständige gesetzliche Überleitung durch PLD Art. 21 UAbs. 2 (ab 9. 12. 2026; Altprodukte bleiben unter Nr. (1)), WKRL Art. 23, RL (EU) 2023/2673 Art. 3, Bahn-VO Art. 40 UAbs. 2, CCD2 Art. 47 UAbs. 4 (ab 20. 11. 2026; Altverträge bleiben nach UAbs. 2 unter RL 2008/48/EG) und Art. 23 UAbs. 2 VO (EU) 2022/612 (nahtlos ab 1. 7. 2022; bis 30. 6. 2022 stand die VO (EU) Nr. 531/2012 selbst in Nr. (42), und die Verbandsklagen-RL gilt ohnehin erst für ab 25. 6. 2023 erhobene Klagen). Läuft die VO (EU) 2022/612 am 30. 6. 2032 ohne Nachfolgeregelung aus, wird Nr. (42) gegenstandslos. Nr. `(44)` ist durch VO (EU) 2024/3228 Art. 1 materiell gegenstandslos und wird zum 20. 9. 2028 nach Art. 4 RL (EU) 2025/2647 aufgehoben.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) für die sieben überprüften Anhang-I-Positionen; die zeitliche Übergangsabbildung samt Stichtagsgrenzen ist zusätzlich in `EuLawLean/Verbandsklagen/GeltungUndEinrichtungen.lean` (`anhangIStatusFormalisiert`) formalisiert. Nr. (42) ist außerdem in `EuLawLean/Roaming/TransparenzNotrufUndBruecken.lean` (`roamingAnhangIStatusVerbandsklagen`, Satz `bruecke_verbandsklagen_anhangI_nr42_umleitung`) einschließlich des vorgeschalteten Anwendungsbeginns der Verbandsklagen-RL live an die Verbandsklagen-Module gekoppelt. Weitere historische Positionen wie Nr. (9), (24), (25), (30), (31) und (40) bleiben gesonderter Prüfung vorbehalten.

---

<a id="eu-bef-287"></a>
### EU-BEF-287 — Deutscher Verweisungs- und Textfehler in Art. 2 Abs. 2 („gemäß Artikel 1“ statt „Absatz 1“ / „in Anhang I in Bezug genommenen“)

- **Rechtsakt / CELEX:** Verbandsklagen-RL (`02020L1828-20260802`)
- **Normstelle:** Art. 2 Abs. 2
- **Fassung / Stand:** Konsolidierte Fassung ab 2. 8. 2026 (`02020L1828-20260802`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02020L1828-20260802.txt` (Art. 2 Abs. 2)
- **Externe Belege:** Englische und französische Fassung der RL (EU) 2020/1828 (`32020L1828`, ELI `http://data.europa.eu/eli/dir/2020/1828/oj`): Art. 2 Abs. 2 EN (*„for infringements referred to in paragraph 1“* und *„rules of Union or national law“*) sowie FR (*„d’infractions visées au paragraphe 1“*, jeweils ohne die deutsche Einschränkung *„in Anhang I in Bezug genommenen“*).
- **Sachverhalt & Auslösefall (AK-3):** Art. 2 Abs. 2 DE lautet wörtlich: „Diese Richtlinie berührt nicht die in Anhang I in Bezug genommenen Vorschriften des Unionsrechts oder des nationalen Rechts, mit denen den Verbrauchern für Verstöße gemäß Artikel 1 vertragliche und außervertragliche Abhilfe zur Verfügung gestellt wird.“ Die deutsche Fassung enthält gleich zwei Abweichungen gegenüber EN und FR: (1) Sie verweist auf „Artikel 1“ statt zutreffend auf *Absatz 1* des Art. 2 (wie Art. 2 Abs. 1 Satz 1 Verstöße gegen Anhang I bezeichnet, EN *„paragraph 1“*, FR *„paragraphe 1“*), und (2) sie verengt den Schutz auf *„die in Anhang I in Bezug genommenen“* Vorschriften, obwohl Anhang I zahlreiche nationale und allgemeine vertragliche Abhilfenormen nicht selbst nennt (EN/FR allgemein *rules of Union or national law* / *dispositions du droit de l’Union ou du droit national*).
- **Wirkung & Begründung (AK-2):** Ursache ist ein doppelter Übersetzungsfehler allein in der deutschen Sprachfassung (`S`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), da Art. 2 Abs. 2 bloße Unberührtheitsklausel ohne eigenständige Anspruchshürde ist und bei einheitlicher Unionsrechtsauslegung anhand von EN/FR sowie Art. 9 Abs. 9 (Unberührtheit sonstiger Abhilfe) keine Auswirkung entfaltet.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach ständiger EuGH-Rechtsprechung zur einheitlichen Auslegung divergierender Amtssprachen (z. B. *Rockfon*, Rs. C-449/93, Rn. 28) sowie angesichts von Art. 2 Abs. 1, Art. 9 Abs. 9 und ErwG 15/42 ist Art. 2 Abs. 2 unionsweit als umfassende Unberührtheitsklausel für nationale und unionsrechtliche Abhilferechte bei Verstößen nach Art. 2 Abs. 1 auszulegen.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter deutscher Sprachbefund (`B2`) direkt aus `02020L1828-20260802.txt`; das Lean-Modell stellt in `GeltungUndEinrichtungen.lean` (`art2_2`) ausdrücklich die Korrektur gegenüber EN/FR dar.

---

<a id="eu-bef-288"></a>
### EU-BEF-288 — Dreifache Änderungsbefehls-Kollision („Nummer (68)“ in DSA, Data Act, AI Act & „(69)“ in R2R/CRA) in Anhang I

- **Rechtsakt / CELEX:** Verbandsklagen-RL (`02020L1828-20260802`) i.V.m. DSA (`32022R2065`), Data Act (`02023R2854-20231222`), AI Act (`02024R1689-20260727`), Recht auf Reparatur (`32024L1799`) & CRA (`02024R2847-20241120`)
- **Normstelle:** Anhang I Nr. (67)–(72); DSA Art. 90; Data Act Art. 48; AI Act Art. 110; RL (EU) 2024/1799 Art. 17; CRA Art. 67
- **Fassung / Stand:** RL (EU) 2020/1828 (`02020L1828-20260802`) nebst Änderungsakten, Stand 10. 12. 2026 (Prüftermine: 11. 12. 2027 CRA-Aufnahme und 20. 9. 2028 ODR-Streichung)
- **Klassifizierung:** `K` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02020L1828-20260802.txt` (Anhang I Nr. (67)–(70) inkl. doppelter `(68)`), `sources/extracts/32022R2065.txt` (Art. 90 DSA), `sources/extracts/02023R2854-20231222.txt` (Art. 48 Data Act), `sources/extracts/02024R1689-20260727.txt` (Art. 110 AI Act), `sources/extracts/32024L1799.txt` (Art. 17 RL (EU) 2024/1799), `sources/extracts/02024R2847-20241120.txt` (Art. 67 CRA)
- **Externe Belege:** RL (EU) 2020/1828 (ELI `http://data.europa.eu/eli/dir/2020/1828/oj`); CRA-Erstfassung (`32024R2847`, Art. 67 ordnete ursprünglich `(69)` an, später berichtigt auf `(72)`); RL (EU) 2025/2647 Art. 4 (Streichung Nr. (44) ab 20. 9. 2028).
- **Sachverhalt & Auslösefall (AK-3):** Fünf aufeinanderfolgende EU-Digitalrechtsakte ordnen jeweils ohne Abstimmung identische Endnummern zur Anfügung an Anhang I RL (EU) 2020/1828 an: Nach DMA Art. 52 (`(67)`) verlangen **Art. 90 DSA** `(68)`, **Art. 48 Data Act** `68.` und **Art. 110 AI Act** erneut `68.`; danach ordnen sowohl **Art. 17 RL (EU) 2024/1799 (R2R)** `69.` als auch die **CRA-Erstfassung Art. 67** `(69)` an (erst durch konsolidierten CRA auf `(72)` korrigiert). In der amtlichen Konsolidierung `02020L1828-20260802` steht die Nummer `(68)` weiterhin **doppelt** (für DSA und für den AI Act), während Data Act (`(69)`) und R2R (`(70)`) vom Amt für Veröffentlichungen stillschweigend neu nummeriert wurden.
- **Wirkung & Begründung (AK-2):** Ursache ist eine rein redaktionelle Nummern- und Konsolidierungskollision paralleler Gesetzgebungsverfahren (`K`, kein Verweis auf aufgehobenes Recht). Die Wirkung ist `W1`, weil sämtliche in Bezug genommenen materiellen Rechtsakte gleichwohl wirksam von Anhang I erfasst sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Redaktionelle Verweisungs- und Publikationskollision ohne Verlust des materiellen Schutzumfangs (alle fünf Akte werden eindeutig über die im Anhang abgedruckten Verordnungs-/Richtlinienbezeichnungen identifiziert). Relevante künftige Prüftermine im Anhang-I-Register sind **11. 12. 2027** (Wirksamwerden der CRA-Aufnahme als Nr. `(72)` gemäß Art. 65, Art. 67 und Art. 71 Abs. 2 CRA) sowie **20. 9. 2028** (Streichung von Nr. `(44)` nach Art. 4 RL (EU) 2025/2647).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Befund (`B2`) unmittelbar aus den sechs lokalen Primärextrakten; die zugehörige Zeitachsen- und Nichtinjektivitäts-Tabelle ist zusätzlich in `EuLawLean/Verbandsklagen/GeltungUndEinrichtungen.lean` (`anhangI_doppelnummer68_dsa_und_aiAct`) dokumentiert.

---

<a id="eu-bef-289"></a>
### EU-BEF-289 — Unberichtigt gebliebener „Buchstabe b“-Verweis in Anhang I trotz Berichtigung ABl. L 90798/2026 in Art. 10 Abs. 5 Buchst. d

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (EU) 2023/2225 (`02023L2225-20231030`)
- **Normstelle:** Art. 10 Abs. 5 Buchst. d i.V.m. Anhang I
- **Fassung / Stand:** Konsolidierte Fassung inkl. Berichtigung ABl. L 90798 vom 22. 9. 2026 (`02023L2225-20231030`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023L2225-20231030.txt` (Art. 10 Abs. 5 Buchst. d und Anhang I „Zusätzliche Informationen zum Kreditvertrag“ Nr. 1)
- **Externe Belege:** Berichtigung ABl. L 90798 vom 22. 9. 2026 zu RL (EU) 2023/2225 (berichtigte Art. 2 Abs. 7, Art. 3 Nr. 20 Buchst. a und Art. 10 Abs. 5 Buchst. d von „Buchstabe b“ auf „Buchstabe c“; in der englischen Fassung des Anhangs I verblieb derselbe „point (b)“-Restverweis).
- **Sachverhalt & Auslösefall (AK-3):** Die Berichtigung ABl. L 90798 vom 22. 9. 2026 korrigierte in Art. 10 Abs. 5 Buchst. d den Verweis zur Annahme bei unterschiedlichen Inanspruchnahme-Mechanismen zutreffend auf „Anhang III Teil II Buchstabe c“ („die Annahme nach Anhang III Teil II Buchstabe c zugrunde legt“). Im zugehörigen Standardformular in **Anhang I** („Zusätzliche Informationen zum Kreditvertrag“, Nr. 1 „Bedingungen für die Inanspruchnahme“) verblieb jedoch auch nach der Berichtigung unverändert der Text „und der Kreditgeber die Annahme nach Anhang III Teil II Buchstabe b zugrunde legt“.
- **Wirkung & Begründung (AK-2):** Ursache ist eine unvollständige redaktionelle Nachziehung einer förmlichen Berichtigung (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil der berichtigte verbindliche Art. 10 Abs. 5 Buchst. d eindeutig auf Teil II Buchstabe c verweist und Anhang I lediglich das hierauf bezogene Informationsformular wiedergibt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Aus dem unmittelbaren Normzusammenhang zwischen Art. 10 Abs. 2 („Europäische Standardinformationen für Verbraucherkredite“ in Anhang I), dem berichtigten Art. 10 Abs. 5 Buchst. d (Buchstabe c) und Anhang III Teil II ergibt sich zweifelsfrei die maßgebliche Annahme in Teil II Buchstabe c.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Quellentextbelegter Redaktions- und Berichtigungsbefund (`B2`) aus dem amtlichen konsolidierten Extrakt `02023L2225-20231030.txt`.

---

<a id="eu-bef-290"></a>
### EU-BEF-290 — Veraltete Verweise auf aufgehobene RL 2002/65/EG in Art. 10 Abs. 7, Art. 11 Abs. 6 und Art. 26 Abs. 7 — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** Verbraucherkredit-RL (`02023L2225-20231030`) & Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** CCD2 Art. 10 Abs. 7, Art. 11 Abs. 6 und Art. 26 Abs. 7 i.V.m. VRRL Art. 16b Abs. 6
- **Fassung / Stand:** CCD2 konsolidiert 30. 10. 2023 (`02023L2225-20231030`) & VRRL konsolidiert 27. 9. 2026 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02023L2225-20231030.txt` (Art. 10 Abs. 7, Art. 11 Abs. 6 und Art. 26 Abs. 7 CCD2), `sources/extracts/02011L0083-20260927.txt` (Art. 16b Abs. 6 VRRL)
- **Externe Belege:** Art. 3 RL (EU) 2023/2673 vom 22. 11. 2023, ABl. L 2023/2673 vom 28. 11. 2023, ELI `http://data.europa.eu/eli/dir/2023/2673/oj` (Aufhebung der RL 2002/65/EG mit Wirkung ab 19. 6. 2026 und Überleitung von Verweisen auf RL 2011/83/EU); vgl. entsprechend [EU-BEF-230](#eu-bef-230).
- **Sachverhalt & Auslösefall (AK-3):** Die CCD2 verweist in mindestens drei Vorschriften weiter ausdrücklich auf die zum 19. 6. 2026 aufgehobene Finanzdienstleistungs-Fernabsatzrichtlinie 2002/65/EG: bei fernmündlicher Kommunikation auf deren Art. 3 Abs. 3 (Art. 10 Abs. 7 und Art. 11 Abs. 6 CCD2) sowie beim Widerrufsrecht in Art. 26 Abs. 7 („Verfügt der Verbraucher über ein Widerrufsrecht nach den Absätzen 1, 5 und 6 des vorliegenden Artikels, so finden die Artikel 6 und 7 der Richtlinie 2002/65/EG keine Anwendung.“; daneben Art. 10 Abs. 1–2 zur RL 2002/65/EG).
- **Wirkung & Begründung (AK-2):** Ursache ist die zeitliche Überschneidung zwischen der Verabschiedung der CCD2 (18. 10. 2023) und der kurz darauf folgenden Aufhebung der RL 2002/65/EG durch RL (EU) 2023/2673 (22. 11. 2023, `V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil zwei gesetzliche Auffang- und Vorrangregeln den Übergang lückenlos schließen.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Erstens ordnet **Art. 3 RL (EU) 2023/2673** an, dass Verweisungen auf die aufgehobene RL 2002/65/EG als Verweisungen auf die RL 2011/83/EU (VRRL) gelten; zweitens bestimmt **Art. 16b Abs. 6 VRRL** den sektoralen Vorrang speziellerer Widerrufsregeln („Enthält ein anderer Unionsrechtsakt, der spezifische Finanzdienstleistungen regelt, Vorschriften über das Widerrufsrecht, so gelten für diese spezifischen Finanzdienstleistungen nur die Vorschriften über das Widerrufsrecht in dem genannten Unionsrechtsakt, sofern in dem anderen Unionsrechtsakt nichts anderes bestimmt ist.“).
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein textlicher Verweisbefund (`B2`) gegenüber den Primärauszügen von CCD2 und VRRL.

---

<a id="eu-bef-291"></a>
### EU-BEF-291 — Deutsche Amtsblatt-Redaktionsfehler in RL (EU) 2019/2161 („ist ab, sofern“ / „vorstehen“) und RL (EU) 2023/2673 (Fußnote „Wohnimmobilienkreditverträge“)

- **Rechtsakt / CELEX:** Verbraucherrechte-RL (`02011L0083-20260927`)
- **Normstelle:** Art. 16 Abs. 1 Buchst. a, Abs. 3 und Art. 16b Abs. 7 Buchst. b
- **Fassung / Stand:** Konsolidierte Fassung vom 27. 9. 2026 (`02011L0083-20260927`), Stand 10. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02011L0083-20260927.txt` (Art. 16 Abs. 1 Buchst. a, Art. 16 Abs. 3 und Fußnote zu Art. 16b Abs. 7 Buchst. b)
- **Externe Belege:** RL (EU) 2019/2161 vom 27. 11. 2019, ABl. L 328 vom 18. 12. 2019, S. 7 (Art. 4 Nr. 12); RL (EU) 2023/2673 vom 22. 11. 2023, ABl. L 2023/2673 vom 28. 11. 2023 (Fußnote *4 zu Art. 16b Abs. 7 Buchst. b); RL (EU) 2023/2225, ABl. L 2023/2225 vom 30. 10. 2023 (amtlicher deutscher Titel: „über Verbraucherkreditverträge“).
- **Sachverhalt & Auslösefall (AK-3):** Die deutsche konsolidierte Fassung übernimmt drei offensichtliche Übersetzungs-/Übertragungsfehler aus den Änderungsrichtlinien: (1) In Art. 16 Abs. 1 Buchst. a steht „bei Dienstleistungsverträgen die Dienstleistung vollständig erbracht worden ist ab, sofern der Vertrag den Verbraucher zur Zahlung verpflichtet“ (überzähliges Wort „ab“ aus der Neufassung durch RL (EU) 2019/2161); (2) in Art. 16 Abs. 3 heißt es „Die Mitgliedstaaten können vorstehen“ statt „vorsehen“; (3) in der Fußnote zu Art. 16b Abs. 7 Buchst. b wird die inhaltlich gemeinte Verbraucherkredit-Richtlinie (EU) 2023/2225 fälschlich als Richtlinie „über Wohnimmobilienkreditverträge für Verbraucher“ bezeichnet (Copy-Paste-Fehler aus der voranstehenden RL 2014/17/EU).
- **Wirkung & Begründung (AK-2):** Ursache sind rein redaktionelle Sprach- und Schreibversehen in der deutschen Amtsblattfassung (`S`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil alle drei Fehler durch Kontext, Richtliniennummer (RL (EU) 2023/2225) sowie die englischen/französischen Originalfassungen eindeutig ohne Auslegungszweifel erkennbar sind.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Offensichtliche Redaktionsversehen ohne abweichende materielle Rechtsfolge; bei Divergenzen zwischen Sprachfassungen ist nach ständiger EuGH-Rechtsprechung eine einheitliche Auslegung aller verbindlichen Amtssprachen anhand von Regelungszusammenhang und Zweck maßgebend.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Reiner Textbefund im Primärtext (`B2`); im Lean-Modell wird jeweils die eindeutige materielle Regelung abgebildet, während die drei Redaktionsfehler im Dateikopf und hier im Register dokumentiert sind.

---

<a id="eu-bef-292"></a>
### EU-BEF-292 — Veralteter Verweis auf aufgehobene Verbraucherkredit-RL 2008/48/EG — durch Art. 47 RL (EU) 2023/2225 umgeleitet

- **Rechtsakt / CELEX:** Verbraucherrechte-RL (`02011L0083-20260927`) & Verbraucherkredit-RL (`02023L2225-20231030`)
- **Normstelle:** VRRL Art. 15 Abs. 1 i.V.m. CCD2 Art. 47 UAbs. 2, 4 und Anhang IV
- **Fassung / Stand:** VRRL konsolidiert 27. 9. 2026 (`02011L0083-20260927`) & CCD2 konsolidiert 30. 10. 2023 (`02023L2225-20231030`), Stand 10. 12. 2026
- **Klassifizierung:** `V` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/02011L0083-20260927.txt` (VRRL Art. 15 Abs. 1), `sources/extracts/02023L2225-20231030.txt` (CCD2 Art. 47 UAbs. 1, 2, 4 und Anhang IV)
- **Externe Belege:** Aufgehobene Richtlinie 2008/48/EG vom 23. 4. 2008, ABl. L 133 vom 22. 5. 2008, S. 66, ELI `http://data.europa.eu/eli/dir/2008/48/oj`.
- **Sachverhalt & Auslösefall (AK-3):** Bei der automatischen Beendigung akzessorischer Verträge infolge des Widerrufs ordnet Art. 15 Abs. 1 weiterhin an: „Unbeschadet des Artikels 15 der Richtlinie 2008/48/EG des Europäischen Parlaments und des Rates vom 23. April 2008 über Verbraucherkreditverträge“. Diese Richtlinie wurde jedoch durch Art. 47 RL (EU) 2023/2225 mit Wirkung zum 20. 11. 2026 aufgehoben.
- **Wirkung & Begründung (AK-2):** Ursache ist ein überholter Richtlinienverweis (`V`). Die Wirkung ist `W1` (**ausdrücklich kein materielles Loophole**), weil Art. 47 RL (EU) 2023/2225 eine ausdrückliche gesetzliche Umleitungsnorm enthält.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Durch die gesetzliche Überleitungsregel in Art. 47 RL (EU) 2023/2225 gelten Bezugnahmen auf die aufgehobene Richtlinie 2008/48/EG nahtlos als Bezugnahmen auf die neue Verbraucherkreditrichtlinie (dortiger Vorbehalt für verbundene Kreditverträge in Art. 27 CCD2 laut Entsprechungstabelle in Anhang IV). Zugleich gilt gemäß Art. 47 UAbs. 2 CCD2 für Kreditverträge, die am 20. November 2026 bestehen, bis zu deren Beendigung weiter die RL 2008/48/EG — für Altverträge geht der Verweis in Art. 15 Abs. 1 VRRL daher materiell auch nicht ins Leere.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Rein redaktioneller Verweisbefund gegen beide Primärauszüge (`B2`); im CCD2-Paket formalisiert `verweisumleitung_vrrl_art15_auf_ccd2_art27` (`GeltungUndAusnahmen.lean`) diese Überleitung zusätzlich. in `Widerrufsrecht.lean` ist die akzessorische Vertragsbeendigung nach Art. 15 Abs. 1 vorbehaltlich des Verbraucherkredit-Vorrangs abgebildet.

---

<a id="eu-bef-293"></a>
### EU-BEF-293 — Deutsche Amtsblatt-Redaktionsfehler in ErwG 17, Art. 9 und Art. 28 Abs. 1 UAbs. 2 Buchst. a (unberichtigt; R(01)–R(03) ohne DEU)

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`)
- **Normstelle:** Art. 9, Art. 28 Abs. 1 UAbs. 2 Buchst. a und ErwG 17
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32014L0092.txt` (ErwG 17, Art. 9, Art. 28 Abs. 1)
- **Externe Belege:** EN ErwG 17 »Member States should by 18 December 2014 indicate to the Commission and EBA«; EN Art. 9 »with a payment service provider located in the territory of the Member State concerned«, FR »auprès d’un prestataire de services de paiement situé sur le territoire de l’État membre concerné«; EN Art. 28(1)(a) »a list of all infringement proceedings initiated by the Commission in relation to this Directive« (ELI http://data.europa.eu/eli/dir/2014/92/oj); CELLAR-Abfrage vom 11. 12. 2026: 32014L0092R(01) und R(02) nur CES, R(03) vom 10. 12. 2026 nur ITA, MLT, POL, SLK, SPA
- **Sachverhalt & Auslösefall (AK-3):** ErwG 17 enthält die Wortdoppelung „sollten die Mitgliedstaaten der der Kommission und der EBA“, Art. 9 die überzählige Präposition „der bei einem in im Hoheitsgebiet des betreffenden Mitgliedstaats ansässigen Zahlungsdienstleister“ und Art. 28 Abs. 1 UAbs. 2 Buchst. a den Kasusfehler „eine Liste sämtlicher von der Kommission eingeleiteten Vertragsverletzungsverfahren in Bezug auf dieser Richtlinie“.
- **Wirkung & Begründung (AK-2):** Redaktionsversehen der deutschen Fassung (`S`) ohne Rechtsfolge (`W1`): Der Sinn ist eindeutig und durch EN und FR bestätigt; die Frist des ErwG 17 (18. 12. 2014) und der Bericht nach Art. 28 (18. 9. 2019) sind erledigt.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Keine deutsche Berichtigung; die Sprachfassungen sind einheitlich auszulegen. Eine Auffang- oder Gegenregel ist nicht erforderlich, EuGH-Rechtsprechung nicht einschlägig.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell zitiert Art. 9 wörtlich einschließlich des Fehlers (`art9_kontowechsel`) und vermerkt alle drei Stellen in den Dateiköpfen; kein Modellfehler.

---

<a id="eu-bef-294"></a>
### EU-BEF-294 — Echtes-Interesse-Vorbehalt: DE Grundrechte vs. EN/FR/IT/NL/ES Grundfreiheiten der Verträge als Schranke

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`)
- **Normstelle:** Art. 16 Abs. 2 UAbs. 2 i.V.m. ErwG 37
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026
- **Klassifizierung:** `S` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32014L0092.txt` (Art. 16 Abs. 2 UAbs. 1–3, ErwG 37)
- **Externe Belege:** EN Art. 16(2) UAbs. 2 und ErwG 37 »in full respect of the fundamental freedoms guaranteed by the Treaties«; FR »dans le plein respect des libertés fondamentales garanties par les traités«; IT »nel pieno rispetto della libertà fondamentali garantite dai trattati«; NL »in de Verdragen gewaarborgde fundamentele vrijheden«; ES »respetando plenamente las libertades fundamentales garantizadas por los Tratados« (ELI http://data.europa.eu/eli/dir/2014/92/oj); EuGH C-29/69, *Stauder*, und C-449/93, *Rockfon*, Rn. 28 (einheitliche Auslegung)
- **Sachverhalt & Auslösefall (AK-3):** Ein Mitgliedstaat verlangt nach Art. 16 Abs. 2 UAbs. 2 ein echtes Interesse und lässt dafür nur eine inländische Beschäftigung genügen; ein Unionsbürger mit Wohnsitz in einem anderen Mitgliedstaat wird abgewiesen. Die deutsche Fassung erlaubt das Erfordernis „unter uneingeschränkter Wahrung der durch die Verträge garantierten Grundrechte“ (gleichlautend ErwG 37: „unter uneingeschränkter Wahrung der durch die Verträge garantierten Grundrechte vorschreiben können“); EN, FR, IT, NL und ES messen es an den Grundfreiheiten (Freizügigkeit, Dienstleistungs- und Kapitalverkehrsfreiheit).
- **Wirkung & Begründung (AK-2):** Sprachfassungsabweichung (`S`) ohne verbleibende Rechtsfolge (`W1`): Der Vorbehalt ist deklaratorisch, weil beide Maßstäbe primärrechtlich ohnehin gelten (Grundfreiheiten der Art. 21, 45, 56 und 63 AEUV; Grundrechte nach Art. 51 Abs. 1 GRCh bei der Durchführung des Unionsrechts). Zusätzlich begrenzen Art. 16 Abs. 2 UAbs. 1 Satz 2 („Dieses Recht gilt unabhängig vom Wohnort des Verbrauchers“) und UAbs. 3 („nicht mit zu großen Schwierigkeiten oder Belastungen verbunden ist“) das Erfordernis.
- **Gegenregel- & EuGH-Prüfung (AK-4):** Nach *Stauder* und *Rockfon* sind die Sprachfassungen einheitlich auszulegen; maßgeblich ist danach die Grundfreiheiten-Lesart aller übrigen geprüften Fassungen. Eine Planwidrigkeit im Sinne einer Regelungslücke liegt nicht vor (Übersetzungsabweichung). EuGH-Rechtsprechung zu Art. 16 Abs. 2 UAbs. 2 fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Das Lean-Modell führt das echte Interesse nur als `msVerlangtEchtesInteresse` und `echtesInteresseNachgewiesen : Option Bool`; die Schranke selbst ist nicht modelliert. Der Dateikopf von `KontowechselUndBasiskonto.lean` dokumentiert die Sprachfassungsabweichung; der Befund liegt in der deutschen Sprachfassung.

---

<a id="eu-bef-295"></a>
### EU-BEF-295 — PSD-Unterstellung der Basiskonto-Rahmenverträge nennt Abs. 3 (nationale Missbrauchskündigung) nicht als Ausnahme, obwohl Abs. 4 ihn einbezieht

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`) & PSD2 (`02015L2366-20250117`)
- **Normstelle:** Art. 19 Abs. 1 vs. Abs. 3–4; Art. 55 Abs. 3 PSD2
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026; PSD2 konsolidiert 17. 1. 2025 (`02015L2366-20250117`)
- **Klassifizierung:** `K` | `W1` | `B2`
- **Quellenbeleg:** `sources/extracts/32014L0092.txt` (Art. 19 Abs. 1–4); `sources/extracts/02015L2366-20250117.txt` (Art. 55 Abs. 3)
- **Externe Belege:** EN Art. 19(1) »unless otherwise specified in paragraphs 2 and 4 of this Article«; FR »sauf indication contraire visée aux paragraphes 2 et 4 du présent article« (ELI http://data.europa.eu/eli/dir/2014/92/oj)
- **Sachverhalt & Auslösefall (AK-3):** Basiskonto-Rahmenverträge „unterliegen der Richtlinie 2007/64/EG, sofern in den Absätzen 2 und 4 dieses Artikels nichts anderes vorgesehen ist“ (Art. 19 Abs. 1). Abs. 3 erlaubt nationale Fälle, in denen ein Rahmenvertrag „einseitig vom Kreditinstitut gekündigt werden darf“, und Abs. 4 erfasst ausdrücklich Kündigungen „aus einem oder mehreren der in Absatz 2 Buchstaben b, d und e sowie Absatz 3 genannten Gründen“. Dem Wortlaut nach träte bei einer Kündigung nach Abs. 3 zusätzlich Art. 55 Abs. 3 PSD2 hinzu („Sofern im Rahmenvertrag vereinbart, kann der Zahlungsdienstleister einen auf unbestimmte Zeit geschlossenen Rahmenvertrag unter Einhaltung einer Zweimonatsfrist nach Maßgabe des Artikels 51 Absatz 1 kündigen“).
- **Wirkung & Begründung (AK-2):** Redaktionelle Asymmetrie (`K`) ohne Schutzlücke (`W1`): Abs. 3 ist selbst Ermächtigungsnorm, und Abs. 4 regelt Form und Frist ausdrücklich auch für die Abs.-3-Fälle. Ein etwa fortbestehendes PSD-Erfordernis eines vertraglichen Kündigungsvorbehalts wirkt nur zugunsten des Verbrauchers. DE, EN und FR lassen Abs. 3 gleichermaßen aus (keine Sprachabweichung).
- **Gegenregel- & EuGH-Prüfung (AK-4):** Art. 19 Abs. 2 ist abschließend („nur dann“), Abs. 4 verweist auf Abs. 3; die PSD1-Verweisung wird über Art. 114 PSD2 auf Art. 55 PSD2 umgeleitet. EuGH-Rechtsprechung fehlt.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** Im Dateikopf von `KontowechselUndBasiskonto.lean` dokumentiert; `basiskontoKuendigungZulaessigArt19` modelliert Abs.-3-Fälle mit Zwei-Monats-Frist (`nationalerMissbrauchsfallAbs3`). Quellentextbelegter Befund (`B2`).

---

<a id="eu-bef-296"></a>
### EU-BEF-296 — Veraltete Verweise auf RL 2007/64/EG (11 Stellen), RL 2005/60/EG, RL 2008/48/EG und RL 95/46/EG — gesetzlich umgeleitet

- **Rechtsakt / CELEX:** Zahlungskonten-RL / PAD (`32014L0092`) i.V.m. PSD2 (`02015L2366-20250117`), Verbraucherkredit-RL (`02023L2225-20231030`) & DSGVO (`02016R0679-20160504`)
- **Normstelle:** Art. 1 Abs. 7; Art. 2 Nr. 4, 6, 7, 9; Art. 4 Abs. 1; Art. 5 Abs. 1; Art. 10 Abs. 4 Buchst. e und Abs. 6; Art. 11 Abs. 2; Art. 12 Abs. 3; Art. 16 Abs. 4, 7, 8; Art. 17 Abs. 8; Art. 19 Abs. 1; ErwG 52
- **Fassung / Stand:** ABl. L 257 vom 28. 8. 2014, S. 214 (`32014L0092`; keine Änderungsrechtsakte, Berichtigungen 32014L0092R(01)–R(03) ohne DEU), Stand 11. 12. 2026; Prüftermin: 10. 7. 2027 (Art. 77 RL (EU) 2024/1640) und Veröffentlichung von PSD3/PSR im ABl.
- **Klassifizierung:** `V` | `W1` | `B1`
- **Lean-Beweise:** `EuLawLean/Zahlungskonten/DurchsetzungUndZahlungsverkehrBruecken.lean` (`theorem psd1_alle_verweise_umgeleitet_am_stichtag`, `theorem cross_act_pad_vs_psd2`, `theorem art29_stichtage_beidseitige_grenzen`)
- **Externe Belege:** Art. 66 RL (EU) 2015/849 (ELI http://data.europa.eu/eli/dir/2015/849/oj) und Art. 77 RL (EU) 2024/1640 (ELI http://data.europa.eu/eli/dir/2024/1640/oj); EuGH, Urt. v. 11. 6. 2026, C-81/24, *Jenec*, ECLI:EU:C:2026:470 (Art. 16 Abs. 4 PAD »read in conjunction with Directive (EU) 2015/849«); EuGH, Urt. v. 15. 10. 2020, C-778/18, *AFUB*, ECLI:EU:C:2020:831 (Art. 12 Abs. 3 PAD neben Art. 55 Abs. 2 PSD2)
- **Sachverhalt & Auslösefall (AK-3):** Die PAD verweist elfmal auf die RL 2007/64/EG (u. a. Art. 19 Abs. 1: „unterliegen der Richtlinie 2007/64/EG“), viermal auf die RL 2005/60/EG (Art. 1 Abs. 7: „muss im Einklang mit der Richtlinie 2005/60/EG erfolgen“; Art. 16 Abs. 4, 7, 8), dreimal auf die RL 2008/48/EG (Art. 4 Abs. 1, Art. 5 Abs. 1, Art. 17 Abs. 8: „Unbeschadet der Anforderungen der Richtlinie 2008/48/EG“) und in ErwG 52 auf die RL 95/46/EG. Lean: Stichtagsumschaltung aller PSD1-Verweisstellen am 12./13. 1. 2018 sowie AMLD3 → AMLD4 (26. 6. 2017) → AMLR/AMLD6 (10. 7. 2027).
- **Wirkung & Begründung (AK-2):** Statische Altverweise (`V`), jeweils durch ausdrückliche Umleitungsnormen aufgefangen (`W1`): Art. 114 PSD2 („Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der Entsprechungstabelle in Anhang II der vorliegenden Richtlinie zu lesen“), Art. 66 RL (EU) 2015/849 und künftig Art. 77 RL (EU) 2024/1640, Art. 47 UAbs. 4 RL (EU) 2023/2225 („Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der Entsprechungstabelle in Anhang IV zu lesen“) sowie Art. 94 Abs. 2 DSGVO („Verweise auf die aufgehobene Richtlinie gelten als Verweise auf die vorliegende Verordnung“).
- **Gegenregel- & EuGH-Prüfung (AK-4):** *Jenec* legt Art. 16 Abs. 4 PAD in Verbindung mit der RL (EU) 2015/849 aus und bestätigt damit die AMLD-Umleitung; *AFUB* behandelt Art. 12 Abs. 3 PAD neben Art. 55 Abs. 2 PSD2. Zu beachten: (i) Die Umleitung ändert Inhalte — Art. 12 Abs. 3 verweist heute auf Art. 55 Abs. 2 PSD2 (Kündigung kostenlos außer bei weniger als sechs Monaten Laufzeit) statt auf die Zwölf-Monats-Regel der PSD1, zugunsten der Verbraucher. (ii) Für am 20. 11. 2026 bestehende Kreditverträge gilt die RL 2008/48/EG fort (Art. 47 UAbs. 2 RL (EU) 2023/2225), so dass Art. 17 Abs. 8 für Alt-Überziehungen weiter auf sie verweist. (iii) Der Kapitelverweis in Art. 16 Abs. 8 („geeignete Maßnahmen gemäß Kapitel III der Richtlinie 2005/60/EG trifft“) ist über die Entsprechungstabelle (Anhang IV RL (EU) 2015/849) auf die Meldepflichten aufzulösen, nicht nominal auf Kapitel III der RL (EU) 2015/849.
- **Abgrenzung Modell vs. Unionsrecht (AK-5):** `B1` für die kernelgeprüfte Stichtagsumschaltung (`zielnormPsd1VerweisInPad` mit 10 Konstruktoren für 11 Verweisstellen, `zielnormAmld3VerweisInPad`); die Zielnormen nach Anhang II PSD2 sind Modelldaten. Die Verweise auf RL 2008/48/EG und RL 95/46/EG sind textbelegt und in den Dateiköpfen dokumentiert.
