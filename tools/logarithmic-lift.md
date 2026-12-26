---
name: Lift a long geodesic with vanishing angular cost
does: Force minimizing rays in a rotational metric to project isometrically and compute their Busemann functions.
use_when: The angular metric coefficient grows at most linearly along base geodesics.
kind: rigidity
field: Riemannian geometry
status: proved
checked: Codex checked the logarithmic path, segment deficit and index-form scaling by hand.
source: https://arxiv.org/pdf/2612.41208v1, §3.1–3.4, pp. 5–10, Lemmas 3.1–3.2 and Theorem 3.3
found: 2026-12-26
---

## Statement

PROVED. On \(\mathbb R^3\) in cylindrical coordinates take
\(g=dr^2+h(r,z)^2 dz^2+f(r,z)^2d\theta^2\). Suppose \(h,f/r\) are smooth in \((r^2,z)\), equal to one at the axis, \(1/2\le h\le1,\ 0<f^2\le r\) off it. For the projection to \(N=\{r\ge0\}\) with the first two terms of the metric, put \(L=d_N(\pi p,\pi q)>0\). Then
\[
0\le d_g(p,q)-L\le\frac{(1+r(p))\pi^2}{2\log(1+L)}.
\]
All unit minimizing rays project to unit minimizing rays. If in addition \(h_r<0\) off the axis, \(-rh_r\) is bounded below by a positive constant for large \(r\) in every cone \(mr\le |z|\le Mr\), \(0<m<M<\infty\), and \(-z^2h_{rr}/h\to+\infty\) as \(|z|\to\infty,\ r/|z|\to0\), then every ray from \(p\) is outward radial and \(\lim_{t\to\infty}(t-d_g(x,\gamma(t)))=r(x)-r(p)\).

## Why it works

Along a unit base minimizer give the angle speed \(\Delta\theta/[(1+s)\log(1+L)]\), with \(|\Delta\theta|\le\pi\). CHECKED \(f^2\le r(p)+s\) and \(\sqrt{1+x}\le1+x/2\) give the bound. On a ray, bounded projected distance would confine its points to a compact cylinder. The deficit of each projected subsegment is bounded by the total deficit to any later time, hence vanishes.

In the base, \(\ddot r=hh_r\dot z^2\). A nonradial ray has \(|z|\asymp t\). A positive limiting radial speed would force \(-\ddot r\gtrsim1/t\), impossible. For zero limiting speed the curvature \(K=-h_{rr}/h\) has \(t^2K\to\infty\). A parallel normal varied by a bump on \([T,2T]\) costs \(O(1/T)\) in derivative energy but loses more to curvature. Reflection in the doubled base handles the axis. Finally compare the radial lower bound with the straight segment in \(N\).

## Limits

Angular winding is free to choose modulo a full turn. Prescribing an unbounded winding or superlinear squared fibre radius can defeat the estimate. I did not check every derivative estimate in the explicit example.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct use. A logarithmically cheap interpolation of a twist can occur in an abelian theory. It gives no positive inverse correlation length.
