"""Read-only checks. Run from the output directory with the library and source roots as arguments."""
from hashlib import sha256, sha1
from pathlib import Path
import re
import runpy
import subprocess
import sys

library, source = map(Path, sys.argv[1:])
pin = "25d68c071b4859f800ddbe07a3d51f37830104d2"
base = "https://github.com/openai/math/blob/" + pin[:10] + "/"
readers = runpy.run_path(str(library / "lib.py"), run_name="library_reader")
expected = ["name", "does", "use_when", "kind", "field", "status", "checked", "source", "found"]
assert readers["FIELDS"] == expected
def git(*args):
    return subprocess.check_output(["git", "--no-optional-locks", "-C", str(source), *args]).decode()
assert git("rev-parse", "HEAD").strip() == pin
print("Source revision", pin)
rows = [row.split("\t") for row in Path("papers.tsv").read_text().splitlines() if row.strip()]
paths = {r[1] for r in rows}
assert len(paths) == len(rows) == 13
roots = sorted({str(Path(p).parent) for p in paths})
tree = {}
for item in git("ls-tree", "-r", pin, "--", *roots).splitlines():
    m, name = item.split("\t", 1)
    tree[name] = m.split()[2]
assert paths <= tree.keys()
docs = [Path("coverage.md"), Path("work/transfer.md")]
ledger = docs[0].read_text()
lines = [s for s in ledger.splitlines() if re.match(r"^- \d+ · ", s)]
assert len(lines) == len(rows)
texcount = 0
for (family, pdf, title), line in zip(rows, lines):
    assert line.startswith(f"- {family.split()[0]} · [{title}]({base}{pdf}) — **PROVED**")
    folder = str(Path(pdf).parent) + "/build/"
    tex = [f for f in tree if f.startswith(folder) and f.endswith(".tex")]
    assert tex, pdf
    for name in tex:
        data = (source / name).read_bytes()
        assert sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest() == tree[name], name
    texcount += len(tex)
print(len(lines), "ordered title, ID and PDF matches.", texcount, "local TeX blobs matched the commit.")
tools = sorted(Path("tools").glob("*.md"))
seen, names, statuses = set(), set(), []
for file in tools:
    meta, content = readers["read"](file)
    assert [l.partition(":")[0] for l in content.splitlines()[1:10]] == expected
    assert content.splitlines()[10] == "---"
    assert re.findall(r"^## (.+)$",content,re.M)==["Statement","Why it works","Limits","Tried on"]
    assert not (library / file).exists(), file
    assert meta["name"] not in names
    assert meta["found"] == "2026-12-22"
    assert "CHECKED" in meta["checked"]
    assert file.as_posix() in ledger, file
    names.add(meta["name"])
    statuses.append(meta["status"])
    for entry in meta["source"].split(" | "):
        url, sec = entry.split(" ", 1)
        assert url.startswith(base) and "§" in sec, file
        path = url[len(base):]
        assert path in paths, file
        seen.add(path)
assert seen == paths
assert len(tools) == 23 and statuses.count("proved") == 22 and statuses.count("conditional") == 1
print(len(tools), "entries accepted by the library reader. All 13 sources represented. No filename collisions.")
assert ledger.rstrip().splitlines()[-1].startswith("RESULT: 13 papers listed, 13 read, 0 not opened, 23 tools kept")
shortlist = ledger.rstrip().splitlines()[-1].split("Yang–Mills (")[-1].removesuffix(").").split(", ")
assert len(set(shortlist)) == 6 and all(Path("tools", s+".md") in tools for s in shortlist)
assert "pending " not in ledger
for doc in docs + tools:
    body = doc.read_text()
    assert body.count("$") % 2 == 0 and body.count(r"\[") == body.count(r"\]"), doc
    for link in re.findall(r"\[[^\]\n]*\]\(([^)\n]+)\)", body):
        if link.startswith("https://"):
            continue
        dest = (doc.parent / link.split("#",1)[0]).resolve()
        assert dest.is_relative_to(Path.cwd()) and dest.is_file(), (doc, link)
print("All local Markdown links resolve. RESULT and six shortlisted files agree.")
checks = {"Checks":"lean-1", "Trace":"trace-3", "Trial":"trial-1", "Winding":"winding-2"}
total = 0
for src, log in checks.items():
    script = Path(f"work/{src}.lean").read_text()
    passed = Path(f"work/{log}.log").read_text()
    assert not re.search(r"\b(sorry|admit|axiom|unsafe|native_decide)\b", script)
    assert not re.search(r"error|warning|sorryAx|failed", passed)
    theorems = re.findall(r"^theorem (\w+)", script, re.M)
    assert theorems == re.findall(r"^#print axioms (\w+)", script, re.M)
    assert all("." + name + "' " in passed for name in theorems)
    for ax in re.findall(r"axioms: \[(.*?)\]", passed):
        assert set(ax.split(", ")) <= {"propext","Classical.choice","Quot.sound"}
    total += len(theorems)
    print(src, len(theorems), "kernel reports")
assert total == 21
for artifact in [docs[0], *tools, *Path("work").glob("*")]:
    if artifact.is_file():
        content = artifact.read_text()
        assert str(Path.home()) not in content and "/"+"Users/" not in content, artifact
        assert "/"+"Volumes/" not in content and "http"+"://" not in content, artifact
print("21 declarations in four successful Lean runs. No local home or volume paths.")
for file in [Path("papers.tsv"), *docs, *tools, *sorted(Path("work").glob("*.lean"))]:
    print(sha256(file.read_bytes()).hexdigest(), file)
print("PASS")
