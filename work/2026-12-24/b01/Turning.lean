import Std
/- Eight-point obstruction to the alone-or-with-neighbour cover.
   Labels are zero based. Equal values mean membership in one block. -/
namespace Turning
abbrev I := Fin 8
abbrev Part := I → Nat
def left (i : I) := if i.val = 4 then 0 else i.val
def right (i : I) := if i.val = 6 then 2 else i.val
def evenBlock (i : I) := if i.val % 2 = 0 then 0 else i.val
def chainPoint (i : I) := if i.val = 3 then 1 else if i.val = 7 then 5 else i.val
def coarser (p q : Part) := ∀ a b, p a = p b → q a = q b
def nc (p : Part) := ∀ a b c d : I, a < b → b < c → c < d →
  p a = p c → p b = p d → p a = p b
def adj (i j : I) := i.val+1 = j.val ∨ j.val+1 = i.val ∨
  (i.val = 0 ∧ j.val = 7) ∨ (j.val = 0 ∧ i.val = 7)
def eligible (p : Part) (i j : I) :=
  (∀ k : I, p i = p k → i = k) ∨ p i = p j

theorem valid : nc left ∧ nc right ∧ nc evenBlock ∧ nc chainPoint := by
  unfold nc left right evenBlock chainPoint
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro a b c d h1 h2 h3 h4 h5 <;> grind

theorem comparable : coarser left evenBlock ∧ coarser right evenBlock ∧
    chainPoint 1 = chainPoint 3 ∧ (1 : I) ≠ 3 := by
  unfold coarser left right evenBlock chainPoint
  decide +kernel

theorem uncovered : ¬ ∃ i j : I, adj i j ∧ eligible evenBlock i j ∧ eligible chainPoint i j := by
  unfold adj eligible evenBlock chainPoint
  decide +kernel

-- Only three difference vectors must be tested. Over F2 their supports are pairs.
def inSum (a b : I) := a = b ∨
  (left a = left b) ∨ (right a = right b)

def diff (a b k : I) : Bool := xor (decide (a = k)) (decide (b = k))

-- Test directly for membership in the F2 span of the two chords.
theorem span_test : ∀ a b : I, inSum a b ↔
    ∃ u v : Bool, ∀ k : I,
      diff a b k = xor (u && diff 0 4 k) (v && diff 2 6 k) := by
  unfold inSum left right diff
  decide +kernel

theorem noPartition : ¬ ∃ p : Part, nc p ∧ (∀ a b, p a = p b ↔ inSum a b) := by
  rintro ⟨p,hn,h⟩
  have h04 := (h 0 4).mpr (by unfold inSum left right; decide)
  have h26 := (h 2 6).mpr (by unfold inSum left right; decide)
  have bad := (h 0 2).mp (hn 0 2 4 6 (by decide) (by decide) (by decide) h04 h26)
  exact (by unfold inSum left right; decide : ¬ inSum 0 2) bad

#print axioms valid
#print axioms comparable
#print axioms uncovered
#print axioms span_test
#print axioms noPartition
end Turning
