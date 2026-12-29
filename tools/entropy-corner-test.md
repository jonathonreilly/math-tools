---
name: Bilinear corner certificates for entropy products
does: Bound a symmetric two-variable entropy potential by four rational inequalities per box.
use_when: Entropy tangents create signed squares multiplied by the complementary probability of the other variable.
kind: computation-to-proof
field: Certified extremal combinatorics
status: proved
checked: CHECKED the slope signs and denominator clearing against the attached source by inspection.
source: https://doi.org/10.5281/zenodo.25651175 p. 8, Lemma 2.11 and attached Lean source lines 3559–3626
found: 2026-12-26
---

## Statement

PROVED recipe. For \(H(t)=-t\log t-(1-t)\log(1-t)\) with \(0\log0=0\), \(\theta>0\), set
\(f(x,y)=x(1-y)H(x)+H(x(1-y))-x\log\theta\).
On any nondegenerate rectangle of the unit square bound \(f(x,y)+f(y,x)\) as follows. For each entropy argument \(t\) choose \(c\in(0,1)\), e.g. its value at the box center. Use rational upper enclosures \(A\ge-\log(1-c), B\ge\log((1-c)/c)\), so \(H(t)\le A+Bt\). Use a lower enclosure for \(\log\theta\). For the term \(Bx^2\) from \(xH(x)\), on \([l,r]\) replace it by
\[
 B(l+r)x-B\begin{cases}lr&B\ge0,\\ ((l+r)/2)^2&B<0.\end{cases}
\]
Repeat for \(y\). If the resulting expression is at most \(C\) at all four corners, the original potential is at most \(C\) on the rectangle.

## Why it works

CHECKED. The two slacks come from \((x-l)(x-r)\le0\) and the nonnegative squared distance to the midpoint. Multiplication by \(1-y\) preserves the bound. Every resulting term is affine in each coordinate separately, so bilinear interpolation suffices. The source uses a quadtree for \(\theta=2.214,\ C=\log(2.2543)\).

## Limits

Use the sign of the actual enclosing slope. The logs and target need directed rounding. A diagonal symmetry skip is valid only with full coverage of the other half and continuity. The paper reports kernel evaluation of 47 active boxes. I did not replay them.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested. Use only after obtaining a scalar entropy recursion with the displayed sign pattern. A sign-indefinite multiplier kills the stated reduction. No such recursion has been established.
