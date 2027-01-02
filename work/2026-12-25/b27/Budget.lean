import Std
open Std Lean.Grind
/- Scalar consequences of the Gram, spectral and conditional expectation estimates.
   No Wilson inequality is assumed to have been verified. -/
namespace Slab
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem comparison (j m a c t : R)
    (hJ : j = 1 - 2*c + a*a) (hC : 1 - m ≤ c) (hA : a*a ≤ c)
    (ht : c ≤ t*a) (hP : 1 - m ≥ t^4) :
    j ≤ m ∧ m ≤ 2*j := by
  have hs : 0 ≤ (1-t^2)^2 := OrderedRing.sq_nonneg
  have ha : 0 ≤ (t-a)^2 := OrderedRing.sq_nonneg
  constructor <;> grind

theorem localBudget (j m : R) (hj : 3002*j ≤ 1) (h : m ≤ 2*j) :
    1500*m ≤ 1-m := by grind

theorem fourAxes (p q r s : R)
    (hp : 1500*p ≤ 1) (hq : 1500*q ≤ 1)
    (hr : 1500*r ≤ 1) (hs : 1500*s ≤ 1) :
    100*(8*p+4*q+2*r+s) ≤ 1 := by grind

#print axioms comparison
#print axioms localBudget
#print axioms fourAxes
end Slab
