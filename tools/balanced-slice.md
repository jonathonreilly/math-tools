---
name: Variance deficit on a Johnson slice
does: Control the squared distance to a balanced intersection count by the deficit from maximal variance.
use_when: A function on uniform fixed-size subsets changes by at most one per exchange.
kind: rigidity
field: Extremal combinatorics
status: proved
checked: none
source: [Sugawara's 21 December manuscript](https://github.com/sugarwater1967/johnson-graph-sharp-stability/blob/bc375fa3802241999a3f58ed34c2842b8ec4f762/main.tex) Theorem 1 and §§2–5, Hexagon 2612.05332v1 [Hexagon record](https://hexagonmath.org/2612.05332v1) [2026-12-21 L466](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L466)
found: 2026-12-21
---

## Statement

Let $n=8$ or $n\ge10$, $1\le q<n$, and $S$ uniform on the $q$-subsets of $[n]$. Suppose $f$ is real and $|f(S)-f(S')|\le1$ whenever one element is replaced. Put $m=\lfloor n/2\rfloor$, $k=n-m$, $c=q(n-q)/(n(n-1))$, $M=cmk/n$. Then $\min_{|A|\in\{m,k\},\,t\in\mathbb R} E(f(S)-|S\cap A|-t)^2\le \rho(M-\operatorname{Var} f)$ with sharp $\rho=n-1$ for even $n$ and $(n-1)/2$ for odd $n$.

## Why it works

Partition labels by the signs of their covariances with $f$. A common uniform rounding shift turns differences into oriented unit steps or zero. Restrict to six positive and five negative labels, freezing the outside subset and the original signs. The local bound charges within-class changes and twice the reversals to $7/6$ times the cross-edge loss. Correcting for unequal edge inclusion probabilities and using the second slice eigenvalue bounds the nonlinear part. Smaller orders require separate certificates.

## Limits

The estimate compares functions on the same sample. On the two-subsets of eight labels, indicators of a perfect matching and of a four-edge star have identical laws but errors $27/49$ and $33/98$. The parity formula does not hold for all small $n$.

## Tried on

- Yang–Mills mass gap (2026-12-21): Failed as a direct fit. Wilson histories lack both the uniform slice law and the exchange bound. Test those two assumptions before interpreting a large variance as evidence of a balanced count.
