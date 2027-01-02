-- Arithmetic in the four-dimensional directional-to-cubic hand argument.
-- The decay envelope is L_n >= (379*s + 36*n)/(100*s).
-- The source transfer inequalities and the calculus are not assumed as Lean facts.

def budget (s n : Nat) : Nat := 379*s + 36*n

theorem budgetStep (s n : Nat) (hn : n ≥ 100) :
    budget s (n+1) * n^2 + 375*s*(n+1) ≤ budget s n * n * (n+1) := by
  have h : 375 ≤ 4*n := by omega
  have h' := Nat.mul_le_mul_right s h
  unfold budget
  grind

-- Rational lower bound inputs with a fixed common scale.
theorem integerBarrier (s m : Nat) (hs : 100 ≤ s) (x : Nat → Nat)
    (base : m*(415*s) ≤ x s)
    (step : ∀ n, s ≤ n → m*budget s n ≤ x n →
      x n * n * (n+1) ≤ x (n+1)*n^2 + m*(375*s*(n+1)))
    (n : Nat) (hn : s ≤ n) : m*budget s n ≤ x n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  clear hn
  induction k with
  | zero =>
    have e : budget s s = 415*s := by unfold budget; omega
    rw [Nat.add_zero, e]
    exact base
  | succ k ih =>
    let n := s + k
    have hn : s ≤ n := Nat.le_add_right s k
    have a := Nat.mul_le_mul_left m (budgetStep s n (Nat.le_trans hs hn))
    rw [Nat.mul_add, ← Nat.mul_assoc m (budget s (n+1)) (n^2),
        ← Nat.mul_assoc m (budget s n * n) (n+1), ← Nat.mul_assoc m (budget s n) n] at a
    have b := Nat.mul_le_mul_right (n+1) (Nat.mul_le_mul_right n ih)
    have c := step n hn ih
    have d := Nat.le_of_add_le_add_right (Nat.le_trans a (Nat.le_trans b c))
    have h : 0 < n := by omega
    exact Nat.le_of_mul_le_mul_right d (Nat.pow_pos h)

theorem barrierEnd (s : Nat) : budget s (12*s) = 811*s := by unfold budget; omega

-- ln 2 from the odd series at z = 1/3, with a geometric majorant.
theorem logSeries : 415 * 1215 < 100*6*2*(405+15+1) ∧
    10 * 2*(8*9+3) < 7*(8*27) := by decide +kernel

theorem derivativePrices :
    187 * 33 * 1025 < 100 * 2 * 31 * 1024 ∧
    100 * 2 * (320+35) < 222 * 320 ∧ 4 * 222 < 5 * 187 := by decide +kernel

theorem physicalThreshold : 3000 * 100 * 1000^8 < 111 * 2718^8 := by decide +kernel

theorem fullTelescope (a b c d e : Int) :
    16*a - e = 8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) := by omega

#print axioms budgetStep
#print axioms integerBarrier
#print axioms barrierEnd
#print axioms logSeries
#print axioms derivativePrices
#print axioms physicalThreshold
#print axioms fullTelescope
