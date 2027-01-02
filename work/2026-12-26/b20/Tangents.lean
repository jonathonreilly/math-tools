import Std
open Std Lean.Grind
namespace Tangents

-- Each pair (a,b) denotes a t + b, dual to the point (a,-b).
def lines : List (Int × Int) :=
  [(5,15), (-1,-3), (-9,5), (7,7), (-3,-3), (-11,21), (1,-60), (3,-101)]

def times : List (Int × Int) → List (Int × Int)
  | [] => []
  | (a,b) :: ls => ls.map (fun (c,d) => (d-b,a-c)) ++ times ls

def distinct : List (Int × Int) → Bool
  | [] => true
  | (n,d) :: ts => (d != 0) && ts.all (fun (m,e) => n*e != m*d) && distinct ts

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem generic : (times lines).length = 28 ∧ distinct (times lines) = true := by
  decide

variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R] [DecidableLE R]

def f (x : R) := if x ≤ -3 then 5*x+15 else if x ≤ 1 then -x-3 else -9*x+5
def g (x : R) := if x ≤ -1 then 7*x+7 else if x ≤ 3 then -3*x-3 else -11*x+21

theorem first (x : R) :
    f x ≤ 0 ∧ (f x = 0 ↔ x = -3) ∧
    f x ≤ -4*x ∧ (f x = -4*x ↔ x = 1) := by
  unfold f
  grind

theorem second (x : R) :
    g x ≤ 0 ∧ (g x = 0 ↔ x = -1) ∧
    g x ≤ -4*x ∧ (g x = -4*x ↔ x = 3) := by
  unfold g
  grind

-- In each triple one line is selected. Both remaining lines lie above
-- the other triple's minimum, also at the switching time.
def track (x y a b c : R) : Prop :=
  x ≤ a ∧ x ≤ b ∧ x ≤ c ∧
  ((x = a ∧ y < b ∧ y < c) ∨
   (x = b ∧ y < a ∧ y < c) ∨
   (x = c ∧ y < a ∧ y < b))

theorem tracks (x : R) :
    track (f x) (g x) (5*x+15) (-x-3) (-9*x+5) ∧
    track (g x) (f x) (7*x+7) (-3*x-3) (-11*x+21) := by
  unfold track f g
  grind

theorem low (x : R) (hl : -4 ≤ x) (hr : x ≤ 4) :
    x-60 < f x ∧ 3*x-101 < f x ∧ x-60 < g x ∧ 3*x-101 < g x := by
  unfold f g
  grind

#print axioms generic
#print axioms first
#print axioms second
#print axioms tracks
#print axioms low
end Tangents
