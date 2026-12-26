---
name: Finite-size calibration of two marginal drift coefficients
does: Read two cumulative renormalization coefficients from one finite-volume observable despite nonuniform saddle remainders.
use_when: Direct expansion works only at fixed volume but the blocked coefficients have uniform bounds.
kind: multiscale
field: Lattice sigma models
status: proved
checked: CHECKED the cancellation and conversion to length by hand. The direct two-loop contractions were not independently evaluated.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf §6.1–6.4, finite-torus expansion and blocked comparison
found: 2026-12-22
---

## Statement

**PROVED.** For each fixed integer depth \(s\), suppose a real observable has two asymptotic expansions as \(\beta\to\infty\),
\[
 D\log\beta+c_s+A_s/\beta+Z_s/\beta^2+o_s(\beta^{-2}),\quad
 D\log t+c'_s+X_s/t+Y_s/t^2+o_s(t^{-2}),
 \quad t=\beta+B_s+C_s/\beta.
\]
Assume \(D\ne0\) constant and \(X_s,Y_s\) bounded uniformly in \(s\). Then
\[
 B_s=A_s/D+O(1),\qquad C_s=(Z_s+A_s^2/(2D))/D+O(1).
\]
If \(B_s,C_s\) are cumulative sums of exponentially convergent increments, their linear slopes identify the two limiting increments, with the original exponential convergence rate.

## Why it works

**CHECKED.** At *fixed* \(s\), \(A_s=DB_s+X_s\) and \(Z_s=D(C_s-B_s^2/2)-B_s X_s+Y_s\). Completing the square leaves exactly \(DC_s+Y_s+X_s^2/(2D)\). Dropping \(X_s\) too early creates a spurious contribution linear in depth. Now take large \(s\). In the source the observable is \(4\log Z(n)-\log Z(2n)\), \(n=mL^s\). The surviving pinning coefficient is \(D=9/2\) for three tangent directions. Bulk terms cancel and propagated wrapping terms are summable because \(\sum_{j\ge0}C^{j+1}e^{-cmL^j}<\infty\), even with fixed polynomial factors in \(mL^j\).

**PROVED.** The direct finite-size Green function correction gives the two slopes \(-\gamma,-\gamma/(2\pi)\), \(\gamma=\log L/\pi\). For an actual trajectory \(b'=b-\gamma-\nu/b+O(b^{-1-\epsilon})+e_j\), \(\nu=\gamma/(2\pi)\), with all \(b\) sufficiently large, bounded total \(\sum|e_j|\) and fixed compact terminal band, telescope \(b/\gamma-(\nu/\gamma^2)\log b\). The \(1/b\) terms cancel. Visits per unit interval are bounded because the net decrement over \(k\) steps is at least \(\gamma k/2-O(1)\). Thus \(N\log L=\pi\beta-\tfrac12\log\beta+O(1)\).

## Limits

The coefficient bounds concern the *whole* blocked expression, including winding. Uniform control of the expansion remainder in \(s\) is unnecessary. A vanishing pinning coefficient or additional logarithmic powers in the fixed-volume expansion would require a different probe.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Before extracting a drift from Wilson torus pressures, examine the flat holonomy moduli and the gauge zero modes. If their saddle has a \(\log\log\beta\) term or changes \(D\) with the period, the two-coefficient formula as stated fails. This tests scale calibration, with no direct gain in the pressure inequality.
