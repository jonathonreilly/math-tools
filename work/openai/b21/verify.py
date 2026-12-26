"""Cross-check the review with a local release checkout and read-only tool library."""
from collections import Counter
import csv
import hashlib
from pathlib import Path
import re
import runpy
import subprocess
import sys

root = Path(__file__).resolve().parent.parent
def report_failure(error_type, error, trace):
    import traceback
    report = "".join(traceback.format_exception(error_type, error, trace))
    print(report.replace(str(root)+"/","").replace(str(Path.home())+"/",""), end="", file=sys.stderr)
sys.excepthook = report_failure
src, lib = (Path(p) for p in sys.argv[1:])
rev = "25d68c071b4859f800ddbe07a3d51f37830104d2"
report = (root / "coverage.md").read_text()
lines = report.splitlines()
rows = [s for s in lines if re.match(r"^- \*\*\d+\*\* \[", s)]
papers = list(csv.reader((root / "papers.tsv").read_text().splitlines(), delimiter="\t"))
assert len(rows) == len(papers) == 10
paths = {p for _, p, _ in papers}
assert len(paths) == 10
link = re.search(r"https://[^ ]+?/openai/math/blob/" + rev + "/", rows[0])[0]
records = subprocess.check_output(["git","-C",src,"ls-tree","-r","-z",rev,"--",
                                    "README.md","history.md",*(str(Path(p).parent) for p in sorted(paths))])
tree = {}
for record in records.rstrip(b"\0").split(b"\0"):
    left, name = record.decode().split("\t", 1)
    tree[name] = left.split()[-1]
assert paths <= tree.keys()
def check_blob(name):
    data = (src / name).read_bytes()
    header = b"blob " + str(len(data)).encode() + b"\x00"
    assert hashlib.sha1(header + data).hexdigest() == tree[name], name
check_blob("README.md")
check_blob("history.md")
sources = 0
for (family, path, title), row in zip(papers, rows):
    family_id = family.split()[0]
    assert row.startswith(f"- **{family_id}** [{title}]({link}{path}) — ")
    assert sum(f"({link}{path})" in s for s in rows) == 1
    files = [a for a in tree if a.startswith(str(Path(path).parent)+"/") and a.endswith(".tex")]
    assert files, path
    for name in files:
        check_blob(name)
    sources += len(files)
    print(family_id, Path(path).parent.name, len(files), "TeX blobs matched")
print("Manuscripts", len(papers), "families", len({p[0] for p in papers}), "source files", sources)
reader = runpy.run_path(str(lib / "lib.py"))
titles = set()
tools = set()
counts = Counter()
links = 0
for path in sorted((root / "tools").glob("*.md")):
    meta, text = reader["read"](path)
    assert list(meta) == reader["FIELDS"], path.name
    assert len(text.split("---",2)[1].strip().splitlines()) == len(meta)
    assert meta["name"] not in titles
    titles.add(meta["name"])
    assert not (lib/"tools"/path.name).exists(), path.name
    assert f"(tools/{path.name})" in report, path.name
    tools.add(path.stem)
    assert "Yang–Mills" in text.split("## Tried on")[1], path.name
    assert meta["found"] == "2026-12-22"
    for ref in meta["source"].split(" | "):
        url, note = ref.split(" ", 1)
        assert url.startswith(link) and url[len(link):] in paths and "§" in note, path.name
        links += 1
    counts[meta["status"]] += 1
    for title in ("Statement", "Why it works", "Limits", "Tried on"):
        assert text.count("## " + title + "\n") == 1
assert counts == {"proved":30, "conditional":3}, counts
assert lines[-1].startswith("RESULT: 10 papers listed, 10 read from source, 0 not opened, 33 tools kept, 7 ")
selected = lines[-1].split("(")[-1].split(")")[0].split(", ")
assert len(set(selected)) == 7 and set(selected) <= tools
print("Library parser", len(tools), "entries", dict(counts), "source references", links)
local_links = 0
for path in [root/"coverage.md", *sorted((root/"tools").glob("*.md"))]:
    text = path.read_text()
    assert str(Path.home()) not in text and str(root) not in text
    for op, cl in [(r"\[",r"\]"),(r"\(",r"\)")]:
        assert text.count(op) == text.count(cl), path.name
    for u in re.findall(r"\]\(([^)]+)\)", text):
        if u.startswith("https://"):
            continue
        target = (path.parent / u.split("#")[0]).resolve()
        assert target.is_relative_to(root) and target.is_file(), (path.name,u)
        local_links += 1
print("Local links resolved", local_links)
for source,log,count in [("Checks","lean",16),("Slice","slice",7),("Slab","slab",5)]:
    lean = (root / "work" / (source+".lean")).read_text()
    audit = (root / "work" / (log+".log")).read_text()
    assert len(re.findall("^theorem ", lean, re.M)) == count
    assert audit.count("depends on axioms") == count and "Lean exit 0" in audit
    assert not re.search(r"\b(sorry|unsafe|admit|axiom|native_decide|sorryAx)\b", lean+audit)
    assert int(re.search(r"Maximum resident bytes (\d+)", audit)[1]) < 10**9
    for fields in re.findall(r"depends on axioms: \[(.*?)\]", audit):
        assert set(fields.split(", ")) <= {"propext","Quot.sound","Classical.choice"}
    print(source, count, "theorem axiom lists inspected")
print("PASS")
