---
name: Localizing a separator to a collider blanket
does: Test target adjacency using only conditioning variables in a graphically defined neighborhood.
use_when: Marginalizing to the target region could create edges and cycles invalidate parent–child blanket rules.
kind: local-to-global
field: Causal graph theory
status: proved
checked: Codex checked the first-exit step and full-conditioning equivalence, explicitly excluding both endpoints.
source: https://arxiv.org/pdf/2612.36205v1 pp. 3–6, 21–23, Definitions 3–4 and Lemmas 2–3, 10–12
found: 2026-12-28
---

## Statement

PROVED · Take a finite simple mixed graph with directed, bidirected and undirected edges satisfying the paper's σ-maximal ancestral conditions. An anterior path follows arrows forward or uses undirected edges. No edge may point into a vertex anterior to its other endpoint. Nonadjacent vertices have no path whose interior vertices are all colliders and directed ancestors of one or both endpoints. If an arrowhead at $B$ from $A$ meets an undirected $B-C$, require adjacency of $A,C$ and adjacency of $C$ to every other undirected neighbor of $B$.

A collider has two inward heads along the path. An open path given $Z$ has every interior noncollider outside $Z$, every collider in $Z$ or a directed ancestor of $Z$, and no meeting of an arrowhead and an undirected edge along the path. Separation means no such path. For distinct $X,Y$, let $B_X$ contain every other vertex joined to $X$ by a path with only colliders internally, including neighbors. If any conditioning set excluding $X,Y$ separates them, there is one in $B_X\setminus\{Y\}$. Specifically take all vertices anterior to either endpoint, remove both endpoints, then intersect with $B_X$.

## Why it works

CITED within this argument · The paper's Lemma 10 gives the entire anterior set $A$ with endpoints removed as a separator. Its walk reduction reroutes an inactive collider toward an endpoint, shortening any initial undirected portion by the completeness rule. Lemmas 11–12 confine open paths given subsets of $A$ to $A$ and the endpoints.

CHECKED · If a path opens after passing to $A\cap B_X$, an interior noncollider must have been removed, since dropping conditioning cannot activate a collider. Up to the first interior vertex outside $B_X$ every interior predecessor is conditioned, hence a collider. This puts the first outside vertex in $B_X$ as well. Under full conditioning on all other vertices, exactly the paths with all interior vertices colliders remain open, giving the blanket test.

## Limits

Translating this into observed independence requires faithfulness and the correct separation model. The anterior set is a witness, not necessarily known to the learner. Local adjacencies away from $X$ can be spurious. I did not audit the orientation algorithm or its completeness.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. Local conditional independence in a lattice can coexist with long-range correlations. The Coulomb case already defeats a blanket-only test.
