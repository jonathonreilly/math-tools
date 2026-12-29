---
name: Recover a pivotal lower exponent from exceptional-time dimension
does: Rule out small total influence on even a subsequence using Hausdorff dimension and stationarity.
use_when: A two-time lower bound is easier than a direct lower bound on pivotal configurations.
kind: bound
field: Dynamical percolation
status: proved
checked: CHECKED the inverse exponent, subsequence quantifier and refresh factor (assistant)
source: https://hexagonmath.org/pdf/2612.07442v1 Lemma 6, (8) and §6, pp. 8–10
found: 2026-12-26
---

## Statement

PROVED in the paper for refresh dynamics. CHECKED general form. Let a stationary process have right-continuous binary indicators of events $B_R$ for integer $R$, with finite expected number $J_R$ of changes on $[0,1]$. Suppose $P(B_R)\le R^{-\zeta+o(1)}$ for $\zeta>0$, and the times belonging to every $B_R$ have Hausdorff dimension at least $d\in(0,1)$ with positive probability. Then
$$\liminf_{R\to\infty}\frac{\log(1+J_R)}{\log R}\ge\frac{d\zeta}{1-d}.$$
For independent fair bits refreshed at rate one and events on finitely many bits, $J_R$ is half the expected number of pivotal bits.

## Why it works

CHECKED. If $J_R\le R^b$ on a subsequence with $0\le b<d\zeta/(1-d)$, use intervals of length $R^{-(b+\zeta)}$. A hit needs an occupied left endpoint or a change. Expected cover size is $O(R^{b+o(1)})$. For $b/(b+\zeta)<\gamma<d$, expected $\gamma$-cost tends to zero. Fatou forces zero $\gamma$-measure almost surely, a contradiction. At a pivotal refresh exactly half the resampled bits flip.

## Limits

Requires a lower dimension result on the intersection, not large individual time sets. The source uses two-time arm estimates and disputed exponents for its applications. I did not check those inputs.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No direct use seen. A lower bound on refresh changes is compatible with slow spectral modes and the auxiliary dynamics has a different time parameter. Untested.
