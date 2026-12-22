# Lean statement audit (compute host)

Generated 2026-12-22 22:23 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 61, "mut": 256, "killed": 241, "surv": 15, "tout": 1, "contra": 0, "sat": 50, "unres": 11, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## paperd_lean
- theorems: 61
- step 1 mutants: 256 | killed 240 | killed-timeout 1 | SURVIVED 15 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 39 | no-hyp 22 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 50 | unresolved 11 | stmt-invalid 0 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 20 [11 of them not certified by step 2b] | rejected claims 0
  - SAT-BY-WITNESS `N_mulVec_zOf` <- `PDLattice.N_mulVec_zOf_sat` (route name, closed application 11/11 args)
  - SAT-BY-WITNESS `N_mul_NT` <- `PDLattice.N_mul_NT_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `bridge_N_mul_NT` <- `PDLattice.bridge_N_mul_NT_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `bridge_chi_eq` <- `PDLattice.bridge_chi_eq_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `bridge_coset_nearest` <- `PDLattice.bridge_coset_nearest_sat` (route name, closed application 4/4 args)
  - SAT-BY-WITNESS `bridge_r_dvd_sum_of_orbits` <- `PDLattice.bridge_r_dvd_sum_of_orbits_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `bridge_radius_shift` <- `PDLattice.bridge_radius_shift_sat` (route name, closed application 4/4 args)
  - SAT-BY-WITNESS `bridge_residues_determine` <- `PDLattice.bridge_residues_determine_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `bridge_spread_sum` <- `PDLattice.bridge_spread_sum_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `bridge_star_chi` <- `PDLattice.bridge_star_chi_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `bridge_sum_zOf` <- `PDLattice.bridge_sum_zOf_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `bridge_weight_formula` <- `PDLattice.bridge_weight_formula_sat` (route name, closed application 11/11 args)
  - SAT-BY-WITNESS `chi_eq` <- `PDLattice.chi_eq_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `coset_nearest` <- `PDLattice.coset_nearest_sat` (route name, closed application 4/4 args)
  - SAT-BY-WITNESS `r_dvd_sum_of_orbits` <- `PDLattice.r_dvd_sum_of_orbits_sat` (route name, closed application 10/10 args)
  - SAT-BY-WITNESS `radius_shift` <- `PDLattice.radius_shift_sat` (route name, closed application 4/4 args)
  - SAT-BY-WITNESS `residues_determine` <- `PDLattice.residues_determine_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `spread_sum` <- `PDLattice.spread_sum_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `star_chi` <- `PDLattice.star_chi_sat` (route name, closed application 8/8 args)
  - SAT-BY-WITNESS `sum_zOf` <- `PDLattice.sum_zOf_sat` (route name, closed application 8/8 args)
  - SURVIVED detail: 
  - SURVIVOR `det_exponent_nonneg` [lit2->3@5]: `2 * C p ≤ pointCount p - 1` -> `3 * C p ≤ pointCount p - 1`
  - killed by timeout `bridge_coset_nearest` [lit1->2@68] (heartbeat limit)
  - SURVIVED detail: own proof compiled; downstream errors at lines [44, 61]
  - SURVIVOR `cube_term_ge` [lit2->3@12]: `(1 : ℤ) ≤ (2 * t - 1) ^ 2` -> `(1 : ℤ) ≤ (3 * t - 1) ^ 2`
  - SURVIVED detail: 
  - SURVIVOR `coset_nearest` [lit4->5@26]: `((lineCount q : ℚ) / 4 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) = (lineCount q : ℚ) / 4 ↔` -> `((lineCount q : ℚ) / 5 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) = (lineCount q : ℚ) / 4 ↔`
  - SURVIVED detail: 
  - SURVIVOR `sum_zOf_sat` [lit2->3@59]: `∑ ℓ : Fin 1, zOf satN satW ℓ
      = (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) * ∑ P : Fin 1, satW P` -> `∑ ℓ : Fin 1, zOf satN satW ℓ
      = (((0 : ℕ) : ℚ) ^ 3 + 0 + 1) * ∑ P : Fin 1, satW P`
  - SURVIVED detail: 
  - SURVIVOR `bridge_sum_zOf_sat` [lit2->3@66]: `∑ ℓ : Fin 1, bridge_zOf satN satW ℓ
      = (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) * ∑ P : Fin 1, satW P` -> `∑ ℓ : Fin 1, bridge_zOf satN satW ℓ
      = (((0 : ℕ) : ℚ) ^ 3 + 0 + 1) * ∑ P : Fin 1, satW P`
  - SURVIVED detail: 
  - SURVIVOR `chi_eq_sat` [lit2->3@55]: `(∑ ℓ : Fin 1, zOf satN satW ℓ) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1)
      = ∑ P : Fin 1, satW P` -> `(∑ ℓ : Fin 1, zOf satN satW ℓ) / (((0 : ℕ) : ℚ) ^ 3 + 0 + 1)
      = ∑ P : Fin 1, satW P`
  - SURVIVED detail: 
  - SURVIVOR `bridge_chi_eq_sat` [lit2->3@62]: `(∑ ℓ : Fin 1, bridge_zOf satN satW ℓ) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1)
      = ∑ P : Fin 1, satW P` -> `(∑ ℓ : Fin 1, bridge_zOf satN satW ℓ) / (((0 : ℕ) : ℚ) ^ 3 + 0 + 1)
      = ∑ P : Fin 1, satW P`
  - SURVIVED detail: 
  - SURVIVOR `spread_sum_sat` [lit0->1@13]: `∑ ℓ ∈ ({0} : Finset (Fin 1)), zOf satN satW ℓ = ∑ P : Fin 1, satW P` -> `∑ ℓ ∈ ({1} : Finset (Fin 1)), zOf satN satW ℓ = ∑ P : Fin 1, satW P`
  - SURVIVED detail: 
  - SURVIVOR `bridge_spread_sum_sat` [lit0->1@13]: `∑ ℓ ∈ ({0} : Finset (Fin 1)), bridge_zOf satN satW ℓ = ∑ P : Fin 1, satW P` -> `∑ ℓ ∈ ({1} : Finset (Fin 1)), bridge_zOf satN satW ℓ = ∑ P : Fin 1, satW P`
  - SURVIVED detail: 
  - SURVIVOR `star_chi_sat` [lit0->1@25]: `(∑ ℓ : Fin 1, (satN 0 ℓ : ℚ)) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) = 1` -> `(∑ ℓ : Fin 1, (satN 1 ℓ : ℚ)) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) = 1`
  - SURVIVED detail: 
  - SURVIVOR `bridge_star_chi_sat` [lit0->1@25]: `(∑ ℓ : Fin 1, (satN 0 ℓ : ℚ)) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) = 1` -> `(∑ ℓ : Fin 1, (satN 1 ℓ : ℚ)) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) = 1`
  - SURVIVED detail: 
  - SURVIVOR `N_mul_NT_sat` [lit0->1@61]: `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))` -> `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((1 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))`
  - SURVIVED detail: 
  - SURVIVOR `N_mul_NT_sat` [lit1->2@70]: `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))` -> `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 2) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))`
  - SURVIVED detail: 
  - SURVIVOR `bridge_N_mul_NT_sat` [lit0->1@61]: `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))` -> `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((1 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))`
  - SURVIVED detail: 
  - SURVIVOR `bridge_N_mul_NT_sat` [lit1->2@70]: `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))` -> `incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 2) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ))`
  - no mutants generated (manual look): bridge_congruence_b_int, bridge_r_dvd_sum_of_orbits, congruence_b_int, r_dvd_sum_of_orbits

