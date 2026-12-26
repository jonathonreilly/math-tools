---
name: Degree and descent by persistence of weighted index
does: Bound a product component's degree times its Galois orbit independently of the defining multidegrees.
use_when: An auxiliary equation has a large weighted index at a point of uncontrolled degree.
kind: algebraic
field: Diophantine geometry
status: proved
checked: CHECKED by Codex by counting standard monomials against the multihomogeneous intersection number. Product structure and the height argument are separate.
source: Product cut, components of separated index loci https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Abelian-Zilber-Pink-Conjecture-September-24-2026/build/sections/08-cut.tex#L106-L283
found: 2026-12-26
---

## Statement

PROVED. Over a number field \(k\) take a nonzero polynomial \(G\) of positive multidegree \((D_i)\) on \(\prod\mathbb P^{d_i}\), \(d_i\ge1\). Give each affine coordinate in block \(i\) weight \(1/D_i\). The index is the smallest weighted order in the local Taylor expansion. Let \(I_s\) denote the locus with index \(>s\). Suppose \(J=\prod J_i\) is a proper geometric irreducible component of **both** \(I_s,I_{s+\epsilon}\), \(s>0,\ 0<\epsilon\le1\), with neither threshold a derivative weight. Write \(q\) for its number of conjugates over \(k\), \(c_i=\operatorname{codim}J_i,\ c=\sum c_i\). Then
\[
 q\prod_i\deg J_i\le\frac{c!}{\prod_i c_i!}(2c/\epsilon)^c.
\]
All factors descend to one extension of degree \(q\).

## Why it works

Slice by a general product of linear spaces of dimensions \(c_i\). Every conjugate contributes \(\prod\deg J_i\) transverse points, disjoint from the others and avoiding other components of the lower locus. Restore all derivatives of weight \(<s\) to degree \(D\) by multiplying by all complementary monomials. The base locus is unchanged. At each chosen point these equations still vanish to weight at least \(\epsilon\), including after factorwise restriction. Choose \(c\) general combinations isolating all the points locally.

The local ideal lies inside the monomial ideal of weights at least \(\epsilon\). Exponents in block \(i\) strictly below \(\epsilon D_i/(2c)\) give at least \((\epsilon/(2c))^c\prod D_i^{c_i}\) surviving monomials. Multihomogeneous Bézout bounds the sum of isolated lengths by \((c!/\prod c_i!)\prod D_i^{c_i}\), including when a generic perturbation is needed elsewhere. Cancel the multidegrees. The stabilizer field defines \(J\) and its projections.

## Limits

For a point of index at least \(\eta\), nest components through it at \(\sum d_i+2\) equally spaced irrational levels below \(\eta\). Adjacent equality is forced by dimension. A separate product theorem, CITED in the application, needs widely separated multidegrees. Persistence alone gives no factorization. Shrinking the level gap with the degrees forfeits uniformity.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). A complexified polynomial action is not enough. One needs a persistent product component in fixed dimension, while the number of lattice coordinates diverges.
- Effective unlikely intersections (2026-12-26, ARGUED, untested). Use a derivative gap to control the field of an auxiliary variety even when the marked point has huge degree. Check whether the weights survive projection to the chosen factors.
