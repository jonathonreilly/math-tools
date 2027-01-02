import Std

/- Polynomial identities used in the winding-loop obstruction.
   No analytic or lattice declarations are assumed here. -/
namespace Winding
open Lean.Grind
variable {R : Type} [CommRing R]

theorem projectedProduct (a b c d x y z w : R) :
    (4*(a*x+b*y+c*z+d*w)^2 - (a^2+b^2+c^2+d^2)*(x^2+y^2+z^2+w^2)) =
    (a^2-b^2)*(x^2-y^2) + (a^2-c^2)*(x^2-z^2) + (a^2-d^2)*(x^2-w^2)
    + (b^2-c^2)*(y^2-z^2) + (b^2-d^2)*(y^2-w^2) + (c^2-d^2)*(z^2-w^2)
    + 8*(a*b*(x*y)+a*c*(x*z)+a*d*(x*w)+b*c*(y*z)+b*d*(y*w)+c*d*(z*w)) := by
  grind

theorem featurePrice (t : R) :
    (8 + t^2)^2 - 64*t = 16*(t-2)^2 + (t^2)^2 := by grind

theorem squareRootCost (m : Nat) :
    4 * 4 = 16 ∧ (2 * 2)^m = 2^m * 2^m := by
  exact ⟨rfl, Nat.mul_pow 2 2 m⟩

#print axioms projectedProduct
#print axioms featurePrice
#print axioms squareRootCost
end Winding
