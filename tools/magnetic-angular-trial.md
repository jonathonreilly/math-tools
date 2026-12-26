---
name: Angular momentum and radial potential as a magnetic trial
does: Extract an annular resistance floor without estimating inverse collision rates.
use_when: The streaming operator has an angular momentum integral and magnetic deflection preserves parity.
kind: bound
field: Kinetic theory
status: proved
checked: CHECKED by Codex by differentiating the paired trial and minimizing the two scalar costs
source: https://mathpreprints.org/LBHGG.VXFHG/ v1 §3.5 Theorem 5 pp. 15–17 equation (30) and step 5.4
found: 2026-12-26
---

## Statement

**PROVED** in the following annular case. Let \(0<r_1<r_2\), \(v=(\cos\theta,\sin\theta)\) with uniform probability, and assume steady solutions at both signs of a constant field to \((v\cdot\nabla\mp\omega\partial_\theta+C)f=0\) with incoming values \(1/2,-1/2\) at the respective circles. Require \(L^2\) solutions in the collision and streaming domains with square-integrable flux-weighted traces and magnetic derivative. Let \(C=C_N+C_R\) be field-even self-adjoint nonnegative, preserve antipodal parity, kill constants, \(C_Nv=0\), and dipoles lie in the form domain with \(2\langle e\cdot v,C(e\cdot v)\rangle\le\gamma\) for every unit \(e\). For positive net current \(G\) from the inner contact at unit bias,
\[
 G^{-1}\ge\frac1{4r_1}+\frac1{4r_2}
 +\frac{\omega^2(r_2^2-r_1^2)^2}{16(r_1^3+r_2^3)/3+\pi\gamma(r_2^4-r_1^4)} .
\]

## Why it works

**PROVED** by pairing field reversal with velocity parity. The magnetic generator is skew, so its cross terms cancel in the sum of the two dissipation squares. Take an even trial \(u=c+\omega K r^2/2\) and odd companion \(w=K(xv_y-yv_x)\).

**CHECKED.** Streaming \(w\) vanishes and \(v\cdot\nabla u=\omega\partial_\theta w\). Bulk cost is at most \(\pi\gamma K^2(r_2^4-r_1^4)/4\). Contact terms are \(4r_i(u(r_i)-g_i)^2+4K^2r_i^3/3\) where \(g_i\) are the incoming values. Eliminating \(c\) leaves \((1+\omega K(r_2^2-r_1^2)/2)^2/A+dK^2\), \(A=\sum 1/(4r_i)\), \(4d\) the displayed denominator. Minimize in \(K\) and invert.

## Limits

The paired trial uses circular geometry and constant cyclotron frequency. The kinetic variational principle and trace regularity are required. I did not verify all boundary cases or simulations.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use seen.** The cancellation is kinematic and works for a scalar magnetic field. It supplies no suppression of neutral transfer states.
