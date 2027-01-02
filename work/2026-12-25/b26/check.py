"""Read-only input, library format and coverage checks. Run from the batch root with python3 -I -B."""
from pathlib import Path
from zipfile import ZipFile
from hashlib import sha256
import re, csv, runpy, sys
root = Path.cwd()
work = Path('work')
lib = Path(sys.argv[1])
reader = runpy.run_path(str(lib/'lib.py'), run_name="read_only_math_tools")
index = (lib/'INDEX.md').read_text()
prior = set(re.findall(r'\]\(tools/([^\)]+\.md)\)',index))
rows = list(csv.reader(Path("papers.tsv").read_text().splitlines(), delimiter="\t"))
assert len({row[0] for row in rows}) == len(rows)
src = (work/"sources.log").read_text().splitlines()
c = Path("coverage.md").read_text()
paperlines = [s for s in c.splitlines() if s.startswith("- [h2612.")]
assert len(paperlines) == len(rows)
assert all(len(r)==3 for r in rows)
assert [s.split()[1] for s in src if re.match(r'^\d+ ',s)] == [r[0] for r in rows]
docs = set(Path('tools').glob('*.md'))
direct = set()
for i,(key,url,title) in enumerate(rows,1):
    assert url == 'https://hexagonmath.org/'+key[1:]
    assert paperlines[i-1].startswith(f"- [{key}]({url}) {title} — "), key
    assert any(f' {word}' in paperlines[i-1] for word in ['PROVED','CITED','CHECKED','ARGUED'])
    old = next(s.split()[2] for s in src if s.startswith(f"{i} {key} "))
    arc = work/('testsrc' if i==1 else f's{i:02}')/'archive'
    assert sha256(arc.read_bytes()).hexdigest() == old
    with ZipFile(arc) as z:
        files = [e for e in z.infolist() if e.filename.endswith('.tex')]
        assert len(files)==1
        tex = z.read(files[0]).decode('utf-8')
        assert tex == (work/f'{i}.txt').read_text()
    assert r'\begin{document}' in tex and r'\end{document}' in tex
    cards = re.findall(r'\]\((tools/[^)]+\.md)\)',paperlines[i-1])
    assert cards
    for card in cards:
        assert Path(card) in docs and url in reader['read'](Path(card))[0]['source']
        direct.add(Path(card))
    print('source',key,old,len(tex.splitlines()),len(cards),'cards',flush=True)
print('verified archives, TeX members, exact version links, and coverage titles',len(rows))
print('direct cards',len(direct),'applications',len(docs-direct),sorted(p.stem for p in docs-direct))
print('index size',len(prior),'same-name entries',sorted(p.name for p in docs if p.name in prior))
status = {}
def checklinks(p,s):
    for a in re.findall(r'\]\(([^()\s]+)\)',s):
        if a.startswith('https://'): continue
        if not re.search(r'\.(md|log|lean|txt|tsv|py)(#.*)?$',a): continue
        target=(p.parent / a.split('#')[0]).resolve()
        assert root in target.parents and target.is_file(),(p,a)
for p in sorted(docs):
    meta,s=reader['read'](p)
    head=s.split('---\n')[1].splitlines()
    assert [h.split(':',1)[0] for h in head]==reader['FIELDS'],p
    assert re.findall('^## (.*)$',s,re.M)==['Statement','Why it works','Limits','Tried on'],p
    assert 'Yang' in s.split('## Tried on')[1],p
    assert re.fullmatch('[0-9]{4}-[0-9]{2}-[0-9]{2}',meta['found'])
    assert any(url in meta['source'] for key,url,title in rows)
    assert '§' in meta['source']
    assert not re.search(r'~|/home/|localhost|\.local\b|http://',s)
    assert s.count('$')%2==0,p
    checklinks(p,s)
    status[meta['status']]=status.get(meta['status'],0)+1
    print('card',p.name,meta['kind'],meta['status'],sha256(s.encode()).hexdigest())
print('library reader accepted',len(docs),status)
checklinks(Path("coverage.md"),c)
for name, log in [('Certificates','certificates'),('Wilson','wilson'),('Splits','splits'),('Costs','costs'),('Cells','cells')]:
    s=(work/(name+'.lean')).read_text()
    l=(work/(log+'.log')).read_text()
    assert not re.search(r'\b(sorry|axiom|admit|native_decide)\b',s)
    assert not re.search('sorryAx|error:',l)
    thms=re.findall(r'^#print axioms (\w+)',s,re.M)
    assert len(thms)==len(re.findall(r'^theorem ',s,re.M))
    for thm in thms:
        assert re.search(r"['.]"+thm+r"' depends on axioms: \[propext, Classical.choice, Quot.sound\]",l)
    print('lean source',name,sha256(s.encode()).hexdigest(),'axiom reports',len(thms))
if '--final' in sys.argv:
    assert docs == set(Path(x) for x in re.findall(r'\]\((tools/[^)]+\.md)\)',c))
    assert not re.search(r'~|/home/|localhost|\.local\b|http://',c)
    assert c.count('\nRESULT:') == 1 and c.splitlines()[-1].startswith(f'RESULT: {len(rows)} papers')
    assert f'{len(docs)} tools kept' in c.splitlines()[-1]
    assert len(direct) == int(sys.argv[sys.argv.index('--final')+1])
    print('coverage links, terminal result and file count checked')
print("OK")
