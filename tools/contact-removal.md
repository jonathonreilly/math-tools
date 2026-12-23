---
name: Removal of contact terms by local gradients
does: Upgrades equality on separated supports to equality of all bounded field moments under a differential constraint.
use_when: Two multilinear forms coincide away from collisions and each annihilates gradients in every slot.
kind: rigidity
field: Distribution theory and constructive field theory
status: proved
checked: Codex checked the induction on the number of slots, multiplier argument and gradient test by hand.
source: https://hexagonmath.org/pdf/2611.00321v2 §12.11, Lemmas 12.32–33, Theorem 12.34 and Proposition 12.36, pp. 88–91.
found: 2026-12-22
---

## Statement

**PROVED** On an open $U\subset\mathbb R^3$ let $D$ be a complex multilinear form on $n\ge1$ copies of $L^2(U;\mathbb C^3)$ bounded by $C\prod_i\|f_i\|_2$. Suppose it vanishes on smooth compactly supported tuples with pairwise disjoint supports, and whenever any one entry is $\nabla u$, $u\in C_c^\infty(U)$, with the others arbitrary. Then $D=0$. Apply to the difference of two moments after Hodge dualizing a closed two-form in three dimensions.

## Why it works

**CHECKED** For two entries represent the form by a bounded operator using the bilinear pairing. Disjoint-support vanishing makes both it and its adjoint local, so it commutes with multiplication by set indicators. Applying it to constant basis vectors on an exhaustion gives a matrix multiplier. Gradients of cut-off coordinate functions span the fibre on every ball, killing that multiplier.

Induct for all open sets at once. Fix some slots supported on a compact $K$, leaving at least one free on $U\setminus K$. To verify disjoint-support vanishing for this smaller form, fix one of the disjoint smooth free tests with support $T$. Apply induction to all other slots on $U\setminus T$, where disjoint-support vanishing now follows directly from the original hypothesis. Thus induction also applies to the free form on $U\setminus K$. Splitting remaining slots into parts on and off $K$ gives zero whenever one entry is confined to $K$ and one vanishes there. Approximate measurable sets from within and apply the bilinear argument to any two slots. The one-slot case is density.

## Limits

**CHECKED** The bound must be on the product of $L^2$ norms. Distributional derivatives at the diagonal can survive weaker bounds. Without gradients even the $L^2$ pairing is a counterexample.

## Tried on

- **ARGUED · Yang–Mills reconstruction (2026-12-22), failed for a direct curvature application.** A nonabelian curvature obeys covariant closure. Gauge-invariant energy density is scalar and its moments need not be $L^2$ bounded. Test the two-point contact ambiguity first.
