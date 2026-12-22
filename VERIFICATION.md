# VERIFICATION — PaperD

Pinned revision: `PAPER.md` final (sha256 in `records/frozen_revision.txt`); Lean tree commit
`e81f6a2952e32ff9193a4885c5e8982b78d70c9e`, where the battery ran (Lean 4.25.0, Mathlib v4.25.0; module `PDLattice`; 631 lines
in the four statement files: `Cube.lean` 167, `Frame.lean` 195, `Arith.lean` 149, `Bridge.lean` 120,
plus `Sat.lean` 150 (the layer-8b non-vacuity witnesses) and `PDLattice.lean` 5; 41 statement
declarations and 20 non-vacuity witness theorems (61 theorem/lemma declarations), 38 required gate
declarations (35 of the 41 statements plus the 3 bridge definitions; the auxiliary lemmas are not
required); battery at `e81f6a2`, `records/battery/`).

## Lean (layers 1–9; `records/battery/`)

| check | result |
|---|---|
| `lake build PDLattice` | exit 0, modules `PDLattice`, `PDLattice.Cube`, `PDLattice.Frame`, `PDLattice.Arith`, `PDLattice.Bridge`, `PDLattice.Sat` |
| `gate.sh` | PASS (38 declarations, standard axioms only); sweep of all 107 `PDLattice` constants standard |
| axioms of the headline declarations | `propext`, `Classical.choice`, `Quot.sound` only; no `sorryAx` |
| `tests/tamper.sh` (six planted statement defects) | 6/6 rejected, tree restored |
| theorem statements audited | 41 statement declarations (10 Cube, 8 Frame, 7 Arith, 16 Bridge) and 20 non-vacuity witness theorems (`Sat.lean`): 61 theorem/lemma declarations |
| conclusion mutations (layer 4) | 256 mutants: 240 rejected by error, 1 by heartbeat timeout (`bridge_coset_nearest`; a timeout is not a refutation of the mutant), **15 SURVIVED**, 0 unattributed: `cube_term_ge` (`1 ≤ (2t−1)²` → `1 ≤ (3t−1)²`, still true), `det_exponent_nonneg` (`2C ≤ v−1` → `3C ≤ v−1`, still true since p² ≥ p for p ≥ 1), `coset_nearest` (b/4 → b/5, a weaker true bound), and twelve mutants of `*_sat` witness theorems whose mutated conclusions are the same statement after evaluation (`(0 : ℕ)²` → `(0 : ℕ)³`, `{0}` → `{1}` on `Fin 1`, `satN 0` → `satN 1`, `0·1` → `0·2`); all fifteen benign. No mutants generated for four declarations (`congruence_b_int`, `r_dvd_sum_of_orbits`, `bridge_congruence_b_int`, `bridge_r_dvd_sum_of_orbits` — divisibility statements) |
| contradiction probe (layer 5) | no contradictions detected: 0 contradictory, 39 probed ok, 22 without hypotheses, 0 invalid, 0 timeout |
| hypothesis ablation (layer 6) | 83 deletion tests: removing each of the 83 explicit hypotheses makes the existing proof fail (83 needed, 0 unused, 0 skipped, 0 timeout, bad controls 0) — a proof-deletion outcome, not a claim that a hypothesis is mathematically necessary |
| linter (layer 7) | 0 warnings in 5 files (library; no scratch files) |
| satisfiability (layer 8) | 61 theorem records: 50 SAT-CERTIFIED (19 with hypotheses, 11 hypothesis-free, 20 closed), 11 unresolved, 0 stmt-invalid. Of the 41 statement records 30 are SAT-CERTIFIED (17 deterministic, 4 deterministic-pattern, 9 model-witness) and 11 unresolved in the step-2b search. `Sat.lean` supplies a closed non-vacuity witness (`*_sat`) for 20 of the 30 statements with hypotheses — the 11 unresolved in step 2b and the 9 certified there only by a model witness; the layer-8b probe links all 20 (11 of them not certified by step 2b; 0 rejected), reported as SAT-BY-WITNESS separately from SAT-CERTIFIED. Layer 8 + 8b credit 41/41 statement records, 0 unresolved. The 20 witness theorems are not results of the paper; as closed records they are themselves SAT-CERTIFIED by step 2b. |
| bridge inventory (layer 9) | 11 notions (the 8 before and `satN`, `satW`, `satZ`), 1 flagged has-bridge, 10 flagged no-bridge by the heuristic (which does not see the explicit `Bridge.lean` bridges) |


Notes on the battery records: (i) layer 5's "no hypotheses" count (22: `cube_term_ge`,
`sq_eq_one_iff_binary` and the 20 closed witness theorems) and layer 8's "hypothesis-free" count
(11 statements) use different syntactic criteria and are not comparable; (ii) the layer-8b links are
a separate credit (SAT-BY-WITNESS): a `*_sat` theorem is credited for a statement when Lean finds in
its elaborated proof term a closed full application of that statement (every binder at concrete
data, every hypothesis discharged); nine of the twenty linked statements are also SAT-CERTIFIED by
the step-2b model-witness search, eleven are not; (iii) the hypotheses of `star_chi`, `N_mul_NT`,
`r_dvd_sum_of_orbits` are trivially satisfiable (the witnesses use one point, one line, q = 0;
`Fin 1` for X), so the Lean hypotheses do not characterise PG(3,q); the same holds for the other
witnesses (`b = 1`, `z = 0`, `p = 0`; `q = 0`, `x = 1`, `z = 1`); (iv) layer 9 flags `C`,
`bridge_lineCount`, `bridge_zOf`, `bridge_C`, `pointCount`, `zOf`, `incMatrix` and the three witness
tables `satN`, `satW`, `satZ` as no-bridge by its heuristic, which does not see the explicit
`Bridge.lean` aliases; (v) the battery ran at the pinned commit `e81f6a2` (records in
`records/battery/`; the earlier battery at `f56e8ad` is kept in `records/battery_f56e8ad/`).

**What the Lean development proves.** `Cube.lean`: `cube_dist_any` (`Cube.lean:40`), `cube_dist_eq_iff_any`
(`Cube.lean:56`), `cube_dist_rat` (`Cube.lean:89`), `cube_dist_rat_eq_iff` (`Cube.lean:95`),
`radius_shift` (`Cube.lean:105`) and `coset_nearest` (`Cube.lean:127`) — the cube bound, its equality
test, the slice identity and the combination for the coset slice of Proposition 2.2. `Frame.lean`:
`sum_zOf` (`Frame.lean:34`), `chi_eq` (`Frame.lean:52`), `spread_sum` (`Frame.lean:61`), `star_zOf`
(`Frame.lean:75`), `star_chi` (`Frame.lean:84`) — the weight identities of Lemma 2.1 for an abstract
incidence table N (every point on q²+q+1 lines; one line through every pair; spread as a hypothesis);
`N_mul_NT` (`Frame.lean:99`) and `N_mulVec_zOf` (`Frame.lean:126`) — NNᵀ = q(q+1)I + J and
Nz = q(q+1)w + (Σw)𝟏; `r_dvd_sum_of_orbits` (`Frame.lean:179`) — the divisibility step of Lemma 2.4.
`Arith.lean`: `C` (`Arith.lean:31`), `C_pos`, `choose3_mul`, `inv_product`, `det_exponent_nonneg`,
`residues_determine` (`Arith.lean:87`), `congruence_a_int` (`Arith.lean:133`), `congruence_b_int`
(`Arith.lean:142`) — the binomial and the invariant-factor arithmetic of Theorem 3.1(ii) and
Corollary 3.3, the residue statement of Remark 3.7, and the two congruences of Corollary 3.6.
`Bridge.lean` gives the layer-10 bridges (3 definitions `bridge_lineCount`, `bridge_zOf`, `bridge_C`
and 16 bridge lemmas; aliases, not identifications with finite geometry). `Sat.lean` is not a
result of the paper: `satN`, `satW`, `satZ` and twenty `*_sat` closed non-vacuity witnesses, each a
closed application of one of the statements with hypotheses at concrete data (one point on one
line, q = 0, w = 0; b = 1, z = 0, p = 0; q = 0, x = 1, z = 1), credited by the layer-8b probe as
SAT-BY-WITNESS.

**What is not proved in Lean.** No incidence structure of PG(3,q) is constructed: P, L and the
table N are variables with their counts as hypotheses, and the only inhabitants supplied are the
trivial witness tables of `Sat.lean` (one point on one line, q = 0), which do not characterise
PG(3,q); the existence of the coset
x𝟏_{star(P₀)} + L′ and the lattice L′ are prose; the rank statements of Propositions 2.2–2.3 are prose;
Lemma 2.4's statement about collineations is prose (only its identity `N_mulVec_zOf` and its
divisibility step `r_dvd_sum_of_orbits` are Lean); Theorem 3.1(i) as a group isomorphism, Lemma 3.2's
monomial count and projective Reed–Muller description, Theorem 3.5, the representation
n_P − x = p(p+1)z_P + pa + (p+1)u_P, the converse of Remark 3.7 beyond `residues_determine`, Remarks
3.4 and 3.8, Lemma 4.2, all computations (Theorems 4.1–4.6, Tables 1–3), Section 5 and Section 6 are
prose, cited or reproduced computation. The battery (layers 1–9) does not show that the formal
statements express the prose; the bridges, anchors, reviews and blind restatement narrow that gap
and do not close it.

## Prior-art gate

`GATE.md`: 26-row claim sheet frozen before the first Lean file (2026-12-22Z; `formalization_started_at`
later than `prior_art_finished_at`), decision REFRAME; `check_gate.py` passes; `SCOUT.md` is the search
log (arXiv 17 queries, OpenAlex 18, Mathlib grep, web searches, five texts read). `EXISTS-FULL` rows:
Theorem 3.1(i)–(ii) (C5–C6) and Table 1 (C25) from the general invariant-factor theorem of
Chandler–Sin–Xiang [12], which is also the general form behind Remark 3.8 (the specialisation to
Remark 3.8 is not carried out here; its gate row C13 is `EXISTS-PARTIAL`); Lemma 3.2 (DGM [14],
Hamada [26], Assmus–Key [1]); Corollary 3.6 ([32], [23], [2]); Theorem 4.1 (Drudge [15]); Theorem 4.3
(Gavrilyuk–Mogilnykh [24]); Theorem 4.4 (Gavrilyuk–Matkin [22]). `NONE-FOUND`: Proposition 2.2 (C2),
Remark 3.7 (C12), Lemma 4.2 (C15), Table 3's comparison (C21). `EXISTS-PARTIAL`: the lattice form of
Proposition 2.3 (C3), the divisibility statement of Lemma 2.4 (C4), Corollary 3.3's closed form (C8),
Theorem 3.5 (C10), Remark 3.8 (C13), the numbers of sets and stabiliser orders of Theorem 4.4 and the
orders of Theorem 4.5 (C17–C19), the H_q-invariant lists of Theorem 4.6 and the second x = 144 class
(C20). Checked on the final text: §7's two paragraphs and §8's "What is new" name exactly these rows
with these verdicts. (An earlier review prompt's summary line listed Proposition 2.2 among the
`EXISTS-PARTIAL` rows; that was an error in the prompt summary, not in the gate or in the paper, which
follow C2 = `NONE-FOUND`; the prompt text is corrected.)

## Reproduced computations (`records/repro/`, `REPRO.md`, `NUMBERS.md`)

- Supplement zip sha256 `faf7214c12b6207c8ddd30df2f1243d4d5fc1867359f05c50d89fba09a397903` freshly unpacked: `SHA256SUMS` 86/86 OK; `checks_D.py` on the shipped results: 57 PASS, 0 FAIL, ALL CHECKS PASSED.
- Second fresh copy with all result files deleted, supplement scripts re-run: `q3_all.py` (33696 sets at x = 5, two orbits of 16848, stabiliser 720); `cl_groups.py` q = 4 (10 types), q = 5 (9 types: the involution (0,26) has x = 4, 6, 8 complete and empty, 10, 12 not enumerated), q = 7 (orders 19, 5; order 5 in 13 min, rank 79), q = 8 (73, 13), q = 9 (orders 41 and 13; order 41 1354 s); `cl_frob4.py`; `cl_cheap.py 11 61`; `q9_order41.py`; `cl_singer.py` and `singer_cpsat.py` for q = 3, 4, 5, 7, 8, 9, 11, 13, 16, 17, 19 (11 PASS lines, 702 cases agree); `singer_torus.py`; `ba26d_check.py` (PASS); `poly_check.py` (PASS); `bd_check.py` (PASS); `cl_det.py 3 5 7` and `cl_det_local.py 4 8 9` (Table 1); `count_table.py`; `snf_check.py 2 3 5 7` (PASS, q = 7 333 s); `summary.py`; `checks_D.py` on the fresh results (57 PASS, 0 FAIL). Every fresh result file agrees with the shipped one ignoring `cert`, the generator matrix and timings (class lists, stabilisers, orbit data, distributions, invariant factors, Tables 2–3 values).
- Independent re-implementation `checks/independent_check.py` (no supplement import): builds PG(3,q) for q = 2, 3, 4; incidence counts and NNᵀ = q(q+1)I + J OK; FLINT Smith normal form reproduces Table 1 for q = 2, 3, 4; the Corollary 3.3 formula gives log₁₀ det(L′) = 4.354, 16.472; CP-SAT enumeration of the PG(3,3) classes: CP-SAT enumeration gives 80 classes at x = 1, 1080 at x = 2 and none at x = 3, 4; for x = 5 the enumeration was stopped after 20 minutes (too slow in CP-SAT) and only a feasibility search was run (a witness of 65 = 5·13 lines); Corollary 3.6 and the line criterion on the classes: 0 failures; squared distance of a class = b/4 = 32.5.
- Not re-run: the 12- and 32-fixed-point involutions for q = 5 and x = 20, 25 for q = 7 order 5 (not in the shipped data either); the `estimate.py` node estimates (recomputed inside `cl_groups`/`cl_cheap`); `local_snf.py` standalone (its routine is used by `cl_det_local.py`, re-run). The record is `REPRO.md` and `records/repro/`.

## Layers 10–15

Layer 10: `Bridge.lean` (layer-10 bridges: 3 definitions and 16 restatement lemmas; they are aliases,
not identifications with finite geometry). Layer 11: every Lean name and every `File.lean:NN` anchor
in the paper exists at the pinned commit and points at a declaration line (`namecheck.py` exit 0;
`STATEMENT_SHEET.md`). Layer 12: independent full-remit reviews of frozen revisions by four model families
(gpt-6.3-astra, claude-opus-5-5, gemini-4-argon, claude-fable-5-2), dispatched concurrently: four
reports on r1 (`records/frozen_revision_r1.txt`), four on r2 (`records/frozen_revision_r2.txt`) and a
confirmation on r3 (gpt-6.3-astra) and one full report on r5 (gpt-6.3-astra), after the layer-8 witnesses were added, applied in the present revision; the triage is in `REVIEW_TRIAGE.md`, the reports in `reviews/`. Layer 13: blind restatement of the formalised core from a prose extract by an independent model that
wrote neither the Lean nor the paper (10 statements, `records/PaperDBlind.lean`, type-checked with
`sorry` only); the comparison with the real statements, by inspection, is in `LAYER13_BLIND.md`
(10 pairs, no difference of content, encoding differences only). Layer 14: restatement audit
`LAYER14.md`. Layer 15: claim-by-claim table `LAYER15_CLAIMS.md` built from the signed gate.
