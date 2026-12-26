---
name: Two discovery orders evaluate a signed subset sum
does: Represent an alternating matrix of first-hit probabilities as an expected cycle Laplacian after centering.
use_when: The first variation of an inclusion–exclusion formula contains products of hitting distributions.
kind: counting
field: Probability and combinatorics
status: proved
checked: Off-diagonal cancellation and degree identities (Codex, by hand)
source: https://hexagonmath.org/2612.08277v1 §2 equation (2) pp. 4–5 and Appendix B.2, also credited to Aquila
found: 2026-12-26
---

## Statement

PROVED. Take any law on total orders of a finite nonempty set. Let $u_F$ be the law of the first member of nonempty $F$, and $\mu$ the law of the last member of the full set. From two independent orders retain points with no point later in both. Connect these maxima in first-order sequence, closing into a cycle (two parallel edges for two points, no edge for one). Extend its combinatorial Laplacian $L$ by zeros. Then
$$\sum_{F\ne\varnothing}(-1)^{|F|+1}u_Fu_F^\top-\mu\mu^\top=\tfrac12\mathbb E L.$$

## Why it works

CHECKED. For fixed orders and distinct first hits $i,j$ one needs $i$ before $j$ in the first order and $j$ before $i$ in the second. Any additional vertex later than $i$ in the first and $j$ in the second toggles the sign freely. When none exists, both are maximal and adjacent, contributing $-1$. Conversely any such extra vertex would be dominated weakly by a maximal point strictly between the two in the retained list. Interchange the orders to remove orientation. The closing edge has independent endpoints with law $\mu$, so centering accounts for it. Row sums on both sides vanish, fixing the diagonal.

## Limits

No optimality hypothesis for this part. Equating this matrix with a multiple of a squared graph Laplacian needs the variational argument including missing edges. I did not verify all of it.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. A connected expansion with products of first-hit kernels could sum its signs exactly before a bound. Kill on the first support where the two orders are dependent or the weights depend on the toggled vertices.
