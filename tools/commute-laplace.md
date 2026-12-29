---
name: A square-root commute-time bound for early hits
does: Lower-bound the Laplace transform of hitting time by testing a killed harmonic function against its reciprocal.
use_when: A short run has to reach a specified point well before its mean hitting time.
kind: bound
field: Reversible random walks
status: proved
checked: CHECKED by Codex by the discrete energy estimate and a path equality-scale check.
source: https://doi.org/10.5281/zenodo.25645138 §2, Proposition 2.2 and Lemma 2.4, pp. 5–7.
found: 2026-12-28
---

## Statement

**PROVED.** Let \(c_{ab}=c_{ba}\ge0\) on a finite connected graph with at least two vertices and positive weighted degrees \(w_a\), loops permitted. Walk with \(P_{ab}=c_{ab}/w_a\). Let \(\tau_y\) count time zero and \(K=E_x\tau_y+E_y\tau_x\). For \(\lambda>0\),
\[
 E_x(1+\lambda)^{-\tau_y}\ge \exp(-\sqrt{\lambda K}).
\]
In particular if \(K\le2C,\ L>0,\ C>0,\ \lambda=L^2/(2C)\) and \(T=\lfloor3L/(2\log(1+\lambda))\rfloor\), then \(\Pr_x(\tau_y\le T)\ge e^{-L}-e^{-3L/2}\).

## Why it works

Let \(h(z)=E_z(1+\lambda)^{-\tau_y}\), \(u=-\log h,\ W=\sum w_a,\ \Delta=w(I-P)\) with diagonal \(w\), and \(\mathcal E(f,g)=f^\top\Delta g\). **CHECKED.** Off \(y\), \(\Delta h=-\lambda wh\), and at \(y\) its sign is nonnegative. Hence \(\mathcal E(-1/h,h)\le\lambda W\). On each edge the product of differences is \(2\cosh(u_a-u_b)-2\ge(u_a-u_b)^2\). This bounds \(\mathcal E(u,u)\).

For \(g(z)=E_z\tau_y-E_z\tau_x\), the first-step equations and zero column sums give \(\Delta g=W(1_x-1_y)\). Thus \(\mathcal E(g,g)=WK\) and \(\mathcal E(u,g)=Wu(x)\). Cauchy–Schwarz proves the estimate. On a miss the transform contributes at most \((1+\lambda)^{-T-1}\).

## Limits

**CHECKED.** On a length-\(l\) unweighted path the reflecting start and absorbing end solve the recurrence with start value \(1/\cosh(l\operatorname{arcosh}(1+\lambda))\), \(K=2l^2\). This has the stated leading exponent when \(\lambda\downarrow0,\ l\sqrt\lambda\to\infty\). A deterministic directed cycle violates the estimate. The paper reports Lean verification. I did not replay it.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. For the vacuum-normalized transfer, point targets in continuous link space have zero stationary measure. A coarse reversible lumping with bounded physical commute times would be needed. No such input found.
- Cover time for many walks (2026-12-28), PROVED in the source. Use \(L=\tfrac12\log k\) so that a group of order \(k/\log k\) can reliably start one piece of a longer trajectory.
