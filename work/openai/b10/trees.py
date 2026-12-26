"""Check conditional Hellinger costs by direct leaf sums on binary experiments."""
from fractions import Fraction as F
from itertools import product

# Each pair is a unit vector of square roots of probabilities.
basis = ((F(20,101),F(99,101)), (F(99,101),F(20,101)),
         (F(3,5),F(4,5)), (F(4,5),F(3,5)))
assert all(a*a+b*b == 1 for a,b in basis)
q = basis[0]
h = tuple(sum((a-b)**2 for a,b in zip(p,q)) for p in basis)

def leaves(choices, i=0, root_p=F(1), root_q=F(1), cumulative=F(0)):
    if i >= len(choices):
        yield (root_p-root_q)**2, root_p**2 * min(1,cumulative)
        return
    j = choices[i]
    for side in (0,1):
        yield from leaves(choices, i*2+1+side, root_p*basis[j][side],
                          root_q*q[side], cumulative+h[j])

def main():
    assert __debug__
    lo,hi = F(100),F(0)
    checked=0
    nonzero=0
    for choices in product(range(len(basis)), repeat=7):
        H,W = map(sum,zip(*leaves(choices)))
        assert 8*W <= 21*H and 8*H <= 63*W
        checked += 1
        if W:
            nonzero += 1
            lo,hi=min(lo,H/W),max(hi,H/W)
    print('Depth 3. Fixed q. Four conditional choices for p at each prefix.')
    print('Exact tree comparisons passed', checked)
    print('Nonzero W',nonzero)
    print('Observed H/W range on this finite set only',lo,hi)

if __name__ == '__main__':
    main()
