-- Local proofs. No imports from any of the reviewed repositories.
import Init
set_option autoImplicit false

namespace Reading

def walk {S : Type} (step : S → Option S) (s : S) : Nat → Option S
  | 0 => some s
  | n + 1 => (walk step s n).bind step

theorem join {S : Type} (step : S → Option S) (s t : S) (a b : Nat)
    (seg : walk step s a = some t) :
    walk step s (a + b) = walk step t b := by
  induction b with
  | zero => exact seg
  | succ b h =>
    exact congrArg (fun v => Option.bind v step) h

def turn (n : Nat) : Option Nat := if n < 80 then some (2*n+1) else none

theorem first : walk turn 0 3 = some 7 := by decide
theorem second : walk turn 7 4 = some 127 := by decide
theorem checkedRun : walk turn 0 7 = some 127 :=
  (join turn 0 7 3 4 first).trans second
theorem badCheckpoint : walk turn 0 3 ≠ some 8 := by decide
theorem lastFails : walk turn 0 8 = none := by
  exact (join turn 0 127 7 1 checkedRun).trans (by decide)

theorem noCommon : ¬ ∃ g : Bool → Bool,
    ∀ (i x : Bool), g (xor x i) = x := by
  rintro ⟨g,h⟩
  have a : g false = false := h false false
  have b : g false = true := h true true
  exact Bool.false_ne_true (a.symm.trans b)

#print axioms join
#print axioms checkedRun
#print axioms badCheckpoint
#print axioms lastFails
#print axioms noCommon
end Reading
