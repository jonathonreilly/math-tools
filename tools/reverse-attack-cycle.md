---
name: Quadratic pursuit delay by reverse cyclic attack order
does: Construct a linear-size oriented graph forcing a nearly complete patrol for each step of a fleeing player.
use_when: One needs a sharp worst-case family for a two-token reachability process.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked the residual-distance recurrence, escape guard and hub choice.
source: https://hexagonmath.org/2612.06930v2 §4 exact rank table and §5 strongly connected modification
found: 2026-12-26
---

## Statement

PROVED. In the cop-first game with perfect information, optional waiting, one directed step per turn, capture at coincidence, and cop choosing a start before the robber, take $a\ge2,b\ge3$. Use directed cycles $p_0,\ldots,p_{a-1},e,p_0$ and $q_0,\ldots,q_{b-1},q_0$. Add $q_j\to e$ for every $j$, $q_{-i\bmod b}\to p_i$ for every $i$ and a source $h$ pointing to all $q_j$ and to $e$. These are all arcs. Optimal worst capture time is $(a-1)(b-1)+2$.

## Why it works

CHECKED. Only $h$ can win against a stationary robber at $h$. On the patrol cycle against $p_i$, write $d=(-i-j)\bmod b$ in $[0,b-1]$. Rank is one for $d=0$, otherwise $d+(a-1-i)(b-1)+1$. Entering the other cycle without capture lets the robber choose between waiting and advancing so as to be at forward distance at least two, then mirror forever. Waiting invites waiting. Moving forward on patrol drops $d$ by one. At $d>1$ the worst reply is to stay, while at $d=1$ advancing resets the distance to $b-1$ or enters the guarded exit. These give exactly one lower rank. From $h$ choose the current attacker, giving $(a-1-i)(b-1)+2$. A different patrol choice costs at least that much by waiting. Maximize at $i=0$.

## Limits

The paper also adds $e\to h$ and a vertex $e_2$ reached from $h$, all $q_j$ and $p_i$ for $i\ge1$, with only exit $e_2\to p_0$. This restores strong connectivity with one bidirected pair. For $a\ge3,b\ge4$ it reports $(a-2)(b-1)+4$ using a separate capped Bellman lower certificate. I checked the connectivity and shortcut mechanism, not every case of that certificate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. An adversarial turn count does not give a positive-kernel trace estimate.
- Extremal one-cop capture time (2026-12-26) — PROVED lower family. Balanced cycle lengths give a quarter-square leading term. Optimality is open in the paper.
