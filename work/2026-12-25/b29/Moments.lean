import Std

open Std Lean.Grind Lean.Grind.OrderedRing
namespace MomentLoss
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- The second raw moment can lose up to half the old variance plus error.
    q is the guaranteed loss on the mean, c its standard deviation penalty. -/
theorem step (m m' v v' t t' q c err : R)
    (q0 : 0 ≤ q) (q1 : 4*q ≤ 1) (hc : 4*c^2 ≤ q)
    (hm : 0 ≤ m') (hd : m' ≤ m)
    (hl : q*(m-t) - c*v ≤ m-m')
    (hv : 2*(m'^2+v'^2) ≤ 2*m^2+v^2+2*err)
    (ht : 4*t'^2 ≤ t^2) :
    4*(2*m'^2+v'^2+t'^2) + q*(2*m^2+v^2+t^2) ≤
      4*(2*m^2+v^2+t^2) + 4*err := by
  have h0 : 0 ≤ m := by grind
  have h1 := mul_nonneg hm (show 0 ≤ m-m' by grind)
  have h2 := mul_le_mul_of_nonneg_left hl h0
  have h3 := mul_le_mul_of_nonneg_right hc (sq_nonneg (a := m))
  have h4 := sq_nonneg (a := 2*c*m-v)
  have h5 := mul_nonneg q0 (sq_nonneg (a := m-2*t))
  have h6 := mul_nonneg (show 0 ≤ 1-q by grind) (sq_nonneg (a := v))
  have h7 := mul_nonneg (show 0 ≤ 3-5*q by grind) (sq_nonneg (a := t))
  grind

#print axioms step
end MomentLoss
