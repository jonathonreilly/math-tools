---
name: Independent link specializations for bipartite rigidity
does: Convert local rigidity of vertex figures into a global edge lower bound.
use_when: Square faces give independent opposite vertices and cubical facets propagate pinned data.
kind: local-to-global
field: Polytope theory
status: proved
checked: Codex checked the specialization, dimension count and imbalance coefficient.
source: https://arxiv.org/abs/2612.40165 §§2–3 pp. 4–6, Lemma 3.1 and Proposition 3.2
found: 2026-12-26
---

## Statement

PROVED. Let $P$ be a convex cubical $d$-polytope ($d\ge4$, every facet a combinatorial cube) with bipartition $B,W$ of its graph. Choose $p_w\in\mathbb R^d$ with all coordinates algebraically independent over $\mathbb Q$. Solve
\[
 p_w\cdot u_b+s_w=0\quad(bw\in E),\quad u_b\in\mathbb R^d,\ s_w\in\mathbb R.
\]
Restriction to any one facet is injective, and its own solution space has dimension $2^{d-1}$. In particular
\[
 |E|\ge (d+1)|V|/2+(d-1)\big||B|-|W|\big|/2-2^{d-1}.
\]

## Why it works

PROVED. Pin the neighbors of a white vertex $w$ in a facet. This kills $s_w$. Each edge $ab$ of its simplicial vertex figure gives a square with opposite white vertex $z_{ab}$, hence $p_{z_{ab}}\cdot(u_a-u_b)=0$. These opposite vertices are distinct. For this link alone take $p_w=e_d$, $p_{z_{ab}}=(q_a-q_b,0)$ at a convex realization $q$ of the figure. CITED infinitesimal rigidity of simplicial polytopes kills the pinned motion. CHECKED. Each link supplies a nonzero minor separately, so their specializations need never agree. Cross a common ridge using the unique edge back into the ridge from each new black vertex. In the starting cube every white scalar is free and each black vertex has one degree of freedom after $d-1$ independent equations. Subtract that dimension from the number of unknowns and use both color orders.

## Limits

Repeated opposite vertices or flexible links break the specialization. Generic full rank gives no uniform lower singular value. I did not check the full equality classification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no quantitative use. A periodic lattice has repeated directions, and even a generic rank argument would have to survive a long-wavelength singular-value test.
- Cubical generalized lower bound conjecture (2026-12-26) — ARGUED, open transfer to higher entries. First test whether a higher-face version has independently assignable coefficients on each link.
