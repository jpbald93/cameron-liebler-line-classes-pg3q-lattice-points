**Verdict: minor revision** — I found no numbered result false, but one proof step is false as written (Lemma 3.2), the description of the lattice actually enumerated contradicts Proposition 2.3 (Section 6), and several gate, record and labelling claims are not supported by the material supplied; all are repairable without new mathematics.

**F1 (major) — Lemma 3.2, proof.** "those monomials form a basis of the space of functions F_p⁴ → F_p, of dimension p^4 = v+1" is false for every p ≥ 3: p⁴ = (p−1)v + 1 (p = 3 gives 81 against 41), and the two agree only at p = 2. The monomials of degree divisible by p−1 do not span all functions on F_p⁴. This step feeds rank_p(N) = v − C, hence Theorem 3.1(ii), Corollary 3.3, Theorem 3.5 and Corollary 3.6. The count v+1 itself is correct. Fix: "the p⁴ reduced monomials form a basis of the functions F_p⁴ → F_p; the functions invariant under F_p* are the functions on {0} ∪ points, of dimension v+1, and are spanned by the monomials of degree divisible by p−1". Also say explicitly that the degree-2(p−1) count is v−1−2C, so that 1 + C + (v−1−2C) = v − C.

**F2 (major) — Section 6, "What is exact"; Remark 2.5; Table 2.** "The lattices L′_H are computed exactly: the integer kernel {y ∈ ℤ^k : C_H y = 0}". With C_H the s × k matrix of Proposition 2.3, that kernel is the orthogonal complement of row_ℚ(C_H), of rank k − s. Proposition 2.3 defines Λ_H = ℤ^k ∩ row_ℚ(C_H), of rank s, and Table 2 reports rank s−1. As written, the lattice enumerated is not the lattice of the proposition, and d_H and y₁ are "read off" from the wrong object. Every list in Section 4 depends on this step. Fix: state the matrix whose integer kernel is taken (an equation matrix K with ker K = row_ℚ(C_H), or the weight formulation of Remark 2.5), give it a different symbol, and state the rank check performed (number of zero-tail LLL vectors = s).

**F3 (minor) — Section 8 "What is new"; Section 7 gate paragraph.** "What the searches did not find, and the gate leaves `NONE-FOUND` … is: … Proposition 2.2 … Proposition 2.3 … Corollary 3.3 … Theorem 3.5 … Theorems 4.4–4.5 … Theorem 4.6". The gate verdict for Propositions 2.2 and 2.3, Lemma 2.4, Corollary 3.3, Theorem 3.5, Remark 3.8 and Theorems 4.5 and 4.6 is EXISTS-PARTIAL, so this sentence misreports the gate in the direction of novelty. Section 7 lumps "`NONE-FOUND` or `EXISTS-PARTIAL`" without saying which row has which verdict. Remark 3.8 appears in both the EXISTS-FULL sentence ("the structure behind Remark 3.8") and the partial list. Fix: give the verdict per row and replace "leaves `NONE-FOUND`" by the actual verdicts.

**F4 (minor) — Section 8 and Section 7, stabiliser orders.** "the stabiliser orders and numbers of sets in Theorems 4.4–4.5 (for q = 5)": Theorem 4.5 is not about q = 5. Section 4.5 itself says the orders 93 (q = 5, x = 12) and 657 (q = 8) are those "stated there" in [18], and Section 4.6 quotes [11] for the (q²−1)/2 family. The claim of unrecorded stabiliser orders is therefore too wide. Fix: restrict it to the orders not derivable from [18] and [11] (1920, 600, and 15600 if not in [9] or [22]) and to the set counts, and drop Theorem 4.5 from the claim.

**F5 (minor) — Remark 3.8, Section 8, Remark 3.4.** Section 8 asserts that [12] "contains … specialised, the structure behind Remark 3.8" and that "Remark 3.8 is the specialisation of [12]". Remark 3.8 says "we did not check it", Remark 3.4 says Table 1 was not compared with [12], and the coverage paragraph says "not checked in detail". Fix: either carry out the specialisation or call it an expectation everywhere. The sentence "We expect |A₀| = q^{…} for all q" needs a label (conjecture/expectation); the status table gives only "computation". Remark 3.4 states "A₀ is not elementary abelian" for every non-prime q on the evidence of three cases; restrict it to q = 4, 8, 9 or cite the exact statement of [12].

**F6 (minor) — Abstract, Section 1, Section 8 coverage.** "This is contained in a known theorem of Sin" and "by Sin [34] for prime fields" are assertions about a source that "was not read in full". Fix: attribute to [12] (read) and cite [34] "as quoted in [12]".

**F7 (minor) — Section 7 against the verification record.** These Section 7 claims have no counterpart in VERIFICATION.md as supplied:
- the prior-art gate (26 rows, `check_gate.py` passes, decision REFRAME, frozen "before the first `.lean` file");
- "Layer 12's four reports (models from four families)" — the record says "several model families";
- "`LAYER13_BLIND.md`: 10 statements, no difference of content".

Fix: add them to the record or cite the file that supports each. The "26 rows (one per numbered statement and computation record)" does not match the 23-row status table; reconcile. State which revision the layer-12 reviews read, since "one frozen revision" cannot be this final text if their findings were dispositioned.

**F8 (minor) — Table 1 reproduction (C, G).** The status table labels Table 1 "reproduced computation (FLINT and prime-by-prime)". The re-run list in Section 7 and the record contains `snf_check.py 2 3 5 7` only. `cl_det.py` and `cl_det_local.py`, which produce the q = 4, 8, 9 rows, are not listed as re-run; the record mentions `cl_det_local.py` as "re-run" only in a parenthesis about `local_snf.py`. The q = 8, 9 valuations feed Remark 3.8 and the q = 8, 9 rows of Table 3. Fix: list the re-run with its output, or relabel the q = 8, 9 rows as shipped, not reproduced. Also the Table 1 caption says "For q ≤ 7 it was computed with FLINT", while Section 6 says "FLINT for q = 3, 5, 7, prime by prime for q = 4, 8, 9"; make q = 2 and q = 4 consistent.

**F9 (minor) — Section 9 against Section 7.** "The orders of the stabilisers and the numbers of sets for q = 4, 5 rest on nauty computations in the supplement; not all were re-run (Section 7)". Section 7 says every fresh result file agrees, including "stabilisers", and its not-re-run list contains no nauty computation. One of the two is wrong; fix it.

**F10 (minor) — untraceable numbers (D).** The node estimates have no reproduced source:
- "about 10¹¹ nodes each" (q = 5 involution, x = 10, 12);
- "10¹² to 10^{14.6}" (involutions with 12 and 32 fixed points — groups never run, "not in the shipped data either");
- "10^{11.0} and 10^{11.3}" (q = 7, order 5);
- "about 10¹⁰ nodes" (q = 11, order 19).

The record says `estimate.py` was not re-run, and the paper's not-re-run list omits this. Fix: give the command for each or mark them as unreproduced estimates. The same applies to the restricted counts "10^{5.5}" and "10^{0.3}" in Section 5; name the log line.

**F11 (minor) — Section 6, running times.** "the fixed-point-free involution 606 s" against "took six minutes for x ≤ 8" (606 s is about ten minutes). "the order 41 ten to twenty minutes (1354 s in the fresh run)" (1354 s is about 22.6 minutes). Fix the figures.

**F12 (minor) — completeness of Theorems 4.1, 4.3–4.5.** "The agreement with [15, 24, 22] for q = 3, 4, 5 is the main evidence" gives no evidence for the non-existence statements of Theorem 4.5 not covered by Theorem 4.6 or by [2, 6] (q = 8 order 13; q = 9 orders 41 and 13; q = 11 order 61). These include parameters the paper calls open. The independent CP-SAT check stopped at x = 5 for q = 3, so the count 33696 is not exactly confirmed either. Two fixes are available:
- Run the exact CP-SAT count already used for Theorem 4.6 on the Table 2 systems (ranks 8–63).
- Use the gap: for integer y, |y − ½1|² = k/4 + Σ y_j(y_j − 1) ∈ k/4 + 2ℤ≥0, so the radius can be inflated by 1 instead of 10⁻³ at no cost in output, which removes the sensitivity of the radius test (Gram–Schmidt accuracy remains).

Until then, the statement of Theorem 4.5 should say that completeness is uncertified.

**F13 (minor) — "not formalised" lists (B).** Section 1.2, the Section 7 "What is not proved in Lean" paragraph and the statement sheet omit:
- the structural content of Theorem 3.1(ii) (A₀ ≅ (ℤ/p)^C, the invariant factors);
- Corollary 3.3 ([Λ:R] = |A| and both determinant formulas);
- the kernel/rank part of Lemma 2.1;
- Proposition 2.3 as a whole.

Section 1.2 names Theorem 3.1(i) twice. Fix: add the missing items. The record's sentence that `Arith.lean` proves "the two congruences of Corollary 3.6" overstates two conditional divisibility identities over ℤ with no primality, no N and no class; reword it as the paper does in Section 1.1.

**F14 (minor) — gate coverage of cited declarations (B, C).** `cube_dist_rat_eq_iff` and `star_zOf` are cited as formalising Proposition 2.2 and Lemma 2.1 in Section 1.1, the status table and the statement sheet, yet are "not in the required list" of `gate.sh`. Only the 81-constant sweep covers them. Fix: add them to the required list (40 declarations) or stop citing them as headline items.

**F15 (minor) — battery record inconsistencies (C).** 
- (a) Layer 5 reports "2 without hypotheses" while layer 8 reports "11 hypothesis-free" over the same 41 statements. I count 11 hypothesis-free statements in the sources, so 9 of the "39 probed ok" were vacuous probes or the two layers use different definitions; say which.
- (b) `radius_shift` and `coset_nearest` are SAT-certified, while their verbatim aliases `bridge_radius_shift` and `bridge_coset_nearest` are "unresolved". Identical statements cannot differ, so this is a tooling artefact and should be recorded as such.
- (c) The hypotheses of `star_chi`, `N_mul_NT` and `r_dvd_sum_of_orbits` are trivially satisfiable (P = Unit with q²+q+1 lines through it; X empty, k = 0). Supply these witnesses rather than leave "unresolved". The same witnesses show the Lean hypotheses do not characterise PG(3,q); this is worth one sentence in Section 1.2.
- (d) The record says "2 definitions `bridge_lineCount`, `bridge_zOf`, `bridge_C`", which lists three.
- (e) The record header says "battery on the same tree" as the pin, but the battery ran at `f56e8ad`.
- (f) Layer 9 reports "7 flagged no-bridge" and the paper explains this by a heuristic "which does not see the explicit `Bridge.lean` bridges", although it flagged one has-bridge. List the 8 notions with their bridges or report the layer as not passed.

**F16 (minor) — interpretation gap (H).** "the bridges, anchors, reviews and blind restatement narrow that gap": the bridge file is definitional aliases (`bridge_zOf := zOf`) plus verbatim re-proofs. It cannot narrow a semantic gap, and the paper itself says "aliases … not identifications". Fix: remove "bridges" from that sentence. In the abstract, "The elementary lattice, cube and congruence arithmetic is formalised" should read "incidence-count, cube and congruence arithmetic", since no lattice occurs in the Lean. The docstring of `coset_nearest` ("equivalently |z − p_x1|² ≥ b p_x(1 − p_x)") describes an inequality that is not a conjunct; the paper is correct, the docstring should be corrected.

**F17 (minor) — labels (C).** The status table uses "computation" (Remarks 3.4, 3.8; Table 3), which is not one of the five declared labels. The numbered statements of Sections 2–3 carry no label at the statement, unlike Theorems 4.1–4.6. Lemma 4.2 is "prose" but its fixed-point and fixed-line counts are computed; label it "prose + reproduced computation" at the statement. The check of Corollary 3.3 "from the invariant factors against Corollary 3.3" repeats the corollary's own derivation and is not independent; either compute det(L′) from a basis Gram matrix or say so.

**F18 (minor) — references (D, F).** 
- "Rodgers' thesis [33] was not consulted" (Section 8), while [33] is the 2013 article, as the coverage paragraph says; correct the sentence.
- [4] is cited for "the parameters 32, 36 and 37 left open for q = 9", but its title concerns PG(n,7) and PG(n,8); check the reference.
- Entries [11]/[12] and [31]/[32] are out of alphabetical order; [13] and [11] are given as arXiv only.
- Theorem 4.6's identification with LA, the remark after Theorem 4.4 on involutions, and several statements in Section 4.5 rest on the author's unrefereed deposits [2]–[7]; say so at each place, not only in Section 9.

**F19 (informational) — Section 4.6 and Section 9.1 wording.** "there is no other non-trivial base class with an H_q-invariant class" is garbled. Question 1's "A class is determined by a form of degree 6 … and a residue modulo 8" omits x and the ambiguity of Remark 3.7. Question 3's "a few hours" sits oddly with the enumeration not having been run. Section 5's "none should be expected without an algebraic reason" draws a conclusion from a count the same section calls "not a usable estimate"; soften it.

**F20 (informational) — house format (F).** The header carries "Final version, 2026-12-22" and a pipeline status line (a version token and process text). The abstract runs to roughly 340 words; check it against the limit. The parenthesis in "repository commit `107a9a4` (the battery at … plus the root `PDLattice.lean` 4)" is mis-nested. I found no machine names, no US spellings and no bracketed citations in the abstract.

**Checked, no issue:**
- **(A) proofs.** Lemma 2.1, Propositions 2.2 and 2.3, Lemma 2.4 (including Σ(n_P − x) = xq(q+1) and the six applications), Theorem 3.1(i)–(ii), the line-sum argument of Lemma 3.2, Corollary 3.3, Theorem 3.5 (orders), Corollary 3.6, and Remark 3.7 (the converse and the trivial-class examples).
- **(A) Lemma 4.2.** Group orders, class counts, and the fixed-point and fixed-line pairs I recomputed by hand.
- **(A) Table 1.** All multiplicities, |A₀| and all eight log₁₀ det(L′) values recomputed.
- **(A) Table 2.** All s and k values recomputed from the fixed counts; several invariant-class counts agree with the normaliser formula |N_G(H)|·c/|Stab| (q = 5 orders 31, 3, 5; q = 4 order 5; q = 8 order 73).
- **(A) Group orders and set counts.** 16848; 913 920; 30 225 000; 312 000 000; 724 440 000; 1 062 720; and the log₁₀ |PΓL(4,q)| values.
- **(A) Point-count data.** n_P multiplicities and residues for q = 3, 5, 11, and the Jacobi-sum values for q = 5, 9, 13, 17.
- **(A) Section 5.** The Table 3 entries I recomputed (q = 3, 5, 7, 8, 9, 11), the asymptotic constant 2.066 and the q = 101 value.
- **(G) Counts.** 702 = Σ over the eleven q of the number of x in [3, (q²+1)/2], and 11 PASS lines.
- **(B) Lean.** Every Lean statement named in Sections 1.1 and 7 says what the paper says it says (domains, hypotheses, the three conjuncts of `coset_nearest`, x : ℕ). The declaration counts 10/8/7/16 = 41 and 35 + 3 = 38, the line total 631, and the anchor `Cube.lean:40` are correct. The three surviving mutants are true statements.
- **(D) Numbering.** No duplicate statement numbers; all references are cited and all citations resolve.