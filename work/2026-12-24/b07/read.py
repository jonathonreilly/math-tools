from pathlib import Path
from html.parser import HTMLParser
import re,hashlib
class Read(HTMLParser):
 def __init__(self):
  super().__init__()
  self.t=[]; self.skip=0
 def handle_starttag(self,t,a):
  if t in ['style','script','details','title']: self.skip+=1
  if not self.skip and t in ['section','p','li','h2','h1','h3','tr','br','blockquote','header','div']:
   self.t.append('\n'+('## ' if t=='h2' else ''))
 def handle_endtag(self,t):
  if t in ['style','script','details','title']: self.skip-=1
  if not self.skip and t in ['section','p','li','h2','h1','h3','tr','blockquote','div']:self.t.append('\n')
 def handle_data(self,s):
  if not self.skip:self.t.append(s.replace('\n',' '))
for i,l in enumerate(Path('papers.tsv').read_text().splitlines(),1):
 tag,url,title=l.split('\t')
 d=Path("work")/tag
 b=(d/'paper.html').read_bytes()
 sha=(d/'ref.txt').read_text().strip()
 for buf in [b,b[:-1]]:
  if hashlib.sha1(b'blob '+str(len(buf)).encode()+b'\0'+buf).hexdigest()==sha: break
 else: print("MISMATCH",tag);continue
 if buf!=b:(d/'paper.html').write_bytes(buf)
 p=Read();p.feed(buf.decode());p.close()
 assert p.skip==0
 lines=[re.sub(' +',' ',s).strip() for s in ''.join(p.t).splitlines() if s.strip()]
 Path(f'work/{i:02}.txt').write_text('\n'.join(lines)+'\n')
 print(i,sha,len(buf),len(lines),sum(map(len,lines)),tag)
