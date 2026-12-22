# LAYER 14 — restatement audit (statement by statement against the source)

Revision audited: `PAPER.md` of this deposit (sha256 in `records/frozen_revision.txt`); source: the
author's manuscript `cameron-liebler-paper-D-lattice-points.pdf` (21 December 2026) = `paperD.tex` in
the supplement, with proofs; the Lean declarations at commit `e81f6a2`; the reproduced computations
(`REPRO.md`, `VERIFICATION.md`). Auditor: Genspark (separate pass over the text and the sources). The
statements of Sections 2–4 and the wording of §5–6 are the author's; this audit checks the house
format did not change any printed statement and that the printed sentence says what the source
(proof, Lean declaration or computation record) establishes.

Method: one row per numbered statement in printed order. **S** = what the source establishes (from
the source side: the proof, the Lean declaration as stated, or the check record); **C** = comparison.
Every numeric statement that can be re-derived was recomputed (see the last column; details in
`REPRO.md` and `NUMBERS.md`).

| id | printed statement | S (source side) | C |
|---|---|---|---|
| L2.1 | Lemma 2.1: χ(z) = Σ_ℓ z_ℓ/(q²+q+1) = Σ_{ℓ∈S} z_ℓ for every spread; χ maps Λ onto ℤ, ker of rank v−1 | proof: spread partitions the points; each point on q²+q+1 lines; star(P) has χ = 1. Lean: `sum_zOf`, `chi_eq`, `spread_sum`, `star_zOf`, `star_chi` (for an abstract table N with the point counts; spread as hypothesis) | identical; the Lean statement is a narrower (abstract) version and §1.1 says so |
| P2.2 | Proposition 2.2: coset x1_{star(P₀)} + L′; |z − ½1|² ≥ b/4 (equiv. |z − p_x1|² ≥ b p_x(1 − p_x)) with equality iff 0/1 | proof: coset = {z ∈ Λ : χ(z) = x}; integer square ≥ ¼; slice identity. Lean: `cube_dist_any`, `cube_dist_eq_iff_any`, `cube_dist_rat`, `cube_dist_rat_eq_iff`, `radius_shift`, `coset_nearest` (the bound and equality test for Σ z_i = x(q²+q+1); the coset existence is prose) | identical; the equality-form `|z − p_x1|²` is `coset_nearest`'s third clause |
| P2.3 | Proposition 2.3: H-invariant vectors = row space of C_H, rank s; Λ_H, χ_H, d_H, L′_H rank s−1; no parameter not a multiple of d_H; coset t y₁ + L′_H at distance √k/2 | proof: Nᵀ injective ⇒ w H-invariant; rows independent; rest as P2.2. Not formalised | identical (prose) |
| L2.4 | Lemma 2.4: z = Nᵀw with w = (n − χ(z)1)/(q(q+1)); r ∤ q(q+1) ⇒ r ∣ d_H | proof: Nz = NNᵀw = q(q+1)w + χ(z)1; orbits have length r. Lean: `N_mul_NT`, `N_mulVec_zOf`, `r_dvd_sum_of_orbits` (identity and divisibility step; collineation statement prose) | identical; Lean covers the arithmetic, stated as such in §1.1 |
| R2.5 | Remark 2.5: weights form = orbit model of [2, §2.2]; LLL/BKZ + Fincke–Pohst with squared radius k/4 + 10⁻³ | described computation (`cl_groups.py` etc.); [2] cited as in the draft | identical; "block size up to 30" in the draft, kept |
| T3.1 | Theorem 3.1(i) A ≅ A₀ × ℤ/(q+1), qA₀ = 0; (ii) q = p: A₀ ≅ (ℤ/p)^C, C = C(p+2,3), invariants 1 (v−C), p (C−1), p(p+1) | proofs as in the draft §3; (ii) uses Lemma 3.2; known: [12] Thm 3.1, 3.3 (gate C5, C6). Lean: `choose3_mul`, `inv_product` (arithmetic) | identical; the draft and the paper both attribute (ii) to [12] ("contained in a theorem of Sin; we give a short proof") |
| L3.2 | Lemma 3.2: dim F = C(p+2,3); F = ker_Fp Nᵀ | proof: reduced polynomials independent; line-sum identity; projective Reed–Muller code of order 2(p−1) [14], [1, Ch. 5]; rank count, [26] | identical; cited; no Lean for the monomial count |
| C3.3 | Corollary 3.3: [Λ:R] = |A|, det(R)² = (q+1)(q²+q+1)(q(q+1))^{v−1}, det(L′)² = (q²+1)q^{v−1}(q+1)^{v−2}/|A₀|²; prime q: with C | proof as draft (Gram matrix eigenvalues; torsion group of ℤ^b/Nᵀℤ^v; u = 1/(q²+q+1)) | identical; checked numerically q = 2, 3 in `checks/independent_check.py`; the exponent identity is Lean (`det_exponent_nonneg`) |
| R3.4 | Remark 3.4: for prime powers A₀ not elementary abelian (Table 1); structure in [12]; not compared | Table 1 computation; [12] cited | identical |
| T3.5 | Theorem 3.5: W = ℤ^v + ℤ·(1/(p+1))1 + (1/p)U, U = {u ∈ ℤ^v : u mod p ∈ F} | proof: Nᵀ1 = (p+1)1; Nᵀu ≡ 0 mod p for u ∈ U; orders | identical; the draft's hedge "may well be implicit in [34]" is in §8 |
| C3.6 | Corollary 3.6: (a) n_P mod p+1 independent of P; (b) n_P ≡ x + f(P) mod p, f of degree p−1; dual version | proof from Lemma 2.4 and Theorem 3.5; cited as known ([32],[23],[2]); checked on all p = 3, 5 classes (`poly_check.py`). Lean: `congruence_a_int`, `congruence_b_int` (arithmetic consequence) | identical; Lean is the integer arithmetic only, stated in §1.1–1.2 |
| R3.7 | Remark 3.7: converse; residues determine n_P unless n_P ∈ {0, 1, p²+p, p²+p+1}; at most 1 + C residues; trivial classes' (f, residue) | proof via Thm 3.5 and Lemma 2.4; Lean: `residues_determine` | identical; verified: for p = 3, the four exceptional values are as printed (`residues_determine`), and the trivial class f values are checked in `poly_check.py` |
| R3.8 | Remark 3.8: q = 4, 8, 9: |A₀| = 2⁴⁰ = 4²⁰, 2³⁶⁰ = 8¹²⁰, 3³³⁰ = 9¹⁶⁵ = q^{C(q+2,3)}; expectation for all q | `cl_det_local_q*.json`, `checks_D.py`; 4²⁰ = 2⁴⁰ etc. verified; [12] Thm 3.3 for the general q | identical; the "read off from [12], not checked" wording kept |
| L4.2 | Lemma 4.2: the prime-order subgroup classes of PΓL(4,4) (11) and PGL(4,5) (11) with fixed point/line counts | proof as draft (Jordan types; Lang's theorem); representatives computed in `clgeom.py elements_of_prime_order`; counts in the `cl_groups_q4/log` and `cl_groups_q5/log` logs | identical; the (fp, fl) pairs match the types in the fresh `cl_groups_q4/q5` JSON (`s, k` rows of Table 2) |
| T4.1 | Theorem 4.1: PG(3,3): 80, 1080, none, none, 33696 sets; two orbits of 16848, stabiliser 720; polarity/complement exchange; Drudge [15]; n_P ∈ {3,7,11} mult. 15,15,10, n_P − 5 ≡ 2Q(P) mod 3 | `q3_all.py`; `summary.py`; `bd_check.py`; independent CP-SAT re-enumeration | identical; every number recomputed (fresh `q3_all.json` = shipped; CP-SAT: see `VERIFICATION.md`) |
| T4.3 | Theorem 4.3: PG(3,4) collineation-fixed: x = 7 unique, stabiliser 2160, 913 920 sets, five stabiliser types and no other six | `cl_groups.py 4 ...`, `cl_frob4.py`, `summary.py`; [24], [25] | identical; 2160·913920 = |PΓL(4,4)| checked (`checks_D.py`) |
| T4.4 | Theorem 4.4: PG(3,5) odd-prime-order fixed: nine classes as printed; sets 30 225 000, 312 000 000, 724 440 000; order-3 (6,2) fixes all nine; none by (0,26), (6,31), (31,56); involution assertion | `cl_groups.py 5 ...`, `summary.py`, `bd_check.py`; [22] | identical; numbers recomputed; the nine classes and the "fixed by (6,2): 960, 1920, 4560" are `checks_D.py` checks |
| T4.5 | Theorem 4.5(i)–(iv) | `cl_groups_q7/q8/q9`, `cl_cheap_q11_r61`, `q9_order41`; attributed pieces [2], [6], [18], [9], [13], [17], [7] | identical; numbers recomputed (order 41: 40 classes, two classes, stab 1 062 720; q = 8: 27(7), 28(14), 29(7), 657) |
| T4.6 | Theorem 4.6: H_q-invariant classes q ≤ 19; base table; q = 17 x = 144 two kinds; centraliser orbits; four-fold kind = [5]; stabiliser orders; x + 1, x + 2 | `cl_singer_q*.json`, `singer_cpsat.log`, `singer_torus.log`, `ba26d_check.log`; [5], [18], [33] | identical; base counts and the n_P sets for x = 144 recomputed (`checks_D.py`: 16 with eight values, 4 with five) |
| T1 | Table 1 | `cl_det_q3/q5/q7`, `cl_det_local_q4/q8/q9`, `snf_check.py`; [12] for the general statement | identical; recomputed; independent FLINT SNF q = 2, 3, 4 matches |
| T2 | Table 2 (27 rows) | `summary.py` types; fresh `summary.json` equals shipped | identical |
| T3 | Table 3 and the §5 text | `count_table.py`, `count_table.log`; formula of Cor 3.3 and Rem 3.8 | identical; the 28 values and the asymptotics (2.066; q = 101: 0.448, 0.444) recomputed |
| §5 | the heuristic reading (too large by 10^{0.4}–10^{4.0}; below 10^{−30} for q = 11; (q^{1/3}/2.07)^{q³}) | `count_table.py` values; algebra of the 10^ exponents | identical; labelled heuristic |
| §6 | software, exactness, checks list, running times | `REPRO.md`; the supplement README; fresh logs | identical; running times of the fresh machine differ (the paper quotes the README's two-core times; the fresh runs are listed in `REPRO.md`) |

**Not covered.** The proofs were not re-derived line by line (the author's proofs are the source; the
audit checks that the printed statement matches the source statement and, where formalised, the Lean
declaration); the attributed literature statements ([2]–[7] as quoted by the draft) were not re-read;
the statements of the Questions subsection are the author's open questions, not claims.

**Outcome.** No discrepancy between the printed statements and their sources was found. Three
notational changes were made in the house format: `\mathbf{1}` is printed as `1`, `\binom{n}{k}` as
the product form `(p+2)(p+1)p/6`, and the proof-end marker is omitted; none changes a statement.
