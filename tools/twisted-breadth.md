---
name: Detecting fibering by the breadth in finite covers
does: One defective finite quotient obstructs a fibration and success in every quotient certifies it.
use_when: Ordinary Alexander data are inconclusive and one can compute orders in finite regular representations.
kind: local-to-global
field: Three-manifold topology
status: proved
checked: Codex checked the covering-rank formula and the exceptional examples, without checking the geometric inputs
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/friedl-vidussi-twisted-alexander.html §§2–7, EV 2.1, 3.9, 3.12 and 3.7
found: 2026-12-28
---

## Statement

PROVED. Let $N$ be a compact connected oriented smooth 3-manifold (Hausdorff, second countable) with empty or toroidal boundary. Fix a nonzero $\phi:\pi_1N\to\mathbb Z$. For each finite quotient $\alpha:\pi_1N\twoheadrightarrow G$ use the module $\mathbb Z[G][t^{\pm1}]$ with $g$ acting by $t^{\phi(g)}$ times left multiplication by $\alpha(g)$. Take the order $\Delta_\alpha$ of the resulting first homology over $\mathbb Z[t^{\pm1}]$ (gcd of maximal presentation minors, zero for positive rank). Write $d_\alpha$ for the positive generator of $\phi(\ker\alpha)$.

If for every such quotient $\Delta_\alpha$ has leading coefficient $\pm1$ and largest minus smallest exponent
$$|G|\,\|\phi\|_T+(1+b_3(N))d_\alpha,$$
then a surface bundle over the circle induces $\phi$. The converse holds excluding $S^1\times S^2$ and $S^1\times D^2$. The norm minimizes the sum of $\max(0,-\chi)$ on components of dual surfaces. Disconnected fibres are allowed.

## Why it works

CHECKED. In the finite cover the lifted fibre has $d_\alpha$ components. For a connected surface with nonpositive Euler characteristic the first Betti number is $-\chi+1$ with boundary and $-\chi+2$ without. Summing gives the displayed correction because Euler characteristic multiplies by covering degree. The deck action is invertible integral on the free homology so its characteristic polynomial has unit extreme coefficients.

CITED. For detection, reduce to a primitive class. Nonvanishing gives a connected norm minimizer. In the cut splitting the breadth and both extreme coefficients give control of the two push-offs in finite covers. EV 3.9 obtains a finitely generated kernel, then EV 3.10 gives the bundle under the geometric inputs. See [cover retractions](cover-retractions.md).

## Limits

The converse fails for disc and sphere fibres. For the product bundle and primitive projection the trivial twist gives order one with breadth zero instead of one or two. Passing a finite list is inconclusive. I did not rebuild residual finiteness, the push-off criterion or the fibration theorem.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. Finite quotient detection of a discrete group's splitting provides no uniform real estimate on the Wilson family.
