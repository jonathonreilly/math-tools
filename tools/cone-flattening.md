---
name: Flattening a distance bisector to a cone
does: Provides a global lower bound for distance between points of a curved bisector using a radial nonexpanding map.
use_when: Two geodesic fans meet at a level of a difference of distances and have concave radial Jacobi fields.
kind: comparison
field: Riemannian geometry
status: proved
checked: CHECKED by Codex for the angular contraction on both fans and the opposite-point inequality.
source: https://hexagonmath.org/2612.07633v1 §7, Theorem 7.1 and Corollary 7.2, pp. 15–16
found: 2026-12-28
---

## Statement

**PROVED** with the good-level geometry made explicit. On a smooth Riemannian two-sphere take points at distance one and distances \(a,b\) from them. Suppose \(c=\{a-b=\tau\},\ 0\le\tau<1\), is a piecewise smooth simple closed curve splitting the sphere into two disks. Assume each disk decomposes into finitely many smooth minimizing polar sectors to the regular arcs, and digons between limiting geodesics at their endpoints. Sector metrics are \(dr^2+J_i(r,\theta)^2d\theta^2\), \(J_i\) concave in \(r\) with \(J_i(0)=0\) (as for nonnegative curvature). Along each arc use the same positive measure \(d\nu=J_1(a,\theta_1)|d\theta_1|=J_2(b,\theta_2)|d\theta_2|\) from the transverse projections. Take \(T=\int_c d\nu/b\) and cumulative angle \(\phi=\int^z d\nu/b\bmod T\). Then \(z\mapsto(b(z),\phi(z))\) on \(c\) extends to a 1-Lipschitz map of the sphere into the Euclidean cone of angle \(T\). For \(\pi\le T\le2\pi\), opposite angles give distance at least \((1-\tau)\sin(T/4)\).

## Why it works

**CHECKED.** Send each sector ray to the angle of its endpoint \(z\). Use radius \(r\) on the second fan and \((r-\tau)_+\) on the first. At the boundary these agree. Concavity gives \(J_i(r)\ge rJ_i(R)/R\) at terminal radius \(R\). The angular coefficient on the first fan is at most this bound because \((r-\tau)_+/(R-\tau)\le r/R\). Collapse each digon to its endpoint ray with the same distance-based radius capped at \(b(z)\). The maps agree along seams, so lengths decrease piecewise, with finitely many junction points bypassed by short detours. On the level \(b\ge(1-\tau)/2\). The cone cosine rule at \(T/2\) is increasing in each radius since the cosine is nonpositive, proving the claim.

## Limits

**ARGUED.** The cone measures separation in the fan metric. It does not directly bound lengths in a different conformal metric. I did not check the genericity reduction or any interval certificates for the paper's numerical constants.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. A gauge orbit space would need the stated fan decomposition and radial concavity. The Riemannian hoop inequality is the natural application, particularly to controlling a long level by its opposite points.
