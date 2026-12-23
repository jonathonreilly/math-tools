"""Independent count for the 5^4 axis-ordered-path estimate."""
from collections import Counter
from itertools import product
from fractions import Fraction

def count_paths(side=5, dim=4):
    vertices = list(product(range(side), repeat=dim))
    use = Counter()
    max_length = 0
    for src in vertices:
        for dst in vertices:
            x = list(src)
            length = 0
            for i in range(dim):
                while x[i] != dst[i]:
                    forward = x[i] < dst[i]
                    if not forward:
                        x[i] -= 1
                    use[(tuple(x),i)] += 1
                    if forward:
                        x[i] += 1
                    length += 1
            max_length = max(max_length,length)
            assert tuple(x)==dst
    assert len(use)==dim*(side-1)*side**(dim-1)
    for (x,i), n in use.items():
        m=x[i]+1
        assert n==2*m*(side-m)*side**(dim-1)
    print("ordered pairs",len(vertices)**2,"edges",len(use),"use histogram",sorted(Counter(use.values()).items()))
    print("length",max_length,"bound",Fraction(max_length*max(use.values()),len(vertices)))
    assert Fraction(max_length*max(use.values()),len(vertices)) == Fraction(192,5)

if __name__ == "__main__":
    count_paths()
