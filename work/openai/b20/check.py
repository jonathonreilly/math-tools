"""Read-only validation of the local harvest against the release and library."""
from pathlib import Path
import re
import runpy
import subprocess

root = Path.cwd()
lib = Path.home() / 'ym4d-runs' / 'math-tools'
src = lib.parent / 'sources' / 'openai-math'
readers = runpy.run_path(str(lib / 'lib.py'), run_name='library_reader')
pin = '25d68c071b4859f800ddbe07a3d51f37830104d2'
remote = 'https://github.com/openai/math/blob/' + pin + '/'
def git(*args):
    return subprocess.check_output(['git','--no-optional-locks','-C',src,*args],text=True)
assert git('rev-parse','HEAD').strip() == pin
assert not git('status','--short','--untracked-files=no','--','preprints')
tracked = set(git('ls-tree','-r','--name-only',pin,'--','preprints').splitlines())
cov = Path('coverage.md').read_text()
rows = [line.split('\t') for line in Path('papers.tsv').read_text().splitlines() if line.strip()]
lines = [line for line in cov.splitlines() if re.match(r'^- [0-9]+ \[',line)]
assert len(lines)==len(rows)==14
assert len(set(row[0].split()[0] for row in rows))==10
assert len(set(row[1] for row in rows))==14
print('Release',pin)
url_for = {}
for row, line in zip(rows,lines):
    fam, path, name = row
    assert path in tracked, path
    assert line.startswith('- '+fam.split()[0]+' ['+name+']('+remote+path+') — PROVED'), path
    tex = sorted((src/Path(path).parent/'build').rglob('*.tex'))
    assert tex and any((p.name in ('main.tex','paper.tex') for p in tex)), path
    ids = re.findall(r'\]\(tools/([a-z0-9-]+\.md)\)',line)
    assert ids
    for key in ids:
        assert key not in url_for,key
        url_for[key] = remote+path
    print(fam.split()[0],Path(path).name,'TeX files',len(tex),'cards',len(ids))
papers = list(Path('tools').glob('*.md'))
assert set(p.name for p in papers)==set(url_for)
index = (lib/'INDEX.md').read_text()
upgrades = [p.name for p in papers if '(tools/'+p.name+')' in index]
print('Library names reused',sorted(upgrades))
assert sorted(upgrades)==['backward-intertwiner.md','peaking-extensions.md','prefix-inverse.md','small-cocycle.md']
derived=set()
for p in sorted(papers):
    meta,txt=readers['read'](p)
    assert list(meta)==readers['FIELDS'],p
    assert [s.partition(':')[0] for s in txt.split('---\n')[1].strip().splitlines()]==readers['FIELDS'],p
    assert re.findall(r'^## (.*)$',txt,flags=re.M)==['Statement','Why it works','Limits','Tried on'],p
    assert 'Yang–Mills (2026-12-22)' in txt and 'CHECKED' in txt,p
    assert meta['source'].startswith(url_for[p.name]+' §'),p
    assert meta['found']=='2026-12-22',p
    assert txt.count(r'\[')==txt.count(r'\]') and txt.count('$')%2==0,p
    if meta['status']=='conditional':
        derived.add(p.name)
    else:
        assert meta['status']=='proved' and 'PROVED' in txt,p
    print(p.name,meta['kind'],meta['status'],'OK')
assert len(papers)==31 and derived=={'channel-superlevels.md','perron-labels.md'}
for p in papers+[Path('coverage.md')]+list(Path('work').glob('*')):
    if not p.is_file():
        continue
    txt=p.read_text()
    assert str(Path.home()) not in txt and str(root) not in txt,p
    if p.suffix != '.md':
        continue
    for target in re.findall(r'\[[^\]\n]*\]\(([^)\n]+)\)',txt):
        if target.startswith('https://'):
            continue
        f,_,frag=target.partition('#')
        loc=(p.parent/f).resolve() if f else p.resolve()
        assert loc.is_file() and loc.is_relative_to(root),(p,target)
        if frag:
            assert frag=='quantitative-test' and '## Quantitative test' in loc.read_text()
assert cov.splitlines()[-1].startswith('RESULT: 14 papers listed, 14 read, 0 not opened. 31 tools kept')
for lean,log,count in [('channels.lean','lean-3.log',8),('endpoints.lean','endpoints.log',5),('veto.lean','veto.log',3)]:
    source=(Path('work')/lean).read_text()
    output=(Path('work')/log).read_text()
    assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe)\b',source),lean
    assert len(re.findall('^theorem ',source,re.M))==source.count('#print axioms ')==count
    assert len(output.splitlines())==count and all(line.endswith('[propext, Classical.choice, Quot.sound]') for line in output.splitlines()),log
print('Final Lean logs match 16 checked declarations. Earlier development logs excluded.')
print('OK. 14 pinned manuscript paths, 10 families, 31 entries accepted by library parser, 4 upgrades, 2 local extensions. All local links resolved.')
