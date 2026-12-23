---
name: Parity switching of identical phase patches
does: Construct distinct nonnegative densities with exactly equal nonlinear diffraction data on any finite pencil of lines.
use_when: The measurements are Fourier restrictions of a nonlinear local transform and disjoint identical edits are possible.
kind: counterexample
field: Inverse problems and gravitational lensing
status: proved
checked: Codex checked separation, nonlinear factorization, positivity and exclusion of extra band zeros.
source: https://hexagonmath.org/2612.05774v1 §5, finite concurrent lines theorem and product formula
found: 2026-12-22
---

## Statement

PROVED. For $\kappa\in C_c^\infty(\mathbb R^2)$ write $\psi(x)=\pi^{-1}\int\kappa(y)\log|x-y|\,dy$, $T(x)=|x|^2/2-\psi(x)$ and
$$F(w,s)=\frac{w}{2\pi i}\int e^{iw(T(x)-s\cdot x+|s|^2/2)}\,dx$$
with Abel regularization. Given finitely many distinct lines through zero, at least one, there are noncongruent nonnegative densities of equal mass and identical exterior $\psi$ with equal complex $F$ on every line for all $w>0$. For $1\le w\le2$, $|s|\le1$, equality holds exactly on their union.

## Why it works

Use a radial density 1 on the unit disk tapering smoothly to zero by radius $6/5$. Then $T$ is constant on the core. For unit normals $\nu_i$ take $v_i=3^{-i}\nu_i/8$ starting at 1 and centers $a_J=\sum_{i\in J}v_i$. The first differing vector dominates the tail by a factor greater than two. Put disjoint translates of one nonnegative smooth bump $\epsilon\chi$ into the delay at even subsets for one object and odd subsets for the other. Take $0\le\chi\le1$, nonzero radial, supported in radius $\rho<\min(1/100,3^{-n}/64)$, $\epsilon\le1/32$ positive with $\epsilon\|\Delta\chi\|_\infty\le1/2$. Common markers at $(1/2,0),(0,3/4)$ fix orientation. Density changes by $-\epsilon\Delta\chi/2$, preserving positivity, total mass and exterior potential.

CHECKED the compact response difference, up to a common nonzero factor, equals
$$\int e^{-iws\cdot u}(e^{iw\epsilon\chi(u)}-1)\,du\ \prod_i(1-e^{-iws\cdot v_i}).$$
Divide the integral by $iw\epsilon$ and integrate the exponential derivative along the amplitude segment. Its phase is bounded by $2(\rho+\epsilon)<1/4$, hence positive real part after averaging. No nonzero multiple of $2\pi$ is reached by the other phases in the band.

## Limits

The signs arise in the difference of the observations. Putting opposite bumps at each center would spoil the factorization. This needs a flat baseline and disjoint patches, with exponentially many centers. Does not handle arbitrary affine lines. I did not recheck the individual Abel limits or separate image multiplicity claims.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested as a probe for nonidentifiability. Try two positive coarse densities agreeing on finitely many source directions but differing on a winding observable. Reject the analogy unless both satisfy the actual Wilson consistency conditions. Equality for arbitrary positive densities would not refute a Wilson estimate.
- ARGUED — applies to limited-direction nonlinear tomography and finite-view uniqueness tests.
