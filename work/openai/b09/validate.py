"""Batch inventory. Run from the batch folder with python3 -I -B."""
import hashlib
import pathlib
import re
import runpy
import subprocess

P = pathlib.Path
home = P.home()
src = home / 'ym4d-runs' / 'sources' / 'openai-math'
lib = home / 'ym4d-runs' / 'math-tools'
parser = runpy.run_path(str(lib / 'lib.py'))
rev = '25d68c071b4859f800ddbe07a3d51f37830104d2'
url = 'https://github.com/openai/math/blob/' + rev + '/'
issues = []

def check(ok, *details):
    if not ok:
        issues.append(' '.join(map(str,details)))

def git(*args):
    return subprocess.check_output(['git', '--no-optional-locks','-C', str(src), *args],
                                   stderr=subprocess.PIPE).decode()

def digest(f):
    return hashlib.sha256(f.read_bytes()).hexdigest()

def blob(p):
    data = p.read_bytes()
    return hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()

rows = [line.split('\t') for line in P('papers.tsv').read_text().splitlines()]
docs = sorted(P('tools').glob('*.md'))
cov = P('coverage.md')
s = cov.read_text()
manuscripts = s.split('## Manuscripts\n')[1].split('\n## ')[0]
check(len(rows)==len(manuscripts.strip().splitlines())==12, 'catalogue length')
check(git('rev-parse','HEAD').strip()==rev, 'checkout revision')
print('revision',rev)
print('parser sha256', digest(lib/'lib.py'))
print('index sha256', digest(lib/'INDEX.md'))
print('input sha256', digest(P('papers.tsv')))
directories = [str(P(path).parent) for fam, path, title in rows]
tree = {r.split('\t')[1]:r.split('\t')[0].split()[2]
        for r in git('ls-tree','-r',rev,'--','README.md','history.md',*directories).splitlines()}
for f in ['README.md','history.md']:
    check(blob(src/f)==tree.get(f),'release file',f)
section = {}
mapped = {}
for no,(fam,pdf,title) in enumerate(rows,1):
    marker = '- '+fam.split()[0]+' · ['+title+']('+url+pdf+')'
    matches=[l for l in manuscripts.splitlines() if l.startswith(marker)]
    check(len(matches)==1,'catalogue row',no)
    check(pdf in tree,'untracked PDF',no)
    b=P(pdf).parent/'build'
    if (src/b/'source').is_dir():
        b=b/'source'
    main=[f for f in (src/b).glob('*.tex') if '\\begin{document}' in f.read_text()]
    check(len(main)==1,'main file',no)
    if not main: continue
    main=main[0].relative_to(src)
    check(blob(src/main)==tree.get(str(main)),'main mismatch',no)
    mapped[no]=set(re.findall(r'\]\(tools/([-\w]+)\.md\)', matches[0])) if matches else set()
    print('row',no,fam.split()[0],main,'pdf in tree',pdf in tree,'tool links',len(mapped[no]))
    doc=(src/main).read_text().split(r'\begin{document}')[-1]
    k=0
    for item in re.finditer(r'^(?:\\section\{|\\(?:input|include)\{([^}]+)\})',doc,re.M):
        if not item[1]:
            k+=1
            continue
        part=b/(item[1]+'.tex')
        if not (src/part).is_file(): continue
        count=len(re.findall(r'^\\section\{',(src/part).read_text(),re.M))
        k+=count
        section[str(part)]=(no,k)
linked=set().union(*mapped.values())
check(linked=={f.stem for f in docs},'tool set differs',linked.symmetric_difference({f.stem for f in docs}))
check(len(docs)==31,'tool count')
check(s.splitlines()[-1].startswith('RESULT: 12 papers listed, 12 read, 0 not opened, 31 tools kept, 3 '),'result line')
anchors=set()
one_source=set()
total=0
parsed=0
for f in docs:
    check(not (lib/f).exists(),'name overlaps library',f)
    try:
        m,t=parser['read'](f)
        parsed+=1
    except ValueError as error:
        check(False,'parser rejected',f,error)
        continue
    fields=[l.partition(':')[0] for l in t.split('---\n')[1].splitlines()]
    check(fields==parser['FIELDS'],'field order',f)
    check(re.findall('^## (.+)$',t,re.M)==['Statement','Why it works','Limits','Tried on'],'headings',f)
    check(m['found']=='2026-12-22','date',f)
    check('Yang–Mills' in t.split('## Tried on')[1],'application',f)
    check(all(lab in t for lab in ['PROVED','CHECKED','ARGUED']),'labels',f)
    terms=re.findall(r'\[§(\d+), [^]]+\]\('+re.escape(url)+r'([^#)]+)(?:#L(\d+)-L(\d+))?\)',m['source'])
    check(terms and len(terms)==m['source'].count('https://'),'pinned sections',f)
    for claimed,path,lo,hi in terms:
        total+=1
        q=src/path
        if not q.is_file() or path not in section:
            check(False,'missing section',f,path)
            continue
        no,num=section[path]
        one_source.add(no)
        check(num==int(claimed),'wrong section',f,q.name,num,claimed)
        check(blob(q)==tree.get(path),'source mismatch',f,q.name)
        if lo:
            check(1<=int(lo)<=int(hi)<=len(q.read_text().splitlines()),'source lines',f,q.name,lo,hi)
        anchors.add((no,num,path))
check(one_source==set(mapped),'missing TeX sources',set(mapped)-one_source)
for no,num,f in sorted(anchors):
    print('source',no,num,f,tree.get(f))
for f in [cov,*docs]:
    t=f.read_text()
    check(str(home) not in t and str(P.cwd()) not in t,'personal path',f)
    check(t.count('$$')%2==0 and all(l.count('$')%2==0 for l in t.splitlines()),'math delimiters',f)
    prose = re.sub(r'\$\$.*?\$\$|\$[^$\n]+\$', '', t, flags=re.S)
    for link in re.findall(r'\]\(([^)]+)\)',prose):
        if link.startswith('https://'): continue
        target=link.split('#')[0]
        check((f.parent/target).is_file(),'broken link',f,target)
    print('sha256',digest(f),f)
for name in ['Box','Spin','Filters','Sectors']:
    p=P('work')/(name+'.lean')
    log=P('work')/(name.lower()+'.log')
    text=p.read_text()
    output=log.read_text()
    ids=re.findall('^#print axioms (\\w+)$',text,re.M)
    check(len(ids)>0 and all(("'"+name+'.'+i+"'") in output for i in ids),'print axioms',name)
    check(not re.search(r'\b(sorry|admit|native_decide|axiom)\b',text),'proof bypass',name)
    check(not any(x in output for x in ['error:','sorryAx','warning:']),'kernel output',log)
    print('sha256',digest(p),p,'declarations',len(ids))
print('rows',len(rows),'library parser accepted',parsed,'source links',total,'unique sections',len(anchors))
for issue in issues: print('FAIL',issue)
print('issues',len(issues))
raise SystemExit(bool(issues))
