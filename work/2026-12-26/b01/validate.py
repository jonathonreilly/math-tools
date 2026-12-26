"""Run from batch root with Python -I -B and the read-only library directory as argument."""
from pathlib import Path
from hashlib import sha256
import html
import re
import runpy
import sys
import zipfile
import yaml

lib = Path(sys.argv[1])
reader = runpy.run_path(str(lib/"lib.py"), run_name="library_reader")
rows = [s.split("\t") for s in Path("papers.tsv").read_text().splitlines()]
coverage = Path("coverage.md").read_text()
lines = [s for s in coverage.splitlines() if s.startswith("- hexagon:")]
archives = {s.split()[0]:s.split()[1] for s in Path("work/access.log").read_text().splitlines()}
assert len(rows) == len(lines) == len(archives) == len(set(archives.values())) == 25
cards = set(Path("tools").glob("*.md"))
old = {p for p in cards if (lib/p).exists()}
assert old == {Path("tools/relative-series-rounding.md")}
linked = []
for (paper,url,title),line in zip(rows,lines):
    assert line.startswith(f"- {paper} · [{title}]({url}) — "), paper
    k = paper[-4:-2]
    root = Path("work")/k
    page = root/("page" if k=="67" else "web/page")
    landing = page.read_text()
    assert html.unescape(re.search(r'<meta name="citation_title" content="([^"]+)"',landing)[1]) == title, k
    assert f'href="/src/{paper.split(":")[1]}"' in landing, k
    data = root/"src/data"
    assert sha256(data.read_bytes()).hexdigest()==archives[k], k
    with zipfile.ZipFile(data) as z:
        src = [m for m in z.infolist() if m.filename.endswith((".tex",".md",".txt")) and m.file_size<4000000 and "__MACOSX" not in m.filename]
        src.sort(key=lambda m:-m.file_size)
        assert src and len(src) == len(list(root.glob("*.tex"))), k
        for i,m in enumerate(src):
            expected = z.read(m).decode("utf-8",errors="replace").replace("\r\n","\n").replace("\r","\n")
            assert expected==(root/f"{i}.tex").read_text(), k
    links = re.findall(r"\]\((tools/[-a-z0-9]+\.md)\)",line)
    assert links, k
    for path in map(Path,links):
        meta, doc = reader["read"](path)
        assert meta["source"].startswith(url+" · "),path
        assert meta["found"]=="2026-12-26" and "CHECKED" in meta["checked"],path
        yml = yaml.safe_load(doc.split("---\n")[1])
        assert list(yml)==reader["FIELDS"],path
        assert re.findall(r"^## (.+)$",doc,re.M)==["Statement","Why it works","Limits","Tried on"],path
        assert "Yang–Mills (2026-12-26)" in doc and "PROVED" in doc,path
        linked.append(path)
assert set(linked)==cards and len(linked)==len(cards)==36
print("PASS 25 TSV rows in order. Exact titles, version links, local archives, hashes and unpacked text match.")
print("PASS 36 cards accepted by library read() and YAML. 35 new names, one update. Each card linked once in its paper row.")
assert coverage.rstrip().splitlines()[-1].startswith("RESULT: 25 ")
short = re.findall(r"^\d+\. .*?\]\(tools/(.+?)\.md\)",coverage,re.M)
assert len(short)==len(set(short))==4 and all(p in coverage.rstrip().splitlines()[-1] for p in short)
for path in sorted(cards | {Path("coverage.md")} | set(Path("work").glob("*.md"))):
    doc=path.read_text()
    assert "~" not in doc and "/Volumes/" not in doc and "http:" not in doc,path
    assert doc.count("$")%2 == 0 and doc.count("{")==doc.count("}"),path
    assert not re.search(r"[\x00-\x08\x0b-\x1f]",doc),path
    for href in re.findall(r"\]\(([^)\n]+)\)",doc):
        if href.startswith("https://"):continue
        target = (path.parent/href.split("#")[0]).resolve()
        assert target.is_relative_to(Path.cwd()) and target.is_file(), (path,href)
print("PASS all local Markdown targets, four shortlisted cards and final count line.")
for f,log,n in [("Cube","lean",2),("Corner","corner",4),("Affinity","affinity",4)]:
    code = Path("work",f+".lean").read_text()
    assert not re.search(r"\b(unsafe|axiom|sorry|admit|native_decide)\b",code)
    names = re.findall(r"^#print axioms (.+)$",code,re.M)
    report = Path("work",log+".log").read_text().splitlines()
    assert len(report)==len(names)==n
    for name,s in zip(names,report):
        assert s==f"'{f}.{name}' depends on axioms: [propext, Classical.choice, Quot.sound]",s
    print("PASS saved Lean report for",f,",".join(names))
print("Structural checks only. No mathematical claims inferred from metadata.")
