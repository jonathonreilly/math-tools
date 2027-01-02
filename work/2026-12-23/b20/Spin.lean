import Std

/- Rational and integer parts of the character-channel comparison.
   No statement about a measure or a real logarithm is formalized. -/
namespace Spin

-- Dimension-weighted transition coefficients, after clearing denominators.
theorem balance (n : Rat) :
    n^2*(n+1)*(n+1) = (n+1)^2*n*n := by grind

theorem row (n : Rat) :
    n*(n+1)+n*(n-1) = 2*(n^2-1)+2 := by grind

-- Jensen gap dominates a squared-root remainder after the scalar log estimate.
theorem squareRoot (x y l : Rat) (h : 2*x*(x*l-x+y) ≥ 0) :
    (x-y)^2 ≤ 2*x^2*l - x^2 + y^2 := by grind

-- Resolvent Gram elements, using the smaller of the two indices.
theorem box (m n : Nat) (h : m ≤ n) : m+n-(n-m) = 2*m := by omega

theorem triangular (n : Nat) :
    2*(List.range (n+1)).sum = n*(n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [List.range_succ, List.sum_append, List.sum_singleton]
    grind

-- beta >= 1, L = floor (6 sqrt beta). Separate the inputs which use real analysis.
theorem factor (l b : Rat) (h1 : l*l ≤ 36*b) (h2 : l ≤ 6*b) :
    l*(l+1) ≤ 42*b := by grind

theorem tail (x b : Rat) (hb : 0 < b) (h : 36*b*x ≤ 16*b) : 9*x ≤ 4 := by
  apply Classical.byContradiction
  intro hn
  have g : 0 < 9*x - 4 := by grind
  have := Rat.mul_pos hb g
  grind

theorem reward (gain high low : Rat) (h1 : high+low = 1)
    (h2 : 9*high ≤ 4) (h3 : low ≤ 22*gain) :
    5 ≤ 198*gain ∧ 1 < 40*gain := by grind

theorem restoration (z z0 pin pout : Rat) (m : Rat)
    (hi : z0 = pin*m) (ho : z = pout*m) : z*pin = z0*pout := by grind

#print axioms balance
#print axioms row
#print axioms squareRoot
#print axioms box
#print axioms triangular
#print axioms factor
#print axioms tail
#print axioms reward
#print axioms restoration

end Spin
