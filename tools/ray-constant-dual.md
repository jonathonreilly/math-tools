---
name: Ray-constant trials with an exact first angular mode
does: Bound diffuse reflectance by averaged collision data even when the medium has voids.
use_when: Transport is skew up to a boundary form and collision inversion is singular.
kind: bound
field: Radiative transport
status: proved
checked: CHECKED by Codex by optimizing the odd quadratic and testing the zero-depth limit
source: https://mathpreprints.org/GFTHW.LSSNX/ v1 Lemma 1 pp. 6–8 and Theorem 1 pp. 9–11 equations (22) and (25)
found: 2026-12-26
---

## Statement

**PROVED.** On a horizontally periodic slab \(0<z<L\), assume a real solution of \(\Omega\cdot\nabla I+\chi(I-\omega S I)=0\) on unit directions, incoming intensity one at zero and zero at \(L\). Require square integrability of solution, streaming derivative and traces (flux weight for traces), bounded measurable \(0\le\chi,\ 0\le\omega\le1\), normalized rotationally invariant nonnegative scattering with Legendre eigenvalues \(g_l(x)\). Let \(A\) be outgoing flux at zero divided by incident flux. Write \([f]\) for horizontal mean integrated in depth. Set \(t=[\chi(1-\omega g_1)]\), \(s=[\chi(1-\omega\min(0,\inf_{l\ge3\ {\rm odd}}g_l))]\). Then
\[
 1-A\ge L_0/(1-3(s-t)L_0/4),\qquad
 L_0=4\int_0^1\frac{u^2}{2u+s}\,du .
\]

## Why it works

**PROVED** by splitting directions into antipodal parities, integrating the streaming term by parts and completing squares. An odd test \(f(u)\), \(u=\Omega_z\), independent of position has zero streaming cost. Its collision cost is bounded by \(s\int_0^1 f^2-3(s-t)(\int_0^1 uf)^2\) since the coefficient of \(P_1\) is \(3\int uf\). Thus \((1-A)/4\) dominates \(2\int uf-\int(2u+s)f^2+3(s-t)(\int uf)^2\).

**CHECKED.** At fixed \(\int uf\), take \(f\) proportional to \(u/(2u+s)\) by weighted Cauchy–Schwarz and optimize its scale. The denominator is positive since \(3sL_0/4<1\) for \(s>0\). At zero depth \(L_0=1\).

## Limits

No existence theorem. Absorption is included in \(1-A\). The angular lower envelope can be wasteful. I did not check the curved geometry or simulations.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A conserved trial may remove transport but the same inequality works in an abelian model. There is no analogue here of the incident boundary source on a periodic trace.
