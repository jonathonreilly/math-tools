import Std

-- Exact scalar checks only. Inputs involving laws or operators are hypotheses.
namespace TransferChecks

theorem eventBound (q base j trend slope dx cap left : Int)
    (h1 : left + slope * dx ≤ trend) (h2 : q * j - slope * dx ≤ cap)
    (h3 : q * base + cap < left) :
    q * (base + j) < trend := by
  rw [Int.mul_add]
  omega

theorem cycleThreshold (l a r : Rat)
    (ha : 0 ≤ a) (hau : a ≤ 1) (hr : r ≤ 1/2)
    (h : l ≤ a + r * (1-a)) (hc : 3*l*a ≤ 2) :
    l < 8/9 := by
  have t : 0 ≤ (1/2-r)*(1-a) := by exact Rat.mul_nonneg (by grind) (by grind)
  have h1 : 2*l ≤ 1+a := by grind
  apply Classical.byContradiction
  intro bad
  have hh : 8/9 ≤ l := by grind
  have h2 : 7/9 ≤ a := by grind
  have h3 : 0 ≤ (l-8/9)*a := by exact Rat.mul_nonneg (by grind) ha
  grind

theorem budget : 3200 * 4096 * 8^254 < (9:Nat)^254 := by decide
theorem logBudget : 15 * 2 * 100 < (3200:Nat) := by decide
theorem tetrahedron : 3 * 24 = (6:Nat) * 12 := by decide
#print axioms eventBound
#print axioms cycleThreshold
#print axioms budget
#print axioms logBudget
#print axioms tetrahedron
end TransferChecks
