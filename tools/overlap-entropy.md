---
name: Entropy factorization through outside marginals
does: Control the entropy cost of two overlapping updates from the density ratio of their disjoint ends.
use_when: Comparing full overlapping blocks would double-count the middle.
kind: local-to-global
field: Probability
status: conditional
checked: none
source: Hexagon 2612.04548v1 [Dave Goel, §§1.2–2.3, especially Lemma 2.1 and Proposition 2.2](https://hexagonmath.org/pdf/2612.04548v1#page=3) [2026-12-20 L43–52](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L43-L52)
found: 2026-12-20
---

## Statement

Let $(U,R,W)$ have a law with $e^{-K}\le dP_{UW}/d(P_UP_W)\le e^K$. For nonnegative $f$ of finite entropy, $\operatorname{Ent} f\le e^{2K}(E\operatorname{Ent}(f|U)+E\operatorname{Ent}(f|W))$, where entropy is the Jensen gap for $t\log t$.

## Why it works

Average over $R$ given both ends. Express conditional entropy as the infimum over predictors $a$ of the mean nonnegative loss $f\log(f/a)-f+a$. Pay $e^K$ to tensorize in the product and again to return. Restore the middle by the chain rule.

## Limits

Recursion needs the estimate after pins and changes of couplings. At depth $l$ the two-child cost can reach $(2e^{2K})^l$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. The cited Ising input is uniform over fields and pins for comparable diameter and separation. No analogue established here. A polynomial sampler bound alone leaves physical time open.
