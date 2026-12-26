import Std
/- Arithmetic certificates for the normalized guard bound and two-state
   example. Hellinger comparison and integral inequalities are by hand. -/
namespace Guard
-- Multiplying by 1500*den, the log bound 2(t+d)/(1-t) is <= 1/1500.
theorem loss (t d den : Nat) (h : 3001*(t+d) ≤ den) :
    1500*2*(t+d)+t ≤ den := by omega
theorem weights : (8+4+2+1)*100 = 1500 := by decide

-- For uniform binary endpoints with correlation 9/41 the one-cell
-- collision is 1+(9/41)^2. Check both sides with denominators cleared.
theorem bridge :
    41^2 + 9^2 = 1762 ∧
    41^4 * 6724 ≤ 6562 * 1762^2 ∧
    2*41^2 * 6562 + 9^2 * 6724 = 2*41^2 * 6724 := by decide +kernel

-- Equality family on n equiprobable states, mass t/d on copied atoms.
theorem collision (n t d : Int) :
    (d+(n-1)*t)^2 + (n-1)*(d-t)^2 = n*(d^2+(n-1)*t^2) := by grind

-- Quadratic certificate for the finite optimization after weighting
-- two trial densities D,H. The final nonnegative term is a square.
theorem tangent (u v : Int) : v^2 = u^2 + 2*u*(v-u) + (v-u)^2 := by grind
#print axioms loss
#print axioms weights
#print axioms bridge
#print axioms collision
#print axioms tangent
end Guard
