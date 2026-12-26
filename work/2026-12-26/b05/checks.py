"""Small independent checks. No paper-supplied code or third-party dependencies."""
from itertools import product
from math import comb
from fractions import Fraction


def square():
    # Encode 1,i,j,k by 1,2,3,4. The eight quaternions match Haar on
    # every quadratic in four real coordinates by the cross-polytope rule.
    table = ((1,2,3,4),(2,-1,4,-3),(3,-4,-1,2),(4,3,-2,-1))
    group = tuple(range(-4,0)) + tuple(range(1,5))
    def mul(x, y):
        return (1 if x*y > 0 else -1) * table[abs(x)-1][abs(y)-1]
    def inv(x):
        return x if abs(x)==1 else -x
    def half(x):
        return x if abs(x)==1 else 0
    def edge(u, v, x, y):
        return half(mul(mul(u,y),mul(inv(v),inv(x))))
    paths = list(product(group, repeat=4))
    tail = [edge(1,1,b,c)*edge(1,1,c,d)*edge(1,1,d,a) for a,b,c,d in paths]
    for u, v in product(group, repeat=2):
        numerator = sum(t*edge(u,v,a,b) for (a,b,c,d),t in zip(paths,tail))
        assert Fraction(numerator,8**4) == Fraction(half(u)*half(v),64)
    print("Winding square OK for 64 boundary pairs, 4096 vertex assignments each")


def periods():
    # Squared lengths scaled by 10^8. The enclosure allows error < 0.002.
    gaps = {(b,c):abs((10000*c + 401*b)**2 + (5951*b)**2 - 16*10**8)
            for b in range(1,7) for c in range(-4,5)}
    assert min(gaps.values()) > 200000
    print("Index-four test OK for 54 pairs, minimum squared-length margin at centre",
          Fraction(min(gaps.values()),10**8))


def carries():
    # Use binomial coefficients directly and branch on inclusion of a vertex.
    def maxsize(s, neighbors, size=0, best=0):
        best=max(size,best)
        while size+len(s)>best:
            x=s.pop()
            best=maxsize(s & neighbors[x], neighbors, size+1, best)
        return best
    for p,k in [(3,3),(3,4),(5,2),(7,2)]:
        vertices=set(range(p**k))
        neighbors={x:{y for y in vertices if y!=x and
                   (v:=comb(x+y,x))%p==0 and v%(p*p)!=0} for x in vertices}
        h=p//2
        size=maxsize(vertices,neighbors)
        assert size==1+h*(h+1)**(k-1)
        print("Exact binomial clique",p,k,size)


def smoothing():
    # Tensor-product rule for the fundamental times each irreducible.
    for L in range(2,129):
        a=[j*(L-j) for j in range(L+1)]
        numerator=sum(a[j]*(a[j-1]+a[j+1]) for j in range(1,L))
        b=Fraction(numerator,2*sum(x*x for x in a))
        assert 1-b == Fraction(5,L*L+1)
    print("Fundamental multiplier OK for integers 2 through 128")


if __name__=="__main__":
    square()
    periods()
    carries()
    smoothing()
