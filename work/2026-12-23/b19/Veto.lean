import Std
open Std Lean.Grind Lean.Grind.OrderedRing

namespace Veto
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- A linear bound on one miss plus its cube, for the coarse observation test. -/
theorem linearPrice (r f : R) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (hf : f*(1+3*(1-r)^2) = r^4) :
    25*(r+r^3) ≤ 4 + 2250*f := by
  let t := 5*r-1
  have h1 : 0 ≤ 1+t := by unfold t; grind
  have h2 : 0 ≤ 4-t := by unfold t; grind
  have h3 : 0 ≤ (795+1715*(1+t))*t^2 := mul_nonneg (by grind) sq_nonneg
  have h4 : 0 ≤ (453+3*(4-t))*t^4 := by
    rw [show t^4 = (t^2)^2 by grind]
    exact mul_nonneg (by grind) sq_nonneg
  have h5 := sq_nonneg (a := 25*t-2)
  have h6 : 0 < 125*(1+3*(1-r)^2) := by
    have := sq_nonneg (a := 1-r)
    grind
  have id : (4+2250*f-25*(r+r^3))*(125*(1+3*(1-r)^2)) =
      (25*t-2)^2 + 8 + (795+1715*(1+t))*t^2 + (453+3*(4-t))*t^4 := by
    unfold t
    grind
  apply Classical.byContradiction
  intro h
  have neq := mul_neg_of_neg_of_pos (show 4+2250*f-25*(r+r^3) < 0 by grind) h6
  rw [id] at neq
  grind

theorem threshold (v s : R) (hv : 25*v ≤ 4+2250*s) (hs : 1501*s ≤ 1) :
    50*v < 11 := by grind

/-- After multiplying one sign by the product of the four side prescriptions,
the unperturbed joint mean is above 1/64. A density change of at most 1/100
preserves strict positive covariance. -/
theorem coarse (a b c d : R) (ha : -1 ≤ 100*a) (ha' : 100*a ≤ 1)
    (hb : -1 ≤ 100*b) (hb' : 100*b ≤ 1)
    (hc : 1 ≤ 64*c) (hd : 100*c ≤ 100*d+1) : a*b < d := by
  have hi := mul_nonneg (show 0 ≤ 1-100*a by grind) (show 0 ≤ 1+100*b by grind)
  have lo := mul_nonneg (show 0 ≤ 1+100*a by grind) (show 0 ≤ 1-100*b by grind)
  grind

theorem fractions : 5^6 < 64*4*2^6 ∧ 96*101 < 10000 := by decide

#print axioms linearPrice
#print axioms threshold
#print axioms coarse
#print axioms fractions
end Veto
