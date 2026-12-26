"""Check this batch against local sources and the library reader. Run from the batch directory."""
import hashlib
from pathlib import Path
import re
import runpy
import subprocess
import sys

assert sys.flags.isolated
root = Path.home() / 'ym4d-runs'
source = root / 'sources' / 'openai-math'
library = root / 'math-tools'
rev = '25d68c071b4859f800ddbe07a3d51f37830104d2'
prefix = 'https://github.com/openai/math/blob/' + rev + '/'
rows = [line.rstrip().split('\t') for line in Path('papers.tsv').read_text().splitlines()]
assert len(rows) == 13
pdfs = [path for family, path, title in rows]
assert len(set(pdfs)) == len(pdfs)
folders = [str(Path(path).parent) for path in pdfs]
contents = subprocess.check_output(
    ['git','-C',str(source),'ls-tree','-r','-z',rev,'--',*folders]
).decode()
blobs = {}
for line in contents.split('\0'):
    if not line:
        continue
    head, name = line.split('\t')
    mode, kind, sha = head.split()
    if kind == 'blob':
        blobs[name] = sha
assert all(p in blobs for p in pdfs)
print('PDF targets in pinned git tree', len(pdfs))
tex = [f for f in blobs if '/build/' in f and f.endswith('.tex')]
for folder in folders:
    assert any(f.startswith(folder+'/build/') for f in tex)
for f in tex:
    raw = (source/f).read_bytes()
    assert hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest() == blobs[f], f
print('Matching build TeX blobs', len(tex), 'under', len(folders), 'manuscripts')
main = (source/folders[-1]/'build/paper.tex')
sections = re.findall(r'\\input\{(sections/[^}]+)\}',main.read_text())
counts = [len(re.findall(r'\\subsection\{',(main.parent/(part+'.tex')).read_text()))
          for part in sections]
assert counts == [0,0,0,5,4,0,7,4,0]
lib = runpy.run_path(str(library/'lib.py'),run_name='batch_checker')
report = Path('coverage.md')
doc = report.read_text()
ledger = [s for s in doc.splitlines() if s.startswith('- **')]
assert len(ledger) == len(rows)
card_links = set()
paper_links = set()
for line,(family,path,title) in zip(ledger,rows):
    tag = '- **'+family.split()[0]+'** ['+title+']('+prefix+path+') — '
    assert line.startswith(tag) and len(line)>len(tag)+30 and 'PROVED' in line, title
    paper_links.add(prefix+path)
    links = re.findall(r'\]\((tools/[^)]+\.md)\)',line)
    assert links
    card_links.update(links)
print('Ledger rows in exact input order',len(ledger),'across',len(set(row[0].split()[0] for row in rows)),'families')
cards = sorted(Path('tools').glob('*.md'))
assert {str(card) for card in cards} == card_links and len(cards) == 24
seen = set()
names = set()
for card in cards:
    meta, raw = lib['read'](card)
    assert list(meta)==lib['FIELDS'] and len(raw.split('---\n')[1].splitlines())==len(meta)
    assert meta['found']=='2026-12-22' and meta['checked'].startswith('CHECKED')
    assert 'Yang–Mills (2026-12-22)' in raw and 'ARGUED' in raw and 'PROVED' in raw
    assert re.findall('^## (.*)$',raw,re.M)==['Statement','Why it works','Limits','Tried on']
    assert meta['name'] not in names
    names.add(meta['name'])
    assert not (library/card).exists(), card
    for entry in meta['source'].split(' | '):
        link,location = entry.split(' ',1)
        assert link in paper_links and ('§' in location or 'Appendix' in location), entry
        if link == prefix+pdfs[-1]:
            for section, sub in re.findall(r'(\d+)\.(\d+)',location):
                assert 1<=int(sub)<=counts[int(section)-1], location
        seen.add(link)
        assert any(link in line and '('+str(card)+')' in line for line in ledger), card
assert seen == paper_links
print('Library reader and exact metadata order',len(cards),'unique entries, all tied to their ledger rows')
print('Last manuscript subsection ranges within TeX section counts', counts)
index = doc.split('## Use by operation\n')[1].split('\n## ')[0]
in_index = re.findall(r'\]\((tools/[^)]+\.md)\)',index)
assert len(in_index)==len(cards) and set(in_index)==card_links
assert doc.rstrip().splitlines()[-1].startswith('RESULT: 13 papers listed, 13 read, 0 not opened, 24 tools kept, 3 ')
assert doc.count('RESULT:')==1
for file in cards+[report]:
    raw=file.read_text()
    assert raw.count('$')%2==0 and raw.count('$$')%2==0, file
    assert not any(ord(ch)<32 and ch not in '\n\t' for ch in raw),file
    for url in re.findall(r'\]\(([^)]+)\)',raw):
        if not url.startswith('https://'):
            assert (file.parent/url).is_file(), (file,url)
for file in [report,*cards,*Path('work').glob('*')]:
    if file.is_file() and file.name!='validation.log':
        assert str(Path.home()) not in file.read_text(), file
print('Operation index, local links, math delimiters and RESULT present')
nclaims=0
for name,count in [('Parity',3),('Matchings',4),('Tilt',2)]:
    code=Path('work',name+'.lean').read_text()
    assert not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe)\b',code)
    lines=Path('work',name+'.final.log').read_text().splitlines()
    assert len(lines)==code.count('#print axioms')==count
    assert all(s.startswith("'"+name+'.') and (s.endswith('does not depend on any axioms') or
               s.endswith('depends on axioms: [propext, Classical.choice, Quot.sound]')) for s in lines)
    nclaims+=len(lines)
print('Final Lean axiom reports checked', nclaims, 'across 3 files')
print('PASS')
