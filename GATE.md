---
paper: PaperD_lattice
gate_version: 1
claims_frozen_at: 2026-12-22T19:15:00Z
prior_art_started_at: 2026-12-22T19:15:30Z
prior_art_finished_at: 2026-12-22T19:16:30Z
formalization_started_at: null
decision: REFRAME
---

# GATE — PaperD: Cameron–Liebler line classes of PG(3,q) as lattice points

**Naming note.** `AFM/PaperD/` already holds the published Clifford-configuration paper (October 2026,
DOI 10.5281/zenodo.23378578); it is left untouched. This paper's directory is `AFM/PaperD_lattice/`.

**Timing disclosure.** Pre-formalisation gate. The draft (`incoming/cameron-liebler-paper-D-lattice-points.pdf`,
Draft 21 December 2026, 15 pp; text `incoming/paperD.txt`) and its supplement (`incoming/…-supplement.zip`,
87 files, unpacked to `supp/` for reading) predate this gate; no `.lean` file for this paper existed in
the workspace before the gate. The claim sheet was transcribed from `paperD.txt` (all numbered items,
Sections 1–6) and `supp/README_D.md` before any search result was read; the searches ran from 19:15Z
and the verdicts were recorded after the freeze. Rows C20–C24 audit the paper's own computation,
priority and framing statements.

**Scope.** Rows per numbered statement and computation record. `lean name` is the planned declaration
(or `—` where the row is a cited input, a reproduced computation, prose, or open).

## Claim sheet (frozen at `claims_frozen_at`)

| id | claim (hypotheses as the statement has them) | lean name (planned) | relies on |
|----|----------------------------------------------|---------------------|-----------|
| C1 | **Lemma 2.1.** Λ = Z^b ∩ row_Q(N), χ(z) = Σ_P w_P for z = Nᵀw: for z ∈ row_Q(N), χ(z) = Σ_ℓ z_ℓ/(q²+q+1) = Σ_{ℓ∈S} z_ℓ for every spread S; χ maps Λ onto Z and L′ = ker χ is a lattice of rank v−1; 1_star(P) ∈ Λ with χ = 1 | `chi`, `chi_spread` | N Nᵀ = q(q+1)I+J, spreads |
| C2 | **Proposition 2.2.** Fix P₀, x; the CL line classes with parameter x are the 0/1 vectors of the coset x·1_star(P₀) + L′; every z of the coset has \|z−½1\|² ≥ b/4, equivalently \|z−p_x 1\|² ≥ b p_x(1−p_x), equality exactly for 0/1 vectors | `coset_class_iff`, `cube_dist` | C1 |
| C3 | **Proposition 2.3.** H ≤ collineations with point orbits A₁..A_s, line orbits O₁..O_k, C_H = (c_ij), c_ij = \|ℓ∩A_i\|: H-invariant vectors of row_Q(N) = row space of C_H, rank s; Λ_H = Z^k ∩ row_Q(C_H), χ_H(y) = Σ_j \|O_j\|y_j/(q²+q+1), χ_H(Λ_H) = d_H Z, L′_H = ker χ_H rank s−1; no H-invariant class with parameter not multiple of d_H; coset at distance k/2, smallest occurring | `inv_rank`, `inv_coset` | orbit decomposition; C1 |
| C4 | **Lemma 2.4.** z ∈ Λ, n = Nz ⇒ z = Nᵀw, w = (n−χ(z)1)/(q(q+1)); if z is invariant under a collineation of prime order r with no fixed point then r \| q(q+1)χ(z); if r ∤ q(q+1) then r \| d_H for H = ⟨g⟩ | `lemma24` (arithmetic core) | N Nᵀ = q(q+1)I+J |
| C5 | **Theorem 3.1(i).** A = Z^v/NZ^b; σ induces A → Z/(q+1) surjective, kernel A₀ annihilated by q ⇒ A ≅ A₀ × Z/(q+1), A₀ a p-group for p \| q | `coker_split` | incidence structure |
| C6 | **Theorem 3.1(ii).** q = p prime ⇒ A₀ ≅ (Z/p)^C, C = C(p+2,3); invariant factors of N: 1 (v−C times), p (C−1 times), p(p+1) once | `coker_prime` (counting part) | C5, C7 |
| C7 | **Lemma 3.2.** F = value vectors of forms of degree p−1 in 4 vars over F_p: dim F = C(p+2,3), F = {u : Σ_{P∈ℓ} u_P = 0 ∀ℓ} = ker_Fp(Nᵀ) | `form_space_dim`, `form_space_ker` | Delsarte–Goethals–MacWilliams / Hamada rank |
| C8 | **Corollary 3.3.** R = NᵀZ^v: [Λ:R] = \|A\|, det(R)² = (q+1)(q²+q+1)(q(q+1))^{v−1}, det(L′)² = (q²+1) q^{v−1} (q+1)^{v−2} / \|A₀\|²; q prime: det(L′)² = (q²+1) q^{v−1−2C} (q+1)^{v−2} | `det_lp` (algebra) | C5, C6 |
| C9 | **Remark 3.4.** for prime powers A₀ not elementary abelian (Table 1: q=4,8,9 valuations); structure by Chandler–Sin–Xiang [12]; not compared | — (prose + Table 1 computation) | C25, [12] |
| C10 | **Theorem 3.5.** W = {w ∈ Q^v : Nᵀw ∈ Z^b} = Z^v + Z·(1/(p+1))1 + (1/p)U, U = {u ∈ Z^v : u mod p ∈ F}, F as Lemma 3.2 | `weight_lattice` | C6, C7 |
| C11 | **Corollary 3.6.** X class of PG(3,p), parameter x, n_P = \|X ∩ star(P)\|: (a) n_P mod p+1 independent of P; (b) ∃ form f of degree p−1 over F_p with n_P ≡ x + f(P) mod p; dual version for m_π | `congruence_a`, `congruence_b` | C4, C10 |
| C12 | **Remark 3.7.** conversely n ∈ Z^v with (a),(b) and Σ n_P = x(p+1)(p²+p+1) ⇒ z = Nᵀ(n−x1)/(p(p+1)) ∈ Λ, χ(z) = x, Nz = n; z is a class iff 0/1; classes ↦ residue + form; trivial classes star(P₀): f=0, residue 1; line(π): f = −(a·X)^{p−1}, residue 0 | `converse_37` | C4, C10 |
| C13 | **Remark 3.8.** for q=4,8,9 \|A₀\| = 2^40 = 4^20, 2^360 = 8^120, 3^330 = 9^165 = q^C(q+2,3) (computed); conjecture for all q | — (computation + conjecture) | C25 |
| C14 | **Theorem 4.1 (computation).** PG(3,3), 1 ≤ x ≤ 5: x=1: 80 sets star/line; x=2: 1080 star(P)∪line(π); x=3,4: none; x=5: 33696 sets, two PΓL(3) orbits of length 16848, stabiliser 720, interchanged by polarity and complement; n_P ∈ {3,7,11} multiplicities 15,15,10; 10-pt cap from quadratic form, n_P−5 ≡ 2Q(P) mod 3 | — (reproduced computation) | `q3_all.py`, `bd_check.py` |
| C15 | **Lemma 4.2.** PΓL(4,4): 11 conjugacy classes of prime-order subgroups with (fixed points, fixed lines): 17:(0,0), 7:(1,0), 5:(0,2),(0,17),(5,2); 3:(7,12),(10,27),(22,42); 2:(5,21),(21,37); Baer (15,35). PGL(4,5)=PΓL(4,5): 11 classes: 31:(1,0), 13:(0,0), 5:(1,1),(6,6),(6,31),(31,56); 3:(0,26),(6,2); 2: 0,12,32 fixed points | — (prose enumeration) | linear algebra over F_4, F_5 |
| C16 | **Theorem 4.3 (computation).** PG(3,4), 3 ≤ x ≤ 8, fixed by non-identity collineation ⇒ x=7, unique up to PΓL(4,4), stabiliser 2160, self-dual, \|PΓL(4,4)\|/2160 = 913920 sets; stabiliser types (5,2),(7,12),(22,42),(21,37),Baer and no other six types | — (reproduced computation) | `cl_groups.py 4 …`, `cl_frob4.py` |
| C17 | **Theorem 4.4 (computation).** PG(3,5), 3 ≤ x ≤ 13, fixed by odd prime order element ⇒ nine classes up to PGL(4,5): x=10: two dual, stab 1920; x=12: one, self-dual, stab 93; x=13: six in three dual pairs, stab 15600, 600, 93 (dual-equivalent to complement); sets 30 225 000 / 312 000 000 / 724 440 000 (3 720 000+96 720 000+624 000 000); all nine fixed by order-3 type (6,2), none by (0,26),(6,31),(31,56); fixed-point-free involution ⇒ even x, none with x ∈ {4,6,8}; x=12 class has one point P and one plane π with no line, P∉π, unions = two x=13 classes stab 93; stab 15600 class n_P {10,16,28} mult 65,65,26, n_P−13 ≡ 3Q(P) mod 5 | — (reproduced computation) | `cl_groups.py 5 …`, `cl_det.py`, `bd_check.py` |
| C18 | **Theorem 4.5(i)–(ii).** q=7: stab order not divisible by 19; fixed by order 5 ⇒ x ∈ {20,25}. q=8: not divisible by 13; divisible by 73 ⇒ x ∈ {27,28,29} and X one of four classes: X27 (self-dual, one point and one plane without lines), X27∪star(P), X27∪line(π), X27∪star(P)∪line(π), each stab 657 = 9·73 | — (reproduced computation) | `cl_groups.py 7,8 …` |
| C19 | **Theorem 4.5(iii)–(iv).** q=9: divisible by 41 ⇒ x=41, two dual classes stab 1 062 720 = 2·9²(9⁴−1); divisible by 13 ⇒ x ∈ {40,41}, three classes stab 1092: one x=40, two x=41 dual. q=11: divisible by 61 ⇒ x=61; 48 classes fixed, two n_P distributions 24 each {55,67,127} / {6,66,78} | — (reproduced computation) | `cl_groups.py 9,11`, `cl_cheap.py 11 61`, `q9_order41.py` |
| C20 | **Theorem 4.6 (computation).** H_q cyclic order q²+q+1 fixing one point, q ≤ 19: base class = no line on P, no line in π; every H_q-invariant class with 3 ≤ x ≤ q²−2 is a base class or union with star(P), line(π) or both; q=3,4,7,16,19 none; base classes: q=5: 12(4); 8: 27(7); 9: 40(4); 11: 48(10); 13: 84(4); 17: 108(16), 144(16+4); q=17 x=144 two kinds n_P sets; centraliser order q³−1: each kind one orbit (except x=144 two orbits 4,16); stabiliser orders (q³−1)/4 and q²+q+1; four-fold kind = [5] LA by point counts | — (reproduced computation) | `cl_singer.py`, `singer_cpsat.py`, `singer_torus.py`, `ba26d_check.py` |
| C21 | **§5 Gaussian count, Table 3.** P(q,x) = V_{v−1}(ρ_x)/det(L′) with ρ_x² = b p_x(1−p_x), n = v−1; asymptotic P^{1/(v−1)} → (πe/2)^{1/2} q^{−1/3} ≈ 2.066 q^{−1/3} for x near (q²+1)/2, primes; values in Table 3; comparison show it is not a usable estimate (too large by factors 10^0.4 to 10^4, below 10^{−30} for q=11, etc.) | — (heuristic + computation) | C2, C8, `count_table.py` |
| C22 | **§6 records.** software fpylll, python-flint, pynauty; lattices exact, enumeration floating point slack 10^{−3}, every vector checked exactly, class criterion x(q+1)+(q²−1)[ℓ∈X]; `singer_cpsat.py` agrees in all 702 cases; running times; checks list | — (reproduced computation) | supplement |
| C23 | **Literature searched / priority paragraph.** Not found: closest-vector formulation of Prop 2.2, converse in Thm 3.5, stabiliser orders for q=5, completeness of Thm 4.6, second x=144 class for q=17; Smith forms known by Sin [34], Chandler–Sin–Xiang [12]; Theorem 3.5 may be implicit in [34]; congruences (a),(b) both known ([32,23],[2]) | — (claim about the literature; audit row) | [1]–[35] |
| C24 | **Abstract and §1 framing.** (1) classes = 0/1 vectors of one coset, nearest-vector; (2) cokernel for q prime "contained in a theorem of Sin"; det formula; (3) two congruences known, Smith group shows converse; (4) computations agree with Drudge, Gavrilyuk–Mogilnykh, Gavrilyuk–Matkin; (5) Gaussian count not a reliable guide | — (framing; audit row) | C1–C23 |
| C25 | **Table 1.** Smith normal form of N for q = 2,3,4,5,7,8,9,11 (invariant factors / valuations); \|A₀\| for q=4,8,9 = 2^40, 2^360, 3^330 | — (reproduced computation) | `cl_det.py`, `cl_det_local.py`, `local_snf.py` |
| C26 | **§6 Fenwick/checks.** `snf_check.py`: SNF vs Thm 3.1 for q=2,3,5,7; plane identity; monomial count; det vs Cor 3.3. `poly_check.py`: forms orthogonal to lines; Cor 3.6(a),(b) for all p=3,5 classes. `bd_check.py`; nauty for q=3 \|Aut\| = 12 130 560; `summary.py` unions/duals/complements/Tables 2–3; `cl_singer.py` agreement q=5,8,9 with order 31,73,13 lists | — (reproduced computation) | supplement |

## Verdicts

Sources searched 2026-12-22 19:15–19:16Z (plus the reused A/B/C scout logs); full log and read
texts in `SCOUT.md` and `scout/`.

| id | verdict | locator | consequence |
|----|---------|---------|-------------|
| C1 | `EXISTS-PARTIAL` | definition [10] Cameron–Liebler 1982, [32] Penttila 1991; the spread identity is the elementary proof that a spread partitions the points | cite [10],[32]; formalise the algebra (spread identity) |
| C2 | `NONE-FOUND` | arXiv `Cameron-Liebler AND lattice` 2 (Boolean degree-1, Johnson scheme), `AND closest vector` 0, `AND Fincke-Pohst` 0; OpenAlex 18 queries; survey 2411.16288 read (no lattice) | new core: claim the coset-nearest-centre formulation; the enumeration method itself is [19],[35] |
| C3 | `EXISTS-PARTIAL` | orbit model [2, §2.2] (as the draft's Remark 2.5 says); the coset/lattice form and the d_H statement not found | cite [2]; formalise the lattice algebra |
| C4 | `EXISTS-PARTIAL` | collineation congruences [6] (author's own; AFM/PaperCLPG3Q Thm 1.3 for ord_r(q)=4,3,2) and [2] | cite [6],[2]; formalise the elementary arithmetic part |
| C5 | `EXISTS-FULL` | arXiv:math/0312506 Thm 3.1 (all invariant factors of A_{r,1} are p-powers except the last: ×(q^r−1)/(q−1)); r=2 gives A ≅ A₀ × Z/(q+1) | cite Chandler–Sin–Xiang [12]; no priority claim for (i) |
| C6 | `EXISTS-FULL` | arXiv:math/0312506 Thm 3.1 + Thm 3.3 with t=1, n=3, r=2 (invariants 1, p, p(p+1)) | cite [12]; instance of CSX; the short proof is the paper's own |
| C7 | `EXISTS-FULL` | Delsarte–Goethals–MacWilliams [14], Hamada [26], Assmus–Key [1]: projective generalized Reed–Muller code of order 2(p−1) has dim C(p+2,3) and its dual is the code of degree p−1 forms | cite [14],[26],[1]; known |
| C8 | `EXISTS-PARTIAL` | derived from CSX Thm 3.1/3.3 and the elementary Gram determinant (N Nᵀ = q(q+1)I+J); the closed form for L′ not found stated | claim the formula as an elementary corollary; cite [12] |
| C9 | `NONE-FOUND` | own computation (Table 1: q=4,8,9 valuations) + CSX [12] for the general structure (paper says "not compared") | reproduced computation; keep the "not compared" wording |
| C10 | `EXISTS-PARTIAL` | the draft says Thm 3.5 "may well be implicit in [34]" (Sin 2000, metadata: J. Algebra 232 (2000) 76–85, not read in full) and CSX [12] determine the invariants; the explicit W not found | claim with the hedged wording; cite [34],[12] |
| C11 | `EXISTS-FULL` | (a) [32] Penttila 1991 and [23] Gavrilyuk–Metsch 2014; (b) [2, Lemma 2.2] p=7 and [2, Prop 9.1] all p (as the draft states) | cite [32],[23],[2]; no priority claim |
| C12 | `NONE-FOUND` | arXiv `Cameron-Liebler AND congruence` 0; CSX [12] no converse; survey 2411.16288 no | claim the converse of Thm 3.5 with the draft's wording |
| C13 | `EXISTS-PARTIAL` | q=4,8,9 values own computation; general formula consistent with CSX Thm 3.3 (specialise t, r=2) but not derived here | reproduce the numbers; keep the conjecture hedged |
| C14 | `EXISTS-FULL` | Drudge thesis [15] (1998) classification of PG(3,3), as quoted in [22]; orbit lengths 16848, stabiliser 720, n_P multiplicities are not in the sources read | cite [15]; the classification is not new; the stabiliser/count data are the new part (own computation) |
| C15 | `NONE-FOUND` | the class list was computed in the sources searched (no table found); elementary from linear algebra over F_4, F_5 | prose; reproduce the counts |
| C16 | `EXISTS-FULL` | Gavrilyuk–Mogilnykh [24] (arXiv:1205.2351) classify PG(3,4) with no stabiliser assumption; the x=7 class Govaerts–Penttila [25]; stabiliser order 2160 / 913920 sets not found there | cite [24],[25]; the stabiliser order is own computation |
| C17 | `EXISTS-FULL` | Gavrilyuk–Matkin Thm 1.1 (arXiv:1803.10442): five classes G, R, R+, D, P up to polarity and complement; stabiliser orders 1920, 93, 15600, 600, numbers of sets, n_P of the 15600 class not found there | cite [22]; the nine PGL(4,5) orbits are the five families of [22]; the stabilisers/counts are own computation |
| C18 | `EXISTS-PARTIAL` | (i) order 19 and x=25 for order 5/7: [2],[6]; (ii) order 13 statement and X27 of [18] (Rodgers, q<150) and its stabiliser 3(q²+q+1); the 28,29 unions standard; the four-class enumeration and counts own | cite [2],[6],[18]; reproduce |
| C19 | `EXISTS-PARTIAL` | q=9 x=41 Bruen–Drudge type [9], x=40 family [13],[17]; x=36 order-13 solver [7]; q=11 x=61 class existence; stabiliser orders 1062720, 1092 and the counts not found | cite [9],[13],[17],[7]; reproduce; the stabiliser orders are new |
| C20 | `EXISTS-PARTIAL` | known families: (q²−1)/2 [13],[17],[33],[5]; (q+1)²/3 [18]; the completeness of the H_q-invariant lists, q=3,4,7,16,19 none, and the second x=144 class not found (draft says so) | cite the families; claim the complete H_q lists and the x=144 class (do not claim Rodgers' thesis was searched) |
| C21 | `NONE-FOUND` | standard Gaussian heuristic (volume/det) [19],[35]; the comparison Table 3 own computation; the heuristic caveat is the draft's own | state as heuristic; reproduce count_table |
| C22 | `NONE-FOUND` | own records; supplement reproduced | reproduce; §6 must match VERIFICATION.md |
| C23 | `EXISTS-PARTIAL` | audit row: the hedged paragraph agrees with what was found: CSX [12] verified (C5–C6), Sin [34] not read (gap), the congruences known (C11), stabilisers q=5 not found; "not found" is all a search can say | keep hedged wording; no first-ness beyond the gate's NONE-FOUND rows |
| C24 | `EXISTS-PARTIAL` | framing audit: (1) coset-nearest NONE-FOUND (C2); (2) "contained in a theorem of Sin" agrees with CSX [12] (C5–C6); (3) congruences known (C11); (4) agrees with [15],[24],[22]; (5) heuristic | keep; name CSX for (2) and [32],[23],[2] for (3) |
| C25 | `EXISTS-FULL` | Chandler–Sin–Xiang [12] Thm 3.3 for all q (Table 1 q=2,3,4,5,7,8,9,11); the q=4,8,9 numbers computed independently here | cite [12]; reproduce the numbers |
| C26 | `NONE-FOUND` | own checks record; agrees with the A/C reproduction records | reproduce; §6/§13 must match VERIFICATION.md |

## Gaps of this search

- Sin [34] (J. Algebra 232 (2000) 76–85), Drudge [15], Govaerts–Penttila [25], Rodgers thesis [33]:
  metadata only, not read in full (the draft says the same). Chandler–Sin–Xiang read as arXiv v1
  (math/0312506) not the journal pagination.
- The author's Zenodo notes [2]–[7] not re-downloaded; their statements are taken as the draft
  quotes them ([2, Prop 9.1] for Cor 3.6(b)).
- No zbMATH/Scopus; no GitHub code search; arXiv queries title/abstract level; OpenAlex first page
  only; the three web searches returned the standard CL literature only.
- Lean: Mathlib at `0df444a360ea` only (no `cameron-liebler` hits, no `Fincke`); other proof
  assistants not searched for incidence-matrix lattice statements beyond the arXiv name queries.

## Decision

**REFRAME.** No row in the new core is `EXISTS-FULL`. The `EXISTS-FULL` rows are known inputs the
paper already cites or acknowledges: C5–C6 and C25 (Chandler–Sin–Xiang [12] give the invariant
factors of the point–subspace incidence matrix for all n, r, q), C7 (DGM/Hamada/Assmus–Key), C11
(the two congruences: [32],[23],[2]), C14 (Drudge [15]), C16 (Gavrilyuk–Mogilnykh [24],
Govaerts–Penttila [25]), C17 (Gavrilyuk–Matkin [22] Thm 1.1). For these the paper keeps its
"contained in / agree with / known" wording and cites the source; no first-ness is claimed. The new
core — Prop 2.2 (coset-nearest-centre), Prop 2.3's lattice form, Lemma 2.4's arithmetic core,
Cor 3.3's closed form, Thm 3.5, Cor 3.6's statement, Rem 3.7, Thm 4.1's stabiliser/count data,
Thm 4.4's stabiliser orders and numbers of sets, Thm 4.5's remaining numbers, Thm 4.6's complete
H_q-invariant lists and the second q=17 x=144 class, §5's comparison — is `NONE-FOUND` or
`EXISTS-PARTIAL` subject to the gaps above. Formalisation may start on the elementary algebraic
core (C1–C4 arithmetic, C8, C10–C12 statement, C13 arithmetic).
