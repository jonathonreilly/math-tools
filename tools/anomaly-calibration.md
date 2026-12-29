---
name: Calibrating a residual face contribution with the one-chord integral
does: Turn a surviving family of collision faces into an exact multiplicative correction by measuring its variation on a single diagram.
use_when: Cancelling the principal faces leaves a fixed insertion times a scalar tangent integral in every degree.
kind: construction
field: Configuration integrals and perturbative field theory
status: proved
checked: CHECKED by Codex degree by degree, including the sign, quadratic cross term and normalization test
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/configuration-space-knot-integrals.html §5, QM 1.33–39 and https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/configuration-space-integrals-knots.html §5, QL 4.13–14. Boundary caveat in https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bv-bfv-gluing.html CD 8.7
found: 2026-12-28
---

## Statement

PROVED in QM 1.39 and QL 4.13–14 with CITED face identities. For a smooth isotopy of embedded oriented circles \(K_u\subset\mathbb R^3\), take the configuration integral series \(Z(u)\) in the completed real algebra of Jacobi diagrams on a circle, before imposing the one-term relation. Let \(W(u)\) be the integral for a single chord, with the same area-form normalization, and \(\alpha\) the fixed series of connected component collapses on an oriented tangent line in the normalization of QM 2.58. Then
\[
 Z(1)=\exp\!\left(\tfrac12[W(1)-W(0)]\alpha\right)Z(0).
\]
In particular \(e^{-W\alpha/2}Z\) is invariant.

CHECKED transferable criterion. Use any unital commutative algebra \(\prod_{n\ge0}A_n\) over the reals with finite-dimensional pieces and multiplication adding degrees. Let \(Z_n,W\) be continuously differentiable on an interval, \(W\) real valued, \(\alpha_0=0\), \(\alpha_n\in A_n\) fixed. It is sufficient to verify
\[
 W'=-2h,\qquad Z_n'=-h\sum_{j=1}^n \alpha_j Z_{n-j}
\]
for the same continuous scalar \(h\), including \(Z_0'=0\). There is no division by \(h\) or \(Z_0\).

## Why it works

In the paper, differentiating moves the integral onto collision faces. Group three resolutions of a pair of trivalent vertices with their signs (IHX). Group the two orders of adjacent legs with the associated trivalent collision (STU). The higher faces vanish apart from whole components. A collapsed component then sees only the tangent line. Cutting out each consecutive block of its legs leaves exactly the complementary diagram. Its contribution factors as the line integral, a common tangent variation and the complementary integral. The single chord measures that variation twice, fixing both sign and scale. This factorization with the correct multiplicities is the substantial input.

CHECKED. Modulo degrees above \(n\), the exponential terminates after \(n\) powers. The product rule makes the derivative of \(e^{-W\alpha/2}Z\) zero in every quotient. An inexpensive check at degree two, with \(c=(W(1)-W(0))/2\), is
\[
 \Delta Z_2=c\alpha_1 Z_1(0)+(c\alpha_2+c^2\alpha_1^2/2)Z_0(0).
\]
Missing the last term signals that two independent components have been counted incorrectly.

## Limits

The paper's anomaly is twice the normalization used by Poirier and Lescop. There is no assertion here that its higher terms vanish. The calculation controls relative variation along a path. It leaves the initial absolute constant free. I did not recheck every face orientation, convergence of differentiated integrals or the thin-braid comparison. Noncommuting insertions generally require an ordered evolution.

CITED caution from a different paper. In the unrestricted BV–BFV change-of-data relation on a polarized manifold with nonempty boundary of dimension \(n>0\), a finite component set and shifts all one, if \(\varphi\sim\psi\), then \(\varphi\sim w\psi\) for any \(w\in1+\hbar\mathbb C[[\hbar]]\). The [formal lemma](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/FieldTheoryResults/BVBFV/ConstantFactor.lean#L31) appends a scalar path to the original change. I inspected the hypotheses and concatenation, without replaying its path construction. CD 8.7 restricts the operators for BF to ones raising excess. Do not extend this warning to that smaller relation or to [closed manifolds](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/FieldTheoryResults/BVBFV/Conjugation/Sanity.lean#L1032).

## Tried on

- Yang–Mills (2026-12-28), CHECKED as a normalization test. If gluing determines \(Z_L\) only up to a positive factor \(c_L\), the pressure error is \(16\log c_D-\log c_{2D}\). A bulk term \(aL^4\) in \(\log c_L\) cancels. A seam term \(bL^3\) costs \(8bD^3\) and a common constant \(c\) costs \(15\log c\). Test two subdivisions of the same cylinder for a multiplicative normalization and the identical closed trace. A fixed rescaling of the one-step transfer cancels from the purity ratio. An untracked factor per closed torus does not. No Wilson calibration of the missing seam term is supplied.
- Higher Bott–Taubes anomaly (2026-12-28), ARGUED, open. Pair the first candidate higher component with a weight system that kills products, and choose an isotopy with nonzero chord variation. A measured nonzero primitive variation would refute concentration in degree one. A zero pairing with a single weight system would not establish vanishing.
