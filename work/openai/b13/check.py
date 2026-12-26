"""Read-only audit of the delivered cards and their pinned manuscript links."""
from collections import Counter
from pathlib import Path
import re
import runpy
import subprocess
import sys

root = Path.cwd()
library, src = map(Path, sys.argv[1:])
api = runpy.run_path(str(library / "lib.py"), run_name="library_reader")
rev = "25d68c071b4859f800ddbe07a3d51f37830104d2"
base = "https://github.com/openai/math/blob/" + rev + "/"
def git(*args):
    return subprocess.check_output(["git", "-C", str(src), *args], text=True).strip()

assert git("rev-parse", "HEAD") == rev
tree = set(git("ls-tree", "-r", "--name-only", rev, "--", "preprints").splitlines())
tsv = [row.split("\t") for row in (root / "papers.tsv").read_text().splitlines()]
coverage = (root / "coverage.md").read_text()
records = [line for line in coverage.splitlines() if re.match(r"^- \d{3} \[", line)]
assert len(records) == len(tsv) == 14
expected = set()
sources = {}
for family, rel, title in tsv:
    assert rel in tree, rel
    subdir = str(Path(rel).parent) + "/build/"
    entry = [path for path in tree if path.startswith(subdir) and path.endswith(".tex")
             and (src / path).is_file() and r"\documentclass" in (src / path).read_text()]
    assert len(entry) == 1, (family, title)
    url = base + rel
    header = f"- {family[:3]} [{title}]({url}) — "
    rows = [line for line in records if line.startswith(header)]
    assert len(rows) == 1 and "**PROVED**" in rows[0], header
    ids = re.findall(r"\]\(tools/([^/()]+)\.md\)", rows[0])
    assert ids and len(set(ids)) == len(ids)
    sources[url] = set(ids)
    expected.update(ids)
    print(f"{family[:3]} {title} | PDF pinned, TeX entry {entry[0][len(subdir):]}, {len(ids)} card links")
assert len(sources) == len(tsv)
assert not git("status", "--short", "--untracked-files=no", "--", "preprints", "README.md", "history.md")
print("Pinned source tree matches tracked release files", rev)
cards = {p.stem: p for p in (root / "tools").glob("*.md")}
assert len(cards) == 34 and expected == set(cards) - {"gaussian-purity"}
index = (library / "INDEX.md").read_text()
library_names = set(re.findall(r"\]\(tools/([^/()]+)\.md\)", index))
assert not library_names.intersection(cards)
print("Same-basename matches in current index", len(library_names.intersection(cards)), "of", len(library_names))
status = Counter()
kind = Counter()
for slug, p in sorted(cards.items()):
    meta, text = api["read"](p)
    assert list(meta) == api["FIELDS"] and len(text.split("---\n")[1].splitlines()) == len(meta), slug
    assert meta["found"] == "2026-12-22" and meta["checked"].startswith("CHECKED by Codex")
    assert re.findall("^## (.*)", text, re.M) == ["Statement", "Why it works", "Limits", "Tried on"], slug
    assert "Yang–Mills (2026-12-22)" in text and "DATE)" not in text
    assert "§" in meta["source"] and "@" not in meta["source"]
    links = re.findall(r"https://[^\s]+?\.pdf", meta["source"])
    assert links and all(url in sources for url in links), slug
    assert all(url in links for url, items in sources.items() if slug in items), slug
    assert "CHECKED" in text.partition("## Statement")[2] or "ARGUED" in text
    assert ("**PROVED**" if slug in expected else "**CHECKED**") in text
    status[meta["status"]] += 1
    kind[meta["kind"]] += 1
    assert re.search(r"\]\(tools/" + re.escape(p.name) + r"\)", coverage), slug
assert status == Counter({"proved":33, "claimed":1})
for p in [root / "coverage.md", *cards.values()]:
    s = p.read_text()
    for link in re.findall(r"\]\(([^)]+)\)", s):
        if not link.startswith("https://"):
            q = (p.parent / link).resolve()
            assert root in q.parents and q.is_file(), (p.name, link)
    assert s.count("$$") % 2 == 0 and s.count("$") % 2 == 0, p.name
    assert not re.search(r"\\[\[\]()]", s), p.name
    for line in s.splitlines():
        assert line.count("$") % 2 == 0, (p.name, line[:40])
    for formula in re.findall(r"\$\$(.*?)\$\$|\$([^$\n]+)\$", s, re.S):
        f = "".join(formula)
        f = re.sub(r"\\[{}]", "", f)
        assert f.count("{") == f.count("}"), (p.name, f[:30])
    assert str(Path.home()) not in s and "/Volumes/" not in s
last = coverage.splitlines()[-1]
assert last.startswith("RESULT: 14 papers listed, 14 read, 0 not opened. 34 tools kept")
assert last.count("Worth trying first") == 1 and all(t in last for t in cards)
for module, logfile, count in [("Transfer", "lean-2", 7), ("Slots", "slots-3", 3)]:
    decl = (root / f"work/{module}.lean").read_text()
    passed = (root / f"work/{logfile}.log").read_text().splitlines()
    assert not re.search(r"\b(?:sorry|admit|axiom|native_decide|unsafe)\b", decl)
    names = re.findall(r"^theorem (\w+)", decl, re.M)
    assert len(passed) == len(names) == count
    for line, theorem in zip(passed, names):
        assert line == f"'{module}.{theorem}' depends on axioms: [propext, Classical.choice, Quot.sound]"
print("Library reader accepted", len(cards), "cards", dict(status))
print("Kinds", dict(kind))
print("All coverage rows, source references, file links, date fields, headings, math delimiters, Lean declaration log and RESULT checked")
