#!/usr/bin/env python3
"""Layer 11 name check: every backticked Lean name in PAPER.md / STATEMENT_SHEET.md exists in the
pinned tree, and every File.lean:NN anchor points at a declaration."""
import re, sys, os
root = os.path.dirname(os.path.abspath(__file__))
tree = os.path.join(root, 'lean')
decls = set()
files = {}
for dp, _, fns in os.walk(tree):
    for fn in fns:
        if fn.endswith('.lean'):
            p = os.path.join(dp, fn)
            ls = open(p).read().splitlines()
            files[fn] = ls
            for i, ln in enumerate(ls):
                m = re.match(r'\s*(?:noncomputable\s+)?(?:theorem|lemma|def|structure|instance)\s+([A-Za-z_][\w.]*)', ln)
                if m: decls.add(m.group(1).split('.')[-1]); decls.add(m.group(1))
                m2 = re.match(r'\s*(?:theorem|lemma|def|noncomputable def|structure)\s+([A-Za-z_][\w]*)', ln)
                if m2: decls.add(m2.group(1))
                m3 = re.match(r'^  ([A-Za-z_][\w]*)\s*:', ln)
                if m3: decls.add(m3.group(1))
DECL = re.compile(r'^(?:noncomputable\s+|private\s+)?(?:def|theorem|lemma|abbrev|structure|instance)\b')
text = open(os.path.join(root, 'PAPER.md')).read() + '\n' + open(os.path.join(root, 'STATEMENT_SHEET.md')).read()
ok = 0; bad = []
# anchors
for path, ln in sorted(set(re.findall(r'([A-Za-z0-9_][A-Za-z0-9_./-]*\.lean):(\d+)', text))):
    fn = os.path.basename(path); n = int(ln)
    if fn not in files or not (1 <= n <= len(files[fn])) or not DECL.match(files[fn][n-1]):
        bad.append(f'anchor {path}:{ln}')
    else: ok += 1
# backticked tokens: require those that look like Lean identifiers to exist
allowed = {'verify','ea38435','ea384351...','ext5','MOvoidC','_hy','ee29ea9','ee29ea989...','354a496','ee29ea98959bae8a20cfbd3ead7aed84bfde4679','MOvoidC.Cyclic','MOvoidC.Arithmetic','MOvoidC.Bridge','Cyclic.lean','Arithmetic.lean','MOvoidC.lean','nP_eq','MOvoidC.Frame','MOvoidC.Orbit','MOvoidC.Congruence','MOvoidC.Arrays','MOvoidC.Regular','MOvoidC.Bridge','Frame','Orbit','Congruence','Arrays','Regular','Bridge','Frame.lean','Orbit.lean','Congruence.lean','Arrays.lean','Regular.lean','Bridge.lean','fe38dea','c6156bc','8082858','pt','_h22','_hO','_hq','sorry','lake','build',
           'gate.sh','tamper.sh','plan','Lean','ZG','d','ZMod','x','y','G','hR','q','m','O','T','S','F','c',
           'k','t','s','v','rankA','rankN','card','Pt','Line','odd_one','gq11','ConditionR','IsMOvoid',
           'Eth','code','text','GQ','p','ell','E','n','N','A','X_P','f','g','r','a','hp','hq','hm','hO','Spr','l','hx','hε','fae70f1',
           'False','propext','Classical.choice','Quot.sound','sorryAx','SHA256SUMS','PDLattice','f56e8ad','f56e8adf40f4ce2169e6ee4ae02ddbe2522d35bc','e81f6a2','e81f6a2952e32ff9193a4885c5e8982b78d70c9e','PDLattice.Sat','enumerate_all_solutions','u','log10_pred','Fincke','PDLattice.Arith','PDLattice.Cube','PDLattice.Frame','PDLattice.Bridge','cert','cl_groups','cl_singer','singer_cpsat','singer_torus','ba26d_check','poly_check','count_table','q3_all','summary','snf_check','cl_det','cl_det_local','bd_check'}
for tok in sorted(set(re.findall(r'`([^`\n]+)`', text))):
    t = tok.strip()
    if ' ' in t or '/' in t or t.endswith('.py') or t.endswith('.tex') or t.endswith('.md') or t.endswith('.sh') or t.endswith('.json') or t.endswith('.log') or t.endswith('.lean'):
        continue
    if re.match(r'^[A-Za-z_][\w.\']*$', t) and not re.match(r'^(file|Line|Table|Theorem|Lemma|Corollary|Proposition|Remark|Section|Abstract|Introduction)', t):
        base = t.split('.')[-1]
        if t not in allowed and base not in allowed and base not in decls and t not in decls:
            bad.append('name ' + t)
print('declarations in tree:', len(decls))
print('anchors ok:', ok, 'name tokens ok')
print('unknown:', bad[:40], 'count', len(bad))
sys.exit(1 if bad else 0)
