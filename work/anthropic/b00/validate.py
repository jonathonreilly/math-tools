"""Read-only validation. Pass the path to the library's lib.py as the sole argument."""
from pathlib import Path
import re
import runpy
import sys
import hashlib
import yaml

def require(test, note):
    if not test:
        raise ValueError(note)

lib = runpy.run_path(sys.argv[1])
root = Path.cwd()
cov = Path("coverage.md").read_text()
rows = [r.split("\t") for r in Path("papers.tsv").read_text().splitlines() if r.strip()]
require(len(rows)==8 and all(len(row)==3 for row in rows), "TSV shape")
for key, url, title in rows:
    require(cov.count(f"- **{key}** · ")==1, key)
    require(url.split(" and ")[0] in cov or key=="flt" and "PROOF-PATH.md" in cov, "source URL "+key)
require(len(re.findall(r'^  - \*\*lattices/[1-4]\*\*',cov,re.M))==4, "lattice ids")
survey = Path("work/survey/source.txt").read_text()
pairs = re.findall(r"^([89]\.\d+\.\d+) (\d{3}) ·",survey,re.M)
reg = re.findall(r"^\| (\d{3}) \| ([89]\.\d+\.\d+) \|",cov,re.M)
require(len(reg)==38 and reg==[(x,y) for y,x in pairs],"survey family register")
print(len(rows),"TSV rows, 4 split lattice titles,",len(reg),"survey families in source order")

cards = sorted(Path("tools").glob("*.md"))
names = set()
kinds = set()
for p in cards:
    m,t = lib["read"](p)
    front = t.split("---\n")[1]
    require([v.split(":",1)[0] for v in front.splitlines()]==lib["FIELDS"],p.name+" field order")
    d = yaml.safe_load(front)
    require({k:str(v) for k,v in d.items()}==m,p.name+" YAML disagreement")
    require(m["name"] not in names,p.name+" duplicate")
    names.add(m["name"])
    kinds.add(m["kind"])
    require(m["found"]=="2026-12-22" and "https://" in m["source"],p.name+" source")
    require(re.findall(r"^## (.*)$",t,re.M)==["Statement","Why it works","Limits","Tried on"],p.name+" sections")
    tried = t.split("## Tried on")[1]
    require("Yang–Mills" in tried and "2026-12-22" in tried,p.name+" application")
    require(re.search(r"\b(PROVED|CITED|CHECKED|ARGUED)\b",t.split("## Why it works")[0]),p.name+" status")
    require(cov.count("("+str(p)+")")>=2,p.name+" source register or functional index")
print(len(cards),"unique tool names across",len(kinds),"kinds accepted by lib.read and YAML with all fields and sections")
require(len(re.findall(r"^\| [1-7] \| ",cov,re.M))==7,"priority count")
require(cov.count("RESULT:")==1 and cov.splitlines()[-1].startswith("RESULT: 8 TSV rows covering 11") and f"{len(cards)} tools kept" in cov.splitlines()[-1],"result")
links = 0
for p in [Path("coverage.md"),Path("transfer-test.md"),Path("work/checkpoint.md"),*cards]:
    t = p.read_text()
    require(t.count("$")%2==0 and t.count(r"\[")==t.count(r"\]"), p.name+" math delimiters")
    for link in re.findall(r"\]\(([^)\n]+)\)",t):
        if link.startswith("https://"):
            continue
        target = (p.parent/link.split("#")[0]).resolve()
        require(target.is_relative_to(root) and target.is_file(),p.name+" link "+link)
        links += 1
print(links,"local links resolve and the final count agrees with the directory")
cp = Path("work/checkpoint.md").read_text()
for p in [Path("papers.tsv"),*Path("work").glob("*/source.html"),Path("work/vp/source.pdf")]:
    require(hashlib.sha256(p.read_bytes()).hexdigest() in cp,p.name+" digest")
print("5 input and source digests match the checkpoint")
lean = {"Transfer":"init","Alternatives":"moves-1","Angle":"angle-1","Moments":"moments-3"}
count = 0
for key,run in lean.items():
    p = Path(f"work/{key}.lean")
    t = p.read_text()
    log = Path("work/lean-"+run+".log")
    s = log.read_text()
    require(log.stat().st_mtime_ns>=p.stat().st_mtime_ns,key+" log predates source")
    require(not re.search(r"\b(sorry|axiom|admit|unsafe|native_decide)\b",t),key+" source contains unchecked step")
    require(not re.search(r"error|warning|sorryAx",s),key+" log")
    thms = re.findall(r"^theorem (\w+)",t,re.M)
    require(len(thms)==len(s.splitlines()),key+" axiom report count")
    for theorem in thms:
        require(re.search(r"\."+theorem+r"' (depends on axioms: \[propext, Classical.choice, Quot.sound\]|does not depend on any axioms)$",s,re.M),key+" "+theorem)
    count += len(thms)
print(count,"kernel reports on final Lean sources, standard axioms or none")
require(count==20,"Lean count")
finite = Path("work/finite-swaps.log").read_text()
require("163/320 positive rational pivots 59" in finite and "Traceback" not in finite,"finite test")
for base in [Path("work"), Path("tools"), Path("coverage.md"), Path("transfer-test.md")]:
    for p in ([base] if base.is_file() else base.rglob("*")):
        if p.is_file() and p.suffix in {".txt",".md",".lean",".log",".py",".html"}:
            t = p.read_text()
            require(str(Path.home()) not in t and str(root) not in t, p.name+" local paths")
print("Finite test log verified. No local account or workspace path found in generated text.")
print("PASS")
