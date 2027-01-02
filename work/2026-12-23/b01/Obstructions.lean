import Std
open Std Lean Grind
namespace Obstructions
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- At a fixed time let x,y denote the fast and slow exponential factors.
theorem hiddenSlow (x y w q : R) :
    x*x + w*(y*y) ≤ q*(x + w*y) ↔ w*y*(y-q) ≤ x*(q-x) := by
  have eq : x*x + w*(y*y) - q*(x + w*y) = w*y*(y-q) - x*(q-x) := by grind
  grind

-- A and B are the full and restricted sine integrals. D = n^2.
-- L is the lower endpoint contribution multiplied by n.
-- r is the common positive factor from the remaining spatial links.
theorem sharpCut {A B D L M C r : R}
    (hd : 0 < D) (hc : 0 ≤ C) (hr : 0 < r)
    (full : D*A ≤ M) (cut : L-M ≤ D*B)
    (choose : (C+1)*M < L) : C*(r*A) < r*B := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left full hc
  have he : D*(C*A) = C*(D*A) := by grind
  have hj : (C+1)*M = C*M + M := by grind
  have step : D*(C*A) < D*B := by grind
  have gap : C*A < B := by
    apply LinearOrder.lt_of_not_le
    intro bad
    have weak := OrderedRing.mul_le_mul_of_nonneg_left bad (Preorder.le_of_lt hd)
    exact Preorder.not_ge_of_lt step weak
  have final := OrderedRing.mul_lt_mul_of_pos_left gap hr
  have assoc : C*(r*A) = r*(C*A) := by grind
  rw [assoc]
  exact final

#print axioms hiddenSlow
#print axioms sharpCut
end Obstructions
