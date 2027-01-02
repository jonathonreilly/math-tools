import Std

namespace Survey

section Algebra
variable {R : Type} [Lean.Grind.CommRing R]

-- The four missing entries are 12, 21, 34, 43 in that order.
theorem missingBlock (x y z t : R) :
    2 * ((x-z)^2 + (y-t)^2 + (x+t)^2 + (y+z)^2) =
    4 * (x^2 + y^2 + z^2 + t^2) - (x-y+z-t)^2 + (x-y-z+t)^2 := by
  grind

theorem pairedSigns (a b : R) :
    (a + b)^2 + (a - b)^2 = 2 * (a^2 + b^2) := by
  grind

-- The two storage terms on a closed path cancel after summation.
theorem periodicObstruction (d s c : R) (h : d + s - s = c) (hz : d = 0) :
    c = 0 := by
  grind

-- Three sheets at degree three. The loop uses the two nonzero shifts.
theorem sheetShifts (i : Fin 3) :
    i ≠ i+1 ∧ i ≠ i+2 ∧ i+1 ≠ i+2 := by
  revert i
  decide

-- Cubic normalization for the capped product.
theorem capScale (x : R) : 24 * ((4*x)*(3*x)*(3*x)*2) = (12*x)^3 := by
  grind

-- Odd-parity two-rail completion on four open ends.
theorem pairingParity (a b c : Bool)
    (h : (a,b,c) = (true,true,false) ∨ (a,b,c) = (true,false,true) ∨
         (a,b,c) = (false,true,true) ∨ (a,b,c) = (false,false,false)) :
    b = (a ^^ c) := by
  rcases h with h | h | h | h <;> simp_all
end Algebra

-- Arbitrarily scaled natural numerators. D is the global loss numerator,
-- S the common squared-trace denominator, E the sum over eight compressions.
theorem eightBound (D E S : Nat)
    (hframe : D ≤ 2 * E) (hlocal : 3002 * E ≤ S) :
    1500 * D ≤ S - D := by
  omega

theorem uniformBudget (E W S : Nat)
    (hlocal : 12008 * E ≤ W) (hweights : W ≤ 4 * S) :
    3002 * E ≤ S := by
  omega

theorem balancedBudget (E W S : Nat)
    (hlocal : 6004 * E ≤ W) (hweights : W = 2 * S) :
    3002 * E ≤ S := by
  omega

theorem fourShapes (d₀ d₁ d₂ d₃ : Nat)
    (a : d₀ ≤ 1) (b : d₁ ≤ 1) (c : d₂ ≤ 1) (d : d₃ ≤ 1) :
    8*d₀ + 4*d₁ + 2*d₂ + d₃ ≤ 15 := by
  omega

theorem toy : 12008 * (2 * 24016) ≤ (24016 + 1)^2 ∧
    3002 * (2 * 24016) ≤ (24016 + 1)^2 ∧ 1501 * (2 * 1) > (1 + 1)^2 := by
  decide

#print axioms missingBlock
#print axioms pairedSigns
#print axioms periodicObstruction
#print axioms sheetShifts
#print axioms capScale
#print axioms pairingParity
#print axioms eightBound
#print axioms uniformBudget
#print axioms balancedBudget
#print axioms fourShapes
#print axioms toy

end Survey
