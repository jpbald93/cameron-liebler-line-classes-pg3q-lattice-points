**Verdict: minor revision.** The mathematics I checked holds, but there are a few real errors (one in the description of the exact computation, one in the proof of Lemma 3.2), some internal inconsistencies, and one over-strong novelty sentence.

1. **F1 (major) — Section 6, "What is exact".**
   - The text says "the lattices L′_H are computed exactly: the integer kernel {y ∈ ℤ^k : C_H y = 0} is the lattice …".
   - Proposition 2.3 defines Λ_H = ℤ^k ∩ row_ℚ(C_H), which has rank s. The set {y : C_H y = 0} is the orthogonal complement of row_ℚ(C_H) and has rank k − s.
   - L′_H also needs the extra condition χ_H(y) = 0.
   - As written, the procedure computes the wrong lattice. Either the text misdescribes the scripts, or the scripts use a different matrix.
   - The basis claim "(a basis of the full kernel, not a sublattice)" is also asserted rather than argued. It holds only if exactly the expected number of rows of the LLL output have zero tail, and that count should be checked.
   - Fix:
     - Describe the actual matrix, e.g. the kernel of an integer matrix M whose rows span ker C_H, intersected with ker χ_H.
     - State the rank check that guarantees saturation.
     - Confirm the description against the scripts.

2. **F2 (minor) — Lemma 3.2, proof.**
   - The proof says "those monomials form a basis of the space of functions F_p⁴ → F_p, of dimension p^4 = v+1".
   - This is false for p > 2: p⁴ ≠ p³+p²+p+2. All p⁴ reduced monomials form a basis of the functions on F_p⁴. The v+1 monomials whose degree is divisible by p−1 form a basis of the scalar-invariant functions, which has dimension v+1.
   - The rank count also silently uses the single dependency on projective points, namely 1 = 1 − ∏(1 − X_i^{p−1}), which accounts for the "−1" in (v+1) − 1 − C.
   - The conclusion rank_p(N) = v − C is correct.
   - Fix: reorder the sentence (scalar invariance first, then dimension v+1) and state the dependency explicitly.

3. **F3 (minor) — Sections 1, 4.4, 8: novelty of the stabiliser orders for q = 5.**
   - The paper claims "the orders of the stabilisers … are, as far as we found, not recorded there for q = 5", and Section 8 lists them as NONE-FOUND.
   - Section 4.5, however, quotes [18] for stabiliser order 3(q²+q+1), and says "the same holds for the class with x = 12 in PG(3,5)". That gives 93, which is therefore in the literature.
   - The Bruen–Drudge stabiliser (15600) is also standard.
   - Separately, Section 8 says "stabiliser orders and numbers of sets in Theorems 4.4–4.5 (for q = 5)", but Theorem 4.5 has no q = 5.
   - Fix: restrict the claim to orders 1920 and 600 and to the set counts, and correct the theorem range.

4. **F4 (minor) — Section 6, running times.**
   - The text gives "the fixed-point-free involution 606 s" and, later, "took six minutes for x ≤ 8". These are incompatible: 606 s is about 10 min.
   - Fix: reconcile with the logs.

5. **F5 (minor) — Table 1 caption against Section 6.**
   - The caption says "For q ≤ 7 it was computed with FLINT".
   - Section 6 says "FLINT for q = 3, 5, 7, prime by prime for q = 4, 8, 9".
   - Fix: make the two consistent, and state which method gave q = 2 and q = 4.

6. **F6 (minor) — Section 7 against VERIFICATION.md: bridge definitions.**
   - The paper states "3 bridge definitions" and "three definitions".
   - VERIFICATION.md says "2 definitions `bridge_lineCount`, `bridge_zOf`, `bridge_C`", which lists three names.
   - The gate count 38 = 35 + 3 depends on this number.
   - Fix: correct VERIFICATION.md.

7. **F7 (minor) — Section 7, layers 12–13: numbers not in the verification record.**
   - The paper says "Layer 12's four reports (models from four families)" and, for layer 13, "10 statements, no difference of content".
   - Neither number appears in VERIFICATION.md.
   - Fix: add both to the record, or drop them from the paper.

8. **F8 (minor) — Sections 1.1/7: gate coverage of formalised items.**
   - `cube_dist_rat_eq_iff` and `star_zOf` are cited as formalising Proposition 2.2 and Lemma 2.1.
   - Both are excluded from the 38 required gate declarations, so the axiom gate covers them only through the 81-constant sweep.
   - Fix: add them to the required list, or say this explicitly.

9. **F9 (informational) — Lean ↔ paper, Proposition 2.2.**
   - `coset_nearest` assumes only the sum condition, with x : ℕ. That is stronger in domain than coset membership but restricted to x ≥ 0. The paper discloses both points.
   - The surviving mutant b/4 → b/5 shows that the first conjunct is not tightly tested. The equality conjunct does pin down b/4.
   - `star_chi` is the trivial identity Σ_ℓ N_{P₀ℓ}/(q²+q+1) = 1. It is not χ of `zOf` composed via `chi_eq`.
   - `r_dvd_sum_of_orbits` is about arbitrary fibres of equal size r, with no permutation.
   - The paper's descriptions of all of these are accurate.

10. **F10 (informational) — Header and house format.**
    - "Final version, 2026-12-22", "layers 14–15 applied" and the commit tokens in the header read as version/draft tokens.
    - Fix: move them to Section 7.

Checked, with no issue found:

- **Corollary 3.3:**
  - det(L′)² = (q²+1)q^{v−1}(q+1)^{v−2}/|A₀|² is derived correctly.
  - It gives log₁₀ det(L′) = 4.354 for q = 2 and agrees with the abstract exponents.
- **Theorem 3.1:**
  - In (i), the plane identity and the splitting are correct.
  - In (ii), the multiplicities sum to v.
- **Table 1:**
  - All rows sum to v.
  - |A₀| = 2⁴⁰, 2³⁶⁰, 3³³⁰ equals q^C for q = 4, 8, 9 (C = 20, 120, 165).
- **Theorem 3.5:** the orders argument is sound.
- **Corollary 3.6 / Remark 3.7:**
  - The CRT converse, χ(z) = x and the trivial-class forms are all correct.
- **Lemma 2.4:** applicability is correct for every listed (q, r), since r ∤ q(q+1) and the elements are fixed-point-free.
- **Lemma 4.2:** group orders and fixed-point/line counts are correct for the q = 4 order-3 types.
- **Set counts and stabilisers:**
  - Theorems 4.1/4.3/4.4: 16848, 913 920, and 30 225 000 / 312 000 000 / 724 440 000.
  - 657 = 3·73·3, 1 062 720 and 1092.
  - Point-count sums for the Bruen–Drudge classes at q = 3, 5, 11.
- **Theorem 4.6:**
  - The ranks q and q+2, the family parameters, the centraliser orbit lengths and the Jacobi-sum value sets for q = 5, 9, 13, 17 are correct.
- **Table 3:**
  - x-differences match (v−1)/2·log₁₀(x(q²+1−x)) for every q.
  - Spot check: q = 3, x = 5 gives 4.97.
  - The class logs match |PΓL|/stabiliser.
  - The Section 5 ratios (10^{0.4}–10^{4.0}, the "five orders" for q = 9) and the asymptotic √(πe/2)q^{−1/3} are correct.
- **Lean declaration counts:** 10/8/7/16 = 41, and the sixteen bridge lemmas are as stated.
- **Not-formalised lists (Sections 1.2, 7, 9):** these are honest and complete, and they state the interpretation gap plainly.
- **References:** every cited reference is used.
- **Prior art otherwise:** EXISTS-FULL items are attributed as such, and nothing else is claimed as new beyond F3.