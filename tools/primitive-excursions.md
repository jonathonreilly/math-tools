---
name: Excursion interpolation for primitive differences
does: Combine two lossy stability bounds into a fixed comparison cost that grows only as the square root under spatial gluing.
use_when: A primitive is small but its derivative has large variation and comparison must start arbitrarily near zero time.
kind: multiscale
field: Hyperbolic conservation laws
status: proved
checked: Codex verified the stopping count, interpolation costs, gluing and contraction order.
source: https://hexagonmath.org/2612.07596v1 §6, inequalities (19)–(21), with estimates (8) and (18) in §§4–5
found: 2026-12-28
---

## Statement

PROVED — The interpolation part of the proof has the following hypotheses. For real continuous $g$ on $I$ let $J_n(g;I)$ be the supremum of the sum of absolute increments over $n$ ordered subintervals with disjoint interiors. Put
$$Z_I(g)=\max(\|g\|_\infty,\sup_{n\ge1}J_n(g;I)/\sqrt n),$$
taking the maximum over components for vectors. Let $H:\mathbb R\to\mathbb R^2$ be absolutely continuous, constant on each tail, $A=Z(H)<\infty$. Its evolved primitive $W$ preserves the left tail value. Suppose for each piecewise linear interpolant $H^c$ on a finite partition enclosing the support of $H'$, constantly extended on the tails, one can split $W=W^c+W^e$ with
$$\|W^e\|_\infty\le C\|H-H^c\|_\infty,\quad J_n(W_i^c)\le J_n(H_i^c)+Cr\int |(H^c)'|.$$
Assume $C\ge1$ independent of the partition and the zero input gives zero. If $B\ge4(1+C)$ and $10CrB\le1$, then $Z(W)\le5A$. Moreover on $m$ consecutive closed intervals with local $Z\le L$, their union has $Z\le3\sqrt m L$.

## Why it works

CHECKED — Fix $n$ and $A>0$. Stop when either component changes by $a=A/(B\sqrt n)$, then append the endpoint. For $k$ completed stops, $ka\le2\sqrt k A$, giving $k\le4B^2n$. The interpolation error is at most $2a$, and the integral of its speed is at most $2a(k+1)\le10B\sqrt n A$. Changing endpoints costs at most $4(1+C)na$, so $J_n(W_i)\le3\sqrt n A$. Use one increment from the retained left constant for the supremum. On gluing, internal intervals cost at most $L\sqrt{mn}$ by Cauchy–Schwarz, crossing ones at most $2L\min(m,n)$.

PROVED — In the paper, the change $y=x+cU$ using a primitive cancels mixed quadratic flux terms. Signed transport along ordered backward curves controls increments, while a separate maximum estimate handles the residual. An intermediate datum uses cell averages of the initial difference, so nonlinear evolution need not be additive.

## Limits

If a scale functional has $Z(t)\le C_0t$ and $Z(Qt)\le15\sqrt{m(Q)}Z(t)$ with $m(Q)=O(Q)$, fix $Q$ with $15\sqrt{m(Q)}<Q$ before choosing the small amplitude. Iterating from $t/Q^k$ forces zero. A constant in the local comparison growing too quickly with $Q$ breaks this. I did not audit all front interactions or the cited uniqueness theorem used to identify limits.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open for the signed change of a finite-volume free-energy difference under blocking. First require an actual primitive with cutoff-uniform small-scale growth and an increment estimate whose leading coefficient is independent of slab length. Test the gluing on a purely extensive residual and on a common long-range mode. A nonvanishing constant at the small-scale endpoint prevents the contraction.
