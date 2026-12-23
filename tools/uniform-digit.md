---
name: Uniform digits for almost diagonal powers
does: Makes a finite prescribed set of multiples act nearly as the identity on earlier coordinates without changing the original measure cocycle.
use_when: One needs near returns in a nonsingular system at arithmetic times and must preserve its associated flow.
kind: construction
field: Ergodic theory and operator algebras
status: proved
checked: Codex checked the carry probability, both marginal bounds and the invariant-algebra reduction. The subsequent spectral choice is cited.
source: https://hexagonmath.org/pdf/2612.01030v3 §6.2, Lemmas 6.2–6.3, pp. 22–24
found: 2026-12-22
---

## Statement

PROVED. Let $\eta$ be a nonatomic probability on binary sequences quasi-invariant for equality outside finitely many coordinates. After binary digit $j$ insert an independent uniform digit of base $B_j$. Once $H_j=2^j\prod_{i<j} B_i$ is known choose any finite nonempty $A_j\subset H_j\mathbb N_{>0}$. Take $B_j\ge\max(2,j^2\max_{n\in A_j} n/H_j)$. Let $\nu$ be the product with the new uniform digits and $\rho$ add one with carries, least significant digit first, ignoring the null exceptional orbits.

For each $n\in A_j$ there is a set of mass $1-n/(H_jB_j)\ge1-j^{-2}$ on which $\rho^n$ preserves measure onto its image and changes only digit $U_j$. The restriction of its graph measure to that set has both marginals dominated by $\nu$ and converges weakly to the diagonal probability uniformly in $n\in A_j$. The associated flow of the tail relation is unchanged.

## Why it works

CHECKED. Put $q=n/H_j$. Use $U_j<B_j-q$. Exactly $q$ digit values are lost. On the rest, addition shifts a uniform digit by $q$ with no carry, proving both marginal bounds. Every fixed cylinder function on pairs eventually sees exactly a diagonal pair there. Approximate continuous functions on the compact product uniformly. For the flow, the orbit relation off the null set is the product of the binary and uniform tail relations. The logarithm of the Radon–Nikodym derivative depends only on the binary part. In the extension with a real coordinate translated by this logarithm, invariant functions are independent of the uniform digits by tail triviality. This identifies the invariant algebras and intertwines real translations.

## Limits

Times must be chosen among multiples of the current place value before choosing the next base. The result is weak diagonal approximation, with possible loss on the carry set. It does not imply total variation convergence on the space of pairs. Ergodicity of a product with a further rotation requires a separate spectral argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use identified. Introducing independent digits supplies no coupling to physical excitations.
- Relative invariant subspace problem (2026-12-22) — PROVED use in the paper for transporting a weighted shift obstruction across factor types.
