---
name: Charging contacts at unrelated smoothing radii
does: Bound the outer mass of a contact set for one measure by a larger region’s mass for a second measure.
use_when: A derivative test is available far below the scale at which a different density crosses a threshold.
kind: comparison
field: Geometric measure theory
status: proved
checked: Codex derived an explicit radius choice and checked both disjoint selections and the outer-measure argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-regularity-of-stationary-integral-varifolds-September-23-2026/paper.pdf §6, charging the contact measure
found: 2026-12-22
---

## Statement

**PROVED.** Let $h,\nu$ be finite positive measures on $\mathbb R^m$. Write $\mu_s=G_s*\mu$ with $G_s$ the probability Gaussian of covariance $s^2I$. For every $x$ of a set $A$ assume some $0<u_x\le s_x$ satisfies
\[
 \nu_{s_x}(x)\ge c\theta,\qquad \nu_{\sqrt2s_x}(x)\le C\theta,\qquad
 h_{u_x}(x)\le C\theta
\]
for common $c,C,\theta>0$. Choose $L\ge1$ such that $2^{m/2}e^{-L^2/4}C\le c/2$. If a Borel set $E$ contains every $B_{Ls_x}(x)$ then $h^*(A)\le C'(m,c,C,L)\nu(E)$. No regularity or measurable choice of the radii is needed.

## Why it works

**CHECKED.** The ratio of the two Gaussian kernels outside the large ball is at most $2^{m/2}e^{-L^2/4}$. Hence $\nu(B_{Ls_x}(x))\ge(c/2)(2\pi)^{m/2}\theta s_x^m$, which also bounds the radii. Select disjoint large balls in decreasing dyadic size bands. Assign each center to an intersecting selected ball of radius $R$ at least half its own radius. Assigned centers lie within $3R$ and their small radii are at most $2R/L$.

For each such group select disjoint small balls whose fivefold dilates cover the centers. The selected radii satisfy $\sum u_j^m\le(3+2/L)^m R^m$ by ordinary volume. On a fivefold ball the defining Gaussian is at least $(2\pi)^{-m/2}e^{-25/2}u_j^{-m}$. Thus the total outer mass there is at most a constant times $\theta R^m$, paid by the selected large ball. Sum over the disjoint large balls.

## Limits

**CHECKED.** Merely covering centers by enlarged balls would lose the assignment inequality on radii. Without the second Gaussian upper bound, mass far outside the proposed paying ball can cause the threshold crossing.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** For positive measures of defective blocks, check two-scale bounds at the first coarse threshold and a finer conditional upper bound on the same centers. A signed action difference cannot be used as $\nu$. Reject if obtaining positivity first loses an extensive bulk term.
