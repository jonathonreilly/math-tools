import Std
namespace Separate

-- After clearing a common denominator, g represents (c_A+c_B)^2, e represents
-- N(A,A), and p/q the full purity. The Gram bound is the first hypothesis.
theorem threshold (e g p q : Int) (he : 0 < e) (hq : 0 < q)
    (gram : q*g ≤ 2*(q+p)*e) (budget : 3001*4*e ≤ 3002*g) :
    1500*q ≤ 1501*p := by
  have h := Int.mul_le_mul_of_nonneg_left budget (Int.le_of_lt hq)
  apply Int.le_of_mul_le_mul_right _ he
  have r : q * (3001*4*e) = 12004*(q*e) := by grind
  have s : q * (3002*g) = 3002*(q*g) := by grind
  have t : 2*(q+p)*e = 2*(q*e)+2*(p*e) := by grind
  rw [r, s] at h
  rw [t] at gram
  rw [Int.mul_assoc, Int.mul_assoc]
  omega

-- On the two supported modes use weights (q-1)/q, 1/q.
-- The single-set test fails even at purity above 1500/1501.
theorem exception :
    let q : Nat := 4096
    1500*q^2 < 1501*((q-1)^2+1) ∧
    199*((q-1)^2+q)^2 < 100*q^2*((q-1)^2+q^2) := by decide +kernel

-- The dyadic telescoping coefficients are exact in any cleared additive scale.
theorem weights (a b c d e : Int) :
    16*a-e = 8*(2*a-b)+4*(2*b-c)+2*(2*c-d)+(2*d-e) := by omega
#print axioms threshold
#print axioms exception
#print axioms weights
end Separate
