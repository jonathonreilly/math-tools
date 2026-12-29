---
name: Sign-free counting by a fan of noncrossing intervals
does: Compute the sphere count of a laminar complex from shorter intervals, with a cubic arithmetic implementation.
use_when: A signed recursion comes from compatible subchains of a cyclic permutation, and splitting at fan endpoints makes the links into joins.
kind: counting
field: Algebraic combinatorics and scattering amplitudes
status: proved
checked: CHECKED by Codex by hand for the fan intersections, last-cut acceleration and sign. No full check of the swap law.
source: https://doi.org/10.5281/zenodo.25656865 §§6.1–6.6, pp. 16–26, Thms 3, 5 and Remark 6.8
found: 2026-12-26
---

## Statement

PROVED. Visit n≥3 distinct vertices of a strictly convex polygon once each in any order \(q_0,\ldots,q_{n-1}\), then set \(q_n=q_0\). Let w count cyclic descents of their counterclockwise ranks. For each proper time interval \([a,b]\subseteq[0,n]\) of length at least two test
\[
 F:\ q_b\in(q_a,q_{a+1}),\qquad R:\ q_a\in(q_{b-1},q_b),
\]
using open counterclockwise arcs. Unit intervals pass neither. Mark intervals passing both. Form the simplicial complex of sets of marked intervals with no strictly interleaving endpoints. Shared endpoints are allowed. It is a wedge of \(\beta(0,n)\) spheres of dimension \(w-2\), interpreting the empty-face-only complex as one sphere of dimension −1. The count equals the positroid Catalan number of the bounded affine lift sending each rank to the next visited rank lifted forward by 1 through n−1. In the paper’s bracket convention the stripped half-collinear single-minus coefficient is \((-1)^{n-1+w}\beta(0,n)\).

## Why it works

CHECKED implementation of Remark 6.8. Process intervals by increasing length. Set β=1 for lengths one and two. For longer proper intervals passing exactly one test set β=0. For every other longer interval, including the full one, use
\[
 \beta(a,b)=\bar\beta(a+1,b)+
 \sum_{a<c<b,\ [a,c]\ {\rm marked}}\beta(a,c)\bar\beta(c,b),
\]
where \(\bar\beta\) is zero on proper intervals passing either test and β otherwise. The paper sums over every nonempty subset of eligible cuts, multiplying barred counts of the consecutive pieces from a+1 to b. Group by **last** cut c. All earlier subsets, including the empty one, contribute exactly \(\beta(a,c)\) because \([a,c]\) is marked. Length two contributes one as required. Thus \(O(n^3)\) arithmetic operations and \(O(n^2)\) storage suffice, ignoring integer bit length.

PROVED mechanism. Intervals starting at a form a simplex. Their star union is contractible when present. In the remaining complex a face compatible with all chosen cuts cannot straddle any cut, so each intersection is a join of the segment complexes including their own endpoints. A marked whole segment makes a cone. Otherwise the winding-number induction gives sphere dimension dropping by one per cut in noncontractible intersections. Successively attaching along these lower-dimensional wedges adds ranks, eliminating signs. The paper compares the reduced Euler characteristic with the Catalan number by adjacent swaps and deletion of a neighboring first step. CHECKED sign since \((-1)^{w-2}=(-1)^w\).

## Limits

CITED the Galashin–Lam rules used in the identification. I did not audit all swaps, homotopy base conventions or the separate amplitude recursion. Crossing here is in time order. Geometric crossing in the polygon is different. No positivity claim for arbitrary signed Feynman diagrams follows. The gravity extension in §7 is numerical only.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, speculative. Test whether a signed expansion of a Wilson boundary strip admits the same split into noncrossing subchains. A single surviving coupling between interiors on opposite sides of a fixed cut, or opposite signs for equal winding after reduction, defeats this version. Convex split-signature kinematics supply no such factorization for a four-dimensional torus.
