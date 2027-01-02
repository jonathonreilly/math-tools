import Std

open Lean.Grind Std
namespace Rectangles
variable {R : Type} [CommRing R]

theorem count_weights (a : R) :
    200*(8*(8*a)+4*(16*a)+2*(32*a)+64*a) = 51200*a := by
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem patch_allowance (z0 z1 z2 z3 z4 m : R)
    (h0 : 2*z0-z1 ≤ 2*(8*m)) (h1 : 2*z1-z2 ≤ 2*(16*m))
    (h2 : 2*z2-z3 ≤ 2*(32*m)) (h3 : 2*z3-z4 ≤ 2*(64*m))
    (small : 51200*m ≤ 1) : 100*(16*z0-z4) ≤ 1 := by
  grind

theorem obstruction (w c others : R) (h : 0 ≤ others)
    (tooMuch : 1 < 200*(w*c)) : 1 < 200*(w*c+others) := by
  grind

#print axioms count_weights
#print axioms patch_allowance
#print axioms obstruction
end Rectangles
