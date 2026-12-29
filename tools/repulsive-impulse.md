---
name: Affine certificates for repulsive impulses
does: Exclude a terminal velocity region for arbitrarily many momentum-preserving events by a single drift inequality.
use_when: An unbounded number of particles can split and exchange momentum but all separated impulses point outward.
kind: bound
field: Classical mechanics
status: proved
checked: CHECKED the smooth argument and the singular sign under mollification by hand.
source: https://doi.org/10.5281/zenodo.25651343 supplement S1, pp. 7–9, Theorem 3
found: 2026-12-26
---

## Statement

PROVED, smooth form. In an open domain let finitely many positive masses move under a field \(g(x)\) plus integrable pair forces, equal and opposite along the joining segment, repulsive and applied only when the whole segment lies inside. Allow finitely many such impulses, and local splits or mergers conserving mass and momentum at each point. Between events velocities are absolutely continuous. Suppose \(\psi,\xi\) are a scalar and vector field of class \(C^1\), and for every \(x,v\) and fixed \(\lambda>0\),
\[
 v^T D\xi\,v+(\lambda\xi+\nabla\psi)\cdot v+\lambda\psi+\xi\cdot g\le0 .
\]
Then \(e^{\lambda t}\sum_i m_i(\psi(x_i)+\xi(x_i)\cdot v_i)\) cannot increase. Initial nonpositivity precludes a later state where every summand is positive.

## Why it works

CHECKED. Take \(v=ta\) and send \(t\) to infinity. The quadratic term gives \(a^T D\xi\,a\le0\). Integration along a visible segment gives \((\xi_i-\xi_j)\cdot(x_i-x_j)\le0\), controlling both forces and jumps. At a common position the sum is linear in conserved quantities. In the source's piecewise version continuity of \(\psi\) and jump \(-\kappa n\) in \(\xi\), \(\kappa\ge0\), supply the favorable measure \(-\kappa(n\cdot v)^2\,dS\). Smooth away from the excluded ball after a Kepler dilation.

## Limits

A pull reverses the sign. A speed cap invalidates the large-velocity argument. The relativistic supplement uses a different certificate. I did not check the optimized piecewise functions or the claimed sharp speed computationally.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No clear use. Testing an analogous additive functional against one signed interaction already loses repulsiveness.
