import Init

/- The scalar end of the four-slice comparison. The two analytic
   inequalities are hypotheses. This file contains no Wilson estimate. -/
open Std Lean.Grind
namespace Quarter
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

theorem square_le {x y : R} (hx : 0 ≤ x) (h : x ≤ y) : x^2 ≤ y^2 := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_left h hx
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_right h (Std.le_trans hx h)
  grind

theorem tailBound {a b d : R}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : 15*a ≤ 1) (hb' : 15*b ≤ 1)
    (htail : d ≤ (a+b)^4) : 50625*d ≤ 16 := by
  have hs := square_le (x := 15*(a+b)) (y := 2) (by grind) (by grind)
  have ht := square_le OrderedRing.sq_nonneg hs
  grind

theorem oneAxis {d h : R}
    (hd : 50625*d ≤ 16) (hh : 0 ≤ h) (hlog : h*(1-d) ≤ 2*d) :
    50609*h ≤ 32 := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_left hd hh
  grind

theorem fourAxes (z₀ z₁ z₂ z₃ z₄ : R)
    (h₀ : 50609*(2*z₀-z₁) ≤ 32) (h₁ : 50609*(2*z₁-z₂) ≤ 32)
    (h₂ : 50609*(2*z₂-z₃) ≤ 32) (h₃ : 50609*(2*z₃-z₄) ≤ 32) :
    100*(16*z₀-z₄) ≤ 1 := by
  grind

def trace4 (a b c : Nat) := (a^2+b^2)^2+2*(a*b+b*c)^2+(b^2+c^2)^2

theorem exampleCounts :
    trace4 16 3 1 = 75527 ∧
    15^4 * 1^4 < trace4 16 3 1 ∧
    trace4 16 3 1 < 10*(trace4 16 3 1 - 16^4) := by
  decide

#print axioms square_le
#print axioms tailBound
#print axioms oneAxis
#print axioms fourAxes
#print axioms exampleCounts
end Quarter
