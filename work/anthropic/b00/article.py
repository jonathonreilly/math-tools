from html.parser import HTMLParser
from pathlib import Path
import sys, re
class Reader(HTMLParser):
    def __init__(self):
        super().__init__()
        self.active=False
        self.skip=None
        self.buf=[]
    def handle_starttag(self,tag,attrs):
        d=dict(attrs)
        if tag=='article': self.active=True
        if not self.active or self.skip: return
        if tag in ('math','script','style','nav','svg'):
            self.skip=tag
            if tag=='math': self.buf.append(d.get('alttext','?'))
        if tag in ('p','h1','h2','h3','h4','h5','h6','li','tr','blockquote','figcaption','br','dt','dd'): self.buf.append('\x00')
        if tag in ('th','td'): self.buf.append(' | ')
    def handle_endtag(self,tag):
        if tag=='article': self.active=False
        if self.skip==tag: self.skip=None
    def handle_data(self,s):
        if self.active and not self.skip:self.buf.append(s)
for path in sys.argv[1:]:
    p=Path(path)
    r=Reader()
    r.feed(p.read_text())
    ll=[' '.join(s.split()) for s in ''.join(r.buf).split('\x00')]
    ll=[s for s in ll if s]
    print(p,len(ll),sum(map(len,ll)))
    p.with_suffix('.txt').write_text('\n'.join(ll)+'\n')
