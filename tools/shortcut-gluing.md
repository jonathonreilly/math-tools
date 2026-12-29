---
name: A middle–end test for gluing orientations
does: Reduces semi-transitivity across an arbitrary clique separator to the types of its external common neighbors.
use_when: Each piece has a suitable acyclic orientation but a long directed shortcut might cross the join.
kind: local-to-global
field: Graph orientations
status: proved
checked: CHECKED by Codex by contracting all excursions and expanding one triangle conflict.
source: https://hexagonmath.org/2612.07649v1 §2.2, Lemmas 2.1–2.3, p. 5 and §5.2, pp. 10–11
found: 2026-12-28
---

## Statement

**PROVED.** Let a finite simple graph have vertex cover by two sets \(V_1,V_2\) with clique intersection \(T\) and no edge between their exclusive parts. Fix an acyclic orientation. Call it semi-transitive if every directed path whose endpoints are joined spans a transitively oriented clique. Suppose the restrictions to both induced pieces are semi-transitive. For an arc \(x\to y\) in \(T\), an outside common neighbor is a middle when \(x\to z\to y\), an end when it precedes both or follows both. The orientation is semi-transitive iff no arc in \(T\) has a middle exclusive to one piece and an end exclusive to the other.

## Why it works

**CHECKED.** A conflict gives a directed four-vertex path with linked endpoints and missing edge between its two external vertices. Conversely a violating path must visit both exclusive parts. Its linked endpoints belong together in one piece, say the first. Every maximal excursion through the second exclusive part has entrance and exit in \(T\), joined forwards by acyclicity. Semi-transitivity of the second piece makes every interior vertex of the excursion a middle. Compress all excursions to these arcs. The remaining path is in the first piece, still contains an exclusive vertex and spans a transitive clique. That vertex must precede or follow the two consecutive ends of a compressed arc, providing the forbidden end.

**PROVED use.** An ordered four-clique has mixed common-neighbor types precisely on pairs in positions \(1,3\) and \(2,4\). Preserve that matching through a stacked triangulation. For a core triangle with levels \(1,2,3\), insert color four at \(0,3/2,5/2\) when its matched color is \(2,3,1\), respectively.

## Limits

**CHECKED.** Missing separator edges invalidate the compression. Acyclicity is part of the hypothesis. The paper separately proves the existence of compatible fillings for its near-triangulations. I did not audit all its structural cases or computer enumeration.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen. A geometric boundary is not a clique of ordered states. For word representability under clique sums this supplies a local compatibility test for given orientations.
