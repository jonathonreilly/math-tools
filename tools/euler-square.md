---
name: Controlling exceptional log squares by open Euler numbers
does: Force the logarithmic squares of all extra surfaces to vanish by comparing the open Euler characteristics of a degeneration.
use_when: A local invariant specializes with defect on contracted components and a second additive invariant controls each defect with the same sign.
kind: rigidity
field: Surface singularities and semistable reduction
status: proved
checked: CHECKED by Codex for the full-support argument, sign of the defect and the supported intersection calculation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/07-boundary.tex#L1-L155 (§5, full boundary and adjunction) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/09-surface-estimates.tex#L51-L118 (§6, surface inequality) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/11-numerical-assembly.tex#L1-L66 (§7, numerical assembly) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/15-local-numerical.tex#L14-L124 (Appendix A, supported square)
found: 2026-12-26
---

## Statement

**PROVED.** For a normal surface germ with a good resolution and full reduced exceptional divisor \(E\), decompose \(K+E=P+N\) with \(P\) relatively nef, \(N\ge0\) exceptional and \(P\) orthogonal to every component of \(N\). Let \(\nu(P)\) be the unique exceptional rational cycle pairing with every exceptional curve as \(P\) does. Put \(\beta=-\nu(P)^2\). For a holomorphic family of isolated hypersurface critical points at \(0\in\mathbb C^3\) over a disk, with \(f_t(0)=0\), constant finite positive Milnor number and non-log-canonical central zero surface, \(\beta(\{f_t=0\},0)\) is constant near zero.

**PROVED (comparison used).** Take a flat projective family \(X\) of integral normal Gorenstein surfaces over a smooth complex curve with normal Gorenstein total space. It is smooth over the base off a section \(\Gamma\), with non-log-canonical general germ there. Assume a projective birational \(h:Y\to X\), isomorphic off \(\Gamma\), with \(Y\) normal and \(\mathbb Q\)-factorial. Let \(H\) be all horizontal exceptional primes with coefficient one. Require reduced Cartier fibres, \((Y,H+Y_t)\) dlt, \(L=K_Y+H\) nef over \(X\), and irreducible fibres off zero. The central fibre is \(S_0+\sum S_a\), with \(S_0\) birational to \(X_0\), the other components over \(\Gamma(0)\). Write \(B_S\) for the reduced intersections with the other boundary components. If \(\chi_c(X_t\setminus\Gamma)\) is constant then
\[
 \beta_0-\beta_t=\sum_a(K_{S_a}+B_{S_a})^2=0 .
\]

## Why it works

**PROVED.** The exceptional divisor \(A=L-h^*K_X\) is nonpositive by negativity. If it had no horizontal term, general adjunction would be crepant from a log canonical pair, contradicting the general germ. A negative horizontal component meets every section fibre. The support lemma for effective relatively anti-nef divisors then puts the *whole* inverse image of the section in \({\rm Supp}(-A)\). On each component the different equals \(B_S\) by generic normal crossings at intersections and Cartier-fibre regularity at other generic curves. In particular \(S_0\setminus B_{S_0}\simeq X_0\setminus\Gamma\).

**PROVED.** Apply [boundary-euler](boundary-euler.md). Cancel this distinguished complement. With \(S_a^\circ=S_a\setminus B_{S_a}\),
\[
 0=\sum_a\chi_c(S_a^\circ)+\delta,\qquad\delta\ge0 .
\]
Every extra component is contracted, so its log canonical divisor is nef. **CITED.** Langer's inequality and the local orbifold Euler bounds for a reduced log canonical pair give
\[
 0\le(K_{S_a}+B_{S_a})^2\le 3 e_{\rm orb}(S_a,B_{S_a})
 \le 3\chi_c(S_a^\circ).
\]
Boundary weights vanish, interior singular weights are at most one. This forces each square to vanish separately.

**CHECKED.** Compute using \(A\) with proper support. Expand the fibre square by intersecting \(A\) once with each of its prime components and then with the fibre. Vertical terms vanish because the base point divisor restricts trivially. On horizontal components the remaining degree is constant by flatness of projective curve families. Thus the nearby square equals the sum on the central components, with fibre multiplicities. The first and distinguished squares are \(-\beta_t,-\beta_0\) by pulling adjunction back to a good resolution. On an extra surface the pullback from \(X\) is trivial. This gives the stated sign and works for the square even on a quasi-projective family with proper divisor support.

## Limits

**CITED.** [Jet comparison](jet-curve.md) permits a fixed high-degree projective tail and the degree-\(d\) hypersurface punctured Euler number \(d(d^2-4d+6)-\mu-1\). The source uses marked semistable reduction, a relative minimal model and persistence of non-log-canonicity. I did not verify construction of that model or the external inequalities. Proper support suffices for the intersection calculation only. The nearby Euler integration still needs control at infinity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** A second observable could in principle dominate gluing defects component by component. No conserved quantity with the required positivity is identified for the torus pressure. No direct use.
- **PROVED · Surface equisingularity (2026-12-26).** Worked to supply the invariant for Okuma's simultaneous resolution theorem. [tube-transport](tube-transport.md) records the further step needed for functions.
