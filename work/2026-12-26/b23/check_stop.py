"""Exact diagnostics for the stopped sum, independent of the Lean recursion."""
from fractions import Fraction as Q
from itertools import product, combinations

def norm(x):
    return sum(a*a for a in x)

def totals(v, projectors, stop=True):
    # A queue of branches with the count of residuals used so far.
    queue = [(0, v)]
    for project in projectors:
        new = []
        for k, x in queue:
            if stop and k >= 3:
                new.append((k, x))
                continue
            a = project(x)
            b = tuple(t-y for t,y in zip(x,a))
            assert norm(a)+norm(b)==norm(x)
            new.extend([(k,a), (k+1,b)])
        queue = new
    low = sum(norm(x) for k,x in queue if k<3)
    high = sum(norm(x) for k,x in queue if k>=3)
    return low,high,len(queue)

def projection(v):
    def apply(x):
        a = sum(t*y for t,y in zip(x,v))/Q(norm(v))
        return tuple(a*y for y in v)
    return apply

v = (Q(2),Q(3),Q(-1))
ops = [projection(u) for u in [(1,1,2),(1,0,0),(2,1,1),(0,-1,1),(3,2,-1),(2,1,0)]]
assert ops[0](ops[1](v)) != ops[1](ops[0](v))
answers = []
for order in (ops,ops[::-1]):
    low,high,num = totals(v,order)
    assert (low,high,64)==totals(v,order,False)
    assert low+high==norm(v)
    assert num==42  # 1+6+15+20
    answers.append(high)
    print("noncommuting", "low",low,"high",high,"full mass",norm(v),"leaves",num)
assert answers[0]!=answers[1]

q=5
n=2**q
# Conditional iid bits after fixing a binary separator. Unconditional predictors
# can differ because the mean depends on the separator. Use counting-norm units.
def avg(j):
    return lambda x: tuple((x[k]+x[k^(1<<j)])/2 for k in range(n))
for s in (1,-1):
    v=tuple(Q((i*i + s*i**3) % 13) for i in range(n))
    low,high,num=totals(v,[avg(j) for j in range(q)])
    # Independent calculation by Walsh coefficients, grouped only by degree.
    w=[Q(0)]*(q+1)
    for mask in range(n):
        z=sum((-1)**((i&mask).bit_count())*v[i] for i in range(n))
        w[mask.bit_count()]+=z*z/n
    assert (low,high)==(sum(w[:3]),sum(w[3:]))
    # Obtain the small-support sum directly from means on at most two bits.
    def cost(mask):
        a={}
        for i,z in enumerate(v): a[i&mask]=a.get(i&mask,0)+z
        return norm(a.values())/(n>>mask.bit_count())
    c0=cost(0)
    c1=sum(cost(1<<i) for i in range(q))
    c2=sum(cost((1<<i)|(1<<j)) for i,j in combinations(range(q),2))
    assert low==c2-(q-2)*c1+(q-1)*(q-2)//2*c0
    assert low<=c2
    print("separator",s,"low",low/n,"high",high/n,"pair sum",c2/n,"leaves",num)
