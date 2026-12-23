---
name: Parity switching of translated phase patches
does: Makes two positive lenses indistinguishable at finitely many sources for every frequency while separating a prescribed extra source.
use_when: Translated local changes acquire known phase characters in an oscillatory integral.
kind: counterexample
field: Inverse problems and diffraction
status: proved
checked: CHECKED subset separation, exact factor and leading power by hand.
source: https://hexagonmath.org/2612.05738v1 §§1–4, finite-source theorem
found: 2026-12-22
---

## Statement

PROVED. Let $\psi=\pi^{-1}\log|\cdot|*\kappa$ on $\mathbb R^2$ and let $F(w,y)$ be $w/(2\pi i)$ times the integral of $\exp(iw(|x-y|^2/2-\psi(x)))$ with the upper-half-plane Abel prescription. For any $k\ge1$ distinct points $y_j$ and $y_*$ outside that list, two smooth compact nonnegative densities of equal positive mass with identical exterior potentials can agree in $F$ at every $y_j$ for all $w>0$ and differ at $y_*$ by a nonzero multiple of $w^{k+2}+O(w^{k+3})$ at zero.

## Why it works

PROVED. Choose a center $c$ off every line joining a test point to the extra point. Use a smooth radial density equal to one in the unit disk and tapering to zero. Its interior potential cancels the quadratic phase. Take $v_j\perp y_j-c$ of lengths $4^{1-j}/16$. At the subset sums $a_E$ place translated copies of a nonnegative nonzero smooth bump $b$ on disjoint small disks in centered coordinates. Add $hb$ to the potential on even subsets in one lens and odd subsets in the other. Add half the Laplacian of the perturbation to the density, which preserves positivity for small $h$ and realizes the exact compact potential by integration by parts.

CHECKED. Each length exceeds the tail sum. For $q=y-c$ the difference, apart from the common phase and prefactor, is
$$\int e^{-iwq\cdot u}(e^{-iwhb(u)}-1)\,du\ \prod_j(1-e^{-iwq\cdot v_j}).$$
The integral starts at $-iwh\int b$. All $k$ factors have simple zeros at zero for $y_*$ and one vanishes identically for each listed source.

## Limits

ARGUED. This reduced construction uses $2^k$ patches. No uniform contrast in $k$. The paper's additional common markers and curvature corrections for geometry and inequivalence were not needed or audited here.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. Stress-test a finite set of character probes by switching disjoint configurations. Reject as a Wilson counterexample immediately if the switched laws leave the specified plaquette family.
