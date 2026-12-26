---
name: A diagonal shear for reflected mixed volumes
does: Bound a mixed volume with negative diagonal arguments by a sum over allocations to ordinary coordinate copies.
use_when: Reflection is awkward in a monotonicity argument but can be realized by quotienting a diagonal.
kind: comparison
field: Convex geometry
status: proved
checked: CHECKED the shear, index counts and factorial normalization by hand. Used the mixed-volume projection formula and did not check every sharpness case.
source: https://arxiv.org/pdf/2612.40030 §2 and §4, Theorems 4.1 and 4.3, pp. 3–4 and 10–12
found: 2026-12-26
---

## Statement

PROVED. Let $n\ge2,m\ge1$ and take convex bodies $K_1,\ldots,K_n,L_1,\ldots,L_{mn}$ in $\mathbb R^n$. Let $(J_0,\ldots,J_m)$ partition $[mn]$ in order, with $|J_r|\le n$ (the parts are labeled, not necessarily consecutive). Subscripts on body lists select indices. Let $i_r$ embed into coordinate $r$ of $(\mathbb R^n)^m$ and $\Delta$ be the diagonal. Use mixed volumes normalized by $V_d(K[d])=\mathrm{vol}_d K$. Then
$$V_n(K_{[n]})V_{mn}(-\Delta L_{J_0},i_1L_{J_1},\ldots,i_mL_{J_m})
\le\frac{(n!)^m}{(mn)!}\sum_I\prod_{r=0}^m V_n(K_{I_r},L_{J_r}),$$
summing over labeled partitions of $[n]$ with $|I_r|=n-|J_r|$. For $m=1$, repeated $K$, $j$ copies of $L$ and $n-j$ of $M$, this bounds $\mathrm{vol}(K)V_n(-L[j],M[n-j])$ by $\binom nj V_n(K[n-j],L[j])V_n(K[j],M[n-j])$.

## Why it works

CHECKED. In $m+1$ copies put the $K_i$ diagonally and the $L$ lists in their respective slots. Enlarge each diagonal $K_i$ to its Cartesian power by monotonicity. For the smaller expression subtract slot zero from all other slots. The shear has determinant one and sends the diagonal to slot zero. Projecting off this slot produces exactly the negative diagonal on list zero. CITED projection formula gives the left side divided by $\binom{(m+1)n}{n}$. For the larger expression each Cartesian power is a Minkowski sum of coordinate copies. Multilinearity and dimension force exactly $n$ arguments per slot. Each surviving product has coefficient $(n!)^{m+1}/((m+1)n)!$ before clearing the binomial factor.

## Limits

Convexity and monotonicity do real work. The argument does not extend to arbitrary signed coefficients. The paper gives simplex sharpness.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Subtracting one gauge field from another after duplicating a box requires a linear chart and a convex weight comparison. Group multiplication preserves Haar measure but lacks this mixed-volume expansion. No use seen.
- Mahler's conjecture (2026-12-26). ARGUED, untested. A diagonal section and its polar projection suggest a test, but the displayed upper bound alone has the wrong direction for a volume-product lower bound.
