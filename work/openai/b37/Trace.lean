import Std

/- Denominator-cleared inequalities in the cyclic refinement.
They check arithmetic only. Operator norm and integration are hand arguments. -/
namespace Harvest

theorem cyclicCost (b : Int) (hb : 3 ≤ b) :
    2*(b-2) + 4 ≤ 6*(b-2) := by omega

-- The normalized numerator of delta(t)/t for t=X/D.
theorem densityCost (D X : Int) (hx : 0 ≤ X) (hd : 20*X ≤ D) :
    D*(4*D^2-3*D*X+X^2) ≤ 5*(D-X)^3 := by
  let y := D-20*X
  have hy : 0 ≤ y := by omega
  have h : 5*(D-X)^3 - D*(4*D^2-3*D*X+X^2) =
      y*y*y + 48*X*y*y + 734*X*X*y + 3475*X*X*X := by
    unfold y
    grind
  have h₁ := Int.mul_nonneg (Int.mul_nonneg hy hy) hy
  have h₂ := Int.mul_nonneg (Int.mul_nonneg hx hy) hy
  have h₃ := Int.mul_nonneg (Int.mul_nonneg hx hx) hy
  have h₄ := Int.mul_nonneg (Int.mul_nonneg hx hx) hx
  grind

theorem projectionBudget (D X den : Nat) (h : 240000*D^3*X ≤ den) :
    200 * (8+4+2+1) * 2 * (8*D^3) * (5*X) ≤ den := by grind

-- With a common positive scale, mass = kept + lost, rate bounds squared norm.
theorem approximateRank (mass kept lost errSq deficit scale rate rank : Int)
    (h₁ : mass = kept + lost) (h₂ : scale - deficit ≤ mass)
    (h₃ : lost ≤ errSq) (h₄ : kept ≤ rank * rate) :
    scale - deficit - errSq ≤ rank * rate := by omega

#print axioms cyclicCost
#print axioms densityCost
#print axioms projectionBudget
#print axioms approximateRank

end Harvest
