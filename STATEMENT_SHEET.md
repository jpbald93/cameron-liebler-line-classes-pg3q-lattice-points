# STATEMENT SHEET — PaperD (paper ↔ Lean correspondence, pin `e81f6a2`; battery at `e81f6a2`)

Pinned tree: `lean/` (commit `e81f6a2952e32ff9193a4885c5e8982b78d70c9e`, at which the battery ran; module `PDLattice`, files
`PDLattice/Cube.lean`, `PDLattice/Frame.lean`, `PDLattice/Arith.lean`, `PDLattice/Bridge.lean`,
`PDLattice/Sat.lean`, root `PDLattice.lean`, `Check.lean`; 631 lines in the four statement files:
Cube 167, Frame 195, Arith 149, Bridge 120, plus Sat.lean 150 (the layer-8b witness theorems, not
statements of the paper), PDLattice.lean 5 and Check.lean 48). Every Lean declaration named below exists at the
pinned commit; line anchors are in `PAPER.md` §7. Binder domains: finite types P, L (points, lines),
N : P → L → ℕ with values 0/1 as a hypothesis; q, p : ℕ; integer vectors `Fin b → ℤ`; rational weights
`P → ℚ`.

## Formalised (Lean)

| paper item | Lean declaration | statement |
|---|---|---|
| Lemma 2.1 (first identity) | `sum_zOf` (`Frame.lean:34`) | `Σ_ℓ zOf N w ℓ = (q²+q+1) Σ_P w P` when every point lies on `q²+q+1` lines |
| Lemma 2.1 (χ) | `chi_eq` (`Frame.lean:52`) | `(Σ_ℓ zOf N w ℓ)/(q²+q+1) = Σ_P w P` |
| Lemma 2.1 (spread) | `spread_sum` (`Frame.lean:61`) | for S : Finset L with `∀ P, Σ_{ℓ∈S} N P ℓ = 1`: `Σ_{ℓ∈S} zOf N w ℓ = Σ_P w P` |
| Lemma 2.1 (star) | `star_zOf` (`Frame.lean:75`), `star_chi` (`Frame.lean:84`) | `zOf N (if P = P0 then 1 else 0) ℓ = N P0 ℓ`; `(Σ_ℓ N P0 ℓ)/(q²+q+1) = 1` |
| Proposition 2.2 (cube bound) | `cube_dist_any` (`Cube.lean:40`), `cube_dist_rat` (`Cube.lean:89`) | `b ≤ Σ (2 z_i − 1)²` in ℤ; `b ≤ 4 Σ (z_i − ½)²` in ℚ |
| Proposition 2.2 (equality) | `cube_dist_eq_iff_any` (`Cube.lean:56`), `cube_dist_rat_eq_iff` (`Cube.lean:95`) | equality iff `∀ i, z i = 0 ∨ z i = 1` |
| Proposition 2.2 (slice identity) | `radius_shift` (`Cube.lean:105`) | `Σ (z_i − ½)² = Σ (z_i − p)² + b(p − ½)²` when `Σ z_i = b p` |
| Proposition 2.2 (coset nearest) | `coset_nearest` (`Cube.lean:127`) | for `Σ z_i = x(q²+q+1)`: `b/4 ≤ Σ (z_i − ½)²`, equality iff 0/1; and `Σ (z_i − p_x)² = b p_x(1 − p_x)` iff 0/1 |
| Lemma 2.4 (Gram identity) | `N_mul_NT` (`Frame.lean:99`) | `incMatrix N * (incMatrix N)ᵀ = q(q+1)•1 + J` from the counts and 0/1 entries |
| Lemma 2.4 (weight formula) | `N_mulVec_zOf` (`Frame.lean:126`) | `(fun P => Σ_ℓ N P ℓ · zOf N w ℓ) = fun P => q(q+1) w P + Σ_P w P` |
| Lemma 2.4 (divisibility step) | `r_dvd_sum_of_orbits` (`Frame.lean:179`) | if `u` is constant on fibres of `f : X → Fin k` of cardinality r then `r ∣ Σ u` |
| Theorem 3.1(ii) / Corollary 3.3 arithmetic | `C` (`Arith.lean:31`), `C_pos` (`Arith.lean:34`), `choose3_mul` (`Arith.lean:39`), `inv_product` (`Arith.lean:68`), `det_exponent_nonneg` (`Arith.lean:77`) | `C p = C(p+2,3)`; `1 ≤ C p` (p ≥ 1); `6 C = p(p+1)(p+2)` (p ≥ 1); `p^{C−1}·p(p+1) = p^C(p+1)` (p ≥ 1); `2C ≤ v−1` (p ≥ 1) |
| Remark 3.7 (residues) | `residues_determine` (`Arith.lean:87`) | equal residues mod p and mod p+1, values ≤ p²+p+1 ⇒ equal or differ by p²+p |
| Corollary 3.6 arithmetic | `congruence_a_int` (`Arith.lean:133`), `congruence_b_int` (`Arith.lean:142`) | `n − x = p(p+1)z + pa + (p+1)u` ⇒ `(p+1) ∣ (n − x + a)` and `p ∣ (n − x − u)` |
| layer 10 bridges | `bridge_lineCount` (`Bridge.lean:20`), `bridge_zOf` (`Bridge.lean:23`), `bridge_sum_zOf` (`Bridge.lean:26`), `bridge_chi_eq` (`Bridge.lean:31`), `bridge_spread_sum` (`Bridge.lean:36`), `bridge_star_chi` (`Bridge.lean:41`), `bridge_N_mul_NT` (`Bridge.lean:46`), `bridge_weight_formula` (`Bridge.lean:54`), `bridge_r_dvd_sum_of_orbits` (`Bridge.lean:62`), `bridge_cube_dist` (`Bridge.lean:68`), `bridge_cube_dist_eq_iff` (`Bridge.lean:72`), `bridge_coset_nearest` (`Bridge.lean:77`), `bridge_radius_shift` (`Bridge.lean:87`), `bridge_C` (`Bridge.lean:94`), `bridge_inv_product` (`Bridge.lean:96`), `bridge_det_exponent_nonneg` (`Bridge.lean:100`), `bridge_residues_determine` (`Bridge.lean:104`), `bridge_congruence_a_int` (`Bridge.lean:110`), `bridge_congruence_b_int` (`Bridge.lean:115`) | restatements under prose names (aliases) |

## Not formalised

Any incidence structure (no type of points, lines, spread, or PG(3,q) is constructed; the structure
N is a variable with its counts as hypotheses and is not shown to be inhabited); the existence of the
coset `x 1_{star(P0)} + L′` and the lattice L′ (the rank statements of Propositions 2.2–2.3, Lemma
2.4's statement about collineations); Theorem 3.1(i) as a group isomorphism, and the structure of A₀
in general; Lemma 3.2's monomial count (only `C p = C(p+2,3)` is defined and its arithmetic used); the
projective Reed–Muller description in Lemma 3.2; Theorem 3.5; the representation
`n_P − x = p(p+1)z_P + pa + (p+1)u_P` used in Corollary 3.6 (the Lean theorem is the arithmetic
consequence); the converse of Remark 3.7 beyond `residues_determine`; Remarks 3.4, 3.8; Lemma 4.2;
Theorems 4.1–4.6 and Tables 1–3 (computation); Section 5 (heuristic); Section 6.

## Status labels used in the paper

Lean; reproduced computation; cited; prose; heuristic.
