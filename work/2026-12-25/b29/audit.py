from pathlib import Path
import hashlib, re, zipfile, yaml
from collections import Counter
def passages(text):
    words = re.findall('[a-zA-Z]+',text.lower())
    return set(tuple(words[i:i+16]) for i in range(len(words)-15))
rows = [row.split('\t') for row in Path('papers.tsv').read_text().splitlines()]
index = {r[0]:r[1:] for r in rows}
assert len(rows)==len(index)
manifest = Path('work/sources.tsv').read_text().splitlines()
assert [line.split('\t')[0] for line in manifest]==list(index)
for entry in manifest:
    tag, sha, _ = entry.split('\t',2)
    directory = Path('work') / tag[-5:-2]
    source = directory / 'source'
    assert hashlib.sha256(source.read_bytes()).hexdigest()==sha
    with zipfile.ZipFile(source) as z:
        members = [m for m in z.infolist() if m.filename.lower().endswith('.tex')]
        assert members
        for i, m in enumerate(members):
            target = directory / ('paper.tex' if not i else str(i)+'.tex')
            assert target.read_bytes() == z.read(m)
    print(tag,'source matched',len(members),'TeX files')
doc = Path('coverage.md').read_text()
without_titles=doc
for _,_,title in rows:
    without_titles=without_titles.replace(title,'')
grams=passages(without_titles)
for f in [*Path('tools').glob('*.md'),Path('work/wilson-tests.md')]:
    grams.update(passages(f.read_text()))
for f in Path('work').glob('*/*.tex'):
    assert grams.isdisjoint(passages(f.read_text())), f
print('No consecutive 16-token English string matches in the source TeX after excluding supplied titles')
lines = [line for line in doc.splitlines() if line.startswith('- h2612.')]
assert len(lines)==len(rows)
toolset = {p.stem:p for p in Path('tools').glob('*.md')}
usage = Counter()
heads = ['Statement', 'Why it works', 'Limits','Tried on']
kinds = 'bound decay-and-gaps concentration local-to-global multiscale comparison construction counterexample rigidity counting algebraic computation-to-proof logic other'.split()
for tag, p in toolset.items():
    raw = p.read_text()
    assert raw.startswith('---\n') and raw.endswith('\n')
    front, body = raw[4:].split('\n---\n',1)
    meta = yaml.safe_load(front)
    assert list(meta)==['name','does','use_when','kind','field','status','checked','source','found'],tag
    assert len(front.splitlines())==9 and all(meta.values())
    assert meta['kind'] in kinds and str(meta['found'])=='2026-12-28',tag
    assert meta['status'] in ['proved','conditional','tested-only','claimed']
    assert 'CHECKED' in meta['checked'] and '§' in meta['source']
    assert re.findall(r'^## (.+)$',body,re.M)==heads,tag
    assert 'Yang–Mills (2026-12-28)' in body and 'CHECKED' in body and 'PROVED' in body,tag
    assert body.count('$')%2==0 and body.count(r'\[')==body.count(r'\]'),tag
    for eq in re.findall(r'(?s)\\\[(.*?)\\\]|\$(.*?)\$',body):
        eq = ''.join(eq)
        assert eq.count('{')==eq.count('}'),(p,eq)
    print(tag,meta['kind'],meta['status'])
for row,line in zip(rows,lines):
    ident, link, title=row
    assert line.startswith('- '+ident+' · ['+title+']('+link+') — '),ident
    assert 'PROVED' in line and '→' in line
    links=re.findall(r'\(tools/([a-z0-9-]+)\.md\)',line)
    assert len(links)==len(set(links)) and links,ident
    for name in links:
        assert name in toolset and link in toolset[name].read_text().split('## Statement')[0],(ident,name)
        usage[name]+=1
assert set(usage)==set(toolset),(set(toolset)-set(usage))
for p in [Path('coverage.md'),*toolset.values(),*Path('work').glob('*.md'),*Path('work').glob('*.lean')]:
    content = p.read_text()
    assert '~' not in content and '/Volumes/' not in content and 'localhost' not in content,p
    assert not re.search(r'\b(sorry|admit|native_decide|unsafe|axiom)\b',content) if p.suffix=='.lean' else True
    for dest in re.findall(r'\]\(([^()\s]+)\)',content):
        if not dest.startswith('https://'):
            path = p.parent / dest.split('#')[0]
            assert path.is_file(),(p,dest)
            if '#' in dest:
                anchor=dest.split('#')[1]
                headings = re.findall(r'^#+ (.*)$',path.read_text(),re.M)
                assert anchor in [re.sub(r'[^\w -]','',s.lower()).replace(' ','-') for s in headings], (dest,headings)
for f,n in [('lean',1),('witness',23),('patch',6)]:
    log=Path('work/'+f+'.log').read_text().splitlines()
    assert len(log)==n and all('axioms' in l and 'sorry' not in l and 'error' not in l for l in log),f
    for l in log:
        if '[' in l:
            assert set(l.split('[')[1].rstrip(']').split(', '))<={'propext','Classical.choice','Quot.sound'},l
    print(f, n, 'declarations with checked axiom reports')
assert doc.rstrip().splitlines()[-1].startswith('RESULT: '+str(len(rows))+' papers')
assert len(re.findall('^RESULT:',doc,re.M))==1
assert str(len(toolset))+' tools kept' in doc.splitlines()[-1]
priorities = re.findall(r'^\d\. \*\*\[[^\]]+\]\(tools/([a-z0-9-]+)\.md\)',doc,re.M)
assert len(priorities)==5 and len(set(priorities))==5
assert ', '.join(priorities) in doc.splitlines()[-1]
print('PASS',len(rows),'coverage lines in input order,',len(toolset),'cards,',sum(usage.values()),'source-to-card links')
