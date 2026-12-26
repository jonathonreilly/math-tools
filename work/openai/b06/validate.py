"""Run from the batch directory with python3 -I -B work/validate.py."""
from collections import Counter
from pathlib import Path
import re
import runpy
import subprocess

root = Path.cwd()
runs = Path.home() / "ym4d-runs"
source = runs / "sources" / "openai-math"
revision = "25d68c071b4859f800ddbe07a3d51f37830104d2"
base = "https://github.com/openai/math/blob/" + revision + "/"
library = runpy.run_path(str(runs / "math-tools" / "lib.py"))


def git(*args):
    return subprocess.check_output(
        ["git", "--no-optional-locks", "-C", str(source), *args], text=True
    ).strip()


assert git("rev-parse", "HEAD") == revision
rows = [line.split("\t") for line in Path("papers.tsv").read_text().splitlines()]
assert len(rows) == 12 and all(len(r) == 3 for r in rows)
paths = [row[1] for row in rows]
assert len(set(paths)) == len(paths)
assert set(git("ls-tree", "-r", "--name-only", revision, "--", *paths).splitlines()) == set(paths)
directories = [Path(p).parent for p in paths]
assert not git("status", "--short", "--untracked-files=no", "--",
               "README.md", "history.md", *map(str, directories))
catalogue = (source / "CONTENTS.md").read_text()
for d, p in zip(directories, paths):
    assert "(" + p + ")" in catalogue
    assert any((source / d / "build" / f).is_file() for f in ("main.tex", "paper.tex"))
print("Source", revision, "12 local TeX roots and 12 Git PDF paths matched")

coverage = Path("coverage.md").read_text()
lines = [line for line in coverage.splitlines() if re.match(r"^- \*\*\d{3} / ", line)]
assert len(lines) == len(rows)
for n, ((family, path, title), line) in enumerate(zip(rows, lines), 1):
    token = f"- **{family[:3]} / {n:02}** [{title}]({base+path})"
    assert line.startswith(token) and coverage.count(token) == 1, n
    assert "PROVED" in line and "§" in line and "(tools/" in line
print("Coverage", Counter(row[0][:3] for row in rows), "titles, order, links and methods matched")

tools = sorted(Path("tools").glob("*.md"))
named = set()
status = Counter()
allowed = set(base + path for path in paths)
cited = set()
sections = ["## Statement", "## Why it works", "## Limits", "## Tried on"]
for f in tools:
    meta, body = library["read"](f)
    assert re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", f.stem), f
    assert list(meta) == library["FIELDS"], f
    assert [line.partition(":")[0] for line in body.split("---\n", 2)[1].splitlines()] == library["FIELDS"], f
    assert re.findall(r"^## [^\n]+", body, re.M) == sections, f
    assert meta["name"] not in named and meta["found"] == "2026-12-22", f
    named.add(meta["name"])
    assert "Yang–Mills" in body.split(sections[-1])[1], f
    assert "CHECKED" in body and "ARGUED" in body, f
    for link in meta["source"].split(" · "):
        url, _, loc = link.partition(" ")
        assert url in allowed and re.search(r"§+[\d]", loc), f
        cited.add(url)
    assert any(f"({f})" in line for line in lines), f
    assert coverage.split("## Manuscripts")[0].count(f"({f})") == 1, f
    status[meta["status"]] += 1
assert status == Counter(proved=29, conditional=2)
assert cited == allowed
print("Library parser", status, "all 31 cards accepted with the required fields and headings")
print("All source links scoped to manuscript sections, 12 of 12 manuscripts cited")
print("All cards linked from the functional index and the manuscript list")

for p in (Path("coverage.md"), *tools, Path("work/checkpoint.md")):
    content = p.read_text()
    assert content.count(r"\[") == content.count(r"\]"), p
    assert content.count("$") % 2 == 0, p
    assert str(Path.home()) not in content, p
    for link in re.findall(r"\]\(([^()\s]+)\)", content):
        if link.startswith("https://"):
            continue
        target = (p.parent / link.split("#")[0]).resolve()
        assert target.is_relative_to(root) and target.is_file(), (p, link)

for f, log, count in [("TraceBudget", "lean-03", 12), ("Holonomy", "holonomy-01", 6)]:
    code = Path(f"work/{f}.lean").read_text()
    result = Path(f"work/{log}.log").read_text()
    assert not re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b", code)
    terms = re.findall(r"^theorem (\w+)", code, re.M)
    assert len(terms) == len(result.splitlines()) == count
    for term in terms:
        assert f"'{f}.{term}' depends on axioms: [propext, Classical.choice, Quot.sound]" in result
    print(f, count, "theorem declarations matched their successful kernel log")
assert coverage.splitlines()[-1].startswith("RESULT: 12 papers listed, 12 read, 0 not opened. 31 tools kept")
print("Local links, formula delimiters and final RESULT checked")
print("PASS")
