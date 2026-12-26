---
name: Opposite incidence conditions on two marked planes
does: Choose two symplectic markings that separately exclude an integral sign symmetry and a common invariant plane.
use_when: A rank-five quadratic system contains a fixed nonsingular plane and a second plane possibly singular after reduction.
kind: rigidity
field: Finite geometry and arithmetic geometry
status: proved
checked: CHECKED by Codex by explicit rank constructions, the involution splitting and the symplectic block matrices. Strong approximation and specialization not checked.
source: Height argument, finite-field incidence https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quaternionic-Division-Points-on-Curves-in-the-Siegel-Threefold-September-24-2026/build/sections/04-height.tex#L24-L110 | Two markings, finite-field positions https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/04-incidences.tex#L10-L144 | Stabilizer lemma https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/04-incidences.tex#L382-L429 | Frobenius obstruction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/07-nonidentities.tex#L163-L281
found: 2026-12-26
---

## Statement

PROVED. Let \(V\) be the split five-dimensional quadratic representation of \(\operatorname{Sp}_4(k)=\operatorname{Spin}_5(k)\) over an odd finite field. For any nondegenerate two-plane \(A\) and **any** two-plane \(T\) there are, for sufficiently large field size with absolute threshold, \(g_\pm\in\operatorname{Sp}_4(k)\) such that both \(A+g_\pm T\) have dimension four. The minus sum has radical dimension one, the plus sum has zero radical. The minus construction alone works for every odd size.

Two separate uses, at distinct odd primes if independent level choices are available, are as follows.

* In a unimodular quadratic lattice of rank five over \(\mathbb Z_\ell\), two saturated planes with independent reductions giving the minus incidence cannot both be negated by an integral orthogonal involution with four-dimensional negative eigenspace.
* In the model of trace-zero self-adjoint endomorphisms of a symplectic four-space with trace pairing, no four-space with the plus incidence preserves one common two-dimensional subspace.

## Why it works

Write \(A^\perp=\langle e,f\rangle\perp\langle c\rangle\) with a hyperbolic pair and \(Q(c)=d\ne0\). The plane spanned by \(e+v,c+w\), \(v,w\in A\), gives sum \(e^\perp\). For ranks zero and one take \(v=0,Q(w)=\beta-d\) for desired diagonal \((0,\beta)\). For rank two write the target as \((\alpha,d)\) and take \(w=0,Q(v)=\alpha\). Nonsingular binary forms represent all nonzero values over a finite field. Use CITED Witt extension and correct determinant by a reflection perpendicular to the target. Correct spinor norm by scaling a hyperbolic pair by \(z,z^{-1}\) in the plane stabilizer. For a degenerate plane start the pair with a radical vector and choose its mate perpendicular to a second basis vector. The scaling has spinor norm \(z\) modulo squares.

For the plus condition over the algebraic closure, choose a nonsingular four-space containing \(A\). In orthonormal coordinates a diagonal graph from the other plane into \(A\) has Gram diagonal \(1+a^2,1+b^2\), giving every rank. Extend and lift geometrically. The required Gram determinant is therefore nonzero somewhere on the dense symplectic big cell. Clear torus denominators and include a factor of each torus variable. This is a nonzero polynomial of bounded degree, hence attains a nonzero value over every sufficiently large field.

For the first exclusion the integral projectors \((1\pm g)/2\) split the unimodular lattice orthogonally. Each summand reduces nondegenerately. The two independent plane reductions would exhaust the negative summand. For the second exclusion a symplectic invariant plane leaves only block scalars of trace zero. For an invariant Lagrangian the stabilizing operators have blocks \((D,J;0,D^t)\), \(\mathrm{tr}D=0,\ J^t=-J\). Their four-space has pairing \(2\mathrm{tr}(DD')\), losing the entire skew line.

## Limits

Saturate each plane separately. A pair of small vectors spanning over characteristic zero can lose rank on reduction. The minus condition excludes one sign only. The plus sign of the Frobenius comparison in the paper is excluded separately by the odd prime valuation of its multiplier. Realizing both levels on one connected cover needs an independent monodromy argument.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Continuous gauge orbits offer no two independent integral level markings of this kind. The rank-five argument also uses the symplectic four-space specifically.
- Unlikely intersections for larger Siegel varieties (2026-12-26, ARGUED, untested). Compute the maximal common stabilizer's radical before using a second level to exclude bad specialization.
