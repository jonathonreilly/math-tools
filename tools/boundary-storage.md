---
name: Boundary-sensitive decay from a quadratic storage inequality
does: Turn indefinite stage costs into uniform constrained coercivity and propagate two boundary errors separately.
use_when: A long chain has nearest-neighbour equality constraints and a controllable tangent recursion.
kind: decay-and-gaps
field: Optimal control
status: proved
checked: Codex checked endpoint signs, the one-step case and the convolution constant by hand. The nonlinear existence radius was not checked.
source: https://arxiv.org/pdf/2612.36531v1 §§III–IV pp. 5–7, Propositions 1–3 and Theorem 1, Appendices A–C
found: 2026-12-28
---

## Statement

PROVED linear criterion. Let \(N\ge1,\ x_1=G_0u_0,\ x_{k+1}=Fx_k+Gu_k\) for \(1\le k<N\), in Euclidean spaces. Set \(B=[F\ G]\). Use the block Hessian \(H=\mathrm{diag}(H_0,H_s,\ldots,H_s,H_N)\) on \(u_0,(x_k,u_k)_{1\le k<N},x_N\), and let \(A\) take the residuals of these recursions. All blocks are uniformly bounded, \(\|F\|,\|G\|,\|G_0\|\le M\). Suppose a symmetric \(P\) and \(\nu>0\) give
\[
 H_s+\mathrm{diag}(P,0)-B^TPB\succeq\nu I,\quad
 H_0-G_0^TPG_0\succeq\nu I,\quad H_N+P\succeq0 .
\]
Then \(H|_{\ker A}\) in quadratic form is bounded below by \(\nu/(1+2M^2)\). If some feedback \(\Gamma\) makes \(F+G\Gamma\) Schur stable with uniformly summable powers and bounded \(\Gamma\), the time-ordered saddle matrix \(K=[H,A^T;A,0]\) has \(\|(K^{-1})_{ij}\|\le C\rho^{|i-j|}\) with \(C<\infty,0<\rho<1\) independent of horizon.

PROVED local implication, in residual form. Suppose \(Kh+r+Q(h)=0\) on time blocks \(0,\ldots,N\), \(r\) supported at \(0,N\), and \(\|Q_j(h)\|\le d\sum_{|l-j|\le1}\|h_l\|\). Pick \(\rho<s<1\), put \(B_s=(1-\rho/s)^{-1}+\rho s/(1-\rho s)\). If \(3CdB_s/s\le1/2\), then
\[
 \|h_j\|\le2C(\|r_0\|s^j+\|r_N\|s^{N-j}).
\]

## Why it works

CHECKED the added terms telescope, including when \(N=1\). Only \(x_N\) is missing from the strict sum, and its square is bounded by \(2M^2\) times the preceding block square. With \(u_0=0\), feedback on the remaining steps yields a bounded right inverse of \(A\) by convolution. Split into its range and the kernel to bound the saddle inverse. Polynomial approximation of \(1/t\) on the spectrum of \(K^2\) gives band decay after multiplying by \(K\). For the local implication divide by the two-exponential profile, adding an arbitrarily small positive amplitude on each side. A neighbour costs at most \(1/s\). Summing each half of the convolution gives \(B_s\), leaving at most half the weighted supremum to absorb.

## Limits

The residual implication assumes a solution in the small neighbourhood. It cannot establish global optimality. When \(\rho=e^{-ma},s=e^{-\mu a}\) with \(0<\mu<m\), \(B_s\) grows like \(a^{-1}((m-\mu)^{-1}+(m+\mu)^{-1})\).

## Tried on

- Yang–Mills (2026-12-28) — ARGUED worth testing on a recursion of gauge-invariant block responses, one step per fixed physical slab. Seek a quadratic correction for adjacent signed costs and retain both ends. CHECKED if a nonzero periodic feasible path has total cost zero, the summed storage inequality is impossible. A constant commuting, flat holonomy variation defeats the raw Wilson quadratic action on a torus. The projected interacting response would need a separate positive cost on the remaining neutral modes, absent for a free photon. Open after projection.
