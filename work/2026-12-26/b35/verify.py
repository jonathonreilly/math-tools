"""Validate this batch without calling the index builder. Pass the library directory."""
import csv
import hashlib
import re
import runpy
import sys
from collections import Counter
from pathlib import Path

assert sys.flags.isolated == 1
library = Path(sys.argv[1])
parser = runpy.run_path(str(library / 'lib.py'))
coverage = Path('coverage.md').read_text()
rows = list(csv.reader(Path('papers.tsv').read_text().splitlines(), delimiter='\t'))
assert len({row[0] for row in rows}) == len(rows)
links = {row[1]: i for i, row in enumerate(rows, 1)}
assert len(links) == len(rows)
numbered = [line for line in coverage.splitlines() if re.match(r'^\d+\. ', line)]
assert len(numbered) == len(rows)
digests = [line.split() for line in Path('work/download.log').read_text().splitlines()]
pages = [[int(z) for z in line.split()] for line in Path('work/pages.log').read_text().splitlines()]
assert len(digests) == len(pages) == len(rows)

def phrases(text):
    words = re.findall('[a-z]+', text.lower())
    return {' '.join(words[i:i+16]) for i in range(len(words)-15)}

sources = {}
for i, (paper_id, url, title) in enumerate(rows, 1):
    expected = f"{i}. `{paper_id}` [{title}]({url}) — "
    line = numbered[i-1]
    assert line.startswith(expected), i
    method = line[len(expected):]
    assert len(method) > 60 and 'PROVED' in method, i
    folder = Path(f'work/pdfs/{i:02d}')
    pdf = (folder / 'paper.pdf').read_bytes()
    assert pdf.startswith(b'%PDF-')
    assert digests[i-1] == [str(i), str(len(pdf)), hashlib.sha256(pdf).hexdigest()], i
    num, count, chars, shortest = pages[i-1]
    # Preserve CRLF sequences in the page extractor's original character count.
    texts = [(folder / f'{j}.txt').read_bytes().decode('utf-8') for j in range(1, count+1)]
    assert num == i and chars == sum(map(len, texts)) and shortest == min(map(len, texts)) > 0
    sources[i] = phrases('\n'.join(texts))
    assert not phrases(method) & sources[i], i
    print(f'{i:02}  {count:2} pages  matched source, digest, extracted text and row')
print(f'Papers {len(rows)}, pages {sum(x[1] for x in pages)}')

cards = sorted(Path('tools').glob('*.md'))
mentioned = {s for line in numbered for s in re.findall(r'\]\((tools/[^)]+\.md)\)', line)}
assert mentioned == {str(p) for p in cards}
counts = Counter()
from_source = set()
issued = set()
same_names = []
for p in cards:
    m, text = parser['read'](p)
    meta, body = text.split('---\n', 2)[1:]
    assert [line.partition(':')[0] for line in meta.splitlines()] == parser['FIELDS'], p
    assert re.findall(r'^## (.*)$', body, re.M) == ['Statement','Why it works','Limits','Tried on'], p
    assert m['found'] == '2026-12-28' and m['checked'].startswith('CHECKED')
    assert m['name'] not in issued
    issued.add(m['name'])
    assert 'Yang–Mills' in body.split('## Tried on')[1], p
    assert body.count('$') % 2 == 0, p
    assert re.search(r'p{1,2}\. \d', m['source']), p
    urls = re.findall(r'https://\S+', m['source'])
    assert urls and all(url in links for url in urls), p
    for url in urls:
        i = links[url]
        assert '('+str(p)+')' in numbered[i-1], (i,p)
        assert not phrases(body) & sources[i], (i,p)
        from_source.add(i)
    counts[m['status']] += 1
    if (library / p).exists():
        same_names.append(p.name)
    print(p.name, m['kind'], m['status'], 'from', ','.join(str(links[url]) for url in urls))
assert set(range(1, len(rows)+1)) - from_source == {18}
assert 'No card' in numbered[17]
print('Filename overlaps with library',same_names)
print('Reader accepted',len(cards),'cards',dict(counts))
assert counts == Counter({'proved':29,'claimed':2})
for doc in [*cards, Path('coverage.md')]:
    for dest in re.findall(r'\]\(([^)]+)\)', doc.read_text()):
        if not dest.startswith('https://'):
            assert (doc.parent / dest).is_file(), (doc,dest)
for p in [*cards,Path('coverage.md'),*Path('work').glob('*.*')]:
    s=p.read_text()
    assert not any(x in s for x in ('/Users'+'/', '/home'+'/', '/Volumes'+'/')), p
lean = Path('work/lean.log').read_text()
proofs = re.findall(r"^'PaperChecks\.(\w+)'", lean, re.M)
assert len(set(proofs))==15
assert not re.search(r'sorryAx|warning:|error:|native_decide', lean)
assert set(proofs)==set(re.findall(r'^theorem (\w+)', Path('work/Checks.lean').read_text(), re.M))
print('Lean theorem declarations with axiom reports',len(set(proofs)))
result = coverage.splitlines()[-1]
assert result.startswith(f'RESULT: {len(rows)} papers listed, {len(rows)} read, 0 not opened. {len(cards)} tools kept')
print('Local links resolved. RESULT matches inventory. PASS')
