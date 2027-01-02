import Init

namespace Blocks

-- A finite ordered list of real-part estimates after clearing denominators.
-- g bounds a signed Gram entry, w is the nonnegative contact majorant.
structure Contact where
  g : Int
  x : Int
  y : Int
  w : Int
  pos : 0 ≤ w
  bound : g ≤ w*x*y

def lhs (a : Contact) := a.w*a.x^2
def rhs (a : Contact) := a.w*a.y^2

theorem charge (l : List Contact) :
    2*(l.map Contact.g).sum ≤ (l.map lhs).sum + (l.map rhs).sum := by
  induction l with
  | nil => decide
  | cons a l ih =>
    have h := Int.mul_nonneg a.pos (Int.sq_nonneg (a.x-a.y))
    have he : a.w*(a.x-a.y)^2 = lhs a + rhs a - 2*(a.w*a.x*a.y) := by
      unfold lhs rhs
      grind
    have hb := a.bound
    simp only [List.map_cons, List.sum_cons]
    omega

theorem schur (l : List Contact) (M : Int)
    (hl : (l.map lhs).sum ≤ M) (hr : (l.map rhs).sum ≤ M) :
    (l.map Contact.g).sum ≤ M := by
  have h := charge l
  omega

-- For any finite cutoff choose a common unit L divisible by the needed
-- cubes. r k = L/k^3. b k is bounded by L/k^4.
theorem step (k L a b c : Nat) (hk : 0 < k) (ha : a*k^3 = L)
    (hb : b*(k+1)^3 = L) (hc : c*(k+1)^4 ≤ L) : 3*c + b ≤ a := by
  have aux : c*(k+1) ≤ b := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (show 0 < k+1 by omega) (n := 3))
    calc
      _ = c*(k+1)^4 := by grind
      _ ≤ L := hc
      _ = (k+1)^3*b := by rw [Nat.mul_comm, hb]
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos hk (n := 3))
  calc
    _ = 3*(c*k^3) + b*k^3 := by grind
    _ ≤ b*(k+1)^3 := by
      have h₂ := Nat.mul_le_mul_left (3*k^2+3*k+1) aux
      have h₃ : (3*k^2+3*k+1)*(c*(k+1)) = 3*(c*k^3)+c*(6*k^2+4*k+1) := by grind
      have he : b*(k+1)^3 = b*k^3 + (3*k^2+3*k+1)*b := by grind
      omega
    _ = L := hb
    _ = k^3*a := by rw [Nat.mul_comm, ha]

def partialSum (b : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => partialSum b n + b (n+1)

theorem calibration (b r : Nat → Nat) (L N : Nat) (hn : 0 < N)
    (hr : ∀ k, 0 < k → k ≤ N → r k * k^3 = L)
    (hb : ∀ k, 0 < k → k ≤ N → b k * k^4 ≤ L) :
    3000 * partialSum b N ≤ 4^6 * L := by
  suffices h : 3 * partialSum b N + r N ≤ 4 * L by omega
  induction N with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero =>
      have h₁ := hr 1 (by decide) (by decide)
      have h₂ := hb 1 (by decide) (by decide)
      simp [partialSum] at h₁ h₂ ⊢
      omega
    | succ k =>
      have h := ih (by omega) (fun j h h' => hr j h (by omega))
        (fun j h h' => hb j h (by omega))
      have h' := step (k+1) L _ _ _ (by omega) (hr _ (by omega) (by omega))
        (hr _ (by omega) (by omega)) (hb _ (by omega) (by omega))
      rw [partialSum]
      omega

#print axioms schur
#print axioms calibration
end Blocks
