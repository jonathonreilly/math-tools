---
name: Optimal geometric placement of depth constraints
does: Maximize a multiscale integral over measures with at most h interior atoms by placing them at consecutive powers of the scale ratio.
use_when: Dualizing a worst-depth constraint leaves a perspective of two nested tail masses.
kind: multiscale
field: Random self-affine projections
status: proved
checked: CHECKED by Codex by expanding the tail sum and compressing plateaus
source: https://hexagonmath.org/2612.09494v1 §2 (2.5) p. 6, Theorem 4.1 (4.1)–(4.2) p. 10
found: 2026-12-29
---

## Statement

PROVED as the optimization in Theorem 4.1. CHECKED in this generality. Let \(0<r<1,\ h\in\mathbb N,\ g\in\mathbb R,\ \tau\ge0\), A continuous on [0,1] with \(A(1)=0\). For probabilities on [0,1] supported on the endpoints and at most h additional points, set \(D(t)=\mu([t,1])\). The maximum of
\[
 \tau\mu\{1\}+\int_0^1[D(rt)A(D(t)/D(rt))-gD(t)]\,dt
\]
(with zero perspective at zero denominator) is attained on \(0,1,r,\dots,r^h\). To evaluate, start \(E_0=\tau-g\), put \(w_i=(1-r)r^i,\ b=rg/(1-r)\), and iterate
\(E_{i+1}=\max_{0\le z\le1}\{zE_i+w_i[A(z)-b(1-z)]\}\).
The answer is \(\max(0,E_h)\).

## Why it works

Write \(t=r^iu,\ r<u<1,\ y_i=D(r^iu)\). The y's increase at most h times for almost every u. Bound the bonus by \(\tau y_0\). Since \(\sum w_i y_i=y_0+\sum r^{i+1}(y_{i+1}-y_i)\), the integrand after shell averaging contributes
\((\tau-g)y_0+\sum w_i[y_{i+1}A(y_i/y_{i+1})-b(y_{i+1}-y_i)]\).
Flat steps pay zero. If a plateau precedes a nonpositive tail, erase the tail. If it precedes a positive tail, advance that tail by one place, multiplying it by \(1/r\). The resulting optimum is realizable simultaneously for all u by placing the increments at consecutive powers and unused mass at zero. Homogeneity with endpoint \(y_{i+1}=1\) gives the recurrence, then unused mass gives the positive part.

## Limits

The cutoff list is common to all paths. A path-dependent list or scale-dependent A can invalidate compression. The paper gets A by mixing entropy and divergence costs of tilted block laws. I did not verify the random-tree estimates or analyticity.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open. Look for a dual of the Wilson crossover estimate with two nested masses, a scale-independent perspective and no cost on plateaus. At three depths compare the reward for an identical increment before and after shifting it one level. A running coupling that changes the reward beyond the geometric factor invalidates this reduction.
