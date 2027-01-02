---
name: Convex closure of collision exchange moments
does: Determines a Maxwellian center and scale by minimizing one strictly convex objective.
use_when: Momentum and energy must vanish against the same relative-speed weight.
kind: construction
field: Kinetic theory
status: claimed
checked: Codex found a sign error on the rendered page and derived a corrected proof including coercivity
source: https://arxiv.org/pdf/2612.37323 §5 Thm 5.1 pp. 11–12, (45)–(51)
found: 2026-12-29
---

## Statement

CHECKED · repaired version. Let \(d\ge1,\ 0\le p\le1,\ q=1+p/2\). Take independent \(V\sim N(0,I_d)\) and \(W\) of a probability law with finite \(2q\) moment not supported at one point. For \(s>0,\ u\in\mathbb R^d\), put \(X=sV+u,\ r=X-W\). There is a unique solution to
\[
M=E[|r|^p r]=0,\qquad H=E[|r|^p(|X|^2-|W|^2)]=0.
\]
It minimizes \(F=E[(|r|^2/s)^q]\), with temperature \(s^2\). Use unit weight for \(p=0\).

## Why it works

CHECKED. Under the moment bound, differentiation on compact parameter sets gives
\[
\nabla_u F=2q s^{-q} M,\qquad
\partial_s F=q s^{-q-1}(H-2u\cdot M).
\]
Indeed \(2sV\cdot r-|r|^2=|X|^2-|W|^2-2u\cdot r\). The inner perspective is \(s|V|^2+2V\cdot(u-W)+|u-W|^2/s\). Along \((a,b)\) its second derivative is \(2|b-a(u-W)/s|^2/s\). For any nonzero direction this is positive with positive probability. Increasing convex composition and averaging give strict convexity, including at \(p=0\). Jensen gives
\(F^{1/q}\ge ds+(|u-EW|^2+E|W-EW|^2)/s\).
Sublevels stay compact in the open domain. This also proves existence.

CHECKED. [Slab.exchange](../work/2026-12-23/b19/Slab.lean) verifies the one-coordinate polynomial identity in the scale derivative. Summation gives the vector identity. The analytic steps above are hand checks.

## Limits

CHECKED. Equation (47) prints \(-q\), incompatible with (49). For \(d=1,p=0\) and independent standard Gaussians the inverse-square expectation is infinite. Equation (50) needs the negative momentum term above, and the cross term in (51) needs a factor two. If \(W\) is constant, take \(u=W,\ s\downarrow0\) to see nonattainment. ARGUED. This repair gives no propagation of chaos or limiting hierarchy.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. A compact group lacks the displayed quadratic perspective in its links. Restrict first to a periodic one-parameter subgroup, where globally strict convexity in angle is impossible.
