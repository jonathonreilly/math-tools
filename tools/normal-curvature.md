---
name: Normal derivative correction to spherical log concavity
does: Determine whether positive curvature permits a fixed-pole log-concave killed heat kernel.
use_when: An ambient Hessian estimate is available but the surface normal contribution is missing.
kind: comparison
field: Geometric analysis
status: proved
checked: Scan author checked explicit link curvature
source: 2612.33009 [Tang and Wang, Theorems 1.1 and 1.3, (1.12)](https://arxiv.org/pdf/2612.33009#page=3) [2026-12-22 L317–322](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L317-L322)
found: 2026-12-22
---

## Statement

For a convex spherical domain on the unit sphere the Dirichlet heat kernel from a fixed interior pole is spatially log-concave at all positive times iff the domain lies in the pole's radius-$\pi/2$ ball. For all poles the criterion is diameter at most $\pi/2$. For a smooth extension $F$, $\nabla^2_{S}F=(D^2F)_{\rm tan}-(\partial_nF)g$ with outward unit normal and spherical metric $g$.

## Why it works

Extend to a degenerate equation on the ball. Bound the ambient part there and compare the derivative equation with a heat kernel in two more dimensions to control the normal term.

## Limits

The killed kernel hypothesis matters. A cap restriction requires an exit and return estimate or an invariant domain.

## Tried on

- Yang–Mills mass gap (2026-12-22): Failed for the full single-link law. Its log Hessian is $-\beta\langle J,u\rangle g$, reversing sign on the back hemisphere. At zero staple it is Haar.
