"""Read-only validation. Pass the source checkout and library directories as arguments."""
from pathlib import Path
from collections import Counter
import hashlib
import re
import runpy
import subprocess
import sys

repo, library = map(Path, sys.argv[1:])
rev = '25d68c071b4859f800ddbe07a3d51f37830104d2'
prefix = 'https://github.com/openai/math/blob/' + rev + '/'
index = runpy.run_path(str(library/'lib.py'), run_name='check_library')
records = [s.split('\t') for s in Path('papers.tsv').read_text().splitlines()]
cov = Path('coverage.md')
coverage = cov.read_text()
cards = sorted(Path('tools').glob('*.md'))
report = [cov, Path('work/Swap-test.md')]
files = cards + report
tree = subprocess.check_output(['git', '-C', repo, 'ls-tree', '-r', rev, 'preprints/']).decode()
objects = {p: meta.split()[-1] for meta, p in (line.split('\t', 1) for line in tree.splitlines())}
def verify(rel):
    data = (repo / rel).read_bytes()
    oid = hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()
    assert objects[rel] == oid, 'revision mismatch'
    return data.decode()
def words(s, n=16):
    xs = re.findall(r"[^\W\d_]+",s.lower())
    for i in range(len(xs)+1-n):
        yield tuple(xs[i:i+n])
bullets = [s for s in coverage.splitlines() if s.startswith('- 034.')]
assert len(records)==len(bullets)==14
assert len(cards)==34
assert coverage.rstrip().splitlines()[-1].startswith(f'RESULT: {len(records)} papers listed, {len(bullets)} read from TeX, 0 not opened. {len(cards)} tools kept.')
folders = {}
for i, (row, line) in enumerate(zip(records,bullets), 1):
    family, filename, title = row
    assert filename in objects
    assert line.startswith('- '+family[:3]+f'.{i:02d} · ['+title+']('+prefix+filename+') — '), i
    folders[str(Path(filename).parent)]=i
print('OK',len(records),'ordered coverage rows with matching titles and tracked PDF targets')
cited = Counter()
status = Counter()
source_re = re.compile(re.escape(prefix)+r'([^ \n#]+)#L(\d+)-L(\d+) \(([^)\n]+)\)')
for p in cards:
    meta, body=index['read'](p)
    header=body.split('---\n',2)[1]
    assert [s.split(': ',1)[0] for s in header.splitlines()]==index['FIELDS'],p
    assert re.findall(r'^## (.+)$',body,re.M)==['Statement','Why it works','Limits','Tried on'],p
    assert 'Yang–Mills' in body.partition('## Tried on')[2] and '2026-12-26' in body.partition('## Tried on')[2],p
    assert 'CHECKED' in body and ('PROVED' in body or 'CITED' in body),p
    status[meta['status']]+=1
    assert f'({p})' in coverage,p
    sources=source_re.findall(meta['source'])
    assert len(sources)==meta['source'].count('https://')>0,p
    for path,lo,hi,section in sources:
        j=folders[path.split('/build/')[0]]
        cited[j]+=1
        part=verify(path).splitlines()
        assert 1<=int(lo)<=int(hi)<=len(part) and ''.join(part[int(lo)-1:int(hi)]).strip(),p
assert set(cited)==set(range(1,15))
print('OK',len(cards),'cards via existing library reader',dict(status))
print('OK',sum(cited.values()),'explicit labelled source ranges at exact git revision covering',len(cited),'manuscripts')
output_words=set()
internal=0
for p in files:
    s=p.read_text()
    assert s.count(r'\(')==s.count(r'\)') and s.count(r'\[')==s.count(r'\]'),p
    assert not re.search(r'~|/home/|/Volumes/|localhost|[.]local\b|[.]internal\b',s),p
    for href in re.findall(r'\]\(([^ )\n]+)\)',s):
        if href.startswith('https://'):
            continue
        assert (p.parent / href.split('#')[0]).is_file(),(p,href)
        internal+=1
    text=re.sub(r'https?://\S+','',s)
    output_words.update(words(text))
print('OK',internal,'local links and balanced display/inline math delimiters')
inputs=0
hits=set()
for name in folders:
    for path in (repo/name/'build').rglob('*.tex'):
        rel=path.relative_to(repo).as_posix()
        if rel not in objects:
            continue
        tex=verify(rel)
        inputs+=1
        hits.update(output_words.intersection(words(tex)))
print('Scanned',inputs,'revision-matched TeX files. Plain 16-word consecutive matches',len(hits))
if hits:
    for match in sorted(hits)[:6]:
        print('Match location', [(p.name,i) for p in files for i,line in enumerate(p.read_text().splitlines(),1) if match in words(line)])
    raise ValueError('inspect possible quoting')
for file,expected in [('Deficit',5),('Crossing',1)]:
    code=Path('work',file+'.lean').read_text()
    log=Path('work',file+'.log').read_text()
    assert not re.search(r'\b(sorry|admit|axiom|unsafe)\b',code)
    assert len(log.splitlines())==expected
    assert all(s.endswith('depends on axioms: [propext, Classical.choice, Quot.sound]') for s in log.splitlines())
print('OK logs for 6 kernel checks. Only propext, Classical.choice, Quot.sound.')
print('PASS')
