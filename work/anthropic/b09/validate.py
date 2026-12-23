"""Read-only checks of handoff files. Run with python3 -I -B and the library path."""
from pathlib import Path
from hashlib import sha256
import csv, re, runpy, sys
from collections import Counter
import yaml

lib = Path(sys.argv[1])
parser = runpy.run_path(str(lib / 'lib.py'))
doc = Path('coverage.md')
log = doc.read_text()
work = Path('work')
rows = list(csv.reader(Path('papers.tsv').read_text().splitlines(),delimiter='\t'))
lines = [s for s in log.splitlines() if s.startswith('- crypto-notes ')]
assert len(rows) == len(lines) == 26
rev = 'a9d52cd52f439085d5bcb306a8c318cd258878e9'
assert rev in log
assignments = {}
for (source, addr, title), line in zip(rows, lines):
    number = addr.rsplit('/',1)[1][:6]
    assert line.startswith('- '+source+' '+number+' ['+title+']('+addr+') — '), number
    for tool in re.findall(r'\]\(tools/([a-z0-9-]+)\.md\)', line):
        assert tool not in assignments
        assignments[tool] = number
    assert 'CHECKED' in line or (number=='000221' and 'overview only' in line)
print('TSV rows with exact source, number, title, link and disposition',len(rows))
files = sorted(Path('tools').glob('*.md'))
assert sorted(assignments) == [p.stem for p in files]
index=log.split('## Find a method by task\n')[1].split('## Which tools')[0]
assert sorted(re.findall(r'\]\(tools/([a-z0-9-]+)\.md\)',index))==sorted(assignments)
print('Tool files linked once in paper log and once in task lookup',len(files))
revise, positive, status=[], [], Counter()
for p in files:
    meta, text = parser['read'](p)
    assert list(meta) == parser['FIELDS']
    header = text.split('---\n')[1]
    assert [x.partition(':')[0] for x in header.splitlines()] == parser['FIELDS'], p.name
    raw = yaml.safe_load(header)
    assert {k:str(v) for k,v in raw.items()} == meta, p.name
    assert meta['found']=='2026-12-22'
    status[meta['status']] += 1
    assert rev in meta['source'] and assignments[p.stem]+'-' in meta['source'],p.name
    assert re.findall(r'^## (.*)$', text, re.M) == ['Statement','Why it works','Limits','Tried on'],p.name
    trial = text.split('## Tried on\n')[1]
    assert 'Yang–Mills (2026-12-22)' in trial and any(tag in trial for tag in ['CHECKED','ARGUED'])
    assert 'CHECKED' in text and ('PROVED' in text or meta['status']=='conditional'), p.name
    if 'worth testing' in trial: positive.append(p.stem)
    if (lib/'tools'/p.name).is_file(): revise.append(p.stem)
    assert text.count(r'\(')==text.count(r'\)') and text.count(r'\[')==text.count(r'\]'),p.name
print('Library parser and YAML all fields in order, sections, evidence, Yang–Mills test',dict(status))
print('Revisions in supplied library',revise)
print('Further trials',positive)
assert revise==['hall-coefficient','staple-commutator']
assert len(files)==31 and len(positive)==5
assert len(re.findall('^RESULT:',log,re.M))==1
result = log.splitlines()[-1]
assert result.startswith('RESULT: 26 papers listed, 25 read, 0 not opened, 1 overview only (000221), 31 tools kept (29 new and 2 revisions), 5 worth trying')
assert all(n in result for n in positive)
links=0
for p in files+[doc,work/'wilson-test.md',work/'checkpoint.md']:
    text=p.read_text()
    assert ('/'+'Users'+'/') not in text and 'http'+'://' not in text, p.name
    for t in re.findall(r'\]\(([^ )]+)\)',text):
        if not t.startswith('https://'):
            assert (p.parent / t.split('#')[0]).is_file(),(p.name,t)
            links+=1
print('Local file links resolved',links)
pdf, about, table = set(), set(), set()
pages=0
for name in ['pdfs','pilot','summaries','table']:
    for line in (work/(name+'.log')).read_text().splitlines():
        n,s,sz,h,*pg=line.split()
        f=Path(s)
        assert f.is_relative_to(work/n)
        assert f.stat().st_size==int(sz) and sha256(f.read_bytes()).hexdigest()==h
        if f.suffix=='.pdf':
            pdf.add(int(n))
            pages+=int(pg[0])
            assert int(pg[0])==(work/n/'pages.txt').read_text().count('@@page ')
        elif f.name=='README.md': about.add(int(n))
        elif f.name=='Table.lean': table.add(int(n))
assert pdf==set(range(197,221)) and about==pdf and table=={222}
for n,f in [(221,'qscope'),(222,'scope')]:
    page=work/f/'note.md'
    assert ('000'+str(n)) in page.read_text().splitlines()[0]
    print('overview',n,page,sha256(page.read_bytes()).hexdigest())
print('Recorded source hashes match',len(pdf),'PDFs with',pages,'pages,',len(about),'README files and',len(table),'probability proof')
count=0
for name,done in [('Checks','algebra'),('Pair','pair'),('Winding','winding2')]:
    s=(work/(name+'.lean')).read_text()
    out=(work/(done+'.log')).read_text()
    assert s.startswith('import Init\n') and not re.search(r'\b(sorry|axiom|admit|native_decide)\b',s)
    defs=sorted(re.findall(r'^theorem (\w+)',s,re.M))
    assert defs==sorted(re.findall('^#print axioms (\\w+)',s,re.M))
    assert defs==sorted(re.findall(r"^'\w+\.(\w+)' depends on axioms: \[propext, Classical.choice, Quot.sound\]$",out,re.M))
    assert not re.search(r'sorryAx|error:',out)
    memory=int(re.search('exit 0 maxrss_bytes ([0-9]+)',out)[1])
    assert memory<1_000_000_000
    print(name,'successful axiom reports',len(defs),'peak bytes',memory,'source sha256',sha256(s.encode()).hexdigest())
    count+=len(defs)
assert count==19
print('Checked result line and evidence for all counts.')
