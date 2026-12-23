---
name: Joint concentration in a dyadic cube and a metric ball
does: Control total vertex mass by face-scaled local mass and the sum of arbitrary edge lengths.
use_when: Counting the same expensive edge at many spatial scales would lose a logarithm.
kind: multiscale
field: Discrete geometric analysis
status: proved
checked: Codex checked the two-endpoint charging argument and the small-energy selection case
source: https://github.com/tmrajala/ai-mathematics/blob/69315f882a1ff2daba92c8aace17aeb3d2708719/grid-multicut.tex §§2–4, joint concentration theorem and proof, TeX lines 336–812
found: 2026-12-22
---

## Statement

PROVED. For the full nearest-neighbour grid $\{1,\ldots,2^m\}^n,\ n\ge2,\ m\ge0$, lengths $p_e\ge0$, shortest-path pseudometric $d_p$, finite positive vertex measure $\mu$, put
$$
 b=\max_x\mu(B_{d_p}(x,1/4)),\qquad
 D=\max_{x,Q}\mu(Q\cap B_{d_p}(x,1/4))/s_Q^{n-1}.
$$
Here $Q$ runs over aligned dyadic subcubes including singletons and root, side $s_Q$, balls closed, paths unrestricted in the grid. Then $\mu(G)\le b+C_n D\sum_e p_e$, with dimension-only constant.

## Why it works

Rescale lengths by 32. Let $f_x=\min(1,d(x,\cdot))$, $E_x(Q)$ be the rescaled length in $Q$ touching the radius-2 ball. Remove centers of global mean at most $1/8$ together (their half-balls intersect pairwise). Repeatedly take a largest cube with a remaining center for which either $E_x(Q)>2^{-n-6}s^{n-1}$ or the mean is at most $1/8$. Remove remaining points in that cube within radius 8. CHECKED. Nested selected cubes have centers more than 8 apart, so each edge is charged at most once per endpoint.

In the cheap case parent failure and coordinate-path Poincaré give mean $>1/8-1/64$ on the child for every remaining center. Average coordinate paths from the half-ball in the **full** child. Some center $z$ there has $\sum_Q f_z\le2s E_x(Q)$ and variation at most $E_x(Q)$, counting through first exit. Thus $f_z>1/16$ on removed points. Apply the source's dyadic trace bound $\int f_z\,d\mu_{\rm removed}\le C_nD(\mathrm{TV}_Q(f_z)+s^{-1}\sum_Q f_z)$.

## Limits

The trace estimate uses full coordinate paths. I did not optimize its constant. For rounding, put half of each minimum-cut edge at each endpoint. Isolating a ball at a random radius between 1/4 and 1/2 bounds local mass by the cube boundary plus four times internal length. Treat the smallest cube violating face growth by cutting its children apart and resetting its interior lengths to zero and boundary to one. Deleting vertices could destroy the estimate.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for counting simultaneous costly separator defects. Test whether localized defect mass satisfies the face bound in the Wilson metric. A volume-sized mass inside a tiny metric ball would erase the saving.
