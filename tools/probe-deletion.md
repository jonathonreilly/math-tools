---
name: Laplace transforms by deleting the outside path
does: Encode a random collision threshold by a bordered partition sum.
use_when: Removing one path leaves the old bulk with an explicit contact weight.
kind: counting
field: Integrable probability
status: proved
checked: Dec 8 scan notes reported formalization only
source: [arXiv 2612.09921](https://arxiv.org/abs/2612.09921) §2.4 Prop 2.8, [2026-12-08 L19–21](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-08-luna.md#L19-L21)
found: 2026-12-08
---

## Statement

Finite deletion criterion. Let $D\in\{0,\ldots,N\}$ and $Z$ be the bulk normalizer. For $z>0$ suppose the forced-corner sector has weight $CZ$ with $C>0$. Suppose deletion bijects the remaining configurations with bulk and probe pairs indexed by $0\le m<N$, whose total weight for each $m$ divided by $CZ$ is $(z-1)z^m P(D>m)$. Then the enlarged sum divided by $CZ$ equals $E z^D$. In the six-vertex application $z=e^{-k}$ and $C=c[b(\xi)b(\zeta)]^N$ from the turn and two straight sides.

## Why it works

Sum the geometric series up to the first rejection. The free walk must include the truncated last step and the contact acceptance factor.

## Limits

For $z<1$ the extra sector is signed. Without the weight-preserving deletion, a ratio alone is insufficient.

## Tried on

- Yang–Mills mass gap (2026-12-08): Untested. Seek an insertion with exact contact bookkeeping for a Wilson ratio. Integrability and the reported Lean work do not transfer.
