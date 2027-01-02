import Init

/- Ordered-ring arithmetic in a fixed-particle variational comparison.
   The analytic facts about states, averaging, and Coulomb forms are
   proved separately in the text or attributed there. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Refill
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- Move (a,b) by (+u,-u) or (-v,+v), with unnormalized weights v,u.
theorem rounding (a b u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    v*(a+u)+u*(a-v) = (u+v)*a ∧
    v*(b-u)+u*(b+v) = (u+v)*b ∧
    v*((a+u)*(b-u))+u*((a-v)*(b+v)) =
      (u+v)*(a*b)-(u+v)*u*v ∧
    v*((a+u)*(b-u))+u*((a-v)*(b+v)) ≤ (u+v)*(a*b) := by
  have hs : 0 ≤ u+v := by grind
  have pos := mul_nonneg (mul_nonneg hs hu) hv
  grind

-- Bound the integral of (1-r/d) on [a,b] inside [0,d],
-- after multiplying by 2d. Deficit is (d-b)^2+a(2d-a).
theorem shell (a b d : R) (ha : 0 ≤ a) (had : a ≤ d) :
    2*d*(b-a)-(b^2-a^2) ≤ d^2 := by
  have h : 0 ≤ 2*d-a := by grind
  have pos := mul_nonneg ha h
  have sq : 0 ≤ (d-b)^2 := sq_nonneg
  grind

-- n = N/x^42, a = integral rho/|r| divided by x^56.
-- Self and averaged pair losses in units x^77 are 2n and a^2/16.
theorem loss (n a : R) (hn : n ≤ 2) (ha : 0 ≤ a) (h : a ≤ 4) :
    32*n + a^2 ≤ 16*5 := by
  have h' : 0 ≤ 4-a := by grind
  have prod := mul_nonneg ha h'
  grind
#print axioms rounding
#print axioms shell
#print axioms loss
end Refill
