---
name: Continuation records for opposing Lipschitz tests
does: Convert rarity of long matched nonbacktracking walks into a large signed transport cost on some edge.
use_when: A finite set of states with bounded total variation must predict labels on both ends of many edges.
kind: counterexample
field: Metric geometry and Lipschitz-free spaces
status: proved
checked: Codex checked the continuation contradiction including ties and loops, the extension and the variation loss.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Failure-of-Bounded-Approximation-in-a-Lipschitz-Free-Space-over-a-Uniformly-Discrete-Metric-Space-September-26-2026/main.pdf §§3–6, especially §5 and §6 edge test
found: 2026-12-22
---

## Statement

**PROVED** in the proof of the anchor obstruction, written here with its parameters exposed. Let a finite nonempty \(\Delta\)-regular multigraph, \(\Delta\ge2\), have two mutually reverse oriented incidences per edge, including loops. On a nonempty finite metric state set \(S\) take real signed measures \(\mu_x\) of common mass and total variation at most \(V\) for each vertex. Let \(b_x:S\to[0,L]\) be 1-Lipschitz, \(L>0\), with \(\int b_x\,d\mu_x\ge b\). Declare some pairs \((x,j)\) compatible. Require that for every \(e:x\to y\), if \(d(j,k)<2L\) and \(b_x(j)+b_y(k)>0\), both \((x,j),(y,k)\) are compatible.

A match is a walk with no immediate reversal carrying compatible states with steps of distance at most \(2L\). Suppose at most a fraction \(\beta\) of roots admit a length \(n\ge2\) match. Then for some edge
\[
 \sup_{\operatorname{Lip}(f)\le1,\ |f|\le L}
 \int f\,d(\mu_x-\mu_y)\ \ge\ 2b-4LV(1/\Delta+\beta).
\]

## Why it works

**CHECKED** by hand. At a good root and each state record the longest match starting in each direction, zero if absent. Discard the direction only when it is the unique strict maximum. At bad roots discard all. For a compatible transition \(j\to k\), the record through \(e\) exceeds the best alternative at \(y,k\) by at least one, since one may prepend \(e\). If the alternative is zero take just the edge. Reverse the argument. Keeping both directions forces \(A_x\ge1+A_y\ge2+A_x\) for the two best alternative lengths. Ties cause no exception to the argument.

Prescribe \(b_x\) at retained states and \(-b_y\) at the opposite retained states. Across prescriptions nearby values must both vanish, and far ones differ by at most \(2L\). Extend by the minimum of cones \(v(j)+d(j,\cdot)\) and clip, taking zero for empty data. Each end loses at most \(2L\) times discarded variation. Uniform incidence averaging and reversal bound each expected discarded variation by \(V(1/\Delta+\beta)\). This step handles negative mass.

**PROVED** input for rarity. On finite graphs converging locally in colored rooted-ball frequencies to the independently uniformly \(k\)-colored regular tree, suppose compatibility with a state requires one of at most \(H\) colors and each state has at most \(Q\) successors. For fixed states, color lists and transitions the limiting upper fraction is at most \(|S|(H/k)(\Delta QH/k)^n\). Count walks and state strings on the tree. Only colors of distinct visited vertices must be independent. Choose \(n\) after \(S\), then the graph. Full labels need not be independent.

## Limits

Loss can swamp the conclusion at small degree. Randomness is used in supplying the local limit, never conditioned on the chosen states. Equal mass permits centering tests at a basepoint. I did not check nonlinear consequences via Kalton's net theorem.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), failed for a naive lattice substitution.** One could test a signed finite-state description of boundary transport. Four-dimensional lattice balls have short cycles and fixed degree eight. A square traversed repeatedly can support an arbitrarily long match if transitions allow it. Check that cycle first. The tree probability estimate cannot simply be imported.
- **ARGUED — Lipschitz extension constants (2026-12-22), untested.** For a proposed linear extension use its signed evaluation measures. Check that their variations are small relative to the degree before applying this bound.
