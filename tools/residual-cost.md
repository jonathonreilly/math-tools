---
name: Recursive rejection charged to surviving mass
does: Compute the branching price of an exact correction after sampling a common part.
use_when: A local marginal approximation has a small unresolved remainder.
kind: construction
field: Exact sampling
status: proved
checked: none
source: 2612.31093 [Hongyang Liu, Chunyang Wang, Yitong Yin and Can Zhou, Theorems 1.2 and 3.2](https://arxiv.org/pdf/2612.31093#page=13) [2026-12-21 L391–398](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L391-L398)
found: 2026-12-21
---

## Statement

For target distribution $p(c)=f(c)+\gamma\rho(c)$, $f\ge0$, $0<\gamma\le1$, suppose independent trials under an exact residual oracle propose $p$ and the no-call mass $d(c)$ of outcome $c$ dominates $f(c)$. Reject no-call outcomes with probability $f(c)/d(c)$ when $d(c)>0$, accepting all trials with calls. Repeat until accepted. Output has law $\rho$ and expected direct calls per correction are $EX/\gamma$ for direct count $X$ per trial.

## Why it works

Subtract exactly $f$ and normalize the surviving mass. Rejections never made recursive calls. A uniform bound $EX/\gamma<1$ with fixed slack and bounded expected local work per correction controls total expected work by a geometric series.

## Limits

The division coin must be implementable. The paper uses rational finite pair models, fixed alphabet, marginal floor and coupling independence under every feasible pinning. Rare activation of two calls with probability $\gamma$ still costs two per correction.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. Growing discretizations lose the marginal floor. Even cheap exact one-spin draws do not bound the long-range pairing.
