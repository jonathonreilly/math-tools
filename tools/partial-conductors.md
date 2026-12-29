---
name: Testing every partial leading coefficient
does: Bounds a polynomial congruence fibre when each subset of variables retains its required additive order.
use_when: The full coefficient can be large while some subsum cancels at one prime.
kind: counting
field: Analytic number theory
status: conditional
checked: CHECKED by Codex — checked the cleared reciprocal identity, endpoint slack and optimal allocation.
source: https://hexagonmath.org/2612.09620v1 §1, partial leading coefficients, §5, restoring endpoints, and §8, allocation
found: 2026-12-28
---

## Statement

CITED assumption (V). For each smooth projective geometrically integral $Y/\mathbb Q$, reduced simple normal crossings divisor $D$, ample Cartier $A$ and rational $\eta>0$ assume
$$h_{K_Y+D}(y)\le N_D^{(1)}(y)+\eta h_A(y)+O(1)$$
on rational points off $D$ and a proper closed exceptional set, with logarithmic heights and one $\log p$ per prime of contact in a fixed good model outside a fixed finite set.

PROVED under (V). For $q\ge2$ let $G$ modulo $q$ have multidegree at most fixed positive integers $d_j$. In a product of integer intervals of lengths $H_j\ge1$ and volume $M$, fix $1\le L_j\le H_j$, $C\ge1$. Write $G_J$ for the coefficient of $\prod_{j\in J}X_j^{d_j}$ in those variables only, and $o(t)=q/\gcd(q,t)$. The solutions of $G=0$ with $o(G_J(x))\ge C^{-1}\prod_{j\in J}L_j^{d_j}$ for every nonempty $J$ number at most $O_{d,C,\epsilon}(M^\epsilon\prod H_j/L_j)$ for any $\epsilon>0$.

## Why it works

Successively taking leading coefficients freezes variables. Their valuations measure precision surviving after specialization. With strict slack the paper applies (V) after simultaneous divisor comparison to a tuple colliding at a second prime. At the endpoint freeze short sides and cut the longer ones to a slightly smaller power.

CHECKED. For $G=(\prod X_j)(\sum c_j/X_j-t)$ on units with $d_j=1$, on a solution $G_J=-(\prod_{h\notin J}x_h)\sum_{j\in J}c_j/x_j$. If guaranteed orders are $\operatorname{lcm}_{j\in J}a_j$, maximize $\sum\log L_j$ subject to the subset budgets. The log lcm is a sum of primewise maxima, hence submodular. Tight sets are closed under union and cover every unsaturated coordinate. Consequently optimal tiling loss is exactly $\max_J\prod_{j\in J}H_j/\operatorname{lcm}_{j\in J}a_j$, including 1 for the empty set.

## Limits

Do not substitute the lcm of individual orders for a subsum order without controlling cancellation. Tiling applies the estimate to each shortened box. I did not verify the upstream height comparison or the general conductor-cycle losses.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen for the gap.
