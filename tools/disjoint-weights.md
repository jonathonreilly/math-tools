---
name: Keeping independent translations while fixing auxiliary periods
does: Uses the full symmetry group to separate extensions, then lifts their translations through a larger system without moving its coefficients.
use_when: Passing to connected monodromy merges twists and adjoining coefficients could remove freedom to vary periods.
kind: algebraic
field: Galois representations and transcendence
status: proved
checked: CHECKED by hand here for the radical projection, generalized eigenspace lift and determinant variation. The orbit theorem and nonsplitting of the arithmetic extensions are inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L15288-L15383 (§24, translation radical, Frobenius lifts and determinant variation)
found: 2026-12-27
---

## Statement

**PROVED, abstract group step.** Over a characteristic-zero field take finite-dimensional nonsplit representations \(0\to V_i\to U_i\to\mathbf1\to0\) of one group, with the \(V_i\) simple and pairwise nonisomorphic. Let \(G\) be the algebraic closure in the Zariski topology of its image on their finite direct sum. Its unipotent radical is the full vector group \(T=\bigoplus_i V_i\) adding independent vectors to chosen lifts of 1.

Let a joint algebraic group act on this sum and auxiliary spaces \(A_j\), including the \(V_i\), with image in \(G\) and Lie algebra mapping onto \(\operatorname{Lie}G\). Suppose the two Lie projections intertwine an operator \(F\) preserving \(\operatorname{Lie}T\), and the eigenvalues there over an algebraic closure are disjoint from those on \(\bigoplus_j\operatorname{End}(A_j)\). Then the joint subgroup fixing all auxiliary spaces pointwise maps onto \(T\) over the algebraic closure.

## Why it works

**CHECKED.** The radical acts trivially on the semisimple sum of the \(V_i\), so it consists of translations. Missing a projection would give an action on that extension through a reductive quotient, hence a splitting. Its translation space is invariant under the full group. A submodule of a multiplicity-free semisimple sum surjecting on each summand is the entire sum.

Use the full group **before** restriction to a finite-index subgroup. Restriction preserves the Lie algebra of the closure. Lift each generalized eigenspace in \(\operatorname{Lie}T\) through the surjective Lie map by primary decomposition. The auxiliary projections vanish by spectral disjointness. Thus the subgroup fixing the added systems acts by translations with full Lie algebra. Its algebraic image is closed, hence all of the connected vector group.

**PROVED / CITED.** §24 uses Faltings for the simple inequivalent constituents and the preceding independent marks for nonsplitting. Geometric Frobenius has translation weights \(-2n_i-1\) for \(n_i\ge1\). Pure single-degree endomorphisms have weight zero, mixed Tate endomorphisms have even weights and the specified low-degree open or relative systems have endomorphism weights in \([-2,2]\). The paper uses weight bounds and the separate [PeriodOrbit] orbit theorem, with presentations as in [face suspension](face-suspension.md). Each moving second column then ranges freely while the first column stays nonzero and fixed. Each determinant is an independent surjective linear functional of its column. A polynomial relation preserved along this orbit and with fixed coefficients has to be zero.

## Limits

**CHECKED.** Two copies of the same nonsplit extension can have just diagonal translations. Forcing the translation also to fix a duplicate auxiliary extension is impossible. Without an orbit theorem the linear algebra makes no transcendence assertion.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), no direct application seen.** Center charges could separate some channels, but singlet copies have overlapping symmetry types and no nonsplit translation action has been supplied.
- **ARGUED · Grothendieck period conjecture (2026-12-27), untested.** Test extension periods over a chosen coefficient field by computing the auxiliary endomorphism weights before base change. Shared weights block this sufficient separation argument.
