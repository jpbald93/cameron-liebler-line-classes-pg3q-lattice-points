import urllib.request, urllib.parse, json, time
queries = ['Cameron-Liebler lattice', 'Cameron-Liebler line classes Smith normal form', 'Smith normal form incidence matrix projective space',
 'invariant factors incidence matrices points lines PG(n,q)', 'Cameron-Liebler line classes enumeration', 'Cameron-Liebler PG(3,q) classification',
 'lattice enumeration 0/1 linear systems', 'closest vector problem 0/1 vectors', 'Cameron-Liebler line classes congruence',
 'Cameron-Liebler line classes PG(3,5)', 'Cameron-Liebler line classes PG(3,4)', 'Gaussian heuristic lattice coset',
 'Chandler Sin Xiang invariant factors', 'Sin elementary divisors incidence matrices projective', 'Fincke Pohst shortest vectors lattice',
 'Cameron-Liebler line classes cyclic group', 'Cameron-Liebler line classes stabilizer order', 'integer row space incidence matrix 0/1']
for q in queries:
    url='https://api.openalex.org/works?'+urllib.parse.urlencode({'search':q,'per-page':8})
    try:
        d=json.loads(urllib.request.urlopen(url,timeout=40).read())
    except Exception as e:
        print('ERR',q,e); continue
    print('==',q,'count',d.get('meta',{}).get('count'))
    for w in d.get('results',[]):
        print('  ',w.get('publication_year'), (w.get('title') or '')[:130], '|', w.get('doi'))
    time.sleep(1.0)
