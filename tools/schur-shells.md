---
name: Weighted regression increments and adjacent-scale purity
does: Use a single leakage budget for variable-metric increments and combine two scale gains with one endpoint error.
use_when: Nested averages of positive block matrices enter two variance bounds at adjacent resolutions.
kind: multiscale
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by expanding the conditional square and bounding the scalar derivative
source: https://mathpreprints.org/BPQZX.NZQVC/ v1 §2.3 p. 13 (2.11) and §2.4 p. 18 Proposition 2.7
found: 2026-12-26
---

## Statement

**PROVED** (finite algebra from the proof). Let \(\Sigma_j=\mathbb E[\Sigma\mid\mathcal F_j]\) for a nested finite filtration, \(0\le j\le J\), with \(\Sigma\) a random real positive semidefinite trace-one matrix of size \(N\). Split into two fixed blocks, set \(A_j=(\Sigma_j)_{11}+\epsilon I,\ B_j=(\Sigma_j)_{12},\ C_j=(\Sigma_j)_{22}\) for fixed \(\epsilon>0\), and \(U_j=A_j^{-1}B_j\). Then
\[
 \sum_{j=1}^J\mathbb E\|A_j^{1/2}(U_j-U_{j-1})\|_F^2
 =\mathbb E\mathrm{tr}(B_J^TU_J-B_0^TU_0)\le\mathbb E\mathrm{tr}(C_J).
\]
Set \(s_j=\mathbb E\mathrm{tr}(\Sigma_j^2)\). Suppose two gains, up to total subtracted errors \(E\), jointly dominate
\[
 \sum_{j=1}^J w_j\left[\frac{\alpha}{s_j}+
 \frac{(\lambda-\alpha)^2}{\lambda-\alpha s_{j-1}}\right],
 \quad w_j\ge0,\quad 0\le\alpha\le\lambda,\quad\lambda>0
\]
(second term zero at \(\alpha=\lambda\)). Their sum is at least \(\lambda\sum w_j-\alpha\max w_j(s_J-s_0)-E\), for \(J\ge1\).

## Why it works

**CHECKED.** Condition on the parent. The cross term and parent square in the expansion give minus one parent energy since both \(A,B\) average exactly. The terminal bound is the Schur complement. The residual \(B_j-A_jU_{j-1}\) is centered. Multiplying by \(A_j^{-1/2}\) can destroy centering.

Purity increases by the mean squared Hilbert–Schmidt increment and lies in \([1/N,1]\). The second fraction as a function of purity has derivative at most \(\alpha\), so moving it forward costs just the weighted total variation. At matched purity \(s\), the sum minus \(\lambda\) is \(\alpha(1-s)^2/[s(1-\alpha s/\lambda)]\) for \(\alpha<\lambda\). The endpoint follows directly.

## Limits

**PROVED** in the application, local rotations tested against the residual supply the first gain and heat-smoothed bracket variance supplies the second. **ARGUED.** Neither lower bound follows from matrix positivity. I did not verify the Fourier cutoffs, inherited Ward bounds or their errors. Changing regularization across levels spoils the displayed conditioning argument.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Try conditional covariance of transported color components on nested blocks. Require a common transport before averaging and an actual bracket contribution. Kill if a shell yields only a power divergence after conversion to physical scale, if pure gauge loops saturate the first bound or if both gains persist unchanged for commuting generators. The algebra by itself is abelian.
- Sharp correlation length in projective sigma models (2026-12-26) — **ARGUED, untested.** Test for a complementary fraction on every exposed face before doing multiscale estimates.
