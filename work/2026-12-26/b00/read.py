from pathlib import Path
import pymupdf as pdf,zipfile,hashlib,re,sys
root=Path("work")
def clean(s):
 return re.sub(r'\s+',' ',s.replace('\xad','').replace('ﬁ','fi').replace('ﬀ','ff').replace('ﬂ','fl').replace('’',"'").replace('ﬃ','ffi'))
def read(n):
 if n==1:
  with zipfile.ZipFile(root/'01z'/'release.zip') as z:
   return z.read('OmoriRay-BSD-Joint-Volume-Cone-c083e31/paper/main.tex').decode().splitlines()
 with pdf.open(root/f'{n:02}p/doc.pdf') as doc:
  return [p.get_text() for p in doc]
if sys.argv[1]=='inventory':
 with open(root/'sources.tsv','w') as f:
  for i,line in enumerate(Path('papers.tsv').read_text().splitlines(),1):
   file=root/('01z/release.zip' if i==1 else f'{i:02}p/doc.pdf')
   pages=read(i)
   print(i,line.split('\t')[0],hashlib.sha256(file.read_bytes()).hexdigest(),len(pages),sep='\t',file=f)
   print(i,len(pages),clean(' '.join(pages[:1]))[:92])
elif sys.argv[1]=='toc':
 for num in sys.argv[2:]:
  n=int(num)
  print('====',n)
  if n>1:
   with pdf.open(root/f'{n:02}p/doc.pdf') as d: 
    toc=d.get_toc()
    if toc:
     print(' | '.join(str(p)+' '+h for dep,h,p in toc if dep==1 or (len(toc)<30 and dep==2)))
     continue
  for i,s in enumerate(read(n),1):
   if n==1:
    if s.startswith(r'\section{'): print(i,s)
   else:
    for line in re.finditer(r'(?m)^(?:Theorem|Proposition|Lemma|Corollary|[1-9][0-9]?\.?\n[A-Z][a-z])[^\n]{2,}',s):
     print(i,line[0][:75])
else:
 for spec in sys.argv[1:]:
  num,sel=spec.split(':',1)
  n=int(num)
  pages=read(n)
  print("====",n)
  if sel.startswith('/'):
   for i,s in enumerate(pages,1):
    for m in re.finditer(sel[1:],s,re.I|re.M):
     print(i,clean(s[m.start():m.end()+65])[:145])
  else:
   for part in sel.split(','):
    b,*e=map(int,part.split('-'))
    for i in range(b,(e or [b])[0]+1):
     print(('p'+str(i)+' ' if n>1 else '')+(clean(pages[i-1]) if n>1 else pages[i-1]))
