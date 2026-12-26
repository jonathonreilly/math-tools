import Init

/- Binomial convolution in the Turán comparison for SU(2) spin multipliers.
   The passage from the analytic series to these normalized coefficients
   is a separate hand calculation. -/
namespace SpinCoefficients

def bin : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => bin n (k+1) + bin n k

def total : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => total n f + f n

theorem ts (n : Nat) (f : Nat → Nat) : total (n+1) f = total n f + f n := by
  rw [total]

theorem bs (n k : Nat) : bin (n+1) (k+1) = bin n (k+1) + bin n k := by
  rw [bin]

theorem head (n : Nat) (f : Nat → Nat) :
    total (n+1) f = f 0 + total n (fun i => f (i+1)) := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total, ih, ts n (fun i => f (i+1))]
    omega

theorem split (n : Nat) (f g : Nat → Nat) :
    total n (fun i => f i + g i) = total n f + total n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, ih, ts n f, ts n g]
    omega

theorem outside (n k : Nat) (h : n < k) : bin n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih => cases k with
    | zero => omega
    | succ k => rw [bin, ih (k+1) (by omega), ih k (by omega)]

theorem inside (n k : Nat) (h : k ≤ n) : 0 < bin n k := by
  induction n generalizing k with
  | zero => have : k = 0 := by omega
            subst k
            decide
  | succ n ih => cases k with
    | zero => exact Nat.zero_lt_succ 0
    | succ k =>
      rw [bin]
      have := ih k (by omega)
      omega

def shifted (s t l : Nat) :=
  total (s+1) (fun i => bin s i * bin t (l+i))

theorem next (s t l : Nat) :
    shifted (s+1) t l = shifted s t l + shifted s t (l+1) := by
  let f := fun i => bin s i * bin t (l+i)
  let g := fun i => bin s i * bin t (l+1+i)
  have tail : (fun i => bin (s+1) (i+1) * bin t (l+(i+1))) =
      (fun i => f (i+1) + g i) := by
    funext i
    dsimp [f,g]
    rw [bs s i, Nat.add_mul, show l+1+i = l+(i+1) by omega]
  have remove : total (s+2) f = total (s+1) f := by
    rw [total]
    simp [f, outside s (s+1) (by omega)]
  rw [head (s+1) f] at remove
  unfold shifted
  rw [head (s+1), tail, split]
  have h0 : bin (s+1) 0 = bin s 0 := by simp [bin]
  rw [h0]
  change f 0 + (total (s+1) (fun i => f (i+1)) + total (s+1) g) =
    total (s+1) f + total (s+1) g
  rw [← Nat.add_assoc, remove]

theorem vandermonde (s t l : Nat) : shifted s t l = bin (t+s) (l+s) := by
  induction s generalizing l with
  | zero => simp [shifted, total, bin]
  | succ s ih =>
    rw [next, ih, ih, Nat.add_succ t s, Nat.add_succ l s, bs (t+s) (l+s),
        show l+1+s = l+s+1 by omega, Nat.add_comm]

theorem ratio (n k : Nat) :
    (k+1) * bin n (k+1) + k * bin n k = n * bin n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [bin]
  | succ n ih =>
    cases k with
    | zero =>
      have h := ih 0
      simp [bin] at h
      simp [bin, h]
    | succ k =>
      have h := ih k
      have g := ih (k+1)
      rw [bs n (k+1), bs n k]
      simp only [Nat.mul_add, Nat.succ_mul] at h g ⊢
      omega

theorem center (n : Nat) : bin (n+1+(n+1)) n < bin (n+1+(n+1)) (n+1) := by
  have a := ratio (n+1+(n+1)) n
  have b := inside (n+1+(n+1)) n (by omega)
  apply Nat.lt_of_mul_lt_mul_left (a := n+1)
  rw [Nat.add_mul (n+1) (n+1)] at a
  rw [Nat.succ_mul n (bin (n+1+(n+1)) n)] at a ⊢
  omega

/-- Strict comparison after multiplication by s! (s+2l)! in the
    coefficient of power 2s+2l, valid at every order and l>0. -/
theorem turan (s l : Nat) (hl : 0 < l) :
    shifted s (s+2*l) (l-1) < shifted s (s+2*l) l := by
  rw [vandermonde, vandermonde]
  have h := center (l-1+s)
  rw [show l-1+s+1 = l+s by omega,
      show l+s+(l+s) = s+2*l+s by omega] at h
  exact h

#print axioms vandermonde
#print axioms turan
end SpinCoefficients
