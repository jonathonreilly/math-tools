---
name: Trivector wedge ranks from support alone
does: Bounds the rank of wedging by a trivector in dimension seven without an orbit classification.
use_when: You need the dimension cost of exceptional two-vectors annihilated by a common trivector.
kind: algebraic
field: Exterior algebra
status: proved
checked: CHECKED by Codex via a separate contraction argument in all characteristics and a direct incidence application.
source: https://doi.org/10.5281/zenodo.25652332 §3.5, Theorems 3.28 and 3.30 and Remark 3.31, pp. 19–20
found: 2026-12-26
---

## Statement

**PROVED.** Let $\dim V=7$ over any field, $0\ne\omega\in\Lambda^3V$. Let $s$ be its minimal supporting dimension, equivalently the rank of contraction by covectors. The rank of $L_\omega:\Lambda^2V\to\Lambda^5V$ by exterior multiplication is 6 for $s=3$, 10 for $s=5$, and at least 12 otherwise. Only $s=3,5,6,7$ occur as possibilities.

## Why it works

**CHECKED by a different reduction.** On at most five coordinates, volume duality and alternating matrix reduction give $e_{123}$ or $e_0(e_{12}+e_{34})$, writing wedges as products. The first has six surviving pairs. For the second, grade by the number of indices in the two spare directions. The ranks are $1,8,1$.

On a full six-space $H$, $h\mapsto h\omega$ is injective. A kernel vector would factor out, leaving a bivector on five coordinates of rank at most four. Duality gives rank six on $\Lambda^2H$ too. Adding a seventh coordinate yields two disjoint blocks of rank six. A projection to six coordinates retaining full support also suffices, by degenerating the dropped coordinate to zero. Equivalently the two diagonal blocks persist in a block triangular matrix.

For full support seven choose a contraction of rank at least four. To see existence, start at a nonzero triple, take the complementary four-space annihilated by its three pair evaluations in the dual description, and contract at a triple index with a nonzero mixed term. Without such a term the pure tail is decomposable and support is at most six. Write $\omega=e_0\alpha+\delta$. If $\alpha=e_{12}+e_{34}+e_{56}$, the twelve cross pairs from different blocks give twelve distinct pivots after wedging with the remaining block and projecting onto terms containing $e_0$.

Otherwise $\alpha=e_{12}+e_{34}$ on $A$, with spare directions $u,v$. A shear of $e_0$ removes the pure $\Lambda^3A$ part since multiplication by $\alpha$ maps $A$ onto it. If the coefficient of $u$ or $v$ alone in $\delta$ is independent of $\alpha$, drop the other direction. The two independent bivectors and the four contractions of $\alpha$ give support six. Otherwise remove both multiples by shear. The remaining term is $auv$, $0\ne a\in A$. Take a symplectic basis with $a=e_1$ and drop $e_2$, leaving two disjoint triples.

## Limits

**CHECKED by hand, beyond Remark 3.31.** Over an algebraically closed field, the projective parameter costs at supports $3,5,\ge6$ are at most $12,19,34$ by choosing the support plane and a projective trivector. In the incidence for $\sum_{i=1}^3U_iV_i=0$ on pairs of bivectors, volume duality identifies a multiplier with $\omega$. Its kernel cost is $3(21-\operatorname{rank}L_\omega)$. The three totals are at most $57,52,61$, strictly below $63-1$. The two projections in the bilinear incidence argument give an irreducible reduced zero set of dimension $126-35=91$. The paper uses a different dimension proof. I did not run its Lean development.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use apparent. This is a low-dimensional alternating tensor bound. The Wilson boundary degrees of freedom grow with the cutoff.
