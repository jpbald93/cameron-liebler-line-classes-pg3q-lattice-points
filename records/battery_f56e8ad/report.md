# leancheck — paperd_lean (2026-12-22 19:34 UTC)

- path: $HOME/paperd_lean
- HEAD: f56e8adf40f4ce2169e6ee4ae02ddbe2522d35bc
- uncommitted entries: 1

## Layers 1-2 — gate and tamper
```
PASS (38 declarations, standard axioms only)
ok cube_dist_bound rejected
ok cube_dist_eq_iff rejected
ok coset_nearest_bound rejected
ok sum_zOf_value rejected
ok N_mul_NT_value rejected
ok residues_determine_disjunct rejected
ALL 6 TAMPERING TESTS REJECTED
```
## Layers 4,5,8 — mutations, contradiction probe, satisfiability
# Lean statement audit (compute host)

Generated 2026-12-22 19:45 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 41, "mut": 162, "killed": 159, "surv": 3, "tout": 1, "contra": 0, "sat": 33, "unres": 8, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## paperd_lean
- theorems: 41
- step 1 mutants: 162 | killed 158 | killed-timeout 1 | SURVIVED 3 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 39 | no-hyp 2 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 33 | unresolved 8 | stmt-invalid 0 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 0 [0 of them not certified by step 2b] | rejected claims 0
  - SURVIVED detail: 
  - SURVIVOR `det_exponent_nonneg` [lit2->3@5]: `2 * C p ≤ pointCount p - 1` -> `3 * C p ≤ pointCount p - 1`
  - killed by timeout `bridge_coset_nearest` [lit1->2@68] (heartbeat limit)
  - SURVIVED detail: own proof compiled; downstream errors at lines [44, 61]
  - SURVIVOR `cube_term_ge` [lit2->3@12]: `(1 : ℤ) ≤ (2 * t - 1) ^ 2` -> `(1 : ℤ) ≤ (3 * t - 1) ^ 2`
  - SURVIVED detail: 
  - SURVIVOR `coset_nearest` [lit4->5@26]: `((lineCount q : ℚ) / 4 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) = (lineCount q : ℚ) / 4 ↔` -> `((lineCount q : ℚ) / 5 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) = (lineCount q : ℚ) / 4 ↔`
  - needs manual satisfiability check: `bridge_star_chi` (unresolved)
  - needs manual satisfiability check: `bridge_N_mul_NT` (unresolved)
  - needs manual satisfiability check: `bridge_weight_formula` (unresolved)
  - needs manual satisfiability check: `bridge_radius_shift` (unresolved)
  - needs manual satisfiability check: `bridge_coset_nearest` (unresolved)
  - needs manual satisfiability check: `star_chi` (unresolved)
  - needs manual satisfiability check: `N_mul_NT` (unresolved)
  - needs manual satisfiability check: `r_dvd_sum_of_orbits` (unresolved)
  - no mutants generated (manual look): bridge_congruence_b_int, bridge_r_dvd_sum_of_orbits, congruence_b_int, r_dvd_sum_of_orbits

## Layers 6,9 — hypothesis ablation and bridge inventory
# gap checks (ablation + bridge inventory)

## hypothesis ablation
jobs 83 | UNUSED 0 | NEEDED 83 | SKIP 0 | timeout 0 | bad-control decls 0


see inventory.md for the definition table
## Layer 7 — unused-variable linter
linter (library): 0 warnings in 4 files
linter (scratch): 0 warnings in 0 files

## Verdict
| check | result |
|---|---|
| gate (layer 1) | PASS (38 declarations, standard axioms only) |
| tamper (layer 2) | 6/6 planted defects rejected, ALL TAMPERING TESTS REJECTED |
| baseline build | 4 of 4 files ok |
| conclusion mutations (layer 4) | **159/162 rejected** (158 by error, 1 by timeout/heartbeat); 3 SURVIVED, 0 unattributed |
| contradiction probe (layer 5) | 0 contradictory, 39 probed ok — no-hyp 2 |
| satisfiability (layer 8) | 33/41 certified [22 with hypotheses, 11 hypothesis-free binders, 0 closed], 8 unresolved, 0 stmt-invalid |
| satisfiability by linked hand-written witness (layer 8b, separate) | 0 theorems linked (0 not certified by layer 8); 0 rejected claims; layer 8 + 8b: 33/41 credited, 8 unresolved |
| hypothesis ablation (layer 6) | 83 needed, **0 unused**, 0 skipped, 0 timeout; bad controls 0 |
| linter, library (layer 7) | 0 warnings in 4 files |
| linter, scratch (layer 7) | 0 warnings in 0 files |
| bridge inventory (layer 9) | 8 notions, 1 has-bridge, 7 NO-BRIDGE (see inventory.md) |

mutation survivors (classify by hand): `det_exponent_nonneg` [lit2->3@5] ; `cube_term_ge` [lit2->3@12] own proof compiled; downstream errors at lines [44, 61]; `coset_nearest` [lit4->5@26] 

satisfiability not certified (recorded as unresolved, not success): `bridge_star_chi` (unresolved), `bridge_N_mul_NT` (unresolved), `bridge_weight_formula` (unresolved), `bridge_radius_shift` (unresolved), `bridge_coset_nearest` (unresolved), `star_chi` (unresolved), `N_mul_NT` (unresolved), `r_dvd_sum_of_orbits` (unresolved)
LEANCHECK DONE Tue Dec 22 07:50:10 PM UTC 2026
