"""Read-only audit. Pass the path of the original library as the sole argument."""
import collections
import hashlib
from pathlib import Path
import re
import runpy
import sys
import zipfile

lib = Path(sys.argv[1])
api = runpy.run_path(str(lib / "lib.py"), run_name="audit")
rows = [r.split("\t") for r in Path("papers.tsv").read_text().splitlines()]
log = dict((r[0], r[1:]) for r in map(str.split, Path("work/sources.log").read_text().splitlines()))
report = Path("coverage.md").read_text()
entries = [s for s in report.splitlines() if s.startswith("- [hexagon:")]
assert len(rows) == len(log) == len(entries) == 25
assert len({r[0] for r in rows}) == len({r[1] for r in rows}) == 25
assert report.splitlines()[-1].startswith("RESULT: 25 papers in the list, 25 read, 0 not opened, 32 tools kept")
tools = {p.stem: p for p in Path("tools").glob("*.md")}
assert len(tools) == 32
headers = ["Statement", "Why it works", "Limits", "Tried on"]
links, counts, original = [], collections.Counter(), []
texts = [report]
def words(s):
    return re.findall(r"[^\W\d_]+", s.lower())
def sequences(s):
    w = words(s)
    for i in range(len(w)-15):
        yield tuple(w[i:i+16])
index = (lib / "INDEX.md").read_text()
for (key, url, title), entry in zip(rows, entries):
    assert entry.startswith(f"- [{key}]({url}) — {title} — ")
    assert report.count(key) == 1
    n = key.split("v")[0][-2:]
    suffix = key.split(":")[1]
    assert "/src/" + suffix in Path("work/p" + n + "/page").read_text()
    directory = Path("work/s" + n)
    archive = directory / "source"
    digest = hashlib.sha256(archive.read_bytes()).hexdigest()
    assert digest == log[n][0]
    with zipfile.ZipFile(archive) as z:
        members = [x for x in z.infolist() if x.filename.endswith(".tex")]
        assert 0 < sum(x.file_size for x in members) < 8000000
        tex = "\n".join(z.read(x).decode(errors="replace") for x in members)
    assert [len(members), len(tex), len(tex.splitlines())] == list(map(int, log[n][1:]))
    assert (directory / "paper").read_bytes() == tex.encode()
    linked = re.findall(r"\[([a-z0-9-]+)\]\(tools/\1\.md\)", entry)
    assert linked
    for slug in linked:
        p = tools[slug]
        meta, body = api["read"](p)
        fields = [s.split(":", 1)[0] for s in body.split("---\n")[1].strip().splitlines()]
        assert fields == api["FIELDS"]
        assert meta["source"].startswith(url + " ") and meta["found"] == "2026-12-26"
        assert re.findall(r"^## (.*)$", body, re.M) == headers
        assert "Yang–Mills" in body and "CHECKED" in body
        assert body.count("$") % 2 == 0
        assert f"(tools/{p.name})" not in index
        counts[meta["status"]] += 1
        if meta["status"] == "claimed":
            original.append(slug)
        links.append(slug)
        texts.append(body)
    print(n, "source, metadata, parser OK", *linked, flush=True)
assert sorted(links) == sorted(tools)
assert sorted(original) == ["electric-trace-cutoff", "matched-fisher-zeros", "winding-minors"]
for dest in re.findall(r"\]\(([^)]+)\)", report):
    assert dest.startswith("https://") or Path(dest).is_file(), dest
for title in (r[2] for r in rows):
    texts[0] = texts[0].replace(title, "")
assert all("~" not in t and "/Volumes/" not in t for t in texts)
matched = set()
phrases = {p for t in texts for p in sequences(t)}
for n in sorted(log):
    if any(p in phrases for p in sequences(Path("work/s" + n + "/paper").read_text())):
        matched.add(n)
print("16-word source matches outside supplied titles", sorted(matched))
assert not matched
assert "sorryAx" not in Path("work/lean3.log").read_text()
assert not re.search(r"\b(sorry|admit|axiom)\b", Path("work/WilsonJets.lean").read_text())
print("25 rows in input order, 25 digests, all TeX members and 32 distinct links OK")
print("Library metadata statuses", dict(counts))
print("Additional derivations", *original)
print("PASS")
