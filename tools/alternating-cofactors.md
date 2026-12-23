---
name: Alternating conjugation and positive moment minors
does: Detects nonzero projection differences on every column by converting alternating cofactors into a positive sum.
use_when: A real moment matrix hides complex conjugation signs on its normalized rows.
kind: rigidity
field: Periods and mixed Hodge structures
status: proved
checked: Codex checked convergence, the two determinants, the projection sign and the dimension-two case.
source: https://arxiv.org/pdf/2612.33855 §5 Propositions 5.2–5.3 and §6 Lemma 6.1 pp. 9–11, §7 Lemma 7.1
found: 2026-12-22
---

## Statement

PROVED — In the paper \(N=2n+1,\ n\ge1\). Up to positive row and column factors its period matrix is
\[
M_{mj}=\int_0^\infty t^{2j-1} I_0(t)^m K_0(t)^{N-m}\,dt,\quad 0\le m\le n,\ j=1,2,\ldots,
\]
where \(I_0,K_0\) are modified Bessel functions. All ordered square minors are positive.

CHECKED reusable form — In a complex vector space of dimension \(n+1\) with real structure, take dual basis rows \(r_m\) with \(\bar r_m=(-1)^m r_m\), real \(e\) with \(r_m(e)=\delta_{m0}\), and vectors \(v_j\) with strictly totally positive real matrix \(M_{mj}=r_m(v_j)\). Let \(D_m\) delete row \(m\) from the first \(n\) columns and take the determinant. For projection \(P\) onto \(e\) along \(v_1,\dots,v_n\),
\[
(\bar P-P)v_j=\frac{2}{D_0}\sum_{m\ \mathrm{odd}}D_mM_{mj}\,e .
\]
Here \(\bar P(v)=\overline{P(\bar v)}\). The coefficient is positive even for columns outside the defining flag.

## Why it works

The source rotates \(m\) variables on circles of radius \(\sqrt{a/b}\), with \(a,b\) the sums of remaining positive variables and their inverses. Since \(\sqrt{ab}\ge N-m>m\), both Laplace integrals converge in the angular calculation. Constant Fourier terms yield \(I_0\), positive variables yield \(K_0\). Write the moments using measure \(tK_0^N\,dt\) and powers of \(I_0/K_0\) and \(t^2\). Both increase strictly (Wronskian for the ratio). CITED standard Bessel asymptotics give logarithms at zero and exponential rate \(-(N-2m)\) at infinity. Expanding a minor and ordering the integration variables yields two positive generalized Vandermonde determinants.

CHECKED — Laplace expansion gives \(P=e\sum(-1)^mD_m r_m/D_0\). Conjugate the rows before applying to a column. At \(n=1\) the difference on \(v_1\) is \(2M_{01}e\). For two flags use the matrix of the first \(k\) columns beside the first \(n+1-k\) columns with alternating row signs. The Laplace shuffle sign times the complementary row signs is independent of the chosen subset.

## Limits

Strict positivity gives no lower bound uniform in a parameter. For atomic measures one needs enough distinct ordered atoms. The algebraic independence application in §8 additionally assumes period-orbit and arithmetic comparison inputs (O),(M). I did not verify these or the compactification.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED failure by signs alone. For moments of \(\delta_1+dx\) on \([0,1]\) (one unit atom and Lebesgue measure), every ordered Hankel minor is positive by the same argument, yet support reaches 1 from below. This is a measure example. For actual positive transfer traces \(R\), test \(8R(t)R(3t)<9R(2t)^2\) throughout a coupling interval starting at rank one. The normalized spectral weights then have sum of squares above \(2/3\). A single equality kills this test. A near-degenerate pair defeats an endpoint-only check. The Wilson bound is open.
