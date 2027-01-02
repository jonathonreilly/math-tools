import Init
namespace Residual
-- Integer cleared identities only. a,b stand for square roots of masses.
theorem rationalize (a b : Int) :
    (a^2-b^2)^2 - (a-b)^2*(a^2+b^2) = 2*a*b*(a-b)^2 := by
  grind
theorem two_point_spread (u v x y : Int) :
    (u+v)*(u*x^2+v*y^2) - (u*x+v*y)^2 = u*v*(x-y)^2 := by
  grind
theorem affinity_loss (n f : Int) :
    2*n*(n-f) - (n^2-f^2) = (n-f)^2 := by
  grind
theorem rectangle_budget (m z : Nat) (h : 1501*m ≤ z) :
    1500*m ≤ z-m := by omega
theorem total_budget (x y z w s : Nat)
    (a : 1500*x ≤ s) (b : 1500*y ≤ s) (c : 1500*z ≤ s) (d : 1500*w ≤ s) :
    100*(8*x+4*y+2*z+w) ≤ s := by omega
theorem dyadic (u v w x y : Int) :
    16*u-y = 8*(2*u-v)+4*(2*v-w)+2*(2*w-x)+(2*x-y) := by omega
-- A finite test of the quadratic bound versus a linear one at a=b=1/8.
theorem toy : 1501 * 1 ≤ (8:Nat)^4 ∧ 8^2 < (1501:Nat) := by decide +kernel
#print axioms rationalize
#print axioms two_point_spread
#print axioms affinity_loss
#print axioms rectangle_budget
#print axioms total_budget
#print axioms dyadic
#print axioms toy
end Residual
