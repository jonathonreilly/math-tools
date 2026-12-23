---
name: Strict resolvent bound from a Bochner defect
does: Promote a nonnegative local differential defect to a pointwise surplus proportional to total mass.
use_when: The minimum principle gives no uniform margin across changing discretizations of a fixed geometry.
kind: bound
field: Hyperbolic geometry
status: proved
checked: CHECKED by Codex — checked the resolvent identity, Green lower bound and behavior at simple zeros.
source: https://hexagonmath.org/2612.05734v1 — §3, Green function argument for the strict Weil–Petersson Hessian bound
found: 2026-12-22
---

## Statement

PROVED (resolvent step). On a closed hyperbolic surface with $\Delta=\operatorname{div}\nabla$ let $u\ge0$ be smooth with $(\Delta+4)u\ge0$. If $D$ is the diameter, put
$$g(D)=\frac{1}{2\pi}\left(\frac{\cosh D}{2}\log\frac{\cosh D+1}{\cosh D-1}-1\right).$$
Then everywhere
$$(-\Delta+2)^{-1}u\ge u/6+(2/3)g(D)\int u\,dA.$$
For a real symmetric trace-free Codazzi tensor $b$ the paper uses $u=\|b\|^2$.

## Why it works

CHECKED. Apply $-\Delta+2$ to the difference from $u/6$. The result is $(\Delta+4)u/6$ with integral $2\int u/3$. The positive hyperbolic Green function above has series $(2\pi)^{-1}\sum_{k\ge1}(\cosh r)^{-2k}/(2k+1)$, hence decreases. Sum over lifts and retain a shortest lift. The tail converges since orbit counts grow at most like $e^r$ against $e^{-2r}$ decay. In an isothermal chart $u=2|q|^2/\chi^2$ with holomorphic $q$ and metric factor $\chi$, so $\Delta\log u=-4$ off zeros. Smoothness extends the nonnegativity across them.

## Limits

At a simple zero $\|b\|$ need not be differentiable. Interpret the squared gradient in the paper by continuous extension. The constant decays with diameter. I did not check the complete second variation formula or compactness argument.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested. Seek a nonnegative defect for a gauge-invariant transfer functional and a positive resolvent on a fixed physical block. Kill the proposal if the kernel floor is only in lattice units or requires an already massive gauge propagator.
