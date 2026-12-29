---
name: Negative-index certificates with prescribed Riccati poles
does: Bound the dimension of a negative subspace by the number of cuts needed for a scalar supersolution.
use_when: A global positive comparison function fails, but only a few negative modes can be tolerated.
kind: computation-to-proof
field: Spectral theory
status: proved
checked: CHECKED by Codex by integration on both sides of each pole and by the evaluation-map rank bound.
source: https://doi.org/10.5281/zenodo.25652566 §6, Lemmas 6.1–6.3, pp. 12–14 and §3.5
found: 2026-12-26
---

## Statement

**PROVED** for the radial forms. **CHECKED** general core version. For real locally integrable $W$ let $q[u]=\int_0^\infty (|u'|^2/2+W|u|^2)$ on $C_c^\infty(0,\infty)$. Suppose $y$ real locally Lipschitz off $k$ distinct positive cuts $c_j$, $y'+y^2\le2W$ almost everywhere there, and $y=1/(r-c_j)+O(1)$ from both sides. Then the negative index is at most $k$. The same holds for a closed semibounded form with this form core.

## Why it works

On functions vanishing at the cuts, complete the square $|u'-yu|^2/2$. Boundary terms $y|u|^2/2$ vanish linearly. Evaluation at the cuts is therefore injective on every strictly negative subspace. Approximate a finite negative basis in form norm to pass from the core.

**PROVED** certificate design. Use $y=(\ell+1)/r+Q'/Q+z$ with $Q=\prod_j(r-c_j)$ and continuous piecewise affine $z$. The combination $(Q'/Q)'+(Q'/Q)^2=Q''/Q$ cancels double poles. Match the regular part of $y$ to zero at each cut for bounded $W$. Clear remaining denominators by positive squares and certify interval polynomials plus a separate tail.

## Limits

This counts negative directions. It neither identifies eigenvectors nor bounds a full operator without all angular channels and multiplicities. I did not replay the knot tables.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. For a proposed radial comparison of the transfer generator try one cut at a threshold above vacuum. Reject if the comparison misses angular states or if the threshold collapses in physical units. A radial ansatz alone cannot control the full field space.
