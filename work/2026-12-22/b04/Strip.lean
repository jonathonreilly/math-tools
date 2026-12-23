import Init

/- A dual cut where the proposed and true labels disagree on each edge.
   none means erased, some true means that the retained relation is wrong.
   Flipping on the far side of the cut restores the true relation there. -/
namespace Strip

abbrev Cut := List (Option Bool)

def cost (flipped : Bool) : Cut → Nat
  | [] => 0
  | none :: xs => cost flipped xs
  | some bad :: xs => (if bad == flipped then 1 else 0) + cost flipped xs

def paid : Cut → Nat
  | [] => 0
  | none :: xs => paid xs
  | some _ :: xs => 1 + paid xs

def errors : Cut → Nat
  | [] => 0
  | some true :: xs => 1 + errors xs
  | _ :: xs => errors xs

theorem counts (xs : Cut) :
    cost false xs + errors xs = paid xs ∧ cost true xs = errors xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    cases x with
    | none => exact ih
    | some b =>
      cases b <;> simp [cost, paid, errors] <;> omega

theorem witness (xs : Cut) (off : Nat)
    (minimal : off + cost false xs ≤ off + cost true xs) :
    paid xs ≤ 2 * errors xs := by
  have := counts xs
  omega

def eraseMask (mask value : Bool) : Bool := mask != value

theorem flip_component (a b c : Bool) :
    eraseMask (!a) (!b) = eraseMask a b ∧
    eraseMask (!a) (!c) = eraseMask a c := by
  cases a <;> cases b <;> cases c <;> decide

theorem eight_classes (xs : Cut) (off m : Nat)
    (minimal : off + cost false xs ≤ off + cost true xs)
    (cap : errors xs ≤ 8*m) : paid xs ≤ 16*m := by
  have := witness xs off minimal
  omega

#print axioms counts
#print axioms witness
#print axioms flip_component
#print axioms eight_classes
end Strip
