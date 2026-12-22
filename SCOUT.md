# SCOUT — prior-art search for PaperD (Cameron–Liebler line classes of PG(3,q) as lattice points)

Search date 2026-12-22, 19:15–19:45Z. Draft audited: `incoming/cameron-liebler-paper-D-lattice-points.pdf`
(Draft, 21 December 2026, 15 pp; text `incoming/paperD.txt`); supplement `incoming/…-supplement.zip`
(87 files; README `supp/README_D.md`). Companion scout records reused where they already answer a
query: `AFM/PaperMOvoidC/SCOUT.md` and `AFM/PaperCLPG3Q/SCOUT.md` (same objects: Cameron–Liebler /
lattice enumeration; same 18 arXiv m-ovoid records). The author's own Zenodo notes [2]–[7] are cited by
the draft and were read at the level the draft quotes them (not re-downloaded).

## 0. Dated log of what was run

- 19:15Z arXiv API (`scout/arxiv_search_D.py`, log `scout/arxiv_search_D.log`, 17 queries):
  `all:"Cameron-Liebler" AND all:"lattice"` (2: 2312.03975 Boolean degree-1 functions, 2405.07572
  degree of functions; neither uses a lattice), `AND all:"Smith normal form"` (0), `AND all:"closest
  vector"` (0), `AND all:"Fincke-Pohst"` (0), `all:"incidence matrix" AND all:"Smith normal form" AND
  all:"projective"` (1, unrelated), `all:"invariant factors" AND all:"incidence matrices"` (1:
  math/0312506 Chandler–Sin–Xiang), `all:"Cameron-Liebler" AND all:"PG(3,"` (12: the classical list
  1807.09118, 2002.02700, 1712.06176, 2006.16352, 1609.03774, 2006.14206, 1803.10442, 1707.01878,
  1205.2351, 1409.5634, 1911.04130, 2405.07572), `AND all:"congruence"` (0), `AND all:"enumeration"`
  (0), `all:"Smith group" AND all:"incidence"` (1: 2310.09227 integer diagonal forms), `all:"cokernel"
  AND all:"incidence matrix" AND all:"projective"` (0), `all:"Reed-Muller" AND all:"line code"` (0),
  `all:"lattice enumeration" AND all:"0/1"` (1, unrelated), `all:"Gaussian heuristic" AND all:"lattice
  points"` (0), `all:"Cameron-Liebler" AND all:"integer programming"` (0), `all:"Cameron-Liebler" AND
  all:"class" AND all:"smallest"` (1: 2003.12429), `all:"m-ovoids" AND all:"lattice"` (0).
- 19:15Z OpenAlex API (`scout/oa_search_D.py`, log `scout/oa_search_D.log`, 18 queries): Cameron–Liebler
  lattice (70), CL + Smith normal form (noise), Smith normal form incidence matrix projective space
  (66724; first rows: Sin 2013 survey, Chandler–Sin–Xiang 2006, Sin 2000), invariant factors PG(n,q)
  (Chandler–Sin–Xiang 2006; Sin 2010 skew lines), CL line classes enumeration (Gavrilyuk–Metsch 2014;
  Gavrilyuk–Matkin 2018; …), CL PG(3,q) classification (Drudge/Govaerts–Penttila 2006; Gavrilyuk–
  Mogilnykh 2012; Gavrilyuk–Matkin 2018), lattice enumeration 0/1 linear systems (Attacking the
  market split problem with lattice point enumeration 2002; Wassermann 2025 not on first page),
  closest vector 0/1 (CVP complexity 1992), CL congruence (Gavrilyuk–Metsch 2014; author's Zenodo),
  CL PG(3,5), CL PG(3,4), Gaussian heuristic lattice coset (noise), Chandler Sin Xiang (CSX 2006),
  Sin elementary divisors (Sin 2000, Sin 2013), Fincke Pohst, CL cyclic group (Rodgers 2011/2013;
  Feng–Momihara–Xiang 2015; Feng et al. 2021; Cossidente–Pavese 2019), CL stabilizer order (same
  list), integer row space incidence matrix 0/1 (attacking market split 2002; incidence code 2008).
- 19:16Z Full texts downloaded to `scout/` (pdftotext `.txt`) and searched:
  - **math/0312506** Chandler–Sin–Xiang, *The invariant factors of the incidence matrices of points
    and subspaces in PG(n,q) and AG(n,q)* (Trans. AMS 358 (2006) 4935–4957; arXiv v1 2003):
    Theorem 3.1 (all invariant factors of A_{r,1} are p-powers except the last, which is a p-power
    times (q^r−1)/(q−1)) and Theorem 3.3 give the p-adic invariant factors for **all n, r and all
    prime powers q** (multiplicities m_α in terms of t-tuples ξ and multinomial d_ξ). For r = 2 this
    contains this paper's Theorem 3.1(ii) (q = p: invariants 1, p, p(p+1)) and, if its formula is
    specialised, Remark 3.8; Remark 3.4/Table 1 for q = 4, 8, 9 is the same theorem.
  - **1803.10442** Gavrilyuk–Matkin, *Cameron–Liebler line classes in PG(3,5)* (J. Combin. Des. 26
    (2018) 563–580): Theorem 1.1 — up to polarity or complement a non-trivial class is one of G (10),
    R (12), R+ (13), D (13), P (13). The paper's own paragraph says so; stabiliser orders 1920, 93,
    15600, 600 are not stated there (patterns / tables of Section 5 list weights, not orders).
  - **1205.2351** Gavrilyuk–Mogilnykh, *A note on Cameron–Liebler line classes in PG(n,4)*: abstract
    and introduction (classification of PG(n,4), uniqueness of the x = 7 class, non-existence with no
    stabiliser assumption); no stabiliser order 2160 or orbit count in the text searched.
  - **2508.08702** Wassermann, *Solving the market split problem with lattice enumeration*: the
    lattice-enumeration method for 0/1 linear systems (LLL/BKZ + enumeration, volume heuristic);
    no Cameron–Liebler, no PG(3,q), no coset-nearest-centre theorem.
  - **2411.16288** Ihringer, *A survey of Cameron–Liebler sets and low degree Boolean functions in
    Grassmann graphs* (survey [27]): the word `lattice` occurs only for the subspace lattice /
    Hamming lattice; no lattice enumeration, Smith normal form or closest-vector formulation.
- 19:17Z Mathlib at the pin on the compute host (`~/paperN/.lake/packages/mathlib`,
  `0df444a360eaa60ab8c11dca51a86af692955474`): `grep -rli "cameron-liebler\|cameron_liebler"` 0 files;
  `grep -rli "Fincke"` 0 files; "smith normal form" appears only in `Mathlib/LinearAlgebra/FreeModule/
  {Int,Finite/CardQuotient,PID}.lean` (generic module theory, no incidence-matrix result).
- 19:18Z Three general web searches ("Cameron-Liebler line classes PG(3,q) lattice points closest vector
  coset enumeration"; "Smith normal form invariant factors incidence matrix points lines PG(3,q)
  Cameron-Liebler congruence"; one on the classification of PG(3,5) classes): no new prior art; the
  results were the standard CL literature (Bruen–Drudge, Drudge, Gavrilyuk–Matkin, survey).
- Reused: `AFM/PaperMOvoidC/SCOUT.md` §0 (arXiv/OpenAlex m-ovoids queries: `m-ovoids AND lattice` 0),
  `AFM/PaperCLPG3Q/SCOUT.md` (the collineation theorems [6], the author's own paper, which the draft
  cites for Lemma 2.4's context and for the order-41/order-19 statements).

## 1. Verdict rows (one per claim in GATE.md)

See `GATE.md` for the table; summary:

- **Already known or cited (EXISTS-FULL):** Theorem 3.1(i)–(ii) and Table 1 / Remark 3.8 structure
  (Chandler–Sin–Xiang Thm 3.1, 3.3); Lemma 3.2 (Delsarte–Goethals–MacWilliams / Hamada projective
  Reed–Muller code, [14],[1],[26]); Corollary 3.6(a),(b) (the draft says both are known: (a) [32],[23],
  (b) [2, Lemma 2.2, Prop 9.1]); Theorem 4.1 classification (Drudge thesis [15]); Theorem 4.3
  classification (Gavrilyuk–Mogilnykh [24] without a stabiliser hypothesis); Theorem 4.4 nine classes
  (Gavrilyuk–Matkin Thm 1.1).
- **EXISTS-PARTIAL:** Lemma 2.1 / Prop 2.2's row-space definition (Cameron–Liebler [10], Penttila
  [32]); Prop 2.3's orbit model ([2, §2.2], quoted in the draft's Remark 2.5); Lemma 2.4 (collineation
  congruences: draft cites [2],[6]; our PaperCLPG3Q has the ord_r(q)=4,3,2 statements); Cor 3.3's
  determinant (elementary from the SNF); Cor 3.6/Remark 3.7's converse (nothing found but the
  ingredients are CSX + the cited congruences); Theorem 4.4's stabilisers/counts/details; Theorem
  4.5(i)-(iv) pieces (order 19 [2],[6]; order-5 x=25 [6]; X27 and its stabiliser [18]; x=41/x=40
  parameters [9],[13],[17]); Theorem 4.6's known classes / families ([5],[18],[33]); §5's Gaussian
  heuristic (standard volume/determinant heuristic, [19],[35]-type); §6 records.
- **NONE-FOUND (the new core):** Proposition 2.2's coset-nearest-centre formulation; Theorem 3.5
  (explicit W; the draft itself says it may be implicit in Sin [34]); Remark 3.7's converse;
  Theorem 4.4's stabiliser orders and numbers of sets; Theorem 4.5's remaining numbers (the exact
  stabiliser orders, the four q=8 classes, the q=9 order-41 class count, the q=11 48 classes and
  distributions); Theorem 4.6's completeness of the H_q-invariant list for q ≤ 19, the empty rows
  q = 3,4,7,16,19, and the second x = 144 class of q = 17; the q = 5 involutions and the details.

## 2. Competitor source(s) read in detail

- **Chandler–Sin–Xiang** (math/0312506; Trans. AMS 358 (2006) 4935–4957): SNF of the point vs
  r-subspace incidence matrix for every n, r and prime power q. Theorem 3.1: all invariant factors
  are p-powers except the v-th which carries (q^r−1)/(q−1); Theorem 3.3: multiplicity of p^α is
  m_α = Σ_{ξ∈H_α} d_ξ + δ(0,α) with d_ξ a multinomial in the t-tuple ξ and H the set of t-tuples
  1 ≤ s_j ≤ n. For the point–line incidence of PG(3,q) (r = 2, n = 3), this is a complete earlier
  theorem for the invariant factors — it contains Theorem 3.1(ii), Table 1 and the structure behind
  Remark 3.8. It does **not** state the lattice Λ, L′, the coset description, the congruences, or
  the W of Theorem 3.5.
- **Delsarte–Goethals–MacWilliams** / **Hamada** (and Assmus–Key [1]): the Fp line code of PG(3,p) is
  the projective generalised Reed–Muller code of order 2(p−1); the code of forms of degree p−1 is its
  dual; dimension C(p+2,3) — Lemma 3.2 is this classical theorem.
- **Drudge** thesis (1998) and **Gavrilyuk–Mogilnykh** (arXiv:1205.2351), **Gavrilyuk–Matkin**
  (arXiv:1803.10442) for the q = 3, 4, 5 classifications.
- **Wassermann** arXiv:2508.08702: lattice enumeration for 0/1 linear systems (method only).

## 3. Published mathematics (not formalisation)

The CL definition and the equivalence with the row-space / spread condition: Cameron–Liebler 1982
[10], Penttila 1991 [32]. The congruences n_P mod p+1 ([32],[23]) and n_P = x + f(P) mod p with f of
degree p−1 ([2] Lemma 2.2, Prop 9.1; the draft says "a restatement of the classical coding-theory
fact"). Collineation congruence r | x: [6] (author's own) and [2]. Known classes and parameters:
Bruen–Drudge [9], De Beule–Demeyer–Metsch–Rodgers [13], Feng–Momihara–Xiang [17], Feng–Momihara–
Rodgers–Xiang–Zou [18], Cossidente–Pavese [11], Rodgers [33], and the author's [5]. Enumeration
methods by integer programming [24],[22] and orbit methods [33]; the lattice enumeration technique
is [19],[21],[35]-style. No source found uses a coset of the kernel lattice L′ of χ as the object to
enumerate, or states the converse of Theorem 3.5.

## 4. Gaps of this search

- Paywalled/journal-only texts not consulted in full: Drudge thesis [15], Govaerts–Penttila [25],
  Sin [34] (J. Algebra 232 (2000) 76–85), Chandler–Sin–Xiang journal pagination (arXiv v1 used),
  Rodgers thesis [33]. The draft itself says [15],[25],[34] were not read in full and Rodgers' thesis
  was not consulted.
- The author's Zenodo notes [2]–[7] were not re-read (their statements are taken as the draft quotes
  them; [2] Prop 9.1 is the likely place for Cor 3.6(b)).
- No zbMATH/Scopus, no GitHub code search (a code search cannot settle a theorem claim), no Lean
  source beyond Mathlib (no compactness/incidence formalisation found in the nine sources at this
  time is not asserted; the Lean query was Mathlib only — the paper's Lean targets are elementary
  and not in Mathlib per the grep).
- arXiv 429-free; OpenAlex "Cameron-Liebler lattice" 70 hits, read first page only; arXiv queries
  are title/abstract level, so a paper using a coset-nearest-centre argument without those words
  would be missed.

## 5. What the paper may claim and what it may not

May claim (NONE-FOUND subject to §4): the coset-nearest-centre formulation (Prop 2.2), the explicit
W / converse (Thm 3.5, Rem 3.7), the stabiliser orders and numbers of sets in Theorems 4.4–4.5, the
complete H_q-invariant lists of Theorem 4.6 (q ≤ 19) and the second q = 17, x = 144 class, the
Gaussian-count comparison in Table 3 — with the draft's own hedged wording ("not found", "not in the
sources read"). May not claim: the Smith group / invariant factors (CSX), the congruences (known,
[32],[23],[2]), the projective Reed–Muller dimension (DGM/Hamada), the q = 3,4,5 classifications
([15],[24],[22]), or any first-ness for "lattice enumeration" as a method ([19],[35]).
