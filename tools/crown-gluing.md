---
name: Failure of binary convexity under antipodal gluing
does: Rules out a nonconstant geodesically convex binary split after gluing locally splittable crowns.
use_when: Local observations are encoded by cube coordinates shared by neighboring charts.
kind: counterexample
field: Discrete geometry and axiomatic reconstruction
status: proved
checked: CHECKED by Codex by propagating one changed edge and checking the first overlapping pair.
source: https://hexagonmath.org/2612.07631v1 Theorem 3.1 and Proposition 3.2, pp. 4–6
found: 2026-12-28
---

## Statement

**PROVED.** The crown graph has vertices \(O_i,I_i\) for \(1\le i\le d,\ d\ge3\), edges \(O_i I_j\) for \(i\ne j\). A nonconstant binary function never returning to its first value after two changes along a shortest two-step path exists iff \(d=3,4\). Yet take a four-regular tree, one such crown per vertex, with indices its incident edges. Across an edge identify the two corresponding opposite pairs reversing \(O,I\), with no further adjacencies. Every such function on the resulting graph is constant.

## Why it works

**CHECKED.** A changed edge with \(O_i=0,I_j=1\) forces every remaining index \(k\notin\{i,j\}\) to have \(O_k=1,I_k=0\), since two changed edges cannot share an endpoint. Three remaining indices give a forbidden return. For \(d=3\) assign the unit binary triples to \(O_i\) and their complements to \(I_i\). For \(d=4\) use all odd triples and their complements. Each coordinate works. In the four-case the two remaining indices also force \(O_j=0,I_i=1\). Every antipodal pair differs and every vertex has a changed incident edge. The shared pair forces the next crown nonconstant and a second change at a shared vertex. The other endpoints are distinct and nonadjacent, giving a shortest forbidden path.

## Limits

**CHECKED.** Local agreement on a pair does not test paths crossing the seam. Adding edges that shorten those paths can void the argument. The later scale-recovery axioms were not checked as a characterization of physical space.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. The obstruction concerns local binary labels with a shortest-path constraint, absent from the Wilson weight.
