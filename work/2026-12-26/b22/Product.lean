import Init
open Std Lean.Grind Lean.Grind.OrderedRing
namespace ProductTest
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- Uniform sign average, with the factor two cleared.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem average (a b : R) :
    (1+a)*(1+b)+(1-a)*(1-b) = 2*(1+a*b) := by grind

-- Two different sign words have at least one disagreeing factor.
-- u bounds the remaining cross integral and v is its diagonal value.
theorem separation (b u v : R) (hb : b^2 ≤ 1) (hu : u ≤ v) :
    4*b^2*v ≤ 2*(1+b^2)*v - 2*(1-b^2)*u := by
  have hb1 : 0 ≤ 1-b^2 := by grind
  have hu1 : 0 ≤ v-u := by grind
  have h := mul_nonneg hb1 hu1
  grind

-- Accumulate twice the weighted affinity decrements without a worst-prefix factor.
def runningCost (c : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => runningCost c n + c n

theorem sequential (A c : Nat → R) (start : A 0 = 1) (n : Nat)
    (step : ∀ i, i < n → 2*(A i-A (i+1)) ≤ c i) :
    1-(A n)^2 ≤ runningCost c n := by
  have h : 2*(1-A n) ≤ runningCost c n := by
    induction n with
    | zero => rw [runningCost, start]; grind
    | succ k ih =>
      have prev := ih (fun i hi => step i (by omega))
      have next := step k (by omega)
      rw [runningCost]
      grind
  have hh := sq_nonneg (a := 1-A n)
  grind

-- n=512, a=1/n, b=1/2. Global unclipped cost for every pair of
-- distinct starts is greater than 1. Local mean cost is at most 1/(4*n).
theorem test512 :
    (2*512^2 * 4^511 * 1025^512 < 5^511 * 1024^512 : Prop) ∧
    1501 < (4:Nat)*512 := by decide +kernel

#print axioms average
#print axioms separation
#print axioms sequential
#print axioms test512
end ProductTest
