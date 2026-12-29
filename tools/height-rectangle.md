---
name: Differentiating away small rectangle defects
does: Turn approximate multiplicative rank one measured by height into an exact additive system with no zero entry.
use_when: A fixed grid has large algebraic entries but every multiplicative four-cycle is negligible on the same height scale.
kind: rigidity
field: Diophantine geometry
status: proved
checked: Codex checked the height argument, simultaneous derivation and spare radical step, not generic grid extraction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-unit-distances-September-23-2026/paper.pdf (§8, negligible heights, differentiation and sign changes) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-unit-distances-September-23-2026/build/sections/07-algebra.tex#L48-L114
found: 2026-12-28
---

## Statement

PROVED. For fixed positive integers \(m,j\), a sequence \(J_n\to\infty\), and nonzero algebraic numbers \(\lambda_{i\ell,n}\) in number fields \(F_n\), assume absolute logarithmic Weil heights \(h(\lambda_{i\ell,n})\ge cJ_n\) with fixed \(c>0\). Suppose
\[
 h(\lambda_{i\ell,n}\lambda_{11,n}/(\lambda_{i1,n}\lambda_{1\ell,n}))=o(J_n)
\]
for every entry. Here \(h\) is the normalized sum of \(\log^+|\cdot|_v\) with local-degree weights. In the ultraproduct \(F\) along any nonprincipal ultrafilter there is a derivation \(\partial\) killing all elements of height \(o(J_n)\) along that filter and satisfying
\[
 \partial\lambda_{i\ell}/\lambda_{i\ell}=A_i-B_\ell\ne0
\]
for some \(A_i,B_\ell\in F\). All exact polynomial identities survive and may now be differentiated.

## Why it works

Height inequalities close the small elements under field operations. A root of a monic degree-\(d\) equation has height at most the sum of the coefficient heights plus \(\log d\) by local triangle inequalities. Thus this field is relatively algebraically closed. Every large entry is transcendental over it. Include each in a transcendence basis in turn, differentiate in that variable and extend through the separable algebraic extension (CITED). A linear combination avoiding finitely many hyperplanes works simultaneously. Log differentiation of the base rectangles gives the formula.

CHECKED example from §8. With squared distance \(L=2-\lambda-1/\lambda\), differentiation produces \(R(A_i-B_\ell)\) where \(R=\lambda^{-1}-\lambda\), \(R^2=L(L-4)\). Suppose over a common field of positions and right-hand data each radicand has a private odd valuation, even on all others. Independent sign changes follow by quadratic extension theory. In the plane the first three equations for two velocity components and \(A_i\) have nonzero determinant when the position rows span dimension two. Its radical coefficients are the two-row minors. A fourth sign flip fixes that solution and forces \(A_i=B_4\), impossible. To preserve a generic left point after adjoining \(3j\) right-hand derivatives, start with more than \(3j\) jointly generic left points of equal positive dimension.

## Limits

The coefficient field for private valuations must be checked after adjoining right data. Adjoining the entire negligible-height field there may destroy genericity. Unit-circle degeneracy must be excluded in the distance application. No effective rate, no inference from small complex modulus alone.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. Small real free-energy errors need not have small absolute height and Wilson integrals need not be algebraic.
- Erdős unit distances (2026-12-28) — ARGUED, open toward the near-linear bound. The first test is whether one can still extract fixed grids with uniformly small four-cycle heights in the sparser regime.
