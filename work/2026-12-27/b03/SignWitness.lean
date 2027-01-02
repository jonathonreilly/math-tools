import Std

-- E n / D n is the degree n partial sum for exp(1/50).
def D : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*50*D n
def E : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*50*E n + 1

theorem expBound (n : Nat) : 49 * E n + 1 ≤ 50 * D n := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := Nat.mul_le_mul_left ((n+1)*50) ih
    rw [Nat.mul_add, Nat.mul_one, Nat.mul_left_comm ((n+1)*50) 49,
        Nat.mul_left_comm ((n+1)*50) 50] at h
    rw [E, D]
    omega

-- A strictly positive margin after comparison with 1 + (19/50)^2 / 6.
theorem margin : 50 * (6 * 50^2) < 49 * (6 * 50^2 + 19^2) := by decide

theorem signWitness (n : Nat) :
    E n * (6 * 50^2) < D n * (6 * 50^2 + 19^2) := by
  have h := expBound n
  change E n * 15000 < D n * 15361
  omega

#print axioms expBound
#print axioms margin
#print axioms signWitness
