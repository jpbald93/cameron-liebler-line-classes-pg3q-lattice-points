# NUMBERS — where each number of Paper D comes from

| number | value | source / command |
|---|---|---|
| v, b of PG(3,q) | v = q³+q²+q+1, b = (q²+1)(q²+q+1) | definitions; `checks/independent_check.py` (q = 2, 3, 4), `clgeom.py` |
| Table 1: invariant factors / valuations of N | q = 2: 1¹¹,2³,6; q = 3: 1³⁰,3⁹,12; q = 4: 1⁶¹,2⁸,4¹⁵,20; q = 5: 1¹²¹,5³⁴,30; q = 7: 1³¹⁶,7⁸³,56; q = 8: 2-adic 0⁴⁰¹,1⁷²,2⁴⁸,3⁶⁴; q = 9: 3-adic 0⁵⁹⁰,1¹³⁰,2¹⁰⁰; q = 11: 1¹¹⁷⁸,11²⁸⁵,132 | `cl_det.py`, `cl_det_local.py`, `local_snf.py`; `snf_check.py 2 3 5 7`; `checks/independent_check.py` (FLINT SNF for q = 2, 3, 4) |
| Table 1: log₁₀ det(L′) | 4.354, 16.472, 42.868, 90.331, 278.173, 434.400, 643.269, 1253.865 | `count_table.py` (`log10_det`), `checks/independent_check.py` (Cor. 3.3 formula, q = 2, 3) |
| Table 1: |A₀| | 2⁴⁰, 2³⁶⁰, 3³³⁰ (q = 4, 8, 9); = q^{C(q+2,3)} | `cl_det_local_q*.json`, `checks_D.py` |
| Remark 3.8 | |A₀| = 2⁴⁰ = 4²⁰, 2³⁶⁰ = 8¹²⁰, 3³³⁰ = 9¹⁶⁵ | `cl_det_local_q*.json`, `checks_D.py`, `snf_check.py` |
| Theorem 4.1: counts | 80, 1080, 0, 0, 33696 sets; two orbits of length 16848; stabiliser 720; |PGL(4,3)| = 12 130 560 | `q3_all.py`, `summary.py`, `checks_D.py`; independent CP-SAT enumeration in `checks/independent_check.py` |
| Theorem 4.1: n_P distribution of the x = 5 class | n_P ∈ {3,7,11}, multiplicities 15, 15, 10; n_P − 5 ≡ 2Q(P) mod 3 | `q3_all.json`, `bd_check.py` |
| Lemma 4.2 | eleven types for PΓL(4,4) and PGL(4,5) with the listed (fp, fl) | `cl_groups.py`, `clgeom.py elements_of_prime_order`, logs `cl_groups_q4*.log`, `cl_groups_q5*.log` |
| Theorem 4.3 | x = 7, stabiliser 2160, 913 920 sets, five stabiliser types listed, no other | `cl_groups.py 4 17,7,5`, `cl_groups.py 4 3,2`, `cl_frob4.py`, `summary.py` |
| Theorem 4.4: nine classes | x = 10: 2 dual, stab 1920; x = 12: 1, stab 93; x = 13: 6 in three pairs, stab 15600, 600, 93 | `cl_groups.py 5 31,13`, `5 5,3`, `5 2 10.3`, `summary.py`, `checks_D.py` |
| Theorem 4.4: numbers of sets | 30 225 000; 312 000 000; 3 720 000 + 96 720 000 + 624 000 000 = 724 440 000 | `summary.py` (families table) |
| Theorem 4.4: types fixing the nine | all nine fixed by order-3 (6,2): 960, 1920, 4560; none by (0,26), (6,31), (31,56) | `cl_groups_q5.json`, `checks_D.py` |
| Theorem 4.4: x = 12 and x = 13 details | one point P and one plane π without lines; unions = the two x = 13, stab 93; stab 15600: n_P ∈ {10,16,28} mult. 65, 65, 26, n_P − 13 ≡ 3Q(P)² mod 5 | `summary.json point_plane`, `bd_check.py` |
| Theorem 4.4: involution rows | fixed-point-free involution: d = 2, x = 4, 6, 8 complete and empty, 10, 12 not enumerated | `cl_groups_q5.json`, `checks_D.py` |
| Theorem 4.5(i) | order 19 complete to x = 25, none; order 5: d = 5, x = 5, 10, 15 none, 20, 25 not enumerated | `cl_groups_q7.json`, `checks_D.py` |
| Theorem 4.5(ii) | order 73: 27 (7), 28 (14), 29 (7), four classes, stabiliser 657; order 13: d = 13, none | `cl_groups_q8.json`, `summary.py`, `checks_D.py` |
| Theorem 4.5(iii) | order 41: x = 41, 40 invariant classes, two classes stab 1 062 720; order 13: complete 3–41, 40 (4), 41 (8), stabiliser 1092 | `cl_groups_q9.json`, `summary.py`, `q9_order41.py`, `checks_D.py` |
| Theorem 4.5(iv) | order 61: d = 61, 48 classes at x = 61; distributions {55,67,127} and {6,66,78}, 24 each | `cl_cheap_q11_r61.json`, `checks_D.py` |
| Theorem 4.6 table | q = 5: 12 (4); 8: 27 (7); 9: 40 (4); 11: 48 (10); 13: 84 (4); 17: 108 (16), 144 (16 + 4); empty rows q = 3, 4, 7, 16, 19 | `cl_singer_q*.json`, `checks_D.py`; `singer_cpsat.log` (702 cases agree) |
| Theorem 4.6: q = 17, x = 144 | 16 of the eight-value kind, 4 of the five-value kind; orbits 16, 4 of the centraliser | `cl_singer_q17.json`, `singer_torus.log`, `checks_D.py` |
| Theorem 4.6: pivot class point counts | {6,12,18,24}, {30,60}, {56,84,98,126}, {108,126,180,198} | `ba26d_check.log`, `checks_D.py` |
| Table 2 | 27 rows (types, orbits, rank, d_H, enumerated, found) | `summary.py` (`types`), `checks_D.py` |
| Table 3 | the 28 log₁₀ P(q,x) values and the class counts | `count_table.json` (`count`), `checks_D.py` |
| log₁₀ |PΓL(4,q)| | 7.08, 9.30, 10.46, 12.67, 14.02, 14.61, 15.62 | `count_table.py` (`log10_group`), `checks_D.py` |
| asymptotic | √(πe/2) q^{−1/3} ≈ 2.066 q^{−1/3}; q = 101: 0.448 vs 0.444 | `count_table.log` (values for q = 7, 11, 101, 1009) |
| primes with max_x P ≥ 1 | q = 2, 3, 5, 7 (for primes < 400) | `count_table.log` (`primes_with_count_at_least_1`) |
| "too large by 10^{0.4} to 10^{4.0}", "below 10^{−30} for q = 11" | Table 3 rows q = 3, 5; q = 11 x = 48, 61 | `count_table.json`, `checks_D.py` |
| x = 12 / 13, stab 93 in PG(3,5): n_P sets {0,6,12,18,24} and {7,13,19,25,31} | | `poly_check.log`, `summary.json` |
| running times | 24 s; ~1 min; ~2 min; 22 s; ~1 min; 10 min; 6 min; ~1 min for q = 19 (4 GB) | `cl_groups_q*.log`, `q3_all.log`, `cl_singer_q19.log`; README |
| Lean | 631 lines in four statement files (Cube 167, Frame 195, Arith 149, Bridge 120) + Sat.lean 150 (20 witness theorems) + root 5; 61 theorem/lemma declarations (41 statements + 20 witnesses); 38 required gate declarations; sweep of 107 constants; battery numbers (256 mutants, 15 benign survivors, 83/83 ablation, layer 8: 50 SAT-CERTIFIED + 20 SAT-BY-WITNESS = 41/41 statement records) | `lean/`, `VERIFICATION.md`, `records/battery/` |
