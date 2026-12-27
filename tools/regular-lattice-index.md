---
name: Recovering a full lattice from a single invariant line
does: Use one mod-two invariant dimension to determine a character-lattice index and remove an apparent exponential determinant factor.
use_when: A multiquadratic symmetry splits the rational space into lines but the integral lattice may mix them.
kind: algebraic
field: Arithmetic geometry and modular representation theory
status: proved
checked: Codex checked the modular injection, localization, tensor Smith form and determinant cancellation. The Jacobian and Selmer inputs were not recomputed.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L14302-L14426 (Artin twists, §27 and §29 lines 15241–15305)
found: 2026-12-27
---

## Statement

**PROVED**, lattice step. Let \(G=(\mathbb Z/2)^m\), \(n=2^m\). Let \(M\) be a free abelian group of rank \(n\) with \(G\)-action and each rational character once. Assume \(M/2M\) injects equivariantly into a finite \(\mathbb F_2[G]\)-module \(S\) with \(\dim S^G=1\). Put \(E=\bigoplus_\chi M_\chi\) for the integral eigensublattices. Then \(M\) is locally free of rank one over \(\mathbb Z[G]\) and
\[
 M/E\simeq\bigoplus_{j=1}^m(\mathbb Z/2^j)^{\binom mj},\qquad [M:E]^2=n^n.
\]
For a \(G\)-invariant positive definite form with primitive eigenvectors of squared lengths \(nh_\chi\), its determinant on a basis of \(M\) is \(\prod h_\chi\).

## Why it works

**CHECKED.** Take a functional \(\ell\) nonzero on \(S^G\). Send \(x\) to \(\sum_g\ell(g^{-1}x)g\). The kernel contains no nonzero invariant. Every nonzero finite module here has an invariant since the commuting \(g_i-1\) square to zero and one may intersect kernels successively. Thus \(S\) injects into the regular module. Equality of dimensions through \(M/2M\) forces equality throughout. A lifted generator has orbit determinant odd, giving a basis locally at two. Away from two the character idempotents split the lattice. At two the character table is the tensor power of the two-letter sign matrix with Smith factors \(1,2\), giving the displayed quotient. The eigenlines are orthogonal, and enlarging the lattice divides the determinant by the square of the index.

## Limits

One-dimensional rational eigenspaces alone allow the direct sum of integral lines, which has index one. Local freeness does not automatically give a single global orbit basis. **CITED** the paper gets the line from local Selmer conditions and rank from the earlier finiteness paper plus alternating duality. General BSD enters the leading coefficient application. The index itself is independent of those inputs.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), untested.** Inspect a finite center-flux lattice for a measure factor introduced by switching from integral configurations to signs. Test the mod-two invariant dimension first. A direct sum of sign lines has all vectors invariant modulo two. Continuous Haar normalization has no automatic index correction.
- **ARGUED · Integral Galois module structure of rational points, worked under the line hypothesis.** Higher invariant dimension no longer gives the equal-dimension squeeze.
