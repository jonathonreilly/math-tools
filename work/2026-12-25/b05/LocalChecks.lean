import Std

/- Integer labels for (ε,t) = 00,10,01,11. The four-vector reduction
   is a hand argument. This checks the two residual inequalities uniformly. -/
inductive DigitBox where
  | zero | first | second | both
  deriving DecidableEq
namespace DigitBox
def val (m : Nat) : DigitBox → Nat
  | zero => 0
  | first => m+1
  | second => m-1
  | both => 2*m-2
def flip (m : Nat) : DigitBox → Nat
  | zero => 1
  | first => m
  | second => m-2
  | both => 2*m-1
def swap : DigitBox → DigitBox
  | zero => zero
  | first => second
  | second => first
  | both => both
theorem opposite (m : Nat) (hm : 4 ≤ m) (r s : DigitBox)
    (h : val m r + flip m s ≤ 2*m-2)
    (k : flip m r.swap + val m s.swap ≤ 2*m-2) :
    (r = zero ∨ s = zero) ∧ r ≠ both ∧ s ≠ both := by
  cases r <;> cases s <;> simp [swap, val, flip] at * <;> omega
theorem parallelEven (m : Nat) (r s : DigitBox)
    (hr : r = zero ∨ r = both) (hs : s = zero ∨ s = both)
    (h : val m r + 1 + val m s ≤ 2*m-2) :
    r = zero ∧ s = zero := by
  rcases hr with rfl | rfl <;> rcases hs with rfl | rfl <;>
    simp [val] at * <;> omega
end DigitBox

#print axioms DigitBox.opposite
#print axioms DigitBox.parallelEven
