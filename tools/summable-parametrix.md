---
name: Gluing large local inverses by summable mixed products
does: Invert an identity plus countably many large perturbations whose distinct ordered products vanish in a limit.
use_when: Separated singular centers can accumulate, so a uniform minimum separation is unavailable.
kind: local-to-global
field: Navier–Stokes analysis
status: proved
checked: Codex multiplied both products, bounded the error and constructed a growing-family counterexample
source: https://arxiv.org/pdf/2612.40261v1 Lemma 3.5 and Proposition 3.6 pp. 16–17, equations (3.20)–(3.23)
found: 2026-12-26
---

## Statement

PROVED · Operator argument of §3, with its norm hypotheses explicit. On Banach spaces \(X_t\), \(t\downarrow0\), let \(\|E_t\|\to0,\ \|A_j(t)\|\le a_j,\ \sum_j a_j=S<\infty\) with a fixed majorant. Assume \(\|(I+A_j)^{-1}\|\le C\) uniformly and \(\|A_i A_j\|\to0\) for each ordered \(i\ne j\). Put \(B=I+\sum_j A_j+E_t,\ K=1+CS\). Then \(B\) is invertible for all sufficiently small \(t\). CHECKED · Whenever
\[
 d=C\sum_{i\ne j}\|A_iA_j\|+K\|E_t\|<1,\qquad
 \|B^{-1}\|\le K/(1-d).
\]

## Why it works

Write \(R_j=(I+A_j)^{-1}\) and \(P=I+\sum_j(R_j-I)\). Since \(R_j-I=-A_jR_j=-R_jA_j\), the sum converges absolutely and \(\|P\|\le K\). CHECKED · With \(Q=B-E_t\),
\[
 QP=I-\sum_{i\ne j} A_iA_j R_j,\qquad
 PQ=I-\sum_{i\ne j} R_j A_j A_i .
\]
Distinct centers are adjacent in each product. Dominated convergence with \(a_i a_j\) makes \(d\to0\). Neumann inverses on the two sides coincide. In the paper the summable data are absolute circulations. Fix a finite head before shrinking time for separation.

## Limits

CHECKED · On a one-dimensional space take \(N\ge2\) and \(A_j=-I/N\) for \(1\le j\le N\), zero otherwise. Each local inverse has norm at most two, each mixed product at most \(N^{-2}\), and \(\sum_j\|A_j\|=1\), yet \(Q=0\). Uniformly bounded totals do not provide a common summable majorant. I did not verify every kernel or boundary estimate of the PDE proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open for a decomposition into localized defects after bulk cancellation. First bound the two **sums of products** in operator norm, preserving signs, on the same vacuum-removed space. If only individual pair bounds survive as the number of cells grows like a boundary area, the example above kills that inference. Also require a mechanism absent from weak U(1). No such Wilson decomposition was obtained.
