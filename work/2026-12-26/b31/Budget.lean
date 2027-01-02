import Std

open Lean.Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
theorem sharedBudget (e h a x y p q high : R)
    (ha : 0 ≤ a) (hb : a ≤ 1)
    (total : p + q ≤ e*x) (ret : p ≤ h*x) (other : high ≤ e*y) :
    p + a*q + high ≤ (h+a*(e-h))*x + e*y := by
  have u := OrderedRing.mul_le_mul_of_nonneg_left total ha
  have v := OrderedRing.mul_le_mul_of_nonneg_left ret (OrderedAdd.sub_nonneg_iff.mpr hb)
  grind

theorem exclusion (e h a d x y c : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y)
    (lo : h + a*(e-h) ≤ d) (hi : 3*e ≤ a*(1+2*d))
    (left : 3*d*x + a*(1+2*d)*y < 3*c)
    (right : c ≤ (h+a*(e-h))*x + e*y) : False := by
  have u := OrderedRing.mul_le_mul_of_nonneg_right lo hx
  have v := OrderedRing.mul_le_mul_of_nonneg_right hi hy
  grind

#print axioms sharedBudget
#print axioms exclusion
