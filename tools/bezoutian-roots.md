---
name: Real roots from a second positive block
does: Certify splitting of a rank-one polynomial kernel by testing a linked differential identity near its zeros.
use_when: A positive symmetric block determines another through polarization or contraction of two slots.
kind: rigidity
field: Algebraic geometry
status: proved
checked: CHECKED the orders at nonreal multiple roots and the resulting obstruction by hand. The monomial realization was not replayed.
source: https://hexagonmath.org/2612.08118v1 §5, Bezoutian differential identity and real-rootedness
found: 2026-12-26
---

## Statement

PROVED. Let \(P\) be a nonzero real polynomial of degree at most \(k\ge2\), \(F(x,y)=cP(x)P(y)\), \(c>0\). Suppose for nonreal \(z\), at \((x,y)=(\bar z,z)\), one has
\[
 0\le G(x,y)=-k\,\frac{\partial_xF-\partial_yF}{x-y}-\partial_x\partial_yF .
\]
Then all roots of \(P\) are real. In particular, if \(G\) has a positive semidefinite coefficient matrix, its evaluation has the required sign.

## Why it works

CHECKED. Near a nonreal zero \(\xi\) of multiplicity \(m\), the denominator stays bounded away from zero. The first term has order at least \(2m-1\) in \(|z-\xi|\). The second is \(-c|P'(z)|^2\), strictly negative at leading order \(2m-2\). A punctured disk gives a contradiction even for a multiple zero. The paper obtains the identity between the symmetric sector and a sector with one doubled site. Factorization of the resulting univariate polynomial recovers rank-one real divisor factors, padding a degree drop with constants.

## Limits

The rank-one condition on the first block is essential to the factorization argument. The application to the whole class also uses injectivity of the block map in the stated degree range \(k\le g\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Test whether a reflection-positive character block admits this exact derivative relation to a second positive block. Rank one is already a stringent condition. No such identity found.
