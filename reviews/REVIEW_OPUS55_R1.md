**Verdict: minor revision.** The mathematics checks out where I could recompute it, but three things need correcting before acceptance: the paper claims more for `coset_nearest` than the Lean statement proves, one consistency claim with [11] is arithmetically false as written, and the novelty list includes items the paper itself attributes elsewhere.

1. **F1 (major) — §1.1, §7 ("What the Lean development proves"), Lean ↔ Proposition 2.2.**
   - §1.1 says of `coset_nearest`: "both forms of the lower bound hold and each has equality exactly for the 0/1 vectors."
   - The Lean statement has three conjuncts:
     - b/4 ≤ Σ(z_i − ½)²;
     - equality there iff the vector is 0/1;
     - Σ(z_i − p_x)² = b p_x(1 − p_x) iff the vector is 0/1.
   - The inequality |z − p_x1|² ≥ b p_x(1 − p_x) is not stated anywhere in Lean. The Cube.lean docstring ("equivalently …") repeats the overclaim.
   - The paper must not claim more than the Lean proves.
   - Fix: either add the inequality as a fourth conjunct (it follows from `radius_shift` and `cube_dist_rat`), or change the prose to "the ½-form bound with its equality test, and the equality test for the p_x-form". The Statement Sheet's wording is already accurate.

2. **F2 (major) — §4.6, comparison with [11].**
   - The text calls the stabiliser orders 93 = 3(q³−1)/4 (q = 5) and 1092 (q = 9) "consistent with the order 3(q³−1)(q²+q+1)/2 quoted in [11]".
   - For q = 5 that formula gives 3·124·31/2 = 5766. Allowing a correlation, the computed group would be 2·93 = 186 = 3(q³−1)/2 = 3(q−1)(q²+q+1)/2.
   - As written, the formula contradicts the computed orders, so the claimed consistency is false.
   - Fix: check the order actually stated in [11] and correct the formula, probably to 3(q−1)(q²+q+1)/2. If it really is 3(q³−1)(q²+q+1)/2, withdraw the consistency claim and the inference "the four-fold kind appears to be that family".

3. **F3 (major) — §8 "What is new", §7 prior-art gate paragraph.**
   - The "new core" list includes items the paper itself attributes elsewhere:
     - Proposition 2.3: Remark 2.5 calls it "the complete orbit model of [2]".
     - Lemma 2.4: §2 says "statements of this kind are in [2] … and in [6] for all q".
     - Theorem 3.5: §8 says it "may well be implicit in [34]".
     - Remark 3.8: §3 says it "can be read off from [12]".
   - These items are EXISTS-PARTIAL at the gate. Calling them "the new core" claims more than "not found in the sources read".
   - Fix: describe them as "reformulations or consequences of [2], [6], [12], [34]; the lattice wording was not found". Keep "new" for the H_q completeness lists, the q = 17 second class, the q = 5 stabiliser orders and the Gaussian comparison.

4. **F4 (minor) — §8 overlap table versus §1.**
   - §1 says the stabiliser orders and numbers of sets are "not recorded there for q = 5". The table says "for q = 4, 5 are not in the sources read".
   - Govaerts–Penttila [25], who construct the q = 4 class, were not read.
   - Fix: restrict the claim to q = 5, or state that [25] was not checked. Also fix "gives org. proofs" → "gives its own proofs".

5. **F5 (minor) — §4.6, §8, §9.1: reference [33].**
   - The text repeatedly says "Rodgers' thesis [33] was not consulted". But [33] is the 2013 Des. Codes Cryptogr. paper.
   - The thesis is not in the reference list, so the coverage disclaimer points at the wrong work.
   - Fix: add the thesis as a separate reference, or reword the disclaimer.

6. **F6 (minor) — Arith.lean module docstring.**
   - The docstring lists `monomials_dim` ("the monomial count of Lemma 3.2"), but no such declaration exists in the file.
   - The paper correctly says the monomial count is not formalised, so the source contradicts the paper and would mislead a reader of the tree.
   - Fix: delete that bullet. Also correct the docstring of `coset_nearest` (F1).

7. **F7 (minor) — §7 / VERIFICATION.md inventory.**
   - VERIFICATION.md says "2 definitions `bridge_lineCount`, `bridge_zOf`, `bridge_C`" but lists three; the paper says three.
   - The Statement Sheet counts `Check.lean` (48 lines), which neither the paper nor VERIFICATION mentions.
   - Fix: make the counts agree.

8. **F8 (minor) — §6 versus §7: run times and type counts.**
   - Run times disagree: §6 says the q = 9 order-41 case took "ten minutes", while the reproduction record says 1354 s.
   - Type counts disagree: §6 says "all eleven types for q = 4", while §7 says `cl_groups.py` ran "all ten types". The Baer involution is presumably `cl_frob4.py`.
   - Fix: state this explicitly and reconcile the times (or say they are from different machines).

9. **F9 (minor) — §7 status table and labels.**
   - Corollary 3.6 is labelled "cited", but the paper gives its own proof via Theorem 3.5. It should read "cited; own proof (prose)".
   - Theorem 3.1(i) is labelled "prose" only, but the gate marks it EXISTS-FULL [12]. It should read "cited [12]; own proof".
   - §1.2 lists "Table 1–2 (reproduced computation)" and omits Table 3.
   - Fix: add the missing labels.

10. **F10 (minor) — Abstract (1), Proposition 2.3 wording.**
    - The abstract says the classes "are exactly the vectors of the coset nearest to (½,…,½)". This is false when no class with parameter x exists (e.g. q = 3, x = 3, 4): the nearest coset vectors then exist but are not classes.
    - Proposition 2.3's "the smallest distance that occurs" has the same ambiguity.
    - Fix: say "exactly the coset vectors at distance √b/2 from ½1, which is a lower bound for all coset vectors".

11. **F11 (minor) — house format.**
    - "Final version, 2026-12-22" is a version token.
    - Reference [8] carries the label "draft, December 2026".
    - The abstract is long (roughly 400 words) and contains a citation by name ("a theorem of Sin").
    - Fix: remove the version and draft labels, shorten the abstract, and drop the citation from it.

12. **F12 (informational) — §7 battery.**
    - Three mutants survived:
      - `det_exponent_nonneg`, 2C → 3C: still true.
      - `coset_nearest`, b/4 → b/5 in the first conjunct: still true.
      - `cube_term_ge`, 2t−1 → 3t−1: still true.
    - So these Lean statements are weak or redundant; the exact exponent v−1−2C of Corollary 3.3 is not formalised. The paper says so, but should state that `det_exponent_nonneg` only certifies non-negativity.
    - Layer 8 leaves `N_mul_NT` and `star_chi` unresolved, although an empty P satisfies their hypotheses. This is worth one sentence.

Checked: Corollary 3.3, by direct derivation and q = 2, 3 values; no issue.

Checked: the exponents in the abstract against v−1 and v−2, Table 1 multiplicities and |A₀| = q^C for q = 4, 8, 9, and Theorem 3.1 and its proof; no issue.

Checked: Lemma 3.2, including the line sum, the monomial count and the rank v−C; no issue.

Checked: Theorem 3.5 orders, Corollary 3.6, and Remark 3.7, including χ(z) = x, Nz = n and the trivial-class forms; no issue.

Checked: Lemma 4.2 counts and fixed-point data; the Table 2 orbit counts s and k for all rows, from the fixed points and fixed lines; no issue.

Checked: Lemma 2.4 orders, ord_r(q) = 4 and Sylow multiplicities for r = 19, 73, 13, 41, 61 and 5 (q = 7); no issue.

Checked: the group orders, the numbers of sets 913 920, 30 225 000, 312 000 000 and 724 440 000, and the stabiliser orders 657, 1 062 720, 1092 and 93; no issue.

Checked: invariant-set counts for H of order 31, using |N(C₃₁)| = 372, and for order 13, using PGL(2,25) of order 15600; no issue.

Checked: the n_P distributions and sum conditions for q = 3, 5, 9, 11, the congruence checks after Theorems 4.1 and 4.4, and the H_q ranks, centraliser order q³−1 and stabilisers (q³−1)/4 and q²+q+1; no issue.

Checked: §5, the asymptotic √(πe/2)·q^{−1/3} and the Table 3 entries (spot-checked); no issue.

Checked: Lean declaration counts 10/8/7/16, and the remaining Lean ↔ prose correspondences (`sum_zOf`, `chi_eq`, `spread_sum`, `star_*`, `N_mul_NT`, `N_mulVec_zOf`, `r_dvd_sum_of_orbits`, `C`, `choose3_mul`, `inv_product`, `residues_determine`, `congruence_*`); no issue beyond F1 and F6.

Checked: §9 and §7, which state plainly that the battery does not establish meaning; no issue.