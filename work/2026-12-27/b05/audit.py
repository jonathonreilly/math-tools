"""Read-only checks. Argument is the external library root. Run with -I -B."""
import collections, hashlib, os, re, runpy, sys, yaml
from pathlib import Path

def check(condition, note):
    if not condition:
        problems.append(note)

def check_links(f, body):
    for ref in re.findall(r'\]\(([^)]+)\)', body):
        if ref.startswith('https://'):
            continue
        check((f.parent / ref.split('#')[0]).is_file(), (str(f), 'link', ref))

def words(t):
    return re.findall(r"[A-Za-z]+", t.lower())

def phrases(t):
    w = words(t)
    return {tuple(w[i:i+16]) for i in range(len(w)-15)}

problems = []
library = Path(sys.argv[1])
reader = runpy.run_path(str(library / 'lib.py'), run_name='read_only')
load = reader['load']
load.__globals__['ROOT'] = Path.cwd()
cards, bad = load()
print(f'Library reader accepted {len(cards)} entries, rejected {len(bad)}.')
check(not bad, bad)
check(len(cards) == 38, 'unexpected total')

papers = [tuple(x.split('\t')) for x in Path('papers.tsv').read_text().splitlines()]
urls = {link: key for key, link, _ in papers}
inventory = {item[0]: item[1:4] for item in map(str.split,Path('work/download.log').read_text().splitlines())}
coverage = Path('coverage.md').read_text()
check_links(Path('coverage.md'), coverage)
paper_lines = [x for x in coverage.splitlines() if x.startswith('- [hex-')]
check(len(papers) == len(set(papers)) == len(paper_lines) == len(inventory) == 25, 'paper count')
page_count = 0
readings = {}
for (key, link, title), row in zip(papers, paper_lines):
    n = key[-4:-2]
    check(row.startswith(f'- [{key}]({link}) · {title} — '), (key, 'exact title, ID or URL'))
    check(coverage.count(key) == 1, (key, 'duplicate or missing'))
    check('PROVED' in row and '(tools/' in row, (key, 'method'))
    readings[link] = row
    page = Path('work', n, 'page').read_bytes()
    pdf = Path('work', n+'p', 'paper.pdf').read_bytes()
    pages, size, digest = inventory[n]
    extracted = Path('work', n, 'text').read_text().split('\f')
    check(link.split('/')[-1].encode() in page, (key,'version page'))
    check(pdf.startswith(b'%PDF') and hashlib.sha256(pdf).hexdigest()==digest, (key,'PDF or hash'))
    check(len(extracted)==int(pages), (key,'pages',len(extracted),int(pages)))
    page_count += len(extracted)
check(page_count == 579, ('page total',page_count))
print(f'{len(papers)} manifest rows, {len(paper_lines)} reading lines, {page_count} extracted pages.')
print('Verified local version markers and PDF hashes against the download inventory.')

extras = {'wedge-collisions','crossed-gauge-stars','hidden-slice-redraws'}
summary = collections.Counter()
wanted = ['Statement', 'Why it works', 'Limits', 'Tried on']
names = set()
outgoing = set(re.findall(r'\]\(tools/([-\w]+\.md)\)',coverage))
check(outgoing=={p.name for p,_,_ in cards},'linked card set')
for path, meta, body in cards:
    name = path.name
    check(re.fullmatch(r'[a-z]+(?:-[a-z]+)*\.md', name), (name,'slug'))
    check(not (library/'tools'/name).exists(),(name,'already exists'))
    check(meta['name'] not in names, (name,'duplicate display name'))
    names.add(meta['name'])
    check(list(meta) == reader['FIELDS'], (name,'field order'))
    header = body.split('---\n',2)[1]
    try:
        parsed = yaml.safe_load(header)
        check(list(parsed)==reader['FIELDS'] and len(header.splitlines())==len(parsed),
              (name,'strict mapping'))
        check(all(str(parsed[k])==v for k,v in meta.items()),(name,'alternate YAML interpretation'))
    except yaml.YAMLError:
        check(False,(name,'YAML'))
    check(meta['found']=='2026-12-28',(name,'date'))
    check(re.findall(r'^## (.+)$',body,re.M)==wanted,(name,'headings'))
    check('Yang–Mills (2026-12-28)' in body, (name,'application'))
    check(meta['checked'].startswith('CHECKED'),(name,'check label'))
    check(meta['status']==('claimed' if path.stem in extras else 'proved'),(name,'provenance'))
    check('\\(' in body or '$' in body, (name,'notation'))
    for left,right in [('\\(','\\)'),('\\[','\\]'),('{','}')]:
        check(body.count(left)==body.count(right),(name,'delimiter',left))
    link = meta['source'].split()[0]
    check(link in urls and re.search(r'\bpp?\.|§',meta['source']),(name,'source'))
    if path.stem not in extras:
        check(name in readings.get(link,''),(name,'paper correspondence'))
    check_links(path, body)
    summary[meta['status']] += 1
check(coverage.splitlines()[-1].startswith('RESULT: 25 papers listed, 25 read, 0 not opened, 38 tools kept (35 paper tools and 3 transfer notes), 4 worth trying'), 'result')
print('Strict fields, headings, sources, cross-links, delimiters and filenames inspected.')
print('Provenance counts',dict(summary))

reports = {'Five':1, 'Transfer':5, 'Collision':2, 'Redraw':1}
for stem, n in reports.items():
    receipt = Path(f'work/{stem}.log').read_text()
    code = Path(f'work/{stem}.lean').read_text()
    check(len(receipt.splitlines())==n and receipt.count('depends on axioms:')==n and
          not re.search(r'sorry|warning|error|unsafe', receipt) and
          not re.search(r'\b(?:sorry|axiom|unsafe|admit)\b',code), (stem,'receipt'))
    for line in receipt.splitlines():
        check(set(line.split('[')[-1].rstrip(']').split(', ')) <=
              {'propext', 'Classical.choice','Quot.sound'},(stem,'unfamiliar axiom'))
print('Checked four Lean reports. Only propext, Classical.choice and Quot.sound allowed.')

for p in [Path('coverage.md'),*Path('tools').glob('*'),*Path('work').glob('*.*')]:
    if p.is_file():
        data = p.read_text()
        check(not any(x in data for x in (str(Path.home()),os.uname().nodename,'http'+'://')),
              (str(p),'machine or insecure URL'))
clean = coverage
for _,_,title in papers:
    clean=clean.replace(title,'')
written = phrases(clean + '\n' + '\n'.join(b for _,_,b in cards))
for key,_,_ in papers:
    source=Path('work',key[-4:-2],'text').read_text()
    check(not written.intersection(phrases(source)), (key,'16 contiguous words beyond titles'))
print('Compared 16-word sequences excluding required manifest titles. Checked for local machine identifiers.')
print('Issues',len(problems))
for problem in problems:
    print(problem)
if problems:
    raise SystemExit(1)
print('PASS')
