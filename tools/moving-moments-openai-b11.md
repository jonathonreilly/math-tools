---
name: Removing a matrix first moment on shrinking spheres
does: Convert an averaged transfer-density bound into high derivative control without differentiating the density.
use_when: Transfer preserves constants and a coordinate family but matrix first moments need not vanish.
kind: rigidity
field: Inverse boundary problems
status: proved
checked: CHECKED by Codex for factor order, interpolation exponents and the cubic symbol. Existence of the transfer density and the global gauge argument not verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Determination-of-a-metric-and-a-unitary-connection-from-one-boundary-patch-October-5-2026/paper.pdf §6.2–6.6, weighted moments through strict improvement | https://github.com/openai/math/blob/25d68c071b/preprints/Smooth-Anisotropic-Uniqueness-in-the-Calderon-Problem-from-One-Boundary-Patch-September-24-2026/paper.pdf §6.1–6.4, affine reproduction
found: 2026-12-22
---

## Statement

**PROVED · Local steps, with the transfer hypothesis exposed.** Work in a bounded coordinate region in $\mathbb R^n$, $n\ge3$, with a compact core and a fixed open buffer around it. Let $0<r\le1$ be a variable radius with $r^{1/p}$ uniformly Lipschitz. Set $d_*=10+n/2$, $p>2d_*$, integer $m\ge10+3d_*$. Suppose finitely many paired two-component columns $v_1,v_2$, including all columns of coordinate matrices $X_1^l,X_2^l$ for $1\le l\le n$, have uniform $C^m$ bounds on a neighborhood containing the sampling segments. Suppose
\[
 v_2(y)=\int\psi_y(\omega)v_1(x(y,\omega))\,d\sigma_y,\quad
 \int\psi_y\,d\sigma_y=I,\quad |x-y|\le Cr,\quad
 \int\!\int|\psi_y|^2\,d\sigma_y\,dy\le C
\]
on the buffer, with probability measures on the fibers. Assume uniform $C^{m+1}$ bounds on the first family $v_1$ including $X_1$, and uniform invertibility of $D\mapsto(\sum_i D^i\partial_i X_1^l)_l$. This gives $C^m$ bounds on the inverse. Define $D$ by output $X_2-X_1$ and $R=v_2-v_1-D^i\partial_i v_1$. Then
\[
 \|D/r\|_2+\|R/r^2\|_2\lesssim1,\qquad
 |\partial^{\le10}D(y)|\lesssim r(y)^{1/2},\quad
 |\partial^{\le10}R(y)|\lesssim r(y)^{3/2}
\]
on the core for sufficiently small $r(y)$ in the pointwise estimates. Uniform constants depend on the preceding bounds, dimension, $p,m$ and buffer.

## Why it works

**CHECKED** Write $M^i=\int\psi_y(x^i-y^i)d\sigma_y$ and $\rho=\|\psi_y\|_2$. A Taylor expansion costs $Cr^2\rho$ after the $M^i\partial_i$ term. Applying this to the coordinates gives $|D-M|\le Cr^2\rho$, with the derivative matrices always on the right. Thus $D$ is a smooth replacement independent of the varying kernel when the paired data are fixed. In the scalar paper affine reproduction gives $D=0$ directly.

On a ball of radius $s=r(y)^{1/(2d_*)}$ the radius is comparable to $r(y)$ since $1/(2d_*)>1/p$. For $j\le10$, Taylor expansion on the rescaled unit ball bounds a derivative by $C(s^{-j-n/2}\|u\|_{L^2(B_s)}+s^{m-j}\|u\|_{C^m})$. This costs at most half a power of $r$ and the last term costs at most $Cr^{3/2}$.

**PROVED · Further upgrade.** Assume $\frac12\Re\operatorname{tr}X_j^l=y^l$ on both sides. Let $qZ=Z-\frac12\Re\operatorname{tr}(Z)I$, $W=qD$. Suppose a smooth uniformly elliptic inverse metric $a$ and a bounded smooth real-linear zeroth-order term $B$ give
\[
 \Pi_a(a^{li}\partial_l W^j+a^{lj}\partial_lW^i)+B^{ij}W=E^{ij},
\]
where $\Pi_a$ removes the $a^{-1}$ trace. Assume uniform coefficient derivatives through order eight, $|\partial^{\le8}E|\le Cr^{3/2}$, and each target can be reached along a bounded-length core path from a vanishing two-jet of $W$ with $r$ no larger than the target radius throughout. Then $|\partial^{\le9}D|\lesssim r^{3/2}$. Indeed, the missing real scalar part of $D^l$ equals $-\frac12\Re\operatorname{tr}(W^i\partial_i X_1^l)$. The twice prolonged principal symbol is injective. In orthonormal coordinates a homogeneous cubic in its kernel obeys $\partial_i Z_j+\partial_j Z_i=2\delta_{ij}\sigma$, $\sigma=\mathrm{div}(Z)/n$. Permute one derivative and take divergence to obtain $(n-2)\partial_{ij}\sigma=-\delta_{ij}\Delta\sigma$. Tracing gives zero Hessian, hence zero third derivatives of $Z$. A uniformly bounded left inverse expresses third derivatives via two-jets of $W,E$. Integrate this closed system along the path from zero, then differentiate it up to six more times.

## Limits

The paper obtains this system by choosing harmonic jets with zero combined gradient before differentiating and projecting the spatial and matrix traces separately. The equation and the vanishing initial jets are extra input. The affine estimate by itself loses half a power. Dimension two breaks prolongation. The reported gain uses one fixed spatial dilation throughout shrinkage.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct estimate for rough Wilson configurations. A proposed application to blocked covariant probes should first check a uniform lower singular value for the coordinate map and uniform $C^m$ control in physical coordinates. Lattice differences costing inverse powers of the spacing kill this route.
- **ARGUED · Inverse problems for higher-rank connections (2026-12-22), untested.** Test whether a normalized trace fixes the scalar displacement and zero-gradient jets still span with a uniform inverse.
