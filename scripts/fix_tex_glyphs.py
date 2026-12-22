#!/usr/bin/env python3
"""Replace the few unicode characters that the house build leaves in math or verbatim
contexts (missing in Latin Modern) by their LaTeX / ASCII forms.  Run after
build_house_paper.py and rebuild xelatex twice."""
import re, sys, subprocess
p = sys.argv[1] if len(sys.argv) > 1 else 'paper.tex'
s = open(p, encoding='utf-8').read()
OUT = {'⁻': '$^{-}$', '₊': '$_{+}$', '₋': '$_{-}$', '∋': '$\\ni$', '∩': '$\\cap$',
       '≡': '$\\equiv$', '⊥': '$\\perp$', '⊆': '$\\subseteq$', '∈': '$\\in$', '∉': '$\\notin$',
       'χ': '$\\chi$', 'σ': '$\\sigma$', 'β': '$\\beta$', 'ε': '$\\varepsilon$',
       'α': '$\\alpha$', 'ζ': '$\\zeta$', 'ω': '$\\omega$', 'λ': '$\\lambda$',
       'τ': '$\\tau$', 'μ': '$\\mu$', 'θ': '$\\theta$', 'δ': '$\\delta$',
       'π': '$\\pi$', 'ν': '$\\nu$', 'Γ': '$\\Gamma$', 'ℓ': '$\\ell$', '⟨': '$\\langle$',
       '⟩': '$\\rangle$', 'ᵀ': '$^T$', '₊': '$_{+}$', '₋': '$_{-}$', '∋': '$\\ni$'}
INV = {'≡': '=', '⊥': 'perp', '∩': 'cap', '⁻': '^{-}', '₊': '_+', '₋': '_-', '∋': 'ni'}
parts = re.split(r'(\\begin\{verbatim\}.*?\\end\{verbatim\})', s, flags=re.S)
out = []
for k, part in enumerate(parts):
    if part.startswith('\\begin{verbatim}'):
        for a, b in INV.items():
            part = part.replace(a, b)
    else:
        for a, b in OUT.items():
            part = part.replace(a, b)
    out.append(part)
open(p, 'w', encoding='utf-8').write(''.join(out))
print('fixed', p)
