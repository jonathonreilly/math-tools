import Init
/- Integer bounds for the Wilson example. Spherical geometry, action comparison,
   conditioning and the limiting argument are hand deductions in Transfer.md. -/
namespace WilsonCap
theorem capRatio : 12 * 3^3 * 36 < 25 * 8^3 := by decide +kernel
theorem reserve (m : Nat) (hm : 4 ≤ m) : 2 * 3002 < 12^m := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hm
  rw [Nat.pow_add]
  have h : 0 < 12^j := Nat.pow_pos (by decide)
  omega
theorem strips (D l₁ l₂ l₃ : Nat) (a : l₁ ≤ 2*D) (b : D ≤ l₂) (c : D ≤ l₃) :
    D*l₁ ≤ 2*(l₂*l₃) := by
  have h := Nat.mul_le_mul_left D a
  rw [Nat.mul_left_comm D 2 D] at h
  exact Nat.le_trans h (Nat.mul_le_mul_left 2 (Nat.mul_le_mul b c))
#print axioms capRatio
#print axioms reserve
#print axioms strips
end WilsonCap
