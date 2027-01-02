import Std

namespace Midpoint

-- Mass numerators on a common denominator of 80.
def mass (a _b c : Bool) : Nat := if a = c then 11 else 9

theorem left (a b : Bool) : mass a b false + mass a b true = 20 := by
  cases a <;> cases b <;> decide

theorem right (b c : Bool) : mass false b c + mass true b c = 20 := by
  cases b <;> cases c <;> decide

-- Conditional endpoint matrix on denominator 20. Each start has mass 40/80.
def k (a c : Bool) := if a = c then 11 else 9
theorem ends (a c : Bool) :
    mass a false c + mass a true c = 2 * k a c := by
  cases a <;> cases c <;> decide

theorem broken : mass true true true * 40 ≠ 20 * 20 := by decide

def tr := k false false + k true true
def sq (a : Bool) := k a false * k false a + k a true * k true a
def trsq := sq false + sq true

theorem traceRatio : tr ^ 2 * 101 = trsq * 121 ∧ trsq > 0 ∧
    100 * (tr ^ 2 - trsq) > tr ^ 2 := by decide

end Midpoint

-- The local logarithmic cross term for the ordered bridge lattice.
theorem sortCost (a b c d : Int) :
    0 ≤ min a c * min b d + max a c * max b d - a*b - c*d := by
  rcases Int.le_total a c with h | h <;> rcases Int.le_total b d with k | k
  · rw [Int.min_eq_left h, Int.max_eq_right h, Int.min_eq_left k, Int.max_eq_right k]
    omega
  · rw [Int.min_eq_left h, Int.max_eq_right h, Int.min_eq_right k, Int.max_eq_left k]
    have p := Int.mul_nonneg (Int.sub_nonneg.mpr h) (Int.sub_nonneg.mpr k)
    simp only [Int.sub_mul, Int.mul_sub] at p
    omega
  · rw [Int.min_eq_right h, Int.max_eq_left h, Int.min_eq_left k, Int.max_eq_right k]
    have p := Int.mul_nonneg (Int.sub_nonneg.mpr h) (Int.sub_nonneg.mpr k)
    simp only [Int.sub_mul, Int.mul_sub] at p
    omega
  · rw [Int.min_eq_right h, Int.max_eq_left h, Int.min_eq_right k, Int.max_eq_left k]
    omega

-- The two scalar margins after clearing decimal denominators.
theorem shortMargin : 2714175 * (736887286980 - 4000) - 1000000 >
    200004104128 * 10000000 := by decide

#print axioms Midpoint.left
#print axioms Midpoint.right
#print axioms Midpoint.ends
#print axioms Midpoint.broken
#print axioms Midpoint.traceRatio
#print axioms sortCost
#print axioms shortMargin

theorem longMargin : 2714175 * (737163490495 - 5000) -
    10005 * 778213347 * 100 - 100000000 > 20000121006 * 100000000 := by decide
#print axioms longMargin
