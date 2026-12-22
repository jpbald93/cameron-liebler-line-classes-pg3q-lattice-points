# LAYER 15 — claim by claim against the signed prior-art gate

Gate: `GATE.md` (26-row frozen claim sheet, decision REFRAME, signed before the first Lean file;
`SCOUT.md` carries the search record, searches of 2026-12-22). Revision audited: `PAPER.md` of
this deposit (sha256 in `records/frozen_revision.txt`). Rows follow the printed statements of the
paper.

| printed claim / statement | gate row | gate verdict and source | what the paper may say — and says |
|---|---|---|---|
| Lemma 2.1 (χ identity; L′ rank v−1) | C1 | `EXISTS-PARTIAL` — definition [10] Cameron–Liebler 1982, [32] Penttila 1991; the spread identity is the elementary proof | proved in one paragraph; no priority claim; ✓ |
| Proposition 2.2 (coset x𝟏_{star(P₀)} + L′; nearest to ½𝟏) | C2 | `NONE-FOUND` (arXiv `Cameron-Liebler ∧ lattice` 2, no lattice; `∧ closest vector` 0; `∧ Fincke–Pohst` 0; survey [27] read, no lattice) | stated as new subject to the gaps of the gate; the enumeration method itself is attributed to [19], [35]; ✓ |
| Proposition 2.3 (H-invariant lattice coset; d_H) | C3 | `EXISTS-PARTIAL` — orbit model [2, §2.2] (as Remark 2.5 says); the lattice form and d_H statement not found | [2] cited in Remark 2.5; the lattice form claimed; ✓ |
| Lemma 2.4 (w = (n − χ𝟏)/(q(q+1)); r ∣ q(q+1)χ) | C4 | `EXISTS-PARTIAL` — [6] (author's own; Thm 1.3 for ord_r(q) = 4, 3, 2) and [2] for q = 7 | [6], [2] cited after the lemma; the short proof given; ✓ |
| Theorem 3.1(i) (A ≅ A₀ × ℤ/(q+1), qA₀ = 0) | C5 | `EXISTS-FULL` — arXiv:math/0312506 (Chandler–Sin–Xiang, Trans. AMS 2006) Thm 3.1: all invariant factors p-powers except the last ×(q^r−1)/(q−1) gives it for r = 2 | cited in §1 ("by Sin [34] … and Chandler, Sin and Xiang [12]"); the paper says "so this is not new"; the short proof is its own; ✓ |
| Theorem 3.1(ii) (q = p: invariants 1, p, p(p+1)) | C6 | `EXISTS-FULL` — Chandler–Sin–Xiang Thm 3.1 + Thm 3.3 with t = 1, n = 3, r = 2 | same; the paper gives a proof "in a few lines" and claims only the proof, not the result; ✓ |
| Lemma 3.2 (dim F = C(p+2,3); F = ker Nᵀ) | C7 | `EXISTS-FULL` — Delsarte–Goethals–MacWilliams [14], Hamada [26], Assmus–Key [1]: projective generalised Reed–Muller code of order 2(p−1) | cited as "the classical fact"; proof given; ✓ |
| Corollary 3.3 (det(R)², det(L′)², prime-q form) | C8 | `EXISTS-PARTIAL` — elementary from the invariant factors (CSX Thm 3.1/3.3) and the Gram determinant; the closed form not found stated | claimed as an elementary corollary; ✓ |
| Remark 3.4 (A₀ not elementary abelian; CSX) | C9 | `NONE-FOUND` (own computation of Table 1) + CSX [12] for the general structure; the paper says "not compared" | reproduced computation; the "not compared" wording kept; ✓ |
| Theorem 3.5 (W = ℤ^v + ℤ·𝟏/(p+1) + (1/p)U) | C10 | `EXISTS-PARTIAL` — the paper itself says "may well be implicit in [34]" (Sin 2000, metadata only); CSX [12] determine the invariants; the explicit W not found | claimed with the hedged sentence kept in §8 and the gate gap recorded; ✓ |
| Corollary 3.6 (two congruences) | C11 | `EXISTS-FULL` — (a) [32] Penttila 1991 and [23] Gavrilyuk–Metsch 2014; (b) [2, Lemma 2.2] p = 7, [2, Prop 9.1] all p | the text says "Both are known" and cites [32], [23], [2]; no priority claim; ✓ |
| Remark 3.7 (converse; residues determine n_P; trivial classes) | C12 | `NONE-FOUND` | claimed as the converse; ✓ |
| Remark 3.8 (|A₀| = q^{C(q+2,3)} for q = 4, 8, 9; expectation) | C13 | `EXISTS-PARTIAL` — q = 4, 8, 9 own computation; general formula consistent with CSX Thm 3.3 but not derived here | the numbers are given as computed; the expectation is stated as not checked; ✓ |
| Theorem 4.1 (PG(3,3), no assumption) | C14 | `EXISTS-FULL` (classification) — Drudge thesis [15], quoted in [22]; orbit lengths 16848, stabiliser 720, n_P multiplicities own computation | "This is Drudge's classification [15]"; the stabiliser/count data are stated as computed; ✓ |
| Lemma 4.2 (prime-order subgroups of PΓL(4,4), PGL(4,5)) | C15 | `NONE-FOUND` | elementary enumeration; no priority language; ✓ |
| Theorem 4.3 (PG(3,4), collineation-fixed) | C16 | `EXISTS-FULL` (classification) — Gavrilyuk–Mogilnykh [24] with no stabiliser assumption; Govaerts–Penttila [25]; stabiliser order 2160 and 913 920 sets own computation | [25], [24] cited; the text calls the computation "an independent confirmation of the part … that concerns classes with symmetry"; ✓ |
| Theorem 4.4 (PG(3,5), odd prime order) | C17 | `EXISTS-FULL` (nine classes ↔ five families) — Gavrilyuk–Matkin [22] Thm 1.1; stabiliser orders 1920, 93, 15600, 600, numbers of sets own computation | [22] cited; the text says "with their theorem every non-trivial class … has a stabiliser of order divisible by 3"; the orders and counts are stated as own computation; ✓ |
| Theorem 4.5(i)–(iv) (q = 7, 8, 9, 11) | C18, C19 | `EXISTS-PARTIAL` — order 19 [2],[6]; x = 25 for order 5 [6]; X₂₇ and its stabiliser [18]; x = 41 Bruen–Drudge [9], x = 40 [13, 17], x = 36 solver [7]; the remaining orders/counts not found | the text attributes each known piece ([2], [6], [18], [9], [13], [17], [7]); the rest stated as computation; ✓ |
| Theorem 4.6 and the two x = 144 kinds (q = 17) | C20 | `EXISTS-PARTIAL` — families [13], [17], [33], [5], [18]; completeness of the H_q lists, empty rows q = 3, 4, 7, 16, 19, second x = 144 class not found (draft says so) | the text attributes the families and says "As far as we found, it is not stated in the literature…"; the second class is claimed with the Rodgers-thesis caveat; ✓ |
| §5 Gaussian count and Table 3 | C21 | `NONE-FOUND` — volume/det heuristic standard ([19], [35]-type); comparison own computation | labelled heuristic; the paper says "not a usable estimate here"; ✓ |
| §6 software, exactness, checks, running times | C22 | `NONE-FOUND` — own records | reproduced computation, traced in `VERIFICATION.md`; ✓ |
| §8 prior-art paragraph and "what is new" | C23, C24 | `EXISTS-PARTIAL` — the hedged paragraph agrees with the search; CSX [12] verified (C5–C6); Sin [34] not read; congruences known (C11); the q = 5 stabilisers not found | the paper keeps its hedged wording ("we did not find", "not found is all that such a search can say") and the coverage limits; the "what is new" list names only the gate's `NONE-FOUND`/`EXISTS-PARTIAL` rows; ✓ |
| Table 1 (Smith normal form of N) | C25 | `EXISTS-FULL` — Chandler–Sin–Xiang [12] Thm 3.3 for all q; q = 4, 8, 9 computed here | [12] cited; values reproduced; ✓ |
| §6 checks (`snf_check.py` … `singer_cpsat.py`) | C26 | `NONE-FOUND` — own records | reproduced / recorded in `REPRO.md`; ✓ |

**What is new in this paper** (as the text claims). The gate leaves `NONE-FOUND` or `EXISTS-PARTIAL`
with the noted gap: Proposition 2.2 (coset-nearest-centre formulation), the lattice form of
Proposition 2.3, Lemma 2.4's divisibility statement for the applications, Corollary 3.3's closed form,
Theorem 3.5 and Remarks 3.7–3.8, the stabiliser orders and numbers of sets of Theorems 4.4–4.5, the
complete H_q-invariant lists of Theorem 4.6 and the second q = 17, x = 144 class, and the Gaussian
comparison of Section 5. `EXISTS-FULL` rows are cited as known: Theorem 3.1(i)–(ii), Lemma 3.2,
Corollary 3.6, Theorem 4.1's classification, Theorem 4.3's classification, Theorem 4.4's list,
Table 1. The search gaps of `GATE.md` apply: Sin [34], Drudge [15], Govaerts–Penttila [25] and
Rodgers' thesis [33] were not read in full; the author's Zenodo notes are cited as the draft quotes
them; no zbMATH/Scopus; Mathlib only for the Lean query.
