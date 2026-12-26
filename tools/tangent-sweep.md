---
name: Shell concentration by sweeping tangent disks
does: Concentrate two shell measures in one cap using only an interior budget for the second measure.
use_when: A maximizing radius depends on the center and the total exterior mass is too expensive.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by the tangent entry calculation and a clipped monotone integral
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Endpoint-Gradient-Bound-for-the-Centered-Disk-Maximal-Operator-September-26-2026/article.pdf §2, thin shell concentration, balanced kernels and affine cancellation
found: 2026-12-22
---

## Statement

**PROVED** For finite positive Borel measures $S,\nu$ on $\mathbb R^2$, $U>0$, $T\ge0$, $0<\rho\le1$, $0<\delta\le\rho^2/1600$, write $A=\nu(\mathbb R^2)/U$. Outside one Borel set of centers of area at most
$$
 C\left(A^2\delta/\rho+A\delta(1+T/U)/\rho^2\right)
$$
with absolute $C$, simultaneously for every $1\le r\le2$, let $D=\{y:||y-x|-r|\le\delta\}$. If $\nu(D)\ge U$ and $S(B(x,r-\delta))\le T$ (open balls), some $z\in D$ has $(S+\nu)(D\setminus B(z,\rho))\le2U$.

## Why it works

**CHECKED** On failure average over shell anchors $z$ with $d\nu(z)/U$. Remote $\nu$ mass $>U$ costs a strip of width at most $13\delta/\rho$ in the center variable by differencing squared distances. Otherwise remote $S$ mass exceeds $U$. Write $x=z+l\theta$, $1/2\le l\le3$, $v=200\delta/\rho^2$. Remote $y$ enters the growing disks $B(z+L\theta,L)$ at $L_*=|y-z|^2/(2(y-z)\cdot\theta)$. For shell pairs $||y-z|^2-2l(y-z)\cdot\theta|\le13\delta$, so the dot product is at least $\rho^2/12$ and $|L_*-l|\le78\delta/\rho^2$. At $l-v$ remote points already inside have squared distance from $x$ less than $l^2-2v\rho^2/6<(l-2\delta)^2$. Thus the remote disk mass clipped at $T+U$ grows by at least $U$ across the window. Integrating that increment costs at most $2v(T+U)$ per ray. Both tests depend only on $x,z$ after replacing shell coincidence by distance difference $\le2\delta$. This removes the radius union.

**PROVED** For smooth real disk averages at a radius beating both neighbors, mix the two adjacent $t^{-3}$-weighted radius intervals to zero the radial moment. Tangential integration kills the other component. For two such kernels the complex gradient measure can be multiplied in their difference by $1-\overline{y-x}/\overline{z-x}$, costing at most $2\rho$ on the cap.

## Limits

**ARGUED** The second term grows rapidly for small caps. The moment cancellation uses the planar gradient structure. I did not verify the later endpoint assembly.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no use seen without a monotone geometric sweep of the offending configurations.
- **ARGUED** Endpoint Sobolev regularity for higher-dimensional centered ball maxima (2026-12-22), test the moment multiplier first. A single radial identity plus skew moments need not recover all components on arbitrary shells.
