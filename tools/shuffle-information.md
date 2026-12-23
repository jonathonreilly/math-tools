---
name: Information retained by a hidden matching
does: Bound mutual information using binary swap information plus a ceiling on likelihood variance.
use_when: A small swap signal may hide rare perfect matches.
kind: bound
field: Information theory
status: proved
checked: Scan author derived shuffle identity, residual price and erasure obstruction
source: Hexagon 2612.04627v1 [Siyuan Li, Theorem 1 and Lemma 2](https://hexagonmath.org/pdf/2612.04627v1#page=1) [2026-12-20 L280–307](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L280-L307)
found: 2026-12-20
---

## Statement

For a joint law $P$ with $R=dP/d(P_XP_Y)$ and finite $C=E_PR-1$, let $s$ be the information in nats about a fair swap of the partners in two iid pairs. For any $n\ge2$, $I_P(X;Y)\le[s\log(n!)/\log2+\sum_{m=2}^n\log(1+C/m)]/(n-1)$.

## Why it works

Hide a uniform permutation of $n$ partners. The expected posterior swap Jensen gap is $s$ by homogeneity, so [color merging](color-merger.md) costs at most $s\log(n!)/\log2$ for the matching. Remaining list information plus matching information equals $nI_P$. Reveal past assignments. Of $m$ unused ratios only the true one has changed mean. Jensen costs $\log(1+C/m)$, keeping the last $I_P$ exactly.

## Limits

For uniform $M$ symbols revealed with probability $\alpha$ and erased otherwise, $I=\alpha\log M,C=\alpha(M-1)$ but $s=(1-1/M)(2\alpha-\alpha^2)\log2$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. At $n=2^{20}$, $C\le1,s\le1/400000$ clear $1/12800$ per prefix. For the trace alone [bounded comparison](prefix-hellinger.md) avoids the residual price.
