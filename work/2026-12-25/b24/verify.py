"""Run from the batch directory with python3 -I -B work/verify.py LIBRARY."""
from collections import Counter
from pathlib import Path
import hashlib
import re
import resource
import runpy
import sys

resource.setrlimit(resource.RLIMIT_CPU,(100,105))
library = Path(sys.argv[1])
parser = runpy.run_path(str(library / "lib.py"))
sources = [line.split('\t') for line in Path("papers.tsv").read_text().splitlines()]
cover = Path("coverage.md").read_text()
byline = [s for s in cover.splitlines() if s.startswith("- [2612.")]
assert len(byline) == len(sources) == len({row[0] for row in sources}) == 25
fetch = Path("work/fetch.log").read_text().splitlines()
entries = sorted(Path("tools").glob("*.md"))
assert len(entries) == 29
outcomes = Counter()
bodies = {}
source_tools = {}
paths = {Path("coverage.md"):cover}
labels = ["## Statement","## Why it works","## Limits","## Tried on"]
for path in entries:
    meta, full = parser["read"](path)
    front, body = full[4:].split("\n---\n", 1)
    assert list(meta) == [x.partition(":")[0] for x in front.splitlines()] == parser["FIELDS"], path
    assert re.findall(r"^## .+$", body, re.M) == labels, path
    assert meta['found']=="2026-12-26" and "CHECKED" in meta["checked"], path
    assert not (library / path).exists(), path
    assert "Yang–Mills" in body.split(labels[-1])[-1], path
    ids = re.findall(r"https://arxiv\.org/pdf/(2612\.[0-9]{5})v1\b",meta['source'])
    assert ids and set(ids) <= {r[0] for r in sources}, path
    assert re.search(r"(?:§|pp?\. )",meta["source"]), path
    for doc in ids:
        source_tools.setdefault(doc,set()).add(path)
    outcomes[meta['status']] += 1
    paths[path] = full
    bodies[path] = body
    print("PASS library reader, fields, sections and new filename",path,meta['status'])
print("Source status totals",dict(outcomes))
assert set(source_tools)=={r[0] for r in sources}-{"2612.41221"}
def chunks(s):
    wordlist = re.findall(r"\w+",s.casefold())
    return (tuple(wordlist[i:i+16]) for i in range(len(wordlist)-15))
pages_total = 0
for (doc,link,title),line in zip(sources,byline):
    prefix = f"- [{doc}]({link}) {title} — "
    assert line.startswith(prefix) and len(line)>len(prefix)+25, doc
    for path in re.findall(r"\]\((tools/[^)]+\.md)\)",line):
        assert Path(path) in source_tools[doc], (doc,path)
    suffix = doc[-5:]
    d = Path("work") / suffix
    digest = hashlib.sha256((d/"paper.pdf").read_bytes()).hexdigest()
    records = [r for r in fetch if r.startswith(suffix+" ") and r.endswith(digest)]
    assert len(records)==1 and "['"+doc+"v1']" in records[0], doc
    pages = int(records[0].split()[1])
    extracted = (d/"read.txt").read_text()
    assert re.findall(r"^@@ (\d+)$", extracted, re.M)==[str(i+1) for i in range(pages)],doc
    assert doc+"v1" in extracted and pages>0
    pages_total += pages
    text = line[len(prefix):]+"\n"+"\n".join(bodies[x] for x in sorted(source_tools.get(doc,set())))
    phrases = set(chunks(text))
    assert not any(gram in phrases for gram in chunks(extracted)), doc
    print("PASS coverage, v1, PDF digest, extraction order, 16-token overlap screen excluding supplied metadata",doc,pages)
print("Total PDF pages",pages_total)
linked = set()
count = 0
for path, full in paths.items():
    for href in re.findall(r"\]\(([^) \n]+)\)",full):
        if href.startswith("https://"):
            continue
        target = path.parent / href
        assert target.resolve().is_relative_to(Path.cwd()) and target.is_file(),(path,href)
        if href.startswith("tools/"):
            linked.add(Path(href))
        count += 1
assert linked==set(entries)
print("PASS local link targets",count,"all tools linked",len(linked))
allowed = {"propext","Classical.choice","Quot.sound"}
used = set()
checked = 0
for lean in sorted(Path("work").glob("*.lean")):
    code = lean.read_text()
    assert not re.search(r"\b(?:sorry|admit|axiom|unsafe|native_decide)\b",code)
    log = lean.with_suffix(".log").read_text()
    expected = re.findall(r"^#print axioms (\w+)$",code,re.M)
    found = []
    for row in log.splitlines():
        record = re.fullmatch(r"'(\w+)' (?:does not depend on any axioms|depends on axioms: \[([^]]+)\])",row)
        assert record,lean
        found.append(record[1])
        if record[2]:
            used.update(record[2].split(", "))
    assert expected and found==expected,lean
    checked += len(found)
    print("PASS saved Lean receipt",lean,", ".join(found))
assert used == allowed
print("PASS Lean receipts", checked, "axiom lists checked, union", sorted(used))
summary = f"RESULT: {len(sources)} papers listed, {len(byline)} read, 0 not opened, {len(linked)} tools kept, 2 worth trying on the gap estimate (return-trace, transfer-residues)."
assert cover.splitlines()[-1] == summary
print("PASS tally",summary)
