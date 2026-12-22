#!/bin/bash
# tests/tamper.sh — six planted statement defects for PaperD (PDLattice).
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log()  { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0
mutate() {
  local f="$1" old="$2" new="$3"
  cp "$f" "$f.bak"
  python3 - "$f" "$old" "$new" <<'PY'
import sys
f, old, new = sys.argv[1], sys.argv[2], sys.argv[3]
s = open(f).read()
assert s.count(old) >= 1, "pattern not found: " + old[:60]
t = s.replace(old, new, 1)
assert t != s
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}
check() {
  local name="$1" f="$2" old="$3" new="$4"
  mutate "$f" "$old" "$new" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}
C=PDLattice/Cube.lean
check "cube_dist_bound" "$C" "(b : ℤ) ≤ ∑ i : Fin b, (2 * z i - 1) ^ 2 := by" "(b : ℤ) + 1 ≤ ∑ i : Fin b, (2 * z i - 1) ^ 2 := by"
check "cube_dist_eq_iff" "$C" "(∑ i : Fin b, (2 * z i - 1) ^ 2) = (b : ℤ) ↔ ∀ i, z i = 0 ∨ z i = 1 := by" "(∑ i : Fin b, (2 * z i - 1) ^ 2) = (b : ℤ) + 1 ↔ ∀ i, z i = 0 ∨ z i = 1 := by"
check "coset_nearest_bound" "$C" "((lineCount q : ℚ) / 4 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧" "((lineCount q : ℚ) / 2 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧"
check "sum_zOf_value" "PDLattice/Frame.lean" "∑ ℓ, zOf N w ℓ = ((q : ℚ) ^ 2 + q + 1) * ∑ P, w P := by" "∑ ℓ, zOf N w ℓ = ((q : ℚ) ^ 2 + q + 2) * ∑ P, w P := by"
check "N_mul_NT_value" "PDLattice/Frame.lean" "= (q * (q + 1) : ℤ) • (1 : Matrix P P ℤ) + Matrix.of (fun _ _ : P => (1 : ℤ)) := by" "= (q * (q + 2) : ℤ) • (1 : Matrix P P ℤ) + Matrix.of (fun _ _ : P => (1 : ℤ)) := by"
check "residues_determine_disjunct" "PDLattice/Arith.lean" "n = m ∨ n = m + (p ^ 2 + p) ∨ m = n + (p ^ 2 + p) := by" "n = m ∨ n = m + (p ^ 2 + p) := by"
if [ "$FAILED" -eq 0 ]; then
  echo "ALL 6 TAMPERING TESTS REJECTED"
else
  echo "TAMPERING TESTS FAILED"; exit 1
fi
