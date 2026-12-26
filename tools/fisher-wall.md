---
name: Two-sided harmonic contact forces a wall of zeros
does: Detect a dense barrier of zeros from two competing pressure branches and price a crossing in hyperbolic distance.
use_when: A logarithm nearly attains a different harmonic upper bound on each side of a curve.
kind: bound
field: Complex analysis and statistical mechanics
status: proved
checked: CHECKED the limiting contradiction and metric comparison by hand. Ising product estimates not fully audited.
source: https://hexagonmath.org/2612.08259v1 §1 wall lemma, §4 from the wall to the bounds and proof of the wall lemma
found: 2026-12-26
---

## Statement

PROVED in the paper's argument, here isolated. On the unit disc suppose $P_j$ are holomorphic, $h_j$ harmonic and $a_j>0$. Write $v_j=(\log|P_j|-h_j)/a_j$. Assume $v_j\le|\Re z|+o(1)$ locally uniformly and $v_j(z_j^\pm)\ge|\Re z_j^\pm|-o(1)$ for points in fixed compact subsets of the two open half discs. Then every sufficiently late $P_j$ has a zero in the disc.

PROVED application. For the zero-field ferromagnetic square Ising torus with unit nearest-neighbour coupling and even side $N$ large, every point of $|s|=1$, $s=\sinh(2\beta)$, lies within $C/N$ of a zero of the partition polynomial in $s$, with absolute $C$. Any domain mapped holomorphically by $s$ into the plane minus those zeros incurs curvature $-1$ distance at least $\log N-O(1)$ from $s=0$ to the circle, and $2\log N-O_{s_0}(1)$ to fixed $|s_0|>1$.

## Why it works

CHECKED. A zero-free subsequence makes $v_j$ harmonic. Apply Harnack to a constant minus $v_j$ on smaller discs, using positive-side contact to prevent escape to minus infinity. A subsequential limit touches $\Re z$ below it on the right, hence equals $\Re z$ throughout by the minimum principle and continuation. Left contact contradicts that identity.

PROVED strategy. If a hole of size $C_j/N$ with $C_j\to\infty$ existed, move its centre along the wall away from singular endpoints by order $C_j^{2/3}/N$ and rescale by $C_j^{1/3}/N$. Subtract the harmonic part of the bulk pressure, normalize by the slope jump times volume and radius. The Ising product formula controls the upper error. To transport lower contact inward, average the superharmonic deficit on circles of half the remaining distance and pick a point on an inward arc. The exponentially small errors beat the geometric cost per step.

CHECKED metric step. Two zeros within $O(1/N)$ and mutually separated by $\gtrsim1/N$ give density $\gtrsim N$ on the circle by comparison with the twice-punctured plane after affine scaling. Compare inside with the disc of radius $1+M/N$ for large fixed $M$. A positive interior maximum of the log density ratio contradicts $\Delta\log\lambda=\lambda^2$. Invert for the exterior, counting infinity as a puncture. Integrate up to first and from last crossing.

## Limits

Limiting zero density alone allows holes. Both contact points must stay off the interface. The uniform Ising estimates use the CITED Kaufman formula and model-specific mode sums. I did not reprove those sums or the upper distance asymptotics.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED diagnostic only. For proposed competing pressure branches first test for two separated contact points after subtracting the same harmonic background. Without them there is no wall conclusion. A wall would obstruct the distance method, with no implication that a mass gap is absent.
- Fisher zeros of the three-dimensional Ising model (2026-12-26) — ARGUED possible local spacing test if estimates on both sides of a complex phase boundary become available.
