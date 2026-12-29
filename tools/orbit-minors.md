---
name: Certifying all evaluation minors from one Galois orbit
does: Certifies a monomial basis and every maximal evaluation minor without enumerating the minors.
use_when: A finite polynomial quotient has spanning reductions and a multiplication matrix with a large Galois group.
kind: computation-to-proof
field: Computational algebraic geometry
status: proved
checked: CHECKED by Codex for the invariant-kernel argument, permutations and transport. A separate finite-field calculation matched the tables at all three primes. No Lean certificate for the modular computation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entanglement-with-zero-distillable-secret-key-in-local-dimension-ten-September-27-2026/paper.pdf §7 and Appendix A, multiplication matrix and Frobenius argument
found: 2026-12-28
---

## Statement

PROVED in degree twenty. The same argument gives this form. Let \(A\ne0\) be a commutative unital rational algebra spanned by \(n\) specified elements. Let \(\pi:\mathbb Q^n\to A\) send the standard basis to them. Suppose a rational matrix \(N\) satisfies \(\pi N=m_t\pi\), with \(m_t\) multiplication by \(t\in A\), and \(f=\det(zI-N)\) is irreducible over \(\mathbb Q\). Then the list is a basis, \(A=\mathbb Q[t]\simeq\mathbb Q[z]/(f)\). For any \(k\) rationally independent elements of \(A\), if the Galois group of \(f\) acts transitively on the \(k\)-subsets of roots, every \(k\)-row minor of their \(n\)-by-\(k\) evaluation matrix is nonzero.

For \(n=20\), squarefree reductions of monic \(f\) at good primes with degrees \((20),(1,19),(1,2,17)\) suffice for all \(k\). Good means all coefficients are integral at that prime and leading degree is retained.

## Why it works

The kernel of \(\pi\) is proper and invariant. A nontrivial such kernel factors the characteristic polynomial, proving injectivity even if reductions were never shown confluent. The minimal polynomial has degree \(n\), hence \(t\) generates. Over a splitting field evaluation identifies the algebra with \(n\) copies of the field, so at least one minor is nonzero. Automorphisms move its row set, preserving nonvanishing up to sign.

The irreducible reduction gives transitivity. CITED here, with an argument in the source, the good-prime Frobenius rule gives permutations of the other two types. A 19-cycle makes a point stabilizer transitive on the other points. The 17th power of the last type gives a transposition. Two-transitivity produces all transpositions. This proves the subset condition.

## Limits

The nonzero quotient needs its own proof. In §7 fifteen maximal minors reduce all quartic monomials in three affine variables to the twenty of degrees at most three. Nonemptiness uses six bilinear equations on a product of projective spaces and exclusion of infinity. The source reports primes 41, 139 and 131 in the degree-pattern order above. A transitive action on individual roots alone does not suffice.

**CHECKED diagnostic.** Starting from the four printed blocks, [a separate implementation](../work/pencil_audit.py) interpolated the minors at 35 simplex points, solved for the quartics, and interpolated the characteristic polynomial at 21 points. In the quotient by \(f\), multiplication by \(z^{p^k}-z\) has nullity \(\deg\gcd(f,z^{p^k}-z)\), since the annihilator consists of multiples of \(f/\gcd\). These nullities for \(k=1,\ldots,20\) recover the degrees. At primes 41, 131, 139 the leading-block determinants were respectively 40, 23, 9. All 63 coefficients and 60 degrees matched the [recorded tables](../work/pencil-audit.log). This does not check the geometric nonemptiness argument or provide a kernel proof.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. Nonvanishing at one finite truncation does not bound the smallest singular value as the cutoff grows. Reject a proposed interpolation test lacking that quantitative estimate.
