---
name: One-dimensional growth under polynomial shifts
does: A large subspace of short polynomials generates a complete shifted block after a bounded number of products.
use_when: Many test equations are dependent and a common multiplier would explain the dependence.
kind: rigidity
field: Additive combinatorics of polynomial spaces
status: proved
checked: CHECKED by Codex by counting degrees and testing the strict dimension threshold.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000012-pq-zcash/notes/short-proofs/reed-solomon-polynomial-multipliers.md#3-proof-of-theorem-1 §3 Lemma 2 and Step 2
found: 2026-12-22
---

## Statement

**PROVED.** Write \(P_a=F[X]_{<a}\) over any field. For \(1\le l\le\rho\), let \(V\subseteq P_\rho\) be linear with \(\dim V>\rho-l\). Then the span of \(VP_l\) contains \(D P_\rho\) for some nonzero \(D\in P_l\).

## Why it works

Let \(V_j=\sum_{i=0}^j X^iV\). If every step gains at least two dimensions then \(\dim V_{l-1}\ge\rho+l-1\), the full ambient dimension. Otherwise take the first \(j\) with \(\dim V_{j+1}=\dim V_j+1\). The new highest degree accounts for all the growth. Multiplying anything below the top degree by \(X\) stays in \(V_j\). Starting at a least-degree element \(D\), its shifts therefore fill every degree through the top. No independent polynomial remains, by cancellation of leading terms. For \(d=\dim V_j\), \(\deg D\le\rho+j-d<l\) and subsequent shifts give at least \(d+l-1-j\ge\rho\) consecutive multiples.

## Limits

**CHECKED.** At equality take \(V=X^lP_{\rho-l}\) for \(l<\rho\). All products are divisible by \(X^l\), ruling out \(D\). In a quotient ring degree can wrap, so the argument needs a true polynomial filtration.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** A finite list of characters of SU(2) is polynomial in the fundamental character. One could look for a low-growth span under multiplication. First test if the list is exactly closed as a one-variable polynomial problem. Independent loop variables and approximate relations break the conclusion. No spectral estimate follows.
