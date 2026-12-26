---
name: Curvature quotient for a covariance-path Hessian
does: A corrected first variation converts the second derivative of a nonlinear Gaussian recursion into three negative squares.
use_when: Moving variance between layers gives an indefinite Hessian and the terminal payoff is concave.
kind: bound
field: Parisi equations and spherical perceptrons
status: proved
checked: CHECKED by Codex — checked the differentiated generator and quotient-square identity. Existence, extension to nonsmooth terminals and uniform strictness were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L1371-L1412 §3, PDE class | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L1525-L1650 §3, Hessian and concavity
found: 2026-12-22
---

## Statement

**PROVED, smooth strictly concave case.** Let \(q\) be smooth on \([0,1]\), \(q(0)=0,q(1)=Q>0,\dot q>0\), and \(\eta\) smooth with zero endpoints. Let \(u\) be smooth with all derivatives of order at least two bounded and \(u''\le-\rho<0\). Solve
\[
 f_s=-\dot q(f_{zz}+s f_z^2)/2,\quad f(1,z)=u(z)
\]
in the quadratic-growth class with at most linear gradient. Write \(a=f_z,\ k=-f_{zz},\ U=f_{zz}+s a^2,\ v=\partial_\epsilon f_{q+\epsilon\eta}|_0,\ l=(v+\eta U/2)_z\). Evaluate integrands along \(dZ_s=\sqrt{\dot q}\,dW_s+\dot q s a\,ds,\ Z_0=0\). Then
\[
 \partial_\epsilon^2 f_{q+\epsilon\eta}(0,0)|_0=
 -\frac{l(0,0)^2}{k(0,0)}
 -E\int_0^1\frac{\dot q}{k}(l_z-lk_z/k)^2 ds
 -\tfrac12 E\int_0^1\eta^2 k^2 ds .
\]

## Why it works

**PROVED.** With \(\mathcal D=\partial_s+\dot q\,\partial_{zz}/2+\dot q s a\partial_z\), one has \(\mathcal DU=a^2,\ \mathcal Dv=-\dot\eta U/2\). The correction removes the derivative of the path variation. Two integrations by parts in time give the second derivative as the integral in expectation of \(\dot q s l^2-2\eta a l-\eta^2 k^2/2\).

**CHECKED.** Differentiating the corrected equation gives \(\mathcal Dl=-\eta ak+\dot q s k l\) and \(\mathcal Dk=\dot q s k^2\). Therefore \(\mathcal D(l^2/k)=-2\eta a l+\dot q s l^2+(\dot q/k)(l_z-l k_z/k)^2\). Integrate using \(l(1,\cdot)=0\). Uniform negative terminal curvature and the flow Jacobian justify positive \(k\) in this version.

## Limits

**PROVED.** The paper regularizes before dividing by curvature. The hinge needs a further uniform curvature-in-expectation bound on a fixed spatial interval. General nonconcave activations need different methods.

## Tried on

- **ARGUED · SU(2) (2026-12-22), failed for a direct scalar Wilson reduction.** On a one-parameter subgroup the Wilson log weight is proportional to \(\cos z-1\). Its second derivative changes sign. A global positive curvature denominator thus fails already on a single plaquette. Local regular charts would need separate exit control.
