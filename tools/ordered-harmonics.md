---
name: Ordered conditional harmonic projections
does: Lower bound a joint redraw covariance by small conditional coordinate matrices.
use_when: One color class is conditionally independent but interactions may be invisible in a marginal.
kind: bound
field: Probability
status: proved
checked: Scan author checked the matrix inequality and a product-sign failure
source: [2026-12-21 L137–152](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L137-L152) [2026-12-21 L178–180](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L178-L180)
found: 2026-12-21
---

## Statement

Given exterior $\eta$, let $x_i$ be independent finite-dimensional square-integrable coordinates and $u$ a square-integrable vector. For $B_i=\operatorname{Cov}(u,x_i|\eta)$, $S_i=\operatorname{Cov}(x_i|\eta)$, $\operatorname{Cov}(u|\eta)\succeq\sum B_iS_i^\dagger B_i^\top$. Alternatively condition the matrices also on predecessors and average each resulting term given $\eta$.

## Why it works

Project each scalar combination onto centered coordinates. Conditional product spaces are orthogonal. With ordered conditioning the projections lie in distinct martingale difference spaces. Orthogonal frame changes cancel.

## Limits

The product of two independent fair signs has zero unordered projections but unit variance. Revealing its first sign restores the second projection. A complete local basis may lose all computational savings.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. Use the column of pairing iterates on active quaternion links. $S_i$ is the tilted log normalizer Hessian. Discard bad exteriors only from the positive lower sum, then compare whole forms with [the target](short-span.md).
