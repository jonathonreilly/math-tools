---
name: Signed one-hole flow with conserved quadratic costs
does: Control a difference of conditional means by exchange energy without multiplying congestion at successive splits.
use_when: One can add an empty slot and the two-omission matrices have at most one positive direction.
kind: comparison
field: Matroid intersection and sampling
status: proved
checked: CHECKED by Codex for the projected split, future-form conservation and shared-vertex cancellation
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Approximate-counting-of-common-bases-of-two-matroids-September-23-2026/main.pdf §4, transport and future-slot conservation | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Cell-Bounded-Contingency-Tables-September-24-2026/main.pdf §5, one-hole transport
found: 2026-12-22
---

## Statement

PROVED · Use fixed included and excluded elements, singleton slots $p,d$, and $m$ other slots of two distinct elements each, all disjoint. Give positive weights $f$ to choices of $m+1$ unfixed elements. In the graph choose one per slot except one empty slot $i$, with weight $W_i f(S),\ W_i>0$. Join choices differing by one exchange. Let $D(H)$ sum squared differences once per edge times the smaller endpoint weight.

Assume the following omission test in a fixed processing order. Display $R$ consisting of $p,d$ and one choice per processed pair. For next pair $t=\{a,b\}$, form the zero-diagonal matrix $A$ on $R\cup t$. Entry $ij$ for $i\ne j$ sums $f$ after omitting $i,j$ from this display and choosing one per later pair. Require at most one positive eigenvalue for every such matrix.

Let $s_p,s_d$ be unmultiplied masses of the two singleton-hole classes and $\bar H_p,\bar H_d$ their weighted means. Let $v_t$ be the mass omitting both singletons and doubling pair $t$, with all other pairs singly occupied. Then
$$
 (\bar H_p-\bar H_d)^2\le
 \left(\frac1{s_pW_p}+\frac1{s_dW_d}+
 \frac{2}{s_ps_d}\sum_t\frac{v_t}{W_t}\right)D(H).
$$

## Why it works

CHECKED · Maintain signed demand densities $h_i$ on holes in $R$, initially $(1/s_p,-1/s_d)$, balanced against their partial masses $s_i$. Split on $a,b$, keeping old densities. Let $s_i^a=A_{ib},\ s_i^b=A_{ia},\ u=A_{ab},\ X=\sum_i h_i s_i^a$. The new hole has mass $u$ in both children. Give it densities $-X/u,+X/u$, respectively. The increase of $\sum_i s_i h_i^2/W_i$ over children is $2X^2/(uW_t)$.

Write $V_t$ for the old block. Both $h$ extended by zeros and $e_a-e_b$ are form-orthogonal to $e_a+e_b$ of square $2u$. On that nonpositive subspace Cauchy–Schwarz gives $2X^2/u\le-h^tV_th$. For **each future pair** define its old block by doubling it while singly filling all other unprocessed pairs. The two child forms evaluated on their densities sum to the parent form. Old entries add, new cross terms cancel and the new diagonal vanishes. Thus the total at level $t$ is priced by its root value $-2v_t/(s_ps_d)$.

At each leaf route signed demands $f(S_i)h_i$ to a vertex of maximal weighted mass in the clique of one-hole choices. Cost is bounded by the final potential. Used edges identify the display by union. Every ordinary-hole vertex appears twice with opposite demands, leaving exactly the two endpoint laws. Apply summation by parts and Cauchy–Schwarz.

## Limits

CHECKED · $v_t$ counts states outside the graph. Rare holes need good multipliers. Only the indicated two-dimensional inequality on the propagated density and difference vector is used at each split. A full inertia failure need not invalidate this weaker requirement. I did not check the annealing implementation.

## Tried on

- Yang–Mills (2026-12-22), CHECKED · Failed for raw positive insertions. In the [five-vertex test](../work/openai/b14/wilson-tests.md) opposite Wilson staples violate the propagated split inequality for $\beta>\sqrt2$. The flow conclusion itself fails for $\beta\ge2$, with an unbounded loss. A constrained encoding would need a fresh test on the actual density after conditioning.
- Rapid mixing under hard degree constraints, ARGUED · Test a lifted exchange chain on a pair of incompatible boundary occupations. The flow needs only edge-disjoint leaf cliques, even if vertices are shared.
