---
name: Accumulated relative losses of nested projections
does: Convert lower bounds on conditional redraw losses at successive radii into a small initial projection.
use_when: A predictor is projected onto nested spaces and local updates enlarge its support by one layer.
kind: decay-and-gaps
field: Hilbert space geometry
status: proved
checked: Scan author derived the cumulative bound and checked a frozen-bit obstruction
source: [C76, (1)–(2)](https://github.com/nihilist-narwhal/yang-mills/blob/aef39e55a4d6a725d340946a6ff68cab27ba8a7d/codex/research/76-all-scales.md) [C59](https://github.com/nihilist-narwhal/yang-mills/blob/aef39e55a4d6a725d340946a6ff68cab27ba8a7d/codex/research/59-shared.md#L13-L83) [2026-12-19 L320–355](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L320-L355)
found: 2026-12-19
---

## Statement

Let $b_j$ project a unit vector $e$ onto nested closed spaces $D_j$, $V_j=\|b_j\|^2$, $V_0>0$. For $1\le j\le m$ let orthogonal projections $A_j$ fix $e,b_{j-1}$ and send $b_j$ into $D_{j+1}$. Set $\ell_j=\|(I-A_j)b_j\|^2/V_j$. Then $V_0\le\exp(-2\sum_{j=1}^m\operatorname{artanh}\ell_j)$.

## Why it works

The loss vector is orthogonal to $b_{j-1},b_{j+1}$. Subtract the best multiple of $b_{j+1}-b_{j-1}$ from $b_j-b_{j-1}$ to get $V_j\ell_j\le uv/(u+v)$ for successive increments $u,v$ of $V$ (zero at ties). Convexity of coth gives $4\operatorname{artanh}\ell_j\le\log(V_{j+1}/V_{j-1})$. Telescope.

## Limits

Locality alone gives no lower bound. A fair bit copied at every time gives $V_j=1/2$ and zero losses.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. For [pairing windows](pairing-projection.md) redraw newly added links given the complement, $m+1<D/4$. A sum at least $\tfrac12\log(1/(1-e^{-0.01}))$ suffices. Failure of this sum leaves the box undecided.
