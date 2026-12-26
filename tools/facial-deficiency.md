---
name: An exact Tutte defect budget for short faces
does: Replace a failed cycle extension by a bounded list of edge and cut defects in a factor-critical decomposition.
use_when: A square or pentagon in a cubic graph should be one component of a spanning 2-factor.
kind: counting
field: Graph theory
status: proved
checked: CHECKED the maximal obstruction argument, cyclic cut lower bound and parity count.
source: https://arxiv.org/pdf/2612.40370v1 Lemma 5 and equation (4), pp. 4–5
found: 2026-12-26
---

## Statement

**PROVED.** Let $H$ be simple, triangle-free, plane, cubic and cyclically 4-edge-connected (connected, no cut of size below four with a cycle on each side). Let $Y$ be a facial cycle of length $m=4$ or $5$, with distinct outside neighbors $x_1,\ldots,x_m$. If no 2-factor has $Y$ as a component, there is $P\subset V(H)\setminus V(Y)$ containing all $x_i$ such that $(H-E(Y))-P$ has exactly $|P|+2$ components, each factor-critical (deleting any one vertex leaves a perfect matching). If $D$ runs through its nonsingletons and $d(D)$ counts original edges out, then
\[
 |E(H[P])|+\sum_D(d(D)-3)/2=m-3 .
\]

## Why it works

**CHECKED.** A complementary perfect matching must use all $m$ spokes. Remove the face vertices and their neighbors. In what remains maximize odd component count minus deleted-set size, breaking ties by largest deleted set. **CITED** Tutte's theorem and even order give deficiency at least two. Removing one vertex from an even component would preserve or increase deficiency. For an odd component failing factor-criticality, delete the offending vertex and a Tutte witness in the remaining even graph, with the same consequence. Both violate maximality.

Add the neighbors to the deleted set to obtain $P$. The face vertices are now singletons. A nonsingleton factor-critical component has minimum internal degree at least two, so it contains a cycle. Its complement contains $Y$ in the original graph. Thus its odd cut has size at least five. With $q$ components and $e$ internal edges of $P$, count outgoing stubs to get $3(q-|P|)=2m-2e-\sum_D(d(D)-3)\le10$. The left difference $q-|P|$ is even and at least two, hence exactly two.

## Limits

At six vertices the count permits deficiency four. Repeated neighbors invalidate the forced matching reduction. I did not check the full planar case analysis or extremal example.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. General spin networks have neither the cubic complementary matching nor planar faces of the required type.
- **ARGUED — Barnette's conjecture (2026-12-26).** This can constrain local surgeries on a 2-factor. A realizable face is itself an extra cycle. A separate merging argument is indispensable.
