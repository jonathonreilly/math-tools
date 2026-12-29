---
name: Removing forbidden signs with one shared interpolation parameter
does: Recover a network from restricted queries by nesting a single defect variable inside a bounded-dimensional parameter grid.
use_when: Each forbidden local operator has a legal polynomial replacement at the same sample points.
kind: computation-to-proof
field: Counting complexity
status: proved
checked: CHECKED by Codex. Derived the query count, a two-eigenvalue gadget and a separate stability requirement.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-sharp-p.html — §§5–6, HV 2.32–33 and HV 2.5, with §7 for checkerboard transfer
found: 2026-12-28
---

## Statement

PROVED in outline with CITED gadget identities. CHECKED interpolation lemma. Work over a field. Suppose the desired scalar is $P(t_1,\ldots,t_\ell)$ with individual degree bounds $D_i$. On a grid of $D_i+1$ distinct values in each coordinate suppose the value at each node $k$ is $Q_k(z_*)$, with $\deg Q_k\le w_k$. For each node obtain $Q_k(z_j)$ at $w_k+1$ distinct arguments by legal queries and known scalar normalizations. Then the target is exactly recoverable with
$$\sum_k(w_k+1)\le (1+\max_k w_k)\prod_i(D_i+1)$$
queries. In HV 2.32 the outer four grids are $s^{4k_i}$, the inner grid is $s^{8j}$ starting at $j=0$, and $z_*=s^{-8}$. Here $s$ is a nonzero complex number of infinite multiplicative order. The inner bound is the number of crossings of the forbidden sign in the node's word.

## Why it works

CHECKED. One common variable suffices whenever the contraction is multilinear in occurrences and each bad site is replaced by an affine pencil. For example $R=\alpha P+\beta(I-P)$ for an idempotent $P$ and nonzero scalars gives $\beta^{-j}R^j=I-P+(\alpha/\beta)^jP$. Evaluate this pencil at $\beta/\alpha$ to recover $\beta R^{-1}$. Replacing all $w$ sites at once gives degree at most $w$, even for noncommuting factors. Interpolate first in that variable, then one grid coordinate at a time. The exact coefficients are products of $\prod_{b\ne a}(t-b)/(a-b)$ over the corresponding nodes.

## Limits

The example explains the mechanism. The braid realization, writhe factors and bit-size bounds are CITED. HV uses odd replacement lengths to preserve the permutation. For $\delta=-s-s^{-1}$ the normalizers $\delta,\delta^2-1,\delta^2-2$ cannot vanish, as that would force orders dividing $4,6,8$ respectively. Roots of unity can collapse the grids. Polynomial query count requires bounded $\ell$ and controlled degrees, and says nothing about noise amplification.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, failed for unrestricted Wilson evaluation. The exponential plaquette weight is not a bounded-degree pencil. For a truncation one must bound both the discarded tail and the sum of absolute interpolation weights. Already extrapolating degree $w$ data from $[0,1]$ to $-1$ has norm at least $3^w$ by testing $(2x-1)^w$.
