---
name: Generic scaling before a product degeneration
does: Replace a mixed abelian tangent obstruction by separate subgroup directions without losing a strict rank inequality.
use_when: The map is fixed, the bad subgroup is unknown and taking its initial space might destroy a rank comparison.
kind: algebraic
field: Diophantine geometry
status: proved
checked: CHECKED by Codex by the filtered-basis limit, minor semicontinuity and an example showing why genericity comes first. Ax is taken as cited.
source: Projection and tangent positivity, product obstruction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Abelian-Zilber-Pink-Conjecture-September-24-2026/build/sections/03-tangent.tex#L138-L304
found: 2026-12-26
---

## Statement

PROVED using CITED Ax. Let \(A=\prod A_i\) be a finite product of complex abelian varieties, \(Z=\prod Z_i\) with irreducible closed subvarieties, and \(g:\operatorname{Lie}A\to E\) complex linear, \(E\) finite dimensional. Translate tangents to zero. If \(g\) is injective on no smooth tangent of \(Z\), there are abelian subvarieties \(C_i\subseteq A_i\), some nonzero, such that for **every** \(z\in Z\)
\[
 \sum_i\dim_{z_i}(Z_i\cap(z_i+C_i))>
 \operatorname{rank}(g|_{\oplus_i\operatorname{Lie} C_i}).
\]
Use maximum local component dimension at singular points. The hypothesis is equivalently zero integral of the top power of the pullback of a positive Hermitian form.

## Why it works

Choose a block scalar \(D\) maximizing the rank of \(gD\) on every abelian Lie subspace simultaneously. Each maximal-rank condition is nonempty Zariski open. Rational homology gives only countably many subgroups. Product tangents are preserved by \(D\). At a very general point where the logarithmic map \(gD\) has constant rank locally, a positive-dimensional fiber germ \(J\) exists. Let \(z+C\) be the smallest abelian coset containing its exponential image and \(S=\operatorname{Lie} C\). Ax bounds the dimension of its Zariski closure below by
\(\dim C-\dim(S\cap\ker gD)+\dim J\).
Thus \(\dim(T_zZ\cap S)>\operatorname{rank}(gD|_S)\).

Now weight block \(i\) by \(t^i\) and let \(t\to0\). A basis adapted to the tail filtration gives the limit
\(S_0=\bigoplus_i\mathrm{pr}_i(S\cap\bigoplus_{j\ge i}\operatorname{Lie}A_j)\).
Intersect subgroups with the tail, take the identity component and project. This realizes the summands algebraically. Intersection with the invariant product tangent can only grow at the limit. All rank minors above the chosen maximum vanish along the family, hence at the limit. At the very general point the product quotient has generic fiber dimension equal to the tangent intersection. Local dimensions elsewhere can only increase.

## Limits

Scaling after finding the obstruction can fail. For \(S\) the diagonal line and \(g(x,y)=x-y\), the starting rank is zero, and the first-coordinate limit has rank one. Countability is needed for the simultaneous choice. For nonproduct \(Z\) the tangent need not be invariant under the block scaling.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Gauge constraints across links need not preserve separate tangent scalings. A linearized relation \(X_1+X_2=0\) already fails that test.
- Unlikely intersections in mixed Shimura varieties (2026-12-26, ARGUED, untested). Seek a product tangent version after separating abelian factors. First check that the limiting directions still arise from admissible subgroups.
