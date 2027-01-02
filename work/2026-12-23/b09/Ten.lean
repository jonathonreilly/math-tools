import Std
/- The sharper estimate. x is the largest excited ratio at short time,
   b the sum of excited ratios, c the sum of their squares, t the sum
   of their tenth powers, d the long-period logarithmic defect. -/
open Lean.Grind
section
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

theorem geometric (z : R) (hz : 0 ≤ z) : 16 * z^8 * (1-z) ≤ 1 := by
  have h₂ := OrderedRing.sq_nonneg (a := z)
  have h₃ := OrderedRing.mul_nonneg h₂ hz
  have hp : 0 ≤ 4*z^3 + 3*z^2 + 2*z + 1 := by grind
  have he := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := z-1)) hp
  have h : 4*z^4*(1-z) ≤ 1-z^4 := by grind
  have h₄ : 0 ≤ z^4 := by
    have := OrderedRing.sq_nonneg (a := z^2)
    grind
  have hh := OrderedRing.mul_le_mul_of_nonneg_right h h₄
  have hs := OrderedRing.sq_nonneg (a := 2*z^4-1)
  grind

theorem amplifyTen (x b c t d : R) (hx : 0 ≤ x) (hc : c ≤ x*b)
    (hcut : 2*x*(1+b) ≤ 1+c) (ht : t ≤ x^9*b) (hd : d ≤ 2*t) :
    4096*t ≤ 1 ∧ 4096*d ≤ 2 := by
  have hb : x*b ≤ 1-2*x := by grind
  have h₈ : 0 ≤ x^8 := by
    have := OrderedRing.sq_nonneg (a := x^4)
    grind
  have h := OrderedRing.mul_le_mul_of_nonneg_left hb h₈
  have h₂ := geometric (2*x) (by grind)
  grind

end
#print axioms geometric
#print axioms amplifyTen
