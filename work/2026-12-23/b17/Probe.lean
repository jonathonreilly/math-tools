import Init
set_option Elab.async false
namespace Batch17.Probe

/- M k is the kth moment. A segment of k holds with b refresh
   boundaries contributes the expectation of X^k (1-X)^b.
   A segment end touching the observation boundary has no refresh there. -/
def block (M : Nat → Rat) (k : Nat) : Nat → Rat
  | 0 => M k
  | b+1 => block M k b - block M (k+1) b

theorem block_eq {P Q : Nat → Rat} {m : Nat} (eq : ∀ i ≤ m, P i = Q i)
    (k b : Nat) (h : k+b ≤ m) : block P k b = block Q k b := by
  induction b generalizing k with
  | zero => exact eq k h
  | succ b ih =>
    simp only [block]
    rw [ih k (by omega), ih (k+1) (by omega)]

def cost : List (Nat × Nat) → Nat
  | [] => 0
  | (k,b) :: l => max (k+b) (cost l)

def product (M : Nat → Rat) : List (Nat × Nat) → Rat
  | [] => 1
  | (k,b) :: l => block M k b * product M l

theorem product_eq {P Q : Nat → Rat} {m : Nat} (eq : ∀ i ≤ m, P i = Q i)
    (l : List (Nat × Nat)) (h : cost l ≤ m) : product P l = product Q l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    obtain ⟨k,b⟩ := a
    simp only [cost] at h
    simp only [product]
    rw [block_eq eq k b (by omega), ih (by omega)]

/- Probability for a specified refresh pattern and compatible sign word.
   Each refresh has a common normalizing factor. -/
def prob (P : Nat → Rat) (l : List (Nat × Nat)) (n : Nat) : Rat :=
  product P l / (2^(n+1) * (1-P 1)^n)

theorem prob_eq {P Q : Nat → Rat} {m : Nat} (hm : 1 ≤ m)
    (eq : ∀ i ≤ m, P i = Q i) (l : List (Nat × Nat)) (h : cost l ≤ m)
    (n : Nat) : prob P l n = prob Q l n := by
  unfold prob
  rw [product_eq eq l h, eq 1 hm]

def fast (i : Nat) : Rat := 7/15*(1/2)^i + 8/15*(5/16)^i
def slow (i : Nat) : Rat := 56/75*(7/16)^i + 7/30*(1/4)^i + 1/50*(3/4)^i

theorem exampleMatch : ∀ i ≤ 3, fast i = slow i := by
  intro i hi
  have hi' : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases hi' with h|h|h|h <;> subst i <;> decide +kernel

theorem exampleBreak : slow 4 - fast 4 = 7/20480 := by decide +kernel

/- Cleared bounds (1+2177/2^32)^(-2) > 1-1/900000, (63/64)^32 > 1/2. -/
theorem traceNumbers :
    (899999 : Nat)*(2^32 + 2177)^2 < 900000*(2^32)^2 ∧
    (64 : Nat)^32 < 2*63^32 := by decide

#print axioms block_eq
#print axioms product_eq
#print axioms prob_eq
#print axioms exampleMatch
#print axioms exampleBreak
#print axioms traceNumbers
end Batch17.Probe
