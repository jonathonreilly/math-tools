import Init

open Std Lean.Grind

namespace Stopped

variable {V R : Type} [CommRing R]

-- Read indices q-1 down to 0. Stop on the kth residual P.
-- The first entry is mass reaching the end, the second is stopped mass.
def splitCost (cost : V → R) (E P : Nat → V → V) : Nat → Nat → V → R × R
  | _, 0, x => (0, cost x)
  | 0, _+1, x => (cost x, 0)
  | n+1, k+1, x =>
    let a := splitCost cost E P n (k+1) (E n x)
    let b := splitCost cost E P n k (P n x)
    (a.1+b.1, a.2+b.2)

-- The only analytic input is the local orthogonal splitting.
theorem account (cost : V → R) (E P : Nat → V → V)
    (step : ∀ i x, cost (E i x) + cost (P i x) = cost x)
    (q k : Nat) (x : V) :
    (splitCost cost E P q k x).1 + (splitCost cost E P q k x).2 = cost x := by
  induction q generalizing k x with
  | zero =>
    cases k <;> simp only [splitCost] <;> grind
  | succ q ih =>
    cases k with
    | zero => simp only [splitCost]; grind
    | succ k =>
      have h1 := ih (k+1) (E q x)
      have h2 := ih k (P q x)
      have h3 := step q x
      simp only [splitCost]
      grind

variable [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem budget (cost : V → R) (E P : Nat → V → V)
    (step : ∀ i x, cost (E i x) + cost (P i x) = cost x)
    (q : Nat) (x : V)
    (low : 6144 * (splitCost cost E P q 3 x).1 ≤ 1)
    (high : 6144 * (splitCost cost E P q 3 x).2 ≤ 1) :
    3072 * cost x ≤ 1 := by
  have := account cost E P step q 3 x
  grind

#print axioms account
#print axioms budget
end Stopped
