import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
import PDLattice.Cube

/-!
# `PDLattice.Frame`: the point–line incidence arithmetic of Sections 2–3

An abstract finite point–line incidence table `N : P → L → ℕ` (values 0/1), with `q²+q+1`
lines through every point and `1` line through two distinct points (the two counts used):
* `sum_zOf` (Lemma 2.1): for `z_ℓ = Σ_P w_P N_{Pℓ}` (i.e. `z = Nᵀ w`),
  `Σ_ℓ z_ℓ = (q²+q+1) Σ_P w_P`; `chi_eq` gives `χ(z) = Σ_P w_P`;
* `spread_sum` (Lemma 2.1): if `S` is a set of lines meeting every point once (a spread),
  `Σ_{ℓ∈S} z_ℓ = Σ_P w_P`;
* `star_zOf`: the incidence vector of `star(P0)` is `Nᵀ e_{P0}` and has `χ = 1`;
* `N_mul_NT`: `N Nᵀ = q(q+1) I + J`;
* `N_mulVec_zOf` (Lemma 2.4): `N z = q(q+1) w + (Σ w) 1`;
* `r_dvd_sum_of_orbits` (Lemma 2.4, divisibility step): an integer vector constant on the
  orbits of a fixed-point-free permutation of prime order `r` has a total sum divisible by `r`.
-/

open Finset Matrix
open scoped BigOperators

namespace PDLattice

/-- `z_ℓ = Σ_P w_P N_{P ℓ}`: the vector `z = Nᵀ w` of Lemma 2.1. -/
def zOf {P L : Type*} [Fintype P] (N : P → L → ℕ) (w : P → ℚ) (ℓ : L) : ℚ :=
  ∑ P, w P * (N P ℓ : ℚ)

/-- Lemma 2.1 (first identity): `Σ_ℓ z_ℓ = (q²+q+1) Σ_P w_P` when every point lies on
`q²+q+1` lines. -/
theorem sum_zOf {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (w : P → ℚ) (q : ℕ)
    (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1) :
    ∑ ℓ, zOf N w ℓ = ((q : ℚ) ^ 2 + q + 1) * ∑ P, w P := by
  have h1 : ∀ P, ∑ ℓ, w P * (N P ℓ : ℚ) = w P * ((q : ℚ) ^ 2 + q + 1) := by
    intro P
    rw [← Finset.mul_sum]
    have h2 : (∑ ℓ, (N P ℓ : ℚ)) = ((q : ℚ) ^ 2 + q + 1) := by
      rw [← Nat.cast_sum, hpt P]; push_cast; ring
    rw [h2]
  simp only [zOf]
  rw [Finset.sum_comm]
  rw [Finset.sum_congr rfl (fun P _ => h1 P)]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro P _
  ring

/-- `χ(z) = Σ_P w_P` for `z = Nᵀ w` (Lemma 2.1). -/
theorem chi_eq {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (w : P → ℚ) (q : ℕ)
    (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1) :
    (∑ ℓ, zOf N w ℓ) / ((q : ℚ) ^ 2 + q + 1) = ∑ P, w P := by
  rw [sum_zOf N w q hpt]
  have hpos : ((q : ℚ) ^ 2 + q + 1) ≠ 0 := by positivity
  field_simp

/-- Lemma 2.1 (spread identity): if a set `S` of lines meets every point exactly once, then
`Σ_{ℓ∈S} z_ℓ = Σ_P w_P`. -/
theorem spread_sum {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (w : P → ℚ) (S : Finset L)
    (hS : ∀ P, ∑ ℓ ∈ S, N P ℓ = 1) :
    ∑ ℓ ∈ S, zOf N w ℓ = ∑ P, w P := by
  have h1 : ∀ P, ∑ ℓ ∈ S, w P * (N P ℓ : ℚ) = w P := by
    intro P
    rw [← Finset.mul_sum]
    have h2 : (∑ ℓ ∈ S, (N P ℓ : ℚ)) = 1 := by
      rw [← Nat.cast_sum, hS P]; norm_num
    rw [h2]; ring
  simp only [zOf]
  rw [Finset.sum_comm]
  rw [Finset.sum_congr rfl (fun P _ => h1 P)]

/-- The incidence vector of `star(P0)` is `zOf N e_{P0}`. -/
theorem star_zOf {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P] (N : P → L → ℕ) (P0 : P) (ℓ : L) :
    zOf N (fun P => if P = P0 then (1 : ℚ) else 0) ℓ = (N P0 ℓ : ℚ) := by
  simp only [zOf]
  rw [Finset.sum_eq_single P0]
  · simp
  · intro P _ hP; simp [hP]
  · intro h; exact absurd (Finset.mem_univ P0) h

/-- The incidence vector of a star has `χ = 1`: `Σ_ℓ N_{P0 ℓ} = q²+q+1`. -/
theorem star_chi {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (P0 : P) (q : ℕ)
    (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1) :
    (∑ ℓ, (N P0 ℓ : ℚ)) / ((q : ℚ) ^ 2 + q + 1) = 1 := by
  have h2 : (∑ ℓ, (N P0 ℓ : ℚ)) = ((q : ℚ) ^ 2 + q + 1) := by
    rw [← Nat.cast_sum, hpt P0]; push_cast; ring
  rw [h2]
  have hpos : ((q : ℚ) ^ 2 + q + 1) ≠ 0 := by positivity
  field_simp

/-- The incidence matrix `N` over `ℤ`. -/
def incMatrix {P L : Type*} (N : P → L → ℕ) : Matrix P L ℤ :=
  Matrix.of (fun P ℓ => (N P ℓ : ℤ))

/-- `N Nᵀ = q(q+1) I + J`: the diagonal entry is the number `q²+q+1` of lines through a point,
the off-diagonal entry is `1` (a unique line through two distinct points). -/
theorem N_mul_NT {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P] (N : P → L → ℕ) (q : ℕ)
    (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1)
    (hpair : ∀ P R, P ≠ R → ∑ ℓ, N P ℓ * N R ℓ = 1)
    (h01 : ∀ P ℓ, N P ℓ = 0 ∨ N P ℓ = 1) :
    incMatrix N * (incMatrix N)ᵀ
      = (q * (q + 1) : ℤ) • (1 : Matrix P P ℤ) + Matrix.of (fun _ _ : P => (1 : ℤ)) := by
  ext P R
  rw [Matrix.mul_apply]
  by_cases hPR : P = R
  · subst hPR
    simp only [Matrix.transpose_apply, incMatrix, Matrix.of_apply, Matrix.add_apply,
      Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
    have hsq : ∀ ℓ, (N P ℓ : ℤ) * (N P ℓ : ℤ) = (N P ℓ : ℤ) := by
      intro ℓ; rcases h01 P ℓ with h | h <;> simp [h]
    rw [Finset.sum_congr rfl (fun ℓ _ => hsq ℓ)]
    have hc : (∑ ℓ, (N P ℓ : ℤ)) = ((q ^ 2 + q + 1 : ℕ) : ℤ) := by
      rw [← Nat.cast_sum, hpt P]
    rw [hc]; push_cast; ring
  · simp only [Matrix.transpose_apply, incMatrix, Matrix.of_apply, Matrix.add_apply,
      Matrix.smul_apply, Matrix.one_apply, if_neg hPR, mul_zero, zero_add, smul_eq_mul]
    have hc : (∑ ℓ, (N P ℓ : ℤ) * (N R ℓ : ℤ)) = 1 := by
      have hcast : ((∑ ℓ, N P ℓ * N R ℓ : ℕ) : ℤ) = ∑ ℓ, (N P ℓ : ℤ) * (N R ℓ : ℤ) := by
        rw [Nat.cast_sum]; apply Finset.sum_congr rfl; intro ℓ _; push_cast; ring
      rw [← hcast, hpair P R hPR]; norm_num
    exact hc

/-- Lemma 2.4: `N z = q(q+1) w + χ(z) 1` for `z = Nᵀ w` (with `χ(z) = Σ_P w_P`). -/
theorem N_mulVec_zOf {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P] (N : P → L → ℕ) (q : ℕ)
    (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1)
    (hpair : ∀ P R, P ≠ R → ∑ ℓ, N P ℓ * N R ℓ = 1)
    (h01 : ∀ P ℓ, N P ℓ = 0 ∨ N P ℓ = 1) (w : P → ℚ) :
    (fun P => ∑ ℓ, (N P ℓ : ℚ) * zOf N w ℓ)
      = fun P => (q : ℚ) * (q + 1) * w P + ∑ P, w P := by
  funext P
  have hexp : ∑ ℓ, (N P ℓ : ℚ) * zOf N w ℓ
      = ∑ R, w R * (∑ ℓ, (N P ℓ : ℚ) * (N R ℓ : ℚ)) := by
    simp only [zOf]
    calc ∑ ℓ, (N P ℓ : ℚ) * (∑ R, w R * (N R ℓ : ℚ))
        = ∑ ℓ, ∑ R, (N P ℓ : ℚ) * (w R * (N R ℓ : ℚ)) := by
            apply Finset.sum_congr rfl; intro ℓ _; rw [Finset.mul_sum]
      _ = ∑ R, ∑ ℓ, (N P ℓ : ℚ) * (w R * (N R ℓ : ℚ)) := Finset.sum_comm
      _ = ∑ R, w R * ∑ ℓ, (N P ℓ : ℚ) * (N R ℓ : ℚ) := by
            apply Finset.sum_congr rfl; intro R _
            rw [Finset.mul_sum]
            apply Finset.sum_congr rfl; intro ℓ _; ring
  have hinner : ∀ R, (∑ ℓ, (N P ℓ : ℚ) * (N R ℓ : ℚ))
      = if R = P then ((q : ℚ) ^ 2 + q + 1) else 1 := by
    intro R
    by_cases hRP : R = P
    · subst hRP
      rw [if_pos rfl]
      have hsq : ∀ ℓ, (N R ℓ : ℚ) * (N R ℓ : ℚ) = (N R ℓ : ℚ) := by
        intro ℓ; rcases h01 R ℓ with h | h <;> simp [h]
      rw [Finset.sum_congr rfl (fun ℓ _ => hsq ℓ)]
      have hc : (∑ ℓ, (N R ℓ : ℚ)) = ((q : ℚ) ^ 2 + q + 1) := by
        rw [← Nat.cast_sum, hpt R]; push_cast; ring
      rw [hc]
    · rw [if_neg hRP]
      have hc : (∑ ℓ, (N P ℓ : ℚ) * (N R ℓ : ℚ)) = 1 := by
        have hcast : ((∑ ℓ, N P ℓ * N R ℓ : ℕ) : ℚ) = ∑ ℓ, (N P ℓ : ℚ) * (N R ℓ : ℚ) := by
          rw [Nat.cast_sum]; apply Finset.sum_congr rfl; intro ℓ _; push_cast; ring
        rw [← hcast, hpair P R (Ne.symm hRP)]; norm_num
      rw [hc]
  rw [hexp]
  simp_rw [hinner]
  -- `Σ_R w R * (if R = P then q²+q+1 else 1)`
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ P)]
  have hErase : ∑ R ∈ Finset.univ.erase P, w R * (if R = P then ((q : ℚ) ^ 2 + q + 1) else 1)
      = ∑ R ∈ Finset.univ.erase P, w R := by
    apply Finset.sum_congr rfl
    intro R hR
    rw [if_neg (Finset.ne_of_mem_erase hR)]
    ring
  rw [hErase, Finset.sum_erase_eq_sub (Finset.mem_univ P)]
  simp only [if_true]
  ring

/-- Lemma 2.4 (divisibility step): if `u : X → ℤ` is constant on the fibres of a map
`f : X → Fin k` and every fibre has `r` elements, then `r` divides `Σ u` (for the orbits of a
fixed-point-free automorphism of prime order `r` every orbit has size `r`). -/
theorem r_dvd_sum_of_orbits {X : Type*} [Fintype X] [DecidableEq X] (r k : ℕ)
    (f : X → Fin k) (u : X → ℤ) (v : Fin k → ℤ)
    (hu : ∀ x, u x = v (f x))
    (hcard : ∀ j, (Finset.univ.filter (fun x => f x = j)).card = r) :
    (r : ℤ) ∣ ∑ x, u x := by
  rw [← Finset.sum_fiberwise (s := Finset.univ) (g := f) (f := u)]
  have hinner : ∀ j : Fin k,
      ∑ x ∈ Finset.univ.filter (fun x => f x = j), u x = (r : ℤ) * v j := by
    intro j
    rw [Finset.sum_congr rfl (fun x hx => by
      rw [hu x, (Finset.mem_filter.mp hx).2])]
    rw [Finset.sum_const, hcard j, nsmul_eq_mul]
  rw [Finset.sum_congr rfl (fun j _ => hinner j)]
  rw [← Finset.mul_sum]
  exact dvd_mul_right _ _

end PDLattice
