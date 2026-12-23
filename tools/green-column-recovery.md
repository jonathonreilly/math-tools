---
name: Heat kernel recovery from moving Green columns
does: Obtain pointwise heat asymptotics from operator convergence and two rescaled potential kernels.
use_when: The points move toward a boundary where evaluation does not survive Hilbert space convergence.
kind: decay-and-gaps
field: Probability and potential theory
status: proved
checked: Codex checked the spectral multiplier and its uniform bound by hand
source: https://arxiv.org/abs/2612.35084 §§6 and 10, Proposition 15, Lemmas 31–33, Appendix (A.6), pp. 21–22 and 34–35 and 46–48
found: 2026-12-22
---

## Statement

PROVED in the planar slit scaling, CHECKED in the following form. Take bounded open planar domains \(D_j\) in a common ball, Dirichlet \(A_j=-\Delta/2\), Green operators \(G_j=A_j^{-1}\) and heat kernels \(p_j\), extending integral operators and columns by zero on the ball. Suppose \(G_j\to G\) in operator norm, \(x_j,y_j\in D_j\) and \(a_j G_j(x_j,\cdot)\to u,\ b_j G_j(y_j,\cdot)\to v\) in \(L^2\) for real scalars \(a_j,b_j\). Then for each \(t>0\),
\[
 a_j b_j p_j(t,x_j,y_j)\longrightarrow
 \langle u,\Psi_t(G)v\rangle,\quad
 \Psi_t(s)=s^{-2}e^{-t/s}\ (s>0),\qquad\Psi_t(0)=0.
\]

## Why it works

The row at time \(s\) has squared norm \(p_j(2s,x,x)\le1/(4\pi s)\). Hence the row is integrable in norm near zero, and at large times by bounded-domain Dirichlet decay. Its integral has eigen-coefficients \(e_k(x)/\lambda_k\) in a real eigenbasis of \(A_j\). Applying \(A_j e^{-tA_j/2}\) recovers the row at \(t/2\). Pair rows. CHECKED. The two missing factors of \(\lambda_k\) give precisely \(\Psi_t\), continuous even on the added zero space and bounded by \(4e^{-2}/t^2\). Polynomial approximation gives the limit.

For survival with only one pole the paper first takes limits of the time integral of the tail and squeezes the decreasing density between difference quotients at differentiability points.

## Limits

Convergence of the columns is separate work. Smallness on a shrinking ball around the moving singularity replaces global domination. I did not verify all conformal estimates or the unbounded-domain truncation. A limiting power law gives no exponential rate.

## Tried on

- CHECKED — Yang–Mills (2026-12-22), failed for unsmeared free four-dimensional point sources. Squaring the \(r^{-2}\) Green singularity leaves \(\int_0^\epsilon dr/r\). ARGUED — try smeared vectors or higher inverse powers with the corresponding multiplier. Even convergent columns need a separate exclusion of low energies.
