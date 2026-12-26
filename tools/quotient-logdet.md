---
name: Determinant comparison after direction-dependent shifts
does: Convert a comparison modulo a free subspace to a log-determinant bound with an explicit loss.
use_when: A quadratic inequality holds after different corrections for each form and test vector.
kind: comparison
field: Complex Monge–Ampère estimates
status: proved
checked: Codex proved the quotient version independently by Schur complements and derived an additive trace bound
source: https://arxiv.org/pdf/2612.40295v1 Appendix A pp. 20–21, equation (A.1) and use in (3.24) p. 13
found: 2026-12-26
---

## Statement

PROVED · Let \(A,B,C\) be positive definite Hermitian forms on \(\mathbb C^n\), \(0<p<1\), \(0\le\eta<1\), \(e\) a unit vector and \(A[x]=x^*Ax\). Suppose for every \(x\) there exist complex \(\beta,\gamma\), possibly nonlinear functions of \(x\), such that
\[
 A[x]\ge p(1-\eta) B[x+\beta e]+(1-p) C[x+\gamma e].
\]
Then for \(L_e(A)=\log\det A-\log A[e]\),
\[
 L_e(A)\ge pL_e(B)+(1-p)L_e(C)+(n-1)p\log(1-\eta).
\]
CHECKED · The same holds for corrections in any fixed subspace \(U\) of dimension \(k<n\), with \(L_U(A)=\log\det A-\log\det(A|_U)\) in orthonormal coordinates, and \(n-k\) in place of \(n-1\).

## Why it works

PROVED · Use Gram–Schmidt for \(A\) beginning with \(e\), without rescaling. Shifting any later column by a multiple of \(e\) preserves determinant. Apply scalar weighted AM–GM and Hadamard to the two separately shifted frames.

CHECKED · Independent derivation. On \(U^\perp\) define \(S_A[y]=\min_{u\in U}A[y+u]\). Completing the square gives the positive Schur complement and \(\log\det S_A=L_U(A)\). Take the minimizing \(A\)-lift as test vector. Either corrected vector is still a lift, so
\(S_A\succeq p(1-\eta)S_B+(1-p)S_C\).
Apply monotonicity and concavity of log determinant.

CHECKED · If the starting left side is instead \(A[x]+E[\mathrm{proj}_{U^\perp}x]\), \(E\succeq0\), subtract at most
\[
 \log\det(I+S_A^{-1/2}ES_A^{-1/2})\le\mathrm{Tr}(S_A^{-1}E)
\]
from the same lower bound. No small operator norm assumption. This follows by applying the determinant comparison to \(S_A+E\) and \(\log(1+t)\le t\).

## Limits

The determinant on \(U\) is removed and must be handled separately. A common shift subspace is essential. A fixed fractional loss can cost order dimension. The additive estimate and higher-codimension form are my extensions. I did not verify every PDE variation leading to the source hypothesis.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open for a Gaussian factor after an exact common blocking step. Identify the two quotient spaces and handle gauge zero modes first. For a Gaussian log partition the sign is \(-1/2\) times log determinant. Test \(\mathrm{Tr}(S_A^{-1}E)\) at fixed physical size before doing any nonlinear estimates. A relative error \(E=\epsilon S_A\) on \(m\) surviving modes costs exactly \(m\log(1+\epsilon)\). Fixed \(\epsilon>0\) fails as \(m\to\infty\). This comparison alone works for Maxwell too. No Wilson remainder or low-mode estimate follows.
