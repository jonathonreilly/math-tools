---
name: A one-way argument barrier for paired leaves
does: Turn a continuous invariant foliation into ordered graphs with complete rational periodicity.
use_when: Relative angular displacement can change sign but vertical pairs have oppositely ordered neighbors in time.
kind: rigidity
field: Billiards and twist maps
status: proved
checked: Author of this entry checked the sign barrier, diagonal-cover recurrence and momentum closure by hand.
source: §2 twist signs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Continuous-Phase-Foliations-Create-Analytic-Caustic-Collars-September-24-2026/build/sections/geometry.tex#L46-L93 | §2 separation and rational graphs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Continuous-Phase-Foliations-Create-Analytic-Caustic-Collars-September-24-2026/build/sections/geometry.tex#L133-L369 | §2 stationary closure https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Continuous-Phase-Foliations-Create-Analytic-Caustic-Collars-September-24-2026/build/sections/geometry.tex#L382-L429 | §5 inward derivative https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Continuous-Phase-Foliations-Create-Analytic-Caustic-Collars-September-24-2026/build/sections/caustics.tex#L68-L114
found: 2026-12-22
---

## Statement

**PROVED.** In a bounded strictly convex planar table with a smooth simple closed regular boundary of positive curvature, take the billiard map on outgoing rays in arclength and angle \(0<\delta<\pi\) from the positive tangent. Suppose an invariant open annulus containing all \(0<\delta<\eta\) for some \(\eta>0\) is homeomorphic to \(\mathbb S^1\times(0,1)\) with each circle an individually invariant essential simple closed curve. Write the oriented line as \(z\cdot n_\theta=p\), direction \(e_\theta=(-\sin\theta,\cos\theta)\), \(n_\theta=(\cos\theta,\sin\theta)\), and \(h\) for boundary support. Then all leaves are jointly continuous graphs \(p=g_b(\theta)\), strictly decreasing in a suitable parameter \(b\), with uniform limit \(h\) at zero. Each sufficiently small positive rational rotation \(l/q\) occurs on exactly one leaf and its angular lift satisfies \(F_b^q(\theta)=\theta+2\pi l\) everywhere.

For \(\mathcal S(\theta,\theta')=2h((\theta+\theta')/2)\sin((\theta'-\theta)/2)\), any chain with positive sufficiently small angular steps, total advance \(2\pi l\) and stationary interior action closes also in momentum. Its action is constant on any \(C^1\) family of such chains at fixed \(q,l\).

## Why it works

**CHECKED.** For two lifted orbits write \(x_j\) for their angular difference. At a coincidence of angles for distinct states, \(\partial_p\theta_+<0<\partial_p\theta_-\) gives \(x_{j-1}x_{j+1}<0\). Lift the argument of \((x_j,x_{j+1})\) continuously on the pair plane, or the ordered strip of same-leaf parameter pairs \(0<\beta-\alpha\le2\pi\). Normalize at large separation or at the strip edge. Simultaneous deck shifts preserve it. A positive quarter-turn between successive vectors would force a zero middle entry with equal exterior signs. Thus by continuity the increment lies in \((-3\pi/2,\pi/2)\). An upward crossing of \(\pi/2+\pi m\) is impossible since the old sine and new cosine represent the same middle entry. A sign reversal prevents recurrence.

**PROVED.** On a plateau of translation numbers a vertical pair would give an open sign-reversing set after backing up one step and perturbing onto distinct leaves. Quotient only by simultaneous deck shifts. Equal translation numbers bound relative drift by \(4\pi\), so the saturation has finite lifted product area. Recurrence contradicts the barrier. Off plateaus, approach an intermediate rational from both sides. Ordered circle iteration pins the full iterate to the deck shift at the crossing. Periodicity and the barrier force a graph there. Density gives nondecreasing angular coordinates, and the twist signs exclude equality. Ordered graphs then rule out rational plateaus since recurrence would make the same iterate a deck shift on the whole plateau. Finally the initial graph determines the final momentum from the angle. Differentiating the action leaves just the cancelling endpoint terms.

## Limits

**CHECKED.** In the later analytic parametrization \(\theta=\Theta(y,t)\) even in \(t\), the support at fixed \(\theta\) moves inward by \((h+h'')\Theta_y(y,0)^2t^2/8+O(t^4)\), with \(y\) the angular inverse at zero. This uses evenness and positive curvature. **CITED.** Analytic mesh estimates and ellipse rigidity require the companion. The barrier alone supplies no analyticity. A Cantor family cannot substitute for the open annulus in this proof.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. The transfer problem lacks an ordered circle with two strict twists. Scalar ordering of traces does not order the underlying group elements.
- ARGUED · Birkhoff rigidity under sparser integrability assumptions — test whether the rational crossing argument can survive gaps in the foliation. The open-set recurrence step fails without replacement.
