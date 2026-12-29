---
name: Distance ordering for dependent cluster scores
does: Bound the sum of local two-cluster probabilities by volume divided by the square root of the cluster threshold.
use_when: Separated blocks can each merge a pair with uniformly positive conditional probability but the blocks are dependent.
kind: concentration
field: Random-cluster percolation
status: proved
checked: Codex checked the finite disjoint-block argument and the stopping denominator by hand
source: https://hexagonmath.org/pdf/2612.08030v1 Lemma 9, pp. 10–11, used in Proposition 10
found: 2026-12-26
---

## Statement

PROVED (disjoint-block step). On a finite graph \(V\) with free random-cluster law of weight \(q\ge1\), take disjoint vertex sets \(O_i\) with marked vertices \(a_i,b_i\in O_i\). Let \(F_i\) be connection of this pair inside \(O_i\), \(\Sigma_i\) all bonds except those internal to \(O_i\), and \(r_i=P(F_i\mid\Sigma_i)\ge\rho>0\) a.s. Write \(D_i\) for the pair lying in distinct open clusters each with at least \(n\ge1\) vertices, \(n\) integral. Then
\[
\sum_i P(D_i)\le 3|V|/(\rho\sqrt n).
\]
Thus one can sum over translates of fixed local tests after coloring the translates into disjoint classes. Pay the number of colors and tested pairs.

## Why it works

PROVED. For \(\xi_i=r_i-1_{F_i}\) use \(Y_i=\sum_{X\cap O_i\ne\emptyset}\min(|X|/n,1)\) over clusters. Opening internal edges can destroy \(D_i\) only by a merger costing exactly one from \(Y_i\). Hence \(Y_i-1_{D_i}\) decreases. CITED conditional FKG gives \(E[\xi_i Y_i]\ge\rho P(D_i)\). Allocate each cluster's term equally to its vertices.

CHECKED. At vertex \(y\), order blocks hit by \(X_y\) by open distance from \(y\), breaking ties by index. On removing all edges internal to block \(i\), its first arrival and all arrivals through the same distance are unchanged. Thus inclusion of \(i\) in a prefix and the list before it are \(\Sigma_i\)-measurable. Earlier scores increase in those internal bonds by boundary monotonicity, while \(\xi_i\) decreases and is conditionally centered. Cross terms are nonpositive by conditional FKG. For prefix sum \(S_k\) (stop if exhausted), \(E S_k^2\le k\). With \(m=\max(n,|X_y|)\) all \(k\ge m\) give the final sum. Pointwise \(|S_\infty|/m=\sum_{k\ge m}|S_k|/[k(k+1)]\). Enlarge to \(k\ge n\) before taking expectations and bound by \(\sum_{k\ge n}k^{-3/2}\le3/\sqrt n\). This avoids centering at a random time.

## Limits

The paper uses free finite domains. A high-probability crossing needs further estimates. Its separate midpoint input for \(q<2\) is CITED and already represented by the library's random-cluster-separation. I did not check the whole planar staircase or critical-point conclusion.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Untested. Try a local merger event in a positive representation of two Wilson copies. First vary one interior face with exterior held fixed. A reversal of the earlier score's monotonicity, or \(\rho\) tending to zero, kills the argument. A volume-average alone cannot control the torus difference.
- Critical random-cluster continuity for larger cluster weights (2026-12-26) · ARGUED open at the separator step where the cited exponent vanishes. This score bound alone has no upper restriction on \(q\).
