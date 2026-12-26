from pathlib import Path
import subprocess
import re, hashlib,zipfile,time,sys
def fetch(d,url):
    if d.exists():
        return d.read_bytes()
    if not d.parent.exists():d.parent.mkdir(parents=True)
    assert not list(d.parent.iterdir())
    data=subprocess.run(["curl","-q","-fsSL","--proto","=https","--max-time","23","--max-filesize","33554432","--retry","1",url],capture_output=True,check=True).stdout
    d.write_bytes(data)
    return data
for row in Path("papers.tsv").read_text().splitlines():
    uid,url,title=row.split("\t")
    ver=uid.split(':')[1]
    assert re.fullmatch(r'2612\.\d{5}v\d',ver) and url=='https://hexagonmath.org/'+ver
    n=ver[5:10]
    if sys.argv[1:] and n not in sys.argv[1:]:continue
    p=Path('work')/n
    try:
        html=fetch(p/'index.html',url)
        assert ('/src/'+ver).encode() in html
        q=p/'source'/'source'
        data=fetch(q,'https://hexagonmath.org/src/'+ver)
        with zipfile.ZipFile(q) as z:
            files=[i for i in z.infolist() if i.filename.lower().endswith('.tex') and i.file_size<8000000]
            assert sum(i.file_size for i in files)<12000000
            for j,i in enumerate(files):
                (p/str(j)).with_suffix('.tex').write_bytes(z.read(i))
            print(n,hashlib.sha256(data).hexdigest(),len(files),sorted([(i.file_size,i.filename.split('/')[-1]) for i in files],reverse=True)[:5],flush=True)
    except Exception as e:
        print(n,type(e).__name__,str(e)[:120],flush=True)
