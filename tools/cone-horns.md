---
name: Coning a prescribed simplicial boundary
does: Turn a finite diagram of chosen horn fillings into a natural filler of an entire compatible boundary.
use_when: All faces are prescribed and a final horn choice could overwrite one of them.
kind: construction
field: Simplicial homotopy theory
status: proved
checked: CHECKED the shifted face indices and naturality under strict maps by hand.
source: https://arxiv.org/pdf/2612.37142v1 §2, Thm. 2.5, Cor. 2.6 and Prop. 2.10, pp. 5–8
found: 2026-12-28
---

## Statement

PROVED. Fix a simplicial set $A$ built from one vertex by finitely many pushouts of ordinary horn inclusions $\Lambda^k_j\hookrightarrow\Delta^k$. Equip Kan complexes $K$ with one specified extension of every horn and use maps preserving the choices. Write $FA$ for the free such object, obtained by adjoining a filler once for each newly appearing horn, and $U$ for forgetting choices. A compatible boundary $b:\partial\Delta^n\to UFA$, $n\ge1$, has a natural extension on every input $x:A\to UK$. The required boundary there is $U\bar x\, b$ for the unique strict extension $\bar x:FA\to K$. Only finitely many horn choices, faces and degeneracies are needed. If all attachments and the recipe for $b$ use dimensions at most $n$, dimension $n+1$ suffices.

For arbitrary $A$ the space of natural extensions is the restriction fiber over $b$ in $(UFA)^{\Delta^n}$. It is contractible for weakly contractible $A$. Existence in general requires and suffices that the endpoints be connected for $n=1$, or that the realized boundary be null-homotopic for $n\ge2$.

## Why it works

CHECKED. Close the boundary faces under their finite attachment histories. Cone this diagram from its initial vertex, using a degenerate initial edge. On a new $k$-simplex prescribe the base as face 0 and cones on the attaching faces as faces $i+1$ for $i\ne j$. This is exactly a horn missing $j+1$. Restrict the cone to the prescribed boundary to get $\Lambda^{n+1}_0$. Take face 0 of its chosen filler. The identity $d_i d_0=d_0 d_{i+1}$ returns each prescribed face. Every operation commutes with strict maps. Evaluation at the free input and postcomposition with $\bar x$ are inverse even with a simplex parameter. CITED Kan restriction lifting supplies the homotopy criterion.

## Limits

Coincident values in one target cannot justify identifying distinct attaching faces. Weak contractibility alone gives no such dimension budget. I did not check the later track comparisons.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. Coherent choices do not supply size estimates on transfer operators.
