---
name: Descent across tied segments in a coset graph
does: Connect the minima of a well-founded height and trap height-preserving translations in one subgroup.
use_when: Adjacent equal heights prevent strict descent at individual vertices.
kind: local-to-global
field: Artin groups and combinatorial Morse theory
status: proved
checked: CHECKED by Codex by lowering entire finite plateaus and testing an empty descending neighborhood.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Parabolic-intersections-in-Artin-groups-September-23-2026/paper.pdf — §6, ties, connected minima and containment (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Parabolic-intersections-in-Artin-groups-September-23-2026/build/sections/06_heights.tex#L476-L638)
found: 2026-12-26
---

## Statement

PROVED in a coset poset. CHECKED graph version. Let a nonempty connected undirected graph have vertex heights in a well-ordered set. For a vertex $v$ write $D_v$ for its strictly lower neighbors. Require that $D_v$, if nonempty, lies in one connected component of the strict sublevel below $v$. Along each equal-height edge either both $D$'s are empty or both are nonempty and in the same strict-sublevel component. Then every nonempty sublevel, in particular the minimum set, is connected.

Suppose vertices are right cosets $H_Tz$ in a group, with edges given by comparability. If an index set $J$ is constant on each tied edge and $H_T\le H_{J(v)}$ at each vertex, then any right multiplication by $r$ acting by a height-preserving graph automorphism satisfies $r\in z^{-1}H_{J(v)}z$ for a minimum $v=H_Tz$.

## Why it works

Take a finite path with endpoints in the sublevel. At its largest height above the bound, replace each maximal tied segment by a path strictly below it between its two lower attachments. The first attachment gives a nonempty descending set and each tie propagates this property, including to the far end. The maximum strictly decreases after treating all such segments, so the process terminates. A path between minima now has constant $J$. Downward steps stay inside $H_Jz$, and an upward coset generated inside $H_J$ that meets $H_Jz$ is contained there too. Apply this to the translated minimum to get $zr\in H_Jz$.

In §6 the sign mask on each positive harmonic coordinate forces newly added colors on a tie to be invisible with all their neighbors. Visible and invisible factors commute. A descending move on the larger coset can discard the invisible factor, supplying a common lower neighbor when there is no active upper move.

## Limits

CHECKED failure if empty sets are ignored. On a path of heights $0,1,1,1,0$ the middle descending set is empty, while the minima are disconnected. The method gives containment only. I did not check the full categorical proof of the strict-sublevel assumptions.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no use for the gap. Connected minima give no lower bound on conductance. Two large complete graphs joined by one edge with constant height already show the loss.
