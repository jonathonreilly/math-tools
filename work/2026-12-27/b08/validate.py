"""Run in this batch with python3 -I -B work/validate.py and the library directory as the argument."""
import hashlib, itertools, re, runpy, sys
from fractions import Fraction as F
from pathlib import Path

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def norm(s):
    return re.sub(r'\W', '', s.lower())

def links(p):
    s=p.read_text()
    assert not re.search(r'/(?:U[s]ers|Vol[u]mes)/',s), p
    for a in re.findall(r'\[[^]\n]+\]\(([^()\n ]+)\)',s):
        if a.startswith('https://'):
            continue
        q=(p.parent/a.split('#')[0]).resolve()
        assert q.is_relative_to(Path.cwd()) and q.is_file(), (p,a)

root=Path(sys.argv[1])
reader=runpy.run_path(str(root/'lib.py'))
print('TSV SHA256',digest(Path('papers.tsv')))
print('Index SHA256',digest(root/'INDEX.md'))
print('Reader SHA256',digest(root/'lib.py'))
table=[line.split('\t') for line in Path('papers.tsv').read_text().splitlines()]
manifest=[line.split() for line in Path('work/sources.log').read_text().splitlines()]
cover=Path('coverage.md')
lines=cover.read_text().splitlines()
papers=[s for s in lines if s.startswith('- [hex-')]
assert len(table)==len(manifest)==len(papers)==len(set(x[0] for x in table))==25
assert lines[-1].startswith('RESULT: 25 papers in list | 25 read | 0 not opened | 38 tools kept')
assert sum(line.startswith('RESULT:') for line in lines)==1
links(cover)
seen={}
pages=0
for i,((key,url,title),row,line) in enumerate(zip(table,manifest,papers),1):
    n,ident,count,nchars,match,sha=row
    assert i==int(n) and ident==key and match=='True',key
    base=Path('work')/n
    pdf=base/'doc'/'paper.pdf'
    assert pdf.read_bytes().startswith(b'%PDF-') and digest(pdf)==sha,key
    landing=(base/'web'/'landing') if i!=1 else Path('work/test01/landing')
    assert url.replace('.org/','.org/pdf/') in landing.read_text(),key
    text=(base/'body').read_text().split('\f')
    assert len(text)==int(count) and norm(title) in norm(text[0]),key
    pages+=int(count)
    assert line.startswith(f'- [{key}]({url}) · {title} — PROVED '), key
    files=re.findall(r'\]\(tools/([^)]+\.md)\)',line)
    assert files,key
    for name in files:
        assert name not in seen,name
        seen[name]=(url,int(count))
print('Manifest, HTTPS version links, normalized first-page titles, page counts and PDF hashes match for',len(table),'papers and',pages,'pages')
print('Register has one line per paper in TSV order and',len(seen),'distinct linked tools')
cards=sorted(Path('tools').glob('*.md'))
assert len(cards)==len(seen)==38 and set(p.name for p in cards)==set(seen)
groups={}
for path in cards:
    info,raw=reader['read'](path)
    keys=[t.split(':',1)[0] for t in raw.split('---\n')[1].splitlines()]
    assert keys==reader['FIELDS'],path
    assert re.findall('^## (.*)$',raw,re.M)==['Statement','Why it works','Limits','Tried on'],path
    url,pages=seen[path.name]
    assert info['source'].split()[0]==url and 'CHECKED' in info['checked'],path
    cited=[int(s) for s in re.findall(r'\bpp?\. (\d+)',info['source'])]
    assert cited and 1<=min(cited)<=max(cited)<=pages,path
    assert 'Yang–Mills' in raw.split('## Tried on')[1],path
    assert raw.count(r'\(')==raw.count(r'\)') and raw.count(r'\[')==raw.count(r'\]'),path
    links(path)
    groups[info['status']]=groups.get(info['status'],0)+1
print('Library read(), exact field and section order, source attributions, first cited page bounds, trial sections, math delimiters and local links pass',groups)
comparison=Path('work/compare.log').read_text().splitlines()
assert {line.split()[0] for line in comparison[1:]}=={p.stem for p in cards}
print(comparison[0],'for',len(cards),'cards')
for file,log,num in [('Corners','kernel-2',4),('SwapTest','swap-4',6),('Pool','pool-1',4)]:
    src=Path(f'work/{file}.lean')
    data=src.read_text()
    assert not re.search(r'\b(sorry|admit|axiom|unsafe)\b',data),src
    names=re.findall(r'^#print axioms (\S+)',data,re.M)
    out=Path(f'work/{log}.log').read_text().splitlines()
    assert len(names)==num and out==[f"'{name}' depends on axioms: [propext, Classical.choice, Quot.sound]" for name in names],src
    print('Axiom report matches',file,num,'print requests. Source SHA256',digest(src))
# Independent finite example. Sum the 16 labelled events in the experiment.
k=F(81,79)**2
def binary(c):
    h=F(0)
    e=F(0)
    a=F(0)
    for x,y,X,Y in itertools.product((-1,1),repeat=4):
        p=(1+c*x*y)*(1+c*X*Y)/16
        q=(1+c*x*Y)*(1+c*X*y)/16
        h+=max(p-k*q,0)
        if x!=X and x==y and X==Y:
            e+=p-k*q
        if p==q:
            a+=p
        else:
            assert p*q==((1-c*c)/16)**2
            a+=(1-c*c)/16
    assert a==1-c*c/2
    return h,e,a
h,e,a=binary(F(1,50))
assert h>=e and 192*8*e>1 and 15*(1-a)/a<F(1,100)
assert binary(F(1,75))[1]>F(1,3000) and 192*8*binary(F(1,72))[1]>1
assert (30+F(6399,192))/6401<=F(1,101)
print('Direct enumeration of 16 sign records at each of three rational correlations passes')
print('At c=1/50, H =',h,', affinity =',a,', 15(1-A)/A =',15*(1-a)/a)
print('PASS')
