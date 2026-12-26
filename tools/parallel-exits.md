---
name: Packing branch directions at common height
does: Bound branching on a periodic flat half-plane through angle-independent separation in a limiting plane.
use_when: Directions can coalesce in angle but parallel flats have bounded width.
kind: rigidity
field: CAT(0) geometry
status: proved
checked: Projection separation and the alignment of exit heights (Codex, by hand)
source: https://hexagonmath.org/2612.08244v1 §2 Lemma 2.7 and Proposition 2.8 pp. 5–6
found: 2026-12-26
---

## Statement

PROVED. In a proper cocompact CAT(0) space of flat rank at most two let a flat half-plane $F$ be preserved by an isometry acting there by a nonzero translation of length $\tau$. Only finitely many interior points of its boundary semicircle in the Tits boundary can start a positive-length Tits geodesic immediately outside the semicircle. The bound depends only on the space and $\tau$.

## Why it works

Parallel planes have uniformly bounded separation $\Lambda$ since arbitrarily thick flat slabs would limit after recentering to a 3-flat. For any finite set of exits start rays at one boundary-line point to directions distance $r$ out along each branch. Stop at distance $A=\Lambda+2$ from $F$. Distance is convex, unbounded, and bounded above at time $t$ by $rt$. Exit times vary continuously for $r>0$ and are at least $A/r$. At interior angle $\theta$, projected height is at least $t(\sin\theta-r)-A$, hence crosses every large height. Use a common height and translate horizontally modulo $\tau$. Recenter and let the height diverge. The limits are lines in the original distinct directions at constant distance $A$ from one plane.

CHECKED. Project one such line onto the parallel set of another direction. Its bounded convex distance to that set is constant. CAT(0) parallel projection gives a parallel line there. In the splitting $\mathbb R\times Z$ it moves nontrivially in $Z$, so sweeping it by the real factor produces a plane parallel to the reference plane. Its points are within $\Lambda$ of the reference plane. Thus the original line stays at least two units from the other parallel set regardless of angle. Properness and cocompactness bound this packing in a ball of radius $A+\tau$.

## Limits

Requires a translation on the half-plane and a uniform slab bound. CITED standard CAT(0) parallel-set facts. I did not verify all boundary dynamics or the higher-rank classification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A compact nonabelian link group with its usual metric does not provide the CAT(0) parallel sets in this lemma.
