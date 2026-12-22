import PDLattice.Cube
import PDLattice.Frame
import PDLattice.Arith

/-!
# `PDLattice.Bridge`: layer-10 definition bridges

Restatements of the local definitions and theorems under the names the paper uses in Sections
2, 3 and Remark 3.7 (the identification `z = Nᵀ w`, the weight `χ`, the spread identity, the
cube distance, the congruences). They connect the local definitions to the prose notions; they
do not formalise a finite-field model of PG(3,q).
-/

open Finset Matrix
open scoped BigOperators

namespace PDLattice

/-- `b = (q²+1)(q²+q+1)`, the number of lines of PG(3,q) (Proposition 2.2). -/
def bridge_lineCount (q : ℕ) : ℕ := lineCount q

/-- The weight `z = Nᵀ w` of Lemma 2.1: `z_ℓ = Σ_P w_P N_{Pℓ}`. -/
def bridge_zOf {P L : Type*} [Fintype P] (N : P → L → ℕ) (w : P → ℚ) (ℓ : L) : ℚ :=
  zOf N w ℓ

theorem bridge_sum_zOf {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (w : P → ℚ)
    (q : ℕ) (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1) :
    ∑ ℓ, bridge_zOf N w ℓ = ((q : ℚ) ^ 2 + q + 1) * ∑ P, w P :=
  sum_zOf N w q hpt

theorem bridge_chi_eq {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (w : P → ℚ)
    (q : ℕ) (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1) :
    (∑ ℓ, bridge_zOf N w ℓ) / ((q : ℚ) ^ 2 + q + 1) = ∑ P, w P :=
  chi_eq N w q hpt

theorem bridge_spread_sum {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (w : P → ℚ)
    (S : Finset L) (hS : ∀ P, ∑ ℓ ∈ S, N P ℓ = 1) :
    ∑ ℓ ∈ S, bridge_zOf N w ℓ = ∑ P, w P :=
  spread_sum N w S hS

theorem bridge_star_chi {P L : Type*} [Fintype P] [Fintype L] (N : P → L → ℕ) (P0 : P) (q : ℕ)
    (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1) :
    (∑ ℓ, (N P0 ℓ : ℚ)) / ((q : ℚ) ^ 2 + q + 1) = 1 :=
  star_chi N P0 q hpt

theorem bridge_N_mul_NT {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P]
    (N : P → L → ℕ) (q : ℕ) (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1)
    (hpair : ∀ P R, P ≠ R → ∑ ℓ, N P ℓ * N R ℓ = 1)
    (h01 : ∀ P ℓ, N P ℓ = 0 ∨ N P ℓ = 1) :
    incMatrix N * (incMatrix N)ᵀ
      = (q * (q + 1) : ℤ) • (1 : Matrix P P ℤ) + Matrix.of (fun _ _ : P => (1 : ℤ)) :=
  N_mul_NT N q hpt hpair h01

theorem bridge_weight_formula {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P]
    (N : P → L → ℕ) (q : ℕ) (hpt : ∀ P, ∑ ℓ, N P ℓ = q ^ 2 + q + 1)
    (hpair : ∀ P R, P ≠ R → ∑ ℓ, N P ℓ * N R ℓ = 1)
    (h01 : ∀ P ℓ, N P ℓ = 0 ∨ N P ℓ = 1) (w : P → ℚ) :
    (fun P => ∑ ℓ, (N P ℓ : ℚ) * bridge_zOf N w ℓ)
      = fun P => (q : ℚ) * (q + 1) * w P + ∑ P, w P :=
  N_mulVec_zOf N q hpt hpair h01 w

theorem bridge_r_dvd_sum_of_orbits {X : Type*} [Fintype X] [DecidableEq X] (r k : ℕ)
    (f : X → Fin k) (u : X → ℤ) (v : Fin k → ℤ) (hu : ∀ x, u x = v (f x))
    (hcard : ∀ j, (Finset.univ.filter (fun x => f x = j)).card = r) :
    (r : ℤ) ∣ ∑ x, u x :=
  r_dvd_sum_of_orbits r k f u v hu hcard

theorem bridge_cube_dist (q : ℕ) (z : Fin (lineCount q) → ℤ) :
    (lineCount q : ℤ) ≤ ∑ i : Fin (lineCount q), (2 * z i - 1) ^ 2 :=
  cube_dist_any (lineCount q) z

theorem bridge_cube_dist_eq_iff (q : ℕ) (z : Fin (lineCount q) → ℤ) :
    (∑ i : Fin (lineCount q), (2 * z i - 1) ^ 2) = (lineCount q : ℤ) ↔
      ∀ i, z i = 0 ∨ z i = 1 :=
  cube_dist_eq_iff_any (lineCount q) z

theorem bridge_coset_nearest (q x : ℕ) {z : Fin (lineCount q) → ℤ}
    (hsum : ∑ i, (z i : ℚ) = (x : ℚ) * ((q : ℚ) ^ 2 + q + 1)) :
    ((lineCount q : ℚ) / 4 ≤ ∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) ∧
      ((∑ i : Fin (lineCount q), ((z i : ℚ) - 1 / 2) ^ 2) = (lineCount q : ℚ) / 4 ↔
        ∀ i, z i = 0 ∨ z i = 1) ∧
      ((∑ i, ((z i : ℚ) - (x : ℚ) / ((q : ℚ) ^ 2 + 1)) ^ 2)
        = (lineCount q : ℚ) * ((x : ℚ) / ((q : ℚ) ^ 2 + 1)) *
            (1 - (x : ℚ) / ((q : ℚ) ^ 2 + 1)) ↔ ∀ i, z i = 0 ∨ z i = 1) :=
  coset_nearest q x hsum

theorem bridge_radius_shift (b : ℕ) {z : Fin b → ℤ} {p : ℚ}
    (hsum : ∑ i : Fin b, (z i : ℚ) = (b : ℚ) * p) :
    ∑ i : Fin b, ((z i : ℚ) - 1 / 2) ^ 2
      = ∑ i : Fin b, ((z i : ℚ) - p) ^ 2 + (b : ℚ) * (p - 1 / 2) ^ 2 :=
  radius_shift b hsum

/-- `C(p+2,3)`, the dimension of the form space of Lemma 3.2. -/
def bridge_C (p : ℕ) : ℕ := C p

theorem bridge_inv_product (p : ℕ) (hp : 1 ≤ p) :
    p ^ (bridge_C p - 1) * (p * (p + 1)) = p ^ bridge_C p * (p + 1) :=
  inv_product p hp

theorem bridge_det_exponent_nonneg (p : ℕ) (hp : 1 ≤ p) :
    2 * bridge_C p ≤ pointCount p - 1 :=
  det_exponent_nonneg p hp

theorem bridge_residues_determine (p n m : ℕ) (hp : 1 ≤ p)
    (hn : n ≤ p ^ 2 + p + 1) (hm : m ≤ p ^ 2 + p + 1)
    (h1 : n % (p + 1) = m % (p + 1)) (h2 : n % p = m % p) :
    n = m ∨ n = m + (p ^ 2 + p) ∨ m = n + (p ^ 2 + p) :=
  residues_determine p n m hp hn hm h1 h2

theorem bridge_congruence_a_int (p x z a u n : ℤ)
    (h : n - x = p * (p + 1) * z + p * a + (p + 1) * u) :
    ((p + 1) : ℤ) ∣ (n - x + a) :=
  congruence_a_int p x z a u n h

theorem bridge_congruence_b_int (p x z a u n : ℤ)
    (h : n - x = p * (p + 1) * z + p * a + (p + 1) * u) :
    (p : ℤ) ∣ (n - x - u) :=
  congruence_b_int p x z a u n h

end PDLattice
