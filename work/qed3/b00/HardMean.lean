import Init

namespace Checks

/-- Integer-unit consequence of gamma >= 1/4 in dimension four at l=5.
    u is squared norm, e the bond energy, t the form error. -/
theorem hardMean (u e t : Int) (hE : 5*u ≤ 3072*e)
    (hi : e ≤ 16*u) (ht : -u ≤ 128*t) (ht' : 128*t ≤ u) :
    u ≤ 32*(25*e+t) ∧ 25*e+t ≤ 401*u := by omega

theorem hardCondition : (32:Nat)*401 < 115^2 := by decide
theorem hardPower : 40000 * (57:Nat)^625 ≤ 58^625 := by
  rw [show (625:Nat) = 125 * 5 by decide, Nat.pow_mul, Nat.pow_mul]
  decide
theorem hardRatio : 2 * (5:Nat)^3 < 40000^20 := by decide
theorem hardBudget : 100000 * 2 * 32 * (12*5^4) * 58 * (3125:Nat)^3 < 40000^5 := by decide

#print axioms hardMean
#print axioms hardCondition
#print axioms hardPower
#print axioms hardRatio
#print axioms hardBudget
end Checks
