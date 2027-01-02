---
name: Binary flag bound for conditional entropy after deletion
does: Turn a logarithmic score of a dominated substate into a finite conditional entropy gain with a rank-independent quadratic loss.
use_when: An infinitesimal entropy improvement must persist at finite strength near a singular state.
kind: bound
field: Quantum information
status: proved
checked: Codex checked the unnormalized entropy expansion, the flag channel and the error bound. Infinite-dimensional cutoff argument not replayed.
source: https://arxiv.org/pdf/2612.37471v1 Eq. (7) and Appendix D.2–3, (D4)–(D6), PDF pp. 4 and 16–17
found: 2026-12-29
---

## Statement

PROVED · Finite-dimensional version. Let \(\sigma\) be a density matrix on \(Q\otimes E\), \(\rho=\operatorname{Tr}_Q\sigma\), \(0\le Z\le\sigma\), \(z=\operatorname{Tr}Z\), \(0<b<1\). Set \(Y=\sigma-bZ\), \(s(U)=-\operatorname{Tr}U\log U\), \(h(U)=s(U)-s(\operatorname{Tr}_Q U)\), \(W=\log\sigma-I_Q\otimes\log\rho\) in expectations on the occupied support. In nats,
\[
b\operatorname{Tr}(ZW)-z[b+(1-b)\log(1-b)]
\le h(Y)-h(\sigma)\le b\operatorname{Tr}(ZW).
\]
In particular a positive score suffices for strict gain whenever \(0<b<\min(1,\operatorname{Tr}(ZW)/z)\).

## Why it works

CHECKED · Let \(D_+(U\Vert V)=\operatorname{Tr}U(\log U-\log V)-\operatorname{Tr}U+\operatorname{Tr}V\). Expansion gives the linear term minus \(D_+(Y\Vert\sigma)\) plus \(D_+(Y_E\Vert\rho)\). CITED · Data processing under partial trace gives the upper bound. Prepare \(Z/z\) and \((\sigma-Z)/(1-z)\) from a binary flag, omitting zero masses. Apply the same channel to weights \(((1-b)z,1-z)\) and \((z,1-z)\). Data processing bounds the joint divergence by the displayed loss even for overlapping preparations. Its series is \(z\sum_{j\ge2} b^j/[j(j-1)]\le zb^2\).

## Limits

Use the homogeneous conditional entropy, including the survival probability. Positivity of \(\sigma-bZ\) by itself need not give the stated bound for a fixed \(Z\). The result is for a von Neumann entropy difference. It supplies no direct bound for a second moment.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — A possible check on trimming a proposed transfer state. For commuting classical joint distributions \(W=\log p(q\mid e)\le0\), so the positive-score mechanism already fails there. No route from this gain to the Wilson trace ratio seen.
- ARGUED · Two-way capacity of thermal attenuators (2026-12-29) — optimize a positive-score flag subject to a realizable coherent filter. A lower bound alone leaves the converse open.
