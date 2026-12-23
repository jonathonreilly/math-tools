---
name: Chord response after averaging the other inputs
does: Improve a Lipschitz contraction using random field variance before maximization.
use_when: A pointwise response is worst at zero field and neighboring inputs fluctuate independently.
kind: decay-and-gaps
field: Probability
status: conditional
checked: none
source: [Zonglin Di, with Codex, §§1, 9](https://github.com/ElegantLin/pc-141-ym-c1/blob/481a8a29c19922e2d8c65b30511c572c42e46883/PC-141-YM-C1.tex#L564-L621) [The split](https://github.com/ElegantLin/pc-141-ym-c1/blob/481a8a29c19922e2d8c65b30511c572c42e46883/PC-141-YM-C1.tex#L107-L154) [2026-12-20 L198–211](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L198-L211)
found: 2026-12-20
---

## Statement

Consider a bipartite degree-six product update of tilted unit quaternions with field $h$ a sum of six rotated inputs of strength $\lambda\in[0,17/25]$. Suppose differentiation along one input chord costs at most $\lambda(1/4-|h|^2/198)$ times the output seminorm after integrating companions. If the five untouched inputs are independent with mean lengths at most $7/10$, the summed multiplier is at most $6\lambda(1/4-5(51/100)\lambda^2/198)$, below $249/250$ at the upper endpoint.

## Why it works

Take the one-input Lipschitz seminorm after averaging against arbitrary admissible product tilts. Even if means cancel, the five variances add to at least $5(51/100)\lambda^2$.

## Limits

A fully pinned canceling environment loses the improvement. A full-system estimate needs a separate marginal bound.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Pair axes $(0,3),(1,2)$ on an even torus, choose an active axis by parity of the other pair and freeze inactive links. Count the still independent neighbors under separator pins before transferring the estimate.
