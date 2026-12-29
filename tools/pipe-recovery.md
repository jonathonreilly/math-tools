---
name: Cancelling axial frequency in cylindrical velocity recovery
does: Recovers all velocity components from two scalar quantities without growth in the axial frequency.
use_when: Estimating incompressibility term by term introduces a large Fourier parameter near the axis.
kind: bound
field: Hydrodynamic stability
status: proved
checked: CHECKED here by Cartesian product differentiation, cancellation, smooth coercivity and norm constants
source: https://mathpreprints.org/HJXHM.JJGFK/v1.pdf §2, Lemma 2.2 and Proposition 2.5, pp. 7 and 11–12
found: 2026-12-26
---

## Statement

PROVED. On the unit circular pipe periodic in \(z\), use a smooth divergence-free no-slip mode \(e^{i(n\theta+lz)}\), \(n\in\mathbf Z\setminus\{0\},\ l\ne0\) an allowed axial frequency. Set
\[
 W=ru_r,\quad U=(x_1,x_2,0)\cdot\Delta u,\quad
 W_1=(\partial_r^2+r^{-1}\partial_r-n^2/r^2-l^2)W-\frac{2rl^2}{n^2+r^2l^2}W'.
\]
Read these as scalar mode coefficients. With \(L^2(r\,dr)\) norms and \(H^2=\|U\|^2+\|W_1\|^2\) (here \(H\) is a number),
\[
 \|u_r\|\le\frac{2\|W_1\|}{|n|\sqrt{n^2+l^2}},\qquad
 \|u_z\|\le 2H/|l|,\qquad \|u_\theta\|\le3H/|n|.
\]

## Why it works

CHECKED. Product differentiation gives \(\Delta W=U-2il u_z\). Substitute \(2il u_z=U-W_1-2rl^2W'/(n^2+r^2l^2)\) into \(in u_\theta=-W'-ilru_z\) before taking norms. The result is
\(in u_\theta=-n^2W'/(n^2+r^2l^2)-r(U-W_1)/2\).
Set \(D^2=\|W'\|^2+n^2\|W/r\|^2+l^2\|W\|^2\). Since \(W\) vanishes at both endpoints, integration by parts yields
\[
 -\Re\langle W_1,W\rangle=D^2-
 \int_0^1\frac{2r^2l^2n^2}{(n^2+r^2l^2)^2}\frac{|W|^2}{r}\,dr
 \ge D^2-\tfrac12\|W/r\|^2\ge D^2/2 .
\]
The first inequality uses \(4ab\le(a+b)^2\) and the second uses \(|n|\ge1\). This gives \(D\le2\|W_1\|/\sqrt{n^2+l^2}\). Also \(2rl^2/(n^2+r^2l^2)\le|l/n|\), hence \(\|\Delta W\|\le3\|W_1\|\). These bounds give all three constants.

## Limits

The axisymmetric and axially constant modes require other arguments. I checked the recovery using the coercivity estimate, without auditing that estimate's domain extension, the CITED linear bounds or the nonlinear threshold.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The kinematic differentiation commutes with a flat Fourier decomposition. Covariant derivatives introduce curvature terms whose sign and cutoff dependence would require new control.
- Navier–Stokes regularity (2026-12-26) — ARGUED, a possible component for modal estimates in a pipe. It excludes the very zero modes that must be controlled separately and gives no large-data result.
