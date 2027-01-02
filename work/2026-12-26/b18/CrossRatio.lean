import Init

/- For x = P(A), y = Q(A) and a likelihood ratio with oscillation
   at most r^2 in multiplicative units, integrate over A times Aᶜ
   to get h. The conclusion is the sharp one-sided TV estimate. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Slab

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem cross_ratio (x y r : R) (hx : x ≤ 1) (hy : 0 ≤ y) (hr : 1 ≤ r)
    (h : x * (1-y) ≤ r^2 * y * (1-x)) :
    (r+1) * (x-y) ≤ r-1 := by
  have hA : 0 ≤ (r-1)*(r+1) := mul_nonneg (by grind) (by grind)
  have hB : 0 ≤ (r-1)*(1-(x-y)) := mul_nonneg (by grind) (by grind)
  have hC := mul_nonneg hA (sq_nonneg (a := 1-x-y))
  have hD : 0 < (r+1)-(r-1)*(x-y) := by grind
  have heq :
      ((r-1)-(r+1)*(x-y))*((r+1)-(r-1)*(x-y)) =
      4*(r^2*y*(1-x) - x*(1-y)) + (r-1)*(r+1)*(1-x-y)^2 := by grind
  have hp : 0 ≤ ((r-1)-(r+1)*(x-y))*((r+1)-(r-1)*(x-y)) := by
    rw [heq]
    grind
  rcases mul_nonneg_iff.mp hp with hp | hp <;> grind

#print axioms cross_ratio
end Slab
