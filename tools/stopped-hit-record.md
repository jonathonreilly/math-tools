---
name: A decreasing-prime sieve for arbitrary hit records
does: Reduces simultaneous bounded-score comparisons with independent prime-square residues to a uniform two-centre count.
use_when: Many shifts use the same residues and an arbitrary bounded statistic prevents termwise cancellation.
kind: comparison
field: Analytic number theory
status: proved
checked: Codex checked the first-crossing reduction and Euler product cost by hand.
source: https://doi.org/10.5281/zenodo.25646957 §2, Theorem 3, pp. 3–4, using Proposition 2.
found: 2026-12-26
---

## Statement

PROVED. For each \(\epsilon>0\) there is \(\gamma>1\) with this property. Let \(X\ge2\), \(I\) consist of \(N\le X\) consecutive integers in \([0,X]\), \(H\subset[0,X]\cap\mathbb Z\) disjoint from \(I\), \(s=|H|\le D(\log X)^\gamma\). For any finite prime set record \((p,n\bmod p^2)\) exactly when that residue matches some centre in \(H\). In the model use one independent uniform residue per prime, shared by all centres. For every real score \(|F|\le1\),
\[
 \left|\sum_{n\in I}F(R(n))-N\mathbb E F(R^*)\right|\ll_{\epsilon,D}X^{5/8+\epsilon}.
\]

## Why it works

CHECKED reduction. Expand from larger primes to smaller by the no-hit term plus differences for each distinct hit residue. Each difference costs a factor two. Stop when the selected product \(d\) first exceeds \(T=X^{3/8}\). Up to \(Y=X^{5/8}\), pay CRT rounding on exhausted branches and both masses on stopped branches. Beyond \(Y\) pay only model mass initially. These costs per residue pattern before differencing are at most \(3(Y/d)^\alpha\), \(1<\gamma<\alpha<2\) sufficiently close to one, using \(X/T^{2-\alpha}\le Y^\alpha\). The Euler factor product \(\prod_p(1+2s/p^\alpha)\) is \(X^{o(1)}\) by raising \(s/p^\alpha\) to a power in \((1/\alpha,1/\gamma)\) to majorize its log up to constants.

Every actual overshoot beyond \(Y\) uses primes \(>Y/T=X^{1/4}\). Three would have stopped earlier, one exceeds the remainder after squaring, and two cannot hit one centre. PROVED in Proposition 2, each ordered centre pair costs \(O_\epsilon(X^{5/8+\epsilon/2})\), sufficient after summing over \(s^2\).

## Limits

Disjointness excludes zero remainders. The hard input is uniformity in the separation. I did not replay the archive or audit the entire large-prime square sieve.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Stopping an expansion similarly would require exact control of all remaining configurations with two large objects. No analogue of the divisibility cutoff is apparent.
- Uniform squarefree correlations (2026-12-26) — PROVED for these record sizes. ARGUED, open for sharper exponents. Raising the centre budget first stresses the Euler product.
