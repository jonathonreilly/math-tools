import Init
open Std Lean Grind
open OrderedRing

namespace Returns
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- b = T^D(z,z), d and e are the two shorter returns.
-- Use u = ||T||^(D-h), v = ||T||^h, w = Tr(T^(2D)).
theorem split (b d e u v w : R) (hb : 0 ≤ b)
    (left : b ≤ u*d) (right : b ≤ v*e) (top : (u*v)^2 ≤ w) :
    b^4 ≤ w*(d*e)^2 := by
  have hud : 0 ≤ u*d := by grind
  have h₁ := mul_le_mul_of_nonneg_right left hb
  have h₂ := mul_le_mul_of_nonneg_left right hud
  have h₃ : b^2 ≤ u*v*(d*e) := by grind
  have hx := sq_nonneg (a := b)
  have hy : 0 ≤ u*v*(d*e) := by grind
  have h₄ := mul_le_mul_of_nonneg_left h₃ hx
  have h₅ := mul_le_mul_of_nonneg_right h₃ hy
  have h₆ := mul_le_mul_of_nonneg_right top (sq_nonneg (a := d*e))
  grind

-- r is trace purity, p the neutral weight, s the neutral contribution
-- to purity. The two trace inequalities are analytic premises.
theorem neutral_average (r p s : R) (large : 1 ≤ 2*r)
    (sector : r ≤ p) (unit : p ≤ 1) (tail : r - s ≤ (1-p)^2) :
    p*r ≤ s := by
  have h := mul_nonneg (show 0 ≤ 1-p by grind) (show 0 ≤ r-(1-p) by grind)
  grind

-- A single twisted trace t controls r via the two parity sectors.
theorem flux_cut (r t x y : R) (mass : x + y = 1) (twist : x - y = t)
    (blocks : r ≤ x^2 + y^2) : 2*r ≤ 1 + t^2 := by
  have identity : 2 * (x^2+y^2) = (x+y)^2 + (x-y)^2 := by grind
  rw [mass, twist] at identity
  have one : (1:R)^2 = 1 := by grind
  rw [one] at identity
  grind

#print axioms split
#print axioms neutral_average
#print axioms flux_cut
end Returns
