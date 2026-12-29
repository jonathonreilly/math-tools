---
name: Separating a signed polygon closure by its angular deficit simplex
does: Rules out edge codes using one separating direction, a shared angular budget and a certified radial error.
use_when: A nearly round difference polygon admits many edge choices and independent interval bounds lose the total angle constraint.
kind: computation-to-proof
field: Convex geometry
status: proved
checked: Codex checked the general separation inequality and the angular versus radial margin. The finite enumeration is reported only.
source: https://doi.org/10.5281/zenodo.25646077 §§2–4, pp. 1–3
found: 2026-12-27
---

## Statement

**PROVED** (general notation for the certificate). Suppose \(wB\subset Z\subset B\) with \(B\) the unit disk, \(0<w<1\), and \(Z\) a centrally symmetric convex polygon about zero with \(2n\) vertices. Write \(z_j=r_j e^{i\phi_j}\) in increasing angle from \(\phi_0=0\), \(z_{j+n}=-z_j\). Let \(g=2\arccos w,\ t=\pi/n,\ 0\le ng-\pi\le G\). To test \(\sum_{j<n}c_j(z_{j+1}-z_j)=0\), \(c_j\in\{-1,1\}\), put \(a_0=-c_{n-1}-c_0,\ a_j=c_{j-1}-c_j\) for \(1\le j<n\).

Choose \(v_j\) with coordinate errors at most \(\delta\) from \(e^{ijt}\), put \(R=\sum a_jv_j,\ B_k=\sum i a_jv_j(j/n-\mathbf1_{k<j})\), where \(i\) denotes rotation by a quarter turn. For any real direction \(D\), closure is impossible if
\[
\min_{V\in\{R,R+GB_0,\ldots,R+GB_{n-1}\}}D\cdot V >
\|D\|_1\left[G\tan(g/2)+(G^2/2+(1+G)\delta)\sum |a_j|\right].
\]

## Why it works

**CHECKED** Put \(d_j=g/2-\arccos(w/r_j)\). The edge normal has projection at least \(w\) on each end, so \(p_j=g-(\phi_{j+1}-\phi_j)\ge d_j+d_{j+1}\). Integration gives \(1-r_j\le d_j\tan(g/2)\). Hence the radial error is at most \(G\tan(g/2)\). Phase deviations are \(\sum_k p_k(j/n-\mathbf1_{k<j})\), each at most \(G\) in absolute value. Linearize the unit vectors, paying the quadratic remainder and coordinate errors displayed above. Since \(p_k\ge0,\sum p_k\le G\), the linear part lies in the indicated convex hull. A single strict separation suffices.

## Limits

**PROVED** For \(n=16\) the source reports 32 surviving labelled codes among 65,536. This enumeration and the trigonometric enclosures have not been kernel-replayed here. **CHECKED** Given the paper's derivative bounds, the remaining class gains at least \(0.22\) per unit of inner angular slack while radial errors cost less than \(0.20\) per unit, without imposing mirror symmetry. Nonseparation alone proves no realization.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no use seen for the trace defect.
- **ARGUED** Maximum width of diameter-one polygons with more power-of-two vertices (2026-12-27), untested. Check if the candidate's deficit budget still permits strict separation of most codes before attempting a sharp projection proof.
