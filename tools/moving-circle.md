---
name: Moving circle barrier for a singular pencil equation
does: Force an endpoint coefficient into a half-plane using a circle tangent to the limiting solution.
use_when: A complex transport equation has a pole and a finite symmetry rotates the endpoint constraint.
kind: rigidity
field: Holomorphic foliations
status: proved
checked: CHECKED by Codex by differentiating the barrier at contact and expanding the endpoint
source: https://hexagonmath.org/2612.09474v1 §3 pp. 4–5, equations (4)–(5)
found: 2026-12-29
---

## Statement

PROVED. Let a complex solution v on \(0<t<\infty\) satisfy
\[
 dv/dt=t(1-tv)/(1-tv-t^3),\qquad 1-tv-t^3\ne0.
\]
Assume v has a finite limit at zero and \(-v(t)/t\to w\) at infinity. Then \(\Re w\le0\). If the same admissibility holds for endpoints \(\zeta w\) for all cube roots of unity, w vanishes.

## Why it works

Set \(e=t^{-3}, Z=1+v/t^2-e,\ b=3/(3+e)\). In log time \(Z'=3+e-2Z-1/Z,\ b'=3b(1-b)\). Test \(G=|Z|^2-b\Re Z\), initially positive because \(Z\sim-t^{-3}\). On the moving circle \(G=0\), the pole exclusion gives \(X=\Re Z>0\), and substitution yields
\(G'=(X/b)(1-b)(2+2b-3b^2)>0\).
A first contact from outside is impossible. Since \(Z=1-w/t+o(t^{-1})\) and \(1-b=O(t^{-3})\), \(tG\to-\Re w\). The three rotated real parts sum to zero, forcing all to vanish.

## Limits

In the fourth quadratic normal form the arc lift needs uniform transversality. Section 3 obtains this from the crossing sign of the angular velocity and a compact backward limit set. The normal form classification is CITED. A movable pole hit would invalidate the barrier. I did not verify that classification.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. Even for centre-charged quantities SU(2) supplies only two opposite rotations, insufficient to collapse the intersection of half-planes.
- Exceptional minimal sets on the complex projective plane (2026-12-29) — open beyond the special families. Seek a transverse arc and enough rotated endpoint inequalities.
