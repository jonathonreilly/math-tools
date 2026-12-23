---
name: Suppressing simultaneous differences by a common column sum
does: Separate every positive sum on distinct labels while removing a full parameter from a vector of differences.
use_when: The positive tests never see two completely filled groups and the negative tests identify a common translation.
kind: construction
field: Additive combinatorics
status: proved
checked: Codex checked the simultaneous determinant condition, realization and loss of one parameter
source: https://arxiv.org/abs/2612.35261 §4.3, Claim 4, pp. 11–12, and Lemma 3, p. 6
found: 2026-12-22
---

## Statement

PROVED for one prescribed pattern, credited to Davis. Let \(T\ge d+1,\ 3\le r\le d\), let \(k_j\ge1\) sum to \(d\), and take disjoint sets \(I_j\subseteq\{1,\ldots,T\}\) of sizes \(d-k_j\). There are arbitrarily large cyclic groups of order \(M\) and sets \(A_i\) therein of common size \(n\sim M^{1/d}\) such that on any fixed \(d\) distinct labels the sum map on their product is injective, yet for \(S_j=\sum_{i\in I_j}A_i\),
\[
 |\{(s_1-s_r,\ldots,s_{r-1}-s_r):s_j\in S_j\}|
 =O_{d,T}(M^{r-1-1/d}).
\]

## Why it works

Find integer columns \(v_i\in\mathbb Z^d\) summing to \(e_1\) in each group, with every \(d\) columns independent. CHECKED. Eliminate one variable per group. Each selection contains at most one whole group, since two contain at least \(d+1\) labels. If there is one, assign the other \(d-1\) selected columns the vectors \(e_2,\ldots,e_d\), using the last group member to meet its sum and supply the first coordinate. Otherwise assign the selected columns a basis. Complete all remaining group sums with unselected columns. Thus each determinant is individually a nonzero polynomial. Avoid the zeros of their product at an integer point by induction on variables.

For a multiple \(\Delta\) of \(d!\) and all absolute determinants, take \(p\equiv1\bmod\Delta\), \(m_l=p+l\Delta,\ 0\le l<d,\ M=\prod m_l\). Take \(A_i=\{x v_i\bmod (m_l)_l:0\le x<p-H\}\) in the product of these coprime groups. For all selected matrices \(W\), take \(H\) the maximum absolute row sum of \(W^{-1}\operatorname{diag}(l\Delta)W\). The [box calculation](simultaneous-residue-boxes.md) gives injectivity, including on single labels.

Subtract one input \(x_*\) in the final group from **every** input. Each group sum changes by \(x_* e_1\), so the differences use only \(d(r-1)-1\) integers of magnitude less than \(p\). This gives the stated exponent.

## Limits

Two complete groups could force a dependence. The paper uses a separate signed-digit construction for that case. The bound here concerns one chosen pattern. The mixed-radix assembly for several patterns also needs carry control. I did not audit its later application to the deletion asymptotic.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. A common symmetry has already been removed by vertex gauge projection. No analogous injectivity survives for the fluctuating products.
- ARGUED — finite additive bases with few differences. Test whether the target differences can be grouped without two full groups in a positive test.
