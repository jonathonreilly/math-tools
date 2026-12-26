"""Compare local manuscripts with the pinned tree without updating the checkout."""
from pathlib import Path
from collections import Counter
import subprocess, hashlib, os

root = Path.home() / 'ym4d-runs' / 'sources' / 'openai-math'
revision = '25d68c071b4859f800ddbe07a3d51f37830104d2'
rows = [line.split('\t') for line in Path('papers.tsv').read_text().splitlines() if line]
paths = [Path(row[1]) for row in rows]
assert all(len(row)==3 for row in rows)
assert all(p.parts[0]=='preprints' and '..' not in p.parts for p in paths)
roots = [str(p.parent) for p in paths]
env = dict(os.environ,GIT_NO_LAZY_FETCH='1',GIT_OPTIONAL_LOCKS='0')
listing = subprocess.check_output(['git','ls-tree','-r','-z',revision,'--',
                                   'README.md','history.md',*roots],cwd=root,env=env)
blobs = {}
for entry in listing.split(b'\0'):
    if not entry:
        continue
    meta,path = entry.split(b'\t',1)
    mode,kind,blob = meta.split()
    if kind==b'blob':
        blobs[Path(os.fsdecode(path))] = blob.decode()
checked = Counter()
totals = Counter()
for p in paths:
    assert p in blobs, str(p)
    print('pdf-link',blobs[p],p)
for p,blob in blobs.items():
    if p.suffix not in ('.tex','.md','.txt','.bib') or 'verification' in p.parts:
        continue
    f = root / p
    if not f.is_file():
        print('unavailable ancillary',p)
        assert p.suffix != '.tex'
        continue
    content = f.read_bytes()
    h = hashlib.sha1(b'blob '+str(len(content)).encode()+b'\0'+content).hexdigest()
    assert h == blob, str(p)
    totals[p.suffix] += 1
    if p.suffix == '.tex':
        checked[p.parts[1]] += 1
    print('matched',h,p)
assert all(checked[p.parts[1]] for p in paths)
print('pinned tree',revision)
print('listed PDFs in tree',len(paths),'distinct source folders with TeX',len(checked))
print('matched blobs by type',dict(totals))
