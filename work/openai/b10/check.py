"""Validate the deliverables against the supplied release and read-only parser."""
import collections
import pathlib
import re
import runpy
import subprocess
import sys

Path = pathlib.Path
root = Path(__file__).resolve().parents[1]
library = Path.home() / 'ym4d-runs' / 'math-tools'
source = Path.home() / 'ym4d-runs' / 'sources' / 'openai-math'
revision = '25d68c071b4859f800ddbe07a3d51f37830104d2'
prefix = f'https://github.com/openai/math/blob/{revision}/'
parser = runpy.run_path(str(library / 'lib.py'), run_name='read_only_library')
assert sys.flags.isolated and sys.dont_write_bytecode
assert not sys.flags.optimize

def git(*args):
    return subprocess.check_output(['git', '-C', source, *args], text=True)
assert git('rev-parse', 'HEAD').strip() == revision
tree = set(git('ls-tree', '-r', '--name-only', revision, '--', 'preprints').splitlines())
rows = [line.split('\t') for line in (root/'papers.tsv').read_text().splitlines()]
doc = (root/'coverage.md').read_text()
lines = [s for s in doc.splitlines() if re.match(r'^- \d+ · ', s)]
assert len(lines) == len(rows) == len(set(s[1] for s in rows))
allowed = {}
for line, (family, name, title) in zip(lines, rows):
    id_ = family.split()[0]
    url = prefix + name
    allowed[url] = id_
    assert name in tree and line.startswith(f'- {id_} · [{title}]({url}) — ')
    assert 'PROVED' in line and '(tools/' in line
    sources = list((source / name).parent.rglob('*.tex'))
    assert any(f.relative_to(source).as_posix() in tree for f in sources)
print('Edition', revision)
print('Listed titles, source trees, pinned paths and coverage lines matched', len(rows))
print('Family counts', sorted(collections.Counter(allowed.values()).items()))

def local_links(docpath):
    for link in re.findall(r'\]\(([^)\n]+)\)', docpath.read_text()):
        if link.startswith('https://'):
            continue
        path, _, slug = link.partition('#')
        path = (docpath.parent / path).resolve() if path else docpath.resolve()
        assert path.is_relative_to(root) and path.is_file(), link
        if slug:
            assert slug in [re.sub(r'[^a-z0-9 -]','',h.lower()).replace(' ','-')
                            for h in re.findall(r'^#+ (.+)$',path.read_text(),re.M)], link

files = sorted((root / 'tools').glob('*.md'))
counts = collections.Counter()
existing = []
versions = set()
for f in files:
    meta, body = parser['read'](f)
    assert list(meta) == parser['FIELDS']
    assert body.splitlines()[10] == '---'
    assert re.findall(r'^## (.+)$',body, re.M) == ['Statement','Why it works','Limits','Tried on']
    assert meta['found'] == '2026-12-22' and meta['checked'].startswith('CHECKED')
    assert 'Yang–Mills mass gap (2026-12-22)' in body and 'ARGUED' in body
    assert 'CHECKED' in body.split('## Statement')[1]
    citations = re.findall(r'\[Family (\d+), ([^]]+)\]\(([^)]+)\)', meta['source'])
    assert citations
    for ident, loc, url in citations:
        assert allowed[url] == ident and '§' in loc
        versions.add(url)
    assert '](tools/'+f.name+')' in doc
    assert body.count(r'\[') == body.count(r'\]') and body.count('$') % 2 == 0
    if (library/f.relative_to(root)).is_file():
        existing.append(f.name)
    local_links(f)
    counts[meta['status']] += 1
assert versions == set(allowed)
assert existing == ['pin-polynomial.md']
assert counts == {'proved': 28, 'conditional': 2}
assert len(files) == 30 and '30 tools kept' in doc.splitlines()[-1]
assert doc.rstrip().splitlines()[-1].startswith('RESULT: 14 listed, 14 read')
assert doc.count('RESULT:') == 1
local_links(root/'coverage.md')
for x in [root/'coverage.md', *files, *(root/'work').glob('*.lean'), *(root/'work').glob('*.log')]:
    assert str(Path.home()) not in x.read_text()
print('Library parser accepted', len(files), 'entries', sorted(counts.items()))
print('Reused library names', existing)
print('All local links, anchors and front-matter citations resolved against inventory.')
for file, log, n in [('Curvature','curvature-final',2),('Pairing','pairing-final',11),
                     ('Triple','triple-clean',6),('Clipping','clipping',9)]:
    data = (root/'work'/(log+'.log')).read_text()
    code = (root/'work'/(file+'.lean')).read_text()
    assert not re.search(r'error:|warning:|sorryAx',data)
    assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',code)
    assert len(re.findall('^#print axioms ',code,re.M)) == n
    assert len(data.strip().splitlines()) == n
    assert all('does not depend on any axioms' in l or
               l.endswith('[propext, Classical.choice, Quot.sound]') for l in data.splitlines())
    print(file, n, 'declarations in final Lean log')
print('Inventory checks passed. These are bookkeeping checks, not mathematical verification.')
