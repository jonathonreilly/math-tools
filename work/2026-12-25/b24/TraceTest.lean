import Std
-- Forty identical 2 by 2 blocks with eigenvalues 3/8 and 1/8.
-- Quantities scaled by 8^12.  The second comparison prices the whole
-- Hilbert-Schmidt square at the largest eigenvalue to power ten.
theorem traceTestPass :
    3000 * 40 * (3^12 + 1^12) ≤ (8:Nat)^12 := by decide
theorem normOnlyMiss :
    (8:Nat)^12 < 3000 * 40 * (3^2 + 1^2) * 3^10 := by decide
-- tr of four doublings, after bounding log(1+x) ≤ x.
theorem rectangleBudget : 100 * 2 * (8+4+2+1) ≤ (3000:Nat) := by decide
-- A trace of a two-block path with exactly one transition is zero:
-- a closed list of sides has an even number of changes.
def switches : Bool → List Bool → Bool → Nat
  | i, [], j => if i = j then 0 else 1
  | i, k :: l, j => (if i = k then 0 else 1) + switches k l j

theorem parity (i j : Bool) (l : List Bool) :
    switches i l j % 2 = if i = j then 0 else 1 := by
  induction l generalizing i with
  | nil => cases i <;> cases j <;> decide
  | cons k l ih =>
    have h := ih k
    cases i <;> cases j <;> cases k <;> simp [switches] at h ⊢ <;> omega
theorem noLoneSwitch (i : Bool) (l : List Bool) : switches i l i ≠ 1 := by
  have h := parity i i l
  simp at h
  omega
#print axioms noLoneSwitch
#print axioms traceTestPass
#print axioms normOnlyMiss
#print axioms rectangleBudget
