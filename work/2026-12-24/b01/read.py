from html import unescape
from pathlib import Path
import re, hashlib, csv
for idx, (name,url,title) in enumerate(csv.reader(open('papers.tsv'),delimiter='\t'), 1):
    d = Path(f'work/p{idx:02}')
    b = (d/'paper.html').read_bytes()
    s = b.decode()
    assert unescape(re.search(r'<title>(.*?)</title>',s)[1])==title
    s=s.split('<body>')[1].split('<h2>References')[0]
    s=re.sub(r'<details\b.*?</details>', '', s, flags=re.S)
    s=re.sub(r'<p class="(srcl|firstp)">.*?</p>', '', s,flags=re.S)
    s=re.sub(r'<h[23]>', '\n# ',s)
    s=re.sub(r'<p class="rhead">','\n@ ',s)
    s=re.sub(r'<p class="phead">','\n> ',s)
    s=re.sub(r'</(p|h1|h2|h3|div|li|tr)>','\n',s)
    s=unescape(re.sub(r'<[^>]+>', '', s))
    parts=[re.sub(r'\s+',' ',x.strip()) for x in s.splitlines() if x.strip()]
    with (d/'read.txt').open('w') as f:
        for num,row in enumerate(parts,1):
            print(str(num)+' '+row,file=f)
    print(idx,len(parts),len(s),len(b),hashlib.sha256(b).hexdigest()[:10])
