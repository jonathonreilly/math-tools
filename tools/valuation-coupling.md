---
name: Coupling posterior weights across incompatible chains
does: Construct one symmetric array of valuations with prescribed marginals and a controlled diagonal.
use_when: Different tests use incompatible flags and choosing a new pair on each chain would lose the conclusion.
kind: construction
field: Arithmetic geometry
status: proved
checked: Codex checked the two-chain supremum argument, linear extension and a nonmodular counterexample. The entropy and prediction bounds are separate inputs.
source: "[Posterior on a chain](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L5497-L5532) · [Coupling by valuations and use in packing](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L5618-L5688)"
found: 2026-12-26
---

## Statement

PROVED. Let $L$ be a bounded modular lattice in which any two finite chains in an interval generate a finite distributive sublattice. Let $\nu_1,\ldots,\nu_N$ be finite increasing (weakly monotone) valuations vanishing at zero, so
$\nu(U)+\nu(V)=\nu(U\wedge V)+\nu(U\vee V)$.
Put $\nu_0=N^{-1}\sum_i\nu_i$ and suppose $\nu_0(1)=1$. On each successive interval of a finite chain from zero to one let
$$b_i=\Delta\nu_i/(N\Delta\nu_0)$$
when the denominator is positive. Ignore zero-mass intervals. Suppose **every** such chain satisfies
$$\sum_{\text{intervals}}\Delta\nu_0\sum_i b_i^2\le1-\delta,\quad \delta>0.$$
There exist symmetric nonnegative increasing valuations $\rho_{ij}$ vanishing at zero with
$$\sum_j\rho_{ij}=\nu_i/N,\qquad\sum_i\rho_{ii}(1)\le1-\delta.$$
Thus one set of pair weights works for all cuts. The paper takes $\delta=P^{-2}$ from a preceding estimate.

## Why it works

PROVED. For any continuous convex test $\phi$ on the simplex take the supremum of $\sum\Delta\nu_0\,\phi(b)$ over finite subdivisions of each interval. Jensen gives monotonicity under refinement. For two competing chains, go to maximal chains of the distributive lattice they generate. In its representation by ideals of a finite poset, each point contributes the same vector of increments whenever added. Indeed its downset minus the point is already present, and modularity subtracts the other points. Both maximal chains give the very same sum in different orders.

CHECKED. The maximal chains need not coincide. Their equal values for **every** test let one chain approach two suprema at once. This gives additivity in the convex test, and comparison with a chain through a specified cut gives additivity on adjacent intervals. Transpose $[U\wedge V,V]$ to $[U,U\vee V]$ by joining with $U$. Meeting with $V$ is inverse by modularity and all increments agree. Hence the value from zero is a valuation. Extend linearly to differences of convex tests. Pointwise ordering preserves ordering of their interval suprema. Take $b_i b_j=((b_i+b_j)^2-b_i^2-b_j^2)/2$. Its nonnegativity gives monotonicity, the row sum gives $b_i$, and the diagonal sum is the original convex test.

## Limits

The result need not give independent posterior draws on a specified coarse interval. One good chain is insufficient. A separate domination or prediction inequality is needed to bound errors with the same weights.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED, direct use of thermal subspace weights fails. In two dimensions set $\rho=\operatorname{diag}(3/4,1/4)$. The lines spanned by $e_1$ and $e_1+e_2$ have $\operatorname{tr}(\rho P)$ summing to $5/4$, while their join and meet sum to one. Restricting to commuting cuts restores modularity but can discard the directions one needs to control.
