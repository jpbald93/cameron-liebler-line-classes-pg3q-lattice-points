**Verdict: minor revision** — I found no false numbered statement, and the arithmetic I could recompute agrees. The revision needs to fix one wrong formula, one misstatement repeated in the abstract and introduction, several paper↔Lean and paper↔record mismatches, a confused treatment of [33], and under-specified completeness for the Section 4 enumerations.

Scope: I had the paper, VERIFICATION.md, the statement sheet and the Lean sources. I did not have the supplement README, NUMBERS.md, REPRO.md, GATE.md or the layer-12–15 files, so claims resting only on those are unconfirmed here.

**F1 (major) — Abstract, §1 "A complete search", Prop. 2.3.** "they are exactly the vectors of the coset nearest to (½,…,½)" is false whenever the coset contains no 0/1 vector (e.g. PG(3,3), x = 3, 4). The nearest vectors then exist and are not classes. Prop. 2.3 has the same slip: "at distance √k/2 …, the smallest distance that occurs". Prop. 2.2 itself is stated correctly (bound b/4, equality iff 0/1). Fix: write "exactly the vectors of the coset at distance √b/2 from ½1, a lower bound for the whole coset" in all three places.

**F2 (major) — §4.6, comparison with [11].** "consistent with the order 3(q³−1)(q²+q+1)/2 quoted in [11]" is arithmetically inconsistent with the orders it is compared to. For q = 5 the formula gives 5766 and for q = 9 it gives 99 372; the paper's orders are 93 (186 with a correlation) and 1092. The values 186 and 1092 equal 3(q−1)(q²+q+1)/2 = 3(q³−1)/2. Fix: correct the formula, check it against the source, and give the exact location in [11], which is a paper on PGL(2,q)-invariant classes.

**F3 (major) — §2.5, §6, Theorems 4.1–4.5 (completeness).** Three points.
- The paper does not say the fplll enumeration ran without pruning. With pruning, every nonexistence statement fails. State it.
- "squared radius k/4 plus 10⁻³, relative to ½1 projected to the span" is ambiguous. If the centre is projected and the radius is not reduced by the squared distance from ½1 to the affine span, the ball is strictly larger than that of Prop. 2.3 (for q = 3, x = 3 that distance squared is 5.2, while non-0/1 points start at b/4 + 2). In that case "the program stops if the enumeration returns a lattice point in the ball that is not 0/1" would be wrong behaviour. Give the exact centre and radius.
- Only Theorem 4.6 has an exact cross-check. The new nonexistence claims of Theorem 4.5 (q = 8 order 13; q = 9 order 13 covering 32, 36, 37; q = 7 order 5 at x ≤ 15) and Theorem 4.4 rest on uncertified floating-point enumeration at ranks 44–79. "Agreement with [15, 24, 22]" says nothing for q ≥ 7. Fix: run the CP-SAT orbit model of Prop. 2.3 on these cases where feasible, or word them as "no class was found by an uncertified enumeration".

**F4 (minor) — §1.1, §7, Lean docstring: `coset_nearest`.** The paper says "both forms of the lower bound hold and each has equality exactly for the 0/1 vectors", and the status table says "the two bounds and their equality tests Lean". The Lean statement has three conjuncts: b/4 ≤ Σ(z_i−½)², its equality test, and the equality test for Σ(z_i−p_x)² = b·p_x(1−p_x). The inequality |z−p_x1|² ≥ b·p_x(1−p_x) is not stated anywhere in Lean. The statement sheet is accurate; the paper is not. Fix: add the fourth conjunct, or write "one bound, two equality tests". Also note that x : ℕ in Lean, against "an integer x" in Prop. 2.2.

**F5 (minor) — Lean module docstrings at the pin.**
- `Arith.lean` lists "`monomials_dim`: the number of exponent tuples … is `C p` (the monomial count of Lemma 3.2)". No such declaration exists, and the paper correctly says the count is not formalised.
- `Cube.lean` says the existence of the coset "is the linear algebra of Proposition 2.2 (module `PDLattice.Frame`)". Frame contains nothing of the kind.
- `Frame.lean` describes `r_dvd_sum_of_orbits` as about "a fixed-point-free permutation of prime order r". The theorem has no permutation and no primality.

Layer 11 checks names in the paper only, so it missed these. Fix the docstrings and re-pin.

**F6 (minor) — [33] and Rodgers.** [33] is the journal article (Des. Codes Cryptogr. 68), but §4.6, §8 and §9 call it "Rodgers' thesis [33]" and say it "was not consulted". The thesis is not in the bibliography. The paper nevertheless asserts what [33] contains: "the searches reported in [33] are for the parameter (q²−1)/2". That contradicts §1 ("(q+1)²/3 … after computer examples of Rodgers [33]") and §4.5 ("found by computer for q < 150 by Rodgers"). The novelty hedge for Theorem 4.6 and the second x = 144 class leans on this sentence. Fix: separate article and thesis in the references, read the article, and correct the sentence.

**F7 (minor) — §3.4, §3.8, §7, §8: Remark 3.8 and [12].**
- §7 lists "the structure behind Remark 3.8" as EXISTS-FULL from [12]. The same paragraph and "What is new" list "Remarks 3.7–3.8" in the new core, glossed "(the converse of the congruences)", which Remark 3.8 is not.
- §8 says [12] was read in full and "contains" the structure. Remarks 3.4 and 3.8 say "We have not compared" and "we did not check it".
- The excuse offered, "We did not read … [34] in full …; Remark 3.8 and the relation of Table 1 to [12] are therefore not checked", is a non sequitur. [34] is not [12].
- The abstract attributes item (2) to Sin [34], which was not read. The status table cites [12].

Fix: derive |A₀| = q^C from [12], or drop the EXISTS-FULL wording. Align the attribution, and remove 3.8 from the new core.

**F8 (minor) — Table 2, row q = 4, r = 17.** "x enumerated: 3–8" with d_H = 17. By the caption ("– if no multiple of d_H lies in the range") and by the rows q = 5/13, q = 8/13 and q = 9/41, this should be "–". Fix the entry or the caption.

**F9 (minor) — §4.6 statements.**
- "for q = 13 no other non-trivial class is H_q-invariant" is false as written. The unions with star(P) and line(π) and the complements are also invariant. Write "no other base class".
- "Let q ≤ 19 be a prime power" includes q = 2. That case is vacuous and was not run (11 values, 702 cases). Exclude it or say so.
- §4 opens with "Throughout, x ≤ (q²+1)/2", but Theorem 4.6 uses 3 ≤ x ≤ q²−2.
- The identification "the four-fold kind consists of the classes of [5]" needs the four classes LA to be distinct and the group of [5] to be conjugate to H_q. Say this.

**F10 (minor) — traceability (D).**
- Table 1 rows q = 8, 9 ("prime by prime") have no script named in §6 or in the §7 re-run list. VERIFICATION.md mentions `cl_det_local.py` and `local_snf.py` only under "Not re-run".
- Table 1 row q = 4 is not in `snf_check.py 2 3 5 7`, though the caption says "For q ≤ 7 … FLINT". Only the independent check covers it.
- The restricted counts 10^{5.5} and 10^{0.3} in §5 have no table and no script.
- The node estimates (10¹⁰, 10¹¹, 10^{11.0}, 10^{11.3}, 10¹²–10^{14.6}) come from `estimate.py`, which was not re-run and is not named in the paper.
- The "26 rows (one per numbered statement and computation record)" do not match the 23-row status table, and no mapping is given.
- "38 required gate declarations" out of 41 theorems is unexplained.

Fix: name the script or record for each item, or mark it "not reproduced".

**F11 (minor) — §7 against VERIFICATION.md (C).**
- §7 omits the "Not re-run" items `estimate.py` and `local_snf.py` that the record lists.
- Layer 13 in the record is a "statement comparison with `sorry`". The paper drops "with `sorry`".
- No outcome is reported for layers 12, 13 or 14 (review findings and their disposition, how many blind restatements matched). The header's "applied" is all that is claimed.
- The record says "2 definitions `bridge_lineCount`, `bridge_zOf`, `bridge_C`", then "3 definitions" later.
- Layer 5 reports "2 without hypotheses" and layer 8 "11 hypothesis-free" for the same 41 statements.
- Layer 8 certifies `radius_shift`, `coset_nearest` and `N_mulVec_zOf` but leaves their verbatim aliases unresolved.

Fix: reconcile the record and report the outcomes.

**F12 (minor) — §7 independent check.** The CP-SAT enumeration of PG(3,3) did not finish at x = 5, so the only non-trivial case of Theorem 4.1 (33 696 sets, completeness) has no independent confirmation. "checks … on the classes" then means the trivial classes and one witness. The Corollary 3.3 check reports only q = 2, 3, although q = 4 was built. The text is honest about this, but the status-table entries read as stronger: "the formula checked numerically" for Corollary 3.3, and "independent check for q = 2, 3, 4" for Table 1. Fix: qualify both entries and add the q = 4 value.

**F13 (minor) — novelty scope (E).**
- The abstract's "add stabiliser orders and numbers of classes as sets" is unqualified. The introduction restricts it to q = 5.
- [15] and [25] were not read, so the overlap-table claim "not in the sources read" for q = 4 is empty.
- §4.5 itself says the order-657 stabiliser is "stated there" in [18], and the Bruen–Drudge stabilisers are classical. Yet §7 and §8 list "the stabiliser orders … of Theorems 4.4–4.5" as new core.
- Lemma 4.2 (classes of prime-order elements of PGL(4,q), which is standard) appears in the §7 new-core list and not in "What is new".
- Corollary 3.3's closed form is a one-line consequence of Sin's theorem; it should not sit in the new core without that caveat.

Fix: qualify the abstract, and remove Lemma 4.2 and the known stabilisers from the new core.

**F14 (minor) — §8 overlap table.**
- "gives org. proofs" is garbled.
- "Theorems 4.1, 4.3, 4.4 restate these lists (the last with the symmetry-free hypothesis)" is backwards. Theorems 4.3 and 4.4 assume a collineation; the cited theorems do not.
- "Mathlib at the Lean pin (`0df444a360`…)" uses "Lean pin" for a second hash, where the Lean pin is `f56e8ad`.
- [4] is titled for PG(n,7) and PG(n,8) but is cited for parameters "left open for q = 9".

Fix each.

**F15 (minor) — labels (C).**
- Corollary 3.6 is labelled "cited" plus Lean arithmetic. Its proof in the paper goes through Theorem 3.5 and should also carry "prose".
- Lemma 4.2 is labelled "prose", but its fixed-point and fixed-line numbers "were computed from representatives". Add "computation".
- §1.2 lists "Table 1–2" and not Table 3.
- Remark 3.4's "For prime powers" should read "for q = 4, 8, 9".

**F16 (informational) — battery scope (B, H).**
- Several instance arguments are unused: `[Fintype P]` in `star_chi`, `[Fintype L]` in `star_zOf` and `spread_sum`, and probably `[DecidableEq X]` in `r_dvd_sum_of_orbits`. "83 needed, 0 unused" must therefore refer to explicit hypotheses only. Say so.
- The hypotheses hpt, hpair and h01 are satisfied by degenerate tables (empty P; one point and one line with q = 0). The SAT certificates therefore carry no geometric content. The paper's "not shown to be inhabited" is accurate.
- `congruence_b_int` and `r_dvd_sum_of_orbits` have no mutation coverage, as the paper states.

**F17 (informational) — chronology and counts.**
- "The claim sheet was frozen before any Lean file", yet the searches "were run on 2026-12-22", the date of the final version and one day after the manuscript. Clarify the order of events.
- §7 says `cl_groups.py` ran for "all ten types" for q = 4; Lemma 4.2, Table 2 and §6 have eleven. Presumably the Baer type is `cl_frob4.py`; say so.
- "631 lines in … root 4" double-counts. The four files sum to 631 without the root.
- §6 gives ten minutes for order 41; the reproduction took 1354 s.

**F18 (informational) — house format (F).**
- The header line carries "Final version", pipeline boilerplate and a commit hash.
- [8] is labelled "draft".
- The abstract is about 300 words. It has no numbered citations.
- Typos: "Their Theorems" (mid-sentence capital), "Theorem 4.1–4.6", "Table 1–2".

**Checked (A); no issue beyond the above.** Lemma 2.1, Props 2.2–2.3 and Lemma 2.4 hold as stated apart from F1. The proofs of Theorem 3.1, Lemma 3.2, Corollary 3.3, Theorem 3.5, Corollary 3.6 and Remark 3.7 go through, including p = 2 (details below). Lemma 4.2's case analysis and every fixed-point and fixed-line count I rederived are right.
- Theorem 3.1: the plane identity q·e_R + 1_π, the splitting, and the invariant-factor count are correct.
- Lemma 3.2: the line sum is correct, and the monomial count 1 + C + (v−1−2C) = v−C is correct.
- Corollary 3.3: det(L′)² rederived. All eight log₁₀ det(L′) values in Table 1 recomputed and agree.
- Table 1: multiplicities sum to v, and the valuations give 2⁴⁰, 2³⁶⁰, 3³³⁰.
- Theorem 3.5: the orders match.
- Remark 3.7: the converse, the residue 1 and f = 0 for star(P₀), and f = −(a·X)^{p−1} for line(π) all check.
- Lemma 2.4: the list of r satisfies r ∤ q(q+1), and every d_H in Table 2 divides q²+1.
- Table 2: every s and k recomputed from the fixed-point and fixed-line counts.
- Group orders and numbers of sets: 16 848, 913 920, 30 225 000, 312 000 000, 724 440 000 and the Table 3 logarithms recomputed.
- Invariant-class counts in Table 2: 4, 8, 24, 1920, 7/14/7, 40 and 48 are consistent with normaliser and Sylow counts.
- Σ n_P checks for q = 3, 5, 11, 13, 17 hold, and the [5, Theorem D] value sets for q = 5, 9, 13, 17 match.
- 702 is the correct case count.
- §5: the asymptotic constant 2.066, the q = 101 value, and the q = 3 entries of Table 3 (x = 1, 5) recomputed.

**Checked (B); no issue beyond F4, F5, F16.** `cube_dist_*`, `radius_shift`, `sum_zOf`, `chi_eq`, `spread_sum`, `star_zOf`, `star_chi`, `N_mul_NT`, `N_mulVec_zOf`, `r_dvd_sum_of_orbits`, `C`, `C_pos`, `choose3_mul`, `inv_product`, `det_exponent_nonneg`, `residues_determine` and `congruence_a_int/b_int` say what §1.1 says. The declaration counts 10/8/7/16 = 41 and three bridge definitions are correct. The spot-checked anchors `Cube.lean:40` and `Arith.lean:31` are correct. The "not formalised" lists are honest.

**Checked (G).** The numbers quoted in §7 (86/86, 57 PASS, the script list, 702 cases) agree with VERIFICATION.md apart from F11.

**Checked (H); no issue beyond F11.** The interpretation-gap statements in §§1.2, 7 and 9 are plain and not overclaimed.

**References.** All of [1]–[35] are cited in the text; issues with [4], [11] and [33] are noted above.