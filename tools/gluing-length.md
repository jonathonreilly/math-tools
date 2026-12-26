---
name: Reciprocal boundary length under graph gluing
does: Recover the inverse gluing level in both finite degeneration length and the archimedean shortest-period estimate.
use_when: A bad elliptic factor is glued to a potentially good one and its height reappears in a boundary estimate.
kind: comparison
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by tracing rank-one multipliers and the two cases for a period. Integral toroidal chart theorems and global height constants not checked.
source: Canonical gluing and degeneration length https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-E-times-CM-Component-of-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/paper.tex#L387-L512 | Integral boundary comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-E-times-CM-Component-of-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/paper.tex#L516-L598 | Period radius and height absorption https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-E-times-CM-Component-of-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/paper.tex#L752-L823
found: 2026-12-26
---

## Statement

PROVED using CITED semiabelian uniformization. Suppose a principally polarized surface \(A\) over a number field is the quotient of elliptic curves \(E\times F\) by a graph identifying their full \(n\)-torsion, and its polarization pulls back to \(n\) times the product principal polarization. Suppose \(F\) is CM. At finite \(v\) with \(E\) potentially multiplicative, after split semistable extension with the **extended original** absolute value, its positive rank-one monodromy length (valuation pairing on primitive period and character generators) is
\[
 \ell(A)=\log|j_E|_v/n .
\]
If \(E\) has potentially good reduction then so does \(A\). At a complex embedding, for reduced elliptic ratios of imaginary parts \(y_E,y_F\), the shortest nonzero period in the polarization metric satisfies
\[
 \rho(A)^{-2}\le\max(ny_F,y_E/n),\qquad \rho(A)^2\le n/y_E .
\]

## Why it works

After extension \(F\) has good reduction. The torus map from the Tate factor must be an isomorphism. Any nontrivial kernel contains torsion injecting into \(E\), contradicting injectivity of the graph projection to \(F\). The character map thus has multiplier one in absolute value. The polarization composite on the rank-one lattices has multiplier \(n\), forcing the period lattice map to have multiplier \(n\). Functoriality gives \(n\ell(A)=-\log|q_E|_v\), where \(q_E\) is the Tate parameter. This uses characteristic zero even when the residue prime divides \(n\).

At infinity the period lattice lies in \(n^{-1}(\Lambda_E\oplus\Lambda_F)\), with metric scaled by \(n\). Nonzero \(F\)-projection costs at least \(1/(ny_F)\) in squared norm. Zero projection forces a genuine \(E\)-period, of cost at least \(n/y_E\), attained by the first reduced period.

## Limits

On a fixed curve with nonempty boundary, comparisons must supply \(h_\Delta\le B(1+n\sqrt D+h(j_E)/n)\) and \(h(j_E)\le A_0(1+h_\Delta+\log n)\) with \(D\) the absolute CM order discriminant. Absorb only for \(n\ge2A_0B\). Constants must survive field extensions. The paper switches between levels 3 and 4 so a level is invertible at every finite prime. Neither the rank-one identity nor the scalar absorption handles two degenerating factors.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). There is no identified polarized period lattice or primitive valuation pairing for the Wilson pressure. A formal gluing factor has no reason to have the reciprocal sign.
- Higher-dimensional mixed unlikely intersections (2026-12-26, ARGUED, untested). Look for a one-dimensional torus with injective map and a complementary good-reduction factor. Test the character index first.
