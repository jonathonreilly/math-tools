---
name: Fractional removal under all subtree constraints
does: Control an entire family of signed subtree sums for the price of cancellation at the root.
use_when: Loads are indexed by nested histories and stopping at a fixed fraction loses a constant.
kind: multiscale
field: Tree norms and vector measures
status: claimed
checked: CHECKED by Codex by two recursions. Lean checks finite rational allocation and scalar costs. The norm estimates are hand proofs.
source: [Subtree quotas](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-bounded-tree-potentials-and-path-costs-September-27-2026/build/sections/linear.tex#L475-L511) · [Head energy](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-bounded-tree-potentials-and-path-costs-September-27-2026/build/sections/quadratic.tex#L176-L249) · [Stopping at cancellation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-bounded-tree-potentials-and-path-costs-September-27-2026/build/sections/quadratic.tex#L470-L543) · [Variation energy](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-bounded-tree-potentials-and-path-costs-September-27-2026/build/sections/linear.tex#L978-L1120)
found: 2026-12-22
---

## Statement

PROVED · The paper's quota lemma marks part of a nonnegative endpoint measure $\mu$ on a finite forest, meeting every descendant quota $\min(\mu(S),\nu(S))$ at total cost at most $\nu$'s mass, for $\nu\ge0$. Its quadratic path estimate has coefficient 7, and its linear martingale estimate has squared coefficient 252.

CHECKED · Strengthening derived here. Let a finite rooted tree carry nonnegative endpoint masses $m_v$ and vectors $\sigma_v,\tau_v$ in possibly different normed spaces, each of norm at most $m_v$. For descendant subtrees $S_v$ (including $v$), write $\sigma(S)=\sum_{w\in S}\sigma_w$. There are $0\le r_v\le m_v$ with
$$
r(T)=\|\sigma(T)\|,\qquad r(S_v)\le\|\sigma(S_v)\|\quad\text{for all }v.
$$
Keep $\tau'_v=(r_v/m_v)\tau_v$, zero at zero mass. Then $\|\tau'(S_v)\|\le\|\sigma(S_v)\|$ simultaneously and $\sum\|\tau_v-\tau'_v\|\le m(T)-\|\sigma(T)\|$.

**Path consequence.** On a finite real rooted tree let $J\lambda(v)=\lambda(S_v)$ and define
$$
Q(z)=\inf_{z=h+J\lambda}(\|h\|_2^2+\|\lambda\|_1^2)^{1/2},\qquad
L(z)=\inf_{z=h+J\lambda}(\|h\|_2+\|\lambda\|_1).
$$
Let $P$ retain an ancestor-closed head, $U=1-P$, $Px=x$, $y$ arbitrary, and $E=(Q(x+y)^2+Q(x-y)^2)/2-Q(x)^2$. Then
$$
Q(Uy)^2\le4E,\qquad L(Uy)^2\le6E.
$$
These bounds also hold in the outer Hilbert sums over the paper's finite-height countably branching trees for finite heads. In a fair binary martingale $x_i$ supported in increasing finite ancestral heads $H_i$, with $H_0$ fixed and $H_i$ chosen before sign $i$, they give
$$
\sum_{i=1}^k \mathbb E L(1_{H_i\setminus H_{i-1}}x_i)^2
\le6\big(\mathbb E Q(x_k)^2-Q(x_0)^2\big)\le6\mathbb E L(x_k)^2.
$$

## Why it works

Bottom up, the amount to remove $d_v=m(S_v)-\|\sigma(S_v)\|$ dominates the sum of the child demands by the triangle inequality. Mark additional mass to reach $d_v$ using any unused mass below or at $v$. Later marking only helps descendants. Equivalently, top down allocate the target retention among the children with caps $\|\sigma(S_c)\|$ and the local endpoint with cap $\|\sigma_v\|$. Their sum covers the target. This second proof also handles vector-valued coefficients.

For the path consequence take endpoint representations $h^\pm+J\lambda^\pm$. Put $\bar h,\tilde h$ equal to the half-sum and half-difference, $\sigma,\tau$ the corresponding path coefficients and $m=(|\lambda^+|+|\lambda^-|)/2$. Collapse each endpoint to its last head ancestor, discarding paths with none. Call the resulting coefficient array for $\sigma$ the array $\nu$. Set
$$
a=\|\tilde h\|_2,\qquad b=\|U\bar h\|_2,\qquad d=\|m\|_1-\|\nu\|_1 .
$$
By the parallelogram law, Jensen and the representation $x=P\bar h+J\nu$, the average squared representation cost minus $Q(x)^2$ dominates $a^2+b^2+d^2$.

Prune separately in each first exterior subtree. Their total removal cost is at most $d$ because inside each collapse fiber the triangle inequality bounds the sum of these deficits by the fiber deficit. On the exterior, $|J\tau'|\le|J\sigma|=|\bar h|$. Thus $Uy$ has Hilbert part $U(\tilde h+J\tau')$ of norm at most $a+b$. Each removed endpoint gives a root path minus its head truncation, so the remaining path representation costs at most $2d$ in $\ell_1$. Consequently
$$
Q(Uy)^2\le(a+b)^2+4d^2,\qquad L(Uy)^2\le(a+b+2d)^2.
$$
Cauchy gives factors 4 and 6. Take infima. For finite data on countable trees restrict to their finite ancestral hull, which can only lower representation costs by collapsing paths. Finite truncation converges in each finite-height component since both norms are bounded by the Hilbert norm. Sum squared component bounds and pass by density. At a martingale node use $x=x_{i-1}$ and $y$ half the child difference, with the old head. Either child's new layer is exactly $\pm Uy$. The conditional quadratic differences telescope.

## Limits

CHECKED · [Lean source](../work/openai/b22/Pruning.lean) and successful log cover finite binary trees of rational scalar sums and the final two polynomial inequalities. A local endpoint becomes a separate leaf. Arbitrary finite branching can be parenthesized, adding constraints. The geometric application, limits and martingale deduction are hand arguments. No optimality claim.

CHECKED · Overlap defeats the rule. Three unit leaves with signs $+,-,+$ and crossing constraints on both adjacent pairs force zero retained mass although the total signed sum is one.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED Open diagnostic. Use a tree of reveals of a boundary, with signed or matrix-valued amplitudes normalized in a fixed norm. Measure the lost total variation after summing each final fiber. First compare a single layer with Haar integration and with commuting phases. If the loss accumulates in proportion to boundary area, or the same small estimate holds for the massless comparison, stop. Pruning can spend an available deficit once. It supplies no small Wilson deficit by itself.
