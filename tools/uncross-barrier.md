---
name: Monotone paths at unchanged barrier height
does: Replace a fine path of sets by a nested path without increasing its maximum cost or step length.
use_when: A variational barrier is submodular and the terminal constraint is upward closed.
kind: construction
field: Geometric measure theory
status: proved
checked: CHECKED by Codex by hand for the interval invariant and compactness argument.
source: https://doi.org/10.5281/zenodo.25657634 §6, pp. 12–13, proof of Thm 6.1
found: 2026-12-26
---

## Statement

PROVED in the anisotropic torus setting. CHECKED abstract form. On measurable sets modulo null sets in a probability space use distance \(|A\triangle B|\). Suppose F is real-valued and submodular on a lattice of sets containing the empty set and attains minima on each inclusion interval. Any finite path from empty to E with mesh ≤ε and maximum cost ≤h has an increasing replacement ending at a superset of E with the same two bounds.

If F extends as a lower semicontinuous functional with compact sublevels in this metric (finite-cost domain a lattice as above), let \(H_q\) be the limit as ε decreases to zero of the infimum height to reach volume ≥q, \(0<q\le1\). For finite \(H_q\) there is a nested path \(E_v,\ 0\le v\le q\) of exact volumes v attaining that height.

## Why it works

CHECKED. Split each move through the cheaper of union or intersection. The two resulting moves are comparable, no longer, and the intermediate cost is at most the larger endpoint cost. Maintain an increasing path ending at \(S\supseteq E\) that minimizes F on \([E,S]\). On adding to E to get E′, append \(S'=S\cup E'\). Its cost is ≤ \(F(E')\) since \(S\cap E'\in[E,S]\), and its new part is no larger. On deletion put \(S'=S\). Minimize on \([E',S']\) to get C, then intersect the **entire path** with C. For every node D, \(D\cup C\) is in that interval, hence \(F(D\cap C)\le F(D)\). This retains the invariant and never increases the mesh.

Take the first increasing node above each requested volume, allowing equality, on paths of vanishing mesh. Compactness gives a diagonal limit on a countable dense set including the endpoints. Nesting makes distances equal to volume differences, so extend by continuity. Lower semicontinuity and sampling prove equality of heights.

## Limits

An arbitrary terminal set is only covered. Exact prescribed volume comes from the limit. Non-submodular signed surface costs can break both uncrossing steps. The paper also centers the paths by polarization using additional reflection symmetry. That is not needed here.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct gap implication. Try on a coarse defect cost only after verifying the lattice inequality on two intersecting defects. One violation rules out this monotone reduction for that cost. The library’s farthest-cuts lemma instead controls the number of reachable terminals.
