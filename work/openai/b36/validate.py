"""Read-only audit. Supply frozen source directory and library directory, in that order."""
from pathlib import Path
from collections import Counter
import csv, hashlib, re, runpy, subprocess, sys

root, lib = map(Path, sys.argv[1:])
revision = "25d68c071b4859f800ddbe07a3d51f37830104d2"
base = "https://github.com/openai/math/blob/" + revision + "/"
assert subprocess.check_output(["git","-C",root,"rev-parse","HEAD"],text=True).strip() == revision
tree = {}
for rec in subprocess.check_output(["git","-C",root,"ls-tree","-r","-z",revision]).split(b"\0"):
    if rec:
        attrs, path = rec.decode().split("\t",1)
        tree[path] = attrs.split()[-1]
print("Release",revision)
manifest = list(csv.reader(Path("papers.tsv").read_text().splitlines(), delimiter="\t"))
cov = Path("coverage.md").read_text()
rows = re.findall(r"^- (\d{3}) · \[(.+?)\]\((https://[^)]+)\) — (.+)$",cov,re.M)
assert len(rows) == len(manifest)
src_files = set()
for (family,path,title), (identifier,label,url,method) in zip(manifest,rows):
    assert identifier == family[:3] and label == title and url == base+path, identifier
    assert path in tree and len(method)>80
    assert "Pending" not in method
    parent = (root/path).parent
    tex = sorted((parent/"build").rglob("*.tex"))
    assert tex
    src_files.update(tex)
    src_files.add(parent/"README.md")
    print(identifier, "PDF in release tree, local TeX files",len(tex))
src_files.update(root/p for p in ("README.md","history.md","CONTENTS.md"))
for p in sorted(src_files):
    rel = p.relative_to(root).as_posix()
    b = p.read_bytes()
    key = hashlib.sha1(b"blob " + str(len(b)).encode() + b"\0" + b).hexdigest()
    assert tree.get(rel) == key, rel
print("Verified local file contents against release objects",len(src_files))
library = runpy.run_path(str(lib/"lib.py"))
kinds = Counter()
statuses = Counter()
anchors = []
cards = sorted(Path("tools").glob("*.md"))
assert len(cards) == 28
for p in cards:
    meta, data = library["read"](p)
    kinds[meta["kind"]] += 1
    statuses[meta["status"]] += 1
    assert [x.split(":",1)[0] for x in data.split("---\n")[1].splitlines()] == library["FIELDS"]
    assert meta['found'] == "2026-12-26" and meta["checked"].startswith("CHECKED")
    assert re.findall(r"^## (.*)$",data,re.M) == ["Statement","Why it works","Limits","Tried on"]
    assert "Yang–Mills" in data.split("## Tried on")[1]
    assert "(" + p.as_posix() + ")" in cov, p.name
    pair = re.findall(re.escape(base)+r"(\S+\.pdf) \| "+re.escape(base)+r"(\S+\.tex)#L(\d+)-L(\d+)",meta["source"])
    assert pair and len(pair)*2 == meta["source"].count(base), p.name
    for pdf, tex, start, end in pair:
        assert pdf in tree and pdf in {r[1] for r in manifest}
        assert tex in tree and tex.startswith(str(Path(pdf).parent)+"/build/")
        assert (root/tex) in src_files
        assert 1 <= int(start) <= int(end) <= len((root/tex).read_text().splitlines()), tex
        anchors.append((pdf,tex,start,end))
    print(p.stem,meta["status"],len(pair),"pinned ranges")
assert len({a[0] for a in anchors}) == len(rows)
dups = [p.stem for p in cards if (lib/p).is_file()]
assert dups == ["label-purity"],dups
for p in cards+[Path("coverage.md")]:
    data = p.read_text()
    for href in re.findall(r"\]\(([^)]+)\)",data):
        if href.startswith("https://"): continue
        assert (p.parent/href.split("#")[0]).is_file(), (p.name,href)
    for left,right in [(r"\(",r"\)"),(r"\[",r"\]")]:
        assert data.count(left)==data.count(right),p.name
    assert not any(0 <= ord(c)<32 and c not in "\n\t" for c in data)
    assert "~" not in data and "/Volumes/" not in data and "http://" not in data
print("Kinds",dict(kinds))
print("Status",dict(statuses))
print("Links in front matter",len(anchors),"distinct source ranges",len(set(anchors)))
print("Inputs",len(rows),"families",len(set(r[0] for r in rows)),"cards",len(cards),"existing names improved",*dups)
lean = Path("work/Checks.lean").read_text()
log = Path("work/kernel-final.log").read_text()
assert not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe)\b",lean)
names = re.findall(r"^theorem (\w+)",lean,re.M)
assert set(names) == set(re.findall(r"'Reading\.(\w+)' depends on axioms: \[propext, Classical.choice, Quot.sound\]",log))
assert len(names)==12 and len(log.splitlines())==12
more = Path("work/DivisorChecks.lean").read_text()
log2 = Path("work/divisor-kernel.log").read_text()
assert not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe)\b",more)
names2 = re.findall(r"^theorem (\w+)",more,re.M)
assert set(names2) == set(re.findall(r"'DivisorChecks\.(\w+)' depends on axioms: \[propext(?:, Classical.choice, Quot.sound)?\]",log2))
assert len(names2)==7 and len(log2.splitlines())==7
print("Kernel declarations inventoried",len(names)+len(names2))
assert len(re.findall("^RESULT:",cov,re.M)) == 1
assert (len(set(p.stem for p in cards if p.stem in cov.split("worth trying on Yang–Mills (")[-1]))==4)
assert statuses == {"proved":25,"conditional":2,"claimed":1}
assert cov.strip().splitlines()[-1].startswith("RESULT: 12 papers listed, 12 read in TeX, 0 not opened, 28 tools kept")
print("PASS. Manifest, manuscript contents, source ranges, local links, library reader, verification log and result line.")
