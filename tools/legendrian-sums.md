---
name: Dominance of addition by cubic contact
does: One nonorthogonal pair on two Legendrian cones forces their sum map to be dominant.
use_when: Tangent spaces should be complementary but secant fibres might have positive dimension.
kind: rigidity
field: Symplectic projective geometry
status: proved
checked: CHECKED by Codex for the moving diagonal order and pole contradiction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Contact-Fano-manifolds-and-the-LeBrun-Salamon-conjecture-September-23-2026/build/sections/lines.tex#L187-L269 (§3, addition of cones)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(V\) be complex symplectic of dimension \(2n\) with form \(\omega\). A smooth projective Legendrian \(Z\subset\mathbb P(V)\) may be disconnected. Equivalently here its component cones \(U_i\) are \(n\)-dimensional and Lagrangian off their vertices. If \(\omega(a,b)\ne0\) at one pair in \(U_i\times U_j\), addition to \(V\) is dominant. At a general pair the two tangent spaces are complementary.

## Why it works

**PROVED.** Failure of dominance gives a curve in a general nonorthogonal fibre \(a+b=s\) by dimension. Since \(a'=-b'\) and radial and tangent directions pair to zero on each cone, \(\omega(a,b)=c\ne0\) along it. On the normalized projective completion take a pole of \(a\) of maximal coordinate order \(k>0\). The arcs \(p=t^ka,\ q=-t^kb\) have a common nonzero limit and differ by \(t^ks\). Distinct components of a smooth projective variety are disjoint, so both arcs are on one smooth cone germ.

**CHECKED.** Parametrize the germ by \(r(z)\), using linear projections for coordinates. From \(\omega(r,r_i)=\omega(r_j,r_i)=0\) obtain \(\omega(r,r_{ij})=0\) by differentiation. This holds for every \(z\), so the pairing vanishes to third order in the difference of two moving arguments. It is \(O(t^{3k})\), contradicting \(-ct^{2k}\). **CITED.** Generic smoothness turns dominance into the tangent statement.

## Limits

**CHECKED.** Quadratic vanishing would match the pole order and give no contradiction. A common singular limit or intersecting component germs remove this reasoning. I did not check the geometric construction of the Legendrian variety of directions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. The Wilson transfer kernel does not parametrize a smooth conical Lagrangian locus.
- **ARGUED · Contact Fano classification (2026-12-26).** Applied in the manuscript to select two contact lines with complementary positive directions. The first test is a nonzero cross pairing.
