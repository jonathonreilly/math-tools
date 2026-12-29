---
name: Convex prices for required Hall witnesses
does: Compute every adversarial matching shortfall threshold on a circle without iterating over monetary budgets.
use_when: Resources move independently within arcs and assignment happens only after losses and moves.
kind: counting
field: Robust matching
status: proved
checked: Codex checked the containment reduction, endpoint prices and Monge inequality by hand
source: https://hexagonmath.org/pdf/2612.08023v1 Theorems 2.1 and 8.1, §§7–8
found: 2026-12-26
---

## Statement

PROVED. On \(N\ge1\) cyclically ordered sites let \(n\) clients accept nonempty arcs \(R_i\), and \(m\) unit servers independently choose a single site each in nonempty arcs \(U_j\). Co-location is allowed. Deleting server \(j\) costs positive integer \(w_j\). After moves and deletions use maximum matching. The minimum cost \(T(d)\) for an adversary to leave at least \(d\) unmatched, for every \(0\le d\le n\), takes \(O(n+m\log(2+m)+N^3(n+1))\) arithmetic operations and comparisons on starts, lengths and costs.

For any sites \(A\), let \(a(A)\) count \(R_i\subseteq A\), and \(b(A)\) count \(U_j\subseteq A\). For \(a(A)\ge d\) keep the \(a(A)-d\) most expensive forced servers (or all if fewer), delete the rest. Minimize that cost over \(A\).

## Why it works

CHECKED. Hall deficiency maximizes over client subsets, so interchange the two maxima at fixed budget. Only servers forced into the union of the chosen arcs need be counted. Conversely every \(A\) certifies its contained clients by moving avoidable servers out. For a required run \(I\), with forced prices \(w_1\ge\cdots\ge w_b\) padded by zeros, put
\[
C_I(y)=\sum_{j=1}^b w_j-\sum_{j=1}^{a(I)-y}w_j,\quad 0\le y\le a(I).
\]
Its successive increments \(w_{a(I)-y}\) increase. Never reset \(C_I(0)\) to zero. One client and two forced prices \(3,5\) already give \(C_I(0)=3\).

PROVED. Cut at each omitted site. On the linear remainder let \(P_j(d)\) be the prefix minimum, starting at \(P_0(0)=0\), invalid entries infinite. Minimize the skip \(P_{j-1}(d)\) and, for each \(I=[i,j]\), the convolution \(\min_x P_{\max(0,i-2)}(x)+C_I(d-x)\). Disjoint runs separated by a gap have additive counts. Drop nonpositive runs. Include the whole circle separately. Extend the price outside its domain by slopes \(\pm(1+\sum w_j)\), restricting to feasible rows. In a four-entry comparison the prefix terms cancel and convex increments give Monge. CITED totally monotone matrix search gives linear work per run. For preprocessing, process prices in decreasing order, retaining only the first \(n\) in each interval plus total cost (see §8).

## Limits

The optimum over witnesses need not be convex. Disconnected uncertainty sets can couple runs. The data-structure complexity of preprocessing was not independently verified.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. There is no justified unit-capacity Hall model for a joint gauge integral.
