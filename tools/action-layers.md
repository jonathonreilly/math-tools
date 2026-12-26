---
name: Valuation layers fixed by algebra multiplication
does: Recover invariant filtration scales from a lattice action even when generic characters leave forms unnormalized.
use_when: Several blocks meet at a parameter wall and scaling the pairing moves every layer.
kind: algebraic
field: Integral representation theory
status: proved
checked: Codex checked the rank-one tensor tests and the images in the special fibre
source: https://hexagonmath.org/2612.08369v1 Definition 4.1 and Proposition 4.2, pp. 17–18
found: 2026-12-26
---

## Statement

PROVED. Over a discrete valuation ring $R$ with uniformizer $u$, suppose a finite free algebra $A$ is split integrally into summands $V_\lambda\otimes V_\lambda^\circ$ with zero cross products. Here $V^\circ$ denotes a second copy, and multiplication within each summand is $(x\otimes y)(z\otimes w)=\phi_\lambda(y,z)x\otimes w$ for symmetric bilinear forms nonsingular over the fraction field. Let $M$ be a direct sum of $m_\lambda$ copies of the corresponding columns, acting by $(x\otimes y)z=\phi_\lambda(y,z)x$. Write $J^i V$ for the image in $V/uV$ of $\{v:\phi(V,v)\subset u^iR\}$. Then the image of $\{v:Av\subset u^iM\}$ in $M/uM$ is $\bigoplus_\lambda (J^i V_\lambda)^{m_\lambda}$. The image of $\{X:AXA\subset u^i A\}$ in $A/uA$ is
$\bigoplus_\lambda\sum_{b+c=i}J^b V_\lambda\otimes(J^c V_\lambda)^\circ$, all indices nonnegative.

## Why it works

CHECKED. Test action by elementary tensors with a basis vector for the free output factor. This reads every pairing. On both sides the scalar tested is the product pairing extended linearly, hence its Smith exponents are pairwise sums. In the residue space a coordinate survives exactly when its exponent is at least the requested depth. This is equivalent to membership in one of the displayed tensor terms.

## Limits

These are images in a fixed special fibre. Reducing each sublattice in isolation loses the filtration. A generic direct sum is insufficient if the integral splitting fails. The paper's type B applications require additional comparison inputs that I did not check.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen for the physical gap. Orders in a formal parameter do not bound transfer eigenvalues uniformly along a continuum trajectory.
