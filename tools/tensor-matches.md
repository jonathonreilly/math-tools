---
name: A spectral gap with arbitrary unitary partners
does: Gets a uniform tensor displacement bound from conjugation and uses it to make approximate representation matches finite.
use_when: One factor of a tensor product satisfies no group relations, or the dimensions of the test representations vary.
kind: decay-and-gaps
field: Operator algebras
status: proved
checked: CHECKED by Codex with a separate Hilbert–Schmidt dilation giving a linear gap. Quotient argument traced, group property (T) input not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-obstruction-to-nuclear-norm-ultrapower-embeddings-September-23-2026/paper.pdf §§3–5, uniform spectral bound, nuclear finiteness and varying gap
found: 2026-12-28
---

## Statement

PROVED. Let \(\Gamma\) have a nonempty finite generating set \(S\) and a constant \(\kappa>0\) such that in *every* unitary representation without invariant vectors, \(\sum_{s\in S}\|\pi(s)v-v\|^2\ge\kappa\|v\|^2\). Set \(L(z)=\sum_s(z_s-1)^*(z_s-1)\). If \(\sigma\) has no nonzero finite dimensional subrepresentation and the \(U_s\) are any unitaries on a common partner space, then
\[
 L((U_s\otimes\sigma(s))_s)\ge bI,\qquad b=\kappa^2/(4|S|).
\]
For any tuple of unitaries \(u_s\) in a nonzero unital nuclear \(C^*\)-algebra \(B\), only finitely many equivalence classes of finite dimensional irreducibles \(\pi\) have \(\min\operatorname{spec}L(u_s\otimes\bar\pi(s))<a\) for fixed \(0<a<\min(b,\kappa)\).

## Why it works

For a unit vector take the square root of its reduced density on the second factor. Conjugation on Hilbert–Schmidt operators has no fixed vector since a nonzero compact commuting modulus would have a finite dimensional eigenspace. The paper uses the trace distance and Powers–Størmer inequality to bound the squared displacement of this square root by twice the vector displacement. Sum and use Cauchy–Schwarz.

**CHECKED improvement.** One can use \(b'=\max(b,\kappa/2)\) in both conclusions. Write the vector as a Hilbert–Schmidt map \(A:\bar E\to K\). Its transform \(A_s=\sigma(s)A\bar U_s^*\) has the same singular values. For self-adjoint Hilbert–Schmidt \(X,Y\), expanding in their two eigenbases proves \(\||X|-|Y|\|_2^2\le\|X-Y\|_2^2\) from the scalar inequality, including the kernels. Apply this to the off-diagonal self-adjoint dilations of \(A,A_s\). Their absolute values have diagonal blocks \((AA^*)^{1/2},(A^*A)^{1/2}\) and their transforms. Dropping the second block gives
\[
 \|\sigma(s)(AA^*)^{1/2}\sigma(s)^*-(AA^*)^{1/2}\|_2^2
 \le 2\|A_s-A\|_2^2 .
\]
The left input has norm one. Summing gives \(\kappa/2\), also valid with just a gap for this conjugation action. This derivation is a hand check.

For finiteness, put an infinite list of distinct conjugate tests in the matrix product modulo norm-null sequences. Tensoring with any fixed conjugate irreducible leaves an invariant space in at most one coordinate by Schur's lemma. The uniform gap survives the quotient, excluding finite dimensional subrepresentations. Apply the tensor estimate spatially. Nuclearity makes the maximal tensor map to the quotient of the coordinate products applicable to this spatial inequality. Functional calculus on \((b'-L)_+\) now forces its coordinate norms to vanish, contradicting the fixed margin.

## Limits

No cardinality bound. In the paper's ultrapower argument the lifts obey relations only in the limit. For moving tests use the ultraproduct of the varying matrix amplifications. A fixed-size amplification identity alone does not suffice. Nuclearity enters only in the transfer to the coordinate quotient.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Test a block transport decomposition by computing the commutant on the proposed uncontrolled factor first. A nonzero invariant finite rank block kills the unrestricted argument. Compact group representations break up into finite types, so using only gauge rotations fails. A genuine gap on a specified complement would still require control of the discarded component and of trace multiplicities.
