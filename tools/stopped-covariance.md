---
name: Backward propagation under a covariance budget
does: Control distant initial posterior correlations from a banded terminal covariance and the tail of integrated susceptibility.
use_when: Gaussian observation exactly cancels local couplings at terminal precision.
kind: decay-and-gaps
field: Stochastic analysis
status: proved
checked: Scan author checked rounding and stopping for arbitrary even periods
source: [full-sector note C32](https://github.com/nihilist-narwhal/yang-mills/blob/085094693b91ba4e161aed79f8a630a4c53792a0/codex/research/32-gaussian.md#L15-L85) [C33](https://github.com/nihilist-narwhal/yang-mills/blob/085094693b91ba4e161aed79f8a630a4c53792a0/codex/research/33-transport.md#L14-L62) [C35](https://github.com/nihilist-narwhal/yang-mills/blob/085094693b91ba4e161aed79f8a630a4c53792a0/codex/research/35-susceptibility.md) [C36](https://github.com/nihilist-narwhal/yang-mills/blob/aef39e55a4d6a725d340946a6ff68cab27ba8a7d/codex/research/36-stopped.md) [2026-12-19 L391–416](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L391-L416)
found: 2026-12-19
---

## Statement

On an even cycle $D\ge16$ suppose a PSD covariance process $C$ has trace at most $N$, drift $-CPC$ for fixed block selector $P$, integrable martingale remainder and $C_{>2}(\beta)=0$ for cyclic distance masks. Put $U=\int_0^\beta\|C\|_{\rm op}ds$ and $k=\max\{j\ge0:2\cdot3^j<D/2\}$. For $b>0$, $\|\|C_{0,D/2}(0)\|_{\rm HS}\|_{L^2}\le N((3b)^k/k!+e^{3b}\sqrt{\Pr(U\ge b)})$.

## Why it works

Partition rows into intervals of length $r$ and one possible remainder. Split the intermediate index at distance $r$ from the interval. One factor pays a distance $>r$, with overlap at most four, giving $\|(CPC)_{>3r}\|_{\rm HS}\le3\|C\|_{\rm op}\|C_{>r}\|_{\rm HS}$. Stop at budget $b$, integrate backward and iterate. Ordered integrals give factorials, early stops cost the exponential sum.

## Limits

Use the planted observation law. In the scalar model at mass $1/D$ a Dirichlet sine forces $U\ge2\log D-O(1)$ even with a physical gap.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Observe two opposite endpoint sums at independent uniform precisions on $[0,\beta]$, then reveal all others by Brownian channels. Terminal likelihood cancels the raw coupling. With $N=12D(2D)^3$ the cited mark bound multiplies the right side by $\beta$ to control $\sqrt h$. A sublog budget is suspect.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Same outcome as for invariant-localization: the uniform order-$\beta$ budget for the whole force is false on the Wilson law. Rare reports would have to be bounded with the weight of the response. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
