---
name: One-sided phase increments for a lens map
does: Bounds argument loss uniformly over unimodular perturbations on every circular arc.
use_when: A close-to-convexity test needs control of the total turn and a pointwise derivative bound is too costly.
kind: bound
field: Geometric function theory
status: proved
checked: Codex verified the logarithmic derivative, wrap-around bound and Poisson transfer
source: https://arxiv.org/pdf/2612.37391 §§2.2–2.3 Lemmas 4–6 pp. 8–14, especially (29)
found: 2026-12-29
---

## Statement

PROVED. For \(0<\gamma<1,\ |z|<1\), put \(p=((1+z)/(1-z))^\gamma\) using the principal power and \(\ell=(p-1)/(p+1)\). For \(|\lambda|=1\) put \(A(z)=\arg(1-\lambda\ell(z))\) in the right half-plane. For \(0<r<1,\ 0<\Delta=\theta_2-\theta_1<2\pi\),
\[
A(re^{i\theta_2})-A(re^{i\theta_1})
\ge\gamma\Delta/2-\pi+\pi(1-\gamma)^2/2 .
\]
Consequently for analytic \(h,g\) on the disk with \(h'\ne0,\ g'/h'=\ell\) and \(\Re(1+zh''/h')\ge-(1+\gamma^2)/4\), every \(h-\lambda g\) is close-to-convex.

## Why it works

PROVED. Subtract \(\gamma t/2\) from the boundary phase. Put \(\beta=\gamma\pi/2,\ c=\cot(t/2)\). Apart from an additive constant on \(0<t<2\pi\), the result is
\[
\arg((ic)^\gamma+i\tau)+q(c),\qquad
\tau=2\Im\lambda/|1-\lambda|^2,\qquad
q(c)=\gamma\arctan c-\arg(1+(ic)^\gamma).
\]
Omit the first term at \(\lambda=1\). Extend the geometric part with a drop \(2\beta\) per period and \(q\) periodically.

CHECKED. By reflection take \(\tau\ge0\). On the first half period the ray argument lies in \([\beta,\pi/2]\), on the second in \([-\beta,\pi/2]\) and decreases there. Across a wrap the new point modulo a period is earlier. If in the first half its shifted value is at least \(-\beta\), otherwise monotonicity limits the loss to \(2\beta\). Thus the loss is at most \(\pi/2+\beta\) away from jumps. For \(Q(u)=q(e^u)\),
\(2Q'/\gamma=\operatorname{sech}u-\sin\beta/(\cosh(\gamma u)+\cos\beta)\).
On \(u\ge0\) replacing \(\cosh(\gamma u)\) by \(\cosh u\) gives a nonnegative majorant of integral \(\pi/2-\beta\) (substitute \(\tanh(u/2)\)). Since \(Q(0)=Q(\infty)=0\), integrate from either end and use oddness in \(u\) and in \(c\) to get \(|q|\le\gamma(1-\gamma)\pi/4\). Add the losses. The even Poisson kernel preserves the subtracted linear function, so averaging transfers the one-sided estimate. The resulting turn exceeds \(-\pi\) by at least \((1-\gamma)^2(2\pi-\Delta)/4\). CITED Kaplan's criterion.

## Limits

ARGUED. The phase after drift subtraction is not periodic. Ignoring its jump changes the constant. I did not check the sharpness construction of Theorem 3.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. A scalar phase with two prescribed boundary rays has no evident noncommuting holonomy analogue.
- ARGUED · Optimal stable close-to-convexity threshold for lens dilatations (2026-12-29), open in §2.4. Test joint extrema of the two terms instead of adding their separate worst losses.
