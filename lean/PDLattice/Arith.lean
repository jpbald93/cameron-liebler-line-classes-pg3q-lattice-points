import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Nat.ModEq
import PDLattice.Cube

/-!
# `PDLattice.Arith`: counting and congruence arithmetic of Sections 3 and Remark 3.7

* `C p = (p+2).choose 3`, the dimension `C(p+2,3)` of Lemma 3.2;
* (the monomial count of Lemma 3.2 is not formalised here: `C p` is the binomial and the
  arithmetic of `C` is what is proved);
* `choose3_mul`: `6 C = p(p+1)(p+2)`;
* `inv_product`: the product of the invariant factors `1^(v-C) p^(C-1) p(p+1)` of
  Theorem 3.1(ii) is `p^C (p+1) = |A|`;
* `det_exponent_nonneg`: `2 C ≤ v - 1`, so the exponent `v-1-2C` in Corollary 3.3 is a
  natural number (the `p`-adic valuations of `L'`);
* `residues_determine` (Remark 3.7): a value `0 ≤ n ≤ p²+p+1` is determined by its residues
  modulo `p` and modulo `p+1` unless it is `0, 1, p²+p, p²+p+1` (where the two partners differ
  by `p²+p`);
* `congruence_a_int`, `congruence_b_int`: the congruences of Corollary 3.6 read off from
  `n_P - x = p(p+1) z_P + p a + (p+1) u_P` (Lemma 2.4 + Theorem 3.5).
-/

open Finset
open scoped BigOperators

namespace PDLattice

/-- `C(p+2, 3)`, the dimension `C` of Lemma 3.2 and the exponent of Theorem 3.1(ii). -/
def C (p : ℕ) : ℕ := (p + 2).choose 3

/-- `C(p+2,3)` is positive for `p ≥ 1`. -/
theorem C_pos (p : ℕ) (hp : 1 ≤ p) : 1 ≤ C p := by
  unfold C
  exact Nat.choose_pos (by omega)

/-- `6 C = p(p+1)(p+2)`. -/
theorem choose3_mul (p : ℕ) (hp : 1 ≤ p) : 6 * C p = (p + 2) * (p + 1) * p := by
  have h := Nat.choose_mul_factorial_mul_factorial (show 3 ≤ p + 2 by omega)
  have hsub : p + 2 - 3 = p - 1 := by omega
  have hfac : Nat.factorial 3 = 6 := by norm_num
  rw [hsub, hfac] at h
  have hfact : (p + 2).factorial = (p + 2) * (p + 1) * p * (p - 1).factorial := by
    calc (p + 2).factorial = (p + 2) * (p + 1).factorial := Nat.factorial_succ (p + 1)
      _ = (p + 2) * ((p + 1) * p.factorial) := by rw [Nat.factorial_succ p]
      _ = (p + 2) * ((p + 1) * (p * (p - 1).factorial)) := by
            have hp : p.factorial = p * (p - 1).factorial := by
              have e : p = (p - 1) + 1 := by omega
              rw [e, Nat.factorial_succ]
              rw [show (p - 1) + 1 = p by omega]
            rw [hp]
      _ = (p + 2) * (p + 1) * p * (p - 1).factorial := by ring
  rw [hfact] at h
  have hpos : 0 < (p - 1).factorial := Nat.factorial_pos _
  -- cancel (p-1)!
  have h2 : C p * 6 = (p + 2) * (p + 1) * p := by
    have hh2 : C p * 6 * (p - 1).factorial = (p + 2) * (p + 1) * p * (p - 1).factorial := by
      have h' : C p = (p + 2).choose 3 := rfl
      rw [h']
      exact h
    exact Nat.eq_of_mul_eq_mul_right hpos hh2
  rw [mul_comm]
  exact h2

/-- The product of the invariant factors `1^(v-C) p^(C-1) p(p+1)` of Theorem 3.1(ii) is
`p^C (p+1)`. -/
theorem inv_product (p : ℕ) (hp : 1 ≤ p) :
    p ^ (C p - 1) * (p * (p + 1)) = p ^ C p * (p + 1) := by
  have hC : 1 ≤ C p := C_pos p hp
  calc p ^ (C p - 1) * (p * (p + 1))
      = (p ^ (C p - 1) * p) * (p + 1) := by ring
    _ = p ^ (C p) * (p + 1) := by
        rw [← pow_succ, Nat.sub_add_cancel hC]

/-- `2 C ≤ v - 1`, so the exponent `v-1-2C` of Corollary 3.3 is a natural number. -/
theorem det_exponent_nonneg (p : ℕ) (hp : 1 ≤ p) :
    2 * C p ≤ pointCount p - 1 := by
  have h1 : 6 * C p = (p + 2) * (p + 1) * p := choose3_mul p hp
  have hpt : pointCount p - 1 = p ^ 3 + p ^ 2 + p := by unfold pointCount; omega
  rw [hpt]
  have hp3 : 0 ≤ p ^ 3 := by positivity
  nlinarith [h1, hp, hp3]

/-- Remark 3.7: two values in `[0, p²+p+1]` with equal residues modulo `p` and modulo `p+1`
are equal or differ by `p²+p`. -/
theorem residues_determine (p n m : ℕ) (hp : 1 ≤ p)
    (hn : n ≤ p ^ 2 + p + 1) (hm : m ≤ p ^ 2 + p + 1)
    (h1 : n % (p + 1) = m % (p + 1)) (h2 : n % p = m % p) :
    n = m ∨ n = m + (p ^ 2 + p) ∨ m = n + (p ^ 2 + p) := by
  set D := p ^ 2 + p with hD
  have hD2 : 2 ≤ D := by rw [hD]; nlinarith
  have hcop : p.Coprime (p + 1) := (Nat.coprime_self_add_right).mpr (by simp)
  have hmd : n ≡ m [MOD D] := by
    have h := (Nat.modEq_and_modEq_iff_modEq_mul (m := p + 1) (n := p) hcop.symm).mp
      ⟨h1, h2⟩
    have hmul' : (p + 1) * p = D := by rw [hD]; ring
    rwa [hmul'] at h
  -- in ℤ: D divides n - m, and |n - m| ≤ D + 1
  have hdvd : (D : ℤ) ∣ (n : ℤ) - m := by
    have h := (Nat.modEq_iff_dvd).mp hmd
    simpa using dvd_neg.mpr h
  obtain ⟨k, hk⟩ := hdvd
  have hbound : |(n : ℤ) - m| ≤ (D : ℤ) + 1 := by
    rw [abs_le]; constructor <;> omega
  have hkbound : k = -1 ∨ k = 0 ∨ k = 1 := by
    have hDpos : (0 : ℤ) < D := by omega
    have h1 : |(D : ℤ) * k| ≤ (D : ℤ) + 1 := by
      rw [← hk]; exact hbound
    rw [abs_mul, abs_of_pos hDpos] at h1
    have hk1 : |k| ≤ 1 := by
      by_contra hc
      have h2 : 2 ≤ |k| := by omega
      nlinarith
    rw [abs_le] at hk1
    omega
  rcases hkbound with h | h | h
  · right; right
    rw [h] at hk
    have : (m : ℤ) = (n : ℤ) + (D : ℤ) := by linarith
    exact_mod_cast this
  · left
    rw [h] at hk
    have : (n : ℤ) = (m : ℤ) := by linarith
    exact_mod_cast this
  · right; left
    rw [h] at hk
    have : (n : ℤ) = (m : ℤ) + (D : ℤ) := by linarith
    exact_mod_cast this

/-- Corollary 3.6(a): from `n_P - x = p(p+1) z_P + p a + (p+1) u_P`, `n_P - x + a` is
divisible by `p+1`. -/
theorem congruence_a_int (p x z a u n : ℤ)
    (h : n - x = p * (p + 1) * z + p * a + (p + 1) * u) :
    ((p + 1) : ℤ) ∣ (n - x + a) := by
  refine ⟨p * z + u + a, ?_⟩
  rw [h]
  ring

/-- Corollary 3.6(b): from `n_P - x = p(p+1) z_P + p a + (p+1) u_P`, `n_P - x - u_P` is
divisible by `p`. -/
theorem congruence_b_int (p x z a u n : ℤ)
    (h : n - x = p * (p + 1) * z + p * a + (p + 1) * u) :
    (p : ℤ) ∣ (n - x - u) := by
  refine ⟨(p + 1) * z + a + u, ?_⟩
  rw [h]
  ring

end PDLattice
