---
name: Bounding all translated symmetry coincidences by an operator norm
does: Replace a quadratic union bound over a prescribed family by a linear bound with exponential decay.
use_when: Many shifted objects share the same random perturbation and a symmetry acts on separate coordinate blocks.
kind: concentration
field: Random polynomials
status: proved
checked: CHECKED the support separation, variance identity and tensor product argument by hand.
source: https://hexagonmath.org/2612.08106v1 §5, Arbitrary families of shifts
found: 2026-12-26
---

## Statement

PROVED in the paper for root symmetries. CHECKED general form. On the integer box \(D=[-H,H]^N\cap\mathbb Z^N\), \(H\ge1\) integral, let \(S,T\subset D\) be fixed. Let \(U\) be a signed coordinate permutation preserving a partition into blocks, nonidentity on \(r\) blocks. For a random integer vector \(\xi\) suppose the blocks of \(Z=(U-I)\xi\) are independent, with maximum atom at most \(1-\tau\) on each nonidentity block, \(0<\tau\le1\). Then
\[
 E\#\{(s,t)\in S\times T:\xi+t=U(\xi+s)\}
 \le\sqrt{|S||T|}\,(1-\tau/(2H+1)^2)^{r/2}.
\]

## Why it works

Extend functions by zero and on a block average the isometries \(V_zf(s)=f(Us+z)\) before restricting back to the box. For \(z\ne z'\) the translates by 0 and \(L(z-z')\), \(L=2H+1\), are disjoint. Telescoping \(L\) steps gives \(\|V_zf-V_{z'}f\|_2\ge\sqrt2\|f\|_2/L\). Independent copies differ with probability at least \(\tau\). The exact variance identity loses at least \(\tau/L^2\) of squared norm per active block. Tensorize and pair the two indicators. For independent coefficient coordinates of atom bound \(1-\tau\), condition on all but one nonzero column of \(U-I\) to verify the block assumption.

## Limits

An adaptive family can deliberately cancel the perturbation. On a periodic group distinct translates do not become disjoint by iteration. No contraction on constants follows in that case.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED obstruction. Translations on a compact gauge group preserve constants. Even after centering, two translations in a common proper subgroup can preserve nonconstant functions on its cosets. Any use needs a quantitative replacement for finite support separation.
