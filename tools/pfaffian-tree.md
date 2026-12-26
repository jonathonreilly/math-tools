---
name: A spanning-tree certificate for Pfaffian cancellation
does: Detect overestimation of matching costs from a family of vertex-deleted Pfaffian orders and single-edge derivatives.
use_when: Algebraic cancellations hide the cheapest matchings and one deletion at a time is inconclusive.
kind: computation-to-proof
field: Algebraic graph algorithms
status: proved
checked: Codex checked the two tree comparisons, including differentiation at zero labels.
source: https://hexagonmath.org/2612.08217v1 §4, quantitative cancellation theorem and cut determinant
found: 2026-12-26
---

## Statement

PROVED. Let $H$ be a finite loopless graph of odd order $N\ge3$ with nonnegative integer costs $c_e$ and arbitrary labels $x_e$ in a field. Form its alternating matrix $A$ with upper entries $\sum_{e:ij}x_e t^{c_e}$. Assume all $f_v=(-1)^{v+1}\operatorname{pf} A_{\hat v}$ are nonzero. Put $p_v=\operatorname{ord}_t f_v$ (lowest exponent), $P=\sum p_v$, $d_v$ the optimal perfect matching cost in $H-v$, and $a_{ij}=c_e+p_i+p_j$ per edge. Choose a minimum spanning tree $T$ in these lengths, including zero-labelled edges in the graph. With $\Delta_v=\max(0,\max_{e\in T}(p_v-\operatorname{ord}_t\partial_{x_e} f_v))$, differentiating before evaluation and using infinite order for zero,
$$\max_v(p_v-d_v)\le 2P-a(T)\le\sum_v\Delta_v-\min_v\Delta_v\le\sum_v(p_v-d_v).$$
In particular equality $a(T)=2P$ certifies every optimum.

## Why it works

CHECKED. Set $D=\operatorname{diag}f$, $M=DAD$ and take subtree indicators as rows of $S$ for a rooted tree. The Pfaffian kernel identity $Af=0$ gives zero row sums. Deleting the root column makes $S$ unit triangular in tree order, so $\operatorname{pf}(SMS^\top)=\pm\prod f_v$. One pairing of tree edges has total entry order at most $P$. Modulo $t^k$, blocks of $M$ lie inside components of lengths below $k$ and have zero sums. A nonzero cut pair there requires both tree edges inside a single component. On $s$ vertices at most $\lfloor(s-1)/2\rfloor$ such pairs plus $\lfloor s/2\rfloor$ short matching edges fit. Compare sorted lengths with the tree to get the first inequality using a matching of length $P-p_v+d_v$.

With $J_{ve}=(\partial_{x_e} f_v)/f_v$, differentiating $Af=0$ gives $MJ_{\cdot e}=t^{c_e}f_if_j(e_j-e_i)$ even at $x_e=0$. Thus $SMJ$ is diagonal up to signs. Augment $SM$ by the root row vector and $J$ by a column of ones. The former determinant has order $2P$ and their product has order $a(T)$. Each term of the latter determinant omits one derivative row, giving the middle bound.

## Limits

ARGUED. A useful change may improve a different deletion and worsen others. The test assumes all orders finite. I did not check the catalytic workspace implementation or complexity claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. The signed Wilson expansion has no supplied alternating matrix with this family of linked minors.
- Deterministic parallel matching (2026-12-26) — untested. The obstacle is coordinating label updates without a long sequence of dependent improvements.
