---
name: Runge exclusion through finite intersections
does: Convert pointwise logarithmic bounds at intersections into an effective height bound away from ample divisors.
use_when: Several local conditions can coincide only at finitely many algebraic points.
kind: bound
field: Diophantine geometry
status: proved
checked: Codex by hand, ideal containment direction, exceptional count and scalar inversion
source: https://arxiv.org/pdf/2612.40668v1, Prop. 3.1, Prop. 4.7, Thm. 5.1 and §7
found: 2026-12-26
---

## Statement

PROVED. Let X be a closed m-dimensional subvariety (m ≥ 1) of a g-dimensional abelian variety A over a number field K. Use canonical height H for a symmetric ample bundle on A. Let n effective ample Cartier divisors on X over K have finite geometric intersection for each m-tuple of distinct indices. For finite S with n > (m−1)|S|, bound H on K-points off the union with sum of the divisor Weil functions ≤ γ_v outside S, for a given nonnegative finitely supported family γ. Effectivity uses the equations, height and Weil data, places, and a free Mordell–Weil basis modulo torsion.

Here is the quantitative interface. Write w_v for normalized local degrees, λ_iv for the local functions. Suppose Σ_v w_v λ_iv ≥ aH−b with a>0, b≥0, and λ_iv ≤ γ_v+δ_v outside S with δ nonnegative of finite support. At v in S suppose the minimum on each m-tuple is ≤ ν C_v log(e+H)^κ+c_v with nonnegative constants, κ≥1. Put A₀=νΣ_S w_v C_v/a and B₀=(b+Σ_S w_v c_v+Σ_out w_v(γ_v+δ_v))/a. Then
$$H\le\max\{2B_0,2A_0[2\log(e+2A_0)+2\kappa\log(2\kappa)]^\kappa\}.$$

## Why it works

PROVED. For the intersection ideal J, some power of its radical I satisfies I^ν ⊆ J. Hence the intersection is contained in the thickening. The minimum of local functions is bounded above by ν times the largest positive point proximity plus a constant, including empty support with maximum zero. CITED. Weil function comparisons and archimedean and nonarchimedean linear form bounds enter here. Prop. 4.7 restricts the latter to the connected closure of multiples of a fixed tuple after clearing components, so a nonzero image has positive abelian dimension. One may use κ=1+((r+1)g+1)/g₀ for rank r and smallest positive geometric abelian subvariety dimension g₀.

CHECKED. At most m−1 indices strictly exceed the threshold at each place. A surviving index gives H≤A₀ log(e+H)^κ+B₀. If H>2B₀ then s=log(e+H) satisfies s≤log(e+2A₀)+κ log s. The tangent to log at 2κ yields the displayed bound.

## Limits

Transversality allows ν=1. A positive-dimensional intersection needs a different proximity estimate. At equality in the count, disjoint exceptional sets can exhaust the list. I did not reconstruct the transcendence estimates or algorithms for their constants.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct application. A finite set of simultaneous bad holonomies would be needed in this analogy. Even commuting flat tuples vary continuously modulo conjugation. Failed for that choice.
- Effective Mordell (2026-12-26). ARGUED. The obstacle is obtaining the exceptional-set saving without punctures. This method still needs divisors at infinity.
