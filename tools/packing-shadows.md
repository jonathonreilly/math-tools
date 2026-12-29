---
name: Isolating a packing count with replicated deletions
does: A single bridge and three copies of a deletion catalogue force every rival to pack at most once or at least three times.
use_when: Connected shapes can be copied by isometries and competition includes shapes of arbitrary size.
kind: construction
field: Polyomino packings
status: proved
checked: CHECKED by Codex by deriving the abstract separator argument including strict supersets
source: https://doi.org/10.5281/zenodo.25656794 §§4.2–4.4, pp. 6–8, Lemmas 3–4 and §7
found: 2026-12-26
---

## Statement

PROVED in the grid construction. Here is the sufficient criterion abstracted from it (CHECKED). Use induced adjacency on finite sets of cells and permit translations, rotations and reflections. A packing counts disjoint copies of a nonempty connected shape. Delete a cell o of a connected frame F to obtain exactly four components, three congruent to O and one S. Write S as a stem A followed by two copies U,V of P, in series with single joining edges. The stem attaches to U at v. Assume

1. All P copies are in S. The only one in A ∪ U is U.
2. O contains A and, for every u with U minus u connected, a copy of U minus u. For u ≠ v require the copy together with the attached stem, in the original relative positions.
3. The stem has more cells than U ∪ V. Every connected set through o avoiding U ∪ V with at most |S| cells embeds in O. This last test is local, e.g. reproduce the junction with sufficiently long initial segments.

Then the unique shape packing exactly twice in F is P. Its unique disjoint pair is U,V.

## Why it works

CHECKED. Two disjoint P copies cannot both cross the U,V edge. One confined to either side must be U or V and excludes a crossing by the other. A strict superset shape packing twice would thus have to enlarge V without meeting U, impossible at the bridge.

For a P-free rival packing twice, a copy in an ordinary arm finishes the argument by triplication. If one meets o, the other lies in S. Reaching U would consume all A and leave the other copy too small. Apply condition 3. Otherwise both lie in S and one avoids the bridge. It lies in V or in A ∪ U. A proper connected subset of U extends by adjacent cells to a connected one-cell deletion, by stopping one cell short. A copy using the stem and U meets U in a connected set containing v, so the deletion preserves its attachment. The same catalogue covers proper subsets of V. Now use the three disjoint arms.

## Limits

Constructing O without introducing P is essential. The paper uses a safe attachment ray, separated stems and a duplicate junction. The abstract test saves the enumeration of rivals, not this geometry. I did not check all ray cases or replay the separate finite exceptions of Lemma 6.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen. Compatible Wilson excitations can overlap and their contributions have weights, so triplication gives no packing dichotomy.
- Friedman's minimum identifying frame problem, ARGUED. Minimize the area of a single arm by making several deletions share cells. Reject at the first unwanted P crossing a stem. Open.
