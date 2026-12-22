import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# `PDLattice.Cube`: the cube-distance arithmetic of Proposition 2.2

For an integer vector `z : Fin b → ℤ`:
* `cube_dist_any`: `Σ_i (2 z_i - 1)^2 ≥ b` (`4 |z - ½1|^2 ≥ b`), and
* `cube_dist_eq_iff_any`: equality holds exactly for 0/1 vectors;
* `radius_shift`: on a slice `Σ z_i = b p`, `|z - ½1|² = |z - p1|² + b (p - ½)^2`;
* `coset_nearest`: for `b = (q²+1)(q²+q+1)`, `x : ℕ` and `Σ z_i = x (q²+q+1)` (the slice
  of Proposition 2.2 for a vector of parameter `x`): the bound `b/4` and the two equality
  tests (`b/4` and `b p_x(1-p_x)`); the `p_x`-inequality is not a conjunct.

These are the arithmetic statements only: the existence of the coset `x 1_{star(P0)} + L'`
is not formalised here (nor in `PDLattice.Frame`), and no attainment claim is made here.
(The Lean `x` is a natural number.)
-/

open Finset
open scoped BigOperators

namespace PDLattice

/-- `b = (q²+1)(q²+q+1)`: the number of lines of PG(3,q). -/
def lineCount (q : ℕ) : ℕ := (q ^ 2 + 1) * (q ^ 2 + q + 1)

/-- `v = q³+q²+q+1`: the number of points of PG(3,q). -/
def pointCount (q : ℕ) : ℕ := q ^ 3 + q ^ 2 + q + 1

lemma cube_term_ge (t : ℤ) : (1 : ℤ) ≤ (2 * t - 1) ^ 2 := by
  have h : 0 ≤ t * (t - 1) := by
    by_cases ht : 1 ≤ t
    · exact mul_nonneg (by omega) (by omega)
    · have ht2 : t ≤ 0 := by omega
      exact mul_nonneg_of_nonpos_of_nonpos ht2 (by omega)
  nlinarith

/-- The lower bound: `4 |z - ½1|² = Σ (2 z_i - 1)² ≥ b` in `ℤ`. -/
theorem cube_dist_any (b : ℕ) (z : Fin b → ℤ) :
    (b : ℤ) ≤ ∑ i : Fin b, (2 * z i - 1) ^ 2 := by
  calc (b : ℤ) = ∑ _i : Fin b, (1 : ℤ) := by simp
    _ ≤ ∑ i : Fin b, (2 * z i - 1) ^ 2 :=
        Finset.sum_le_sum (fun i _ => cube_term_ge (z i))

lemma sq_eq_one_iff_binary (t : ℤ) : (2 * t - 1) ^ 2 = 1 ↔ t = 0 ∨ t = 1 := by
  constructor
  · intro h
    have h0 : t * (t - 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp h0 with h1 | h1
    · left; exact h1
    · right; omega
  · rintro (rfl | rfl) <;> norm_num

/-- The equality test: equality in the lower bound holds exactly for 0/1 vectors. -/
theorem cube_dist_eq_iff_any (b : ℕ) (z : Fin b → ℤ) :
    (∑ i : Fin b, (2 * z i - 1) ^ 2) = (b : ℤ) ↔ ∀ i, z i = 0 ∨ z i = 1 := by
  constructor
  · intro h i
    have hnonneg : ∀ j ∈ (Finset.univ : Finset (Fin b)),
        (0 : ℤ) ≤ (2 * z j - 1) ^ 2 - 1 := fun j _ => by linarith [cube_term_ge (z j)]
    have hzero : ∑ j : Fin b, ((2 * z j - 1) ^ 2 - 1) = 0 := by
      rw [Finset.sum_sub_distrib, h]; simp
    have hi := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).mp hzero i (Finset.mem_univ i)
    exact (sq_eq_one_iff_binary (z i)).mp (by linarith)
  · intro hb
    have h1 : ∀ i, (2 * z i - 1) ^ 2 = 1 := fun i => (sq_eq_one_iff_binary (z i)).mpr (hb i)
    simp [h1]

/-- `4 * Σ (z_i - 1/2)^2 = Σ (2 z_i - 1)^2` in `ℚ`. -/
lemma four_radius (b : ℕ) (z : Fin b → ℤ) :
    (4 : ℚ) * ∑ i : Fin b, ((z i : ℚ) - 1 / 2) ^ 2
      = ∑ i : Fin b, (2 * (z i : ℚ) - 1) ^ 2 := by
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

lemma cast_cube_sum (b : ℕ) (z : Fin b → ℤ) :
    ((∑ i : Fin b, (2 * z i - 1) ^ 2 : ℤ) : ℚ)
      = ∑ i : Fin b, (2 * (z i : ℚ) - 1) ^ 2 := by
  rw [Int.cast_sum]
  apply Finset.sum_congr rfl
  intro i _
  push_cast
  ring

/-- The lower bound in squared-radius form in `ℚ`: `|z - ½1|² ≥ b/4`. -/
theorem cube_dist_rat (b : ℕ) (z : Fin b → ℤ) :
    (b : ℚ) ≤ 4 * ∑ i : Fin b, ((z i : ℚ) - 1 / 2) ^ 2 := by
  rw [four_radius, ← cast_cube_sum]
  exact_mod_cast cube_dist_any b z

/-- Equality in `cube_dist_rat` holds exactly for 0/1 vectors. -/
theorem cube_dist_rat_eq_iff (b : ℕ) (z : Fin b → ℤ) :
    (4 : ℚ) * ∑ i : Fin b, ((z i : ℚ) - 1 / 2) ^ 2 = (b : ℚ) ↔ ∀ i, z i = 0 ∨ z i = 1 := by
  rw [four_radius, ← cast_cube_sum]
  constructor
  · intro h
    exact (cube_dist_eq_iff_any b z).mp (by exact_mod_cast h)
  · intro h
    exact_mod_cast (cube_dist_eq_iff_any b z).mpr h

/-- On the slice `Σ z_i = b p`: `|z - ½1|² = |z - p1|² + b (p - ½)^2` (Proposition 2.2). -/
theorem radius_shift (b : ℕ) {z : Fin b → ℤ} {p : ℚ}
    (hsum : ∑ i : Fin b, (z i : ℚ) = (b : ℚ) * p) :
    ∑ i : Fin b, ((z i : ℚ) - 1 / 2) ^ 2
      = ∑ i : Fin b, ((z i : ℚ) - p) ^ 2 + (b : ℚ) * (p - 1 / 2) ^ 2 := by
  have hterm : ∀ i : Fin b,
      ((z i : ℚ) - 1 / 2) ^ 2
        = ((z i : ℚ) - p) ^ 2 + 2 * (p - 1 / 2) * ((z i : ℚ) - p) + (p - 1 / 2) ^ 2 := by
    intro i; ring
  rw [Finset.sum_congr rfl (fun i _ => hterm i)]
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib]
  have hzero : ∑ i : Fin b, ((z i : ℚ) - p) = 0 := by
    rw [Finset.sum_sub_distrib, hsum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    ring
  have hcross : ∑ i : Fin b, 2 * (p - 1 / 2) * ((z i : ℚ) - p) = 0 := by
    rw [← Finset.mul_sum, hzero, mul_zero]
  rw [hcross, add_zero]
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]

/-- Proposition 2.2 for a vector of parameter `x`: on `Σ z_i = x (q²+q+1) = b p_x`
with `p_x = x/(q²+1)`, the bound `|z - ½1|² ≥ b/4` holds and equality is exactly the 0/1
condition; equivalently `|z - p_x 1|² ≥ b p_x (1 - p_x)`. -/
theorem coset_nearest (q x : ℕ) {z : Fin (lineCount q) → ℤ}
    (hsum : ∑ i, (z i : ℚ) = (x : ℚ) * ((q : ℚ) ^ 2 + q + 1)) :
    ((lineCount q : ℚ) / 4 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) = (lineCount q : ℚ) / 4 ↔
        ∀ i, z i = 0 ∨ z i = 1) ∧
      ((∑ i, ((z i : ℚ) - (x : ℚ) / ((q : ℚ) ^ 2 + 1)) ^ 2)
        = (lineCount q : ℚ) * ((x : ℚ) / ((q : ℚ) ^ 2 + 1)) *
            (1 - (x : ℚ) / ((q : ℚ) ^ 2 + 1)) ↔ ∀ i, z i = 0 ∨ z i = 1) := by
  have hb : (lineCount q : ℚ) = ((q : ℚ) ^ 2 + 1) * ((q : ℚ) ^ 2 + q + 1) := by
    unfold lineCount; push_cast; ring
  have hslice : ∑ i : Fin (lineCount q), (z i : ℚ)
      = (lineCount q : ℚ) * ((x : ℚ) / ((q : ℚ) ^ 2 + 1)) := by
    rw [hsum, hb]; field_simp; try ring
  have hdist := cube_dist_rat (lineCount q) z
  have hdist_eq := cube_dist_rat_eq_iff (lineCount q) z
  refine ⟨by linarith, ⟨?_, ?_⟩⟩
  · constructor
    · intro h; exact hdist_eq.mp (by linarith)
    · intro h; linarith [hdist_eq.mpr h]
  · set p : ℚ := (x : ℚ) / ((q : ℚ) ^ 2 + 1) with hp
    have hshift := radius_shift (lineCount q) (z := z) (p := p) hslice
    have key : (4 : ℚ) * ∑ i, ((z i : ℚ) - p) ^ 2 - 4 * (lineCount q : ℚ) * p * (1 - p)
        = 4 * ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2 - (lineCount q : ℚ) := by
      rw [hshift]; ring
    constructor
    · intro h
      have h4 : (4 : ℚ) * ∑ i, ((z i : ℚ) - p) ^ 2 = 4 * (lineCount q : ℚ) * p * (1 - p) := by
        rw [h]; ring
      exact hdist_eq.mp (by linarith)
    · intro h
      have h4 : (4 : ℚ) * ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2
          = (lineCount q : ℚ) := hdist_eq.mpr h
      have h0 : (4 : ℚ) * ∑ i, ((z i : ℚ) - p) ^ 2
          - 4 * (lineCount q : ℚ) * p * (1 - p) = 0 := by linarith
      have h1 : (4 : ℚ) * (∑ i, ((z i : ℚ) - p) ^ 2
          - (lineCount q : ℚ) * p * (1 - p)) = 0 := by linarith
      rcases mul_eq_zero.mp h1 with h3 | h3
      · norm_num at h3
      · linarith

end PDLattice
