---
name: Quantile comparison at a constrained minimum
does: Uses one-sided field variations on a finite trial grid to order a continuum of tails and exclude a negative minimum.
use_when: An infimum over profiles surrounds a field supremum and the unknown optimizer may have arbitrary jumps.
kind: comparison
field: Variational spin glass theory
status: proved
checked: CHECKED by Codex by differentiating the inverse resolvent and checking the sign at a right endpoint. The compactness and perturbation inputs were not independently proved.
source: https://github.com/openai/math/blob/25d68c071b/preprints/All-temperature-pressure-for-orthogonally-invariant-Ising-spin-glasses-September-25-2026/paper.pdf §5, energy ordering and upper comparison
found: 2026-12-22
---

## Statement

**PROVED.** Let \(q:(0,1)\to[0,1]\) be nondecreasing and constant on each cell of a finite partition, and \(p\) any nondecreasing measurable profile in the same range. Set \(D_p(r)=1-r-\int(p-r)_+\) with integrals over the unit interval. For a finite probability law with positive masses \(\rho_a\) at real \(\lambda_a\), and \(0<t\le1\), define \(b(x)>\max t\lambda_a\) by \(\sum_a\rho_a/(b(x)-t\lambda_a)=x\), \(F_t(x)=(xb(x)-1)/t\), extended at zero. Use \(F_0(x)=x\sum_a\rho_a\lambda_a\).
If \(\int(p-q)g\ge0\) for every nonnegative nondecreasing step function on the trial grid, then
\[
 \mathcal E_t(p)=\tfrac12\int F_t'(D_p(r))\,dr\le\mathcal E_t(q).
\]
Thus a minimum with a feasible left move in \(t\) cannot have these field variations and time derivative \(-\mathcal E_t(p)+\mathcal E_t(q)+\delta\), \(\delta>0\). The contradiction holds also for limits of these derivative tests along a common sequence of minimizers.

## Why it works

**CHECKED.** Test upper-tail indicators at grid endpoints. The tail integral of \(p\) is concave and that of \(q\) is piecewise affine, so domination holds between endpoints. Maximizing \(\int_s^1 p-(1-s)r\) over \(s\) gives \(\int(p-r)_+\), hence \(D_p\le D_q\). With \(M_j=\sum\rho_a(b-t\lambda_a)^{-j}\) one has \(b'=-1/M_2\) and \(t F_t''=2(M_1M_3-M_2^2)/M_2^3\ge0\). The left variation requires a nonpositive time derivative, even at \(t=1\).

**PROVED application.** Fix a step trial with maximum below one. Minimize minus enriched pressure minus \(\int qh/2\), plus the trial field supremum, the primitive \(\int_0^t\mathcal E_u(q)\,du\), a strict tilt \(t\delta\) and small perturbation penalties. At a bad minimum exclude \(t=0\) by the trial supremum and large field height by coercivity. Increasing the ordered field \(h\) by a small multiple of \(g\) remains feasible at tied levels. Synchronized overlaps give the required derivatives by Gaussian differentiation and [rotation identities](ward-overlap-reconstruction.md). The field supremum stays inside the trial infimum.

## Limits

Field and time derivatives must see the same \(p\). A saturated field cap may forbid the tails. The finite partition belongs to the trial alone. A profile decreasing on an interval can invalidate the chord step.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open as a test.** For source deformations on the two tori ask if the derivative of the signed defect is ordered by tails of one response law. First check a common monotonicity direction after subtraction. Separate convexity gives no such sign. The limiting pressure comparison loses order-one defects.
