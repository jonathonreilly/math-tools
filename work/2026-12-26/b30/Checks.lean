import Std

namespace Survey

-- The scalar part of a positive potential estimate. All terms have been
-- multiplied by a common denominator. x, p, q stand for g, Pg and Qg.
theorem exchangeWeight (unit e x p q : Int) (hx : 2*x ≥ unit)
    (hx' : x ≤ unit) (hg : 2*x ≤ 2*e+p) (hl : p-q ≤ e) (hu : unit > 0) :
    0 < 3*unit-x ∧ 5*(3*(unit-e)-q) ≤ 4*(3*unit-x) := by
  omega

-- A fallback with a smaller lower barrier, still with M = 1.
theorem weakerWeight (unit e x p q : Int) (hx : 128*x ≥ 3*unit)
    (hx' : x ≤ unit) (hg : 2*x ≤ 2*e+p) (hl : p-q ≤ e) (hu : unit > 0) :
    0 < 3*unit-x ∧ 127*(3*(unit-e)-q) ≤ 126*(3*unit-x) := by
  omega

-- Short normalized excited trace at most one, m = 38 and 1024 respectively.
theorem fullBudget : 2 * 1500 * 4^36 ≤ (5:Nat)^36 := by decide
set_option exponentiation.threshold 1100 in
theorem weakerBudget : 2 * 1500 * 126^1022 ≤ (127:Nat)^1022 := by decide
theorem axisSum (a b c d u : Int) (ha : 1500*a ≤ u) (hb : 1500*b ≤ u)
    (hc : 1500*c ≤ u) (hd : 1500*d ≤ u) :
    100*(8*a+4*b+2*c+d) ≤ u := by omega

-- Numerators for a symmetric lazy walk with denominator four.
def step (i j : Fin 4) : Nat :=
  if i = j then (if i = 0 ∨ i = 3 then 3 else 2)
  else if i.val + 1 = j.val ∨ j.val + 1 = i.val then 1 else 0
def total (f : Fin 4 → Nat) := f 0 + f 1 + f 2 + f 3
def overlap (i j : Fin 4) : Nat :=
  total fun k => total fun l => min (step i k * step j l) (step i l * step j k)
def spread (i j : Fin 4) : Nat :=
  total fun k => total fun l => step i k * step j l * overlap k l
-- g = min(1,E+P E/2), with E = overlap/16, P E = spread/256.
theorem noImmediate : overlap 0 3 = 0 := by decide
theorem spreadAtEnds : spread 0 3 = 12 := by decide
theorem spreadFloor : ∀ i j : Fin 4, 12 ≤ 32 * overlap i j + spread i j := by
  set_option maxHeartbeats 1200000 in decide +kernel
theorem shortMass : (total fun i => total fun j => step i j ^ 2) = 32 := by decide

-- Cancellation on two parity classes for all degree-two multilinear scores.
def score (c u v w a b d x y z : Int) :=
  c + u*x + v*y + w*z + a*x*y + b*x*z + d*y*z
theorem balance (c u v w a b d : Int) :
    let f := score c u v w a b d
    f 1 1 1 + f 1 (-1) (-1) + f (-1) 1 (-1) + f (-1) (-1) 1 =
    f (-1) (-1) (-1) + f (-1) 1 1 + f 1 (-1) 1 + f 1 1 (-1) := by
  simp [score]
  <;> omega

-- Divisibility obstruction in the local projector argument.
theorem noDenominator (p e b : Int) (he : 0 ≤ e) (h : 2*e+1 < p)
    (ineq : b - 2*e ≤ p*b) : 0 ≤ b := by
  apply Classical.byContradiction
  intro hneg
  have h1 : 1 ≤ -b := by omega
  have h2 : 0 ≤ p-1 := by omega
  have h3 := Int.mul_le_mul_of_nonneg_left h1 h2
  rw [Int.mul_one, Int.sub_mul, Int.one_mul, Int.mul_neg] at h3
  omega
theorem weightList (a b c e : Int) (he : 0 < e)
    (h1 : c+3*a = 0) (h2 : c+2*a+b = 0) (h3 : c+a+2*b = e) : False := by
  omega

#print axioms exchangeWeight
#print axioms weakerWeight
#print axioms fullBudget
#print axioms weakerBudget
#print axioms axisSum
#print axioms noImmediate
#print axioms spreadAtEnds
#print axioms spreadFloor
#print axioms shortMass
#print axioms balance
#print axioms noDenominator
#print axioms weightList
end Survey
