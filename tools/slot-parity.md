---
name: Cancellation of an extra slot in parity labels
does: Preserves a partition-valued parity invariant when every jump decomposition gains one component.
use_when: Objects occupy consecutive slots bijectively and a recursive extension adds a new free entry to each list.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED by the reader by a triangular determinant factorization, distinct from the paper's pairing.
source: https://arxiv.org/pdf/2612.37690 §§1.3–1.6 pp. 4–6, §3 p. 12
found: 2026-12-26
---

## Statement

PROVED (the stability step in §1.5, generalized to its slot data). For $n$ distinguishable objects with nonnegative integer starts $p_i$ and lengths $y_i$, assign slots $s_i$ bijectively from $0,\dots,n-1$. For object $i$ take an ordered list of $y_i$ nonnegative entries summing to $s_i-p_i$, with an empty list allowed only for sum zero. Count modulo two by the multiset of all positive entries. Increasing every $y_i$ by one leaves every count unchanged.

## Why it works

PROVED. Before adding the last entries, if two partial slots coincide, exchange the corresponding final entries and slots for the first such pair. This preserves the collision list and has no fixed point. With distinct partial slots, their sum already exhausts the available sum.

CHECKED independently. In $\mathbb F_2[u_1,\dots,u_{n-1}]$ put $u_0=1$, $U(t)=\sum_{j<n}u_jt^j$. Counts are coefficients of $\det([t^{s-p_i}]U(t)^{y_i})_{i,s}$, with negative coefficients understood as zero, since signs disappear. Increasing all lengths right-multiplies by the unit upper triangular matrix $(u_{s-r}\mathbf1_{s\ge r})_{r,s}$.

## Limits

For a Dyck path use the paper's row points $(x,y)$ with $p=x+y$, length $y$. Appending NE inserts a forced slot zero and shifts the remaining slots by one. After removing that shift this lemma applies. Distinct leading partitions under elimination require independence, and swapping area and bounce requires equal pivot sets. Those claims are conjectural here (full labels tested through 14, shortcuts at 15), not consequences of stability. Tests not rerun.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Parity cancellation need not survive real Boltzmann weights.
- Combinatorial area–bounce symmetry (2026-12-26) — ARGUED, open for this procedure. Compare ranks of every leading column prefix in the two graded classes. One unequal rank rules it out.
