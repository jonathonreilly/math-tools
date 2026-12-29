---
name: A four-filter trace norm bound by reversing a positive block
does: Controls an off-diagonal trace norm by four positive weights without normalizing either pair of filters.
use_when: Two local maps and their input transposes are completely positive, while one diagonal branch of each cross pair is small.
kind: bound
field: Matrix analysis
status: proved
checked: CHECKED by Codex by whitening on the support and tracing both block inequalities. The measure-theoretic extension was not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entanglement-with-zero-distillable-secret-key-in-local-dimension-ten-September-27-2026/paper.pdf §§2–3, four-effect inequality
found: 2026-12-28
---

## Statement

PROVED. Let \(L:M_r\to M_p,\ M:M_s\to M_q\) be complex linear and \(L,M,L\circ T_r,M\circ T_s\) completely positive, with \(T\) ordinary transpose in fixed bases. For a vector \(\chi\in\mathbb C^r\otimes\mathbb C^s\) set \(\omega=(L\otimes M)(\chi\chi^*)\), of trace one. For arbitrary positive semidefinite \(X_0,X_1\in M_p,\ Y_0,Y_1\in M_q\) put \(D_{ij}=X_i\otimes Y_j,\ p_{ij}=\operatorname{tr}D_{ij}\omega\). Then
\[
 \|\sqrt{D_{00}}\omega\sqrt{D_{11}}\|_1\le
 \sqrt{p_{00}p_{01}}+\sqrt{p_{10}p_{11}}+2\sqrt{p_{01}p_{10}} .
\]
By homogeneity the same holds at any trace. Tensor products of represented inputs remain represented after regrouping.

## Why it works

Set \(A_i=L^\dagger X_i\). Whiten their sum by precomposing \(L\) with conjugation by \(S=(A_0+A_1)^{-1/2}\) on its support, extended by identity on the kernel. Replace \(\chi\) by \((S^{-1}\otimes I)\chi\). This retains both positivity conditions since transposition replaces the congruence matrix by its conjugate. The new \(A_i\) sum to their support projection, so commute. Split the input as \(v+w\) at the spectral cut \(A_0\ge A_1\) and its complement. Quadratic weights add, and \(p_{11}(v)\le p_{01}(v),\ p_{00}(w)\le p_{10}(w)\).

Apply the two filters to the output of \(uz^*\). Positivity of the two-by-two block bounds the trace norm by \(\sqrt{p_{00}(u)p_{11}(z)}\) using a Gram factorization. Apply the globally transposed input map to \((\bar z,\bar u)\) to interchange \(u,z\) in the bound with the same off-diagonal block. For each cross term use the ordering charging \(p_{00}(w)p_{11}(v)\). Sum the four estimates.

## Limits

Positivity of the final density or one partial transpose by itself does not supply the representation used in the proof. There is no small factor if the crossed weights are large.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. For a two-boundary density first test a factorization with both transpose conditions. Reflection positivity alone provides no such factorization. Reject on a nonpositive partially transposed local Choi matrix for the proposed factors.
