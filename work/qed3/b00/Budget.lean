import Init

namespace Checks
/-- Counts used by the fixed-coordinate paths. At a cut after m of 5 points,
    other coordinates have one free endpoint each. -/
theorem cut (m : Nat) (h : m ≤ 5) :
    16 * (2*m*(5-m)*5^3) * 5 ≤ 192 * 5^4 := by
  have : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 := by omega
  rcases this with h0|h1|h2|h3|h4|h5 <;> subst m <;> decide

/-- Scalar consequences of the transport bound, with energy, squared norm,
    squared block mean and perturbation all in one common unit. -/
theorem spectralBudget (e u b t : Int)
    (h : 5*(u-b) ≤ 192*e) (h1 : b ≤ u) (h2 : e ≤ 16*u)
    (h3 : 0 ≤ b) (h4 : -u ≤ 8*t) (h5 : 8*t ≤ u) :
    u ≤ 2*(25*e + b + t) ∧ 25*e + b + t ≤ 402*u := by omega

/-- Ratio of spectral endpoints ≤ 804 < 29². The upper Chebyshev
    parameter is 28/30 = 14/15. -/
theorem conditionBound : 2 * 402 < (29:Nat)^2 := by decide
theorem firstPower : 5000 * (14:Nat)^125 ≤ 15^125 := by decide
theorem stepRatio : 2 * (5:Nat)^3 < 5000^20 := by decide
theorem budget : 1000 * 2 * 32 * (12*5^4) * 15 * (625:Nat)^3 < 5000^5 := by decide

#print axioms cut
#print axioms spectralBudget
#print axioms conditionBound
#print axioms firstPower
#print axioms stepRatio
#print axioms budget
end Checks
