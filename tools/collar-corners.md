---
name: Recovering a finite core from a collar projection
does: Classify exterior-compatible maps between commuting projector replacements by corners of a single boundary algebra.
use_when: A finite defect changes a constrained spin patch but a full regular collar survives.
kind: algebraic
field: Higher Morita theory and lattice models
status: proved
checked: CHECKED by Codex by taking matrix entries and testing the joint versus separate seam conditions.
source: https://arxiv.org/pdf/2612.35998v1 Equation (2), Lemma 3.9, Proposition 4.4 and Corollary 4.5, pp. 5, 21–22, 27
found: 2026-12-26
---

## Statement

PROVED (finite patch part, stated in matrix language). Work over finite-dimensional complex Hilbert spaces. Let $V$ be the common range of the open annulus checks, $W$ that of the next collar, and $\Pi$ the orthogonal projection in $V\otimes W$ imposing the seam. Form
$$T=\{a\in\mathrm{End}(V):[a\otimes I_W,\Pi]=0\}.$$
Keep the annulus checks and allow a finite interior with $n$ states. Require all checks to be mutually commuting orthogonal projections and all new exterior checks to miss the changed support and inner spins. The remaining interior checks, including those crossing the inner cut, cut out $e(\mathbb C^n\otimes V)$ with $e$ a projection in $M_n(T)$. For another core $f$ of size $m$, maps intertwining the restricted extension projections after tensoring with $I_W$ are precisely
$$f M_{m\times n}(T)e.$$
If the open collar operations extend unchanged at larger cuts, these descriptions persist. Conversely a projection in $M_n(T)$ can be realized on a bounded patch if one may group the seam checks and the defining checks of both factors into a single term, with all farther checks disjoint from the core.

## Why it works

CHECKED. Multiply the missing checks on the constrained subspace. Commutation with $I_n\otimes\Pi$ holds entrywise. Extend a corner map by zero on the orthogonal complement and apply the same entrywise test. Conversely extend $e$ by zero off the constrained factor. The grouped term agrees with $\Pi$ on the constrained product and vanishes on its complement, giving commutation on both summands.

## Limits

CHECKED. Commuting with a product alone is insufficient for each factor. The flip of coordinates 2 and 3 preserves the product of diagonal projections with diagonals $(1,1,0)$ and $(1,0,1)$ while failing both individual tests. ARGUED. I have not checked the categorical identifications, coherence or stability of the open collar in general.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, failed for a direct Wilson substitution. The Haar gauge projector can select sectors, but the Wilson propagation weight is not a projection. Squaring a nonconstant plaquette factor already changes it. No estimate on spectrum inside a corner follows.
