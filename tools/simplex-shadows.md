---
name: Projection bounds after subtracting an order simplex
does: Bound the residual standard monomials by the discrepancy between a staircase and its Newton volume.
use_when: A leading simplex consumes most of a colength budget and ordinary multiplicity bounds lose the remainder.
kind: bound
field: Commutative algebra
status: proved
checked: CHECKED by Codex for slab interpolation, ray averaging and the projection product
source: https://hexagonmath.org/2612.08359v1 · §3, projection lemma and orthant translation
found: 2026-12-26
---

## Statement

PROVED. Let M be a proper finite-colength strongly stable monomial ideal in n variables ($n\ge2$), so a variable in any member may be replaced by one of lower index. Let a be the minimum degree, $r=n-1$. For a horizontal integer vector $v\ge0$, let B be the least last exponent giving membership and h the real height of the Newton polyhedron. Subtract $h_0(v)=(a-\sum v_i)_+$ to get $G=B-h_0$ and $g=h-h_0$ respectively. Put $S=\{(v,j)\in\mathbb N_0^n:j<G(v)\}$, $E=\sum_vG(v)-\int g$. Dropping coordinate i gives $|\pi_iS|\le2E$ for $i<n$, and $|\pi_nS|\le(r+3)E$. Hence $|S|^{n-1}\le2^{n-1}(r+3)E^n$.

## Why it works

Strong stability allows movement from height to any horizontal axis. Both excess heights are decreasing and $g(v)\le G(\lfloor v\rfloor)$. CHECKED. Triangulate each unit base cube between successive integer coordinate sums. Interpolation majorizes convex h and reproduces the kink of $h_0$ exactly. Integrated corner weights on a specified lower face sum to one half by affine exactness. Thus boundary columns lose at least half their mass. This works on any integer-translated orthant.

For the height projection take rays from $ae_1$ inside the simplex. Convex g starts at zero. Through each unit band the rounding loss dominates $1-y$ in normalized radial distance y, with weighted average at least $1/(r+1)$ by expanding the radial Jacobian. Zero-height occupied cells pay a full unit where g vanishes. Beyond the simplex the positive length in coordinate one is bounded by $g(0,v')$ by height transfer, costing at most $|\pi_1S|$. Apply CITED Loomis–Whitney.

## Limits

Convexity of g is local to the simplex. Dropping stability destroys the transfer step. I did not check the general initial-ideal reduction or the budget cutoffs for the exact recursions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No evident use. Subtracting bulk pressure does not provide a coordinatewise decreasing residual staircase.
