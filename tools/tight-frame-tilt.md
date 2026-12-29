---
name: A tight frame defeats uniform curvature after Gaussian observation
does: Produce negative curvature in any prescribed direction by canceling a linear tilt and varying the row signs of a frame.
use_when: A proposed proof needs the same high-frequency subspace to work for every conditioning of a spherical hidden variable.
kind: counterexample
field: Gaussian observation and lattice gauge theory
status: conditional
checked: CHECKED the conditional density and Wilson realization by hand, and frame, sign and curvature arithmetic in Lean (assistant)
source: Deduction here from the observation identity in https://mathpreprints.org/PDZFK.HPTZD/v1.pdf §10.3, (10.6), p. 45. The source does not claim this obstruction.
found: 2026-12-26
---

## Statement

CHECKED. Fix $A\in\mathbb R^{m\times d}$ with unit rows and $A^T A=(m/d)I$, $d\ge2$. Allow every diagonal sign matrix $D$ on $\mathbb R^m$. Let $X=DAu$ with $u$ on the unit sphere, with distribution proportional to $e^{b\cdot X}$ relative to uniform area for some fixed $b\in\mathbb R^m$. Let $Y=X+\kappa^{-1/2}\xi$ with independent standard Gaussian noise, $\kappa>0$. Write $H_D(y)$ for the Hessian of the negative log-density of $Y$.

At $y=-b/\kappa$ every $D$ gives a negative eigenspace of dimension $d$ if $\kappa>d^2/m$. More strongly, for every fixed $v\ne0$ there is a $D$ such that
$$v^T H_D(-b/\kappa)v\le \kappa(1-\kappa/d)\|v\|^2.$$
Thus when $\kappa>d$ no fixed nonzero subspace has nonnegative curvature for all these conditionings. The sign choice can depend on the direction.

## Why it works

CHECKED. Differentiating the Gaussian convolution gives $H_D=\kappa I-\kappa^2\operatorname{Cov}(X\mid Y)$. At the indicated observation the linear tilt cancels. The quadratic weight is constant because $\|X\|^2=m/d$. The posterior is uniform on the hidden sphere. Its image has covariance $DAA^TD/d$, whose nonzero eigenvalues are $m/d^2$. Averaging over signs deletes the off-diagonal terms and leaves $I/d$. Choose a sign pattern attaining at least the mean variance in the specified direction.

## Limits

With the subspace allowed to depend on $D$, the orthogonal complement of the image always has curvature $\kappa$. A bad conditional Hessian does not rule out an integrated logarithmic Sobolev inequality. The construction uses a spherical hidden variable and attainable frames. A proof restricted to typical data needs a separate probability estimate. Lean checks tightTriple, chooseTriple and negativeHessian in work/Trace.lean for the arithmetic of the example only.

## Tried on

- Yang–Mills mass gap (2026-12-26) · CHECKED · Worked as an obstruction. On a periodic four-dimensional SU(2) Wilson lattice with every side at least three, freeze all links except one unit quaternion $u$. Its six incident plaquette half-traces can have any six unit rows. Orient each to use $u$ forwards and put the transverse links at identity. Each opposite parallel link $w_i$ then gives $\frac12\operatorname{ReTr}(u w_i^{-1})=u\cdot w_i$, and they are distinct. The Wilson tilt is $b=\beta\mathbf1$. In two mutually orthogonal coordinate planes take one triple per plane with rows $(1,0),(-1/2,\sqrt3/2),(-1/2,-\sqrt3/2)$. Thus $m=6,d=4$. At the canceling observation the covariance has four eigenvalues $3/8$ and two zeros. At precision $>4$ even a preselected one-dimensional test fails for some row signs. For each finite coupling and strict failure the Hessian varies continuously, so a neighborhood of conditioning and observation data has positive probability. No cutoff-uniform lower probability is asserted.
- Yang–Mills mass gap (2026-12-26) · ARGUED · Failed route for fixed linear contrasts required to work for every frozen exterior and every observation. Test a proposed repair by checking whether its good subspace may follow the frame and whether the uncontrolled covariance directions can be handled separately. The unconditional law of the plaquettes and the physical transfer spectrum remain open here.
