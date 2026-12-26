"""Check the batch in place. Pass the read-only library directory as the sole argument."""
from pathlib import Path
from collections import Counter
import csv
import hashlib
import re
import sys

lib = Path(sys.argv[1])
manifest = list(csv.reader(Path("papers.tsv").read_text().splitlines(), delimiter="\t"))
sources = list(csv.reader(Path("work/sources.tsv").read_text().splitlines(), delimiter="\t"))
coverage = Path("coverage.md").read_text()
reading = coverage.split("## Reading record", 1)[1].split("## A test", 1)[0]
rows = [s for s in reading.splitlines() if s.startswith("- ")]
assert len(manifest) == len(sources) == len(rows) == len(set(row[0] for row in manifest))
print("Manifest SHA-256", hashlib.sha256(Path("papers.tsv").read_bytes()).hexdigest())
print("Library index SHA-256", hashlib.sha256((lib/"INDEX.md").read_bytes()).hexdigest())
required = {}
pages = 0
for i, ((identity, url, title), row, (num, tag, sha, size)) in enumerate(zip(manifest,rows,sources),1):
    assert row.startswith(f"- {identity} · [{title}]({url}) — "), identity
    assert coverage.count(f"- {identity} · ") == 1 and "PROVED" in row, identity
    assert int(num) == i and tag == identity, identity
    path = Path("work") / ("01z/release.zip" if i == 1 else f"{i:02}p/doc.pdf")
    assert hashlib.sha256(path.read_bytes()).hexdigest() == sha, identity
    if i > 1:
        pages += int(size)
    else:
        tex = int(size)
    linked = re.findall(r"\]\((tools/[\w-]+\.md)\)", row)
    assert linked and len(set(linked)) == len(linked), identity
    for item in linked:
        required.setdefault(item, []).append(url)
print("Exact manifest rows and source hashes",len(rows),"PDF pages",pages,"TeX lines",tex)

template = (lib / "TEMPLATE.md").read_text()
keys = [line.partition(":")[0] for line in template.split("---\n")[1].splitlines()]
headings = re.findall(r"^## .*$",template,re.M)
names, kinds, statuses, candidates = set(), Counter(), Counter(), set()
files = sorted(Path("tools").glob("*.md"))
assert {str(f) for f in files} == set(required)
for f in files:
    doc = f.read_text()
    m = re.fullmatch(r"---\n(.*?)\n---\n(.*)", doc, re.S)
    assert m and re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", f.stem), f
    lines = m[1].splitlines()
    assert [line.partition(":")[0] for line in lines] == keys, f
    meta = dict(line.split(": ", 1) for line in lines)
    assert all(value.strip() for value in meta.values()) and meta["found"] == "2026-12-26", f
    assert meta["name"] not in names, f
    names.add(meta["name"])
    for key, counts in [("kind",kinds),("status",statuses)]:
        allowed = re.search("^"+key+r": one of: (.*)$", template, re.M)[1].split(" | ")
        assert meta[key] in allowed, f
        counts[meta[key]] += 1
    assert all(url in meta["source"] for url in required[str(f)]), f
    assert re.search(r"(p{1,2}\. \d|lines \d|§\d)",meta["source"]), f
    assert re.findall(r"^## .*$",m[2],re.M) == headings, f
    assert all(s.strip() for s in re.split(r"^## .*$",m[2],flags=re.M)[1:]), f
    tried = doc.split("## Tried on",1)[1]
    assert "Yang–Mills (2026-12-26)" in tried and "CHECKED" in doc, f
    if "worth testing" in tried:
        candidates.add(str(f))
print("Cards",len(names),"status counts",dict(statuses),"kinds",dict(kinds))
original = set(re.findall(r"\]\((tools/[\w-]+\.md)\)",(lib/"INDEX.md").read_text()))
updates = set(required) & original
assert updates == {name for name in required if (lib / name).is_file()}
print("Updates",sorted(updates),"new filenames",len(files)-len(updates))
table = coverage.split("### Eight tools worth trying",1)[1].split("**ARGUED",1)[0]
assert set(re.findall(r"\]\((tools/[\w-]+\.md)\)",table)) == candidates
print("Prioritized",len(candidates),sorted(candidates))
for f in files + [Path("coverage.md")]:
    doc = f.read_text()
    assert not any(ord(c) < 32 and c not in "\t\n" for c in doc), f
    assert doc.count(r"\[") == doc.count(r"\]") and doc.count(r"\(") == doc.count(r"\)"), f
    assert doc.count("$") % 2 == 0, f
    for link in re.findall(r"\]\(([^)]+)\)", doc):
        if link.startswith(("https://","#")):
            continue
        assert (f.parent / link.split("#",1)[0]).is_file(), (f,link)
expected = (f"RESULT: {len(manifest)} papers listed | {len(rows)} read | 0 not opened | "
            f"{len(files)} tools kept ({len(files)-len(updates)} new files and {len(updates)} updates) | "
            f"{len(candidates)} worth trying on Yang–Mills")
assert coverage.count("RESULT:") == 1 and coverage.splitlines()[-1] == expected
for log,number in [("abel",2),("chords",2),("geometric",3),("pressure",3)]:
    lines=Path("work",log+".log").read_text().splitlines()
    assert len(lines) == number and all("axioms" in s and "sorry" not in s and "error" not in s for s in lines)
for f in Path("work").glob("*.lean"):
    assert not re.search(r"\b(sorry|axiom|admit|native_decide)\b",f.read_text()), f
print("Local links, RESULT, four Lean success logs and proof placeholder checks passed")
print("PASS")
