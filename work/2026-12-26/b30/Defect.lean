import Std

namespace Delayed
-- Count the two-copy excess for the distance weight. No division is used.
abbrev Site := Fin 4
def a (i j : Site) : Nat :=
  if i = j then (if i = 0 ∨ i = 3 then 3 else 2)
  else if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0
def dist (i j : Site) := max 1 ((i.val - j.val) + (j.val - i.val))
def absMinor (i j k l : Site) : Nat :=
  let p := a i k * a j l
  let q := a i l * a j k
  (p-q) + (q-p)
def sum4 (f : Site → Nat) := f 0 + f 1 + f 2 + f 3
def transport (i j : Site) :=
  sum4 fun k => sum4 fun l => absMinor i j k l * dist k l
def rowSq (i j : Site) :=
  sum4 fun k => sum4 fun l => absMinor i j k l ^ 2
def bad (i j : Site) : Prop := (i=1 ∧ j=2) ∨ (i=2 ∧ j=1)

-- H = transport / (32 * dist), sigma = rowSq / 1024.
set_option maxHeartbeats 3400000 in
theorem outside : ∀ i j : Site, ¬bad i j → transport i j ≤ 28 * dist i j := by
  unfold bad
  decide +kernel
set_option maxHeartbeats 3400000 in
theorem inside : ∀ i j : Site, bad i j →
    dist i j = 1 ∧ transport i j = 32 ∧ rowSq i j = 40 := by
  unfold bad
  decide +kernel
theorem cost : 2 * 40 * (32 - 28) * 512 = (5:Nat) * 1024 * 32 ∧
    5 * 729 ≤ (8:Nat) * 512 ∧ 8 * 8 * (8 * 8 - 7 * 9) = (8:Nat) * 8 := by
  decide

-- theta = t/u and theta^2 (theta - 7/8) <= 5/512.
theorem cutoff (t u : Nat) (hu : 0 < u)
    (h : 512 * t * t * (8*t - 7*u) ≤ 40*u*u*u) : 9*t ≤ 8*u := by
  apply Classical.byContradiction
  intro h'
  have h1 : 8*u ≤ 9*t := by omega
  have h2 : u ≤ 9*(8*t - 7*u) := by omega
  have h3 := Nat.mul_le_mul (Nat.mul_le_mul h1 h1) h2
  have h4 : 64*(u*u*u) ≤ 729*(t*t*(8*t - 7*u)) := by
    calc
      _ = (8*u)*(8*u)*u := by
        rw [show (64:Nat) = 8*8 by decide]
        ac_rfl
      _ ≤ (9*t)*(9*t)*(9*(8*t - 7*u)) := h3
      _ = _ := by
        rw [show (729:Nat) = 9*9*9 by decide]
        ac_rfl
  have h5 : 512*(t*t*(8*t - 7*u)) ≤ 40*(u*u*u) := by
    simpa only [Nat.mul_assoc] using h
  have h6 : 0 < u*u*u := Nat.mul_pos (Nat.mul_pos hu hu) hu
  omega

theorem budget : 3000 * 8^68 ≤ (9:Nat)^68 := by decide
#print axioms outside
#print axioms inside
#print axioms cost
#print axioms cutoff
#print axioms budget
end Delayed
