---
name: Metric transport with a protected subspace
does: Make successive changes of metric cost a maximum of full errors plus a sum of errors on reused directions.
use_when: Only a small subspace of the current output is touched by the next layer.
kind: multiscale
field: Operator theory
status: proved
checked: Codex checked Schur normalization, polar correction and layer ordering by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strong-Ulam-Stability-Characterizes-Amenability-October-5-2026/strong-ulam-stability.pdf §3, the two subspace lemmas, and §5.3
found: 2026-12-22
---

## Statement

**PROVED.** On a Hilbert space let \(I/2\le A,B\le2I,\ A-B=h\Gamma,\ \|\Gamma\|\le1,\ 0\le h\le1/8\), with \(\Gamma\) self-adjoint. If an orthogonal projection \(P\) commutes with \(B\) and \(\|P\Gamma P\|\le\eta\le1\), there is an invertible \(S_P\) with
\[
 S_P^*AS_P=B,\quad S_P(PE)=PE,\quad
 \|S_P-I\|\le Ch,\quad \|(S_P-I)P\|\le Ch\eta
\]
where \(E\) is the space and \(C\) is absolute. If \(P\le P'\) both satisfy the hypotheses, \(S_{P'}^{-1}S_P\) is \(B\)-unitary with the same orders of error globally and on \(PE\) in the \(B\)-norm.

**CHECKED** layer form of §5. On orthogonal levels \(H_0,\ldots,H_N\) let unitaries \(M_k\) act only on \(Q_kH_{k-1}\oplus H_k\), with \(Q_k\) orthogonal projections on \(H_{k-1}\). Let unitary \(K_k\) act only on \(H_k\). Assume \(\|K_k-I\|\le t<1/2,\ \|(K_k-I)Q_{k+1}\|\le e_k\le1/2,\ Q_{N+1}=0\). Products ordered last layer on the left satisfy
\[
 \left\|\prod(K_kM_k)-\prod M_k\right\|
 \le t+3\max_k e_k+3\sum_k e_k.
\]

## Why it works

**CHECKED.** In \(PE\oplus P^\perp E\) write
\(B^{-1/2}AB^{-1/2}=\left(\begin{smallmatrix}a&b\\b^*&d\end{smallmatrix}\right)\),
\(F=d-b^*a^{-1}b\). Use
\[
 S_P=B^{-1/2}
 \begin{pmatrix}a^{-1/2}&-a^{-1}bF^{-1/2}\\0&F^{-1/2}\end{pmatrix}B^{1/2}.
\]
Block multiplication cancels the cross terms. The first column sees only \(\|a-I\|\le2h\eta\). Minimization over the first variable gives \(F\ge(1-2h)I\), and \(\|F-I\|\le2h+4h^2/(1-2h)\). For nested spaces subtract the two maps on the smaller one.

Replace \(K_k\) by identity on the next departure space and the polar factor of its complementary compression elsewhere. The compression lies within \(t\) of identity. Removing the off-diagonal and protected errors costs at most \(2e_k\), and its singular values are at least \(\sqrt{1-e_k^2}\), costing at most another \(e_k^2\). Telescope these changes. The corrected maps commute with every later layer and sit on disjoint levels, giving the maximum.

## Limits

**ARGUED.** Requires unitary layers or an independently justified isometric extension and a nonreturning decomposition. The \(O(h\eta)\) errors still add. The full comparison of flags and arrival frames in the manuscript includes a further \(O(N\eta)\) cost, not verified here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** In a multiscale Hilbert-space comparison use the next coarse observables as the protected sector. Compute a two-step return from a discarded sector and the compression of the metric error. Stop if later layers reuse discarded levels or the compressed errors have a nonsummable lower bound. Even a successful norm estimate needs a separate multiplicity bound for the Wilson trace.
- **ARGUED · Stability of approximate unitary representations (2026-12-22), worked in the paper.** Pair and triple constructions need compatible transfers despite different sets of active subspaces.
