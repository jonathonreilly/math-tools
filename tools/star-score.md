---
name: Gaussian star conditioning with a directional derivative budget
does: Move a pair of conditional predictions to a common field with an explicit gradient cost.
use_when: A plaquette splits into two unit paths through opposite stars.
kind: bound
field: Mathematical physics
status: proved
checked: Scan author checked the 48 factor, lifted geometry and Hessian at zero
source: 2612.32699 [Genovese, Mikulincer and Piana, Theorem 1.2 and (4.4)–(4.5)](https://arxiv.org/pdf/2612.32699#page=22) 2612.32699 [Theorem 1.2](https://arxiv.org/pdf/2612.32699#page=5) [2026-12-22 L275–310](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L275-L310) [2026-12-22 L415–418](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L415-L418)
found: 2026-12-22
---

## Statement

On a bipartite four-dimensional SU(2) Wilson torus of even periods at least six, possibly pinned outside a box, orient links even to odd. Write $w_p,w'_p$ for the two unit quaternion paths between even corners. Augment with independent standard four-Gaussian reference fields tilted jointly by $\exp(\sqrt\beta\sum_p g_p\cdot(w_p+w'_p))$, $\beta>0$. For a bounded vector $f$ of the original link variables, $\hat f=E[f|g,O]$ given exterior $O$, and field marginal $\nu$, $E_\nu\|\nabla\hat f\|_{\rm HS}^2\le48\beta E\operatorname{Var}(f|g,O)$, summing output variances.

## Why it works

Gaussian integration gives the Wilson weight times a constant. Given fields, odd stars are independent. The derivative is covariance with the score. Each star touches 24 plaquettes and each face uses two stars, giving directional variance at most $48\beta$ per unit input. Separated readings touching no common star become conditionally independent.

## Limits

The auxiliary marginal still interacts. Without pins its negative log Hessian at zero is $(1-\beta/2)I$ by Haar covariance, defeating uniform positive curvature at $\beta\ge2$. Odd periods need an injective lift of the parent and its plaquette collar.

## Tried on

- Yang–Mills mass gap (2026-12-22): Worked as a reduction. Leave a cell between [guard separators](guard-loss.md). Each forecast's summed scaled gradient energy is at most $48V$. Later proper boxes admit the lift. This does not pay the first four margins or control the low auxiliary spectrum.
