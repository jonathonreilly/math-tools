import Std

/- Arithmetic for the rare-event deduction. The inputs concerning
   conditional probability and logarithms are hand arguments. -/
namespace BoxBounds

-- If k >= N/2 then 2^N (49/800)^k <= 2^(-N).
theorem unionCost (N k : Nat) (h : N ≤ 2*k) :
    2^N * 2^N * 49^k ≤ 800^k := by
  have h₁ : 4^N ≤ 4^(2*k) := Nat.pow_le_pow_right (by decide) h
  have h₂ : (784:Nat)^k ≤ 800^k := Nat.pow_le_pow_left (by decide) k
  calc
    2^N * 2^N * 49^k = 4^N * 49^k := by rw [← Nat.mul_pow]
    _ ≤ 4^(2*k) * 49^k := Nat.mul_le_mul_right _ h₁
    _ = 784^k := by rw [Nat.pow_mul, ← Nat.mul_pow]
    _ ≤ 800^k := h₂

-- A concrete count with a common denominator.
theorem rareEvent (N k bad total : Nat) (h : N ≤ 2*k)
    (hu : bad*800^k ≤ total*(2^N*49^k)) : bad*2^N ≤ total := by
  apply Nat.le_of_mul_le_mul_right _ (show 0 < 800^k from Nat.pow_pos (by decide))
  calc
    bad*2^N*800^k = bad*800^k*2^N := by grind
    _ ≤ total*(2^N*49^k)*2^N := Nat.mul_le_mul_right _ hu
    _ = total*(2^N*2^N*49^k) := by grind
    _ ≤ total*800^k := Nat.mul_le_mul_left _ (unionCost N k h)

-- At side D>=3 the removed log mass costs at most 1/8000000.
theorem loss (D : Nat) (h : 3 ≤ D) :
    16 * 8000000 + 1 ≤ 2^(D^3) := by
  have he : 27 ≤ D^3 := Nat.pow_le_pow_left h 3
  exact Nat.le_trans (show 16 * 8000000 + 1 ≤ 2^27 by decide)
    (Nat.pow_le_pow_right (by decide) he)

-- A one-sided bound with a common denominator for the log defects.
theorem target (u v : Nat)
    (h : 8000000*u ≤ 79999*v) : 100*(8000000*u+v) ≤ 8000000*v := by omega

#print axioms unionCost
#print axioms rareEvent
#print axioms loss
#print axioms target
end BoxBounds
