"""Verify this batch without changing any source file. Pass a read-only math-tools directory."""
from pathlib import Path
from collections import Counter, defaultdict
import hashlib
import re
import runpy
import sys

sys.dont_write_bytecode = True
import pymupdf
import yaml

W = Path("work")
library = Path(sys.argv[1])
lib = runpy.run_path(str(library / "lib.py"))
keys = lib["FIELDS"]
coverage = Path("coverage.md")
report = coverage.read_text()
rows = [x.split("\t") for x in Path("papers.tsv").read_text().splitlines()]
inventory = [x.split("\t") for x in (W / "sources.tsv").read_text().splitlines()]
assert len(rows) == len(inventory) == len(set(r[0] for r in rows)) == 25
assert report.count("\n- " + chr(96) + "repo-") == len(rows)
assert report.count("\nRESULT:") == 1 and report.splitlines()[-1].startswith("RESULT: 25 papers listed, 25 read, 0 not opened, 51 tools kept")
assert report.splitlines()[-1].count(", ") >= 10
assert "8 worth trying" in report.splitlines()[-1]
priority = set(report.splitlines()[-1].split("(")[-1].rstrip(").").split(", "))
assert len(priority) == 8

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def save(name, header, rows):
    with (W / name).open("w") as file:
        for row in [header, *rows]:
            assert all("\t" not in str(x) and "\n" not in str(x) for x in row)
            print(*row, sep="\t", file=file)

def windows(s, n=16):
    w = re.findall(r"[a-zA-Z]+", s.lower())
    return {" ".join(w[i:i+n]) for i in range(len(w)-n+1)}

sources = {}
companions = {}
paperlinks = {}
papers = {}
pages = 0
for i, ((ident, url, title), pin) in enumerate(zip(rows, inventory), 1):
    n, ref, rev, count, h = pin
    assert int(n) == i and ref == ident and url.split("/blob/")[1].split("/")[0] == rev
    folder = W / f"{i:02d}"
    file = folder / ("paper.pdf" if i > 1 else "README.md")
    assert digest(file) == h, ident
    if i > 1:
        with pymupdf.open(file) as doc:
            assert len(doc) == int(count)
            raw = [page.get_text().replace(chr(173),"").strip() for page in doc]
            assert all(raw), ident
            text = "".join(f"=== {j}\n{p}\n" for j,p in enumerate(raw,1))
            assert (folder / "text").read_bytes() == text.encode("utf-8"), ident
            pages += len(doc)
            sources[ident] = url
            papers[ident] = "\n".join(raw)
    else:
        assert int(count)==1
        papers[ident] = file.read_text()
        for entry in (W / "companions.tsv").read_text().splitlines():
            owner, stem, rel, path, sha = entry.split("\t")
            assert owner == ident and rel in file.read_text() and digest(Path(path)) == sha
            companions[stem] = url.rsplit("/",1)[0] + "/" + rel
            papers[ident] += "\n" + Path(path).read_text()
            print(stem, "additional local companion fingerprint and README link OK")
        assert len(companions)==2
    name = chr(96) + ident + chr(96)
    matches = [x for x in report.splitlines() if name in x]
    assert len(matches) == 1 and matches[0].startswith(f"- {name} · [{title}]({url}) — "), ident
    files = re.findall(r"\]\(tools/([\w-]+)\.md\)",matches[0])
    assert files and all(d not in paperlinks for d in files)
    for d in files:
        paperlinks[d] = ident
    print(f"{i:02}",ident,"SHA256, revision, coverage and local document OK",count)
print("24 PDFs,",pages,"pages, plus README and two companions. All PDF text extractions match.")
assert len(paperlinks) == 46
added = {"marked-transfer-window", "sharp-plaquette-cut", "replicated-slab", "twisted-flux-slices", "neutral-doubling"}
stems = {t.stem for t in Path("tools").glob("*.md")}
assert stems == added | set(paperlinks) and len(stems) == 51
assert priority <= stems and len(priority & added) == 4
assert set(re.findall(r"\]\(tools/([\w-]+)\.md\)",report)) == stems
assert not any((library / "tools" / (t+".md")).exists() for t in stems - {"two-shell-return"})
assert (library / "tools" / "two-shell-return.md").is_file()
cards = []
statuses = Counter()
bodies = defaultdict(str)
for stem in sorted(stems):
    t = Path("tools") / (stem+".md")
    meta, raw = lib["read"](t)
    front, body = raw.split("---\n",2)[1:]
    y = yaml.safe_load(front)
    assert list(meta) == keys == list(y), stem
    assert len(front.splitlines()) == len(keys) and all(str(y[k]) == meta[k] for k in keys), stem
    assert re.findall(r"^## (.+)$",body,re.M) == ["Statement","Why it works","Limits","Tried on"], stem
    assert "Yang" in body.split("## Tried on")[1], stem
    assert "CHECKED" in meta["checked"] and "2026-12-" in meta["found"], stem
    assert (meta["status"] == "claimed") == (stem in added), stem
    ident = "repo-higgs" if stem in added else paperlinks[stem]
    src = companions[stem] if ident == "repo-graceful" else sources[ident]
    assert meta["source"].startswith(src+" "), stem
    assert re.search(r"§|p\.|pp\.|Appendix|Lemma|Theorem|Prop\.",meta["source"][len(src):]), stem
    statuses[meta["status"]] += 1
    bodies[ident] += "\n" + body
    origin = "derived here" if stem in added else "update" if stem == "two-shell-return" else "paper"
    cards.append((meta["kind"],stem,meta["status"],origin,ident,meta["name"],"yes" if stem in priority else ""))
assert statuses == {"proved":44, "conditional":2, "claimed":5}
save("cards.tsv",["kind","file_stem","status","origin","source_or_inspiration","name","ym_priority"], sorted(cards))
print("All 51 cards match library read(), metadata order and values in YAML, headings, source and coverage.")
print("Status counts",dict(statuses),"8 priorities. One direct filename match, two-shell-return.")
for ident, u, title in rows:
    line = next(x for x in report.splitlines() if chr(96)+ident+chr(96) in x)
    common = windows(papers[ident]) & windows(bodies[ident] + "\n" + line.split(") — ",1)[1])
    assert not common, ("inspect common English word run", ident, len(common))
print("No contiguous 16-English-word matches found in bodies or method lines against the corresponding local text.")
proofs = []
for f in sorted(W.glob("*.lean")):
    src = f.read_text()
    log = f.with_suffix(".log")
    lines = log.read_text().splitlines()
    assert not re.search(r"\b(?:unsafe|sorry|admit|axiom|native_decide)\b",src), f
    assert log.stat().st_mtime_ns >= f.stat().st_mtime_ns, f
    exported = re.findall(r"^theorem (\w+)",src,re.M)
    assert exported == re.findall(r"^#print axioms (\w+)",src,re.M), f
    assert len(lines) == len(exported) and lines, f
    for th,line in zip(exported,lines):
        m = re.fullmatch(r"'([\w.]+)' (?:does not depend on any axioms|depends on axioms: \[([a-zA-Z., ]+)\])",line)
        assert m and m[1].split(".")[-1] == th, f
        if m[2]:
            assert set(m[2].split(", ")) <= {"propext","Classical.choice","Quot.sound"}, f
    proofs.append((f.name, len(exported), ", ".join(exported), digest(f), log.name, digest(log)))
    print(f.name,len(exported),"axiom reports matched")
assert len(proofs) == 11 and sum(p[1] for p in proofs) == 37
save("lean.tsv",["source","count","declarations","sha256","log","log_sha256"], proofs)
print("37 local Lean declaration reports checked against their logs. No rerun or external project build.")
links = 0
for f in [coverage,*Path("tools").glob("*.md")]:
    raw = f.read_text()
    assert str(Path.home()) not in raw and not re.search(r"\b[\w-]+\.local\b",raw)
    for target in re.findall(r"\]\(([^\s)]+)\)",raw):
        if target.startswith("https://"):
            continue
        path = f.parent / target.split("#")[0]
        assert not Path(target).is_absolute() and path.is_file(), (f,target)
        links += 1
print(links,"local link occurrences checked. External links compared with pins, not refetched.")
print("PASS")
