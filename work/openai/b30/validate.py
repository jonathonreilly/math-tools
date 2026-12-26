"""Read-only validation of local deliverables with the actual library reader."""
from collections import Counter
from pathlib import Path
from runpy import run_path
import re

libdir = Path.home() / 'ym4d-runs' / 'math-tools'
lib = run_path(str(libdir / 'lib.py'))
pinned = 'https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/'
rows = [line.split('\t') for line in Path('papers.tsv').read_text().splitlines() if line]
cov = Path('coverage.md')
ledger = cov.read_text()
paperlines = ledger.split('## Manuscripts\n',1)[1].split('\n## ',1)[0].strip().splitlines()
urls = set()
assert len(paperlines)==len(rows)==14
for (family,link,title),line in zip(rows,paperlines):
    url = pinned+link
    urls.add(url)
    assert line.startswith('- '+family.split()[0]+' · ['+title+']('+url+') — '),link
    assert 'PROVED' in line and '(tools/' in line
assert len(urls)==14
print('coverage entries in input order',len(rows),'families',len({f.split()[0] for f,p,t in rows}))
statuses = Counter()
kinds = Counter()
index = (libdir / 'INDEX.md').read_text()
files = sorted(Path('tools').glob('*.md'))
cited = set()
for p in files:
    m,body = lib['read'](p)
    assert re.fullmatch('[a-z0-9-]+', p.stem)
    assert '(tools/'+p.name+')' in ledger,p
    assert '(tools/'+p.name+')' not in index,p
    fields = body.split('---\n',2)[1].strip().splitlines()
    assert [line.split(':',1)[0] for line in fields]==lib['FIELDS'],p
    assert m['found']=='2026-12-26'
    assert 'CHECKED' in m['checked'] and 'Codex' in m['checked'],p
    assert [h for h in body.splitlines() if h.startswith('## ')]==[
        '## Statement','## Why it works','## Limits','## Tried on'],p
    trial = body.split('## Tried on',1)[1]
    assert 'Yang' in trial and '2026-12-26' in trial,p
    for source in m['source'].split(' | '):
        url = source.split()[0]
        assert url in urls and '§' in source,source
        cited.add(url)
    statuses[m['status']] += 1
    kinds[m['kind']] += 1
    print('read',p.name,m['kind'],m['status'])
assert cited==urls
assert statuses=={'proved':27,'conditional':3}
assert len(files)==30
print('library parser accepted',len(files),'status counts',dict(statuses))
print('kinds',dict(kinds))
print('pinned manuscript links in metadata',len(cited))
assert ledger.splitlines()[-1].startswith('RESULT: 14 papers listed, 14 read from TeX, 0 not opened. 30 tools kept')
assert sum(s.startswith('RESULT:') for s in ledger.splitlines())==1
links = 0
for p in [cov,*files]:
    body = p.read_text()
    for ref in re.findall(r'\[[^]\n]+\]\(([^)\n]+)\)',body):
        if ref.startswith('https://'):
            assert ref.startswith('https://github.com/openai/math/'),ref
            continue
        assert not ref.startswith(('/', 'http:'))
        target = (p.parent / ref).resolve()
        assert Path.cwd() in target.parents and target.is_file(),(p,ref)
        links += 1
    assert body.count(r'\[')==body.count(r'\]'),p
    assert body.count(r'\(')==body.count(r'\)'),p
print('relative links resolved',links)
success = {'Gate':'-init','Edge':'-second','Balance':'-final','Charge':'-first','Reference':'-final'}
for name,tag in success.items():
    code = Path('work/'+name+'.lean').read_text()
    log = Path('work/'+name+tag+'.log').read_text()
    assert 'sorryAx' not in log and 'error:' not in log
    assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',code)
    for th in re.findall(r'^#print axioms (\w+)',code,re.M):
        assert "'"+name+'.'+th+"'" in log,(name,th)
print('final axiom reports checked',len(success))
assert sum(1 for line in Path('work/forest-witnesses.log').open() if line.strip())==3099
assert 'pairs 42 patterns 3099' in Path('work/forest.log').read_text()
print('forest witness inventory',3099)
for p in [cov,*files,*Path('work').glob('*')]:
    if p.is_file():
        body = p.read_text()
        assert str(Path.home()) not in body and str(Path.cwd()) not in body,p.name
print('no absolute home or current directory paths in generated files')
print('passed')
