import Init

-- With x = K + (v - 2), pair deletion pays exactly x + 1.
theorem pairBudget (x : Nat) :
    ((x+2)*(x+2))/4 = (x*x)/4 + x + 1 := by
  have h : (x+2)*(x+2) = x*x + x*4 + 4 := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_comm 2 x]
    omega
  rw [h]
  omega

theorem liftPair (x cost rest : Nat) (hr : rest ≤ x*x/4)
    (hc : cost ≤ x+1) : rest+cost ≤ (x+2)*(x+2)/4 := by
  rw [pairBudget]
  omega
#print axioms liftPair
