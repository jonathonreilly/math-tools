---
name: Opposite exterior products as a test for block concentration
does: Exclude a two-block component from a lattice limit using a two-dimensional rectangle bound with logarithmic weights.
use_when: A trace-zero endomorphism has two opposite scalar values and the diagonal action preserves complementary minors.
kind: rigidity
field: Homogeneous dynamics
status: proved
checked: CHECKED by Codex from the exterior derivative action, Pfaffian and strip summation. Arithmetic density estimates and measure classification not verified.
source: Homogeneous obstruction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Quartic-Torus-Packets-for-Arbitrary-Orders-October-5-2026/build/manuscript/rigidity.tex#L438-L498 | Product map https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Quartic-Torus-Packets-for-Arbitrary-Orders-October-5-2026/build/manuscript/exterior.tex#L71-L118 | Planar exterior count https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Quartic-Torus-Packets-for-Arbitrary-Orders-October-5-2026/build/manuscript/exterior.tex#L208-L240 | Small exterior boxes https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Quartic-Torus-Packets-for-Arbitrary-Orders-October-5-2026/build/manuscript/conclusion.tex#L140-L228
found: 2026-12-26
---

## Statement

PROVED reduction. Let \(\Lambda\subset\mathbb R^4\) be unimodular. Suppose a rational endomorphism of \(\mathbb Q\Lambda\) acts over \(\mathbb R\) as \(cI,-cI\) on the coordinate pairs \(12,34\), \(c\ne0\). Then \(\bigwedge^2\Lambda\) contains a vector supported on \(12,34\) with both entries nonzero. Define
\[
 z(w)=(w_{12}w_{34},-w_{13}w_{24},w_{14}w_{23}),\qquad m=\sum z_i.
\]
For such a vector \(m\in\mathbb Z\setminus\{0\}\). Each \(z_i\) is invariant under determinant-one diagonal scaling.

Here is the precise counting test, conditional on the arithmetic inputs. For probabilities on unimodular lattices with scale \(X\to\infty\), count vectors of fixed \(m\ne0\), with the two designated entries less than \(L>1\) in absolute value and the other four less than \(r<1\). Suppose for each fixed \(m,L\) and sufficiently small \(r\) the expectation is bounded by a fixed multiple of
\[
 \int_{|y|,|z|<r^2}\log(r^2/|y|)\log(r^2/|z|)\,d\nu_X(y,z),
\]
where \(\nu_X\) is positive, supported on \(\min(|y|,|z|)\ge c_0X^{-A}\) in \([-1,1]^2\), and \(\nu_X(R)\le C\,\mathrm{area}(R)\) there for axis rectangles of side lengths at least \(X^{-\tau}\). All constants are independent of \(r,X\), \(A,\tau,c_0>0\). Then the limsup is \(O_{m,L}(r^4)\). Every weak probability limit gives zero mass to lattices with the stated endomorphism. Relabel for the other pairings.

## Why it works

Use the derivation \(v\wedge w\mapsto Tv\wedge w+v\wedge Tw\). The mixed directions vanish, so its rational image gives a rank-two lattice on the opposite coordinates. Avoid both axes. The integer is the coefficient of \(w\wedge w/2\) in unit volume. Restricting four entries makes the last two products \(O(r^2)\). At fixed nonzero trace the first product stays away from zero, so its logarithmic fiber length is bounded.

Discard two strips of width \(O(X^{-\tau})\) at cost \(O(X^{-\tau}\log^2 X)\). Split both remaining coordinates by signs and dyadic scales \(r^2 2^{-a}\), discarding strips up to \(4X^{-\tau}\) so each intersecting dyadic bin qualifies. The loss is bounded by \(Cr^4(\sum_{a\ge0}(a+1)2^{-a})^2\). The event with strict bounds and fixed integer trace is open by continuing one vector in a local lattice basis. Use Portmanteau, then \(r\downarrow0\), then a countable union in \(m,L\).

## Limits

A rectangle estimate must include orbit multiplicities. The paper obtains it through a cubic resolvent, local Fourier analysis and a sieve, using both trace signs. CITED classification produces the homogeneous alternative. The reduction cannot remove a zero-trace obstruction. The order of limits is essential.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). A reducible pair of commuting holonomies supplies no quantized nonzero Pfaffian on an exterior lattice. Continuous values approaching zero defeat the bounded first fiber.
- Higher-rank diagonal equidistribution (2026-12-26, ARGUED, open). Test exterior powers detecting proper equal-size blocks. Count the independent invariant products and check the target trace cannot vanish.
