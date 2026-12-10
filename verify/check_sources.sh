#!/usr/bin/env bash
# Jede Lean-Datei unter EuLawLean/ ist in EuLawLean.lean importiert, und keine Datei umgeht
# den Kernel (sorry, admit, eigene Axiome, unsafe, extern/implemented_by, native_decide).
set -euo pipefail
cd "$(dirname "$0")/.."

fehler=0
while IFS= read -r f; do
  mod="${f%.lean}"; mod="${mod//\//.}"
  if ! grep -qx "import ${mod}" EuLawLean.lean; then
    echo "NICHT IMPORTIERT: ${f} (import ${mod} fehlt in EuLawLean.lean)"; fehler=1
  fi
done < <(find EuLawLean -name '*.lean' | sort)

if grep -rnE '\b(sorry|admit|native_decide|unsafe)\b|^\s*axiom\s|@\[(extern|implemented_by)' \
    --include='*.lean' EuLawLean EuLawLean.lean; then
  echo "VERBOTENES KONSTRUKT gefunden (siehe oben)"; fehler=1
fi

[ "$fehler" -eq 0 ] && echo "Quellen in Ordnung: $(find EuLawLean -name '*.lean' | wc -l) Dateien"
exit "$fehler"
