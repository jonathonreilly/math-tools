from itertools import combinations
from collections import Counter
counts=Counter()
for n in range(1,11):
    for q in range(1,n+1):
        ends={}
        for a in range(1,q):
            if a*(q-a)>n-q:continue
            for comb in combinations(range(n),a):
                A=sum(1<<i for i in comb)
                # Locate the last q-a strict record advances directly.
                h=[x-(n-q+a)*(A%(1<<x)).bit_count()//a for x in range(n+1)]
                picks=[i for i in range(n) if h[i+1]>max(h[:i+1])][-(q-a):]
                top=A|sum(1<<i for i in picks)
                assert top.bit_count()==q
                ends[A]=top
        for A,B in combinations(ends,2):
            if A&~ends[B]==0 and B&~ends[A]==0:
                counts['overlapping_pairs']+=1
                assert A&~B==0 or B&~A==0
        counts['intervals']+=len(ends)
        for d in range(1,q+1):
            if any(a*(q-a)>n-q for a in range(d,q)): continue
            hits=Counter()
            for x in sorted(range(1<<n),key=int.bit_count):
                if x.bit_count()<d or hits[x]:continue
                r=ends.get(x,x)^x
                y=r
                while True:
                    hits[x|y]+=1
                    if not y:break
                    y=(y-1)&r
            assert all(hits[x]==int(x.bit_count()>=d) for x in range(1<<n))
            counts['partitions']+=1
print(dict(counts))
