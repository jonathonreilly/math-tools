import Std

/- Finite scalar layer for tools/odd-slab.md.
   If fourth powers are rational, clear a single common denominator.
   Each pair gives a lower bound b and the unaccounted excess d.
   A separate upper bound on the total excess may include the top mode. -/
namespace SlabBudget
def sqSum (xs : List (Nat × Nat)) : Nat :=
  match xs with
  | [] => 0
  | (b,d) :: ys => (b+d)^2 + sqSum ys
def visible (xs : List (Nat × Nat)) : Nat :=
  match xs with
  | [] => 0
  | (b,_) :: ys => b^2 + visible ys
def loss (xs : List (Nat × Nat)) : Nat :=
  match xs with
  | [] => 0
  | (_,d) :: ys => d + loss ys

theorem step (b d r t : Nat) (h : b ≤ t) :
    (b+d)^2 + (2*t*r + r^2) ≤ b^2 + (2*t*(d+r) + (d+r)^2) := by
  have h₁ := Nat.mul_le_mul_right d h
  have h₂ : 0 ≤ d*r := Nat.zero_le _
  grind

theorem pack (xs : List (Nat × Nat)) (t : Nat)
    (h : ∀ x ∈ xs, x.1 ≤ t) :
    sqSum xs ≤ visible xs + (2*t*loss xs + (loss xs)^2) := by
  induction xs with
  | nil => simp [sqSum, visible, loss]
  | cons x ys ih =>
    obtain ⟨b,d⟩ := x
    have hb : b ≤ t := h (b,d) (by simp)
    have hrest := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    have hs := step b d (loss ys) t hb
    simp only [sqSum, visible, loss]
    omega

theorem budget (xs : List (Nat × Nat)) (t r u v : Nat)
    (h : ∀ x ∈ xs, x.1 ≤ t) (hr : loss xs ≤ r) (hu : u ≤ v)
    (hb : 3000 * (visible xs + (2*t*r+r^2)) ≤ u^2) :
    3000 * sqSum xs ≤ v^2 := by
  have h₁ := pack xs t h
  have h₂ := Nat.mul_le_mul_left (2*t) hr
  have h₃ := Nat.pow_le_pow_left hr 2
  have h₄ := Nat.pow_le_pow_left hu 2
  omega

theorem exampleNew : 3000 * (1024 : Nat)^2 ≤ (16^4)^2 := by decide
theorem exampleOld :
    (16 : Nat)^2 + 1024 = 5 * 16^2 ∧
    16^4 + 1024 = 65 * 1024 ∧ 25*64-65 = 1535 ∧
    3001 * 1535^4 > 128^4 := by decide
theorem fourAxes (a b c d k : Nat)
    (ha : 1500*a ≤ k) (hb : 1500*b ≤ k)
    (hc : 1500*c ≤ k) (hd : 1500*d ≤ k) :
    100*(8*a+4*b+2*c+d) ≤ k := by omega

/- Same full short trace at rank one, equal mass split or concentrated. -/
theorem twoTails :
    (81 : Nat) + 1 + 1 = 81 + 2 ∧
    3000 * (1^2 + 1^2 : Nat) ≤ 81^2 ∧
    3000 * (2^2 : Nat) > 81^2 ∧
    (81 : Nat)^2 ≤ 2997 * 2^2 ∧ (2 : Nat)^2 ≤ 81^2 := by decide

#print axioms step
#print axioms pack
#print axioms budget
#print axioms exampleNew
#print axioms exampleOld
#print axioms fourAxes
#print axioms twoTails
end SlabBudget
