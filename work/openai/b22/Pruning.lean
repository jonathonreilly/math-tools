import Std

/- A binary hierarchy of absolute signed sums with endpoint budgets.
   Artificial binary joins may encode nodes of any finite degree.
   The root budget can be reduced without violating any descendant cap. -/
namespace Pruning

inductive Tree where
  | tip (mass signedSum : Rat)
  | fork (left right : Tree)

def signed : Tree → Rat
  | .tip _ s => s
  | .fork a b => signed a + signed b

def mass : Tree → Rat
  | .tip m _ => m
  | .fork a b => mass a + mass b

def cap (t : Tree) := max (signed t) (-signed t)

def Valid : Tree → Prop
  | .tip m s => max s (-s) ≤ m
  | .fork a b => Valid a ∧ Valid b

/-- Trees of retained masses, constrained at every vertex. -/
inductive Kept : Tree → Rat → Prop where
  | tip {m s k : Rat} (lo : 0 ≤ k) (hi : k ≤ m) (bound : k ≤ max s (-s)) :
      Kept (.tip m s) k
  | fork {a b : Tree} {u v : Rat} (left : Kept a u) (right : Kept b v)
      (bound : u + v ≤ cap (.fork a b)) : Kept (.fork a b) (u + v)

theorem cap_nonneg (a : Tree) : 0 ≤ cap a := by
  unfold cap
  grind

theorem fork_cap (a b : Tree) : cap (.fork a b) ≤ cap a + cap b := by
  simp only [cap, signed]
  grind

theorem prune (a : Tree) (h : Valid a) (k : Rat) (lo : 0 ≤ k) (hi : k ≤ cap a) :
    Kept a k := by
  induction a generalizing k with
  | tip m s =>
    change max s (-s) ≤ m at h
    change k ≤ max s (-s) at hi
    exact .tip lo (by grind) hi
  | fork a b ia ib =>
    change Valid a ∧ Valid b at h
    have ha := cap_nonneg a
    have hb := cap_nonneg b
    have ht := fork_cap a b
    let u := min k (cap a)
    have left := ia h.1 u (by unfold u; grind) (by unfold u; grind)
    have right := ib h.2 (k-u) (by unfold u; grind) (by unfold u; grind)
    have eq : u + (k-u) = k := by grind
    exact eq ▸ Kept.fork left right (by grind)

theorem retained (a : Tree) (h : Valid a) : Kept a (cap a) :=
  prune a h _ (cap_nonneg a) Rat.le_refl

theorem cost (a : Tree) (k : Rat) (h : Kept a k) : 0 ≤ k ∧ k ≤ mass a ∧ k ≤ cap a := by
  induction h with
  | tip lo hi bound => exact ⟨lo, hi, bound⟩
  | fork _ _ bound ia ib =>
    simp only [mass]
    grind

theorem square (a : Rat) : 0 ≤ a^2 := by
  by_cases h : 0 ≤ a
  · rw [Rat.pow_succ, Rat.pow_one]
    exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -a := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

/-- Scalar certificate for the squared quotient cost and linear cost. -/
theorem final_cost (a b d : Rat) :
    (a+b)^2 + (2*d)^2 ≤ 4*(a^2+b^2+d^2) ∧
    (a+b+2*d)^2 ≤ 6*(a^2+b^2+d^2) := by
  have s1 := square (a-b)
  have s2 := square (2*a-d)
  have s3 := square (2*b-d)
  have s4 := square (a+b)
  constructor
  · have h : 0 ≤ 2*(a-b)^2 + (a+b)^2 := by grind
    grind
  · have h : 0 ≤ (a-b)^2 + (2*a-d)^2 + (2*b-d)^2 := by grind
    grind

#print axioms retained
#print axioms cost
#print axioms final_cost
end Pruning
