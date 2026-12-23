---
name: Envelope freezing with a logarithmic gain
does: Replace superlinear growth by a linear potential and a smaller additive forcing.
use_when: A spatial control weight gives a deterministic amplitude envelope.
kind: bound
field: Parabolic control
status: proved
checked: Dec 18 scan computed the small-argument loss
source: 2612.28706v1 [Kévin Le Balc’h, Theorem 1.1 and (1.5)–(1.6)](https://arxiv.org/html/2612.28706v1) [2026-12-18 L283–289](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L283-L289)
found: 2026-12-18
---

## Statement

For $1<p<2$, $K\in\mathbb R$, $|r|\le R$, $R\ge2$, $|Kr\log^p(2+|r|)-Kr(\log R)^p|\le C_p|K|R(\log R)^{p-1}$.

## Why it works

Scale by $R$. The mean value estimate for the powers leaves a factor controlled by $\sup_{0<u\le1}u|\log u|$. The source chooses an exponential control envelope and feeds the defect back as forcing.

## Limits

Dividing by $|r|$ at zero loses the saving, with limit $|K|((\log R)^p-(\log2)^p)$.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. A normalized RG insertion must absorb the additive error and pay for the exterior. A Lipschitz recurrence fails.
