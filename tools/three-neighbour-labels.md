---
name: Fine grid coincidences from three coarse neighbors
does: Force repeated exact frequency labels from many approximate bilinear incidence tests.
use_when: Error exceeds grid spacing, but two nearby neighbors and a distant third give correlated errors.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED the error improvement, exponent arithmetic and overlap count by hand. The full recurrence proof and downstream estimates were not independently verified.
source: https://hexagonmath.org/2612.09689v1 §2, proposition on equal labels
found: 2026-12-29
---

## Statement

PROVED. Take $X=MN\to\infty$, $X^\gamma\le M\le N$ for fixed $\gamma>0$, positive integer $p\asymp X$, $X^{-\gamma/26}\le\rho\le1/\log X$. A bipartite graph on integer subsets of $[1,M]$ and $[1,4M]$ has at least $\rho M^2$ edges. Label the left by $f(r)\in\mathbb R/\mathbb Z$ and right by $g(s)\in p^{-1}\mathbb Z/\mathbb Z$. If one common $b$ satisfies
$$\|(s-r)(g(s)-f(r))-b\|_{\mathbb R/\mathbb Z}\le1/N$$
on all edges, there are at least $X^{-o(1)}\rho^{10}M^2$ ordered pairs of distinct right vertices of equal label.

## Why it works

In a dense left interval of length $W=\lfloor\rho^3 M/\log^6 X\rfloor$ keep $\kappa M$ right vertices of degree about $\lambda W$, $\kappa\lambda\gg\rho/\log X$, $\lambda\gg\rho$. In each list take a consecutive central pair with spacing $t\ll1/\lambda$ and an outer neighbor at signed distance $l$ from the first, with $t/|l|\ll1/(\lambda W)$. Each vertex supplies order $\lambda^2W^2$ triples among $O(W^2/\lambda)$ possibilities. Keep common neighborhoods of density at least $d=c\kappa\lambda^3$ for small fixed $c$.

Subtract the first test from the others to get $tg=P_1+e_1,lg=P_2+e_2$ modulo one, $P_i$ affine and $|e_i|\le2/N$. The paper's grid recurrence puts the arguments in one residue class, making $te_2-le_1$ one real affine function there. Absorb it into $P_1$ to leave error $O(t/(|l|N))$. The original test now gives a quadratic recurrence with error $E=O(M/(\lambda WN))=o(d^7)$. The grid lemma bounds label count by $X^{o(1)}d^{-1}\lambda^{-1}\rho^{-3}$. Cauchy on each neighborhood and division by the maximum triples per vertex give a pair count of order at least $X^{-o(1)}M^2\kappa^3\lambda^7\rho^3$.

## Limits

The diagonal costs $O(M)$ and is negligible only with enough density. Recurrence uses integer abscissas, a common offset and the fine grid.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No comparable finite grid and common affine phase relation are available for continuous SU(2) boundary data.
- Elliott–Halberstam conjecture (2026-12-29) · Could force frequency concentration in a dispersion argument. Loss of ten powers of density is a first obstacle. Open.
