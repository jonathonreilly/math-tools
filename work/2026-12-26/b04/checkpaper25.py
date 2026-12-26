"""Read Table 1 from the PDF extraction. Use position sets, then stream §3."""
from pathlib import Path
from hashlib import sha256
import re
source = Path("work/25/text").read_text()
witness = Path("work/Witness.lean").read_text()
reds = {}
for n, count in ((727,66),(742,68),(728,68)):
    cells = source.split(f"\n{n} (",1)[1].split(f"({count} red)",1)[0]
    left = [int(i) for line in cells.splitlines()[1:] if re.fullmatch(r'[\d, ]+',line) for i in re.findall(r'\d+',line)]
    assert all(1 <= i <= n//2 for i in left)
    if n != 728:
        lean = witness.split(f'def left{n} : List Nat :=',1)[1].split(']',1)[0]
        assert left == list(map(int,re.findall(r'\d+',lean)))
    red = set(left) | {n+1-i for i in left}
    assert len(red) == count
    reds[n] = red
    tests = []
    for k,target in ((3,True),(28,False)):
        checked = 0
        for a in range(1,n+1):
            for d in range(1,(n-a)//(k-1)+1):
                assert any(((a+i*d in red)!=target) for i in range(k)),(n,k,a,d)
                checked += 1
        tests.append(checked)
    print("CHECKED",n,"red positions",len(red),"tested APs",tests,"violations 0")
assert reds[728] == {i-7 for i in reds[742] if 8<=i<=735}
print("CHECKED trimmed 742 equals 728")
for n,counts in [(729,(728,132496,9477)),(744,(744,138012,9882))]:
    digest = sha256()
    size = 0
    def emit(s):
        global size
        data = (s+"\n").encode("ascii")
        digest.update(data)
        size += len(data)
    emit(f"p cnf {n} {sum(counts)}")
    for i in range(1,n//2+1):
        emit(f"-{i} {n+1-i} 0")
        emit(f"{i} -{n+1-i} 0")
    assert 2*(n//2)==counts[0]
    for k,sgn,expected in [(3,-1,counts[1]),(28,1,counts[2])]:
        c = 0
        for d in range(1,n):
            for a in range(1,n-(k-1)*d+1):
                emit(" ".join(str(sgn*(a+i*d)) for i in range(k))+" 0")
                c += 1
        assert c == expected
    assert digest.hexdigest() == re.search(r"mirror-"+str(n)+r"\.cnf \(header p cnf [^\n]+\n([a-f0-9]{64})",source)[1]
    if n == 744:
        assert size == 3418416
    print("CHECKED",n,"canonical DIMACS",sum(counts),"clauses",size,"bytes SHA-256",digest.hexdigest())
print("The canonical instances match. No unsatisfiability check performed.")
