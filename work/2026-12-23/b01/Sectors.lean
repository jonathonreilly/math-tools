import Init
open Std Lean Grind

namespace Sectors
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- p is the top probability, z the purity, a the neutral part of the purity.
theorem remainder {p z a d : R} (d0 : 0 ≤ d) (d1 : 100*d ≤ 1)
    (ex : 1-d ≤ z) (top : z ≤ p) (p1 : p ≤ 1)
    (pur : z ≤ p*p+(1-p)*(1-p))
    (neutral : p*p ≤ a) :
    3*(z-a) ≤ d*d*a := by
  have hp : 99 ≤ 100*p := by grind
  have hp0 : 0 ≤ p := by grind
  have e0 : 0 ≤ 1-p := by grind
  have c := OrderedRing.mul_le_mul_of_nonneg_right hp e0
  have id1 : 100*p*(1-p) = 100*p-100*(p*p) := by grind
  have id2 : (1-p)*(1-p) = 1-2*p+p*p := by grind
  have id3 : 99*(1-p) = 99-99*p := by grind
  have small : 9*(1-p) ≤ 5*d := by grind
  have sq : ∀ x y : R, 0 ≤ x → x ≤ y → x*x ≤ y*y := by
    intro x y hx hxy
    exact Std.le_trans (OrderedRing.mul_le_mul_of_nonneg_right hxy hx)
      (OrderedRing.mul_le_mul_of_nonneg_left hxy (Std.le_trans hx hxy))
  have small2 := sq _ _ (by grind) small
  have id4 : 9*(1-p)*(9*(1-p)) = 81*((1-p)*(1-p)) := by grind
  have id5 : 5*d*(5*d) = 25*(d*d) := by grind
  have pp := sq _ _ (by grind) hp
  have id6 : 100*p*(100*p) = 10000*(p*p) := by grind
  have aa : 25 ≤ 27*a := by grind
  have prod := OrderedRing.mul_le_mul_of_nonneg_left aa (OrderedRing.mul_nonneg d0 d0)
  have id7 : d*d*(27*a) = 27*(d*d*a) := by grind
  grind

-- Each rectangular defect is nonnegative. Hence the weighted squares fit in
-- the square of the weighted sum; this applies to weights 8, 4, 2 and 1.
theorem weighted {x y z t : R} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hz : 0 ≤ z) (ht : 0 ≤ t) :
    8*x^2+4*y^2+2*z^2+t^2 ≤ (8*x+4*y+2*z+t)^2 := by
  let u := 8*x+4*y+2*z+t
  have a := OrderedRing.mul_le_mul_of_nonneg_left (show x ≤ u by unfold u; grind) hx
  have b := OrderedRing.mul_le_mul_of_nonneg_left (show y ≤ u by unfold u; grind) hy
  have c := OrderedRing.mul_le_mul_of_nonneg_left (show z ≤ u by unfold u; grind) hz
  have e := OrderedRing.mul_le_mul_of_nonneg_left (show t ≤ u by unfold u; grind) ht
  have eq : u^2 = 8*(x*u)+4*(y*u)+2*(z*u)+t*u := by unfold u; grind
  change _ ≤ u^2
  rw [eq]
  grind

#print axioms remainder
#print axioms weighted
end Sectors
