"""Small independent enumeration. These results are diagnostic only."""
from fractions import Fraction as Q
from itertools import product
from math import prod
from pathlib import Path

def count(kernel, m):
    n = len(kernel)
    def weight(loop):
        return prod(kernel[i][j] for i, j in zip(loop, loop[1:]+loop[:1]))
    loops = list(product(range(n), repeat=m))
    z = sum(map(weight, loops))
    zz = sum(weight(x) for x in product(range(n),repeat=2*m))
    u = v = w = Q(0)
    for x, y in product(loops, repeat=2):
        p = Q(weight(x)*weight(y), z*z)
        def miss(i):
            j=(i+1)%m
            return max(Q(0), 1 - Q(kernel[x[i]][y[j]] * kernel[y[i]][x[j]],
                                    kernel[x[i]][x[j]] * kernel[y[i]][y[j]]))
        r = [miss(i) for i in range(m)]
        u += p*prod(r)
        v += p*sum(2*t**m/((2-t)**(m-1)+t**(m-1)) for t in r)/m
        w += p*sum(t**m for t in r)/m
    loss = 1-Q(zz,z*z)
    assert loss <= u <= v <= w
    print('states', n, 'slabs', m, 'loss', loss, 'product', u, 'new', v, 'old', w)
    return loss, u, v, w

assert Path.cwd().joinpath('papers.tsv').is_file()
loss, u, v, w = count([[12,10],[10,12]],4)
assert v < Q(1,1501) < w
assert w == Q(7992**2 * 11**4, 8 * 7321**2 * 36**4)
assert v == w * Q(36**2,36**2+3*25**2)
assert loss == Q(2*11**4,(11**4+1)**2)
for m in (2,3,4,5):
    count([[4,2,1],[2,6,3],[1,3,8]],m)
count([[1,3,2],[4,6,3],[3,3,7]],4)
