---
name: Corner saturation of the divergence inf-sup constant
does: Compute an exact stability constant from the opening of a regular polygon.
use_when: Rotational symmetry splits a conformal moment matrix into residue classes.
kind: bound
field: Partial differential equations
status: proved
checked: Dec 3 scan reports a Lean analytic core without kernel replay
source: [arXiv 2612.03840](https://arxiv.org/abs/2612.03840) Thm 1.1 and §§2–6, [2026-12-03 L19–23](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-03-luna.md#L19-L23)
found: 2026-12-03
---

## Statement

On a regular convex $N$-gon $\Omega$, $N\ge3$, set $\omega=\pi(1-2/N)$. The infimum over nonzero real mean-zero $q\in L^2$ of the supremum over nonzero $u\in H^1_0(\Omega)^2$ of $\int q\,\mathrm{div}\,u/(\|q\|_2\|\nabla u\|_2)$ equals $\sqrt{(1-\sin\omega/\omega)/2}$ and is unattained.

## Why it works

Pull the holomorphic Friedrichs quotient $|\int f^2|/\int|f|^2$ for mean-zero $f$ to the disk with derivative $(1-z^N)^{-2/N}$. Rotation and weighted Schur bounds give the corner upper bound for that quotient. Concentration at a vertex saturates it.

## Limits

A rectangle with unequal sides can have a discrete mode below the corner threshold.

## Tried on

- Yang–Mills mass gap (2026-12-03): Untested. The scan saw a potential finite certificate pattern. A gauge analogue needs both a moment representation and a uniform tail bound.
