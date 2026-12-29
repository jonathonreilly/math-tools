---
name: Summable defects on randomly spaced cycle arcs
does: Get a factor inverse length per marked defect by averaging over placements of retained vertices.
use_when: Integrating out unmarked vertices produces path kernels close to a leading projection.
kind: bound
field: Graph limits and probability
status: proved
checked: CHECKED by Codex the completion count, the two-vertex case and dominated convergence.
source: https://arxiv.org/abs/2612.39910 §6.3.3 pp. 34–36 equations 73–81 in the proof of Theorem 4.10
found: 2026-12-26
---

## Statement

PROVED. Fix \(j\ge2\) and average uniformly over positive compositions \(\ell_1+\cdots+\ell_j=k\). For \(F\subseteq[j]\), \(q=j-|F|\ge1\), use bounded scalar functions \(D^u_\ell\) on a common domain with \(\sum_{\ell\ge1}\|D^u_\ell\|_\infty<\infty\). Then in sup norm
\[
 k^{|F|} E\prod_{u\in F}D^u_{\ell_u}\longrightarrow
 \frac{(j-1)!}{(q-1)!}\prod_{u\in F}\sum_{\ell\ge1}D^u_\ell .
\]
If \(q=0\) and each norm is bounded by \(C\theta^\ell,\ 0<\theta<1\), the unscaled expectation has norm at most \(C^j\theta^k\).

## Why it works

CHECKED. Fix selected lengths of total \(L\). Their probability is \(\binom{k-L-1}{q-1}/\binom{k-1}{j-1}\) when \(k-L\ge q\), zero otherwise. It is largest at \(L=|F|\), so after scaling it is uniformly bounded and tends pointwise to the stated factor. Sum by domination. At \(j=2\) a single selected arc has exactly uniform length on \(1,\ldots,k-1\).

For a uniformly ordered simple cycle keep \(j\) labeled vertices. Conditional on their cyclic order each composition has \((k-j)!\) arrangements. Expand normalized path factors as leading kernel plus defect. In a graphon sample a retained edge of length one keeps its Bernoulli noise. A bounded kernel with isolated positive top modulus has exponentially small remainders for longer paths by sandwiching the residual power between two kernel rows. This makes every term with at least one defect \(O_j(k^{-1})\).

## Limits

Fixed \(j\) is essential for the stated constants. A growing number of retained vertices needs an additional tail bound. I did not verify the infinite-chaos resummation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open for sparse Wilson insertions if a summable residual is available in one channel. Kill if its sum grows like the number of time slices or if isolating the leading projection already assumes the desired gap. It gives no control of an unmarked trace by itself.
