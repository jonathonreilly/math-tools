"""From the batch directory pass the read-only math tools directory as argument."""
import ast
import hashlib
import re
import runpy
import sys
from collections import Counter
from pathlib import Path
import fitz

def require(ok, detail):
    if not ok:
        print("FAILED",detail,flush=True)
        raise SystemExit(1)

def phrases(t):
    w=re.findall(r"[^\W\d_]+",t.casefold())
    return set(zip(*(w[i:] for i in range(16))))

def digest(f):
    return hashlib.sha256(f.read_bytes()).hexdigest()

lib=Path(sys.argv[1])
reader=runpy.run_path(str(lib/"lib.py"))
index=(lib/"INDEX.md").read_text()
for name in ("TEMPLATE.md","INDEX.md","lib.py"):
    print("Reference",name,digest(lib/name))
coverage=Path("coverage.md").read_text()
data=[line.split("\t") for line in Path("papers.tsv").read_text().splitlines()]
rows=Path("work/manifest.txt").read_text().splitlines()
lines=[l for l in coverage.splitlines() if l.startswith("- `gh:")]
require(len(lines)==len(data)==len(rows)==25,"paper count")
require(len(set(row[0] for row in data))==len(data),"identifiers")
documents=sorted(Path("tools").glob("*.md"))
links=set(re.findall(r"\]\((tools/[a-z0-9-]+\.md)\)",coverage))
require(links==set(map(str,documents)),"unlinked tools or dangling links")
finder=coverage.split("## Find a tool by the step you need")[1].split("## Which estimates survived")[0]
listed=re.findall(r"\]\((tools/[a-z0-9-]+\.md)\)",finder)
require(sorted(listed)==sorted(map(str,documents)),"finder missing or duplicate entry")
print("Task finder indexes each of",len(listed),"tools once")
for path in re.findall(r"\]\(((?:tools|work)/[^)]+)\)",coverage):
    require(Path(path).is_file(),path)
kinds=Counter()
status=Counter()
picks=set()
docs={}
headers=["Statement","Why it works","Limits","Tried on"]
for f in documents:
    m,t=reader['read'](f)
    require(list(m)==reader["FIELDS"],f)
    require([x.partition(": ")[0] for x in t.split("---\n")[1].splitlines()]==reader['FIELDS'],f)
    require(re.findall(r"^## (.*)$",t,re.M)==headers,f)
    require(m["found"]=="2026-12-28" and "CHECKED" in m["checked"],f)
    require("Yang–Mills (2026-12-28)" in t and "ARGUED" in t,f)
    require(t.count(r"\[")==t.count(r"\]") and t.count("$")%2==0,f)
    require(not (lib/f).exists() and m["name"] not in index,"library collision "+f.name)
    require(any(u in m["source"] for _,u,_ in data) and re.search(r"§|p\.|pp\.",m["source"]),f)
    if re.search(r"Worth (trying|testing)",t):
        picks.add(f.stem)
    kinds[m['kind']]+=1
    status[m['status']]+=1
    docs[f]=(m,t)
print("Tools accepted by library reader",len(documents),dict(sorted(kinds.items())))
print("Entry status",dict(status))
print("No duplicate library filenames or identical titles found")
length=0
hashes=set()
for i,((ident,url,title),item,line) in enumerate(zip(data,rows,lines),1):
    head=f"- `{ident}` [{title}]({url}) — "
    require(line.startswith(head) and coverage.count(ident)==1,ident)
    n,id2,commit,sha,pg,chars,*_=item.split()
    f=Path(f"work/{i:02}/paper.pdf")
    require([n,id2]==[str(i),ident] and "/blob/"+commit+"/" in url and digest(f)==sha,f)
    require(set(f.parent.iterdir())=={f},f)
    hashes.add(sha)
    with fitz.open(f) as pdf:
        pages=[page.get_text() for page in pdf]
        require(len(pages)==int(pg) and sum(map(len,pages))==int(chars)>0,f)
        length+=len(pages)
    section=line[len(head):]
    require("PROVED" in section or "CHECKED" in section,ident)
    cites={p for p,(m,t) in docs.items() if url in m['source']}
    targets=set(map(Path,re.findall(r"\]\((tools/[^)]+)\)",section)))
    require(targets and targets<=cites,ident)
    source_words=phrases(" ".join(pages))
    for p in cites:
        body=docs[p][1].split("---\n",2)[-1]
        require(not (source_words & phrases(body+" "+section)),f"16-word match {i} {p}")
require(len(hashes)==len(data),"distinct downloads")
print('Verified PDF commitments, titles in coverage, digests and extraction lengths',len(hashes),'PDFs',length,'pages')
print('No 16-word match detected in compared tool bodies or method lines against extracted source text')
for name,log,count in (("Visibility","visibility",5),("Periodic","periodic",3),("Bands","bands",8),("FiniteDual","finite-dual",25)):
    path=Path("work/"+name+".lean")
    s=path.read_text()
    r=Path("work/"+log+".log").read_text().splitlines()
    require(not re.search(r'\b(sorry|admit|axiom|native_decide|unsafe)\b',s),path)
    names=re.findall(r"^theorem (\w+)",s,re.M)
    require(len(r)==len(names)==count,path)
    for th,row in zip(names,r):
        start=f"'{name}.{th}' "
        require(row.startswith(start) and row[len(start):] in ("does not depend on any axioms","depends on axioms: [propext, Classical.choice, Quot.sound]"),path)
    print(name,count,'receipts',digest(path))
cert=Path("work/FiniteDual.lean").read_text()
chains=re.findall(r"^theorem box\d+ : chain (\d+) (\d+) (\[.*?\]) = true := by decide \+kernel$",cert,re.M)
xs=[0]
for stop,start,ys in chains:
    require(int(start)==xs[-1],"chain join")
    xs.extend(ast.literal_eval(ys))
    require(int(stop)==xs[-1],"chain endpoint")
require(len(xs)==278 and xs[-1]==200000 and all(a<b for a,b in zip(xs,xs[1:])),"interval union")
require(xs[1:]==list(map(int,Path("work/endpoints.txt").read_text().split(','))),"endpoint transfer")
print('Verified chain joins covering [0,20] in 277 exact intervals')
result=coverage.strip().splitlines()[-1]
require(result.startswith(f"RESULT: {len(data)} papers listed, {len(rows)} read, 0 not opened, {len(documents)} tools kept, {len(picks)} worth trying"),"result counts")
require(set(result.split("(")[1].split(")")[0].split(", "))==picks,"shortlist")
for p in [Path("coverage.md"),*documents,*Path("work").glob("*.*")]:
    if p.is_file():
        s=p.read_text()
        require(str(Path.home()) not in s and str(Path.cwd()) not in s and "\x00" not in s,p)
print("PASS",result)
