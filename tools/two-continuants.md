---
name: "Two periodic factorizations of deletion continuants"
does: "Control the reciprocal sum of all path determinants obtained by deleting one vertex of a weighted cycle."
use_when: "A cyclic second-order recurrence is near a double fixed point and individual lower bounds lose the sum."
kind: bound
field: "Independent transversals"
status: proved
checked: "CHECKED by Codex. Reconstructed the periodic maps, reciprocal identity and coalescing case."
source: "https://hexagonmath.org/2612.07419v1 §3, Lemmas 3.2–3.4, equations (3.1)–(3.5)"
found: 2026-12-28
---

## Statement

**PROVED.** Let a cycle with \(n\ge3\) have edge weights \(e_i\ge0\) from \(i\) to \(i+1\) with \(e_{i-1}+e_i\le2\) (cyclic indices). For deletion of \(v\), start \(u_0=1,u_1=2\) and set \(u_{j+1}=2u_j-e_{v+j}u_{j-1}\) for \(1\le j\le n-2\). Then \(L_v=u_{n-1}\ge2\) and \(\sum_v 1/L_v\le1\).

## Why it works

**CHECKED.** Iterate \(a_{i+1}=2-e_i/a_i\) from 2 around the cycle. The bound \(a_i\ge\max(1,e_i)\) propagates, also giving positivity for the path ratios. At each full turn the values decrease to a periodic solution \(1\le a_i\le2\). Iterating backward for \(b'_i=2-e_i/b'_{i+1}\) gives \(a'=2-b'\le1\). Put \(b=2-a,\ x_i=a_i-a'_i\). Both pairs factor \(e_i=a_i b_{i+1}=a'_i b'_{i+1}\).

Expand each \(L_v\) as a sum over cuts of the remaining path, using the product of \(b\)'s before the cut and \(a\)'s after it. Appending a vertex verifies the recurrence. Cancellation gives \(a_i L_i-b_{i+1}L_{i+1}=D=\prod a-\prod b\). If any \(x_i=0\), the two recurrences propagate equality and all \(e_i=1,\ L_i=n\). Otherwise
\(x_{i+1}a_i=x_i b'_{i+1},\ x_{i+1}a'_i=x_i b_{i+1}\).
Hence the primed equation has constant \(-D\) and both equations admit \(L_i=D/x_i\). Any difference \(y\) from this solution satisfies \(x_i y_i=-x_{i+1}y_{i+1}\) and \(a_i y_i=b_{i+1}y_{i+1}\), forcing zero. Expanding \(D\) in odd elementary symmetric functions of \(a-1\) and again of \(1-a'\) gives \(D\ge\sum x_i\) by averaging.

## Limits

Zero edges are allowed. Dividing by \(b_i\) would lose them. The proof needs the two-sided neighboring budget. No general graph inequality follows without an additional reduction. No author Lean replay.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. A scalar nearest-neighbor continuant misses matrix channels and transverse multiplicities.

- **Counting independent transversals (2026-12-28)** The path ratios bound deletion counts from below for cyclic conflicts. The general sharp count remains a separate question in this paper.
