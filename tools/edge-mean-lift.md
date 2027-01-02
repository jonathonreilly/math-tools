---
name: Bounded reconstruction from nonconforming edge means
does: Convert a maximum principle for edge unknowns into a pointwise bound for a continuous field.
use_when: A nonconforming basis has negative corner coefficients and a limiter or sensor needs a bounded field.
kind: local-to-global
field: Finite elements
status: proved
checked: Codex checked the maximum propagation sign, angular telescoping and boundary exception.
source: https://arxiv.org/pdf/2612.35920v1 Eqs. (32)–(34), Lemma 1 pp. 14–15, Prop. 1 pp. 36–37
found: 2026-12-26
---

## Statement

PROVED, stated with the algebraic conditions used in the proof. On a conforming mesh of convex nondegenerate quadrilaterals let $u_i$ be edge means. Boundary data nodes lie in $[a,b]$. At free nodes assume
$$
\sum_j 2d_{ij}(z_{ij}-u_i)=-f_i,\quad
2d_{ij}(z_{ij}-u_i)=(d_{ij}-g_{ij})(u_j-u_i)+F_{ij}.
$$
Here $d_{ij}>0,\ d_{ij}\ge|g_{ij}|$, $F_{ij}$ lies between zero and $d_{ij}(u_i-u_j)$ in either order. Every free node has a directed path of $g_{ij}<0$ to a data node. At a global maximum above $b$ assume $z_{ij}\le u_i$, and at a global minimum below $a$ assume $z_{ij}\ge u_i$, as ensured by clipping. Then $f\le0$ gives $u\le b$, and $f\ge0$ gives $u\ge a$.

Reconstruct vertex values from incident edges with normalized weights
$$
(\tan(\theta_-/2)+\tan(\theta_+/2))/|e|
$$
for the two angles touching edge $e$ there. On the boundary use only boundary edges with weights $1/|e|$, or give prescribed values in range. Interpolate by mapped bilinear hats. The corresponding one-sided bounds persist throughout each cell. Affine data are exact at interiors, straight boundary vertices and vertices with exact prescribed data.

## Why it works

CHECKED. At a forbidden maximum every summand must vanish, requiring $F_{ij}=(d_{ij}-g_{ij})(u_i-u_j)$. The cap forces equality across every negative edge. Propagate to the data. Negate for minima. The weights are positive. For successive outgoing unit directions $s,t$, $\tan(\theta/2)(s+t)$ is the clockwise quarter-turn of $t-s$. Summing telescopes, so weighted edge midpoints reproduce the vertex. This is the mean-value identity (CITED by the paper).

## Limits

At a corner with no prescribed value, opposite directions are missing. The reconstruction need not preserve mass. The optional redistribution of Eq. (40) requires enough slack. The fixed-point hypothesis does not prove convergence of the nonlinear solve. I did not repeat the mesh experiments.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Group-valued links do not admit this affine averaging while retaining the group constraint. Test an antipodal pair before considering re-projection.
