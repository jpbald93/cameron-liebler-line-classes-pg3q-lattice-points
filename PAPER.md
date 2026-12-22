# Cameron–Liebler line classes of PG(3,q) as lattice points, with a Lean 4 core

*Final version, 2026-12-22. House format of the author's manuscript of 21 December 2026. Prior-art gate, supplement reproduction, Lean battery (layers 1–9), independent full-remit review (layer 12), blind restatement (layer 13) and layers 14–15 applied. The Lean pin is `e81f6a2`, at which the battery ran; the deposit is pinned by its SHA256SUMS.*

## Abstract

A Cameron–Liebler line class of PG(3,q) is a set of lines whose characteristic vector lies in the rational row space of the point–line incidence matrix N. This paper records what its integral points say. (1) The classes with parameter x are the 0/1 vectors of one coset of a lattice L′ of rank q³+q²+q; every vector of the coset is at squared distance at least b/4 from (½,…,½), where b = (q²+1)(q²+q+1) is the number of lines, with equality exactly for the classes; for H-invariant classes with d_H | x the same holds in k coordinates (k the number of line orbits) with rank one less than the number of point orbits. So the classes can be listed by a closest-vector enumeration. (2) For q prime the cokernel of N is (ℤ/q)^{C} × ℤ/(q+1), C = (q+2)(q+1)q/6. This is known; a short proof from the line code gives det(L′)² = (q²+1) q^{q³+q²+q−2C} (q+1)^{q³+q²+q−1}. (3) For q = p prime the number n_P of lines of a class on a point P satisfies two congruences: n_P modulo p+1 does not depend on P, and P ↦ n_P − x mod p is a form of degree p−1 in four variables over F_p. With the size condition they characterise the integer point-count vectors of the integral row-space vectors of weight x. (4) Computations: all classes of PG(3,3); those of PG(3,4) fixed by a non-identity collineation and of PG(3,5) by an element of odd prime order. They agree with the classifications of Drudge, Gavrilyuk–Mogilnykh and Gavrilyuk–Matkin and add, for q = 5, the numbers of classes as sets and two stabiliser orders; their completeness is conditional on a floating-point enumeration, with every class found checked exactly. For q ≤ 19 the classes invariant under the cyclic group of order q²+q+1 fixing one point are listed via their base classes and checked with an exact integer solver. (5) The Gaussian count attached to L′ fails as a guide. The elementary incidence-count, cube and congruence arithmetic is formalised in Lean 4.

## 1. Introduction

Let q be a prime power. PG(3,q) has v = q³+q²+q+1 points and b = (q²+1)(q²+q+1) lines; every line has q+1 points, every point is on q²+q+1 lines. Let N be the v × b incidence matrix (rows: points, columns: lines). A set X of lines is a Cameron–Liebler line class if its characteristic vector 1_X lies in the row space of N over ℚ; equivalently, there is an integer x, the parameter, such that X has x lines in every spread, and then |X| = x(q²+q+1) [10, 32]. The set star(P) of lines on a point P and the set line(π) of lines in a plane π are classes with parameter 1; for P ∉ π their union has parameter 2; the complement of a class with parameter x has parameter q²+1−x. These, with the empty set, are the trivial classes. Cameron and Liebler conjectured that there are no others. Drudge found a class with parameter 5 in PG(3,3) [16], Bruen and Drudge classes with parameter (q²+1)/2 for all odd q [9], and further families have parameter (q²−1)/2 for q ≡ 5, 9 (mod 12) [17, 13] (for all q ≡ 1 (mod 4) in the preprint [5]) and (q+1)²/3 for q ≡ 2 (mod 3) [18], after computer examples of Rodgers [33]; see the survey [27]. On the other side there are Metsch's bounds [29, 30] and the modular equality of Gavrilyuk and Metsch [23], and complete classifications for q = 3 [15], q = 4 [25, 24] and q = 5 [22]. For q = 7 and q = 8 the parameters that remain possible are listed in [22]; for q = 7 they are 18, 21, 24, 25 up to complements, and 18 has since been excluded in [3]; see also [2, 4].

The definition is a statement about the rational row space of N. The point of this note is that the row space contains a lattice, Λ = ℤ^b ∩ row_ℚ(N), and that three things can be read off from it.

*A complete search.* The classes with parameter x are the 0/1 vectors in one coset of a sublattice L′ ⊂ Λ of rank v−1, and they are the vectors of that coset attaining the lower bound b/4 to ½1 (Proposition 2.2). With a prescribed group H the rank drops to the number of point orbits of H minus one (Proposition 2.3). So the Fincke–Pohst enumeration [19] lists all classes, with no symmetry breaking and no branching heuristics; this is the method Wassermann used for other 0/1 problems [35], and the one used for m-ovoids in [8]. The earlier computer classifications of Cameron–Liebler line classes use integer programming and exhaustive search on the patterns of the numbers n_P [24, 22], or orbit methods under a large prescribed group [33].

*The Smith group.* The index of the lattice spanned by the rows of N in Λ is the order of the cokernel A = ℤ^v/Nℤ^b. For q prime, A ≅ (ℤ/q)^C × ℤ/(q+1) with C = (q+2)(q+1)q/6 (Theorem 3.1). The invariant factors of the incidence matrices of points and subspaces are known in general, by Sin [34] for prime fields (as quoted in [12]) and Chandler, Sin and Xiang [12] for all q, so this is not new; for points and lines of PG(3,p) there is a proof in a few lines from the classical fact that the F_p-code of the lines is a projective Reed–Muller code [14, 1, 26], and we include it. It gives det(L′) in closed form (Corollary 3.3).

*Two congruences.* The same description of Λ says exactly which rational weight vectors w give integer vectors Nᵀw (Theorem 3.5). Applied to a class X with parameter x in PG(3,p), p prime, and to the numbers n_P = |X ∩ star(P)|, it gives (Corollary 3.6):

(a) n_P modulo p+1 is the same for all points P;

(b) there is a form f of degree p−1 in four variables over F_p with n_P ≡ x + f(P) (mod p) for all P.

Both are known. Statement (a) follows from the identity n_P + m_π = x + (q+1)|X ∩ star(P) ∩ line(π)| for incident (P, π) [32, 23]. Statement (b) is [2, Lemma 2.2] for p = 7, where it is used to exclude an involution for x = 24, and [2, Proposition 9.1] for all primes; it is a restatement of the classical coding-theory fact just quoted, and no priority is claimed for it there or here. What Theorem 3.5 adds is the converse: an integer vector n is the vector of point counts of an integer vector of the row space with χ = x if and only if it satisfies (a), (b) and the size condition Σ_P n_P = x(p+1)(p²+p+1) (Remark 3.7). So any further condition on a class must use that its vector is 0/1, as the modular equality of [23] does. Since X is determined by the numbers n_P, a class is determined by x, the residue in (a) and the form in (b), up to an ambiguity at points with n_P ≤ 1 or n_P ≥ p²+p (Remark 3.7). For the Bruen–Drudge classes, where n_P depends on whether P is on an elliptic quadric Q = 0 or Q(P) is a square or a non-square, (b) is visible: for the classes of this type found for p = 3 and p = 5, f is a multiple of Q^{(p−1)/2} (checked).

*Computations* (Section 4). We ran the enumeration with no group for q = 3, and for every conjugacy class of subgroups of prime order of PΓL(4,4) and of odd prime order of PGL(4,5); and for a few elements of large prime order for q = 7, 8, 9, 11, and for the cyclic group of order q²+q+1 with one fixed point for all q ≤ 19. The results are in Theorems 4.1, 4.3, 4.4, 4.5, 4.6 and Table 2. They agree with [15, 24, 22]; the numbers of classes as sets, and the stabiliser orders 1920 and 600, are as far as we found not recorded there for q = 5 (the order 93 of the class with x = 12 is 3(q²+q+1), stated in [18]).

*The count* (Section 5). A lattice and a ball give a first-order estimate for the number of lattice points in the ball, the Gaussian heuristic, and for the m-ovoids of [8] that estimate was within a small factor of the truth. Here it is not, and we say so plainly: the comparison is in Table 3. The reader should not take the numbers of Section 5 as evidence for or against any open parameter.

*Status of the statements.* Propositions 2.2, 2.3, Lemma 2.4, Theorems 3.1, 3.5 and their corollaries are proved; Theorem 3.1(ii) and what follows from it use the theorem of Delsarte, Goethals and MacWilliams (or Hamada's rank formula) as quoted in Lemma 3.2, and were also checked by machine for p ≤ 7. Theorems 4.1 and 4.3–4.6 are computations (Lemma 4.2 is a prose classification whose fixed-point counts are computed): the enumeration is carried out in floating-point arithmetic, every vector found is checked exactly, and the completeness of the lists rests on the correctness of the enumeration (Section 6); for Theorem 4.6 the lists were confirmed with an exact solver. Section 5 is heuristic.

### 1.1 What is formalised

The Lean 4 development (Lean 4.25.0, Mathlib v4.25.0) is in `Cube.lean`, `Frame.lean`, `Arith.lean` and `Bridge.lean` at the pinned commit `e81f6a2`, module `PDLattice`. It is an arithmetic core, not a finite-field model: no incidence structure of PG(3,q) is constructed, and every geometric hypothesis enters as a hypothesis on an abstract table N : P → L → ℕ. The formalised statements (Lean names; line anchors are in Section 7):

- **Proposition 2.2, cube distance** `cube_dist_any` (`Cube.lean:40`), `cube_dist_eq_iff_any` (`Cube.lean:56`), `cube_dist_rat` (`Cube.lean:89`), `cube_dist_rat_eq_iff` (`Cube.lean:95`): for an integer vector z on b coordinates, Σ (2z_i − 1)² ≥ b (equivalently 4·Σ (z_i − ½)² ≥ b), with equality exactly when every z_i is 0 or 1; in ℚ the same in squared-radius form. `radius_shift` (`Cube.lean:105`) is the slice identity |z − ½1|² = |z − p1|² + b(p − ½)² when Σ z_i = b p. `coset_nearest` (`Cube.lean:127`) combines them for b = (q²+1)(q²+q+1), x : ℕ and Σ z_i = x(q²+q+1): the bound b/4 ≤ Σ (z_i − ½)² holds, and each of the two equalities — with b/4 and with b p_x(1 − p_x) — holds exactly for the 0/1 vectors (the Lean statement has these three conjuncts; the inequality in the p_x-form follows from `radius_shift` and the b/4 bound, both Lean, but is not itself a conjunct). It is a universal bound and an equality test; the existence of the coset x1_{star(P₀)} + L′ is not formalised, and x is a natural number in Lean.
- **Lemma 2.1, the weight χ** `sum_zOf` (`Frame.lean:34`), `chi_eq` (`Frame.lean:52`), `spread_sum` (`Frame.lean:61`), `star_zOf` (`Frame.lean:75`), `star_chi` (`Frame.lean:84`): for an incidence table N with q²+q+1 lines through every point and z_ℓ = Σ_P w_P N_{Pℓ}, Σ_ℓ z_ℓ = (q²+q+1) Σ_P w_P and χ(z) = Σ_P w_P; for a set S of lines meeting every point once (a spread), Σ_{ℓ∈S} z_ℓ = Σ_P w_P; the incidence vector of star(P₀) is Nᵀe_{P₀} and has χ = 1. The existence of spreads is not formalised (it is a hypothesis on S).
- **Lemma 2.4** `N_mul_NT` (`Frame.lean:99`), `N_mulVec_zOf` (`Frame.lean:126`), `r_dvd_sum_of_orbits` (`Frame.lean:179`): from the counts (q²+q+1 lines through a point, one line through two distinct points, entries 0/1) the incidence matrix satisfies NNᵀ = q(q+1)I + J, whence N z = q(q+1)w + (Σ w)1 for z = Nᵀw; and an integer vector that is constant on the fibres of a map with fibres of size r has total sum divisible by r (the divisibility step for the orbits of a fixed-point-free automorphism of prime order r; the statement about the collineation itself is prose).
- **Section 3 counting** `C` (`Arith.lean:31`), `C_pos` (`Arith.lean:34`), `choose3_mul` (`Arith.lean:39`), `inv_product` (`Arith.lean:68`), `det_exponent_nonneg` (`Arith.lean:77`): C(p) = (p+2)(p+1)p/6 is positive for p ≥ 1, 6C = p(p+1)(p+2), the product p^{C−1}·p(p+1) of the invariant factors of Theorem 3.1(ii) is p^C(p+1), and 2C ≤ v−1 so the exponent v−1−2C of Corollary 3.3 is a natural number.
- **Remark 3.7 and Corollary 3.6, arithmetic** `residues_determine` (`Arith.lean:87`): two values in [0, p²+p+1] with equal residues modulo p and modulo p+1 are equal or differ by p²+p. `congruence_a_int` (`Arith.lean:133`), `congruence_b_int` (`Arith.lean:142`): from n_P − x = p(p+1)z_P + pa + (p+1)u_P one gets (p+1) | (n_P − x + a) and p | (n_P − x − u_P).
- The bridge module `Bridge.lean` restates these under names matching the prose (`bridge_zOf` `Bridge.lean:23`, and sixteen bridge lemmas `bridge_sum_zOf` `Bridge.lean:26` … `bridge_congruence_b_int` `Bridge.lean:115`); they are aliases and restatements, not identifications with finite geometry. The witness file `Sat.lean` is not a result of the paper: it holds twenty closed non-vacuity witnesses (`satN`, `satW`, `satZ` and twenty `*_sat` theorems), each a closed application of one of the statements with hypotheses at concrete data (one point on one line, q = 0, w = 0; b = 1, z = 0, p = 0; q = 0, x = 1, z = 1), showing that those hypotheses are jointly satisfiable (layer 8b).

### 1.2 What is not formalised and what is not claimed

Not formalised in Lean: any incidence structure (points, lines, spreads, the matrix N of PG(3,q)) is constructed nowhere — the theorems are statements about an abstract table N with the stated counts, and the structure is never shown to be inhabited by PG(3,q) — the `Sat.lean` witnesses satisfy the hypotheses at a trivial table (one point on one line, q = 0), which does not characterise PG(3,q); the existence of the coset x1_{star(P₀)} + L′ in Proposition 2.2 and the lattice L′ itself; the rank statements of Propositions 2.2–2.3 and Lemma 2.4's statement (only its arithmetic content is formalised; `N_mulVec_zOf` is the identity Nz = q(q+1)w + χ1 and `r_dvd_sum_of_orbits` the divisibility step); the content of Theorem 3.1(i) and the dimension formula of Lemma 3.2 beyond the value C(p) (the monomial count is not formalised; `C` is the binomial); the projective Reed–Muller description of Lemma 3.2; Theorem 3.1(ii)'s structure (A₀ ≅ (ℤ/p)^C and the invariant factors themselves) and Corollary 3.3 ([Λ:R] = |A| and the determinant formulas); Theorem 3.5; the conclusion of Corollary 3.6 beyond the integer congruences (`congruence_a_int`, `congruence_b_int` state what follows from the shape n_P − x = p(p+1)z_P + pa + (p+1)u_P; the existence of the representation is Theorem 3.5, prose); the converse of Remark 3.7 (only `residues_determine` is formalised); all computations of Theorems 4.1, 4.3–4.6 and the fixed-point counts of Lemma 4.2, Tables 1–3 (reproduced computation); Section 5 (heuristic); Section 6; Theorem 3.1(i) as a group isomorphism.

## 2. The lattice criterion

Let Λ = ℤ^b ∩ row_ℚ(N); it has rank v, because N Nᵀ = q(q+1)I + J is non-singular. For z = Nᵀw ∈ row_ℚ(N) put χ(z) = Σ_P w_P.

**Lemma 2.1.** For z ∈ row_ℚ(N) we have χ(z) = Σ_ℓ z_ℓ/(q²+q+1) = Σ_{ℓ∈S} z_ℓ for every spread S. Hence χ maps Λ onto ℤ, and its kernel L′ = {z ∈ Λ : Σ_ℓ z_ℓ = 0} is a lattice of rank v−1.

Proof. A spread partitions the points, so Σ_{ℓ∈S} z_ℓ = Σ_{ℓ∈S} Σ_{P∈ℓ} w_P = Σ_P w_P; every point is on q²+q+1 lines, so Σ_ℓ z_ℓ = (q²+q+1) Σ_P w_P. Spreads exist, so χ(Λ) ⊆ ℤ, and χ(1_{star(P)}) = 1.

So a set X of lines is a Cameron–Liebler line class with parameter x if and only if 1_X ∈ Λ and χ(1_X) = x.

**Proposition 2.2.** Fix a point P₀ and an integer x, and let p_x = x/(q²+1). The Cameron–Liebler line classes with parameter x are the 0/1 vectors of the coset x1_{star(P₀)} + L′. Every vector z of this coset satisfies |z − ½1|² ≥ b/4, equivalently |z − p_x1|² ≥ b p_x(1 − p_x), with equality exactly for the 0/1 vectors; so the classes are the vectors of the coset attaining this lower bound.

Proof. The coset is {z ∈ Λ : χ(z) = x}. For an integer t we have (t − ½)² ≥ ¼ with equality for t ∈ {0,1}. On the hyperplane Σ_ℓ z_ℓ = x(q²+q+1) = b p_x we have |z − ½1|² = |z − p_x1|² + b(p_x − ½)².

Now let H be a group of collineations, with point orbits A₁,…,A_s and line orbits O₁,…,O_k, and let C_H = (c_{ij}) be the s × k matrix with c_{ij} = |ℓ ∩ A_i| for ℓ ∈ O_j. A vector of ℚ^b that is constant on the line orbits is written as y ∈ ℚ^k.

**Proposition 2.3.** The H-invariant vectors of row_ℚ(N) are the vectors y in the row space of C_H, and C_H has rank s. Let Λ_H = ℤ^k ∩ row_ℚ(C_H), χ_H(y) = Σ_j |O_j| y_j/(q²+q+1), χ_H(Λ_H) = d_H ℤ with d_H ≥ 1, and L′_H = ker χ_H, a lattice of rank s−1. There is no H-invariant class whose parameter is not a multiple of d_H. If y₁ ∈ Λ_H has χ_H(y₁) = d_H, the H-invariant classes with parameter x = t d_H are the 0/1 vectors of t y₁ + L′_H, and these are exactly the vectors of that coset at distance √k/2 from ½1 ∈ ℝ^k: this is the universal lower bound for the vectors of the coset, with equality exactly for the 0/1 vectors, so the classes are the vectors of the coset that attain it.

Proof. If z = Nᵀw is H-invariant then, Nᵀ being injective, w is H-invariant, hence constant on point orbits, and z_ℓ = Σ_i w_i |ℓ ∩ A_i|. The rows of C_H are independent for the same reason. The rest is as in Proposition 2.2.

**Lemma 2.4.** Let z ∈ Λ and n = Nz. Then z = Nᵀw with w = (n − χ(z)1)/(q(q+1)). If z is invariant under a collineation of prime order r with no fixed point, then r divides q(q+1)χ(z). In particular, if r ∤ q(q+1) then r | d_H for H the group it generates: every invariant class has parameter divisible by r.

Proof. Nz = NNᵀw = q(q+1)w + χ(z)1. The vector q(q+1)w = n − χ(z)1 is integral and constant on the orbits of the collineation, which all have length r, so q(q+1)χ(z) = Σ_P q(q+1)w_P ≡ 0 (mod r).

For a class X this is the identity Σ_P (n_P − x) = x q(q+1). Lemma 2.4 applies to the elements of order 17 for q = 4, 13 for q = 5, 5 for q = 7, 13 for q = 8, 41 for q = 9 and 61 for q = 11 in Table 2; in each of these cases the computed value is d_H = r. Statements of this kind are in [2] for q = 7 and in [6] for all q: there r | x is obtained for semisimple elements of prime order r with ord_r(q) = 4, with congruences when ord_r(q) ∈ {2, 3} and sharper results for elements of order p.

**Remark 2.5.** Written in the weights w (one unknown for each point orbit, one condition for each line orbit), Proposition 2.3 is the complete orbit model of [2, Section 2.2], which is solved there by integer programming. Here the same solutions are described as lattice points: Propositions 2.2 and 2.3 turn the classification into the problem of listing all vectors of a lattice coset in a ball whose interior contains none of them. We reduce a basis of L′_H (LLL, then BKZ with block size up to 30). For a parameter x we take the coset representative y₀ = (x/d_H)y₁ reduced by a lattice vector, let d² be the squared distance from ½1 to the affine span y₀ + L′_H, and run the Fincke–Pohst enumeration [19] of fplll [21] of L′_H around the projection of ½1 with squared radius k/4 − d² plus 10⁻³ and without pruning; a returned vector is accepted only after the exact checks of Section 6. The enumeration is in dimension s−1, not in the number k of line orbits; its cost depends on s−1, on the determinant of L′_H and on the geometry of the reduced basis.

## 3. The Smith group of N and two congruences

Let A = ℤ^v/Nℤ^b, the cokernel of N; here Nℤ^b is the lattice spanned by the lines, as point sets. Let σ : ℤ^v → ℤ be the coordinate sum.

**Theorem 3.1.** (i) σ induces a surjection A → ℤ/(q+1). Its kernel A₀ is annihilated by q. Hence A ≅ A₀ × ℤ/(q+1), and A₀ is a p-group for the prime p dividing q.

(ii) If q = p is prime, then A₀ ≅ (ℤ/p)^C with C = (p+2)(p+1)p/6, and the invariant factors of N are

```
1 (v−C times),   p (C−1 times),   p(p+1) (once).
```

Proof. (i) Every column of N has sum q+1, so σ(Nℤ^b) = (q+1)ℤ. If σ(u) = (q+1)t then u minus t times a line has sum 0, so A₀ is the image of the vectors of sum 0, which are spanned by the differences e_R − e_{R′} of two points. Let π be a plane on R and R′. The q+1 lines of π on R cover R q+1 times and every other point of π once, so their sum is q e_R + 1_π. Subtracting the same for R′ gives q(e_R − e_{R′}) ∈ Nℤ^b. So qA₀ = 0, and the extension splits because q and q+1 are coprime.

(ii) A/pA is the cokernel of N over F_p, of dimension v − rank_p(N), and A/pA ≅ A₀ since pA₀ = 0 and p is invertible on ℤ/(p+1). By Lemma 3.2 below, v − rank_p(N) = C. Finally (ℤ/p)^C × ℤ/(p+1) ≅ (ℤ/p)^{C−1} × ℤ/p(p+1), and N has rank v.

**Lemma 3.2.** Let p be a prime and let F ⊆ F_p^v be the space of value vectors (f(P))_P of the forms f of degree p−1 in X₀,…,X₃ over F_p (the value at a point is well defined because λ^{p−1} = 1). Then dim F = (p+2)(p+1)p/6 and

```
F = {u ∈ F_p^v : Σ_{P∈ℓ} u_P = 0 for every line ℓ} = ker_{F_p}(Nᵀ).
```

Proof. A non-zero form of degree p−1 is a reduced polynomial, so it is a non-zero function on F_p⁴, and it vanishes at 0; so the (p+2)(p+1)p/6 monomials give independent value vectors. Let ℓ be a line and W the corresponding 2-dimensional subspace. Then Σ_{y∈W} f(y) = f(0) + (p−1) Σ_{P∈ℓ} f(P) = −Σ_{P∈ℓ} f(P). Writing y = sa + tb, the left side is a sum of terms c Σ_{s,t∈F_p} s^i t^j with i+j = p−1; in F_p, Σ_s s^i = 0 for i = 0 (the sum is p) and for every i not a positive multiple of p−1, and since i+j = p−1 at least one of i, j fails to be a positive multiple of p−1. So F ⊆ ker Nᵀ. For the equality we use that the F_p-code spanned by the lines of PG(3,p) is the projective generalised Reed–Muller code of order 2(p−1) [14], [1, Chapter 5]: it has as a basis the value vectors of the monomials X^e with 0 ≤ e_i ≤ p−1 and Σ e_i ∈ {0, p−1, 2(p−1)} (see also [26] for the rank). The map e ↦ (p−1−e_i)_i shows that there are as many such monomials of degree 3(p−1) as of degree p−1, namely C, and there are v+1 monomials whose degree Σe_i lies in {0, p−1, …, 4(p−1)}: a monomial takes the same value at all nonzero scalar multiples of a vector (is invariant under the nonzero scalars, hence well defined on the projective points) exactly when λ^{Σe_i} = 1 for all λ ∈ F_p*, that is when p−1 divides Σe_i; the p⁴ reduced monomials form a basis of all functions on F_p⁴, so these v+1 are independent and form a basis of the space of functions constant on the points of PG(3,p), of dimension v+1. Restriction to the projective points has the one-dimensional kernel generated by the indicator of the origin, ∏_{i=0}^{3}(1 − X_i^{p−1}), whose nonzero term of degree 4(p−1) shows that deleting the degree 4(p−1) monomial leaves independent restricted evaluations. So rank_p(N) = (v+1) − 1 − C = v − C, and dim ker Nᵀ = C = dim F.

The equality rank_p(N) = v − (p+2)(p+1)p/6 and the invariant factors in Theorem 3.1(ii) were also computed directly for p = 2, 3, 5, 7 (Table 1).

**Corollary 3.3.** Let R = Nᵀℤ^v be the lattice spanned by the rows of N. Then [Λ : R] = |A|,

```
det(R)² = (q+1)(q²+q+1) (q(q+1))^{v−1},   det(L′)² = (q²+1) q^{v−1} (q+1)^{v−2} / |A₀|²,
```

and for q prime det(L′)² = (q²+1) q^{v−1−2C} (q+1)^{v−2}, C = (q+2)(q+1)q/6.

Proof. Λ/R is the torsion subgroup of ℤ^b/Nᵀℤ^v, whose order is the product of the invariant factors of Nᵀ, which are those of N. The Gram matrix of the rows is N Nᵀ = q(q+1)I + J, with eigenvalues q(q+1) + v = (q+1)(q²+q+1) once and q(q+1) otherwise. So det(Λ) = det(R)/((q+1)|A₀|). The map χ on Λ is the inner product with the vector u all of whose entries are 1/(q²+q+1), which lies in the span of Λ, and χ is onto ℤ, so det(L′) = det(Λ) |u| with |u|² = (q²+1)/(q²+q+1).

| q | v | b | invariant factors of N (with multiplicities), or valuations | log₁₀ det(L′) |
|---|---|---|---|---|
| 2 | 15 | 35 | 1¹¹, 2³, 6 | 4.354 |
| 3 | 40 | 130 | 1³⁰, 3⁹, 12 | 16.472 |
| 4 | 85 | 357 | 1⁶¹, 2⁸, 4¹⁵, 20 | 42.868 |
| 5 | 156 | 806 | 1¹²¹, 5³⁴, 30 | 90.331 |
| 7 | 400 | 2850 | 1³¹⁶, 7⁸³, 56 | 278.173 |
| 8 | 585 | 4745 | 2-adic valuations 0⁴⁰¹, 1⁷², 2⁴⁸, 3⁶⁴; one factor divisible by 9 | 434.400 |
| 9 | 820 | 7462 | 3-adic valuations 0⁵⁹⁰, 1¹³⁰, 2¹⁰⁰; one factor divisible by 10 | 643.269 |
| 11 | 1464 | 16226 | (Theorem 3.1) 1¹¹⁷⁸, 11²⁸⁵, 132 | 1253.865 |

Table 1: The Smith normal form of the point–line incidence matrix of PG(3,q). For q = 2, 3, 5, 7 it was computed with FLINT; for q = 4, 8, 9 the valuations were computed prime by prime; q = 11 is Theorem 3.1. For q = 4, 8, 9 the group A₀ has order 2⁴⁰, 2³⁶⁰, 3³³⁰.

**Remark 3.4.** For q = 4, 8, 9, A₀ is not elementary abelian (Table 1); its structure in general is given by the theorem of Chandler, Sin and Xiang [12]. We have not compared Table 1 with their formula in detail.

**Theorem 3.5.** Let p be a prime, q = p, and N the incidence matrix of PG(3,p) as before; let W = {w ∈ ℚ^v : Nᵀw ∈ ℤ^b}, so that Λ = NᵀW. Then

```
W = ℤ^v + ℤ·(1/(p+1))1 + (1/p)U,   U = {u ∈ ℤ^v : (u mod p) ∈ F},
```

with F as in Lemma 3.2.

Proof. Nᵀ1 = (p+1)1, and Nᵀu ≡ 0 (mod p) for u ∈ U by Lemma 3.2; so the right side is contained in W. Modulo ℤ^v it is the direct sum of a cyclic group of order p+1 and of (1/p)U/ℤ^v ≅ F, of order p^C. On the other hand W/ℤ^v ≅ Λ/R has order |A| = (p+1)p^C by Corollary 3.3 and Theorem 3.1.

**Corollary 3.6.** Let X be a Cameron–Liebler line class with parameter x of PG(3,p), p prime, and let n_P be the number of lines of X on the point P. Then

(a) the residue of n_P modulo p+1 does not depend on P;

(b) there is a form f of degree p−1 in four variables over F_p such that n_P ≡ x + f(P) (mod p) for every point P.

The same holds for the numbers m_π of lines of X in the planes π, with a form in the dual coordinates.

Proof. By Lemma 2.4, 1_X = Nᵀw with p(p+1)w = n − x1. By Theorem 3.5, w = z + (a/(p+1))1 + (1/p)u with z ∈ ℤ^v, a ∈ ℤ, u ∈ U. So n_P − x = p(p+1)z_P + pa + (p+1)u_P, which is ≡ −a modulo p+1 and ≡ u_P modulo p. The dual of a class is a class with the same parameter.

**Remark 3.7.** Conversely, let n ∈ ℤ^v satisfy (a), (b) and Σ_P n_P = x(p+1)(p²+p+1). Then z = Nᵀ(n − x1)/(p(p+1)) lies in Λ, χ(z) = x and Nz = n, by Theorem 3.5 and Lemma 2.4; and z is a class exactly when it is a 0/1 vector. So the classes with parameter x correspond to the vectors n with 0 ≤ n_P ≤ p²+p+1 that satisfy (a), (b), the sum condition, and for which this z is 0/1. The residues of n_P modulo p+1 and modulo p determine n_P unless n_P ∈ {0, 1, p²+p, p²+p+1}. So, for a given x, a class is described by at most 1 + (p+2)(p+1)p/6 residues, the coordinates of its image in Λ/R ≅ A, and the points with n_P ≥ p²+p. For the trivial classes: star(P₀) has f = 0 and residue 1; line(π), with π the plane a·X = 0, has f = −(a·X)^{p−1} and residue 0.

Corollary 3.6 was checked on every class found for p = 3 and p = 5 (Section 6). For instance the class with parameter 12 and stabiliser of order 93 in PG(3,5) has n_P ∈ {0, 6, 12, 18, 24}; its union with star(P) has n_P ∈ {7, 13, 19, 25, 31} and its union with line(π) has n_P ∈ {0, 6, 12, 18, 24}.

**Remark 3.8.** For q = 4, 8, 9 the computed order of A₀ is 2⁴⁰ = 4²⁰, 2³⁶⁰ = 8¹²⁰ and 3³³⁰ = 9¹⁶⁵, that is q^{(q+2)(q+1)q/6} again. So the last formula of Corollary 3.3 holds for these q too. We expect |A₀| = q^{(q+2)(q+1)q/6} for all q (a specialisation of [12] that we did not carry out); it is not used below (for q = 4, 8, 9 the computed orders are used, and for primes Theorem 3.1 applies).

## 4. Complete lists

Throughout, x ≤ (q²+1)/2, classes are taken up to PΓL(4,q), the dual of a class is its image under a polarity, and stabiliser means stabiliser in PΓL(4,q). Equivalence and stabilisers were computed with nauty [28] on the incidence graph with the lines of the class coloured.

### 4.1 PG(3,3), no assumption

Here v = 40, b = 130, and L′ has rank 39 and determinant 10^{16.47}.

**Theorem 4.1** (*computation*). The Cameron–Liebler line classes of PG(3,3) with parameter 1 ≤ x ≤ 5 are: for x = 1, the 80 sets star(P) and line(π); for x = 2, the 1080 sets star(P) ∪ line(π), P ∉ π; none for x = 3 and x = 4; for x = 5, 33696 sets, forming two orbits of PGL(4,3) of length 16848, with stabiliser of order 720. The two orbits are interchanged by a polarity, and also by taking complements.

This is Drudge's classification [15] (as quoted in [22]: one non-trivial class, with x = 5, up to polarity and complement). For the class with x = 5 of one orbit, n_P ∈ {3, 7, 11} with multiplicities 15, 15, 10; the 10 points with n_P = 11 are the zeros of a quadratic form Q and form a cap, and n_P − 5 ≡ 2Q(P) (mod 3), in accordance with Corollary 3.6(b). The other orbit is the image by a polarity or the complement, with the complementary values n_P ∈ {2, 6, 10}.

### 4.2 Subgroups of prime order

A class with a non-trivial stabiliser is fixed by a collineation of prime order. For q = 4 and q = 5 we need the conjugacy classes of such subgroups. We describe an element by the numbers of points and of lines that it fixes.

**Lemma 4.2.** (i) PΓL(4,4) has eleven conjugacy classes of subgroups of prime order: one of order 17 and one of order 7; three of order 5, with (0, 2), (0, 17), (5, 2) fixed points and lines; three of order 3, with (7, 12), (10, 27), (22, 42); two of order 2 in PGL(4,4), with (5, 21) and (21, 37); and the Baer involutions, with (15, 35).

(ii) PGL(4,5) = PΓL(4,5) has eleven conjugacy classes of subgroups of prime order: one of order 31 and one of order 13; four of order 5, with (1, 1), (6, 6), (6, 31), (31, 56) fixed points and lines; two of order 3, with (0, 26) and (6, 2); three of order 2, with 0, 12 and 32 fixed points.

Proof. Let g be the image of M ∈ GL(4,q), of prime order r, so M^r = λ is a scalar.

(i) q = 4. The Sylow subgroups of PGL(4,4), of order 2¹²3⁴5²·7·17, for the primes 7 and 17 have prime order. For r = 2 and r = 5 the map μ ↦ μ^r is a bijection of F₄*, so we may take M^r = 1. For r = 2, M is unipotent of Jordan type (2,1,1) or (2,2). For r = 5, X⁵ − 1 = (X − 1)h₁h₂ over F₄ with h_i irreducible of degree 2, and the roots of h₂ are the squares of those of h₁; with B_i the companion matrix of h_i, M is conjugate to diag(1,1,B_i), diag(B_i,B_i) or diag(B₁,B₂), and squaring exchanges B₁ and B₂: three classes of subgroups. For r = 3: if λ ≠ 1 then X³ − λ is irreducible over F₄, and 3 ∤ 4, so λ = 1 and M is diagonalisable with eigenvalues in F₄*; up to scalars and squaring, the multiplicities are (3,1), (2,2) or (2,1,1). An element of order 2 outside PGL(4,4) is x ↦ M x^φ with M M^φ = λ and λ^φ = λ, so λ = 1, and by Lang's theorem M = B⁻¹B^φ: it is conjugate to φ.

(ii) q = 5. The order is 2⁹3²5⁶·13·31, so the Sylow subgroups for 13 and 31 have prime order. For r = 5 and r = 3 we may take M^r = 1. For r = 5, M is unipotent of Jordan type (2,1,1), (2,2), (3,1) or (4), and M^k − 1 = (M − 1)·(unit) for 5 ∤ k, so the powers have the same type. For r = 3, M is conjugate to diag(1,1,B) or diag(B,B), B the companion matrix of X² + X + 1. For r = 2: if λ is a square we may take λ = 1 and M = diag(1,1,1,−1) or diag(1,1,−1,−1); if not, M is conjugate to diag(B′,B′) with B′ the companion matrix of X² − λ, and the cases λ = 2, 3 differ by the scalar 2. The numbers of fixed points and lines were computed from representatives.

### 4.3 PG(3,4)

**Theorem 4.3** (*computation*). Let X be a Cameron–Liebler line class of PG(3,4) with 3 ≤ x ≤ 8 that is fixed by a non-identity collineation. Then x = 7, and X is unique up to PΓL(4,4). Its stabiliser has order 2160, it is equivalent to its dual, and there are |PΓL(4,4)|/2160 = 913 920 such sets. Its stabiliser contains elements of the types (5,2) of order 5, (7,12) and (22,42) of order 3, (21,37) and Baer of order 2, and no element of the other six types of Lemma 4.2(i).

The class with x = 7 is that of Govaerts and Penttila [25]; Gavrilyuk and Mogilnykh [24] proved, with no assumption on the stabiliser, that it is the only non-trivial class of PG(3,4) with x ≤ 8. Our computation is an independent confirmation of the part of their theorem that concerns classes with symmetry. Under an element of order 17 the parameter is a multiple of 17 (Lemma 2.4).

### 4.4 PG(3,5)

**Theorem 4.4** (*computation*). Let X be a Cameron–Liebler line class of PG(3,5) with 3 ≤ x ≤ 13 that is fixed by an element of odd prime order of PGL(4,5). Then X is one of nine classes up to PGL(4,5):

- x = 10: two classes, dual to each other, with stabiliser of order 1920;
- x = 12: one class, equivalent to its dual, with stabiliser of order 93;
- x = 13: six classes, in three dual pairs, with stabilisers of order 15600, 600 and 93; in each pair the dual of a class is equivalent to its complement.

As sets there are 30 225 000 classes with x = 10, 312 000 000 with x = 12 and 3 720 000 + 96 720 000 + 624 000 000 = 724 440 000 with x = 13. All nine are fixed by an element of order 3 of type (6,2); none is fixed by an element of order 3 of type (0,26) or of order 5 of type (6,31) or (31,56). Moreover, a class fixed by an involution with no fixed point has even parameter, and there is none with x ∈ {4, 6, 8}.

Gavrilyuk and Matkin [22, Theorem 1.1] proved, with no assumption on the stabiliser, that up to polarity and complement the non-trivial classes of PG(3,5) are five, named G (x = 10), R (x = 12) and R⁺, D, P (x = 13). Theorem 4.4 finds five families as well, so with their theorem every non-trivial class of PG(3,5) has a stabiliser of order divisible by 3, and the orders are 1920, 93, 15600, 600, 93; the numbers of sets above are then the numbers of all non-trivial classes with x ≤ 13. We checked the following. The class with x = 12 has exactly one point P on none of its lines and one plane π containing none of its lines, P ∉ π; its unions with star(P) and with line(π) are the two classes with x = 13 and stabiliser 93 (this is R⁺ and its dual), and its union with both is the complement of an equivalent class. The classes with stabiliser 15600 = 5²(5⁴−1) have n_P ∈ {10, 16, 28} with multiplicities 65, 65, 26 (or the complementary values); the 26 points are the zeros of a quadratic form Q and form a cap, and n_P − 13 ≡ 3Q(P)² (mod 5). So these are of Bruen–Drudge type, and the pair with stabiliser 600 is the remaining one.

By [6] a fixed-point-free involution stabilises only trivial classes, for every odd q. This covers the parameters 10 and 12, which we did not enumerate for that involution (about 10¹¹ nodes each), and agrees with our result for x ≤ 8. The same paper shows that for q ≥ 5 prime a non-trivial class fixed by an element of order q has x = (q²+1)/2, unless q ≡ 1 (mod 4) and x is one of a few values coming from regular unipotent elements. This agrees with Table 2: for q = 5 the regular unipotent type (1,1) gives x = 10, the type (6,6) gives x = 13, and the types (6,31) and (31,56) give nothing. The involutions with 12 and 32 fixed points were not treated here (estimated 10¹² to 10^{14.6} nodes).

### 4.5 Elements of large prime order for q = 7, 8, 9, 11

For a prime r that divides the order of PGL(4,q) exactly once, the subgroups of order r are conjugate. This holds for r = 19, q = 7; r = 73 and r = 13, q = 8; r = 41 and r = 13, q = 9; r = 61, q = 11. The Sylow 5-subgroups of PGL(4,7) are cyclic of order 25, so its subgroups of order 5 are conjugate as well.

**Theorem 4.5** (*computation*). Let X be a Cameron–Liebler line class of PG(3,q) with 3 ≤ x ≤ (q²+1)/2.

(i) q = 7: the order of the stabiliser of X is not divisible by 19. If X is fixed by an element of order 5, then x ∈ {20, 25}.

(ii) q = 8: the order of the stabiliser of X is not divisible by 13. If it is divisible by 73, then x ∈ {27, 28, 29} and X is one of four classes: a class X₂₇ with x = 27, equivalent to its dual, which has exactly one point P on none of its lines and one plane π containing none of its lines; the classes X₂₇ ∪ star(P) and X₂₇ ∪ line(π) with x = 28, dual to each other; and X₂₇ ∪ star(P) ∪ line(π) with x = 29. Each has stabiliser of order 657 = 9·73.

(iii) q = 9: if the order of the stabiliser of X is divisible by 41, then x = 41 and X is one of two classes, dual to each other, with stabiliser of order 1 062 720 = 2·9²(9⁴−1). If it is divisible by 13, then x ∈ {40, 41} and X is one of three classes with stabiliser of order 1092: one with x = 40 and two with x = 41, dual to each other.

(iv) q = 11: if the order of the stabiliser of X is divisible by 61, then x = 61; a subgroup of order 61 fixes 48 such classes, with n_P ∈ {55, 67, 127} or n_P ∈ {6, 66, 78} (24 each).

As for all lists of this section, the statement is a computation conditional on the accuracy of the floating-point enumeration, which is not certified (Section 6). In (i) the exclusion x ∈ {20, 25} is conditional on the completed searches only (x = 20, 25 were not enumerated); it is not a classification for order 5, and [22] already excludes 20 while [2, 6] give x = 25 for order 5.

Part (i) for the order 19 is in [2, 6], where it is also shown that a non-trivial class of PG(3,7) fixed by an element of order 5 or 7 has x = 25; our enumeration for the order 5 stopped before x = 20 and x = 25 (estimated 10^{11.0} and 10^{11.3} nodes). In (ii), X₂₇ has the parameter (q+1)²/3 of the family of Feng, Momihara, Rodgers, Xiang and Zou [18], found by computer for q < 150 by Rodgers (as reported in [18]), and the stabiliser of order 3(q²+q+1) in PGL(4,q) stated there (times 3 for the field automorphisms); the same holds for the class with x = 12 in PG(3,5). That a class disjoint from star(P) ∪ line(π) gives classes with parameters x+1 and x+2 is the standard remark that disjoint unions of classes are classes; it is used for R⁺ in [22]. For q = 8 it gives the parameters 28 and 29, which are in the list of parameters left undecided for PG(3,8) in [22]; we did not find them recorded as realised in the literature searched. The parameters of that list that remain undecided, as far as we know, are 22, 25 and 31. In (iii), 41 is the Bruen–Drudge parameter, and 40 = (q²−1)/2 is the parameter of [13, 17]; the classes with x = 41 and stabiliser 1092 are unions of the class with x = 40 with a star or a plane. That a class with parameter 36 or 37 has no collineation of order 41 is in [6]. The statement for the order 13 covers the parameters 32, 36 and 37 left open for q = 9; for x = 36 and affine classes the order 13 is reported in [7] as a solver result without certificate, and ours is an independent computation of it. In (iv) the classes have the point counts of the Bruen–Drudge type (122 points with n_P = 127; the statement that they are of that type from these counts alone is not established here); their equivalence under PGL(4,11) was not computed, and the order 19 was not treated (about 10¹⁰ nodes for each parameter above 40).

### 4.6 The cyclic group of order q²+q+1, q ≤ 19

The classes of Theorem 4.5(ii) and the class with x = 12 of Theorem 4.4 are fixed by a cyclic group of order q²+q+1, and this is the group under which Rodgers found his examples as unions of line orbits [33]. Let H_q be a cyclic subgroup of order q²+q+1 of PGL(4,q) that fixes exactly one point P. Its order is prime to q, so a generator is diag(1,T) with T ∈ GL(3,q) irreducible of order q²+q+1; T lies in a Singer cycle of GL(3,q), so H_q is unique up to conjugacy. It fixes a plane π not through P and acts on the points of π regularly if q ≢ 1 (mod 3), and with three orbits otherwise. The lattice L′_H has rank q, respectively q+2, so the enumeration is immediate, and the only cost is the construction of PG(3,q).

**Theorem 4.6** (*computation*). Let q ≤ 19 be a prime power with q ≥ 3 (for q = 2 the interval 3 ≤ x ≤ q²−2 is empty). Call an H_q-invariant Cameron–Liebler line class a base class if it has no line on P and no line in π. Every H_q-invariant class with 3 ≤ x ≤ q²−2 is a base class or the union of a base class with star(P), with line(π), or with both, and all these unions are classes. For q = 3, 4, 7, 16, 19 there is no H_q-invariant class with 3 ≤ x ≤ q²−2. For the other q the base classes with 3 ≤ x ≤ (q²+1)/2 are:

| q | \|H_q\| | base classes: parameter (number of H_q-invariant classes) |
|---|---|---|
| 5 | 31 | 12 (4) |
| 8 | 73 | 27 (7) |
| 9 | 91 | 40 (4) |
| 11 | 133 | 48 (10) |
| 13 | 183 | 84 (4) |
| 17 | 307 | 108 (16); 144 (16 + 4, of two kinds) |

The table lists the base classes in the lower half 3 ≤ x ≤ (q²+1)/2. With S = star(P), T = line(π) and B* the complement of B ∪ S ∪ T, one has χ(B*) = q²−1−x, complement(B ∪ S) = B* ∪ T, complement(B ∪ T) = B* ∪ S and complement(B) = B* ∪ S ∪ T. So the base classes above the midpoint are the B* (parameters q²−1−x with x in the lower half), and the four extensions by S and T and the complements recover all H_q-invariant classes of the range 3 ≤ x ≤ q²−2 from the lower-half search.

For q = 17 the two kinds with x = 144 are distinguished by the values of n_Q at the points Q ≠ P: {90, 108, 126, 144, 162, 180, 198, 216} for 16 of them and {108, 126, 144, 180, 198} for the other 4.

The parameters are (q+1)²/3 for q = 5, 8, 11, 17, the family of [18], and (q²−1)/2 for q = 5, 9, 13, 17; classes with parameter (q²−1)/2 were found by Rodgers [33] by computer and constructed in [13, 17] for q ≡ 5, 9 (mod 12), and are constructed in the preprint [5] for all q ≡ 1 (mod 4), which includes q = 13. The centraliser of H_q in PGL(4,q) is cyclic of order q³−1 and permutes the H_q-invariant classes; in every row of the table the base classes with a given parameter form one orbit of it, except for q = 17, x = 144, where the two kinds are two orbits, of lengths 4 and 16 (singer_torus.py). So each kind is one class up to PGL(4,q), and the stabiliser of a class in the centraliser has order (q³−1)/4 for the four-fold kinds and q²+q+1 for the others.

The four-fold kind is the class of [5]. By [5, Theorem D] the class LA constructed there has no line on P and none in π, has (q²−1)/2 lines on each point of π, and at the q³−1 points outside π ∪ {P} the number of its lines takes the four values (q+1)/2·(q ± (a+b)) and (q+1)/2·(q ± (a−b)), each on (q³−1)/4 points, where a+bi is the Jacobi sum J(χ,χ) of a quartic character of F_q (for q = 9 the two values (q+1)/2·(q ± 3)). For q = 5, 9, 13, 17 this is exactly the distribution of n_Q for the four-fold kind, with the values {6, 12, 18, 24}, {30, 60}, {56, 84, 98, 126} and {108, 126, 180, 198}, and of no other class in our lists (ba26d_check.py). The classes LA are H_q-invariant and there are four of them, one for each A, and they are distinct (their point counts differ at the points outside π). In our exhaustive lists the four classes of the four-fold kind form one orbit of the centraliser (length 4; Section 4.6), so they are equivalent to each other under PGL(4,q); since H_q is unique up to conjugacy and the distribution is that of [5], each is equivalent to a class LA of [5]. So the four-fold kind is identified with the family of [5] up to PΓL(4,q)-equivalence, not as equality of four particular sets. In particular the existence of such a class for q = 13, the first case with q ≡ 1 (mod 12), is confirmed here by an exact test on explicit sets of lines, independently of the proof in [5], and for q = 13 there is no other non-trivial base class (with the unions with a star or a plane this gives the parameters 85 and 86, and the complements). For q = 5 and q = 9 the stabilisers computed in Theorems 4.4 and 4.5 have order 93 = 3(q³−1)/4 and 1092 = 2·3(q³−1)/4 (in PΓL(4,9), which has a field automorphism), and the classes are equivalent to their duals; counting a correlation in place of the field automorphism, this is consistent with the order 3(q−1)(q²+q+1)/2 = 3(q³−1)/2 quoted in [11] for the cyclic family of [13, 17]. So for q ≡ 5, 9 (mod 12) the four-fold kind appears to be that family as well, though we did not compare the sets.

The second class with x = 144 for q = 17. The sixteen classes whose n_Q take the eight values 90, 108, …, 216 form one orbit of the centraliser, so they are one class up to PGL(4,17), with stabiliser H₁₇ in the centraliser. Its point counts are not those of [5, Theorem D], so it is not one of the classes LA; its stabiliser in the centraliser is H₁₇ (we did not compute its full stabiliser in PΓL(4,17)). We did not find a class with these data in the sources we read, but Rodgers' thesis, which contains his searches under this group, was not consulted, so we make no claim. The class is in the supplement (cl_singer_q17.json), and each of the sixteen sets passed the exact test.

As far as we found, it is not stated in the literature that these are all the H_q-invariant classes for q ≤ 19, nor that there is none for q = 7, 16, 19; the published searches of Rodgers [33] report classes with parameter (q²−1)/2; his thesis was not consulted. With the base classes come the parameters x+1 and x+2: for instance 49, 50 for q = 11 and 109, 110, 145 for q = 17.

| q | r | f.p. | f.l. | s | k | rank | d_H | x enumerated | x with classes (number) | not enumerated |
|---|---|---|---|---|---|---|---|---|---|---|
| 4 | 17 | 0 | 0 | 5 | 21 | 4 | 17 | – | – | – |
| 4 | 7 | 1 | 0 | 13 | 51 | 12 | 1 | 3–8 | – | – |
| 4 | 5 | 0 | 2 | 17 | 73 | 16 | 1 | 3–8 | – | – |
| 4 | 5 | 0 | 17 | 17 | 85 | 16 | 1 | 3–8 | – | – |
| 4 | 5 | 5 | 2 | 21 | 73 | 20 | 1 | 3–8 | 7 (60) | – |
| 4 | 3 | 7 | 12 | 33 | 127 | 32 | 1 | 3–8 | 7 (120) | – |
| 4 | 3 | 10 | 27 | 35 | 137 | 34 | 1 | 3–8 | – | – |
| 4 | 3 | 22 | 42 | 43 | 147 | 42 | 1 | 3–8 | 7 (168) | – |
| 4 | 2 | 5 | 21 | 45 | 189 | 44 | 1 | 3–8 | – | – |
| 4 | 2* | 15 | 35 | 50 | 196 | 49 | 1 | 3–8 | 7 (1680) | – |
| 4 | 2 | 21 | 37 | 53 | 197 | 52 | 1 | 3–8 | 7 (7680) | – |
| 5 | 31 | 1 | 0 | 6 | 26 | 5 | 1 | 3–13 | 12 (4), 13 (8) | – |
| 5 | 13 | 0 | 0 | 12 | 62 | 11 | 13 | 13 | 13 (24) | – |
| 5 | 5 | 1 | 1 | 32 | 162 | 31 | 1 | 3–13 | 10 (50) | – |
| 5 | 5 | 6 | 6 | 36 | 166 | 35 | 1 | 3–13 | 13 (400) | – |
| 5 | 5 | 6 | 31 | 36 | 186 | 35 | 1 | 3–13 | – | – |
| 5 | 5 | 31 | 56 | 56 | 206 | 55 | 1 | 3–13 | – | – |
| 5 | 3 | 0 | 26 | 52 | 286 | 51 | 1 | 3–13 | – | – |
| 5 | 3 | 6 | 2 | 56 | 270 | 55 | 1 | 3–13 | 10 (960), 12 (1920), 13 (4560) | – |
| 5 | 2 | 0 | 26 | 78 | 416 | 77 | 2 | 4, 6, 8 | – | 10, 12 |
| 7 | 19 | 1 | 0 | 22 | 150 | 21 | 1 | 3–25 | – | – |
| 7 | 5 | 0 | 0 | 80 | 570 | 79 | 5 | 5, 10, 15 | – | 20, 25 |
| 8 | 73 | 1 | 0 | 9 | 65 | 8 | 1 | 3–32 | 27 (7), 28 (14), 29 (7) | – |
| 8 | 13 | 0 | 0 | 45 | 365 | 44 | 13 | 13, 26 | – | – |
| 9 | 41 | 0 | 0 | 20 | 182 | 19 | 41 | 41 | 41 (40) | – |
| 9 | 13 | 1 | 0 | 64 | 574 | 63 | 1 | 3–41 | 40 (4), 41 (8) | – |
| 11 | 61 | 0 | 0 | 24 | 266 | 23 | 61 | 61 | 61 (48) | – |

Table 2: The groups H of prime order r that were treated: numbers of fixed points (f.p.) and fixed lines (f.l.) of a generator, numbers s, k of point and line orbits, rank s−1 of L′_H, the generator d_H of the parameters of invariant integer vectors, the parameters 3 ≤ x ≤ (q²+1)/2 for which the enumeration was completed (– if no multiple of d_H lies in the range), those for which invariant classes exist, with the number of invariant classes as sets, and those not enumerated. A dash in the column `x with classes` means no invariant class among the enumerated parameters; a row with entries in `not enumerated` is not a classification for that subgroup. * : the Baer involution.

## 5. The Gaussian count

By Proposition 2.2 the classes with parameter x are the points of a coset of L′ on the sphere of radius ρ_x = √(b p_x(1 − p_x)) about p_x1, and the open ball contains no point of the coset. The first-order estimate for the number of points of a coset of a lattice in a ball is the volume of the ball divided by the determinant,

```
P(q,x) = V_{v−1}(ρ_x) / det(L′),   V_n(ρ) = π^{n/2} ρ^n / Γ(n/2 + 1),
```

with det(L′) from Corollary 3.3 and Remark 3.8. Writing p_x = x/(q²+1), for p_x → ½ and q → ∞ through primes, P(q,x)^{1/(v−1)} ∼ √(πe/2) q^{−1/3} ≈ 2.066 q^{−1/3} (for q = 101 the two sides are 0.448 and 0.444), so log P(q,x) ≈ −(1/3 + o(1)) q³ log q for p_x bounded away from 0 and 1 (the estimate is not uniform at the ends: at x = 1 the factor p_x(1−p_x) contributes a further −(1 + o(1)) q³ log q). Among the primes q < 400, max_x P(q,x) ≥ 1 only for q = 2, 3, 5, 7, and it is also ≥ 1 for q = 4, 8, 9. Where the explicit determinant formula holds — q prime by Corollary 3.3, and q = 4, 8, 9 by Remark 3.8 — the ball volume gives, with n = v−1 and C = (q+2)(q+1)q/6,

```
P(q,x)^{1/n} ≤ √(πe/2) q^{−1/2+C/n} √((q²+1)/(q(q+1))) ((q+1)/(q²+1))^{1/(2n)} ≤ √(πe/2) q^{−1/3+1/(3q)},
```

using C/n = 1/6 + (2q+1)/(6(q²+q+1)) ≤ 1/6 + 1/(3q); the right side is < 1 for q ≥ 11, so P(q,x) < 1 for every x when q is a prime ≥ 11 or q ∈ {4, 8, 9}. The values are in Table 3, with the numbers of classes as sets where they are known.

The table shows that P(q,x) is not a usable estimate here. Where classes exist and the lists are complete, it is too large by a factor between 10^{0.4} (q = 3) and 10^{4.0} (q = 5), it is large for parameters with no class at all, and it is too small for the trivial classes. For q = 8 the four classes of Theorem 4.5 alone exceed it at x = 27 and x = 28; for q = 9 the known classes exceed it by five orders of magnitude; for q = 11 it is below 10^{−30} for every x while classes with x = 48 and x = 61 exist. The same happens inside the lattices L′_H: for the elements of order 5 of type (31,56) in PG(3,5) the restricted count for x = 13 is 10^{5.5} and there is no invariant class, while for the order 73 in PG(3,8) it is 10^{0.3} and there are 7, 14, 7 invariant classes. (These restricted counts are the `log10_pred` values of `cl_groups.py`: the same count in the H-invariant lattice of rank s−1.)

We read this as follows. The count treats the points of the coset as if they were spread like the points of a generic lattice, and the known classes are not generic: they are orbits of large groups, their number as sets is |PΓL(4,q)| divided by a small number, and the congruences of Section 3 and [23] are not seen by a volume. What survives is only a qualitative remark: for prime q ≥ 11 (and for q = 4, 8, 9) the volume of the ball is smaller than one fundamental cell of L′, logarithmically log P(q,x) ≈ −(1/3 + o(1)) q³ log q for p_x → ½, so a class for large q is a point of a coset in a ball that is very small on the scale of the lattice, and no such class is predicted; the classes of Theorem 4.6 for q = 11, 13, 17 are of that kind. We do not draw any conclusion about the open parameters 21, 24 for q = 7 or 22, 25, 31 for q = 8.

| q | x | log₁₀ P(q,x) | log₁₀ of the number of classes | source |
|---|---|---|---|---|
| 3 | 1, 2 | −3.68, 1.19 | 1.90, 3.03 | trivial classes |
| 3 | 3, 4 | 3.49, 4.63 | none | Theorem 4.1, [15] |
| 3 | 5 | 4.97 | 4.53 | Theorem 4.1, [15] |
| 4 | 5, 6, 8 | 5.40, 7.14, 8.73 | none | [24] |
| 4 | 7 | 8.21 | 5.96 | Theorem 4.3, [24] |
| 5 | 9, 11 | 9.32, 11.87 | none | [22] |
| 5 | 10, 12, 13 | 10.83, 12.47, 12.67 | 7.48, 8.49, 8.86 | Theorem 4.4, [22] |
| 7 | 18 | 9.32 | none | [3] |
| 7 | 21, 24, 25 | 14.15, 16.25, 16.39 | open, open, classes exist | [9] |
| 8 | 22, 25, 31 | −0.26, 6.78, 13.45 | open | |
| 8 | 27, 28, 29 | 10.03, 11.26, 12.24 | ≥ 11.19, ≥ 11.49, ≥ 11.19 | Theorem 4.5 |
| 9 | 40, 41 | 6.02, 6.12 | ≥ 11.57, ≥ 11.87 | Theorem 4.5 |
| 11 | 48, 61 | −44.92, −30.15 | classes exist | Theorems 4.5, 4.6 |

Table 3: The Gaussian count against the number of classes as sets (log₁₀). For comparison, log₁₀ |PΓL(4,q)| = 7.08, 9.30, 10.46, 12.67, 14.02, 14.61, 15.62 for q = 3, 4, 5, 7, 8, 9, 11.

## 6. Computations and checks

*Software.* Python with fpylll (fplll [21]) for lattice reduction and enumeration, python-flint (FLINT [20]) for Smith normal forms, pynauty (nauty [28]) for equivalence and stabilisers. The supplement contains all scripts, logs and results, and a README with the commands.

*What is exact and what is not.* The lattices are computed exactly. The integer kernel of a matrix M with a rows and c columns is {y ∈ ℤ^c : M y = 0}; it is obtained by LLL on the c × (c + a) augmented matrix (I_c | W Mᵀ) with W = 10⁷: the LLL row operations are unimodular, so rows whose tail vanishes, read in their first c entries, span a primitive sublattice of the rational kernel; the routine checks that the zero-tail rows are c − rank M in number and independent and aborts otherwise — only then are they the full integer kernel — and the scripts print the resulting ranks. This is conditional on the check: the fixed weight W = 10⁷ is a heuristic with no a priori guarantee. With C_H the s × k orbit matrix (rank s) and K a basis of {z ∈ ℤ^k : C_H z = 0} (k − s rows), the invariant integer vectors of the row space are Λ_H = {y ∈ ℤ^k : K y = 0}, of rank k − (k − s) = s, and L′_H = {y ∈ ℤ^k : K y = 0, Σ_j |O_j| y_j = 0} has rank s − 1 (the kernel routine returns exactly these ranks in the logs). The parameter generator d_H is the gcd of the parameters χ_H(y) over a basis of Λ_H (that is, of (Σ_j |O_j| y_j)/(q²+q+1)), and y₁ is an integer combination of the basis with χ_H(y₁) = d_H; the parameters of the invariant integer vectors are the multiples of d_H. The enumeration runs in floating-point arithmetic (Gram–Schmidt coefficients in long double) without pruning, with the squared radius k/4 − d² increased by 10⁻³ (d² as in Remark 2.5; since y ∈ ℤ^k gives |y − ½1|² = k/4 + Σ_j y_j(y_j − 1) with y_j(y_j − 1) a nonnegative even integer, the next value above k/4 in exact arithmetic is at least k/4 + 2, so a radius inflation by up to 1 would add no integer candidate; this says nothing about the floating-point error of the projection and enumeration, and the code inflates by 10⁻³ as a slack, not as an error bound); every vector returned is converted to an integer vector, checked to be 0/1 and checked against the equations exactly, and every resulting set X is checked by an independent criterion: each line ℓ meets x(q+1) + (q²−1)[ℓ ∈ X] other lines of X [32]. The program stops if the enumeration returns a lattice point in the ball that is not 0/1; this did not happen. The floating-point radius inflation of 10⁻³ is a slack, not an error bound; it is the main uncertified step. The enumeration returns at most 10⁶ vectors; completeness is reported only when fewer are returned. So each class listed is a class; that no class is missing depends on the enumeration being complete, which is not certified. The agreement with [15, 24, 22] for q = 3, 4, 5 is the main evidence. The elements of prime order were found among powers of random matrices; Lemma 4.2 shows that every subgroup type required for Theorems 4.3 and 4.4 is represented, the types being distinguished by their numbers of fixed points and lines.

*Checks.*

- `cl_det.py`, `cl_det_local.py`, `local_snf.py`: the invariant factors of N (Table 1): FLINT for q = 3, 5, 7, prime by prime for q = 4, 8, 9; `snf_check.py`: for q = 2, 3, 5, 7, the invariant factors of N against Theorem 3.1; the plane identity in its proof on random triples; the monomial count of Lemma 3.2; det(L′) from the invariant factors against Corollary 3.3.
- `poly_check.py`: for p = 3, 5, 7, the forms of degree p−1 have independent value vectors orthogonal to all lines; Corollary 3.6(a),(b) for all classes found for p = 3 and p = 5.
- `bd_check.py`: the statements about quadratic forms after Theorems 4.1 and 4.4.
- For q = 3: nauty finds |Aut| = |PGL(4,3)| = 12 130 560, and each orbit length equals this number divided by the stabiliser order.
- `summary.py`: the unions with star(P) and line(π) in Theorems 4.4 and 4.5, complements, duals, and the numbers of Tables 2 and 3.
- `cl_singer.py`: for Theorem 4.6, the fixed point and plane are found from the generator, and the statement on unions is checked on the lists; for q = 5, 8, 9 the lists agree with those obtained under the subgroups of order 31, 73, 13 (Table 2).
- `ba26d_check.py`, `singer_torus.py`: the comparison with [5, Theorem D] and the orbits of the centraliser of H_q on the classes of Theorem 4.6.
- `singer_cpsat.py`: the lists of Theorem 4.6 were recomputed for every q and every 3 ≤ x ≤ (q²+1)/2 with the CP-SAT solver of OR-Tools [31], in exact integer arithmetic: the 0/1 solutions y of K y = 0, Σ_j |O_j| y_j = x(q²+q+1), the orbit model of Proposition 2.3 built from the group generator and PG(3,q) only (not from the enumeration output), counted with `enumerate_all_solutions`; a case counts as complete only when the solver terminates below its 300 s limit. There are no auxiliary variables; the solutions y are the invariant vectors and are counted as such. The numbers of solutions agree in all 702 cases. So for Theorem 4.6 the completeness does not rest on floating-point enumeration; it is an exhaustive integer computation, not a formal certificate.

*Running times.* On two cores: q = 3 with no group, 24 seconds; the ten types in PGL(4,4) (the eleventh, the Baer involution, is `cl_frob4.py`), about one minute; the eight odd types for q = 5, about two minutes (the fixed-point-free involution 606 s on the fresh machine); the order 73 for q = 8, 22 seconds; the order 13 for q = 9 (rank 63), about one minute after the set-up, and the order 41 ten to twenty minutes (1354 s in the fresh run), almost all in nauty. The fixed-point-free involution for q = 5 (rank 77) took 606 s for x ≤ 8 in the fresh run. Theorem 4.6: about one minute for q = 19, almost all for the construction of PG(3,19) (and 4 GB of memory), less for the others; the cross-check with CP-SAT takes a fraction of a second for each parameter.

## 7. Verification

The deposit `PaperD-deposit.zip` accompanies the paper: it contains the supplement, the Lean tree at the pin, the battery and reproduction records, the reviews and these documents, and is verified by its `SHA256SUMS`.

**Prior-art gate.** The claim sheet was frozen before any Lean file was written (on 2026-12-22Z, before the first `.lean` file of this paper existed): 26 rows (one per numbered statement and computation record), the verdicts in `GATE.md`, the search log in `SCOUT.md`; `check_gate.py` passes. The decision is REFRAME. The `EXISTS-FULL` rows are known inputs the paper cites: Theorem 3.1(i)–(ii), Table 1 and the structure behind Remark 3.8 (Chandler–Sin–Xiang [12]); Lemma 3.2 (Delsarte–Goethals–MacWilliams [14], Hamada [26], Assmus–Key [1]); Corollary 3.6 (the two congruences: [32], [23], [2]); Theorem 4.1's classification (Drudge [15]); Theorem 4.3's (Gavrilyuk–Mogilnykh [24]); Theorem 4.4's list (Gavrilyuk–Matkin [22]). `NONE-FOUND` rows are: Proposition 2.2, Remark 3.7, Lemma 4.2 and Table 3's comparison. `EXISTS-PARTIAL` rows are: the lattice form of Proposition 2.3 (the orbit model itself is [2, Section 2.2]), the divisibility statement of Lemma 2.4 (a reformulation of [2], [6]), the closed form of Corollary 3.3, Theorem 3.5 (possibly implicit in [34]), Remark 3.8 (the specialisation of [12] discussed in the text), the numbers of sets and stabiliser orders of Theorem 4.4 and the orders of Theorem 4.5, the complete H_q-invariant lists of Theorem 4.6 and the second q = 17, x = 144 class.

**Reproduced supplement.** The supplement zip (sha256 `faf7214c…`) was freshly unpacked: `SHA256SUMS` 86/86 entries match, and `checks_D.py` on the shipped results printed 57 PASS, 0 FAIL, ALL CHECKS PASSED. In a second fresh copy with all result files deleted, the supplement's scripts were re-run: `q3_all.py` (33696 sets at x = 5, two orbits of 16848, stabiliser 720); `cl_groups.py` for q = 4 (the ten PGL(4,4) types; the eleventh, the Baer involution, is `cl_frob4.py`), q = 5 (the eight odd types and the fixed-point-free involution — for it x = 4, 6, 8 complete and empty, 10, 12 not enumerated), q = 7 (orders 19 and 5, order 5 in 13 min, rank 79), q = 8 (73, 13), q = 9 (orders 41 and 13; order 41 took 1354 s); `cl_frob4.py`; `cl_det.py 3 5 7` and `cl_det_local.py 4 8 9` (Table 1); `cl_cheap.py 11 61`; `q9_order41.py`; `cl_singer.py` and `singer_cpsat.py` for q = 3, 4, 5, 7, 8, 9, 11, 13, 16, 17, 19 (11 PASS lines, 702 cases agree); `singer_torus.py`; `ba26d_check.py`; `poly_check.py`; `bd_check.py`; `count_table.py`; `snf_check.py 2 3 5 7` (PASS, q = 7 in 333 s); `summary.py`; `checks_D.py` on the fresh results (57 PASS, 0 FAIL). Every fresh result file agrees with the shipped one (ignoring `cert` hashes, the random generator matrix and timings): the class lists, stabilisers, orbit data, distributions, invariant factors and Table 2–3 values are identical. Not re-run: the involutions with 12 and 32 fixed points for q = 5 and x = 20, 25 for q = 7 (not in the shipped data either), and `estimate.py` (the node estimates of Section 4 are the shipped ones). The record is `REPRO.md` and `records/repro/`.

*Independent re-implementation* (`checks/independent_check.py`, no supplement import): builds PG(3,q) from scratch for q = 2, 3, 4; checks the incidence counts and NNᵀ = q(q+1)I + J; computes the Smith normal form of N with FLINT and reproduces Table 1 for q = 2, 3, 4 (1¹¹,2³,6; 1³⁰,3⁹,12; 1⁶¹,2⁸,4¹⁵,20); verifies the Corollary 3.3 formula (log₁₀ det(L′) = 4.354, 16.472); enumerates the classes of PG(3,3) with CP-SAT — CP-SAT enumeration gives 80 classes at x = 1, 1080 at x = 2 and none at x = 3, 4; for x = 5 the enumeration was stopped after 20 minutes (too slow in CP-SAT) and only a feasibility search was run (a witness of 65 = 5·13 lines) —; checks Corollary 3.6(a),(b) (n_P mod 4 constant; (n_P − x) mod 3 in ker Nᵀ) and the line criterion on the classes; checks the squared distance of a class (b/4 = 32.5).

**Lean development.** Lean 4.25.0 with Mathlib v4.25.0; repository commit `e81f6a2`, at which the battery ran (module `PDLattice`; 631 lines in the four statement files `Cube.lean` 167, `Frame.lean` 195, `Arith.lean` 149, `Bridge.lean` 120; the witness file `Sat.lean` 150 lines and the root `PDLattice.lean` 5 lines). The development has 41 theorem/lemma statements (10 in `Cube.lean`, 8 in `Frame.lean`, 7 in `Arith.lean`, 16 bridge lemmas in `Bridge.lean`) and 20 non-vacuity witness theorems in `Sat.lean` (the `*_sat` closed applications; they are not results of the paper); the gate requires 38 declarations — 35 of the 41 statements (the auxiliary lemmas `cube_term_ge`, `sq_eq_one_iff_binary`, `four_radius`, `cast_cube_sum`, `cube_dist_rat_eq_iff`, `star_zOf` are not in the required list) and the 3 bridge definitions. `gate.sh` passes with 38 required declarations on standard axioms only (sweep of 107 `PDLattice` constants standard); `tests/tamper.sh` rejects 6/6 planted statement defects; the audit counts 61 theorem/lemma declarations.

| check | result |
|---|---|
| `lake build PDLattice` | exit 0, modules `PDLattice`, `PDLattice.Cube`, `PDLattice.Frame`, `PDLattice.Arith`, `PDLattice.Bridge`, `PDLattice.Sat` |
| axioms | `propext`, `Classical.choice`, `Quot.sound` only; no `sorryAx` |
| `gate.sh` | PASS (38 declarations, standard axioms only) |
| `tests/tamper.sh` | 6/6 rejected, tree restored |
| conclusion mutations (layer 4) | 256 mutants: 240 rejected by error, 1 by heartbeat timeout (a timeout is not a refutation of the mutant), 15 SURVIVED, 0 unattributed: the three statement mutants (`cube_term_ge`: 2t−1 → 3t−1; `det_exponent_nonneg`: 2C → 3C; `coset_nearest`: b/4 → b/5 — all three mutated conclusions are still true statements) and twelve mutants of `*_sat` witness theorems whose mutated conclusions are the same statement after evaluation (`(0 : ℕ)^2` → `^3`, `{0}` → `{1}` on `Fin 1`, `satN 0` → `satN 1`, `0·1` → `0·2`); all benign; no mutants generated for four divisibility statements |
| contradiction probe (layer 5) | no contradictions: 0 contradictory, 39 probed ok, 22 without hypotheses |
| hypothesis ablation (layer 6) | 83 deletion tests: removing each of the 83 explicit hypotheses makes the existing proof fail (83 needed, 0 unused, 0 skipped, 0 timeout, bad controls 0) — a proof-deletion outcome, not a claim that a hypothesis is mathematically necessary; instance arguments such as `[Fintype P]` are not tested |
| linter (layer 7) | 0 warnings in 5 files |
| satisfiability (layer 8) | 61 theorem records: 50 SAT-CERTIFIED (19 with hypotheses, 11 hypothesis-free, 20 closed), 11 unresolved, 0 stmt-invalid; of the 41 statement records 30 are SAT-CERTIFIED (17 deterministic, 4 deterministic-pattern, 9 model-witness) and 11 unresolved in the step-2b search. `Sat.lean` supplies a closed non-vacuity witness (`*_sat`) for 20 of the 30 statements with hypotheses — the 11 unresolved in step 2b and the 9 certified there only by a model witness; the layer-8b link credits all 20 as SAT-BY-WITNESS (separate from SAT-CERTIFIED; 11 of them not certified by step 2b, 0 rejected). Layer 8 + 8b credit 41/41 statement records, 0 unresolved; the witness theorems are not results of the paper |
| bridge inventory (layer 9) | 11 notions (the 8 before and `satN`, `satW`, `satZ`), 1 flagged has-bridge, 10 flagged no-bridge by the heuristic (which does not see the explicit `Bridge.lean` bridges) |

**What the Lean development proves.** `Cube.lean` (`cube_dist_any` `Cube.lean:40`, `cube_dist_eq_iff_any` `Cube.lean:56`, `cube_dist_rat` `Cube.lean:89`, `cube_dist_rat_eq_iff` `Cube.lean:95`, `radius_shift` `Cube.lean:105`, `coset_nearest` `Cube.lean:127`): the cube bound with its equality test, the slice identity and their combination for the coset slice of Proposition 2.2. `Frame.lean`: the weight identities of Lemma 2.1 for an abstract table N (`sum_zOf` `Frame.lean:34`, `chi_eq` `Frame.lean:52`, `spread_sum` `Frame.lean:61`, `star_zOf` `Frame.lean:75`, `star_chi` `Frame.lean:84`), NNᵀ = q(q+1)I + J and Nz = q(q+1)w + (Σw)1 (`N_mul_NT` `Frame.lean:99`, `N_mulVec_zOf` `Frame.lean:126`) — the identity of Lemma 2.4 — and its divisibility step (`r_dvd_sum_of_orbits` `Frame.lean:179`). `Arith.lean`: the binomial C and its arithmetic (`C` `Arith.lean:31`, `C_pos`, `choose3_mul`, `inv_product`, `det_exponent_nonneg`), `residues_determine` (`Arith.lean:87`) for Remark 3.7, and `congruence_a_int`, `congruence_b_int` (`Arith.lean:133`, `Arith.lean:142`) for the two congruences of Corollary 3.6. `Bridge.lean` supplies the layer-10 bridges (`bridge_zOf` `Bridge.lean:23` and sixteen aliases).

**What is not proved in Lean.** No geometric realisation by PG(3,q) for a prime power q is formalised: P, L and the table N are variables whose counts are hypotheses, and the only inhabitants supplied are the trivial witness tables of `Sat.lean` (one point on one line, q = 0); the existence of the coset x1_{star(P₀)} + L′ and the lattice L′ are prose; the rank statements of Propositions 2.2–2.3 are prose; Lemma 2.4's collineation statement is prose (only its identity and divisibility step are Lean); Theorem 3.1(i) as a group isomorphism, Lemma 3.2's monomial count and projective Reed–Muller description, Theorem 3.5, the representation n_P − x = p(p+1)z_P + pa + (p+1)u_P, the converse of Remark 3.7 beyond `residues_determine`, Remarks 3.4 and 3.8, Lemma 4.2, all computations (Theorems 4.1–4.6, Tables 1–3), Section 5 and Section 6 are prose, cited or reproduced computation. The battery (layers 1–9) does not show that the formal statements mean what the prose says; the anchors, reviews and blind restatement narrow that gap and do not close it.

**Status of each numbered result.** *Lean* = a formal proof in the pinned tree; *reproduced computation* = re-run here and reproduced; *cited*; *prose* = paper proof, no Lean counterpart; *heuristic*.

| result | status |
|---|---|
| Lemma 2.1 | Lean (`sum_zOf`, `chi_eq`, `spread_sum`, `star_zOf`, `star_chi`); the kernel/rank sentences and the existence of spreads are prose |
| Proposition 2.2 | the bound b/4 and the two equality tests Lean (`cube_dist_*`, `radius_shift`, `coset_nearest`; x : ℕ; the p_x-inequality follows from the Lean pieces but is not a conjunct); the identification of the classes with the 0/1 vectors of the coset, and the existence of L′, are prose |
| Proposition 2.3 | prose |
| Lemma 2.4 | identity Lean (`N_mul_NT`, `N_mulVec_zOf`), divisibility step Lean (`r_dvd_sum_of_orbits`); the collineation statement is prose |
| Remark 2.5 | prose; the enumeration described is reproduced computation |
| Theorem 3.1 | (i) cited [12], own proof (prose); (ii) cited [12], own proof (prose), and the arithmetic is Lean (`choose3_mul`, `inv_product`) |
| Lemma 3.2 | cited [14, 26, 1], proof prose; the monomial count is not formalised (`C` is the binomial and its arithmetic is Lean) |
| Corollary 3.3 | prose; the exponent bound Lean (`det_exponent_nonneg`, which certifies only non-negativity); the formula is checked numerically in `checks/independent_check.py` for q = 2, 3 |
| Remark 3.4 | reproduced computation (Table 1) + [12] |
| Theorem 3.5 | prose |
| Corollary 3.6 | the congruences are cited [32, 23, 2], own proof (prose, via Theorem 3.5); their integer form from n_P − x = p(p+1)z_P + pa + (p+1)u_P is Lean (`congruence_a_int`, `congruence_b_int`); checked on the classes found for p = 3, 5 (`poly_check.py`) |
| Remark 3.7 | prose; `residues_determine` Lean |
| Remark 3.8 | reproduced computation for q = 4, 8, 9; expectation for general q |
| Theorem 4.1 | reproduced computation (`q3_all.py`, `summary.py`); classification cited [15] |
| Lemma 4.2 | prose (elementary enumeration); the fixed-point and fixed-line counts are computed from representatives (`clgeom.py`, echoed in the `cl_groups` logs) |
| Theorem 4.3 | reproduced computation; classification cited [24], [25] |
| Theorem 4.4 | reproduced computation; the list is [22]'s; stabiliser orders and numbers of sets own computation |
| Theorem 4.5 | reproduced computation; attributed pieces as in Section 4.5 |
| Theorem 4.6 | reproduced computation (`cl_singer.py`, `singer_cpsat.py`, `singer_torus.py`, `ba26d_check.py`) |
| Table 1 | reproduced computation (FLINT and prime-by-prime, `cl_det.py`, `cl_det_local.py`); independent SNF check (`independent_check.py`) for q = 2, 3, 4; for primes it is [12] |
| Table 2 | reproduced computation (`summary.py`) |
| Table 3, Section 5 | reproduced computation from the formula (`count_table.py`); heuristic |
| Section 6 | reproduced computation (`REPRO.md`) |

The label *reproduced computation* covers several kinds of evidence, distinguished in Sections 4 and 6: classifications already in [15, 24, 22]; new explicit witnesses and stabiliser orders computed by nauty on them; exhaustive negative or complete findings that depend on the floating-point enumeration (conditional on its accuracy); the cyclic-group lists of Theorem 4.6, checked exactly with CP-SAT; and the numerical evaluation of the heuristic count of Section 5, which is not a computation of the number of classes.

**Layers 10–15.** Layer 10: `Bridge.lean` (three definitions and sixteen restatement lemmas; aliases, not identifications with finite geometry). Layer 11: every Lean name and every `File.lean:NN` anchor in this paper exists at the pinned commit and points at a declaration line (`namecheck.py` exit 0; `STATEMENT_SHEET.md`). Layer 13: blind restatement of the formalised core from a prose extract by an independent model that wrote neither the Lean nor the paper, with a statement comparison with `sorry` (`LAYER13_BLIND.md`: 10 statements, no difference of content, encoding differences only). Layer 14: restatement audit `LAYER14.md`; layer 15: claim-by-claim table `LAYER15_CLAIMS.md` built from the signed gate. Layer 12: four concurrent full-remit reports on r1 and four on r2, from four model families, a confirmation on r3 (Astra 6.3), and one full report on r5 (Astra 6.3) after the layer-8 witnesses were added, applied in the present revision; the disposition of every finding is in `REVIEW_TRIAGE.md` and the reports in `reviews/`.

## 8. Prior art

The prior-art gate was run before the first Lean file: the claim sheet has 26 rows (one per numbered statement and computation record of this paper), the verdicts are in `GATE.md` and the search log in `SCOUT.md`; `check_gate.py` passes and the decision is REFRAME. For the lattice formulation, the enumeration and the count the searches were run on 2026-12-22 with arXiv, OpenAlex, Mathlib and general web search, and the earlier scout records for the companion papers [8] and [6] were reused. arXiv: 17 queries, among them `all:"Cameron-Liebler" AND all:"lattice"` (2 records, neither using a lattice), `AND all:"Smith normal form"` (0), `AND all:"closest vector"` (0), `AND all:"Fincke-Pohst"` (0), `all:"invariant factors" AND all:"incidence matrices"` (1: arXiv:math/0312506), `all:"Cameron-Liebler" AND all:"PG(3,"` (12 records); OpenAlex: 18 searches. Full texts read: Chandler–Sin–Xiang arXiv:math/0312506 (their Theorems 3.1 and 3.3 give the p-adic invariant factors of the point–subspace incidence matrix for all n, r and all prime powers q; for r = 2 this contains Theorem 3.1(ii) and, specialised, the structure behind Remark 3.8), Gavrilyuk–Matkin arXiv:1803.10442 (Theorem 1.1: up to polarity and complement the non-trivial classes of PG(3,5) are G, R, R⁺, D, P; stabiliser orders are not stated there), Gavrilyuk–Mogilnykh arXiv:1205.2351 (the classification of PG(n,4), in the abstract and introduction), Wassermann arXiv:2508.08702 (lattice enumeration for the market split problem), Ihringer arXiv:2411.16288 (the survey: no lattice enumeration, no Smith normal form, no closest-vector formulation). Mathlib at its pinned commit (`0df444a360`, Lean 4.25.0): no file matches `cameron-liebler`, `Fincke`; "Smith normal form" only in generic free-module files. The author's own notes [2]–[7] are cited as the draft quotes them. We found the integer-programming and pattern methods of [24, 22], the orbit method of [33], the complete orbit model and the forms of degree p−1 in [2], the collineation theorems of [6], and the Smith normal forms of [34, 12]. We did not find the closest-vector formulation of Proposition 2.2, the converse in Theorem 3.5, the stabiliser orders for q = 5, the completeness statements of Theorem 4.6, or the second class with x = 144 for q = 17. "Not found" is all that such a search can say. We did not read [15], [25] or [34] in full, and Rodgers' thesis [33] was not consulted; Remark 3.8 and the relation of Table 1 to [12] are therefore not checked in detail, and Theorem 3.5 may well be implicit in [34].

| earlier work | what it covers | overlap with this paper |
|---|---|---|
| Cameron–Liebler [10]; Penttila [32] | definition of the classes; n_P properties; spreads | the definition and the spread identity are cited; the lattice criterion is not there |
| Sin [34]; Chandler–Sin–Xiang [12] | Smith normal forms of the incidence matrices of points and subspaces, for prime fields and for all q | Theorem 3.1(i)–(ii) and the invariant-factor data behind Table 1 and Remark 3.8 are theirs; the paper says so and gives its own proofs; nothing of the lattice L′ or the coset is in [12] as read |
| Delsarte–Goethals–MacWilliams [14]; Assmus–Key [1]; Hamada [26] | projective generalised Reed–Muller code; p-rank of incidence matrices | Lemma 3.2 is this classical theorem; cited |
| Drudge [15]; Govaerts–Penttila [25]; Gavrilyuk–Mogilnykh [24]; Gavrilyuk–Matkin [22] | classifications of the classes of PG(3,3), PG(3,4), PG(3,5) | Theorems 4.1, 4.3, 4.4 restate these lists (with a collineation hypothesis in 4.3 and 4.4; [24] and [22] have no symmetry hypothesis); the stabiliser orders and the numbers of sets are not in the sources read for q = 5 (and [25] was not read for q = 4) |
| Bruen–Drudge [9]; De Beule–Demeyer–Metsch–Rodgers [13]; Feng–Momihara–Xiang [17]; Feng–Momihara–Rodgers–Xiang–Zou [18]; Cossidente–Pavese [11]; Rodgers [33]; the author's [5] | the known families of classes | Theorems 4.5 and 4.6 give classes with parameters and point-count distributions matching these families (established identifications as in Sections 4.5–4.6: x = 41 with [9], x = 40 with [13, 17], X₂₇ with [18], four-fold kinds up to equivalence with [5], q = 11 by the Bruen–Drudge type point counts only); the completeness of the H_q lists and the second x = 144 class are not in the sources read |
| Wassermann [35]; Fincke–Pohst [19]; fplll [21] | lattice enumeration for 0/1 systems and the closest-vector method | the method of Section 2 is this standard method; its application to the coset x1_{star(P₀)} + L′ is what Proposition 2.2 states |
| Gavrilyuk–Metsch [23]; [32] | modular equality; n_P identities | Corollary 3.6's statements are known; Theorem 3.5 gives the converse |
| Ihringer [27]; [22] | survey; PG(3,8) open list | the open parameters 21, 24 (q = 7) and 22, 25, 31 (q = 8) are quoted |

**What is new in this paper.** Written as a statement about the sources read (not a priority claim). The ingredients are standard: the definition and the spread identity are [10, 32], the invariant factors are [34, 12], the projective Reed–Muller description is [14, 26, 1], the congruences are [32, 23, 2], the q = 3, 4, 5 lists are [15, 24, 22], and the enumeration is the known closest-vector method [19, 35, 21]. The gate leaves `NONE-FOUND`, subject to the gaps below, for: the lattice formulation of the coset and of the nearest-centre bound (Proposition 2.2; an application of the established closest-vector method [19, 35, 21] to the coset, not a new closest-vector principle; the cube bound and the orbit model are [2], [35]); the converse of the congruences (Remark 3.7); Lemma 4.2 (an elementary enumeration); and the Gaussian comparison of Section 5. It leaves `EXISTS-PARTIAL` for: the explicit lattice form of Proposition 2.3 (the orbit model is [2, Section 2.2]); the divisibility step of Lemma 2.4 (a reformulation of congruence facts of [2], [6]); the closed form of Corollary 3.3; Theorem 3.5 (possibly implicit in [34]); Remark 3.8 (a specialisation of [12]); the numbers of sets and the stabiliser orders 1920, 600 of Theorem 4.4 and the orders of Theorem 4.5; and the complete H_q-invariant lists of Theorem 4.6 for q ≤ 19, including the second q = 17, x = 144 class (distinct from the classes of [5] by its point counts; not found in the sources read, and no novelty is claimed for it). No first-ness is claimed beyond these searches.

**Coverage limits.** Sin [34], Drudge [15] and Govaerts–Penttila [25] were not read in full; Rodgers' thesis was not consulted ([33] is his 2013 article); [12] was read as the arXiv version (math/0312506); the author's notes [2]–[7] were taken as the draft quotes them; no zbMATH/Scopus, no GitHub code search; the arXiv queries are title/abstract-level; OpenAlex first pages only; three general web searches returned the standard literature only. The Lean query was Mathlib only (for the elementary arithmetic formalised here this is the relevant library).

## 9. Limits

The general statements of Sections 2 and 3 are ordinary proofs, short, and have not been read by a human referee before this verification (the independent reviews of Section 7 are model reviews, not human referees). The Lean development is an arithmetic core only: no incidence structure, spread or lattice is constructed; the existence of the coset x1_{star(P₀)} + L′, the rank statements and Theorem 3.5 are prose; the congruences of Corollary 3.6 are formalised only as the integer arithmetic that follows from the shape n_P − x = p(p+1)z_P + pa + (p+1)u_P (the existence of that representation is Theorem 3.5, prose); the monomial count of Lemma 3.2 is not formalised; the Lean statements are about an abstract table N with its counts as hypotheses, and no geometric realisation by PG(3,q) is formalised (the witnesses of `Sat.lean` inhabit the hypotheses at one point on one line, q = 0). The battery (layers 1–9) does not show that the formal statements mean what the prose says; the bridges, anchors, reviews and blind restatement narrow that gap and do not close it.

The lists of Section 4 rest on an enumeration with floating-point Gram–Schmidt coefficients (fplll): they are exhaustive if that computation is accurate. The exact checks on every returned vector (0/1, the equations, the line criterion) verify each class found but cannot detect an omission, and repeating the enumeration is not an independent check; there is no formal completeness certificate, so the negative and exhaustive conclusions of Theorems 4.1, 4.3–4.5 that rest on the enumeration are conditional on its accuracy. The agreement with [15, 24, 22] for q = 3, 4, 5 is the main evidence. For Theorem 4.6 the lists agree in all 702 cases with an exact CP-SAT count, so there the completeness does not rest on floating-point arithmetic. The orders of the stabilisers and the numbers of sets are nauty computations of the supplement, re-run in the fresh copy (Section 7).

The counts of Section 5 are heuristic (the Gaussian heuristic), used only for orders of magnitude; they ignore symmetry, congruence obstructions and special structure; the count is below 1 for every prime q ≥ 11 (and for q = 4, 8, 9) and is too large for the nontrivial classes with complete lists, and no conclusion is drawn about any open parameter. Statements resting on the author's earlier notes [2]–[7] are cited as such. The second x = 144 class of q = 17 is stated as found in the lists, with no claim about the literature (Rodgers' thesis was not consulted); the equivalence of the q = 11 classes under PGL(4,11) was not computed. Nothing is claimed about a family for general q beyond the families the sources already give.

### 9.1 Questions

1. The parameters 21 and 24 for q = 7. A class is determined by a form of degree 6 in four variables over F₇ and a residue modulo 8 (Remark 3.7; for x = 21, 24 the ambiguous point values with n_P ≤ 1 or n_P ≥ 56 are excluded by the modular equality (x choose 2) + n_P(n_P − x) ≡ 0 (mod 8) of [23], which excludes residues 0 and 1); in [2] this is used for one involution, and in [3] the linear relaxation is reported feasible for both parameters. Can the description by forms be turned into a search for classes with trivial stabiliser?
2. What is the analogue of Theorem 3.5 for prime powers, in terms of [12]?
3. The classes of PG(3,7) with x = 25 fixed by an element of order 5: the enumeration (rank 79) is estimated at 10^{11.3} nodes, a few hours.
4. The involutions for q = 5 (Theorem 4.4).
5. Is the second class with x = 144 in PG(3,17) known, and does it belong to a family (the next cases with q ≡ 5 (mod 12) are q = 29, 41)? Apart from it, is the list of Theorem 4.6 for general q exactly (q+1)²/3 for q ≡ 2 (mod 3) and (q²−1)/2 for q ≡ 1 (mod 4)?

## 10. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts, to run the prior-art searches, the numerical checks and the verification battery, and to draft this paper. The research idea, the choice of problem and the direction of the work were the author's, and the assistant worked under the author's direction throughout. The author reviewed the paper, checked each numbered statement against its informal counterpart by hand, and takes responsibility for all content. Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean formalisation, the paper says so in its verification section.

## References

* [1] E. F. Assmus, Jr., J. D. Key, *Designs and Their Codes*, Cambridge Tracts in Mathematics 103, Cambridge University Press, 1992.
* [2] J. Bald, *Cameron–Liebler line classes in PG(3,7) at x = 18, 21, 24*, Zenodo, 2026, doi:10.5281/zenodo.24810797.
* [3] J. Bald, *Cameron–Liebler line classes in PG(3,7): there is no class with parameter 18*, Zenodo, 2026, doi:10.5281/zenodo.25297490.
* [4] J. Bald, *Cameron–Liebler line classes of PG(n,7) and PG(n,8): exact certificates and a Lean 4 arithmetic core*, Zenodo, 2026, doi:10.5281/zenodo.25093408.
* [5] J. Bald, *Cameron–Liebler line classes with parameter (q²−1)/2 for every q ≡ 1 (mod 4), and affine two-intersection sets in AG(2,p^{2e})*, Zenodo, 2026, doi:10.5281/zenodo.24793067.
* [6] J. Bald, *Collineations of Cameron–Liebler line classes of PG(3,q), with a Lean 4 arithmetic core*, Zenodo, 2026, doi:10.5281/zenodo.25496741.
* [7] J. Bald, *Collineations of affine Cameron–Liebler line classes, with a Lean 4 arithmetic core*, Zenodo, 2026, doi:10.5281/zenodo.25464396.
* [8] J. Bald, *A lattice criterion for m-ovoids of W(3,q): complete lists for q = 13 and q = 17 under a cyclic group, and a heuristic count*, manuscript, December 2026.
* [9] A. A. Bruen, K. Drudge, *The construction of Cameron–Liebler line classes in PG(3,q)*, Finite Fields Appl. 5 (1999) 35–45.
* [10] P. J. Cameron, R. A. Liebler, *Tactical decompositions and orbits of projective groups*, Linear Algebra Appl. 46 (1982) 91–102.
* [11] A. Cossidente, F. Pavese, *Cameron–Liebler line classes of PG(3,q) admitting PGL(2,q)*, arXiv:1807.09118.
* [12] D. B. Chandler, P. Sin, Q. Xiang, *The invariant factors of the incidence matrices of points and subspaces in PG(n,q) and AG(n,q)*, Trans. Amer. Math. Soc. 358 (2006) 4935–4957; arXiv:math/0312506.
* [13] J. De Beule, J. Demeyer, K. Metsch, M. Rodgers, *A new family of tight sets in Q⁺(5,q)*, arXiv:1409.5634.
* [14] P. Delsarte, J. M. Goethals, F. J. MacWilliams, *On generalized Reed–Muller codes and their relatives*, Information and Control 16 (1970) 403–442.
* [15] K. Drudge, *Extremal sets in projective and polar spaces*, Ph.D. thesis, University of Western Ontario, 1998.
* [16] K. Drudge, *On a conjecture of Cameron and Liebler*, European J. Combin. 20 (1999) 263–269.
* [17] T. Feng, K. Momihara, Q. Xiang, *Cameron–Liebler line classes with parameter x = (q²−1)/2*, J. Combin. Theory Ser. A 133 (2015) 307–338.
* [18] T. Feng, K. Momihara, M. Rodgers, Q. Xiang, H. Zou, *Cameron–Liebler line classes with parameter x = (q+1)²/3*, Adv. Math. 385 (2021) 107780; arXiv:2006.14206.
* [19] U. Fincke, M. Pohst, *Improved methods for calculating vectors of short length in a lattice, including a complexity analysis*, Math. Comp. 44 (1985) 463–471.
* [20] The FLINT team, *FLINT: Fast Library for Number Theory*, https://flintlib.org; used through python-flint.
* [21] The FPLLL development team, *fplll, a lattice reduction library*, https://github.com/fplll/fplll; used through fpylll.
* [22] A. L. Gavrilyuk, I. Matkin, *Cameron–Liebler line classes in PG(3,5)*, J. Combin. Des. 26 (2018) 563–580; arXiv:1803.10442.
* [23] A. L. Gavrilyuk, K. Metsch, *A modular equality for Cameron–Liebler line classes*, J. Combin. Theory Ser. A 127 (2014) 224–242.
* [24] A. L. Gavrilyuk, I. Yu. Mogilnykh, *Cameron–Liebler line classes in PG(n,4)*, Des. Codes Cryptogr. 73 (2014) 969–982; arXiv:1205.2351.
* [25] P. Govaerts, T. Penttila, *Cameron–Liebler line classes in PG(3,4)*, Bull. Belg. Math. Soc. Simon Stevin 12 (2005) 793–804.
* [26] N. Hamada, *The rank of the incidence matrix of points and d-flats in finite geometries*, J. Sci. Hiroshima Univ. Ser. A-I 32 (1968) 381–396.
* [27] F. Ihringer, *A survey of Cameron–Liebler sets and low degree Boolean functions in Grassmann graphs*, arXiv:2411.16288; doi:10.1007/978-3-032-18810-6_11.
* [28] B. D. McKay, A. Piperno, *Practical graph isomorphism, II*, J. Symbolic Comput. 60 (2014) 94–112; used through pynauty.
* [29] K. Metsch, *The non-existence of Cameron–Liebler line classes with parameter 2 < x ≤ q*, Bull. London Math. Soc. 42 (2010) 991–996.
* [30] K. Metsch, *An improved bound on the existence of Cameron–Liebler line classes*, J. Combin. Theory Ser. A 121 (2014) 89–93.
* [31] L. Perron, F. Didier, *CP-SAT*, Google OR-Tools, https://developers.google.com/optimization/cp/cp_solver.
* [32] T. Penttila, *Cameron–Liebler line classes in PG(3,q)*, Geom. Dedicata 37 (1991) 245–252.
* [33] M. Rodgers, *Cameron–Liebler line classes*, Des. Codes Cryptogr. 68 (2013) 33–37.
* [34] P. Sin, *The elementary divisors of the incidence matrices of points and linear subspaces in Pⁿ(F_p)*, J. Algebra 232 (2000) 76–85.
* [35] A. Wassermann, *Solving the market split problem with lattice enumeration*, arXiv:2508.08702, 2025.
