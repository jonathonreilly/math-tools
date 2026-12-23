---
name: Collision sum by residual genealogical distance
does: Locate a logarithmic loss in a branching comparison by removing shared increments.
use_when: Two growth arms have a long common path and only the remaining increments determine contact.
kind: counting
field: Probability
status: proved
checked: none
source: 2612.34408 [Junxi Qiu, Theorem 1.1 and Lemma 2.2](https://arxiv.org/pdf/2612.34408#page=5) [2026-12-22 L382–387](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L382-L387)
found: 2026-12-22
---

## Statement

For descendants at generations $j\ge k$ splitting at generation $r\le k$, set $u=j-k,v=k-r,\ell=u+2v$. If after accounting for ancestor weight the collision contribution per $(u,v)$ is at most $CR^{-4}\ell^{-2}$ for $1\le\ell\le H$, the sum is at most $CR^{-4}\sum_{\ell\le H}(\lfloor\ell/2\rfloor+1)\ell^{-2}=O(R^{-4}\log(2H))$.

## Why it works

The difference of positions cancels the path through $r$. With symmetric independent branch increments the remaining law uses exactly $\ell$ steps. There are only $\lfloor\ell/2\rfloor+1$ residual generation choices. The source uses the four-dimensional return scale for spread-out percolation.

## Limits

Check distinct roots, ancestor pairs, zero separation and the multiplicities already included in the weight. Counting all generations again adds an unjustified factor.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. A contact between Wilson arms can force character cancellation or change the sign of subsequent weights. A positive branching comparison and the logarithmic coefficient do not follow automatically.
