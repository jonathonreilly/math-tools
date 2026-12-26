"""Read-only checks for the scan, run with python3 -I from the batch folder."""
from pathlib import Path
import sys, subprocess, runpy, re, hashlib
from collections import Counter
sys.dont_write_bytecode = True
L = Path.home() / 'ym4d-runs/math-tools'
O = Path.home() / 'ym4d-runs/sources/openai-math'
sha = '25d68c071b4859f800ddbe07a3d51f37830104d2'
base = 'https://github.com/openai/math/blob/'+sha+'/'
def git(*args):
    return subprocess.check_output(['git','--no-optional-locks','-C',str(O),*args],stderr=subprocess.PIPE)
def require(test, msg):
    if not test:
        raise ValueError(msg)
def check():
    lib = runpy.run_path(str(L/'lib.py'),run_name='read_only')
    template = (L/'TEMPLATE.md').read_text()
    fields = [s.split(':',1)[0] for s in template.split('---\n')[1].splitlines()]
    require(fields == lib['FIELDS'],'template field order')
    headers = re.findall('^## .*',template,re.M)
    rows = [s.split('\t') for s in Path('papers.tsv').read_text().splitlines()]
    require(git('rev-parse','HEAD').decode().strip()==sha,'revision')
    dirs = [str(Path(p).parent) for _,p,_ in rows]
    entries = git('ls-tree','-r','-z',sha,'--',*dirs).decode().strip('\0').split('\0')
    objects = {p:k.split()[-1] for k,p in [e.split('\t',1) for e in entries]}
    c = Path('coverage.md').read_text()
    ledger = [x for x in c.splitlines() if re.match(r'^- \d{3}\.\d\d ',x)]
    require(len(ledger)==len(rows)==13,'ledger size')
    for n,((family,p,title),line) in enumerate(zip(rows,ledger),1):
        prefix = f'- {family[:3]}.{n:02d} [{title}]({base}{p})'
        require(line.startswith(prefix) and p in objects,'ledger '+str(n))
    print('PASS revision, ledger order, exact family ids, titles and PDF links:',len(rows))
    cards=sorted(Path('tools').glob('*.md'))
    counts=Counter()
    names=set()
    spans=0
    cited=set()
    lengths={}
    for p in cards:
        meta,s=lib['read'](p)
        require(meta['name'] not in names,p.name+' duplicate')
        names.add(meta['name'])
        counts[meta['status']]+=1
        require([l.split(':',1)[0] for l in s.split('---\n')[1].splitlines()]==fields,p.name+' schema')
        require(re.findall('^## .*',s,re.M)==headers,p.name+' headers')
        require('Yang–Mills' in s.split('## Tried on')[1] and meta['found']=='2026-12-26',p.name+' application')
        require(s.count(r'\(')==s.count(r'\)') and s.count(r'\[')==s.count(r'\]'),p.name+' math delimiters')
        require('CHECKED' in meta['checked'],p.name+' verification')
        for src in meta['source'].split(' | '):
            match=re.fullmatch(r'(.+) '+re.escape(base)+r'([^ ]+\.tex)#L([0-9]+)-L([0-9]+)',src)
            require(match,p.name+' source syntax')
            title,key,lo,hi=match.groups()
            require(key in objects,p.name+' source in tree')
            if key not in lengths:
                data=(O/key).read_bytes()
                actual=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
                require(actual==objects[key],key+' content')
                lengths[key]=len(data.splitlines())
            require(1<=int(lo)<=int(hi)<=lengths[key],p.name+' '+key+' '+hi+' of '+str(lengths[key]))
            cited.add(next(x for x in dirs if key.startswith(x+'/')))
            spans+=1
    require(cited==set(dirs),'missing manuscript source')
    require(counts=={'proved':26,'conditional':3},'card counts '+str(counts))
    upgrades=sorted(p.name for p in cards if (L/'tools'/p.name).is_file())
    require(upgrades==['logarithmic-jets.md','simplex-jets.md'],'replacements '+str(upgrades))
    print('PASS original library parser, template key order, headings and coverage:',len(names),'cards',dict(counts))
    print('PASS same-name improvements:',', '.join(upgrades))
    print('PASS pinned source links:',spans,'spans in',len(lengths),'verified TeX objects covering',len(cited),'manuscripts')
    # Check all local references, including the log created by the invoking shell.
    local_count=0
    for p in [Path('coverage.md')]+cards:
        s=p.read_text()
        require(s.count(r'\(')==s.count(r'\)') and s.count(r'\[')==s.count(r'\]'),p.name+' delimiters')
        for link in re.findall(r'\[[^\]\n]*\]\(([^)\n]+)\)',s):
            if link.startswith('https://'):
                continue
            target,_,anchor = link.partition('#')
            q = p.parent / target
            require(q.is_file() and q.resolve().is_relative_to(Path.cwd()),p.name+' missing local link '+link)
            if anchor:
                titles = re.findall('^#+ (.+)$',q.read_text(),re.M)
                require(anchor in [x.lower().replace(' ','-') for x in titles],p.name+' anchor '+anchor)
            local_count+=1
    for p in cards:
        require('('+p.as_posix()+')' in c, p.name+' absent from ledger')
    result = c.splitlines()[-1]
    require(result.startswith('RESULT: 13 papers listed, 13 read, 0 not opened. 29 tools kept'), 'result')
    for name in ['slice-compression','exclusive-splits','conditional-plateau','symmetric-probes','overlap-cycle']:
        require(name in result, name)
    print('PASS local references including fragments:',local_count,'and final RESULT')
    lemmas=0
    for stem,ix in [('Checks',2), ('Overlap',4), ('Peeling',6), ('Loop',8), ('Shift',9), ('Compression',11), ('Projection',13)]:
        src=Path('work',stem+'.lean').read_text()
        out=Path('work','lean-'+str(ix)+'.log').read_text()
        decls=re.findall('^(?:private )?theorem (\\w+) ',src,re.M)
        require(decls and len(decls)==len(out.splitlines()) and all("Scan."+n+"'" in out for n in decls),stem+' declarations')
        require(not re.search(r'error:|sorryAx|warning:',out),stem+' errors')
        require(not re.search(r'(?m)^\s*(axiom|opaque|unsafe|admit|sorry)\b',src),stem+' placeholder')
        lemmas+=len(decls)
    require(lemmas==28,'Lean count')
    print('PASS successful axiom reports for',lemmas,'theorems in 7 modules')
    for p in cards+[Path('coverage.md')]+list(Path('work').glob('*')):
        if p.is_file():
            s=p.read_text()
            require(str(Path.home()) not in s and str(Path.cwd()) not in s,p.name+' machine path')
    print('PASS local paths in deliverables and working files')
try:
    check()
except Exception as exc:
    # Avoid capturing machine-dependent file paths in the log.
    msg=str(exc).replace(str(Path.home()),'HOME').replace(str(Path.cwd()),'BATCH')
    print('FAIL',type(exc).__name__,msg)
    sys.exit(1)
