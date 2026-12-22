#!/bin/bash
# Build the house paper for PaperD: build_house_paper.py, then the body-only glyph fix
# (fix_tex_glyphs.py would touch the preamble's \newunicodechar lines), xelatex twice, format gate.
cd "$(dirname "$0")/.."
python3 scripts/build_house_paper.py PAPER.md --date "22 December 2026" \
  --subtitle "the Smith group of the incidence matrix, two congruence conditions, and complete lists by enumeration" \
  --tree lean --out paper.tex > /tmp/pd_build.txt 2>&1 || true
python3 - <<'PYEOF'
s=open('paper.tex',encoding='utf-8').read()
i=s.index('\\begin{document}')
head, body = s[:i], s[i:]
OUT = {'⁻': '$^{-}$', '₊': '$_{+}$', '₋': '$_{-}$', '∋': '$\\ni$', '∩': '$\\cap$',
       '≡': '$\\equiv$', '⊥': '$\\perp$', '⊆': '$\\subseteq$', '∈': '$\\in$', '∉': '$\\notin$',
       'χ': '$\\chi$', 'σ': '$\\sigma$', 'β': '$\\beta$', 'ε': '$\\varepsilon$',
       'α': '$\\alpha$', 'ζ': '$\\zeta$', 'ω': '$\\omega$', 'λ': '$\\lambda$',
       'τ': '$\\tau$', 'μ': '$\\mu$', 'θ': '$\\theta$', 'δ': '$\\delta$',
       'π': '$\\pi$', 'ν': '$\\nu$', 'Γ': '$\\Gamma$', 'ℓ': '$\\ell$', '⟨': '$\\langle$',
       '⟩': '$\\rangle$', 'ᵀ': '$^T$'}
import re
parts = re.split(r'(\\begin\{verbatim\}.*?\\end\{verbatim\})', body, flags=re.S)
out=[]
for part in parts:
    if part.startswith('\\begin{verbatim}'):
        for a,b in {'≡':'=','⊥':'perp','∩':'cap','⁻':'^{-}','∋':'ni','ᵀ':'^T','ℓ':'l'}.items(): part=part.replace(a,b)
    else:
        for a,b in OUT.items(): part=part.replace(a,b)
    out.append(part)
open('paper.tex','w',encoding='utf-8').write(head+''.join(out))
PYEOF
export PATH=/usr/local/texlive/bin:$PATH
xelatex -interaction=nonstopmode paper.tex > /dev/null 2>&1
xelatex -interaction=nonstopmode paper.tex > /dev/null 2>&1
grep -c "Missing character" paper.log
python3 scripts/check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf | tail -3
python3 namecheck.py | tail -2
