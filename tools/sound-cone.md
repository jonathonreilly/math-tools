---
name: A linear matrix inequality for causal pressure surfaces
does: Constrain stability and adiabatic sound speed by a convex pointwise constraint on pressure derivatives.
use_when: A pressure surface must interpolate data while obeying nonlinear restrictions on an isentropic response.
kind: construction
field: Mathematical thermodynamics
status: proved
checked: I derived the isentropic derivative and completed the square.
source: https://arxiv.org/pdf/2612.35843v1 §II, pp. 3–4, (14)–(21) and sampling (47)–(49)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(p=p(\mu,T)\) be real and \(C^2\) on a single phase. Put \(x=(\mu,T)^t,\ g=\nabla p=(n,s)^t,\ H=\nabla^2p,\ w=x^tg,\ e=w-p\), with \(n,w>0\). For fixed \(0<c_*^2\le1\),
\[
 H\succ0,\quad 0<(\partial p/\partial e)_{s/n}<c_*^2
 \quad\Longleftrightarrow\quad
 \begin{pmatrix}H&g\\g^t&c_*^2w\end{pmatrix}\succ0 .
\]
Consequently these conditions with affine boundary data define a convex set in pressure space. In any affine basis of pressures the pointwise tests are linear matrix inequalities.

## Why it works

**CHECKED.** Holding \(s/n\) fixed makes \(dg=g\,dt\) for a scalar differential. Hence \(dx=H^{-1}g\,dt,\ de=x^t dg=w\,dt,\ dp=g^tH^{-1}g\,dt\). Complete the square in the block form on \((v,a)\) using \(v+aH^{-1}g\). The leftover coefficient of \(a^2\) is \(c_*^2w-g^tH^{-1}g\). Every entry of the original block depends linearly on \(p\).

## Limits

**ARGUED.** Strict stability excludes phase boundaries and singular Hessians. No implication from positivity on a finite mesh to the full domain without a variation bound. For instance subtracting a narrow positive bump between grid nodes can reverse the Hessian there without changing any sampled derivative. The sampling distribution was not checked.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), direct substitution failed.** A log partition function in source coordinates has a covariance Hessian. The difference of the two volume Hessians need not be positive by convexity alone. Even two convex functions \(t^2\) and \(17t^2\) reverse the sign after weighting by 16. An independent joint covariance inequality is needed.
