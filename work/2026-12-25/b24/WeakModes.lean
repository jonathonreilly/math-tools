import Std

/- Take an eigenvalue pair 3/8, 1/8 and N^4 copies of the same
   pair divided by N. Traces of twelfth powers are in units 8^(-12).
   Each 2 by 2 block has diagonal entries 2/8 before scaling. -/

theorem twelfthWeight (N : Nat) :
    (N^4 + 1*N^12) = (1 + N^8)*N^4 := by
  rw [Nat.add_mul, Nat.one_mul, Nat.one_mul, ← Nat.pow_add]

theorem squareWeight (N : Nat) :
    (N^4 + 1*N^2) = (1 + N^2)*N^2 := by
  rw [Nat.add_mul, Nat.one_mul, ← Nat.pow_add, Nat.add_comm]

theorem uniformPass (N : Nat) (h : 1 ≤ N) :
    3000 * (1 + N^8) * (3^12 + 1^12) ≤ 8^12 * N^8 := by
  have hp : 1 ≤ N^8 := by
    have ht := Nat.pow_le_pow_left h 8
    simpa using ht
  omega

theorem mixedCostFails (N : Nat) (h : 7 ≤ N) :
    8^12 < 3000 * (1 + N^2) * (3^12 + 1^12 - 2*2^12) := by
  have hp : 49 ≤ N^2 := Nat.pow_le_pow_left h 2
  omega

#print axioms twelfthWeight
#print axioms squareWeight
#print axioms uniformPass
#print axioms mixedCostFails
