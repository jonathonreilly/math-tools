from pathlib import Path
import hashlib, re, subprocess, fitz
for i,line in enumerate(Path("papers.tsv").read_text().splitlines(),1):
    ident,url,title=line.split("\t")
    m=re.fullmatch(r"https://github.com/([\w.-]+/[\w.-]+)/blob/([0-9a-f]{40})/([\w./-]+\.pdf)",url)
    assert m and ".." not in m[3]
    directory=Path(f"work/{i:02}")
    file=directory/"paper.pdf"
    try:
        if not file.exists():
            directory.mkdir(exist_ok=True)
            assert not any(directory.iterdir())
            data=subprocess.run(["curl","--max-time","25","--max-filesize","24000000","--proto","=https","-fsSL","https://raw.githubusercontent.com/"+"/".join(m.groups())],check=True,capture_output=True).stdout
            assert data.startswith(b"%PDF-") and b"%%EOF" in data[-1024:]
            file.write_bytes(data)
        digest=hashlib.sha256(file.read_bytes()).hexdigest()
        with fitz.open(str(file)) as book:
            pages=[page.get_text() for page in book]
            print(i,ident,m[2],digest,len(pages),sum(map(len,pages)),pages[0].splitlines()[0][:48],flush=True)
    except Exception as exc:
        print(i,ident,"FAIL",type(exc).__name__,getattr(exc,"code","-"),flush=True)
