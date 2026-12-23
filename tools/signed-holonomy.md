---
name: Nondegeneracy by signed holonomy on a graph
does: Prove a sum of overlapping graph subspaces nondegenerate by solving the orthogonal equations at one root.
use_when: The pairing is indefinite and each surviving column is a full coordinate, an isometric graph or an involution fixed space.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the signs, tree transport, self-adjoint averaging and component factor.
source: Hexagon 2612.05913v1 [§6, Lemma 6.2 and Proposition 6.3, pp. 28–31](https://hexagonmath.org/pdf/2612.05913v1#page=28)
found: 2026-12-22
---

## Statement

PROVED, linear algebra extracted from Lemma 6.2. Work in an orthogonal sum of finitely many finite-dimensional spaces $V_i$ with nondegenerate symmetric bilinear forms over a characteristic-zero field. Let $U$ be spanned by full coordinate spaces, graphs $(x,\epsilon f x)$ on distinct coordinates ($\epsilon=\pm1$, $f$ an onto isometry), and fixed spaces of isometric involutions $a_i$ on single coordinates. Make each graph a link with transport $-\epsilon f$, using the inverse backwards. In each connected component choose a root and tree transports $t_i$ out of it. Assume the group generated at the root by all remaining link transports conjugated back along the tree and by $t_i^{-1}(-a_i)t_i$ is finite. Then $U$ is nondegenerate.

## Why it works

CHECKED. Orthogonality to a graph gives $y_j=-\epsilon f y_i$, and to a fixed space gives $y_i=-a_i y_i$. A full coordinate forces zero on its component. Otherwise the solutions are $(t_i x)_i$ for root vectors fixed by the generated group. Its mean is an idempotent equal to its adjoint since inversion permutes the group. Its range is nondegenerate, and the tuple pairing is multiplied by the number of vertices. Hence $U^\perp$ and $U$ have zero radical.

## Limits

Before deleting a coordinate one needs its **inclusion** in the current image for an orthogonal splitting. Surjective projection alone fails for the diagonal. Finiteness is used for the averaging step. A compact group with invariant positive Hermitian form allows Haar averaging, but quantitative separation requires more. The geometric inputs for Theorem 1.1, including the semistable modification and the announced Tate result, are CITED by the source and were not verified here.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, priority diagnostic, adjoint-only version failed. Collapse a tree of gauge transports on a block and retain the loop equations. A common invariant outside the designated vacuum defeats coercivity. Even a trivial fixed space may have nearly invariant vectors. See coverage for the two-rotation calculation.
- **Weight–monodromy conjecture (2026-12-22)** Try the same test on higher-dimensional double strata. A column with three coupled outputs escapes this graph description.
