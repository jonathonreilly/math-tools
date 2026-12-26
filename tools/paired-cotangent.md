---
name: Matching locked atoms and drifting Poisson kernels
does: Turn a symmetric real-line Cauchy force into a circular cotangent force even beyond the locking threshold.
use_when: An even frequency law straddles the range of a sine change of variables.
kind: comparison
field: Random matrix theory and dynamics
status: proved
checked: CHECKED the two kernel formulas and the energy identity by hand. No check of the noisy model, stability numerics or finite-size predictions.
source: https://arxiv.org/pdf/2612.40005 pp. 2–3, (4)–(10) and Appendix A (A1), p. 6
found: 2026-12-26
---

## Statement

PROVED. Let $\kappa>0$ and mix pairs $\pm w$, $w\ge0$, with the distribution of $|\omega|$ for an even probability density $g$. For $w<\kappa$ put half the circular mass at each of $\pm2\arcsin(w/\kappa)$. For $w>\kappa$ use the probability density
$$\frac{1-a^4}{2\pi(1+2a^2\cos\phi+a^4)},\qquad
 a=(w-\sqrt{w^2-\kappa^2})/\kappa.$$
Call the mixture $\rho$. For $-\pi<\phi<\pi$, $x=\kappa\sin(\phi/2)$, at regular points (e.g. $g$ locally Hölder at $\pm x$),
$$\mathrm{PV}\int\cot((\phi-\theta)/2)\,d\rho(\theta)
=\kappa\cos(\phi/2)\,\mathrm{PV}\int\frac{g(w)}{x-w}\,dw.$$
In particular a real-line force $V'(x)/2$ gives the derivative of $V(\kappa\sin(\phi/2))$. In the drifting case this needs the force relation throughout the tested range.

## Why it works

CHECKED. For atoms at $\pm\alpha$ the averaged kernel is $\sin\phi/(\cos\alpha-\cos\phi)$. For drift the cosine moments are $(-a^2)^m$, so the kernel is $2\sum_{m\ge1}(-a^2)^m\sin(m\phi)$. Sum geometrically and use $a+1/a=2w/\kappa$. Both give $\kappa^2\sin\phi/[2(x^2-w^2)]$, including principal values on mixing the locked part. At zero use odd symmetry.

## Limits

A saddle can fail the variational inequality off its support. CHECKED for even circular laws of finite log energy, multiplying distances to $\theta$ and $-\theta$ gives $4|x^2-y^2|/\kappa^2$, $y=\kappa\sin(\theta/2)$. Thus the log energy equals that of the pushforward up to a constant. In the fully locked case test minimality on the **whole** interval $[-\kappa,\kappa]$. A gap in the angle density is distinct from a mass gap.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. The semicircle produces the cosine potential and gives a one-matrix comparison test. A direct transfer fails if the conditional eigenangle force depends on neighboring holonomies. It does for a Wilson link through the sum of staples. No fixed-rank, four-dimensional pressure control follows.
