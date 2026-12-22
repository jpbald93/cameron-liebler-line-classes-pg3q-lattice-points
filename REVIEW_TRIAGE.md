# REVIEW TRIAGE — PaperD

Reviews of the frozen revision r1 (`records/frozen_revision_r1.txt`: PAPER.md sha256
`5ed8c6dd…`, prompt `reviews/prompt_full_r1.txt` sha256 `7bbac4c0…`), dispatched concurrently on
2026-12-22: gpt-6.3-astra (effort high), claude-opus-5-5 (effort low), gemini-4-argon (the
Gemini proxy), claude-fable-5-2 (effort medium, 128k output budget; the three heavy-model runs
completed). The prompt contained the paper, VERIFICATION.md, the Statement Sheet and the Lean
sources; the supplement, REPRO.md, NUMBERS.md, GATE.md and the layer files were not in the prompt
(they are in the deposit) — the reviewers note this (Astra F27, Fable scope note).

## Round 1 — four reports on r1

| id | finding (short) | disposition |
|---|---|---|
| Astra F1; Opus F10; Fable F1 | "exactly the vectors of the coset nearest to ½1" is false when no class exists (q = 3, x = 3, 4); same slip in Prop. 2.3 ("the smallest distance that occurs") | **applied in r2**: the abstract, §1 and Prop. 2.3 now say the classes are the vectors of the coset attaining the lower bound, which is a universal bound; the sentence in the proof of Prop. 2.2 is added |
| Astra F3; Fable F3 | enumeration geometry: centre and radius not specified precisely; "no pruning" not stated | **applied in r2**: Remark 2.5 now states the projection: y₀ = (x/d_H)y₁ reduced, d² the squared distance from ½1 to the affine span, radius k/4 − d² plus 10⁻³, "without pruning"; §6 repeats "without pruning" and says the 10⁻³ inflation is a slack, not an error bound |
| Astra F4 | integer-kernel construction does not prove saturation | **applied in r2**: §6 states the construction {y ∈ ℤ^k : W C_H y = 0} = ker C_H ∩ ℤ^k by LLL on (I | W C_H), a basis of the full kernel; how d_H and y₁ are read off is stated |
| Astra F5; Fable F3 | exact checks of returned vectors do not bound floating-point omissions; new negative claims rest on an uncertified enumeration | **partly applied**: §6 now says the 10⁻³ inflation is the main uncertified step, the enumeration returns at most 10⁶ vectors and "complete" is reported only below that cap, and the labels "computation"/"not certified" are kept; no CP-SAT cross-check of the Theorem 4.5 negatives was run (cost); not claimed otherwise |
| Astra F7; Argon F3 | lemma 3.2 sentence on the number of functions (dimension v+1) and on Σ s^i for i = 0 | **applied in r2**: the space of functions has dimension p⁴ = v+1 and the scalars select degree divisible by p−1; the sum is 0 also for i = 0 in F_p |
| Astra F8; Fable F15 | Remark 3.4 "For prime powers" contradicts Thm 3.1(ii) | **applied in r2**: "For a prime power q that is not prime" |
| Astra F9 | Thm 3.5 overstates its dependence on the Smith group (elementary extension to prime powers) | **declined** (remark only; the paper's proof is as drafted and the wording is hedged) |
| Astra F10 | Remark 3.7 / Question 1 exceptional points | **declined** (Remark 3.7 carries the qualification; minor wording of the draft kept) |
| Astra F11; Fable F7 | Remark 3.8: EXISTS-FULL vs expectation, attribution to [12] vs [34] | **partly applied**: §7 and §8 no longer list Remark 3.8 in the "new core"; the text and Remark 3.8 ("can be read off from [12], not checked") kept; abstract attribution left as the known theorem |
| Astra F14 | complementary orbit distributions (q = 3 x = 5; x = 13, stab 93) | **applied in r2**: one orbit stated, the complementary values {2, 6, 10} given |
| Astra F15; Fable F8 | Table 2, row q = 4, r = 17: "3–8" enumerated with d_H = 17 | **applied in r2**: entry is "–" (summary.json: empty complete list), as the caption says |
| Astra F16; Opus F2; Fable F2 | [11] order formula 3(q³−1)(q²+q+1)/2 impossible | **applied in r2**: [11] was checked: "the 'cyclic' family [7],[8], admitting a group of order 3(q−1)(q²+q+1)/2" (p. 2 of arXiv:1807.09118); the paper now quotes 3(q−1)(q²+q+1)/2 = 3(q³−1)/2, which equals 186 (q = 5, with a correlation) and 1092 (q = 9) |
| Astra F17; Fable F9 | "for q = 13 no other non-trivial class is H_q-invariant" contradicts unions | **applied in r2**: "no other non-trivial base class ... (with the unions with a star or a plane this gives the parameters 85 and 86, and the complements)" |
| Astra F18; Fable F9 | q = 2 unexplained; complementation to the full range | **partly applied**: Thm 4.6 now says q ≥ 3, the range empty for q = 2; the half-range convention is stated in §4 and §4.6 |
| Astra F19 | second q = 17 class: "its group is smaller" beyond the computation | **applied in r2**: "its stabiliser in the centraliser is H₁₇ (we did not compute its full stabiliser)" |
| Astra F20 | q = 11 "of Bruen–Drudge type"; rounding of the Table 3 lower bounds | **applied in r2**: "have the point counts of the Bruen–Drudge type ..."; Table 3 row q = 8 is "≈ 11.20, ≈ 11.50, ≈ 11.20" |
| Astra F21 | asymptotics wording; max_x P ≥ 1 "exactly for q ≤ 7"; the large-q comparison | **partly applied**: p_x → ½, "∼", "among the primes q < 400 only for q = 2, 3, 5, 7"; the volume argument kept |
| Astra F22 | restricted counts 10^{5.5}, 10^{0.3} without a formula | **applied in r2**: they are the `log10_pred` values of `cl_groups.py` (the count in the H-invariant lattice of rank s−1), named in §5 |
| Astra F23; Opus F1; Fable F4 | §1.1 and §7 overstate `coset_nearest`: the p_x-inequality is not a Lean conjunct; x : ℕ | **applied in r2**: §1.1 and the status row now say "the bound b/4 and the two equality tests ... the p_x-inequality follows from `radius_shift` and the b/4 bound, both Lean, but is not a conjunct"; "x : ℕ in Lean" stated; the Lean docstring corrected |
| Astra F25; Opus F6, F7; Argon F1; Fable F5 | Lean docstrings (`monomials_dim` listed but absent; Frame credited with coset existence; prime-order permutation wording); "2 definitions" vs 3; Check.lean count | **applied in r2**: docstring-only commit `107a9a4` (no line-number change; anchors unchanged), `gate.sh` and `tests/tamper.sh` re-run there; VERIFICATION says 3 definitions and explains the 38 required declarations (35 of 41 + 3 bridge definitions); "root 4" separated from the 631 lines |
| Astra F26; Opus F9; Fable F15 | status labels: Thm 3.1(i) cited [12], Cor 3.6 own proof, Lemma 4.2 computation, "Tables 1–3" in §1.2 | **applied in r2** |
| Astra F27 | supplied material lacked the supplement and records | **declined as a paper change**: the deposit contains them; recorded here |
| Astra F28; Fable F12 | independent check: CP-SAT x = 5 only a witness; q = 4 for Cor 3.3 | **applied in r2**: §7 says x = 5 was stopped after 20 minutes and only a witness found; the status rows qualify Cor 3.3 (q = 2, 3) and Table 1 (q = 2, 3, 4) |
| Astra F29 | CP-SAT "exact integer arithmetic" wording; ablation scope | **partly applied**: the ablation row notes that only explicit hypotheses are tested; the CP-SAT sentence kept (it states the exact model) |
| Astra F30; Opus F5; Fable F6 | [33] is the article, not a thesis; Rodgers' thesis not in the references; "symmetry-free hypothesis" reversed in the overlap table | **applied in r2**: "Rodgers' thesis was not consulted ([33] is his 2013 article)"; §4.6 says "the published searches of Rodgers [33] report classes with parameter (q²−1)/2"; the overlap table now reads "with a collineation hypothesis in 4.3 and 4.4; [24] and [22] have no symmetry hypothesis" |
| Astra F31; Opus F3; Fable F13 | "new core" overclaims (items the paper attributes elsewhere) | **applied in r2**: §7 and §8 rewritten: the gate's rows listed with their qualifications (orbit model [2], Lemma 2.4 a reformulation, Thm 3.5 possibly implicit in [34], Remark 3.8 a specialisation of [12], Lemma 4.2 elementary); stabiliser orders qualify "for q = 5" |
| Astra F32; Opus F11; Fable F18 | abstract ("integer row space", length, no citations), "Final version" block, [8] "draft", typos ("Their", "Theorem 4.1–4.6", "Table 1–2") | **applied in r2**: abstract rewritten (297 words, no bracket citations, "integral points of the row space"); [8] "manuscript"; typos fixed. **Declined**: the house format requires the "*Final version, date*" block with the pin (check_paper_format §1–2) — the skill's house rule wins |
| Opus F4 | overlap-table q = 4 claim (Govaerts–Penttila not read) | **applied in r2**: "not in the sources read for q = 5 (and [25] was not read for q = 4)" |
| Opus F8 | run times and type counts (§6 vs §7) | **applied in r2**: "ten PGL(4,4) types (the eleventh, the Baer involution, is `cl_frob4.py`)"; times "ten to twenty minutes (1354 s in the fresh run)" |
| Opus F12 | `det_exponent_nonneg` certifies non-negativity only; layer 8 leaves N_mul_NT, star_chi unresolved although an empty P satisfies them | **applied in part**: the status row says "certifies only non-negativity"; the layer-8 note kept as recorded |
| Fable F10 | traceability: cl_det_local, restricted counts, estimate.py, 26 vs 23 rows, 38 of 41 | **applied in r2**: `cl_det.py`, `cl_det_local.py`, `local_snf.py` and `estimate.py` added to §6; restricted counts named; 38/41 explained; the gate's 26 rows are the claim sheet (the status table groups tables) |
| Fable F11 | §7 vs VERIFICATION mismatches; layers 12–14 outcomes | **applied in r2**: "2 definitions" fixed; "not re-run" items named; layer 13 "with `sorry`", its 10 statements and outcome; layer 12's four reports named |
| Fable F14 | §8 wording ("org. proofs", "Mathlib at the Lean pin", [4] for q = 9) | **applied in r2** for the first two; [4] citation left as the draft has it (**declined**: not verified here) |
| Fable F16 | ablation scope; degenerate tables; no mutation coverage for two declarations | **applied in r2**: the ablation row notes explicit hypotheses only; the paper already says the structure is not shown to be inhabited and that four declarations have no mutants |
| Fable F17 | chronology, "ten types", 631 + root, timing | **applied in r2** (gate frozen 2026-12-22 before the first Lean file; other items as above) |

**Result of round 1**: all major findings applied or answered; the revision r2 was rebuilt (23 pp,
format 0/0) and sent to the same four models for a second round on the frozen r2
(`records/frozen_revision_r2.txt`, prompt sha256 `d735e31b…`).

## Round 2 — four reports on r2 (`records/frozen_revision_r2.txt`, prompt sha256 `d735e31b…`)

Verdicts: gpt-6.3-astra **major revision** (33 items, 12 of them informational "checked no issue"),
claude-opus-5-5 **minor revision** (4 findings), gemini-4-argon **minor revision** (5 findings + 1
informational), claude-fable-5-2 **minor revision** (19 findings, 5 informational). The main defect
all four report is that the sentence added to §6 in r2 described the enumerated lattice wrongly (the
integer kernel of C_H instead of the row space of Proposition 2.3): the sentence was rewritten in r3
(K a basis of {z : C_H z = 0}, k − s rows; Λ_H = {y : K y = 0}, L′_H = {y : K y = 0, Σ|O_j|y_j = 0};
ranks checked and printed; d_H and y₁ from the integer kernel of K). The r3 text is the corrected
description confirmed against `clsolve.py`.

| finding (reviewer ids) | disposition |
|---|---|
| §6 lattice description wrong (Astra F1, F2; Opus F1; Fable F2) | **applied in r3**: corrected construction as above; the saturation argument (zero-tail rows of the LLL basis, row count = expected rank) stated |
| Lemma 3.2 dimension sentence (Astra F3; Opus F2; Fable F1) | **applied in r3**: p⁴ reduced monomials basis all functions; scalar-invariant subspace has dimension v+1 and basis the monomials with p−1 | Σe_i; degree-2(p−1) count v−1−2C stated |
| completeness of Thms 4.1, 4.3–4.5 and floating-point slack (Astra F4; Fable F12) | **partly applied**: r3 adds the parity remark (|y−½1|² = k/4 + Σ y_j(y_j−1), inflation by 1 lossless) and a sentence at Theorem 4.5 that completeness is uncertified; the paper already labels the theorems "computation" and §6/§9 state the uncertified step; no CP-SAT cross-check of the Theorem 4.5 negatives was run |
| Remark 3.7 q = 5 example (Astra F5) | **applied in r3**: class x = 12, its unions with star(P) ({7,…,31}) and with line(π) ({0,6,12,18,24}) |
| Remark 3.7 / Question 1 (Astra F6, F7) | **declined** (minor wording of the draft; "for a given x" inserted) |
| abstract: H-invariant coset and d_H (Astra F8) | **applied in r3**: "for H-invariant classes with d_H | x the same holds in k coordinates with rank one less than the number of point orbits" |
| Remark 2.5 complexity sentence (Astra F9) | **applied in r3**: "enumeration in dimension s−1, not k; cost depends on s−1, det L′_H and the basis" |
| Cor 3.3 vector u; Remark 3.4 q = 4, 8, 9; Remark 3.8 expectation (Astra F12, F13; Fable F5) | **applied in r3**: "the vector u with all entries 1/(q²+q+1)"; "For q = 4, 8, 9, A₀ is not elementary abelian"; Remark 3.8 "a specialisation of [12] that we did not carry out"; status row qualified |
| base classes, upper half (Astra F17) | **applied in r3**: the complement involution B ↦ comp(B ∪ star(P) ∪ line(π)), parameter q²−1−x, reconstructs the upper half |
| §5/§9 language: "of order" factor, "small for q ≥ 8" (Astra F20; Fable F19) | **partly applied**: §9 phrase replaced ("below 1 for every q ≥ 11"); the factor sentence of §5 left as the draft |
| p vs q in the abstract; Remark 3.7 "for a given x"; §4.4 "all classes"; Thm 4.6 n_Q; coverage note (Argon F1–F5) | **applied in r3** |
| stabiliser-order novelty too wide (Opus F3; Fable F4) | **applied in r3**: order 93 = 3(q²+q+1) of the x = 12 class is [18]; 1920, 600 and the numbers of sets are the new data; "Theorem 4.4–4.5" corrected to Theorem 4.4 |
| running times 606 s vs six minutes; 1354 s (Opus F4; Fable F11) | **applied in r3**: "606 s on the fresh machine", "606 s for x ≤ 8 in the fresh run", "the order 41 about ten minutes (the shipped log 622 s; 1354 s in the fresh run)" |
| gate verdicts per row; "novelty" sentence misreports EXISTS-PARTIAL (Fable F3) | **applied in r3**: §7 and §8 name the NONE-FOUND / EXISTS-PARTIAL / EXISTS-FULL rows explicitly |
| Sin [34] not read (Fable F6) | **applied in r3**: "(as quoted in [12])"; abstract says "a known theorem" |
| §7 vs VERIFICATION gaps (gate paragraph, four families, layer 13 outcome; Fable F7) | **applied in r3**: VERIFICATION now has a Prior-art gate section, names the four model families and the revisions r1, r2, and the layer-13 outcome |
| Table 1 reproduction list, caption (Fable F8) | **applied in r3**: `cl_det.py 3 5 7` and `cl_det_local.py 4 8 9` are in the re-run list; caption "FLINT for q = 2, 3, 5, 7; prime by prime for q = 4, 8, 9" |
| §9 sentence on nauty re-runs (Fable F9) | **applied in r3** |
| node estimates (Fable F10) | **partly applied**: `estimate.py` named in §6 and in the §7 not-re-run list; values not reproducible here |
| "not formalised" list additions: Thm 3.1(ii) structure, Cor 3.3 (Fable F13) | **applied in r3** |
| required gate list omits `cube_dist_rat_eq_iff`, `star_zOf` (Fable F14) | **declined**: the required list is a selection of 35 of the 41 plus 3 definitions; the ✓81-constant sweep covers all; explained in §7 |
| battery notes: layer 5 vs 8 counts, alias artefact, trivial witnesses, layer 9 list (Fable F15) | **applied in r3** in VERIFICATION.md notes (i)–(v) |
| "bridges … narrow that gap"; abstract "lattice … arithmetic"; docstring (Fable F16) | **applied in r3** (wording; docstring already corrected in `107a9a4`) |
| labels "computation" → "reproduced computation" (Fable F17) | **applied in r3** for Remarks 3.4, 3.8 and Table 3 rows |
| references: [4] for q = 9; ordering (Fable F18) | **declined**: the citation is the draft's and was not verified |
| "no other non-trivial base class … with an H_q-invariant class" wording (Fable F19) | **applied in r3** |

**Result of round 2**: all major findings applied (the §6 lattice description, Lemma 3.2, the gate
verdict list, the stabiliser-order claim, the times); revision r3 was rebuilt (23 pp, format 0/0,
abstract 296 words) and sent to gpt-6.3-astra for a confirmation round on the frozen r3
(`records/frozen_revision_r3.txt`, prompt sha256 `00a85ebc…`).

## Round 3 — confirmation on r3

One report: gpt-6.3-astra, **major revision** (29 items, 8 informational "checked"). It found one
mathematical error introduced in r3 and several wording/attribution points. All applied in r4:

| finding | disposition |
|---|---|
| F1 (major): the r3 reconstruction sentence for the upper half of the base-class table is false ("complement of B ∪ S or B ∪ T of parameter q²−2−x") | **applied in r4**: the identities of the review are now printed: B* = complement(B ∪ S ∪ T), χ(B*) = q²−1−x, complement(B ∪ S) = B* ∪ T (parameter q²−x), complement(B ∪ T) = B* ∪ S, complement(B) = B* ∪ S ∪ T; the base classes above the midpoint are the B*, and the extensions and complements recover the range from the lower-half search |
| F3 (major): orientation of the augmented matrix (I_c \| W Mᵀ), saturation argument, count c − rank M | **applied in r4**: §6 states the c × (c + a) matrix (I_c \| W Mᵀ), that the LLL row operations are unimodular (so the zero-tail rows span a saturated sublattice of the rational kernel = the full integer kernel), and that the routine returns c − rank M rows; the scripts print the ranks |
| F2, F4 (completeness; missing primary records in the prompt) | **declined as text changes**: unchanged; the deposit contains the scripts, logs and records; the paper's labels and §6/§9 statements already say completeness is uncertified, and r4 adds the parity remark (r3) and the sentence at Theorem 4.5 |
| F7: "constant on the points of PG(3,p)" wording | **applied in r4**: "takes the same value at all nonzero scalar multiples ... invariant under the nonzero scalars, hence well defined on the projective points" |
| F8: Theorem 3.5 should reset q = p | **applied in r4**: "Let p be a prime, q = p, and N the incidence matrix of PG(3,p) as before" |
| F9: abstract converse too imprecise | **applied in r4**: "With the size condition they characterise the integer point-count vectors of the integral row-space vectors of weight x" |
| F10: Remark 3.8 expectation used beyond primes | **applied in r4**: Remark 3.8 notes that the expectation is not used below (computed orders for q = 4, 8, 9; Theorem 3.1 for primes) |
| F14: "Lemma 4.2 shows that for q = 4, 5 every class occurs" | **applied in r4**: "every subgroup type required for Theorems 4.3 and 4.4 is represented" |
| F16: abstract scope "all classes ... listed" | **applied in r4**: "the classes ... are listed via their base classes" |
| F18: §9 "too large wherever classes exist with complete lists"; Table 3 q = 8 rounding | **applied in r4**: "for the nontrivial classes with complete lists"; Table 3 q = 8 row "≥ 11.19, ≥ 11.49, ≥ 11.19" |
| F19: multiplicative "factor of order"; "below 1 for every q ≥ 11" | **applied in r4**: logarithmic form "log P ≈ −(1/3 + o(1)) q³ log q"; the bound P^{1/(v−1)} ≤ √(πe/2) q^{−1/3+1/(3q)} < 1 for q ≥ 11 is stated |
| F22: C_pos needs p ≥ 1 | **applied in r4** in §1.1 and the Statement Sheet |
| F24: "Theorems 4.1–4.6 are computations" incl. Lemma 4.2; "all classes for p = 3, 5" | **applied in r4**: "Theorems 4.1 and 4.3–4.6 are computations (Lemma 4.2 is a prose classification whose fixed-point counts are computed)"; "checked on the classes found for p = 3, 5" |
| F25: the review prompt's remit text called Proposition 2.2 EXISTS-PARTIAL where the gate says NONE-FOUND | **acknowledged**: the mismatch is in the prompt's summary line (`reviews_build_prompt.py` text), not in the paper; the gate's row C2 is NONE-FOUND and the paper follows the gate |
| F12, F17, F20, F26, F27, F28, F29 | **declined** (references to Lang's theorem; CP-SAT technical details; Question 1 wording; bibliographic ordering; the "Final version" block is required by the house format; standardisation of running notation) |

**Final revision r4** = r3 with these edits; rebuilt (23 pp, format 0/0, namecheck 0, abstract 300
words) and froze as `records/frozen_revision.txt`. The deposit contains every report, prompt, log
and record (`reviews/`, `records/`, `checks/`, `scout/`, `lean/`, `supplement/`).

## Layer-8 closure — revision r5 (after r4)

On the requester's word ("Yes close the gaps") the layer-8 gap was closed and the review coverage gap
was addressed: `PDLattice/Sat.lean` (150 lines) adds twenty closed non-vacuity witnesses (`satN`,
`satW`, `satZ` and twenty `*_sat` theorems), each a closed application of one of the statements with
hypotheses at concrete data (one point on one line, q = 0, w = 0; b = 1, z = 0, p = 0; q = 0, x = 1,
z = 1; Fin 1 for X; p = 2, n = m = 0 for `residues_determine`). The Lean tree was committed at
`e81f6a2` and the full battery re-run there (`records/battery/`): 61 theorem/lemma declarations
(41 statements + 20 witnesses), gate PASS 38 declarations, tamper 6/6, sweep 107 constants, 256
mutants (240 rejected by error, 1 by timeout, 15 SURVIVED — the 3 statement survivors and 12 mutants of
`*_sat` theorems whose mutated conclusion is the same statement after evaluation; all benign),
contradiction 0 (39 ok, 22 no-hyp), ablation 83/83, linter 0 warnings in 5 files, layer 8: 50/61
SAT-CERTIFIED, 11 unresolved; layer 8b: 20 links (11 of them not certified by step 2b), 0 rejected;
layer 8 + 8b credit 41/41 statement records, 0 unresolved; layer 9: 11 notions, 1 has-bridge, 10
no-bridge by the heuristic. PAPER.md §1.1, §1.2, §7, VERIFICATION.md, STATEMENT_SHEET.md, NUMBERS.md,
LAYER14.md (pin) were updated; the paper was rebuilt (24 pp, format 0/0, namecheck 0) and frozen as
r5 (`records/frozen_revision_r5.txt`).

## Round 5 — one full report on r5 (gpt-6.3-astra, effort high)

One reviewer on the r5 revision (`reviews/REVIEW_ASTRA63_R5.md`, prompt `prompt_full_r5.txt` sha256
`0e328596…`): **major revision**, 28 findings (F1–F28; F13, F15, F18, F19, F20, F23 informational
checks). All applied or answered in the present revision r6.

| finding | disposition |
|---|---|
| F1 (major): front matter still named pin `107a9a4` / battery `f56e8ad` | **applied in r6**: front matter names the pin `e81f6a2`, at which the battery ran |
| F2 (major): "for q ≥ 11 … P < 1 for every x" not established beyond primes | **applied in r6**: the uniform bound is restricted to primes q ≥ 11 (Corollary 3.3) and q = 4, 8, 9 (Remark 3.8, computed orders); §9 likewise; the general [12] specialisation was not carried out |
| F3 (major): "make an error implausible" inference; completeness conditional | **applied in r6**: §9 rewritten — the exact checks verify each class found but cannot detect an omission, repeating the enumeration is not an independent check; the negative/exhaustive conclusions of Theorems 4.1, 4.3–4.5 are called conditional on the enumeration; Theorem 4.6's exact CP-SAT check is kept separate |
| F4 (major): supplement, records and deposit not in the prompt | **declined as a paper change**: the deposit `PaperD-deposit.zip` contains the supplement, scripts, logs, battery records and NUMBERS.md; the prompt's scope is recorded here |
| F5 (major): layer-8 sentence "each of the 20 statements … left unresolved" contradicted the 11 | **applied**: corrected in both documents — 30 SAT-CERTIFIED + 20 linked − 9 also certified = 41; wording is "the 11 unresolved in step 2b and the 9 certified there only by a model witness" (fixed after r5 was frozen; recorded here) |
| F6 (major): prior-art inventories (Prop. 2.2 `NONE-FOUND` vs remit's `EXISTS-PARTIAL`; Remark 3.8 under both) | **applied in r6**: VERIFICATION §Prior-art gate annotated with gate row ids, separating the `EXISTS-FULL` general theorem (C5–C6, C25) from the `EXISTS-PARTIAL` specialisation C13; the paper follows the gate (C2 `NONE-FOUND`); the prompt remit line that wrongly listed Proposition 2.2 as `EXISTS-PARTIAL` is corrected in `reviews_build_prompt.py` |
| F7 (minor): asymptotic drops the restriction on p_x | **applied in r6**: stated for p_x bounded away from 0 and 1, with the x = 1 factor noted |
| F8 (minor): uniform numerical bound derivation missing | **applied in r6**: the ball-volume bound with n = v−1, C = (q+2)(q+1)q/6 is displayed; C/n ≤ 1/6 + 1/(3q) |
| F9 (minor): integer-kernel saturation needs the rank check | **applied in r6**: the routine checks zero-tail rows are c − rank M and independent and aborts otherwise; conditional; W = 10⁷ is a heuristic |
| F10 (minor): CP-SAT model not specified | **applied in r6**: equations K y = 0, Σ_j |O_j| y_j = x(q²+q+1), 0/1 y, `enumerate_all_solutions`, 300 s limit, no auxiliary variables, model built from the group data only; not a formal certificate |
| F11 (minor): radius inflation sentence | **applied in r6**: next exact squared distance ≥ k/4 + 2, so an inflation up to 1 adds no integer candidate; says nothing about floating-point error; 10⁻³ is a slack |
| F12 (minor): Lemma 3.2 projective restriction | **applied in r6**: one-dimensional kernel generated by the indicator of the origin ∏(1 − X_i^{p−1}), top-degree term gives independence |
| F13, F15, F18, F19, F20, F23 (informational) | checked, no issue |
| F14 (minor): §9.1 question 1 and the exceptional points | **applied in r6**: the modular equality of [23] excludes residues 0 and 1 for x = 21, 24 (ambiguous values 0, 1, 56, 57) |
| F16 (minor): Theorem 4.5(i) and Table 2 | **applied in r6**: exclusion conditional on the completed searches, not a classification; literature [22] (20) and [2, 6] (25) noted; Table 2 caption says dashes and "not enumerated" rows are not classifications |
| F17 (minor): §4.6 identification with [5] | **applied in r6**: the four-fold kind is identified with the family of [5] up to PΓL(4,q)-equivalence (centraliser orbit of length 4, H_q unique up to conjugacy), not as equality of four particular sets |
| F21 (minor): non-vacuity language | **applied in r6**: "no geometric realisation by PG(3,q) for a prime power q is formalised"; the `Sat.lean` witnesses inhabit degenerate data only |
| F22 (minor): mutation/ablation terminology | **applied in r6**: 83 proof-deletion outcomes (not mathematical necessity); a timeout is not a refutation of the mutant |
| F24 (minor): "reproduced computation" label too coarse | **applied in r6**: a footnote distinguishes cited classifications, new witnesses/stabilisers, floating-point-dependent exhaustive claims, the exact CP-SAT lists and the heuristic count |
| F25 (minor): bibliography and overlap table | **applied in r6**: the q = 9 attribution to [4] removed; overlap table row reworded as matching parameters and distributions with the established identifications named; coverage limits already say [33] is the journal article |
| F26 (minor): novelty phrasing | **applied in r6**: Proposition 2.2 is an application of the established closest-vector method, not a new principle; the second q = 17, x = 144 class is stated as distinct from [5], no novelty claimed |
| F27 (minor): abstract and house format | **partly applied**: b and k defined in the abstract; "all classes"/"listed" qualified (completeness conditional, CP-SAT checked); the "*Final version, date*" block is required by the house format gate (`check_paper_format.py`) and kept (as in round 1); `^{...}` exponents remain formula notation |
| F28 (minor): duplication and inventory | **partly applied**: duplicate Layer-12 sentence removed; `cl_det.py 3 5 7` and `cl_det_local.py 4 8 9` added to the §7 re-run list and to REPRO.md; the §7 battery table kept compact, details in the deposit |

**Final revision r6** = r5 with these edits. Frozen as `records/frozen_revision.txt`; the paper rebuilt
(25 pp, format gate 0/0, namecheck 0) and the deposit rebuilt and verified from a fresh unpack.
