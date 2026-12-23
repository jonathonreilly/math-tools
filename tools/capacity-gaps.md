---
name: Trapping across forbidden parameter intervals
does: Gaps in the parameters of confined pasts separate chain reachability from attraction.
use_when: Small invariant sets accumulate on a stable set and the parameter drifts off those sets.
kind: local-to-global
field: Continuous dynamics
status: proved
checked: Nested-scale trapping argument without a globally conserved parameter by Codex (hand check)
source: https://hexagonmath.org/2612.05790v1 §§2, 6–7, Lemma 2.1 and pp. 19–22
found: 2026-12-22
---

## Statement

PROVED in the game. CHECKED abstract version. On a compact metric flow take continuous $a:X\to[0,1]$, $V\ge0$, nonempty invariant $K=\{V=0\}$, and $\rho,C>0$. Suppose any orbit outside $K$ with its entire past in $V\le\rho$ has constant positive $a$ along the orbit and $V\le Ca$ throughout that past. Suppose for every $b>0$ such pasts with $a\ge b$ cannot stay in $V\le\delta(b)$ for some $0<\delta(b)<\rho$. Let closed intervals $[\alpha_j,\beta_j]\subset(0,1)$ tending to zero exclude all such past parameters. Require strict forward entry at $V=\rho$ for $a<\alpha_j$ on these orbits (strictly outside just before contact, inside just after). Then $K$ is the intersection of attracting sets contained in $V\le C\alpha_j$ and is Lyapunov stable. If disjoint compact invariant sets approach $K$ uniformly, $K$ cannot itself attract.

## Why it works

Set a continuous ceiling equal to $\rho$ below $\alpha_j$, linear across the gap and $\delta(\beta_j)$ above. In the closed sublevel take points whose entire past stays there. The high plateau and transition are impossible outside $K$. Strict entry forces these points into the interior and keeps their future there. This compact invariant past set attracts by compactness of long segments (Lemma 2.1). Invariance of each external compact set prevents uniform attraction to $K$.

## Limits

The ceiling argument needs constancy on the confined trajectories. The paper obtains this by duplicating payoff tests, forcing a cyclic subsystem to its center and pinning the capacity. I did not verify the polynomial interpreter or all slack constants.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The physical cutoff sequence does not supply forbidden intervals for parameters of complete pasts.
- Attractor decidability (2026-12-22) — PROVED use in §7. Combine with internal chain reachability to hold a chain class fixed while isolation depends on unbounded computations.
