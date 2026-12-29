---
name: Continuing existence by a transverse analytic slice
does: Transport an existential analytic zero along a connected deformation without choosing a branch.
use_when: A countable family of defects persists on a real open set and remains stable under large changes on small sets.
kind: local-to-global
field: Periodic elliptic spectral theory
status: proved
checked: Codex checked countability, the properness argument and the escape example.
source: https://hexagonmath.org/2612.07584v1 §§5 and 6, transfer proposition, steps 1–5
found: 2026-12-28
---

## Statement

PROVED — The following is the abstract part of the transfer proof. Let $O$ be open nonempty in a real Banach space, $N\subset\mathbb C^d$ open. For countably many open domains in $O\times N$ let $\rho_j$ be continuous nonnegative functions whose zero fibers in $k$ are complex analytic there. Suppose each $A\in O$ admits some $j,k$ with $\rho_j(A,k)=0$. Then some fixed $j$, nonempty open $V\subset O$, relative polydisk $D$ in an affine coordinate plane with compact closure in $N$, and $c>0$ work for all $A\in V$. The fiber is defined on $\bar D$, hits $D$ and satisfies $\rho_j>c$ on its relative boundary.

Fix $A_0\in V$. Suppose a connected open complex parameter domain $W\subset\mathbb C^m$ carries a continuous defect on $W\times\bar D$, analytic zero set on $W\times D$, agreeing with the chosen family at parameters mapped into $V$ on a nonempty real open patch of $\mathbb R^m$. If the boundary values stay within $c/2$ of those at $A_0$, every parameter has a zero in $D$.

## Why it works

CITED — Take a regular point of each nonempty analytic fiber, possibly away from the original zero. Express it locally as a graph over some coordinates. Freeze those coordinates at nearby complex rationals, then select a rational disk in the transverse ones and a rational positive boundary margin. A zero-dimensional disk is allowed.

CHECKED — For each of these countably many choices domain inclusion and boundary margin are open conditions by compactness. Having a zero in the closure is relatively closed inside them. Baire yields interior for one such locally closed set. Along the deformation the boundary margin makes the projection proper on the zero set, even at branch points. CITED — Remmert's theorem gives an analytic image. A real open patch forces all its local defining functions to vanish by the identity theorem coordinate by coordinate, hence the image fills $W$.

## Limits

Without confinement $z=t$ in the open unit disk projects only to that disk. The paper gets stability of an isolated band and its derivatives by small-support resolvent estimates. In dimension at least two it replaces coefficients by the identity on thin neighborhoods of a dense connected network, where analytic rigidity becomes available. I did not verify all transversality cases.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Failed as direct gap transport. Failure of the small-pressure inequality is open and need not be a holomorphic zero condition. Even an analytic finite-volume level collision requires uniform boundary isolation. Try tracking a complex zero only if a cutoff-independent isolating contour is available.
