"""From the batch root, run with python3 -I -B work/qa.py LIBRARY.
Uses the library reader only. Does not build or modify the library.
"""
from pathlib import Path
from collections import Counter
import re
import runpy
import sys

library = Path(sys.argv[1])
reader = runpy.run_path(str(library / "lib.py"))
fields = "name does use_when kind field status checked source found".split()
assert reader["FIELDS"] == fields
index = (library / "INDEX.md").read_text()
existing = set(re.findall(r"\]\(tools/([a-zA-Z0-9_.-]+\.md)\)", index))
assert len(existing) == int(re.search(r"(\d+) tools\.", index)[1])
papers = [s.split("\t") for s in Path("papers.tsv").read_text().splitlines()]
coverage = Path("coverage.md").read_text()
rows = [s for s in coverage.splitlines() if s.startswith("- qt-")]
files = sorted(Path("tools").glob("*.md"))
assert len(rows) == len(papers) == len({p[0] for p in papers})
assert len(set(x[1] for x in papers)) == len(papers)
manifest = Path("work/manifest.txt").read_text().splitlines()
assert len(manifest) == len(rows)
linked, sources = set(), {}
for i, ((tag, url, title), line, record) in enumerate(zip(papers, rows, manifest), 1):
    prefix = f"- {tag} · [{title}]({url}) · "
    assert line.startswith(prefix), tag
    assert "PROVED" in line[len(prefix):]
    assert url.endswith("/" + tag[3:] + ".html")
    folder = Path("work") / tag
    n, blob, length, nl, nc, name = record.split()
    assert (int(n), name) == (i, tag)
    assert (folder/"paper.html").stat().st_size == int(length)
    assert (folder/"ref.txt").read_text().strip() == blob
    plain = Path(f"work/{i:02}.txt").read_text().splitlines()
    assert (len(plain), sum(map(len,plain))) == (int(nl),int(nc))
    targets = re.findall(r"\]\((tools/[\w.-]+\.md)\)", line)
    if not targets:
        assert "No separate tool" in line, tag
    for path in targets:
        linked.add(Path(path))
        sources.setdefault(Path(path), []).append(url)
assert linked == set(files), (linked.difference(files),set(files).difference(linked))
print(f"Coverage {len(rows)}/{len(papers)} in order, exact IDs, titles and URLs. All source manifest rows accounted for.")
print("Local tool links cover",len(files),"distinct files.")
names = []
stats = Counter()
for f in files:
    meta, doc = reader["read"](f)
    raw = f.read_text()
    assert list(meta) == fields, f.name
    assert raw.startswith("---\n")
    header, body = raw[4:].split("\n---\n",1)
    assert [s.partition(": ")[0] for s in header.splitlines()] == fields
    assert all(meta[k].strip() for k in fields)
    assert re.findall(r"^## (.+)$", body, re.M) == ["Statement","Why it works","Limits","Tried on"], f.name
    assert "Yang–Mills (2026-12-28)" in body.split("## Tried on")[1]
    assert "CHECKED" in meta["checked"]
    assert "§" in meta["source"] and meta["found"] == "2026-12-28"
    assert all(url in meta["source"] for url in sources[f])
    assert body.count("$") % 2 == 0, f.name
    assert r"\begin" not in body or body.count(r"\begin") == body.count(r"\end"), f.name
    names.append(meta["name"])
    stats[meta["status"]] += 1
assert len(set(names)) == len(names)
print("Library read() and exact field and section order passed for every file.",dict(stats))
revised = sorted(set(f.name for f in files) & existing)
assert revised == ["singlet-products.md"], revised
print(len(existing), "indexed files.", len(files)-len(revised), "new names. Same-name revision", *revised)
assert all((library/"tools"/f.name).exists() == (f.name in revised) for f in files)
for f in [*files,Path("coverage.md")]:
    raw = f.read_text()
    for path in re.findall(r"\]\(([^)]+)\)",raw):
        if not path.startswith("https://"):
            assert not path.startswith("/") and (f.parent/path).is_file(), (f.name,path)
    assert not any(s in raw for s in [str(Path.home()),str(Path.cwd()),"file://","http://"]), f.name
    assert "TODO" not in raw and "FIXME" not in raw
print("Every relative document link resolves, external paper links match the pinned list.")
for lean, log, expected in [
    ("Pairing","lean-first.log","grams signedPairs majorantPairs"),
    ("TwoFrames","two-frames-03.log","envelope same mixed finiteSeries tail budgets")]:
    source = Path("work",lean+".lean").read_text()
    text = Path("work",log).read_text()
    assert not re.search(r"\b(sorry|admit|axiom|unsafe)\b",source)
    assert re.findall(r"^theorem (\w+)",source,re.M) == expected.split()
    assert not any(s in text for s in ["error:","sorryAx","warning:"])
    for item in expected.split():
        assert ("'"+lean+"."+item+"'") in text
    print(lean,len(expected.split()),"kernel declarations in final log.")
last = coverage.splitlines()[-1]
assert last.startswith(f"RESULT: {len(papers)} papers listed, {len(rows)} read, 0 not opened, {len(files)} tools kept")
selected = re.findall(r"^\d\. \*\*\[([a-z-]+)\]",coverage,re.M)
assert len(selected)==3 and all(name in last for name in selected)
print(last)

