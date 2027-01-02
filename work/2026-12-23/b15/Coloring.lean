import Std

/- Four directions and four colors are pairs of bits. A step in
   direction d toggles parity and adds d to the position label. -/
namespace Coloring
abbrev V := Bool × Bool

def add (x y : V) : V := (x.1 ^^ y.1, x.2 ^^ y.2)
def rotate (x : V) : V := (x.2, x.1 ^^ x.2)
def color (s : V) (p : Bool) (d : V) : V :=
  add s (if p then add (rotate d) d else rotate d)
def distinct (a b c d : V) : Prop :=
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

theorem reverse (s : V) (p : Bool) (d : V) :
    color (add s d) (!p) d = color s p d := by
  rcases s with ⟨_ | _, _ | _⟩ <;> cases p <;>
    rcases d with ⟨_ | _, _ | _⟩ <;> rfl

theorem rainbow (s : V) (p : Bool) (i j : V) (h : i ≠ j) :
    distinct (color s p i) (color s p j)
      (color (add s j) (!p) i) (color (add s i) (!p) j) := by
  revert h
  unfold distinct
  rcases s with ⟨_ | _, _ | _⟩ <;> cases p <;>
    rcases i with ⟨_ | _, _ | _⟩ <;>
    rcases j with ⟨_ | _, _ | _⟩ <;> decide

theorem sideBound : 4 * 25^4 ≤ 5 * 23 * 24^3 := by decide
theorem walkBound : 3 * 18^2 ≤ 2^10 := by decide

#print axioms reverse
#print axioms rainbow
#print axioms sideBound
#print axioms walkBound
end Coloring
