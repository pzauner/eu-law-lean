/-!
# Quellen und wörtliche Zitate

Jeder Rechtsakt wird über den CELEX-Schlüssel seines Auszugs in `sources/manifest.json`
bezeichnet, bei konsolidierten Fassungen mit Datum (z. B. `02014R0910-20241018`).
Zitate stehen als `zitat "<CELEX>" "<Fundstelle>" "<Text>"`; `tools/check_quotes.py` prüft,
dass der Text wörtlich im Auszug und innerhalb des genannten Artikels oder Anhangs steht.
-/

namespace EuLawLean

/-- Ein Rechtsakt in der modellierten Fassung. -/
structure Rechtsakt where
  /-- CELEX-Schlüssel des Auszugs in `sources/manifest.json`. -/
  celex : String
  /-- Gebräuchliche Kurzbezeichnung, z. B. „eIDAS-VO“. -/
  kurz : String
  /-- Amtlicher Kurztitel oder Fundstelle im Amtsblatt. -/
  titel : String
  /-- Beschreibung der Fassung, z. B. „konsolidierte Fassung vom 18. 10. 2024“. -/
  fassung : String
deriving Repr

/-- Ein wörtliches Zitat aus einem Rechtsakt. -/
structure Zitat where
  celex : String
  fundstelle : String
  text : String
deriving Repr

/-- Schreibweise für Zitate, die `tools/check_quotes.py` erkennt. -/
def zitat (celex fundstelle text : String) : Zitat := ⟨celex, fundstelle, text⟩

end EuLawLean
