"""Validate a saved reading batch locally. Run from the batch folder with python3 -I."""
from pathlib import Path
from collections import Counter
import csv
import hashlib
from html.parser import HTMLParser
import re
import resource
import runpy
import sys

sys.dont_write_bytecode = True
WORK = Path("work")
LIBRARY = Path.home() / "ym4d-runs" / "math-tools"
REV = "4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf"

def require(ok, what):
    if not ok:
        raise ValueError(what)

def read(path):
    return path.read_text(encoding="utf-8")

class Visible(HTMLParser):
    def __init__(self):
        super().__init__()
        self.bits = []
        self.ids = set()
        self.blocked = 0

    def handle_starttag(self, tag, attrs):
        if tag in ("style", "script"):
            self.blocked += 1
        if "id" in dict(attrs):
            self.ids.add(dict(attrs)["id"])

    def handle_endtag(self, tag):
        if tag in ("style", "script"):
            self.blocked -= 1

    def handle_data(self, data):
        if not self.blocked:
            self.bits.append(data)

def phrases(text):
    words = re.findall(r"[^\W_]+", text.casefold())
    for i in range(len(words)-15):
        yield tuple(words[i:i+16])

def main():
    catalog = list(csv.reader(read(Path("papers.tsv")).splitlines(), delimiter="\t", quoting=csv.QUOTE_NONE))
    coverage = read(Path("coverage.md"))
    lines = [line for line in coverage.splitlines() if line.startswith("- " + chr(96) + "qt-")]
    require(len(catalog)==len(lines)==len({x[0] for x in catalog})==25, "catalog cardinality")
    links = {}
    prose = coverage
    for number, (record, line) in enumerate(zip(catalog, lines), 1):
        key, url, title = record
        tag = "- "+chr(96)+key+chr(96)+" ["+title+"]("+url+") — "
        require(line.startswith(tag) and REV in url and len(line)-len(tag)>45, "catalog match "+key)
        require("PROVED" in line or "CITED" in line, "source attribution "+key)
        prose = prose.replace(tag, "")
        links[number] = url
    print("Ordered id/title/link/method rows", len(lines))
    reader = runpy.run_path(str(LIBRARY/"lib.py"))
    fields = reader["FIELDS"]
    tools = sorted(Path("tools").glob("*.md"))
    files = {f.name for f in tools}
    index = set(re.findall(r"\(tools/([^)]+\.md)\)", read(LIBRARY/"INDEX.md")))
    kept = set(re.findall(r"\(tools/([^)]+\.md)\)", "\n".join(lines)))
    require(files==kept and len(files)==29, "tool inventory against reading rows")
    replaced = files & index
    require(replaced=={"circle-redraw.md","two-axes.md","label-purity-2026-12-24.md"}, "expected existing names")
    rendered = {Path("coverage.md"):coverage, WORK/"transfer.md":read(WORK/"transfer.md")}
    count = Counter()
    for f in tools:
        meta, body = reader["read"](f)
        require(list(meta)==fields and len(body.split("---\n")[1].splitlines())==len(fields), str(f)+" field order")
        require(meta["source"].split()[0] in links.values() and "§" in meta["source"], str(f)+" source")
        require(all(u in links.values() for u in re.findall(r"https://\S+",meta["source"])),str(f)+" additional sources")
        require(meta["found"]=="2026-12-28" and "CHECKED" in meta["checked"], str(f)+" metadata")
        heads = re.findall("^## (.*)$",body,re.M)
        require(heads==["Statement","Why it works","Limits","Tried on"], str(f)+" section order")
        require("2026-12-28" in body.split("## Tried on")[1],str(f)+" application")
        require(any(k in body.split("## Statement")[1] for k in ("PROVED","CITED","CHECKED","ARGUED")),str(f)+" labels")
        require(body.count(r"\[")==body.count(r"\]") and body.count(r"\(")==body.count(r"\)"),str(f)+" math delimiters")
        rendered[f] = body
        count[meta["status"]] += 1
    print("Library read() accepted",len(tools),"entries",dict(count))
    print("Index names",len(index),"new names",len(files-index),"updates",sorted(replaced))
    picked = re.findall(r"^\d\. \[[^]]+\]\(tools/([\w-]+)\.md\)", coverage, re.M)
    require(len(picked)==len(set(picked))==5 and all(x+".md" in files for x in picked),"priority inventory")
    last = ("RESULT: %d papers listed, %d read, 0 not opened, %d tools kept (%d new filenames and %d replacements), %d worth trying on Yang–Mills (%s)."
            % (len(catalog),len(lines),len(files),len(files-index),len(replaced),len(picked),", ".join(picked)))
    require(coverage.splitlines()[-1]==last and coverage.count("RESULT:")==1, "result line")
    print(last)
    docphrases = set()
    local_links = 0
    external = set()
    for f, txt in rendered.items():
        require(not re.search(r"/(?:Users|Volumes|home)/|[.]local\b",txt),str(f)+" machine path")
        clean = prose if f.name=="coverage.md" else txt
        docphrases.update(phrases(re.sub(r"https://[^\s)]+", "", clean)))
        for url in re.findall(r"\]\(([^)\s]+)\)",txt):
            if url.startswith("https://"):
                external.add(url)
            else:
                dest, _, anchor = url.partition("#")
                p = f.parent/dest if dest else f
                require(p.is_file() and p.resolve().is_relative_to(Path.cwd().resolve()),str(f)+" local link "+dest)
                if anchor:
                    slugs = [re.sub("[^a-z0-9 -]", "", h.lower()).replace(" ","-") for h in re.findall(r"^#+ (.*)$",read(p),re.M)]
                    require(anchor in slugs, str(f)+" local anchor "+anchor)
                local_links += 1
    print("Resolved local links",local_links)
    sources = list(csv.DictReader(read(WORK/"sources.tsv").splitlines(),delimiter="\t"))
    require(len(sources)==len({x["file"] for x in sources})==34,"manifest size")
    matches = []
    ids = {}
    for row in sources:
        label=row["number"]
        src=WORK/row["file"]
        blob=src.read_bytes()
        digest=hashlib.sha1(b"blob "+str(len(blob)).encode()+b"\0"+blob).hexdigest()
        require(digest==row["git_blob_sha1"],"source hash "+label)
        if label.isdigit():
            require(catalog[int(label)-1][0]==row["id"] and row["file"]==f"{int(label):02}/paper.html","source row "+label)
        data=blob.decode("utf-8")
        if src.suffix==".html":
            view=Visible()
            view.feed(data)
            view.close()
            data=" ".join(view.bits)
            key=row["id"].removeprefix("qt-")+".html"
            if label.isdigit():
                require(links[int(label)].endswith("/"+key),"source file name "+label)
            ids[key]=view.ids
        if any(p in docphrases for p in phrases(data)):
            matches.append(label)
    require({x["id"] for x in sources if x["number"].isdigit()}=={x[0] for x in catalog},"manifest keys")
    print("Git blob identifiers recomputed from saved bytes",len(sources))
    print("Sources with matching 16-token runs outside supplied title/link metadata",matches)
    require(not matches,"verbatim overlap")
    for url in sorted(external):
        if "github.com/" in url:
            path, _, anchor = url.partition("#")
            require(REV in path, "unpinned link")
            if path.endswith(".html"):
                key = path.rsplit("/",1)[-1]
                require(key in ids and (not anchor or anchor in ids[key]),"source anchor "+key+" "+anchor)
            elif path.endswith(".lean"):
                require(path.endswith(sources[-1]["id"]) and len(read(WORK/sources[-1]["file"]).splitlines())>=204,"Lean source link")
            else:
                raise ValueError("source link type")
    print("Pinned links checked against saved sources including HTML anchors and Lean line range")
    print("External Clay PDF excluded from local link check")
    total=0
    for fname,log in (("Checks","check-03"),("Three","three-01"),("Transfer","transfer-01"),("Veto","veto-01"),("Winding","winding-02")):
        source=read(WORK/(fname+".lean"))
        saved=read(WORK/(log+".log"))
        labels=re.findall("^theorem ([a-zA-Z0-9_]+)",source,re.M)
        require(not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe)\b",source),fname+" proof bypass")
        require(not re.search("error:|sorryAx",saved) and "Exit code 0" in saved,log+" exit")
        require(labels==re.findall(r"^#print axioms (\w+)",source,re.M),fname+" axiom checks")
        for name in labels:
            line=next((s for s in saved.splitlines() if "."+name+"'" in s and "axiom" in s),"")
            require(line and ("does not depend on any axioms" in line or "depends on axioms: [" in line),name+" axiom print")
            if "[" in line:
                require(set(line.split("[")[-1].rstrip("]").split(", "))<={"propext","Quot.sound","Classical.choice"},name+" dependency")
        peak=int(re.search(r"peak RSS in bytes (\d+)",saved)[1])
        require(peak<1_000_000_000,log+" peak RSS")
        print(log,len(labels),"statements, peak RSS",peak,"bytes, warning count",saved.count("warning:"))
        total+=len(labels)
    require(total==28,"statement total")
    print("Successful kernel statements",total,"from saved logs. The two failed logs are excluded.")
    print("Validation peak RSS in bytes",resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
    print("PASS")

if __name__=="__main__":
    try:
        main()
    except Exception as exc:
        message=str(exc) if isinstance(exc,ValueError) else type(exc).__name__
        print("FAIL",message.replace(str(Path.home()),"~").replace(str(Path.cwd()),"."))
        sys.exit(1)
