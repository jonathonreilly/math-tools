"""Read-only audit. Run at the survey root with python3 -I -B work/audit.py."""
from collections import Counter
from hashlib import sha1
from pathlib import Path
import re
import runpy
import subprocess

rev = "25d68c071b4859f800ddbe07a3d51f37830104d2"
base = f"https://github.com/openai/math/blob/{rev}/"
src = Path.home() / "ym4d-runs/sources/openai-math"
library = Path.home() / "ym4d-runs/math-tools"
reader = runpy.run_path(str(library / "lib.py"))
rows = [ln.split("\t") for ln in Path("papers.tsv").read_text().splitlines() if ln]
coverage = Path("coverage.md").read_text()
lines = coverage.splitlines()
cards = sorted(Path("tools").glob("*.md"))
assert len(rows) == len(set(p for _, p, _ in rows)) == 9
assert len(cards) == 30 and len([ln for ln in lines if ln.startswith("RESULT:")]) == 1
assert lines[-1].startswith("RESULT: 9 papers listed | 9 read | 0 not opened | 30 tools kept | 3 worth trying")
assert len([ln for ln in lines if ln.startswith("- ") and base in ln]) == len(rows)
assert all(Path("tools", k + ".md").is_file() for k in
           re.search(r"\(([^()]+)\)\.$", lines[-1])[1].split(", "))


def tree(*args):
    return subprocess.check_output(["git", "-C", str(src), *args], text=True)


assert tree("rev-parse", "HEAD").strip() == rev
paths = ["README.md", "history.md", *(str(Path(p).parent) for _, p, _ in rows)]
raw = tree("ls-tree", "-r", rev, "--", *paths)
blobs = {line.partition("\t")[2]: line.split()[2] for line in raw.splitlines()}
verified = Counter()
for name, oid in blobs.items():
    if not name.endswith((".tex", "README.md", "history.md")):
        continue
    data = (src / name).read_bytes()
    assert sha1(b"blob %d\0" % len(data) + data).hexdigest() == oid, name
    verified[Path(name).suffix] += 1
print("Source revision", rev)
print("Matching local TeX blobs", verified[".tex"], "matching README/history blobs", verified[".md"])

links = {}
for family, p, title in rows:
    assert p in blobs and p.endswith(".pdf"), p
    key = f"- {family.split()[0]} [{title}]({base}{p}) — "
    hits = [ln for ln in lines if ln.startswith(key)]
    assert len(hits) == 1 and "PROVED" in hits[0], title
    tex = [n for n in blobs if n.startswith(str(Path(p).parent) + "/") and n.endswith(".tex")]
    assert tex and any(Path(n).name in ("paper.tex", "main.tex") for n in tex)
    links[base + p] = set(re.findall(r"\]\(tools/([-\w]+\.md)\)", hits[0]))
    assert links[base + p], title
    print("Matched", family.split()[0], title, "| TeX files", len(tex), "| tools", len(links[base+p]))

assert set.union(*links.values()) == {c.name for c in cards}
names = set()
for card in cards:
    meta, text = reader["read"](card)
    fields = [ln.partition(":")[0] for ln in text.split("---\n")[1].splitlines()]
    assert fields == reader["FIELDS"], card
    assert meta["found"] == "2026-12-26"
    assert meta["name"] not in names and not (library / card).exists(), card
    names.add(meta["name"])
    assert re.findall(r"^## (.*)$", text, re.M) == ["Statement", "Why it works", "Limits", "Tried on"]
    assert "Yang–Mills (2026-12-26)" in text.partition("## Tried on")[2], card
    assert "PROVED" in text and "CHECKED" in text, card
    sources = meta["source"].split(" | ")
    assert all(re.search(r" §+[\dA-Z]", s) for s in sources), card
    assert {s.split()[0] for s in sources} == {k for k, c in links.items() if card.name in c}, card
print("Library reader accepted", len(names), "new entries in template order")
print("All source-to-card links agree in both directions. No existing filenames reused.")

for doc in [Path("coverage.md"), Path("work/translation-test.md"), *cards]:
    text = doc.read_text()
    assert str(Path.home()) not in text and "file://" not in text, doc
    assert text.count("$$") % 2 == 0, doc
    for ln in text.splitlines():
        assert ln.count("$") % 2 == 0, (doc, ln[:50])
    prose = re.sub(r"\$\$.*?\$\$|\$[^$\n]*\$", "", text, flags=re.S)
    for href in re.findall(r"\]\(([^)\n]+)\)", prose):
        if href.startswith("https://"):
            continue
        path = (doc.parent / href).resolve()
        assert path.is_relative_to(Path.cwd()) and path.is_file(), (doc, href)
print("Local document links and math delimiter counts OK")
lean = Path("work/Checks.lean").read_text()
log = Path("work/check-02.log").read_text()
assert not re.search(r"\b(sorry|admit|unsafe|axiom)\b", re.sub(r"/-.*?-/", "", lean, flags=re.S))
theorems = re.findall(r"^theorem (\w+)", lean, re.M)
assert len(theorems) == 7 and len(log.splitlines()) == 7
for name in theorems:
    assert f"'Harvest.{name}' depends on axioms: [propext, Classical.choice, Quot.sound]" in log
print("Lean axiom log matched", len(theorems), "declarations")
print("Audit passed. This checks bookkeeping and the scope of the Lean log, not the paper proofs.")
