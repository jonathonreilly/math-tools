import Init
open Std Lean.Grind
namespace SchurBudget
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/- Good, mixed and bad quadratic contributions. If the three block norms
   are at most 1/6, the sum is at most one third of the squared norm. -/
theorem twoBlocks (g h gg gh hh : R)
    (a : 6*gg ≤ g^2) (b : 6*gh ≤ g*h) (c : 6*hh ≤ h^2) :
    3*(gg+2*gh+hh) ≤ g^2+h^2 := by
  have := OrderedRing.sq_nonneg (a:=g-h)
  grind

/- The norm of the centered bridge projection is at most t.
   For unit f, B is at least 1-t. The endpoint predictor bounds B above. -/
theorem contraction (x t B : R) (hx : 0 ≤ x)
    (pr : (1+x)*B ≤ 1-x) (b : 1-t ≤ B) :
    (2-t)*x ≤ t := by
  have := OrderedRing.mul_le_mul_of_nonneg_left b (show 0 ≤ 1+x by grind)
  grind

theorem oneThird (x t : R) (hx : 0 ≤ x) (bound : (2-t)*x ≤ t)
    (small : 3*t ≤ 1) : 5*x ≤ 1 := by
  have := OrderedRing.mul_le_mul_of_nonneg_right small hx
  grind

theorem margin : 3000 * 2 ≤ (5:Nat)^6 := by decide

#print axioms twoBlocks
#print axioms contraction
#print axioms oneThird
#print axioms margin
end SchurBudget
