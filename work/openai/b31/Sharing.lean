import Std

namespace Sharing
set_option autoImplicit false

-- Lower bound for the recurrence of even moments of a Haar coordinate.
theorem momentRatio (n : Nat) :
    (2*n+4)*(n+1)^2 + n*(n+2) = (2*n+1)*(n+2)^2 := by grind

-- Each block has at most D slots. The tail at maximal label r
-- is bounded by r^(-D). This checks the exponent accounting.
theorem exponent (m d : Nat) (h : m ≤ d) : m+d ≤ 2*d := by omega

theorem cubeStep (d : Nat) (h : 40 ≤ d) : (d+1)^3 ≤ 2*d^3 := by
  have a : 40*(d+1) ≤ 41*d := by omega
  have b := Nat.pow_le_pow_left a 3
  rw [Nat.mul_pow, Nat.mul_pow] at b
  omega

theorem loopBudget (d : Nat) (h : 40 ≤ d) :
    1600*4*24*d^3 < 2^d := by
  induction h with
  | refl => decide
  | @step d h ih =>
    have t := Nat.mul_le_mul_left (1600*4*24) (cubeStep d h)
    rw [Nat.pow_succ 2]
    change 1600*4*24*(d+1)^3 < 2^d*2
    omega

#print axioms momentRatio
#print axioms exponent
#print axioms cubeStep
#print axioms loopBudget
end Sharing
