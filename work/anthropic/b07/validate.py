"""Run from the scan directory with python3 -I -B work/validate.py."""
from collections import Counter
from pathlib import Path
import re
import runpy

def check(cond, label):
    if not cond:
        raise ValueError(label)

def words(s):
    return re.findall(r"[a-z]+", s.lower())

def blocks(s, k=16):
    w = words(s)
    return set(zip(*(w[j:] for j in range(k))))

libdir = Path.home() / 'ym4d-runs' / 'math-tools'
lib = runpy.run_path(str(libdir / 'lib.py'))
index = (libdir/'INDEX.md').read_text()
rev = 'a9d52cd52f439085d5bcb306a8c318cd258878e9'
rows = [s.split('\t') for s in Path("papers.tsv").read_text().splitlines()]
note = {}
cv = Path('coverage.md').read_text()
lines = cv.splitlines()
items = [x for x in lines if x.startswith('- crypto-notes ')]
check(len(rows) == len(items) == 28, 'row counts')
used = Counter()
for (key, url, title), line in zip(rows, items):
    number = url.rsplit('/',1)[1][:6]
    check(line.startswith(f'- {key} {number} [{title}]({url}) — '), 'row '+number)
    check(number not in note and 'CHECKED' in line and 'PROVED' in line, 'reading '+number)
    note[number] = url.replace('/tree/main/', '/blob/'+rev+'/')
    linked = re.findall(r'\]\(tools/([a-z0-9-]+)\.md\)',line)
    check(linked, 'no link '+number)
    used.update(linked)
    for stem in linked:
        check(note[number]+'/' in Path('tools',stem+'.md').read_text(), 'source '+stem)
check(sum(x.startswith("RESULT:") for x in lines) == 1 and lines[-1].startswith(
    'RESULT: 28 papers in the list, 28 read, 0 not opened, 37 tools kept, 4 worth trying'), 'last line')
print(len(rows), 'input rows have exact id, title, link and disambiguating number')
manifest = {p:(sha,int(size)) for p,sha,size in (s.split('\t') for s in Path('work/sources.tsv').read_text().splitlines())}
check(len(manifest)==340, 'manifest')
paths = sorted(Path('tools').glob('*.md'))
check(len(paths)==37 and used==Counter(p.stem for p in paths), 'coverage links')
alltexts = [cv]
statuses = Counter()
for path in paths:
    m, body = lib['read'](path)
    header = body.split('---\n',2)[1].splitlines()
    check([x.split(':',1)[0] for x in header] == lib['FIELDS'], path.name+' fields')
    check(all(': ' not in v for v in m.values()), path.name+' metadata')
    check(m['found']=='2026-12-22' and 'Codex' in m['checked'], path.name+' audit')
    check(re.findall('^## (.*)$',body,re.M)==['Statement','Why it works','Limits','Tried on'],path.name+' headings')
    check('Yang–Mills' in body and 'CHECKED' in body and body.count('$')%2==0,path.name+' body')
    check(body.count('$$')%2==0,path.name+' display math')
    check('tools/'+path.name+')' not in index, path.name+' existing key')
    statuses[m['status']]+=1
    match = re.search(r'/notes/(\d{6})-[a-z0-9-]+/tex/([^/# ]+\.tex)#L(\d+)-L(\d+) ',m['source'])
    check(match is not None,path.name+' anchor')
    n,filename,lo,hi=match.groups()
    check(m['source'].startswith(note[n]+'/tex/'),path.name+' version')
    def locate(name,lo,hi):
        rel = str(int(n))+'/'+name
        check(rel in manifest,path.name+' missing file '+rel)
        p = Path('work',rel)
        check(p.stat().st_size==manifest[rel][1] and 1 <= int(lo) <= int(hi) <= len(p.read_text().splitlines()),path.name+' lines '+rel)
    locate(filename,lo,hi)
    for name,a,b in re.findall(r'([\w-]+\.tex) lines (\d+)–(\d+)',m['source']):
        locate(name,a,b)
    alltexts.append(body)
print(len(paths),'cards accepted by library reader, exact fields and sections',dict(statuses))
print('Each linked from the right reading row, with a distinct key and in-range source lines')
for p in [Path('coverage.md')]+paths:
    for link in re.findall(r'\]\(([^)]+)\)',p.read_text()):
        if not link.startswith('https://'):
            check((p.parent/link.split('#')[0]).exists(), p.name+' broken link '+link)
for name in ('lean-02.log','window-05.log'):
    log=Path('work',name).read_text()
    check('error' not in log and 'sorryAx' not in log and 'axioms' in log,name)
    check(all(a in {'Classical.choice','propext','Quot.sound'} for s in re.findall(r'axioms: \[([^]]*)\]',log) for a in s.split(', ')), name+' axioms')
for source in Path('work').glob('*.lean'):
    check(not re.search(r'\b(sorry|admit|native_decide|axiom)\b',source.read_text()),source.name)
print('All local links resolve, passing kernel logs contain only standard axioms')
combined = '\n'.join(alltexts)
check('~' not in combined and '/Volumes/' not in combined, 'absolute paths')
strings = blocks(combined)
for key in manifest:
    check(not strings.intersection(blocks((Path('work')/key).read_text())),key+' reused text')
print('No matching 16-word English runs in the TeX and the authored Markdown')
print('PASS')
