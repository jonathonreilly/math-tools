---
name: Shared resource grid with a second price scale
does: Keep an exact path objective while allowing a small additive error in each resource coordinate.
use_when: A cheap representative can use up the error budget of a penalized dynamic program.
kind: multiscale
field: Graph algorithms
status: proved
checked: CHECKED by hand the local variance bound, variation charge and final price telescope. Secondary counters and full complexity not verified.
source: https://hexagonmath.org/2612.08123v1 §§2–4, Local rounding, Stopping scales, shadow graph and equations (8)–(22)
found: 2026-12-26
---

## Statement

PROVED. For a finite directed multigraph, a source, \(d\ge1\) nonnegative rational additive resources, nonnegative rational prices and budgets \(B_i\), and rational \(0<\epsilon\le1\), one can deterministically store at most \((C/\epsilon)^d\) paths per vertex. Every simple source path \(Q\) within all budgets has a stored path \(Z\) to its endpoint satisfying
\[
 p_Z\le p_Q,\qquad c_i(Z)\le c_i(Q)+\epsilon B_i.
\]
All stored paths obey augmented budgets. Reported time is \(C^d\epsilon^{-2d-O(1)}(m+n\log(n+2))\operatorname{poly}(d,L)\) for \(n\) vertices, \(m\) edges and bit parameter \(L\) including common price denominator, scaled price lengths and logarithmic size and accuracy costs.

## Why it works

Delete edges violating zero budgets, normalize the rest, scale prices to integers. Track a center \(b\) for an unknown comparator prefix \(S\) and an actual vector \(X\). For wall distance \(\alpha\), penalize \(X-b\) one-sidedly by \(f(x)=(x_+/\alpha)^2/(1-x_+/\alpha)\) below the wall and \(+\infty\) beyond it. Charge \(b-S\) symmetrically in the proof. Use a mesh proportional to \(s^3/\alpha\) where \(s=\alpha-|b-S|\), rounded through dyadic scales. CHECKED. Two adjacent roundings of an increment \(c\) from a grid point have a mean-preserving mixture with variance at most mesh times \(c\). This pays for curvature \(O(\alpha/s^3)\) away from the wall. Near it round up to help the actual path. Coarsenings cost margin, payable from total variation of two monotone bounded paths via hysteresis.

At the first multiplier \(2\beta\) with a nearby prefix saving more than \(d/(2\beta)\), use the preceding scan’s graph of legal offers, including losing offers. Continue the cheaper prefix on it using its own resources. With rounded node potential \(\phi\) charge \(\beta p_e+\phi(u)-\phi(v)\). A seed charge at least \(\beta p_W-\phi(u_0)\) gives an upper bound on the true final price after telescoping. The paper retains at least \(d/2\) scaled seed saving after clipping, so a charge comparison error of \(1/8\) still wins. Without a stop, final excess below one integer unit suffices.

## Limits

The telescope alone cannot guarantee a feasible suffix. The proof tracks both actual paths against one nominal grid and bounds scalar charge errors with additional counters. The no-stop premise must cover every nearby state, including states chosen later. Large dimension or nonmonotone accumulated resources are obstacles.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. A path search could choose among already proved scale changes with additive losses. Reject if any error budget per scale has a fixed positive floor or if paths branch into sums of weights. No such bounded-resource reduction identified.
