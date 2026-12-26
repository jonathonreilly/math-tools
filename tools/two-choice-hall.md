---
name: Two extra mergers for Hall failure
does: Bound matching failure for dependent two-element lists using only low-order joint upper bounds.
use_when: Rows have different endpoint kernels and independence is unavailable beyond a cutoff.
kind: counting
field: Probabilistic graph theory
status: proved
checked: CHECKED by Codex by deriving the explicit finite union bound and testing the smallest parallel-edge violation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-hypercube-Ramsey-number-has-linear-order-September-23-2026/paper.pdf §18, joint endpoint kernels and two-endpoint Hall estimate
found: 2026-12-26
---

## Statement

**PROVED mechanism, CHECKED finite version.** On an event \(G\), each of \(L\) rows has two distinct endpoints in a palette of \(V\) labels. Fix an ordering of the two positions. For each row set \(S\) of size \(p\le t\), \(3\le t\le L\), suppose every specified ordered tuple has joint probability **with** \(G\) at most
\(a_S\prod_{i\in S}H_{i,S}(x_i,y_i)\), where the nonnegative symmetric weights are fixed before endpoint values, have row sums at most \(b\), and entries at most \(c\). Put \(D_p=4^{p-1}p^{p-1}\sum_{|S|=p}a_S\). Then
\[
 \Pr(G\text{ and no distinct representatives})
 \le V D_t b^t+V\sum_{p=3}^{t-1}D_p(p+1)^4 b^{p-2}c^2.
\]
In the paper \(V\le2M,\ b=K/M,\ c=M^{-2}e^{0.01n}\). Corrections for nearby positions are averaged in the sum of \(a_S\).

## Why it works

Think of rows as edges of a multigraph. A deficient set contains a connected deficient component. Any component with at least \(t\) edges contains a connected set of \(t\). Connect \(p\) rows by a tree rooted at the first, specifying parents and a pair of coincident endpoint slots on each link. At most \(4^{p-1}p^{p-1}\) diagrams result. Gluing a fresh edge at one vertex leaves a tree on \(p+1\) formal labels. Sum from leaves to the root for cost \(V b^p\).

A smaller violating set has at most \(p-1\) labels. Retain two more equalities merging distinct current classes, at most \((p+1)^4\) choices. Discard other equalities. No loops are needed since original endpoints differ. A spanning tree of the quotient uses \(p-2\) edges. Only the two remaining edges cost the entrywise maximum. This proves the bound without independence.

## Limits

**CHECKED.** Three parallel edges have two endpoint classes, one tree edge and two extra edges. This case would be missed by requiring a simple cycle. One or two rows cannot fail. Large connected components must still be affordable. I did not check all estimates feeding the paper's endpoint kernels.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no concrete use.** There is no identified positive two-choice representation of the torus ratio. A signed loop expansion cannot be summed with this probability bound without a separate absolute estimate.
