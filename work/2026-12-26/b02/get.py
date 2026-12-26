from pathlib import Path
import re, hashlib, zipfile, subprocess as sp, sys
base=Path('work')
def fetch(key,url,name):
    file=base/key/name
    if file.exists(): return file
    file.parent.mkdir()
    sp.run(['curl','--proto','=https','--max-time','45','--retry','2','--max-filesize','45000000','-fsSL',url,'-o',str(file)],check=True)
    return file
for row in Path('papers.tsv').read_text().splitlines():
    id,url,title=row.split('\t')
    assert re.fullmatch(r'https://hexagonmath\.org/2612\.083\d\dv1',url)
    k=id[-4:-2]
    try:
        page=fetch('probe' if k=='42' else k+'page',url,'landing').read_text()
        endpoint='/src/'+id.split(':')[1]
        if ('href="'+endpoint+'"') not in page: raise ValueError("no source link")
        z=fetch(k+'src','https://hexagonmath.org'+endpoint,'source')
        sha=hashlib.sha256(z.read_bytes()).hexdigest()
        with zipfile.ZipFile(z) as pack:
            tex=[i for i in pack.infolist() if i.filename.endswith('.tex')]
            if not tex or sum(i.file_size for i in tex)>15000000: raise ValueError("size or missing tex")
            for j,i in enumerate(sorted(tex,key=lambda x:-x.file_size)):
                (base/(k+('' if j==0 else '-'+str(j))+'.tex')).write_text(pack.read(i).decode(errors='replace'))
            print(k,len(tex),sum(i.file_size for i in tex),sha,flush=True)
    except Exception as e: print(k,'ERROR',str(e)[:90],flush=True)
