---
name: Pairwise translations to prescribe involution stabilizers
does: Make every multi-generator involution free while keeping smooth disjoint fixed loci for the individual generators.
use_when: An elementary abelian two-group has preferred generators whose fixed strata must survive a quotient construction.
kind: construction
field: Affine elliptic actions
status: proved
checked: CHECKED by Codex for the action, normal-coordinate blowup and support count.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-conditional-abelianity-theorem-for-special-fourfold-pairs-with-a-half-weight-divisor-October-5-2026/build/source/sections/branched.tex#L13-L126 (Appendix A, cover and affine action) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-conditional-abelianity-theorem-for-special-fourfold-pairs-with-a-half-weight-divisor-October-5-2026/build/source/sections/branched.tex#L146-L261 (Appendix A, blowup quotient)
found: 2026-12-26
---

## Statement

**PROVED for five generators. CHECKED by the same construction for \(k\ge2\).** Take \(A=(\mathbb Z/2)^k\) with ordered basis \(e_i\), a complex elliptic curve \(E\), and \(0\ne c\in E[2]\). There is an action on \(F=E^{\binom{k}{2}}\) in which only single basis elements among nonidentity elements have fixed points. Their fixed loci are disjoint, smooth, nonempty and of codimension \(k-1\).

## Why it works

**CHECKED.** On the factor \(ij\) with \(i<j\), use \(v\mapsto-v\) for \(e_i\), \(v\mapsto c-v\) for \(e_j\), identity for the rest. The two products translate by \(\pm c\), which agree. Every support containing \(i,j\) therefore gives a free translation on that factor. Each single generator has \(k-1\) equations \(2v=0\) or \(2v=c\), each with four reduced solutions. A common fixed point would be fixed by a product.

**PROVED.** For \(k=5\), on a smooth projective fourfold with smooth connected divisor \(D\), take five general \(B_i\in|2H-D|\) for \(2H-D\) very ample, in simple normal crossings with \(D\). Normalize the simultaneous roots \(y_i^2=s_Ds_{B_i}\). Parity along \(B_i\) gives independence. Over \(D\) an absent \(B_j\) gives a local root \(w_0\) of the \(D\) coordinate and \(y_i/w_0\) resolves the other roots. Inertia involving the all-ones element still has support at least \(5-3=2\), hence acts freely on \(F\).

On the product with \(F\), blow up the disjoint remaining fixed loci and quotient. The stabilizer negates every normal coordinate. In a blowup chart it negates just the exceptional parameter, so squaring this parameter gives smooth quotient coordinates. Choosing the root coordinate of \(B_i\) as parameter gives a submersion there. This yields the alternative fourteen-dimensional model.

## Limits

**CHECKED.** Duplicating the same reflection at both endpoints loses the translation. The cost is quadratic in \(k\). I did not check the global projective quotient argument. The [quadric construction](root-quadric.md) uses fewer dimensions for this particular orbifold.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No spectral use seen. This prescribes stabilizers but adjoining the elliptic factors would change the theory.
- **ARGUED · Orbifold abelianity conjecture (2026-12-26).** For multiple divisors test each inertia coset for support one before resolving. A surviving forbidden generator breaks freeness. Untested.
