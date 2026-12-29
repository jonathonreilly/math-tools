---
name: Rerouting optimal paths through many interchangeable links
does: Pass from a binary passage count to nearly minimal positive edge costs using conditional redundancy.
use_when: A minimizing path meets only a tight number of costly cuts but has many choices at each cut.
kind: comparison
field: First-passage percolation
status: proved
checked: CHECKED the conditional selection and a bottleneck counterexample (assistant)
source: https://hexagonmath.org/pdf/2612.07450v1 §5, Lemma 8 and Corollary 9, pp. 12–14
found: 2026-12-26
---

## Statement

PROVED as the reduction in Lemma 8. On finite graphs with source and target (contract each to a vertex) expose which edges have cost zero. Other costs are at least $I\ge0$. For fixed $\epsilon>0$ let the remaining edges independently have cost $\le I+\epsilon$ with conditional probability at least $q>0$. Choose from the exposed graph a shortest path in the quotient by zero-cost components, of length $J$. Assume there are at least $K$ parallel original links for each successive pair. For the true minimum cost $T$,
$$P(T>(I+\epsilon)J\mid\text{exposure})\le J(1-q)^K,\qquad T\ge IJ.$$
For a sequence, tight $J$ and divergence in probability of the minimum multiplicity on the chosen path (empty minimum infinite) imply $T-IJ\to0$ in probability if the hypotheses hold for each fixed $\epsilon>0$ with uniform $q_\epsilon>0$.

## Why it works

CHECKED. Pick any good edge per pair and connect its endpoints to the next inside a zero component. Union bound over pairs after conditioning. First bound $J$, then choose $\epsilon$ small and $K$ large. PROVED on the lattice by showing that a small intermediate cluster or a long succession of annuli lacking another link forces rare six-arm or boundary three-arm events.

## Limits

A single bridge of nonconcentrated positive cost defeats convergence. Independent choices require exposure without seeing the remaining weights. The paper's square-lattice time constant also uses disputed loop convergence. I did not check the planar rarity bounds or the CLT.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No direct use seen. Signed representation weights need not furnish conditionally independent alternatives. A shared holonomy that fixes all links at once kills the exponential improvement. Untested.
