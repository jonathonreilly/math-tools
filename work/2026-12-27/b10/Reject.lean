import Init
open Std Lean.Grind

/- Tail weights are squared eigenvalue ratios. r is their sum,
   z the sum of their squares. The positivity, logarithm estimate
   and trace representation are supplied by the hand argument. -/
namespace Reject
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def total : List K → K
  | [] => 0
  | x :: xs => x + total xs

def squares : List K → K
  | [] => 0
  | x :: xs => x*x + squares xs

theorem moments (xs : List K) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    0 ≤ total xs ∧ squares xs ≤ total xs ∧ squares xs ≤ total xs * total xs := by
  induction xs with
  | nil => simp [squares, total]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    have := OrderedRing.mul_le_mul_of_nonneg_right hx.2 hx.1
    have := OrderedRing.mul_nonneg hx.1 ht.1
    simp only [total, squares]
    grind

theorem loss (r z : K) (threshold : 1 ≤ 1500*r)
    (support : z ≤ r) (nonneg : z ≤ r*r) :
    (1+r)*(1+r) < 800*((1+r)*(1+r)-(1+z)) := by
  by_cases h : r ≤ 1
  · have hr : 0 < r := by grind
    have := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ r by grind)
    grind
  · have := OrderedRing.sq_nonneg (a := r)
    grind

theorem finite (xs : List K) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1)
    (threshold : 1 ≤ 1500*total xs) :
    (1+total xs)*(1+total xs) <
    800*((1+total xs)*(1+total xs)-(1+squares xs)) := by
  have ht := moments xs h
  exact loss _ _ threshold ht.2.1 ht.2.2

theorem pressure (a b c d : K) (axis : 1 < 800*a)
    (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) :
    1 < 100*(8*a+4*b+2*c+d) := by
  grind

/- With the elementary analytic bounds pi < 13/4 and e < 11/4,
   e^(2 pi) < (11/4)^(13/2) < 1500. -/
theorem scale : (11:Nat)^13 < 1500^2 * 4^13 := by decide +kernel

#print axioms moments
#print axioms loss
#print axioms finite
#print axioms pressure
#print axioms scale
end Reject
