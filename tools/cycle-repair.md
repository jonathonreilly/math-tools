---
name: Repair of cyclic monotonicity at the dual cost
does: Mix an approximate allocation with a strict reference to remove every positive deviation cycle.
use_when: A grid optimization nearly enforces incentive constraints and needs an implementable lower bound.
kind: construction
field: Mechanism design
status: proved
checked: CHECKED cycle slack, utility reconstruction and penalty constants by hand
source: https://hexagonmath.org/2612.05831v2 §3 pp. 5–7, Lemma 2
found: 2026-12-22
---

## Statement

PROVED. For $n,m\ge1$ bidders and additive goods, on the uniform product grid $T^n$, $T=\{h,2h,\dots,1\}^m$, $1/h$ a positive integer, let $X$ be a nonnegative fractional allocation with total allocation of each good at most one per profile. At each bidder and fixed rivals weight $r\to t$ by $(t-r)\cdot X_i(r)$. Let $\eta$ be the maximum of zero and all cycle mean weights. Put $V_i(t)=t$,
$$\beta=\frac{2n\eta}{h^2+2n\eta},\qquad Y=(1-\beta)X+\beta V/n.$$
For any $Q$ let $U_{Q,i}(t)$ be the largest weight of a walk ending at $t$ of length at most $|T|-1$ from any start, allowing empty walks. Allocate $Y$, charge $t\cdot Y_i(t)-U_{Y,i}(t)$. The mechanism is truthful and individually rational. For $0<\tau\le1$ write $T_\tau(Q)=E[\sum_i(V_i\cdot Q_i-U_{Q,i})-\tau\|Q\|^2/2]$. Then $T_\tau(Y)\ge T_\tau(X)-4nm\eta/h^2$.

## Why it works

On each closed walk the reference weights telescope to $-\sum\|r-t\|^2/(2n)$. Each non-loop edge loses at least $h^2/(2n)$, so every simple cycle becomes nonpositive. Removing cycles makes the bounded walk potentials satisfy the support inequalities. They vanish at the least type by closing there, giving nonnegative charges. Each walk maximum is convex, so $T_\tau$ is concave. It is at most $m$ at $X$ and at least $-\tau m/2$ at the reference. The resulting loss is at most $3m\beta/2$.

## Limits

The price can grow as the inverse square mesh. This is the grid repair only. I did not audit the continuum measurable completion, the optimality claims or the numerical auction examples.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. Repair by mixing changes a prescribed Wilson measure. The method suits finite approximations to multiple-good optimal auctions.
