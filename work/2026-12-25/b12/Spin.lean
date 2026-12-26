import Init

/- Log-concavity removes the spin sum loss. The lemma is stated for natural
numbers. On a finite prefix common rescaling permits positive rationals.
No analytic properties of Bessel functions are imported here. -/
namespace Spin

theorem adjacent (s : Nat → Nat) (a b : Nat) (first : b * s 1 ≤ a * s 0)
    (n : Nat) (pos : ∀ i < n, 0 < s i)
    (lc : ∀ i < n, s i * s (i+2) ≤ s (i+1) * s (i+1)) :
    b * s (n+1) ≤ a * s n := by
  induction n with
  | zero => exact first
  | succ n ih =>
    have prev := ih (fun i hi => pos i (by omega)) (fun i hi => lc i (by omega))
    apply Nat.le_of_mul_le_mul_left _ (pos n (by omega))
    calc
      s n * (b * s (n+2)) = b * (s n * s (n+2)) := by ac_rfl
      _ ≤ b * (s (n+1) * s (n+1)) := Nat.mul_le_mul_left _ (lc n (by omega))
      _ = (b * s (n+1)) * s (n+1) := by ac_rfl
      _ ≤ (a * s n) * s (n+1) := Nat.mul_le_mul_right _ prev
      _ = s n * (a * s (n+1)) := by ac_rfl

theorem geometric (s : Nat → Nat) (a b : Nat) (first : b * s 1 ≤ a * s 0)
    (n : Nat) (pos : ∀ i < n, 0 < s i)
    (lc : ∀ i, i+1 < n → s i * s (i+2) ≤ s (i+1) * s (i+1)) :
    b^n * s n ≤ a^n * s 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have prev := ih (fun i hi => pos i (by omega)) (fun i hi => lc i (by omega))
    have step := adjacent s a b first n (fun i hi => pos i (by omega))
      (fun i hi => lc i (by omega))
    rw [Nat.pow_succ, Nat.pow_succ]
    calc
      b^n * b * s (n+1) = b^n * (b * s (n+1)) := by ac_rfl
      _ ≤ b^n * (a * s n) := Nat.mul_le_mul_left _ step
      _ = a * (b^n * s n) := by ac_rfl
      _ ≤ a * (a^n * s 0) := Nat.mul_le_mul_left _ prev
      _ = a^n * a * s 0 := by ac_rfl

/-- Four spatial volumes. The two time periods can have different budgets.
    All quantities represent nonnegative values on a common integer scale. -/
theorem fourSteps (w v e₀ e₁ e₂ e₃ f₀ f₁ f₂ f₃ : Nat)
    (a : e₀ ≤ w) (b : e₁ ≤ 2*w) (c : e₂ ≤ 4*w) (d : e₃ ≤ 8*w)
    (a' : f₀ ≤ v) (b' : f₁ ≤ 2*v) (c' : f₂ ≤ 4*v) (d' : f₃ ≤ 8*v) :
    let E := 2*(8*e₀ + 4*e₁ + 2*e₂ + e₃)
    let F := 8*f₀ + 4*f₁ + 2*f₂ + f₃
    E ≤ 64*w ∧ F ≤ 32*v := by
  dsimp
  omega

#print axioms geometric
#print axioms fourSteps
end Spin
