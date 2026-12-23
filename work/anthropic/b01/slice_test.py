"""Two exact finite-volume paths for a one-link spatial circle, plus a decimal affinity check."""
from fractions import Fraction as F
from decimal import Decimal, getcontext
from itertools import permutations, product
from collections import Counter
from math import prod

getcontext().prec = 55
def dec(x):
    return Decimal(x.numerator)/Decimal(x.denominator)

def test(name,G,mul):
    # w(k) = 1 + |G| 1(k=e). Temporal Haar averaging is an integer.
    n=len(G)
    assert n==6
    def temporal(g,b):
        return 1+sum(mul(g,h)==mul(h,b) for h in G)
    T=[[temporal(g,b) for b in G] for g in G]
    I=range(n)
    assert all(T[i][j]==T[j][i] for i in I for j in I)
    K=[[sum(F(T[i][k]*T[k][j],n) for k in I) for j in I] for i in I]
    p=[[K[i][j]**2/n**2 for j in I] for i in I]
    z=sum(map(sum,p))
    p=[[u/z for u in row] for row in p]
    m=list(map(sum,p))
    assert sum(m)==1
    assert (len(set(m))>1)==(name=="S3")
    # Exact purity from row overlaps and, separately, antisymmetric squares.
    R=sum(sum(K[i][j]*K[k][j] for j in I)**2 for i in I for k in I)/(n**4*z**2)
    defect=sum((K[i][j]*K[k][l]-K[i][l]*K[k][j])**2
               for i,j,k,l in product(I,repeat=4))/(2*n**4*z**2)
    assert defect==1-R
    # Independently sum all periodic words via their conjugacy classes.
    classes={frozenset(b for b in G if any(mul(g,h)==mul(h,b) for h in G)) for g in G}
    sizes=[len(C) for C in classes]
    assert sum(sizes)==n
    def partition(length):
        total=0
        for w in product(range(len(sizes)),repeat=length):
            total+=prod(sizes[i]+n*(i==w[k-1]) for k,i in enumerate(w))
        return F(total,n**length)
    z4=partition(4)
    z8=partition(8)
    assert z4==z and z8/z4**2==R
    assert z4==16+len(classes)-1 and z8==256+len(classes)-1
    # Prefixes are first the identity test and then individual group elements.
    P=[[v/m[i] for v in row] for i,row in enumerate(p)]
    parts=[[list(I)], [[0],list(I)[1:]], [[i] for i in I]]
    B=Decimal(0)
    costs=[Decimal(0),Decimal(0)]
    exactcosts=[Decimal(0),Decimal(0)]
    for i,k in product(I,repeat=2):
        weight=dec(m[i]*m[k])
        prev=Decimal(1)
        for t in range(2):
            cost=Decimal(0)
            for parent in parts[t]:
                u=sum(P[i][j] for j in parent)
                v=sum(P[k][j] for j in parent)
                conditional=Decimal(0)
                for child in parts[t+1]:
                    if child[0] not in parent:
                        continue
                    assert set(child)<=set(parent)
                    r=sum(P[i][j] for j in child)/u
                    s=sum(P[k][j] for j in child)/v
                    conditional+=(dec(r).sqrt()-dec(s).sqrt())**2/2
                cost+=dec(u*v).sqrt()*conditional
            nxt=prev-cost
            costs[t]+=weight*cost
            exactcosts[t]+=weight*cost*(prev+nxt)
            prev=nxt
        B+=weight*(1-prev)
    assert abs(sum(exactcosts)-dec(defect))<Decimal("1e-48")
    assert abs(B-sum(costs))<Decimal("1e-48")
    assert B<=dec(defect)<=2*B
    print(name, "class sizes",sorted(sizes),"slice masses",sorted((str(k),v) for k,v in Counter(m).items()))
    print("Z4",z4,"Z8",z8,"R",R,"defect",defect)
    print("B",B,"prefix costs",*[str(x) for x in costs])
    print("exact deficit contributions rounded",*[str(x) for x in exactcosts])
    print("PASS")
test("S3",list(permutations(range(3))),lambda g,h: tuple(g[i] for i in h))
test("C6",list(range(6)),lambda g,h: (g+h)%6)
