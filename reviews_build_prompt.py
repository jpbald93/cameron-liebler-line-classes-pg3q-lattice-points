#!/usr/bin/env python3
"""Build the frozen full-remit review prompt for Paper D."""
from pathlib import Path
import sys
root = Path('/home/work/.genteam/agents/agent_r7dvtqfv8ctz/AFM/PaperD_lattice')
paper = (root / 'PAPER.md').read_text()
verif = (root / 'VERIFICATION.md').read_text() if (root / 'VERIFICATION.md').exists() else ''
sheet = (root / 'STATEMENT_SHEET.md').read_text()
lean = ''
for f in ('lean/PDLattice/Cube.lean', 'lean/PDLattice/Frame.lean', 'lean/PDLattice/Arith.lean',
          'lean/PDLattice/Bridge.lean', 'lean/PDLattice/Sat.lean', 'lean/PDLattice.lean'):
    lean += f'\n\n--- {f} ---\n' + (root / f).read_text()
intro = ("You are reviewing a mathematics paper for a strict, careful referee report. "
         "Read everything below and then write the report only (no preamble).\n\n"
         "This is a full review of the current revision of the paper: the whole text below is the "
         "revision under review.\n\n"
         "THE PAPER (Markdown, house format):\n\n")
what = ("\n\nVERIFICATION RECORD (verbatim):\n\n" + verif +
        "\n\nSTATEMENT SHEET (paper <-> Lean correspondence):\n\n" + sheet +
        "\n\nLEAN SOURCES (pinned commit; read the statements and check what is actually claimed):\n\n" + lean + """

YOUR REMIT — check all of it, and report findings:

(A) Mathematics. Is every numbered statement TRUE as stated, with its hypotheses? Attack the proofs of
Lemma 2.1, Proposition 2.2, Proposition 2.3, Lemma 2.4, Remark 2.5, Theorem 3.1, Lemma 3.2, Corollary
3.3, Remark 3.4, Theorem 3.5, Corollary 3.6, Remark 3.7, Remark 3.8, Lemma 4.2, Theorems 4.1, 4.3,
4.4, 4.5, 4.6, the tables 1–3 and the statements of Sections 5 and 6. Look for missing hypotheses
(q prime power or prime where needed, p prime, q odd), wrong quantifiers, edge cases (q = 2, p = 2, q = 4),
sign slips, unsupported steps, and numbers in the tables or prose that do not match the formulas (check
for instance det(L')² = (q²+1) q^{v−1−2C} (q+1)^{v−2} in Corollary 3.3, the invariant factors of
Theorem 3.1(ii), the sizes of the stabilisers and numbers of sets in Theorems 4.3–4.5, the Table 1
entries, the Table 2 counts and Table 3 values). Check the proof of Lemma 3.2 (the sum over a line, the
projective Reed–Muller basis and the count of monomials), of Theorem 3.5 (orders) and of Corollary 3.3.

(B) The Lean <-> paper correspondence. Do the Lean declarations say exactly what the paper claims they
say? In particular: `cube_dist_any`, `cube_dist_eq_iff_any`, `cube_dist_rat`, `radius_shift`,
`coset_nearest` against Proposition 2.2; `sum_zOf`, `chi_eq`, `spread_sum`, `star_zOf`, `star_chi`
against Lemma 2.1; `N_mul_NT`, `N_mulVec_zOf`, `r_dvd_sum_of_orbits` against Lemma 2.4; `C`,
`C_pos`, `choose3_mul`, `inv_product`, `det_exponent_nonneg` against the counting part of Section 3;
`residues_determine` against Remark 3.7; `congruence_a_int`, `congruence_b_int` against Corollary 3.6.
The Lean statements are the authority for what is proved; the paper must not claim more (Section 1.1
and 1.2 and 7 are the claim of correspondence). Note any mismatch of domain, hypotheses or conclusion.
Are the "not formalised" lists honest and complete? `Sat.lean` holds the layer-8b non-vacuity witnesses (`*_sat` closed applications of statements at concrete data); they are not paper statements: check that the paper nowhere counts them as results and that VERIFICATION.md reports the layer-8 outcomes (SAT-CERTIFIED and SAT-BY-WITNESS) accurately.

(C) Labelling and verification record. Every numbered result must carry an accurate label (Lean,
reproduced computation, cited, prose, heuristic) in the statements, the text, and the status table in
Section 7. Is any label missing or wrong? Does Section 7 claim any layer or number that VERIFICATION.md
or the battery record does not support? Are the reproduction and independent-check claims supported?

(D) Numbers and the inventories. Every number in the paper must be traceable to a command or a record
(NUMBERS.md/REPRO.md/VERIFICATION.md): invariant factors, counts of classes and sets, stabiliser orders,
orbit lengths, table entries. Check the tables against the text. Are two statements given the same
number, or any reference unresolved?

(E) Prior art. Is Section 8 correctly scoped? Is any novelty claim too strong given the cited sources?
Is the overlap table accurate and is the coverage-limits paragraph honest? The gate marked Theorem
3.1(i),(ii), Lemma 3.2, Corollary 3.6, Theorem 4.1 (classification), Theorem 4.3, Theorem 4.4, Table 1
as EXISTS-FULL (Chandler–Sin–Xiang, Delsarte–Goethals–MacWilliams, Drudge, Gavrilyuk–Mogilnykh,
Gavrilyuk–Matkin) and Proposition 2.2, 2.3, Lemma 2.4, Cor 3.3, Thm 3.5, Rem 3.8, Thm 4.5, 4.6 as
EXISTS-PARTIAL: check that the paper does not claim them as new.

(F) Consistency and presentation. Abstract against the body (word count, no citations), tables against
the text, references cited in the text and vice versa, the house format rules (British spelling,
Unicode mathematics in running text, no machine or host names, no version token, no draft label).

(G) The computational claims. Are the stated reproduction results coherent with the supplement README
and with the text: SHA256SUMS, checks_D.py, the fresh enumerations q = 3, 4, 5 (odd types), 7, 8, 9,
cl_singer q ≤ 19, singer_cpsat (702 cases), the invariant-factor tables?

(H) The interpretation gap. Does the paper say plainly what the Lean battery does not establish, and is
the layer 13 / bridge / review apparatus described without overclaiming?

OUTPUT FORMAT. Start with one line: "**Verdict: <accept | minor revision | major revision>**" and one
sentence. Then a numbered list of findings, each: "**F<n> (<major|minor|informational>) — <section>.**
<what is wrong> <why it matters> <the concrete fix>". Be specific and terse; quote the offending
phrase. If you find no issue in a category, say so in one line ("Checked: ...; no issue."). Do not invent
problems; do not praise.
""")
out = intro + paper.rstrip('\n') + what
(root / 'reviews').mkdir(exist_ok=True)
tag = sys.argv[1] if len(sys.argv) > 1 else 'r1'
(root / f'reviews/prompt_full_{tag}.txt').write_text(out)
print('prompt chars', len(out))
