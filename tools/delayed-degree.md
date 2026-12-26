---
name: Delayed degree labels in tree extensions
does: Embed a graph as an induced subgraph while separating the endpoint degrees of every fixed even-length path.
use_when: A branching decision must determine a color or degree several generations later.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex verified the record-minimum descent and telescoping code
source: https://hexagonmath.org/2612.08390v1 §2, Lemmas 2.1–2.3 and proof of Theorem 1.1, pp. 2–5
found: 2026-12-26
---

## Statement

PROVED. For a finite simple graph of order $n\ge1$ and integer $h\ge1$ there is a connected induced supergraph of maximum degree at most $4n(2h+3)$ and order at most $2n[e(2h+3)]^{4nh}$ in which the ends of every simple path of length $2h$ have different degrees.

## Why it works

Join the graph to a clique of size $\max(1,n-1)$ and order the $m$ vertices originals first. Attach children to raise degree $i$'s vertex to $D_i=m-2+i$. Use different labels from $\{1,\ldots,m-2,D_i\}$ on its child edges. A label chosen at depth $t$ prescribes degree $r_{t+h}$ below that edge. Initialize levels $1,\ldots,h-1$ at $2m+i$. At depth $t\ge1$ give the $r_t-1$ children the smallest different integers above $q_t$ avoiding $r_{\max(0,t-h)},\ldots,r_{t+h-1}$, with $q_t=3m$ for $0<t<h$ and zero otherwise.

Equal depths split at the labeling ancestor. At unequal depths the shallower degree equals the degree at its level on the deeper path, hence is excluded. Paths meeting a core edge have depth sum below $2h$, separated by the initial ranges. CHECKED. A running minimum from depth $h$ drops within $h$ more steps if the path continues, since otherwise all smaller labels are available. Thus height is at most $H=2mh$. With edge label $b_t$, the positive integers $r_t+q_t+2h-b_t$ encode the path. Their sum is at most $2h(3m+H)$ since $b_t=r_{t+h}$ cancels all but the initial degrees. Count subsets of partial sums of size at most $H$.

## Limits

May be exponential. The argument uses simple paths and even length. The separate lower bound for clique hosts was not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Independent tree attachments would change the lattice and discard its plaquette cycles.
