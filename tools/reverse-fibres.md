---
name: Backward fibre test for exact staged costs
does: Certify that worst stage costs add and recover the entire cost law without enumerating full inputs.
use_when: Every stage applies a reversible action chosen solely from its observed label.
kind: counting
field: Combinatorial algorithms
status: proved
checked: CHECKED by hand the joint bijection and the convolution consequence.
source: https://arxiv.org/pdf/2612.36706v1 §4 p. 5 Definitions 1–2 and Theorem 3, exception in §8
found: 2026-12-29
---

## Statement

PROVED for maxima and means. Let nonempty finite state sets $G_i$ in a common space describe stages $i=0,\ldots,k$. A stage reads a surjective label $\sigma_i:G_{i-1}\to V_i$, applies a permutation $M_i(v)$ of the ambient space to land in $G_i$ and charges $c_i(v)$. Require for every $t\in G_i,v\in V_i$ that $M_i(v)^{-1}t\in G_{i-1}$ has label $v$. Total charge is additive. Its maximum is $\sum_i\max c_i$. For uniform initial input the labels are independent uniform, so for integer nonnegative charges the cost generating function is
$$\prod_i \left(|V_i|^{-1}\sum_{v\in V_i} z^{c_i(v)}\right).$$

## Why it works

CHECKED. Record label and output at each step. The inverse test gives a two-sided inverse from $V_i\times G_i$. Compose to identify $G_0$ with $(\prod_i V_i)\times G_k$. Choosing all maximizing labels is feasible. Counting under this bijection gives the generating function, a strengthening of the mean formula.

## Limits

PROVED application. A target defined only up to a residual symmetry can break the inverse test. Group the affected suffix as one stage and enumerate its joint costs, as for Roux. Cancellation across stage boundaries also changes the cost. I have not reproduced any puzzle tables.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. A bijection of link coordinates need not factor the Wilson density. One plaquette containing links from both factors tests this immediately.
