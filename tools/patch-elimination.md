---
name: Local algebraic exclusion of near-coincident intensity profiles
does: Bound the probability that two solutions at different energies have nearly identical squared amplitudes regardless of boundary data.
use_when: A coarea determinant is small and the candidate eigenfunctions need not be bounded or normalized globally.
kind: concentration
field: Random Schrödinger operators
status: proved
checked: Codex verified the scale gap, the constraint count and denominator perturbation by hand
source: https://hexagonmath.org/2612.05875v1 §2.2, local equation test, and §2.5 for use with a third site
found: 2026-12-22
---

## Statement

PROVED (bulk case). On $\mathbb Z^d$, $d\ge2$, use nearest-neighbor adjacency plus independent identically distributed real diagonal entries $v_z$ of bounded density $\rho$ with $\sup_u(1+|u|)^N\rho(u)<\infty$ for all $N$. For two fixed energies in a fixed compact interval, $0<h=|E-E'|\le1$, and any $B>0$ there are a fixed sup-norm radius $m$, $\xi>0,C_B<\infty$ such that for $0<t<1$ the following implies a local event of probability $\le C_Bt^B$.

Two real solutions $U,V$ of the respective equations in that ball, with arbitrary outside values and at most two designated sites exempt from both equations, have $\max(|U_x|,|V_x|)\ge1$ at the center and $|U_z^2-V_z^2|\le ht$ at nonexempt sites other than the center. Up to three specified potentials can be left out of the event if they are bounded by $t^{-\xi}$.

## Why it works

PROVED. Follow a large coordinate forward in a cone avoiding exceptional equations. At a site one step ahead, the equation forces some forward value at least a factor $c t^\xi$ of the current one on the truncated event. This supplies arbitrarily many disjoint fixed patches by taking $m$ large then $\xi$ small. Discard patches containing omissions, the center or exceptions.

CHECKED. On an $n$-site patch with a large center, choose $a$ among $n+1$ successive powers of eight times a small $a_0$ so no amplitude of $U$ lies in $[t^{8a},t^a)$. Keep large sites. A small neighbor gives a near-zero sum of its large neighbors. Otherwise $V=\pm U+O(ht^{1-a})$ locally, and subtracting the signed equations gives a constraint on opposite signs and $(\pm h/2)U_z$. No sign change contradicts $|U_z|\ge t^a$. Choose a radius with two-layer growth less than $1/(2\cdot9^d)$ of the inner count by polynomial volume growth. Greedy separation beyond four gives at least the inner count divided by $9^d$ disjoint rows. Correct one unit entry per row by $O(t^{7a})$. The free dimension is now below the number of interior large potentials. Express each as energy minus the neighboring sum divided by its amplitude. The original equation bounds that ratio by $O(1+t^{-\xi})$, so the correction costs $O(t^{4a})$ even for huge amplitudes.

Clearing denominators on monomials forces a bounded-degree polynomial relation by dimension counting. Normalize a largest coefficient to one. Polynomial sublevel bounds give a positive power per patch, amplified by independence and a finite union over choices.

## Limits

Constants and radii depend badly on $B$. I did not check every singular coarea stratum. Matrix-valued equations have extra directions invisible to scalar intensities.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Untested. Look for two slow modes with matching local invariant intensities. First test whether independent rotations at neighboring sites leave a continuum of possibilities after quotienting gauge. Without an overdetermined system and conditional small-ball estimates, the scalar proof stops.
