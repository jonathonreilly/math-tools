---
name: Separating two crossed equalities in either direction
does: Decompose a pair of diagonal equality tensors into signed grades with complementary bounds on row and column communication.
use_when: A tensor contraction can choose its cut after fixing an expansion grade.
kind: algebraic
field: Tensor network contraction
status: proved
checked: CHECKED by Codex by tracing the detour involution, the intermediate-type cancellation and the message budget.
source: https://arxiv.org/pdf/2612.36006v1 §§5.2–5.4, pp. 15–16
found: 2026-12-26
---

## Statement

PROVED. A label of budget $a\in\mathbb N_0$ is an ordered pair of multisets of nonnegative types, total weight $a$, with type $i$ costing $i+1$. Put labels $x,y$ above $u,v$, budgets $a,b$ above $b,a$, and $C=a+b$. Then
$$[x=v][y=u]=\sum_{\rho\ \mathrm{even},\ |\rho|\le2C} T_\rho(x,y,u,v).$$
Each integer tensor $T_\rho$ is a sum of products of a top-row and bottom-row function, indexed by a pair of multisets of weight at most $C+\rho/2$ and a grade split (one integer in $[-C,3C]$). It also has a left/right factorization with bound $C-\rho/2$. Thus each cut costs at most $(4C+1)\exp(O(\sqrt{C\pm\rho/2}))$ product terms, respectively.

## Why it works

PROVED. Reverse multiset order at the bottom corners so opposite corners face one another. The first multiset supplies numbered sources, the second unnumbered demands. Each source picks a different corner and type, meeting all demands. Diagonals require equal types and cost zero. A side $i\to j$ has length $i\mathbin{\mathrm{xor}}j$ and sign $(-1)^{\mathrm{popcount}(i\mathbin{\&}j)}$. On a side incident to $x$ allow a second version with length increased by two and sign reversed. Sum sign products at grade vertical length minus horizontal length.

CHECKED. Toggling the first such side cancels across grades. Without it all weight of $x$ exhausts $v$, leaving one assignment precisely for equal diagonals. Parity follows from the even total endpoint type sum. For rows, split each crossing transfer at type $\tau$. Use the signed length rule at $x,v$ (extra version only at $x$), identity at $y,u$. Along $xv$ a differing bit of $i,j$ toggled in $\tau$ preserves length and reverses sign. For equal endpoints there is one ordinary term at every even nonnegative length, canceled above zero by the extra version. The other diagonal just copies. Record intermediate types by direction. Pair arrivals in source order with numbered departures to avoid factorials. For message weight $w$, each half-grade is at least $w-C$ by $i\mathbin{\mathrm{xor}}j\ge j-i$ and charging internal edges to their two endpoints. Add halves and transpose for the other cut.

## Limits

ARGUED. These are signed identities with no positivity or norm control. I did not verify the recursive network cost, including storage. Unequal budgets on opposite corners break the exhaustion argument.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested as a finite character-network reordering. Check whether coefficients after grouping grades control the trace norm at increasing spin. An absolute sum over the two detour choices loses the identity immediately.
- **Matrix multiplication exponent** — ARGUED, untested. A single fixed flattening cannot profit from both bounds. Test whether the intended contraction allows a grade-dependent cut.
