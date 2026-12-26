---
name: Refuting fixed-point vanishing by integral transfer
does: Produce an actual infinite-order homotopy fixed point from a semilinear coefficient line.
use_when: Invariants in one degree are easy to see but might fail to lift or disappear in a Tate quotient.
kind: counterexample
field: Equivariant stable homotopy
status: proved
checked: Codex checked the automorphism argument, denominator removal, kernel condition and the degree congruence by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §2.5, semilinear trace and homotopy transfer, following §2.4 on actual detection
found: 2026-12-22
---

## Statement

**PROVED.** Let a finite group \(J\) act coherently on a spectrum \(Z\). Suppose \(\pi_d Z\) contains a \(J\)-stable submodule \(Ae\) free of rank one over a characteristic-zero domain \(A\), with \(g(ae)=g(a)c_ge,\ c_g\in A^\times\). Require that the kernel of the action on \(A\) act trivially on \(Ae\). Then \(\pi_d(Z^{hJ})\) has an element restricting to a nonzero integral trace \(\sum_g g(ae)\), hence of infinite order.

The paper applies this to all \(d=-2n,\ n\in\mathbb Z\), for the specified cyclic group of order nine in the height-six Morava stabilizer at three. This disproves full vanishing in degree \(-2\) of those homotopy fixed points.

## Why it works

**CHECKED.** Over the fraction field the trace on coefficients is a sum of distinct field automorphisms with nonzero weights \(h c_g\), one per coset of the kernel of size \(h\). A shortest nontrivial relation among automorphisms can be shortened by evaluating at \(xf\) and subtracting the last automorphism's value on \(x\) times the relation at \(f\), choosing \(x\) to distinguish two terms. Thus some \(f=a/b\) gives nonzero trace. Multiply by the invariant \(\prod_{g\in J}g(b)\) to clear denominators. In fact the independence argument already works on \(A\) since distinct induced automorphisms differ there.

**PROVED** lifting step. Diagonalize a trivial-action sphere into the coinduced sphere. Finite products and coproducts agree in spectra, so this is also the induced sphere. Map its summands by the translates of a representative into \(Z\). The equivariant composite is a homotopy fixed point whose restriction is exactly the sum.

**CHECKED** in the paper's coefficient ring \(A=W(k)[[u_1,\ldots,u_5]]\) for perfect \(k\) of characteristic three. A cube root of unity in \(W(k)\) reduces to 1. Substitution of \(1+3c\) forces \(9c(1+3c+3c^2)=0\), so \(c=0\). Iterate for ninth roots. In the power series ring a ninth root with constant 1 must equal 1 since the complementary geometric sum has constant 9. A kernel element therefore acts trivially on the period and all its powers.

## Limits

A trivial ring action on \(\mathbb Z\) with the sign action on its line has zero trace for the group of order two. Traces also disappear in degree-zero Tate cohomology. This argument gives no information on torsion in the same homotopy degree.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** A gauge average retaining a test vector says nothing about its transfer eigenvalue. Even the vacuum passes that test.
- **PROVED — prime-three Kervaire problem (2026-12-22), failed full vanishing, conditional repair.** The relevant actual sphere images are finite-order and nonzero by §2.4. Since \(4\cdot3^{j+1}-2=972\cdot3^{j-4}-2\) for \(j\ge4\), periodicity by 972 plus torsion-freeness at \(-2\) would suffice. Neither assumption is deduced here or required by the paper's outgoing-differential proof.
