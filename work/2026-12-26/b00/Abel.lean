import Init

namespace Tail

def prefixSum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => prefixSum f n + f n

-- Finite Abel comparison in integer units. a is the signed prefix slack
-- increment and g the decreasing, nonnegative square-root profile.
theorem weighted (a g : Nat → Int) (n : Nat)
    (prefixOK : ∀ i, i ≤ n → 0 ≤ prefixSum a i)
    (decr : ∀ i, i < n → g (i+1) ≤ g i) :
    g n * prefixSum a n ≤ prefixSum (fun i => g i * a i) n := by
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    have prev := ih (fun i h => prefixOK i (by omega)) (fun i h => decr i (by omega))
    have step := Int.mul_le_mul_of_nonneg_right
      (decr n (by omega)) (prefixOK (n+1) (by omega))
    apply Int.le_trans step
    rw [prefixSum, prefixSum, Int.mul_add]
    exact Int.add_le_add_right prev _

theorem charge (a g : Nat → Int) (n : Nat)
    (prefixOK : ∀ i, i ≤ n → 0 ≤ prefixSum a i)
    (decr : ∀ i, i < n → g (i+1) ≤ g i) (last : 0 ≤ g n) :
    0 ≤ prefixSum (fun i => g i * a i) n :=
  Int.le_trans (Int.mul_nonneg last (prefixOK n (Nat.le_refl n)))
    (weighted a g n prefixOK decr)

-- Exact rational checks, with positive denominators cleared.
theorem threshold :
    (27:Nat)^10 > 20000 * 10^10 ∧
    (20000 + 12*16000) * 1501 ≤ 16000 * 20000 ∧
    15 * 100 = 1500 := by decide +kernel

#print axioms charge
#print axioms threshold
end Tail
