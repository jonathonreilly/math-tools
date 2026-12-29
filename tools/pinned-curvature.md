---
name: A response bound after relaxing free coordinates
does: Lower-bounds the energy of a prescribed displacement by a weighted sum of pin strengths after all other coordinates relax.
use_when: The Hessian has nonpositive off-diagonals and a positive test vector gives a useful row estimate only up to a threshold.
kind: bound
field: Convex polyhedral geometry
status: proved
checked: CHECKED by Codex via elimination of the free block and scalar barrier comparison. The global geometric continuation and approximation arguments were not rederived.
source: https://hexagonmath.org/pdf/2612.05703v2 §3 Proposition 3.3 pp. 19–20 and §4 Theorem 4.5 steps 2–4 pp. 29–30
found: 2026-12-26
---

## Statement

PROVED in geometric variables. CHECKED abstract extraction with the following explicit path hypotheses. Let \(E\) be real \(C^2\) near a \(C^1\) path \(h:[0,T]\to\mathbb R^n\). Put \(M=\nabla^2 E(h)\), \(\kappa=-\nabla E(h)\). Split coordinates into nonempty pins \(W\) and free set \(F\). Suppose along the path

* \(M\) is positive definite with nonpositive off-diagonals, \(\kappa(0)=0,\ \kappa_F(t)=0\).
* A continuous vector \(m(t)\) satisfies \(h'_W=-m_W,\ m_w\ge b>0\) for \(w\in W\), and \((Mm)_F\ge0\).
* For \(a,c,L>0\) and positive \(A_w\), whenever \(\kappa_w\le L\) one has \((Mm)_w\ge a A_w-c\kappa_w\), and \(a A_w/c\le L\).

Then
\[
 E(h(T))-E(h(0))\ge
 b\,\frac{a}{c}\sum_{w\in W}A_w
 \left(T-\frac{1-e^{-cT}}{c}\right).
\]
If \(E\) is convex on a convex domain containing the path, the same lower bound holds replacing \(h(T)\) by any point there with pinned coordinates at most \(h_W(T)\).

## Why it works

CHECKED. Write \(z=h'+m\). Then \(z_W=0\), \(M_{FF} z_F=(Mm)_F\ge0\). A positive definite matrix with nonpositive off-diagonals has nonnegative inverse. Indeed pairing the equation with the nonnegative negative part of \(z_F\) gives a strictly negative result if that part is nonzero. Hence
\(\kappa'_W=(Mm)_W-M_{WF}z_F\ge(Mm)_W\).
Compare \(\kappa_w\) to \(a A_w(1-e^{-ct})/c\). On any interval of violation the differential inequality holds and the integrating factor \(e^{ct}\) prevents a downward crossing. Integrate \(E'=\kappa_W\cdot m_W\). The terminal supporting plane proves the competitor statement.

PROVED application. In the source \(m_i=1/h_i\) or \(\cot h_i\). Multiplying the angle Jacobian by this vector gives signed Klein areas. Continuing backward from an obstacle minimizer establishes which pins stay active. The scalar barrier then costs total dual area on the pins, even as the triangulation is refined.

## Limits

This estimate assumes the relaxed path exists throughout. Strict definiteness alone gives neither the off-diagonal signs nor a mesh-independent test vector. For zero \(A_w\) no penalty follows there.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested for a constrained coarse free energy. Use a pinned seam and relax bulk coordinates. First test the signs of the mixed responses and of the free rows against the proposed velocity. On independent plaquette couplings the Hessian of log partition is a covariance matrix. Positivity as a quadratic form alone will not control off-diagonal signs. Any positive test must further yield an upper bound on the desired pressure defect, with the correct orientation and a nonabelian gain.
