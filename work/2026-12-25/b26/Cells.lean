import Std
set_option autoImplicit false
namespace Cells

-- d is the true denominator. r is the exact half-difference,
-- s its harmonic approximation. This just uses |r| ≤ d and e ≤ d.
theorem squareError (r s e d : Rat)
    (lo : -d ≤ r) (hi : r ≤ d) (el : -e ≤ s-r) (eu : s-r ≤ e) (ed : e ≤ d) :
    -3*e*d ≤ s^2-r^2 ∧ s^2-r^2 ≤ 3*e*d := by
  have en : 0 ≤ e := by grind
  have lowSum : -3*d ≤ s+r := by grind
  have highSum : s+r ≤ 3*d := by grind
  have l := Rat.mul_le_mul_of_nonneg_left lowSum en
  have u := Rat.mul_le_mul_of_nonneg_left highSum en
  by_cases h : 0 ≤ s+r
  · have := Rat.mul_le_mul_of_nonneg_right el h
    have := Rat.mul_le_mul_of_nonneg_right eu h
    grind
  · have hn : 0 ≤ -(s+r) := by grind
    have := Rat.mul_le_mul_of_nonneg_right el hn
    have := Rat.mul_le_mul_of_nonneg_right eu hn
    grind

-- c is the fitted value at the cell centre. a and t are the true
-- and fitted loss integrands. h is the exact denominator at the centre.
theorem enclosure (r s e d h c a t : Rat)
    (hd : 0 < d) (lo : -d ≤ r) (hi : r ≤ d)
    (el : -e ≤ s-r) (eu : s-r ≤ e) (ed : e ≤ d)
    (dl : 8*d ≤ 9*h) (du : 8*h ≤ 9*d)
    (cl : 8*h ≤ 9*c) (cu : 9*c ≤ 10*h)
    (ha : d*a = r^2) (ht : c*t = s^2) (tn : 0 ≤ t) :
    64*t ≤ 81*(a+3*e) ∧ 4*a ≤ 5*t+12*e := by
  obtain ⟨l,u⟩ := squareError r s e d lo hi el eu ed
  have := Rat.mul_le_mul_of_nonneg_right (show 64*d ≤ 81*c by grind) tn
  have := Rat.mul_le_mul_of_nonneg_right (show 4*c ≤ 5*d by grind) tn
  constructor
  · refine Rat.le_of_mul_le_mul_left ?_ hd
    grind
  · refine Rat.le_of_mul_le_mul_left ?_ hd
    grind

theorem sufficient (test loss grid err : Rat)
    (ht : 4000*test ≤ 1) (hg : 100000*grid ≤ 1)
    (he : 100000*err ≤ 1) (hl : 2*loss ≤ 5*test+4*(grid+err)) :
    1501*loss ≤ 1 := by grind

theorem rejection (test loss err w : Rat) (hw : 0 ≤ w)
    (hl : 64*test ≤ 81*(loss+err))
    (ht : 81 < 100*w*(64*test-81*err)) :
    1 < 100*w*loss := by
  have := Rat.mul_le_mul_of_nonneg_left hl hw
  grind

#print axioms squareError
#print axioms enclosure
#print axioms sufficient
#print axioms rejection
end Cells
