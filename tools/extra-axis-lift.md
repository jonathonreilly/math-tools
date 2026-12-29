---
name: Extending a prescribed map by adding a cube axis
does: Transfer exact boundary extension at one cardinal to arbitrary larger mixed cardinalities.
use_when: A fresh small extension may spoil the preceding isomorphism but the old top can be made a face.
kind: local-to-global
field: Infinitary model theory
status: proved
checked: CHECKED by Codex for the growth labels, boundary compatibility and singular stages. The working schemes providing the hypotheses were not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Eventual-Categoricity-for-Abstract-Elementary-Classes-September-24-2026/paper.pdf §11, shapes and §14, all-cardinal lifting (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Eventual-Categoricity-for-Abstract-Elementary-Classes-September-24-2026/build/sections/14-cardinal-transfer.tex#L1-L334)
found: 2026-12-28
---

## Statement

PROVED induction, stated with its structural inputs isolated. Use finite cubes of structures with inclusions $X_s\subseteq X_t$ for $s\subseteq t\subseteq A$. Begin on no axes with active label $\varnothing$. Append an axis $k$ by keeping the old active family $L$ and adjoining $s\cup\{k\}$ for every $s$ in an upward closed $Q\subseteq L$. Active labels carry infinite sizes $\kappa_s\ge\gamma$ monotone under inclusion, with $\gamma$ infinite. Vertices have the maximum size of their active sublabels. Inactive vertices repeat the largest active subvertex. A boundary map consists of commuting isomorphisms on all proper vertices. Assume the following for pairs with equal assignments and prescribed boundary.

1. For all finite shapes at constant size $\gamma$, the boundary extends to an isomorphism onto the specified top.
2. For active top and maximum $\kappa>\gamma$, set $Q=\{s:\kappa_s=\kappa\}$. For each $\gamma\le\chi<\kappa$ bounding all smaller sizes, any $\le\chi$ requests in the two cubes fit in paired subcubes respecting the boundary in both directions. Retain smaller vertices, replace maximal sizes by $\chi$. One can include previous paired subcubes of total size $\le\chi$ in the same construction, with old and new layers forming an allowed extra-axis cube on each side, adding size $\chi$ at exactly the labels over $Q$.
3. These compatible constructions are closed under continuous increasing unions below $\operatorname{cf}\kappa$ with matching growing sizes on the two sides, admitting further extension. Coherent maps unite to isomorphisms of unions.

Then every such prescribed boundary extends for all assignments.

## Why it works

CHECKED. Induct on the maximum simultaneously over all dimensions. For inactive top its repeated vertex supplies the map. Otherwise exhaust both cubes in $\operatorname{cf}\kappa$ stages by requesting cofinal initial enumeration segments. Start with smaller-cardinal lifting. At a successor prescribe the entire old map as the lower face of the new axis, together with the enlarged proper-face maps above. They agree on overlaps required by the cube. $Q$ is upward closed, and choosing $\chi$ at least all old sizes preserves monotonicity. The enlarged shape still has maximum below $\kappa$, so induction extends both prescriptions. At proper limit stages fewer than $\operatorname{cf}\kappa$ smaller sizes have been used, hence the union is smaller, even for singular $\kappa$. At $\kappa=\tau^+$ one can always use $\chi=\tau$.

## Limits

PROVED source construction. A common independent basis is partitioned by active labels. Repeatedly close requests under small strong submodels, upward inclusions, finite supports at their home labels and both directions of proper-face maps. Request fresh independent points before closure. Exact lifting onto a chosen target at all finite dimensions is central. Amalgamation into an unspecified extension does not suffice.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. An extra axis can record old data, but exact extension of arbitrary mixed boundary maps has no counterpart in the available pressure estimates.
