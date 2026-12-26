---
name: Determinant test for invariants on a punctured family
does: Rule out two independent meromorphic invariants from a low Taylor coefficient of normalized displacements.
use_when: The maps extend holomorphically to a degeneration where the invariants need not extend.
kind: rigidity
field: Hamiltonian dynamics
status: proved
checked: CHECKED by Codex for normal-row selection, submean passage and coefficient extraction
source: https://hexagonmath.org/2612.08353v1 · §2, analytic continuation rank lemma
found: 2026-12-26
---

## Statement

PROVED. On a fixed product of state and parameter polydiscs and a disc about $\sigma=0$, let uniformly bounded holomorphic displacements $D_{ji}$, $1\le i\le d$, in $d+1$ state coordinates vanish to orders at least $e_{ji}$. Assume $b_j=\min_i e_{ji}\to\infty$ and $\max_i e_{ji}=O(b_j)$. Suppose all $x\mapsto x+D_{ji}$ preserve the same two locally jointly meromorphic functions off zero with generically independent state differentials. For any fixed holomorphic column T and integers $0\le l_j=o(b_j)$, the sup norm on every compact set of the other variables of
$$[\sigma^{l_j}]\left(\sigma^{-\sum_i e_{ji}}\det(T,D_{j1},\ldots,D_{jd})\right)$$
has $b_j$th root tending to zero.

## Why it works

CHECKED. At a regular punctured point a nonzero linear combination of the two differential rows kills T. Invariance and Taylor expansion make that row quadratic on each displacement. The normalized determinant thus gains $|\sigma|^{b_j}$ over the common Schwarz bound $C^{b_j}$ up to a point-dependent multiplier. Take log modulus divided by $b_j$. The common local upper bound permits reverse Fatou after submean averaging in a small ball about any limiting maximizing point (use a smooth radial kernel). On the radius-r circle this gives limsup of the root at most $2Cr$. Cauchy costs $r^{-l_j/b_j}\to1$ for fixed r. Send r to zero last.

## Limits

Meromorphic dependence is needed only off zero. Different invariants for each j would invalidate the argument. I did not check all displacement minors or the separate zero-gravity induction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Excluding exact extra first integrals cannot rule out arbitrarily slow approximate modes.
