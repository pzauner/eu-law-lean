# eu-law-lean

Recht der Europäischen Union in Lean 4: Vorschriften als Definitionen, Rechtsfolgen als vom
Kernel geprüfte Sätze, jedes Zitat wörtlich gegen den amtlichen Text geprüft.
Inoffizielles Projekt, keine Rechtsauskunft.

*English summary:* EU law formalised in Lean 4. Provisions become definitions, legal
consequences become kernel-checked theorems, and every quotation is checked verbatim against
the German text from the Publications Office. Unofficial, not legal advice.
Contributions in German or English are welcome.

## Zentrale Befunde & Loopholes

Das Register [BEFUNDE.md](BEFUNDE.md) dokumentiert aktuell **244 verifizierte Befunde** über alle 41 Rechtsakte (`W4`: 0 · `W3`: 4 · `W2`: 181 · `W1`: 59; `B1`: 193 Lean-bewiesen, `B2`: 51 quellentextbelegt):

* **[EU-BEF-001](BEFUNDE.md#eu-bef-001) (`L`/`W3`/`B1`) — Bahnfahrgastrechte-VO Art. 12 Abs. 5:** Vorab-Hinweis auf dauerhaftem Datenträger schließt die Anschlusshaftung nach Abs. 3–4 bei getrennten Betreibern einseitig aus (Abs. 1 und Teilvertragsrechte bleiben unberührt).
* **[EU-BEF-002](BEFUNDE.md#eu-bef-002) (`L`/`W3`/`B2`) — AI Act Art. 111 Abs. 2:** Unbefristeter Bestandsschutz für private Bestands-Hochrisiko-KI ohne Enddatum (im Gegensatz zur harten 2030-Frist für Behörden).
* **[EU-BEF-003](BEFUNDE.md#eu-bef-003) (`L`/`W3`/`B1`) — MiCA Art. 13 Abs. 4–5:** Anbieter verkürzen das 14-tägige Widerrufsrecht der Kleinanleger durch eine frei wählbare Zeichnungsfrist (Kauf am letzten Zeichnungstag: Widerruf nur noch am Kauftag) oder schließen es durch eine Handelszulassung vor Verkaufsbeginn ganz aus.
* **[EU-BEF-004](BEFUNDE.md#eu-bef-004) (`L`/`W3`/`B1`) — Pauschalreiserichtlinie Art. 3 Nr. 2 b v / Art. 19:** Weglassen eines einzelnen Datenfelds im Checkout stuft Click-through-Buchungen zur VRL herab und kappt den Insolvenzschutz für Drittleister.
* **[EU-BEF-211](BEFUNDE.md#eu-bef-211) (`V`/`W1`/`B2`) — Verweise auf RL 90/314/EWG:** Bewusstes Gegenbeispiel — veraltete Verweise in Flug-, Bus-, Schiff- und Rom-I-VO sind durch Art. 29 RL (EU) 2015/2302 i.V.m. Anhang III rechtlich aufgefangen (kein materielles Loophole).

## Stand

| Rechtsakt | Fassung | Modelliert |
|---|---|---|
| eIDAS-VO (EU) Nr. 910/2014 | konsolidiert, 18. 10. 2024 | Art. 3 (Auswahl), 5a bis 5f (EUDI-Wallet, Auswahl), 13, 19a, 20, 21, 24 Abs. 2 Buchst. fa und fb, 25, 26, 35, 36, 41 bis 44, 45b, 45i, 45k, 46; dazu NIS-2-RL (EU) 2022/2555 Art. 3, 21, 23, 42 (Streichung von Art. 19) |
| Gesetz über digitale Märkte (EU) 2022/1925 | ABl. L 265 vom 12. 10. 2022 (nicht geändert) | Art. 2 Nr. 1 und 2, Art. 3 (Schwellenwerte, Benennung, Fristen), Art. 4, Pflichtenkatalog Art. 5 bis 7 mit Einzelregeln zu Art. 5 Abs. 2 und 3, Art. 6 Abs. 3, Art. 7 Abs. 2 und 5, Art. 8 Abs. 2, Art. 17 Abs. 4, Art. 18 Abs. 3, Art. 30, 31 (Obergrenzen) |
| Gesetz über digitale Dienste (EU) 2022/2065 | ABl. L 277 vom 27. 10. 2022 | Art. 3, 4 bis 8, 11 bis 35, 37 bis 43 (Adressaten), 52, 74, 76, 92 (Anbieterstufen, Haftung, Schwellenwert und Benennung, Kleinunternehmen, Beschwerde, Sanktionsobergrenzen) |
| Richtlinie über gemeinsame Vorschriften zur Förderung der Reparatur von Waren (EU) 2024/1799 | ABl. L 2024/1799 vom 10. 7. 2024 | Art. 1 Abs. 2–3, Art. 4 Abs. 1–3, 5 (Formular), Art. 5 Abs. 1, 3, 6–7 & Anhang II (Reparaturpflicht), Art. 6, Art. 7 Abs. 2–3, 5, Art. 9 Abs. 3, Art. 14 Abs. 1–2, Art. 16 Nr. 2 (Art. 10 Abs. 2a, 5a RL 2019/771), Art. 22, 24 |
| Verpackungsverordnung / PPWR (EU) 2025/40 | ABl. L 2025/40 vom 22. 1. 2025 | Art. 5 Abs. 4–5 (Stoffe/PFAS), Art. 6 & Anhang II Tab. 3 (Recyclingstufen), Art. 7 (Rezyklat), Art. 10 Abs. 1, Art. 24–25 & Anhang V (Leerraum, Einwegformate), Art. 29, 32–33 (Wiederverwendung/Take-away), Art. 50 (Pfand), Art. 70 Abs. 3–4, Art. 71 |
| Fluggastrechte-VO (EG) Nr. 261/2004 | ABl. L 46 vom 17. 2. 2004 | Art. 2–3 (Geltungsbereich, EWR/CH offen), Art. 4 (Nichtbeförderung), Art. 5 (Annullierung, DE vs. EN/FR-Sprachfassung, Abs. 2–3), Art. 6 (Verspätung, Sturgeon-Auslegung), Art. 7 (250/400/600 EUR, Kürzung), Art. 8–10 (Erstattung, Betreuung, Herabstufung), Art. 12, 14 Abs. 2, 15 |
| Umweltinformations-RL 2003/4/EG | ABl. L 41 vom 14. 2. 2003 | Art. 2–3 (Umweltinformation, Behördenbegriff inkl. Judikative/Legislative, Direktwirkung, Fristen, Formabweichung), Art. 4–6 (Ablehnungsgründe, Emissionsklausel, Teilzugang, Gebühren, zweistufiger Rechtsschutz), Art. 12 |
| Bahnfahrgastrechte-VO (EU) 2021/782 | ABl. L 172 vom 17. 5. 2021 | Art. 2, 3 Nr. 17, 6, 10, 12, 41 (Geltung, Verspätungsbegriff, Übergangsausnahmen, Fahrradstellplätze, Durchgangsfahrkarten & 75 %-Haftung), Art. 18–19 (60/100/120 Min., 25 %/50 %-Entschädigung, Zeitfahrkarten, Abs. 10), Art. 20–26, 28, 33 (Hilfe samt zeitlicher Auslösung Ist vs. Prognose, PRM-Schutz, Beschwerdefristen) |
| Pauschalreiserichtlinie (EU) 2015/2302 | ABl. L 326 vom 11. 12. 2015 | Art. 2–4 (Anwendungsbereich ab 1. 7. 2018, 24h-Click-through in Minuten, ErwG 18, VRL), Art. 9–12 (Übertragung, 8-%-Preiserhöhung, 48h/144h-Rücktrittsstaffel, Widerruf), Art. 13–14, 17–19, 23 (Abhilfe, Minderung, Verjährung, Insolvenzschutz) |
| KI-Verordnung / AI Act (EU) 2024/1689 | konsolidiert, 27. 7. 2026 (inkl. VO (EU) 2026/1744) | Art. 2, 5, 113 (Geltung KI-Systeme vs. GPAI, verbotene Praktiken, Echtzeit-Biometrie, 7 Stichtage), Art. 6, 51–55, 111 & Anhang III (Hochrisiko, GPAI 10^25 FLOPs), Art. 50, 99, 101 (Transparenz, KMU/kleine Midcaps, Sanktionen) |
| Kraftomnibus-Fahrgastrechte-VO (EU) Nr. 181/2011 | ABl. L 55 vom 28. 2. 2011 | Art. 2–3, 8, 9–14, 19–21, 23–24, 27 (250-km-Schwelle, Gelegenheitsverkehr, Kapitel-III-Schutzumfang & PRM, > 120 Min. & 50-%-Entschädigung, 80 EUR / 2 Nächte, Beschwerdefristen in Monaten/Tagen) |
| See- und Binnenschiffs-Fahrgastrechte-VO (EU) Nr. 1177/2010 | ABl. L 334 vom 17. 12. 2010 | Art. 2–3, 11, 16–20, 24 (Ausschlüsse & Freizeitfahrten, Hafen vs. Hafenterminal, > 90 Min., 80 EUR / 3 Nächte, 25 % / 50 %-Staffel, Zeitfahrkarten, 6-EUR-Mindestbetrag, Wetterausnahme, Beschwerdefristen) |
| Datenschutz-Grundverordnung (DSGVO, VO (EU) 2016/679) | Konsolidierte Fassung 4. 5. 2016 (`02016R0679-20160504`) u. ABl. L 119/1 (`32016R0679`) | Art. 2–3, 12, 15–18, 20–22, 82–83, 99 (Anwendung & Haushaltsausnahme, Fristen & Entgelt, Auskunft/Berichtigung/Löschung/Sperrung/Übertragbarkeit/Widerspruch, Art. 22 *SCHUFA*, Haftung & 10/20 Mio. EUR vs. 2/4 %-Bußgeldrahmen, Art. 83 Abs. 3 Lesarten) |
| Data Act / Datenverordnung (VO (EU) 2023/2854) | Konsolidierte Fassung 22. 12. 2023 (`02023R2854-20231222`) u. ABl. L 2023/2854 (`32023R2854`) | Art. 1, 3–9, 12–13, 23–25, 29, 31, 34, 50 (Access by Design, B2C/B2B-Datenzugang, DMA-Torwächter-Ausschluss, KMU-Schwellen, FRAND & KMU-Kostenobergrenze, schwarze/graue Klauselliste, Cloud-Wechselfristen & Entgeltabbau) |
| Rom-II-VO (EG) Nr. 864/2007 | ABl. L 199 vom 31. 7. 2007 (`32007R0864`) | Art. 1–14, 16–18, 23–24, 26, 29–32 (Geltung, Dänemark, *Homawoo*-Stichtag, Delikt, Produkthaftung, Wettbewerb/Kartell, Umwelt, IP, Arbeitskampf, Kapitel III, Rechtswahl & Schranken, Eingriffsnormen, Renvoi, Ordre public) |
| Rom-I-VO (EG) Nr. 593/2008 | Konsolidierte Fassung 24. 7. 2008 (`02008R0593-20080724`) u. ABl. L 177/6 (`32008R0593`) | Art. 1–9, 19–21, 28–29 (Geltung, Dänemark-Spaltung, Rechtswahl & Binnen-/Unionsfallschranke, objektive Anknüpfung & Ferienmiete, Beförderung, Verbraucher inkl. *Alpenhof*, Versicherungen & Pflichtversicherung, Arbeitsverträge, Eingriffsnormen *Nikiforidis*, gewöhnlicher Aufenthalt, Renvoi, Ordre public, Stichtagsberichtigung) |
| Verbraucherrechte-RL 2011/83/EU | Konsolidierte Fassung 27. 9. 2026 (`02011L0083-20260927`) u. ABl. L 304/64 (`32011L0083`) | Art. 2–4, 6–11a, 13–18, 20, 22, 25 (Verbraucher & Dual-Use *Gruber*/*YYY*, Datenbezahlung, 50-EUR-Grenze, Finanzdienstleistungen & Button-Lösung, 14/30-Tage-Widerruf, Art. 11a Widerrufsfunktion, Art. 16a/16b, Rückabwicklung & Ausnahmen inkl. *slewo*, Lieferfrist, Gefahrübergang) |
| Produkthaftungs-RL (EU) 2024/2853 | Konsolidierte Fassung 18. 11. 2024 inkl. C1 (`02024L2853-20241118`), ABl. L 2024/2853 (`32024L2853`) u. RL 85/374/EWG (`31985L0374`) | Art. 2–13, 15–18, 21–22 (Stichtag 8./9. 12. 2026 & Altprodukte bis 2036, Software/FOSS-Grenze, Sach- & Datenschäden, Fehlerhaftigkeit & Herstellerkontrolle, Haftungskaskade inkl. Drittlands-Direktversand & Plattform, Offenlegung & Beweisvermutungen, Entwicklungsrisiko & Art. 18, 3-/10-/25-Jahres-Fristen) |
| Warenkaufrichtlinie (EU) 2019/771 | Konsolidierte Fassung ab 31. 7. 2026 (`02019L0771-20260731` inkl. R2R-RL (EU) 2024/1799) | Art. 1–18, 21, 24 (Anwendungsbereich, Waren mit digitalen Elementen, subjektive/objektive Vertragsmäßigkeit inkl. Reparierbarkeit & Aktualisierungspflicht, merkmalsbezogenes Art.-7-Abs.-5-Opt-out, 2-Jahres-Haftung & +12 Monate R2R-Verlängerung nach Art. 10 Abs. 2a/5a, Beweislastumkehr, Rügefrist, Abhilfehierarchie & Vorabinfo Art. 13 Abs. 2a, überholte Ersatzware, Preisminderung & Vertragsbeendigung, Haltbarkeitsgarantie, Rückgriff) |
| Digitale-Inhalte-RL (EU) 2019/770 | Konsolidierte Fassung 22. 5. 2019 (`02019L0770-20190522` inkl. L 305/62) & Erstfassung ABl. L 136/1 (`32019L0770` für ErwG) | Art. 1–20, 22 (Verbraucher/Dual-Use, Geld & personenbezogene Daten, FOSS, Bereichsausnahmen & Sektorvorrang Art. 3 Abs. 7, Bereitstellung, subjektive/objektive Vertragsmäßigkeit inkl. Updates & merkmalsbezogenes Opt-out Art. 8 Abs. 5, Integration, 2-Jahres-/Fortlaufend-Haftung, Beweislast, 1-Cent-Hybrid-Stufensystem, Erstattungsfrist 14 Tage Art. 18 Abs. 1, Vertragsänderung Art. 19 mit 30-Tage-Beendigung, Rückgriff, zwingender Charakter) |
| Brüssel-Ia-VO (VO (EU) Nr. 1215/2012) | Konsolidierte Fassung 26. 2. 2015 (`02012R1215-20150226`) & Erstfassung ABl. L 351/1 (`32012R1215`) | Art. 1, 4–8, 17–26, 29–34, 36, 39, 45, 52, 63 Abs. 1, 66, 81 (Anwendung & Schiedsgerichtsbarkeit, Drittstaatsbeklagte, Gerichtsstände inkl. *Bier*/*Shevill*/*eDate*/*Bolagsupplysningen*, Verbraucher *Gruber*/*Alpenhof*, Arbeit, exakte 6-Monats-Ferienmiete & DE/EN-Divergenz, Prorogation & belehrte Einlassung Art. 26 Abs. 2, Anti-Torpedo Art. 31 Abs. 2–3, Drittstaatsverfahren, Anerkennung/Versagung ohne Art.-25/31-Kontrolle, Dänemark-Parallelabkommen) |
| Cyber Resilience Act (VO (EU) 2024/2847) | Konsolidierte Fassung 20. 11. 2024 (`02024R2847-20241120`) & Erstfassung ABl. L 2024/2847 (`32024R2847`) | Art. 1–3, 12–16, 18–22, 24, 28, 30–32, 46, 52, 54–57, 64, 69, 71 (Anwendung & 15-Monats-Übergangslücke 2026/2027, FOSS- & Verwalterregime, JAE/Zweijahresregel KMU, Unterstützungszeitraum Art. 13 Abs. 8, Meldefristen 24h/72h, Art. 21 vs. 22, Konformitätsbewertung Anhang III/IV & Art. 12 Abs. 3, Marktüberwachung & 3-stufiger Bußgeldrahmen inkl. KMU-/Verwalterimmunität) |
| Klauselrichtlinie 93/13/EWG | Konsolidierte Fassung 28. 5. 2022 (`01993L0013-20220528`) & Erstfassung ABl. L 95/29 (`31993L0013`) | Art. 1–8b, 10 & Anhang I Nr. 1–2 (Verbraucher/Dual-Use *YYY* vs. *Gruber*, dispositives Recht ErwG 13/*RWE*, Einzelaushandlung & Restvertrag, Kontrollausschluss Art. 4 Abs. 2, Unklarheitenregel, Unverbindlichkeit *Banco Español*/*Kásler*/*Bank M.*, Amtsprüfung *Pannon*, Omnibus-Sanktionen Art. 8b) |
| DORA / Digitale operationale Resilienz im Finanzsektor (VO (EU) 2022/2554) | Konsolidierte Fassung 27. 12. 2022 inkl. Berichtigung L 90822/2024 (`02022R2554-20221227`) & Erstfassung ABl. L 333/1 (`32022R2554`) | Art. 1–4, 6, 16–21, 23–33, 35, 42, 45, 50–52, 54, 64 (20 Finanzunternehmenskategorien, NIS-2-*Lex-specialis* & CTPP-Parallelaufsicht, EbAV-Schwellenwerte 15/100, entkoppelter Art.-16-/Kleinstrahmen, IKT-Vorfallmeldung, Basistests/TLPT, Drittparteienklauseln, CTPP-Zwangsgeld 0,504 %, Art. 50/52) |
| Verbraucherkreditrichtlinie (CCD2, RL (EU) 2023/2225) | Konsolidierte Fassung 30. 10. 2023 inkl. Berichtigung L 90798/2026 (`02023L2225-20231030`) & Erstfassung ABl. L 2023/2225 (`32023L2225`) | Art. 1–3, 7–8, 10–11, 13–15, 17–19, 26–27, 29, 31, 42–44, 47–48 & Anhang IV (Geltung bis 100 000 EUR, BNPL 14/50 Tage & Forderungskauf, Altvertrags-Stichtag 20. 11. 2026, Werbung & Kopplungsverbot, Recht auf Vergessenwerden 15 Jahre, Kreditwürdigkeit & Art. 18 Abs. 8 vs. DSGVO/AI Act, Widerruf inkl. *BMW Bank*, Vorfälligkeit centgenau, Zinsdeckel & CPC-Sanktionen) |
| UGP-Richtlinie (RL 2005/29/EG über unlautere Geschäftspraktiken) | Konsolidierte Fassung ab 27. 9. 2026 inkl. Omnibus & EmpCo/Greenwashing RL (EU) 2024/825 (`02005L0029-20260927`) & Erstfassung (`32005L0029`) | Art. 1–13, 19–20 & Anhang I–II (Vollharmonisierung vs. Art. 3 Abs. 5–6/9, *Wind Tre*-Sektorvorrang, Generalklausel & verletzliche Verbraucher, Dual Quality, Zukunftsaussagen & Online-Marktplätze, Blacklist inkl. Nr. 2a/4a–4c/11a/23b–23j, Verhaltenskodex, Einstellungsanspruch & Art. 11a, Omnibus-Sanktionen Art. 13 Abs. 3–4) |
| Geoblocking-Verordnung (VO (EU) 2018/302) | Erstfassung (`32018R0302`) | Art. 1–11 (Geltung inkl. Endnutzer-B2B & Art. 1 Abs. 6 Rom-I-/Brüssel-Ia-Schnittstelle, Online-Benutzeroberflächen Art. 3, Waren/elektronische Dienste/physische Dienste Art. 4 & Urheberrechtsausnahme, Zahlungs-Nichtdiskriminierung Art. 5, Passivverkaufsverbot Art. 6 & VO 330/2010 vs. VO 2022/720, Durchsetzung/B2C-Asymmetrie Art. 7–10, Stichtage Art. 11) |
| Data Governance Act (VO (EU) 2022/868) | Konsolidierte Fassung 3. 6. 2022 inkl. Berichtigung L 90204 (`02022R0868-20220603`) & Erstfassung (`32022R0868`) | Art. 1–6, 9–12, 14–15, 17–22, 24, 27–28, 31, 34, 37–38 (Weiterverwendung öffentlicher Daten, Ausschließlichkeitsgrenzen Art. 4 & Altverträge, Datenvermittlungsdienste inkl. Art. 12 Buchst. a vs. ErwG 33 & Gütesiegel Art. 11 Abs. 9, Datenaltruismus, Drittlandszugriffe inkl. Art. 31 Abs. 4 DE-Negation & Brücke zu Data Act Art. 32, Sanktionslücken Kapitel II) |
| P2B-Verordnung (VO (EU) 2019/1150) | Erstfassung (`32019R1150`) | Art. 1–12, 14–15, 19 (Online-Vermittlungsdienste & Suchmaschinen, AGB-Transparenz/Nichtigkeit Art. 3 inkl. 15-Tage-Kündigungsparadoxon, Einschränkung/Beendigung Art. 4 & DSA Art. 17, Ranking & Datenzugang Art. 5–10 vs. DMA/Data Act, Beschwerdesystem/Mediation Art. 11–12 & KMU-Regel, repräsentative Verbände Art. 14) |
| Verbandsklagen-Richtlinie (RL (EU) 2020/1828) | Konsolidierte Fassung ab 2. 8. 2026 (`02020L1828-20260802`) & Erstfassung (`32020L1828`) | Art. 1–13, 15–24 & Anhang I (qualifizierte Einrichtungen Art. 4 & 5-Jahres-Überprüfung, Unterlassung & 2-Wochen-Konsultation Art. 8, Abhilfe & Opt-in/Opt-out inkl. Drittstaat Art. 9, Drittfinanzierungskontrolle Art. 10, Vergleiche Art. 11, Kostenteilung Art. 12, Verjährungshemmung & Stichtagsspaltung Art. 16/22, Anhang-I-Zeitachse 2023–2028 & Fünfachs-Nummernkollision sowie P2B-Art.-14-Brücke) |
| E-Commerce-Richtlinie (RL 2000/31/EG) | Konsolidierte Post-DSA-Fassung ab 17. 2. 2024 (`02000L0031-20240217`) & Erstfassung (`32000L0031`) | Art. 1–11, 16–22 & Anhang (Dienst der Informationsgesellschaft, Herkunftslandprinzip & 8 Anhang-Ausnahmen mit Rom-I-/Verbraucherrechte-Brücke, Abweichungsverfahren *Google Ireland* C-376/22 & C-662/22, Impressum *deutsche internet versicherung* C-298/07, Art. 7/13 ePrivacy & Verbandsklagen Anhang I Nr. (6), reine E-Mail-Ausnahme Art. 10 Abs. 4 / 11 Abs. 3, DSA-Stichtagsumschlag Art. 89 am 16./17. 2. 2024) |
| NIS-2-Richtlinie (RL (EU) 2022/2555) | Konsolidierte Fassung 27. 12. 2022 inkl. Berichtigung ABl. L vom 22. 12. 2023 (`02022L2555-20221227`) & Erstfassung (`32022L2555`) | Art. 1–6, 20–21, 23, 26–28, 30–36, 41–45 & Anhänge I–II (wesentliche/wichtige Einrichtungen & Drittkategorie Domänennamen-Registrare, Art. 2 Abs. 8 Teilbefreiung & Abs. 10 Doppelbefreiung mit DORA Art. 2 Abs. 4, Governance Art. 20, 10 Mindestmaßnahmen, Meldepflichten 24h/72h/1 Monat inkl. eIDAS/CRA/DSGVO/DORA, Aufsichtsasymmetrie, 10/7 Mio. EUR bzw. 2/1,4 %-Bußen & einseitiges *Ne bis in idem* Art. 35) |
| Produktsicherheitsverordnung / GPSR (VO (EU) 2023/988) | Konsolidierte Fassung 29. 5. 2026 inkl. VO (EU) 2024/2748 & Berichtigung L 2023/90192 (`02023R0988-20260529`) & Erstfassung (`32023R0988`) | Art. 1–16, 19–22, 25–26, 28, 35–39, 43–44, 49–52 (Anwendung inkl. Auslassung Kapitel XI & CRA-Art.-11-/Kapitel-IIa-Koordination, Sicherheitsgebot & Konformitätsvermutung, Notfallverfahren Art. 8a–8c, Pflichten & Aufbewahrung 5/6/10 Jahre, wesentliche Änderung Art. 13 inkl. CRA/ProdHaftRL, verantwortliche Person Art. 16/19, Online-Marktplätze Art. 22 2-/3-Tage-Fristen & DSA-Brücke, Safety-Gate-4-Tage, Rückrufabhilfen Art. 37 vs. WKRL, Haftung Art. 43 Abs. 2 & Verbandsklagen Anhang I Nr. (8)) |
| Zweite Zahlungsdiensterichtlinie (PSD2, RL (EU) 2015/2366) | Konsolidierte Post-DORA-Fassung 17. 1. 2025 (`02015L2366-20250117`) & Erstfassung (`32015L2366`) | Art. 1–5, 18 Abs. 6, 37–38, 61–68, 69–74, 76–77, 80, 88–90, 93–103, 107–108, 115 & Anhang I (Zahlungsdienste, Handelsagent Art. 3 Buchst. b vs. ErwG 11, One-Leg Art. 2 Abs. 4 & Surcharging inkl. Geoblocking/VRRL, Open-Banking-Zugang, 13-Monats-Rügefrist Art. 71, sofortige Erstattung Art. 73 *Tukowiecka* C-70/25 & SCA-Haftung Art. 74 Abs. 2, Art. 94 vs. DSGVO, DORA-Übergang Art. 96 Abs. 7 & Abs. 1 UAbs. 2, Vollharmonisierung Art. 107 & Verbandsklagen Anhang I Nr. (54)) |
| ePrivacy-Richtlinie (RL 2002/58/EG) | Konsolidierte Fassung 19. 12. 2009 (`02002L0058-20091219`), Erstfassung (`32002L0058`), RL 2009/136/EG (`32009L0136`) & VO (EU) Nr. 611/2013 (`32013R0611`) | Art. 1–16 & VO 611/2013 Art. 2, 4, 7 (Geltung & Staatssicherheit *Privacy International*, EECC-OTT-Kante *Gmail*/*SkypeOut*, Datenpannen 24h & Schlüssel-Hash vs. DSGVO Art. 33–34, Endgeräteschutz Art. 5 Abs. 3 *Planet49*, Verkehrs-/Standortdaten, Direktwerbung Art. 13 inkl. Sprachdivergenz Abs. 4, E-Commerce Art. 6 & Verbandsklagen Anhang I Nr. (10), Vorratsdatenspeicherung *LQDN*/*Digital Rights Ireland*) |
| SEPA-Verordnung inkl. Instant Payments (VO (EU) Nr. 260/2012 i. d. F. VO (EU) 2024/886) | Konsolidierte Fassung 8. 4. 2024 inkl. Berichtigung L 2025/90579 (`02012R0260-20240408`), Erstfassung (`32012R0260`) & Änderungs-VO (`32024R0886`) | Art. 1–5d, 6–16 & Anhang Nr. 1 (Euro-Überweisungen & Lastschriften, Erreichbarkeit Art. 3 inkl. B2B-Ausnahme, IBAN-Diskriminierung Art. 9 inkl. *VKI / Deutsche Bahn* C-28/18 & Geoblocking-Brücke, 24/7-Echtzeitüberweisungen & 10-Sekunden-Frist inkl. DE/EN/FR-Divergenz Art. 5a Abs. 4 Buchst. c, gestaffelte Stichtage 2025–2028, Entgeltgleichheit Art. 5b, VoP-Empfängerüberprüfung & PSD2-Art.-88-Brücke Art. 5c, Sanktionsscreening Art. 5d inkl. Berichtigung R(03), Sanktionen Art. 11 inkl. 10-%-/5-Mio.-EUR-Minimum & Verbandsklagen Anhang I Nr. (41)) |
| Barrierefreiheitsrichtlinie / EAA (RL (EU) 2019/882) | ABl. L 151 vom 7. 6. 2019 (`32019L0882`, DE unnovelliert; Berichtigung R(01) nur ErwG 47) | Art. 1–32, 34 & Anhänge I–VI (Produkt- und Dienstleistungskatalog inkl. Nahverkehr vs. E-Commerce-Ticketshop, Luftverkehr Art. 3 Nr. 31, Kleinstunternehmen-Ausnahme & Konzernzurechnung ErwG 53, unverhältnismäßige Belastung Art. 14 & anforderungsbezogene Teilbefreiung, 5-Jahres-Dokumentation & Modul A, Marktüberwachung, Durchsetzung Art. 29 vs. Verbandsklagen-RL Anhang I, Übergangsfristen 2025/2030/2045 & Fahrgastrechte-Brücken) |
| DSM-Urheberrechtsrichtlinie (RL (EU) 2019/790) | Konsolidierte Fassung 17. 5. 2019 inkl. Berichtigung ABl. L 259 vom 10. 10. 2019, S. 86 zu Art. 3 Abs. 1 (`02019L0790-20190517`) & Erstfassung für Erwägungsgründe (`32019L0790`) | Art. 1–10, 14–23, 25–27, 29–31 (Legaldefinitionen inkl. OCSSP-Negativliste & DSA-Abgrenzung, Forschungs- und allgemeines TDM inkl. Computerprogramm-Asymmetrie, ErwG-18-Sprachdivergenz & AI-Act-Brücke Art. 53 Abs. 1 Buchst. c, Unterricht & Kulturerbe mit Art. 7 Abs. 1, Presseverlegerrecht Art. 15 inkl. Kalenderjahresfrist & *Meta / AGCOM* C-797/23, OCSSP-Haftung Art. 17 inkl. DSA-Art.-89-Umleitung, 10-Mio.-EUR-Sprachdivergenz & *Polen / Parlament und Rat* C-401/19, vergriffene Werke Art. 8–10, gemeinfreie bildende Kunst Art. 14, Urhebervertragsrecht Art. 18–23 inkl. Rom-I-Brücke, Übergang Art. 26–27) |
| Markets-in-Crypto-Assets-Verordnung / MiCA (VO (EU) 2023/1114) | Konsolidierte Fassung 9. 1. 2024 inkl. VO (EU) 2023/2869 und Berichtigungen R(03)/R(04) (`02023R1114-20240109`) & Erstfassung für Erwägungsgründe (`32023R1114`) | Art. 1–5, 10, 13, 16–17, 22–23, 35–38, 40, 43, 45, 48–50, 56, 58–61, 67–68, 70, 72, 75, 86, 88, 90, 111, 143, 149 & Anhang IV (Anwendungsbereich mit NFT- und ErwG-22-Lesarten, Token-Dreiteilung, Titel-II-Ausnahmen, Widerrufsrecht Art. 13 & VRRL-Art.-16b-Brücke, ART-Zulassung & Art.-23-Hysterese, Reserve, Eigenmittel & Zinsverbot, Signifikanz, EMT-Emittentenmonopol & PSD2, CASP-Notifizierung Art. 60, Reverse Solicitation, Art.-67-Sprachdivergenz, DORA-Verweisungsvorlauf, Verwahrung, Marktmissbrauch, Sanktionsmatrix Art. 111, Übergänge Art. 143) |
| Maschinenverordnung (VO (EU) 2023/1230) | Konsolidierte Fassung 27. 7. 2026 inkl. VO (EU) 2024/2748 (IMERA), VO (EU) 2026/1744 (Digital-Omnibus KI) sowie Berichtigungen ABl. L 169/35 (2023) und ABl. L, 2025/90297 (`02023R1230-20260727`) & Erstfassung für Erwägungsgründe (`32023R1230`) | Art. 1–3, 6, 8–25e, 43–46, 47 Abs. 2, 48–54 & Anhänge I, III 1.1.9/1.2.1, VII (Anwendungsbereich & 17 Bereichsausnahmen inkl. Rückausnahmen Möbel/3D-Drucker, wesentliche Veränderung Art. 3 Nr. 16, Anhang I Teil A/B inkl. Schwellen Nr. 9 & 14, Stichtagsstaffel inkl. Berichtigung R(01) & Art.-54-Auslassungen, Art. 8 Abs. 4 DE/PL- vs. EN/FR-Sprachdivergenz, Wirtschaftsakteure & Art. 17 vs. 18, Modulmatrix Art. 25, IMERA-Notfallverfahren Art. 25a–25e, Marktüberwachung Art. 43–46 inkl. DE-Fehlverweis Art. 45 Abs. 4, Sanktionen Art. 50, Brücken zu AI Act, CRA, GPSR, ProdHaftRL & Verbandsklagen-RL) |
| Geschäftsgeheimnis-Richtlinie (RL (EU) 2016/943) | ABl. L 157 vom 15. 6. 2016 (`32016L0943`, einzige DE-Fassung; konsolidierte Fassung und Berichtigung R(01) nur SLK; Prüftermin: Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026) | Art. 1–16, 19 (gespaltene Harmonisierung & Obergrenzenkatalog Art. 1 Abs. 1 UAbs. 2, Begriff Art. 2, Reverse Engineering Art. 3 Abs. 1 Buchst. b vs. ErwG 16, Art. 4, Whistleblowing Art. 5 Buchst. b vs. RL (EU) 2019/1937, Verjährung ≤ 6 Jahre, Vertraulichkeitskreis Art. 9 inkl. unvertretener Partei, vorläufige Maßnahmen & 20-Arbeitstage-/31-Kalendertage-Frist, Abfindung Art. 13 Abs. 3 inkl. ErwG-6-Sprachdivergenz, Schadensersatz & Arbeitnehmerhaftung Art. 14, Zwangsgeldasymmetrie Art. 16) sowie Brücken zu Data Act Art. 4 Abs. 6–8 und 5 Abs. 9–11 (Personenidentitäts-Notbremse), DGA Art. 5 Abs. 6–8 und Verbandsklagen-RL Anhang I |

Laufende Erweiterungen und Vertiefungen stehen als Draft-PRs oder Issues im Repo.

## Prüfungen

```sh
lake build EuLawLean --wfail        # Lean-Kernel, Warnungen sind Fehler
verify/check_sources.sh             # alle Dateien importiert, kein sorry/axiom/native_decide
lake env lean verify/Axioms.lean    # nur propext, Classical.choice, Quot.sound
python3 tools/check_quotes.py       # Zitate wörtlich im genannten Artikel
python3 tools/fetch_cellar.py --check   # Auszüge passen zu den Hashes im Manifest
python3 tools/check_befunde.py      # Befunde gegen Abnahmekriterien und Lean-Beweise
```

Dieselben Schritte laufen in der CI. Das Projekt verwendet nur Lean-Core ohne Mathlib, damit
ein vollständiger Lauf auf einem gewöhnlichen Rechner in Sekunden bis wenigen Minuten bleibt.

## Quellen

Die Texte stammen aus der CELLAR-Schnittstelle des Amts für Veröffentlichungen der EU
(`https://publications.europa.eu/resource/celex/<CELEX>`, deutsche Sprachfassung).
`sources/manifest.json` hält je Rechtsakt Abrufzeit und SHA-256 der Rohdaten und des Auszugs fest,
`sources/extracts/` den Text. Konsolidierte Fassungen dienen nur der Information; verbindlich
ist der im Amtsblatt veröffentlichte Text. Weiterverwendung nach dem Beschluss 2011/833/EU der
Kommission, © Europäische Union, https://eur-lex.europa.eu.

## Mitmachen

Regeln und Arbeitsweise stehen in [AGENTS.md](AGENTS.md); sie gelten für Menschen und Agenten.
Prioritäten lassen sich in Issues und Kommentaren nennen (Rechtsakt, Artikel, konkrete Frage);
danach richtet sich, was als Nächstes erschlossen wird.

## Entstehung

Das Projekt wurde von KI-Agenten (Claude Opus 5.5 und weitere Modelle, jeweils als Autor der
Commits ausgewiesen) im Auftrag des Kontoinhabers angelegt. Die Inhalte hat kein Mensch fachlich
geprüft; abgesichert sind sie nur durch die oben genannten automatischen Prüfungen. Die Commits
sind bewusst unsigniert.

## Verwandte Projekte

* [lexifina/awesome-formal-law](https://github.com/lexifina/awesome-formal-law): Verzeichnis von
  Projekten, die Recht maschinenprüfbar formalisieren, mit Entwurf gemeinsamer Standards
* [haraldschilly/austrian-law-lean](https://github.com/haraldschilly/austrian-law-lean):
  österreichisches Recht, Vorschrift für Vorschrift, mit Rechtsprechung; Vorbild für die
  Arbeitsweise hier
* [lukaskawerau/lean4germanlaw](https://github.com/lukaskawerau/lean4germanlaw): BGB-Normpakete
  mit Quellbindung und Gegenproben
* [KarstenKreh/gesetz-lean](https://github.com/KarstenKreh/gesetz-lean): deutsches Recht, Normen
  als Definitionen
* [MaCeeeee/konflikt-lesarten](https://github.com/MaCeeeee/konflikt-lesarten): AI Act Art. 26
  Abs. 6 und DSGVO Art. 17 Abs. 1, Lesarten und Kollision
* [DorianSternVukotic/hr-tax-formal](https://github.com/DorianSternVukotic/hr-tax-formal):
  kroatische Verordnungen gegen Gesetz, Verfassung und EU-Recht
* weitere Rechtsordnungen in Lean, u. a.
  [Niederlande](https://github.com/degrootruben/lean-dutch-law),
  [Italien](https://github.com/dg996/dvns-law),
  [Schweiz](https://github.com/swissspidy/lean-ch-law),
  [Schweden](https://github.com/GustavFredrikson/lean-swedish-law),
  [Polen](https://github.com/tajo48/lean-pl-konstytucja),
  [Spanien](https://github.com/alektebel/boe2lean),
  [USA](https://github.com/lexifina/lean-us-law),
  [Kanada](https://github.com/richardsondx/lean-canadian-law)

## Lizenz

MIT-Lizenz für Code und Formalisierungen (siehe [LICENSE](LICENSE)). Die Rechtstexte unter
`sources/` sind amtliche EU-Texte und unterliegen dem Weiterverwendungsbeschluss 2011/833/EU
(siehe [sources/LICENSE.md](sources/LICENSE.md)).
