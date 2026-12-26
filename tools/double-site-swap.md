---
name: A rank-one obstruction from swapping a paired factor
does: Exclude positive decompositions when the distinguished binary form has more than two factor directions.
use_when: Each summand contributes a full orbit of rank-one Gram terms weighted by squared determinants.
kind: rigidity
field: Positivity of algebraic cycles
status: proved
checked: CHECKED the swap and its repeated-factor extension by cancellation. The underlying geometric block computation is taken from the paper.
source: https://hexagonmath.org/2612.08118v1 §6, double-site swap obstruction and §2 on the top block
found: 2026-12-26
---

## Statement

PROVED for the source’s three simple roots. CHECKED more generally. Let \(k\ge1,d\ge1\). For \(k+2d\) real two-vectors form a matrix by summing over all permutations. Pair the first \(2d\) consecutively. Multiply their squared determinants together, and multiply this weight by \(pp^\top\), where \(p\) is the coefficient vector of the product of the last \(k\) binary linear forms \(v_0 X+v_1 Y\). The cone of finite nonnegative sums of such matrices contains a nonzero rank-one matrix \(ww^\top\) exactly when the degree-\(k\) binary form for \(w\) splits over the reals using at most two projective directions.

## Why it works

Every active vector must lie on the line of \(w\) by testing the kernel and using positivity. Pick one active permutation and one pair \(a,b\) with \(\det(a,b)\ne0\). Any singleton \(u\) parallel to neither can be exchanged with \(a\). The new pair is still independent, but cancellation of the other \(k-1\) factors shows the new singleton product cannot be proportional to the old one. Thus every singleton lies along \(a\) or \(b\). This removes any simplicity assumption on the roots.

Conversely take the required singletons and add \(d\) copies of each of two independent directions spanning the list of permitted lines, adjoining any second line if necessary. Every contributing pairing consumes exactly \(d\) of each, leaving one fixed product up to scale. A positive rescaling gives the desired matrix.

## Limits

The converse is for the displayed matrix cone. It does not identify additional geometric components outside a block. Every exchange must be present with positive coefficient when its determinants are nonzero. No signed decomposition or quantitative near-rank-one conclusion follows. The source uses \(d=g-k\) and the three roots \(0,\pm1\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Test a proposed positive decomposition of an SU(2) invariant tensor into antisymmetric pairs and symmetric residual factors. First compute whether all exchanges occur with nonnegative weights. Signed recoupling or an unconstrained block kills this application. No implication for pressure established.
