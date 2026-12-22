import urllib.request, urllib.parse, xml.etree.ElementTree as ET, time, sys
queries = [
 'all:"Cameron-Liebler" AND all:"lattice"',
 'all:"Cameron-Liebler" AND all:"Smith normal form"',
 'all:"Cameron-Liebler" AND all:"closest vector"',
 'all:"Cameron-Liebler" AND all:"Fincke-Pohst"',
 'all:"incidence matrix" AND all:"Smith normal form" AND all:"projective"',
 'all:"invariant factors" AND all:"incidence matrices"',
 'all:"Cameron-Liebler" AND all:"PG(3,"',
 'all:"Cameron-Liebler" AND all:"congruence"',
 'all:"Cameron-Liebler" AND all:"enumeration"',
 'all:"Smith group" AND all:"incidence"',
 'all:"cokernel" AND all:"incidence matrix" AND all:"projective"',
 'all:"Reed-Muller" AND all:"line code"',
 'all:"lattice enumeration" AND all:"0/1"',
 'all:"Gaussian heuristic" AND all:"lattice points"',
 'all:"Cameron-Liebler" AND all:"integer programming"',
 'all:"Cameron-Liebler" AND all:"class" AND all:"smallest"',
 'all:"m-ovoids" AND all:"lattice"',
]
ns={'a':'http://www.w3.org/2005/Atom'}
for q in queries:
    url='https://export.arxiv.org/api/query?'+urllib.parse.urlencode({'search_query':q,'max_results':50})
    try:
        d=urllib.request.urlopen(url, timeout=40).read()
    except Exception as e:
        print('ERR',q,e); continue
    root=ET.fromstring(d)
    ents=root.findall('a:entry',ns)
    print('==',q,'->',len(ents))
    for e in ents:
        t=' '.join(e.find('a:title',ns).text.split())
        i=e.find('a:id',ns).text.rsplit('/',1)[-1]
        y=e.find('a:published',ns).text[:4]
        print('  ',i,y,t[:150])
    time.sleep(2.0)
