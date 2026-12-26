import Std

/- All entries are scaled by top m. The omitted zero in B contributes
   nothing in positive degrees. There are nine eigenvalues on each side. -/
namespace TraceTest
def top (m : Nat) := 4*(m+1)
def A (m n : Nat) := top m ^ n + 4*m^n + 4*(3*m)^n
def B (m n : Nat) := top m ^ n + 6*(2*m)^n + (4*m)^n + 0^n

theorem coincidence (m : Nat) :
    A m 0 = B m 0 ∧ A m 1 = B m 1 ∧ A m 2 = B m 2 ∧ A m 3 = B m 3 ∧
    B m 4 = A m 4 + 24*m^4 := by
  unfold A B
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> grind

theorem separation (m : Nat) :
    4*(3*m) < 3*top m ∧ 4*m < top m ∧ top m - 4*m = 4 ∧ top m = 4*m+4 := by
  unfold top
  omega

theorem lateSmall (m : Nat) : 2000 * A m 32 ≤ 2001 * top m ^ 32 := by
  have hm : m^32 ≤ (m+1)^32 := Nat.pow_le_pow_left (Nat.le_succ m) 32
  have hc : 2000 * (4 + 4 * 3^32) ≤ (4:Nat)^32 := by decide
  have hh := Nat.mul_le_mul hc hm
  unfold A top
  rw [Nat.mul_pow, Nat.mul_pow]
  omega

private theorem cancel (x y : Nat)
    (hp : 100^32 * x ≤ 101^32 * y) : 2*x ≤ 3*y := by
  apply Nat.le_of_mul_le_mul_left (show 100^32 * (2*x) ≤ 100^32 * (3*y) from ?_) (by decide)
  omega

theorem lateLarge (m : Nat) (h : 100 ≤ m) :
    2 * top m ^ 32 ≤ 3 * (4*m)^32 := by
  have hp := Nat.pow_le_pow_left (show 100 * top m ≤ 101 * (4*m) by unfold top; omega) 32
  rw [Nat.mul_pow, Nat.mul_pow 101] at hp
  exact cancel _ _ hp

#print axioms coincidence
#print axioms separation
#print axioms lateSmall
#print axioms lateLarge
end TraceTest
