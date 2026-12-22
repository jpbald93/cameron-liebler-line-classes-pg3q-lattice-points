# REPRO — Paper D supplement reproduction

Supplement: `cameron-liebler-paper-D-supplement.zip`, sha256 `faf7214c12b6207c8ddd30df2f1243d4d5fc1867359f05c50d89fba09a397903`
(87 entries, 86 lines in its `SHA256SUMS`, 86/86 OK on a fresh unpack). Manuscript PDF sha256
`05d94f92934f0e7b8dc15055e8c221341c15a5acdbd322ffb2a57a4138ba11bb` (both in
`incoming/INCOMING_SHA256SUMS.txt`).

A fresh copy was unpacked (`work/supp_fresh/`), and a second copy (`work/supp_run/`) had all result
JSONs and logs removed and the supplement's scripts re-run from scratch with python 3.12 and
fpylll 0.6 / python-flint 0.8 / pynauty 2.8.8.1 / numpy / ortools 9.15 (the suite was split into
three shell chains; see `records/repro/run_*.sh` and the logs in `records/repro/`).

## Shipped copy: its own checks

`python3 checks_D.py` on the shipped results: **57 PASS, 0 FAIL, ALL CHECKS PASSED** (the 57
checks include Theorems 4.1, 4.3–4.6 numbers, Table 1–3 values, CP-SAT count, stabilisers, log₁₀ |PΓL|).

## Fresh runs, compared with the shipped results

| script | fresh result | agreement with the shipped files |
|---|---|---|
| `q3_all.py` | x = 5: 33696 sets, two orbits of 16848, stabiliser 720 | `q3_all.json` equal ignoring `cert` |
| `cl_groups.py 4 17,7,5` and `4 3,2` | 10 types (order 17, 7, 5×3, 3×3, 2×2) | all statuses, solutions and class data equal |
| `cl_frob4.py` | Baer involution (15,35): x = 7, 1680 solutions | `cl_frob4.json` equal |
| `cl_det.py 3 5 7`, `cl_det_local.py 4 8 9` | Table 1 invariant factors (FLINT; prime by prime for q = 4, 8, 9; log₁₀ det(L′) 42.868, 434.400, 643.269) | `cl_det_q3/5/7.log`, `cl_det_local_q4/8/9.log`; values equal Table 1 |
| `cl_groups.py 5 31,13`, `5 5,3`, `5 2 10.3` | 9 types; involution (0,26): x = 4,6,8 complete and empty, 10, 12 not enumerated | all equal (`2:0,26` matched; the 12- and 32-fixed-point involutions were not run, as in the shipped data) |
| `cl_groups.py 7 19,5 10.5` | order 19: complete 3–25, none; order 5 (rank 79): 5,10,15 none, 20,25 not enumerated | equal |
| `cl_groups.py 8 73,13 10.3` | 27 (7), 28 (14), 29 (7); order 13: none | equal |
| `cl_groups.py 9 41,13 10.3` | order 41: 40 classes, two classes stab 1 062 720; order 13: 40 (4), 41 (8), stab 1092 | equal |
| `cl_cheap.py 11 61` | 48 classes, two distributions | equal |
| `q9_order41.py` | distributions of n_P for q = 9, order 41 | equal |
| `cl_singer.py q` for q = 3, 4, 5, 7, 8, 9, 11, 13, 16, 17, 19 | ranks q (q+2 when q ≡ 1 mod 3), base classes 12(4), 27(7), 40(4), 48(10), 84(4), 108(16), 144(16+4), none for 3, 4, 7, 16, 19 | `cl_singer_q*.json` equal (ignoring the generator matrix and log₁₀_pred) |
| `singer_cpsat.py q all` | 11 PASS lines, no MISMATCH (702 cases) | equal solutions |
| `singer_torus.py` | orbits of the centraliser; q = 17, x = 144: orbits [4, 16] | log equal where printed |
| `ba26d_check.py` | PASS: four-fold kind matches the point counts of Theorem D for q = 5, 9, 13, 17 | PASS |
| `poly_check.py` | PASS (p = 3, 5, 7; Cor 3.6 on all p = 3, 5 classes) | PASS |
| `bd_check.py` | PASS (quadratic-form statements) | PASS |
| `count_table.py` | log₁₀ det, log₁₀ |PΓL|, the 28 P(q,x) values, asymptotics | `count_table.json` equal |
| `snf_check.py 2 3 5 7` | PASS (q = 7 in 333 s; plane identity; monomial count; det formula) | PASS |
| `summary.py` | Table 2, families, unions, duals, complements | `summary.json` equal ignoring `cert` |
| `checks_D.py` on the fresh results | **57 PASS, 0 FAIL, ALL CHECKS PASSED** | — |

Running times on the fresh machine (2 cores): `cl_groups 9` 1354 s for order 41 (shipped log 622 s),
`cl_groups 7` about 13 min, `snf_check 7` 333 s, `cl_det 7` (FLINT SNF 400×2850) about 10 min;
the other runs seconds to minutes. The fresh copy differs from the shipped one only in logs and
timings (no result differs).

## Independent re-implementation (`checks/independent_check.py`, no supplement import)

Independent re-implementation (`checks/independent_check.py`; no supplement import): builds PG(3,q) for q = 2, 3, 4; the incidence counts and NNᵀ = q(q+1)I + J hold; FLINT's Smith normal form reproduces Table 1 for q = 2, 3, 4 and the Corollary 3.3 formula (log₁₀ det(L′) = 4.354, 16.472); CP-SAT enumerates the PG(3,3) classes: 80 at x = 1, 1080 at x = 2, none at x = 3, 4; for x = 5 the CP-SAT enumeration was too slow (stopped after 20 min) and only a feasibility search was made (a witness of 65 = 5·13 lines); on the x = 1 classes and the x = 5 witness the two congruences of Corollary 3.6 and the line criterion hold (0 failures); the squared distance of a class is b/4 = 32.5. Result: INDEPENDENT CHECK: ALL OK (`checks/independent_check.log`).

## Not re-run

The shipped logs for `estimate.py` (node estimates are recomputed inside `cl_groups`/`cl_cheap`),
`local_snf.py` standalone (its `local_valuations` is used by `cl_det_local.py`, which was re-run),
`ba26d_check.py`'s reading of the Zenodo record (it reads the stored distributions), `singer_cpsat.py`
solutions for every q (the numbers agree, so the whole list was re-checked), and the paper build
(`mkpaper.py`; the paper was rebuilt from the house format instead). The 12- and 32-fixed-point
involutions for q = 5 and x = 20, 25 for q = 7 order 5 are outside the supplementary push, as the
supplement says.
