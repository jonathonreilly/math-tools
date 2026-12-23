---
name: Riccati completion with a retained source
does: Completes a collective square while keeping the exact residual coefficient and the subtracted trace.
use_when: Many low-energy channels couple to one source and a bound by absolute values loses the screening cancellation.
kind: comparison
field: Mathematical many-body theory
status: proved
checked: Codex checked by expanding one weighted norm and by a rank-one determinant calculation.
source: https://arxiv.org/pdf/2612.34140 Appendix B.1 Lemma B.1 pp. 48–49 equation (49), Lemma B.2 pp. 50–51
found: 2026-12-22
---

## Statement

PROVED — For a finite positive diagonal \(D=(d_i)\), real vector \(u\), Hilbert vectors \(X_i,b\) (real or complex), put
\[
A=D^2+2D^{1/2}uu^tD^{1/2},\quad S=D^{-1/2}\sqrt A D^{-1/2},\quad K=(S-I)/2,\quad
\chi=u^t D^{-1}u,\quad z=SD^{-1}u/(1+2\chi),\quad F=KX+zb .
\]
Then \(K\ge0\) and
\[
\tfrac12\|u^tX+b\|^2=\sum_i d_i(\Re\langle X_i,F_i\rangle+\|F_i\|^2)+\frac{\|b\|^2}{2(1+2\chi)}.
\]
For \(Z(\omega)=2\sum d_i u_i^2/(\omega^2+d_i^2)\),
\[
\operatorname{tr}(DK)-\tfrac12\|u\|^2
=\frac1{2\pi}\int_0^\infty(\log(1+Z)-Z)\,d\omega .
\]

## Why it works

CHECKED — \(SDS=D+2uu^t\) gives eigenvalues of \(S\) at least one by testing on each eigenvector. It gives \(SDz=u\), \(z^tDz=\chi/(1+2\chi)\). Subtract \(\|X\|_D^2\) from \(\|SX+2zb\|_D^2\) and divide by four. For the trace, the determinant ratio of \(\omega^2+A\) to \(\omega^2+D^2\) is \(1+Z\). Integrate the log eigenvalue factors using \(\int_0^\infty\log(1+a^2/\omega^2)d\omega=\pi a\) for \(a>0\). This preserves the linear subtraction before the limit.

## Limits

The work term can have either sign. One needs a separate positive quadratic budget to pay it. The paper combines the screened currents with a second set of denominators for hard four-fermion sources (Lemma B.4). I did not verify the volume estimates, the trial state or the Lean archive. Its bulk error per particle is unsuitable by itself for an order-one torus difference.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED obstruction to a direct Gaussian argument. With \(D=(d), u=1\), the retained coefficient is \(d/(2d+4)\to0\) as \(d\downarrow0\). Try the completion only after projecting onto gauge-invariant currents and cancelling the common bulk counterterm on both tori. Reject a design if the remaining susceptibility diverges or if it uses only the abelian quadratic action. Untested on Wilson currents.
