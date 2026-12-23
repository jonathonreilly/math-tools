---
name: Min-cut normalization inside free holes
does: Charge a loss of spanning area to interfaces of holes and their intersection with one fixed surface.
use_when: A random defect makes every face of some cells free and a minimizing surface could wander inside them.
kind: bound
field: Geometric probability
status: proved
checked: none
source: [arXiv 2611.38488](https://arxiv.org/abs/2611.38488) §5.2 Lemmas 5.2–5.3, [2026-12-01 L23–27](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-01-luna.md#L23-L27)
found: 2026-12-01
---

## Statement

In a finite cubical 3-box fix an integral 2-chain $X$ with boundary $C$. Make exterior faces and all faces incident to cubes in $H$ free, and optionally other faces $S$ free. Minimize paid support size over integral fillings of $C$. One minimizer agrees with $X$ on every face between two cubes in $H$, simultaneously for every partition of $H$. If $m$ disjoint closed dual paths in the interior each intersect $X$ algebraically once, the minimum is at least $m-|S|-|\partial_{\rm int}H|-|\mathrm{supp}(X)\cap I_H|$, counting interior faces between $H$ and its complement, and $I_H$ between two holes.

## Why it works

Every minimizer is $X+\partial k$ by acyclicity. Zero the cube coefficients of $k$ in $H$ for free. Each linking path must still hit a distinct support face.

## Limits

The cut charge can exceed the area. Controlling it probabilistically requires the separate regularization and Peierls bounds of §§3–5. Nontrivial second homology can invalidate the change of filling.

## Tried on

- Yang–Mills mass gap (2026-12-01): Open. Test wall costs uniformly over frozen defects. The 3D slit construction does not supply analogous 4D nonabelian Mayer constants.
