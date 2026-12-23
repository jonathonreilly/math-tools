---
name: Positive upper density of contraction windows
does: Transfer occasional good scale windows to a common rate without requiring a positive lower density.
use_when: Each fixed probe has a unique ordered limit and a multiplicative loss can be proved on some arbitrarily distant windows.
kind: multiscale
field: Spectral theory
status: conditional
checked: Scan author derived the ordered-limsup relaxation with all finite sweep and limit assumptions retained
source: [2026-12-22 L26–40](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L26-L40) [2026-12-22 L464–512](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L464-L512)
found: 2026-12-22
---

## Statement

Let $0\le q_j\le M^2$ satisfy $W_j q_{j+1}\le D_0(q_j-q_{j+1})$, $D_0>0$, $W_j=\prod_s(1-r_{js})^2$, $0\le r_{js}\le1$. Write $B_N=N^{-1}\sum_{N\le j<2N}W_j,\lambda=\log(1+1/D_0)$. Then $q_{2N}\le M^2e^{-\lambda NB_N}$. Suppose $0<c<\limsup_N\limsup_P\limsup_{a\downarrow0}B_N$ on matched refinements. Fix spacing $b,u>0$, $k_N=\lceil4bN/u\rceil+1$. Assume nonnegative log-convex approximant correlations with square roots within $\epsilon_i\to0$ of the raw square roots at each fixed positive integer lag, a common ordered raw limit $K(lu)$, and for each fixed $i$ on the tails where $B_N>c$, the approximant correlation at lag $k_N$ at most $(M/d_i)^2 e^{-\lambda cN/2}$ for fixed $d_i>0$. Then $K(lu)\le K(u)e^{-\lambda c(l-1)u/(8b)}$ for integers $l>1$.

## Why it works

Use $\log(1+W/D_0)\ge\lambda W$. Fix a favorable $N$ before period and mesh tails. Interpolate square roots from lag one to $k_N$ with $\theta=(l-1)/(k_N-1)$. After mesh then period limits, $N\theta\to(l-1)u/(4b)$ along those windows. Take $i\to\infty$ last.

## Limits

Different limiting theories invalidate the passage. Scores equal to one just on $[4^n,2\cdot4^n)$ distinguish upper and lower densities. Choose whole sweeps per radius with the same $q_j,D_0$, never incompatible levels or choices based on sampled configurations.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. On the full shell test, $B_N>c$ forces a fraction at least $c/(2-c)$ with simultaneous $\sum_s r_{js}\le\frac12\log(2/c)$ and $1-\max_s r_{js}\ge\sqrt{c/2}$. With the report's additional character, reconstruction, approximation and stress detector assumptions the conditional physical rate is $\lambda c/(16b)$. Neither the antecedent nor identification is established. The local-level infinite-tail variant needs more.
