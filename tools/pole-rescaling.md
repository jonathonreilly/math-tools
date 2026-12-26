---
name: Ruling out hidden poles by common valuation rescaling
does: Convert a pole invisible after specialization into a forbidden rational curve.
use_when: Several Laurent quantities obey rigid joint equations and their potential poles coalesce.
kind: rigidity
field: Four-manifold topology and valuations
status: proved
checked: Codex checked the common minimum, cleared relations and induction at the central point.
source: "[Cluster of poles](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exotic-four-spheres-detected-by-Khovanov-homology-December-4-2026/build/X-charge.tex#L274-L342) · [One-center rescaling](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smoothly-knotted-two-sphere-with-infinite-cyclic-knot-group-December-4-2026/build/K-support.tex#L502-L550) · [Rigidity by trace units](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-smoothly-knotted-two-sphere-with-infinite-cyclic-knot-group-December-4-2026/build/K-characters.tex#L185-L213)"
found: 2026-12-26
---

## Statement

PROVED, finite-coordinate form. Let $K$ be algebraically closed with a nontrivial real-valued nonarchimedean valuation $v$, ring $R$ and residue field $k$. Let $D(s)=\prod_{j=1}^d(s-c_j)$ with $v(c_j)>0$ (allow zero centers). Take finitely many $A_i\in R[[s]]$ reducing to $p_i s^d$ for a point $p\in k^n$. Suppose $(A_i/D)_i$ satisfies fixed polynomial equations over $R$. Assume every tuple of rational functions over $k$ satisfying the reduced equations, regular at infinity with value $p$ and with poles confined to at most $d$ finite points, is constant. Then every $A_i/D$ is regular at zero over $K$. If all centers are zero only rigidity for one possible pole is needed.

## Why it works

CHECKED. Take the minimum of $v(c_j)$ for nonzero centers and $v([s^l]A_i)/(d-l)$ for nonzero coefficients with $l<d$, across all coordinates. An empty minimum finishes. Choose $b$ of that positive valuation, substitute $s=bT$ and divide numerator and denominator by $b^d$. All coefficients are integral. Higher numerator coefficients reduce to zero. The reduced denominator is monic of degree $d$, so the quotients take value $p$ at infinity. Clearing the equations before reducing preserves them. Rigidity makes all reduced numerators proportional to that denominator.

If no center moved away from zero after reduction, a surviving low coefficient contradicts proportionality. Otherwise divide both sides by every factor with a unit constant term in $R[[T]]$. This strictly decreases the degree, restores the pinned reductions and preserves the pole order at zero. Iterate.

## Limits

Without rigidity $p+b/s$ specializes generically to $p$ and still has a pole. Rigidity against polynomial curves alone need not rule out curves on a multiply punctured line. The papers establish special trace constraints. I did not verify all the character schemes or support comparisons.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Free characters can vary along rational curves and a valuation bound gives no uniform bound on a positive real residue.
- Smooth four-dimensional Poincaré problem (2026-12-26) · CITED application. One obstruction to positive intersection width is precisely such a pole.
