---
name: Integrated error of restricted conditional draws
does: Control repeated conditional experiments after deleting rare configurations.
use_when: Worst-case conditional variation is large but the original draws are stationary.
kind: comparison
field: Probability
status: proved
checked: Scan author checked the stationary path telescope
source: [Root 1587](https://github.com/edwinboston1-svg/Clay-Complete-Yang-Mills-III/blob/d6dfb24b67d36181d9257d795b7b2a2dfdec110f8c865a0262ddb9ff88d17085/Aperanton/NormalizedSparseWilsonAnnulus4D.lean#L201-L242) [Root 1588](https://github.com/edwinboston1-svg/Clay-Complete-Yang-Mills-III/blob/d6dfb24b67d36181d9257d795b7b2a2dfdec110f8c865a0262ddb9ff88d17085/Aperanton/AllRadiiUnderTheRestrictedWilsonLaw4D.lean#L168-L209) [2026-12-19 L159–189](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L159-L189)
found: 2026-12-19
---

## Statement

For laws of $(U,V,X,Y)$ on standard Borel spaces at total variation $\epsilon$ (sup over events), let $\bar H_m$ average the [binary return](binary-bridge.md) over endpoints $(U,V)$. At each endpoint pair start from the conditional joint law, alternate $Y|X$ and $X|Y$ for $m\ge1$ rounds and use $4\sup_B\operatorname{Cov}(1_B(X_0),1_B(X_m))$. Then $|\bar H_m-\bar H'_m|\le(16m+13)\epsilon$. Conditioning on a set of mass $1-\delta>0$ costs $\epsilon=\delta$. For $|f|\le1$, a convex average of conditional expectations minus their common unconditional mean changes by at most $4\delta$ in original $L^1$ when both means are restricted. Restricting also the outer mean of an indicator times $\exp(a|\text{centered average}|)$ costs at most $(2+4a)e^{2a}\delta$ for $a\ge0$.

## Why it works

Mean conditional TV is at most twice joint TV by replacing the endpoint marginal. At conditional pair TV $v$, telescope stationary prefixes and changed suffixes for path cost $(1+4m)v$. Sign products cost twice this and squared means another $4v$. Include changed endpoints. For conditioning, integrate the discarded conditional mass before applying the exponential Lipschitz constant.

## Limits

Take bounded versions on null fibers. Growing $m$ or $a$ can overwhelm the savings. Use actual restricted conditionals.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked at fixed $m$ with [sparse balls](rough-balls.md). Independently restricting each propagation slab can change the four-slice law. Decay in $m$ remains open.
