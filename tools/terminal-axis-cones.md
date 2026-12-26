---
name: Finite exterior cones for orientation counts
does: Replace arbitrary graphs seen through terminal identifications by simple terminal graphs or reduced labeled trees.
use_when: A local replacement must satisfy a linear inequality for every attachment outside the patch.
kind: local-to-global
field: Tutte polynomial inequalities
status: proved
checked: CHECKED here, simultaneous deletion and contraction, the loop factors and the tree size bound.
source: https://arxiv.org/pdf/2612.39953 §4.1, Lemma 4.1, pp. 12–13
found: 2026-12-26
---

## Statement

**PROVED.** Let \(F\) be a finite connected bridgeless multigraph with \(n\ge2\) distinct labeled vertices. For each partition \(\pi\) of the labels identify each block, retaining loops and parallel edges. Write \(A=T(2,0)\) for the acyclic orientation count and \(D=T(0,2)\) for the count of orientations in which each edge lies on a directed cycle. A loop has two orientations in \(D\).
The vector \((A(F/\pi))_\pi\) lies in the nonnegative cone of the corresponding vectors of all simple graphs on those labels, disconnected allowed. The vector \((D(F/\pi))_\pi\) lies in the cone from trees carrying all labels, coincidences allowed, with unlabeled vertices of degree at least three. Both statements survive orbit averaging. For \(D\), labels already coincident remain identified in every quotient.

## Why it works

**PROVED.** For \(A\) expand an edge with a nonterminal endpoint by deletion and contraction in every coordinate. A bridge satisfies the same sum because deletion and contraction have equal counts there. A loop kills the term. No labels merge. Suppress parallel edges at the leaves. For \(D\) expand a nonbridge edge. In every quotient it remains on a cycle or becomes a loop, for which both children equal half the parent. Remove existing loops for a factor two. Stop at trees.

**CHECKED.** An unlabeled leaf forces a bridge after every identification. At an unlabeled degree-two vertex a totally cyclic orientation must enter and leave, so smoothing is bijective even if the resulting edge is a loop. If \(r\ge2\) vertices carry labels, the degree sum gives at most \(r-2\) unlabeled vertices. A single labeled vertex can stand alone. Thus both lists are finite.

## Limits

**ARGUED.** For a ratio of linear forms, test generators only if the denominator is strictly positive on them or handle its zero face separately. The two cones need not use the same coefficients. I did not verify the enumerated generator rows or the star certificates.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** Seek a small cone for boundary integrals after fixing the exterior, retaining both signs of the relevant comparison. First test a single link with freely varied staple strength. Its exponential weights span infinitely many directions, so an exact finite cone containing all of these functions cannot work without projecting to finitely many observables.
- **Merino–Welsh for multigraphs (2026-12-26), ARGUED.** Try parallel terminal arms and check whether both denominators stay positive before pursuing a lossless replacement.
