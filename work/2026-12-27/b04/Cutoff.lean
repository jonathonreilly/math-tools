import Std

/- Exact scalar steps of the analytic arguments. The integral, Hilbert space and
   spectral theorems are not premises disguised as Lean conclusions. -/
namespace WilsonChecks

-- Tree count gives 3V+1 unconstrained links. The time length is n+1.
-- Bound the coefficients of log beta and log 2 before passing to the limit.
theorem actionConstants (W n : Nat) (hw : 27 ≤ W) :
    3*(3*(W*(n+1))+1) ≤ 9*(W*n) + 10*W ∧
    9*(W*n) + 6*(3*(W*(n+1))+1) ≤ 27*(W*(n+1)) ∧
    96 * 10 + 27 * 7 < 116 * 10 ∧
    16 * (116+10) < 2500 ∧
    2 * 3^4 * 16 < 14^3 ∧
    50 * 14 = 700 := by
  simp only [Nat.mul_add W n 1, Nat.mul_one]
  refine ⟨?_, ?_, ?_⟩
  · omega
  · omega
  · decide +kernel

-- Each joint-label character retains at least a quarter of its terms.
theorem characterCount (l j : Nat) (h : j ≤ l / 4) :
    l+1 ≤ 4*(l/4+1) ∧ 2*(l-2*j) ≥ l := by omega

-- Factor multiplying W after taking s = 1/(2 sqrt beta).
theorem rotationConstants :
    3*(1 + 16/2) = 27 ∧
    3*(24 + 27) + 2*16 ≤ 12*16 ∧
    16 * 15 < 24 * (15-2) := by decide +kernel

-- Scalar Bernoulli loss in the projection argument, cleared for rational q/p.
theorem powerLoss (p q n : Nat) (h : q ≤ p) :
    p^(n+1) ≤ q^(n+1) + (n+1)*(p-q)*p^n := by
  induction n with
  | zero => simp; omega
  | succ n ih =>
    have r := Nat.mul_le_mul_right p ih
    rw [Nat.add_mul] at r
    have split : q^(n+1)*p = q^(n+2) + q^(n+1)*(p-q) := by
      rw [show n+2 = n+1+1 by rfl, Nat.pow_succ q (n+1), ← Nat.mul_add,
        Nat.add_sub_of_le h]
    rw [split] at r
    have b : q^(n+1) ≤ p^(n+1) := Nat.pow_le_pow_left h (n+1)
    have c := Nat.mul_le_mul_right (p-q) b
    have step : (n+1+1)*(p-q)*p^(n+1) =
        p^(n+1)*(p-q) + (n+1)*(p-q)*p^n*p := by
      rw [Nat.add_mul, Nat.one_mul, Nat.add_mul, Nat.pow_succ p n]
      ac_rfl
    rw [step, Nat.pow_succ p (n+1), ← Nat.add_assoc]
    exact Nat.le_trans r (Nat.add_le_add_right (Nat.add_le_add_left c _) _)

-- At least 27 spatial sites, time D bounded by their number.
theorem timeLoss (k : Nat) : 20000*(27+k) ≤ 4^(27+k) := by
  induction k with
  | zero => decide +kernel
  | succ k ih =>
    rw [← Nat.add_assoc, Nat.pow_succ]
    omega

-- Here z and q are scaled in the same units, w and p in squared units.
-- The assumptions are the one-step trace loss, compressed purity and min-max.
theorem compressedStep (z q w p : Nat)
    (loss : 19999*z ≤ 20000*q) (purity : 1999*q^2 ≤ 2000*p) (mono : p ≤ w) :
    (1999 * 19999^2)*z^2 ≤ (2000 * 20000^2)*w := by
  have square := Nat.mul_le_mul loss loss
  rw [Nat.mul_mul_mul_comm 19999 z 19999 z, Nat.mul_mul_mul_comm 20000 q 20000 q] at square
  simp only [Nat.pow_two] at purity ⊢
  omega

-- A normalized excited sum at most 1/4000 suffices for the compressed purity.
-- For the last line apply log x ≤ x-1 and sum the weights 8,4,2,1.
theorem purityBudget :
    1999*4001^2 ≤ 2000*4000^2 ∧
    (8+4+2+1)*100*(2000*20000^2 - 1999*19999^2) < 1999*19999^2 := by
  decide +kernel

end WilsonChecks
#print axioms WilsonChecks.actionConstants
#print axioms WilsonChecks.characterCount
#print axioms WilsonChecks.rotationConstants
#print axioms WilsonChecks.powerLoss
#print axioms WilsonChecks.timeLoss
#print axioms WilsonChecks.compressedStep
#print axioms WilsonChecks.purityBudget
