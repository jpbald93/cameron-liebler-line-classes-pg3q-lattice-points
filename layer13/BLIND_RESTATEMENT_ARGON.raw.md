```lean
import Mathlib

open BigOperators Matrix

noncomputable section

/-- For a natural number `b` and an integer vector `z` on `b` coordinates,
`d(z) = sum over i of (2*z_i - 1)^2`. -/
def d_func {b : ℕ} (z : Fin b → ℤ) : ℤ :=
  ∑ i : Fin b, (2 * z i - 1) ^ 2

/-- For an integer vector `z` on `b` coordinates, `r(z) = sum over i of (z_i - 1/2)^2`. -/
def r_func {b : ℕ} (z : Fin b → ℤ) : ℚ :=
  ∑ i : Fin b, ((z i : ℚ) - (1 / 2 : ℚ)) ^ 2

/-- For a rational number `p` and an integer vector `z` on `b` coordinates,
`s(z,p) = sum over i of (z_i - p)^2`. -/
def s_func {b : ℕ} (z : Fin b → ℤ) (p : ℚ) : ℚ :=
  ∑ i : Fin b, ((z i : ℚ) - p) ^ 2

/-- `C(p) = binomial(p+2, 3)` for a natural `p`. -/
def C_func (p : ℕ) : ℕ :=
  Nat.choose (p + 2) 3

/-- `v(p) = p^3 + p^2 + p + 1` for a natural `p`. -/
def v_func (p : ℕ) : ℕ :=
  p ^ 3 + p ^ 2 + p + 1

/-- `z(l) = sum over P of w(P) * N(P,l)` for a weight `w` and incidence table `N`. -/
def z_weight {P L : Type*} [Fintype P] (N : P → L → ℤ) (w : P → ℚ) (l : L) : ℚ :=
  ∑ p : P, w p * (N p l : ℚ)

/-- The all-ones matrix `J`. -/
def J_mat (P : Type*) : Matrix P P ℤ :=
  Matrix.of (fun _ _ => 1)

-- 1. The cube bound.
theorem blind_1 (b : ℕ) (z : Fin b → ℤ) :
    d_func z ≥ (b : ℤ) := by sorry

-- 2. Equality.
theorem blind_2 (b : ℕ) (z : Fin b → ℤ) :
    d_func z = (b : ℤ) ↔ ∀ i : Fin b, z i = 0 ∨ z i = 1 := by sorry

-- 3. A slice identity.
theorem blind_3 (b : ℕ) (z : Fin b → ℤ) (p : ℚ)
    (h : (∑ i : Fin b, (z i : ℚ)) = (b : ℚ) * p) :
    r_func z = s_func z p + (b : ℚ) * (p - 1 / 2) ^ 2 := by sorry

-- 4. The nearest-point bound of the coset.
theorem blind_4 (q x : ℕ) :
    let b : ℕ := (q ^ 2 + 1) * (q ^ 2 + q + 1)
    let p_x : ℚ := (x : ℚ) / ((q ^ 2 + 1 : ℕ) : ℚ)
    ∀ z : Fin b → ℤ, (∑ i : Fin b, z i) = (x * (q ^ 2 + q + 1) : ℤ) →
      (r_func z ≥ (b : ℚ) / 4) ∧
      (r_func z = (b : ℚ) / 4 ↔ ∀ i : Fin b, z i = 0 ∨ z i = 1) ∧
      (s_func z p_x = (b : ℚ) * p_x * (1 - p_x) ↔ ∀ i : Fin b, z i = 0 ∨ z i = 1) := by sorry

-- 5. Weights and sums.
theorem blind_5 {P L : Type*} [Fintype P] [Fintype L]
    (q : ℕ) (N : P → L → ℤ)
    (hN01 : ∀ p l, N p l = 0 ∨ N p l = 1)
    (hN_row : ∀ p : P, (∑ l : L, N p l) = (q ^ 2 + q + 1 : ℤ))
    (w : P → ℚ) :
    let z := z_weight N w
    ((∑ l : L, z l) = ((q ^ 2 + q + 1 : ℕ) : ℚ) * (∑ p : P, w p)) ∧
    ((∑ l : L, z l) / ((q ^ 2 + q + 1 : ℕ) : ℚ) = ∑ p : P, w p) ∧
    (∀ S : Finset L, (∀ p : P, (∑ l ∈ S, N p l) = 1) →
      (∑ l ∈ S, z l) = ∑ p : P, w p) := by sorry

-- 6. The Gram identity and the weight formula.
theorem blind_6 {P L : Type*} [Fintype P] [DecidableEq P] [Fintype L]
    (q : ℕ) (N : Matrix P L ℤ)
    (hN01 : ∀ p l, N p l = 0 ∨ N p l = 1)
    (hN_row : ∀ p : P, (∑ l : L, N p l) = (q ^ 2 + q + 1 : ℤ))
    (hN_pair : ∀ p p' : P, p ≠ p' → (∑ l : L, N p l * N p' l) = 1) :
    (N * N.transpose = ((q * (q + 1) : ℕ) : ℤ) • (1 : Matrix P P ℤ) + J_mat P) ∧
    (∀ (w : P → ℚ) (p : P),
      (∑ l : L, (N p l : ℚ) * z_weight N w l) =
        ((q * (q + 1) : ℕ) : ℚ) * w p + ∑ p' : P, w p') := by sorry

-- 7. Orbit divisibility.
theorem blind_7 {X : Type*} [Fintype X] (r k : ℕ)
    (f : X → Fin k)
    (hf : ∀ j : Fin k, (Finset.univ.filter (fun x : X => f x = j)).card = r)
    (u : X → ℤ)
    (hu : ∃ v : Fin k → ℤ, ∀ x : X, u x = v (f x)) :
    (r : ℤ) ∣ ∑ x : X, u x := by sorry

-- 8. Counting.
theorem blind_8 (p : ℕ) :
    (p ≥ 1 → C_func p ≥ 1) ∧
    (6 * C_func p = (p + 2) * (p + 1) * p) ∧
    (p ≥ 1 → p ^ (C_func p - 1) * (p * (p + 1)) = p ^ (C_func p) * (p + 1)) ∧
    (p ≥ 1 → 2 * C_func p ≤ v_func p - 1) := by sorry

-- 9. Residues determine the value.
theorem blind_9 (p n m : ℕ) (hp : p ≥ 1)
    (hn : n ≤ p ^ 2 + p + 1) (hm : m ≤ p ^ 2 + p + 1)
    (hmod1 : n % (p + 1) = m % (p + 1))
    (hmod2 : n % p = m % p) :
    n = m ∨ n = m + (p ^ 2 + p) ∨ m = n + (p ^ 2 + p) := by sorry

-- 10. Two congruence consequences.
theorem blind_10 (p x z a u n : ℤ)
    (h : n - x = p * (p + 1) * z + p * a + (p + 1) * u) :
    (p + 1 ∣ n - x + a) ∧ (p ∣ n - x - u) := by sorry
```

In items 1–4, "integer vector on `b` coordinates" was modeled as a function `Fin b → ℤ`, and in item 7 the codomain `{1, ..., k}` was represented as `Fin k`. In items 5 and 6, the parameter `q` was not explicitly given a type in the text, so it was typed as `ℕ` (matching item 4), and the `{0,1}`-valued incidence map `N` was represented as an integer-valued function/matrix `P → L → ℤ` (or `Matrix P L ℤ`) accompanied by the explicit hypothesis `∀ p l, N p l = 0 ∨ N p l = 1` so that it directly serves as an integer matrix in item 6(a) and casts cleanly to `ℚ` in weighted sums. In item 7, divisibility of the integer sum by the natural number `r` was formalized as `(r : ℤ) ∣ ∑ x, u x`. In item 9, having the "same residue modulo `m`" for natural numbers was formalized using standard remainder equality `n % m = m' % m`.