# LAYER 13 — blind re-formalisation (writer: gemini-4-argon)

The writer read only `layer13/blind_extract.txt` (a ten-item prose extract of the formalised core,
written from the Lean definitions without any Lean identifier, paper citation or code), and produced
a single Lean file restating the items as `blind_1` … `blind_10` with `:= by sorry`
(`layer13/BLIND_RESTATEMENT_ARGON.raw.md`, 4,856 chars, 30 s; timings in `layer13/argon_times.txt`).
The code block was extracted to `records/PaperDBlind.lean` (107 lines) and type-checked: 10
`declaration uses 'sorry'` warnings, 0 errors. The writer had not written the Lean, the paper or any
review of them before this run.

## Pairing (by inspection)

| blind | Lean declaration(s) | comparison |
|---|---|---|
| blind_1 | `cube_dist_any` (`Cube.lean:40`) | identical: `Σ (2z_i − 1)² ≥ b` on `Fin b → ℤ` |
| blind_2 | `cube_dist_eq_iff_any` (`Cube.lean:56`) | identical equality iff every coordinate 0 or 1 |
| blind_3 | `radius_shift` (`Cube.lean:105`) | identical: the slice identity on `Σ z_i = b p` in ℚ |
| blind_4 | `coset_nearest` (`Cube.lean:127`) | identical three-part conjunction for b = (q²+1)(q²+q+1), p_x = x/(q²+1), hypothesis `Σ z_i = x(q²+q+1)` (the blind statement writes the hypothesis in ℤ, the Lean one on the cast to ℚ — equivalent, the cast is injective) |
| blind_5 | `sum_zOf` (`Frame.lean:34`), `chi_eq` (`Frame.lean:52`), `spread_sum` (`Frame.lean:61`) | identical three clauses; the blind statement adds the hypothesis that N has 0/1 values, which the Lean theorems do not need (a harmless stronger hypothesis) |
| blind_6 | `N_mul_NT` (`Frame.lean:99`), `N_mulVec_zOf` (`Frame.lean:126`) | identical two clauses; the blind statement packages N as `Matrix P L ℤ` with the 0/1 hypothesis; the Lean statement uses `N : P → L → ℕ` and `incMatrix`; same content after casting |
| blind_7 | `r_dvd_sum_of_orbits` (`Frame.lean:179`) | identical: `r ∣ Σ u` for u constant on fibres of size r |
| blind_8 | `C_pos` (`Arith.lean:34`), `choose3_mul` (`Arith.lean:39`), `inv_product` (`Arith.lean:68`), `det_exponent_nonneg` (`Arith.lean:77`) | identical four clauses with the same `C(p) = C(p+2,3)` and `v(p) = p³+p²+p+1` |
| blind_9 | `residues_determine` (`Arith.lean:87`) | identical |
| blind_10 | `congruence_a_int` (`Arith.lean:133`), `congruence_b_int` (`Arith.lean:142`) | identical two divisibilities from the same equation |

## Recorded differences

No difference of mathematical content was found. Encoding differences only: (i) the blind writer
types the incidence table as `P → L → ℤ` (or `Matrix P L ℤ`) with an explicit 0/1 hypothesis where
the Lean uses `P → L → ℕ`; (ii) the blind writer writes item 4's hypothesis on the integer sum where
the Lean states it on the rational sum; (iii) the blind writer adds the 0/1 hypothesis to item 5,
which the Lean `sum_zOf`/`chi_eq`/`spread_sum` do not need. The pairing was made by inspection from
the paper's list of formalised statements; it is not a machine-checked equivalence proof (as for the
companion papers A–C).

The layer-13 record is not the end of the ladder: `LAYER14.md` (restatement audit) and
`LAYER15_CLAIMS.md` (claim by claim against the signed gate) follow, before the hand-back.
