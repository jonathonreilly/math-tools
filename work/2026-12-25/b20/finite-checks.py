"""Small independent checks, not a replay of the source certificates."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb


def partitions(labels=(0,)):
    if len(labels) == 4:
        yield labels
        return
    for a in range(max(labels)+2):
        yield from partitions(labels+(a,))


def count_rainbow(edges):
    return sum(len({edges[x,y],edges[x,z],edges[y,z]}) == 3
               for x,y,z in combinations(range(4),3))


def check_recoloring():
    pairs = list(combinations(range(4),2))
    total = tight = 0
    for labels in partitions():
        for values in product((1,2,3), repeat=6):
            orig = dict(zip(pairs,values))
            new = {(x,y): (labels[x]^labels[y]) or orig[x,y] for x,y in pairs}
            left = 2*(count_rainbow(orig)-count_rainbow(new))
            right = 0
            for i,a in enumerate(labels):
                deg = [0]*4
                cnt = [[0]*4 for _ in range(4)]
                for j,b in enumerate(labels):
                    if i == j:
                        continue
                    col = orig[min(i,j),max(i,j)]
                    if a == b:
                        deg[col] += 1
                    else:
                        cnt[col^a^b][b] += 1
                w = sum(map(sum,cnt[1:]))
                right += w*w - (4-2*labels.count(a))*w
                for d in (1,2,3):
                    b,c = sorted(set(range(4))-{a,a^d})
                    right += 2*deg[d]*sum(cnt[d]) - (cnt[d][b]-cnt[d][c])**2
            if left > right:
                raise AssertionError((labels,values,left,right))
            total += 1
            tight += left == right
    print("Rainbow deviations on K4. Cases", total, "equalities", tight)


def check_labelings():
    a,b = comb(2304,1152), 2499**98 * 2**1152
    assert a > b
    print("Two planted stars. Integer margin in units of the upper bound", (a-b)//b)


def check_binomials():
    # Coefficient vector in increasing powers of x.
    def rule(n,k):
        return [sum(comb(n,j)*(-1)**(d-j)*comb(n-j,d-j) for j in range(min(k,d+1)))
                for d in range(n+1)]
    checked = 0
    for n in range(2,23):
        pol = {r:rule(n,r) for r in range(1,n+1)}
        for r,s in combinations(pol,2):
            deg = max(i for i in range(n+1) if pol[r][i] != pol[s][i])
            assert deg == n - int(n%2==1 and r+s==n+1)
            checked += 1
    for h in range(1,11):
        a,b = rule(2*h,h+1)+[0],rule(2*h,h)+[0]
        c,d = rule(2*h+1,h),rule(2*h+1,h+2)
        assert all((2*h+1)*(x-y)+(h+1)*(z-w)==0 for x,y,z,w in zip(a,b,c,d))
    print("Binomial rules. Degree comparisons",checked,"paired switches",10)


def check_gamma():
    # Independent formal composition with the exact Taylor series of the integral.
    def mul(f,g):
        return [sum(f[j]*g[k-j] for j in range(k+1)) for k in range(len(f))]
    count = 0
    for r in [Q(1,3), Q(3,5), Q(1), Q(2), Q(7,2)]:
        n = 14
        g = [Q(0),Q(1)]
        for j in range(1,n+1):
            g.append(sum(g[i]*(j-i+1)*g[j-i+1]/(i+r) for i in range(1,j+1))/j)
        u = g[1:]
        power = [Q(1)]+[Q(0)]*n
        ur = [Q(1)]+[Q(0)]*n
        for k in range(1,n+1):
            power = mul(power,[Q(0)]+u[1:])
            ur = [a+b for a,b in zip(ur,[z*general_binomial(r,k) for z in power])]
        total = [Q(0)]*(n+1)
        term = ur
        for k in range(n+1):
            total = [x+y*r/(k+r) for x,y in zip(total,term)]
            term = mul(term,[-a/(k+1) for a in g[:-1]])
        assert total == [Q(1)]+[Q(0)]*n
        count += 1
    print("Inverse gamma. Exact power series compositions",count,"through degree",n)


def general_binomial(r,k):
    a = Q(1)
    for j in range(k):
        a *= (r-j)/(j+1)
    return a


check_recoloring()
check_labelings()
check_binomials()
check_gamma()
