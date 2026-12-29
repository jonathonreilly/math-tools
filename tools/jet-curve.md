---
name: Scalar comparison through a fixed Milnor jet locus
does: Reduce constancy of an invariant in holomorphic families to a marked algebraic curve test using individual finite determinacy.
use_when: A numerical invariant survives separate coordinate changes, but choosing them coherently is the hard part.
kind: local-to-global
field: Isolated hypersurface singularities
status: proved
checked: CHECKED by Codex for the length cutoff, inverse-transpose lift and curve comparison without constructibility.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/02-local-families.tex#L110-L149 (§2, individual finite determinacy) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/04-reduction.tex#L1-L152 (§4, jet locus and curve reduction) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/15-local-numerical.tex#L236-L294 (Appendix A, comparison of two jets)
found: 2026-12-26
---

## Statement

**PROVED (scalar version).** Fix \(\mu>0\). Consider germs \(f:(\mathbb C^3,0)\to(\mathbb C,0)\) critical at zero with Jacobian algebra of length \(\mu\). Take \(N\ge\mu+1\). Let \(I\) be invariant under analytic changes of source coordinates. Work on a class preserved by these changes and constant in membership along connected smooth curve families of such germs. Suppose that for polynomial families of degree at most \(N\) with regular coefficients on smooth connected algebraic curves, membership at a marked point implies \(I\) there agrees with \(I\) on nearby general fibres (outside a proper algebraic subset). Then \(I\) is constant near a central member of any holomorphic disk family with these numerical hypotheses. No constructibility of \(I\) is needed. The paper takes \(I\) to be Wahl's logarithmic invariant on non-log-canonical germs.

## Why it works

**PROVED.** For \(J=(\partial_i f)\), \(\mathfrak m^\mu\subset J\). For a perturbation \(b\in\mathfrak m^{\mu+2}\), write \(g=\nabla f,\ b=a^Tg,\ \nabla b=Cg\) with \(a\) vanishing to order two and \(C(0)=0\). The time-dependent field \(-(I_3+sC)^{-T}a\) for \(0\le s\le1\) cancels the derivative of \(f+sb\) along its flow. **CHECKED.** Its dot product with \((I_3+sC)g\) is exactly \(-b\), and its quadratic size allows the whole time interval on a smaller germ. Apply separately at each parameter to replace \(f\) by \(j^N f\).

**CHECKED.** In the space of degree-\(\le N\) polynomials without constant or linear terms, the exact length locus is the corank-\(\mu\) locus of multiplication by the row of partials from \(A^3\to A,\ A=\mathbb C[x]/\mathfrak m^{\mu+1}\). For the full local quotient, \(\mu+1\) successive layers of total dimension \(\mu\) force one layer to vanish. Nakayama kills all subsequent powers. Truncation at \(\mathfrak m^\mu\) could accept longer algebras, as for \(x^{\mu+2}+y^2+z^2\).

**PROVED.** The finitely many irreducible components missing the central jet are closed in the locus, so every nearby jet shares a component with it. Resolve the projective closure of this component. Pick preimages of the two jets and cut through both by sufficiently ample general hypersurfaces down to a smooth irreducible curve, using first-jet separation at the prescribed points. Remove the finite set outside the original component. The marked-point hypothesis applies at every point of the resulting connected curve, giving local constancy and then equality.

## Limits

**CITED.** This uses resolution and Bertini. Membership for non-log-canonical surfaces uses spectral constancy and inversion of adjunction. I did not verify those inputs. The conclusion concerns a scalar. Jointly varying homeomorphisms still need another construction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A truncation would need a finite determinacy theorem uniform in the number of lattice links.
- **PROVED · Constant Milnor number in dimension two (2026-12-26).** Worked for passing [the algebraic comparison](euler-square.md) back to the given analytic family.
