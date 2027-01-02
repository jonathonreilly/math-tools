import Std
open Std Lean.Grind

/- Dimension-independent scalar steps. The probabilistic and spectral
   hypotheses are not formalized here. -/
namespace Costs
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
         [IsLinearOrder R] [OrderedRing R]

theorem weightedTriangle (a b : R) :
    4*((2*a+b)*(2*a+b)) ≤ 80*(a*a) + 5*(b*b) := by
  have h := OrderedRing.sq_nonneg (a := 8*a-b)
  grind

-- F is the mean of the exterior energies, with probabilities normalized.
theorem swaps (V W D A F : R)
    (lower : 2*D ≤ 27*F) (upper : F ≤ 4*W) (nearest : A ≤ W)
    (triangle : 4*V ≤ 80*A + 5*D) : 2*V ≤ 175*W := by grind

-- q is the expected output size difference at biases 3/4 and 1/4.
-- r counts nonsingleton rows. h counts inputs with no singleton row.
theorem parityRepair (n q c r h error : R)
    (size : n - 4*c ≤ 2*q) (bias : 8*q ≤ 4*n - 3*r)
    (missing : h ≤ r+c) (extension : error ≤ c+h) :
    3*error ≤ 22*c := by grind

-- C bounds the repaired cut cost, E the final permutation cost.
theorem cutCosts (A M C E : R)
    (avg : A ≤ 8*M) (corrected : C ≤ A+2*(A+M))
    (repair : 3*E ≤ 22*C) :
    3*E ≤ 572*M ∧ (A ≤ 4*M → 3*E ≤ 308*M) := by grind

-- A double neighbor forces coordinate gcd at least two.
theorem doubleRow (u v : Int) (relation : 3*u = 2*v) : 2 ∣ u := by omega
theorem doubleCost (L G : R) (leverage : 13*L ≤ 4) (gcd : 4 ≤ G) :
    11*L ≤ 2*G := by grind

-- After the rotation argument each of the two squared errors costs
-- at most 24 J. The conclusion is a reference-measure bound.
theorem capTwo (J A B residual : R)
    (first : A ≤ 24*J) (second : B ≤ 24*J)
    (sum : residual ≤ 2*A + 2*B) : residual ≤ 96*J := by grind
end Costs

#print axioms Costs.weightedTriangle
#print axioms Costs.swaps
#print axioms Costs.parityRepair
#print axioms Costs.cutCosts
#print axioms Costs.doubleRow
#print axioms Costs.doubleCost
#print axioms Costs.capTwo
