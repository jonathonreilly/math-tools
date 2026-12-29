---
name: Rate-limited quantiles with a movable threshold atom
does: Get sharp crossing-time bounds under a speed cap from a small moment representation.
use_when: Monotone histories share integrated readings and the target is a first passage time.
kind: bound
field: Inverse problems
status: proved
checked: Codex checked the measure floor, dual signs and local moment correction by hand, not numerical brackets.
source: https://doi.org/10.5281/zenodo.25654041 (§§4.2–4.5, pp. 8–11)
found: 2026-12-26
---

## Statement

PROVED in the source's two-clock setting. CHECKED form with the quadrature as input. Fix \(0<a<b<1,\ p=1/2,\ B>1\), \(K_z(y)=\sqrt{1-zy}\), and \(\phi=(1,y,K_a,K_b)\). Suppose the uniform law on \([0,1]\) has the same \(\phi\)-moments as positive masses \(w_0,w_p,w_h\) at \(0,p,h\) with \(p<h<1\). For nondecreasing \(B\)-Lipschitz \(F:[0,1]\to[0,1]\) with endpoints 0 and 1 and \(\int\phi(F(u))du=\int\phi(y)dy\), the first time \(F\ge p\) has minimum and supremum
\[
 p/B+(1-1/B)w_0,\qquad p/B+(1-1/B)(w_0+w_p).
\]

## Why it works

CHECKED. The pushforward law dominates \(dy/B\) by traversal time on every interval. Conversely this dominance makes the quantile continuous with slope bounded by \(B\) in difference quotients, allowing flat pieces at atoms. Remove that uniform component and renormalize. The residual law has the same moments, and the time is the mass of \([0,p)\).

In the span of \(\phi\) interpolate values \(1,0,0\) and \(1,1,0\) at the nodes, both with derivative zero at \(h\). The two nonlinear second derivatives have strictly monotone ratio with nonvanishing derivative. Thus any non-affine combination has at most one simple second-derivative zero, giving at most three zeros counted with multiplicity. This gives invertibility. The lower interpolant decreases to zero at \(p\), stays nonpositive thereafter and touches zero at \(h\). The upper rises then falls between 0 and \(p\), then falls to a double zero at \(h\) and rises. Rolle's theorem exhausts both derivative zeros in each case. Integrate these bounds on the indicator using the quadrature. For sharpness move \(p\) slightly left. The Jacobian in three masses and \(h\) has columns \(\phi(0),\phi(p),\phi(h),w_h\phi'(h)\), invertible by the same zero count. Mix back the floor.

## Limits

ARGUED. Only a supremum on the high side, because an atom at \(p\) does not count. The residual moments stay unchanged only for uniform reference moments. For \(B=1\) only the identity works.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Use as a warning for inferring a low-energy threshold from finitely many spectral moments. A discrete finite-box spectrum lacks the required uniform floor. No direct use.
