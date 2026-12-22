import PDLattice.Bridge

/-!
# `PDLattice.Sat`: non-vacuity witnesses (layer 8b)

Closed applications of the statements whose hypothesis-satisfiability (layer 8) is left to the
model-witness search or unresolved there. Each `*_sat` theorem applies the statement at concrete
data (`P = L = Fin 1`, `N ≡ 1`, `q = 0`, `w = 0`; `q = 0`, `x = 1`, `z = 1` for the coset
statements; `b = 1`, `z = 0`, `p = 0` for the radius shift) and discharges every hypothesis, so
the hypotheses are jointly satisfiable; the layer-8b probe credits the link (SAT-BY-WITNESS,
separate from SAT-CERTIFIED).
-/

open Finset Matrix
open scoped BigOperators

namespace PDLattice

/-- The table `N ≡ 1` on `Fin 1 × Fin 1` (one point on one line, `q = 0`). -/
def satN : Fin 1 → Fin 1 → ℕ := fun _ _ => 1

/-- The zero weight on `Fin 1`. -/
def satW : Fin 1 → ℚ := fun _ => 0

/-- The vector `1` on `Fin (lineCount 0)` (`q = 0`, `x = 1`). -/
def satZ : Fin (lineCount 0) → ℤ := fun _ => 1

/-! ### Cube statements: `radius_shift`, `coset_nearest` -/

theorem radius_shift_sat :
    ∑ i : Fin 1, (((fun _ : Fin 1 => (0 : ℤ)) i : ℚ) - 1 / 2) ^ 2
      = ∑ i : Fin 1, (((fun _ : Fin 1 => (0 : ℤ)) i : ℚ) - 0) ^ 2
          + ((1 : ℕ) : ℚ) * (0 - 1 / 2) ^ 2 :=
  radius_shift 1 (z := fun _ : Fin 1 => (0 : ℤ)) (p := 0) (by simp)

theorem bridge_radius_shift_sat :
    ∑ i : Fin 1, (((fun _ : Fin 1 => (0 : ℤ)) i : ℚ) - 1 / 2) ^ 2
      = ∑ i : Fin 1, (((fun _ : Fin 1 => (0 : ℤ)) i : ℚ) - 0) ^ 2
          + ((1 : ℕ) : ℚ) * (0 - 1 / 2) ^ 2 :=
  bridge_radius_shift 1 (z := fun _ : Fin 1 => (0 : ℤ)) (p := 0) (by simp)

theorem coset_nearest_sat :
    ((lineCount 0 : ℚ) / 4 ≤ ∑ i : Fin (lineCount 0), ((satZ i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount 0), ((satZ i : ℚ) - 1 / 2) ^ 2) = (lineCount 0 : ℚ) / 4 ↔
        ∀ i, satZ i = 0 ∨ satZ i = 1) ∧
      ((∑ i, ((satZ i : ℚ) - (1 : ℚ) / (((0 : ℕ) : ℚ) ^ 2 + 1)) ^ 2)
        = (lineCount 0 : ℚ) * ((1 : ℚ) / (((0 : ℕ) : ℚ) ^ 2 + 1)) *
            (1 - (1 : ℚ) / (((0 : ℕ) : ℚ) ^ 2 + 1)) ↔ ∀ i, satZ i = 0 ∨ satZ i = 1) :=
  coset_nearest 0 1 (z := satZ) (by simp [satZ, lineCount])

theorem bridge_coset_nearest_sat :
    ((lineCount 0 : ℚ) / 4 ≤ ∑ i : Fin (lineCount 0), ((satZ i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount 0), ((satZ i : ℚ) - 1 / 2) ^ 2) = (lineCount 0 : ℚ) / 4 ↔
        ∀ i, satZ i = 0 ∨ satZ i = 1) ∧
      ((∑ i, ((satZ i : ℚ) - (1 : ℚ) / (((0 : ℕ) : ℚ) ^ 2 + 1)) ^ 2)
        = (lineCount 0 : ℚ) * ((1 : ℚ) / (((0 : ℕ) : ℚ) ^ 2 + 1)) *
            (1 - (1 : ℚ) / (((0 : ℕ) : ℚ) ^ 2 + 1)) ↔ ∀ i, satZ i = 0 ∨ satZ i = 1) :=
  bridge_coset_nearest 0 1 (z := satZ) (by simp [satZ, lineCount])

/-! ### Frame statements -/

theorem sum_zOf_sat :
    ∑ ℓ : Fin 1, zOf satN satW ℓ
      = (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) * ∑ P : Fin 1, satW P :=
  sum_zOf satN satW 0 (by intro P; simp [satN])

theorem bridge_sum_zOf_sat :
    ∑ ℓ : Fin 1, bridge_zOf satN satW ℓ
      = (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) * ∑ P : Fin 1, satW P :=
  bridge_sum_zOf satN satW 0 (by intro P; simp [satN])

theorem chi_eq_sat :
    (∑ ℓ : Fin 1, zOf satN satW ℓ) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1)
      = ∑ P : Fin 1, satW P :=
  chi_eq satN satW 0 (by intro P; simp [satN])

theorem bridge_chi_eq_sat :
    (∑ ℓ : Fin 1, bridge_zOf satN satW ℓ) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1)
      = ∑ P : Fin 1, satW P :=
  bridge_chi_eq satN satW 0 (by intro P; simp [satN])

theorem spread_sum_sat :
    ∑ ℓ ∈ ({0} : Finset (Fin 1)), zOf satN satW ℓ = ∑ P : Fin 1, satW P :=
  spread_sum satN satW {0} (by intro P; simp [satN])

theorem bridge_spread_sum_sat :
    ∑ ℓ ∈ ({0} : Finset (Fin 1)), bridge_zOf satN satW ℓ = ∑ P : Fin 1, satW P :=
  bridge_spread_sum satN satW {0} (by intro P; simp [satN])

theorem star_chi_sat :
    (∑ ℓ : Fin 1, (satN 0 ℓ : ℚ)) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) = 1 :=
  star_chi satN (0 : Fin 1) 0 (by intro P; simp [satN])

theorem bridge_star_chi_sat :
    (∑ ℓ : Fin 1, (satN 0 ℓ : ℚ)) / (((0 : ℕ) : ℚ) ^ 2 + 0 + 1) = 1 :=
  bridge_star_chi satN (0 : Fin 1) 0 (by intro P; simp [satN])

theorem N_mul_NT_sat :
    incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ)) :=
  N_mul_NT satN 0 (by intro P; simp [satN])
    (by intro P R h; exact absurd (Subsingleton.elim P R) h)
    (by intro P ℓ; exact Or.inr rfl)

theorem bridge_N_mul_NT_sat :
    incMatrix satN * (incMatrix satN)ᵀ
      = ((0 : ℕ) * ((0 : ℕ) + 1) : ℤ) • (1 : Matrix (Fin 1) (Fin 1) ℤ)
        + Matrix.of (fun _ _ : Fin 1 => (1 : ℤ)) :=
  bridge_N_mul_NT satN 0 (by intro P; simp [satN])
    (by intro P R h; exact absurd (Subsingleton.elim P R) h)
    (by intro P ℓ; exact Or.inr rfl)

theorem N_mulVec_zOf_sat :
    (fun P : Fin 1 => ∑ ℓ : Fin 1, (satN P ℓ : ℚ) * zOf satN satW ℓ)
      = fun P : Fin 1 => ((0 : ℕ) : ℚ) * (((0 : ℕ) : ℚ) + 1) * satW P
          + ∑ P : Fin 1, satW P :=
  N_mulVec_zOf satN 0 (by intro P; simp [satN])
    (by intro P R h; exact absurd (Subsingleton.elim P R) h)
    (by intro P ℓ; exact Or.inr rfl) satW

theorem bridge_weight_formula_sat :
    (fun P : Fin 1 => ∑ ℓ : Fin 1, (satN P ℓ : ℚ) * bridge_zOf satN satW ℓ)
      = fun P : Fin 1 => ((0 : ℕ) : ℚ) * (((0 : ℕ) : ℚ) + 1) * satW P
          + ∑ P : Fin 1, satW P :=
  bridge_weight_formula satN 0 (by intro P; simp [satN])
    (by intro P R h; exact absurd (Subsingleton.elim P R) h)
    (by intro P ℓ; exact Or.inr rfl) satW

theorem r_dvd_sum_of_orbits_sat :
    ((1 : ℕ) : ℤ) ∣ ∑ x : Fin 1, (fun _ : Fin 1 => (0 : ℤ)) x :=
  r_dvd_sum_of_orbits 1 1 (fun _ : Fin 1 => (0 : Fin 1)) (fun _ => (0 : ℤ)) (fun _ => (0 : ℤ))
    (by intro x; rfl) (by intro j; fin_cases j; simp)

theorem bridge_r_dvd_sum_of_orbits_sat :
    ((1 : ℕ) : ℤ) ∣ ∑ x : Fin 1, (fun _ : Fin 1 => (0 : ℤ)) x :=
  bridge_r_dvd_sum_of_orbits 1 1 (fun _ : Fin 1 => (0 : Fin 1)) (fun _ => (0 : ℤ)) (fun _ => (0 : ℤ))
    (by intro x; rfl) (by intro j; fin_cases j; simp)

/-! ### Arithmetic statements -/

theorem residues_determine_sat :
    (0 : ℕ) = 0 ∨ (0 : ℕ) = 0 + (2 ^ 2 + 2) ∨ (0 : ℕ) = 0 + (2 ^ 2 + 2) :=
  residues_determine 2 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

theorem bridge_residues_determine_sat :
    (0 : ℕ) = 0 ∨ (0 : ℕ) = 0 + (2 ^ 2 + 2) ∨ (0 : ℕ) = 0 + (2 ^ 2 + 2) :=
  bridge_residues_determine 2 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end PDLattice
